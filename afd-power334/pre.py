"""Two fixed microbatches. Single-device, split-serial and split-overlapped BF16 prefill."""
from watch import *
import lt

class Forward:
 def __init__(self,c,A,F,h,ids,pick):
  self.c,self.A,self.F,self.h,self.ids,self.pick=c,A,F,h,ids,pick
  B,L=ids.shape
  b=B//2;m=b*L
  self.m=m
  assert pick['m']==m and lt.config((m,c.h,c.q),pick['index'])==pick['signature']
  self.p=meta(b,L,0,True)
  self.kv=t.empty(c.n,2,B,L,c.k,dtype=D,device=0)
  self.a,self.f,self.d,self.z=[t.cuda.Stream(device=i) for i in (0,1,0,1)]
  def buf(dev):return t.empty(2,m,c.h,device=dev,dtype=D)
  self.y,self.res,self.recv,self.remote,self.ret=buf(0),buf(0),buf(0),buf(1),buf(1)
  self.zero=t.zeros(m,c.q,device=0,dtype=D)
  self.cache=None
  self.events=[]
  self.mode='local'
  sync()

 def replay(self):
  c,A,F,h,ids,p=self.c,self.A,self.F,self.h,self.ids,self.p
  a,f,d,z=self.a,self.f,self.d,self.z
  y,res,recv,remote,ret=self.y,self.res,self.recv,self.remote,self.ret
  mode=self.mode
  local=mode=='local'
  self.events=[]
  self.errors=[]
  def event(s):
   e=t.cuda.Event(enable_timing=True);e.record(s);return e
  def begin(i,j,k,s):
   e=event(s);self.events.append([i,j,k,s.device.index,e,None])
   return self.events[-1]
  def end(ev,s):ev[-1]=event(s)
  root=t.cuda.current_stream(device=0)
  a.wait_stream(root)
  with t.cuda.stream(a):
   start=event(a)
   self.starts=[start]
   if not local:
    f.wait_event(start)
    anchor=event(f)
    self.starts.append(anchor)
    a.wait_event(anchor)
    self.align=event(a)
    d.wait_stream(a);z.wait_stream(a)
   x=h['emb'][ids.flatten()].view(2,self.m,c.h)
   ready=[None,None]
   for i in range(c.n):
    w=A[i]
    for j in range(2):
     if i:
      if not local:a.wait_event(ready[j])
      t.add(res[j],recv[j],out=x[j])
     kv=self.kv[i,:,j*p.B:(j+1)*p.B]
     ev=begin(i,j,'qkv',a)
     q=project_qkv(x[j],w,h,kv,p,c)
     end(ev,a)
     ev=begin(i,j,'attn',a)
     K,V=kv
     u=flash_attn_varlen_func(q.view(-1,c.num_attention_heads,128),K.view(-1,c.num_key_value_heads,128),
       V.view(-1,c.num_key_value_heads,128),p.q,p.cuq,p.L,p.cuk,causal=True,fa_version=2).reshape(self.m,c.q)
     end(ev,a)
     ev=begin(i,j,'O',a)
     if mode=='lt':
      v=lt.run(self.pick['index'],u,w['o'])
      if self.verify:self.errors.append((v!=(u@w['o'].T)).sum())
     elif mode in ('normal','zero','skip'):
      if mode!='skip':
       unused=(self.zero if mode=='zero' else u)@w['o'].T
       del unused
      v=self.cache[i,j]
     else:
      v=u@w['o'].T
      if mode=='store':self.cache[i,j].copy_(v)
     end(ev,a)
     ev=begin(i,j,'post',a)
     t.add(x[j],v,out=res[j]);y[j].copy_(rms(res[j],w['post'],c))
     end(ev,a)
     if local:
      ev=begin(i,j,'FFN',a)
      recv[j].copy_(ffn(y[j],F[i],c))
      end(ev,a)
     else:
      d.wait_stream(a)
      ev=begin(i,j,'send',d);peer(y[j],remote[j],d);end(ev,d)
      f.wait_stream(d)
      with t.cuda.stream(f):
       ev=begin(i,j,'FFN',f)
       ret[j].copy_(ffn(remote[j],F[i],c))
       end(ev,f)
       z.wait_stream(f)
       ev=begin(i,j,'return',z);peer(ret[j],recv[j],z);end(ev,z)
       ready[j]=z.record_event()
      if mode=='serial':a.wait_event(ready[j])
   if not local:a.wait_stream(z)
   last=(res+recv).view(ids.shape[0],ids.shape[1],c.h)[:,-1].contiguous()
   self.logits=classify(last,h,c)
   self.tok=self.logits.argmax(1)
  root.wait_stream(a)

 def times(self):
  local=self.mode=='local'
  delta=0 if local else self.starts[0].elapsed_time(self.align)
  data=[]
  for i,j,k,dev,start,end in self.events:
   offset=delta/2 if dev==1 else 0.
   data.append([i,j,k,dev,self.starts[dev].elapsed_time(start)+offset,start.elapsed_time(end)])
  return data,delta

@t.inference_mode()
def main(kind):
 check(True);init()
 B=16;L=2048 if kind=='dense' else 4096
 c,A,F,h=load(kind)
 print('model loaded',kind)
 meter=Measure('pre-'+kind)
 pick=json.loads(Path(f'data/tune-{kind}/pick.json').read_text())
 job=Forward(c,A,F,h,tokens(kind,B,L),pick)
 ref=None
 def run(mode,r):
  nonlocal ref
  job.mode=mode;job.verify=mode=='lt' and r<0
  row=meter.run(mode,job,r)
  logits=job.logits.float()
  assert t.isfinite(logits).all()
  if ref is None:ref=logits.clone()
  row['events'],row['uncertainty_ms']=job.times()
  row.update(B=B,L=L,n=c.n,logit_diff=int((ref!=logits).sum()),max_diff=float((ref-logits).abs().max()),
   ids=job.tok.tolist(),equal_tokens=int((ref.argmax(1)==job.tok).sum()),o_diff=t.stack(job.errors).tolist() if job.errors else [])
  meter.save(row)
  print('numeric',row['logit_diff'],row['equal_tokens'],sum(row['o_diff']),flush=True)
 try:
  for i in [-1,0,1]:run('local',i)
  job.F=clone(F,1)
  del F
  clear()
  run('pipe',-1);run('lt',-1);run('serial',-1)
  for i,order in enumerate([['serial','pipe','lt'],['lt','pipe','serial'],['pipe','serial','lt'],['lt','serial','pipe']]):
   for mode in order:run(mode,i)
  job.cache=t.empty(c.n,2,job.m,c.h,device=0,dtype=D)
  run('store',-1)
  for i,order in enumerate([['normal','zero','skip'],['skip','zero','normal'],['zero','normal','skip'],['skip','normal','zero']]):
   for mode in order:run(mode,i)
 finally:meter.close()
if __name__=='__main__':main(sys.argv[1])
