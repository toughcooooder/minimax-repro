#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source env.sh
mkdir -p measurements
nvidia-smi --query-gpu=timestamp,index,power.draw,clocks.sm,memory.used,utilization.gpu --format=csv,nounits -lms 250 > measurements/gpu.csv &
sampler=$!
trap 'kill "$sampler" || true' EXIT
for kind in moe dense; do
    python -u experiment_sm80.py "$kind" "$@" | tee measurements/"$kind".txt
done
