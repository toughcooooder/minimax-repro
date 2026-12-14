# 双 A100 复现 MiniMax-M4 的投影融合与解码流水线

本分支归档 2026 年 12 月 13 日在两张 A100-SXM4 80 GB 上的 Qwen3 实验，以及截至 12 月 14 日分支更名请求的[脱敏对话](CONVERSATION.md)。原文见 [MiniMax-M4 技术报告](artifacts/MiniMax_M4_Technical_Report.pdf)。对话中曾讨论的后续联合优化方案尚未在本轮做全模型验证。

## 结果索引

| 实验 | 结论 | 数据 |
|---|---|---|
| [TP=2 投影融合](m4-qwen/report.md) | BF16 下只融合 QKV 后处理，32B 和 30B-A3B 的端到端耗时分别平均下降 2.25% 和 3.72%。初版 QKV 和 O 双融合分别增加 8.84% 和 4.46%。 | [BF16](m4-qwen/results/summary.csv) · [FP8 KV](m4-qwen/fp8/summary.csv) · [离线交互报告](artifacts/Qwen3-A100.html) |
| [O GEMM 通信复核](m4-qwen/review/review.md) | 仅切换同一内核的通信归约分支，新协议在 24 次配对中均快于旧协议。与保留原生 O 的对照相比，独立编译的新版仅在 8/24 次中更快。 | [实现对比](m4-qwen/review/summary.csv) · [协议对比](m4-qwen/review/protocol/summary.csv) |
| [Attention–FFN 分离复测](afd-check/REVIEW.md) | 并发和输入长度均为 128。双微批流水相对双微批串行，30B-A3B 与 32B 的解码吞吐分别提升 32.35% 和 52.12%，仍低于双副本 DP2。 | [A100 和 A800 汇总](afd-check/results/verified.csv) · [本机逐步数据](afd-check/results/) |
| [单卡整宽 QKV 检查](afd-check/qkv_check.py) | 调整累加和舍入后，首层六种形状的原始投影与参考结果一致。调整归约后，Q 每组仍有 6 至 20 个元素不同。 | [原版](afd-check/results/qkv_check.csv) · [舍入](afd-check/results/rounding_check.csv) · [调度](afd-check/results/tp1_check.csv) · [归约](afd-check/results/reduction_check.csv) |

![两款 Qwen3 模型的端到端耗时变化](m4-qwen/latency.png)

## 如何解读

- §3.3.1 的 QK/O 融合与 §3.3.5 的持久化内核属于不同实现。O 投影复核借鉴了后者的带轮次标记通信。在 A100 上采用 8 字节记录，未实现整条持久化内核链。原文的约 8% 指整段优化，不能直接拿来与单项 O 的收益对比。
- §3.3.3 的 AFD 复测沿用[原实验分支快照](minimax-repro/README.md)，来自 [d8c61d3](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/commit/d8c61d3c7f4ff0a1d272266bf03d615e9c32a65d)。该目录保留原 A800 结果，供核对。A100 结果保存在 `afd-check/`。这里 Attention 只占一张卡，O 投影不需要 TP 跨卡归约。
- 投影实验的端到端时间从提交输入 ID 到收到生成 ID。AFD 统计预填充完成后的 24 步连续解码吞吐。两项指标不能直接相减。AFD 双微批串行、流水与 DP2 输出相同。本机 MoE 的 DP2 首 token 与 prefill 直接预测相符 126/128。

## 复核与复跑

[TP=2 环境与命令](m4-qwen/README.md) · [O 投影复跑](m4-qwen/review/README.md) · [AFD 复测说明](afd-check/REVIEW.md) · [原对话附件](artifacts/)

在仓库根目录可离线检查文件完整性与原始数据。下列校验使用 Python 标准库，不需要 GPU。最后一步会依照原始测量重建 AFD 汇总表。

```bash
sha256sum -c SHA256SUMS --quiet
(cd m4-qwen && python3 audit.py)
(cd m4-qwen/review && python3 analyze_review.py)
(cd m4-qwen/review/protocol && python3 analyze_review.py)
(cd afd-check && python3 verify.py)
```

运行模型需要另备本地权重。AFD 在 `afd-check/models/moe` 和 `afd-check/models/dense` 下分别读取 Qwen3-30B-A3B 和 Qwen3-32B。TP=2 驱动使用原机的 `/data/wly` 环境。归档保存了本次验证过的 SM80 编译产物与源码，换环境时请另建目录重新编译。不要在唯一的结果副本上直接复跑。
