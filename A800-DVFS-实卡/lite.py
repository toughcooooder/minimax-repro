import os,subprocess as sp,pathlib
id=os.environ['A800_GPU_UUID'];base=pathlib.Path.cwd();os.environ['CUDA_VISIBLE_DEVICES']=id
folder=base/'lite';folder.mkdir();os.chdir(folder);args=['nvidia-smi','-i',id,'-q'];before=sp.check_output(args,text=True);open('before.txt','w').write(before);assert '37:00.0' in before and '92.00.A4.00.0D' in before and '300.00 W' in before
try:
 with open(base/'lite.plan') as plan:sp.run([base/'lowpoll'],stdin=plan,check=True,timeout=155)
finally:open('after.txt','w').write(sp.check_output(args,text=True))
