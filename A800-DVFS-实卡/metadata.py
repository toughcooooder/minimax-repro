from fit import *
import hashlib
checks={}
for f in ['最终复核','前瞻结束']:
 for l in Path('证据/'+f+'.txt').read_text().splitlines():
  if '.csv' in l:
   h,path=l.split();assert hashlib.sha256(Path(path).read_bytes()).hexdigest()==h;checks[path]=h
assert len(checks)==41
rows=[]
for i in ['sweep','mid','history','probe','lite','crosscheck','layouts','perm','novel','prospective']:
 for t in ('before','after'):
  tx=Path(i+'/'+t+'.txt').read_text();assert 'GPU-REDACTED-01' in tx and '92.00.A4.00.0D' in tx
 n=data(i,'nvml');p=data(i,'samples');q=data(i,'phase');assert np.all(n[:,12]==300000) and np.all(np.isin(n[:,6],[0,4]));rows.append([i,len(q),int(q[:,4].sum()),round((q[-1,3]-q[0,2])/1e9,3),int(n[:,7].max()),len(n),len(p),np.median(np.diff(p[:,1]))/1000])
save('runs','run phases GEMMs elapsed_s peak_C nvml_n buffer_n dt_ms',rows);print('41 matching files; total GEMMs',sum(r[2] for r in rows),'total s',sum(r[3] for r in rows))
