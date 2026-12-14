"""Compare regenerated A800 result tables against the checked-in publication."""
import csv, sys, math
from pathlib import Path
base=Path(__file__).resolve().parent
gold=base/'minimax-repro/A800-DVFS-实卡'
out=Path(sys.argv[1])/'A800-DVFS-实卡'
tables=0
for f in sorted(gold.glob('*.csv')):
    new=out/f.name
    x,y=[list(csv.reader(p.open())) for p in (f,new)]
    assert len(x)==len(y) and x[0]==y[0],f
    worst=0
    for i,(a,b) in enumerate(zip(x,y)):
        assert len(a)==len(b)
        for u,v in zip(a,b):
            if u==v:continue
            diff=abs(float(u)-float(v))
            assert diff<1e-8,(f,i,u,v,diff)
            worst=max(worst,diff)
    tables+=1
    if worst:print(f.name,'max abs diff',worst)
print(tables,'CSV tables verified')
d=list(csv.DictReader((out/'prospective_results.csv').open()))
errors=[float(r['abs_error']) for r in d]
assert len(d)==16 and round(sum(errors)/16,2)==4.76 and sum(e<=15 for e in errors)==15
p=list(csv.DictReader((out/'perm_results.csv').open()))
def mean(k,col):
    rows=[float(r[col]) for r in p if int(r['layout'])==k]
    assert len(rows)==4
    return sum(rows)/len(rows)
print('diagonal vs contiguous MHz',mean(3,'SM_mean_MHz')-mean(0,'SM_mean_MHz'),'throughput %',100*(mean(3,'GEMM_s')/mean(0,'GEMM_s')-1))
print('MAE MHz',sum(errors)/16,'15 MHz coverage',sum(e<=15 for e in errors),'/16')
