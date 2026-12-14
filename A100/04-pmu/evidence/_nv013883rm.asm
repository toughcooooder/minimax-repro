
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c26d0 <_nv013883rm>:
  7c26d0:	endbr64 
  7c26d4:	movzx  ecx,cx
  7c26d7:	imul   rcx,rcx,0xfc4
  7c26de:	lea    rax,[rcx+rsi*1+0x68]
  7c26e3:	mov    QWORD PTR [rdx],rax
  7c26e6:	xor    eax,eax
  7c26e8:	ret    
