# 离线复算

解压后在本目录运行 `python analyze.py`。推荐 Python 3.12、NumPy 2.5。只用 SQLite 和采样文件，不需要模型或显卡。`python interactive.py` 另需 markdown-it-py，会用系统中文字体重新生成时间轴。已交付的 HTML 内嵌 Noto Sans CJK SC 字体子集，许可见 OFL.txt。图表代码另需 Matplotlib 和中文字体。

软件记录的原生分析文件位于原服务器受限目录。此处 main/prefill.sqlite 为筛选后的同次采集。导出时保留 CUDA、NVTX、GPU Metrics 和相应内核名等，移除系统和进程环境、原始设备标识、进程输出等元数据。可用 sqlite3 或 Python 打开，不是 Nsight GUI 的原生报表。分析结果已同原始库逐文件比对。

# 原服务器采集脚本

仅用于另一次主动实验。run.sh 固定原服务器的 GPU 1、400 W、模型和环境路径，需先用 `g++ -std=c++17 -O2 -I/usr/local/cuda/include observe.cpp -lnvidia-ml -o observe` 编译采样器。在原服务器目录用 `bash run.sh 新目录名 8 4096` 启动。输出目录必须全新。交付的脚本在启动 Nsight 前额外缩减了传递的环境变量。分析脚本默认读取 main/，无需重跑采集。
