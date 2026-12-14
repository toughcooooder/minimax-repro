import csv, json, statistics,math
from pathlib import Path
def validate(file):
    data=json.loads(file.read_text())
    r={item['name']:item for item in data['rows']}
    args=data['args']; B=args['B']; steps=args['steps']
    assert data['n']==dict(moe=48,dense=64)[args['kind']]
    for row in r.values():
        assert len(row['step_ms'])==3 and all(len(t)==steps for t in row['step_ms'])
        assert math.isclose(row['ms'],statistics.median(sum(t)/steps for t in row['step_ms']))
        assert math.isclose(row['tps'],1000*B/row['ms'])
        assert len(row['tokens'])==steps and all(len(t)==B for t in row['tokens'])
    def tokens(m):return r[m]['tokens']
    def rate(m):return r[m]['tps']
    dp='DP2'; s='A2F2-bf16-serial'; a='A2F2-bf16'; m='A4F4-bf16'; g='A4F2-bf16'
    assert tokens(dp)==tokens(s)==tokens(a)
    best=max((i for i in r if i.endswith('-bf16')),key=rate)
    row=dict(source='A100' if 'local-' in file.name else 'A800',kind=args['kind'],B=B,L=args['L'],steps=steps,dp=rate(dp),serial=rate(s),pipe=rate(a),A4F4=rate(m),A4F2=rate(g),pipeline_pct=100*(rate(a)/rate(s)-1),aggregate_pct=100*(rate(g)/rate(m)-1),best=best,best_vs_dp_pct=100*(rate(best)/rate(dp)-1),prefill_last_match=r[dp]['first_vs_prefill'],A2F2_equal_DP2=True,A4F2_equal_A4F4=tokens(g)==tokens(m))
    print(row)
    return row
if __name__=='__main__':
    rows=[validate(p) for p in [*sorted(Path('../minimax-repro/results').glob('gen-*.json')),*sorted(Path('results').glob('local-*.json'))]]
    with open('results/verified.csv','w') as f:
        out=csv.DictWriter(f,fieldnames=list(rows[0]));out.writeheader();out.writerows(rows)
