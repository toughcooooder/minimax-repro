#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source env.sh
mkdir -p measurements/profiles
for kind in moe dense; do
    file=measurements/profiles/$kind
    nsys profile --sample=none --cpuctxsw=none --trace=cuda,nvtx --cuda-graph-trace=node \
        --capture-range=cudaProfilerApi --capture-range-end=stop --force-overwrite=true \
        -o "$file" python trace_sm80.py "$kind"
    nsys export -t sqlite --force-overwrite=true -o "$file.sqlite" "$file.nsys-rep"
done
