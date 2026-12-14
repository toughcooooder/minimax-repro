
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007bb750 <_nv049197rm>:
  7bb750:	endbr64 
  7bb754:	push   r15
  7bb756:	push   r14
  7bb758:	push   r13
  7bb75a:	push   r12
  7bb75c:	mov    r12,rsi
  7bb75f:	push   rbx
  7bb760:	sub    rbp,0x10
  7bb764:	mov    rax,QWORD PTR [rdi+0x3a8]
  7bb76b:	mov    r13,QWORD PTR [rax+0x2e0]
  7bb772:	mov    rbx,QWORD PTR [r13+0x1f80]
  7bb779:	mov    eax,DWORD PTR [rbx+0x8c0]
  7bb77f:	mov    DWORD PTR [rsi],eax
  7bb781:	mov    eax,DWORD PTR [rbx+0x8c4]
  7bb787:	mov    DWORD PTR [rsi+0x4],eax
  7bb78a:	mov    eax,DWORD PTR [rbx+0x8c8]
  7bb790:	mov    DWORD PTR [rsi+0x8],eax
  7bb793:	mov    rdi,QWORD PTR [rbx+0x760]
  7bb79a:	call   7bb79f <_nv049197rm+0x4f>	7bb79b: R_X86_64_PC32	_nv015936rm-0x4
  7bb79f:	mov    DWORD PTR [r12+0xc],eax
  7bb7a4:	mov    eax,0xffffffff
  7bb7a9:	cmp    BYTE PTR [rbx+0x750],0x0
  7bb7b0:	mov    WORD PTR [rbp+0xe],ax
  7bb7b4:	je     7bb823 <_nv049197rm+0xd3>
  7bb7b6:	lea    r14,[rbx+0x750]
  7bb7bd:	nop    DWORD PTR [rax]
  7bb7c0:	mov    rdi,r14
  7bb7c3:	mov    rax,QWORD PTR [rbx+0x790]
  7bb7ca:	xor    ecx,ecx
  7bb7cc:	xor    edx,edx
  7bb7ce:	lea    rsi,[rbp+0xe]
  7bb7d2:	call   7bb7d7 <_nv049197rm+0x87>	7bb7d3: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bb7d7:	mov    rdi,rax
  7bb7da:	test   rax,rax
  7bb7dd:	je     7bb823 <_nv049197rm+0xd3>
  7bb7df:	mov    rax,QWORD PTR [rax+0x8]
  7bb7e3:	test   rax,rax
  7bb7e6:	je     7bb840 <_nv049197rm+0xf0>
  7bb7e8:	xor    esi,esi
  7bb7ea:	mov    rax,QWORD PTR [rax]
  7bb7ed:	call   7bb7f2 <_nv049197rm+0xa2>	7bb7ee: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bb7f2:	mov    rsi,rax
  7bb7f5:	test   rax,rax
  7bb7f8:	je     7bb84a <_nv049197rm+0xfa>
  7bb7fa:	movzx  eax,WORD PTR [rbp+0xe]
  7bb7fe:	mov    rdi,r13
  7bb801:	lea    rax,[rax+rax*8]
  7bb805:	lea    rdx,[r12+rax*4+0x10]
  7bb80a:	mov    rax,QWORD PTR [rsi+0x8]
  7bb80e:	call   7bb813 <_nv049197rm+0xc3>	7bb80f: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bb813:	mov    r15d,eax
  7bb816:	test   eax,eax
  7bb818:	jne    7bb888 <_nv049197rm+0x138>
  7bb81a:	cmp    BYTE PTR [rbx+0x750],0x0
  7bb821:	jne    7bb7c0 <_nv049197rm+0x70>
  7bb823:	xor    r15d,r15d
  7bb826:	pop    rbx
  7bb827:	mov    eax,r15d
  7bb82a:	pop    r12
  7bb82c:	pop    r13
  7bb82e:	pop    r14
  7bb830:	pop    r15
  7bb832:	add    rbp,0x10
  7bb836:	ret    
  7bb837:	nop    WORD PTR [rax+rax*1+0x0]
  7bb840:	mov    edi,0xed
  7bb845:	call   7bb84a <_nv049197rm+0xfa>	7bb846: R_X86_64_PC32	_nv039089rm-0x4
  7bb84a:	mov    edi,0xa5
  7bb84f:	mov    r15d,0x40
  7bb855:	call   7bb85a <_nv049197rm+0x10a>	7bb856: R_X86_64_PC32	_nv039089rm-0x4
  7bb85a:	mov    edx,0x40
  7bb85f:	mov    esi,0x12a1000
  7bb864:	xor    eax,eax
  7bb866:	mov    edi,0xec38a74
  7bb86b:	call   7bb870 <_nv049197rm+0x120>	7bb86c: R_X86_64_PC32	_nv039914rm-0x4
  7bb870:	mov    esi,0x12a
  7bb875:	mov    edi,0x40
  7bb87a:	call   7bb87f <_nv049197rm+0x12f>	7bb87b: R_X86_64_PC32	_nv039092rm-0x4
  7bb87f:	jmp    7bb826 <_nv049197rm+0xd6>
  7bb881:	nop    DWORD PTR [rax+0x0]
  7bb888:	movzx  edx,WORD PTR [rbp+0xe]
  7bb88c:	mov    ecx,eax
  7bb88e:	mov    esi,0x1341100
  7bb893:	mov    edi,0xec38a74
  7bb898:	xor    eax,eax
  7bb89a:	call   7bb89f <_nv049197rm+0x14f>	7bb89b: R_X86_64_PC32	_nv039914rm-0x4
  7bb89f:	jmp    7bb826 <_nv049197rm+0xd6>
