from investigate import *
def join(path,t,h,g,c,f,q,ix,sel):
 d=list(csv.DictReader(open(path/'power.csv')))
 cfg=json.load(open(path/'result.json'));o=Path('analysis'+path.name[-1])
 meta=json.load(open(o/'summary.json'));start=cfg['start_mono']-round(meta['host_start_ms']*1e6)
 pt=(np.array([int(r['mono_ns']) for r in d])-start)*1e-6;pw=np.array([round(float(r['watts'])*1000) for r in d])
 use=ix&sel
 tt=t.mean(1)[use]
 m=g[use,2];e=g[use,4]
 near=np.array([np.argmin(np.where(pw==x,np.abs(pt-y),1e12)) for x,y in zip(m,tt)])
 print(path, len(pw),sum((pt>=0)&(pt<meta['gpu_span_ms'])),len(m),sum(pw[near]==m), 'lag',np.percentile(tt-pt[near],[0,1,5,50,95,99,100]),'gap',np.unique(np.diff(near),return_counts=True))
 errors=np.cumsum(np.r_[0,pw-400000])
 for lag in range(40,46):
  est=errors[near+1]-errors[near+1-lag]
  print(lag,sum(est==e),np.percentile(abs(est-e),[0,50,95,100]))
 for lag in range(-1,2):
  est=errors[near+1+lag]-errors[near+1+lag-43]
  print('shift',lag,sum(est==e),np.percentile(abs(est-e),[0,50,95,100]))
 wrong=np.where((errors[near+1]-errors[near+1-43])!=e)[0]
 print('mismatches',wrong[:15],wrong[-15:])
 prev=c[use,61][:-1]//1000;chosen=c[use,77][1:];new=c[use,61][1:]//1000
 smooth=np.where(chosen>prev,(prev+chosen+1)//2,chosen)
 adj=np.diff(near)==1
 print('smooth',sum(smooth==new),'successive',sum(adj),sum((smooth==new)&adj))
 print('steps up/equal/down',[(sum(a&adj),sum(a&adj&(smooth==new))) for a in (chosen>prev,chosen==prev,chosen<prev)])
 return near,pt,pw
if __name__=='__main__':
 for i in [0,1]:
  path,o,t,h,g,c,f,q,ix,sel,mt=context(i)
  join(path,t,h,g,c,f,q,ix,sel)
