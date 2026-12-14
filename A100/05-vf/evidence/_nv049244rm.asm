
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000008a47a0 <_nv049244rm>:
  8a47a0:	endbr64 
  8a47a4:	mov    rax,QWORD PTR [rdi+0x3a8]
  8a47ab:	mov    rdx,rsi
  8a47ae:	mov    rdi,QWORD PTR [rax+0x2e0]
  8a47b5:	mov    rsi,QWORD PTR [rdi+0x1db8]
  8a47bc:	test   rsi,rsi
  8a47bf:	je     8a47d0 <_nv049244rm+0x30>
  8a47c1:	jmp    8a47c6 <_nv049244rm+0x26>	8a47c2: R_X86_64_PC32	_nv049782rm-0x4
  8a47c6:	nop    WORD PTR cs:[rax+rax*1+0x0]
  8a47d0:	xor    eax,eax
  8a47d2:	ret    
