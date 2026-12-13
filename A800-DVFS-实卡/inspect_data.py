from collections import Counter
import csv,sys,statistics as S
for d in sys.argv[1:]:
 def rd(file):return [[float(v) for v in r]for r in list(csv.reader(open(d+'/'+file+'.csv')))[1:]]
 nv=rd('nvml');vf=rd('vf');pw=rd('samples');print(d,len(nv),len(vf),len(pw),Counter(i[2]for i in pw));
 for i,x,a,b,count in rd('phase'):
  N=[r for r in nv if a+1.5e9<r[0]<b-100000000];V=[r for r in vf if a+1.5e9<r[0]<b-100000000];p=[r[3]for r in pw if a+1.5e9<r[0]<b-100000000 and r[2]==0];
  if len(N)>0 and p and V: print(int(i),int(x),round(N[0][7]),round(N[-1][7]),round(S.mean(p)/1e3,1),round(S.mean(r[3] for r in N),1),round(S.median(r[-1]for r in V),2),round(100*S.mean(bool(int(r[6])&4)for r in N)),round(count*1e9/(b-a),1))
