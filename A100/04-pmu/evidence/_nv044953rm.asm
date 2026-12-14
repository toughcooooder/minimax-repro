
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007db010 <_nv044953rm>:
  7db010:	endbr64 
  7db014:	push   r12
  7db016:	mov    r12,rcx
  7db019:	push   rbx
  7db01a:	mov    rbx,rdx
  7db01d:	sub    rsp,0x8
  7db021:	test   rdx,rdx
  7db024:	je     7db088 <_nv044953rm+0x78>
  7db026:	call   7db02b <_nv044953rm+0x1b>	7db027: R_X86_64_PC32	_nv044956rm-0x4
  7db02b:	test   eax,eax
  7db02d:	jne    7db07d <_nv044953rm+0x6d>
  7db02f:	mov    edx,DWORD PTR [r12+0x64]
  7db034:	mov    DWORD PTR [rbx+0xf0],edx
  7db03a:	mov    edx,DWORD PTR [r12+0x70]
  7db03f:	mov    DWORD PTR [rbx+0xfc],edx
  7db045:	mov    edx,DWORD PTR [r12+0x68]
  7db04a:	mov    DWORD PTR [rbx+0xf4],edx
  7db050:	mov    edx,DWORD PTR [r12+0x74]
  7db055:	mov    DWORD PTR [rbx+0x100],edx
  7db05b:	mov    edx,DWORD PTR [r12+0x6c]
  7db060:	mov    DWORD PTR [rbx+0xf8],edx
  7db066:	mov    edx,DWORD PTR [r12+0x78]
  7db06b:	mov    DWORD PTR [rbx+0x104],edx
  7db071:	movzx  edx,BYTE PTR [r12+0x7c]
  7db077:	mov    BYTE PTR [rbx+0x108],dl
  7db07d:	add    rsp,0x8
  7db081:	pop    rbx
  7db082:	pop    r12
  7db084:	ret    
  7db085:	nop    DWORD PTR [rax]
  7db088:	mov    esi,0xde0000
  7db08d:	mov    edi,0xee9bc91
  7db092:	xor    eax,eax
  7db094:	call   7db099 <_nv044953rm+0x89>	7db095: R_X86_64_PC32	_nv039914rm-0x4
  7db099:	mov    edi,0xde
  7db09e:	call   7db0a3 <_nv044953rm+0x93>	7db09f: R_X86_64_PC32	_nv039090rm-0x4
  7db0a3:	add    rsp,0x8
  7db0a7:	mov    eax,0x3d
  7db0ac:	pop    rbx
  7db0ad:	pop    r12
  7db0af:	ret    
