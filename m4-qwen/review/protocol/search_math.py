import ctypes as C
import json,os
from pathlib import Path
import torch

dll=C.CDLL(str(Path(__file__).resolve().with_name('libtensorcore.so')))
ptr=C.c_void_p
dll.probe.argtypes=[ptr]*3+[C.c_int]*7+[ptr]

def pack(w):
    n,k=w.shape
    return w.view(n//16,2,8,k//16,2,4,2).permute(0,3,2,5,4,1,6).contiguous()

def test():
    torch.manual_seed(73)
    output=[]
    for h,qh,kh in [(5120,32,4),(2048,16,2)]:
      for name,n,k in [('o',h,qh*128),('qkv',(qh+2*kh)*128,h)]:
        w=torch.randn(n,k,device='cuda',dtype=torch.bfloat16)*.015
        packed=pack(w)
        for b in (1,8):
            xs=[torch.randn(b,k,device='cuda',dtype=torch.bfloat16) for i in range(5)]
            refs=[torch.nn.functional.linear(x,w) for x in xs]
            y=torch.empty_like(refs[0])
            scores=[]
            for slices in (1,2,4,8,16):
                chunks=[1] if slices==1 else sorted({1,2,4,8,16,k//16//slices})
                for chunk in chunks:
                    for red in ([0] if slices==1 else [0,1,2]):
                        bad=0
                        for x,ref in zip(xs,refs):
                            assert dll.probe(x.data_ptr(),packed.data_ptr(),y.data_ptr(),n,k,b,slices,chunk,0,red,torch.cuda.current_stream().cuda_stream)==0
                            bad+=int((y!=ref).sum().item())
                        scores.append((bad,slices,chunk,red))
            scores.sort()
            row=dict(model_hidden=h,name=name,b=b,n=n,k=k,best=scores[:8],total=5*b*n)
            print(row,flush=True);output.append(row)
    Path('schedules.json').write_text(json.dumps(output,indent=2))
if __name__=='__main__': test()
