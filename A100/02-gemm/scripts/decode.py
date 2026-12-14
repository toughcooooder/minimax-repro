"""Offline decoder for explicitly selected, already extracted tables and PMU group payloads.
No device access, scanning or auto-selection. All numbers are little-endian.
"""
import argparse,struct,hashlib,json,stat
from pathlib import Path

def need(ok,why):
    if not ok: raise ValueError(why)
def U(b,x,n=4):
    need(0<=x<=len(b)-n,'truncated field');return int.from_bytes(b[x:x+n],'little')
def ratios(b,x,active=True):
    past,nxt,lo,hi=struct.unpack_from('<BBHH',b,x) if active else (0,0,0,0)
    d=dict(past_sample_count=past,next_sample_count=nxt,ratio_min_raw=lo,ratio_max_raw=hi,ratio_min=lo/4096,ratio_max=hi/4096)
    if past and (not nxt or hi<lo):d['warning']='inconsistent integral parameters, verify source and offsets'
    return d
def gains(b,x):
    u,d=struct.unpack_from('<HH',b,x)
    return dict(up_raw=u,down_raw=d,up=u/4096 if u else 'bypass',down=d/4096 if d else 'bypass')
def rom_table(b,kind):
    need(len(b)>=4,'short header');v,h,s,n=b[:4];need(h>=4 and s and h+n*s<=len(b),'invalid table span')
    r=dict(version=hex(v),header=h,stride=s,count=n,entries=[])
    if kind=='vdt':need(v>>4==1 and s>=24,'expected voltage-device 1.x table')
    else:
        ver=v>>4;need((ver==3 and h>=30 and s>=46) or (ver==4 and h>=51 and s>=69),'unsupported table format')
        ro=8 if ver==3 else 4;rs,nr=b[ro:ro+2];p=h+n*s
        need(not nr or (rs>=(4 if ver==3 else 18) and p+rs*nr<=len(b)),'truncated relationship table')
        r['base_period_raw']=U(b,4 if ver==3 else 12,2)
        r['relationships']=[dict(slot=j,raw_type=b[p+j*rs]&15,policy_slot_raw=b[p+j*rs+1],hex=b[p+j*rs:p+(j+1)*rs].hex()) for j in range(nr)]
        if ver==3:r['tgp_slot_raw']=b[10]
    for i in range(n):
        o=h+s*i;t=b[o:o+s];e=dict(slot=i,offset=hex(o),raw=t.hex());r['entries'].append(e)
        if kind=='vdt':
            e.update(type_raw=t[0],domain=t[1],settle_raw=U(t,2,2))
            if t[0]==2:
                e.update(min_uv_raw=U(t,8,3),max_uv_raw=U(t,12,3),operation=t[11],base_low24=U(t,16,3),scale_low24=U(t,20,3),step_field=t[19])
            continue
        v3=ver==3;cls=(t[0]&15)|(((t[66]&15)<<4) if s>66 else 0) if v3 else t[0]
        e.update(rom_class=cls)
        if cls==0 or (v3 and cls==7): e['skipped']=True;continue
        flags=t[34] if v3 else U(t,1);ix=35 if v3 else 7
        e.update(channel=t[1 if v3 else 5],unit=(t[0]>>4)&1 if v3 else flags&1,integral_flag=bool(flags&2),**ratios(t,ix,flags&2))
        if v3:e.update(sample_mult_raw=t[41],input_filter=(flags>>2)&15,filter_param_raw=U(t,42))
        else:e.update(sample_mult_raw=t[6])
        if cls==1:
            k=14 if v3 else 33;e.update(fb_rel=t[k],core_rel=t[k+1])
            e['resolved']={name:r['relationships'][e[name]] if e[name]<len(r['relationships']) else None for name in ('fb_rel','core_rel')}
        if v3 and cls==10:e.update(pmu_type_candidate='0x0b',search_flag=(flags>>6)&1,k_window=t[18],**gains(t,14))
        if v3 and cls==17:e.update(pmu_type_candidate='0x10',rel_first=t[18],rel_last=t[19])
    return r

# (header, record, wire group tag, maximum slots)
layout={'policy':(128,112,1,32),'relation':(16,48,1,32),'device':(16,64,1,32),'rail':(32,80,1,32),'fll':(32,48,1,32),'vf':(272,32,5,512)}
def group(b,k):
    h,s,tag,cap=layout[k];need(len(b)>=h and b[0]==tag,'unexpected group header')
    count=U(b,4,2);mask=U(b,8,cap//8)
    need(count<=cap and not (mask>>count) and len(b)>=h+s*mask.bit_length(),'bad group size, mask or payload length')
    r=dict(kind=k,slots=count,mask=hex(mask),entries=[])
    if k=='policy':r.update(version=hex(b[12]),period_raw=U(b,34,2),timer_mult_raw=b[16],domain=hex(U(b,84)))
    if k=='fll':r.update(lut_step_raw=U(b,16),lut_min_raw=U(b,20),lut_count=b[24])
    for i in range(count):
        if not (mask>>i)&1:continue
        off=h+i*s;t=b[off:off+s];typ=t[0];e=dict(slot=i,type=hex(typ),offset=hex(off));r['entries'].append(e)
        if k=='policy':
            e.update(channel=t[4],unit=t[6],sample_mult=t[7],limit_raw=U(t,8),input_filter=t[26],filter_param=t[27],**ratios(t,20))
            if typ==11:e.update(search_flag=t[44],k_window=t[45],**gains(t,46))
            if typ==0:e.update(fb_rel=t[73],core_rel=t[74])
        elif k=='relation':
            e.update(policy_slot=t[4]);
            if typ==0:e['relation_q12']=U(t,8,2)
        elif k=='device':
            need(typ==3,'unrecognized device type');e.update(min_raw=U(t,12),max_raw=U(t,16),step_raw=U(t,20),period=U(t,28),base_raw=U(t,32),scale=struct.unpack_from('<i',t,36)[0],backend=U(t,40))
        elif k=='rail': e.update(main_device=t[17],device_mask=hex(U(t,24)))
        elif k=='fll':e.update(device_id=t[4],rail=t[8],domain=hex(U(t,16)),field_a=U(t,10,2),field_c=U(t,12,2))
        elif k=='vf':
            need(typ in (5,7,8),'unexpected VF type');e['input_only']=True
            if typ==5:e.update(freq_seed_raw=U(t,6,2),param8=U(t,8))
            else:e.update(param8=U(t,8),paramC=U(t,12),param10=U(t,16))
    return r

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('kind',choices=['power','vdt',*layout]);p.add_argument('file',type=Path);p.add_argument('--offset',type=lambda x:int(x,0),default=0,help='verified table/group file offset; no automatic ROM relocation')
    a=p.parse_args();st=a.file.stat();need(stat.S_ISREG(st.st_mode) and st.st_size<=128*1024**2,'expected regular file <=128 MiB');b=a.file.read_bytes();need(0<=a.offset<len(b),'bad offset');f=group if a.kind in layout else rom_table
    print(json.dumps(dict(input_sha256=hashlib.sha256(b).hexdigest(),offset=hex(a.offset),decoder=a.kind,result=f(b[a.offset:],a.kind)),indent=2))
if __name__=='__main__':
    try:main()
    except (ValueError,struct.error,OSError) as e:raise SystemExit(str(e))
