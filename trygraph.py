from engine import *

init()
c, A, F, h = load("moe", 3)
ids = tokens("moe", 32, 128)
kv, _ = prefill(ids, A, F, h, c)
F1 = clone(F, 1)
sync()
for q in [False, True]:
    fn, s, out, tok = split(ids, A, F1, h, kv, c, 2, q8=q)
    g = capture(fn, s)
    ref = out.clone()
    out.zero_()
    g.replay()
    sync()
    print("replay", t.equal(out, ref), tok, bench(g.replay))
