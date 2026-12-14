#include <cuda_runtime.h>
// permutation of the same quantized B; first p eighths retained; p in {3,5}
__global__ void perm(unsigned short *dst,const unsigned short *src,int layout,int p){
 int i=blockIdx.x*blockDim.x+threadIdx.x;int row=i%8192,col=i/8192;
 int tile=layout==0 ? col/1024 : layout==1 ? (col%4)*2+(col%8)/4 : layout==2 ? (row%4)*2+(row%8)/4 : ((row+col)%4)*2+((row+col)%8)/4;
 int within=layout==0 ? i%(1<<23) : layout==1 ? (col/8)*8192+row : col*1024+row/8;
 dst[i]=tile<p?src[tile*(1<<23)+within]:0;
}
extern "C" int make_B(void* b,void* ref,int layout,int p){perm<<<262144,256>>>((unsigned short*)b,(const unsigned short*)ref,layout,(p==37?3:5));return (int)cudaGetLastError();}
