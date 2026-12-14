#!/bin/bash
set -eu -o pipefail
cd "$(dirname "$0")"
export CUDA_VISIBLE_DEVICES='' PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 MPLCONFIGDIR="$PWD/../.mpl" PATH="$PWD/../.venv/bin:$PATH"
unset PYTHONOPTIMIZE
python -c 'assert __debug__'
python evidence.py
python compare_math.py
python -m unittest discover -s tests -v
python phase.py
python plot.py
python - <<'PY'
import csv
from pathlib import Path
def read(path):return list(csv.DictReader(Path(path).open()))
assert len(read('evidence/host.csv'))==18
x=read('evidence/cross.csv')
assert len(x)==17 and sum(int(q['instructions']) for q in x)==613 and all(int(q['unclassified'])==0 for q in x)
a,b=(row for row in read('timing/summary.csv') if row['side']=='all')
assert (a['events'],a['in_1_7'],b['events'],b['in_1_7'])==('96','96','89','73')
assert len(read('timing/sensitivity.csv'))==24
print('All offline checks passed')
PY
