
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000008a43e0 <_nv049782rm>:
  8a43e0:	endbr64 
  8a43e4:	push   r13
  8a43e6:	mov    r13,rdx
  8a43e9:	push   r12
  8a43eb:	mov    r12,rdi
  8a43ee:	sub    rsp,0x8
  8a43f2:	mov    rdi,QWORD PTR [rsi+0x71f8]
  8a43f9:	test   rdi,rdi
  8a43fc:	je     8a4430 <_nv049782rm+0x50>
  8a43fe:	mov    rax,QWORD PTR [rdi+0x20]
  8a4402:	test   rax,rax
  8a4405:	je     8a4460 <_nv049782rm+0x80>
  8a4407:	xor    esi,esi
  8a4409:	mov    rax,QWORD PTR [rax]
  8a440c:	call   8a4411 <_nv049782rm+0x31>	8a440d: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  8a4411:	mov    rsi,rax
  8a4414:	test   rax,rax
  8a4417:	je     8a446a <_nv049782rm+0x8a>
  8a4419:	mov    rax,QWORD PTR [rsi+0x8]
  8a441d:	add    rsp,0x8
  8a4421:	mov    rdx,r13
  8a4424:	mov    rdi,r12
  8a4427:	pop    r12
  8a4429:	pop    r13
  8a442b:	jmp    8a4430 <_nv049782rm+0x50>	8a442c: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  8a4430:	mov    edi,0xee4f3b0
  8a4435:	mov    esi,0x1d40000
  8a443a:	xor    eax,eax
  8a443c:	call   8a4441 <_nv049782rm+0x61>	8a443d: R_X86_64_PC32	_nv039914rm-0x4
  8a4441:	mov    edi,0x1d4
  8a4446:	call   8a444b <_nv049782rm+0x6b>	8a4447: R_X86_64_PC32	_nv039090rm-0x4
  8a444b:	add    rsp,0x8
  8a444f:	mov    eax,0x40
  8a4454:	pop    r12
  8a4456:	pop    r13
  8a4458:	ret    
  8a4459:	nop    DWORD PTR [rax+0x0]
  8a4460:	mov    edi,0x214
  8a4465:	call   8a446a <_nv049782rm+0x8a>	8a4466: R_X86_64_PC32	_nv039089rm-0x4
  8a446a:	mov    edi,0x15c
  8a446f:	call   8a4474 <_nv049782rm+0x94>	8a4470: R_X86_64_PC32	_nv039089rm-0x4
  8a4474:	mov    esi,0x1d80000
  8a4479:	mov    edi,0xee4f3b0
  8a447e:	xor    eax,eax
  8a4480:	call   8a4485 <_nv049782rm+0xa5>	8a4481: R_X86_64_PC32	_nv039914rm-0x4
  8a4485:	mov    edi,0x1d8
  8a448a:	call   8a448f <_nv049782rm+0xaf>	8a448b: R_X86_64_PC32	_nv039090rm-0x4
  8a448f:	jmp    8a444b <_nv049782rm+0x6b>
