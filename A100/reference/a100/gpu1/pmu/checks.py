from quick import *
def check(path):
 t,h,g,c,f,q=fetch(path)
 k=lambda j:c[:,j//4].astype(np.int64)
 step=np.r_[True,np.any(np.diff(np.c_[g[:,[1,2,4,5]],f[:,2],c[:,[1,2,61,68,77,80,90]]],axis=0),axis=1)]
 time=t.mean(1)[step]*1e-6
 print(path,'samples',len(t),'steps',sum(step),'dt',np.percentile(np.diff(time),[0,10,50,90,99,100]),'under 12',sum(np.diff(time)<12),'over 30',sum(np.diff(time)>30))
 def eq(tag,x,y):
  x=np.broadcast_to(x,(len(t),))[step];y=np.broadcast_to(y,(len(t),))[step]
  print(tag,sum(x==y),len(x),'err',np.percentile(np.abs(x.astype(float)-y),[0,50,95,100]))
 eq('L',g[:,0xac//4],400000)
 eq('raw',g[:,5],400000-np.trunc(g[:,4]/7))
 eq('B',g[:,1],np.clip(g[:,5],300000,412500))
 eq('M',g[:,2],c[:,2]+f[:,2])
 eq('core budget',c[:,1],g[:,1]-f[:,2])
 eq('mirror K',k(0x168),k(0x140));eq('local==header',k(0xf4),h[:,3])
 F=k(0x110);base=k(0x11c);V=k(0x120);D=k(0x124)-base
 A=(D*4096+(F-1)//2)//F
 K=(A+(V**2+500)//2000)//((V**2+500)//1000)
 eq('K',K,k(0x168))
 P=k(0x144)+((k(0x140)*k(0x134)*((k(0x148)**2+500)//1000)+2048)>>12)
 eq('P',P,k(0x14c));eq('under',k(0x14c)<=k(4),True)
 prev=np.roll(k(0xf4)[step],1)//1000;chosen=k(0x134)[step];new=k(0xf4)[step]//1000
 smoothed=np.where(chosen>prev,(prev+chosen+1)//2,chosen)
 print('smooth',np.sum(smoothed[1:]==new[1:]),'up',np.sum(chosen>prev),'down',np.sum(chosen<prev))
 bad=np.where(smoothed!=new)[0][:8];print('off samples',np.c_[prev,chosen,new,smoothed][bad])
 print('B clipped',sum(g[step,1]==412500))
 E=g[step,4];M=g[step,2];errs=[]
 for j in range(1,70):
  y=E[j:]-E[j-1:-1]-M[j:]+M[:-j];errs.append((sum(y==0),j,np.median(np.abs(y))))
 print('best lags',sorted(errs,reverse=True)[:5])
 print('first',np.c_[time-time[0],E,M][:5]);print('gaps',[(j,int(l)) for j,l in enumerate(np.diff(time)) if l>30][:16])
if __name__=='__main__':
 for arg in sys.argv[1:]:check(arg)
