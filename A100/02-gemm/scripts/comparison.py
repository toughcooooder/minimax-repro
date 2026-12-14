"""Offline reports for matched GA100 plans. Run only on saved records."""
from pathlib import Path
import numpy as np
import csv,hashlib,json,sys,os
here=Path(__file__).resolve().parent
base=here.parents[2]
source=base/'minimax-repro/A800-DVFS-实卡'
target=here.parent/'20261213-191152-series'
out=here/'analysis'
out.mkdir(exist_ok=True)
runs=['sweep','mid','history','probe','lite','crosscheck','layouts','perm','novel','prospective']
layout_names=['contiguous','columns','rows','diagonal']
def datasets():
    records=[('A800_300',source,300),('A100_400',target,400)]
    if (here/'control300').is_dir():records.append(('A100_300',here/'control300',300))
    return records
def data(d,name,dtype=float):
    return np.loadtxt(d/(name+'.csv'),delimiter=',',skiprows=1,ndmin=2,dtype=dtype)
def win(a,start,end):
    return a[(a[:,0]>=start)&(a[:,0]<end)]
def save(name,rows):
    if not rows:return
    with (out/(name+'.csv')).open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=rows[0])
        w.writeheader();w.writerows(rows)
def ready(d):
    return (d/'SHA256SUMS').exists() or (d.parent==source and (d/'after.txt').exists())
def check(d,cap):
    if d.parent==source:return
    for row in (d/'SHA256SUMS').read_text().splitlines():
        h,path=row.split(maxsplit=1)
        assert hashlib.sha256((d/path).read_bytes()).hexdigest()==h
    snaps=[(d/(f+'.txt')).read_text() for f in ('before','after')]
    for snap in snaps:
        assert '00:09.0' in snap and '92.00.45.00.05' in snap and 'NVIDIA A100-SXM4-80GB' in snap
    assert (d/'run.log').read_text().startswith('bus 0000:00:09.0, cuBLAS 120405')
    assert 'contention detected' not in (d/'run.log').read_text()
def report():
    tables=[]; phases=[]; stable=[]
    for label,path,cap in datasets():
        for mode in runs:
            d=path/mode
            if not ready(d):continue
            check(d,cap)
            n=data(d,'nvml');q=data(d,'phase');p=data(d,'samples')
            p=p[p[:,2]==0]
            assert len(q)>0 and np.all(n[:,12]==cap*1000) and np.max(n[:,7])<80
            assert np.all(np.diff(n[:,0])>0) and np.all(np.diff(p[:,1])>0)
            why=np.unique(n[:,6]).astype(int)
            v=data(d,'vf') if mode!='lite' else None
            powers=win(p,n[0,0],n[-1,0])
            tables.append(dict(card=label,mode=mode,phases=len(q),gemms=int(q[:,4].sum()),elapsed_s=(q[-1,3]-q[0,2])/1e9,
                peak_C=int(max(n[:,7])),reasons=' '.join(map(str,why)),host_n=len(n),power_n=len(powers),vf_n=len(v) if v is not None else 0,
                nvml_dt_ms=np.median(np.diff(n[:,0]))/1e6,power_dt_ms=np.median(np.diff(p[:,1]))/1000))
            if mode in ('history','probe','lite'):continue
            v=v[(v[:,2]==v[:,3])&(v[:,1]-v[:,0]<4e7)]
            for line in q:
                j,r,a,b,g=line[:5]
                if r<0:continue
                k=int(line[5]) if len(line)>=6 else 0
                if mode=='novel':r=37.5 if r==37 else 62.5
                if mode=='prospective':r=r*100/16
                l,h=b-2e9,b-5e7
                N,V,P=[win(z,l,h) for z in [n,v,p]]
                assert len(N) and len(V) and len(P) and g
                t0=line[6] if len(line)>6 else n[n[:,0]+500*n[:,1]<a,7][-1]
                phases.append(dict(card=label,mode=mode,phase=int(j),layout=layout_names[k],pct=r,prior_C=t0,temp_C=N[:,7].mean(),
                    W=P[:,3].mean()/1000,SM_MHz=N[:,3].mean(),mV=V[:,4].mean(),gemm_s=g*1e9/(b-a),
                    cap_ratio=np.mean((N[:,6].astype(int)&4)!=0),clock_sd_MHz=N[:,3].std(),power_n=len(P),vf_n=len(V)))
                if mode not in ('sweep','mid','crosscheck'):continue
                for x,y,f,s,mv in win(v,a+1e9,b-1e8):
                    z=win(n,x-35e6,y+35e6)
                    if len(z)<5 or z[0,0]>x-15e6 or z[-1,0]<y+15e6 or max(np.diff(z[:,0]))>25e6 or not np.all(z[:,3:5]==f):continue
                    stable.append(dict(card=label,mode=mode,phase=int(j),MHz=int(f),mV=mv,temp_C=z[:,7].mean()))
    save('runs',tables);save('phases',phases);save('stable',stable)
    grouped=[];vf=[];paired=[]
    for label,path,cap in datasets():
        curves={r['MHz'] for r in stable if r['card']==label}
        for f in sorted(curves):
            z=[r['mV'] for r in stable if r['card']==label and r['MHz']==f]
            vf.append(dict(card=label,MHz=f,n=len(z),p10_mV=np.percentile(z,10),median_mV=np.median(z),p90_mV=np.percentile(z,90)))
        for m in ['sweep','mid','crosscheck','layouts','perm','novel','prospective']:
            z=[r for r in phases if r['mode']==m and r['card']==label]
            if not z:continue
            for x in sorted(set(r['pct'] for r in z)):
                for name in layout_names:
                    block=[r for r in z if r['pct']==x and r['layout']==name]
                    if not block:continue
                    agg={k:np.mean([r[k] for r in block]) for k in ('temp_C','W','SM_MHz','mV','gemm_s','cap_ratio')}
                    grouped.append(dict(card=label,mode=m,pct=x,layout=name,n=len(block),**agg))
            if m=='perm':
                assert len(z)==16
                for i in range(4):
                    sub={r['layout']:r for r in z[4*i:4*i+4]}
                    assert len(sub)==4
                    ref=sub['contiguous'];dia=sub['diagonal']
                    delta={'delta_'+k:dia[k]-ref[k] for k in ('SM_MHz','W','temp_C','mV','gemm_s')}
                    paired.append(dict(card=label,block=i+1,**delta,delta_pct=100*(dia['gemm_s']/ref['gemm_s']-1)))
    save('grouped',grouped);save('vf',vf);save('perm_pairs',paired)
    for label,path,cap in datasets():
        t=[r for r in tables if r['card']==label]
        if t:print(label,len(t),'runs',sum(r['gemms'] for r in t),'GEMMs',max(r['peak_C'] for r in t),'C',sum(1 for r in vf if r['card']==label),'VF bins')
    return tables,phases,grouped
if __name__=='__main__':report()
