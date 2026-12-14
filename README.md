# A100 调频逆向与 Qwen3 Prefill 实测

2026 年 12 月 13–14 日 · 两张 NVIDIA A100-SXM4-80GB · 400 W · Linux 驱动 550.90.07 · VBIOS 92.00.45.00.05

**[本次 A100 完整对话](对话全文.md)**　·　[原 A800 对话](A800-对话全文.md)　·　[原 A800 交接说明](A800-交接.md)

建议先下载[逐档搜索回放](A100/05-vf/report.html)，再看[双卡 PMU 状态回放](A100/04-pmu/report.html)。HTML 内嵌所需数据，可下载到本地后直接用浏览器打开。每个阶段都有原交付 ZIP，解压后的代码、记录与图表也可直接在 GitLab 浏览。

## 主要结果

在单卡 Qwen3-32B BF16 prefill 中，两卡分别运行 8 × 4096 和换种子后的 16 × 2048。给定本轮测量、温度和动态 V/F 表，程序对 2046 个去重状态做离线选档，2041 个候选频率与驱动完全一致，另外 5 个相差 15 MHz。独立递推策略频率上限命中 2004 个状态。实际 GPC 还受其他约束，不能把这些命中率解释成仅凭模型输入对硬件时钟的预测精度。

早期报告中的“未直接取得”描述当时进度。后续已取得 GPU 1 和 GPU 0 的板级表，并通过驱动 GET 路径获取策略快照。各阶段是分次采集，时间轴不能混用。

| 阶段 | 入口 | 代码、证据和记录 | 原交付包 |
|---|---|---|---|
| 01 固件与离线复核 | [报告](A100/01-offline/GA100-offline.html) | [反汇编对照](A100/01-offline/offline/evidence) · [时序数据](A100/01-offline/offline/timing) | [ZIP](A100/archives/GA100-offline.zip) |
| 02 400 W 实验与 ROM 字段 | [说明](A100/02-gemm/README.md) · [报告](A100/02-gemm/report.html) | [GEMM 记录](A100/02-gemm/raw) · [ROM 字段](A100/02-gemm/rom) · [分析脚本](A100/02-gemm/scripts) | [ZIP](A100/archives/A100-GPU1-400W.zip) |
| 03 Nsight 和 NVML | [时间轴](A100/03-prefill/report.html) | [精简 SQLite 和遥测](A100/03-prefill/main) · [98 次降频](A100/03-prefill/Qwen3-Prefill-drops.csv) | [ZIP](A100/archives/Qwen3-Prefill-400W.zip) |
| 04 直接读取 PMU 策略快照 | [回放](A100/04-pmu/report.html) · [说明](A100/04-pmu/README.md) | [1018 个状态](A100/04-pmu/GA100-PMU-1018.csv) · [驱动证据](A100/04-pmu/evidence) · [采集器](A100/04-pmu/source) | [ZIP](A100/archives/GA100-PMU-live.zip) |
| 05 基础功耗与 V/F 选档 | [回放](A100/05-vf/report.html) · [说明](A100/05-vf/README.md) | [2046 个状态](A100/05-vf/GA100-VF-2046.csv) · [5 个偏差](A100/05-vf/output/misses.csv) · [逐档计算](A100/05-vf/replay.py) | [ZIP](A100/archives/GA100-VF-replay.zip) |

![候选工作点复算示例](A100/05-vf/GA100-VF-replay.png)

## 离线复核

在仓库根目录执行以下命令。已在 Linux、Python 3.12 和 NumPy 2.5.5 上测试。复核脚本使用临时副本，不向显卡提交工作。

```bash
sha256sum -c --quiet SHA256SUMS
python3 -m venv .venv
. .venv/bin/activate
python -m pip install numpy==2.5.5
python A100/check.py
```

各阶段脚本保留原目录结构。完整性以根目录 SHA256SUMS 为准，子目录清单只覆盖各自发布时的内容。原始材料中的绝对路径、采集命令和历史校验记录是实验环境记录。实卡采集依赖特定驱动、环境、模型权重和本机目录，不能直接套用到其他版本。早期 A800 分支的复算流程见 [A800-交接.md](A800-交接.md)。

[补充资料](A100/reference)包含实卡程序、PROM 读取源码、更新后的多扩展镜像解析器、两卡被动记录与复核日志。完整板卡镜像、设备唯一标识、原始诊断包、带进程环境的 Nsight 原生文件、未筛选的整块驱动缓冲和模型权重留在原机。入库版本保留复算所需的字段、只读证据和精简跟踪数据。
