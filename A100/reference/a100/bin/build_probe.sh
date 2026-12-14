set -eu
cuda=/usr/local/cuda
$cuda/bin/nvcc -arch=sm_80 -O2 -c timer.cu -o timer.o
g++ -std=c++17 -O2 -I$cuda/include probed.cpp timer.o -o probed -L$cuda/lib64 -Wl,-rpath,$cuda/lib64 -lcublas -lcudart -lnvidia-ml -lpthread
