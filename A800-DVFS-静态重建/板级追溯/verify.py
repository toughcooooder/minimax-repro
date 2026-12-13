"""Synthetic buffers exercise the parser only. No device input or code execution."""
import decode as d,struct,collections,json,zipfile
from pathlib import Path
b=bytearray(37+46);b[:4]=bytes([48,37,46,1]);b[37]=10;b[71]=66;struct.pack_into('<BBHH',b,72,8,10,2048,5120);struct.pack_into('<HHB',b,51,1024,3072,7)
x=d.rom_table(b,'power')['entries'][0];assert x['up']==.25 and x['down']==.75 and x['k_window']==7 and x['past_sample_count']==8
c=bytearray(240);c[0]=c[4]=c[8]=1;c[128]=11;c[148:154]=b[72:78];c[174:178]=b[51:55];c[173]=7;y=d.group(c,'policy')['entries'][0];assert all(x[a]==y[a] for a in ['up','down','k_window','ratio_max','ratio_min','next_sample_count'])
b[71]=0;assert d.rom_table(b,'power')['entries'][0]['past_sample_count']==0
b=bytearray(51+69+18);b[:6]=bytes([64,51,69,1,18,1]);b[51:53]=bytes([1,2]);b[58:64]=c[148:154];b[120:122]=bytes([1,2]);z=d.rom_table(b,'power')['entries'][0];assert z['resolved']['core_rel']['policy_slot_raw']==2 and z['ratio_min']==.5
b=bytearray(28);b[:5]=bytes([16,4,24,1,2]);struct.pack_into('<I',b,12,720000);assert d.rom_table(b,'vdt')['entries'][0]['min_uv_raw']==720000
for k,(h,s,t,cap) in d.layout.items():
 b=bytearray(h+s*3);b[0]=t;b[4]=3;b[8]=4;b[h+2*s]=5 if k=='vf' else 3;assert d.group(b,k)['entries'][0]['slot']==2
 try:d.group(b[:-1],k);raise AssertionError()
 except ValueError:pass
print('offline layout checks passed')
import sys
if len(sys.argv)==1:sys.exit(0)
if sys.argv[1]!='--inventory' or len(sys.argv)<3:raise SystemExit('usage: verify.py [--inventory INPUT_DIR ...]')
root=Path(__file__).resolve().parent;summary=collections.defaultdict(collections.Counter);contents={}
for p,k,kind in json.loads((root/'inventory.local.json').read_text())['hits']:
 if kind!='device_candidate':continue
 if p not in contents:
  src,_,entry=p.partition('!');f=next(Path(r)/src for r in sys.argv[2:] if (Path(r)/src).is_file())
  if entry:
   with zipfile.ZipFile(f) as z:contents[p]=z.read(entry)
  else:contents[p]=f.read_bytes()
 offset=int(k,16);data=contents[p][offset:offset+80];summary[p][d.U(data,28)]+=1
(root/'候选复核.local.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False));print(summary)
