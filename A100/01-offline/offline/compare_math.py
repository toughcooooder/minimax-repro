"""Interpret only the listed arithmetic fragments as text. Never execute firmware."""
import re,random,csv
from pathlib import Path
import budget
root=Path(__file__).resolve().parent
mask=2**32-1
def s32(x):return x-2**32 if x>=2**31 else x
def instructions(side):
    program={};section=''
    for line in (root/'evidence/pairs.txt').read_text().splitlines():
        if ' | ' not in line:
            section=line.strip()
            continue
        if section not in ('sdiv','mul32','history_budget','gain_use'):continue
        s=line.split(' | ')[side].rstrip()
        pc=int(s[:8],16)
        op,*args=s[32:].split()
        width=int(args.pop(0)[1:]) if args and args[0] in ('b8','b16','b32') else 32
        program[pc]=(pc+len(bytes.fromhex(s[10:25])),op,args,(1<<width)-1)
    return program
def trace(prog,pc,r,mem,stop=None):
    def val(x):return r.get(x,0) if x.startswith('$') else int(x,0)
    def address(x):
        return sum(val(v.split('*')[0])*(int(v.split('*')[1],0) if '*' in v else 1) for v in x[2:-1].split('+'))
    stack=[];left=right=0
    for _ in range(5000):
        if pc==stop:return r['$r0']
        pc,op,a,m=prog[pc]
        dest=a[0] if a else None
        if op=='mpush':continue
        if op=='mpopret':return r['$r10']
        if op=='lcall':stack.append(pc);pc=val(a[0]);continue
        if op=='ret':pc=stack.pop();continue
        if op=='lbra':pc=val(a[0]);continue
        if op=='ld':out=mem[address(a[1])]
        elif op=='st':mem[address(a[0])]=val(a[1])&m;continue
        elif op=='cmp':left,right=val(a[0])&m,val(a[1])&m;continue
        elif op=='bra':
            if len(a)==4:left,right=val(a[0])&m,val(a[1])&m
            ok={'l':s32(left)<s32(right),'ge':s32(left)>=s32(right),'e':left==right,'ne':left!=right,'b':left<right,'be':left<=right,'ae':left>=right}
            if ok[a[-2]]:pc=val(a[-1])
            continue
        elif op=='mov':out=val(a[1])
        elif op=='clear':out=0
        elif op=='sethi':
            assert a[1]=='0x0'
            out=val(dest)&65535
        elif op=='neg':out=-val(a[1])
        elif op=='extr':
            assert a[2]=='0xb:0xb'
            out=(val(a[1])>>11)&1
        else:
            x,y=map(val,a[-2:])
            if op=='and':out=x&y
            elif op=='shl':out=x<<y
            elif op=='shr':out=x>>y
            elif op=='xor':out=x^y;left,right=out,0
            elif op=='add':out=x+y
            elif op=='sub':out=x-y
            elif op=='div':out=x//y
            elif op=='mulu':out=(x&65535)*(y&65535)
            elif op=='muls':out=((x+32768)%65536-32768)*((y+32768)%65536-32768)
            else:raise ValueError(op)
        r[dest]=(val(dest)&~m)|(out&m)
    raise RuntimeError('fragment step limit')
def verify():
    rng=random.Random(550)
    programs=[instructions(i) for i in (0,1)]
    cases=0
    for n in (0,1,2,3,8,16,32,255):
        hist=[0]*n;index=0
        h=rng.randint(1,16);lo=3072;hi=5120
        for _ in range(80):
            L=rng.randint(100000,400000);M=rng.randint(0,580000)
            old=rng.randint(210,1410);candidate=rng.randint(210,1410)
            up,down=rng.choices([0,1,1024,2048,3072,4096],k=2)
            state={0x20:M,0x28:n,0x29:h,0x2a:lo,0x2c:hi,0x34:index,0x38:4096}
            state.update({4096+4*i:v&mask for i,v in enumerate(hist)})
            B,E,raw,index=budget.step(hist,index,L,M,h,lo,hi)
            for d,pr in zip((0,8),programs):
                mem=dict(state)
                b=trace(pr,0x175fb+d,{'$r10':0,'$r11':L},mem)
                assert b==B and index==mem[0x34]
                if n:
                    assert E==s32(mem[0x30]) and raw==s32(mem[0x3c])
                    assert all(mem[4096+4*i]==v&mask for i,v in enumerate(hist))
                y=trace(pr,0x182cb+d,{'$r0':candidate,'$r1':old,'$r2':0},{0x9c:up,0x9e:down},0x18313+d)
                assert y==budget.smooth(old,candidate,up,down)
            cases+=1
    print('both listings agree with formula on',cases,'synthetic budget and gain steps each')
    with (root/'evidence/synthetic.csv').open('w') as f:
        w=csv.writer(f);w.writerow(['step','limit','measurement','error_sum','raw','clipped','next_slot'])
        h=[0]*4;idx=0
        for i,(l,m) in enumerate([(300000,340000)]*2+[(250000,250000)]*5):
            b,e,u,idx=budget.step(h,idx,l,m,2,3584,4608)
            w.writerow([i,l,m,e,u,b,idx])
if __name__=='__main__':verify()
