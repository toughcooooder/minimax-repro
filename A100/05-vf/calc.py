from math_pmu import mul,logq,expq,predict,estimate
import csv,struct,math
from pathlib import Path
from functools import lru_cache
import numpy as np
root=Path(__file__).resolve().parent
def read(i):return list(csv.DictReader(open(root.parent/f'verified/gpu{i}_states.csv')))
@lru_cache(None)
def vf(v):
 return expq(mul(logq((int(v)*4096+373)//747),3429))
@lru_cache(None)
def tf(t):
 return expq(mul(logq(4220),(int(t)-20909)*16))
def calc(v,temp,iref):
 return (int(v)*mul(iref,mul(vf(v),tf(temp)))+500)//1000
def temp_for(i,rows):
 n=list(csv.DictReader(open(root.parent/f'analysis{i}/nvml.csv')))
 ts=np.array([float(r['t_ms'])for r in n]);T=np.array([int(r['temperature_C'])for r in n])
 return np.array([T[np.argmin(abs(ts-float(r['power_ms'])))]for r in rows])
if __name__=='__main__':
 for i in [0,1]:
  rows=read(i);t=temp_for(i,rows)
  v=np.array([int(r['model_mV']) for r in rows]);b=np.array([int(r['model_base_mW']) for r in rows])
  cf=np.array([int(r['candidate_mV'])for r in rows]);bc=np.array([int(r['candidate_base_mW']) for r in rows])
  ref=np.array([m*1000*4096/(u*mul(vf(u),tf(y*256)))for m,u,y in zip(b,v,t)])
  tc=np.array([m*1000*4096/(u*vf(u))for m,u in zip(b,v)])
  print(i,'estimated reference',np.percentile(ref,[0,10,50,90,100]),'base prediction',np.percentile(abs(tc*cf*np.array([vf(u) for u in cf])/4096000-bc),[0,10,50,90,99,100]))
  print(np.round(np.c_[v,t,b,ref,tc,cf,bc][::34],2))
  print('factors',vf(800),[tf(j*256) for j in [30,35,40,45,50,55]])
