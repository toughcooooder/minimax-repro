import ctypes as C
import json
import os
from pathlib import Path
import torch
from engine import DEFAULT_TC_LIBRARY
from search_math import pack
library_name=os.environ.get('TC_LIBRARY',DEFAULT_TC_LIBRARY)
dll=C.CDLL(str(Path(__file__).resolve().with_name(library_name)))

P,I,F=C.c_void_p,C.c_int,C.c_float
dll.tc_output.argtypes=[P]*3+[I]*6+[P,P,I,P]
dll.simt_output.argtypes=[P]*3+[I]*7+[P,P,I,P]
dll.tc_input.argtypes=[P]*12+[I]*7+[F,I,P]

class Matched:
    def __init__(self,hidden):
        plans=json.loads(Path(__file__).with_name(os.environ.get('SCHEDULE_FILE','plans.json')).read_text())
        self.vector_simt=library_name=='libtensorcore_opt.so'
        self.plans={}
        self.staging={}
        for p in plans:
            if p['model_hidden']==hidden:
                if p['eligible'] is not None:
                    self.plans[p['name'],p['b']]=tuple(p['eligible'])

    def output(self,ops,x,w,original_weight):
        b,k=x.shape
        n=w.numel()//k
        y=x.new_empty((b,n))
        sched=self.plans['o',b]
        if len(sched)==5:
            code=dll.simt_output(x.data_ptr(),original_weight.data_ptr(),y.data_ptr(),n,k,*sched,ops.local,ops.peer,ops.rank,torch.cuda.current_stream().cuda_stream)
            if code: raise RuntimeError(f'simt_output CUDA status {code}')
            return y
        code=dll.tc_output(x.data_ptr(),w.data_ptr(),y.data_ptr(),n,k,b,*sched,ops.local,ops.peer,
                           ops.rank,torch.cuda.current_stream().cuda_stream)
        if code: raise RuntimeError(f'tc_output CUDA status {code}')
        return y

    def input(self,x,w,qw,kw,trig,pos,loc,kc,vc,qh,kh,eps):
        b,k=x.shape
        q=x.new_empty((b,qh*128))
        key=(b,qh,kh)
        if key not in self.staging:
            self.staging[key]=(x.new_empty((b,qh+2*kh,128)),torch.zeros(((b+7)//8)*(qh+2*kh),device=x.device,dtype=torch.int32))
        scratch,counts=self.staging[key]
        sched=self.plans['qkv',b]
        fmt={torch.bfloat16:0,torch.float8_e4m3fn:1,torch.float8_e5m2:2}[kc.dtype]
        tensors=(x,w,qw,kw,trig,pos,loc,q,kc,vc,scratch,counts)
        code=dll.tc_input(*(v.data_ptr() for v in tensors),k,b,qh,kh,*sched,eps,fmt,torch.cuda.current_stream().cuda_stream)
        if code: raise RuntimeError(f'tc_input CUDA status {code}')
        return q

tagged=C.CDLL(str(Path(__file__).resolve().with_name('libtagged.so')))
tagged.review_o.argtypes=[P,P,P,I,I,I,P,P,I,I,P]
def review_o(ops,x,w,wos,mode):
    b,k=x.shape
    n=w.numel()//k
    assert b in (1,8,32) and x.is_contiguous() and x.dtype==w.dtype==torch.bfloat16
    buf=wos if b==1 and k==2048 else w
    y=x.new_empty((b,n))
    status=tagged.review_o(x.data_ptr(),buf.data_ptr(),y.data_ptr(),n,k,b,ops.local,ops.peer,
                           ops.rank,{'local':0,'tagged':1,'reuse':2}[mode],torch.cuda.current_stream().cuda_stream)
    if status:raise RuntimeError(status)
    return y
