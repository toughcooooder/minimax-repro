
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007db1b0 <_nv044837rm>:
  7db1b0:	f3 0f 1e fa          	endbr64 
  7db1b4:	41 56                	push   r14
  7db1b6:	0f b7 d2             	movzx  edx,dx
  7db1b9:	49 89 fe             	mov    r14,rdi
  7db1bc:	41 55                	push   r13
  7db1be:	49 89 f5             	mov    r13,rsi
  7db1c1:	41 54                	push   r12
  7db1c3:	53                   	push   rbx
  7db1c4:	48 89 cb             	mov    rbx,rcx
  7db1c7:	48 83 ec 08          	sub    rsp,0x8
  7db1cb:	e8 00 00 00 00       	call   7db1d0 <_nv044837rm+0x20>	7db1cc: R_X86_64_PC32	_nv044845rm-0x4
  7db1d0:	41 89 c4             	mov    r12d,eax
  7db1d3:	85 c0                	test   eax,eax
  7db1d5:	74 19                	je     7db1f0 <_nv044837rm+0x40>
  7db1d7:	48 83 c4 08          	add    rsp,0x8
  7db1db:	44 89 e0             	mov    eax,r12d
  7db1de:	5b                   	pop    rbx
  7db1df:	41 5c                	pop    r12
  7db1e1:	41 5d                	pop    r13
  7db1e3:	41 5e                	pop    r14
  7db1e5:	c3                   	ret    
  7db1e6:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7db1f0:	49 8b 7d 00          	mov    rdi,QWORD PTR [r13+0x0]
  7db1f4:	48 85 ff             	test   rdi,rdi
  7db1f7:	0f 84 e3 00 00 00    	je     7db2e0 <_nv044837rm+0x130>
  7db1fd:	48 8b 47 08          	mov    rax,QWORD PTR [rdi+0x8]
  7db201:	48 85 c0             	test   rax,rax
  7db204:	0f 84 06 01 00 00    	je     7db310 <_nv044837rm+0x160>
  7db20a:	48 8b 00             	mov    rax,QWORD PTR [rax]
  7db20d:	be 01 00 00 00       	mov    esi,0x1
  7db212:	e8 00 00 00 00       	call   7db217 <_nv044837rm+0x67>	7db213: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7db217:	48 85 c0             	test   rax,rax
  7db21a:	0f 84 fa 00 00 00    	je     7db31a <_nv044837rm+0x16a>
  7db220:	48 c7 40 10 00 00 00 00 	mov    QWORD PTR [rax+0x10],0x0	7db224: R_X86_64_32S	_nv044859rm
  7db228:	b9 01 00 00 00       	mov    ecx,0x1
  7db22d:	48 c7 c2 00 00 00 00 	mov    rdx,0x0	7db230: R_X86_64_32S	.data+0x4b630
  7db234:	4c 89 f7             	mov    rdi,r14
  7db237:	48 c7 40 08 00 00 00 00 	mov    QWORD PTR [rax+0x8],0x0	7db23b: R_X86_64_32S	_nv044961rm
  7db23f:	48 c7 40 20 00 00 00 00 	mov    QWORD PTR [rax+0x20],0x0	7db243: R_X86_64_32S	_nv044953rm
  7db247:	0f b6 83 20 03 00 00 	movzx  eax,BYTE PTR [rbx+0x320]
  7db24e:	4d 8b 6d 00          	mov    r13,QWORD PTR [r13+0x0]
  7db252:	41 88 85 20 03 00 00 	mov    BYTE PTR [r13+0x320],al
  7db259:	8b 83 24 03 00 00    	mov    eax,DWORD PTR [rbx+0x324]
  7db25f:	41 89 85 24 03 00 00 	mov    DWORD PTR [r13+0x324],eax
  7db266:	0f b6 83 28 03 00 00 	movzx  eax,BYTE PTR [rbx+0x328]
  7db26d:	41 c6 85 29 03 00 00 00 	mov    BYTE PTR [r13+0x329],0x0
  7db275:	41 88 85 28 03 00 00 	mov    BYTE PTR [r13+0x328],al
  7db27c:	0f b7 83 2a 03 00 00 	movzx  eax,WORD PTR [rbx+0x32a]
  7db283:	66 41 89 85 2a 03 00 00 	mov    WORD PTR [r13+0x32a],ax
  7db28b:	49 8b b6 08 1e 00 00 	mov    rsi,QWORD PTR [r14+0x1e08]
  7db292:	e8 00 00 00 00       	call   7db297 <_nv044837rm+0xe7>	7db293: R_X86_64_PC32	_nv050417rm-0x4
  7db297:	84 c0                	test   al,al
  7db299:	74 0b                	je     7db2a6 <_nv044837rm+0xf6>
  7db29b:	41 c7 85 24 03 00 00 00 00 00 00 	mov    DWORD PTR [r13+0x324],0x0
  7db2a6:	49 c7 85 48 02 00 00 00 00 00 00 	mov    QWORD PTR [r13+0x248],0x0	7db2ad: R_X86_64_32S	_nv044874rm
  7db2b1:	44 89 e0             	mov    eax,r12d
  7db2b4:	49 c7 85 a8 02 00 00 00 00 00 00 	mov    QWORD PTR [r13+0x2a8],0x0	7db2bb: R_X86_64_32S	_nv044985rm
  7db2bf:	49 c7 85 b8 02 00 00 00 00 00 00 	mov    QWORD PTR [r13+0x2b8],0x0	7db2c6: R_X86_64_32S	.text+0x7dadb0
  7db2ca:	48 83 c4 08          	add    rsp,0x8
  7db2ce:	5b                   	pop    rbx
  7db2cf:	41 5c                	pop    r12
  7db2d1:	41 5d                	pop    r13
  7db2d3:	41 5e                	pop    r14
  7db2d5:	c3                   	ret    
  7db2d6:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7db2e0:	bf fb 00 00 00       	mov    edi,0xfb
  7db2e5:	e8 00 00 00 00       	call   7db2ea <_nv044837rm+0x13a>	7db2e6: R_X86_64_PC32	_nv039089rm-0x4
  7db2ea:	be 00 00 4a 00       	mov    esi,0x4a0000
  7db2ef:	bf 91 bc e9 0e       	mov    edi,0xee9bc91
  7db2f4:	31 c0                	xor    eax,eax
  7db2f6:	41 bc 40 00 00 00    	mov    r12d,0x40
  7db2fc:	e8 00 00 00 00       	call   7db301 <_nv044837rm+0x151>	7db2fd: R_X86_64_PC32	_nv039914rm-0x4
  7db301:	bf 4a 00 00 00       	mov    edi,0x4a
  7db306:	e8 00 00 00 00       	call   7db30b <_nv044837rm+0x15b>	7db307: R_X86_64_PC32	_nv039090rm-0x4
  7db30b:	e9 c7 fe ff ff       	jmp    7db1d7 <_nv044837rm+0x27>
  7db310:	bf ed 00 00 00       	mov    edi,0xed
  7db315:	e8 00 00 00 00       	call   7db31a <_nv044837rm+0x16a>	7db316: R_X86_64_PC32	_nv039089rm-0x4
  7db31a:	bf 01 01 00 00       	mov    edi,0x101
  7db31f:	e8 00 00 00 00       	call   7db324 <_nv044837rm+0x174>	7db320: R_X86_64_PC32	_nv039089rm-0x4
  7db324:	eb c4                	jmp    7db2ea <_nv044837rm+0x13a>
