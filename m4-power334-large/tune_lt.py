import json
import os
import random
import statistics as st
import time
from pathlib import Path

import torch
import pynvml as nv
from safetensors import safe_open
from projection import project
from lt import config, plan


def main():
    shapes=(32768,) if os.environ['BOARD']=='0' else (32768,65536)
    model = os.environ['MODEL']
    folder = Path('/data/wly/models')/model
    out = Path(os.environ['RESULT_ROOT'])/model
    out.mkdir(parents=True, exist_ok=True)
    torch.manual_seed(731)
    torch.backends.cuda.matmul.allow_bf16_reduced_precision_reduction=False
    nv.nvmlInit()
    board = nv.nvmlDeviceGetHandleByIndex(int(os.environ['BOARD']))
    index = json.loads((folder/'model.safetensors.index.json').read_text())['weight_map']
    weights=[]
    for layer in [0,1,17,33]:
        key=f'model.layers.{layer}.self_attn.o_proj.weight'
        with safe_open(str(folder/index[key]),framework='pt',device='cpu') as f:
            weights.append(f.get_tensor(key).cuda())
    packed=[w.t().contiguous().t() for w in weights]
    n,k = weights[0].shape
    picks, signatures = {}, {}
    rng=random.Random(51)
    for m in shapes:
        inputs=[torch.randn(m,k,device='cuda',dtype=torch.bfloat16) for _ in weights]
        shape=(m,n,k)
        count=plan(*shape)[1]
        measured={}
        graphs={}
        ref=project('native',inputs[0],weights[0]).float()
        for name in ['native','packed','group128','wide128']+[f'lt-{i}' for i in range(count)]:
            matmul=lambda i:project(name,inputs[i],weights[i],packed[i])
            z=matmul(0).float()
            rel=((z-ref).norm()/ref.norm()).item()
            if not rel < .006: continue
            g=torch.cuda.CUDAGraph()
            with torch.cuda.graph(g):
                for i in range(4): z=matmul(i)
            g.replay()
            torch.cuda.synchronize()
            times=[]
            for _ in range(2):
                left,right=(torch.cuda.Event(enable_timing=True) for _ in range(2))
                left.record()
                for _ in range(3): g.replay()
                right.record()
                right.synchronize()
                times.append(left.elapsed_time(right)/12)
            graphs[name]=g
            measured[name]=dict(exact=torch.equal(matmul(0).float(),ref),ms=st.median(times),rel_l2=rel)
            if name.startswith('lt-'):
                measured[name]['config']=config(shape,int(name[3:]))
        best=sorted((a for a in measured if a.startswith('lt-')),key=lambda a:measured[a]['ms'])[:4]
        candidates=['native','packed','group128','wide128']+best
        data=[]
        for rnd in range(3):
            order=candidates.copy()
            rng.shuffle(order)
            for name in order:
                assert len(nv.nvmlDeviceGetComputeRunningProcesses(board))==1
                graph=graphs[name]
                replays=max(1,round(40/(4*measured[name]['ms'])))
                def chunk():
                    for _ in range(replays): graph.replay()
                    torch.cuda.synchronize()
                for _ in range(8): chunk()
                # The board energy counter refreshes at ~10 Hz. Fit its slope over a sustained window.
                samples=[]
                start=time.monotonic()
                while time.monotonic()-start<1.05:
                    chunk()
                    energy=nv.nvmlDeviceGetTotalEnergyConsumption(board)
                    samples.append((time.monotonic()-start,energy))
                t=[s[0] for s in samples]
                e=[s[1]-samples[0][1] for s in samples]
                slope=st.linear_regression(t,e).slope
                calls=len(t)*4*replays
                data.append(dict(name=name,rnd=rnd,calls=calls,ms=t[-1]*1000/calls,
                                 mJ=slope*t[-1]/calls,samples=samples))
        energy={a:st.median(r['mJ'] for r in data if r['name']==a) for a in candidates}
        # Compare the lowest-energy explicit Lt kernel against the stock engine in a fresh serving run.
        valid=[a for a in best if measured[a]['exact']] or best
        pick=min(valid,key=energy.get)
        picks[m]=pick
        signatures[m]=measured[pick]['config']
        doc=dict(M=m,N=n,K=k,scan=measured,energy_mJ=energy,selected=pick,windows=data)
        (out/f'micro-{m}.json').write_text(json.dumps(doc,indent=2))
        print(model,m,pick,energy,flush=True)
    (out/'picks.json').write_text(json.dumps(picks,indent=2))
    (out/'signatures.json').write_text(json.dumps(signatures,indent=2))

if __name__=='__main__': main()
