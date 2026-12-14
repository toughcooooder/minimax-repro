from comparison import *
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
font=str(base/'inputs/NotoSansCJKsc-Regular.otf')
fm.fontManager.addfont(font)
ink='#16313e';teal='#047873';orange='#c95222';blue='#345c90';pale='#a7bbcf'
plt.rcParams.update({'font.family':[fm.FontProperties(fname=font).get_name(),'DejaVu Sans'],'font.size':10.5,'text.color':ink,'axes.labelcolor':ink,'xtick.color':'#425a6a','ytick.color':'#425a6a','axes.spines.top':False,'axes.spines.right':False,'axes.edgecolor':'#97b2be','axes.unicode_minus':False})
def read(name,**kwargs):
    return [r for r in csv.DictReader((out/(name+'.csv')).open()) if all(r[k]==v for k,v in kwargs.items())]
def vals(rows,key):return np.array([float(r[key]) for r in rows])
def main():
    fig,((a,b),(c,d))=plt.subplots(2,2,figsize=(13.5,9))
    fig.subplots_adjust(top=.82,bottom=.12,left=.08,right=.959,wspace=.32,hspace=.56)
    fig.text(.05,.927,'A100  |  400 W 下，输入排列和前序负载怎样影响频率',size=20)
    fig.text(.05,.882,'GPU 1     /     A100-SXM4-80GB     /     8192³ BF16 稠密 GEMM     /     cuBLAS 12.4     /     2026-12-13',size=11,color='#476472')
    for ax in (a,b,c,d):ax.grid(axis='y',alpha=.22);ax.set_axisbelow(True)
    rows=read('grouped',card='A100_400',mode='crosscheck')
    x=vals(rows,'pct')
    a.plot(x,vals(rows,'SM_MHz'),'o-',color=teal)
    a.set(ylim=(1200,1440),xlabel='B 矩阵中保留的随机数据 (%)',ylabel='平均 SM 频率 (MHz)')
    w=a.twinx();w.spines['right'].set_visible(True);w.plot(x,vals(rows,'W'),'s--',color=orange,ms=5)
    w.set(ylim=(320,415),ylabel='平均板功率 (W)')
    w.yaxis.label.set_color(orange);w.tick_params(axis='y',colors=orange);a.yaxis.label.set_color(teal);a.tick_params(axis='y',colors=teal)
    a.set_title('A    功率接近上限后，频率继续降低',loc='left',pad=12)
    z=read('phases',card='A100_400',mode='perm')
    if z:
        f=np.array([vals([r for r in z if r['layout']==name],'SM_MHz') for name in layout_names]).T
        for y in f:b.plot(range(4),y,color=pale,alpha=.8,linewidth=1,marker='o',ms=3)
        b.plot(range(4),f.mean(0),color=teal,linewidth=2,marker='o',ms=7)
        for k,y in enumerate(f.mean(0)):b.text(k,y+12,f'{y:.1f}',ha='center',color=teal)
        b.set_xticks(range(4),['连续列','交错列','交错行','斜向交错'])
        b.set(xlim=(-.28,3.28),ylim=(1210,1400),ylabel='平均 SM 频率 (MHz)',xlabel='每种排列 4 段，细线为各轮，粗线为均值')
    b.set_title('B    同一批 B 元素重排，随机元素占 50%',loc='left',pad=12)
    traces=read('clock_traces',card='A100_400',mode='lite')
    for pause,col in zip([0,10,40,250],[teal,orange,blue,'#9a7025']):
        q=[r for r in traces if int(r['pause'])==pause]
        t=vals(q,'t_ms').reshape(-1,140)
        c.plot(t[0],vals(q,'MHz').reshape(-1,140).mean(0),color=col,label=f"{vals(q,'gap_ms').mean():.1f} ms",linewidth=2)
    c.set(xlim=(0,175),ylim=(1180,1470),ylabel='单 SM 有效频率 (MHz)',xlabel='重启后经过时间 (ms)')
    c.legend(ncol=2,frameon=False,fontsize=9)
    c.set_title('C    同一 GEMM，间隔更短时初始升频更小',loc='left',pad=12)
    q=read('predictions',card='A100_400')
    if q:
        f=vals(q,'SM_MHz');y=vals(q,'pred_layout');plain=vals(q,'pred_pooled')
        d.plot([1150,1450],[1150,1450],':',color='#6c8495')
        for v,col,mark,label in [(plain,orange,'x','忽略排列'),(y,teal,'o','区分排列')]:
            d.scatter(f,v,s=34,color=col,marker=mark,label=f'{label}  MAE {abs(f-v).mean():.2f} MHz')
        d.legend(frameon=False,fontsize=9,loc='upper left');d.set(xlim=(1210,1420),ylim=(1210,1420),xlabel='实测稳态均值 (MHz)',ylabel='预测稳态均值 (MHz)')
    d.set_title('D    冻结参数后，换种子和输入比例验证 16 段',loc='left',pad=12)
    fig.text(.055,.03,'A、B、D 使用结束前 2.00 至 0.05 秒的稳态窗口。C 使用 GPU 内部计时器，每 5 ms 汇总一次，图例为实际平均间隔。',color='#476472')
    fig.savefig(out/'results.png',dpi=160)
