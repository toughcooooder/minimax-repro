from analyze import *
from base64 import b64encode
import html
names={'q_fused':'QKV 融合','o_fused':'后处理 + O','matched':'双融合','epilogue':'只融合后处理','native':'原生'}
models=['Qwen3-32B','Qwen3-30B-A3B']
cache={'results':'BF16','fp8':'FP8 E5M2'}
def fmt(v):return f'{v:+.2f}%'
out=[]
put=out.append
def section(title,content):
    put('## '+title+'\n\n'+content+'\n')
def table(head,body):
    def line(row):return '| '+' | '.join(map(str,row))+' |'
    put(line(head))
    put(line(['---']+['---:']*(len(head)-1)))
    for row in body:
        assert len(row)==len(head)
        put(line(row))
    put('')
data={}
check=[]
for folder in cache:
    for model in models:
        path=Path(folder,model)
        rs,diag=read_run(path)
        assert json.loads((path/'sequence-gate.json').read_text())['passed']
        assert all(r['pairs']==3 and r['output']==(64 if folder=='results' else 32) and r['exact_sequences']==r['sequences'] for r in rs)
        assert all(r['logits_exact_of_4']==4 for r in diag)
        assert len(rs)==(30 if folder=='results' else 15)
        data[folder,model]=rs
        for arm in (['matched','epilogue'] if folder=='results' else ['matched','epilogue','q_fused','o_fused']):
            arm_rows=[r for r in rs if r['mode']==arm]
            seq=sum(r['sequences'] for r in arm_rows)
            verify=[r for r in diag if r['mode']==arm]
            n=sum(r['matched_elements'] or 0 for r in verify)
            check.append([cache[folder],model,names[arm],f'{seq}/{seq}',f'{4*len(verify)}/{4*len(verify)}',f'0 / {n:,}' if n else '未单独抽检'])
put('# 双 A100 上的 Qwen3 投影融合复现\n')
put('对照 MiniMax-M4 技术报告第 21 页（§3.3.1），测试 Qwen3 的 QKV 投影与后处理融合、O 投影与跨卡归约融合。§3.3.3 讨论 Attention–FFN 分离。本文没有启用这种分离。\n')
def wins(arm):
    return sum(r['wall_wins'] for m in models for r in data['results',m] if r['mode']==arm)
def example(arm):
    return fmt(next(r['wall_ms_gain_pct'] for r in data['results',models[0]] if r['mode']==arm and r['batch']==32 and r['input']==64))
rec='建议优先保留原生投影和归约，使用独立融合后处理。' if wins('matched')==0 and wins('epilogue')==60 else ''
put(f"**结论**　BF16 共 60 组配对，双融合有 {wins('matched')} 组快于原生，只融合后处理有 {wins('epilogue')} 组快于原生。{rec}以 32B、64 token、batch 32 为例，双融合端到端降幅为 {example('matched')}，只融合后处理为 {example('epilogue')}。\n")
put('## BF16 主结果\n')
put('正数表示相对原生 SGLang 耗时下降。先对每个输入长度和批量的三次实测取均值，计算 100 × (1 − 候选均值 / 原生均值)，再对十个配置等权平均。最后一列将全部请求的批次耗时直接相加后计算降幅，长请求对这一列的影响更大。\n')
overview=[]
for model in models:
    rs=data['results',model]
    for arm in ['matched','epilogue']:
        sub=[r for r in rs if r['mode']==arm]
        reduction=[fmt(st.mean(r[f+'_ms_gain_pct'] for r in sub)) for f in ['prefill','decode','wall']]
        total=100*(1-sum(r['wall_ms'] for r in sub)/sum(r['wall_ms'] for r in rs if r['mode']=='native'))
        overview.append([model,names[arm],*reduction,f"{sum(r['wall_wins'] for r in sub)}/30",fmt(total)])
table(['模型','方案','Prefill','Decode','端到端','配对加速次数','总耗时降幅'],overview)
def energy_gain(model,mode):
    rs=data['results',model]
    total=lambda m: sum(r['energy_J'] for r in rs if r['mode']==m)
    return fmt(100*(1-total(mode)/total('native')))
