#include <cuda_runtime.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>
struct Pt { unsigned long long ns,cycles; unsigned sm; };
__device__ __forceinline__ unsigned long long timer(){unsigned long long v;asm volatile("mov.u64 %0, %%globaltimer;":"=l"(v));return v;}
__global__ void measure(Pt *p,int n){if(threadIdx.x)return;auto next=timer();for(int i=0;i<n;i++){while(timer()<next)__nanosleep(1000);unsigned sm;asm volatile("mov.u32 %0, %%smid;":"=r"(sm));unsigned long long c=clock64();auto t=timer();p[i]={t,c,sm};next=t+500000;}}
#define C(x) do{auto code=(x);if(code!=cudaSuccess){fprintf(stderr,"CUDA %s\n",cudaGetErrorString(code));exit(2);}}while(0)
static long long stamp(){timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec*1000000000LL+t.tv_nsec;}
static cudaStream_t stream;static Pt*dev;static FILE*fp;static long long t0;static const int N=1401;
extern "C" void begin_timer(){if(!fp){fp=fopen("cycles.csv","w");if(!fp)exit(1);fprintf(fp,"phase,i,launch_ns,device_ns,cycles,smid\n");C(cudaMalloc(&dev,sizeof(Pt)*N));C(cudaStreamCreateWithFlags(&stream,cudaStreamNonBlocking));measure<<<1,32,0,stream>>>(dev,4);C(cudaStreamSynchronize(stream));}t0=stamp();measure<<<1,32,0,stream>>>(dev,N);C(cudaGetLastError());}
extern "C" void end_timer(int r){Pt h[N];C(cudaStreamSynchronize(stream));C(cudaMemcpy(h,dev,sizeof(h),cudaMemcpyDeviceToHost));for(int i=0;i<N;i++)fprintf(fp,"%d,%d,%lld,%llu,%llu,%u\n",r,i,t0,h[i].ns,h[i].cycles,h[i].sm);fflush(fp);}
