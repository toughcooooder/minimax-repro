"""Read-only checks for the pinned host build. Archive location from ga100-recheck/rebuild.py."""
from pathlib import Path
import hashlib, struct, zlib, subprocess, re, platform
root=Path(__file__).resolve().parent
out=root/'static'
out.mkdir(exist_ok=True)
def sha(b):return hashlib.sha256(b).hexdigest()
def sections(b):
    assert b[:6]==b'\x7fELF\x02\x01'
    base=struct.unpack_from('<Q',b,40)[0]
    step,n,names=struct.unpack_from('<HHH',b,58)
    rows=[struct.unpack_from('<IIQQQQ',b,base+step*i) for i in range(n)]
    s=rows[names][4]
    return {b[s+r[0]:b.index(0,s+r[0])].decode():r[1:] for r in rows}
fw=Path('/lib/firmware/nvidia/550.90.07/gsp_tu10x.bin')
raw=fw.read_bytes()
assert sha(raw)=='945600ec1bc9e38819f5d15258570a5f7270ae4e6335a03cc894d6d14328a886'
print(fw,sha(raw))
outer=sections(raw)
assert '.fwsignature_ga100' in outer
k,n=outer['.fwimage'][-2:]
inner=raw[k:k+n]
sec=sections(inner)
def read(va,n):
    for ty,flags,a,p,size in sec.values():
        if ty==1 and a<=va<=a+size-n:
            return inner[p+va-a:p+va-a+n]
    raise ValueError(hex(va))
arch=0x4176778
assert struct.unpack('<Q',read(arch,8))[0]==2
module=Path('/lib/modules')/platform.release()/'kernel/drivers/video/nvidia.ko'
driver=module.read_bytes()
print('module',module,sha(driver))
for i,(name,fname,expected) in enumerate([
 ('ucode_desc','pmu.desc','b502e21ee4ca711b9c79cdb58de7a0667c3bdb1320967c3b3160fa634f1039ba'),
 ('ucode_image','pmu.bin','ae567bb86481b925e516154bf8862b74a40800955fb43c3f8d0b2e948e1bc0d1')]):
    ptr,rec=struct.unpack('<QQ',read(arch+8+i*16,16))
    assert read(ptr,len(name)+1)==name.encode()+b'\0'
    size,packed,va,flag=struct.unpack('<IIQQ',read(rec,24))
    assert flag==3 and size<=0x80700
    compressed=read(va,packed)
    d=zlib.decompressobj(-15)
    b=d.decompress(compressed,size+1)
    assert d.eof and d.unused_data==struct.pack('<II',zlib.crc32(b),size)
    assert len(b)==size and sha(b)==expected and driver.count(compressed)==1
    print(name,'archive',hex(arch),'record',hex(rec),'decoded',size,sha(b),'exact compressed match in module',hex(driver.index(compressed)))
    (out/fname).write_bytes(b)
desc=(out/'pmu.desc').read_bytes()
base=struct.unpack_from('<I',desc,0x64)[0]
length=struct.unpack_from('<I',desc,0x80)[0]
assert (base,length)==(0x100,0x49a00)
dis=root.parent/'replay/tools/build/envydis'
listing=subprocess.check_output([dis,'-m','falcon','-V','fuc6','-i','-n','-d',f'{base:x}','-l',f'{length:x}'],input=b)
(out/'Falcon.asm').write_bytes(listing)
prior=Path('/root/codex-work/ga100-recheck/falcon.asm')
if prior.exists():assert listing==prior.read_bytes()
print('Falcon',sha(listing),len(listing.splitlines()),'rows')
for pc,target in [(0x1d045,0x175fb),(0x1d061,0x17603)]:
    for file in [out/'Falcon.asm',root.parent/'replay/A800-DVFS-静态重建/证据/Falcon.asm']:
        for line in file.read_text().splitlines():
            if f'lcall {target:#x}' in line and abs(int(line[:8],16)-pc)<180:
                print(file.parent.name,line)
