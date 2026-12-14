from solve import *
import itertools
def collect(i):
 d=dict(np.load(f'gpu{i}/data.npz')); x=run(i);ii=d['ind']
 c=d['c'].astype('int64');g=d['g'];f=d['f'];q=d['q'];n=d['nvml_idx'];t=d['t']
 R=[70650,39600][i]
 w=d['w'];h=np.cumsum(np.r_[0,w-400000]);err=h[n+1]-h[n+1-43]
 print(i,len(n),'exact E',sum(err==g[ii,4]),'exact b',sum(np.clip(400000-np.trunc(err/7),300000,412500)-f[ii,2]==x[:,17]))
 print('T matches')
 for j in range(-4,5):
  M=[];P=[]
  for k in ii:
   T=int(d['T'][k+j,0]);M.append(calc(int(c[k,72]),T,R)==c[k,71]);P.append(calc(int(c[k,82]),T,R)==c[k,81])
  print(j,sum(M),sum(P),end='; ')
 print()
 for row in x[x[:,5]!=x[:,11]]:
  k,T,fl,b,K,fs,vs,bp,p,b0,k0,f0,v0,bp0,p0,vt,f1,B=map(int,row)
  print('diff',list(map(int,row)))
  j=np.searchsorted(d['u'][:,1],d['t'][k,0])-1
  print('ts',(d['t'][k]/1e6).round(2),'next',(d['u'][j+1]/1e6).round(2))
  print('T',d['T'][k-3:k+4,0]/256)
  for r in [j,j+1]:
   curve=tuple(d['v'][r])
   print('vf',r,'f, v, b, p',[(ff,*trial(curve,T,R,K,ff,fl))for ff in [min(fs,f0),max(fs,f0)]])
  print('old prior',c[k-1,77],c[k-1,61])
 print('vftable change',[(j,round(d['u'][j,1]/1e6,3),d['v'][j,50])for j in range(len(d['u']))if j==0 or any(d['v'][j]!=d['v'][j-1])][:25])
 print('baseline ratio',np.unique(c[ii,84]),np.min(c[ii,82]*1000-c[ii,84]))
if __name__=='__main__':
 for i in (0,1):collect(i)
