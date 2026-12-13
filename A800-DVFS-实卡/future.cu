#include <cuda_runtime.h>
// 16 ordered tiles, different matrix fills from all prior tests
__global__ void prepare(unsigned short *dst,const unsigned short *src,int layout,int p){
 int i=blockIdx.x*blockDim.x+threadIdx.x;int row=i%8192,col=i/8192;
 int a=(layout==1?col:(layout==2?row:row+col));
 int tile=layout==0 ? col/512 : (a%4)*4+(a%16)/4;
 int within=layout==0 ? i%(1<<22) : layout==1 ? (col/16)*8192+row : col*512+row/16;
 dst[i]=tile<p?src[tile*(1<<22)+within]:0;
}
extern "C" int make_B(void* b,void* ref,int layout,int p){prepare<<<262144,256>>>((unsigned short*)b,(const unsigned short*)ref,layout,p);return (int)cudaGetLastError();}
