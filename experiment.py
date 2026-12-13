from engine import *
import argparse, hashlib, sys


def accuracy(out, ref):
    a, b = out.float(), ref.float()
    assert t.isfinite(a).all() and t.isfinite(b).all()
    return dict(
        top1=(a.argmax(-1) == b.argmax(-1)).float().mean().item(),
        rel=((a - b).norm() / b.norm()).item(),
        kl=(b.softmax(-1) * (b.log_softmax(-1) - a.log_softmax(-1))).sum(-1).mean().item(),
        bitwise=t.equal(out, ref),
    )


def record(name, run, read, ref, **meta):
    r = bench(run, reps=args.reps)
    result = read()
    run()
    sync()
    r["stable"] = t.equal(result, read())
    assert r["stable"]
    if ref is not None:
        r.update(accuracy(result, ref))
    r.update(name=name, **meta)
    r["tps"] = B * 1000 / r["ms"]
    report["rows"].append(r)
    save()
    print(name, round(r["ms"], 3), round(r["tps"]), r.get("top1"), r.get("rel"), flush=True)
    return result


def save():
    file = Path("results") / (args.tag + ".json")
    tmp = file.with_suffix(".tmp")
    tmp.write_text(json.dumps(report, indent=1))
    tmp.replace(file)


def dp2(ids, A, F, h, kv, A1, F1, h1, kv1, ids1, c):
    st = t.cuda.Stream(device=0)
    u = t.cuda.Stream(device=1)
    left, lo, lt = local(ids[: B // 2], A, F, h, kv[:, :, : B // 2], c)
    with t.cuda.device(1):
        right, ro, rtok = local(ids1, A1, F1, h1, kv1, c)

    def dp():
        u.wait_stream(st)
        with t.cuda.stream(u):
            right()
        left()
        st.wait_stream(u)

    g = capture(dp, st)
    return record("DP2", g.replay, lambda: t.cat([lo, ro.cuda(0)]), None)


def one(ids, A, F, h, kv, c, ref):
    single, out, tok = local(ids, A, F, h, kv, c)
    g = capture(single, t.cuda.Stream(device=0))
    return record("DP1", g.replay, out.clone, ref)


def runsplit(m, agg, quant, ser, ref, match):
    name = f"A{m}F{m // agg}" + ("-i8" if quant else "-bf16") + ("-serial" if ser else "")
    fn, s, out, tok = split(ids, A, F1, h, kv, c, m, agg, quant, ser)
    g = capture(fn, s)
    return record(
        name,
        g.replay,
        out.clone,
        ref,
        m=m,
        agg=agg,
        quant=quant,
        serial=ser,
        matched_bf16=accuracy(out, match) if match is not None else None,
    )


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("kind")
    ap.add_argument("B", type=int)
    ap.add_argument("L", type=int)
    ap.add_argument("tag")
    ap.add_argument("--layers", type=int, default=0)
    ap.add_argument("--reps", type=int, default=21)
    ap.add_argument("--skip-one", action="store_true")
    args = ap.parse_args()
    B, L = args.B, args.L
    init()
    print("loading", args)
    c, A, F, h = load(args.kind, args.layers)
    ids = tokens(args.kind, B, L)
    clear()
    print("prefill")
    kv, pref = prefill(ids, A, F, h, c)
    clear()
    report = dict(
        args=vars(args),
        torch=t.__version__,
        cuda=t.version.cuda,
        device=t.cuda.get_device_name(),
        n=c.n,
        ids_sha=hashlib.sha256(ids.cpu().numpy().tobytes()).hexdigest(),
        rows=[],
    )
    print("building second replica")
    A1 = clone(A, 1)
    F1 = clone(F, 1)
    h1 = move(h, 1)
    kv1 = kv[:, :, B // 2 :].to(1, memory_format=t.contiguous_format)
    ids1 = ids[B // 2 :].to(1)
    clear()
    ref = dp2(ids, A, F, h, kv, A1, F1, h1, kv1, ids1, c)
    report["prefill_vs_dp2"] = accuracy(ref, classify(pref, h, c))
    del A1, h1, kv1, ids1
    clear()
    single = None
    if not args.skip_one:
        single = one(ids, A, F, h, kv, c, ref)
        clear()
    del F
    clear()
    two = None
    for m, agg, q, ser in [
        (1, 1, False, False),
        (2, 1, False, True),
        (2, 1, False, False),
        (2, 1, True, False),
        (4, 1, False, False),
        (4, 2, False, False),
        (4, 2, True, False),
        (4, 4, False, False),
        (2, 1, False, False),
    ]:
        out = runsplit(
            m, agg, q, ser, ref, single if m == 1 else two if (m, agg) == (2, 1) else None
        )
        if ser:
            two = out
        clear()
    print("completed", args.tag)
