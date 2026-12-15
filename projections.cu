// SM80, row-major BF16 activations and [out,in] weights. No TP partial sums.
#include <cooperative_groups.h>
#include <cuda_bf16.h>
#include "cutlass/cutlass.h"
#include "cutlass/gemm/threadblock/default_mma.h"
#include "cutlass/gemm/device/gemm.h"
using B = __nv_bfloat16;
using E = cutlass::bfloat16_t;
using R = cutlass::layout::RowMajor;
using C = cutlass::layout::ColumnMajor;
using namespace cutlass::gemm;
struct Args {
    B *x, *w, *gamma, *kgamma, *rope, *out, *kcache, *vcache, *skip, *res, *partials;
    int64_t *pos;
    int m, n, k, q, kv, capacity, seq, partitions, width;
    float eps;
};

__device__ float warp_sum(float x) {
#pragma unroll
    for (int d = 1; d <= 16; d *= 2)
        x += __shfl_down_sync(0xffffffff, x, d);
    return __shfl_sync(0xffffffff, x, 0);
}

// vLLM 0.9.2 reduces warps in increasing order, then rounds before gamma.
__device__ void qkv_store(Args a, int row, int col, const B *values) {
    int lane = threadIdx.x % 32;
    bool is_q = col < a.q;
    int pos = a.pos[row];
    int slot = (row / a.seq) * a.capacity + pos;
    B *dst = is_q ? a.out + row * a.q + col
                  : (col < a.q + a.kv ? a.kcache : a.vcache) + slot * a.kv + (col - a.q) % a.kv;
    B v[4];
#pragma unroll
    for (int j = 0; j < 4; j++)
        v[j] = values[32 * j + lane];
    if (col < a.q + a.kv) {
        float ss = 0.f;
#pragma unroll
        for (int j = 0; j < 4; j++)
            ss += warp_sum(float(v[j]) * float(v[j]));
        float inv = rsqrtf(ss / 128.f + a.eps);
        const B *g = is_q ? a.gamma : a.kgamma;
#pragma unroll
        for (int j = 0; j < 4; j++)
            v[j] = __hmul(B(float(v[j]) * inv), g[32 * j + lane]);
#pragma unroll
        for (int j = 0; j < 2; j++) {
            B lo = v[j], hi = v[j + 2], cs = a.rope[pos * 128 + j * 32 + lane],
              sn = a.rope[pos * 128 + j * 32 + lane + 64];
            v[j] = __hsub(__hmul_rn(lo, cs), __hmul_rn(hi, sn));
            v[j + 2] = __hadd(__hmul_rn(hi, cs), __hmul_rn(lo, sn));
        }
    }
#pragma unroll
    for (int j = 0; j < 4; j++)
        dst[32 * j + lane] = v[j];
}

// One CTA per row. Match the original 1024 logical threads even with a smaller CTA.
template <int H, int Threads>
__device__ __forceinline__ void post_norm(Args a, int row, float *scratch) {
    int tid = threadIdx.x;
    B *r = a.res + row * H;
#pragma unroll
    for (int i = tid; i < 1024; i += Threads) {
        float z = 0.f;
#pragma unroll
        for (int j = 0; j < H; j += 1024) {
            float v = float(r[i + j]);
            z += v * v;
        }
        float ss = warp_sum(z);
        if (tid % 32 == 0)
            scratch[i / 32] = ss;
    }
    __syncthreads();
    float sum = 0;
#pragma unroll
    for (int j = 0; j < 32; j++)
        sum += scratch[j];
    float inv = rsqrtf(sum / float(H) + a.eps);
#pragma unroll
    for (int i = tid; i < H; i += Threads)
        a.out[row * H + i] = __hmul(B(float(r[i]) * inv), a.gamma[i]);
    __syncthreads();
}

