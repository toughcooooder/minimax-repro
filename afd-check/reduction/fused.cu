#include <cuda_runtime.h>
#include <cuda_bf16.h>
#include <cuda_fp8.h>
#include <cuda/atomic>
#include <stdint.h>

using BF = __nv_bfloat16;
constexpr int blocks = 96;
constexpr int max_hidden = 5120;
constexpr int max_batch = 64;

// Each resident block owns a disjoint stripe. Each rank is the reduction owner
// for half the output features. One inbound slot per stripe serves both legs.
struct Mailbox {
    alignas(128) unsigned epoch[4096];
    alignas(128) unsigned ready[4096];
    alignas(128) unsigned short values[max_hidden * max_batch];
};

extern "C" int make_mailbox(void** local, void* handle) {
    cudaError_t e = cudaMalloc(local, sizeof(Mailbox));
    if (e == cudaSuccess) e = cudaMemset(*local, 0, sizeof(Mailbox));
    if (e == cudaSuccess) e = cudaDeviceSynchronize();
    if (e == cudaSuccess) e = cudaIpcGetMemHandle(static_cast<cudaIpcMemHandle_t*>(handle), *local);
    return e;
}
extern "C" int open_mailbox(void** peer, const void* handle) {
    return cudaIpcOpenMemHandle(peer, *static_cast<const cudaIpcMemHandle_t*>(handle), cudaIpcMemLazyEnablePeerAccess);
}
extern "C" int close_mailbox(void* local, void* peer) {
    cudaError_t e = cudaIpcCloseMemHandle(peer);
    return e == cudaSuccess ? cudaFree(local) : e;
}
__device__ void publish(unsigned* flag, unsigned val) {
    asm volatile("st.release.sys.global.u32 [%0], %1;" :: "l"(flag), "r"(val) : "memory");
}
__device__ void await_epoch(const unsigned* flag, unsigned epoch) {
    const auto start = clock64();
    for (;;) {
        unsigned val;
        asm volatile("ld.acquire.sys.global.u32 %0, [%1];" : "=r"(val) : "l"(flag) : "memory");
        if (val == epoch) return;
        if (clock64() - start > 5000000000ULL) asm volatile("trap;");
        __nanosleep(64);
    }
}
template<int B>
__global__ void o_gemm_reduce_scatter_gather(const BF* __restrict__ x, const BF* __restrict__ w,
        BF* y, int n, int k, Mailbox* local, Mailbox* peer, int rank) {
    const int bid = blockIdx.x, tid = threadIdx.x, warp = tid/32, lane = tid%32;
    const int owner = bid/(blocks/2);
    const int begin = owner*(n/2), end = begin + n/2;
    const int stripe = bid%(blocks/2);
    __shared__ BF mine[B][64];
    __shared__ unsigned epoch;
    if (tid==0) epoch=++local->epoch[bid];
    __syncthreads();
    for (int turn=0;; ++turn) {
        int col = begin + (stripe + turn*(blocks/2))*8 + warp;
        if (col>=end) break;
        float acc[B]={};
        for (int j=lane*8; j<k; j+=32*8) {
            uint4 words = *reinterpret_cast<const uint4*>(w+col*k+j);
            const BF* weight = reinterpret_cast<const BF*>(&words);
            #pragma unroll
            for (int b=0; b<B; ++b) {
                uint4 input = *reinterpret_cast<const uint4*>(x+b*k+j);
                const BF* v = reinterpret_cast<const BF*>(&input);
                #pragma unroll
                for (int t=0;t<8;++t) acc[b]=fmaf(float(v[t]),float(weight[t]),acc[b]);
            }
        }
        #pragma unroll
        for (int b=0;b<B;++b) {
            for (int d=16;d;d/=2) acc[b]+=__shfl_down_sync(0xffffffff,acc[b],d);
            if (!lane) {
                BF v=__float2bfloat16_rn(acc[b]);
                if (owner==rank) mine[b][turn*8+warp]=v;
                else peer->values[b*n+col]=__bfloat16_as_ushort(v);
            }
        }
    }
    if (owner!=rank) {
        __threadfence_system();
        __syncthreads();
        if (!tid) publish(peer->ready+bid,epoch);
    }
    __syncthreads();
    if (!tid) await_epoch(local->ready+bid,epoch);
    __syncthreads();
    // CTA synchronization propagates the receiving thread's acquire to its peers.
    for (int index=tid;index<B*64;index+=blockDim.x) {
        int b=index/64, slot=index%64;
        int col=begin+(stripe+(slot/8)*(blocks/2))*8+(slot%8);
        if (col>=end) continue;
        BF v=__ushort_as_bfloat16(reinterpret_cast<volatile unsigned short*>(local->values)[b*n+col]);
        if (owner==rank) {
            v=__float2bfloat16_rn(float(v)+float(mine[b][slot]));
            peer->values[b*n+col]=__bfloat16_as_ushort(v);
        }
        y[b*n+col]=v;
    }
    if (owner==rank) {
        __threadfence_system();
        __syncthreads();
        if (!tid) publish(peer->ready+bid,epoch);
    }
}

