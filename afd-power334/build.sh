#!/bin/bash
set -eu
cd "$(dirname "$0")"
cublas=/root/.conda/envs/swe/lib/python3.11/site-packages/nvidia/cublas
g++ -std=c++17 -O2 -shared -fPIC -I"$cublas/include" -I/usr/local/cuda/include lt.cc -L"$cublas/lib" -Wl,-rpath,"$cublas/lib" -l:libcublasLt.so.12 -o libprojection_lt.so
