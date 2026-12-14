"""Check sample weighting using the same end-of-phase windows as the main fit."""
from comparison import *
def wt(t,v,l,h):
    assert t[0]<l<h<t[-1] and np.all(np.diff(t)>0)
    edges=np.r_[l,np.clip((t[1:]+t[:-1])*.5,l,h),h]
    return np.average(v,weights=np.diff(edges))
def run():
    spans=[];ph=[];vf=[]
    for label,path,cap in datasets():
        samples={}
        for m in ['sweep','mid','crosscheck','layouts','perm','novel','prospective']:
            d=path/m
            if not ready(d):continue
            n=data(d,'nvml');q=data(d,'phase');v=data(d,'vf')
            v=v[(v[:,2]==v[:,3])&(v[:,1]-v[:,0]<40e6)]
            for line in q:
                j,pct,a,b,c=line[:5]
                if pct<0:continue
                l=b-2e9;h=b-5e7
                N=win(n,l,h);V=win(v,l,h)
                unweighted=N[:,3].mean();weighted=wt(n[:,0],n[:,3],l,h)
                ph.append(dict(card=label,run=m,phase=int(j),SM=unweighted,time_SM=weighted,delta=weighted-unweighted,
                    voltage=V[:,4].mean(),time_voltage=wt((v[:,0]+v[:,1])*.5,v[:,4],l,h),rows=len(N),SM_limit_fraction=np.mean(N[:,3]==1410)))
                if m not in ('sweep','mid','crosscheck'):continue
                for f in np.unique(N[:,3]):
                    part=N[N[:,3]==f]
                    spans.extend([dict(card=label,run=m,MHz=int(f),ms=s/1000) for s in part[:,1]])
                for x,y,f,s,mv in V:
                    w=win(n,x-60e6,y+60e6)
                    if len(w)<4 or w[0,0]>x-20e6 or w[-1,0]<y+20e6 or max(np.diff(w[:,0]))>40e6 or not np.all(w[:,3:5]==f):continue
                    samples.setdefault(int(f),[]).append(mv)
        for f,mv in sorted(samples.items()):
            vf.append(dict(card=label,MHz=f,n=len(mv),p10_mV=np.percentile(mv,10),median_mV=np.median(mv),p90_mV=np.percentile(mv,90)))
    summary=[]
    for label,path,cap in datasets():
        for f in sorted(set(r['MHz'] for r in spans if r['card']==label)):
            times=[r['ms'] for r in spans if r['card']==label and r['MHz']==f]
            summary.append(dict(card=label,MHz=f,n=len(times),p10_ms=np.percentile(times,10),median_ms=np.median(times),p90_ms=np.percentile(times,90)))
        z=[abs(r['delta']) for r in ph if r['card']==label]
        if z:print(label,'clock difference abs median/p95/max',np.percentile(z,[50,95,100]))
    save('weighting',ph);save('poll_span',summary);save('vf_alternative',vf)
if __name__=='__main__':run()
