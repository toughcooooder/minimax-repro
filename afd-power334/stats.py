import csv,statistics as st,json,glob,numpy as np
from pathlib import Path
def read(p):return list(map(json.loads,p.open()))
def stats(d):
 samples=[np.genfromtxt(d/f'gpu{i}.csv',delimiter=',',names=True) for i in range(2)]
 vals=[]
 for row in read(d/'runs.jsonl'):
  if row['block']<0:continue
  a,b=row['t0'],row['t1']
  result=dict(tag=d.name,name=row['name'],block=row['block'],ms=row['ms'])
  for i,s in enumerate(samples):
   p=s[(s['ts']>=a)&(s['ts']<b)]
   assert len(p)>0
   ts=p['ts'];w=np.diff(np.r_[a,(ts[1:]+ts[:-1])*.5,b])
   h=p['MHz']
   for metric,x in dict(clock=np.average(h,weights=w),p10=np.percentile(h,10),watts=row['J'][i]/(b-a),
      capped=np.mean((p['reason'].astype(int)&4)!=0)*100,under95=np.average(h<1339.5,weights=w)*100,samples=len(p),
      energy=row['J'][i],deg=np.average(p['temp'],weights=w),memW=np.average(p['W'],weights=w)).items():result[metric+str(i)]=x
  vals.append(result)
 return vals
def aggregate(rows):
 for key in dict.fromkeys(x['name'] for x in rows):
  g=[x for x in rows if x['name']==key]
  r=dict(tag=g[0]['tag'],name=key,runs=len(g))
  for k in g[0]:
   if k not in ['block','name','tag']:r[k]=st.mean(x[k] for x in g)
  print(r['tag'],r['name'],r['runs'],*[round(r[k],2) for k in ['ms','clock0','clock1','watts0','watts1','capped0','capped1']])
  yield r
def write(p,rows):
 with open(p,'w') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
if __name__=='__main__':
 rows=[];summary=[]
 for d in sorted(Path('data').iterdir()):
  if not d.is_dir() or d.name.startswith('tune') or not (d/'runs.jsonl').exists():continue
  vals=stats(d);rows.extend(vals);summary.extend(aggregate(vals))
 write('runs.csv',rows);write('summary.csv',summary)
