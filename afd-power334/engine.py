from model import *
import ctypes as ct, time, statistics, gc

rt = ct.CDLL("libcudart.so.12")
rt.cudaMemcpyAsync.argtypes = [ct.c_void_p, ct.c_void_p, ct.c_size_t, ct.c_int, ct.c_void_p]


def peer(src, dst, stream):
    assert (
        src.is_contiguous()
        and dst.is_contiguous()
        and src.shape == dst.shape
        and src.dtype == dst.dtype
    )
    ret = rt.cudaMemcpyAsync(
        dst.data_ptr(), src.data_ptr(), src.numel() * src.element_size(), 3, stream.cuda_stream
    )
    assert ret == 0, ret


def init():
    assert all(t.cuda.can_device_access_peer(i, 1 - i) for i in [0, 1])
    t.set_num_threads(4)
    for i in [0, 1]:
        with t.cuda.device(i):
            t.empty(1, device=i)
            code = rt.cudaDeviceEnablePeerAccess(1 - i, 0)
            assert code in [0, 704], code
            rt.cudaGetLastError()
    t.cuda.set_device(0)


def sync():
    for i in [0, 1]:
        t.cuda.synchronize(i)


def clear():
    sync()
    gc.collect()
    t.cuda.empty_cache()


def move(d, dev):
    return {k: v.to(dev, non_blocking=True) for k, v in d.items()}


def clone(l, dev):
    return [move(d, dev) for d in l]


def capture(fn, stream):
    sync()
    with t.cuda.stream(stream):
        for _ in range(2):
            fn()
    sync()
    g = t.cuda.CUDAGraph()
    with t.cuda.graph(g, stream=stream):
        fn()
    sync()
    g.replay()
    sync()
    return g


def local(ids, A, F, h, cache, c, stats=None, rolling=None):
    b, L = ids.shape
    p = meta(b, L, ids.device)
    last = ids[:, -1].contiguous()
    out = t.empty(b, c.vocab_size, device=ids.device, dtype=D)
    tok = t.empty(b, device=ids.device, dtype=t.long)
    if rolling is not None:
        p, last = rolling.p, rolling.last

    def fn():
        x = h["emb"][last]
        for i in range(c.n):
            y, r = attention(x, A[i], h, cache[i], p, c)
            x = r + ffn(y, F[i], c, stats)
        out.copy_(classify(x, h, c))
        t.argmax(out, dim=-1, out=tok)
        if rolling is not None:
            rolling.advance(tok)

    return fn, out, tok


def split(ids, A, F, h, cache, c, m, agg=1, q8=False, serial=False, rolling=None, fusion=None):
    # m attention microbatches, agg adjacent inputs per FFN call; copies on producer-side streams.
    B, L = ids.shape
    assert B % m == 0 and m % agg == 0
    b = B // m
    p = meta(b, L, 0)
    last = ids[:, -1].contiguous()
    groups = m // agg
    size = b * agg
    if rolling is not None:
        p, last = rolling.p, rolling.last
    a, f, d, z = [t.cuda.Stream(device=i) for i in (0, 1, 0, 1)]

    def buf(dev, dtype=D):
        return t.empty(B, c.h, device=dev, dtype=dtype)

    y = buf(0)
    remote = buf(1)
    res = buf(0)
    x = buf(0)
    ret = buf(1, t.int8 if q8 else D)
    recv = buf(0, ret.dtype)
    sc = t.empty(B, device=1)
    rs = t.empty(B, device=0)
    packed = q8 == "packed"
    if packed:
        packet = t.empty(groups, size * (c.h + 4), device=1, dtype=t.int8)
        incoming = t.empty_like(packet, device=0)

        def parts(msg, j):
            return msg[j, : size * c.h].view(size, c.h), msg[j, size * c.h :].view(t.float32)

    out = t.empty(B, c.vocab_size, device=0, dtype=D)
    tok = t.empty(B, device=0, dtype=t.long)

    def fn():
        f.wait_stream(a)
        z.wait_stream(a)
        d.wait_stream(a)
        x.copy_(h["emb"][last])
        ready = [None] * groups
        for i in range(c.n):
            for j in range(groups):
                sl = slice(j * size, (j + 1) * size)
                if i:
                    a.wait_event(ready[j])
                    if packed:
                        unpack(*parts(incoming, j), res[sl], x[sl])
                    elif q8:
                        unpack(recv[sl], rs[sl], res[sl], x[sl])
                    else:
                        t.add(res[sl], recv[sl], out=x[sl])
                for k in range(j * agg, (j + 1) * agg):
                    sub = slice(k * b, (k + 1) * b)
                    direct = fusion is not None and fusion.do_o
                    buffers = (y[sub], res[sub]) if direct else None
                    yy, rr = attention(x[sub], A[i], h, cache[i, :, sub], p, c, fusion, buffers)
                    if not direct:
                        y[sub].copy_(yy)
                        res[sub].copy_(rr)
                    d.wait_stream(a)
                    peer(y[sub], remote[sub], d)
                f.wait_stream(d)
                with t.cuda.stream(f):
                    v = ffn(remote[sl], F[i], c)
                    if packed:
                        pack(v, *parts(packet, j))
                    elif q8:
                        pack(v, ret[sl], sc[sl])
                    else:
                        ret[sl].copy_(v)
                    z.wait_stream(f)
                    if packed:
                        peer(packet[j], incoming[j], z)
                    else:
                        peer(ret[sl], recv[sl], z)
                        if q8:
                            peer(sc[sl], rs[sl], z)
                    ready[j] = z.record_event()
                if serial is True or (serial == "partial" and i % 4 == 3 and j==1):
                    a.wait_event(ready[j])
        a.wait_stream(z)
        if packed:
            for j in range(groups):
                sl = slice(j * size, (j + 1) * size)
                unpack(*parts(incoming, j), res[sl], x[sl])
        elif q8:
            unpack(recv, rs, res, x)
        else:
            t.add(recv, res, out=x)
        out.copy_(classify(x, h, c))
        t.argmax(out, dim=-1, out=tok)
        if rolling is not None:
            rolling.advance(tok)

    return fn, a, out, tok


def bench(run, warm=4, reps=15):
    for _ in range(warm):
        run()
    sync()
    events = [t.cuda.Event(enable_timing=True) for _ in range(reps + 1)]
    for e in events:
        e.record()
    sync()
    start = time.perf_counter()
    events[0].record()
    for e in events[1:]:
        run()
        e.record()
    sync()
    wall = (time.perf_counter() - start) * 1000 / reps
    times = [e.elapsed_time(g) for e, g in zip(events, events[1:])]
    return dict(ms=statistics.median(times), wall_ms=wall, raw_ms=times)
