import struct as s,re
b=open('work/rm.elf','rb').read()
sec=[s.unpack_from('<QQQ',b,s.unpack_from('<Q',b,40)[0]+64*i+16) for i in [19,20,22]]
def off(v): return next((o+v-a for a,o,z in sec if a<=v<a+z),0)
def va(k): return next((a+k-o for a,o,z in sec if o<=k<o+z),0)
def u(a,n=1):return s.unpack_from('<%dQ'%n,b,off(a))
def show(a,n=8):print(hex(a),*(hex(x) for x in u(a,n)))
def refs(a):return [va(m.start()) for m in re.finditer(re.escape(s.pack('<Q',a)),b)]
if __name__=='__main__':
 for m in re.finditer(b'ucode_image\x00',b):
  for v in refs(va(m.start())):
   show(v-8,5);show(u(v+8)[0],4)
