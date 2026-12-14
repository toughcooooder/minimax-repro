#!/bin/bash
set -eu
cd "$(dirname "$0")"
s=/tmp/a100-pmu-iface-550/open-gpu-kernel-modules-550.90.07
gcc -Wall -O2 -I"$s/src/common/sdk/nvidia/inc" -I"$s/src/nvidia/arch/nvalloc/unix/include" -I"$s/kernel-open/common/inc" -I"$s/src/common/inc" equations.c -o equations