// Two warps along K implement cuBLAS' two interleaved FP32 accumulators.
// For contiguous split-K, each CTA publishes its rounded partial separately.
template <bool QKV, int M, int N, int S, int WM, int WN, int Stages> struct Projection {
    static constexpr bool input = QKV;
    using Mma =
        typename threadblock::DefaultMma<E, R, 8, E, C, 8, float, R, cutlass::arch::OpClassTensorOp,
                                         cutlass::arch::Sm80, GemmShape<M, N, 32 * S>,
                                         GemmShape<WM, WN, 32>, GemmShape<16, 8, 16>, Stages,
                                         cutlass::arch::OpMultiplyAdd>::ThreadblockMma;
    static constexpr int warps = M / WM * (N / WN) * S;
    union Storage {
        typename Mma::SharedStorage gemm;
        float split[M * N];
        B tile[M * (N + 8)];
    };
    __device__ __forceinline__ static void run(Args a, Storage &sm, int tile, int batch,
                                               int slice) {
        int tid = threadIdx.x, warp = tid / 32, lane = tid % 32;
        int row = batch * M, col = tile * N;
        int start = slice * a.width, end = min(start + a.width, a.k);
        typename Mma::IteratorA::Params pa{R(a.k)};
        typename Mma::IteratorB::Params pb{C(a.k)};
        typename Mma::IteratorA ia(pa, (E *)a.x, {a.m, end}, tid, {row, start});
        typename Mma::IteratorB ib(pb, (E *)a.w, {end, a.n}, tid, {start, col});
        Mma mma(sm.gemm, tid, warp, lane);
        typename Mma::FragmentC acc;
        acc.clear();
        mma((end - start) / (32 * S), acc, ia, ib, acc);
        __syncthreads();
        constexpr int size = WM * WN / 32;
        if constexpr (!QKV && S == 1) {
            // cuBLAS serial split-K on 32B at M=128 rounds the first half only.
            if (a.partitions == 1 && a.width < a.k) {
                B first[size];
#pragma unroll
                for (int i = 0; i < size; i++)
                    first[i] = B(acc[i]);
                acc.clear();
                typename Mma::IteratorA ax(pa, (E *)a.x, {a.m, a.k}, tid, {row, end});
                typename Mma::IteratorB bx(pb, (E *)a.w, {a.k, a.n}, tid, {end, col});
                Mma second(sm.gemm, tid, warp, lane);
                second((a.k - end) / 32, acc, ax, bx, acc);
#pragma unroll
                for (int i = 0; i < size; i++)
                    acc[i] += float(first[i]);
                __syncthreads();
            }
        }
        int part = warp / (warps / S);
        int offset = (warp % (warps / S)) * size * 32 + lane;
        if constexpr (S == 2) {
            if (part) {
#pragma unroll
                for (int j = 0; j < size; j++)
                    sm.split[offset + j * 32] = acc[j];
            }
            __syncthreads();
            if (!part) {
#pragma unroll
                for (int j = 0; j < size; j++)
                    acc[j] += sm.split[offset + j * 32];
            }
            __syncthreads();
        }
        if (!part) {
            int r = warp % (M / WM) * WM + lane / 4;
            int c = warp / (M / WM) * WN + lane % 4 * 2;
#pragma unroll
            for (int j = 0; j < size; j += 2) {
                int i = r + ((j / 4) % (WM / 16)) * 16 + (j % 4) / 2 * 8;
                int h = c + (j / 4) / (WM / 16) * 8;
                *reinterpret_cast<__nv_bfloat162 *>(sm.tile + i * (N + 8) + h) =
                    __floats2bfloat162_rn(acc[j], acc[j + 1]);
            }
        }
        __syncthreads();
        if constexpr (QKV) {
            static_assert(N == 128);
            for (int i = warp; i < M && i + row < a.m; i += warps)
                qkv_store(a, row + i, col, sm.tile + i * (N + 8));
        } else {
            constexpr int threads = warps * 32;
            for (int i = tid; i < M * N / 8; i += threads) {
                int r = i / (N / 8), c = i * 8 % N, idx = (row + r) * a.n + col + c;
                if (row + r < a.m) {
                    uint4 word = *reinterpret_cast<uint4 *>(sm.tile + r * (N + 8) + c);
                    if (a.partitions > 1)
                        *reinterpret_cast<uint4 *>(a.partials + slice * a.m * a.n + idx) = word;
                    else {
                        uint4 skip = *reinterpret_cast<uint4 *>(a.skip + idx);
#pragma unroll
                        for (int j = 0; j < 4; j++)
                            reinterpret_cast<__nv_bfloat162 *>(&word)[j] +=
                                reinterpret_cast<__nv_bfloat162 *>(&skip)[j];
                        *reinterpret_cast<uint4 *>(a.res + idx) = word;
                    }
                }
            }
            __syncthreads();
        }
    }
    static constexpr int rows = M, cols = N;
};
template <class Op> __global__ void project(Args a) {
    extern __shared__ __align__(16) unsigned char data[];
    auto &sm = *reinterpret_cast<typename Op::Storage *>(data);
    if constexpr (Op::input) {
        Op::run(a, sm, blockIdx.x, blockIdx.y, 0);
    } else {
        // Resident CTAs switch from column tiles to rows after the grid barrier.
        // All communication remains on the original P2P stream after this launch.
        int tiles = a.n / Op::cols, batches = (a.m + Op::rows - 1) / Op::rows;
        for (int i = blockIdx.x; i < tiles * batches * a.partitions; i += gridDim.x)
            Op::run(a, sm, i % tiles, i / tiles % batches, i / (tiles * batches));
        cooperative_groups::this_grid().sync();
        constexpr int threads = Op::warps * 32;
        for (int row = blockIdx.x; row < a.m; row += gridDim.x) {
            if (a.partitions > 1) {
                for (int col = threadIdx.x; col < a.n; col += threads) {
                    int idx = row * a.n + col;
                    float value = 0.f;
#pragma unroll
                    for (int i = 0; i < 5; i++)
                        if (i < a.partitions)
                            value += float(a.partials[i * a.m * a.n + idx]);
                    a.res[idx] = __hadd(B(value), a.skip[idx]);
                }
                __syncthreads();
            }
            if (a.n == 2048)
                post_norm<2048, threads>(a, row, sm.split);
            else
                post_norm<5120, threads>(a, row, sm.split);
        }
    }
}
template <class Op> int launch(Args a, cudaStream_t stream) {
    int bytes = sizeof(typename Op::Storage);
    if (bytes >= 48 * 1024) {
        auto ret =
            cudaFuncSetAttribute(project<Op>, cudaFuncAttributeMaxDynamicSharedMemorySize, bytes);
        if (ret)
            return ret;
    }
    dim3 grid(a.n / Op::cols, (a.m + Op::rows - 1) / Op::rows, a.partitions);
    if constexpr (!Op::input) {
        int active, dev, sms;
        auto ret = cudaOccupancyMaxActiveBlocksPerMultiprocessor(&active, project<Op>,
                                                                 Op::warps * 32, bytes);
        if (ret)
            return ret;
        if ((ret = cudaGetDevice(&dev)))
            return ret;
        if ((ret = cudaDeviceGetAttribute(&sms, cudaDevAttrMultiProcessorCount, dev)))
            return ret;
        int blocks = min(int(grid.x * grid.y * grid.z), active * sms);
        void *args[] = {&a};
        return cudaLaunchCooperativeKernel((const void *)project<Op>, blocks, Op::warps * 32, args,
                                           bytes, stream);
    }
    project<Op><<<grid, Op::warps * 32, bytes, stream>>>(a);
    return cudaGetLastError();
}
extern "C" int run_projection(Args *p, cudaStream_t stream) {
    Args a = *p;
    if (a.q) {
        if (a.width == 0) {
            a.width = a.k;
            return launch<Projection<true, 32, 128, 2, 32, 32, 3>>(a, stream);
        }
        if (a.m >= 512)
            return launch<Projection<true, 128, 128, 1, 64, 64, 4>>(a, stream);
        return launch<Projection<true, 64, 128, 1, 32, 64, 4>>(a, stream);
    }
    if (a.width == 0) {
        a.width = a.k;
        return launch<Projection<false, 64, 64, 2, 32, 32, 4>>(a, stream);
    }
    if (a.m >= 512)
        return launch<Projection<false, 128, 128, 1, 64, 64, 4>>(a, stream);
    if (a.n == 5120)
        return launch<Projection<false, 32, 128, 1, 32, 32, 4>>(a, stream);
    return launch<Projection<false, 64, 64, 1, 32, 32, 4>>(a, stream);
}
