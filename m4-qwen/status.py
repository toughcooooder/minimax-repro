from analyze import *
for path in sorted(Path('results').glob('Qwen*')):
    if not (path/'nvml.jsonl').exists():continue
    data,checks=read_run(path)
    print(path.name,'logits checks',sum(r['logits_exact_of_4'] for r in checks),'/',4*len(checks))
    for x in data:
        if x['mode']!='native':print(x['input'],x['batch'],x['mode'],*[round(x[f+'_ms_gain_pct'],2) for f in ['prefill','decode','wall']],x['wall_wins'],x['pairs'])
