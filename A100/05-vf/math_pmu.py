"""Bit-level integer replay for the observed voltage range on 550.90.07 GA100."""
from functools import lru_cache
Q=4096
def signeddiv(x,y):return (1 if x>=0 else -1)*(abs(x)//y)
def mul(x,y):return (1 if x*y>=0 else -1)*((abs(x*y)+2048)//4096)
def logq(x):
    assert x>0
    n=0
    while x<=0xfff:x*=2;n-=1
    while x>0x2000:x>>=1;n+=1
    if x>0x183f:x=mul(x,0x930);u=0x8de
    elif x>0x1260:x=mul(x,0xc20);u=0x46f
    else:u=0
    z=signeddiv((x-Q)*Q,x+Q)
    z2=mul(z,z)
    return n*0xb17+u+signeddiv(mul(z*2,Q+mul(-0x444,z2))*Q,Q+mul(-0x99a,z2))
def expq(x):
    a=abs(x)
    assert a<=0xddce
    table=[4096,11134,30266,82270,223634,607900,1652444,4491809,12210004,33190232,90220404,245244484,666643626,1812125254]
    u=Q
    for i in range(8,0,-1):u=Q+mul(u,(a%Q)//i)
    v=mul(table[a//Q],u)
    return v if x>=0 else (Q*Q+(v-1)//2)//v
@lru_cache(None)
def g(mv,alpha=0x1548):
    x=(int(mv)*Q+499)//1000
    return mul(x,expq(mul(alpha,logq(x))))
def estimate(m,base,f,v,alpha=0x1548):
    if m<=base or not f or not v:return 0
    den=1000*g(v,alpha)
    return ((((m-base)<<24)+f//2)//f+den//2)//den
def predict(base,k,f,v,alpha=0x1548):
    return base+((1000*k*f*g(v,alpha))>>24)
if __name__=='__main__':
    from quick import *
    for p in ['gpu0','gpu1']:
        t,h,b,c,f,q=fetch(p)
        for name,obj in [('0',c),('15',q)]:
            model_f,b0,v0,m,fs,k,b1,v1,y,k0=[obj[:,j//4].astype('int64') for j in (0x110,0x11c,0x120,0x124,0x134,0x140,0x144,0x148,0x14c,0x168)]
            F=np.array([estimate(*x) for x in zip(m,b0,model_f,v0)])
            P=np.array([predict(*x) for x in zip(b1,k,fs,v1)])
            print(p,name,len(t),np.sum(F==k0),np.sum(P==y),np.unique(F-k0)[:10],np.unique(P-y)[:10])
            eq=np.ceil((y-b1)*2**24/(1000*k*fs)).astype(int)
            print([(int(v),g(v),int(np.median(eq[v1==v]))) for v in np.unique(v1)])
