import csv
from pathlib import Path

from fusion import Fusion
from model import D, load, meta, ops, rms, t


def check(kind):
    c, A, _F, h = load(kind, 2)
    for layer, a in enumerate(A):
        for b in (16, 32, 64, 128, 512, 2048):
            op = Fusion(c, b, "both")
            p = meta(b, 17, 0) if b <= 128 else meta(b // 128, 128, 0, True)
            if b <= 128:
                p.capacity = 48
                p.positions.random_(0, 48)
            kv = t.zeros((2, p.B, getattr(p, "capacity", p.L), c.k), device=0, dtype=D)
            x = t.randn(b, c.h, device=0, dtype=D)
            q, k, v = (x @ a["qkv"].T).split((c.q, c.k, c.k), 1)
            q = rms(q.reshape(-1, 128), a["qn"], c).view(b, -1)
            k = rms(k.reshape(-1, 128), a["kn"], c).view(b, -1)
            ops.rotary_embedding(p.positions, q, k, 128, h["rope"], True)
            ref = t.zeros_like(kv)
            rows = t.arange(b, device=0) // p.q
            ref[0, rows, p.positions] = k
            ref[1, rows, p.positions] = v
            fq = op.qkv(x, a, h, kv, p)
            y = t.randn(b, c.q, device=0, dtype=D)
            r = x + y @ a["o"].T
            out = rms(r, a["post"], c)
            send, res = op.output(y, x, a, t.empty_like(x), t.empty_like(x))
            sample = dict(kind=kind, layer=layer, rows=b)
            for name, u, z in zip(
                ["q", "k", "v", "res", "send"], (fq, *kv, res, send), (q, *ref, r, out)
            ):
                sample[name] = int((u != z).sum())
                sample[name + "_l2"] = float((u.float() - z.float()).norm() / z.float().norm())
            print(kind, layer, b, *(sample[s] for s in ["q", "k", "v", "res", "send"]), flush=True)
            yield sample


if __name__ == "__main__":
    Path("measurements").mkdir(exist_ok=True)
    t.manual_seed(2026)
    bad = []
    with t.inference_mode(), open("measurements/operators.csv", "w") as f:
        writer = None
        for kind in ["moe", "dense"]:
            for sample in check(kind):
                if writer is None:
                    writer = csv.DictWriter(f, fieldnames=list(sample))
                    writer.writeheader()
                writer.writerow(sample)
                if any(sample[s] for s in ("q", "k", "v", "res", "send")):
                    bad.append(sample)
    if bad:
        raise AssertionError(f"Check GEMM schedule, RMS and RoPE rounding: {bad}")
