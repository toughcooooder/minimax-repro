"""Verify release inputs and rerun the five offline checks without touching the GPU."""
import csv
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

import numpy as np

root = Path(__file__).resolve().parent
if not __debug__:
    sys.exit("Run with Python assertions enabled")

def run(folder, *args):
    env = dict(os.environ, CUDA_VISIBLE_DEVICES="", OPENBLAS_NUM_THREADS="1",
               PYTHONDONTWRITEBYTECODE="1")
    result = subprocess.run([sys.executable, "-B", *args], cwd=folder, env=env,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if result.returncode:
        sys.exit(result.stdout)

def check_files(folder):
    manifest = folder / ("checksums.txt" if folder.name == "01-offline" else "SHA256SUMS")
    for line in manifest.read_text().splitlines():
        digest, rel = line.split(maxsplit=1)
        assert hashlib.sha256((folder / rel).read_bytes()).hexdigest() == digest, rel

def gemm(folder):
    raw = folder / "raw"
    assert len(list(raw.glob("*/*.csv"))) == 41
    def data(group, name):
        return np.loadtxt(raw / group / (name + ".csv"), delimiter=",", skiprows=1)
    assert sum(int(data(p.name, "phase")[:,4].sum()) for p in raw.iterdir() if p.is_dir()) == 151126
    coeff = json.loads((folder / "coeff.json").read_text())
    n = data("prospective", "nvml")
    errors = []
    for j, parts, start, end, count, k, temp in data("prospective", "phase"):
        if parts < 0:
            continue
        k = int(k)
        pred = coeff[k] + coeff[4+k]*(parts/16-.5) + coeff[8]*(temp-55)
        observed = n[(n[:,0] >= end-2e9) & (n[:,0] < end-5e7),3].mean()
        errors.append(abs(pred-observed))
    assert len(errors) == 16 and abs(np.mean(errors)-2.28703920735) < 1e-7

with tempfile.TemporaryDirectory(prefix="ga100-") as tmp:
    for stage in ("01-offline","02-gemm","03-prefill","04-pmu","05-vf"):
        folder = Path(tmp) / stage
        shutil.copytree(root / stage, folder)
        check_files(folder)
        if stage == "01-offline":
            for script in ("compare_math.py","phase.py"):
                run(folder / "offline", script)
            run(folder / "offline", "-m", "unittest", "discover", "-s", "tests")
            assert len((folder / "offline/timing/events.csv").read_text().splitlines()) == 186
        elif stage == "02-gemm":
            gemm(folder)
        elif stage == "03-prefill":
            run(folder, "analyze.py")
            assert len((folder / "analysis/drops.csv").read_text().splitlines()) == 99
        elif stage == "04-pmu":
            run(folder, "verify_live.py")
            totals = json.loads((folder / "verified/summary.json").read_text())
            assert sum(q["lag43_matches"] for q in totals) == 1018
        else:
            run(folder, "replay.py", "main", "holdout")
            run(folder, "diagnose.py")
            run(folder, "summary.py")
            with (folder / "output/checks.csv").open() as f:
                counts = [r for r in csv.DictReader(f) if r["metric"] == "candidate_MHz"]
            assert sum(int(r["exact"]) for r in counts) == 2041
            assert sum(int(r["n"]) for r in counts) == 2046
        print(stage, "OK", flush=True)
