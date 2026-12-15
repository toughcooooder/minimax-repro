from pathlib import Path
import numpy as np,csv,json,statistics as st
root=Path(__file__).resolve().parent
models=['Qwen3-32B','Qwen3-30B-A3B']
def read(f):
 return list(map(json.loads,f.open()))
def save(name,lines):
 with (root/name).open('w',newline='') as f:
  w=csv.DictWriter(f,fieldnames=list(lines[0]))
  w.writeheader();w.writerows(lines)
def stats(t,f,lo,hi):
 # Clip first and last cells to the event window.
 valid=(t>=lo)&(t<hi)
 tx=t[valid];freq=f[valid]
 assert len(freq)>0
 weights=np.diff(np.r_[lo,(tx[1:]+tx[:-1])/2,hi])
 idx=np.argsort(freq)
 cum=np.cumsum(weights[idx]); qs=freq[idx[np.searchsorted(cum,(hi-lo)*np.array([.1,.5,.9]))]]
 return dict(mean=np.average(freq,weights=weights),p10=qs[0],p50=qs[1],p90=qs[2],min=freq.min(),max=freq.max(),under90_ms=weights[freq<1269].sum()*1000,
             under90_pct=100*weights[freq<1269].sum()/(hi-lo),under95_pct=100*weights[freq<1339.5].sum()/(hi-lo),n=len(freq),dt_ms=np.median(np.diff(tx))*1000)
def attrs(r):return {k:r[k] for k in ['tag','phase','block','B','L','arm','ms','actual_rows','peak_MiB']}
def getclock(board,folder=root):
 x=np.loadtxt(folder/f'gpc{board}.csv.gz',delimiter=',',skiprows=1)
 return x[:,0]*1e-9,x[:,1]*1e-6
