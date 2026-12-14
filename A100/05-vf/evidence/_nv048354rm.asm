
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000001792f0 <_nv048354rm>:
  1792f0:	endbr64 
  1792f4:	push   r13
  1792f6:	push   r12
  1792f8:	mov    r12,rsi
  1792fb:	sub    rsp,0x8
  1792ff:	mov    rax,QWORD PTR [rdi+0x3a8]
  179306:	mov    r13,QWORD PTR [rax+0x2e0]
  17930d:	mov    rax,QWORD PTR [r13+0x1d98]
  179314:	test   rax,rax
  179317:	je     1793a0 <_nv048354rm+0xb0>
  17931d:	mov    rdi,QWORD PTR [rax+0x1550]
  179324:	test   rdi,rdi
  179327:	je     1793b0 <_nv048354rm+0xc0>
  17932d:	mov    rax,QWORD PTR [rdi+0x20]
  179331:	test   rax,rax
  179334:	je     179360 <_nv048354rm+0x70>
  179336:	xor    esi,esi
  179338:	mov    rax,QWORD PTR [rax]
  17933b:	call   179340 <_nv048354rm+0x50>	17933c: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  179340:	mov    rsi,rax
  179343:	test   rax,rax
  179346:	je     17936a <_nv048354rm+0x7a>
  179348:	mov    rax,QWORD PTR [rsi+0x8]
  17934c:	add    rsp,0x8
  179350:	mov    rdx,r12
  179353:	mov    rdi,r13
  179356:	pop    r12
  179358:	pop    r13
  17935a:	jmp    17935f <_nv048354rm+0x6f>	17935b: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  17935f:	nop
  179360:	mov    edi,0x214
  179365:	call   17936a <_nv048354rm+0x7a>	179366: R_X86_64_PC32	_nv039089rm-0x4
  17936a:	mov    edi,0x15c
  17936f:	call   179374 <_nv048354rm+0x84>	179370: R_X86_64_PC32	_nv039089rm-0x4
  179374:	mov    esi,0x2bf0000
  179379:	mov    edi,0xe952aea
  17937e:	xor    eax,eax
  179380:	call   179385 <_nv048354rm+0x95>	179381: R_X86_64_PC32	_nv039914rm-0x4
  179385:	mov    edi,0x2bf
  17938a:	call   17938f <_nv048354rm+0x9f>	17938b: R_X86_64_PC32	_nv039090rm-0x4
  17938f:	add    rsp,0x8
  179393:	mov    eax,0x40
  179398:	pop    r12
  17939a:	pop    r13
  17939c:	ret    
  17939d:	nop    DWORD PTR [rax]
  1793a0:	add    rsp,0x8
  1793a4:	mov    eax,0x56
  1793a9:	pop    r12
  1793ab:	pop    r13
  1793ad:	ret    
  1793ae:	xchg   ax,ax
  1793b0:	mov    edi,0x156
  1793b5:	call   1793ba <_nv048354rm+0xca>	1793b6: R_X86_64_PC32	_nv039089rm-0x4
  1793ba:	jmp    179374 <_nv048354rm+0x84>
