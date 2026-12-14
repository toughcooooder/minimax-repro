#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source /data/wly/astra/envs/activate.sh
python analyze.py results
python analyze.py fp8
python audit.py
python plot.py
python report.py
python dashboard.py
mkdir -p /mnt/data
cp report.html /mnt/data/Qwen3-A100.html
cp latency.png /mnt/data/Qwen3-latency.png
cp results/summary.csv /mnt/data/Qwen3-BF16.csv
cp fp8/summary.csv /mnt/data/Qwen3-FP8-KV.csv
zip -q -r /mnt/data/Qwen3-M4-reproduction.zip *.py *.sh *.json *.md *.cu *.html *.png probe.log results fp8
unzip -tq /mnt/data/Qwen3-M4-reproduction.zip
