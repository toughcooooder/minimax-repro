from pathlib import Path
for f in ('fused.cu','tensorcore.cu'):
    root=Path('rounding')
    s=(Path('../m4-qwen')/f).read_text()
    if f=='fused.cu':
        s=s.replace('v[t]*inv*float(weight[col+t])','float(__float2bfloat16_rn(v[t]*inv))*float(weight[col+t])')
        s=s.replace('self*cs[(col+t)%64] + (col<64?-other:other)*cs[64+(col+t)%64]', 'float(__float2bfloat16_rn(self*cs[(col+t)%64])) + float(__float2bfloat16_rn((col<64?-other:other)*cs[64+(col+t)%64]))')
    else:
        s=s.replace('v[t]*inv*float(nw[col+t])','float(__float2bfloat16_rn(v[t]*inv))*float(nw[col+t])')
        s=s.replace('a*cs[(col+t)%64]+(col<64?-other:other)*cs[64+(col+t)%64]','float(__float2bfloat16_rn(a*cs[(col+t)%64]))+float(__float2bfloat16_rn((col<64?-other:other)*cs[64+(col+t)%64]))')
    assert s.count('float(__float2bfloat16_rn((col<64?-other')==1
    (root/f).write_text(s)
