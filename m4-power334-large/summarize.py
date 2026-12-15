from common import *
rows=[];paired=[];summ=[]
def mean(k,g):return st.mean(x[k] for x in g)
for i,model in enumerate(models):
 d=root/'results'/model
 out={r['tag']:r for r in read(d/'outputs.jsonl')}
 profiles=read(d/'profile.jsonl')
 assert len(profiles)==len(out)==(29,48)[i]
 samples=np.genfromtxt(d/'samples.csv',delimiter=',',names=True)
 clock,_=getclock(i)
 for r in profiles:
  assert r['actual_rows']==r['B']*r['L']
  if r['verify']:
   assert len(r['different'])==(64,48)[i] and not any(r['different'])
  a,b=r['t0'],r['t1']
  g=samples[(samples['time']>=a)&(samples['time']<b)]
  hz=stats(g['time'],g['MHz'],a,b)
  flag='full' if clock[0]<=a<b<=clock[-1] else 'none' if (b<clock[0] or a>clock[-1]) else 'part'
  parts={k:sum(x[3] for x in r['events'] if x[1]==k) for k in ['attn','o_proj','qkv_proj','mlp']}
  rows.append(dict(model=model,**attrs(r),**hz,**parts,cap_pct=100*g['cap'].mean(),temp=g['C'].mean(),W=g['W'].mean(),nsys=flag,wall=out[r['tag']]['wall']))
 for b,l in sorted(set((r['B'],r['L']) for r in rows if r['model']==model and r['phase']=='sweep'),key=lambda x:(x[0]*x[1],x[1])):
  group=[r for r in rows if r['model']==model and r['B']==b and r['L']==l]
  v=[r for r in group if r['phase']=='sweep']
  assert len(v)==3
  s=dict(model=model,B=b,L=l,rows=b*l,**{k:mean(k,v) for k in ['ms','mean','p10','p90','under90_ms','cap_pct','temp','W','o_proj','attn','mlp']},lowest=min(x['min'] for x in v),mean_range=min(x['mean'] for x in v),mean_max=max(x['mean'] for x in v),peak_MiB=max(x['peak_MiB'] for x in v))
  print(model,b,l,*[round(s[k],1) for k in ['ms','mean','p10','p90','under90_ms','cap_pct','temp','W','lowest']])
  summ.append(s)
  for block in (10,11,12):
   q=[r for r in group if r['phase']=='compare' and r['block']==block]
   if not q:continue
   assert len(q)==4 and len({str(out[r['tag']]['ids']) for r in q})==1
   a,c=([x for x in q if x['arm']==arm] for arm in 'AB')
   assert len(a)==len(c)==2
   p=dict(model=model,B=b,L=l,block=block,nsys=','.join(sorted(set(r['nsys'] for r in q))),A=mean('ms',a),B_ms=mean('ms',c),pct=100*(1-mean('ms',c)/mean('ms',a)),delta_MHz=mean('mean',c)-mean('mean',a))
   for k in ['o_proj','mlp','attn']:p[k+'_saved_ms']=mean(k,a)-mean(k,c) if block!=11 else ''
   paired.append(p)
   print(block,p['nsys'],round(p['pct'],3))
save('summary.csv',summ);save('all_runs.csv',rows);save('pairs.csv',paired)
