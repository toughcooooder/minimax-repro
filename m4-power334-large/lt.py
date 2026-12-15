import ctypes as ct
from functools import lru_cache
from pathlib import Path
import torch

lib = ct.CDLL(str(Path(__file__).with_name('libprojection_lt.so').resolve()))
ptr, integer = ct.c_void_p, ct.c_int
lib.create_plan.argtypes = [integer,integer,integer,ct.POINTER(integer)]
lib.create_plan.restype = ptr
lib.algorithm_config.argtypes = [ptr,integer,integer]
lib.execute_plan.argtypes = [ptr,integer,ptr,ptr,ptr,ptr]

@lru_cache(None)
def plan(m,n,k):
    count = integer()
    handle = lib.create_plan(m,n,k,ct.byref(count))
    assert handle and count.value
    return handle, count.value

def config(shape, index):
    handle, count = plan(*shape)
    assert 0<=index<count
    return [lib.algorithm_config(handle,index,a) for a in (0,1,2,4,6,3,5)]

def run(index, x, w):
    m,k = x.shape
    n = w.shape[0]
    handle,count=plan(m,n,k)
    y=x.new_empty((m,n))
    status=lib.execute_plan(handle,index,w.data_ptr(),x.data_ptr(),y.data_ptr(),torch.cuda.current_stream().cuda_stream)
    if status: raise RuntimeError(f'cuBLASLt error {status}')
    return y
