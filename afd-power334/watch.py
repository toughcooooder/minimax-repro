from engine import *
import pynvml as nv, threading, csv, hashlib,sys
nv.nvmlInit()
devices=[nv.nvmlDeviceGetHandleByIndex(i) for i in range(2)]
def check(start=False):
 for dev in devices:
  assert nv.nvmlDeviceGetEnforcedPowerLimit(dev)==400000
  assert nv.nvmlDeviceGetTemperature(dev,0)<80
  assert all(not start and x.pid==os.getpid() for x in nv.nvmlDeviceGetComputeRunningProcesses(dev)), 'other compute job'
def energy():
 return [nv.nvmlDeviceGetTotalEnergyConsumption(dev) for dev in devices]
class Measure:
 def __init__(self,tag):
  self.dir=Path('data')/tag
  self.dir.mkdir(exist_ok=False)
  self.end=threading.Event()
  self.threads=[threading.Thread(target=self.observe,args=(i,),daemon=True) for i in range(2)]
  for w in self.threads:w.start()
 def observe(self,i):
  d=devices[i]
  with (self.dir/f'gpu{i}.csv').open('x',buffering=1) as fp:
   w=csv.writer(fp);w.writerow(['ts','MHz','W','temp','reason','mJ','start','end'])
   while not self.end.is_set():
    a=time.monotonic();mhz=nv.nvmlDeviceGetClockInfo(d,nv.NVML_CLOCK_SM);b=time.monotonic()
    w.writerow([(a+b)*.5,mhz,nv.nvmlDeviceGetPowerUsage(d)/1000,nv.nvmlDeviceGetTemperature(d,0),nv.nvmlDeviceGetCurrentClocksThrottleReasons(d),nv.nvmlDeviceGetTotalEnergyConsumption(d),a,b])
    self.end.wait(.004)
 def run(self,name,g,r,steps=1):
  check()
  assert all(w.is_alive() for w in self.threads)
  ev=[t.cuda.Event(enable_timing=True) for _ in range(steps+1)]
  for x in ev:x.record()
  sync();e=energy();a=time.monotonic();ev[0].record()
  for k in range(steps):g.replay();ev[k+1].record()
  sync();b=time.monotonic();e2=energy()
  row=dict(name=name,block=r,t0=a,t1=b,ms=ev[0].elapsed_time(ev[-1]),step=[x.elapsed_time(y) for x,y in zip(ev,ev[1:])],J=[(w-v)/1000 for v,w in zip(e,e2)])
  print(name,r,round(row['ms'],2),row['J'],flush=True)
  return row
 def save(self,row):
  with (self.dir/'runs.jsonl').open('a') as f:print(json.dumps(row),file=f)
 def close(self):
  self.end.set()
  for w in self.threads:w.join()
