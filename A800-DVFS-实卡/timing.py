from fit import *
summary=[]
for d in ['lite','probe']:
 C=data(d,'cycles');R=data('.',d+'_gaps');p=data(d,'samples');q=data(d,'phase');
 for width in [2,4,6]:
  for threshold in [20,25,35,45]:
   first=[];dt=[];peaks=[]
   for j,gap,*_ in R:
    if gap<80:continue
    c=C[C[:,0]==j];t=(c[:,3]-c[0,3])*1e-6;f=np.diff(c[:,4])/np.diff(t)/1e3
    candidates=sorted([(np.mean(f[i-width:i])-np.mean(f[i:i+width]),t[i]) for i in range(width,len(f)-width) if 5<=t[i]<=115],reverse=True);sel=[]
    for drop,at in candidates:
     if drop<threshold:break
     if all(abs(at-other)>6 for other in sel):sel.append(at)
    if sel:first.append(min(sel));peaks.append(sel[0]);dt.extend(np.diff(sorted(sel)))
   summary.append([d,width,threshold,len(first),np.median(first),np.median(peaks),len(dt),np.median(dt),*np.percentile(dt,[25,75])]);
   if width==4 and threshold==25:print(summary[-1]);
save('sensitivity','run n_per_side threshold_MHz n_events median_first_ms median_largest_ms n_intervals median_interval_ms p25 p75',summary)
