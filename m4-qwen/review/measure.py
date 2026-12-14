import asyncio
import json
import os
from pathlib import Path
import time

from prompts import prompts
from engine import BATCHES
from engine import DEFAULT_TC_LIBRARY, MODES, start_scheduler

def main():
    import sglang as sgl
    import sglang.srt.entrypoints.engine as em
    from transformers import AutoTokenizer
    model=os.environ['MODEL']; out=Path(os.environ['RUN_DIR'])
    modes=tuple(os.environ.get('GRAPH_MODES',','.join(MODES)).split(','))
    cache=os.environ.get('CACHE_FORMAT','auto')
    backend=os.environ.get('ATTN_BACKEND','triton')
    os.environ['SGLANG_ENABLE_COLOCATED_BATCH_GEN']='1'
    em.run_scheduler_process=start_scheduler
    path='/data/wly/models/'+model
    tok=AutoTokenizer.from_pretrained(path,local_files_only=True)
    cfg=dict(model_path=path,tp_size=2,dtype='bfloat16',kv_cache_dtype=cache,attention_backend=backend,
             sampling_backend='pytorch',mem_fraction_static=.85,context_length=9216,chunked_prefill_size=69632,
             max_prefill_tokens=69632,max_total_tokens=75776,max_running_requests=max(BATCHES),cuda_graph_bs=list(BATCHES),
             disable_overlap_schedule=True,disable_radix_cache=True,random_seed=123,skip_tokenizer_init=True,
             port=32751,log_level='warning')
    (out/'config.json').write_text(json.dumps(cfg,indent=2))
    import hashlib
    library=Path(__file__).with_name(os.environ.get('TC_LIBRARY',DEFAULT_TC_LIBRARY))
    schedule=Path(__file__).with_name(os.environ.get('SCHEDULE_FILE','plans.json'))
    files=[Path(__file__).with_name('libpage21.so'),library,Path(__file__).with_name('libtagged.so')]
    if schedule.is_file():files.append(schedule)
    (out/'build.json').write_text(json.dumps(dict(modes=modes,sha256={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in files}),indent=2))
    import pynvml as nv, threading, importlib.metadata as md
    nv.nvmlInit()
    dev=[nv.nvmlDeviceGetHandleByIndex(i) for i in range(2)]
    def energy(): return [nv.nvmlDeviceGetTotalEnergyConsumption(d)*.001 for d in dev]
    def sample(d):
        return [nv.nvmlDeviceGetPowerUsage(d)/1000,nv.nvmlDeviceGetClockInfo(d,nv.NVML_CLOCK_SM),nv.nvmlDeviceGetMemoryInfo(d).used//1048576,nv.nvmlDeviceGetTemperature(d,nv.NVML_TEMPERATURE_GPU),nv.nvmlDeviceGetUtilizationRates(d).gpu]
    stop=threading.Event()
    def monitor():
        with (out/'nvml.jsonl').open('w',buffering=1) as f:
            while not stop.wait(.1):
                f.write(json.dumps([time.monotonic(),*[sample(d) for d in dev]])+'\n')
    (out/'env.json').write_text(json.dumps(dict(versions={m:md.version(m) for m in ['torch','sglang','triton','transformers']},driver=nv.nvmlSystemGetDriverVersion(),gpu=[nv.nvmlDeviceGetName(d) for d in dev],prefill=os.getenv('PREFILL_FUSION','1')),indent=2))
    failed=[]
    engine=sgl.Engine(**cfg)
    asyncio.set_event_loop(asyncio.new_event_loop())
    watcher=threading.Thread(target=monitor,daemon=True)
    watcher.start()
    def trial(l,b,topic,arm,output,verify=False,inspect=False,input_ids=None):
        tag=f'{l}-{b}-{topic}-{arm}-{output}-{int(verify)}'
        ctl=dict(L=l,B=b,topic=topic,mode=arm,output=output,verify=verify,tag=tag,inspect=inspect)
        (out/'control.json').write_text(json.dumps(ctl))
        ids=prompts(tok,l,b,topic) if input_ids is None else input_ids
        prompt_digest=hashlib.sha256(json.dumps(ids).encode()).hexdigest()
        initial=energy()
        t=time.monotonic()
        result=engine.generate(input_ids=ids,sampling_params=dict(temperature=0,max_new_tokens=output,ignore_eos=True))
        elapsed=time.monotonic()-t
        joules=[e-i for e,i in zip(energy(),initial)]
        assert len(result)==b and all(r['meta_info']['prompt_tokens']==l and r['meta_info']['completion_tokens']==output and r['meta_info']['cached_tokens']==0 and len(r['output_ids'])==output for r in result)
        with (out/'trials.jsonl').open('a') as f:f.write(json.dumps(dict(**ctl,start=t,joules=joules,prompt_sha256=prompt_digest,seconds=elapsed,ids=[r['output_ids'] for r in result]))+'\n')
        return [r['output_ids'] for r in result]
    try:
        shapes=[(l,b) for l in [64,512,2048] for b in BATCHES]+[(8192,1)]
        if os.environ.get('SHAPES'): shapes=[tuple(map(int,p.split('x'))) for p in os.environ['SHAPES'].split(',')]
        steps=int(os.getenv('OUTPUT','64'))
        for b in BATCHES:
            for arm in modes:
                if arm in ('local','tagged','reuse','o_fused'): trial(64,b,91,arm,2,True)
                trial(64,b,92,arm,5)
                trial(128,b,93,arm,5,inspect=True)
            print('verified',b)
        for l,b in shapes:
            ids=prompts(tok,l,b,94)
            trial(l,b,94,'native',3,input_ids=ids)
            for r in range(int(os.getenv('REPS','3'))):
                topic=r*3
                ids=prompts(tok,l,b,topic)
                offset=(r//2*3)%len(modes)
                order=modes[offset:]+modes[:offset]
                if r%2:order=order[::-1]
                # At smaller batch the two new tagged implementations are identical.
                if b!=32:order=tuple(a for a in order if a!='reuse')
                answers={arm:trial(l,b,topic,arm,steps,input_ids=ids) for arm in order}
                counts={arm:sum(a==c for a,c in zip(answers['native'],answers[arm],strict=True)) for arm in order}
                print(l,b,topic,counts,flush=True)
                for arm in order:
                    if counts[arm]!=b:
                        failed.append(dict(length=l,batch=b,topic=topic,mode=arm,exact=counts[arm]))
        (out/'sequence-gate.json').write_text(json.dumps(dict(passed=not failed,failed=failed),indent=2))
    finally:
        stop.set()
        watcher.join()
        engine.shutdown()

if __name__=='__main__': main()
