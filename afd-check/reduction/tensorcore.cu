#include <cuda_runtime.h>
#include <cuda_bf16.h>
#include <stdint.h>
using BF=__nv_bfloat16;
struct Fragment {float d[4];};

__device__ __forceinline__ void mma(Fragment& frag,uint4 a,unsigned b0,unsigned b1){
    asm volatile("mma.sync.aligned.m16n8k16.row.col.f32.bf16.bf16.f32 "
                 "{%0,%1,%2,%3},{%4,%5,%6,%7},{%8,%9},{%0,%1,%2,%3};"
                 : "+f"(frag.d[0]),"+f"(frag.d[1]),"+f"(frag.d[2]),"+f"(frag.d[3])
                 : "r"(a.x),"r"(a.y),"r"(a.z),"r"(a.w),"r"(b0),"r"(b1));
}

// A packed weight fragment is one uint4 per lane. The slice interleave is
// selected using exact equality against the original projection for each shape.
__device__ Fragment calculate(const BF* x,const uint4* w,int tile,int k,int b,
                               int slice,int slices,int chunk,int rotate){
    int lane=threadIdx.x%32, token=lane/4, pair=(lane%4)*2;
    int steps=k/16;
    Fragment result{};
    const uint4* src=w+tile*steps*32+lane;
    // Group independent global reads before the dependent MMA chain. This does
    // not change K iteration order in either accumulator.
    if (rotate==0 && (chunk==1 || chunk==2) && steps%(8*slices)==0) {
        int count=steps/slices;
        for(int base=0;base<count;base+=8){
            uint4 af[8];unsigned bf0[8],bf1[8];
            #pragma unroll
            for(int j=0;j<8;j++){
                int t=base+j;
                int it=chunk==1 ? t*slices+slice : ((t/2)*slices+slice)*2+(t%2);
                af[j]=src[it*32];
                bf0[j]=bf1[j]=0;
                if(token<b){
                    const BF* v=x+token*k+it*16+pair;
                    bf0[j]=*reinterpret_cast<const unsigned*>(v);
                    bf1[j]=*reinterpret_cast<const unsigned*>(v+8);
                }
            }
            #pragma unroll
            for(int j=0;j<8;j++)mma(result,af[j],bf0[j],bf1[j]);
        }
        return result;
    }
    for(int base=slice*chunk;base<steps;base+=chunk*slices){
        for(int j=0;j<chunk && base+j<steps;j++){
            int it=(base+j+rotate)%steps;
            uint4 a=src[it*32];
            unsigned b0=0,b1=0;
            if(token<b){
                const BF* v=x+token*k+it*16+pair;
                b0=*reinterpret_cast<const unsigned*>(v);
                b1=*reinterpret_cast<const unsigned*>(v+8);
            }
            mma(result,a,b0,b1);
        }
    }
    return result;
}
__global__ void schedule_probe(const BF* x,const uint4* w,BF* y,int n,int k,int b,int slices,
                                int chunk,int rotate,int reduce){
    int tile=blockIdx.x, lane=threadIdx.x%32, s=threadIdx.x/32;
    Fragment a=calculate(x,w,tile,k,b,s,slices,chunk,rotate);
    __shared__ Fragment shared[16][32];
    shared[s][lane]=a;
    __syncthreads();
    if(s)return;
    for(int t=0;t<4;t++){
        float vals[16];
        for(int i=0;i<slices;i++) vals[i]=shared[i][lane].d[t];
        if(reduce==0){for(int i=1;i<slices;i++) vals[0]+=vals[i];}
        else if(reduce==1){for(int delta=slices/2;delta;delta/=2)
            for(int i=0;i<delta;i++) vals[i]+=vals[i+delta];}
        else {for(int i=0;i<slices;i++) vals[i]=float(__float2bfloat16_rn(vals[i]));
              for(int i=1;i<slices;i++) vals[0]+=vals[i];}
        int row=tile*16+lane/4+(t/2)*8, tok=(lane%4)*2+t%2;
        if(tok<b) y[tok*n+row]=__float2bfloat16_rn(vals[0]);
    }
}
extern "C" int probe(void* x,void* w,void* y,int n,int k,int b,int slices,int chunk,int rotate,int reduce,cudaStream_t stream){
    void* args[]={&x,&w,&y,&n,&k,&b,&slices,&chunk,&rotate,&reduce};
    return cudaLaunchKernel((const void*)schedule_probe,n/16,slices*32,args,0,stream);
}

