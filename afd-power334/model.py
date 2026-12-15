"""Independent Qwen3 BF16 decoder. No HF remote code or downloaded weights."""

from pathlib import Path
import contextlib, json, math, os
from types import SimpleNamespace as NS
import torch as t
from safetensors import safe_open
from tokenizers import Tokenizer
from vllm.model_executor.layers.fused_moe.fused_moe import fused_experts, fused_topk
from vllm.vllm_flash_attn import flash_attn_varlen_func
import vllm._custom_ops as ops
import triton, triton.language as tl

D = t.bfloat16
MODEL_ROOT = Path(os.getenv("AFD_MODELS", "./models" if Path("./models").is_dir() else "/models"))


def load(kind, n=0):
    base = MODEL_ROOT / kind
    cfg = json.loads((base / "config.json").read_text())
    c = NS(**cfg)
    c.n = n or c.num_hidden_layers
    c.moe = kind == "moe"
    c.h = c.hidden_size
    c.q = c.num_attention_heads * 128
    c.k = c.num_key_value_heads * 128
    c.f = c.moe_intermediate_size if c.moe else c.intermediate_size
    assert c.head_dim == 128 and c.hidden_act == "silu" and c.rope_scaling is None
    index = json.loads((base / "model.safetensors.index.json").read_text())["weight_map"]
    with contextlib.ExitStack() as stack:
        files = {
            s: stack.enter_context(safe_open(base / s, framework="pt", device="cpu"))
            for s in set(index.values())
        }

        def w(name):
            key = name + ".weight"
            v = files[index[key]].get_tensor(key)
            assert v.dtype == D
            return v.cuda(0, non_blocking=True)

        def wcat(names):
            if not os.getenv("AFD_COMPACT"):
                return t.cat([w(name) for name in names])
            keys=[name+".weight" for name in names]
            parts=[files[index[key]].get_tensor(key) for key in keys]
            assert all(y.dtype==D for y in parts)
            z=t.empty(sum(y.size(0) for y in parts),parts[0].size(1),device=0,dtype=D)
            for dst,y in zip(z.split([y.size(0) for y in parts]),parts):
                dst.copy_(y,non_blocking=True)
            return z

        A = []
        F = []
        for i in range(c.n):
            p = f"model.layers.{i}."
            a = p + "self_attn."
            m = p + "mlp."
            A.append(
                dict(
                    inp=w(p + "input_layernorm"),
                    post=w(p + "post_attention_layernorm"),
                    qkv=wcat([a + j + "_proj" for j in "qkv"]),
                    o=w(a + "o_proj"),
                    qn=w(a + "q_norm"),
                    kn=w(a + "k_norm"),
                )
            )
            if c.moe:
                f = dict(
                    gate=w(m + "gate"),
                    up=t.empty(c.num_experts, 2 * c.f, c.h, device=0, dtype=D),
                    down=t.empty(c.num_experts, c.h, c.f, device=0, dtype=D),
                )
                for j in range(c.num_experts):
                    e = m + f"experts.{j}."
                    f["up"][j, : c.f].copy_(w(e + "gate_proj"))
                    f["up"][j, c.f :].copy_(w(e + "up_proj"))
                    f["down"][j].copy_(w(e + "down_proj"))
            else:
                f = dict(
                    up=wcat([m + j + "_proj" for j in ["gate", "up"]]), down=w(m + "down_proj")
                )
            F.append(f)
        theta = 1 / (c.rope_theta ** (t.arange(0, 128, 2, device=0).float() / 128))
        freqs = t.outer(t.arange(c.max_position_embeddings, device=0).float(), theta)
        head = dict(
            emb=w("model.embed_tokens"),
            norm=w("model.norm"),
            lm=w("lm_head"),
            rope=t.cat([freqs.cos(), freqs.sin()], 1).to(D),
        )
        t.cuda.synchronize(0)
    return c, A, F, head


