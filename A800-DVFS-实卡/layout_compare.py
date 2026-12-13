from predict import *
d='layouts';n=data(d,'nvml');v=data(d,'vf');p=data(d,'samples');rows=[]
assert np.all(n[:,12]==300000) and np.all(p[:,2]==0);print('layout T',np.min(n[:,7]),np.max(n[:,7]),'reasons',set(n[:,6]))
for i,x,a,b,count,k in data(d,'phase'):
 if x<0:continue
 L,H=b-2e9,b-5e7;N=win(n,L,H);V=win(v,L,H);P=win(p,L,H);V=V[(V[:,2]==V[:,3])&((V[:,1]-V[:,0])<40e6)]
 f=N[:,3].mean();T=N[:,7].mean();mv=V[:,4].mean();W=P[:,3].mean()*.001;pred=mechanistic(x,T);rate=count*1e9/(b-a);rows.append([int(i),int((i-2)//4),int(k),int(x),T,W,f,mv,rate,pred,f-pred,np.mean((N[:,6].astype(int)&4)>0)])
save('layout_results','phase block layout pct temp_C power_W SM_mean_MHz mV GEMM_s grid_MHz residual_MHz cap_fraction',rows)
R=np.array(rows);paired=[]
for bl in range(9):
 Q=R[R[:,1]==bl];assert set(Q[:,2])=={0,1,2,3};ctrl=Q[Q[:,2]==0][0];
 for q in Q:
  paired.append([bl,int(q[2]),int(q[3]),*(q[4:9]-ctrl[4:9]),q[10]-ctrl[10]])
save('layout_paired','block layout pct delta_C delta_W delta_MHz delta_mV delta_GEMM_s delta_residual',paired);B=np.array(paired)
for k in range(4):
 s=R[R[:,2]==k];print('layout',k,'MAE',abs(s[:,10]).mean());
 for x in (25,50,75):
  z=s[s[:,3]==x];y=B[(B[:,1]==k)&(B[:,2]==x)];print(x,np.round(z[:,4:9].mean(axis=0),2),'paired',np.round(y[:,5],1))
