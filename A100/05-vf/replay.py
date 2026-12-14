"""Replay after capture using only measurements and the last returned tables."""
from pathlib import Path
import numpy as np,csv,struct,hashlib,json
from math_pmu import estimate,predict
from calc import calc
from solve import search,trial,volts
here=Path(__file__).resolve().parent
out=here/'output';out.mkdir(exist_ok=True)
def save(name,rows):
 with (out/(name+'.csv')).open('w',newline='') as h:
  w=csv.DictWriter(h,fieldnames=rows[0]);w.writeheader();w.writerows(rows)
def sim(history,fb,f,v,T,vf,ref,start,fl=0):
    # The only per-step inputs are measurements. No returned target field is used.
    assert len(history)==43
    E=sum(int(x)-400000 for x in history)
    raw=400000-(1 if E>=0 else -1)*(abs(E)//7)
    board=min(412500,max(300000,raw))
    B=board-fb
    base=calc(v,T,ref)
    k=estimate(int(history[-1])-fb,base,f,v)
    fc,vc,bc,p,steps=search(vf,T,ref,k,B,fl,start)
    return E,board,B,base,k,fc,vc,bc,p,steps
def replay(i,folder='main'):
    source=here/f'gpu{i}'
    M=(source/'models.bin').read_bytes()
    assert struct.unpack_from('<IIIi',M,28)==(747,3429,4220,-20909)
    assert struct.unpack_from('<I',M,0x3c)[0]==5448
    var=(source/'variables.bin').read_bytes()
    ref=struct.unpack_from('<I',var,0x28c)[0]
    assert ref==struct.unpack_from('<I',var,0x2ac)[0] and ref==[70650,39600][i]
    d=dict(np.load(source/('data.npz' if folder=='main' else 'holdout.npz')))
    rows=[];curves=[];last=1410;last_out=None;last_j=-1
    for idx,(k,j) in enumerate(zip(d['ind'],d['nvml_idx'])):
        j=int(j);k=int(k);t=d['t'][k,0]
        h=int(np.searchsorted(d['a'][:,1],t,side='right'))-1
        u=int(np.searchsorted(d['u'][:,1],t,side='right'))-1
        assert h>=0 and u>=0 and j>=42 and j>last_j
        temp=int(d['T'][h,0]);curve=tuple(map(int,d['v'][u]))
        assert max(curve)>=1410
        fb=int(d['f'][k,2]);f=int(d['c'][k,68]);v=int(d['c'][k,72])
        hist=d['w'][j-42:j+1].tolist()
        E,B,coreB,b,K,fc,vc,bc,p,steps=sim(hist,fb,f,v,temp,curve,ref,last)
        # Full downward scan must agree with the bidirectional search.
        assert search(curve,temp,ref,K,coreB,0,1410)[0]==fc
        # Extra ablations, still no dependence on the returned candidate.
        fixed=search(tuple(map(int,d['v'][0])),temp,ref,K,coreB,0,1410)[0]
        no_base=search(curve,temp,0,estimate(hist[-1]-fb,0,f,v),coreB,0,1410)[0]
        other=sim(hist,fb,f,v,temp,curve,[39600,70650][i],last)[5]
        if last_out is None or j!=last_j+1:last_out=None
        smooth=None if last_out is None else (last_out+fc+1)//2 if fc>last_out else fc
        # Score only after estimating all unknown fields. Use previous observed cap only in a separate one-step comparison.
        real=list(map(int,d['c'][k]));board=list(map(int,d['g'][k]))
        assert (E,B,coreB)==(board[4],board[1],real[1])
        assert hist[-1]==board[2] and hist[-1]-fb==real[2] and board[43]==400000
        assert estimate(real[2],real[71],f,v)==real[90]
        assert predict(real[81],real[80],real[77],real[82])==real[83]
        assert search(curve,temp,ref,K,coreB,real[84],last)[0]==fc
        nxt=trial(curve,temp,ref,K,fc+15,0)[2] if fc<1410 else None
        assert p<=coreB and (nxt is None or nxt>coreB)
        rows.append(dict(gpu=i,state=idx,frame=k,nvml_index=j,sample_ms=d['pt'][j]/1e6,query_ms=t/1e6,query_end_ms=d['t'][k,1]/1e6,
           temp_C=temp/256,temp_age_ms=(t-d['a'][h,1])/1e6,vf_id=u,vf_age_ms=(t-d['u'][u,1])/1e6,
           M_mW=hist[-1],FB_mW=fb,E=E,B_mW=B,core_budget_mW=coreB,measured_MHz=f,measured_mV=v,
           base_mW=b,real_base_mW=real[71],K=K,real_K=real[90],candidate_MHz=fc,real_candidate_MHz=real[77],candidate_mV=vc,real_candidate_mV=real[82],
           candidate_base_mW=bc,real_candidate_base_mW=real[81],pred_mW=p,real_pred_mW=real[83],next_mW=nxt,
           estimated_limit_MHz=smooth,real_limit_MHz=real[61]//1000,fixed_vf_MHz=fixed,no_base_MHz=no_base,other_ref_MHz=other,
           vf_at_real_mV=volts(curve,real[77],0),floor_uV=real[84],trials=len(steps),path=' '.join(str(s[0]) for s in steps)))
        last=fc;last_j=j;last_out=real[61]//1000
    for j,row in enumerate(d['v']):
        if j and np.array_equal(d['v'][j-1],row):continue
        for k,val in enumerate(row):curves.append(dict(gpu=i,vf_id=j,sample_end_ms=d['u'][j,1]/1e6,slot=k,uV=450000+k*6250,max_MHz=val))
    save(f'{folder}{i}_states',rows);save(f'{folder}{i}_curves',curves)
    metrics=[]
    for x,y in [('base_mW','real_base_mW'),('K','real_K'),('candidate_MHz','real_candidate_MHz'),('candidate_mV','real_candidate_mV'),('pred_mW','real_pred_mW'),('estimated_limit_MHz','real_limit_MHz'),('fixed_vf_MHz','real_candidate_MHz'),('no_base_MHz','real_candidate_MHz'),('other_ref_MHz','real_candidate_MHz'),('vf_at_real_mV','real_candidate_mV')]:
        err=np.array([abs(r[x]-r[y]) for r in rows if r[x] is not None])
        metrics.append(dict(run=folder,gpu=i,metric=x,n=len(err),exact=int(np.sum(err==0)),mae=round(float(err.mean()),6),max=int(err.max())))
    for a in metrics:print(*a.values())
    return metrics
if __name__=='__main__':
 import sys
 save('checks',[r for s in (sys.argv[1:] or ['main']) for i in [0,1] for r in replay(i,s)])
