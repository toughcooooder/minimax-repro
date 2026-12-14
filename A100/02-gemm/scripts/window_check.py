from comparison import *
d=here/'window'
def run():
    check(d,400)
    n=data(d,'nvml');q=data(d,'phase');c=data(d,'cycles',np.int64);p=data(d,'samples');p=p[p[:,2]==0]
    assert len(c)==16*3201 and np.all(n[:,12]==400000) and np.max(n[:,7])<80
    plan=np.loadtxt(d/'window.plan')
    assert np.array_equal(q[:,1],plan[:,0])
    summaries=[];points=[]
    for j,r,a,b,count in q:
        if r<0:continue
        C=c[c[:,0]==j]
        assert len(C)==3201 and np.unique(C[:,5]).size==1
        t=(C[:,3]-C[0,3])/1e6
        assert np.all(np.diff(t)>0) and t[-1]>1600 and t[-1]<(b-a)/1e6
        # Integrate via linear interpolation of cumulative cycles at window boundaries.
        ticks=(C[:,4]-C[0,4]).astype(float)
        def mean(l,h):
            return (np.interp(h,t,ticks)-np.interp(l,t,ticks))/(h-l)/1e3
        f0,f1,f2=[mean(l,l+150) for l in [600,850,1100]]
        starts=np.arange(750,1081)
        lows=np.array([mean(x,x+20) for x in starts])
        late=win(n,a+6e8,a+1250e6)
        summaries.append(dict(pair=int((j-2)//4)+1,phase=int(j),pct=int(r),before=f0,during=f1,after=f2,contrast=f1-(f0+f2)/2,
            lowest20_MHz=min(lows),center_ms=starts[np.argmin(lows)]+10,
            pct_power_cap=100*np.mean((late[:,6].astype(int)&4)!=0),W=win(p,a+6e8,a+1250e6)[:,3].mean()/1000,
            launch_C=win(n,a,a+2e8)[:,7].mean(),duration_ms=t[-1]))
        for x in range(0,1600,5):
            points.append(dict(phase=int(j),pct=int(r),t_ms=x+2.5,MHz=mean(x,x+5)))
    save('window_contrast',summaries);save('window_trace',points)
    for x in [0,100]:
        rows=[r for r in summaries if r['pct']==x]
        print(x,{k:round(float(np.mean([r[k] for r in rows])),3) for k in list(rows[0])[3:]})
        print('contrast MHz',np.array([r['contrast'] for r in rows]).round(1))
        print('lowest 20 ms center', [int(r['center_ms']) for r in rows])
    print('GEMMs',sum(q[:,4]),'peak',max(n[:,7]),'reasons',np.unique(n[:,6]))
if __name__=='__main__':run()
