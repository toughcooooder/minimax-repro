
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000001785c0 <_nv011093rm>:
  1785c0:	endbr64 
  1785c4:	push   r15
  1785c6:	mov    r15,rdi
  1785c9:	push   r14
  1785cb:	mov    r14,rdx
  1785ce:	push   r13
  1785d0:	push   r12
  1785d2:	mov    r12,rsi
  1785d5:	sub    rsp,0x8
  1785d9:	test   rsi,rsi
  1785dc:	je     1785e2 <_nv011093rm+0x22>	1785de: R_X86_64_PC32	.text+0x178593
  1785e2:	mov    rdi,rsi
  1785e5:	call   1785ea <_nv011093rm+0x2a>	1785e6: R_X86_64_PC32	_nv015907rm-0x4
  1785ea:	test   rax,rax
  1785ed:	je     1785f3 <_nv011093rm+0x33>	1785ef: R_X86_64_PC32	.text+0x1785a7
  1785f3:	cmp    BYTE PTR [rax+0x84a4],0x0
  1785fa:	je     178638 <_nv011093rm+0x78>
  1785fc:	mov    rcx,QWORD PTR [r12+0x88]
  178604:	mov    rdx,r14
  178607:	mov    rsi,r12
  17860a:	mov    rdi,r15
  17860d:	mov    rax,QWORD PTR [r12+0xc8]
  178615:	call   17861a <_nv011093rm+0x5a>	178616: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  17861a:	mov    r13d,eax
  17861d:	test   eax,eax
  17861f:	jne    178680 <_nv011093rm+0xc0>
  178621:	add    rsp,0x8
  178625:	mov    eax,r13d
  178628:	pop    r12
  17862a:	pop    r13
  17862c:	pop    r14
  17862e:	pop    r15
  178630:	ret    
  178631:	nop    DWORD PTR [rax+0x0]
  178638:	mov    rcx,QWORD PTR [rax+0x10]
  17863c:	xor    edx,edx
  17863e:	mov    rsi,r12
  178641:	mov    rdi,r15
  178644:	mov    rax,QWORD PTR [r12+0xc0]
  17864c:	call   178651 <_nv011093rm+0x91>	17864d: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  178651:	mov    r13d,eax
  178654:	test   eax,eax
  178656:	je     1785fc <_nv011093rm+0x3c>
  178658:	mov    edx,eax
  17865a:	mov    esi,0x4461000
  17865f:	mov    edi,0xe952aea
  178664:	xor    eax,eax
  178666:	call   17866b <_nv011093rm+0xab>	178667: R_X86_64_PC32	_nv039914rm-0x4
  17866b:	add    rsp,0x8
  17866f:	mov    eax,r13d
  178672:	pop    r12
  178674:	pop    r13
  178676:	pop    r14
  178678:	pop    r15
  17867a:	ret    
  17867b:	nop    DWORD PTR [rax+rax*1+0x0]
  178680:	mov    edx,eax
  178682:	mov    esi,0x4551000
  178687:	mov    edi,0xe952aea
  17868c:	xor    eax,eax
  17868e:	call   178693 <_nv011093rm+0xd3>	17868f: R_X86_64_PC32	_nv039914rm-0x4
  178693:	add    rsp,0x8
  178697:	mov    eax,r13d
  17869a:	pop    r12
  17869c:	pop    r13
  17869e:	pop    r14
  1786a0:	pop    r15
  1786a2:	ret    
