# 双 A100 上的 AFD 流水线与 QKV、O 投影联合实验

2026 年 12 月 13 日 · 两张 A100 SXM4 80 GB · Qwen3-32B 和 Qwen3-30B-A3B · BF16

[原始实验对话](CONVERSATION.md) · [完整报告](REPORT-SM80.md) · [配置与复跑](SM80.md) · [性能汇总](measurements/summary.csv) · [离线交互图表](measurements/dashboard.html)

在 A800 分支的 [d8c61d3](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/commit/d8c61d3c7f4ff0a1d272266bf03d615e9c32a65d) 上加入适配 SM80 的投影内核，保留原版、仅 QKV、仅 O 和联合四组。解码时 GPU 0 做 Attention，GPU 1 做 FFN。A2F2 每层切成两个 Attention 微批，A4F2 切成四个，FFN 都调用两次。这里的 O 投影在一张卡内完成，和 §3.3.1 的 TP=2 归约实验分开计量。

## 主测试点

并发 128、输入 128、生成 24 个 token。表中是包含 prefill 的完整请求耗时降幅，正值表示相对同调度原版加速。

| 模型 | 调度 | 仅 QKV | 仅 O | 联合 |
|---|---|---:|---:|---:|
| 32B | A2F2 | −0.70% | −1.90% | −2.62% |
| 32B | A4F2 | −0.23% | −1.38% | −1.73% |
| 30B-A3B | A2F2 | +1.75% | −1.30% | +0.93% |
| 30B-A3B | A4F2 | +1.78% | −1.44% | +0.78% |

三种优化在全部测试形状的 147,456 个贪心生成位置均与各自基线匹配。独立计时看得见 QKV 加速，但 FFN 与 Attention 重叠，连续解码吞吐提升很小。

## 如何查看和验证

- A100 数据在 [measurements](measurements/)，含逐批计时、生成位置、重复轮、独立算子和 [Nsight 重叠摘要](measurements/profile.csv)。原始 A800 说明与数据保留在 [README-A800.md](README-A800.md) 和 [results](results/)。
- [源码补丁](AFD-SM80.patch) 与 [实验源码](projections.cu) 同时保留，当前分支已应用补丁。重新应用时应从 d8c61d3 的干净工作树开始。
- [§3.3.4 的后续实验](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100/3.3.4-power) 另测分卡流水、功率和时钟。两次测试的输入、批量和计时范围不同。

在本分支根目录离线复算，无需模型权重或 GPU。

```bash
sha256sum -c SHA256SUMS --quiet
python3 summarize_sm80.py
```
