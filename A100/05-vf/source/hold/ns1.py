"""CPU-only analysis of one Nsight Systems and live NVML capture."""
import sqlite3,json,csv,re,hashlib
from pathlib import Path
import numpy as np
base=Path(__file__).resolve().parent
d=base/'gpu1';o=base/'analysis1';o.mkdir(exist_ok=True)
db=sqlite3.connect(f'file:{d}/prefill.sqlite?mode=ro',uri=True)
def query(q):return db.execute(q).fetchall()
def read(f):return list(csv.DictReader((d/(f+'.csv')).open()))
def save(name,rows):
    with (o/(name+'.csv')).open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=rows[0]);w.writeheader();w.writerows(rows)
def col(a,key,dtype=float):return np.array([r[key] for r in a],dtype=dtype)
def stats(y):
    return {name:float(v) for name,v in zip(('min','p10','median','p90','max','mean'),list(np.percentile(y,[0,10,50,90,100]))+[np.mean(y)])}
for row in (d/'SHA256SUMS').read_text().splitlines():
    h,file=row.split(maxsplit=1)
    assert hashlib.sha256((d/file).read_bytes()).hexdigest()==h
cfg=json.loads((d/'result.json').read_text())
assert cfg['kv_layers']==64 and cfg['kv_len']==cfg['L']==2048 and cfg['B']==16 and cfg['decode_forwards']==0
assert len(set(tuple(row) for row in json.loads((d/'inputs.json').read_text())))==16
for f in ['before','after']:
    snap=(d/(f+'.txt')).read_text()
    assert '00:09.0' in snap and '92.00.45.00.05' in snap and '400.00 W' in snap
marks={key:ts for ts,key in query("SELECT start,text FROM NVTX_EVENTS WHERE text LIKE 'ANCHOR|%'")}
anchors=[]
for name,i,lo,hi in json.loads((d/'anchors.json').read_text()):
    ns=marks[f'ANCHOR|{name}|{i}|{lo}']
    anchors.append((lo-ns,hi-ns))
lower=max(x[0] for x in anchors);upper=min(x[1] for x in anchors)
assert len(anchors)==16 and lower<=upper
offset=(lower+upper)//2
ranges=query('SELECT start,end,text,globalTid FROM NVTX_EVENTS WHERE end IS NOT NULL')
kernels=query('''SELECT k.start,k.end,r.start,r.end,r.globalTid,k.correlationId,s.value,k.streamId FROM CUPTI_ACTIVITY_KIND_KERNEL k
JOIN CUPTI_ACTIVITY_KIND_RUNTIME r ON k.correlationId=r.correlationId JOIN StringIds s ON k.shortName=s.id ORDER BY k.start''')
assert len(kernels)==query('select count(*) from CUPTI_ACTIVITY_KIND_KERNEL')[0][0]==len(set(k[5] for k in kernels))
assert len(set(k[7] for k in kernels))==1
z=kernels[0][0];end=kernels[-1][1];zmono=z+offset;dur=(end-z)/1e6
def relative(x):return (x-z)/1e6
def mono(x):return (int(x)-zmono)/1e6
items=[]
for a,b,la,lb,tid,cid,s,stream in kernels:
    spans=[txt for l,h,txt,t in ranges if t==tid and l<=la<h]
    assert 'PREFILL_ONLY' in spans
    name=max((txt for txt in spans if txt!='PREFILL_ONLY'),key=len,default='preparation')
    parts=name.split('/')
    k=int(parts[0][1:]) if re.fullmatch('L[0-9]+',parts[0]) else -1
    items.append(dict(kernel=len(items),start_ms=relative(a),end_ms=relative(b),duration_ms=(b-a)/1e6,layer=k,
        block=parts[1] if len(parts)>1 else name,operation=parts[-1],name=s,correlation_id=cid,cpu_launch_ms=relative(la)))
assert len([r for r in items if 'flash_fwd' in r['name']])==64
assert all(y['start_ms']>=x['end_ms'] for x,y in zip(items,items[1:]))
save('kernels',items)
mnames=dict(query('SELECT metricId,metricName FROM TARGET_INFO_GPU_METRICS'))
assert mnames[0].startswith('GPC Clock') and mnames[5].startswith('Tensor Active')
data=np.array(query('SELECT timestamp,metricId,value FROM GPU_METRICS WHERE metricId IN (0,3,5,18,19) ORDER BY timestamp,metricId'),dtype=np.int64).reshape(-1,5,3)
assert np.all(data[:,:,1]==[0,3,5,18,19]) and np.all(data[:,:,0]==data[:,0,None,0])
t=(data[:,0,0]-z)/1e6;mhz=data[:,0,2]/1e6
assert t[0]<0 and t[-1]>dur and max(np.diff(t))<1
metrics=np.c_[mhz,data[:,1:,2]]
bounds=(t[1:]+t[:-1])*.5
area=np.vstack((np.zeros(5),np.cumsum(np.diff(bounds)[:,None]*metrics[1:-1],axis=0)))
def integrate(x):
    ix=np.searchsorted(bounds,x,side='right')-1
    return area[ix]+(np.asarray(x)-bounds[ix])[...,None]*metrics[ix+1]
