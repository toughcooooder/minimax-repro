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
0001c502: 98 91 1a              ld b32 $r1 D[$r9+0x68]
0001c505: 3e 5a c5 01           lbra 0x1c55a
0001c509: b8 10 94 0b 00      B add b32 $r0 $r1 0xb94
0001c50e: b4 a0 10              ld b32 $r10 D[$sp+0x40]
0001c511: bf 0b                 ld b32 $r11 D[$r0]
0001c513: 7e c6 1d 00           lcall 0x1dc6
0001c517: 33 a4 00 41           bra b8 $r10 0x0 ne 0x1c558
0001c51b: b8 12 98 0b 00        add b32 $r2 $r1 0xb98
0001c520: bf 2b               B ld b32 $r11 D[$r2]
0001c522: bf 09                 ld b32 $r9 D[$r0]
0001c524: b4 a0 10              ld b32 $r10 D[$sp+0x40]
0001c527: bc b9 b0              add b32 $r11 $r11 $r9
0001c52a: a0 0b                 st b32 D[$r0] $r11
0001c52c: 7e c6 1d 00           lcall 0x1dc6
0001c530: 33 a0 00 f0           bra b8 $r10 0x0 e 0x1c520
0001c534: 90 1a 04              add b32 $r10 $r1 0x4
0001c537: 7e 6d fe 01           lcall 0x1fe6d
0001c53b: 32 a0                 mov b8 $r0 $r10
0001c53d: 33 a0 00 0a           bra b8 $r10 0x0 e 0x1c547
