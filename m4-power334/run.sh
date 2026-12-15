#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source /data/wly/astra/envs/activate.sh
export RESULT_ROOT="$PWD/${3:-results}" OMP_NUM_THREADS=2 BOARD=$1 CUDA_VISIBLE_DEVICES=$1
if [[ "$1" == 0 ]]; then export MODEL=Qwen3-32B; elif [[ "$1" == 1 ]]; then export MODEL=Qwen3-30B-A3B; else exit 2; fi
mkdir -p "$RESULT_ROOT/$MODEL"
test -z "$(nvidia-smi -i "$BOARD" --query-compute-apps=pid --format=csv,noheader)"
test ! -e "$RESULT_ROOT/$MODEL/$2.log"
exec python -u "$2.py" > "$RESULT_ROOT/$MODEL/$2.log" 2>&1
