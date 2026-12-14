"""Build a whitelisted trace subset, without system environment or unrelated string IDs."""
from pathlib import Path
import shutil,sqlite3,hashlib,re
src=Path(__file__).resolve().parent;out=src/'delivery';d=out/'main';d.mkdir(exist_ok=True,parents=True)
dst=d/'prefill.sqlite'
if dst.exists():dst.unlink()
c=sqlite3.connect(dst)
c.execute('attach database ? as orig',(str(src/'main/prefill.sqlite'),))
for t in ['StringIds','NVTX_EVENTS','CUPTI_ACTIVITY_KIND_KERNEL','TARGET_INFO_GPU_METRICS','GPU_METRICS','CUPTI_ACTIVITY_KIND_RUNTIME','CUPTI_ACTIVITY_KIND_CUDA_EVENT','CUPTI_ACTIVITY_KIND_MEMSET','CUPTI_ACTIVITY_KIND_SYNCHRONIZATION','META_DATA_EXPORT']:
    schema=c.execute('select sql from orig.sqlite_master where name=?',(t,)).fetchone()[0]
    c.execute(schema)
    where=''
    if t=="META_DATA_EXPORT":where=" WHERE name LIKE 'EXPORT_PRODUCT_%' OR name LIKE 'EXPORT_SCHEMA_%'"
    if t=='StringIds':
        where=' WHERE id IN ('+' UNION '.join('SELECT '+i+' FROM orig.CUPTI_ACTIVITY_KIND_KERNEL' for i in ['shortName','demangledName','mangledName'])+' UNION SELECT nameId FROM orig.CUPTI_ACTIVITY_KIND_RUNTIME)'
    c.execute('INSERT INTO main.'+t+' SELECT * FROM orig.'+t+where)
c.commit()
assert c.execute("pragma integrity_check").fetchone()[0]=='ok'
for t,col in [('StringIds','value'),('NVTX_EVENTS','text'),('META_DATA_EXPORT','value')]:
    assert not any(re.search(r'(API_KEY|PASSWORD|_TOKEN=|GPU-[a-f0-9-]{20,}|/root/|/data/|\x00)',s or '') for s, in c.execute('SELECT '+col+' FROM main.'+t))
c.close()
for f in ['result.json','anchors.json','inputs.json','nvml.csv','power.csv','voltage.csv']:shutil.copyfile(src/'main'/f,d/f)
for name in ['before.txt','after.txt']:
    text=(src/'main'/name).read_text().splitlines()
    (d/name).write_text('\n'.join(s for s in text if s.startswith('GPU 0000') or re.match('^ *(Product Name|VBIOS Version|Bus Id|Current Power Limit|GPU Current Temp|Driver Version|Default Power Limit|Max Power Limit|Min Power Limit) +:',s))+'\n')
for name in ['analyze.py','observe.cpp','prefill.py','run.sh']:shutil.copyfile(src/name,out/name)
(d/'SHA256SUMS').write_text(''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+p.name+'\n' for p in sorted(d.iterdir()) if p.name!='SHA256SUMS'))
