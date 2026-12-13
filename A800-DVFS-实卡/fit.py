import csv, numpy as np, statistics as st, collections, pathlib, json,os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
def data(d,f):return np.loadtxt(d+'/'+f+'.csv',delimiter=',',skiprows=1,ndmin=2)
def save(fname,columns,items):
 with open(fname+'.csv','w',newline='') as f:
  w=csv.writer(f);w.writerow(columns.split());w.writerows(items)
def win(A,l,h):return A[(A[:,0]>=l)&(A[:,0]<h)]
def phase_stats(d):
 nv=data(d,'nvml');p=data(d,'samples');p=p[p[:,2]==0];V=data(d,'vf');assert np.all(nv[:,12]==300000);assert np.all(np.diff(p[:,1])>0)
 assert 'GPU-REDACTED-01' in Path(d+'/before.txt').read_text()
 print(d,'temp',nv[:,7].min(),nv[:,7].max(),'reasons',np.unique(nv[:,6]),'P dt',np.percentile(np.diff(p[:,0])*.000001,[10,50,90]),'V dt',np.median(np.diff(V[:,0])*1e-6))
 for j,r,a,b,m in data(d,'phase'):
  if r<0:continue
  l=max(a,b-2e9);h=b-0.05e9;N=win(nv,l,h);P=win(p,l,h);v=win(V,l,h);v=v[(v[:,2]==v[:,3])&((v[:,1]-v[:,0])<40e6)]
  f=np.mean(N[:,3]);mv=np.mean(v[:,4]);T=np.mean(N[:,7]);power=np.mean(P[:,3])/1000
  yield [int(j),r,T,power,f,mv,np.mean((N[:,6].astype(int)&4)>0),m*1e9/(b-a),len(P),len(v),np.std(N[:,3]),np.median(v[:,4]),np.median(N[:,3]),power*1e6/(f*mv**2)]
if __name__=='__main__':
 tr,te=[np.array(list(phase_stats(d))) for d in ['sweep','mid']];cols='phase B_pct temp_C sample_W SM_mean_MHz voltage_mean_mV SWcap_fraction whole_GEMM_s sample_n voltage_n SM_sd voltage_median_mV SM_median_MHz board_index'
 for d,r in [('train',tr),('test',te)]:save(d,cols,r)
 def features(q,t):return np.stack([np.ones_like(q),q/100,(t-55)],axis=-1)
 A=features(tr[:,1],tr[:,2]);B=features(te[:,1],te[:,2]);out={}
 for i,k in [(4,'freq'),(5,'volt'),(7,'throughput')]:
  beta=np.linalg.lstsq(A,tr[:,i],rcond=None)[0];pred=B@beta;error=pred-te[:,i];out[k]=dict(coefficients=beta.tolist(),mae=np.mean(abs(error)),rmse=np.mean(error**2)**.5,worst=max(abs(error)))
  if i==4:pf=pred
  if i==5:pv=pred
 save('heldout','phase B_pct temp_C measured_MHz predict_MHz measured_mV predict_mV',np.c_[te[:,:3],te[:,4],pf,te[:,5],pv]);print(out);Path('fit.json').write_text(json.dumps(out,indent=2))
 for x in sorted(set(tr[:,1])):
  print(x,np.round(tr[tr[:,1]==x].mean(axis=0)[2:8],3))
