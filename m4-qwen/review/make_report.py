from pathlib import Path
import csv
def read(prefix):
    rows=list(csv.DictReader(open(prefix+'summary.csv')))
    return {(r['model'],int(r['batch']),r['mode']):r for r in rows}
main=read('')
control=read('protocol/')
cases=[(m,b) for m in ('Qwen3-32B','Qwen3-30B-A3B') for b in (1,8,32)]
def table(header,lines):
    def row(fields):return '| '+' | '.join(map(str,fields))+' |'
    return '\n'.join([row(header),row(['---']+['---:']*(len(header)-1)),*[row(line) for line in lines]])
def val(data,s,m,field='wall_ms'):
    return float(data[s+(m,)][field])
def ms(data,s,m,field='wall_ms'):return f'{val(data,s,m,field):.1f}'
def gain(data,s,ref,metric='wall'):return f"{val(data,s,'tagged',metric+'_vs_'+ref):+.2f}%"
def wins(data,ref):return sum(int(data[s+('tagged',)]['wins_vs_'+ref]) for s in cases)
text=['''# Qwen3 双卡 O 投影复核

## 原文和旧代码的对应关系

[MiniMax-M4 技术报告](https://github.com/MiniMax-AI/MiniMax-M4/blob/main/docs/MiniMax_M4_Technical_Report.pdf) 在两个不同的实现中讨论了 O 投影。

- 第 20–21 页 §3.3.1 的 “Fusing computation and communication in TP GEMMs” 面向国产超节点小批量解码。QK 按输出维切，O 按输入维切，O GEMM 与 Reduce-Scatter 合并以省去独立归约对部分和的写回和重读。约 8% 是整段优化的端到端数字，文中没有给出 O 单项收益。
- 第 25–26 页 §3.3.5 “Persistent Megakernels” 和图 13 则明确写出 O 投影的 All-Reduce 由 Reduce-Scatter 和 All-Gather 组成。各卡向对方映射显存推送带轮次号的 16 字节记录，接收端一起读出标记与数据。下一层的归一化按需获取已完成的片段。这是另一套八卡持久化实现，不能直接把第 21 页的数字归给这里的协议。
- 旧版 tensorcore.cu 第 243–282 行按输出特征分配归约责任。数据写入对端后，各线程执行系统级内存栅栏，再同步线程块，由一个线程发信号。接收端轮询信号，未到达时调用 nanosleep，然后重新同步并读数据。回传归约结果再走一遍类似路径。双卡 32B 的 batch 1 每层有 320 个 16 列块，每块只传 32 字节有效部分和。batch 32 有 1280 个块。把通信写进同一 kernel 仍然会遇到这样的等待。
- 新版 tagged.cu 第 93–134 行保留归约归属与结果回传。A100 采用对齐的 8 字节系统作用域记录，一次存取两个 BF16 和一个 32 位轮次号。每种 batch 和模式使用独立 IPC 缓冲区。每条记录只由对应线程轮询，消除额外信号、显式系统栅栏和发送后的块级等待。仍有线程块同步、轮询、对端显存流量和独立的下游归一化。
- 这里的 A100 适配保留 TP=2、DP=1、BF16 权重和缓存。没有实现 16 字节记录、跨层持久化、按需消费下一层输入、DP 到 TP 的预处理重叠或 M4 的跨卡单头布局。也没有测量实际 HBM 事务数。不能用本次结果判定原报告的 8% 在相同平台能否成立。

## 第一组，完整生成实测

每个模型分别占用两张 A100-SXM4-80GB。输入每条 64 token，输出固定 32 token，关闭前缀缓存和重叠调度，原生 prefill，贪心解码。每种配置四组提示，按正序、逆序及轮换顺序交错。计时从向 SGLang 提交输入 ID 至全批输出 ID 返回，不含分词、反分词、HTTP、加载和图捕获。表中为四次墙钟均值，单位 ms。正百分比为延迟下降。

除纯原生外，各组均使用相同的原生 QKV GEMM 与融合后处理。对照保留原生 O GEMM 和 SGLang 归约。自写乘法保留 SGLang 归约。旧融合直接加载上轮二进制的 O 路径。新融合同时更改通信、按形状特化和部分指令安排。第四组数值列与第五组的差异不能全部归给某个同步指令。''']
text.append(table(['模型','B','纯原生','对照','自写乘法','旧融合','新融合','新版较旧版','新版较对照','新版较纯原生'],
    [[*s,*[ms(main,s,m) for m in ('native','epilogue','local','o_fused','tagged')],*[gain(main,s,m) for m in ('o_fused','epilogue','native')]] for s in cases]))
text.append(f'''新融合对旧融合赢 {wins(main,'o_fused')}/24 次，对只改变 QKV 后处理的对照赢 {wins(main,'epilogue')}/24 次。因此，旧实现存在可修复的性能损失，替换原生 O 仍缺少跨配置的稳定收益。小幅差异需结合四次配对的波动判断。

batch 32 另测了权重寄存器复用。常规分块为四个 8 行组，复用版本在同一 warp 内让一份权重片段服务四组 MMA。此改动同时减少并行块数、改变寄存器使用。仅凭重复加载指令无法推出 HBM 流量翻倍或性能损失。''')
text.append(table(['模型','四个 8 行组 ms','复用权重 ms'],[[s[0],ms(main,s,'tagged'),ms(main,s,'reuse')] for s in cases if s[1]==32]))
text.append('''## 第二组，同一个内核切换通信方式

protocol/tagged.cu 中的 flags 为运行时参数。两组执行同一个已编译的特化内核、相同的矩阵乘和权重布局，计算完一个 tile 后才分支。flags 组使用原有的分离信号与数据，tagged 组用带轮次标记的记录。两个路径的记录格式、轮询、BF16 打包加法及输出写入方式一起变化，因此测到的是整个通信与归约实现的影响。此组单独编译，不与第一组跨进程拼接计时。Decode 为 rank 0 CUDA 事件测量的 31 步总时间，包含调度空隙。''')
text.append(table(['模型','B','旧协议 decode ms','新协议 decode ms','decode 降幅','旧协议整批 ms','新协议整批 ms','整批降幅','整批加速次数'],
    [[*s,ms(control,s,'flags','decode_ms'),ms(control,s,'tagged','decode_ms'),gain(control,s,'flags','dec'),ms(control,s,'flags'),ms(control,s,'tagged'),gain(control,s,'flags'),str(int(val(control,s,'tagged','wins_vs_flags')))+'/4'] for s in cases]))
text.append(f'''新协议对旧协议整批加速 {wins(control,'flags')}/24 次。两组共 200 次计时生成。对每个配对逐 token 核对最终输出，并在独立的抽测中验证两卡各层 O 投影、连续四步全词表 logits 摘要及 CUDA Graph 内核调用。全部通过。两组原始计时、NVML、校验记录、Profiler 统计和驱动代码分别保存在主目录和 protocol 子目录。''')
Path('review.md').write_text('\n\n'.join(text)+'\n')
