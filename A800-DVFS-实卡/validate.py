from fit import *
from predict import voltage
tr=data('.','layout_results');M=data('.','novel_results');A=lambda a:np.c_[np.ones(len(a)),a[:,3]*.01-.5,a[:,4]-55];b=np.linalg.lstsq(A(tr),tr[:,6],rcond=None)[0];q=A(M)@b;print('same training, pooled linear',b,'MAE',abs(q-M[:,6]).mean());
B=np.linalg.lstsq(A(tr),tr[:,5]*1e6/tr[:,6]/tr[:,7]**2,rcond=None)[0];f=np.arange(1050,1411,15);pred=[np.max(f[k*f*voltage(f,T)**2/1e6<=300]) for k,T in zip(A(M)@B,M[:,4])];print('same training pooled grid MAE',abs(pred-M[:,6]).mean())
z=data('.','novel_model');print('linear max',max(abs(z[:,6]-z[:,8])),'grid within one',sum(abs(z[:,6]-z[:,9])<=15));print('map',np.mean(abs((z[:,6]-z[:,8])/z[:,6])));save('same_training_baseline','phase measured pooled_linear pooled_grid per_layout_linear per_layout_grid',np.c_[M[:,0],M[:,6],q,pred,z[:,8:10]])
for name in ['sweep','mid','history','probe','lite','crosscheck','layouts','perm','novel']:
 n=data(name,'nvml');p=data(name,'samples');q=data(name,'phase');assert np.all(n[:,12]==300000);assert np.all(np.isin(n[:,6],[0,4]));assert q[:,4].sum()>0;print(name,len(q),n[:,7].max(),round((q[-1,3]-q[0,2])/1e9,1),int(q[:,4].sum()),np.median(np.diff(p[:,1]))/1000)
