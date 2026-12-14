"""Train on layouts + sweep only. Validate against the 16 later independent-seed phases."""
from comparison import *
def design(rows):
    t=np.array([r['prior_C']-55 for r in rows])
    x=np.array([r['pct']/100-.5 for r in rows])
    indicator=np.eye(4)[[layout_names.index(r['layout']) for r in rows]]
    return np.c_[indicator,indicator*x[:,None],t],np.c_[np.ones(len(x)),x,t]
def column(rows,k):return np.array([r[k] for r in rows])
def fit(X,y):
    beta,_,rank,_=np.linalg.lstsq(X,y,rcond=None);assert rank==X.shape[1]
    return beta.tolist()
def voltage_design(f):
    x=(f-1300)/100
    return np.c_[np.ones(len(x)),x,x**2]
def train(rows):
    a=[r for r in rows if r['mode']=='layouts']
    b=[r for r in rows if r['mode']=='sweep']
    assert len(a)==36 and len(b)==15
    X,S=design(a)
    f=column(a,'SM_MHz');k=column(a,'W')*1e6/(f*column(a,'mV')**2)
    return dict(by_layout=fit(X,f),pooled=fit(S,f),no_temp=fit(X[:,:8],f),
        board_K=fit(X,k),V=fit(voltage_design(column(b,'SM_MHz')),column(b,'mV')),
        A800=json.loads((source/'prelaunch_coeff.json').read_text()))
def predict(rows,model,cap):
    X,S=design(rows)
    grid=np.arange(1110,1411,15)
    v=voltage_design(grid)@model['V']
    p=(X@model['board_K'])[:,None]*grid*v**2/1e6
    grid_out=np.array([max(grid[r<=cap],default=np.nan) for r in p])
    return dict(layout=X@model['by_layout'],pooled=S@model['pooled'],without_T=X[:,:8]@model['no_temp'],
                K_grid=grid_out,original_A800=X@model['A800'],fixed_max=np.full(len(rows),1410.))
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def freeze():
    assert not (target/'prospective').exists()
    assert ready(target/'layouts') and ready(target/'sweep')
    _,rows,_=report()
    model=train([r for r in rows if r['card']=='A100_400'])
    files=[here/'forecast.py',here/'comparison.py',source/'prelaunch_coeff.json',target/'layouts/SHA256SUMS',target/'sweep/SHA256SUMS',
           base/'a100/bin/prospective.plan',base/'a100/bin/future_run']
    record=dict(fitted=model,inputs={str(p.relative_to(base)):sha(p) for p in files})
    with (here/'frozen_model.json').open('x') as f:json.dump(record,f,indent=2)
    print('frozen sha256',sha(here/'frozen_model.json'))
def score():
    _,rows,_=report();errors=[];predicted=[]
    for label,path,cap in datasets():
        if not ready(path/'prospective') or label=='A100_300':continue
        selected=[r for r in rows if r['card']==label]
        model=train(selected)
        if label=='A100_400':
            frozen=json.loads((here/'frozen_model.json').read_text())
            assert all(sha(base/f)==h for f,h in frozen['inputs'].items())
            assert all(np.allclose(frozen['fitted'][k],v,rtol=0,atol=1e-8) for k,v in model.items())
            model=frozen['fitted']
        test=[r for r in selected if r['mode']=='prospective']
        assert len(test)==16
        forecasts=predict(test,model,cap)
        for name,y in forecasts.items():
            e=np.abs(y-column(test,'SM_MHz'))
            errors.append(dict(card=label,name=name,valid=int(np.isfinite(e).sum()),mae_MHz=np.mean(e),median_MHz=np.median(e),
                max_MHz=np.max(e),within15=int(np.sum(e<=15))))
            if name=='layout':
                if label=='A800_300':assert abs(e.mean()-4.756251194)<1e-6
                else:
                    gold=data(path,'prediction')
                    assert np.allclose(gold[:,8],y,atol=1e-6,rtol=0) and np.allclose(gold[:,4],column(test,'SM_MHz'),rtol=0,atol=1e-6)
        for i,r in enumerate(test):
            predicted.append({**r,**{'pred_'+k:float(v[i]) for k,v in forecasts.items()}})
    save('model_comparison',errors);save('predictions',predicted)
if __name__=='__main__':
    if sys.argv[1:] == ['freeze']:freeze()
    else:score()
