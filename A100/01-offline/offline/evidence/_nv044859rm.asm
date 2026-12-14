
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007daf20 <_nv044859rm>:
  7daf20:	f3 0f 1e fa          	endbr64 
  7daf24:	41 56                	push   r14
  7daf26:	49 89 fe             	mov    r14,rdi
  7daf29:	41 55                	push   r13
  7daf2b:	49 89 f5             	mov    r13,rsi
  7daf2e:	41 54                	push   r12
  7daf30:	49 89 d4             	mov    r12,rdx
  7daf33:	53                   	push   rbx
  7daf34:	48 83 ec 08          	sub    rsp,0x8
  7daf38:	48 85 f6             	test   rsi,rsi
  7daf3b:	74 6b                	je     7dafa8 <_nv044859rm+0x88>
  7daf3d:	48 89 f7             	mov    rdi,rsi
  7daf40:	e8 00 00 00 00       	call   7daf45 <_nv044859rm+0x25>	7daf41: R_X86_64_PC32	_nv015984rm-0x4
  7daf45:	48 89 c3             	mov    rbx,rax
  7daf48:	48 85 c0             	test   rax,rax
  7daf4b:	74 73                	je     7dafc0 <_nv044859rm+0xa0>
  7daf4d:	4c 89 e2             	mov    rdx,r12
  7daf50:	4c 89 ee             	mov    rsi,r13
  7daf53:	4c 89 f7             	mov    rdi,r14
  7daf56:	e8 00 00 00 00       	call   7daf5b <_nv044859rm+0x3b>	7daf57: R_X86_64_PC32	_nv044863rm-0x4
  7daf5b:	85 c0                	test   eax,eax
  7daf5d:	75 37                	jne    7daf96 <_nv044859rm+0x76>
  7daf5f:	0f b6 93 20 03 00 00 	movzx  edx,BYTE PTR [rbx+0x320]
  7daf66:	41 88 54 24 20       	mov    BYTE PTR [r12+0x20],dl
  7daf6b:	8b 93 24 03 00 00    	mov    edx,DWORD PTR [rbx+0x324]
  7daf71:	41 89 54 24 24       	mov    DWORD PTR [r12+0x24],edx
  7daf76:	0f b6 93 29 03 00 00 	movzx  edx,BYTE PTR [rbx+0x329]
  7daf7d:	41 88 54 24 28       	mov    BYTE PTR [r12+0x28],dl
  7daf82:	0f b7 93 2a 03 00 00 	movzx  edx,WORD PTR [rbx+0x32a]
  7daf89:	66 41 89 54 24 29    	mov    WORD PTR [r12+0x29],dx
  7daf8f:	c6 83 29 03 00 00 00 	mov    BYTE PTR [rbx+0x329],0x0
  7daf96:	48 83 c4 08          	add    rsp,0x8
  7daf9a:	5b                   	pop    rbx
  7daf9b:	41 5c                	pop    r12
  7daf9d:	41 5d                	pop    r13
  7daf9f:	41 5e                	pop    r14
  7dafa1:	c3                   	ret    
  7dafa2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  7dafa8:	bf c2 00 00 00       	mov    edi,0xc2
  7dafad:	31 db                	xor    ebx,ebx
  7dafaf:	e8 00 00 00 00       	call   7dafb4 <_nv044859rm+0x94>	7dafb0: R_X86_64_PC32	_nv039089rm-0x4
  7dafb4:	eb 97                	jmp    7daf4d <_nv044859rm+0x2d>
  7dafb6:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7dafc0:	bf 6b 00 00 00       	mov    edi,0x6b
  7dafc5:	e8 00 00 00 00       	call   7dafca <_nv044859rm+0xaa>	7dafc6: R_X86_64_PC32	_nv039089rm-0x4
  7dafca:	bf c7 00 00 00       	mov    edi,0xc7
  7dafcf:	e8 00 00 00 00       	call   7dafd4 <_nv044859rm+0xb4>	7dafd0: R_X86_64_PC32	_nv039089rm-0x4
  7dafd4:	e9 74 ff ff ff       	jmp    7daf4d <_nv044859rm+0x2d>
