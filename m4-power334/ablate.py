"""Replay fixed QKV and O tensors. A normal-load, Z zero-input placeholder, S bypass."""
import itertools,statistics as st
from full import M,OUT,CTL,log,BOARD,os,json,prompts,asyncio,time,csv,threading,re

def schedule(*args,**kwargs):
    import torch
    from sglang.srt.managers.scheduler import Scheduler,run_scheduler_process
    from sglang.srt.model_executor.model_runner import ModelRunner
    torch.backends.cuda.matmul.allow_bf16_reduced_precision_reduction=False
    origload,origforward=ModelRunner.load_model,Scheduler.run_batch
    targets=[]; cache={}; zero={}
    def load(self):
        out=origload(self)
        for name,module in self.model.named_modules():
            m=re.fullmatch(r'.*layers\.(\d+)\.(mlp|self_attn\.(?:attn|o_proj|qkv_proj))',name)
            if m:targets.append((int(m[1]),m[2].split('.')[-1],module))
        assert len(targets)==4*self.model_config.hf_config.num_hidden_layers
        return out
    def forward(self,batch):
        if not batch.forward_mode.is_extend():return origforward(self,batch)
        ctrl=json.loads(CTL.read_text())
        m=batch.extend_num_tokens
        assert m==4096 and batch.batch_size()==8
        arm=ctrl['arm']
        handles,mods,events=[],[],[]
        def replacement(key,original):
            def apply(module,x,bias=None):
                assert bias is None and x.shape[0]==m
                if arm=='C':
                    y=original(module,x,bias)
                    cache[key]=y.clone()
                    if key[1] not in zero:zero[key[1]]=x.new_zeros((5120,x.shape[1]))
                    return y
                if arm=='A':
                    original(module,x,bias)
                elif arm=='Z':
                    original(module,zero[key[1]][:ctrl[key[1]]],bias)
                else:assert arm=='S'
                # QKV can be updated by a later operation, so clone in all arms.
                return cache[key].clone()
            return apply
        def mark(e):
            def action(*args):e.record()
            return action
        def event():return torch.cuda.Event(enable_timing=True)
        for layer,name,mod in targets:
            if name in ('o_proj','qkv_proj'):
                method=mod.quant_method
                mods.append((method,method.apply))
                method.apply=replacement((layer,name),method.apply)
            l,r=event(),event()
            handles.extend([mod.register_forward_pre_hook(mark(l)),mod.register_forward_hook(mark(r))])
            events.append((layer,name,l,r))
        first,last=event(),event()
        try:
            torch.cuda.synchronize();t0=time.monotonic()
            first.record();out=origforward(self,batch);last.record()
            last.synchronize();t1=time.monotonic()
        finally:
            for method,fn in mods:method.apply=fn
            for h in handles:h.remove()
        ev=[(i,k,first.elapsed_time(l),l.elapsed_time(r)) for i,k,l,r in events]
        log('profile.jsonl',**ctrl,t0=t0,t1=t1,ms=first.elapsed_time(last),events=ev)
        return out
    ModelRunner.load_model,Scheduler.run_batch=load,forward
    run_scheduler_process(*args,**kwargs)

def main():
    import sglang as sgl
    import sglang.srt.entrypoints.engine as em
    import pynvml as nv
    from transformers import AutoTokenizer
    os.environ['SGLANG_ENABLE_COLOCATED_BATCH_GEN']='1'
    em.run_scheduler_process=schedule
    cfg=dict(model_path='/data/wly/models/'+M,tp_size=1,dtype='bfloat16',attention_backend='triton',
        sampling_backend='pytorch',mem_fraction_static=.93,context_length=1152,chunked_prefill_size=16384,
        max_prefill_tokens=16384,max_total_tokens=9000,max_running_requests=8,cuda_graph_bs=[1,8],
        disable_overlap_schedule=True,disable_radix_cache=True,random_seed=123,skip_tokenizer_init=True,
        port=34401+100*BOARD,log_level='warning')
    (OUT/'config.json').write_text(json.dumps(cfg,indent=2))
    tok=AutoTokenizer.from_pretrained(cfg['model_path'],local_files_only=True)
    eng=sgl.Engine(**cfg)
    asyncio.set_event_loop(asyncio.new_event_loop())
    nv.nvmlInit()
    dev=nv.nvmlDeviceGetHandleByIndex(BOARD)
    stop=threading.Event()
    def monitor():
        with (OUT/'samples.csv').open('x',buffering=1) as f:
            w=csv.writer(f); w.writerow(['time','MHz','W','cap','C','mJ'])
            while not stop.is_set():
                t=time.monotonic()
                vals=[nv.nvmlDeviceGetClockInfo(dev,nv.NVML_CLOCK_SM),nv.nvmlDeviceGetPowerUsage(dev)/1000,
                    int(bool(nv.nvmlDeviceGetCurrentClocksThrottleReasons(dev)&4)),
                    nv.nvmlDeviceGetTemperature(dev,0),nv.nvmlDeviceGetTotalEnergyConsumption(dev)]
                w.writerow([(t+time.monotonic())/2,*vals]);stop.wait(.009)
    worker=threading.Thread(target=monitor,daemon=True)
    worker.start()
    try:
        ids=prompts(tok,512,8,73)
        def run(arm,block,pos,shape):
            tag=f'{block}_{pos}_{arm}'
            ctrl=dict(tag=tag,arm=arm,block=block,pos=pos,**shape)
            CTL.write_text(json.dumps(ctrl))
            assert len(nv.nvmlDeviceGetComputeRunningProcesses(dev))==1
            r=eng.generate(input_ids=ids,sampling_params=dict(temperature=0,max_new_tokens=2,ignore_eos=True))
            assert len(r)==8 and all(not s['meta_info']['cached_tokens'] and s['meta_info']['prompt_tokens']==512 for s in r)
            outputs=[s['output_ids'] for s in r]
            log('outputs.jsonl',tag=tag,ids=outputs)
            if arm!='C':assert outputs==reference,tag
            return outputs
        reference=run('C',-3,0,{})
        for i,a in enumerate('AZSA'):run(a,-2,i,dict(qkv_proj=4096,o_proj=4096))
        choices=[4096,4352,3840,4608,4224,4480,3968,4736,4096]
        for i,m in enumerate(choices):
            run('Z',-1,2*i,dict(qkv_proj=m,o_proj=m))
            run('A',-1,2*i+1,{})
        cal=[r for r in map(json.loads,(OUT/'profile.jsonl').open()) if r['block']==-1]
        shape={}
        for key in ['qkv_proj','o_proj']:
            def cost(r):return sum(x[-1] for x in r['events'] if x[1]==key)
            target=st.median(cost(r) for r in cal if r['arm']=='A')
            shape[key]=min(set(choices),key=lambda n:abs(st.mean(cost(r) for r in cal if r.get(key)==n)-target))
        print('chosen',shape)
        for b,order in enumerate(('AZS','ZSA','SAZ','ZAS','SZA','ASZ')):
            for j,arm in enumerate(order+order[::-1]):run(arm,b,j,shape)
            print('done',b,order)
    finally:
        stop.set();worker.join();eng.shutdown()
if __name__=='__main__':main()
