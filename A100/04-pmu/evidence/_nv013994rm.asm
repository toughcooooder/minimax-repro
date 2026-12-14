
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007e0af0 <_nv013994rm>:
  7e0af0:	endbr64 
  7e0af4:	push   r15
  7e0af6:	push   r14
  7e0af8:	mov    r14,rdi
  7e0afb:	push   r13
  7e0afd:	mov    r13,rcx
  7e0b00:	push   r12
  7e0b02:	mov    r12,rsi
  7e0b05:	push   rbx
  7e0b06:	mov    rbx,rdx
  7e0b09:	test   rsi,rsi
  7e0b0c:	je     7e0b90 <_nv013994rm+0xa0>
  7e0b12:	mov    rdi,rsi
  7e0b15:	call   7e0b1a <_nv013994rm+0x2a>	7e0b16: R_X86_64_PC32	_nv015984rm-0x4
  7e0b1a:	mov    r15,rax
  7e0b1d:	test   rax,rax
  7e0b20:	je     7e0bd0 <_nv013994rm+0xe0>
  7e0b26:	test   rbx,rbx
  7e0b29:	je     7e0ba2 <_nv013994rm+0xb2>
  7e0b2b:	mov    rsi,r12
  7e0b2e:	mov    rcx,r13
  7e0b31:	mov    rdx,rbx
  7e0b34:	mov    rdi,r14
  7e0b37:	call   7e0b3c <_nv013994rm+0x4c>	7e0b38: R_X86_64_PC32	_nv044953rm-0x4
  7e0b3c:	mov    r12d,eax
  7e0b3f:	test   eax,eax
  7e0b41:	je     7e0b50 <_nv013994rm+0x60>
  7e0b43:	pop    rbx
  7e0b44:	mov    eax,r12d
  7e0b47:	pop    r12
  7e0b49:	pop    r13
  7e0b4b:	pop    r14
  7e0b4d:	pop    r15
  7e0b4f:	ret    
  7e0b50:	lea    rcx,[r13+0x80]
  7e0b57:	lea    rdx,[rbx+0x10c]
  7e0b5e:	mov    rdi,r14
  7e0b61:	lea    rsi,[r15+0x338]
  7e0b68:	call   7e0b6d <_nv013994rm+0x7d>	7e0b69: R_X86_64_PC32	_nv044952rm-0x4
  7e0b6d:	mov    r12d,eax
  7e0b70:	test   eax,eax
  7e0b72:	je     7e0b43 <_nv013994rm+0x53>
  7e0b74:	mov    edx,eax
  7e0b76:	mov    esi,0x15a1000
  7e0b7b:	mov    edi,0xecc0c70
  7e0b80:	xor    eax,eax
  7e0b82:	call   7e0b87 <_nv013994rm+0x97>	7e0b83: R_X86_64_PC32	_nv039914rm-0x4
  7e0b87:	jmp    7e0b43 <_nv013994rm+0x53>
  7e0b89:	nop    DWORD PTR [rax+0x0]
  7e0b90:	mov    edi,0xc2
  7e0b95:	xor    r15d,r15d
  7e0b98:	call   7e0b9d <_nv013994rm+0xad>	7e0b99: R_X86_64_PC32	_nv039089rm-0x4
  7e0b9d:	test   rbx,rbx
  7e0ba0:	jne    7e0b2b <_nv013994rm+0x3b>
  7e0ba2:	mov    esi,0x1400000
  7e0ba7:	mov    edi,0xecc0c70
  7e0bac:	xor    eax,eax
  7e0bae:	mov    r12d,0x3d
  7e0bb4:	call   7e0bb9 <_nv013994rm+0xc9>	7e0bb5: R_X86_64_PC32	_nv039914rm-0x4
  7e0bb9:	mov    edi,0x140
  7e0bbe:	call   7e0bc3 <_nv013994rm+0xd3>	7e0bbf: R_X86_64_PC32	_nv039090rm-0x4
  7e0bc3:	pop    rbx
  7e0bc4:	mov    eax,r12d
  7e0bc7:	pop    r12
  7e0bc9:	pop    r13
  7e0bcb:	pop    r14
  7e0bcd:	pop    r15
  7e0bcf:	ret    
  7e0bd0:	mov    edi,0x6b
  7e0bd5:	call   7e0bda <_nv013994rm+0xea>	7e0bd6: R_X86_64_PC32	_nv039089rm-0x4
  7e0bda:	mov    edi,0xc7
  7e0bdf:	call   7e0be4 <_nv013994rm+0xf4>	7e0be0: R_X86_64_PC32	_nv039089rm-0x4
  7e0be4:	jmp    7e0b26 <_nv013994rm+0x36>
