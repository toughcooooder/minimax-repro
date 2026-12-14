#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source /data/wly/astra/envs/activate.sh
export PYTHONPATH="$PWD${PYTHONPATH:+:$PYTHONPATH}" CUDA_VISIBLE_DEVICES=0,1 OMP_NUM_THREADS=2
export MODEL="$1" RUN_DIR="$PWD/${RUN_ROOT:-results}/$1"
mkdir -p "$RUN_DIR"
test ! -s "$RUN_DIR/trials.jsonl"
python -u measure.py >"$RUN_DIR/measure.log" 2>&1
