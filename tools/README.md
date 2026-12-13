# 工具与复核路径

## 直接复算

在仓库根目录执行 `sh tools/offline.sh`。依赖安装和输出说明见 [根目录交接文档](../README.md)。脚本只读取本地输入、运行分析和更新派生文件。单独运行 `python3 tools/check_release.py` 不会重写结果。

## 从 GSP 文件重建

自行准备对应的 NVIDIA 550.144.03 驱动包中的 `gsp_tu10x.bin`，原始文件 SHA-256 为 `e088d910e9c5efcc9d24a5a7fbe62cc37e440dfd696ff8541297a3d302f6edea`。脚本会先验证散列。保留 Python 断言，避免使用 `-O`。以下命令从仓库根目录运行，构建需 C 编译器和 CMake。

```bash
GSP=/path/to/gsp_tu10x.bin
cmake -S tools/envy-standalone -B tools/build
cmake --build tools/build -j 4
python3 A800-DVFS-静态重建/reconstruct.py "$GSP"
python3 A800-DVFS-静态重建/板级追溯/trace.py "$GSP"
python3 A800-DVFS-静态重建/render.py
git diff --exit-code -- 'A800-DVFS-静态重建/**/*.asm'
```

`reconstruct.py` 允许通过 `ENVYDIS` 指定另一个可执行文件。重编译后的二进制散列可能不同，因而 `manifest.txt` 和内嵌它的 HTML 也可能变化。比较静态输出时请核对五份 `.asm` 和 `板级追溯/字节核验.txt`。

- `envytools/` 来源为 [envytools](https://github.com/envytools/envytools/tree/f102b82381f3f11cee113d16374c87091db039d9) 的 `include`、`util`、`easm`、`envydis` 和 `COPYING`。`envy-standalone/` 是本分支的最小构建入口，仅生成反汇编器。
- Python 包 `capstone==5.0.9` 在本次环境内报告 `cs.__version__` 为 `5.0.7`。GSP 使用 RV64 解码，PMU 使用 Falcon 解码。设备代码不在主机上执行。
- REA 用于固件身份、节表和证据清单。`rea/` 保存 [rea-agents](https://github.com/morluto/rea) 7.0.0 的 npm 锁文件、发布包内的 v63 skill 文档和 MIT 许可证。可在 `tools/rea/` 执行 `npm ci` 后调用 `./node_modules/.bin/rea --help`。没有复制个人安装配置。反汇编由上面两种解码器完成。
- 对照资料包括同版 [NVIDIA 开放内核模块](https://github.com/NVIDIA/open-gpu-kernel-modules/tree/550.144.03) 和本地 nvgpu 源码中的同名结构，文件列表见 [复核说明](../A800-DVFS-静态重建/复核说明.md)。

## 研究时用到的短脚本

下面在 `tools/` 运行。`GSP` 为绝对路径。`prepare.py` 将已校验的 `.fwimage` 和随库 Falcon 清单放到本地工作目录。查找结果需回到对应指令核对。

```bash
cd tools
python3 work/prepare.py "$GSP"
work/run 54d499c 54d4a84      # RV64 地址范围，十六进制
work/q 1813b 18180           # Falcon 应用 PC，十六进制
python3 work/find.py         # 描述符候选
python3 work/unpack.py       # 本地解压选中图像并输出散列
work/run > work/rxref        # 生成引用候选
python3 work/sref.py 'ucode_image'
```

`work/imm.py` 的参数使用十进制整数，查找配对立即数。`work/rxref` 依靠相邻指令形状推断，不提供完整控制流证明。中间图像、提取的 ELF 和交叉引用缓存已列入忽略项。

## 板级解析与采集

`板级追溯/verify.py` 默认仅测试合成字节。`inventory.py INPUT_DIR` 仅检查显式选择的本地目录，生成 `inventory.local.json`。用 `verify.py --inventory INPUT_DIR` 复核命中。扫描大型压缩文件可能消耗较多内存。`observations.py` 从仓库内 `A800-调频反汇编/` 和 `Downloads/` 读取随附的 14 份输入。

实卡程序和计划在 `A800-DVFS-实卡/`。原采集环境使用 CUDA 12.4、cuBLAS、NVML 和 `nvidia-smi`。采集入口改为从 `A800_GPU_UUID` 取目标，保留原板总线和 VBIOS 断言。`remote`、`upload`、`fetch` 需显式设置 `A800_HOST` 和 `A800_DIR`。这些工具只为还原采集方式而保留，离线复算不会调用它们。为新卡采集时请另建数据目录并按新板条件核对断言。
