
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000001799d0 <_nv011528rm>:
  1799d0:	endbr64 
  1799d4:	push   r14
  1799d6:	push   r13
  1799d8:	mov    r13,rdi
  1799db:	push   r12
  1799dd:	push   rbx
  1799de:	mov    rbx,rdx
  1799e1:	sub    rsp,0x8
  1799e5:	mov    r14,QWORD PTR [rdi+0x1d98]
  1799ec:	call   1799f1 <_nv011528rm+0x21>	1799ed: R_X86_64_PC32	_nv015835rm-0x4
  1799f1:	mov    r12d,eax
  1799f4:	test   eax,eax
  1799f6:	jne    179ab0 <_nv011528rm+0xe0>
  1799fc:	mov    rax,QWORD PTR [r14+0x1550]
  179a03:	lea    rdi,[rax+0x4250]
  179a0a:	mov    rax,QWORD PTR [rax+0x4270]
  179a11:	test   rax,rax
  179a14:	je     179a58 <_nv011528rm+0x88>
  179a16:	xor    esi,esi
  179a18:	mov    rax,QWORD PTR [rax]
  179a1b:	call   179a20 <_nv011528rm+0x50>	179a1c: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  179a20:	mov    rsi,rax
  179a23:	test   rax,rax
  179a26:	je     179a62 <_nv011528rm+0x92>
  179a28:	mov    rax,QWORD PTR [rsi+0x8]
  179a2c:	lea    rdx,[rbx+0x4104]
  179a33:	mov    rdi,r13
  179a36:	call   179a3b <_nv011528rm+0x6b>	179a37: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  179a3b:	mov    r12d,eax
  179a3e:	test   eax,eax
  179a40:	jne    179ae0 <_nv011528rm+0x110>
  179a46:	add    rsp,0x8
  179a4a:	mov    eax,r12d
  179a4d:	pop    rbx
  179a4e:	pop    r12
  179a50:	pop    r13
  179a52:	pop    r14
  179a54:	ret    
  179a55:	nop    DWORD PTR [rax]
  179a58:	mov    edi,0x214
  179a5d:	call   179a62 <_nv011528rm+0x92>	179a5e: R_X86_64_PC32	_nv039089rm-0x4
  179a62:	mov    edi,0x15c
  179a67:	mov    r12d,0x40
  179a6d:	call   179a72 <_nv011528rm+0xa2>	179a6e: R_X86_64_PC32	_nv039089rm-0x4
  179a72:	mov    edx,0x40
  179a77:	mov    esi,0x1561000
  179a7c:	xor    eax,eax
  179a7e:	mov    edi,0xe6fb277
  179a83:	call   179a88 <_nv011528rm+0xb8>	179a84: R_X86_64_PC32	_nv039914rm-0x4
  179a88:	mov    esi,0x156
  179a8d:	mov    edi,0x40
  179a92:	call   179a97 <_nv011528rm+0xc7>	179a93: R_X86_64_PC32	_nv039092rm-0x4
  179a97:	add    rsp,0x8
  179a9b:	mov    eax,r12d
  179a9e:	pop    rbx
  179a9f:	pop    r12
  179aa1:	pop    r13
  179aa3:	pop    r14
  179aa5:	ret    
  179aa6:	nop    WORD PTR cs:[rax+rax*1+0x0]
  179ab0:	mov    edx,eax
  179ab2:	mov    esi,0x14f1000
  179ab7:	mov    edi,0xe6fb277
  179abc:	xor    eax,eax
  179abe:	call   179ac3 <_nv011528rm+0xf3>	179abf: R_X86_64_PC32	_nv039914rm-0x4
  179ac3:	mov    edi,r12d
  179ac6:	mov    esi,0x14f
  179acb:	call   179ad0 <_nv011528rm+0x100>	179acc: R_X86_64_PC32	_nv039092rm-0x4
  179ad0:	add    rsp,0x8
  179ad4:	mov    eax,r12d
  179ad7:	pop    rbx
  179ad8:	pop    r12
  179ada:	pop    r13
  179adc:	pop    r14
  179ade:	ret    
  179adf:	nop
  179ae0:	mov    edx,eax
  179ae2:	mov    esi,0x15c1000
  179ae7:	mov    edi,0xe6fb277
  179aec:	xor    eax,eax
  179aee:	call   179af3 <_nv011528rm+0x123>	179aef: R_X86_64_PC32	_nv039914rm-0x4
  179af3:	mov    esi,0x15c
  179af8:	mov    edi,r12d
  179afb:	call   179b00 <_nv011528rm+0x130>	179afc: R_X86_64_PC32	_nv039092rm-0x4
  179b00:	jmp    179a46 <_nv011528rm+0x76>
