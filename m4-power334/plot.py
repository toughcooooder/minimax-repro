import csv,os,matplotlib as mpl
mpl.use('Agg')
from matplotlib import pyplot as plt,font_manager as fm
from pathlib import Path
base=Path(__file__).parent
font=os.getenv('CJK_FONT','/data/wly/minimax-a800-repro/inputs/NotoSansCJKsc-Regular.otf')
fm.fontManager.addfont(font)
ink='#172E44';grey='#496179';teal='#007C74';blue='#3264AE'
mpl.rcParams.update({'font.family':fm.FontProperties(fname=font).get_name(),'font.size':12,'axes.unicode_minus':False,'text.color':ink,'xtick.color':grey,'ytick.color':ink})
fig=plt.figure(figsize=(13,6.5),facecolor='#F5F8FB')
fig.text(.045,.914,'A100 上的 O 投影优化与跨算子影响',fontsize=23,weight='bold')
fig.text(.045,.846,'MiniMax-M4   §3.3.4      /      Qwen3 · BF16 · TP=1      /      两张卡分别运行两个模型，均保持 400 W',color=grey,fontsize=12)
rows=list(csv.DictReader((base/'summary.csv').open()))
for idx in range(2):
    l=.045+idx*.486
    ax=fig.add_axes([l+.142,.223,.282,.465])
    if idx==0:
        title='真实优化  ·  整段 prefill 耗时降幅'
        r=[x for x in rows if x['profile']=='0' and x['metric']=='ms']
        labs=[('复测  ' if x['mode']=='holdout' else '')+x['model'][6:]+'   '+x['B']+'×'+x['L'] for x in r]
    else:
        title='固定输出回放  ·  后继算子耗时降幅'
        r=[x for x in rows if x['mode']=='replay' and x['metric']=='down' and x['arm'] in 'ZS']
        labs=[x['model'][6:]+('  占位' if x['arm']=='Z' else '  跳过') for x in r]
    fig.text(l,.745,title,fontsize=15,weight='bold')
    ax.set_facecolor('#F5F8FB')
    mx=max(float(x['high_pct']) for x in r)
    mn=min(0,min(float(x['low_pct']) for x in r))
    ax.set_xlim(mn-.1*mx,mx*1.48);ax.set_ylim(len(r)-.45,-.6)
    ax.set_yticks(range(len(r)),labs,fontsize=11)
    ax.tick_params(length=0,pad=8)
    for s in ax.spines.values():s.set_visible(False)
    ax.axvline(0,color='#8C9FAB',lw=1);ax.grid(axis='x',color='#D8E0E7',lw=.7)
    for i,x in enumerate(r):
        pt,lo,hi=[float(x[k]) for k in ('pct','low_pct','high_pct')]
        color=(teal if x['arm']!='S' else blue) if lo>0 else '#697D92'
        ax.errorbar(pt,i,xerr=[[pt-lo],[hi-pt]],fmt='o',color=color,capsize=4,elinewidth=2.3,ms=7)
        ax.text(hi+.04*mx,i,f'{pt:+.2f}%' if abs(pt)>.005 else '≈ 0%',va='center',color=color,fontsize=11)
    ax.xaxis.set_major_formatter(mpl.ticker.PercentFormatter(100,decimals=1))
    ax.xaxis.set_major_locator(mpl.ticker.MaxNLocator(5))
fig.text(.045,.094,'点为平均耗时降幅，横线为按配对块计算的近似 95% 置信区间。正值表示加速。左图标注批量 × 每条输入长度。',color=grey,fontsize=11)
fig.text(.045,.045,'右图均为 8 × 512，固定 QKV 与 O 的输出，只比较 Attention 和 FFN。占位和跳过仅用于诊断，不能直接用于生成。',color=grey,fontsize=11)
fig.savefig(base/'figure.png',dpi=145)
