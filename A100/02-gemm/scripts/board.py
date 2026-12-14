"""Offline GA100 parser for saved ROMs and explicitly located configuration groups."""
from pathlib import Path
import argparse,struct,sys,hashlib,json,stat
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'minimax-repro/A800-DVFS-静态重建/板级追溯'))
import decode
from decode import need,U

def read_file(path):
    s=path.lstat()
    need(stat.S_ISREG(s.st_mode) and 0<s.st_size<=128*1024**2,'expected a nonempty saved regular file up to 128 MiB')
    b=path.read_bytes()
    need(len(b)==s.st_size,'short or changing input')
    return b

def images(b):
    start=0
    if b[:4]==b'NVGI':
        v=b[5]
        if v in (1,2):start=U(b,(U(b,6,2)&0x7fff)+4)
        elif v==3:
            rd=U(b,U(b,8)&0xfffff)+4096
            need(b[rd:rd+4]==b'RFRD','missing IFR directory')
            start=U(b,rd+8)
        else:raise ValueError('unsupported IFR')
        need(start>0 and start%4==0,'invalid PCI offset')
    cur=start; chain=[]
    for _ in range(64):
        p=cur+U(b,cur+0x18,2)
        need(p>=cur+0x1a and b[p:p+4] in (b'PCIR',b'NPDS',b'RGIS'),'missing PCI data')
        length=U(b,p+10,2)
        blocks=U(b,p+16,2)
        last=U(b,p+21,1)&128
        ext=(p+length+15)&~15
        need(length>=22 and blocks>0 and p+length<=cur+blocks*512,'bad PCI header')
        metadata_end=p+length
        if ext+4<=cur+blocks*512 and b[ext:ext+4]==b'NPDE':
            need(U(b,ext+4,2) in (0x100,0x101),'unsupported NPDE')
            size=U(b,ext+6,2);sub=U(b,ext+8,2)
            need(size>=10 and 0<sub<=blocks and ext+size<=cur+sub*512,'bad NPDE length')
            if size>10:last=U(b,ext+10,1)&128
            elif sub<blocks:last=0
            metadata_end=ext+size
            blocks=sub
        stop=cur+512*blocks
        need(stop<=len(b),'truncated PCI image')
        chain.append(dict(offset=cur,end=stop,metadata_end=metadata_end,type=b[p+20],vendor=hex(U(b,p+4,2)),device=hex(U(b,p+6,2)),checksum8=sum(b[cur:stop])&255))
        if last:break
        cur=stop
    else:raise ValueError('too many images')
    need(chain[0]['type']==0 and chain[0]['vendor']=='0x10de' and b[start:start+2] in (b'\x55\xaa',b'VN'),'unsupported base image')
    return chain

def tokens(b,base,end):
    pos=base;headers=[]
    while True:
        pos=b.find(b'\xff\xb8BIT\0',pos,end)
        if pos<0:break
        if pos+12<=end:
            v,h,s,n=struct.unpack_from('<HBBB',b,pos+6)
            if v==256 and h>=12 and s>=6 and pos+h+s*n<=end and not sum(b[pos:pos+h])%256:headers.append((pos,h,s,n))
        pos+=1
    need(len(headers)==1,'expected one valid BIT header in base image')
    pos,h,s,n=headers[0]
    found={}
    for i in range(n):
        tag,version,length,ptr=struct.unpack_from('<BBHH',b,pos+h+s*i)
        if tag not in (66,80):continue
        need(tag not in found and ptr>0 and base+ptr+length<=end,'duplicate or out-of-bounds B/P token')
        found[tag]=(version,length,base+ptr)
    need(80 in found and found[80][0]==2 and found[80][1]>=48,'need BIT P v2 with power pointer')
    version=None
    if 66 in found:
        rev,size,at=found[66]
        need(rev in (1,2) and size>=5,'unrecognized B token')
        version='.'.join(f'{x:02X}' for x in b[at:at+4][::-1]+b[at+4:at+5])
    return pos,found[80],version,pos+h+s*n

