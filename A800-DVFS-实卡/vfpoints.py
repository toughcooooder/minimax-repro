from fit import *
sets=collections.defaultdict(list);quick=collections.defaultdict(list);rows=[]
for d in ('sweep','mid','crosscheck'):
 n=data(d,'nvml');q=data(d,'phase');v=data(d,'vf');
 for j,x,a,b,m in q:
  if x<0:continue
  for t,z,f,s,V in win(v,a+1e9,b-100e6):
   if f!=s or z-t>40e6: continue
   quick[int(f)].append(V);w=win(n,t-35e6,z+35e6)
   if len(w)<5 or w[0,0]>t-15e6 or w[-1,0]<z+15e6 or max(np.diff(w[:,0]))>25e6 or not np.all(w[:,3:5]==f):continue
   sets[int(f)].append(V);rows.append([d,int(j),int(t),int(z),int(f),V,w[:,7].mean(),int(x)])
save('vf_matched','run phase start_ns end_ns MHz mV temp_C B_pct',rows)
res=[]
for f,y in sorted(quick.items()):
 z=sets[f];res.append([f,len(y),np.median(y),len(z),*(np.percentile(z,[10,50,90]) if z else ['','',''])]);
save('vf_observed','MHz all_n all_median_mV stable_n stable_p10_mV stable_median_mV stable_p90_mV',res)
print('accepted',len(rows),'of',sum(map(len,quick.values())),'bins',sum(bool(x) for x in sets.values()))