def avg(a,b):
    return (integrate(b)-integrate(a))/(np.asarray(b)-a)[...,None]
n=read('nvml');p=read('power');v=read('voltage')
nt=np.array([mono(r['mono_ns']) for r in n]);pt=np.array([mono(r['mono_ns']) for r in p]);vt=np.array([mono((int(r['begin_ns'])+int(r['end_ns']))//2) for r in v])
for r in p:
    assert int(r['raw_us'])*1000-int(r['offset_ns'])==int(r['mono_ns'])
assert np.all(col(n,'limit_mW')==400000)
ok=(col(v,'end_ns',int)-col(v,'begin_ns',int)<4e7)&(col(v,'graphics_MHz')==col(v,'sm_MHz'))
power=col(p,'watts');reason=col(n,'reason_bits',int);sm=col(n,'sm_MHz');temp=col(n,'temperature_C');mv=col(v,'mV')
clip=np.array([float(r['proxy_clipped_W'] or 'nan') for r in p])
for i,r in enumerate(p):
    if int(r['history_n'])==43:
        error=int(np.rint(1000*power[i-42:i+1]).sum())-43*400000
        assert int(r['proxy_error_sum_mW'])==error and abs(clip[i]-np.clip(400000-int(error/7),300000,412500)/1000)<1e-6
def between(times,a,b):return (times>=a)&(times<b)
def values(v,ix):
    return float(v[ix].mean()) if ix.any() else None
def summary(a,b):
    g,s,f,rd,wr=avg(a,b)
    ni=between(nt,a,b);pi=between(pt,a,b);vi=between(vt,a,b)&ok
    return dict(start_ms=a,end_ms=b,duration_ms=b-a,GPC_MHz=g,SM_active_pct=s,tensor_active_pct=f,read_pct=rd,write_pct=wr,
       power_W=values(power,pi),power_n=int(pi.sum()),sm_MHz=values(sm,ni),cap_fraction=values((reason&4)>0,ni),
       temp_C=values(temp,ni),mV=values(mv,vi),voltage_n=int(vi.sum()),proxy_W=values(clip,pi))
layers=[];blocks=[];modes=[];traces=[]
for k in range(64):
    raw=[r for r in items if r['layer']==k];spans={}
    for block in ('self_attn','mlp','input_layernorm','post_attention_layernorm'):
        q=[r for r in raw if r['block']==block]
        a,b=q[0]['start_ms'],q[-1]['end_ms'];spans[block]=a,b
        blocks.append(dict(layer=k,block=block,kernels=len(q),**summary(a,b)))
    a,b=spans['self_attn'];x,y=spans['mlp']
    assert b<=x and y-x>=80 and b-a>20
    hi=avg(b-10,b)[0];lo=avg(x+60,x+80)[0]
    layers.append(dict(layer=k,kernels=len(raw),**summary(raw[0]['start_ms'],raw[-1]['end_ms']),
        attn_start=a,attn_end=b,mlp_start=x,mlp_end=y,attn_MHz=avg(a,b)[0],mlp_MHz=avg(x,y)[0],
        attn_last10_MHz=hi,mlp_60_80_MHz=lo,drop_MHz=hi-lo))
    for j in range(-50,100,2):
        traces.append(dict(layer=k,t_ms=j+1,**summary(x+j,x+j+2)))
save('layers',layers);save('blocks',blocks);save('mlp_aligned_2ms',traces)
starts=col(items,'start_ms');ends=col(items,'end_ms')
def context(x):
    j=np.searchsorted(starts,x,side='right')-1
    return dict(layer=items[j]['layer'],op=items[j]['operation']) if j>=0 and ends[j]>x else dict(layer=-1,op='gap')
for name,arr,times in [('nvml',n,nt),('power',p,pt),('voltage',v,vt)]:
    save(name,[dict(t_ms=x,**context(x),**q) for x,q in zip(times,arr) if 0<=x<dur])
cut=between(t,0,dur)
np.savetxt(o/'nsys_metrics.csv',np.c_[t[cut],metrics[cut]],fmt=['%.6f','%.6f','%d','%d','%d','%d'],delimiter=',',header='t_ms,GPC_MHz,SM_active_pct,tensor_active_pct,DRAM_read_pct,DRAM_write_pct',comments='')
save('windows_10ms',[dict(**context(x+5),**summary(x,min(x+10,dur))) for x in np.arange(0,dur,10)])
ni=between(nt,0,dur);pi=between(pt,0,dur);vi=between(vt,0,dur)&ok
dx=col(layers,'drop_MHz')
dinfo=dict(gpu_span_ms=dur,host_start_ms=mono(cfg['start_mono']),nsys_offset=offset,anchor_intersection_ns=upper-lower,
   kernels=len(items),kernel_ms=sum(q['duration_ms'] for q in items),nsys_n=int(cut.sum()),gpc_dt_ms=stats(np.diff(t[cut])),GPC_MHz=stats(mhz[cut]),
   nvml_n=int(ni.sum()),nvml_dt_ms=stats(np.diff(nt[ni])),cap_n=int(np.sum((reason[ni]&4)>0)),first_cap_ms=nt[ni&(reason==4)][0],
   flags=np.unique(reason[ni]).tolist(),peak_temp=max(temp[ni]),voltage_n=int(vi.sum()),power_n=int(pi.sum()),power_dt_ms=stats(np.diff(pt[pi])),
   power_W=stats(power[pi]),proxy_ceiling_n=int((clip[pi]==412.5).sum()),over400=int((power[pi]>400).sum()),mean=summary(0,dur),
   diff_all=stats(dx),diff_positive=int((dx>0).sum()),diff_ge60=int((dx>=60).sum()),proxy_min=min(clip[pi]),proxy_max=max(clip[pi]),
   last_layer_enqueue_end_ms=relative(next(h for l,h,txt,t0 in ranges if txt=='L63')),power_request_delay_ms=stats((col(p,'read_ns',int)-col(p,'mono_ns',int))[pi]/1e6))
(o/'summary.json').write_text(json.dumps(dinfo,indent=2))
print(json.dumps(dinfo,indent=2))
print('median layer',np.argsort(dx)[32],'min,max',np.argmin(dx),np.argmax(dx))
# Window sensitivity. Same endpoint in attention, slide the 20 ms MLP window.
sensitivity=[]
for k in range(0,81,10):
    deltas=[]
    for l in layers:
        q=l['mlp_start'];h=l['mlp_end']
        if q+k+20>h:continue
        deltas.append(l['attn_last10_MHz']-avg(q+k,q+k+20)[0])
    sensitivity.append(dict(mlp_start_ms=k,n=len(deltas),positive=int(sum(x>0 for x in deltas)),median=float(np.median(deltas)),mean=float(np.mean(deltas))))
save('sensitivity',sensitivity)
# Compare event times by the original A800 drop rule applied to a different, hardware clock source.
candidate_t=np.arange(2,dur-2,.25)
score=avg(candidate_t-2,candidate_t)[:,0]-avg(candidate_t,candidate_t+2)[:,0]
scores=np.flatnonzero(score>=25)
chosen=[]
for ix in scores[np.argsort(-score[scores])]:
    x=candidate_t[ix]
    if all(abs(x-a)>6 for a,_ in chosen):chosen.append((x,score[ix]))
events=[]
for x,drop in sorted(chosen):
    j=np.searchsorted(pt,x,side='right')-1
    before,after=pt[j],pt[j+1]
    events.append(dict(t_ms=x,drop_MHz=drop,**context(x),power_sample_ms=before,lag_ms=x-before,interval_ms=after-before,
               sample_W=power[j],prev_budget_W=clip[j],reason_nearest=int(reason[np.argmin(abs(nt-x))])))
if events:
    save('drops',events)
    lag=col(events,'lag_ms');print('drops',len(lag),'1-7 ms',sum((lag>=1)&(lag<=7)),stats(lag))
print(sensitivity)
# Alternate matching, held to the same detector. Relative phase near the hardware sample timestamps.
def event_relation(ev,delta=0):
    x=np.array(ev)+delta
    j=np.searchsorted(pt,x,side='right')-1
    j0=j[(j>=0)&(j<len(pt)-1)]
    a=x[(j>=0)&(j<len(pt)-1)]-pt[j0]
    return dict(n=len(a),in1to7=int(sum((a>=1)&(a<=7))),median_ms=np.median(a),R=abs(np.exp(2j*np.pi*a/(pt[j0+1]-pt[j0])).mean()))
save('shift_controls',[dict(shift_ms=q,**event_relation(col(events,'t_ms'),q)) for q in (-350,-300,-250,-50,-10,0,10,50,250,300,350)])
sens=[]
for w in (1,2,3):
    ct=np.arange(w,dur-w,.25)
    ds=avg(ct-w,ct)[:,0]-avg(ct,ct+w)[:,0]
    kept=[]
    for ix in np.argsort(-ds):
        if ds[ix]<20:break
        if all(abs(ct[ix]-ct[j])>6 for j in kept):kept.append(ix)
    for threshold in (20,25,35,45):
        ev=[ct[j] for j in kept if ds[j]>=threshold]
        sens.append(dict(side_ms=w,threshold_MHz=threshold,**event_relation(ev)))
save('drop_sensitivity',sens)
for event in events:
    x=event['t_ms'];event.update(GPC_pre2=avg(x-2,x)[0],GPC_post2=avg(x,x+2)[0])
save('drops',events)
