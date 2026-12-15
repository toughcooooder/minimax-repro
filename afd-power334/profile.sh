#!/bin/bash
set -eu
cd "$(dirname "$0")"
source env.sh
umask 077
d=$(mktemp -d /data/wly/afd-power.XXXXXXXX)
echo "$d"
test -z "$(nvidia-smi --query-compute-apps=pid --format=csv,noheader)"
env -i PATH="$PATH" HOME="$HOME" LANG=C.UTF-8 LD_LIBRARY_PATH="$LD_LIBRARY_PATH" CUDA_VISIBLE_DEVICES=0,1 OMP_NUM_THREADS=4 PYTHONDONTWRITEBYTECODE=1 HF_HUB_OFFLINE=1 VLLM_LOGGING_LEVEL=ERROR TMPDIR="$d" nsys profile --trace=cuda,nvtx --sample=none --cpuctxsw=none --cuda-graph-trace=node --capture-range=cudaProfilerApi --capture-range-end=repeat:3 --export=sqlite -o "$d/afd" python -u limit.py trace > "$d/log" 2>&1
python extract.py "$d"/afd*.sqlite
