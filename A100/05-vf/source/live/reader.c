#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <fcntl.h>
#include <sys/ioctl.h>
#include <nvos.h>
#include <nv_escape.h>
#include <class/cl0080.h>
#include <class/cl2080.h>
#include <class/cl2080_notification.h>
#include <ctrl/ctrl2080/ctrl2080gpu.h>
#include <ctrl/ctrl2080/ctrl2080flcn.h>

static int fd;
static NvHandle client;

static NvHandle alloc_obj(NvHandle parent, NvU32 cls, void *params, NvU32 len) {
    NVOS21_PARAMETERS a = {.hRoot=client,.hObjectParent=parent,.hClass=cls,.pAllocParms=params,.paramsSize=len};
    if (ioctl(fd,_IOWR('F',NV_ESC_RM_ALLOC,NVOS21_PARAMETERS),&a)<0) {perror("RM allocation"); exit(1);}
    if (a.status) {fprintf(stderr,"class 0x%x: RM status 0x%x\n",cls,a.status);exit(1);}
    return a.hObjectNew;
}
static NvU32 query(NvHandle sub,NvU32 cmd,void *p,NvU32 len) {
    NVOS54_PARAMETERS a={.hClient=client,.hObject=sub,.cmd=cmd,.params=p,.paramsSize=len};
    if (ioctl(fd,_IOWR('F',NV_ESC_RM_CONTROL,NVOS54_PARAMETERS),&a)<0) {perror("RM control");exit(1);}
    return a.status;
}
#include <time.h>
#include <stdint.h>
#include <string.h>
#include <errno.h>
#include <signal.h>
#include <sys/prctl.h>
static volatile sig_atomic_t quit;
static void done(int sig){(void)sig;quit=1;}
#define INFO_SIZE 0x1b28
#define STATUS_SIZE 0x20d28
/* 550.90.07 x86_64, from the registered getter layouts. Caller-owned buffers. */
static unsigned char info[INFO_SIZE],status[STATUS_SIZE];
static uint32_t u32(unsigned char *p){uint32_t x;memcpy(&x,p,4);return x;}
static uint64_t now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return (uint64_t)t.tv_sec*1000000000+t.tv_nsec;}
static void save(const char *name,void *data,size_t len){
 FILE*f=fopen(name,"wbx");if(!f||fwrite(data,1,len,f)!=len||fclose(f)){perror(name);exit(5);}
}
int main(int argc,char **argv){
 if(argc<2 || (strcmp(argv[1],"0")&&strcmp(argv[1],"1")))return 2;
 int i=atoi(argv[1]);char path[64];
 FILE*v=fopen("/sys/module/nvidia/version","r"); if(!v||!fgets(path,sizeof path,v)||strncmp(path,"550.90.07",9))return 2;fclose(v);
 fd=open("/dev/nvidiactl",O_RDWR|O_CLOEXEC);
 snprintf(path,sizeof path,"/dev/nvidia%d",i);
 int gpu=open(path,O_RDWR|O_CLOEXEC);if(fd<0||gpu<0){perror("open");return 2;}
 client=alloc_obj(0,NV01_ROOT_CLIENT,NULL,0);
 NV0080_ALLOC_PARAMETERS d={.deviceId=i};
 NvHandle dev=alloc_obj(client,NV01_DEVICE_0,&d,sizeof(d));
 NV2080_ALLOC_PARAMETERS s={0};
 NvHandle sub=alloc_obj(dev,NV20_SUBDEVICE_0,&s,sizeof(s));
 NV2080_CTRL_GPU_GET_NAME_STRING_PARAMS n={0};
 NvU32 rc=query(sub,NV2080_CTRL_CMD_GPU_GET_NAME_STRING,&n,sizeof(n));
 printf("GPU %d name rc=%#x %.*s\n",i,rc,64,n.gpuNameString.ascii);
 if(rc||!strstr((char*)n.gpuNameString.ascii,"A100-SXM4-80GB"))return 2;
 uint64_t a=now();rc=query(sub,0x2080a618,info,sizeof info);
 printf("info rc=%#x version=%#x masks=%#x/%#x/%#x time_us=%.1f\n",rc,info[0],u32(info+4),u32(info+0x1654),u32(info+0x1afc),(now()-a)/1000.);
 if(rc)return 3;
 save("info.bin",info,sizeof info);
 if(argc!=3)return 0;
 int stream=!strcmp(argv[2],"stream");
 if(!stream && strcmp(argv[2],"status"))return 0;
 signal(SIGTERM,done);signal(SIGINT,done);
 prctl(PR_SET_PDEATHSIG,SIGTERM);
 FILE *records=stream?fopen("frames.bin","wbx"):NULL;
 if(stream&&!records)return 6;
 static unsigned char vf_info[0x8208],vf[0x84208],thinfo[0x410],th[0x18c];
 if((rc=query(sub,0x20809021,vf_info,sizeof vf_info)) || !u32(vf_info+4))return 10;
 if((rc=query(sub,0x2080853a,thinfo,sizeof thinfo)) || !(u32(thinfo+4)&1))return 11;
 save("vfinfo.bin",vf_info,sizeof vf_info);save("tempinfo.bin",thinfo,sizeof thinfo);
 FILE*points=fopen("vf.bin","wbx"),*therm=fopen("thermal.bin","wbx");
 if(!points||!therm)return 12;
 uint64_t last=0,tm[2];
 int count=0;
 const uint64_t limit=now()+60000000000ULL;
 do{
 memset(status,0,sizeof(status));
 if(info[0]!=0x30||!(u32(info+4)&4))return 4;
 memcpy(status+4,info+4,4);
 memcpy(status+0x1f8ec,info+0x1654,4);
 memcpy(status+0x20cf4,info+0x1afc,4);
 a=now();rc=query(sub,0x2080a619,status,sizeof status);
 uint64_t b=now();
 if(!stream||rc)fprintf(stderr,"status rc=%#x time_us=%.1f\n",rc,(b-a)/1000.);
 if(rc)return 4;
 if(!stream){save("status.bin",status,sizeof status);break;}
 if(u32(status+4)!=u32(info+4)||status[0x68]!=11||status[0x68+2*0xfc4]!=0)return 7;
 if(!count){puts("READY");fflush(stdout);}
 uint64_t timing[2]={a,b};
 if(fwrite(timing,sizeof timing,1,records)!=1||fwrite(status,sizeof status,1,records)!=1)return 8;
 memset(th,0,sizeof th);memcpy(th+4,thinfo+4,4);
 tm[0]=now();rc=query(sub,0x2080853b,th,sizeof th);tm[1]=now();
 if(rc || fwrite(tm,16,1,therm)!=1||fwrite(th,sizeof th,1,therm)!=1)return 13;
 if(b-last>=60000000){
  memset(vf,0,sizeof vf);
  memcpy(vf+4,vf_info+4,256);memcpy(vf+0x42108,vf_info+0x4108,256);
  tm[0]=now();rc=query(sub,0x20809022,vf,sizeof vf);tm[1]=now();
  if(rc || fwrite(tm,16,1,points)!=1||fwrite(vf,0x104+0x84*128,1,points)!=1)return 14;
  last=b;
 }
 count++;
 if(quit)break;
 usleep(2400);
 }while(!quit&&now()<limit);
 fclose(points);fclose(therm);if(stream){fclose(records);fprintf(stderr,"%d frames\n",count);}
 close(gpu);close(fd);
}
