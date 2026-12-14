"""Compare paired SGLang generations, including wall time, per-step decode and board energy."""
from collections import defaultdict
from pathlib import Path
import csv,json,sys,math,statistics as st

def rows(file):
    return [json.loads(line) for line in file.read_text().splitlines()]

def csv_write(path,data):
    with path.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(data[0]))
        w.writeheader()
        w.writerows(data)

def read_run(path):
    raw=rows(path/'trials.jsonl')
    measured=[t for t in raw if t['topic']<90]
    assert measured
    tags={t['tag'] for t in measured}
    assert len(tags)==len(measured)
    batches=sorted({t['B'] for t in measured})
    modes=sorted({t['mode'] for t in measured})
    checks=[]
    for rank in (0,1):
        def read(name):return rows(path/f'{name}-rank{rank}.jsonl')
        times={t['tag']:t for t in read('executed')}
        for t in measured:
            e=times[t['tag']]
            assert e['graph'] and e['decode_steps']==t['output']-1 and e['mode']==t['mode']
            if rank==0:
                t.update(prefill_ms=e['prefill_ms'],decode_ms=e['decode_ms'],wall_ms=t['seconds']*1000,energy_J=sum(t['joules']))
        layers=read('setup')[0]['layers']
        graphs={(r['batch'],r['mode']):r['layers'] for r in read('graphs')}
        logits=defaultdict(dict)
        for l in read('logits'):logits[l['tag']][l['step']]=l['sha256']
        kernels={k['tag']:k for k in read('kernels')}
        for b in batches:
            values=[r for r in read('numeric') if r['tag']==f'64-{b}-91-matched-2-1']
            assert sorted(r['layer'] for r in values)==list(range(layers))
            assert all(set(r['values'])=={'q','k','v','o_reduced'} for r in values)
            n=sum(v['elements'] for r in values for v in r['values'].values())
            wrong=sum(v['different'] for r in values for v in r['values'].values())
            assert not wrong
            for mode in modes:
                tag=f'128-{b}-93-{mode}-5-0'
                assert graphs[b,mode]==([] if mode=='native' else list(range(layers)))
                ref=logits[f'128-{b}-93-native-5-0']
                assert len(ref)==len(logits[tag])==4
                exact=sum(v==ref[s] for s,v in logits[tag].items())
                def count(pat):return sum(n for k,n in kernels[tag]['kernels'].items() if pat in k)
                q=count('tc_qkv_norm_rope_store')
                o=count('tc_output_reduce_scatter')+count('simt_o_reduce_scatter')
                epi=count('qkv_native_epilogue')
                assert q==(layers if mode in ('matched','q_fused') else 0)
                assert o==(layers if mode in ('matched','o_fused') else 0)
                assert epi==(layers if mode in ('epilogue','o_fused') else 0)
                checks.append(dict(model=path.name,rank=rank,batch=b,mode=mode,logits_exact_of_4=exact,
                    matched_elements=n if mode=='matched' else '',matched_errors=wrong if mode=='matched' else '',
                    qkv_calls=q,o_calls=o,post_calls=epi))
    nv=rows(path/'nvml.jsonl')
    groups=defaultdict(dict)
    for t in measured:
        groups[t['L'],t['B'],t['output']][t['topic'],t['mode']]=t
    summaries=[]
    for (l,b,out),group in groups.items():
        topics=sorted({topic for topic,arm in group})
        if len(group)!=len(topics)*len(modes):
            assert not (path/'sequence-gate.json').exists()
            continue
        base=[group[i,'native'] for i in topics]
        for mode in modes:
            runs=[group[i,mode] for i in topics]
            assert all(a['prompt_sha256']==c['prompt_sha256'] for a,c in zip(base,runs))
            exact=sum(x==y for a,c in zip(base,runs) for x,y in zip(a['ids'],c['ids'],strict=True))
            row=dict(model=path.name,input=l,batch=b,output=out,mode=mode,pairs=len(base),exact_sequences=exact,sequences=b*len(base))
            for field in ['prefill_ms','decode_ms','wall_ms','energy_J']:
                v=st.mean(r[field] for r in runs)
                row[field]=v
                row[field+'_gain_pct']=100*(1-v/st.mean(r[field] for r in base))
            row['decode_step_ms']=row['decode_ms']/(out-1)
            row['decode_tok_s']=1000*b/row['decode_step_ms']
            row['prefill_tok_s']=1000*b*l/row['prefill_ms']
            row['output_tok_s']=1000*b*out/row['wall_ms']
            pairs=[100*(1-c['seconds']/a['seconds']) for a,c in zip(base,runs)]
            row.update(wall_wins=sum(p>0 for p in pairs),pair_min_pct=min(pairs),pair_max_pct=max(pairs))
            samples=[s for r in runs for s in nv if r['start']<=s[0]<r['start']+r['seconds']]
            for rank in (0,1):
                for idx,field in enumerate(['W','MHz','MiB','C','util_pct']):
                    row[f'gpu{rank}_{field}']=st.mean(s[rank+1][idx] for s in samples)
            summaries.append(row)
    return summaries,checks
if __name__=='__main__':
    root=Path(sys.argv[1] if len(sys.argv)>1 else 'results')
    summaries=[];checks=[]
    for path in sorted(root.glob('Qwen*')):
        if not (path/'sequence-gate.json').exists():continue
        data,diag=read_run(path)
        summaries.extend(data);checks.extend(diag)
        for mode in ['matched','epilogue']:
            d=[x for x in data if x['mode']==mode]
            if not d:continue
            print(path.name,mode,'exact',sum(x['exact_sequences'] for x in d),'/',sum(x['sequences'] for x in d))
            for x in d:print(x['input'],x['batch'],*[round(x[f+'_ms_gain_pct'],2) for f in ['prefill','decode','wall']],x['wall_wins'])
            print('mean',*[round(st.mean(x[f+'_ms_gain_pct'] for x in d),2) for f in ['prefill','decode','wall']])
    if summaries:
        csv_write(root/'summary.csv',summaries)
        csv_write(root/'verification.csv',checks)
