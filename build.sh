#!/bin/bash
set -eu
cd "$(dirname "$0")"
inc=${CUTLASS_INCLUDE:-/data/wly/envs/sgl/lib/python3.11/site-packages/flashinfer/data/cutlass/include}
nvcc -std=c++17 -arch=sm_80 -O3 -lineinfo --expt-relaxed-constexpr -I"$inc" --shared -Xcompiler=-fPIC projections.cu -o projections.tmp.so
mv projections.tmp.so projections.so
