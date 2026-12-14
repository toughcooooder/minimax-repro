
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007e0d10 <_nv044855rm>:
  7e0d10:	endbr64 
  7e0d14:	push   r14
  7e0d16:	mov    r14,rdi
  7e0d19:	push   r13
  7e0d1b:	mov    r13,rsi
  7e0d1e:	push   r12
  7e0d20:	push   rbx
  7e0d21:	mov    rbx,rcx
  7e0d24:	sub    rsp,0x8
  7e0d28:	test   rcx,rcx
  7e0d2b:	je     7e0e60 <_nv044855rm+0x150>
  7e0d31:	cmp    BYTE PTR [rcx],0xb
  7e0d34:	jne    7e0e90 <_nv044855rm+0x180>
  7e0d3a:	cmp    BYTE PTR [rcx+0x331],0x0
  7e0d41:	je     7e0ee0 <_nv044855rm+0x1d0>
  7e0d47:	movzx  edx,dx
  7e0d4a:	call   7e0d4f <_nv044855rm+0x3f>	7e0d4b: R_X86_64_PC32	_nv044837rm-0x4
  7e0d4f:	mov    rdi,QWORD PTR [r13+0x0]
  7e0d53:	mov    r12d,eax
  7e0d56:	test   eax,eax
  7e0d58:	jne    7e0e48 <_nv044855rm+0x138>
  7e0d5e:	test   rdi,rdi
  7e0d61:	je     7e0f10 <_nv044855rm+0x200>
  7e0d67:	mov    rax,QWORD PTR [rdi+0x8]
  7e0d6b:	test   rax,rax
  7e0d6e:	je     7e0f40 <_nv044855rm+0x230>
  7e0d74:	mov    rax,QWORD PTR [rax]
  7e0d77:	mov    esi,0x1
  7e0d7c:	call   7e0d81 <_nv044855rm+0x71>	7e0d7d: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7e0d81:	test   rax,rax
  7e0d84:	je     7e0f4a <_nv044855rm+0x23a>
  7e0d8a:	mov    QWORD PTR [rax+0x10],0x0	7e0d8e: R_X86_64_32S	.text+0x7e09f0
  7e0d92:	lea    rcx,[rbx+0x338]
  7e0d99:	mov    rdi,r14
  7e0d9c:	mov    rdx,0x0	7e0d9f: R_X86_64_32S	_nv044894rm
  7e0da3:	mov    QWORD PTR [rax+0x8],0x0	7e0da7: R_X86_64_32S	.text+0x7e0760
  7e0dab:	mov    QWORD PTR [rax+0x20],0x0	7e0daf: R_X86_64_32S	.text+0x7e0af0
  7e0db3:	mov    QWORD PTR [rax+0x28],0x0	7e0db7: R_X86_64_32S	.text+0x7e08d0
  7e0dbb:	mov    QWORD PTR [rax+0x30],0x0	7e0dbf: R_X86_64_32S	.text+0x7e0bf0
  7e0dc3:	mov    r13,QWORD PTR [r13+0x0]
  7e0dc7:	mov    QWORD PTR [r13+0x20],0x0	7e0dcb: R_X86_64_32S	.text+0x7e0710
  7e0dcf:	movzx  eax,BYTE PTR [rbx+0x330]
  7e0dd6:	lea    rsi,[r13+0x338]
  7e0ddd:	mov    BYTE PTR [r13+0x330],al
  7e0de4:	movzx  eax,BYTE PTR [rbx+0x331]
  7e0deb:	mov    BYTE PTR [r13+0x331],al
  7e0df2:	movzx  eax,WORD PTR [rbx+0x332]
  7e0df9:	mov    WORD PTR [r13+0x332],ax
  7e0e01:	movzx  eax,WORD PTR [rbx+0x334]
  7e0e08:	mov    QWORD PTR [r13+0x248],0x0	7e0e0f: R_X86_64_32S	.text+0x7e06e0
  7e0e13:	mov    WORD PTR [r13+0x334],ax
  7e0e1b:	call   7e0e20 <_nv044855rm+0x110>	7e0e1c: R_X86_64_PC32	_nv018988rm-0x4
  7e0e20:	mov    r12d,eax
  7e0e23:	test   eax,eax
  7e0e25:	jne    7e0ec0 <_nv044855rm+0x1b0>
  7e0e2b:	mov    QWORD PTR [r13+0x8],0x0	7e0e2f: R_X86_64_32S	_nv044998rm
  7e0e33:	add    rsp,0x8
  7e0e37:	mov    eax,r12d
  7e0e3a:	pop    rbx
  7e0e3b:	pop    r12
  7e0e3d:	pop    r13
  7e0e3f:	pop    r14
  7e0e41:	ret    
  7e0e42:	nop    WORD PTR [rax+rax*1+0x0]
  7e0e48:	call   7e0e4d <_nv044855rm+0x13d>	7e0e49: R_X86_64_PC32	_nv044118rm-0x4
  7e0e4d:	add    rsp,0x8
  7e0e51:	mov    eax,r12d
  7e0e54:	pop    rbx
  7e0e55:	pop    r12
  7e0e57:	pop    r13
  7e0e59:	pop    r14
  7e0e5b:	ret    
  7e0e5c:	nop    DWORD PTR [rax+0x0]
  7e0e60:	mov    esi,0x4a0000
  7e0e65:	mov    edi,0xecc0c70
  7e0e6a:	xor    eax,eax
  7e0e6c:	mov    r12d,0x3d
  7e0e72:	call   7e0e77 <_nv044855rm+0x167>	7e0e73: R_X86_64_PC32	_nv039914rm-0x4
  7e0e77:	mov    edi,0x4a
  7e0e7c:	call   7e0e81 <_nv044855rm+0x171>	7e0e7d: R_X86_64_PC32	_nv039090rm-0x4
  7e0e81:	add    rsp,0x8
  7e0e85:	mov    eax,r12d
  7e0e88:	pop    rbx
  7e0e89:	pop    r12
  7e0e8b:	pop    r13
  7e0e8d:	pop    r14
  7e0e8f:	ret    
  7e0e90:	mov    esi,0x4b0000
  7e0e95:	mov    edi,0xecc0c70
  7e0e9a:	xor    eax,eax
  7e0e9c:	mov    r12d,0x3d
  7e0ea2:	call   7e0ea7 <_nv044855rm+0x197>	7e0ea3: R_X86_64_PC32	_nv039914rm-0x4
  7e0ea7:	mov    edi,0x4b
  7e0eac:	call   7e0eb1 <_nv044855rm+0x1a1>	7e0ead: R_X86_64_PC32	_nv039090rm-0x4
  7e0eb1:	jmp    7e0e33 <_nv044855rm+0x123>
  7e0eb6:	nop    WORD PTR cs:[rax+rax*1+0x0]
  7e0ec0:	mov    edx,eax
  7e0ec2:	mov    esi,0x811000
  7e0ec7:	mov    edi,0xecc0c70
  7e0ecc:	xor    eax,eax
  7e0ece:	call   7e0ed3 <_nv044855rm+0x1c3>	7e0ecf: R_X86_64_PC32	_nv039914rm-0x4
  7e0ed3:	jmp    7e0e33 <_nv044855rm+0x123>
  7e0ed8:	nop    DWORD PTR [rax+rax*1+0x0]
  7e0ee0:	mov    esi,0x530000
  7e0ee5:	mov    edi,0xecc0c70
  7e0eea:	xor    eax,eax
  7e0eec:	mov    r12d,0x3d
  7e0ef2:	call   7e0ef7 <_nv044855rm+0x1e7>	7e0ef3: R_X86_64_PC32	_nv039914rm-0x4
  7e0ef7:	mov    edi,0x53
  7e0efc:	call   7e0f01 <_nv044855rm+0x1f1>	7e0efd: R_X86_64_PC32	_nv039090rm-0x4
  7e0f01:	jmp    7e0e33 <_nv044855rm+0x123>
  7e0f06:	nop    WORD PTR cs:[rax+rax*1+0x0]
  7e0f10:	mov    edi,0xfb
  7e0f15:	call   7e0f1a <_nv044855rm+0x20a>	7e0f16: R_X86_64_PC32	_nv039089rm-0x4
  7e0f1a:	mov    esi,0x5e0000
  7e0f1f:	mov    edi,0xecc0c70
  7e0f24:	xor    eax,eax
  7e0f26:	mov    r12d,0x40
  7e0f2c:	call   7e0f31 <_nv044855rm+0x221>	7e0f2d: R_X86_64_PC32	_nv039914rm-0x4
  7e0f31:	mov    edi,0x5e
  7e0f36:	call   7e0f3b <_nv044855rm+0x22b>	7e0f37: R_X86_64_PC32	_nv039090rm-0x4
  7e0f3b:	jmp    7e0e33 <_nv044855rm+0x123>
  7e0f40:	mov    edi,0xed
  7e0f45:	call   7e0f4a <_nv044855rm+0x23a>	7e0f46: R_X86_64_PC32	_nv039089rm-0x4
  7e0f4a:	mov    edi,0x101
  7e0f4f:	call   7e0f54 <_nv044855rm+0x244>	7e0f50: R_X86_64_PC32	_nv039089rm-0x4
  7e0f54:	jmp    7e0f1a <_nv044855rm+0x20a>
