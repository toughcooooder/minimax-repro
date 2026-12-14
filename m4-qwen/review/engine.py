import json
import os
from pathlib import Path

BATCHES=tuple(map(int,os.getenv('BATCHES','1,8,32').split(',')))
MODES=('native','epilogue','o_fused','local','tagged','reuse')
DEFAULT_TC_LIBRARY='libtensorcore_opt.so'

def start_scheduler(*args,**kwargs):
    import torch
    from ops import Projection,epilogue
    from sglang.srt.model_executor.model_runner import ModelRunner
    from sglang.srt.model_executor.cuda_graph_runner import CudaGraphRunner
    from sglang.srt.managers.scheduler import Scheduler,run_scheduler_process
    from sglang.srt.distributed import get_tp_group,get_tensor_model_parallel_rank,tensor_model_parallel_all_reduce

    out=Path(os.environ['RUN_DIR'])
    state={'mode':'native','verify':False,'capture':False}
    modes=tuple(os.environ.get('GRAPH_MODES',','.join(MODES)).split(','))
    rank=args[3]
    def write(name,record):
        with (out/f'{name}-rank{rank}.jsonl').open('a') as fp:
            fp.write(json.dumps(record)+'\n')
    def relative(x,y):
        a,b=x.float(),y.float()
        d=a-b
        return dict(exact=torch.equal(a,b),rel=(d.norm()/b.norm().clamp_min(1e-12)).item(),
                    max=d.abs().max().item(),different=int((a!=b).sum().item()),elements=b.numel())

    def use(fb):
        return fb.forward_mode.is_decode() and fb.batch_size in BATCHES and state['mode']!='native'

    channels={}
    def patch_layer(layer,ops,tc):
        att=layer.self_attn
        comm=layer.layer_communicator
        if tc is not None:
            from matched import pack
            wq=pack(att.qkv_proj.weight.detach()) if any(k[0]=='qkv' for k in tc.plans) else None
            wo=pack(att.o_proj.weight.detach()) if any(k[0]=='o' for k in tc.plans) else None
            wos=att.o_proj.weight
            if tc.vector_simt and tc.plans.get(('o',1))==(16,1,0,0,0):
                n,k=wos.shape
                wos=wos.detach().view(n//16,16,k//128,8,16).permute(0,2,1,4,3).contiguous()
        def fused_o(b):
            return state['mode']=='full' or (state['mode'] in ('matched','o_fused','tagged','reuse') and ('o',b) in tc.plans)
        original=att.forward
        prepare=comm.prepare_mlp
        fn=comm._communicate_with_all_reduce_and_layer_norm_fn
        assert getattr(fn,'func',fn).__name__=='_gather_hidden_states_and_residual'
        assert comm._context.attn_dp_size==1 and getattr(fn,'keywords',{})['residual_input_mode'].name=='TP_ATTN_FULL'
        assert not att.o_proj.reduce_results and att.qkv_proj.bias is None and att.o_proj.bias is None
        assert att.head_dim==128 and att.rotary_emb.is_neox_style
        def forward(positions,hidden_states,forward_batch):
            fb=forward_batch
            extend=fb.forward_mode.is_extend() and state['mode']!='native' and os.getenv('PREFILL_FUSION','1')=='1'
            if not extend and not use(fb): return original(positions,hidden_states,fb)
            qh,kh=att.num_heads,att.num_kv_heads
            layer_id=att.attn.layer_id
            kc,vc=fb.token_to_kv_pool.get_kv_buffer(layer_id)
            assert att.attn.k_scale in (None,1.) and att.attn.v_scale in (None,1.)
            extra=(att.q_norm.weight,att.k_norm.weight,att.rotary_emb.cos_sin_cache,positions,
                   fb.out_cache_loc,kc,vc,qh,kh,att.q_norm.variance_epsilon)
            if extend:
                qkv,_=att.qkv_proj(hidden_states)
                q,key,value=epilogue(qkv,*extra,extend=True)
                h=att.attn(q,key,value,fb,save_kv_cache=False)
                return att.o_proj(h)[0]
            if state['mode']=='full':
                q=ops.input(hidden_states,att.qkv_proj.weight,*extra)
            elif state['mode'] in ('matched','q_fused') and ('qkv',fb.batch_size) in tc.plans:
                q=tc.input(hidden_states,wq,*extra)
            else:
                qkv,_=att.qkv_proj(hidden_states)
                q=epilogue(qkv,*extra)
            if state['verify']:
                native,_=att.qkv_proj(hidden_states)
                qr,kr,vr=native.split((qh*128,kh*128,kh*128),dim=-1)
                qr,kr=att._apply_qk_norm(qr,kr)
                qr,kr=att.rotary_emb(positions,qr,kr)
                loc=fb.out_cache_loc.long()
                def read_cache(t):
                    if t.element_size()==1:
                        return t.view(torch.uint8)[loc].view(t.dtype).float()
                    return t[loc].float()
                comparisons=dict(q=relative(q,qr.reshape_as(q)),
                                 k=relative(read_cache(kc),kr.reshape(-1,kh,128).to(kc.dtype)),
                                 v=relative(read_cache(vc),vr.reshape(-1,kh,128).to(vc.dtype)))
            h=att.attn(q,None,None,fb,save_kv_cache=False)
            if state['mode'] in ('local','tagged','reuse'):
                from matched import review_o
                y=review_o(channels[state['mode'],fb.batch_size],h,wo,wos,state['mode'])
                if state['verify']:
                    ref=att.o_proj(h)[0]
                    if state['mode']!='local':ref=tensor_model_parallel_all_reduce(ref)
                    comparisons['o_partial' if state['mode']=='local' else 'o_reduced']=relative(y,ref)
            elif fused_o(fb.batch_size):
                y=ops.output(h,att.o_proj.weight) if state['mode']=='full' else tc.output(ops,h,wo,wos)
                if state['verify']:
                    ref=tensor_model_parallel_all_reduce(att.o_proj(h)[0])
                    comparisons['o_reduced']=relative(y,ref)
            else:
                y=att.o_proj(h)[0]
            if state['verify']:
                write('numeric',dict(tag=state['ctl']['tag'],mode=state['mode'],layer=layer_id,values=comparisons))
                for key,e in comparisons.items():
                    if state['mode']!='full':
                        assert e['exact'],(layer_id,key,e)
                    limit=.035 if key in ('k','v') and kc.element_size()==1 else .008
                    assert e['rel']<limit,(key,e)
            if state['capture']: state['seen'].add(layer_id)
            return y

        def before_mlp(hidden_states,residual,forward_batch):
            if use(forward_batch) and fused_o(forward_batch.batch_size):
                return comm.post_attention_layernorm(hidden_states,residual)
            return prepare(hidden_states,residual,forward_batch)
        att.forward,comm.prepare_mlp=forward,before_mlp

    load=ModelRunner.load_model
    def install(self):
        result=load(self)
        assert self.tp_size==2 and self.model_config.hf_config.model_type in ('qwen3','qwen3_moe')
        local_rank=get_tensor_model_parallel_rank()
        assert local_rank==rank
        ops=Projection(local_rank,get_tp_group().cpu_group)
        # Keep generation counters and packed slots disjoint for every layout.
        for m in ('local','tagged','reuse'):
            for b in BATCHES:
                channels[m,b]=Projection(local_rank,get_tp_group().cpu_group)
        tc=None
        if any(m in modes for m in ('matched','o_fused','q_fused')):
            from matched import Matched
            tc=Matched(self.model_config.hf_config.hidden_size)
            for name,enabled in [('qkv',{'matched','q_fused'}),('o',{'matched','o_fused'})]:
                if enabled.intersection(modes):
                    for batch_size in BATCHES:
                        if (name,batch_size) not in tc.plans:
                            raise RuntimeError(f'Missing validated {name} schedule for batch {batch_size}')
            write('schedules', {str(k):v for k,v in tc.plans.items()})
        for layer in self.model.model.layers: patch_layer(layer,ops,tc)
        write('setup',dict(layers=len(self.model.model.layers),rank=rank,local_device=torch.cuda.current_device(),
              upstream_collective='all_reduce then residual RMSNorm',head_dim=128))
        return result

    capture=CudaGraphRunner.capture_one_batch_size
    banks={}
    def capture_variants(self,bs,forward):
        for mode in modes:
            state.update(mode=mode,capture=True,seen=set())
            banks[mode,bs]=capture(self,bs,forward)
            seen=sorted(state['seen'])
            write('graphs',dict(mode=mode,batch=bs,layers=seen))
            if mode!='native': assert len(seen)==self.model_runner.model_config.hf_config.num_hidden_layers
        state.update(mode='native',capture=False)
        return banks['native',bs]

    run=Scheduler.run_batch
    can_run=CudaGraphRunner.can_run
    def do_batch(self,batch):
        if batch.forward_mode.is_extend():
            ctl=json.loads((out/'control.json').read_text())
            state.update(mode=ctl['mode'],verify=ctl['verify'],ctl=ctl,steps=0)
            assert batch.extend_num_tokens==ctl['L']*ctl['B']
        if not batch.forward_mode.is_decode():
            if batch.forward_mode.is_extend():
                first,split,last=(torch.cuda.Event(enable_timing=True) for _ in range(3))
                state['timing']=(first,split,last)
                first.record()
                result=run(self,batch)
                split.record()
                return result
            return run(self,batch)
        ctl=state['ctl']
        assert batch.batch_size()==ctl['B']
        self.tp_worker.model_runner.cuda_graph_runner.graphs[ctl['B']],self.tp_worker.model_runner.cuda_graph_runner.output_buffers[ctl['B']]=banks[state['mode'],ctl['B']]
        inspect=ctl.get('inspect',False)
        if inspect and state['steps']==0:
            from torch.profiler import profile,ProfilerActivity
            from collections import Counter
            with profile(activities=[ProfilerActivity.CPU,ProfilerActivity.CUDA]) as prof:
                result=run(self,batch)
                torch.cuda.synchronize()
            gpu=[e for e in prof.events() if str(e.device_type).endswith('CUDA')]
            kernels=Counter(e.name for e in gpu)
            times=Counter()
            for event in gpu: times[event.name]+=event.device_time_total
            write('kernels',dict(tag=ctl['tag'],kernels=kernels,total_us=times))
        else:
            result=run(self,batch)
        if inspect:
            import hashlib
            logits=result.logits_output.next_token_logits
            raw=logits.detach().contiguous().view(torch.uint8).cpu().numpy().tobytes()
            write('logits',dict(tag=ctl['tag'],step=state['steps'],shape=list(logits.shape),
                               sha256=hashlib.sha256(raw).hexdigest()))
        assert bool(result.can_run_cuda_graph)!=state['verify']
        state['steps']+=1
        if state['steps']==ctl['output']-1:
            first,split,last=state['timing']
            last.record()
            last.synchronize()
            write('executed',dict(tag=ctl['tag'],mode=state['mode'],decode_steps=state['steps'],graph=bool(result.can_run_cuda_graph),
                                   prefill_ms=first.elapsed_time(split),decode_ms=split.elapsed_time(last)))
        return result
    ModelRunner.load_model=install
    CudaGraphRunner.capture_one_batch_size=capture_variants
    CudaGraphRunner.can_run=lambda self,fb: not state['verify'] and can_run(self,fb)
    Scheduler.run_batch=do_batch
    run_scheduler_process(*args,**kwargs)
