# A100 降频与恢复补充证据

[原始实验对话](CONVERSATION.md) · [MiniMax-M4 主实验](../README.md) · [A100 逆向与板级数据](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A100逆向)

2026 年 12 月 13 日的独立微基准。两张 A100，400 W。这些实验与 MiniMax 的模型运行分开采集，不能按同一时间轴拼接。这里保留研究报告、主要测量表和图表。

| 研究问题 | 报告与数据 |
|---|---|
| 哪些负载会两段降频 | [Observation 1](obs1/README.md) · [运行记录](obs1/results/runs.csv) · [策略状态](obs1/results/states.csv) · [图表](obs1/results/A100.html) |
| 脉冲长度如何影响恢复 | [Observation 2](obs2/README.md) · [运行记录](obs2/results/runs.csv) · [PMU](obs2/results/pmu.csv) · [图表](obs2/results/Observation2.html) |
| 后继 GEMV 对频率的敏感度 | [Observation 4](obs4/README.md) · [比较](obs4/results/comparison.csv) · [逐窗吞吐](obs4/results/windows.csv) · [图表](obs4/results/Observation4.html) |
| 策略回放和实卡对照 | [离线分析](recovery/offline.md) · [43 段回放](recovery/A100-alpha75-43.csv) · [96 次实卡对照](recovery/README.md) · [升频记录](recovery/A100-Runtime-rises.csv) |

回放中策略上限到顶的中位数由 145.12 ms 变为 81.01 ms。实卡对照没有让修改后的增益生效。此处不提供固件镜像或修改工具。
