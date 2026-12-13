from fit import *
import matplotlib as mpl
mpl.use('Agg'); import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
font=os.getenv('CJK_FONT', '/System/Library/Fonts/STHeiti Light.ttc')
if Path(font).exists():
 fm.fontManager.addfont(font);mpl.rcParams['font.family']=[fm.FontProperties(fname=font).get_name(),'DejaVu Sans']
plt.rcParams.update({'axes.unicode_minus':False,'axes.spines.top':False,'axes.spines.right':False,'axes.titlelocation':'left','font.size':11,'axes.titlepad':12,'axes.titleweight':'bold','axes.edgecolor':'#789199','axes.labelcolor':'#213747','text.color':'#132c39','xtick.color':'#364e5b','ytick.color':'#364e5b'})
colors=['#076c72','#d95e34','#6372b2','#ad7b10'];fig,axes=plt.subplots(2,2,figsize=(13,9.5));fig.subplots_adjust(top=.82,bottom=.112,left=.077,right=.966,hspace=.51,wspace=.245)
fig.text(.055,.94,'A800 80GB PCIe   |   300 W 下，输入数据与负载历史如何改变频率',fontsize=20,weight='bold');fig.text(.055,.89,'GPU 1     /     8192 × 8192  BF16 稠密矩阵乘     /     cuBLAS 12.4     /     2026-12-13',fontsize=11,color='#476472')
for ax in axes.flat:ax.grid(axis='y',alpha=.17);ax.set_axisbelow(True)
a,b,c,d=axes.flat;r=data('.','perm_results');labels=['连续列','交错列','交错行','斜向交错'];
for i in range(4):
 y=r[r[:,2]==i,6];a.bar(i,y.mean()-1050,bottom=1050,color=colors[i],width=.62);a.text(i,y.mean()+8,f'{y.mean():.0f}',ha='center',weight='bold');
a.set_xticks(range(4),labels);a.set_ylim(1050,1280);a.set_title('A    同一批 B 元素，四种排列的稳态频率');a.set_ylabel('SM 频率 (MHz)');a.set_xlabel('每种排列 4 段，B 的一半元素置零')
y=data('.','vf_observed');y=y[y[:,3]>=20];b.fill_between(y[:,0],y[:,4],y[:,6],color='#95cfc6',alpha=.52,label='10% 至 90% 分位');b.plot(y[:,0],y[:,5],'o-',ms=4,color=colors[0],label='中位数');b.set_title('B    同卡观测到的电压与频率');b.set_ylabel('Graphics 电压 (mV)');b.set_xlabel('SM 频率 (MHz)，每档至少 20 条匹配记录');b.legend(frameon=False,fontsize=10)
x=data('.','crosscheck_forecast');c.plot([1090,1380],[1090,1380],':',color='#789199');c.scatter(x[:,4],x[:,7],s=46,color=colors[0]);c.set_title('C    连续列模型的独立验证，12 段');c.set_xlabel('实测时段均值 (MHz)');c.set_ylabel('预测档位 (MHz)');c.text(.03,.88,'平均绝对误差 5.73 MHz',transform=c.transAxes,color=colors[0]);
q=data('.','lite_5ms');
for i,target in enumerate([0,10,40,250]):
 z=q[abs(q[:,1]-target)<7];m=z[:,3].reshape(-1,140).mean(axis=0);d.plot(np.arange(140)*5+2.5,m,lw=2,color=colors[i],label=f'{z[:,1].mean():.1f} ms')
d.set_xlim(0,165);d.set_xlabel('GPU 计时探针启动后 (ms)');d.set_ylabel('单 SM 有效频率 (MHz)');d.set_title('D    相同 GEMM 再启动，短间隔抑制起始升频');d.legend(frameon=False,ncol=2,fontsize=9,loc='upper right');fig.text(.077,.025,'A 纵轴从 1050 MHz 起。B 为遥测配对，未读出出厂曲线。D 每种间隔 4 次，每 5 ms 汇总一次，图例为实际平均间隔。',fontsize=10,color='#576976');fig.savefig('results.png',dpi=155)
