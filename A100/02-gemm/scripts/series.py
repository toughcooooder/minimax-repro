"""Ten original plans. Refit a card-specific model before starting prospective."""
import argparse, sys, hashlib, csv, json, time
from pathlib import Path
import numpy as np
from capture import root, bins, capture, programs, datetime
source=root.parent/'minimax-repro/A800-DVFS-实卡'
sys.path.insert(0,str(source))
import schedule

def load(path):
    return np.loadtxt(path,delimiter=',',skiprows=1,ndmin=2)

def extract(d,mode,limit):
    n=load(d/mode/'nvml.csv')
    q=load(d/mode/'phase.csv')
    v=load(d/mode/'vf.csv')
    b=load(d/mode/'samples.csv')
    assert np.all(n[:,12]==limit) and np.all(np.isin(n[:,6],[0,4]))
    rows=[]
    for r in q:
        j,x,a,end,c,k=r[:6]
        if x<0:continue
        T=r[6] if mode=='prospective' else n[n[:,0]+500*n[:,1]<a,7][-1]
        frac=x/16 if mode=='prospective' else x/100
        def window(arr):
            return arr[(arr[:,0]>=end-2e9)&(arr[:,0]<end-5e7)]
        N=window(n);V=window(v);P=window(b[b[:,2]==0])
        V=V[(V[:,2]==V[:,3])&(V[:,1]-V[:,0]<40e6)]
        assert len(N) and len(V) and len(P) and c>0
        rows.append((int(j),int(k),frac,T,N[:,3].mean(),P[:,3].mean()/1000,V[:,4].mean(),c*1e9/(end-a)))
    assert len(rows)==(36 if mode=='layouts' else 16)
    return np.array(rows)

def fit(d,out,limit):
    rows=extract(d,'layouts',limit)
    onehot=np.eye(4)[rows[:,1].astype(int)]
    x=np.c_[onehot,onehot*(rows[:,2:3]-.5),rows[:,3]-55]
    assert np.linalg.matrix_rank(x)==9
    beta=np.linalg.lstsq(x,rows[:,4],rcond=None)[0].tolist()
    f=out/'coeff.json'
    f.write_text(json.dumps(beta,indent=2))
    files=[f,Path(__file__),source/'schedule.py',bins/'future_run',bins/'prospective.plan']
    frozen={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in files}
    (out/'frozen.json').write_text(json.dumps(frozen,indent=2))
    return frozen

def score(d,out,limit,frozen):
    assert all(hashlib.sha256(Path(p).read_bytes()).hexdigest()==h for p,h in frozen.items())
    beta=json.loads((out/'coeff.json').read_text())
    rows=extract(d,'prospective',limit)
    y=np.array([schedule.predict(schedule.names[int(k)],x,t,beta) for _,k,x,t,*_ in rows])
    error=abs(y-rows[:,4])
    np.savetxt(out/'prediction.csv',np.c_[rows,y,error],delimiter=',',comments='',header='phase,layout,fraction,prior_C,observed_MHz,W,mV,GEMM_s,predicted_MHz,abs_error')
    print('MAE MHz',error.mean(),'max MHz',error.max(),'within 15 MHz',sum(error<=15),'/16')
    return error.mean()

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('target',choices=['replay','0','1'])
    target=ap.parse_args().target
    replay=target=='replay'
    out=root/('test-a800' if replay else 'gpu'+target)/datetime.now().strftime('%Y%m%d-%H%M%S-series')
    limit=300000 if replay else 400000
    d=source if replay else out
    if replay:out.mkdir(parents=True)
    for mode in list(programs)[1:]:
        if mode=='prospective':
            frozen=fit(d,out,limit)
        if not replay:
            capture(int(target),mode,out/mode)
            time.sleep(3)
    mae=score(d,out,limit,frozen)
    if replay:assert abs(mae-4.756251194013487)<1e-8
