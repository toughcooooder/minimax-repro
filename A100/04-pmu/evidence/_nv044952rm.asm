
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007e0580 <_nv044952rm>:
  7e0580:	endbr64 
  7e0584:	sub    rsp,0x8
  7e0588:	test   rdx,rdx
  7e058b:	je     7e0620 <_nv044952rm+0xa0>
  7e0591:	mov    rax,QWORD PTR [rcx+0x4]
  7e0595:	mov    QWORD PTR [rdx+0x4],rax
  7e0599:	mov    rax,QWORD PTR [rcx+0xc]
  7e059d:	mov    QWORD PTR [rdx+0xc],rax
  7e05a1:	mov    rax,QWORD PTR [rcx+0x14]
  7e05a5:	mov    QWORD PTR [rdx+0x14],rax
  7e05a9:	mov    rax,QWORD PTR [rcx+0x1c]
  7e05ad:	mov    QWORD PTR [rdx+0x1c],rax
  7e05b1:	mov    eax,DWORD PTR [rcx+0x24]
  7e05b4:	mov    DWORD PTR [rdx+0x24],eax
  7e05b7:	mov    rax,QWORD PTR [rcx+0x28]
  7e05bb:	mov    QWORD PTR [rdx+0x28],rax
  7e05bf:	mov    rax,QWORD PTR [rcx+0x30]
  7e05c3:	mov    QWORD PTR [rdx+0x30],rax
  7e05c7:	mov    rax,QWORD PTR [rcx+0x38]
  7e05cb:	mov    QWORD PTR [rdx+0x38],rax
  7e05cf:	mov    rax,QWORD PTR [rcx+0x40]
  7e05d3:	mov    QWORD PTR [rdx+0x40],rax
  7e05d7:	mov    rax,QWORD PTR [rcx+0x48]
  7e05db:	mov    QWORD PTR [rdx+0x48],rax
  7e05df:	mov    rax,QWORD PTR [rcx+0x50]
  7e05e3:	mov    QWORD PTR [rdx+0x50],rax
  7e05e7:	mov    eax,DWORD PTR [rcx+0x58]
  7e05ea:	mov    DWORD PTR [rdx+0x58],eax
  7e05ed:	cmp    BYTE PTR [rsi+0x11],0xff
  7e05f1:	je     7e05f9 <_nv044952rm+0x79>
  7e05f3:	mov    eax,DWORD PTR [rcx+0x5c]
  7e05f6:	mov    DWORD PTR [rdx+0x5c],eax
  7e05f9:	cmp    BYTE PTR [rsi+0x13],0xff
  7e05fd:	je     7e0610 <_nv044952rm+0x90>
  7e05ff:	mov    eax,DWORD PTR [rcx+0x60]
  7e0602:	mov    DWORD PTR [rdx+0x60],eax
  7e0605:	xor    eax,eax
  7e0607:	add    rsp,0x8
  7e060b:	ret    
  7e060c:	nop    DWORD PTR [rax+0x0]
  7e0610:	xor    eax,eax
  7e0612:	add    rsp,0x8
  7e0616:	ret    
  7e0617:	nop    WORD PTR [rax+rax*1+0x0]
  7e0620:	mov    esi,0xab0000
  7e0625:	mov    edi,0xebf4d76
  7e062a:	xor    eax,eax
  7e062c:	call   7e0631 <_nv044952rm+0xb1>	7e062d: R_X86_64_PC32	_nv039914rm-0x4
  7e0631:	mov    edi,0xab
  7e0636:	call   7e063b <_nv044952rm+0xbb>	7e0637: R_X86_64_PC32	_nv039090rm-0x4
  7e063b:	mov    eax,0x3d
  7e0640:	add    rsp,0x8
  7e0644:	ret    
