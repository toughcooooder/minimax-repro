
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007e09f0 <_nv013897rm>:
  7e09f0:	f3 0f 1e fa          	endbr64 
  7e09f4:	41 56                	push   r14
  7e09f6:	49 89 f6             	mov    r14,rsi
  7e09f9:	41 55                	push   r13
  7e09fb:	49 89 fd             	mov    r13,rdi
  7e09fe:	41 54                	push   r12
  7e0a00:	53                   	push   rbx
  7e0a01:	48 89 d3             	mov    rbx,rdx
  7e0a04:	48 83 ec 08          	sub    rsp,0x8
  7e0a08:	48 85 f6             	test   rsi,rsi
  7e0a0b:	0f 84 a7 00 00 00    	je     7e0ab8 <_nv013897rm+0xc8>
  7e0a11:	48 89 f7             	mov    rdi,rsi
  7e0a14:	e8 00 00 00 00       	call   7e0a19 <_nv013897rm+0x29>	7e0a15: R_X86_64_PC32	_nv015984rm-0x4
  7e0a19:	49 89 c4             	mov    r12,rax
  7e0a1c:	48 85 c0             	test   rax,rax
  7e0a1f:	0f 84 ab 00 00 00    	je     7e0ad0 <_nv013897rm+0xe0>
  7e0a25:	4c 89 f6             	mov    rsi,r14
  7e0a28:	48 89 da             	mov    rdx,rbx
  7e0a2b:	4c 89 ef             	mov    rdi,r13
  7e0a2e:	e8 00 00 00 00       	call   7e0a33 <_nv013897rm+0x43>	7e0a2f: R_X86_64_PC32	_nv044859rm-0x4
  7e0a33:	41 89 c6             	mov    r14d,eax
  7e0a36:	85 c0                	test   eax,eax
  7e0a38:	74 16                	je     7e0a50 <_nv013897rm+0x60>
  7e0a3a:	48 83 c4 08          	add    rsp,0x8
  7e0a3e:	44 89 f0             	mov    eax,r14d
  7e0a41:	5b                   	pop    rbx
  7e0a42:	41 5c                	pop    r12
  7e0a44:	41 5d                	pop    r13
  7e0a46:	41 5e                	pop    r14
  7e0a48:	c3                   	ret    
  7e0a49:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  7e0a50:	41 0f b6 84 24 30 03 00 00 	movzx  eax,BYTE PTR [r12+0x330]
  7e0a59:	48 8d 53 34          	lea    rdx,[rbx+0x34]
  7e0a5d:	49 8d b4 24 38 03 00 00 	lea    rsi,[r12+0x338]
  7e0a65:	4c 89 ef             	mov    rdi,r13
  7e0a68:	88 43 2c             	mov    BYTE PTR [rbx+0x2c],al
  7e0a6b:	41 0f b6 84 24 31 03 00 00 	movzx  eax,BYTE PTR [r12+0x331]
  7e0a74:	88 43 2d             	mov    BYTE PTR [rbx+0x2d],al
  7e0a77:	41 0f b7 84 24 32 03 00 00 	movzx  eax,WORD PTR [r12+0x332]
  7e0a80:	66 89 43 2e          	mov    WORD PTR [rbx+0x2e],ax
  7e0a84:	41 0f b7 84 24 34 03 00 00 	movzx  eax,WORD PTR [r12+0x334]
  7e0a8d:	66 89 43 30          	mov    WORD PTR [rbx+0x30],ax
  7e0a91:	e8 00 00 00 00       	call   7e0a96 <_nv013897rm+0xa6>	7e0a92: R_X86_64_PC32	_nv044901rm-0x4
  7e0a96:	41 89 c6             	mov    r14d,eax
  7e0a99:	85 c0                	test   eax,eax
  7e0a9b:	74 9d                	je     7e0a3a <_nv013897rm+0x4a>
  7e0a9d:	89 c2                	mov    edx,eax
  7e0a9f:	be 00 10 ef 00       	mov    esi,0xef1000
  7e0aa4:	bf 70 0c cc 0e       	mov    edi,0xecc0c70
  7e0aa9:	31 c0                	xor    eax,eax
  7e0aab:	e8 00 00 00 00       	call   7e0ab0 <_nv013897rm+0xc0>	7e0aac: R_X86_64_PC32	_nv039914rm-0x4
  7e0ab0:	eb 88                	jmp    7e0a3a <_nv013897rm+0x4a>
  7e0ab2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  7e0ab8:	bf c2 00 00 00       	mov    edi,0xc2
  7e0abd:	45 31 e4             	xor    r12d,r12d
  7e0ac0:	e8 00 00 00 00       	call   7e0ac5 <_nv013897rm+0xd5>	7e0ac1: R_X86_64_PC32	_nv039089rm-0x4
  7e0ac5:	e9 5b ff ff ff       	jmp    7e0a25 <_nv013897rm+0x35>
  7e0aca:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  7e0ad0:	bf 6b 00 00 00       	mov    edi,0x6b
  7e0ad5:	e8 00 00 00 00       	call   7e0ada <_nv013897rm+0xea>	7e0ad6: R_X86_64_PC32	_nv039089rm-0x4
  7e0ada:	bf c7 00 00 00       	mov    edi,0xc7
  7e0adf:	e8 00 00 00 00       	call   7e0ae4 <_nv013897rm+0xf4>	7e0ae0: R_X86_64_PC32	_nv039089rm-0x4
  7e0ae4:	e9 3c ff ff ff       	jmp    7e0a25 <_nv013897rm+0x35>
