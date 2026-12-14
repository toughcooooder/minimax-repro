"""Package for the original user, using the host Markdown renderer."""
from markdown_it import MarkdownIt
from pathlib import Path
from html import escape
from zipfile import ZipFile,ZIP_DEFLATED
import base64, re,hashlib,shutil
root=Path(__file__).resolve().parent
delivery=Path('/mnt/data')
stem='GA100-offline'
md=(root/'README.md').read_text()
body=MarkdownIt('commonmark').enable('table').render(md)
image=root/'timing/phase.png'
shutil.copyfile(image,delivery/(stem+'.png'))
body=body.replace('src="timing/phase.png"','src="data:image/png;base64,'+base64.b64encode(image.read_bytes()).decode()+'"')
links={}
def render(m):
    s=m[1]
    path=(root/s).resolve()
    assert path.is_file()
    tag='src'+str(len(links))
    links[tag]=(s,path.read_text())
    return 'href="#'+tag+'"'
body=re.sub('href="([^"]+)"',render,body)
head="""<!DOCTYPE html><html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>GA100 功率控制的离线复核</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f3f7f8;color:#193541;font:16px/1.85 system-ui,'PingFang SC','Microsoft YaHei',sans-serif}
main{max-width:1100px;background:white;margin:auto;padding:3vw 5vw}h1,h2{line-height:1.45}h1{font-size:clamp(25px,3vw,38px);margin:.2em 0}h1+p{color:#60777f;font-size:14px}h2{font-size:23px;border-top:1px solid #cddcdc;padding-top:1.15em;margin-top:1.8em}a,strong{color:#006e68}a{text-underline-offset:4px}img{width:100%}p,li{overflow-wrap:anywhere}li{margin:.65em 0}table{border-collapse:collapse;width:100%;font-size:14px;display:block;overflow:auto}td,th{padding:6px 12px;white-space:nowrap;border-bottom:1px solid #e4ebef}th{background:#e4f4ef}pre{font:13px/1.6 monospace;overflow:auto;max-height:65vh;background:#132e3c;color:#ecf7fc;padding:15px;border-radius:5px}summary{cursor:pointer;color:#006e68;word-break:break-all}details{border-bottom:1px solid #dae7eb;padding:10px}details:target{background:#eaf6f3}header{color:#007771;font-weight:600;letter-spacing:2px;font-size:13px;margin-bottom:18px}
</style><main id="top"><header>GA100　／　DVFS　 ·　离线研究记录</header>"""
body+='<h2>附录　原始证据和工具</h2>'
for tag,(s,t) in links.items():
    body+=f'<details id="{tag}"><summary>{escape(s)}</summary><pre>{escape(t)}</pre><a href="#top">回到开头</a></details>'
tail="""</main><script>function show(){const e=document.getElementById(location.hash.slice(1));if(e&&e.tagName==="DETAILS"){e.open=true;e.scrollIntoView()}}window.addEventListener("hashchange",show);show()</script></html>"""
html=head+body+tail
assert not re.search('(?:href|src)="(?!#|data:)',html)
(delivery/(stem+'.html')).write_text(html)
files=[root/'README.md',*root.glob('*.sh'),*root.glob('*.py'),*root.glob('tests/*.py'),*root.glob('evidence/*'),*root.glob('timing/*'),root.parent/'logs/isolated.log']
repo=root.parent/'minimax-repro'
files.extend([repo/'A800-DVFS-静态重建/板级追溯/decode.py',repo/'SHA256SUMS'])
files.extend(repo/'A800-DVFS-实卡'/f for f in ['lite/cycles.csv','probe/cycles.csv','lite/samples.csv','probe/samples.csv','steps.csv','timer.cu','lite.cpp','probed.cpp'])
with ZipFile(delivery/(stem+'.zip'),'w',compression=ZIP_DEFLATED) as z:
    sums=[]
    for p in sorted(files):
        name=str(p.relative_to(root.parent))
        sums.append(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+name)
        z.write(p,name)
    z.writestr('GA100-offline.html',html)
    z.writestr('checksums.txt','\n'.join(sums)+'\n')
print(len(files),'files and',len(links),'inline sources')
