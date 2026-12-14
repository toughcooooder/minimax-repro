from quick import *
import json,csv
from pathlib import Path
def context(i):
 path=Path('gpu'+str(i));o=Path('analysis'+str(i))
 t,h,g,c,f,q=fetch(str(path))
 meta=json.load(open(o/'summary.json'));cfg=json.load(open(path/'result.json'))
 start=cfg['start_mono']-round(meta['host_start_ms']*1e6)
 times=(t.astype(np.int64)-start)*1e-6
 ts=times.mean(axis=1)
 sel=(times[:,0]>=0)&(times[:,1]<=meta['gpu_span_ms'])
 ix=np.r_[True,np.any(np.diff(np.c_[g[:,[1,2,4,5]],f[:,2],c[:,[1,2,61,68,77,80,90]]],axis=0),axis=1)]
 metrics=np.loadtxt(o/'nsys_metrics.csv',skiprows=1,delimiter=',')
 return path,o,times,h,g,c,f,q,ix,sel,metrics
def check(i):
 path,o,t,h,g,c,f,q,ix,sel,mt=context(i); ts=t.mean(1)
 use=ix&sel
 print(o,len(ts),sum(ix),sum(sel),sum(use),np.percentile(np.diff(ts[use]),[1,10,50,90,99,100]),np.percentile((t[:,1]-t[:,0])[sel],[10,50,90,99]))
 print('measured W, raw, B, fb, core, coreB, k, model,freq,smoothed')
 print(np.round(np.percentile(np.c_[g[:,2]/1000,g[:,5]/1000,g[:,1]/1000,f[:,2]/1000,c[:,2]/1000,c[:,1]/1000,c[:,90],c[:,68],c[:,77],c[:,61]/1000][use],[0,50,100],axis=0),2))
 print('fraction clipped',np.mean(g[use,1]==412500))
 E=g[use,4];M=g[use,2];tt=ts[use];sm=c[use,61]/1e3
 for offset in [0,2,4,6,8,10,12,14,16,18,20]:
  j=np.minimum(np.searchsorted(mt[:,0],tt+offset),len(mt)-1)
  err=abs(sm-mt[j,1])
  print(offset,np.round([np.median(err),np.mean(err),np.mean(err<8),np.mean(err<=15)],2))
 j=np.arange(43,len(E))
 print('43-window',sum((np.cumsum(np.r_[0,M-400000])[43:]-np.cumsum(np.r_[0,M-400000])[:-43])==E[42:]),len(E)-42)
 for l in (42,43,44):
  d=E[l:]-E[l-1:-1]-M[l:]+M[:-l]
  print(l,len(d),np.sum(d==0),np.percentile(np.abs(d),[25,50,90]))
 q0=np.where(np.diff(sm)!=0)[0]+1
 target=c[use,77]
 smooth=np.where(target[1:]>sm[:-1],np.floor((target[1:]+sm[:-1]+1)/2),target[1:])
 bad=np.where(sm[1:]!=smooth)[0]+1
 print('smoothed mismatches',np.stack((bad,tt[bad],tt[bad]-tt[bad-1],sm[bad-1],target[bad],sm[bad]),1))
 p=list(csv.DictReader(open(o/'power.csv')))
 py=np.array([float(x['watts']) for x in p]);pt=np.array([float(x['t_ms']) for x in p])
 diff=np.array([np.min(abs(pt[abs(py*1000-m)<.1]-x),initial=1e4) for m,x in zip(M,tt)])
 print('exact NVML sample within 15ms,25ms,60ms', np.sum(diff<15),np.sum(diff<25),np.sum(diff<60))
 print('first status dips',np.c_[tt,M,sm,target,g[use,1],f[use,2],c[use,90]][18:25])
if __name__=='__main__':
 for i in [0,1]:check(i)
