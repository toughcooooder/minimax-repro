"""Separate sustained load check with model weights and synthetic activations. No model changes."""
from full import M,BOARD,OUT,json,csv,time
from pathlib import Path
from safetensors import safe_open
import torch,pynvml as nv,statistics as st
nv.nvmlInit()
dev=nv.nvmlDeviceGetHandleByIndex(BOARD)
torch.backends.cuda.matmul.allow_bf16_reduced_precision_reduction=False
torch.manual_seed(334)
p=Path('/data/wly/models')/M
idx=json.loads((p/'model.safetensors.index.json').read_text())['weight_map']
ctl=json.loads((OUT/'ctrl.json').read_text())
def load(i,k):
    name=f'model.layers.{i}.self_attn.{k}_proj.weight'
    with safe_open(str(p/idx[name]),framework='pt',device='cpu') as f:
        return f.get_tensor(name).cuda()
weights=[(torch.cat([load(i,k) for k in 'qkv']),load(i,'o')) for i in [0,1,17,33]]
graphs={}; keep=[]
for a in 'AZ':
    inputs=[[(torch.randn if a=='A' else torch.zeros)((4096 if a=='A' else ctl[k],w.size(1)),device='cuda',dtype=w.dtype)
        for k,w in zip(['qkv_proj','o_proj'],pair)] for pair in weights]
    keep.append(inputs)
    def chain():
        for xpair,pair in zip(inputs,weights):
            for x,w in zip(xpair,pair):torch.nn.functional.linear(x,w)
    for i in range(5):chain()
    g=torch.cuda.CUDAGraph()
    with torch.cuda.graph(g):chain()
    graphs[a]=g
with (OUT/'continuous_windows.csv').open('x',newline='') as f:
    w=csv.writer(f)
    w.writerow(['block','pos','arm','calls','seconds','board_W','ms_pair','mJ_pair'])
    for b in range(4):
        for j,a in enumerate('ABBA'.replace('B','Z') if b%2==0 else 'ZAAZ'):
            assert len(nv.nvmlDeviceGetComputeRunningProcesses(dev))==1
            def run():
                for _ in range(2 if M=='Qwen3-32B' else 10):graphs[a].replay()
                torch.cuda.synchronize()
            start=time.monotonic()
            while time.monotonic()-start<.35:run()
            t0=time.monotonic()
            points=[]
            cnt=3 if M=='Qwen3-32B' else 14
            def push():
                for _ in range(cnt): graphs[a].replay()
                event=torch.cuda.Event(enable_timing=True);event.record()
                return event
            first=torch.cuda.Event(enable_timing=True)
            first.record()
            head=push()
            tail=push()
            while time.monotonic()-t0<1.3:
                head.synchronize()
                done=head
                head,tail=tail,push()
                energy=nv.nvmlDeviceGetTotalEnergyConsumption(dev)
                t=time.monotonic()-t0
                points.append([t,energy])
            tail.synchronize()
            with (OUT/'continuous_points.jsonl').open('a') as raw: print(json.dumps([b,j,a,points]),file=raw)
            t,e=zip(*points)
            watts=st.linear_regression(t,e).slope/1000
            calls=len(t)*4*cnt
            dt=first.elapsed_time(done)/calls
            w.writerow([b,j,a,calls,t[-1],watts,dt,watts*dt])
            f.flush()
