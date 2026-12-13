"""Offline, only read the pinned GSP file. Output code/data slices for manual review."""
from pathlib import Path
import hashlib,struct,zlib,capstone as cs
root=Path(__file__).resolve().parent
import sys
src=Path(sys.argv[1]) if len(sys.argv)>1 else root.parents[1]/'A800-调频反汇编/原件/gsp_tu10x.bin'
raw=src.read_bytes()
assert hashlib.sha256(raw).hexdigest()=='e088d910e9c5efcc9d24a5a7fbe62cc37e440dfd696ff8541297a3d302f6edea'
b=raw[64:64+0x17740c8];sec=[struct.unpack_from('<QQQ',b,struct.unpack_from('<Q',b,40)[0]+64*i+16) for i in (19,20,22)]
def off(v):return next(o+v-a for a,o,n in sec if a<=v<a+n)
md=cs.Cs(cs.CS_ARCH_RISCV,cs.CS_MODE_RISCV64|cs.CS_MODE_RISCVC)
ranges=[(0x4e0b224,0x4e0b290),(0x4e0bdcc,0x4e0be38),(0x4e12180,0x4e122ec),(0x4e4c78c,0x4e4eff0),(0x4e4f8c8,0x4e4fa84),(0x4e5a8c4,0x4e5bc90),(0x549d87c,0x549dc48),(0x54a1e64,0x54a2350),(0x54a2560,0x54a2714),(0x54d499c,0x54d4a84),(0x54d4f40,0x54d50a0),(0x54d6598,0x54d66e0),(0x4df46f0,0x4df4710),(0x4df04b4,0x4df061c),(0x4d2daec,0x4d2db20)]
with (root/'GSP.asm').open('w') as f:
 for a,e in sorted(ranges):
    pc=a
    for x,n,op,arg in md.disasm_lite(b[off(a):off(e)],a):
        assert x==pc and n==4
        if op in ['jal','j','beq','bne','beqz','bnez','bge','blt','bgeu','bltu','bgez','bltz','bgtz','blez']:
            imm=arg.split()[-1];arg=arg[:-len(imm)]+hex(x+int(imm,0))
        extra=''
        if op=='jalr' and arg.startswith('ra, ra, ') and b[off(x)-4]==0x97:
            v=struct.unpack_from('<I',b,off(x)-4)[0];extra='    # '+hex((x-4+(v&0xfffff000)+int(arg.split()[-1],0))&0xfffffffe)
        print(f'{x:08x}  {b[off(x):off(x)+n].hex(" ")}  {op:8s} {arg}{extra}',file=f);pc=x+n
    assert pc==e
img=zlib.decompress(raw[0x11a4308:0x11a4308+0x2d6bf],-15)
assert hashlib.sha256(img).hexdigest()=='b930d301eb90a4dc0c47924f21d12f189a9a23aaf85c81bbd4fea8578e93d5bd'
dm=img[0x49c00:]
with (root/'字节核验.txt').open('w') as f:
 for v in [0x40a38c0,0x40a6610,0x40a66f0,0x40a6770,0x40a6780,0x40a67c8,0x40a6810,0x40a6830,0x40a6840,0x40a6850,0x40a68f0,0x40a6e08,0x40a6e18]:
    print(f'G:{v:x} outer+{off(v)+64:#x}',b[off(v):off(v)+32].split(b'\0')[0].decode(),file=f)
 for v,n in [(0x40a6544,20),(0x40a6594,10)]:
    for i in range(n):print(f'G:{v+4*i:x} case={i:#x} handler={struct.unpack_from("<I",b,off(v)+4*i)[0]:#x}',file=f)
 for v,n in [(0x166f0,0xe80),(0x17570,0x610),(0x242c,0x14),(0x2440,0x14),(0x22bc,0x14),(0x229c,0x14),(0x1c88,0x50)]:
    a=dm[v:v+n];assert len(a)==n and not any(a);print(f'D:{v:x} image+{v+0x49c00:#x} length={n:#x} nonzero=0',file=f)
 for v in range(0x1868c,0x186b0,12):print(f'D:{v:x}',*[hex(x) for x in struct.unpack_from('<3I',dm,v)],file=f)
 for v in [0x6c300,0x768b0,0x869c0,0x190c80]:print(f'group address {v:#x} exceeds static DMEM slice length {len(dm):#x}',file=f)
fal=(root.parent/'证据/Falcon.asm').read_bytes();assert hashlib.sha256(fal).hexdigest()=='b58cffc262c4ca9d4fd96f73ce66da6987e2e0b3c2a617ee43b2e9a6cc23958f'
with (root/'PMU.asm').open('w') as f:
 for l in fal.decode().splitlines():
    a=int(l[:8],16)
    if any(lo<=a<hi for lo,hi in [(0x20ff,0x211b),(0x14f21,0x15bbd),(0x175ff,0x176bc),(0x18292,0x183c8),(0x199ba,0x19ab7),(0x1d076,0x1d106),(0x1d82b,0x1daa8),(0x1e190,0x1e57c),(0x1e700,0x1e89f),(0x26cef,0x27030),(0x331db,0x33345),(0x35ee7,0x360ef),(0x374cb,0x374e0),(0x38099,0x382ee),(0x3902e,0x393dc),(0x39733,0x39756),(0x39b8e,0x39cc1),(0x3a233,0x3a277),(0x3a54b,0x3a61f)]):
        h=bytes.fromhex(l[10:26]);assert img[256+a:256+a+len(h)]==h;print(l,file=f)
