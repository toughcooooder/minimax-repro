
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c2b50 <_nv013877rm>:
  7c2b50:	endbr64 
  7c2b54:	push   r15
  7c2b56:	mov    r15,rdi
  7c2b59:	push   r14
  7c2b5b:	push   r13
  7c2b5d:	push   r12
  7c2b5f:	mov    r12,rdx
  7c2b62:	push   rbx
  7c2b63:	sub    rbp,0x10
  7c2b67:	mov    rax,QWORD PTR [rdi+0x1e60]
  7c2b6e:	mov    rbx,rcx
  7c2b71:	test   rax,rax
  7c2b74:	je     7c2cf8 <_nv013877rm+0x1a8>
  7c2b7a:	cmp    BYTE PTR [rax+0xce5],0x0
  7c2b81:	jne    7c2d28 <_nv013877rm+0x1d8>
  7c2b87:	cmp    BYTE PTR [rax+0xce4],0x0
  7c2b8e:	je     7c2cf8 <_nv013877rm+0x1a8>
  7c2b94:	lea    rax,[rcx+0xfa70]
  7c2b9b:	mov    r14,QWORD PTR [rdi+0x1f80]
  7c2ba2:	mov    QWORD PTR [rbp+0x8],rax
  7c2ba6:	call   7c2bab <_nv013877rm+0x5b>	7c2ba7: R_X86_64_PC32	_nv015832rm-0x4
  7c2bab:	mov    r13d,eax
  7c2bae:	test   eax,eax
  7c2bb0:	jne    7c3000 <_nv013877rm+0x4b0>
  7c2bb6:	mov    eax,DWORD PTR [rbx+0xc]
  7c2bb9:	lea    rdi,[r14+0x10c8]
  7c2bc0:	mov    DWORD PTR [r12+0x8],eax
  7c2bc5:	mov    eax,DWORD PTR [rbx+0x10]
  7c2bc8:	mov    DWORD PTR [r12+0xc],eax
  7c2bcd:	mov    eax,DWORD PTR [rbx+0x14]
  7c2bd0:	mov    DWORD PTR [r12+0x10],eax
  7c2bd5:	mov    rax,QWORD PTR [rbx+0x18]
  7c2bd9:	mov    QWORD PTR [r12+0x14],rax
  7c2bde:	mov    rax,QWORD PTR [rbx+0x20]
  7c2be2:	mov    QWORD PTR [r12+0x1c],rax
  7c2be7:	mov    rax,QWORD PTR [rbx+0x28]
  7c2beb:	mov    QWORD PTR [r12+0x24],rax
  7c2bf0:	mov    rax,QWORD PTR [rbx+0x30]
  7c2bf4:	mov    QWORD PTR [r12+0x2c],rax
  7c2bf9:	mov    rax,QWORD PTR [rbx+0x38]
  7c2bfd:	mov    QWORD PTR [r12+0x34],rax
  7c2c02:	mov    rax,QWORD PTR [rbx+0x40]
  7c2c06:	mov    QWORD PTR [r12+0x3c],rax
  7c2c0b:	mov    rax,QWORD PTR [rbx+0x48]
  7c2c0f:	mov    QWORD PTR [r12+0x44],rax
  7c2c14:	mov    rax,QWORD PTR [rbx+0x50]
  7c2c18:	mov    QWORD PTR [r12+0x4c],rax
  7c2c1d:	mov    rax,QWORD PTR [rbx+0x58]
  7c2c21:	mov    QWORD PTR [r12+0x54],rax
  7c2c26:	mov    rax,QWORD PTR [rbx+0x60]
  7c2c2a:	mov    QWORD PTR [r12+0x5c],rax
  7c2c2f:	mov    eax,DWORD PTR [rbx+0x68]
  7c2c32:	mov    DWORD PTR [r12+0x64],eax
  7c2c37:	mov    rax,QWORD PTR [r14+0x10e8]
  7c2c3e:	test   rax,rax
  7c2c41:	je     7c2ea0 <_nv013877rm+0x350>
  7c2c47:	mov    esi,0x1
  7c2c4c:	mov    rax,QWORD PTR [rax]
  7c2c4f:	call   7c2c54 <_nv013877rm+0x104>	7c2c50: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2c54:	mov    rsi,rax
  7c2c57:	test   rax,rax
  7c2c5a:	je     7c2eaa <_nv013877rm+0x35a>
  7c2c60:	mov    rax,QWORD PTR [rsi+0xc8]
  7c2c67:	mov    rcx,QWORD PTR [rbp+0x8]
  7c2c6b:	lea    rdx,[r12+0x1f8e8]
  7c2c73:	mov    rdi,r15
  7c2c76:	call   7c2c7b <_nv013877rm+0x12b>	7c2c77: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2c7b:	mov    r13d,eax
  7c2c7e:	test   eax,eax
  7c2c80:	jne    7c3028 <_nv013877rm+0x4d8>
  7c2c86:	mov    rax,QWORD PTR [r14+0x1340]
  7c2c8d:	lea    rdi,[r14+0x1320]
  7c2c94:	test   rax,rax
  7c2c97:	je     7c2f08 <_nv013877rm+0x3b8>
  7c2c9d:	mov    esi,0x1
  7c2ca2:	mov    rax,QWORD PTR [rax]
  7c2ca5:	call   7c2caa <_nv013877rm+0x15a>	7c2ca6: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2caa:	mov    rsi,rax
  7c2cad:	test   rax,rax
  7c2cb0:	je     7c2f12 <_nv013877rm+0x3c2>
  7c2cb6:	mov    rax,QWORD PTR [rsi+0xc8]
  7c2cbd:	lea    rcx,[rbx+0x10480]
  7c2cc4:	lea    rdx,[r12+0x20cf0]
  7c2ccc:	mov    rdi,r15
  7c2ccf:	call   7c2cd4 <_nv013877rm+0x184>	7c2cd0: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2cd4:	mov    r13d,eax
  7c2cd7:	test   eax,eax
  7c2cd9:	jne    7c3050 <_nv013877rm+0x500>
  7c2cdf:	xor    r13d,r13d
  7c2ce2:	pop    rbx
  7c2ce3:	mov    eax,r13d
  7c2ce6:	pop    r12
  7c2ce8:	pop    r13
  7c2cea:	pop    r14
  7c2cec:	pop    r15
  7c2cee:	add    rbp,0x10
  7c2cf2:	ret    
  7c2cf3:	nop    DWORD PTR [rax+rax*1+0x0]
  7c2cf8:	mov    edx,0x56
  7c2cfd:	mov    esi,0x5071000
  7c2d02:	mov    edi,0xe45c372
  7c2d07:	xor    eax,eax
  7c2d09:	call   7c2d0e <_nv013877rm+0x1be>	7c2d0a: R_X86_64_PC32	_nv039914rm-0x4
  7c2d0e:	mov    esi,0x507
  7c2d13:	mov    edi,0x56
  7c2d18:	mov    r13d,0x56
  7c2d1e:	call   7c2d23 <_nv013877rm+0x1d3>	7c2d1f: R_X86_64_PC32	_nv039092rm-0x4
  7c2d23:	jmp    7c2ce2 <_nv013877rm+0x192>
  7c2d25:	nop    DWORD PTR [rax]
  7c2d28:	lea    rax,[rcx+0x1e870]
  7c2d2f:	mov    r14,QWORD PTR [rdi+0x1f80]
  7c2d36:	mov    QWORD PTR [rbp+0x8],rax
  7c2d3a:	call   7c2d3f <_nv013877rm+0x1ef>	7c2d3b: R_X86_64_PC32	_nv015832rm-0x4
  7c2d3f:	mov    r13d,eax
  7c2d42:	test   eax,eax
  7c2d44:	jne    7c3078 <_nv013877rm+0x528>
  7c2d4a:	mov    eax,DWORD PTR [rbx+0xc]
  7c2d4d:	lea    rdi,[r14+0x10c8]
  7c2d54:	mov    DWORD PTR [r12+0x8],eax
  7c2d59:	mov    eax,DWORD PTR [rbx+0x10]
  7c2d5c:	mov    DWORD PTR [r12+0xc],eax
  7c2d61:	mov    eax,DWORD PTR [rbx+0x14]
  7c2d64:	mov    DWORD PTR [r12+0x10],eax
  7c2d69:	mov    rax,QWORD PTR [rbx+0x18]
  7c2d6d:	mov    QWORD PTR [r12+0x14],rax
  7c2d72:	mov    rax,QWORD PTR [rbx+0x20]
  7c2d76:	mov    QWORD PTR [r12+0x1c],rax
  7c2d7b:	mov    rax,QWORD PTR [rbx+0x28]
  7c2d7f:	mov    QWORD PTR [r12+0x24],rax
  7c2d84:	mov    rax,QWORD PTR [rbx+0x30]
  7c2d88:	mov    QWORD PTR [r12+0x2c],rax
  7c2d8d:	mov    rax,QWORD PTR [rbx+0x38]
  7c2d91:	mov    QWORD PTR [r12+0x34],rax
  7c2d96:	mov    rax,QWORD PTR [rbx+0x40]
  7c2d9a:	mov    QWORD PTR [r12+0x3c],rax
  7c2d9f:	mov    rax,QWORD PTR [rbx+0x48]
  7c2da3:	mov    QWORD PTR [r12+0x44],rax
  7c2da8:	mov    rax,QWORD PTR [rbx+0x50]
  7c2dac:	mov    QWORD PTR [r12+0x4c],rax
  7c2db1:	mov    rax,QWORD PTR [rbx+0x58]
  7c2db5:	mov    QWORD PTR [r12+0x54],rax
  7c2dba:	mov    rax,QWORD PTR [rbx+0x60]
  7c2dbe:	mov    QWORD PTR [r12+0x5c],rax
  7c2dc3:	mov    eax,DWORD PTR [rbx+0x68]
  7c2dc6:	mov    DWORD PTR [r12+0x64],eax
  7c2dcb:	mov    rax,QWORD PTR [r14+0x10e8]
  7c2dd2:	test   rax,rax
  7c2dd5:	je     7c2f50 <_nv013877rm+0x400>
  7c2ddb:	mov    esi,0x1
  7c2de0:	mov    rax,QWORD PTR [rax]
  7c2de3:	call   7c2de8 <_nv013877rm+0x298>	7c2de4: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2de8:	mov    rsi,rax
  7c2deb:	test   rax,rax
  7c2dee:	je     7c2f5a <_nv013877rm+0x40a>
  7c2df4:	mov    rax,QWORD PTR [rsi+0xc8]
  7c2dfb:	mov    rcx,QWORD PTR [rbp+0x8]
  7c2dff:	lea    rdx,[r12+0x1f8e8]
  7c2e07:	mov    rdi,r15
  7c2e0a:	call   7c2e0f <_nv013877rm+0x2bf>	7c2e0b: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2e0f:	mov    r13d,eax
  7c2e12:	test   eax,eax
  7c2e14:	jne    7c30a0 <_nv013877rm+0x550>
  7c2e1a:	mov    rax,QWORD PTR [r14+0x1340]
  7c2e21:	lea    rdi,[r14+0x1320]
  7c2e28:	test   rax,rax
  7c2e2b:	je     7c2fb8 <_nv013877rm+0x468>
  7c2e31:	mov    esi,0x1
  7c2e36:	mov    rax,QWORD PTR [rax]
  7c2e39:	call   7c2e3e <_nv013877rm+0x2ee>	7c2e3a: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2e3e:	mov    rsi,rax
  7c2e41:	test   rax,rax
  7c2e44:	je     7c2fc2 <_nv013877rm+0x472>
  7c2e4a:	mov    rax,QWORD PTR [rsi+0xc8]
  7c2e51:	lea    rcx,[rbx+0x1f280]
  7c2e58:	lea    rdx,[r12+0x20cf0]
  7c2e60:	mov    rdi,r15
  7c2e63:	call   7c2e68 <_nv013877rm+0x318>	7c2e64: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c2e68:	mov    r13d,eax
  7c2e6b:	test   eax,eax
  7c2e6d:	je     7c2cdf <_nv013877rm+0x18f>
  7c2e73:	mov    edx,eax
  7c2e75:	mov    esi,0x59d1000
  7c2e7a:	mov    edi,0xe45c372
  7c2e7f:	xor    eax,eax
  7c2e81:	call   7c2e86 <_nv013877rm+0x336>	7c2e82: R_X86_64_PC32	_nv039914rm-0x4
  7c2e86:	mov    esi,0x59d
  7c2e8b:	mov    edi,r13d
  7c2e8e:	call   7c2e93 <_nv013877rm+0x343>	7c2e8f: R_X86_64_PC32	_nv039092rm-0x4
  7c2e93:	jmp    7c2f8f <_nv013877rm+0x43f>
  7c2e98:	nop    DWORD PTR [rax+rax*1+0x0]
  7c2ea0:	mov    edi,0x214
  7c2ea5:	call   7c2eaa <_nv013877rm+0x35a>	7c2ea6: R_X86_64_PC32	_nv039089rm-0x4
  7c2eaa:	mov    edi,0x2d1
  7c2eaf:	mov    r13d,0x40
  7c2eb5:	call   7c2eba <_nv013877rm+0x36a>	7c2eb6: R_X86_64_PC32	_nv039089rm-0x4
  7c2eba:	mov    edx,0x40
  7c2ebf:	mov    esi,0x53f1000
  7c2ec4:	xor    eax,eax
  7c2ec6:	mov    edi,0xe45c372
  7c2ecb:	call   7c2ed0 <_nv013877rm+0x380>	7c2ecc: R_X86_64_PC32	_nv039914rm-0x4
  7c2ed0:	mov    esi,0x53f
  7c2ed5:	mov    edi,0x40
  7c2eda:	call   7c2edf <_nv013877rm+0x38f>	7c2edb: R_X86_64_PC32	_nv039092rm-0x4
  7c2edf:	mov    edx,r13d
  7c2ee2:	mov    esi,0x4fc1000
  7c2ee7:	mov    edi,0xe45c372
  7c2eec:	xor    eax,eax
  7c2eee:	call   7c2ef3 <_nv013877rm+0x3a3>	7c2eef: R_X86_64_PC32	_nv039914rm-0x4
  7c2ef3:	mov    esi,0x4fc
  7c2ef8:	mov    edi,r13d
  7c2efb:	call   7c2f00 <_nv013877rm+0x3b0>	7c2efc: R_X86_64_PC32	_nv039092rm-0x4
  7c2f00:	jmp    7c2ce2 <_nv013877rm+0x192>
  7c2f05:	nop    DWORD PTR [rax]
  7c2f08:	mov    edi,0x214
  7c2f0d:	call   7c2f12 <_nv013877rm+0x3c2>	7c2f0e: R_X86_64_PC32	_nv039089rm-0x4
  7c2f12:	mov    edi,0x2d1
  7c2f17:	mov    r13d,0x40
  7c2f1d:	call   7c2f22 <_nv013877rm+0x3d2>	7c2f1e: R_X86_64_PC32	_nv039089rm-0x4
  7c2f22:	mov    edx,0x40
  7c2f27:	mov    esi,0x54c1000
  7c2f2c:	xor    eax,eax
  7c2f2e:	mov    edi,0xe45c372
  7c2f33:	call   7c2f38 <_nv013877rm+0x3e8>	7c2f34: R_X86_64_PC32	_nv039914rm-0x4
  7c2f38:	mov    esi,0x54c
  7c2f3d:	mov    edi,0x40
  7c2f42:	call   7c2f47 <_nv013877rm+0x3f7>	7c2f43: R_X86_64_PC32	_nv039092rm-0x4
  7c2f47:	jmp    7c2edf <_nv013877rm+0x38f>
  7c2f49:	nop    DWORD PTR [rax+0x0]
  7c2f50:	mov    edi,0x214
  7c2f55:	call   7c2f5a <_nv013877rm+0x40a>	7c2f56: R_X86_64_PC32	_nv039089rm-0x4
  7c2f5a:	mov    edi,0x2d1
  7c2f5f:	mov    r13d,0x40
  7c2f65:	call   7c2f6a <_nv013877rm+0x41a>	7c2f66: R_X86_64_PC32	_nv039089rm-0x4
  7c2f6a:	mov    edx,0x40
  7c2f6f:	mov    esi,0x58b1000
  7c2f74:	xor    eax,eax
  7c2f76:	mov    edi,0xe45c372
  7c2f7b:	call   7c2f80 <_nv013877rm+0x430>	7c2f7c: R_X86_64_PC32	_nv039914rm-0x4
  7c2f80:	mov    esi,0x58b
  7c2f85:	mov    edi,0x40
  7c2f8a:	call   7c2f8f <_nv013877rm+0x43f>	7c2f8b: R_X86_64_PC32	_nv039092rm-0x4
  7c2f8f:	mov    edx,r13d
  7c2f92:	mov    esi,0x4f51000
  7c2f97:	mov    edi,0xe45c372
  7c2f9c:	xor    eax,eax
  7c2f9e:	call   7c2fa3 <_nv013877rm+0x453>	7c2f9f: R_X86_64_PC32	_nv039914rm-0x4
  7c2fa3:	mov    esi,0x4f5
  7c2fa8:	mov    edi,r13d
  7c2fab:	call   7c2fb0 <_nv013877rm+0x460>	7c2fac: R_X86_64_PC32	_nv039092rm-0x4
  7c2fb0:	jmp    7c2ce2 <_nv013877rm+0x192>
  7c2fb5:	nop    DWORD PTR [rax]
  7c2fb8:	mov    edi,0x214
  7c2fbd:	call   7c2fc2 <_nv013877rm+0x472>	7c2fbe: R_X86_64_PC32	_nv039089rm-0x4
  7c2fc2:	mov    edi,0x2d1
  7c2fc7:	mov    r13d,0x40
  7c2fcd:	call   7c2fd2 <_nv013877rm+0x482>	7c2fce: R_X86_64_PC32	_nv039089rm-0x4
  7c2fd2:	mov    edx,0x40
  7c2fd7:	mov    esi,0x5981000
  7c2fdc:	xor    eax,eax
  7c2fde:	mov    edi,0xe45c372
  7c2fe3:	call   7c2fe8 <_nv013877rm+0x498>	7c2fe4: R_X86_64_PC32	_nv039914rm-0x4
  7c2fe8:	mov    esi,0x598
  7c2fed:	mov    edi,0x40
  7c2ff2:	call   7c2ff7 <_nv013877rm+0x4a7>	7c2ff3: R_X86_64_PC32	_nv039092rm-0x4
  7c2ff7:	jmp    7c2f8f <_nv013877rm+0x43f>
  7c2ff9:	nop    DWORD PTR [rax+0x0]
  7c3000:	mov    edx,eax
  7c3002:	mov    esi,0x5321000
  7c3007:	mov    edi,0xe45c372
  7c300c:	xor    eax,eax
  7c300e:	call   7c3013 <_nv013877rm+0x4c3>	7c300f: R_X86_64_PC32	_nv039914rm-0x4
  7c3013:	mov    esi,0x532
  7c3018:	mov    edi,r13d
  7c301b:	call   7c3020 <_nv013877rm+0x4d0>	7c301c: R_X86_64_PC32	_nv039092rm-0x4
  7c3020:	jmp    7c2edf <_nv013877rm+0x38f>
  7c3025:	nop    DWORD PTR [rax]
  7c3028:	mov    edx,eax
  7c302a:	mov    esi,0x5441000
  7c302f:	mov    edi,0xe45c372
  7c3034:	xor    eax,eax
  7c3036:	call   7c303b <_nv013877rm+0x4eb>	7c3037: R_X86_64_PC32	_nv039914rm-0x4
  7c303b:	mov    esi,0x544
  7c3040:	mov    edi,r13d
  7c3043:	call   7c3048 <_nv013877rm+0x4f8>	7c3044: R_X86_64_PC32	_nv039092rm-0x4
  7c3048:	jmp    7c2edf <_nv013877rm+0x38f>
  7c304d:	nop    DWORD PTR [rax]
  7c3050:	mov    edx,eax
  7c3052:	mov    esi,0x5511000
  7c3057:	mov    edi,0xe45c372
  7c305c:	xor    eax,eax
  7c305e:	call   7c3063 <_nv013877rm+0x513>	7c305f: R_X86_64_PC32	_nv039914rm-0x4
  7c3063:	mov    esi,0x551
  7c3068:	mov    edi,r13d
  7c306b:	call   7c3070 <_nv013877rm+0x520>	7c306c: R_X86_64_PC32	_nv039092rm-0x4
  7c3070:	jmp    7c2edf <_nv013877rm+0x38f>
  7c3075:	nop    DWORD PTR [rax]
  7c3078:	mov    edx,eax
  7c307a:	mov    esi,0x57e1000
  7c307f:	mov    edi,0xe45c372
  7c3084:	xor    eax,eax
  7c3086:	call   7c308b <_nv013877rm+0x53b>	7c3087: R_X86_64_PC32	_nv039914rm-0x4
  7c308b:	mov    esi,0x57e
  7c3090:	mov    edi,r13d
  7c3093:	call   7c3098 <_nv013877rm+0x548>	7c3094: R_X86_64_PC32	_nv039092rm-0x4
  7c3098:	jmp    7c2f8f <_nv013877rm+0x43f>
  7c309d:	nop    DWORD PTR [rax]
  7c30a0:	mov    edx,eax
  7c30a2:	mov    esi,0x5901000
  7c30a7:	mov    edi,0xe45c372
  7c30ac:	xor    eax,eax
  7c30ae:	call   7c30b3 <_nv013877rm+0x563>	7c30af: R_X86_64_PC32	_nv039914rm-0x4
  7c30b3:	mov    esi,0x590
  7c30b8:	mov    edi,r13d
  7c30bb:	call   7c30c0 <_nv013877rm+0x570>	7c30bc: R_X86_64_PC32	_nv039092rm-0x4
  7c30c0:	jmp    7c2f8f <_nv013877rm+0x43f>