def energy_list(mode):return '、'.join(energy_gain(m,mode) for m in models)
put(f"按两卡 NVML 累计能量差合计，32B、30B-A3B 的双融合总能耗降幅分别为 {energy_list('matched')}，只融合后处理分别为 {energy_list('epilogue')}。未单独做多轮独立的能耗显著性检验。\n")
put('![完整请求的端到端延迟变化](latency.png)\n')
section('按 batch 查看 BF16 端到端降幅','为保持输入长度相同，下表只汇总 64、512、2048 token。每格对这三个长度等权平均。8192 token 只测 batch 1，见后面的明细。')
batchrows=[]
for model in models:
    for mode in ['matched','epilogue']:
        sub=[r for r in data['results',model] if r['mode']==mode and r['input']!=8192]
        batchrows.append([model,names[mode],*[fmt(st.mean(r['wall_ms_gain_pct'] for r in sub if r['batch']==b)) for b in (1,8,32)]])
table(['模型','方案','Batch 1','Batch 8','Batch 32'],batchrows)
section('实现与适用范围','''- 原生组采用本机 SGLang 的 QKV、Q/K RMSNorm、RoPE、KV 写入、O 投影及 TP 归约。在同一进程加载相同权重，每条路径和 batch 分别捕获 CUDA Graph。
- BF16 主测试中两个候选的 prefill 相同。保留原生矩阵乘与归约，用一个 CUDA kernel 完成 Q/K 归一化、RoPE、KV 写入和 Triton extend attention 需要的连续 K/V 输出。两组 prefill 数字的差异来自重复运行，不能归因于 GEMM 融合。
- 双融合组在 decode 使用输出维分片的 QKV GEMM，把 Q/K 后处理与 KV 写入并入投影 kernel。每个头的 8 个 tile 通过计数器会合，仍需暂存。O GEMM 按输入维分片，kernel 内经 NVLink 发送部分和，由两卡各归约一半输出，再回传完整结果给后续 FFN。batch 32 按每组 8 个 token 切分，两次投影均需处理四组 tile。
- 只融合后处理组在 decode 保留原生 GEMM 和跨卡归约，仅将 Q/K RMSNorm、RoPE、KV 格式转换与缓存写入合并。这一组可用来区分后处理和替换 GEMM 的影响。
- Qwen3 用完整 128 维头及 TP=2、DP=1。未复现 M4 的 DP 到 TP 输入重排、输入量化与通信重叠、跨卡拼接单个 256 维头。A100 使用 BF16 投影，FP8 只用于补测的 KV 缓存。原报告约 8% 的收益对应不同硬件、模型和并行布局。''')
section('测量口径','''两张 A100-SXM4-80GB 通过 NVLink 相连，按模型依次占用两张卡。SGLang 0.4.9.post6、PyTorch 2.7.1、Triton 3.3.1，注意力后端为 Triton。MoE 采用当前安装的默认 Triton 配置。关闭 radix cache 和重叠调度。每批全长输入，不复用前缀。使用中英文及代码模板，BF16 主测试固定贪心输出 64 token，FP8 补测输出 32 token，忽略 EOS。每种形状预热后使用三组输入，轮换各实现的先后顺序。三次配对仅作描述性比较。

Prefill 使用 rank 0 CUDA 事件覆盖 EXTEND 调度执行及首 token。Decode 为 prefill 结束到最后一次解码结束（63 步或 31 步）的 CUDA 时间，包含调度间隙。端到端计主进程提交输入 ID 到整批生成 ID 返回的墙钟时间，包含引擎调度、采样和进程通信。排除模型加载、图捕获、分词、反分词与 HTTP。输出吞吐为 batch × 每条输出长度 / 端到端秒数。

另用 PyTorch Profiler 抽查 CUDA Graph 的首个解码步。NVML 每约 100 ms 记录功率、SM 频率、显存、温度和利用率，另在请求前后读取能量计数器。能量为两卡合计，短请求受计数器刷新周期影响。''')
for folder in cache:
    put('## '+cache[folder]+' KV 缓存逐项结果\n')
    if folder=='fp8':
        put('这组单独检查 decode 的收益。五种实现一律使用原生 prefill，所有路径保持 BF16 权重和 FP8 E5M2 KV 缓存，固定输出 32 token。每个配置三次配对。\n')
    put('表内三项按 **原生 / 双融合 / 只融合后处理** 排列，降幅按 **双融合 / 只融合后处理** 排列。每个候选与同精度原生比较。\n')
    for model in models:
        put('### '+model+'\n')
        rs=data[folder,model]
        body=[]
        for ref in rs:
            if ref['mode']!='native':continue
            l,b=ref['input'],ref['batch']
            triple=[next(r for r in rs if (r['input'],r['batch'],r['mode'])==(l,b,m)) for m in ('native','matched','epilogue')]
            def show(field):return ' / '.join(f'{r[field]:.1f}' for r in triple)
            def gain(field):return ' / '.join(fmt(r[field+'_gain_pct']) for r in triple[1:])
            body.append([l,b,show('prefill_ms'),gain('prefill_ms'),show('decode_ms'),gain('decode_ms'),show('wall_ms'),gain('wall_ms'),show('output_tok_s')])
        table(['输入','Batch','Prefill ms','降幅','Decode ms','降幅','端到端 ms','降幅','输出 tok/s'],body)
