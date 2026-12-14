
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000001793c0 <_nv048355rm>:
  1793c0:	endbr64 
  1793c4:	push   r13
  1793c6:	push   r12
  1793c8:	mov    r12,rsi
  1793cb:	sub    rsp,0x8
  1793cf:	mov    rax,QWORD PTR [rdi+0x3a8]
  1793d6:	mov    r13,QWORD PTR [rax+0x2e0]
  1793dd:	mov    rax,QWORD PTR [r13+0x1d98]
  1793e4:	test   rax,rax
  1793e7:	je     1794b0 <_nv048355rm+0xf0>
  1793ed:	mov    rdi,QWORD PTR [rax+0x1550]
  1793f4:	test   rdi,rdi
  1793f7:	je     1794c8 <_nv048355rm+0x108>
  1793fd:	mov    rax,QWORD PTR [rdi+0x20]
  179401:	test   rax,rax
  179404:	je     179440 <_nv048355rm+0x80>
  179406:	xor    esi,esi
  179408:	mov    rax,QWORD PTR [rax]
  17940b:	call   179410 <_nv048355rm+0x50>	17940c: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  179410:	mov    rsi,rax
  179413:	test   rax,rax
  179416:	je     17944a <_nv048355rm+0x8a>
  179418:	mov    rdx,r12
  17941b:	mov    rax,QWORD PTR [rsi+0x20]
  17941f:	mov    rdi,r13
  179422:	call   179427 <_nv048355rm+0x67>	179423: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  179427:	mov    r12d,eax
  17942a:	test   eax,eax
  17942c:	jne    179490 <_nv048355rm+0xd0>
  17942e:	add    rsp,0x8
  179432:	mov    eax,r12d
  179435:	pop    r12
  179437:	pop    r13
  179439:	ret    
  17943a:	nop    WORD PTR [rax+rax*1+0x0]
  179440:	mov    edi,0x214
  179445:	call   17944a <_nv048355rm+0x8a>	179446: R_X86_64_PC32	_nv039089rm-0x4
  17944a:	mov    edi,0x15c
  17944f:	call   179454 <_nv048355rm+0x94>	179450: R_X86_64_PC32	_nv039089rm-0x4
  179454:	mov    edx,0x40
  179459:	mov    esi,0x2db1000
  17945e:	mov    edi,0xe952aea
  179463:	xor    eax,eax
  179465:	call   17946a <_nv048355rm+0xaa>	179466: R_X86_64_PC32	_nv039914rm-0x4
  17946a:	mov    esi,0x2db
  17946f:	mov    edi,0x40
  179474:	mov    r12d,0x40
  17947a:	call   17947f <_nv048355rm+0xbf>	17947b: R_X86_64_PC32	_nv039092rm-0x4
  17947f:	add    rsp,0x8
  179483:	mov    eax,r12d
  179486:	pop    r12
  179488:	pop    r13
  17948a:	ret    
  17948b:	nop    DWORD PTR [rax+rax*1+0x0]
  179490:	mov    edx,eax
  179492:	mov    esi,0x2e51000
  179497:	mov    edi,0xe952aea
  17949c:	xor    eax,eax
  17949e:	call   1794a3 <_nv048355rm+0xe3>	17949f: R_X86_64_PC32	_nv039914rm-0x4
  1794a3:	add    rsp,0x8
  1794a7:	mov    eax,r12d
  1794aa:	pop    r12
  1794ac:	pop    r13
  1794ae:	ret    
  1794af:	nop
  1794b0:	mov    r12d,0x56
  1794b6:	add    rsp,0x8
  1794ba:	mov    eax,r12d
  1794bd:	pop    r12
  1794bf:	pop    r13
  1794c1:	ret    
  1794c2:	nop    WORD PTR [rax+rax*1+0x0]
  1794c8:	mov    edi,0x156
  1794cd:	call   1794d2 <_nv048355rm+0x112>	1794ce: R_X86_64_PC32	_nv039089rm-0x4
  1794d2:	jmp    179454 <_nv048355rm+0x94>
