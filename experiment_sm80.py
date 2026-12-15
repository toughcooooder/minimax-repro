"""End-to-end BF16 AFD, including prompt forward and moving KV positions."""

import argparse
import gzip
import json
import statistics
import time
from pathlib import Path

from engine import capture, clear, clone, init, split, sync
from fusion import Fusion
from model import D, attention, ffn, load, meta, t, tokens
from rolling import State


def make_prompt(c, A, F, h, ids, cache, mode):
    # As in model.prefill, each chunk uses GPU0. Keep a copy of F on GPU0
    # for repeated prompt measurements. Only GPU1 runs F during decode.
    B, L = ids.shape
    b = 2048 // L
    assert 2048 % L == 0 and B % b == 0
    op = None if mode == "base" else Fusion(c, b * L, mode)
    buf = ids[:b].clone()
    p = meta(b, L, 0, True)
    tmp = t.empty(c.n, 2, b, L, c.k, device=0, dtype=D)

    def forward():
        x = h["emb"][buf.flatten()]
        for i in range(c.n):
            y, r = attention(x, A[i], h, tmp[i], p, c, op)
            x = r + ffn(y, F[i], c)

    stream = t.cuda.Stream(device=0)
    graph = capture(forward, stream)

    def run():
        # Retain op as long as graph, including any split-K workspace.
        _keepalive = forward
        for start in range(0, B, b):
            buf.copy_(ids[start : start + b])
            graph.replay()
            cache[:, :, start : start + b, :L].copy_(tmp)

    return run


def run_schedule(c, A, F1, h, ids, cache, mode, m, prompt, steps, trials, complete):
    B, L = ids.shape
    st = State(ids, B // m, cache.size(3), steps)
    op = None if mode == "base" else Fusion(c, B // m, mode)
    fn, stream, out, tok = split(ids, A, F1, h, cache, c, m, m // 2, rolling=st, fusion=op)
    graph = capture(fn, stream)
    timings = []
    tokens = None
    for it in range(trials):
        st.reset()
        ev = [t.cuda.Event(enable_timing=True) for _ in range(steps + 2)]
        sync()
        start = time.perf_counter()
        ev[0].record()
        if it < complete:
            prompt()
        ev[1].record()
        for j in range(steps):
            graph.replay()
            ev[j + 2].record()
        sync()
        wall = (time.perf_counter() - start) * 1000
        assert st.idx.item() == steps
        ids_out = st.history.cpu()
        if tokens is not None:
            assert t.equal(tokens, ids_out), "unstable replay"
        tokens = ids_out
        times = dict(step_ms=[a.elapsed_time(b) for a, b in zip(ev[1:], ev[2:])])
        if it < complete:
            times.update(
                prefill_ms=ev[0].elapsed_time(ev[1]),
                e2e_ms=ev[0].elapsed_time(ev[-1]),
                wall_ms=wall,
            )
        timings.append(times)
    return timings, tokens


def scenario(kind, c, A, F, F1, h, B, L, args):
    cap = ((L + args.steps - 2) // 16 + 1) * 16
    ids = tokens(kind, B, L)
    cache = t.zeros(c.n, 2, B, cap, c.k, device=0, dtype=D)
    refs = {}
    records = []
    for mode in args.modes:
        prompt = make_prompt(c, A, F, h, ids, cache, mode)
        # The input pages are overwritten by the real prompt after capture.
        for m in (2, 4):
            name = f"A{m}F2"
            print("begin", kind, B, L, mode, name, time.time(), flush=True)
            timings, out = run_schedule(
                c, A, F1, h, ids, cache, mode, m, prompt, args.steps, args.trials, args.complete
            )
            if mode == "base":
                refs[name] = out
            eq = refs[name] == out
            ms = statistics.median(sum(z["step_ms"]) for z in timings)
            record = dict(
                kind=kind,
                layers=c.n,
                batch=B,
                length=L,
                steps=args.steps,
                mode=mode,
                schedule=name,
                exact=int(eq.sum()),
                total=eq.numel(),
                exact_seq=int(eq.all(0).sum()),
                tps=B * args.steps * 1000 / ms,
                timings=timings,
                tokens=out.tolist(),
            )
            records.append(record)
            with gzip.open(args.dest / f"{kind}-{B}-{L}.json.gz", "wt") as f:
                json.dump(records, f)
            print(
                "end",
                kind,
                B,
                L,
                mode,
                name,
                round(record["tps"], 1),
                record["exact"],
                eq.numel(),
                round(timings[0]["prefill_ms"]),
                round(timings[0]["e2e_ms"]),
                time.time(),
                flush=True,
            )
            clear()
        del prompt
        clear()


@t.inference_mode()
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("kind", choices=["moe", "dense"])
    ap.add_argument("--cases", nargs="+", default=["128x128", "64x32", "256x32", "64x512"])
    ap.add_argument("--layers", type=int, default=0)
    ap.add_argument("--trials", type=int, default=3)
    ap.add_argument("--complete", type=int, default=1)
    ap.add_argument("--steps", type=int, default=24)
    ap.add_argument("--modes", nargs="+", default=["base", "qkv", "o", "both"])
    ap.add_argument("--dest", type=Path, default=Path("measurements"))
    args = ap.parse_args()
    assert 1 <= args.complete <= args.trials and args.steps >= 5 and args.modes[0] == "base"
    args.dest.mkdir(exist_ok=True, parents=True)
    init()
    print(args, flush=True)
    c, A, F, h = load(args.kind, args.layers)
    F1 = clone(F, 1)
    clear()
    for case in args.cases:
        B, L = map(int, case.split("x"))
        assert B in [64, 128, 256] and L + args.steps <= c.max_position_embeddings
        scenario(args.kind, c, A, F, F1, h, B, L, args)
        clear()


if __name__ == "__main__":
    main()
