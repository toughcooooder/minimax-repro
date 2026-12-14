#!/bin/bash
set -eo pipefail
cd "$(dirname "$0")"
source env.sh
for model in "$@"; do
    python -u rolling.py "$model" 128 128 "local-$model" > "results/$model.log" 2>&1
done
