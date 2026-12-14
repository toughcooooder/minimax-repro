#!/bin/bash
set -eu
cd "$(dirname "$0")"
/usr/local/cuda/bin/nvcc -std=c++17 -O3 -arch=sm_80 -lineinfo --shared -Xcompiler=-fPIC fused.cu -o libpage21.build.so
mv libpage21.build.so libpage21.so
/usr/local/cuda/bin/nvcc -std=c++17 -O3 -arch=sm_80 -lineinfo --shared -Xcompiler=-fPIC tensorcore.cu -o libtensorcore.build.so
mv libtensorcore.build.so libtensorcore.so

/usr/local/cuda/bin/nvcc -DSPECIALIZE_DENSE -std=c++17 -O3 -arch=sm_80 -lineinfo --shared -Xcompiler=-fPIC tensorcore.cu -o libtensorcore_opt.build.so
mv libtensorcore_opt.build.so libtensorcore_opt.so
