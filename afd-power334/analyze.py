from stats import *
import hashlib,sys
def align(r):
 m=r['events']
 spans=[sorted((x,x+y) for _,_,key,_,x,y in m if key in keys) for keys in [('qkv','attn','O','post'),('FFN',)]]
 assert len(m)==2*r['n']*(5 if r['name']=='local' else 7)
 # Events on each of the two compute streams are disjoint, including the local run.
 for seq in spans: assert all(x[1]<=y[0]+0.01 for x,y in zip(seq,seq[1:]))
 i=j=0;a,b=spans;overlap=0
 while i<len(a) and j<len(b):
  l=max(a[i][0],b[j][0]);h=min(a[i][1],b[j][1]);overlap+=max(0,h-l)
  if a[i][1]<b[j][1]:i+=1
  else:j+=1
 values={k:sum(x[-1] for x in m if x[2]==k) for k in ['qkv','attn','O','post','FFN','send','return']}
 a_ms=sum(y-x for x,y in a)
 values.update(attention_side=a_ms,overlap=overlap,attn_overlap_pct=100*overlap/a_ms,
   ff_share=100*values['FFN']/r['ms'],outside_compute_ms=r['ms']-(a_ms+values['FFN']-overlap),sync_bound_ms=r['uncertainty_ms'])
 return values
def byname(group,name):return sorted([r for r in group if r['name']==name],key=lambda x:x['block'])
def contrast(raw,tag,a,b):
 x,y=byname(raw,a),byname(raw,b)
 assert len(x)==len(y)==4
 out=dict(tag=tag,reference=a,variant=b)
 for k in ['ms','clock0','clock1','watts0','watts1','energy0','energy1']+(['O','attn','FFN','attention_side'] if 'FFN' in raw[0] else []):
  diff=[r[k]-s[k] for r,s in zip(x,y)]
  out[k+'_saved']=st.mean(diff)
  out[k+'_half95']=3.18245*st.stdev(diff)/2
 base=st.mean(r['ms'] for r in x);alt=st.mean(r['ms'] for r in y)
 out.update(latency_pct=100*(1-alt/base),tps_pct=100*(base/alt-1),
   latency_half95=100*out['ms_half95']/base,win=sum(i['ms']>j['ms'] for i,j in zip(x,y)))
 return out
def analyze(test=False):
 allrows=[];summary=[];contr=[];checks=[]
 for d in sorted(Path('data').iterdir()):
  if not d.is_dir() or not (d/'runs.jsonl').exists() or d.name.startswith('tune'):continue
  runs=read(d/'runs.jsonl');rows=stats(d)
  ispre=d.name.startswith('pre-')
  if ispre:
   if not test:assert len(runs)==31
   assert all(x['logit_diff']==0 and not any(x['o_diff']) and x['equal_tokens']==16 for x in runs)
   for row,r in zip(rows,[x for x in runs if x['block']>=0]):
    row.update(align(r))
  else:
   if not test:assert len(runs)==(16 if d.name.startswith('decode-') else 8)
   reference=byname(read(Path('data')/('decode-moe' if 'moe' in d.name else 'decode-dense')/'runs.jsonl'),'pipe')[0]['ids']
   for key in sorted({x['name'] for x in runs}):
    values=byname(runs,key)
    assert all(i['ids']==values[0]['ids'] for i in values)
    ids=values[0]['ids']
    if d.name.startswith('decode-') and key in ('serial','pipe','agg'):
     hist=json.loads(Path('data/prior.json').read_text())[d.name.split('-')[1]]['token_sha256']
     digest=hashlib.sha256(json.dumps(ids).encode()).hexdigest()
     assert digest==hist[{'serial':'A2F2-bf16-serial','pipe':'A2F2-bf16','agg':'A4F2-bf16'}[key]]
     if key!='agg':assert digest==hist['DP2']
    if key in ('serial','pipe','partial'):assert ids==reference
    checks.append(dict(tag=d.name,name=key,matched=int(np.sum(np.array(ids)==reference)),total=3072))
  allrows.extend(rows)
  entries=list(aggregate(rows))
  for r in entries:
   r['per_second']=(3072 if not ispre else 16*(2048 if 'dense' in d.name else 4096))*1000/r['ms']
   r['J']=r['energy0']+r['energy1']
  summary+=entries
  for a,b in [('serial','pipe'),('pipe','lt'),('normal','zero'),('normal','skip'),('pipe','partial'),('pipe','narrow')]:
   if len(byname(rows,a))==len(byname(rows,b))==4:contr.append(contrast(rows,d.name,a,b))
 for name,lines in [('summary',summary),('runs',allrows),('checks',checks),('contrast',contr)]:
  if not lines:continue
  keys=dict.fromkeys(k for v in lines for k in v)
  write(name+'.csv',[{**keys,**row} for row in lines])
 if not test:assert len(allrows)==100 and len(contr)==12,(len(allrows),len(contr))
if __name__=='__main__':analyze('partial' in sys.argv)
