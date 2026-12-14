"""Render report and filterable timing tables, no external requests."""
from pathlib import Path
from base64 import b64encode
from html import escape
import re,json,csv
raw=Path('report.md').read_text().splitlines()
out=[]
data=[]
for root in ['results','fp8']:
    for r in csv.DictReader(open(root+'/summary.csv')):
        data.append(dict(cache=root,**{k:v if k in ('model','mode') else float(v) for k,v in r.items()}))
out.append('''<!doctype html><html lang="zh-CN"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>双 A100 · Qwen3 投影融合复现</title>
<style>
*{box-sizing:border-box}body{margin:0;color:#182d40;background:#f3f6f8;font:16px/1.7 system-ui,sans-serif}
main{max-width:1430px;margin:auto;padding:32px 4vw 68px;background:white}
h1{font-size:clamp(23px,3vw,36px);line-height:1.25}h2{margin-top:36px;color:#125664;font-size:23px;border-top:1px solid #d9e5eb;padding-top:22px}
h3{font-size:17px}p,li{max-width:94ch}li{margin-bottom:7px}img{width:100%;max-width:1230px;display:block;margin:20px auto}
table{border-collapse:collapse;width:100%;font-size:14px;white-space:nowrap;font-variant-numeric:tabular-nums}
td,th{border-bottom:1px solid #dde5eb;text-align:right;padding:9px 12px}td:first-child,th:first-child{text-align:left}
th{background:#e5edf2}tr:nth-child(even){background:#f6f9fb}.scroll{overflow:auto}
label{display:inline-block;font-size:14px;font-weight:600;margin:0 18px 14px 0}
select{display:block;padding:7px 15px;margin-top:5px;font-size:15px;background:white;border:1px solid #a5b6c2;border-radius:4px}
.pos{color:#007970;font-weight:700}.neg{color:#b13e24;font-weight:700}
small{color:#4e6579}.kicker{font-size:13px;letter-spacing:2px;color:#007970;font-weight:700}
@media print{main{padding:0}table{font-size:9px}td,th{padding:3px}.scroll{overflow:visible}tr,img{break-inside:avoid}h2,h3{break-after:avoid}#explore{display:none}}
</style><main><span class="kicker">QWEN3　 /　 INFERENCE　 /　 TP 2</span>''')
def inline(s):
    return re.sub(r'\*\*(.+?)\*\*',r'<strong>\1</strong>',escape(s))
def cell(s):
    name='pos' if s.startswith('+') and ' / ' not in s else 'neg' if s.startswith('-') and ' / ' not in s else ''
    return f'<td class="{name}">{inline(s)}</td>'
i=0
while i<len(raw):
    s=raw[i]
    if s.startswith('|'):
        group=[]
        while i<len(raw) and raw[i].startswith('|'):
            group.append([x.strip() for x in raw[i].strip('|').split('|')])
            i+=1
        out.append('<div class="scroll"><table><thead><tr>'+''.join(f'<th>{inline(x)}</th>' for x in group[0])+'</tr></thead><tbody>')
        for row in group[2:]:out.append('<tr>'+''.join(map(cell,row))+'</tr>')
        out.append('</tbody></table></div>')
        continue
    if s.startswith('!['):
        out.append('<img alt="端到端延迟降幅" src="data:image/png;base64,'+b64encode(Path('latency.png').read_bytes()).decode()+'">')
        out.append('''<section id="explore"><h2>逐项比较</h2>
<label>模型<select id="model"><option>Qwen3-32B</option><option>Qwen3-30B-A3B</option></select></label>
<label>KV 缓存<select id="cache"><option value="results">BF16 · 输出 64</option><option value="fp8">FP8 E5M2 · 输出 32</option></select></label>
<label>指标<select id="metric"><option value="wall_ms">端到端 ms</option><option value="prefill_ms">Prefill ms</option><option value="decode_ms">Decode ms</option><option value="decode_step_ms">每步 decode ms</option><option value="output_tok_s">输出 tok/s</option><option value="decode_tok_s">解码 tok/s</option><option value="prefill_tok_s">输入 tok/s</option><option value="energy_J">两卡 J / 批</option></select></label>
<div class="scroll"><table id="compare"></table></div>
<small>括号内显示相对原生的改善百分比。绿色表示耗时或能耗降低，或吞吐提升。FP8 组使用原生 prefill。</small></section>''')
    elif s.startswith('#'):
        n=len(s.split()[0]);out.append(f'<h{n}>{inline(s[n+1:])}</h{n}>')
    elif s.startswith('- '):
        out.append('<ul>')
        while i<len(raw) and raw[i].startswith('- '):
            out.append('<li>'+inline(raw[i][2:])+'</li>')
            i+=1
        out.append('</ul>')
        continue
    elif s:out.append('<p>'+inline(s)+'</p>')
    i+=1
out.append('</main><script>const data='+json.dumps(data,ensure_ascii=False)+';')
out.append('''
const byId=x=>document.getElementById(x);
function render(){
 const model=byId('model').value,cache=byId('cache').value,m=byId('metric').value;
 const rows=data.filter(x=>x.model===model&&x.cache===cache);
 const names={native:'原生',matched:'双融合',epilogue:'只融合后处理',q_fused:'QKV 融合',o_fused:'后处理 + O'};
 const modes=Object.keys(names).filter(mode=>rows.some(x=>x.mode===mode));
 let result='<thead><tr><th>输入 × Batch</th>'+modes.map(k=>'<th>'+names[k]+'</th>').join('')+'</tr></thead><tbody>';
 for(const ref of rows.filter(x=>x.mode==='native')){
   result+='<tr><td>'+ref.input+' × '+ref.batch+'</td>';
   for(const mode of modes){
     const v=rows.find(x=>x.input===ref.input&&x.batch===ref.batch&&x.mode===mode)[m];
     const pct=(v/ref[m]-1)*(m.endsWith('tok_s')?100:-100);
     result+='<td>'+v.toFixed(2)+(mode==='native'?'':' <span class="'+(pct>0?'pos':'neg')+'">('+(pct>0?'+':'')+pct.toFixed(2)+'%)</span>')+'</td>';
   }
   result+='</tr>';
 }
 byId('compare').innerHTML=result+'</tbody>';
}
document.querySelectorAll('select').forEach(e=>e.addEventListener('change',render));render();
</script></html>''')
Path('report.html').write_text('\n'.join(out))
