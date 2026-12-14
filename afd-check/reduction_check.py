"""Exercise the previous kernel on one TP1 Qwen layer with AFD's actual RoPE and page offsets."""
import sys, csv, json
from pathlib import Path
from model import load,tokens,meta,rms,ops,t,D
sys.path.insert(0,str(Path('reduction').resolve()))
from matched import Matched,pack
from ops import epilogue

def diff(y,ref):
    assert y.shape==ref.shape
    return int((y!=ref).sum())
def check(kind):
    c,A,F,head=load(kind,1)
    a=A[0]
    x=rms(head['emb'][tokens(kind,128,128)[:,-1]],a['inp'],c)
    tc=Matched(c.h)
    w=pack(a['qkv'])
    # The old CUDA signature dereferences float*, while AFD stores BF16 sine/cosine.
    trig=head['rope'].float().contiguous()
    for b in (32,64,128):
        p=meta(b,128,0)
        loc=t.arange(b,device='cuda')*160+p.positions
        kv=t.zeros(2,b*160,c.num_key_value_heads,128,device='cuda',dtype=D)
        kc,vc=kv
        extra=(a['qn'],a['kn'],trig,p.positions,loc,kc,vc,c.num_attention_heads,c.num_key_value_heads,c.rms_norm_eps)
        raw=x[:b] @ a['qkv'].T
        q,k,v=raw.split((c.q,c.k,c.k),-1)
        qr=rms(q.reshape(-1,128),a['qn'],c).view(b,-1)
        kr=rms(k.reshape(-1,128),a['kn'],c).view(b,-1)
        # Isolate the numerical conventions of vLLM's RMSNorm and RoPE.
        xq=q.reshape(-1,128).float()
        normed=xq*t.rsqrt(xq.square().mean(-1,keepdim=True)+c.rms_norm_eps)
        intermediate=diff(normed.to(D)*a['qn'],qr.reshape(-1,128))
        single=diff((normed*a['qn'].float()).to(D),qr.reshape(-1,128))
        qa,qb=qr.reshape(-1,128).clone().chunk(2,dim=-1)
        cs,sn=head['rope'][127].chunk(2)
        def rot(a,b,u,v):
            return t.cat([a*u-b*v,b*u+a*v],dim=1).to(D).reshape_as(qr)
        bf=rot(qa,qb,cs,sn)
        fp=rot(qa.float(),qb.float(),cs.float(),sn.float())
        ops.rotary_embedding(p.positions,qr,kr,128,head['rope'],True)
        print(kind,b,'RMS cast early vs late',intermediate,single,'rope bf vs fp',diff(bf,qr),diff(fp,qr),flush=True)
        for arm in ('post','fused'):
            row=dict(kind=kind,batch=b,path=arm,full_width=raw.shape[-1],o_in=c.q,hidden=c.h)
            if arm=='fused' and ('qkv',b) not in tc.plans:
                yield dict(**row,status='no_schedule')
                continue
            kv.zero_()
            if arm=='post':
                y=epilogue(raw,*extra)
            else:
                y=tc.input(x[:b],w,*extra)
            errors=[diff(y,qr),diff(kc[loc].view(b,-1),kr),diff(vc[loc].view(b,-1),v)]
            if arm=='fused':
                scratch,counters=tc.staging[(b,c.num_attention_heads,c.num_key_value_heads)]
                raw_errors=diff(scratch.view_as(raw),raw)
                assert not counters.any()
            else:raw_errors=0
            left=t.cat((y,kc[loc].view(b,-1),vc[loc].view(b,-1)),1).float()
            right=t.cat((qr,kr,v),1).float()
            row.update(relative_l2=float((left-right).norm()/right.norm()),max_abs=float((left-right).abs().max()))
            yield dict(**row,status='exact' if not sum(errors) else 'diff',raw_errors=raw_errors,q_errors=errors[0],k_errors=errors[1],v_errors=errors[2],elements=raw.numel())

with t.inference_mode(),open('results/reduction_check.csv','w') as f:
    out=csv.DictWriter(f,fieldnames='kind batch path full_width o_in hidden status raw_errors q_errors k_errors v_errors elements relative_l2 max_abs'.split())
    out.writeheader()
    for kind in ['moe','dense']:
        for r in check(kind):
            out.writerow(r);print(r,flush=True)
