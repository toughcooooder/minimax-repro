set -eu
cuda=/usr/local/cuda
$cuda/bin/nvcc -arch=sm_80 -O2 -c future.cu -o future.o
g++ -std=c++17 -O2 -I$cuda/include future.cpp future.o -o future_run -L$cuda/lib64 -Wl,-rpath,$cuda/lib64 -lcublas -lcudart -lnvidia-ml -lpthread
