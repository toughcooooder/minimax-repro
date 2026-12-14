
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007bf6d0 <_nv043320rm>:
  7bf6d0:	endbr64 
  7bf6d4:	push   r15
  7bf6d6:	mov    r15,rsi
  7bf6d9:	push   r14
  7bf6db:	push   r13
  7bf6dd:	mov    r13,rdi
  7bf6e0:	push   r12
  7bf6e2:	push   rbx
  7bf6e3:	sub    rbp,0x20
  7bf6e7:	movzx  eax,BYTE PTR [rsi+0x1010]
  7bf6ee:	mov    rbx,rdx
  7bf6f1:	mov    r14,QWORD PTR [rdi+0x1e60]
  7bf6f8:	mov    BYTE PTR [rdx],al
  7bf6fa:	movzx  eax,BYTE PTR [rsi+0x1011]
  7bf701:	mov    BYTE PTR [rdx+0x1],al
  7bf704:	mov    rdi,QWORD PTR [rsi+0xeb0]
  7bf70b:	call   7bf710 <_nv043320rm+0x40>	7bf70c: R_X86_64_PC32	_nv015936rm-0x4
  7bf710:	lea    rdi,[r15+0x1014]
  7bf717:	mov    DWORD PTR [rbx+0x4],eax
  7bf71a:	call   7bf71f <_nv043320rm+0x4f>	7bf71b: R_X86_64_PC32	_nv015936rm-0x4
  7bf71f:	lea    rdi,[r15+0x102c]
  7bf726:	mov    DWORD PTR [rbx+0x8],eax
  7bf729:	call   7bf72e <_nv043320rm+0x5e>	7bf72a: R_X86_64_PC32	_nv015936rm-0x4
  7bf72e:	lea    rdi,[r15+0x1038]
  7bf735:	mov    DWORD PTR [rbx+0x10],eax
  7bf738:	call   7bf73d <_nv043320rm+0x6d>	7bf739: R_X86_64_PC32	_nv015936rm-0x4
  7bf73d:	lea    rdi,[r15+0x1048]
  7bf744:	mov    DWORD PTR [rbx+0x14],eax
  7bf747:	call   7bf74c <_nv043320rm+0x7c>	7bf748: R_X86_64_PC32	_nv015936rm-0x4
  7bf74c:	lea    rdx,[rbx+0xc]
  7bf750:	lea    rdi,[r15+0x1054]
  7bf757:	mov    DWORD PTR [rbx+0x18],eax
  7bf75a:	movzx  esi,WORD PTR [r15+0x1054]
  7bf762:	call   7bf767 <_nv043320rm+0x97>	7bf763: R_X86_64_PC32	_nv015931rm-0x4
  7bf767:	mov    r12d,eax
  7bf76a:	test   eax,eax
  7bf76c:	jne    7bfc70 <_nv043320rm+0x5a0>
  7bf772:	movzx  esi,WORD PTR [r15+0x1060]
  7bf77a:	lea    rdx,[rbx+0x1c]
  7bf77e:	lea    rdi,[r15+0x1060]
  7bf785:	call   7bf78a <_nv043320rm+0xba>	7bf786: R_X86_64_PC32	_nv015931rm-0x4
  7bf78a:	mov    r12d,eax
  7bf78d:	test   eax,eax
  7bf78f:	jne    7bfc98 <_nv043320rm+0x5c8>
  7bf795:	movzx  esi,WORD PTR [r15+0x106c]
  7bf79d:	lea    rdx,[rbx+0x20]
  7bf7a1:	lea    rdi,[r15+0x106c]
  7bf7a8:	call   7bf7ad <_nv043320rm+0xdd>	7bf7a9: R_X86_64_PC32	_nv015931rm-0x4
  7bf7ad:	mov    r12d,eax
  7bf7b0:	test   eax,eax
  7bf7b2:	jne    7bfcc0 <_nv043320rm+0x5f0>
  7bf7b8:	lea    rdx,[r15+0x1098]
  7bf7bf:	mov    ecx,0x20
  7bf7c4:	mov    esi,0x20
  7bf7c9:	lea    rdi,[rbx+0x1ad8]
  7bf7d0:	call   7bf7d5 <_nv043320rm+0x105>	7bf7d1: R_X86_64_PC32	_nv044112rm-0x4
  7bf7d5:	mov    eax,DWORD PTR [r15+0x10b8]
  7bf7dc:	mov    DWORD PTR [rbx+0x1af8],eax
  7bf7e2:	movzx  eax,BYTE PTR [r15+0x1010]
  7bf7ea:	mov    BYTE PTR [rbx],al
  7bf7ec:	cmp    al,0x2f
  7bf7ee:	ja     7bfad8 <_nv043320rm+0x408>
  7bf7f4:	xor    esi,esi
  7bf7f6:	mov    WORD PTR [rbx+0x28],si
  7bf7fa:	test   r14,r14
  7bf7fd:	je     7bfc50 <_nv043320rm+0x580>
  7bf803:	cmp    BYTE PTR [r14+0xcc4],0x0
  7bf80b:	setne  BYTE PTR [rbx+0x2a]
  7bf80f:	mov    ecx,0x11
  7bf814:	movzx  eax,BYTE PTR [r15+0x1085]
  7bf81c:	lea    rdx,[r15+0x1084]
  7bf823:	lea    rdi,[rbx+0x40]
  7bf827:	mov    esi,0x11
  7bf82c:	mov    BYTE PTR [rbx+0x24],al
  7bf82f:	movzx  eax,BYTE PTR [r15+0x1084]
  7bf837:	mov    BYTE PTR [rbx+0x25],al
  7bf83a:	movzx  eax,BYTE PTR [r15+0x108c]
  7bf842:	mov    BYTE PTR [rbx+0x26],al
  7bf845:	call   7bf84a <_nv043320rm+0x17a>	7bf846: R_X86_64_PC32	_nv044112rm-0x4
  7bf84a:	mov    eax,DWORD PTR [r15+0x1808]
  7bf851:	mov    ecx,0xffffffff
  7bf856:	mov    WORD PTR [rbp+0x1e],cx
  7bf85a:	mov    DWORD PTR [rbx+0x1b24],eax
  7bf860:	cmp    BYTE PTR [r15+0xea0],0x0
  7bf868:	je     7bf920 <_nv043320rm+0x250>
  7bf86e:	lea    rax,[r15+0xea0]
  7bf875:	lea    r14,[rbp+0x1e]
  7bf879:	xor    ecx,ecx
  7bf87b:	xor    edx,edx
  7bf87d:	mov    rdi,rax
  7bf880:	mov    QWORD PTR [rbp+0x8],rax
  7bf884:	mov    rsi,r14
  7bf887:	mov    rax,QWORD PTR [r15+0xee0]
  7bf88e:	call   7bf893 <_nv043320rm+0x1c3>	7bf88f: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf893:	mov    rdi,rax
  7bf896:	test   rax,rax
  7bf899:	je     7bf920 <_nv043320rm+0x250>
  7bf89f:	nop
  7bf8a0:	mov    rax,QWORD PTR [rdi+0x8]
  7bf8a4:	test   rax,rax
  7bf8a7:	je     7bfb98 <_nv043320rm+0x4c8>
  7bf8ad:	xor    esi,esi
  7bf8af:	mov    rax,QWORD PTR [rax]
  7bf8b2:	call   7bf8b7 <_nv043320rm+0x1e7>	7bf8b3: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf8b7:	mov    rsi,rax
  7bf8ba:	test   rax,rax
  7bf8bd:	je     7bfba2 <_nv043320rm+0x4d2>
  7bf8c3:	movzx  eax,WORD PTR [rbp+0x1e]
  7bf8c7:	mov    rdi,r13
  7bf8ca:	lea    rdx,[rax+rax*4]
  7bf8ce:	lea    rax,[rax+rdx*2]
  7bf8d2:	shl    rax,0x4
  7bf8d6:	lea    rdx,[rbx+rax*1+0x54]
  7bf8db:	mov    rax,QWORD PTR [rsi+0x8]
  7bf8df:	call   7bf8e4 <_nv043320rm+0x214>	7bf8e0: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf8e4:	mov    ecx,eax
  7bf8e6:	test   eax,eax
  7bf8e8:	jne    7bfc28 <_nv043320rm+0x558>
  7bf8ee:	cmp    BYTE PTR [r15+0xea0],0x0
  7bf8f6:	je     7bf920 <_nv043320rm+0x250>
  7bf8f8:	mov    rdi,QWORD PTR [rbp+0x8]
  7bf8fc:	mov    rax,QWORD PTR [r15+0xee0]
  7bf903:	xor    ecx,ecx
  7bf905:	xor    edx,edx
  7bf907:	mov    rsi,r14
  7bf90a:	call   7bf90f <_nv043320rm+0x23f>	7bf90b: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf90f:	mov    rdi,rax
  7bf912:	test   rax,rax
  7bf915:	jne    7bf8a0 <_nv043320rm+0x1d0>
  7bf917:	nop    WORD PTR [rax+rax*1+0x0]
  7bf920:	mov    rdi,QWORD PTR [r15+0x10d8]
  7bf927:	call   7bf92c <_nv043320rm+0x25c>	7bf928: R_X86_64_PC32	_nv015936rm-0x4
  7bf92c:	mov    edx,0xffffffff
  7bf931:	mov    DWORD PTR [rbx+0x1654],eax
  7bf937:	cmp    BYTE PTR [r15+0x10c8],0x0
  7bf93f:	mov    WORD PTR [rbp+0x1e],dx
  7bf943:	je     7bf9f8 <_nv043320rm+0x328>
  7bf949:	lea    rax,[r15+0x10c8]
  7bf950:	lea    r14,[rbp+0x1e]
  7bf954:	xor    ecx,ecx
  7bf956:	xor    edx,edx
  7bf958:	mov    rdi,rax
  7bf95b:	mov    QWORD PTR [rbp+0x8],rax
  7bf95f:	mov    rsi,r14
  7bf962:	mov    rax,QWORD PTR [r15+0x1108]
  7bf969:	call   7bf96e <_nv043320rm+0x29e>	7bf96a: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf96e:	mov    rdi,rax
  7bf971:	test   rax,rax
  7bf974:	je     7bf9f8 <_nv043320rm+0x328>
  7bf97a:	nop    WORD PTR [rax+rax*1+0x0]
  7bf980:	mov    rax,QWORD PTR [rdi+0x8]
  7bf984:	test   rax,rax
  7bf987:	je     7bfbe0 <_nv043320rm+0x510>
  7bf98d:	xor    esi,esi
  7bf98f:	mov    rax,QWORD PTR [rax]
  7bf992:	call   7bf997 <_nv043320rm+0x2c7>	7bf993: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf997:	mov    rsi,rax
  7bf99a:	test   rax,rax
  7bf99d:	je     7bfbea <_nv043320rm+0x51a>
  7bf9a3:	movzx  eax,WORD PTR [rbp+0x1e]
  7bf9a7:	mov    rdi,r13
  7bf9aa:	lea    rax,[rax+rax*8]
  7bf9ae:	lea    rdx,[rbx+rax*4+0x1658]
  7bf9b6:	mov    rax,QWORD PTR [rsi+0x8]
  7bf9ba:	call   7bf9bf <_nv043320rm+0x2ef>	7bf9bb: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf9bf:	mov    ecx,eax
  7bf9c1:	test   eax,eax
  7bf9c3:	jne    7bfd29 <_nv043320rm+0x659>
  7bf9c9:	cmp    BYTE PTR [r15+0x10c8],0x0
  7bf9d1:	je     7bf9f8 <_nv043320rm+0x328>
  7bf9d3:	mov    rdi,QWORD PTR [rbp+0x8]
  7bf9d7:	mov    rax,QWORD PTR [r15+0x1108]
  7bf9de:	xor    ecx,ecx
  7bf9e0:	xor    edx,edx
  7bf9e2:	mov    rsi,r14
  7bf9e5:	call   7bf9ea <_nv043320rm+0x31a>	7bf9e6: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bf9ea:	mov    rdi,rax
  7bf9ed:	test   rax,rax
  7bf9f0:	jne    7bf980 <_nv043320rm+0x2b0>
  7bf9f2:	nop    WORD PTR [rax+rax*1+0x0]
  7bf9f8:	mov    rdi,QWORD PTR [r15+0x1330]
  7bf9ff:	call   7bfa04 <_nv043320rm+0x334>	7bfa00: R_X86_64_PC32	_nv015936rm-0x4
  7bfa04:	mov    DWORD PTR [rbx+0x1afc],eax
  7bfa0a:	mov    eax,0xffffffff
  7bfa0f:	cmp    BYTE PTR [r15+0x1320],0x0
  7bfa17:	mov    WORD PTR [rbp+0x1e],ax
  7bfa1b:	je     7bfac2 <_nv043320rm+0x3f2>
  7bfa21:	lea    rax,[r15+0x1320]
  7bfa28:	lea    r14,[rbp+0x1e]
  7bfa2c:	xor    ecx,ecx
  7bfa2e:	xor    edx,edx
  7bfa30:	mov    rdi,rax
  7bfa33:	mov    QWORD PTR [rbp+0x8],rax
  7bfa37:	mov    rsi,r14
  7bfa3a:	mov    rax,QWORD PTR [r15+0x1360]
  7bfa41:	call   7bfa46 <_nv043320rm+0x376>	7bfa42: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bfa46:	mov    rdi,rax
  7bfa49:	test   rax,rax
  7bfa4c:	je     7bfac2 <_nv043320rm+0x3f2>
  7bfa4e:	xchg   ax,ax
  7bfa50:	mov    rax,QWORD PTR [rdi+0x8]
  7bfa54:	test   rax,rax
  7bfa57:	je     7bfce5 <_nv043320rm+0x615>
  7bfa5d:	xor    esi,esi
  7bfa5f:	mov    rax,QWORD PTR [rax]
  7bfa62:	call   7bfa67 <_nv043320rm+0x397>	7bfa63: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bfa67:	mov    rsi,rax
  7bfa6a:	test   rax,rax
  7bfa6d:	je     7bfcef <_nv043320rm+0x61f>
  7bfa73:	movzx  eax,WORD PTR [rbp+0x1e]
  7bfa77:	mov    rdi,r13
  7bfa7a:	lea    rax,[rax+rax*2]
  7bfa7e:	lea    rdx,[rbx+rax*2+0x1b00]
  7bfa86:	mov    rax,QWORD PTR [rsi+0x8]
  7bfa8a:	call   7bfa8f <_nv043320rm+0x3bf>	7bfa8b: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bfa8f:	mov    ecx,eax
  7bfa91:	test   eax,eax
  7bfa93:	jne    7bfd3a <_nv043320rm+0x66a>
  7bfa99:	cmp    BYTE PTR [r15+0x1320],0x0
  7bfaa1:	je     7bfac2 <_nv043320rm+0x3f2>
  7bfaa3:	mov    rdi,QWORD PTR [rbp+0x8]
  7bfaa7:	mov    rax,QWORD PTR [r15+0x1360]
  7bfaae:	xor    ecx,ecx
  7bfab0:	xor    edx,edx
  7bfab2:	mov    rsi,r14
  7bfab5:	call   7bfaba <_nv043320rm+0x3ea>	7bfab6: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bfaba:	mov    rdi,rax
  7bfabd:	test   rax,rax
  7bfac0:	jne    7bfa50 <_nv043320rm+0x380>
  7bfac2:	pop    rbx
  7bfac3:	mov    eax,r12d
  7bfac6:	pop    r12
  7bfac8:	pop    r13
  7bfaca:	pop    r14
  7bfacc:	pop    r15
  7bface:	add    rbp,0x20
  7bfad2:	ret    
  7bfad3:	nop    DWORD PTR [rax+rax*1+0x0]
  7bfad8:	movzx  eax,WORD PTR [r15+0x10bc]
  7bfae0:	mov    WORD PTR [rbx+0x28],ax
  7bfae4:	test   r14,r14
  7bfae7:	je     7bfc60 <_nv043320rm+0x590>
  7bfaed:	cmp    BYTE PTR [r14+0xcc4],0x0
  7bfaf5:	setne  BYTE PTR [rbx+0x2a]
  7bfaf9:	movzx  eax,WORD PTR [r15+0x10bc]
  7bfb01:	lea    rdx,[rbx+0x3c]
  7bfb05:	lea    rdi,[r15+0x1820]
  7bfb0c:	mov    WORD PTR [rbx+0x2c],ax
  7bfb10:	movzx  eax,WORD PTR [r15+0x10be]
  7bfb18:	mov    WORD PTR [rbx+0x2e],ax
  7bfb1c:	movzx  eax,BYTE PTR [r15+0x10c0]
  7bfb24:	mov    BYTE PTR [rbx+0x30],al
  7bfb27:	movzx  eax,BYTE PTR [r15+0x1580]
  7bfb2f:	mov    BYTE PTR [rbx+0x31],al
  7bfb32:	movzx  eax,BYTE PTR [r15+0x1581]
  7bfb3a:	mov    BYTE PTR [rbx+0x32],al
  7bfb3d:	mov    eax,DWORD PTR [r15+0x1584]
  7bfb44:	mov    DWORD PTR [rbx+0x34],eax
  7bfb47:	movzx  eax,BYTE PTR [r15+0x181c]
  7bfb4f:	mov    BYTE PTR [rbx+0x38],al
  7bfb52:	movzx  esi,WORD PTR [r15+0x1820]
  7bfb5a:	call   7bfb5f <_nv043320rm+0x48f>	7bfb5b: R_X86_64_PC32	_nv015931rm-0x4
  7bfb5f:	mov    r14d,eax
  7bfb62:	test   eax,eax
  7bfb64:	je     7bf80f <_nv043320rm+0x13f>
  7bfb6a:	mov    edx,eax
  7bfb6c:	mov    esi,0x6f91000
  7bfb71:	mov    edi,0xe928a85
  7bfb76:	xor    eax,eax
  7bfb78:	call   7bfb7d <_nv043320rm+0x4ad>	7bfb79: R_X86_64_PC32	_nv039914rm-0x4
  7bfb7d:	mov    esi,0x6f9
  7bfb82:	mov    edi,r14d
  7bfb85:	mov    r12d,r14d
  7bfb88:	call   7bfb8d <_nv043320rm+0x4bd>	7bfb89: R_X86_64_PC32	_nv039092rm-0x4
  7bfb8d:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfb92:	nop    WORD PTR [rax+rax*1+0x0]
  7bfb98:	mov    edi,0xed
  7bfb9d:	call   7bfba2 <_nv043320rm+0x4d2>	7bfb9e: R_X86_64_PC32	_nv039089rm-0x4
  7bfba2:	mov    edi,0xa5
  7bfba7:	mov    r12d,0x40
  7bfbad:	call   7bfbb2 <_nv043320rm+0x4e2>	7bfbae: R_X86_64_PC32	_nv039089rm-0x4
  7bfbb2:	mov    edx,0x40
  7bfbb7:	mov    esi,0x7161000
  7bfbbc:	xor    eax,eax
  7bfbbe:	mov    edi,0xe928a85
  7bfbc3:	call   7bfbc8 <_nv043320rm+0x4f8>	7bfbc4: R_X86_64_PC32	_nv039914rm-0x4
  7bfbc8:	mov    esi,0x716
  7bfbcd:	mov    edi,0x40
  7bfbd2:	call   7bfbd7 <_nv043320rm+0x507>	7bfbd3: R_X86_64_PC32	_nv039092rm-0x4
  7bfbd7:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfbdc:	nop    DWORD PTR [rax+0x0]
  7bfbe0:	mov    edi,0xed
  7bfbe5:	call   7bfbea <_nv043320rm+0x51a>	7bfbe6: R_X86_64_PC32	_nv039089rm-0x4
  7bfbea:	mov    edi,0xa5
  7bfbef:	mov    r12d,0x40
  7bfbf5:	call   7bfbfa <_nv043320rm+0x52a>	7bfbf6: R_X86_64_PC32	_nv039089rm-0x4
  7bfbfa:	mov    edx,0x40
  7bfbff:	mov    esi,0x7311000
  7bfc04:	xor    eax,eax
  7bfc06:	mov    edi,0xe928a85
  7bfc0b:	call   7bfc10 <_nv043320rm+0x540>	7bfc0c: R_X86_64_PC32	_nv039914rm-0x4
  7bfc10:	mov    esi,0x731
  7bfc15:	mov    edi,0x40
  7bfc1a:	call   7bfc1f <_nv043320rm+0x54f>	7bfc1b: R_X86_64_PC32	_nv039092rm-0x4
  7bfc1f:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfc24:	nop    DWORD PTR [rax+0x0]
  7bfc28:	mov    DWORD PTR [rbp+0x8],eax
  7bfc2b:	movzx  edx,WORD PTR [rbp+0x1e]
  7bfc2f:	mov    esi,0x7201100
  7bfc34:	mov    edi,0xe928a85
  7bfc39:	xor    eax,eax
  7bfc3b:	call   7bfc40 <_nv043320rm+0x570>	7bfc3c: R_X86_64_PC32	_nv039914rm-0x4
  7bfc40:	mov    ecx,DWORD PTR [rbp+0x8]
  7bfc43:	mov    r12d,ecx
  7bfc46:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfc4b:	nop    DWORD PTR [rax+rax*1+0x0]
  7bfc50:	mov    BYTE PTR [rbx+0x2a],0x0
  7bfc54:	jmp    7bf80f <_nv043320rm+0x13f>
  7bfc59:	nop    DWORD PTR [rax+0x0]
  7bfc60:	mov    BYTE PTR [rbx+0x2a],0x0
  7bfc64:	jmp    7bfaf9 <_nv043320rm+0x429>
  7bfc69:	nop    DWORD PTR [rax+0x0]
  7bfc70:	mov    edx,eax
  7bfc72:	mov    esi,0x6cd1000
  7bfc77:	mov    edi,0xe928a85
  7bfc7c:	xor    eax,eax
  7bfc7e:	call   7bfc83 <_nv043320rm+0x5b3>	7bfc7f: R_X86_64_PC32	_nv039914rm-0x4
  7bfc83:	mov    esi,0x6cd
  7bfc88:	mov    edi,r12d
  7bfc8b:	call   7bfc90 <_nv043320rm+0x5c0>	7bfc8c: R_X86_64_PC32	_nv039092rm-0x4
  7bfc90:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfc95:	nop    DWORD PTR [rax]
  7bfc98:	mov    edx,eax
  7bfc9a:	mov    esi,0x6d31000
  7bfc9f:	mov    edi,0xe928a85
  7bfca4:	xor    eax,eax
  7bfca6:	call   7bfcab <_nv043320rm+0x5db>	7bfca7: R_X86_64_PC32	_nv039914rm-0x4
  7bfcab:	mov    esi,0x6d3
  7bfcb0:	mov    edi,r12d
  7bfcb3:	call   7bfcb8 <_nv043320rm+0x5e8>	7bfcb4: R_X86_64_PC32	_nv039092rm-0x4
  7bfcb8:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfcbd:	nop    DWORD PTR [rax]
  7bfcc0:	mov    edx,eax
  7bfcc2:	mov    esi,0x6d91000
  7bfcc7:	mov    edi,0xe928a85
  7bfccc:	xor    eax,eax
  7bfcce:	call   7bfcd3 <_nv043320rm+0x603>	7bfccf: R_X86_64_PC32	_nv039914rm-0x4
  7bfcd3:	mov    esi,0x6d9
  7bfcd8:	mov    edi,r12d
  7bfcdb:	call   7bfce0 <_nv043320rm+0x610>	7bfcdc: R_X86_64_PC32	_nv039092rm-0x4
  7bfce0:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfce5:	mov    edi,0xed
  7bfcea:	call   7bfcef <_nv043320rm+0x61f>	7bfceb: R_X86_64_PC32	_nv039089rm-0x4
  7bfcef:	mov    edi,0xa5
  7bfcf4:	mov    r12d,0x40
  7bfcfa:	call   7bfcff <_nv043320rm+0x62f>	7bfcfb: R_X86_64_PC32	_nv039089rm-0x4
  7bfcff:	mov    edx,0x40
  7bfd04:	mov    esi,0x74c1000
  7bfd09:	xor    eax,eax
  7bfd0b:	mov    edi,0xe928a85
  7bfd10:	call   7bfd15 <_nv043320rm+0x645>	7bfd11: R_X86_64_PC32	_nv039914rm-0x4
  7bfd15:	mov    esi,0x74c
  7bfd1a:	mov    edi,0x40
  7bfd1f:	call   7bfd24 <_nv043320rm+0x654>	7bfd20: R_X86_64_PC32	_nv039092rm-0x4
  7bfd24:	jmp    7bfac2 <_nv043320rm+0x3f2>
  7bfd29:	mov    DWORD PTR [rbp+0x8],eax
  7bfd2c:	movzx  edx,WORD PTR [rbp+0x1e]
  7bfd30:	mov    esi,0x73b1100
  7bfd35:	jmp    7bfc34 <_nv043320rm+0x564>
  7bfd3a:	mov    DWORD PTR [rbp+0x8],eax
  7bfd3d:	movzx  edx,WORD PTR [rbp+0x1e]
  7bfd41:	mov    esi,0x7561100
  7bfd46:	jmp    7bfc34 <_nv043320rm+0x564>
