"""SM80 TP=1 projection bindings. One workspace per attention stream."""

import ctypes as ct
from pathlib import Path

import torch as t


class Args(ct.Structure):
    _fields_ = (
        [
            (k, ct.c_void_p)
            for k in [
                "x",
                "w",
                "gamma",
                "kgamma",
                "rope",
                "out",
                "kcache",
                "vcache",
                "skip",
                "res",
                "partials",
                "pos",
            ]
        ]
        + [
            (k, ct.c_int)
            for k in ["m", "n", "k", "q", "kv", "capacity", "seq", "partitions", "width"]
        ]
        + [("eps", ct.c_float)]
    )


lib = ct.CDLL(str(Path(__file__).with_name("projections.so")))
lib.run_projection.argtypes = [ct.POINTER(Args), ct.c_void_p]


def launch(c, x, w, gamma, out, width, **kwargs):
    m, k = x.shape
    n = w.size(0)
    assert w.shape == (n, k) and w.is_contiguous() and x.is_contiguous()
    assert x.device.index == t.cuda.current_device() and gamma.shape == (
        n if "q" not in kwargs else 128,
    )
    assert all(
        v.dtype == t.bfloat16
        and v.device == x.device
        and v.is_contiguous()
        and v.data_ptr() % 16 == 0
        for v in (x, w, gamma, out)
    )
    params = Args(
        x=x.data_ptr(),
        w=w.data_ptr(),
        gamma=gamma.data_ptr(),
        out=out.data_ptr(),
        m=m,
        n=n,
        k=k,
        eps=c.rms_norm_eps,
        width=width,
        **kwargs,
    )
    rc = lib.run_projection(ct.byref(params), t.cuda.current_stream().cuda_stream)
    if rc:
        raise RuntimeError(f"Projection launch failed with CUDA status {rc}")


class Fusion:
    def __init__(self, c, m, variant):
        if variant not in ("qkv", "o", "both"):
            raise ValueError(f"unknown variant {variant}")
        if t.cuda.get_device_capability(0) != (8, 0):
            raise RuntimeError("Recalibrate GEMMs before enabling on a different architecture")
        assert (c.h, c.q, c.k) in [(2048, 4096, 512), (5120, 8192, 1024)]
        if m not in (16, 32, 64, 128, 512, 2048):
            raise ValueError(f"Unsupported projection batch {m}")
        if c.head_dim != 128 or t.cuda.current_device() != 0:
            raise ValueError("Expected 128-dimensional heads on GPU 0")
        self.do_qkv = variant in ("qkv", "both")
        self.do_o = variant in ("o", "both")
        self.m = m
        self.c = c
        if self.do_o:
            # Contiguous K partitions rounded to BF16 vs. two interleaved
            # FP32 accumulators (width 0). Calibrated on cuBLAS 12.6.
            spec = (
                {16: (5, 832), 32: (3, 1408), 64: (4, 1024), 128: (5, 832)}
                if c.moe
                else {16: (1, 0), 32: (5, 1664), 64: (1, 0), 128: (1, 4096)}
            )
            self.parts, self.width = spec.get(m, (1, c.q))
            self.partials = t.empty(
                (self.parts if self.parts > 1 else 0, m, c.h), device=0, dtype=t.bfloat16
            )

    def qkv(self, x, a, head, kv, p):
        c = self.c
        k, v = kv
        assert x.shape == (self.m, c.h) and p.positions.shape == (self.m,)
        assert v.shape == k.shape and p.positions.device == x.device
        assert a["kn"].shape == (128,) and head["rope"].shape[1:] == (128,)
        assert p.positions.is_contiguous() and p.positions.dtype == t.long
        assert p.B * p.q == self.m and k.shape == (p.B, getattr(p, "capacity", p.L), c.k)
        assert all(
            z.is_contiguous() and z.dtype == x.dtype and z.device == x.device
            for z in (k, v, head["rope"], a["kn"])
        )
        q = x.new_empty((self.m, c.q))
        width = 0 if self.m <= (64 if c.moe else 32) else c.h
        launch(
            c,
            x,
            a["qkv"],
            a["qn"],
            q,
            width,
            partitions=1,
            q=c.q,
            kv=c.k,
            capacity=k.size(1),
            seq=p.q,
            kgamma=a["kn"].data_ptr(),
            rope=head["rope"].data_ptr(),
            pos=p.positions.data_ptr(),
            kcache=k.data_ptr(),
            vcache=v.data_ptr(),
        )
        return q

    def output(self, y, x, a, send, res):
        c = self.c
        assert y.shape == (self.m, c.q) and x.shape == res.shape == send.shape == (self.m, c.h)
        assert self.partials.device == y.device
        assert all(
            z.is_contiguous() and z.dtype == y.dtype and z.device == y.device for z in (x, res)
        )
        launch(
            c,
            y,
            a["o"],
            a["post"],
            send,
            self.width,
            partitions=self.parts,
            skip=x.data_ptr(),
            res=res.data_ptr(),
            partials=self.partials.data_ptr(),
        )
        return send, res
