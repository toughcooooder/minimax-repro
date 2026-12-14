from pathlib import Path
import numpy as np, json,csv,hashlib
from quick import fetch
here=Path(__file__).resolve().parent
def unwrap(d):
 b=np.fromfile(d/'thermal.bin','<u4').reshape(-1,103)
 t=b[:,:4].copy().view('<i8')
 T=b[:,8:8+14*3:3].astype(int)
 z=np.fromfile(d/'vf.bin','<u4').reshape(-1,4+65+33*128)
 u=z[:,:4].copy().view('<i8')
 v=z[:,69:].reshape(-1,128,33)
 assert np.all(z[:,5:9]==0xffffffff) and np.all(b[:,5]==0x3fff)
 assert np.all(v[:,:,1]==np.arange(450000,1250000,6250))
 assert np.all(v[:,:,2]==v[:,:,7]) and np.all(np.diff(v[:,:,2].astype(int),axis=1)>=0)
 return t,T,u,v[:,:,2].astype(int)
def make(i):
 d=here/'hold'/f'gpu{i}'
 t,h,g,c,f,q=fetch(str(d))
 a,T,u,v=unwrap(d)
 assert len(t)==len(a) and np.all(t[:,1]<=a[:,0]) and np.all(t[1:,0]>=a[:-1,1])
 cfg=json.load(open(d/'result.json'));summary=json.load(open(d.parent/f'analysis{i}/summary.json'))
 start=cfg['start_mono']-round(summary['host_start_ms']*1e6)
 r=(t.astype(np.int64)-start)/1e6
 s=np.r_[True,np.any(np.diff(np.c_[g[:,[1,2,4,5]],f[:,2],c[:,[1,2,61,68,77,80,90]]],axis=0),axis=1)]
 ind=np.flatnonzero(s&(r[:,0]>=0)&(r[:,1]<=summary['gpu_span_ms']))
 assert np.all(t[ind,0]>=u[0,1])
 pm=list(csv.DictReader(open(d/'power.csv')))
 pt=np.array([int(p['mono_ns']) for p in pm])
 w=np.array([round(float(p['watts'])*1000) for p in pm])
 j=np.array([np.argmin(np.where(w==g[k,2],abs(pt-int(t[k].mean())),1e17)) for k in ind])
 print('nvml join',i,len(j),sum(w[j]==g[ind,2]),np.max(abs(pt[j]-t[ind].mean(1)))*1e-6, np.unique(np.diff(j),return_counts=True))
 np.savez_compressed(here/f'gpu{i}/holdout.npz',t=t.astype('int64')-start,a=a-start,T=T,u=u-start,v=v,g=g[:,:48],f=f[:,:48],c=c[:,:92],q=q[:,:92],ind=ind,nvml_idx=j,pt=pt-start,w=w,group=h[:,:5])
 print('frames',len(t),'VF tables',len(v),'distinct',len(np.unique(v,axis=0)),'thermal range',T.min(0)/256,T.max(0)/256)
if __name__=='__main__':
 import sys
 for a in sys.argv[1:]:make(int(a))
