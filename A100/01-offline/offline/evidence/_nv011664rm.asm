
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

000000000024cde0 <_nv011664rm>:
  24cde0:	41 57                	push   r15
  24cde2:	49 89 f7             	mov    r15,rsi
  24cde5:	41 56                	push   r14
  24cde7:	41 89 d6             	mov    r14d,edx
  24cdea:	41 55                	push   r13
  24cdec:	49 89 cd             	mov    r13,rcx
  24cdef:	41 54                	push   r12
  24cdf1:	53                   	push   rbx
  24cdf2:	48 81 ed a0 01 00 00 	sub    rbp,0x1a0
  24cdf9:	48 8b 87 80 1f 00 00 	mov    rax,QWORD PTR [rdi+0x1f80]
  24ce00:	4c 89 c3             	mov    rbx,r8
  24ce03:	48 89 7d 20          	mov    QWORD PTR [rbp+0x20],rdi
  24ce07:	bf 30 06 00 00       	mov    edi,0x630
  24ce0c:	48 89 75 10          	mov    QWORD PTR [rbp+0x10],rsi
  24ce10:	89 55 18             	mov    DWORD PTR [rbp+0x18],edx
  24ce13:	48 c7 85 80 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0x80],0x0
  24ce1e:	48 c7 85 88 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0x88],0x0
  24ce29:	48 c7 85 90 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0x90],0x0
  24ce34:	48 c7 85 98 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0x98],0x0
  24ce3f:	48 c7 85 a0 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0xa0],0x0
  24ce4a:	48 c7 85 a8 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0xa8],0x0
  24ce55:	48 89 45 28          	mov    QWORD PTR [rbp+0x28],rax
  24ce59:	e8 00 00 00 00       	call   24ce5e <_nv011664rm+0x7e>	24ce5a: R_X86_64_PC32	_nv044105rm-0x4
  24ce5e:	49 89 c4             	mov    r12,rax
  24ce61:	48 85 c0             	test   rax,rax
  24ce64:	0f 84 46 0c 00 00    	je     24dab0 <_nv011664rm+0xcd0>
  24ce6a:	ba 30 06 00 00       	mov    edx,0x630
  24ce6f:	31 f6                	xor    esi,esi
  24ce71:	48 89 c7             	mov    rdi,rax
  24ce74:	e8 00 00 00 00       	call   24ce79 <_nv011664rm+0x99>	24ce75: R_X86_64_PC32	_nv044122rm-0x4
  24ce79:	ba 7c 00 00 00       	mov    edx,0x7c
  24ce7e:	31 f6                	xor    esi,esi
  24ce80:	48 8d bd 24 01 00 00 	lea    rdi,[rbp+0x124]
  24ce87:	e8 00 00 00 00       	call   24ce8c <_nv011664rm+0xac>	24ce88: R_X86_64_PC32	_nv044122rm-0x4
  24ce8c:	ba 74 00 00 00       	mov    edx,0x74
  24ce91:	31 f6                	xor    esi,esi
  24ce93:	48 8d bd b0 00 00 00 	lea    rdi,[rbp+0xb0]
  24ce9a:	e8 00 00 00 00       	call   24ce9f <_nv011664rm+0xbf>	24ce9b: R_X86_64_PC32	_nv044122rm-0x4
  24ce9f:	4c 89 ff             	mov    rdi,r15
  24cea2:	31 c9                	xor    ecx,ecx
  24cea4:	44 89 f2             	mov    edx,r14d
  24cea7:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24ceaa: R_X86_64_32S	.rodata+0x22012d7
  24ceae:	48 8d b5 24 01 00 00 	lea    rsi,[rbp+0x124]
  24ceb5:	e8 00 00 00 00       	call   24ceba <_nv011664rm+0xda>	24ceb6: R_X86_64_PC32	_nv050460rm-0x4
  24ceba:	41 89 c7             	mov    r15d,eax
  24cebd:	85 c0                	test   eax,eax
  24cebf:	0f 85 fb 0b 00 00    	jne    24dac0 <_nv011664rm+0xce0>
  24cec5:	8b 95 28 01 00 00    	mov    edx,DWORD PTR [rbp+0x128]
  24cecb:	83 fa 1d             	cmp    edx,0x1d
  24cece:	0f 86 8c 0e 00 00    	jbe    24dd60 <_nv011664rm+0xf80>
  24ced4:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24ced7: R_X86_64_32S	.rodata+0x220126a
  24cedb:	83 fa 32             	cmp    edx,0x32
  24cede:	0f 86 94 01 00 00    	jbe    24d078 <_nv011664rm+0x298>
  24cee4:	8b 55 18             	mov    edx,DWORD PTR [rbp+0x18]
  24cee7:	48 8b 7d 10          	mov    rdi,QWORD PTR [rbp+0x10]
  24ceeb:	31 c9                	xor    ecx,ecx
  24ceed:	48 8d b5 24 01 00 00 	lea    rsi,[rbp+0x124]
  24cef4:	e8 00 00 00 00       	call   24cef9 <_nv011664rm+0x119>	24cef5: R_X86_64_PC32	_nv050460rm-0x4
  24cef9:	41 89 c7             	mov    r15d,eax
  24cefc:	85 c0                	test   eax,eax
  24cefe:	0f 85 5c 0b 00 00    	jne    24da60 <_nv011664rm+0xc80>
  24cf04:	44 8b b5 68 01 00 00 	mov    r14d,DWORD PTR [rbp+0x168]
  24cf0b:	8b b5 30 01 00 00    	mov    esi,DWORD PTR [rbp+0x130]
  24cf11:	8b 85 28 01 00 00    	mov    eax,DWORD PTR [rbp+0x128]
  24cf17:	8b bd 3c 01 00 00    	mov    edi,DWORD PTR [rbp+0x13c]
  24cf1d:	44 89 75 08          	mov    DWORD PTR [rbp+0x8],r14d
  24cf21:	44 8b b5 6c 01 00 00 	mov    r14d,DWORD PTR [rbp+0x16c]
  24cf28:	89 45 3c             	mov    DWORD PTR [rbp+0x3c],eax
  24cf2b:	8b 85 2c 01 00 00    	mov    eax,DWORD PTR [rbp+0x12c]
  24cf31:	44 89 75 40          	mov    DWORD PTR [rbp+0x40],r14d
  24cf35:	44 8b b5 94 01 00 00 	mov    r14d,DWORD PTR [rbp+0x194]
  24cf3c:	89 75 4c             	mov    DWORD PTR [rbp+0x4c],esi
  24cf3f:	44 8b 95 44 01 00 00 	mov    r10d,DWORD PTR [rbp+0x144]
  24cf46:	44 89 75 64          	mov    DWORD PTR [rbp+0x64],r14d
  24cf4a:	44 8b b5 98 01 00 00 	mov    r14d,DWORD PTR [rbp+0x198]
  24cf51:	40 88 75 30          	mov    BYTE PTR [rbp+0x30],sil
  24cf55:	8b b5 40 01 00 00    	mov    esi,DWORD PTR [rbp+0x140]
  24cf5b:	44 89 75 68          	mov    DWORD PTR [rbp+0x68],r14d
  24cf5f:	44 8b b5 70 01 00 00 	mov    r14d,DWORD PTR [rbp+0x170]
  24cf66:	89 45 48             	mov    DWORD PTR [rbp+0x48],eax
  24cf69:	44 8b 8d 48 01 00 00 	mov    r9d,DWORD PTR [rbp+0x148]
  24cf70:	44 89 75 50          	mov    DWORD PTR [rbp+0x50],r14d
  24cf74:	44 8b b5 74 01 00 00 	mov    r14d,DWORD PTR [rbp+0x174]
  24cf7b:	44 8b 85 4c 01 00 00 	mov    r8d,DWORD PTR [rbp+0x14c]
  24cf82:	8b 8d 58 01 00 00    	mov    ecx,DWORD PTR [rbp+0x158]
  24cf88:	88 45 38             	mov    BYTE PTR [rbp+0x38],al
  24cf8b:	8b 95 5c 01 00 00    	mov    edx,DWORD PTR [rbp+0x15c]
  24cf91:	8b 85 60 01 00 00    	mov    eax,DWORD PTR [rbp+0x160]
  24cf97:	89 7d 74             	mov    DWORD PTR [rbp+0x74],edi
  24cf9a:	44 8b 9d 64 01 00 00 	mov    r11d,DWORD PTR [rbp+0x164]
  24cfa1:	8b bd 50 01 00 00    	mov    edi,DWORD PTR [rbp+0x150]
  24cfa7:	89 75 70             	mov    DWORD PTR [rbp+0x70],esi
  24cfaa:	8b b5 54 01 00 00    	mov    esi,DWORD PTR [rbp+0x154]
  24cfb0:	44 89 75 78          	mov    DWORD PTR [rbp+0x78],r14d
  24cfb4:	44 8b bd 84 01 00 00 	mov    r15d,DWORD PTR [rbp+0x184]
  24cfbb:	44 8b b5 78 01 00 00 	mov    r14d,DWORD PTR [rbp+0x178]
  24cfc2:	44 89 7d 58          	mov    DWORD PTR [rbp+0x58],r15d
  24cfc6:	44 8b bd 88 01 00 00 	mov    r15d,DWORD PTR [rbp+0x188]
  24cfcd:	44 89 75 7c          	mov    DWORD PTR [rbp+0x7c],r14d
  24cfd1:	44 8b b5 7c 01 00 00 	mov    r14d,DWORD PTR [rbp+0x17c]
  24cfd8:	44 89 7d 5c          	mov    DWORD PTR [rbp+0x5c],r15d
  24cfdc:	44 8b bd 8c 01 00 00 	mov    r15d,DWORD PTR [rbp+0x18c]
  24cfe3:	44 89 75 54          	mov    DWORD PTR [rbp+0x54],r14d
  24cfe7:	44 8b b5 80 01 00 00 	mov    r14d,DWORD PTR [rbp+0x180]
  24cfee:	44 89 7d 60          	mov    DWORD PTR [rbp+0x60],r15d
  24cff2:	44 8b bd 9c 01 00 00 	mov    r15d,DWORD PTR [rbp+0x19c]
  24cff9:	44 89 7d 6c          	mov    DWORD PTR [rbp+0x6c],r15d
  24cffd:	44 8b 7d 48          	mov    r15d,DWORD PTR [rbp+0x48]
  24d001:	41 80 ff 5a          	cmp    r15b,0x5a
  24d005:	0f 87 25 01 00 00    	ja     24d130 <_nv011664rm+0x350>
  24d00b:	41 80 ff 52          	cmp    r15b,0x52
  24d00f:	0f 87 63 0a 00 00    	ja     24da78 <_nv011664rm+0xc98>
  24d015:	41 80 ff 4a          	cmp    r15b,0x4a
  24d019:	0f 87 61 0d 00 00    	ja     24dd80 <_nv011664rm+0xfa0>
  24d01f:	41 80 ff 46          	cmp    r15b,0x46
  24d023:	0f 87 07 0e 00 00    	ja     24de30 <_nv011664rm+0x1050>
  24d029:	41 80 ff 42          	cmp    r15b,0x42
  24d02d:	0f 87 ed 12 00 00    	ja     24e320 <_nv011664rm+0x1540>
  24d033:	0f 84 7f 13 00 00    	je     24e3b8 <_nv011664rm+0x15d8>
  24d039:	41 80 ff 35          	cmp    r15b,0x35
  24d03d:	0f 87 82 13 00 00    	ja     24e3c5 <_nv011664rm+0x15e5>
  24d043:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24d047: R_X86_64_32S	.rodata+0x220134d
  24d04b:	41 80 ff 2d          	cmp    r15b,0x2d
  24d04f:	0f 87 e3 00 00 00    	ja     24d138 <_nv011664rm+0x358>
  24d055:	0f b6 55 48          	movzx  edx,BYTE PTR [rbp+0x48]
  24d059:	be 00 10 ed 20       	mov    esi,0x20ed1000
  24d05e:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24d063:	31 c0                	xor    eax,eax
  24d065:	41 bf 40 00 00 00    	mov    r15d,0x40
  24d06b:	e8 00 00 00 00       	call   24d070 <_nv011664rm+0x290>	24d06c: R_X86_64_PC32	_nv039914rm-0x4
  24d070:	e9 cb 09 00 00       	jmp    24da40 <_nv011664rm+0xc60>
  24d075:	0f 1f 00             	nop    DWORD PTR [rax]
  24d078:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d07b: R_X86_64_32S	.rodata+0x220127a
  24d07f:	0f 84 5f fe ff ff    	je     24cee4 <_nv011664rm+0x104>
  24d085:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d088: R_X86_64_32S	.rodata+0x220128a
  24d08c:	83 fa 31             	cmp    edx,0x31
  24d08f:	0f 84 4f fe ff ff    	je     24cee4 <_nv011664rm+0x104>
  24d095:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d098: R_X86_64_32S	.rodata+0x220129a
  24d09c:	83 fa 30             	cmp    edx,0x30
  24d09f:	0f 84 3f fe ff ff    	je     24cee4 <_nv011664rm+0x104>
  24d0a5:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d0a8: R_X86_64_32S	.rodata+0x22012a8
  24d0ac:	83 fa 2b             	cmp    edx,0x2b
  24d0af:	0f 87 2f fe ff ff    	ja     24cee4 <_nv011664rm+0x104>
  24d0b5:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d0b8: R_X86_64_32S	.rodata+0x22012b6
  24d0bc:	83 fa 26             	cmp    edx,0x26
  24d0bf:	0f 87 1f fe ff ff    	ja     24cee4 <_nv011664rm+0x104>
  24d0c5:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d0c8: R_X86_64_32S	.rodata+0x22012c1
  24d0cc:	0f 84 12 fe ff ff    	je     24cee4 <_nv011664rm+0x104>
  24d0d2:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d0d5: R_X86_64_32S	.rodata+0x22012cc
  24d0d9:	83 fa 25             	cmp    edx,0x25
  24d0dc:	0f 84 02 fe ff ff    	je     24cee4 <_nv011664rm+0x104>
  24d0e2:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d0e5: R_X86_64_32S	.rodata+0x220123e
  24d0e9:	83 fa 24             	cmp    edx,0x24
  24d0ec:	0f 84 f2 fd ff ff    	je     24cee4 <_nv011664rm+0x104>
  24d0f2:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d0f5: R_X86_64_32S	.rodata+0x2201249
  24d0f9:	83 fa 21             	cmp    edx,0x21
  24d0fc:	0f 87 e2 fd ff ff    	ja     24cee4 <_nv011664rm+0x104>
  24d102:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d105: R_X86_64_32S	.rodata+0x2201254
  24d109:	0f 84 d5 fd ff ff    	je     24cee4 <_nv011664rm+0x104>
  24d10f:	83 fa 1e             	cmp    edx,0x1e
  24d112:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24d115: R_X86_64_32S	.rodata+0x220125f
  24d119:	48 c7 c0 00 00 00 00 	mov    rax,0x0	24d11c: R_X86_64_32S	.rodata+0x22012d7
  24d120:	4c 0f 44 c0          	cmove  r8,rax
  24d124:	e9 bb fd ff ff       	jmp    24cee4 <_nv011664rm+0x104>
  24d129:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  24d130:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24d134: R_X86_64_32S	.rodata+0x220133c
  24d138:	41 c6 85 b9 04 00 00 02 	mov    BYTE PTR [r13+0x4b9],0x2
  24d140:	44 8b ad 34 01 00 00 	mov    r13d,DWORD PTR [rbp+0x134]
  24d147:	89 93 0c 02 00 00    	mov    DWORD PTR [rbx+0x20c],edx
  24d14d:	8b 55 3c             	mov    edx,DWORD PTR [rbp+0x3c]
  24d150:	66 44 89 ab 1c 02 00 00 	mov    WORD PTR [rbx+0x21c],r13w
  24d158:	44 8b ad 38 01 00 00 	mov    r13d,DWORD PTR [rbp+0x138]
  24d15f:	c6 83 70 01 00 00 30 	mov    BYTE PTR [rbx+0x170],0x30
  24d166:	66 44 89 ab 1e 02 00 00 	mov    WORD PTR [rbx+0x21e],r13w
  24d16e:	44 88 9b 20 02 00 00 	mov    BYTE PTR [rbx+0x220],r11b
  24d175:	44 88 93 e5 01 00 00 	mov    BYTE PTR [rbx+0x1e5],r10b
  24d17c:	44 88 8b e4 01 00 00 	mov    BYTE PTR [rbx+0x1e4],r9b
  24d183:	44 88 83 e6 01 00 00 	mov    BYTE PTR [rbx+0x1e6],r8b
  24d18a:	40 88 bb e7 01 00 00 	mov    BYTE PTR [rbx+0x1e7],dil
  24d191:	89 b3 fc 01 00 00    	mov    DWORD PTR [rbx+0x1fc],esi
  24d197:	89 8b 04 02 00 00    	mov    DWORD PTR [rbx+0x204],ecx
  24d19d:	89 83 14 02 00 00    	mov    DWORD PTR [rbx+0x214],eax
  24d1a3:	80 fa 20             	cmp    dl,0x20
  24d1a6:	76 7a                	jbe    24d222 <_nv011664rm+0x442>
  24d1a8:	0f b6 45 08          	movzx  eax,BYTE PTR [rbp+0x8]
  24d1ac:	88 83 e8 01 00 00    	mov    BYTE PTR [rbx+0x1e8],al
  24d1b2:	0f b6 45 40          	movzx  eax,BYTE PTR [rbp+0x40]
  24d1b6:	88 83 e9 01 00 00    	mov    BYTE PTR [rbx+0x1e9],al
  24d1bc:	80 fa 21             	cmp    dl,0x21
  24d1bf:	74 61                	je     24d222 <_nv011664rm+0x442>
  24d1c1:	0f b6 45 50          	movzx  eax,BYTE PTR [rbp+0x50]
  24d1c5:	88 83 ea 01 00 00    	mov    BYTE PTR [rbx+0x1ea],al
  24d1cb:	80 fa 24             	cmp    dl,0x24
  24d1ce:	76 52                	jbe    24d222 <_nv011664rm+0x442>
  24d1d0:	0f b6 45 54          	movzx  eax,BYTE PTR [rbp+0x54]
  24d1d4:	88 83 eb 01 00 00    	mov    BYTE PTR [rbx+0x1eb],al
  24d1da:	80 fa 25             	cmp    dl,0x25
  24d1dd:	74 43                	je     24d222 <_nv011664rm+0x442>
  24d1df:	44 89 f0             	mov    eax,r14d
  24d1e2:	44 88 b3 e0 06 00 00 	mov    BYTE PTR [rbx+0x6e0],r14b
  24d1e9:	d0 e8                	shr    al,1
  24d1eb:	80 a3 e0 06 00 00 01 	and    BYTE PTR [rbx+0x6e0],0x1
  24d1f2:	83 e0 01             	and    eax,0x1
  24d1f5:	88 83 e1 06 00 00    	mov    BYTE PTR [rbx+0x6e1],al
  24d1fb:	80 fa 26             	cmp    dl,0x26
  24d1fe:	74 22                	je     24d222 <_nv011664rm+0x442>
  24d200:	0f b6 45 58          	movzx  eax,BYTE PTR [rbp+0x58]
  24d204:	88 83 ec 01 00 00    	mov    BYTE PTR [rbx+0x1ec],al
  24d20a:	80 fa 2b             	cmp    dl,0x2b
  24d20d:	76 13                	jbe    24d222 <_nv011664rm+0x442>
  24d20f:	0f b6 45 5c          	movzx  eax,BYTE PTR [rbp+0x5c]
  24d213:	88 83 ed 01 00 00    	mov    BYTE PTR [rbx+0x1ed],al
  24d219:	8b 45 60             	mov    eax,DWORD PTR [rbp+0x60]
  24d21c:	89 83 68 09 00 00    	mov    DWORD PTR [rbx+0x968],eax
  24d222:	4c 8d ab 80 09 00 00 	lea    r13,[rbx+0x980]
  24d229:	31 f6                	xor    esi,esi
  24d22b:	4c 89 ef             	mov    rdi,r13
  24d22e:	e8 00 00 00 00       	call   24d233 <_nv011664rm+0x453>	24d22f: R_X86_64_PC32	_nv015929rm-0x4
  24d233:	41 89 c7             	mov    r15d,eax
  24d236:	85 c0                	test   eax,eax
  24d238:	0f 85 7a 0d 00 00    	jne    24dfb8 <_nv011664rm+0x11d8>
  24d23e:	41 c0 ee 03          	shr    r14b,0x3
  24d242:	41 83 e6 01          	and    r14d,0x1
  24d246:	44 88 b3 7c 09 00 00 	mov    BYTE PTR [rbx+0x97c],r14b
  24d24d:	45 84 f6             	test   r14b,r14b
  24d250:	0f 85 8a 08 00 00    	jne    24dae0 <_nv011664rm+0xd00>
  24d256:	8b 45 3c             	mov    eax,DWORD PTR [rbp+0x3c]
  24d259:	3c 30                	cmp    al,0x30
  24d25b:	76 26                	jbe    24d283 <_nv011664rm+0x4a3>
  24d25d:	0f b6 55 64          	movzx  edx,BYTE PTR [rbp+0x64]
  24d261:	88 93 ee 01 00 00    	mov    BYTE PTR [rbx+0x1ee],dl
  24d267:	3c 31                	cmp    al,0x31
  24d269:	74 18                	je     24d283 <_nv011664rm+0x4a3>
  24d26b:	0f b6 55 68          	movzx  edx,BYTE PTR [rbp+0x68]
  24d26f:	88 93 ef 01 00 00    	mov    BYTE PTR [rbx+0x1ef],dl
  24d275:	3c 32                	cmp    al,0x32
  24d277:	74 0a                	je     24d283 <_nv011664rm+0x4a3>
  24d279:	0f b6 45 6c          	movzx  eax,BYTE PTR [rbp+0x6c]
  24d27d:	88 83 f4 01 00 00    	mov    BYTE PTR [rbx+0x1f4],al
  24d283:	80 7d 4c 00          	cmp    BYTE PTR [rbp+0x4c],0x0
  24d287:	0f 84 ff 01 00 00    	je     24d48c <_nv011664rm+0x6ac>
  24d28d:	0f b6 45 48          	movzx  eax,BYTE PTR [rbp+0x48]
  24d291:	44 0f b6 6d 3c       	movzx  r13d,BYTE PTR [rbp+0x3c]
  24d296:	44 89 7d 50          	mov    DWORD PTR [rbp+0x50],r15d
  24d29a:	45 31 f6             	xor    r14d,r14d
  24d29d:	4c 8b 7d 10          	mov    r15,QWORD PTR [rbp+0x10]
  24d2a1:	44 03 6d 18          	add    r13d,DWORD PTR [rbp+0x18]
  24d2a5:	89 45 08             	mov    DWORD PTR [rbp+0x8],eax
  24d2a8:	48 89 d8             	mov    rax,rbx
  24d2ab:	4c 89 e3             	mov    rbx,r12
  24d2ae:	49 89 c4             	mov    r12,rax
  24d2b1:	4c 8b 45 00          	mov    r8,QWORD PTR [rbp+0x0]
  24d2b5:	31 c9                	xor    ecx,ecx
  24d2b7:	44 89 ea             	mov    edx,r13d
  24d2ba:	48 8d b5 b0 00 00 00 	lea    rsi,[rbp+0xb0]
  24d2c1:	4c 89 ff             	mov    rdi,r15
  24d2c4:	e8 00 00 00 00       	call   24d2c9 <_nv011664rm+0x4e9>	24d2c5: R_X86_64_PC32	_nv050460rm-0x4
  24d2c9:	85 c0                	test   eax,eax
  24d2cb:	0f 85 47 0d 00 00    	jne    24e018 <_nv011664rm+0x1238>
  24d2d1:	0f b6 8d 08 01 00 00 	movzx  ecx,BYTE PTR [rbp+0x108]
  24d2d8:	0f b6 85 b0 00 00 00 	movzx  eax,BYTE PTR [rbp+0xb0]
  24d2df:	c1 e1 04             	shl    ecx,0x4
  24d2e2:	83 e0 0f             	and    eax,0xf
  24d2e5:	08 c1                	or     cl,al
  24d2e7:	0f 84 80 01 00 00    	je     24d46d <_nv011664rm+0x68d>
  24d2ed:	80 f9 07             	cmp    cl,0x7
  24d2f0:	0f 84 77 01 00 00    	je     24d46d <_nv011664rm+0x68d>
  24d2f6:	80 7d 38 28          	cmp    BYTE PTR [rbp+0x38],0x28
  24d2fa:	0f 86 d0 06 00 00    	jbe    24d9d0 <_nv011664rm+0xbf0>
  24d300:	f6 85 d8 00 00 00 02 	test   BYTE PTR [rbp+0xd8],0x2
  24d307:	0f 84 c3 06 00 00    	je     24d9d0 <_nv011664rm+0xbf0>
  24d30d:	8b 85 dc 00 00 00    	mov    eax,DWORD PTR [rbp+0xdc]
  24d313:	88 43 46             	mov    BYTE PTR [rbx+0x46],al
  24d316:	8b 85 e0 00 00 00    	mov    eax,DWORD PTR [rbp+0xe0]
  24d31c:	88 43 47             	mov    BYTE PTR [rbx+0x47],al
  24d31f:	8b 85 e8 00 00 00    	mov    eax,DWORD PTR [rbp+0xe8]
  24d325:	66 89 43 4a          	mov    WORD PTR [rbx+0x4a],ax
  24d329:	8b 85 e4 00 00 00    	mov    eax,DWORD PTR [rbp+0xe4]
  24d32f:	66 89 43 48          	mov    WORD PTR [rbx+0x48],ax
  24d333:	80 f9 08             	cmp    cl,0x8
  24d336:	0f 84 8c 08 00 00    	je     24dbc8 <_nv011664rm+0xde8>
  24d33c:	0f 87 6e 04 00 00    	ja     24d7b0 <_nv011664rm+0x9d0>
  24d342:	80 f9 04             	cmp    cl,0x4
  24d345:	0f 84 f5 07 00 00    	je     24db40 <_nv011664rm+0xd60>
  24d34b:	0f 87 ff 03 00 00    	ja     24d750 <_nv011664rm+0x970>
  24d351:	80 f9 02             	cmp    cl,0x2
  24d354:	0f 84 86 08 00 00    	je     24dbe0 <_nv011664rm+0xe00>
  24d35a:	80 f9 03             	cmp    cl,0x3
  24d35d:	0f 85 25 02 00 00    	jne    24d588 <_nv011664rm+0x7a8>
  24d363:	8b 55 08             	mov    edx,DWORD PTR [rbp+0x8]
  24d366:	48 8d b5 b0 00 00 00 	lea    rsi,[rbp+0xb0]
  24d36d:	48 89 df             	mov    rdi,rbx
  24d370:	e8 00 00 00 00       	call   24d375 <_nv011664rm+0x595>	24d371: R_X86_64_PC32	.text+0x24bb2c
  24d375:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24d37b:	66 89 83 30 03 00 00 	mov    WORD PTR [rbx+0x330],ax
  24d382:	b8 02 00 00 00       	mov    eax,0x2
  24d387:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  24d390:	88 03                	mov    BYTE PTR [rbx],al
  24d392:	8b 85 b4 00 00 00    	mov    eax,DWORD PTR [rbp+0xb4]
  24d398:	88 43 28             	mov    BYTE PTR [rbx+0x28],al
  24d39b:	8b 85 b0 00 00 00    	mov    eax,DWORD PTR [rbp+0xb0]
  24d3a1:	c1 e8 04             	shr    eax,0x4
  24d3a4:	83 e0 01             	and    eax,0x1
  24d3a7:	80 7d 38 46          	cmp    BYTE PTR [rbp+0x38],0x46
  24d3ab:	88 43 2a             	mov    BYTE PTR [rbx+0x2a],al
  24d3ae:	48 8b 85 b8 00 00 00 	mov    rax,QWORD PTR [rbp+0xb8]
  24d3b5:	48 89 43 30          	mov    QWORD PTR [rbx+0x30],rax
  24d3b9:	8b 85 c0 00 00 00    	mov    eax,DWORD PTR [rbp+0xc0]
  24d3bf:	89 43 38             	mov    DWORD PTR [rbx+0x38],eax
  24d3c2:	8b 85 d4 00 00 00    	mov    eax,DWORD PTR [rbp+0xd4]
  24d3c8:	89 43 3c             	mov    DWORD PTR [rbx+0x3c],eax
  24d3cb:	0f 47 85 0c 01 00 00 	cmova  eax,DWORD PTR [rbp+0x10c]
  24d3d2:	89 43 40             	mov    DWORD PTR [rbx+0x40],eax
  24d3d5:	8b 85 ec 00 00 00    	mov    eax,DWORD PTR [rbp+0xec]
  24d3db:	41 81 bf 68 04 00 00 e2 74 33 01 	cmp    DWORD PTR [r15+0x468],0x13374e2
  24d3e6:	0f 87 04 06 00 00    	ja     24d9f0 <_nv011664rm+0xc10>
  24d3ec:	84 c0                	test   al,al
  24d3ee:	ba 01 00 00 00       	mov    edx,0x1
  24d3f3:	0f 44 c2             	cmove  eax,edx
  24d3f6:	88 83 44 02 00 00    	mov    BYTE PTR [rbx+0x244],al
  24d3fc:	8b 85 d8 00 00 00    	mov    eax,DWORD PTR [rbp+0xd8]
  24d402:	c1 e8 02             	shr    eax,0x2
  24d405:	83 e0 0f             	and    eax,0xf
  24d408:	3c 02                	cmp    al,0x2
  24d40a:	0f 84 78 06 00 00    	je     24da88 <_nv011664rm+0xca8>
  24d410:	0f 87 9a 05 00 00    	ja     24d9b0 <_nv011664rm+0xbd0>
  24d416:	84 c0                	test   al,al
  24d418:	0f 84 82 06 00 00    	je     24daa0 <_nv011664rm+0xcc0>
  24d41e:	3c 01                	cmp    al,0x1
  24d420:	0f 85 fa 05 00 00    	jne    24da20 <_nv011664rm+0xc40>
  24d426:	8b 85 f0 00 00 00    	mov    eax,DWORD PTR [rbp+0xf0]
  24d42c:	c6 83 45 02 00 00 01 	mov    BYTE PTR [rbx+0x245],0x1
  24d433:	88 83 46 02 00 00    	mov    BYTE PTR [rbx+0x246],al
  24d439:	48 8b 75 28          	mov    rsi,QWORD PTR [rbp+0x28]
  24d43d:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24d441:	48 89 da             	mov    rdx,rbx
  24d444:	e8 00 00 00 00       	call   24d449 <_nv011664rm+0x669>	24d445: R_X86_64_PC32	_nv043167rm-0x4
  24d449:	48 89 c6             	mov    rsi,rax
  24d44c:	48 85 c0             	test   rax,rax
  24d44f:	0f 84 b4 0c 00 00    	je     24e109 <_nv011664rm+0x1329>
  24d455:	49 8b 44 24 30       	mov    rax,QWORD PTR [r12+0x30]
  24d45a:	44 89 f2             	mov    edx,r14d
  24d45d:	4c 89 e7             	mov    rdi,r12
  24d460:	e8 00 00 00 00       	call   24d465 <_nv011664rm+0x685>	24d461: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  24d465:	85 c0                	test   eax,eax
  24d467:	0f 85 be 0c 00 00    	jne    24e12b <_nv011664rm+0x134b>
  24d46d:	41 83 c6 01          	add    r14d,0x1
  24d471:	44 03 6d 08          	add    r13d,DWORD PTR [rbp+0x8]
  24d475:	44 38 75 30          	cmp    BYTE PTR [rbp+0x30],r14b
  24d479:	0f 87 32 fe ff ff    	ja     24d2b1 <_nv011664rm+0x4d1>
  24d47f:	4c 89 e0             	mov    rax,r12
  24d482:	44 8b 7d 50          	mov    r15d,DWORD PTR [rbp+0x50]
  24d486:	49 89 dc             	mov    r12,rbx
  24d489:	48 89 c3             	mov    rbx,rax
  24d48c:	8b 45 70             	mov    eax,DWORD PTR [rbp+0x70]
  24d48f:	88 45 38             	mov    BYTE PTR [rbp+0x38],al
  24d492:	84 c0                	test   al,al
  24d494:	0f 84 a6 05 00 00    	je     24da40 <_nv011664rm+0xc60>
  24d49a:	8b 45 74             	mov    eax,DWORD PTR [rbp+0x74]
  24d49d:	0f b6 f8             	movzx  edi,al
  24d4a0:	89 7d 00             	mov    DWORD PTR [rbp+0x0],edi
  24d4a3:	3c 11                	cmp    al,0x11
  24d4a5:	0f 87 82 0e 00 00    	ja     24e32d <_nv011664rm+0x154d>
  24d4ab:	3c 0d                	cmp    al,0xd
  24d4ad:	0f 87 f9 0e 00 00    	ja     24e3ac <_nv011664rm+0x15cc>
  24d4b3:	3c 09                	cmp    al,0x9
  24d4b5:	0f 87 17 0f 00 00    	ja     24e3d2 <_nv011664rm+0x15f2>
  24d4bb:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	24d4be: R_X86_64_32S	.rodata+0x2201364
  24d4c2:	3c 03                	cmp    al,0x3
  24d4c4:	0f 86 bf 0f 00 00    	jbe    24e489 <_nv011664rm+0x16a9>
  24d4ca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24d4d0:	0f b6 45 48          	movzx  eax,BYTE PTR [rbp+0x48]
  24d4d4:	0f b6 55 4c          	movzx  edx,BYTE PTR [rbp+0x4c]
  24d4d8:	44 89 7d 48          	mov    DWORD PTR [rbp+0x48],r15d
  24d4dc:	44 0f b6 6d 3c       	movzx  r13d,BYTE PTR [rbp+0x3c]
  24d4e1:	8b 7d 18             	mov    edi,DWORD PTR [rbp+0x18]
  24d4e4:	48 89 5d 08          	mov    QWORD PTR [rbp+0x8],rbx
  24d4e8:	0f af d0             	imul   edx,eax
  24d4eb:	49 8d 84 24 90 04 00 00 	lea    rax,[r12+0x490]
  24d4f3:	48 89 45 18          	mov    QWORD PTR [rbp+0x18],rax
  24d4f7:	48 8d 83 28 02 00 00 	lea    rax,[rbx+0x228]
  24d4fe:	44 01 ef             	add    edi,r13d
  24d501:	48 89 f3             	mov    rbx,rsi
  24d504:	48 89 45 30          	mov    QWORD PTR [rbp+0x30],rax
  24d508:	45 31 ed             	xor    r13d,r13d
  24d50b:	89 55 40             	mov    DWORD PTR [rbp+0x40],edx
  24d50e:	89 7d 3c             	mov    DWORD PTR [rbp+0x3c],edi
  24d511:	01 d7                	add    edi,edx
  24d513:	41 89 fe             	mov    r14d,edi
  24d516:	48 8b 7d 10          	mov    rdi,QWORD PTR [rbp+0x10]
  24d51a:	49 89 d8             	mov    r8,rbx
  24d51d:	31 c9                	xor    ecx,ecx
  24d51f:	44 89 f2             	mov    edx,r14d
  24d522:	48 8d b5 80 00 00 00 	lea    rsi,[rbp+0x80]
  24d529:	e8 00 00 00 00       	call   24d52e <_nv011664rm+0x74e>	24d52a: R_X86_64_PC32	_nv050460rm-0x4
  24d52e:	41 89 c7             	mov    r15d,eax
  24d531:	85 c0                	test   eax,eax
  24d533:	0f 85 a5 0e 00 00    	jne    24e3de <_nv011664rm+0x15fe>
  24d539:	8b 8d 80 00 00 00    	mov    ecx,DWORD PTR [rbp+0x80]
  24d53f:	83 e1 0f             	and    ecx,0xf
  24d542:	0f 84 f8 08 00 00    	je     24de40 <_nv011664rm+0x1060>
  24d548:	83 f9 02             	cmp    ecx,0x2
  24d54b:	0f 84 c2 0c 00 00    	je     24e213 <_nv011664rm+0x1433>
  24d551:	83 f9 03             	cmp    ecx,0x3
  24d554:	0f 84 5e 0c 00 00    	je     24e1b8 <_nv011664rm+0x13d8>
  24d55a:	83 f9 01             	cmp    ecx,0x1
  24d55d:	0f 84 dd 0b 00 00    	je     24e140 <_nv011664rm+0x1360>
  24d563:	44 89 ea             	mov    edx,r13d
  24d566:	be 00 11 34 25       	mov    esi,0x25341100
  24d56b:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24d570:	31 c0                	xor    eax,eax
  24d572:	e8 00 00 00 00       	call   24d577 <_nv011664rm+0x797>	24d573: R_X86_64_PC32	_nv039914rm-0x4
  24d577:	41 bf 40 00 00 00    	mov    r15d,0x40
  24d57d:	e9 be 04 00 00       	jmp    24da40 <_nv011664rm+0xc60>
  24d582:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24d588:	80 f9 01             	cmp    cl,0x1
  24d58b:	0f 85 9f 0f 00 00    	jne    24e530 <_nv011664rm+0x1750>
  24d591:	0f b7 85 c4 00 00 00 	movzx  eax,WORD PTR [rbp+0xc4]
  24d598:	8b 95 c4 00 00 00    	mov    edx,DWORD PTR [rbp+0xc4]
  24d59e:	66 89 83 90 03 00 00 	mov    WORD PTR [rbx+0x390],ax
  24d5a5:	8b 85 b0 00 00 00    	mov    eax,DWORD PTR [rbp+0xb0]
  24d5ab:	a8 20                	test   al,0x20
  24d5ad:	0f 95 83 c0 03 00 00 	setne  BYTE PTR [rbx+0x3c0]
  24d5b4:	74 0b                	je     24d5c1 <_nv011664rm+0x7e1>
  24d5b6:	89 c1                	mov    ecx,eax
  24d5b8:	c0 e9 07             	shr    cl,0x7
  24d5bb:	88 8b c1 03 00 00    	mov    BYTE PTR [rbx+0x3c1],cl
  24d5c1:	a8 40                	test   al,0x40
  24d5c3:	8b 85 cc 00 00 00    	mov    eax,DWORD PTR [rbp+0xcc]
  24d5c9:	0f 95 83 92 03 00 00 	setne  BYTE PTR [rbx+0x392]
  24d5d0:	0f 85 4a 08 00 00    	jne    24de20 <_nv011664rm+0x1040>
  24d5d6:	8b 8d c8 00 00 00    	mov    ecx,DWORD PTR [rbp+0xc8]
  24d5dc:	89 8b 94 03 00 00    	mov    DWORD PTR [rbx+0x394],ecx
  24d5e2:	f6 c4 08             	test   ah,0x8
  24d5e5:	0f 95 83 c6 03 00 00 	setne  BYTE PTR [rbx+0x3c6]
  24d5ec:	0f 84 fe 09 00 00    	je     24dff0 <_nv011664rm+0x1210>
  24d5f2:	89 c1                	mov    ecx,eax
  24d5f4:	c1 e9 0c             	shr    ecx,0xc
  24d5f7:	66 89 8b c8 03 00 00 	mov    WORD PTR [rbx+0x3c8],cx
  24d5fe:	8b 8d 10 01 00 00    	mov    ecx,DWORD PTR [rbp+0x110]
  24d604:	66 89 8b ca 03 00 00 	mov    WORD PTR [rbx+0x3ca],cx
  24d60b:	48 b9 ff 00 00 00 00 00 ff 00 	movabs rcx,0xff0000000000ff
  24d615:	48 23 8b c0 03 00 00 	and    rcx,QWORD PTR [rbx+0x3c0]
  24d61c:	0f 84 be 09 00 00    	je     24dfe0 <_nv011664rm+0x1200>
  24d622:	89 d1                	mov    ecx,edx
  24d624:	c1 ea 18             	shr    edx,0x18
  24d627:	c1 e9 10             	shr    ecx,0x10
  24d62a:	66 89 93 c4 03 00 00 	mov    WORD PTR [rbx+0x3c4],dx
  24d631:	66 81 e1 ff 00       	and    cx,0xff
  24d636:	66 89 8b c2 03 00 00 	mov    WORD PTR [rbx+0x3c2],cx
  24d63d:	8b 95 d0 00 00 00    	mov    edx,DWORD PTR [rbp+0xd0]
  24d643:	80 7d 38 41          	cmp    BYTE PTR [rbp+0x38],0x41
  24d647:	c6 83 20 03 00 00 00 	mov    BYTE PTR [rbx+0x320],0x0
  24d64e:	c6 83 28 03 00 00 02 	mov    BYTE PTR [rbx+0x328],0x2
  24d655:	89 93 98 03 00 00    	mov    DWORD PTR [rbx+0x398],edx
  24d65b:	48 8b 95 f4 00 00 00 	mov    rdx,QWORD PTR [rbp+0xf4]
  24d662:	c6 83 24 03 00 00 ff 	mov    BYTE PTR [rbx+0x324],0xff
  24d669:	48 89 93 9c 03 00 00 	mov    QWORD PTR [rbx+0x39c],rdx
  24d670:	48 8b 95 14 01 00 00 	mov    rdx,QWORD PTR [rbp+0x114]
  24d677:	c6 83 38 03 00 00 02 	mov    BYTE PTR [rbx+0x338],0x2
  24d67e:	48 89 93 a4 03 00 00 	mov    QWORD PTR [rbx+0x3a4],rdx
  24d685:	48 c7 83 2c 03 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x32c],0x0
  24d690:	c6 83 34 03 00 00 ff 	mov    BYTE PTR [rbx+0x334],0xff
  24d697:	c6 83 48 03 00 00 02 	mov    BYTE PTR [rbx+0x348],0x2
  24d69e:	48 c7 83 4c 03 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x34c],0x0
  24d6a9:	48 c7 83 3c 03 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x33c],0x0
  24d6b4:	c6 83 44 03 00 00 ff 	mov    BYTE PTR [rbx+0x344],0xff
  24d6bb:	0f 86 83 00 00 00    	jbe    24d744 <_nv011664rm+0x964>
  24d6c1:	f6 c4 01             	test   ah,0x1
  24d6c4:	0f 95 83 20 03 00 00 	setne  BYTE PTR [rbx+0x320]
  24d6cb:	74 63                	je     24d730 <_nv011664rm+0x950>
  24d6cd:	8b 95 fc 00 00 00    	mov    edx,DWORD PTR [rbp+0xfc]
  24d6d3:	0f b7 c2             	movzx  eax,dx
  24d6d6:	c1 ea 10             	shr    edx,0x10
  24d6d9:	69 c0 e8 03 00 00    	imul   eax,eax,0x3e8
  24d6df:	88 93 24 03 00 00    	mov    BYTE PTR [rbx+0x324],dl
  24d6e5:	8b 95 00 01 00 00    	mov    edx,DWORD PTR [rbp+0x100]
  24d6eb:	c1 e8 05             	shr    eax,0x5
  24d6ee:	89 83 30 03 00 00    	mov    DWORD PTR [rbx+0x330],eax
  24d6f4:	0f b7 c2             	movzx  eax,dx
  24d6f7:	c1 ea 10             	shr    edx,0x10
  24d6fa:	69 c0 e8 03 00 00    	imul   eax,eax,0x3e8
  24d700:	88 93 34 03 00 00    	mov    BYTE PTR [rbx+0x334],dl
  24d706:	8b 95 04 01 00 00    	mov    edx,DWORD PTR [rbp+0x104]
  24d70c:	c1 e8 05             	shr    eax,0x5
  24d70f:	89 83 40 03 00 00    	mov    DWORD PTR [rbx+0x340],eax
  24d715:	0f b7 c2             	movzx  eax,dx
  24d718:	c1 ea 10             	shr    edx,0x10
  24d71b:	69 c0 e8 03 00 00    	imul   eax,eax,0x3e8
  24d721:	88 93 44 03 00 00    	mov    BYTE PTR [rbx+0x344],dl
  24d727:	c1 e8 05             	shr    eax,0x5
  24d72a:	89 83 50 03 00 00    	mov    DWORD PTR [rbx+0x350],eax
  24d730:	80 7d 38 5a          	cmp    BYTE PTR [rbp+0x38],0x5a
  24d734:	76 0e                	jbe    24d744 <_nv011664rm+0x964>
  24d736:	48 8b 85 1c 01 00 00 	mov    rax,QWORD PTR [rbp+0x11c]
  24d73d:	48 89 83 ac 03 00 00 	mov    QWORD PTR [rbx+0x3ac],rax
  24d744:	31 c0                	xor    eax,eax
  24d746:	e9 45 fc ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24d74b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24d750:	80 f9 05             	cmp    cl,0x5
  24d753:	0f 84 17 04 00 00    	je     24db70 <_nv011664rm+0xd90>
  24d759:	80 f9 06             	cmp    cl,0x6
  24d75c:	0f 85 ce 0d 00 00    	jne    24e530 <_nv011664rm+0x1750>
  24d762:	8b 55 08             	mov    edx,DWORD PTR [rbp+0x8]
  24d765:	48 8d b5 b0 00 00 00 	lea    rsi,[rbp+0xb0]
  24d76c:	48 89 df             	mov    rdi,rbx
  24d76f:	e8 00 00 00 00       	call   24d774 <_nv011664rm+0x994>	24d770: R_X86_64_PC32	.text+0x24bb2c
  24d774:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24d77a:	88 83 88 03 00 00    	mov    BYTE PTR [rbx+0x388],al
  24d780:	f6 85 b0 00 00 00 80 	test   BYTE PTR [rbp+0xb0],0x80
  24d787:	0f 85 73 06 00 00    	jne    24de00 <_nv011664rm+0x1020>
  24d78d:	c1 e8 08             	shr    eax,0x8
  24d790:	c6 83 8a 03 00 00 00 	mov    BYTE PTR [rbx+0x38a],0x0
  24d797:	66 89 83 8c 03 00 00 	mov    WORD PTR [rbx+0x38c],ax
  24d79e:	c6 83 30 03 00 00 fb 	mov    BYTE PTR [rbx+0x330],0xfb
  24d7a5:	b8 07 00 00 00       	mov    eax,0x7
  24d7aa:	e9 e1 fb ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24d7af:	90                   	nop
  24d7b0:	80 f9 11             	cmp    cl,0x11
  24d7b3:	0f 84 3f 03 00 00    	je     24daf8 <_nv011664rm+0xd18>
  24d7b9:	0f 87 01 01 00 00    	ja     24d8c0 <_nv011664rm+0xae0>
  24d7bf:	80 f9 0a             	cmp    cl,0xa
  24d7c2:	0f 84 b8 04 00 00    	je     24dc80 <_nv011664rm+0xea0>
  24d7c8:	80 f9 10             	cmp    cl,0x10
  24d7cb:	0f 85 7f 01 00 00    	jne    24d950 <_nv011664rm+0xb70>
  24d7d1:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24d7d7:	b9 ff 00 00 00       	mov    ecx,0xff
  24d7dc:	0f b6 d0             	movzx  edx,al
  24d7df:	66 89 93 32 03 00 00 	mov    WORD PTR [rbx+0x332],dx
  24d7e6:	89 c2                	mov    edx,eax
  24d7e8:	c1 ea 08             	shr    edx,0x8
  24d7eb:	83 e2 01             	and    edx,0x1
  24d7ee:	88 93 34 03 00 00    	mov    BYTE PTR [rbx+0x334],dl
  24d7f4:	89 c2                	mov    edx,eax
  24d7f6:	c1 ea 09             	shr    edx,0x9
  24d7f9:	83 e2 01             	and    edx,0x1
  24d7fc:	88 93 37 03 00 00    	mov    BYTE PTR [rbx+0x337],dl
  24d802:	89 c2                	mov    edx,eax
  24d804:	c1 ea 0b             	shr    edx,0xb
  24d807:	f6 c4 04             	test   ah,0x4
  24d80a:	0f b6 d2             	movzx  edx,dl
  24d80d:	0f 44 d1             	cmove  edx,ecx
  24d810:	a9 00 00 08 00       	test   eax,0x80000
  24d815:	0f 95 83 3a 03 00 00 	setne  BYTE PTR [rbx+0x33a]
  24d81c:	66 89 93 38 03 00 00 	mov    WORD PTR [rbx+0x338],dx
  24d823:	8b 95 c8 00 00 00    	mov    edx,DWORD PTR [rbp+0xc8]
  24d829:	0f 84 79 05 00 00    	je     24dda8 <_nv011664rm+0xfc8>
  24d82f:	89 c1                	mov    ecx,eax
  24d831:	c1 e9 14             	shr    ecx,0x14
  24d834:	66 81 e1 ff 00       	and    cx,0xff
  24d839:	66 89 8b 3c 03 00 00 	mov    WORD PTR [rbx+0x33c],cx
  24d840:	89 d1                	mov    ecx,edx
  24d842:	c1 e9 10             	shr    ecx,0x10
  24d845:	66 81 e1 ff 00       	and    cx,0xff
  24d84a:	66 89 8b 3e 03 00 00 	mov    WORD PTR [rbx+0x33e],cx
  24d851:	89 d1                	mov    ecx,edx
  24d853:	c1 e9 18             	shr    ecx,0x18
  24d856:	66 89 8b 40 03 00 00 	mov    WORD PTR [rbx+0x340],cx
  24d85d:	8b 8d f4 00 00 00    	mov    ecx,DWORD PTR [rbp+0xf4]
  24d863:	88 93 35 03 00 00    	mov    BYTE PTR [rbx+0x335],dl
  24d869:	0f b6 d6             	movzx  edx,dh
  24d86c:	66 89 93 30 03 00 00 	mov    WORD PTR [rbx+0x330],dx
  24d873:	89 ca                	mov    edx,ecx
  24d875:	83 e2 03             	and    edx,0x3
  24d878:	83 fa 01             	cmp    edx,0x1
  24d87b:	0f 84 6f 08 00 00    	je     24e0f0 <_nv011664rm+0x1310>
  24d881:	80 fa 02             	cmp    dl,0x2
  24d884:	0f 84 06 08 00 00    	je     24e090 <_nv011664rm+0x12b0>
  24d88a:	84 d2                	test   dl,dl
  24d88c:	0f 84 6e 08 00 00    	je     24e100 <_nv011664rm+0x1320>
  24d892:	89 ca                	mov    edx,ecx
  24d894:	be 00 10 68 22       	mov    esi,0x22681000
  24d899:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24d89e:	31 c0                	xor    eax,eax
  24d8a0:	83 e2 03             	and    edx,0x3
  24d8a3:	49 89 dc             	mov    r12,rbx
  24d8a6:	41 bf 40 00 00 00    	mov    r15d,0x40
  24d8ac:	e8 00 00 00 00       	call   24d8b1 <_nv011664rm+0xad1>	24d8ad: R_X86_64_PC32	_nv039914rm-0x4
  24d8b1:	e9 8a 01 00 00       	jmp    24da40 <_nv011664rm+0xc60>
  24d8b6:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  24d8c0:	80 f9 12             	cmp    cl,0x12
  24d8c3:	0f 84 87 03 00 00    	je     24dc50 <_nv011664rm+0xe70>
  24d8c9:	80 f9 13             	cmp    cl,0x13
  24d8cc:	0f 85 5e 0c 00 00    	jne    24e530 <_nv011664rm+0x1750>
  24d8d2:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24d8d8:	0f b6 d0             	movzx  edx,al
  24d8db:	66 89 93 20 03 00 00 	mov    WORD PTR [rbx+0x320],dx
  24d8e2:	89 c2                	mov    edx,eax
  24d8e4:	66 c1 ea 08          	shr    dx,0x8
  24d8e8:	66 89 93 22 03 00 00 	mov    WORD PTR [rbx+0x322],dx
  24d8ef:	8b 95 c8 00 00 00    	mov    edx,DWORD PTR [rbp+0xc8]
  24d8f5:	89 d1                	mov    ecx,edx
  24d8f7:	83 e1 01             	and    ecx,0x1
  24d8fa:	88 8b 4e 03 00 00    	mov    BYTE PTR [rbx+0x34e],cl
  24d900:	84 c9                	test   cl,cl
  24d902:	0f 85 c0 04 00 00    	jne    24ddc8 <_nv011664rm+0xfe8>
  24d908:	c7 83 50 03 00 00 00 10 00 10 	mov    DWORD PTR [rbx+0x350],0x10001000
  24d912:	48 ba ff 00 00 00 00 00 ff 00 	movabs rdx,0xff0000000000ff
  24d91c:	48 23 93 48 03 00 00 	and    rdx,QWORD PTR [rbx+0x348]
  24d923:	0f 84 d7 06 00 00    	je     24e000 <_nv011664rm+0x1220>
  24d929:	89 c2                	mov    edx,eax
  24d92b:	c1 e8 18             	shr    eax,0x18
  24d92e:	c1 ea 10             	shr    edx,0x10
  24d931:	66 89 83 4c 03 00 00 	mov    WORD PTR [rbx+0x34c],ax
  24d938:	b8 1c 00 00 00       	mov    eax,0x1c
  24d93d:	66 81 e2 ff 00       	and    dx,0xff
  24d942:	66 89 93 4a 03 00 00 	mov    WORD PTR [rbx+0x34a],dx
  24d949:	e9 42 fa ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24d94e:	66 90                	xchg   ax,ax
  24d950:	80 f9 09             	cmp    cl,0x9
  24d953:	0f 85 d7 0b 00 00    	jne    24e530 <_nv011664rm+0x1750>
  24d959:	0f b7 85 c4 00 00 00 	movzx  eax,WORD PTR [rbp+0xc4]
  24d960:	66 89 83 3c 03 00 00 	mov    WORD PTR [rbx+0x33c],ax
  24d967:	f6 85 c6 00 00 00 01 	test   BYTE PTR [rbp+0xc6],0x1
  24d96e:	0f 84 74 04 00 00    	je     24dde8 <_nv011664rm+0x1008>
  24d974:	8b 85 c8 00 00 00    	mov    eax,DWORD PTR [rbp+0xc8]
  24d97a:	48 8b 95 cc 00 00 00 	mov    rdx,QWORD PTR [rbp+0xcc]
  24d981:	c7 83 28 03 00 00 01 00 00 00 	mov    DWORD PTR [rbx+0x328],0x1
  24d98b:	66 89 83 2c 03 00 00 	mov    WORD PTR [rbx+0x32c],ax
  24d992:	c1 e8 10             	shr    eax,0x10
  24d995:	89 83 38 03 00 00    	mov    DWORD PTR [rbx+0x338],eax
  24d99b:	b8 0a 00 00 00       	mov    eax,0xa
  24d9a0:	48 89 93 30 03 00 00 	mov    QWORD PTR [rbx+0x330],rdx
  24d9a7:	e9 e4 f9 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24d9ac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24d9b0:	3c 03                	cmp    al,0x3
  24d9b2:	75 6c                	jne    24da20 <_nv011664rm+0xc40>
  24d9b4:	8b 85 f0 00 00 00    	mov    eax,DWORD PTR [rbp+0xf0]
  24d9ba:	c6 83 45 02 00 00 03 	mov    BYTE PTR [rbx+0x245],0x3
  24d9c1:	88 83 46 02 00 00    	mov    BYTE PTR [rbx+0x246],al
  24d9c7:	e9 6d fa ff ff       	jmp    24d439 <_nv011664rm+0x659>
  24d9cc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24d9d0:	48 8d 7b 46          	lea    rdi,[rbx+0x46]
  24d9d4:	ba 06 00 00 00       	mov    edx,0x6
  24d9d9:	31 f6                	xor    esi,esi
  24d9db:	88 4d 40             	mov    BYTE PTR [rbp+0x40],cl
  24d9de:	e8 00 00 00 00       	call   24d9e3 <_nv011664rm+0xc03>	24d9df: R_X86_64_PC32	_nv044122rm-0x4
  24d9e3:	0f b6 4d 40          	movzx  ecx,BYTE PTR [rbp+0x40]
  24d9e7:	e9 47 f9 ff ff       	jmp    24d333 <_nv011664rm+0x553>
  24d9ec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24d9f0:	88 83 44 02 00 00    	mov    BYTE PTR [rbx+0x244],al
  24d9f6:	84 c0                	test   al,al
  24d9f8:	0f 85 fe f9 ff ff    	jne    24d3fc <_nv011664rm+0x61c>
  24d9fe:	31 d2                	xor    edx,edx
  24da00:	be 00 10 15 24       	mov    esi,0x24151000
  24da05:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24da0a:	49 89 dc             	mov    r12,rbx
  24da0d:	e8 00 00 00 00       	call   24da12 <_nv011664rm+0xc32>	24da0e: R_X86_64_PC32	_nv039914rm-0x4
  24da12:	41 bf 40 00 00 00    	mov    r15d,0x40
  24da18:	eb 26                	jmp    24da40 <_nv011664rm+0xc60>
  24da1a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24da20:	8b 95 f0 00 00 00    	mov    edx,DWORD PTR [rbp+0xf0]
  24da26:	be 00 10 46 24       	mov    esi,0x24461000
  24da2b:	31 c0                	xor    eax,eax
  24da2d:	49 89 dc             	mov    r12,rbx
  24da30:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24da35:	41 bf 40 00 00 00    	mov    r15d,0x40
  24da3b:	e8 00 00 00 00       	call   24da40 <_nv011664rm+0xc60>	24da3c: R_X86_64_PC32	_nv039914rm-0x4
  24da40:	4c 89 e7             	mov    rdi,r12
  24da43:	e8 00 00 00 00       	call   24da48 <_nv011664rm+0xc68>	24da44: R_X86_64_PC32	_nv044118rm-0x4
  24da48:	5b                   	pop    rbx
  24da49:	44 89 f8             	mov    eax,r15d
  24da4c:	41 5c                	pop    r12
  24da4e:	41 5d                	pop    r13
  24da50:	41 5e                	pop    r14
  24da52:	41 5f                	pop    r15
  24da54:	48 81 c5 a0 01 00 00 	add    rbp,0x1a0
  24da5b:	c3                   	ret    
  24da5c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24da60:	89 c2                	mov    edx,eax
  24da62:	be 00 10 a5 20       	mov    esi,0x20a51000
  24da67:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24da6c:	31 c0                	xor    eax,eax
  24da6e:	e8 00 00 00 00       	call   24da73 <_nv011664rm+0xc93>	24da6f: R_X86_64_PC32	_nv039914rm-0x4
  24da73:	eb cb                	jmp    24da40 <_nv011664rm+0xc60>
  24da75:	0f 1f 00             	nop    DWORD PTR [rax]
  24da78:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24da7c: R_X86_64_32S	.rodata+0x22012e0
  24da80:	e9 b3 f6 ff ff       	jmp    24d138 <_nv011664rm+0x358>
  24da85:	0f 1f 00             	nop    DWORD PTR [rax]
  24da88:	8b 85 f0 00 00 00    	mov    eax,DWORD PTR [rbp+0xf0]
  24da8e:	c6 83 45 02 00 00 02 	mov    BYTE PTR [rbx+0x245],0x2
  24da95:	88 83 46 02 00 00    	mov    BYTE PTR [rbx+0x246],al
  24da9b:	e9 99 f9 ff ff       	jmp    24d439 <_nv011664rm+0x659>
  24daa0:	c6 83 45 02 00 00 00 	mov    BYTE PTR [rbx+0x245],0x0
  24daa7:	e9 8d f9 ff ff       	jmp    24d439 <_nv011664rm+0x659>
  24daac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24dab0:	41 bf 51 00 00 00    	mov    r15d,0x51
  24dab6:	eb 88                	jmp    24da40 <_nv011664rm+0xc60>
  24dab8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24dac0:	89 c2                	mov    edx,eax
  24dac2:	be 00 10 58 20       	mov    esi,0x20581000
  24dac7:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24dacc:	31 c0                	xor    eax,eax
  24dace:	e8 00 00 00 00       	call   24dad3 <_nv011664rm+0xcf3>	24dacf: R_X86_64_PC32	_nv039914rm-0x4
  24dad3:	e9 68 ff ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24dad8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24dae0:	8b b5 90 01 00 00    	mov    esi,DWORD PTR [rbp+0x190]
  24dae6:	4c 89 ef             	mov    rdi,r13
  24dae9:	e8 00 00 00 00       	call   24daee <_nv011664rm+0xd0e>	24daea: R_X86_64_PC32	_nv015937rm-0x4
  24daee:	e9 63 f7 ff ff       	jmp    24d256 <_nv011664rm+0x476>
  24daf3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24daf8:	8b 55 08             	mov    edx,DWORD PTR [rbp+0x8]
  24dafb:	48 8d b5 b0 00 00 00 	lea    rsi,[rbp+0xb0]
  24db02:	48 89 df             	mov    rdi,rbx
  24db05:	e8 00 00 00 00       	call   24db0a <_nv011664rm+0xd2a>	24db06: R_X86_64_PC32	.text+0x24bb2c
  24db0a:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24db10:	89 83 40 03 00 00    	mov    DWORD PTR [rbx+0x340],eax
  24db16:	8b 85 c8 00 00 00    	mov    eax,DWORD PTR [rbp+0xc8]
  24db1c:	0f b6 d0             	movzx  edx,al
  24db1f:	0f b6 c4             	movzx  eax,ah
  24db22:	66 89 83 46 03 00 00 	mov    WORD PTR [rbx+0x346],ax
  24db29:	b8 10 00 00 00       	mov    eax,0x10
  24db2e:	66 89 93 44 03 00 00 	mov    WORD PTR [rbx+0x344],dx
  24db35:	e9 56 f8 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24db3a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24db40:	0f b7 85 c4 00 00 00 	movzx  eax,WORD PTR [rbp+0xc4]
  24db47:	66 89 83 20 03 00 00 	mov    WORD PTR [rbx+0x320],ax
  24db4e:	0f b7 85 c6 00 00 00 	movzx  eax,WORD PTR [rbp+0xc6]
  24db55:	83 e0 01             	and    eax,0x1
  24db58:	88 83 22 03 00 00    	mov    BYTE PTR [rbx+0x322],al
  24db5e:	b8 03 00 00 00       	mov    eax,0x3
  24db63:	e9 28 f8 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24db68:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24db70:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24db76:	a9 00 00 01 00       	test   eax,0x10000
  24db7b:	88 83 20 03 00 00    	mov    BYTE PTR [rbx+0x320],al
  24db81:	0f 95 83 22 03 00 00 	setne  BYTE PTR [rbx+0x322]
  24db88:	74 13                	je     24db9d <_nv011664rm+0xdbd>
  24db8a:	8b 95 c8 00 00 00    	mov    edx,DWORD PTR [rbp+0xc8]
  24db90:	88 a3 21 03 00 00    	mov    BYTE PTR [rbx+0x321],ah
  24db96:	66 89 93 24 03 00 00 	mov    WORD PTR [rbx+0x324],dx
  24db9d:	a9 00 00 02 00       	test   eax,0x20000
  24dba2:	0f 95 83 26 03 00 00 	setne  BYTE PTR [rbx+0x326]
  24dba9:	0f 84 e1 01 00 00    	je     24dd90 <_nv011664rm+0xfb0>
  24dbaf:	c1 e8 18             	shr    eax,0x18
  24dbb2:	88 83 27 03 00 00    	mov    BYTE PTR [rbx+0x327],al
  24dbb8:	b8 04 00 00 00       	mov    eax,0x4
  24dbbd:	e9 ce f7 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24dbc2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24dbc8:	0f b7 85 c4 00 00 00 	movzx  eax,WORD PTR [rbp+0xc4]
  24dbcf:	66 89 83 20 03 00 00 	mov    WORD PTR [rbx+0x320],ax
  24dbd6:	b8 09 00 00 00       	mov    eax,0x9
  24dbdb:	e9 b0 f7 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24dbe0:	8b 55 08             	mov    edx,DWORD PTR [rbp+0x8]
  24dbe3:	48 8d b5 b0 00 00 00 	lea    rsi,[rbp+0xb0]
  24dbea:	48 89 df             	mov    rdi,rbx
  24dbed:	e8 00 00 00 00       	call   24dbf2 <_nv011664rm+0xe12>	24dbee: R_X86_64_PC32	.text+0x24bb2c
  24dbf2:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24dbf8:	8b 95 c8 00 00 00    	mov    edx,DWORD PTR [rbp+0xc8]
  24dbfe:	89 83 30 03 00 00    	mov    DWORD PTR [rbx+0x330],eax
  24dc04:	0f b7 85 c8 00 00 00 	movzx  eax,WORD PTR [rbp+0xc8]
  24dc0b:	66 89 83 34 03 00 00 	mov    WORD PTR [rbx+0x334],ax
  24dc12:	89 d0                	mov    eax,edx
  24dc14:	c1 e8 10             	shr    eax,0x10
  24dc17:	83 e0 01             	and    eax,0x1
  24dc1a:	f6 85 b0 00 00 00 40 	test   BYTE PTR [rbp+0xb0],0x40
  24dc21:	88 83 36 03 00 00    	mov    BYTE PTR [rbx+0x336],al
  24dc27:	b8 01 00 00 00       	mov    eax,0x1
  24dc2c:	0f 95 83 37 03 00 00 	setne  BYTE PTR [rbx+0x337]
  24dc33:	0f 84 57 f7 ff ff    	je     24d390 <_nv011664rm+0x5b0>
  24dc39:	c1 ea 18             	shr    edx,0x18
  24dc3c:	88 93 38 03 00 00    	mov    BYTE PTR [rbx+0x338],dl
  24dc42:	e9 49 f7 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24dc47:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  24dc50:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24dc56:	89 83 24 03 00 00    	mov    DWORD PTR [rbx+0x324],eax
  24dc5c:	8b 85 c8 00 00 00    	mov    eax,DWORD PTR [rbp+0xc8]
  24dc62:	89 83 20 03 00 00    	mov    DWORD PTR [rbx+0x320],eax
  24dc68:	8b 85 cc 00 00 00    	mov    eax,DWORD PTR [rbp+0xcc]
  24dc6e:	88 83 28 03 00 00    	mov    BYTE PTR [rbx+0x328],al
  24dc74:	b8 1b 00 00 00       	mov    eax,0x1b
  24dc79:	e9 12 f7 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24dc7e:	66 90                	xchg   ax,ax
  24dc80:	48 8b 4d 20          	mov    rcx,QWORD PTR [rbp+0x20]
  24dc84:	8b 55 08             	mov    edx,DWORD PTR [rbp+0x8]
  24dc87:	48 8d b5 b0 00 00 00 	lea    rsi,[rbp+0xb0]
  24dc8e:	48 89 df             	mov    rdi,rbx
  24dc91:	4c 8b 81 20 1e 00 00 	mov    r8,QWORD PTR [rcx+0x1e20]
  24dc98:	e8 00 00 00 00       	call   24dc9d <_nv011664rm+0xebd>	24dc99: R_X86_64_PC32	.text+0x24bb2c
  24dc9d:	0f b6 85 b0 00 00 00 	movzx  eax,BYTE PTR [rbp+0xb0]
  24dca4:	ba 01 00 00 00       	mov    edx,0x1
  24dca9:	48 89 cf             	mov    rdi,rcx
  24dcac:	4c 89 c6             	mov    rsi,r8
  24dcaf:	c0 e8 07             	shr    al,0x7
  24dcb2:	88 83 40 03 00 00    	mov    BYTE PTR [rbx+0x340],al
  24dcb8:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24dcbe:	89 83 32 03 00 00    	mov    DWORD PTR [rbx+0x332],eax
  24dcc4:	8b 85 c8 00 00 00    	mov    eax,DWORD PTR [rbp+0xc8]
  24dcca:	88 83 31 03 00 00    	mov    BYTE PTR [rbx+0x331],al
  24dcd0:	e8 00 00 00 00       	call   24dcd5 <_nv011664rm+0xef5>	24dcd1: R_X86_64_PC32	_nv051112rm-0x4
  24dcd5:	88 83 43 03 00 00    	mov    BYTE PTR [rbx+0x343],al
  24dcdb:	3c ff                	cmp    al,0xff
  24dcdd:	0f 84 16 07 00 00    	je     24e3f9 <_nv011664rm+0x1619>
  24dce3:	8b 85 b4 00 00 00    	mov    eax,DWORD PTR [rbp+0xb4]
  24dce9:	8b 95 d8 00 00 00    	mov    edx,DWORD PTR [rbp+0xd8]
  24dcef:	88 83 48 03 00 00    	mov    BYTE PTR [rbx+0x348],al
  24dcf5:	8b 85 c8 00 00 00    	mov    eax,DWORD PTR [rbp+0xc8]
  24dcfb:	88 a3 49 03 00 00    	mov    BYTE PTR [rbx+0x349],ah
  24dd01:	0f b7 85 cc 00 00 00 	movzx  eax,WORD PTR [rbp+0xcc]
  24dd08:	66 89 83 4a 03 00 00 	mov    WORD PTR [rbx+0x34a],ax
  24dd0f:	89 d0                	mov    eax,edx
  24dd11:	c1 e8 06             	shr    eax,0x6
  24dd14:	83 e0 01             	and    eax,0x1
  24dd17:	81 e2 80 00 00 00    	and    edx,0x80
  24dd1d:	88 83 30 03 00 00    	mov    BYTE PTR [rbx+0x330],al
  24dd23:	0f 95 83 4c 03 00 00 	setne  BYTE PTR [rbx+0x34c]
  24dd2a:	0f 85 10 03 00 00    	jne    24e040 <_nv011664rm+0x1260>
  24dd30:	8b 95 fc 00 00 00    	mov    edx,DWORD PTR [rbp+0xfc]
  24dd36:	b8 0b 00 00 00       	mov    eax,0xb
  24dd3b:	89 d1                	mov    ecx,edx
  24dd3d:	83 e1 01             	and    ecx,0x1
  24dd40:	88 8b 41 03 00 00    	mov    BYTE PTR [rbx+0x341],cl
  24dd46:	84 c9                	test   cl,cl
  24dd48:	0f 84 42 f6 ff ff    	je     24d390 <_nv011664rm+0x5b0>
  24dd4e:	c1 ea 18             	shr    edx,0x18
  24dd51:	88 93 42 03 00 00    	mov    BYTE PTR [rbx+0x342],dl
  24dd57:	e9 34 f6 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24dd5c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24dd60:	be 00 10 63 20       	mov    esi,0x20631000
  24dd65:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24dd6a:	31 c0                	xor    eax,eax
  24dd6c:	41 bf 40 00 00 00    	mov    r15d,0x40
  24dd72:	e8 00 00 00 00       	call   24dd77 <_nv011664rm+0xf97>	24dd73: R_X86_64_PC32	_nv039914rm-0x4
  24dd77:	e9 c4 fc ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24dd7c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24dd80:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24dd84: R_X86_64_32S	.rodata+0x22012f1
  24dd88:	e9 ab f3 ff ff       	jmp    24d138 <_nv011664rm+0x358>
  24dd8d:	0f 1f 00             	nop    DWORD PTR [rax]
  24dd90:	c6 83 27 03 00 00 ff 	mov    BYTE PTR [rbx+0x327],0xff
  24dd97:	b8 04 00 00 00       	mov    eax,0x4
  24dd9c:	e9 ef f5 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24dda1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  24dda8:	c7 83 3c 03 00 00 ff 00 ff 00 	mov    DWORD PTR [rbx+0x33c],0xff00ff
  24ddb2:	b9 ff ff ff ff       	mov    ecx,0xffffffff
  24ddb7:	66 89 8b 40 03 00 00 	mov    WORD PTR [rbx+0x340],cx
  24ddbe:	e9 9a fa ff ff       	jmp    24d85d <_nv011664rm+0xa7d>
  24ddc3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24ddc8:	d1 ea                	shr    edx,1
  24ddca:	66 89 93 50 03 00 00 	mov    WORD PTR [rbx+0x350],dx
  24ddd1:	8b 95 cc 00 00 00    	mov    edx,DWORD PTR [rbp+0xcc]
  24ddd7:	66 89 93 52 03 00 00 	mov    WORD PTR [rbx+0x352],dx
  24ddde:	e9 2f fb ff ff       	jmp    24d912 <_nv011664rm+0xb32>
  24dde3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24dde8:	c7 83 28 03 00 00 00 00 00 00 	mov    DWORD PTR [rbx+0x328],0x0
  24ddf2:	b8 0a 00 00 00       	mov    eax,0xa
  24ddf7:	e9 94 f5 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24ddfc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24de00:	c1 e8 08             	shr    eax,0x8
  24de03:	c6 83 8a 03 00 00 01 	mov    BYTE PTR [rbx+0x38a],0x1
  24de0a:	66 89 83 8c 03 00 00 	mov    WORD PTR [rbx+0x38c],ax
  24de11:	e9 88 f9 ff ff       	jmp    24d79e <_nv011664rm+0x9be>
  24de16:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  24de20:	88 83 94 03 00 00    	mov    BYTE PTR [rbx+0x394],al
  24de26:	e9 b7 f7 ff ff       	jmp    24d5e2 <_nv011664rm+0x802>
  24de2b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24de30:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24de34: R_X86_64_32S	.rodata+0x2201302
  24de38:	e9 fb f2 ff ff       	jmp    24d138 <_nv011664rm+0x358>
  24de3d:	0f 1f 00             	nop    DWORD PTR [rax]
  24de40:	41 83 c5 01          	add    r13d,0x1
  24de44:	44 03 75 00          	add    r14d,DWORD PTR [rbp+0x0]
  24de48:	44 38 6d 38          	cmp    BYTE PTR [rbp+0x38],r13b
  24de4c:	0f 87 c4 f6 ff ff    	ja     24d516 <_nv011664rm+0x736>
  24de52:	8b 45 7c             	mov    eax,DWORD PTR [rbp+0x7c]
  24de55:	44 89 fa             	mov    edx,r15d
  24de58:	48 8b 5d 08          	mov    rbx,QWORD PTR [rbp+0x8]
  24de5c:	44 8b 7d 48          	mov    r15d,DWORD PTR [rbp+0x48]
  24de60:	88 45 38             	mov    BYTE PTR [rbp+0x38],al
  24de63:	84 c0                	test   al,al
  24de65:	0f 84 d5 fb ff ff    	je     24da40 <_nv011664rm+0xc60>
  24de6b:	8b 45 78             	mov    eax,DWORD PTR [rbp+0x78]
  24de6e:	44 0f b6 f0          	movzx  r14d,al
  24de72:	3c 0c                	cmp    al,0xc
  24de74:	0f 86 62 06 00 00    	jbe    24e4dc <_nv011664rm+0x16fc>
  24de7a:	49 8d 84 24 c0 05 00 00 	lea    rax,[r12+0x5c0]
  24de82:	44 89 7d 30          	mov    DWORD PTR [rbp+0x30],r15d
  24de86:	44 0f b6 6d 70       	movzx  r13d,BYTE PTR [rbp+0x70]
  24de8b:	41 89 d7             	mov    r15d,edx
  24de8e:	48 89 45 08          	mov    QWORD PTR [rbp+0x8],rax
  24de92:	44 0f af 6d 00       	imul   r13d,DWORD PTR [rbp+0x0]
  24de97:	48 8d 83 80 04 00 00 	lea    rax,[rbx+0x480]
  24de9e:	44 89 75 00          	mov    DWORD PTR [rbp+0x0],r14d
  24dea2:	44 03 6d 40          	add    r13d,DWORD PTR [rbp+0x40]
  24dea6:	4d 89 e6             	mov    r14,r12
  24dea9:	49 89 dc             	mov    r12,rbx
  24deac:	44 03 6d 3c          	add    r13d,DWORD PTR [rbp+0x3c]
  24deb0:	48 8b 5d 10          	mov    rbx,QWORD PTR [rbp+0x10]
  24deb4:	48 89 45 18          	mov    QWORD PTR [rbp+0x18],rax
  24deb8:	eb 7f                	jmp    24df39 <_nv011664rm+0x1159>
  24deba:	41 c6 86 18 06 00 00 00 	mov    BYTE PTR [r14+0x618],0x0
  24dec2:	41 88 96 19 06 00 00 	mov    BYTE PTR [r14+0x619],dl
  24dec9:	48 8b 75 28          	mov    rsi,QWORD PTR [rbp+0x28]
  24decd:	48 8b 55 08          	mov    rdx,QWORD PTR [rbp+0x8]
  24ded1:	41 c6 86 c0 05 00 00 00 	mov    BYTE PTR [r14+0x5c0],0x0
  24ded9:	8b 85 a0 00 00 00    	mov    eax,DWORD PTR [rbp+0xa0]
  24dedf:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24dee3:	41 88 86 1a 06 00 00 	mov    BYTE PTR [r14+0x61a],al
  24deea:	8b 85 a4 00 00 00    	mov    eax,DWORD PTR [rbp+0xa4]
  24def0:	66 41 89 86 1c 06 00 00 	mov    WORD PTR [r14+0x61c],ax
  24def8:	e8 00 00 00 00       	call   24defd <_nv011664rm+0x111d>	24def9: R_X86_64_PC32	_nv043169rm-0x4
  24defd:	48 89 c6             	mov    rsi,rax
  24df00:	48 85 c0             	test   rax,rax
  24df03:	0f 84 05 06 00 00    	je     24e50e <_nv011664rm+0x172e>
  24df09:	49 8b 84 24 b0 04 00 00 	mov    rax,QWORD PTR [r12+0x4b0]
  24df11:	48 8b 7d 18          	mov    rdi,QWORD PTR [rbp+0x18]
  24df15:	44 89 fa             	mov    edx,r15d
  24df18:	e8 00 00 00 00       	call   24df1d <_nv011664rm+0x113d>	24df19: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  24df1d:	89 c1                	mov    ecx,eax
  24df1f:	85 c0                	test   eax,eax
  24df21:	0f 85 d4 05 00 00    	jne    24e4fb <_nv011664rm+0x171b>
  24df27:	41 83 c7 01          	add    r15d,0x1
  24df2b:	44 03 6d 00          	add    r13d,DWORD PTR [rbp+0x0]
  24df2f:	44 38 7d 38          	cmp    BYTE PTR [rbp+0x38],r15b
  24df33:	0f 86 44 05 00 00    	jbe    24e47d <_nv011664rm+0x169d>
  24df39:	31 c9                	xor    ecx,ecx
  24df3b:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24df3e: R_X86_64_32S	.rodata+0x2201237
  24df42:	44 89 ea             	mov    edx,r13d
  24df45:	48 89 df             	mov    rdi,rbx
  24df48:	48 8d b5 98 00 00 00 	lea    rsi,[rbp+0x98]
  24df4f:	e8 00 00 00 00       	call   24df54 <_nv011664rm+0x1174>	24df50: R_X86_64_PC32	_nv050460rm-0x4
  24df54:	89 c1                	mov    ecx,eax
  24df56:	85 c0                	test   eax,eax
  24df58:	0f 85 49 05 00 00    	jne    24e4a7 <_nv011664rm+0x16c7>
  24df5e:	8b 85 98 00 00 00    	mov    eax,DWORD PTR [rbp+0x98]
  24df64:	89 c1                	mov    ecx,eax
  24df66:	83 e1 07             	and    ecx,0x7
  24df69:	74 bc                	je     24df27 <_nv011664rm+0x1147>
  24df6b:	83 f9 01             	cmp    ecx,0x1
  24df6e:	0f 85 46 05 00 00    	jne    24e4ba <_nv011664rm+0x16da>
  24df74:	8b 95 a8 00 00 00    	mov    edx,DWORD PTR [rbp+0xa8]
  24df7a:	41 89 96 28 06 00 00 	mov    DWORD PTR [r14+0x628],edx
  24df81:	0f b7 95 ac 00 00 00 	movzx  edx,WORD PTR [rbp+0xac]
  24df88:	66 41 89 96 2c 06 00 00 	mov    WORD PTR [r14+0x62c],dx
  24df90:	8b 95 9c 00 00 00    	mov    edx,DWORD PTR [rbp+0x9c]
  24df96:	a8 08                	test   al,0x8
  24df98:	0f 84 1c ff ff ff    	je     24deba <_nv011664rm+0x10da>
  24df9e:	41 c6 86 18 06 00 00 01 	mov    BYTE PTR [r14+0x618],0x1
  24dfa6:	41 88 96 19 06 00 00 	mov    BYTE PTR [r14+0x619],dl
  24dfad:	e9 17 ff ff ff       	jmp    24dec9 <_nv011664rm+0x10e9>
  24dfb2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24dfb8:	89 c2                	mov    edx,eax
  24dfba:	be 00 10 2f 21       	mov    esi,0x212f1000
  24dfbf:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24dfc4:	31 c0                	xor    eax,eax
  24dfc6:	e8 00 00 00 00       	call   24dfcb <_nv011664rm+0x11eb>	24dfc7: R_X86_64_PC32	_nv039914rm-0x4
  24dfcb:	be 2f 21 00 00       	mov    esi,0x212f
  24dfd0:	44 89 ff             	mov    edi,r15d
  24dfd3:	e8 00 00 00 00       	call   24dfd8 <_nv011664rm+0x11f8>	24dfd4: R_X86_64_PC32	_nv039092rm-0x4
  24dfd8:	e9 63 fa ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24dfdd:	0f 1f 00             	nop    DWORD PTR [rax]
  24dfe0:	c7 83 c2 03 00 00 ff ff ff ff 	mov    DWORD PTR [rbx+0x3c2],0xffffffff
  24dfea:	e9 4e f6 ff ff       	jmp    24d63d <_nv011664rm+0x85d>
  24dfef:	90                   	nop
  24dff0:	c7 83 c8 03 00 00 00 10 00 10 	mov    DWORD PTR [rbx+0x3c8],0x10001000
  24dffa:	e9 0c f6 ff ff       	jmp    24d60b <_nv011664rm+0x82b>
  24dfff:	90                   	nop
  24e000:	c7 83 4a 03 00 00 ff ff ff ff 	mov    DWORD PTR [rbx+0x34a],0xffffffff
  24e00a:	b8 1c 00 00 00       	mov    eax,0x1c
  24e00f:	e9 7c f3 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24e014:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24e018:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24e01b:	49 89 dc             	mov    r12,rbx
  24e01e:	89 c1                	mov    ecx,eax
  24e020:	44 89 f2             	mov    edx,r14d
  24e023:	be 00 11 5d 21       	mov    esi,0x215d1100
  24e028:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e02d:	31 c0                	xor    eax,eax
  24e02f:	e8 00 00 00 00       	call   24e034 <_nv011664rm+0x1254>	24e030: R_X86_64_PC32	_nv039914rm-0x4
  24e034:	8b 4d 38             	mov    ecx,DWORD PTR [rbp+0x38]
  24e037:	41 89 cf             	mov    r15d,ecx
  24e03a:	e9 01 fa ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e03f:	90                   	nop
  24e040:	8b 95 f4 00 00 00    	mov    edx,DWORD PTR [rbp+0xf4]
  24e046:	89 d0                	mov    eax,edx
  24e048:	83 e0 03             	and    eax,0x3
  24e04b:	83 f8 01             	cmp    eax,0x1
  24e04e:	0f 84 4c 03 00 00    	je     24e3a0 <_nv011664rm+0x15c0>
  24e054:	3c 02                	cmp    al,0x2
  24e056:	0f 84 38 03 00 00    	je     24e394 <_nv011664rm+0x15b4>
  24e05c:	84 c0                	test   al,al
  24e05e:	0f 84 24 03 00 00    	je     24e388 <_nv011664rm+0x15a8>
  24e064:	83 e2 03             	and    edx,0x3
  24e067:	be 00 10 0f 22       	mov    esi,0x220f1000
  24e06c:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e071:	31 c0                	xor    eax,eax
  24e073:	e8 00 00 00 00       	call   24e078 <_nv011664rm+0x1298>	24e074: R_X86_64_PC32	_nv039914rm-0x4
  24e078:	49 89 dc             	mov    r12,rbx
  24e07b:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e081:	e9 ba f9 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e086:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  24e090:	c6 83 36 03 00 00 02 	mov    BYTE PTR [rbx+0x336],0x2
  24e097:	c1 e8 1c             	shr    eax,0x1c
  24e09a:	48 8d bb 48 03 00 00 	lea    rdi,[rbx+0x348]
  24e0a1:	31 f6                	xor    esi,esi
  24e0a3:	83 e0 01             	and    eax,0x1
  24e0a6:	48 89 7d 40          	mov    QWORD PTR [rbp+0x40],rdi
  24e0aa:	88 83 44 03 00 00    	mov    BYTE PTR [rbx+0x344],al
  24e0b0:	e8 00 00 00 00       	call   24e0b5 <_nv011664rm+0x12d5>	24e0b1: R_X86_64_PC32	_nv015929rm-0x4
  24e0b5:	48 8b 7d 40          	mov    rdi,QWORD PTR [rbp+0x40]
  24e0b9:	85 c0                	test   eax,eax
  24e0bb:	0f 85 94 02 00 00    	jne    24e355 <_nv011664rm+0x1575>
  24e0c1:	80 bb 44 03 00 00 00 	cmp    BYTE PTR [rbx+0x344],0x0
  24e0c8:	b8 0f 00 00 00       	mov    eax,0xf
  24e0cd:	0f 84 bd f2 ff ff    	je     24d390 <_nv011664rm+0x5b0>
  24e0d3:	8b b5 cc 00 00 00    	mov    esi,DWORD PTR [rbp+0xcc]
  24e0d9:	88 45 40             	mov    BYTE PTR [rbp+0x40],al
  24e0dc:	e8 00 00 00 00       	call   24e0e1 <_nv011664rm+0x1301>	24e0dd: R_X86_64_PC32	_nv015937rm-0x4
  24e0e1:	0f b6 45 40          	movzx  eax,BYTE PTR [rbp+0x40]
  24e0e5:	e9 a6 f2 ff ff       	jmp    24d390 <_nv011664rm+0x5b0>
  24e0ea:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24e0f0:	c6 83 36 03 00 00 01 	mov    BYTE PTR [rbx+0x336],0x1
  24e0f7:	eb 9e                	jmp    24e097 <_nv011664rm+0x12b7>
  24e0f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  24e100:	c6 83 36 03 00 00 00 	mov    BYTE PTR [rbx+0x336],0x0
  24e107:	eb 8e                	jmp    24e097 <_nv011664rm+0x12b7>
  24e109:	44 89 f2             	mov    edx,r14d
  24e10c:	be 00 10 59 24       	mov    esi,0x24591000
  24e111:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e116:	31 c0                	xor    eax,eax
  24e118:	e8 00 00 00 00       	call   24e11d <_nv011664rm+0x133d>	24e119: R_X86_64_PC32	_nv039914rm-0x4
  24e11d:	49 89 dc             	mov    r12,rbx
  24e120:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e126:	e9 15 f9 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e12b:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24e12e:	49 89 dc             	mov    r12,rbx
  24e131:	89 c1                	mov    ecx,eax
  24e133:	44 89 f2             	mov    edx,r14d
  24e136:	be 00 11 64 24       	mov    esi,0x24641100
  24e13b:	e9 e8 fe ff ff       	jmp    24e028 <_nv011664rm+0x1248>
  24e140:	8b 85 88 00 00 00    	mov    eax,DWORD PTR [rbp+0x88]
  24e146:	66 41 89 84 24 20 05 00 00 	mov    WORD PTR [r12+0x520],ax
  24e14f:	31 c0                	xor    eax,eax
  24e151:	48 8b 75 28          	mov    rsi,QWORD PTR [rbp+0x28]
  24e155:	48 8b 55 18          	mov    rdx,QWORD PTR [rbp+0x18]
  24e159:	41 88 84 24 90 04 00 00 	mov    BYTE PTR [r12+0x490],al
  24e161:	8b 85 84 00 00 00    	mov    eax,DWORD PTR [rbp+0x84]
  24e167:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24e16b:	41 88 84 24 b0 04 00 00 	mov    BYTE PTR [r12+0x4b0],al
  24e173:	e8 00 00 00 00       	call   24e178 <_nv011664rm+0x1398>	24e174: R_X86_64_PC32	_nv043166rm-0x4
  24e178:	48 89 c6             	mov    rsi,rax
  24e17b:	48 85 c0             	test   rax,rax
  24e17e:	0f 84 99 02 00 00    	je     24e41d <_nv011664rm+0x163d>
  24e184:	48 8b 45 08          	mov    rax,QWORD PTR [rbp+0x8]
  24e188:	48 8b 7d 30          	mov    rdi,QWORD PTR [rbp+0x30]
  24e18c:	44 89 ea             	mov    edx,r13d
  24e18f:	48 8b 80 58 02 00 00 	mov    rax,QWORD PTR [rax+0x258]
  24e196:	e8 00 00 00 00       	call   24e19b <_nv011664rm+0x13bb>	24e197: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  24e19b:	85 c0                	test   eax,eax
  24e19d:	0f 84 9d fc ff ff    	je     24de40 <_nv011664rm+0x1060>
  24e1a3:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24e1a6:	89 c1                	mov    ecx,eax
  24e1a8:	44 89 ea             	mov    edx,r13d
  24e1ab:	be 00 11 58 25       	mov    esi,0x25581100
  24e1b0:	e9 73 fe ff ff       	jmp    24e028 <_nv011664rm+0x1248>
  24e1b5:	0f 1f 00             	nop    DWORD PTR [rax]
  24e1b8:	8b 85 90 00 00 00    	mov    eax,DWORD PTR [rbp+0x90]
  24e1be:	41 89 84 24 2a 05 00 00 	mov    DWORD PTR [r12+0x52a],eax
  24e1c6:	0f b6 85 94 00 00 00 	movzx  eax,BYTE PTR [rbp+0x94]
  24e1cd:	83 e0 01             	and    eax,0x1
  24e1d0:	41 88 84 24 20 05 00 00 	mov    BYTE PTR [r12+0x520],al
  24e1d8:	84 c0                	test   al,al
  24e1da:	0f 84 59 01 00 00    	je     24e339 <_nv011664rm+0x1559>
  24e1e0:	8b 85 88 00 00 00    	mov    eax,DWORD PTR [rbp+0x88]
  24e1e6:	41 89 84 24 24 05 00 00 	mov    DWORD PTR [r12+0x524],eax
  24e1ee:	8b 85 8c 00 00 00    	mov    eax,DWORD PTR [rbp+0x8c]
  24e1f4:	66 41 89 84 24 22 05 00 00 	mov    WORD PTR [r12+0x522],ax
  24e1fd:	c1 e8 10             	shr    eax,0x10
  24e200:	66 41 89 84 24 28 05 00 00 	mov    WORD PTR [r12+0x528],ax
  24e209:	b8 02 00 00 00       	mov    eax,0x2
  24e20e:	e9 3e ff ff ff       	jmp    24e151 <_nv011664rm+0x1371>
  24e213:	8b 85 88 00 00 00    	mov    eax,DWORD PTR [rbp+0x88]
  24e219:	89 c6                	mov    esi,eax
  24e21b:	0f b6 cc             	movzx  ecx,ah
  24e21e:	41 88 84 24 20 05 00 00 	mov    BYTE PTR [r12+0x520],al
  24e226:	81 e6 00 00 ff 00    	and    esi,0xff0000
  24e22c:	41 89 8c 24 24 05 00 00 	mov    DWORD PTR [r12+0x524],ecx
  24e234:	89 f2                	mov    edx,esi
  24e236:	48 69 d2 1f 85 eb 51 	imul   rdx,rdx,0x51eb851f
  24e23d:	48 c1 ea 25          	shr    rdx,0x25
  24e241:	6b fa 64             	imul   edi,edx,0x64
  24e244:	29 fe                	sub    esi,edi
  24e246:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24e24a:	83 fe 32             	cmp    esi,0x32
  24e24d:	40 0f 97 c6          	seta   sil
  24e251:	c1 e8 18             	shr    eax,0x18
  24e254:	40 0f b6 f6          	movzx  esi,sil
  24e258:	c1 e0 10             	shl    eax,0x10
  24e25b:	01 f2                	add    edx,esi
  24e25d:	41 89 94 24 30 05 00 00 	mov    DWORD PTR [r12+0x530],edx
  24e265:	89 c2                	mov    edx,eax
  24e267:	48 69 d2 1f 85 eb 51 	imul   rdx,rdx,0x51eb851f
  24e26e:	48 c1 ea 25          	shr    rdx,0x25
  24e272:	6b f2 64             	imul   esi,edx,0x64
  24e275:	29 f0                	sub    eax,esi
  24e277:	48 8b 75 28          	mov    rsi,QWORD PTR [rbp+0x28]
  24e27b:	83 f8 32             	cmp    eax,0x32
  24e27e:	0f 97 c0             	seta   al
  24e281:	0f b6 c0             	movzx  eax,al
  24e284:	01 c2                	add    edx,eax
  24e286:	8b 85 8c 00 00 00    	mov    eax,DWORD PTR [rbp+0x8c]
  24e28c:	41 89 94 24 34 05 00 00 	mov    DWORD PTR [r12+0x534],edx
  24e294:	89 c2                	mov    edx,eax
  24e296:	c1 e8 18             	shr    eax,0x18
  24e299:	41 88 84 24 22 05 00 00 	mov    BYTE PTR [r12+0x522],al
  24e2a1:	8b 85 90 00 00 00    	mov    eax,DWORD PTR [rbp+0x90]
  24e2a7:	81 e2 ff ff ff 00    	and    edx,0xffffff
  24e2ad:	41 89 94 24 28 05 00 00 	mov    DWORD PTR [r12+0x528],edx
  24e2b5:	ba 01 00 00 00       	mov    edx,0x1
  24e2ba:	84 c0                	test   al,al
  24e2bc:	0f 44 c2             	cmove  eax,edx
  24e2bf:	89 ca                	mov    edx,ecx
  24e2c1:	41 88 84 24 3c 05 00 00 	mov    BYTE PTR [r12+0x53c],al
  24e2c9:	e8 00 00 00 00       	call   24e2ce <_nv011664rm+0x14ee>	24e2ca: R_X86_64_PC32	_nv043224rm-0x4
  24e2ce:	41 88 84 24 21 05 00 00 	mov    BYTE PTR [r12+0x521],al
  24e2d6:	84 c0                	test   al,al
  24e2d8:	0f 84 85 01 00 00    	je     24e463 <_nv011664rm+0x1683>
  24e2de:	41 8b 8c 24 28 05 00 00 	mov    ecx,DWORD PTR [r12+0x528]
  24e2e6:	48 8b 75 28          	mov    rsi,QWORD PTR [rbp+0x28]
  24e2ea:	0f b6 d0             	movzx  edx,al
  24e2ed:	4d 8d 84 24 2c 05 00 00 	lea    r8,[r12+0x52c]
  24e2f5:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24e2f9:	e8 00 00 00 00       	call   24e2fe <_nv011664rm+0x151e>	24e2fa: R_X86_64_PC32	_nv043270rm-0x4
  24e2fe:	85 c0                	test   eax,eax
  24e300:	0f 85 36 01 00 00    	jne    24e43c <_nv011664rm+0x165c>
  24e306:	41 8b 84 24 2c 05 00 00 	mov    eax,DWORD PTR [r12+0x52c]
  24e30e:	85 c0                	test   eax,eax
  24e310:	0f 84 26 01 00 00    	je     24e43c <_nv011664rm+0x165c>
  24e316:	b8 01 00 00 00       	mov    eax,0x1
  24e31b:	e9 31 fe ff ff       	jmp    24e151 <_nv011664rm+0x1371>
  24e320:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24e324: R_X86_64_32S	.rodata+0x2201313
  24e328:	e9 0b ee ff ff       	jmp    24d138 <_nv011664rm+0x358>
  24e32d:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	24e330: R_X86_64_32S	.rodata+0x22011db
  24e334:	e9 97 f1 ff ff       	jmp    24d4d0 <_nv011664rm+0x6f0>
  24e339:	48 b8 00 10 00 00 00 10 00 10 	movabs rax,0x1000100000001000
  24e343:	49 89 84 24 22 05 00 00 	mov    QWORD PTR [r12+0x522],rax
  24e34b:	b8 02 00 00 00       	mov    eax,0x2
  24e350:	e9 fc fd ff ff       	jmp    24e151 <_nv011664rm+0x1371>
  24e355:	89 c2                	mov    edx,eax
  24e357:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24e35a:	be 00 10 74 22       	mov    esi,0x22741000
  24e35f:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e364:	31 c0                	xor    eax,eax
  24e366:	49 89 dc             	mov    r12,rbx
  24e369:	e8 00 00 00 00       	call   24e36e <_nv011664rm+0x158e>	24e36a: R_X86_64_PC32	_nv039914rm-0x4
  24e36e:	8b 55 38             	mov    edx,DWORD PTR [rbp+0x38]
  24e371:	be 74 22 00 00       	mov    esi,0x2274
  24e376:	89 d7                	mov    edi,edx
  24e378:	e8 00 00 00 00       	call   24e37d <_nv011664rm+0x159d>	24e379: R_X86_64_PC32	_nv039092rm-0x4
  24e37d:	8b 55 38             	mov    edx,DWORD PTR [rbp+0x38]
  24e380:	41 89 d7             	mov    r15d,edx
  24e383:	e9 b8 f6 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e388:	c6 83 4d 03 00 00 00 	mov    BYTE PTR [rbx+0x34d],0x0
  24e38f:	e9 9c f9 ff ff       	jmp    24dd30 <_nv011664rm+0xf50>
  24e394:	c6 83 4d 03 00 00 02 	mov    BYTE PTR [rbx+0x34d],0x2
  24e39b:	e9 90 f9 ff ff       	jmp    24dd30 <_nv011664rm+0xf50>
  24e3a0:	c6 83 4d 03 00 00 01 	mov    BYTE PTR [rbx+0x34d],0x1
  24e3a7:	e9 84 f9 ff ff       	jmp    24dd30 <_nv011664rm+0xf50>
  24e3ac:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	24e3af: R_X86_64_32S	.rodata+0x220135a
  24e3b3:	e9 18 f1 ff ff       	jmp    24d4d0 <_nv011664rm+0x6f0>
  24e3b8:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24e3bc: R_X86_64_32S	.rodata+0x2201322
  24e3c0:	e9 73 ed ff ff       	jmp    24d138 <_nv011664rm+0x358>
  24e3c5:	48 c7 45 00 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0	24e3c9: R_X86_64_32S	.rodata+0x220132f
  24e3cd:	e9 66 ed ff ff       	jmp    24d138 <_nv011664rm+0x358>
  24e3d2:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	24e3d5: R_X86_64_32S	.rodata+0x220135f
  24e3d9:	e9 f2 f0 ff ff       	jmp    24d4d0 <_nv011664rm+0x6f0>
  24e3de:	89 c1                	mov    ecx,eax
  24e3e0:	44 89 ea             	mov    edx,r13d
  24e3e3:	be 00 11 9e 24       	mov    esi,0x249e1100
  24e3e8:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e3ed:	31 c0                	xor    eax,eax
  24e3ef:	e8 00 00 00 00       	call   24e3f4 <_nv011664rm+0x1614>	24e3f0: R_X86_64_PC32	_nv039914rm-0x4
  24e3f4:	e9 47 f6 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e3f9:	ba ff 00 00 00       	mov    edx,0xff
  24e3fe:	be 00 10 ea 21       	mov    esi,0x21ea1000
  24e403:	31 c0                	xor    eax,eax
  24e405:	49 89 dc             	mov    r12,rbx
  24e408:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e40d:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e413:	e8 00 00 00 00       	call   24e418 <_nv011664rm+0x1638>	24e414: R_X86_64_PC32	_nv039914rm-0x4
  24e418:	e9 23 f6 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e41d:	44 89 ea             	mov    edx,r13d
  24e420:	be 00 10 4d 25       	mov    esi,0x254d1000
  24e425:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e42a:	31 c0                	xor    eax,eax
  24e42c:	e8 00 00 00 00       	call   24e431 <_nv011664rm+0x1651>	24e42d: R_X86_64_PC32	_nv039914rm-0x4
  24e431:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e437:	e9 04 f6 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e43c:	41 8b 94 24 28 05 00 00 	mov    edx,DWORD PTR [r12+0x528]
  24e444:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24e447:	be 00 10 02 25       	mov    esi,0x25021000
  24e44c:	31 c0                	xor    eax,eax
  24e44e:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e453:	e8 00 00 00 00       	call   24e458 <_nv011664rm+0x1678>	24e454: R_X86_64_PC32	_nv039914rm-0x4
  24e458:	8b 4d 38             	mov    ecx,DWORD PTR [rbp+0x38]
  24e45b:	41 89 cf             	mov    r15d,ecx
  24e45e:	e9 dd f5 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e463:	be 00 00 f3 24       	mov    esi,0x24f30000
  24e468:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e46d:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e473:	e8 00 00 00 00       	call   24e478 <_nv011664rm+0x1698>	24e474: R_X86_64_PC32	_nv039914rm-0x4
  24e478:	e9 c3 f5 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e47d:	44 8b 7d 30          	mov    r15d,DWORD PTR [rbp+0x30]
  24e481:	4d 89 f4             	mov    r12,r14
  24e484:	e9 b7 f5 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e489:	89 fa                	mov    edx,edi
  24e48b:	be 00 10 8a 24       	mov    esi,0x248a1000
  24e490:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e495:	31 c0                	xor    eax,eax
  24e497:	e8 00 00 00 00       	call   24e49c <_nv011664rm+0x16bc>	24e498: R_X86_64_PC32	_nv039914rm-0x4
  24e49c:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e4a2:	e9 99 f5 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e4a7:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24e4aa:	44 89 fa             	mov    edx,r15d
  24e4ad:	4d 89 f4             	mov    r12,r14
  24e4b0:	be 00 11 88 25       	mov    esi,0x25881100
  24e4b5:	e9 6e fb ff ff       	jmp    24e028 <_nv011664rm+0x1248>
  24e4ba:	44 89 fa             	mov    edx,r15d
  24e4bd:	be 00 11 ac 25       	mov    esi,0x25ac1100
  24e4c2:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e4c7:	31 c0                	xor    eax,eax
  24e4c9:	e8 00 00 00 00       	call   24e4ce <_nv011664rm+0x16ee>	24e4ca: R_X86_64_PC32	_nv039914rm-0x4
  24e4ce:	4d 89 f4             	mov    r12,r14
  24e4d1:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e4d7:	e9 64 f5 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e4dc:	44 89 f2             	mov    edx,r14d
  24e4df:	be 00 10 72 25       	mov    esi,0x25721000
  24e4e4:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e4e9:	31 c0                	xor    eax,eax
  24e4eb:	e8 00 00 00 00       	call   24e4f0 <_nv011664rm+0x1710>	24e4ec: R_X86_64_PC32	_nv039914rm-0x4
  24e4f0:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e4f6:	e9 45 f5 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e4fb:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24e4fe:	44 89 fa             	mov    edx,r15d
  24e501:	4d 89 f4             	mov    r12,r14
  24e504:	be 00 11 e6 25       	mov    esi,0x25e61100
  24e509:	e9 1a fb ff ff       	jmp    24e028 <_nv011664rm+0x1248>
  24e50e:	44 89 fa             	mov    edx,r15d
  24e511:	be 00 10 db 25       	mov    esi,0x25db1000
  24e516:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e51b:	31 c0                	xor    eax,eax
  24e51d:	e8 00 00 00 00       	call   24e522 <_nv011664rm+0x1742>	24e51e: R_X86_64_PC32	_nv039914rm-0x4
  24e522:	4d 89 f4             	mov    r12,r14
  24e525:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e52b:	e9 10 f5 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
  24e530:	0f b6 8d b0 00 00 00 	movzx  ecx,BYTE PTR [rbp+0xb0]
  24e537:	44 89 f2             	mov    edx,r14d
  24e53a:	31 c0                	xor    eax,eax
  24e53c:	49 89 dc             	mov    r12,rbx
  24e53f:	be 00 11 ed 23       	mov    esi,0x23ed1100
  24e544:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24e549:	41 bf 40 00 00 00    	mov    r15d,0x40
  24e54f:	e8 00 00 00 00       	call   24e554 <_nv011664rm+0x1774>	24e550: R_X86_64_PC32	_nv039914rm-0x4
  24e554:	e9 e7 f4 ff ff       	jmp    24da40 <_nv011664rm+0xc60>
