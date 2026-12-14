
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007e0d10 <_nv044855rm>:
  7e0d10:	f3 0f 1e fa          	endbr64 
  7e0d14:	41 56                	push   r14
  7e0d16:	49 89 fe             	mov    r14,rdi
  7e0d19:	41 55                	push   r13
  7e0d1b:	49 89 f5             	mov    r13,rsi
  7e0d1e:	41 54                	push   r12
  7e0d20:	53                   	push   rbx
  7e0d21:	48 89 cb             	mov    rbx,rcx
  7e0d24:	48 83 ec 08          	sub    rsp,0x8
  7e0d28:	48 85 c9             	test   rcx,rcx
  7e0d2b:	0f 84 2f 01 00 00    	je     7e0e60 <_nv044855rm+0x150>
  7e0d31:	80 39 0b             	cmp    BYTE PTR [rcx],0xb
  7e0d34:	0f 85 56 01 00 00    	jne    7e0e90 <_nv044855rm+0x180>
  7e0d3a:	80 b9 31 03 00 00 00 	cmp    BYTE PTR [rcx+0x331],0x0
  7e0d41:	0f 84 99 01 00 00    	je     7e0ee0 <_nv044855rm+0x1d0>
  7e0d47:	0f b7 d2             	movzx  edx,dx
  7e0d4a:	e8 00 00 00 00       	call   7e0d4f <_nv044855rm+0x3f>	7e0d4b: R_X86_64_PC32	_nv044837rm-0x4
  7e0d4f:	49 8b 7d 00          	mov    rdi,QWORD PTR [r13+0x0]
  7e0d53:	41 89 c4             	mov    r12d,eax
  7e0d56:	85 c0                	test   eax,eax
  7e0d58:	0f 85 ea 00 00 00    	jne    7e0e48 <_nv044855rm+0x138>
  7e0d5e:	48 85 ff             	test   rdi,rdi
  7e0d61:	0f 84 a9 01 00 00    	je     7e0f10 <_nv044855rm+0x200>
  7e0d67:	48 8b 47 08          	mov    rax,QWORD PTR [rdi+0x8]
  7e0d6b:	48 85 c0             	test   rax,rax
  7e0d6e:	0f 84 cc 01 00 00    	je     7e0f40 <_nv044855rm+0x230>
  7e0d74:	48 8b 00             	mov    rax,QWORD PTR [rax]
  7e0d77:	be 01 00 00 00       	mov    esi,0x1
  7e0d7c:	e8 00 00 00 00       	call   7e0d81 <_nv044855rm+0x71>	7e0d7d: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7e0d81:	48 85 c0             	test   rax,rax
  7e0d84:	0f 84 c0 01 00 00    	je     7e0f4a <_nv044855rm+0x23a>
  7e0d8a:	48 c7 40 10 00 00 00 00 	mov    QWORD PTR [rax+0x10],0x0	7e0d8e: R_X86_64_32S	.text+0x7e09f0
  7e0d92:	48 8d 8b 38 03 00 00 	lea    rcx,[rbx+0x338]
  7e0d99:	4c 89 f7             	mov    rdi,r14
  7e0d9c:	48 c7 c2 00 00 00 00 	mov    rdx,0x0	7e0d9f: R_X86_64_32S	_nv044894rm
  7e0da3:	48 c7 40 08 00 00 00 00 	mov    QWORD PTR [rax+0x8],0x0	7e0da7: R_X86_64_32S	.text+0x7e0760
  7e0dab:	48 c7 40 20 00 00 00 00 	mov    QWORD PTR [rax+0x20],0x0	7e0daf: R_X86_64_32S	.text+0x7e0af0
  7e0db3:	48 c7 40 28 00 00 00 00 	mov    QWORD PTR [rax+0x28],0x0	7e0db7: R_X86_64_32S	.text+0x7e08d0
  7e0dbb:	48 c7 40 30 00 00 00 00 	mov    QWORD PTR [rax+0x30],0x0	7e0dbf: R_X86_64_32S	.text+0x7e0bf0
  7e0dc3:	4d 8b 6d 00          	mov    r13,QWORD PTR [r13+0x0]
  7e0dc7:	49 c7 45 20 00 00 00 00 	mov    QWORD PTR [r13+0x20],0x0	7e0dcb: R_X86_64_32S	.text+0x7e0710
  7e0dcf:	0f b6 83 30 03 00 00 	movzx  eax,BYTE PTR [rbx+0x330]
  7e0dd6:	49 8d b5 38 03 00 00 	lea    rsi,[r13+0x338]
  7e0ddd:	41 88 85 30 03 00 00 	mov    BYTE PTR [r13+0x330],al
  7e0de4:	0f b6 83 31 03 00 00 	movzx  eax,BYTE PTR [rbx+0x331]
  7e0deb:	41 88 85 31 03 00 00 	mov    BYTE PTR [r13+0x331],al
  7e0df2:	0f b7 83 32 03 00 00 	movzx  eax,WORD PTR [rbx+0x332]
  7e0df9:	66 41 89 85 32 03 00 00 	mov    WORD PTR [r13+0x332],ax
  7e0e01:	0f b7 83 34 03 00 00 	movzx  eax,WORD PTR [rbx+0x334]
  7e0e08:	49 c7 85 48 02 00 00 00 00 00 00 	mov    QWORD PTR [r13+0x248],0x0	7e0e0f: R_X86_64_32S	.text+0x7e06e0
  7e0e13:	66 41 89 85 34 03 00 00 	mov    WORD PTR [r13+0x334],ax
  7e0e1b:	e8 00 00 00 00       	call   7e0e20 <_nv044855rm+0x110>	7e0e1c: R_X86_64_PC32	_nv018988rm-0x4
  7e0e20:	41 89 c4             	mov    r12d,eax
  7e0e23:	85 c0                	test   eax,eax
  7e0e25:	0f 85 95 00 00 00    	jne    7e0ec0 <_nv044855rm+0x1b0>
  7e0e2b:	49 c7 45 08 00 00 00 00 	mov    QWORD PTR [r13+0x8],0x0	7e0e2f: R_X86_64_32S	_nv044998rm
  7e0e33:	48 83 c4 08          	add    rsp,0x8
  7e0e37:	44 89 e0             	mov    eax,r12d
  7e0e3a:	5b                   	pop    rbx
  7e0e3b:	41 5c                	pop    r12
  7e0e3d:	41 5d                	pop    r13
  7e0e3f:	41 5e                	pop    r14
  7e0e41:	c3                   	ret    
  7e0e42:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  7e0e48:	e8 00 00 00 00       	call   7e0e4d <_nv044855rm+0x13d>	7e0e49: R_X86_64_PC32	_nv044118rm-0x4
  7e0e4d:	48 83 c4 08          	add    rsp,0x8
  7e0e51:	44 89 e0             	mov    eax,r12d
  7e0e54:	5b                   	pop    rbx
  7e0e55:	41 5c                	pop    r12
  7e0e57:	41 5d                	pop    r13
  7e0e59:	41 5e                	pop    r14
  7e0e5b:	c3                   	ret    
  7e0e5c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  7e0e60:	be 00 00 4a 00       	mov    esi,0x4a0000
  7e0e65:	bf 70 0c cc 0e       	mov    edi,0xecc0c70
  7e0e6a:	31 c0                	xor    eax,eax
  7e0e6c:	41 bc 3d 00 00 00    	mov    r12d,0x3d
  7e0e72:	e8 00 00 00 00       	call   7e0e77 <_nv044855rm+0x167>	7e0e73: R_X86_64_PC32	_nv039914rm-0x4
  7e0e77:	bf 4a 00 00 00       	mov    edi,0x4a
  7e0e7c:	e8 00 00 00 00       	call   7e0e81 <_nv044855rm+0x171>	7e0e7d: R_X86_64_PC32	_nv039090rm-0x4
  7e0e81:	48 83 c4 08          	add    rsp,0x8
  7e0e85:	44 89 e0             	mov    eax,r12d
  7e0e88:	5b                   	pop    rbx
  7e0e89:	41 5c                	pop    r12
  7e0e8b:	41 5d                	pop    r13
  7e0e8d:	41 5e                	pop    r14
  7e0e8f:	c3                   	ret    
  7e0e90:	be 00 00 4b 00       	mov    esi,0x4b0000
  7e0e95:	bf 70 0c cc 0e       	mov    edi,0xecc0c70
  7e0e9a:	31 c0                	xor    eax,eax
  7e0e9c:	41 bc 3d 00 00 00    	mov    r12d,0x3d
  7e0ea2:	e8 00 00 00 00       	call   7e0ea7 <_nv044855rm+0x197>	7e0ea3: R_X86_64_PC32	_nv039914rm-0x4
  7e0ea7:	bf 4b 00 00 00       	mov    edi,0x4b
  7e0eac:	e8 00 00 00 00       	call   7e0eb1 <_nv044855rm+0x1a1>	7e0ead: R_X86_64_PC32	_nv039090rm-0x4
  7e0eb1:	e9 7d ff ff ff       	jmp    7e0e33 <_nv044855rm+0x123>
  7e0eb6:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7e0ec0:	89 c2                	mov    edx,eax
  7e0ec2:	be 00 10 81 00       	mov    esi,0x811000
  7e0ec7:	bf 70 0c cc 0e       	mov    edi,0xecc0c70
  7e0ecc:	31 c0                	xor    eax,eax
  7e0ece:	e8 00 00 00 00       	call   7e0ed3 <_nv044855rm+0x1c3>	7e0ecf: R_X86_64_PC32	_nv039914rm-0x4
  7e0ed3:	e9 5b ff ff ff       	jmp    7e0e33 <_nv044855rm+0x123>
  7e0ed8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  7e0ee0:	be 00 00 53 00       	mov    esi,0x530000
  7e0ee5:	bf 70 0c cc 0e       	mov    edi,0xecc0c70
  7e0eea:	31 c0                	xor    eax,eax
  7e0eec:	41 bc 3d 00 00 00    	mov    r12d,0x3d
  7e0ef2:	e8 00 00 00 00       	call   7e0ef7 <_nv044855rm+0x1e7>	7e0ef3: R_X86_64_PC32	_nv039914rm-0x4
  7e0ef7:	bf 53 00 00 00       	mov    edi,0x53
  7e0efc:	e8 00 00 00 00       	call   7e0f01 <_nv044855rm+0x1f1>	7e0efd: R_X86_64_PC32	_nv039090rm-0x4
  7e0f01:	e9 2d ff ff ff       	jmp    7e0e33 <_nv044855rm+0x123>
  7e0f06:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7e0f10:	bf fb 00 00 00       	mov    edi,0xfb
  7e0f15:	e8 00 00 00 00       	call   7e0f1a <_nv044855rm+0x20a>	7e0f16: R_X86_64_PC32	_nv039089rm-0x4
  7e0f1a:	be 00 00 5e 00       	mov    esi,0x5e0000
  7e0f1f:	bf 70 0c cc 0e       	mov    edi,0xecc0c70
  7e0f24:	31 c0                	xor    eax,eax
  7e0f26:	41 bc 40 00 00 00    	mov    r12d,0x40
  7e0f2c:	e8 00 00 00 00       	call   7e0f31 <_nv044855rm+0x221>	7e0f2d: R_X86_64_PC32	_nv039914rm-0x4
  7e0f31:	bf 5e 00 00 00       	mov    edi,0x5e
  7e0f36:	e8 00 00 00 00       	call   7e0f3b <_nv044855rm+0x22b>	7e0f37: R_X86_64_PC32	_nv039090rm-0x4
  7e0f3b:	e9 f3 fe ff ff       	jmp    7e0e33 <_nv044855rm+0x123>
  7e0f40:	bf ed 00 00 00       	mov    edi,0xed
  7e0f45:	e8 00 00 00 00       	call   7e0f4a <_nv044855rm+0x23a>	7e0f46: R_X86_64_PC32	_nv039089rm-0x4
  7e0f4a:	bf 01 01 00 00       	mov    edi,0x101
  7e0f4f:	e8 00 00 00 00       	call   7e0f54 <_nv044855rm+0x244>	7e0f50: R_X86_64_PC32	_nv039089rm-0x4
  7e0f54:	eb c4                	jmp    7e0f1a <_nv044855rm+0x20a>
