"""Verify local board records independently of the generic VBIOS parser."""
from comparison import *
import struct
sys.path.insert(0,str(base/'offline'))
import budget,board
def run():
    b=(here/'prom-snapshot.bin').read_bytes()
    assert b==(here/'confirm/prom-snapshot.bin').read_bytes()
    digest=hashlib.sha256(b).hexdigest()
    assert digest=='defcb1a385ae1a52f2de6251bcaff7a3cd4da4a3b16b83d8215f72792ededd9b'
    assert b[:4]==b'NVGI' and b[5]==3
    def u32(o):return struct.unpack_from('<I',b,o)[0]
    directory=u32(u32(8)&0xfffff)+4096
    assert b[directory:directory+4]==b'RFRD'
    origin=u32(directory+8)
    assert origin==0x5e00
    for a,e in [(origin,0xc000),(0xc000,0xc600),(0xc600,0x47200)]:assert sum(b[a:e])%256==0
    assert b[0x5eb0:0x5eb6]==b'\xff\xb8BIT\x00'
    assert origin+u32(0x6006)==0x45a25 and origin+u32(0x6046)==0x6b09
    result=board.parse_rom(b)
    assert result==json.loads((here/'rom.json').read_text())['result']
    power=result['tables']['power']['decoded'];volt=result['tables']['vdt']['decoded']
    assert result['bios_version']=='92.00.45.00.05' and result['images'][0]['device']=='0x20b2'
    off=0x45a25
    version,h,w,n,period,period2,rw,rn,tgp=struct.unpack_from('<4BHH3B',b,off)
    assert (version,h,w,n,period,period2,rw,rn,tgp)==(48,44,66,20,20,20,14,15,2)
    assert off+h+w*n+rw*rn+13*13==origin+u32(0x5fda+0x40)
    assert 0x6b09+4+24*4==origin+u32(0x5fda+0x68)
    slots=[];fields=[]
    def item(p,length,desc,meaning):
        fields.append(dict(offset=hex(p),size=length,bytes=b[p:p+length].hex(' '),field=desc,value=meaning))
    item(off,11,'Power header','v3.0, period raw 20/20, TGP index 2')
    for i in range(n):
        a=off+h+i*w
        kind,ch,limit_a,limit_b,limit_c=struct.unpack_from('<BBIII',b,a)
        row=power['entries'][i]
        assert row['rom_class']==kind&15 and row['file_offset']==hex(a)
        if row.get('skipped'):continue
        flag,N,H,low,high,mul=struct.unpack_from('<BBBHHB',b,a+34)
        assert (row['past_sample_count'],row['next_sample_count'],row['ratio_min_raw'],row['ratio_max_raw'],row['sample_mult_raw'])==(N,H,low,high,mul)
        slots.append(dict(slot=i,file_offset=hex(a),rom_class=hex(kind&15),channel=ch,raw_02=limit_a,raw_06=limit_b,raw_0a=limit_c,flags=hex(flag),N=N,H=H,lo_Q12=low,hi_Q12=high,sample_mult=mul))
        if i==2:
            assert (kind,ch,limit_a,limit_b,limit_c)==(1,0,100000,400000,400000)
            assert (flag,N,H,low,high,mul)==(2,43,7,3072,4224,1)
            item(a+2,12,'TGP raw limits','100000,400000,400000')
            item(a+14,2,'FB/core relation slots','1 / 0')
            item(a+34,8,'enable,N,H,min,max,multiplier','1,43,7,0.75,1.03125,1')
            assert row['resolved']['fb_rel']['policy_slot_raw']==1 and row['resolved']['core_rel']['policy_slot_raw']==0
        if i in (0,15):
            assert struct.unpack_from('<HHB',b,a+14)==(2048,4096,1)
            assert row['up']==.5 and row['down']==1 and row['k_window']==1 and row['search_flag']==1
            item(a+14,5,f'policy {i} gains and K window','0.5,1,1')
            item(a+34,1,f'policy {i} flags',hex(flag))
    for i in range(2):
        a=off+h+n*w+i*rw
        assert struct.unpack_from('<BBH',b,a)==(1,i,4096)
        item(a,4,f'relation {i}: type,policy,raw','1,'+str(i)+',4096')
        v=volt['entries'][i]
        assert (v['type_raw'],v['min_uv_raw'],v['max_uv_raw'],v['base_low24'],v['scale_low24'])==(2,300000,1300000,300000,1000000)
        item(0x6b0d+24*i,24,f'voltage device {i}',f"type 2, operation {v['operation']}")
    save('rom_slots',slots);save('rom_bytes',fields)
    t=power['entries'][2];L=400000
    print('sha256',digest,'N/H',t['past_sample_count'],t['next_sample_count'],'limits mW',budget.q12(L,t['ratio_min_raw']),budget.q12(L,t['ratio_max_raw']))
    print('TGP: ticks',((period*1000+29)//30)*t['sample_mult_raw'])
    for name in ['power','vdt']:
        table=result['tables'][name];start=int(table['file_offset'],16)
        data=b[start:start+table['size']]
        assert hashlib.sha256(data).hexdigest()==table['sha256']
        (here/(name+'-table.bin')).write_bytes(data)
if __name__=='__main__':run()
