
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c2a40 <_nv013882rm>:
  7c2a40:	endbr64 
  7c2a44:	sub    rsp,0x8
  7c2a48:	mov    rax,QWORD PTR [rdi+0x1e60]
  7c2a4f:	test   rax,rax
  7c2a52:	je     7c2aa8 <_nv013882rm+0x68>
  7c2a54:	cmp    BYTE PTR [rax+0xce5],0x0
  7c2a5b:	je     7c2a80 <_nv013882rm+0x40>
  7c2a5d:	movzx  ecx,cx
  7c2a60:	imul   rcx,rcx,0xf40
  7c2a67:	lea    rax,[rsi+rcx*1+0x70]
  7c2a6c:	mov    QWORD PTR [rdx],rax
  7c2a6f:	xor    eax,eax
  7c2a71:	add    rsp,0x8
  7c2a75:	ret    
  7c2a76:	nop    WORD PTR cs:[rax+rax*1+0x0]
  7c2a80:	cmp    BYTE PTR [rax+0xce4],0x0
  7c2a87:	je     7c2aa8 <_nv013882rm+0x68>
  7c2a89:	movzx  ecx,cx
  7c2a8c:	imul   rcx,rcx,0x7d0
  7c2a93:	lea    rax,[rsi+rcx*1+0x70]
  7c2a98:	mov    QWORD PTR [rdx],rax
  7c2a9b:	xor    eax,eax
  7c2a9d:	add    rsp,0x8
  7c2aa1:	ret    
  7c2aa2:	nop    WORD PTR [rax+rax*1+0x0]
  7c2aa8:	mov    edx,0x56
  7c2aad:	mov    esi,0x3e11000
  7c2ab2:	mov    edi,0xe45c372
  7c2ab7:	xor    eax,eax
  7c2ab9:	call   7c2abe <_nv013882rm+0x7e>	7c2aba: R_X86_64_PC32	_nv039914rm-0x4
  7c2abe:	mov    esi,0x3e1
  7c2ac3:	mov    edi,0x56
  7c2ac8:	call   7c2acd <_nv013882rm+0x8d>	7c2ac9: R_X86_64_PC32	_nv039092rm-0x4
  7c2acd:	mov    eax,0x56
  7c2ad2:	add    rsp,0x8
  7c2ad6:	ret    
