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
 static unsigned char vf[0x8208],th[0x708],td[0x80c];
 rc=query(sub,0x20809021,vf,sizeof vf);
 printf("vf info rc=%#x\n",rc);if(!rc)save("vfinfo.bin",vf,sizeof vf);
 rc=query(sub,0x2080b205,th,sizeof th);
 printf("thermal channel info rc=%#x\n",rc);if(!rc)save("thinfo.bin",th,sizeof th);
 rc=query(sub,0x2080b201,td,sizeof td);
 printf("thermal device info rc=%#x\n",rc);if(!rc)save("tdinfo.bin",td,sizeof td);
 close(gpu);close(fd);
}
