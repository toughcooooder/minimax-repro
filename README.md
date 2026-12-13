# minimax复现

按硬件平台和报告章节组织 MiniMax-M4 复现实验。`main` 保存索引，各实验分支独立提供代码、结果和复跑说明。

| 平台 | 章节 | 实验分支 | 模型 |
|---|---|---|---|
| 2 × A800 80 GB（NV8） | §3.3.3 解码阶段 Attention–FFN 分离、微批聚合与流水线 | [A800/3.3.3-attention-ffn-disaggregation](https://ipads.se.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/A800/3.3.3-attention-ffn-disaggregation) | Qwen3-30B-A3B、Qwen3-32B |

```bash
git switch A800/3.3.3-attention-ffn-disaggregation
python3 summarize.py
```

分支 README 说明硬件、依赖、测量边界和复跑步骤。模型权重不随仓库发布。
