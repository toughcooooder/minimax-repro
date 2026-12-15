"""Look up the dispatched kernel symbols on each model's card, separately from timing runs."""
from full import M,BOARD,OUT,json
from pathlib import Path
from projection import project
from safetensors import safe_open
import torch,lt
torch.backends.cuda.matmul.allow_bf16_reduced_precision_reduction=False
torch.manual_seed(143)
path=Path('/data/wly/models')/M
key='model.layers.17.self_attn.o_proj.weight'
file=json.loads((path/'model.safetensors.index.json').read_text())['weight_map'][key]
with safe_open(str(path/file),framework='pt',device='cpu') as f:
    w=f.get_tensor(key).cuda()
record={}
for m,algo in json.loads((OUT/'picks.json').read_text()).items():
    shape=(int(m),*w.shape)
    assert lt.config(shape,int(algo[3:]))==json.loads((OUT/'signatures.json').read_text())[m]
    x=torch.randn(int(m),w.size(1),device='cuda',dtype=w.dtype)
    record[m]={}
    for which in ['native',algo]:
        for _ in range(10):project(which,x,w)
        torch.cuda.synchronize()
        with torch.profiler.profile(activities=[torch.profiler.ProfilerActivity.CPU,torch.profiler.ProfilerActivity.CUDA]) as p:
            project(which,x,w)
            torch.cuda.synchronize()
        record[m][which]=[ev.name for ev in p.events() if ev.device_type==torch.autograd.DeviceType.CUDA]
        assert record[m][which]
print(json.dumps(record,indent=2))
(OUT/'kernels.json').write_text(json.dumps(record,indent=2))
