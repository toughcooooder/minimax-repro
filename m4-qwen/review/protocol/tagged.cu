// A100, two peers, one stream per rank. Reuse the previous matmul fragments.
#define SPECIALIZE_DENSE
#include "tensorcore.cu"
using U64=unsigned long long;
struct Tagged {
    alignas(128) unsigned epoch[4096];
    alignas(128) U64 words[5120*32/2];
};
static_assert(sizeof(Tagged)<=sizeof(TcMailbox));
__device__ __forceinline__ void push(U64 *addr, unsigned epoch, unsigned payload){
    U64 r=(U64(epoch)<<32)|payload;
    asm volatile("st.relaxed.sys.global.u64 [%0], %1;"::"l"(addr),"l"(r):"memory");
}
__device__ __forceinline__ unsigned poll(U64 *addr,unsigned epoch){
    U64 r;
    auto start=clock64();
    do {
        asm volatile("ld.relaxed.sys.global.u64 %0, [%1];":"=l"(r):"l"(addr):"memory");
        if(unsigned(r>>32)==epoch)break;
        if(clock64()-start>5000000000ULL)asm volatile("trap;");
    }while(true);
    return unsigned(r);
}
// One weight load feeds 4 MMA groups for B=32. Preserve slice order.
template<int K>
__device__ __forceinline__ void wide_tile(const BF* x,const uint4* w,int tile,BF* val){
    int lane=threadIdx.x%32,s=threadIdx.x/32;
    const uint4* src=w+tile*(K/16)*32+lane;
    Fragment f[4]={};
    constexpr int PF=4;
    for(int base=0;base<K/32;base+=PF){
        uint4 a[PF];
        unsigned lo[PF][4],hi[PF][4];
        #pragma unroll
        for(int j=0;j<PF;j++){
            int step=(base+j)/2*4+2*s+j%2;
            a[j]=src[step*32];
            #pragma unroll
            for(int i=0;i<4;i++){
                auto v=x+(lane/4+i*8)*K+step*16+(lane%4)*2;
                lo[j][i]=*reinterpret_cast<const unsigned*>(v);
                hi[j][i]=*reinterpret_cast<const unsigned*>(v+8);
            }
        }
        #pragma unroll
        for(int j=0;j<PF;j++){
            #pragma unroll
            for(int i=0;i<4;i++)mma(f[i],a[j],lo[j][i],hi[j][i]);
        }
    }
    __shared__ Fragment other[4][32];
    if(s){
        #pragma unroll
        for(int i=0;i<4;i++)other[i][lane]=f[i];
    }
    __syncthreads();
    if(!s){
        #pragma unroll
        for(int i=0;i<4;i++){
            #pragma unroll
            for(int t=0;t<4;t++){
                int col=lane/4+(t/2)*8,row=i*8+(lane%4)*2+t%2;
                val[row*16+col]=__float2bfloat16_rn(f[i].d[t]+other[i][lane].d[t]);
            }
        }
    }
    __syncthreads();
}
__device__ __forceinline__ void moe_simt(const BF* x,const uint4* w,int tile,BF* val){
    int lane=threadIdx.x%16;
    auto src=w+tile*16*256+threadIdx.x;
    float sum=0;
    #pragma unroll
    for(int base=0;base<16;base+=4){
        uint4 weights[4];
        #pragma unroll
        for(int j=0;j<4;j++)weights[j]=src[(base+j)*256];
        #pragma unroll
        for(int j=0;j<4;j++){
            const BF* ww=reinterpret_cast<const BF*>(&weights[j]);
            #pragma unroll
            for(int t=0;t<8;t++)sum=fmaf(float(x[((base+j)*8+t)*16+lane]),float(ww[t]),sum);
        }
    }
    for(int d=8;d;d/=2)sum+=__shfl_down_sync(0xffffffff,sum,d,16);
    if(!lane)val[threadIdx.x/16]=__float2bfloat16_rn(sum);
    __syncthreads();
}
// Each 64-bit record is self-contained: 2 BF16 values and a 32-bit generation.
// A sender can't overwrite a slot before receiving the matching reply.
// Keep the same owner and the same return of the reduced output as v1.
template<int K,int B,bool localOnly>
__global__ void tagged_o(const BF *x,const uint4* w,BF* y,int n,int total,
                          Tagged* local,Tagged* peer,int rank,int flags){
    __shared__ __align__(16) BF val[B*16];
    __shared__ Fragment frags[16][32];
    __shared__ unsigned gen;
    int nt=n/16;
    for(int task=blockIdx.x;task<nt*(total/B);task+=gridDim.x){
        int tile=task%nt,base=task/nt*B;
        bool owner=tile/(nt/2)==rank;
        if(!localOnly && !threadIdx.x) gen=++local->epoch[task];
        if constexpr (B==32)wide_tile<K>(x,w,tile,val);
        else if constexpr (K==2048 && B==1)moe_simt(x,w,tile,val);
        else if constexpr (K==2048 && B==8){
            int s=threadIdx.x/32;
            finish_moe_tile<3>(moe_fragment<3,44,8>(x,w,tile,s),threadIdx.x%32,s,B,frags,val);
        } else {
            int s=threadIdx.x/32;
            finish_moe_tile<2>(dense_fragment<(K<0?-K:K),B>(x+base*(K<0?-K:K),w,tile,s),threadIdx.x%32,s,B,frags,val);
        }
        // Runtime A/B in the same binary with exactly the same MMA tile.
        if(flags){
            TcMailbox *l=(TcMailbox*)local,*p=(TcMailbox*)peer;
            if(!owner){
                for(int i=threadIdx.x;i<B*16;i+=blockDim.x)
                    p->values[(base+i/16)*n+tile*16+i%16]=__bfloat16_as_ushort(val[i]);
                __threadfence_system();__syncthreads();
                if(!threadIdx.x)send_epoch(p->ready+task,gen);
            }
            if(!threadIdx.x)recv_epoch(l->ready+task,gen);
            __syncthreads();
            for(int i=threadIdx.x;i<B*16;i+=blockDim.x){
                int offset=(base+i/16)*n+tile*16+i%16;
                BF v=__ushort_as_bfloat16(reinterpret_cast<volatile unsigned short*>(l->values)[offset]);
                if(owner){
                    v=__float2bfloat16_rn(float(v)+float(val[i]));
                    p->values[offset]=__bfloat16_as_ushort(v);
                }
                y[offset]=v;
            }
            if(owner){
                __threadfence_system();__syncthreads();
                if(!threadIdx.x)send_epoch(p->ready+task,gen);
            }
            __syncthreads();
            continue;
        }
        int start=task*(B*8);
        auto words=reinterpret_cast<unsigned*>(val);
        if(!localOnly && !owner){
            for(int i=threadIdx.x;i<B*8;i+=blockDim.x)
                push(peer->words+start+i,gen,words[i]);
        }
        for(int i=threadIdx.x;i<B*8;i+=blockDim.x){
            unsigned v=words[i];
            if(!localOnly){
                unsigned r=poll(local->words+start+i,gen);
                if(owner){
                    union Packed { unsigned u; __nv_bfloat162 b; };
                    Packed left{v},right{r},sum{};
                    sum.b=__hadd2(left.b,right.b);
                    v=sum.u;
                    push(peer->words+start+i,gen,v);
                }else v=r;
            }
            reinterpret_cast<unsigned*>(y)[(base+i/8)*(n/2)+tile*8+i%8]=v;
        }
        __syncthreads();
    }
}
template<int K,int B,bool L>
int launch(void* x,void* w,void* y,int n,int b,void* local,void* peer,int rank,int flags,cudaStream_t stream){
    auto fn=tagged_o<K,B,L>;
    int threads=(K==2048 && B==1)?256:(K==2048 && B==8)?96:64;
    int active;
    auto code=cudaOccupancyMaxActiveBlocksPerMultiprocessor(&active,fn,threads,0);
    if(code!=cudaSuccess)return code;
    int grid=min(n/16*(b/B),active*96);
    void* args[]={&x,&w,&y,&n,&b,&local,&peer,&rank,&flags};
    return cudaLaunchCooperativeKernel((const void*)fn,grid,threads,args,0,stream);
}
extern "C" int review_o(void* x,void* w,void* y,int n,int k,int b,void* local,void* peer,int rank,int mode,cudaStream_t stream){
    // mode 0 local-only + SGLang all-reduce; 1 tagged; 2 tagged + reuse
    if((k==4096&&n==5120)||(k==2048&&n==2048)){
#define CALL(K,B) return mode==0?launch<K,B,true>(x,w,y,n,b,local,peer,rank,mode==3,stream):launch<K,B,false>(x,w,y,n,b,local,peer,rank,mode==3,stream)
        if(k==4096){
            if(b==1){CALL(4096,1);}
            if(b==32 && mode==2){CALL(4096,32);}
            if(b==8||b==32){CALL(4096,8);}
        }else{
            if(b==1){CALL(2048,1);}
            if(b==8){CALL(2048,8);}
            if(b==32 && mode==2){CALL(2048,32);}
            if(b==32){CALL(-2048,8);}
        }
    }
    return cudaErrorInvalidValue;
}
