"""Greedy multi-step replay on advancing paged KV; fixed cohort, no early exit."""

from engine import *
import argparse


class State:
    def __init__(self, ids, b, capacity, steps):
        self.ids = ids
        B, L = ids.shape
        d = ids.device
        self.p = p = meta(b, L, d)
        p.capacity = capacity
        p.table = t.arange(b * capacity // 16, device=d, dtype=t.int32).view(b, -1)
        p.rows = t.arange(b, device=d)
        p.used = t.full((b,), L, device=d, dtype=t.int32)
        self.last = ids[:, -1].clone()
        self.history = t.zeros(steps, B, device=d, dtype=t.long)
        self.idx = t.zeros(1, device=d, dtype=t.long)

    def advance(self, tok):
        self.history.index_copy_(0, self.idx, tok[None])
        self.idx.add_(1)
        self.last.copy_(tok)
        self.p.positions.add_(1)
        self.p.used.add_(1)

    def reset(self):
        self.idx.zero_()
        self.last.copy_(self.ids[:, -1])
        L = self.ids.size(1)
        self.p.positions.fill_(L - 1)
        self.p.used.fill_(L)


def run(name, fn, st, states, base=None):
    g = capture(fn, st)
    sync()
    times = []
    output = []
    for it in range(4):
        for state in states:
            state.reset()
        sync()
        ev = [t.cuda.Event(enable_timing=True) for _ in range(S + 1)]
        ev[0].record()
        for j in range(S):
            g.replay()
            ev[j + 1].record()
        sync()
        times.append([a.elapsed_time(b) for a, b in zip(ev, ev[1:])])
        assert all(state.idx.item() == S for state in states)
        output.append(t.cat([state.history.cpu() for state in states], dim=1))
    assert all(t.equal(output[0], o) for o in output[1:])
    result = output[0]
    seq = times[1:]
    ms = statistics.median([sum(row) / S for row in seq])
    r = dict(name=name, ms=ms, tps=B * 1000 / ms, step_ms=seq, tokens=result.tolist(), stable=True)
    if base is not None:
        eq = result == base
        r.update(exact_seqs=eq.all(0).sum().item(), match_by_step=eq.sum(1).tolist())
    else:
        r.update(first_vs_prefill=(result[0] == pref_id).sum().item())
    data["rows"].append(r)
    Path("results/" + args.tag + ".json").write_text(json.dumps(data))
    print(name, round(ms, 3), round(r["tps"]), r.get("exact_seqs"), r.get("first_vs_prefill"))
    return result


def run_dp():
    st = t.cuda.Stream(device=0)
    u = t.cuda.Stream(device=1)
    s0 = State(ids[:half], half, capacity, S)
    s1 = State(ids1, half, capacity, S)
    left, _, _ = local(ids[:half], A, F, h, kv0, c, rolling=s0)
    with t.cuda.device(1):
        right, _, _ = local(ids1, A1, F1, h1, kv1, c, rolling=s1)

    def dp():
        u.wait_stream(st)
        with t.cuda.stream(u):
            right()
        left()
        st.wait_stream(u)

    return run("DP2", dp, st, [s0, s1])


def run_afd(m, g, q, ser):
    state = State(ids, B // m, capacity, S)
    fn, st, out, tok = split(ids, A, F1, h, kv, c, m, g, q, ser, state)
    name = (
        f"A{m}F{m // g}"
        + ("-packed" if q == "packed" else "-i8" if q else "-bf16")
        + ("-serial" if ser else "")
    )
    return run(name, fn, st, [state], ref)


def prepare():
    # Independently prefill each half on GPU0 and transfer the right KV to GPU1.
    both = []
    pred = []
    for dev, batch in [(1, ids[half:]), (0, ids[:half])]:
        z, p = prefill(batch, A, F, h, c)
        pred.append(classify(p, h, c).argmax(1).cpu())
        if dev:
            z = z.to(1)
            clear()
        if dev == 0 and z.nbytes > 5 * 1024**3:
            z = z.cpu()
            clear()
        pad = t.zeros(c.n, 2, half, capacity, c.k, device=dev, dtype=D)
        for layer in range(c.n):
            pad[layer, :, :, :L].copy_(z[layer])
        both.append(pad)
        del z
        clear()
    return both[1], both[0], t.cat(pred[::-1])


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("kind")
    ap.add_argument("B", type=int)
    ap.add_argument("L", type=int)
    ap.add_argument("tag")
    ap.add_argument("--packed", action="store_true")
    ap.add_argument("--layers", type=int, default=0)
    ap.add_argument("--steps", type=int, default=24)
    args = ap.parse_args()
    B, L, S = args.B, args.L, args.steps
    half = B // 2
    capacity = ((L + S - 2) // 16 + 1) * 16
    assert S >= 5 and B % 4 == 0
    init()
    print(args)
    c, A, F, h = load(args.kind, args.layers)
    ids = tokens(args.kind, B, L)
    ids1 = ids[half:].to(1)
    clear()
    print("prefill")
    kv0, kv1, pref_id = prepare()
    A1 = clone(A, 1)
    F1 = clone(F, 1)
    h1 = move(h, 1)
    clear()
    data = dict(args=vars(args), n=c.n, capacity=capacity, rows=[])
    ref = run_dp()
    del A1, F, h1
    clear()
    kv = t.empty(c.n, 2, B, capacity, c.k, device=0, dtype=D)
    kv[:, :, :half].copy_(kv0)
    kv[:, :, half:].copy_(kv1)
    del kv0, kv1
    clear()
    cases = [
        (2, 1, False, True),
        (2, 1, False, False),
        (2, 1, True, False),
        (1, 1, False, False),
        (4, 1, False, False),
        (4, 2, False, False),
    ]
    if args.packed:
        cases.insert(3, (2, 1, "packed", False))
    for m, g, q, ser in cases:
        received = run_afd(m, g, q, ser)
        clear()
        if q is True:
            plain = received
        if q == "packed":
            assert t.equal(received, plain)
        if m == 2 and not q:
            assert t.equal(received, ref), "BF16 schedule mismatch"
    print("completed", args.tag)
