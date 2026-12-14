"""Check that each measured result can be paired and the exported tables agree with source timings."""
from analyze import *
import hashlib
def audit(folder,model):
    p=Path(folder,model)
    for f,expected in json.loads((p/'build.json').read_text())['sha256'].items():
        if Path(f).exists(): assert hashlib.sha256(Path(f).read_bytes()).hexdigest()==expected
    trials=rows(p/'trials.jsonl')
    assert len(set(t['tag'] for t in trials))==len(trials)
    for rank in [0,1]:
        events=rows(p/f'executed-rank{rank}.jsonl')
        assert [t['tag'] for t in trials]==[e['tag'] for e in events]
        for t,e in zip(trials,events):
            assert t['B']==len(t['ids']) and all(len(x)==t['output'] for x in t['ids'])
            assert t['output']==e['decode_steps']+1
            assert e['graph']!=t['verify']
    r0=[r for r in csv.DictReader(open(Path(folder,'summary.csv'))) if r['model']==model]
    nv=rows(p/'nvml.jsonl')
    assert all(a[0]<b[0] for a,b in zip(nv,nv[1:]))
    for r in r0:
        cases=[t for t in trials if t['topic']<90 and t['mode']==r['mode'] and str(t['L'])==r['input'] and str(t['B'])==r['batch']]
        assert sorted(t['topic'] for t in cases)==[0,3,6]
        assert math.isclose(float(r['wall_ms']),1000*st.mean(t['seconds'] for t in cases))
        assert all(len(t['joules'])==2 and min(t['joules'])>0 for t in cases)
    print(folder,model,len(r0)*3,'measurements',len(nv),'NVML samples OK')
if __name__=='__main__':
    for group in ('results','fp8'):
        for m in ('Qwen3-32B','Qwen3-30B-A3B'):
            audit(group,m)
