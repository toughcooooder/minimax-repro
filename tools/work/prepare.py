"""Prepare the research helpers locally. Reads only the pinned input and the saved disassembly."""
import hashlib
import sys
from pathlib import Path

work = Path(__file__).resolve().parent
if len(sys.argv) != 2:
    raise SystemExit('Usage: python3 work/prepare.py PATH_TO_GSP')
raw = Path(sys.argv[1]).read_bytes()
if hashlib.sha256(raw).hexdigest() != 'e088d910e9c5efcc9d24a5a7fbe62cc37e440dfd696ff8541297a3d302f6edea':
    raise SystemExit('Unexpected GSP SHA-256')
(work / 'rm.elf').write_bytes(raw[0x40:0x40 + 0x17740c8])
(work / 'f').write_bytes((work.parents[1] / 'A800-DVFS-静态重建/证据/Falcon.asm').read_bytes())
