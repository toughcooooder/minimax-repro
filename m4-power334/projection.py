import torch
import triton
import triton.language as tl

# (rows, output channels, reduction tile, row tiles per group, warps)
TILES = {
    'row64': (64, 64, 32, 1, 4),
    'group64': (64, 64, 32, 8, 4),
    'group128': (64, 128, 64, 8, 4),
    'wide128': (128, 128, 32, 8, 8),
}

@triton.jit
def gemm(X, W, Y, M: tl.constexpr, N: tl.constexpr, K: tl.constexpr,
         BM: tl.constexpr, BN: tl.constexpr, BK: tl.constexpr, GROUP: tl.constexpr):
    pid = tl.program_id(0)
    rows, cols = tl.cdiv(M, BM), tl.cdiv(N, BN)
    size = GROUP * cols
    first = (pid // size) * GROUP
    active = tl.minimum(rows - first, GROUP)
    tile_m = first + (pid % size) % active
    tile_n = (pid % size) // active
    m = tile_m * BM + tl.arange(0, BM)
    n = tile_n * BN + tl.arange(0, BN)
    k = tl.arange(0, BK)
    xp = X + m[:, None] * K + k[None, :]
    wp = W + n[None, :] * K + k[:, None]
    acc = tl.full((BM, BN), 0, tl.float32)
    for _ in range(K // BK):
        acc += tl.dot(tl.load(xp, mask=m[:, None] < M, other=0), tl.load(wp))
        xp += BK
        wp += BK
    tl.store(Y + m[:, None] * N + n[None, :], acc.to(tl.bfloat16), mask=m[:, None] < M)

def project(name, x, weight, packed=None):
    if name.startswith('lt-'):
        from lt import run
        return run(int(name[3:]), x, weight)
    if name == 'native':
        return torch.nn.functional.linear(x, weight)
    if name == 'packed':
        return torch.nn.functional.linear(x, packed)
    m, k = x.shape
    n = weight.shape[0]
    bm, bn, bk, group, warps = TILES[name]
    assert n % bn == 0 and k % bk == 0 and x.is_contiguous() and weight.is_contiguous()
    y = x.new_empty((m, n))
    gemm[(triton.cdiv(m, bm) * triton.cdiv(n, bn),)](x, weight, y, m, n, k, bm, bn, bk, group, num_warps=warps)
    return y
