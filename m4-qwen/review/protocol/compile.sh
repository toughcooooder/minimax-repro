#!/bin/bash
set -eu
cd "$(dirname "$0")"
nvcc -std=c++17 -arch=sm_80 -O3 --shared -lineinfo -Xcompiler=-fPIC tagged.cu -o libtagged.so
