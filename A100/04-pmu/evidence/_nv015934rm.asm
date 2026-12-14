
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007adf80 <_nv015934rm>:
  7adf80:	endbr64 
  7adf84:	sub    rsp,0x8
  7adf88:	test   rdi,rdi
  7adf8b:	je     7adfe0 <_nv015934rm+0x60>
  7adf8d:	test   rsi,rsi
  7adf90:	je     7ae020 <_nv015934rm+0xa0>
  7adf96:	movzx  eax,WORD PTR [rsi]
  7adf99:	cmp    WORD PTR [rdi],ax
  7adf9c:	jne    7adffb <_nv015934rm+0x7b>
  7adf9e:	movzx  r8d,WORD PTR [rdi+0x2]
  7adfa3:	xor    eax,eax
  7adfa5:	test   r8w,r8w
  7adfa9:	jne    7adfba <_nv015934rm+0x3a>
  7adfab:	jmp    7adfd0 <_nv015934rm+0x50>
  7adfad:	nop    DWORD PTR [rax]
  7adfb0:	add    rax,0x1
  7adfb4:	cmp    r8w,ax
  7adfb8:	jbe    7adfd0 <_nv015934rm+0x50>
  7adfba:	mov    edx,DWORD PTR [rdi+rax*4+0x8]
  7adfbe:	mov    ecx,DWORD PTR [rsi+rax*4+0x8]
  7adfc2:	and    ecx,edx
  7adfc4:	cmp    ecx,edx
  7adfc6:	je     7adfb0 <_nv015934rm+0x30>
  7adfc8:	xor    eax,eax
  7adfca:	add    rsp,0x8
  7adfce:	ret    
  7adfcf:	nop
  7adfd0:	mov    eax,0x1
  7adfd5:	add    rsp,0x8
  7adfd9:	ret    
  7adfda:	nop    WORD PTR [rax+rax*1+0x0]
  7adfe0:	mov    edi,0xea7edcf
  7adfe5:	mov    esi,0x3a90000
  7adfea:	xor    eax,eax
  7adfec:	call   7adff1 <_nv015934rm+0x71>	7adfed: R_X86_64_PC32	_nv039914rm-0x4
  7adff1:	mov    edi,0x3a9
  7adff6:	call   7adffb <_nv015934rm+0x7b>	7adff7: R_X86_64_PC32	_nv039090rm-0x4
  7adffb:	mov    esi,0x3c10000
  7ae000:	mov    edi,0xea7edcf
  7ae005:	xor    eax,eax
  7ae007:	call   7ae00c <_nv015934rm+0x8c>	7ae008: R_X86_64_PC32	_nv039914rm-0x4
  7ae00c:	mov    edi,0x3c1
  7ae011:	call   7ae016 <_nv015934rm+0x96>	7ae012: R_X86_64_PC32	_nv039090rm-0x4
  7ae016:	xor    eax,eax
  7ae018:	add    rsp,0x8
  7ae01c:	ret    
  7ae01d:	nop    DWORD PTR [rax]
  7ae020:	mov    esi,0x3aa0000
  7ae025:	mov    edi,0xea7edcf
  7ae02a:	xor    eax,eax
  7ae02c:	call   7ae031 <_nv015934rm+0xb1>	7ae02d: R_X86_64_PC32	_nv039914rm-0x4
  7ae031:	mov    edi,0x3aa
  7ae036:	call   7ae03b <_nv015934rm+0xbb>	7ae037: R_X86_64_PC32	_nv039090rm-0x4
  7ae03b:	jmp    7adffb <_nv015934rm+0x7b>
