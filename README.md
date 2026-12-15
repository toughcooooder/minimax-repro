# MiniMax-M4 §3.3.4 在 A100 上的降频与跨算子实验

2026 年 12 月 15 日 · 两张 A100 SXM4 80 GB · 每卡 400 W · BF16 · Qwen3-32B 与 Qwen3-30B-A3B

[原始实验对话](CONVERSATION.md) 保留从历史盘点、单卡复现、大输入复测、论文条件讨论到双卡 AFD 的完整问答。原论文见[技术报告第 23–25 页](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/artifacts/MiniMax_M4_Technical_Report.pdf)。相关的[投影融合与 AFD 实验](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100/3.3.3-afd-fusion)和 [A100 调频逆向](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100逆向)分别归档。

## 实验与数据

| 实验 | 主要观察 | 入口 |
|---|---|---|
| [单卡投影与后继算子](m4-power334/README.md) | 固定输出后，低功耗占位使后继算子耗时下降 2.20% 和 0.99%。真实 O 优化只在 30B-A3B 的 4,096 行上稳定缩短 prefill 约 0.9%。 | [汇总](m4-power334/summary.csv) · [数值核验](m4-power334/numeric.csv) · [报告](m4-power334/report.html) |
| [增大输入和批量](m4-power334-large/README.md) | 32B 在 16 × 2,048 下，单层 FFN 首尾频差中位数为 52–55 MHz。总量相同、改用 8 × 4,096 后达到 79–80 MHz。 | [逐层数据](m4-power334-large/layers.csv) · [两轮复测](m4-power334-large/ffn.csv) · [报告](m4-power334-large/report.html) |
| [双卡 AFD 与功率限制](afd-power334/README.md) | 同样拆批下，32B 的分卡解码流水提高吞吐 51.87%，FFN 卡功率限制标志占采样的 98.3%。扩展到 prefill 后，流水使整段耗时下降 26.75%。 | [汇总](afd-power334/summary.csv) · [配对差](afd-power334/contrast.csv) · [交互时间轴](afd-power334/report.html) |
| [补充实验与对话](observations/README.md) | 2026 年 12 月 13 日独立测量 MMA 降频、恢复时间和不同后继算子的敏感度，提供 PMU 数据与升频对照。 | [原始对话](observations/CONVERSATION.md) · [恢复记录](observations/recovery/README.md) |

![两卡的功率与重叠](afd-power334/AFD.png)

论文 §3.3.3 讨论解码。将 AFD 扩展到 prefill 是本次为检验功率影响所做的实验设计。两卡各有限额，降低 Attention 卡的 O 投影负载没有让 FFN 卡明显升频。本机没有复现报告所述接近 6% 的多层 prefill 加速。各组结果只适用于报告中的模型、负载和测量条件。

## 离线复核

下载对应目录的 HTML 后可在本地浏览器中查看。解码与 prefill 的结果分开记录。使用 Python 3.11 和 NumPy，在分支根目录执行以下命令。各脚本会重新写入派生表，建议在新副本中运行。

```bash
sha256sum -c SHA256SUMS --quiet
(cd m4-power334 && python3 analyze.py)
(cd m4-power334-large && python3 summarize.py && python3 high.py)
(cd afd-power334 && python3 analyze.py)
```

每个目录保留源码、实验条件、原始测量和局部 SHA256SUMS。模型权重、主机运行环境和未筛选的系统跟踪不在仓库内。交互报告中的设备角色和时间窗以该报告为准。
