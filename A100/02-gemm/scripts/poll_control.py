"""Paired control for polling bias, pinned to GPU 1, 400 W only."""
from comparison import *
import subprocess as sp,time,select
def collect():
    uid,name,pci,bios,cap,enforced,util=sp.check_output(['nvidia-smi','-i','1','--query-gpu=uuid,name,pci.bus_id,vbios_version,power.limit,enforced.power.limit,utilization.gpu','--format=csv,noheader,nounits'],text=True).strip().split(', ')
    assert name=='NVIDIA A100-SXM4-80GB' and pci=='00000000:00:09.0' and bios=='92.00.45.00.05' and float(cap)==float(enforced)==400
    args=['nvidia-smi','-i',uid]
    assert not int(util) and not sp.check_output(args+['--query-compute-apps=pid','--format=csv,noheader'],text=True).strip()
    d=here/'poll_control'
    d.mkdir()
    plan=[(100,False,5.0)]
    for k in range(4):
        for pct in ([0,100] if k%2==0 else [100,0]):
            for active in ([True,False] if k in (0,3) else [False,True]):plan.append((pct,active,3.4))
    (d/'plan.json').write_text(json.dumps(plan))
    with (d/'stderr.log').open('w') as log:
        child=sp.Popen([base/'a100/bin/load'],cwd=d,env=dict(os.environ,CUDA_VISIBLE_DEVICES=uid),stdin=sp.PIPE,stdout=sp.PIPE,stderr=log,bufsize=0)
        try:
            for i,(pct,active,sec) in enumerate(plan,1):
                assert child.poll() is None
                monitor=sp.Popen(args+['-q','-d','CLOCK,VOLTAGE','-lms','6'],stdout=sp.DEVNULL,stderr=log) if active else None
                try:
                    time.sleep(.15)
                    child.stdin.write(f'{pct} {sec}\n'.encode())
                    while True:
                        if not select.select([child.stdout],[],[],12)[0]:raise TimeoutError()
                        line=child.stdout.readline().decode().strip()
                        print(i,active,line,flush=True)
                        if line.startswith('bus 0000:00:09.0'):continue
                        assert line.startswith(str(i)+':')
                        break
                    if monitor:assert monitor.poll() is None
                finally:
                    if monitor:monitor.terminate();monitor.wait(timeout=5)
            child.stdin.close()
            assert child.wait(timeout=10)==0
        finally:
            if child.poll() is None:child.terminate();child.wait(timeout=5)
    (d/'SHA256SUMS').write_text(''.join(f'{hashlib.sha256(f.read_bytes()).hexdigest()}  {f.name}\n' for f in sorted(d.iterdir()) if f.is_file()))
def analyze():
    d=here/'poll_control'
    q=data(d,'phase');n=data(d,'nvml');p=data(d,'samples');p=p[p[:,2]==0]
    plan=json.loads((d/'plan.json').read_text())
    assert len(q)==len(plan)==17 and np.all(n[:,12]==400000)
    results=[]
    for (j,pct,a,b,g),(x,on,sec) in zip(q[1:],plan[1:]):
        assert pct==x and g>0
        N=win(n,b-2e9,b-5e7);P=win(p,b-2e9,b-5e7)
        results.append(dict(phase=int(j),pct=x,monitor=on,gemm_s=g*1e9/(b-a),SM=N[:,3].mean(),span_ms=np.median(N[:,1])/1000,dt_ms=np.median(np.diff(N[:,0]))/1e6,W=P[:,3].mean()/1000,temp_C=N[:,7].mean()))
    save('poll_control',results)
    for x in [0,100]:
        for on in [True,False]:
            rows=[r for r in results if r['pct']==x and r['monitor']==on]
            print(x,on,{k:round(np.mean([r[k] for r in rows]),3) for k in list(rows[0])[3:]})
    print('peak',max(n[:,7]),'reasons',np.unique(n[:,6]),'total',sum(q[:,4]))
if __name__=='__main__':
    if sys.argv[1:]==['collect']:collect()
    analyze()
