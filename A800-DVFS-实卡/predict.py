"""Pinned empirical models. Conditions: 300 W; 8192 BF16; the supplied fixed data pattern; same card.
No target-frequency, voltage or power observations used in the input features."""
from fit import *
import sys
tr=data('.','train');fields=lambda q,t:np.stack([np.ones_like(q),q/100,t-55],axis=-1)
def voltage(f,T):return 762.814903+.533623011*(f-1250)+.000569132616*(f-1250)**2+.212641743*(T-55)
A=fields(tr[:,1],tr[:,2]);linear=np.linalg.lstsq(A,tr[:,4],rcond=None)[0];base=np.linalg.lstsq(A[:,:2],tr[:,4],rcond=None)[0]
g=np.arange(1110,1411,15)
def mechanistic(q,T,idle=0):
 K=np.linalg.lstsq(A,(tr[:,3]-idle)*1.e6/(tr[:,4]*tr[:,5]**2),rcond=None)[0];k=fields(q,T)@K;power=idle+k*g*voltage(g,T)**2/1e6;return max(g[power<=300],default=np.nan)
def evaluate(d):
 X=np.array(list(phase_stats(d)));B=fields(X[:,1],X[:,2]);f=X[:,4];t=X[:,2];q=X[:,1];simple=B@linear;table=[mechanistic(a,b) for a,b in zip(q,t)];v=voltage(simple,t);rows=np.c_[X[:,0:6],simple,table,B[:,:2]@base,v];save(d+'_forecast','phase B_pct temp_C sample_W SM_mean_MHz mV linear_MHz grid_MHz noTemp_MHz predicted_mV',rows);print('n',len(X),'mae linear/grid/notemp/v',*[round(np.mean(abs(y-f)),2) for y in (simple,table,B[:,:2]@base)],np.mean(abs(v-X[:,5])),'worst',max(abs(simple-f)),'grid +/-15',sum(abs(f-table)<=15),'T range',t.min(),t.max());print('mean power',X[:,3].mean(),'range',X[:,3].min(),X[:,3].max());print('median T',np.median(t))
if __name__=='__main__':
 for d in sys.argv[1:]:evaluate(d)
