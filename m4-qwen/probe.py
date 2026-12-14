from search_math import *
torch.manual_seed(432)
plans=json.loads(Path('validated-extended.json').read_text())
for h,qh,kh in [(5120,32,4),(2048,16,2)]:
 for name,n,k in [('o',h,qh*128),('qkv',(qh+2*kh)*128,h)]:
    w=torch.randn(n,k,device='cuda',dtype=torch.bfloat16)*.015
    packed=pack(w)
    for b in [16,32,64]:
        x=torch.randn(b,k,device='cuda',dtype=torch.bfloat16)
        ref=torch.nn.functional.linear(x,w)
        y=torch.empty_like(ref)
        scores=[]
        for slices in range(1,10):
            for chunk in sorted({1,2,4,8,16,*[int((k//16+slices*c-1)//(slices*c))*c for c in (1,2,4,8)]}):
                if chunk*(slices-1)>=k//16:continue
                for red in ([0] if slices==1 else [0,2]):
                    for i in range(0,b,8):
                        assert dll.probe(x[i:].data_ptr(),packed.data_ptr(),y[i:].data_ptr(),n,k,8,slices,chunk,0,red,torch.cuda.current_stream().cuda_stream)==0
                    scores.append((int((y!=ref).sum()),slices,chunk,red))
        scores.sort()
        print(h,name,b,scores[:5],flush=True)
        plans.append(dict(model_hidden=h,name=name,b=b,n=n,k=k,best=scores[:5],total=b*n,eligible=scores[0][1:] if scores[0][0]==0 else None))
Path('plans.json').write_text(json.dumps(plans,indent=2))
