extern "C" int make_B(void*,void*,int,int);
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
  if(i++%10==0){OK(nvmlDeviceGetTemperature(d,NVML_TEMPERATURE_GPU,&temp));OK(nvmlDeviceGetUtilizationRates(d,&u));
   OK(nvmlDeviceGetPerformanceState(d,&state)); OK(nvmlDeviceGetClockInfo(d,NVML_CLOCK_MEM,&mem));OK(nvmlDeviceGetEnforcedPowerLimit(d,&cap));}
  ll b=now(); fprintf(f,"%lld,%.1f,%u,%u,%u,%u,%llu,%u,%u,%d,%lld,%lld,%u\n",(a+b)/2,(b-a)*.001,p,s,g,mem,r,temp,u.gpu,(int)state,en?(ll)e:-1,vi?(ll)v.violationTime:-1,cap);
  if(i%40==1){collect(NVML_TOTAL_POWER_SAMPLES);collect(NVML_PROCESSOR_CLK_SAMPLES);}
  if(temp>=80){fprintf(stderr,"temperature stop\n");exit(2);} next+=2500000; if(next<b) next=b+2500000;
  timespec ts{next/1000000000LL,next%1000000000LL}; clock_nanosleep(CLOCK_MONOTONIC,TIMER_ABSTIME,&ts,nullptr);
 } collect(NVML_TOTAL_POWER_SAMPLES);fclose(buf);fclose(f);
}
int main(int argc,char**argv){
 if(argc!=2)return 1;
 OK(nvmlInit());
 nvmlDevice_t d;
 OK(nvmlDeviceGetHandleByUUID(argv[1],&d));
 std::thread t(sample,d);
 std::this_thread::sleep_for(10s);
 stop=true;
 t.join();
 OK(nvmlShutdown());
}
