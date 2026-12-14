import numpy as np,sys
def fetch(folder):
 b=np.memmap(folder+'/frames.bin','<u4',mode='r')
 stride=(0x20d28+16)//4
 b=b[:len(b)//stride*stride].reshape(-1,stride)
 times=b[:,:4].copy().view('<i8')
 def slot(i):return b[:,(16+104+i*0xfc4)//4:][:,:0xfc4//4].view('<i4')
 return times,b[:,4:30],slot(2),slot(0),slot(1),slot(15)
if __name__=='__main__':
 t,h,g,c,f,q=fetch(sys.argv[1])
 ix=np.r_[True,g[1:,4]!=g[:-1,4]]
 print(len(g),sum(ix),'ms',np.percentile(np.diff(t[:,0])*1e-6,[0,10,50,90,100]))
 for j,a in enumerate([g,c,f,q]):
  print(j,[(hex(i*4),int(min(x)),int(max(x))) for i,x in enumerate(a.T) if max(x)!=min(x)][:45])
 k=np.where(ix&(g[:,2]>380000))[0]
 print('sample',k[:4])
 for i in k[:4]:
  print('g',g[i,:8],'c',c[i,:8],'f',f[i,:8],'k',c[i,0x110//4:0x170//4],'sm',h[i,:6])
