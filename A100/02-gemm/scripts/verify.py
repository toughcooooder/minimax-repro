"""Check raw file hashes, board identity, calculations and frozen files on the local server."""
from comparison import *
import re
def verify():
    uid=set();csvs=0
    for mode in runs:
        d=target/mode
        check(d,400)
        for part in ('before','after'):
            txt=(d/(part+'.txt')).read_text()
            matches=re.findall(r'GPU UUID\s+: (GPU-[-0-9a-fA-F]+)',txt)
            assert len(matches)==1
            uid.update(matches)
            assert re.search(r'Current Power Limit\s+: 400.00 W',txt)
        csvs+=sum(1 for x in d.glob('*.csv') if x.name!='supported.csv')
        q=data(d,'phase');plan=np.loadtxt(source/(mode+'.plan'),ndmin=2)
        assert np.all(plan[:,-2]==q[:,1]) and np.all(np.abs((q[:,3]-q[:,2])/1e9-plan[:,-1])<.1)
        if plan.shape[1]==3:assert np.all(plan[:,0]==q[:,5])
        n=data(d,'nvml')
        assert np.all(n[:,12]==400000) and np.all(np.isin(n[:,6],[0,4]))
        assert (base/'a100/bin'/(mode+'.plan')).read_bytes()==(source/(mode+'.plan')).read_bytes()
    assert len(uid)==1 and csvs==41
    print('Verified GPU1 and 400 W on all 10 runs, 41 CSVs, matching plans')
    for f,h in json.loads((target/'frozen.json').read_text()).items():
        assert hashlib.sha256(Path(f).read_bytes()).hexdigest()==h
    assert hashlib.sha256((here/'frozen_model.json').read_bytes()).hexdigest() in (here/'freeze.log').read_text()
    assert (here/'frozen_model.json').stat().st_mtime_ns < (target/'perm/before.txt').stat().st_mtime_ns
    assert (target/'frozen.json').stat().st_mtime_ns < (target/'prospective/before.txt').stat().st_mtime_ns
    print('Frozen checksums and order verified')
    results,_,_=report()
    rows=[r for r in results if r['card']=='A100_400']
    print('Total GEMMs',sum(r['gemms'] for r in rows),'s',sum(r['elapsed_s'] for r in rows),'peak C',max(r['peak_C'] for r in rows))
    print('NVML',sum(r['host_n'] for r in rows),'power',sum(r['power_n'] for r in rows))
if __name__=='__main__':verify()
