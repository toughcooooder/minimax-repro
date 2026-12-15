from markdown_it import MarkdownIt
from pathlib import Path
from base64 import b64encode
p=Path(__file__).resolve().parent
body=MarkdownIt('commonmark',{'html':False}).enable('table').render((p/'README.md').read_text())
body=body.replace('src="frequency.png"', 'src="data:image/png;base64,'+b64encode((p/'frequency.png').read_bytes()).decode()+'"')
style='''
body{font:16px/1.8 system-ui,"Microsoft YaHei",sans-serif;color:#20384d;background:#eef3f6;margin:0}
main{margin:2em auto;max-width:1040px;padding:3% 5%;background:white;border-top:6px solid #007c74}
h1,h2{line-height:1.35;color:#112f45} h2{border-top:1px solid #dae5ee;padding-top:1em;margin-top:1.6em}
strong{color:#065f59} img{width:100%}table{border-collapse:collapse;font-size:14px;width:100%;white-space:nowrap}
div,pre{overflow:auto}th,td{padding:8px 12px;border-bottom:1px solid #d9e4ee}
th{background:#153953;color:white}tr:nth-child(even){background:#f3f7fa}pre{padding:1em;background:#102c41;color:white}
@media(max-width:620px){h1{font-size:24px}h2{font-size:20px}main{margin:0}body{font-size:15px}}
'''
(p/'report.html').write_text('<!doctype html><html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>A100 · MiniMax-M4 §3.3.4</title><style>'+style+'</style><main>'+body.replace('<table>','<div><table>').replace('</table>','</table></div>')+'</main></html>')
