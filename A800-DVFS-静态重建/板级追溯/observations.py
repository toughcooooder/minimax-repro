"""Offline summaries only. Same-board snapshots and separate, weaker attributions for traces."""
from pathlib import Path
import csv,hashlib,re,bisect,collections,math,decimal
out=Path(__file__).resolve().parent;root=out.parents[1];d=root/'Downloads/逆向/a800-pm/data';pulse=root/'A800-调频反汇编/GPU1脉冲实验'
sources={}
def read(p):
 b=p.read_bytes();sources[str(p.relative_to(root) if root in p.parents else p.relative_to(Path.home()))]=hashlib.sha256(b).hexdigest();return b.decode()
def save(fn,rows):
 with (out/fn).open('w',newline='') as f:csv.writer(f).writerows(rows)
shots=[['source','bus','VBIOS','part_no','graphics_MHz','SM_MHz','graphics_mV','temperature_C']];ids=set()
for p in sorted([*pulse.rglob('*-gpu-before.txt'),*pulse.rglob('*-gpu-after.txt'),d/'gpu1_query.txt']):
 t=read(p);v=lambda key:re.search('^ +'+key+r' +: (\S+)',t,re.M)[1];bus=re.search(r'^GPU (\S+)',t,re.M)[1];ids.add(v('GPU UUID'));assert bus.endswith('37:00.0') and v('VBIOS Version')=='92.00.A4.00.0D'
 shots.append([p.name,bus,v('VBIOS Version'),v('Board Part Number'),v('Graphics'),v('SM'),re.search(r'Graphics +: ([.0-9]+) mV',t)[1],v('GPU Current Temp')])
assert len(ids)==1;save('同卡快照.csv',shots)
support=read(root/'A800-调频反汇编/控制链/GPU1板卡与支持频率.txt');freq=[int(x) for x in re.findall(r'^1512 MHz, (\d+) MHz',support,re.M)];assert freq==list(range(1410,209,-15))
allrows=[['file','t_ns','reported_mV','stable_SM_MHz','limit_mW','temp_C','window_ms','n_freq_samples']];summary=[['file','window_ms','limit_mW','sm_MHz','graphics_mV','samples']];V=[]
for name in ['hr_step','hr_small']:
 r=list(csv.DictReader(read(d/(name+'.csv')).splitlines()));t=[int(x['t_ns']) for x in r];assert t==sorted(t)
 v=[(int(decimal.Decimal(a)*10**9),float(b))for a,b in (x.split() for x in read(d/(name+'_volt.csv')).splitlines())];V.extend(int(y*1000) for _,y in v)
 for ms in [50,100,150]:
  c=collections.Counter();w=ms*1000000
  for a,b in v:
   l=bisect.bisect_left(t,a-w);u=bisect.bisect_right(t,a+w)
   if u-l<2*ms*.9 or t[l]>a-w+5000000 or t[u-1]<a+w-5000000 or max(y-x for x,y in zip(t[l:u-1],t[l+1:u]))>5000000: continue
   f={(int(i['sm_mhz']),int(i['limit_mw'])) for i in r[l:u]}
   if len(f)!=1:continue
   mhz,limit=f.pop();c[limit,mhz,b]+=1
   allrows.append([name,a,b,mhz,limit,r[bisect.bisect_left(t,a)]['temp_c'],ms,u-l])
  if ms==100:print(name,len(v),sum(c.values()),sorted(c.items()))
  summary.extend([[name,ms,*k,n] for k,n in sorted(c.items())])
print('voltage grid uV',math.gcd(*[abs(x-V[0]) for x in V]),'samples',len(V));save('配对明细.csv',allrows);save('分档观测.csv',summary);save('输入散列.csv',[['source','sha256'],*sources.items()]);print('unique GPU UUIDs in snapshots',len(ids));print('frequency count',len(freq))