section('FP8 KV 下分开替换两个投影','以下各列为对同精度原生的降幅，每格按 **decode / 端到端** 排列。QKV 融合保留原生 O。后处理 + O 保留原生 QKV 投影、使用融合后处理和融合 O。与只融合后处理列对比，可以看出替换单个投影的额外代价。')
body=[]
for model in models:
    rs=data['fp8',model]
    for ref in rs:
        if ref['mode']!='native':continue
        l,b=ref['input'],ref['batch']
        row=[model,l,b]
        for m in ['epilogue','q_fused','o_fused','matched']:
            a=next(r for r in rs if (r['input'],r['batch'],r['mode'])==(l,b,m))
            row.append(fmt(a['decode_ms_gain_pct'])+' / '+fmt(a['wall_ms_gain_pct']))
        body.append(row)
table(['模型','输入','Batch','只融合后处理','QKV 融合','后处理 + O','双融合'],body)
section('融合内核抽查','以下是 BF16、128 token 输入的独立 Profiler 抽样。数字是 rank 0 单步所有层中指定内核的累计毫秒数。一次采样包含 Profiler 干扰和同步等待，仅用于检查执行路径和定位耗时，不能替代端到端测量。')
profile=[]
for model in models:
    path=Path('results',model)
    for r in rows(path/'kernels-rank0.jsonl'):
        if '-matched-' not in r['tag']:continue
        b=int(r['tag'].split('-')[1])
        def ms(pat):return sum(t for name,t in r['total_us'].items() if pat in name)/1000
        profile.append([model,b,f"{ms('tc_qkv_norm_rope_store'):.2f}",f"{ms('reduce_scatter'):.2f}"])
table(['模型','Batch','融合 QKV ms','融合 O ms'],profile)
put('batch 32 时两个融合内核的耗时都高于 batch 8。当前实现中，每组 8 个 token 使用独立的投影 tile，O 路径还要在两卡之间往返部分和与结果。这些开销可能抵消省下的启动和中间读写。没有用硬件计数器单独量化每项开销。\n')
section('正确性与执行路径','每个配置比较全批输出的每一个 token。独立抽样在两张卡、每种 batch 上对比连续四步的全词表 logits 字节摘要。另对双融合做一次真实 decode 的逐层 Q、K、V 和归约后 O 检查。Profiler 验证双融合每卡每步各触发 64 次（32B）或 48 次（30B-A3B）投影融合内核。验证范围限于这些输入及同精度对照。')
table(['KV','模型','方案','完整序列一致','logits 摘要一致','张量差异 / 元素数'],check)
put('汇总 CSV 提供每组配对降幅范围、加速次数、吞吐及双卡能耗。原始数据中 matched 表示双融合，epilogue 表示只融合后处理，native 表示原生。\n')
Path('report.md').write_text('\n'.join(out))
print('\n'.join(out[:9]))
