
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007bfd50 <_nv049204rm>:
  7bfd50:	endbr64 
  7bfd54:	push   r12
  7bfd56:	mov    rax,QWORD PTR [rdi+0x3a8]
  7bfd5d:	mov    rdx,rsi
  7bfd60:	mov    rdi,QWORD PTR [rax+0x2e0]
  7bfd67:	mov    rsi,QWORD PTR [rdi+0x1f80]
  7bfd6e:	call   7bfd73 <_nv049204rm+0x23>	7bfd6f: R_X86_64_PC32	_nv043320rm-0x4
  7bfd73:	mov    r12d,eax
  7bfd76:	test   eax,eax
  7bfd78:	jne    7bfd80 <_nv049204rm+0x30>
  7bfd7a:	mov    eax,r12d
  7bfd7d:	pop    r12
  7bfd7f:	ret    
  7bfd80:	mov    edx,eax
  7bfd82:	mov    esi,0x6a01000
  7bfd87:	mov    edi,0xe928a85
  7bfd8c:	xor    eax,eax
  7bfd8e:	call   7bfd93 <_nv049204rm+0x43>	7bfd8f: R_X86_64_PC32	_nv039914rm-0x4
  7bfd93:	mov    edi,r12d
  7bfd96:	mov    esi,0x6a0
  7bfd9b:	call   7bfda0 <_nv049204rm+0x50>	7bfd9c: R_X86_64_PC32	_nv039092rm-0x4
  7bfda0:	mov    eax,r12d
  7bfda3:	pop    r12
  7bfda5:	ret    
