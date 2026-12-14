import csv, json,statistics,hashlib
from pathlib import Path
from collections import defaultdict
from statistics import mean
modes=['native','flags','tagged']
names=['原生','对照','自写乘法','旧融合','新通信','新通信加复用']
def read(p):return [json.loads(l) for l in p.read_text().splitlines()]
def audit(p,final):
    trials=read(p/'trials.jsonl')
    rec=defaultdict(dict)
    for t in trials:
        if t['topic']>=90:continue
        rec[t['B'],t['topic']][t['mode']]=t
    steps={}
    for rank in (0,1):
        ev=read(p/f'executed-rank{rank}.jsonl')
        if final:assert [t['tag'] for t in trials]==[e['tag'] for e in ev]
        steps[rank]={e['tag']:e for e in ev}
    pairs=[]
    for (b,topic),g in rec.items():
        if set(g)!=set(modes):
            assert not final
            continue
        for mode,t in g.items():
            assert t['prompt_sha256']==g['native']['prompt_sha256'] and t['ids']==g['native']['ids']
            assert t['output']==32 and t['L']==64
            for rank in (0,1):
                e=steps[rank][t['tag']]
                assert e['graph'] and e['decode_steps']==31
            e=steps[0][t['tag']]
            pairs.append(dict(model=p.name,batch=b,topic=topic,mode=mode,wall=t['seconds']*1000,pre=e['prefill_ms'],dec=e['decode_ms'],energy=sum(t['joules'])))
    if not final:return pairs,[]
    assert len(pairs)==36 and json.loads((p/'sequence-gate.json').read_text())['passed']
    for f,h in json.loads((p/'build.json').read_text())['sha256'].items():
        assert hashlib.sha256(Path(f).read_bytes()).hexdigest()==h
    checks=[]
    for rank in (0,1):
        def data(what):return read(p/f'{what}-rank{rank}.jsonl')
        layers=data('setup')[0]['layers']
        k={r['tag']:r for r in data('kernels')}
        logits=defaultdict(dict)
        for r in data('logits'):logits[r['tag']][r['step']]=r['sha256']
        numeric=data('numeric')
        for b in [1,8,32]:
            for mode in modes:
                tag=f'128-{b}-93-{mode}-5-0'
                assert len(logits[tag])==4 and logits[tag]==logits[f'128-{b}-93-native-5-0']
                def count(s):return sum(n for key,n in k[tag]['kernels'].items() if s in key)
                if mode=='tagged':
                    def funcs(t):return {n:v for n,v in k[t]['kernels'].items() if 'tagged_o<' in n}
                    assert funcs(tag)==funcs(f'128-{b}-93-flags-5-0')
                assert count('tagged_o<')==(layers if mode in ('tagged','flags') else 0)
                assert count('reduce_scatter(')==(layers if mode=='o_fused' else 0)
                assert count('qkv_native_epilogue')==(0 if mode=='native' else layers)
                nvals=0
                if mode not in ('native','epilogue'):
                    nums=[r for r in numeric if r['tag']==f'64-{b}-91-{mode}-2-1']
                    assert sorted(r['layer'] for r in nums)==list(range(layers))
                    for r in nums:
                        assert all(m['exact'] for m in r['values'].values())
                        nvals+=r['values']['o_partial' if mode=='local' else 'o_reduced']['elements']
                checks.append(dict(model=p.name,batch=b,rank=rank,mode=mode,logits_equal=4,o_checked=nvals,original_fused=count('reduce_scatter('),new_kernel=count('tagged_o<'),sglang_allreduce=count('cross_device_reduce_1stage')))
    return pairs,checks

def write(name,items):
    with open(name+'.csv','w') as f:
        w=csv.DictWriter(f,fieldnames=list(items[0]))
        w.writeheader();w.writerows(items)
def collect(final=True):
    allpairs=[];diags=[];summary=[]
    for m in ('Qwen3-32B','Qwen3-30B-A3B'):
        p=Path('results',m)
        if not final and not (p/'trials.jsonl').exists():continue
        pairs,check=audit(p,final)
        allpairs+=pairs;diags+=check
        for b in (1,8,32):
            def subset(mode):return [t for t in pairs if t['batch']==b and t['mode']==mode]
            for mode in modes:
                group=subset(mode)
                if not group:continue
                avg={k:mean(t[k] for t in group) for k in ('wall','pre','dec','energy')}
                row=dict(model=m,batch=b,mode=mode,n=len(group),wall_ms=avg['wall'],prefill_ms=avg['pre'],decode_ms=avg['dec'],J=avg['energy'])
                for ref in ('native','flags','tagged'):
                    refgroup=subset(ref)
                    for k in ('wall','dec'):
                        row[k+'_vs_'+ref]=100*(1-avg[k]/mean(t[k] for t in refgroup))
                    row['wins_vs_'+ref]=sum(t['wall']<u['wall'] for t,u in zip(group,refgroup,strict=True))
                print(m,b,mode,len(group),*(round(row[k],2) for k in ('wall_ms','decode_ms','wall_vs_native','wall_vs_flags','dec_vs_flags')))
                summary.append(row)
    if final:
        write('paired',allpairs);write('verification',diags);write('summary',summary)
    return summary
if __name__=='__main__':collect()
