
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

0000000000178530 <_nv018709rm>:
  178530:	endbr64 
  178534:	movzx  ecx,cx
  178537:	mov    rax,rcx
  17853a:	shl    rax,0x5
  17853e:	add    rcx,rax
  178541:	lea    rax,[rsi+rcx*4+0x104]
  178549:	mov    QWORD PTR [rdx],rax
  17854c:	xor    eax,eax
  17854e:	ret    
