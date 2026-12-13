from find import *
import sys,collections
r=collections.defaultdict(set)
for line in open('work/rxref'):
 a,x,y=line.split();r[int(a,16)].add(x)
for m in re.finditer(b'[ -~]{5,}',b):
 t=m[0].decode();a=va(m.start())
 if re.search(sys.argv[1],t,re.I):print('%x'%a,','.join(sorted(r[a])),t)
