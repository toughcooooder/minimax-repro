"""Build a standalone dashboard from the verified BF16 experiment CSV."""

import csv
import json
from pathlib import Path

root = Path("measurements")
rows = list(csv.DictReader((root / "summary.csv").open()))
stages = list(csv.DictReader((root / "stages.csv").open()))
html = """<!doctype html><html lang="zh-CN"><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Qwen3 双 A100 投影融合实验</title>
<style>
*{box-sizing:border-box}body{font:15px/1.62 system-ui,sans-serif;background:#f3f6f9;color:#183248;margin:0}main{max-width:1100px;margin:32px auto;padding:0 20px}header{color:white;background:#123247;padding:24px 30px;border-radius:16px}h1{font-size:26px;margin:8px 0}h2{font-size:18px;margin:0 0 12px}p{margin:8px 0}.tag{color:#83e2d0;letter-spacing:1.5px;font-size:12px}section,nav{border:1px solid #dae3e9;border-radius:14px;background:white;padding:20px;margin:14px 0;overflow:auto}nav{display:flex;gap:22px;flex-wrap:wrap}label{font-size:13px;font-weight:600}select{margin-left:8px;padding:7px 14px;background:white;border:1px solid #b7c9d3;border-radius:7px;color:#123247}table{border-collapse:collapse;width:100%;font-variant-numeric:tabular-nums;white-space:nowrap}td,th{padding:10px 11px;border-bottom:1px solid #e5ebef;text-align:right}td:first-child,th:first-child{text-align:left}th{font-size:13px;color:#526d80;background:#f5f8fa}.good{color:#00735e}.bad{color:#a74625}small,footer{color:#566e7c;font-size:13px}.key{display:inline-block;width:12px;height:12px;margin-right:6px;border-radius:3px}.pref{background:#2962a0}.dec{background:#16836f}.bar{display:flex;height:20px;overflow:hidden;border-radius:4px}.bars{display:grid;grid-template-columns:84px minmax(180px,1fr) 94px;align-items:center;gap:13px;font-size:14px;font-variant-numeric:tabular-nums;margin:18px 0}.bars span:last-child{text-align:right}strong{font-weight:650}footer{margin:22px 0}
</style>
<main><header><div class="tag">MINIMAX M4　/　§3.3.3　·　SM80　·　BF16</div>
<h1>Qwen3 投影融合与双卡流水线</h1>
<p>GPU 0 完成注意力和投影，GPU 1 执行 FFN。以同一调度、相同输入的原版为对照。</p></header>
<nav><label>模型<select id="kind"><option value="moe">Qwen3-30B-A3B</option><option value="dense">Qwen3-32B</option></select></label>
<label>调度<select id="schedule"><option>A2F2</option><option>A4F2</option></select></label>
<label>并发 × 输入长度<select id="case"></select></label></nav>
<section><h2>完整请求耗时　<small>毫秒，越短越好</small></h2>
<small><i class="key pref"></i>Prefill 及 KV 就位　　 <i class="key dec"></i>同轮 24 步贪心解码</small><div id="bars"></div>
<div id="table"></div><p id="check"></p>
<small>表内分别取各项中位数。柱图展示完整耗时居中的一次实测。128 × 128 测了 3 轮完整请求和 5 轮解码，其他负载测了 1 轮完整请求和 3 轮解码。绿色表示相对基线改善，橙色表示回退。小幅差异可能来自运行波动。</small></section>
<section><h2>首层算子耗时　<small id="desc"></small></h2><div id="stage"></div>
<small>独立 CUDA Graph 计时，输入长度 128。QKV 包含输入归一化，O 包含残差及发送缓冲区就位。Attention 包含 FA2。分项在不同次运行中测量。</small></section>
<section><h2>四种负载的端到端延迟降幅</h2><div id="grid"></div>
<small>降幅 = 1 − 当前耗时 / 原版耗时。负数表示耗时增加。所有配置均使用单卡整宽投影，跨卡传输为 BF16 P2P。</small></section>
<footer>首步按原仓库逻辑重算提示末 token。计时从 GPU 已有输入 ID 到 24 个输出 token 就绪，包含 KV 拷贝、跨卡通信、全词表投影和选词。排除分词、加载权重、图捕获、排队及网络。</footer></main>
<script>
const rows=ROWS, stages=STAGES, $=id=>document.getElementById(id);
const names={base:'原版',qkv:'仅 QKV',o:'仅 O',both:'联合'};
const num=x=>(+x).toFixed(1), pct=x=>'<span class="'+(x>0?'good':x<0?'bad':'')+'">'+(x>0?'+':'')+(+x).toFixed(2)+'%</span>';
const key=r=>r.batch+' × '+r.length;
const table=(head,data)=>'<table><thead><tr>'+head.map(z=>'<th>'+z+'</th>').join('')+'</tr></thead><tbody>'+data.map(line=>'<tr>'+line.map(z=>'<td>'+z+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const cases=[...new Set(rows.map(key))];
$('case').innerHTML=cases.map(x=>'<option>'+x+'</option>').join('');
function render(){
 const all=rows.filter(r=>r.kind===$('kind').value&&r.schedule===$('schedule').value), sel=all.filter(r=>key(r)===$('case').value);
 if(!sel.length)return;
 const max=Math.max(...sel.map(r=>+r.e2e_ms));
 $('bars').innerHTML=sel.map(r=>'<div class="bars"><strong>'+names[r.mode]+'</strong><div class="bar"><i class="pref" style="width:'+100*r.e2e_prefill_ms/max+'%"></i><i class="dec" style="width:'+100*(r.e2e_ms-r.e2e_prefill_ms)/max+'%"></i></div><span>'+num(r.e2e_ms)+' ms</span></div>').join('');
 $('table').innerHTML=table(['方案','Prefill (ms)','解码 (token/s)','吞吐变化','完整 (ms)','延迟降幅'],sel.map(r=>[names[r.mode],num(r.prefill_ms),num(r.decode_tps),pct(r.decode_gain_pct),num(r.e2e_ms),pct(r.e2e_saving_pct)]));
 $('check').textContent='每个优化组对照 '+sel[0].tokens+' 个生成 token，三个优化组共 '+sel.slice(1).reduce((s,r)=>s+Number(r.exact_tokens),0)+' 个位置与原版一致。';
 let m=sel[0].batch/Number(sel[0].schedule[1]), st=stages.filter(r=>r.kind===sel[0].kind&&Number(r.m)===m);
 $('desc').textContent='解码微批 '+m+' 行，单位 μs';
 let fmt=x=>x?num(x):'—';
 $('stage').innerHTML=table(['方案','QKV','O','Attention 全段'],st.map(r=>[names[r.mode],fmt(r.qkv_us),fmt(r.o_us),num(r.attention_us)]));
 $('grid').innerHTML=table(['并发 × 输入','仅 QKV','仅 O','联合'],cases.map(k=>[k,...all.filter(r=>key(r)===k&&r.mode!=='base').map(r=>pct(r.e2e_saving_pct))]));
}
document.querySelectorAll('select').forEach(s=>s.onchange=render);render();
</script></html>"""
(root / "dashboard.html").write_text(
    html.replace("ROWS", json.dumps(rows)).replace("STAGES", json.dumps(stages))
)
