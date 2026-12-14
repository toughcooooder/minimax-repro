import unittest,struct
import board
def put(b,i,x,n=2):b[i:i+n]=x.to_bytes(n,'little')
def fixture(v4=False,ext=False):
    b=bytearray(3072 if ext else 1024)
    for off in range(0,len(b),1024):
        b[off:off+2]=b'\x55\xaa'
        put(b,off+24,64);p=off+64
        b[p:p+4]=b'PCIR';put(b,p+4,0x10de);put(b,p+6,0x20b2);put(b,p+10,24);put(b,p+16,2)
        b[p+20]={0:0,1024:3,2048:224}[off];b[p+21]=128 if off+1024==len(b) else 0
    b[128:139]=b'\xff\xb8BIT\x00\x00\x01\x0c\x06\x02'
    b[139]=(-sum(b[128:139]))%256
    struct.pack_into('<BBHHBBHH',b,140,66,1,5,160,80,2,112,192)
    b[160:165]=bytes.fromhex('00 45 00 92 05')
    put(b,192+44,1280 if ext else 384,4)
    put(b,192+108,600,4)
    b[600:605]=bytes([16,4,24,1,2]);put(b,612,720000,3)
    t=2304 if ext else 384
    if not v4:
        b[t:t+4]=bytes([48,37,46,1]);i=t+37;b[i]=10;b[i+1]=9;b[i+34]=66
        struct.pack_into('<HHBB',b,i+14,1024,3072,7,4)
        b[i+22:i+24]=bytes([3,2])
    else:
        b[t:t+4]=bytes([64,51,69,1]);i=t+51;b[i]=1;b[i+1]=2
    struct.pack_into('<BBHH',b,i+(7 if v4 else 35),8,10,2048,5120)
    return b
def paired():
    b=bytearray(0xe80+0x610)
    for i,n,m in [(0,4,9),(0xe80,3,4)]:
        b[i]=1;put(b,i+4,n);put(b,i+8,m,4)
    b[12]=48;put(b,34,5);b[128+7]=2;b[128+73:128+75]=bytes([2,255])
    k=128+3*112;b[k]=11;b[k+7]=4;b[k+45]=7;b[k+64:k+68]=bytes([9,4,3,2])
    b[0xe80+16+2*48+4]=3
    return b
class Test(unittest.TestCase):
    def test_versions(self):
        for v4 in [False,True]:
            for ext in [False,True]:
                r=board.parse_rom(fixture(v4,ext))
                self.assertEqual(r['bios_version'],'92.00.45.00.05')
                self.assertEqual(r['tables']['vdt']['decoded']['entries'][0]['min_uv_raw'],720000)
                t=r['tables']['power'];self.assertEqual(t['file_offset'],hex(2304 if ext else 384))
                e=t['decoded']['entries'][0]
                self.assertEqual([e[k] for k in ['past_sample_count','next_sample_count','ratio_min','ratio_max']],[8,10,.5,1.25])
                if not v4:
                    self.assertEqual((e['up'],e['down'],e['k_window']),(.25,.75,7))
                    self.assertEqual(e['first_rail_pair_raw']+e['second_rail_pair_raw'],[9,4,3,2])
                else:self.assertNotIn('up',e)
    def test_ifr(self):
        for v in [1,2,3]:
            b=bytearray(8192);b[:4]=b'NVGI';b[5]=v;put(b,6,16);put(b,8,32,4)
            put(b,20,8192,4);put(b,32,128,4);b[4224:4228]=b'RFRD';put(b,4232,8192,4)
            self.assertEqual(board.parse_rom(b+fixture())['bit_at'],hex(8192+128))
    def test_npde(self):
        b=fixture(ext=True);b[85]=128
        struct.pack_into('<4sHHHB',b,96,b'NPDE',256,11,2,0)
        self.assertEqual(len(board.parse_rom(b)['images']),3)
    def test_contiguous_extensions(self):
        b=fixture(ext=True)
        b[1024+84]=224
        put(b,192+44,2304,4)
        self.assertEqual(board.parse_rom(b)['tables']['power']['file_offset'],hex(2304))
        put(b,192+44,2050,4)
        with self.assertRaises(ValueError):board.parse_rom(b)
    def test_disabled(self):
        b=fixture();b[384+37+34]=64
        self.assertEqual(board.parse_rom(b)['tables']['power']['decoded']['entries'][0]['past_sample_count'],0)
    def test_multiplier(self):
        b=fixture()
        def row():return board.parse_rom(b)['tables']['power']['decoded']['entries'][0]
        self.assertEqual(row()['zero_multiplier_550_90_07']['context_468_gt_0x13374e2'],'return 0x40')
        b[384+37+41]=3
        self.assertNotIn('zero_multiplier_550_90_07',row())
        self.assertIn('host_condition',row())
    def test_invalid(self):
        for i in [0,64,68,74,80,139,147,384,385,386,387,600]:
            b=fixture();b[i]^=255
            with self.subTest(offset=i),self.assertRaises(ValueError):board.parse_rom(b)
        for n in (0,16,80,512,1023,2048,3071):
            with self.assertRaises(ValueError):board.parse_rom(fixture(ext=True)[:n])
        b=fixture();put(b,192+44,0xfffffffe,4)
        with self.assertRaises(ValueError):board.parse_rom(b)
    def test_pairs(self):
        b=paired();r=board.report('paired',b)
        self.assertEqual(r['edges'],[dict(source=0,role='fb_rel',relation_slot=2,target=3)])
        self.assertEqual(r['policies']['entries'][1]['ticks_if_scheduled'],668)
        self.assertEqual(r['policies']['entries'][1]['rail_pairs'][1]['rail'],2)
        for i in (128+73,0xe80+16+2*48+4,128+3*112+45,135):
            x=b.copy();x[i]=0 if i in (135,128+3*112+45) else 1
            with self.assertRaises(ValueError):board.report('paired',x)
        with self.assertRaises(ValueError):board.report('paired',b[:-1])
