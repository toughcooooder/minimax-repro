#include <cuda_runtime.h>
#include <stdint.h>
// For p in {25,50,75} each layout keeps the same number of B elements.
__global__ void keep(unsigned short *dst,const unsigned short *src,int layout,int p){
 int i=blockIdx.x*blockDim.x+threadIdx.x;int row=i%8192,col=i/8192;
 int code=layout==0?col/2048:layout==1?col%4:layout==2?row%4:(row+col)%4;
 dst[i]=code<p?src[i]:0;
}
extern "C" int make_B(void* b,void* ref,int layout,int p){keep<<<262144,256>>>((unsigned short*)b,(const unsigned short*)ref,layout,p/25);return (int)cudaGetLastError();}
