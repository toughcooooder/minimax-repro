"""Verify the published inputs before refitting. No GPU or third-party libraries needed."""
import csv
import hashlib
from pathlib import Path

root = Path(__file__).resolve().parents[1]
gpu = root / 'A800-DVFS-实卡'
board = root / 'A800-DVFS-静态重建/板级追溯'

def check(path, expected):
    if hashlib.sha256(path.read_bytes()).hexdigest() != expected:
        raise SystemExit(f'Checksum failed: {path.relative_to(root)}')

with (board / '输入散列.csv').open(encoding='utf-8') as file:
    sources = list(csv.DictReader(file))
for row in sources:
    check(root / row['source'], row['sha256'])
raw = set()
for name in ('最终复核.txt', '前瞻结束.txt', '前瞻验证前.sha256'):
    for line in (gpu / '证据' / name).read_text(encoding='utf-8').splitlines():
        if line.endswith('.csv') or name.endswith('.sha256'):
            digest, path = line.split()
            check(gpu / path, digest)
            if path.endswith('.csv'):
                raw.add(path)
if len(sources) != 14 or len(raw) != 41:
    raise SystemExit('Missing inputs')
print('OK: 14 board inputs, 41 recording CSVs, prelaunch checksums')
