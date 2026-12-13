set -eu
cuda=/usr/local/cuda
g++ -std=c++17 -O2 -I$cuda/include load.cpp -o load -L$cuda/lib64 -Wl,-rpath,$cuda/lib64 -lcublas -lcudart -lnvidia-ml -lpthread
