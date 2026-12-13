from find import *
import sys,capstone as cs
md=cs.Cs(cs.CS_ARCH_RISCV,cs.CS_MODE_RISCV64|cs.CS_MODE_RISCVC);md.skipdata=True
if len(sys.argv)>1:
 a,end=[int(s,16) for s in sys.argv[1:]]
 for pc,z,op,arg in md.disasm_lite(b[off(a):off(end)],a):
  if op in ['jal','j','beq','bne','beqz','bnez','bge','blt','bgeu','bltu','c.j','c.beqz','c.bnez']:arg=arg.rsplit(' ',1)[0]+' '+hex(pc+int(arg.split()[-1],0)) if ' ' in arg else hex(pc+int(arg,0))
  print('%x'%pc,op,arg)
else:
 a,o,z=sec[2]; buf=b[o:o+z];
 for i in range(0,z-32,2):
  if buf[i]&127 not in (23,55):continue
  inst=int.from_bytes(buf[i:i+4],'little'); base=(inst&0xfffff000)+(a+i if inst&127==23 else 0); reg=(inst>>7)&31
  base &= 0xffffffff
  if not 0x4000000<=base<=0x5760000:continue
  for j in range(i+4,i+32,2):
   if buf[j]&127 not in (3,19,103,27):continue
   ins=int.from_bytes(buf[j:j+4],'little');
   if (ins>>15)&31!=reg:continue
   addr=base+((ins>>20)^2048)-2048
   print('%x %x %x'%(addr,a+i,a+j))
