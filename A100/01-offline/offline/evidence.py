"""Read only ordinary files. All offsets refer to .text or application PC."""
import csv,hashlib,re,subprocess,struct,zlib
from pathlib import Path
here=Path(__file__).resolve().parent
ev=here/'evidence'
ev.mkdir(exist_ok=True)
root=here.parent
repo=root/'minimax-repro'
def read(path,expected):
    b=Path(path).read_bytes()
    if hashlib.sha256(b).hexdigest()!=expected:raise ValueError(path)
    return b
def run(*args):return subprocess.check_output(args,text=True)
def symtab(path):
    return {name:(int(v,16),int(size,16)) for v,size,ty,name in (l.split() for l in run('nm','-n','-S',path).splitlines() if len(l.split())==4) if ty.lower()=='t'}
def host():
    paths=['/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary','/lib/modules/5.10.134-17.2.al8.x86_64/kernel/drivers/video/nvidia.ko']
    sha=['3fd6334429c3ce4aba26349716c5c4e59e5ddc00eb537d0ee2d916f3f94deb7b','6857dc6ae1548624d015a2253add8edeeebe63b494df40499f2ad7da39bb4c49']
    tables=[]
    for path,h in zip(paths,sha):
        data=read(path,h)
        off=int(re.search(r'\] \.text\s+PROGBITS\s+\w+\s+(\w+)',run('readelf','-SW',path))[1],16)
        tables.append((symtab(path),data[off:]))
    with (ev/'host.csv').open('w') as f:
        w=csv.writer(f);w.writerow(['symbol','object_pc','module_pc','bytes','raw_identical','object_sha256'])
        for suffix in ['011665','011664','044833','044845','044837','044855','013897','044859','044863','044864','018988','044901','011681','043936','043937','043938','003853','043935']:
            name='_nv'+suffix+'rm'
            (a,na),(b,nb)=[s[name] for s,t in tables]
            x=tables[0][1][a:a+na];y=tables[1][1][b:b+nb]
            w.writerow([name,hex(a),hex(b),na,x==y,hashlib.sha256(x).hexdigest()])
            assert x==y and len(x)>0,name
            txt=run('objdump','-drw','-Mintel','--start-address='+hex(a),'--stop-address='+hex(a+na),paths[0])
            (ev/(name+'.asm')).write_text(txt)
    print('18 x86 functions identical in pinned object and kernel module (unrelocated bytes)')
    obj=Path(paths[0]).read_bytes()
    rows=[]
    for pos in [0x220134d,0x2201218,0x220120c,0x22012e0,0x2201313]:
        fmt=obj[0xc9fe60+pos:][:40].split(b'\0')[0].decode()
        start=0
        for i,m in enumerate(re.finditer('[bwd]',re.sub(r'(\d+)([bwd])',lambda m:m[2]*int(m[1]),fmt))):
            n={'b':1,'w':2,'d':4}[m[0]]
            rows.append([hex(pos),fmt,i,hex(start),n,hex(0xb0+4*i) if fmt.startswith('2b8d') else ''])
            start+=n
    with (ev/'formats.csv').open('w') as f:
        w=csv.writer(f);w.writerow(['rodata','format','slot','packed','width','rbp_3x']);w.writerows(rows)
def falcon():
    img90=read(root/'a100/static/pmu.bin','ae567bb86481b925e516154bf8862b74a40800955fb43c3f8d0b2e948e1bc0d1')
    raw=read(root/'inputs/gsp_tu10x.bin','e088d910e9c5efcc9d24a5a7fbe62cc37e440dfd696ff8541297a3d302f6edea')
    img144=zlib.decompress(raw[0x11a4308:0x11a4308+0x2d6bf],-15)
    assert hashlib.sha256(img144).hexdigest()=='b930d301eb90a4dc0c47924f21d12f189a9a23aaf85c81bbd4fea8578e93d5bd'
    paths=[root/'a100/static/Falcon.asm',repo/'A800-DVFS-静态重建/证据/Falcon.asm']
    hashes=['58253c1867d05020375a09ed5fd7337359ceb85ba2163d90c7c84e4a57c52de3','b58cffc262c4ca9d4fd96f73ce66da6987e2e0b3c2a617ee43b2e9a6cc23958f']
    tables=[]
    for path,sha in zip(paths,hashes):
        tables.append({int(l[:8],16):l for l in read(path,sha).decode().splitlines() if re.match('^[0-9a-f]{8}:',l)})
    spans=[
    ('sdiv',0x1f5e,0x1f9f,0),('mul32',0x1fda,0x1ff4,0),
    ('history_init',0x14f19,0x14f74,8),('period',0x15210,0x1523a,8),('ticks',0x1538a,0x153a4,8),
    ('rail_init',0x155b4,0x156e2,8),('gain_init',0x156e2,0x157db,8),('history_budget',0x175fb,0x176b4,8),
    ('gain_use',0x182cb,0x18322,8),('policy_setup',0x1d98c,0x1d9bd,8),('relation_setup',0x1da08,0x1da42,8),
    ('group_copy',0x1e41c,0x1e536,8),('rail_setup',0x391af,0x391f1,22),('device_type',0x39212,0x3922a,22),
    ('device_setup',0x39278,0x392b5,22),('fll_setup',0x3a227,0x3a25d,22),('vf_setup',0x3a578,0x3a602,22)]
    with (ev/'cross.csv').open('w') as f, (ev/'pairs.txt').open('w') as output:
        w=csv.writer(f);w.writerow(['block','pc_90','pc_144','instructions','bytes','identical_bytes','different_instructions','pc_relative_or_absolute_control_changes','handler_loads','unclassified'])
        for name,lo,hi,d in spans:
            lines=[(a,tables[0][a],tables[1][a+d]) for a in tables[0] if lo<=a<hi]
            print('\n',name,file=output)
            diffs=controls=total=same=handlers=0
            for pc,x,y in lines:
                assert '???' not in x+y
                sx,sy=x[32:].strip(),y[32:].strip()
                u,v=(bytes.fromhex(s[10:25]) for s in (x,y))
                assert len(u)==len(v) and u==img90[256+pc:256+pc+len(u)] and v==img144[256+pc+d:256+pc+d+len(v)]
                total+=len(u);same+=sum(i==j for i,j in zip(u,v))
                if sx!=sy:
                    diffs+=1
                    if sx.split()[0] in ('bra','lbra','lcall') and sx.rsplit(' ',1)[0]==sy.rsplit(' ',1)[0] and int(sy.split()[-1],16)-int(sx.split()[-1],16) in (8,22,0):controls+=1
                    if sx.split()[0]=='mov' and sx.rsplit(' ',1)[0]==sy.rsplit(' ',1)[0]:
                        p,q=int(sx.split()[-1],16),int(sy.split()[-1],16)
                        if q-p in (8,22) and p in tables[0] and q in tables[1] and tables[0][p][32:].strip()==tables[1][q][32:].strip():handlers+=1
                print(x.ljust(67)+' | '+y,file=output)
            row=[name,hex(lines[0][0]),hex(lines[0][0]+d),len(lines),total,same,diffs,controls,handlers,diffs-controls-handlers]
            w.writerow(row);print(*row)
if __name__=='__main__':host();falcon()
