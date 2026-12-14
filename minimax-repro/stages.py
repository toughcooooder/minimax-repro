from engine import *
import sys


def profile(fn, stream):
    def body():
        for _ in range(16):
            fn()

    g = capture(body, stream)
    r = bench(g.replay, 3, 13)
    return dict(
        ms=r["ms"] / 16, wall_ms=r["wall_ms"] / 16, raw_ms=[v / 16 for v in r["raw_ms"]], inner=16
    )


def measure(kind):
    c, A, F, h = load(kind, 25 if kind == "moe" else 33)
    ids = tokens(kind, 128, 128)
    mid = c.n - 1
    print("prefill", kind)
    # Actual post-attention inputs to the middle FFN, sampled at the last prompt token.
    kv, _ = prefill(ids, A, F, h, c)
    p = meta(128, 128, 0)
    x = h["emb"][ids[:, -1]]
    for i in range(c.n):
        y, r = attention(x, A[i], h, kv[i], p, c)
        if i < mid:
            x = r + ffn(y, F[i], c)
    a = A[mid]
    f = move(F[mid], 1)
    layerkv = kv[mid].clone()
    del A, F, kv
    clear()
    stream = t.cuda.Stream(device=0)
    other = t.cuda.Stream(device=1)
    results = []

    def call(B):
        row = dict(batch=B, layer=mid)
        Y = y.repeat(math.ceil(B / 128), 1)[:B].to(1)
        R = r.repeat(math.ceil(B / 128), 1)[:B]
        X = t.empty_like(R)
        stats = []
        with t.cuda.device(1):
            v = ffn(Y, f, c, stats)
            if c.moe:
                counts = t.bincount(stats[0].flatten().long(), minlength=c.num_experts)
                row.update(
                    mean=counts.float().mean().item(),
                    active=(counts > 0).sum().item(),
                    peak=counts.max().item(),
                    counts=counts.tolist(),
                )
            row["ffn"] = profile(lambda: ffn(Y, f, c), other)
            Q = t.empty_like(v, dtype=t.int8)
            S = t.empty(B, device=1)
            pack(v, Q, S)
            row["pack"] = profile(lambda: pack(v, Q, S), other)
        dst = t.empty_like(v, device=0)
        qd = t.empty_like(Q, device=0)
        sd = t.empty_like(S, device=0)
        with t.cuda.device(1):
            row["combine16"] = profile(lambda: peer(v, dst, other), other)
            row["combine8"] = profile(lambda: (peer(Q, qd, other), peer(S, sd, other)), other)
        assert t.equal(dst, v.to(0)) and t.equal(qd, Q.to(0)) and t.equal(sd, S.to(0))
        row["dequant_add"] = profile(lambda: unpack(qd, sd, R, X), stream)
        row["add"] = profile(lambda: t.add(dst, R, out=X), stream)
        if B <= 256:
            for L in (128, 512, 1024, 4096):
                lk = layerkv.repeat(1, math.ceil(B / 128), L // 128, 1)[:, :B]
                xx = x.repeat(math.ceil(B / 128), 1)[:B]
                pp = meta(B, L, 0)
                row["attn" + str(L)] = profile(lambda: attention(xx, a, h, lk, pp, c), stream)
                del lk
        print(
            B,
            row.get("active"),
            {k: round(val["ms"] * 1000, 1) for k, val in row.items() if isinstance(val, dict)},
        )
        results.append(row)
        Path("results/stage-" + kind + ".json").write_text(json.dumps(results, indent=1))

    for B in (8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192):
        call(B)


init()
measure(sys.argv[1])
