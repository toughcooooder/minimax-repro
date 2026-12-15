import sys,sqlite3,json,csv,gzip
from pathlib import Path
import numpy as np
d=Path(sys.argv[1])
out=Path(sys.argv[2]) if len(sys.argv)>2 else Path.cwd()
db=sqlite3.connect(f'file:{d}/clock.sqlite?mode=ro',uri=True)
rows=db.execute("select start,text from NVTX_EVENTS where text like 'stamp_%'").fetchall()
anchors={int(s.split('_')[1]):ts for ts,s in rows}
host=[list(map(int,line.split())) for line in (d/'clock.log').read_text().splitlines() if len(line.split())==2 and all(v.isdigit() for v in line.split())]
matches=[(a,b,anchors[a]) for a,b in host if a in anchors]
assert len(matches)>50
lo=max(a-t for a,b,t in matches)
hi=min(b-t for a,b,t in matches)
print('anchors',len(matches),lo,hi,'width ns',hi-lo)
assert lo<=hi and hi-lo<100000
with open(out/'anchors.csv','w') as f:
 print('mono_begin_ns,mono_end_ns,nsys_ns',file=f)
 csv.writer(f).writerows(matches)
offset=(lo+hi)//2
for tid,name in db.execute("SELECT typeId,metricName FROM TARGET_INFO_GPU_METRICS WHERE metricId=0"):
 assert name.startswith('GPC Clock')
 gpu=tid%65536
 print(tid,gpu,name)
 assert gpu in (0,1)
 with gzip.open(out/f'gpc{gpu}.csv.gz','wt') as f:
  print('mono_ns,GPC_Hz',file=f)
  for t,y in db.execute('SELECT timestamp,value FROM GPU_METRICS WHERE metricId=0 AND typeId=? ORDER BY timestamp',(tid,)):
   print(t+offset,y,sep=',',file=f)
