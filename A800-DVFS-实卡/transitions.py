from fit import *
from cycles import report
from contextlib import redirect_stdout
import io
allsteps=[];agg=[]
for d in ['lite','probe']:
 with redirect_stdout(io.StringIO()):rows=report(d)
 C=data(d,'cycles');P=data(d,'samples');print(d,'P period median',np.median(np.diff(P[:,1]))/1000)
 for j,gap,*_ in rows:
  c=C[C[:,0]==j];t=(c[:,3]-c[0,3])*1e-6;f=np.diff(c[:,4])/np.diff(t)/1000
  # 2ms boxcars ending/starting at t[i]; independent of power readout.
  scores=[(f[i-4:i].mean()-f[i:i+4].mean(),t[i]) for i in range(4,len(f)-4) if 5<=t[i]<=115];tops=[]
  for a,b in sorted(scores,reverse=True):
   if a<25:break
   if all(abs(b-k[1])>6 for k in tops):tops.append((a,b))
  tops.sort(key=lambda p:p[1]);
  for k,(step,x) in enumerate(tops):allsteps.append((d,int(j),gap,x,step,x-tops[k-1][1] if k else 0))
 for target in [0,10,40,90,250,1300] if d=='lite' else [35,90,250,1300]:
  r=rows[abs(rows[:,1]-target)<7];assert len(r)==4;print(target,r[:,1:].mean(axis=0).round(1));agg.append([d,target,len(r),*r[:,1:].mean(axis=0)])
save('gap_summary','mode target_pause_ms n gap_ms temp_C GPU0_10 GPU10_30 GPU30_80 GPU0_80 GPU80_160 GPU300_650 NVML0_80 NVML300_650 Ppeak150_W GEMM_s',agg)
save('steps','mode phase gap_ms time_ms drop_MHz delta_ms',allsteps)
for d in ['probe','lite','both']:
 z=[r for r in allsteps if (r[0]==d or d=='both') and r[2]>80];dt=np.array([r[5] for r in z if r[5]>0]);first=[r[3] for r in z if r[5]==0];print(d,'intervals',len(dt),np.percentile(dt,[10,25,50,75,90]),'count 17-23',sum(abs(dt-20)<=3),'first',len(first),np.percentile(first,[10,50,90]));
