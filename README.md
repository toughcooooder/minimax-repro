# MiniMax-M4 复现实验与 GPU 调频研究

`main` 是实验索引。各分支保存独立的源码、测量记录、报告和复核步骤。模型权重需另行准备。

## MiniMax-M4 报告复现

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