#include <cuda/atomic>
#include <cuda_fp8.h>
constexpr int mailbox_blocks=4096;
struct TcMailbox{
    alignas(128) unsigned epoch[mailbox_blocks];
    alignas(128) unsigned ready[mailbox_blocks];
    alignas(128) unsigned short values[64*5120];
};

// Dense Qwen uses two interleaved K slices, each consuming two K=16
// fragments at a time. Static shapes remove integer division and permit
// sixteen coalesced weight fragment reads before the ordered MMA chain.
#ifdef SPECIALIZE_DENSE
template<int K,int B>
__device__ __forceinline__ Fragment dense_fragment(const BF* x,const uint4* w,int tile,int slice){
    int lane=threadIdx.x%32,token=lane/4,pair=(lane%4)*2;
    const uint4* src=w+tile*(K/16)*32+lane;
    Fragment f{};
    constexpr int PF=16;
    for(int base=0;base<K/32;base+=PF){
        uint4 a[PF];
        unsigned lo[PF],hi[PF];
        #pragma unroll
        for(int j=0;j<PF;j++){
            int step=(base+j)/2*4+2*slice+(j%2);
            a[j]=src[step*32]; lo[j]=hi[j]=0;
            if(token<B){
                const BF* v=x+token*K+step*16+pair;
                lo[j]=*reinterpret_cast<const unsigned*>(v);
                hi[j]=*reinterpret_cast<const unsigned*>(v+8);
            }
        }
        #pragma unroll
        for(int j=0;j<PF;++j)mma(f,a[j],lo[j],hi[j]);
    }
    return f;
}
// MoE native kernels use consecutive (possibly ragged) K partitions.
template<int S,int CH,int B>
__device__ __forceinline__ Fragment moe_fragment(const BF* x,const uint4* w,int tile,int slice){
    int lane=threadIdx.x%32,token=lane/4,pair=(lane%4)*2;
    const uint4* src=w+tile*128*32+lane;
    Fragment f{};
    constexpr int PF=8;
    int length=min(CH,128-slice*CH);
    for(int base=0;base<length;base+=PF){
        uint4 a[PF];unsigned lo[PF],hi[PF];
        #pragma unroll
        for(int j=0;j<PF;j++){
            int step=slice*CH+base+j;
            if(base+j<length){
                a[j]=src[step*32];lo[j]=hi[j]=0;
                if(token<B){
                    const BF* v=x+token*2048+step*16+pair;
                    lo[j]=*reinterpret_cast<const unsigned*>(v);
                    hi[j]=*reinterpret_cast<const unsigned*>(v+8);
                }
            }
        }
        #pragma unroll
        for(int j=0;j<PF;j++)if(base+j<length)mma(f,a[j],lo[j],hi[j]);
    }
    return f;
}
template<int S>
__device__ void finish_moe_tile(Fragment f,int lane,int slice,int batch,Fragment (*shared)[32],BF* out){
    if(slice)shared[slice][lane]=f;
    __syncthreads();
    if(!slice){
        #pragma unroll
        for(int t=0;t<4;t++){
            float sum=f.d[t];
            #pragma unroll
            for(int i=1;i<S;i++) sum+=shared[i][lane].d[t];
            int row=lane/4+(t/2)*8,token=lane%4*2+t%2;
            if(token<batch)out[token*16+row]=__float2bfloat16_rn(sum);
        }
    }
    __syncthreads();
}
#endif
__device__ void local_tile(const BF* x,const uint4* w,int tile,int k,int b,int slices,int chunk,
                            int reduce, Fragment (*fragments)[32],BF* result){
    int lane=threadIdx.x%32,s=threadIdx.x/32;
#ifdef SPECIALIZE_DENSE
    if(k==2048 && reduce==0){
        if(slices==2 && chunk==2 && b==8){
            finish_moe_tile<2>(dense_fragment<2048,8>(x,w,tile,s),lane,s,b,fragments,result);return;
        }
        if(slices==4 && chunk==32 && b==8){
            finish_moe_tile<4>(moe_fragment<4,32,8>(x,w,tile,s),lane,s,b,fragments,result);return;
        }
        if(slices==1 && chunk==1 && b==8){
            finish_moe_tile<1>(moe_fragment<1,128,8>(x,w,tile,s),lane,s,b,fragments,result);return;
        }
        if(slices==3 && chunk==44 && b==8){
            finish_moe_tile<3>(moe_fragment<3,44,8>(x,w,tile,s),lane,s,b,fragments,result);return;
        }
        if(slices==5 && chunk==28 && b==1){
            finish_moe_tile<5>(moe_fragment<5,28,1>(x,w,tile,s),lane,s,b,fragments,result);return;
        }
    }
    if(slices==2 && chunk==2 && reduce==0 && (k==4096 || k==5120)){
        Fragment f;
        if(k==4096) f=b==1?dense_fragment<4096,1>(x,w,tile,s):dense_fragment<4096,8>(x,w,tile,s);
        else f=b==1?dense_fragment<5120,1>(x,w,tile,s):dense_fragment<5120,8>(x,w,tile,s);
        if(s)fragments[0][lane]=f;
        __syncthreads();
        if(!s){
            #pragma unroll
            for(int i=0;i<4;i++){
                int row=lane/4+i/2*8,token=lane%4*2+i%2;
                if(token<b) result[token*16+row]=__float2bfloat16_rn(f.d[i]+fragments[0][lane].d[i]);
            }
        }
        __syncthreads();
        return;
    }
#endif
    fragments[s][lane]=calculate(x,w,tile,k,b,s,slices,chunk,0);
    __syncthreads();
    if(!s){
        #pragma unroll
        for(int t=0;t<4;t++){
            float vals[16];
            for(int i=0;i<slices;i++) vals[i]=fragments[i][lane].d[t];
            if(reduce==1){
                for(int delta=slices/2;delta;delta/=2)
                    for(int i=0;i<delta;i++) vals[i]+=vals[i+delta];
            }else{
                if(reduce==2)
                    for(int i=0;i<slices;i++) vals[i]=float(__float2bfloat16_rn(vals[i]));
                for(int i=1;i<slices;i++) vals[0]+=vals[i];
            }
            int row=lane/4+(t/2)*8,tok=(lane%4)*2+t%2;
            if(tok<b) result[tok*16+row]=__float2bfloat16_rn(vals[0]);
        }
    }
    __syncthreads();
}
__device__ void send_epoch(unsigned* addr,unsigned value){
    asm volatile("st.release.sys.global.u32 [%0], %1;"::"l"(addr),"r"(value):"memory");
}
__device__ void recv_epoch(const unsigned* addr,unsigned expected){
    auto start=clock64();
    for(;;){
        unsigned v;
        asm volatile("ld.acquire.sys.global.u32 %0, [%1];":"=r"(v):"l"(addr):"memory");
        if(v==expected)return;
        if(clock64()-start>5000000000ULL)asm volatile("trap;");
        __nanosleep(64);
    }
}
__global__ void tc_output_reduce_scatter(const BF* x,const uint4* w,BF* y,int n,int k,int b,
        int slices,int chunk,int reduce,TcMailbox* local,TcMailbox* peer,int rank){
    __shared__ Fragment fragments[16][32];
    __shared__ BF val[8*16];
    __shared__ unsigned epoch;
    // Disjoint signals and output offsets for each group of 8 requests.
    int groups=(b+7)/8;
    b=min(b,8);
    for(int task=blockIdx.x;task<groups*(n/16);task+=gridDim.x){
        int tile=task%(n/16),base=8*(task/(n/16));
        int owner=tile/(n/32);
        if(!threadIdx.x) epoch=++local->epoch[task];
        local_tile(x+base*k,w,tile,k,b,slices,chunk,reduce,fragments,val);
        if(owner!=rank){
            for(int i=threadIdx.x;i<b*16;i+=blockDim.x)
                peer->values[(base+i/16)*n+tile*16+i%16]=__bfloat16_as_ushort(val[i]);
            __threadfence_system();__syncthreads();
            if(!threadIdx.x)send_epoch(peer->ready+task,epoch);
        }
        if(!threadIdx.x)recv_epoch(local->ready+task,epoch);
        __syncthreads();
        for(int i=threadIdx.x;i<b*16;i+=blockDim.x){
            int offset=(base+i/16)*n+tile*16+i%16;
            BF v=__ushort_as_bfloat16(reinterpret_cast<volatile unsigned short*>(local->values)[offset]);
            if(owner==rank){
                v=__float2bfloat16_rn(float(v)+float(val[i]));
                peer->values[offset]=__bfloat16_as_ushort(v);
            }
            y[offset]=v;
        }
        if(owner==rank){
            __threadfence_system();__syncthreads();
            if(!threadIdx.x)send_epoch(peer->ready+task,epoch);
        }
        __syncthreads();
    }
}
extern "C" int tc_output(void* x,void* w,void* y,int n,int k,int b,int slices,int chunk,int reduce,
        void* local,void* peer,int rank,cudaStream_t stream){
    void* args[]={&x,&w,&y,&n,&k,&b,&slices,&chunk,&reduce,&local,&peer,&rank};
    int active; cudaError_t e=cudaOccupancyMaxActiveBlocksPerMultiprocessor(&active,tc_output_reduce_scatter,slices*32,0);
    if(e!=cudaSuccess)return e;
    // This implementation is SM80 A100 specific. Leave room for independent work on the card.
    int grid=min(n/16*((b+7)/8),active*96);
    return cudaLaunchCooperativeKernel((const void*)tc_output_reduce_scatter,grid,slices*32,args,0,stream);
}
// Write one completed head tile to staging. Only the final CTA for a head
// performs the nonlinear epilogue; no grid-wide barrier or inter-CTA spin.
__global__ void tc_qkv_norm_rope_store(const BF* x,const uint4* w,const BF* qw,const BF* kw,
        const float* trig,const int64_t* pos,const int64_t* loc,BF* q,void* kc,void* vc,
        BF* staging,unsigned* counts,int k,int b,int qh,int kh,int slices,int chunk,int reduce,float eps,int fmt){
    __shared__ Fragment fragments[16][32];
    __shared__ BF result[8*16];
    __shared__ int last;
    int tile=blockIdx.x,head=tile/8,heads=qh+2*kh;
    int base=blockIdx.y*8;
    x+=base*k; pos+=base; loc+=base; q+=base*qh*128;
    staging+=base*heads*128; counts+=blockIdx.y*heads; b=min(b,8);
    int lane=threadIdx.x%32,warp=threadIdx.x/32;
    local_tile(x,w,tile,k,b,slices,chunk,reduce,fragments,result);
    for(int i=threadIdx.x;i<b*16;i+=blockDim.x){
        staging[(i/16)*heads*128+tile*16+i%16]=result[i];
    }
    __threadfence();
    __syncthreads();
    if(!threadIdx.x){
        cuda::atomic_ref<unsigned,cuda::thread_scope_device> counter(counts[head]);
        last=counter.fetch_add(1,cuda::memory_order_acq_rel)==7;
    }
    __syncthreads();
    if(!last)return;
    for(int token=warp;token<b;token+=blockDim.x/32){
        int col=lane*8;
        float v[8]={};
        if(lane<16){
            uint4 word=*reinterpret_cast<const uint4*>(staging+(token*heads+head)*128+col);
            #pragma unroll
            for(int t=0;t<8;++t)v[t]=float(reinterpret_cast<BF*>(&word)[t]);
        }
        if(head<qh+kh){
            // Four 32-column groups. Preserve FP32 reduction order for the RMS variance.
            const BF *row=staging+(token*heads+head)*128;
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
            ss=__shfl_sync(0xffffffff,ss,0);
            if(lane<16){
                float inv;float var=ss/128.f+eps;
                asm("rsqrt.approx.ftz.f32 %0,%1;":"=f"(inv):"f"(var));
                const BF* nw=head<qh?qw:kw;
                const float* cs=trig+pos[token]*128;
                #pragma unroll
                for(int t=0;t<8;t++){
                    float a=float(__float2bfloat16_rn(float(__float2bfloat16_rn(v[t]*inv))*float(nw[col+t])));
                    float other=__shfl_xor_sync(0xffff,a,8);
                    v[t]=float(__float2bfloat16_rn(a*cs[(col+t)%64]))+float(__float2bfloat16_rn((col<64?-other:other)*cs[64+(col+t)%64]));
                }
            }
        }
        if(lane<16){
            int64_t off=head<qh?(token*qh+head)*128+col:(loc[token]*kh+(head-qh)%kh)*128+col;
            void* dst=head<qh?(void*)q:(head<qh+kh?kc:vc);
            #pragma unroll
            for(int t=0;t<8;t++){
                BF val=__float2bfloat16_rn(v[t]);
                if(head<qh||fmt==0)static_cast<BF*>(dst)[off+t]=val;
                else if(fmt==1)static_cast<unsigned char*>(dst)[off+t]=__nv_cvt_float_to_fp8(float(val),__NV_NOSAT,__NV_E4M3);
                else static_cast<unsigned char*>(dst)[off+t]=__nv_cvt_float_to_fp8(float(val),__NV_NOSAT,__NV_E5M2);
            }
        }
    }
    if(!threadIdx.x)counts[head]=0;
}
extern "C" int tc_input(void* x,void* w,void* qw,void* kw,void* trig,void* pos,void* loc,void* q,void* kc,void* vc,
        void* staged,void* counts,int k,int b,int qh,int kh,int slices,int chunk,int reduce,float eps,int fmt,cudaStream_t stream){
    void* args[]={&x,&w,&qw,&kw,&trig,&pos,&loc,&q,&kc,&vc,&staged,&counts,&k,&b,&qh,&kh,&slices,&chunk,&reduce,&eps,&fmt};
    return cudaLaunchKernel((const void*)tc_qkv_norm_rope_store,dim3((qh+kh*2)*8,(b+7)/8),slices*32,args,0,stream);
}

