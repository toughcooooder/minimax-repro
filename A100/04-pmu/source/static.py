from show import *
import struct,os,collections,bisect
from functools import cache
k=open(K,'rb').read()
T=k[64:64+0xbec164]
fns=sorted((a,n,s) for s,(a,n) in symbols.items())
def fn(p):
 a,n,s=fns[bisect.bisect_right(fns,(p,10**10,'~'))-1]
 return s if a<=p<a+n else '?'
def rel(offset,size):
 for p,ident,addend in struct.iter_unpack('<QQq',k[offset:offset+size]):
  i=0x307ebe0+(ident>>32)*24
  name,ty,vis,sect,addr=struct.unpack_from('<IBBHQ',k,i)
  q=0x31b0430+name
  name=k[q:k.index(b'\0',q)].decode()
  yield p,ident&0xffffffff,sect,addr+addend,name
rdata={p:fn(dest) for p,code,sect,dest,n in rel(0x39effa0,0xd1070) if sect==1}
methods={}
for off in range(0x2fa0010,0x2fba000,32):
 cmd,size=struct.unpack_from('<II',k,off)
 a=off-0xc9fe60-16
 if cmd>>16==0x2080 and a in rdata:
  methods[cmd]=(size,rdata[a])
def scan(val):
 for m in re.finditer(re.escape(struct.pack('<I',val)),T):
  p=m.start()
  yield p,fn(p)
if __name__=='__main__':
 for a,(size,n) in methods.items():
  if 0x20802600<=a<=0x208026ff or 0x20803300<=a<=0x20804010 or (0x7b0000<=symbols.get(n,(0,0))[0]<0x82e000) or size>0x10000:
   print(hex(a),hex(size),n,hex(symbols.get(n,(0,0))[0]))
 for v in (0xfa70,0xfa00,0x1d9e0,0xe80,0x7d0,0x8b0,0x11600,0x11610):
  print(hex(v),[(hex(p),n) for p,n in scan(v) if 0x780000<=p<0x840000][:26])
