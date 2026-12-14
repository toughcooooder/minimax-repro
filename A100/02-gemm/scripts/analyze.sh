#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$PWD/../../../.venv/bin:$PATH" PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 MPLCONFIGDIR="$PWD/../../../.mpl" CUDA_VISIBLE_DEVICES=''
unset PYTHONOPTIMIZE
python verify.py
python forecast.py
python timing_compare.py
python sampling.py
if test -s poll_control/SHA256SUMS; then
    (cd poll_control && sha256sum --quiet -c SHA256SUMS)
    python poll_control.py
fi
python rom_verify.py
(cd window && sha256sum -c SHA256SUMS --quiet && sha256sum -c frozen.sha256 --quiet)
python window_check.py
python visual.py
