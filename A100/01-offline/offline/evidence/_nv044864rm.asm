
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c16b0 <_nv044864rm>:
  7c16b0:	f3 0f 1e fa          	endbr64 
  7c16b4:	41 57                	push   r15
  7c16b6:	41 56                	push   r14
  7c16b8:	49 89 f6             	mov    r14,rsi
  7c16bb:	41 55                	push   r13
  7c16bd:	49 89 fd             	mov    r13,rdi
  7c16c0:	41 54                	push   r12
  7c16c2:	49 89 d4             	mov    r12,rdx
  7c16c5:	53                   	push   rbx
  7c16c6:	48 85 f6             	test   rsi,rsi
  7c16c9:	0f 84 a1 01 00 00    	je     7c1870 <_nv044864rm+0x1c0>
  7c16cf:	48 89 f7             	mov    rdi,rsi
  7c16d2:	e8 00 00 00 00       	call   7c16d7 <_nv044864rm+0x27>	7c16d3: R_X86_64_PC32	_nv015984rm-0x4
  7c16d7:	48 89 c3             	mov    rbx,rax
  7c16da:	48 85 c0             	test   rax,rax
  7c16dd:	0f 84 a5 01 00 00    	je     7c1888 <_nv044864rm+0x1d8>
  7c16e3:	4d 8b bd 80 1f 00 00 	mov    r15,QWORD PTR [r13+0x1f80]
  7c16ea:	4d 85 e4             	test   r12,r12
  7c16ed:	0f 84 45 01 00 00    	je     7c1838 <_nv044864rm+0x188>
  7c16f3:	4c 89 f6             	mov    rsi,r14
  7c16f6:	4c 89 e2             	mov    rdx,r12
  7c16f9:	4c 89 ef             	mov    rdi,r13
  7c16fc:	e8 00 00 00 00       	call   7c1701 <_nv044864rm+0x51>	7c16fd: R_X86_64_PC32	_nv015961rm-0x4
  7c1701:	41 89 c6             	mov    r14d,eax
  7c1704:	85 c0                	test   eax,eax
  7c1706:	0f 85 1b 01 00 00    	jne    7c1827 <_nv044864rm+0x177>
  7c170c:	0f b6 43 28          	movzx  eax,BYTE PTR [rbx+0x28]
  7c1710:	48 89 da             	mov    rdx,rbx
  7c1713:	31 c9                	xor    ecx,ecx
  7c1715:	4c 89 fe             	mov    rsi,r15
  7c1718:	4c 89 ef             	mov    rdi,r13
  7c171b:	41 88 44 24 04       	mov    BYTE PTR [r12+0x4],al
  7c1720:	0f b6 43 2a          	movzx  eax,BYTE PTR [rbx+0x2a]
  7c1724:	41 88 44 24 06       	mov    BYTE PTR [r12+0x6],al
  7c1729:	0f b6 43 29          	movzx  eax,BYTE PTR [rbx+0x29]
  7c172d:	41 88 44 24 05       	mov    BYTE PTR [r12+0x5],al
  7c1732:	48 8b 83 88 02 00 00 	mov    rax,QWORD PTR [rbx+0x288]
  7c1739:	e8 00 00 00 00       	call   7c173e <_nv044864rm+0x8e>	7c173a: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c173e:	03 43 2c             	add    eax,DWORD PTR [rbx+0x2c]
  7c1741:	31 d2                	xor    edx,edx
  7c1743:	85 c0                	test   eax,eax
  7c1745:	7e 1c                	jle    7c1763 <_nv044864rm+0xb3>
  7c1747:	48 89 da             	mov    rdx,rbx
  7c174a:	48 8b 83 88 02 00 00 	mov    rax,QWORD PTR [rbx+0x288]
  7c1751:	31 c9                	xor    ecx,ecx
  7c1753:	4c 89 fe             	mov    rsi,r15
  7c1756:	4c 89 ef             	mov    rdi,r13
  7c1759:	e8 00 00 00 00       	call   7c175e <_nv044864rm+0xae>	7c175a: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c175e:	03 43 2c             	add    eax,DWORD PTR [rbx+0x2c]
  7c1761:	89 c2                	mov    edx,eax
  7c1763:	41 89 54 24 0c       	mov    DWORD PTR [r12+0xc],edx
  7c1768:	b9 02 00 00 00       	mov    ecx,0x2
  7c176d:	48 89 da             	mov    rdx,rbx
  7c1770:	4c 89 fe             	mov    rsi,r15
  7c1773:	48 8b 83 88 02 00 00 	mov    rax,QWORD PTR [rbx+0x288]
  7c177a:	4c 89 ef             	mov    rdi,r13
  7c177d:	e8 00 00 00 00       	call   7c1782 <_nv044864rm+0xd2>	7c177e: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c1782:	03 43 2c             	add    eax,DWORD PTR [rbx+0x2c]
  7c1785:	31 d2                	xor    edx,edx
  7c1787:	85 c0                	test   eax,eax
  7c1789:	7e 1f                	jle    7c17aa <_nv044864rm+0xfa>
  7c178b:	48 89 da             	mov    rdx,rbx
  7c178e:	48 8b 83 88 02 00 00 	mov    rax,QWORD PTR [rbx+0x288]
  7c1795:	4c 89 fe             	mov    rsi,r15
  7c1798:	4c 89 ef             	mov    rdi,r13
  7c179b:	b9 02 00 00 00       	mov    ecx,0x2
  7c17a0:	e8 00 00 00 00       	call   7c17a5 <_nv044864rm+0xf5>	7c17a1: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c17a5:	03 43 2c             	add    eax,DWORD PTR [rbx+0x2c]
  7c17a8:	89 c2                	mov    edx,eax
  7c17aa:	41 89 54 24 10       	mov    DWORD PTR [r12+0x10],edx
  7c17af:	b9 03 00 00 00       	mov    ecx,0x3
  7c17b4:	48 89 da             	mov    rdx,rbx
  7c17b7:	4c 89 fe             	mov    rsi,r15
  7c17ba:	48 8b 83 88 02 00 00 	mov    rax,QWORD PTR [rbx+0x288]
  7c17c1:	4c 89 ef             	mov    rdi,r13
  7c17c4:	e8 00 00 00 00       	call   7c17c9 <_nv044864rm+0x119>	7c17c5: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c17c9:	03 43 2c             	add    eax,DWORD PTR [rbx+0x2c]
  7c17cc:	31 d2                	xor    edx,edx
  7c17ce:	85 c0                	test   eax,eax
  7c17d0:	7e 1f                	jle    7c17f1 <_nv044864rm+0x141>
  7c17d2:	48 89 da             	mov    rdx,rbx
  7c17d5:	48 8b 83 88 02 00 00 	mov    rax,QWORD PTR [rbx+0x288]
  7c17dc:	4c 89 fe             	mov    rsi,r15
  7c17df:	4c 89 ef             	mov    rdi,r13
  7c17e2:	b9 03 00 00 00       	mov    ecx,0x3
  7c17e7:	e8 00 00 00 00       	call   7c17ec <_nv044864rm+0x13c>	7c17e8: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c17ec:	03 43 2c             	add    eax,DWORD PTR [rbx+0x2c]
  7c17ef:	89 c2                	mov    edx,eax
  7c17f1:	41 89 54 24 08       	mov    DWORD PTR [r12+0x8],edx
  7c17f6:	49 8d 7c 24 14       	lea    rdi,[r12+0x14]
  7c17fb:	48 8d 53 46          	lea    rdx,[rbx+0x46]
  7c17ff:	b9 06 00 00 00       	mov    ecx,0x6
  7c1804:	be 06 00 00 00       	mov    esi,0x6
  7c1809:	e8 00 00 00 00       	call   7c180e <_nv044864rm+0x15e>	7c180a: R_X86_64_PC32	_nv044112rm-0x4
  7c180e:	0f b6 83 44 02 00 00 	movzx  eax,BYTE PTR [rbx+0x244]
  7c1815:	41 88 44 24 07       	mov    BYTE PTR [r12+0x7],al
  7c181a:	0f b7 83 45 02 00 00 	movzx  eax,WORD PTR [rbx+0x245]
  7c1821:	66 41 89 44 24 1a    	mov    WORD PTR [r12+0x1a],ax
  7c1827:	5b                   	pop    rbx
  7c1828:	44 89 f0             	mov    eax,r14d
  7c182b:	41 5c                	pop    r12
  7c182d:	41 5d                	pop    r13
  7c182f:	41 5e                	pop    r14
  7c1831:	41 5f                	pop    r15
  7c1833:	c3                   	ret    
  7c1834:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  7c1838:	be 00 00 5a 00       	mov    esi,0x5a0000
  7c183d:	bf 58 52 0a 0e       	mov    edi,0xe0a5258
  7c1842:	31 c0                	xor    eax,eax
  7c1844:	41 be 3d 00 00 00    	mov    r14d,0x3d
  7c184a:	e8 00 00 00 00       	call   7c184f <_nv044864rm+0x19f>	7c184b: R_X86_64_PC32	_nv039914rm-0x4
  7c184f:	bf 5a 00 00 00       	mov    edi,0x5a
  7c1854:	e8 00 00 00 00       	call   7c1859 <_nv044864rm+0x1a9>	7c1855: R_X86_64_PC32	_nv039090rm-0x4
  7c1859:	5b                   	pop    rbx
  7c185a:	44 89 f0             	mov    eax,r14d
  7c185d:	41 5c                	pop    r12
  7c185f:	41 5d                	pop    r13
  7c1861:	41 5e                	pop    r14
  7c1863:	41 5f                	pop    r15
  7c1865:	c3                   	ret    
  7c1866:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7c1870:	bf c2 00 00 00       	mov    edi,0xc2
  7c1875:	31 db                	xor    ebx,ebx
  7c1877:	e8 00 00 00 00       	call   7c187c <_nv044864rm+0x1cc>	7c1878: R_X86_64_PC32	_nv039089rm-0x4
  7c187c:	e9 62 fe ff ff       	jmp    7c16e3 <_nv044864rm+0x33>
  7c1881:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  7c1888:	bf 6b 00 00 00       	mov    edi,0x6b
  7c188d:	e8 00 00 00 00       	call   7c1892 <_nv044864rm+0x1e2>	7c188e: R_X86_64_PC32	_nv039089rm-0x4
  7c1892:	bf c7 00 00 00       	mov    edi,0xc7
  7c1897:	e8 00 00 00 00       	call   7c189c <_nv044864rm+0x1ec>	7c1898: R_X86_64_PC32	_nv039089rm-0x4
  7c189c:	e9 42 fe ff ff       	jmp    7c16e3 <_nv044864rm+0x33>
