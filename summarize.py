"""Validate measurements and export analysis-ready tables, stdlib only."""

from pathlib import Path
from statistics import median
import json, csv, math

root = Path(__file__).parent / "results"


def dump(name, rows):
    with (root / name).open("w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)


gen = []
one = []
stage = []
for file in sorted(root.glob("*.json")):
    d = json.loads(file.read_text())
    if file.name.startswith("stage-"):
        assert len(d) == 11
        for r in d:
            if "counts" in r:
                assert sum(r["counts"]) == 8 * r["batch"]
            assert r["ffn"]["inner"] == 16
            entry = dict(
                model=file.stem[6:],
                layer=r["layer"],
                B=r["batch"],
                active=r.get("active"),
                mean=r.get("mean"),
                peak=r.get("peak"),
            )
            for col in [
                "attn128",
                "attn512",
                "attn1024",
                "attn4096",
                "ffn",
                "combine16",
                "combine8",
                "pack",
                "dequant_add",
                "add",
            ]:
                entry[col + "_us"] = (
                    None if col not in r else round(1e3 * median(r[col]["raw_ms"]), 3)
                )
            stage.append(entry)
        continue
    a = d["args"]
    B = a["B"]
    ref = d["rows"][0]
    assert ref["name"] == "DP2"
    assert d["n"] == (48 if a["kind"] == "moe" else 64)
    dyn = file.name.startswith("gen-")
    S = a.get("steps", 1)
    assert len(d["rows"]) == (7 + bool(a.get("packed")) if dyn else 11)
    names = {r["name"]: r for r in d["rows"]}
    if dyn:
        assert names["A2F2-bf16"]["tokens"] == names["A2F2-bf16-serial"]["tokens"] == ref["tokens"]
        if a.get("packed"):
            assert names["A2F2-packed"]["tokens"] == names["A2F2-i8"]["tokens"]
        print(
            file.stem,
            "A4F2 vs A4F4 identical:",
            names["A4F2-bf16"]["tokens"] == names["A4F4-bf16"]["tokens"],
            "pipeline,aggregation gains(%)",
            *[
                round((names[x]["ms"] / names[y]["ms"] - 1) * 100, 2)
                for x, y in [("A2F2-bf16-serial", "A2F2-bf16"), ("A4F4-bf16", "A4F2-bf16")]
            ],
        )
    else:
        assert names["A2F2-bf16"]["bitwise"] and names["A1F1-bf16"]["matched_bf16"]["bitwise"]
    for i, r in enumerate(d["rows"]):
        assert r["stable"]
        runs = [sum(row) / S for row in r["step_ms"]] if dyn else r["raw_ms"]
        ms = median(runs)
        assert math.isclose(ms, r["ms"]) and math.isclose(B * 1000 / ms, r["tps"])
        row = dict(
            kind=a["kind"],
            B=B,
            L=a["L"],
            steps=S,
            order=i,
            name=r["name"],
            ms=round(ms, 4),
            min_ms=round(min(runs), 4),
            max_ms=round(max(runs), 4),
            tok_s=round(r["tps"], 2),
            pct_vs_DP2=round((r["tps"] / ref["tps"] - 1) * 100, 2),
        )
        if dyn:
            assert len(r["tokens"]) == S and all(len(v) == B for v in r["tokens"])
            exact = sum(x == y for x, y in zip(zip(*ref["tokens"]), zip(*r["tokens"])))
            assert exact == r.get("exact_seqs", B)
            gen.append(
                dict(
                    **row,
                    exact_sequences=exact,
                    matching_tokens=sum(
                        x == y for v, w in zip(r["tokens"], ref["tokens"]) for x, y in zip(v, w)
                    ),
                )
            )
        else:
            one.append(
                dict(
                    **row,
                    top1=r.get("top1", 1),
                    KL=r.get("kl", 0),
                    relative_L2=r.get("rel", 0),
                    bitwise=r.get("bitwise", True),
                )
            )
if gen:
    dump("decode.csv", gen)
if one:
    dump("fixed.csv", one)
if stage:
    dump("stages.csv", stage)
