from common import *
import os,matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt,font_manager as fm
font=os.getenv('CJK_FONT','/data/wly/minimax-a800-repro/inputs/NotoSansCJKsc-Regular.otf')
fm.fontManager.addfont(font)
ink='#183148';muted='#475e70';teal='#007770';blue='#536da0';red='#c35427'
mpl.rcParams.update({'font.family':fm.FontProperties(fname=font).get_name(),'font.size':11,'axes.unicode_minus':False,'text.color':ink,'xtick.color':muted,'ytick.color':muted})
fig=plt.figure(figsize=(12.7,7.7),facecolor='white')
tr=list(csv.DictReader(open(root/'traces.csv')))
ff=list(csv.DictReader(open(root/'ffn.csv')))
fig.text(.06,.922,'单层 FFN 内的频率变化',fontsize=23)
fig.text(.06,.866,'A100 SXM4 80 GB   /   400 W   /   BF16   /   原生 prefill   /   每条曲线按层与复测轮次取中位数',color=muted,fontsize=12)
fig.text(.06,.805,'GPC 频率 （MHz）',color=muted)
for i,model in enumerate(models):
    ax=fig.add_axes([.08+.49*i,.355,.384,.378])
    data=[(8,1024,blue),(16,2048,teal), (8,4096,red) if i==0 else (16,4096,red)]
    ax.set_title(model,loc='left',pad=14,fontsize=15)
    ax.set_xlim(0,100);ax.set_xticks(np.arange(0,101,25),[f'{t}%' for t in range(0,101,25)])
    ax.tick_params(length=0,pad=7)
    ax.grid(axis='y',color='#dbe3ed',lw=.7)
    for s in ax.spines.values():s.set_visible(False)
    for j,(b,l,c) in enumerate(data):
        def match(x):return x['model']==model and x['tag'].startswith('check') and int(x['B'])==b and int(x['L'])==l
        rr=[x for x in tr if match(x)]
        d=np.array([[float(x['bin'+str(j)]) for j in range(20)] for x in rr])
        med=np.median(d,axis=0)
        t=np.arange(2.5,100,5)
        ax.plot(t,med,color=c,lw=2.8,marker='o',ms=3)
        freq=[float(x['delta_MHz']) for x in ff if match(x)]
        xpos=.08+.49*i
        fig.text(xpos,.234-.04*j,f'{b} × {l}',color=c,fontsize=12)
        fig.text(xpos+.096,.234-.04*j,f'首尾降幅   {freq[0]:+.1f}  /  {freq[1]:+.1f} MHz',color=c,fontsize=11)
    ax.set_xlabel('单层 FFN 执行进度',labelpad=5)
    ax.set_ylim((1195,1340) if i==0 else (1310,1420))
fig.text(.06,.076,'曲线来自两轮新输入复测。每层分 20 段，首尾降幅取前 25% 与后 25% 的均频之差，再对各层取中位数。正值表示降频。',fontsize=10,color=muted)
fig.text(.06,.037,'左右两图纵轴范围不同。批量 × 每条输入长度见图例。两列降幅对应正序与反序复测。',fontsize=10,color=muted)
fig.savefig(root/'frequency.png',dpi=154)
