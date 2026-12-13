from find import *
import zlib,hashlib
for a in [0x417a778,0x417a7a0]:
 for x in u(a,5)[2::2]:
  size,v,k=u(x,3);o=off(v);c=b[o:o+(size>>32)];d=zlib.decompress(c,-15);assert len(d)==size&0xffffffff
  print(hex(a),hex(v),hex(o+64),len(c),len(d),hashlib.sha256(d).hexdigest());open('work/%x.%s'%(a,'img' if len(d)>2000 else 'desc'),'wb').write(d)
