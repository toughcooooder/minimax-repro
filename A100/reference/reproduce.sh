#!/usr/bin/env bash
set -euo pipefail
umask 077
cd "$(dirname "$0")"
base="$PWD"
commit=3b7cea58aeaa671e0aff48c47db57d77688dad12
export PY="$base/.venv/bin/python" PATH="$base/.venv/bin:$PATH" CJK_FONT="$base/inputs/NotoSansCJKsc-Regular.otf" MPLCONFIGDIR="$base/.mpl" OPENBLAS_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
test -x "$PY" && test -s "$CJK_FONT"
test "$(git -C minimax-repro rev-parse HEAD)" = "$commit"
echo 'e088d910e9c5efcc9d24a5a7fbe62cc37e440dfd696ff8541297a3d302f6edea  inputs/gsp_tu10x.bin' | sha256sum -c -
mkdir -p runs
dest=$(mktemp -d "$base/runs/$(date +%Y%m%d-%H%M%S)-XXXXXX")
echo "Output $dest"
git -C minimax-repro archive "$commit" | tar -xf - -C "$dest"
cd "$dest"
sha256sum -c SHA256SUMS >release.log
sh tools/offline.sh >offline.log 2>&1
grep -E '^(OK:|offline layout|434 unique|new 16|41 matching)' offline.log
"$PY" "$base/verify.py" "$dest" | tee compare.log
for layout in contiguous diagonal; do "$PY" A800-DVFS-实卡/schedule.py --layout "$layout" --fraction 0.50 --temp 60; done
cmake -S tools/envy-standalone -B tools/build >cmake.log
cmake --build tools/build -j 3 >>cmake.log
dir=A800-DVFS-静态重建
"$PY" "$dir/reconstruct.py" "$base/inputs/gsp_tu10x.bin" >rebuild.log
"$PY" "$dir/板级追溯/trace.py" "$base/inputs/gsp_tu10x.bin" >>rebuild.log
"$PY" "$dir/render.py" | tee -a rebuild.log
grep -E 'A800-DVFS-静态重建/.*(\.asm|字节核验.txt)$' SHA256SUMS >static.sha256
test "$(wc -l <static.sha256)" = 6
sha256sum -c static.sha256
echo "Verified $dest"
