"""Render phase histograms and three period references using saved CSV files."""
import csv,json
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt, font_manager as fm
root=Path(__file__).resolve().parent
folder=root/'timing'
font=str(root.parent/'inputs/NotoSansCJKsc-Regular.otf')
fm.fontManager.addfont(font)
ink='#183340';muted='#466270';teal='#007873';brick='#C54B25'
plt.rcParams.update({'font.family':[fm.FontProperties(fname=font).get_name(),'DejaVu Sans'],'axes.unicode_minus':False,'font.size':11,'text.color':ink,'xtick.color':muted,'ytick.color':muted,'axes.labelcolor':ink,'axes.edgecolor':'#9db4bd','axes.spines.right':False,'axes.spines.top':False})
events=list(csv.DictReader((folder/'events.csv').open()))
ctrl=json.loads((folder/'controls.json').read_text())
fig=plt.figure(figsize=(13,7.2),dpi=155)
fig.text(.06,.918,'A800  |  降频台阶与功率记录的时间关系',size=21,weight='normal')
fig.text(.06,.856,'以每个台阶前最近一次 NVML 缓冲功率时间戳为零点。阴影是观察数据后选择的 1–7 ms 区间。',size=12,color=muted)
for j,(m,col,name) in enumerate([('lite',teal,'低频轮询  lite'),('probe',brick,'常规轮询  probe')]):
    ax=fig.add_axes([.075,.528-.315*j,.53,.215])
    lag=np.array([float(r['lag_ms']) for r in events if r['mode']==m])
    ct=int(np.sum((lag>=1)&(lag<=7)))
    ax.axvspan(1,7,color=col,alpha=.07)
    ax.hist(lag,bins=np.arange(0,22.51,.5),color=col,rwidth=.91)
    ax.set(xlim=(0,22),xticks=range(0,23,2),ylabel='台阶数量')
    ax.set_title(name,loc='left',color=col,weight='normal',pad=9,size=13)
    ax.set_title(f'{ct}/{len(lag)} 落在阴影区内    中位数 {np.median(lag):.2f} ms',loc='right',pad=9,size=11)
    if j:ax.set_xlabel('台阶估计时刻与前一条功率时间戳之差 (ms)')
ax=fig.add_axes([.71,.266,.252,.443])
x=np.arange(3)
for j,(m,col) in enumerate([('lite',teal),('probe',brick)]):
    v=[ctrl[m+'_all'][k] for k in ('equal_phase_R','fixed20_R','fixed_median_R')]
    loc=x+.35*(j-.5)
    ax.bar(loc,v,color=col,width=.31,label=m)
    for i,q in zip(loc,v):ax.text(i,q+.02,f'{q:.2f}',ha='center',size=10)
ax.set(ylim=(0,1.08),xticks=x,xticklabels=['实际时戳','固定 20 ms','固定中位周期'])
ax.tick_params(axis='x',labelsize=10)
ax.set_title('相位集中度 R  |  按启动段等权',pad=22,weight='normal',size=13)
ax.legend(frameon=False,loc='upper right')
fig.text(.06,.079,'R 越接近 1，台阶在采样间隔中的位置越集中。固定中位周期分别为 20.128 ms 和 20.165 ms。',color=muted)
fig.text(.06,.038,'GPU 时刻用主机提交时间加探针相对时间估算，未测量启动延迟。这里的偏移不能直接解释为 PMU 响应时间。',color=muted)
fig.savefig(folder/'phase.png')