def parse_rom(b):
    chain=images(b)
    start,end=chain[0]['offset'],chain[0]['end']
    pos,(pv,length,p),version,bit_end=tokens(b,start,end)
    need(chain[0]['metadata_end']<=pos and p>=chain[0]['metadata_end'],'overlapping PCI and BIT structures')
    need(p>=bit_end or p+length<=pos,'overlapping BIT and P token')
    exts=[q for q in chain if q['type']==0xe0]
    # NVIDIA s_locateExpansionRoms derives one correction from the first E0.
    # Allow multiple contiguous E0 blocks, checking each target against its own bounds.
    need(all(left['end']==right['offset'] for left,right in zip(exts,exts[1:])),
         'non-contiguous E0 images, check mapping manually')
    tables={};spans=[]
    for name,slot in [('power',0x2c),('vdt',0x6c)]:
        if length<slot+4:continue
        ptr=U(b,p+slot)
        if ptr in (0,0xffffffff):continue
        image=chain[0]
        off=start+ptr
        if off>=end:
            need(len(exts)>0,'pointer beyond base, no expansion')
            off+=exts[0]['offset']-end
            image=next((part for part in exts if part['offset']<=off<part['end']),None)
            need(image is not None,'outside E0 images')
        need(image['metadata_end']<=off and off+4<=image['end'],'out-of-range table pointer')
        data=b[off:image['end']]
        t=decode.rom_table(data,name)
        n=t['header']+t['stride']*t['count']
        if name=='power':
            j=8 if data[0]>>4==3 else 4
            n+=data[j]*data[j+1]
        need(n<=len(data) and t['count']>0,'empty or truncated table')
        for x,y in [(pos,bit_end),(p,p+length)]:
            need(off+n<=x or off>=y,'table overlaps directory')
        spans.append((off,off+n))
        for item in t['entries']:
            item['file_offset']=hex(off+int(item['offset'],0))
            if item.get('sample_mult_raw')==0 and data[0]>>4==3:
                item['zero_multiplier_550_90_07']={'context_468_le_0x13374e2':'replace with 1','context_468_gt_0x13374e2':'return 0x40'}
            if item.get('past_sample_count'):
                item['host_condition']='550.90.07 common constructor requires nonzero capability byte +0xcc6 for nonzero N'
            if item.get('pmu_type_candidate')=='0x0b':
                x=bytes.fromhex(item['raw'])
                item['first_rail_pair_raw']=[x[1],x[0x13]]
                item['second_rail_pair_raw']=list(x[0x16:0x18])
                item['aux_flag_raw']=x[0x22]>>7
                if not item['k_window']:item['constructor_warning']='0x0b constructor rejects zero K window'
        tables[name]=dict(slot_file_offset=hex(p+slot),raw_pointer=hex(ptr),file_offset=hex(off),size=n,sha256=hashlib.sha256(data[:n]).hexdigest(),decoded=t)
    need('power' in tables,'absent power table')
    if len(spans)>1:need(max(a for a,z in spans)>=min(z for a,z in spans),'overlapping tables')
    return dict(source='ROM defaults only',images=chain,bit_at=hex(pos),p_at=hex(p),bios_version=version,tables=tables)

def group(b,kind):
    h,s,tag,cap=decode.layout[kind]
    need(len(b)>=h,'short header')
    count=U(b,4,2)
    need(0<count<=cap and h+s*count<=len(b)<=h+s*cap and (len(b)-h)%s==0,'expected full indexed slots')
    g=decode.group(b,kind)
    need(g['entries'],'no occupied slots')
    if kind=='policy':
        for row in g['entries']:
            i=int(row['offset'],0)
            row.update(limit_min_raw=U(b,i+12),limit_max_raw=U(b,i+16))
            if g['version']=='0x30':
                need(row['sample_mult']>0,'zero 3.0 multiplier')
                row['ticks_if_scheduled']=((g['period_raw']*1000+29)//30)*row['sample_mult']
            if row['type']=='0xb':
                need(row['k_window']>0,'invalid 0x0b K window')
                row['rail_pairs']=[dict(channel=b[i+j],rail=b[i+j+1],present=b[i+j+1]!=255) for j in (64,66)]
                row['aux_raw']=list(b[i+68:i+70])
    return g

def report(kind,b):
    if kind=='rom':return parse_rom(b)
    if kind=='paired':
        need(len(b)==0xe80+0x610,'expected policy and relation groups concatenated at relative offset 0xe80')
        policies=group(b[:0xe80],'policy'); relations=group(b[0xe80:],'relation')
        rel={r['slot']:r['policy_slot'] for r in relations['entries']}
        slots={r['slot'] for r in policies['entries']}
        edges=[]
        for p in policies['entries']:
            if p['type']!='0x0':continue
            for role in ('fb_rel','core_rel'):
                ix=p[role]
                if ix==255:continue
                need(ix in rel and rel[ix] in slots,'dangling relation or policy slot')
                edges.append(dict(source=p['slot'],role=role,relation_slot=ix,target=rel[ix]))
        return dict(policies=policies,relations=relations,edges=edges)
    return group(b,kind)
if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('kind',choices=['rom','paired',*decode.layout])
    ap.add_argument('file',type=Path)
    ap.add_argument('--expect-version')
    args=ap.parse_args()
    try:
        data=read_file(args.file)
        result=report(args.kind,data)
        if args.expect_version:need(result.get('bios_version')==args.expect_version.upper(),'VBIOS version mismatch')
        print(json.dumps(dict(sha256=hashlib.sha256(data).hexdigest(),kind=args.kind,result=result),indent=2))
    except (OSError,ValueError,struct.error) as exc:ap.error(str(exc))