// Reference-search path for the vendor's small SIMT GEMV. Used only if exact.
__device__ float scalar_fragment(const BF* x,const BF* w,int k,int lanes,int vec,int lane,
                                  int split_order,int independent){
    float acc[16]={};
    for(int t=0;t<k/(lanes*vec);t++){
        int j=split_order ? (lane*k/lanes+t*vec) : (t*lanes+lane)*vec;
        for(int u=0;u<vec;u++){
            int a=independent?u:0;
            acc[a]=fmaf(float(x[j+u]),float(w[j+u]),acc[a]);
        }
    }
    if(independent==1) for(int u=1;u<vec;u++) acc[0]+=acc[u];
    if(independent==2) for(int d=vec/2;d;d/=2)for(int u=0;u<d;u++)acc[u]+=acc[u+d];
    return acc[0];
}
__device__ float scalar_reduce(float* v,int lanes,int lane,int order){
    if(order==0){
        for(int d=lanes/2;d;d/=2){if(lane<d)v[lane]+=v[lane+d]; __syncthreads();}
    }else if(order==1){
        for(int d=1;d<lanes;d*=2){if(lane%(2*d)==0)v[lane]+=v[lane+d]; __syncthreads();}
    }else if(order==2){
        if(!lane)for(int i=1;i<lanes;i++)v[0]+=v[i];
        __syncthreads();
    }else{
        for(int d=min(lanes,32)/2;d;d/=2){if(lane%32<d)v[lane]+=v[lane+d];__syncthreads();}
        if(!lane)for(int i=32;i<lanes;i+=32)v[0]+=v[i];
        __syncthreads();
    }
    return v[0];
}
__global__ void scalar_probe_kernel(const BF* x,const BF* w,BF* y,int k,int vec,int order,
                                     int independent,int reduce){
    __shared__ float vals[256];
    int row=blockIdx.x,lane=threadIdx.x,lanes=blockDim.x;
    vals[lane]=scalar_fragment(x,w+row*k,k,lanes,vec,lane,order,independent);
    __syncthreads();
    float result=scalar_reduce(vals,lanes,lane,reduce);
    if(!lane)y[row]=__float2bfloat16_rn(result);
}
extern "C" int simt_probe(void* x,void* w,void* y,int n,int k,int lanes,int vec,int order,
                          int independent,int reduce,cudaStream_t stream){
    void* args[]={&x,&w,&y,&k,&vec,&order,&independent,&reduce};
    return cudaLaunchKernel((const void*)scalar_probe_kernel,n,lanes,args,0,stream);
}

