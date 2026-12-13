import time,sys,subprocess as sp,threading,os,re,csv,pathlib
uuid=os.environ['A800_GPU_UUID']
base=pathlib.Path.cwd(); mode=sys.argv[1];os.environ['CUDA_VISIBLE_DEVICES']=uuid
folder=base/mode;folder.mkdir();os.chdir(folder)
args=['nvidia-smi','-i',uuid];before=sp.check_output(args+['-q'],text=True);open('before.txt','w').write(before)
assert '37:00.0' in before and '92.00.A4.00.0D' in before and '300.00 W' in before
p=sp.Popen(['stdbuf','-oL']+args+['-q','-d','CLOCK,VOLTAGE','-lms','6'],stdout=sp.PIPE,text=True)
def log():
 with open('vf.csv','w',buffering=1) as f:
  w=csv.writer(f);w.writerow(['begin_ns','end_ns','gr','sm','mV']);a=g=s=None
  for line in p.stdout:
   t=time.monotonic_ns();x=line.strip()
   if x.startswith('GPU 0000'):a=t;g=s=None
   if x.startswith('Graphics ') and 'MHz' in x and g is None:g=int(x.split()[-2])
   if x.startswith('SM ') and 'MHz' in x and s is None:s=int(x.split()[-2])
   if x.startswith('Graphics ') and 'mV' in x and all([a,s,g]):w.writerow([a,t,g,s,float(x.split()[-2])])
th=threading.Thread(target=log);th.start()
try:
 with open(base/(mode+'.plan')) as plan:sp.run([base/'permute_run'],stdin=plan,check=True,timeout=190)
finally:
 p.terminate();p.wait();th.join();open('after.txt','w').write(sp.check_output(args+['-q'],text=True))
