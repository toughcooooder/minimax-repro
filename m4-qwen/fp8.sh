#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
export CACHE_FORMAT=fp8_e5m2 RUN_ROOT=fp8 BATCHES=1,8,32 SHAPES=64x1,512x8,64x32 REPS=3 OUTPUT=32 PREFILL_FUSION=0
export GRAPH_MODES=native,matched,epilogue,q_fused,o_fused
./run.sh Qwen3-30B-A3B
./run.sh Qwen3-32B
