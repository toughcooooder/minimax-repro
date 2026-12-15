#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source env.sh
compute-sanitizer --tool memcheck --kernel-name kns=project --error-exitcode 1 --print-limit 2 python -c 'from check import check,t
with t.inference_mode():
    for kind in ["moe","dense"]:
        rows=check(kind)
        for _ in range(4):
            r=next(rows)
            assert not any(r[k] for k in ["q","k","v","res","send"])
        del rows'
