"""Passive dual GPU sampling and isolated, idle-only GA100 GEMM collection."""
from pathlib import Path
from datetime import datetime
import argparse, csv, os, subprocess as sp, threading, time, hashlib
import numpy as np
root=Path(__file__).resolve().parent
bins=root/'bin'
programs={'passive':'passive','sweep':'load','mid':'load','history':'load','probe':'probed','lite':'lowpoll','crosscheck':'load','layouts':'layout_run','perm':'permute_run','novel':'novel_run','prospective':'future_run'}
def smi(index,*flags):
    return sp.check_output(['nvidia-smi','-i',str(index),*flags],text=True)
def monitor(proc,path):
    with path.open('w',newline='') as stream:
        w=csv.writer(stream)
        w.writerow(['begin_ns','end_ns','gr','sm','mV'])
        a=g=s=None
        for line in proc.stdout:
            t=time.monotonic_ns()
            x=line.strip()
            if x.startswith('GPU 0000'): a=t;g=s=None
            if x.startswith('Graphics ') and 'MHz' in x and g is None:g=int(x.split()[-2])
            if x.startswith('SM ') and 'MHz' in x and s is None:s=int(x.split()[-2])
            if x.startswith('Graphics ') and 'mV' in x and all([a,s,g]):
                w.writerow([a,t,g,s,float(x.split()[-2])])
def capture(index,mode,out):
    active=mode!='passive'
    info=smi(index,'--query-gpu=uuid,name,pci.bus_id,vbios_version,power.limit,enforced.power.limit,utilization.gpu','--format=csv,noheader,nounits').strip().split(', ')
    uid,name,pci,bios,cap,enforced,util=info
    if name!='NVIDIA A100-SXM4-80GB' or pci!=['00000000:00:08.0','00000000:00:09.0'][index] or bios!='92.00.45.00.05' or float(cap)!=400 or float(enforced)!=400:
        raise SystemExit('Unexpected board identity or limit')
    apps=smi(uid,'--query-compute-apps=pid','--format=csv,noheader').strip()
    if active and (apps or int(util)):
        raise SystemExit(f'GPU{index} busy. No CUDA workload started.')
    print('GPU',index,mode,out,flush=True)
    out.mkdir(parents=True,exist_ok=False)
    (out/'before.txt').write_text(smi(uid,'-q'))
    (out/'source.txt').write_text(f'{datetime.now().astimezone().isoformat()}\n{pci} {mode}\nnvidia-smi -q, -q -d CLOCK,VOLTAGE and NVML\nsysfs rom visible: {Path("/sys/bus/pci/devices",pci[4:],"rom").exists()}\n')
    (out/'supported.csv').write_text(smi(uid,'--query-supported-clocks=mem,gr','--format=csv'))
    p=None
    try:
        if mode!='lite':
            p=sp.Popen(['stdbuf','-oL','nvidia-smi','-i',uid,'-q','-d','CLOCK,VOLTAGE','-lms','6'],text=True,stdout=sp.PIPE)
            thread=threading.Thread(target=monitor,args=(p,out/'vf.csv'));thread.start()
        cmd=[bins/programs[mode]]
        if not active:cmd.append(uid)
        with (out/'run.log').open('w') as log:
            sp.run(cmd,cwd=out,env=dict(os.environ,CUDA_VISIBLE_DEVICES=uid),input=(bins/(mode+'.plan')).read_bytes() if active else b'',stdout=log,stderr=sp.STDOUT,check=True,timeout=190)
    finally:
        if p is not None:p.terminate();p.wait();thread.join()
        (out/'after.txt').write_text(smi(uid,'-q'))
    def load(stem):return np.loadtxt(out/(stem+'.csv'),delimiter=',',skiprows=1,ndmin=2)
    n=load('nvml'); b=load('samples')
    power=b[(b[:,2]==0)&(b[:,0]>=n[0,0])&(b[:,0]<=n[-1,0])]
    assert len(power)>0 and np.all(n[:,12]==400000)
    print(len(n),'NVML rows,',len(power),'in-window power samples, mean W',round(power[:,3].mean()/1000,2),'SM range',n[:,3].min(),n[:,3].max())
    if mode!='lite':
        v=load('vf')
        valid=v[(v[:,2]==v[:,3])&(v[:,1]-v[:,0]<40e6)&(v[:,0]>=n[0,0])&(v[:,1]<=n[-1,0])]
        assert len(valid)>0
        print(len(valid),'paired readings, voltage range mV',valid[:,4].min(),valid[:,4].max())
    if active:
        phase=load('phase')
        assert len(phase)==len((bins/(mode+'.plan')).read_text().splitlines()) and phase[:,4].sum()>0
        print(int(phase[:,4].sum()),'GEMMs')
    (out/'SHA256SUMS').write_text(''.join(f'{hashlib.sha256(f.read_bytes()).hexdigest()}  {f.name}\n' for f in sorted(out.iterdir()) if f.is_file()))
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('gpu',type=int,choices=[0,1])
    ap.add_argument('mode',choices=programs)
    a=ap.parse_args()
    capture(a.gpu,a.mode,root/f'gpu{a.gpu}'/(datetime.now().strftime('%Y%m%d-%H%M%S')+'-'+a.mode))
