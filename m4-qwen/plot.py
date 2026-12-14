import csv
import numpy as np
import matplotlib as mpl
mpl.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter
from matplotlib.lines import Line2D
from pathlib import Path
data=list(csv.DictReader(open('results/summary.csv')))
models=sorted({r['model'] for r in data})
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':'#182d40','font.size':10})
fig,axes=plt.subplots(1,len(models),figsize=(13.2,6.6),squeeze=False)
fig.subplots_adjust(left=.104,right=.974,bottom=.15,top=.74,wspace=.35)
fig.text(.042,.922,'Qwen3    /    End-to-end latency reduction',size=20,weight='bold')
fig.text(.042,.863,'2 × A100 SXM4 80 GB    •    TP 2    •    BF16    •    64 generated tokens    •    three paired runs per setting',size=11,color='#55677a')
styles=[('matched','Fused QKV + O','#c54b30',-.155),('epilogue','Fused post-processing only','#007970',.155)]
fig.legend([Line2D([0],[0],color=c,lw=6) for _,_,c,_ in styles],[s for _,s,_,_ in styles],loc='upper left',bbox_to_anchor=(.033,.838),frameon=False,ncol=2,fontsize=11)
for ax,model in zip(axes[0],models):
    ax.set_title(model,loc='left',size=13,pad=10,weight='bold')
    sub=[r for r in data if r['model']==model]
    for mode,_,color,off in styles:
        rows=[r for r in sub if r['mode']==mode]
        y=np.arange(len(rows))
        vals=[float(r['wall_ms_gain_pct']) for r in rows]
        ax.barh(y+off,vals,height=.255,color=color)
        for i,v in enumerate(vals):
            ax.text(v+(.45 if v>=0 else -.45),i+off,f'{v:+.1f}%',color=color,va='center',ha='left' if v>=0 else 'right',fontsize=8.5)
    ax.set_yticks(y,labels=[r['input']+' × '+r['batch'] for r in rows],fontsize=9.5)
    ax.set_ylim(len(rows)-.42,-.62)
    ax.set_xlim(min(-10,min(float(r['wall_ms_gain_pct']) for r in sub)-7.6),max(8,max(float(r['wall_ms_gain_pct']) for r in sub)+3.4))
    ax.xaxis.set_major_formatter(FuncFormatter(lambda x,pos:f'{x:g}%'))
    ax.set_axisbelow(True)
    ax.grid(axis='x',color='#e2e9ed')
    ax.axvline(0,color='#89959c',lw=1)
    for spine in ax.spines.values():spine.set_visible(False)
    ax.tick_params(axis='both',length=0,pad=6,labelcolor='#465a6a')
fig.text(.042,.044,'Rows show input tokens × batch size. Positive values indicate lower wall time than native SGLang. Axis scales differ by model.',size=10,color='#55677a')
fig.savefig('latency.png',dpi=170)
