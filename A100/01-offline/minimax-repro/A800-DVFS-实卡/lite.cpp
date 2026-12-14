extern "C" void begin_timer(); extern "C" void end_timer(int);
#include <unistd.h>
#include <cuda_runtime.h>
#include <cublas_v2.h>
#include <nvml.h>
#include <atomic>
#include <thread>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <random>
#include <vector>
#include <ctime>
#define OK(x) do{int rc=(int)(x);if(rc){fprintf(stderr,"%s failed %d at %d\n",#x,rc,__LINE__); exit(1);}}while(0)
using namespace std::chrono_literals;
using ll=long long;
static ll now(){timespec t; clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec*1000000000LL+t.tv_nsec;}
static std::atomic<bool> stop(false);
void sample(nvmlDevice_t d){
 FILE*f=fopen("nvml.csv","w"); if(!f) exit(1);
 fprintf(f,"t_ns,span_us,power_mW,sm_MHz,graphics_MHz,mem_MHz,reasons,temp_C,util_pct,pstate,energy_mJ,power_violation_ns,limit_mW\n");
 FILE *buf=fopen("samples.csv","w");if(!buf)exit(1);
 fprintf(buf,"t_ns,raw_us,kind,value,read_ns,offset_ns\n");
 nvmlSample_t rows[1024];unsigned long long last[6]={};
 auto collect=[&](nvmlSamplingType_t kind){
  unsigned n=1024;nvmlValueType_t ty; auto rc=nvmlDeviceGetSamples(d,kind,last[kind],&ty,&n,rows);
  if(rc==NVML_ERROR_NOT_FOUND || rc==NVML_ERROR_NOT_SUPPORTED)return;
  OK(rc); if(ty!=NVML_VALUE_TYPE_UNSIGNED_INT)exit(4);
  timespec u;ll t0=now();clock_gettime(CLOCK_REALTIME,&u);ll t1=now();ll off=u.tv_sec*1000000000LL+u.tv_nsec-(t0+t1)/2;
  for(unsigned j=0;j<n;j++){
   auto &x=rows[j];fprintf(buf,"%lld,%llu,%d,%u,%lld,%lld\n",(ll)x.timeStamp*1000-off,x.timeStamp,(int)kind,x.sampleValue.uiVal,t1,off);
   if(x.timeStamp>last[kind])last[kind]=x.timeStamp;
  }
 };
 ll next=now(); int i=0; unsigned temp=0,mem=0,cap=0; nvmlUtilization_t u{}; nvmlPstates_t state{};
 while(!stop){
  unsigned p,g,s; unsigned long long r,e; nvmlViolationTime_t v{};
  ll a=now(); OK(nvmlDeviceGetPowerUsage(d,&p)); OK(nvmlDeviceGetClockInfo(d,NVML_CLOCK_SM,&s));
  OK(nvmlDeviceGetClockInfo(d,NVML_CLOCK_GRAPHICS,&g)); OK(nvmlDeviceGetCurrentClocksEventReasons(d,&r));
  bool en=nvmlDeviceGetTotalEnergyConsumption(d,&e)==NVML_SUCCESS;
  bool vi=nvmlDeviceGetViolationStatus(d,NVML_PERF_POLICY_POWER,&v)==NVML_SUCCESS;
  if(i++%3==0){OK(nvmlDeviceGetTemperature(d,NVML_TEMPERATURE_GPU,&temp));OK(nvmlDeviceGetUtilizationRates(d,&u));
   OK(nvmlDeviceGetPerformanceState(d,&state)); OK(nvmlDeviceGetClockInfo(d,NVML_CLOCK_MEM,&mem));OK(nvmlDeviceGetEnforcedPowerLimit(d,&cap));}
  ll b=now(); fprintf(f,"%lld,%.1f,%u,%u,%u,%u,%llu,%u,%u,%d,%lld,%lld,%u\n",(a+b)/2,(b-a)*.001,p,s,g,mem,r,temp,u.gpu,(int)state,en?(ll)e:-1,vi?(ll)v.violationTime:-1,cap);
  if(i%8==1){collect(NVML_TOTAL_POWER_SAMPLES);collect(NVML_PROCESSOR_CLK_SAMPLES);}
  if(temp>=80){fprintf(stderr,"temperature stop\n");exit(2);} next+=25000000; if(next<b) next=b+25000000;
  timespec ts{next/1000000000LL,next%1000000000LL}; clock_nanosleep(CLOCK_MONOTONIC,TIMER_ABSTIME,&ts,nullptr);
 } collect(NVML_TOTAL_POWER_SAMPLES);fclose(buf);fclose(f);
}
int main(){
 constexpr int n=8192,k=4; constexpr size_t size=size_t(n)*n*sizeof(unsigned short);
 const char*id=getenv("CUDA_VISIBLE_DEVICES"); if(!id||strncmp(id,"GPU-",4))return 2;
 OK(nvmlInit());nvmlDevice_t d; OK(nvmlDeviceGetHandleByUUID(id,&d));
 nvmlUtilization_t util; OK(nvmlDeviceGetUtilizationRates(d,&util));unsigned count=0;
 if(util.gpu||nvmlDeviceGetComputeRunningProcesses(d,&count,nullptr)!=NVML_SUCCESS||count){fprintf(stderr,"GPU busy\n");return 2;}
 OK(cudaSetDevice(0));char bus[32]; OK(cudaDeviceGetPCIBusId(bus,sizeof(bus),0));nvmlDevice_t check;OK(nvmlDeviceGetHandleByPciBusId(bus,&check));if(d!=check)return 3;
 cublasHandle_t h;OK(cublasCreate(&h)); int ver;OK(cublasGetVersion(h,&ver));printf("bus %s, cuBLAS %d\n",bus,ver);
 void *A,*B,*C;OK(cudaMalloc(&A,size));OK(cudaMalloc(&B,size));OK(cudaMalloc(&C,size));
 std::mt19937 rng(1213);std::uniform_real_distribution<float> dist(-1,1);
 std::vector<unsigned short> x(size/2); for(auto ptr:{A,B}){for(auto &y:x){float z=dist(rng);unsigned w;memcpy(&w,&z,4);y=(w+0x7fff+((w>>16)&1))>>16;} OK(cudaMemcpy(ptr,x.data(),size,cudaMemcpyHostToDevice));}
 float alpha=1,beta=0;auto run=[&]{OK(cublasGemmEx(h,CUBLAS_OP_N,CUBLAS_OP_N,n,n,n,&alpha,A,CUDA_R_16BF,n,B,CUDA_R_16BF,n,&beta,C,CUDA_R_16BF,n,CUBLAS_COMPUTE_32F,CUBLAS_GEMM_DEFAULT_TENSOR_OP));};
 void* ref;OK(cudaMalloc(&ref,size));OK(cudaMemcpy(ref,B,size,cudaMemcpyDeviceToDevice));
 for(int i=0;i<6;i++)run();OK(cudaDeviceSynchronize());
 FILE*ph=fopen("phase.csv","w");if(!ph)return 1;
 fprintf(ph,"round,ratio,start_ns,end_ns,gemms\n");
 std::thread t(sample,d);
 int ratio;double seconds;int round=0;
 while(scanf("%d%lf",&ratio,&seconds)==2){
   if(ratio>100||ratio< -1||seconds<0||seconds>10)return 7;
   if(ratio>=0){size_t bytes=(size/200)*2*ratio;if(ratio==100)bytes=size;OK(cudaMemcpy(B,ref,size,cudaMemcpyDeviceToDevice)); if(bytes<size) OK(cudaMemset((char*)B+bytes,0,size-bytes)); OK(cudaDeviceSynchronize());}
   if(ratio>=0)begin_timer();ll start=now();int ncall=0;ll next=start+180000000;
   while(now()-start<seconds*1e9){
     if(ratio<0)std::this_thread::sleep_for(3ms);else{for(int u=0;u<4;u++)run();OK(cudaStreamSynchronize(0));ncall+=4;}
     if(now()>next){unsigned cnt=8;nvmlProcessInfo_t ps[8];auto rc=nvmlDeviceGetComputeRunningProcesses(d,&cnt,ps); if(rc!=NVML_SUCCESS||cnt>1||(cnt&&ps[0].pid!=(unsigned)getpid())){fprintf(stderr,"contention detected\n");exit(5);}next=now()+250000000;}
   }
   ll end=now();if(ratio>=0)end_timer(round+1);fprintf(ph,"%d,%d,%lld,%lld,%d\n",++round,ratio,start,end,ncall);fflush(ph);printf("%d: %d%% %.4fs %d GEMMs\n",round,ratio,(end-start)/1.e9,ncall);fflush(stdout);
 }
 stop=true;t.join();fclose(ph);OK(cublasDestroy(h));for(auto p:{A,B,C,ref})OK(cudaFree(p));OK(nvmlShutdown());
}
