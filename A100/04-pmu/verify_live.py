"""Verify the paired RM / NVML / Nsight captures. Offline only, no driver imports."""
from pathlib import Path
import numpy as np, csv, json, hashlib, struct,sys
from math_pmu import estimate,predict
root=Path(__file__).resolve().parent
def rows(p):
 with p.open() as f:return list(csv.DictReader(f))
def write(p,rr):
 with p.open('w',newline='') as f:
  w=csv.DictWriter(f,fieldnames=rr[0].keys());w.writeheader();w.writerows(rr)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def run(i):
 path=root/f'gpu{i}';o=root/f'analysis{i}';out=root/'verified';out.mkdir(exist_ok=True)
 packed=path/'status.npz'
 if not packed.exists():
  from quick import fetch
  t,h,g,c,f,q=fetch(str(path))
  np.savez_compressed(packed,t=t,h=h[:,:5],g=g[:,:48],c=c[:,:92],f=f[:,:48],q=q[:,:92])
 with np.load(packed,allow_pickle=False) as u:t,h,g,c,f,q=[u[k].astype('int64') for k in ('t','h','g','c','f','q')]
 info=(path/'info.bin').read_bytes()
 assert len(info)==0x1b28 and info[0]==48 and struct.unpack_from('<I',info,4)[0]==0x8087
 N,H,lo,hi=struct.unpack_from('<BBHH',info,0x54+2*176+0x20)
 assert (N,H,lo,hi)==(43,7,3072,4224)
 assert [info[0x54+j*0xb0+4] for j in (0,1,2,7,15)]==[11,3,0,4,11]
 assert np.all((g[:,0]==0)&(c[:,0]==11)&(f[:,0]==3)&(q[:,0]==11)&(h[:,1]==0x8087))
 cfg=json.loads((path/'result.json').read_text());meta=json.loads((o/'summary.json').read_text())
 assert (cfg['B'],cfg['L'],cfg['kv_layers'],cfg['decode_forwards'])==(8,4096,64,0)
 duration=meta['gpu_span_ms'];origin=cfg['start_mono']-round(meta['host_start_ms']*1e6)
 t=(t-origin)*1e-6;mid=t.mean(1)
 assert np.all(t[:,1]>=t[:,0]) and np.all(t[1:,0]>=t[:-1,1])
 sel=(t[:,0]>=0)&(t[:,1]<=duration)
 changes=np.r_[True,np.any(np.diff(np.c_[g[:,[1,2,4,5]],f[:,2],c[:,[1,2,61,68,77,80,90]]],axis=0),axis=1)]
 use=np.flatnonzero(sel&changes)
 pw=rows(path/'power.csv')
 pm=np.array([round(float(r['watts'])*1000) for r in pw],dtype=np.int64);pt=(np.array([int(r['mono_ns']) for r in pw])-origin)*1e-6
 assert np.all(np.diff(pt)>0)
 idx=[np.where((pm==g[z,2])&(abs(pt-mid[z])<45))[0] for z in use]
 assert all(len(j)>0 for j in idx)
 match=np.array([j[np.argmin(abs(pt[j]-mid[z]))] for z,j in zip(use,idx)])
 assert min(match)>=69 and min(np.diff(match))>0
 cum=np.cumsum(np.r_[0,pm-400000])
 def errs(lag,shift=0):
  end=match+1+shift
  return cum[end]-cum[end-lag]-g[use,4]
 assert np.all(errs(N)==0)
 tests=[dict(gpu=i,lag=k,exact=int(np.sum(errs(k)==0)),n=len(use),median_abs=float(np.median(abs(errs(k))))) for k in range(1,70)]
 write(out/f'gpu{i}_lag.csv',tests)
 L=g[:,43];raw=L-np.trunc(g[:,4]/H).astype('int64')
 budget=np.clip(raw,(L*lo+2048)>>12,(L*hi+2048)>>12)
 assert np.all((L==400000)&(g[:,5]==raw)&(g[:,1]==budget))
 assert np.all((g[:,2]==c[:,2]+f[:,2])&(c[:,1]==budget-f[:,2])&(c[:,1]==c[:,43]))
 assert np.all((h[:,3]==c[:,61])&(c[:,61]<=q[:,61])&(q[:,61]==1410000))
 for obj in [c,q]:
  assert np.all((obj[:,90]==obj[:,80])&(obj[:,73]==obj[:,2]))
  assert all(estimate(int(x[73]),int(x[71]),int(x[68]),int(x[72]))==x[90] for x in obj)
  assert all(predict(int(x[81]),int(x[80]),int(x[77]),int(x[82]))==x[83] for x in obj)
  assert np.all(obj[:,83]<=obj[:,1])
 alpha_hits={str(alpha):sum(int(predict(int(x[81]),int(x[80]),int(x[77]),int(x[82]),alpha)==x[83]) for x in c[use]) for alpha in [4096,5447,5448,5449]}
 limits=c[use,61]//1000;chosen=c[use,77]
 last=limits[:-1];target=chosen[1:]
 smooth=np.where(target>last,(last+target+1)//2,target)
 consecutive=np.diff(match)==1
 assert np.all(smooth[consecutive]==limits[1:][consecutive])
 assert np.all(limits==h[use,3]//1000)
 mt=np.loadtxt(o/'nsys_metrics.csv',delimiter=',',skiprows=1)
 kernels=rows(o/'kernels.csv');assert len(kernels)==3733
 start=np.array([float(v['start_ms']) for v in kernels]);end=np.array([float(v['end_ms']) for v in kernels])
 def clock(a):
  if a<mt[0,0] or a>mt[-1,0]:return None
  j=np.searchsorted(mt[:,0],a)
  return mt[j-int(a-mt[j-1,0]<mt[j,0]-a),1]
 result=[];previous=None
 for n,(z,j) in enumerate(zip(use,match)):
  moment=pt[j];r=np.searchsorted(start,moment,side='right')-1
  ok=r>=0 and moment<end[r]
  x=c[z]
  valid=(n>0 and bool(consecutive[n-1]))
  entry=dict(gpu=i,index=n,frame=int(z),sample=int(j),candidates=len(idx[n]),power_ms=round(moment,6),query_start_ms=round(t[z,0],6),query_end_ms=round(t[z,1],6),layer=int(kernels[r]['layer']) if ok else -1,op=kernels[r]['operation'] if ok else 'gap',
      board_mW=g[z,2],limit_mW=L[z],E_mW_samples=g[z,4],raw_mW=g[z,5],B_mW=g[z,1],FB_mW=f[z,2],core_mW=x[2],core_budget_mW=x[1],
      model_MHz=x[68],model_base_mW=x[71],model_mV=x[72],K=x[90],K_used=x[80],candidate_MHz=x[77],candidate_mV=x[82],candidate_base_mW=x[81],pred_mW=x[83],model_floor_raw=x[84],
      slot0_limit_MHz=limits[n],slot15_limit_MHz=q[z,61]//1000,group_limit_MHz=h[z,3]//1000,
      prior_limit_MHz=previous if valid else None,rule_MHz=smooth[n-1] if valid else None,
      direction=('up' if chosen[n]>previous else 'down' if chosen[n]<previous else 'flat') if valid else 'unknown',
      gpc_plus10_MHz=clock(moment+10),gpc_at_stamp_MHz=clock(moment),window43_ms=round(moment-pt[j-43],6))
  result.append(entry);previous=limits[n]
 write(out/f'gpu{i}_states.csv',result)
 def stat(a):
  return [round(float(x),4) for x in np.percentile(a,[0,50,100])]
 late=[abs(r['gpc_plus10_MHz']-r['slot0_limit_MHz']) for r in result if r['power_ms']>=600 and r['gpc_plus10_MHz'] is not None]
 early=[abs(r['gpc_plus10_MHz']-r['slot0_limit_MHz']) for r in result if r['power_ms']<600 and r['gpc_plus10_MHz'] is not None]
 s=dict(gpu=i,duration_ms=duration,raw_queries=len(t),queries_wholly_inside=int(sum(sel)),states=len(use),nvml_samples=int(sum((pt>=0)&(pt<duration))),matched_unique=sum(len(x)==1 for x in idx),
        aligned_endpoints_ms=[float(pt[match[0]]),float(pt[match[-1]])],lag43_matches=int(sum(errs(43)==0)),alpha_prediction_hits=alpha_hits,
        window_duration_ms=stat(pt[match]-pt[match-N]),query_ms=stat(t[sel,1]-t[sel,0]),adjacent=int(sum(consecutive)),skipped_pairs=int(sum(~consecutive)),
        up=int(sum(consecutive&(target>last))),down=int(sum(consecutive&(target<last))),flat=int(sum(consecutive&(target==last))),
        ceiling=int(sum(g[use,1]==412500)),B_W=stat(budget[use]/1000),core_budget_W=stat(c[use,1]/1000),fb_W=stat(f[use,2]/1000),K=stat(c[use,90]),limits_MHz=stat(limits),candidate_mV=stat(c[use,82]),early_mae=float(np.mean(early)),late_mae=float(np.mean(late)),late_n=len(late),late_15=sum(int(x<=15) for x in late),peak_temp=meta['peak_temp'])
 print(s);return s
if __name__=='__main__':
 assert sha(root/'gpu0/inputs.json')==sha(root/'gpu1/inputs.json')
 assert sha(root/'gpu0/info.bin')==sha(root/'gpu1/info.bin')
 s=[run(i) for i in (0,1)]
 (root/'verified/summary.json').write_text(json.dumps(s,indent=2))
