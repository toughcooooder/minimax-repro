"""Trace one full decode step per schedule, separated by NVTX ranges."""

import sys
from engine import init, clear, capture, split, sync, clone
from rolling import State
from model import t, load, prefill, tokens, D
from fusion import Fusion


@t.inference_mode()
def trace(kind):
    init()
    c, A, F, h = load(kind)
    ids = tokens(kind, 128, 128)
    cache = t.zeros(c.n, 2, 128, 160, c.k, device=0, dtype=D)
    prompt, _ = prefill(ids, A, F, h, c)
    cache[:, :, :, :128].copy_(prompt)
    F1 = clone(F, 1)
    del prompt, F
    clear()
    runs = []
    for m in (2, 4):
        for mode in ("base", "both"):
            op = None if mode == "base" else Fusion(c, 128 // m, mode)
            state = State(ids, 128 // m, 160, 8)
            fn, stream, _, _ = split(ids, A, F1, h, cache, c, m, m // 2, rolling=state, fusion=op)
            graph = capture(fn, stream)
            state.reset()
            runs.append((f"A{m}F2-{mode}", graph, fn, state, stream))
    sync()
    t.cuda.cudart().cudaProfilerStart()
    for name, graph, fn, state, st in runs:
        with t.cuda.nvtx.range(name):
            graph.replay()
            sync()
    t.cuda.cudart().cudaProfilerStop()
    for i in (0, 2):
        assert t.equal(runs[i][3].history[0], runs[i + 1][3].history[0])


if __name__ == "__main__":
    trace(sys.argv[1])
