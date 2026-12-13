from fit import *
d='novel';n=data(d,'nvml');v=data(d,'vf');p=data(d,'samples');rows=[]
assert np.all(n[:,12]==300000) and np.all(p[:,2]==0);print('novel T',np.min(n[:,7]),np.max(n[:,7]),'reasons',set(n[:,6]))
for i,x,a,b,count,k in data(d,'phase'):
 if x<0:continue
 L,H=b-2e9,b-5e7;N=win(n,L,H);V=win(v,L,H);P=win(p,L,H);V=V[(V[:,2]==V[:,3])&((V[:,1]-V[:,0])<40e6)]
 rows.append([int(i),int((i-2)//4),int(k),(37.5 if x==37 else 62.5),N[:,7].mean(),P[:,3].mean()*.001,N[:,3].mean(),V[:,4].mean(),count*1e9/(b-a),np.mean((N[:,6].astype(int)&4)>0)])
save('novel_results','phase block layout pct temp_C power_W SM_mean_MHz mV GEMM_s cap_fraction',rows)
R=np.array(rows);paired=[]
for bl in range(4):
 Q=R[R[:,1]==bl];assert set(Q[:,2])=={0,1,2,3};ctrl=Q[Q[:,2]==0][0];
 for q in Q:paired.append([bl,int(q[2]),*(q[4:9]-ctrl[4:9])])
save('novel_paired','block layout delta_C delta_W delta_MHz delta_mV delta_GEMM_s',paired);B=np.array(paired)
for k in range(4):
 s=R[R[:,2]==k];print('layout',k,'T,W,f,V,rate,cap',s[:,4:].mean(axis=0).round(3),'df',B[B[:,1]==k,4].round(2),'throughput ratio',s[:,8].mean()/R[R[:,2]==0,8].mean())
