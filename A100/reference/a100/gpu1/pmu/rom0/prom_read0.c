/* Read only the GA100 dedicated PROM aperture. No PCI, control or selector writes.
 * This program is hard bound to the one PCI function, offline file is exclusive.
 * Reference: 550.90.07 kernel_gsp_vbios_tu102.c, dev_ext_devices.h.
 */
#include <stdint.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <nvml.h>
#define GPU_PATH "/sys/bus/pci/devices/0000:00:08.0/"
#define REQUIRE(cond) do{ if(!(cond)){fprintf(stderr,"stop at line %d: %s\n",__LINE__,#cond);return 1;} }while(0)
enum {SIZE=0x100000, OFFSET=0x300000};
static int idle(nvmlDevice_t d){
  unsigned int n=0;nvmlUtilization_t u;
  return nvmlDeviceGetComputeRunningProcesses(d,&n,NULL)==NVML_SUCCESS && !n &&
    nvmlDeviceGetUtilizationRates(d,&u)==NVML_SUCCESS && !u.gpu;
}
static int attr(const char *s,unsigned expect){
  unsigned x; FILE*f=fopen(s,"r"); if(!f) return 0;
  int rc=fscanf(f,"%x",&x);fclose(f);return rc==1&&x==expect;
}
static int sig(uint32_t x){
  return (x&65535)==0xaa55 || (x&65535)==0x4e56 || (x&65535)==0xbb77;
}
int main(void){
  nvmlDevice_t d;nvmlPciInfo_t pci={0}; char v[96]; unsigned cap;
  REQUIRE(nvmlInit_v2()==NVML_SUCCESS);
  REQUIRE(nvmlDeviceGetHandleByIndex_v2(0,&d)==NVML_SUCCESS);
  REQUIRE(nvmlDeviceGetPciInfo(d,&pci)==NVML_SUCCESS && !strcmp(pci.busId,"00000000:00:08.0"));
  REQUIRE(nvmlDeviceGetVbiosVersion(d,v,sizeof v)==NVML_SUCCESS && !strcmp(v,"92.00.45.00.05"));
  REQUIRE(nvmlDeviceGetEnforcedPowerLimit(d,&cap)==NVML_SUCCESS && cap==400000);
  REQUIRE(attr(GPU_PATH "vendor",0x10de)&&attr(GPU_PATH "device",0x20b2)&&attr(GPU_PATH "subsystem_device",0x1463));
  REQUIRE(idle(d));
  int fd=open(GPU_PATH "resource0",O_RDONLY|O_CLOEXEC); if(fd<0){perror("read-only resource0");return 2;}
  struct stat st; REQUIRE(fstat(fd,&st)==0 && st.st_size>=OFFSET+SIZE);
  const volatile uint32_t*rom=mmap(NULL,SIZE,PROT_READ,MAP_SHARED,fd,OFFSET);
  if(rom==MAP_FAILED){perror("read-only PROM map");return 3;}
  close(fd);
  uint32_t word=rom[0];
  printf("PROM signature word 0x%08x\n",word);fflush(stdout);
  if(word!=0x4947564e && !sig(word)){fprintf(stderr,"No recognizable signature. Stopping after the first read.\n");return 4;}
  uint32_t *buf=calloc(SIZE/4,4);REQUIRE(buf);
  for(unsigned i=0;i<SIZE/4;i++){
    if(!(i%16384))REQUIRE(idle(d));
    buf[i]=rom[i];
  }
  REQUIRE(word==buf[0]);
  munmap((void*)rom,SIZE);
  REQUIRE(nvmlShutdown()==NVML_SUCCESS);
  FILE*output=fopen("prom-snapshot.bin","wbx");REQUIRE(output);
  REQUIRE(fwrite(buf,4,SIZE/4,output)==SIZE/4);
  REQUIRE(fclose(output)==0);free(buf);
  return 0;
}
