
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

0000000000179e70 <_nv011526rm>:
  179e70:	endbr64 
  179e74:	push   r15
  179e76:	mov    r15,rdi
  179e79:	push   r14
  179e7b:	lea    r14,[rcx+0x48110]
  179e82:	push   r13
  179e84:	push   r12
  179e86:	push   rbx
  179e87:	mov    rbx,rdx
  179e8a:	mov    r13,QWORD PTR [rdi+0x1d98]
  179e91:	call   179e96 <_nv011526rm+0x26>	179e92: R_X86_64_PC32	_nv015832rm-0x4
  179e96:	mov    r12d,eax
  179e99:	test   eax,eax
  179e9b:	jne    179f58 <_nv011526rm+0xe8>
  179ea1:	mov    rax,QWORD PTR [r13+0x1550]
  179ea8:	lea    rdi,[rax+0x4250]
  179eaf:	mov    rax,QWORD PTR [rax+0x4270]
  179eb6:	test   rax,rax
  179eb9:	je     179f08 <_nv011526rm+0x98>
  179ebb:	mov    esi,0x1
  179ec0:	mov    rax,QWORD PTR [rax]
  179ec3:	call   179ec8 <_nv011526rm+0x58>	179ec4: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  179ec8:	mov    rsi,rax
  179ecb:	test   rax,rax
  179ece:	je     179f12 <_nv011526rm+0xa2>
  179ed0:	mov    rax,QWORD PTR [rsi+0xc8]
  179ed7:	lea    rdx,[rbx+0x42104]
  179ede:	mov    rcx,r14
  179ee1:	mov    rdi,r15
  179ee4:	call   179ee9 <_nv011526rm+0x79>	179ee5: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  179ee9:	mov    r12d,eax
  179eec:	test   eax,eax
  179eee:	jne    179f88 <_nv011526rm+0x118>
  179ef4:	pop    rbx
  179ef5:	mov    eax,r12d
  179ef8:	pop    r12
  179efa:	pop    r13
  179efc:	pop    r14
  179efe:	pop    r15
  179f00:	ret    
  179f01:	nop    DWORD PTR [rax+0x0]
  179f08:	mov    edi,0x214
  179f0d:	call   179f12 <_nv011526rm+0xa2>	179f0e: R_X86_64_PC32	_nv039089rm-0x4
  179f12:	mov    edi,0x2d1
  179f17:	mov    r12d,0x40
  179f1d:	call   179f22 <_nv011526rm+0xb2>	179f1e: R_X86_64_PC32	_nv039089rm-0x4
  179f22:	mov    edx,0x40
  179f27:	mov    esi,0x1851000
  179f2c:	xor    eax,eax
  179f2e:	mov    edi,0xe6fb277
  179f33:	call   179f38 <_nv011526rm+0xc8>	179f34: R_X86_64_PC32	_nv039914rm-0x4
  179f38:	mov    esi,0x185
  179f3d:	mov    edi,0x40
  179f42:	call   179f47 <_nv011526rm+0xd7>	179f43: R_X86_64_PC32	_nv039092rm-0x4
  179f47:	pop    rbx
  179f48:	mov    eax,r12d
  179f4b:	pop    r12
  179f4d:	pop    r13
  179f4f:	pop    r14
  179f51:	pop    r15
  179f53:	ret    
  179f54:	nop    DWORD PTR [rax+0x0]
  179f58:	mov    edx,eax
  179f5a:	mov    esi,0x17d1000
  179f5f:	mov    edi,0xe6fb277
  179f64:	xor    eax,eax
  179f66:	call   179f6b <_nv011526rm+0xfb>	179f67: R_X86_64_PC32	_nv039914rm-0x4
  179f6b:	mov    edi,r12d
  179f6e:	mov    esi,0x17d
  179f73:	call   179f78 <_nv011526rm+0x108>	179f74: R_X86_64_PC32	_nv039092rm-0x4
  179f78:	pop    rbx
  179f79:	mov    eax,r12d
  179f7c:	pop    r12
  179f7e:	pop    r13
  179f80:	pop    r14
  179f82:	pop    r15
  179f84:	ret    
  179f85:	nop    DWORD PTR [rax]
  179f88:	mov    edx,eax
  179f8a:	mov    esi,0x18a1000
  179f8f:	mov    edi,0xe6fb277
  179f94:	xor    eax,eax
  179f96:	call   179f9b <_nv011526rm+0x12b>	179f97: R_X86_64_PC32	_nv039914rm-0x4
  179f9b:	mov    esi,0x18a
  179fa0:	mov    edi,r12d
  179fa3:	call   179fa8 <_nv011526rm+0x138>	179fa4: R_X86_64_PC32	_nv039092rm-0x4
  179fa8:	jmp    179ef4 <_nv011526rm+0x84>
