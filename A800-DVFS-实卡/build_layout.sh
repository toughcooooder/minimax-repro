set -eu
cuda=/usr/local/cuda
$cuda/bin/nvcc -arch=sm_80 -O2 -c mask.cu -o mask.o
g++ -std=c++17 -O2 -I$cuda/include layout.cpp mask.o -o layout_run -L$cuda/lib64 -Wl,-rpath,$cuda/lib64 -lcublas -lcudart -lnvidia-ml -lpthread
