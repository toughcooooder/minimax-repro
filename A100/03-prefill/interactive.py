from pathlib import Path
import csv,json
from markdown_it import MarkdownIt
root=Path(__file__).resolve().parent
out=root/'delivery' if (root/'delivery').is_dir() else root
def rows(n):return list(csv.DictReader((root/'analysis'/(n+'.csv')).open()))
def pick(n,keys):
    return [[round(float(r[k]),4) if k not in ('operation','block','name') else r[k] for k in keys.split()] for r in rows(n)]
data=dict(l=pick('layers','start_ms end_ms attn_start attn_end mlp_start mlp_end attn_last10_MHz mlp_60_80_MHz drop_MHz'),
 g=pick('nsys_metrics','t_ms GPC_MHz tensor_active_pct'),n=pick('nvml','t_ms sm_MHz reason_bits temperature_C'),
 p=pick('power','t_ms watts proxy_clipped_W'),v=pick('voltage','t_ms mV graphics_MHz sm_MHz begin_ns end_ns'),
 k=pick('kernels','start_ms end_ms layer block operation name'),e=pick('drops','t_ms drop_MHz layer lag_ms'))
data['v']=[r[:2] for r in data['v'] if r[2]==r[3] and r[5]-r[4]<40000000]
for r in data['k']:
    if r[5]=='flash_fwd_kernel':r[4]='Flash Attention'
    del r[-1]
template=(root/'template.html').read_text()
md=(root/'README.md').read_text()
body=MarkdownIt('commonmark').enable('table').render(md)
(out/'report.html').write_text(template.replace('REPORT_BODY',body).replace('TELEMETRY_DATA',json.dumps(data,separators=(',',':'))))
