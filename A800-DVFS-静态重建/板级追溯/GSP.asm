04d2daec  03 a6 ca f6  lw       a2, -0x94(s5)
04d2daf0  b7 27 f9 ff  lui      a5, 0xfff92
04d2daf4  9b 87 07 23  addiw    a5, a5, 0x230
04d2daf8  3b 06 f6 00  addw     a2, a2, a5
04d2dafc  b7 27 00 00  lui      a5, 2
04d2db00  9b 87 a7 86  addiw    a5, a5, -0x796
04d2db04  3b 56 f6 02  divuw    a2, a2, a5
04d2db08  b7 d5 14 04  lui      a1, 0x414d
04d2db0c  93 85 85 de  addi     a1, a1, -0x218
04d2db10  13 05 09 00  mv       a0, s2
04d2db14  97 e0 f5 ff  auipc    ra, 0xfff5e
04d2db18  e7 80 40 60  jalr     ra, ra, 0x604    # 0x4c8c118
04d2db1c  6f f0 9f e7  j        0x4d2d994
04df04b4  13 01 01 fb  addi     sp, sp, -0x50
04df04b8  23 30 81 04  sd       s0, 0x40(sp)
04df04bc  23 38 21 03  sd       s2, 0x30(sp)
04df04c0  23 34 31 03  sd       s3, 0x28(sp)
04df04c4  23 30 41 03  sd       s4, 0x20(sp)
04df04c8  23 34 11 04  sd       ra, 0x48(sp)
04df04cc  23 3c 91 02  sd       s1, 0x38(sp)
04df04d0  13 04 01 05  addi     s0, sp, 0x50
04df04d4  37 ca 17 04  lui      s4, 0x417c
04df04d8  b7 17 00 00  lui      a5, 1
04df04dc  03 37 0a d9  ld       a4, -0x270(s4)
04df04e0  b3 07 f5 00  add      a5, a0, a5
04df04e4  83 b7 87 85  ld       a5, -0x7a8(a5)
04df04e8  23 34 e4 fc  sd       a4, -0x38(s0)
04df04ec  37 77 13 00  lui      a4, 0x137
04df04f0  b3 87 e7 00  add      a5, a5, a4
04df04f4  83 a4 07 e9  lw       s1, -0x170(a5)
04df04f8  b7 27 00 00  lui      a5, 2
04df04fc  b3 06 f5 00  add      a3, a0, a5
04df0500  9b 84 04 00  sext.w   s1, s1
04df0504  23 2e 04 fa  sw       zero, -0x44(s0)
04df0508  13 f7 84 00  andi     a4, s1, 8
04df050c  13 09 05 00  mv       s2, a0
04df0510  83 b5 86 87  ld       a1, -0x788(a3)
04df0514  93 89 07 71  addi     s3, a5, 0x710
04df0518  63 14 07 00  bnez     a4, 0x4df0520
04df051c  93 89 a7 86  addi     s3, a5, -0x796
04df0520  83 b7 85 1b  ld       a5, 0x1b8(a1)
04df0524  37 06 00 ff  lui      a2, 0xff000
04df0528  93 06 c4 fb  addi     a3, s0, -0x44
04df052c  13 06 26 06  addi     a2, a2, 0x62
04df0530  13 05 09 00  mv       a0, s2
04df0534  e7 80 07 00  jalr     a5
04df0538  1b 05 05 00  sext.w   a0, a0
04df053c  63 1c 05 06  bnez     a0, 0x4df05b4
04df0540  83 27 c4 fb  lw       a5, -0x44(s0)
04df0544  13 f7 27 00  andi     a4, a5, 2
04df0548  63 1a 07 02  bnez     a4, 0x4df057c
04df054c  03 37 84 fc  ld       a4, -0x38(s0)
04df0550  83 37 0a d9  ld       a5, -0x270(s4)
04df0554  13 85 09 00  mv       a0, s3
04df0558  63 1e f7 0a  bne      a4, a5, 0x4df0614
04df055c  83 30 81 04  ld       ra, 0x48(sp)
04df0560  03 34 01 04  ld       s0, 0x40(sp)
04df0564  83 34 81 03  ld       s1, 0x38(sp)
04df0568  03 39 01 03  ld       s2, 0x30(sp)
04df056c  83 39 81 02  ld       s3, 0x28(sp)
04df0570  03 3a 01 02  ld       s4, 0x20(sp)
04df0574  13 01 01 05  addi     sp, sp, 0x50
04df0578  67 80 00 00  ret      
04df057c  93 f7 17 00  andi     a5, a5, 1
04df0580  63 8e 07 06  beqz     a5, 0x4df05fc
04df0584  b7 27 00 00  lui      a5, 2
04df0588  93 87 07 71  addi     a5, a5, 0x710
04df058c  e3 80 f9 fc  beq      s3, a5, 0x4df054c
04df0590  93 e4 84 00  ori      s1, s1, 8
04df0594  93 89 07 00  mv       s3, a5
04df0598  b7 17 00 00  lui      a5, 1
04df059c  33 09 f9 00  add      s2, s2, a5
04df05a0  83 37 89 85  ld       a5, -0x7a8(s2)
04df05a4  37 77 13 00  lui      a4, 0x137
04df05a8  b3 87 e7 00  add      a5, a5, a4
04df05ac  23 a8 97 e8  sw       s1, -0x170(a5)
04df05b0  6f f0 df f9  j        0x4df054c
04df05b4  b7 44 9e 05  lui      s1, 0x59e4
04df05b8  93 05 04 fc  addi     a1, s0, -0x40
04df05bc  93 84 04 4e  addi     s1, s1, 0x4e0
04df05c0  13 05 10 00  addi     a0, zero, 1
04df05c4  23 30 94 fc  sd       s1, -0x40(s0)
04df05c8  97 60 96 00  auipc    ra, 0x966
04df05cc  e7 80 40 ae  jalr     ra, ra, -0x51c    # 0x57560ac
04df05d0  93 05 04 fc  addi     a1, s0, -0x40
04df05d4  13 05 10 00  addi     a0, zero, 1
04df05d8  93 84 84 01  addi     s1, s1, 0x18
04df05dc  23 30 94 fc  sd       s1, -0x40(s0)
04df05e0  97 60 96 00  auipc    ra, 0x966
04df05e4  e7 80 c0 ac  jalr     ra, ra, -0x534    # 0x57560ac
04df05e8  97 40 85 00  auipc    ra, 0x854
04df05ec  e7 80 00 5c  jalr     ra, ra, 0x5c0    # 0x5644ba8
04df05f0  73 00 10 00  ebreak   
04df05f4  93 09 00 00  mv       s3, zero
04df05f8  6f f0 5f f5  j        0x4df054c
04df05fc  b7 27 00 00  lui      a5, 2
04df0600  93 87 a7 86  addi     a5, a5, -0x796
04df0604  e3 84 f9 f4  beq      s3, a5, 0x4df054c
04df0608  93 f4 74 ff  andi     s1, s1, -9
04df060c  93 89 07 00  mv       s3, a5
04df0610  6f f0 9f f8  j        0x4df0598
04df0614  97 70 96 00  auipc    ra, 0x967
04df0618  e7 80 00 99  jalr     ra, ra, -0x670    # 0x5756fa4
04df46f0  13 01 01 ff  addi     sp, sp, -0x10
04df46f4  23 34 81 00  sd       s0, 8(sp)
04df46f8  13 04 01 01  addi     s0, sp, 0x10
04df46fc  03 34 81 00  ld       s0, 8(sp)
04df4700  37 25 00 00  lui      a0, 2
04df4704  13 05 a5 86  addi     a0, a0, -0x796
04df4708  13 01 01 01  addi     sp, sp, 0x10
04df470c  67 80 00 00  ret      
04e0b224  13 01 01 fd  addi     sp, sp, -0x30
04e0b228  23 30 81 02  sd       s0, 0x20(sp)
04e0b22c  23 3c 91 00  sd       s1, 0x18(sp)
04e0b230  13 04 01 03  addi     s0, sp, 0x30
04e0b234  23 34 11 02  sd       ra, 0x28(sp)
04e0b238  b7 c4 17 04  lui      s1, 0x417c
04e0b23c  83 b7 04 d9  ld       a5, -0x270(s1)
04e0b240  23 3c f4 fc  sd       a5, -0x28(s0)
04e0b244  63 86 05 04  beqz     a1, 0x4e0b290
04e0b248  b7 17 00 00  lui      a5, 1
04e0b24c  b3 07 f5 00  add      a5, a0, a5
04e0b250  03 27 05 3f  lw       a4, 0x3f0(a0)
04e0b254  83 a6 07 1b  lw       a3, 0x1b0(a5)
04e0b258  63 e6 e6 02  bltu     a3, a4, 0x4e0b284
04e0b25c  23 a0 e5 00  sw       a4, 0(a1)
04e0b260  13 05 00 00  mv       a0, zero
04e0b264  03 37 84 fd  ld       a4, -0x28(s0)
04e0b268  83 b7 04 d9  ld       a5, -0x270(s1)
04e0b26c  63 1a f7 04  bne      a4, a5, 0x4e0b2c0
04e0b270  83 30 81 02  ld       ra, 0x28(sp)
04e0b274  03 34 01 02  ld       s0, 0x20(sp)
04e0b278  83 34 81 01  ld       s1, 0x18(sp)
04e0b27c  13 01 01 03  addi     sp, sp, 0x30
04e0b280  67 80 00 00  ret      
04e0b284  83 a7 c7 1a  lw       a5, 0x1ac(a5)
04e0b288  3b 87 e7 00  addw     a4, a5, a4
04e0b28c  6f f0 1f fd  j        0x4e0b25c
04e0bdcc  13 01 01 fd  addi     sp, sp, -0x30
04e0bdd0  23 30 81 02  sd       s0, 0x20(sp)
04e0bdd4  23 3c 91 00  sd       s1, 0x18(sp)
04e0bdd8  13 04 01 03  addi     s0, sp, 0x30
04e0bddc  23 34 11 02  sd       ra, 0x28(sp)
04e0bde0  b7 c4 17 04  lui      s1, 0x417c
04e0bde4  83 b7 04 d9  ld       a5, -0x270(s1)
04e0bde8  23 3c f4 fc  sd       a5, -0x28(s0)
04e0bdec  63 86 05 04  beqz     a1, 0x4e0be38
04e0bdf0  b7 17 00 00  lui      a5, 1
04e0bdf4  b3 07 f5 00  add      a5, a0, a5
04e0bdf8  03 27 45 43  lw       a4, 0x434(a0)
04e0bdfc  83 a6 07 1b  lw       a3, 0x1b0(a5)
04e0be00  63 e6 e6 02  bltu     a3, a4, 0x4e0be2c
04e0be04  23 a0 e5 00  sw       a4, 0(a1)
04e0be08  13 05 00 00  mv       a0, zero
04e0be0c  03 37 84 fd  ld       a4, -0x28(s0)
04e0be10  83 b7 04 d9  ld       a5, -0x270(s1)
04e0be14  63 1a f7 04  bne      a4, a5, 0x4e0be68
04e0be18  83 30 81 02  ld       ra, 0x28(sp)
04e0be1c  03 34 01 02  ld       s0, 0x20(sp)
04e0be20  83 34 81 01  ld       s1, 0x18(sp)
04e0be24  13 01 01 03  addi     sp, sp, 0x30
04e0be28  67 80 00 00  ret      
04e0be2c  83 a7 c7 1a  lw       a5, 0x1ac(a5)
04e0be30  3b 87 e7 00  addw     a4, a5, a4
04e0be34  6f f0 1f fd  j        0x4e0be04
04e12180  93 0a 84 cc  addi     s5, s0, -0x338
04e12184  13 06 c0 0f  addi     a2, zero, 0xfc
04e12188  93 05 00 00  mv       a1, zero
04e1218c  13 85 0a 00  mv       a0, s5
04e12190  97 40 82 00  auipc    ra, 0x824
04e12194  e7 80 80 fe  jalr     ra, ra, -0x18    # 0x5636178
04e12198  83 27 84 c8  lw       a5, -0x378(s0)
04e1219c  13 07 b0 0f  addi     a4, zero, 0xfb
04e121a0  63 72 f7 3e  bgeu     a4, a5, 0x4e12584
04e121a4  37 47 0a 04  lui      a4, 0x40a4
04e121a8  13 07 07 8c  addi     a4, a4, -0x740
04e121ac  03 26 c4 c8  lw       a2, -0x374(s0)
04e121b0  93 06 00 00  mv       a3, zero
04e121b4  93 85 0a 00  mv       a1, s5
04e121b8  13 85 04 00  mv       a0, s1
04e121bc  97 70 ff ff  auipc    ra, 0xffff7
04e121c0  e7 80 80 ea  jalr     ra, ra, -0x158    # 0x4e09064
04e121c4  9b 0c 05 00  sext.w   s9, a0
04e121c8  63 90 0c dc  bnez     s9, 0x4e11788
04e121cc  83 27 84 cc  lw       a5, -0x338(s0)
04e121d0  9b 8d 1d 00  addiw    s11, s11, 1
04e121d4  23 a2 f4 3a  sw       a5, 0x3a4(s1)
04e121d8  83 27 c4 cc  lw       a5, -0x334(s0)
04e121dc  23 a0 f4 3e  sw       a5, 0x3e0(s1)
04e121e0  83 27 04 cd  lw       a5, -0x330(s0)
04e121e4  23 ae f4 3c  sw       a5, 0x3dc(s1)
04e121e8  83 27 44 cd  lw       a5, -0x32c(s0)
04e121ec  23 a4 f4 3a  sw       a5, 0x3a8(s1)
04e121f0  83 27 84 cd  lw       a5, -0x328(s0)
04e121f4  23 a0 f4 3a  sw       a5, 0x3a0(s1)
04e121f8  83 27 04 ce  lw       a5, -0x320(s0)
04e121fc  23 a2 f4 3e  sw       a5, 0x3e4(s1)
04e12200  83 27 84 ce  lw       a5, -0x318(s0)
04e12204  23 a4 f4 3e  sw       a5, 0x3e8(s1)
04e12208  83 27 04 cf  lw       a5, -0x310(s0)
04e1220c  23 a6 f4 3e  sw       a5, 0x3ec(s1)
04e12210  83 27 44 cf  lw       a5, -0x30c(s0)
04e12214  23 a8 f4 3e  sw       a5, 0x3f0(s1)
04e12218  83 27 84 cf  lw       a5, -0x308(s0)
04e1221c  23 aa f4 3e  sw       a5, 0x3f4(s1)
04e12220  83 27 c4 cf  lw       a5, -0x304(s0)
04e12224  23 ac f4 3e  sw       a5, 0x3f8(s1)
04e12228  83 27 04 d0  lw       a5, -0x300(s0)
04e1222c  23 ae f4 3e  sw       a5, 0x3fc(s1)
04e12230  83 27 44 d0  lw       a5, -0x2fc(s0)
04e12234  23 a0 f4 40  sw       a5, 0x400(s1)
04e12238  83 27 84 d0  lw       a5, -0x2f8(s0)
04e1223c  23 a2 f4 40  sw       a5, 0x404(s1)
04e12240  83 27 c4 d0  lw       a5, -0x2f4(s0)
04e12244  23 a4 f4 40  sw       a5, 0x408(s1)
04e12248  83 27 c4 cd  lw       a5, -0x324(s0)
04e1224c  23 a6 f4 40  sw       a5, 0x40c(s1)
04e12250  83 27 84 d5  lw       a5, -0x2a8(s0)
04e12254  03 37 04 d1  ld       a4, -0x2f0(s0)
04e12258  23 ac f4 44  sw       a5, 0x458(s1)
04e1225c  23 b8 e4 40  sd       a4, 0x410(s1)
04e12260  03 37 84 d1  ld       a4, -0x2e8(s0)
04e12264  83 27 c4 d5  lw       a5, -0x2a4(s0)
04e12268  23 bc e4 40  sd       a4, 0x418(s1)
04e1226c  03 37 04 d2  ld       a4, -0x2e0(s0)
04e12270  23 a0 f4 46  sw       a5, 0x460(s1)
04e12274  83 27 04 d6  lw       a5, -0x2a0(s0)
04e12278  23 b0 e4 42  sd       a4, 0x420(s1)
04e1227c  03 37 84 d2  ld       a4, -0x2d8(s0)
04e12280  23 a2 f4 46  sw       a5, 0x464(s1)
04e12284  83 27 44 d6  lw       a5, -0x29c(s0)
04e12288  23 b4 e4 42  sd       a4, 0x428(s1)
04e1228c  03 37 04 d3  ld       a4, -0x2d0(s0)
04e12290  23 ae f4 44  sw       a5, 0x45c(s1)
04e12294  83 37 84 d6  ld       a5, -0x298(s0)
04e12298  23 b8 e4 42  sd       a4, 0x430(s1)
04e1229c  03 37 84 d3  ld       a4, -0x2c8(s0)
04e122a0  23 b4 f4 46  sd       a5, 0x468(s1)
04e122a4  83 37 04 d7  ld       a5, -0x290(s0)
04e122a8  23 bc e4 42  sd       a4, 0x438(s1)
04e122ac  03 37 04 d4  ld       a4, -0x2c0(s0)
04e122b0  23 b8 f4 46  sd       a5, 0x470(s1)
04e122b4  83 27 04 dc  lw       a5, -0x240(s0)
04e122b8  23 b0 e4 44  sd       a4, 0x440(s1)
04e122bc  03 37 84 d4  ld       a4, -0x2b8(s0)
04e122c0  23 b4 e4 44  sd       a4, 0x448(s1)
04e122c4  03 37 04 d5  ld       a4, -0x2b0(s0)
04e122c8  23 b8 e4 44  sd       a4, 0x450(s1)
04e122cc  03 37 84 d7  ld       a4, -0x288(s0)
04e122d0  23 bc e4 46  sd       a4, 0x478(s1)
04e122d4  03 37 04 d8  ld       a4, -0x280(s0)
04e122d8  23 a0 f4 4c  sw       a5, 0x4c0(s1)
04e122dc  83 27 c4 cb  lw       a5, -0x344(s0)
04e122e0  23 b0 e4 48  sd       a4, 0x480(s1)
04e122e4  03 37 84 d8  ld       a4, -0x278(s0)
04e122e8  23 b4 e4 48  sd       a4, 0x488(s1)
04e4c78c  13 01 01 ff  addi     sp, sp, -0x10
04e4c790  23 34 81 00  sd       s0, 8(sp)
04e4c794  13 04 01 01  addi     s0, sp, 0x10
04e4c798  83 a7 05 00  lw       a5, 0(a1)
04e4c79c  13 07 10 04  addi     a4, zero, 0x41
04e4c7a0  9b d7 57 40  sraiw    a5, a5, 5
04e4c7a4  93 f7 17 00  andi     a5, a5, 1
04e4c7a8  23 00 f5 32  sb       a5, 0x320(a0)
04e4c7ac  83 a7 05 02  lw       a5, 0x20(a1)
04e4c7b0  23 22 f5 32  sw       a5, 0x324(a0)
04e4c7b4  83 c7 85 02  lbu      a5, 0x28(a1)
04e4c7b8  93 f7 17 00  andi     a5, a5, 1
04e4c7bc  23 04 f5 32  sb       a5, 0x328(a0)
04e4c7c0  63 7a c7 00  bgeu     a4, a2, 0x4e4c7d4
04e4c7c4  83 a7 c5 01  lw       a5, 0x1c(a1)
04e4c7c8  9b d7 67 01  srliw    a5, a5, 0x16
04e4c7cc  93 f7 37 00  andi     a5, a5, 3
04e4c7d0  63 9c 07 00  bnez     a5, 0x4e4c7e8
04e4c7d4  93 07 00 f0  addi     a5, zero, -0x100
04e4c7d8  23 15 f5 32  sh       a5, 0x32a(a0)
04e4c7dc  03 34 81 00  ld       s0, 8(sp)
04e4c7e0  13 01 01 01  addi     sp, sp, 0x10
04e4c7e4  67 80 00 00  ret      
04e4c7e8  13 07 10 00  addi     a4, zero, 1
04e4c7ec  63 8e e7 00  beq      a5, a4, 0x4e4c808
04e4c7f0  93 06 20 00  addi     a3, zero, 2
04e4c7f4  e3 94 d7 fe  bne      a5, a3, 0x4e4c7dc
04e4c7f8  23 05 e5 32  sb       a4, 0x32a(a0)
04e4c7fc  83 c7 f5 01  lbu      a5, 0x1f(a1)
04e4c800  a3 05 f5 32  sb       a5, 0x32b(a0)
04e4c804  6f f0 9f fd  j        0x4e4c7dc
04e4c808  93 07 20 00  addi     a5, zero, 2
04e4c80c  23 05 f5 32  sb       a5, 0x32a(a0)
04e4c810  83 c7 f5 01  lbu      a5, 0x1f(a1)
04e4c814  a3 05 f5 32  sb       a5, 0x32b(a0)
04e4c818  6f f0 5f fc  j        0x4e4c7dc
04e4c81c  13 01 01 fd  addi     sp, sp, -0x30
04e4c820  23 30 81 02  sd       s0, 0x20(sp)
04e4c824  23 3c 91 00  sd       s1, 0x18(sp)
04e4c828  13 04 01 03  addi     s0, sp, 0x30
04e4c82c  23 34 11 02  sd       ra, 0x28(sp)
04e4c830  b7 c4 17 04  lui      s1, 0x417c
04e4c834  83 b7 04 d9  ld       a5, -0x270(s1)
04e4c838  23 3c f4 fc  sd       a5, -0x28(s0)
04e4c83c  63 8a 05 04  beqz     a1, 0x4e4c890
04e4c840  93 07 10 00  addi     a5, zero, 1
04e4c844  63 08 f5 00  beq      a0, a5, 0x4e4c854
04e4c848  63 0e 05 02  beqz     a0, 0x4e4c884
04e4c84c  93 07 20 00  addi     a5, zero, 2
04e4c850  63 16 f5 02  bne      a0, a5, 0x4e4c87c
04e4c854  23 80 a5 00  sb       a0, 0(a1)
04e4c858  13 05 00 00  mv       a0, zero
04e4c85c  03 37 84 fd  ld       a4, -0x28(s0)
04e4c860  83 b7 04 d9  ld       a5, -0x270(s1)
04e4c864  63 1e f7 04  bne      a4, a5, 0x4e4c8c0
04e4c868  83 30 81 02  ld       ra, 0x28(sp)
04e4c86c  03 34 01 02  ld       s0, 0x20(sp)
04e4c870  83 34 81 01  ld       s1, 0x18(sp)
04e4c874  13 01 01 03  addi     sp, sp, 0x30
04e4c878  67 80 00 00  ret      
04e4c87c  13 05 00 04  addi     a0, zero, 0x40
04e4c880  6f f0 df fd  j        0x4e4c85c
04e4c884  23 80 05 00  sb       zero, 0(a1)
04e4c888  13 05 00 00  mv       a0, zero
04e4c88c  6f f0 1f fd  j        0x4e4c85c
04e4c890  b7 97 a4 05  lui      a5, 0x5a49
04e4c894  93 87 87 5f  addi     a5, a5, 0x5f8
04e4c898  93 05 04 fd  addi     a1, s0, -0x30
04e4c89c  13 05 10 00  addi     a0, zero, 1
04e4c8a0  23 38 f4 fc  sd       a5, -0x30(s0)
04e4c8a4  97 a0 90 00  auipc    ra, 0x90a
04e4c8a8  e7 80 80 80  jalr     ra, ra, -0x7f8    # 0x57560ac
04e4c8ac  97 80 7f 00  auipc    ra, 0x7f8
04e4c8b0  e7 80 c0 2f  jalr     ra, ra, 0x2fc    # 0x5644ba8
04e4c8b4  73 00 10 00  ebreak   
04e4c8b8  13 05 f0 01  addi     a0, zero, 0x1f
04e4c8bc  6f f0 1f fa  j        0x4e4c85c
04e4c8c0  97 a0 90 00  auipc    ra, 0x90a
04e4c8c4  e7 80 40 6e  jalr     ra, ra, 0x6e4    # 0x5756fa4
04e4c8c8  13 01 01 dc  addi     sp, sp, -0x240
04e4c8cc  23 38 81 22  sd       s0, 0x230(sp)
04e4c8d0  23 34 91 22  sd       s1, 0x228(sp)
04e4c8d4  13 04 01 24  addi     s0, sp, 0x240
04e4c8d8  23 30 21 23  sd       s2, 0x220(sp)
04e4c8dc  23 30 61 21  sd       s6, 0x200(sp)
04e4c8e0  23 3c 71 1f  sd       s7, 0x1f8(sp)
04e4c8e4  23 30 a1 1f  sd       s10, 0x1e0(sp)
04e4c8e8  23 3c b1 1d  sd       s11, 0x1d8(sp)
04e4c8ec  23 3c 11 22  sd       ra, 0x238(sp)
04e4c8f0  23 3c 31 21  sd       s3, 0x218(sp)
04e4c8f4  23 38 41 21  sd       s4, 0x210(sp)
04e4c8f8  23 34 51 21  sd       s5, 0x208(sp)
04e4c8fc  23 38 81 1f  sd       s8, 0x1f0(sp)
04e4c900  23 34 91 1f  sd       s9, 0x1e8(sp)
04e4c904  b7 c7 17 04  lui      a5, 0x417c
04e4c908  03 b8 07 d9  ld       a6, -0x270(a5)
04e4c90c  b7 27 00 00  lui      a5, 2
04e4c910  b3 07 f5 00  add      a5, a0, a5
04e4c914  83 b7 07 b8  ld       a5, -0x480(a5)
04e4c918  93 0b 05 00  mv       s7, a0
04e4c91c  13 05 00 63  addi     a0, zero, 0x630
04e4c920  13 8d 05 00  mv       s10, a1
04e4c924  13 09 06 00  mv       s2, a2
04e4c928  23 34 c4 e2  sd       a2, -0x1d8(s0)
04e4c92c  13 8b 06 00  mv       s6, a3
04e4c930  93 04 07 00  mv       s1, a4
04e4c934  23 34 04 f9  sd       a6, -0x78(s0)
04e4c938  23 34 04 e4  sd       zero, -0x1b8(s0)
04e4c93c  23 38 04 e4  sd       zero, -0x1b0(s0)
04e4c940  23 3c 04 e4  sd       zero, -0x1a8(s0)
04e4c944  23 30 04 e6  sd       zero, -0x1a0(s0)
04e4c948  23 34 04 e6  sd       zero, -0x198(s0)
04e4c94c  23 38 04 e6  sd       zero, -0x190(s0)
04e4c950  23 30 f4 e2  sd       a5, -0x1e0(s0)
04e4c954  97 90 7e 00  auipc    ra, 0x7e9
04e4c958  e7 80 c0 bd  jalr     ra, ra, -0x424    # 0x5635530
04e4c95c  93 0d 05 00  mv       s11, a0
04e4c960  e3 08 05 60  beqz     a0, 0x4e4d770
04e4c964  13 06 00 63  addi     a2, zero, 0x630
04e4c968  93 05 00 00  mv       a1, zero
04e4c96c  97 a0 7e 00  auipc    ra, 0x7ea
04e4c970  e7 80 c0 80  jalr     ra, ra, -0x7f4    # 0x5636178
04e4c974  13 06 c0 07  addi     a2, zero, 0x7c
04e4c978  93 05 00 00  mv       a1, zero
04e4c97c  13 05 04 ef  addi     a0, s0, -0x110
04e4c980  97 90 7e 00  auipc    ra, 0x7e9
04e4c984  e7 80 80 7f  jalr     ra, ra, 0x7f8    # 0x5636178
04e4c988  13 06 40 07  addi     a2, zero, 0x74
04e4c98c  93 05 00 00  mv       a1, zero
04e4c990  13 05 84 e7  addi     a0, s0, -0x188
04e4c994  97 90 7e 00  auipc    ra, 0x7e9
04e4c998  e7 80 40 7e  jalr     ra, ra, 0x7e4    # 0x5636178
04e4c99c  b7 69 0a 04  lui      s3, 0x40a6
04e4c9a0  13 06 09 00  mv       a2, s2
04e4c9a4  13 87 09 77  addi     a4, s3, 0x770
04e4c9a8  93 06 00 00  mv       a3, zero
04e4c9ac  93 05 04 ef  addi     a1, s0, -0x110
04e4c9b0  13 05 0d 00  mv       a0, s10
04e4c9b4  97 c0 fb ff  auipc    ra, 0xfffbc
04e4c9b8  e7 80 00 6b  jalr     ra, ra, 0x6b0    # 0x4e09064
04e4c9bc  1b 09 05 00  sext.w   s2, a0
04e4c9c0  e3 10 09 5c  bnez     s2, 0x4e4d780
04e4c9c4  03 27 44 ef  lw       a4, -0x10c(s0)
04e4c9c8  93 06 d0 01  addi     a3, zero, 0x1d
04e4c9cc  e3 fe e6 60  bgeu     a3, a4, 0x4e4d7e8
04e4c9d0  93 06 20 03  addi     a3, zero, 0x32
04e4c9d4  63 fc e6 14  bgeu     a3, a4, 0x4e4cb2c
04e4c9d8  37 67 0a 04  lui      a4, 0x40a6
04e4c9dc  13 07 07 6f  addi     a4, a4, 0x6f0
04e4c9e0  03 36 84 e2  ld       a2, -0x1d8(s0)
04e4c9e4  93 06 00 00  mv       a3, zero
04e4c9e8  93 05 04 ef  addi     a1, s0, -0x110
04e4c9ec  13 05 0d 00  mv       a0, s10
04e4c9f0  97 c0 fb ff  auipc    ra, 0xfffbc
04e4c9f4  e7 80 40 67  jalr     ra, ra, 0x674    # 0x4e09064
04e4c9f8  1b 09 05 00  sext.w   s2, a0
04e4c9fc  63 16 09 5a  bnez     s2, 0x4e4cfa8
04e4ca00  83 27 84 ef  lw       a5, -0x108(s0)
04e4ca04  03 26 c4 ef  lw       a2, -0x104(s0)
04e4ca08  83 2f 04 f6  lw       t6, -0xa0(s0)
04e4ca0c  23 34 f4 e0  sd       a5, -0x1f8(s0)
04e4ca10  93 fa f7 0f  andi     s5, a5, 0xff
04e4ca14  93 77 f6 0f  andi     a5, a2, 0xff
04e4ca18  23 3c f4 e2  sd       a5, -0x1c8(s0)
04e4ca1c  23 38 f4 e3  sd       t6, -0x1d0(s0)
04e4ca20  83 27 84 f0  lw       a5, -0xf8(s0)
04e4ca24  83 2f 04 f4  lw       t6, -0xc0(s0)
04e4ca28  83 26 44 ef  lw       a3, -0x10c(s0)
04e4ca2c  23 3c f4 de  sd       a5, -0x208(s0)
04e4ca30  23 3c f4 dd  sd       t6, -0x228(s0)
04e4ca34  83 27 c4 f0  lw       a5, -0xf4(s0)
04e4ca38  83 2f 44 f4  lw       t6, -0xbc(s0)
04e4ca3c  23 38 d4 e0  sd       a3, -0x1f0(s0)
04e4ca40  23 34 c4 de  sd       a2, -0x218(s0)
04e4ca44  03 27 c4 f4  lw       a4, -0xb4(s0)
04e4ca48  23 38 f4 de  sd       a5, -0x210(s0)
04e4ca4c  23 38 f4 dd  sd       t6, -0x230(s0)
04e4ca50  13 fa f6 0f  andi     s4, a3, 0xff
04e4ca54  03 4e 04 f1  lbu      t3, -0xf0(s0)
04e4ca58  03 43 44 f1  lbu      t1, -0xec(s0)
04e4ca5c  83 48 84 f1  lbu      a7, -0xe8(s0)
04e4ca60  03 48 c4 f1  lbu      a6, -0xe4(s0)
04e4ca64  03 25 04 f2  lw       a0, -0xe0(s0)
04e4ca68  83 25 44 f2  lw       a1, -0xdc(s0)
04e4ca6c  03 26 84 f2  lw       a2, -0xd8(s0)
04e4ca70  83 26 c4 f2  lw       a3, -0xd4(s0)
04e4ca74  83 4e 04 f3  lbu      t4, -0xd0(s0)
04e4ca78  83 20 44 f3  lw       ra, -0xcc(s0)
04e4ca7c  83 27 84 f3  lw       a5, -0xc8(s0)
04e4ca80  03 2c 44 f6  lw       s8, -0x9c(s0)
04e4ca84  83 2c c4 f3  lw       s9, -0xc4(s0)
04e4ca88  03 29 84 f4  lw       s2, -0xb8(s0)
04e4ca8c  83 23 04 f5  lw       t2, -0xb0(s0)
04e4ca90  03 2f 84 f6  lw       t5, -0x98(s0)
04e4ca94  93 79 f7 0f  andi     s3, a4, 0xff
04e4ca98  83 22 44 f5  lw       t0, -0xac(s0)
04e4ca9c  23 30 e4 e1  sd       t5, -0x200(s0)
04e4caa0  13 0f a0 05  addi     t5, zero, 0x5a
04e4caa4  83 2f 84 f5  lw       t6, -0xa8(s0)
04e4caa8  63 6c 5f 0f  bltu     t5, s5, 0x4e4cba0
04e4caac  13 0f 20 05  addi     t5, zero, 0x52
04e4cab0  63 66 5f 55  bltu     t5, s5, 0x4e4cffc
04e4cab4  13 0f a0 04  addi     t5, zero, 0x4a
04e4cab8  e3 6c 5f 57  bltu     t5, s5, 0x4e4d830
04e4cabc  13 0f 60 04  addi     t5, zero, 0x46
04e4cac0  e3 64 5f 5f  bltu     t5, s5, 0x4e4d8a8
04e4cac4  13 0f 20 04  addi     t5, zero, 0x42
04e4cac8  63 74 5f 01  bgeu     t5, s5, 0x4e4cad0
04e4cacc  6f 10 00 2b  j        0x4e4dd7c
04e4cad0  63 94 ea 01  bne      s5, t5, 0x4e4cad8
04e4cad4  6f 10 40 34  j        0x4e4de18
04e4cad8  13 0f 50 03  addi     t5, zero, 0x35
04e4cadc  63 74 5f 01  bgeu     t5, s5, 0x4e4cae4
04e4cae0  6f 10 00 36  j        0x4e4de40
04e4cae4  37 7f 0a 04  lui      t5, 0x40a7
04e4cae8  13 0f 0f 81  addi     t5, t5, -0x7f0
04e4caec  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4caf0  13 0f d0 02  addi     t5, zero, 0x2d
04e4caf4  63 6c 5f 0b  bltu     t5, s5, 0x4e4cbac
04e4caf8  b7 94 a4 05  lui      s1, 0x5a49
04e4cafc  93 84 04 6c  addi     s1, s1, 0x6c0
04e4cb00  13 87 04 fe  addi     a4, s1, -0x20
04e4cb04  93 05 04 f7  addi     a1, s0, -0x90
04e4cb08  13 05 20 00  addi     a0, zero, 2
04e4cb0c  23 38 54 f7  sd       s5, -0x90(s0)
04e4cb10  23 3c e4 f6  sd       a4, -0x88(s0)
04e4cb14  97 90 90 00  auipc    ra, 0x909
04e4cb18  e7 80 80 59  jalr     ra, ra, 0x598    # 0x57560ac
04e4cb1c  93 05 04 f7  addi     a1, s0, -0x90
04e4cb20  13 05 10 00  addi     a0, zero, 1
04e4cb24  93 84 84 ff  addi     s1, s1, -8
04e4cb28  6f 00 80 61  j        0x4e4d140
04e4cb2c  63 0a d7 44  beq      a4, a3, 0x4e4cf80
04e4cb30  93 06 10 03  addi     a3, zero, 0x31
04e4cb34  e3 08 d7 4e  beq      a4, a3, 0x4e4d824
04e4cb38  93 06 00 03  addi     a3, zero, 0x30
04e4cb3c  e3 00 d7 56  beq      a4, a3, 0x4e4d89c
04e4cb40  93 06 b0 02  addi     a3, zero, 0x2b
04e4cb44  63 f4 e6 00  bgeu     a3, a4, 0x4e4cb4c
04e4cb48  6f 10 00 1f  j        0x4e4dd38
04e4cb4c  93 06 60 02  addi     a3, zero, 0x26
04e4cb50  63 f4 e6 00  bgeu     a3, a4, 0x4e4cb58
04e4cb54  6f 10 80 26  j        0x4e4ddbc
04e4cb58  63 14 d7 00  bne      a4, a3, 0x4e4cb60
04e4cb5c  6f 10 80 2d  j        0x4e4de34
04e4cb60  93 06 50 02  addi     a3, zero, 0x25
04e4cb64  63 14 d7 00  bne      a4, a3, 0x4e4cb6c
04e4cb68  6f 10 40 2f  j        0x4e4de5c
04e4cb6c  93 06 40 02  addi     a3, zero, 0x24
04e4cb70  63 14 d7 00  bne      a4, a3, 0x4e4cb78
04e4cb74  6f 10 80 3e  j        0x4e4df5c
04e4cb78  93 06 10 02  addi     a3, zero, 0x21
04e4cb7c  63 f4 e6 00  bgeu     a3, a4, 0x4e4cb84
04e4cb80  6f 10 40 42  j        0x4e4dfa4
04e4cb84  63 14 d7 00  bne      a4, a3, 0x4e4cb8c
04e4cb88  6f 10 c0 4e  j        0x4e4e074
04e4cb8c  93 06 e0 01  addi     a3, zero, 0x1e
04e4cb90  63 04 d7 00  beq      a4, a3, 0x4e4cb98
04e4cb94  6f 10 40 4d  j        0x4e4e068
04e4cb98  13 87 09 77  addi     a4, s3, 0x770
04e4cb9c  6f f0 5f e4  j        0x4e4c9e0
04e4cba0  37 6f 0a 04  lui      t5, 0x40a6
04e4cba4  13 0f 8f 7f  addi     t5, t5, 0x7f8
04e4cba8  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4cbac  13 0f 20 00  addi     t5, zero, 2
04e4cbb0  23 00 eb 01  sb       t5, 0(s6)
04e4cbb4  13 0f 00 03  addi     t5, zero, 0x30
04e4cbb8  23 88 e4 17  sb       t5, 0x170(s1)
04e4cbbc  03 2f 04 f0  lw       t5, -0x100(s0)
04e4cbc0  23 aa d4 20  sw       a3, 0x214(s1)
04e4cbc4  23 80 d4 23  sb       t4, 0x220(s1)
04e4cbc8  23 9e e4 21  sh       t5, 0x21c(s1)
04e4cbcc  03 2f 44 f0  lw       t5, -0xfc(s0)
04e4cbd0  a3 82 c4 1f  sb       t3, 0x1e5(s1)
04e4cbd4  23 82 64 1e  sb       t1, 0x1e4(s1)
04e4cbd8  23 9f e4 21  sh       t5, 0x21e(s1)
04e4cbdc  23 83 14 1f  sb       a7, 0x1e6(s1)
04e4cbe0  a3 83 04 1f  sb       a6, 0x1e7(s1)
04e4cbe4  23 ae a4 1e  sw       a0, 0x1fc(s1)
04e4cbe8  23 a2 b4 20  sw       a1, 0x204(s1)
04e4cbec  23 a6 c4 20  sw       a2, 0x20c(s1)
04e4cbf0  93 06 00 02  addi     a3, zero, 0x20
04e4cbf4  63 f2 46 07  bgeu     a3, s4, 0x4e4cc58
04e4cbf8  23 84 14 1e  sb       ra, 0x1e8(s1)
04e4cbfc  a3 84 f4 1e  sb       a5, 0x1e9(s1)
04e4cc00  93 06 10 02  addi     a3, zero, 0x21
04e4cc04  63 0a da 04  beq      s4, a3, 0x4e4cc58
04e4cc08  23 85 94 1f  sb       s9, 0x1ea(s1)
04e4cc0c  93 06 40 02  addi     a3, zero, 0x24
04e4cc10  63 f4 46 05  bgeu     a3, s4, 0x4e4cc58
04e4cc14  a3 85 24 1f  sb       s2, 0x1eb(s1)
04e4cc18  93 06 50 02  addi     a3, zero, 0x25
04e4cc1c  63 0e da 02  beq      s4, a3, 0x4e4cc58
04e4cc20  9b d6 19 00  srliw    a3, s3, 1
04e4cc24  13 77 17 00  andi     a4, a4, 1
04e4cc28  93 f6 16 00  andi     a3, a3, 1
04e4cc2c  23 80 e4 6e  sb       a4, 0x6e0(s1)
04e4cc30  a3 80 d4 6e  sb       a3, 0x6e1(s1)
04e4cc34  13 07 60 02  addi     a4, zero, 0x26
04e4cc38  63 00 ea 02  beq      s4, a4, 0x4e4cc58
04e4cc3c  23 86 74 1e  sb       t2, 0x1ec(s1)
04e4cc40  13 07 b0 02  addi     a4, zero, 0x2b
04e4cc44  63 7a 47 01  bgeu     a4, s4, 0x4e4cc58
04e4cc48  37 17 00 00  lui      a4, 1
04e4cc4c  a3 86 54 1e  sb       t0, 0x1ed(s1)
04e4cc50  33 87 e4 00  add      a4, s1, a4
04e4cc54  23 24 f7 97  sw       t6, -0x698(a4)
04e4cc58  37 1b 00 00  lui      s6, 1
04e4cc5c  93 0c 0b 98  addi     s9, s6, -0x680
04e4cc60  b3 8c 94 01  add      s9, s1, s9
04e4cc64  93 05 00 00  mv       a1, zero
04e4cc68  13 85 0c 00  mv       a0, s9
04e4cc6c  97 f0 62 00  auipc    ra, 0x62f
04e4cc70  e7 80 40 e7  jalr     ra, ra, -0x18c    # 0x547bae0
04e4cc74  1b 09 05 00  sext.w   s2, a0
04e4cc78  e3 16 09 64  bnez     s2, 0x4e4dac4
04e4cc7c  9b d9 39 00  srliw    s3, s3, 3
04e4cc80  93 f9 19 00  andi     s3, s3, 1
04e4cc84  33 8b 64 01  add      s6, s1, s6
04e4cc88  23 0e 3b 97  sb       s3, -0x684(s6)
04e4cc8c  e3 94 09 34  bnez     s3, 0x4e4d7d4
04e4cc90  13 07 00 03  addi     a4, zero, 0x30
04e4cc94  63 74 47 03  bgeu     a4, s4, 0x4e4ccbc
04e4cc98  83 37 04 e3  ld       a5, -0x1d0(s0)
04e4cc9c  13 07 10 03  addi     a4, zero, 0x31
04e4cca0  23 87 f4 1e  sb       a5, 0x1ee(s1)
04e4cca4  63 0c ea 00  beq      s4, a4, 0x4e4ccbc
04e4cca8  a3 87 84 1f  sb       s8, 0x1ef(s1)
04e4ccac  13 07 20 03  addi     a4, zero, 0x32
04e4ccb0  63 06 ea 00  beq      s4, a4, 0x4e4ccbc
04e4ccb4  83 37 04 e0  ld       a5, -0x200(s0)
04e4ccb8  23 8a f4 1e  sb       a5, 0x1f4(s1)
04e4ccbc  83 37 84 e3  ld       a5, -0x1c8(s0)
04e4ccc0  63 86 07 16  beqz     a5, 0x4e4ce2c
04e4ccc4  83 37 04 e1  ld       a5, -0x1f0(s0)
04e4ccc8  03 37 84 e2  ld       a4, -0x1d8(s0)
04e4cccc  23 34 24 dd  sd       s2, -0x238(s0)
04e4ccd0  93 f9 f7 0f  andi     s3, a5, 0xff
04e4ccd4  93 07 f0 0f  addi     a5, zero, 0xff
04e4ccd8  93 97 07 03  slli     a5, a5, 0x30
04e4ccdc  bb 89 e9 00  addw     s3, s3, a4
04e4cce0  03 37 84 e0  ld       a4, -0x1f8(s0)
04e4cce4  93 87 f7 0f  addi     a5, a5, 0xff
04e4cce8  23 30 f4 e0  sd       a5, -0x200(s0)
04e4ccec  03 39 84 e1  ld       s2, -0x1e8(s0)
04e4ccf0  93 87 6d 33  addi     a5, s11, 0x336
04e4ccf4  13 77 f7 0f  andi     a4, a4, 0xff
04e4ccf8  37 6c 0a 04  lui      s8, 0x40a6
04e4ccfc  b7 7c 33 01  lui      s9, 0x1337
04e4cd00  23 30 f4 de  sd       a5, -0x220(s0)
04e4cd04  93 87 04 00  mv       a5, s1
04e4cd08  23 38 e4 e2  sd       a4, -0x1d0(s0)
04e4cd0c  93 84 0d 00  mv       s1, s11
04e4cd10  13 0a 00 00  mv       s4, zero
04e4cd14  93 8d 0b 00  mv       s11, s7
04e4cd18  13 0b 00 00  mv       s6, zero
04e4cd1c  13 0c 4c 54  addi     s8, s8, 0x544
04e4cd20  93 8c 2c 4e  addi     s9, s9, 0x4e2
04e4cd24  93 8b 07 00  mv       s7, a5
04e4cd28  13 07 09 00  mv       a4, s2
04e4cd2c  93 06 00 00  mv       a3, zero
04e4cd30  13 86 09 00  mv       a2, s3
04e4cd34  93 05 84 e7  addi     a1, s0, -0x188
04e4cd38  13 05 0d 00  mv       a0, s10
04e4cd3c  97 c0 fb ff  auipc    ra, 0xfffbc
04e4cd40  e7 80 80 32  jalr     ra, ra, 0x328    # 0x4e09064
04e4cd44  1b 05 05 00  sext.w   a0, a0
04e4cd48  e3 1c 05 5a  bnez     a0, 0x4e4db00
04e4cd4c  83 47 84 e7  lbu      a5, -0x188(s0)
04e4cd50  03 27 04 ed  lw       a4, -0x130(s0)
04e4cd54  93 f7 f7 00  andi     a5, a5, 0xf
04e4cd58  1b 17 47 00  slliw    a4, a4, 4
04e4cd5c  b3 e7 e7 00  or       a5, a5, a4
04e4cd60  93 f7 f7 0f  andi     a5, a5, 0xff
04e4cd64  63 8e 07 08  beqz     a5, 0x4e4ce00
04e4cd68  13 07 70 00  addi     a4, zero, 7
04e4cd6c  63 8a e7 08  beq      a5, a4, 0x4e4ce00
04e4cd70  13 07 80 02  addi     a4, zero, 0x28
04e4cd74  63 76 57 1f  bgeu     a4, s5, 0x4e4cf60
04e4cd78  03 27 04 ea  lw       a4, -0x160(s0)
04e4cd7c  13 77 27 00  andi     a4, a4, 2
04e4cd80  63 00 07 1e  beqz     a4, 0x4e4cf60
04e4cd84  03 27 44 ea  lw       a4, -0x15c(s0)
04e4cd88  23 83 e4 04  sb       a4, 0x46(s1)
04e4cd8c  03 27 84 ea  lw       a4, -0x158(s0)
04e4cd90  a3 83 e4 04  sb       a4, 0x47(s1)
04e4cd94  03 27 04 eb  lw       a4, -0x150(s0)
04e4cd98  23 95 e4 04  sh       a4, 0x4a(s1)
04e4cd9c  03 27 c4 ea  lw       a4, -0x154(s0)
04e4cda0  23 94 e4 04  sh       a4, 0x48(s1)
04e4cda4  13 07 30 01  addi     a4, zero, 0x13
04e4cda8  e3 6c f7 12  bltu     a4, a5, 0x4e4d6e0
04e4cdac  93 97 27 00  slli     a5, a5, 2
04e4cdb0  b3 87 87 01  add      a5, a5, s8
04e4cdb4  83 a7 07 00  lw       a5, 0(a5)
04e4cdb8  67 80 07 00  jr       a5
04e4cdbc  a3 82 f4 24  sb       a5, 0x245(s1)
04e4cdc0  83 27 84 eb  lw       a5, -0x148(s0)
04e4cdc4  23 83 f4 24  sb       a5, 0x246(s1)
04e4cdc8  83 35 04 e2  ld       a1, -0x1e0(s0)
04e4cdcc  13 86 04 00  mv       a2, s1
04e4cdd0  13 85 0d 00  mv       a0, s11
04e4cdd4  97 10 65 00  auipc    ra, 0x651
04e4cdd8  e7 80 80 aa  jalr     ra, ra, -0x558    # 0x549d87c
04e4cddc  e3 04 05 76  beqz     a0, 0x4e4dd44
04e4cde0  83 b7 0b 03  ld       a5, 0x30(s7)
04e4cde4  13 16 0a 03  slli     a2, s4, 0x30
04e4cde8  93 05 05 00  mv       a1, a0
04e4cdec  13 56 06 03  srli     a2, a2, 0x30
04e4cdf0  13 85 0b 00  mv       a0, s7
04e4cdf4  e7 80 07 00  jalr     a5
04e4cdf8  1b 05 05 00  sext.w   a0, a0
04e4cdfc  e3 1e 05 32  bnez     a0, 0x4e4d938
04e4ce00  83 37 04 e3  ld       a5, -0x1d0(s0)
04e4ce04  1b 0a 1a 00  addiw    s4, s4, 1
04e4ce08  13 7b fa 0f  andi     s6, s4, 0xff
04e4ce0c  bb 89 f9 00  addw     s3, s3, a5
04e4ce10  83 37 84 e3  ld       a5, -0x1c8(s0)
04e4ce14  e3 6a fb f0  bltu     s6, a5, 0x4e4cd28
04e4ce18  03 39 84 dc  ld       s2, -0x238(s0)
04e4ce1c  93 87 0b 00  mv       a5, s7
04e4ce20  93 8b 0d 00  mv       s7, s11
04e4ce24  93 8d 04 00  mv       s11, s1
04e4ce28  93 84 07 00  mv       s1, a5
04e4ce2c  83 37 04 df  ld       a5, -0x210(s0)
04e4ce30  93 f9 f7 0f  andi     s3, a5, 0xff
04e4ce34  63 84 09 32  beqz     s3, 0x4e4d15c
04e4ce38  83 37 84 df  ld       a5, -0x208(s0)
04e4ce3c  93 06 10 01  addi     a3, zero, 0x11
04e4ce40  13 f7 f7 0f  andi     a4, a5, 0xff
04e4ce44  e3 e4 e6 74  bltu     a3, a4, 0x4e4dd8c
04e4ce48  93 06 d0 00  addi     a3, zero, 0xd
04e4ce4c  e3 ee e6 7c  bltu     a3, a4, 0x4e4de28
04e4ce50  93 06 90 00  addi     a3, zero, 9
04e4ce54  e3 ee e6 7e  bltu     a3, a4, 0x4e4de50
04e4ce58  37 6c 0a 04  lui      s8, 0x40a6
04e4ce5c  93 06 30 00  addi     a3, zero, 3
04e4ce60  13 0c 8c 6a  addi     s8, s8, 0x6a8
04e4ce64  63 e4 e6 00  bltu     a3, a4, 0x4e4ce6c
04e4ce68  6f 10 40 19  j        0x4e4dffc
04e4ce6c  83 37 84 de  ld       a5, -0x218(s0)
04e4ce70  13 0a 00 00  mv       s4, zero
04e4ce74  13 0b 00 00  mv       s6, zero
04e4ce78  93 f6 f7 0f  andi     a3, a5, 0xff
04e4ce7c  83 37 84 e0  ld       a5, -0x1f8(s0)
04e4ce80  13 f7 f7 0f  andi     a4, a5, 0xff
04e4ce84  bb 87 e6 02  mulw     a5, a3, a4
04e4ce88  03 37 04 e1  ld       a4, -0x1f0(s0)
04e4ce8c  83 36 84 e2  ld       a3, -0x1d8(s0)
04e4ce90  13 77 f7 0f  andi     a4, a4, 0xff
04e4ce94  3b 07 d7 00  addw     a4, a4, a3
04e4ce98  83 36 84 df  ld       a3, -0x208(s0)
04e4ce9c  23 24 e4 e0  sw       a4, -0x1f8(s0)
04e4cea0  23 3c 24 df  sd       s2, -0x208(s0)
04e4cea4  93 fc f6 0f  andi     s9, a3, 0xff
04e4cea8  bb 0a f7 00  addw     s5, a4, a5
04e4ceac  23 20 f4 e0  sw       a5, -0x200(s0)
04e4ceb0  93 87 0d 49  addi     a5, s11, 0x490
04e4ceb4  23 3c f4 e2  sd       a5, -0x1c8(s0)
04e4ceb8  37 07 00 01  lui      a4, 0x1000
04e4cebc  93 87 84 22  addi     a5, s1, 0x228
04e4cec0  23 38 f4 e2  sd       a5, -0x1d0(s0)
04e4cec4  03 39 04 e2  ld       s2, -0x1e0(s0)
04e4cec8  93 07 f7 ff  addi     a5, a4, -1
04e4cecc  9b 86 0c 00  sext.w   a3, s9
04e4ced0  23 34 f4 e2  sd       a5, -0x1d8(s0)
04e4ced4  93 87 cd 52  addi     a5, s11, 0x52c
04e4ced8  23 38 d4 e0  sd       a3, -0x1f0(s0)
04e4cedc  23 3c f4 e0  sd       a5, -0x1e8(s0)
04e4cee0  13 07 0c 00  mv       a4, s8
04e4cee4  93 06 00 00  mv       a3, zero
04e4cee8  13 86 0a 00  mv       a2, s5
04e4ceec  93 05 84 e4  addi     a1, s0, -0x1b8
04e4cef0  13 05 0d 00  mv       a0, s10
04e4cef4  97 c0 fb ff  auipc    ra, 0xfffbc
04e4cef8  e7 80 00 17  jalr     ra, ra, 0x170    # 0x4e09064
04e4cefc  1b 05 05 00  sext.w   a0, a0
04e4cf00  e3 14 05 76  bnez     a0, 0x4e4de68
04e4cf04  03 27 84 e4  lw       a4, -0x1b8(s0)
04e4cf08  13 77 f7 00  andi     a4, a4, 0xf
04e4cf0c  e3 0a 07 26  beqz     a4, 0x4e4d980
04e4cf10  93 07 20 00  addi     a5, zero, 2
04e4cf14  e3 08 f7 54  beq      a4, a5, 0x4e4dc64
04e4cf18  93 07 30 00  addi     a5, zero, 3
04e4cf1c  e3 04 f7 50  beq      a4, a5, 0x4e4dc24
04e4cf20  93 07 10 00  addi     a5, zero, 1
04e4cf24  e3 06 f7 46  beq      a4, a5, 0x4e4db90
04e4cf28  b7 94 a4 05  lui      s1, 0x5a49
04e4cf2c  93 84 04 6c  addi     s1, s1, 0x6c0
04e4cf30  93 86 04 2b  addi     a3, s1, 0x2b0
04e4cf34  93 05 04 f7  addi     a1, s0, -0x90
04e4cf38  13 05 30 00  addi     a0, zero, 3
04e4cf3c  23 38 64 f7  sd       s6, -0x90(s0)
04e4cf40  23 3c e4 f6  sd       a4, -0x88(s0)
04e4cf44  23 30 d4 f8  sd       a3, -0x80(s0)
04e4cf48  97 90 90 00  auipc    ra, 0x909
04e4cf4c  e7 80 40 16  jalr     ra, ra, 0x164    # 0x57560ac
04e4cf50  93 05 04 f7  addi     a1, s0, -0x90
04e4cf54  13 05 10 00  addi     a0, zero, 1
04e4cf58  93 84 84 2c  addi     s1, s1, 0x2c8
04e4cf5c  6f 00 40 1e  j        0x4e4d140
04e4cf60  13 06 60 00  addi     a2, zero, 6
04e4cf64  93 05 00 00  mv       a1, zero
04e4cf68  13 85 64 04  addi     a0, s1, 0x46
04e4cf6c  23 3c f4 e0  sd       a5, -0x1e8(s0)
04e4cf70  97 90 7e 00  auipc    ra, 0x7e9
04e4cf74  e7 80 80 20  jalr     ra, ra, 0x208    # 0x5636178
04e4cf78  83 37 84 e1  ld       a5, -0x1e8(s0)
04e4cf7c  6f f0 9f e2  j        0x4e4cda4
04e4cf80  03 36 84 e2  ld       a2, -0x1d8(s0)
04e4cf84  37 67 0a 04  lui      a4, 0x40a6
04e4cf88  13 07 07 70  addi     a4, a4, 0x700
04e4cf8c  93 06 00 00  mv       a3, zero
04e4cf90  93 05 04 ef  addi     a1, s0, -0x110
04e4cf94  13 05 0d 00  mv       a0, s10
04e4cf98  97 c0 fb ff  auipc    ra, 0xfffbc
04e4cf9c  e7 80 c0 0c  jalr     ra, ra, 0xcc    # 0x4e09064
04e4cfa0  1b 09 05 00  sext.w   s2, a0
04e4cfa4  e3 0e 09 a4  beqz     s2, 0x4e4ca00
04e4cfa8  b7 94 a4 05  lui      s1, 0x5a49
04e4cfac  93 84 04 6c  addi     s1, s1, 0x6c0
04e4cfb0  93 16 09 02  slli     a3, s2, 0x20
04e4cfb4  13 87 04 fb  addi     a4, s1, -0x50
04e4cfb8  93 d6 06 02  srli     a3, a3, 0x20
04e4cfbc  93 05 04 f7  addi     a1, s0, -0x90
04e4cfc0  13 05 20 00  addi     a0, zero, 2
04e4cfc4  23 38 d4 f6  sd       a3, -0x90(s0)
04e4cfc8  23 3c e4 f6  sd       a4, -0x88(s0)
04e4cfcc  97 90 90 00  auipc    ra, 0x909
04e4cfd0  e7 80 00 0e  jalr     ra, ra, 0xe0    # 0x57560ac
04e4cfd4  93 05 04 f7  addi     a1, s0, -0x90
04e4cfd8  13 05 10 00  addi     a0, zero, 1
04e4cfdc  93 84 84 fc  addi     s1, s1, -0x38
04e4cfe0  23 38 94 f6  sd       s1, -0x90(s0)
04e4cfe4  97 90 90 00  auipc    ra, 0x909
04e4cfe8  e7 80 80 0c  jalr     ra, ra, 0xc8    # 0x57560ac
04e4cfec  97 80 7f 00  auipc    ra, 0x7f8
04e4cff0  e7 80 c0 bb  jalr     ra, ra, -0x444    # 0x5644ba8
04e4cff4  73 00 10 00  ebreak   
04e4cff8  6f 00 40 16  j        0x4e4d15c
04e4cffc  37 6f 0a 04  lui      t5, 0x40a6
04e4d000  13 0f 0f 78  addi     t5, t5, 0x780
04e4d004  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4d008  6f f0 5f ba  j        0x4e4cbac
04e4d00c  83 27 c4 e8  lw       a5, -0x174(s0)
04e4d010  83 26 04 e9  lw       a3, -0x170(s0)
04e4d014  1b d7 87 00  srliw    a4, a5, 8
04e4d018  93 f5 f7 0f  andi     a1, a5, 0xff
04e4d01c  13 77 f7 0f  andi     a4, a4, 0xff
04e4d020  13 f6 16 00  andi     a2, a3, 1
04e4d024  23 90 b4 32  sh       a1, 0x320(s1)
04e4d028  23 91 e4 32  sh       a4, 0x322(s1)
04e4d02c  23 87 c4 34  sb       a2, 0x34e(s1)
04e4d030  e3 1c 06 04  bnez     a2, 0x4e4d888
04e4d034  37 17 00 10  lui      a4, 0x10001
04e4d038  23 a8 e4 34  sw       a4, 0x350(s1)
04e4d03c  03 b7 84 34  ld       a4, 0x348(s1)
04e4d040  83 36 04 e0  ld       a3, -0x200(s0)
04e4d044  33 77 d7 00  and      a4, a4, a3
04e4d048  e3 0e 07 30  beqz     a4, 0x4e4db64
04e4d04c  1b d7 07 01  srliw    a4, a5, 0x10
04e4d050  13 77 f7 0f  andi     a4, a4, 0xff
04e4d054  9b d7 87 01  srliw    a5, a5, 0x18
04e4d058  23 96 f4 34  sh       a5, 0x34c(s1)
04e4d05c  23 95 e4 34  sh       a4, 0x34a(s1)
04e4d060  93 07 c0 01  addi     a5, zero, 0x1c
04e4d064  6f 00 00 02  j        0x4e4d084
04e4d068  83 27 c4 e8  lw       a5, -0x174(s0)
04e4d06c  23 a2 f4 32  sw       a5, 0x324(s1)
04e4d070  83 27 04 e9  lw       a5, -0x170(s0)
04e4d074  23 a0 f4 32  sw       a5, 0x320(s1)
04e4d078  83 27 44 e9  lw       a5, -0x16c(s0)
04e4d07c  23 84 f4 32  sb       a5, 0x328(s1)
04e4d080  93 07 b0 01  addi     a5, zero, 0x1b
04e4d084  23 80 f4 00  sb       a5, 0(s1)
04e4d088  83 27 84 e7  lw       a5, -0x188(s0)
04e4d08c  83 26 84 e8  lw       a3, -0x178(s0)
04e4d090  03 27 c4 e9  lw       a4, -0x164(s0)
04e4d094  9b d7 47 00  srliw    a5, a5, 4
04e4d098  93 f7 17 00  andi     a5, a5, 1
04e4d09c  03 26 c4 e7  lw       a2, -0x184(s0)
04e4d0a0  23 85 f4 02  sb       a5, 0x2a(s1)
04e4d0a4  83 37 04 e8  ld       a5, -0x180(s0)
04e4d0a8  23 84 c4 02  sb       a2, 0x28(s1)
04e4d0ac  23 ac d4 02  sw       a3, 0x38(s1)
04e4d0b0  23 b8 f4 02  sd       a5, 0x30(s1)
04e4d0b4  23 ae e4 02  sw       a4, 0x3c(s1)
04e4d0b8  93 07 60 04  addi     a5, zero, 0x46
04e4d0bc  63 f2 57 6b  bgeu     a5, s5, 0x4e4d760
04e4d0c0  83 27 44 ed  lw       a5, -0x12c(s0)
04e4d0c4  23 a0 f4 04  sw       a5, 0x40(s1)
04e4d0c8  03 27 8d 3b  lw       a4, 0x3b8(s10)
04e4d0cc  83 47 44 eb  lbu      a5, -0x14c(s0)
04e4d0d0  63 e8 ec 64  bltu     s9, a4, 0x4e4d720
04e4d0d4  63 9a 07 68  bnez     a5, 0x4e4d768
04e4d0d8  93 07 10 00  addi     a5, zero, 1
04e4d0dc  23 82 f4 24  sb       a5, 0x244(s1)
04e4d0e0  83 27 04 ea  lw       a5, -0x160(s0)
04e4d0e4  13 07 10 00  addi     a4, zero, 1
04e4d0e8  9b d7 27 00  srliw    a5, a5, 2
04e4d0ec  93 f7 f7 00  andi     a5, a5, 0xf
04e4d0f0  e3 86 e7 cc  beq      a5, a4, 0x4e4cdbc
04e4d0f4  63 82 07 68  beqz     a5, 0x4e4d778
04e4d0f8  13 07 20 00  addi     a4, zero, 2
04e4d0fc  e3 80 e7 cc  beq      a5, a4, 0x4e4cdbc
04e4d100  13 07 30 00  addi     a4, zero, 3
04e4d104  e3 8c e7 ca  beq      a5, a4, 0x4e4cdbc
04e4d108  83 66 84 eb  lwu      a3, -0x148(s0)
04e4d10c  93 8d 04 00  mv       s11, s1
04e4d110  b7 94 a4 05  lui      s1, 0x5a49
04e4d114  93 84 04 6c  addi     s1, s1, 0x6c0
04e4d118  13 87 04 16  addi     a4, s1, 0x160
04e4d11c  93 05 04 f7  addi     a1, s0, -0x90
04e4d120  13 05 20 00  addi     a0, zero, 2
04e4d124  23 38 d4 f6  sd       a3, -0x90(s0)
04e4d128  23 3c e4 f6  sd       a4, -0x88(s0)
04e4d12c  97 90 90 00  auipc    ra, 0x909
04e4d130  e7 80 00 f8  jalr     ra, ra, -0x80    # 0x57560ac
04e4d134  93 05 04 f7  addi     a1, s0, -0x90
04e4d138  13 05 10 00  addi     a0, zero, 1
04e4d13c  93 84 84 17  addi     s1, s1, 0x178
04e4d140  23 38 94 f6  sd       s1, -0x90(s0)
04e4d144  97 90 90 00  auipc    ra, 0x909
04e4d148  e7 80 80 f6  jalr     ra, ra, -0x98    # 0x57560ac
04e4d14c  97 80 7f 00  auipc    ra, 0x7f8
04e4d150  e7 80 c0 a5  jalr     ra, ra, -0x5a4    # 0x5644ba8
04e4d154  73 00 10 00  ebreak   
04e4d158  13 09 00 04  addi     s2, zero, 0x40
04e4d15c  13 85 0d 00  mv       a0, s11
04e4d160  97 80 7e 00  auipc    ra, 0x7e8
04e4d164  e7 80 80 d7  jalr     ra, ra, -0x288    # 0x5634ed8
04e4d168  b7 c7 17 04  lui      a5, 0x417c
04e4d16c  03 37 84 f8  ld       a4, -0x78(s0)
04e4d170  83 b7 07 d9  ld       a5, -0x270(a5)
04e4d174  13 05 09 00  mv       a0, s2
04e4d178  e3 1c f7 62  bne      a4, a5, 0x4e4dfb0
04e4d17c  83 30 81 23  ld       ra, 0x238(sp)
04e4d180  03 34 01 23  ld       s0, 0x230(sp)
04e4d184  83 34 81 22  ld       s1, 0x228(sp)
04e4d188  03 39 01 22  ld       s2, 0x220(sp)
04e4d18c  83 39 81 21  ld       s3, 0x218(sp)
04e4d190  03 3a 01 21  ld       s4, 0x210(sp)
04e4d194  83 3a 81 20  ld       s5, 0x208(sp)
04e4d198  03 3b 01 20  ld       s6, 0x200(sp)
04e4d19c  83 3b 81 1f  ld       s7, 0x1f8(sp)
04e4d1a0  03 3c 01 1f  ld       s8, 0x1f0(sp)
04e4d1a4  83 3c 81 1e  ld       s9, 0x1e8(sp)
04e4d1a8  03 3d 01 1e  ld       s10, 0x1e0(sp)
04e4d1ac  83 3d 81 1d  ld       s11, 0x1d8(sp)
04e4d1b0  13 01 01 24  addi     sp, sp, 0x240
04e4d1b4  67 80 00 00  ret      
04e4d1b8  13 86 0a 00  mv       a2, s5
04e4d1bc  93 05 84 e7  addi     a1, s0, -0x188
04e4d1c0  13 85 04 00  mv       a0, s1
04e4d1c4  97 f0 ff ff  auipc    ra, 0xfffff
04e4d1c8  e7 80 80 5c  jalr     ra, ra, 0x5c8    # 0x4e4c78c
04e4d1cc  03 27 04 e9  lw       a4, -0x170(s0)
04e4d1d0  03 26 c4 e8  lw       a2, -0x174(s0)
04e4d1d4  93 07 00 01  addi     a5, zero, 0x10
04e4d1d8  9b 56 87 00  srliw    a3, a4, 8
04e4d1dc  93 f6 f6 0f  andi     a3, a3, 0xff
04e4d1e0  13 77 f7 0f  andi     a4, a4, 0xff
04e4d1e4  23 a0 c4 34  sw       a2, 0x340(s1)
04e4d1e8  23 92 e4 34  sh       a4, 0x344(s1)
04e4d1ec  23 93 d4 34  sh       a3, 0x346(s1)
04e4d1f0  6f f0 5f e9  j        0x4e4d084
04e4d1f4  83 27 c4 e8  lw       a5, -0x174(s0)
04e4d1f8  9b d6 87 40  sraiw    a3, a5, 8
04e4d1fc  1b d7 97 40  sraiw    a4, a5, 9
04e4d200  13 77 17 00  andi     a4, a4, 1
04e4d204  13 f6 f7 0f  andi     a2, a5, 0xff
04e4d208  93 f6 16 00  andi     a3, a3, 1
04e4d20c  a3 8b e4 32  sb       a4, 0x337(s1)
04e4d210  23 99 c4 32  sh       a2, 0x332(s1)
04e4d214  23 8a d4 32  sb       a3, 0x334(s1)
04e4d218  13 f7 07 40  andi     a4, a5, 0x400
04e4d21c  63 1e 07 64  bnez     a4, 0x4e4d878
04e4d220  13 07 f0 0f  addi     a4, zero, 0xff
04e4d224  23 9c e4 32  sh       a4, 0x338(s1)
04e4d228  37 07 08 00  lui      a4, 0x80
04e4d22c  33 f7 e7 00  and      a4, a5, a4
04e4d230  b3 36 e0 00  snez     a3, a4
04e4d234  23 8d d4 32  sb       a3, 0x33a(s1)
04e4d238  83 26 04 e9  lw       a3, -0x170(s0)
04e4d23c  e3 0e 07 12  beqz     a4, 0x4e4db78
04e4d240  9b d7 47 01  srliw    a5, a5, 0x14
04e4d244  1b d6 06 01  srliw    a2, a3, 0x10
04e4d248  93 f7 f7 0f  andi     a5, a5, 0xff
04e4d24c  13 76 f6 0f  andi     a2, a2, 0xff
04e4d250  1b d7 86 01  srliw    a4, a3, 0x18
04e4d254  23 9e f4 32  sh       a5, 0x33c(s1)
04e4d258  23 9f c4 32  sh       a2, 0x33e(s1)
04e4d25c  23 90 e4 34  sh       a4, 0x340(s1)
04e4d260  03 45 c4 eb  lbu      a0, -0x144(s0)
04e4d264  9b d7 86 00  srliw    a5, a3, 8
04e4d268  83 35 04 de  ld       a1, -0x220(s0)
04e4d26c  93 f7 f7 0f  andi     a5, a5, 0xff
04e4d270  a3 8a d4 32  sb       a3, 0x335(s1)
04e4d274  23 98 f4 32  sh       a5, 0x330(s1)
04e4d278  13 75 35 00  andi     a0, a0, 3
04e4d27c  97 f0 ff ff  auipc    ra, 0xfffff
04e4d280  e7 80 00 5a  jalr     ra, ra, 0x5a0    # 0x4e4c81c
04e4d284  1b 05 05 00  sext.w   a0, a0
04e4d288  e3 1e 05 44  bnez     a0, 0x4e4dee4
04e4d28c  83 27 c4 e8  lw       a5, -0x174(s0)
04e4d290  93 86 84 34  addi     a3, s1, 0x348
04e4d294  13 85 06 00  mv       a0, a3
04e4d298  9b d7 c7 41  sraiw    a5, a5, 0x1c
04e4d29c  93 f7 17 00  andi     a5, a5, 1
04e4d2a0  93 05 00 00  mv       a1, zero
04e4d2a4  23 82 f4 34  sb       a5, 0x344(s1)
04e4d2a8  23 3c d4 e0  sd       a3, -0x1e8(s0)
04e4d2ac  97 f0 62 00  auipc    ra, 0x62f
04e4d2b0  e7 80 40 83  jalr     ra, ra, -0x7cc    # 0x547bae0
04e4d2b4  1b 05 05 00  sext.w   a0, a0
04e4d2b8  83 36 84 e1  ld       a3, -0x1e8(s0)
04e4d2bc  e3 16 05 30  bnez     a0, 0x4e4ddc8
04e4d2c0  03 c7 44 34  lbu      a4, 0x344(s1)
04e4d2c4  93 07 f0 00  addi     a5, zero, 0xf
04e4d2c8  e3 0e 07 da  beqz     a4, 0x4e4d084
04e4d2cc  83 25 44 e9  lw       a1, -0x16c(s0)
04e4d2d0  13 85 06 00  mv       a0, a3
04e4d2d4  23 3c f4 e0  sd       a5, -0x1e8(s0)
04e4d2d8  97 f0 62 00  auipc    ra, 0x62f
04e4d2dc  e7 80 c0 a7  jalr     ra, ra, -0x584    # 0x547bd54
04e4d2e0  83 37 84 e1  ld       a5, -0x1e8(s0)
04e4d2e4  6f f0 1f da  j        0x4e4d084
04e4d2e8  b7 27 00 00  lui      a5, 2
04e4d2ec  b3 87 fd 00  add      a5, s11, a5
04e4d2f0  83 b6 07 a8  ld       a3, -0x580(a5)
04e4d2f4  13 86 0a 00  mv       a2, s5
04e4d2f8  93 05 84 e7  addi     a1, s0, -0x188
04e4d2fc  13 85 04 00  mv       a0, s1
04e4d300  23 3c d4 e0  sd       a3, -0x1e8(s0)
04e4d304  97 f0 ff ff  auipc    ra, 0xfffff
04e4d308  e7 80 80 48  jalr     ra, ra, 0x488    # 0x4e4c78c
04e4d30c  83 27 84 e7  lw       a5, -0x188(s0)
04e4d310  03 27 c4 e8  lw       a4, -0x174(s0)
04e4d314  83 36 84 e1  ld       a3, -0x1e8(s0)
04e4d318  9b d7 77 40  sraiw    a5, a5, 7
04e4d31c  93 f7 17 00  andi     a5, a5, 1
04e4d320  23 80 f4 34  sb       a5, 0x340(s1)
04e4d324  83 27 04 e9  lw       a5, -0x170(s0)
04e4d328  1b 56 07 01  srliw    a2, a4, 0x10
04e4d32c  23 9a c4 32  sh       a2, 0x334(s1)
04e4d330  a3 88 f4 32  sb       a5, 0x331(s1)
04e4d334  23 99 e4 32  sh       a4, 0x332(s1)
04e4d338  13 06 10 00  addi     a2, zero, 1
04e4d33c  93 85 06 00  mv       a1, a3
04e4d340  13 85 0d 00  mv       a0, s11
04e4d344  97 60 6e 00  auipc    ra, 0x6e6
04e4d348  e7 80 40 9b  jalr     ra, ra, -0x64c    # 0x5532cf8
04e4d34c  a3 81 a4 34  sb       a0, 0x343(s1)
04e4d350  93 07 f0 0f  addi     a5, zero, 0xff
04e4d354  e3 0c f5 34  beq      a0, a5, 0x4e4deac
04e4d358  83 26 04 e9  lw       a3, -0x170(s0)
04e4d35c  83 27 04 ea  lw       a5, -0x160(s0)
04e4d360  83 25 c4 e7  lw       a1, -0x184(s0)
04e4d364  9b d6 86 00  srliw    a3, a3, 8
04e4d368  13 f7 07 08  andi     a4, a5, 0x80
04e4d36c  a3 84 d4 34  sb       a3, 0x349(s1)
04e4d370  83 56 44 e9  lhu      a3, -0x16c(s0)
04e4d374  9b d7 67 40  sraiw    a5, a5, 6
04e4d378  1b 07 07 00  sext.w   a4, a4
04e4d37c  93 f7 17 00  andi     a5, a5, 1
04e4d380  33 36 e0 00  snez     a2, a4
04e4d384  23 84 b4 34  sb       a1, 0x348(s1)
04e4d388  23 95 d4 34  sh       a3, 0x34a(s1)
04e4d38c  23 88 f4 32  sb       a5, 0x330(s1)
04e4d390  23 86 c4 34  sb       a2, 0x34c(s1)
04e4d394  63 12 07 52  bnez     a4, 0x4e4d8b8
04e4d398  03 27 44 ec  lw       a4, -0x13c(s0)
04e4d39c  93 07 b0 00  addi     a5, zero, 0xb
04e4d3a0  93 76 17 00  andi     a3, a4, 1
04e4d3a4  a3 80 d4 34  sb       a3, 0x341(s1)
04e4d3a8  e3 8e 06 cc  beqz     a3, 0x4e4d084
04e4d3ac  1b 57 87 01  srliw    a4, a4, 0x18
04e4d3b0  23 81 e4 34  sb       a4, 0x342(s1)
04e4d3b4  6f f0 1f cd  j        0x4e4d084
04e4d3b8  03 57 c4 e8  lhu      a4, -0x174(s0)
04e4d3bc  83 27 c4 e8  lw       a5, -0x174(s0)
04e4d3c0  23 9e e4 32  sh       a4, 0x33c(s1)
04e4d3c4  13 97 f7 02  slli     a4, a5, 0x2f
04e4d3c8  63 52 07 4a  bgez     a4, 0x4e4d86c
04e4d3cc  83 27 04 e9  lw       a5, -0x170(s0)
04e4d3d0  93 06 10 00  addi     a3, zero, 1
04e4d3d4  23 a4 d4 32  sw       a3, 0x328(s1)
04e4d3d8  1b d7 07 01  srliw    a4, a5, 0x10
04e4d3dc  23 96 f4 32  sh       a5, 0x32c(s1)
04e4d3e0  83 27 44 e9  lw       a5, -0x16c(s0)
04e4d3e4  23 ac e4 32  sw       a4, 0x338(s1)
04e4d3e8  23 a8 f4 32  sw       a5, 0x330(s1)
04e4d3ec  83 27 84 e9  lw       a5, -0x168(s0)
04e4d3f0  23 aa f4 32  sw       a5, 0x334(s1)
04e4d3f4  93 07 a0 00  addi     a5, zero, 0xa
04e4d3f8  6f f0 df c8  j        0x4e4d084
04e4d3fc  03 47 e4 e8  lbu      a4, -0x172(s0)
04e4d400  83 56 c4 e8  lhu      a3, -0x174(s0)
04e4d404  93 07 30 00  addi     a5, zero, 3
04e4d408  13 77 17 00  andi     a4, a4, 1
04e4d40c  23 90 d4 32  sh       a3, 0x320(s1)
04e4d410  23 81 e4 32  sb       a4, 0x322(s1)
04e4d414  6f f0 1f c7  j        0x4e4d084
04e4d418  13 86 0a 00  mv       a2, s5
04e4d41c  93 05 84 e7  addi     a1, s0, -0x188
04e4d420  13 85 04 00  mv       a0, s1
04e4d424  97 f0 ff ff  auipc    ra, 0xfffff
04e4d428  e7 80 80 36  jalr     ra, ra, 0x368    # 0x4e4c78c
04e4d42c  03 27 c4 e8  lw       a4, -0x174(s0)
04e4d430  93 07 20 00  addi     a5, zero, 2
04e4d434  23 98 e4 32  sh       a4, 0x330(s1)
04e4d438  6f f0 df c4  j        0x4e4d084
04e4d43c  13 86 0a 00  mv       a2, s5
04e4d440  93 05 84 e7  addi     a1, s0, -0x188
04e4d444  13 85 04 00  mv       a0, s1
04e4d448  97 f0 ff ff  auipc    ra, 0xfffff
04e4d44c  e7 80 40 34  jalr     ra, ra, 0x344    # 0x4e4c78c
04e4d450  83 25 c4 e8  lw       a1, -0x174(s0)
04e4d454  03 27 84 e7  lw       a4, -0x188(s0)
04e4d458  83 26 04 e9  lw       a3, -0x170(s0)
04e4d45c  23 a8 b4 32  sw       a1, 0x330(s1)
04e4d460  13 77 07 04  andi     a4, a4, 0x40
04e4d464  83 55 04 e9  lhu      a1, -0x170(s0)
04e4d468  9b d7 06 41  sraiw    a5, a3, 0x10
04e4d46c  1b 07 07 00  sext.w   a4, a4
04e4d470  93 f7 17 00  andi     a5, a5, 1
04e4d474  33 36 e0 00  snez     a2, a4
04e4d478  23 8b f4 32  sb       a5, 0x336(s1)
04e4d47c  23 9a b4 32  sh       a1, 0x334(s1)
04e4d480  a3 8b c4 32  sb       a2, 0x337(s1)
04e4d484  93 07 10 00  addi     a5, zero, 1
04e4d488  e3 0e 07 be  beqz     a4, 0x4e4d084
04e4d48c  9b d6 86 01  srliw    a3, a3, 0x18
04e4d490  23 8c d4 32  sb       a3, 0x338(s1)
04e4d494  6f f0 1f bf  j        0x4e4d084
04e4d498  83 27 84 e7  lw       a5, -0x188(s0)
04e4d49c  83 55 c4 e8  lhu      a1, -0x174(s0)
04e4d4a0  83 26 c4 e8  lw       a3, -0x174(s0)
04e4d4a4  13 f7 07 02  andi     a4, a5, 0x20
04e4d4a8  1b 07 07 00  sext.w   a4, a4
04e4d4ac  33 36 e0 00  snez     a2, a4
04e4d4b0  23 98 b4 38  sh       a1, 0x390(s1)
04e4d4b4  23 80 c4 3c  sb       a2, 0x3c0(s1)
04e4d4b8  63 08 07 00  beqz     a4, 0x4e4d4c8
04e4d4bc  1b d7 77 40  sraiw    a4, a5, 7
04e4d4c0  13 77 17 00  andi     a4, a4, 1
04e4d4c4  a3 80 e4 3c  sb       a4, 0x3c1(s1)
04e4d4c8  93 f7 07 04  andi     a5, a5, 0x40
04e4d4cc  9b 87 07 00  sext.w   a5, a5
04e4d4d0  33 37 f0 00  snez     a4, a5
04e4d4d4  23 89 e4 38  sb       a4, 0x392(s1)
04e4d4d8  03 27 44 e9  lw       a4, -0x16c(s0)
04e4d4dc  63 9e 07 36  bnez     a5, 0x4e4d858
04e4d4e0  83 27 04 e9  lw       a5, -0x170(s0)
04e4d4e4  23 aa f4 38  sw       a5, 0x394(s1)
04e4d4e8  b7 17 00 00  lui      a5, 1
04e4d4ec  93 87 07 80  addi     a5, a5, -0x800
04e4d4f0  b3 77 f7 00  and      a5, a4, a5
04e4d4f4  33 36 f0 00  snez     a2, a5
04e4d4f8  23 83 c4 3c  sb       a2, 0x3c6(s1)
04e4d4fc  63 8e 07 64  beqz     a5, 0x4e4db58
04e4d500  83 27 84 ed  lw       a5, -0x128(s0)
04e4d504  1b 57 c7 00  srliw    a4, a4, 0xc
04e4d508  23 94 e4 3c  sh       a4, 0x3c8(s1)
04e4d50c  23 95 f4 3c  sh       a5, 0x3ca(s1)
04e4d510  83 b7 04 3c  ld       a5, 0x3c0(s1)
04e4d514  03 37 04 e0  ld       a4, -0x200(s0)
04e4d518  b3 f7 e7 00  and      a5, a5, a4
04e4d51c  63 86 07 62  beqz     a5, 0x4e4db48
04e4d520  9b d7 06 01  srliw    a5, a3, 0x10
04e4d524  93 f7 f7 0f  andi     a5, a5, 0xff
04e4d528  9b d6 86 01  srliw    a3, a3, 0x18
04e4d52c  23 91 f4 3c  sh       a5, 0x3c2(s1)
04e4d530  23 92 d4 3c  sh       a3, 0x3c4(s1)
04e4d534  83 26 84 e9  lw       a3, -0x168(s0)
04e4d538  93 07 f0 ff  addi     a5, zero, -1
04e4d53c  13 07 20 00  addi     a4, zero, 2
04e4d540  23 ac d4 38  sw       a3, 0x398(s1)
04e4d544  83 26 c4 eb  lw       a3, -0x144(s0)
04e4d548  23 82 f4 32  sb       a5, 0x324(s1)
04e4d54c  23 8a f4 32  sb       a5, 0x334(s1)
04e4d550  23 ae d4 38  sw       a3, 0x39c(s1)
04e4d554  83 26 04 ec  lw       a3, -0x140(s0)
04e4d558  23 82 f4 34  sb       a5, 0x344(s1)
04e4d55c  23 80 04 32  sb       zero, 0x320(s1)
04e4d560  23 a0 d4 3a  sw       a3, 0x3a0(s1)
04e4d564  83 26 c4 ed  lw       a3, -0x124(s0)
04e4d568  23 84 e4 32  sb       a4, 0x328(s1)
04e4d56c  23 a6 04 32  sw       zero, 0x32c(s1)
04e4d570  23 a2 d4 3a  sw       a3, 0x3a4(s1)
04e4d574  83 26 04 ee  lw       a3, -0x120(s0)
04e4d578  23 a8 04 32  sw       zero, 0x330(s1)
04e4d57c  23 8c e4 32  sb       a4, 0x338(s1)
04e4d580  23 a4 d4 3a  sw       a3, 0x3a8(s1)
04e4d584  23 ae 04 32  sw       zero, 0x33c(s1)
04e4d588  23 a0 04 34  sw       zero, 0x340(s1)
04e4d58c  23 84 e4 34  sb       a4, 0x348(s1)
04e4d590  23 a6 04 34  sw       zero, 0x34c(s1)
04e4d594  23 a8 04 34  sw       zero, 0x350(s1)
04e4d598  93 07 10 04  addi     a5, zero, 0x41
04e4d59c  63 fa 57 2b  bgeu     a5, s5, 0x4e4d850
04e4d5a0  83 27 44 e9  lw       a5, -0x16c(s0)
04e4d5a4  93 f7 07 10  andi     a5, a5, 0x100
04e4d5a8  9b 87 07 00  sext.w   a5, a5
04e4d5ac  33 37 f0 00  snez     a4, a5
04e4d5b0  23 80 e4 32  sb       a4, 0x320(s1)
04e4d5b4  63 82 07 06  beqz     a5, 0x4e4d618
04e4d5b8  83 28 44 ec  lw       a7, -0x13c(s0)
04e4d5bc  03 25 84 ec  lw       a0, -0x138(s0)
04e4d5c0  83 25 c4 ec  lw       a1, -0x134(s0)
04e4d5c4  37 07 01 00  lui      a4, 0x10
04e4d5c8  13 07 f7 ff  addi     a4, a4, -1
04e4d5cc  93 07 80 3e  addi     a5, zero, 0x3e8
04e4d5d0  33 f6 e8 00  and      a2, a7, a4
04e4d5d4  b3 76 e5 00  and      a3, a0, a4
04e4d5d8  33 f7 e5 00  and      a4, a1, a4
04e4d5dc  3b 86 c7 02  mulw     a2, a5, a2
04e4d5e0  9b d8 08 01  srliw    a7, a7, 0x10
04e4d5e4  1b 55 05 01  srliw    a0, a0, 0x10
04e4d5e8  9b d5 05 01  srliw    a1, a1, 0x10
04e4d5ec  23 82 14 33  sb       a7, 0x324(s1)
04e4d5f0  23 8a a4 32  sb       a0, 0x334(s1)
04e4d5f4  23 82 b4 34  sb       a1, 0x344(s1)
04e4d5f8  bb 86 d7 02  mulw     a3, a5, a3
04e4d5fc  1b 56 56 00  srliw    a2, a2, 5
04e4d600  23 a8 c4 32  sw       a2, 0x330(s1)
04e4d604  bb 87 e7 02  mulw     a5, a5, a4
04e4d608  1b d7 56 00  srliw    a4, a3, 5
04e4d60c  23 a0 e4 34  sw       a4, 0x340(s1)
04e4d610  9b d7 57 00  srliw    a5, a5, 5
04e4d614  23 a8 f4 34  sw       a5, 0x350(s1)
04e4d618  93 07 a0 05  addi     a5, zero, 0x5a
04e4d61c  63 fa 57 23  bgeu     a5, s5, 0x4e4d850
04e4d620  03 27 44 ee  lw       a4, -0x11c(s0)
04e4d624  93 07 00 00  mv       a5, zero
04e4d628  23 a6 e4 3a  sw       a4, 0x3ac(s1)
04e4d62c  03 27 84 ee  lw       a4, -0x118(s0)
04e4d630  23 a8 e4 3a  sw       a4, 0x3b0(s1)
04e4d634  6f f0 1f a5  j        0x4e4d084
04e4d638  13 86 0a 00  mv       a2, s5
04e4d63c  93 05 84 e7  addi     a1, s0, -0x188
04e4d640  13 85 04 00  mv       a0, s1
04e4d644  97 f0 ff ff  auipc    ra, 0xfffff
04e4d648  e7 80 80 14  jalr     ra, ra, 0x148    # 0x4e4c78c
04e4d64c  83 27 c4 e8  lw       a5, -0x174(s0)
04e4d650  03 27 84 e7  lw       a4, -0x188(s0)
04e4d654  23 84 f4 38  sb       a5, 0x388(s1)
04e4d658  13 77 07 08  andi     a4, a4, 0x80
04e4d65c  9b d7 87 00  srliw    a5, a5, 8
04e4d660  63 00 07 20  beqz     a4, 0x4e4d860
04e4d664  13 07 10 00  addi     a4, zero, 1
04e4d668  23 85 e4 38  sb       a4, 0x38a(s1)
04e4d66c  23 96 f4 38  sh       a5, 0x38c(s1)
04e4d670  93 07 b0 ff  addi     a5, zero, -5
04e4d674  23 88 f4 32  sb       a5, 0x330(s1)
04e4d678  93 07 70 00  addi     a5, zero, 7
04e4d67c  6f f0 9f a0  j        0x4e4d084
04e4d680  03 57 c4 e8  lhu      a4, -0x174(s0)
04e4d684  93 07 90 00  addi     a5, zero, 9
04e4d688  23 90 e4 32  sh       a4, 0x320(s1)
04e4d68c  6f f0 9f 9f  j        0x4e4d084
04e4d690  83 27 c4 e8  lw       a5, -0x174(s0)
04e4d694  37 07 01 00  lui      a4, 0x10
04e4d698  33 f7 e7 00  and      a4, a5, a4
04e4d69c  b3 36 e0 00  snez     a3, a4
04e4d6a0  23 80 f4 32  sb       a5, 0x320(s1)
04e4d6a4  23 81 d4 32  sb       a3, 0x322(s1)
04e4d6a8  63 0a 07 00  beqz     a4, 0x4e4d6bc
04e4d6ac  1b d7 87 00  srliw    a4, a5, 8
04e4d6b0  a3 80 e4 32  sb       a4, 0x321(s1)
04e4d6b4  03 27 04 e9  lw       a4, -0x170(s0)
04e4d6b8  23 92 e4 32  sh       a4, 0x324(s1)
04e4d6bc  37 07 02 00  lui      a4, 0x20
04e4d6c0  33 f7 e7 00  and      a4, a5, a4
04e4d6c4  b3 36 e0 00  snez     a3, a4
04e4d6c8  23 83 d4 32  sb       a3, 0x326(s1)
04e4d6cc  63 0a 07 16  beqz     a4, 0x4e4d840
04e4d6d0  9b d7 87 01  srliw    a5, a5, 0x18
04e4d6d4  a3 83 f4 32  sb       a5, 0x327(s1)
04e4d6d8  93 07 40 00  addi     a5, zero, 4
04e4d6dc  6f f0 9f 9a  j        0x4e4d084
04e4d6e0  83 46 84 e7  lbu      a3, -0x188(s0)
04e4d6e4  93 8d 04 00  mv       s11, s1
04e4d6e8  b7 94 a4 05  lui      s1, 0x5a49
04e4d6ec  93 84 04 6c  addi     s1, s1, 0x6c0
04e4d6f0  13 87 04 10  addi     a4, s1, 0x100
04e4d6f4  93 05 04 f7  addi     a1, s0, -0x90
04e4d6f8  13 05 30 00  addi     a0, zero, 3
04e4d6fc  23 38 64 f7  sd       s6, -0x90(s0)
04e4d700  23 3c d4 f6  sd       a3, -0x88(s0)
04e4d704  23 30 e4 f8  sd       a4, -0x80(s0)
04e4d708  97 90 90 00  auipc    ra, 0x909
04e4d70c  e7 80 40 9a  jalr     ra, ra, -0x65c    # 0x57560ac
04e4d710  93 05 04 f7  addi     a1, s0, -0x90
04e4d714  13 05 10 00  addi     a0, zero, 1
04e4d718  93 84 84 11  addi     s1, s1, 0x118
04e4d71c  6f f0 5f a2  j        0x4e4d140
04e4d720  23 82 f4 24  sb       a5, 0x244(s1)
04e4d724  e3 9e 07 9a  bnez     a5, 0x4e4d0e0
04e4d728  93 8d 04 00  mv       s11, s1
04e4d72c  b7 94 a4 05  lui      s1, 0x5a49
04e4d730  93 84 04 6c  addi     s1, s1, 0x6c0
04e4d734  13 87 04 13  addi     a4, s1, 0x130
04e4d738  93 05 04 f7  addi     a1, s0, -0x90
04e4d73c  13 05 20 00  addi     a0, zero, 2
04e4d740  23 38 04 f6  sd       zero, -0x90(s0)
04e4d744  23 3c e4 f6  sd       a4, -0x88(s0)
04e4d748  97 90 90 00  auipc    ra, 0x909
04e4d74c  e7 80 40 96  jalr     ra, ra, -0x69c    # 0x57560ac
04e4d750  93 05 04 f7  addi     a1, s0, -0x90
04e4d754  13 05 10 00  addi     a0, zero, 1
04e4d758  93 84 84 14  addi     s1, s1, 0x148
04e4d75c  6f f0 5f 9e  j        0x4e4d140
04e4d760  23 a0 e4 04  sw       a4, 0x40(s1)
04e4d764  6f f0 5f 96  j        0x4e4d0c8
04e4d768  23 82 f4 24  sb       a5, 0x244(s1)
04e4d76c  6f f0 5f 97  j        0x4e4d0e0
04e4d770  13 09 10 05  addi     s2, zero, 0x51
04e4d774  6f f0 9f 9e  j        0x4e4d15c
04e4d778  a3 82 04 24  sb       zero, 0x245(s1)
04e4d77c  6f f0 cf e4  j        0x4e4cdc8
04e4d780  b7 94 a4 05  lui      s1, 0x5a49
04e4d784  93 84 04 6c  addi     s1, s1, 0x6c0
04e4d788  93 16 09 02  slli     a3, s2, 0x20
04e4d78c  13 87 04 f5  addi     a4, s1, -0xb0
04e4d790  93 d6 06 02  srli     a3, a3, 0x20
04e4d794  93 05 04 f7  addi     a1, s0, -0x90
04e4d798  13 05 20 00  addi     a0, zero, 2
04e4d79c  23 38 d4 f6  sd       a3, -0x90(s0)
04e4d7a0  23 3c e4 f6  sd       a4, -0x88(s0)
04e4d7a4  97 90 90 00  auipc    ra, 0x909
04e4d7a8  e7 80 80 90  jalr     ra, ra, -0x6f8    # 0x57560ac
04e4d7ac  93 05 04 f7  addi     a1, s0, -0x90
04e4d7b0  13 05 10 00  addi     a0, zero, 1
04e4d7b4  93 84 84 f6  addi     s1, s1, -0x98
04e4d7b8  23 38 94 f6  sd       s1, -0x90(s0)
04e4d7bc  97 90 90 00  auipc    ra, 0x909
04e4d7c0  e7 80 00 8f  jalr     ra, ra, -0x710    # 0x57560ac
04e4d7c4  97 70 7f 00  auipc    ra, 0x7f7
04e4d7c8  e7 80 40 3e  jalr     ra, ra, 0x3e4    # 0x5644ba8
04e4d7cc  73 00 10 00  ebreak   
04e4d7d0  6f f0 df 98  j        0x4e4d15c
04e4d7d4  83 25 c4 f5  lw       a1, -0xa4(s0)
04e4d7d8  13 85 0c 00  mv       a0, s9
04e4d7dc  97 e0 62 00  auipc    ra, 0x62e
04e4d7e0  e7 80 80 57  jalr     ra, ra, 0x578    # 0x547bd54
04e4d7e4  6f f0 cf ca  j        0x4e4cc90
04e4d7e8  b7 94 a4 05  lui      s1, 0x5a49
04e4d7ec  93 84 04 6c  addi     s1, s1, 0x6c0
04e4d7f0  13 17 07 02  slli     a4, a4, 0x20
04e4d7f4  93 86 04 f8  addi     a3, s1, -0x80
04e4d7f8  13 57 07 02  srli     a4, a4, 0x20
04e4d7fc  93 05 04 f7  addi     a1, s0, -0x90
04e4d800  13 05 20 00  addi     a0, zero, 2
04e4d804  23 38 e4 f6  sd       a4, -0x90(s0)
04e4d808  23 3c d4 f6  sd       a3, -0x88(s0)
04e4d80c  97 90 90 00  auipc    ra, 0x909
04e4d810  e7 80 00 8a  jalr     ra, ra, -0x760    # 0x57560ac
04e4d814  93 05 04 f7  addi     a1, s0, -0x90
04e4d818  13 05 10 00  addi     a0, zero, 1
04e4d81c  93 84 84 f9  addi     s1, s1, -0x68
04e4d820  6f f0 1f 92  j        0x4e4d140
04e4d824  37 67 0a 04  lui      a4, 0x40a6
04e4d828  13 07 07 71  addi     a4, a4, 0x710
04e4d82c  6f f0 4f 9b  j        0x4e4c9e0
04e4d830  37 6f 0a 04  lui      t5, 0x40a6
04e4d834  13 0f 8f 79  addi     t5, t5, 0x798
04e4d838  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4d83c  6f f0 0f b7  j        0x4e4cbac
04e4d840  93 07 f0 ff  addi     a5, zero, -1
04e4d844  a3 83 f4 32  sb       a5, 0x327(s1)
04e4d848  93 07 40 00  addi     a5, zero, 4
04e4d84c  6f f0 9f 83  j        0x4e4d084
04e4d850  93 07 00 00  mv       a5, zero
04e4d854  6f f0 1f 83  j        0x4e4d084
04e4d858  23 8a e4 38  sb       a4, 0x394(s1)
04e4d85c  6f f0 df c8  j        0x4e4d4e8
04e4d860  23 85 04 38  sb       zero, 0x38a(s1)
04e4d864  23 96 f4 38  sh       a5, 0x38c(s1)
04e4d868  6f f0 9f e0  j        0x4e4d670
04e4d86c  23 a4 04 32  sw       zero, 0x328(s1)
04e4d870  93 07 a0 00  addi     a5, zero, 0xa
04e4d874  6f f0 1f 81  j        0x4e4d084
04e4d878  1b d7 b7 00  srliw    a4, a5, 0xb
04e4d87c  13 77 f7 0f  andi     a4, a4, 0xff
04e4d880  23 9c e4 32  sh       a4, 0x338(s1)
04e4d884  6f f0 5f 9a  j        0x4e4d228
04e4d888  03 27 44 e9  lw       a4, -0x16c(s0)
04e4d88c  9b d6 16 00  srliw    a3, a3, 1
04e4d890  23 98 d4 34  sh       a3, 0x350(s1)
04e4d894  23 99 e4 34  sh       a4, 0x352(s1)
04e4d898  6f f0 4f fa  j        0x4e4d03c
04e4d89c  37 67 0a 04  lui      a4, 0x40a6
04e4d8a0  13 07 07 72  addi     a4, a4, 0x720
04e4d8a4  6f f0 cf 93  j        0x4e4c9e0
04e4d8a8  37 6f 0a 04  lui      t5, 0x40a6
04e4d8ac  13 0f 0f 7b  addi     t5, t5, 0x7b0
04e4d8b0  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4d8b4  6f f0 8f af  j        0x4e4cbac
04e4d8b8  03 45 c4 eb  lbu      a0, -0x144(s0)
04e4d8bc  93 85 d4 34  addi     a1, s1, 0x34d
04e4d8c0  13 75 35 00  andi     a0, a0, 3
04e4d8c4  97 f0 ff ff  auipc    ra, 0xfffff
04e4d8c8  e7 80 80 f5  jalr     ra, ra, -0xa8    # 0x4e4c81c
04e4d8cc  1b 05 05 00  sext.w   a0, a0
04e4d8d0  e3 04 05 ac  beqz     a0, 0x4e4d398
04e4d8d4  83 26 c4 eb  lw       a3, -0x144(s0)
04e4d8d8  93 8d 04 00  mv       s11, s1
04e4d8dc  b7 94 a4 05  lui      s1, 0x5a49
04e4d8e0  93 84 04 6c  addi     s1, s1, 0x6c0
04e4d8e4  13 86 84 08  addi     a2, s1, 0x88
04e4d8e8  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4d8ec  93 f6 36 00  andi     a3, a3, 3
04e4d8f0  93 05 04 f7  addi     a1, s0, -0x90
04e4d8f4  13 05 20 00  addi     a0, zero, 2
04e4d8f8  23 38 d4 f6  sd       a3, -0x90(s0)
04e4d8fc  23 3c c4 f6  sd       a2, -0x88(s0)
04e4d900  97 80 90 00  auipc    ra, 0x908
04e4d904  e7 80 c0 7a  jalr     ra, ra, 0x7ac    # 0x57560ac
04e4d908  93 05 04 f7  addi     a1, s0, -0x90
04e4d90c  13 05 10 00  addi     a0, zero, 1
04e4d910  93 84 04 0a  addi     s1, s1, 0xa0
04e4d914  23 38 94 f6  sd       s1, -0x90(s0)
04e4d918  97 80 90 00  auipc    ra, 0x908
04e4d91c  e7 80 40 79  jalr     ra, ra, 0x794    # 0x57560ac
04e4d920  97 70 7f 00  auipc    ra, 0x7f7
04e4d924  e7 80 80 28  jalr     ra, ra, 0x288    # 0x5644ba8
04e4d928  73 00 10 00  ebreak   
04e4d92c  03 37 84 e3  ld       a4, -0x1c8(s0)
04e4d930  13 09 07 00  mv       s2, a4
04e4d934  6f f0 9f 82  j        0x4e4d15c
04e4d938  93 8d 04 00  mv       s11, s1
04e4d93c  b7 94 a4 05  lui      s1, 0x5a49
04e4d940  93 84 04 6c  addi     s1, s1, 0x6c0
04e4d944  13 16 05 02  slli     a2, a0, 0x20
04e4d948  93 86 04 1c  addi     a3, s1, 0x1c0
04e4d94c  93 05 04 f7  addi     a1, s0, -0x90
04e4d950  13 56 06 02  srli     a2, a2, 0x20
04e4d954  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4d958  13 05 30 00  addi     a0, zero, 3
04e4d95c  23 38 64 f7  sd       s6, -0x90(s0)
04e4d960  23 3c c4 f6  sd       a2, -0x88(s0)
04e4d964  23 30 d4 f8  sd       a3, -0x80(s0)
04e4d968  97 80 90 00  auipc    ra, 0x908
04e4d96c  e7 80 40 74  jalr     ra, ra, 0x744    # 0x57560ac
04e4d970  93 05 04 f7  addi     a1, s0, -0x90
04e4d974  13 05 10 00  addi     a0, zero, 1
04e4d978  93 84 84 1d  addi     s1, s1, 0x1d8
04e4d97c  6f f0 9f f9  j        0x4e4d914
04e4d980  1b 0a 1a 00  addiw    s4, s4, 1
04e4d984  13 7b fa 0f  andi     s6, s4, 0xff
04e4d988  bb 8a 9a 01  addw     s5, s5, s9
04e4d98c  63 6a 3b d5  bltu     s6, s3, 0x4e4cee0
04e4d990  83 37 04 dd  ld       a5, -0x230(s0)
04e4d994  03 39 84 df  ld       s2, -0x208(s0)
04e4d998  93 fa f7 0f  andi     s5, a5, 0xff
04e4d99c  63 80 0a fc  beqz     s5, 0x4e4d15c
04e4d9a0  83 37 84 dd  ld       a5, -0x228(s0)
04e4d9a4  93 06 c0 00  addi     a3, zero, 0xc
04e4d9a8  13 f7 f7 0f  andi     a4, a5, 0xff
04e4d9ac  63 fa e6 6c  bgeu     a3, a4, 0x4e4e080
04e4d9b0  83 37 04 df  ld       a5, -0x210(s0)
04e4d9b4  13 87 0d 5c  addi     a4, s11, 0x5c0
04e4d9b8  23 3c e4 e2  sd       a4, -0x1c8(s0)
04e4d9bc  93 f9 f7 0f  andi     s3, a5, 0xff
04e4d9c0  83 37 04 e1  ld       a5, -0x1f0(s0)
04e4d9c4  13 87 04 48  addi     a4, s1, 0x480
04e4d9c8  23 38 e4 e2  sd       a4, -0x1d0(s0)
04e4d9cc  bb 89 f9 02  mulw     s3, s3, a5
04e4d9d0  03 27 04 e0  lw       a4, -0x200(s0)
04e4d9d4  83 37 84 dd  ld       a5, -0x228(s0)
04e4d9d8  23 34 24 e3  sd       s2, -0x1d8(s0)
04e4d9dc  13 0b 00 00  mv       s6, zero
04e4d9e0  13 fa f7 0f  andi     s4, a5, 0xff
04e4d9e4  93 07 00 00  mv       a5, zero
04e4d9e8  37 7c 0a 04  lui      s8, 0x40a7
04e4d9ec  93 0c 10 00  addi     s9, zero, 1
04e4d9f0  13 89 07 00  mv       s2, a5
04e4d9f4  bb 89 e9 00  addw     s3, s3, a4
04e4d9f8  03 27 84 e0  lw       a4, -0x1f8(s0)
04e4d9fc  bb 89 e9 00  addw     s3, s3, a4
04e4da00  6f 00 80 06  j        0x4e4da68
04e4da04  23 8c 9d 61  sb       s9, 0x618(s11)
04e4da08  a3 8c ed 60  sb       a4, 0x619(s11)
04e4da0c  83 27 84 e6  lw       a5, -0x198(s0)
04e4da10  83 35 04 e2  ld       a1, -0x1e0(s0)
04e4da14  03 36 84 e3  ld       a2, -0x1c8(s0)
04e4da18  23 8d fd 60  sb       a5, 0x61a(s11)
04e4da1c  83 27 c4 e6  lw       a5, -0x194(s0)
04e4da20  23 80 0d 5c  sb       zero, 0x5c0(s11)
04e4da24  13 85 0b 00  mv       a0, s7
04e4da28  23 9e fd 60  sh       a5, 0x61c(s11)
04e4da2c  97 c0 65 00  auipc    ra, 0x65c
04e4da30  e7 80 00 d3  jalr     ra, ra, -0x2d0    # 0x54a975c
04e4da34  93 05 05 00  mv       a1, a0
04e4da38  63 0c 05 6e  beqz     a0, 0x4e4e130
04e4da3c  83 b7 04 4b  ld       a5, 0x4b0(s1)
04e4da40  03 35 04 e3  ld       a0, -0x1d0(s0)
04e4da44  13 16 0b 03  slli     a2, s6, 0x30
04e4da48  13 56 06 03  srli     a2, a2, 0x30
04e4da4c  e7 80 07 00  jalr     a5
04e4da50  1b 05 05 00  sext.w   a0, a0
04e4da54  63 1c 05 68  bnez     a0, 0x4e4e0ec
04e4da58  1b 0b 1b 00  addiw    s6, s6, 1
04e4da5c  13 79 fb 0f  andi     s2, s6, 0xff
04e4da60  bb 89 49 01  addw     s3, s3, s4
04e4da64  63 7e 59 5f  bgeu     s2, s5, 0x4e4e060
04e4da68  13 07 8c 82  addi     a4, s8, -0x7d8
04e4da6c  93 06 00 00  mv       a3, zero
04e4da70  13 86 09 00  mv       a2, s3
04e4da74  93 05 04 e6  addi     a1, s0, -0x1a0
04e4da78  13 05 0d 00  mv       a0, s10
04e4da7c  97 b0 fb ff  auipc    ra, 0xfffbb
04e4da80  e7 80 80 5e  jalr     ra, ra, 0x5e8    # 0x4e09064
04e4da84  1b 05 05 00  sext.w   a0, a0
04e4da88  63 18 05 52  bnez     a0, 0x4e4dfb8
04e4da8c  83 27 04 e6  lw       a5, -0x1a0(s0)
04e4da90  93 f6 77 00  andi     a3, a5, 7
04e4da94  e3 82 06 fc  beqz     a3, 0x4e4da58
04e4da98  63 9e 96 61  bne      a3, s9, 0x4e4e0b4
04e4da9c  03 27 04 e7  lw       a4, -0x190(s0)
04e4daa0  93 f7 87 00  andi     a5, a5, 8
04e4daa4  23 a4 ed 62  sw       a4, 0x628(s11)
04e4daa8  03 57 44 e7  lhu      a4, -0x18c(s0)
04e4daac  23 96 ed 62  sh       a4, 0x62c(s11)
04e4dab0  03 47 44 e6  lbu      a4, -0x19c(s0)
04e4dab4  e3 98 07 f4  bnez     a5, 0x4e4da04
04e4dab8  23 8c 0d 60  sb       zero, 0x618(s11)
04e4dabc  a3 8c ed 60  sb       a4, 0x619(s11)
04e4dac0  6f f0 df f4  j        0x4e4da0c
04e4dac4  13 17 09 02  slli     a4, s2, 0x20
04e4dac8  13 57 07 02  srli     a4, a4, 0x20
04e4dacc  23 38 e4 f6  sd       a4, -0x90(s0)
04e4dad0  37 97 a4 05  lui      a4, 0x5a49
04e4dad4  13 07 07 6d  addi     a4, a4, 0x6d0
04e4dad8  93 05 04 f7  addi     a1, s0, -0x90
04e4dadc  13 05 20 00  addi     a0, zero, 2
04e4dae0  23 3c e4 f6  sd       a4, -0x88(s0)
04e4dae4  97 80 90 00  auipc    ra, 0x908
04e4dae8  e7 80 80 5c  jalr     ra, ra, 0x5c8    # 0x57560ac
04e4daec  13 05 09 00  mv       a0, s2
04e4daf0  97 70 7f 00  auipc    ra, 0x7f7
04e4daf4  e7 80 40 0e  jalr     ra, ra, 0xe4    # 0x5644bd4
04e4daf8  73 00 10 00  ebreak   
04e4dafc  6f f0 0f e6  j        0x4e4d15c
04e4db00  93 8d 04 00  mv       s11, s1
04e4db04  b7 94 a4 05  lui      s1, 0x5a49
04e4db08  93 84 04 6c  addi     s1, s1, 0x6c0
04e4db0c  13 16 05 02  slli     a2, a0, 0x20
04e4db10  93 86 84 02  addi     a3, s1, 0x28
04e4db14  93 05 04 f7  addi     a1, s0, -0x90
04e4db18  13 56 06 02  srli     a2, a2, 0x20
04e4db1c  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4db20  13 05 30 00  addi     a0, zero, 3
04e4db24  23 38 64 f7  sd       s6, -0x90(s0)
04e4db28  23 3c c4 f6  sd       a2, -0x88(s0)
04e4db2c  23 30 d4 f8  sd       a3, -0x80(s0)
04e4db30  97 80 90 00  auipc    ra, 0x908
04e4db34  e7 80 c0 57  jalr     ra, ra, 0x57c    # 0x57560ac
04e4db38  93 05 04 f7  addi     a1, s0, -0x90
04e4db3c  13 05 10 00  addi     a0, zero, 1
04e4db40  93 84 04 04  addi     s1, s1, 0x40
04e4db44  6f f0 1f dd  j        0x4e4d914
04e4db48  93 07 f0 ff  addi     a5, zero, -1
04e4db4c  23 91 f4 3c  sh       a5, 0x3c2(s1)
04e4db50  23 92 f4 3c  sh       a5, 0x3c4(s1)
04e4db54  6f f0 1f 9e  j        0x4e4d534
04e4db58  b7 17 00 10  lui      a5, 0x10001
04e4db5c  23 a4 f4 3c  sw       a5, 0x3c8(s1)
04e4db60  6f f0 1f 9b  j        0x4e4d510
04e4db64  93 07 f0 ff  addi     a5, zero, -1
04e4db68  23 95 f4 34  sh       a5, 0x34a(s1)
04e4db6c  23 96 f4 34  sh       a5, 0x34c(s1)
04e4db70  93 07 c0 01  addi     a5, zero, 0x1c
04e4db74  6f f0 0f d1  j        0x4e4d084
04e4db78  b7 07 ff 00  lui      a5, 0xff0
04e4db7c  9b 87 f7 0f  addiw    a5, a5, 0xff
04e4db80  23 ae f4 32  sw       a5, 0x33c(s1)
04e4db84  93 07 f0 ff  addi     a5, zero, -1
04e4db88  23 90 f4 34  sh       a5, 0x340(s1)
04e4db8c  6f f0 4f ed  j        0x4e4d260
04e4db90  03 27 04 e5  lw       a4, -0x1b0(s0)
04e4db94  93 07 00 00  mv       a5, zero
04e4db98  23 90 ed 52  sh       a4, 0x520(s11)
04e4db9c  23 88 fd 48  sb       a5, 0x490(s11)
04e4dba0  83 27 c4 e4  lw       a5, -0x1b4(s0)
04e4dba4  03 36 84 e3  ld       a2, -0x1c8(s0)
04e4dba8  93 05 09 00  mv       a1, s2
04e4dbac  23 88 fd 4a  sb       a5, 0x4b0(s11)
04e4dbb0  13 85 0b 00  mv       a0, s7
04e4dbb4  97 a0 65 00  auipc    ra, 0x65a
04e4dbb8  e7 80 40 ca  jalr     ra, ra, -0x35c    # 0x54a7858
04e4dbbc  93 05 05 00  mv       a1, a0
04e4dbc0  63 04 05 36  beqz     a0, 0x4e4df28
04e4dbc4  83 b7 84 25  ld       a5, 0x258(s1)
04e4dbc8  03 35 04 e3  ld       a0, -0x1d0(s0)
04e4dbcc  13 16 0a 03  slli     a2, s4, 0x30
04e4dbd0  13 56 06 03  srli     a2, a2, 0x30
04e4dbd4  e7 80 07 00  jalr     a5
04e4dbd8  1b 05 05 00  sext.w   a0, a0
04e4dbdc  e3 02 05 da  beqz     a0, 0x4e4d980
04e4dbe0  b7 94 a4 05  lui      s1, 0x5a49
04e4dbe4  93 84 04 6c  addi     s1, s1, 0x6c0
04e4dbe8  13 16 05 02  slli     a2, a0, 0x20
04e4dbec  93 86 04 31  addi     a3, s1, 0x310
04e4dbf0  93 05 04 f7  addi     a1, s0, -0x90
04e4dbf4  13 56 06 02  srli     a2, a2, 0x20
04e4dbf8  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4dbfc  13 05 30 00  addi     a0, zero, 3
04e4dc00  23 38 64 f7  sd       s6, -0x90(s0)
04e4dc04  23 3c c4 f6  sd       a2, -0x88(s0)
04e4dc08  23 30 d4 f8  sd       a3, -0x80(s0)
04e4dc0c  97 80 90 00  auipc    ra, 0x908
04e4dc10  e7 80 00 4a  jalr     ra, ra, 0x4a0    # 0x57560ac
04e4dc14  93 05 04 f7  addi     a1, s0, -0x90
04e4dc18  13 05 10 00  addi     a0, zero, 1
04e4dc1c  93 84 84 32  addi     s1, s1, 0x328
04e4dc20  6f f0 5f cf  j        0x4e4d914
04e4dc24  03 27 84 e5  lw       a4, -0x1a8(s0)
04e4dc28  83 27 c4 e5  lw       a5, -0x1a4(s0)
04e4dc2c  9b 56 07 01  srliw    a3, a4, 0x10
04e4dc30  93 f7 17 00  andi     a5, a5, 1
04e4dc34  23 95 ed 52  sh       a4, 0x52a(s11)
04e4dc38  23 96 dd 52  sh       a3, 0x52c(s11)
04e4dc3c  23 80 fd 52  sb       a5, 0x520(s11)
04e4dc40  63 8c 07 14  beqz     a5, 0x4e4dd98
04e4dc44  03 27 44 e5  lw       a4, -0x1ac(s0)
04e4dc48  03 26 04 e5  lw       a2, -0x1b0(s0)
04e4dc4c  93 07 20 00  addi     a5, zero, 2
04e4dc50  9b 56 07 01  srliw    a3, a4, 0x10
04e4dc54  23 a2 cd 52  sw       a2, 0x524(s11)
04e4dc58  23 91 ed 52  sh       a4, 0x522(s11)
04e4dc5c  23 94 dd 52  sh       a3, 0x528(s11)
04e4dc60  6f f0 df f3  j        0x4e4db9c
04e4dc64  03 25 04 e5  lw       a0, -0x1b0(s0)
04e4dc68  03 27 44 e5  lw       a4, -0x1ac(s0)
04e4dc6c  03 33 84 e2  ld       t1, -0x1d8(s0)
04e4dc70  9b 57 85 01  srliw    a5, a0, 0x18
04e4dc74  b7 06 ff 00  lui      a3, 0xff0
04e4dc78  13 0e 40 06  addi     t3, zero, 0x64
04e4dc7c  b3 75 d5 00  and      a1, a0, a3
04e4dc80  9b 97 07 01  slliw    a5, a5, 0x10
04e4dc84  33 73 67 00  and      t1, a4, t1
04e4dc88  1b 57 87 01  srliw    a4, a4, 0x18
04e4dc8c  bb f6 c5 03  remuw    a3, a1, t3
04e4dc90  23 81 ed 52  sb       a4, 0x522(s11)
04e4dc94  13 08 20 03  addi     a6, zero, 0x32
04e4dc98  83 28 84 e5  lw       a7, -0x1a8(s0)
04e4dc9c  1b 56 85 00  srliw    a2, a0, 8
04e4dca0  13 76 f6 0f  andi     a2, a2, 0xff
04e4dca4  23 80 ad 52  sb       a0, 0x520(s11)
04e4dca8  23 a2 cd 52  sw       a2, 0x524(s11)
04e4dcac  23 a4 6d 52  sw       t1, 0x528(s11)
04e4dcb0  13 f5 f8 0f  andi     a0, a7, 0xff
04e4dcb4  3b f7 c7 03  remuw    a4, a5, t3
04e4dcb8  b3 36 d8 00  sltu     a3, a6, a3
04e4dcbc  bb d5 c5 03  divuw    a1, a1, t3
04e4dcc0  33 37 e8 00  sltu     a4, a6, a4
04e4dcc4  bb d7 c7 03  divuw    a5, a5, t3
04e4dcc8  bb 86 b6 00  addw     a3, a3, a1
04e4dccc  23 a8 dd 52  sw       a3, 0x530(s11)
04e4dcd0  bb 07 f7 00  addw     a5, a4, a5
04e4dcd4  23 aa fd 52  sw       a5, 0x534(s11)
04e4dcd8  63 1e 05 0c  bnez     a0, 0x4e4ddb4
04e4dcdc  93 07 10 00  addi     a5, zero, 1
04e4dce0  23 8e fd 52  sb       a5, 0x53c(s11)
04e4dce4  93 05 09 00  mv       a1, s2
04e4dce8  13 85 0b 00  mv       a0, s7
04e4dcec  97 c0 63 00  auipc    ra, 0x63c
04e4dcf0  e7 80 40 96  jalr     ra, ra, -0x69c    # 0x5489650
04e4dcf4  1b 06 05 00  sext.w   a2, a0
04e4dcf8  93 77 f6 0f  andi     a5, a2, 0xff
04e4dcfc  a3 80 fd 52  sb       a5, 0x521(s11)
04e4dd00  63 88 07 32  beqz     a5, 0x4e4e030
04e4dd04  83 a6 8d 52  lw       a3, 0x528(s11)
04e4dd08  03 37 84 e1  ld       a4, -0x1e8(s0)
04e4dd0c  13 76 f6 0f  andi     a2, a2, 0xff
04e4dd10  93 05 09 00  mv       a1, s2
04e4dd14  13 85 0b 00  mv       a0, s7
04e4dd18  97 c0 63 00  auipc    ra, 0x63c
04e4dd1c  e7 80 c0 b8  jalr     ra, ra, -0x474    # 0x54898a4
04e4dd20  1b 05 05 00  sext.w   a0, a0
04e4dd24  63 12 05 24  bnez     a0, 0x4e4df68
04e4dd28  83 a7 cd 52  lw       a5, 0x52c(s11)
04e4dd2c  63 8e 07 22  beqz     a5, 0x4e4df68
04e4dd30  93 07 10 00  addi     a5, zero, 1
04e4dd34  6f f0 9f e6  j        0x4e4db9c
04e4dd38  37 67 0a 04  lui      a4, 0x40a6
04e4dd3c  13 07 07 73  addi     a4, a4, 0x730
04e4dd40  6f e0 1f ca  j        0x4e4c9e0
04e4dd44  93 8d 04 00  mv       s11, s1
04e4dd48  b7 94 a4 05  lui      s1, 0x5a49
04e4dd4c  93 84 04 6c  addi     s1, s1, 0x6c0
04e4dd50  13 87 04 19  addi     a4, s1, 0x190
04e4dd54  93 05 04 f7  addi     a1, s0, -0x90
04e4dd58  13 05 20 00  addi     a0, zero, 2
04e4dd5c  23 38 64 f7  sd       s6, -0x90(s0)
04e4dd60  23 3c e4 f6  sd       a4, -0x88(s0)
04e4dd64  97 80 90 00  auipc    ra, 0x908
04e4dd68  e7 80 80 34  jalr     ra, ra, 0x348    # 0x57560ac
04e4dd6c  93 05 04 f7  addi     a1, s0, -0x90
04e4dd70  13 05 10 00  addi     a0, zero, 1
04e4dd74  93 84 84 1a  addi     s1, s1, 0x1a8
04e4dd78  6f f0 8f bc  j        0x4e4d140
04e4dd7c  37 6f 0a 04  lui      t5, 0x40a6
04e4dd80  13 0f 8f 7c  addi     t5, t5, 0x7c8
04e4dd84  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4dd88  6f e0 5f e2  j        0x4e4cbac
04e4dd8c  37 7c 0a 04  lui      s8, 0x40a7
04e4dd90  13 0c 0c 8f  addi     s8, s8, -0x710
04e4dd94  6f f0 8f 8d  j        0x4e4ce6c
04e4dd98  b7 17 00 00  lui      a5, 1
04e4dd9c  37 07 00 10  lui      a4, 0x10000
04e4dda0  23 91 fd 52  sh       a5, 0x522(s11)
04e4dda4  23 94 fd 52  sh       a5, 0x528(s11)
04e4dda8  23 a2 ed 52  sw       a4, 0x524(s11)
04e4ddac  93 07 20 00  addi     a5, zero, 2
04e4ddb0  6f f0 df de  j        0x4e4db9c
04e4ddb4  23 8e 1d 53  sb       a7, 0x53c(s11)
04e4ddb8  6f f0 df f2  j        0x4e4dce4
04e4ddbc  37 67 0a 04  lui      a4, 0x40a6
04e4ddc0  13 07 07 74  addi     a4, a4, 0x740
04e4ddc4  6f e0 df c1  j        0x4e4c9e0
04e4ddc8  93 16 05 02  slli     a3, a0, 0x20
04e4ddcc  93 d6 06 02  srli     a3, a3, 0x20
04e4ddd0  23 38 d4 f6  sd       a3, -0x90(s0)
04e4ddd4  b7 96 a4 05  lui      a3, 0x5a49
04e4ddd8  93 86 86 7a  addi     a3, a3, 0x7a8
04e4dddc  93 05 04 f7  addi     a1, s0, -0x90
04e4dde0  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4dde4  13 05 20 00  addi     a0, zero, 2
04e4dde8  23 3c d4 f6  sd       a3, -0x88(s0)
04e4ddec  97 80 90 00  auipc    ra, 0x908
04e4ddf0  e7 80 00 2c  jalr     ra, ra, 0x2c0    # 0x57560ac
04e4ddf4  03 37 84 e3  ld       a4, -0x1c8(s0)
04e4ddf8  93 8d 04 00  mv       s11, s1
04e4ddfc  13 05 07 00  mv       a0, a4
04e4de00  97 70 7f 00  auipc    ra, 0x7f7
04e4de04  e7 80 40 dd  jalr     ra, ra, -0x22c    # 0x5644bd4
04e4de08  73 00 10 00  ebreak   
04e4de0c  03 37 84 e3  ld       a4, -0x1c8(s0)
04e4de10  13 09 07 00  mv       s2, a4
04e4de14  6f f0 8f b4  j        0x4e4d15c
04e4de18  37 6f 0a 04  lui      t5, 0x40a6
04e4de1c  13 0f 8f 7d  addi     t5, t5, 0x7d8
04e4de20  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4de24  6f e0 9f d8  j        0x4e4cbac
04e4de28  37 7c 0a 04  lui      s8, 0x40a7
04e4de2c  13 0c 0c 82  addi     s8, s8, -0x7e0
04e4de30  6f f0 cf 83  j        0x4e4ce6c
04e4de34  37 67 0a 04  lui      a4, 0x40a6
04e4de38  13 07 07 75  addi     a4, a4, 0x750
04e4de3c  6f e0 5f ba  j        0x4e4c9e0
04e4de40  37 6f 0a 04  lui      t5, 0x40a6
04e4de44  13 0f 8f 7e  addi     t5, t5, 0x7e8
04e4de48  23 3c e4 e1  sd       t5, -0x1e8(s0)
04e4de4c  6f e0 1f d6  j        0x4e4cbac
04e4de50  37 6c 0a 04  lui      s8, 0x40a6
04e4de54  13 0c 0c 6a  addi     s8, s8, 0x6a0
04e4de58  6f f0 4f 81  j        0x4e4ce6c
04e4de5c  37 67 0a 04  lui      a4, 0x40a6
04e4de60  13 07 07 76  addi     a4, a4, 0x760
04e4de64  6f e0 df b7  j        0x4e4c9e0
04e4de68  b7 94 a4 05  lui      s1, 0x5a49
04e4de6c  93 84 04 6c  addi     s1, s1, 0x6c0
04e4de70  13 16 05 02  slli     a2, a0, 0x20
04e4de74  93 86 04 22  addi     a3, s1, 0x220
04e4de78  93 05 04 f7  addi     a1, s0, -0x90
04e4de7c  13 56 06 02  srli     a2, a2, 0x20
04e4de80  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4de84  13 05 30 00  addi     a0, zero, 3
04e4de88  23 38 64 f7  sd       s6, -0x90(s0)
04e4de8c  23 3c c4 f6  sd       a2, -0x88(s0)
04e4de90  23 30 d4 f8  sd       a3, -0x80(s0)
04e4de94  97 80 90 00  auipc    ra, 0x908
04e4de98  e7 80 80 21  jalr     ra, ra, 0x218    # 0x57560ac
04e4de9c  93 05 04 f7  addi     a1, s0, -0x90
04e4dea0  13 05 10 00  addi     a0, zero, 1
04e4dea4  93 84 84 23  addi     s1, s1, 0x238
04e4dea8  6f f0 df a6  j        0x4e4d914
04e4deac  93 8d 04 00  mv       s11, s1
04e4deb0  b7 94 a4 05  lui      s1, 0x5a49
04e4deb4  93 84 04 6c  addi     s1, s1, 0x6c0
04e4deb8  13 87 84 05  addi     a4, s1, 0x58
04e4debc  93 05 04 f7  addi     a1, s0, -0x90
04e4dec0  13 05 20 00  addi     a0, zero, 2
04e4dec4  23 38 f4 f6  sd       a5, -0x90(s0)
04e4dec8  23 3c e4 f6  sd       a4, -0x88(s0)
04e4decc  97 80 90 00  auipc    ra, 0x908
04e4ded0  e7 80 00 1e  jalr     ra, ra, 0x1e0    # 0x57560ac
04e4ded4  93 05 04 f7  addi     a1, s0, -0x90
04e4ded8  13 05 10 00  addi     a0, zero, 1
04e4dedc  93 84 04 07  addi     s1, s1, 0x70
04e4dee0  6f f0 0f a6  j        0x4e4d140
04e4dee4  83 26 c4 eb  lw       a3, -0x144(s0)
04e4dee8  93 8d 04 00  mv       s11, s1
04e4deec  b7 94 a4 05  lui      s1, 0x5a49
04e4def0  93 84 04 6c  addi     s1, s1, 0x6c0
04e4def4  13 86 84 0b  addi     a2, s1, 0xb8
04e4def8  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4defc  93 f6 36 00  andi     a3, a3, 3
04e4df00  93 05 04 f7  addi     a1, s0, -0x90
04e4df04  13 05 20 00  addi     a0, zero, 2
04e4df08  23 38 d4 f6  sd       a3, -0x90(s0)
04e4df0c  23 3c c4 f6  sd       a2, -0x88(s0)
04e4df10  97 80 90 00  auipc    ra, 0x908
04e4df14  e7 80 c0 19  jalr     ra, ra, 0x19c    # 0x57560ac
04e4df18  93 05 04 f7  addi     a1, s0, -0x90
04e4df1c  13 05 10 00  addi     a0, zero, 1
04e4df20  93 84 04 0d  addi     s1, s1, 0xd0
04e4df24  6f f0 1f 9f  j        0x4e4d914
04e4df28  b7 94 a4 05  lui      s1, 0x5a49
04e4df2c  93 84 04 6c  addi     s1, s1, 0x6c0
04e4df30  13 87 04 2e  addi     a4, s1, 0x2e0
04e4df34  93 05 04 f7  addi     a1, s0, -0x90
04e4df38  13 05 20 00  addi     a0, zero, 2
04e4df3c  23 38 64 f7  sd       s6, -0x90(s0)
04e4df40  23 3c e4 f6  sd       a4, -0x88(s0)
04e4df44  97 80 90 00  auipc    ra, 0x908
04e4df48  e7 80 80 16  jalr     ra, ra, 0x168    # 0x57560ac
04e4df4c  93 05 04 f7  addi     a1, s0, -0x90
04e4df50  13 05 10 00  addi     a0, zero, 1
04e4df54  93 84 84 2f  addi     s1, s1, 0x2f8
04e4df58  6f f0 8f 9e  j        0x4e4d140
04e4df5c  37 67 0a 04  lui      a4, 0x40a6
04e4df60  13 07 07 6b  addi     a4, a4, 0x6b0
04e4df64  6f e0 df a7  j        0x4e4c9e0
04e4df68  03 e6 8d 52  lwu      a2, 0x528(s11)
04e4df6c  b7 94 a4 05  lui      s1, 0x5a49
04e4df70  93 84 04 6c  addi     s1, s1, 0x6c0
04e4df74  93 86 04 28  addi     a3, s1, 0x280
04e4df78  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4df7c  93 05 04 f7  addi     a1, s0, -0x90
04e4df80  13 05 20 00  addi     a0, zero, 2
04e4df84  23 38 c4 f6  sd       a2, -0x90(s0)
04e4df88  23 3c d4 f6  sd       a3, -0x88(s0)
04e4df8c  97 80 90 00  auipc    ra, 0x908
04e4df90  e7 80 00 12  jalr     ra, ra, 0x120    # 0x57560ac
04e4df94  93 05 04 f7  addi     a1, s0, -0x90
04e4df98  13 05 10 00  addi     a0, zero, 1
04e4df9c  93 84 84 29  addi     s1, s1, 0x298
04e4dfa0  6f f0 5f 97  j        0x4e4d914
04e4dfa4  37 67 0a 04  lui      a4, 0x40a6
04e4dfa8  13 07 07 6c  addi     a4, a4, 0x6c0
04e4dfac  6f e0 5f a3  j        0x4e4c9e0
04e4dfb0  97 90 90 00  auipc    ra, 0x909
04e4dfb4  e7 80 40 ff  jalr     ra, ra, -0xc    # 0x5756fa4
04e4dfb8  b7 94 a4 05  lui      s1, 0x5a49
04e4dfbc  93 84 04 6c  addi     s1, s1, 0x6c0
04e4dfc0  13 16 05 02  slli     a2, a0, 0x20
04e4dfc4  93 86 04 37  addi     a3, s1, 0x370
04e4dfc8  93 05 04 f7  addi     a1, s0, -0x90
04e4dfcc  13 56 06 02  srli     a2, a2, 0x20
04e4dfd0  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4dfd4  13 05 30 00  addi     a0, zero, 3
04e4dfd8  23 38 24 f7  sd       s2, -0x90(s0)
04e4dfdc  23 3c c4 f6  sd       a2, -0x88(s0)
04e4dfe0  23 30 d4 f8  sd       a3, -0x80(s0)
04e4dfe4  97 80 90 00  auipc    ra, 0x908
04e4dfe8  e7 80 80 0c  jalr     ra, ra, 0xc8    # 0x57560ac
04e4dfec  93 05 04 f7  addi     a1, s0, -0x90
04e4dff0  13 05 10 00  addi     a0, zero, 1
04e4dff4  93 84 84 38  addi     s1, s1, 0x388
04e4dff8  6f f0 df 91  j        0x4e4d914
04e4dffc  b7 94 a4 05  lui      s1, 0x5a49
04e4e000  93 84 04 6c  addi     s1, s1, 0x6c0
04e4e004  93 86 04 1f  addi     a3, s1, 0x1f0
04e4e008  93 05 04 f7  addi     a1, s0, -0x90
04e4e00c  13 05 20 00  addi     a0, zero, 2
04e4e010  23 38 e4 f6  sd       a4, -0x90(s0)
04e4e014  23 3c d4 f6  sd       a3, -0x88(s0)
04e4e018  97 80 90 00  auipc    ra, 0x908
04e4e01c  e7 80 40 09  jalr     ra, ra, 0x94    # 0x57560ac
04e4e020  93 05 04 f7  addi     a1, s0, -0x90
04e4e024  13 05 10 00  addi     a0, zero, 1
04e4e028  93 84 84 20  addi     s1, s1, 0x208
04e4e02c  6f f0 4f 91  j        0x4e4d140
04e4e030  b7 94 a4 05  lui      s1, 0x5a49
04e4e034  93 84 04 6c  addi     s1, s1, 0x6c0
04e4e038  13 87 04 25  addi     a4, s1, 0x250
04e4e03c  93 05 04 f7  addi     a1, s0, -0x90
04e4e040  13 05 10 00  addi     a0, zero, 1
04e4e044  23 38 e4 f6  sd       a4, -0x90(s0)
04e4e048  97 80 90 00  auipc    ra, 0x908
04e4e04c  e7 80 40 06  jalr     ra, ra, 0x64    # 0x57560ac
04e4e050  93 05 04 f7  addi     a1, s0, -0x90
04e4e054  13 05 10 00  addi     a0, zero, 1
04e4e058  93 84 84 26  addi     s1, s1, 0x268
04e4e05c  6f f0 4f 8e  j        0x4e4d140
04e4e060  03 39 84 e2  ld       s2, -0x1d8(s0)
04e4e064  6f f0 8f 8f  j        0x4e4d15c
04e4e068  37 67 0a 04  lui      a4, 0x40a6
04e4e06c  13 07 07 6e  addi     a4, a4, 0x6e0
04e4e070  6f e0 1f 97  j        0x4e4c9e0
04e4e074  37 67 0a 04  lui      a4, 0x40a6
04e4e078  13 07 07 6d  addi     a4, a4, 0x6d0
04e4e07c  6f e0 5f 96  j        0x4e4c9e0
04e4e080  b7 94 a4 05  lui      s1, 0x5a49
04e4e084  93 84 04 6c  addi     s1, s1, 0x6c0
04e4e088  93 86 04 34  addi     a3, s1, 0x340
04e4e08c  93 05 04 f7  addi     a1, s0, -0x90
04e4e090  13 05 20 00  addi     a0, zero, 2
04e4e094  23 38 e4 f6  sd       a4, -0x90(s0)
04e4e098  23 3c d4 f6  sd       a3, -0x88(s0)
04e4e09c  97 80 90 00  auipc    ra, 0x908
04e4e0a0  e7 80 00 01  jalr     ra, ra, 0x10    # 0x57560ac
04e4e0a4  93 05 04 f7  addi     a1, s0, -0x90
04e4e0a8  13 05 10 00  addi     a0, zero, 1
04e4e0ac  93 84 84 35  addi     s1, s1, 0x358
04e4e0b0  6f f0 0f 89  j        0x4e4d140
04e4e0b4  b7 94 a4 05  lui      s1, 0x5a49
04e4e0b8  93 84 04 6c  addi     s1, s1, 0x6c0
04e4e0bc  13 87 04 3a  addi     a4, s1, 0x3a0
04e4e0c0  93 05 04 f7  addi     a1, s0, -0x90
04e4e0c4  13 05 30 00  addi     a0, zero, 3
04e4e0c8  23 38 24 f7  sd       s2, -0x90(s0)
04e4e0cc  23 3c d4 f6  sd       a3, -0x88(s0)
04e4e0d0  23 30 e4 f8  sd       a4, -0x80(s0)
04e4e0d4  97 80 90 00  auipc    ra, 0x908
04e4e0d8  e7 80 80 fd  jalr     ra, ra, -0x28    # 0x57560ac
04e4e0dc  93 05 04 f7  addi     a1, s0, -0x90
04e4e0e0  13 05 10 00  addi     a0, zero, 1
04e4e0e4  93 84 84 3b  addi     s1, s1, 0x3b8
04e4e0e8  6f f0 8f 85  j        0x4e4d140
04e4e0ec  b7 94 a4 05  lui      s1, 0x5a49
04e4e0f0  93 84 04 6c  addi     s1, s1, 0x6c0
04e4e0f4  13 16 05 02  slli     a2, a0, 0x20
04e4e0f8  93 86 04 40  addi     a3, s1, 0x400
04e4e0fc  93 05 04 f7  addi     a1, s0, -0x90
04e4e100  13 56 06 02  srli     a2, a2, 0x20
04e4e104  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4e108  13 05 30 00  addi     a0, zero, 3
04e4e10c  23 38 24 f7  sd       s2, -0x90(s0)
04e4e110  23 3c c4 f6  sd       a2, -0x88(s0)
04e4e114  23 30 d4 f8  sd       a3, -0x80(s0)
04e4e118  97 80 90 00  auipc    ra, 0x908
04e4e11c  e7 80 40 f9  jalr     ra, ra, -0x6c    # 0x57560ac
04e4e120  93 05 04 f7  addi     a1, s0, -0x90
04e4e124  13 05 10 00  addi     a0, zero, 1
04e4e128  93 84 84 41  addi     s1, s1, 0x418
04e4e12c  6f f0 8f fe  j        0x4e4d914
04e4e130  b7 94 a4 05  lui      s1, 0x5a49
04e4e134  93 84 04 6c  addi     s1, s1, 0x6c0
04e4e138  13 87 04 3d  addi     a4, s1, 0x3d0
04e4e13c  93 05 04 f7  addi     a1, s0, -0x90
04e4e140  13 05 20 00  addi     a0, zero, 2
04e4e144  23 38 24 f7  sd       s2, -0x90(s0)
04e4e148  23 3c e4 f6  sd       a4, -0x88(s0)
04e4e14c  97 80 90 00  auipc    ra, 0x908
04e4e150  e7 80 00 f6  jalr     ra, ra, -0xa0    # 0x57560ac
04e4e154  93 05 04 f7  addi     a1, s0, -0x90
04e4e158  13 05 10 00  addi     a0, zero, 1
04e4e15c  93 84 84 3e  addi     s1, s1, 0x3e8
04e4e160  6f e0 1f fe  j        0x4e4d140
04e4e164  13 01 01 da  addi     sp, sp, -0x260
04e4e168  23 38 81 24  sd       s0, 0x250(sp)
04e4e16c  23 34 91 24  sd       s1, 0x248(sp)
04e4e170  13 04 01 26  addi     s0, sp, 0x260
04e4e174  23 30 21 25  sd       s2, 0x240(sp)
04e4e178  23 3c 31 23  sd       s3, 0x238(sp)
04e4e17c  23 38 41 23  sd       s4, 0x230(sp)
04e4e180  23 34 51 23  sd       s5, 0x228(sp)
04e4e184  23 34 91 21  sd       s9, 0x208(sp)
04e4e188  23 3c b1 1f  sd       s11, 0x1f8(sp)
04e4e18c  23 3c 11 24  sd       ra, 0x258(sp)
04e4e190  23 30 61 23  sd       s6, 0x220(sp)
04e4e194  23 3c 71 21  sd       s7, 0x218(sp)
04e4e198  23 38 81 21  sd       s8, 0x210(sp)
04e4e19c  23 30 a1 21  sd       s10, 0x200(sp)
04e4e1a0  b7 27 00 00  lui      a5, 2
04e4e1a4  b3 07 f5 00  add      a5, a0, a5
04e4e1a8  37 c9 17 04  lui      s2, 0x417c
04e4e1ac  83 38 09 d9  ld       a7, -0x270(s2)
04e4e1b0  83 b7 07 b8  ld       a5, -0x480(a5)
04e4e1b4  13 0a 05 00  mv       s4, a0
04e4e1b8  13 05 00 63  addi     a0, zero, 0x630
04e4e1bc  93 84 05 00  mv       s1, a1
04e4e1c0  93 09 06 00  mv       s3, a2
04e4e1c4  93 8a 06 00  mv       s5, a3
04e4e1c8  93 0c 07 00  mv       s9, a4
04e4e1cc  23 34 14 f9  sd       a7, -0x78(s0)
04e4e1d0  23 34 04 f0  sd       zero, -0xf8(s0)
04e4e1d4  23 38 04 f0  sd       zero, -0xf0(s0)
04e4e1d8  23 3c 04 f0  sd       zero, -0xe8(s0)
04e4e1dc  23 30 04 f2  sd       zero, -0xe0(s0)
04e4e1e0  23 34 04 f2  sd       zero, -0xd8(s0)
04e4e1e4  23 38 04 f2  sd       zero, -0xd0(s0)
04e4e1e8  23 3c 04 f2  sd       zero, -0xc8(s0)
04e4e1ec  23 30 04 f4  sd       zero, -0xc0(s0)
04e4e1f0  23 34 04 f4  sd       zero, -0xb8(s0)
04e4e1f4  23 38 04 f4  sd       zero, -0xb0(s0)
04e4e1f8  23 3c 04 f4  sd       zero, -0xa8(s0)
04e4e1fc  23 30 04 f6  sd       zero, -0xa0(s0)
04e4e200  23 34 04 f6  sd       zero, -0x98(s0)
04e4e204  23 38 04 f6  sd       zero, -0x90(s0)
04e4e208  23 30 f4 e6  sd       a5, -0x1a0(s0)
04e4e20c  97 70 7e 00  auipc    ra, 0x7e7
04e4e210  e7 80 40 32  jalr     ra, ra, 0x324    # 0x5635530
04e4e214  93 0d 05 00  mv       s11, a0
04e4e218  e3 00 05 0c  beqz     a0, 0x4e4ead8
04e4e21c  37 7b 0a 04  lui      s6, 0x40a7
04e4e220  13 07 0b 85  addi     a4, s6, -0x7b0
04e4e224  93 06 00 00  mv       a3, zero
04e4e228  13 86 09 00  mv       a2, s3
04e4e22c  93 05 84 f0  addi     a1, s0, -0xf8
04e4e230  13 85 04 00  mv       a0, s1
04e4e234  97 b0 fb ff  auipc    ra, 0xfffbb
04e4e238  e7 80 00 e3  jalr     ra, ra, -0x1d0    # 0x4e09064
04e4e23c  1b 0d 05 00  sext.w   s10, a0
04e4e240  e3 1a 0d 12  bnez     s10, 0x4e4eb74
04e4e244  83 26 c4 f0  lw       a3, -0xf4(s0)
04e4e248  13 07 20 03  addi     a4, zero, 0x32
04e4e24c  e3 7a d7 08  bgeu     a4, a3, 0x4e4eae0
04e4e250  13 07 0b 85  addi     a4, s6, -0x7b0
04e4e254  93 06 00 00  mv       a3, zero
04e4e258  13 86 09 00  mv       a2, s3
04e4e25c  93 05 84 f0  addi     a1, s0, -0xf8
04e4e260  13 85 04 00  mv       a0, s1
04e4e264  97 b0 fb ff  auipc    ra, 0xfffbb
04e4e268  e7 80 00 e0  jalr     ra, ra, -0x200    # 0x4e09064
04e4e26c  1b 0d 05 00  sext.w   s10, a0
04e4e270  e3 12 0d 12  bnez     s10, 0x4e4eb94
04e4e274  03 45 c4 f3  lbu      a0, -0xc4(s0)
04e4e278  03 27 44 f1  lw       a4, -0xec(s0)
04e4e27c  83 27 04 f1  lw       a5, -0xf0(s0)
04e4e280  23 3c a4 e2  sd       a0, -0x1c8(s0)
04e4e284  03 45 04 f4  lbu      a0, -0xc0(s0)
04e4e288  23 30 e4 dc  sd       a4, -0x240(s0)
04e4e28c  13 77 f7 0f  andi     a4, a4, 0xff
04e4e290  23 38 a4 e2  sd       a0, -0x1d0(s0)
04e4e294  03 45 44 f4  lbu      a0, -0xbc(s0)
04e4e298  23 34 e4 e6  sd       a4, -0x198(s0)
04e4e29c  03 27 84 f1  lw       a4, -0xe8(s0)
04e4e2a0  23 34 a4 e2  sd       a0, -0x1d8(s0)
04e4e2a4  03 25 84 f4  lw       a0, -0xb8(s0)
04e4e2a8  23 34 e4 dc  sd       a4, -0x238(s0)
04e4e2ac  03 27 c4 f1  lw       a4, -0xe4(s0)
04e4e2b0  23 30 a4 e2  sd       a0, -0x1e0(s0)
04e4e2b4  03 25 c4 f4  lw       a0, -0xb4(s0)
04e4e2b8  23 3c e4 da  sd       a4, -0x248(s0)
04e4e2bc  03 27 04 f2  lw       a4, -0xe0(s0)
04e4e2c0  23 3c a4 e0  sd       a0, -0x1e8(s0)
04e4e2c4  03 25 04 f5  lw       a0, -0xb0(s0)
04e4e2c8  83 25 c4 f0  lw       a1, -0xf4(s0)
04e4e2cc  23 38 e4 da  sd       a4, -0x250(s0)
04e4e2d0  23 38 a4 e0  sd       a0, -0x1f0(s0)
04e4e2d4  03 27 44 f2  lw       a4, -0xdc(s0)
04e4e2d8  03 25 44 f5  lw       a0, -0xac(s0)
04e4e2dc  23 38 f4 e4  sd       a5, -0x1b0(s0)
04e4e2e0  93 f7 f7 0f  andi     a5, a5, 0xff
04e4e2e4  03 26 84 f2  lw       a2, -0xd8(s0)
04e4e2e8  23 3c b4 e4  sd       a1, -0x1a8(s0)
04e4e2ec  23 34 e4 da  sd       a4, -0x258(s0)
04e4e2f0  23 38 f4 dc  sd       a5, -0x230(s0)
04e4e2f4  83 45 44 f3  lbu      a1, -0xcc(s0)
04e4e2f8  23 34 a4 e0  sd       a0, -0x1f8(s0)
04e4e2fc  03 45 84 f5  lbu      a0, -0xa8(s0)
04e4e300  93 06 c0 04  addi     a3, zero, 0x4c
04e4e304  13 77 f6 0f  andi     a4, a2, 0xff
04e4e308  23 30 a4 e0  sd       a0, -0x200(s0)
04e4e30c  03 45 c4 f5  lbu      a0, -0xa4(s0)
04e4e310  03 4d 44 f6  lbu      s10, -0x9c(s0)
04e4e314  03 4c c4 f6  lbu      s8, -0x94(s0)
04e4e318  23 3c a4 de  sd       a0, -0x208(s0)
04e4e31c  03 45 04 f6  lbu      a0, -0xa0(s0)
04e4e320  83 4b 04 f7  lbu      s7, -0x90(s0)
04e4e324  23 38 a4 de  sd       a0, -0x210(s0)
04e4e328  03 45 84 f6  lbu      a0, -0x98(s0)
04e4e32c  23 34 a4 de  sd       a0, -0x218(s0)
04e4e330  03 25 44 f7  lw       a0, -0x8c(s0)
04e4e334  23 30 a4 de  sd       a0, -0x220(s0)
04e4e338  63 e0 f6 36  bltu     a3, a5, 0x4e4e698
04e4e33c  37 75 0a 04  lui      a0, 0x40a7
04e4e340  13 05 05 84  addi     a0, a0, -0x7c0
04e4e344  93 06 40 04  addi     a3, zero, 0x44
04e4e348  23 3c a4 dc  sd       a0, -0x228(s0)
04e4e34c  e3 f2 f6 10  bgeu     a3, a5, 0x4e4ec50
04e4e350  13 05 20 00  addi     a0, zero, 2
04e4e354  23 80 aa 00  sb       a0, 0(s5)
04e4e358  13 05 00 04  addi     a0, zero, 0x40
04e4e35c  23 88 ac 16  sb       a0, 0x170(s9)
04e4e360  03 25 c4 f2  lw       a0, -0xd4(s0)
04e4e364  37 1b 00 00  lui      s6, 1
04e4e368  9b 56 17 00  srliw    a3, a4, 1
04e4e36c  23 9e ac 20  sh       a0, 0x21c(s9)
04e4e370  03 25 04 f3  lw       a0, -0xd0(s0)
04e4e374  13 03 0b 98  addi     t1, s6, -0x680
04e4e378  33 83 6c 00  add      t1, s9, t1
04e4e37c  13 76 16 00  andi     a2, a2, 1
04e4e380  93 f6 16 00  andi     a3, a3, 1
04e4e384  23 9f ac 20  sh       a0, 0x21e(s9)
04e4e388  23 80 bc 22  sb       a1, 0x220(s9)
04e4e38c  13 05 03 00  mv       a0, t1
04e4e390  23 80 cc 6e  sb       a2, 0x6e0(s9)
04e4e394  a3 80 dc 6e  sb       a3, 0x6e1(s9)
04e4e398  93 05 00 00  mv       a1, zero
04e4e39c  23 30 e4 e4  sd       a4, -0x1c0(s0)
04e4e3a0  23 34 64 e4  sd       t1, -0x1b8(s0)
04e4e3a4  97 d0 62 00  auipc    ra, 0x62d
04e4e3a8  e7 80 c0 73  jalr     ra, ra, 0x73c    # 0x547bae0
04e4e3ac  9b 0a 05 00  sext.w   s5, a0
04e4e3b0  03 33 84 e4  ld       t1, -0x1b8(s0)
04e4e3b4  03 37 04 e4  ld       a4, -0x1c0(s0)
04e4e3b8  e3 9c 0a 04  bnez     s5, 0x4e4ec10
04e4e3bc  1b 57 37 00  srliw    a4, a4, 3
04e4e3c0  13 77 17 00  andi     a4, a4, 1
04e4e3c4  b3 86 6c 01  add      a3, s9, s6
04e4e3c8  23 8e e6 96  sb       a4, -0x684(a3)
04e4e3cc  63 18 07 72  bnez     a4, 0x4e4eafc
04e4e3d0  83 37 84 e3  ld       a5, -0x1c8(s0)
04e4e3d4  37 17 00 00  lui      a4, 1
04e4e3d8  23 87 ac 1f  sb       s10, 0x1ee(s9)
04e4e3dc  a3 87 fc 1e  sb       a5, 0x1ef(s9)
04e4e3e0  83 37 04 e3  ld       a5, -0x1d0(s0)
04e4e3e4  23 86 8c 1f  sb       s8, 0x1ec(s9)
04e4e3e8  a3 86 7c 1f  sb       s7, 0x1ed(s9)
04e4e3ec  a3 82 fc 1e  sb       a5, 0x1e5(s9)
04e4e3f0  83 37 84 e2  ld       a5, -0x1d8(s0)
04e4e3f4  33 87 ec 00  add      a4, s9, a4
04e4e3f8  a3 83 fc 1e  sb       a5, 0x1e7(s9)
04e4e3fc  83 37 04 e2  ld       a5, -0x1e0(s0)
04e4e400  23 ae fc 1e  sw       a5, 0x1fc(s9)
04e4e404  83 37 84 e1  ld       a5, -0x1e8(s0)
04e4e408  23 a2 fc 20  sw       a5, 0x204(s9)
04e4e40c  83 37 04 e1  ld       a5, -0x1f0(s0)
04e4e410  23 a6 fc 20  sw       a5, 0x20c(s9)
04e4e414  83 37 84 e0  ld       a5, -0x1f8(s0)
04e4e418  23 aa fc 20  sw       a5, 0x214(s9)
04e4e41c  83 37 04 e0  ld       a5, -0x200(s0)
04e4e420  a3 85 fc 1e  sb       a5, 0x1eb(s9)
04e4e424  83 37 84 df  ld       a5, -0x208(s0)
04e4e428  23 84 fc 1e  sb       a5, 0x1e8(s9)
04e4e42c  83 37 04 df  ld       a5, -0x210(s0)
04e4e430  a3 84 fc 1e  sb       a5, 0x1e9(s9)
04e4e434  83 37 84 de  ld       a5, -0x218(s0)
04e4e438  23 85 fc 1e  sb       a5, 0x1ea(s9)
04e4e43c  83 37 04 de  ld       a5, -0x220(s0)
04e4e440  23 24 f7 96  sw       a5, -0x698(a4)
04e4e444  83 37 84 e6  ld       a5, -0x198(s0)
04e4e448  63 88 07 14  beqz     a5, 0x4e4e598
04e4e44c  83 37 84 e5  ld       a5, -0x1a8(s0)
04e4e450  13 0d f0 0f  addi     s10, zero, 0xff
04e4e454  13 1d 0d 03  slli     s10, s10, 0x30
04e4e458  93 fa f7 0f  andi     s5, a5, 0xff
04e4e45c  83 37 04 e5  ld       a5, -0x1b0(s0)
04e4e460  b7 6b 0a 04  lui      s7, 0x40a6
04e4e464  bb 8a 3a 01  addw     s5, s5, s3
04e4e468  13 fc f7 0f  andi     s8, a5, 0xff
04e4e46c  93 87 0d 33  addi     a5, s11, 0x330
04e4e470  23 3c f4 e2  sd       a5, -0x1c8(s0)
04e4e474  93 87 0d 34  addi     a5, s11, 0x340
04e4e478  23 38 f4 e2  sd       a5, -0x1d0(s0)
04e4e47c  93 07 fd 0f  addi     a5, s10, 0xff
04e4e480  23 30 f4 e4  sd       a5, -0x1c0(s0)
04e4e484  03 3d 84 dd  ld       s10, -0x228(s0)
04e4e488  93 87 6d 04  addi     a5, s11, 0x46
04e4e48c  23 34 f4 e4  sd       a5, -0x1b8(s0)
04e4e490  93 87 09 00  mv       a5, s3
04e4e494  13 0b 00 00  mv       s6, zero
04e4e498  93 09 0c 00  mv       s3, s8
04e4e49c  93 8b 4b 59  addi     s7, s7, 0x594
04e4e4a0  13 8c 07 00  mv       s8, a5
04e4e4a4  13 06 00 63  addi     a2, zero, 0x630
04e4e4a8  93 05 00 00  mv       a1, zero
04e4e4ac  13 85 0d 00  mv       a0, s11
04e4e4b0  97 80 7e 00  auipc    ra, 0x7e8
04e4e4b4  e7 80 80 cc  jalr     ra, ra, -0x338    # 0x5636178
04e4e4b8  13 06 00 06  addi     a2, zero, 0x60
04e4e4bc  93 05 00 00  mv       a1, zero
04e4e4c0  13 05 84 ea  addi     a0, s0, -0x158
04e4e4c4  97 80 7e 00  auipc    ra, 0x7e8
04e4e4c8  e7 80 40 cb  jalr     ra, ra, -0x34c    # 0x5636178
04e4e4cc  13 07 0d 00  mv       a4, s10
04e4e4d0  93 06 00 00  mv       a3, zero
04e4e4d4  13 86 0a 00  mv       a2, s5
04e4e4d8  93 05 84 ea  addi     a1, s0, -0x158
04e4e4dc  13 85 04 00  mv       a0, s1
04e4e4e0  97 b0 fb ff  auipc    ra, 0xfffbb
04e4e4e4  e7 80 40 b8  jalr     ra, ra, -0x47c    # 0x4e09064
04e4e4e8  1b 05 05 00  sext.w   a0, a0
04e4e4ec  63 10 05 64  bnez     a0, 0x4e4eb2c
04e4e4f0  83 47 84 ea  lbu      a5, -0x158(s0)
04e4e4f4  63 86 07 08  beqz     a5, 0x4e4e580
04e4e4f8  03 27 c4 ea  lw       a4, -0x154(s0)
04e4e4fc  13 77 27 00  andi     a4, a4, 2
04e4e500  63 0e 07 16  beqz     a4, 0x4e4e67c
04e4e504  03 27 84 eb  lw       a4, -0x148(s0)
04e4e508  23 83 ed 04  sb       a4, 0x46(s11)
04e4e50c  03 27 c4 eb  lw       a4, -0x144(s0)
04e4e510  a3 83 ed 04  sb       a4, 0x47(s11)
04e4e514  03 27 44 ec  lw       a4, -0x13c(s0)
04e4e518  23 95 ed 04  sh       a4, 0x4a(s11)
04e4e51c  03 27 04 ec  lw       a4, -0x140(s0)
04e4e520  23 94 ed 04  sh       a4, 0x48(s11)
04e4e524  13 07 90 00  addi     a4, zero, 9
04e4e528  63 6a f7 54  bltu     a4, a5, 0x4e4ea7c
04e4e52c  93 97 27 00  slli     a5, a5, 2
04e4e530  b3 87 77 01  add      a5, a5, s7
04e4e534  83 a7 07 00  lw       a5, 0(a5)
04e4e538  67 80 07 00  jr       a5
04e4e53c  1b 57 67 00  srliw    a4, a4, 6
04e4e540  a3 82 fd 24  sb       a5, 0x245(s11)
04e4e544  23 83 ed 24  sb       a4, 0x246(s11)
04e4e548  83 35 04 e6  ld       a1, -0x1a0(s0)
04e4e54c  13 86 0d 00  mv       a2, s11
04e4e550  13 05 0a 00  mv       a0, s4
04e4e554  97 f0 64 00  auipc    ra, 0x64f
04e4e558  e7 80 80 32  jalr     ra, ra, 0x328    # 0x549d87c
04e4e55c  63 0a 05 5a  beqz     a0, 0x4e4eb10
04e4e560  83 b7 0c 03  ld       a5, 0x30(s9)
04e4e564  13 16 0b 03  slli     a2, s6, 0x30
04e4e568  93 05 05 00  mv       a1, a0
04e4e56c  13 56 06 03  srli     a2, a2, 0x30
04e4e570  13 85 0c 00  mv       a0, s9
04e4e574  e7 80 07 00  jalr     a5
04e4e578  1b 05 05 00  sext.w   a0, a0
04e4e57c  63 1c 05 62  bnez     a0, 0x4e4ebb4
04e4e580  03 37 84 e6  ld       a4, -0x198(s0)
04e4e584  1b 0b 1b 00  addiw    s6, s6, 1
04e4e588  93 77 fb 0f  andi     a5, s6, 0xff
04e4e58c  bb 8a 59 01  addw     s5, s3, s5
04e4e590  e3 ea e7 f0  bltu     a5, a4, 0x4e4e4a4
04e4e594  93 09 0c 00  mv       s3, s8
04e4e598  83 37 84 dc  ld       a5, -0x238(s0)
04e4e59c  93 06 10 01  addi     a3, zero, 0x11
04e4e5a0  13 f7 f7 0f  andi     a4, a5, 0xff
04e4e5a4  e3 fe e6 1c  bgeu     a3, a4, 0x4e4ef80
04e4e5a8  83 37 84 db  ld       a5, -0x248(s0)
04e4e5ac  93 fb f7 0f  andi     s7, a5, 0xff
04e4e5b0  63 8e 0b 6e  beqz     s7, 0x4e4ecac
04e4e5b4  83 37 04 dc  ld       a5, -0x240(s0)
04e4e5b8  13 0b 00 00  mv       s6, zero
04e4e5bc  37 7c 0a 04  lui      s8, 0x40a7
04e4e5c0  93 fa f7 0f  andi     s5, a5, 0xff
04e4e5c4  83 37 04 e5  ld       a5, -0x1b0(s0)
04e4e5c8  13 f7 f7 0f  andi     a4, a5, 0xff
04e4e5cc  3b 87 ea 02  mulw     a4, s5, a4
04e4e5d0  83 37 84 e5  ld       a5, -0x1a8(s0)
04e4e5d4  93 fa f7 0f  andi     s5, a5, 0xff
04e4e5d8  83 37 84 dc  ld       a5, -0x238(s0)
04e4e5dc  13 fd f7 0f  andi     s10, a5, 0xff
04e4e5e0  93 87 0d 49  addi     a5, s11, 0x490
04e4e5e4  23 34 f4 e6  sd       a5, -0x198(s0)
04e4e5e8  bb 0a 57 01  addw     s5, a4, s5
04e4e5ec  93 87 8c 22  addi     a5, s9, 0x228
04e4e5f0  23 34 f4 e4  sd       a5, -0x1b8(s0)
04e4e5f4  bb 8a 3a 01  addw     s5, s5, s3
04e4e5f8  13 06 00 63  addi     a2, zero, 0x630
04e4e5fc  93 05 00 00  mv       a1, zero
04e4e600  13 85 0d 00  mv       a0, s11
04e4e604  97 80 7e 00  auipc    ra, 0x7e8
04e4e608  e7 80 40 b7  jalr     ra, ra, -0x48c    # 0x5636178
04e4e60c  13 06 80 01  addi     a2, zero, 0x18
04e4e610  93 05 00 00  mv       a1, zero
04e4e614  13 05 84 e7  addi     a0, s0, -0x188
04e4e618  97 80 7e 00  auipc    ra, 0x7e8
04e4e61c  e7 80 00 b6  jalr     ra, ra, -0x4a0    # 0x5636178
04e4e620  13 07 0c 8f  addi     a4, s8, -0x710
04e4e624  93 06 00 00  mv       a3, zero
04e4e628  13 86 0a 00  mv       a2, s5
04e4e62c  93 05 84 e7  addi     a1, s0, -0x188
04e4e630  13 85 04 00  mv       a0, s1
04e4e634  97 b0 fb ff  auipc    ra, 0xfffbb
04e4e638  e7 80 00 a3  jalr     ra, ra, -0x5d0    # 0x4e09064
04e4e63c  1b 05 05 00  sext.w   a0, a0
04e4e640  e3 10 05 10  bnez     a0, 0x4e4ef40
04e4e644  83 27 84 e7  lw       a5, -0x188(s0)
04e4e648  93 f7 f7 00  andi     a5, a5, 0xf
04e4e64c  63 88 07 64  beqz     a5, 0x4e4ec9c
04e4e650  13 07 10 00  addi     a4, zero, 1
04e4e654  e3 8c e7 06  beq      a5, a4, 0x4e4eecc
04e4e658  13 07 20 00  addi     a4, zero, 2
04e4e65c  63 86 e7 7c  beq      a5, a4, 0x4e4ee28
04e4e660  13 07 00 04  addi     a4, zero, 0x40
04e4e664  23 3c e4 f6  sd       a4, -0x88(s0)
04e4e668  37 a7 a4 05  lui      a4, 0x5a4a
04e4e66c  93 05 84 f7  addi     a1, s0, -0x88
04e4e670  13 05 20 00  addi     a0, zero, 2
04e4e674  13 07 07 c7  addi     a4, a4, -0x390
04e4e678  6f 00 40 13  j        0x4e4e7ac
04e4e67c  03 35 84 e4  ld       a0, -0x1b8(s0)
04e4e680  13 06 60 00  addi     a2, zero, 6
04e4e684  93 05 00 00  mv       a1, zero
04e4e688  97 80 7e 00  auipc    ra, 0x7e8
04e4e68c  e7 80 00 af  jalr     ra, ra, -0x510    # 0x5636178
04e4e690  83 47 84 ea  lbu      a5, -0x158(s0)
04e4e694  6f f0 1f e9  j        0x4e4e524
04e4e698  b7 76 0a 04  lui      a3, 0x40a7
04e4e69c  93 87 06 83  addi     a5, a3, -0x7d0
04e4e6a0  23 3c f4 dc  sd       a5, -0x228(s0)
04e4e6a4  6f f0 df ca  j        0x4e4e350
04e4e6a8  83 27 c4 ea  lw       a5, -0x154(s0)
04e4e6ac  03 26 44 ee  lw       a2, -0x11c(s0)
04e4e6b0  9b d6 57 40  sraiw    a3, a5, 5
04e4e6b4  93 f7 17 00  andi     a5, a5, 1
04e4e6b8  23 84 fd 32  sb       a5, 0x328(s11)
04e4e6bc  83 27 84 ee  lw       a5, -0x118(s0)
04e4e6c0  93 f6 16 00  andi     a3, a3, 1
04e4e6c4  1b 57 06 01  srliw    a4, a2, 0x10
04e4e6c8  23 a2 fd 32  sw       a5, 0x324(s11)
04e4e6cc  23 80 dd 32  sb       a3, 0x320(s11)
04e4e6d0  93 77 37 00  andi     a5, a4, 3
04e4e6d4  63 88 07 52  beqz     a5, 0x4e4ec04
04e4e6d8  13 07 10 00  addi     a4, zero, 1
04e4e6dc  63 98 e7 00  bne      a5, a4, 0x4e4e6ec
04e4e6e0  1b 57 26 01  srliw    a4, a2, 0x12
04e4e6e4  23 85 fd 32  sb       a5, 0x32a(s11)
04e4e6e8  a3 85 ed 32  sb       a4, 0x32b(s11)
04e4e6ec  83 27 04 ee  lw       a5, -0x120(s0)
04e4e6f0  83 25 c4 ed  lw       a1, -0x124(s0)
04e4e6f4  23 96 cd 34  sh       a2, 0x34c(s11)
04e4e6f8  9b d6 87 00  srliw    a3, a5, 8
04e4e6fc  1b d7 07 01  srliw    a4, a5, 0x10
04e4e700  13 f6 f7 0f  andi     a2, a5, 0xff
04e4e704  93 f6 f6 0f  andi     a3, a3, 0xff
04e4e708  9b d7 87 01  srliw    a5, a5, 0x18
04e4e70c  13 77 f7 0f  andi     a4, a4, 0xff
04e4e710  23 95 fd 34  sh       a5, 0x34a(s11)
04e4e714  23 a0 bd 34  sw       a1, 0x340(s11)
04e4e718  23 92 cd 34  sh       a2, 0x344(s11)
04e4e71c  23 93 dd 34  sh       a3, 0x346(s11)
04e4e720  23 94 ed 34  sh       a4, 0x348(s11)
04e4e724  93 07 40 01  addi     a5, zero, 0x14
04e4e728  6f 00 00 03  j        0x4e4e758
04e4e72c  03 35 84 e3  ld       a0, -0x1c8(s0)
04e4e730  93 05 00 00  mv       a1, zero
04e4e734  97 d0 62 00  auipc    ra, 0x62d
04e4e738  e7 80 c0 3a  jalr     ra, ra, 0x3ac    # 0x547bae0
04e4e73c  1b 05 05 00  sext.w   a0, a0
04e4e740  63 10 05 7c  bnez     a0, 0x4e4ef00
04e4e744  83 25 c4 ed  lw       a1, -0x124(s0)
04e4e748  03 35 84 e3  ld       a0, -0x1c8(s0)
04e4e74c  97 d0 62 00  auipc    ra, 0x62d
04e4e750  e7 80 80 60  jalr     ra, ra, 0x608    # 0x547bd54
04e4e754  93 07 30 01  addi     a5, zero, 0x13
04e4e758  23 80 fd 00  sb       a5, 0(s11)
04e4e75c  03 27 c4 ea  lw       a4, -0x154(s0)
04e4e760  83 26 04 eb  lw       a3, -0x150(s0)
04e4e764  93 77 17 00  andi     a5, a4, 1
04e4e768  23 85 fd 02  sb       a5, 0x2a(s11)
04e4e76c  83 37 84 ec  ld       a5, -0x138(s0)
04e4e770  23 84 dd 02  sb       a3, 0x28(s11)
04e4e774  23 b8 fd 02  sd       a5, 0x30(s11)
04e4e778  83 26 84 ed  lw       a3, -0x128(s0)
04e4e77c  83 47 44 eb  lbu      a5, -0x14c(s0)
04e4e780  23 a0 dd 04  sw       a3, 0x40(s11)
04e4e784  83 36 04 ed  ld       a3, -0x130(s0)
04e4e788  23 82 fd 24  sb       a5, 0x244(s11)
04e4e78c  23 bc dd 02  sd       a3, 0x38(s11)
04e4e790  63 94 07 30  bnez     a5, 0x4e4ea98
04e4e794  13 07 00 04  addi     a4, zero, 0x40
04e4e798  23 3c e4 f6  sd       a4, -0x88(s0)
04e4e79c  37 a7 a4 05  lui      a4, 0x5a4a
04e4e7a0  93 05 84 f7  addi     a1, s0, -0x88
04e4e7a4  13 05 20 00  addi     a0, zero, 2
04e4e7a8  13 07 07 be  addi     a4, a4, -0x420
04e4e7ac  23 30 e4 f8  sd       a4, -0x80(s0)
04e4e7b0  97 80 90 00  auipc    ra, 0x908
04e4e7b4  e7 80 c0 8f  jalr     ra, ra, -0x704    # 0x57560ac
04e4e7b8  13 05 00 04  addi     a0, zero, 0x40
04e4e7bc  97 60 7f 00  auipc    ra, 0x7f6
04e4e7c0  e7 80 80 41  jalr     ra, ra, 0x418    # 0x5644bd4
04e4e7c4  73 00 10 00  ebreak   
04e4e7c8  13 0d 00 04  addi     s10, zero, 0x40
04e4e7cc  13 85 0d 00  mv       a0, s11
04e4e7d0  97 60 7e 00  auipc    ra, 0x7e6
04e4e7d4  e7 80 80 70  jalr     ra, ra, 0x708    # 0x5634ed8
04e4e7d8  03 37 84 f8  ld       a4, -0x78(s0)
04e4e7dc  83 37 09 d9  ld       a5, -0x270(s2)
04e4e7e0  13 05 0d 00  mv       a0, s10
04e4e7e4  e3 12 f7 00  bne      a4, a5, 0x4e4efe8
04e4e7e8  83 30 81 25  ld       ra, 0x258(sp)
04e4e7ec  03 34 01 25  ld       s0, 0x250(sp)
04e4e7f0  83 34 81 24  ld       s1, 0x248(sp)
04e4e7f4  03 39 01 24  ld       s2, 0x240(sp)
04e4e7f8  83 39 81 23  ld       s3, 0x238(sp)
04e4e7fc  03 3a 01 23  ld       s4, 0x230(sp)
04e4e800  83 3a 81 22  ld       s5, 0x228(sp)
04e4e804  03 3b 01 22  ld       s6, 0x220(sp)
04e4e808  83 3b 81 21  ld       s7, 0x218(sp)
04e4e80c  03 3c 01 21  ld       s8, 0x210(sp)
04e4e810  83 3c 81 20  ld       s9, 0x208(sp)
04e4e814  03 3d 01 20  ld       s10, 0x200(sp)
04e4e818  83 3d 81 1f  ld       s11, 0x1f8(sp)
04e4e81c  13 01 01 26  addi     sp, sp, 0x260
04e4e820  67 80 00 00  ret      
04e4e824  83 27 c4 ed  lw       a5, -0x124(s0)
04e4e828  03 47 44 ee  lbu      a4, -0x11c(s0)
04e4e82c  93 05 00 00  mv       a1, zero
04e4e830  13 f5 f7 0f  andi     a0, a5, 0xff
04e4e834  1b d6 87 00  srliw    a2, a5, 8
04e4e838  9b d6 07 01  srliw    a3, a5, 0x10
04e4e83c  23 98 ad 32  sh       a0, 0x330(s11)
04e4e840  03 35 04 e3  ld       a0, -0x1d0(s0)
04e4e844  13 76 f6 0f  andi     a2, a2, 0xff
04e4e848  93 f6 f6 0f  andi     a3, a3, 0xff
04e4e84c  9b d7 87 01  srliw    a5, a5, 0x18
04e4e850  13 77 17 00  andi     a4, a4, 1
04e4e854  23 99 cd 32  sh       a2, 0x332(s11)
04e4e858  23 9a dd 32  sh       a3, 0x334(s11)
04e4e85c  23 9b fd 32  sh       a5, 0x336(s11)
04e4e860  23 8c ed 32  sb       a4, 0x338(s11)
04e4e864  97 d0 62 00  auipc    ra, 0x62d
04e4e868  e7 80 c0 27  jalr     ra, ra, 0x27c    # 0x547bae0
04e4e86c  1b 05 05 00  sext.w   a0, a0
04e4e870  63 16 05 66  bnez     a0, 0x4e4eedc
04e4e874  83 25 04 ee  lw       a1, -0x120(s0)
04e4e878  03 35 04 e3  ld       a0, -0x1d0(s0)
04e4e87c  97 d0 62 00  auipc    ra, 0x62d
04e4e880  e7 80 80 4d  jalr     ra, ra, 0x4d8    # 0x547bd54
04e4e884  93 07 20 01  addi     a5, zero, 0x12
04e4e888  6f f0 1f ed  j        0x4e4e758
04e4e88c  83 27 c4 ed  lw       a5, -0x124(s0)
04e4e890  1b d6 87 00  srliw    a2, a5, 8
04e4e894  9b d6 07 41  sraiw    a3, a5, 0x10
04e4e898  1b d7 17 41  sraiw    a4, a5, 0x11
04e4e89c  13 77 17 00  andi     a4, a4, 1
04e4e8a0  93 f5 f7 0f  andi     a1, a5, 0xff
04e4e8a4  13 76 f6 0f  andi     a2, a2, 0xff
04e4e8a8  93 f6 16 00  andi     a3, a3, 1
04e4e8ac  23 8b ed 32  sb       a4, 0x336(s11)
04e4e8b0  23 98 bd 32  sh       a1, 0x330(s11)
04e4e8b4  23 99 cd 32  sh       a2, 0x332(s11)
04e4e8b8  23 8a dd 32  sb       a3, 0x334(s11)
04e4e8bc  13 97 d7 02  slli     a4, a5, 0x2d
04e4e8c0  63 4a 07 32  bltz     a4, 0x4e4ebf4
04e4e8c4  13 07 f0 0f  addi     a4, zero, 0xff
04e4e8c8  23 9c ed 32  sh       a4, 0x338(s11)
04e4e8cc  9b d7 b7 01  srliw    a5, a5, 0x1b
04e4e8d0  93 f7 37 00  andi     a5, a5, 3
04e4e8d4  13 07 10 00  addi     a4, zero, 1
04e4e8d8  63 8c e7 52  beq      a5, a4, 0x4e4ee10
04e4e8dc  63 80 07 54  beqz     a5, 0x4e4ee1c
04e4e8e0  13 07 20 00  addi     a4, zero, 2
04e4e8e4  63 86 e7 52  beq      a5, a4, 0x4e4ee10
04e4e8e8  13 07 00 04  addi     a4, zero, 0x40
04e4e8ec  23 3c e4 f6  sd       a4, -0x88(s0)
04e4e8f0  37 a7 a4 05  lui      a4, 0x5a4a
04e4e8f4  93 05 84 f7  addi     a1, s0, -0x88
04e4e8f8  13 05 20 00  addi     a0, zero, 2
04e4e8fc  13 07 07 b8  addi     a4, a4, -0x480
04e4e900  6f f0 df ea  j        0x4e4e7ac
04e4e904  83 27 c4 ed  lw       a5, -0x124(s0)
04e4e908  83 26 04 ee  lw       a3, -0x120(s0)
04e4e90c  1b d7 87 00  srliw    a4, a5, 8
04e4e910  93 f5 f7 0f  andi     a1, a5, 0xff
04e4e914  13 77 f7 0f  andi     a4, a4, 0xff
04e4e918  13 f6 16 00  andi     a2, a3, 1
04e4e91c  23 90 bd 32  sh       a1, 0x320(s11)
04e4e920  23 91 ed 32  sh       a4, 0x322(s11)
04e4e924  23 87 cd 34  sb       a2, 0x34e(s11)
04e4e928  63 1c 06 2a  bnez     a2, 0x4e4ebe0
04e4e92c  37 17 00 10  lui      a4, 0x10001
04e4e930  23 a8 ed 34  sw       a4, 0x350(s11)
04e4e934  03 b7 8d 34  ld       a4, 0x348(s11)
04e4e938  83 36 04 e4  ld       a3, -0x1c0(s0)
04e4e93c  33 77 d7 00  and      a4, a4, a3
04e4e940  63 04 07 34  beqz     a4, 0x4e4ec88
04e4e944  1b d7 07 01  srliw    a4, a5, 0x10
04e4e948  13 77 f7 0f  andi     a4, a4, 0xff
04e4e94c  9b d7 87 01  srliw    a5, a5, 0x18
04e4e950  23 96 fd 34  sh       a5, 0x34c(s11)
04e4e954  23 95 ed 34  sh       a4, 0x34a(s11)
04e4e958  93 07 c0 01  addi     a5, zero, 0x1c
04e4e95c  6f f0 df df  j        0x4e4e758
04e4e960  83 27 c4 ed  lw       a5, -0x124(s0)
04e4e964  23 a2 fd 32  sw       a5, 0x324(s11)
04e4e968  83 27 04 ee  lw       a5, -0x120(s0)
04e4e96c  23 a0 fd 32  sw       a5, 0x320(s11)
04e4e970  83 27 44 ee  lw       a5, -0x11c(s0)
04e4e974  23 84 fd 32  sb       a5, 0x328(s11)
04e4e978  93 07 b0 01  addi     a5, zero, 0x1b
04e4e97c  6f f0 df dd  j        0x4e4e758
04e4e980  03 27 04 ee  lw       a4, -0x120(s0)
04e4e984  03 26 c4 ed  lw       a2, -0x124(s0)
04e4e988  93 07 40 00  addi     a5, zero, 4
04e4e98c  93 76 17 00  andi     a3, a4, 1
04e4e990  23 80 cd 32  sb       a2, 0x320(s11)
04e4e994  23 81 dd 32  sb       a3, 0x322(s11)
04e4e998  e3 80 06 dc  beqz     a3, 0x4e4e758
04e4e99c  9b 56 17 00  srliw    a3, a4, 1
04e4e9a0  1b 57 97 00  srliw    a4, a4, 9
04e4e9a4  a3 80 dd 32  sb       a3, 0x321(s11)
04e4e9a8  23 92 ed 32  sh       a4, 0x324(s11)
04e4e9ac  6f f0 df da  j        0x4e4e758
04e4e9b0  03 47 e4 ed  lbu      a4, -0x122(s0)
04e4e9b4  83 56 c4 ed  lhu      a3, -0x124(s0)
04e4e9b8  93 07 30 00  addi     a5, zero, 3
04e4e9bc  13 77 17 00  andi     a4, a4, 1
04e4e9c0  23 90 dd 32  sh       a3, 0x320(s11)
04e4e9c4  23 81 ed 32  sb       a4, 0x322(s11)
04e4e9c8  6f f0 1f d9  j        0x4e4e758
04e4e9cc  83 27 44 ee  lw       a5, -0x11c(s0)
04e4e9d0  83 55 c4 ed  lhu      a1, -0x124(s0)
04e4e9d4  83 26 c4 ed  lw       a3, -0x124(s0)
04e4e9d8  13 f7 27 00  andi     a4, a5, 2
04e4e9dc  1b 07 07 00  sext.w   a4, a4
04e4e9e0  33 36 e0 00  snez     a2, a4
04e4e9e4  23 89 cd 38  sb       a2, 0x392(s11)
04e4e9e8  23 98 bd 38  sh       a1, 0x390(s11)
04e4e9ec  03 26 04 ee  lw       a2, -0x120(s0)
04e4e9f0  63 14 07 1e  bnez     a4, 0x4e4ebd8
04e4e9f4  23 aa cd 38  sw       a2, 0x394(s11)
04e4e9f8  93 f7 17 00  andi     a5, a5, 1
04e4e9fc  23 83 fd 3c  sb       a5, 0x3c6(s11)
04e4ea00  63 8e 07 26  beqz     a5, 0x4e4ec7c
04e4ea04  83 27 c4 ef  lw       a5, -0x104(s0)
04e4ea08  23 a4 fd 3c  sw       a5, 0x3c8(s11)
04e4ea0c  83 b7 0d 3c  ld       a5, 0x3c0(s11)
04e4ea10  03 37 04 e4  ld       a4, -0x1c0(s0)
04e4ea14  b3 f7 e7 00  and      a5, a5, a4
04e4ea18  63 8a 07 24  beqz     a5, 0x4e4ec6c
04e4ea1c  9b d7 06 01  srliw    a5, a3, 0x10
04e4ea20  93 f7 f7 0f  andi     a5, a5, 0xff
04e4ea24  9b d6 86 01  srliw    a3, a3, 0x18
04e4ea28  23 91 fd 3c  sh       a5, 0x3c2(s11)
04e4ea2c  23 92 dd 3c  sh       a3, 0x3c4(s11)
04e4ea30  83 27 84 ee  lw       a5, -0x118(s0)
04e4ea34  83 36 04 dd  ld       a3, -0x230(s0)
04e4ea38  13 07 c0 04  addi     a4, zero, 0x4c
04e4ea3c  23 ac fd 38  sw       a5, 0x398(s11)
04e4ea40  83 27 c4 ee  lw       a5, -0x114(s0)
04e4ea44  23 ae fd 38  sw       a5, 0x39c(s11)
04e4ea48  83 27 04 ef  lw       a5, -0x110(s0)
04e4ea4c  23 a0 fd 3a  sw       a5, 0x3a0(s11)
04e4ea50  83 27 44 ef  lw       a5, -0x10c(s0)
04e4ea54  23 a2 fd 3a  sw       a5, 0x3a4(s11)
04e4ea58  83 27 84 ef  lw       a5, -0x108(s0)
04e4ea5c  23 a4 fd 3a  sw       a5, 0x3a8(s11)
04e4ea60  93 07 00 00  mv       a5, zero
04e4ea64  e3 7a d7 ce  bgeu     a4, a3, 0x4e4e758
04e4ea68  03 27 04 f0  lw       a4, -0x100(s0)
04e4ea6c  23 a6 ed 3a  sw       a4, 0x3ac(s11)
04e4ea70  03 27 44 f0  lw       a4, -0xfc(s0)
04e4ea74  23 a8 ed 3a  sw       a4, 0x3b0(s11)
04e4ea78  6f f0 1f ce  j        0x4e4e758
04e4ea7c  13 07 00 04  addi     a4, zero, 0x40
04e4ea80  23 3c e4 f6  sd       a4, -0x88(s0)
04e4ea84  37 a7 a4 05  lui      a4, 0x5a4a
04e4ea88  93 05 84 f7  addi     a1, s0, -0x88
04e4ea8c  13 05 20 00  addi     a0, zero, 2
04e4ea90  13 07 87 bc  addi     a4, a4, -0x438
04e4ea94  6f f0 9f d1  j        0x4e4e7ac
04e4ea98  9b 57 27 00  srliw    a5, a4, 2
04e4ea9c  93 f7 f7 00  andi     a5, a5, 0xf
04e4eaa0  93 06 10 00  addi     a3, zero, 1
04e4eaa4  e3 8c d7 a8  beq      a5, a3, 0x4e4e53c
04e4eaa8  63 82 07 0c  beqz     a5, 0x4e4eb6c
04e4eaac  93 06 20 00  addi     a3, zero, 2
04e4eab0  e3 86 d7 a8  beq      a5, a3, 0x4e4e53c
04e4eab4  93 06 30 00  addi     a3, zero, 3
04e4eab8  e3 82 d7 a8  beq      a5, a3, 0x4e4e53c
04e4eabc  13 07 00 04  addi     a4, zero, 0x40
04e4eac0  23 3c e4 f6  sd       a4, -0x88(s0)
04e4eac4  37 a7 a4 05  lui      a4, 0x5a4a
04e4eac8  93 05 84 f7  addi     a1, s0, -0x88
04e4eacc  13 05 20 00  addi     a0, zero, 2
04e4ead0  13 07 87 bf  addi     a4, a4, -0x408
04e4ead4  6f f0 9f cd  j        0x4e4e7ac
04e4ead8  13 0d 10 05  addi     s10, zero, 0x51
04e4eadc  6f f0 1f cf  j        0x4e4e7cc
04e4eae0  13 07 00 04  addi     a4, zero, 0x40
04e4eae4  23 3c e4 f6  sd       a4, -0x88(s0)
04e4eae8  37 a7 a4 05  lui      a4, 0x5a4a
04e4eaec  93 05 84 f7  addi     a1, s0, -0x88
04e4eaf0  13 05 20 00  addi     a0, zero, 2
04e4eaf4  13 07 87 b0  addi     a4, a4, -0x4f8
04e4eaf8  6f f0 5f cb  j        0x4e4e7ac
04e4eafc  83 25 84 f3  lw       a1, -0xc8(s0)
04e4eb00  13 05 03 00  mv       a0, t1
04e4eb04  97 d0 62 00  auipc    ra, 0x62d
04e4eb08  e7 80 00 25  jalr     ra, ra, 0x250    # 0x547bd54
04e4eb0c  6f f0 5f 8c  j        0x4e4e3d0
04e4eb10  13 07 00 04  addi     a4, zero, 0x40
04e4eb14  23 3c e4 f6  sd       a4, -0x88(s0)
04e4eb18  37 a7 a4 05  lui      a4, 0x5a4a
04e4eb1c  93 05 84 f7  addi     a1, s0, -0x88
04e4eb20  13 05 20 00  addi     a0, zero, 2
04e4eb24  13 07 07 c1  addi     a4, a4, -0x3f0
04e4eb28  6f f0 5f c8  j        0x4e4e7ac
04e4eb2c  93 16 05 02  slli     a3, a0, 0x20
04e4eb30  93 d6 06 02  srli     a3, a3, 0x20
04e4eb34  23 3c d4 f6  sd       a3, -0x88(s0)
04e4eb38  b7 a6 a4 05  lui      a3, 0x5a4a
04e4eb3c  13 0d 05 00  mv       s10, a0
04e4eb40  93 05 84 f7  addi     a1, s0, -0x88
04e4eb44  13 05 20 00  addi     a0, zero, 2
04e4eb48  93 86 86 b6  addi     a3, a3, -0x498
04e4eb4c  23 30 d4 f8  sd       a3, -0x80(s0)
04e4eb50  97 70 90 00  auipc    ra, 0x907
04e4eb54  e7 80 c0 55  jalr     ra, ra, 0x55c    # 0x57560ac
04e4eb58  13 05 0d 00  mv       a0, s10
04e4eb5c  97 60 7f 00  auipc    ra, 0x7f6
04e4eb60  e7 80 80 07  jalr     ra, ra, 0x78    # 0x5644bd4
04e4eb64  73 00 10 00  ebreak   
04e4eb68  6f f0 5f c6  j        0x4e4e7cc
04e4eb6c  a3 82 0d 24  sb       zero, 0x245(s11)
04e4eb70  6f f0 9f 9d  j        0x4e4e548
04e4eb74  93 16 0d 02  slli     a3, s10, 0x20
04e4eb78  93 d6 06 02  srli     a3, a3, 0x20
04e4eb7c  23 3c d4 f6  sd       a3, -0x88(s0)
04e4eb80  b7 a6 a4 05  lui      a3, 0x5a4a
04e4eb84  93 05 84 f7  addi     a1, s0, -0x88
04e4eb88  13 05 20 00  addi     a0, zero, 2
04e4eb8c  93 86 06 af  addi     a3, a3, -0x510
04e4eb90  6f f0 df fb  j        0x4e4eb4c
04e4eb94  93 16 0d 02  slli     a3, s10, 0x20
04e4eb98  93 d6 06 02  srli     a3, a3, 0x20
04e4eb9c  23 3c d4 f6  sd       a3, -0x88(s0)
04e4eba0  b7 a6 a4 05  lui      a3, 0x5a4a
04e4eba4  93 05 84 f7  addi     a1, s0, -0x88
04e4eba8  13 05 20 00  addi     a0, zero, 2
04e4ebac  93 86 06 b2  addi     a3, a3, -0x4e0
04e4ebb0  6f f0 df f9  j        0x4e4eb4c
04e4ebb4  93 16 05 02  slli     a3, a0, 0x20
04e4ebb8  93 d6 06 02  srli     a3, a3, 0x20
04e4ebbc  23 3c d4 f6  sd       a3, -0x88(s0)
04e4ebc0  b7 a6 a4 05  lui      a3, 0x5a4a
04e4ebc4  13 0d 05 00  mv       s10, a0
04e4ebc8  93 05 84 f7  addi     a1, s0, -0x88
04e4ebcc  13 05 20 00  addi     a0, zero, 2
04e4ebd0  93 86 86 c2  addi     a3, a3, -0x3d8
04e4ebd4  6f f0 9f f7  j        0x4e4eb4c
04e4ebd8  23 8a cd 38  sb       a2, 0x394(s11)
04e4ebdc  6f f0 df e1  j        0x4e4e9f8
04e4ebe0  03 27 44 ee  lw       a4, -0x11c(s0)
04e4ebe4  9b d6 16 00  srliw    a3, a3, 1
04e4ebe8  23 98 dd 34  sh       a3, 0x350(s11)
04e4ebec  23 99 ed 34  sh       a4, 0x352(s11)
04e4ebf0  6f f0 5f d4  j        0x4e4e934
04e4ebf4  1b d7 37 01  srliw    a4, a5, 0x13
04e4ebf8  13 77 f7 0f  andi     a4, a4, 0xff
04e4ebfc  23 9c ed 32  sh       a4, 0x338(s11)
04e4ec00  6f f0 df cc  j        0x4e4e8cc
04e4ec04  93 07 00 f0  addi     a5, zero, -0x100
04e4ec08  23 95 fd 32  sh       a5, 0x32a(s11)
04e4ec0c  6f f0 1f ae  j        0x4e4e6ec
04e4ec10  13 97 0a 02  slli     a4, s5, 0x20
04e4ec14  13 57 07 02  srli     a4, a4, 0x20
04e4ec18  23 3c e4 f6  sd       a4, -0x88(s0)
04e4ec1c  37 a7 a4 05  lui      a4, 0x5a4a
04e4ec20  13 07 07 b5  addi     a4, a4, -0x4b0
04e4ec24  93 05 84 f7  addi     a1, s0, -0x88
04e4ec28  13 05 20 00  addi     a0, zero, 2
04e4ec2c  23 30 e4 f8  sd       a4, -0x80(s0)
04e4ec30  97 70 90 00  auipc    ra, 0x907
04e4ec34  e7 80 c0 47  jalr     ra, ra, 0x47c    # 0x57560ac
04e4ec38  13 85 0a 00  mv       a0, s5
04e4ec3c  97 60 7f 00  auipc    ra, 0x7f6
04e4ec40  e7 80 80 f9  jalr     ra, ra, -0x68    # 0x5644bd4
04e4ec44  73 00 10 00  ebreak   
04e4ec48  13 8d 0a 00  mv       s10, s5
04e4ec4c  6f f0 1f b8  j        0x4e4e7cc
04e4ec50  13 07 00 04  addi     a4, zero, 0x40
04e4ec54  23 3c e4 f6  sd       a4, -0x88(s0)
04e4ec58  37 a7 a4 05  lui      a4, 0x5a4a
04e4ec5c  93 05 84 f7  addi     a1, s0, -0x88
04e4ec60  13 05 20 00  addi     a0, zero, 2
04e4ec64  13 07 87 b3  addi     a4, a4, -0x4c8
04e4ec68  6f f0 5f b4  j        0x4e4e7ac
04e4ec6c  93 07 f0 ff  addi     a5, zero, -1
04e4ec70  23 91 fd 3c  sh       a5, 0x3c2(s11)
04e4ec74  23 92 fd 3c  sh       a5, 0x3c4(s11)
04e4ec78  6f f0 9f db  j        0x4e4ea30
04e4ec7c  b7 17 00 10  lui      a5, 0x10001
04e4ec80  23 a4 fd 3c  sw       a5, 0x3c8(s11)
04e4ec84  6f f0 9f d8  j        0x4e4ea0c
04e4ec88  93 07 f0 ff  addi     a5, zero, -1
04e4ec8c  23 95 fd 34  sh       a5, 0x34a(s11)
04e4ec90  23 96 fd 34  sh       a5, 0x34c(s11)
04e4ec94  93 07 c0 01  addi     a5, zero, 0x1c
04e4ec98  6f f0 1f ac  j        0x4e4e758
04e4ec9c  1b 0b 1b 00  addiw    s6, s6, 1
04e4eca0  93 77 fb 0f  andi     a5, s6, 0xff
04e4eca4  bb 0a 5d 01  addw     s5, s10, s5
04e4eca8  e3 e8 77 95  bltu     a5, s7, 0x4e4e5f8
04e4ecac  83 37 04 db  ld       a5, -0x250(s0)
04e4ecb0  93 06 c0 00  addi     a3, zero, 0xc
04e4ecb4  13 f7 f7 0f  andi     a4, a5, 0xff
04e4ecb8  63 fe e6 34  bgeu     a3, a4, 0x4e4f014
04e4ecbc  83 37 84 da  ld       a5, -0x258(s0)
04e4ecc0  93 fb f7 0f  andi     s7, a5, 0xff
04e4ecc4  63 82 0b 14  beqz     s7, 0x4e4ee08
04e4ecc8  83 37 84 db  ld       a5, -0x248(s0)
04e4eccc  93 0a 00 00  mv       s5, zero
04e4ecd0  37 7c 0a 04  lui      s8, 0x40a7
04e4ecd4  93 f5 f7 0f  andi     a1, a5, 0xff
04e4ecd8  83 37 84 dc  ld       a5, -0x238(s0)
04e4ecdc  13 0b 10 00  addi     s6, zero, 1
04e4ece0  13 f6 f7 0f  andi     a2, a5, 0xff
04e4ece4  83 37 04 dc  ld       a5, -0x240(s0)
04e4ece8  bb 85 c5 02  mulw     a1, a1, a2
04e4ecec  93 f6 f7 0f  andi     a3, a5, 0xff
04e4ecf0  83 37 04 e5  ld       a5, -0x1b0(s0)
04e4ecf4  13 f7 f7 0f  andi     a4, a5, 0xff
04e4ecf8  83 37 84 e5  ld       a5, -0x1a8(s0)
04e4ecfc  3b 87 e6 02  mulw     a4, a3, a4
04e4ed00  13 f6 f7 0f  andi     a2, a5, 0xff
04e4ed04  83 37 04 db  ld       a5, -0x250(s0)
04e4ed08  93 f7 f7 0f  andi     a5, a5, 0xff
04e4ed0c  13 8d 07 00  mv       s10, a5
04e4ed10  93 87 0d 5c  addi     a5, s11, 0x5c0
04e4ed14  23 34 f4 e6  sd       a5, -0x198(s0)
04e4ed18  93 87 0c 48  addi     a5, s9, 0x480
04e4ed1c  3b 87 e5 00  addw     a4, a1, a4
04e4ed20  3b 06 c7 00  addw     a2, a4, a2
04e4ed24  23 3c f4 e4  sd       a5, -0x1a8(s0)
04e4ed28  bb 09 36 01  addw     s3, a2, s3
04e4ed2c  13 06 00 63  addi     a2, zero, 0x630
04e4ed30  93 05 00 00  mv       a1, zero
04e4ed34  13 85 0d 00  mv       a0, s11
04e4ed38  97 70 7e 00  auipc    ra, 0x7e7
04e4ed3c  e7 80 00 44  jalr     ra, ra, 0x440    # 0x5636178
04e4ed40  13 06 80 01  addi     a2, zero, 0x18
04e4ed44  93 05 00 00  mv       a1, zero
04e4ed48  13 05 04 e9  addi     a0, s0, -0x170
04e4ed4c  97 70 7e 00  auipc    ra, 0x7e7
04e4ed50  e7 80 c0 42  jalr     ra, ra, 0x42c    # 0x5636178
04e4ed54  13 07 8c 82  addi     a4, s8, -0x7d8
04e4ed58  93 06 00 00  mv       a3, zero
04e4ed5c  13 86 09 00  mv       a2, s3
04e4ed60  93 05 04 e9  addi     a1, s0, -0x170
04e4ed64  13 85 04 00  mv       a0, s1
04e4ed68  97 a0 fb ff  auipc    ra, 0xfffba
04e4ed6c  e7 80 c0 2f  jalr     ra, ra, 0x2fc    # 0x4e09064
04e4ed70  1b 05 05 00  sext.w   a0, a0
04e4ed74  63 18 05 24  bnez     a0, 0x4e4efc4
04e4ed78  83 27 04 e9  lw       a5, -0x170(s0)
04e4ed7c  13 f7 77 00  andi     a4, a5, 7
04e4ed80  63 0c 07 06  beqz     a4, 0x4e4edf8
04e4ed84  63 16 67 2b  bne      a4, s6, 0x4e4f030
04e4ed88  03 27 04 ea  lw       a4, -0x160(s0)
04e4ed8c  93 f7 87 00  andi     a5, a5, 8
04e4ed90  23 a4 ed 62  sw       a4, 0x628(s11)
04e4ed94  03 57 44 ea  lhu      a4, -0x15c(s0)
04e4ed98  23 96 ed 62  sh       a4, 0x62c(s11)
04e4ed9c  03 47 44 e9  lbu      a4, -0x16c(s0)
04e4eda0  63 8e 07 1e  beqz     a5, 0x4e4ef9c
04e4eda4  23 8c 6d 61  sb       s6, 0x618(s11)
04e4eda8  a3 8c ed 60  sb       a4, 0x619(s11)
04e4edac  83 27 84 e9  lw       a5, -0x168(s0)
04e4edb0  03 36 84 e6  ld       a2, -0x198(s0)
04e4edb4  83 35 04 e6  ld       a1, -0x1a0(s0)
04e4edb8  23 8d fd 60  sb       a5, 0x61a(s11)
04e4edbc  83 27 c4 e9  lw       a5, -0x164(s0)
04e4edc0  23 80 0d 5c  sb       zero, 0x5c0(s11)
04e4edc4  13 05 0a 00  mv       a0, s4
04e4edc8  23 9e fd 60  sh       a5, 0x61c(s11)
04e4edcc  97 b0 65 00  auipc    ra, 0x65b
04e4edd0  e7 80 00 99  jalr     ra, ra, -0x670    # 0x54a975c
04e4edd4  63 0a 05 1c  beqz     a0, 0x4e4efa8
04e4edd8  93 05 05 00  mv       a1, a0
04e4eddc  83 b7 0c 4b  ld       a5, 0x4b0(s9)
04e4ede0  03 35 84 e5  ld       a0, -0x1a8(s0)
04e4ede4  13 96 0a 03  slli     a2, s5, 0x30
04e4ede8  13 56 06 03  srli     a2, a2, 0x30
04e4edec  e7 80 07 00  jalr     a5
04e4edf0  1b 05 05 00  sext.w   a0, a0
04e4edf4  63 1e 05 1e  bnez     a0, 0x4e4eff0
04e4edf8  9b 8a 1a 00  addiw    s5, s5, 1
04e4edfc  93 f7 fa 0f  andi     a5, s5, 0xff
04e4ee00  bb 09 3d 01  addw     s3, s10, s3
04e4ee04  e3 e4 77 f3  bltu     a5, s7, 0x4e4ed2c
04e4ee08  13 0d 00 00  mv       s10, zero
04e4ee0c  6f f0 1f 9c  j        0x4e4e7cc
04e4ee10  a3 8a fd 32  sb       a5, 0x335(s11)
04e4ee14  93 07 10 01  addi     a5, zero, 0x11
04e4ee18  6f f0 1f 94  j        0x4e4e758
04e4ee1c  a3 8a 0d 32  sb       zero, 0x335(s11)
04e4ee20  93 07 10 01  addi     a5, zero, 0x11
04e4ee24  6f f0 5f 93  j        0x4e4e758
04e4ee28  03 27 84 e8  lw       a4, -0x178(s0)
04e4ee2c  83 27 c4 e8  lw       a5, -0x174(s0)
04e4ee30  9b 56 07 01  srliw    a3, a4, 0x10
04e4ee34  93 f7 17 00  andi     a5, a5, 1
04e4ee38  23 95 ed 52  sh       a4, 0x52a(s11)
04e4ee3c  23 96 dd 52  sh       a3, 0x52c(s11)
04e4ee40  23 80 fd 52  sb       a5, 0x520(s11)
04e4ee44  63 80 07 12  beqz     a5, 0x4e4ef64
04e4ee48  03 27 44 e8  lw       a4, -0x17c(s0)
04e4ee4c  03 26 04 e8  lw       a2, -0x180(s0)
04e4ee50  93 07 20 00  addi     a5, zero, 2
04e4ee54  9b 56 07 01  srliw    a3, a4, 0x10
04e4ee58  23 a2 cd 52  sw       a2, 0x524(s11)
04e4ee5c  23 91 ed 52  sh       a4, 0x522(s11)
04e4ee60  23 94 dd 52  sh       a3, 0x528(s11)
04e4ee64  23 88 fd 48  sb       a5, 0x490(s11)
04e4ee68  83 27 c4 e7  lw       a5, -0x184(s0)
04e4ee6c  03 36 84 e6  ld       a2, -0x198(s0)
04e4ee70  83 35 04 e6  ld       a1, -0x1a0(s0)
04e4ee74  23 88 fd 4a  sb       a5, 0x4b0(s11)
04e4ee78  13 05 0a 00  mv       a0, s4
04e4ee7c  97 90 65 00  auipc    ra, 0x659
04e4ee80  e7 80 c0 9d  jalr     ra, ra, -0x624    # 0x54a7858
04e4ee84  63 00 05 0a  beqz     a0, 0x4e4ef24
04e4ee88  93 05 05 00  mv       a1, a0
04e4ee8c  83 b7 8c 25  ld       a5, 0x258(s9)
04e4ee90  03 35 84 e4  ld       a0, -0x1b8(s0)
04e4ee94  13 16 0b 03  slli     a2, s6, 0x30
04e4ee98  13 56 06 03  srli     a2, a2, 0x30
04e4ee9c  e7 80 07 00  jalr     a5
04e4eea0  1b 05 05 00  sext.w   a0, a0
04e4eea4  e3 0c 05 de  beqz     a0, 0x4e4ec9c
04e4eea8  93 16 05 02  slli     a3, a0, 0x20
04e4eeac  93 d6 06 02  srli     a3, a3, 0x20
04e4eeb0  23 3c d4 f6  sd       a3, -0x88(s0)
04e4eeb4  b7 a6 a4 05  lui      a3, 0x5a4a
04e4eeb8  13 0d 05 00  mv       s10, a0
04e4eebc  93 05 84 f7  addi     a1, s0, -0x88
04e4eec0  13 05 20 00  addi     a0, zero, 2
04e4eec4  93 86 06 ca  addi     a3, a3, -0x360
04e4eec8  6f f0 5f c8  j        0x4e4eb4c
04e4eecc  03 27 04 e8  lw       a4, -0x180(s0)
04e4eed0  93 07 00 00  mv       a5, zero
04e4eed4  23 90 ed 52  sh       a4, 0x520(s11)
04e4eed8  6f f0 df f8  j        0x4e4ee64
04e4eedc  93 16 05 02  slli     a3, a0, 0x20
04e4eee0  93 d6 06 02  srli     a3, a3, 0x20
04e4eee4  23 3c d4 f6  sd       a3, -0x88(s0)
04e4eee8  b7 a6 a4 05  lui      a3, 0x5a4a
04e4eeec  13 0d 05 00  mv       s10, a0
04e4eef0  93 05 84 f7  addi     a1, s0, -0x88
04e4eef4  13 05 20 00  addi     a0, zero, 2
04e4eef8  93 86 86 b9  addi     a3, a3, -0x468
04e4eefc  6f f0 1f c5  j        0x4e4eb4c
04e4ef00  93 16 05 02  slli     a3, a0, 0x20
04e4ef04  93 d6 06 02  srli     a3, a3, 0x20
04e4ef08  23 3c d4 f6  sd       a3, -0x88(s0)
04e4ef0c  b7 a6 a4 05  lui      a3, 0x5a4a
04e4ef10  13 0d 05 00  mv       s10, a0
04e4ef14  93 05 84 f7  addi     a1, s0, -0x88
04e4ef18  13 05 20 00  addi     a0, zero, 2
04e4ef1c  93 86 06 bb  addi     a3, a3, -0x450
04e4ef20  6f f0 df c2  j        0x4e4eb4c
04e4ef24  13 07 00 04  addi     a4, zero, 0x40
04e4ef28  23 3c e4 f6  sd       a4, -0x88(s0)
04e4ef2c  37 a7 a4 05  lui      a4, 0x5a4a
04e4ef30  93 05 84 f7  addi     a1, s0, -0x88
04e4ef34  13 05 20 00  addi     a0, zero, 2
04e4ef38  13 07 87 c8  addi     a4, a4, -0x378
04e4ef3c  6f f0 1f 87  j        0x4e4e7ac
04e4ef40  93 16 05 02  slli     a3, a0, 0x20
04e4ef44  93 d6 06 02  srli     a3, a3, 0x20
04e4ef48  23 3c d4 f6  sd       a3, -0x88(s0)
04e4ef4c  b7 a6 a4 05  lui      a3, 0x5a4a
04e4ef50  13 0d 05 00  mv       s10, a0
04e4ef54  93 05 84 f7  addi     a1, s0, -0x88
04e4ef58  13 05 20 00  addi     a0, zero, 2
04e4ef5c  93 86 86 c5  addi     a3, a3, -0x3a8
04e4ef60  6f f0 df be  j        0x4e4eb4c
04e4ef64  b7 17 00 00  lui      a5, 1
04e4ef68  37 07 00 10  lui      a4, 0x10000
04e4ef6c  23 91 fd 52  sh       a5, 0x522(s11)
04e4ef70  23 94 fd 52  sh       a5, 0x528(s11)
04e4ef74  23 a2 ed 52  sw       a4, 0x524(s11)
04e4ef78  93 07 20 00  addi     a5, zero, 2
04e4ef7c  6f f0 9f ee  j        0x4e4ee64
04e4ef80  13 07 00 04  addi     a4, zero, 0x40
04e4ef84  23 3c e4 f6  sd       a4, -0x88(s0)
04e4ef88  37 a7 a4 05  lui      a4, 0x5a4a
04e4ef8c  93 05 84 f7  addi     a1, s0, -0x88
04e4ef90  13 05 20 00  addi     a0, zero, 2
04e4ef94  13 07 07 c4  addi     a4, a4, -0x3c0
04e4ef98  6f f0 5f 81  j        0x4e4e7ac
04e4ef9c  23 8c 0d 60  sb       zero, 0x618(s11)
04e4efa0  a3 8c ed 60  sb       a4, 0x619(s11)
04e4efa4  6f f0 9f e0  j        0x4e4edac
04e4efa8  13 07 00 04  addi     a4, zero, 0x40
04e4efac  23 3c e4 f6  sd       a4, -0x88(s0)
04e4efb0  37 a7 a4 05  lui      a4, 0x5a4a
04e4efb4  93 05 84 f7  addi     a1, s0, -0x88
04e4efb8  13 05 20 00  addi     a0, zero, 2
04e4efbc  13 07 07 d0  addi     a4, a4, -0x300
04e4efc0  6f f0 cf fe  j        0x4e4e7ac
04e4efc4  93 16 05 02  slli     a3, a0, 0x20
04e4efc8  93 d6 06 02  srli     a3, a3, 0x20
04e4efcc  23 3c d4 f6  sd       a3, -0x88(s0)
04e4efd0  b7 a6 a4 05  lui      a3, 0x5a4a
04e4efd4  13 0d 05 00  mv       s10, a0
04e4efd8  93 05 84 f7  addi     a1, s0, -0x88
04e4efdc  13 05 20 00  addi     a0, zero, 2
04e4efe0  93 86 06 cd  addi     a3, a3, -0x330
04e4efe4  6f f0 9f b6  j        0x4e4eb4c
04e4efe8  97 80 90 00  auipc    ra, 0x908
04e4efec  e7 80 c0 fb  jalr     ra, ra, -0x44    # 0x5756fa4
04e4f8c8  13 01 01 fa  addi     sp, sp, -0x60
04e4f8cc  23 38 81 04  sd       s0, 0x50(sp)
04e4f8d0  23 34 91 04  sd       s1, 0x48(sp)
04e4f8d4  13 04 01 06  addi     s0, sp, 0x60
04e4f8d8  23 3c 11 04  sd       ra, 0x58(sp)
04e4f8dc  23 30 21 05  sd       s2, 0x40(sp)
04e4f8e0  23 3c 31 03  sd       s3, 0x38(sp)
04e4f8e4  23 38 41 03  sd       s4, 0x30(sp)
04e4f8e8  23 34 51 03  sd       s5, 0x28(sp)
04e4f8ec  b7 c4 17 04  lui      s1, 0x417c
04e4f8f0  83 b7 04 d9  ld       a5, -0x270(s1)
04e4f8f4  23 3c f4 fa  sd       a5, -0x48(s0)
04e4f8f8  63 0a 06 12  beqz     a2, 0x4e4fa2c
04e4f8fc  13 8a 06 00  mv       s4, a3
04e4f900  63 86 06 12  beqz     a3, 0x4e4fa2c
04e4f904  13 89 05 00  mv       s2, a1
04e4f908  93 0a 05 00  mv       s5, a0
04e4f90c  93 05 44 fa  addi     a1, s0, -0x5c
04e4f910  13 05 09 00  mv       a0, s2
04e4f914  93 09 06 00  mv       s3, a2
04e4f918  97 c0 fb ff  auipc    ra, 0xfffbc
04e4f91c  e7 80 c0 90  jalr     ra, ra, -0x6f4    # 0x4e0b224
04e4f920  83 25 44 fa  lw       a1, -0x5c(s0)
04e4f924  13 05 60 05  addi     a0, zero, 0x56
04e4f928  63 8a 05 04  beqz     a1, 0x4e4f97c
04e4f92c  13 05 09 00  mv       a0, s2
04e4f930  97 90 fb ff  auipc    ra, 0xfffb9
04e4f934  e7 80 c0 7c  jalr     ra, ra, 0x7cc    # 0x4e090fc
04e4f938  93 77 05 0f  andi     a5, a0, 0xf0
04e4f93c  13 07 00 02  addi     a4, zero, 0x20
04e4f940  93 06 05 00  mv       a3, a0
04e4f944  63 8c e7 10  beq      a5, a4, 0x4e4fa5c
04e4f948  63 72 f7 06  bgeu     a4, a5, 0x4e4f9ac
04e4f94c  13 07 00 03  addi     a4, zero, 0x30
04e4f950  63 8c e7 0a  beq      a5, a4, 0x4e4fa08
04e4f954  13 07 00 04  addi     a4, zero, 0x40
04e4f958  63 90 e7 06  bne      a5, a4, 0x4e4f9b8
04e4f95c  03 26 44 fa  lw       a2, -0x5c(s0)
04e4f960  13 07 0a 00  mv       a4, s4
04e4f964  93 86 99 4b  addi     a3, s3, 0x4b9
04e4f968  93 05 09 00  mv       a1, s2
04e4f96c  13 85 0a 00  mv       a0, s5
04e4f970  97 e0 ff ff  auipc    ra, 0xffffe
04e4f974  e7 80 40 7f  jalr     ra, ra, 0x7f4    # 0x4e4e164
04e4f978  1b 05 05 00  sext.w   a0, a0
04e4f97c  03 37 84 fb  ld       a4, -0x48(s0)
04e4f980  83 b7 04 d9  ld       a5, -0x270(s1)
04e4f984  63 1e f7 0e  bne      a4, a5, 0x4e4fa80
04e4f988  83 30 81 05  ld       ra, 0x58(sp)
04e4f98c  03 34 01 05  ld       s0, 0x50(sp)
04e4f990  83 34 81 04  ld       s1, 0x48(sp)
04e4f994  03 39 01 04  ld       s2, 0x40(sp)
04e4f998  83 39 81 03  ld       s3, 0x38(sp)
04e4f99c  03 3a 01 03  ld       s4, 0x30(sp)
04e4f9a0  83 3a 81 02  ld       s5, 0x28(sp)
04e4f9a4  13 01 01 06  addi     sp, sp, 0x60
04e4f9a8  67 80 00 00  ret      
04e4f9ac  13 07 00 01  addi     a4, zero, 0x10
04e4f9b0  13 05 00 00  mv       a0, zero
04e4f9b4  e3 84 e7 fc  beq      a5, a4, 0x4e4f97c
04e4f9b8  37 a9 a4 05  lui      s2, 0x5a4a
04e4f9bc  13 09 09 6c  addi     s2, s2, 0x6c0
04e4f9c0  93 07 09 85  addi     a5, s2, -0x7b0
04e4f9c4  93 05 84 fa  addi     a1, s0, -0x58
04e4f9c8  13 05 20 00  addi     a0, zero, 2
04e4f9cc  23 34 d4 fa  sd       a3, -0x58(s0)
04e4f9d0  23 38 f4 fa  sd       a5, -0x50(s0)
04e4f9d4  97 60 90 00  auipc    ra, 0x906
04e4f9d8  e7 80 80 6d  jalr     ra, ra, 0x6d8    # 0x57560ac
04e4f9dc  93 05 84 fa  addi     a1, s0, -0x58
04e4f9e0  13 05 10 00  addi     a0, zero, 1
04e4f9e4  13 09 89 86  addi     s2, s2, -0x798
04e4f9e8  23 34 24 fb  sd       s2, -0x58(s0)
04e4f9ec  97 60 90 00  auipc    ra, 0x906
04e4f9f0  e7 80 00 6c  jalr     ra, ra, 0x6c0    # 0x57560ac
04e4f9f4  97 50 7f 00  auipc    ra, 0x7f5
04e4f9f8  e7 80 40 1b  jalr     ra, ra, 0x1b4    # 0x5644ba8
04e4f9fc  73 00 10 00  ebreak   
04e4fa00  13 05 00 04  addi     a0, zero, 0x40
04e4fa04  6f f0 9f f7  j        0x4e4f97c
04e4fa08  03 26 44 fa  lw       a2, -0x5c(s0)
04e4fa0c  13 07 0a 00  mv       a4, s4
04e4fa10  93 86 99 4b  addi     a3, s3, 0x4b9
04e4fa14  93 05 09 00  mv       a1, s2
04e4fa18  13 85 0a 00  mv       a0, s5
04e4fa1c  97 d0 ff ff  auipc    ra, 0xffffd
04e4fa20  e7 80 c0 ea  jalr     ra, ra, -0x154    # 0x4e4c8c8
04e4fa24  1b 05 05 00  sext.w   a0, a0
04e4fa28  6f f0 5f f5  j        0x4e4f97c
04e4fa2c  b7 a7 a4 05  lui      a5, 0x5a4a
04e4fa30  93 87 87 ef  addi     a5, a5, -0x108
04e4fa34  93 05 84 fa  addi     a1, s0, -0x58
04e4fa38  13 05 10 00  addi     a0, zero, 1
04e4fa3c  23 34 f4 fa  sd       a5, -0x58(s0)
04e4fa40  97 60 90 00  auipc    ra, 0x906
04e4fa44  e7 80 c0 66  jalr     ra, ra, 0x66c    # 0x57560ac
04e4fa48  97 50 7f 00  auipc    ra, 0x7f5
04e4fa4c  e7 80 00 16  jalr     ra, ra, 0x160    # 0x5644ba8
04e4fa50  73 00 10 00  ebreak   
04e4fa54  13 05 d0 03  addi     a0, zero, 0x3d
04e4fa58  6f f0 5f f2  j        0x4e4f97c
04e4fa5c  03 26 44 fa  lw       a2, -0x5c(s0)
04e4fa60  13 07 0a 00  mv       a4, s4
04e4fa64  93 86 09 00  mv       a3, s3
04e4fa68  93 05 09 00  mv       a1, s2
04e4fa6c  13 85 0a 00  mv       a0, s5
04e4fa70  97 b0 ff ff  auipc    ra, 0xffffb
04e4fa74  e7 80 c0 03  jalr     ra, ra, 0x3c    # 0x4e4aaac
04e4fa78  1b 05 05 00  sext.w   a0, a0
04e4fa7c  6f f0 1f f0  j        0x4e4f97c
04e4fa80  97 70 90 00  auipc    ra, 0x907
04e5a8c4  13 01 01 eb  addi     sp, sp, -0x150
04e5a8c8  23 30 81 14  sd       s0, 0x140(sp)
04e5a8cc  23 34 31 13  sd       s3, 0x128(sp)
04e5a8d0  13 04 01 15  addi     s0, sp, 0x150
04e5a8d4  23 34 11 14  sd       ra, 0x148(sp)
04e5a8d8  23 3c 91 12  sd       s1, 0x138(sp)
04e5a8dc  23 38 21 13  sd       s2, 0x130(sp)
04e5a8e0  23 30 41 13  sd       s4, 0x120(sp)
04e5a8e4  23 3c 51 11  sd       s5, 0x118(sp)
04e5a8e8  23 38 61 11  sd       s6, 0x110(sp)
04e5a8ec  23 34 71 11  sd       s7, 0x108(sp)
04e5a8f0  23 30 81 11  sd       s8, 0x100(sp)
04e5a8f4  23 3c 91 0f  sd       s9, 0xf8(sp)
04e5a8f8  23 38 a1 0f  sd       s10, 0xf0(sp)
04e5a8fc  23 34 b1 0f  sd       s11, 0xe8(sp)
04e5a900  b7 c9 17 04  lui      s3, 0x417c
04e5a904  83 b7 09 d9  ld       a5, -0x270(s3)
04e5a908  23 26 04 f0  sw       zero, -0xf4(s0)
04e5a90c  23 34 f4 f8  sd       a5, -0x78(s0)
04e5a910  63 06 06 6c  beqz     a2, 0x4e5afdc
04e5a914  93 84 05 00  mv       s1, a1
04e5a918  93 0a 05 00  mv       s5, a0
04e5a91c  93 05 c4 f0  addi     a1, s0, -0xf4
04e5a920  13 85 04 00  mv       a0, s1
04e5a924  13 0a 06 00  mv       s4, a2
04e5a928  97 10 fb ff  auipc    ra, 0xfffb1
04e5a92c  e7 80 40 4a  jalr     ra, ra, 0x4a4    # 0x4e0bdcc
04e5a930  9b 0d 05 00  sext.w   s11, a0
04e5a934  63 98 0d 06  bnez     s11, 0x4e5a9a4
04e5a938  83 25 c4 f0  lw       a1, -0xf4(s0)
04e5a93c  93 0d 60 05  addi     s11, zero, 0x56
04e5a940  63 82 05 06  beqz     a1, 0x4e5a9a4
04e5a944  13 85 04 00  mv       a0, s1
04e5a948  97 e0 fa ff  auipc    ra, 0xfffae
04e5a94c  e7 80 40 7b  jalr     ra, ra, 0x7b4    # 0x4e090fc
04e5a950  13 75 05 0f  andi     a0, a0, 0xf0
04e5a954  93 07 00 01  addi     a5, zero, 0x10
04e5a958  63 0e f5 08  beq      a0, a5, 0x4e5a9f4
04e5a95c  b7 44 a6 05  lui      s1, 0x5a64
04e5a960  93 84 84 56  addi     s1, s1, 0x568
04e5a964  93 87 84 26  addi     a5, s1, 0x268
04e5a968  93 05 84 f6  addi     a1, s0, -0x98
04e5a96c  13 05 10 00  addi     a0, zero, 1
04e5a970  23 34 f4 f6  sd       a5, -0x98(s0)
04e5a974  97 b0 8f 00  auipc    ra, 0x8fb
04e5a978  e7 80 80 73  jalr     ra, ra, 0x738    # 0x57560ac
04e5a97c  93 05 84 f6  addi     a1, s0, -0x98
04e5a980  13 05 10 00  addi     a0, zero, 1
04e5a984  93 84 04 28  addi     s1, s1, 0x280
04e5a988  23 34 94 f6  sd       s1, -0x98(s0)
04e5a98c  97 b0 8f 00  auipc    ra, 0x8fb
04e5a990  e7 80 00 72  jalr     ra, ra, 0x720    # 0x57560ac
04e5a994  97 a0 7e 00  auipc    ra, 0x7ea
04e5a998  e7 80 40 21  jalr     ra, ra, 0x214    # 0x5644ba8
04e5a99c  73 00 10 00  ebreak   
04e5a9a0  93 0d 00 04  addi     s11, zero, 0x40
04e5a9a4  03 37 84 f8  ld       a4, -0x78(s0)
04e5a9a8  83 b7 09 d9  ld       a5, -0x270(s3)
04e5a9ac  13 85 0d 00  mv       a0, s11
04e5a9b0  63 04 f7 00  beq      a4, a5, 0x4e5a9b8
04e5a9b4  6f 10 80 28  j        0x4e5bc3c
04e5a9b8  83 30 81 14  ld       ra, 0x148(sp)
04e5a9bc  03 34 01 14  ld       s0, 0x140(sp)
04e5a9c0  83 34 81 13  ld       s1, 0x138(sp)
04e5a9c4  03 39 01 13  ld       s2, 0x130(sp)
04e5a9c8  83 39 81 12  ld       s3, 0x128(sp)
04e5a9cc  03 3a 01 12  ld       s4, 0x120(sp)
04e5a9d0  83 3a 81 11  ld       s5, 0x118(sp)
04e5a9d4  03 3b 01 11  ld       s6, 0x110(sp)
04e5a9d8  83 3b 81 10  ld       s7, 0x108(sp)
04e5a9dc  03 3c 01 10  ld       s8, 0x100(sp)
04e5a9e0  83 3c 81 0f  ld       s9, 0xf8(sp)
04e5a9e4  03 3d 01 0f  ld       s10, 0xf0(sp)
04e5a9e8  83 3d 81 0e  ld       s11, 0xe8(sp)
04e5a9ec  13 01 01 15  addi     sp, sp, 0x150
04e5a9f0  67 80 00 00  ret      
04e5a9f4  83 2c c4 f0  lw       s9, -0xf4(s0)
04e5a9f8  37 77 0a 04  lui      a4, 0x40a7
04e5a9fc  13 07 07 f5  addi     a4, a4, -0xb0
04e5aa00  93 06 00 00  mv       a3, zero
04e5aa04  13 86 0c 00  mv       a2, s9
04e5aa08  93 05 84 f1  addi     a1, s0, -0xe8
04e5aa0c  13 85 04 00  mv       a0, s1
04e5aa10  23 3c 04 f0  sd       zero, -0xe8(s0)
04e5aa14  23 30 04 f2  sd       zero, -0xe0(s0)
04e5aa18  23 3c 04 f2  sd       zero, -0xc8(s0)
04e5aa1c  23 30 04 f4  sd       zero, -0xc0(s0)
04e5aa20  23 34 04 f4  sd       zero, -0xb8(s0)
04e5aa24  23 38 04 f4  sd       zero, -0xb0(s0)
04e5aa28  23 3c 04 f4  sd       zero, -0xa8(s0)
04e5aa2c  23 20 04 f6  sw       zero, -0xa0(s0)
04e5aa30  97 e0 fa ff  auipc    ra, 0xfffae
04e5aa34  e7 80 40 63  jalr     ra, ra, 0x634    # 0x4e09064
04e5aa38  9b 0d 05 00  sext.w   s11, a0
04e5aa3c  e3 98 0d 10  bnez     s11, 0x4e5b34c
04e5aa40  83 27 c4 f1  lw       a5, -0xe4(s0)
04e5aa44  13 07 30 00  addi     a4, zero, 3
04e5aa48  e3 78 f7 36  bgeu     a4, a5, 0x4e5b5b8
04e5aa4c  b7 77 0a 04  lui      a5, 0x40a7
04e5aa50  13 87 07 e2  addi     a4, a5, -0x1e0
04e5aa54  93 06 00 00  mv       a3, zero
04e5aa58  13 86 0c 00  mv       a2, s9
04e5aa5c  93 05 84 f1  addi     a1, s0, -0xe8
04e5aa60  13 85 04 00  mv       a0, s1
04e5aa64  97 e0 fa ff  auipc    ra, 0xfffae
04e5aa68  e7 80 00 60  jalr     ra, ra, 0x600    # 0x4e09064
04e5aa6c  9b 0d 05 00  sext.w   s11, a0
04e5aa70  e3 9a 0d 3a  bnez     s11, 0x4e5b624
04e5aa74  03 26 04 f2  lw       a2, -0xe0(s0)
04e5aa78  93 07 f0 01  addi     a5, zero, 0x1f
04e5aa7c  63 ee c7 5e  bltu     a5, a2, 0x4e5b078
04e5aa80  37 77 0a 04  lui      a4, 0x40a7
04e5aa84  13 07 87 e1  addi     a4, a4, -0x1e8
04e5aa88  93 07 70 01  addi     a5, zero, 0x17
04e5aa8c  93 06 07 00  mv       a3, a4
04e5aa90  e3 f8 c7 6a  bgeu     a5, a2, 0x4e5b940
04e5aa94  83 27 44 f2  lw       a5, -0xdc(s0)
04e5aa98  e3 86 07 f0  beqz     a5, 0x4e5a9a4
04e5aa9c  37 57 17 04  lui      a4, 0x4175
04e5aaa0  13 07 07 df  addi     a4, a4, -0x210
04e5aaa4  b7 47 a6 05  lui      a5, 0x5a64
04e5aaa8  23 30 e4 ee  sd       a4, -0x120(s0)
04e5aaac  37 57 17 04  lui      a4, 0x4175
04e5aab0  93 87 87 56  addi     a5, a5, 0x568
04e5aab4  13 07 87 de  addi     a4, a4, -0x218
04e5aab8  23 3c f4 ee  sd       a5, -0x108(s0)
04e5aabc  23 38 44 ed  sd       s4, -0x130(s0)
04e5aac0  13 09 00 00  mv       s2, zero
04e5aac4  93 07 00 00  mv       a5, zero
04e5aac8  23 3c e4 ec  sd       a4, -0x128(s0)
04e5aacc  13 8a 06 00  mv       s4, a3
04e5aad0  6f 00 80 11  j        0x4e5abe8
04e5aad4  13 07 20 00  addi     a4, zero, 2
04e5aad8  63 1c eb 0e  bne      s6, a4, 0x4e5abd0
04e5aadc  37 28 00 00  lui      a6, 2
04e5aae0  33 88 0a 01  add      a6, s5, a6
04e5aae4  b7 77 0a 04  lui      a5, 0x40a7
04e5aae8  13 87 07 e2  addi     a4, a5, -0x1e0
04e5aaec  83 37 08 b8  ld       a5, -0x480(a6)
04e5aaf0  93 06 00 00  mv       a3, zero
04e5aaf4  13 86 0c 00  mv       a2, s9
04e5aaf8  23 34 f4 ee  sd       a5, -0x118(s0)
04e5aafc  83 37 88 a7  ld       a5, -0x588(a6)
04e5ab00  93 05 84 f2  addi     a1, s0, -0xd8
04e5ab04  13 85 04 00  mv       a0, s1
04e5ab08  83 3b 08 a8  ld       s7, -0x580(a6)
04e5ab0c  23 38 f4 ee  sd       a5, -0x110(s0)
04e5ab10  23 34 04 f2  sd       zero, -0xd8(s0)
04e5ab14  23 38 04 f2  sd       zero, -0xd0(s0)
04e5ab18  97 e0 fa ff  auipc    ra, 0xfffae
04e5ab1c  e7 80 c0 54  jalr     ra, ra, 0x54c    # 0x4e09064
04e5ab20  9b 0d 05 00  sext.w   s11, a0
04e5ab24  63 98 0d 5a  bnez     s11, 0x4e5b0d4
04e5ab28  13 06 80 00  addi     a2, zero, 8
04e5ab2c  93 05 00 00  mv       a1, zero
04e5ab30  13 05 04 f1  addi     a0, s0, -0xf0
04e5ab34  97 b0 7d 00  auipc    ra, 0x7db
04e5ab38  e7 80 40 64  jalr     ra, ra, 0x644    # 0x5636178
04e5ab3c  37 1b 00 00  lui      s6, 1
04e5ab40  13 05 0b 92  addi     a0, s6, -0x6e0
04e5ab44  97 b0 7d 00  auipc    ra, 0x7db
04e5ab48  e7 80 c0 9e  jalr     ra, ra, -0x614    # 0x5635530
04e5ab4c  13 0d 05 00  mv       s10, a0
04e5ab50  93 0d 10 05  addi     s11, zero, 0x51
04e5ab54  63 08 05 06  beqz     a0, 0x4e5abc4
04e5ab58  13 06 0b 92  addi     a2, s6, -0x6e0
04e5ab5c  93 05 00 00  mv       a1, zero
04e5ab60  97 b0 7d 00  auipc    ra, 0x7db
04e5ab64  e7 80 80 61  jalr     ra, ra, 0x618    # 0x5636178
04e5ab68  83 26 84 f4  lw       a3, -0xb8(s0)
04e5ab6c  13 06 30 00  addi     a2, zero, 3
04e5ab70  1b d7 86 01  srliw    a4, a3, 0x18
04e5ab74  63 7a e6 5a  bgeu     a2, a4, 0x4e5b128
04e5ab78  33 0b 6d 01  add      s6, s10, s6
04e5ab7c  23 09 0b 86  sb       zero, -0x78e(s6)
04e5ab80  03 3b 84 ef  ld       s6, -0x108(s0)
04e5ab84  93 05 84 f6  addi     a1, s0, -0x98
04e5ab88  13 05 10 00  addi     a0, zero, 1
04e5ab8c  93 07 8b f9  addi     a5, s6, -0x68
04e5ab90  23 34 f4 f6  sd       a5, -0x98(s0)
04e5ab94  97 b0 8f 00  auipc    ra, 0x8fb
04e5ab98  e7 80 80 51  jalr     ra, ra, 0x518    # 0x57560ac
04e5ab9c  93 05 84 f6  addi     a1, s0, -0x98
04e5aba0  13 05 10 00  addi     a0, zero, 1
04e5aba4  93 07 0b fb  addi     a5, s6, -0x50
04e5aba8  23 34 f4 f6  sd       a5, -0x98(s0)
04e5abac  97 b0 8f 00  auipc    ra, 0x8fb
04e5abb0  e7 80 00 50  jalr     ra, ra, 0x500    # 0x57560ac
04e5abb4  97 a0 7e 00  auipc    ra, 0x7ea
04e5abb8  e7 80 40 ff  jalr     ra, ra, -0xc    # 0x5644ba8
04e5abbc  73 00 10 00  ebreak   
04e5abc0  93 0d 00 04  addi     s11, zero, 0x40
04e5abc4  13 05 0d 00  mv       a0, s10
04e5abc8  97 a0 7d 00  auipc    ra, 0x7da
04e5abcc  e7 80 00 31  jalr     ra, ra, 0x310    # 0x5634ed8
04e5abd0  1b 09 19 00  addiw    s2, s2, 1
04e5abd4  03 27 44 f2  lw       a4, -0xdc(s0)
04e5abd8  13 79 f9 0f  andi     s2, s2, 0xff
04e5abdc  9b 07 09 00  sext.w   a5, s2
04e5abe0  e3 f2 e7 dc  bgeu     a5, a4, 0x4e5a9a4
04e5abe4  03 26 04 f2  lw       a2, -0xe0(s0)
04e5abe8  3b 06 f6 02  mulw     a2, a2, a5
04e5abec  03 28 c4 f1  lw       a6, -0xe4(s0)
04e5abf0  13 07 0a 00  mv       a4, s4
04e5abf4  93 06 00 00  mv       a3, zero
04e5abf8  3b 08 98 01  addw     a6, a6, s9
04e5abfc  93 05 84 f3  addi     a1, s0, -0xc8
04e5ac00  13 85 04 00  mv       a0, s1
04e5ac04  3b 06 c8 00  addw     a2, a6, a2
04e5ac08  97 e0 fa ff  auipc    ra, 0xfffae
04e5ac0c  e7 80 c0 45  jalr     ra, ra, 0x45c    # 0x4e09064
04e5ac10  9b 0d 05 00  sext.w   s11, a0
04e5ac14  63 96 0d 6c  bnez     s11, 0x4e5b2e0
04e5ac18  03 4b 84 f3  lbu      s6, -0xc8(s0)
04e5ac1c  13 0c 10 00  addi     s8, zero, 1
04e5ac20  e3 1a 8b eb  bne      s6, s8, 0x4e5aad4
04e5ac24  b7 27 00 00  lui      a5, 2
04e5ac28  b3 87 fa 00  add      a5, s5, a5
04e5ac2c  03 bd 07 a8  ld       s10, -0x580(a5)
04e5ac30  13 06 80 00  addi     a2, zero, 8
04e5ac34  93 05 00 00  mv       a1, zero
04e5ac38  13 05 84 f2  addi     a0, s0, -0xd8
04e5ac3c  23 38 a4 ef  sd       s10, -0x110(s0)
04e5ac40  37 1c 00 00  lui      s8, 1
04e5ac44  97 b0 7d 00  auipc    ra, 0x7db
04e5ac48  e7 80 40 53  jalr     ra, ra, 0x534    # 0x5636178
04e5ac4c  13 05 8c 92  addi     a0, s8, -0x6d8
04e5ac50  97 b0 7d 00  auipc    ra, 0x7db
04e5ac54  e7 80 00 8e  jalr     ra, ra, -0x720    # 0x5635530
04e5ac58  93 0b 05 00  mv       s7, a0
04e5ac5c  63 0e 05 66  beqz     a0, 0x4e5b2d8
04e5ac60  13 06 8c 92  addi     a2, s8, -0x6d8
04e5ac64  93 05 00 00  mv       a1, zero
04e5ac68  97 b0 7d 00  auipc    ra, 0x7db
04e5ac6c  e7 80 00 51  jalr     ra, ra, 0x510    # 0x5636178
04e5ac70  03 27 04 f5  lw       a4, -0xb0(s0)
04e5ac74  83 27 44 f5  lw       a5, -0xac(s0)
04e5ac78  b7 06 00 01  lui      a3, 0x1000
04e5ac7c  93 86 f6 ff  addi     a3, a3, -1
04e5ac80  33 f7 e6 00  and      a4, a3, a4
04e5ac84  b3 f7 f6 00  and      a5, a3, a5
04e5ac88  03 23 84 f4  lw       t1, -0xb8(s0)
04e5ac8c  83 28 c4 f4  lw       a7, -0xb4(s0)
04e5ac90  13 15 a7 02  slli     a0, a4, 0x2a
04e5ac94  93 95 a7 02  slli     a1, a5, 0x2a
04e5ac98  83 2d 44 f4  lw       s11, -0xbc(s0)
04e5ac9c  13 55 f5 43  srai     a0, a0, 0x3f
04e5aca0  93 d5 f5 43  srai     a1, a1, 0x3f
04e5aca4  1b 15 65 01  slliw    a0, a0, 0x16
04e5aca8  9b 95 65 01  slliw    a1, a1, 0x16
04e5acac  03 46 c4 f3  lbu      a2, -0xc4(s0)
04e5acb0  33 8c 8b 01  add      s8, s7, s8
04e5acb4  33 73 d3 00  and      t1, t1, a3
04e5acb8  33 67 a7 00  or       a4, a4, a0
04e5acbc  b3 e7 b7 00  or       a5, a5, a1
04e5acc0  b3 f6 d8 00  and      a3, a7, a3
04e5acc4  23 0c bc 8f  sb       s11, -0x708(s8)
04e5acc8  23 2a 6c 86  sw       t1, -0x78c(s8)
04e5accc  23 2c dc 86  sw       a3, -0x788(s8)
04e5acd0  23 20 ec 90  sw       a4, -0x700(s8)
04e5acd4  23 22 fc 90  sw       a5, -0x6fc(s8)
04e5acd8  93 05 0d 00  mv       a1, s10
04e5acdc  13 85 0a 00  mv       a0, s5
04e5ace0  97 90 6c 00  auipc    ra, 0x6c9
04e5ace4  e7 80 00 d4  jalr     ra, ra, -0x2c0    # 0x5523a20
04e5ace8  13 06 05 00  mv       a2, a0
04e5acec  e3 00 05 18  beqz     a0, 0x4e5b66c
04e5acf0  63 06 65 43  beq      a0, s6, 0x4e5b11c
04e5acf4  93 07 20 00  addi     a5, zero, 2
04e5acf8  e3 1e f5 0e  bne      a0, a5, 0x4e5b5f4
04e5acfc  83 37 04 ee  ld       a5, -0x120(s0)
04e5ad00  23 3c fc 90  sd       a5, -0x6e8(s8)
04e5ad04  b7 17 00 00  lui      a5, 1
04e5ad08  b3 87 fb 00  add      a5, s7, a5
04e5ad0c  03 a5 07 90  lw       a0, -0x700(a5)
04e5ad10  03 a7 47 87  lw       a4, -0x78c(a5)
04e5ad14  83 a6 87 87  lw       a3, -0x788(a5)
04e5ad18  83 a5 47 90  lw       a1, -0x6fc(a5)
04e5ad1c  3b 07 a7 40  subw     a4, a4, a0
04e5ad20  bb 86 a6 40  subw     a3, a3, a0
04e5ad24  3b 47 b7 02  divw     a4, a4, a1
04e5ad28  37 25 00 00  lui      a0, 2
04e5ad2c  1b 05 05 71  addiw    a0, a0, 0x710
04e5ad30  23 ae a7 8e  sw       a0, -0x704(a5)
04e5ad34  37 05 03 04  lui      a0, 0x4030
04e5ad38  1b 05 15 20  addiw    a0, a0, 0x201
04e5ad3c  23 a6 a7 90  sw       a0, -0x6f4(a5)
04e5ad40  13 05 50 60  addi     a0, zero, 0x605
04e5ad44  23 98 a7 90  sh       a0, -0x6f0(a5)
04e5ad48  13 05 70 00  addi     a0, zero, 7
04e5ad4c  a3 85 07 90  sb       zero, -0x6f5(a5)
04e5ad50  23 89 a7 90  sb       a0, -0x6ee(a5)
04e5ad54  bb c6 b6 02  divw     a3, a3, a1
04e5ad58  13 77 f7 0f  andi     a4, a4, 0xff
04e5ad5c  a3 84 e7 90  sb       a4, -0x6f7(a5)
04e5ad60  93 f6 f6 0f  andi     a3, a3, 0xff
04e5ad64  23 85 d7 90  sb       a3, -0x6f6(a5)
04e5ad68  63 f6 e6 00  bgeu     a3, a4, 0x4e5ad74
04e5ad6c  a3 84 d7 90  sb       a3, -0x6f7(a5)
04e5ad70  23 85 e7 90  sb       a4, -0x6f6(a5)
04e5ad74  b3 27 b0 00  sgtz     a5, a1
04e5ad78  9b d5 f5 01  srliw    a1, a1, 0x1f
04e5ad7c  bb 87 b7 40  subw     a5, a5, a1
04e5ad80  9b 97 87 01  slliw    a5, a5, 0x18
04e5ad84  b7 16 00 00  lui      a3, 1
04e5ad88  9b d7 87 41  sraiw    a5, a5, 0x18
04e5ad8c  b3 86 db 00  add      a3, s7, a3
04e5ad90  23 84 f6 90  sb       a5, -0x6f8(a3)
04e5ad94  e3 86 07 10  beqz     a5, 0x4e5b6a0
04e5ad98  03 cd 86 8f  lbu      s10, -0x708(a3)
04e5ad9c  e3 02 0d 16  beqz     s10, 0x4e5b700
04e5ada0  9b 05 0d 00  sext.w   a1, s10
04e5ada4  3b 07 b0 40  negw     a4, a1
04e5ada8  33 f7 e5 00  and      a4, a1, a4
04e5adac  93 77 07 0f  andi     a5, a4, 0xf0
04e5adb0  13 75 c7 0c  andi     a0, a4, 0xcc
04e5adb4  b3 37 f0 00  snez     a5, a5
04e5adb8  13 77 a7 0a  andi     a4, a4, 0xaa
04e5adbc  33 37 e0 00  snez     a4, a4
04e5adc0  93 97 27 00  slli     a5, a5, 2
04e5adc4  33 35 a0 00  snez     a0, a0
04e5adc8  b3 e7 e7 00  or       a5, a5, a4
04e5adcc  13 15 15 00  slli     a0, a0, 1
04e5add0  b3 e7 a7 00  or       a5, a5, a0
04e5add4  bb 57 fd 40  sraw     a5, s10, a5
04e5add8  1b 87 17 00  addiw    a4, a5, 1
04e5addc  b3 77 f7 00  and      a5, a4, a5
04e5ade0  9b 87 07 00  sext.w   a5, a5
04e5ade4  e3 9a 07 14  bnez     a5, 0x4e5b738
04e5ade8  9b d8 8d 00  srliw    a7, s11, 8
04e5adec  93 f8 f8 0f  andi     a7, a7, 0xff
04e5adf0  33 f7 a8 01  and      a4, a7, s10
04e5adf4  e3 18 07 1c  bnez     a4, 0x4e5b7c4
04e5adf8  03 c7 96 90  lbu      a4, -0x6f7(a3)
04e5adfc  33 cd a8 01  xor      s10, a7, s10
04e5ae00  13 4d fd ff  not      s10, s10
04e5ae04  33 f5 e8 00  and      a0, a7, a4
04e5ae08  13 7d fd 0f  andi     s10, s10, 0xff
04e5ae0c  63 9e a8 26  bne      a7, a0, 0x4e5b088
04e5ae10  1b 0d 0d 00  sext.w   s10, s10
04e5ae14  33 77 a7 01  and      a4, a4, s10
04e5ae18  63 18 07 26  bnez     a4, 0x4e5b088
04e5ae1c  03 c7 a6 90  lbu      a4, -0x6f6(a3)
04e5ae20  33 f5 e8 00  and      a0, a7, a4
04e5ae24  63 92 a8 26  bne      a7, a0, 0x4e5b088
04e5ae28  33 77 a7 01  and      a4, a4, s10
04e5ae2c  63 1e 07 24  bnez     a4, 0x4e5b088
04e5ae30  1b d7 15 00  srliw    a4, a1, 1
04e5ae34  13 77 57 05  andi     a4, a4, 0x55
04e5ae38  bb 85 e5 40  subw     a1, a1, a4
04e5ae3c  37 37 33 33  lui      a4, 0x33333
04e5ae40  1b d5 25 00  srliw    a0, a1, 2
04e5ae44  13 07 37 33  addi     a4, a4, 0x333
04e5ae48  b3 75 b7 00  and      a1, a4, a1
04e5ae4c  33 77 a7 00  and      a4, a4, a0
04e5ae50  13 0b 10 00  addi     s6, zero, 1
04e5ae54  3b 87 e5 00  addw     a4, a1, a4
04e5ae58  23 89 66 87  sb       s6, -0x78e(a3)
04e5ae5c  9b 55 47 00  srliw    a1, a4, 4
04e5ae60  b7 16 0f 0f  lui      a3, 0xf0f1
04e5ae64  3b 87 e5 00  addw     a4, a1, a4
04e5ae68  93 86 f6 f0  addi     a3, a3, -0xf1
04e5ae6c  b3 76 d7 00  and      a3, a4, a3
04e5ae70  1b 97 86 00  slliw    a4, a3, 8
04e5ae74  23 80 6b 01  sb       s6, 0(s7)
04e5ae78  3b 07 d7 00  addw     a4, a4, a3
04e5ae7c  9b 15 07 01  slliw    a1, a4, 0x10
04e5ae80  83 56 04 f4  lhu      a3, -0xc0(s0)
04e5ae84  3b 07 b7 00  addw     a4, a4, a1
04e5ae88  83 35 04 ef  ld       a1, -0x110(s0)
04e5ae8c  9b dd 8d 01  srliw    s11, s11, 0x18
04e5ae90  1b 57 87 01  srliw    a4, a4, 0x18
04e5ae94  23 8c cb 04  sb       a2, 0x58(s7)
04e5ae98  a3 8c bb 05  sb       s11, 0x59(s7)
04e5ae9c  23 ae db 04  sw       a3, 0x5c(s7)
04e5aea0  13 86 0b 00  mv       a2, s7
04e5aea4  13 85 0a 00  mv       a0, s5
04e5aea8  23 34 f4 ec  sd       a5, -0x138(s0)
04e5aeac  23 34 14 ef  sd       a7, -0x118(s0)
04e5aeb0  3b 1b eb 00  sllw     s6, s6, a4
04e5aeb4  97 10 6d 00  auipc    ra, 0x6d1
04e5aeb8  e7 80 40 a1  jalr     ra, ra, -0x5ec    # 0x552b8c8
04e5aebc  13 0c 05 00  mv       s8, a0
04e5aec0  83 38 84 ee  ld       a7, -0x118(s0)
04e5aec4  83 37 84 ec  ld       a5, -0x138(s0)
04e5aec8  e3 0e 05 50  beqz     a0, 0x4e5bbe4
04e5aecc  03 35 04 ed  ld       a0, -0x130(s0)
04e5aed0  13 06 09 00  mv       a2, s2
04e5aed4  93 05 0c 00  mv       a1, s8
04e5aed8  03 37 05 03  ld       a4, 0x30(a0)
04e5aedc  23 34 f4 ec  sd       a5, -0x138(s0)
04e5aee0  23 34 14 ef  sd       a7, -0x118(s0)
04e5aee4  e7 00 07 00  jalr     a4
04e5aee8  9b 0d 05 00  sext.w   s11, a0
04e5aeec  83 38 84 ee  ld       a7, -0x118(s0)
04e5aef0  83 37 84 ec  ld       a5, -0x138(s0)
04e5aef4  e3 9e 0d 2c  bnez     s11, 0x4e5b9d0
04e5aef8  37 17 00 00  lui      a4, 1
04e5aefc  33 07 ec 00  add      a4, s8, a4
04e5af00  03 43 97 90  lbu      t1, -0x6f7(a4)
04e5af04  93 7f fb 0f  andi     t6, s6, 0xff
04e5af08  23 34 44 ef  sd       s4, -0x118(s0)
04e5af0c  23 34 24 ed  sd       s2, -0x138(s0)
04e5af10  23 30 74 ed  sd       s7, -0x140(s0)
04e5af14  23 38 b4 eb  sd       s11, -0x150(s0)
04e5af18  13 89 0a 00  mv       s2, s5
04e5af1c  93 0d 0c 00  mv       s11, s8
04e5af20  23 3c 94 ea  sd       s1, -0x148(s0)
04e5af24  13 0f f0 0f  addi     t5, zero, 0xff
04e5af28  13 8c 08 00  mv       s8, a7
04e5af2c  93 0a 03 00  mv       s5, t1
04e5af30  93 84 07 00  mv       s1, a5
04e5af34  13 0a 07 00  mv       s4, a4
04e5af38  93 8b 0f 00  mv       s7, t6
04e5af3c  13 fb fa 0f  andi     s6, s5, 0xff
04e5af40  33 77 6c 01  and      a4, s8, s6
04e5af44  63 04 ec 0c  beq      s8, a4, 0x4e5b00c
04e5af48  e3 80 ea 17  beq      s5, t5, 0x4e5b8a8
04e5af4c  03 47 aa 90  lbu      a4, -0x6f6(s4)
04e5af50  1b 0b 1b 00  addiw    s6, s6, 1
04e5af54  13 7b fb 0f  andi     s6, s6, 0xff
04e5af58  e3 68 67 15  bltu     a4, s6, 0x4e5b8a8
04e5af5c  9b 8a 1a 00  addiw    s5, s5, 1
04e5af60  e3 9e 9b fc  bne      s7, s1, 0x4e5af3c
04e5af64  03 3b 84 ef  ld       s6, -0x108(s0)
04e5af68  93 05 84 f6  addi     a1, s0, -0x98
04e5af6c  13 05 10 00  addi     a0, zero, 1
04e5af70  13 07 8b f3  addi     a4, s6, -0xc8
04e5af74  23 38 94 ee  sd       s1, -0x110(s0)
04e5af78  23 34 e4 f6  sd       a4, -0x98(s0)
04e5af7c  03 3a 84 ee  ld       s4, -0x118(s0)
04e5af80  83 3b 04 ec  ld       s7, -0x140(s0)
04e5af84  93 0a 09 00  mv       s5, s2
04e5af88  83 34 84 eb  ld       s1, -0x148(s0)
04e5af8c  03 39 84 ec  ld       s2, -0x138(s0)
04e5af90  97 b0 8f 00  auipc    ra, 0x8fb
04e5af94  e7 80 c0 11  jalr     ra, ra, 0x11c    # 0x57560ac
04e5af98  13 8c 0d 00  mv       s8, s11
04e5af9c  93 05 84 f6  addi     a1, s0, -0x98
04e5afa0  13 05 10 00  addi     a0, zero, 1
04e5afa4  13 07 0b f5  addi     a4, s6, -0xb0
04e5afa8  23 34 e4 f6  sd       a4, -0x98(s0)
04e5afac  97 b0 8f 00  auipc    ra, 0x8fb
04e5afb0  e7 80 00 10  jalr     ra, ra, 0x100    # 0x57560ac
04e5afb4  97 a0 7e 00  auipc    ra, 0x7ea
04e5afb8  e7 80 40 bf  jalr     ra, ra, -0x40c    # 0x5644ba8
04e5afbc  73 00 10 00  ebreak   
04e5afc0  83 37 04 ef  ld       a5, -0x110(s0)
04e5afc4  93 0d 00 04  addi     s11, zero, 0x40
04e5afc8  23 20 fc 06  sw       a5, 0x60(s8)
04e5afcc  13 85 0b 00  mv       a0, s7
04e5afd0  97 a0 7d 00  auipc    ra, 0x7da
04e5afd4  e7 80 80 f0  jalr     ra, ra, -0xf8    # 0x5634ed8
04e5afd8  6f f0 9f bf  j        0x4e5abd0
04e5afdc  b7 47 a6 05  lui      a5, 0x5a64
04e5afe0  93 87 87 15  addi     a5, a5, 0x158
04e5afe4  93 05 84 f6  addi     a1, s0, -0x98
04e5afe8  13 05 10 00  addi     a0, zero, 1
04e5afec  23 34 f4 f6  sd       a5, -0x98(s0)
04e5aff0  97 b0 8f 00  auipc    ra, 0x8fb
04e5aff4  e7 80 c0 0b  jalr     ra, ra, 0xbc    # 0x57560ac
04e5aff8  97 a0 7e 00  auipc    ra, 0x7ea
04e5affc  e7 80 00 bb  jalr     ra, ra, -0x450    # 0x5644ba8
04e5b000  73 00 10 00  ebreak   
04e5b004  93 0d d0 03  addi     s11, zero, 0x3d
04e5b008  6f f0 df 99  j        0x4e5a9a4
04e5b00c  33 f7 aa 01  and      a4, s5, s10
04e5b010  1b 86 0a 00  sext.w   a2, s5
04e5b014  e3 1a 07 f2  bnez     a4, 0x4e5af48
04e5b018  83 26 4a 90  lw       a3, -0x6fc(s4)
04e5b01c  03 27 0a 90  lw       a4, -0x700(s4)
04e5b020  bb 86 c6 02  mulw     a3, a3, a2
04e5b024  bb 86 e6 00  addw     a3, a3, a4
04e5b028  e3 c6 06 4a  bltz     a3, 0x4e5bcd4
04e5b02c  23 06 64 f3  sb       s6, -0xd4(s0)
04e5b030  93 07 00 10  addi     a5, zero, 0x100
04e5b034  e3 8c f4 44  beq      s1, a5, 0x4e5bc8c
04e5b038  03 3e 0a 8f  ld       t3, -0x710(s4)
04e5b03c  83 35 04 ef  ld       a1, -0x110(s0)
04e5b040  13 07 84 f2  addi     a4, s0, -0xd8
04e5b044  13 86 0d 00  mv       a2, s11
04e5b048  13 05 09 00  mv       a0, s2
04e5b04c  e7 00 0e 00  jalr     t3
04e5b050  13 97 04 02  slli     a4, s1, 0x20
04e5b054  13 57 07 02  srli     a4, a4, 0x20
04e5b058  13 07 c7 00  addi     a4, a4, 0xc
04e5b05c  13 17 37 00  slli     a4, a4, 3
04e5b060  33 87 ed 00  add      a4, s11, a4
04e5b064  23 34 a7 00  sd       a0, 8(a4)
04e5b068  13 0f f0 0f  addi     t5, zero, 0xff
04e5b06c  e3 0c 05 3c  beqz     a0, 0x4e5bc44
04e5b070  9b 84 14 00  addiw    s1, s1, 1
04e5b074  6f f0 5f ed  j        0x4e5af48
04e5b078  b7 77 0a 04  lui      a5, 0x40a7
04e5b07c  93 87 87 e0  addi     a5, a5, -0x1f8
04e5b080  93 86 07 00  mv       a3, a5
04e5b084  6f f0 1f a1  j        0x4e5aa94
04e5b088  b7 47 a6 05  lui      a5, 0x5a64
04e5b08c  93 87 07 38  addi     a5, a5, 0x380
04e5b090  93 05 84 f6  addi     a1, s0, -0x98
04e5b094  13 05 10 00  addi     a0, zero, 1
04e5b098  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b09c  97 b0 8f 00  auipc    ra, 0x8fb
04e5b0a0  e7 80 00 01  jalr     ra, ra, 0x10    # 0x57560ac
04e5b0a4  83 37 84 ef  ld       a5, -0x108(s0)
04e5b0a8  93 05 84 f6  addi     a1, s0, -0x98
04e5b0ac  13 05 10 00  addi     a0, zero, 1
04e5b0b0  93 87 07 e3  addi     a5, a5, -0x1d0
04e5b0b4  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b0b8  97 b0 8f 00  auipc    ra, 0x8fb
04e5b0bc  e7 80 40 ff  jalr     ra, ra, -0xc    # 0x57560ac
04e5b0c0  97 a0 7e 00  auipc    ra, 0x7ea
04e5b0c4  e7 80 80 ae  jalr     ra, ra, -0x518    # 0x5644ba8
04e5b0c8  73 00 10 00  ebreak   
04e5b0cc  93 0d 00 04  addi     s11, zero, 0x40
04e5b0d0  6f f0 df ef  j        0x4e5afcc
04e5b0d4  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b0d8  93 05 84 f6  addi     a1, s0, -0x98
04e5b0dc  13 05 10 00  addi     a0, zero, 1
04e5b0e0  93 07 8b f6  addi     a5, s6, -0x98
04e5b0e4  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b0e8  97 b0 8f 00  auipc    ra, 0x8fb
04e5b0ec  e7 80 40 fc  jalr     ra, ra, -0x3c    # 0x57560ac
04e5b0f0  93 07 0b f8  addi     a5, s6, -0x80
04e5b0f4  93 05 84 f6  addi     a1, s0, -0x98
04e5b0f8  13 05 10 00  addi     a0, zero, 1
04e5b0fc  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b100  97 b0 8f 00  auipc    ra, 0x8fb
04e5b104  e7 80 c0 fa  jalr     ra, ra, -0x54    # 0x57560ac
04e5b108  97 a0 7e 00  auipc    ra, 0x7ea
04e5b10c  e7 80 00 aa  jalr     ra, ra, -0x560    # 0x5644ba8
04e5b110  73 00 10 00  ebreak   
04e5b114  13 0d 00 00  mv       s10, zero
04e5b118  6f f0 df aa  j        0x4e5abc4
04e5b11c  83 37 84 ed  ld       a5, -0x128(s0)
04e5b120  23 3c fc 90  sd       a5, -0x6e8(s8)
04e5b124  6f f0 1f be  j        0x4e5ad04
04e5b128  b7 57 17 04  lui      a5, 0x4175
04e5b12c  13 86 87 dd  addi     a2, a5, -0x228
04e5b130  33 07 e6 00  add      a4, a2, a4
04e5b134  83 45 07 00  lbu      a1, 0(a4)
04e5b138  83 27 44 f4  lw       a5, -0xbc(s0)
04e5b13c  33 0b 6d 01  add      s6, s10, s6
04e5b140  23 09 bb 86  sb       a1, -0x78e(s6)
04e5b144  23 34 f4 ec  sd       a5, -0x138(s0)
04e5b148  e3 8c 05 a2  beqz     a1, 0x4e5ab80
04e5b14c  03 26 c4 f4  lw       a2, -0xb4(s0)
04e5b150  37 07 00 01  lui      a4, 0x1000
04e5b154  13 07 f7 ff  addi     a4, a4, -1
04e5b158  b3 f6 e6 00  and      a3, a3, a4
04e5b15c  33 77 e6 00  and      a4, a2, a4
04e5b160  23 2a db 86  sw       a3, -0x78c(s6)
04e5b164  23 2c eb 86  sw       a4, -0x788(s6)
04e5b168  63 88 0b 00  beqz     s7, 0x4e5b178
04e5b16c  03 c7 4b 28  lbu      a4, 0x284(s7)
04e5b170  63 04 07 00  beqz     a4, 0x4e5b178
04e5b174  63 84 85 69  beq      a1, s8, 0x4e5b7fc
04e5b178  b7 17 00 00  lui      a5, 1
04e5b17c  b3 07 fd 00  add      a5, s10, a5
04e5b180  23 8a 07 90  sb       zero, -0x6ec(a5)
04e5b184  03 2b 04 f5  lw       s6, -0xb0(s0)
04e5b188  b7 07 00 01  lui      a5, 0x1000
04e5b18c  93 87 f7 ff  addi     a5, a5, -1
04e5b190  b3 77 fb 00  and      a5, s6, a5
04e5b194  13 97 a7 02  slli     a4, a5, 0x2a
04e5b198  13 57 f7 43  srai     a4, a4, 0x3f
04e5b19c  1b 17 67 01  slliw    a4, a4, 0x16
04e5b1a0  b7 16 00 00  lui      a3, 1
04e5b1a4  b3 06 dd 00  add      a3, s10, a3
04e5b1a8  b3 e7 e7 00  or       a5, a5, a4
04e5b1ac  23 ac f6 8e  sw       a5, -0x708(a3)
04e5b1b0  1b 5b 8b 01  srliw    s6, s6, 0x18
04e5b1b4  63 14 0b 00  bnez     s6, 0x4e5b1bc
04e5b1b8  13 0b 10 00  addi     s6, zero, 1
04e5b1bc  03 27 44 f5  lw       a4, -0xac(s0)
04e5b1c0  b7 07 00 01  lui      a5, 0x1000
04e5b1c4  93 87 f7 ff  addi     a5, a5, -1
04e5b1c8  b3 f7 e7 00  and      a5, a5, a4
04e5b1cc  13 97 a7 02  slli     a4, a5, 0x2a
04e5b1d0  13 57 f7 43  srai     a4, a4, 0x3f
04e5b1d4  1b 17 67 01  slliw    a4, a4, 0x16
04e5b1d8  b7 16 00 00  lui      a3, 1
04e5b1dc  b3 e7 e7 00  or       a5, a5, a4
04e5b1e0  b3 06 dd 00  add      a3, s10, a3
04e5b1e4  23 ae f6 8e  sw       a5, -0x704(a3)
04e5b1e8  03 27 04 f3  lw       a4, -0xd0(s0)
04e5b1ec  93 07 f0 01  addi     a5, zero, 0x1f
04e5b1f0  63 f4 e7 14  bgeu     a5, a4, 0x4e5b338
04e5b1f4  03 26 84 f5  lw       a2, -0xa8(s0)
04e5b1f8  93 05 f0 0f  addi     a1, zero, 0xff
04e5b1fc  93 77 f6 0f  andi     a5, a2, 0xff
04e5b200  63 80 b7 02  beq      a5, a1, 0x4e5b220
04e5b204  13 86 07 00  mv       a2, a5
04e5b208  93 05 00 00  mv       a1, zero
04e5b20c  13 85 04 00  mv       a0, s1
04e5b210  97 c0 00 00  auipc    ra, 0xc
04e5b214  e7 80 00 b4  jalr     ra, ra, -0x4c0    # 0x4e66d50
04e5b218  03 26 84 f5  lw       a2, -0xa8(s0)
04e5b21c  93 75 f5 0f  andi     a1, a0, 0xff
04e5b220  03 27 c4 f5  lw       a4, -0xa4(s0)
04e5b224  b7 17 00 00  lui      a5, 1
04e5b228  b3 07 fd 00  add      a5, s10, a5
04e5b22c  23 90 e7 88  sh       a4, -0x780(a5)
04e5b230  03 27 04 f6  lw       a4, -0xa0(s0)
04e5b234  1b 56 86 00  srliw    a2, a2, 8
04e5b238  23 a6 c7 90  sw       a2, -0x6f4(a5)
04e5b23c  23 91 e7 88  sh       a4, -0x77e(a5)
04e5b240  03 35 04 ef  ld       a0, -0x110(s0)
04e5b244  37 1c 00 00  lui      s8, 1
04e5b248  33 0c 8d 01  add      s8, s10, s8
04e5b24c  83 37 05 27  ld       a5, 0x270(a0)
04e5b250  e7 80 07 00  jalr     a5
04e5b254  03 46 c4 f3  lbu      a2, -0xc4(s0)
04e5b258  23 04 ac 90  sb       a0, -0x6f8(s8)
04e5b25c  93 85 0b 00  mv       a1, s7
04e5b260  13 85 0a 00  mv       a0, s5
04e5b264  97 80 6c 00  auipc    ra, 0x6c8
04e5b268  e7 80 c0 7b  jalr     ra, ra, 0x7bc    # 0x5523a20
04e5b26c  93 0d 05 00  mv       s11, a0
04e5b270  63 0e 05 44  beqz     a0, 0x4e5b6cc
04e5b274  03 47 2c 87  lbu      a4, -0x78e(s8)
04e5b278  93 06 10 00  addi     a3, zero, 1
04e5b27c  63 0c d7 10  beq      a4, a3, 0x4e5b394
04e5b280  13 06 40 00  addi     a2, zero, 4
04e5b284  63 08 c7 10  beq      a4, a2, 0x4e5b394
04e5b288  93 05 20 00  addi     a1, zero, 2
04e5b28c  63 04 b7 58  beq      a4, a1, 0x4e5b814
04e5b290  13 05 30 00  addi     a0, zero, 3
04e5b294  13 06 00 00  mv       a2, zero
04e5b298  63 0a a7 62  beq      a4, a0, 0x4e5b8cc
04e5b29c  37 17 00 00  lui      a4, 1
04e5b2a0  33 07 ed 00  add      a4, s10, a4
04e5b2a4  03 47 47 91  lbu      a4, -0x6ec(a4)
04e5b2a8  63 02 07 48  beqz     a4, 0x4e5b72c
04e5b2ac  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b2b0  93 05 84 f6  addi     a1, s0, -0x98
04e5b2b4  13 05 10 00  addi     a0, zero, 1
04e5b2b8  93 07 8b 11  addi     a5, s6, 0x118
04e5b2bc  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b2c0  97 b0 8f 00  auipc    ra, 0x8fb
04e5b2c4  e7 80 c0 de  jalr     ra, ra, -0x214    # 0x57560ac
04e5b2c8  93 05 84 f6  addi     a1, s0, -0x98
04e5b2cc  13 05 10 00  addi     a0, zero, 1
04e5b2d0  93 07 0b 13  addi     a5, s6, 0x130
04e5b2d4  6f f0 5f 8d  j        0x4e5aba8
04e5b2d8  93 0d 10 05  addi     s11, zero, 0x51
04e5b2dc  6f f0 1f cf  j        0x4e5afcc
04e5b2e0  b7 44 a6 05  lui      s1, 0x5a64
04e5b2e4  93 84 84 56  addi     s1, s1, 0x568
04e5b2e8  13 97 0d 02  slli     a4, s11, 0x20
04e5b2ec  93 87 84 cc  addi     a5, s1, -0x338
04e5b2f0  13 57 07 02  srli     a4, a4, 0x20
04e5b2f4  93 05 84 f6  addi     a1, s0, -0x98
04e5b2f8  13 05 30 00  addi     a0, zero, 3
04e5b2fc  23 38 e4 f6  sd       a4, -0x90(s0)
04e5b300  23 3c f4 f6  sd       a5, -0x88(s0)
04e5b304  23 34 24 f7  sd       s2, -0x98(s0)
04e5b308  97 b0 8f 00  auipc    ra, 0x8fb
04e5b30c  e7 80 40 da  jalr     ra, ra, -0x25c    # 0x57560ac
04e5b310  93 05 84 f6  addi     a1, s0, -0x98
04e5b314  13 05 10 00  addi     a0, zero, 1
04e5b318  93 84 04 ce  addi     s1, s1, -0x320
04e5b31c  23 34 94 f6  sd       s1, -0x98(s0)
04e5b320  97 b0 8f 00  auipc    ra, 0x8fb
04e5b324  e7 80 c0 d8  jalr     ra, ra, -0x274    # 0x57560ac
04e5b328  97 a0 7e 00  auipc    ra, 0x7ea
04e5b32c  e7 80 00 88  jalr     ra, ra, -0x780    # 0x5644ba8
04e5b330  73 00 10 00  ebreak   
04e5b334  6f f0 0f e7  j        0x4e5a9a4
04e5b338  93 07 f0 ff  addi     a5, zero, -1
04e5b33c  23 a0 06 88  sw       zero, -0x780(a3)
04e5b340  23 a6 f6 90  sw       a5, -0x6f4(a3)
04e5b344  93 05 f0 0f  addi     a1, zero, 0xff
04e5b348  6f f0 9f ef  j        0x4e5b240
04e5b34c  b7 44 a6 05  lui      s1, 0x5a64
04e5b350  93 84 84 56  addi     s1, s1, 0x568
04e5b354  93 87 84 c0  addi     a5, s1, -0x3f8
04e5b358  93 05 84 f6  addi     a1, s0, -0x98
04e5b35c  13 05 10 00  addi     a0, zero, 1
04e5b360  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b364  97 b0 8f 00  auipc    ra, 0x8fb
04e5b368  e7 80 80 d4  jalr     ra, ra, -0x2b8    # 0x57560ac
04e5b36c  93 05 84 f6  addi     a1, s0, -0x98
04e5b370  13 05 10 00  addi     a0, zero, 1
04e5b374  93 84 04 c2  addi     s1, s1, -0x3e0
04e5b378  23 34 94 f6  sd       s1, -0x98(s0)
04e5b37c  97 b0 8f 00  auipc    ra, 0x8fb
04e5b380  e7 80 00 d3  jalr     ra, ra, -0x2d0    # 0x57560ac
04e5b384  97 a0 7e 00  auipc    ra, 0x7ea
04e5b388  e7 80 40 82  jalr     ra, ra, -0x7dc    # 0x5644ba8
04e5b38c  73 00 10 00  ebreak   
04e5b390  6f f0 4f e1  j        0x4e5a9a4
04e5b394  03 b7 8b 28  ld       a4, 0x288(s7)
04e5b398  93 06 30 00  addi     a3, zero, 3
04e5b39c  03 47 87 25  lbu      a4, 0x258(a4)
04e5b3a0  63 00 d7 40  beq      a4, a3, 0x4e5b7a0
04e5b3a4  1b 87 fd ff  addiw    a4, s11, -1
04e5b3a8  13 77 f7 0f  andi     a4, a4, 0xff
04e5b3ac  93 06 20 00  addi     a3, zero, 2
04e5b3b0  63 e6 e6 5c  bltu     a3, a4, 0x4e5b97c
04e5b3b4  b7 76 0a 04  lui      a3, 0x40a7
04e5b3b8  13 17 27 00  slli     a4, a4, 2
04e5b3bc  93 86 06 d7  addi     a3, a3, -0x290
04e5b3c0  33 87 e6 00  add      a4, a3, a4
04e5b3c4  03 2c 07 00  lw       s8, 0(a4)
04e5b3c8  83 35 84 ee  ld       a1, -0x118(s0)
04e5b3cc  13 06 0c 00  mv       a2, s8
04e5b3d0  13 85 0a 00  mv       a0, s5
04e5b3d4  97 e0 62 00  auipc    ra, 0x62e
04e5b3d8  e7 80 c0 27  jalr     ra, ra, 0x27c    # 0x5489650
04e5b3dc  1b 06 05 00  sext.w   a2, a0
04e5b3e0  63 04 06 52  beqz     a2, 0x4e5b908
04e5b3e4  37 17 00 00  lui      a4, 1
04e5b3e8  33 07 ed 00  add      a4, s10, a4
04e5b3ec  83 46 27 87  lbu      a3, -0x78e(a4)
04e5b3f0  13 07 40 00  addi     a4, zero, 4
04e5b3f4  63 8e e6 44  beq      a3, a4, 0x4e5b850
04e5b3f8  37 17 00 00  lui      a4, 1
04e5b3fc  33 07 ed 00  add      a4, s10, a4
04e5b400  03 47 47 91  lbu      a4, -0x6ec(a4)
04e5b404  63 04 07 32  beqz     a4, 0x4e5b72c
04e5b408  1b 07 c6 ff  addiw    a4, a2, -4
04e5b40c  9b 05 07 00  sext.w   a1, a4
04e5b410  93 06 30 00  addi     a3, zero, 3
04e5b414  e3 ec b6 e8  bltu     a3, a1, 0x4e5b2ac
04e5b418  13 17 07 02  slli     a4, a4, 0x20
04e5b41c  b7 76 0a 04  lui      a3, 0x40a7
04e5b420  13 57 e7 01  srli     a4, a4, 0x1e
04e5b424  93 86 06 d1  addi     a3, a3, -0x2f0
04e5b428  b3 86 e6 00  add      a3, a3, a4
04e5b42c  83 a6 06 00  lw       a3, 0(a3)
04e5b430  e3 8e 06 e6  beqz     a3, 0x4e5b2ac
04e5b434  b7 75 0a 04  lui      a1, 0x40a7
04e5b438  93 85 85 d3  addi     a1, a1, -0x2c8
04e5b43c  33 87 e5 00  add      a4, a1, a4
04e5b440  83 25 07 00  lw       a1, 0(a4)
04e5b444  63 80 05 62  beqz     a1, 0x4e5ba64
04e5b448  37 1c 00 00  lui      s8, 1
04e5b44c  83 37 84 ec  ld       a5, -0x138(s0)
04e5b450  b3 08 8d 01  add      a7, s10, s8
04e5b454  37 07 00 01  lui      a4, 0x1000
04e5b458  13 07 f7 ff  addi     a4, a4, -1
04e5b45c  23 ac b8 90  sw       a1, -0x6e8(a7)
04e5b460  83 35 84 ee  ld       a1, -0x118(s0)
04e5b464  b3 f7 e7 00  and      a5, a5, a4
04e5b468  13 07 4c 90  addi     a4, s8, -0x6fc
04e5b46c  23 a8 d8 90  sw       a3, -0x6f0(a7)
04e5b470  23 a0 c8 90  sw       a2, -0x700(a7)
04e5b474  33 07 ed 00  add      a4, s10, a4
04e5b478  93 86 07 00  mv       a3, a5
04e5b47c  13 85 0a 00  mv       a0, s5
04e5b480  23 30 f4 ec  sd       a5, -0x140(s0)
04e5b484  23 38 14 ef  sd       a7, -0x110(s0)
04e5b488  97 e0 62 00  auipc    ra, 0x62e
04e5b48c  e7 80 c0 41  jalr     ra, ra, 0x41c    # 0x54898a4
04e5b490  1b 05 05 00  sext.w   a0, a0
04e5b494  63 18 05 2c  bnez     a0, 0x4e5b764
04e5b498  83 38 04 ef  ld       a7, -0x110(s0)
04e5b49c  03 a7 48 90  lw       a4, -0x6fc(a7)
04e5b4a0  63 02 07 2c  beqz     a4, 0x4e5b764
04e5b4a4  13 07 30 00  addi     a4, zero, 3
04e5b4a8  23 00 ed 00  sb       a4, 0(s10)
04e5b4ac  83 37 84 ec  ld       a5, -0x138(s0)
04e5b4b0  03 57 04 f4  lhu      a4, -0xc0(s0)
04e5b4b4  23 0c bd 05  sb       s11, 0x58(s10)
04e5b4b8  9b d7 87 01  srliw    a5, a5, 0x18
04e5b4bc  a3 0c fd 04  sb       a5, 0x59(s10)
04e5b4c0  23 2e ed 04  sw       a4, 0x5c(s10)
04e5b4c4  13 06 0d 00  mv       a2, s10
04e5b4c8  93 85 0b 00  mv       a1, s7
04e5b4cc  13 85 0a 00  mv       a0, s5
04e5b4d0  97 00 6d 00  auipc    ra, 0x6d0
04e5b4d4  e7 80 80 3f  jalr     ra, ra, 0x3f8    # 0x552b8c8
04e5b4d8  13 03 05 00  mv       t1, a0
04e5b4dc  63 0a 05 72  beqz     a0, 0x4e5bc10
04e5b4e0  03 35 04 ed  ld       a0, -0x130(s0)
04e5b4e4  93 05 03 00  mv       a1, t1
04e5b4e8  13 06 09 00  mv       a2, s2
04e5b4ec  83 37 05 03  ld       a5, 0x30(a0)
04e5b4f0  23 38 64 ee  sd       t1, -0x110(s0)
04e5b4f4  e7 80 07 00  jalr     a5
04e5b4f8  9b 0d 05 00  sext.w   s11, a0
04e5b4fc  03 33 04 ef  ld       t1, -0x110(s0)
04e5b500  63 98 0d 58  bnez     s11, 0x4e5ba90
04e5b504  b3 07 83 01  add      a5, t1, s8
04e5b508  03 a6 47 90  lw       a2, -0x6fc(a5)
04e5b50c  93 08 00 00  mv       a7, zero
04e5b510  23 38 24 ef  sd       s2, -0x110(s0)
04e5b514  23 34 b4 ed  sd       s11, -0x138(s0)
04e5b518  23 34 94 ee  sd       s1, -0x118(s0)
04e5b51c  93 0d 0b 00  mv       s11, s6
04e5b520  13 0c 00 00  mv       s8, zero
04e5b524  13 89 08 00  mv       s2, a7
04e5b528  93 04 03 00  mv       s1, t1
04e5b52c  13 8b 07 00  mv       s6, a5
04e5b530  83 25 cb 8f  lw       a1, -0x704(s6)
04e5b534  83 26 8b 8f  lw       a3, -0x708(s6)
04e5b538  03 25 4b 87  lw       a0, -0x78c(s6)
04e5b53c  33 07 bc 02  mul      a4, s8, a1
04e5b540  33 47 c7 02  div      a4, a4, a2
04e5b544  bb 86 e6 00  addw     a3, a3, a4
04e5b548  63 ec a6 04  bltu     a3, a0, 0x4e5b5a0
04e5b54c  03 27 8b 87  lw       a4, -0x788(s6)
04e5b550  63 68 d7 04  bltu     a4, a3, 0x4e5b5a0
04e5b554  63 ce 05 28  bltz     a1, 0x4e5b7f0
04e5b558  23 2a 84 f1  sw       s8, -0xec(s0)
04e5b55c  93 07 00 10  addi     a5, zero, 0x100
04e5b560  63 0c f9 5e  beq      s2, a5, 0x4e5bb58
04e5b564  03 38 0b 8f  ld       a6, -0x710(s6)
04e5b568  13 07 04 f1  addi     a4, s0, -0xf0
04e5b56c  13 86 04 00  mv       a2, s1
04e5b570  93 85 0b 00  mv       a1, s7
04e5b574  13 85 0a 00  mv       a0, s5
04e5b578  e7 00 08 00  jalr     a6
04e5b57c  13 17 09 02  slli     a4, s2, 0x20
04e5b580  13 57 07 02  srli     a4, a4, 0x20
04e5b584  13 07 c7 00  addi     a4, a4, 0xc
04e5b588  13 17 37 00  slli     a4, a4, 3
04e5b58c  33 87 e4 00  add      a4, s1, a4
04e5b590  23 34 a7 00  sd       a0, 8(a4)
04e5b594  63 00 05 56  beqz     a0, 0x4e5baf4
04e5b598  03 26 4b 90  lw       a2, -0x6fc(s6)
04e5b59c  1b 09 19 00  addiw    s2, s2, 1
04e5b5a0  63 06 cc 40  beq      s8, a2, 0x4e5b9ac
04e5b5a4  3b 07 bc 01  addw     a4, s8, s11
04e5b5a8  13 0c 07 00  mv       s8, a4
04e5b5ac  e3 72 e6 f8  bgeu     a2, a4, 0x4e5b530
04e5b5b0  1b 0c 06 00  sext.w   s8, a2
04e5b5b4  6f f0 df f7  j        0x4e5b530
04e5b5b8  b7 44 a6 05  lui      s1, 0x5a64
04e5b5bc  93 84 84 56  addi     s1, s1, 0x568
04e5b5c0  93 97 07 02  slli     a5, a5, 0x20
04e5b5c4  13 87 84 c3  addi     a4, s1, -0x3c8
04e5b5c8  93 d7 07 02  srli     a5, a5, 0x20
04e5b5cc  93 05 84 f6  addi     a1, s0, -0x98
04e5b5d0  13 05 20 00  addi     a0, zero, 2
04e5b5d4  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b5d8  23 38 e4 f6  sd       a4, -0x90(s0)
04e5b5dc  97 b0 8f 00  auipc    ra, 0x8fb
04e5b5e0  e7 80 00 ad  jalr     ra, ra, -0x530    # 0x57560ac
04e5b5e4  93 05 84 f6  addi     a1, s0, -0x98
04e5b5e8  13 05 10 00  addi     a0, zero, 1
04e5b5ec  93 84 04 c5  addi     s1, s1, -0x3b0
04e5b5f0  6f f0 8f b9  j        0x4e5a988
04e5b5f4  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b5f8  93 05 84 f6  addi     a1, s0, -0x98
04e5b5fc  13 05 20 00  addi     a0, zero, 2
04e5b600  93 07 8b d2  addi     a5, s6, -0x2d8
04e5b604  23 38 f4 f6  sd       a5, -0x90(s0)
04e5b608  23 34 c4 f6  sd       a2, -0x98(s0)
04e5b60c  97 b0 8f 00  auipc    ra, 0x8fb
04e5b610  e7 80 00 aa  jalr     ra, ra, -0x560    # 0x57560ac
04e5b614  93 05 84 f6  addi     a1, s0, -0x98
04e5b618  13 05 10 00  addi     a0, zero, 1
04e5b61c  93 07 0b d4  addi     a5, s6, -0x2c0
04e5b620  6f f0 5f a9  j        0x4e5b0b4
04e5b624  b7 44 a6 05  lui      s1, 0x5a64
04e5b628  93 84 84 56  addi     s1, s1, 0x568
04e5b62c  93 87 84 c6  addi     a5, s1, -0x398
04e5b630  93 05 84 f6  addi     a1, s0, -0x98
04e5b634  13 05 10 00  addi     a0, zero, 1
04e5b638  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b63c  97 b0 8f 00  auipc    ra, 0x8fb
04e5b640  e7 80 00 a7  jalr     ra, ra, -0x590    # 0x57560ac
04e5b644  93 05 84 f6  addi     a1, s0, -0x98
04e5b648  13 05 10 00  addi     a0, zero, 1
04e5b64c  93 84 04 c8  addi     s1, s1, -0x380
04e5b650  23 34 94 f6  sd       s1, -0x98(s0)
04e5b654  97 b0 8f 00  auipc    ra, 0x8fb
04e5b658  e7 80 80 a5  jalr     ra, ra, -0x5a8    # 0x57560ac
04e5b65c  97 90 7e 00  auipc    ra, 0x7e9
04e5b660  e7 80 c0 54  jalr     ra, ra, 0x54c    # 0x5644ba8
04e5b664  73 00 10 00  ebreak   
04e5b668  6f f0 cf b3  j        0x4e5a9a4
04e5b66c  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b670  03 47 c4 f3  lbu      a4, -0xc4(s0)
04e5b674  93 05 84 f6  addi     a1, s0, -0x98
04e5b678  93 07 8b cf  addi     a5, s6, -0x308
04e5b67c  13 05 20 00  addi     a0, zero, 2
04e5b680  23 38 f4 f6  sd       a5, -0x90(s0)
04e5b684  23 34 e4 f6  sd       a4, -0x98(s0)
04e5b688  97 b0 8f 00  auipc    ra, 0x8fb
04e5b68c  e7 80 40 a2  jalr     ra, ra, -0x5dc    # 0x57560ac
04e5b690  93 05 84 f6  addi     a1, s0, -0x98
04e5b694  13 05 10 00  addi     a0, zero, 1
04e5b698  93 07 0b d1  addi     a5, s6, -0x2f0
04e5b69c  6f f0 9f a1  j        0x4e5b0b4
04e5b6a0  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b6a4  93 05 84 f6  addi     a1, s0, -0x98
04e5b6a8  13 05 10 00  addi     a0, zero, 1
04e5b6ac  93 07 8b d5  addi     a5, s6, -0x2a8
04e5b6b0  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b6b4  97 b0 8f 00  auipc    ra, 0x8fb
04e5b6b8  e7 80 80 9f  jalr     ra, ra, -0x608    # 0x57560ac
04e5b6bc  93 05 84 f6  addi     a1, s0, -0x98
04e5b6c0  13 05 10 00  addi     a0, zero, 1
04e5b6c4  93 07 0b d7  addi     a5, s6, -0x290
04e5b6c8  6f f0 df 9e  j        0x4e5b0b4
04e5b6cc  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b6d0  03 47 c4 f3  lbu      a4, -0xc4(s0)
04e5b6d4  93 05 84 f6  addi     a1, s0, -0x98
04e5b6d8  93 07 8b fc  addi     a5, s6, -0x38
04e5b6dc  13 05 20 00  addi     a0, zero, 2
04e5b6e0  23 38 f4 f6  sd       a5, -0x90(s0)
04e5b6e4  23 34 e4 f6  sd       a4, -0x98(s0)
04e5b6e8  97 b0 8f 00  auipc    ra, 0x8fb
04e5b6ec  e7 80 40 9c  jalr     ra, ra, -0x63c    # 0x57560ac
04e5b6f0  93 05 84 f6  addi     a1, s0, -0x98
04e5b6f4  13 05 10 00  addi     a0, zero, 1
04e5b6f8  93 07 0b fe  addi     a5, s6, -0x20
04e5b6fc  6f f0 cf ca  j        0x4e5aba8
04e5b700  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b704  93 05 84 f6  addi     a1, s0, -0x98
04e5b708  13 05 10 00  addi     a0, zero, 1
04e5b70c  93 07 8b d8  addi     a5, s6, -0x278
04e5b710  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b714  97 b0 8f 00  auipc    ra, 0x8fb
04e5b718  e7 80 80 99  jalr     ra, ra, -0x668    # 0x57560ac
04e5b71c  93 05 84 f6  addi     a1, s0, -0x98
04e5b720  13 05 10 00  addi     a0, zero, 1
04e5b724  93 07 0b da  addi     a5, s6, -0x260
04e5b728  6f f0 df 98  j        0x4e5b0b4
04e5b72c  93 05 00 00  mv       a1, zero
04e5b730  93 06 00 00  mv       a3, zero
04e5b734  6f f0 5f d1  j        0x4e5b448
04e5b738  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b73c  93 05 84 f6  addi     a1, s0, -0x98
04e5b740  13 05 10 00  addi     a0, zero, 1
04e5b744  93 07 8b db  addi     a5, s6, -0x248
04e5b748  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b74c  97 b0 8f 00  auipc    ra, 0x8fb
04e5b750  e7 80 00 96  jalr     ra, ra, -0x6a0    # 0x57560ac
04e5b754  93 05 84 f6  addi     a1, s0, -0x98
04e5b758  13 05 10 00  addi     a0, zero, 1
04e5b75c  93 07 0b dd  addi     a5, s6, -0x230
04e5b760  6f f0 5f 95  j        0x4e5b0b4
04e5b764  83 37 04 ec  ld       a5, -0x140(s0)
04e5b768  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b76c  93 05 84 f6  addi     a1, s0, -0x98
04e5b770  13 97 07 02  slli     a4, a5, 0x20
04e5b774  13 57 07 02  srli     a4, a4, 0x20
04e5b778  93 07 8b 17  addi     a5, s6, 0x178
04e5b77c  13 05 20 00  addi     a0, zero, 2
04e5b780  23 38 f4 f6  sd       a5, -0x90(s0)
04e5b784  23 34 e4 f6  sd       a4, -0x98(s0)
04e5b788  97 b0 8f 00  auipc    ra, 0x8fb
04e5b78c  e7 80 40 92  jalr     ra, ra, -0x6dc    # 0x57560ac
04e5b790  93 05 84 f6  addi     a1, s0, -0x98
04e5b794  13 05 10 00  addi     a0, zero, 1
04e5b798  93 07 0b 19  addi     a5, s6, 0x190
04e5b79c  6f f0 cf c0  j        0x4e5aba8
04e5b7a0  9b 86 cd ff  addiw    a3, s11, -4
04e5b7a4  93 f6 f6 0f  andi     a3, a3, 0xff
04e5b7a8  63 62 d7 28  bltu     a4, a3, 0x4e5ba2c
04e5b7ac  37 77 0a 04  lui      a4, 0x40a7
04e5b7b0  93 96 26 00  slli     a3, a3, 2
04e5b7b4  13 07 07 d6  addi     a4, a4, -0x2a0
04e5b7b8  b3 06 d7 00  add      a3, a4, a3
04e5b7bc  03 ac 06 00  lw       s8, 0(a3)
04e5b7c0  6f f0 9f c0  j        0x4e5b3c8
04e5b7c4  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b7c8  93 05 84 f6  addi     a1, s0, -0x98
04e5b7cc  13 05 10 00  addi     a0, zero, 1
04e5b7d0  93 07 8b de  addi     a5, s6, -0x218
04e5b7d4  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b7d8  97 b0 8f 00  auipc    ra, 0x8fb
04e5b7dc  e7 80 40 8d  jalr     ra, ra, -0x72c    # 0x57560ac
04e5b7e0  93 05 84 f6  addi     a1, s0, -0x98
04e5b7e4  13 05 10 00  addi     a0, zero, 1
04e5b7e8  93 07 0b e0  addi     a5, s6, -0x200
04e5b7ec  6f f0 9f 8c  j        0x4e5b0b4
04e5b7f0  3b 06 86 41  subw     a2, a2, s8
04e5b7f4  23 2a c4 f0  sw       a2, -0xec(s0)
04e5b7f8  6f f0 5f d6  j        0x4e5b55c
04e5b7fc  9b 57 86 01  srliw    a5, a2, 0x18
04e5b800  37 17 00 00  lui      a4, 1
04e5b804  33 07 ed 00  add      a4, s10, a4
04e5b808  93 f7 17 00  andi     a5, a5, 1
04e5b80c  23 0a f7 90  sb       a5, -0x6ec(a4)
04e5b810  6f f0 5f 97  j        0x4e5b184
04e5b814  63 0a d5 1a  beq      a0, a3, 0x4e5b9c8
04e5b818  13 06 d0 00  addi     a2, zero, 0xd
04e5b81c  e3 00 e5 a8  beq      a0, a4, 0x4e5b29c
04e5b820  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b824  93 05 84 f6  addi     a1, s0, -0x98
04e5b828  13 05 20 00  addi     a0, zero, 2
04e5b82c  13 07 8b 0b  addi     a4, s6, 0xb8
04e5b830  23 34 b4 f7  sd       s11, -0x98(s0)
04e5b834  23 38 e4 f6  sd       a4, -0x90(s0)
04e5b838  97 b0 8f 00  auipc    ra, 0x8fb
04e5b83c  e7 80 40 87  jalr     ra, ra, -0x78c    # 0x57560ac
04e5b840  93 05 84 f6  addi     a1, s0, -0x98
04e5b844  13 05 10 00  addi     a0, zero, 1
04e5b848  93 07 0b 0d  addi     a5, s6, 0xd0
04e5b84c  6f f0 cf b5  j        0x4e5aba8
04e5b850  1b 06 c6 ff  addiw    a2, a2, -4
04e5b854  9b 06 06 00  sext.w   a3, a2
04e5b858  13 07 30 00  addi     a4, zero, 3
04e5b85c  63 60 d7 02  bltu     a4, a3, 0x4e5b87c
04e5b860  13 16 06 02  slli     a2, a2, 0x20
04e5b864  b7 76 0a 04  lui      a3, 0x40a7
04e5b868  13 57 e6 01  srli     a4, a2, 0x1e
04e5b86c  93 86 86 ce  addi     a3, a3, -0x318
04e5b870  33 87 e6 00  add      a4, a3, a4
04e5b874  03 26 07 00  lw       a2, 0(a4)
04e5b878  e3 10 06 b8  bnez     a2, 0x4e5b3f8
04e5b87c  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b880  93 05 84 f6  addi     a1, s0, -0x98
04e5b884  13 05 10 00  addi     a0, zero, 1
04e5b888  93 07 8b 08  addi     a5, s6, 0x88
04e5b88c  23 34 f4 f6  sd       a5, -0x98(s0)
04e5b890  97 b0 8f 00  auipc    ra, 0x8fb
04e5b894  e7 80 c0 81  jalr     ra, ra, -0x7e4    # 0x57560ac
04e5b898  93 05 84 f6  addi     a1, s0, -0x98
04e5b89c  13 05 10 00  addi     a0, zero, 1
04e5b8a0  93 07 0b 0a  addi     a5, s6, 0xa0
04e5b8a4  6f f0 4f b0  j        0x4e5aba8
04e5b8a8  13 8c 0d 00  mv       s8, s11
04e5b8ac  93 87 04 00  mv       a5, s1
04e5b8b0  93 0a 09 00  mv       s5, s2
04e5b8b4  03 3a 84 ee  ld       s4, -0x118(s0)
04e5b8b8  83 3b 04 ec  ld       s7, -0x140(s0)
04e5b8bc  83 3d 04 eb  ld       s11, -0x150(s0)
04e5b8c0  03 39 84 ec  ld       s2, -0x138(s0)
04e5b8c4  83 34 84 eb  ld       s1, -0x148(s0)
04e5b8c8  6f f0 0f f0  j        0x4e5afc8
04e5b8cc  63 88 dd 18  beq      s11, a3, 0x4e5ba5c
04e5b8d0  13 06 f0 00  addi     a2, zero, 0xf
04e5b8d4  e3 84 bd 9c  beq      s11, a1, 0x4e5b29c
04e5b8d8  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b8dc  93 05 84 f6  addi     a1, s0, -0x98
04e5b8e0  13 05 20 00  addi     a0, zero, 2
04e5b8e4  13 07 8b 0e  addi     a4, s6, 0xe8
04e5b8e8  23 34 b4 f7  sd       s11, -0x98(s0)
04e5b8ec  23 38 e4 f6  sd       a4, -0x90(s0)
04e5b8f0  97 a0 8f 00  auipc    ra, 0x8fa
04e5b8f4  e7 80 c0 7b  jalr     ra, ra, 0x7bc    # 0x57560ac
04e5b8f8  93 05 84 f6  addi     a1, s0, -0x98
04e5b8fc  13 05 10 00  addi     a0, zero, 1
04e5b900  93 07 0b 10  addi     a5, s6, 0x100
04e5b904  6f f0 4f aa  j        0x4e5aba8
04e5b908  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b90c  13 1c 0c 02  slli     s8, s8, 0x20
04e5b910  93 05 84 f6  addi     a1, s0, -0x98
04e5b914  93 07 8b 05  addi     a5, s6, 0x58
04e5b918  13 05 20 00  addi     a0, zero, 2
04e5b91c  13 5c 0c 02  srli     s8, s8, 0x20
04e5b920  23 38 f4 f6  sd       a5, -0x90(s0)
04e5b924  23 34 84 f7  sd       s8, -0x98(s0)
04e5b928  97 a0 8f 00  auipc    ra, 0x8fa
04e5b92c  e7 80 40 78  jalr     ra, ra, 0x784    # 0x57560ac
04e5b930  93 05 84 f6  addi     a1, s0, -0x98
04e5b934  13 05 10 00  addi     a0, zero, 1
04e5b938  93 07 0b 07  addi     a5, s6, 0x70
04e5b93c  6f f0 cf a6  j        0x4e5aba8
04e5b940  b7 44 a6 05  lui      s1, 0x5a64
04e5b944  93 84 84 56  addi     s1, s1, 0x568
04e5b948  13 16 06 02  slli     a2, a2, 0x20
04e5b94c  93 87 84 c9  addi     a5, s1, -0x368
04e5b950  13 56 06 02  srli     a2, a2, 0x20
04e5b954  93 05 84 f6  addi     a1, s0, -0x98
04e5b958  13 05 20 00  addi     a0, zero, 2
04e5b95c  23 34 c4 f6  sd       a2, -0x98(s0)
04e5b960  23 38 f4 f6  sd       a5, -0x90(s0)
04e5b964  97 a0 8f 00  auipc    ra, 0x8fa
04e5b968  e7 80 80 74  jalr     ra, ra, 0x748    # 0x57560ac
04e5b96c  93 05 84 f6  addi     a1, s0, -0x98
04e5b970  13 05 10 00  addi     a0, zero, 1
04e5b974  93 84 04 cb  addi     s1, s1, -0x350
04e5b978  6f f0 0f 81  j        0x4e5a988
04e5b97c  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b980  93 05 84 f6  addi     a1, s0, -0x98
04e5b984  13 05 20 00  addi     a0, zero, 2
04e5b988  13 07 8b 02  addi     a4, s6, 0x28
04e5b98c  23 34 b4 f7  sd       s11, -0x98(s0)
04e5b990  23 38 e4 f6  sd       a4, -0x90(s0)
04e5b994  97 a0 8f 00  auipc    ra, 0x8fa
04e5b998  e7 80 80 71  jalr     ra, ra, 0x718    # 0x57560ac
04e5b99c  93 05 84 f6  addi     a1, s0, -0x98
04e5b9a0  13 05 10 00  addi     a0, zero, 1
04e5b9a4  93 07 0b 04  addi     a5, s6, 0x40
04e5b9a8  6f f0 0f a0  j        0x4e5aba8
04e5b9ac  13 83 04 00  mv       t1, s1
04e5b9b0  93 08 09 00  mv       a7, s2
04e5b9b4  83 3d 84 ec  ld       s11, -0x138(s0)
04e5b9b8  03 39 04 ef  ld       s2, -0x110(s0)
04e5b9bc  83 34 84 ee  ld       s1, -0x118(s0)
04e5b9c0  23 20 13 07  sw       a7, 0x60(t1)
04e5b9c4  6f f0 0f a0  j        0x4e5abc4
04e5b9c8  13 06 c0 00  addi     a2, zero, 0xc
04e5b9cc  6f f0 1f 8d  j        0x4e5b29c
04e5b9d0  03 3b 84 ef  ld       s6, -0x108(s0)
04e5b9d4  93 96 0d 02  slli     a3, s11, 0x20
04e5b9d8  93 d6 06 02  srli     a3, a3, 0x20
04e5b9dc  13 07 8b e7  addi     a4, s6, -0x188
04e5b9e0  93 05 84 f6  addi     a1, s0, -0x98
04e5b9e4  13 05 30 00  addi     a0, zero, 3
04e5b9e8  23 38 f4 ee  sd       a5, -0x110(s0)
04e5b9ec  23 38 d4 f6  sd       a3, -0x90(s0)
04e5b9f0  23 3c e4 f6  sd       a4, -0x88(s0)
04e5b9f4  23 34 24 f7  sd       s2, -0x98(s0)
04e5b9f8  97 a0 8f 00  auipc    ra, 0x8fa
04e5b9fc  e7 80 40 6b  jalr     ra, ra, 0x6b4    # 0x57560ac
04e5ba00  13 07 0b e9  addi     a4, s6, -0x170
04e5ba04  93 05 84 f6  addi     a1, s0, -0x98
04e5ba08  13 05 10 00  addi     a0, zero, 1
04e5ba0c  23 34 e4 f6  sd       a4, -0x98(s0)
04e5ba10  97 a0 8f 00  auipc    ra, 0x8fa
04e5ba14  e7 80 c0 69  jalr     ra, ra, 0x69c    # 0x57560ac
04e5ba18  97 90 7e 00  auipc    ra, 0x7e9
04e5ba1c  e7 80 00 19  jalr     ra, ra, 0x190    # 0x5644ba8
04e5ba20  73 00 10 00  ebreak   
04e5ba24  83 37 04 ef  ld       a5, -0x110(s0)
04e5ba28  6f f0 0f da  j        0x4e5afc8
04e5ba2c  03 3b 84 ef  ld       s6, -0x108(s0)
04e5ba30  93 05 84 f6  addi     a1, s0, -0x98
04e5ba34  13 05 20 00  addi     a0, zero, 2
04e5ba38  13 07 8b ff  addi     a4, s6, -8
04e5ba3c  23 34 b4 f7  sd       s11, -0x98(s0)
04e5ba40  23 38 e4 f6  sd       a4, -0x90(s0)
04e5ba44  97 a0 8f 00  auipc    ra, 0x8fa
04e5ba48  e7 80 80 66  jalr     ra, ra, 0x668    # 0x57560ac
04e5ba4c  93 05 84 f6  addi     a1, s0, -0x98
04e5ba50  13 05 10 00  addi     a0, zero, 1
04e5ba54  93 07 0b 01  addi     a5, s6, 0x10
04e5ba58  6f f0 0f 95  j        0x4e5aba8
04e5ba5c  13 06 e0 00  addi     a2, zero, 0xe
04e5ba60  6f f0 df 83  j        0x4e5b29c
04e5ba64  03 3b 84 ef  ld       s6, -0x108(s0)
04e5ba68  93 05 84 f6  addi     a1, s0, -0x98
04e5ba6c  13 05 10 00  addi     a0, zero, 1
04e5ba70  93 07 8b 14  addi     a5, s6, 0x148
04e5ba74  23 34 f4 f6  sd       a5, -0x98(s0)
04e5ba78  97 a0 8f 00  auipc    ra, 0x8fa
04e5ba7c  e7 80 40 63  jalr     ra, ra, 0x634    # 0x57560ac
04e5ba80  93 05 84 f6  addi     a1, s0, -0x98
04e5ba84  13 05 10 00  addi     a0, zero, 1
04e5ba88  93 07 0b 16  addi     a5, s6, 0x160
04e5ba8c  6f f0 cf 91  j        0x4e5aba8
04e5ba90  03 3b 84 ef  ld       s6, -0x108(s0)
04e5ba94  13 97 0d 02  slli     a4, s11, 0x20
04e5ba98  13 57 07 02  srli     a4, a4, 0x20
04e5ba9c  93 07 8b 1d  addi     a5, s6, 0x1d8
04e5baa0  93 05 84 f6  addi     a1, s0, -0x98
04e5baa4  13 05 30 00  addi     a0, zero, 3
04e5baa8  23 38 64 ee  sd       t1, -0x110(s0)
04e5baac  23 38 e4 f6  sd       a4, -0x90(s0)
04e5bab0  23 3c f4 f6  sd       a5, -0x88(s0)
04e5bab4  23 34 24 f7  sd       s2, -0x98(s0)
04e5bab8  97 a0 8f 00  auipc    ra, 0x8fa
04e5babc  e7 80 40 5f  jalr     ra, ra, 0x5f4    # 0x57560ac
04e5bac0  93 07 0b 1f  addi     a5, s6, 0x1f0
04e5bac4  93 05 84 f6  addi     a1, s0, -0x98
04e5bac8  13 05 10 00  addi     a0, zero, 1
04e5bacc  23 34 f4 f6  sd       a5, -0x98(s0)
04e5bad0  97 a0 8f 00  auipc    ra, 0x8fa
04e5bad4  e7 80 c0 5d  jalr     ra, ra, 0x5dc    # 0x57560ac
04e5bad8  97 90 7e 00  auipc    ra, 0x7e9
04e5badc  e7 80 00 0d  jalr     ra, ra, 0xd0    # 0x5644ba8
04e5bae0  73 00 10 00  ebreak   
04e5bae4  03 33 04 ef  ld       t1, -0x110(s0)
04e5bae8  93 08 00 00  mv       a7, zero
04e5baec  23 20 13 07  sw       a7, 0x60(t1)
04e5baf0  6f f0 4f 8d  j        0x4e5abc4
04e5baf4  03 3b 84 ef  ld       s6, -0x108(s0)
04e5baf8  93 05 84 f6  addi     a1, s0, -0x98
04e5bafc  13 05 10 00  addi     a0, zero, 1
04e5bb00  93 07 8b 23  addi     a5, s6, 0x238
04e5bb04  23 30 94 ec  sd       s1, -0x140(s0)
04e5bb08  23 34 24 ed  sd       s2, -0x138(s0)
04e5bb0c  23 34 f4 f6  sd       a5, -0x98(s0)
04e5bb10  03 39 04 ef  ld       s2, -0x110(s0)
04e5bb14  83 34 84 ee  ld       s1, -0x118(s0)
04e5bb18  97 a0 8f 00  auipc    ra, 0x8fa
04e5bb1c  e7 80 40 59  jalr     ra, ra, 0x594    # 0x57560ac
04e5bb20  93 07 0b 25  addi     a5, s6, 0x250
04e5bb24  93 05 84 f6  addi     a1, s0, -0x98
04e5bb28  13 05 10 00  addi     a0, zero, 1
04e5bb2c  23 34 f4 f6  sd       a5, -0x98(s0)
04e5bb30  97 a0 8f 00  auipc    ra, 0x8fa
04e5bb34  e7 80 c0 57  jalr     ra, ra, 0x57c    # 0x57560ac
04e5bb38  97 90 7e 00  auipc    ra, 0x7e9
04e5bb3c  e7 80 00 07  jalr     ra, ra, 0x70    # 0x5644ba8
04e5bb40  73 00 10 00  ebreak   
04e5bb44  83 38 84 ec  ld       a7, -0x138(s0)
04e5bb48  03 33 04 ec  ld       t1, -0x140(s0)
04e5bb4c  93 0d 00 04  addi     s11, zero, 0x40
04e5bb50  23 20 13 07  sw       a7, 0x60(t1)
04e5bb54  6f f0 0f 87  j        0x4e5abc4
04e5bb58  83 37 04 ec  ld       a5, -0x140(s0)
04e5bb5c  37 17 00 00  lui      a4, 1
04e5bb60  33 07 ed 00  add      a4, s10, a4
04e5bb64  83 66 07 90  lwu      a3, -0x700(a4)
04e5bb68  93 97 07 02  slli     a5, a5, 0x20
04e5bb6c  93 d7 07 02  srli     a5, a5, 0x20
04e5bb70  23 34 d4 f6  sd       a3, -0x98(s0)
04e5bb74  23 38 f4 f6  sd       a5, -0x90(s0)
04e5bb78  03 3b 84 ef  ld       s6, -0x108(s0)
04e5bb7c  03 67 47 90  lwu      a4, -0x6fc(a4)
04e5bb80  93 05 84 f6  addi     a1, s0, -0x98
04e5bb84  93 07 8b 20  addi     a5, s6, 0x208
04e5bb88  13 05 40 00  addi     a0, zero, 4
04e5bb8c  23 3c e4 f6  sd       a4, -0x88(s0)
04e5bb90  23 3c 94 ea  sd       s1, -0x148(s0)
04e5bb94  23 34 24 ed  sd       s2, -0x138(s0)
04e5bb98  23 30 f4 f8  sd       a5, -0x80(s0)
04e5bb9c  03 39 04 ef  ld       s2, -0x110(s0)
04e5bba0  83 34 84 ee  ld       s1, -0x118(s0)
04e5bba4  97 a0 8f 00  auipc    ra, 0x8fa
04e5bba8  e7 80 80 50  jalr     ra, ra, 0x508    # 0x57560ac
04e5bbac  93 07 0b 22  addi     a5, s6, 0x220
04e5bbb0  93 05 84 f6  addi     a1, s0, -0x98
04e5bbb4  13 05 10 00  addi     a0, zero, 1
04e5bbb8  23 34 f4 f6  sd       a5, -0x98(s0)
04e5bbbc  97 a0 8f 00  auipc    ra, 0x8fa
04e5bbc0  e7 80 00 4f  jalr     ra, ra, 0x4f0    # 0x57560ac
04e5bbc4  97 90 7e 00  auipc    ra, 0x7e9
04e5bbc8  e7 80 40 fe  jalr     ra, ra, -0x1c    # 0x5644ba8
04e5bbcc  73 00 10 00  ebreak   
04e5bbd0  83 38 84 ec  ld       a7, -0x138(s0)
04e5bbd4  03 33 84 eb  ld       t1, -0x148(s0)
04e5bbd8  93 0d 00 04  addi     s11, zero, 0x40
04e5bbdc  23 20 13 07  sw       a7, 0x60(t1)
04e5bbe0  6f e0 5f fe  j        0x4e5abc4
04e5bbe4  03 3b 84 ef  ld       s6, -0x108(s0)
04e5bbe8  93 05 84 f6  addi     a1, s0, -0x98
04e5bbec  13 05 10 00  addi     a0, zero, 1
04e5bbf0  93 07 8b e4  addi     a5, s6, -0x1b8
04e5bbf4  23 34 f4 f6  sd       a5, -0x98(s0)
04e5bbf8  97 a0 8f 00  auipc    ra, 0x8fa
04e5bbfc  e7 80 40 4b  jalr     ra, ra, 0x4b4    # 0x57560ac
04e5bc00  93 05 84 f6  addi     a1, s0, -0x98
04e5bc04  13 05 10 00  addi     a0, zero, 1
04e5bc08  93 07 0b e6  addi     a5, s6, -0x1a0
04e5bc0c  6f f0 8f ca  j        0x4e5b0b4
04e5bc10  03 3b 84 ef  ld       s6, -0x108(s0)
04e5bc14  93 05 84 f6  addi     a1, s0, -0x98
04e5bc18  13 05 10 00  addi     a0, zero, 1
04e5bc1c  93 07 8b 1a  addi     a5, s6, 0x1a8
04e5bc20  23 34 f4 f6  sd       a5, -0x98(s0)
04e5bc24  97 a0 8f 00  auipc    ra, 0x8fa
04e5bc28  e7 80 80 48  jalr     ra, ra, 0x488    # 0x57560ac
04e5bc2c  93 05 84 f6  addi     a1, s0, -0x98
04e5bc30  13 05 10 00  addi     a0, zero, 1
04e5bc34  93 07 0b 1c  addi     a5, s6, 0x1c0
04e5bc38  6f e0 1f f7  j        0x4e5aba8
04e5bc3c  97 b0 8f 00  auipc    ra, 0x8fb
04e5bc40  e7 80 80 36  jalr     ra, ra, 0x368    # 0x5756fa4
04e5bc44  03 3b 84 ef  ld       s6, -0x108(s0)
04e5bc48  93 05 84 f6  addi     a1, s0, -0x98
04e5bc4c  13 05 10 00  addi     a0, zero, 1
04e5bc50  13 07 8b f0  addi     a4, s6, -0xf8
04e5bc54  23 38 94 ee  sd       s1, -0x110(s0)
04e5bc58  23 34 e4 f6  sd       a4, -0x98(s0)
04e5bc5c  03 3a 84 ee  ld       s4, -0x118(s0)
04e5bc60  83 3b 04 ec  ld       s7, -0x140(s0)
04e5bc64  93 0a 09 00  mv       s5, s2
04e5bc68  83 34 84 eb  ld       s1, -0x148(s0)
04e5bc6c  03 39 84 ec  ld       s2, -0x138(s0)
04e5bc70  97 a0 8f 00  auipc    ra, 0x8fa
04e5bc74  e7 80 c0 43  jalr     ra, ra, 0x43c    # 0x57560ac
04e5bc78  13 8c 0d 00  mv       s8, s11
04e5bc7c  93 05 84 f6  addi     a1, s0, -0x98
04e5bc80  13 05 10 00  addi     a0, zero, 1
04e5bc84  13 07 0b f2  addi     a4, s6, -0xe0
04e5bc88  6f f0 0f b2  j        0x4e5afa8
04e5bc8c  03 3b 84 ef  ld       s6, -0x108(s0)
0549d87c  13 01 01 fb  addi     sp, sp, -0x50
0549d880  23 30 81 04  sd       s0, 0x40(sp)
0549d884  23 3c 91 02  sd       s1, 0x38(sp)
0549d888  23 38 21 03  sd       s2, 0x30(sp)
0549d88c  23 34 31 03  sd       s3, 0x28(sp)
0549d890  23 34 11 04  sd       ra, 0x48(sp)
0549d894  23 30 41 03  sd       s4, 0x20(sp)
0549d898  13 04 01 05  addi     s0, sp, 0x50
0549d89c  b7 17 00 00  lui      a5, 1
0549d8a0  b3 87 f5 00  add      a5, a1, a5
0549d8a4  b7 c9 17 04  lui      s3, 0x417c
0549d8a8  13 09 05 00  mv       s2, a0
0549d8ac  03 b7 09 d9  ld       a4, -0x270(s3)
0549d8b0  83 45 86 02  lbu      a1, 0x28(a2)
0549d8b4  03 b5 07 98  ld       a0, -0x680(a5)
0549d8b8  93 04 06 00  mv       s1, a2
0549d8bc  23 34 e4 fc  sd       a4, -0x38(s0)
0549d8c0  23 38 04 fa  sd       zero, -0x50(s0)
0549d8c4  97 f0 fd ff  auipc    ra, 0xfffdf
0549d8c8  e7 80 40 e0  jalr     ra, ra, -0x1fc    # 0x547c6c8
0549d8cc  63 0a 05 02  beqz     a0, 0x549d900
0549d8d0  03 c7 a4 02  lbu      a4, 0x2a(s1)
0549d8d4  93 07 10 00  addi     a5, zero, 1
0549d8d8  63 e0 e7 08  bltu     a5, a4, 0x549d958
0549d8dc  83 c6 04 00  lbu      a3, 0(s1)
0549d8e0  93 07 d0 01  addi     a5, zero, 0x1d
0549d8e4  63 ea d7 32  bltu     a5, a3, 0x549dc18
0549d8e8  37 27 12 04  lui      a4, 0x4122
0549d8ec  93 97 26 00  slli     a5, a3, 2
0549d8f0  13 07 07 3d  addi     a4, a4, 0x3d0
0549d8f4  b3 87 e7 00  add      a5, a5, a4
0549d8f8  83 a7 07 00  lw       a5, 0(a5)
0549d8fc  67 80 07 00  jr       a5
0549d900  b7 d7 00 06  lui      a5, 0x600d
0549d904  93 05 84 fb  addi     a1, s0, -0x48
0549d908  13 05 10 00  addi     a0, zero, 1
0549d90c  93 87 07 a2  addi     a5, a5, -0x5e0
0549d910  23 3c f4 fa  sd       a5, -0x48(s0)
0549d914  97 80 2b 00  auipc    ra, 0x2b8
0549d918  e7 80 80 79  jalr     ra, ra, 0x798    # 0x57560ac
0549d91c  97 70 1a 00  auipc    ra, 0x1a7
0549d920  e7 80 c0 28  jalr     ra, ra, 0x28c    # 0x5644ba8
0549d924  73 00 10 00  ebreak   
0549d928  13 05 00 00  mv       a0, zero
0549d92c  03 37 84 fc  ld       a4, -0x38(s0)
0549d930  83 b7 09 d9  ld       a5, -0x270(s3)
0549d934  63 18 f7 30  bne      a4, a5, 0x549dc44
0549d938  83 30 81 04  ld       ra, 0x48(sp)
0549d93c  03 34 01 04  ld       s0, 0x40(sp)
0549d940  83 34 81 03  ld       s1, 0x38(sp)
0549d944  03 39 01 03  ld       s2, 0x30(sp)
0549d948  83 39 81 02  ld       s3, 0x28(sp)
0549d94c  03 3a 01 02  ld       s4, 0x20(sp)
0549d950  13 01 01 05  addi     sp, sp, 0x50
0549d954  67 80 00 00  ret      
0549d958  b7 d7 00 06  lui      a5, 0x600d
0549d95c  93 05 84 fb  addi     a1, s0, -0x48
0549d960  13 05 10 00  addi     a0, zero, 1
0549d964  93 87 87 a3  addi     a5, a5, -0x5c8
0549d968  6f f0 9f fa  j        0x549d910
0549d96c  93 86 04 00  mv       a3, s1
0549d970  13 06 80 33  addi     a2, zero, 0x338
0549d974  93 05 04 fb  addi     a1, s0, -0x50
0549d978  13 05 09 00  mv       a0, s2
0549d97c  97 30 04 00  auipc    ra, 0x43
0549d980  e7 80 80 93  jalr     ra, ra, -0x6c8    # 0x54e02b4
0549d984  1b 05 05 00  sext.w   a0, a0
0549d988  63 04 05 08  beqz     a0, 0x549da10
0549d98c  37 c9 00 06  lui      s2, 0x600c
0549d990  13 09 89 49  addi     s2, s2, 0x498
0549d994  13 0a 84 fb  addi     s4, s0, -0x48
0549d998  03 c7 04 00  lbu      a4, 0(s1)
0549d99c  93 07 09 5d  addi     a5, s2, 0x5d0
0549d9a0  93 05 0a 00  mv       a1, s4
0549d9a4  13 05 20 00  addi     a0, zero, 2
0549d9a8  23 3c e4 fa  sd       a4, -0x48(s0)
0549d9ac  23 30 f4 fc  sd       a5, -0x40(s0)
0549d9b0  97 80 2b 00  auipc    ra, 0x2b8
0549d9b4  e7 80 c0 6f  jalr     ra, ra, 0x6fc    # 0x57560ac
0549d9b8  93 05 0a 00  mv       a1, s4
0549d9bc  13 05 10 00  addi     a0, zero, 1
0549d9c0  13 09 89 5e  addi     s2, s2, 0x5e8
0549d9c4  23 3c 24 fb  sd       s2, -0x48(s0)
0549d9c8  97 80 2b 00  auipc    ra, 0x2b8
0549d9cc  e7 80 40 6e  jalr     ra, ra, 0x6e4    # 0x57560ac
0549d9d0  97 70 1a 00  auipc    ra, 0x1a7
0549d9d4  e7 80 80 1d  jalr     ra, ra, 0x1d8    # 0x5644ba8
0549d9d8  73 00 10 00  ebreak   
0549d9dc  03 35 04 fb  ld       a0, -0x50(s0)
0549d9e0  97 70 19 00  auipc    ra, 0x197
0549d9e4  e7 80 80 4f  jalr     ra, ra, 0x4f8    # 0x5634ed8
0549d9e8  13 05 00 00  mv       a0, zero
0549d9ec  6f f0 1f f4  j        0x549d92c
0549d9f0  93 86 04 00  mv       a3, s1
0549d9f4  13 06 80 43  addi     a2, zero, 0x438
0549d9f8  93 05 04 fb  addi     a1, s0, -0x50
0549d9fc  13 05 09 00  mv       a0, s2
0549da00  97 20 04 00  auipc    ra, 0x42
0549da04  e7 80 c0 99  jalr     ra, ra, -0x664    # 0x54df39c
0549da08  1b 05 05 00  sext.w   a0, a0
0549da0c  e3 10 05 f8  bnez     a0, 0x549d98c
0549da10  03 35 04 fb  ld       a0, -0x50(s0)
0549da14  6f f0 9f f1  j        0x549d92c
0549da18  93 86 04 00  mv       a3, s1
0549da1c  13 06 00 33  addi     a2, zero, 0x330
0549da20  93 05 04 fb  addi     a1, s0, -0x50
0549da24  13 05 09 00  mv       a0, s2
0549da28  97 00 04 00  auipc    ra, 0x40
0549da2c  e7 80 00 bf  jalr     ra, ra, -0x410    # 0x54dd618
0549da30  1b 05 05 00  sext.w   a0, a0
0549da34  6f f0 5f f5  j        0x549d988
0549da38  93 86 04 00  mv       a3, s1
0549da3c  13 06 00 35  addi     a2, zero, 0x350
0549da40  93 05 04 fb  addi     a1, s0, -0x50
0549da44  13 05 09 00  mv       a0, s2
0549da48  97 b0 03 00  auipc    ra, 0x3b
0549da4c  e7 80 40 2e  jalr     ra, ra, 0x2e4    # 0x54d8d2c
0549da50  1b 05 05 00  sext.w   a0, a0
0549da54  6f f0 5f f3  j        0x549d988
0549da58  93 86 04 00  mv       a3, s1
0549da5c  13 06 00 34  addi     a2, zero, 0x340
0549da60  93 05 04 fb  addi     a1, s0, -0x50
0549da64  13 05 09 00  mv       a0, s2
0549da68  97 e0 03 00  auipc    ra, 0x3e
0549da6c  e7 80 40 79  jalr     ra, ra, 0x794    # 0x54dc1fc
0549da70  1b 05 05 00  sext.w   a0, a0
0549da74  6f f0 5f f1  j        0x549d988
0549da78  93 86 04 00  mv       a3, s1
0549da7c  13 06 00 35  addi     a2, zero, 0x350
0549da80  93 05 04 fb  addi     a1, s0, -0x50
0549da84  13 05 09 00  mv       a0, s2
0549da88  97 d0 03 00  auipc    ra, 0x3d
0549da8c  e7 80 40 4d  jalr     ra, ra, 0x4d4    # 0x54daf5c
0549da90  1b 05 05 00  sext.w   a0, a0
0549da94  6f f0 5f ef  j        0x549d988
0549da98  93 86 04 00  mv       a3, s1
0549da9c  13 06 00 34  addi     a2, zero, 0x340
0549daa0  93 05 04 fb  addi     a1, s0, -0x50
0549daa4  13 05 09 00  mv       a0, s2
0549daa8  97 c0 03 00  auipc    ra, 0x3c
0549daac  e7 80 80 2c  jalr     ra, ra, 0x2c8    # 0x54d9d70
0549dab0  1b 05 05 00  sext.w   a0, a0
0549dab4  6f f0 5f ed  j        0x549d988
0549dab8  93 86 04 00  mv       a3, s1
0549dabc  13 06 00 35  addi     a2, zero, 0x350
0549dac0  93 05 04 fb  addi     a1, s0, -0x50
0549dac4  13 05 09 00  mv       a0, s2
0549dac8  97 90 03 00  auipc    ra, 0x39
0549dacc  e7 80 00 ad  jalr     ra, ra, -0x530    # 0x54d6598
0549dad0  1b 05 05 00  sext.w   a0, a0
0549dad4  6f f0 5f eb  j        0x549d988
0549dad8  93 86 04 00  mv       a3, s1
0549dadc  13 06 80 35  addi     a2, zero, 0x358
0549dae0  93 05 04 fb  addi     a1, s0, -0x50
0549dae4  13 05 09 00  mv       a0, s2
0549dae8  97 a0 03 00  auipc    ra, 0x3a
0549daec  e7 80 80 d2  jalr     ra, ra, -0x2d8    # 0x54d7810
0549daf0  1b 05 05 00  sext.w   a0, a0
0549daf4  6f f0 5f e9  j        0x549d988
0549daf8  93 86 04 00  mv       a3, s1
0549dafc  13 06 00 35  addi     a2, zero, 0x350
0549db00  93 05 04 fb  addi     a1, s0, -0x50
0549db04  13 05 09 00  mv       a0, s2
0549db08  97 70 03 00  auipc    ra, 0x37
0549db0c  e7 80 80 43  jalr     ra, ra, 0x438    # 0x54d4f40
0549db10  1b 05 05 00  sext.w   a0, a0
0549db14  6f f0 5f e7  j        0x549d988
0549db18  93 86 04 00  mv       a3, s1
0549db1c  13 06 80 35  addi     a2, zero, 0x358
0549db20  93 05 04 fb  addi     a1, s0, -0x50
0549db24  13 05 09 00  mv       a0, s2
0549db28  97 00 03 00  auipc    ra, 0x30
0549db2c  e7 80 c0 df  jalr     ra, ra, -0x204    # 0x54cd924
0549db30  1b 05 05 00  sext.w   a0, a0
0549db34  6f f0 5f e5  j        0x549d988
0549db38  93 86 04 00  mv       a3, s1
0549db3c  13 06 80 32  addi     a2, zero, 0x328
0549db40  93 05 04 fb  addi     a1, s0, -0x50
0549db44  13 05 09 00  mv       a0, s2
0549db48  97 e0 02 00  auipc    ra, 0x2e
0549db4c  e7 80 80 a1  jalr     ra, ra, -0x5e8    # 0x54cb560
0549db50  1b 05 05 00  sext.w   a0, a0
0549db54  6f f0 5f e3  j        0x549d988
0549db58  93 86 04 00  mv       a3, s1
0549db5c  13 06 80 3a  addi     a2, zero, 0x3a8
0549db60  93 05 04 fb  addi     a1, s0, -0x50
0549db64  13 05 09 00  mv       a0, s2
0549db68  97 10 03 00  auipc    ra, 0x31
0549db6c  e7 80 00 f4  jalr     ra, ra, -0xc0    # 0x54ceaa8
0549db70  1b 05 05 00  sext.w   a0, a0
0549db74  6f f0 5f e1  j        0x549d988
0549db78  93 86 04 00  mv       a3, s1
0549db7c  13 06 80 32  addi     a2, zero, 0x328
0549db80  93 05 04 fb  addi     a1, s0, -0x50
0549db84  13 05 09 00  mv       a0, s2
0549db88  97 00 03 00  auipc    ra, 0x30
0549db8c  e7 80 00 6a  jalr     ra, ra, 0x6a0    # 0x54ce228
0549db90  1b 05 05 00  sext.w   a0, a0
0549db94  6f f0 5f df  j        0x549d988
0549db98  93 86 04 00  mv       a3, s1
0549db9c  13 06 80 32  addi     a2, zero, 0x328
0549dba0  93 05 04 fb  addi     a1, s0, -0x50
0549dba4  13 05 09 00  mv       a0, s2
0549dba8  97 10 03 00  auipc    ra, 0x31
0549dbac  e7 80 c0 71  jalr     ra, ra, 0x71c    # 0x54cf2c4
0549dbb0  1b 05 05 00  sext.w   a0, a0
0549dbb4  6f f0 5f dd  j        0x549d988
0549dbb8  93 86 04 00  mv       a3, s1
0549dbbc  13 06 80 33  addi     a2, zero, 0x338
0549dbc0  93 05 04 fb  addi     a1, s0, -0x50
0549dbc4  13 05 09 00  mv       a0, s2
0549dbc8  97 e0 02 00  auipc    ra, 0x2e
0549dbcc  e7 80 80 f7  jalr     ra, ra, -0x88    # 0x54cbb40
0549dbd0  1b 05 05 00  sext.w   a0, a0
0549dbd4  6f f0 5f db  j        0x549d988
0549dbd8  93 86 04 00  mv       a3, s1
0549dbdc  13 06 00 34  addi     a2, zero, 0x340
0549dbe0  93 05 04 fb  addi     a1, s0, -0x50
0549dbe4  13 05 09 00  mv       a0, s2
0549dbe8  97 60 03 00  auipc    ra, 0x36
0549dbec  e7 80 80 f4  jalr     ra, ra, -0xb8    # 0x54d3b30
0549dbf0  1b 05 05 00  sext.w   a0, a0
0549dbf4  6f f0 5f d9  j        0x549d988
0549dbf8  93 86 04 00  mv       a3, s1
0549dbfc  13 06 00 49  addi     a2, zero, 0x490
0549dc00  93 05 04 fb  addi     a1, s0, -0x50
0549dc04  13 05 09 00  mv       a0, s2
0549dc08  97 50 03 00  auipc    ra, 0x35
0549dc0c  e7 80 80 34  jalr     ra, ra, 0x348    # 0x54d2f50
0549dc10  1b 05 05 00  sext.w   a0, a0
0549dc14  6f f0 5f d7  j        0x549d988
0549dc18  37 c9 00 06  lui      s2, 0x600c
0549dc1c  13 09 89 49  addi     s2, s2, 0x498
0549dc20  13 0a 84 fb  addi     s4, s0, -0x48
0549dc24  93 07 89 5b  addi     a5, s2, 0x5b8
0549dc28  93 05 0a 00  mv       a1, s4
0549dc2c  13 05 20 00  addi     a0, zero, 2
0549dc30  23 3c d4 fa  sd       a3, -0x48(s0)
0549dc34  23 30 f4 fc  sd       a5, -0x40(s0)
0549dc38  97 80 2b 00  auipc    ra, 0x2b8
0549dc3c  e7 80 40 47  jalr     ra, ra, 0x474    # 0x57560ac
0549dc40  6f f0 9f d5  j        0x549d998
0549dc44  97 90 2b 00  auipc    ra, 0x2b9
054a1e64  e7 80 40 14  jalr     ra, ra, 0x144    # 0x5756fa4
054a1e68  13 01 01 fa  addi     sp, sp, -0x60
054a1e6c  23 38 81 04  sd       s0, 0x50(sp)
054a1e70  23 30 61 03  sd       s6, 0x20(sp)
054a1e74  23 38 81 01  sd       s8, 0x10(sp)
054a1e78  23 3c 11 04  sd       ra, 0x58(sp)
054a1e7c  23 34 91 04  sd       s1, 0x48(sp)
054a1e80  23 30 21 05  sd       s2, 0x40(sp)
054a1e84  23 3c 31 03  sd       s3, 0x38(sp)
054a1e88  23 38 41 03  sd       s4, 0x30(sp)
054a1e8c  23 34 51 03  sd       s5, 0x28(sp)
054a1e90  23 3c 71 01  sd       s7, 0x18(sp)
054a1e94  13 04 01 06  addi     s0, sp, 0x60
054a1e98  37 cb 17 04  lui      s6, 0x417c
054a1e9c  03 37 0b d9  ld       a4, -0x270(s6)
054a1ea0  b7 27 00 00  lui      a5, 2
054a1ea4  b3 07 f5 00  add      a5, a0, a5
054a1ea8  23 34 e4 fa  sd       a4, -0x58(s0)
054a1eac  13 8c 66 04  addi     s8, a3, 0x46
054a1eb0  83 ba 07 ac  ld       s5, -0x540(a5)
054a1eb4  83 bb 07 b8  ld       s7, -0x480(a5)
054a1eb8  63 0a 0c 34  beqz     s8, 0x54a220c
054a1ebc  13 0a 05 00  mv       s4, a0
054a1ec0  13 89 06 00  mv       s2, a3
054a1ec4  93 84 05 00  mv       s1, a1
054a1ec8  63 8a 0a 00  beqz     s5, 0x54a1edc
054a1ecc  b7 17 00 00  lui      a5, 1
054a1ed0  b3 87 fa 00  add      a5, s5, a5
054a1ed4  83 c7 f7 c6  lbu      a5, -0x391(a5)
054a1ed8  63 96 07 00  bnez     a5, 0x54a1ee4
054a1edc  83 47 59 24  lbu      a5, 0x245(s2)
054a1ee0  63 9e 07 2e  bnez     a5, 0x54a21dc
054a1ee4  93 06 09 00  mv       a3, s2
054a1ee8  93 85 04 00  mv       a1, s1
054a1eec  13 05 0a 00  mv       a0, s4
054a1ef0  97 20 fd ff  auipc    ra, 0xfffd2
054a1ef4  e7 80 00 d9  jalr     ra, ra, -0x270    # 0x5473c80
054a1ef8  9b 09 05 00  sext.w   s3, a0
054a1efc  63 82 09 04  beqz     s3, 0x54a1f40
054a1f00  03 37 84 fa  ld       a4, -0x58(s0)
054a1f04  83 37 0b d9  ld       a5, -0x270(s6)
054a1f08  13 85 09 00  mv       a0, s3
054a1f0c  63 1c f7 44  bne      a4, a5, 0x54a2364
054a1f10  83 30 81 05  ld       ra, 0x58(sp)
054a1f14  03 34 01 05  ld       s0, 0x50(sp)
054a1f18  83 34 81 04  ld       s1, 0x48(sp)
054a1f1c  03 39 01 04  ld       s2, 0x40(sp)
054a1f20  83 39 81 03  ld       s3, 0x38(sp)
054a1f24  03 3a 01 03  ld       s4, 0x30(sp)
054a1f28  83 3a 81 02  ld       s5, 0x28(sp)
054a1f2c  03 3b 01 02  ld       s6, 0x20(sp)
054a1f30  83 3b 81 01  ld       s7, 0x18(sp)
054a1f34  03 3c 01 01  ld       s8, 0x10(sp)
054a1f38  13 01 01 06  addi     sp, sp, 0x60
054a1f3c  67 80 00 00  ret      
054a1f40  83 b4 04 00  ld       s1, 0(s1)
054a1f44  b7 c7 17 04  lui      a5, 0x417c
054a1f48  93 87 07 ad  addi     a5, a5, -0x530
054a1f4c  23 b4 f4 00  sd       a5, 8(s1)
054a1f50  b7 c7 49 05  lui      a5, 0x549c
054a1f54  93 87 47 38  addi     a5, a5, 0x384
054a1f58  23 bc f4 00  sd       a5, 0x18(s1)
054a1f5c  03 47 89 02  lbu      a4, 0x28(s2)
054a1f60  a3 84 04 02  sb       zero, 0x29(s1)
054a1f64  93 07 10 00  addi     a5, zero, 1
054a1f68  23 84 e4 02  sb       a4, 0x28(s1)
054a1f6c  03 46 a9 02  lbu      a2, 0x2a(s2)
054a1f70  13 07 e0 0f  addi     a4, zero, 0xfe
054a1f74  93 06 00 00  mv       a3, zero
054a1f78  23 85 c4 02  sb       a2, 0x2a(s1)
054a1f7c  03 45 49 24  lbu      a0, 0x244(s2)
054a1f80  13 86 04 00  mv       a2, s1
054a1f84  93 85 0b 00  mv       a1, s7
054a1f88  23 82 a4 24  sb       a0, 0x244(s1)
054a1f8c  03 48 59 24  lbu      a6, 0x245(s2)
054a1f90  13 05 0a 00  mv       a0, s4
054a1f94  a3 82 04 25  sb       a6, 0x245(s1)
054a1f98  03 48 69 24  lbu      a6, 0x246(s2)
054a1f9c  23 83 04 25  sb       a6, 0x246(s1)
054a1fa0  03 28 09 04  lw       a6, 0x40(s2)
054a1fa4  23 82 f4 04  sb       a5, 0x44(s1)
054a1fa8  a3 8a 04 1a  sb       zero, 0x1b5(s1)
054a1fac  23 a0 04 05  sw       a6, 0x40(s1)
054a1fb0  23 8a 04 1a  sb       zero, 0x1b4(s1)
054a1fb4  a3 8e 04 1e  sb       zero, 0x1fd(s1)
054a1fb8  23 8e 04 1e  sb       zero, 0x1fc(s1)
054a1fbc  23 a6 04 02  sw       zero, 0x2c(s1)
054a1fc0  a3 86 04 04  sb       zero, 0x4d(s1)
054a1fc4  23 86 f4 04  sb       a5, 0x4c(s1)
054a1fc8  83 27 09 03  lw       a5, 0x30(s2)
054a1fcc  97 a0 ff ff  auipc    ra, 0xffffa
054a1fd0  e7 80 c0 77  jalr     ra, ra, 0x77c    # 0x549c748
054a1fd4  9b 09 05 00  sext.w   s3, a0
054a1fd8  63 98 09 2a  bnez     s3, 0x54a2288
054a1fdc  a3 8e 04 0c  sb       zero, 0xdd(s1)
054a1fe0  23 8e 04 0c  sb       zero, 0xdc(s1)
054a1fe4  83 27 89 03  lw       a5, 0x38(s2)
054a1fe8  13 07 e0 0f  addi     a4, zero, 0xfe
054a1fec  93 06 20 00  addi     a3, zero, 2
054a1ff0  13 86 04 00  mv       a2, s1
054a1ff4  93 85 0b 00  mv       a1, s7
054a1ff8  13 05 0a 00  mv       a0, s4
054a1ffc  97 a0 ff ff  auipc    ra, 0xffffa
054a2000  e7 80 c0 74  jalr     ra, ra, 0x74c    # 0x549c748
054a2004  9b 09 05 00  sext.w   s3, a0
054a2008  63 96 09 2a  bnez     s3, 0x54a22b4
054a200c  a3 8a 04 08  sb       zero, 0x95(s1)
054a2010  23 8a 04 08  sb       zero, 0x94(s1)
054a2014  83 27 49 03  lw       a5, 0x34(s2)
054a2018  13 07 e0 0f  addi     a4, zero, 0xfe
054a201c  93 06 10 00  addi     a3, zero, 1
054a2020  13 86 04 00  mv       a2, s1
054a2024  93 85 0b 00  mv       a1, s7
054a2028  13 05 0a 00  mv       a0, s4
054a202c  97 a0 ff ff  auipc    ra, 0xffffa
054a2030  e7 80 c0 71  jalr     ra, ra, 0x71c    # 0x549c748
054a2034  9b 09 05 00  sext.w   s3, a0
054a2038  63 94 09 2a  bnez     s3, 0x54a22e0
054a203c  a3 82 04 12  sb       zero, 0x125(s1)
054a2040  23 82 04 12  sb       zero, 0x124(s1)
054a2044  83 27 c9 03  lw       a5, 0x3c(s2)
054a2048  63 82 07 18  beqz     a5, 0x54a21cc
054a204c  13 07 e0 0f  addi     a4, zero, 0xfe
054a2050  93 06 40 00  addi     a3, zero, 4
054a2054  13 86 04 00  mv       a2, s1
054a2058  93 85 0b 00  mv       a1, s7
054a205c  13 05 0a 00  mv       a0, s4
054a2060  97 a0 ff ff  auipc    ra, 0xffffa
054a2064  e7 80 80 6e  jalr     ra, ra, 0x6e8    # 0x549c748
054a2068  9b 09 05 00  sext.w   s3, a0
054a206c  63 90 09 2a  bnez     s3, 0x54a230c
054a2070  a3 86 04 16  sb       zero, 0x16d(s1)
054a2074  23 86 04 16  sb       zero, 0x16c(s1)
054a2078  83 27 09 04  lw       a5, 0x40(s2)
054a207c  63 8c 07 14  beqz     a5, 0x54a21d4
054a2080  13 07 e0 0f  addi     a4, zero, 0xfe
054a2084  93 06 50 00  addi     a3, zero, 5
054a2088  13 86 04 00  mv       a2, s1
054a208c  93 85 0b 00  mv       a1, s7
054a2090  13 05 0a 00  mv       a0, s4
054a2094  97 a0 ff ff  auipc    ra, 0xffffa
054a2098  e7 80 40 6b  jalr     ra, ra, 0x6b4    # 0x549c748
054a209c  9b 09 05 00  sext.w   s3, a0
054a20a0  63 9c 09 28  bnez     s3, 0x54a2338
054a20a4  83 47 69 04  lbu      a5, 0x46(s2)
054a20a8  63 8c 07 00  beqz     a5, 0x54a20c0
054a20ac  63 88 0a 18  beqz     s5, 0x54a223c
054a20b0  b7 17 00 00  lui      a5, 1
054a20b4  b3 8a fa 00  add      s5, s5, a5
054a20b8  83 c7 0a c7  lbu      a5, -0x390(s5)
054a20bc  63 80 07 18  beqz     a5, 0x54a223c
054a20c0  93 06 60 00  addi     a3, zero, 6
054a20c4  13 06 0c 00  mv       a2, s8
054a20c8  93 05 60 00  addi     a1, zero, 6
054a20cc  13 85 64 04  addi     a0, s1, 0x46
054a20d0  97 40 19 00  auipc    ra, 0x194
054a20d4  e7 80 80 c2  jalr     ra, ra, -0x3d8    # 0x5635cf8
054a20d8  b7 c7 49 05  lui      a5, 0x549c
054a20dc  93 87 47 c1  addi     a5, a5, -0x3ec
054a20e0  23 b4 f4 24  sd       a5, 0x248(s1)
054a20e4  b7 c7 49 05  lui      a5, 0x549c
054a20e8  93 87 87 ae  addi     a5, a5, -0x518
054a20ec  23 b8 f4 24  sd       a5, 0x250(s1)
054a20f0  b7 c7 49 05  lui      a5, 0x549c
054a20f4  93 87 47 b1  addi     a5, a5, -0x4ec
054a20f8  23 bc f4 24  sd       a5, 0x258(s1)
054a20fc  b7 d7 49 05  lui      a5, 0x549d
054a2100  93 87 c7 b7  addi     a5, a5, -0x484
054a2104  23 b0 f4 26  sd       a5, 0x260(s1)
054a2108  b7 d7 49 05  lui      a5, 0x549d
054a210c  93 87 87 b9  addi     a5, a5, -0x468
054a2110  23 b4 f4 26  sd       a5, 0x268(s1)
054a2114  b7 c7 49 05  lui      a5, 0x549c
054a2118  93 87 07 b3  addi     a5, a5, -0x4d0
054a211c  23 b8 f4 26  sd       a5, 0x270(s1)
054a2120  b7 c7 49 05  lui      a5, 0x549c
054a2124  93 87 87 74  addi     a5, a5, 0x748
054a2128  23 bc f4 26  sd       a5, 0x278(s1)
054a212c  b7 d7 49 05  lui      a5, 0x549d
054a2130  93 87 87 97  addi     a5, a5, -0x688
054a2134  23 b0 f4 28  sd       a5, 0x280(s1)
054a2138  b7 d7 49 05  lui      a5, 0x549d
054a213c  93 87 87 ae  addi     a5, a5, -0x518
054a2140  23 b4 f4 28  sd       a5, 0x288(s1)
054a2144  b7 c7 49 05  lui      a5, 0x549c
054a2148  93 87 87 d3  addi     a5, a5, -0x2c8
054a214c  23 b8 f4 28  sd       a5, 0x290(s1)
054a2150  b7 c7 49 05  lui      a5, 0x549c
054a2154  93 87 47 cc  addi     a5, a5, -0x33c
054a2158  23 bc f4 28  sd       a5, 0x298(s1)
054a215c  b7 c7 49 05  lui      a5, 0x549c
054a2160  93 87 07 c5  addi     a5, a5, -0x3b0
054a2164  23 b0 f4 2a  sd       a5, 0x2a0(s1)
054a2168  b7 c7 49 05  lui      a5, 0x549c
054a216c  93 87 c7 5d  addi     a5, a5, 0x5dc
054a2170  23 b4 f4 2a  sd       a5, 0x2a8(s1)
054a2174  b7 c7 49 05  lui      a5, 0x549c
054a2178  93 87 07 b7  addi     a5, a5, -0x490
054a217c  23 b8 f4 2a  sd       a5, 0x2b0(s1)
054a2180  b7 d7 49 05  lui      a5, 0x549d
054a2184  93 87 07 b6  addi     a5, a5, -0x4a0
054a2188  23 bc f4 2a  sd       a5, 0x2b8(s1)
054a218c  b7 c7 49 05  lui      a5, 0x549c
054a2190  93 87 c7 da  addi     a5, a5, -0x254
054a2194  23 b0 f4 2c  sd       a5, 0x2c0(s1)
054a2198  b7 c7 49 05  lui      a5, 0x549c
054a219c  93 87 47 f5  addi     a5, a5, -0xac
054a21a0  23 b4 f4 2c  sd       a5, 0x2c8(s1)
054a21a4  b7 c7 49 05  lui      a5, 0x549c
054a21a8  93 87 07 c3  addi     a5, a5, -0x3d0
054a21ac  23 b8 f4 2c  sd       a5, 0x2d0(s1)
054a21b0  b7 c7 49 05  lui      a5, 0x549c
054a21b4  93 87 87 b9  addi     a5, a5, -0x468
054a21b8  23 bc f4 2c  sd       a5, 0x2d8(s1)
054a21bc  b7 c7 49 05  lui      a5, 0x549c
054a21c0  93 87 c7 bb  addi     a5, a5, -0x444
054a21c4  23 b0 f4 2e  sd       a5, 0x2e0(s1)
054a21c8  6f f0 9f d3  j        0x54a1f00
054a21cc  93 07 f0 ff  addi     a5, zero, -1
054a21d0  6f f0 df e7  j        0x54a204c
054a21d4  93 07 f0 ff  addi     a5, zero, -1
054a21d8  6f f0 9f ea  j        0x54a2080
054a21dc  b7 d7 00 06  lui      a5, 0x600d
054a21e0  93 87 87 72  addi     a5, a5, 0x728
054a21e4  93 05 04 fa  addi     a1, s0, -0x60
054a21e8  13 05 10 00  addi     a0, zero, 1
054a21ec  23 30 f4 fa  sd       a5, -0x60(s0)
054a21f0  97 40 2b 00  auipc    ra, 0x2b4
054a21f4  e7 80 c0 eb  jalr     ra, ra, -0x144    # 0x57560ac
054a21f8  97 30 1a 00  auipc    ra, 0x1a3
054a21fc  e7 80 00 9b  jalr     ra, ra, -0x650    # 0x5644ba8
054a2200  73 00 10 00  ebreak   
054a2204  93 09 00 04  addi     s3, zero, 0x40
054a2208  6f f0 9f cf  j        0x54a1f00
054a220c  b7 d7 00 06  lui      a5, 0x600d
054a2210  93 87 07 71  addi     a5, a5, 0x710
054a2214  93 05 04 fa  addi     a1, s0, -0x60
054a2218  13 05 10 00  addi     a0, zero, 1
054a221c  23 30 f4 fa  sd       a5, -0x60(s0)
054a2220  97 40 2b 00  auipc    ra, 0x2b4
054a2224  e7 80 c0 e8  jalr     ra, ra, -0x174    # 0x57560ac
054a2228  97 30 1a 00  auipc    ra, 0x1a3
054a222c  e7 80 00 98  jalr     ra, ra, -0x680    # 0x5644ba8
054a2230  73 00 10 00  ebreak   
054a2234  93 09 d0 03  addi     s3, zero, 0x3d
054a2238  6f f0 9f cc  j        0x54a1f00
054a223c  b7 d4 00 06  lui      s1, 0x600d
054a2240  93 84 84 49  addi     s1, s1, 0x498
054a2244  93 87 04 32  addi     a5, s1, 0x320
054a2248  93 05 04 fa  addi     a1, s0, -0x60
054a224c  13 05 10 00  addi     a0, zero, 1
054a2250  23 30 f4 fa  sd       a5, -0x60(s0)
054a2254  97 40 2b 00  auipc    ra, 0x2b4
054a2258  e7 80 80 e5  jalr     ra, ra, -0x1a8    # 0x57560ac
054a225c  93 05 04 fa  addi     a1, s0, -0x60
054a2260  13 05 10 00  addi     a0, zero, 1
054a2264  93 84 84 33  addi     s1, s1, 0x338
054a2268  23 30 94 fa  sd       s1, -0x60(s0)
054a226c  97 40 2b 00  auipc    ra, 0x2b4
054a2270  e7 80 00 e4  jalr     ra, ra, -0x1c0    # 0x57560ac
054a2274  97 30 1a 00  auipc    ra, 0x1a3
054a2278  e7 80 40 93  jalr     ra, ra, -0x6cc    # 0x5644ba8
054a227c  73 00 10 00  ebreak   
054a2280  93 09 60 05  addi     s3, zero, 0x56
054a2284  6f f0 df c7  j        0x54a1f00
054a2288  b7 d7 00 06  lui      a5, 0x600d
054a228c  93 87 07 74  addi     a5, a5, 0x740
054a2290  93 05 04 fa  addi     a1, s0, -0x60
054a2294  13 05 10 00  addi     a0, zero, 1
054a2298  23 30 f4 fa  sd       a5, -0x60(s0)
054a229c  97 40 2b 00  auipc    ra, 0x2b4
054a22a0  e7 80 00 e1  jalr     ra, ra, -0x1f0    # 0x57560ac
054a22a4  97 30 1a 00  auipc    ra, 0x1a3
054a22a8  e7 80 40 90  jalr     ra, ra, -0x6fc    # 0x5644ba8
054a22ac  73 00 10 00  ebreak   
054a22b0  6f f0 1f c5  j        0x54a1f00
054a22b4  b7 d7 00 06  lui      a5, 0x600d
054a22b8  93 87 87 75  addi     a5, a5, 0x758
054a22bc  93 05 04 fa  addi     a1, s0, -0x60
054a22c0  13 05 10 00  addi     a0, zero, 1
054a22c4  23 30 f4 fa  sd       a5, -0x60(s0)
054a22c8  97 40 2b 00  auipc    ra, 0x2b4
054a22cc  e7 80 40 de  jalr     ra, ra, -0x21c    # 0x57560ac
054a22d0  97 30 1a 00  auipc    ra, 0x1a3
054a22d4  e7 80 80 8d  jalr     ra, ra, -0x728    # 0x5644ba8
054a22d8  73 00 10 00  ebreak   
054a22dc  6f f0 5f c2  j        0x54a1f00
054a22e0  b7 d7 00 06  lui      a5, 0x600d
054a22e4  93 87 07 77  addi     a5, a5, 0x770
054a22e8  93 05 04 fa  addi     a1, s0, -0x60
054a22ec  13 05 10 00  addi     a0, zero, 1
054a22f0  23 30 f4 fa  sd       a5, -0x60(s0)
054a22f4  97 40 2b 00  auipc    ra, 0x2b4
054a22f8  e7 80 80 db  jalr     ra, ra, -0x248    # 0x57560ac
054a22fc  97 30 1a 00  auipc    ra, 0x1a3
054a2300  e7 80 c0 8a  jalr     ra, ra, -0x754    # 0x5644ba8
054a2304  73 00 10 00  ebreak   
054a2308  6f f0 9f bf  j        0x54a1f00
054a230c  b7 d7 00 06  lui      a5, 0x600d
054a2310  93 87 87 78  addi     a5, a5, 0x788
054a2314  93 05 04 fa  addi     a1, s0, -0x60
054a2318  13 05 10 00  addi     a0, zero, 1
054a231c  23 30 f4 fa  sd       a5, -0x60(s0)
054a2320  97 40 2b 00  auipc    ra, 0x2b4
054a2324  e7 80 c0 d8  jalr     ra, ra, -0x274    # 0x57560ac
054a2328  97 30 1a 00  auipc    ra, 0x1a3
054a232c  e7 80 00 88  jalr     ra, ra, -0x780    # 0x5644ba8
054a2330  73 00 10 00  ebreak   
054a2334  6f f0 df bc  j        0x54a1f00
054a2338  b7 d7 00 06  lui      a5, 0x600d
054a233c  93 87 07 7a  addi     a5, a5, 0x7a0
054a2340  93 05 04 fa  addi     a1, s0, -0x60
054a2344  13 05 10 00  addi     a0, zero, 1
054a2348  23 30 f4 fa  sd       a5, -0x60(s0)
054a234c  97 40 2b 00  auipc    ra, 0x2b4
054a2560  23 34 31 03  sd       s3, 0x28(sp)
054a2564  23 3c 51 01  sd       s5, 0x18(sp)
054a2568  23 38 61 01  sd       s6, 0x10(sp)
054a256c  13 04 01 05  addi     s0, sp, 0x50
054a2570  23 34 11 04  sd       ra, 0x48(sp)
054a2574  23 3c 91 02  sd       s1, 0x38(sp)
054a2578  23 30 41 03  sd       s4, 0x20(sp)
054a257c  37 cb 17 04  lui      s6, 0x417c
054a2580  83 37 0b d9  ld       a5, -0x270(s6)
054a2584  93 8a 05 00  mv       s5, a1
054a2588  93 09 05 00  mv       s3, a0
054a258c  23 3c f4 fa  sd       a5, -0x48(s0)
054a2590  13 09 06 00  mv       s2, a2
054a2594  63 8c 05 1c  beqz     a1, 0x54a276c
054a2598  13 85 05 00  mv       a0, a1
054a259c  97 10 fd ff  auipc    ra, 0xfffd1
054a25a0  e7 80 40 6a  jalr     ra, ra, 0x6a4    # 0x5473c40
054a25a4  93 04 05 00  mv       s1, a0
054a25a8  63 0a 05 1e  beqz     a0, 0x54a279c
054a25ac  b7 27 00 00  lui      a5, 2
054a25b0  b3 87 f9 00  add      a5, s3, a5
054a25b4  03 ba 07 b8  ld       s4, -0x480(a5)
054a25b8  63 02 09 18  beqz     s2, 0x54a273c
054a25bc  93 85 0a 00  mv       a1, s5
054a25c0  13 06 09 00  mv       a2, s2
054a25c4  13 85 09 00  mv       a0, s3
054a25c8  97 10 fd ff  auipc    ra, 0xfffd1
054a25cc  e7 80 80 1e  jalr     ra, ra, 0x1e8    # 0x54737b0
054a25d0  9b 0a 05 00  sext.w   s5, a0
054a25d4  63 98 0a 12  bnez     s5, 0x54a2704
054a25d8  83 c7 84 02  lbu      a5, 0x28(s1)
054a25dc  93 06 00 00  mv       a3, zero
054a25e0  13 86 04 00  mv       a2, s1
054a25e4  23 02 f9 00  sb       a5, 4(s2)
054a25e8  83 c7 a4 02  lbu      a5, 0x2a(s1)
054a25ec  93 05 0a 00  mv       a1, s4
054a25f0  13 85 09 00  mv       a0, s3
054a25f4  23 03 f9 00  sb       a5, 6(s2)
054a25f8  83 c7 94 02  lbu      a5, 0x29(s1)
054a25fc  a3 02 f9 00  sb       a5, 5(s2)
054a2600  83 b7 84 28  ld       a5, 0x288(s1)
054a2604  e7 80 07 00  jalr     a5
054a2608  83 a7 c4 02  lw       a5, 0x2c(s1)
054a260c  13 07 00 00  mv       a4, zero
054a2610  3b 05 f5 00  addw     a0, a0, a5
054a2614  63 52 a0 02  blez     a0, 0x54a2638
054a2618  83 b7 84 28  ld       a5, 0x288(s1)
054a261c  93 06 00 00  mv       a3, zero
054a2620  13 86 04 00  mv       a2, s1
054a2624  93 05 0a 00  mv       a1, s4
054a2628  13 85 09 00  mv       a0, s3
054a262c  e7 80 07 00  jalr     a5
054a2630  03 a7 c4 02  lw       a4, 0x2c(s1)
054a2634  3b 07 e5 00  addw     a4, a0, a4
054a2638  23 26 e9 00  sw       a4, 0xc(s2)
054a263c  83 b7 84 28  ld       a5, 0x288(s1)
054a2640  93 06 20 00  addi     a3, zero, 2
054a2644  13 86 04 00  mv       a2, s1
054a2648  93 05 0a 00  mv       a1, s4
054a264c  13 85 09 00  mv       a0, s3
054a2650  e7 80 07 00  jalr     a5
054a2654  83 a7 c4 02  lw       a5, 0x2c(s1)
054a2658  13 07 00 00  mv       a4, zero
054a265c  3b 05 f5 00  addw     a0, a0, a5
054a2660  63 52 a0 02  blez     a0, 0x54a2684
054a2664  83 b7 84 28  ld       a5, 0x288(s1)
054a2668  93 06 20 00  addi     a3, zero, 2
054a266c  13 86 04 00  mv       a2, s1
054a2670  93 05 0a 00  mv       a1, s4
054a2674  13 85 09 00  mv       a0, s3
054a2678  e7 80 07 00  jalr     a5
054a267c  03 a7 c4 02  lw       a4, 0x2c(s1)
054a2680  3b 07 e5 00  addw     a4, a0, a4
054a2684  23 28 e9 00  sw       a4, 0x10(s2)
054a2688  83 b7 84 28  ld       a5, 0x288(s1)
054a268c  93 06 30 00  addi     a3, zero, 3
054a2690  13 86 04 00  mv       a2, s1
054a2694  93 05 0a 00  mv       a1, s4
054a2698  13 85 09 00  mv       a0, s3
054a269c  e7 80 07 00  jalr     a5
054a26a0  83 a7 c4 02  lw       a5, 0x2c(s1)
054a26a4  13 07 00 00  mv       a4, zero
054a26a8  3b 05 f5 00  addw     a0, a0, a5
054a26ac  63 52 a0 02  blez     a0, 0x54a26d0
054a26b0  83 b7 84 28  ld       a5, 0x288(s1)
054a26b4  93 06 30 00  addi     a3, zero, 3
054a26b8  13 86 04 00  mv       a2, s1
054a26bc  93 05 0a 00  mv       a1, s4
054a26c0  13 85 09 00  mv       a0, s3
054a26c4  e7 80 07 00  jalr     a5
054a26c8  03 a7 c4 02  lw       a4, 0x2c(s1)
054a26cc  3b 07 e5 00  addw     a4, a0, a4
054a26d0  23 24 e9 00  sw       a4, 8(s2)
054a26d4  93 06 60 00  addi     a3, zero, 6
054a26d8  13 86 64 04  addi     a2, s1, 0x46
054a26dc  93 05 60 00  addi     a1, zero, 6
054a26e0  13 05 49 01  addi     a0, s2, 0x14
054a26e4  97 30 19 00  auipc    ra, 0x193
054a26e8  e7 80 40 61  jalr     ra, ra, 0x614    # 0x5635cf8
054a26ec  83 c7 44 24  lbu      a5, 0x244(s1)
054a26f0  a3 03 f9 00  sb       a5, 7(s2)
054a26f4  83 c7 54 24  lbu      a5, 0x245(s1)
054a26f8  23 0d f9 00  sb       a5, 0x1a(s2)
054a26fc  83 c7 64 24  lbu      a5, 0x246(s1)
054a2700  a3 0d f9 00  sb       a5, 0x1b(s2)
054a2704  03 37 84 fb  ld       a4, -0x48(s0)
054a2708  83 37 0b d9  ld       a5, -0x270(s6)
054a270c  13 85 0a 00  mv       a0, s5
054a2710  63 10 f7 0e  bne      a4, a5, 0x54a27f0
054d499c  13 01 01 fa  addi     sp, sp, -0x60
054d49a0  23 38 81 04  sd       s0, 0x50(sp)
054d49a4  23 34 91 04  sd       s1, 0x48(sp)
054d49a8  23 3c 31 03  sd       s3, 0x38(sp)
054d49ac  23 38 41 03  sd       s4, 0x30(sp)
054d49b0  23 34 51 03  sd       s5, 0x28(sp)
054d49b4  13 04 01 06  addi     s0, sp, 0x60
054d49b8  23 3c 11 04  sd       ra, 0x58(sp)
054d49bc  23 30 21 05  sd       s2, 0x40(sp)
054d49c0  23 30 61 03  sd       s6, 0x20(sp)
054d49c4  37 ca 17 04  lui      s4, 0x417c
054d49c8  83 37 0a d9  ld       a5, -0x270(s4)
054d49cc  93 89 05 00  mv       s3, a1
054d49d0  93 0a 05 00  mv       s5, a0
054d49d4  23 3c f4 fa  sd       a5, -0x48(s0)
054d49d8  93 04 06 00  mv       s1, a2
054d49dc  63 8e 05 0e  beqz     a1, 0x54d4ad8
054d49e0  13 85 05 00  mv       a0, a1
054d49e4  97 f0 f9 ff  auipc    ra, 0xfff9f
054d49e8  e7 80 c0 25  jalr     ra, ra, 0x25c    # 0x5473c40
054d49ec  13 09 05 00  mv       s2, a0
054d49f0  63 0c 05 10  beqz     a0, 0x54d4b08
054d49f4  93 85 09 00  mv       a1, s3
054d49f8  13 86 04 00  mv       a2, s1
054d49fc  13 85 0a 00  mv       a0, s5
054d4a00  97 70 ff ff  auipc    ra, 0xffff7
054d4a04  e7 80 80 63  jalr     ra, ra, 0x638    # 0x54cc038
054d4a08  9b 09 05 00  sext.w   s3, a0
054d4a0c  63 8e 09 02  beqz     s3, 0x54d4a48
054d4a10  03 37 84 fb  ld       a4, -0x48(s0)
054d4a14  83 37 0a d9  ld       a5, -0x270(s4)
054d4a18  13 85 09 00  mv       a0, s3
054d4a1c  63 10 f7 14  bne      a4, a5, 0x54d4b5c
054d4a20  83 30 81 05  ld       ra, 0x58(sp)
054d4a24  03 34 01 05  ld       s0, 0x50(sp)
054d4a28  83 34 81 04  ld       s1, 0x48(sp)
054d4a2c  03 39 01 04  ld       s2, 0x40(sp)
054d4a30  83 39 81 03  ld       s3, 0x38(sp)
054d4a34  03 3a 01 03  ld       s4, 0x30(sp)
054d4a38  83 3a 81 02  ld       s5, 0x28(sp)
054d4a3c  03 3b 01 02  ld       s6, 0x20(sp)
054d4a40  13 01 01 06  addi     sp, sp, 0x60
054d4a44  67 80 00 00  ret      
054d4a48  83 47 09 33  lbu      a5, 0x330(s2)
054d4a4c  13 86 44 03  addi     a2, s1, 0x34
054d4a50  93 05 89 33  addi     a1, s2, 0x338
054d4a54  23 86 f4 02  sb       a5, 0x2c(s1)
054d4a58  83 47 19 33  lbu      a5, 0x331(s2)
054d4a5c  13 85 0a 00  mv       a0, s5
054d4a60  a3 86 f4 02  sb       a5, 0x2d(s1)
054d4a64  83 57 29 33  lhu      a5, 0x332(s2)
054d4a68  23 97 f4 02  sh       a5, 0x2e(s1)
054d4a6c  83 57 49 33  lhu      a5, 0x334(s2)
054d4a70  23 98 f4 02  sh       a5, 0x30(s1)
054d4a74  97 f0 ff ff  auipc    ra, 0xfffff
054d4a78  e7 80 80 65  jalr     ra, ra, 0x658    # 0x54d40cc
054d4a7c  9b 09 05 00  sext.w   s3, a0
054d4a80  e3 88 09 f8  beqz     s3, 0x54d4a10
054d4f40  13 01 01 fa  addi     sp, sp, -0x60
054d4f44  23 38 81 04  sd       s0, 0x50(sp)
054d4f48  23 38 41 03  sd       s4, 0x30(sp)
054d4f4c  13 04 01 06  addi     s0, sp, 0x60
054d4f50  23 3c 11 04  sd       ra, 0x58(sp)
054d4f54  23 34 91 04  sd       s1, 0x48(sp)
054d4f58  23 30 21 05  sd       s2, 0x40(sp)
054d4f5c  23 3c 31 03  sd       s3, 0x38(sp)
054d4f60  23 34 51 03  sd       s5, 0x28(sp)
054d4f64  37 ca 17 04  lui      s4, 0x417c
054d4f68  83 37 0a d9  ld       a5, -0x270(s4)
054d4f6c  23 3c f4 fa  sd       a5, -0x48(s0)
054d4f70  63 8e 06 12  beqz     a3, 0x54d50ac
054d4f74  03 c7 06 00  lbu      a4, 0(a3)
054d4f78  93 07 b0 00  addi     a5, zero, 0xb
054d4f7c  93 84 06 00  mv       s1, a3
054d4f80  63 1e f7 1c  bne      a4, a5, 0x54d515c
054d4f84  83 c7 16 33  lbu      a5, 0x331(a3)
054d4f88  63 8e 07 22  beqz     a5, 0x54d51c4
054d4f8c  13 89 05 00  mv       s2, a1
054d4f90  93 0a 05 00  mv       s5, a0
054d4f94  97 70 ff ff  auipc    ra, 0xffff7
054d4f98  e7 80 80 44  jalr     ra, ra, 0x448    # 0x54cc3dc
054d4f9c  9b 09 05 00  sext.w   s3, a0
054d4fa0  03 35 09 00  ld       a0, 0(s2)
054d4fa4  63 9e 09 0e  bnez     s3, 0x54d50a0
054d4fa8  63 08 05 22  beqz     a0, 0x54d51d8
054d4fac  83 37 85 00  ld       a5, 8(a0)
054d4fb0  63 86 07 12  beqz     a5, 0x54d50dc
054d4fb4  83 b7 07 00  ld       a5, 0(a5)
054d4fb8  93 05 10 00  addi     a1, zero, 1
054d4fbc  e7 80 07 00  jalr     a5
054d4fc0  63 06 05 24  beqz     a0, 0x54d520c
054d4fc4  b7 57 4d 05  lui      a5, 0x54d5
054d4fc8  93 87 c7 99  addi     a5, a5, -0x664
054d4fcc  23 38 f5 00  sd       a5, 0x10(a0)
054d4fd0  b7 47 4d 05  lui      a5, 0x54d4
054d4fd4  93 87 87 5f  addi     a5, a5, 0x5f8
054d4fd8  23 34 f5 00  sd       a5, 8(a0)
054d4fdc  b7 57 4d 05  lui      a5, 0x54d5
054d4fe0  93 87 47 b6  addi     a5, a5, -0x49c
054d4fe4  23 30 f5 02  sd       a5, 0x20(a0)
054d4fe8  b7 47 4d 05  lui      a5, 0x54d4
054d4fec  93 87 07 7b  addi     a5, a5, 0x7b0
054d4ff0  23 34 f5 02  sd       a5, 0x28(a0)
054d4ff4  b7 57 4d 05  lui      a5, 0x54d5
054d4ff8  93 87 47 d5  addi     a5, a5, -0x2ac
054d4ffc  23 38 f5 02  sd       a5, 0x30(a0)
054d5000  03 39 09 00  ld       s2, 0(s2)
054d5004  b7 47 4d 05  lui      a5, 0x54d4
054d5008  93 87 07 58  addi     a5, a5, 0x580
054d500c  23 30 f9 02  sd       a5, 0x20(s2)
054d5010  83 c7 04 33  lbu      a5, 0x330(s1)
054d5014  37 c6 17 04  lui      a2, 0x417c
054d5018  93 86 84 33  addi     a3, s1, 0x338
054d501c  23 08 f9 32  sb       a5, 0x330(s2)
054d5020  83 c7 14 33  lbu      a5, 0x331(s1)
054d5024  13 06 06 b8  addi     a2, a2, -0x480
054d5028  93 05 89 33  addi     a1, s2, 0x338
054d502c  a3 08 f9 32  sb       a5, 0x331(s2)
054d5030  83 d7 24 33  lhu      a5, 0x332(s1)
054d5034  13 85 0a 00  mv       a0, s5
054d5038  23 19 f9 32  sh       a5, 0x332(s2)
054d503c  03 d7 44 33  lhu      a4, 0x334(s1)
054d5040  b7 47 4d 05  lui      a5, 0x54d4
054d5044  93 87 87 45  addi     a5, a5, 0x458
054d5048  23 34 f9 24  sd       a5, 0x248(s2)
054d504c  23 1a e9 32  sh       a4, 0x334(s2)
054d5050  97 f0 ff ff  auipc    ra, 0xfffff
054d5054  e7 80 40 d8  jalr     ra, ra, -0x27c    # 0x54d3dd4
054d5058  9b 09 05 00  sext.w   s3, a0
054d505c  63 9a 09 10  bnez     s3, 0x54d5170
054d5060  b7 c7 17 04  lui      a5, 0x417c
054d5064  93 87 87 b8  addi     a5, a5, -0x478
054d5068  23 34 f9 00  sd       a5, 8(s2)
054d506c  03 37 84 fb  ld       a4, -0x48(s0)
054d5070  83 37 0a d9  ld       a5, -0x270(s4)
054d5074  13 85 09 00  mv       a0, s3
054d5078  63 12 f7 1a  bne      a4, a5, 0x54d521c
054d507c  83 30 81 05  ld       ra, 0x58(sp)
054d5080  03 34 01 05  ld       s0, 0x50(sp)
054d5084  83 34 81 04  ld       s1, 0x48(sp)
054d5088  03 39 01 04  ld       s2, 0x40(sp)
054d508c  83 39 81 03  ld       s3, 0x38(sp)
054d5090  03 3a 01 03  ld       s4, 0x30(sp)
054d5094  83 3a 81 02  ld       s5, 0x28(sp)
054d5098  13 01 01 06  addi     sp, sp, 0x60
054d509c  67 80 00 00  ret      
054d6598  13 01 01 fa  addi     sp, sp, -0x60
054d659c  23 38 81 04  sd       s0, 0x50(sp)
054d65a0  23 38 41 03  sd       s4, 0x30(sp)
054d65a4  13 04 01 06  addi     s0, sp, 0x60
054d65a8  23 3c 11 04  sd       ra, 0x58(sp)
054d65ac  23 34 91 04  sd       s1, 0x48(sp)
054d65b0  23 30 21 05  sd       s2, 0x40(sp)
054d65b4  23 3c 31 03  sd       s3, 0x38(sp)
054d65b8  23 34 51 03  sd       s5, 0x28(sp)
054d65bc  37 ca 17 04  lui      s4, 0x417c
054d65c0  83 37 0a d9  ld       a5, -0x270(s4)
054d65c4  23 3c f4 fa  sd       a5, -0x48(s0)
054d65c8  63 8e 06 1a  beqz     a3, 0x54d6784
054d65cc  03 c7 06 00  lbu      a4, 0(a3)
054d65d0  93 07 00 01  addi     a5, zero, 0x10
054d65d4  13 89 06 00  mv       s2, a3
054d65d8  63 1e f7 1c  bne      a4, a5, 0x54d67b4
054d65dc  93 0a 05 00  mv       s5, a0
054d65e0  93 84 05 00  mv       s1, a1
054d65e4  97 60 ff ff  auipc    ra, 0xffff6
054d65e8  e7 80 80 df  jalr     ra, ra, -0x208    # 0x54cc3dc
054d65ec  9b 09 05 00  sext.w   s3, a0
054d65f0  63 9c 09 1c  bnez     s3, 0x54d67c8
054d65f4  03 b5 04 00  ld       a0, 0(s1)
054d65f8  63 06 05 20  beqz     a0, 0x54d6804
054d65fc  83 37 85 00  ld       a5, 8(a0)
054d6600  63 82 07 10  beqz     a5, 0x54d6704
054d6604  83 b7 07 00  ld       a5, 0(a5)
054d6608  93 05 10 00  addi     a1, zero, 1
054d660c  e7 80 07 00  jalr     a5
054d6610  63 04 05 24  beqz     a0, 0x54d6858
054d6614  b7 67 4d 05  lui      a5, 0x54d6
054d6618  93 87 c7 8f  addi     a5, a5, -0x704
054d661c  23 38 f5 00  sd       a5, 0x10(a0)
054d6620  b7 57 4d 05  lui      a5, 0x54d5
054d6624  93 87 c7 70  addi     a5, a5, 0x70c
054d6628  23 34 f5 00  sd       a5, 8(a0)
054d662c  b7 67 4d 05  lui      a5, 0x54d6
054d6630  93 87 c7 eb  addi     a5, a5, -0x144
054d6634  23 30 f5 02  sd       a5, 0x20(a0)
054d6638  b7 67 4d 05  lui      a5, 0x54d6
054d663c  93 87 87 cc  addi     a5, a5, -0x338
054d6640  23 34 f5 02  sd       a5, 0x28(a0)
054d6644  b7 67 4d 05  lui      a5, 0x54d6
054d6648  93 87 47 ad  addi     a5, a5, -0x52c
054d664c  23 38 f5 02  sd       a5, 0x30(a0)
054d6650  83 b4 04 00  ld       s1, 0(s1)
054d6654  b7 57 4d 05  lui      a5, 0x54d5
054d6658  93 87 47 69  addi     a5, a5, 0x694
054d665c  23 b0 f4 02  sd       a5, 0x20(s1)
054d6660  83 57 09 34  lhu      a5, 0x340(s2)
054d6664  37 27 00 00  lui      a4, 2
054d6668  37 c6 17 04  lui      a2, 0x417c
054d666c  23 90 f4 34  sh       a5, 0x340(s1)
054d6670  83 57 29 34  lhu      a5, 0x342(s2)
054d6674  93 06 09 33  addi     a3, s2, 0x330
054d6678  13 06 06 b9  addi     a2, a2, -0x470
054d667c  23 91 f4 34  sh       a5, 0x342(s1)
054d6680  83 57 49 34  lhu      a5, 0x344(s2)
054d6684  93 85 04 33  addi     a1, s1, 0x330
054d6688  13 85 0a 00  mv       a0, s5
054d668c  23 92 f4 34  sh       a5, 0x344(s1)
054d6690  83 57 69 34  lhu      a5, 0x346(s2)
054d6694  23 94 e4 34  sh       a4, 0x348(s1)
054d6698  23 93 f4 34  sh       a5, 0x346(s1)
054d669c  b7 57 4d 05  lui      a5, 0x54d5
054d66a0  93 87 87 56  addi     a5, a5, 0x568
054d66a4  23 b4 f4 24  sd       a5, 0x248(s1)
054d66a8  b7 57 4d 05  lui      a5, 0x54d5
054d66ac  93 87 47 22  addi     a5, a5, 0x224
054d66b0  23 b4 f4 2c  sd       a5, 0x2c8(s1)
054d66b4  97 10 01 00  auipc    ra, 0x11
054d66b8  e7 80 c0 ba  jalr     ra, ra, -0x454    # 0x54e7260
054d66bc  9b 09 05 00  sext.w   s3, a0
054d66c0  63 9c 09 16  bnez     s3, 0x54d6838
054d66c4  b7 c7 17 04  lui      a5, 0x417c
054d66c8  93 87 87 b9  addi     a5, a5, -0x468
054d66cc  23 b4 f4 00  sd       a5, 8(s1)
054d66d0  03 37 84 fb  ld       a4, -0x48(s0)
054d66d4  83 37 0a d9  ld       a5, -0x270(s4)
054d66d8  13 85 09 00  mv       a0, s3
054d66dc  63 16 f7 18  bne      a4, a5, 0x54d6868