__global__ void simt_o_reduce_scatter(const BF* x,const BF* w,BF* y,int n,int k,int lanes,int vec,
        int order,int independent,int reduce,TcMailbox* local,TcMailbox* peer,int rank){
    __shared__ float sums[512];
    __shared__ BF data[16];
    __shared__ unsigned epoch;
    int lane=threadIdx.x%lanes,group=threadIdx.x/lanes,groups=blockDim.x/lanes;
    for(int tile=blockIdx.x;tile<n/16;tile+=gridDim.x){
        int owner=tile/(n/32);
        if(!threadIdx.x)epoch=++local->epoch[tile];
#ifdef SPECIALIZE_DENSE
        if(lanes==16 && vec==1 && !order && !independent && !reduce && k==2048){
            // One thread is one of 16 native dot-product lanes. Offline packing
            // makes its next eight K elements one coalesced vector load.
            const uint4* src=reinterpret_cast<const uint4*>(w)+tile*16*256+threadIdx.x;
            float sum=0;
            #pragma unroll
            for(int base=0;base<16;base+=4){
                uint4 weights[4];
                #pragma unroll
                for(int j=0;j<4;j++) weights[j]=src[(base+j)*256];
                #pragma unroll
                for(int j=0;j<4;j++){
                    const BF* ww=reinterpret_cast<const BF*>(&weights[j]);
                    #pragma unroll
                    for(int t=0;t<8;t++)sum=fmaf(float(x[((base+j)*8+t)*16+lane]),float(ww[t]),sum);
                }
            }
            for(int d=8;d;d/=2)sum+=__shfl_down_sync(0xffffffff,sum,d,16);
            if(!lane)data[group]=__float2bfloat16_rn(sum);
            __syncthreads();
        }else
#endif
        for(int col=group;col<16;col+=groups){
            sums[threadIdx.x]=scalar_fragment(x,w+(tile*16+col)*k,k,lanes,vec,lane,order,independent);
            __syncthreads();
            float part=scalar_reduce(sums+group*lanes,lanes,lane,reduce);
            if(!lane)data[col]=__float2bfloat16_rn(part);
            __syncthreads();
        }
        if(owner!=rank){
            if(threadIdx.x<16)peer->values[tile*16+threadIdx.x]=__bfloat16_as_ushort(data[threadIdx.x]);
            __threadfence_system();__syncthreads();
            if(!threadIdx.x)send_epoch(peer->ready+tile,epoch);
        }
        if(!threadIdx.x)recv_epoch(local->ready+tile,epoch);
        __syncthreads();
        if(threadIdx.x<16){
            int offset=tile*16+threadIdx.x;
            BF val=__ushort_as_bfloat16(reinterpret_cast<volatile unsigned short*>(local->values)[offset]);
            if(owner==rank){
                val=__float2bfloat16_rn(float(val)+float(data[threadIdx.x]));
                peer->values[offset]=__bfloat16_as_ushort(val);
            }
            y[offset]=val;
        }
        if(owner==rank){
            __threadfence_system();__syncthreads();
            if(!threadIdx.x)send_epoch(peer->ready+tile,epoch);
        }
        __syncthreads();
    }
}
extern "C" int simt_output(void* x,void* w,void* y,int n,int k,int lanes,int vec,int order,
        int independent,int reduce,void* local,void* peer,int rank,cudaStream_t stream){
    int threads=min(lanes*16,512);
    int active;
    cudaError_t e=cudaOccupancyMaxActiveBlocksPerMultiprocessor(&active,simt_o_reduce_scatter,threads,0);
    if(e!=cudaSuccess)return e;
    int grid=min(n/16,96*active);
    void* args[]={&x,&w,&y,&n,&k,&lanes,&vec,&order,&independent,&reduce,&local,&peer,&rank};
    return cudaLaunchCooperativeKernel((const void*)simt_o_reduce_scatter,grid,threads,args,0,stream);
}
