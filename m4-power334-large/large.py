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
            torch.cuda.reset_peak_memory_stats()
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
        log('profile.jsonl',**ctrl,t0=t0,t1=t1,peak_MiB=torch.cuda.max_memory_allocated()/2**20,actual_rows=int(m),ms=first.elapsed_time(last),algo=algo,events=ev,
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
        sampling_backend='pytorch',mem_fraction_static=.93,context_length=4352,chunked_prefill_size=70000,
        max_prefill_tokens=70000,max_total_tokens=34000 if BOARD==0 else 67000,max_running_requests=32,cuda_graph_bs=[1,8,16,32],
        disable_overlap_schedule=True,disable_radix_cache=True,random_seed=123,skip_tokenizer_init=True,
        port=34511+100*BOARD,log_level='warning')
    (OUT/'config.json').write_text(json.dumps(cfg,indent=2))
    tok=AutoTokenizer.from_pretrained(cfg['model_path'],local_files_only=True)
    eng=sgl.Engine(**cfg)
    asyncio.set_event_loop(asyncio.new_event_loop())
    nv.nvmlInit()
    dev=nv.nvmlDeviceGetHandleByIndex(BOARD)
    stop=threading.Event()
    def monitor():
        with (OUT/'samples.csv').open('x',buffering=1) as f:
            w=csv.writer(f); w.writerow(['time','MHz','W','cap','C','mJ','begin','end','reasons'])
            while not stop.is_set():
                t=time.monotonic()
                clock=nv.nvmlDeviceGetClockInfo(dev,nv.NVML_CLOCK_SM)
                end=time.monotonic()
                reason=nv.nvmlDeviceGetCurrentClocksThrottleReasons(dev)
                vals=[clock,nv.nvmlDeviceGetPowerUsage(dev)/1000,
                    int(bool(reason&4)),
                    nv.nvmlDeviceGetTemperature(dev,0),nv.nvmlDeviceGetTotalEnergyConsumption(dev)]
                w.writerow([(t+end)/2,*vals,t,end,reason]);stop.wait(.002)
    worker=threading.Thread(target=monitor,daemon=True)
    worker.start()
    try:
        memo={}
        def measure(b,l,phase,block,pos=0,arm='A',profile=True,verify=False):
            tag=f'{phase}_{b}x{l}_{block}_{pos}_{arm}'
            key=(b,l,block)
            if key not in memo:memo[key]=prompts(tok,l,b,block+13)
            ctl=dict(tag=tag,L=l,B=b,phase=phase,block=block,arm=arm,pos=pos,instrument=profile,verify=verify)
            CTL.write_text(json.dumps(ctl))
            assert len(nv.nvmlDeviceGetComputeRunningProcesses(dev))==1
            assert nv.nvmlDeviceGetEnforcedPowerLimit(dev)==400000
            assert nv.nvmlDeviceGetTemperature(dev,0)<80
            assert worker.is_alive()
            t=time.monotonic()
            r=eng.generate(input_ids=memo[key],sampling_params=dict(temperature=0,max_new_tokens=2,ignore_eos=True))
            elapsed=1000*(time.monotonic()-t)
            assert len(r)==b and all(s['meta_info']['prompt_tokens']==l and s['meta_info']['completion_tokens']==2 and not s['meta_info']['cached_tokens'] for s in r)
            log('outputs.jsonl',tag=tag,wall=elapsed,ids=[s['output_ids'] for s in r])
            print('done',tag,round(elapsed,1),flush=True)
        grid=[(8,1024),(16,1024),(8,2048),(16,2048),(8,4096)]
        targets=[(16,2048)]
        if BOARD==1:
            grid.extend([(32,2048),(16,4096)])
            targets.append((16,4096))
        measure(8,1024,'warm',-1)
        for b,l in targets:measure(b,l,'warm',-1,arm='B',verify=True)
        for rep in range(3):
            for b,l in [grid,grid[::-1],grid[2:]+grid[:2]][rep]:
                measure(b,l,'sweep',rep)
            for b,l in targets:
                for j,arm in enumerate(['ABBA','BAAB','ABBA'][rep]):
                    measure(b,l,'compare',rep+10,j,arm,profile=rep!=1)
    finally:
        stop.set();worker.join();eng.shutdown()
if __name__=='__main__':main()
