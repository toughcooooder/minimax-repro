from pathlib import Path
import os,json,hashlib,shutil,struct,re,csv
from static import k,methods
import numpy as np
root=Path(__file__).resolve().parent
ev=root/'evidence';ev.mkdir(exist_ok=True)
asm=Path(os.environ['BASE'])/'a100/static/Falcon.asm'
assert hashlib.sha256(k).hexdigest()=='3fd6334429c3ce4aba26349716c5c4e59e5ddc00eb537d0ee2d916f3f94deb7b'
assert hashlib.sha256(asm.read_bytes()).hexdigest()=='58253c1867d05020375a09ed5fd7337359ceb85ba2163d90c7c84e4a57c52de3'
spans=[(0x973c,0x975c),(0x9800,0x9899),(0x14b98,0x14db8),(0x17f76,0x183e0),(0x19eef,0x1a24d),(0x1a471,0x1a660),(0x21120,0x211fe),(0x2139a,0x21769),(0x22663,0x22667),(0x2416c,0x241a6),(0x30717,0x308ee),(0x309b0,0x30b83),(0x38948,0x38a17)]
(ev/'Falcon.asm').write_text('\n'.join(s for s in asm.read_text().splitlines() if re.match('^[0-9a-f]{8}:',s) and any(a<=int(s[:8],16)<=b for a,b in spans))+'\n')
with (ev/'fields.csv').open('w') as f:
 w=csv.writer(f);w.writerow(['command','name','bytes','symbol','offset'])
 from static import symbols
 for cmd,name in [(0x2080a616,'power model info'),(0x2080a0b1,'variables info'),(0x2080853a,'thermal info'),(0x2080853b,'thermal status'),(0x20809021,'VF info'),(0x20809022,'VF status')]:
  size,fn=methods[cmd];w.writerow([hex(cmd),name,hex(size),fn,hex(symbols[fn][0])])
for a in [49197,49169,49244,49245,49782,49783,48354,48355,11093,11526,11528,18709,17602]:
 fn=f'_nv{a:06d}rm.asm'
 (ev/fn).write_text((root.parent/'asm'/fn).read_text().replace(os.environ['K'],'nv-kernel.o_binary'))
for i in (0,1):
 p=root/f'gpu{i}'
 var=(p/'variables.bin').read_bytes()
 assert struct.unpack_from('<I',var,0x28c)[0]==struct.unpack_from('<I',var,0x2ac)[0]
 print(i,struct.unpack_from('<II',var,0x2ac))
