from pathlib import Path
import sqlite3,sys,csv
def query(s,params=()):return db.execute(s,params).fetchall()
def unite(ints):
 runs=[]
 for a,b in sorted(ints):
  if runs and a<=runs[-1][1]:runs[-1][1]=max(b,runs[-1][1])
  else:runs.append([a,b])
 return sum(b-a for a,b in runs)/1e6
summary=[];events=[]
for path in sys.argv[1:]:
 db=sqlite3.connect('file:'+path+'?mode=ro',uri=True)
 ranges=query("SELECT start,end,coalesce(text,s.value) FROM NVTX_EVENTS n LEFT JOIN StringIds s ON s.id=n.textId WHERE end IS NOT NULL")
 for a,b,label in ranges:
  if not label or not label.startswith('AFD:'):continue
  name=label[4:]
  ks=query('SELECT start,end,deviceId FROM CUPTI_ACTIVITY_KIND_KERNEL WHERE start>=? and end<=?',(a,b))
  ix=[[(x,y) for x,y,k in ks if k==i] for i in (0,1)]
  gpu0,gpu1=map(unite,ix)
  assert gpu0 and gpu1
  both=unite(ix[0]+ix[1])
  overlap=max(0.,gpu0+gpu1-both)
  summary.append([name,(b-a)*1e-6,gpu0,gpu1,overlap,(b-a)*1e-6-both])
  for x,y,k in ks:events.append([name,k,(x-a)*1e-6,(y-x)*1e-6])
print(summary)
assert len(summary)==3
with open('data/trace.csv','w') as f:
 w=csv.writer(f);w.writerow(['mode','ms','attention_ms','ffn_ms','both_ms','no_kernel_ms']);w.writerows(summary)
with open('data/nodes.csv','w') as f:
 w=csv.writer(f);w.writerow(['mode','gpu','start_ms','dur_ms']);w.writerows(events)
