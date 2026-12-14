#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p bin
cp ../minimax-repro/A800-DVFS-实卡/{*.cu,*.cpp,build*.sh,*.plan} bin/
cd bin
for file in build*.sh; do bash "$file"; done
# Reuse the repository's NVML sampler with no CUDA initialization or computation.
sed '/^int main()/,$d' future.cpp > passive.cpp
cat >> passive.cpp <<'CPP'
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
CPP
g++ -std=c++17 -O2 -I/usr/local/cuda/include passive.cpp -o passive -lnvidia-ml -lpthread
