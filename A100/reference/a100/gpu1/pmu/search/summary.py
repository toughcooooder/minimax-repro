from replay import *
def dataset(run,i):
    tag=run+str(i)
    read=lambda name:list(csv.DictReader((out/(tag+'_'+name+'.csv')).open()))
    rr=read('states');cc=read('chain')
    path=[[] for _ in rr]
    for p in read('path'):
        path[int(p['state'])].append([int(p[k]) for k in ('trial_MHz','trial_mV','base_mW','predicted_mW')])
    data=[]
    for j,(r,c) in enumerate(zip(rr,cc)):
        row=dict(**r,**{k:v for k,v in c.items() if k not in r})
        keys='state frame layer sample_ms temp_C M_mW FB_mW B_mW core_budget_mW measured_MHz measured_mV base_mW real_base_mW K real_K candidate_MHz real_candidate_MHz candidate_mV real_candidate_mV pred_mW real_pred_mW estimated_recursive real_limit_MHz GPC_plus10 vf_age_ms temp_age_ms gap_before'.split()
        small={k:float(row[k]) if row[k] else None for k in keys}
        data.append({**small,'path':path[j]})
    return data
if __name__=='__main__':
 allrows=[];bad=[]
 for run in ('main','holdout'):
    for i in [0,1]:
        for r in dataset(run,i):
            s={'run':run,'gpu':i,**r};allrows.append(s)
            if r['candidate_MHz']!=r['real_candidate_MHz']:bad.append(s)
 save('all',allrows);save('misses',bad)
 print(len(allrows),len(bad))
 print('mean recursive error',np.mean([abs(x['estimated_recursive']-x['real_limit_MHz']) for x in allrows]))
 print('max margin of floor',min(r['candidate_mV'] for r in allrows))
 print('gpc',np.mean([abs(x['estimated_recursive']-x['GPC_plus10']) for x in allrows if x['GPC_plus10'] is not None]))
 print('joint',sum(x['candidate_MHz']==x['real_candidate_MHz'] and x['candidate_mV']==x['real_candidate_mV'] for x in allrows))
 print(allrows[-64])
