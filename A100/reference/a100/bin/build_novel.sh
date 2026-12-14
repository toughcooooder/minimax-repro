set -eu
cuda=/usr/local/cuda
$cuda/bin/nvcc -arch=sm_80 -O2 -c novel.cu -o novel.o
g++ -std=c++17 -O2 -I$cuda/include layout.cpp novel.o -o novel_run -L$cuda/lib64 -Wl,-rpath,$cuda/lib64 -lcublas -lcudart -lnvidia-ml -lpthread
