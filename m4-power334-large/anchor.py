from ctypes import CDLL,c_char_p
import time,json,sys
mark=CDLL('/usr/local/cuda/lib64/libnvToolsExt.so').nvtxMarkA
mark.argtypes=[c_char_p]
t0=time.monotonic()
while time.monotonic()-t0<float(sys.argv[1]):
    t=time.monotonic_ns()
    mark(('stamp_'+str(t)).encode())
    print(t,time.monotonic_ns(),flush=True)
    time.sleep(.25)
