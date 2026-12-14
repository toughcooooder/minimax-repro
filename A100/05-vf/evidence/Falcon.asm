0000973c: b3 a0 00 22        C  bra b32 $r10 0x0 e 0x975e
00009740: b3 b0 00 1e           bra b32 $r11 0x0 e 0x975e
00009744: 18 a9 02              ld b8 $r9 D[$r10+0x2]
00009747: 0f 01                 mov $r15 0x1
00009749: 26 9f                 cmp b8 $r9 $r15
0000974b: f4 1b 0d              bra ne 0x9758
0000974e: 7e 00 98 00           lcall 0x9800
00009752: 32 af                 mov b8 $r15 $r10
00009754: 33 a0 00 06           bra b8 $r10 0x0 e 0x975a
00009758: f8 02               B exit
0000975a: 32 fa               B mov b8 $r10 $r15
0000975c: f8 00                 ret
00009800: f9 12              C  mpush $r1
00009802: 18 a9 10              ld b8 $r9 D[$r10+0x10]
00009805: b2 a0                 mov b32 $r0 $r10
00009807: b2 b1                 mov b32 $r1 $r11
00009809: 98 aa 07              ld b32 $r10 D[$r10+0x1c]
0000980c: 33 90 00 14           bra b8 $r9 0x0 e 0x9820
00009810: 18 09 11              ld b8 $r9 D[$r0+0x11]
00009813: 33 90 00 0d           bra b8 $r9 0x0 e 0x9820
00009817: 98 09 05              ld b32 $r9 D[$r0+0x14]
0000981a: a0 b9                 st b32 D[$r11] $r9
0000981c: 3e 33 98 00           lbra 0x9833
00009820: 18 0b 20            B ld b8 $r11 D[$r0+0x20]
00009823: b2 1c                 mov b32 $r12 $r1
00009825: 7e 9d 95 00           lcall 0x959d
00009829: 33 a0 00 0a           bra b8 $r10 0x0 e 0x9833
0000982d: f8 02                 exit
0000982f: 3e 98 98 00           lbra 0x9898
00009833: 58 0a 02            B ld b16 $r10 D[$r0+0x4]
00009836: bf 1b                 ld b32 $r11 D[$r1]
00009838: f0 a2 0f              sext $r10 0xf
0000983b: 7e da 1f 00           lcall 0x1fda
0000983f: b2 ae                 mov b32 $r14 $r10
00009841: 95 a9 1f              shr b32 $r9 $r10 0x1f
00009844: b3 90 01 0a           bra b32 $r9 0x1 e 0x984e
00009848: bd d4                 clear b32 $r13
0000984a: 3e 53 98 00           lbra 0x9853
0000984e: dd 00 00 00 ff      B mov $r13 0xff000000
00009853: c4 e9 80            B and $r9 $r14 0x80
00009856: 33 94 00 0a           bra b8 $r9 0x0 ne 0x9860
0000985a: bd a4                 clear b32 $r10
0000985c: 3e 6a 98 00           lbra 0x986a
00009860: 0a 01               B mov $r10 0x1
00009862: b0 e6 00              cmp b32 $r14 0x0
00009865: f4 1f 05              bra ge 0x986a
00009868: 0a ff                 mov $r10 -0x1
0000986a: 58 0f 03            B ld b16 $r15 D[$r0+0x6]
0000986d: 95 e9 08              shr b32 $r9 $r14 0x8
00009870: ff d9 95              or $r9 $r13 $r9
00009873: f0 f2 0f              sext $r15 0xf
00009876: bc 9f 90              add b32 $r9 $r9 $r15
00009879: bc 9a 90              add b32 $r9 $r9 $r10
0000987c: a0 19                 st b32 D[$r1] $r9
0000987e: 98 0f 02              ld b32 $r15 D[$r0+0x8]
00009881: a6 9f                 cmp b32 $r9 $r15
00009883: f4 1f 05              bra ge 0x9888
00009886: b2 f9                 mov b32 $r9 $r15
00009888: a0 19               B st b32 D[$r1] $r9
0000988a: 98 0a 03              ld b32 $r10 D[$r0+0xc]
0000988d: a6 9a                 cmp b32 $r9 $r10
0000988f: f4 1d 05              bra le 0x9894
00009892: b2 a9                 mov b32 $r9 $r10
00009894: a0 19               B st b32 D[$r1] $r9
00009896: 3d a4                 clear b8 $r10
00009898: fb 11               B mpopret $r1
00014b98: 3f c9                 ld b8 $r9 D[$r12]
00014b9a: 33 90 04 28           bra b8 $r9 0x4 e 0x14bc2
00014b9e: 30 96 04              cmp b8 $r9 0x4
00014ba1: f4 0c 0b              bra a 0x14bac
00014ba4: 33 94 01 3c           bra b8 $r9 0x1 ne 0x14be0
00014ba8: 3e b8 4b 01           lbra 0x14bb8
00014bac: 33 90 05 20         B bra b8 $r9 0x5 e 0x14bcc
00014bb0: 33 94 06 30           bra b8 $r9 0x6 ne 0x14be0
00014bb4: 3e d6 4b 01           lbra 0x14bd6
00014bb8: b2 cd               B mov b32 $r13 $r12
00014bba: 0c 18                 mov $r12 0x18
00014bbc: 7e 28 4c 01           lcall 0x14c28
00014bc0: f8 00                 ret
00014bc2: b2 cd               B mov b32 $r13 $r12
00014bc4: 0c 20                 mov $r12 0x20
00014bc6: 7e 52 4c 01           lcall 0x14c52
00014bca: f8 00                 ret
00014bcc: b2 cd               B mov b32 $r13 $r12
00014bce: 0c 08                 mov $r12 0x8
00014bd0: 7e a0 4d 01           lcall 0x14da0
00014bd4: f8 00                 ret
00014bd6: b2 cd               B mov b32 $r13 $r12
00014bd8: 0c 20                 mov $r12 0x20
00014bda: 7e b8 4d 01           lcall 0x14db8
00014bde: f8 00                 ret
00014be0: f8 02               B exit
00014be2: 0a 01                 mov $r10 0x1
00014be4: f8 00                 ret
00014be6: 7e 39 e8 01        C  lcall 0x1e839
00014bea: f8 00                 ret
00014bec: 7e e6 4b 01        C  lcall 0x14be6
00014bf0: f8 00                 ret
00014bf2: f9 02                 mpush $r0
00014bf4: b2 b0                 mov b32 $r0 $r11
00014bf6: 7e f8 e6 01           lcall 0x1e6f8
00014bfa: 33 a4 00 0e           bra b8 $r10 0x0 ne 0x14c08
00014bfe: 98 00 03              ld b32 $r0 D[$r0+0xc]
00014c01: 89 c4 23 00           mov $r9 0x23c4
00014c05: b5 90 2f              st b32 D[$r9+0xbc] $r0
00014c08: fb 01               B mpopret $r0
00014c0a: f9 12              C  mpush $r1
00014c0c: b2 b1                 mov b32 $r1 $r11
00014c0e: b2 d0                 mov b32 $r0 $r13
00014c10: 7e ec 4b 01           lcall 0x14bec
00014c14: 33 a4 00 12           bra b8 $r10 0x0 ne 0x14c26
00014c18: 58 0f 03              ld b16 $r15 D[$r0+0x6]
00014c1b: bf 19                 ld b32 $r9 D[$r1]
00014c1d: 75 9f 02              st b16 D[$r9+0x4] $r15
00014c20: 58 00 04              ld b16 $r0 D[$r0+0x8]
00014c23: 75 90 03              st b16 D[$r9+0x6] $r0
00014c26: fb 11               B mpopret $r1
00014c28: f9 12              C  mpush $r1
00014c2a: b2 b1                 mov b32 $r1 $r11
00014c2c: b2 d0                 mov b32 $r0 $r13
00014c2e: 7e 0a 4c 01           lcall 0x14c0a
00014c32: 33 a4 00 1e           bra b8 $r10 0x0 ne 0x14c50
00014c36: 98 0f 03              ld b32 $r15 D[$r0+0xc]
00014c39: bf 19                 ld b32 $r9 D[$r1]
00014c3b: b5 9f 02              st b32 D[$r9+0x8] $r15
00014c3e: 98 0f 04              ld b32 $r15 D[$r0+0x10]
00014c41: b5 9f 03              st b32 D[$r9+0xc] $r15
00014c44: 98 0f 05              ld b32 $r15 D[$r0+0x14]
00014c47: b5 9f 04              st b32 D[$r9+0x10] $r15
00014c4a: 98 00 06              ld b32 $r0 D[$r0+0x18]
00014c4d: b5 90 05              st b32 D[$r9+0x14] $r0
00014c50: fb 11               B mpopret $r1
00014c52: f4 30 e8           C  add $sp -0x18
00014c55: 8f 4c 0e 00           mov $r15 0xe4c
00014c59: f9 42                 mpush $r4
00014c5b: bf ff                 ld b32 $r15 D[$r15]
00014c5d: fe 49 01              mov $r9 $sp
00014c60: 90 99 28              add b32 $r9 $r9 0x28
00014c63: b2 b1                 mov b32 $r1 $r11
00014c65: b2 d0                 mov b32 $r0 $r13
00014c67: a0 9f                 st b32 D[$r9] $r15
00014c69: 7e 28 4c 01           lcall 0x14c28
00014c6d: 32 a2                 mov b8 $r2 $r10
00014c6f: 33 ad 00 0f 01        bra b8 $r10 0x0 ne 0x14d7e
00014c74: 18 09 1c              ld b8 $r9 D[$r0+0x1c]
00014c77: bf 13                 ld b32 $r3 D[$r1]
00014c79: 35 39 18              st b8 D[$r3+0x18] $r9
00014c7c: 18 00 1d              ld b8 $r0 D[$r0+0x1d]
00014c7f: 35 30 19              st b8 D[$r3+0x19] $r0
00014c82: 49 1e 00              mov $r9 0x1e
00014c85: f1 93 00 00           sethi $r9 0x0
00014c89: 4e 48 00              mov $r14 0x48
00014c8c: f1 e3 00 00           sethi $r14 0x0
00014c90: 4f 28 00              mov $r15 0x28
00014c93: f1 f3 00 00           sethi $r15 0x0
00014c97: 4d 3a 00              mov $r13 0x3a
00014c9a: f1 d3 00 00           sethi $r13 0x0
00014c9e: 4c 45 00              mov $r12 0x45
00014ca1: f1 c3 00 00           sethi $r12 0x0
00014ca5: 4b 46 00              mov $r11 0x46
00014ca8: f1 b3 00 00           sethi $r11 0x0
00014cac: 40 49 00              mov $r0 0x49
00014caf: f1 03 00 00           sethi $r0 0x0
00014cb3: f0 e4 ff              and $r14 0xff
00014cb6: f0 d4 ff              and $r13 0xff
00014cb9: f0 c4 ff              and $r12 0xff
00014cbc: f0 b4 ff              and $r11 0xff
00014cbf: f0 94 ff              and $r9 0xff
00014cc2: f0 f4 ff              and $r15 0xff
00014cc5: f1 95 00 01           or $r9 0x100
00014cc9: f1 f5 00 01           or $r15 0x100
00014ccd: f0 04 ff              and $r0 0xff
00014cd0: fe 4a 01              mov $r10 $sp
00014cd3: 90 aa 18              add b32 $r10 $r10 0x18
00014cd6: 75 ac 04              st b16 D[$r10+0x8] $r12
00014cd9: 75 ab 05              st b16 D[$r10+0xa] $r11
00014cdc: 60 a9                 st b16 D[$r10] $r9
00014cde: 75 ae 01              st b16 D[$r10+0x2] $r14
00014ce1: 75 af 02              st b16 D[$r10+0x4] $r15
00014ce4: 75 ad 03              st b16 D[$r10+0x6] $r13
00014ce7: 75 a0 06              st b16 D[$r10+0xc] $r0
00014cea: 0b 07                 mov $r11 0x7
00014cec: 3d c4                 clear b8 $r12
00014cee: 7e 02 15 00           lcall 0x1502
00014cf2: 49 8b 00              mov $r9 0x8b
00014cf5: f1 93 00 00           sethi $r9 0x0
00014cf9: f0 94 ff              and $r9 0xff
00014cfc: 0b 01                 mov $r11 0x1
00014cfe: 3d c4                 clear b8 $r12
00014d00: fe 40 01              mov $r0 $sp
00014d03: 90 00 26              add b32 $r0 $r0 0x26
00014d06: 60 09                 st b16 D[$r0] $r9
00014d08: b2 0a                 mov b32 $r10 $r0
00014d0a: 7e 02 15 00           lcall 0x1502
00014d0e: 81 a4 1f 00           mov $r1 0x1fa4
00014d12: 98 1a 0d              ld b32 $r10 D[$r1+0x34]
00014d15: fe 44 01              mov $r4 $sp
00014d18: 90 44 14              add b32 $r4 $r4 0x14
00014d1b: 7e 28 7e 04           lcall 0x47e28
00014d1f: b2 0a                 mov b32 $r10 $r0
00014d21: 0b 01                 mov $r11 0x1
00014d23: 32 bc                 mov b8 $r12 $r11
00014d25: 7e 02 15 00           lcall 0x1502
00014d29: 18 3a 18              ld b8 $r10 D[$r3+0x18]
00014d2c: bd b4                 clear b32 $r11
00014d2e: b2 4c                 mov b32 $r12 $r4
00014d30: 7e 6c 41 02           lcall 0x2416c
00014d34: 32 a2                 mov b8 $r2 $r10
00014d36: 49 8b 00              mov $r9 0x8b
00014d39: f1 93 00 00           sethi $r9 0x0
00014d3d: f0 94 ff              and $r9 0xff
00014d40: 0b 01                 mov $r11 0x1
00014d42: 3d c4                 clear b8 $r12
00014d44: 60 09                 st b16 D[$r0] $r9
00014d46: b2 0a                 mov b32 $r10 $r0
00014d48: 7e 02 15 00           lcall 0x1502
00014d4c: 98 1a 0d              ld b32 $r10 D[$r1+0x34]
00014d4f: 7e 02 7e 04           lcall 0x47e02
00014d53: 0b 01                 mov $r11 0x1
00014d55: b2 0a                 mov b32 $r10 $r0
00014d57: 32 bc                 mov b8 $r12 $r11
00014d59: 7e 02 15 00           lcall 0x1502
00014d5d: 33 20 00 0a           bra b8 $r2 0x0 e 0x14d67
00014d61: f8 02                 exit
00014d63: 3e 70 4d 01           lbra 0x14d70
00014d67: bf 4a               B ld b32 $r10 D[$r4]
00014d69: 7e 63 26 02           lcall 0x22663
00014d6d: b5 3a 07              st b32 D[$r3+0x1c] $r10
00014d70: fe 4a 01            B mov $r10 $sp
00014d73: 0b 07                 mov $r11 0x7
00014d75: 90 aa 18              add b32 $r10 $r10 0x18
00014d78: 0c 01                 mov $r12 0x1
00014d7a: 7e 02 15 00           lcall 0x1502
00014d7e: fe 49 01            B mov $r9 $sp
00014d81: 90 99 28              add b32 $r9 $r9 0x28
00014d84: bf 9f                 ld b32 $r15 D[$r9]
00014d86: 89 4c 0e 00           mov $r9 0xe4c
00014d8a: bf 99                 ld b32 $r9 D[$r9]
00014d8c: 32 2a                 mov b8 $r10 $r2
00014d8e: a6 f9                 cmp b32 $r15 $r9
00014d90: f4 0b 07              bra e 0x14d97
00014d93: 7e fb 20 00           lcall 0x20fb
00014d97: fb 45 18            B mpopaddret $r4 0x18
00014d9a: 7e ec 4b 01        C  lcall 0x14bec
00014d9e: f8 00                 ret
00014da0: f9 12              C  mpush $r1
00014da2: b2 b0                 mov b32 $r0 $r11
00014da4: b2 d1                 mov b32 $r1 $r13
00014da6: 7e 9a 4d 01           lcall 0x14d9a
00014daa: 33 a4 00 0c           bra b8 $r10 0x0 ne 0x14db6
00014dae: bf 09                 ld b32 $r9 D[$r0]
00014db0: 98 11 02              ld b32 $r1 D[$r1+0x8]
00014db3: b5 91 01              st b32 D[$r9+0x4] $r1
00014db6: fb 11               B mpopret $r1
00014db8: f4 30 f4           C  add $sp -0xc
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
00019eef: f4 30 f8           C  add $sp -0x8
00019ef2: 8f 4c 0e 00           mov $r15 0xe4c
00019ef6: f9 82                 mpush $r8
00019ef8: bf ff                 ld b32 $r15 D[$r15]
00019efa: fe 49 01              mov $r9 $sp
00019efd: fe 45 01              mov $r5 $sp
00019f00: 90 99 28              add b32 $r9 $r9 0x28
00019f03: b2 a3                 mov b32 $r3 $r10
00019f05: a0 9f                 st b32 D[$r9] $r15
00019f07: b2 b6                 mov b32 $r6 $r11
00019f09: 32 c7                 mov b8 $r7 $r12
00019f0b: b2 a1                 mov b32 $r1 $r10
00019f0d: b2 b2                 mov b32 $r2 $r11
00019f0f: bd 04                 clear b32 $r0
00019f11: 08 ff                 mov $r8 -0x1
00019f13: 90 55 24              add b32 $r5 $r5 0x24
00019f16: 18 1b 6d            B ld b8 $r11 D[$r1+0x6d]
00019f19: 26 b8                 cmp b8 $r11 $r8
00019f1b: f5 0b 81 00           bra e 0x19f9c
00019f1f: f0 b4 ff              and $r11 0xff
00019f22: 8a 9c 22 00           mov $r10 0x229c
00019f26: 7e da 25 00           lcall 0x25da
00019f2a: b2 a4                 mov b32 $r4 $r10
00019f2c: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x19f38
00019f30: f8 02                 exit
00019f32: 0a 14                 mov $r10 0x14
00019f34: 3e ac 9f 01           lbra 0x19fac
00019f38: 18 39 06            B ld b8 $r9 D[$r3+0x6]
00019f3b: 33 90 00 24           bra b8 $r9 0x0 e 0x19f5f
00019f3f: bc 00 b0              add b32 $r11 $r0 $r0
00019f42: bc b0 b0              add b32 $r11 $r11 $r0
00019f45: b6 b4 03              shl b32 $r11 0x3
00019f48: 90 bb 78              add b32 $r11 $r11 0x78
00019f4b: bc 3b b0              add b32 $r11 $r3 $r11
00019f4e: 7e 17 8a 03           lcall 0x38a17
00019f52: 33 a4 00 36           bra b8 $r10 0x0 ne 0x19f88
00019f56: 98 19 20              ld b32 $r9 D[$r1+0x80]
00019f59: a0 59                 st b32 D[$r5] $r9
00019f5b: 3e 69 9f 01           lbra 0x19f69
00019f5f: b2 5b               B mov b32 $r11 $r5
00019f61: 7e 6a 88 03           lcall 0x3886a
00019f65: 33 a4 00 23           bra b8 $r10 0x0 ne 0x19f88
00019f69: bf 5b               B ld b32 $r11 D[$r5]
00019f6b: 90 09 01              add b32 $r9 $r0 0x1
00019f6e: b2 4a                 mov b32 $r10 $r4
00019f70: bc 99 e0              add b32 $r14 $r9 $r9
00019f73: 32 7c                 mov b8 $r12 $r7
00019f75: bc e9 e0              add b32 $r14 $r14 $r9
00019f78: bd d4                 clear b32 $r13
00019f7a: b6 e4 02              shl b32 $r14 0x2
00019f7d: bc 6e e0              add b32 $r14 $r6 $r14
00019f80: 7e e8 89 03           lcall 0x389e8
00019f84: 33 a0 00 0a           bra b8 $r10 0x0 e 0x19f8e
00019f88: f8 02               B exit
00019f8a: 3e ac 9f 01           lbra 0x19fac
00019f8e: bf 59               B ld b32 $r9 D[$r5]
00019f90: b8 99 f4 01 00        add b32 $r9 $r9 0x1f4
00019f95: ec 99 e8 03           div $r9 $r9 0x3e8
00019f99: b5 29 04              st b32 D[$r2+0x10] $r9
00019f9c: 90 00 01            B add b32 $r0 $r0 0x1
00019f9f: 90 11 18              add b32 $r1 $r1 0x18
00019fa2: 90 22 0c              add b32 $r2 $r2 0xc
00019fa5: b3 0d 02 71 ff        bra b32 $r0 0x2 ne 0x19f16
00019faa: 3d a4                 clear b8 $r10
00019fac: fe 49 01            B mov $r9 $sp
00019faf: 90 99 28              add b32 $r9 $r9 0x28
00019fb2: bf 9f                 ld b32 $r15 D[$r9]
00019fb4: 89 4c 0e 00           mov $r9 0xe4c
00019fb8: bf 99                 ld b32 $r9 D[$r9]
00019fba: a6 f9                 cmp b32 $r15 $r9
00019fbc: f4 0b 07              bra e 0x19fc3
00019fbf: 7e fb 20 00           lcall 0x20fb
00019fc3: fb 85 08            B mpopaddret $r8 0x8
00019fc6: f4 30 b4           C  add $sp -0x4c
00019fc9: 8f 4c 0e 00           mov $r15 0xe4c
00019fcd: f9 82                 mpush $r8
00019fcf: bf ff                 ld b32 $r15 D[$r15]
00019fd1: f4 30 fc              add $sp -0x4
00019fd4: fe 49 01              mov $r9 $sp
00019fd7: 90 99 70              add b32 $r9 $r9 0x70
00019fda: a0 9f                 st b32 D[$r9] $r15
00019fdc: b0 d1 0b              st b32 D[$sp+0x2c] $r13
00019fdf: 30 e1 2b              st b8 D[$sp+0x2b] $r14
00019fe2: b2 a8                 mov b32 $r8 $r10
00019fe4: b2 c0                 mov b32 $r0 $r12
00019fe6: b2 ba                 mov b32 $r10 $r11
00019fe8: b3 b9 00 6b 02        bra b32 $r11 0x0 e 0x1a253
00019fed: 98 b9 01              ld b32 $r9 D[$r11+0x4]
00019ff0: b3 99 00 63 02        bra b32 $r9 0x0 e 0x1a253
00019ff5: bf 99                 ld b32 $r9 D[$r9]
00019ff7: 0b 12                 mov $r11 0x12
00019ff9: f9 95                 call $r9
00019ffb: b0 a1 0d              st b32 D[$sp+0x34] $r10
00019ffe: b3 a9 00 28 01        bra b32 $r10 0x0 e 0x1a126
0001a003: 89 c4 23 00           mov $r9 0x23c4
0001a007: 98 99 2a              ld b32 $r9 D[$r9+0xa8]
0001a00a: 98 99 19              ld b32 $r9 D[$r9+0x64]
0001a00d: b3 90 01 15           bra b32 $r9 0x1 e 0x1a022
0001a011: b3 9e 00 10 0f        bra b32 $r9 0x1000 ne 0x1a020
0001a016: 90 09 01              add b32 $r9 $r0 0x1
0001a019: 95 96 01              shr b32 $r6 $r9 0x1
0001a01c: 3e 24 a0 01           lbra 0x1a024
0001a020: f8 02               B exit
0001a022: b2 06               B mov b32 $r6 $r0
0001a024: fe 49 01            B mov $r9 $sp
0001a027: 3d f4                 clear b8 $r15
0001a029: 90 99 68              add b32 $r9 $r9 0x68
0001a02c: b5 90 01              st b32 D[$r9+0x4] $r0
0001a02f: 20 9f                 st b8 D[$r9] $r15
0001a031: fe 45 01              mov $r5 $sp
0001a034: bd 94                 clear b32 $r9
0001a036: fe 44 01              mov $r4 $sp
0001a039: b2 87                 mov b32 $r7 $r8
0001a03b: b2 81                 mov b32 $r1 $r8
0001a03d: b0 91 0c              st b32 D[$sp+0x30] $r9
0001a040: bd 34                 clear b32 $r3
0001a042: 90 55 58              add b32 $r5 $r5 0x58
0001a045: 90 44 48              add b32 $r4 $r4 0x48
0001a048: 18 7b 6d            B ld b8 $r11 D[$r7+0x6d]
0001a04b: 0f ff                 mov $r15 -0x1
0001a04d: 26 bf                 cmp b8 $r11 $r15
0001a04f: f5 0b ea 01           bra e 0x1a239
0001a053: b4 a0 0d              ld b32 $r10 D[$sp+0x34]
0001a056: bd 94                 clear b32 $r9
0001a058: fe 4d 01              mov $r13 $sp
0001a05b: fe 4e 01              mov $r14 $sp
0001a05e: b0 91 00              st b32 D[$sp] $r9
0001a061: 3d c4                 clear b8 $r12
0001a063: 90 dd 68              add b32 $r13 $r13 0x68
0001a066: 90 ee 60              add b32 $r14 $r14 0x60
0001a069: 7e 5e 08 03           lcall 0x3085e
0001a06d: 33 a4 00 0b           bra b8 $r10 0x0 ne 0x1a078
0001a071: b4 90 18              ld b32 $r9 D[$sp+0x60]
0001a074: b3 94 00 06           bra b32 $r9 0x0 ne 0x1a07a
0001a078: f8 02               B exit
0001a07a: 8f a4 1f 00         B mov $r15 0x1fa4
0001a07e: 98 f9 0a              ld b32 $r9 D[$r15+0x28]
0001a081: b4 00 19              ld b32 $r0 D[$sp+0x64]
0001a084: 98 12 15              ld b32 $r2 D[$r1+0x54]
0001a087: b3 90 00 2c           bra b32 $r9 0x0 e 0x1a0b3
0001a08b: 8a 9c 22 00           mov $r10 0x229c
0001a08f: 72 3b                 mov b16 $r11 $r3
0001a091: 7e da 25 00           lcall 0x25da
0001a095: b3 a0 00 1e           bra b32 $r10 0x0 e 0x1a0b3
0001a099: 89 a4 1f 00           mov $r9 0x1fa4
0001a09d: 98 9f 0a              ld b32 $r15 D[$r9+0x28]
0001a0a0: bc 33 90              add b32 $r9 $r3 $r3
0001a0a3: bc 93 90              add b32 $r9 $r9 $r3
0001a0a6: b6 94 03              shl b32 $r9 0x3
0001a0a9: bc f9 f0              add b32 $r15 $r15 $r9
0001a0ac: 98 fb 65              ld b32 $r11 D[$r15+0x194]
0001a0af: 3e b5 a0 01           lbra 0x1a0b5
0001a0b3: bd b4               B clear b32 $r11
0001a0b5: b2 29               B mov b32 $r9 $r2
0001a0b7: a6 20                 cmp b32 $r2 $r0
0001a0b9: f4 18 05              bra ae 0x1a0be
0001a0bc: b2 09                 mov b32 $r9 $r0
0001a0be: bc b9 00            B add b32 $r0 $r11 $r9
0001a0c1: b8 09 f4 01 00        add b32 $r9 $r0 0x1f4
0001a0c6: ec 99 e8 03           div $r9 $r9 0x3e8
0001a0ca: b5 19 13              st b32 D[$r1+0x4c] $r9
0001a0cd: 18 7b 6d              ld b8 $r11 D[$r7+0x6d]
0001a0d0: 8a 9c 22 00           mov $r10 0x229c
0001a0d4: f0 b4 ff              and $r11 0xff
0001a0d7: 7e da 25 00           lcall 0x25da
0001a0db: b2 a2                 mov b32 $r2 $r10
0001a0dd: b3 a0 00 49           bra b32 $r10 0x0 e 0x1a126
0001a0e1: 18 8c 0a              ld b8 $r12 D[$r8+0xa]
0001a0e4: 94 39 04              shl b32 $r9 $r3 0x4
0001a0e7: 94 3e 02              shl b32 $r14 $r3 0x2
0001a0ea: b2 0b                 mov b32 $r11 $r0
0001a0ec: bc e9 e0              add b32 $r14 $r14 $r9
0001a0ef: bd d4                 clear b32 $r13
0001a0f1: 90 ee 48              add b32 $r14 $r14 0x48
0001a0f4: bc 8e e0              add b32 $r14 $r8 $r14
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
0001a65b: bf 9f                 ld b32 $r15 D[$r9]
0001a65d: 89 4c 0e 00           mov $r9 0xe4c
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
000211fe: f4 30 c4           C  add $sp -0x3c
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
0002152f: f9 22              C  mpush $r2
00021531: b2 a2                 mov b32 $r2 $r10
00021533: b2 d1                 mov b32 $r1 $r13
00021535: b3 d4 00 4d           bra b32 $r13 0x0 ne 0x21582
00021539: f8 02                 exit
0002153b: 00 02                 mov $r0 0x2
0002153d: 3e 7e 15 02           lbra 0x2157e
00021541: 7e 81 16 02         B lcall 0x21681
00021545: 3e 4d 15 02           lbra 0x2154d
00021549: 7e a4 16 02         B lcall 0x216a4
0002154d: 32 a0               B mov b8 $r0 $r10
0002154f: 33 a4 00 10           bra b8 $r10 0x0 ne 0x2155f
00021553: 3e 67 15 02           lbra 0x21567
00021557: f8 02               B exit
00021559: 3d 04                 clear b8 $r0
0002155b: 3e 7e 15 02           lbra 0x2157e
0002155f: f8 02               B exit
00021561: 3e 7e 15 02           lbra 0x2157e
00021565: 3d 04               B clear b8 $r0
00021567: 58 2a 02            B ld b16 $r10 D[$r2+0x4]
0002156a: bf 1b                 ld b32 $r11 D[$r1]
0002156c: f0 a3 00              sethi $r10 0x0
0002156f: 7e da 1f 00           lcall 0x1fda
00021573: 95 a9 0c              shr b32 $r9 $r10 0xc
00021576: c7 aa 0b              extr $r10 $r10 0xb:0xb
00021579: bc a9 a0              add b32 $r10 $r10 $r9
0002157c: a0 1a                 st b32 D[$r1] $r10
0002157e: 32 0a               B mov b8 $r10 $r0
00021580: fb 21                 mpopret $r2
00021582: 18 a9 02            B ld b8 $r9 D[$r10+0x2]
00021585: 33 90 04 c4           bra b8 $r9 0x4 e 0x21549
00021589: 33 90 07 dc           bra b8 $r9 0x7 e 0x21565
0002158d: 33 94 01 ca           bra b8 $r9 0x1 ne 0x21557
00021591: 3e 41 15 02           lbra 0x21541
00021595: f9 02              C  mpush $r0
00021597: b2 d0                 mov b32 $r0 $r13
00021599: 7e 2f 15 02           lcall 0x2152f
0002159d: b3 00 00 0a           bra b32 $r0 0x0 e 0x215a7
000215a1: 3d a4                 clear b8 $r10
000215a3: 3e ab 15 02           lbra 0x215ab
000215a7: f8 02               B exit
000215a9: 0a 02                 mov $r10 0x2
000215ab: fb 01               B mpopret $r0
000215ad: f9 12              C  mpush $r1
000215af: b2 d0                 mov b32 $r0 $r13
000215b1: b2 b1                 mov b32 $r1 $r11
000215b3: 7e 95 15 02           lcall 0x21595
000215b7: b3 04 00 0a           bra b32 $r0 0x0 ne 0x215c1
000215bb: f8 02                 exit
000215bd: 0a 02                 mov $r10 0x2
000215bf: fb 11               B mpopret $r1
000215c1: bf 0b               B ld b32 $r11 D[$r0]
000215c3: b8 1a f4 01 00        add b32 $r10 $r1 0x1f4
000215c8: ec aa e8 03           div $r10 $r10 0x3e8
000215cc: 7e da 1f 00           lcall 0x1fda
000215d0: b8 aa f4 01 00        add b32 $r10 $r10 0x1f4
000215d5: ec aa e8 03           div $r10 $r10 0x3e8
000215d9: a0 0a                 st b32 D[$r0] $r10
000215db: 3d a4                 clear b8 $r10
000215dd: 3e bf 15 02           lbra 0x215bf
000215e1: 32 cf              C  mov b8 $r15 $r12
000215e3: b2 dc                 mov b32 $r12 $r13
000215e5: b2 ed                 mov b32 $r13 $r14
000215e7: b3 a0 00 08           bra b32 $r10 0x0 e 0x215ef
000215eb: b3 e4 00 16           bra b32 $r14 0x0 ne 0x21601
000215ef: f8 02               B exit
000215f1: 0a 02                 mov $r10 0x2
000215f3: f8 00                 ret
000215f5: 7e 95 15 02         B lcall 0x21595
000215f9: f8 00                 ret
000215fb: 7e ad 15 02         B lcall 0x215ad
000215ff: f8 00                 ret
00021601: 33 f0 00 fa         B bra b8 $r15 0x0 e 0x215fb
00021605: 3e f5 15 02           lbra 0x215f5
00021609: f9 52              C  mpush $r5
0002160b: b2 a1                 mov b32 $r1 $r10
0002160d: 98 aa 02              ld b32 $r10 D[$r10+0x8]
00021610: b8 b9 f4 01 00        add b32 $r9 $r11 0x1f4
00021615: ec 99 e8 03           div $r9 $r9 0x3e8
00021619: b2 d2                 mov b32 $r2 $r13
0002161b: b2 e5                 mov b32 $r5 $r14
0002161d: b2 b3                 mov b32 $r3 $r11
0002161f: 94 9e 0c              shl b32 $r14 $r9 0xc
00021622: b2 c4                 mov b32 $r4 $r12
00021624: bd d4                 clear b32 $r13
00021626: ff ea fd              mod $r15 $r14 $r10
00021629: 95 a9 01              shr b32 $r9 $r10 0x1
0002162c: a6 f9                 cmp b32 $r15 $r9
0002162e: f4 0d 05              bra be 0x21633
00021631: 0d 01                 mov $r13 0x1
00021633: 98 1b 03            B ld b32 $r11 D[$r1+0xc]
00021636: ff ea ac              div $r10 $r14 $r10
00021639: bc da a0              add b32 $r10 $r13 $r10
0002163c: 7e d4 14 02           lcall 0x214d4
00021640: 98 1b 05              ld b32 $r11 D[$r1+0x14]
00021643: b2 a0                 mov b32 $r0 $r10
00021645: 98 1a 04              ld b32 $r10 D[$r1+0x10]
00021648: bc 2b b0              add b32 $r11 $r2 $r11
0002164b: b6 b4 04              shl b32 $r11 0x4
0002164e: 7e d4 14 02           lcall 0x214d4
00021652: b2 0b                 mov b32 $r11 $r0
00021654: b2 ac                 mov b32 $r12 $r10
00021656: 0a 0c                 mov $r10 0xc
00021658: 7e 51 11 02           lcall 0x21151
0002165c: b2 4b                 mov b32 $r11 $r4
0002165e: 7e da 1f 00           lcall 0x1fda
00021662: 95 a9 0c              shr b32 $r9 $r10 0xc
00021665: c7 aa 0b              extr $r10 $r10 0xb:0xb
00021668: bc a9 a0              add b32 $r10 $r10 $r9
0002166b: a0 5a                 st b32 D[$r5] $r10
0002166d: b3 30 00 10           bra b32 $r3 0x0 e 0x2167d
00021671: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x2167d
00021675: f8 02                 exit
00021677: 0a 35                 mov $r10 0x35
00021679: 3e 7f 16 02           lbra 0x2167f
0002167d: 3d a4               B clear b8 $r10
0002167f: fb 51               B mpopret $r5
00021681: f9 22              C  mpush $r2
00021683: b2 d2                 mov b32 $r2 $r13
00021685: b2 a0                 mov b32 $r0 $r10
00021687: b2 b1                 mov b32 $r1 $r11
00021689: 3d a4                 clear b8 $r10
0002168b: 7e ec 2f 00           lcall 0x2fec
0002168f: 89 c4 23 00           mov $r9 0x23c4
00021693: 98 9c 2f              ld b32 $r12 D[$r9+0xbc]
00021696: b2 ad                 mov b32 $r13 $r10
00021698: b2 1b                 mov b32 $r11 $r1
0002169a: b2 0a                 mov b32 $r10 $r0
0002169c: b2 2e                 mov b32 $r14 $r2
0002169e: 7e 09 16 02           lcall 0x21609
000216a2: fb 21                 mpopret $r2
000216a4: f4 30 f0           C  add $sp -0x10
000216a7: 8f 4c 0e 00           mov $r15 0xe4c
000216ab: f9 32                 mpush $r3
000216ad: bf ff                 ld b32 $r15 D[$r15]
000216af: fe 49 01              mov $r9 $sp
000216b2: b2 a1                 mov b32 $r1 $r10
000216b4: 90 99 1c              add b32 $r9 $r9 0x1c
000216b7: b2 b2                 mov b32 $r2 $r11
000216b9: b2 d3                 mov b32 $r3 $r13
000216bb: a0 9f                 st b32 D[$r9] $r15
000216bd: 4f 0a 00              mov $r15 0xa
000216c0: f1 f3 00 00           sethi $r15 0x0
000216c4: 4e 41 00              mov $r14 0x41
000216c7: f1 e3 00 00           sethi $r14 0x0
000216cb: 49 16 00              mov $r9 0x16
000216ce: f1 93 00 00           sethi $r9 0x0
000216d2: f0 f4 ff              and $r15 0xff
000216d5: f0 e4 ff              and $r14 0xff
000216d8: f0 94 ff              and $r9 0xff
000216db: f1 95 00 01           or $r9 0x100
000216df: 0b 03                 mov $r11 0x3
000216e1: fe 4a 01              mov $r10 $sp
000216e4: 3d c4                 clear b8 $r12
000216e6: 90 aa 16              add b32 $r10 $r10 0x16
000216e9: 75 a9 02              st b16 D[$r10+0x4] $r9
000216ec: 60 af                 st b16 D[$r10] $r15
000216ee: 75 ae 01              st b16 D[$r10+0x2] $r14
000216f1: 7e 02 15 00           lcall 0x1502
000216f5: 18 1b 19              ld b8 $r11 D[$r1+0x19]
000216f8: 89 1c 25 00           mov $r9 0x251c
000216fc: 98 9a 0f              ld b32 $r10 D[$r9+0x3c]
000216ff: f0 b4 ff              and $r11 0xff
00021702: 7e da 25 00           lcall 0x25da
00021706: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x21712
0002170a: f8 02                 exit
0002170c: 00 14                 mov $r0 0x14
0002170e: 3e 1e 17 02           lbra 0x2171e
00021712: fe 4b 01            B mov $r11 $sp
00021715: 90 bb 10              add b32 $r11 $r11 0x10
00021718: 7e 3c 97 00           lcall 0x973c
0002171c: 32 a0                 mov b8 $r0 $r10
0002171e: fe 4a 01            B mov $r10 $sp
00021721: 0b 03                 mov $r11 0x3
00021723: 90 aa 16              add b32 $r10 $r10 0x16
00021726: 0c 01                 mov $r12 0x1
00021728: 7e 02 15 00           lcall 0x1502
0002172c: 33 00 00 0a           bra b8 $r0 0x0 e 0x21736
00021730: f8 02                 exit
00021732: 3e 4d 17 02           lbra 0x2174d
00021736: fe 49 01            B mov $r9 $sp
00021739: 98 1c 07              ld b32 $r12 D[$r1+0x1c]
0002173c: 90 99 10              add b32 $r9 $r9 0x10
0002173f: bf 9d                 ld b32 $r13 D[$r9]
00021741: b2 1a                 mov b32 $r10 $r1
00021743: b2 2b                 mov b32 $r11 $r2
00021745: b2 3e                 mov b32 $r14 $r3
00021747: 7e 09 16 02           lcall 0x21609
0002174b: 32 a0                 mov b8 $r0 $r10
0002174d: fe 49 01            B mov $r9 $sp
00021750: 90 99 1c              add b32 $r9 $r9 0x1c
00021753: bf 9f                 ld b32 $r15 D[$r9]
00021755: 89 4c 0e 00           mov $r9 0xe4c
00021759: bf 99                 ld b32 $r9 D[$r9]
0002175b: 32 0a                 mov b8 $r10 $r0
0002175d: a6 f9                 cmp b32 $r15 $r9
0002175f: f4 0b 07              bra e 0x21766
00021762: 7e fb 20 00           lcall 0x20fb
00021766: fb 35 10            B mpopaddret $r3 0x10
00021769: f4 30 e0           C  add $sp -0x20
00022663: 7e 9e 2f 02        C  lcall 0x22f9e
00022667: f8 00                 ret
0002416c: f9 22              C  mpush $r2
0002416e: 32 a2                 mov b8 $r2 $r10
00024170: b2 b0                 mov b32 $r0 $r11
00024172: b2 c1                 mov b32 $r1 $r12
00024174: 7e 18 40 02           lcall 0x24018
00024178: b2 af                 mov b32 $r15 $r10
0002417a: b3 a0 00 26           bra b32 $r10 0x0 e 0x241a0
0002417e: b3 00 00 11           bra b32 $r0 0x0 e 0x2418f
00024182: 3f 09                 ld b8 $r9 D[$r0]
00024184: 33 94 10 0b           bra b8 $r9 0x10 ne 0x2418f
00024188: 18 09 04              ld b8 $r9 D[$r0+0x4]
0002418b: 33 94 00 15           bra b8 $r9 0x0 ne 0x241a0
0002418f: 3d 94               B clear b8 $r9
00024191: b2 fa                 mov b32 $r10 $r15
00024193: 32 2b                 mov b8 $r11 $r2
00024195: b2 1c                 mov b32 $r12 $r1
00024197: 35 f9 5c              st b8 D[$r15+0x5c] $r9
0002419a: 7e c4 43 02           lcall 0x243c4
0002419e: fb 21               B mpopret $r2
000241a0: f8 02               B exit
000241a2: f8 02                 exit
000241a4: 0a 02                 mov $r10 0x2
000241a6: 3e 9e 41 02           lbra 0x2419e
00030717: f4 30 f8           C  add $sp -0x8
0003071a: 8f 4c 0e 00           mov $r15 0xe4c
0003071e: f9 52                 mpush $r5
00030720: bf ff                 ld b32 $r15 D[$r15]
00030722: fe 49 01              mov $r9 $sp
00030725: 90 99 1c              add b32 $r9 $r9 0x1c
00030728: b2 a0                 mov b32 $r0 $r10
0003072a: 72 b3                 mov b16 $r3 $r11
0003072c: a0 9f                 st b32 D[$r9] $r15
0003072e: 32 c4                 mov b8 $r4 $r12
00030730: 7e f2 25 00           lcall 0x25f2
00030734: 3d 94                 clear b8 $r9
00030736: b2 a2                 mov b32 $r2 $r10
00030738: fe 41 01              mov $r1 $sp
0003073b: b2 0a                 mov b32 $r10 $r0
0003073d: 90 11 18              add b32 $r1 $r1 0x18
00030740: fe 40 01              mov $r0 $sp
00030743: 05 ff                 mov $r5 -0x1
00030745: 90 00 1b              add b32 $r0 $r0 0x1b
00030748: 60 15                 st b16 D[$r1] $r5
0003074a: 20 09                 st b8 D[$r0] $r9
0003074c: b2 0b                 mov b32 $r11 $r0
0003074e: 7e a5 05 03           lcall 0x305a5
00030752: 33 a4 00 0a           bra b8 $r10 0x0 ne 0x3075c
00030756: 3f 09                 ld b8 $r9 D[$r0]
00030758: 33 94 00 0a           bra b8 $r9 0x0 ne 0x30762
0003075c: f8 02               B exit
0003075e: 3e 77 07 03           lbra 0x30777
00030762: 98 2a 03            B ld b32 $r10 D[$r2+0xc]
00030765: 72 3b                 mov b16 $r11 $r3
00030767: 32 4c                 mov b8 $r12 $r4
00030769: b2 1d                 mov b32 $r13 $r1
0003076b: 7e 94 00 03           lcall 0x30094
0003076f: 33 a0 00 08           bra b8 $r10 0x0 e 0x30777
00030773: f8 02                 exit
00030775: 60 15                 st b16 D[$r1] $r5
00030777: fe 49 01            B mov $r9 $sp
0003077a: 90 99 18              add b32 $r9 $r9 0x18
0003077d: 7f 9a                 ld b16 $r10 D[$r9]
0003077f: 09 ff                 mov $r9 -0x1
00030781: 66 a9                 cmp b16 $r10 $r9
00030783: f4 1b 05              bra ne 0x30788
00030786: f8 02                 exit
00030788: fe 49 01            B mov $r9 $sp
0003078b: 90 99 1c              add b32 $r9 $r9 0x1c
0003078e: bf 9f                 ld b32 $r15 D[$r9]
00030790: 89 4c 0e 00           mov $r9 0xe4c
00030794: bf 99                 ld b32 $r9 D[$r9]
00030796: a6 f9                 cmp b32 $r15 $r9
00030798: f4 0b 07              bra e 0x3079f
0003079b: 7e fb 20 00           lcall 0x20fb
0003079f: fb 55 08            B mpopaddret $r5 0x8
000307a2: f4 30 f8           C  add $sp -0x8
000307a5: 8f 4c 0e 00           mov $r15 0xe4c
000307a9: f9 42                 mpush $r4
000307ab: bf ff                 ld b32 $r15 D[$r15]
000307ad: fe 49 01              mov $r9 $sp
000307b0: 90 99 18              add b32 $r9 $r9 0x18
000307b3: b2 a0                 mov b32 $r0 $r10
000307b5: 72 b3                 mov b16 $r3 $r11
000307b7: a0 9f                 st b32 D[$r9] $r15
000307b9: 7e f2 25 00           lcall 0x25f2
000307bd: 3d 94                 clear b8 $r9
000307bf: b2 a2                 mov b32 $r2 $r10
000307c1: fe 41 01              mov $r1 $sp
000307c4: b2 0a                 mov b32 $r10 $r0
000307c6: 90 11 14              add b32 $r1 $r1 0x14
000307c9: fe 40 01              mov $r0 $sp
000307cc: 04 ff                 mov $r4 -0x1
000307ce: 90 00 17              add b32 $r0 $r0 0x17
000307d1: 60 14                 st b16 D[$r1] $r4
000307d3: 20 09                 st b8 D[$r0] $r9
000307d5: b2 0b                 mov b32 $r11 $r0
000307d7: 7e a5 05 03           lcall 0x305a5
000307db: 33 a4 00 0a           bra b8 $r10 0x0 ne 0x307e5
000307df: 3f 09                 ld b8 $r9 D[$r0]
000307e1: 33 94 00 0a           bra b8 $r9 0x0 ne 0x307eb
000307e5: f8 02               B exit
000307e7: 3e fe 07 03           lbra 0x307fe
000307eb: 98 2a 03            B ld b32 $r10 D[$r2+0xc]
000307ee: 72 3b                 mov b16 $r11 $r3
000307f0: b2 1c                 mov b32 $r12 $r1
000307f2: 7e 29 00 03           lcall 0x30029
000307f6: 33 a0 00 08           bra b8 $r10 0x0 e 0x307fe
000307fa: f8 02                 exit
000307fc: 60 14                 st b16 D[$r1] $r4
000307fe: fe 49 01            B mov $r9 $sp
00030801: 90 99 14              add b32 $r9 $r9 0x14
00030804: 7f 9a                 ld b16 $r10 D[$r9]
00030806: 09 ff                 mov $r9 -0x1
00030808: 66 a9                 cmp b16 $r10 $r9
0003080a: f4 1b 05              bra ne 0x3080f
0003080d: f8 02                 exit
0003080f: fe 49 01            B mov $r9 $sp
00030812: 90 99 18              add b32 $r9 $r9 0x18
00030815: bf 9f                 ld b32 $r15 D[$r9]
00030817: 89 4c 0e 00           mov $r9 0xe4c
0003081b: bf 99                 ld b32 $r9 D[$r9]
0003081d: a6 f9                 cmp b32 $r15 $r9
0003081f: f4 0b 07              bra e 0x30826
00030822: 7e fb 20 00           lcall 0x20fb
00030826: fb 45 08            B mpopaddret $r4 0x8
00030829: f9 12              C  mpush $r1
0003082b: b2 b1                 mov b32 $r1 $r11
0003082d: b2 a0                 mov b32 $r0 $r10
0003082f: 7e f2 25 00           lcall 0x25f2
00030833: 18 af 02              ld b8 $r15 D[$r10+0x2]
00030836: 30 f6 09              cmp b8 $r15 0x9
00030839: f4 0c 0f              bra a 0x30848
0003083c: 09 01                 mov $r9 0x1
0003083e: bb 9f 04              shl b32 $r9 $r15
00030841: f1 94 60 03           and $r9 0x360
00030845: f4 1b 09              bra ne 0x3084e
00030848: 0a 01               B mov $r10 0x1
0003084a: 3e 5a 08 03           lbra 0x3085a
0003084e: b2 0a               B mov b32 $r10 $r0
00030850: b2 1b                 mov b32 $r11 $r1
00030852: 7e 64 14 03           lcall 0x31464
00030856: 33 a0 00 06           bra b8 $r10 0x0 e 0x3085c
0003085a: f8 02               B exit
0003085c: fb 11               B mpopret $r1
0003085e: f9 52              C  mpush $r5
00030860: 32 b1                 mov b8 $r1 $r11
00030862: f4 30 fc              add $sp -0x4
00030865: 32 c3                 mov b8 $r3 $r12
00030867: b2 d4                 mov b32 $r4 $r13
00030869: b2 e5                 mov b32 $r5 $r14
0003086b: b2 a2                 mov b32 $r2 $r10
0003086d: 7e f2 25 00           lcall 0x25f2
00030871: c4 1b ff              and $r11 $r1 0xff
00030874: b2 a0                 mov b32 $r0 $r10
00030876: 8a 9c 22 00           mov $r10 0x229c
0003087a: 7e da 25 00           lcall 0x25da
0003087e: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x3088a
00030882: f8 02                 exit
00030884: 0a 02                 mov $r10 0x2
00030886: 3e bf 08 03           lbra 0x308bf
0003088a: 18 0a 02            B ld b8 $r10 D[$r0+0x2]
0003088d: 30 a6 09              cmp b8 $r10 0x9
00030890: f4 0c 0f              bra a 0x3089f
00030893: 09 01                 mov $r9 0x1
00030895: bb 9a 04              shl b32 $r9 $r10
00030898: f1 94 60 03           and $r9 0x360
0003089c: f4 1b 09              bra ne 0x308a5
0003089f: 0a 01               B mov $r10 0x1
000308a1: 3e bd 08 03           lbra 0x308bd
000308a5: b4 90 08            B ld b32 $r9 D[$sp+0x20]
000308a8: b2 2a                 mov b32 $r10 $r2
000308aa: 32 1b                 mov b8 $r11 $r1
000308ac: 32 3c                 mov b8 $r12 $r3
000308ae: b0 91 00              st b32 D[$sp] $r9
000308b1: b2 4d                 mov b32 $r13 $r4
000308b3: b2 5e                 mov b32 $r14 $r5
000308b5: 7e b0 09 03           lcall 0x309b0
000308b9: 33 a0 00 06           bra b8 $r10 0x0 e 0x308bf
000308bd: f8 02               B exit
000308bf: f4 30 04            B add $sp 0x4
000308c2: fb 51                 mpopret $r5
000308c4: f9 52              C  mpush $r5
000308c6: 32 b1                 mov b8 $r1 $r11
000308c8: f4 30 fc              add $sp -0x4
000308cb: 32 c3                 mov b8 $r3 $r12
000308cd: b2 d4                 mov b32 $r4 $r13
000308cf: b2 e5                 mov b32 $r5 $r14
000308d1: b2 a2                 mov b32 $r2 $r10
000308d3: 7e f2 25 00           lcall 0x25f2
000308d7: c4 1b ff              and $r11 $r1 0xff
000308da: b2 a0                 mov b32 $r0 $r10
000308dc: 8a 9c 22 00           mov $r10 0x229c
000308e0: 7e da 25 00           lcall 0x25da
000308e4: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x308f0
000308e8: f8 02                 exit
000308ea: 0a 02                 mov $r10 0x2
000308ec: 3e 25 09 03           lbra 0x30925
000309b0: f9 52              C  mpush $r5
000309b2: 32 b1                 mov b8 $r1 $r11
000309b4: f4 30 fc              add $sp -0x4
000309b7: 32 c2                 mov b8 $r2 $r12
000309b9: b2 d3                 mov b32 $r3 $r13
000309bb: b2 e4                 mov b32 $r4 $r14
000309bd: b2 a0                 mov b32 $r0 $r10
000309bf: b4 50 08              ld b32 $r5 D[$sp+0x20]
000309c2: 7e f2 25 00           lcall 0x25f2
000309c6: 18 a9 02              ld b8 $r9 D[$r10+0x2]
000309c9: 33 90 06 35           bra b8 $r9 0x6 e 0x309fe
000309cd: 30 96 06              cmp b8 $r9 0x6
000309d0: f4 0c 0b              bra a 0x309db
000309d3: 33 94 05 10           bra b8 $r9 0x5 ne 0x309e3
000309d7: 3e e9 09 03           lbra 0x309e9
000309db: 33 90 08 0e         B bra b8 $r9 0x8 e 0x309e9
000309df: 33 90 09 1f           bra b8 $r9 0x9 e 0x309fe
000309e3: 0a 01               B mov $r10 0x1
000309e5: 3e 13 0a 03           lbra 0x30a13
000309e9: b0 51 00            B st b32 D[$sp] $r5
000309ec: b2 0a                 mov b32 $r10 $r0
000309ee: 32 1b                 mov b8 $r11 $r1
000309f0: 32 2c                 mov b8 $r12 $r2
000309f2: b2 3d                 mov b32 $r13 $r3
000309f4: b2 4e                 mov b32 $r14 $r4
000309f6: 7e 83 0b 03           lcall 0x30b83
000309fa: 3e 0f 0a 03           lbra 0x30a0f
000309fe: b0 51 00            B st b32 D[$sp] $r5
00030a01: b2 0a                 mov b32 $r10 $r0
00030a03: 32 1b                 mov b8 $r11 $r1
00030a05: 32 2c                 mov b8 $r12 $r2
00030a07: b2 3d                 mov b32 $r13 $r3
00030a09: b2 4e                 mov b32 $r14 $r4
00030a0b: 7e be 0d 03           lcall 0x30dbe
00030a0f: 33 a0 00 06         B bra b8 $r10 0x0 e 0x30a15
00030a13: f8 02               B exit
00030a15: f4 30 04            B add $sp 0x4
00030a18: fb 51                 mpopret $r5
00030a1a: f9 52              C  mpush $r5
00030a1c: 32 b1                 mov b8 $r1 $r11
00030a1e: f4 30 fc              add $sp -0x4
00030a21: 32 c2                 mov b8 $r2 $r12
00030a23: b2 d3                 mov b32 $r3 $r13
00030a25: b2 e4                 mov b32 $r4 $r14
00030a27: b2 a0                 mov b32 $r0 $r10
00030a29: b4 50 08              ld b32 $r5 D[$sp+0x20]
00030a2c: 7e f2 25 00           lcall 0x25f2
00030a30: 18 a9 02              ld b8 $r9 D[$r10+0x2]
00030a33: 33 90 06 35           bra b8 $r9 0x6 e 0x30a68
00030a37: 30 96 06              cmp b8 $r9 0x6
00030a3a: f4 0c 0b              bra a 0x30a45
00030a3d: 33 94 05 10           bra b8 $r9 0x5 ne 0x30a4d
00030a41: 3e 53 0a 03           lbra 0x30a53
00030a45: 33 90 08 0e         B bra b8 $r9 0x8 e 0x30a53
00030a49: 33 90 09 1f           bra b8 $r9 0x9 e 0x30a68
00030a4d: 0a 01               B mov $r10 0x1
00030a4f: 3e 7d 0a 03           lbra 0x30a7d
00030a53: b0 51 00            B st b32 D[$sp] $r5
00030a56: b2 0a                 mov b32 $r10 $r0
00030a58: 32 1b                 mov b8 $r11 $r1
00030a5a: 32 2c                 mov b8 $r12 $r2
00030a5c: b2 3d                 mov b32 $r13 $r3
00030a5e: b2 4e                 mov b32 $r14 $r4
00030a60: 7e 20 0d 03           lcall 0x30d20
00030a64: 3e 79 0a 03           lbra 0x30a79
00030a68: b0 51 00            B st b32 D[$sp] $r5
00030a6b: b2 0a                 mov b32 $r10 $r0
00030a6d: 32 1b                 mov b8 $r11 $r1
00030a6f: 32 2c                 mov b8 $r12 $r2
00030a71: b2 3d                 mov b32 $r13 $r3
00030a73: b2 4e                 mov b32 $r14 $r4
00030a75: 7e 8b 0e 03           lcall 0x30e8b
00030a79: 33 a0 00 06         B bra b8 $r10 0x0 e 0x30a7f
00030a7d: f8 02               B exit
00030a7f: f4 30 04            B add $sp 0x4
00030a82: fb 51                 mpopret $r5
00030a84: f4 30 f0           C  add $sp -0x10
00030a87: 89 4c 0e 00           mov $r9 0xe4c
00030a8b: f9 82                 mpush $r8
00030a8d: bf 99                 ld b32 $r9 D[$r9]
00030a8f: f4 30 f4              add $sp -0xc
00030a92: fe 4f 01              mov $r15 $sp
00030a95: 90 ff 3c              add b32 $r15 $r15 0x3c
00030a98: b2 e4                 mov b32 $r4 $r14
00030a9a: 32 b8                 mov b8 $r8 $r11
00030a9c: a0 f9                 st b32 D[$r15] $r9
00030a9e: 32 c7                 mov b8 $r7 $r12
00030aa0: 32 d6                 mov b8 $r6 $r13
00030aa2: b2 a5                 mov b32 $r5 $r10
00030aa4: b4 30 11              ld b32 $r3 D[$sp+0x44]
00030aa7: b4 10 12              ld b32 $r1 D[$sp+0x48]
00030aaa: 7e f2 25 00           lcall 0x25f2
00030aae: fe 40 01              mov $r0 $sp
00030ab1: b2 a2                 mov b32 $r2 $r10
00030ab3: 90 00 30              add b32 $r0 $r0 0x30
00030ab6: bd b4                 clear b32 $r11
00030ab8: b2 0a                 mov b32 $r10 $r0
00030aba: 0c 0c                 mov $r12 0xc
00030abc: 7e 55 0d 00           lcall 0xd55
00030ac0: 98 49 01              ld b32 $r9 D[$r4+0x4]
00030ac3: b3 94 00 0c           bra b32 $r9 0x0 ne 0x30acf
00030ac7: f8 02                 exit
00030ac9: 0a 02                 mov $r10 0x2
00030acb: 3e 5c 0b 03           lbra 0x30b5c
00030acf: b3 14 00 06         B bra b32 $r1 0x0 ne 0x30ad5
00030ad3: b2 01                 mov b32 $r1 $r0
00030ad5: bd 94               B clear b32 $r9
00030ad7: b5 39 01              st b32 D[$r3+0x4] $r9
00030ada: a0 39                 st b32 D[$r3] $r9
00030adc: 3f 19                 ld b8 $r9 D[$r1]
00030ade: 18 20 20              ld b8 $r0 D[$r2+0x20]
00030ae1: 26 09                 cmp b8 $r0 $r9
00030ae3: f4 18 6a              bra ae 0x30b4d
00030ae6: 32 90                 mov b8 $r0 $r9
00030ae8: 3e 4d 0b 03           lbra 0x30b4d
00030aec: c4 0b ff            B and $r11 $r0 0xff
00030aef: 8a 54 1c 00           mov $r10 0x1c54
00030af3: 7e da 25 00           lcall 0x25da
00030af7: b3 a0 00 15           bra b32 $r10 0x0 e 0x30b0c
00030afb: 98 a9 01              ld b32 $r9 D[$r10+0x4]
00030afe: b3 90 00 75           bra b32 $r9 0x0 e 0x30b73
00030b02: bf 99                 ld b32 $r9 D[$r9]
00030b04: 0b 10                 mov $r11 0x10
00030b06: f9 95                 call $r9
00030b08: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x30b14
00030b0c: f8 02               B exit
00030b0e: 0a 14                 mov $r10 0x14
00030b10: 3e 5c 0b 03           lbra 0x30b5c
00030b14: b0 41 00            B st b32 D[$sp] $r4
00030b17: b0 31 01              st b32 D[$sp+0x4] $r3
00030b1a: b0 11 02              st b32 D[$sp+0x8] $r1
00030b1d: b2 5b                 mov b32 $r11 $r5
00030b1f: 32 8c                 mov b8 $r12 $r8
00030b21: 32 7d                 mov b8 $r13 $r7
00030b23: 32 6e                 mov b8 $r14 $r6
00030b25: 7e 17 20 03           lcall 0x32017
00030b29: 33 a4 41 0a           bra b8 $r10 0x41 ne 0x30b33
00030b2d: 20 10                 st b8 D[$r1] $r0
00030b2f: 3e 5a 0b 03           lbra 0x30b5a
00030b33: 33 a0 00 0a         B bra b8 $r10 0x0 e 0x30b3d
00030b37: f8 02                 exit
00030b39: 3e 5c 0b 03           lbra 0x30b5c
00030b3d: 18 29 21            B ld b8 $r9 D[$r2+0x21]
00030b40: 26 09                 cmp b8 $r0 $r9
00030b42: f4 18 08              bra ae 0x30b4a
00030b45: 7d 94                 clear b16 $r9
00030b47: 75 19 01              st b16 D[$r1+0x2] $r9
00030b4a: 10 00 01            B add b8 $r0 $r0 0x1
00030b4d: 18 29 21            B ld b8 $r9 D[$r2+0x21]
00030b50: 26 09                 cmp b8 $r0 $r9
00030b52: f4 0d 9a              bra be 0x30aec
00030b55: 12 09 01              sub b8 $r9 $r0 0x1
00030b58: 20 19                 st b8 D[$r1] $r9
00030b5a: 3d a4               B clear b8 $r10
00030b5c: fe 49 01            B mov $r9 $sp
00030b5f: 90 99 3c              add b32 $r9 $r9 0x3c
00030b62: bf 9f                 ld b32 $r15 D[$r9]
00030b64: 89 4c 0e 00           mov $r9 0xe4c
00030b68: bf 99                 ld b32 $r9 D[$r9]
00030b6a: a6 f9                 cmp b32 $r15 $r9
00030b6c: f4 0b 11              bra e 0x30b7d
00030b6f: 3e 79 0b 03           lbra 0x30b79
00030b73: f8 02               B exit
00030b75: 3e 0c 0b 03           lbra 0x30b0c
00030b79: 7e fb 20 00         B lcall 0x20fb
00030b7d: f4 30 0c            B add $sp 0xc
00030b80: fb 85 10              mpopaddret $r8 0x10
00030b83: f9 52              C  mpush $r5
00038948: f4 30 f8           C  add $sp -0x8
0003894b: 8f 4c 0e 00           mov $r15 0xe4c
0003894f: f9 42                 mpush $r4
00038951: bf ff                 ld b32 $r15 D[$r15]
00038953: fe 49 01              mov $r9 $sp
00038956: b2 a0                 mov b32 $r0 $r10
00038958: 90 99 18              add b32 $r9 $r9 0x18
0003895b: b2 b1                 mov b32 $r1 $r11
0003895d: 32 c2                 mov b8 $r2 $r12
0003895f: b2 d3                 mov b32 $r3 $r13
00038961: b2 e4                 mov b32 $r4 $r14
00038963: a0 9f                 st b32 D[$r9] $r15
00038965: 49 10 00              mov $r9 0x10
00038968: f1 93 00 00           sethi $r9 0x0
0003896c: 4f 40 00              mov $r15 0x40
0003896f: f1 f3 00 00           sethi $r15 0x0
00038973: f0 f4 ff              and $r15 0xff
00038976: f0 94 ff              and $r9 0xff
00038979: f1 95 00 01           or $r9 0x100
0003897d: 0b 02                 mov $r11 0x2
0003897f: fe 4a 01              mov $r10 $sp
00038982: 3d c4                 clear b8 $r12
00038984: 90 aa 14              add b32 $r10 $r10 0x14
00038987: 60 a9                 st b16 D[$r10] $r9
00038989: 75 af 01              st b16 D[$r10+0x2] $r15
0003898c: 7e 02 15 00           lcall 0x1502
00038990: 18 0b 09              ld b8 $r11 D[$r0+0x9]
00038993: 8a f0 23 00           mov $r10 0x23f0
00038997: f0 b4 ff              and $r11 0xff
0003899a: 7e da 25 00           lcall 0x25da
0003899e: b3 a4 00 0c           bra b32 $r10 0x0 ne 0x389aa
000389a2: f8 02                 exit
000389a4: 00 14                 mov $r0 0x14
000389a6: 3e be 89 03           lbra 0x389be
000389aa: b2 1b               B mov b32 $r11 $r1
000389ac: 32 2c                 mov b8 $r12 $r2
000389ae: b2 3d                 mov b32 $r13 $r3
000389b0: b2 4e                 mov b32 $r14 $r4
000389b2: 7e e1 15 02           lcall 0x215e1
000389b6: 32 a0                 mov b8 $r0 $r10
000389b8: 33 a0 00 06           bra b8 $r10 0x0 e 0x389be
000389bc: f8 02                 exit
000389be: fe 4a 01            B mov $r10 $sp
000389c1: 0b 02                 mov $r11 0x2
000389c3: 90 aa 14              add b32 $r10 $r10 0x14
000389c6: 0c 01                 mov $r12 0x1
000389c8: 7e 02 15 00           lcall 0x1502
000389cc: fe 49 01              mov $r9 $sp
000389cf: 90 99 18              add b32 $r9 $r9 0x18
000389d2: bf 9f                 ld b32 $r15 D[$r9]
000389d4: 89 4c 0e 00           mov $r9 0xe4c
000389d8: bf 99                 ld b32 $r9 D[$r9]
000389da: 32 0a                 mov b8 $r10 $r0
000389dc: a6 f9                 cmp b32 $r15 $r9
000389de: f4 0b 07              bra e 0x389e5
000389e1: 7e fb 20 00           lcall 0x20fb
000389e5: fb 45 08            B mpopaddret $r4 0x8
000389e8: 18 a9 02           C  ld b8 $r9 D[$r10+0x2]
000389eb: 33 90 02 18           bra b8 $r9 0x2 e 0x38a03
000389ef: 30 96 02              cmp b8 $r9 0x2
000389f2: f4 08 1d              bra b 0x38a0f
000389f5: 12 99 04              sub b8 $r9 $r9 0x4
000389f8: 0a 01                 mov $r10 0x1
000389fa: 26 9a                 cmp b8 $r9 $r10
000389fc: f4 0d 17              bra be 0x38a13
000389ff: 3e 0f 8a 03           lbra 0x38a0f
00038a03: 7e 48 89 03         B lcall 0x38948
00038a07: 33 a0 00 0e           bra b8 $r10 0x0 e 0x38a15
00038a0b: 3e 13 8a 03           lbra 0x38a13
00038a0f: f8 02               B exit
00038a11: 0a 01                 mov $r10 0x1
00038a13: f8 02               B exit
00038a15: f8 00               B ret
00038a17: f4 30 f8           C  add $sp -0x8
