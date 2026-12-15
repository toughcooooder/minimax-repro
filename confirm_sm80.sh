#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source env.sh
mkdir -p measurements/repeat
for kind in moe dense; do
    python -u experiment_sm80.py "$kind" --cases 128x128 --modes base both o qkv \
        --complete 2 --trials 2 --dest measurements/repeat | tee "measurements/repeat/$kind.txt"
done
