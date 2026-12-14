from pathlib import Path
for f,base in [('fused.cu','input+(b*(qh+2*kh)+h)*128'),('tensorcore.cu','staging+(token*heads+head)*128')]:
    s=Path('rounding',f).read_text()
    i=s.index('float ss=')
    j=s.index('ss=__shfl_sync(0xffffffff,ss,0);',i)
    s=s[:i]+'''// Four 32-column groups. Preserve FP32 reduction order for the RMS variance.
            const BF *row='''+base+''';
            float sums[4];
            #pragma unroll
            for(int g=0;g<4;g++){
                float z=float(row[32*g+lane]);
                float partial=z*z;
                #pragma unroll
                for(int d=16;d;d/=2) partial+=__shfl_xor_sync(0xffffffff,partial,d);
                sums[g]=partial;
            }
            float ss=(sums[0]+sums[2])+(sums[1]+sums[3]);
            '''+s[j:]
    s=s.replace('// Match FlashInfer pos_enc: the first product is the fused addend\'s multiplier.', '// Match BF16 rounding of each RoPE product.')
    Path('reduction',f).write_text(s)
