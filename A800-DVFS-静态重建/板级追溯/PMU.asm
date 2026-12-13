000020ff: b2 cd              C  mov b32 $r13 $r12
00002101: b2 bc                 mov b32 $r12 $r11
00002103: 8b fc 1b 00           mov $r11 0x1bfc
00002107: 7e b5 0f 00           lcall 0xfb5
0000210b: f8 00                 ret
0000210d: b2 cd              C  mov b32 $r13 $r12
0000210f: b2 bc                 mov b32 $r12 $r11
00002111: 8b fc 1b 00           mov $r11 0x1bfc
00002115: 7e c8 0f 00           lcall 0xfc8
00002119: f8 00                 ret
00014f21: f9 12              C  mpush $r1
00014f23: b2 b1                 mov b32 $r1 $r11
00014f25: 18 bb 14              ld b8 $r11 D[$r11+0x14]
00014f28: b2 a0                 mov b32 $r0 $r10
00014f2a: 32 ca                 mov b8 $r10 $r12
00014f2c: 33 b4 00 0a           bra b8 $r11 0x0 ne 0x14f36
00014f30: 3d 94                 clear b8 $r9
00014f32: 3e 78 4f 01           lbra 0x14f78
00014f36: 98 09 0e            B ld b32 $r9 D[$r0+0x38]
00014f39: b3 94 00 21           bra b32 $r9 0x0 ne 0x14f5a
00014f3d: f0 b4 ff              and $r11 0xff
00014f40: b6 b4 02              shl b32 $r11 0x2
00014f43: 7e f8 34 00           lcall 0x34f8
00014f47: b5 0a 0e              st b32 D[$r0+0x38] $r10
00014f4a: 09 05                 mov $r9 0x5
00014f4c: b3 a0 00 2c           bra b32 $r10 0x0 e 0x14f78
00014f50: 18 19 14              ld b8 $r9 D[$r1+0x14]
00014f53: 35 09 28              st b8 D[$r0+0x28] $r9
00014f56: 3e 64 4f 01           lbra 0x14f64
00014f5a: 18 09 28            B ld b8 $r9 D[$r0+0x28]
00014f5d: 26 9b                 cmp b8 $r9 $r11
00014f5f: f4 0b 05              bra e 0x14f64
00014f62: f8 02                 exit
00014f64: 18 1f 15            B ld b8 $r15 D[$r1+0x15]
00014f67: 3d 94                 clear b8 $r9
00014f69: 35 0f 29              st b8 D[$r0+0x29] $r15
00014f6c: 58 1f 0b              ld b16 $r15 D[$r1+0x16]
00014f6f: 75 0f 15              st b16 D[$r0+0x2a] $r15
00014f72: 58 11 0c              ld b16 $r1 D[$r1+0x18]
00014f75: 75 01 16              st b16 D[$r0+0x2c] $r1
00014f78: 32 9a               B mov b8 $r10 $r9
00014f7a: fb 11                 mpopret $r1
00014f7c: 18 c9 0c           C  ld b8 $r9 D[$r12+0xc]
00014f7f: bf aa                 ld b32 $r10 D[$r10]
00014f81: bd e4                 clear b32 $r14
00014f83: 20 a9                 st b8 D[$r10] $r9
00014f85: b5 ab 14              st b32 D[$r10+0x50] $r11
00014f88: 18 c9 0d              ld b8 $r9 D[$r12+0xd]
00014f8b: 35 a9 01              st b8 D[$r10+0x1] $r9
00014f8e: 18 c9 0e              ld b8 $r9 D[$r12+0xe]
00014f91: 35 a9 02              st b8 D[$r10+0x2] $r9
00014f94: 98 c9 0a              ld b32 $r9 D[$r12+0x28]
00014f97: b5 a9 01              st b32 D[$r10+0x4] $r9
00014f9a: 98 c9 0b              ld b32 $r9 D[$r12+0x2c]
00014f9d: b5 a9 02              st b32 D[$r10+0x8] $r9
00014fa0: 98 c9 0c              ld b32 $r9 D[$r12+0x30]
00014fa3: b5 a9 03              st b32 D[$r10+0xc] $r9
00014fa6: 98 c9 0d              ld b32 $r9 D[$r12+0x34]
00014fa9: b5 a9 04              st b32 D[$r10+0x10] $r9
00014fac: 98 c9 0e              ld b32 $r9 D[$r12+0x38]
00014faf: b5 a9 05              st b32 D[$r10+0x14] $r9
00014fb2: 98 c9 12              ld b32 $r9 D[$r12+0x48]
00014fb5: b5 a9 0a              st b32 D[$r10+0x28] $r9
00014fb8: 98 c9 13              ld b32 $r9 D[$r12+0x4c]
00014fbb: b5 a9 0b              st b32 D[$r10+0x2c] $r9
00014fbe: bc ce 90            B add b32 $r9 $r12 $r14
00014fc1: 18 99 11              ld b8 $r9 D[$r9+0x11]
00014fc4: bc ae f0              add b32 $r15 $r10 $r14
00014fc7: 90 ee 01              add b32 $r14 $r14 0x1
00014fca: 35 f9 30              st b8 D[$r15+0x30] $r9
00014fcd: b3 e4 11 f1           bra b32 $r14 0x11 ne 0x14fbe
00014fd1: 58 c9 3a              ld b16 $r9 D[$r12+0x74]
00014fd4: 73 9e ff 00 09        bra b16 $r9 0xff ne 0x14fdd
00014fd9: 3d a4                 clear b8 $r10
00014fdb: f8 00                 ret
00014fdd: f8 02               B exit
00014fdf: 0a 02                 mov $r10 0x2
00014fe1: f8 00                 ret
00014fe3: 89 c4 23 00        C  mov $r9 0x23c4
00014fe7: f9 32                 mpush $r3
00014fe9: 98 9f 14              ld b32 $r15 D[$r9+0x50]
00014fec: 18 d9 04              ld b8 $r9 D[$r13+0x4]
00014fef: 0e 01                 mov $r14 0x1
00014ff1: b2 d1                 mov b32 $r1 $r13
00014ff3: b2 b0                 mov b32 $r0 $r11
00014ff5: bc e9 94              shl b32 $r9 $r14 $r9
00014ff8: b2 a3                 mov b32 $r3 $r10
00014ffa: fd 9f 04              and $r9 $r15
00014ffd: bf b2                 ld b32 $r2 D[$r11]
00014fff: f4 1b 09              bra ne 0x15008
00015002: 32 ea                 mov b8 $r10 $r14
00015004: 3e 7e 50 01           lbra 0x1507e
00015008: 7e f9 e2 01         B lcall 0x1e2f9
0001500c: 33 a4 00 72           bra b8 $r10 0x0 ne 0x1507e
00015010: 18 19 04              ld b8 $r9 D[$r1+0x4]
00015013: bf 00                 ld b32 $r0 D[$r0]
00015015: 35 09 08              st b8 D[$r0+0x8] $r9
00015018: 18 19 06              ld b8 $r9 D[$r1+0x6]
0001501b: 35 09 0a              st b8 D[$r0+0xa] $r9
0001501e: 18 19 05              ld b8 $r9 D[$r1+0x5]
00015021: 35 09 09              st b8 D[$r0+0x9] $r9
00015024: 98 19 03              ld b32 $r9 D[$r1+0xc]
00015027: b5 09 03              st b32 D[$r0+0xc] $r9
0001502a: 98 19 04              ld b32 $r9 D[$r1+0x10]
0001502d: b5 09 04              st b32 D[$r0+0x10] $r9
00015030: b3 24 00 29           bra b32 $r2 0x0 ne 0x15059
00015034: 35 02 14              st b8 D[$r0+0x14] $r2
00015037: 35 02 15              st b8 D[$r0+0x15] $r2
0001503a: 18 1b 05              ld b8 $r11 D[$r1+0x5]
0001503d: 18 3a 02              ld b8 $r10 D[$r3+0x2]
00015040: f0 b4 ff              and $r11 0xff
00015043: b6 b4 03              shl b32 $r11 0x3
00015046: 7e f8 34 00           lcall 0x34f8
0001504a: b5 0a 07              st b32 D[$r0+0x1c] $r10
0001504d: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x15059
00015051: f8 02                 exit
00015053: 0a 05                 mov $r10 0x5
00015055: 3e 7e 50 01           lbra 0x1507e
00015059: 98 1c 02            B ld b32 $r12 D[$r1+0x8]
0001505c: b2 0a                 mov b32 $r10 $r0
0001505e: 0b fe                 mov $r11 -0x2
00015060: 7e 6c a7 01           lcall 0x1a76c
00015064: 33 a0 00 0a           bra b8 $r10 0x0 e 0x1506e
00015068: f8 02                 exit
0001506a: 3e 7e 50 01           lbra 0x1507e
0001506e: 98 09 06            B ld b32 $r9 D[$r0+0x18]
00015071: b2 0a                 mov b32 $r10 $r0
00015073: b2 1b                 mov b32 $r11 $r1
00015075: 3d c4                 clear b8 $r12
00015077: b5 09 09              st b32 D[$r0+0x24] $r9
0001507a: 7e 21 4f 01           lcall 0x14f21
0001507e: fb 31               B mpopret $r3
00015080: 3f c9                 ld b8 $r9 D[$r12]
00015082: 33 90 09 6a           bra b8 $r9 0x9 e 0x150ec
00015086: 30 96 09              cmp b8 $r9 0x9
00015089: f4 0c 13              bra a 0x1509c
0001508c: 33 90 03 20           bra b8 $r9 0x3 e 0x150ac
00015090: 33 90 04 52           bra b8 $r9 0x4 e 0x150e2
00015094: 33 90 00 22           bra b8 $r9 0x0 e 0x150b6
00015098: 3e f6 50 01           lbra 0x150f6
0001509c: 33 90 0f 30         B bra b8 $r9 0xf e 0x150cc
000150a0: 33 90 10 37           bra b8 $r9 0x10 e 0x150d7
000150a4: 33 94 0b 52           bra b8 $r9 0xb ne 0x150f6
000150a8: 3e c1 50 01           lbra 0x150c1
000150ac: b2 cd               B mov b32 $r13 $r12
000150ae: 0c 5c                 mov $r12 0x5c
000150b0: 7e eb 54 01           lcall 0x154eb
000150b4: f8 00                 ret
000150b6: b2 cd               B mov b32 $r13 $r12
000150b8: 4c c0 00              mov $r12 0xc0
000150bb: 7e 79 55 01           lcall 0x15579
000150bf: f8 00                 ret
000150c1: b2 cd               B mov b32 $r13 $r12
000150c3: 4c 74 01              mov $r12 0x174
000150c6: 7e ea 56 01           lcall 0x156ea
000150ca: f8 00                 ret
000150cc: b2 cd               B mov b32 $r13 $r12
000150ce: 4c bc 00              mov $r12 0xbc
000150d1: 7e e3 57 01           lcall 0x157e3
000150d5: f8 00                 ret
000150d7: b2 cd               B mov b32 $r13 $r12
000150d9: 4c 20 03              mov $r12 0x320
000150dc: 7e ed 58 01           lcall 0x158ed
000150e0: f8 00                 ret
000150e2: b2 cd               B mov b32 $r13 $r12
000150e4: 0c 5c                 mov $r12 0x5c
000150e6: 7e eb 59 01           lcall 0x159eb
000150ea: f8 00                 ret
000150ec: b2 cd               B mov b32 $r13 $r12
000150ee: 0c 5c                 mov $r12 0x5c
000150f0: 7e 1b 5a 01           lcall 0x15a1b
000150f4: f8 00                 ret
000150f6: f8 02               B exit
000150f8: 0a 01                 mov $r10 0x1
000150fa: f8 00                 ret
000150fc: 7e b9 51 01        C  lcall 0x151b9
00015100: f8 00                 ret
00015102: f9 32                 mpush $r3
00015104: b2 b2                 mov b32 $r2 $r11
00015106: 81 c4 23 00           mov $r1 0x23c4
0001510a: 98 13 29              ld b32 $r3 D[$r1+0xa4]
0001510d: 7e 00 e7 01           lcall 0x1e700
00015111: 32 a0                 mov b8 $r0 $r10
00015113: 33 a0 00 0a           bra b8 $r10 0x0 e 0x1511d
00015117: f8 02                 exit
00015119: 3e 41 51 01           lbra 0x15141
0001511d: 98 19 2a            B ld b32 $r9 D[$r1+0xa8]
00015120: b3 90 00 1d           bra b32 $r9 0x0 e 0x1513d
00015124: 18 29 0c              ld b8 $r9 D[$r2+0xc]
00015127: 30 96 2f              cmp b8 $r9 0x2f
0001512a: f4 0d 13              bra be 0x1513d
0001512d: b2 3b                 mov b32 $r11 $r3
0001512f: b2 2c                 mov b32 $r12 $r2
00015131: 8a 6c 24 00           mov $r10 0x246c
00015135: 7e c8 52 01           lcall 0x152c8
00015139: 3e 41 51 01           lbra 0x15141
0001513d: f8 02               B exit
0001513f: 00 35                 mov $r0 0x35
00015141: 32 0a               B mov b8 $r10 $r0
00015143: fb 31                 mpopret $r3
00015145: f9 02              C  mpush $r0
00015147: 18 c9 1a              ld b8 $r9 D[$r12+0x1a]
0001514a: b2 b0                 mov b32 $r0 $r11
0001514c: 32 da                 mov b8 $r10 $r13
0001514e: 33 90 01 16           bra b8 $r9 0x1 e 0x15164
00015152: 30 96 01              cmp b8 $r9 0x1
00015155: f4 08 45              bra b 0x1519a
00015158: 33 90 02 14           bra b8 $r9 0x2 e 0x1516c
0001515c: 33 94 03 55           bra b8 $r9 0x3 ne 0x151b1
00015160: 3e a0 51 01           lbra 0x151a0
00015164: 20 b9               B st b8 D[$r11] $r9
00015166: 3d 94                 clear b8 $r9
00015168: 3e 73 51 01           lbra 0x15173
0001516c: 20 b9               B st b8 D[$r11] $r9
0001516e: 3d 94                 clear b8 $r9
00015170: 35 b9 03              st b8 D[$r11+0x3] $r9
00015173: 35 09 01            B st b8 D[$r0+0x1] $r9
00015176: 18 cb 1b              ld b8 $r11 D[$r12+0x1b]
00015179: 35 0b 02              st b8 D[$r0+0x2] $r11
0001517c: 33 b0 00 1e           bra b8 $r11 0x0 e 0x1519a
00015180: 98 09 01              ld b32 $r9 D[$r0+0x4]
00015183: b3 94 00 17           bra b32 $r9 0x0 ne 0x1519a
00015187: f0 b4 ff              and $r11 0xff
0001518a: b6 b4 02              shl b32 $r11 0x2
0001518d: 7e f8 34 00           lcall 0x34f8
00015191: b5 0a 01              st b32 D[$r0+0x4] $r10
00015194: 09 05                 mov $r9 0x5
00015196: b3 a0 00 1f           bra b32 $r10 0x0 e 0x151b5
0001519a: 3d 94               B clear b8 $r9
0001519c: 3e b5 51 01           lbra 0x151b5
000151a0: 20 b9               B st b8 D[$r11] $r9
000151a2: bd 94                 clear b32 $r9
000151a4: b5 b9 01              st b32 D[$r11+0x4] $r9
000151a7: 18 cc 1b              ld b8 $r12 D[$r12+0x1b]
000151aa: 35 bc 08              st b8 D[$r11+0x8] $r12
000151ad: 3e b5 51 01           lbra 0x151b5
000151b1: f8 02               B exit
000151b3: 09 01                 mov $r9 0x1
000151b5: 32 9a               B mov b8 $r10 $r9
000151b7: fb 01                 mpopret $r0
000151b9: f9 22              C  mpush $r2
000151bb: b2 b0                 mov b32 $r0 $r11
000151bd: b2 d1                 mov b32 $r1 $r13
000151bf: bf b2                 ld b32 $r2 D[$r11]
000151c1: 7e e3 4f 01           lcall 0x14fe3
000151c5: 33 a4 00 47           bra b8 $r10 0x0 ne 0x1520c
000151c9: 89 c4 23 00           mov $r9 0x23c4
000151cd: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
000151d0: 3f 99                 ld b8 $r9 D[$r9]
000151d2: 33 94 30 3a           bra b8 $r9 0x30 ne 0x1520c
000151d6: bf 00                 ld b32 $r0 D[$r0]
000151d8: b2 1c                 mov b32 $r12 $r1
000151da: 3d d4                 clear b8 $r13
000151dc: b2 0a                 mov b32 $r10 $r0
000151de: 90 0b 40              add b32 $r11 $r0 0x40
000151e1: 7e 45 51 01           lcall 0x15145
000151e5: 33 a0 00 0a           bra b8 $r10 0x0 e 0x151ef
000151e9: f8 02                 exit
000151eb: 3e 0c 52 01           lbra 0x1520c
000151ef: b3 20 00 0f         B bra b32 $r2 0x0 e 0x151fe
000151f3: 18 0f 4c              ld b8 $r15 D[$r0+0x4c]
000151f6: 18 19 07              ld b8 $r9 D[$r1+0x7]
000151f9: 26 f9                 cmp b8 $r15 $r9
000151fb: f4 1b 0d              bra ne 0x15208
000151fe: 18 19 07            B ld b8 $r9 D[$r1+0x7]
00015201: 35 09 4c              st b8 D[$r0+0x4c] $r9
00015204: 33 94 00 08           bra b8 $r9 0x0 ne 0x1520c
00015208: f8 02               B exit
0001520a: 0a 02                 mov $r10 0x2
0001520c: fb 21               B mpopret $r2
0001520e: f9 12              C  mpush $r1
00015210: b2 c0                 mov b32 $r0 $r12
00015212: bf a1                 ld b32 $r1 D[$r10]
00015214: 7e 7c 4f 01           lcall 0x14f7c
00015218: 58 09 11              ld b16 $r9 D[$r0+0x22]
0001521b: 75 19 2c              st b16 D[$r1+0x58] $r9
0001521e: 58 09 12              ld b16 $r9 D[$r0+0x24]
00015221: 75 19 2d              st b16 D[$r1+0x5a] $r9
00015224: 18 09 10              ld b8 $r9 D[$r0+0x10]
00015227: 35 19 5d              st b8 D[$r1+0x5d] $r9
0001522a: 18 09 0f              ld b8 $r9 D[$r0+0xf]
0001522d: 35 19 5c              st b8 D[$r1+0x5c] $r9
00015230: 98 00 15              ld b32 $r0 D[$r0+0x54]
00015233: 18 19 5d              ld b8 $r9 D[$r1+0x5d]
00015236: b5 10 19              st b32 D[$r1+0x64] $r0
00015239: 33 94 00 09           bra b8 $r9 0x0 ne 0x15242
0001523d: 09 01                 mov $r9 0x1
0001523f: 35 19 5d              st b8 D[$r1+0x5d] $r9
00015242: 3d a4               B clear b8 $r10
00015244: fb 11                 mpopret $r1
00015246: f9 12              C  mpush $r1
00015248: b8 b9 8c 0b 00        add b32 $r9 $r11 0xb8c
0001524d: b2 a1                 mov b32 $r1 $r10
0001524f: b5 1b 14              st b32 D[$r1+0x50] $r11
00015252: 7f 99                 ld b16 $r9 D[$r9]
00015254: 7f ae                 ld b16 $r14 D[$r10]
00015256: b2 b0                 mov b32 $r0 $r11
00015258: 66 e9                 cmp b16 $r14 $r9
0001525a: f4 08 09              bra b 0x15263
0001525d: f8 02                 exit
0001525f: 3e 7d 52 01           lbra 0x1527d
00015263: e7 ef 45 01         B extr $r15 $r14 0x5:0xf
00015267: b8 ff e4 02 00        add b32 $r15 $r15 0x2e4
0001526c: bc bf d8              ld b32 $r13 D[$r11+$r15*0x4]
0001526f: f0 e4 1f              and $r14 0x1f
00015272: 09 01                 mov $r9 0x1
00015274: bb 9e 04              shl b32 $r9 $r14
00015277: fd 9d 05              or $r9 $r13
0001527a: bc b9 f9              st b32 D[$r11+$r15*0x4] $r9
0001527d: b2 1a               B mov b32 $r10 $r1
0001527f: 7e e8 77 01           lcall 0x177e8
00015283: bd c4                 clear b32 $r12
00015285: 0b 01                 mov $r11 0x1
00015287: 3e bd 52 01           lbra 0x152bd
0001528b: c4 a9 01            B and $r9 $r10 0x1
0001528e: f4 0b 29              bra e 0x152b7
00015291: 58 0f 02              ld b16 $r15 D[$r0+0x4]
00015294: 72 ce                 mov b16 $r14 $r12
00015296: e7 e9 45 01           extr $r9 $r14 0x5:0xf
0001529a: 90 9d 02              add b32 $r13 $r9 0x2
0001529d: 66 cf                 cmp b16 $r12 $r15
0001529f: f4 08 09              bra b 0x152a8
000152a2: f8 02                 exit
000152a4: 3e b7 52 01           lbra 0x152b7
000152a8: bc 0d f8            B ld b32 $r15 D[$r0+$r13*0x4]
000152ab: c4 e9 1f              and $r9 $r14 0x1f
000152ae: bc b9 94              shl b32 $r9 $r11 $r9
000152b1: fd 9f 05              or $r9 $r15
000152b4: bc 09 d9              st b32 D[$r0+$r13*0x4] $r9
000152b7: 90 cc 01            B add b32 $r12 $r12 0x1
000152ba: b6 a5 01              shr b32 $r10 0x1
000152bd: b3 a4 00 ce         B bra b32 $r10 0x0 ne 0x1528b
000152c1: 09 01                 mov $r9 0x1
000152c3: 35 19 4d              st b8 D[$r1+0x4d] $r9
000152c6: fb 11                 mpopret $r1
000152c8: f9 12              C  mpush $r1
000152ca: b2 c1                 mov b32 $r1 $r12
000152cc: bf a0                 ld b32 $r0 D[$r10]
000152ce: 7e 0e 52 01           lcall 0x1520e
000152d2: 32 a9                 mov b8 $r9 $r10
000152d4: 33 a4 00 27           bra b8 $r10 0x0 ne 0x152fb
000152d8: 90 0a 6c              add b32 $r10 $r0 0x6c
000152db: b3 a0 00 20           bra b32 $r10 0x0 e 0x152fb
000152df: 09 01                 mov $r9 0x1
000152e1: 75 09 37              st b16 D[$r0+0x6e] $r9
000152e4: bd 94                 clear b32 $r9
000152e6: 0b 20                 mov $r11 0x20
000152e8: b5 09 1c              st b32 D[$r0+0x70] $r9
000152eb: 75 0b 36              st b16 D[$r0+0x6c] $r11
000152ee: 90 1c 3c              add b32 $r12 $r1 0x3c
000152f1: 7e 90 e1 01           lcall 0x1e190
000152f5: 32 a9                 mov b8 $r9 $r10
000152f7: 33 a0 00 0a           bra b8 $r10 0x0 e 0x15301
000152fb: f8 02               B exit
000152fd: 3e 0d 53 01           lbra 0x1530d
00015301: 98 1f 18            B ld b32 $r15 D[$r1+0x60]
00015304: b5 0f 1d              st b32 D[$r0+0x74] $r15
00015307: 98 11 19              ld b32 $r1 D[$r1+0x64]
0001530a: b5 01 1e              st b32 D[$r0+0x78] $r1
0001530d: 32 9a               B mov b8 $r10 $r9
0001530f: fb 11                 mpopret $r1
00015311: f9 82              C  mpush $r8
00015313: 89 c4 23 00           mov $r9 0x23c4
00015317: b2 a3                 mov b32 $r3 $r10
00015319: 58 96 36              ld b16 $r6 D[$r9+0x6c]
0001531c: 7d 54                 clear b16 $r5
0001531e: 3d a4                 clear b8 $r10
00015320: bd 44                 clear b32 $r4
00015322: 08 01                 mov $r8 0x1
00015324: bd 74                 clear b32 $r7
00015326: 3e c6 53 01           lbra 0x153c6
0001532a: 8f c4 23 00         B mov $r15 0x23c4
0001532e: 98 f9 1c              ld b32 $r9 D[$r15+0x70]
00015331: bc 94 90              add b32 $r9 $r9 $r4
00015334: bf 92                 ld b32 $r2 D[$r9]
00015336: b3 29 00 8a 00        bra b32 $r2 0x0 e 0x153c0
0001533b: 98 31 1a              ld b32 $r1 D[$r3+0x68]
0001533e: 3e 4e 53 01           lbra 0x1534e
00015342: 3f ff               B ld b8 $r15 D[$r15]
00015344: 18 29 4c              ld b8 $r9 D[$r2+0x4c]
00015347: 26 f9                 cmp b8 $r15 $r9
00015349: f4 0b 6b              bra e 0x153b4
0001534c: bf 11                 ld b32 $r1 D[$r1]
0001534e: b8 1f 9c 0b 00      B add b32 $r15 $r1 0xb9c
00015353: b3 14 00 ef           bra b32 $r1 0x0 ne 0x15342
00015357: 3e ce 53 01           lbra 0x153ce
0001535b: f8 02               B exit
0001535d: 0a 05                 mov $r10 0x5
0001535f: 3e cc 53 01           lbra 0x153cc
00015363: 0f 20               B mov $r15 0x20
00015365: b8 19 8c 0b 00        add b32 $r9 $r1 0xb8c
0001536a: 60 9f                 st b16 D[$r9] $r15
0001536c: b8 19 8e 0b 00        add b32 $r9 $r1 0xb8e
00015371: 60 98                 st b16 D[$r9] $r8
00015373: b8 19 90 0b 00        add b32 $r9 $r1 0xb90
00015378: a0 97                 st b32 D[$r9] $r7
0001537a: 75 1f 02              st b16 D[$r1+0x4] $r15
0001537d: 75 18 03              st b16 D[$r1+0x6] $r8
00015380: b5 17 02              st b32 D[$r1+0x8] $r7
00015383: 18 2f 4c              ld b8 $r15 D[$r2+0x4c]
00015386: b8 19 9c 0b 00        add b32 $r9 $r1 0xb9c
0001538b: b8 10 98 0b 00        add b32 $r0 $r1 0xb98
00015390: 20 9f                 st b8 D[$r9] $r15
00015392: 58 3a 2c              ld b16 $r10 D[$r3+0x58]
00015395: f1 a0 e8 03           mulu $r10 0x3e8
00015399: 90 aa 1d              add b32 $r10 $r10 0x1d
0001539c: cc aa 1e              div $r10 $r10 0x1e
0001539f: a0 0a                 st b32 D[$r0] $r10
000153a1: 3f 9b                 ld b8 $r11 D[$r9]
000153a3: f0 b4 ff              and $r11 0xff
000153a6: 7e da 1f 00           lcall 0x1fda
000153aa: a0 0a                 st b32 D[$r0] $r10
000153ac: 98 39 1a              ld b32 $r9 D[$r3+0x68]
000153af: a0 19                 st b32 D[$r1] $r9
000153b1: b5 31 1a              st b32 D[$r3+0x68] $r1
000153b4: b2 2a               B mov b32 $r10 $r2
000153b6: b2 1b                 mov b32 $r11 $r1
000153b8: 7e 46 52 01           lcall 0x15246
000153bc: 33 a4 00 10           bra b8 $r10 0x0 ne 0x153cc
000153c0: 50 55 01            B add b16 $r5 $r5 0x1
000153c3: 90 44 04              add b32 $r4 $r4 0x4
000153c6: 66 56               B cmp b16 $r5 $r6
000153c8: f5 08 62 ff           bra b 0x1532a
000153cc: fb 81               B mpopret $r8
000153ce: 4a 11 00            B mov $r10 0x11
000153d1: f1 a3 00 00           sethi $r10 0x0
000153d5: 4b a0 0b              mov $r11 0xba0
000153d8: 7e f8 34 00           lcall 0x34f8
000153dc: b2 a1                 mov b32 $r1 $r10
000153de: b3 a4 00 85           bra b32 $r10 0x0 ne 0x15363
000153e2: 3e 5b 53 01           lbra 0x1535b
000153e6: f9 32              C  mpush $r3
000153e8: 89 c4 23 00           mov $r9 0x23c4
000153ec: 01 01                 mov $r1 0x1
000153ee: b2 93                 mov b32 $r3 $r9
000153f0: 98 92 2a              ld b32 $r2 D[$r9+0xa8]
000153f3: 7d 04                 clear b16 $r0
000153f5: 3e 29 54 01           lbra 0x15429
000153f9: bc 39 98            B ld b32 $r9 D[$r3+$r9*0x4]
000153fc: 72 0b                 mov b16 $r11 $r0
000153fe: 8a 2c 24 00           mov $r10 0x242c
00015402: 50 00 01              add b16 $r0 $r0 0x1
00015405: bb 9e 05              shr b32 $r9 $r14
00015408: f0 94 01              and $r9 0x1
0001540b: 33 90 00 1e           bra b8 $r9 0x0 e 0x15429
0001540f: 7e da 25 00           lcall 0x25da
00015413: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x1541f
00015417: f8 02                 exit
00015419: 0a 14                 mov $r10 0x14
0001541b: 3e 8c 54 01           lbra 0x1548c
0001541f: 18 a9 02            B ld b8 $r9 D[$r10+0x2]
00015422: 33 94 00 07           bra b8 $r9 0x0 ne 0x15429
00015426: 10 11 01              add b8 $r1 $r1 0x1
00015429: 58 3f 3a            B ld b16 $r15 D[$r3+0x74]
0001542c: e7 09 45 01           extr $r9 $r0 0x5:0xf
00015430: c4 0e 1f              and $r14 $r0 0x1f
00015433: 90 99 1e              add b32 $r9 $r9 0x1e
00015436: 66 0f                 cmp b16 $r0 $r15
00015438: f4 08 c1              bra b 0x153f9
0001543b: 33 10 00 4f           bra b8 $r1 0x0 e 0x1548a
0001543f: 98 29 07              ld b32 $r9 D[$r2+0x1c]
00015442: b3 94 00 25           bra b32 $r9 0x0 ne 0x15467
00015446: c4 19 ff              and $r9 $r1 0xff
00015449: 3d a4                 clear b8 $r10
0001544b: bc 99 b0              add b32 $r11 $r9 $r9
0001544e: bc b9 b0              add b32 $r11 $r11 $r9
00015451: b6 b4 02              shl b32 $r11 0x2
00015454: 7e f8 34 00           lcall 0x34f8
00015458: b5 2a 07              st b32 D[$r2+0x1c] $r10
0001545b: b3 a4 00 16           bra b32 $r10 0x0 ne 0x15471
0001545f: f8 02                 exit
00015461: 0a 05                 mov $r10 0x5
00015463: 3e 8c 54 01           lbra 0x1548c
00015467: 18 29 18            B ld b8 $r9 D[$r2+0x18]
0001546a: 26 19                 cmp b8 $r1 $r9
0001546c: f4 0b 05              bra e 0x15471
0001546f: f8 02                 exit
00015471: 98 2a 07            B ld b32 $r10 D[$r2+0x1c]
00015474: c4 19 ff              and $r9 $r1 0xff
00015477: 35 21 18              st b8 D[$r2+0x18] $r1
0001547a: bc 99 c0              add b32 $r12 $r9 $r9
0001547d: 4b ff 00              mov $r11 0xff
00015480: bc c9 c0              add b32 $r12 $r12 $r9
00015483: b6 c4 02              shl b32 $r12 0x2
00015486: 7e 55 0d 00           lcall 0xd55
0001548a: 3d a4               B clear b8 $r10
0001548c: fb 31               B mpopret $r3
0001548e: f9 22              C  mpush $r2
00015490: b2 b0                 mov b32 $r0 $r11
00015492: b2 d1                 mov b32 $r1 $r13
00015494: 7e fc 50 01           lcall 0x150fc
00015498: 32 a2                 mov b8 $r2 $r10
0001549a: 33 a4 00 47           bra b8 $r10 0x0 ne 0x154e1
0001549e: 18 1f 20              ld b8 $r15 D[$r1+0x20]
000154a1: bf 00                 ld b32 $r0 D[$r0]
000154a3: 09 ff                 mov $r9 -0x1
000154a5: 35 0f 68              st b8 D[$r0+0x68] $r15
000154a8: 98 1f 09              ld b32 $r15 D[$r1+0x24]
000154ab: b5 09 16              st b32 D[$r0+0x58] $r9
000154ae: b5 09 15              st b32 D[$r0+0x54] $r9
000154b1: b5 0f 19              st b32 D[$r0+0x64] $r15
000154b4: 18 19 28              ld b8 $r9 D[$r1+0x28]
000154b7: 33 90 00 1e           bra b8 $r9 0x0 e 0x154d5
000154bb: 0a 05                 mov $r10 0x5
000154bd: 90 0b 54              add b32 $r11 $r0 0x54
000154c0: 7e bf d2 01           lcall 0x1d2bf
000154c4: 33 a0 00 0c           bra b8 $r10 0x0 e 0x154d0
000154c8: f8 02                 exit
000154ca: 32 a2                 mov b8 $r2 $r10
000154cc: 3e e1 54 01           lbra 0x154e1
000154d0: 09 01               B mov $r9 0x1
000154d2: 35 09 69              st b8 D[$r0+0x69] $r9
000154d5: 18 19 29            B ld b8 $r9 D[$r1+0x29]
000154d8: 35 09 6b              st b8 D[$r0+0x6b] $r9
000154db: 18 11 2a              ld b8 $r1 D[$r1+0x2a]
000154de: 35 01 6c              st b8 D[$r0+0x6c] $r1
000154e1: 32 2a               B mov b8 $r10 $r2
000154e3: fb 21                 mpopret $r2
000154e5: 7e fc 50 01        C  lcall 0x150fc
000154e9: f8 00                 ret
000154eb: f9 42              C  mpush $r4
000154ed: b2 b0                 mov b32 $r0 $r11
000154ef: b2 a4                 mov b32 $r4 $r10
000154f1: b2 d1                 mov b32 $r1 $r13
000154f3: bf b3                 ld b32 $r3 D[$r11]
000154f5: 7e e5 54 01           lcall 0x154e5
000154f9: 32 a2                 mov b8 $r2 $r10
000154fb: 33 a0 00 0a           bra b8 $r10 0x0 e 0x15505
000154ff: f8 02                 exit
00015501: 3e 35 55 01           lbra 0x15535
00015505: 18 19 20            B ld b8 $r9 D[$r1+0x20]
00015508: bf 00                 ld b32 $r0 D[$r0]
0001550a: 35 09 54              st b8 D[$r0+0x54] $r9
0001550d: 18 19 21              ld b8 $r9 D[$r1+0x21]
00015510: 35 09 55              st b8 D[$r0+0x55] $r9
00015513: 18 11 22              ld b8 $r1 D[$r1+0x22]
00015516: 35 01 57              st b8 D[$r0+0x57] $r1
00015519: b3 34 00 1c           bra b32 $r3 0x0 ne 0x15535
0001551d: 18 4a 02              ld b8 $r10 D[$r4+0x2]
00015520: 32 9b                 mov b8 $r11 $r9
00015522: f0 b4 ff              and $r11 0xff
00015525: b6 b4 02              shl b32 $r11 0x2
00015528: 7e f8 34 00           lcall 0x34f8
0001552c: b5 0a 16              st b32 D[$r0+0x58] $r10
0001552f: b3 a4 00 06           bra b32 $r10 0x0 ne 0x15535
00015533: 02 05                 mov $r2 0x5
00015535: 32 2a               B mov b8 $r10 $r2
00015537: fb 41                 mpopret $r4
00015539: f9 12              C  mpush $r1
0001553b: b2 a1                 mov b32 $r1 $r10
0001553d: b2 b0                 mov b32 $r0 $r11
0001553f: 7e 05 e3 01           lcall 0x1e305
00015543: 33 a0 00 0a           bra b8 $r10 0x0 e 0x1554d
00015547: f8 02                 exit
00015549: 3e 77 55 01           lbra 0x15577
0001554d: 18 09 01            B ld b8 $r9 D[$r0+0x1]
00015550: 35 19 04              st b8 D[$r1+0x4] $r9
00015553: 18 09 02              ld b8 $r9 D[$r0+0x2]
00015556: 35 19 05              st b8 D[$r1+0x5] $r9
00015559: 18 09 03              ld b8 $r9 D[$r0+0x3]
0001555c: 35 19 06              st b8 D[$r1+0x6] $r9
0001555f: 98 09 01              ld b32 $r9 D[$r0+0x4]
00015562: b5 19 02              st b32 D[$r1+0x8] $r9
00015565: 98 09 02              ld b32 $r9 D[$r0+0x8]
00015568: b5 19 03              st b32 D[$r1+0xc] $r9
0001556b: 98 09 03              ld b32 $r9 D[$r0+0xc]
0001556e: b5 19 04              st b32 D[$r1+0x10] $r9
00015571: 98 00 04              ld b32 $r0 D[$r0+0x10]
00015574: b5 10 05              st b32 D[$r1+0x14] $r0
00015577: fb 11               B mpopret $r1
00015579: f9 22              C  mpush $r2
0001557b: b2 b0                 mov b32 $r0 $r11
0001557d: b2 d1                 mov b32 $r1 $r13
0001557f: bf b2                 ld b32 $r2 D[$r11]
00015581: 7e e5 54 01           lcall 0x154e5
00015585: 33 a4 00 24           bra b8 $r10 0x0 ne 0x155a9
00015589: bf 00                 ld b32 $r0 D[$r0]
0001558b: 90 1b 20              add b32 $r11 $r1 0x20
0001558e: 0c 28                 mov $r12 0x28
00015590: 90 0a 54              add b32 $r10 $r0 0x54
00015593: 7e 3f 0d 00           lcall 0xd3f
00015597: 90 1b 48              add b32 $r11 $r1 0x48
0001559a: 90 0a a4              add b32 $r10 $r0 0xa4
0001559d: 8c 84 0e 00           mov $r12 0xe84
000155a1: 7e 39 55 01           lcall 0x15539
000155a5: 33 a0 00 0a           bra b8 $r10 0x0 e 0x155af
000155a9: f8 02               B exit
000155ab: 3e ba 55 01           lbra 0x155ba
000155af: b3 24 00 0b         B bra b32 $r2 0x0 ne 0x155ba
000155b3: 89 80 0e 00           mov $r9 0xe80
000155b7: b5 09 01              st b32 D[$r0+0x4] $r9
000155ba: fb 21               B mpopret $r2
000155bc: f9 52              C  mpush $r5
000155be: 32 d5                 mov b8 $r5 $r13
000155c0: b2 a0                 mov b32 $r0 $r10
000155c2: b2 b1                 mov b32 $r1 $r11
000155c4: 7e 05 e3 01           lcall 0x1e305
000155c8: 32 a2                 mov b8 $r2 $r10
000155ca: 33 ad 00 0f 01        bra b8 $r10 0x0 ne 0x156d9
000155cf: 18 19 01              ld b8 $r9 D[$r1+0x1]
000155d2: 35 09 04              st b8 D[$r0+0x4] $r9
000155d5: 18 1f 02              ld b8 $r15 D[$r1+0x2]
000155d8: 35 0f 05              st b8 D[$r0+0x5] $r15
000155db: 18 19 10              ld b8 $r9 D[$r1+0x10]
000155de: 35 09 06              st b8 D[$r0+0x6] $r9
000155e1: 32 f9                 mov b8 $r9 $r15
000155e3: 98 1f 02              ld b32 $r15 D[$r1+0x8]
000155e6: 35 0a 0c              st b8 D[$r0+0xc] $r10
000155e9: 35 0a 0d              st b8 D[$r0+0xd] $r10
000155ec: b5 0f 02              st b32 D[$r0+0x8] $r15
000155ef: 33 90 00 62           bra b8 $r9 0x0 e 0x15651
000155f3: 18 1f 03              ld b8 $r15 D[$r1+0x3]
000155f6: 33 f0 00 53           bra b8 $r15 0x0 e 0x15649
000155fa: 98 09 04              ld b32 $r9 D[$r0+0x10]
000155fd: b3 94 00 44           bra b32 $r9 0x0 ne 0x15641
00015601: c4 fa ff              and $r10 $r15 0xff
00015604: 35 0f 0e              st b8 D[$r0+0xe] $r15
00015607: b6 a4 02              shl b32 $r10 0x2
0001560a: 7e 00 35 00           lcall 0x3500
0001560e: b5 0a 04              st b32 D[$r0+0x10] $r10
00015611: b3 a0 00 28           bra b32 $r10 0x0 e 0x15639
00015615: 18 0f 6d            B ld b8 $r15 D[$r0+0x6d]
00015618: 09 ff                 mov $r9 -0x1
0001561a: 26 f9                 cmp b8 $r15 $r9
0001561c: f4 0b 0f              bra e 0x1562b
0001561f: 18 19 0c              ld b8 $r9 D[$r1+0xc]
00015622: 35 09 6c              st b8 D[$r0+0x6c] $r9
00015625: 18 1f 0d              ld b8 $r15 D[$r1+0xd]
00015628: 35 0f 6d              st b8 D[$r0+0x6d] $r15
0001562b: 18 0f 85            B ld b8 $r15 D[$r0+0x85]
0001562e: 09 ff                 mov $r9 -0x1
00015630: 26 f9                 cmp b8 $r15 $r9
00015632: f4 1b 2e              bra ne 0x15660
00015635: 3e 6c 56 01           lbra 0x1566c
00015639: f8 02               B exit
0001563b: 02 05                 mov $r2 0x5
0001563d: 3e e6 56 01           lbra 0x156e6
00015641: 18 09 0e            B ld b8 $r9 D[$r0+0xe]
00015644: 26 f9                 cmp b8 $r15 $r9
00015646: f4 0b cf              bra e 0x15615
00015649: f8 02               B exit
0001564b: 02 02                 mov $r2 0x2
0001564d: 3e e6 56 01           lbra 0x156e6
00015651: 18 09 0e            B ld b8 $r9 D[$r0+0xe]
00015654: 33 90 00 c1           bra b8 $r9 0x0 e 0x15615
00015658: f8 02                 exit
0001565a: 02 35                 mov $r2 0x35
0001565c: 3e e6 56 01           lbra 0x156e6
00015660: 18 19 0e            B ld b8 $r9 D[$r1+0xe]
00015663: 35 09 84              st b8 D[$r0+0x84] $r9
00015666: 18 1f 0f              ld b8 $r15 D[$r1+0xf]
00015669: 35 0f 85              st b8 D[$r0+0x85] $r15
0001566c: 18 09 06            B ld b8 $r9 D[$r0+0x6]
0001566f: 33 90 00 77           bra b8 $r9 0x0 e 0x156e6
00015673: 3d 34                 clear b8 $r3
00015675: 04 ff                 mov $r4 -0x1
00015677: 18 0b 6d            B ld b8 $r11 D[$r0+0x6d]
0001567a: 10 33 01              add b8 $r3 $r3 0x1
0001567d: 26 b4                 cmp b8 $r11 $r4
0001567f: f4 0b 60              bra e 0x156df
00015682: 98 09 1e              ld b32 $r9 D[$r0+0x78]
00015685: b3 94 00 5a           bra b32 $r9 0x0 ne 0x156df
00015689: f0 b4 ff              and $r11 0xff
0001568c: 8a 9c 22 00           mov $r10 0x229c
00015690: 7e da 25 00           lcall 0x25da
00015694: 18 1f 11              ld b8 $r15 D[$r1+0x11]
00015697: b2 a9                 mov b32 $r9 $r10
00015699: 90 aa 10              add b32 $r10 $r10 0x10
0001569c: b3 94 00 0c           bra b32 $r9 0x0 ne 0x156a8
000156a0: f8 02                 exit
000156a2: 02 02                 mov $r2 0x2
000156a4: 3e d9 56 01           lbra 0x156d9
000156a8: 35 0f 7d            B st b8 D[$r0+0x7d] $r15
000156ab: 7e f8 de 01           lcall 0x1def8
000156af: 98 09 1e              ld b32 $r9 D[$r0+0x78]
000156b2: 10 aa 01              add b8 $r10 $r10 0x1
000156b5: 35 0a 7c              st b8 D[$r0+0x7c] $r10
000156b8: b3 94 00 27           bra b32 $r9 0x0 ne 0x156df
000156bc: c4 ab ff              and $r11 $r10 0xff
000156bf: 94 b9 05              shl b32 $r9 $r11 0x5
000156c2: 32 5a                 mov b8 $r10 $r5
000156c4: b6 b4 02              shl b32 $r11 0x2
000156c7: bc 9b b2              sub b32 $r11 $r9 $r11
000156ca: 7e f8 34 00           lcall 0x34f8
000156ce: b5 0a 1e              st b32 D[$r0+0x78] $r10
000156d1: b3 a4 00 0e           bra b32 $r10 0x0 ne 0x156df
000156d5: f8 02                 exit
000156d7: 02 05                 mov $r2 0x5
000156d9: f8 02               B exit
000156db: 3e e6 56 01           lbra 0x156e6
000156df: 90 00 18            B add b32 $r0 $r0 0x18
000156e2: 33 34 02 95           bra b8 $r3 0x2 ne 0x15677
000156e6: 32 2a               B mov b8 $r10 $r2
000156e8: fb 51                 mpopret $r5
000156ea: f9 82              C  mpush $r8
000156ec: bf b8                 ld b32 $r8 D[$r11]
000156ee: b2 b0                 mov b32 $r0 $r11
000156f0: b2 a3                 mov b32 $r3 $r10
000156f2: b2 d2                 mov b32 $r2 $r13
000156f4: 7e 8e 54 01           lcall 0x1548e
000156f8: 32 a4                 mov b8 $r4 $r10
000156fa: 33 a4 00 1d           bra b8 $r10 0x0 ne 0x15717
000156fe: bf 01                 ld b32 $r1 D[$r0]
00015700: 18 3d 02              ld b8 $r13 D[$r3+0x2]
00015703: 90 2b 34              add b32 $r11 $r2 0x34
00015706: 8c 8c 0e 00           mov $r12 0xe8c
0001570a: 90 1a d8              add b32 $r10 $r1 0xd8
0001570d: 7e bc 55 01           lcall 0x155bc
00015711: 32 a4                 mov b8 $r4 $r10
00015713: 33 a0 00 0a           bra b8 $r10 0x0 e 0x1571d
00015717: f8 02               B exit
00015719: 3e d3 57 01           lbra 0x157d3
0001571d: 18 29 2c            B ld b8 $r9 D[$r2+0x2c]
00015720: b8 15 45 01 00        add b32 $r5 $r1 0x145
00015725: 90 10 b0              add b32 $r0 $r1 0xb0
00015728: bd 34                 clear b32 $r3
0001572a: 35 19 79              st b8 D[$r1+0x79] $r9
0001572d: 58 2f 17              ld b16 $r15 D[$r2+0x2e]
00015730: 3d 74                 clear b8 $r7
00015732: bd 64                 clear b32 $r6
00015734: 75 1f 4e              st b16 D[$r1+0x9c] $r15
00015737: 58 29 18              ld b16 $r9 D[$r2+0x30]
0001573a: 75 19 4f              st b16 D[$r1+0x9e] $r9
0001573d: 3f 59               B ld b8 $r9 D[$r5]
0001573f: 0f ff                 mov $r15 -0x1
00015741: 26 9f                 cmp b8 $r9 $r15
00015743: f4 0b 62              bra e 0x157a5
00015746: 98 09 03              ld b32 $r9 D[$r0+0xc]
00015749: 18 2b 2d              ld b8 $r11 D[$r2+0x2d]
0001574c: b3 94 00 30           bra b32 $r9 0x0 ne 0x1577c
00015750: f0 b4 ff              and $r11 0xff
00015753: 3d a4                 clear b8 $r10
00015755: b6 b4 04              shl b32 $r11 0x4
00015758: 7e f8 34 00           lcall 0x34f8
0001575c: b5 0a 03              st b32 D[$r0+0xc] $r10
0001575f: b3 a4 00 0a           bra b32 $r10 0x0 ne 0x15769
00015763: 04 05                 mov $r4 0x5
00015765: 3e d3 57 01           lbra 0x157d3
00015769: 18 29 2d            B ld b8 $r9 D[$r2+0x2d]
0001576c: f0 94 ff              and $r9 0xff
0001576f: b6 94 03              shl b32 $r9 0x3
00015772: bc a9 90              add b32 $r9 $r10 $r9
00015775: b5 09 04              st b32 D[$r0+0x10] $r9
00015778: 3e 86 57 01           lbra 0x15786
0001577c: 18 09 02            B ld b8 $r9 D[$r0+0x2]
0001577f: 26 9b                 cmp b8 $r9 $r11
00015781: f4 0b 05              bra e 0x15786
00015784: f8 02                 exit
00015786: 20 07               B st b8 D[$r0] $r7
00015788: 18 29 2d              ld b8 $r9 D[$r2+0x2d]
0001578b: 35 07 01              st b8 D[$r0+0x1] $r7
0001578e: 94 3f 04              shl b32 $r15 $r3 0x4
00015791: 35 09 02              st b8 D[$r0+0x2] $r9
00015794: 94 39 02              shl b32 $r9 $r3 0x2
00015797: bc 9f 90              add b32 $r9 $r9 $r15
0001579a: 90 99 b4              add b32 $r9 $r9 0xb4
0001579d: bc 19 90              add b32 $r9 $r1 $r9
000157a0: b5 96 01              st b32 D[$r9+0x4] $r6
000157a3: a0 96                 st b32 D[$r9] $r6
000157a5: 90 33 01            B add b32 $r3 $r3 0x1
000157a8: 90 55 18              add b32 $r5 $r5 0x18
000157ab: 90 00 14              add b32 $r0 $r0 0x14
000157ae: b3 34 02 8f           bra b32 $r3 0x2 ne 0x1573d
000157b2: b3 84 00 21           bra b32 $r8 0x0 ne 0x157d3
000157b6: 89 c4 23 00           mov $r9 0x23c4
000157ba: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
000157bd: 90 1b a0              add b32 $r11 $r1 0xa0
000157c0: 98 9a 19              ld b32 $r10 D[$r9+0x64]
000157c3: 7e c6 cd 01           lcall 0x1cdc6
000157c7: 8f 88 0e 00           mov $r15 0xe88
000157cb: 09 ff                 mov $r9 -0x1
000157cd: b5 1f 01              st b32 D[$r1+0x4] $r15
000157d0: b5 19 44              st b32 D[$r1+0x110] $r9
000157d3: 32 4a               B mov b8 $r10 $r4
000157d5: fb 81                 mpopret $r8
000157d7: 7e 05 e3 01        C  lcall 0x1e305
000157db: 33 a0 00 06           bra b8 $r10 0x0 e 0x157e1
000157df: f8 02                 exit
000157e1: f8 00               B ret
000157e3: f9 42              C  mpush $r4
000157e5: b2 b0                 mov b32 $r0 $r11
000157e7: b2 a4                 mov b32 $r4 $r10
000157e9: b2 d1                 mov b32 $r1 $r13
000157eb: bf b3                 ld b32 $r3 D[$r11]
000157ed: 7e fc 50 01           lcall 0x150fc
000157f1: 32 a2                 mov b8 $r2 $r10
000157f3: 33 a4 00 1a           bra b8 $r10 0x0 ne 0x1580d
000157f7: bf 00                 ld b32 $r0 D[$r0]
000157f9: 90 1b 20              add b32 $r11 $r1 0x20
000157fc: 8c 94 0e 00           mov $r12 0xe94
00015800: 90 0a 54              add b32 $r10 $r0 0x54
00015803: 7e d7 57 01           lcall 0x157d7
00015807: 32 a2                 mov b8 $r2 $r10
00015809: 33 a0 00 0a           bra b8 $r10 0x0 e 0x15813
0001580d: f8 02               B exit
0001580f: 3e e1 58 01           lbra 0x158e1
00015813: b3 34 00 0b         B bra b32 $r3 0x0 ne 0x1581e
00015817: 89 90 0e 00           mov $r9 0xe90
0001581b: b5 09 01              st b32 D[$r0+0x4] $r9
0001581e: 58 1e 11            B ld b16 $r14 D[$r1+0x22]
00015821: 09 ff                 mov $r9 -0x1
00015823: 90 0f 9c              add b32 $r15 $r0 0x9c
00015826: 75 0e 2c              st b16 D[$r0+0x58] $r14
00015829: 18 1e 28              ld b8 $r14 D[$r1+0x28]
0001582c: 35 0e 64              st b8 D[$r0+0x64] $r14
0001582f: 58 1e 12              ld b16 $r14 D[$r1+0x24]
00015832: 75 0e 2d              st b16 D[$r0+0x5a] $r14
00015835: 18 1e 26              ld b8 $r14 D[$r1+0x26]
00015838: 35 0e 65              st b8 D[$r0+0x65] $r14
0001583b: 18 1e 29              ld b8 $r14 D[$r1+0x29]
0001583e: 35 0e 84              st b8 D[$r0+0x84] $r14
00015841: 58 1e 15              ld b16 $r14 D[$r1+0x2a]
00015844: 75 0e 43              st b16 D[$r0+0x86] $r14
00015847: 18 1e 2c              ld b8 $r14 D[$r1+0x2c]
0001584a: 35 0e 88              st b8 D[$r0+0x88] $r14
0001584d: 58 1e 17              ld b16 $r14 D[$r1+0x2e]
00015850: 75 0e 45              st b16 D[$r0+0x8a] $r14
00015853: 58 1e 18              ld b16 $r14 D[$r1+0x30]
00015856: 75 0e 46              st b16 D[$r0+0x8c] $r14
00015859: 58 1e 19              ld b16 $r14 D[$r1+0x32]
0001585c: 75 0e 47              st b16 D[$r0+0x8e] $r14
0001585f: 18 1e 34              ld b8 $r14 D[$r1+0x34]
00015862: b5 09 27              st b32 D[$r0+0x9c] $r9
00015865: 35 0e 90              st b8 D[$r0+0x90] $r14
00015868: b5 f9 07              st b32 D[$r15+0x1c] $r9
0001586b: b5 f9 01              st b32 D[$r15+0x4] $r9
0001586e: b5 f9 02              st b32 D[$r15+0x8] $r9
00015871: b5 f9 03              st b32 D[$r15+0xc] $r9
00015874: b5 f9 04              st b32 D[$r15+0x10] $r9
00015877: b5 f9 05              st b32 D[$r15+0x14] $r9
0001587a: b5 f9 06              st b32 D[$r15+0x18] $r9
0001587d: 98 0f 1a              ld b32 $r15 D[$r0+0x68]
00015880: 09 20                 mov $r9 0x20
00015882: 75 09 4a              st b16 D[$r0+0x94] $r9
00015885: 09 01                 mov $r9 0x1
00015887: 75 09 4b              st b16 D[$r0+0x96] $r9
0001588a: bd 94                 clear b32 $r9
0001588c: b5 09 26              st b32 D[$r0+0x98] $r9
0001588f: b3 f4 00 52           bra b32 $r15 0x0 ne 0x158e1
00015893: 58 0b 2c              ld b16 $r11 D[$r0+0x58]
00015896: 8a 9c 22 00           mov $r10 0x229c
0001589a: 7e da 25 00           lcall 0x25da
0001589e: 18 1b 28              ld b8 $r11 D[$r1+0x28]
000158a1: 18 41 02              ld b8 $r1 D[$r4+0x2]
000158a4: b3 a0 00 34           bra b32 $r10 0x0 e 0x158d8
000158a8: 35 0b 6d              st b8 D[$r0+0x6d] $r11
000158ab: 90 aa 10              add b32 $r10 $r10 0x10
000158ae: 7e f8 de 01           lcall 0x1def8
000158b2: 98 09 1a              ld b32 $r9 D[$r0+0x68]
000158b5: 10 aa 01              add b8 $r10 $r10 0x1
000158b8: 35 0a 6c              st b8 D[$r0+0x6c] $r10
000158bb: b3 94 00 1f           bra b32 $r9 0x0 ne 0x158da
000158bf: c4 ab ff              and $r11 $r10 0xff
000158c2: 94 b9 05              shl b32 $r9 $r11 0x5
000158c5: 32 1a                 mov b8 $r10 $r1
000158c7: b6 b4 02              shl b32 $r11 0x2
000158ca: bc 9b b2              sub b32 $r11 $r9 $r11
000158cd: 7e f8 34 00           lcall 0x34f8
000158d1: b5 0a 1a              st b32 D[$r0+0x68] $r10
000158d4: b3 a4 00 06           bra b32 $r10 0x0 ne 0x158da
000158d8: f8 02               B exit
000158da: 98 09 1a            B ld b32 $r9 D[$r0+0x68]
000158dd: b3 90 00 08           bra b32 $r9 0x0 e 0x158e5
000158e1: 32 2a               B mov b8 $r10 $r2
000158e3: fb 41                 mpopret $r4
000158e5: f8 02               B exit
000158e7: 02 05                 mov $r2 0x5
000158e9: 3e e1 58 01           lbra 0x158e1
000158ed: f9 52              C  mpush $r5
000158ef: b2 b0                 mov b32 $r0 $r11
000158f1: b2 a4                 mov b32 $r4 $r10
000158f3: b2 d3                 mov b32 $r3 $r13
000158f5: bf b5                 ld b32 $r5 D[$r11]
000158f7: 7e 8e 54 01           lcall 0x1548e
000158fb: 32 a2                 mov b8 $r2 $r10
000158fd: 33 a4 00 1a           bra b8 $r10 0x0 ne 0x15917
00015901: bf 00                 ld b32 $r0 D[$r0]
00015903: 90 3b 2c              add b32 $r11 $r3 0x2c
00015906: 8c 9c 0e 00           mov $r12 0xe9c
0001590a: 90 0a 78              add b32 $r10 $r0 0x78
0001590d: 7e d7 57 01           lcall 0x157d7
00015911: 32 a2                 mov b8 $r2 $r10
00015913: 33 a0 00 0a           bra b8 $r10 0x0 e 0x1591d
00015917: f8 02               B exit
00015919: 3e d7 59 01           lbra 0x159d7
0001591d: 18 09 40            B ld b8 $r9 D[$r0+0x40]
00015920: 33 9d 00 c3 00        bra b8 $r9 0x0 ne 0x159e3
00015925: 58 39 1a              ld b16 $r9 D[$r3+0x34]
00015928: 58 3f 19              ld b16 $r15 D[$r3+0x32]
0001592b: 10 99 01              add b8 $r9 $r9 0x1
0001592e: 3c 9f 12              sub b8 $r1 $r9 $r15
00015931: 30 16 02              cmp b8 $r1 0x2
00015934: f5 0c af 00           bra a 0x159e3
00015938: 98 09 56              ld b32 $r9 D[$r0+0x158]
0001593b: b3 94 00 1d           bra b32 $r9 0x0 ne 0x15958
0001593f: 18 4a 02              ld b8 $r10 D[$r4+0x2]
00015942: c4 1b ff              and $r11 $r1 0xff
00015945: f1 b0 60 02           mulu $r11 0x260
00015949: 7e f8 34 00           lcall 0x34f8
0001594d: b5 0a 56              st b32 D[$r0+0x158] $r10
00015950: b3 a4 00 22           bra b32 $r10 0x0 ne 0x15972
00015954: 3e db 59 01           lbra 0x159db
00015958: 58 09 41            B ld b16 $r9 D[$r0+0x82]
0001595b: 58 0f 40              ld b16 $r15 D[$r0+0x80]
0001595e: c4 1e ff              and $r14 $r1 0xff
00015961: f0 93 00              sethi $r9 0x0
00015964: f0 f3 00              sethi $r15 0x0
00015967: 90 99 01              add b32 $r9 $r9 0x1
0001596a: bb 9f 02              sub b32 $r9 $r15
0001596d: a6 e9                 cmp b32 $r14 $r9
0001596f: f4 1b 74              bra ne 0x159e3
00015972: 98 09 59            B ld b32 $r9 D[$r0+0x164]
00015975: c4 1e ff              and $r14 $r1 0xff
00015978: b3 94 00 1f           bra b32 $r9 0x0 ne 0x15997
0001597c: 18 4a 02              ld b8 $r10 D[$r4+0x2]
0001597f: 94 e9 05              shl b32 $r9 $r14 0x5
00015982: 94 eb 08              shl b32 $r11 $r14 0x8
00015985: bb b9 02              sub b32 $r11 $r9
00015988: 7e f8 34 00           lcall 0x34f8
0001598c: b5 0a 59              st b32 D[$r0+0x164] $r10
0001598f: b3 a4 00 1f           bra b32 $r10 0x0 ne 0x159ae
00015993: 3e db 59 01           lbra 0x159db
00015997: 58 09 41            B ld b16 $r9 D[$r0+0x82]
0001599a: 58 0f 40              ld b16 $r15 D[$r0+0x80]
0001599d: f0 93 00              sethi $r9 0x0
000159a0: f0 f3 00              sethi $r15 0x0
000159a3: 90 99 01              add b32 $r9 $r9 0x1
000159a6: bb 9f 02              sub b32 $r9 $r15
000159a9: a6 e9                 cmp b32 $r14 $r9
000159ab: f4 1b 38              bra ne 0x159e3
000159ae: 58 39 17            B ld b16 $r9 D[$r3+0x2e]
000159b1: 75 09 3e              st b16 D[$r0+0x7c] $r9
000159b4: 58 39 18              ld b16 $r9 D[$r3+0x30]
000159b7: 75 09 3f              st b16 D[$r0+0x7e] $r9
000159ba: 58 39 19              ld b16 $r9 D[$r3+0x32]
000159bd: 75 09 40              st b16 D[$r0+0x80] $r9
000159c0: 58 39 1a              ld b16 $r9 D[$r3+0x34]
000159c3: 75 09 41              st b16 D[$r0+0x82] $r9
000159c6: 58 33 1b              ld b16 $r3 D[$r3+0x36]
000159c9: 75 03 43              st b16 D[$r0+0x86] $r3
000159cc: b3 54 00 0b           bra b32 $r5 0x0 ne 0x159d7
000159d0: 89 98 0e 00           mov $r9 0xe98
000159d4: b5 09 01              st b32 D[$r0+0x4] $r9
000159d7: 32 2a               B mov b8 $r10 $r2
000159d9: fb 51                 mpopret $r5
000159db: f8 02               B exit
000159dd: 02 05                 mov $r2 0x5
000159df: 3e d7 59 01           lbra 0x159d7
000159e3: f8 02               B exit
000159e5: 02 35                 mov $r2 0x35
000159e7: 3e d7 59 01           lbra 0x159d7
000159eb: f9 12              C  mpush $r1
000159ed: b2 b1                 mov b32 $r1 $r11
000159ef: b2 d0                 mov b32 $r0 $r13
000159f1: 7e e5 54 01           lcall 0x154e5
000159f5: 33 a0 00 0a           bra b8 $r10 0x0 e 0x159ff
000159f9: f8 02                 exit
000159fb: 3e 19 5a 01           lbra 0x15a19
000159ff: 18 0f 20            B ld b8 $r15 D[$r0+0x20]
00015a02: bf 19                 ld b32 $r9 D[$r1]
00015a04: 35 9f 54              st b8 D[$r9+0x54] $r15
00015a07: 18 0f 21              ld b8 $r15 D[$r0+0x21]
00015a0a: 35 9f 55              st b8 D[$r9+0x55] $r15
00015a0d: 18 0f 22              ld b8 $r15 D[$r0+0x22]
00015a10: 35 9f 56              st b8 D[$r9+0x56] $r15
00015a13: 58 00 12              ld b16 $r0 D[$r0+0x24]
00015a16: 75 90 2c              st b16 D[$r9+0x58] $r0
00015a19: fb 11               B mpopret $r1
00015a1b: f9 62              C  mpush $r6
00015a1d: b2 d1                 mov b32 $r1 $r13
00015a1f: b2 b3                 mov b32 $r3 $r11
00015a21: b2 a6                 mov b32 $r6 $r10
00015a23: bf b4                 ld b32 $r4 D[$r11]
00015a25: 18 d2 21              ld b8 $r2 D[$r13+0x21]
00015a28: 18 d0 20              ld b8 $r0 D[$r13+0x20]
00015a2b: 7e fc 50 01           lcall 0x150fc
00015a2f: 32 a5                 mov b8 $r5 $r10
00015a31: 33 a0 00 0a           bra b8 $r10 0x0 e 0x15a3b
00015a35: f8 02                 exit
00015a37: 3e 6c 5a 01           lbra 0x15a6c
00015a3b: 10 29 01            B add b8 $r9 $r2 0x1
00015a3e: 3c 90 22              sub b8 $r2 $r9 $r0
00015a41: bf 30                 ld b32 $r0 D[$r3]
00015a43: b3 44 00 1a           bra b32 $r4 0x0 ne 0x15a5d
00015a47: 18 6a 02              ld b8 $r10 D[$r6+0x2]
00015a4a: c4 29 ff              and $r9 $r2 0xff
00015a4d: bc 99 b0              add b32 $r11 $r9 $r9
00015a50: bc b9 b0              add b32 $r11 $r11 $r9
00015a53: b6 b4 02              shl b32 $r11 0x2
00015a56: 7e f8 34 00           lcall 0x34f8
00015a5a: b5 0a 16              st b32 D[$r0+0x58] $r10
00015a5d: 18 19 20            B ld b8 $r9 D[$r1+0x20]
00015a60: 35 09 54              st b8 D[$r0+0x54] $r9
00015a63: 18 11 21              ld b8 $r1 D[$r1+0x21]
00015a66: 35 02 56              st b8 D[$r0+0x56] $r2
00015a69: 35 01 55              st b8 D[$r0+0x55] $r1
00015a6c: 32 5a               B mov b8 $r10 $r5
00015a6e: fb 61                 mpopret $r6
00015a70: f9 22              C  mpush $r2
00015a72: 81 c4 23 00           mov $r1 0x23c4
00015a76: 18 d9 04              ld b8 $r9 D[$r13+0x4]
00015a79: 58 1f 3a              ld b16 $r15 D[$r1+0x74]
00015a7c: b2 d2                 mov b32 $r2 $r13
00015a7e: b2 b0                 mov b32 $r0 $r11
00015a80: f0 94 ff              and $r9 0xff
00015a83: 72 9e                 mov b16 $r14 $r9
00015a85: 66 9f                 cmp b16 $r9 $r15
00015a87: f4 08 09              bra b 0x15a90
00015a8a: f8 02                 exit
00015a8c: 3e a6 5a 01           lbra 0x15aa6
00015a90: c7 e9 45            B extr $r9 $r14 0x5:0x7
00015a93: 90 99 1e              add b32 $r9 $r9 0x1e
00015a96: bc 19 98              ld b32 $r9 D[$r1+$r9*0x4]
00015a99: c4 ef 1f              and $r15 $r14 0x1f
00015a9c: bb 9f 05              shr b32 $r9 $r15
00015a9f: f0 94 01              and $r9 0x1
00015aa2: 33 94 00 0c           bra b8 $r9 0x0 ne 0x15aae
00015aa6: f8 02               B exit
00015aa8: 01 01                 mov $r1 0x1
00015aaa: 3e d1 5a 01           lbra 0x15ad1
00015aae: 7e 41 e8 01         B lcall 0x1e841
00015ab2: 32 a1                 mov b8 $r1 $r10
00015ab4: 33 a4 00 1d           bra b8 $r10 0x0 ne 0x15ad1
00015ab8: bf 00                 ld b32 $r0 D[$r0]
00015aba: 18 2b 04              ld b8 $r11 D[$r2+0x4]
00015abd: 8a 2c 24 00           mov $r10 0x242c
00015ac1: f0 b4 ff              and $r11 0xff
00015ac4: 7e da 25 00           lcall 0x25da
00015ac8: b5 0a 01              st b32 D[$r0+0x4] $r10
00015acb: b3 a4 00 06           bra b32 $r10 0x0 ne 0x15ad1
00015acf: 01 14                 mov $r1 0x14
00015ad1: 32 1a               B mov b8 $r10 $r1
00015ad3: fb 21                 mpopret $r2
00015ad5: 3f c9                 ld b8 $r9 D[$r12]
00015ad7: 33 90 00 0c           bra b8 $r9 0x0 e 0x15ae3
00015adb: 33 94 01 1c           bra b8 $r9 0x1 ne 0x15af7
00015adf: 3e ed 5a 01           lbra 0x15aed
00015ae3: b2 cd               B mov b32 $r13 $r12
00015ae5: 0c 0c                 mov $r12 0xc
00015ae7: 7e 03 5b 01           lcall 0x15b03
00015aeb: f8 00                 ret
00015aed: b2 cd               B mov b32 $r13 $r12
00015aef: 0c 74                 mov $r12 0x74
00015af1: 7e 21 5b 01           lcall 0x15b21
00015af5: f8 00                 ret
00015af7: f8 02               B exit
00015af9: 0a 01                 mov $r10 0x1
00015afb: f8 00                 ret
00015afd: 7e 70 5a 01        C  lcall 0x15a70
00015b01: f8 00                 ret
00015b03: f9 12              C  mpush $r1
00015b05: b2 b0                 mov b32 $r0 $r11
00015b07: b2 d1                 mov b32 $r1 $r13
00015b09: 7e fd 5a 01           lcall 0x15afd
00015b0d: 33 a0 00 0a           bra b8 $r10 0x0 e 0x15b17
00015b11: f8 02                 exit
00015b13: 3e 1f 5b 01           lbra 0x15b1f
00015b17: bf 09               B ld b32 $r9 D[$r0]
00015b19: 58 11 04              ld b16 $r1 D[$r1+0x8]
00015b1c: 75 91 04              st b16 D[$r9+0x8] $r1
00015b1f: fb 11               B mpopret $r1
00015b21: f9 42              C  mpush $r4
00015b23: b2 b0                 mov b32 $r0 $r11
00015b25: b2 a4                 mov b32 $r4 $r10
00015b27: b2 d1                 mov b32 $r1 $r13
00015b29: bf b3                 ld b32 $r3 D[$r11]
00015b2b: 7e fd 5a 01           lcall 0x15afd
00015b2f: 32 a2                 mov b8 $r2 $r10
00015b31: 33 a0 00 0a           bra b8 $r10 0x0 e 0x15b3b
00015b35: f8 02                 exit
00015b37: 3e bd 5b 01           lbra 0x15bbd
00015b3b: bf 00               B ld b32 $r0 D[$r0]
00015b3d: 18 1b 18              ld b8 $r11 D[$r1+0x18]
00015b40: 8a 2c 24 00           mov $r10 0x242c
00015b44: f0 b4 ff              and $r11 0xff
00015b47: 7e da 25 00           lcall 0x25da
00015b4b: b5 0a 02              st b32 D[$r0+0x8] $r10
00015b4e: b3 a4 00 0a           bra b32 $r10 0x0 ne 0x15b58
00015b52: 02 14                 mov $r2 0x14
00015b54: 3e bd 5b 01           lbra 0x15bbd
00015b58: 18 19 1a            B ld b8 $r9 D[$r1+0x1a]
00015b5b: 35 09 5b              st b8 D[$r0+0x5b] $r9
00015b5e: 98 19 02              ld b32 $r9 D[$r1+0x8]
00015b61: b5 09 05              st b32 D[$r0+0x14] $r9
00015b64: 98 19 03              ld b32 $r9 D[$r1+0xc]
00015b67: b5 09 06              st b32 D[$r0+0x18] $r9
00015b6a: 98 19 04              ld b32 $r9 D[$r1+0x10]
00015b6d: b5 09 07              st b32 D[$r0+0x1c] $r9
00015b70: 18 19 19              ld b8 $r9 D[$r1+0x19]
00015b73: 35 09 58              st b8 D[$r0+0x58] $r9
00015b76: 18 19 1b              ld b8 $r9 D[$r1+0x1b]
00015b79: 35 09 59              st b8 D[$r0+0x59] $r9
00015b7c: 33 94 00 0a           bra b8 $r9 0x0 ne 0x15b86
00015b80: f8 02                 exit
00015b82: 3e bb 5b 01           lbra 0x15bbb
00015b86: 49 00 01            B mov $r9 0x100
00015b89: 75 09 30              st b16 D[$r0+0x60] $r9
00015b8c: 09 1b                 mov $r9 0x1b
00015b8e: 35 09 5c              st b8 D[$r0+0x5c] $r9
00015b91: b3 34 00 1f           bra b32 $r3 0x0 ne 0x15bb0
00015b95: 18 4a 02              ld b8 $r10 D[$r4+0x2]
00015b98: 98 1b 05              ld b32 $r11 D[$r1+0x14]
00015b9b: 7e ad 1a 02           lcall 0x21aad
00015b9f: b5 0a 04              st b32 D[$r0+0x10] $r10
00015ba2: b3 a0 00 19           bra b32 $r10 0x0 e 0x15bbb
00015ba6: 98 11 05              ld b32 $r1 D[$r1+0x14]
00015ba9: b5 01 03              st b32 D[$r0+0xc] $r1
00015bac: 3e bd 5b 01           lbra 0x15bbd
00015bb0: 98 0f 03            B ld b32 $r15 D[$r0+0xc]
00015bb3: 98 19 05              ld b32 $r9 D[$r1+0x14]
00015bb6: a6 f9                 cmp b32 $r15 $r9
00015bb8: f4 0b 05              bra e 0x15bbd
00015bbb: 02 35               B mov $r2 0x35
00017601: fb 01                 mpopret $r0
00017603: f9 32              C  mpush $r3
00017605: 18 a9 28              ld b8 $r9 D[$r10+0x28]
00017608: b2 a0                 mov b32 $r0 $r10
0001760a: b2 b3                 mov b32 $r3 $r11
0001760c: 33 99 00 ac 00        bra b8 $r9 0x0 e 0x176b8
00017611: 98 a9 08              ld b32 $r9 D[$r10+0x20]
00017614: 98 ae 0d              ld b32 $r14 D[$r10+0x34]
00017617: 98 af 0e              ld b32 $r15 D[$r10+0x38]
0001761a: 3d d4                 clear b8 $r13
0001761c: bb 9b 02              sub b32 $r9 $r11
0001761f: bc f9 e9              st b32 D[$r15+$r14*0x4] $r9
00017622: bd 94                 clear b32 $r9
00017624: b5 a9 0c              st b32 D[$r10+0x30] $r9
00017627: 3e 3d 76 01           lbra 0x1763d
0001762b: 98 09 0e            B ld b32 $r9 D[$r0+0x38]
0001762e: 98 0f 0c              ld b32 $r15 D[$r0+0x30]
00017631: 10 dd 01              add b8 $r13 $r13 0x1
00017634: bc 9e 98              ld b32 $r9 D[$r9+$r14*0x4]
00017637: bc f9 f0              add b32 $r15 $r15 $r9
0001763a: b5 0f 0c              st b32 D[$r0+0x30] $r15
0001763d: 18 09 28            B ld b8 $r9 D[$r0+0x28]
00017640: c4 de ff              and $r14 $r13 0xff
00017643: 26 d9                 cmp b8 $r13 $r9
00017645: f4 08 e6              bra b 0x1762b
00017648: 18 0b 29              ld b8 $r11 D[$r0+0x29]
0001764b: 98 0a 0c              ld b32 $r10 D[$r0+0x30]
0001764e: f0 b4 ff              and $r11 0xff
00017651: 7e 5e 1f 00           lcall 0x1f5e
00017655: bc 3a a2              sub b32 $r10 $r3 $r10
00017658: b5 0a 0f              st b32 D[$r0+0x3c] $r10
0001765b: b2 a2                 mov b32 $r2 $r10
0001765d: b0 a6 00              cmp b32 $r10 0x0
00017660: f4 1f 05              bra ge 0x17665
00017663: bd 24                 clear b32 $r2
00017665: 58 0b 15            B ld b16 $r11 D[$r0+0x2a]
00017668: b2 3a                 mov b32 $r10 $r3
0001766a: f0 b3 00              sethi $r11 0x0
0001766d: 7e da 1f 00           lcall 0x1fda
00017671: 95 a9 0c              shr b32 $r9 $r10 0xc
00017674: c7 aa 0b              extr $r10 $r10 0xb:0xb
00017677: bc a9 10              add b32 $r1 $r10 $r9
0001767a: a6 12                 cmp b32 $r1 $r2
0001767c: f4 18 05              bra ae 0x17681
0001767f: b2 21                 mov b32 $r1 $r2
00017681: 58 0b 16            B ld b16 $r11 D[$r0+0x2c]
00017684: b2 3a                 mov b32 $r10 $r3
00017686: f0 b3 00              sethi $r11 0x0
00017689: 7e da 1f 00           lcall 0x1fda
0001768d: b2 1b                 mov b32 $r11 $r1
0001768f: 95 a9 0c              shr b32 $r9 $r10 0xc
00017692: c7 aa 0b              extr $r10 $r10 0xb:0xb
00017695: bc a9 a0              add b32 $r10 $r10 $r9
00017698: a6 1a                 cmp b32 $r1 $r10
0001769a: f4 0d 05              bra be 0x1769f
0001769d: b2 ab                 mov b32 $r11 $r10
0001769f: 98 09 0d            B ld b32 $r9 D[$r0+0x34]
000176a2: 18 0f 28              ld b8 $r15 D[$r0+0x28]
000176a5: 90 99 01              add b32 $r9 $r9 0x1
000176a8: b5 09 0d              st b32 D[$r0+0x34] $r9
000176ab: f0 f4 ff              and $r15 0xff
000176ae: a6 9f                 cmp b32 $r9 $r15
000176b0: f4 1b 08              bra ne 0x176b8
000176b3: bd 94                 clear b32 $r9
000176b5: b5 09 0d              st b32 D[$r0+0x34] $r9
000176b8: b2 ba               B mov b32 $r10 $r11
000176ba: fb 31                 mpopret $r3
00018292: b5 20 44            B st b32 D[$r2+0x110] $r0
00018295: 7e e3 35 03           lcall 0x335e3
00018299: 98 2e 16              ld b32 $r14 D[$r2+0x58]
0001829c: 32 a3                 mov b8 $r3 $r10
0001829e: 09 ff                 mov $r9 -0x1
000182a0: a6 09                 cmp b32 $r0 $r9
000182a2: f5 0b 1a 01           bra e 0x183bc
000182a6: a6 e9                 cmp b32 $r14 $r9
000182a8: f4 0b 73              bra e 0x1831b
000182ab: 89 c4 23 00           mov $r9 0x23c4
000182af: 98 9f 2a              ld b32 $r15 D[$r9+0xa8]
000182b2: b8 e9 f4 01 00        add b32 $r9 $r14 0x1f4
000182b7: ec 91 e8 03           div $r1 $r9 0x3e8
000182bb: 98 f9 19              ld b32 $r9 D[$r15+0x64]
000182be: b3 90 01 15           bra b32 $r9 0x1 e 0x182d3
000182c2: b3 9e 00 10 0f        bra b32 $r9 0x1000 ne 0x182d1
000182c7: 90 19 01              add b32 $r9 $r1 0x1
000182ca: 95 91 01              shr b32 $r1 $r9 0x1
000182cd: 3e d3 82 01           lbra 0x182d3
000182d1: f8 02               B exit
000182d3: a6 01               B cmp b32 $r0 $r1
000182d5: f4 0d 24              bra be 0x182f9
000182d8: 58 2b 4e              ld b16 $r11 D[$r2+0x9c]
000182db: 73 b0 00 1e           bra b16 $r11 0x0 e 0x182f9
000182df: bc 01 a2              sub b32 $r10 $r0 $r1
000182e2: f0 b3 00              sethi $r11 0x0
000182e5: 7e da 1f 00           lcall 0x1fda
000182e9: c7 a9 0b              extr $r9 $r10 0xb:0xb
000182ec: b6 a5 0c              shr b32 $r10 0xc
000182ef: bc a1 a0              add b32 $r10 $r10 $r1
000182f2: bc a9 00              add b32 $r0 $r10 $r9
000182f5: 3e 1b 83 01           lbra 0x1831b
000182f9: a6 01               B cmp b32 $r0 $r1
000182fb: f4 18 20              bra ae 0x1831b
000182fe: 58 2b 4f              ld b16 $r11 D[$r2+0x9e]
00018301: 73 b0 00 1a           bra b16 $r11 0x0 e 0x1831b
00018305: bc 10 a2              sub b32 $r10 $r1 $r0
00018308: f0 b3 00              sethi $r11 0x0
0001830b: 7e da 1f 00           lcall 0x1fda
0001830f: c7 a9 0b              extr $r9 $r10 0xb:0xb
00018312: b6 a5 0c              shr b32 $r10 0xc
00018315: bc 1a a2              sub b32 $r10 $r1 $r10
00018318: bc a9 02              sub b32 $r0 $r10 $r9
0001831b: b2 0a               B mov b32 $r10 $r0
0001831d: 4b e8 03              mov $r11 0x3e8
00018320: 7e da 1f 00           lcall 0x1fda
00018324: 89 c4 23 00           mov $r9 0x23c4
00018328: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
0001832b: b2 a0                 mov b32 $r0 $r10
0001832d: 98 99 19              ld b32 $r9 D[$r9+0x64]
00018330: b3 90 01 12           bra b32 $r9 0x1 e 0x18342
00018334: b3 9e 00 10 0c        bra b32 $r9 0x1000 ne 0x18340
00018339: bc 0a 00              add b32 $r0 $r0 $r10
0001833c: 3e 42 83 01           lbra 0x18342
00018340: f8 02               B exit
00018342: 3d a4               B clear b8 $r10
00018344: 7e 2b 36 03           lcall 0x3362b
00018348: b2 a1                 mov b32 $r1 $r10
0001834a: b3 a0 00 38           bra b32 $r10 0x0 e 0x18382
0001834e: 0a 01                 mov $r10 0x1
00018350: 7e 80 03 03           lcall 0x30380
00018354: 32 ab                 mov b8 $r11 $r10
00018356: b2 1a                 mov b32 $r10 $r1
00018358: fe 41 01              mov $r1 $sp
0001835b: 90 11 2c              add b32 $r1 $r1 0x2c
0001835e: b2 1c                 mov b32 $r12 $r1
00018360: 7e ab 35 03           lcall 0x335ab
00018364: 33 a4 00 4e           bra b8 $r10 0x0 ne 0x183b2
00018368: bf 1c                 ld b32 $r12 D[$r1]
0001836a: a6 0c                 cmp b32 $r0 $r12
0001836c: f4 18 05              bra ae 0x18371
0001836f: b2 c0                 mov b32 $r0 $r12
00018371: 7e e3 35 03         B lcall 0x335e3
00018375: 12 aa 01              sub b8 $r10 $r10 0x1
00018378: 7e 2b 36 03           lcall 0x3362b
0001837c: b2 a1                 mov b32 $r1 $r10
0001837e: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x1838a
00018382: f8 02               B exit
00018384: 0a 35                 mov $r10 0x35
00018386: 3e b6 83 01           lbra 0x183b6
0001838a: 0a 01               B mov $r10 0x1
0001838c: 7e 80 03 03           lcall 0x30380
00018390: 32 ab                 mov b8 $r11 $r10
00018392: b2 1a                 mov b32 $r10 $r1
00018394: fe 41 01              mov $r1 $sp
00018397: 90 11 2c              add b32 $r1 $r1 0x2c
0001839a: b2 1c                 mov b32 $r12 $r1
0001839c: 7e ab 35 03           lcall 0x335ab
000183a0: 33 a4 00 12           bra b8 $r10 0x0 ne 0x183b2
000183a4: 98 1c 05              ld b32 $r12 D[$r1+0x14]
000183a7: a6 0c                 cmp b32 $r0 $r12
000183a9: f4 0d 13              bra be 0x183bc
000183ac: b2 c0                 mov b32 $r0 $r12
000183ae: 3e bc 83 01           lbra 0x183bc
000183b2: 33 a0 00 0a         B bra b8 $r10 0x0 e 0x183bc
000183b6: 32 a4               B mov b8 $r4 $r10
000183b8: 3e c8 83 01           lbra 0x183c8
000183bc: c4 39 ff            B and $r9 $r3 0xff
000183bf: b5 20 16              st b32 D[$r2+0x58] $r0
000183c2: 92 99 01              sub b32 $r9 $r9 0x1
000183c5: b5 29 15              st b32 D[$r2+0x54] $r9
000199ba: f9 12              C  mpush $r1
000199bc: b2 a1                 mov b32 $r1 $r10
000199be: 3f aa                 ld b8 $r10 D[$r10]
000199c0: 18 19 02              ld b8 $r9 D[$r1+0x2]
000199c3: b2 b0                 mov b32 $r0 $r11
000199c5: f0 a4 ff              and $r10 0xff
000199c8: c4 9b ff              and $r11 $r9 0xff
000199cb: 90 aa 01              add b32 $r10 $r10 0x1
000199ce: 7e 9f 1f 00           lcall 0x1f9f
000199d2: 98 19 03              ld b32 $r9 D[$r1+0xc]
000199d5: 20 1a                 st b8 D[$r1] $r10
000199d7: bf 0f                 ld b32 $r15 D[$r0]
000199d9: f0 a4 ff              and $r10 0xff
000199dc: b6 a4 03              shl b32 $r10 0x3
000199df: bc 9a 90              add b32 $r9 $r9 $r10
000199e2: a0 9f                 st b32 D[$r9] $r15
000199e4: 98 00 01              ld b32 $r0 D[$r0+0x4]
000199e7: b5 90 01              st b32 D[$r9+0x4] $r0
000199ea: 18 1f 01              ld b8 $r15 D[$r1+0x1]
000199ed: 18 19 02              ld b8 $r9 D[$r1+0x2]
000199f0: 26 f9                 cmp b8 $r15 $r9
000199f2: f4 18 09              bra ae 0x199fb
000199f5: 10 f9 01              add b8 $r9 $r15 0x1
000199f8: 35 19 01              st b8 D[$r1+0x1] $r9
000199fb: 18 1c 01            B ld b8 $r12 D[$r1+0x1]
000199fe: 98 1a 04              ld b32 $r10 D[$r1+0x10]
00019a01: 98 1b 03              ld b32 $r11 D[$r1+0xc]
00019a04: f0 c4 ff              and $r12 0xff
00019a07: b6 c4 03              shl b32 $r12 0x3
00019a0a: 7e 3f 0d 00           lcall 0xd3f
00019a0e: 3d e4                 clear b8 $r14
00019a10: 3e 5e 9a 01           lbra 0x19a5e
00019a14: c4 e9 ff            B and $r9 $r14 0xff
00019a17: 10 eb 01              add b8 $r11 $r14 0x1
00019a1a: 94 9a 03              shl b32 $r10 $r9 0x3
00019a1d: 32 bd                 mov b8 $r13 $r11
00019a1f: 3e 4e 9a 01           lbra 0x19a4e
00019a23: 98 19 04            B ld b32 $r9 D[$r1+0x10]
00019a26: 10 dd 01              add b8 $r13 $r13 0x1
00019a29: bc 9c e0              add b32 $r14 $r9 $r12
00019a2c: bc 9a 90              add b32 $r9 $r9 $r10
00019a2f: bf ec                 ld b32 $r12 D[$r14]
00019a31: bf 9f                 ld b32 $r15 D[$r9]
00019a33: a6 cf                 cmp b32 $r12 $r15
00019a35: f4 18 19              bra ae 0x19a4e
00019a38: a0 ef                 st b32 D[$r14] $r15
00019a3a: 98 99 01              ld b32 $r9 D[$r9+0x4]
00019a3d: 98 ef 01              ld b32 $r15 D[$r14+0x4]
00019a40: b5 e9 01              st b32 D[$r14+0x4] $r9
00019a43: 98 19 04              ld b32 $r9 D[$r1+0x10]
00019a46: bc 9a 90              add b32 $r9 $r9 $r10
00019a49: a0 9c                 st b32 D[$r9] $r12
00019a4b: b5 9f 01              st b32 D[$r9+0x4] $r15
00019a4e: 18 1f 01            B ld b8 $r15 D[$r1+0x1]
00019a51: c4 d9 ff              and $r9 $r13 0xff
00019a54: 32 be                 mov b8 $r14 $r11
00019a56: 94 9c 03              shl b32 $r12 $r9 0x3
00019a59: 26 df                 cmp b8 $r13 $r15
00019a5b: f4 08 c8              bra b 0x19a23
00019a5e: 18 19 01            B ld b8 $r9 D[$r1+0x1]
00019a61: 26 e9                 cmp b8 $r14 $r9
00019a63: f4 08 b1              bra b 0x19a14
00019a66: c7 9f c1              extr $r15 $r9 0x1:0x7
00019a69: 98 1d 04              ld b32 $r13 D[$r1+0x10]
00019a6c: f0 94 01              and $r9 0x1
00019a6f: f4 0b 15              bra e 0x19a84
00019a72: 94 f9 03              shl b32 $r9 $r15 0x3
00019a75: bc d9 90              add b32 $r9 $r13 $r9
00019a78: bf 9f                 ld b32 $r15 D[$r9]
00019a7a: b5 1f 01              st b32 D[$r1+0x4] $r15
00019a7d: 98 99 01              ld b32 $r9 D[$r9+0x4]
00019a80: 3e b2 9a 01           lbra 0x19ab2
00019a84: 92 fe 01            B sub b32 $r14 $r15 0x1
00019a87: b6 f4 03              shl b32 $r15 0x3
00019a8a: b6 e4 03              shl b32 $r14 0x3
00019a8d: bc df f0              add b32 $r15 $r13 $r15
00019a90: bc de e0              add b32 $r14 $r13 $r14
00019a93: bf f9                 ld b32 $r9 D[$r15]
00019a95: bf ed                 ld b32 $r13 D[$r14]
00019a97: bc 9d 90              add b32 $r9 $r9 $r13
00019a9a: 90 99 01              add b32 $r9 $r9 0x1
00019a9d: b6 95 01              shr b32 $r9 0x1
00019aa0: b5 19 01              st b32 D[$r1+0x4] $r9
00019aa3: 98 f9 01              ld b32 $r9 D[$r15+0x4]
00019aa6: 98 ef 01              ld b32 $r15 D[$r14+0x4]
00019aa9: bc 9f 90              add b32 $r9 $r9 $r15
00019aac: 90 99 01              add b32 $r9 $r9 0x1
00019aaf: b6 95 01              shr b32 $r9 0x1
00019ab2: b5 19 02            B st b32 D[$r1+0x8] $r9
00019ab5: fb 11                 mpopret $r1
0001d076: f9 32              C  mpush $r3
0001d078: 89 c4 23 00           mov $r9 0x23c4
0001d07c: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
0001d07f: f4 30 ec              add $sp -0x14
0001d082: 18 9b 5d              ld b8 $r11 D[$r9+0x5d]
0001d085: 58 99 2c              ld b16 $r9 D[$r9+0x58]
0001d088: e0 91 e8 03           mulu $r1 $r9 0x3e8
0001d08c: 33 b4 00 06           bra b8 $r11 0x0 ne 0x1d092
0001d090: f8 02                 exit
0001d092: 83 dc 24 00         B mov $r3 0x24dc
0001d096: 18 32 01              ld b8 $r2 D[$r3+0x1]
0001d099: 33 24 00 41           bra b8 $r2 0x0 ne 0x1d0da
0001d09d: 40 36 00              mov $r0 0x36
0001d0a0: f1 03 00 00           sethi $r0 0x0
0001d0a4: 09 06                 mov $r9 0x6
0001d0a6: f0 b4 ff              and $r11 0xff
0001d0a9: 30 91 00              st b8 D[$sp] $r9
0001d0ac: b0 11 01              st b32 D[$sp+0x4] $r1
0001d0af: b2 1a                 mov b32 $r10 $r1
0001d0b1: 7e da 1f 00           lcall 0x1fda
0001d0b5: 09 09                 mov $r9 0x9
0001d0b7: b0 a1 02              st b32 D[$sp+0x8] $r10
0001d0ba: 32 0d                 mov b8 $r13 $r0
0001d0bc: 0b 15                 mov $r11 0x15
0001d0be: 0c 02                 mov $r12 0x2
0001d0c0: 8e 76 c0 01           mov $r14 0x1c076
0001d0c4: 30 21 0c              st b8 D[$sp+0xc] $r2
0001d0c7: 30 91 10              st b8 D[$sp+0x10] $r9
0001d0ca: b2 3a                 mov b32 $r10 $r3
0001d0cc: 7e 73 1b 00           lcall 0x1b73
0001d0d0: b2 3a                 mov b32 $r10 $r3
0001d0d2: 7e 72 1a 00           lcall 0x1a72
0001d0d6: 3e 01 d1 01           lbra 0x1d101
0001d0da: b2 3a               B mov b32 $r10 $r3
0001d0dc: 7e 72 1a 00           lcall 0x1a72
0001d0e0: 89 c4 23 00           mov $r9 0x23c4
0001d0e4: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
0001d0e7: b2 1a                 mov b32 $r10 $r1
0001d0e9: 18 9b 5d              ld b8 $r11 D[$r9+0x5d]
0001d0ec: f0 b4 ff              and $r11 0xff
0001d0ef: 7e da 1f 00           lcall 0x1fda
0001d0f3: b2 1b                 mov b32 $r11 $r1
0001d0f5: b2 ac                 mov b32 $r12 $r10
0001d0f7: 3d d4                 clear b8 $r13
0001d0f9: b2 3a                 mov b32 $r10 $r3
0001d0fb: 0e 01                 mov $r14 0x1
0001d0fd: 7e bc 1a 00           lcall 0x1abc
0001d101: f4 30 14            B add $sp 0x14
0001d104: fb 31                 mpopret $r3
0001d82b: f4 30 e4              add $sp -0x1c
0001d82e: 8f 4c 0e 00           mov $r15 0xe4c
0001d832: f9 62                 mpush $r6
0001d834: bf ff                 ld b32 $r15 D[$r15]
0001d836: f4 30 e4              add $sp -0x1c
0001d839: b2 a3                 mov b32 $r3 $r10
0001d83b: fe 49 01              mov $r9 $sp
0001d83e: 90 99 50              add b32 $r9 $r9 0x50
0001d841: a0 9f                 st b32 D[$r9] $r15
0001d843: bf a5                 ld b32 $r5 D[$r10]
0001d845: 4f 3e 00              mov $r15 0x3e
0001d848: f1 f3 00 00           sethi $r15 0x0
0001d84c: 4e 3f 00              mov $r14 0x3f
0001d84f: f1 e3 00 00           sethi $r14 0x0
0001d853: 4d 1e 00              mov $r13 0x1e
0001d856: f1 d3 00 00           sethi $r13 0x0
0001d85a: 4a 2b 00              mov $r10 0x2b
0001d85d: f1 a3 00 00           sethi $r10 0x0
0001d861: 4c 11 00              mov $r12 0x11
0001d864: f1 c3 00 00           sethi $r12 0x0
0001d868: 4b 2f 00              mov $r11 0x2f
0001d86b: f1 b3 00 00           sethi $r11 0x0
0001d86f: 92 99 16              sub b32 $r9 $r9 0x16
0001d872: f0 a4 ff              and $r10 0xff
0001d875: f0 b4 ff              and $r11 0xff
0001d878: f0 f4 ff              and $r15 0xff
0001d87b: f0 e4 ff              and $r14 0xff
0001d87e: f1 f5 00 02           or $r15 0x200
0001d882: f1 e5 00 02           or $r14 0x200
0001d886: f0 d4 ff              and $r13 0xff
0001d889: f0 c4 ff              and $r12 0xff
0001d88c: f1 d5 00 01           or $r13 0x100
0001d890: f1 c5 00 01           or $r12 0x100
0001d894: 75 9b 05              st b16 D[$r9+0xa] $r11
0001d897: 60 9f                 st b16 D[$r9] $r15
0001d899: 75 9e 01              st b16 D[$r9+0x2] $r14
0001d89c: 75 9d 02              st b16 D[$r9+0x4] $r13
0001d89f: 75 9a 03              st b16 D[$r9+0x6] $r10
0001d8a2: 75 9c 04              st b16 D[$r9+0x8] $r12
0001d8a5: 49 5a 00              mov $r9 0x5a
0001d8a8: f1 93 00 00           sethi $r9 0x0
0001d8ac: 4f 2c 00              mov $r15 0x2c
0001d8af: f1 f3 00 00           sethi $r15 0x0
0001d8b3: f0 f4 ff              and $r15 0xff
0001d8b6: fe 40 01              mov $r0 $sp
0001d8b9: f0 94 ff              and $r9 0xff
0001d8bc: 90 00 4a              add b32 $r0 $r0 0x4a
0001d8bf: f1 95 00 02           or $r9 0x200
0001d8c3: 75 0f 01              st b16 D[$r0+0x2] $r15
0001d8c6: 60 09                 st b16 D[$r0] $r9
0001d8c8: 49 40 00              mov $r9 0x40
0001d8cb: f1 93 00 00           sethi $r9 0x0
0001d8cf: 4f 2a 00              mov $r15 0x2a
0001d8d2: f1 f3 00 00           sethi $r15 0x0
0001d8d6: 98 3e 01              ld b32 $r14 D[$r3+0x4]
0001d8d9: f0 94 ff              and $r9 0xff
0001d8dc: f0 f4 ff              and $r15 0xff
0001d8df: f1 95 00 02           or $r9 0x200
0001d8e3: f1 f5 00 02           or $r15 0x200
0001d8e7: fe 4a 01              mov $r10 $sp
0001d8ea: 90 aa 46              add b32 $r10 $r10 0x46
0001d8ed: 60 a9                 st b16 D[$r10] $r9
0001d8ef: 75 af 01              st b16 D[$r10+0x2] $r15
0001d8f2: b1 e6 7f 00           cmp b32 $r14 0x7f
0001d8f6: f4 0c 0b              bra a 0x1d901
0001d8f9: f8 02                 exit
0001d8fb: 01 2f                 mov $r1 0x2f
0001d8fd: 3e 31 d9 01           lbra 0x1d931
0001d901: 89 c4 23 00         B mov $r9 0x23c4
0001d905: 98 9f 29              ld b32 $r15 D[$r9+0xa4]
0001d908: 18 96 6b              ld b8 $r6 D[$r9+0x6b]
0001d90b: 01 01                 mov $r1 0x1
0001d90d: b3 f9 00 14 02        bra b32 $r15 0x0 e 0x1db21
0001d912: 0b 02                 mov $r11 0x2
0001d914: 3d c4                 clear b8 $r12
0001d916: 7e 02 15 00           lcall 0x1502
0001d91a: b2 5a                 mov b32 $r10 $r5
0001d91c: 4b 80 00              mov $r11 0x80
0001d91f: 8c f0 66 01           mov $r12 0x166f0
0001d923: bd d4                 clear b32 $r13
0001d925: 7e 07 e4 01           lcall 0x1e407
0001d929: 32 a1                 mov b8 $r1 $r10
0001d92b: 33 a0 00 0c           bra b8 $r10 0x0 e 0x1d937
0001d92f: f8 02                 exit
0001d931: 3d 44               B clear b8 $r4
0001d933: 3e b9 da 01           lbra 0x1dab9
0001d937: 18 54 58            B ld b8 $r4 D[$r5+0x58]
0001d93a: 33 40 00 23           bra b8 $r4 0x0 e 0x1d95d
0001d93e: 0b 02                 mov $r11 0x2
0001d940: 3d c4                 clear b8 $r12
0001d942: b2 0a                 mov b32 $r10 $r0
0001d944: 7e 02 15 00           lcall 0x1502
0001d948: 7e 4c 5c 01           lcall 0x15c4c
0001d94c: 0b 02                 mov $r11 0x2
0001d94e: 32 a1                 mov b8 $r1 $r10
0001d950: 0c 01                 mov $r12 0x1
0001d952: b2 0a                 mov b32 $r10 $r0
0001d954: 7e 02 15 00           lcall 0x1502
0001d958: 33 1d 00 5f 01        bra b8 $r1 0x0 ne 0x1dab7
0001d95d: fe 4a 01            B mov $r10 $sp
0001d960: 0b 06                 mov $r11 0x6
0001d962: 90 aa 3a              add b32 $r10 $r10 0x3a
0001d965: 3d c4                 clear b8 $r12
0001d967: 7e 02 15 00           lcall 0x1502
0001d96b: 4b 33 00              mov $r11 0x33
0001d96e: f1 b3 00 00           sethi $r11 0x0
0001d972: 3d c4                 clear b8 $r12
0001d974: 3d d4                 clear b8 $r13
0001d976: bd a4                 clear b32 $r10
0001d978: 7e 6d 14 00           lcall 0x146d
0001d97c: 7e 11 00 00           lcall 0x11
0001d980: 89 d8 24 00           mov $r9 0x24d8
0001d984: bf 9a                 ld b32 $r10 D[$r9]
0001d986: 7e 31 01 00           lcall 0x131
0001d98a: 49 10 00              mov $r9 0x10
0001d98d: f1 93 00 00           sethi $r9 0x0
0001d991: 30 91 0c              st b8 D[$sp+0xc] $r9
0001d994: 89 80 50 01           mov $r9 0x15080
0001d998: b0 91 00              st b32 D[$sp] $r9
0001d99b: bd 94                 clear b32 $r9
0001d99d: b0 91 06              st b32 D[$sp+0x18] $r9
0001d9a0: b0 91 04              st b32 D[$sp+0x10] $r9
0001d9a3: b0 91 05              st b32 D[$sp+0x14] $r9
0001d9a6: 09 70                 mov $r9 0x70
0001d9a8: b0 91 01              st b32 D[$sp+0x4] $r9
0001d9ab: 89 f0 66 01           mov $r9 0x166f0
0001d9af: 8a 2c 24 00           mov $r10 0x242c
0001d9b3: b0 91 02              st b32 D[$sp+0x8] $r9
0001d9b6: 0b 01                 mov $r11 0x1
0001d9b8: b2 3c                 mov b32 $r12 $r3
0001d9ba: 8d 02 51 01           mov $r13 0x15102
0001d9be: 4e 80 00              mov $r14 0x80
0001d9c1: 7e 03 e2 01           lcall 0x1e203
0001d9c5: 32 a1                 mov b8 $r1 $r10
0001d9c7: 33 ad 00 f0 00        bra b8 $r10 0x0 ne 0x1dab7
0001d9cc: 7e e6 53 01           lcall 0x153e6
0001d9d0: 89 c4 23 00           mov $r9 0x23c4
0001d9d4: 98 9b 2a              ld b32 $r11 D[$r9+0xa8]
0001d9d7: 98 b9 0a              ld b32 $r9 D[$r11+0x28]
0001d9da: b3 9a ff 00 1a        bra b32 $r9 0xff e 0x1d9f4
0001d9df: 90 bb 28              add b32 $r11 $r11 0x28
0001d9e2: 0a fe                 mov $r10 -0x2
0001d9e4: 7e 06 d1 01           lcall 0x1d106
0001d9e8: 33 a0 00 0c           bra b8 $r10 0x0 e 0x1d9f4
0001d9ec: f8 02                 exit
0001d9ee: 01 35                 mov $r1 0x35
0001d9f0: 3e b9 da 01           lbra 0x1dab9
0001d9f4: 49 42 00            B mov $r9 0x42
0001d9f7: f1 93 00 00           sethi $r9 0x0
0001d9fb: f0 94 ff              and $r9 0xff
0001d9fe: fe 40 01              mov $r0 $sp
0001da01: 0b 01                 mov $r11 0x1
0001da03: 90 00 4e              add b32 $r0 $r0 0x4e
0001da06: 3d c4                 clear b8 $r12
0001da08: 60 09                 st b16 D[$r0] $r9
0001da0a: b2 0a                 mov b32 $r10 $r0
0001da0c: 7e 02 15 00           lcall 0x1502
0001da10: 49 10 00              mov $r9 0x10
0001da13: f1 93 00 00           sethi $r9 0x0
0001da17: 30 91 0c              st b8 D[$sp+0xc] $r9
0001da1a: 89 d5 5a 01           mov $r9 0x15ad5
0001da1e: b0 91 00              st b32 D[$sp] $r9
0001da21: 09 30                 mov $r9 0x30
0001da23: b0 91 01              st b32 D[$sp+0x4] $r9
0001da26: 89 70 75 01           mov $r9 0x17570
0001da2a: bd 24                 clear b32 $r2
0001da2c: 0b 01                 mov $r11 0x1
0001da2e: b2 3c                 mov b32 $r12 $r3
0001da30: b0 21 04              st b32 D[$sp+0x10] $r2
0001da33: b0 21 05              st b32 D[$sp+0x14] $r2
0001da36: b0 21 06              st b32 D[$sp+0x18] $r2
0001da39: b0 91 02              st b32 D[$sp+0x8] $r9
0001da3c: 8a 40 24 00           mov $r10 0x2440
0001da40: 8d 00 e7 01           mov $r13 0x1e700
0001da44: 0e 10                 mov $r14 0x10
0001da46: 7e 03 e2 01           lcall 0x1e203
0001da4a: 0b 01                 mov $r11 0x1
0001da4c: 32 a1                 mov b8 $r1 $r10
0001da4e: 32 bc                 mov b8 $r12 $r11
0001da50: b2 0a                 mov b32 $r10 $r0
0001da52: 7e 02 15 00           lcall 0x1502
0001da56: 33 14 00 61           bra b8 $r1 0x0 ne 0x1dab7
0001da5a: 49 10 00              mov $r9 0x10
0001da5d: f1 93 00 00           sethi $r9 0x0
0001da61: 30 91 0c              st b8 D[$sp+0xc] $r9
0001da64: 89 07 5c 01           mov $r9 0x15c07
0001da68: b0 91 00              st b32 D[$sp] $r9
0001da6b: 09 20                 mov $r9 0x20
0001da6d: b0 91 01              st b32 D[$sp+0x4] $r9
0001da70: 89 80 7b 01           mov $r9 0x17b80
0001da74: b0 21 06              st b32 D[$sp+0x18] $r2
0001da77: b0 21 04              st b32 D[$sp+0x10] $r2
0001da7a: b0 21 05              st b32 D[$sp+0x14] $r2
0001da7d: b2 3c                 mov b32 $r12 $r3
0001da7f: b0 91 02              st b32 D[$sp+0x8] $r9
0001da82: 8a 54 24 00           mov $r10 0x2454
0001da86: 0b 01                 mov $r11 0x1
0001da88: 8d 00 e7 01           mov $r13 0x1e700
0001da8c: 0e 10                 mov $r14 0x10
0001da8e: 7e 03 e2 01           lcall 0x1e203
0001da92: 32 a1                 mov b8 $r1 $r10
0001da94: 33 a4 00 23           bra b8 $r10 0x0 ne 0x1dab7
0001da98: 33 64 00 15           bra b8 $r6 0x0 ne 0x1daad
0001da9c: 89 c4 23 00           mov $r9 0x23c4
0001daa0: 98 9a 2a              ld b32 $r10 D[$r9+0xa8]
0001daa3: 7e 11 53 01           lcall 0x15311
0001daa7: 32 a1                 mov b8 $r1 $r10
0001e190: 7f a9              C  ld b16 $r9 D[$r10]
0001e192: 66 9b                 cmp b16 $r9 $r11
0001e194: f4 1b 09              bra ne 0x1e19d
0001e197: 7d f4                 clear b16 $r15
0001e199: 3e ac e1 01           lbra 0x1e1ac
0001e19d: f8 02               B exit
0001e19f: 0a 02                 mov $r10 0x2
0001e1a1: f8 00                 ret
0001e1a3: bc ce e8            B ld b32 $r14 D[$r12+$r14*0x4]
0001e1a6: 50 ff 01              add b16 $r15 $r15 0x1
0001e1a9: bc ae d9              st b32 D[$r10+$r13*0x4] $r14
0001e1ac: 58 a9 01            B ld b16 $r9 D[$r10+0x2]
0001e1af: e4 fe ff ff           and $r14 $r15 0xffff
0001e1b3: 90 ed 01              add b32 $r13 $r14 0x1
0001e1b6: 66 f9                 cmp b16 $r15 $r9
0001e1b8: f4 08 eb              bra b 0x1e1a3
0001e1bb: 7e 32 e1 01           lcall 0x1e132
0001e1bf: f8 00                 ret
0001e1c1: f4 30 f4           C  add $sp -0xc
0001e1c4: f9 12                 mpush $r1
0001e1c6: f4 30 f4              add $sp -0xc
0001e1c9: b4 90 09              ld b32 $r9 D[$sp+0x24]
0001e1cc: 81 4c 0e 00           mov $r1 0xe4c
0001e1d0: fe 40 01              mov $r0 $sp
0001e1d3: 90 00 1c              add b32 $r0 $r0 0x1c
0001e1d6: b0 91 00              st b32 D[$sp] $r9
0001e1d9: b4 90 0a              ld b32 $r9 D[$sp+0x28]
0001e1dc: b0 91 01              st b32 D[$sp+0x4] $r9
0001e1df: bf 19                 ld b32 $r9 D[$r1]
0001e1e1: a0 09                 st b32 D[$r0] $r9
0001e1e3: fe 49 01              mov $r9 $sp
0001e1e6: 90 99 14              add b32 $r9 $r9 0x14
0001e1e9: b0 91 02              st b32 D[$sp+0x8] $r9
0001e1ec: 7e 7c e5 01           lcall 0x1e57c
0001e1f0: bf 0f                 ld b32 $r15 D[$r0]
0001e1f2: bf 19                 ld b32 $r9 D[$r1]
0001e1f4: a6 f9                 cmp b32 $r15 $r9
0001e1f6: f4 0b 07              bra e 0x1e1fd
0001e1f9: 7e fb 20 00           lcall 0x20fb
0001e1fd: f4 30 0c            B add $sp 0xc
0001e200: fb 15 0c              mpopaddret $r1 0xc
0001e203: f4 30 f4           C  add $sp -0xc
0001e206: f9 12                 mpush $r1
0001e208: f4 30 e4              add $sp -0x1c
0001e20b: b4 90 0e              ld b32 $r9 D[$sp+0x38]
0001e20e: 81 4c 0e 00           mov $r1 0xe4c
0001e212: fe 40 01              mov $r0 $sp
0001e215: 90 00 2c              add b32 $r0 $r0 0x2c
0001e218: b0 91 01              st b32 D[$sp+0x4] $r9
0001e21b: b4 90 0f              ld b32 $r9 D[$sp+0x3c]
0001e21e: b0 91 02              st b32 D[$sp+0x8] $r9
0001e221: b4 90 0d              ld b32 $r9 D[$sp+0x34]
0001e224: b0 91 00              st b32 D[$sp] $r9
0001e227: b4 90 12              ld b32 $r9 D[$sp+0x48]
0001e22a: b0 91 05              st b32 D[$sp+0x14] $r9
0001e22d: 34 90 40              ld b8 $r9 D[$sp+0x40]
0001e230: 30 91 0c              st b8 D[$sp+0xc] $r9
0001e233: b4 90 13              ld b32 $r9 D[$sp+0x4c]
0001e236: b0 91 06              st b32 D[$sp+0x18] $r9
0001e239: bf 19                 ld b32 $r9 D[$r1]
0001e23b: a0 09                 st b32 D[$r0] $r9
0001e23d: fe 49 01              mov $r9 $sp
0001e240: 90 99 24              add b32 $r9 $r9 0x24
0001e243: b0 91 04              st b32 D[$sp+0x10] $r9
0001e246: 7e 24 e4 01           lcall 0x1e424
0001e24a: bf 0f                 ld b32 $r15 D[$r0]
0001e24c: bf 19                 ld b32 $r9 D[$r1]
0001e24e: a6 f9                 cmp b32 $r15 $r9
0001e250: f4 0b 07              bra e 0x1e257
0001e253: 7e fb 20 00           lcall 0x20fb
0001e257: f4 30 1c            B add $sp 0x1c
0001e25a: fb 15 0c              mpopaddret $r1 0xc
0001e25d: f4 30 d8           C  add $sp -0x28
0001e260: f9 12                 mpush $r1
0001e262: f4 30 f4              add $sp -0xc
0001e265: b4 90 10              ld b32 $r9 D[$sp+0x40]
0001e268: 81 4c 0e 00           mov $r1 0xe4c
0001e26c: fe 40 01              mov $r0 $sp
0001e26f: 90 00 38              add b32 $r0 $r0 0x38
0001e272: b0 91 00              st b32 D[$sp] $r9
0001e275: b4 90 11              ld b32 $r9 D[$sp+0x44]
0001e278: b0 91 01              st b32 D[$sp+0x4] $r9
0001e27b: bf 19                 ld b32 $r9 D[$r1]
0001e27d: a0 09                 st b32 D[$r0] $r9
0001e27f: fe 49 01              mov $r9 $sp
0001e282: 90 99 14              add b32 $r9 $r9 0x14
0001e285: b0 91 02              st b32 D[$sp+0x8] $r9
0001e288: 7e 7c e5 01           lcall 0x1e57c
0001e28c: bf 0f                 ld b32 $r15 D[$r0]
0001e28e: bf 19                 ld b32 $r9 D[$r1]
0001e290: a6 f9                 cmp b32 $r15 $r9
0001e292: f4 0b 07              bra e 0x1e299
0001e295: 7e fb 20 00           lcall 0x20fb
0001e299: f4 30 0c            B add $sp 0xc
0001e29c: fb 15 28              mpopaddret $r1 0x28
0001e29f: f4 30 d8           C  add $sp -0x28
0001e2a2: f9 12                 mpush $r1
0001e2a4: f4 30 e4              add $sp -0x1c
0001e2a7: b4 90 15              ld b32 $r9 D[$sp+0x54]
0001e2aa: 81 4c 0e 00           mov $r1 0xe4c
0001e2ae: fe 40 01              mov $r0 $sp
0001e2b1: 90 00 48              add b32 $r0 $r0 0x48
0001e2b4: b0 91 01              st b32 D[$sp+0x4] $r9
0001e2b7: b4 90 16              ld b32 $r9 D[$sp+0x58]
0001e2ba: b0 91 02              st b32 D[$sp+0x8] $r9
0001e2bd: b4 90 14              ld b32 $r9 D[$sp+0x50]
0001e2c0: b0 91 00              st b32 D[$sp] $r9
0001e2c3: b4 90 19              ld b32 $r9 D[$sp+0x64]
0001e2c6: b0 91 05              st b32 D[$sp+0x14] $r9
0001e2c9: 34 90 5c              ld b8 $r9 D[$sp+0x5c]
0001e2cc: 30 91 0c              st b8 D[$sp+0xc] $r9
0001e2cf: b4 90 1a              ld b32 $r9 D[$sp+0x68]
0001e2d2: b0 91 06              st b32 D[$sp+0x18] $r9
0001e2d5: bf 19                 ld b32 $r9 D[$r1]
0001e2d7: a0 09                 st b32 D[$r0] $r9
0001e2d9: fe 49 01              mov $r9 $sp
0001e2dc: 90 99 24              add b32 $r9 $r9 0x24
0001e2df: b0 91 04              st b32 D[$sp+0x10] $r9
0001e2e2: 7e 24 e4 01           lcall 0x1e424
0001e2e6: bf 0f                 ld b32 $r15 D[$r0]
0001e2e8: bf 19                 ld b32 $r9 D[$r1]
0001e2ea: a6 f9                 cmp b32 $r15 $r9
0001e2ec: f4 0b 07              bra e 0x1e2f3
0001e2ef: 7e fb 20 00           lcall 0x20fb
0001e2f3: f4 30 1c            B add $sp 0x1c
0001e2f6: fb 15 28              mpopaddret $r1 0x28
0001e2f9: 7e 41 e8 01        C  lcall 0x1e841
0001e2fd: 33 a0 00 06           bra b8 $r10 0x0 e 0x1e303
0001e301: f8 02                 exit
0001e303: f8 00               B ret
0001e305: a0 ac              C  st b32 D[$r10] $r12
0001e307: 3d a4                 clear b8 $r10
0001e309: f8 00                 ret
0001e30b: f4 30 b8           C  add $sp -0x48
0001e30e: f9 12                 mpush $r1
0001e310: f4 30 f4              add $sp -0xc
0001e313: b4 90 18              ld b32 $r9 D[$sp+0x60]
0001e316: 81 4c 0e 00           mov $r1 0xe4c
0001e31a: fe 40 01              mov $r0 $sp
0001e31d: 90 00 58              add b32 $r0 $r0 0x58
0001e320: b0 91 00              st b32 D[$sp] $r9
0001e323: b4 90 19              ld b32 $r9 D[$sp+0x64]
0001e326: b0 91 01              st b32 D[$sp+0x4] $r9
0001e329: bf 19                 ld b32 $r9 D[$r1]
0001e32b: a0 09                 st b32 D[$r0] $r9
0001e32d: fe 49 01              mov $r9 $sp
0001e330: 90 99 14              add b32 $r9 $r9 0x14
0001e333: b0 91 02              st b32 D[$sp+0x8] $r9
0001e336: 7e 7c e5 01           lcall 0x1e57c
0001e33a: bf 0f                 ld b32 $r15 D[$r0]
0001e33c: bf 19                 ld b32 $r9 D[$r1]
0001e33e: a6 f9                 cmp b32 $r15 $r9
0001e340: f4 0b 07              bra e 0x1e347
0001e343: 7e fb 20 00           lcall 0x20fb
0001e347: f4 30 0c            B add $sp 0xc
0001e34a: fb 15 48              mpopaddret $r1 0x48
0001e34d: f4 30 b8           C  add $sp -0x48
0001e350: f9 12                 mpush $r1
0001e352: f4 30 e4              add $sp -0x1c
0001e355: b4 90 1d              ld b32 $r9 D[$sp+0x74]
0001e358: 81 4c 0e 00           mov $r1 0xe4c
0001e35c: fe 40 01              mov $r0 $sp
0001e35f: 90 00 68              add b32 $r0 $r0 0x68
0001e362: b0 91 01              st b32 D[$sp+0x4] $r9
0001e365: b4 90 1e              ld b32 $r9 D[$sp+0x78]
0001e368: b0 91 02              st b32 D[$sp+0x8] $r9
0001e36b: b4 90 1c              ld b32 $r9 D[$sp+0x70]
0001e36e: b0 91 00              st b32 D[$sp] $r9
0001e371: b4 90 21              ld b32 $r9 D[$sp+0x84]
0001e374: b0 91 05              st b32 D[$sp+0x14] $r9
0001e377: 34 90 7c              ld b8 $r9 D[$sp+0x7c]
0001e37a: 30 91 0c              st b8 D[$sp+0xc] $r9
0001e37d: b4 90 22              ld b32 $r9 D[$sp+0x88]
0001e380: b0 91 06              st b32 D[$sp+0x18] $r9
0001e383: bf 19                 ld b32 $r9 D[$r1]
0001e385: a0 09                 st b32 D[$r0] $r9
0001e387: fe 49 01              mov $r9 $sp
0001e38a: 90 99 24              add b32 $r9 $r9 0x24
0001e38d: b0 91 04              st b32 D[$sp+0x10] $r9
0001e390: 7e 24 e4 01           lcall 0x1e424
0001e394: bf 0f                 ld b32 $r15 D[$r0]
0001e396: bf 19                 ld b32 $r9 D[$r1]
0001e398: a6 f9                 cmp b32 $r15 $r9
0001e39a: f4 0b 07              bra e 0x1e3a1
0001e39d: 7e fb 20 00           lcall 0x20fb
0001e3a1: f4 30 1c            B add $sp 0x1c
0001e3a4: fb 15 48              mpopaddret $r1 0x48
0001e3a7: f9 02              C  mpush $r0
0001e3a9: 3d f4                 clear b8 $r15
0001e3ab: b2 b0                 mov b32 $r0 $r11
0001e3ad: 32 cb                 mov b8 $r11 $r12
0001e3af: 32 ec                 mov b8 $r12 $r14
0001e3b1: 3e e1 e3 01           lbra 0x1e3e1
0001e3b5: 3f d9               B ld b8 $r9 D[$r13]
0001e3b7: b2 de                 mov b32 $r14 $r13
0001e3b9: 10 ff 01              add b8 $r15 $r15 0x1
0001e3bc: 90 dd 0c              add b32 $r13 $r13 0xc
0001e3bf: 26 9a                 cmp b8 $r9 $r10
0001e3c1: f4 1b 20              bra ne 0x1e3e1
0001e3c4: 0a 02                 mov $r10 0x2
0001e3c6: 30 c6 01              cmp b8 $r12 0x1
0001e3c9: f4 0c 1f              bra a 0x1e3e8
0001e3cc: c4 c9 ff              and $r9 $r12 0xff
0001e3cf: 90 99 01              add b32 $r9 $r9 0x1
0001e3d2: bc e9 98              ld b32 $r9 D[$r14+$r9*0x4]
0001e3d5: b3 90 00 11           bra b32 $r9 0x0 e 0x1e3e6
0001e3d9: b2 0a                 mov b32 $r10 $r0
0001e3db: f9 95                 call $r9
0001e3dd: 3e e8 e3 01           lbra 0x1e3e8
0001e3e1: 26 fb               B cmp b8 $r15 $r11
0001e3e3: f4 08 d2              bra b 0x1e3b5
0001e3e6: 0a 01               B mov $r10 0x1
0001e3e8: fb 01               B mpopret $r0
0001e3ea: b2 bf              C  mov b32 $r15 $r11
0001e3ec: b3 a4 00 0a           bra b32 $r10 0x0 ne 0x1e3f6
0001e3f0: f8 02                 exit
0001e3f2: 0a 02                 mov $r10 0x2
0001e3f4: f8 00                 ret
0001e3f6: bc dc b0            B add b32 $r11 $r13 $r12
0001e3f9: b2 fc                 mov b32 $r12 $r15
0001e3fb: 7e ff 20 00           lcall 0x20ff
0001e3ff: 33 a0 00 06           bra b8 $r10 0x0 e 0x1e405
0001e403: f8 02                 exit
0001e405: f8 00               B ret
0001e407: b2 bf              C  mov b32 $r15 $r11
0001e409: b3 a4 00 0a           bra b32 $r10 0x0 ne 0x1e413
0001e40d: f8 02                 exit
0001e40f: 0a 02                 mov $r10 0x2
0001e411: f8 00                 ret
0001e413: bc dc b0            B add b32 $r11 $r13 $r12
0001e416: b2 fc                 mov b32 $r12 $r15
0001e418: 7e 0d 21 00           lcall 0x210d
0001e41c: 33 a0 00 06           bra b8 $r10 0x0 e 0x1e422
0001e420: f8 02                 exit
0001e422: f8 00               B ret
0001e424: f4 30 f8           C  add $sp -0x8
0001e427: f9 82                 mpush $r8
0001e429: b2 a1                 mov b32 $r1 $r10
0001e42b: b2 d2                 mov b32 $r2 $r13
0001e42d: b2 e0                 mov b32 $r0 $r14
0001e42f: b4 30 0e              ld b32 $r3 D[$sp+0x38]
0001e432: b4 70 10              ld b32 $r7 D[$sp+0x40]
0001e435: bf c6                 ld b32 $r6 D[$r12]
0001e437: b3 a9 00 35 01        bra b32 $r10 0x0 e 0x1e56c
0001e43c: 98 cc 01              ld b32 $r12 D[$r12+0x4]
0001e43f: a6 ce                 cmp b32 $r12 $r14
0001e441: f4 08 0b              bra b 0x1e44c
0001e444: b4 90 0d              ld b32 $r9 D[$sp+0x34]
0001e447: a6 c9                 cmp b32 $r12 $r9
0001e449: f4 18 0b              bra ae 0x1e454
0001e44c: f8 02               B exit
0001e44e: 0a 2f                 mov $r10 0x2f
0001e450: 3e 69 e5 01           lbra 0x1e569
0001e454: 20 ab               B st b8 D[$r10] $r11
0001e456: 34 f0 3c              ld b8 $r15 D[$sp+0x3c]
0001e459: b2 3b                 mov b32 $r11 $r3
0001e45b: b2 ec                 mov b32 $r12 $r14
0001e45d: 35 af 02              st b8 D[$r10+0x2] $r15
0001e460: b2 6a                 mov b32 $r10 $r6
0001e462: 7e 0d 21 00           lcall 0x210d
0001e466: 33 ad 00 be 00        bra b8 $r10 0x0 ne 0x1e524
0001e46b: bc 30 30              add b32 $r3 $r3 $r0
0001e46e: b2 1a                 mov b32 $r10 $r1
0001e470: b0 31 09              st b32 D[$sp+0x24] $r3
0001e473: b2 6b                 mov b32 $r11 $r6
0001e475: f9 25                 call $r2
0001e477: 33 ad 00 ad 00        bra b8 $r10 0x0 ne 0x1e524
0001e47c: 3f 19                 ld b8 $r9 D[$r1]
0001e47e: 33 90 02 11           bra b8 $r9 0x2 e 0x1e48f
0001e482: 33 90 03 1a           bra b8 $r9 0x3 e 0x1e49c
0001e486: 33 9d 01 ee 00        bra b8 $r9 0x1 ne 0x1e574
0001e48b: 3e 96 e4 01           lbra 0x1e496
0001e48f: 4b ff 00            B mov $r11 0xff
0001e492: 3e 9f e4 01           lbra 0x1e49f
0001e496: 0b 20               B mov $r11 0x20
0001e498: 3e 9f e4 01           lbra 0x1e49f
0001e49c: 4b 00 02            B mov $r11 0x200
0001e49f: e4 b9 ff ff         B and $r9 $r11 0xffff
0001e4a3: 60 7b                 st b16 D[$r7] $r11
0001e4a5: 92 99 01              sub b32 $r9 $r9 0x1
0001e4a8: 7d f4                 clear b16 $r15
0001e4aa: b6 95 05              shr b32 $r9 0x5
0001e4ad: bd d4                 clear b32 $r13
0001e4af: 50 9e 01              add b16 $r14 $r9 0x1
0001e4b2: 75 7e 01              st b16 D[$r7+0x2] $r14
0001e4b5: 3e c6 e4 01           lbra 0x1e4c6
0001e4b9: e4 f9 ff ff         B and $r9 $r15 0xffff
0001e4bd: 50 ff 01              add b16 $r15 $r15 0x1
0001e4c0: 90 99 01              add b32 $r9 $r9 0x1
0001e4c3: bc 7d 99              st b32 D[$r7+$r9*0x4] $r13
0001e4c6: 66 fe               B cmp b16 $r15 $r14
0001e4c8: f4 08 f1              bra b 0x1e4b9
0001e4cb: b2 7a                 mov b32 $r10 $r7
0001e4cd: 90 6c 08              add b32 $r12 $r6 0x8
0001e4d0: 7e 90 e1 01           lcall 0x1e190
0001e4d4: 33 a4 00 50           bra b8 $r10 0x0 ne 0x1e524
0001e4d8: 90 19 0c              add b32 $r9 $r1 0xc
0001e4db: 3d 54                 clear b8 $r5
0001e4dd: b0 91 0a              st b32 D[$sp+0x28] $r9
0001e4e0: 3e 59 e5 01           lbra 0x1e559
0001e4e4: 90 f9 01            B add b32 $r9 $r15 0x1
0001e4e7: 54 f8 05              shl b16 $r8 $r15 0x5
0001e4ea: bc 79 28              ld b32 $r2 D[$r7+$r9*0x4]
0001e4ed: 3d 34                 clear b8 $r3
0001e4ef: 3e 52 e5 01           lbra 0x1e552
0001e4f3: c4 29 01            B and $r9 $r2 0x1
0001e4f6: f4 0b 56              bra e 0x1e54c
0001e4f9: b4 b0 0d              ld b32 $r11 D[$sp+0x34]
0001e4fc: c4 39 ff              and $r9 $r3 0xff
0001e4ff: 7c 89 00              add b16 $r0 $r8 $r9
0001e502: e4 0a ff ff           and $r10 $r0 0xffff
0001e506: 7e da 1f 00           lcall 0x1fda
0001e50a: b4 f0 09              ld b32 $r15 D[$sp+0x24]
0001e50d: b4 c0 0d              ld b32 $r12 D[$sp+0x34]
0001e510: e4 09 ff ff           and $r9 $r0 0xffff
0001e514: 94 94 02              shl b32 $r4 $r9 0x2
0001e517: bc af b0              add b32 $r11 $r10 $r15
0001e51a: b2 6a                 mov b32 $r10 $r6
0001e51c: 7e 0d 21 00           lcall 0x210d
0001e520: 33 a0 00 0a           bra b8 $r10 0x0 e 0x1e52a
0001e524: f8 02               B exit
0001e526: 3e 69 e5 01           lbra 0x1e569
0001e52a: 75 60 01            B st b16 D[$r6+0x2] $r0
0001e52d: 98 1b 02              ld b32 $r11 D[$r1+0x8]
0001e530: b4 90 0c              ld b32 $r9 D[$sp+0x30]
0001e533: b2 1a                 mov b32 $r10 $r1
0001e535: b2 6c                 mov b32 $r12 $r6
0001e537: bc b4 b0              add b32 $r11 $r11 $r4
0001e53a: f9 95                 call $r9
0001e53c: 33 a4 00 2d           bra b8 $r10 0x0 ne 0x1e569
0001e540: 98 19 02              ld b32 $r9 D[$r1+0x8]
0001e543: bc 94 90              add b32 $r9 $r9 $r4
0001e546: bf 99                 ld b32 $r9 D[$r9]
0001e548: b3 90 00 2c           bra b32 $r9 0x0 e 0x1e574
0001e54c: 10 33 01            B add b8 $r3 $r3 0x1
0001e54f: b6 25 01              shr b32 $r2 0x1
0001e552: b3 24 00 a1         B bra b32 $r2 0x0 ne 0x1e4f3
0001e556: 10 55 01              add b8 $r5 $r5 0x1
0001e559: b4 f0 0a            B ld b32 $r15 D[$sp+0x28]
0001e55c: 58 f9 01              ld b16 $r9 D[$r15+0x2]
0001e55f: c4 5f ff              and $r15 $r5 0xff
0001e562: 66 9f                 cmp b16 $r9 $r15
0001e564: f4 0c 80              bra a 0x1e4e4
0001e567: 3d a4                 clear b8 $r10
0001e569: fb 85 08            B mpopaddret $r8 0x8
0001e56c: f8 02               B exit
0001e56e: 0a 02                 mov $r10 0x2
0001e570: 3e 69 e5 01           lbra 0x1e569
0001e574: f8 02               B exit
0001e576: 0a 35                 mov $r10 0x35
0001e578: 3e 69 e5 01           lbra 0x1e569
0001e700: f9 32              C  mpush $r3
0001e702: 3f af                 ld b8 $r15 D[$r10]
0001e704: 3f b9                 ld b8 $r9 D[$r11]
0001e706: b2 a0                 mov b32 $r0 $r10
0001e708: b2 b1                 mov b32 $r1 $r11
0001e70a: 26 f9                 cmp b8 $r15 $r9
0001e70c: f5 1b 1d 01           bra ne 0x1e829
0001e710: 18 a9 03              ld b8 $r9 D[$r10+0x3]
0001e713: 90 a3 0c              add b32 $r3 $r10 0xc
0001e716: 33 9d 00 ad 00        bra b8 $r9 0x0 ne 0x1e7c3
0001e71b: 33 f0 02 11           bra b8 $r15 0x2 e 0x1e72c
0001e71f: 33 f0 03 1a           bra b8 $r15 0x3 e 0x1e739
0001e723: 33 fd 01 06 01        bra b8 $r15 0x1 ne 0x1e829
0001e728: 3e 33 e7 01           lbra 0x1e733
0001e72c: 42 ff 00            B mov $r2 0xff
0001e72f: 3e 3c e7 01           lbra 0x1e73c
0001e733: 02 20               B mov $r2 0x20
0001e735: 3e 3c e7 01           lbra 0x1e73c
0001e739: 42 00 02            B mov $r2 0x200
0001e73c: 18 19 02            B ld b8 $r9 D[$r1+0x2]
0001e73f: 35 09 01              st b8 D[$r0+0x1] $r9
0001e742: 58 19 02              ld b16 $r9 D[$r1+0x4]
0001e745: 75 09 02              st b16 D[$r0+0x4] $r9
0001e748: 18 19 01              ld b8 $r9 D[$r1+0x1]
0001e74b: 58 0b 02              ld b16 $r11 D[$r0+0x4]
0001e74e: 35 09 06              st b8 D[$r0+0x6] $r9
0001e751: 66 b2                 cmp b16 $r11 $r2
0001e753: f4 0d 0b              bra be 0x1e75e
0001e756: f8 02                 exit
0001e758: 0a 2f                 mov $r10 0x2f
0001e75a: 3e 27 e8 01           lbra 0x1e827
0001e75e: 73 b0 00 20         B bra b16 $r11 0x0 e 0x1e77e
0001e762: 18 0a 02              ld b8 $r10 D[$r0+0x2]
0001e765: f0 b3 00              sethi $r11 0x0
0001e768: b6 b4 02              shl b32 $r11 0x2
0001e76b: 7e f8 34 00           lcall 0x34f8
0001e76f: b5 0a 02              st b32 D[$r0+0x8] $r10
0001e772: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x1e77e
0001e776: f8 02                 exit
0001e778: 0a 05                 mov $r10 0x5
0001e77a: 3e 27 e8 01           lbra 0x1e827
0001e77e: e4 29 ff ff         B and $r9 $r2 0xffff
0001e782: 75 02 06              st b16 D[$r0+0xc] $r2
0001e785: 92 99 01              sub b32 $r9 $r9 0x1
0001e788: 7d f4                 clear b16 $r15
0001e78a: b6 95 05              shr b32 $r9 0x5
0001e78d: bd d4                 clear b32 $r13
0001e78f: 50 9e 01              add b16 $r14 $r9 0x1
0001e792: 75 0e 07              st b16 D[$r0+0xe] $r14
0001e795: 3e a6 e7 01           lbra 0x1e7a6
0001e799: e4 f9 ff ff         B and $r9 $r15 0xffff
0001e79d: 50 ff 01              add b16 $r15 $r15 0x1
0001e7a0: 90 99 01              add b32 $r9 $r9 0x1
0001e7a3: bc 3d 99              st b32 D[$r3+$r9*0x4] $r13
0001e7a6: 66 fe               B cmp b16 $r15 $r14
0001e7a8: f4 08 f1              bra b 0x1e799
0001e7ab: b2 3a                 mov b32 $r10 $r3
0001e7ad: 72 2b                 mov b16 $r11 $r2
0001e7af: 90 1c 08              add b32 $r12 $r1 0x8
0001e7b2: 7e 90 e1 01           lcall 0x1e190
0001e7b6: 33 a4 00 71           bra b8 $r10 0x0 ne 0x1e827
0001e7ba: 09 01                 mov $r9 0x1
0001e7bc: 35 09 03              st b8 D[$r0+0x3] $r9
0001e7bf: 3e 27 e8 01           lbra 0x1e827
0001e7c3: 18 af 01            B ld b8 $r15 D[$r10+0x1]
0001e7c6: 18 b9 02              ld b8 $r9 D[$r11+0x2]
0001e7c9: 26 f9                 cmp b8 $r15 $r9
0001e7cb: f4 1b 4c              bra ne 0x1e817
0001e7ce: 58 af 02              ld b16 $r15 D[$r10+0x4]
0001e7d1: 58 b9 02              ld b16 $r9 D[$r11+0x4]
0001e7d4: 66 f9                 cmp b16 $r15 $r9
0001e7d6: f4 1b 41              bra ne 0x1e817
0001e7d9: 18 af 06              ld b8 $r15 D[$r10+0x6]
0001e7dc: 18 b9 01              ld b8 $r9 D[$r11+0x1]
0001e7df: 26 f9                 cmp b8 $r15 $r9
0001e7e1: f4 1b 36              bra ne 0x1e817
0001e7e4: 58 aa 07              ld b16 $r10 D[$r10+0xe]
0001e7e7: 3d c4                 clear b8 $r12
0001e7e9: 3e 1d e8 01           lbra 0x1e81d
0001e7ed: 18 19 06            B ld b8 $r9 D[$r1+0x6]
0001e7f0: 90 ef 02              add b32 $r15 $r14 0x2
0001e7f3: 10 cc 01              add b8 $r12 $r12 0x1
0001e7f6: bc 1f d8              ld b32 $r13 D[$r1+$r15*0x4]
0001e7f9: c7 99 01              extr $r9 $r9 0x1:0x1
0001e7fc: 90 ef 01              add b32 $r15 $r14 0x1
0001e7ff: bc 3f f8              ld b32 $r15 D[$r3+$r15*0x4]
0001e802: b3 94 00 0d           bra b32 $r9 0x0 ne 0x1e80f
0001e806: a6 fd                 cmp b32 $r15 $r13
0001e808: f4 0b 15              bra e 0x1e81d
0001e80b: 3e 17 e8 01           lbra 0x1e817
0001e80f: ff df 94            B and $r9 $r13 $r15
0001e812: a6 9d                 cmp b32 $r9 $r13
0001e814: f4 0b 09              bra e 0x1e81d
0001e817: f8 02               B exit
0001e819: 3e 25 e8 01           lbra 0x1e825
0001e81d: c4 ce ff            B and $r14 $r12 0xff
0001e820: 66 ae                 cmp b16 $r10 $r14
0001e822: f4 0c cb              bra a 0x1e7ed
0001e825: 3d a4               B clear b8 $r10
0001e827: fb 31               B mpopret $r3
0001e829: f8 02               B exit
0001e82b: 0a 35                 mov $r10 0x35
0001e82d: 3e 27 e8 01           lbra 0x1e827
0001e831: 18 aa 02           C  ld b8 $r10 D[$r10+0x2]
0001e834: 20 ba                 st b8 D[$r11] $r10
0001e836: 90 ba 04              add b32 $r10 $r11 0x4
0001e839: 7e d8 1d 00           lcall 0x1dd8
0001e83d: 3d a4                 clear b8 $r10
0001e83f: f8 00                 ret
0001e841: f9 12              C  mpush $r1
0001e843: bf be                 ld b32 $r14 D[$r11]
0001e845: b2 b1                 mov b32 $r1 $r11
0001e847: b2 d0                 mov b32 $r0 $r13
0001e849: b2 cb                 mov b32 $r11 $r12
0001e84b: b3 e4 00 2b           bra b32 $r14 0x0 ne 0x1e876
0001e84f: 18 aa 02              ld b8 $r10 D[$r10+0x2]
0001e852: 7e f8 34 00           lcall 0x34f8
0001e856: a0 1a                 st b32 D[$r1] $r10
0001e858: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x1e864
0001e85c: f8 02                 exit
0001e85e: 0a 05                 mov $r10 0x5
0001e860: 3e 9e e8 01           lbra 0x1e89e
0001e864: 3f 09               B ld b8 $r9 D[$r0]
0001e866: 35 a9 02              st b8 D[$r10+0x2] $r9
0001e869: bf 19                 ld b32 $r9 D[$r1]
0001e86b: 58 00 01              ld b16 $r0 D[$r0+0x2]
0001e86e: 3d a4                 clear b8 $r10
0001e870: 60 90                 st b16 D[$r9] $r0
0001e872: 3e 9e e8 01           lbra 0x1e89e
0001e876: 18 ef 02            B ld b8 $r15 D[$r14+0x2]
0001e879: 3f d9                 ld b8 $r9 D[$r13]
0001e87b: 26 f9                 cmp b8 $r15 $r9
0001e87d: f4 0b 0b              bra e 0x1e888
0001e880: f8 02                 exit
0001e882: 0a ff                 mov $r10 -0x1
0001e884: 3e 9c e8 01           lbra 0x1e89c
0001e888: 7f ef               B ld b16 $r15 D[$r14]
0001e88a: 58 d9 01              ld b16 $r9 D[$r13+0x2]
0001e88d: 66 f9                 cmp b16 $r15 $r9
0001e88f: f4 1b 09              bra ne 0x1e898
0001e892: 3d a4                 clear b8 $r10
0001e894: 3e 9e e8 01           lbra 0x1e89e
0001e898: f8 02               B exit
0001e89a: 0a 02                 mov $r10 0x2
0001e89c: f8 02               B exit
0001e89e: fb 11               B mpopret $r1
00026cef: f9 22                 mpush $r2
00026cf1: b2 a1                 mov b32 $r1 $r10
00026cf3: b2 b2                 mov b32 $r2 $r11
00026cf5: 7e 00 e7 01           lcall 0x1e700
00026cf9: 33 a0 00 0a           bra b8 $r10 0x0 e 0x26d03
00026cfd: f8 02                 exit
00026cff: 3e 49 6d 02           lbra 0x26d49
00026d03: 18 29 18            B ld b8 $r9 D[$r2+0x18]
00026d06: 35 19 2c              st b8 D[$r1+0x2c] $r9
00026d09: 98 29 04              ld b32 $r9 D[$r2+0x10]
00026d0c: 18 1a 2c              ld b8 $r10 D[$r1+0x2c]
00026d0f: b5 19 08              st b32 D[$r1+0x20] $r9
00026d12: 98 20 05              ld b32 $r0 D[$r2+0x14]
00026d15: b2 9b                 mov b32 $r11 $r9
00026d17: f0 a4 ff              and $r10 0xff
00026d1a: 92 aa 01              sub b32 $r10 $r10 0x1
00026d1d: b5 10 09              st b32 D[$r1+0x24] $r0
00026d20: 7e da 1f 00           lcall 0x1fda
00026d24: bc a0 a0              add b32 $r10 $r10 $r0
00026d27: b5 1a 0a              st b32 D[$r1+0x28] $r10
00026d2a: 58 29 0d              ld b16 $r9 D[$r2+0x1a]
00026d2d: 0b 20                 mov $r11 0x20
00026d2f: 90 1a 14              add b32 $r10 $r1 0x14
00026d32: 90 2c 0c              add b32 $r12 $r2 0xc
00026d35: 75 19 17              st b16 D[$r1+0x2e] $r9
00026d38: 09 01                 mov $r9 0x1
00026d3a: 75 19 0b              st b16 D[$r1+0x16] $r9
00026d3d: bd 94                 clear b32 $r9
00026d3f: 75 1b 0a              st b16 D[$r1+0x14] $r11
00026d42: b5 19 06              st b32 D[$r1+0x18] $r9
00026d45: 7e 90 e1 01           lcall 0x1e190
00026d49: fb 21               B mpopret $r2
00026d4b: b3 a0 00 1e        C  bra b32 $r10 0x0 e 0x26d69
00026d4f: b3 b0 00 1a           bra b32 $r11 0x0 e 0x26d69
00026d53: b3 c0 00 16           bra b32 $r12 0x0 e 0x26d69
00026d57: 18 aa 04              ld b8 $r10 D[$r10+0x4]
00026d5a: 20 ba                 st b8 D[$r11] $r10
00026d5c: 33 d0 00 09           bra b8 $r13 0x0 e 0x26d65
00026d60: 3d 94                 clear b8 $r9
00026d62: 35 b9 05              st b8 D[$r11+0x5] $r9
00026d65: 3d a4               B clear b8 $r10
00026d67: f8 00                 ret
00026d69: 0a 02               B mov $r10 0x2
00026d6b: f8 00                 ret
00026d6d: 18 af 02           C  ld b8 $r15 D[$r10+0x2]
00026d70: 30 f6 06              cmp b8 $r15 0x6
00026d73: f4 0c 0e              bra a 0x26d81
00026d76: 09 01                 mov $r9 0x1
00026d78: bb 9f 04              shl b32 $r9 $r15
00026d7b: f0 94 68              and $r9 0x68
00026d7e: f4 1b 09              bra ne 0x26d87
00026d81: 0a 01               B mov $r10 0x1
00026d83: 3e 8f 6d 02           lbra 0x26d8f
00026d87: 7e 93 6d 02         B lcall 0x26d93
00026d8b: 33 a0 00 06           bra b8 $r10 0x0 e 0x26d91
00026d8f: f8 02               B exit
00026d91: f8 00               B ret
00026d93: b3 a0 00 12        C  bra b32 $r10 0x0 e 0x26da5
00026d97: b3 b0 00 0e           bra b32 $r11 0x0 e 0x26da5
00026d9b: b3 c0 00 0a           bra b32 $r12 0x0 e 0x26da5
00026d9f: 7e 4b 6d 02           lcall 0x26d4b
00026da3: f8 00                 ret
00026da5: 0a 02               B mov $r10 0x2
00026da7: f8 00                 ret
00026da9: f4 30 f4           C  add $sp -0xc
00026dac: 8f 4c 0e 00           mov $r15 0xe4c
00026db0: f9 32                 mpush $r3
00026db2: bf ff                 ld b32 $r15 D[$r15]
00026db4: fe 49 01              mov $r9 $sp
00026db7: 90 99 18              add b32 $r9 $r9 0x18
00026dba: b2 a2                 mov b32 $r2 $r10
00026dbc: a0 9f                 st b32 D[$r9] $r15
00026dbe: 03 02                 mov $r3 0x2
00026dc0: b3 b9 00 a7 00        bra b32 $r11 0x0 e 0x26e67
00026dc5: 18 a9 04              ld b8 $r9 D[$r10+0x4]
00026dc8: 35 a9 2c              st b8 D[$r10+0x2c] $r9
00026dcb: 18 b9 01              ld b8 $r9 D[$r11+0x1]
00026dce: 35 a9 2d              st b8 D[$r10+0x2d] $r9
00026dd1: 58 b9 01              ld b16 $r9 D[$r11+0x2]
00026dd4: 75 a9 17              st b16 D[$r10+0x2e] $r9
00026dd7: 33 c4 00 0a           bra b8 $r12 0x0 ne 0x26de1
00026ddb: 3d 34                 clear b8 $r3
00026ddd: 3e 67 6e 02           lbra 0x26e67
00026de1: 3f be               B ld b8 $r14 D[$r11]
00026de3: 03 ff                 mov $r3 -0x1
00026de5: 3c e3 90              add b8 $r9 $r14 $r3
00026de8: 30 96 05              cmp b8 $r9 0x5
00026deb: f4 0c 7c              bra a 0x26e67
00026dee: 33 e4 01 0d           bra b8 $r14 0x1 ne 0x26dfb
00026df2: 58 b9 01              ld b16 $r9 D[$r11+0x2]
00026df5: 03 73                 mov $r3 0x73
00026df7: 73 90 00 70           bra b16 $r9 0x0 e 0x26e67
00026dfb: 98 2f 10            B ld b32 $r15 D[$r2+0x40]
00026dfe: bd 94                 clear b32 $r9
00026e00: fe 40 01              mov $r0 $sp
00026e03: b2 2a                 mov b32 $r10 $r2
00026e05: 35 fe 06              st b8 D[$r15+0x6] $r14
00026e08: 90 00 10              add b32 $r0 $r0 0x10
00026e0b: bd b4                 clear b32 $r11
00026e0d: b5 09 01              st b32 D[$r0+0x4] $r9
00026e10: a0 09                 st b32 D[$r0] $r9
00026e12: b2 0c                 mov b32 $r12 $r0
00026e14: 7e 97 8b 02           lcall 0x28b97
00026e18: 32 a3                 mov b8 $r3 $r10
00026e1a: 33 a0 00 0a           bra b8 $r10 0x0 e 0x26e24
00026e1e: f8 02                 exit
00026e20: 3e 67 6e 02           lbra 0x26e67
00026e24: 58 29 05            B ld b16 $r9 D[$r2+0xa]
00026e27: 7f 00                 ld b16 $r0 D[$r0]
00026e29: 58 2a 06              ld b16 $r10 D[$r2+0xc]
00026e2c: 18 2b 05              ld b8 $r11 D[$r2+0x5]
00026e2f: 98 21 10              ld b32 $r1 D[$r2+0x40]
00026e32: fd 09 00              mulu $r0 $r9
00026e35: f0 a3 00              sethi $r10 0x0
00026e38: f0 b4 ff              and $r11 0xff
00026e3b: 7e da 1f 00           lcall 0x1fda
00026e3f: 18 1b 01              ld b8 $r11 D[$r1+0x1]
00026e42: f0 b4 ff              and $r11 0xff
00026e45: 7e da 1f 00           lcall 0x1fda
00026e49: b2 ab                 mov b32 $r11 $r10
00026e4b: b2 0a                 mov b32 $r10 $r0
00026e4d: 7e 5e 1f 00           lcall 0x1f5e
00026e51: 75 1a 04              st b16 D[$r1+0x8] $r10
00026e54: 18 29 2a              ld b8 $r9 D[$r2+0x2a]
00026e57: 33 94 00 10           bra b8 $r9 0x0 ne 0x26e67
00026e5b: 98 2f 10              ld b32 $r15 D[$r2+0x40]
00026e5e: 58 f9 04              ld b16 $r9 D[$r15+0x8]
00026e61: 76 95 01              shr b16 $r9 0x1
00026e64: 75 f9 04              st b16 D[$r15+0x8] $r9
00026e67: fe 49 01            B mov $r9 $sp
00026e6a: 90 99 18              add b32 $r9 $r9 0x18
00026e6d: bf 9f                 ld b32 $r15 D[$r9]
00026e6f: 89 4c 0e 00           mov $r9 0xe4c
00026e73: bf 99                 ld b32 $r9 D[$r9]
00026e75: 32 3a                 mov b8 $r10 $r3
00026e77: a6 f9                 cmp b32 $r15 $r9
00026e79: f4 0b 07              bra e 0x26e80
00026e7c: 7e fb 20 00           lcall 0x20fb
00026e80: fb 35 0c            B mpopaddret $r3 0xc
00026e83: 3f c9                 ld b8 $r9 D[$r12]
00026e85: 0f 01                 mov $r15 0x1
00026e87: 33 94 03 12           bra b8 $r9 0x3 ne 0x26e99
00026e8b: b2 cd                 mov b32 $r13 $r12
00026e8d: 0c 44                 mov $r12 0x44
00026e8f: 7e 67 6f 02           lcall 0x26f67
00026e93: 32 af                 mov b8 $r15 $r10
00026e95: 33 a0 00 06           bra b8 $r10 0x0 e 0x26e9b
00026e99: f8 02               B exit
00026e9b: 32 fa               B mov b8 $r10 $r15
00026e9d: f8 00                 ret
00026e9f: f9 12              C  mpush $r1
00026ea1: 89 30 1c 00           mov $r9 0x1c30
00026ea5: 98 99 07              ld b32 $r9 D[$r9+0x1c]
00026ea8: 18 df 04              ld b8 $r15 D[$r13+0x4]
00026eab: b2 d0                 mov b32 $r0 $r13
00026ead: b2 b1                 mov b32 $r1 $r11
00026eaf: 98 99 07              ld b32 $r9 D[$r9+0x1c]
00026eb2: bb 9f 05              shr b32 $r9 $r15
00026eb5: f0 94 01              and $r9 0x1
00026eb8: f4 1b 0b              bra ne 0x26ec3
00026ebb: f8 02                 exit
00026ebd: 0a ff                 mov $r10 -0x1
00026ebf: 3e 59 6f 02           lbra 0x26f59
00026ec3: 18 d9 08            B ld b8 $r9 D[$r13+0x8]
00026ec6: 30 96 03              cmp b8 $r9 0x3
00026ec9: f4 0c 11              bra a 0x26eda
00026ecc: 18 d9 05              ld b8 $r9 D[$r13+0x5]
00026ecf: 33 90 00 0b           bra b8 $r9 0x0 e 0x26eda
00026ed3: 58 d9 06              ld b16 $r9 D[$r13+0xc]
00026ed6: 73 94 00 0c           bra b16 $r9 0x0 ne 0x26ee2
00026eda: f8 02               B exit
00026edc: 0a 02                 mov $r10 0x2
00026ede: 3e 59 6f 02           lbra 0x26f59
00026ee2: 7e 41 e8 01         B lcall 0x1e841
00026ee6: 33 a4 00 73           bra b8 $r10 0x0 ne 0x26f59
00026eea: 18 09 04              ld b8 $r9 D[$r0+0x4]
00026eed: bf 1f                 ld b32 $r15 D[$r1]
00026eef: 35 f9 04              st b8 D[$r15+0x4] $r9
00026ef2: 18 09 05              ld b8 $r9 D[$r0+0x5]
00026ef5: 35 f9 05              st b8 D[$r15+0x5] $r9
00026ef8: 18 09 08              ld b8 $r9 D[$r0+0x8]
00026efb: 35 f9 06              st b8 D[$r15+0x6] $r9
00026efe: 58 09 05              ld b16 $r9 D[$r0+0xa]
00026f01: 75 f9 05              st b16 D[$r15+0xa] $r9
00026f04: 58 09 06              ld b16 $r9 D[$r0+0xc]
00026f07: 75 f9 06              st b16 D[$r15+0xc] $r9
00026f0a: 98 09 04              ld b32 $r9 D[$r0+0x10]
00026f0d: b5 f9 05              st b32 D[$r15+0x14] $r9
00026f10: 18 09 20              ld b8 $r9 D[$r0+0x20]
00026f13: 35 f9 07              st b8 D[$r15+0x7] $r9
00026f16: 18 09 21              ld b8 $r9 D[$r0+0x21]
00026f19: 35 f9 08              st b8 D[$r15+0x8] $r9
00026f1c: 18 09 23              ld b8 $r9 D[$r0+0x23]
00026f1f: 35 f9 2a              st b8 D[$r15+0x2a] $r9
00026f22: 58 09 0f              ld b16 $r9 D[$r0+0x1e]
00026f25: 71 96 ff 00           cmp b16 $r9 0xff
00026f29: f4 0d 0e              bra be 0x26f37
00026f2c: 0e ff                 mov $r14 -0x1
00026f2e: 66 9e                 cmp b16 $r9 $r14
00026f30: f4 0b 07              bra e 0x26f37
00026f33: f8 02                 exit
00026f35: 32 e9                 mov b8 $r9 $r14
00026f37: 35 f9 29            B st b8 D[$r15+0x29] $r9
00026f3a: 09 01                 mov $r9 0x1
00026f3c: 75 f9 19              st b16 D[$r15+0x32] $r9
00026f3f: bd 94                 clear b32 $r9
00026f41: 0b 20                 mov $r11 0x20
00026f43: 90 fa 30              add b32 $r10 $r15 0x30
00026f46: 90 0c 24              add b32 $r12 $r0 0x24
00026f49: 75 fb 18              st b16 D[$r15+0x30] $r11
00026f4c: b5 f9 0d              st b32 D[$r15+0x34] $r9
00026f4f: 7e 90 e1 01           lcall 0x1e190
00026f53: 33 a0 00 06           bra b8 $r10 0x0 e 0x26f59
00026f57: f8 02                 exit
00026f59: fb 11               B mpopret $r1
00026f5b: 7e 9f 6e 02        C  lcall 0x26e9f
00026f5f: 33 a0 00 06           bra b8 $r10 0x0 e 0x26f65
00026f63: f8 02                 exit
00026f65: f8 00               B ret
00026f67: f4 30 f8           C  add $sp -0x8
00026f6a: 8f 4c 0e 00           mov $r15 0xe4c
00026f6e: f9 42                 mpush $r4
00026f70: bf ff                 ld b32 $r15 D[$r15]
00026f72: fe 49 01              mov $r9 $sp
00026f75: b2 b1                 mov b32 $r1 $r11
00026f77: 90 99 18              add b32 $r9 $r9 0x18
00026f7a: b2 a4                 mov b32 $r4 $r10
00026f7c: a0 9f                 st b32 D[$r9] $r15
00026f7e: b2 c0                 mov b32 $r0 $r12
00026f80: b2 d2                 mov b32 $r2 $r13
00026f82: bf b3                 ld b32 $r3 D[$r11]
00026f84: 49 22 00              mov $r9 0x22
00026f87: f1 93 00 00           sethi $r9 0x0
00026f8b: f0 94 ff              and $r9 0xff
00026f8e: f1 95 00 01           or $r9 0x100
00026f92: 0b 01                 mov $r11 0x1
00026f94: 3d c4                 clear b8 $r12
00026f96: fe 4a 01              mov $r10 $sp
00026f99: 90 aa 16              add b32 $r10 $r10 0x16
00026f9c: 60 a9                 st b16 D[$r10] $r9
00026f9e: 7e 02 15 00           lcall 0x1502
00026fa2: b2 0c                 mov b32 $r12 $r0
00026fa4: b2 4a                 mov b32 $r10 $r4
00026fa6: b2 1b                 mov b32 $r11 $r1
00026fa8: b2 2d                 mov b32 $r13 $r2
00026faa: 7e 5b 6f 02           lcall 0x26f5b
00026fae: 32 a0                 mov b8 $r0 $r10
00026fb0: 33 ad 00 a7 00        bra b8 $r10 0x0 ne 0x27057
00026fb5: b0 36 00              cmp b32 $r3 0x0
00026fb8: f0 9c 0b              xbit $r9 $flags z
00026fbb: bf 11                 ld b32 $r1 D[$r1]
00026fbd: 32 93                 mov b8 $r3 $r9
00026fbf: 33 90 00 40           bra b8 $r9 0x0 e 0x26fff
00026fc3: 98 19 10              ld b32 $r9 D[$r1+0x40]
00026fc6: b3 94 00 1c           bra b32 $r9 0x0 ne 0x26fe2
00026fca: 18 4a 02              ld b8 $r10 D[$r4+0x2]
00026fcd: 0b 0e                 mov $r11 0xe
00026fcf: 7e f8 34 00           lcall 0x34f8
00026fd3: b5 1a 10              st b32 D[$r1+0x40] $r10
00026fd6: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x26fe2
00026fda: f8 02                 exit
00026fdc: 00 05                 mov $r0 0x5
00026fde: 3e 5f 70 02           lbra 0x2705f
00026fe2: 09 01               B mov $r9 0x1
00026fe4: b2 1a                 mov b32 $r10 $r1
00026fe6: 35 19 28              st b8 D[$r1+0x28] $r9
00026fe9: 7e 62 72 02           lcall 0x27262
00026fed: 32 a0                 mov b8 $r0 $r10
00026fef: 33 a4 00 68           bra b8 $r10 0x0 ne 0x27057
00026ff3: 98 10 10              ld b32 $r0 D[$r1+0x40]
00026ff6: b2 1a                 mov b32 $r10 $r1
00026ff8: 7e 89 89 02           lcall 0x28989
00026ffc: 35 0a 01              st b8 D[$r0+0x1] $r10
00026fff: 18 2b 06            B ld b8 $r11 D[$r2+0x6]
00027002: 80 30 1c 00           mov $r0 0x1c30
00027006: 98 0a 06              ld b32 $r10 D[$r0+0x18]
00027009: f0 b4 ff              and $r11 0xff
0002700c: 7e da 25 00           lcall 0x25da
00027010: b5 1a 0e              st b32 D[$r1+0x38] $r10
00027013: b3 a0 00 4a           bra b32 $r10 0x0 e 0x2705d
00027017: 18 2b 07              ld b8 $r11 D[$r2+0x7]
0002701a: 09 ff                 mov $r9 -0x1
0002701c: 26 b9                 cmp b8 $r11 $r9
0002701e: f4 0b 14              bra e 0x27032
00027021: 98 0a 06              ld b32 $r10 D[$r0+0x18]
00027024: f0 b4 ff              and $r11 0xff
00027027: 7e da 25 00           lcall 0x25da
0002702b: b5 1a 0f              st b32 D[$r1+0x3c] $r10
0002702e: b3 a0 00 2f           bra b32 $r10 0x0 e 0x2705d
000331db: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
000331de: 33 90 07 19           bra b8 $r9 0x7 e 0x331f7
000331e2: 33 90 08 1c           bra b8 $r9 0x8 e 0x331fe
000331e6: 33 90 05 0a           bra b8 $r9 0x5 e 0x331f0
000331ea: bd a4                 clear b32 $r10
000331ec: 3e 05 32 03           lbra 0x33205
000331f0: 90 aa 04            B add b32 $r10 $r10 0x4
000331f3: 3e 01 32 03           lbra 0x33201
000331f7: 90 aa 10            B add b32 $r10 $r10 0x10
000331fa: 3e 01 32 03           lbra 0x33201
000331fe: 90 aa 14            B add b32 $r10 $r10 0x14
00033201: b3 a4 00 06         B bra b32 $r10 0x0 ne 0x33207
00033205: f8 02               B exit
00033207: f8 00               B ret
00033209: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
0003320c: 33 90 07 19           bra b8 $r9 0x7 e 0x33225
00033210: 33 90 08 1c           bra b8 $r9 0x8 e 0x3322c
00033214: 33 90 05 0a           bra b8 $r9 0x5 e 0x3321e
00033218: bd a4                 clear b32 $r10
0003321a: 3e 33 32 03           lbra 0x33233
0003321e: 90 aa 14            B add b32 $r10 $r10 0x14
00033221: 3e 2f 32 03           lbra 0x3322f
00033225: 90 aa 20            B add b32 $r10 $r10 0x20
00033228: 3e 2f 32 03           lbra 0x3322f
0003322c: 90 aa 28            B add b32 $r10 $r10 0x28
0003322f: b3 a4 00 06         B bra b32 $r10 0x0 ne 0x33235
00033233: f8 02               B exit
00033235: f8 00               B ret
00033237: f9 12              C  mpush $r1
00033239: 32 b0                 mov b8 $r0 $r11
0003323b: b2 c1                 mov b32 $r1 $r12
0003323d: 7e db 31 03           lcall 0x331db
00033241: b2 a9                 mov b32 $r9 $r10
00033243: 0a 02                 mov $r10 0x2
00033245: b3 90 00 11           bra b32 $r9 0x0 e 0x33256
00033249: 0a 01                 mov $r10 0x1
0003324b: 33 04 00 0b           bra b8 $r0 0x0 ne 0x33256
0003324f: 98 99 03              ld b32 $r9 D[$r9+0xc]
00033252: 3d a4                 clear b8 $r10
00033254: a0 19                 st b32 D[$r1] $r9
00033256: fb 11               B mpopret $r1
00033258: f9 02              C  mpush $r0
0003325a: 18 af 02              ld b8 $r15 D[$r10+0x2]
0003325d: f4 30 fc              add $sp -0x4
00033260: b4 00 03              ld b32 $r0 D[$sp+0xc]
00033263: 33 f0 07 0e           bra b8 $r15 0x7 e 0x33271
00033267: 09 01                 mov $r9 0x1
00033269: 33 f4 08 20           bra b8 $r15 0x8 ne 0x33289
0003326d: 3e 7c 32 03           lbra 0x3327c
00033271: b0 01 00            B st b32 D[$sp] $r0
00033274: 7e 6b 33 03           lcall 0x3336b
00033278: 3e 83 32 03           lbra 0x33283
0003327c: b0 01 00            B st b32 D[$sp] $r0
0003327f: 7e 8f 33 03           lcall 0x3338f
00033283: 32 a9               B mov b8 $r9 $r10
00033285: 33 a0 00 06           bra b8 $r10 0x0 e 0x3328b
00033289: f8 02               B exit
0003328b: 32 9a               B mov b8 $r10 $r9
0003328d: f4 30 04              add $sp 0x4
00033290: fb 01                 mpopret $r0
00033292: f9 42              C  mpush $r4
00033294: 89 30 1c 00           mov $r9 0x1c30
00033298: b2 a1                 mov b32 $r1 $r10
0003329a: 98 9a 08              ld b32 $r10 D[$r9+0x20]
0003329d: f0 d4 ff              and $r13 0xff
000332a0: 34 40 18              ld b8 $r4 D[$sp+0x18]
000332a3: 72 db                 mov b16 $r11 $r13
000332a5: b4 20 08              ld b32 $r2 D[$sp+0x20]
000332a8: 7e da 25 00           lcall 0x25da
000332ac: b2 a0                 mov b32 $r0 $r10
000332ae: b2 1a                 mov b32 $r10 $r1
000332b0: 7e 09 32 03           lcall 0x33209
000332b4: b2 a3                 mov b32 $r3 $r10
000332b6: b2 1a                 mov b32 $r10 $r1
000332b8: 7e db 31 03           lcall 0x331db
000332bc: b3 04 00 0c           bra b32 $r0 0x0 ne 0x332c8
000332c0: f8 02                 exit
000332c2: 0a 14                 mov $r10 0x14
000332c4: 3e 44 33 03           lbra 0x33344
000332c8: 18 09 3f            B ld b8 $r9 D[$r0+0x3f]
000332cb: 0f ff                 mov $r15 -0x1
000332cd: 33 90 00 07           bra b8 $r9 0x0 e 0x332d4
000332d1: 18 0f 3e              ld b8 $r15 D[$r0+0x3e]
000332d4: b3 a0 00 6e         B bra b32 $r10 0x0 e 0x33342
000332d8: b3 30 00 6a           bra b32 $r3 0x0 e 0x33342
000332dc: 09 ff                 mov $r9 -0x1
000332de: 26 f9                 cmp b8 $r15 $r9
000332e0: f4 1b 09              bra ne 0x332e9
000332e3: f8 02                 exit
000332e5: 3e 42 33 03           lbra 0x33342
000332e9: 34 90 1c            B ld b8 $r9 D[$sp+0x1c]
000332ec: f0 f4 ff              and $r15 0xff
000332ef: 33 90 00 16           bra b8 $r9 0x0 e 0x33305
000332f3: 94 f9 03              shl b32 $r9 $r15 0x3
000332f6: bc 39 90              add b32 $r9 $r3 $r9
000332f9: 98 9f 01              ld b32 $r15 D[$r9+0x4]
000332fc: b5 2f 01              st b32 D[$r2+0x4] $r15
000332ff: 7f 99                 ld b16 $r9 D[$r9]
00033301: 3e 14 33 03           lbra 0x33314
00033305: 98 a9 03            B ld b32 $r9 D[$r10+0xc]
00033308: b5 29 01              st b32 D[$r2+0x4] $r9
0003330b: bc ff 90              add b32 $r9 $r15 $r15
0003330e: bc a9 90              add b32 $r9 $r10 $r9
00033311: 58 99 01              ld b16 $r9 D[$r9+0x2]
00033314: 60 29               B st b16 D[$r2] $r9
00033316: 33 44 00 0a           bra b8 $r4 0x0 ne 0x33320
0003331a: 3d a4                 clear b8 $r10
0003331c: 3e 44 33 03           lbra 0x33344
00033320: 18 19 02            B ld b8 $r9 D[$r1+0x2]
00033323: 33 90 07 0a           bra b8 $r9 0x7 e 0x3332d
00033327: 0a 01                 mov $r10 0x1
00033329: 33 94 08 13           bra b8 $r9 0x8 ne 0x3333c
0003332d: b2 1a               B mov b32 $r10 $r1
0003332f: 32 4b                 mov b8 $r11 $r4
00033331: 90 2c 04              add b32 $r12 $r2 0x4
00033334: 7e 46 33 03           lcall 0x33346
00033338: 33 a0 00 0c           bra b8 $r10 0x0 e 0x33344
0003333c: f8 02               B exit
0003333e: 3e 44 33 03           lbra 0x33344
00033342: 0a 02               B mov $r10 0x2
00033344: fb 41               B mpopret $r4
00035ee7: f4 30 e8           C  add $sp -0x18
00035eea: 8f 4c 0e 00           mov $r15 0xe4c
00035eee: f9 82                 mpush $r8
00035ef0: bf ff                 ld b32 $r15 D[$r15]
00035ef2: fe 49 01              mov $r9 $sp
00035ef5: 90 99 38              add b32 $r9 $r9 0x38
00035ef8: b2 c2                 mov b32 $r2 $r12
00035efa: b2 d0                 mov b32 $r0 $r13
00035efc: 32 e3                 mov b8 $r3 $r14
00035efe: b2 a5                 mov b32 $r5 $r10
00035f00: a0 9f                 st b32 D[$r9] $r15
00035f02: 34 60 40              ld b8 $r6 D[$sp+0x40]
00035f05: 7e 09 32 03           lcall 0x33209
00035f09: b0 a1 09              st b32 D[$sp+0x24] $r10
00035f0c: b2 5a                 mov b32 $r10 $r5
00035f0e: 7e db 31 03           lcall 0x331db
00035f12: b2 a4                 mov b32 $r4 $r10
00035f14: b3 a9 00 c3 01        bra b32 $r10 0x0 e 0x360d7
00035f19: b4 90 09              ld b32 $r9 D[$sp+0x24]
00035f1c: b3 99 00 bb 01        bra b32 $r9 0x0 e 0x360d7
00035f21: 98 ae 03              ld b32 $r14 D[$r10+0xc]
00035f24: fe 49 01              mov $r9 $sp
00035f27: 90 99 28              add b32 $r9 $r9 0x28
00035f2a: a0 9e                 st b32 D[$r9] $r14
00035f2c: 34 90 44              ld b8 $r9 D[$sp+0x44]
00035f2f: 33 99 00 c1 00        bra b8 $r9 0x0 e 0x35ff0
00035f34: b3 29 00 57 01        bra b32 $r2 0x0 e 0x3608b
00035f39: 18 29 3f              ld b8 $r9 D[$r2+0x3f]
00035f3c: 26 69                 cmp b8 $r6 $r9
00035f3e: f5 18 65 01           bra ae 0x360a3
00035f42: 18 29 3e              ld b8 $r9 D[$r2+0x3e]
00035f45: 0d ff                 mov $r13 -0x1
00035f47: 26 9d                 cmp b8 $r9 $r13
00035f49: f5 0b 5a 01           bra e 0x360a3
00035f4d: f0 94 ff              and $r9 0xff
00035f50: fe 4e 01              mov $r14 $sp
00035f53: bc 99 90              add b32 $r9 $r9 $r9
00035f56: 90 ee 30              add b32 $r14 $r14 0x30
00035f59: bc a9 90              add b32 $r9 $r10 $r9
00035f5c: 0f 05                 mov $r15 0x5
00035f5e: 20 ef                 st b8 D[$r14] $r15
00035f60: 58 99 01              ld b16 $r9 D[$r9+0x2]
00035f63: 35 ed 01              st b8 D[$r14+0x1] $r13
00035f66: c4 3c ff              and $r12 $r3 0xff
00035f69: f0 93 00              sethi $r9 0x0
00035f6c: b5 e9 01              st b32 D[$r14+0x4] $r9
00035f6f: 33 64 00 17           bra b8 $r6 0x0 ne 0x35f86
00035f73: 98 0f 09              ld b32 $r15 D[$r0+0x24]
00035f76: bc cc 90              add b32 $r9 $r12 $r12
00035f79: bc 9c 90              add b32 $r9 $r9 $r12
00035f7c: bc 99 90              add b32 $r9 $r9 $r9
00035f7f: 3c f9 a8              ld b8 $r10 D[$r15+$r9]
00035f82: 3e a9 5f 03           lbra 0x35fa9
00035f86: 98 0f 0e            B ld b32 $r15 D[$r0+0x38]
00035f89: bc cc 90              add b32 $r9 $r12 $r12
00035f8c: bc 9c 90              add b32 $r9 $r9 $r12
00035f8f: b6 94 02              shl b32 $r9 0x2
00035f92: c4 6e ff              and $r14 $r6 0xff
00035f95: bc f9 f0              add b32 $r15 $r15 $r9
00035f98: bc ee 90              add b32 $r9 $r14 $r14
00035f9b: bc 9e 90              add b32 $r9 $r9 $r14
00035f9e: bc 99 90              add b32 $r9 $r9 $r9
00035fa1: bc f9 f0              add b32 $r15 $r15 $r9
00035fa4: 92 ff 06              sub b32 $r15 $r15 0x6
00035fa7: 3f fa                 ld b8 $r10 D[$r15]
00035fa9: fe 41 01            B mov $r1 $sp
00035fac: fe 4b 01              mov $r11 $sp
00035faf: 90 11 2c              add b32 $r1 $r1 0x2c
00035fb2: 90 bb 30              add b32 $r11 $r11 0x30
00035fb5: 0c 01                 mov $r12 0x1
00035fb7: 0d 02                 mov $r13 0x2
00035fb9: b2 1e                 mov b32 $r14 $r1
00035fbb: 7e 5c 40 02           lcall 0x2405c
00035fbf: 33 a4 00 63           bra b8 $r10 0x0 ne 0x36022
00035fc3: bf 11                 ld b32 $r1 D[$r1]
00035fc5: fe 40 01              mov $r0 $sp
00035fc8: c4 3b ff              and $r11 $r3 0xff
00035fcb: 90 00 28              add b32 $r0 $r0 0x28
00035fce: 8a 9c 22 00           mov $r10 0x229c
00035fd2: a0 01                 st b32 D[$r0] $r1
00035fd4: 7e da 25 00           lcall 0x25da
00035fd8: b3 a9 00 b3 00        bra b32 $r10 0x0 e 0x3608b
00035fdd: 0c 01                 mov $r12 0x1
00035fdf: b2 0b                 mov b32 $r11 $r0
00035fe1: 32 cd                 mov b8 $r13 $r12
00035fe3: 7e cb 39 03           lcall 0x339cb
00035fe7: 33 a4 00 3b           bra b8 $r10 0x0 ne 0x36022
00035feb: bf 00                 ld b32 $r0 D[$r0]
00035fed: b5 40 03              st b32 D[$r4+0xc] $r0
00035ff0: 98 5b 09            B ld b32 $r11 D[$r5+0x24]
00035ff3: b3 b0 00 35           bra b32 $r11 0x0 e 0x36028
00035ff7: fe 40 01              mov $r0 $sp
00035ffa: 90 00 28              add b32 $r0 $r0 0x28
00035ffd: bf 0a                 ld b32 $r10 D[$r0]
00035fff: 7e e7 fe 02           lcall 0x2fee7
00036003: c4 3b ff              and $r11 $r3 0xff
00036006: a0 0a                 st b32 D[$r0] $r10
00036008: 8a 9c 22 00           mov $r10 0x229c
0003600c: 7e da 25 00           lcall 0x25da
00036010: b3 a0 00 7b           bra b32 $r10 0x0 e 0x3608b
00036014: 0c 01                 mov $r12 0x1
00036016: b2 0b                 mov b32 $r11 $r0
00036018: 32 cd                 mov b8 $r13 $r12
0003601a: 7e cb 39 03           lcall 0x339cb
0003601e: 33 a0 00 0a           bra b8 $r10 0x0 e 0x36028
00036022: f8 02               B exit
00036024: 3e d9 60 03           lbra 0x360d9
00036028: 89 30 1c 00         B mov $r9 0x1c30
0003602c: 98 9f 08              ld b32 $r15 D[$r9+0x20]
0003602f: fe 47 01              mov $r7 $sp
00036032: 90 25 60              add b32 $r5 $r2 0x60
00036035: 7d 04                 clear b16 $r0
00036037: 58 f3 02              ld b16 $r3 D[$r15+0x4]
0003603a: bd 14                 clear b32 $r1
0003603c: 08 ff                 mov $r8 -0x1
0003603e: 90 77 28              add b32 $r7 $r7 0x28
00036041: 3e cb 60 03           lbra 0x360cb
00036045: 8f 30 1c 00         B mov $r15 0x1c30
00036049: 98 fa 08              ld b32 $r10 D[$r15+0x20]
0003604c: 98 a9 02              ld b32 $r9 D[$r10+0x8]
0003604f: bc 91 90              add b32 $r9 $r9 $r1
00036052: bf 99                 ld b32 $r9 D[$r9]
00036054: b3 90 00 71           bra b32 $r9 0x0 e 0x360c5
00036058: b3 50 00 29           bra b32 $r5 0x0 e 0x36081
0003605c: 58 29 30              ld b16 $r9 D[$r2+0x60]
0003605f: 66 09                 cmp b16 $r0 $r9
00036061: f4 08 09              bra b 0x3606a
00036064: f8 02                 exit
00036066: 3e c5 60 03           lbra 0x360c5
0003606a: e7 09 45 01         B extr $r9 $r0 0x5:0xf
0003606e: 90 99 19              add b32 $r9 $r9 0x19
00036071: bc 29 98              ld b32 $r9 D[$r2+$r9*0x4]
00036074: c4 0f 1f              and $r15 $r0 0x1f
00036077: bb 9f 05              shr b32 $r9 $r15
0003607a: f0 94 01              and $r9 0x1
0003607d: 33 90 00 48           bra b8 $r9 0x0 e 0x360c5
00036081: 72 0b               B mov b16 $r11 $r0
00036083: 7e da 25 00           lcall 0x25da
00036087: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x36093
0003608b: f8 02               B exit
0003608d: 0a 14                 mov $r10 0x14
0003608f: 3e d9 60 03           lbra 0x360d9
00036093: 18 a9 3f            B ld b8 $r9 D[$r10+0x3f]
00036096: 26 69                 cmp b8 $r6 $r9
00036098: f4 18 0b              bra ae 0x360a3
0003609b: 18 a9 3e              ld b8 $r9 D[$r10+0x3e]
0003609e: 26 98                 cmp b8 $r9 $r8
000360a0: f4 1b 09              bra ne 0x360a9
000360a3: f8 02               B exit
000360a5: 3e d7 60 03           lbra 0x360d7
000360a9: b4 e0 09            B ld b32 $r14 D[$sp+0x24]
000360ac: f0 94 ff              and $r9 0xff
000360af: 94 9f 03              shl b32 $r15 $r9 0x3
000360b2: bc 99 90              add b32 $r9 $r9 $r9
000360b5: bc ef f0              add b32 $r15 $r14 $r15
000360b8: bf 7e                 ld b32 $r14 D[$r7]
000360ba: bc 49 90              add b32 $r9 $r4 $r9
000360bd: b5 fe 01              st b32 D[$r15+0x4] $r14
000360c0: 58 99 01              ld b16 $r9 D[$r9+0x2]
000360c3: 60 f9                 st b16 D[$r15] $r9
000360c5: 50 00 01            B add b16 $r0 $r0 0x1
000360c8: 90 11 04              add b32 $r1 $r1 0x4
000360cb: 66 03               B cmp b16 $r0 $r3
000360cd: f5 08 78 ff           bra b 0x36045
000360d1: 3d a4                 clear b8 $r10
000360d3: 3e d9 60 03           lbra 0x360d9
000360d7: 0a 02               B mov $r10 0x2
000360d9: fe 49 01            B mov $r9 $sp
000360dc: 90 99 38              add b32 $r9 $r9 0x38
000360df: bf 9f                 ld b32 $r15 D[$r9]
000360e1: 89 4c 0e 00           mov $r9 0xe4c
000360e5: bf 99                 ld b32 $r9 D[$r9]
000360e7: a6 f9                 cmp b32 $r15 $r9
000360e9: f4 0b 07              bra e 0x360f0
000360ec: 7e fb 20 00           lcall 0x20fb
000374cb: 18 5e 11              ld b8 $r14 D[$r5+0x11]
000374ce: 18 5a 10              ld b8 $r10 D[$r5+0x10]
000374d1: b2 6b                 mov b32 $r11 $r6
000374d3: 0c 03                 mov $r12 0x3
000374d5: 8d 8c 86 01           mov $r13 0x1868c
000374d9: 7e a7 e3 01           lcall 0x1e3a7
000374dd: 32 a4                 mov b8 $r4 $r10
000374df: 49 8b 00              mov $r9 0x8b
00038099: f9 72              C  mpush $r7
0003809b: 89 98 22 00           mov $r9 0x2298
0003809f: 3d a4                 clear b8 $r10
000380a1: b2 97                 mov b32 $r7 $r9
000380a3: 58 95 04              ld b16 $r5 D[$r9+0x8]
000380a6: 7d 44                 clear b16 $r4
000380a8: bd 34                 clear b32 $r3
000380aa: 06 ff                 mov $r6 -0x1
000380ac: 3e 36 81 03           lbra 0x38136
000380b0: 98 79 03            B ld b32 $r9 D[$r7+0xc]
000380b3: bc 93 90              add b32 $r9 $r9 $r3
000380b6: bf 90                 ld b32 $r0 D[$r9]
000380b8: b3 00 00 78           bra b32 $r0 0x0 e 0x38130
000380bc: 18 09 02              ld b8 $r9 D[$r0+0x2]
000380bf: 33 90 04 71           bra b8 $r9 0x4 e 0x38130
000380c3: 18 0b 0b              ld b8 $r11 D[$r0+0xb]
000380c6: 8a bc 22 00           mov $r10 0x22bc
000380ca: f0 b4 ff              and $r11 0xff
000380cd: 7e da 25 00           lcall 0x25da
000380d1: b2 a2                 mov b32 $r2 $r10
000380d3: b3 a0 00 45           bra b32 $r10 0x0 e 0x38118
000380d7: 90 01 28              add b32 $r1 $r0 0x28
000380da: b2 1b                 mov b32 $r11 $r1
000380dc: 7e b0 81 03           lcall 0x381b0
000380e0: 33 a4 00 4a           bra b8 $r10 0x0 ne 0x3812a
000380e4: 0c 01                 mov $r12 0x1
000380e6: b2 2a                 mov b32 $r10 $r2
000380e8: b2 1b                 mov b32 $r11 $r1
000380ea: 32 cd                 mov b8 $r13 $r12
000380ec: 7e fb 39 03           lcall 0x339fb
000380f0: 33 a4 00 3a           bra b8 $r10 0x0 ne 0x3812a
000380f4: 98 09 1c              ld b32 $r9 D[$r0+0x70]
000380f7: b3 94 00 0a           bra b32 $r9 0x0 ne 0x38101
000380fb: 98 09 0a              ld b32 $r9 D[$r0+0x28]
000380fe: b5 09 1c              st b32 D[$r0+0x70] $r9
00038101: 18 09 0c            B ld b8 $r9 D[$r0+0xc]
00038104: 26 96                 cmp b8 $r9 $r6
00038106: f4 0b 2a              bra e 0x38130
00038109: c4 9b ff              and $r11 $r9 0xff
0003810c: 8a bc 22 00           mov $r10 0x22bc
00038110: 7e da 25 00           lcall 0x25da
00038114: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x38120
00038118: f8 02               B exit
0003811a: 0a 14                 mov $r10 0x14
0003811c: 3e 3c 81 03           lbra 0x3813c
00038120: 0b 01               B mov $r11 0x1
00038122: 7e 84 81 03           lcall 0x38184
00038126: 33 a0 00 0a           bra b8 $r10 0x0 e 0x38130
0003812a: f8 02               B exit
0003812c: 3e 3c 81 03           lbra 0x3813c
00038130: 50 44 01            B add b16 $r4 $r4 0x1
00038133: 90 33 04              add b32 $r3 $r3 0x4
00038136: 66 45               B cmp b16 $r4 $r5
00038138: f5 08 78 ff           bra b 0x380b0
0003813c: fb 71               B mpopret $r7
0003813e: 09 50                 mov $r9 0x50
00038140: f4 30 f4              add $sp -0xc
00038143: b0 91 00              st b32 D[$sp] $r9
00038146: 89 d0 2e 19           mov $r9 0x192ed0
0003814a: b0 91 01              st b32 D[$sp+0x4] $r9
0003814d: bd 94                 clear b32 $r9
0003814f: b2 ab                 mov b32 $r11 $r10
00038151: b0 91 02              st b32 D[$sp+0x8] $r9
00038154: 8a 9c 22 00           mov $r10 0x229c
00038158: bd c4                 clear b32 $r12
0003815a: 0d 10                 mov $r13 0x10
0003815c: 8e c8 7a 03           mov $r14 0x37ac8
00038160: 7e c1 e1 01           lcall 0x1e1c1
00038164: f4 30 0c              add $sp 0xc
00038167: f8 00                 ret
00038169: 3d a4              C  clear b8 $r10
0003816b: f8 00                 ret
0003816d: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
00038170: 33 90 03 08           bra b8 $r9 0x3 e 0x38178
00038174: 3d a4                 clear b8 $r10
00038176: f8 00                 ret
00038178: 7e e4 81 03         B lcall 0x381e4
0003817c: 33 a0 00 06           bra b8 $r10 0x0 e 0x38182
00038180: f8 02                 exit
00038182: f8 00               B ret
00038184: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
00038187: 33 94 03 0a           bra b8 $r9 0x3 ne 0x38191
0003818b: 7e e8 81 03           lcall 0x381e8
0003818f: f8 00                 ret
00038191: f8 02               B exit
00038193: 0a 01                 mov $r10 0x1
00038195: f8 00                 ret
00038197: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
0003819a: 0f 01                 mov $r15 0x1
0003819c: 33 94 03 0e           bra b8 $r9 0x3 ne 0x381aa
000381a0: 7e 52 82 03           lcall 0x38252
000381a4: 32 af                 mov b8 $r15 $r10
000381a6: 33 a0 00 06           bra b8 $r10 0x0 e 0x381ac
000381aa: f8 02               B exit
000381ac: 32 fa               B mov b8 $r10 $r15
000381ae: f8 00                 ret
000381b0: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
000381b3: 0f 01                 mov $r15 0x1
000381b5: 33 94 03 0e           bra b8 $r9 0x3 ne 0x381c3
000381b9: 7e 06 83 03           lcall 0x38306
000381bd: 32 af                 mov b8 $r15 $r10
000381bf: 33 a0 00 06           bra b8 $r10 0x0 e 0x381c5
000381c3: f8 02               B exit
000381c5: 32 fa               B mov b8 $r10 $r15
000381c7: f8 00                 ret
000381c9: 98 aa 01           C  ld b32 $r10 D[$r10+0x4]
000381cc: 90 aa 1d              add b32 $r10 $r10 0x1d
000381cf: cc aa 1e              div $r10 $r10 0x1e
000381d2: 7e 61 01 00           lcall 0x161
000381d6: f8 00                 ret
000381d8: 33 d0 00 08        C  bra b8 $r13 0x0 e 0x381e0
000381dc: 7e c9 81 03           lcall 0x381c9
000381e0: 3d a4               B clear b8 $r10
000381e2: f8 00                 ret
000381e4: 3d a4              C  clear b8 $r10
000381e6: f8 00                 ret
000381e8: f4 30 f8           C  add $sp -0x8
000381eb: 8f 4c 0e 00           mov $r15 0xe4c
000381ef: f9 22                 mpush $r2
000381f1: bf ff                 ld b32 $r15 D[$r15]
000381f3: fe 49 01              mov $r9 $sp
000381f6: b2 a1                 mov b32 $r1 $r10
000381f8: 90 99 10              add b32 $r9 $r9 0x10
000381fb: 32 b2                 mov b8 $r2 $r11
000381fd: a0 9f                 st b32 D[$r9] $r15
000381ff: 49 43 00              mov $r9 0x43
00038202: f1 93 00 00           sethi $r9 0x0
00038206: f0 94 ff              and $r9 0xff
00038209: 3d c4                 clear b8 $r12
0003820b: 0b 01                 mov $r11 0x1
0003820d: fe 40 01              mov $r0 $sp
00038210: 90 00 0e              add b32 $r0 $r0 0xe
00038213: 60 09                 st b16 D[$r0] $r9
00038215: b2 0a                 mov b32 $r10 $r0
00038217: 7e 02 15 00           lcall 0x1502
0003821b: 98 1a 08              ld b32 $r10 D[$r1+0x20]
0003821e: 32 2b                 mov b8 $r11 $r2
00038220: 7e 4e 1e 02           lcall 0x21e4e
00038224: 0b 01                 mov $r11 0x1
00038226: 32 a1                 mov b8 $r1 $r10
00038228: 32 bc                 mov b8 $r12 $r11
0003822a: b2 0a                 mov b32 $r10 $r0
0003822c: 7e 02 15 00           lcall 0x1502
00038230: 33 10 00 06           bra b8 $r1 0x0 e 0x38236
00038234: f8 02                 exit
00038236: fe 49 01            B mov $r9 $sp
00038239: 90 99 10              add b32 $r9 $r9 0x10
0003823c: bf 9f                 ld b32 $r15 D[$r9]
0003823e: 89 4c 0e 00           mov $r9 0xe4c
00038242: bf 99                 ld b32 $r9 D[$r9]
00038244: 32 1a                 mov b8 $r10 $r1
00038246: a6 f9                 cmp b32 $r15 $r9
00038248: f4 0b 07              bra e 0x3824f
0003824b: 7e fb 20 00           lcall 0x20fb
0003824f: fb 25 08            B mpopaddret $r2 0x8
00038252: f4 30 f8           C  add $sp -0x8
00038255: 8f 4c 0e 00           mov $r15 0xe4c
00038259: f9 42                 mpush $r4
0003825b: bf ff                 ld b32 $r15 D[$r15]
0003825d: fe 49 01              mov $r9 $sp
00038260: b2 a1                 mov b32 $r1 $r10
00038262: 90 99 18              add b32 $r9 $r9 0x18
00038265: b2 b2                 mov b32 $r2 $r11
00038267: 32 c3                 mov b8 $r3 $r12
00038269: 32 d4                 mov b8 $r4 $r13
0003826b: a0 9f                 st b32 D[$r9] $r15
0003826d: 49 43 00              mov $r9 0x43
00038270: f1 93 00 00           sethi $r9 0x0
00038274: f0 94 ff              and $r9 0xff
00038277: fe 4a 01              mov $r10 $sp
0003827a: 0b 01                 mov $r11 0x1
0003827c: 90 aa 16              add b32 $r10 $r10 0x16
0003827f: 3d c4                 clear b8 $r12
00038281: 60 a9                 st b16 D[$r10] $r9
00038283: 7e 02 15 00           lcall 0x1502
00038287: 98 10 07              ld b32 $r0 D[$r1+0x1c]
0003828a: b3 24 00 0a           bra b32 $r2 0x0 ne 0x38294
0003828e: bd b4                 clear b32 $r11
00038290: 3e a9 82 03           lbra 0x382a9
00038294: 98 1b 05            B ld b32 $r11 D[$r1+0x14]
00038297: 98 1a 06              ld b32 $r10 D[$r1+0x18]
0003829a: bc 2a a2              sub b32 $r10 $r2 $r10
0003829d: 7e da 1f 00           lcall 0x1fda
000382a1: b2 0b                 mov b32 $r11 $r0
000382a3: 7e 5e 1f 00           lcall 0x1f5e
000382a7: b2 ab                 mov b32 $r11 $r10
000382a9: 98 1a 08            B ld b32 $r10 D[$r1+0x20]
000382ac: 98 1c 05              ld b32 $r12 D[$r1+0x14]
000382af: 95 0e 1f              shr b32 $r14 $r0 0x1f
000382b2: 32 3d                 mov b8 $r13 $r3
000382b4: 7e 67 1f 02           lcall 0x21f67
000382b8: 32 a0                 mov b8 $r0 $r10
000382ba: 33 a0 00 0a           bra b8 $r10 0x0 e 0x382c4
000382be: f8 02                 exit
000382c0: 3e d8 82 03           lbra 0x382d8
000382c4: b2 1a               B mov b32 $r10 $r1
000382c6: b2 2b                 mov b32 $r11 $r2
000382c8: 32 3c                 mov b8 $r12 $r3
000382ca: 32 4d                 mov b8 $r13 $r4
000382cc: 3d e4                 clear b8 $r14
000382ce: 7e d8 81 03           lcall 0x381d8
000382d2: 32 a0                 mov b8 $r0 $r10
000382d4: 33 a0 00 08           bra b8 $r10 0x0 e 0x382dc
000382d8: f8 02               B exit
000382da: f8 02                 exit
000382dc: 0b 01               B mov $r11 0x1
000382de: fe 4a 01              mov $r10 $sp
000382e1: 32 bc                 mov b8 $r12 $r11
000382e3: 90 aa 16              add b32 $r10 $r10 0x16
000382e6: 7e 02 15 00           lcall 0x1502
000382ea: fe 49 01              mov $r9 $sp
000382ed: 90 99 18              add b32 $r9 $r9 0x18
0003902e: f9 42              C  mpush $r4
00039030: b2 b0                 mov b32 $r0 $r11
00039032: b2 d1                 mov b32 $r1 $r13
00039034: 7e 41 e8 01           lcall 0x1e841
00039038: 33 ad 00 14 01        bra b8 $r10 0x0 ne 0x3914c
0003903d: 58 19 03              ld b16 $r9 D[$r1+0x6]
00039040: bf 00                 ld b32 $r0 D[$r0]
00039042: 71 96 ff 00           cmp b16 $r9 0xff
00039046: f4 0d 0e              bra be 0x39054
00039049: 0f ff                 mov $r15 -0x1
0003904b: 66 9f                 cmp b16 $r9 $r15
0003904d: f4 0b 07              bra e 0x39054
00039050: f8 02                 exit
00039052: 32 f9                 mov b8 $r9 $r15
00039054: 35 09 04            B st b8 D[$r0+0x4] $r9
00039057: 58 19 04              ld b16 $r9 D[$r1+0x8]
0003905a: 71 96 ff 00           cmp b16 $r9 0xff
0003905e: f4 0d 0e              bra be 0x3906c
00039061: 0f ff                 mov $r15 -0x1
00039063: 66 9f                 cmp b16 $r9 $r15
00039065: f4 0b 07              bra e 0x3906c
00039068: f8 02                 exit
0003906a: 32 f9                 mov b8 $r9 $r15
0003906c: 35 09 05            B st b8 D[$r0+0x5] $r9
0003906f: 58 19 05              ld b16 $r9 D[$r1+0xa]
00039072: 71 96 ff 00           cmp b16 $r9 0xff
00039076: f4 0d 0e              bra be 0x39084
00039079: 0f ff                 mov $r15 -0x1
0003907b: 66 9f                 cmp b16 $r9 $r15
0003907d: f4 0b 07              bra e 0x39084
00039080: f8 02                 exit
00039082: 32 f9                 mov b8 $r9 $r15
00039084: 35 09 06            B st b8 D[$r0+0x6] $r9
00039087: 58 19 06              ld b16 $r9 D[$r1+0xc]
0003908a: 71 96 ff 00           cmp b16 $r9 0xff
0003908e: f4 0d 0e              bra be 0x3909c
00039091: 0f ff                 mov $r15 -0x1
00039093: 66 9f                 cmp b16 $r9 $r15
00039095: f4 0b 07              bra e 0x3909c
00039098: f8 02                 exit
0003909a: 32 f9                 mov b8 $r9 $r15
0003909c: 35 09 07            B st b8 D[$r0+0x7] $r9
0003909f: 58 19 07              ld b16 $r9 D[$r1+0xe]
000390a2: 71 96 ff 00           cmp b16 $r9 0xff
000390a6: f4 0d 0e              bra be 0x390b4
000390a9: 0f ff                 mov $r15 -0x1
000390ab: 66 9f                 cmp b16 $r9 $r15
000390ad: f4 0b 07              bra e 0x390b4
000390b0: f8 02                 exit
000390b2: 32 f9                 mov b8 $r9 $r15
000390b4: 35 09 08            B st b8 D[$r0+0x8] $r9
000390b7: 18 19 10              ld b8 $r9 D[$r1+0x10]
000390ba: 02 20                 mov $r2 0x20
000390bc: 03 01                 mov $r3 0x1
000390be: bd 44                 clear b32 $r4
000390c0: 35 09 09              st b8 D[$r0+0x9] $r9
000390c3: 18 19 11              ld b8 $r9 D[$r1+0x11]
000390c6: 90 0a 10              add b32 $r10 $r0 0x10
000390c9: 72 2b                 mov b16 $r11 $r2
000390cb: 90 1c 14              add b32 $r12 $r1 0x14
000390ce: 35 09 0b              st b8 D[$r0+0xb] $r9
000390d1: 18 19 13              ld b8 $r9 D[$r1+0x13]
000390d4: 35 09 0a              st b8 D[$r0+0xa] $r9
000390d7: 18 19 12              ld b8 $r9 D[$r1+0x12]
000390da: 35 09 0c              st b8 D[$r0+0xc] $r9
000390dd: 98 19 0e              ld b32 $r9 D[$r1+0x38]
000390e0: b5 09 1c              st b32 D[$r0+0x70] $r9
000390e3: 18 19 3d              ld b8 $r9 D[$r1+0x3d]
000390e6: 35 09 74              st b8 D[$r0+0x74] $r9
000390e9: 98 19 08              ld b32 $r9 D[$r1+0x20]
000390ec: b5 09 15              st b32 D[$r0+0x54] $r9
000390ef: 98 19 09              ld b32 $r9 D[$r1+0x24]
000390f2: b5 09 16              st b32 D[$r0+0x58] $r9
000390f5: 98 19 0a              ld b32 $r9 D[$r1+0x28]
000390f8: b5 09 17              st b32 D[$r0+0x5c] $r9
000390fb: 98 19 0b              ld b32 $r9 D[$r1+0x2c]
000390fe: b5 09 18              st b32 D[$r0+0x60] $r9
00039101: 98 19 0c              ld b32 $r9 D[$r1+0x30]
00039104: b5 09 19              st b32 D[$r0+0x64] $r9
00039107: 98 19 0d              ld b32 $r9 D[$r1+0x34]
0003910a: 75 02 08              st b16 D[$r0+0x10] $r2
0003910d: 75 03 09              st b16 D[$r0+0x12] $r3
00039110: b5 04 05              st b32 D[$r0+0x14] $r4
00039113: b5 09 1a              st b32 D[$r0+0x68] $r9
00039116: 7e 90 e1 01           lcall 0x1e190
0003911a: 33 a4 00 32           bra b8 $r10 0x0 ne 0x3914c
0003911e: 75 02 0c              st b16 D[$r0+0x18] $r2
00039121: 75 03 0d              st b16 D[$r0+0x1a] $r3
00039124: b5 04 07              st b32 D[$r0+0x1c] $r4
00039127: 90 0a 18              add b32 $r10 $r0 0x18
0003912a: 72 2b                 mov b16 $r11 $r2
0003912c: 90 1c 18              add b32 $r12 $r1 0x18
0003912f: 7e 90 e1 01           lcall 0x1e190
00039133: 33 a4 00 19           bra b8 $r10 0x0 ne 0x3914c
00039137: 75 03 11              st b16 D[$r0+0x22] $r3
0003913a: b5 04 09              st b32 D[$r0+0x24] $r4
0003913d: 75 02 10              st b16 D[$r0+0x20] $r2
00039140: 90 0a 20              add b32 $r10 $r0 0x20
00039143: 72 2b                 mov b16 $r11 $r2
00039145: 90 1c 1c              add b32 $r12 $r1 0x1c
00039148: 7e 90 e1 01           lcall 0x1e190
0003914c: fb 41               B mpopret $r4
0003914e: 3f c9                 ld b8 $r9 D[$r12]
00039150: 33 90 02 18           bra b8 $r9 0x2 e 0x39168
00039154: 30 96 02              cmp b8 $r9 0x2
00039157: f4 08 1b              bra b 0x39172
0003915a: 12 99 04              sub b8 $r9 $r9 0x4
0003915d: 0a 01                 mov $r10 0x1
0003915f: 26 9a                 cmp b8 $r9 $r10
00039161: f4 0d 15              bra be 0x39176
00039164: 3e 72 91 03           lbra 0x39172
00039168: b2 cd               B mov b32 $r13 $r12
0003916a: 0c 78                 mov $r12 0x78
0003916c: 7e 7e 91 03           lcall 0x3917e
00039170: f8 00                 ret
00039172: f8 02               B exit
00039174: 0a 01                 mov $r10 0x1
00039176: f8 00               B ret
00039178: 7e 2e 90 03        C  lcall 0x3902e
0003917c: f8 00                 ret
0003917e: 7e 78 91 03        C  lcall 0x39178
00039182: f8 00                 ret
00039184: f9 12                 mpush $r1
00039186: b2 a0                 mov b32 $r0 $r10
00039188: b2 b1                 mov b32 $r1 $r11
0003918a: 7e 00 e7 01           lcall 0x1e700
0003918e: 33 a4 00 35           bra b8 $r10 0x0 ne 0x391c3
00039192: 8f 98 22 00           mov $r15 0x2298
00039196: 58 f9 04              ld b16 $r9 D[$r15+0x8]
00039199: 90 1c 10              add b32 $r12 $r1 0x10
0003919c: 0e 20                 mov $r14 0x20
0003919e: 90 0a 18              add b32 $r10 $r0 0x18
000391a1: 70 96 00              cmp b16 $r9 0x0
000391a4: f0 9c 0b              xbit $r9 $flags z
000391a7: 35 f9 19              st b8 D[$r15+0x19] $r9
000391aa: 18 11 0c              ld b8 $r1 D[$r1+0xc]
000391ad: 09 01                 mov $r9 0x1
000391af: 72 eb                 mov b16 $r11 $r14
000391b1: 35 f1 18              st b8 D[$r15+0x18] $r1
000391b4: 75 09 0d              st b16 D[$r0+0x1a] $r9
000391b7: bd 94                 clear b32 $r9
000391b9: 75 0e 0c              st b16 D[$r0+0x18] $r14
000391bc: b5 09 07              st b32 D[$r0+0x1c] $r9
000391bf: 7e 90 e1 01           lcall 0x1e190
000391c3: fb 11               B mpopret $r1
000391c5: f9 02                 mpush $r0
000391c7: 89 98 22 00           mov $r9 0x2298
000391cb: f4 30 e4              add $sp -0x1c
000391ce: b2 ac                 mov b32 $r12 $r10
000391d0: 58 90 04              ld b16 $r0 D[$r9+0x8]
000391d3: 49 1e 00              mov $r9 0x1e
000391d6: f1 93 00 00           sethi $r9 0x0
000391da: 30 91 0c              st b8 D[$sp+0xc] $r9
000391dd: 89 4e 91 03           mov $r9 0x3914e
000391e1: b0 91 00              st b32 D[$sp] $r9
000391e4: bd 94                 clear b32 $r9
000391e6: b0 91 06              st b32 D[$sp+0x18] $r9
000391e9: b0 91 04              st b32 D[$sp+0x10] $r9
000391ec: b0 91 05              st b32 D[$sp+0x14] $r9
000391ef: 09 50                 mov $r9 0x50
000391f1: b0 91 01              st b32 D[$sp+0x4] $r9
000391f4: 89 a0 18 19           mov $r9 0x1918a0
000391f8: 8a 9c 22 00           mov $r10 0x229c
000391fc: b0 91 02              st b32 D[$sp+0x8] $r9
000391ff: 0b 01                 mov $r11 0x1
00039201: 8d 84 91 03           mov $r13 0x39184
00039205: 0e 20                 mov $r14 0x20
00039207: 7e 03 e2 01           lcall 0x1e203
0003920b: 32 a9                 mov b8 $r9 $r10
0003920d: 33 a4 00 12           bra b8 $r10 0x0 ne 0x3921f
00039211: 73 00 00 10           bra b16 $r0 0x0 e 0x39221
00039215: 7e 46 7f 03           lcall 0x37f46
00039219: 32 a9                 mov b8 $r9 $r10
0003921b: 33 a0 00 06           bra b8 $r10 0x0 e 0x39221
0003921f: f8 02               B exit
00039221: 32 9a               B mov b8 $r10 $r9
00039223: f4 30 1c              add $sp 0x1c
00039226: fb 01                 mpopret $r0
00039228: 3f c9                 ld b8 $r9 D[$r12]
0003922a: 0f 01                 mov $r15 0x1
0003922c: 33 94 03 12           bra b8 $r9 0x3 ne 0x3923e
00039230: b2 cd                 mov b32 $r13 $r12
00039232: 0c 28                 mov $r12 0x28
00039234: 7e d0 92 03           lcall 0x392d0
00039238: 32 af                 mov b8 $r15 $r10
0003923a: 33 a0 00 06           bra b8 $r10 0x0 e 0x39240
0003923e: f8 02               B exit
00039240: 32 fa               B mov b8 $r10 $r15
00039242: f8 00                 ret
00039244: f9 12              C  mpush $r1
00039246: 98 df 03              ld b32 $r15 D[$r13+0xc]
00039249: b2 d0                 mov b32 $r0 $r13
0003924b: b2 b1                 mov b32 $r1 $r11
0003924d: b3 f0 00 3d           bra b32 $r15 0x0 e 0x3928a
00039251: 98 d9 04              ld b32 $r9 D[$r13+0x10]
00039254: b3 90 00 36           bra b32 $r9 0x0 e 0x3928a
00039258: a6 f9                 cmp b32 $r15 $r9
0003925a: f4 0c 30              bra a 0x3928a
0003925d: 98 d9 02              ld b32 $r9 D[$r13+0x8]
00039260: b3 90 00 2a           bra b32 $r9 0x0 e 0x3928a
00039264: 7e 41 e8 01           lcall 0x1e841
00039268: 33 a4 00 24           bra b8 $r10 0x0 ne 0x3928c
0003926c: 98 0f 02              ld b32 $r15 D[$r0+0x8]
0003926f: bf 19                 ld b32 $r9 D[$r1]
00039271: b5 9f 01              st b32 D[$r9+0x4] $r15
00039274: 98 0f 03              ld b32 $r15 D[$r0+0xc]
00039277: b5 9f 02              st b32 D[$r9+0x8] $r15
0003927a: 98 0f 04              ld b32 $r15 D[$r0+0x10]
0003927d: b5 9f 03              st b32 D[$r9+0xc] $r15
00039280: 98 00 05              ld b32 $r0 D[$r0+0x14]
00039283: b5 90 04              st b32 D[$r9+0x10] $r0
00039286: 3e 8c 92 03           lbra 0x3928c
0003928a: 0a 02               B mov $r10 0x2
0003928c: fb 11               B mpopret $r1
0003928e: f4 30 e4              add $sp -0x1c
00039291: b2 ac                 mov b32 $r12 $r10
00039293: 49 1e 00              mov $r9 0x1e
00039296: f1 93 00 00           sethi $r9 0x0
0003929a: 30 91 0c              st b8 D[$sp+0xc] $r9
0003929d: 89 28 92 03           mov $r9 0x39228
000392a1: b0 91 00              st b32 D[$sp] $r9
000392a4: bd 94                 clear b32 $r9
000392a6: b0 91 06              st b32 D[$sp+0x18] $r9
000392a9: b0 91 04              st b32 D[$sp+0x10] $r9
000392ac: b0 91 05              st b32 D[$sp+0x14] $r9
000392af: 09 40                 mov $r9 0x40
000392b1: b0 91 01              st b32 D[$sp+0x4] $r9
000392b4: 89 80 0c 19           mov $r9 0x190c80
000392b8: 8a bc 22 00           mov $r10 0x22bc
000392bc: b0 91 02              st b32 D[$sp+0x8] $r9
000392bf: 0b 01                 mov $r11 0x1
000392c1: 8d 00 e7 01           mov $r13 0x1e700
000392c5: 0e 10                 mov $r14 0x10
000392c7: 7e 03 e2 01           lcall 0x1e203
000392cb: f4 30 1c              add $sp 0x1c
000392ce: f8 00                 ret
000392d0: f9 42              C  mpush $r4
000392d2: b2 b0                 mov b32 $r0 $r11
000392d4: b2 a4                 mov b32 $r4 $r10
000392d6: b2 d1                 mov b32 $r1 $r13
000392d8: bf b3                 ld b32 $r3 D[$r11]
000392da: 7e 44 92 03           lcall 0x39244
000392de: 32 a2                 mov b8 $r2 $r10
000392e0: 33 a4 00 44           bra b8 $r10 0x0 ne 0x39324
000392e4: 98 19 07              ld b32 $r9 D[$r1+0x1c]
000392e7: bf 00                 ld b32 $r0 D[$r0]
000392e9: b5 09 05              st b32 D[$r0+0x14] $r9
000392ec: 98 19 08              ld b32 $r9 D[$r1+0x20]
000392ef: b5 09 06              st b32 D[$r0+0x18] $r9
000392f2: 98 19 09              ld b32 $r9 D[$r1+0x24]
000392f5: b5 09 07              st b32 D[$r0+0x1c] $r9
000392f8: b3 34 00 1f           bra b32 $r3 0x0 ne 0x39317
000392fc: 18 4a 02              ld b8 $r10 D[$r4+0x2]
000392ff: 98 1b 0a              ld b32 $r11 D[$r1+0x28]
00039302: 7e ad 1a 02           lcall 0x21aad
00039306: b5 0a 08              st b32 D[$r0+0x20] $r10
00039309: b3 a0 00 19           bra b32 $r10 0x0 e 0x39322
0003930d: 98 11 0a              ld b32 $r1 D[$r1+0x28]
00039310: b5 01 09              st b32 D[$r0+0x24] $r1
00039313: 3e 24 93 03           lbra 0x39324
00039317: 98 0f 09            B ld b32 $r15 D[$r0+0x24]
0003931a: 98 19 0a              ld b32 $r9 D[$r1+0x28]
0003931d: a6 f9                 cmp b32 $r15 $r9
0003931f: f4 0b 05              bra e 0x39324
00039322: 02 35               B mov $r2 0x35
00039324: 32 2a               B mov b8 $r10 $r2
00039326: fb 41                 mpopret $r4
00039328: 3f c9                 ld b8 $r9 D[$r12]
0003932a: 0f 01                 mov $r15 0x1
0003932c: 26 9f                 cmp b8 $r9 $r15
0003932e: f4 1b 11              bra ne 0x3933f
00039331: b2 cd                 mov b32 $r13 $r12
00039333: 0c 0c                 mov $r12 0xc
00039335: 7e a5 93 03           lcall 0x393a5
00039339: 32 af                 mov b8 $r15 $r10
0003933b: 33 a0 00 06           bra b8 $r10 0x0 e 0x39341
0003933f: f8 02               B exit
00039341: 32 fa               B mov b8 $r10 $r15
00039343: f8 00                 ret
00039345: f9 02                 mpush $r0
00039347: b2 b0                 mov b32 $r0 $r11
00039349: 7e 00 e7 01           lcall 0x1e700
0003934d: 33 a4 00 0e           bra b8 $r10 0x0 ne 0x3935b
00039351: 18 00 0c              ld b8 $r0 D[$r0+0xc]
00039354: 89 98 22 00           mov $r9 0x2298
00039358: 35 90 4c              st b8 D[$r9+0x4c] $r0
0003935b: fb 01               B mpopret $r0
0003935d: 7e 41 e8 01        C  lcall 0x1e841
00039361: f8 00                 ret
00039363: f4 30 e4              add $sp -0x1c
00039366: b2 ac                 mov b32 $r12 $r10
00039368: 49 1e 00              mov $r9 0x1e
0003936b: f1 93 00 00           sethi $r9 0x0
0003936f: 30 91 0c              st b8 D[$sp+0xc] $r9
00039372: 89 28 93 03           mov $r9 0x39328
00039376: b0 91 00              st b32 D[$sp] $r9
00039379: bd 94                 clear b32 $r9
0003937b: b0 91 06              st b32 D[$sp+0x18] $r9
0003937e: b0 91 04              st b32 D[$sp+0x10] $r9
00039381: b0 91 05              st b32 D[$sp+0x14] $r9
00039384: 09 20                 mov $r9 0x20
00039386: b0 91 01              st b32 D[$sp+0x4] $r9
00039389: 89 90 14 19           mov $r9 0x191490
0003938d: 8a d0 22 00           mov $r10 0x22d0
00039391: b0 91 02              st b32 D[$sp+0x8] $r9
00039394: 0b 01                 mov $r11 0x1
00039396: 8d 45 93 03           mov $r13 0x39345
0003939a: 0e 10                 mov $r14 0x10
0003939c: 7e 03 e2 01           lcall 0x1e203
000393a0: f4 30 1c              add $sp 0x1c
000393a3: f8 00                 ret
000393a5: f9 42              C  mpush $r4
000393a7: 18 d9 06              ld b8 $r9 D[$r13+0x6]
000393aa: b2 d1                 mov b32 $r1 $r13
000393ac: b2 a3                 mov b32 $r3 $r10
000393ae: b2 b4                 mov b32 $r4 $r11
000393b0: f0 94 ff              and $r9 0xff
000393b3: b2 c2                 mov b32 $r2 $r12
000393b5: 72 9b                 mov b16 $r11 $r9
000393b7: 8a 9c 22 00           mov $r10 0x229c
000393bb: 7e da 25 00           lcall 0x25da
000393bf: b2 a0                 mov b32 $r0 $r10
000393c1: 0a 14                 mov $r10 0x14
000393c3: b3 00 00 19           bra b32 $r0 0x0 e 0x393dc
000393c7: b2 3a                 mov b32 $r10 $r3
000393c9: b2 2c                 mov b32 $r12 $r2
000393cb: b2 1d                 mov b32 $r13 $r1
000393cd: b2 4b                 mov b32 $r11 $r4
000393cf: 7e 5d 93 03           lcall 0x3935d
000393d3: 33 a4 00 09           bra b8 $r10 0x0 ne 0x393dc
000393d7: bf 49                 ld b32 $r9 D[$r4]
000393d9: b5 90 01              st b32 D[$r9+0x4] $r0
00039733: bf 00               B ld b32 $r0 D[$r0]
00039735: 18 19 44              ld b8 $r9 D[$r1+0x44]
00039738: 35 09 3c              st b8 D[$r0+0x3c] $r9
0003973b: 18 1f 45              ld b8 $r15 D[$r1+0x45]
0003973e: 98 09 14              ld b32 $r9 D[$r0+0x50]
00039741: 35 0f 3d              st b8 D[$r0+0x3d] $r15
00039744: 18 1f 46              ld b8 $r15 D[$r1+0x46]
00039747: 35 0f 3e              st b8 D[$r0+0x3e] $r15
0003974a: 18 1f 47              ld b8 $r15 D[$r1+0x47]
0003974d: 35 0f 3f              st b8 D[$r0+0x3f] $r15
00039750: 18 1f 48              ld b8 $r15 D[$r1+0x48]
00039753: 35 0f 40              st b8 D[$r0+0x40] $r15
00039b8e: 3f c9                 ld b8 $r9 D[$r12]
00039b90: 33 90 07 1a           bra b8 $r9 0x7 e 0x39baa
00039b94: 33 90 08 22           bra b8 $r9 0x8 e 0x39bb6
00039b98: 0f 01                 mov $r15 0x1
00039b9a: 33 94 05 2a           bra b8 $r9 0x5 ne 0x39bc4
00039b9e: b2 cd                 mov b32 $r13 $r12
00039ba0: 0c 28                 mov $r12 0x28
00039ba2: 7e 2e 9c 03           lcall 0x39c2e
00039ba6: 3e be 9b 03           lbra 0x39bbe
00039baa: b2 cd               B mov b32 $r13 $r12
00039bac: 0c 48                 mov $r12 0x48
00039bae: 7e 79 9c 03           lcall 0x39c79
00039bb2: 3e be 9b 03           lbra 0x39bbe
00039bb6: b2 cd               B mov b32 $r13 $r12
00039bb8: 0c 30                 mov $r12 0x30
00039bba: 7e a3 9c 03           lcall 0x39ca3
00039bbe: 32 af               B mov b8 $r15 $r10
00039bc0: 33 a0 00 06           bra b8 $r10 0x0 e 0x39bc6
00039bc4: f8 02               B exit
00039bc6: 32 fa               B mov b8 $r10 $r15
00039bc8: f8 00                 ret
00039bca: 58 a9 02              ld b16 $r9 D[$r10+0x4]
00039bcd: 71 96 00 02           cmp b16 $r9 0x200
00039bd1: f4 0c 19              bra a 0x39bea
00039bd4: 3f b9                 ld b8 $r9 D[$r11]
00039bd6: 33 94 05 14           bra b8 $r9 0x5 ne 0x39bea
00039bda: 09 03                 mov $r9 0x3
00039bdc: 20 b9                 st b8 D[$r11] $r9
00039bde: 7e 00 e7 01           lcall 0x1e700
00039be2: 33 a0 00 06           bra b8 $r10 0x0 e 0x39be8
00039be6: f8 02                 exit
00039be8: f8 00               B ret
00039bea: f8 02               B exit
00039bec: 0a 35                 mov $r10 0x35
00039bee: f8 00                 ret
00039bf0: 7e 41 e8 01        C  lcall 0x1e841
00039bf4: 33 a0 00 06           bra b8 $r10 0x0 e 0x39bfa
00039bf8: f8 02                 exit
00039bfa: f8 00               B ret
00039bfc: 7e f0 9b 03        C  lcall 0x39bf0
00039c00: 33 a0 00 06           bra b8 $r10 0x0 e 0x39c06
00039c04: f8 02                 exit
00039c06: f8 00               B ret
00039c08: 58 a9 02              ld b16 $r9 D[$r10+0x4]
00039c0b: 71 96 00 02           cmp b16 $r9 0x200
00039c0f: f4 0c 19              bra a 0x39c28
00039c12: 3f b9                 ld b8 $r9 D[$r11]
00039c14: 33 94 05 14           bra b8 $r9 0x5 ne 0x39c28
00039c18: 09 03                 mov $r9 0x3
00039c1a: 20 b9                 st b8 D[$r11] $r9
00039c1c: 7e 00 e7 01           lcall 0x1e700
00039c20: 33 a0 00 06           bra b8 $r10 0x0 e 0x39c26
00039c24: f8 02                 exit
00039c26: f8 00               B ret
00039c28: f8 02               B exit
00039c2a: 0a 35                 mov $r10 0x35
00039c2c: f8 00                 ret
00039c2e: f9 12              C  mpush $r1
00039c30: b2 b0                 mov b32 $r0 $r11
00039c32: b2 d1                 mov b32 $r1 $r13
00039c34: 7e fc 9b 03           lcall 0x39bfc
00039c38: 33 a0 00 0a           bra b8 $r10 0x0 e 0x39c42
00039c3c: f8 02                 exit
00039c3e: 3e 77 9c 03           lbra 0x39c77
00039c42: 89 30 1c 00         B mov $r9 0x1c30
00039c46: 18 99 54              ld b8 $r9 D[$r9+0x54]
00039c49: bf 0b                 ld b32 $r11 D[$r0]
00039c4b: 3d e4                 clear b8 $r14
00039c4d: f0 94 ff              and $r9 0xff
00039c50: 90 9d 01              add b32 $r13 $r9 0x1
00039c53: 3e 60 9c 03           lbra 0x39c60
00039c57: 58 1f 03            B ld b16 $r15 D[$r1+0x6]
00039c5a: 10 ee 01              add b8 $r14 $r14 0x1
00039c5d: 75 9f 01              st b16 D[$r9+0x2] $r15
00039c60: c4 ef ff            B and $r15 $r14 0xff
00039c63: 90 f9 02              add b32 $r9 $r15 0x2
00039c66: bc 99 90              add b32 $r9 $r9 $r9
00039c69: bc b9 90              add b32 $r9 $r11 $r9
00039c6c: a6 fd                 cmp b32 $r15 $r13
00039c6e: f4 08 e9              bra b 0x39c57
00039c71: 98 11 02              ld b32 $r1 D[$r1+0x8]
00039c74: b5 b1 09              st b32 D[$r11+0x24] $r1
00039c77: fb 11               B mpopret $r1
00039c79: f9 12              C  mpush $r1
00039c7b: b2 b1                 mov b32 $r1 $r11
00039c7d: b2 d0                 mov b32 $r0 $r13
00039c7f: 7e fc 9b 03           lcall 0x39bfc
00039c83: 33 a0 00 0a           bra b8 $r10 0x0 e 0x39c8d
00039c87: f8 02                 exit
00039c89: 3e a1 9c 03           lbra 0x39ca1
00039c8d: 98 0f 02            B ld b32 $r15 D[$r0+0x8]
00039c90: bf 19                 ld b32 $r9 D[$r1]
00039c92: b5 9f 01              st b32 D[$r9+0x4] $r15
00039c95: 98 0f 03              ld b32 $r15 D[$r0+0xc]
00039c98: b5 9f 02              st b32 D[$r9+0x8] $r15
00039c9b: 98 00 04              ld b32 $r0 D[$r0+0x10]
00039c9e: b5 90 03              st b32 D[$r9+0xc] $r0
00039ca1: fb 11               B mpopret $r1
00039ca3: f9 12              C  mpush $r1
00039ca5: b2 b0                 mov b32 $r0 $r11
00039ca7: b2 d1                 mov b32 $r1 $r13
00039ca9: 7e 79 9c 03           lcall 0x39c79
00039cad: 33 a0 00 0a           bra b8 $r10 0x0 e 0x39cb7
00039cb1: f8 02                 exit
00039cb3: 3e bf 9c 03           lbra 0x39cbf
00039cb7: bf 09               B ld b32 $r9 D[$r0]
00039cb9: 18 11 14              ld b8 $r1 D[$r1+0x14]
00039cbc: 35 91 10              st b8 D[$r9+0x10] $r1
00039cbf: fb 11               B mpopret $r1
0003a233: 98 0a 07              ld b32 $r10 D[$r0+0x1c]
0003a236: 90 aa 1c              add b32 $r10 $r10 0x1c
0003a239: 7e 9e 72 02           lcall 0x2729e
0003a23d: 49 1e 00              mov $r9 0x1e
0003a240: f1 93 00 00           sethi $r9 0x0
0003a244: 98 0a 07              ld b32 $r10 D[$r0+0x1c]
0003a247: 30 91 0c              st b8 D[$sp+0xc] $r9
0003a24a: 89 83 6e 02           mov $r9 0x26e83
0003a24e: b0 91 00              st b32 D[$sp] $r9
0003a251: bd 94                 clear b32 $r9
0003a253: b0 91 06              st b32 D[$sp+0x18] $r9
0003a256: b0 91 04              st b32 D[$sp+0x10] $r9
0003a259: b0 91 05              st b32 D[$sp+0x14] $r9
0003a25c: 09 30                 mov $r9 0x30
0003a25e: b0 91 01              st b32 D[$sp+0x4] $r9
0003a261: 89 00 c3 06           mov $r9 0x6c300
0003a265: b2 2c                 mov b32 $r12 $r2
0003a267: b0 91 02              st b32 D[$sp+0x8] $r9
0003a26a: 0b 01                 mov $r11 0x1
0003a26c: 8d ef 6c 02           mov $r13 0x26cef
0003a270: 0e 20                 mov $r14 0x20
0003a272: 7e 03 e2 01           lcall 0x1e203
0003a276: 0b 02                 mov $r11 0x2
0003a54b: f4 30 f4           C  add $sp -0xc
0003a54e: 8f 4c 0e 00           mov $r15 0xe4c
0003a552: f9 52                 mpush $r5
0003a554: bf ff                 ld b32 $r15 D[$r15]
0003a556: f4 30 e4              add $sp -0x1c
0003a559: fe 49 01              mov $r9 $sp
0003a55c: 90 99 3c              add b32 $r9 $r9 0x3c
0003a55f: b2 a3                 mov b32 $r3 $r10
0003a561: a0 9f                 st b32 D[$r9] $r15
0003a563: 89 30 1c 00           mov $r9 0x1c30
0003a567: 58 95 2e              ld b16 $r5 D[$r9+0x5c]
0003a56a: 49 64 00              mov $r9 0x64
0003a56d: f1 93 00 00           sethi $r9 0x0
0003a571: f0 94 ff              and $r9 0xff
0003a574: fe 4a 01              mov $r10 $sp
0003a577: 0b 01                 mov $r11 0x1
0003a579: 90 aa 3a              add b32 $r10 $r10 0x3a
0003a57c: 3d c4                 clear b8 $r12
0003a57e: 60 a9                 st b16 D[$r10] $r9
0003a580: 7e 02 15 00           lcall 0x1502
0003a584: 49 1e 00              mov $r9 0x1e
0003a587: f1 93 00 00           sethi $r9 0x0
0003a58b: 30 91 0c              st b8 D[$sp+0xc] $r9
0003a58e: 89 8e 9b 03           mov $r9 0x39b8e
0003a592: b0 91 00              st b32 D[$sp] $r9
0003a595: 89 b0 68 07           mov $r9 0x768b0
0003a599: bd 14                 clear b32 $r1
0003a59b: 04 20                 mov $r4 0x20
0003a59d: b0 11 04              st b32 D[$sp+0x10] $r1
0003a5a0: b0 11 05              st b32 D[$sp+0x14] $r1
0003a5a3: b0 11 06              st b32 D[$sp+0x18] $r1
0003a5a6: b0 41 01              st b32 D[$sp+0x4] $r4
0003a5a9: b0 91 02              st b32 D[$sp+0x8] $r9
0003a5ac: 8a 88 1c 00           mov $r10 0x1c88
0003a5b0: 0b 03                 mov $r11 0x3
0003a5b2: b2 3c                 mov b32 $r12 $r3
0003a5b4: 8d ca 9b 03           mov $r13 0x39bca
0003a5b8: 4e 10 01              mov $r14 0x110
0003a5bb: 7e 4d e3 01           lcall 0x1e34d
0003a5bf: 32 a2                 mov b8 $r2 $r10
0003a5c1: 33 a4 00 67           bra b8 $r10 0x0 ne 0x3a628
0003a5c5: 49 20 00              mov $r9 0x20
0003a5c8: f1 93 00 00           sethi $r9 0x0
0003a5cc: f0 94 ff              and $r9 0xff
0003a5cf: f1 95 00 01           or $r9 0x100
0003a5d3: fe 40 01              mov $r0 $sp
0003a5d6: 0b 01                 mov $r11 0x1
0003a5d8: 90 00 38              add b32 $r0 $r0 0x38
0003a5db: 3d c4                 clear b8 $r12
0003a5dd: 60 09                 st b16 D[$r0] $r9
0003a5df: b2 0a                 mov b32 $r10 $r0
0003a5e1: 7e 02 15 00           lcall 0x1502
0003a5e5: 49 20 00              mov $r9 0x20
0003a5e8: f1 93 00 00           sethi $r9 0x0
0003a5ec: 30 91 0c              st b8 D[$sp+0xc] $r9
0003a5ef: 89 8e 9b 03           mov $r9 0x39b8e
0003a5f3: b0 91 00              st b32 D[$sp] $r9
0003a5f6: 89 c0 69 08           mov $r9 0x869c0
0003a5fa: b2 3c                 mov b32 $r12 $r3
0003a5fc: 0b 03                 mov $r11 0x3
0003a5fe: b0 41 01              st b32 D[$sp+0x4] $r4
0003a601: b0 11 06              st b32 D[$sp+0x18] $r1
0003a604: b0 11 04              st b32 D[$sp+0x10] $r1
0003a607: b0 11 05              st b32 D[$sp+0x14] $r1
0003a60a: b0 91 02              st b32 D[$sp+0x8] $r9
0003a60d: 8a d8 1c 00           mov $r10 0x1cd8
0003a611: 8d 08 9c 03           mov $r13 0x39c08
0003a615: 4e 10 01              mov $r14 0x110
0003a618: 7e 4d e3 01           lcall 0x1e34d
0003a61c: 0b 01                 mov $r11 0x1
0003a61e: 32 a2                 mov b8 $r2 $r10
