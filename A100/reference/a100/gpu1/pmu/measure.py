from investigate import *
def align(i):
 path,o,t,h,g,c,f,q,ix,sel,mt=context(i)
 m=ix&sel
 power=list(csv.DictReader(open(path/'power.csv')));pm=np.array([round(float(r['watts'])*1000)for r in power])
 start=round(t[0,0]*-1e6)+int(fetch(str(path))[0][0,0]);pt=(np.array([int(r['mono_ns']) for r in power])-start)/1e6
 idx=[np.where((pm==a)&(abs(pt-b)<45))[0] for a,b in zip(g[m,2],t.mean(1)[m])]
 j=np.array([x[np.argmin(abs(pt[x]-b))] for x,b in zip(idx,t.mean(1)[m])])
 return path,o,t,h,g,c,f,q,ix,sel,mt,m,power,pm,pt,idx,j
if __name__=='__main__':
 for i in [0,1]:
  path,o,t,h,g,c,f,q,ix,sel,mt,m,power,pm,pt,idx,j=align(i)
  print(i,'ambiguity <45ms',np.unique(list(map(len,idx)),return_counts=True))
  proxy=np.array([round(float(power[k]['proxy_clipped_W'])*1e3) if power[k]['proxy_clipped_W'] else -1 for k in j])
  print('edges',pt[[j[0],j[-1]]],'B same',sum(proxy==g[m,1]),sum(proxy>=0),'window ms',np.percentile(pt[j]-pt[j-43],[0,25,50,75,100]))
  print('B from NVML',[(l,round(float(np.mean(abs(mt[np.searchsorted(mt[:,0],np.minimum(pt[j]+l,mt[-1,0])),1]-c[m,61]/1000))),3)) for l in [0,3,5,7,10,15,19,22]])
  print('obs range',np.percentile(mt[mt[:,0]>600,1],[0,5,50,95,100]))
  print('total:',len(j),sum((pt>=0)&(pt<mt[-1,0])), 'unfiltered all',np.unique((np.round(pt[j]-pt[j-1])).astype(int),return_counts=True))
  print('K15==0',np.sum(q[m,90]==c[m,90]),'K15==filtered',np.sum(q[m,90]==q[m,80]))
  print('first cap after',pt[j[np.flatnonzero(c[m,61]<1410000)[0]]])