def tokens(kind, B, L):
    tok = Tokenizer.from_file(str(MODEL_ROOT / kind / "tokenizer.json"))
    topics = [
        "gravity",
        "heat diffusion",
        "linear algebra",
        "poetry",
        "astronomy",
        "travel",
        "computer networks",
        "data analysis",
        "微积分",
        "材料学",
        "光学",
        "概率论",
        "历史",
        "音乐",
        "地理",
        "机器学习",
    ]
    rows = []
    for i in range(B):
        topic = topics[i % len(topics)]
        blocks = []
        for j in range(1, 2 + L // 12):
            x = (97 * i + 31 * j) % 1009
            blocks.append(
                [
                    f"Exercise {x}: give {1 + x % 7} examples of {topic}. State the assumptions clearly.\n",
                    f"第{x}题：请用{1 + x % 5}句话解释{topic}的基本概念，并列出例子。\n",
                    f"Notes on {topic}, item {x}. How would you compare {x % 9 + 1} different methods?\n",
                    f"关于{topic}，第{x}条笔记：整理下列数据 {x}, {x + 3}, {x * 7}。\n",
                ][(i // 16 + j) % 4]
            )
        row = tok.encode("".join(blocks), add_special_tokens=False).ids[:L]
        assert len(row) == L
        rows.append(row)
    return t.tensor(rows, dtype=t.long, device=0)


def rms(x, w, c):
    out = t.empty_like(x, memory_format=t.contiguous_format)
    ops.rms_norm(out, x.contiguous(), w, c.rms_norm_eps)
    return out


def meta(B, L, dev, prefill=False):
    q = L if prefill else 1
    return NS(
        B=B,
        L=L,
        q=q,
        positions=t.arange(L - q, L, device=dev).repeat(B),
        cuq=t.arange(B + 1, dtype=t.int32, device=dev) * q,
        cuk=t.arange(B + 1, dtype=t.int32, device=dev) * L,
    )


def project_qkv(x, a, head, kv, p, c, fusion=None):
    x = rms(x, a["inp"], c)
    if fusion is not None and fusion.do_qkv:
        return fusion.qkv(x, a, head, kv, p)
    y = x @ a["qkv"].T
    q, k, v = y.split((c.q, c.k, c.k), -1)
    q = rms(q.reshape(-1, 128), a["qn"], c).view(-1, c.q)
    k = rms(k.reshape(-1, 128), a["kn"], c).view(-1, c.k)
    ops.rotary_embedding(p.positions, q, k, 128, head["rope"], True)
    K, V = kv
    if hasattr(p, "table"):
        K[p.rows, p.positions] = k
        V[p.rows, p.positions] = v
    else:
        K[:, -p.q :].copy_(k.view(p.B, p.q, -1))
        V[:, -p.q :].copy_(v.reshape(p.B, p.q, -1))
    return q


def attention(x, a, head, kv, p, c, fusion=None, buffers=None):
    q = project_qkv(x, a, head, kv, p, c, fusion)
    K, V = kv
    if hasattr(p, "table"):
        y = flash_attn_varlen_func(
            q.view(-1, c.num_attention_heads, 128),
            K.view(-1, 16, c.num_key_value_heads, 128),
            V.view(-1, 16, c.num_key_value_heads, 128),
            1,
            p.cuq,
            p.capacity,
            seqused_k=p.used,
            block_table=p.table,
            causal=True,
            fa_version=2,
        )
    else:
        y = flash_attn_varlen_func(
            q.view(-1, c.num_attention_heads, 128),
            K.view(-1, c.num_key_value_heads, 128),
            V.view(-1, c.num_key_value_heads, 128),
            p.q,
            p.cuq,
            p.L,
            p.cuk,
            causal=True,
            fa_version=2,
        )
    return project_o(y.reshape(-1, c.q), x, a, c, fusion, buffers)


def project_o(y, x, a, c, fusion=None, buffers=None):
    if fusion is not None and fusion.do_o:
        if buffers is None:
            buffers = (t.empty_like(x), t.empty_like(x))
        return fusion.output(y, x, a, *buffers)
    res = x + y @ a["o"].T
    return rms(res, a["post"], c), res


def ffn(y, f, c, stats=None):
    if c.moe:
        weights, ids, _ = fused_topk(y, y @ f["gate"].T, c.num_experts_per_tok, True)
        if stats is not None:
            stats.append(ids.clone())
        return fused_experts(y, f["up"], f["down"], weights, ids)
    gu = y @ f["up"].T
    act = t.empty((y.size(0), c.f), device=y.device, dtype=D)
    t.ops._C.silu_and_mul(act, gu)
    return act @ f["down"].T


def prefill(ids, A, F, head, c):
    B, L = ids.shape
    cache = t.empty(c.n, 2, B, L, c.k, dtype=D, device=ids.device)
    last = []
    chunk = max(1, 2048 // L)
    assert B % chunk == 0 or B < chunk
    for start in range(0, B, chunk):
        batch = ids[start : start + chunk]
        x = head["emb"][batch.flatten()]
        p = meta(len(batch), L, ids.device, True)
        for i, (a, f) in enumerate(zip(A, F)):
            y, r = attention(x, a, head, cache[i, :, start : start + chunk], p, c)
            x = r + ffn(y, f, c)
        last.append(x.view(len(batch), L, -1)[:, -1].clone())
    return cache, t.cat(last)


def classify(x, h, c):
    return rms(x, h["norm"], c) @ h["lm"].T


@triton.jit
def _pack(x, out, scale, H: tl.constexpr, N: tl.constexpr):
    i = tl.program_id(0)
    j = tl.arange(0, N)
    idx = i * H + j
    v = tl.load(x + idx, j < H, other=0.0).to(tl.float32)
    s = tl.maximum(tl.max(tl.abs(v), 0), 1.0e-12) / 127.0
    q = tl.extra.cuda.libdevice.rint(v / s)
    tl.store(scale + i, s)
    tl.store(out + idx, q.to(tl.int8), j < H)


@triton.jit
def _unpack(q, s, r, x, H: tl.constexpr, N: tl.constexpr):
    i = tl.program_id(0)
    j = tl.arange(0, N)
    idx = i * H + j
    v = tl.load(q + idx, j < H, other=0.0).to(tl.float32) * tl.load(s + i)
    a = tl.load(r + idx, j < H, other=0.0).to(tl.float32)
    tl.store(x + idx, v + a, j < H)


def pack(x, out, s):
    _pack[(x.size(0),)](x, out, s, x.size(1), triton.next_power_of_2(x.size(1)))


def unpack(q, s, r, x):
    _unpack[(x.size(0),)](q, s, r, x, x.size(1), triton.next_power_of_2(x.size(1)))
