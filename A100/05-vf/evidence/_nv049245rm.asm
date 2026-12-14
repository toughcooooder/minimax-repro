
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000008a47e0 <_nv049245rm>:
  8a47e0:	endbr64 
  8a47e4:	mov    rax,QWORD PTR [rdi+0x3a8]
  8a47eb:	mov    rdx,rsi
  8a47ee:	mov    rdi,QWORD PTR [rax+0x2e0]
  8a47f5:	mov    rsi,QWORD PTR [rdi+0x1db8]
  8a47fc:	test   rsi,rsi
  8a47ff:	je     8a4810 <_nv049245rm+0x30>
  8a4801:	jmp    8a4806 <_nv049245rm+0x26>	8a4802: R_X86_64_PC32	_nv049783rm-0x4
  8a4806:	nop    WORD PTR cs:[rax+rax*1+0x0]
  8a4810:	xor    eax,eax
  8a4812:	ret    
