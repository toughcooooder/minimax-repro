import ctypes as C
from pathlib import Path
import torch
import torch.distributed as dist

lib=C.CDLL(str(Path(__file__).resolve().with_name('libpage21.so')))
P,I,F=C.c_void_p,C.c_int,C.c_float
lib.make_mailbox.argtypes=[C.POINTER(P),P]
lib.open_mailbox.argtypes=[C.POINTER(P),P]
lib.close_mailbox.argtypes=[P,P]
lib.output_proj.argtypes=[P,P,P,I,I,I,P,P,I,P]
lib.input_proj.argtypes=[P]*12+[I]*4+[F,I,P]

def check(code):
    if code:
        raise RuntimeError(f'page21 CUDA runtime error {code}')

class Projection:
    """TP=2, one sequential decode stream per rank, full GQA heads."""
    def __init__(self,rank,group):
        self.rank=rank
        self.local,self.peer=P(),P()
        handle=C.create_string_buffer(64)
        check(lib.make_mailbox(C.byref(self.local),handle))
        handles=[None,None]
        dist.all_gather_object(handles,handle.raw,group=group)
        check(lib.open_mailbox(C.byref(self.peer),handles[1-rank]))
        self.scratch={}

    def output(self,x,w):
        b,k=x.shape
        n,k2=w.shape
        assert k==k2 and x.is_contiguous() and w.is_contiguous() and x.dtype==w.dtype==torch.bfloat16
        y=x.new_empty((b,n))
        check(lib.output_proj(x.data_ptr(),w.data_ptr(),y.data_ptr(),b,n,k,self.local,self.peer,self.rank,
                              torch.cuda.current_stream().cuda_stream))
        return y

    def input(self,x,w,qw,kw,trig,pos,loc,kcache,vcache,qheads,kvheads,eps):
        b,k=x.shape
        assert b in (1,8) and k%256==0 and qw.numel()==kw.numel()==128
        assert x.dtype==w.dtype==qw.dtype==kw.dtype==torch.bfloat16 and trig.dtype==torch.float32
        assert pos.dtype==loc.dtype==torch.int64 and kcache.dtype==vcache.dtype
        assert all(t.is_contiguous() for t in (x,w,trig,pos,loc,kcache,vcache))
        assert w.shape==((qheads+kvheads*2)*128,k) and kcache.shape[1:]==(kvheads,128)
        formats={torch.bfloat16:0,torch.float8_e4m3fn:1,torch.float8_e5m2:2}
        key=(b,k,qheads,kvheads)
        if key not in self.scratch:
            heads=qheads+2*kvheads
            self.scratch[key]=(torch.empty((heads,k//256,b,128),device=x.device,dtype=torch.float32),
                               torch.zeros(heads,device=x.device,dtype=torch.int32))
        part,counters=self.scratch[key]
        q=x.new_empty((b,qheads*128))
        inputs=(x,w,qw,kw,trig,pos,loc,q,kcache,vcache,part,counters)
        check(lib.input_proj(*(t.data_ptr() for t in inputs),b,k,qheads,kvheads,eps,formats[kcache.dtype],
                             torch.cuda.current_stream().cuda_stream))
        return q

lib.input_epilogue.argtypes=[P]*9+[I]*3+[F,I,P,P,P]

def epilogue(x,qw,kw,trig,pos,loc,kcache,vcache,qheads,kvheads,eps,extend=False):
    b=x.shape[0]
    q=x.new_empty((b,qheads*128))
    fmt={torch.bfloat16:0,torch.float8_e4m3fn:1,torch.float8_e5m2:2}[kcache.dtype]
    assert loc.dtype==pos.dtype==torch.int64 and kcache.shape[1:]==(kvheads,128)
    assert x.is_contiguous() and trig.dtype==torch.float32 and vcache.dtype==kcache.dtype
    tensors=(x,qw,kw,trig,pos,loc,q,kcache,vcache)
    kv=[x.new_empty((b,kvheads,128)) for _ in range(2)] if extend else []
    buffers=[t.data_ptr() for t in kv] if kv else [None,None]
    check(lib.input_epilogue(*(t.data_ptr() for t in tensors),b,qheads,kvheads,eps,fmt,
                             *buffers,torch.cuda.current_stream().cuda_stream))
    return (q,*kv) if extend else q
