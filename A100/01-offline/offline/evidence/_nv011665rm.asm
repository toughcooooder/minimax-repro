
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

000000000024bbc0 <_nv011665rm>:
  24bbc0:	41 57                	push   r15
  24bbc2:	49 89 f9             	mov    r9,rdi
  24bbc5:	31 c0                	xor    eax,eax
  24bbc7:	41 89 d7             	mov    r15d,edx
  24bbca:	41 56                	push   r14
  24bbcc:	41 55                	push   r13
  24bbce:	4d 89 c5             	mov    r13,r8
  24bbd1:	41 54                	push   r12
  24bbd3:	53                   	push   rbx
  24bbd4:	48 81 ed a0 01 00 00 	sub    rbp,0x1a0
  24bbdb:	48 89 cb             	mov    rbx,rcx
  24bbde:	b9 0e 00 00 00       	mov    ecx,0xe
  24bbe3:	4c 8d a5 30 01 00 00 	lea    r12,[rbp+0x130]
  24bbea:	48 89 7d 20          	mov    QWORD PTR [rbp+0x20],rdi
  24bbee:	4c 89 e7             	mov    rdi,r12
  24bbf1:	48 89 75 08          	mov    QWORD PTR [rbp+0x8],rsi
  24bbf5:	f3 48 ab             	rep stos QWORD PTR es:[rdi],rax
  24bbf8:	49 8b 81 80 1f 00 00 	mov    rax,QWORD PTR [r9+0x1f80]
  24bbff:	bf 30 06 00 00       	mov    edi,0x630
  24bc04:	89 55 14             	mov    DWORD PTR [rbp+0x14],edx
  24bc07:	48 89 45 18          	mov    QWORD PTR [rbp+0x18],rax
  24bc0b:	e8 00 00 00 00       	call   24bc10 <_nv011665rm+0x50>	24bc0c: R_X86_64_PC32	_nv044105rm-0x4
  24bc10:	49 89 c6             	mov    r14,rax
  24bc13:	48 85 c0             	test   rax,rax
  24bc16:	0f 84 04 0a 00 00    	je     24c620 <_nv011665rm+0xa60>
  24bc1c:	48 8b 7d 08          	mov    rdi,QWORD PTR [rbp+0x8]
  24bc20:	44 89 fa             	mov    edx,r15d
  24bc23:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24bc26: R_X86_64_32S	.rodata+0x2201224
  24bc2a:	31 c9                	xor    ecx,ecx
  24bc2c:	4c 89 e6             	mov    rsi,r12
  24bc2f:	e8 00 00 00 00       	call   24bc34 <_nv011665rm+0x74>	24bc30: R_X86_64_PC32	_nv050460rm-0x4
  24bc34:	41 89 c7             	mov    r15d,eax
  24bc37:	85 c0                	test   eax,eax
  24bc39:	0f 85 01 0b 00 00    	jne    24c740 <_nv011665rm+0xb80>
  24bc3f:	83 bd 34 01 00 00 32 	cmp    DWORD PTR [rbp+0x134],0x32
  24bc46:	0f 86 1c 0a 00 00    	jbe    24c668 <_nv011665rm+0xaa8>
  24bc4c:	8b 55 14             	mov    edx,DWORD PTR [rbp+0x14]
  24bc4f:	48 8b 7d 08          	mov    rdi,QWORD PTR [rbp+0x8]
  24bc53:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24bc56: R_X86_64_32S	.rodata+0x2201224
  24bc5a:	31 c9                	xor    ecx,ecx
  24bc5c:	4c 89 e6             	mov    rsi,r12
  24bc5f:	e8 00 00 00 00       	call   24bc64 <_nv011665rm+0xa4>	24bc60: R_X86_64_PC32	_nv050460rm-0x4
  24bc64:	41 89 c7             	mov    r15d,eax
  24bc67:	85 c0                	test   eax,eax
  24bc69:	0f 85 89 0d 00 00    	jne    24c9f8 <_nv011665rm+0xe38>
  24bc6f:	8b 85 34 01 00 00    	mov    eax,DWORD PTR [rbp+0x134]
  24bc75:	8b b5 68 01 00 00    	mov    esi,DWORD PTR [rbp+0x168]
  24bc7b:	8b 8d 38 01 00 00    	mov    ecx,DWORD PTR [rbp+0x138]
  24bc81:	8b 95 50 01 00 00    	mov    edx,DWORD PTR [rbp+0x150]
  24bc87:	89 45 3c             	mov    DWORD PTR [rbp+0x3c],eax
  24bc8a:	8b 85 3c 01 00 00    	mov    eax,DWORD PTR [rbp+0x13c]
  24bc90:	89 75 60             	mov    DWORD PTR [rbp+0x60],esi
  24bc93:	8b b5 6c 01 00 00    	mov    esi,DWORD PTR [rbp+0x16c]
  24bc99:	89 45 30             	mov    DWORD PTR [rbp+0x30],eax
  24bc9c:	44 8b bd 64 01 00 00 	mov    r15d,DWORD PTR [rbp+0x164]
  24bca3:	88 45 38             	mov    BYTE PTR [rbp+0x38],al
  24bca6:	8b 85 40 01 00 00    	mov    eax,DWORD PTR [rbp+0x140]
  24bcac:	89 75 64             	mov    DWORD PTR [rbp+0x64],esi
  24bcaf:	8b b5 74 01 00 00    	mov    esi,DWORD PTR [rbp+0x174]
  24bcb5:	89 85 90 00 00 00    	mov    DWORD PTR [rbp+0x90],eax
  24bcbb:	8b 85 44 01 00 00    	mov    eax,DWORD PTR [rbp+0x144]
  24bcc1:	89 75 48             	mov    DWORD PTR [rbp+0x48],esi
  24bcc4:	8b b5 78 01 00 00    	mov    esi,DWORD PTR [rbp+0x178]
  24bcca:	89 85 94 00 00 00    	mov    DWORD PTR [rbp+0x94],eax
  24bcd0:	8b 85 48 01 00 00    	mov    eax,DWORD PTR [rbp+0x148]
  24bcd6:	89 75 54             	mov    DWORD PTR [rbp+0x54],esi
  24bcd9:	8b b5 7c 01 00 00    	mov    esi,DWORD PTR [rbp+0x17c]
  24bcdf:	89 85 98 00 00 00    	mov    DWORD PTR [rbp+0x98],eax
  24bce5:	8b 85 4c 01 00 00    	mov    eax,DWORD PTR [rbp+0x14c]
  24bceb:	89 75 58             	mov    DWORD PTR [rbp+0x58],esi
  24bcee:	8b b5 80 01 00 00    	mov    esi,DWORD PTR [rbp+0x180]
  24bcf4:	89 85 9c 00 00 00    	mov    DWORD PTR [rbp+0x9c],eax
  24bcfa:	44 8b a5 70 01 00 00 	mov    r12d,DWORD PTR [rbp+0x170]
  24bd01:	89 75 68             	mov    DWORD PTR [rbp+0x68],esi
  24bd04:	8b 85 5c 01 00 00    	mov    eax,DWORD PTR [rbp+0x15c]
  24bd0a:	89 4d 50             	mov    DWORD PTR [rbp+0x50],ecx
  24bd0d:	88 8d 8f 00 00 00    	mov    BYTE PTR [rbp+0x8f],cl
  24bd13:	8b bd 84 01 00 00    	mov    edi,DWORD PTR [rbp+0x184]
  24bd19:	8b b5 88 01 00 00    	mov    esi,DWORD PTR [rbp+0x188]
  24bd1f:	89 7d 6c             	mov    DWORD PTR [rbp+0x6c],edi
  24bd22:	8b bd 8c 01 00 00    	mov    edi,DWORD PTR [rbp+0x18c]
  24bd28:	89 75 70             	mov    DWORD PTR [rbp+0x70],esi
  24bd2b:	8b b5 90 01 00 00    	mov    esi,DWORD PTR [rbp+0x190]
  24bd31:	89 7d 74             	mov    DWORD PTR [rbp+0x74],edi
  24bd34:	8b bd 94 01 00 00    	mov    edi,DWORD PTR [rbp+0x194]
  24bd3a:	89 75 78             	mov    DWORD PTR [rbp+0x78],esi
  24bd3d:	8b b5 98 01 00 00    	mov    esi,DWORD PTR [rbp+0x198]
  24bd43:	89 7d 7c             	mov    DWORD PTR [rbp+0x7c],edi
  24bd46:	8b bd 9c 01 00 00    	mov    edi,DWORD PTR [rbp+0x19c]
  24bd4c:	89 b5 88 00 00 00    	mov    DWORD PTR [rbp+0x88],esi
  24bd52:	89 7d 5c             	mov    DWORD PTR [rbp+0x5c],edi
  24bd55:	80 f9 4c             	cmp    cl,0x4c
  24bd58:	0f 87 aa 08 00 00    	ja     24c608 <_nv011665rm+0xa48>
  24bd5e:	48 c7 85 80 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0x80],0x0	24bd65: R_X86_64_32S	.rodata+0x2201218
  24bd69:	80 f9 44             	cmp    cl,0x44
  24bd6c:	0f 86 be 0d 00 00    	jbe    24cb30 <_nv011665rm+0xf70>
  24bd72:	8b 8d 54 01 00 00    	mov    ecx,DWORD PTR [rbp+0x154]
  24bd78:	49 8d bd 80 09 00 00 	lea    rdi,[r13+0x980]
  24bd7f:	31 f6                	xor    esi,esi
  24bd81:	89 55 40             	mov    DWORD PTR [rbp+0x40],edx
  24bd84:	c6 83 b9 04 00 00 02 	mov    BYTE PTR [rbx+0x4b9],0x2
  24bd8b:	41 88 85 20 02 00 00 	mov    BYTE PTR [r13+0x220],al
  24bd92:	89 d0                	mov    eax,edx
  24bd94:	66 41 89 8d 1c 02 00 00 	mov    WORD PTR [r13+0x21c],cx
  24bd9c:	d0 e8                	shr    al,1
  24bd9e:	8b 8d 58 01 00 00    	mov    ecx,DWORD PTR [rbp+0x158]
  24bda4:	41 88 95 e0 06 00 00 	mov    BYTE PTR [r13+0x6e0],dl
  24bdab:	83 e0 01             	and    eax,0x1
  24bdae:	41 80 a5 e0 06 00 00 01 	and    BYTE PTR [r13+0x6e0],0x1
  24bdb6:	41 c6 85 70 01 00 00 40 	mov    BYTE PTR [r13+0x170],0x40
  24bdbe:	66 41 89 8d 1e 02 00 00 	mov    WORD PTR [r13+0x21e],cx
  24bdc6:	41 88 85 e1 06 00 00 	mov    BYTE PTR [r13+0x6e1],al
  24bdcd:	48 89 7d 28          	mov    QWORD PTR [rbp+0x28],rdi
  24bdd1:	e8 00 00 00 00       	call   24bdd6 <_nv011665rm+0x216>	24bdd2: R_X86_64_PC32	_nv015929rm-0x4
  24bdd6:	48 8b 7d 28          	mov    rdi,QWORD PTR [rbp+0x28]
  24bdda:	8b 55 40             	mov    edx,DWORD PTR [rbp+0x40]
  24bddd:	85 c0                	test   eax,eax
  24bddf:	89 c3                	mov    ebx,eax
  24bde1:	0f 85 21 0d 00 00    	jne    24cb08 <_nv011665rm+0xf48>
  24bde7:	c0 ea 03             	shr    dl,0x3
  24bdea:	83 e2 01             	and    edx,0x1
  24bded:	41 88 95 7c 09 00 00 	mov    BYTE PTR [r13+0x97c],dl
  24bdf4:	84 d2                	test   dl,dl
  24bdf6:	0f 85 a4 08 00 00    	jne    24c6a0 <_nv011665rm+0xae0>
  24bdfc:	0f b6 45 60          	movzx  eax,BYTE PTR [rbp+0x60]
  24be00:	80 7d 30 00          	cmp    BYTE PTR [rbp+0x30],0x0
  24be04:	45 88 bd ef 01 00 00 	mov    BYTE PTR [r13+0x1ef],r15b
  24be0b:	45 89 a5 fc 01 00 00 	mov    DWORD PTR [r13+0x1fc],r12d
  24be12:	41 88 85 e5 01 00 00 	mov    BYTE PTR [r13+0x1e5],al
  24be19:	0f b6 45 64          	movzx  eax,BYTE PTR [rbp+0x64]
  24be1d:	41 88 85 e7 01 00 00 	mov    BYTE PTR [r13+0x1e7],al
  24be24:	8b 45 48             	mov    eax,DWORD PTR [rbp+0x48]
  24be27:	41 89 85 04 02 00 00 	mov    DWORD PTR [r13+0x204],eax
  24be2e:	8b 45 54             	mov    eax,DWORD PTR [rbp+0x54]
  24be31:	41 89 85 0c 02 00 00 	mov    DWORD PTR [r13+0x20c],eax
  24be38:	8b 45 58             	mov    eax,DWORD PTR [rbp+0x58]
  24be3b:	41 89 85 14 02 00 00 	mov    DWORD PTR [r13+0x214],eax
  24be42:	0f b6 45 68          	movzx  eax,BYTE PTR [rbp+0x68]
  24be46:	41 88 85 eb 01 00 00 	mov    BYTE PTR [r13+0x1eb],al
  24be4d:	0f b6 45 6c          	movzx  eax,BYTE PTR [rbp+0x6c]
  24be51:	41 88 85 e8 01 00 00 	mov    BYTE PTR [r13+0x1e8],al
  24be58:	0f b6 45 70          	movzx  eax,BYTE PTR [rbp+0x70]
  24be5c:	41 88 85 e9 01 00 00 	mov    BYTE PTR [r13+0x1e9],al
  24be63:	0f b6 45 74          	movzx  eax,BYTE PTR [rbp+0x74]
  24be67:	41 88 85 ee 01 00 00 	mov    BYTE PTR [r13+0x1ee],al
  24be6e:	0f b6 45 78          	movzx  eax,BYTE PTR [rbp+0x78]
  24be72:	41 88 85 ea 01 00 00 	mov    BYTE PTR [r13+0x1ea],al
  24be79:	0f b6 45 7c          	movzx  eax,BYTE PTR [rbp+0x7c]
  24be7d:	41 88 85 ec 01 00 00 	mov    BYTE PTR [r13+0x1ec],al
  24be84:	0f b6 85 88 00 00 00 	movzx  eax,BYTE PTR [rbp+0x88]
  24be8b:	41 88 85 ed 01 00 00 	mov    BYTE PTR [r13+0x1ed],al
  24be92:	8b 45 5c             	mov    eax,DWORD PTR [rbp+0x5c]
  24be95:	41 89 85 68 09 00 00 	mov    DWORD PTR [r13+0x968],eax
  24be9c:	0f 84 73 02 00 00    	je     24c115 <_nv011665rm+0x555>
  24bea2:	0f b6 45 50          	movzx  eax,BYTE PTR [rbp+0x50]
  24bea6:	4c 8b bd 80 00 00 00 	mov    r15,QWORD PTR [rbp+0x80]
  24bead:	45 31 e4             	xor    r12d,r12d
  24beb0:	0f b6 5d 3c          	movzx  ebx,BYTE PTR [rbp+0x3c]
  24beb4:	03 5d 14             	add    ebx,DWORD PTR [rbp+0x14]
  24beb7:	89 45 28             	mov    DWORD PTR [rbp+0x28],eax
  24beba:	49 8d 86 30 03 00 00 	lea    rax,[r14+0x330]
  24bec1:	48 89 45 40          	mov    QWORD PTR [rbp+0x40],rax
  24bec5:	4c 89 e8             	mov    rax,r13
  24bec8:	4d 89 f5             	mov    r13,r14
  24becb:	49 89 c6             	mov    r14,rax
  24bece:	31 f6                	xor    esi,esi
  24bed0:	ba 30 06 00 00       	mov    edx,0x630
  24bed5:	4c 89 ef             	mov    rdi,r13
  24bed8:	e8 00 00 00 00       	call   24bedd <_nv011665rm+0x31d>	24bed9: R_X86_64_PC32	_nv044122rm-0x4
  24bedd:	31 f6                	xor    esi,esi
  24bedf:	ba 60 00 00 00       	mov    edx,0x60
  24bee4:	48 8d bd d0 00 00 00 	lea    rdi,[rbp+0xd0]
  24beeb:	e8 00 00 00 00       	call   24bef0 <_nv011665rm+0x330>	24beec: R_X86_64_PC32	_nv044122rm-0x4
  24bef0:	48 8b 7d 08          	mov    rdi,QWORD PTR [rbp+0x8]
  24bef4:	31 c9                	xor    ecx,ecx
  24bef6:	4d 89 f8             	mov    r8,r15
  24bef9:	89 da                	mov    edx,ebx
  24befb:	48 8d b5 d0 00 00 00 	lea    rsi,[rbp+0xd0]
  24bf02:	e8 00 00 00 00       	call   24bf07 <_nv011665rm+0x347>	24bf03: R_X86_64_PC32	_nv050460rm-0x4
  24bf07:	85 c0                	test   eax,eax
  24bf09:	0f 85 d9 07 00 00    	jne    24c6e8 <_nv011665rm+0xb28>
  24bf0f:	0f b6 85 d0 00 00 00 	movzx  eax,BYTE PTR [rbp+0xd0]
  24bf16:	85 c0                	test   eax,eax
  24bf18:	0f 84 dd 01 00 00    	je     24c0fb <_nv011665rm+0x53b>
  24bf1e:	f6 85 d4 00 00 00 02 	test   BYTE PTR [rbp+0xd4],0x2
  24bf25:	0f 84 bd 06 00 00    	je     24c5e8 <_nv011665rm+0xa28>
  24bf2b:	8b 95 e0 00 00 00    	mov    edx,DWORD PTR [rbp+0xe0]
  24bf31:	41 88 55 46          	mov    BYTE PTR [r13+0x46],dl
  24bf35:	8b 95 e4 00 00 00    	mov    edx,DWORD PTR [rbp+0xe4]
  24bf3b:	41 88 55 47          	mov    BYTE PTR [r13+0x47],dl
  24bf3f:	8b 95 ec 00 00 00    	mov    edx,DWORD PTR [rbp+0xec]
  24bf45:	66 41 89 55 4a       	mov    WORD PTR [r13+0x4a],dx
  24bf4a:	8b 95 e8 00 00 00    	mov    edx,DWORD PTR [rbp+0xe8]
  24bf50:	66 41 89 55 48       	mov    WORD PTR [r13+0x48],dx
  24bf55:	83 f8 05             	cmp    eax,0x5
  24bf58:	0f 84 12 0a 00 00    	je     24c970 <_nv011665rm+0xdb0>
  24bf5e:	0f 87 ac 04 00 00    	ja     24c410 <_nv011665rm+0x850>
  24bf64:	83 f8 03             	cmp    eax,0x3
  24bf67:	0f 84 b3 09 00 00    	je     24c920 <_nv011665rm+0xd60>
  24bf6d:	0f 86 dd 00 00 00    	jbe    24c050 <_nv011665rm+0x490>
  24bf73:	83 f8 04             	cmp    eax,0x4
  24bf76:	0f 85 34 06 00 00    	jne    24c5b0 <_nv011665rm+0x9f0>
  24bf7c:	8b 85 04 01 00 00    	mov    eax,DWORD PTR [rbp+0x104]
  24bf82:	41 89 85 24 03 00 00 	mov    DWORD PTR [r13+0x324],eax
  24bf89:	8b 85 08 01 00 00    	mov    eax,DWORD PTR [rbp+0x108]
  24bf8f:	41 89 85 20 03 00 00 	mov    DWORD PTR [r13+0x320],eax
  24bf96:	8b 85 0c 01 00 00    	mov    eax,DWORD PTR [rbp+0x10c]
  24bf9c:	41 88 85 28 03 00 00 	mov    BYTE PTR [r13+0x328],al
  24bfa3:	b8 1b 00 00 00       	mov    eax,0x1b
  24bfa8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24bfb0:	41 88 45 00          	mov    BYTE PTR [r13+0x0],al
  24bfb4:	8b 85 d8 00 00 00    	mov    eax,DWORD PTR [rbp+0xd8]
  24bfba:	8b 95 d4 00 00 00    	mov    edx,DWORD PTR [rbp+0xd4]
  24bfc0:	41 88 45 28          	mov    BYTE PTR [r13+0x28],al
  24bfc4:	89 d0                	mov    eax,edx
  24bfc6:	83 e0 01             	and    eax,0x1
  24bfc9:	41 88 45 2a          	mov    BYTE PTR [r13+0x2a],al
  24bfcd:	48 8b 85 f0 00 00 00 	mov    rax,QWORD PTR [rbp+0xf0]
  24bfd4:	49 89 45 30          	mov    QWORD PTR [r13+0x30],rax
  24bfd8:	48 8b 85 f8 00 00 00 	mov    rax,QWORD PTR [rbp+0xf8]
  24bfdf:	49 89 45 38          	mov    QWORD PTR [r13+0x38],rax
  24bfe3:	8b 85 00 01 00 00    	mov    eax,DWORD PTR [rbp+0x100]
  24bfe9:	41 89 45 40          	mov    DWORD PTR [r13+0x40],eax
  24bfed:	8b 85 dc 00 00 00    	mov    eax,DWORD PTR [rbp+0xdc]
  24bff3:	41 88 85 44 02 00 00 	mov    BYTE PTR [r13+0x244],al
  24bffa:	84 c0                	test   al,al
  24bffc:	0f 85 8e 00 00 00    	jne    24c090 <_nv011665rm+0x4d0>
  24c002:	ba 40 00 00 00       	mov    edx,0x40
  24c007:	be 00 10 8b 28       	mov    esi,0x288b1000
  24c00c:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c011:	4d 89 ee             	mov    r14,r13
  24c014:	e8 00 00 00 00       	call   24c019 <_nv011665rm+0x459>	24c015: R_X86_64_PC32	_nv039914rm-0x4
  24c019:	be 8b 28 00 00       	mov    esi,0x288b
  24c01e:	bf 40 00 00 00       	mov    edi,0x40
  24c023:	41 bf 40 00 00 00    	mov    r15d,0x40
  24c029:	e8 00 00 00 00       	call   24c02e <_nv011665rm+0x46e>	24c02a: R_X86_64_PC32	_nv039092rm-0x4
  24c02e:	4c 89 f7             	mov    rdi,r14
  24c031:	e8 00 00 00 00       	call   24c036 <_nv011665rm+0x476>	24c032: R_X86_64_PC32	_nv044118rm-0x4
  24c036:	5b                   	pop    rbx
  24c037:	44 89 f8             	mov    eax,r15d
  24c03a:	41 5c                	pop    r12
  24c03c:	41 5d                	pop    r13
  24c03e:	41 5e                	pop    r14
  24c040:	41 5f                	pop    r15
  24c042:	48 81 c5 a0 01 00 00 	add    rbp,0x1a0
  24c049:	c3                   	ret    
  24c04a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24c050:	83 f8 01             	cmp    eax,0x1
  24c053:	0f 84 0f 07 00 00    	je     24c768 <_nv011665rm+0xba8>
  24c059:	83 f8 02             	cmp    eax,0x2
  24c05c:	0f 85 4e 05 00 00    	jne    24c5b0 <_nv011665rm+0x9f0>
  24c062:	0f b7 85 04 01 00 00 	movzx  eax,WORD PTR [rbp+0x104]
  24c069:	66 41 89 85 20 03 00 00 	mov    WORD PTR [r13+0x320],ax
  24c071:	0f b7 85 06 01 00 00 	movzx  eax,WORD PTR [rbp+0x106]
  24c078:	83 e0 01             	and    eax,0x1
  24c07b:	41 88 85 22 03 00 00 	mov    BYTE PTR [r13+0x322],al
  24c082:	b8 03 00 00 00       	mov    eax,0x3
  24c087:	e9 24 ff ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24c08c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24c090:	89 d0                	mov    eax,edx
  24c092:	c1 e8 02             	shr    eax,0x2
  24c095:	83 e0 0f             	and    eax,0xf
  24c098:	3c 02                	cmp    al,0x2
  24c09a:	0f 84 88 06 00 00    	je     24c728 <_nv011665rm+0xb68>
  24c0a0:	0f 87 e2 04 00 00    	ja     24c588 <_nv011665rm+0x9c8>
  24c0a6:	84 c0                	test   al,al
  24c0a8:	0f 84 6a 06 00 00    	je     24c718 <_nv011665rm+0xb58>
  24c0ae:	3c 01                	cmp    al,0x1
  24c0b0:	0f 85 7a 05 00 00    	jne    24c630 <_nv011665rm+0xa70>
  24c0b6:	c1 ea 06             	shr    edx,0x6
  24c0b9:	41 c6 85 45 02 00 00 01 	mov    BYTE PTR [r13+0x245],0x1
  24c0c1:	41 88 95 46 02 00 00 	mov    BYTE PTR [r13+0x246],dl
  24c0c8:	48 8b 75 18          	mov    rsi,QWORD PTR [rbp+0x18]
  24c0cc:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24c0d0:	4c 89 ea             	mov    rdx,r13
  24c0d3:	e8 00 00 00 00       	call   24c0d8 <_nv011665rm+0x518>	24c0d4: R_X86_64_PC32	_nv043167rm-0x4
  24c0d8:	48 89 c6             	mov    rsi,rax
  24c0db:	48 85 c0             	test   rax,rax
  24c0de:	0f 84 cc 05 00 00    	je     24c6b0 <_nv011665rm+0xaf0>
  24c0e4:	49 8b 46 30          	mov    rax,QWORD PTR [r14+0x30]
  24c0e8:	44 89 e2             	mov    edx,r12d
  24c0eb:	4c 89 f7             	mov    rdi,r14
  24c0ee:	e8 00 00 00 00       	call   24c0f3 <_nv011665rm+0x533>	24c0ef: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  24c0f3:	85 c0                	test   eax,eax
  24c0f5:	0f 85 25 09 00 00    	jne    24ca20 <_nv011665rm+0xe60>
  24c0fb:	41 83 c4 01          	add    r12d,0x1
  24c0ff:	03 5d 28             	add    ebx,DWORD PTR [rbp+0x28]
  24c102:	44 38 65 38          	cmp    BYTE PTR [rbp+0x38],r12b
  24c106:	0f 87 c2 fd ff ff    	ja     24bece <_nv011665rm+0x30e>
  24c10c:	4c 89 f0             	mov    rax,r14
  24c10f:	4d 89 ee             	mov    r14,r13
  24c112:	49 89 c5             	mov    r13,rax
  24c115:	80 bd 90 00 00 00 11 	cmp    BYTE PTR [rbp+0x90],0x11
  24c11c:	0f 86 6a 0b 00 00    	jbe    24cc8c <_nv011665rm+0x10cc>
  24c122:	8b 85 94 00 00 00    	mov    eax,DWORD PTR [rbp+0x94]
  24c128:	88 45 28             	mov    BYTE PTR [rbp+0x28],al
  24c12b:	84 c0                	test   al,al
  24c12d:	0f 84 5a 01 00 00    	je     24c28d <_nv011665rm+0x6cd>
  24c133:	0f b6 45 50          	movzx  eax,BYTE PTR [rbp+0x50]
  24c137:	0f b6 5d 30          	movzx  ebx,BYTE PTR [rbp+0x30]
  24c13b:	45 31 e4             	xor    r12d,r12d
  24c13e:	4c 8b 7d 08          	mov    r15,QWORD PTR [rbp+0x8]
  24c142:	0f af d8             	imul   ebx,eax
  24c145:	0f b6 45 3c          	movzx  eax,BYTE PTR [rbp+0x3c]
  24c149:	01 c3                	add    ebx,eax
  24c14b:	0f b6 85 90 00 00 00 	movzx  eax,BYTE PTR [rbp+0x90]
  24c152:	03 5d 14             	add    ebx,DWORD PTR [rbp+0x14]
  24c155:	89 45 38             	mov    DWORD PTR [rbp+0x38],eax
  24c158:	49 8d 86 90 04 00 00 	lea    rax,[r14+0x490]
  24c15f:	48 89 45 40          	mov    QWORD PTR [rbp+0x40],rax
  24c163:	49 8d 85 28 02 00 00 	lea    rax,[r13+0x228]
  24c16a:	48 89 45 48          	mov    QWORD PTR [rbp+0x48],rax
  24c16e:	4c 89 e8             	mov    rax,r13
  24c171:	4d 89 f5             	mov    r13,r14
  24c174:	49 89 c6             	mov    r14,rax
  24c177:	31 f6                	xor    esi,esi
  24c179:	ba 30 06 00 00       	mov    edx,0x630
  24c17e:	4c 89 ef             	mov    rdi,r13
  24c181:	e8 00 00 00 00       	call   24c186 <_nv011665rm+0x5c6>	24c182: R_X86_64_PC32	_nv044122rm-0x4
  24c186:	31 f6                	xor    esi,esi
  24c188:	ba 18 00 00 00       	mov    edx,0x18
  24c18d:	48 8d bd a0 00 00 00 	lea    rdi,[rbp+0xa0]
  24c194:	e8 00 00 00 00       	call   24c199 <_nv011665rm+0x5d9>	24c195: R_X86_64_PC32	_nv044122rm-0x4
  24c199:	31 c9                	xor    ecx,ecx
  24c19b:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24c19e: R_X86_64_32S	.rodata+0x22011db
  24c1a2:	89 da                	mov    edx,ebx
  24c1a4:	48 8d b5 a0 00 00 00 	lea    rsi,[rbp+0xa0]
  24c1ab:	4c 89 ff             	mov    rdi,r15
  24c1ae:	e8 00 00 00 00       	call   24c1b3 <_nv011665rm+0x5f3>	24c1af: R_X86_64_PC32	_nv050460rm-0x4
  24c1b3:	85 c0                	test   eax,eax
  24c1b5:	0f 85 a6 0a 00 00    	jne    24cc61 <_nv011665rm+0x10a1>
  24c1bb:	8b 85 a0 00 00 00    	mov    eax,DWORD PTR [rbp+0xa0]
  24c1c1:	83 e0 0f             	and    eax,0xf
  24c1c4:	0f 84 af 00 00 00    	je     24c279 <_nv011665rm+0x6b9>
  24c1ca:	83 f8 01             	cmp    eax,0x1
  24c1cd:	0f 84 00 0a 00 00    	je     24cbd3 <_nv011665rm+0x1013>
  24c1d3:	83 f8 02             	cmp    eax,0x2
  24c1d6:	0f 85 c4 09 00 00    	jne    24cba0 <_nv011665rm+0xfe0>
  24c1dc:	8b 85 b0 00 00 00    	mov    eax,DWORD PTR [rbp+0xb0]
  24c1e2:	41 89 85 2a 05 00 00 	mov    DWORD PTR [r13+0x52a],eax
  24c1e9:	0f b6 85 b4 00 00 00 	movzx  eax,BYTE PTR [rbp+0xb4]
  24c1f0:	83 e0 01             	and    eax,0x1
  24c1f3:	41 88 85 20 05 00 00 	mov    BYTE PTR [r13+0x520],al
  24c1fa:	84 c0                	test   al,al
  24c1fc:	0f 84 44 0a 00 00    	je     24cc46 <_nv011665rm+0x1086>
  24c202:	8b 85 a8 00 00 00    	mov    eax,DWORD PTR [rbp+0xa8]
  24c208:	41 89 85 24 05 00 00 	mov    DWORD PTR [r13+0x524],eax
  24c20f:	8b 85 ac 00 00 00    	mov    eax,DWORD PTR [rbp+0xac]
  24c215:	66 41 89 85 22 05 00 00 	mov    WORD PTR [r13+0x522],ax
  24c21d:	c1 e8 10             	shr    eax,0x10
  24c220:	66 41 89 85 28 05 00 00 	mov    WORD PTR [r13+0x528],ax
  24c228:	b8 02 00 00 00       	mov    eax,0x2
  24c22d:	48 8b 75 18          	mov    rsi,QWORD PTR [rbp+0x18]
  24c231:	48 8b 55 40          	mov    rdx,QWORD PTR [rbp+0x40]
  24c235:	41 88 85 90 04 00 00 	mov    BYTE PTR [r13+0x490],al
  24c23c:	8b 85 a4 00 00 00    	mov    eax,DWORD PTR [rbp+0xa4]
  24c242:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24c246:	41 88 85 b0 04 00 00 	mov    BYTE PTR [r13+0x4b0],al
  24c24d:	e8 00 00 00 00       	call   24c252 <_nv011665rm+0x692>	24c24e: R_X86_64_PC32	_nv043166rm-0x4
  24c252:	48 89 c6             	mov    rsi,rax
  24c255:	48 85 c0             	test   rax,rax
  24c258:	0f 84 b5 09 00 00    	je     24cc13 <_nv011665rm+0x1053>
  24c25e:	49 8b 86 58 02 00 00 	mov    rax,QWORD PTR [r14+0x258]
  24c265:	48 8b 7d 48          	mov    rdi,QWORD PTR [rbp+0x48]
  24c269:	44 89 e2             	mov    edx,r12d
  24c26c:	e8 00 00 00 00       	call   24c271 <_nv011665rm+0x6b1>	24c26d: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  24c271:	85 c0                	test   eax,eax
  24c273:	0f 85 43 0a 00 00    	jne    24ccbc <_nv011665rm+0x10fc>
  24c279:	41 83 c4 01          	add    r12d,0x1
  24c27d:	03 5d 38             	add    ebx,DWORD PTR [rbp+0x38]
  24c280:	44 38 65 28          	cmp    BYTE PTR [rbp+0x28],r12b
  24c284:	0f 87 ed fe ff ff    	ja     24c177 <_nv011665rm+0x5b7>
  24c28a:	4d 87 ee             	xchg   r14,r13
  24c28d:	80 bd 98 00 00 00 0c 	cmp    BYTE PTR [rbp+0x98],0xc
  24c294:	0f 86 e1 0a 00 00    	jbe    24cd7b <_nv011665rm+0x11bb>
  24c29a:	8b 85 9c 00 00 00    	mov    eax,DWORD PTR [rbp+0x9c]
  24c2a0:	88 45 38             	mov    BYTE PTR [rbp+0x38],al
  24c2a3:	84 c0                	test   al,al
  24c2a5:	0f 84 56 01 00 00    	je     24c401 <_nv011665rm+0x841>
  24c2ab:	0f b6 85 90 00 00 00 	movzx  eax,BYTE PTR [rbp+0x90]
  24c2b2:	0f b6 9d 94 00 00 00 	movzx  ebx,BYTE PTR [rbp+0x94]
  24c2b9:	4d 89 ef             	mov    r15,r13
  24c2bc:	45 31 e4             	xor    r12d,r12d
  24c2bf:	0f b6 55 30          	movzx  edx,BYTE PTR [rbp+0x30]
  24c2c3:	0f af d8             	imul   ebx,eax
  24c2c6:	0f b6 45 50          	movzx  eax,BYTE PTR [rbp+0x50]
  24c2ca:	0f af c2             	imul   eax,edx
  24c2cd:	01 c3                	add    ebx,eax
  24c2cf:	0f b6 45 3c          	movzx  eax,BYTE PTR [rbp+0x3c]
  24c2d3:	01 d8                	add    eax,ebx
  24c2d5:	8b 5d 14             	mov    ebx,DWORD PTR [rbp+0x14]
  24c2d8:	01 c3                	add    ebx,eax
  24c2da:	0f b6 85 98 00 00 00 	movzx  eax,BYTE PTR [rbp+0x98]
  24c2e1:	89 45 14             	mov    DWORD PTR [rbp+0x14],eax
  24c2e4:	49 8d 86 c0 05 00 00 	lea    rax,[r14+0x5c0]
  24c2eb:	48 89 45 28          	mov    QWORD PTR [rbp+0x28],rax
  24c2ef:	49 8d 85 80 04 00 00 	lea    rax,[r13+0x480]
  24c2f6:	4c 8b 6d 08          	mov    r13,QWORD PTR [rbp+0x8]
  24c2fa:	48 89 45 30          	mov    QWORD PTR [rbp+0x30],rax
  24c2fe:	31 f6                	xor    esi,esi
  24c300:	ba 30 06 00 00       	mov    edx,0x630
  24c305:	4c 89 f7             	mov    rdi,r14
  24c308:	e8 00 00 00 00       	call   24c30d <_nv011665rm+0x74d>	24c309: R_X86_64_PC32	_nv044122rm-0x4
  24c30d:	31 f6                	xor    esi,esi
  24c30f:	ba 18 00 00 00       	mov    edx,0x18
  24c314:	48 8d bd b8 00 00 00 	lea    rdi,[rbp+0xb8]
  24c31b:	e8 00 00 00 00       	call   24c320 <_nv011665rm+0x760>	24c31c: R_X86_64_PC32	_nv044122rm-0x4
  24c320:	31 c9                	xor    ecx,ecx
  24c322:	49 c7 c0 00 00 00 00 	mov    r8,0x0	24c325: R_X86_64_32S	.rodata+0x2201237
  24c329:	89 da                	mov    edx,ebx
  24c32b:	48 8d b5 b8 00 00 00 	lea    rsi,[rbp+0xb8]
  24c332:	4c 89 ef             	mov    rdi,r13
  24c335:	e8 00 00 00 00       	call   24c33a <_nv011665rm+0x77a>	24c336: R_X86_64_PC32	_nv050460rm-0x4
  24c33a:	85 c0                	test   eax,eax
  24c33c:	0f 85 e9 09 00 00    	jne    24cd2b <_nv011665rm+0x116b>
  24c342:	8b 85 b8 00 00 00    	mov    eax,DWORD PTR [rbp+0xb8]
  24c348:	89 c2                	mov    edx,eax
  24c34a:	83 e2 07             	and    edx,0x7
  24c34d:	0f 84 9d 00 00 00    	je     24c3f0 <_nv011665rm+0x830>
  24c353:	83 fa 01             	cmp    edx,0x1
  24c356:	0f 85 4f 0a 00 00    	jne    24cdab <_nv011665rm+0x11eb>
  24c35c:	8b 95 c8 00 00 00    	mov    edx,DWORD PTR [rbp+0xc8]
  24c362:	41 89 96 28 06 00 00 	mov    DWORD PTR [r14+0x628],edx
  24c369:	0f b7 95 cc 00 00 00 	movzx  edx,WORD PTR [rbp+0xcc]
  24c370:	66 41 89 96 2c 06 00 00 	mov    WORD PTR [r14+0x62c],dx
  24c378:	8b 95 bc 00 00 00    	mov    edx,DWORD PTR [rbp+0xbc]
  24c37e:	a8 08                	test   al,0x8
  24c380:	0f 85 61 09 00 00    	jne    24cce7 <_nv011665rm+0x1127>
  24c386:	41 c6 86 18 06 00 00 00 	mov    BYTE PTR [r14+0x618],0x0
  24c38e:	41 88 96 19 06 00 00 	mov    BYTE PTR [r14+0x619],dl
  24c395:	48 8b 75 18          	mov    rsi,QWORD PTR [rbp+0x18]
  24c399:	48 8b 55 28          	mov    rdx,QWORD PTR [rbp+0x28]
  24c39d:	41 c6 86 c0 05 00 00 00 	mov    BYTE PTR [r14+0x5c0],0x0
  24c3a5:	8b 85 c0 00 00 00    	mov    eax,DWORD PTR [rbp+0xc0]
  24c3ab:	48 8b 7d 20          	mov    rdi,QWORD PTR [rbp+0x20]
  24c3af:	41 88 86 1a 06 00 00 	mov    BYTE PTR [r14+0x61a],al
  24c3b6:	8b 85 c4 00 00 00    	mov    eax,DWORD PTR [rbp+0xc4]
  24c3bc:	66 41 89 86 1c 06 00 00 	mov    WORD PTR [r14+0x61c],ax
  24c3c4:	e8 00 00 00 00       	call   24c3c9 <_nv011665rm+0x809>	24c3c5: R_X86_64_PC32	_nv043169rm-0x4
  24c3c9:	48 89 c6             	mov    rsi,rax
  24c3cc:	48 85 c0             	test   rax,rax
  24c3cf:	0f 84 26 09 00 00    	je     24ccfb <_nv011665rm+0x113b>
  24c3d5:	49 8b 87 b0 04 00 00 	mov    rax,QWORD PTR [r15+0x4b0]
  24c3dc:	48 8b 7d 30          	mov    rdi,QWORD PTR [rbp+0x30]
  24c3e0:	44 89 e2             	mov    edx,r12d
  24c3e3:	e8 00 00 00 00       	call   24c3e8 <_nv011665rm+0x828>	24c3e4: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  24c3e8:	85 c0                	test   eax,eax
  24c3ea:	0f 85 63 09 00 00    	jne    24cd53 <_nv011665rm+0x1193>
  24c3f0:	41 83 c4 01          	add    r12d,0x1
  24c3f4:	03 5d 14             	add    ebx,DWORD PTR [rbp+0x14]
  24c3f7:	44 38 65 38          	cmp    BYTE PTR [rbp+0x38],r12b
  24c3fb:	0f 87 fd fe ff ff    	ja     24c2fe <_nv011665rm+0x73e>
  24c401:	45 31 ff             	xor    r15d,r15d
  24c404:	e9 25 fc ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c409:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  24c410:	83 f8 08             	cmp    eax,0x8
  24c413:	0f 84 d7 04 00 00    	je     24c8f0 <_nv011665rm+0xd30>
  24c419:	0f 86 d1 00 00 00    	jbe    24c4f0 <_nv011665rm+0x930>
  24c41f:	83 f8 09             	cmp    eax,0x9
  24c422:	0f 85 88 01 00 00    	jne    24c5b0 <_nv011665rm+0x9f0>
  24c428:	8b 95 d4 00 00 00    	mov    edx,DWORD PTR [rbp+0xd4]
  24c42e:	8b 8d 0c 01 00 00    	mov    ecx,DWORD PTR [rbp+0x10c]
  24c434:	89 d0                	mov    eax,edx
  24c436:	41 88 95 28 03 00 00 	mov    BYTE PTR [r13+0x328],dl
  24c43d:	c1 e8 05             	shr    eax,0x5
  24c440:	41 80 a5 28 03 00 00 01 	and    BYTE PTR [r13+0x328],0x1
  24c448:	83 e0 01             	and    eax,0x1
  24c44b:	41 88 85 20 03 00 00 	mov    BYTE PTR [r13+0x320],al
  24c452:	8b 85 10 01 00 00    	mov    eax,DWORD PTR [rbp+0x110]
  24c458:	41 89 85 24 03 00 00 	mov    DWORD PTR [r13+0x324],eax
  24c45f:	89 c8                	mov    eax,ecx
  24c461:	c1 e8 10             	shr    eax,0x10
  24c464:	83 e0 03             	and    eax,0x3
  24c467:	0f 84 e3 05 00 00    	je     24ca50 <_nv011665rm+0xe90>
  24c46d:	83 f8 01             	cmp    eax,0x1
  24c470:	75 1e                	jne    24c490 <_nv011665rm+0x8d0>
  24c472:	89 c8                	mov    eax,ecx
  24c474:	41 c6 85 2a 03 00 00 01 	mov    BYTE PTR [r13+0x32a],0x1
  24c47c:	c1 e8 12             	shr    eax,0x12
  24c47f:	41 88 85 2b 03 00 00 	mov    BYTE PTR [r13+0x32b],al
  24c486:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  24c490:	8b 85 04 01 00 00    	mov    eax,DWORD PTR [rbp+0x104]
  24c496:	66 41 89 8d 4c 03 00 00 	mov    WORD PTR [r13+0x34c],cx
  24c49e:	41 89 85 40 03 00 00 	mov    DWORD PTR [r13+0x340],eax
  24c4a5:	8b 85 08 01 00 00    	mov    eax,DWORD PTR [rbp+0x108]
  24c4ab:	0f b6 d0             	movzx  edx,al
  24c4ae:	66 41 89 95 44 03 00 00 	mov    WORD PTR [r13+0x344],dx
  24c4b6:	0f b6 d4             	movzx  edx,ah
  24c4b9:	66 41 89 95 46 03 00 00 	mov    WORD PTR [r13+0x346],dx
  24c4c1:	89 c2                	mov    edx,eax
  24c4c3:	c1 e8 18             	shr    eax,0x18
  24c4c6:	c1 ea 10             	shr    edx,0x10
  24c4c9:	66 41 89 85 4a 03 00 00 	mov    WORD PTR [r13+0x34a],ax
  24c4d1:	b8 14 00 00 00       	mov    eax,0x14
  24c4d6:	66 81 e2 ff 00       	and    dx,0xff
  24c4db:	66 41 89 95 48 03 00 00 	mov    WORD PTR [r13+0x348],dx
  24c4e3:	e9 c8 fa ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24c4e8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24c4f0:	83 f8 06             	cmp    eax,0x6
  24c4f3:	0f 84 47 03 00 00    	je     24c840 <_nv011665rm+0xc80>
  24c4f9:	83 f8 07             	cmp    eax,0x7
  24c4fc:	0f 85 ae 00 00 00    	jne    24c5b0 <_nv011665rm+0x9f0>
  24c502:	8b 85 04 01 00 00    	mov    eax,DWORD PTR [rbp+0x104]
  24c508:	49 8d bd 40 03 00 00 	lea    rdi,[r13+0x340]
  24c50f:	31 f6                	xor    esi,esi
  24c511:	48 89 7d 48          	mov    QWORD PTR [rbp+0x48],rdi
  24c515:	0f b6 d0             	movzx  edx,al
  24c518:	66 41 89 95 30 03 00 00 	mov    WORD PTR [r13+0x330],dx
  24c520:	0f b6 d4             	movzx  edx,ah
  24c523:	66 41 89 95 32 03 00 00 	mov    WORD PTR [r13+0x332],dx
  24c52b:	89 c2                	mov    edx,eax
  24c52d:	c1 e8 18             	shr    eax,0x18
  24c530:	66 41 89 85 36 03 00 00 	mov    WORD PTR [r13+0x336],ax
  24c538:	8b 85 0c 01 00 00    	mov    eax,DWORD PTR [rbp+0x10c]
  24c53e:	c1 ea 10             	shr    edx,0x10
  24c541:	66 81 e2 ff 00       	and    dx,0xff
  24c546:	41 88 85 38 03 00 00 	mov    BYTE PTR [r13+0x338],al
  24c54d:	41 80 a5 38 03 00 00 01 	and    BYTE PTR [r13+0x338],0x1
  24c555:	66 41 89 95 34 03 00 00 	mov    WORD PTR [r13+0x334],dx
  24c55d:	e8 00 00 00 00       	call   24c562 <_nv011665rm+0x9a2>	24c55e: R_X86_64_PC32	_nv015929rm-0x4
  24c562:	48 8b 7d 48          	mov    rdi,QWORD PTR [rbp+0x48]
  24c566:	85 c0                	test   eax,eax
  24c568:	0f 85 6c 05 00 00    	jne    24cada <_nv011665rm+0xf1a>
  24c56e:	8b b5 08 01 00 00    	mov    esi,DWORD PTR [rbp+0x108]
  24c574:	e8 00 00 00 00       	call   24c579 <_nv011665rm+0x9b9>	24c575: R_X86_64_PC32	_nv015937rm-0x4
  24c579:	b8 12 00 00 00       	mov    eax,0x12
  24c57e:	e9 2d fa ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24c583:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24c588:	3c 03                	cmp    al,0x3
  24c58a:	0f 85 a0 00 00 00    	jne    24c630 <_nv011665rm+0xa70>
  24c590:	c1 ea 06             	shr    edx,0x6
  24c593:	41 c6 85 45 02 00 00 03 	mov    BYTE PTR [r13+0x245],0x3
  24c59b:	41 88 95 46 02 00 00 	mov    BYTE PTR [r13+0x246],dl
  24c5a2:	e9 21 fb ff ff       	jmp    24c0c8 <_nv011665rm+0x508>
  24c5a7:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  24c5b0:	ba 40 00 00 00       	mov    edx,0x40
  24c5b5:	be 00 10 79 28       	mov    esi,0x28791000
  24c5ba:	31 c0                	xor    eax,eax
  24c5bc:	4d 89 ee             	mov    r14,r13
  24c5bf:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c5c4:	41 bf 40 00 00 00    	mov    r15d,0x40
  24c5ca:	e8 00 00 00 00       	call   24c5cf <_nv011665rm+0xa0f>	24c5cb: R_X86_64_PC32	_nv039914rm-0x4
  24c5cf:	be 79 28 00 00       	mov    esi,0x2879
  24c5d4:	bf 40 00 00 00       	mov    edi,0x40
  24c5d9:	e8 00 00 00 00       	call   24c5de <_nv011665rm+0xa1e>	24c5da: R_X86_64_PC32	_nv039092rm-0x4
  24c5de:	e9 4b fa ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c5e3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24c5e8:	49 8d 7d 46          	lea    rdi,[r13+0x46]
  24c5ec:	ba 06 00 00 00       	mov    edx,0x6
  24c5f1:	31 f6                	xor    esi,esi
  24c5f3:	e8 00 00 00 00       	call   24c5f8 <_nv011665rm+0xa38>	24c5f4: R_X86_64_PC32	_nv044122rm-0x4
  24c5f8:	0f b6 85 d0 00 00 00 	movzx  eax,BYTE PTR [rbp+0xd0]
  24c5ff:	e9 51 f9 ff ff       	jmp    24bf55 <_nv011665rm+0x395>
  24c604:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24c608:	48 c7 85 80 00 00 00 00 00 00 00 	mov    QWORD PTR [rbp+0x80],0x0	24c60f: R_X86_64_32S	.rodata+0x220120c
  24c613:	e9 5a f7 ff ff       	jmp    24bd72 <_nv011665rm+0x1b2>
  24c618:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24c620:	41 bf 51 00 00 00    	mov    r15d,0x51
  24c626:	e9 03 fa ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c62b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24c630:	ba 40 00 00 00       	mov    edx,0x40
  24c635:	be 00 10 b8 28       	mov    esi,0x28b81000
  24c63a:	31 c0                	xor    eax,eax
  24c63c:	4d 89 ee             	mov    r14,r13
  24c63f:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c644:	41 bf 40 00 00 00    	mov    r15d,0x40
  24c64a:	e8 00 00 00 00       	call   24c64f <_nv011665rm+0xa8f>	24c64b: R_X86_64_PC32	_nv039914rm-0x4
  24c64f:	be b8 28 00 00       	mov    esi,0x28b8
  24c654:	bf 40 00 00 00       	mov    edi,0x40
  24c659:	e8 00 00 00 00       	call   24c65e <_nv011665rm+0xa9e>	24c65a: R_X86_64_PC32	_nv039092rm-0x4
  24c65e:	e9 cb f9 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c663:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24c668:	ba 40 00 00 00       	mov    edx,0x40
  24c66d:	be 00 10 a5 26       	mov    esi,0x26a51000
  24c672:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c677:	31 c0                	xor    eax,eax
  24c679:	e8 00 00 00 00       	call   24c67e <_nv011665rm+0xabe>	24c67a: R_X86_64_PC32	_nv039914rm-0x4
  24c67e:	be a5 26 00 00       	mov    esi,0x26a5
  24c683:	bf 40 00 00 00       	mov    edi,0x40
  24c688:	41 bf 40 00 00 00    	mov    r15d,0x40
  24c68e:	e8 00 00 00 00       	call   24c693 <_nv011665rm+0xad3>	24c68f: R_X86_64_PC32	_nv039092rm-0x4
  24c693:	e9 96 f9 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c698:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24c6a0:	8b b5 60 01 00 00    	mov    esi,DWORD PTR [rbp+0x160]
  24c6a6:	e8 00 00 00 00       	call   24c6ab <_nv011665rm+0xaeb>	24c6a7: R_X86_64_PC32	_nv015937rm-0x4
  24c6ab:	e9 4c f7 ff ff       	jmp    24bdfc <_nv011665rm+0x23c>
  24c6b0:	ba 40 00 00 00       	mov    edx,0x40
  24c6b5:	be 00 10 c1 28       	mov    esi,0x28c11000
  24c6ba:	31 c0                	xor    eax,eax
  24c6bc:	4d 89 ee             	mov    r14,r13
  24c6bf:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c6c4:	41 bf 40 00 00 00    	mov    r15d,0x40
  24c6ca:	e8 00 00 00 00       	call   24c6cf <_nv011665rm+0xb0f>	24c6cb: R_X86_64_PC32	_nv039914rm-0x4
  24c6cf:	be c1 28 00 00       	mov    esi,0x28c1
  24c6d4:	bf 40 00 00 00       	mov    edi,0x40
  24c6d9:	e8 00 00 00 00       	call   24c6de <_nv011665rm+0xb1e>	24c6da: R_X86_64_PC32	_nv039092rm-0x4
  24c6de:	e9 4b f9 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c6e3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24c6e8:	41 89 c7             	mov    r15d,eax
  24c6eb:	89 c2                	mov    edx,eax
  24c6ed:	be 00 10 19 27       	mov    esi,0x27191000
  24c6f2:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c6f7:	31 c0                	xor    eax,eax
  24c6f9:	4d 89 ee             	mov    r14,r13
  24c6fc:	e8 00 00 00 00       	call   24c701 <_nv011665rm+0xb41>	24c6fd: R_X86_64_PC32	_nv039914rm-0x4
  24c701:	be 19 27 00 00       	mov    esi,0x2719
  24c706:	44 89 ff             	mov    edi,r15d
  24c709:	e8 00 00 00 00       	call   24c70e <_nv011665rm+0xb4e>	24c70a: R_X86_64_PC32	_nv039092rm-0x4
  24c70e:	e9 1b f9 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c713:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24c718:	41 c6 85 45 02 00 00 00 	mov    BYTE PTR [r13+0x245],0x0
  24c720:	e9 a3 f9 ff ff       	jmp    24c0c8 <_nv011665rm+0x508>
  24c725:	0f 1f 00             	nop    DWORD PTR [rax]
  24c728:	c1 ea 06             	shr    edx,0x6
  24c72b:	41 c6 85 45 02 00 00 02 	mov    BYTE PTR [r13+0x245],0x2
  24c733:	41 88 95 46 02 00 00 	mov    BYTE PTR [r13+0x246],dl
  24c73a:	e9 89 f9 ff ff       	jmp    24c0c8 <_nv011665rm+0x508>
  24c73f:	90                   	nop
  24c740:	89 c2                	mov    edx,eax
  24c742:	be 00 10 97 26       	mov    esi,0x26971000
  24c747:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c74c:	31 c0                	xor    eax,eax
  24c74e:	e8 00 00 00 00       	call   24c753 <_nv011665rm+0xb93>	24c74f: R_X86_64_PC32	_nv039914rm-0x4
  24c753:	be 97 26 00 00       	mov    esi,0x2697
  24c758:	44 89 ff             	mov    edi,r15d
  24c75b:	e8 00 00 00 00       	call   24c760 <_nv011665rm+0xba0>	24c75c: R_X86_64_PC32	_nv039092rm-0x4
  24c760:	e9 c9 f8 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c765:	0f 1f 00             	nop    DWORD PTR [rax]
  24c768:	0f b7 85 04 01 00 00 	movzx  eax,WORD PTR [rbp+0x104]
  24c76f:	8b 95 04 01 00 00    	mov    edx,DWORD PTR [rbp+0x104]
  24c775:	8b 8d 08 01 00 00    	mov    ecx,DWORD PTR [rbp+0x108]
  24c77b:	66 41 89 85 90 03 00 00 	mov    WORD PTR [r13+0x390],ax
  24c783:	8b 85 0c 01 00 00    	mov    eax,DWORD PTR [rbp+0x10c]
  24c789:	a8 02                	test   al,0x2
  24c78b:	41 0f 95 85 92 03 00 00 	setne  BYTE PTR [r13+0x392]
  24c793:	0f 85 cf 02 00 00    	jne    24ca68 <_nv011665rm+0xea8>
  24c799:	41 89 8d 94 03 00 00 	mov    DWORD PTR [r13+0x394],ecx
  24c7a0:	83 e0 01             	and    eax,0x1
  24c7a3:	41 88 85 c6 03 00 00 	mov    BYTE PTR [r13+0x3c6],al
  24c7aa:	84 c0                	test   al,al
  24c7ac:	0f 84 de 03 00 00    	je     24cb90 <_nv011665rm+0xfd0>
  24c7b2:	8b 85 24 01 00 00    	mov    eax,DWORD PTR [rbp+0x124]
  24c7b8:	41 89 85 c8 03 00 00 	mov    DWORD PTR [r13+0x3c8],eax
  24c7bf:	48 b8 ff 00 00 00 00 00 ff 00 	movabs rax,0xff0000000000ff
  24c7c9:	49 23 85 c0 03 00 00 	and    rax,QWORD PTR [r13+0x3c0]
  24c7d0:	0f 84 a2 03 00 00    	je     24cb78 <_nv011665rm+0xfb8>
  24c7d6:	89 d0                	mov    eax,edx
  24c7d8:	c1 ea 18             	shr    edx,0x18
  24c7db:	c1 e8 10             	shr    eax,0x10
  24c7de:	66 41 89 95 c4 03 00 00 	mov    WORD PTR [r13+0x3c4],dx
  24c7e6:	66 25 ff 00          	and    ax,0xff
  24c7ea:	66 41 89 85 c2 03 00 00 	mov    WORD PTR [r13+0x3c2],ax
  24c7f2:	48 8b 85 10 01 00 00 	mov    rax,QWORD PTR [rbp+0x110]
  24c7f9:	49 89 85 98 03 00 00 	mov    QWORD PTR [r13+0x398],rax
  24c800:	48 8b 85 18 01 00 00 	mov    rax,QWORD PTR [rbp+0x118]
  24c807:	49 89 85 a0 03 00 00 	mov    QWORD PTR [r13+0x3a0],rax
  24c80e:	8b 85 20 01 00 00    	mov    eax,DWORD PTR [rbp+0x120]
  24c814:	41 89 85 a8 03 00 00 	mov    DWORD PTR [r13+0x3a8],eax
  24c81b:	31 c0                	xor    eax,eax
  24c81d:	80 bd 8f 00 00 00 4c 	cmp    BYTE PTR [rbp+0x8f],0x4c
  24c824:	0f 86 86 f7 ff ff    	jbe    24bfb0 <_nv011665rm+0x3f0>
  24c82a:	48 8b 95 28 01 00 00 	mov    rdx,QWORD PTR [rbp+0x128]
  24c831:	49 89 95 ac 03 00 00 	mov    QWORD PTR [r13+0x3ac],rdx
  24c838:	e9 73 f7 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24c83d:	0f 1f 00             	nop    DWORD PTR [rax]
  24c840:	8b 85 04 01 00 00    	mov    eax,DWORD PTR [rbp+0x104]
  24c846:	b9 ff 00 00 00       	mov    ecx,0xff
  24c84b:	0f b6 d0             	movzx  edx,al
  24c84e:	66 41 89 95 30 03 00 00 	mov    WORD PTR [r13+0x330],dx
  24c856:	0f b6 d4             	movzx  edx,ah
  24c859:	66 41 89 95 32 03 00 00 	mov    WORD PTR [r13+0x332],dx
  24c861:	89 c2                	mov    edx,eax
  24c863:	c1 ea 10             	shr    edx,0x10
  24c866:	83 e2 01             	and    edx,0x1
  24c869:	41 88 95 34 03 00 00 	mov    BYTE PTR [r13+0x334],dl
  24c870:	89 c2                	mov    edx,eax
  24c872:	c1 ea 11             	shr    edx,0x11
  24c875:	83 e2 01             	and    edx,0x1
  24c878:	41 88 95 36 03 00 00 	mov    BYTE PTR [r13+0x336],dl
  24c87f:	89 c2                	mov    edx,eax
  24c881:	c1 ea 13             	shr    edx,0x13
  24c884:	a9 00 00 04 00       	test   eax,0x40000
  24c889:	0f b6 d2             	movzx  edx,dl
  24c88c:	0f 44 d1             	cmove  edx,ecx
  24c88f:	c1 e8 1b             	shr    eax,0x1b
  24c892:	83 e0 03             	and    eax,0x3
  24c895:	66 41 89 95 38 03 00 00 	mov    WORD PTR [r13+0x338],dx
  24c89d:	83 f8 01             	cmp    eax,0x1
  24c8a0:	0f 84 22 02 00 00    	je     24cac8 <_nv011665rm+0xf08>
  24c8a6:	3c 02                	cmp    al,0x2
  24c8a8:	0f 84 ea 01 00 00    	je     24ca98 <_nv011665rm+0xed8>
  24c8ae:	84 c0                	test   al,al
  24c8b0:	0f 84 fa 01 00 00    	je     24cab0 <_nv011665rm+0xef0>
  24c8b6:	ba 40 00 00 00       	mov    edx,0x40
  24c8bb:	be 00 10 27 28       	mov    esi,0x28271000
  24c8c0:	31 c0                	xor    eax,eax
  24c8c2:	4d 89 ee             	mov    r14,r13
  24c8c5:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24c8ca:	41 bf 40 00 00 00    	mov    r15d,0x40
  24c8d0:	e8 00 00 00 00       	call   24c8d5 <_nv011665rm+0xd15>	24c8d1: R_X86_64_PC32	_nv039914rm-0x4
  24c8d5:	be 27 28 00 00       	mov    esi,0x2827
  24c8da:	bf 40 00 00 00       	mov    edi,0x40
  24c8df:	e8 00 00 00 00       	call   24c8e4 <_nv011665rm+0xd24>	24c8e0: R_X86_64_PC32	_nv039092rm-0x4
  24c8e4:	e9 45 f7 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24c8e9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  24c8f0:	48 8b 7d 40          	mov    rdi,QWORD PTR [rbp+0x40]
  24c8f4:	31 f6                	xor    esi,esi
  24c8f6:	e8 00 00 00 00       	call   24c8fb <_nv011665rm+0xd3b>	24c8f7: R_X86_64_PC32	_nv015929rm-0x4
  24c8fb:	85 c0                	test   eax,eax
  24c8fd:	0f 85 e5 02 00 00    	jne    24cbe8 <_nv011665rm+0x1028>
  24c903:	8b b5 04 01 00 00    	mov    esi,DWORD PTR [rbp+0x104]
  24c909:	48 8b 7d 40          	mov    rdi,QWORD PTR [rbp+0x40]
  24c90d:	e8 00 00 00 00       	call   24c912 <_nv011665rm+0xd52>	24c90e: R_X86_64_PC32	_nv015937rm-0x4
  24c912:	b8 13 00 00 00       	mov    eax,0x13
  24c917:	e9 94 f6 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24c91c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24c920:	8b 95 08 01 00 00    	mov    edx,DWORD PTR [rbp+0x108]
  24c926:	8b 85 04 01 00 00    	mov    eax,DWORD PTR [rbp+0x104]
  24c92c:	89 d1                	mov    ecx,edx
  24c92e:	41 88 85 20 03 00 00 	mov    BYTE PTR [r13+0x320],al
  24c935:	b8 04 00 00 00       	mov    eax,0x4
  24c93a:	83 e1 01             	and    ecx,0x1
  24c93d:	41 88 8d 22 03 00 00 	mov    BYTE PTR [r13+0x322],cl
  24c944:	84 c9                	test   cl,cl
  24c946:	0f 84 64 f6 ff ff    	je     24bfb0 <_nv011665rm+0x3f0>
  24c94c:	89 d1                	mov    ecx,edx
  24c94e:	c1 ea 09             	shr    edx,0x9
  24c951:	d1 e9                	shr    ecx,1
  24c953:	66 41 89 95 24 03 00 00 	mov    WORD PTR [r13+0x324],dx
  24c95b:	41 88 8d 21 03 00 00 	mov    BYTE PTR [r13+0x321],cl
  24c962:	e9 49 f6 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24c967:	66 0f 1f 84 00 00 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
  24c970:	8b 85 04 01 00 00    	mov    eax,DWORD PTR [rbp+0x104]
  24c976:	0f b6 d0             	movzx  edx,al
  24c979:	66 41 89 95 20 03 00 00 	mov    WORD PTR [r13+0x320],dx
  24c981:	89 c2                	mov    edx,eax
  24c983:	66 c1 ea 08          	shr    dx,0x8
  24c987:	66 41 89 95 22 03 00 00 	mov    WORD PTR [r13+0x322],dx
  24c98f:	8b 95 08 01 00 00    	mov    edx,DWORD PTR [rbp+0x108]
  24c995:	89 d1                	mov    ecx,edx
  24c997:	83 e1 01             	and    ecx,0x1
  24c99a:	41 88 8d 4e 03 00 00 	mov    BYTE PTR [r13+0x34e],cl
  24c9a1:	84 c9                	test   cl,cl
  24c9a3:	0f 85 cf 00 00 00    	jne    24ca78 <_nv011665rm+0xeb8>
  24c9a9:	41 c7 85 50 03 00 00 00 10 00 10 	mov    DWORD PTR [r13+0x350],0x10001000
  24c9b4:	48 ba ff 00 00 00 00 00 ff 00 	movabs rdx,0xff0000000000ff
  24c9be:	49 23 95 48 03 00 00 	and    rdx,QWORD PTR [r13+0x348]
  24c9c5:	0f 84 95 01 00 00    	je     24cb60 <_nv011665rm+0xfa0>
  24c9cb:	89 c2                	mov    edx,eax
  24c9cd:	c1 e8 18             	shr    eax,0x18
  24c9d0:	c1 ea 10             	shr    edx,0x10
  24c9d3:	66 41 89 85 4c 03 00 00 	mov    WORD PTR [r13+0x34c],ax
  24c9db:	b8 1c 00 00 00       	mov    eax,0x1c
  24c9e0:	66 81 e2 ff 00       	and    dx,0xff
  24c9e5:	66 41 89 95 4a 03 00 00 	mov    WORD PTR [r13+0x34a],dx
  24c9ed:	e9 be f5 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24c9f2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24c9f8:	89 c2                	mov    edx,eax
  24c9fa:	be 00 10 ab 26       	mov    esi,0x26ab1000
  24c9ff:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24ca04:	31 c0                	xor    eax,eax
  24ca06:	e8 00 00 00 00       	call   24ca0b <_nv011665rm+0xe4b>	24ca07: R_X86_64_PC32	_nv039914rm-0x4
  24ca0b:	be ab 26 00 00       	mov    esi,0x26ab
  24ca10:	44 89 ff             	mov    edi,r15d
  24ca13:	e8 00 00 00 00       	call   24ca18 <_nv011665rm+0xe58>	24ca14: R_X86_64_PC32	_nv039092rm-0x4
  24ca18:	e9 11 f6 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24ca1d:	0f 1f 00             	nop    DWORD PTR [rax]
  24ca20:	41 89 c7             	mov    r15d,eax
  24ca23:	89 c2                	mov    edx,eax
  24ca25:	be 00 10 c7 28       	mov    esi,0x28c71000
  24ca2a:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24ca2f:	31 c0                	xor    eax,eax
  24ca31:	4d 89 ee             	mov    r14,r13
  24ca34:	e8 00 00 00 00       	call   24ca39 <_nv011665rm+0xe79>	24ca35: R_X86_64_PC32	_nv039914rm-0x4
  24ca39:	be c7 28 00 00       	mov    esi,0x28c7
  24ca3e:	44 89 ff             	mov    edi,r15d
  24ca41:	e8 00 00 00 00       	call   24ca46 <_nv011665rm+0xe86>	24ca42: R_X86_64_PC32	_nv039092rm-0x4
  24ca46:	e9 e3 f5 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24ca4b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  24ca50:	b8 00 ff ff ff       	mov    eax,0xffffff00
  24ca55:	66 41 89 85 2a 03 00 00 	mov    WORD PTR [r13+0x32a],ax
  24ca5d:	e9 2e fa ff ff       	jmp    24c490 <_nv011665rm+0x8d0>
  24ca62:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24ca68:	41 88 8d 94 03 00 00 	mov    BYTE PTR [r13+0x394],cl
  24ca6f:	e9 2c fd ff ff       	jmp    24c7a0 <_nv011665rm+0xbe0>
  24ca74:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  24ca78:	d1 ea                	shr    edx,1
  24ca7a:	66 41 89 95 50 03 00 00 	mov    WORD PTR [r13+0x350],dx
  24ca82:	8b 95 0c 01 00 00    	mov    edx,DWORD PTR [rbp+0x10c]
  24ca88:	66 41 89 95 52 03 00 00 	mov    WORD PTR [r13+0x352],dx
  24ca90:	e9 1f ff ff ff       	jmp    24c9b4 <_nv011665rm+0xdf4>
  24ca95:	0f 1f 00             	nop    DWORD PTR [rax]
  24ca98:	41 c6 85 35 03 00 00 02 	mov    BYTE PTR [r13+0x335],0x2
  24caa0:	b8 11 00 00 00       	mov    eax,0x11
  24caa5:	e9 06 f5 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24caaa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24cab0:	41 c6 85 35 03 00 00 00 	mov    BYTE PTR [r13+0x335],0x0
  24cab8:	b8 11 00 00 00       	mov    eax,0x11
  24cabd:	e9 ee f4 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24cac2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  24cac8:	41 c6 85 35 03 00 00 01 	mov    BYTE PTR [r13+0x335],0x1
  24cad0:	b8 11 00 00 00       	mov    eax,0x11
  24cad5:	e9 d6 f4 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24cada:	41 89 c7             	mov    r15d,eax
  24cadd:	89 c2                	mov    edx,eax
  24cadf:	be 00 10 44 28       	mov    esi,0x28441000
  24cae4:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cae9:	31 c0                	xor    eax,eax
  24caeb:	4d 89 ee             	mov    r14,r13
  24caee:	e8 00 00 00 00       	call   24caf3 <_nv011665rm+0xf33>	24caef: R_X86_64_PC32	_nv039914rm-0x4
  24caf3:	be 44 28 00 00       	mov    esi,0x2844
  24caf8:	44 89 ff             	mov    edi,r15d
  24cafb:	e8 00 00 00 00       	call   24cb00 <_nv011665rm+0xf40>	24cafc: R_X86_64_PC32	_nv039092rm-0x4
  24cb00:	e9 29 f5 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cb05:	0f 1f 00             	nop    DWORD PTR [rax]
  24cb08:	89 c2                	mov    edx,eax
  24cb0a:	be 00 10 e8 26       	mov    esi,0x26e81000
  24cb0f:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cb14:	31 c0                	xor    eax,eax
  24cb16:	e8 00 00 00 00       	call   24cb1b <_nv011665rm+0xf5b>	24cb17: R_X86_64_PC32	_nv039914rm-0x4
  24cb1b:	be e8 26 00 00       	mov    esi,0x26e8
  24cb20:	89 df                	mov    edi,ebx
  24cb22:	41 89 df             	mov    r15d,ebx
  24cb25:	e8 00 00 00 00       	call   24cb2a <_nv011665rm+0xf6a>	24cb26: R_X86_64_PC32	_nv039092rm-0x4
  24cb2a:	e9 ff f4 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cb2f:	90                   	nop
  24cb30:	ba 40 00 00 00       	mov    edx,0x40
  24cb35:	be 00 10 d7 26       	mov    esi,0x26d71000
  24cb3a:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cb3f:	31 c0                	xor    eax,eax
  24cb41:	e8 00 00 00 00       	call   24cb46 <_nv011665rm+0xf86>	24cb42: R_X86_64_PC32	_nv039914rm-0x4
  24cb46:	be d7 26 00 00       	mov    esi,0x26d7
  24cb4b:	bf 40 00 00 00       	mov    edi,0x40
  24cb50:	41 bf 40 00 00 00    	mov    r15d,0x40
  24cb56:	e8 00 00 00 00       	call   24cb5b <_nv011665rm+0xf9b>	24cb57: R_X86_64_PC32	_nv039092rm-0x4
  24cb5b:	e9 ce f4 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cb60:	41 c7 85 4a 03 00 00 ff ff ff ff 	mov    DWORD PTR [r13+0x34a],0xffffffff
  24cb6b:	b8 1c 00 00 00       	mov    eax,0x1c
  24cb70:	e9 3b f4 ff ff       	jmp    24bfb0 <_nv011665rm+0x3f0>
  24cb75:	0f 1f 00             	nop    DWORD PTR [rax]
  24cb78:	41 c7 85 c2 03 00 00 ff ff ff ff 	mov    DWORD PTR [r13+0x3c2],0xffffffff
  24cb83:	e9 6a fc ff ff       	jmp    24c7f2 <_nv011665rm+0xc32>
  24cb88:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  24cb90:	41 c7 85 c8 03 00 00 00 10 00 10 	mov    DWORD PTR [r13+0x3c8],0x10001000
  24cb9b:	e9 1f fc ff ff       	jmp    24c7bf <_nv011665rm+0xbff>
  24cba0:	ba 40 00 00 00       	mov    edx,0x40
  24cba5:	be 00 10 2f 29       	mov    esi,0x292f1000
  24cbaa:	31 c0                	xor    eax,eax
  24cbac:	4d 89 ee             	mov    r14,r13
  24cbaf:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cbb4:	41 bf 40 00 00 00    	mov    r15d,0x40
  24cbba:	e8 00 00 00 00       	call   24cbbf <_nv011665rm+0xfff>	24cbbb: R_X86_64_PC32	_nv039914rm-0x4
  24cbbf:	be 2f 29 00 00       	mov    esi,0x292f
  24cbc4:	bf 40 00 00 00       	mov    edi,0x40
  24cbc9:	e8 00 00 00 00       	call   24cbce <_nv011665rm+0x100e>	24cbca: R_X86_64_PC32	_nv039092rm-0x4
  24cbce:	e9 5b f4 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cbd3:	8b 85 a8 00 00 00    	mov    eax,DWORD PTR [rbp+0xa8]
  24cbd9:	66 41 89 85 20 05 00 00 	mov    WORD PTR [r13+0x520],ax
  24cbe1:	31 c0                	xor    eax,eax
  24cbe3:	e9 45 f6 ff ff       	jmp    24c22d <_nv011665rm+0x66d>
  24cbe8:	41 89 c7             	mov    r15d,eax
  24cbeb:	89 c2                	mov    edx,eax
  24cbed:	be 00 10 50 28       	mov    esi,0x28501000
  24cbf2:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cbf7:	31 c0                	xor    eax,eax
  24cbf9:	4d 89 ee             	mov    r14,r13
  24cbfc:	e8 00 00 00 00       	call   24cc01 <_nv011665rm+0x1041>	24cbfd: R_X86_64_PC32	_nv039914rm-0x4
  24cc01:	be 50 28 00 00       	mov    esi,0x2850
  24cc06:	44 89 ff             	mov    edi,r15d
  24cc09:	e8 00 00 00 00       	call   24cc0e <_nv011665rm+0x104e>	24cc0a: R_X86_64_PC32	_nv039092rm-0x4
  24cc0e:	e9 1b f4 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cc13:	ba 40 00 00 00       	mov    edx,0x40
  24cc18:	be 00 10 3c 29       	mov    esi,0x293c1000
  24cc1d:	31 c0                	xor    eax,eax
  24cc1f:	4d 89 ee             	mov    r14,r13
  24cc22:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cc27:	41 bf 40 00 00 00    	mov    r15d,0x40
  24cc2d:	e8 00 00 00 00       	call   24cc32 <_nv011665rm+0x1072>	24cc2e: R_X86_64_PC32	_nv039914rm-0x4
  24cc32:	be 3c 29 00 00       	mov    esi,0x293c
  24cc37:	bf 40 00 00 00       	mov    edi,0x40
  24cc3c:	e8 00 00 00 00       	call   24cc41 <_nv011665rm+0x1081>	24cc3d: R_X86_64_PC32	_nv039092rm-0x4
  24cc41:	e9 e8 f3 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cc46:	48 b8 00 10 00 00 00 10 00 10 	movabs rax,0x1000100000001000
  24cc50:	49 89 85 22 05 00 00 	mov    QWORD PTR [r13+0x522],rax
  24cc57:	b8 02 00 00 00       	mov    eax,0x2
  24cc5c:	e9 cc f5 ff ff       	jmp    24c22d <_nv011665rm+0x66d>
  24cc61:	41 89 c7             	mov    r15d,eax
  24cc64:	89 c2                	mov    edx,eax
  24cc66:	be 00 10 e0 28       	mov    esi,0x28e01000
  24cc6b:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cc70:	31 c0                	xor    eax,eax
  24cc72:	4d 89 ee             	mov    r14,r13
  24cc75:	e8 00 00 00 00       	call   24cc7a <_nv011665rm+0x10ba>	24cc76: R_X86_64_PC32	_nv039914rm-0x4
  24cc7a:	be e0 28 00 00       	mov    esi,0x28e0
  24cc7f:	44 89 ff             	mov    edi,r15d
  24cc82:	e8 00 00 00 00       	call   24cc87 <_nv011665rm+0x10c7>	24cc83: R_X86_64_PC32	_nv039092rm-0x4
  24cc87:	e9 a2 f3 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cc8c:	ba 40 00 00 00       	mov    edx,0x40
  24cc91:	be 00 10 d4 28       	mov    esi,0x28d41000
  24cc96:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cc9b:	31 c0                	xor    eax,eax
  24cc9d:	e8 00 00 00 00       	call   24cca2 <_nv011665rm+0x10e2>	24cc9e: R_X86_64_PC32	_nv039914rm-0x4
  24cca2:	be d4 28 00 00       	mov    esi,0x28d4
  24cca7:	bf 40 00 00 00       	mov    edi,0x40
  24ccac:	41 bf 40 00 00 00    	mov    r15d,0x40
  24ccb2:	e8 00 00 00 00       	call   24ccb7 <_nv011665rm+0x10f7>	24ccb3: R_X86_64_PC32	_nv039092rm-0x4
  24ccb7:	e9 72 f3 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24ccbc:	41 89 c7             	mov    r15d,eax
  24ccbf:	89 c2                	mov    edx,eax
  24ccc1:	be 00 10 42 29       	mov    esi,0x29421000
  24ccc6:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cccb:	31 c0                	xor    eax,eax
  24cccd:	4d 89 ee             	mov    r14,r13
  24ccd0:	e8 00 00 00 00       	call   24ccd5 <_nv011665rm+0x1115>	24ccd1: R_X86_64_PC32	_nv039914rm-0x4
  24ccd5:	be 42 29 00 00       	mov    esi,0x2942
  24ccda:	44 89 ff             	mov    edi,r15d
  24ccdd:	e8 00 00 00 00       	call   24cce2 <_nv011665rm+0x1122>	24ccde: R_X86_64_PC32	_nv039092rm-0x4
  24cce2:	e9 47 f3 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cce7:	41 c6 86 18 06 00 00 01 	mov    BYTE PTR [r14+0x618],0x1
  24ccef:	41 88 96 19 06 00 00 	mov    BYTE PTR [r14+0x619],dl
  24ccf6:	e9 9a f6 ff ff       	jmp    24c395 <_nv011665rm+0x7d5>
  24ccfb:	ba 40 00 00 00       	mov    edx,0x40
  24cd00:	be 00 10 a7 29       	mov    esi,0x29a71000
  24cd05:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cd0a:	31 c0                	xor    eax,eax
  24cd0c:	e8 00 00 00 00       	call   24cd11 <_nv011665rm+0x1151>	24cd0d: R_X86_64_PC32	_nv039914rm-0x4
  24cd11:	be a7 29 00 00       	mov    esi,0x29a7
  24cd16:	bf 40 00 00 00       	mov    edi,0x40
  24cd1b:	41 bf 40 00 00 00    	mov    r15d,0x40
  24cd21:	e8 00 00 00 00       	call   24cd26 <_nv011665rm+0x1166>	24cd22: R_X86_64_PC32	_nv039092rm-0x4
  24cd26:	e9 03 f3 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cd2b:	41 89 c7             	mov    r15d,eax
  24cd2e:	89 c2                	mov    edx,eax
  24cd30:	be 00 10 5b 29       	mov    esi,0x295b1000
  24cd35:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cd3a:	31 c0                	xor    eax,eax
  24cd3c:	e8 00 00 00 00       	call   24cd41 <_nv011665rm+0x1181>	24cd3d: R_X86_64_PC32	_nv039914rm-0x4
  24cd41:	be 5b 29 00 00       	mov    esi,0x295b
  24cd46:	44 89 ff             	mov    edi,r15d
  24cd49:	e8 00 00 00 00       	call   24cd4e <_nv011665rm+0x118e>	24cd4a: R_X86_64_PC32	_nv039092rm-0x4
  24cd4e:	e9 db f2 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cd53:	41 89 c7             	mov    r15d,eax
  24cd56:	89 c2                	mov    edx,eax
  24cd58:	be 00 10 ad 29       	mov    esi,0x29ad1000
  24cd5d:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cd62:	31 c0                	xor    eax,eax
  24cd64:	e8 00 00 00 00       	call   24cd69 <_nv011665rm+0x11a9>	24cd65: R_X86_64_PC32	_nv039914rm-0x4
  24cd69:	be ad 29 00 00       	mov    esi,0x29ad
  24cd6e:	44 89 ff             	mov    edi,r15d
  24cd71:	e8 00 00 00 00       	call   24cd76 <_nv011665rm+0x11b6>	24cd72: R_X86_64_PC32	_nv039092rm-0x4
  24cd76:	e9 b3 f2 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cd7b:	ba 40 00 00 00       	mov    edx,0x40
  24cd80:	be 00 10 4f 29       	mov    esi,0x294f1000
  24cd85:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cd8a:	31 c0                	xor    eax,eax
  24cd8c:	e8 00 00 00 00       	call   24cd91 <_nv011665rm+0x11d1>	24cd8d: R_X86_64_PC32	_nv039914rm-0x4
  24cd91:	be 4f 29 00 00       	mov    esi,0x294f
  24cd96:	bf 40 00 00 00       	mov    edi,0x40
  24cd9b:	41 bf 40 00 00 00    	mov    r15d,0x40
  24cda1:	e8 00 00 00 00       	call   24cda6 <_nv011665rm+0x11e6>	24cda2: R_X86_64_PC32	_nv039092rm-0x4
  24cda6:	e9 83 f2 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
  24cdab:	ba 40 00 00 00       	mov    edx,0x40
  24cdb0:	be 00 10 83 29       	mov    esi,0x29831000
  24cdb5:	bf fa a9 4c 0e       	mov    edi,0xe4ca9fa
  24cdba:	31 c0                	xor    eax,eax
  24cdbc:	e8 00 00 00 00       	call   24cdc1 <_nv011665rm+0x1201>	24cdbd: R_X86_64_PC32	_nv039914rm-0x4
  24cdc1:	be 83 29 00 00       	mov    esi,0x2983
  24cdc6:	bf 40 00 00 00       	mov    edi,0x40
  24cdcb:	41 bf 40 00 00 00    	mov    r15d,0x40
  24cdd1:	e8 00 00 00 00       	call   24cdd6 <_nv011665rm+0x1216>	24cdd2: R_X86_64_PC32	_nv039092rm-0x4
  24cdd6:	e9 53 f2 ff ff       	jmp    24c02e <_nv011665rm+0x46e>
