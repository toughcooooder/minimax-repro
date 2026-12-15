"""A2F2 decode: divide FFN GEMMs into narrower consecutive output-column tiles on GPU 1."""
import engine
from watch import *
from rolling import State
def chunked(y,f,c,stats=None):
 def linear(x,w):
  out=t.empty(x.shape[0],w.shape[0],device=x.device,dtype=D)
  for weight,part in zip(w.chunk(4,0),out.chunk(4,1)): t.mm(x,weight.T,out=part)
  return out
 gu=linear(y,f['up'])
 act=t.empty((y.size(0),c.f),device=y.device,dtype=D)
 t.ops._C.silu_and_mul(act,gu)
 return linear(act,f['down'])

@t.inference_mode()
def main(trace=False):
 check(True);init()
 B=L=128;steps=24
 c,A,F,h=load('dense')
 ids=tokens('dense',B,L)
 kv=t.zeros(c.n,2,B,160,c.k,device=0,dtype=D)
 z,last=prefill(ids,A,F,h,c)
 kv[:,:,:,:L].copy_(z)
 del z,last
 F1=clone(F,1)
 del F
 clear()
 reference=next(r['ids'] for r in map(json.loads,Path('data/decode-dense/runs.jsonl').open()) if r['name']=='pipe')
 if trace:
  orders=[['serial','pipe','partial']]
 elif 'partial' in sys.argv:
  meter=Measure('partial-dense')
  orders=[['pipe','partial'],['partial','pipe'],['partial','pipe'],['pipe','partial']]
 else:
  meter=Measure('resource-dense')
  orders=[['pipe','narrow'],['narrow','pipe'],['narrow','pipe'],['pipe','narrow']]
 for b,order in enumerate(orders):
  for name in order:
   engine.ffn=chunked if name=='narrow' else ffn
   state=State(ids,B//2,160,steps)
   fn,stream,_,_=split(ids,A,F1,h,kv,c,2,1,False,('partial' if name=='partial' else name=='serial'),state)
   graph=capture(fn,stream)
   state.reset();sync()
   if trace:
    for _ in range(4):graph.replay()
    sync()
    t.cuda.cudart().cudaProfilerStart()
    with t.cuda.nvtx.range('AFD:'+name):
     graph.replay();sync()
    t.cuda.cudart().cudaProfilerStop()
   else:
    row=meter.run(name,graph,b,steps)
    tokens_out=state.history.cpu()
    assert state.idx.item()==steps
    row.update(B=B,L=L,steps=steps,ids=tokens_out.tolist(),match=int((tokens_out==t.tensor(reference)).sum()))
    meter.save(row)
    print('matched',row['match'],flush=True)
   del graph,fn,stream,state
   clear()
 if not trace:meter.close()
if __name__=='__main__':main('trace' in sys.argv)
