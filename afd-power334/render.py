"""Self-contained offline event plots. First measured repetition per workload."""
from pathlib import Path
import csv,json,base64
from markdown_it import MarkdownIt
root=Path(__file__).parent
modes={'local':'共置单卡','serial':'分卡串行','pipe':'分卡流水','lt':'流水 + O 候选','normal':'固定输出 / 原生 O','zero':'固定输出 / 零输入 O','skip':'固定输出 / 跳过 O'}
def svg(d,r):
 start=r['t0'];end=r['t1'];dur=r['ms']
 s=['<svg viewBox="0 0 1010 441" width="100%" xmlns="http://www.w3.org/2000/svg" style="font-size:13px;fill:#27465e">']
 def text(x,y,v):s.append(f'<text x="{x}" y="{y}">{v}</text>')
 text(13,24,'整段 prefill   /   GPU 0 蓝色，GPU 1 橙色。NVML 轮询，横轴单位 ms，低于 1000 MHz 的点贴下边界。')
 for i in range(6):
  x=110+i*166
  s.append(f'<path d="M{x} 48V245" stroke="#dae5ed"/>')
  text(x-9,265,round(dur*i/5))
 for i,(key,unit,lo,hi) in enumerate([('MHz','MHz',1000,1450),('W','W',0,550)]):
  y=45+i*106
  text(12,y+42,unit)
  for bound in (lo,hi):
   z=y+88*(hi-bound)/(hi-lo)
   text(59,z+5,bound)
   s.append(f'<path d="M110 {z}H940" stroke="#e4ebee"/>')
  for j,col in enumerate(['#255fa1','#c6621c']):
   pts=[]
   for v in csv.DictReader((d/f'gpu{j}.csv').open()):
    t=float(v['ts']);p=float(v[key])
    if start<=t<end:
     x=110+(t-start)/(end-start)*830
     yy=y+88*(hi-min(max(lo,p),hi))/(hi-lo)
     pts.append(f'{x:.2f},{yy:.2f}')
     s.append(f'<circle cx="{x:.2f}" cy="{yy:.2f}" r="1.9" fill="{col}"><title>GPU {j} / {(t-start)*1000:.1f} ms / {p:.1f} {unit}</title></circle>')
   s.append(f'<polyline fill="none" stroke="{col}" stroke-width="1.2" points="{" ".join(pts)}"/>')
 mid=r['n']//2
 ev=[a for a in r['events'] if mid-2<=a[0]<mid+2]
 t0=min(a[4] for a in ev);span=max(a[4]+a[5] for a in ev)-t0
 text(13,298,f'中间 4 层放大  /  {t0:.1f} 至 {t0+span:.1f} ms   ·   悬停可查看阶段耗时。左右边缘省略相邻层。')
 for i,k in enumerate(['Attention','P2P','FFN']):text(12,328+i*32,k)
 for i,j,k,g,x,dt in ev:
  row=2 if k=='FFN' else 1 if k in ('send','return') else 0
  col={'qkv':'#037e78','attn':'#4ba694','O':'#245994','post':'#244665','send':'#8851b0','return':'#8851b0','FFN':'#ce7525'}[k]
  s.append(f'<rect x="{110+(x-t0)/span*830:.2f}" y="{312+32*row}" width="{max(.15,830*dt/span):.2f}" height="22" fill="{col}" opacity="{1-.22*j}"><title>L{i} / 微批 {j+1} / {k} / GPU {g} / {dt:.3f} ms</title></rect>')
 text(12,426,'深绿 QKV　浅绿 Attention　蓝色 O 与后处理　紫色 P2P　橙色 FFN　｜　颜色深浅区分两个微批')
 return ''.join(s)+'</svg>'
choices=[];charts=[]
for model in ['dense','moe']:
 d=root/'data'/('pre-'+model)
 for r in sorted(map(json.loads,(d/'runs.jsonl').open()),key=lambda x:x['name']!='pipe'):
  if r['block']!=0:continue
  i=len(choices);title=('32B' if model=='dense' else '30B-A3B')+' · '+modes[r['name']]
  choices.append(f'<option value="{i}">{title}</option>')
  charts.append(f'<section class="chart" style="display:{"none" if i else "block"}">'+svg(d,r)+'</section>')
switch='<h2>逐卡时间轴</h2><p>选择模型和方案，查看第一轮正式计时。每个方案的横轴自动缩放。</p><select onchange="switchView(this.value)">'+''.join(choices)+'</select>'+''.join(charts)+"""<script>function switchView(v){document.querySelectorAll('.chart').forEach((x,i)=>{x.style.display=i==+v?'block':'none'})}</script>"""
style="""body{font:16px/1.75 system-ui,sans-serif;color:#19384e;background:#f1f6f9}main{max-width:1080px;margin:2em auto;background:white;padding:3% 5%;border-top:6px solid #007a72}h1,h2{line-height:1.4}h2{border-top:1px solid #dce5ea;padding-top:1em;margin-top:1.5em}strong{color:#006b64}img{width:100%}table{border-collapse:collapse;width:100%;font-size:14px;white-space:nowrap}th{background:#17374d;color:white}th,td{padding:7px 10px;border-bottom:1px solid #e4edf2}tr:nth-child(even){background:#f2f7fa}div,pre,.chart{overflow:auto}svg{min-width:730px}select{font:inherit;font-weight:600;background:#e8f5f2;color:#096458;padding:.45em 1em;margin-bottom:.8em;border:1px solid #adcbc7;border-radius:5px}pre{padding:1em;background:#142e42;color:white}@media(max-width:680px){h1{font-size:24px}h2{font-size:20px}main{margin:0}body{font-size:15px}}"""
body=MarkdownIt('commonmark',{'html':False}).enable('table').render((root/'README.md').read_text())
body=body.replace('src="AFD.png"', 'src="data:image/png;base64,'+base64.b64encode((root/'AFD.png').read_bytes()).decode()+'"')
body=body.replace('<table>','<div><table>').replace('</table>','</table></div>').replace('<p>[时间轴]</p>',switch)
(root/'report.html').write_text('<!doctype html><html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>双 A100 · AFD 与功率限制</title><style>'+style+'</style><main>'+body+'</main></html>')
