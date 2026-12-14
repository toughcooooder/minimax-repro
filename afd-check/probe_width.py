# Scan arithmetic orders supported by the existing kernel, not latency.
from model import load,tokens,rms,t
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path('rounding').resolve()))
from search_math import pack,dll
def scan(kind):
    c,A,F,head=load(kind,1)
    a=A[0]
    x=rms(head['emb'][tokens(kind,128,128)[:,-1]],a['inp'],c)
    w=a['qkv']
    n,k=w.shape
    packed=pack(w)
    for b in [32,64,128]:
        ref=x[:b]@w.T
        y=t.empty_like(ref)
        scores=[]
        for s in range(1,10):
            choices={1,2,4,8,16,*[((k//16+s*i-1)//(s*i))*i for i in (1,2,4,8)]} if s!=1 else {1}
            for ch in sorted(choices):
                if ch*(s-1)>=k//16:continue
                for red in ([0] if s==1 else [0,2]):
                    for i in range(0,b,8):
                        assert not dll.probe(x[i:].data_ptr(),packed.data_ptr(),y[i:].data_ptr(),n,k,8,s,ch,0,red,t.cuda.current_stream().cuda_stream)
                    scores.append((int((ref!=y).sum()),s,ch,red))
        scores.sort()
        print(kind,b,scores[:3],flush=True)
        yield dict(model_hidden=k,name='qkv',n=n,b=b,eligible=scores[0][1:] if scores[0][0]==0 else None,best=scores[:3])
with t.inference_mode():
    plans=[p for kind in ('moe','dense') for p in scan(kind)]
Path('rounding/tp1.json').write_text(json.dumps(plans,indent=2))
