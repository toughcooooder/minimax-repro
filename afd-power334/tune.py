from watch import *
import lt
from safetensors import safe_open
@t.inference_mode()
def main(kind):
 check(True)
 t.manual_seed(334)
 folder=MODEL_ROOT/kind
 index=json.loads((folder/'model.safetensors.index.json').read_text())['weight_map']
 weights=[]
 for i in [0,1,17,33]:
  key=f'model.layers.{i}.self_attn.o_proj.weight'
  with safe_open(folder/index[key],framework='pt',device='cpu') as f:weights.append(f.get_tensor(key).to(0))
 n,k=weights[0].shape
 m=16384 if kind=='dense' else 32768
 x=[t.randn(m,k,dtype=D,device=0) for w in weights]
 z=t.zeros_like(x[0])
 count=lt.plan(m,n,k)[1]
 def mm(j,i):
  if j=='A':return x[i]@weights[i].T
  if j=='Z':return z@weights[i].T
  return lt.run(j,x[i],weights[i])
 graphs={}
 ref=mm('A',0)
 for j in ['A','Z',*range(min(count,5))]:
  if j!='Z' and not t.equal(mm(j,0),ref):continue
  mm(j,0)
  graph=t.cuda.CUDAGraph()
  with t.cuda.graph(graph):
   for i in range(4):mm(j,i)
  graphs[j]=graph
 meter=Measure('tune-'+kind)
 runs=[]
 for r,keys in enumerate([list(graphs),list(graphs)[::-1]]):
  for j in keys:
   g=graphs[j];g.replay();sync()
   a=time.perf_counter()
   for _ in range(4):g.replay()
   sync()
   reps=max(1,round(4/(time.perf_counter()-a)))
   for _ in range(max(1,reps//4)):g.replay()
   sync()
   row=meter.run(str(j),g,r,reps)
   row.update(mJ=1000*row['J'][0]/(4*reps),calls=reps*4)
   runs.append(row);meter.save(row)
 meter.close()
 energy={str(j):statistics.mean(r['mJ'] for r in runs if r['name']==str(j)) for j in graphs}
 best=min((j for j in graphs if isinstance(j,int)),key=lambda j:energy[str(j)])
 (meter.dir/'pick.json').write_text(json.dumps(dict(m=m,n=n,k=k,index=best,signature=lt.config((m,n,k),best),mJ=energy)))
 print(kind,best,energy)
if __name__=='__main__':main(sys.argv[1])
