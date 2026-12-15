"""Recompute metrics and verify the per-step tokens stored with each trial."""

import argparse
import csv
import gzip
import json
import math
from pathlib import Path
from statistics import median

DATA = Path("measurements")
MODES = ("base", "qkv", "o", "both")
SCHEDULES = ("A2F2", "A4F2")


def read(f):
    return json.load(gzip.open(f, "rt"))


def export(rows, path):
    with path.open("w", newline="") as fp:
        w = csv.DictWriter(fp, fieldnames=list(rows[0]), lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def compare(records, prior=None):
    base = {}
    for r in records:
        name = r["schedule"]
        kind = r["kind"]
        B, L, S = (r[k] for k in ("batch", "length", "steps"))
        assert r["layers"] == (48 if kind == "moe" else 64)
        assert len(r["tokens"]) == S and all(len(step) == B for step in r["tokens"])
        if r["mode"] == "base":
            base[name] = r
            if prior is not None and (B, L, S) == (128, 128, 24):
                old = json.loads((prior / f"local-{kind}.json").read_text())
                prev = next(row for row in old["rows"] if row["name"] == name + "-bf16")
                assert r["tokens"] == prev["tokens"], (kind, name, "historical baseline")
        same = [[a == b for a, b in zip(x, y)] for x, y in zip(r["tokens"], base[name]["tokens"])]
        assert sum(map(sum, same)) == r["exact"] and sum(map(all, zip(*same))) == r["exact_seq"]
        assert r["total"] == S * B
        trials = r["timings"]
        ms = [sum(z["step_ms"]) for z in trials]
        assert all(len(z["step_ms"]) == S for z in trials)
        assert math.isclose(B * S * 1000 / median(ms), r["tps"])
        full = [z for z in trials if "e2e_ms" in z]
        for z in full:
            assert abs(z["prefill_ms"] + sum(z["step_ms"]) - z["e2e_ms"]) < 0.3

        def med(key):
            return median(z[key] for z in full)

        p = med("prefill_ms")
        e = med("e2e_ms")
        ref = base[name]

        def change(key, value):
            b = median(z[key] for z in ref["timings"] if key in z)
            return round(100 * (1 - value / b), 4)

        yield dict(
            kind=kind,
            batch=B,
            length=L,
            steps=S,
            schedule=name,
            mode=r["mode"],
            prefill_ms=round(p, 3),
            prefill_saving_pct=change("prefill_ms", p),
            decode_tps=round(r["tps"], 3),
            decode_gain_pct=round(100 * (r["tps"] / ref["tps"] - 1), 4),
            decode_step_ms=round(median(ms) / S, 4),
            decode_min_tps=round(B * S * 1000 / max(ms), 2),
            decode_max_tps=round(B * S * 1000 / min(ms), 2),
            e2e_ms=round(e, 3),
            e2e_min_ms=round(min(z["e2e_ms"] for z in full), 3),
            e2e_max_ms=round(max(z["e2e_ms"] for z in full), 3),
            e2e_prefill_ms=round(min(full, key=lambda v: abs(v["e2e_ms"] - e))["prefill_ms"], 3),
            e2e_saving_pct=change("e2e_ms", e),
            wall_ms=round(med("wall_ms"), 3),
            complete_runs=len(full),
            decode_runs=len(trials),
            exact_tokens=r["exact"],
            tokens=S * B,
            exact_sequences=r["exact_seq"],
        )


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--prior", type=Path)
    ap.add_argument("--partial", action="store_true")
    ap.add_argument("--dir", type=Path, default=DATA)
    opts = ap.parse_args()
    root = opts.dir
    results = []
    for f in sorted(root.glob("*.json.gz")):
        records = read(f)
        if not opts.partial:
            assert [(r["mode"], r["schedule"]) for r in records] == [
                (m, s) for m in MODES for s in SCHEDULES
            ]
        repeat = root / "repeat" / f.name
        if repeat.exists():
            follow = read(repeat)
            if not opts.partial:
                assert len(follow) == len(records)
            for group in (records, follow):
                list(compare(group, opts.prior))
            for r in records:
                match = [
                    x for x in follow if (x["schedule"], x["mode"]) == (r["schedule"], r["mode"])
                ]
                if not match and opts.partial:
                    continue
                assert len(match) == 1 and match[0]["tokens"] == r["tokens"]
                r["timings"] += match[0]["timings"]
                r["tps"] = (
                    r["batch"] * r["steps"] * 1000 / median(sum(z["step_ms"]) for z in r["timings"])
                )
        results.extend(compare(records, opts.prior))
    export(results, root / "summary.csv")
    for row in results:
        if row["batch"] == 128 and row["length"] == 128:
            print(
                *(
                    row[k]
                    for k in (
                        "kind",
                        "schedule",
                        "mode",
                        "prefill_ms",
                        "decode_tps",
                        "decode_gain_pct",
                        "e2e_ms",
                        "e2e_saving_pct",
                        "exact_tokens",
                    )
                )
            )
    tests = [r for r in results if r["mode"] != "base"]
    print(
        len(results),
        "rows",
        sum(r["exact_tokens"] for r in tests),
        "of",
        sum(r["tokens"] for r in tests),
        "match",
    )
    assert all(r["exact_tokens"] == r["tokens"] for r in tests)


if __name__ == "__main__":
    main()
