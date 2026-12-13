from model import *

for kind in ["moe", "dense"]:
    c, A, F, h = load(kind, 2)
    ids = tokens(kind, 16, 128)
    cache, ref = prefill(ids, A, F, h, c)
    x = h["emb"][ids[:, -1]]
    p = meta(len(ids), 128, 0)
    for i in range(2):
        y, r = attention(x, A[i], h, cache[i], p, c)
        z = ffn(y, F[i], c)
        x = r + z
    print(
        kind,
        "prefill vs decode relative error",
        ((x - ref).float().norm() / ref.float().norm()).item(),
    )
    print(classify(x, h, c).argmax(-1))
    q = t.empty_like(x, dtype=t.int8)
    s = t.empty(len(ids), device=0)
    tmp = t.empty_like(x)
    pack(z, q, s)
    unpack(q, s, r, tmp)
    print("int8 err", ((tmp - x).float().norm() / x.float().norm()).item())
