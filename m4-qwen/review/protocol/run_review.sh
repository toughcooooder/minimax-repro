#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
export BATCHES=1,8,32 PREFILL_FUSION=0 SHAPES=64x1,64x8,64x32 OUTPUT=32 REPS=4
for model in Qwen3-32B Qwen3-30B-A3B; do
    bash run.sh "$model"
done
