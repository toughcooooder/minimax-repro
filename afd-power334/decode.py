from watch import *
from rolling import State
@t.inference_mode()
def main(kind):
 check(True);init()
 B=L=128;steps=24
 c,A,F,h=load(kind)
 ids=tokens(kind,B,L)
 print('loaded',kind)
 kv=t.zeros(c.n,2,B,160,c.k,device=0,dtype=D)
 z,last=prefill(ids,A,F,h,c)
 kv[:,:,:,:L].copy_(z);first=classify(last,h,c).argmax(1).cpu()
 del z,last
 F1=clone(F,1);clear()
 meter=Measure('decode-'+kind)
 ref=None
 try:
  for r,order in enumerate([['local','serial','pipe','agg'],['agg','pipe','serial','local'],['pipe','local','agg','serial'],['serial','agg','local','pipe']]):
   for name in order:
    m,ser={'local':(1,False),'serial':(2,True),'pipe':(2,False),'agg':(4,False)}[name]
    st=State(ids,B//m,160,steps)
    if m==1:
     fn,_,_=local(ids,A,F,h,kv,c,rolling=st)
     stream=t.cuda.Stream(device=0)
    else:fn,stream,_,_=split(ids,A,F1,h,kv,c,m,m//2,False,ser,st)
    g=capture(fn,stream)
    st.reset();sync()
    row=meter.run(name,g,r,steps)
    assert st.idx.item()==steps
    out=st.history.cpu().clone()
    if ref is None:ref=out.clone()
    row.update(B=B,L=L,steps=steps,match=int((out==ref).sum()),first_match=int((out[0]==first).sum()),ids=out.tolist())
    meter.save(row)
    del g,fn,stream,st
    clear()
 finally:meter.close()
if __name__=='__main__':main(sys.argv[1])
