# 双卡 O 投影复核

先看 review.md。主目录是第一组实验，protocol 子目录是第二组。两组使用相同的模型、相同的输入与输出长度。需要本机 /data/wly/astra/envs/activate.sh、/data/wly/models 下的模型和两张互联 A100。

在压缩包解压目录执行下列命令，新建独立目录重测，避免覆盖已有记录。

```bash
set -e
mkdir -p rerun/protocol
cp *.cu *.py *.sh plans.json rerun/
cp protocol/*.cu protocol/*.py protocol/*.sh rerun/protocol/
cp protocol/plans.json rerun/protocol/
cd rerun
for study in . protocol; do
    (
        cd "$study"
        bash build.sh
        bash compile.sh
        bash run_review.sh
        python analyze_review.py
    )
done
python make_report.py
```

每种配置四次配对。summary.csv 是每种模式的均值，wall_vs 和 dec_vs 开头的列为相对相应模式的墙钟或解码降幅百分比。paired.csv 记录每轮耗时 ms 及两卡总能耗 J。verification.csv 保存独立诊断的 logits 校验、核对的 O 元素个数和内核计数。每轮完整输入摘要、输出 ID、CUDA 事件、NVML 和 Profiler 统计保存在相应 results 目录。nvml.jsonl 每行是单调时钟秒数和两卡各自的功率 W、SM MHz、已用显存 MiB、温度 °C 和利用率百分比。

第一组模式名对应关系如下。

- native 为纯原生。
- epilogue 只融合 QKV 的后处理，是隔离 O 改动的基线。
- local 采用特化的自写 O 乘法加 SGLang 归约，验证阶段先比较未归约的部分和。
- o_fused 调用上一轮的 O 融合内核。
- tagged 使用特化 O 乘法和新归约协议。
- reuse 在 batch 32 将四组 token 放入同一线程块复用权重。batch 1 和 8 的实现与 tagged 一致，只有预热和诊断。

第二组的 flags 和 tagged 在同一个 CUDA 内核内选择不同通信分支。二者都用融合 QKV 后处理。由于增加运行时分支会改变编译器寄存器分配等行为，第二组只在组内比较。两组都保留原生 prefill。分析脚本验证输出逐 token 一致、诊断 logits 摘要和逐层投影数值，校验失败时不生成正式汇总。为重跑时使用相同二进制摘要，分析步骤校验本轮在 build.json 实际记录的哈希值。
