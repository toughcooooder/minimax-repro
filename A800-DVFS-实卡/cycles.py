from fit import *

def report(d):
 q=data(d,'phase');n=data(d,'nvml');p=data(d,'samples');cycles=data(d,'cycles');print('peak T',max(n[:,7]),'reasons',set(n[:,6]),'power samples',len(p));result=[];traces=[]
 assert np.all(n[:,12]==300000) and np.all(p[:,2]==0)
 for k in range(2,len(q),4):
  j,r,a,b,m=q[k];gap=(a-q[k-2,3])/1e6;C=cycles[cycles[:,0]==j];assert len(C)==1401 and len(set(C[:,-1]))==1
  td=(C[:,3]-C[0,3])*1e-6;dt=np.diff(td);F=np.diff(C[:,4])/(dt*1000);x=(td[1:]+td[:-1])/2
  assert np.all((dt>0)&(dt<2));assert np.all((F>100)&(F<1500));
  def at(u,v):return np.average(F[(x>=u)&(x<v)],weights=dt[(x>=u)&(x<v)])
  T=win(n,a,a+500e6)[:,7].mean();H=win(n,a,a+80e6)[:,3].mean();S=win(n,a+300e6,a+650e6)[:,3].mean();early=win(p,a,a+150e6);P=max(early[:,3])/1000
  rec=[int(j),gap,T,at(0,10),at(10,30),at(30,80),at(0,80),at(80,160),at(300,650),H,S,P,m/(b-a)*1e9];result.append(rec)
  for t in range(0,700,5):traces.append([int(j),gap,t,at(t,t+5)])
  print(' '.join(str(round(i,1))for i in rec))
 save(d+'_gaps','phase actual_gap_ms T_C f0_10 f10_30 f30_80 f0_80 f80_160 f300_650 NVML0_80 NVML300_650 Ppeak150_W calls_s',result)
 save(d+'_5ms','phase actual_gap_ms t_ms MHz',traces);m=np.array(result);print('MAE first 80ms vs late',np.abs(m[:,6]-m[:,9]).mean(),np.abs(m[:,8]-m[:,10]).mean());return m
if __name__=='__main__':report('probe')
