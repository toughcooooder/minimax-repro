"""Read-only byte scan; never unpacks members to disk or opens devices."""
import os, zipfile,tarfile,re,struct,collections, pathlib, json
from pathlib import Path
base=Path(__file__).resolve().parents[2];here=Path(__file__).resolve().parent
stats=collections.Counter();hits=[];partial=[];names=[]
# scan for PCI option ROMs including non-sector-aligned containers. Verify signature, PCI pointer and vendor.
def check(b,name):
    stats['bytes']+=len(b);stats['objects']+=1
    if re.search(r'(?:\.rom$|vbios|boardobj|nvflash|\.dmp$|pmu.*(?:init|dump)|nvidia-bug-report)',Path(name).name,re.I):names.append(name)
    # Narrow signatures for complete, non-empty group-set payloads. Not a universal dump detector.
    for m in re.finditer(rb'\x01(?=...[\x01-\x20]\x00..)' ,b,re.S):
        i=m.start();tag=b[i];cnt=b[i+4]
        if i+0x24>len(b):continue
        mask=int.from_bytes(b[i+8:i+12],'little')
        if mask==0 or mask>>cnt:continue
        def match(h,w,types):return i+h+w*mask.bit_length()<=len(b) and all(b[i+h+j*w] in types for j in range(cnt) if mask>>j&1)
        if tag==1 and i+0x80<=len(b) and b[i+12] in (0x30,0x40) and match(128,112,(0,3,4,9,11,15,16)):
            if all(b[i+128+112*j+6] in (0,1) and b[i+128+112*j+7]!=0 for j in range(cnt) if mask>>j&1): hits.append([name,hex(i),'policy_candidate'])
        if tag==1 and match(16,64,(3,)) and 0< int.from_bytes(b[i+28:i+32],'little') <= int.from_bytes(b[i+32:i+36],'little') < 3000000 and mask&1:hits.append([name,hex(i),'device_candidate'])
        if tag==1 and bin(mask).count('1')>=2 and match(32,48,(3,)) and 0<int.from_bytes(b[i+16:i+20],'little')<=50000 and 100000<=int.from_bytes(b[i+20:i+24],'little')<=1500000 and b[i+24]>1:hits.append([name,hex(i),'fll_candidate'])
    for m in re.finditer(rb'\x05(?=....[\x00-\x02]..)' ,b,re.S):
        i=m.start();n=int.from_bytes(b[i+4:i+6],'little');mask=int.from_bytes(b[i+8:i+72],'little')
        if 1<=n<=512 and 2<=bin(mask).count('1') and mask.bit_length()<=n and i+272+32*mask.bit_length()<=len(b) and all(b[i+272+j*32] in (5,7,8) for j in range(n) if mask>>j&1):hits.append([name,hex(i),'vf_candidate'])
    for m in re.finditer(b'PCIR',b):
        p=m.start()
        if p+8>len(b) or b[p+4:p+6]!=b'\xde\x10': continue
        stats['PCIR_10de']+=1
        for h in re.finditer(b'\x55\xaa|\x56\x4e',b[max(0,p-65535):p]):
            i=max(0,p-65535)+h.start()
            if i+26<=p and i+struct.unpack_from('<H',b,i+24)[0]==p:hits.append([name,hex(i),hex(int.from_bytes(b[p+6:p+8],'little'))])
    for sig,key in [(b'\xff\xb8BIT\x00','BIT'),(b'\x55\xaa','AA55')]:
        stats[key]+=b.count(sig)
        if key=='BIT' and sig in b:hits.append([name,hex(b.find(sig)),key])
import sys
if not sys.argv[1:]:raise SystemExit('usage: inventory.py INPUT_DIR [INPUT_DIR ...]')
for root in map(Path,sys.argv[1:]):
    for d,sub,files in os.walk(root):
        sub[:]=[x for x in sub if x not in ('.git','vendor') or (x=='vendor' and root==base)]
        for f in files:
            p=Path(d)/f
            if here in p.parents or p.is_symlink() or not p.is_file():continue
            name=str(p.relative_to(root))
            try:
                if p.stat().st_size>768*1024**2:partial.append(name);continue
                check(p.read_bytes(),name);stats['files']+=1
                if f.lower().endswith(('.zip','.whl')):
                    with zipfile.ZipFile(p) as z:
                        stats['zip_whl']+=1
                        for m in z.infolist():
                            if m.is_dir():continue
                            if m.file_size>256*1024**2:partial.append(name+'!'+m.filename);continue
                            check(z.read(m),name+'!'+m.filename)
                elif f.lower().endswith(('.tar','.tgz','.tar.gz','.tar.xz')):
                    with tarfile.open(p,'r:*') as z:
                        stats['tar']+=1
                        for m in z:
                            if not m.isfile():continue
                            if m.size>256*1024**2:partial.append(name+'!'+m.name);continue
                            check(z.extractfile(m).read(),name+'!'+m.name)
            except Exception as e:partial.append([name,str(e)])
res=dict(scope='explicit scan roots; zip/whl/tar family first layer only, no recursive decompression',stats=stats,hits=hits,names=names,partial=partial)
(here/'inventory.local.json').write_text(json.dumps(res,ensure_ascii=False,indent=2));print(stats,hits[:10],names[:8],partial[:10])
