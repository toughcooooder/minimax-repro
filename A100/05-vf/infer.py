from calc import *
from collections import Counter
def possible(v,p,ub=3200):
 z=np.arange(1,ub,dtype=np.int64)
 i0=(1000*p-500+v-1)//v
 i1=(1000*p+499)//v
 j=(z*vf(v)+2048)>>12
 low=(4096*i0-2048+j-1)//j
 high=(4096*(i1+1)-2049)//j
 return z,low,high
def fit(x,i):
 lo,hi= (55000,90000) if i==0 else (25000,62000)
 cnt=np.zeros(hi,dtype=int)
 for r in x:
  z,l,h=possible(int(r['model_mV']),int(r['model_base_mW']))
  m=(l<=h)&(l>=lo)&(h<hi)
  for j in range(10):
   ok=m&(l+j<=h)
   cnt[l[ok]+j]+=1
 return sorted([(int(cnt[j]),int(j)) for j in np.argsort(cnt)[-8:]],reverse=True)
if __name__=='__main__':
 for i in [0,1]:
  x=read(i);print(i,fit(x[:80],i),fit(x,i))
def inferred(v,p,iref):
 z=int(np.rint(p*1000*4096**2/(v*iref*vf(v))))
 return [u for u in range(z-3,z+4) if (v*mul(iref,mul(vf(v),u))+500)//1000==p]
def cbase(v,u,iref):return (v*mul(iref,mul(vf(v),u))+500)//1000
