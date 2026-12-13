set -eu
cd "$(dirname "$0")"
PY=${PY:-python3}
export PYTHONDONTWRITEBYTECODE=1
for script in fit gaps transitions timing vfpoints layout_compare report_perm report_novel compare_more validate draw; do
  "$PY" "$script.py"
done
"$PY" predict.py mid crosscheck
"$PY" schedule.py --fit
"$PY" future_score.py
"$PY" metadata.py
