"""Offline post-hoc checks, not used to select primary predictions."""
from replay import *
from infer import inferred,tf
def diag(i,run):
    root=here/('live' if run=='main' else 'hold')
    d=dict(np.load(here/f'gpu{i}'/('data.npz' if run=='main' else 'holdout.npz')))
    rows=list(csv.DictReader(open(out/f'{run}{i}_states.csv')))
    gpc=np.loadtxt(root/f'analysis{i}/nsys_metrics.csv',delimiter=',',skiprows=1,usecols=[0,1])
    l=list(csv.DictReader(open(root/f'analysis{i}/layers.csv')))
    ref=[70650,39600][i];models=[];traj=[];prior=1410;prev_fc=1410;old_t=0
    iv={tf(q) for q in range(20*256,80*256,8)}
    for r in rows:
        k=int(r['frame']);j=int(r['vf_id']);now=float(r['sample_ms'])
        val=lambda key:int(r[key])
        f0=val('candidate_MHz');real=val('real_candidate_MHz');t0=int(float(r['temp_C'])*256)
        prev=prior;prior=(prev+f0+1)//2 if f0>prev else f0
        I=np.searchsorted(gpc[:,0],now+10)
        observed=min(gpc[max(0,I-1):min(I+1,len(gpc))],key=lambda x:abs(x[0]-now-10))[1] if now+10<=gpc[-1,0] else None
        lidx=next((int(x['layer']) for x in l if float(x['start_ms'])<=now<float(x['end_ms'])),-1)
        table=tuple(map(int,d['v'][j]));next_table=tuple(map(int,d['v'][j+1]))
        T1=int(d['T'][k,0]);tempnext=float(T1)/256
        measured=val('M_mW')-val('FB_mW');mv=val('measured_mV');fr=val('measured_MHz')
        upper=val('core_budget_mW');f_alt=search(next_table,t0,ref,val('K'),upper,0,1410)[0]
        f_t=search(table,T1,ref,estimate(measured,calc(mv,T1,ref),fr,mv),upper,0,1410)[0]
        f_t_realK=search(table,T1,ref,val('real_K'),upper,0,1410)[0]
        u=inferred(mv,val('real_base_mW'),ref)
        v=inferred(val('real_candidate_mV'),val('real_candidate_base_mW'),ref)
        assert set(u)&iv and set(v)&iv
        f1,v1,b,p,steps=search(table,t0,ref,val('K'),upper,0,prev_fc)
        assert f1==f0
        for f,vv,base,pred in steps:
            models.append(dict(gpu=i,state=val('state'),trial_MHz=f,trial_mV=vv,base_mW=base,predicted_mW=pred,ok=int(pred<=upper),chosen=int(f==f0)))
        traj.append(dict(gpu=i,state=val('state'),frame=k,layer=lidx,sample_ms=now,estimated_recursive=prior,real_limit=val('real_limit_MHz'),GPC_plus10=observed,
            gap_before=val('nvml_index')-int(rows[val('state')-1]['nvml_index']) if val('state') else 0,
            base_factor_overlap=int(bool(set(u)&set(v))),vf_changed_next=int(table!=next_table),temp_after=tempnext,
            f_nextVF=f_alt,f_nextT=f_t,f_realK_nextT=f_t_realK,margin_mW=upper-p,
            margin_next_mW=val('next_mW')-upper if r['next_mW'] else None))
        prev_fc=f0
    save(f'{run}{i}_path',models);save(f'{run}{i}_chain',traj)
    err=np.array([abs(r['estimated_recursive']-r['real_limit'])for r in traj])
    ge=[abs(r['estimated_recursive']-r['GPC_plus10']) for r in traj if r['GPC_plus10'] is not None]
    print(run,i,len(err),sum(err==0),err.mean(),max(err),'GPC',np.mean(ge),'factor same',sum(r['base_factor_overlap'] for r in traj))
    for a,r in zip(rows,traj):
        if a['candidate_MHz']!=a['real_candidate_MHz']:print('miss',a['state'],r)
    return dict(run=run,gpu=i,n=len(rows),recursive_match=int(sum(err==0)),mae_MHz=err.mean(),max_MHz=max(err),gpc_n=len(ge),gpc_mae=np.mean(ge),same_factor=sum(r['base_factor_overlap']for r in traj))
if __name__=='__main__':save('recursive',[diag(i,s) for s in ('main','holdout') for i in (0,1)])
