
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007bfdb0 <_nv043321rm>:
  7bfdb0:	endbr64 
  7bfdb4:	push   r14
  7bfdb6:	mov    r14,rdi
  7bfdb9:	push   r13
  7bfdbb:	mov    r13,rdx
  7bfdbe:	push   r12
  7bfdc0:	push   rbx
  7bfdc1:	mov    rbx,rsi
  7bfdc4:	lea    rsi,[rdx+0x4]
  7bfdc8:	sub    rsp,0x8
  7bfdcc:	sub    rbp,0x30
  7bfdd0:	lea    rdi,[rbp+0xc]
  7bfdd4:	call   7bfdd9 <_nv043321rm+0x29>	7bfdd5: R_X86_64_PC32	_nv015929rm-0x4
  7bfdd9:	mov    r12d,eax
  7bfddc:	test   eax,eax
  7bfdde:	jne    7bff38 <_nv043321rm+0x188>
  7bfde4:	lea    rsi,[r13+0x1f8ec]
  7bfdeb:	lea    rdi,[rbp+0x18]
  7bfdef:	call   7bfdf4 <_nv043321rm+0x44>	7bfdf0: R_X86_64_PC32	_nv015929rm-0x4
  7bfdf4:	mov    r12d,eax
  7bfdf7:	test   eax,eax
  7bfdf9:	jne    7bff60 <_nv043321rm+0x1b0>
  7bfdff:	lea    rsi,[r13+0x20cf4]
  7bfe06:	lea    rdi,[rbp+0x24]
  7bfe0a:	call   7bfe0f <_nv043321rm+0x5f>	7bfe0b: R_X86_64_PC32	_nv015929rm-0x4
  7bfe0f:	mov    r12d,eax
  7bfe12:	test   eax,eax
  7bfe14:	jne    7bff88 <_nv043321rm+0x1d8>
  7bfe1a:	mov    rsi,QWORD PTR [rbx+0xeb0]
  7bfe21:	lea    rdi,[rbp+0xc]
  7bfe25:	call   7bfe2a <_nv043321rm+0x7a>	7bfe26: R_X86_64_PC32	_nv015934rm-0x4
  7bfe2a:	test   al,al
  7bfe2c:	jne    7bfe68 <_nv043321rm+0xb8>
  7bfe2e:	mov    esi,0x7960000
  7bfe33:	mov    edi,0xe928a85
  7bfe38:	xor    eax,eax
  7bfe3a:	mov    r12d,0x1f
  7bfe40:	call   7bfe45 <_nv043321rm+0x95>	7bfe41: R_X86_64_PC32	_nv039914rm-0x4
  7bfe45:	mov    edi,0x796
  7bfe4a:	call   7bfe4f <_nv043321rm+0x9f>	7bfe4b: R_X86_64_PC32	_nv039090rm-0x4
  7bfe4f:	add    rsp,0x8
  7bfe53:	mov    eax,r12d
  7bfe56:	pop    rbx
  7bfe57:	pop    r12
  7bfe59:	pop    r13
  7bfe5b:	pop    r14
  7bfe5d:	add    rbp,0x30
  7bfe61:	ret    
  7bfe62:	nop    WORD PTR [rax+rax*1+0x0]
  7bfe68:	mov    rsi,QWORD PTR [rbx+0x10d8]
  7bfe6f:	lea    rdi,[rbp+0x18]
  7bfe73:	call   7bfe78 <_nv043321rm+0xc8>	7bfe74: R_X86_64_PC32	_nv015934rm-0x4
  7bfe78:	test   al,al
  7bfe7a:	je     7bfe2e <_nv043321rm+0x7e>
  7bfe7c:	mov    rsi,QWORD PTR [rbx+0x1330]
  7bfe83:	lea    rdi,[rbp+0x24]
  7bfe87:	call   7bfe8c <_nv043321rm+0xdc>	7bfe88: R_X86_64_PC32	_nv015934rm-0x4
  7bfe8c:	test   al,al
  7bfe8e:	je     7bfe2e <_nv043321rm+0x7e>
  7bfe90:	mov    rax,QWORD PTR [rbx+0xec0]
  7bfe97:	lea    rdi,[rbx+0xea0]
  7bfe9e:	test   rax,rax
  7bfea1:	je     7bfef0 <_nv043321rm+0x140>
  7bfea3:	xor    esi,esi
  7bfea5:	mov    rax,QWORD PTR [rax]
  7bfea8:	call   7bfead <_nv043321rm+0xfd>	7bfea9: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bfead:	mov    rsi,rax
  7bfeb0:	test   rax,rax
  7bfeb3:	je     7bfefa <_nv043321rm+0x14a>
  7bfeb5:	mov    rax,QWORD PTR [rsi+0x20]
  7bfeb9:	mov    rdx,r13
  7bfebc:	mov    rdi,r14
  7bfebf:	call   7bfec4 <_nv043321rm+0x114>	7bfec0: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7bfec4:	mov    r12d,eax
  7bfec7:	test   eax,eax
  7bfec9:	je     7bfe4f <_nv043321rm+0x9f>
  7bfecb:	mov    edx,eax
  7bfecd:	mov    esi,0x7a51000
  7bfed2:	mov    edi,0xe928a85
  7bfed7:	xor    eax,eax
  7bfed9:	call   7bfede <_nv043321rm+0x12e>	7bfeda: R_X86_64_PC32	_nv039914rm-0x4
  7bfede:	mov    esi,0x7a5
  7bfee3:	mov    edi,r12d
  7bfee6:	call   7bfeeb <_nv043321rm+0x13b>	7bfee7: R_X86_64_PC32	_nv039092rm-0x4
  7bfeeb:	jmp    7bfe4f <_nv043321rm+0x9f>
  7bfef0:	mov    edi,0x214
  7bfef5:	call   7bfefa <_nv043321rm+0x14a>	7bfef6: R_X86_64_PC32	_nv039089rm-0x4
  7bfefa:	mov    edi,0x15c
  7bfeff:	mov    r12d,0x40
  7bff05:	call   7bff0a <_nv043321rm+0x15a>	7bff06: R_X86_64_PC32	_nv039089rm-0x4
  7bff0a:	mov    edx,0x40
  7bff0f:	mov    esi,0x7a01000
  7bff14:	xor    eax,eax
  7bff16:	mov    edi,0xe928a85
  7bff1b:	call   7bff20 <_nv043321rm+0x170>	7bff1c: R_X86_64_PC32	_nv039914rm-0x4
  7bff20:	mov    esi,0x7a0
  7bff25:	mov    edi,0x40
  7bff2a:	call   7bff2f <_nv043321rm+0x17f>	7bff2b: R_X86_64_PC32	_nv039092rm-0x4
  7bff2f:	jmp    7bfe4f <_nv043321rm+0x9f>
  7bff34:	nop    DWORD PTR [rax+0x0]
  7bff38:	mov    edx,eax
  7bff3a:	mov    esi,0x7861000
  7bff3f:	mov    edi,0xe928a85
  7bff44:	xor    eax,eax
  7bff46:	call   7bff4b <_nv043321rm+0x19b>	7bff47: R_X86_64_PC32	_nv039914rm-0x4
  7bff4b:	mov    esi,0x786
  7bff50:	mov    edi,r12d
  7bff53:	call   7bff58 <_nv043321rm+0x1a8>	7bff54: R_X86_64_PC32	_nv039092rm-0x4
  7bff58:	jmp    7bfe4f <_nv043321rm+0x9f>
  7bff5d:	nop    DWORD PTR [rax]
  7bff60:	mov    edx,eax
  7bff62:	mov    esi,0x78b1000
  7bff67:	mov    edi,0xe928a85
  7bff6c:	xor    eax,eax
  7bff6e:	call   7bff73 <_nv043321rm+0x1c3>	7bff6f: R_X86_64_PC32	_nv039914rm-0x4
  7bff73:	mov    esi,0x78b
  7bff78:	mov    edi,r12d
  7bff7b:	call   7bff80 <_nv043321rm+0x1d0>	7bff7c: R_X86_64_PC32	_nv039092rm-0x4
  7bff80:	jmp    7bfe4f <_nv043321rm+0x9f>
  7bff85:	nop    DWORD PTR [rax]
  7bff88:	mov    edx,eax
  7bff8a:	mov    esi,0x7911000
  7bff8f:	mov    edi,0xe928a85
  7bff94:	xor    eax,eax
  7bff96:	call   7bff9b <_nv043321rm+0x1eb>	7bff97: R_X86_64_PC32	_nv039914rm-0x4
  7bff9b:	mov    esi,0x791
  7bffa0:	mov    edi,r12d
  7bffa3:	call   7bffa8 <_nv043321rm+0x1f8>	7bffa4: R_X86_64_PC32	_nv039092rm-0x4
  7bffa8:	jmp    7bfe4f <_nv043321rm+0x9f>
