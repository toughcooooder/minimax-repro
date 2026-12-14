from infer import *
from math_pmu import estimate,predict
from functools import lru_cache
@lru_cache(None)
def volts(row,f,floor):
    import bisect
    j=bisect.bisect_left(row,f)
    if j>=len(row):raise ValueError('point out of range')
    return (max(450000+j*6250,floor)+500)//1000
def trial(row,T,ref,K,f,floor):
    v=volts(row,f,floor)
    base=calc(v,T,ref)
    return v,base,predict(base,K,f,v)
def search(row,T,ref,K,B,floor,start):
    def at(f):return trial(row,T,ref,K,f,floor)
    f=start if 210<=start<=1410 else 1410
    v,b,p=at(f);steps=[(f,v,b,p)]
    if p<B:
        while f<1410 and p<B:
            v1,b1,p1=at(f+15);steps.append((f+15,v1,b1,p1))
            if p1>B:break
            f+=15;v,b,p=v1,b1,p1
    else:
        while f>210 and p>B:
            f-=15;v,b,p=at(f);steps.append((f,v,b,p))
    return f,v,b,p,steps
def run(i):
    d=dict(np.load(f'gpu{i}/data.npz'))
    ref=[70650,39600][i]
    c=d['c'].astype('int64');g=d['g'];f=d['f']
    result=[]
    for k in d['ind']:
        m,fr,v,fl=map(int,c[k,[2,68,72,84]])
        j=np.searchsorted(d['u'][:,1],d['t'][k,0],side='right')-1
        h=np.searchsorted(d['a'][:,1],d['t'][k,0],side='right')-1
        T=int(d['T'][h,0]);row=tuple(d['v'][j])
        b=calc(v,T,ref);K=estimate(m,b,fr,v)
        B=int(g[k,1]-f[k,2]);fs,vs,bp,p,steps=search(row,T,ref,K,B,fl,1410)
        truth=c[k]
        result.append([k,T,fl,b,K,fs,vs,bp,p,truth[71],truth[90],truth[77],truth[82],truth[81],truth[83],volts(row,int(truth[77]),fl),search(row,T,ref,int(truth[90]),B,fl,1410)[0],B])
    return np.array(result)
if __name__=='__main__':
 for i in (0,1):
    z=run(i)
    print(i,len(z))
    for j,k in [(3,9),(4,10),(5,11),(6,12),(7,13),(8,14),(15,12),(16,11)]:
        err=np.abs(z[:,j]-z[:,k])
        print(j,k,'exact',sum(err==0),'mae',err.mean(),'p50,95,max',np.percentile(err,[50,95,100]))
    print('diff',z[z[:,15]!=z[:,12]][:6, [0,1,2,5,6,11,12,15]])
