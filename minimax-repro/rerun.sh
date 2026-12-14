#!/bin/bash
# Run from /mnt/ssd1/wly/<project> on the original two-GPU host.
set -euo pipefail
cd "$(dirname "$0")"
# Preserve earlier results. Replays write to a fresh sibling under wly.
job=$(mktemp -d ../afd333-replay-XXXXXX)
echo "replay path: $(realpath "$job")"
cp ./*.py run.sh "$job/"
cd "$job"
bash run.sh smoke.py
bash run.sh trygraph.py
bash run.sh rolling.py moe 128 128 gen-moe
bash run.sh rolling.py dense 128 128 gen-dense
bash run.sh rolling.py moe 128 2048 gen-moe-2048 --packed
bash run.sh rolling.py dense 128 512 gen-dense-512 --packed
bash run.sh experiment.py moe 128 128 moe128x128
bash run.sh experiment.py moe 128 1024 moe128x1024
bash run.sh experiment.py dense 128 128 dense128x128
bash run.sh stages.py moe
bash run.sh stages.py dense
python3 summarize.py