extern "C" int output_proj(void* x,void* w,void* y,int b,int n,int k,
        void* local,void* peer,int rank,cudaStream_t stream) {
    if ((b!=1 && b!=8) || (n!=2048 && n!=5120) || k%256) return cudaErrorInvalidValue;
    void* args[]={&x,&w,&y,&n,&k,&local,&peer,&rank};
    const void* kernel=b==1 ? (const void*)o_gemm_reduce_scatter_gather<1> :
                              (const void*)o_gemm_reduce_scatter_gather<8>;
    return cudaLaunchCooperativeKernel(kernel,blocks,256,args,0,stream);
}

// Split the input dimension among independent CTAs. The last arriving CTA for
// each head completes the dot products, per-head normalization, RoPE and KV store.
template<int B>
__global__ void qkv_norm_rope_store(const BF* x,const BF* w,const BF* qw,const BF* kw,
        const float* trig,const int64_t* pos,const int64_t* loc,BF* q,void* kc,void* vc,
        float* partial,unsigned* counters,int k,int qheads,int kvheads,float eps,int format) {
    constexpr int chunk=256;
    const int head=blockIdx.y, split=blockIdx.x, splits=k/chunk;
    int tid=threadIdx.x, lane=tid%32, warp=tid/32;
    float* slice=partial+((head*splits+split)*B)*128;
    for (int col=warp;col<128;col+=8) {
        const int j=split*chunk+lane*8;
        uint4 words=*reinterpret_cast<const uint4*>(w+(head*128+col)*k+j);
        const BF* ww=reinterpret_cast<const BF*>(&words);
        #pragma unroll
        for (int b=0;b<B;++b) {
            uint4 input=*reinterpret_cast<const uint4*>(x+b*k+j);
            const BF* v=reinterpret_cast<const BF*>(&input);
            float sum=0;
            #pragma unroll
            for (int t=0;t<8;++t) sum=fmaf(float(v[t]),float(ww[t]),sum);
            for (int d=16;d;d/=2) sum+=__shfl_down_sync(0xffffffff,sum,d);
            if (!lane) slice[b*128+col]=sum;
        }
    }
    __threadfence();
    __syncthreads();
    __shared__ int last;
    if (!tid) {
        cuda::atomic_ref<unsigned,cuda::thread_scope_device> count(counters[head]);
        last = count.fetch_add(1,cuda::memory_order_acq_rel)==splits-1;
    }
    __syncthreads();
    if (!last) return;
    __shared__ float values[B][128];
    __shared__ float inv[B];
    for(int i=tid;i<B*128;i+=blockDim.x) {
        float a=0;
        for(int s=0;s<splits;++s) a+=partial[(head*splits+s)*B*128+i];
        values[i/128][i%128]=float(__float2bfloat16_rn(a));
    }
    __syncthreads();
    if(head<qheads+kvheads) {
        if(warp<B) {
            float sum=0;
            for(int col=lane;col<128;col+=32) sum+=values[warp][col]*values[warp][col];
            for(int d=16;d;d/=2) sum+=__shfl_down_sync(0xffffffff,sum,d);
            if(!lane) inv[warp]=rsqrtf(sum*(1.f/128)+eps);
        }
        __syncthreads();
        for(int i=tid;i<B*128;i+=blockDim.x) {
            int b=i/128,col=i%128;
            values[b][col]=float(__float2bfloat16_rn(values[b][col]*inv[b]*
                                   float((head<qheads?qw:kw)[col])));
        }
        __syncthreads();
    }
    for(int i=tid;i<B*128;i+=blockDim.x) {
        int b=i/128,col=i%128;
        float a=values[b][col];
        if(head<qheads+kvheads) {
            const float* cs=trig+pos[b]*128;
            float other=values[b][col^64];
            a=a*cs[col%64]+(col<64?-other:other)*cs[64+col%64];
        }
        BF val=__float2bfloat16_rn(a);
        if(head<qheads) q[(b*qheads+head)*128+col]=val;
        else {
            bool is_k=head<qheads+kvheads;
            void* dst=is_k?kc:vc;
            int64_t off=(loc[b]*kvheads+(head-qheads)%kvheads)*128+col;
            if (format==0) static_cast<BF*>(dst)[off]=val;
            else if(format==1) static_cast<unsigned char*>(dst)[off]=__nv_cvt_float_to_fp8(float(val),__NV_NOSAT,__NV_E4M3);
            else static_cast<unsigned char*>(dst)[off]=__nv_cvt_float_to_fp8(float(val),__NV_NOSAT,__NV_E5M2);
        }
    }
    if(!tid) counters[head]=0;
}

