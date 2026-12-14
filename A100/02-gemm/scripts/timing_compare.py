"""Offline comparison of clock64/globaltimer vs the NVML power buffer."""
from comparison import *
sys.path.insert(0,str(base/'offline'))
import phase
def run():
    result=[];sensitivity=[];steps=[];history=[];agg=[];traces=[];cpu=[];validation={}
    for label,path,cap in datasets():
        for mode in ['history','probe','lite']:
            d=path/mode
            if not ready(d):continue
            check(d,cap)
            n=data(d,'nvml')
            q=data(d,'phase',np.int64)
            assert np.all(n[:,12]==cap*1000)
            if mode=='history':
                for k in range(2,len(q),4):
                    j,r,a,b,g=q[k];row=dict(card=label,phase=int(j),gap_ms=(a-q[k-2,3])/1e6)
                    for l,h in [(0,80),(80,200),(200,500),(500,950),(950,1350),(1450,1950)]:
                        w=win(n,a+l*1e6,a+h*1e6);row[f'host_{l}_{h}_MHz']=np.mean(w[:,3]) if len(w) else None
                    cpu.append(row)
                continue
            # Use the original detection algorithm with new input paths.
            phase.read=lambda f:np.loadtxt(path/f,skiprows=1,delimiter=',',dtype=np.int64)
            s,b,c=phase.events(mode)
            for width in (2,4,6):
                for threshold in (20,25,35,45):
                    z=[r for r in s.get(width,[]) if r['drop_MHz']>=threshold]
                    if z:sensitivity.append(dict(card=label,mode=mode,width=width,threshold=threshold,**phase.stats(z)))
            z=sorted([r for r in s.get(4,[]) if r['drop_MHz']>=25],key=lambda r:(r['phase'],r['t_ms']))
            if z:
                ctrl=phase.controls(z,b)
                validation[label+'_'+mode]=ctrl
                second=[]
                for j in set(r['phase'] for r in z):
                    if j%4==3 and (q[j-1,2]-q[j-3,3])>80e6:
                        second.extend(np.diff([r['t_ms'] for r in z if r['phase']==j]))
                result.append(dict(card=label,mode=mode,**phase.stats(z),n_long_gap_intervals=len(second),
                    median_interval_ms=np.median(second) if second else None,power_dt_ms=np.median(np.diff(b[:,0]))/1e6,
                    R_equal=ctrl['equal_phase_R'],R_fixed20=ctrl['fixed20_R'],
                    R_shift300=next(h['R'] for h in ctrl['time_shifts'] if h['offset_ms']==300)))
                for r in z:steps.append(dict(card=label,**r))
            targets=[0,10,40,90,250,1300] if mode=='lite' else [35,90,250,1300]
            for block in c:
                j=int(block[0,0])
                if j%4!=3:continue
                a=q[j-1,2];gap=(a-q[j-3,3])/1e6
                pause=min(targets,key=lambda v:abs(v-gap))
                t=(block[:,3]-block[0,3])/1e6;dt=np.diff(t)
                f=np.diff(block[:,4])/(dt*1000);x=(t[1:]+t[:-1])/2
                assert np.all((dt>0)&(dt<2)) and np.all((f>100)&(f<1500))
                def avg(l,h):
                    ix=(x>=l)&(x<h)
                    return np.average(f[ix],weights=dt[ix])
                v=win(n,a,a+8e7)
                history.append(dict(card=label,mode=mode,phase=j,pause=pause,gap_ms=gap,
                    gpu_0_10=avg(0,10),gpu_0_80=avg(0,80),gpu_80_160=avg(80,160),gpu_300_650=avg(300,650),
                    host_0_80=v[:,3].mean() if len(v) else np.nan,host_300_650=win(n,a+3e8,a+6.5e8)[:,3].mean()))
                for ms in range(0,700,5):
                    traces.append(dict(card=label,mode=mode,phase=j,pause=pause,gap_ms=gap,t_ms=ms+2.5,MHz=avg(ms,ms+5)))
            for pause in targets:
                h=[r for r in history if r['card']==label and r['mode']==mode and r['pause']==pause]
                if not h:continue
                sums={k:np.nanmean([r[k] for r in h]) for k in list(h[0].keys())[4:]}
                agg.append(dict(card=label,mode=mode,nominal_ms=pause,n=len(h),**sums))
    for name,rows in [('steps',steps),('timing',result),('sensitivity',sensitivity),('restarts',history),('restart_means',agg),('clock_traces',traces),('cpu_history',cpu)]:save(name,rows)
    (out/'controls.json').write_text(json.dumps(validation,indent=2))
    for r in result:print(r['card'],r['mode'],r['in_1_7'],r['events'],round(r['median_ms'],3),round(r['R_equal'],3))
if __name__=='__main__':run()
