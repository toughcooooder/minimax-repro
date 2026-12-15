"""Cross-layer prefill ABBA. Use native Qwen3 weights, swap only O projection on extend."""
import os, json, asyncio, time, csv, threading, re
from pathlib import Path
from prompts import prompts
M=os.environ['MODEL']
BOARD=int(os.environ['BOARD'])
OUT=Path(os.environ['RESULT_ROOT'])/M
CTL=OUT/'ctrl.json'
def log(file,**kw):
    with (OUT/file).open('a') as f: print(json.dumps(kw),file=f)

def schedule(*args,**kwargs):
    import torch
    import lt
    from sglang.srt.managers.scheduler import Scheduler,run_scheduler_process
    from sglang.srt.model_executor.model_runner import ModelRunner
    from projection import project
    torch.backends.cuda.matmul.allow_bf16_reduced_precision_reduction=False
    origload,origforward=ModelRunner.load_model,Scheduler.run_batch
    targets=[]
    choices=json.loads((OUT/'picks.json').read_text())
    def load(self):
        out=origload(self)
        for name,module in self.model.named_modules():
            m=re.fullmatch(r'.*layers\.(\d+)\.(mlp|self_attn\.(?:attn|o_proj|qkv_proj))',name)
            if m: targets.append((int(m[1]),m[2].split('.')[-1],module))
        assert len(targets)==4*self.model_config.hf_config.num_hidden_layers,len(targets)
        n,k=next(mod.weight.shape for i,t,mod in targets if t=='o_proj')
        for rows,signature in json.loads((OUT/'signatures.json').read_text()).items():
            assert lt.config((int(rows),n,k),int(choices[rows][3:]))==signature
        return out
    def forward(self,batch):
        if not batch.forward_mode.is_extend():return origforward(self,batch)
        ctrl=json.loads(CTL.read_text())
        m=batch.extend_num_tokens
        assert m==ctrl['L']*ctrl['B'] and batch.batch_size()==ctrl['B'],(m,ctrl)
        algo=choices[str(m)] if ctrl['arm']=='B' else 'native'
        handles,mods,events,errors=[],[],[],[]
        def swap(module,x,bias=None):
            assert bias is None and x.size(0)==m
            y=project(algo,x,module.weight)
            if ctrl['verify']:
                ref=torch.nn.functional.linear(x,module.weight)
                errors.append((ref!=y).sum())
            return y
        def mark(e):
            def action(*args):e.record()
            return action
        def event():return torch.cuda.Event(enable_timing=True)
        for layer,name,mod in targets:
            if name=='o_proj' and algo!='native':
                mods.append((mod.quant_method,mod.quant_method.apply))
                mod.quant_method.apply=swap
            if ctrl['instrument']:
                l,r=event(),event()
                handles.extend([mod.register_forward_pre_hook(mark(l)),mod.register_forward_hook(mark(r))])
                events.append((layer,name,l,r))
        first,last=event(),event()
        try:
            torch.cuda.synchronize()
            t0=time.monotonic()
            first.record()
            out=origforward(self,batch)
            last.record()
            last.synchronize()
            t1=time.monotonic()
        finally:
            for method,fn in mods:method.apply=fn
            for h in handles:h.remove()
        ev=[(i,k,first.elapsed_time(l),l.elapsed_time(r)) for i,k,l,r in events]
        log('profile.jsonl',**ctrl,t0=t0,t1=t1,ms=first.elapsed_time(last),algo=algo,events=ev,
            different=torch.stack(errors).tolist() if errors else [])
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
        port=34601+100*BOARD,log_level='warning')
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
        for length,batchsize in ((512,8),(1024,4)):
            for block in range(-1,int(os.getenv('BLOCKS','12'))):
                ids=prompts(tok,length,batchsize,block+100)
                for diag in ([False,True] if block%2==0 else [True,False]):
                    if block>=0 and diag:continue
                    order=('ABBA' if block%2==0 else 'BAAB') if block>=0 else 'AB'
                    for j,arm in enumerate(order):
                        tag=f'{length}-{block}-{int(diag)}-{j}'
                        ctl=dict(tag=tag,L=length,B=batchsize,block=block,arm=arm,pos=j,instrument=diag,
                                 verify=block==-1 and arm=='B' and not diag)
                        CTL.write_text(json.dumps(ctl))
                        assert len(nv.nvmlDeviceGetComputeRunningProcesses(dev))==1
                        t=time.monotonic()
                        r=eng.generate(input_ids=ids,sampling_params=dict(temperature=0,max_new_tokens=2,ignore_eos=True))
                        elapsed=1000*(time.monotonic()-t)
                        assert len(r)==batchsize and all(s['meta_info']['prompt_tokens']==length and s['meta_info']['completion_tokens']==2 and not s['meta_info']['cached_tokens'] for s in r)
                        log('outputs.jsonl',tag=tag,wall=elapsed,ids=[s['output_ids'] for s in r])
                    print('done',length,block,diag,round(elapsed,2),flush=True)
    finally:
        stop.set();worker.join();eng.shutdown()
if __name__=='__main__':main()
