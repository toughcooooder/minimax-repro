
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c19d0 <_nv044957rm>:
  7c19d0:	endbr64 
  7c19d4:	push   r15
  7c19d6:	mov    r15,rcx
  7c19d9:	push   r14
  7c19db:	mov    r14,rdi
  7c19de:	push   r13
  7c19e0:	mov    r13,rsi
  7c19e3:	push   r12
  7c19e5:	push   rbx
  7c19e6:	mov    rbx,rdx
  7c19e9:	test   rsi,rsi
  7c19ec:	je     7c1ba8 <_nv044957rm+0x1d8>
  7c19f2:	mov    rdi,rsi
  7c19f5:	call   7c19fa <_nv044957rm+0x2a>	7c19f6: R_X86_64_PC32	_nv015984rm-0x4
  7c19fa:	mov    r12,rax
  7c19fd:	test   rax,rax
  7c1a00:	je     7c1bf0 <_nv044957rm+0x220>
  7c1a06:	test   rbx,rbx
  7c1a09:	je     7c1bbe <_nv044957rm+0x1ee>
  7c1a0f:	test   r15,r15
  7c1a12:	je     7c1c10 <_nv044957rm+0x240>
  7c1a18:	mov    rcx,r15
  7c1a1b:	mov    rdx,rbx
  7c1a1e:	mov    rsi,r13
  7c1a21:	mov    rdi,r14
  7c1a24:	call   7c1a29 <_nv044957rm+0x59>	7c1a25: R_X86_64_PC32	_nv015957rm-0x4
  7c1a29:	test   eax,eax
  7c1a2b:	jne    7c1b99 <_nv044957rm+0x1c9>
  7c1a31:	mov    edx,DWORD PTR [r15+0xc]
  7c1a35:	mov    DWORD PTR [rbx+0x8],edx
  7c1a38:	mov    edx,DWORD PTR [r12+0x2c]
  7c1a3d:	mov    DWORD PTR [rbx+0xc],edx
  7c1a40:	mov    edx,DWORD PTR [r15+0x10]
  7c1a44:	mov    DWORD PTR [rbx+0x4],edx
  7c1a47:	mov    rdx,QWORD PTR [r15+0x14]
  7c1a4b:	mov    QWORD PTR [rbx+0xa8],rdx
  7c1a52:	mov    rdx,QWORD PTR [r15+0x1c]
  7c1a56:	mov    QWORD PTR [rbx+0xb0],rdx
  7c1a5d:	mov    rdx,QWORD PTR [r15+0x24]
  7c1a61:	mov    QWORD PTR [rbx+0xb8],rdx
  7c1a68:	mov    rdx,QWORD PTR [r15+0x2c]
  7c1a6c:	mov    QWORD PTR [rbx+0xc0],rdx
  7c1a73:	mov    rdx,QWORD PTR [r15+0x34]
  7c1a77:	mov    QWORD PTR [rbx+0xc8],rdx
  7c1a7e:	mov    rdx,QWORD PTR [r15+0x3c]
  7c1a82:	mov    QWORD PTR [rbx+0xd0],rdx
  7c1a89:	mov    rdx,QWORD PTR [r15+0x44]
  7c1a8d:	mov    QWORD PTR [rbx+0xd8],rdx
  7c1a94:	mov    rdx,QWORD PTR [r15+0x4c]
  7c1a98:	mov    QWORD PTR [rbx+0xe0],rdx
  7c1a9f:	mov    rdx,QWORD PTR [r15+0x54]
  7c1aa3:	mov    QWORD PTR [rbx+0xe8],rdx
  7c1aaa:	mov    rdx,QWORD PTR [r12+0x1b4]
  7c1ab2:	mov    QWORD PTR [rbx+0x18],rdx
  7c1ab6:	mov    rdx,QWORD PTR [r12+0x1bc]
  7c1abe:	mov    QWORD PTR [rbx+0x20],rdx
  7c1ac2:	mov    rdx,QWORD PTR [r12+0x1c4]
  7c1aca:	mov    QWORD PTR [rbx+0x28],rdx
  7c1ace:	mov    rdx,QWORD PTR [r12+0x1cc]
  7c1ad6:	mov    QWORD PTR [rbx+0x30],rdx
  7c1ada:	mov    rdx,QWORD PTR [r12+0x1d4]
  7c1ae2:	mov    QWORD PTR [rbx+0x38],rdx
  7c1ae6:	mov    rdx,QWORD PTR [r12+0x1dc]
  7c1aee:	mov    QWORD PTR [rbx+0x40],rdx
  7c1af2:	mov    rdx,QWORD PTR [r12+0x1e4]
  7c1afa:	mov    QWORD PTR [rbx+0x48],rdx
  7c1afe:	mov    rdx,QWORD PTR [r12+0x1ec]
  7c1b06:	mov    QWORD PTR [rbx+0x50],rdx
  7c1b0a:	mov    rdx,QWORD PTR [r12+0x1f4]
  7c1b12:	mov    QWORD PTR [rbx+0x58],rdx
  7c1b16:	mov    rdx,QWORD PTR [r12+0x1fc]
  7c1b1e:	mov    QWORD PTR [rbx+0x60],rdx
  7c1b22:	mov    rdx,QWORD PTR [r12+0x204]
  7c1b2a:	mov    QWORD PTR [rbx+0x68],rdx
  7c1b2e:	mov    rdx,QWORD PTR [r12+0x20c]
  7c1b36:	mov    QWORD PTR [rbx+0x70],rdx
  7c1b3a:	mov    rdx,QWORD PTR [r12+0x214]
  7c1b42:	mov    QWORD PTR [rbx+0x78],rdx
  7c1b46:	mov    rdx,QWORD PTR [r12+0x21c]
  7c1b4e:	mov    QWORD PTR [rbx+0x80],rdx
  7c1b55:	mov    rdx,QWORD PTR [r12+0x224]
  7c1b5d:	mov    QWORD PTR [rbx+0x88],rdx
  7c1b64:	mov    rdx,QWORD PTR [r12+0x22c]
  7c1b6c:	mov    QWORD PTR [rbx+0x90],rdx
  7c1b73:	mov    rdx,QWORD PTR [r12+0x234]
  7c1b7b:	mov    QWORD PTR [rbx+0x98],rdx
  7c1b82:	mov    rdx,QWORD PTR [r12+0x23c]
  7c1b8a:	mov    QWORD PTR [rbx+0xa0],rdx
  7c1b91:	mov    rdx,QWORD PTR [r15+0x5c]
  7c1b95:	mov    QWORD PTR [rbx+0x10],rdx
  7c1b99:	pop    rbx
  7c1b9a:	pop    r12
  7c1b9c:	pop    r13
  7c1b9e:	pop    r14
  7c1ba0:	pop    r15
  7c1ba2:	ret    
  7c1ba3:	nop    DWORD PTR [rax+rax*1+0x0]
  7c1ba8:	mov    edi,0xc2
  7c1bad:	xor    r12d,r12d
  7c1bb0:	call   7c1bb5 <_nv044957rm+0x1e5>	7c1bb1: R_X86_64_PC32	_nv039089rm-0x4
  7c1bb5:	test   rbx,rbx
  7c1bb8:	jne    7c1a0f <_nv044957rm+0x3f>
  7c1bbe:	mov    esi,0x990000
  7c1bc3:	mov    edi,0xe0a5258
  7c1bc8:	xor    eax,eax
  7c1bca:	call   7c1bcf <_nv044957rm+0x1ff>	7c1bcb: R_X86_64_PC32	_nv039914rm-0x4
  7c1bcf:	mov    edi,0x99
  7c1bd4:	call   7c1bd9 <_nv044957rm+0x209>	7c1bd5: R_X86_64_PC32	_nv039090rm-0x4
  7c1bd9:	pop    rbx
  7c1bda:	mov    eax,0x3d
  7c1bdf:	pop    r12
  7c1be1:	pop    r13
  7c1be3:	pop    r14
  7c1be5:	pop    r15
  7c1be7:	ret    
  7c1be8:	nop    DWORD PTR [rax+rax*1+0x0]
  7c1bf0:	mov    edi,0x6b
  7c1bf5:	call   7c1bfa <_nv044957rm+0x22a>	7c1bf6: R_X86_64_PC32	_nv039089rm-0x4
  7c1bfa:	mov    edi,0xc7
  7c1bff:	call   7c1c04 <_nv044957rm+0x234>	7c1c00: R_X86_64_PC32	_nv039089rm-0x4
  7c1c04:	jmp    7c1a06 <_nv044957rm+0x36>
  7c1c09:	nop    DWORD PTR [rax+0x0]
  7c1c10:	mov    esi,0x9a0000
  7c1c15:	mov    edi,0xe0a5258
  7c1c1a:	xor    eax,eax
  7c1c1c:	call   7c1c21 <_nv044957rm+0x251>	7c1c1d: R_X86_64_PC32	_nv039914rm-0x4
  7c1c21:	mov    edi,0x9a
  7c1c26:	call   7c1c2b <_nv044957rm+0x25b>	7c1c27: R_X86_64_PC32	_nv039090rm-0x4
  7c1c2b:	mov    eax,0x3d
  7c1c30:	jmp    7c1b99 <_nv044957rm+0x1c9>
