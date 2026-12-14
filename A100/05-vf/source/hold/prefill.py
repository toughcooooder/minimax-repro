"""One real prompt pass. Run one explicitly selected physical GPU. No decode forwards."""
import os,sys,time,subprocess as sp,json,random,gc,hashlib,threading,csv
from pathlib import Path
import torch
from transformers import AutoConfig,AutoTokenizer
from transformers.models.qwen3.modeling_qwen3 import Qwen3ForCausalLM,Qwen3RotaryEmbedding
from safetensors import safe_open
home=Path(__file__).resolve().parent
modeldir=Path(os.environ['MODEL'])
B,L=int(sys.argv[1]),int(sys.argv[2])
uid=os.environ['CUDA_VISIBLE_DEVICES']
idx=int(os.environ['GPU_INDEX']);assert idx in (0,1)
def query(*args):return sp.check_output(['nvidia-smi','-i',uid,*args],text=True).strip()
def mark(msg):print(time.strftime('%T'),msg,flush=True)
def write(name,value):Path(name).write_text(json.dumps(value,indent=2,ensure_ascii=False))
def snapshot(name):
    Path(name+'.txt').write_text(query('-q'))
def prompt(tok):
    rng=random.Random(90627)
    all_ids=[]
    for i in range(B):
        head=f'第{i+1}个地区，从以下各站气象观测记录中找出气温最大值和对应站点。\n'
        body=''.join(f'站点{j+1}，气温{rng.uniform(11,36):.1f}摄氏度，相对湿度{rng.randint(25,95)}%，气压{rng.randint(981,1022)}百帕，风向{rng.choice(["东","南","西","北","东北","东南","西北","西南"])}，风速{rng.uniform(0,10):.1f}米每秒。\n' for j in range(L//20+1))
        tail=tok.encode('\n请只给出站点编号和最高温度。站点编号为',add_special_tokens=False)
        ids=tok.encode(head+body,add_special_tokens=False)[:L-len(tail)]+tail
        assert len(ids)==L
        all_ids.append(ids)
    assert len({tuple(q) for q in all_ids})==B
    x=torch.tensor(all_ids,dtype=torch.long)
    write('inputs.json',all_ids)
    return x.cuda()
def load_model():
    cfg=AutoConfig.from_pretrained(modeldir,local_files_only=True)
    cfg._attn_implementation='sdpa'
    with torch.device('meta'):
        model=Qwen3ForCausalLM(cfg)
    weight_map=json.loads((modeldir/'model.safetensors.index.json').read_text())['weight_map']
    state=model.state_dict()
    assert set(state)==set(weight_map)
    tensors={}
    for i,name in enumerate(sorted(set(weight_map.values())),1):
        with safe_open(modeldir/name,framework='pt',device='cpu') as sf:
            for key in sf.keys():
                assert key in state and weight_map[key]==name
                v=sf.get_tensor(key)
                assert v.dtype==torch.bfloat16 and state[key].shape==v.shape
                tensors[key]=v.cuda()
        if i%4==0 or i==17:mark(f'{i}/17 shards loaded, {torch.cuda.memory_allocated()/2**30:.2f} GiB')
    model.load_state_dict(tensors,strict=True,assign=True)
    model.model.rotary_emb=Qwen3RotaryEmbedding(cfg,device=torch.device('cuda'))
    assert all(p.is_cuda for p in model.parameters()) and all(b.is_cuda for b in model.buffers())
    return model.eval()
def anchor(label):
    for j in range(4):
        t=time.monotonic_ns()
        torch.cuda.nvtx.mark(f'ANCHOR|{label}|{j}|{t}')
        anchors.append([label,j,t,time.monotonic_ns()])
def hooks(model):
    def pair(module,name):
        def pre(m,args):torch.cuda.nvtx.range_push(name)
        def post(m,args,r):torch.cuda.nvtx.range_pop()
        module.register_forward_pre_hook(pre);module.register_forward_hook(post)
    pair(model.model.embed_tokens,'embed')
    for i,layer in enumerate(model.model.layers):
        pair(layer,f'L{i:02d}')
        for name in ('self_attn','mlp','input_layernorm','post_attention_layernorm'):
            pair(getattr(layer,name),f'L{i:02d}/{name}')
        for name in ('q_proj','k_proj','v_proj','o_proj'):
            pair(getattr(layer.self_attn,name),f'L{i:02d}/self_attn/{name}')
        for name in ('gate_proj','up_proj','down_proj'):
            pair(getattr(layer.mlp,name),f'L{i:02d}/mlp/{name}')
    pair(model.model.norm,'final_norm');pair(model.lm_head,'lm_head')
def vf_stream(proc):
    with open('voltage.csv','w',buffering=1) as f:
        w=csv.writer(f);w.writerow(['begin_ns','end_ns','graphics_MHz','sm_MHz','mV']);t=g=s=None
        for line in proc.stdout:
            u=time.monotonic_ns();line=line.strip()
            if line.startswith('GPU 0000'):t=u;g=s=None
            elif line.startswith('Graphics ') and 'MHz' in line and g is None:g=int(line.split()[-2])
            elif line.startswith('SM ') and 'MHz' in line and s is None:s=int(line.split()[-2])
            elif line.startswith('Graphics ') and 'mV' in line and all([t,g,s]):w.writerow([t,u,g,s,float(line.split()[-2])])
anchors=[]
@torch.inference_mode()
def main():
    assert uid.startswith('GPU-') and ',' not in uid
    assert query('--query-gpu=pci.bus_id,vbios_version,power.limit,enforced.power.limit','--format=csv,noheader,nounits')==f'00000000:00:0{8+idx}.0, 92.00.45.00.05, 400.00, 400.00'
    assert not query('--query-compute-apps=pid','--format=csv,noheader')
    snapshot('before')
    tok=AutoTokenizer.from_pretrained(modeldir,local_files_only=True)
    assert torch.cuda.device_count()==1
    x=prompt(tok);mark('loading BF16 model')
    model=load_model();mark('small warmup, outside capture')
    kw=dict(logits_to_keep=1,use_cache=True,return_dict=True)
    with torch.nn.attention.sdpa_kernel(torch.nn.attention.SDPBackend.FLASH_ATTENTION):
        warm=model(input_ids=x[:1,:256].contiguous(),**kw)
        assert torch.isfinite(warm.logits).all()
        del warm
        torch.cuda.synchronize();gc.collect();torch.cuda.empty_cache()
        hooks(model)
        assert query('--query-compute-apps=pid','--format=csv,noheader')==str(os.getpid())
        torch.cuda.reset_peak_memory_stats()
        pmu=sp.Popen([home/'reader',str(idx),'stream'],stdout=sp.PIPE,text=True)
        for line in pmu.stdout:
            mark(line.strip())
            if line.strip()=='READY':break
        else:raise RuntimeError('PMU status unavailable')
        obs=sp.Popen([home/'observe',str(os.getpid())],stdout=sp.PIPE,text=True)
        assert obs.stdout.readline().strip()=='READY'
        volt=sp.Popen(['stdbuf','-oL','nvidia-smi','-i',uid,'-q','-d','CLOCK,VOLTAGE','-lms','15'],stdout=sp.PIPE,text=True)
        th=threading.Thread(target=vf_stream,args=(volt,));th.start()
        try:
            start=torch.cuda.Event(enable_timing=True);end=torch.cuda.Event(enable_timing=True)
            start.record();end.record();torch.cuda.synchronize()
            mark(f'capture, B={B} L={L}')
            torch.cuda.cudart().cudaProfilerStart()
            anchor('before');time.sleep(1.6)
            anchor('begin')
            with torch.cuda.nvtx.range('PREFILL_ONLY'):
                t0=time.monotonic_ns()
                start.record()
                result=model(input_ids=x,**kw)
                with torch.cuda.nvtx.range('first_token'):first=result.logits[:,-1].argmax(-1)
                end.record()
                end.synchronize()
                t1=time.monotonic_ns()
            anchor('end')
            time.sleep(.8);anchor('after')
            pmu.terminate()
            assert pmu.wait(timeout=5)==0
            torch.cuda.cudart().cudaProfilerStop()
            write('anchors.json',anchors)
            kv=result.past_key_values
            assert len(kv)==64 and kv.get_seq_length()==L and tuple(result.logits.shape)==(B,1,151936)
            assert torch.isfinite(result.logits).all()
            info=dict(model=modeldir.name,torch=torch.__version__,params=sum(p.numel() for p in model.parameters()),dtype='bf16',attention='SDPA flash GQA',B=B,L=L,total=B*L,
                start_mono=t0,end_mono=t1,gpu_ms=start.elapsed_time(end),host_ms=(t1-t0)/1e6,peak_GiB=torch.cuda.max_memory_allocated()/2**30,
                kv_layers=len(kv),kv_len=kv.get_seq_length(),first_ids=first.tolist(),forward_calls_measured=1,decode_forwards=0)
            write('result.json',info);mark(info)
        finally:
            if pmu.poll() is None:pmu.terminate();pmu.wait(timeout=5)
            volt.terminate();volt.wait(timeout=8);th.join();obs.terminate()
            assert obs.wait(timeout=8)==0
if __name__=='__main__':main()
