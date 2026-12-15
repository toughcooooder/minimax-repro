# MiniMax-M4 复现实验与 GPU 调频研究

`main` 是实验索引。各分支保存独立的源码、测量记录、报告和复核步骤。模型权重需另行准备。

## A100 研究导航与原始对话

2026 年 12 月 15 日更新。两张 A100 SXM4 80 GB，NV12 互联。模型实验采用 Qwen3-32B 和 Qwen3-30B-A3B。各对话保留当时的提问、进度和答复，已移除登录信息。后续复核可能修正早期判断，数据以对应实验报告为准。

| 研究方向 | 本机结果 | 原始对话 |
|---|---|---|
| [§3.3.1 QKV 与 O 融合](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/m4-qwen/report.md) | [多版投影对照](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100复现minimax报告3.3.1) · [O GEMM 通信复核](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/m4-qwen/review/review.md) | [查找 MiniMax 技术报告（12 月 13 日）](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/CONVERSATION.md) |
| [§3.3.3 Attention–FFN 流水线](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/afd-check/REVIEW.md) | [A100 与 A800 复测数据](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/afd-check/results/verified.csv) | [流水线复测与单卡 QKV 检查](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/CONVERSATION.md) |
| [流水线叠加 QKV 和 O 融合](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100/3.3.3-afd-fusion) | [全模型验证](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.3-afd-fusion/REPORT-SM80.md) · [计时汇总](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.3-afd-fusion/measurements/summary.csv) | [完成 MiniMax 对话遗留的三项任务](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.3-afd-fusion/CONVERSATION.md) |
| [§3.3.4 降频与跨算子优化](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100/3.3.4-power) | [单卡对照](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.4-power/m4-power334/README.md) · [大输入复测](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.4-power/m4-power334-large/README.md) · [双卡 AFD](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.4-power/afd-power334/README.md) | [从单卡到双卡 AFD](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.4-power/CONVERSATION.md) · [MMA 降频与 PMU 调节](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.4-power/observations/CONVERSATION.md) |
| [功率、电压、频率逆向](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100逆向) | [PMU 状态](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100逆向/A100/04-pmu/README.md) · [V/F 选档](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100逆向/A100/05-vf/README.md) · [降频恢复对照](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100/3.3.4-power/observations/README.md) | [在服务器跑通 minimax-repro](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100逆向/对话全文.md) |

**新实验的关键结果**　双卡流水线叠加融合的三个优化组共 147,456 个生成位置与各自基线一致。§3.3.4 双卡实验中，相对同样拆批的分卡串行，32B 解码吞吐提升 51.87%，FFN 卡软件功率限制标志从 0% 升至 98.3% 的采样点。将 AFD 扩展到 prefill 后，32B 整段时间缩短 26.75%。这是流水调度的收益，单独替换 O 投影未复现论文近 6% 的加速。

## MiniMax-M4 早期复现分支

两组实验均使用 Qwen3-32B 和 Qwen3-30B-A3B。章节编号对应 [MiniMax-M4 技术报告](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/artifacts/MiniMax_M4_Technical_Report.pdf)。

| 实验分支 | 平台与内容 | 报告与数据 |
|---|---|---|
| [A100复现minimax报告3.3.1](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100复现minimax报告3.3.1) | 2 × A100 SXM4 80 GB（NV12）。§3.3.1 QKV 与 O 投影融合，另含 §3.3.5 通信协议对照、§3.3.3 流水线复测及单卡 QKV 数值检查。 | [投影实测](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/m4-qwen/report.md) · [O GEMM 复核](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/m4-qwen/review/review.md) · [双平台对照](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/afd-check/results/verified.csv) · [对话](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100复现minimax报告3.3.1/CONVERSATION.md) |
| [A800/3.3.3-attention-ffn-disaggregation](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A800/3.3.3-attention-ffn-disaggregation) | 2 × A800 PCIe 80 GB（NV8）。§3.3.3 解码阶段 Attention–FFN 分离、微批聚合、流水线与 INT8 回传。 | [复现说明](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A800/3.3.3-attention-ffn-disaggregation/README.md) · [连续解码](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A800/3.3.3-attention-ffn-disaggregation/results/decode.csv) · [分阶段耗时](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A800/3.3.3-attention-ffn-disaggregation/results/stages.csv) |

- **投影融合**记录从提交输入 token ID 到整批输出返回的时间。双 A100 的 BF16 测试中，保留原生 GEMM、只融合后处理，两个模型的平均端到端耗时分别下降 2.25% 和 3.72%。初版 QKV 与 O 双融合均出现回退。
- **解码流水线**统计预填充完成后的连续解码吞吐。双 A800 的四组负载中，双微批流水相对同样拆批的串行方案提速 26.7%–71.1%，各组最快的分离方案仍低于双副本数据并行（DP2）。

## GPU 功率、电压与频率

| 研究分支 | 平台与内容 | 报告与数据 |
|---|---|---|
| [A100逆向](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100逆向) | A100 SXM4 80 GB，400 W。覆盖固件分析、GEMM、Qwen3-32B 预填充、PMU 策略快照和电压频率选档复算。 | [五个阶段](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100逆向/A100) · [选档复核](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100逆向/A100/05-vf/README.md) · [2,046 个状态](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100逆向/A100/05-vf/GA100-VF-2046.csv) · [对话](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A100逆向/对话全文.md) |
| [A800逆向](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A800逆向) | A800 PCIe 80 GB，300 W。覆盖板级参数追溯、功率策略分析、BF16 GEMM 布局与稳态 SM 频率验证。 | [板级追溯](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A800逆向/A800-DVFS-静态重建/板级追溯/板级参数追溯.md) · [实卡实验](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A800逆向/A800-DVFS-实卡/README.md) · [对话](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/blob/A800逆向/对话全文.md) |

调频结果依赖显卡、功率上限、驱动版本和负载。跨平台比较前，请先查看对应分支的实验条件。

## 本地复核

在已克隆的仓库中，先用 `git fetch origin` 更新分支，再用 `git branch -r` 查看远端分支。以下示例用 A800 分支保存的原始数据重算解码结果。

```bash
git switch A800/3.3.3-attention-ffn-disaggregation
python3 summarize.py
```

其他实验请按各分支 README 中的依赖和命令复核。离线交互报告可下载 HTML 文件后在浏览器中打开。
