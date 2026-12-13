from fit import *
d='history';q=data(d,'phase');n=data(d,'nvml');p=data(d,'samples');vf=data(d,'vf');print('peak T',max(n[:,7]),'reasons',set(n[:,6]),'samples',len(p));result=[]
for k in range(2,len(q),4):
 j,r,a,b,m=q[k];gap=(a-q[k-2,3])/1e6;rec=[int(j),gap,q[k-1,3]*1.e-6-q[k-1,2]*1.e-6];
 for l,h in [(-300,-100),(-30,0),(0,80),(80,200),(200,500),(500,950),(950,1350),(1450,1950)]:
  w=win(n,a+l*1.e6,a+h*1.e6);rec.append(np.mean(w[:,3]) if len(w) else np.nan)
 early=win(p,a,a+150e6);w=win(n,a,a+500e6);v=win(vf,a,a+100e6)
 rec +=[max(early[:,3])/1e3,np.mean(w[:,7]),np.mean(v[:,4]) if len(v) else np.nan,m/(b-a)*1e9];result.append(rec);print(' '.join(str(round(i,1))for i in rec))
save('gaps','phase actual_gap_ms pause_ms prior300_100 pre30 f0_80 f80_200 f200_500 f500_950 f950_1350 f1450_1950 peak0_150_W temp_first500 V0_100_mV whole_GEMM_s',result)
