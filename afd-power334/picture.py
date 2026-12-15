import os,csv,json,statistics as st
from pathlib import Path
import numpy as np
import matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt,font_manager as fm
font=os.getenv('CJK_FONT','/data/wly/minimax-a800-repro/inputs/NotoSansCJKsc-Regular.otf')
fm.fontManager.addfont(font)
ink='#172f45';muted='#445d73';teal='#087f79';orange='#d47827';blue='#4469ad'
mpl.rcParams.update({'font.family':fm.FontProperties(fname=font).get_name(),'font.size':11,'axes.unicode_minus':False,'text.color':ink,'xtick.color':muted,'ytick.color':muted})
root=Path(__file__).resolve().parent
s={(r['tag'],r['name']):r for r in csv.DictReader((root/'summary.csv').open())}
fig=plt.figure(figsize=(13.5,8.15),facecolor='white')
fig.text(.05,.93,'A100  双卡 AFD   /   打开微批流水线后，FFN 卡的功率怎样变化？',fontsize=21)
fig.text(.05,.877,'同一模型、相同拆批与通信量，比较分卡串行与 A2F2 流水。功率来自 GPU 1 的整板能量计数器。',color=muted,fontsize=12)
for i,phase in enumerate(['decode','pre']):
 left=.075+.49*i
 ax=fig.add_axes([left,.636,.375,.16])
 ax.set_title('原版解码   ·   128 并发，24 步' if i==0 else '扩展 prefill   ·   两个大微批',loc='left',fontsize=14,pad=10)
 ax.set_xlim(200,435);ax.set_ylim(-.65,1.65)
 ax.set_yticks([0,1],['30B-A3B','32B'])
 ax.set_xticks([200,250,300,350,400]);ax.tick_params(length=0,pad=6)
 ax.axvline(400,lw=1,color='#b4bdc4',ls='--')
 for sp in ax.spines.values():sp.set_visible(False)
 for j,kind in enumerate(['moe','dense']):
  x,y=[float(s[phase+'-'+kind,a]['watts1']) for a in ['serial','pipe']]
  ax.plot([x,y],[j,j],color='#a2b8c5',lw=2)
  for z,c in [(x,blue),(y,orange)]:
   ax.plot(z,j,'o',color=c,ms=9);ax.text(z,j+.19,f'{z:.0f} W',color=c,ha='center',fontsize=12)
fig.text(.076,.54,'●  分卡串行',color=blue,fontsize=12)
fig.text(.19,.54,'●  A2F2 流水',color=orange,fontsize=12)
fig.text(.33,.54,'虚线为 400 W 功率上限。下图选取 32B 第一轮 prefill 中间连续 3 层。',color=muted,fontsize=11)
rows=list(map(json.loads,(root/'data/pre-dense/runs.jsonl').open()))
for i,name in enumerate(['serial','pipe']):
 row=next(x for x in rows if x['name']==name and x['block']==0)
 ax=fig.add_axes([.155,.333-.186*i,.79,.117])
 ev=[a for a in row['events'] if 30<=a[0]<=32]
 t0=min(a[4] for a in ev)
 for layer,j,k,g,x,dt in ev:
  y={'FFN':0,'send':1,'return':1}.get(k,2)
  col=[orange,blue,teal][y]
  ax.broken_barh([(x-t0,dt)],(y-.35,.7),facecolors=col,edgecolors='none',alpha=1 if j==0 else .68)
  if k=='FFN':ax.text(x-t0+dt/2,y,f'L{layer} · {j+1}',ha='center',va='center',color='#102e3b',fontsize=9)
 ax.set_yticks([0,1,2],['GPU 1   FFN','跨卡传输','GPU 0   Attention'])
 ax.tick_params(length=0,pad=5)
 ax.set_xlim(0,445);ax.set_ylim(-.55,2.55)
 ax.set_xticks(range(0,441,50));ax.set_axisbelow(True);ax.grid(axis='x',alpha=.2)
 for sp in ax.spines.values():sp.set_visible(False)
 fig.text(.025,.384-.186*i,['串行','流水'][i],fontsize=13)
fig.text(.155,.062,'相对时间（ms）   ·   颜色深浅区分两个微批。按层筛选，截取区间边缘可能仍在执行相邻层。',fontsize=10,color=muted)
fig.savefig(root/'AFD.png',dpi=150)
