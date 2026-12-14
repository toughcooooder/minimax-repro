#include <nvml.h>
#include <ctime>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <csignal>
#include <cstdint>
#include <algorithm>
#include <unistd.h>
using ll=long long;
static volatile sig_atomic_t stop=0;
static void done(int){stop=1;}
static ll clk(clockid_t c=CLOCK_MONOTONIC){timespec t;clock_gettime(c,&t);return ll(t.tv_sec)*1000000000+t.tv_nsec;}
#define CHECK(op) do{auto rc=(op);if(rc!=NVML_SUCCESS){fprintf(stderr,"%s: %s\n",#op,nvmlErrorString(rc));return 1;}}while(0)
int main(int argc,char**argv){
 if(argc!=2)return 1;
 signal(SIGINT,done);signal(SIGTERM,done);
 CHECK(nvmlInit_v2());nvmlDevice_t d;
 CHECK(nvmlDeviceGetHandleByUUID(getenv("CUDA_VISIBLE_DEVICES"),&d));
 nvmlPciInfo_t pci{};CHECK(nvmlDeviceGetPciInfo(d,&pci));if(strcmp(pci.busId,atoi(getenv("GPU_INDEX"))?"00000000:00:09.0":"00000000:00:08.0"))return 1;
 unsigned limit; CHECK(nvmlDeviceGetEnforcedPowerLimit(d,&limit));if(limit!=400000)return 1;
 FILE*n=fopen("nvml.csv","wx"),*p=fopen("power.csv","wx");if(!n||!p)return 1;
 fprintf(n,"mono_ns,begin_ns,end_ns,sm_MHz,reason_bits,temperature_C,limit_mW,power_violation_ns,energy_mJ\n");
 fprintf(p,"mono_ns,raw_us,watts,read_ns,offset_ns,dt_ms,history_n,proxy_error_sum_mW,proxy_raw_W,proxy_clipped_W\n");
 unsigned long long last=0;ll last_t=0,ring[43]={},sum=0;int ix=0,filled=0;unsigned temp=0;
 auto poll=[&](){
   nvmlSample_t points[1024];unsigned count=1024;nvmlValueType_t type;
   auto status=nvmlDeviceGetSamples(d,NVML_TOTAL_POWER_SAMPLES,last,&type,&count,points);
   if(status==NVML_ERROR_NOT_FOUND)return;
   if(status!=NVML_SUCCESS||type!=NVML_VALUE_TYPE_UNSIGNED_INT){fprintf(stderr,"No buffered power (%d)\n",status);exit(2);}
   ll a=clk(),real=clk(CLOCK_REALTIME),b=clk(),offset=real-(a+b)/2;
   for(unsigned i=0;i<count;i++){
      auto &x=points[i];if(x.timeStamp<=last)continue;
      ll t=ll(x.timeStamp)*1000-offset;double dt=last_t?(t-last_t)*1e-6:0;
      last=x.timeStamp;last_t=t;
      if(dt>45){ix=0;filled=0;sum=0;std::fill(ring,ring+43,0);}
      ll mw=x.sampleValue.uiVal;
      sum-=ring[ix];ring[ix]=mw-400000;sum+=ring[ix];ix=(ix+1)%43;filled=std::min(filled+1,43);
      fprintf(p,"%lld,%llu,%.3f,%lld,%lld,%.6f,%d,",t,x.timeStamp,mw*.001,b,offset,dt,filled);
      if(filled==43){ll raw=400000-sum/7;fprintf(p,"%lld,%.3f,%.3f\n",sum,raw*.001,std::clamp(raw,300000LL,412500LL)*.001);}
      else fprintf(p,",,\n");
   }
   fflush(p);
 };
 int owner=atoi(argv[1]); int i=0;ll prev=0;
 while(!stop){
    unsigned sm;unsigned long long reasons,energy;nvmlViolationTime_t vio{};
    ll a=clk();CHECK(nvmlDeviceGetClockInfo(d,NVML_CLOCK_SM,&sm));CHECK(nvmlDeviceGetCurrentClocksEventReasons(d,&reasons));ll b=clk();
    CHECK(nvmlDeviceGetViolationStatus(d,NVML_PERF_POLICY_POWER,&vio));CHECK(nvmlDeviceGetTotalEnergyConsumption(d,&energy));
    if(i++%5==0){
      CHECK(nvmlDeviceGetTemperature(d,NVML_TEMPERATURE_GPU,&temp));CHECK(nvmlDeviceGetEnforcedPowerLimit(d,&limit));
      unsigned cnt=32;nvmlProcessInfo_t ps[32];auto rc=nvmlDeviceGetComputeRunningProcesses(d,&cnt,ps);
      if(temp>=80||limit!=400000||rc!=NVML_SUCCESS||cnt>1||(cnt&&ps[0].pid!=(unsigned)owner)){fprintf(stderr,"contention or power/temp change\n");kill(owner,SIGTERM);return 3;}
    }
    fprintf(n,"%lld,%lld,%lld,%u,%llu,%u,%u,%llu,%llu\n",(a+b)/2,a,b,sm,reasons,temp,limit,vio.violationTime,energy);
    if(b-prev>=15000000){poll();prev=b;fflush(n);}
    if(i==1){puts("READY");fflush(stdout);}
    usleep(3500);
 }
 poll();fclose(p);fclose(n);nvmlShutdown();
}
