# 双 A100 上的 Qwen3 投影融合实验

打开 `report.html` 可以离线切换模型、KV 格式和指标。静态报告见 `report.md`，图为 `latency.png`。原文为 MiniMax-M4 第 21 页 §3.3.1 的 “Fusing computation and communication in TP GEMMs”。

## 在本机重跑

代码使用本机已有的 SGLang 0.4.9.post6 环境和 /data/wly/models 内的两个模型。运行时会占用两张 A100。每个模型的多个实现共用一份权重，使用独立 CUDA Graph。此驱动适用于单批、无其他请求的离线测试，每个请求由控制文件切换模式。不要将它挂到并发服务。

在独立工作目录执行以下命令，保留已有结果。

```bash
mkdir rerun
cp *.py *.cu *.sh plans.json validated-extended.json rerun/
cd rerun
bash build.sh
bash run.sh Qwen3-30B-A3B
bash run.sh Qwen3-32B
bash fp8.sh
python analyze.py results
python analyze.py fp8
source /data/wly/astra/envs/activate.sh
python plot.py
python report.py
python dashboard.py
```

运行单一小样本可执行 `RUN_ROOT=smoke BATCHES=1,8 SHAPES=64x1,512x8 OUTPUT=32 REPS=1 bash run.sh Qwen3-32B`。完整报告生成器要求使用默认矩阵。设备特化代码只针对本机双 SM80、TP=2 且 DP=1 的上述模型，主测试覆盖 batch 1、8、32，当前配置要求单次 prefill 完成，限制上下文 9216，总 token 池 75776。输出长度至少为 2。

## 实现

从同一工作区的 `qwen-projection/page21` 移植已有 CUDA 和 SGLang 适配，复用此前 batch 1、8 的计算调度，新增大 batch 分块、扩展的跨卡信箱与计数器、prefill 融合后处理、阶段统计、NVML 记录和配对分析。所有报告数字取自本轮新运行。

- `fused.cu` 实现后处理以及 CUDA IPC 缓冲区。Prefill 同时产出连续 K/V 供 Triton 使用，并根据位置索引直写 KV 池。
- `tensorcore.cu` 实现带后处理的 QKV 和带归约的 O。batch 32 使用四组独立的八行 tile，两个 rank 经 NVLink 交换数据。该方式会增加权重读取和同步，未针对大 batch 做专门的共享权重优化。
- `probe.py` 用本机的原生线性层校准新增形状的切分和累加顺序。构建后可单独执行以重新生成 `plans.json`。随机输入的探测只用于选候选，最终一致性依据真实模型逐层验证和生成输出。
- `engine.py` 在子进程安装钩子，不修改系统 SGLang 安装。`measure.py` 发起完整生成，执行抽检、预热和交错测量。原生组也使用相同调度及事件记录。
- `matched` 表示 QKV、O 两处融合，`epilogue` 保留两个原生 GEMM 并融合后处理，`q_fused` 只将后处理并入 QKV，`o_fused` 使用单独的融合后处理和带归约的 O。FP8 组的 prefill 全部为原生。FP8 仅指 KV 存储格式。

## 数据文件

- `results/` 和 `fp8/` 中的 `summary.csv` 含三轮均值，阶段及整批耗时单位为 ms。gain_pct 为相同输入下相对原生的下降百分比。wall_wins 为严格加速次数，pair_min_pct 和 pair_max_pct 为三次独立配对的范围。energy_J 为双卡合计能耗。吞吐用固定 token 数除以平均耗时。
- `verification.csv` 含两卡各层核对、抽样 logits SHA-256 一致次数和 CUDA Graph 内核调用计数。配置、软件版本和库摘要在对应模型的 config.json、env.json、build.json。
- `trials.jsonl` 记录提示摘要、输出 token ID、起始单调时钟、墙钟耗时和两卡能量差。topic 为 0、3、6 的条目用于性能统计。91、92、93、94 分别为逐层验证、预热、Profiler 抽查和形状预热。
- `executed-rank*.jsonl` 通过 tag 与 trials 对应，包含 CUDA 事件耗时。主表使用 rank 0，另保存 rank 1。每个请求检查输出数量、长度、缓存命中和 decode 步数。
- `nvml.jsonl` 每行依次为主机单调时钟秒数、卡 0 数据和卡 1 数据。每卡依次为功率 W、SM MHz、已用 MiB、温度 °C 和利用率百分比。采样经主机时钟对齐。能耗来自独立的累计计数器。
- `kernels-rank*.jsonl` 只来自独立的 Profiler 抽查。计时运行排除 Profiler。此文件的内核时间不可相加代替完整请求延迟。
