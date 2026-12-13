from predict import *
train=data('.','layout_results');perm=data('.','perm_results')
# log-linear K fit per mask layout + shared residual thermal slope; V(F,T) frozen from sweep
# Linear f model comparison uses the same features, separately fitted.
def feat(R):
 idx=R[:,2].astype(int);x=R[:,3,None]*.01;a=np.eye(4)[idx];return np.c_[a,a*(x-.5),R[:,4]-55]
A=feat(train);K=train[:,5]*1.e6/(train[:,6]*train[:,7]**2);betas=np.linalg.lstsq(A,np.c_[K,train[:,6]],rcond=None)[0]
np.savetxt('layout_coeffs.csv',betas,delimiter=',',header='K,F',comments='')
print(betas)
def run(X,src):
 rows=[]
 for r,(k,linear_f) in zip(X,feat(X)@betas):
  T=r[4];f0=mechanistic(r[3],T);f=np.arange(1050,1411,15);pc=k*f*voltage(f,T)**2/1e6;sol=max(f[pc<=300],default=np.nan);rows.append([*r[:7],f0,linear_f,sol,k,voltage(sol,T),r[7]])
 y=np.array(rows);save(src+'_model','phase block layout pct temp_C power_W SM_mean_MHz noLayout_MHz linear_MHz grid_MHz board_index predicted_mV measured_mV',rows);print(src,'mae predictor no-layout / linear / grid',abs(y[:,7:10]-y[:,6,None]).mean(axis=0),'V',np.mean(abs(y[:,-1]-y[:,-2])),'grid worst',max(abs(y[:,6]-y[:,9])))
 for i in range(4):
  t=y[y[:,2]==i];print(i,len(t),np.round([t[:,6].mean(),t[:,9].mean(),np.mean(abs(t[:,6]-t[:,9]))],2))
if __name__=='__main__':
 run(perm,'perm')
 if Path('novel/phase.csv').exists():run(data('.','novel_results'),'novel')
