#!/bin/bash
set -eu
cd "$(dirname "$0")"
source env.sh
# Use a fresh copy for GPU runs. Keep prior.json, which records earlier output hashes.
for tag in pre-dense pre-moe decode-dense decode-moe tune-dense tune-moe resource-dense partial-dense;do
 test ! -e "data/$tag" || { echo "Existing run in data/$tag";exit 1; }
done
bash build.sh
for kind in moe dense; do
 python -u tune.py "$kind"
 python -u decode.py "$kind"
 if [ "$kind" = dense ];then AFD_COMPACT=1 python -u pre.py "$kind";else python -u pre.py "$kind";fi
done
python -u limit.py
python -u limit.py partial
python analyze.py
