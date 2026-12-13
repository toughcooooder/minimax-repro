from fit import *
import schedule
b=json.loads(Path('prelaunch_coeff.json').read_text());d='prospective';n=data(d,'nvml');p=data(d,'samples');v=data(d,'vf');out=[]
assert np.all(n[:,12]==300000) and np.all(np.isin(n[:,6],[0,4]))
for j,parts,a,end,c,k,T in data(d,'phase'):
 if parts<0: continue
 y=schedule.predict(schedule.names[int(k)],parts/16,T,b);l=end-2e9;h=end-5e7;N=win(n,l,h);Y=N[:,3].mean();W=win(p,l,h)[:,3].mean()*.001;V=win(v,l,h);V=V[(V[:,2]==V[:,3])&((V[:,1]-V[:,0])<40e6)]
 out.append([int(j),int(k),parts/16,T,y,Y,abs(y-Y),W,V[:,4].mean(),N[:,7].mean(),c*1.e9/(end-a)])
save('prospective_results','phase layout fraction prior_C predicted_MHz observed_MHz abs_error power_W voltage_mV plateau_C GEMM_s',out)
r=np.array(out);e=r[:,6];print('new 16 phases, T max',max(n[:,7]),'MAE',e.mean(),'worst',e.max(),'median',np.median(e),'within 15',sum(e<=15),'T pre',r[:,3].min(),r[:,3].max());print('by layout',[e[r[:,1]==j].mean() for j in range(4)])
