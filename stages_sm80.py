import csv
from pathlib import Path

from engine import bench, capture, clone, init, peer
from fusion import Fusion
from model import D, attention, ffn, load, project_o, project_qkv, t, tokens
from rolling import State


def measure(fn, stream):
    def block():
        for i in range(10):
            fn()

    g = capture(block, stream)
    return bench(g.replay, warm=5, reps=31)["ms"] * 100


def stages(kind):
    c, A, F, h = load(kind, 1)
    a = A[0]
    f = clone(F, 1)[0]
    stream = t.cuda.Stream(device=0)
    for m in (16, 32, 64, 128):
        ids = tokens(kind, m, 128)
        st = State(ids, m, 160, 8)
        x = h["emb"][st.last]
        kv = t.zeros((2, m, 160, c.k), device=0, dtype=D)
        y = t.randn(m, c.q, device=0, dtype=D)
        buf = (t.empty_like(x), t.empty_like(x))
        remote = t.empty_like(x, device=1)
        for mode in ("base", "qkv", "o", "both"):
            op = None if mode == "base" else Fusion(c, m, mode)
            direct = op is not None and op.do_o

            def run(attn):
                u, r = (
                    attention(x, a, h, kv, st.p, c, op, buf)
                    if attn
                    else project_o(y, x, a, c, op, buf)
                )
                if not direct:
                    buf[0].copy_(u)
                    buf[1].copy_(r)

            row = dict(kind=kind, m=m, mode=mode)
            if mode in ("base", "qkv"):
                row["qkv_us"] = measure(lambda: project_qkv(x, a, h, kv, st.p, c, op), stream)
            if mode in ("base", "o"):
                row["o_us"] = measure(lambda: run(False), stream)
            row["attention_us"] = measure(lambda: run(True), stream)
            if mode == "base":
                row["p2p_us"] = measure(lambda: peer(buf[0], remote, stream), stream)
                with t.cuda.device(1):
                    row["ffn_us"] = measure(lambda: ffn(remote, f, c), t.cuda.Stream(device=1))
            print(row, flush=True)
            yield row


if __name__ == "__main__":
    Path("measurements").mkdir(exist_ok=True)
    t.manual_seed(2026)
    init()
    with t.inference_mode(), open("measurements/stages.csv", "w") as fp:
        writer = csv.DictWriter(
            fp,
            fieldnames=["kind", "m", "mode", "qkv_us", "o_us", "attention_us", "p2p_us", "ffn_us"],
        )
        writer.writeheader()
        for kind in ("moe", "dense"):
            for row in stages(kind):
                writer.writerow(row)
