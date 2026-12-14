import os,re,sys,subprocess,functools
from pathlib import Path
K=os.environ.get('K','/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary')
symbols={s:(int(v,16),int(size,16)) for v,size,ty,s in (l.split() for l in subprocess.check_output(['nm','-nS',K],text=True).splitlines() if len(l.split())==4) if ty.lower()=='t'}
def show(name):
 if name.isdigit():name='_nv'+name.zfill(6)+'rm'
 a,n=symbols[name];p=Path('asm')/(name+'.asm')
 if not p.is_file():p.write_bytes(subprocess.check_output(['objdump','-drw','-Mintel','--no-show-raw-insn','--start-address='+hex(a),'--stop-address='+hex(a+n),K]))
 t=p.read_text().split('Disassembly of section .text:')[-1]
 print(re.sub(r'\s*[0-9a-f]+: R_X86_64_[A-Z0-9]+\s+', '  # ',re.sub(r' <_nv[0-9]+rm\+0x[0-9a-f]+>','',t)))
if __name__=='__main__':
 for n in sys.argv[1:]:show(n)