if __name__=='__main__':main()

def window_plot():
    rows=read('window_trace');summary=read('window_contrast')
    if not summary:return
    fig,(a,b)=plt.subplots(1,2,figsize=(13.5,4.75),gridspec_kw={'width_ratios':[1.45,1]})
    fig.subplots_adjust(top=.76,bottom=.21,left=.075,right=.963,wspace=.24)
    fig.text(.05,.891,'从板级参数到实测  |  估算的历史窗口附近是否出现降频？',size=17)
    for ax in (a,b):ax.grid(axis='y',alpha=.23);ax.set_axisbelow(True)
    a.axvspan(850,1000,color='#f2d4aa',alpha=.55)
    a.axvline(860.43,color='#9a611c',ls='--',lw=1.2)
    a.text(870,1430,'860 ms',color='#91591a',fontsize=9)
    for k,name,col in [('100','全部随机',teal),('0','全零',orange)]:
        z=[r for r in rows if r['pct']==k];y=vals(z,'MHz').reshape(8,320).reshape(8,80,4).mean(2)
        x=np.arange(10,1600,20)
        a.fill_between(x,*np.percentile(y,[25,75],axis=0),color=col,alpha=.16)
        a.plot(x,y.mean(0),color=col,label=name,lw=1.9)
        vals0=vals([r for r in summary if r['pct']==k],'contrast')
        b.scatter(np.arange(1,9),vals0,color=col,marker='o' if k=='100' else 'x',s=43,label=f'{name}  {np.mean(vals0):+.2f} MHz')
        b.axhline(np.mean(vals0),color=col,ls='--',lw=1.3,alpha=.8)
    a.set(xlim=(0,1600),ylim=(1170,1460),xlabel='GPU 探针启动后 (ms)',ylabel='有效频率 (MHz)')
    a.legend(loc='lower left',ncol=2,frameon=False)
    b.set(xlim=(.45,8.55),xticks=range(1,9),ylim=(-62,25),xlabel='配对次序',ylabel='中窗相对前后两窗的频差 (MHz)')
    b.legend(loc='lower right',frameon=True,framealpha=.94,edgecolor='white',fontsize=9)
    a.set_title('A    每组 8 次，实线为均值，色带为四分位区间',loc='left',pad=10)
    b.set_title('B    逐对频差，虚线为组内均值',loc='left',pad=10)
    fig.text(.054,.038,'中窗 850–1000 ms，参照窗 600–750 ms 与 1100–1250 ms。虚线位置按 43 × 667 × 30 µs 推算，未观测内部环形缓冲。',color='#476472')
    fig.savefig(out/'window.png',dpi=150)
if __name__=='__main__':window_plot()
