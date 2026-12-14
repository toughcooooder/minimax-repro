import csv,json,numpy as np,os
from pathlib import Path
import matplotlib
matplotlib.use('Agg')
from matplotlib import pyplot as plt,font_manager as fm
here=Path(__file__).resolve().parent;o=here/'analysis'
font=here/'../../../inputs/NotoSansCJKsc-Regular.otf'
if font.is_file():
    fm.fontManager.addfont(str(font))
    plt.rcParams['font.family']=[fm.FontProperties(fname=str(font)).get_name(),'DejaVu Sans']
ink='#172f43';teal='#007f78';orange='#cc582a';violet='#6356ab';blue='#25669f';gray='#456173'
plt.rcParams.update({'font.size':11,'text.color':ink,'axes.labelcolor':ink,'xtick.color':gray,'ytick.color':gray,'axes.spines.top':False,'axes.spines.right':False,'axes.edgecolor':'#9ab1bc','axes.unicode_minus':False})
def rows(n):return list(csv.DictReader((o/(n+'.csv')).open()))
def v(r,k):return np.array([float(a[k]) for a in r])
layers=rows('layers');g=rows('nsys_metrics');d=rows('drops');p=rows('power');n=rows('nvml')
s=float(layers[55]['mlp_start'])
fig=plt.figure(figsize=(13,9.2),dpi=155)
fig.text(.067,.929,'Qwen3-32B  |  Prefill 期间的功率与降频',fontsize=21)
fig.text(.067,.882,'A100-SXM4-80GB     /     GPU 1     /     400 W     /     BF16     /     8 × 4,096 tokens     /     64 层，无 decode',color=gray,fontsize=12)
a=fig.add_axes([.09,.636,.857,.163])
x=np.arange(64);drop=v(layers,'drop_MHz')
a.axhline(0,color=gray,lw=.8)
a.bar(x,drop,width=.79,color=[orange if i==55 else teal if val>0 else '#8ba0ae' for i,val in enumerate(drop)])
a.set(xticks=[0,1,8,16,24,32,40,48,55,63],ylim=(-126,136),xlim=(-.8,63.9),ylabel='频率下降量 (MHz)')
a.set_title('A    注意力末 10 ms 与 MLP 开始后 60–80 ms 相比，61/64 层发生降频',loc='left',pad=10)
a.text(62,-90,'横轴为层号（从 0 起）   ·   负值表示升频',ha='right',color=gray,fontsize=10)
a.text(55,117,'L55',ha='center',color=orange,fontsize=9)
b=fig.add_axes([.09,.342,.857,.192]);c=fig.add_axes([.09,.129,.857,.169])
for ax in [b,c]:
    ax.set(xlim=(-50,105),xticks=range(-40,101,20))
    ax.axvspan(0,105,color='#e8f5f4',alpha=.83)
    ax.grid(axis='y',alpha=.2)
    ax.axvline(0,ls='--',lw=1,color='#83a2a7')
    for e in [z for z in d if z['layer']=='55']:ax.axvline(float(e['t_ms'])-s,color=orange,lw=1.1,ls=':')
b.set_title('B    L55 局部放大  |  MLP 开始后约 39 和 62 ms，出现两次明显降频',loc='left',pad=10)
b.plot(v(g,'t_ms')-s,v(g,'GPC_MHz'),color=teal,lw=1.8,label='Nsight GPC 时钟')
b.scatter(v(n,'t_ms')-s,v(n,'sm_MHz'),s=28,facecolors='white',edgecolors=blue,linewidths=1.2,label='NVML SM 时钟',zorder=3)
b.set(ylim=(1180,1372),ylabel='频率 (MHz)')
b.set_xticklabels([])
b.legend(loc='lower left',frameon=False,ncol=2,fontsize=10)
b.text(39,1350,'−43 MHz',fontsize=10,color=orange,ha='center')
b.text(62,1350,'−31 MHz',fontsize=10,color=orange,ha='center')
c.axhline(400,color='#82949e',ls='--',lw=1.2)
c.plot(v(p,'t_ms')-s,v(p,'watts'),color=orange,marker='o',ms=5,lw=1.6,label='NVML 缓冲功率')
c.set(ylim=(275,465),ylabel='板功率 (W)',xlabel='相对 L55 MLP 第一个 GPU 内核的时间 (ms)')
c.text(-48,405,'400 W 上限',color=gray,fontsize=10)
c.text(36.4,445,'436 W',color=orange,ha='center',fontsize=10)
c.legend(loc='lower right',frameon=False)
fig.text(.069,.034,'时钟、功率由不同接口异步采集。虚线标出降频时刻，功率点间连线仅供阅读。未读取 PMU 内部指令或每轮预算。',color=gray,fontsize=10)
fig.savefig(o/'overview.png')
