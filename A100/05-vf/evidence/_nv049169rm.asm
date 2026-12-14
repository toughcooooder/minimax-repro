
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

000000000073fe20 <_nv049169rm>:
  73fe20:	endbr64 
  73fe24:	push   r13
  73fe26:	mov    r13,rsi
  73fe29:	push   r12
  73fe2b:	sub    rsp,0x8
  73fe2f:	mov    rax,QWORD PTR [rdi+0x3a8]
  73fe36:	mov    r12,QWORD PTR [rax+0x2e0]
  73fe3d:	mov    rdx,QWORD PTR [r12+0x1da8]
  73fe45:	mov    rax,QWORD PTR [r12+0x1e60]
  73fe4d:	test   rdx,rdx
  73fe50:	je     73fef0 <_nv049169rm+0xd0>
  73fe56:	test   rax,rax
  73fe59:	je     73feb0 <_nv049169rm+0x90>
  73fe5b:	cmp    BYTE PTR [rax+0xc00],0x0
  73fe62:	je     73feb0 <_nv049169rm+0x90>
  73fe64:	mov    rdi,QWORD PTR [rdx+0x460]
  73fe6b:	test   rdi,rdi
  73fe6e:	je     73fec0 <_nv049169rm+0xa0>
  73fe70:	mov    rax,QWORD PTR [rdi+0x20]
  73fe74:	test   rax,rax
  73fe77:	je     73ff00 <_nv049169rm+0xe0>
  73fe7d:	xor    esi,esi
  73fe7f:	mov    rax,QWORD PTR [rax]
  73fe82:	call   73fe87 <_nv049169rm+0x67>	73fe83: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  73fe87:	mov    rsi,rax
  73fe8a:	test   rax,rax
  73fe8d:	je     73ff0a <_nv049169rm+0xea>
  73fe8f:	mov    rax,QWORD PTR [rsi+0x8]
  73fe93:	add    rsp,0x8
  73fe97:	mov    rdx,r13
  73fe9a:	mov    rdi,r12
  73fe9d:	pop    r12
  73fe9f:	pop    r13
  73fea1:	jmp    73fea6 <_nv049169rm+0x86>	73fea2: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  73fea6:	nop    WORD PTR cs:[rax+rax*1+0x0]
  73feb0:	mov    eax,0x40
  73feb5:	add    rsp,0x8
  73feb9:	pop    r12
  73febb:	pop    r13
  73febd:	ret    
  73febe:	xchg   ax,ax
  73fec0:	mov    edi,0x156
  73fec5:	call   73feca <_nv049169rm+0xaa>	73fec6: R_X86_64_PC32	_nv039089rm-0x4
  73feca:	mov    esi,0x3e20000
  73fecf:	mov    edi,0xe2ad10d
  73fed4:	xor    eax,eax
  73fed6:	call   73fedb <_nv049169rm+0xbb>	73fed7: R_X86_64_PC32	_nv039914rm-0x4
  73fedb:	mov    edi,0x3e2
  73fee0:	call   73fee5 <_nv049169rm+0xc5>	73fee1: R_X86_64_PC32	_nv039090rm-0x4
  73fee5:	mov    eax,0x40
  73feea:	jmp    73feb5 <_nv049169rm+0x95>
  73feec:	nop    DWORD PTR [rax+0x0]
  73fef0:	add    rsp,0x8
  73fef4:	mov    eax,0x56
  73fef9:	pop    r12
  73fefb:	pop    r13
  73fefd:	ret    
  73fefe:	xchg   ax,ax
  73ff00:	mov    edi,0x214
  73ff05:	call   73ff0a <_nv049169rm+0xea>	73ff06: R_X86_64_PC32	_nv039089rm-0x4
  73ff0a:	mov    edi,0x15c
  73ff0f:	call   73ff14 <_nv049169rm+0xf4>	73ff10: R_X86_64_PC32	_nv039089rm-0x4
  73ff14:	jmp    73feca <_nv049169rm+0xaa>
