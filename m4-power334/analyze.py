"""Offline only. One independent unit is an interleaved block, not an individual layer or token."""
import json,statistics as st,csv,math,sys
from pathlib import Path
BASE=Path(__file__).resolve().parent
def write(name,rows):
    with (BASE/name).open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
def read(p):return [json.loads(s) for s in p.read_text().splitlines()]
def avg(g,key):return st.mean(x[key] for x in g)
def ci(vals):
    t={5:2.77645,6:2.57058,8:2.36462,12:2.20099}[len(vals)]
    return t*st.stdev(vals)/math.sqrt(len(vals))
def group(rows,key):return {v:[r for r in rows if r[key]==v] for v in sorted({r[key] for r in rows})}
summary=[]; detail=[]; checks=[]; micro=[]; quarters=[]
def measure(folder,mode):
    model=folder.name
    dense=model=='Qwen3-32B'
    layers=64 if dense else 48
    isab=mode=='replay'
    rs=read(folder/'profile.jsonl')
    outputs={r['tag']:r for r in read(folder/'outputs.jsonl')}
    assert len(rs)==len(outputs)==len(set(r['tag'] for r in rs))==dict(results=112,replay=59,holdout=104)[mode]
    samples=[{k:float(v) for k,v in s.items()} for s in csv.DictReader((folder/'samples.csv').open())]
    if not isab:
        for r in rs:
            if r['verify']:
                assert len(r['different'])==layers
                checks.append(dict(mode=mode,model=model,B=r['B'],L=r['L'],layers=layers,
                  elements=layers*(5120 if dense else 2048)*r['B']*r['L'],mismatches=sum(r['different'])))
    else:assert all(o['ids']==outputs['-3_0_C']['ids'] for o in outputs.values())
    for r in rs:
        if r['block']<0:continue
        inst=bool(r['events'])
        assert len(r['events'])==(4*layers if inst else 0)
        pp=[p for p in samples if r['t0']<p['time']<r['t1']]
        assert pp
        o=outputs[r['tag']]
        for key in ('MHz','W','C','cap'):r[key]=avg(pp,key)
        r['wall']=o.get('wall',0)
        for kind in ['attn','mlp','qkv_proj','o_proj']:
            r[kind]=sum(ev[3] for ev in r['events'] if ev[1]==kind)
        r['both_proj']=r['qkv_proj']+r['o_proj']
        r['down']=r['mlp']+sum(ev[3] for ev in r['events'] if ev[1]=='attn' and (isab or ev[0]>0))
        r['other']=r['ms']-r['down']-r['both_proj']
        if inst:
            for q in range(4):
                ee=[ev for ev in r['events'] if ev[0]//(layers//4)==q]
                lo=r['t0']+min(ev[2] for ev in ee)/1000
                hi=r['t0']+max(ev[2]+ev[3] for ev in ee)/1000
                sp=[p for p in pp if lo<=p['time']<=hi]
                quarters.append(dict(mode=mode,model=model,L=r.get('L',512),tag=r['tag'],arm=r['arm'],quarter=q+1,
                  samples=len(sp),MHz=avg(sp,'MHz') if sp else '',**{k:sum(ev[3] for ev in ee if ev[1]==k) for k in ['qkv_proj','attn','o_proj','mlp']}))
    for length,a in group([dict(x,L=x.get('L',512)) for x in rs if x['block']>=0],'L').items():
        for inst,g in group([dict(x,instrument=bool(x['events'])) for x in a],'instrument').items():
            tests=['Z','S','Z_vs_S'] if isab else ['B']
            metrics=['ms','MHz','W','cap','C']+([] if isab else ['wall'])
            if inst:metrics+=['attn','mlp','qkv_proj','o_proj','both_proj','down','other']
            for comparison in tests:
                origin,candidate=('S','Z') if comparison=='Z_vs_S' else ('A',comparison)
                pairs=[]
                ctx=dict(mode=mode,model=model,B=g[0].get('B',8),L=length,profile=int(inst),arm=comparison)
                for bi,block in group(g,'block').items():
                    arms=group(block,'arm')
                    assert all(len(arms[k])==2 for k in ['A',candidate])
                    assert all(sum(x['pos'] for x in arms[k])==len(block)-1 for k in arms)
                    baseline=outputs[arms['A'][0]['tag']]['ids']
                    assert all(outputs[x['tag']]['ids']==baseline for x in block)
                    values={}
                    for key in metrics:
                        u,v=avg(arms[origin],key),avg(arms[candidate],key)
                        values[key]=(u,v,u-v)
                        detail.append(dict(**ctx,block=bi,metric=key,base=u,test=v,saved=u-v))
                    pairs.append(values)
                for key in metrics:
                    a0,b0,d=zip(*(pair[key] for pair in pairs))
                    u,v=st.mean(a0),st.mean(b0)
                    margin=ci(d)
                    summary.append(dict(**ctx,metric=key,blocks=len(pairs),base=u,test=v,saved=u-v,
                      lower_ms_or_units=u-v-margin,upper_ms_or_units=u-v+margin,
                      pct=100*(u-v)/u if u else '',low_pct=100*(u-v-margin)/u if u else '',
                      high_pct=100*(u-v+margin)/u if u else '',wins=sum(x>0 for x in d)))
                    if key in ['ms','down','both_proj','o_proj','MHz','wall'] and (inst or key!='wall'):
                        print(mode,model,length,inst,comparison,key,*(round(x,3) for x in (u,v,u-v,margin,100*(u-v)/u)),sum(x>0 for x in d))
    if mode=='results':
        for m in [8192,4096]:
            info=json.loads((folder/f'micro-{m}.json').read_text())
            for algo,mj in info['energy_mJ'].items():
                windows=[r for r in info['windows'] if r['name']==algo]
                assert len(windows)==3
                micro.append(dict(model=model,rows=m,algo=algo,selected=int(algo==info['selected']),
                   exact=info['scan'][algo]['exact'],median_mJ=mj,median_ms=st.median(x['ms'] for x in windows),
                   saving_pct=100*(1-mj/info['energy_mJ']['native']),**{'run'+str(i+1):x['mJ'] for i,x in enumerate(windows)}))
if __name__=='__main__':
    for phase in ['results','replay','holdout']:
        for directory in sorted((BASE/phase).glob('Qwen*')):
            if 'partial' in sys.argv and not (directory/'outputs.jsonl').exists():continue
            if 'partial' in sys.argv and len(read(directory/'outputs.jsonl'))<dict(results=112,replay=59,holdout=104)[phase]:continue
            measure(directory,phase)
    if 'partial' not in sys.argv:
        assert len(checks)==6 and len(quarters)==(2*40+2*36)*4
        assert sum(r['mismatches'] for r in checks)==0
    for name,data in [('summary',summary),('paired',detail),('numeric',checks),('micro',micro),('quarters',quarters)]:
        if data:write(name+'.csv',data)
    power=[]
    for d in sorted((BASE/'replay').glob('Qwen*')):
        with (d/'continuous_windows.csv').open() as f:windows=list(csv.DictReader(f))
        raw=read(d/'continuous_points.jsonl')
        assert len(windows)==len(raw)==16
        for row,(b,j,a,pts) in zip(windows,raw):
            assert (int(row['block']),int(row['pos']),row['arm'])==(b,j,a)
            watts=st.linear_regression(*zip(*pts)).slope/1000
            assert abs(watts-float(row['board_W']))<1e-6
        for a,grouped in group(windows,'arm').items():
            assert len(grouped)==8
            power.append(dict(model=d.name,arm=a,windows=len(grouped),
                mean_W=st.mean(float(r['board_W']) for r in grouped),ms_pair=st.mean(float(r['ms_pair']) for r in grouped)))
    write('power.csv',power)
