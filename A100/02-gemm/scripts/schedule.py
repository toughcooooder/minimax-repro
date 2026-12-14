"""Pre-launch predictor for the measured 8192^3 GEMM family, using the last reported temperature only."""
from pathlib import Path
import argparse,csv,json,math
root=Path(__file__).resolve().parent
names=['contiguous','columns','rows','diagonal']
def predict(layout,fraction,pre_C,coeff):
    if layout not in names or not (0.25<=fraction<=0.75) or not 30<=pre_C<=76:raise ValueError('outside model scope')
    b=coeff;index=names.index(layout);return b[index]+b[index+4]*(fraction-.5)+b[8]*(pre_C-55)
def train():
    import numpy as np
    def load(d):
        rows=np.loadtxt(root/(d+'_results.csv'),delimiter=',',skiprows=1);n=np.loadtxt(root/('layouts' if d=='layout' else d)/'nvml.csv',delimiter=',',skiprows=1);q=np.loadtxt(root/('layouts' if d=='layout' else d)/'phase.csv',delimiter=',',skiprows=1)
        for r in rows:
            a=q[int(r[0])-1,2];ix=np.flatnonzero(n[:,0]+500*n[:,1]<a)[-1];r[4]=n[ix,7]
        return rows
    def X(a):
        indicator=np.eye(4)[a[:,2].astype(int)];return np.c_[indicator,indicator*(a[:,3:4]*.01-.5),a[:,4]-55]
    a=load('layout');b=load('novel');p=load('perm');c=np.linalg.lstsq(X(a),a[:,6],rcond=None)[0].tolist();(root/'prelaunch_coeff.json').write_text(json.dumps(c,indent=2))
    print('prelaunch fit',c);out=[]
    for d,r in [('novel',b),('perm',p)]:
        y=np.array([predict(names[int(i)],x/100,t,c) for i,x,t in r[:,[2,3,4]]]);err=abs(y-r[:,6]);print(d,'prelaunch MAE',err.mean(),'max',err.max(),'frac <= 15',np.mean(err<=15),'T range',r[:,4].min(),r[:,4].max());out.extend([[d,int(row[0]),names[int(row[2])],row[3],row[4],row[6],pred,e] for row,pred,e in zip(r,y,err)])
    with (root/'prelaunch_validation.csv').open('w',newline='') as f:
        w=csv.writer(f);w.writerow('dataset phase layout pct prior_C actual_MHz prediction_MHz abs_error'.split());w.writerows(out)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--fit',action='store_true');p.add_argument('--layout',choices=names);p.add_argument('--fraction',type=float);p.add_argument('--temp',type=float);a=p.parse_args()
    if a.fit:train()
    elif None not in [a.layout,a.fraction,a.temp]:print('Steady SM estimate %.1f MHz'%predict(a.layout,a.fraction,a.temp,json.loads((root/'prelaunch_coeff.json').read_text())))
    else:p.print_help()
