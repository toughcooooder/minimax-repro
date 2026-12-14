
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

000000000024bb30 <_nv011681rm>:
  24bb30:	8b 06                	mov    eax,DWORD PTR [rsi]
  24bb32:	c1 e8 05             	shr    eax,0x5
  24bb35:	83 e0 01             	and    eax,0x1
  24bb38:	88 87 20 03 00 00    	mov    BYTE PTR [rdi+0x320],al
  24bb3e:	8b 46 20             	mov    eax,DWORD PTR [rsi+0x20]
  24bb41:	89 87 24 03 00 00    	mov    DWORD PTR [rdi+0x324],eax
  24bb47:	8b 46 28             	mov    eax,DWORD PTR [rsi+0x28]
  24bb4a:	88 87 28 03 00 00    	mov    BYTE PTR [rdi+0x328],al
  24bb50:	80 a7 28 03 00 00 01 	and    BYTE PTR [rdi+0x328],0x1
  24bb57:	80 fa 41             	cmp    dl,0x41
  24bb5a:	76 0b                	jbe    24bb67 <_nv011681rm+0x37>
  24bb5c:	8b 46 1c             	mov    eax,DWORD PTR [rsi+0x1c]
  24bb5f:	c1 e8 16             	shr    eax,0x16
  24bb62:	83 e0 03             	and    eax,0x3
  24bb65:	75 11                	jne    24bb78 <_nv011681rm+0x48>
  24bb67:	b8 00 ff ff ff       	mov    eax,0xffffff00
  24bb6c:	66 89 87 2a 03 00 00 	mov    WORD PTR [rdi+0x32a],ax
  24bb73:	c3                   	ret    
  24bb74:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24bb78:	83 f8 01             	cmp    eax,0x1
  24bb7b:	74 0b                	je     24bb88 <_nv011681rm+0x58>
  24bb7d:	83 f8 02             	cmp    eax,0x2
  24bb80:	74 1e                	je     24bba0 <_nv011681rm+0x70>
  24bb82:	c3                   	ret    
  24bb83:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24bb88:	c6 87 2a 03 00 00 02 	mov    BYTE PTR [rdi+0x32a],0x2
  24bb8f:	0f b6 46 1f          	movzx  eax,BYTE PTR [rsi+0x1f]
  24bb93:	88 87 2b 03 00 00    	mov    BYTE PTR [rdi+0x32b],al
  24bb99:	c3                   	ret    
  24bb9a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24bba0:	c6 87 2a 03 00 00 01 	mov    BYTE PTR [rdi+0x32a],0x1
  24bba7:	0f b6 46 1f          	movzx  eax,BYTE PTR [rsi+0x1f]
  24bbab:	88 87 2b 03 00 00    	mov    BYTE PTR [rdi+0x32b],al
  24bbb1:	c3                   	ret    
