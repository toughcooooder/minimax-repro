00014f19: f9 12              C  mpush $r1
00014f1b: b2 b1                 mov b32 $r1 $r11
00014f1d: 18 bb 14              ld b8 $r11 D[$r11+0x14]
00014f20: b2 a0                 mov b32 $r0 $r10
00014f22: 32 ca                 mov b8 $r10 $r12
00014f24: 33 b4 00 0a           bra b8 $r11 0x0 ne 0x14f2e
00014f28: 3d 94                 clear b8 $r9
00014f2a: 3e 70 4f 01           lbra 0x14f70
00014f2e: 98 09 0e            B ld b32 $r9 D[$r0+0x38]
00014f31: b3 94 00 21           bra b32 $r9 0x0 ne 0x14f52
00014f35: f0 b4 ff              and $r11 0xff
00014f38: b6 b4 02              shl b32 $r11 0x2
00014f3b: 7e f8 34 00           lcall 0x34f8
00014f3f: b5 0a 0e              st b32 D[$r0+0x38] $r10
00014f42: 09 05                 mov $r9 0x5
00014f44: b3 a0 00 2c           bra b32 $r10 0x0 e 0x14f70
00014f48: 18 19 14              ld b8 $r9 D[$r1+0x14]
00014f4b: 35 09 28              st b8 D[$r0+0x28] $r9
00014f4e: 3e 5c 4f 01           lbra 0x14f5c
00014f52: 18 09 28            B ld b8 $r9 D[$r0+0x28]
00014f55: 26 9b                 cmp b8 $r9 $r11
00014f57: f4 0b 05              bra e 0x14f5c
00014f5a: f8 02                 exit
00014f5c: 18 1f 15            B ld b8 $r15 D[$r1+0x15]
00014f5f: 3d 94                 clear b8 $r9
00014f61: 35 0f 29              st b8 D[$r0+0x29] $r15
00014f64: 58 1f 0b              ld b16 $r15 D[$r1+0x16]
00014f67: 75 0f 15              st b16 D[$r0+0x2a] $r15
00014f6a: 58 11 0c              ld b16 $r1 D[$r1+0x18]
00014f6d: 75 01 16              st b16 D[$r0+0x2c] $r1
00014f70: 32 9a               B mov b8 $r10 $r9
00014f72: fb 11                 mpopret $r1
0001537b: 18 2f 4c              ld b8 $r15 D[$r2+0x4c]
0001537e: b8 19 9c 0b 00        add b32 $r9 $r1 0xb9c
00015383: b8 10 98 0b 00        add b32 $r0 $r1 0xb98
00015388: 20 9f                 st b8 D[$r9] $r15
0001538a: 58 3a 2c              ld b16 $r10 D[$r3+0x58]
0001538d: f1 a0 e8 03           mulu $r10 0x3e8
00015391: 90 aa 1d              add b32 $r10 $r10 0x1d
00015394: cc aa 1e              div $r10 $r10 0x1e
00015397: a0 0a                 st b32 D[$r0] $r10
00015399: 3f 9b                 ld b8 $r11 D[$r9]
0001539b: f0 b4 ff              and $r11 0xff
0001539e: 7e da 1f 00           lcall 0x1fda
000153a2: a0 0a                 st b32 D[$r0] $r10
000153a4: 98 39 1a              ld b32 $r9 D[$r3+0x68]
000153a7: a0 19                 st b32 D[$r1] $r9
000153a9: b5 31 1a              st b32 D[$r3+0x68] $r1
000153ac: b2 2a               B mov b32 $r10 $r2
000153ae: b2 1b                 mov b32 $r11 $r1
000175b4: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
000175b7: 33 94 05 0a           bra b8 $r9 0x5 ne 0x175c1
000175bb: 7e e7 75 01           lcall 0x175e7
000175bf: f8 00                 ret
000175c1: f8 02               B exit
000175c3: bd a4                 clear b32 $r10
000175c5: f8 00                 ret
000175c7: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
000175ca: 33 94 05 0a           bra b8 $r9 0x5 ne 0x175d4
000175ce: 7e da 75 01           lcall 0x175da
000175d2: f8 00                 ret
000175d4: f8 02               B exit
000175d6: bd a4                 clear b32 $r10
000175d8: f8 00                 ret
000175da: b2 a9              C  mov b32 $r9 $r10
000175dc: b2 ba                 mov b32 $r10 $r11
000175de: 98 9b 01              ld b32 $r11 D[$r9+0x4]
000175e1: 7e d4 14 02           lcall 0x214d4
000175e5: f8 00                 ret
000175e7: f9 02              C  mpush $r0
000175e9: b2 b0                 mov b32 $r0 $r11
000175eb: 7e da 75 01           lcall 0x175da
000175ef: b2 0b                 mov b32 $r11 $r0
000175f1: b2 ac                 mov b32 $r12 $r10
000175f3: 0a 0c                 mov $r10 0xc
000175f5: 7e 51 11 02           lcall 0x21151
000175f9: fb 01                 mpopret $r0
000175fb: f9 32              C  mpush $r3
000175fd: 18 a9 28              ld b8 $r9 D[$r10+0x28]
00017600: b2 a0                 mov b32 $r0 $r10
00017602: b2 b3                 mov b32 $r3 $r11
00017604: 33 99 00 ac 00        bra b8 $r9 0x0 e 0x176b0
00017609: 98 a9 08              ld b32 $r9 D[$r10+0x20]
0001760c: 98 ae 0d              ld b32 $r14 D[$r10+0x34]
0001760f: 98 af 0e              ld b32 $r15 D[$r10+0x38]
00017612: 3d d4                 clear b8 $r13
00017614: bb 9b 02              sub b32 $r9 $r11
00017617: bc f9 e9              st b32 D[$r15+$r14*0x4] $r9
0001761a: bd 94                 clear b32 $r9
0001761c: b5 a9 0c              st b32 D[$r10+0x30] $r9
0001761f: 3e 35 76 01           lbra 0x17635
00017623: 98 09 0e            B ld b32 $r9 D[$r0+0x38]
00017626: 98 0f 0c              ld b32 $r15 D[$r0+0x30]
00017629: 10 dd 01              add b8 $r13 $r13 0x1
0001762c: bc 9e 98              ld b32 $r9 D[$r9+$r14*0x4]
0001762f: bc f9 f0              add b32 $r15 $r15 $r9
00017632: b5 0f 0c              st b32 D[$r0+0x30] $r15
00017635: 18 09 28            B ld b8 $r9 D[$r0+0x28]
00017638: c4 de ff              and $r14 $r13 0xff
0001763b: 26 d9                 cmp b8 $r13 $r9
0001763d: f4 08 e6              bra b 0x17623
00017640: 18 0b 29              ld b8 $r11 D[$r0+0x29]
00017643: 98 0a 0c              ld b32 $r10 D[$r0+0x30]
00017646: f0 b4 ff              and $r11 0xff
00017649: 7e 5e 1f 00           lcall 0x1f5e
0001764d: bc 3a a2              sub b32 $r10 $r3 $r10
00017650: b5 0a 0f              st b32 D[$r0+0x3c] $r10
00017653: b2 a2                 mov b32 $r2 $r10
00017655: b0 a6 00              cmp b32 $r10 0x0
00017658: f4 1f 05              bra ge 0x1765d
0001765b: bd 24                 clear b32 $r2
0001765d: 58 0b 15            B ld b16 $r11 D[$r0+0x2a]
00017660: b2 3a                 mov b32 $r10 $r3
00017662: f0 b3 00              sethi $r11 0x0
00017665: 7e da 1f 00           lcall 0x1fda
00017669: 95 a9 0c              shr b32 $r9 $r10 0xc
0001766c: c7 aa 0b              extr $r10 $r10 0xb:0xb
0001766f: bc a9 10              add b32 $r1 $r10 $r9
00017672: a6 12                 cmp b32 $r1 $r2
00017674: f4 18 05              bra ae 0x17679
00017677: b2 21                 mov b32 $r1 $r2
00017679: 58 0b 16            B ld b16 $r11 D[$r0+0x2c]
0001767c: b2 3a                 mov b32 $r10 $r3
0001767e: f0 b3 00              sethi $r11 0x0
00017681: 7e da 1f 00           lcall 0x1fda
00017685: b2 1b                 mov b32 $r11 $r1
00017687: 95 a9 0c              shr b32 $r9 $r10 0xc
0001768a: c7 aa 0b              extr $r10 $r10 0xb:0xb
0001768d: bc a9 a0              add b32 $r10 $r10 $r9
00017690: a6 1a                 cmp b32 $r1 $r10
00017692: f4 0d 05              bra be 0x17697
00017695: b2 ab                 mov b32 $r11 $r10
00017697: 98 09 0d            B ld b32 $r9 D[$r0+0x34]
0001769a: 18 0f 28              ld b8 $r15 D[$r0+0x28]
0001769d: 90 99 01              add b32 $r9 $r9 0x1
000176a0: b5 09 0d              st b32 D[$r0+0x34] $r9
000176a3: f0 f4 ff              and $r15 0xff
000176a6: a6 9f                 cmp b32 $r9 $r15
000176a8: f4 1b 08              bra ne 0x176b0
000176ab: bd 94                 clear b32 $r9
000176ad: b5 09 0d              st b32 D[$r0+0x34] $r9
000176b0: b2 ba               B mov b32 $r10 $r11
000176b2: fb 31                 mpopret $r3
00017f76: f5 30 78 ff        C  add $sp -0x88
00017f7a: 8f 4c 0e 00           mov $r15 0xe4c
00017f7e: f9 82                 mpush $r8
00017f80: bf ff                 ld b32 $r15 D[$r15]
00017f82: fe 49 01              mov $r9 $sp
00017f85: 90 99 a8              add b32 $r9 $r9 0xa8
00017f88: b2 a2                 mov b32 $r2 $r10
00017f8a: a0 9f                 st b32 D[$r9] $r15
00017f8c: 18 a4 78              ld b8 $r4 D[$r10+0x78]
00017f8f: 33 4d 00 31 04        bra b8 $r4 0x0 ne 0x183c0
00017f94: 89 c4 23 00           mov $r9 0x23c4
00017f98: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
00017f9b: 98 9a 19              ld b32 $r10 D[$r9+0x64]
00017f9e: 7e 24 04 03           lcall 0x30424
00017fa2: b0 a1 0a              st b32 D[$sp+0x28] $r10
00017fa5: b3 a9 00 3d 02        bra b32 $r10 0x0 e 0x181e2
00017faa: b4 f0 0a              ld b32 $r15 D[$sp+0x28]
00017fad: 98 f9 01              ld b32 $r9 D[$r15+0x4]
00017fb0: b3 99 00 29 04        bra b32 $r9 0x0 e 0x183d9
00017fb5: bf 99                 ld b32 $r9 D[$r9]
00017fb7: 0b 12                 mov $r11 0x12
00017fb9: f9 95                 call $r9
00017fbb: b2 a6                 mov b32 $r6 $r10
00017fbd: b3 a9 00 25 02        bra b32 $r10 0x0 e 0x181e2
00017fc2: 90 28 d8              add b32 $r8 $r2 0xd8
00017fc5: 90 2b e4              add b32 $r11 $r2 0xe4
00017fc8: b2 8a                 mov b32 $r10 $r8
00017fca: 7e bb 9e 01           lcall 0x19ebb
00017fce: b8 29 45 01 00        add b32 $r9 $r2 0x145
00017fd3: b5 2a 46              st b32 D[$r2+0x118] $r10
00017fd6: 3f 9f                 ld b8 $r15 D[$r9]
00017fd8: 09 ff                 mov $r9 -0x1
00017fda: 26 f9                 cmp b8 $r15 $r9
00017fdc: f4 0b 09              bra e 0x17fe5
00017fdf: 98 29 2d              ld b32 $r9 D[$r2+0xb4]
00017fe2: b5 29 47              st b32 D[$r2+0x11c] $r9
00017fe5: b8 29 5d 01 00      B add b32 $r9 $r2 0x15d
00017fea: 3f 9f                 ld b8 $r15 D[$r9]
00017fec: 09 ff                 mov $r9 -0x1
00017fee: 26 f9                 cmp b8 $r15 $r9
00017ff0: f4 0b 09              bra e 0x17ff9
00017ff3: 98 2f 32              ld b32 $r15 D[$r2+0xc8]
00017ff6: b5 2f 4c              st b32 D[$r2+0x130] $r15
00017ff9: 7e cd 35 03         B lcall 0x335cd
00017ffd: 12 aa 01              sub b8 $r10 $r10 0x1
00018000: 7e 15 36 03           lcall 0x33615
00018004: b2 a0                 mov b32 $r0 $r10
00018006: b3 a9 00 dc 01        bra b32 $r10 0x0 e 0x181e2
0001800b: 0a 01                 mov $r10 0x1
0001800d: 7e 6a 03 03           lcall 0x3036a
00018011: fe 41 01              mov $r1 $sp
00018014: 32 ab                 mov b8 $r11 $r10
00018016: 90 11 2c              add b32 $r1 $r1 0x2c
00018019: b2 0a                 mov b32 $r10 $r0
0001801b: b2 1c                 mov b32 $r12 $r1
0001801d: 7e 95 35 03           lcall 0x33595
00018021: 32 a4                 mov b8 $r4 $r10
00018023: 33 ad 00 9d 03        bra b8 $r10 0x0 ne 0x183c0
00018028: fe 40 01              mov $r0 $sp
0001802b: b2 6a                 mov b32 $r10 $r6
0001802d: 90 00 68              add b32 $r0 $r0 0x68
00018030: b2 0b                 mov b32 $r11 $r0
00018032: 7e 29 08 03           lcall 0x30829
00018036: 32 a4                 mov b8 $r4 $r10
00018038: 33 ad 00 88 03        bra b8 $r10 0x0 ne 0x183c0
0001803d: 98 19 05              ld b32 $r9 D[$r1+0x14]
00018040: bf 0f                 ld b32 $r15 D[$r0]
00018042: b8 99 f4 01 00        add b32 $r9 $r9 0x1f4
00018047: ec 99 e8 03           div $r9 $r9 0x3e8
0001804b: a6 9f                 cmp b32 $r9 $r15
0001804d: f4 0d 05              bra be 0x18052
00018050: b2 f9                 mov b32 $r9 $r15
00018052: a0 09               B st b32 D[$r0] $r9
00018054: b2 8a                 mov b32 $r10 $r8
00018056: bd b4                 clear b32 $r11
00018058: 7e 76 a2 01           lcall 0x1a276
0001805c: 32 a4                 mov b8 $r4 $r10
0001805e: 33 ad 00 62 03        bra b8 $r10 0x0 ne 0x183c0
00018063: 18 29 79              ld b8 $r9 D[$r2+0x79]
00018066: fe 40 01              mov $r0 $sp
00018069: 90 00 68              add b32 $r0 $r0 0x68
0001806c: 33 99 00 ad 01        bra b8 $r9 0x0 e 0x18219
00018071: fe 49 01              mov $r9 $sp
00018074: 90 99 2c              add b32 $r9 $r9 0x2c
00018077: bf 9b                 ld b32 $r11 D[$r9]
00018079: 3d c4                 clear b8 $r12
0001807b: b2 6a                 mov b32 $r10 $r6
0001807d: b8 bb f4 01 00        add b32 $r11 $r11 0x1f4
00018082: ec bb e8 03           div $r11 $r11 0x3e8
00018086: 7e 17 07 03           lcall 0x30717
0001808a: 70 a1 13              st b16 D[$sp+0x26] $r10
0001808d: 7f 0b                 ld b16 $r11 D[$r0]
0001808f: b2 6a                 mov b32 $r10 $r6
00018091: 0c 01                 mov $r12 0x1
00018093: 7e 17 07 03           lcall 0x30717
00018097: 74 f0 13              ld b16 $r15 D[$sp+0x26]
0001809a: 72 a7                 mov b16 $r7 $r10
0001809c: 09 ff                 mov $r9 -0x1
0001809e: 66 f9                 cmp b16 $r15 $r9
000180a0: f5 0b 42 01           bra e 0x181e2
000180a4: 66 a9                 cmp b16 $r10 $r9
000180a6: f5 0b 3c 01           bra e 0x181e2
000180aa: 89 c4 23 00           mov $r9 0x23c4
000180ae: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
000180b1: 98 2b 44              ld b32 $r11 D[$r2+0x110]
000180b4: 98 99 19              ld b32 $r9 D[$r9+0x64]
000180b7: b3 90 01 12           bra b32 $r9 0x1 e 0x180c9
000180bb: b3 9e 00 10 0c        bra b32 $r9 0x1000 ne 0x180c7
000180c0: bc bb b0              add b32 $r11 $r11 $r11
000180c3: 3e c9 80 01           lbra 0x180c9
000180c7: f8 02               B exit
000180c9: fe 49 01            B mov $r9 $sp
000180cc: 90 99 2c              add b32 $r9 $r9 0x2c
000180cf: bf 99                 ld b32 $r9 D[$r9]
000180d1: b8 99 f4 01 00        add b32 $r9 $r9 0x1f4
000180d6: ec 99 e8 03           div $r9 $r9 0x3e8
000180da: a6 b9                 cmp b32 $r11 $r9
000180dc: f4 08 20              bra b 0x180fc
000180df: fe 4f 01              mov $r15 $sp
000180e2: 90 ff 68              add b32 $r15 $r15 0x68
000180e5: bf f9                 ld b32 $r9 D[$r15]
000180e7: a6 b9                 cmp b32 $r11 $r9
000180e9: f4 0c 13              bra a 0x180fc
000180ec: a0 fb                 st b32 D[$r15] $r11
000180ee: b2 6a                 mov b32 $r10 $r6
000180f0: 0c 01                 mov $r12 0x1
000180f2: 7e 17 07 03           lcall 0x30717
000180f6: 72 a0                 mov b16 $r0 $r10
000180f8: 3e 1b 81 01           lbra 0x1811b
000180fc: b2 6a               B mov b32 $r10 $r6
000180fe: 72 7b                 mov b16 $r11 $r7
00018100: 7e a2 07 03           lcall 0x307a2
00018104: fe 49 01              mov $r9 $sp
00018107: f0 a3 00              sethi $r10 0x0
0001810a: 90 99 68              add b32 $r9 $r9 0x68
0001810d: a0 9a                 st b32 D[$r9] $r10
0001810f: 89 ff ff 00           mov $r9 0xffff
00018113: a6 a9                 cmp b32 $r10 $r9
00018115: f5 0b cd 00           bra e 0x181e2
00018119: 72 70                 mov b16 $r0 $r7
0001811b: fe 43 01            B mov $r3 $sp
0001811e: 18 2e 0a              ld b8 $r14 D[$r2+0xa]
00018121: 90 33 68              add b32 $r3 $r3 0x68
00018124: b4 b0 0a              ld b32 $r11 D[$sp+0x28]
00018127: bf 3c                 ld b32 $r12 D[$r3]
00018129: fe 41 01              mov $r1 $sp
0001812c: b2 8a                 mov b32 $r10 $r8
0001812e: 90 11 6c              add b32 $r1 $r1 0x6c
00018131: b2 1d                 mov b32 $r13 $r1
00018133: 7e c6 9f 01           lcall 0x19fc6
00018137: bf 19                 ld b32 $r9 D[$r1]
00018139: 98 25 09              ld b32 $r5 D[$r2+0x24]
0001813c: a6 59                 cmp b32 $r5 $r9
0001813e: f4 0c 4d              bra a 0x1818b
00018141: 3e 00 82 01           lbra 0x18200
00018145: 50 00 01            B add b16 $r0 $r0 0x1
00018148: b2 6a                 mov b32 $r10 $r6
0001814a: 72 0b                 mov b16 $r11 $r0
0001814c: 7e a2 07 03           lcall 0x307a2
00018150: e4 a9 ff ff           and $r9 $r10 0xffff
00018154: b0 91 1a              st b32 D[$sp+0x68] $r9
00018157: 72 a1                 mov b16 $r1 $r10
00018159: 8f ff ff 00           mov $r15 0xffff
0001815d: a6 9f                 cmp b32 $r9 $r15
0001815f: f5 0b 83 00           bra e 0x181e2
00018163: b2 3b                 mov b32 $r11 $r3
00018165: fe 4a 01              mov $r10 $sp
00018168: 0c 34                 mov $r12 0x34
0001816a: 90 aa 74              add b32 $r10 $r10 0x74
0001816d: 7e 3f 0d 00           lcall 0xd3f
00018171: b4 b0 0a              ld b32 $r11 D[$sp+0x28]
00018174: 18 2e 0a              ld b8 $r14 D[$r2+0xa]
00018177: fe 4d 01              mov $r13 $sp
0001817a: b2 8a                 mov b32 $r10 $r8
0001817c: e4 1c ff ff           and $r12 $r1 0xffff
00018180: 90 dd 6c              add b32 $r13 $r13 0x6c
00018183: 7e c6 9f 01           lcall 0x19fc6
00018187: 3e 90 81 01           lbra 0x18190
0001818b: b8 23 10 01 00      B add b32 $r3 $r2 0x110
00018190: b4 90 1b            B ld b32 $r9 D[$sp+0x6c]
00018193: a6 59                 cmp b32 $r5 $r9
00018195: f4 0d 08              bra be 0x1819d
00018198: 66 70                 cmp b16 $r7 $r0
0001819a: f4 0c ab              bra a 0x18145
0001819d: a6 59               B cmp b32 $r5 $r9
0001819f: f5 18 c4 00           bra ae 0x18263
000181a3: 52 0b 01              sub b16 $r11 $r0 0x1
000181a6: b2 6a                 mov b32 $r10 $r6
000181a8: 7e a2 07 03           lcall 0x307a2
000181ac: fe 49 01              mov $r9 $sp
000181af: f0 a3 00              sethi $r10 0x0
000181b2: 90 99 68              add b32 $r9 $r9 0x68
000181b5: fe 4b 01              mov $r11 $sp
000181b8: a0 9a                 st b32 D[$r9] $r10
000181ba: 90 bb 74              add b32 $r11 $r11 0x74
000181bd: b8 2a 10 01 00        add b32 $r10 $r2 0x110
000181c2: 0c 34                 mov $r12 0x34
000181c4: 7e 3f 0d 00           lcall 0xd3f
000181c8: 3e 63 82 01           lbra 0x18263
000181cc: 52 00 01            B sub b16 $r0 $r0 0x1
000181cf: b2 6a                 mov b32 $r10 $r6
000181d1: 72 0b                 mov b16 $r11 $r0
000181d3: 7e a2 07 03           lcall 0x307a2
000181d7: e4 a9 ff ff           and $r9 $r10 0xffff
000181db: a0 79                 st b32 D[$r7] $r9
000181dd: a6 93                 cmp b32 $r9 $r3
000181df: f4 1b 0b              bra ne 0x181ea
000181e2: f8 02               B exit
000181e4: 04 35                 mov $r4 0x35
000181e6: 3e c0 83 01           lbra 0x183c0
000181ea: 18 2e 0a            B ld b8 $r14 D[$r2+0xa]
000181ed: b4 b0 0a              ld b32 $r11 D[$sp+0x28]
000181f0: e4 ac ff ff           and $r12 $r10 0xffff
000181f4: b2 1d                 mov b32 $r13 $r1
000181f6: b2 8a                 mov b32 $r10 $r8
000181f8: 7e c6 9f 01           lcall 0x19fc6
000181fc: 3e 06 82 01           lbra 0x18206
00018200: b2 37               B mov b32 $r7 $r3
00018202: 83 ff ff 00           mov $r3 0xffff
00018206: bf 19               B ld b32 $r9 D[$r1]
00018208: a6 59                 cmp b32 $r5 $r9
0001820a: f4 18 59              bra ae 0x18263
0001820d: 74 90 13              ld b16 $r9 D[$sp+0x26]
00018210: 66 90                 cmp b16 $r9 $r0
00018212: f4 08 ba              bra b 0x181cc
00018215: 3e 63 82 01           lbra 0x18263
00018219: bf 09               B ld b32 $r9 D[$r0]
0001821b: b2 03                 mov b32 $r3 $r0
0001821d: fe 4f 01              mov $r15 $sp
00018220: fe 40 01              mov $r0 $sp
00018223: 90 ff 72              add b32 $r15 $r15 0x72
00018226: 50 99 01              add b16 $r9 $r9 0x1
00018229: b2 f1                 mov b32 $r1 $r15
0001822b: 60 f9                 st b16 D[$r15] $r9
0001822d: 90 00 6c              add b32 $r0 $r0 0x6c
00018230: 3e 57 82 01           lbra 0x18257
00018234: 7f 19               B ld b16 $r9 D[$r1]
00018236: 18 2e 0a              ld b8 $r14 D[$r2+0xa]
00018239: b4 b0 0a              ld b32 $r11 D[$sp+0x28]
0001823c: b2 8a                 mov b32 $r10 $r8
0001823e: e4 9c ff ff           and $r12 $r9 0xffff
00018242: f0 93 00              sethi $r9 0x0
00018245: b2 0d                 mov b32 $r13 $r0
00018247: a0 39                 st b32 D[$r3] $r9
00018249: 7e c6 9f 01           lcall 0x19fc6
0001824d: 98 2f 09              ld b32 $r15 D[$r2+0x24]
00018250: bf 09                 ld b32 $r9 D[$r0]
00018252: a6 f9                 cmp b32 $r15 $r9
00018254: f4 18 0f              bra ae 0x18263
00018257: b2 6a               B mov b32 $r10 $r6
00018259: b2 1b                 mov b32 $r11 $r1
0001825b: 7e e8 06 03           lcall 0x306e8
0001825f: 33 a0 00 d5           bra b8 $r10 0x0 e 0x18234
00018263: 89 c4 23 00         B mov $r9 0x23c4
00018267: 98 9f 2a              ld b32 $r15 D[$r9+0xa8]
0001826a: fe 49 01              mov $r9 $sp
0001826d: 90 99 68              add b32 $r9 $r9 0x68
00018270: bf 90                 ld b32 $r0 D[$r9]
00018272: 98 f9 19              ld b32 $r9 D[$r15+0x64]
00018275: b3 90 01 15           bra b32 $r9 0x1 e 0x1828a
00018279: b3 9e 00 10 0f        bra b32 $r9 0x1000 ne 0x18288
0001827e: 90 09 01              add b32 $r9 $r0 0x1
00018281: 95 90 01              shr b32 $r0 $r9 0x1
00018284: 3e 8a 82 01           lbra 0x1828a
00018288: f8 02               B exit
0001828a: b5 20 44            B st b32 D[$r2+0x110] $r0
0001828d: 7e cd 35 03           lcall 0x335cd
00018291: 98 2e 16              ld b32 $r14 D[$r2+0x58]
00018294: 32 a3                 mov b8 $r3 $r10
00018296: 09 ff                 mov $r9 -0x1
00018298: a6 09                 cmp b32 $r0 $r9
0001829a: f5 0b 1a 01           bra e 0x183b4
0001829e: a6 e9                 cmp b32 $r14 $r9
000182a0: f4 0b 73              bra e 0x18313
000182a3: 89 c4 23 00           mov $r9 0x23c4
000182a7: 98 9f 2a              ld b32 $r15 D[$r9+0xa8]
000182aa: b8 e9 f4 01 00        add b32 $r9 $r14 0x1f4
000182af: ec 91 e8 03           div $r1 $r9 0x3e8
000182b3: 98 f9 19              ld b32 $r9 D[$r15+0x64]
000182b6: b3 90 01 15           bra b32 $r9 0x1 e 0x182cb
000182ba: b3 9e 00 10 0f        bra b32 $r9 0x1000 ne 0x182c9
000182bf: 90 19 01              add b32 $r9 $r1 0x1
000182c2: 95 91 01              shr b32 $r1 $r9 0x1
000182c5: 3e cb 82 01           lbra 0x182cb
000182c9: f8 02               B exit
000182cb: a6 01               B cmp b32 $r0 $r1
000182cd: f4 0d 24              bra be 0x182f1
000182d0: 58 2b 4e              ld b16 $r11 D[$r2+0x9c]
000182d3: 73 b0 00 1e           bra b16 $r11 0x0 e 0x182f1
000182d7: bc 01 a2              sub b32 $r10 $r0 $r1
000182da: f0 b3 00              sethi $r11 0x0
000182dd: 7e da 1f 00           lcall 0x1fda
000182e1: c7 a9 0b              extr $r9 $r10 0xb:0xb
000182e4: b6 a5 0c              shr b32 $r10 0xc
000182e7: bc a1 a0              add b32 $r10 $r10 $r1
000182ea: bc a9 00              add b32 $r0 $r10 $r9
000182ed: 3e 13 83 01           lbra 0x18313
000182f1: a6 01               B cmp b32 $r0 $r1
000182f3: f4 18 20              bra ae 0x18313
000182f6: 58 2b 4f              ld b16 $r11 D[$r2+0x9e]
000182f9: 73 b0 00 1a           bra b16 $r11 0x0 e 0x18313
000182fd: bc 10 a2              sub b32 $r10 $r1 $r0
00018300: f0 b3 00              sethi $r11 0x0
00018303: 7e da 1f 00           lcall 0x1fda
00018307: c7 a9 0b              extr $r9 $r10 0xb:0xb
0001830a: b6 a5 0c              shr b32 $r10 0xc
0001830d: bc 1a a2              sub b32 $r10 $r1 $r10
00018310: bc a9 02              sub b32 $r0 $r10 $r9
00018313: b2 0a               B mov b32 $r10 $r0
00018315: 4b e8 03              mov $r11 0x3e8
00018318: 7e da 1f 00           lcall 0x1fda
0001831c: 89 c4 23 00           mov $r9 0x23c4
00018320: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
00018323: b2 a0                 mov b32 $r0 $r10
00018325: 98 99 19              ld b32 $r9 D[$r9+0x64]
00018328: b3 90 01 12           bra b32 $r9 0x1 e 0x1833a
0001832c: b3 9e 00 10 0c        bra b32 $r9 0x1000 ne 0x18338
00018331: bc 0a 00              add b32 $r0 $r0 $r10
00018334: 3e 3a 83 01           lbra 0x1833a
00018338: f8 02               B exit
0001833a: 3d a4               B clear b8 $r10
0001833c: 7e 15 36 03           lcall 0x33615
00018340: b2 a1                 mov b32 $r1 $r10
00018342: b3 a0 00 38           bra b32 $r10 0x0 e 0x1837a
00018346: 0a 01                 mov $r10 0x1
00018348: 7e 6a 03 03           lcall 0x3036a
0001834c: 32 ab                 mov b8 $r11 $r10
0001834e: b2 1a                 mov b32 $r10 $r1
00018350: fe 41 01              mov $r1 $sp
00018353: 90 11 2c              add b32 $r1 $r1 0x2c
00018356: b2 1c                 mov b32 $r12 $r1
00018358: 7e 95 35 03           lcall 0x33595
0001835c: 33 a4 00 4e           bra b8 $r10 0x0 ne 0x183aa
00018360: bf 1c                 ld b32 $r12 D[$r1]
00018362: a6 0c                 cmp b32 $r0 $r12
00018364: f4 18 05              bra ae 0x18369
00018367: b2 c0                 mov b32 $r0 $r12
00018369: 7e cd 35 03         B lcall 0x335cd
0001836d: 12 aa 01              sub b8 $r10 $r10 0x1
00018370: 7e 15 36 03           lcall 0x33615
00018374: b2 a1                 mov b32 $r1 $r10
00018376: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x18382
0001837a: f8 02               B exit
0001837c: 0a 35                 mov $r10 0x35
0001837e: 3e ae 83 01           lbra 0x183ae
00018382: 0a 01               B mov $r10 0x1
00018384: 7e 6a 03 03           lcall 0x3036a
00018388: 32 ab                 mov b8 $r11 $r10
0001838a: b2 1a                 mov b32 $r10 $r1
0001838c: fe 41 01              mov $r1 $sp
0001838f: 90 11 2c              add b32 $r1 $r1 0x2c
00018392: b2 1c                 mov b32 $r12 $r1
00018394: 7e 95 35 03           lcall 0x33595
00018398: 33 a4 00 12           bra b8 $r10 0x0 ne 0x183aa
0001839c: 98 1c 05              ld b32 $r12 D[$r1+0x14]
0001839f: a6 0c                 cmp b32 $r0 $r12
000183a1: f4 0d 13              bra be 0x183b4
000183a4: b2 c0                 mov b32 $r0 $r12
000183a6: 3e b4 83 01           lbra 0x183b4
000183aa: 33 a0 00 0a         B bra b8 $r10 0x0 e 0x183b4
000183ae: 32 a4               B mov b8 $r4 $r10
000183b0: 3e c0 83 01           lbra 0x183c0
000183b4: c4 39 ff            B and $r9 $r3 0xff
000183b7: b5 20 16              st b32 D[$r2+0x58] $r0
000183ba: 92 99 01              sub b32 $r9 $r9 0x1
000183bd: b5 29 15              st b32 D[$r2+0x54] $r9
000183c0: fe 49 01            B mov $r9 $sp
000183c3: 90 99 a8              add b32 $r9 $r9 0xa8
000183c6: bf 9f                 ld b32 $r15 D[$r9]
000183c8: 89 4c 0e 00           mov $r9 0xe4c
000183cc: bf 99                 ld b32 $r9 D[$r9]
000183ce: 32 4a                 mov b8 $r10 $r4
000183d0: a6 f9                 cmp b32 $r15 $r9
000183d2: f4 0b 11              bra e 0x183e3
000183d5: 3e df 83 01           lbra 0x183df
000183d9: f8 02               B exit
000183db: 3e e2 81 01           lbra 0x181e2
000183df: 7e fb 20 00         B lcall 0x20fb
000183e3: fb 83 88 00         B mpopaddret $r8 0x88
0001a0f7: 7e e8 89 03           lcall 0x389e8
0001a0fb: 33 a0 00 06           bra b8 $r10 0x0 e 0x1a101
0001a0ff: f8 02                 exit
0001a101: 18 2a 0a            B ld b8 $r10 D[$r2+0xa]
0001a104: 0f ff                 mov $r15 -0x1
0001a106: 26 af                 cmp b8 $r10 $r15
0001a108: f5 0b dd 00           bra e 0x1a1e5
0001a10c: 98 19 11              ld b32 $r9 D[$r1+0x44]
0001a10f: c4 ab ff              and $r11 $r10 0xff
0001a112: bd 04                 clear b32 $r0
0001a114: 8a f0 23 00           mov $r10 0x23f0
0001a118: b0 91 0e              st b32 D[$sp+0x38] $r9
0001a11b: b0 01 0f              st b32 D[$sp+0x3c] $r0
0001a11e: 7e da 25 00           lcall 0x25da
0001a122: b3 a4 00 0a           bra b32 $r10 0x0 ne 0x1a12c
0001a126: f8 02               B exit
0001a128: 3e 59 a2 01           lbra 0x1a259
0001a12c: 34 f0 2b            B ld b8 $r15 D[$sp+0x2b]
0001a12f: 33 f4 00 30           bra b8 $r15 0x0 ne 0x1a15f
0001a133: 49 e8 03              mov $r9 0x3e8
0001a136: b5 50 01              st b32 D[$r5+0x4] $r0
0001a139: a0 59                 st b32 D[$r5] $r9
0001a13b: 98 19 13              ld b32 $r9 D[$r1+0x4c]
0001a13e: bd f4                 clear b32 $r15
0001a140: 94 9b 0c              shl b32 $r11 $r9 0xc
0001a143: ed b9 e8 03           mod $r9 $r11 0x3e8
0001a147: b1 96 f4 01           cmp b32 $r9 0x1f4
0001a14b: f4 0d 05              bra be 0x1a150
0001a14e: 0f 01                 mov $r15 0x1
0001a150: ec bb e8 03         B div $r11 $r11 0x3e8
0001a154: bc fb b0              add b32 $r11 $r15 $r11
0001a157: 7e b4 75 01           lcall 0x175b4
0001a15b: 3e 87 a1 01           lbra 0x1a187
0001a15f: 4f e8 03            B mov $r15 0x3e8
0001a162: b5 50 01              st b32 D[$r5+0x4] $r0
0001a165: a0 5f                 st b32 D[$r5] $r15
0001a167: 98 19 13              ld b32 $r9 D[$r1+0x4c]
0001a16a: bd f4                 clear b32 $r15
0001a16c: 94 9b 0c              shl b32 $r11 $r9 0xc
0001a16f: ed b9 e8 03           mod $r9 $r11 0x3e8
0001a173: b1 96 f4 01           cmp b32 $r9 0x1f4
0001a177: f4 0d 05              bra be 0x1a17c
0001a17a: 0f 01                 mov $r15 0x1
0001a17c: ec bb e8 03         B div $r11 $r11 0x3e8
0001a180: bc fb b0              add b32 $r11 $r15 $r11
0001a183: 7e c7 75 01           lcall 0x175c7
0001a187: a0 4a               B st b32 D[$r4] $r10
0001a189: bd 04                 clear b32 $r0
0001a18b: b2 4a                 mov b32 $r10 $r4
0001a18d: b2 4b                 mov b32 $r11 $r4
0001a18f: b2 5c                 mov b32 $r12 $r5
0001a191: b5 40 01              st b32 D[$r4+0x4] $r0
0001a194: 7e 1a 20 02           lcall 0x2201a
0001a198: b2 4a                 mov b32 $r10 $r4
0001a19a: b2 4b                 mov b32 $r11 $r4
0001a19c: b2 5c                 mov b32 $r12 $r5
0001a19e: b5 50 01              st b32 D[$r5+0x4] $r0
0001a1a1: a0 56                 st b32 D[$r5] $r6
0001a1a3: 7e 1a 20 02           lcall 0x2201a
0001a1a7: b2 4b                 mov b32 $r11 $r4
0001a1a9: fe 4c 01              mov $r12 $sp
0001a1ac: fe 4a 01              mov $r10 $sp
0001a1af: 90 cc 38              add b32 $r12 $r12 0x38
0001a1b2: 90 aa 40              add b32 $r10 $r10 0x40
0001a1b5: 7e 1a 20 02           lcall 0x2201a
0001a1b9: fe 4a 01              mov $r10 $sp
0001a1bc: fe 4b 01              mov $r11 $sp
0001a1bf: 90 aa 50              add b32 $r10 $r10 0x50
0001a1c2: 90 bb 40              add b32 $r11 $r11 0x40
0001a1c5: 0c 18                 mov $r12 0x18
0001a1c7: 7e 4c 20 02           lcall 0x2204c
0001a1cb: b4 90 15              ld b32 $r9 D[$sp+0x54]
0001a1ce: b4 f0 14              ld b32 $r15 D[$sp+0x50]
0001a1d1: b3 90 00 0d           bra b32 $r9 0x0 e 0x1a1de
0001a1d5: 09 ff                 mov $r9 -0x1
0001a1d7: b5 19 14              st b32 D[$r1+0x50] $r9
0001a1da: 3e 24 a2 01           lbra 0x1a224
0001a1de: b5 1f 14            B st b32 D[$r1+0x50] $r15
0001a1e1: 3e 24 a2 01           lbra 0x1a224
0001a1e5: 34 f0 2b            B ld b8 $r15 D[$sp+0x2b]
0001a1e8: 33 f4 00 1a           bra b8 $r15 0x0 ne 0x1a202
0001a1ec: 98 1a 13              ld b32 $r10 D[$r1+0x4c]
0001a1ef: b2 ab                 mov b32 $r11 $r10
0001a1f1: 7e da 1f 00           lcall 0x1fda
0001a1f5: b8 ab f4 01 00        add b32 $r11 $r10 0x1f4
0001a1fa: ec bb e8 03           div $r11 $r11 0x3e8
0001a1fe: 3e 05 a2 01           lbra 0x1a205
0001a202: 98 1b 13            B ld b32 $r11 D[$r1+0x4c]
0001a205: b2 6a               B mov b32 $r10 $r6
0001a207: 7e da 1f 00           lcall 0x1fda
0001a20b: b5 1a 14              st b32 D[$r1+0x50] $r10
0001a20e: 98 1a 11              ld b32 $r10 D[$r1+0x44]
0001a211: 98 1b 14              ld b32 $r11 D[$r1+0x50]
0001a214: 7e da 1f 00           lcall 0x1fda
0001a218: 95 a9 0c              shr b32 $r9 $r10 0xc
0001a21b: c7 aa 0b              extr $r10 $r10 0xb:0xb
0001a21e: bc a9 a0              add b32 $r10 $r10 $r9
0001a221: b5 1a 14              st b32 D[$r1+0x50] $r10
0001a224: 98 1f 14            B ld b32 $r15 D[$r1+0x50]
0001a227: 98 19 12              ld b32 $r9 D[$r1+0x48]
0001a22a: bc 9f 90              add b32 $r9 $r9 $r15
0001a22d: b4 f0 0c              ld b32 $r15 D[$sp+0x30]
0001a230: bc f9 f0              add b32 $r15 $r15 $r9
0001a233: b0 f1 0c              st b32 D[$sp+0x30] $r15
0001a236: b5 19 14              st b32 D[$r1+0x50] $r9
0001a239: 90 33 01            B add b32 $r3 $r3 0x1
0001a23c: 90 77 18              add b32 $r7 $r7 0x18
0001a23f: 90 11 14              add b32 $r1 $r1 0x14
0001a242: b3 3d 02 06 fe        bra b32 $r3 0x2 ne 0x1a048
0001a247: b4 f0 0c              ld b32 $r15 D[$sp+0x30]
0001a24a: b4 90 0b              ld b32 $r9 D[$sp+0x2c]
0001a24d: a0 9f                 st b32 D[$r9] $r15
0001a24f: 3e 59 a2 01           lbra 0x1a259
0001a471: f4 30 dc           C  add $sp -0x24
0001a474: 8f 4c 0e 00           mov $r15 0xe4c
0001a478: f9 52                 mpush $r5
0001a47a: bf ff                 ld b32 $r15 D[$r15]
0001a47c: fe 49 01              mov $r9 $sp
0001a47f: 90 99 38              add b32 $r9 $r9 0x38
0001a482: c4 c0 ff              and $r0 $r12 0xff
0001a485: a0 9f                 st b32 D[$r9] $r15
0001a487: bc 00 90              add b32 $r9 $r0 $r0
0001a48a: bc 90 20              add b32 $r2 $r9 $r0
0001a48d: 94 29 03              shl b32 $r9 $r2 0x3
0001a490: bc a9 90              add b32 $r9 $r10 $r9
0001a493: 18 99 6d              ld b8 $r9 D[$r9+0x6d]
0001a496: b2 a3                 mov b32 $r3 $r10
0001a498: b2 b1                 mov b32 $r1 $r11
0001a49a: 32 d5                 mov b8 $r5 $r13
0001a49c: f0 94 ff              and $r9 0xff
0001a49f: 8a 9c 22 00           mov $r10 0x229c
0001a4a3: 72 9b                 mov b16 $r11 $r9
0001a4a5: 7e da 25 00           lcall 0x25da
0001a4a9: b3 a4 00 0a           bra b32 $r10 0x0 ne 0x1a4b3
0001a4ad: f8 02                 exit
0001a4af: 3e 55 a6 01           lbra 0x1a655
0001a4b3: 90 29 01            B add b32 $r9 $r2 0x1
0001a4b6: b6 94 03              shl b32 $r9 0x3
0001a4b9: 90 0f 01              add b32 $r15 $r0 0x1
0001a4bc: bc 39 40              add b32 $r4 $r3 $r9
0001a4bf: bc ff 90              add b32 $r9 $r15 $r15
0001a4c2: bc 9f 90              add b32 $r9 $r9 $r15
0001a4c5: b6 94 02              shl b32 $r9 0x2
0001a4c8: 98 4f 1b              ld b32 $r15 D[$r4+0x6c]
0001a4cb: bc 19 30              add b32 $r3 $r1 $r9
0001a4ce: bf 39                 ld b32 $r9 D[$r3]
0001a4d0: 18 aa 0a              ld b8 $r10 D[$r10+0xa]
0001a4d3: a6 f9                 cmp b32 $r15 $r9
0001a4d5: f5 08 7e 01           bra b 0x1a653
0001a4d9: bf 19                 ld b32 $r9 D[$r1]
0001a4db: b3 99 00 78 01        bra b32 $r9 0x0 e 0x1a653
0001a4e0: 94 29 02              shl b32 $r9 $r2 0x2
0001a4e3: bc 19 20              add b32 $r2 $r1 $r9
0001a4e6: 98 29 04              ld b32 $r9 D[$r2+0x10]
0001a4e9: b3 99 00 6a 01        bra b32 $r9 0x0 e 0x1a653
0001a4ee: b5 2f 05              st b32 D[$r2+0x14] $r15
0001a4f1: 09 ff                 mov $r9 -0x1
0001a4f3: 26 a9                 cmp b8 $r10 $r9
0001a4f5: f5 0b f3 00           bra e 0x1a5e8
0001a4f9: 49 e8 03              mov $r9 0x3e8
0001a4fc: fe 4f 01              mov $r15 $sp
0001a4ff: 90 ff 30              add b32 $r15 $r15 0x30
0001a502: a0 f9                 st b32 D[$r15] $r9
0001a504: bd 94                 clear b32 $r9
0001a506: c4 ab ff              and $r11 $r10 0xff
0001a509: b5 f9 01              st b32 D[$r15+0x4] $r9
0001a50c: 8a f0 23 00           mov $r10 0x23f0
0001a510: 7e da 25 00           lcall 0x25da
0001a514: b2 a0                 mov b32 $r0 $r10
0001a516: b3 a4 00 0a           bra b32 $r10 0x0 ne 0x1a520
0001a51a: f8 02                 exit
0001a51c: 3e 53 a6 01           lbra 0x1a653
0001a520: bf 1e               B ld b32 $r14 D[$r1]
0001a522: bf 3b                 ld b32 $r11 D[$r3]
0001a524: 98 49 1b              ld b32 $r9 D[$r4+0x6c]
0001a527: 92 ec 00              sub b32 $r12 $r14 0x0
0001a52a: bd d4                 clear b32 $r13
0001a52c: b6 e5 01              shr b32 $r14 0x1
0001a52f: bb 9b 02              sub b32 $r9 $r11
0001a532: bd f4                 clear b32 $r15
0001a534: 95 9b 08              shr b32 $r11 $r9 0x8
0001a537: 94 9a 18              shl b32 $r10 $r9 0x18
0001a53a: bc ae a0              add b32 $r10 $r10 $r14
0001a53d: bc bf b1              adc b32 $r11 $r11 $r15
0001a540: 7e df 20 02           lcall 0x220df
0001a544: fe 49 01              mov $r9 $sp
0001a547: 90 99 28              add b32 $r9 $r9 0x28
0001a54a: b5 9b 01              st b32 D[$r9+0x4] $r11
0001a54d: a0 9a                 st b32 D[$r9] $r10
0001a54f: 98 29 04              ld b32 $r9 D[$r2+0x10]
0001a552: 33 54 00 27           bra b8 $r5 0x0 ne 0x1a579
0001a556: 94 9b 0c              shl b32 $r11 $r9 0xc
0001a559: bd f4                 clear b32 $r15
0001a55b: ed b9 e8 03           mod $r9 $r11 0x3e8
0001a55f: b1 96 f4 01           cmp b32 $r9 0x1f4
0001a563: f4 0d 05              bra be 0x1a568
0001a566: 0f 01                 mov $r15 0x1
0001a568: ec bb e8 03         B div $r11 $r11 0x3e8
0001a56c: b2 0a                 mov b32 $r10 $r0
0001a56e: bc fb b0              add b32 $r11 $r15 $r11
0001a571: 7e b4 75 01           lcall 0x175b4
0001a575: 3e 98 a5 01           lbra 0x1a598
0001a579: 94 9b 0c            B shl b32 $r11 $r9 0xc
0001a57c: bd f4                 clear b32 $r15
0001a57e: ed b9 e8 03           mod $r9 $r11 0x3e8
0001a582: b1 96 f4 01           cmp b32 $r9 0x1f4
0001a586: f4 0d 05              bra be 0x1a58b
0001a589: 0f 01                 mov $r15 0x1
0001a58b: ec bb e8 03         B div $r11 $r11 0x3e8
0001a58f: b2 0a                 mov b32 $r10 $r0
0001a591: bc fb b0              add b32 $r11 $r15 $r11
0001a594: 7e c7 75 01           lcall 0x175c7
0001a598: bd f4               B clear b32 $r15
0001a59a: fe 49 01              mov $r9 $sp
0001a59d: 90 99 20              add b32 $r9 $r9 0x20
0001a5a0: fe 4c 01              mov $r12 $sp
0001a5a3: a0 9a                 st b32 D[$r9] $r10
0001a5a5: b5 9f 01              st b32 D[$r9+0x4] $r15
0001a5a8: 90 cc 30              add b32 $r12 $r12 0x30
0001a5ab: b2 9a                 mov b32 $r10 $r9
0001a5ad: b2 9b                 mov b32 $r11 $r9
0001a5af: 7e 1a 20 02           lcall 0x2201a
0001a5b3: fe 4c 01              mov $r12 $sp
0001a5b6: 90 cc 20              add b32 $r12 $r12 0x20
0001a5b9: bf c9                 ld b32 $r9 D[$r12]
0001a5bb: 98 cf 01              ld b32 $r15 D[$r12+0x4]
0001a5be: fd 9f 05              or $r9 $r15
0001a5c1: f5 0b 92 00           bra e 0x1a653
0001a5c5: fe 40 01              mov $r0 $sp
0001a5c8: fe 4b 01              mov $r11 $sp
0001a5cb: 90 00 18              add b32 $r0 $r0 0x18
0001a5ce: 90 bb 28              add b32 $r11 $r11 0x28
0001a5d1: b2 0a                 mov b32 $r10 $r0
0001a5d3: 7e 90 20 02           lcall 0x22090
0001a5d7: 98 09 01              ld b32 $r9 D[$r0+0x4]
0001a5da: 0a ff                 mov $r10 -0x1
0001a5dc: bf 00                 ld b32 $r0 D[$r0]
0001a5de: b3 94 00 77           bra b32 $r9 0x0 ne 0x1a655
0001a5e2: b2 0a                 mov b32 $r10 $r0
0001a5e4: 3e 55 a6 01           lbra 0x1a655
0001a5e8: bf 3f               B ld b32 $r15 D[$r3]
0001a5ea: 98 49 1b              ld b32 $r9 D[$r4+0x6c]
0001a5ed: bf 1a                 ld b32 $r10 D[$r1]
0001a5ef: bd e4                 clear b32 $r14
0001a5f1: bb 9f 02              sub b32 $r9 $r15
0001a5f4: 95 af 01              shr b32 $r15 $r10 0x1
0001a5f7: 94 9b 0c              shl b32 $r11 $r9 0xc
0001a5fa: ff ba 9d              mod $r9 $r11 $r10
0001a5fd: a6 9f                 cmp b32 $r9 $r15
0001a5ff: f4 0d 05              bra be 0x1a604
0001a602: 0e 01                 mov $r14 0x1
0001a604: ff ba 9c            B div $r9 $r11 $r10
0001a607: bc e9 20              add b32 $r2 $r14 $r9
0001a60a: bc 00 90              add b32 $r9 $r0 $r0
0001a60d: 33 54 00 2d           bra b8 $r5 0x0 ne 0x1a63a
0001a611: bc 90 90              add b32 $r9 $r9 $r0
0001a614: b6 94 02              shl b32 $r9 0x2
0001a617: bc 19 90              add b32 $r9 $r1 $r9
0001a61a: 98 9a 04              ld b32 $r10 D[$r9+0x10]
0001a61d: b2 ab                 mov b32 $r11 $r10
0001a61f: 7e da 1f 00           lcall 0x1fda
0001a623: b8 aa f4 01 00        add b32 $r10 $r10 0x1f4
0001a628: ec a9 e8 03           div $r9 $r10 0x3e8
0001a62c: ec aa d0 07           div $r10 $r10 0x7d0
0001a630: bc 2a a0              add b32 $r10 $r2 $r10
0001a633: ff a9 ac              div $r10 $r10 $r9
0001a636: 3e 55 a6 01           lbra 0x1a655
0001a63a: bc 90 90            B add b32 $r9 $r9 $r0
0001a63d: b6 94 02              shl b32 $r9 0x2
0001a640: bc 19 90              add b32 $r9 $r1 $r9
0001a643: 98 9f 04              ld b32 $r15 D[$r9+0x10]
0001a646: 95 f9 01              shr b32 $r9 $r15 0x1
0001a649: bc 29 90              add b32 $r9 $r2 $r9
0001a64c: ff 9f ac              div $r10 $r9 $r15
0001a64f: 3e 55 a6 01           lbra 0x1a655
0001a653: bd a4               B clear b32 $r10
0001a655: fe 49 01            B mov $r9 $sp
0001a658: 90 99 38              add b32 $r9 $r9 0x38
0001d045: f9 12              C  mpush $r1
0001d047: 18 a1 0b              ld b8 $r1 D[$r10+0xb]
0001d04a: b2 a0                 mov b32 $r0 $r10
0001d04c: 33 10 00 0a           bra b8 $r1 0x0 e 0x1d056
0001d050: f8 02                 exit
0001d052: 3e 60 d0 01           lbra 0x1d060
0001d056: 98 ab 06            B ld b32 $r11 D[$r10+0x18]
0001d059: 7e fb 75 01           lcall 0x175fb
0001d05d: b5 0a 09              st b32 D[$r0+0x24] $r10
0001d060: 32 1a               B mov b8 $r10 $r1
0001d062: fb 11                 mpopret $r1
0001d064: 8a dc 24 00        C  mov $r10 0x24dc
0001d068: 7e 17 1a 00           lcall 0x1a17
0001d06c: f8 00                 ret
0001d06e: f9 32              C  mpush $r3
0001d070: 89 c4 23 00           mov $r9 0x23c4
0001d074: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
0001d077: f4 30 ec              add $sp -0x14
0001d07a: 18 9b 5d              ld b8 $r11 D[$r9+0x5d]
0001d07d: 58 99 2c              ld b16 $r9 D[$r9+0x58]
0001d080: e0 91 e8 03           mulu $r1 $r9 0x3e8
0001d084: 33 b4 00 06           bra b8 $r11 0x0 ne 0x1d08a
0001d088: f8 02                 exit
0001d08a: 83 dc 24 00         B mov $r3 0x24dc
0001d08e: 18 32 01              ld b8 $r2 D[$r3+0x1]
0001d091: 33 24 00 41           bra b8 $r2 0x0 ne 0x1d0d2
0001d095: 40 36 00              mov $r0 0x36
0001d098: f1 03 00 00           sethi $r0 0x0
0001d09c: 09 06                 mov $r9 0x6
0001d09e: f0 b4 ff              and $r11 0xff
0001d0a1: 30 91 00              st b8 D[$sp] $r9
0001d0a4: b0 11 01              st b32 D[$sp+0x4] $r1
0001d0a7: b2 1a                 mov b32 $r10 $r1
0001d0a9: 7e da 1f 00           lcall 0x1fda
0001d0ad: 09 09                 mov $r9 0x9
0001d0af: b0 a1 02              st b32 D[$sp+0x8] $r10
0001d0b2: 32 0d                 mov b8 $r13 $r0
0001d0b4: 0b 15                 mov $r11 0x15
0001d0b6: 0c 02                 mov $r12 0x2
0001d0b8: 8e 6e c0 01           mov $r14 0x1c06e
0001d0bc: 30 21 0c              st b8 D[$sp+0xc] $r2
0001d0bf: 30 91 10              st b8 D[$sp+0x10] $r9
0001d0c2: b2 3a                 mov b32 $r10 $r3
0001eedf: 98 09 08              ld b32 $r9 D[$r0+0x20]
0001eee2: 3d f4                 clear b8 $r15
0001eee4: b5 19 03              st b32 D[$r1+0xc] $r9
0001eee7: 98 0d 09              ld b32 $r13 D[$r0+0x24]
0001eeea: b5 1d 04              st b32 D[$r1+0x10] $r13
0001eeed: 98 09 0c              ld b32 $r9 D[$r0+0x30]
0001eef0: b5 19 17              st b32 D[$r1+0x5c] $r9
0001eef3: 98 0d 0f              ld b32 $r13 D[$r0+0x3c]
0001eef6: b5 1d 18              st b32 D[$r1+0x60] $r13
0001eef9: 18 09 14              ld b8 $r9 D[$r0+0x14]
0001eefc: 35 19 14              st b8 D[$r1+0x14] $r9
0001eeff: 18 0d 15              ld b8 $r13 D[$r0+0x15]
0001ef02: 35 1d 15              st b8 D[$r1+0x15] $r13
0001ef05: 98 09 06              ld b32 $r9 D[$r0+0x18]
0001ef08: b5 19 06              st b32 D[$r1+0x18] $r9
0001ef0b: 3e 23 ef 01           lbra 0x1ef23
0001ef0f: 98 09 07            B ld b32 $r9 D[$r0+0x1c]
0001ef12: 10 ff 01              add b8 $r15 $r15 0x1
0001ef15: bc 9d 90              add b32 $r9 $r9 $r13
0001ef18: bf 9d                 ld b32 $r13 D[$r9]
0001ef1a: b5 ed 05              st b32 D[$r14+0x14] $r13
0001ef1d: 98 99 01              ld b32 $r9 D[$r9+0x4]
0001ef20: b5 e9 06              st b32 D[$r14+0x18] $r9
0001ef23: c4 f9 ff            B and $r9 $r15 0xff
0001ef26: 94 9d 03              shl b32 $r13 $r9 0x3
0001ef29: 90 99 01              add b32 $r9 $r9 0x1
0001ef2c: b6 94 03              shl b32 $r9 0x3
0001ef2f: bc 19 e0              add b32 $r14 $r1 $r9
0001ef32: 18 09 09              ld b8 $r9 D[$r0+0x9]
0001ef35: 26 f9                 cmp b8 $r15 $r9
0001ef37: f4 08 d8              bra b 0x1ef0f
0001ef3a: fb 11               B mpopret $r1
0001ef3c: f4 30 f4              add $sp -0xc
0001ef3f: 8f 4c 0e 00           mov $r15 0xe4c
0001ef43: f9 12                 mpush $r1
0001ef45: bf ff                 ld b32 $r15 D[$r15]
0001ef47: fe 49 01              mov $r9 $sp
0001ef4a: 90 99 10              add b32 $r9 $r9 0x10
0001ef4d: b2 b1                 mov b32 $r1 $r11
0001ef4f: a0 9f                 st b32 D[$r9] $r15
0001ef51: fe 40 01              mov $r0 $sp
0001ef54: bd b4                 clear b32 $r11
0001ef56: 90 00 08              add b32 $r0 $r0 0x8
0001ef59: b2 0a                 mov b32 $r10 $r0
0001f0df: 98 ae 15           C  ld b32 $r14 D[$r10+0x54]
0001f0e2: b2 a9                 mov b32 $r9 $r10
0001f0e4: 0f ff                 mov $r15 -0x1
0001f0e6: 3d a4                 clear b8 $r10
0001f0e8: b5 be 19              st b32 D[$r11+0x64] $r14
0001f0eb: 98 9e 16              ld b32 $r14 D[$r9+0x58]
0001f0ee: b5 bf 1b              st b32 D[$r11+0x6c] $r15
0001f0f1: b5 be 1a              st b32 D[$r11+0x68] $r14
0001f0f4: 98 9e 17              ld b32 $r14 D[$r9+0x5c]
0001f0f7: b5 be 1c              st b32 D[$r11+0x70] $r14
0001f0fa: 98 9e 18              ld b32 $r14 D[$r9+0x60]
0001f0fd: b5 bf 1e              st b32 D[$r11+0x78] $r15
0001f100: b5 be 1d              st b32 D[$r11+0x74] $r14
0001f103: 18 99 6a              ld b8 $r9 D[$r9+0x6a]
0001f106: 35 b9 7c              st b8 D[$r11+0x7c] $r9
0001f109: f8 00                 ret
0001f10b: 18 aa 56           C  ld b8 $r10 D[$r10+0x56]
0001f10e: 35 ba 64              st b8 D[$r11+0x64] $r10
0001f111: 3d a4                 clear b8 $r10
0001f113: f8 00                 ret
0001f115: 3d a4              C  clear b8 $r10
0001f117: f8 00                 ret
0001f119: f9 12              C  mpush $r1
0001f11b: 90 a9 54              add b32 $r9 $r10 0x54
0001f11e: b2 a0                 mov b32 $r0 $r10
0001f120: b2 b1                 mov b32 $r1 $r11
0001f122: b3 90 00 10           bra b32 $r9 0x0 e 0x1f132
0001f126: 90 ba 64              add b32 $r10 $r11 0x64
0001f129: 0c 28                 mov $r12 0x28
0001f12b: 90 0b 7c              add b32 $r11 $r0 0x7c
0001f12e: 7e 3f 0d 00           lcall 0xd3f
0001f132: 90 0a a4            B add b32 $r10 $r0 0xa4
0001f135: 90 1b 8c              add b32 $r11 $r1 0x8c
0001f138: 7e 15 f1 01           lcall 0x1f115
0001f13c: fb 11                 mpopret $r1
0001f13e: f9 12              C  mpush $r1
0001f140: 0c 24                 mov $r12 0x24
0001f142: b2 a0                 mov b32 $r0 $r10
0001f144: b2 b1                 mov b32 $r1 $r11
0001f146: 90 ab 14              add b32 $r11 $r10 0x14
0001f149: 90 1a 04              add b32 $r10 $r1 0x4
0001f14c: 7e 3f 0d 00           lcall 0xd3f
0001f150: 90 1a 28              add b32 $r10 $r1 0x28
0001f153: 90 0b 38              add b32 $r11 $r0 0x38
0001f156: 0c 34                 mov $r12 0x34
0001f158: 7e 3f 0d 00           lcall 0xd3f
0001f15c: 18 0f 6d              ld b8 $r15 D[$r0+0x6d]
0001f15f: 09 ff                 mov $r9 -0x1
0001f161: 26 f9                 cmp b8 $r15 $r9
0001f163: f4 0b 09              bra e 0x1f16c
0001f166: 98 09 1c              ld b32 $r9 D[$r0+0x70]
0001f169: b5 19 17              st b32 D[$r1+0x5c] $r9
0001f16c: 18 0f 85            B ld b8 $r15 D[$r0+0x85]
0001f16f: 09 ff                 mov $r9 -0x1
0001f171: 26 f9                 cmp b8 $r15 $r9
0001f173: f4 0b 09              bra e 0x1f17c
0001f176: 98 00 22              ld b32 $r0 D[$r0+0x88]
0001f179: b5 10 18              st b32 D[$r1+0x60] $r0
0001f17c: 3d a4               B clear b8 $r10
0001f17e: fb 11                 mpopret $r1
0001f180: f9 12              C  mpush $r1
0001f182: b2 a0                 mov b32 $r0 $r10
0001f184: b2 b1                 mov b32 $r1 $r11
0001f186: 7e df f0 01           lcall 0x1f0df
0001f18a: 33 a4 00 0e           bra b8 $r10 0x0 ne 0x1f198
0001f18e: 90 0a d8              add b32 $r10 $r0 0xd8
0001f191: 90 1b 80              add b32 $r11 $r1 0x80
0001f194: 7e 3e f1 01           lcall 0x1f13e
0001f198: fb 11               B mpopret $r1
0001f19a: 3d a4              C  clear b8 $r10
0001f19c: f8 00                 ret
00021120: f9 02              C  mpush $r0
00021122: b0 b6 00              cmp b32 $r11 0x0
00021125: f4 1e 09              bra l 0x2112e
00021128: 3d 04                 clear b8 $r0
0002112a: 3e 33 11 02           lbra 0x21133
0002112e: b9 bb 01            B neg b32 $r11 $r11
00021131: 00 01                 mov $r0 0x1
00021133: b0 c6 00            B cmp b32 $r12 0x0
00021136: f4 1f 0e              bra ge 0x21144
00021139: 30 06 00              cmp b8 $r0 0x0
0002113c: f0 9c 0b              xbit $r9 $flags z
0002113f: b9 cc 01              neg b32 $r12 $r12
00021142: 32 90                 mov b8 $r0 $r9
00021144: 7e 51 11 02         B lcall 0x21151
00021148: 33 00 00 07           bra b8 $r0 0x0 e 0x2114f
0002114c: b9 aa 01              neg b32 $r10 $r10
0002114f: fb 01               B mpopret $r0
00021151: f9 22              C  mpush $r2
00021153: b2 bf                 mov b32 $r15 $r11
00021155: 32 a1                 mov b8 $r1 $r10
00021157: b2 cd                 mov b32 $r13 $r12
00021159: 30 a6 3f              cmp b8 $r10 0x3f
0002115c: f4 0d 0b              bra be 0x21167
0002115f: f8 02                 exit
00021161: bd a4                 clear b32 $r10
00021163: 3e fc 11 02           lbra 0x211fc
00021167: ff cb b0            B mulu $r11 $r12 $r11
0002116a: 95 fc 10              shr b32 $r12 $r15 0x10
0002116d: ff cd 90              mulu $r9 $r12 $r13
00021170: b6 d5 10              shr b32 $r13 0x10
00021173: ff df f0              mulu $r15 $r13 $r15
00021176: e4 da ff ff           and $r10 $r13 0xffff
0002117a: bc f9 90              add b32 $r9 $r15 $r9
0002117d: a6 9f                 cmp b32 $r9 $r15
0002117f: f0 fc 08              xbit $r15 $flags c
00021182: 94 9e 10              shl b32 $r14 $r9 0x10
00021185: b6 f4 10              shl b32 $r15 0x10
00021188: bc eb 20              add b32 $r2 $r14 $r11
0002118b: b6 95 10              shr b32 $r9 0x10
0002118e: e4 cb ff ff           and $r11 $r12 0xffff
00021192: bc f9 00              add b32 $r0 $r15 $r9
00021195: a6 2e                 cmp b32 $r2 $r14
00021197: f4 18 06              bra ae 0x2119d
0002119a: 90 00 01              add b32 $r0 $r0 0x1
0002119d: 7e da 1f 00         B lcall 0x1fda
000211a1: 90 19 1f              add b32 $r9 $r1 0x1f
000211a4: 0f 01                 mov $r15 0x1
000211a6: f0 94 1f              and $r9 0x1f
000211a9: bc 0a d0              add b32 $r13 $r0 $r10
000211ac: bb f9 04              shl b32 $r15 $r9
000211af: 30 16 20              cmp b8 $r1 0x20
000211b2: f4 0d 0f              bra be 0x211c1
000211b5: bc df d0              add b32 $r13 $r13 $r15
000211b8: a6 df                 cmp b32 $r13 $r15
000211ba: f0 9c 08              xbit $r9 $flags c
000211bd: 3e d6 11 02           lbra 0x211d6
000211c1: 33 10 00 1c         B bra b8 $r1 0x0 e 0x211dd
000211c5: bc 2f 20              add b32 $r2 $r2 $r15
000211c8: a6 2f                 cmp b32 $r2 $r15
000211ca: f4 18 06              bra ae 0x211d0
000211cd: 90 dd 01              add b32 $r13 $r13 0x1
000211d0: 33 14 20 0d         B bra b8 $r1 0x20 ne 0x211dd
000211d4: bd 94                 clear b32 $r9
000211d6: b2 d2               B mov b32 $r2 $r13
000211d8: 12 11 20              sub b8 $r1 $r1 0x20
000211db: b2 9d                 mov b32 $r13 $r9
000211dd: c4 1a ff            B and $r10 $r1 0xff
000211e0: bc da 95              shr b32 $r9 $r13 $r10
000211e3: f4 1b 15              bra ne 0x211f8
000211e6: bc 2a f5              shr b32 $r15 $r2 $r10
000211e9: 09 20                 mov $r9 0x20
000211eb: bb 9a 02              sub b32 $r9 $r10
000211ee: bc d9 94              shl b32 $r9 $r13 $r9
000211f1: bc 9f a0              add b32 $r10 $r9 $r15
000211f4: 3e fc 11 02           lbra 0x211fc
000211f8: f8 02               B exit
000211fa: 0a ff                 mov $r10 -0x1
000211fc: fb 21               B mpopret $r2
0002139a: f9 32              C  mpush $r3
0002139c: b0 a6 00              cmp b32 $r10 0x0
0002139f: f4 1e 09              bra l 0x213a8
000213a2: 3d 34                 clear b8 $r3
000213a4: 3e ad 13 02           lbra 0x213ad
000213a8: b9 aa 01            B neg b32 $r10 $r10
000213ab: 03 01                 mov $r3 0x1
000213ad: 89 ce dd 00         B mov $r9 0xddce
000213b1: a6 a9                 cmp b32 $r10 $r9
000213b3: f4 0d 07              bra be 0x213ba
000213b6: f8 02                 exit
000213b8: b2 9a                 mov b32 $r10 $r9
000213ba: 95 af 0c            B shr b32 $r15 $r10 0xc
000213bd: 89 54 be 00           mov $r9 0xbe54
000213c1: e4 a1 ff 0f           and $r1 $r10 0xfff
000213c5: bc 9f 28              ld b32 $r2 D[$r9+$r15*0x4]
000213c8: 4c 00 10              mov $r12 0x1000
000213cb: f4 0b 1f              bra e 0x213ea
000213ce: 00 08                 mov $r0 0x8
000213d0: 4c 00 10              mov $r12 0x1000
000213d3: b2 cb               B mov b32 $r11 $r12
000213d5: ff 10 cc              div $r12 $r1 $r0
000213d8: 0a 0c                 mov $r10 0xc
000213da: 92 00 01              sub b32 $r0 $r0 0x1
000213dd: 7e 51 11 02           lcall 0x21151
000213e1: b8 ac 00 10 00        add b32 $r12 $r10 0x1000
000213e6: b3 04 00 ed           bra b32 $r0 0x0 ne 0x213d3
000213ea: b2 2b               B mov b32 $r11 $r2
000213ec: 0a 0c                 mov $r10 0xc
000213ee: 7e 51 11 02           lcall 0x21151
000213f2: 33 30 00 1e           bra b8 $r3 0x0 e 0x21410
000213f6: df 00 00 00 01        mov $r15 0x1000000
000213fb: 95 a9 01              shr b32 $r9 $r10 0x1
000213fe: ff fa ed              mod $r14 $r15 $r10
00021401: ff fa fc              div $r15 $r15 $r10
00021404: bd a4                 clear b32 $r10
00021406: a6 e9                 cmp b32 $r14 $r9
00021408: f4 0d 05              bra be 0x2140d
0002140b: 0a 01                 mov $r10 0x1
0002140d: bc af a0            B add b32 $r10 $r10 $r15
00021410: fb 31               B mpopret $r3
00021412: f9 32              C  mpush $r3
00021414: b3 a4 00 06           bra b32 $r10 0x0 ne 0x2141a
00021418: f8 02                 exit
0002141a: bd 34               B clear b32 $r3
0002141c: 3e 26 14 02           lbra 0x21426
00021420: bc aa a0            B add b32 $r10 $r10 $r10
00021423: 92 33 01              sub b32 $r3 $r3 0x1
00021426: b1 a6 ff 0f         B cmp b32 $r10 0xfff
0002142a: f4 0d f6              bra be 0x21420
0002142d: 3e 37 14 02           lbra 0x21437
00021431: b6 a5 01            B shr b32 $r10 0x1
00021434: 90 33 01              add b32 $r3 $r3 0x1
00021437: b1 a6 00 20         B cmp b32 $r10 0x2000
0002143b: f4 0c f6              bra a 0x21431
0002143e: b1 a6 3f 18           cmp b32 $r10 0x183f
00021442: f4 0d 15              bra be 0x21457
00021445: b2 ab                 mov b32 $r11 $r10
00021447: 4c 30 09              mov $r12 0x930
0002144a: 0a 0c                 mov $r10 0xc
0002144c: 42 de 08              mov $r2 0x8de
0002144f: 7e 51 11 02           lcall 0x21151
00021453: 3e 72 14 02           lbra 0x21472
00021457: b1 a6 60 12         B cmp b32 $r10 0x1260
0002145b: f4 0c 09              bra a 0x21464
0002145e: bd 24                 clear b32 $r2
00021460: 3e 72 14 02           lbra 0x21472
00021464: b2 ab               B mov b32 $r11 $r10
00021466: 4c 20 0c              mov $r12 0xc20
00021469: 0a 0c                 mov $r10 0xc
0002146b: 42 6f 04              mov $r2 0x46f
0002146e: 7e 51 11 02           lcall 0x21151
00021472: b8 ab 00 10 00      B add b32 $r11 $r10 0x1000
00021477: b8 aa 00 10 02        sub b32 $r10 $r10 0x1000
0002147c: b6 a4 0c              shl b32 $r10 0xc
0002147f: 7e 5e 1f 00           lcall 0x1f5e
00021483: b2 a0                 mov b32 $r0 $r10
00021485: 0a 0c                 mov $r10 0xc
00021487: b2 0b                 mov b32 $r11 $r0
00021489: b2 0c                 mov b32 $r12 $r0
0002148b: 7e 20 11 02           lcall 0x21120
0002148f: 4b bc fb              mov $r11 -0x444
00021492: b2 a1                 mov b32 $r1 $r10
00021494: b2 ac                 mov b32 $r12 $r10
00021496: 0a 0c                 mov $r10 0xc
00021498: 7e 20 11 02           lcall 0x21120
0002149c: bc 00 b0              add b32 $r11 $r0 $r0
0002149f: b8 ac 00 10 00        add b32 $r12 $r10 0x1000
000214a4: 0a 0c                 mov $r10 0xc
000214a6: 7e 20 11 02           lcall 0x21120
000214aa: b2 1c                 mov b32 $r12 $r1
000214ac: 94 a0 0c              shl b32 $r0 $r10 0xc
000214af: 4b 66 f6              mov $r11 -0x99a
000214b2: 0a 0c                 mov $r10 0xc
000214b4: 7e 20 11 02           lcall 0x21120
000214b8: b8 ab 00 10 00        add b32 $r11 $r10 0x1000
000214bd: b2 0a                 mov b32 $r10 $r0
000214bf: 7e 5e 1f 00           lcall 0x1f5e
000214c3: bc 2a 00              add b32 $r0 $r2 $r10
000214c6: 4b 17 0b              mov $r11 0xb17
000214c9: b2 3a                 mov b32 $r10 $r3
000214cb: 7e da 1f 00           lcall 0x1fda
000214cf: bc 0a a0              add b32 $r10 $r0 $r10
000214d2: fb 31                 mpopret $r3
000214d4: f9 12              C  mpush $r1
000214d6: b2 b0                 mov b32 $r0 $r11
000214d8: b3 a0 00 55           bra b32 $r10 0x0 e 0x2152d
000214dc: b3 b4 00 0b           bra b32 $r11 0x0 ne 0x214e7
000214e0: 4a 00 10              mov $r10 0x1000
000214e3: 3e 2d 15 02           lbra 0x2152d
000214e7: b3 ba 00 10 46      B bra b32 $r11 0x1000 e 0x2152d
000214ec: b0 b6 00              cmp b32 $r11 0x0
000214ef: f4 1e 09              bra l 0x214f8
000214f2: 3d 14                 clear b8 $r1
000214f4: 3e fd 14 02           lbra 0x214fd
000214f8: b9 b0 01            B neg b32 $r0 $r11
000214fb: 01 01                 mov $r1 0x1
000214fd: 7e 12 14 02         B lcall 0x21412
00021501: b2 0b                 mov b32 $r11 $r0
00021503: b2 ac                 mov b32 $r12 $r10
00021505: 0a 0c                 mov $r10 0xc
00021507: 7e 20 11 02           lcall 0x21120
0002150b: 7e 9a 13 02           lcall 0x2139a
0002150f: 33 10 00 1e           bra b8 $r1 0x0 e 0x2152d
00021513: df 00 00 00 01        mov $r15 0x1000000
00021518: 95 a9 01              shr b32 $r9 $r10 0x1
0002151b: ff fa ed              mod $r14 $r15 $r10
0002151e: ff fa fc              div $r15 $r15 $r10
00021521: bd a4                 clear b32 $r10
00021523: a6 e9                 cmp b32 $r14 $r9
00021525: f4 0d 05              bra be 0x2152a
00021528: 0a 01                 mov $r10 0x1
0002152a: bc af a0            B add b32 $r10 $r10 $r15
0002152d: fb 11               B mpopret $r1
00022090: f4 30 f8           C  add $sp -0x8
00022093: f9 12                 mpush $r1
00022095: 98 b1 01              ld b32 $r1 D[$r11+0x4]
00022098: bf be                 ld b32 $r14 D[$r11]
0002209a: 98 bf 01              ld b32 $r15 D[$r11+0x4]
0002209d: b2 c0                 mov b32 $r0 $r12
0002209f: fe 49 01              mov $r9 $sp
000220a2: 98 cd 01              ld b32 $r13 D[$r12+0x4]
000220a5: bf cc                 ld b32 $r12 D[$r12]
000220a7: 90 99 08              add b32 $r9 $r9 0x8
000220aa: 95 dd 01              shr b32 $r13 $r13 0x1
000220ad: 9d cc 01              shrc b32 $r12 $r12 0x1
000220b0: bc ce c0              add b32 $r12 $r12 $r14
000220b3: bc df d1              adc b32 $r13 $r13 $r15
000220b6: b5 9d 01              st b32 D[$r9+0x4] $r13
000220b9: a0 9c                 st b32 D[$r9] $r12
000220bb: a6 1d                 cmp b32 $r1 $r13
000220bd: f4 0c 0d              bra a 0x220ca
000220c0: f4 1b 10              bra ne 0x220d0
000220c3: bf b9                 ld b32 $r9 D[$r11]
000220c5: a6 9c                 cmp b32 $r9 $r12
000220c7: f4 0d 09              bra be 0x220d0
000220ca: b2 0c               B mov b32 $r12 $r0
000220cc: 3e d8 20 02           lbra 0x220d8
000220d0: fe 4b 01            B mov $r11 $sp
000220d3: b2 0c                 mov b32 $r12 $r0
000220d5: 90 bb 08              add b32 $r11 $r11 0x8
000220d8: 7e 63 20 02         B lcall 0x22063
000220dc: fb 15 08              mpopaddret $r1 0x8
