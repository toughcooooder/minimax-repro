"""Offline phase alignment. No GPU bindings. Original step detector plus controls."""
from pathlib import Path
import numpy as np, csv, hashlib, json, os
here=Path(__file__).resolve().parent
source=here.parent/'minimax-repro'
gpu=source/'A800-DVFS-实卡'
res=here/'timing'
res.mkdir(exist_ok=True)
def input_file(path):
    f=gpu/path
    digest=hashlib.sha256(f.read_bytes()).hexdigest()
    assert any(l.split()[0]==digest and l.split()[-1]==str(f.relative_to(source)) for l in (source/'SHA256SUMS').read_text().splitlines())
    return f
def read(path):
    return np.loadtxt(input_file(path),skiprows=1,delimiter=',',dtype=np.int64)
def save(name,rows):
    with (res/(name+'.csv')).open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=rows[0]);w.writeheader();w.writerows(rows)
def events(m):
    b=read(m+'/samples.csv')
    assert np.all(b[:,2]==0) and np.all(b[:,0]==1000*b[:,1]-b[:,5]) and np.all(np.diff(b[:,0])>0)
    clocks=read(m+'/cycles.csv').reshape(-1,1401,6)
    assert np.all(clocks[:,:,1]==np.arange(1401))
    scores={}
    for h in clocks:
        j=int(h[0,0])
        assert np.all(h[:,0]==j) and np.ptp(h[:,5])==0 and np.ptp(h[:,2])==0
        t=h[:,3]-h[0,3]
        assert np.all(np.diff(t)>0)
        f=np.diff(h[:,4])/np.diff(t)*1e3
        for width in (2,4,6):
            indices=np.flatnonzero((t>=5e6)&(t<=115e6))
            drops=sorted([(f[i-width:i].mean()-f[i:i+width].mean(),i) for i in indices],reverse=True)
            sel=[]
            for drop,i in drops:
                if drop<20:break
                if any(abs(t[i]-prev)<=6e6 for prev in sel):continue
                sel.append(t[i])
                x=h[0,2]+t[i]
                k=np.searchsorted(b[:,0],x,side='right')-1
                assert 0<=k<len(b)-1
                lag=(x-b[k,0])/1e6; interval=(b[k+1,0]-b[k,0])/1e6
                scores.setdefault(width,[]).append(dict(mode=m,phase=j,side='first' if j%4==1 else 'second',
                    t_ms=t[i]/1e6,drop_MHz=drop,host_est_ns=x,sample_ns=b[k,0],power_mW=b[k,3],
                    lag_ms=lag,interval_ms=interval,fraction=lag/interval,buffer_read_lag_ms=(b[k,4]-x)/1e6))
    return scores,b,clocks
def stats(rows):
    w=np.array([r['fraction'] for r in rows])
    lag=np.array([r['lag_ms'] for r in rows])
    return dict(events=len(rows),phases=len(set(r['phase'] for r in rows)),min_ms=min(lag),p25_ms=np.percentile(lag,25),
                median_ms=np.median(lag),p75_ms=np.percentile(lag,75),max_ms=max(lag),in_1_7=int(np.sum((lag>=1)&(lag<=7))),
                R=abs(np.exp(2j*np.pi*w).mean()))
def controls(rows,b):
    z=np.exp(2j*np.pi*np.array([r['fraction'] for r in rows]))
    groups=np.array([r['phase'] for r in rows])
    group_z=np.array([z[groups==j].mean() for j in np.unique(groups)])
    obs=abs(group_z.mean())
    # Each launch gets one independent rotation. Each launch has equal weight.
    rng=np.random.default_rng(5509007)
    null=np.abs((np.exp(2j*np.pi*rng.random((20000,len(group_z))))*group_z).mean(axis=1))
    x=np.array([r['host_est_ns'] for r in rows])
    def concentration(a):
        return abs(np.mean([a[groups==i].mean() for i in np.unique(groups)]))
    fixed=[concentration(np.exp(2j*np.pi*((x-x[0])/1e6)/period)) for period in [20,np.median(np.diff(b[:,0]))/1e6]]
    shifted=[]
    for s in [-1500,-1200,-900,-600,-300,300,600,900,1200,1500]:
        y=x+int(s*1e6)
        k=np.searchsorted(b[:,0],y,side='right')-1
        ok=(k>=0)&(k<len(b)-1)
        a=np.exp(2j*np.pi*(y[ok]-b[k[ok],0])/(b[k[ok]+1,0]-b[k[ok],0]))
        shifted.append(dict(offset_ms=s,events=int(ok.sum()),R=abs(a.mean())))
    return dict(equal_phase_R=float(obs),rotation_null_q99=float(np.percentile(null,99)),
                rotation_tail_fraction=float((np.sum(null>=obs)+1)/20001),fixed20_R=float(fixed[0]),fixed_median_R=float(fixed[1]),
                time_shifts=shifted)
def run():
    rows=[];summary=[];sensitivity=[];control={}
    published=list(csv.DictReader(input_file('steps.csv').open()))
    for m in ('lite','probe'):
        s,b,c=events(m)
        for width in s:
            for threshold in (20,25,35,45):
                subset=[r for r in s[width] if r['drop_MHz']>=threshold]
                sensitivity.append(dict(mode=m,width=width,threshold=threshold,**stats(subset)))
        picked=sorted([r for r in s[4] if r['drop_MHz']>=25],key=lambda r:(r['phase'],r['t_ms']))
        rows+=picked
        ref=[(int(r['phase']),float(r['time_ms']),float(r['drop_MHz'])) for r in published if r['mode']==m]
        got=[(r['phase'],r['t_ms'],r['drop_MHz']) for r in picked if r['side']=='second']
        assert len(ref)==len(got) and np.allclose(got,ref,rtol=0,atol=1e-6)
        for side in ('second','first','all'):
            chosen=[r for r in picked if side=='all' or r['side']==side]
            summary.append(dict(mode=m,side=side,**stats(chosen)))
            control[m+'_'+side]=controls(chosen,b)
        control[m+'_clock']=dict(clock_offset_range_ns=int(np.ptp(b[:,5])),launch_device_offset_span_ms=np.ptp(c[:,0,3]-c[:,0,2])/1e6,
            buffer_poll_after=int(sum(r['buffer_read_lag_ms']>0 for r in picked)),sample_dt_ms=np.median(np.diff(b[:,0]))/1e6,
            step_dt_ms=np.median(np.diff(c[:,:,3],axis=1))/1e6)
    save('events',rows);save('summary',summary);save('sensitivity',sensitivity)
    (res/'controls.json').write_text(json.dumps(control,indent=2))
    for m in ('lite','probe'):
        selected=[q for q in sensitivity if q['mode']==m]
        print(m,'R across 12 settings',min(q['R'] for q in selected),max(q['R'] for q in selected))
        print(control[m+'_clock'],{k:v for k,v in control[m+'_all'].items() if k!='time_shifts'})
    return rows
if __name__=='__main__':run()
