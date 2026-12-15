from common import *
out=[];layers=[]
traces=[]
for phase in ['results','verify']:
 for board,model in enumerate(models):
  t,f=getclock(board,root if phase=="results" else root/"verify")
  print(model,t[0],t[-1],len(t),np.median(np.diff(t))*1000,f.min(),f.max(),max(np.diff(t))*1e3)
  for r in read(root/phase/model/'profile.jsonl'):
   if r['phase'] not in ('sweep','check') or r['t0']<t[0] or r['t1']>t[-1]:continue
   start=r['t0'];end=r['t1']
   row=dict(model=model,**attrs(r),**stats(t,f,start,end))
   out.append(row)
   print(r['tag'],*[round(row[k],2) for k in ['mean','p10','p50','p90','min','max','under90_pct','under95_pct']])
   ts=(t-start)*1000
   sel=(ts>=0)&(ts<r['ms']);tt,ff=ts[sel],f[sel]
   edges=np.r_[0,(tt[1:]+tt[:-1])*.5,r['ms']]
   area=np.r_[0,np.cumsum(np.diff(edges)*ff)]
   def mean(a,b):return (np.interp(b,edges,area)-np.interp(a,edges,area))/(b-a)
   for i in range([64,48][board]):
    spans={k:(a,a+dt) for j,k,a,dt in r['events'] if j==i}
    record=dict(model=model,B=r['B'],L=r['L'],tag=r['tag'],layer=i)
    for k,(a,b) in spans.items():
     record[k+'_start']=a;record[k+'_end']=b;record[k+'_MHz']=mean(a,b)
    a,b=spans['mlp']
    edges20=np.linspace(a,b,21)
    traces.append(dict(model=model,B=r['B'],L=r['L'],tag=r['tag'],layer=i,**{f'bin{j}':mean(edges20[j],edges20[j+1]) for j in range(20)}))
    record['mlp_first25']=mean(a,a+(b-a)*.25);record['mlp_last25']=mean(b-(b-a)*.25,b)
    layers.append(record)
   sub=[x for x in layers if x['tag']==r['tag'] and x['model']==model]
   print('layer medians',*[round(st.median(x[k] for x in sub),1) for k in ['qkv_proj_MHz','attn_MHz','o_proj_MHz','mlp_MHz','mlp_first25','mlp_last25']])
save('high.csv',out);save('layers.csv',layers)

save('traces.csv',traces)
def brief(li):
 drops=[x['mlp_first25']-x['mlp_last25'] for x in li]
 return dict(layers=len(li),ms=st.median(x['mlp_end']-x['mlp_start'] for x in li),
             delta_MHz=st.median(drops),above30=sum(d>30 for d in drops),positive=sum(d>0 for d in drops),
             above50=sum(d>50 for d in drops),p10_MHz=np.percentile(drops,10),p90_MHz=np.percentile(drops,90))
records=[]
for r in out:
 records.append(dict(model=r['model'],B=r['B'],L=r['L'],tag=r['tag'],**brief([x for x in layers if x['model']==r['model'] and x['tag']==r['tag']])))
save('ffn.csv',records)
assert len([r for r in records if r['tag'].startswith('check')])==14
