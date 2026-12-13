"""Offline only: parse the fixed 550.144.03 ELF; decode selected RV64 and Falcon blocks.
Usage: python3 reconstruct.py [path/to/gsp_tu10x.bin]
ENVYDIS may point at a local envytools binary. No driver or firmware is executed.
"""
from pathlib import Path
import hashlib,os,re,struct,subprocess,sys,zlib
import capstone as cs
root=Path(__file__).resolve().parent
out=root/'证据';out.mkdir(exist_ok=True)
source=Path(sys.argv[1]) if len(sys.argv)>1 else root.parent/'A800-调频反汇编/原件/gsp_tu10x.bin'
env=Path(os.environ.get('ENVYDIS',root.parent/'tools/build/envydis'))
def sha(b):return hashlib.sha256(b).hexdigest()
def u(b,k,fmt):return struct.unpack_from('<'+fmt,b,k)
def sections(b):
    assert b[:6]==b'\x7fELF\x02\x01'
    off,=u(b,40,'Q');stride,n,idx=u(b,58,'HHH');ss=[u(b,off+stride*i,'IIQQQQ') for i in range(n)]
    start=ss[idx][4]; return {b[start+s[0]:].split(b'\0',1)[0].decode():s[3:] for s in ss}
raw=source.read_bytes();assert sha(raw)=='e088d910e9c5efcc9d24a5a7fbe62cc37e440dfd696ff8541297a3d302f6edea'
outer=sections(raw);_,base,size=outer['.fwimage'];b=raw[base:base+size];inner=sections(b)
def off(v):return next(p+v-a for a,p,n in inner.values() if a<=v<a+n)
def get(v,fmt):return u(b,off(v),fmt)
def cstr(v):return b[off(v):].split(b'\0',1)[0].decode()
log=[f'GSP SHA256 {sha(raw)}; .fwimage offset {base:#x} size {size:#x}',f'Capstone {cs.__version__}; envydis sha256 {sha(env.read_bytes())}',f'fwversion: {raw[outer[".fwversion"][1]:][:outer[".fwversion"][2]].rstrip(bytes(1)).decode()}']
for name,(va,k,n) in inner.items():
    if name.startswith('.section_task_rm_elf_') and n:log.append(f'{name} VA {va:#x} file {base+k:#x} size {n:#x}')
arch=0x417a778
assert get(arch,'Q')==(2,)
items={}
for i in range(2):
    name,rec=get(arch+8+i*16,'QQ');length,n,v,flags=get(rec,'IIQQ');assert flags==3
    data=zlib.decompress(b[off(v):off(v)+n],-15);assert len(data)==length
    items[cstr(name)]=data;log.append(f'{cstr(name)} archive {arch:#x} record {rec:#x} VA {v:#x} file {off(v)+base:#x} compressed {n:#x} decoded {length:#x} SHA256 {sha(data)}')
img=items['ucode_image'];desc=items['ucode_desc'];assert sha(img)=='b930d301eb90a4dc0c47924f21d12f189a9a23aaf85c81bbd4fea8578e93d5bd'
start,=u(desc,0x64,'I');limit,=u(desc,0x80,'I');dm=start+limit
assert (start,dm)==(256,0x49c00)
log.append(f'Falcon app base in image {start:#x}; data base {dm:#x}; descriptor timestamp {desc[16:80].split(bytes(1))[0]!r}')
log.append('GSP assertion strings (virtual addresses)')
for a in (0x4122448,0x4122830,0x4122880,0x41228c8,0x4122920,0x4122968,0x41229b0,0x4122a08,0x4122ba8): log.append(f'{a:08x} {cstr(a)}')
# Only the disassembler runs. Its stdin is a local byte sequence, never a device.
text=subprocess.run([str(env),'-m','falcon','-V','fuc6','-i','-n','-d',f'{start:x}','-l',f'{limit:x}'],input=img,stdout=subprocess.PIPE,check=True).stdout.decode()
fal={int(line[:8],16):line for line in text.splitlines() if re.match('^[0-9a-f]{8}:',line)}
rv={};md=cs.Cs(cs.CS_ARCH_RISCV,cs.CS_MODE_RISCV64|cs.CS_MODE_RISCVC)
for lo,hi in [(0x57536a0,0x5753760),(0x5725bd8,0x5726e3c),(0x549bf70,0x549c050),(0x549d9d0,0x549dc30),(0x54cf634,0x54cf69c),(0x54d1090,0x54d1398),(0x54d21d0,0x54d22e0),(0x54d2f50,0x54d3260),(0x54d499c,0x54d4a84),(0x54d4f40,0x54d50a0),(0x54d5224,0x54d5550),(0x54d6598,0x54d66e4),(0x54d7800,0x54d7890)]:
    for pc,n,op,arg in md.disasm_lite(b[off(lo):off(hi)],lo):
        if op in ['jal','j','beq','bne','beqz','bnez','bge','blt','bgeu','bltu','c.j','c.beqz','c.bnez']:
            x=arg.split()[-1];arg=arg[:-len(x)]+hex(pc+int(x,0))
        rv[pc]=f'{pc:08x}: {b[off(pc):off(pc)+n].hex(" "):<21} {op} {arg}'.rstrip()
D={}
for lo,hi in [(0xa18,0xa38),(0xe80,0xea0),(0x1806c,0x182dc),(0x25f38,0x26540)]:
    for a in range(lo,hi,4):D[a]=f'{a:08x}: {img[dm+a:dm+a+4].hex(" "):<21} .u32 0x{u(img,dm+a,"I")[0]:08x}'
for a,dst in [(0x1a071,0x30874),(0x1d061,0x17603),(0x1813b,0x19fce),(0x18251,0x19fce),(0x3df83,0x37b53),(0x382b4,0x21f67),(0x3e744,0x4770f),(0x3e643,0x4770f),(0x3b771,0x280c2),(0x3c548,0x280a5),(0x27dc4,0x2ff5b),(0x27e45,0x28bf4),(0x2e735,0x2f372),(0x2f423,0x30874)]:
    assert img[start+a:start+a+4]==b'\x7e'+dst.to_bytes(3,'little') and f'lcall {dst:#x}' in fal[a]
for a,w in [(0x264c0,0x2607c),(0x2607c,0x25f58),(0x25f5c,0x3b434),(0x25f60,0x3c1c6),(0x25f94,0x3b710),(0x25f98,0x3c536),(0x25f9c,0x3c515),(0xe8c,0xd8),(0xe80,0x1cc21)]:assert u(img,dm+a,'I')[0]==w
assert all(u(img,dm+0x260b0+12*i,'III')==(0x25f90,0,k) for i,k in enumerate([3,4,5,6,7,8,12,13]))
for a in [0x5726658,0x5726684,0x5753754,0x54d22b4,0x54d4a68,0x54d4f78]:assert a in rv
for name,code in [('Falcon',fal),('GSP-RV64',rv),('DMEM',D)]:
    payload=('\n'.join(code[k] for k in sorted(code))+'\n').encode();(out/(name+'.asm')).write_bytes(payload);log.append(f'{name} rows {len(code)} SHA256 {sha(payload)}')
log.append('Falcon linear listing: unknown instruction lines '+str(sum('???' in s for s in fal.values())))
(out/'manifest.txt').write_text('\n'.join(log)+'\n');print('\n'.join(log))
