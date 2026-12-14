
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000008a44a0 <_nv049783rm>:
  8a44a0:	endbr64 
  8a44a4:	push   r13
  8a44a6:	mov    r13,rdx
  8a44a9:	push   r12
  8a44ab:	mov    r12,rdi
  8a44ae:	sub    rsp,0x8
  8a44b2:	mov    rax,QWORD PTR [rdi+0x1e60]
  8a44b9:	mov    rdi,QWORD PTR [rsi+0x71f8]
  8a44c0:	test   rdi,rdi
  8a44c3:	je     8a4530 <_nv049783rm+0x90>
  8a44c5:	test   rax,rax
  8a44c8:	je     8a44e1 <_nv049783rm+0x41>
  8a44ca:	mov    rax,QWORD PTR [rax+0xdd8]
  8a44d1:	mov    rdx,QWORD PTR [rax+0xa8]
  8a44d8:	cmp    BYTE PTR [rdx+0x613],0x0
  8a44df:	jne    8a44f0 <_nv049783rm+0x50>
  8a44e1:	mov    eax,0x56
  8a44e6:	add    rsp,0x8
  8a44ea:	pop    r12
  8a44ec:	pop    r13
  8a44ee:	ret    
  8a44ef:	nop
  8a44f0:	cmp    BYTE PTR [rax+0xa0],0x0
  8a44f7:	jne    8a44e1 <_nv049783rm+0x41>
  8a44f9:	mov    rax,QWORD PTR [rdi+0x20]
  8a44fd:	test   rax,rax
  8a4500:	je     8a4560 <_nv049783rm+0xc0>
  8a4502:	xor    esi,esi
  8a4504:	mov    rax,QWORD PTR [rax]
  8a4507:	call   8a450c <_nv049783rm+0x6c>	8a4508: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  8a450c:	mov    rsi,rax
  8a450f:	test   rax,rax
  8a4512:	je     8a456a <_nv049783rm+0xca>
  8a4514:	mov    rax,QWORD PTR [rsi+0x20]
  8a4518:	add    rsp,0x8
  8a451c:	mov    rdx,r13
  8a451f:	mov    rdi,r12
  8a4522:	pop    r12
  8a4524:	pop    r13
  8a4526:	jmp    8a452b <_nv049783rm+0x8b>	8a4527: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  8a452b:	nop    DWORD PTR [rax+rax*1+0x0]
  8a4530:	mov    esi,0x1fc0000
  8a4535:	mov    edi,0xee4f3b0
  8a453a:	xor    eax,eax
  8a453c:	call   8a4541 <_nv049783rm+0xa1>	8a453d: R_X86_64_PC32	_nv039914rm-0x4
  8a4541:	mov    edi,0x1fc
  8a4546:	call   8a454b <_nv049783rm+0xab>	8a4547: R_X86_64_PC32	_nv039090rm-0x4
  8a454b:	add    rsp,0x8
  8a454f:	mov    eax,0x40
  8a4554:	pop    r12
  8a4556:	pop    r13
  8a4558:	ret    
  8a4559:	nop    DWORD PTR [rax+0x0]
  8a4560:	mov    edi,0x214
  8a4565:	call   8a456a <_nv049783rm+0xca>	8a4566: R_X86_64_PC32	_nv039089rm-0x4
  8a456a:	mov    edi,0x15c
  8a456f:	call   8a4574 <_nv049783rm+0xd4>	8a4570: R_X86_64_PC32	_nv039089rm-0x4
  8a4574:	mov    esi,0x2040000
  8a4579:	mov    edi,0xee4f3b0
  8a457e:	xor    eax,eax
  8a4580:	call   8a4585 <_nv049783rm+0xe5>	8a4581: R_X86_64_PC32	_nv039914rm-0x4
  8a4585:	mov    edi,0x204
  8a458a:	call   8a458f <_nv049783rm+0xef>	8a458b: R_X86_64_PC32	_nv039090rm-0x4
  8a458f:	mov    eax,0x40
  8a4594:	jmp    8a44e6 <_nv049783rm+0x46>