extern "C" int input_proj(void* x,void* w,void* qw,void* kw,void* trig,void* pos,void* loc,
        void* q,void* kc,void* vc,void* part,void* counters,int b,int k,int qh,int kh,float eps,int format,cudaStream_t stream) {
    if ((b!=1&&b!=8)||k%256||format<0||format>2) return cudaErrorInvalidValue;
    void* args[]={&x,&w,&qw,&kw,&trig,&pos,&loc,&q,&kc,&vc,&part,&counters,&k,&qh,&kh,&eps,&format};
    const void* fn=b==1?(const void*)qkv_norm_rope_store<1>:(const void*)qkv_norm_rope_store<8>;
    return cudaLaunchKernel(fn,dim3(k/256,qh+2*kh),256,args,0,stream);
}

// Lower-risk dispatch: keep the vendor projection's BF16 rounding. The warp
// reduction and RoPE order follow FlashInfer and the local astra_qk_norm_rope.
__global__ void qkv_native_epilogue(const BF* input,const BF* qw,const BF* kw,const float* table,
        const int64_t* positions,const int64_t* locations,BF* q,void* kc,void* vc,
        int qh,int kh,float eps,int format,BF* keys,BF* vals) {
    int groups=(qh+2*kh+3)/4;
    int h=(blockIdx.x%groups)*blockDim.y+threadIdx.y, lane=threadIdx.x, b=blockIdx.x/groups;
    if(h>=qh+2*kh) return;
    int col=lane*8;
    float v[8]={};
    if(lane<16) {
        uint4 word=*reinterpret_cast<const uint4*>(input+((b*(qh+2*kh)+h)*128+col));
        #pragma unroll
        for(int t=0;t<8;t++) v[t]=float(reinterpret_cast<const BF*>(&word)[t]);
    }
    if(h<qh+kh) {
        // Four 32-column groups. Preserve FP32 reduction order for the RMS variance.
            const BF *row=input+(b*(qh+2*kh)+h)*128;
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
        if(lane>=16)return;
        float inv;
        float var=ss/128.f+eps;
        asm("rsqrt.approx.ftz.f32 %0, %1;" : "=f"(inv) : "f"(var));
        const BF* weight=h<qh?qw:kw;
        const float* cs=table+positions[b]*128;
        #pragma unroll
        for(int t=0;t<8;++t) {
            float self=float(__float2bfloat16_rn(float(__float2bfloat16_rn(v[t]*inv))*float(weight[col+t])));
            float other=__shfl_xor_sync(0xffff,self,8);
            // Match BF16 rounding of each RoPE product.
            v[t]=float(__float2bfloat16_rn(self*cs[(col+t)%64])) + float(__float2bfloat16_rn((col<64?-other:other)*cs[64+(col+t)%64]));
        }
    }
    if(lane>=16)return;
    int64_t off=h<qh ? ((b*qh+h)*128+col) : ((locations[b]*kh+(h-qh)%kh)*128+col);
    void* dst=h<qh?(void*)q:(h<qh+kh?kc:vc);
    #pragma unroll
    for(int t=0;t<8;++t) {
        BF val=__float2bfloat16_rn(v[t]);
        if(keys && h>=qh) (h<qh+kh?keys:vals)[(b*kh+(h-qh)%kh)*128+col+t]=val;
        if(h<qh||format==0) static_cast<BF*>(dst)[off+t]=val;
        else if(format==1) static_cast<unsigned char*>(dst)[off+t]=__nv_cvt_float_to_fp8(float(val),__NV_NOSAT,__NV_E4M3);
        else static_cast<unsigned char*>(dst)[off+t]=__nv_cvt_float_to_fp8(float(val),__NV_NOSAT,__NV_E5M2);
    }
}
extern "C" int input_epilogue(void* x,void* qw,void* kw,void* trig,void* pos,void* loc,
        void* q,void* kc,void* vc,int b,int qh,int kh,float eps,int format,void* keys,void* vals,cudaStream_t stream) {
    void* args[]={&x,&qw,&kw,&trig,&pos,&loc,&q,&kc,&vc,&qh,&kh,&eps,&format,&keys,&vals};
    return cudaLaunchKernel((const void*)qkv_native_epilogue,dim3(((qh+2*kh+3)/4)*b),dim3(32,4),args,0,stream);
}
