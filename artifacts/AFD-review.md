# MiniMax-M4 §3.3.3 仓库复核

检查对象为 [实验分支提交 d8c61d3](https://ipads.sjtu.edu.cn:1312/LuyangWei/minimax-repro/-/tree/d8c61d3c7f4ff0a1d272266bf03d615e9c32a65d)。以该提交的源码为准，主分支为实验索引。仓库的 26 项 SHA-256 校验及 summarize.py 均通过，重算后 Git 工作树干净。

## 复现范围

- engine.py 89–181 行将 GPU 0 作为 Attention 端，GPU 1 作为 FFN 端。两条计算流和两条发送流用事件管理跨层依赖。serial 开关决定是否在每个微批后立即等回传。相邻的 agg 个微批写到一个连续的 FFN 输入区间，F 端只调一次 FFN。
- rolling.py 88–96、135–174 行切换双副本和分离路径，进行真实的连续解码。A4F2 指每层四次注意力和两次 FFN，两个 GPU 各有一个计算角色。分离后释放另一侧的冗余权重。
- §3.3.3 第 22–23 页式 (20) 的关键扩展是多个 Attention rank 汇入固定宽度的专家并行组。此处只在同一 A rank 上跨时间合批。INT8 量化的是本地专家合并后的返回向量。MSA2、多 A rank 聚合、跨微批共享专家、EP8/16/32 最优点及多 rank combine 瓶颈未复现。稠密 32B 仅作对照。
- 仓库的计时是固定请求集合的 decode，含模型末端和贪心选词，排除 prefill 等。rolling.py 35–66 行以三轮各自 24 步均值的中位数计吞吐，首步重算提示末 token。不能把吞吐提升解释为完整请求延迟降幅。两卡分离无法自然复现报告 §3.3.1 的 O 跨卡归约。

## 可接入的算子

model.py 143–180 行先做整宽 QKV、Q/K RMSNorm、RoPE、KV 写入和 FA2，随后做整宽 O 投影、加残差和 RMSNorm。engine.py 143–150 行把归一化结果复制到 GPU 1。O 投影只在 GPU 0 上算一次，每个 token 没有其他 rank 的部分和。可尝试消除 y 和 res 的额外拷贝，或融合 O 后处理并让输出直接落入发送缓冲区。需要保留 residual 供 F 回传后相加。A→F 传输与 TP Reduce-Scatter 语义不同。原 O 融合要在 Attention TP≥2 的实现上验证，专用 F 卡再占一张卡。

原 m4-qwen/engine.py 50、115 行要求 DP=1、TP=2。仓库的 30B-A3B 与 32B 分别使用 5120 和 10240 列 QKV、4096 和 8192 列 O 输入，均为原 TP2 单卡宽度的两倍。旧版 QKV 融合的调度只按 hidden size 和 batch 查询，切换宽度后要重新校准累加顺序。旧版三角函数表接口为 FP32，仓库为 BF16。KV 位置须由当前微批的行和位置换算成相对于当前缓存起点的槽号。不能直接沿用 SGLang 的 out_cache_loc。两份模型的 KV 维数和微批数也不相同。

## 本机复测

保留原提交不改。在 /root/codex-work/afd-check 单独复制 engine.py、model.py 和 rolling.py，只改 model.py 读取模型的根目录。两款模型的 config.json 与分片索引哈希和原仓库记录相同。使用本机已有 PyTorch 2.7.0+cu126、vLLM 0.9.2、A100-SXM4 80GB × 2（NV12），原仓库为 A800 PCIe × 2（NV8）及 vLLM 0.11.2。只在本机复测 128 并发、128 输入、24 步的两个全层模型。results/verified.csv 同时收录仓库 A800 和本机 A100 结果，source 列区分来源。pipeline_pct 以 A2F2 串行为基准，aggregate_pct 以 A4F4 为基准，best_vs_dp_pct 以 DP2 为基准。

| 模型 | DP2 | A2F2 串行 | A2F2 流水 | 流水提升 | A4F4 → A4F2 吞吐提升 |
|---|---:|---:|---:|---:|---:|
| Qwen3-30B-A3B | 4647 | 2179 | 2884 | 32.35% | 58.03% |
| Qwen3-32B | 2570 | 1189 | 1809 | 52.12% | 87.89% |

前三个数据列单位为 token/s。两模型上 A2F2 串行、流水与 DP2 的 6144 个生成 token 全部一致，A4F2 与 A4F4 也逐 token 相同。所有分离配置中最快的是 A1F1，仍比 DP2 低约 20%。本机 MoE 的 DP2 首 token 与 prefill 直接预测相符 126/128，稠密模型为 128/128。MoE 的差异在基线就出现，未归因于流水线，也没有以此判断精度好坏。

## QKV 迁移检查

使用第 0 层真实权重，取 128 token 提示末位的 embedding 和 RMSNorm，按微批 32、64、128 构造输入，位置固定 127。KV 槽位使用独立 160 行容量。以本机仓库的 vLLM 路径为参考。以下仅检查首层，未替换完整解码中的投影。

- results/qkv_check.csv 记录旧实现。先转成 CUDA 入口需要的 FP32 三角表。MoE 的 32、64 行原始投影完全相同，但 Q/K 后处理有差异。32B 在这两个形状的原始投影分别有 87756 和 932 个元素不同。微批 128 未配置旧调度。
- results/rounding_check.csv 在局部副本中调整归一化和旋转乘积的 BF16 舍入。results/tp1_check.csv 进一步用整宽权重搜索切分与累加顺序，六种原始投影在该样本上均逐元素一致。后处理后每组仍有 6–21 个 Q 元素不同，K/V 相同。调参和检查用的是同一批首层样本，后续仍应验证其他层和位置。
- results/reduction_check.csv 额外试验将平方和分四组归约。六组原始投影及 K/V 一致，Q 仍各有 6–20 个元素不同。对应 QKV 合并相对 L2 误差最大 2.50×10⁻⁵。尚未证明全层逐 token 一致或有端到端收益。

## 判断

优先在该分支验证 A 侧单卡 QKV 与 O 后处理，用同一调度、同一微批的原版作对照。对跨卡 O + Reduce-Scatter，应另保留 TP2 基线。如果希望同时保留物理分离的 FFN 池和双卡 Attention TP，至少需要三张卡。A/F 分离本身并非 §3.3.1 的前置条件。

复核目录为 /root/codex-work/afd-check，原仓库位于其同级 minimax-repro。运行 bash run.sh moe dense 会覆盖本地复测文件。python verify.py 重算结果。首层诊断脚本依赖本机 m4-qwen 的 CUDA 库及 env.sh 指定的环境。汇总包只含复核记录、检测脚本和局部改动，不含原仓库、权重或访问凭据。
