#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
export PY="${PY:-python3}" PYTHONDONTWRITEBYTECODE=1
"$PY" -c 'import sys; sys.exit(0 if __debug__ else "Enable Python assertions for this workflow")'
"$PY" tools/check_release.py
"$PY" A800-DVFS-静态重建/板级追溯/verify.py
"$PY" A800-DVFS-静态重建/板级追溯/observations.py
"$PY" A800-DVFS-静态重建/render.py
# Score once with the original frozen coefficients before running schedule.py --fit.
"$PY" A800-DVFS-实卡/future_score.py
bash A800-DVFS-实卡/run_analysis.sh
