from find import *
import sys
vals=set(int(v) for v in sys.argv[1:]);a,o,z=sec[2];buf=b[o:o+z];hi=set((v+2048)&0xfffff000 for v in vals)
for i in range(0,z-64,4):
 if buf[i]&127!=55:continue
 inst=int.from_bytes(buf[i:i+4],'little');base=(inst&0xfffff000);reg=(inst>>7)&31
 if base not in hi:continue
 for j in range(i+4,i+64,4):
  if buf[j]&127 not in (19,27):continue
  ins=int.from_bytes(buf[j:j+4],'little');
  if (ins>>15)&31!=reg:continue
  addr=base+((ins>>20)^2048)-2048
  if addr in vals:print(addr,hex(a+i),hex(a+j))
for x in vals:
 print('data',x, [hex(va(m.start())) for m in re.finditer(re.escape(s.pack('<I',x)),b) if va(m.start())<0x4b14000][:22])
