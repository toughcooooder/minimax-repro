#!/bin/bash
set -eu
umask 077
d=$(mktemp -d /data/wly/m4-clock.XXXXXXXX)
echo "$d"
export TMPDIR="$d"
env -i PATH="$PATH" LANG=C.UTF-8 HOME="$HOME" TMPDIR="$d" nsys profile --gpu-metrics-device="$1" --gpu-metrics-set=ga100 --gpu-metrics-frequency=2500 --sample=none --cpuctxsw=none --trace=nvtx --export=sqlite -o "$d/clock" python -u anchor.py "$2" >"$d/clock.log" 2>&1
