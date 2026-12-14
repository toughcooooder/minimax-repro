
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007e0290 <_nv018988rm>:
  7e0290:	f3 0f 1e fa          	endbr64 
  7e0294:	41 57                	push   r15
  7e0296:	41 56                	push   r14
  7e0298:	41 55                	push   r13
  7e029a:	49 89 fd             	mov    r13,rdi
  7e029d:	41 54                	push   r12
  7e029f:	49 89 f4             	mov    r12,rsi
  7e02a2:	53                   	push   rbx
  7e02a3:	48 83 ed 30          	sub    rbp,0x30
  7e02a7:	48 89 cb             	mov    rbx,rcx
  7e02aa:	48 85 c9             	test   rcx,rcx
  7e02ad:	0f 84 bd 01 00 00    	je     7e0470 <_nv018988rm+0x1e0>
  7e02b3:	80 79 14 00          	cmp    BYTE PTR [rcx+0x14],0x0
  7e02b7:	74 1d                	je     7e02d6 <_nv018988rm+0x46>
  7e02b9:	48 8b 87 60 1e 00 00 	mov    rax,QWORD PTR [rdi+0x1e60]
  7e02c0:	48 85 c0             	test   rax,rax
  7e02c3:	0f 84 67 01 00 00    	je     7e0430 <_nv018988rm+0x1a0>
  7e02c9:	80 b8 d0 0c 00 00 00 	cmp    BYTE PTR [rax+0xcd0],0x0
  7e02d0:	0f 84 5a 01 00 00    	je     7e0430 <_nv018988rm+0x1a0>
  7e02d6:	48 89 d9             	mov    rcx,rbx
  7e02d9:	4c 89 e6             	mov    rsi,r12
  7e02dc:	4c 89 ef             	mov    rdi,r13
  7e02df:	e8 00 00 00 00       	call   7e02e4 <_nv018988rm+0x54>	7e02e0: R_X86_64_PC32	_nv015983rm-0x4
  7e02e4:	89 45 14             	mov    DWORD PTR [rbp+0x14],eax
  7e02e7:	85 c0                	test   eax,eax
  7e02e9:	0f 85 21 01 00 00    	jne    7e0410 <_nv018988rm+0x180>
  7e02ef:	0f b6 43 08          	movzx  eax,BYTE PTR [rbx+0x8]
  7e02f3:	45 31 ff             	xor    r15d,r15d
  7e02f6:	41 88 44 24 08       	mov    BYTE PTR [r12+0x8],al
  7e02fb:	0f b6 43 09          	movzx  eax,BYTE PTR [rbx+0x9]
  7e02ff:	41 88 44 24 09       	mov    BYTE PTR [r12+0x9],al
  7e0304:	0f b6 43 0a          	movzx  eax,BYTE PTR [rbx+0xa]
  7e0308:	41 88 44 24 0a       	mov    BYTE PTR [r12+0xa],al
  7e030d:	0f b7 43 14          	movzx  eax,WORD PTR [rbx+0x14]
  7e0311:	66 41 89 44 24 14    	mov    WORD PTR [r12+0x14],ax
  7e0317:	0f b6 43 0b          	movzx  eax,BYTE PTR [rbx+0xb]
  7e031b:	41 88 44 24 0b       	mov    BYTE PTR [r12+0xb],al
  7e0320:	4d 8b b5 98 1d 00 00 	mov    r14,QWORD PTR [r13+0x1d98]
  7e0327:	49 8b 85 80 1f 00 00 	mov    rax,QWORD PTR [r13+0x1f80]
  7e032e:	49 8b be 30 15 00 00 	mov    rdi,QWORD PTR [r14+0x1530]
  7e0335:	48 89 45 08          	mov    QWORD PTR [rbp+0x8],rax
  7e0339:	b8 ff ff ff ff       	mov    eax,0xffffffff
  7e033e:	66 89 45 2e          	mov    WORD PTR [rbp+0x2e],ax
  7e0342:	80 3f 00             	cmp    BYTE PTR [rdi],0x0
  7e0345:	0f 84 7e 00 00 00    	je     7e03c9 <_nv018988rm+0x139>
  7e034b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  7e0350:	48 8b 47 40          	mov    rax,QWORD PTR [rdi+0x40]
  7e0354:	48 8d 97 a4 01 00 00 	lea    rdx,[rdi+0x1a4]
  7e035b:	31 c9                	xor    ecx,ecx
  7e035d:	48 8d 75 2e          	lea    rsi,[rbp+0x2e]
  7e0361:	e8 00 00 00 00       	call   7e0366 <_nv018988rm+0xd6>	7e0362: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7e0366:	49 89 c5             	mov    r13,rax
  7e0369:	48 85 c0             	test   rax,rax
  7e036c:	74 5b                	je     7e03c9 <_nv018988rm+0x139>
  7e036e:	48 8b 45 08          	mov    rax,QWORD PTR [rbp+0x8]
  7e0372:	8b 80 84 15 00 00    	mov    eax,DWORD PTR [rax+0x1584]
  7e0378:	41 39 45 28          	cmp    DWORD PTR [r13+0x28],eax
  7e037c:	74 3f                	je     7e03bd <_nv018988rm+0x12d>
  7e037e:	41 0f b6 45 00       	movzx  eax,BYTE PTR [r13+0x0]
  7e0383:	3c 10                	cmp    al,0x10
  7e0385:	74 79                	je     7e0400 <_nv018988rm+0x170>
  7e0387:	3c 0b                	cmp    al,0xb
  7e0389:	74 75                	je     7e0400 <_nv018988rm+0x170>
  7e038b:	49 8b 45 08          	mov    rax,QWORD PTR [r13+0x8]
  7e038f:	48 85 c0             	test   rax,rax
  7e0392:	0f 84 c0 00 00 00    	je     7e0458 <_nv018988rm+0x1c8>
  7e0398:	48 8b 00             	mov    rax,QWORD PTR [rax]
  7e039b:	be 10 00 00 00       	mov    esi,0x10
  7e03a0:	4c 89 ef             	mov    rdi,r13
  7e03a3:	e8 00 00 00 00       	call   7e03a8 <_nv018988rm+0x118>	7e03a4: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7e03a8:	48 8d 78 08          	lea    rdi,[rax+0x8]
  7e03ac:	41 0f b7 45 02       	movzx  eax,WORD PTR [r13+0x2]
  7e03b1:	41 0f ab c7          	bts    r15d,eax
  7e03b5:	e8 00 00 00 00       	call   7e03ba <_nv018988rm+0x12a>	7e03b6: R_X86_64_PC32	_nv015936rm-0x4
  7e03ba:	41 09 c7             	or     r15d,eax
  7e03bd:	49 8b be 30 15 00 00 	mov    rdi,QWORD PTR [r14+0x1530]
  7e03c4:	80 3f 00             	cmp    BYTE PTR [rdi],0x0
  7e03c7:	75 87                	jne    7e0350 <_nv018988rm+0xc0>
  7e03c9:	45 89 7c 24 0c       	mov    DWORD PTR [r12+0xc],r15d
  7e03ce:	48 8d 53 10          	lea    rdx,[rbx+0x10]
  7e03d2:	49 8d 7c 24 10       	lea    rdi,[r12+0x10]
  7e03d7:	b9 04 00 00 00       	mov    ecx,0x4
  7e03dc:	be 04 00 00 00       	mov    esi,0x4
  7e03e1:	e8 00 00 00 00       	call   7e03e6 <_nv018988rm+0x156>	7e03e2: R_X86_64_PC32	_nv044112rm-0x4
  7e03e6:	5b                   	pop    rbx
  7e03e7:	8b 45 14             	mov    eax,DWORD PTR [rbp+0x14]
  7e03ea:	41 5c                	pop    r12
  7e03ec:	41 5d                	pop    r13
  7e03ee:	41 5e                	pop    r14
  7e03f0:	41 5f                	pop    r15
  7e03f2:	48 83 c5 30          	add    rbp,0x30
  7e03f6:	c3                   	ret    
  7e03f7:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  7e0400:	49 8d bd 78 01 00 00 	lea    rdi,[r13+0x178]
  7e0407:	eb a3                	jmp    7e03ac <_nv018988rm+0x11c>
  7e0409:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  7e0410:	8b 55 14             	mov    edx,DWORD PTR [rbp+0x14]
  7e0413:	be 00 10 3f 00       	mov    esi,0x3f1000
  7e0418:	bf 76 4d bf 0e       	mov    edi,0xebf4d76
  7e041d:	31 c0                	xor    eax,eax
  7e041f:	e8 00 00 00 00       	call   7e0424 <_nv018988rm+0x194>	7e0420: R_X86_64_PC32	_nv039914rm-0x4
  7e0424:	eb c0                	jmp    7e03e6 <_nv018988rm+0x156>
  7e0426:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7e0430:	be 00 00 36 00       	mov    esi,0x360000
  7e0435:	bf 76 4d bf 0e       	mov    edi,0xebf4d76
  7e043a:	31 c0                	xor    eax,eax
  7e043c:	e8 00 00 00 00       	call   7e0441 <_nv018988rm+0x1b1>	7e043d: R_X86_64_PC32	_nv039914rm-0x4
  7e0441:	bf 36 00 00 00       	mov    edi,0x36
  7e0446:	e8 00 00 00 00       	call   7e044b <_nv018988rm+0x1bb>	7e0447: R_X86_64_PC32	_nv039090rm-0x4
  7e044b:	c7 45 14 40 00 00 00 	mov    DWORD PTR [rbp+0x14],0x40
  7e0452:	eb 92                	jmp    7e03e6 <_nv018988rm+0x156>
  7e0454:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  7e0458:	bf 70 00 00 00       	mov    edi,0x70
  7e045d:	48 89 45 18          	mov    QWORD PTR [rbp+0x18],rax
  7e0461:	e8 00 00 00 00       	call   7e0466 <_nv018988rm+0x1d6>	7e0462: R_X86_64_PC32	_nv039089rm-0x4
  7e0466:	48 8b 45 18          	mov    rax,QWORD PTR [rbp+0x18]
  7e046a:	e9 39 ff ff ff       	jmp    7e03a8 <_nv018988rm+0x118>
  7e046f:	90                   	nop
  7e0470:	be 00 00 30 00       	mov    esi,0x300000
  7e0475:	bf 76 4d bf 0e       	mov    edi,0xebf4d76
  7e047a:	31 c0                	xor    eax,eax
  7e047c:	e8 00 00 00 00       	call   7e0481 <_nv018988rm+0x1f1>	7e047d: R_X86_64_PC32	_nv039914rm-0x4
  7e0481:	bf 30 00 00 00       	mov    edi,0x30
  7e0486:	e8 00 00 00 00       	call   7e048b <_nv018988rm+0x1fb>	7e0487: R_X86_64_PC32	_nv039090rm-0x4
  7e048b:	c7 45 14 3d 00 00 00 	mov    DWORD PTR [rbp+0x14],0x3d
  7e0492:	e9 4f ff ff ff       	jmp    7e03e6 <_nv018988rm+0x156>
