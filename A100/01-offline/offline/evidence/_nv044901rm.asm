
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007e04a0 <_nv044901rm>:
  7e04a0:	f3 0f 1e fa          	endbr64 
  7e04a4:	48 83 ec 08          	sub    rsp,0x8
  7e04a8:	0f b6 46 08          	movzx  eax,BYTE PTR [rsi+0x8]
  7e04ac:	4c 8d 46 10          	lea    r8,[rsi+0x10]
  7e04b0:	48 8d 7a 0c          	lea    rdi,[rdx+0xc]
  7e04b4:	b9 04 00 00 00       	mov    ecx,0x4
  7e04b9:	88 42 01             	mov    BYTE PTR [rdx+0x1],al
  7e04bc:	0f b6 46 09          	movzx  eax,BYTE PTR [rsi+0x9]
  7e04c0:	88 42 02             	mov    BYTE PTR [rdx+0x2],al
  7e04c3:	0f b6 46 0a          	movzx  eax,BYTE PTR [rsi+0xa]
  7e04c7:	88 42 03             	mov    BYTE PTR [rdx+0x3],al
  7e04ca:	0f b7 46 14          	movzx  eax,WORD PTR [rsi+0x14]
  7e04ce:	66 89 42 10          	mov    WORD PTR [rdx+0x10],ax
  7e04d2:	0f b6 46 0b          	movzx  eax,BYTE PTR [rsi+0xb]
  7e04d6:	88 42 04             	mov    BYTE PTR [rdx+0x4],al
  7e04d9:	8b 46 0c             	mov    eax,DWORD PTR [rsi+0xc]
  7e04dc:	be 04 00 00 00       	mov    esi,0x4
  7e04e1:	89 42 08             	mov    DWORD PTR [rdx+0x8],eax
  7e04e4:	4c 89 c2             	mov    rdx,r8
  7e04e7:	e8 00 00 00 00       	call   7e04ec <_nv044901rm+0x4c>	7e04e8: R_X86_64_PC32	_nv044112rm-0x4
  7e04ec:	31 c0                	xor    eax,eax
  7e04ee:	48 83 c4 08          	add    rsp,0x8
  7e04f2:	c3                   	ret    
