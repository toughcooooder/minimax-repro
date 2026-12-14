
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

0000000000a329d0 <_nv003853rm>:
  a329d0:	f3 0f 1e fa          	endbr64 
  a329d4:	0f b7 46 10          	movzx  eax,WORD PTR [rsi+0x10]
  a329d8:	0f b7 4e 12          	movzx  ecx,WORD PTR [rsi+0x12]
  a329dc:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a329df: R_X86_64_32S	.text+0xa31880
  a329e3:	48 c7 87 a8 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4a8],0x0
  a329ee:	48 c7 87 b0 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4b0],0x0
  a329f9:	48 89 c2             	mov    rdx,rax
  a329fc:	66 f7 c1 e0 ff       	test   cx,0xffe0
  a32a01:	75 11                	jne    a32a14 <_nv003853rm+0x44>
  a32a03:	83 e1 1f             	and    ecx,0x1f
  a32a06:	83 f9 02             	cmp    ecx,0x2
  a32a09:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a32a0c: R_X86_64_32S	_nv043768rm
  a32a10:	48 0f 44 f1          	cmove  rsi,rcx
  a32a14:	48 c1 e8 05          	shr    rax,0x5
  a32a18:	48 89 b7 b8 04 00 00 	mov    QWORD PTR [rdi+0x4b8],rsi
  a32a1f:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a32a22: R_X86_64_32S	.text+0xa31890
  a32a26:	48 c7 87 c0 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4c0],0x0
  a32a31:	48 c7 87 c8 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4c8],0x0
  a32a3c:	48 c7 87 d0 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4d0],0x0
  a32a47:	48 83 f8 01          	cmp    rax,0x1
  a32a4b:	75 1d                	jne    a32a6a <_nv003853rm+0x9a>
  a32a4d:	89 d1                	mov    ecx,edx
  a32a4f:	41 b8 00 f8 f8 19    	mov    r8d,0x19f8f800
  a32a55:	83 e1 1f             	and    ecx,0x1f
  a32a58:	49 d3 e8             	shr    r8,cl
  a32a5b:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a32a5e: R_X86_64_32S	_nv043977rm
  a32a62:	41 83 e0 01          	and    r8d,0x1
  a32a66:	48 0f 45 f1          	cmovne rsi,rcx
  a32a6a:	48 89 b7 d8 04 00 00 	mov    QWORD PTR [rdi+0x4d8],rsi
  a32a71:	48 c7 87 e0 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4e0],0x0	a32a78: R_X86_64_32S	_nv043547rm
  a32a7c:	48 c7 87 e8 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4e8],0x0	a32a83: R_X86_64_32S	_nv043960rm
  a32a87:	48 c7 87 f0 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4f0],0x0	a32a8e: R_X86_64_32S	_nv043954rm
  a32a92:	48 c7 87 f8 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x4f8],0x0	a32a99: R_X86_64_32S	_nv043956rm
  a32a9d:	48 c7 87 00 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x500],0x0	a32aa4: R_X86_64_32S	_nv043961rm
  a32aa8:	48 c7 87 08 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x508],0x0	a32aaf: R_X86_64_32S	_nv043951rm
  a32ab3:	48 c7 87 10 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x510],0x0	a32aba: R_X86_64_32S	_nv043507rm
  a32abe:	48 c7 87 18 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x518],0x0	a32ac5: R_X86_64_32S	_nv043677rm
  a32ac9:	48 c7 87 20 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x520],0x0	a32ad0: R_X86_64_32S	_nv043675rm
  a32ad4:	48 c7 87 28 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x528],0x0	a32adb: R_X86_64_32S	_nv043674rm
  a32adf:	48 c7 87 30 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x530],0x0	a32ae6: R_X86_64_32S	_nv043707rm
  a32aea:	48 c7 87 38 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x538],0x0	a32af1: R_X86_64_32S	_nv043913rm
  a32af5:	48 c7 87 40 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x540],0x0	a32afc: R_X86_64_32S	_nv043912rm
  a32b00:	48 c7 87 48 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x548],0x0	a32b07: R_X86_64_32S	_nv043911rm
  a32b0b:	48 c7 87 50 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x550],0x0	a32b12: R_X86_64_32S	_nv043556rm
  a32b16:	48 c7 87 58 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x558],0x0	a32b1d: R_X86_64_32S	_nv043828rm
  a32b21:	48 c7 87 60 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x560],0x0	a32b28: R_X86_64_32S	_nv043825rm
  a32b2c:	48 c7 87 68 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x568],0x0	a32b33: R_X86_64_32S	_nv043832rm
  a32b37:	48 c7 87 70 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x570],0x0	a32b3e: R_X86_64_32S	_nv043829rm
  a32b42:	48 83 f8 01          	cmp    rax,0x1
  a32b46:	0f 84 5c 10 00 00    	je     a33ba8 <_nv003853rm+0x11d8>
  a32b4c:	48 c7 87 78 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x578],0x0	a32b53: R_X86_64_32S	.text+0xa318a0
  a32b57:	48 85 c0             	test   rax,rax
  a32b5a:	0f 85 60 12 00 00    	jne    a33dc0 <_nv003853rm+0x13f0>
  a32b60:	89 d1                	mov    ecx,edx
  a32b62:	be 00 00 00 ff       	mov    esi,0xff000000
  a32b67:	83 e1 1f             	and    ecx,0x1f
  a32b6a:	48 d3 ee             	shr    rsi,cl
  a32b6d:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a32b70: R_X86_64_32S	_nv043802rm
  a32b74:	83 e6 01             	and    esi,0x1
  a32b77:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a32b7a: R_X86_64_32S	.text+0xa318b0
  a32b7e:	48 0f 44 ce          	cmove  rcx,rsi
  a32b82:	48 89 8f 80 05 00 00 	mov    QWORD PTR [rdi+0x580],rcx
  a32b89:	0f 85 e1 01 00 00    	jne    a32d70 <_nv003853rm+0x3a0>
  a32b8f:	48 c7 87 88 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x588],0x0	a32b96: R_X86_64_32S	.text+0xa318c0
  a32b9a:	48 c7 87 90 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x590],0x0	a32ba1: R_X86_64_32S	.text+0xa324b0
  a32ba5:	48 c7 87 98 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x598],0x0	a32bac: R_X86_64_32S	.text+0xa32430
  a32bb0:	48 c7 87 a0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a0],0x0	a32bb7: R_X86_64_32S	.text+0xa324a0
  a32bbb:	48 c7 87 a8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a8],0x0	a32bc2: R_X86_64_32S	.text+0xa32440
  a32bc6:	89 d1                	mov    ecx,edx
  a32bc8:	be 00 00 00 03       	mov    esi,0x3000000
  a32bcd:	83 e1 1f             	and    ecx,0x1f
  a32bd0:	48 0f a3 ce          	bt     rsi,rcx
  a32bd4:	0f 83 d6 01 00 00    	jae    a32db0 <_nv003853rm+0x3e0>
  a32bda:	48 c7 87 b0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5b0],0x0	a32be1: R_X86_64_32S	_nv043498rm
  a32be5:	48 c7 87 b8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5b8],0x0	a32bec: R_X86_64_32S	_nv043500rm
  a32bf0:	48 c7 87 c0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5c0],0x0	a32bf7: R_X86_64_32S	_nv043931rm
  a32bfb:	48 85 c0             	test   rax,rax
  a32bfe:	0f 85 ac 0a 00 00    	jne    a336b0 <_nv003853rm+0xce0>
  a32c04:	89 d1                	mov    ecx,edx
  a32c06:	be 00 00 00 ff       	mov    esi,0xff000000
  a32c0b:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a32c0e: R_X86_64_32S	_nv043914rm
  a32c12:	83 e1 1f             	and    ecx,0x1f
  a32c15:	48 d3 ee             	shr    rsi,cl
  a32c18:	83 e6 01             	and    esi,0x1
  a32c1b:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a32c1e: R_X86_64_32S	.text+0xa323b0
  a32c22:	49 0f 45 f0          	cmovne rsi,r8
  a32c26:	48 89 b7 c8 05 00 00 	mov    QWORD PTR [rdi+0x5c8],rsi
  a32c2d:	be 00 00 00 03       	mov    esi,0x3000000
  a32c32:	48 0f a3 ce          	bt     rsi,rcx
  a32c36:	0f 83 8c 0a 00 00    	jae    a336c8 <_nv003853rm+0xcf8>
  a32c3c:	48 c7 87 d0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5d0],0x0	a32c43: R_X86_64_32S	_nv043921rm
  a32c47:	48 c7 87 d8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5d8],0x0	a32c4e: R_X86_64_32S	.text+0xa318d0
  a32c52:	48 c7 87 e0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5e0],0x0	a32c59: R_X86_64_32S	.text+0xa318e0
  a32c5d:	48 c7 87 e8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5e8],0x0	a32c64: R_X86_64_32S	.text+0xa325f0
  a32c68:	48 c7 87 f0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5f0],0x0	a32c6f: R_X86_64_32S	.text+0xa32600
  a32c73:	48 c7 87 f8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5f8],0x0	a32c7a: R_X86_64_32S	.text+0xa318f0
  a32c7e:	48 c7 87 00 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x600],0x0	a32c85: R_X86_64_32S	.text+0xa31900
  a32c89:	48 c7 87 08 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x608],0x0	a32c90: R_X86_64_32S	.text+0xa31910
  a32c94:	48 85 c0             	test   rax,rax
  a32c97:	0f 85 5b 11 00 00    	jne    a33df8 <_nv003853rm+0x1428>
  a32c9d:	89 d1                	mov    ecx,edx
  a32c9f:	be 00 00 00 ff       	mov    esi,0xff000000
  a32ca4:	83 e1 1f             	and    ecx,0x1f
  a32ca7:	48 d3 ee             	shr    rsi,cl
  a32caa:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a32cad: R_X86_64_32S	_nv043572rm
  a32cb1:	83 e6 01             	and    esi,0x1
  a32cb4:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a32cb7: R_X86_64_32S	.text+0xa32450
  a32cbb:	48 0f 44 ce          	cmove  rcx,rsi
  a32cbf:	48 89 8f 10 06 00 00 	mov    QWORD PTR [rdi+0x610],rcx
  a32cc6:	48 c7 87 18 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x618],0x0	a32ccd: R_X86_64_32S	.text+0xa32460
  a32cd1:	48 c7 87 20 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x620],0x0	a32cd8: R_X86_64_32S	.text+0xa324e0
  a32cdc:	48 c7 87 28 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x628],0x0	a32ce3: R_X86_64_32S	.text+0xa32470
  a32ce7:	48 c7 87 30 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x630],0x0	a32cee: R_X86_64_32S	.text+0xa324f0
  a32cf2:	48 85 c0             	test   rax,rax
  a32cf5:	0f 85 85 0f 00 00    	jne    a33c80 <_nv003853rm+0x12b0>
  a32cfb:	89 d1                	mov    ecx,edx
  a32cfd:	be 00 00 00 3f       	mov    esi,0x3f000000
  a32d02:	83 e1 1f             	and    ecx,0x1f
  a32d05:	48 0f a3 ce          	bt     rsi,rcx
  a32d09:	0f 83 05 03 00 00    	jae    a33014 <_nv003853rm+0x644>
  a32d0f:	48 c7 87 38 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x638],0x0	a32d16: R_X86_64_32S	_nv043755rm
  a32d1a:	48 c7 87 40 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x640],0x0	a32d21: R_X86_64_32S	_nv043579rm
  a32d25:	48 c7 87 48 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x648],0x0	a32d2c: R_X86_64_32S	.text+0xa32390
  a32d30:	be 00 00 00 c0       	mov    esi,0xc0000000
  a32d35:	48 0f a3 ce          	bt     rsi,rcx
  a32d39:	0f 82 2c 03 00 00    	jb     a3306b <_nv003853rm+0x69b>
  a32d3f:	89 d1                	mov    ecx,edx
  a32d41:	be 00 00 00 1f       	mov    esi,0x1f000000
  a32d46:	48 c7 87 50 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x650],0x0	a32d4d: R_X86_64_32S	.text+0xa323d0
  a32d51:	83 e1 1f             	and    ecx,0x1f
  a32d54:	48 0f a3 ce          	bt     rsi,rcx
  a32d58:	0f 82 27 03 00 00    	jb     a33085 <_nv003853rm+0x6b5>
  a32d5e:	48 c7 87 58 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x658],0x0	a32d65: R_X86_64_32S	_nv043584rm
  a32d69:	e9 22 03 00 00       	jmp    a33090 <_nv003853rm+0x6c0>
  a32d6e:	66 90                	xchg   ax,ax
  a32d70:	48 c7 87 88 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x588],0x0	a32d77: R_X86_64_32S	_nv043554rm
  a32d7b:	48 c7 87 90 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x590],0x0	a32d82: R_X86_64_32S	_nv043805rm
  a32d86:	48 c7 87 98 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x598],0x0	a32d8d: R_X86_64_32S	_nv043558rm
  a32d91:	48 c7 87 a0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a0],0x0	a32d98: R_X86_64_32S	.text+0xa324a0
  a32d9c:	48 c7 87 a8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a8],0x0	a32da3: R_X86_64_32S	.text+0xa32440
  a32da7:	48 85 c0             	test   rax,rax
  a32daa:	0f 84 16 fe ff ff    	je     a32bc6 <_nv003853rm+0x1f6>
  a32db0:	48 c7 87 b0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5b0],0x0	a32db7: R_X86_64_32S	_nv043499rm
  a32dbb:	48 c7 87 b8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5b8],0x0	a32dc2: R_X86_64_32S	_nv043501rm
  a32dc6:	48 83 f8 01          	cmp    rax,0x1
  a32dca:	0f 85 20 fe ff ff    	jne    a32bf0 <_nv003853rm+0x220>
  a32dd0:	89 d1                	mov    ecx,edx
  a32dd2:	be 00 f8 f8 09       	mov    esi,0x9f8f800
  a32dd7:	83 e1 1f             	and    ecx,0x1f
  a32dda:	48 d3 ee             	shr    rsi,cl
  a32ddd:	83 e6 01             	and    esi,0x1
  a32de0:	83 f9 1c             	cmp    ecx,0x1c
  a32de3:	0f 85 e7 01 00 00    	jne    a32fd0 <_nv003853rm+0x600>
  a32de9:	48 c7 87 c0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5c0],0x0	a32df0: R_X86_64_32S	_nv043929rm
  a32df4:	41 b8 ef 07 00 00    	mov    r8d,0x7ef
  a32dfa:	49 c7 c1 00 00 00 00 	mov    r9,0x0	a32dfd: R_X86_64_32S	_nv043914rm
  a32e01:	49 c7 c2 00 00 00 00 	mov    r10,0x0	a32e04: R_X86_64_32S	_nv043923rm
  a32e08:	49 d3 e8             	shr    r8,cl
  a32e0b:	41 83 e0 01          	and    r8d,0x1
  a32e0f:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a32e12: R_X86_64_32S	.text+0xa323b0
  a32e16:	4d 0f 45 c1          	cmovne r8,r9
  a32e1a:	49 c7 c1 00 00 00 00 	mov    r9,0x0	a32e1d: R_X86_64_32S	_nv043919rm
  a32e21:	4c 89 87 c8 05 00 00 	mov    QWORD PTR [rdi+0x5c8],r8
  a32e28:	41 b8 00 f8 f8 19    	mov    r8d,0x19f8f800
  a32e2e:	49 d3 e8             	shr    r8,cl
  a32e31:	41 83 e0 01          	and    r8d,0x1
  a32e35:	4d 0f 44 ca          	cmove  r9,r10
  a32e39:	4c 89 8f d0 05 00 00 	mov    QWORD PTR [rdi+0x5d0],r9
  a32e40:	48 85 f6             	test   rsi,rsi
  a32e43:	0f 84 47 16 00 00    	je     a34490 <_nv003853rm+0x1ac0>
  a32e49:	48 c7 87 d8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5d8],0x0	a32e50: R_X86_64_32S	_nv043916rm
  a32e54:	be e0 03 00 00       	mov    esi,0x3e0
  a32e59:	48 0f a3 ce          	bt     rsi,rcx
  a32e5d:	0f 83 47 16 00 00    	jae    a344aa <_nv003853rm+0x1ada>
  a32e63:	48 c7 87 e0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5e0],0x0	a32e6a: R_X86_64_32S	_nv043513rm
  a32e6e:	48 c7 87 e8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5e8],0x0	a32e75: R_X86_64_32S	_nv043708rm
  a32e79:	48 c7 87 f0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5f0],0x0	a32e80: R_X86_64_32S	_nv043574rm
  a32e84:	48 c7 87 f8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5f8],0x0	a32e8b: R_X86_64_32S	_nv043512rm
  a32e8f:	48 c7 87 00 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x600],0x0	a32e96: R_X86_64_32S	_nv043683rm
  a32e9a:	48 c7 87 08 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x608],0x0	a32ea1: R_X86_64_32S	_nv043752rm
  a32ea5:	48 c7 87 10 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x610],0x0	a32eac: R_X86_64_32S	_nv043573rm
  a32eb0:	48 c7 87 18 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x618],0x0	a32eb7: R_X86_64_32S	_nv043723rm
  a32ebb:	48 c7 87 20 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x620],0x0	a32ec2: R_X86_64_32S	_nv043868rm
  a32ec6:	48 c7 87 28 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x628],0x0	a32ecd: R_X86_64_32S	_nv043681rm
  a32ed1:	be 00 f8 00 00       	mov    esi,0xf800
  a32ed6:	48 0f a3 ce          	bt     rsi,rcx
  a32eda:	0f 83 20 01 00 00    	jae    a33000 <_nv003853rm+0x630>
  a32ee0:	48 c7 87 30 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x630],0x0	a32ee7: R_X86_64_32S	_nv043757rm
  a32eeb:	83 f9 1c             	cmp    ecx,0x1c
  a32eee:	0f 85 20 01 00 00    	jne    a33014 <_nv003853rm+0x644>
  a32ef4:	48 c7 87 38 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x638],0x0	a32efb: R_X86_64_32S	_nv043754rm
  a32eff:	48 c7 87 40 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x640],0x0	a32f06: R_X86_64_32S	_nv043581rm
  a32f0a:	48 c7 87 48 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x648],0x0	a32f11: R_X86_64_32S	_nv043866rm
  a32f15:	be ef ff f8 19       	mov    esi,0x19f8ffef
  a32f1a:	49 c7 c1 00 00 00 00 	mov    r9,0x0	a32f1d: R_X86_64_32S	_nv043863rm
  a32f21:	48 d3 ee             	shr    rsi,cl
  a32f24:	83 e6 01             	and    esi,0x1
  a32f27:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a32f2a: R_X86_64_32S	.text+0xa323d0
  a32f2e:	49 0f 45 f1          	cmovne rsi,r9
  a32f32:	49 c7 c1 00 00 00 00 	mov    r9,0x0	a32f35: R_X86_64_32S	_nv043582rm
  a32f39:	48 89 b7 50 06 00 00 	mov    QWORD PTR [rdi+0x650],rsi
  a32f40:	be 00 fc f8 19       	mov    esi,0x19f8fc00
  a32f45:	48 d3 ee             	shr    rsi,cl
  a32f48:	83 e6 01             	and    esi,0x1
  a32f4b:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a32f4e: R_X86_64_32S	_nv043584rm
  a32f52:	49 0f 45 f1          	cmovne rsi,r9
  a32f56:	48 89 b7 58 06 00 00 	mov    QWORD PTR [rdi+0x658],rsi
  a32f5d:	4d 85 c0             	test   r8,r8
  a32f60:	0f 84 e2 14 00 00    	je     a34448 <_nv003853rm+0x1a78>
  a32f66:	48 c7 87 60 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x660],0x0	a32f6d: R_X86_64_32S	_nv044070rm
  a32f71:	be e8 07 00 00       	mov    esi,0x7e8
  a32f76:	48 c7 87 68 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x668],0x0
  a32f81:	48 0f a3 ce          	bt     rsi,rcx
  a32f85:	48 c7 87 70 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x670],0x0	a32f8c: R_X86_64_32S	_nv043816rm
  a32f90:	0f 82 ba 15 00 00    	jb     a34550 <_nv003853rm+0x1b80>
  a32f96:	48 c7 87 78 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x678],0x0	a32f9d: R_X86_64_32S	_nv043508rm
  a32fa1:	83 f9 1c             	cmp    ecx,0x1c
  a32fa4:	0f 85 96 15 00 00    	jne    a34540 <_nv003853rm+0x1b70>
  a32faa:	48 c7 87 80 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x680],0x0	a32fb1: R_X86_64_32S	_nv043716rm
  a32fb5:	48 c7 87 88 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x688],0x0	a32fbc: R_X86_64_32S	.text+0xa32620
  a32fc0:	48 c7 87 90 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x690],0x0	a32fc7: R_X86_64_32S	.text+0xa32500
  a32fcb:	e9 4a 03 00 00       	jmp    a3331a <_nv003853rm+0x94a>
  a32fd0:	48 85 f6             	test   rsi,rsi
  a32fd3:	0f 85 47 11 00 00    	jne    a34120 <_nv003853rm+0x1750>
  a32fd9:	48 c7 87 c0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5c0],0x0	a32fe0: R_X86_64_32S	_nv043931rm
  a32fe4:	89 d1                	mov    ecx,edx
  a32fe6:	be 00 f8 f8 09       	mov    esi,0x9f8f800
  a32feb:	83 e1 1f             	and    ecx,0x1f
  a32fee:	48 d3 ee             	shr    rsi,cl
  a32ff1:	83 e6 01             	and    esi,0x1
  a32ff4:	e9 fb fd ff ff       	jmp    a32df4 <_nv003853rm+0x424>
  a32ff9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  a33000:	48 c7 87 30 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x630],0x0	a33007: R_X86_64_32S	.text+0xa324f0
  a3300b:	83 f9 1c             	cmp    ecx,0x1c
  a3300e:	0f 84 e0 fe ff ff    	je     a32ef4 <_nv003853rm+0x524>
  a33014:	48 c7 87 38 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x638],0x0	a3301b: R_X86_64_32S	_nv043756rm
  a3301f:	48 c7 87 40 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x640],0x0	a33026: R_X86_64_32S	_nv043581rm
  a3302a:	48 83 f8 01          	cmp    rax,0x1
  a3302e:	0f 84 9c 0c 00 00    	je     a33cd0 <_nv003853rm+0x1300>
  a33034:	48 85 c0             	test   rax,rax
  a33037:	0f 85 5f 0c 00 00    	jne    a33c9c <_nv003853rm+0x12cc>
  a3303d:	89 d1                	mov    ecx,edx
  a3303f:	be 00 00 00 3f       	mov    esi,0x3f000000
  a33044:	83 e1 1f             	and    ecx,0x1f
  a33047:	48 0f a3 ce          	bt     rsi,rcx
  a3304b:	0f 82 d4 fc ff ff    	jb     a32d25 <_nv003853rm+0x355>
  a33051:	48 c7 87 48 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x648],0x0	a33058: R_X86_64_32S	_nv043867rm
  a3305c:	be 00 00 00 c0       	mov    esi,0xc0000000
  a33061:	48 0f a3 ce          	bt     rsi,rcx
  a33065:	0f 83 d4 fc ff ff    	jae    a32d3f <_nv003853rm+0x36f>
  a3306b:	48 c7 87 50 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x650],0x0	a33072: R_X86_64_32S	_nv043863rm
  a33076:	be 00 00 00 1f       	mov    esi,0x1f000000
  a3307b:	48 0f a3 ce          	bt     rsi,rcx
  a3307f:	0f 83 d9 fc ff ff    	jae    a32d5e <_nv003853rm+0x38e>
  a33085:	48 c7 87 58 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x658],0x0	a3308c: R_X86_64_32S	_nv043583rm
  a33090:	48 c7 87 60 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x660],0x0	a33097: R_X86_64_32S	_nv044072rm
  a3309b:	48 c7 87 68 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x668],0x0
  a330a6:	48 c7 87 70 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x670],0x0	a330ad: R_X86_64_32S	.text+0xa32370
  a330b1:	48 c7 87 78 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x678],0x0	a330b8: R_X86_64_32S	_nv043509rm
  a330bc:	48 c7 87 80 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x680],0x0	a330c3: R_X86_64_32S	_nv043717rm
  a330c7:	48 c7 87 88 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x688],0x0	a330ce: R_X86_64_32S	_nv043714rm
  a330d2:	48 c7 87 90 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x690],0x0	a330d9: R_X86_64_32S	_nv043719rm
  a330dd:	48 85 c0             	test   rax,rax
  a330e0:	0f 85 2a 02 00 00    	jne    a33310 <_nv003853rm+0x940>
  a330e6:	89 d1                	mov    ecx,edx
  a330e8:	be 00 00 00 1f       	mov    esi,0x1f000000
  a330ed:	83 e1 1f             	and    ecx,0x1f
  a330f0:	48 0f a3 ce          	bt     rsi,rcx
  a330f4:	0f 83 a6 0c 00 00    	jae    a33da0 <_nv003853rm+0x13d0>
  a330fa:	48 c7 87 98 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x698],0x0	a33101: R_X86_64_32S	_nv043585rm
  a33105:	48 c7 87 a0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a0],0x0	a3310c: R_X86_64_32S	_nv044069rm
  a33110:	be 00 00 00 03       	mov    esi,0x3000000
  a33115:	48 d3 ee             	shr    rsi,cl
  a33118:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a3311b: R_X86_64_32S	_nv043949rm
  a3311f:	83 e6 01             	and    esi,0x1
  a33122:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33125: R_X86_64_32S	_nv043947rm
  a33129:	48 0f 45 ce          	cmovne rcx,rsi
  a3312d:	48 89 8f a8 06 00 00 	mov    QWORD PTR [rdi+0x6a8],rcx
  a33134:	48 c7 87 b0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6b0],0x0	a3313b: R_X86_64_32S	.text+0xa32510
  a3313f:	48 c7 87 b8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6b8],0x0	a33146: R_X86_64_32S	.text+0xa32520
  a3314a:	48 c7 87 c0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6c0],0x0	a33151: R_X86_64_32S	.text+0xa32530
  a33155:	48 85 c0             	test   rax,rax
  a33158:	0f 85 f5 0a 00 00    	jne    a33c53 <_nv003853rm+0x1283>
  a3315e:	89 d1                	mov    ecx,edx
  a33160:	be 00 00 00 3f       	mov    esi,0x3f000000
  a33165:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a33168: R_X86_64_32S	_nv043608rm
  a3316c:	83 e1 1f             	and    ecx,0x1f
  a3316f:	48 d3 ee             	shr    rsi,cl
  a33172:	83 e6 01             	and    esi,0x1
  a33175:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33178: R_X86_64_32S	_nv043610rm
  a3317c:	49 0f 45 f0          	cmovne rsi,r8
  a33180:	48 89 b7 c8 06 00 00 	mov    QWORD PTR [rdi+0x6c8],rsi
  a33187:	be 00 00 00 1f       	mov    esi,0x1f000000
  a3318c:	48 0f a3 ce          	bt     rsi,rcx
  a33190:	0f 82 22 01 00 00    	jb     a332b8 <_nv003853rm+0x8e8>
  a33196:	48 c7 87 d0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d0],0x0	a3319d: R_X86_64_32S	_nv043848rm
  a331a1:	48 c7 87 d8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d8],0x0	a331a8: R_X86_64_32S	_nv043517rm
  a331ac:	48 85 c0             	test   rax,rax
  a331af:	0f 85 cb 13 00 00    	jne    a34580 <_nv003853rm+0x1bb0>
  a331b5:	89 d1                	mov    ecx,edx
  a331b7:	be 00 00 00 1f       	mov    esi,0x1f000000
  a331bc:	83 e1 1f             	and    ecx,0x1f
  a331bf:	48 0f a3 ce          	bt     rsi,rcx
  a331c3:	0f 82 af 15 00 00    	jb     a34778 <_nv003853rm+0x1da8>
  a331c9:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a331d0: R_X86_64_32S	_nv043702rm
  a331d4:	83 f9 1d             	cmp    ecx,0x1d
  a331d7:	0f 85 05 01 00 00    	jne    a332e2 <_nv003853rm+0x912>
  a331dd:	48 c7 87 e8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e8],0x0	a331e4: R_X86_64_32S	_nv043638rm
  a331e8:	48 c7 87 f0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6f0],0x0	a331ef: R_X86_64_32S	.text+0xa32560
  a331f3:	48 c7 87 f8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6f8],0x0	a331fa: R_X86_64_32S	.text+0xa32570
  a331fe:	48 85 c0             	test   rax,rax
  a33201:	0f 85 61 11 00 00    	jne    a34368 <_nv003853rm+0x1998>
  a33207:	89 d1                	mov    ecx,edx
  a33209:	83 e1 1f             	and    ecx,0x1f
  a3320c:	83 f9 1d             	cmp    ecx,0x1d
  a3320f:	0f 85 eb 0a 00 00    	jne    a33d00 <_nv003853rm+0x1330>
  a33215:	48 c7 87 00 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x700],0x0	a3321c: R_X86_64_32S	_nv043943rm
  a33220:	48 c7 87 08 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x708],0x0	a33227: R_X86_64_32S	.text+0xa32550
  a3322b:	48 c7 87 10 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x710],0x0	a33232: R_X86_64_32S	.text+0xa324d0
  a33236:	48 c7 87 18 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x718],0x0	a3323d: R_X86_64_32S	.text+0xa32610
  a33241:	48 c7 87 20 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x720],0x0	a33248: R_X86_64_32S	.text+0xa32590
  a3324c:	48 c7 87 28 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x728],0x0	a33253: R_X86_64_32S	.text+0xa325a0
  a33257:	48 c7 87 30 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x730],0x0	a3325e: R_X86_64_32S	.text+0xa325b0
  a33262:	89 d1                	mov    ecx,edx
  a33264:	be 00 00 00 03       	mov    esi,0x3000000
  a33269:	83 e1 1f             	and    ecx,0x1f
  a3326c:	48 0f a3 ce          	bt     rsi,rcx
  a33270:	0f 83 6a 04 00 00    	jae    a336e0 <_nv003853rm+0xd10>
  a33276:	48 c7 87 38 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x738],0x0	a3327d: R_X86_64_32S	_nv043611rm
  a33281:	83 f9 1c             	cmp    ecx,0x1c
  a33284:	0f 84 83 04 00 00    	je     a3370d <_nv003853rm+0xd3d>
  a3328a:	83 f9 1d             	cmp    ecx,0x1d
  a3328d:	0f 84 45 0c 00 00    	je     a33ed8 <_nv003853rm+0x1508>
  a33293:	be 00 00 00 0c       	mov    esi,0xc000000
  a33298:	48 0f a3 ce          	bt     rsi,rcx
  a3329c:	0f 83 8e 13 00 00    	jae    a34630 <_nv003853rm+0x1c60>
  a332a2:	48 c7 87 40 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x740],0x0	a332a9: R_X86_64_32S	_nv043653rm
  a332ad:	e9 66 04 00 00       	jmp    a33718 <_nv003853rm+0xd48>
  a332b2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  a332b8:	48 c7 87 d0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d0],0x0	a332bf: R_X86_64_32S	_nv043847rm
  a332c3:	48 c7 87 d8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d8],0x0	a332ca: R_X86_64_32S	.text+0xa32410
  a332ce:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a332d5: R_X86_64_32S	_nv043701rm
  a332d9:	83 f9 1d             	cmp    ecx,0x1d
  a332dc:	0f 84 fb fe ff ff    	je     a331dd <_nv003853rm+0x80d>
  a332e2:	be 00 00 00 03       	mov    esi,0x3000000
  a332e7:	48 0f a3 ce          	bt     rsi,rcx
  a332eb:	0f 82 3f 0e 00 00    	jb     a34130 <_nv003853rm+0x1760>
  a332f1:	be 00 00 00 1c       	mov    esi,0x1c000000
  a332f6:	48 0f a3 ce          	bt     rsi,rcx
  a332fa:	0f 83 f0 12 00 00    	jae    a345f0 <_nv003853rm+0x1c20>
  a33300:	48 c7 87 e8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e8],0x0	a33307: R_X86_64_32S	_nv043637rm
  a3330b:	e9 d8 fe ff ff       	jmp    a331e8 <_nv003853rm+0x818>
  a33310:	48 83 f8 01          	cmp    rax,0x1
  a33314:	0f 85 ee 0a 00 00    	jne    a33e08 <_nv003853rm+0x1438>
  a3331a:	89 d1                	mov    ecx,edx
  a3331c:	be 00 fc f8 19       	mov    esi,0x19f8fc00
  a33321:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a33324: R_X86_64_32S	.text+0xa32540
  a33328:	83 e1 1f             	and    ecx,0x1f
  a3332b:	48 d3 ee             	shr    rsi,cl
  a3332e:	83 e6 01             	and    esi,0x1
  a33331:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33334: R_X86_64_32S	_nv043586rm
  a33338:	49 0f 45 f0          	cmovne rsi,r8
  a3333c:	48 89 b7 98 06 00 00 	mov    QWORD PTR [rdi+0x698],rsi
  a33343:	83 f9 0a             	cmp    ecx,0xa
  a33346:	75 10                	jne    a33358 <_nv003853rm+0x988>
  a33348:	48 c7 87 a0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a0],0x0	a3334f: R_X86_64_32S	_nv044065rm
  a33353:	eb 1d                	jmp    a33372 <_nv003853rm+0x9a2>
  a33355:	0f 1f 00             	nop    DWORD PTR [rax]
  a33358:	be 00 f8 f8 19       	mov    esi,0x19f8f800
  a3335d:	48 0f a3 ce          	bt     rsi,rcx
  a33361:	0f 82 a9 0d 00 00    	jb     a34110 <_nv003853rm+0x1740>
  a33367:	48 c7 87 a0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a0],0x0	a3336e: R_X86_64_32S	_nv044069rm
  a33372:	48 c7 87 a8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a8],0x0	a33379: R_X86_64_32S	_nv043949rm
  a3337d:	89 d1                	mov    ecx,edx
  a3337f:	be e8 ff f8 19       	mov    esi,0x19f8ffe8
  a33384:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a33387: R_X86_64_32S	_nv043838rm
  a3338b:	83 e1 1f             	and    ecx,0x1f
  a3338e:	48 d3 ee             	shr    rsi,cl
  a33391:	83 e6 01             	and    esi,0x1
  a33394:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33397: R_X86_64_32S	.text+0xa32510
  a3339b:	49 0f 45 f0          	cmovne rsi,r8
  a3339f:	48 89 b7 b0 06 00 00 	mov    QWORD PTR [rdi+0x6b0],rsi
  a333a6:	be e8 07 00 00       	mov    esi,0x7e8
  a333ab:	48 0f a3 ce          	bt     rsi,rcx
  a333af:	0f 83 0b 0e 00 00    	jae    a341c0 <_nv003853rm+0x17f0>
  a333b5:	48 c7 87 b8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6b8],0x0	a333bc: R_X86_64_32S	_nv043845rm
  a333c0:	be 00 00 f0 09       	mov    esi,0x9f00000
  a333c5:	48 0f a3 ce          	bt     rsi,rcx
  a333c9:	0f 83 79 08 00 00    	jae    a33c48 <_nv003853rm+0x1278>
  a333cf:	48 c7 87 c0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6c0],0x0	a333d6: R_X86_64_32S	_nv043840rm
  a333da:	89 d1                	mov    ecx,edx
  a333dc:	48 c7 87 c8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6c8],0x0	a333e3: R_X86_64_32S	_nv043610rm
  a333e7:	83 e1 1f             	and    ecx,0x1f
  a333ea:	83 f9 1c             	cmp    ecx,0x1c
  a333ed:	0f 84 5d 0b 00 00    	je     a33f50 <_nv003853rm+0x1580>
  a333f3:	48 c7 87 d0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d0],0x0	a333fa: R_X86_64_32S	_nv043848rm
  a333fe:	48 c7 87 d8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d8],0x0	a33405: R_X86_64_32S	_nv043517rm
  a33409:	83 f9 0a             	cmp    ecx,0xa
  a3340c:	0f 85 5d 0b 00 00    	jne    a33f6f <_nv003853rm+0x159f>
  a33412:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a33419: R_X86_64_32S	_nv043699rm
  a3341d:	83 f9 03             	cmp    ecx,0x3
  a33420:	0f 85 6c 0b 00 00    	jne    a33f92 <_nv003853rm+0x15c2>
  a33426:	48 c7 87 e8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e8],0x0	a3342d: R_X86_64_32S	_nv043640rm
  a33431:	be 00 03 00 00       	mov    esi,0x300
  a33436:	48 0f a3 ce          	bt     rsi,rcx
  a3343a:	0f 83 75 0b 00 00    	jae    a33fb5 <_nv003853rm+0x15e5>
  a33440:	48 c7 87 f0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6f0],0x0	a33447: R_X86_64_32S	_nv043615rm
  a3344b:	48 c7 87 f8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6f8],0x0	a33452: R_X86_64_32S	_nv043624rm
  a33456:	89 d1                	mov    ecx,edx
  a33458:	83 e1 1f             	and    ecx,0x1f
  a3345b:	83 f9 03             	cmp    ecx,0x3
  a3345e:	0f 85 84 0b 00 00    	jne    a33fe8 <_nv003853rm+0x1618>
  a33464:	48 c7 87 00 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x700],0x0	a3346b: R_X86_64_32S	_nv043945rm
  a3346f:	be 00 f8 08 00       	mov    esi,0x8f800
  a33474:	48 d3 ee             	shr    rsi,cl
  a33477:	83 e6 01             	and    esi,0x1
  a3347a:	83 f9 1c             	cmp    ecx,0x1c
  a3347d:	0f 85 8d 0b 00 00    	jne    a34010 <_nv003853rm+0x1640>
  a33483:	48 c7 87 08 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x708],0x0	a3348a: R_X86_64_32S	_nv043633rm
  a3348e:	48 c7 87 10 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x710],0x0	a33495: R_X86_64_32S	_nv043938rm
  a33499:	48 c7 87 18 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x718],0x0	a334a0: R_X86_64_32S	_nv043648rm
  a334a4:	48 c7 87 20 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x720],0x0	a334ab: R_X86_64_32S	_nv043628rm
  a334af:	48 c7 87 28 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x728],0x0	a334b6: R_X86_64_32S	_nv043644rm
  a334ba:	48 85 f6             	test   rsi,rsi
  a334bd:	0f 84 a6 0b 00 00    	je     a34069 <_nv003853rm+0x1699>
  a334c3:	48 c7 87 30 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x730],0x0	a334ca: R_X86_64_32S	_nv043618rm
  a334ce:	48 c7 87 38 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x738],0x0	a334d5: R_X86_64_32S	_nv043613rm
  a334d9:	89 d1                	mov    ecx,edx
  a334db:	be 00 03 00 00       	mov    esi,0x300
  a334e0:	83 e1 1f             	and    ecx,0x1f
  a334e3:	48 d3 ee             	shr    rsi,cl
  a334e6:	83 e6 01             	and    esi,0x1
  a334e9:	83 f9 03             	cmp    ecx,0x3
  a334ec:	0f 85 6e 10 00 00    	jne    a34560 <_nv003853rm+0x1b90>
  a334f2:	48 c7 87 40 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x740],0x0	a334f9: R_X86_64_32S	_nv043657rm
  a334fd:	48 85 f6             	test   rsi,rsi
  a33500:	0f 84 52 12 00 00    	je     a34758 <_nv003853rm+0x1d88>
  a33506:	48 c7 87 48 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x748],0x0	a3350d: R_X86_64_32S	_nv043672rm
  a33511:	83 f9 1c             	cmp    ecx,0x1c
  a33514:	0f 85 d6 0c 00 00    	jne    a341f0 <_nv003853rm+0x1820>
  a3351a:	48 c7 87 50 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x750],0x0	a33521: R_X86_64_32S	_nv043667rm
  a33525:	48 c7 87 58 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x758],0x0	a3352c: R_X86_64_32S	_nv043663rm
  a33530:	48 c7 87 60 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x760],0x0	a33537: R_X86_64_32S	_nv043621rm
  a3353b:	be e0 ff f8 19       	mov    esi,0x19f8ffe0
  a33540:	48 0f a3 ce          	bt     rsi,rcx
  a33544:	0f 83 fa 01 00 00    	jae    a33744 <_nv003853rm+0xd74>
  a3354a:	48 c7 87 68 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x768],0x0	a33551: R_X86_64_32S	_nv043711rm
  a33555:	48 c7 87 70 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x770],0x0	a3355c: R_X86_64_32S	_nv043959rm
  a33560:	48 83 f8 01          	cmp    rax,0x1
  a33564:	0f 85 f6 08 00 00    	jne    a33e60 <_nv003853rm+0x1490>
  a3356a:	89 d1                	mov    ecx,edx
  a3356c:	b8 e0 fb f0 19       	mov    eax,0x19f0fbe0
  a33571:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33574: R_X86_64_32S	_nv043933rm
  a33578:	83 e1 1f             	and    ecx,0x1f
  a3357b:	48 d3 e8             	shr    rax,cl
  a3357e:	a8 01                	test   al,0x1
  a33580:	48 c7 c0 00 00 00 00 	mov    rax,0x0	a33583: R_X86_64_32S	.text+0xa323e0
  a33587:	48 0f 45 c6          	cmovne rax,rsi
  a3358b:	48 89 87 78 07 00 00 	mov    QWORD PTR [rdi+0x778],rax
  a33592:	b8 e8 03 00 00       	mov    eax,0x3e8
  a33597:	48 0f a3 c8          	bt     rax,rcx
  a3359b:	0f 82 57 09 00 00    	jb     a33ef8 <_nv003853rm+0x1528>
  a335a1:	b8 00 fc f8 19       	mov    eax,0x19f8fc00
  a335a6:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a335a9: R_X86_64_32S	_nv043687rm
  a335ad:	48 d3 e8             	shr    rax,cl
  a335b0:	a8 01                	test   al,0x1
  a335b2:	48 c7 c0 00 00 00 00 	mov    rax,0x0	a335b5: R_X86_64_32S	_nv043689rm
  a335b9:	48 0f 45 c6          	cmovne rax,rsi
  a335bd:	48 89 87 80 07 00 00 	mov    QWORD PTR [rdi+0x780],rax
  a335c4:	b8 ef 07 00 00       	mov    eax,0x7ef
  a335c9:	48 d3 e8             	shr    rax,cl
  a335cc:	83 e0 01             	and    eax,0x1
  a335cf:	0f 85 3f 09 00 00    	jne    a33f14 <_nv003853rm+0x1544>
  a335d5:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a335d8: R_X86_64_32S	.text+0xa32580
  a335dc:	48 c7 87 88 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x788],0x0	a335e3: R_X86_64_32S	.text+0xa324c0
  a335e7:	48 89 b7 90 07 00 00 	mov    QWORD PTR [rdi+0x790],rsi
  a335ee:	48 85 c0             	test   rax,rax
  a335f1:	0f 84 3f 09 00 00    	je     a33f36 <_nv003853rm+0x1566>
  a335f7:	48 c7 87 98 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x798],0x0	a335fe: R_X86_64_32S	_nv043559rm
  a33602:	b8 e0 03 00 00       	mov    eax,0x3e0
  a33607:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a3360a: R_X86_64_32S	_nv043696rm
  a3360e:	48 c7 c2 00 00 00 00 	mov    rdx,0x0	a33611: R_X86_64_32S	.text+0xa32480
  a33615:	48 d3 e8             	shr    rax,cl
  a33618:	83 e0 01             	and    eax,0x1
  a3361b:	48 0f 45 d6          	cmovne rdx,rsi
  a3361f:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33622: R_X86_64_32S	_nv043763rm
  a33626:	48 89 97 a0 07 00 00 	mov    QWORD PTR [rdi+0x7a0],rdx
  a3362d:	ba 00 f8 f8 19       	mov    edx,0x19f8f800
  a33632:	48 d3 ea             	shr    rdx,cl
  a33635:	83 e2 01             	and    edx,0x1
  a33638:	48 c7 c2 00 00 00 00 	mov    rdx,0x0	a3363b: R_X86_64_32S	.text+0xa32490
  a3363f:	48 0f 45 d6          	cmovne rdx,rsi
  a33643:	48 89 97 a8 07 00 00 	mov    QWORD PTR [rdi+0x7a8],rdx
  a3364a:	48 85 c0             	test   rax,rax
  a3364d:	0f 84 15 0b 00 00    	je     a34168 <_nv003853rm+0x1798>
  a33653:	48 c7 87 b0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7b0],0x0	a3365a: R_X86_64_32S	_nv043751rm
  a3365e:	b8 00 00 00 10       	mov    eax,0x10000000
  a33663:	48 d3 e8             	shr    rax,cl
  a33666:	83 e0 01             	and    eax,0x1
  a33669:	83 f9 0a             	cmp    ecx,0xa
  a3366c:	0f 85 2d 0b 00 00    	jne    a3419f <_nv003853rm+0x17cf>
  a33672:	48 c7 87 b8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7b8],0x0	a33679: R_X86_64_32S	_nv043872rm
  a3367d:	48 85 c0             	test   rax,rax
  a33680:	0f 84 ca 07 00 00    	je     a33e50 <_nv003853rm+0x1480>
  a33686:	48 c7 87 c0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7c0],0x0	a3368d: R_X86_64_32S	_nv043760rm
  a33691:	48 c7 c0 00 00 00 00 	mov    rax,0x0	a33694: R_X86_64_32S	_nv043679rm
  a33698:	48 c7 87 c8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7c8],0x0	a3369f: R_X86_64_32S	_nv043698rm
  a336a3:	e9 97 01 00 00       	jmp    a3383f <_nv003853rm+0xe6f>
  a336a8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  a336b0:	48 83 f8 01          	cmp    rax,0x1
  a336b4:	0f 84 2a f9 ff ff    	je     a32fe4 <_nv003853rm+0x614>
  a336ba:	48 c7 87 c8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5c8],0x0	a336c1: R_X86_64_32S	.text+0xa323b0
  a336c5:	0f 1f 00             	nop    DWORD PTR [rax]
  a336c8:	48 c7 87 d0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5d0],0x0	a336cf: R_X86_64_32S	_nv043923rm
  a336d3:	e9 6f f5 ff ff       	jmp    a32c47 <_nv003853rm+0x277>
  a336d8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  a336e0:	be 00 00 00 1c       	mov    esi,0x1c000000
  a336e5:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a336e8: R_X86_64_32S	_nv043612rm
  a336ec:	48 d3 ee             	shr    rsi,cl
  a336ef:	83 e6 01             	and    esi,0x1
  a336f2:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a336f5: R_X86_64_32S	_nv043613rm
  a336f9:	49 0f 45 f0          	cmovne rsi,r8
  a336fd:	48 89 b7 38 07 00 00 	mov    QWORD PTR [rdi+0x738],rsi
  a33704:	83 f9 1c             	cmp    ecx,0x1c
  a33707:	0f 85 7d fb ff ff    	jne    a3328a <_nv003853rm+0x8ba>
  a3370d:	48 c7 87 40 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x740],0x0	a33714: R_X86_64_32S	_nv043654rm
  a33718:	48 c7 87 48 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x748],0x0	a3371f: R_X86_64_32S	.text+0xa325d0
  a33723:	48 c7 87 50 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x750],0x0	a3372a: R_X86_64_32S	.text+0xa325e0
  a3372e:	48 c7 87 58 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x758],0x0	a33735: R_X86_64_32S	.text+0xa32630
  a33739:	48 c7 87 60 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x760],0x0	a33740: R_X86_64_32S	.text+0xa323c0
  a33744:	48 c7 87 68 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x768],0x0	a3374b: R_X86_64_32S	_nv043710rm
  a3374f:	48 85 c0             	test   rax,rax
  a33752:	0f 85 fd fd ff ff    	jne    a33555 <_nv003853rm+0xb85>
  a33758:	89 d1                	mov    ecx,edx
  a3375a:	be 00 00 00 03       	mov    esi,0x3000000
  a3375f:	48 c7 87 78 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x778],0x0	a33766: R_X86_64_32S	.text+0xa323e0
  a3376a:	48 c7 87 80 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x780],0x0	a33771: R_X86_64_32S	_nv043689rm
  a33775:	83 e1 1f             	and    ecx,0x1f
  a33778:	48 d3 ee             	shr    rsi,cl
  a3377b:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a3377e: R_X86_64_32S	_nv043959rm
  a33782:	83 e6 01             	and    esi,0x1
  a33785:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33788: R_X86_64_32S	.text+0xa31930
  a3378c:	48 0f 45 ce          	cmovne rcx,rsi
  a33790:	48 89 8f 70 07 00 00 	mov    QWORD PTR [rdi+0x770],rcx
  a33797:	89 d1                	mov    ecx,edx
  a33799:	be 00 00 00 03       	mov    esi,0x3000000
  a3379e:	83 e1 1f             	and    ecx,0x1f
  a337a1:	48 0f a3 ce          	bt     rsi,rcx
  a337a5:	0f 83 fd 06 00 00    	jae    a33ea8 <_nv003853rm+0x14d8>
  a337ab:	48 c7 87 88 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x788],0x0	a337b2: R_X86_64_32S	_nv043685rm
  a337b6:	be 00 00 00 ff       	mov    esi,0xff000000
  a337bb:	48 0f a3 ce          	bt     rsi,rcx
  a337bf:	0f 83 c5 06 00 00    	jae    a33e8a <_nv003853rm+0x14ba>
  a337c5:	48 c7 87 90 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x790],0x0	a337cc: R_X86_64_32S	_nv043807rm
  a337d0:	48 c7 87 98 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x798],0x0	a337d7: R_X86_64_32S	_nv043559rm
  a337db:	48 c7 87 a0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7a0],0x0	a337e2: R_X86_64_32S	.text+0xa32480
  a337e6:	48 c7 87 a8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7a8],0x0	a337ed: R_X86_64_32S	.text+0xa32490
  a337f1:	48 c7 87 b0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7b0],0x0	a337f8: R_X86_64_32S	_nv043750rm
  a337fc:	48 c7 87 b8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7b8],0x0	a33803: R_X86_64_32S	.text+0xa31950
  a33807:	48 85 c0             	test   rax,rax
  a3380a:	0f 85 40 06 00 00    	jne    a33e50 <_nv003853rm+0x1480>
  a33810:	83 e2 1f             	and    edx,0x1f
  a33813:	b8 00 00 00 3f       	mov    eax,0x3f000000
  a33818:	48 0f a3 d0          	bt     rax,rdx
  a3381c:	0f 83 2e 06 00 00    	jae    a33e50 <_nv003853rm+0x1480>
  a33822:	48 c7 87 c0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7c0],0x0	a33829: R_X86_64_32S	.text+0xa323f0
  a3382d:	48 c7 87 c8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7c8],0x0	a33834: R_X86_64_32S	.text+0xa31960
  a33838:	48 c7 c0 00 00 00 00 	mov    rax,0x0	a3383b: R_X86_64_32S	.text+0xa32420
  a3383f:	48 89 87 d0 07 00 00 	mov    QWORD PTR [rdi+0x7d0],rax
  a33846:	48 c7 87 d8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7d8],0x0	a3384d: R_X86_64_32S	_nv043862rm
  a33851:	48 c7 87 e0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7e0],0x0	a33858: R_X86_64_32S	_nv043924rm
  a3385c:	48 c7 47 50 00 00 00 00 	mov    QWORD PTR [rdi+0x50],0x0	a33860: R_X86_64_32S	.text+0xa31970
  a33864:	48 c7 47 60 00 00 00 00 	mov    QWORD PTR [rdi+0x60],0x0	a33868: R_X86_64_32S	.text+0xa31990
  a3386c:	48 c7 47 70 00 00 00 00 	mov    QWORD PTR [rdi+0x70],0x0	a33870: R_X86_64_32S	.text+0xa319b0
  a33874:	48 c7 87 88 00 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x88],0x0	a3387b: R_X86_64_32S	.text+0xa319d0
  a3387f:	48 c7 87 a0 00 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0xa0],0x0	a33886: R_X86_64_32S	.text+0xa319f0
  a3388a:	48 c7 87 b0 00 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0xb0],0x0	a33891: R_X86_64_32S	.text+0xa31a10
  a33895:	48 c7 87 a0 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1a0],0x0	a3389c: R_X86_64_32S	.text+0xa31a30
  a338a0:	48 c7 87 a8 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1a8],0x0	a338a7: R_X86_64_32S	.text+0xa31a50
  a338ab:	48 c7 87 b0 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1b0],0x0	a338b2: R_X86_64_32S	.text+0xa31a70
  a338b6:	48 c7 87 c0 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1c0],0x0	a338bd: R_X86_64_32S	.text+0xa31a90
  a338c1:	48 c7 87 c8 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1c8],0x0	a338c8: R_X86_64_32S	.text+0xa31ab0
  a338cc:	48 c7 87 f8 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1f8],0x0	a338d3: R_X86_64_32S	.text+0xa31ad0
  a338d7:	48 c7 87 00 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x200],0x0	a338de: R_X86_64_32S	.text+0xa31af0
  a338e2:	48 c7 87 08 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x208],0x0	a338e9: R_X86_64_32S	.text+0xa31b10
  a338ed:	48 c7 87 a0 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x2a0],0x0	a338f4: R_X86_64_32S	.text+0xa31b30
  a338f8:	48 c7 87 90 03 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x390],0x0	a338ff: R_X86_64_32S	.text+0xa31b50
  a33903:	48 c7 87 98 03 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x398],0x0	a3390a: R_X86_64_32S	.text+0xa31b70
  a3390e:	48 c7 87 a0 03 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x3a0],0x0	a33915: R_X86_64_32S	.text+0xa31b90
  a33919:	48 c7 87 a8 03 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x3a8],0x0	a33920: R_X86_64_32S	.text+0xa31bb0
  a33924:	48 c7 87 d8 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x2d8],0x0	a3392b: R_X86_64_32S	.text+0xa31bd0
  a3392f:	48 c7 87 a8 00 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0xa8],0x0	a33936: R_X86_64_32S	.text+0xa31bf0
  a3393a:	48 c7 87 d0 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1d0],0x0	a33941: R_X86_64_32S	.text+0xa31c10
  a33945:	48 c7 87 e0 01 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x1e0],0x0	a3394c: R_X86_64_32S	.text+0xa31c30
  a33950:	48 c7 87 90 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x290],0x0	a33957: R_X86_64_32S	.text+0xa31c50
  a3395b:	48 c7 87 a8 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x2a8],0x0	a33962: R_X86_64_32S	.text+0xa31c70
  a33966:	48 c7 87 b0 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x2b0],0x0	a3396d: R_X86_64_32S	.text+0xa31c90
  a33971:	48 c7 87 b8 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x2b8],0x0	a33978: R_X86_64_32S	.text+0xa31cb0
  a3397c:	48 c7 87 c0 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x2c0],0x0	a33983: R_X86_64_32S	.text+0xa31cd0
  a33987:	48 c7 87 d0 02 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x2d0],0x0	a3398e: R_X86_64_32S	.text+0xa31cf0
  a33992:	48 c7 87 d8 03 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x3d8],0x0	a33999: R_X86_64_32S	.text+0xa31d10
  a3399d:	48 c7 87 e8 03 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x3e8],0x0	a339a4: R_X86_64_32S	.text+0xa31d30
  a339a8:	48 c7 87 40 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x440],0x0	a339af: R_X86_64_32S	.text+0xa31d50
  a339b3:	48 c7 87 50 04 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x450],0x0	a339ba: R_X86_64_32S	.text+0xa31d70
  a339be:	48 c7 87 e8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7e8],0x0	a339c5: R_X86_64_32S	.text+0xa31d90
  a339c9:	48 c7 87 f0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7f0],0x0	a339d0: R_X86_64_32S	.text+0xa31db0
  a339d4:	48 c7 87 f8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7f8],0x0	a339db: R_X86_64_32S	.text+0xa31dd0
  a339df:	48 c7 87 00 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x800],0x0	a339e6: R_X86_64_32S	.text+0xa31df0
  a339ea:	48 c7 87 08 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x808],0x0	a339f1: R_X86_64_32S	.text+0xa31e10
  a339f5:	48 c7 87 10 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x810],0x0	a339fc: R_X86_64_32S	.text+0xa31e30
  a33a00:	48 c7 87 18 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x818],0x0	a33a07: R_X86_64_32S	.text+0xa31e50
  a33a0b:	48 c7 87 20 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x820],0x0	a33a12: R_X86_64_32S	.text+0xa31e70
  a33a16:	48 c7 87 28 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x828],0x0	a33a1d: R_X86_64_32S	.text+0xa31e90
  a33a21:	48 c7 87 30 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x830],0x0	a33a28: R_X86_64_32S	.text+0xa31eb0
  a33a2c:	48 c7 87 38 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x838],0x0	a33a33: R_X86_64_32S	.text+0xa31ed0
  a33a37:	48 c7 87 40 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x840],0x0	a33a3e: R_X86_64_32S	.text+0xa31ef0
  a33a42:	48 c7 87 48 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x848],0x0	a33a49: R_X86_64_32S	.text+0xa31f10
  a33a4d:	48 c7 87 50 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x850],0x0	a33a54: R_X86_64_32S	.text+0xa31f30
  a33a58:	48 c7 87 58 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x858],0x0	a33a5f: R_X86_64_32S	.text+0xa31f50
  a33a63:	48 c7 87 60 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x860],0x0	a33a6a: R_X86_64_32S	.text+0xa31f70
  a33a6e:	48 c7 87 68 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x868],0x0	a33a75: R_X86_64_32S	.text+0xa31f90
  a33a79:	48 c7 87 70 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x870],0x0	a33a80: R_X86_64_32S	.text+0xa31fb0
  a33a84:	48 c7 87 78 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x878],0x0	a33a8b: R_X86_64_32S	.text+0xa31fd0
  a33a8f:	48 c7 87 80 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x880],0x0	a33a96: R_X86_64_32S	.text+0xa31ff0
  a33a9a:	48 c7 87 88 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x888],0x0	a33aa1: R_X86_64_32S	.text+0xa32010
  a33aa5:	48 c7 87 90 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x890],0x0	a33aac: R_X86_64_32S	.text+0xa32030
  a33ab0:	48 c7 87 98 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x898],0x0	a33ab7: R_X86_64_32S	.text+0xa32050
  a33abb:	48 c7 87 a0 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8a0],0x0	a33ac2: R_X86_64_32S	.text+0xa32070
  a33ac6:	48 c7 87 a8 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8a8],0x0	a33acd: R_X86_64_32S	.text+0xa32090
  a33ad1:	48 c7 87 b0 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8b0],0x0	a33ad8: R_X86_64_32S	.text+0xa320b0
  a33adc:	48 c7 87 b8 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8b8],0x0	a33ae3: R_X86_64_32S	.text+0xa320d0
  a33ae7:	48 c7 87 c0 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8c0],0x0	a33aee: R_X86_64_32S	.text+0xa320f0
  a33af2:	48 c7 87 c8 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8c8],0x0	a33af9: R_X86_64_32S	.text+0xa32110
  a33afd:	48 c7 87 d0 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8d0],0x0	a33b04: R_X86_64_32S	.text+0xa32130
  a33b08:	48 c7 87 d8 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8d8],0x0	a33b0f: R_X86_64_32S	.text+0xa32150
  a33b13:	48 c7 87 e0 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8e0],0x0	a33b1a: R_X86_64_32S	.text+0xa32170
  a33b1e:	48 c7 87 e8 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8e8],0x0	a33b25: R_X86_64_32S	.text+0xa32190
  a33b29:	48 c7 87 f0 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8f0],0x0	a33b30: R_X86_64_32S	.text+0xa321b0
  a33b34:	48 c7 87 f8 08 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x8f8],0x0	a33b3b: R_X86_64_32S	.text+0xa321d0
  a33b3f:	48 c7 87 00 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x900],0x0	a33b46: R_X86_64_32S	.text+0xa321f0
  a33b4a:	48 c7 87 08 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x908],0x0	a33b51: R_X86_64_32S	.text+0xa32210
  a33b55:	48 c7 87 10 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x910],0x0	a33b5c: R_X86_64_32S	.text+0xa32230
  a33b60:	48 c7 87 18 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x918],0x0	a33b67: R_X86_64_32S	.text+0xa32250
  a33b6b:	48 c7 87 20 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x920],0x0	a33b72: R_X86_64_32S	.text+0xa32270
  a33b76:	48 c7 87 28 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x928],0x0	a33b7d: R_X86_64_32S	.text+0xa32290
  a33b81:	48 c7 87 30 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x930],0x0	a33b88: R_X86_64_32S	.text+0xa322b0
  a33b8c:	48 c7 87 38 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x938],0x0	a33b93: R_X86_64_32S	.text+0xa322d0
  a33b97:	48 c7 87 40 09 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x940],0x0	a33b9e: R_X86_64_32S	.text+0xa322f0
  a33ba2:	c3                   	ret    
  a33ba3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a33ba8:	89 d1                	mov    ecx,edx
  a33baa:	be 00 fc 00 00       	mov    esi,0xfc00
  a33baf:	83 e1 1f             	and    ecx,0x1f
  a33bb2:	48 0f a3 ce          	bt     rsi,rcx
  a33bb6:	0f 82 d4 04 00 00    	jb     a34090 <_nv003853rm+0x16c0>
  a33bbc:	be 00 00 f0 19       	mov    esi,0x19f00000
  a33bc1:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a33bc4: R_X86_64_32S	_nv043693rm
  a33bc8:	48 d3 ee             	shr    rsi,cl
  a33bcb:	83 e6 01             	and    esi,0x1
  a33bce:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33bd1: R_X86_64_32S	.text+0xa318a0
  a33bd5:	49 0f 45 f0          	cmovne rsi,r8
  a33bd9:	48 89 b7 78 05 00 00 	mov    QWORD PTR [rdi+0x578],rsi
  a33be0:	be ef 07 00 00       	mov    esi,0x7ef
  a33be5:	48 0f a3 ce          	bt     rsi,rcx
  a33be9:	0f 83 bb 04 00 00    	jae    a340aa <_nv003853rm+0x16da>
  a33bef:	48 c7 87 80 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x580],0x0	a33bf6: R_X86_64_32S	_nv043802rm
  a33bfa:	48 c7 87 88 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x588],0x0	a33c01: R_X86_64_32S	_nv043554rm
  a33c05:	48 c7 87 90 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x590],0x0	a33c0c: R_X86_64_32S	_nv043805rm
  a33c10:	be e0 07 00 00       	mov    esi,0x7e0
  a33c15:	48 c7 87 98 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x598],0x0	a33c1c: R_X86_64_32S	_nv043558rm
  a33c20:	48 0f a3 ce          	bt     rsi,rcx
  a33c24:	0f 83 67 f1 ff ff    	jae    a32d91 <_nv003853rm+0x3c1>
  a33c2a:	48 c7 87 a0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a0],0x0	a33c31: R_X86_64_32S	_nv043811rm
  a33c35:	48 c7 87 a8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a8],0x0	a33c3c: R_X86_64_32S	_nv043563rm
  a33c40:	e9 6b f1 ff ff       	jmp    a32db0 <_nv003853rm+0x3e0>
  a33c45:	0f 1f 00             	nop    DWORD PTR [rax]
  a33c48:	48 c7 87 c0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6c0],0x0	a33c4f: R_X86_64_32S	.text+0xa32530
  a33c53:	48 c7 87 c8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6c8],0x0	a33c5a: R_X86_64_32S	_nv043610rm
  a33c5e:	48 83 f8 01          	cmp    rax,0x1
  a33c62:	0f 85 2e f5 ff ff    	jne    a33196 <_nv003853rm+0x7c6>
  a33c68:	89 d1                	mov    ecx,edx
  a33c6a:	83 e1 1f             	and    ecx,0x1f
  a33c6d:	83 f9 1c             	cmp    ecx,0x1c
  a33c70:	0f 85 7d f7 ff ff    	jne    a333f3 <_nv003853rm+0xa23>
  a33c76:	e9 d5 02 00 00       	jmp    a33f50 <_nv003853rm+0x1580>
  a33c7b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a33c80:	48 c7 87 38 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x638],0x0	a33c87: R_X86_64_32S	_nv043756rm
  a33c8b:	48 c7 87 40 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x640],0x0	a33c92: R_X86_64_32S	_nv043581rm
  a33c96:	48 83 f8 01          	cmp    rax,0x1
  a33c9a:	74 34                	je     a33cd0 <_nv003853rm+0x1300>
  a33c9c:	48 c7 87 48 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x648],0x0	a33ca3: R_X86_64_32S	_nv043867rm
  a33ca7:	48 83 f8 01          	cmp    rax,0x1
  a33cab:	74 3c                	je     a33ce9 <_nv003853rm+0x1319>
  a33cad:	48 c7 87 50 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x650],0x0	a33cb4: R_X86_64_32S	.text+0xa323d0
  a33cb8:	48 c7 87 58 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x658],0x0	a33cbf: R_X86_64_32S	_nv043584rm
  a33cc3:	e9 c8 f3 ff ff       	jmp    a33090 <_nv003853rm+0x6c0>
  a33cc8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  a33cd0:	89 d1                	mov    ecx,edx
  a33cd2:	83 e1 1f             	and    ecx,0x1f
  a33cd5:	83 f9 1c             	cmp    ecx,0x1c
  a33cd8:	0f 84 72 04 00 00    	je     a34150 <_nv003853rm+0x1780>
  a33cde:	48 c7 87 48 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x648],0x0	a33ce5: R_X86_64_32S	_nv043867rm
  a33ce9:	89 d1                	mov    ecx,edx
  a33ceb:	41 b8 00 f8 f8 19    	mov    r8d,0x19f8f800
  a33cf1:	83 e1 1f             	and    ecx,0x1f
  a33cf4:	49 d3 e8             	shr    r8,cl
  a33cf7:	41 83 e0 01          	and    r8d,0x1
  a33cfb:	e9 15 f2 ff ff       	jmp    a32f15 <_nv003853rm+0x545>
  a33d00:	be 00 00 00 03       	mov    esi,0x3000000
  a33d05:	48 0f a3 ce          	bt     rsi,rcx
  a33d09:	0f 82 31 04 00 00    	jb     a34140 <_nv003853rm+0x1770>
  a33d0f:	be 00 00 00 1c       	mov    esi,0x1c000000
  a33d14:	48 0f a3 ce          	bt     rsi,rcx
  a33d18:	0f 83 f2 08 00 00    	jae    a34610 <_nv003853rm+0x1c40>
  a33d1e:	48 c7 87 00 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x700],0x0	a33d25: R_X86_64_32S	_nv043942rm
  a33d29:	48 c7 87 08 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x708],0x0	a33d30: R_X86_64_32S	.text+0xa32550
  a33d34:	48 c7 87 10 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x710],0x0	a33d3b: R_X86_64_32S	.text+0xa324d0
  a33d3f:	48 c7 87 18 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x718],0x0	a33d46: R_X86_64_32S	.text+0xa32610
  a33d4a:	48 c7 87 20 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x720],0x0	a33d51: R_X86_64_32S	.text+0xa32590
  a33d55:	48 c7 87 28 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x728],0x0	a33d5c: R_X86_64_32S	.text+0xa325a0
  a33d60:	48 c7 87 30 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x730],0x0	a33d67: R_X86_64_32S	.text+0xa325b0
  a33d6b:	48 85 c0             	test   rax,rax
  a33d6e:	0f 84 ee f4 ff ff    	je     a33262 <_nv003853rm+0x892>
  a33d74:	48 c7 87 38 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x738],0x0	a33d7b: R_X86_64_32S	_nv043613rm
  a33d7f:	48 83 f8 01          	cmp    rax,0x1
  a33d83:	0f 84 50 f7 ff ff    	je     a334d9 <_nv003853rm+0xb09>
  a33d89:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33d8c: R_X86_64_32S	.text+0xa325c0
  a33d90:	48 89 b7 40 07 00 00 	mov    QWORD PTR [rdi+0x740],rsi
  a33d97:	e9 7c f9 ff ff       	jmp    a33718 <_nv003853rm+0xd48>
  a33d9c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  a33da0:	48 c7 87 98 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x698],0x0	a33da7: R_X86_64_32S	_nv043586rm
  a33dab:	48 c7 87 a0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a0],0x0	a33db2: R_X86_64_32S	_nv044069rm
  a33db6:	89 d1                	mov    ecx,edx
  a33db8:	83 e1 1f             	and    ecx,0x1f
  a33dbb:	e9 50 f3 ff ff       	jmp    a33110 <_nv003853rm+0x740>
  a33dc0:	48 c7 87 80 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x580],0x0	a33dc7: R_X86_64_32S	.text+0xa318b0
  a33dcb:	48 c7 87 88 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x588],0x0	a33dd2: R_X86_64_32S	.text+0xa318c0
  a33dd6:	48 c7 87 90 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x590],0x0	a33ddd: R_X86_64_32S	.text+0xa324b0
  a33de1:	48 c7 87 98 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x598],0x0	a33de8: R_X86_64_32S	.text+0xa32430
  a33dec:	e9 a0 ef ff ff       	jmp    a32d91 <_nv003853rm+0x3c1>
  a33df1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  a33df8:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a33dfb: R_X86_64_32S	.text+0xa32450
  a33dff:	e9 bb ee ff ff       	jmp    a32cbf <_nv003853rm+0x2ef>
  a33e04:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  a33e08:	48 c7 87 98 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x698],0x0	a33e0f: R_X86_64_32S	_nv043586rm
  a33e13:	48 c7 87 a0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a0],0x0	a33e1a: R_X86_64_32S	_nv044069rm
  a33e1e:	48 85 c0             	test   rax,rax
  a33e21:	74 93                	je     a33db6 <_nv003853rm+0x13e6>
  a33e23:	48 c7 87 a8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a8],0x0	a33e2a: R_X86_64_32S	_nv043949rm
  a33e2e:	48 83 f8 01          	cmp    rax,0x1
  a33e32:	0f 85 fc f2 ff ff    	jne    a33134 <_nv003853rm+0x764>
  a33e38:	e9 40 f5 ff ff       	jmp    a3337d <_nv003853rm+0x9ad>
  a33e3d:	0f 1f 00             	nop    DWORD PTR [rax]
  a33e40:	48 c7 87 b8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7b8],0x0	a33e47: R_X86_64_32S	_nv043873rm
  a33e4b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a33e50:	48 c7 87 c0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7c0],0x0	a33e57: R_X86_64_32S	_nv043761rm
  a33e5b:	e9 cd f9 ff ff       	jmp    a3382d <_nv003853rm+0xe5d>
  a33e60:	48 c7 87 78 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x778],0x0	a33e67: R_X86_64_32S	.text+0xa323e0
  a33e6b:	48 c7 87 80 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x780],0x0	a33e72: R_X86_64_32S	_nv043689rm
  a33e76:	48 85 c0             	test   rax,rax
  a33e79:	0f 84 18 f9 ff ff    	je     a33797 <_nv003853rm+0xdc7>
  a33e7f:	48 c7 87 88 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x788],0x0	a33e86: R_X86_64_32S	.text+0xa324c0
  a33e8a:	48 c7 87 90 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x790],0x0	a33e91: R_X86_64_32S	.text+0xa32580
  a33e95:	48 c7 87 98 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x798],0x0	a33e9c: R_X86_64_32S	.text+0xa31940
  a33ea0:	e9 36 f9 ff ff       	jmp    a337db <_nv003853rm+0xe0b>
  a33ea5:	0f 1f 00             	nop    DWORD PTR [rax]
  a33ea8:	be 00 00 00 fc       	mov    esi,0xfc000000
  a33ead:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a33eb0: R_X86_64_32S	_nv043686rm
  a33eb4:	48 d3 ee             	shr    rsi,cl
  a33eb7:	83 e6 01             	and    esi,0x1
  a33eba:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33ebd: R_X86_64_32S	.text+0xa324c0
  a33ec1:	49 0f 45 f0          	cmovne rsi,r8
  a33ec5:	48 89 b7 88 07 00 00 	mov    QWORD PTR [rdi+0x788],rsi
  a33ecc:	e9 e5 f8 ff ff       	jmp    a337b6 <_nv003853rm+0xde6>
  a33ed1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  a33ed8:	48 c7 87 40 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x740],0x0	a33edf: R_X86_64_32S	_nv043655rm
  a33ee3:	48 c7 87 48 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x748],0x0	a33eea: R_X86_64_32S	.text+0xa325d0
  a33eee:	e9 30 f8 ff ff       	jmp    a33723 <_nv003853rm+0xd53>
  a33ef3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a33ef8:	48 c7 87 80 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x780],0x0	a33eff: R_X86_64_32S	_nv043691rm
  a33f03:	b8 ef 07 00 00       	mov    eax,0x7ef
  a33f08:	48 d3 e8             	shr    rax,cl
  a33f0b:	83 e0 01             	and    eax,0x1
  a33f0e:	0f 84 c1 f6 ff ff    	je     a335d5 <_nv003853rm+0xc05>
  a33f14:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a33f17: R_X86_64_32S	_nv043807rm
  a33f1b:	48 c7 87 88 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x788],0x0	a33f22: R_X86_64_32S	_nv043686rm
  a33f26:	48 89 b7 90 07 00 00 	mov    QWORD PTR [rdi+0x790],rsi
  a33f2d:	48 85 c0             	test   rax,rax
  a33f30:	0f 85 c1 f6 ff ff    	jne    a335f7 <_nv003853rm+0xc27>
  a33f36:	48 c7 87 98 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x798],0x0	a33f3d: R_X86_64_32S	.text+0xa31940
  a33f41:	89 d1                	mov    ecx,edx
  a33f43:	83 e1 1f             	and    ecx,0x1f
  a33f46:	e9 b7 f6 ff ff       	jmp    a33602 <_nv003853rm+0xc32>
  a33f4b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a33f50:	48 c7 87 d0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d0],0x0	a33f57: R_X86_64_32S	_nv043846rm
  a33f5b:	48 c7 87 d8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6d8],0x0	a33f62: R_X86_64_32S	_nv043517rm
  a33f66:	83 f9 0a             	cmp    ecx,0xa
  a33f69:	0f 84 a3 f4 ff ff    	je     a33412 <_nv003853rm+0xa42>
  a33f6f:	be e0 03 00 00       	mov    esi,0x3e0
  a33f74:	48 0f a3 ce          	bt     rsi,rcx
  a33f78:	0f 83 92 04 00 00    	jae    a34410 <_nv003853rm+0x1a40>
  a33f7e:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a33f85: R_X86_64_32S	_nv043703rm
  a33f89:	83 f9 03             	cmp    ecx,0x3
  a33f8c:	0f 84 94 f4 ff ff    	je     a33426 <_nv003853rm+0xa56>
  a33f92:	83 f9 0a             	cmp    ecx,0xa
  a33f95:	0f 85 05 07 00 00    	jne    a346a0 <_nv003853rm+0x1cd0>
  a33f9b:	48 c7 87 e8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e8],0x0	a33fa2: R_X86_64_32S	_nv043635rm
  a33fa6:	be 00 03 00 00       	mov    esi,0x300
  a33fab:	48 0f a3 ce          	bt     rsi,rcx
  a33faf:	0f 82 8b f4 ff ff    	jb     a33440 <_nv003853rm+0xa70>
  a33fb5:	be e0 00 00 00       	mov    esi,0xe0
  a33fba:	48 0f a3 ce          	bt     rsi,rcx
  a33fbe:	0f 83 24 f2 ff ff    	jae    a331e8 <_nv003853rm+0x818>
  a33fc4:	48 c7 87 f0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6f0],0x0	a33fcb: R_X86_64_32S	_nv043614rm
  a33fcf:	89 d1                	mov    ecx,edx
  a33fd1:	48 c7 87 f8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6f8],0x0	a33fd8: R_X86_64_32S	_nv043623rm
  a33fdc:	83 e1 1f             	and    ecx,0x1f
  a33fdf:	83 f9 03             	cmp    ecx,0x3
  a33fe2:	0f 84 7c f4 ff ff    	je     a33464 <_nv003853rm+0xa94>
  a33fe8:	83 f9 0a             	cmp    ecx,0xa
  a33feb:	0f 85 5f 06 00 00    	jne    a34650 <_nv003853rm+0x1c80>
  a33ff1:	48 c7 87 00 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x700],0x0	a33ff8: R_X86_64_32S	_nv043940rm
  a33ffc:	be 00 f8 08 00       	mov    esi,0x8f800
  a34001:	48 d3 ee             	shr    rsi,cl
  a34004:	83 e6 01             	and    esi,0x1
  a34007:	83 f9 1c             	cmp    ecx,0x1c
  a3400a:	0f 84 73 f4 ff ff    	je     a33483 <_nv003853rm+0xab3>
  a34010:	48 85 f6             	test   rsi,rsi
  a34013:	0f 84 a7 02 00 00    	je     a342c0 <_nv003853rm+0x18f0>
  a34019:	41 b8 00 f8 00 00    	mov    r8d,0xf800
  a3401f:	48 c7 87 08 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x708],0x0	a34026: R_X86_64_32S	_nv043632rm
  a3402a:	48 c7 87 10 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x710],0x0	a34031: R_X86_64_32S	_nv043937rm
  a34035:	49 0f a3 c8          	bt     r8,rcx
  a34039:	0f 83 49 03 00 00    	jae    a34388 <_nv003853rm+0x19b8>
  a3403f:	48 c7 87 18 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x718],0x0	a34046: R_X86_64_32S	_nv043647rm
  a3404a:	48 c7 87 20 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x720],0x0	a34051: R_X86_64_32S	_nv043627rm
  a34055:	48 c7 87 28 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x728],0x0	a3405c: R_X86_64_32S	_nv043643rm
  a34060:	48 85 f6             	test   rsi,rsi
  a34063:	0f 85 5a f4 ff ff    	jne    a334c3 <_nv003853rm+0xaf3>
  a34069:	be 00 00 f0 09       	mov    esi,0x9f00000
  a3406e:	48 0f a3 ce          	bt     rsi,rcx
  a34072:	0f 82 64 05 00 00    	jb     a345dc <_nv003853rm+0x1c0c>
  a34078:	48 c7 87 30 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x730],0x0	a3407f: R_X86_64_32S	.text+0xa325b0
  a34083:	e9 ec fc ff ff       	jmp    a33d74 <_nv003853rm+0x13a4>
  a34088:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  a34090:	48 c7 87 78 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x578],0x0	a34097: R_X86_64_32S	_nv043692rm
  a3409b:	be ef 07 00 00       	mov    esi,0x7ef
  a340a0:	48 0f a3 ce          	bt     rsi,rcx
  a340a4:	0f 82 45 fb ff ff    	jb     a33bef <_nv003853rm+0x121f>
  a340aa:	48 c7 87 80 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x580],0x0	a340b1: R_X86_64_32S	.text+0xa318b0
  a340b5:	89 d1                	mov    ecx,edx
  a340b7:	48 c7 87 88 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x588],0x0	a340be: R_X86_64_32S	.text+0xa318c0
  a340c2:	83 e1 1f             	and    ecx,0x1f
  a340c5:	48 0f a3 ce          	bt     rsi,rcx
  a340c9:	0f 82 36 fb ff ff    	jb     a33c05 <_nv003853rm+0x1235>
  a340cf:	48 c7 87 90 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x590],0x0	a340d6: R_X86_64_32S	.text+0xa324b0
  a340da:	be e0 07 00 00       	mov    esi,0x7e0
  a340df:	48 c7 87 98 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x598],0x0	a340e6: R_X86_64_32S	.text+0xa32430
  a340ea:	48 0f a3 ce          	bt     rsi,rcx
  a340ee:	0f 82 36 fb ff ff    	jb     a33c2a <_nv003853rm+0x125a>
  a340f4:	48 c7 87 a0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a0],0x0	a340fb: R_X86_64_32S	.text+0xa324a0
  a340ff:	48 c7 87 a8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5a8],0x0	a34106: R_X86_64_32S	.text+0xa32440
  a3410a:	e9 a1 ec ff ff       	jmp    a32db0 <_nv003853rm+0x3e0>
  a3410f:	90                   	nop
  a34110:	48 c7 87 a0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6a0],0x0	a34117: R_X86_64_32S	_nv044067rm
  a3411b:	e9 52 f2 ff ff       	jmp    a33372 <_nv003853rm+0x9a2>
  a34120:	48 c7 87 c0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5c0],0x0	a34127: R_X86_64_32S	_nv043927rm
  a3412b:	e9 c4 ec ff ff       	jmp    a32df4 <_nv003853rm+0x424>
  a34130:	48 c7 87 e8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e8],0x0	a34137: R_X86_64_32S	_nv043636rm
  a3413b:	e9 a8 f0 ff ff       	jmp    a331e8 <_nv003853rm+0x818>
  a34140:	48 c7 87 00 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x700],0x0	a34147: R_X86_64_32S	_nv043941rm
  a3414b:	e9 d9 fb ff ff       	jmp    a33d29 <_nv003853rm+0x1359>
  a34150:	41 b8 00 f8 f8 19    	mov    r8d,0x19f8f800
  a34156:	49 d3 e8             	shr    r8,cl
  a34159:	41 83 e0 01          	and    r8d,0x1
  a3415d:	e9 a8 ed ff ff       	jmp    a32f0a <_nv003853rm+0x53a>
  a34162:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  a34168:	b8 00 fc f8 19       	mov    eax,0x19f8fc00
  a3416d:	48 c7 c2 00 00 00 00 	mov    rdx,0x0	a34170: R_X86_64_32S	_nv043749rm
  a34174:	48 d3 e8             	shr    rax,cl
  a34177:	a8 01                	test   al,0x1
  a34179:	48 c7 c0 00 00 00 00 	mov    rax,0x0	a3417c: R_X86_64_32S	_nv043750rm
  a34180:	48 0f 45 c2          	cmovne rax,rdx
  a34184:	48 89 87 b0 07 00 00 	mov    QWORD PTR [rdi+0x7b0],rax
  a3418b:	b8 00 00 00 10       	mov    eax,0x10000000
  a34190:	48 d3 e8             	shr    rax,cl
  a34193:	83 e0 01             	and    eax,0x1
  a34196:	83 f9 0a             	cmp    ecx,0xa
  a34199:	0f 84 d3 f4 ff ff    	je     a33672 <_nv003853rm+0xca2>
  a3419f:	48 85 c0             	test   rax,rax
  a341a2:	0f 84 b8 00 00 00    	je     a34260 <_nv003853rm+0x1890>
  a341a8:	48 c7 87 b8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7b8],0x0	a341af: R_X86_64_32S	_nv043874rm
  a341b3:	e9 ce f4 ff ff       	jmp    a33686 <_nv003853rm+0xcb6>
  a341b8:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  a341c0:	be 00 f8 f8 19       	mov    esi,0x19f8f800
  a341c5:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a341c8: R_X86_64_32S	_nv043843rm
  a341cc:	48 d3 ee             	shr    rsi,cl
  a341cf:	83 e6 01             	and    esi,0x1
  a341d2:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a341d5: R_X86_64_32S	.text+0xa32520
  a341d9:	49 0f 45 f0          	cmovne rsi,r8
  a341dd:	48 89 b7 b8 06 00 00 	mov    QWORD PTR [rdi+0x6b8],rsi
  a341e4:	e9 d7 f1 ff ff       	jmp    a333c0 <_nv003853rm+0x9f0>
  a341e9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  a341f0:	be 00 f8 08 00       	mov    esi,0x8f800
  a341f5:	48 0f a3 ce          	bt     rsi,rcx
  a341f9:	0f 83 91 00 00 00    	jae    a34290 <_nv003853rm+0x18c0>
  a341ff:	48 c7 87 50 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x750],0x0	a34206: R_X86_64_32S	_nv043666rm
  a3420a:	48 c7 87 58 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x758],0x0	a34211: R_X86_64_32S	_nv043662rm
  a34215:	be 00 00 f0 01       	mov    esi,0x1f00000
  a3421a:	48 0f a3 ce          	bt     rsi,rcx
  a3421e:	0f 82 31 01 00 00    	jb     a34355 <_nv003853rm+0x1985>
  a34224:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  a34228:	48 c7 87 60 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x760],0x0	a3422f: R_X86_64_32S	.text+0xa323c0
  a34233:	be e0 ff f8 19       	mov    esi,0x19f8ffe0
  a34238:	48 0f a3 ce          	bt     rsi,rcx
  a3423c:	0f 82 08 f3 ff ff    	jb     a3354a <_nv003853rm+0xb7a>
  a34242:	48 c7 87 68 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x768],0x0	a34249: R_X86_64_32S	_nv043710rm
  a3424d:	48 c7 87 70 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x770],0x0	a34254: R_X86_64_32S	_nv043959rm
  a34258:	e9 0d f3 ff ff       	jmp    a3356a <_nv003853rm+0xb9a>
  a3425d:	0f 1f 00             	nop    DWORD PTR [rax]
  a34260:	b8 00 f8 f8 09       	mov    eax,0x9f8f800
  a34265:	48 0f a3 c8          	bt     rax,rcx
  a34269:	0f 82 d1 fb ff ff    	jb     a33e40 <_nv003853rm+0x1470>
  a3426f:	48 c7 87 b8 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7b8],0x0	a34276: R_X86_64_32S	.text+0xa31950
  a3427a:	48 c7 87 c0 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x7c0],0x0	a34281: R_X86_64_32S	_nv043761rm
  a34285:	e9 a3 f5 ff ff       	jmp    a3382d <_nv003853rm+0xe5d>
  a3428a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  a34290:	be 00 00 f0 09       	mov    esi,0x9f00000
  a34295:	48 0f a3 ce          	bt     rsi,rcx
  a34299:	0f 82 91 00 00 00    	jb     a34330 <_nv003853rm+0x1960>
  a3429f:	48 c7 87 50 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x750],0x0	a342a6: R_X86_64_32S	.text+0xa325e0
  a342aa:	48 c7 87 58 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x758],0x0	a342b1: R_X86_64_32S	.text+0xa32630
  a342b5:	e9 5b ff ff ff       	jmp    a34215 <_nv003853rm+0x1845>
  a342ba:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
  a342c0:	41 b8 00 00 f0 09    	mov    r8d,0x9f00000
  a342c6:	49 c7 c1 00 00 00 00 	mov    r9,0x0	a342c9: R_X86_64_32S	_nv043631rm
  a342cd:	49 d3 e8             	shr    r8,cl
  a342d0:	41 83 e0 01          	and    r8d,0x1
  a342d4:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a342d7: R_X86_64_32S	.text+0xa32550
  a342db:	4d 0f 45 c1          	cmovne r8,r9
  a342df:	4c 89 87 08 07 00 00 	mov    QWORD PTR [rdi+0x708],r8
  a342e6:	0f 85 b4 02 00 00    	jne    a345a0 <_nv003853rm+0x1bd0>
  a342ec:	41 b8 00 f8 00 00    	mov    r8d,0xf800
  a342f2:	48 c7 87 10 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x710],0x0	a342f9: R_X86_64_32S	.text+0xa324d0
  a342fd:	49 0f a3 c8          	bt     r8,rcx
  a34301:	0f 82 d1 00 00 00    	jb     a343d8 <_nv003853rm+0x1a08>
  a34307:	48 c7 87 18 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x718],0x0	a3430e: R_X86_64_32S	.text+0xa32610
  a34312:	48 c7 87 20 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x720],0x0	a34319: R_X86_64_32S	.text+0xa32590
  a3431d:	48 c7 87 28 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x728],0x0	a34324: R_X86_64_32S	.text+0xa325a0
  a34328:	e9 4b fd ff ff       	jmp    a34078 <_nv003853rm+0x16a8>
  a3432d:	0f 1f 00             	nop    DWORD PTR [rax]
  a34330:	48 c7 87 50 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x750],0x0	a34337: R_X86_64_32S	_nv043665rm
  a3433b:	be 00 00 f0 01       	mov    esi,0x1f00000
  a34340:	48 c7 87 58 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x758],0x0	a34347: R_X86_64_32S	_nv043661rm
  a3434b:	48 0f a3 ce          	bt     rsi,rcx
  a3434f:	0f 83 d3 fe ff ff    	jae    a34228 <_nv003853rm+0x1858>
  a34355:	48 c7 87 60 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x760],0x0	a3435c: R_X86_64_32S	_nv043620rm
  a34360:	e9 d6 f1 ff ff       	jmp    a3353b <_nv003853rm+0xb6b>
  a34365:	0f 1f 00             	nop    DWORD PTR [rax]
  a34368:	48 83 f8 01          	cmp    rax,0x1
  a3436c:	0f 84 e4 f0 ff ff    	je     a33456 <_nv003853rm+0xa86>
  a34372:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a34375: R_X86_64_32S	.text+0xa32400
  a34379:	48 89 b7 00 07 00 00 	mov    QWORD PTR [rdi+0x700],rsi
  a34380:	e9 a4 f9 ff ff       	jmp    a33d29 <_nv003853rm+0x1359>
  a34385:	0f 1f 00             	nop    DWORD PTR [rax]
  a34388:	48 c7 87 20 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x720],0x0	a3438f: R_X86_64_32S	_nv043627rm
  a34393:	be 00 00 f0 09       	mov    esi,0x9f00000
  a34398:	48 d3 ee             	shr    rsi,cl
  a3439b:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a3439e: R_X86_64_32S	_nv043646rm
  a343a2:	83 e6 01             	and    esi,0x1
  a343a5:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a343a8: R_X86_64_32S	.text+0xa32610
  a343ac:	48 0f 44 ce          	cmove  rcx,rsi
  a343b0:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a343b3: R_X86_64_32S	.text+0xa325a0
  a343b7:	48 89 8f 18 07 00 00 	mov    QWORD PTR [rdi+0x718],rcx
  a343be:	48 c7 c1 00 00 00 00 	mov    rcx,0x0	a343c1: R_X86_64_32S	_nv043642rm
  a343c5:	48 0f 44 ce          	cmove  rcx,rsi
  a343c9:	48 89 8f 28 07 00 00 	mov    QWORD PTR [rdi+0x728],rcx
  a343d0:	e9 ee f0 ff ff       	jmp    a334c3 <_nv003853rm+0xaf3>
  a343d5:	0f 1f 00             	nop    DWORD PTR [rax]
  a343d8:	41 b8 00 00 f0 09    	mov    r8d,0x9f00000
  a343de:	49 c7 c1 00 00 00 00 	mov    r9,0x0	a343e1: R_X86_64_32S	.text+0xa32590
  a343e5:	48 c7 87 18 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x718],0x0	a343ec: R_X86_64_32S	_nv043647rm
  a343f0:	49 d3 e8             	shr    r8,cl
  a343f3:	41 83 e0 01          	and    r8d,0x1
  a343f7:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a343fa: R_X86_64_32S	_nv043626rm
  a343fe:	4d 0f 44 c1          	cmove  r8,r9
  a34402:	4c 89 87 20 07 00 00 	mov    QWORD PTR [rdi+0x720],r8
  a34409:	e9 47 fc ff ff       	jmp    a34055 <_nv003853rm+0x1685>
  a3440e:	66 90                	xchg   ax,ax
  a34410:	be 00 f8 f8 19       	mov    esi,0x19f8f800
  a34415:	48 0f a3 ce          	bt     rsi,rcx
  a34419:	73 15                	jae    a34430 <_nv003853rm+0x1a60>
  a3441b:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a34422: R_X86_64_32S	_nv043700rm
  a34426:	e9 f2 ef ff ff       	jmp    a3341d <_nv003853rm+0xa4d>
  a3442b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a34430:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a34437: R_X86_64_32S	_nv043702rm
  a3443b:	89 d1                	mov    ecx,edx
  a3443d:	83 e1 1f             	and    ecx,0x1f
  a34440:	e9 d8 ef ff ff       	jmp    a3341d <_nv003853rm+0xa4d>
  a34445:	0f 1f 00             	nop    DWORD PTR [rax]
  a34448:	48 c7 87 60 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x660],0x0	a3444f: R_X86_64_32S	_nv044072rm
  a34453:	be e8 07 00 00       	mov    esi,0x7e8
  a34458:	48 c7 87 68 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x668],0x0
  a34463:	48 0f a3 ce          	bt     rsi,rcx
  a34467:	48 c7 87 70 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x670],0x0	a3446e: R_X86_64_32S	.text+0xa32370
  a34472:	0f 82 d8 00 00 00    	jb     a34550 <_nv003853rm+0x1b80>
  a34478:	48 c7 87 78 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x678],0x0	a3447f: R_X86_64_32S	_nv043509rm
  a34483:	e9 19 eb ff ff       	jmp    a32fa1 <_nv003853rm+0x5d1>
  a34488:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  a34490:	48 c7 87 d8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5d8],0x0	a34497: R_X86_64_32S	.text+0xa318d0
  a3449b:	be e0 03 00 00       	mov    esi,0x3e0
  a344a0:	48 0f a3 ce          	bt     rsi,rcx
  a344a4:	0f 82 b9 e9 ff ff    	jb     a32e63 <_nv003853rm+0x493>
  a344aa:	be 0f fc f0 01       	mov    esi,0x1f0fc0f
  a344af:	49 c7 c1 00 00 00 00 	mov    r9,0x0	a344b2: R_X86_64_32S	_nv043572rm
  a344b6:	48 c7 87 e0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5e0],0x0	a344bd: R_X86_64_32S	.text+0xa318e0
  a344c1:	48 c7 87 e8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5e8],0x0	a344c8: R_X86_64_32S	.text+0xa325f0
  a344cc:	48 d3 ee             	shr    rsi,cl
  a344cf:	48 c7 87 f0 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5f0],0x0	a344d6: R_X86_64_32S	.text+0xa32600
  a344da:	83 e6 01             	and    esi,0x1
  a344dd:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a344e0: R_X86_64_32S	.text+0xa32450
  a344e4:	48 c7 87 f8 05 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x5f8],0x0	a344eb: R_X86_64_32S	.text+0xa318f0
  a344ef:	49 0f 45 f1          	cmovne rsi,r9
  a344f3:	48 c7 87 00 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x600],0x0	a344fa: R_X86_64_32S	.text+0xa31900
  a344fe:	48 c7 87 08 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x608],0x0	a34505: R_X86_64_32S	.text+0xa31910
  a34509:	48 89 b7 10 06 00 00 	mov    QWORD PTR [rdi+0x610],rsi
  a34510:	48 c7 87 18 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x618],0x0	a34517: R_X86_64_32S	.text+0xa32460
  a3451b:	48 c7 87 20 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x620],0x0	a34522: R_X86_64_32S	.text+0xa324e0
  a34526:	48 c7 87 28 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x628],0x0	a3452d: R_X86_64_32S	.text+0xa32470
  a34531:	e9 9b e9 ff ff       	jmp    a32ed1 <_nv003853rm+0x501>
  a34536:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  a34540:	48 c7 87 80 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x680],0x0	a34547: R_X86_64_32S	_nv043717rm
  a3454b:	e9 77 eb ff ff       	jmp    a330c7 <_nv003853rm+0x6f7>
  a34550:	48 c7 87 78 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x678],0x0	a34557: R_X86_64_32S	_nv043510rm
  a3455b:	e9 41 ea ff ff       	jmp    a32fa1 <_nv003853rm+0x5d1>
  a34560:	83 f9 0a             	cmp    ecx,0xa
  a34563:	0f 85 87 01 00 00    	jne    a346f0 <_nv003853rm+0x1d20>
  a34569:	48 c7 87 40 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x740],0x0	a34570: R_X86_64_32S	_nv043652rm
  a34574:	e9 84 ef ff ff       	jmp    a334fd <_nv003853rm+0xb2d>
  a34579:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  a34580:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a34587: R_X86_64_32S	_nv043702rm
  a3458b:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a3458e: R_X86_64_32S	.text+0xa31920
  a34592:	48 89 b7 e8 06 00 00 	mov    QWORD PTR [rdi+0x6e8],rsi
  a34599:	e9 4a ec ff ff       	jmp    a331e8 <_nv003853rm+0x818>
  a3459e:	66 90                	xchg   ax,ax
  a345a0:	41 b8 00 f8 00 00    	mov    r8d,0xf800
  a345a6:	48 c7 87 10 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x710],0x0	a345ad: R_X86_64_32S	_nv043936rm
  a345b1:	49 0f a3 c8          	bt     r8,rcx
  a345b5:	0f 82 1d fe ff ff    	jb     a343d8 <_nv003853rm+0x1a08>
  a345bb:	48 c7 87 18 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x718],0x0	a345c2: R_X86_64_32S	_nv043646rm
  a345c6:	48 c7 87 20 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x720],0x0	a345cd: R_X86_64_32S	_nv043626rm
  a345d1:	48 c7 87 28 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x728],0x0	a345d8: R_X86_64_32S	_nv043642rm
  a345dc:	48 c7 87 30 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x730],0x0	a345e3: R_X86_64_32S	_nv043617rm
  a345e7:	e9 e2 ee ff ff       	jmp    a334ce <_nv003853rm+0xafe>
  a345ec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  a345f0:	41 b8 00 00 00 c0    	mov    r8d,0xc0000000
  a345f6:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a345f9: R_X86_64_32S	_nv043639rm
  a345fd:	49 0f a3 c8          	bt     r8,rcx
  a34601:	72 8f                	jb     a34592 <_nv003853rm+0x1bc2>
  a34603:	e9 83 ff ff ff       	jmp    a3458b <_nv003853rm+0x1bbb>
  a34608:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  a34610:	41 b8 00 00 00 c0    	mov    r8d,0xc0000000
  a34616:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a34619: R_X86_64_32S	_nv043944rm
  a3461d:	49 0f a3 c8          	bt     r8,rcx
  a34621:	0f 82 52 fd ff ff    	jb     a34379 <_nv003853rm+0x19a9>
  a34627:	e9 46 fd ff ff       	jmp    a34372 <_nv003853rm+0x19a2>
  a3462c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  a34630:	41 b8 00 00 00 c0    	mov    r8d,0xc0000000
  a34636:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a34639: R_X86_64_32S	_nv043656rm
  a3463d:	49 0f a3 c8          	bt     r8,rcx
  a34641:	0f 82 49 f7 ff ff    	jb     a33d90 <_nv003853rm+0x13c0>
  a34647:	e9 3d f7 ff ff       	jmp    a33d89 <_nv003853rm+0x13b9>
  a3464c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  a34650:	be e0 03 00 00       	mov    esi,0x3e0
  a34655:	48 0f a3 ce          	bt     rsi,rcx
  a34659:	73 15                	jae    a34670 <_nv003853rm+0x1ca0>
  a3465b:	48 c7 87 00 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x700],0x0	a34662: R_X86_64_32S	_nv043946rm
  a34666:	e9 04 ee ff ff       	jmp    a3346f <_nv003853rm+0xa9f>
  a3466b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a34670:	be 07 00 00 00       	mov    esi,0x7
  a34675:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a34678: R_X86_64_32S	_nv043944rm
  a3467c:	48 d3 ee             	shr    rsi,cl
  a3467f:	83 e6 01             	and    esi,0x1
  a34682:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a34685: R_X86_64_32S	.text+0xa32400
  a34689:	49 0f 45 f0          	cmovne rsi,r8
  a3468d:	48 89 b7 00 07 00 00 	mov    QWORD PTR [rdi+0x700],rsi
  a34694:	e9 d6 ed ff ff       	jmp    a3346f <_nv003853rm+0xa9f>
  a34699:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  a346a0:	be e0 03 00 00       	mov    esi,0x3e0
  a346a5:	48 0f a3 ce          	bt     rsi,rcx
  a346a9:	73 15                	jae    a346c0 <_nv003853rm+0x1cf0>
  a346ab:	48 c7 87 e8 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e8],0x0	a346b2: R_X86_64_32S	_nv043641rm
  a346b6:	e9 76 ed ff ff       	jmp    a33431 <_nv003853rm+0xa61>
  a346bb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a346c0:	be 07 00 00 00       	mov    esi,0x7
  a346c5:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a346c8: R_X86_64_32S	_nv043639rm
  a346cc:	48 d3 ee             	shr    rsi,cl
  a346cf:	83 e6 01             	and    esi,0x1
  a346d2:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a346d5: R_X86_64_32S	.text+0xa31920
  a346d9:	49 0f 45 f0          	cmovne rsi,r8
  a346dd:	48 89 b7 e8 06 00 00 	mov    QWORD PTR [rdi+0x6e8],rsi
  a346e4:	e9 48 ed ff ff       	jmp    a33431 <_nv003853rm+0xa61>
  a346e9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  a346f0:	48 85 f6             	test   rsi,rsi
  a346f3:	74 13                	je     a34708 <_nv003853rm+0x1d38>
  a346f5:	48 c7 87 40 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x740],0x0	a346fc: R_X86_64_32S	_nv043659rm
  a34700:	e9 01 ee ff ff       	jmp    a33506 <_nv003853rm+0xb36>
  a34705:	0f 1f 00             	nop    DWORD PTR [rax]
  a34708:	be e0 00 00 00       	mov    esi,0xe0
  a3470d:	48 0f a3 ce          	bt     rsi,rcx
  a34711:	73 0d                	jae    a34720 <_nv003853rm+0x1d50>
  a34713:	48 c7 87 40 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x740],0x0	a3471a: R_X86_64_32S	_nv043658rm
  a3471e:	eb 43                	jmp    a34763 <_nv003853rm+0x1d93>
  a34720:	be 07 00 00 00       	mov    esi,0x7
  a34725:	49 c7 c0 00 00 00 00 	mov    r8,0x0	a34728: R_X86_64_32S	_nv043656rm
  a3472c:	48 c7 87 48 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x748],0x0	a34733: R_X86_64_32S	.text+0xa325d0
  a34737:	48 d3 ee             	shr    rsi,cl
  a3473a:	83 e6 01             	and    esi,0x1
  a3473d:	48 c7 c6 00 00 00 00 	mov    rsi,0x0	a34740: R_X86_64_32S	.text+0xa325c0
  a34744:	49 0f 45 f0          	cmovne rsi,r8
  a34748:	48 89 b7 40 07 00 00 	mov    QWORD PTR [rdi+0x740],rsi
  a3474f:	e9 bd ed ff ff       	jmp    a33511 <_nv003853rm+0xb41>
  a34754:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  a34758:	be e0 00 00 00       	mov    esi,0xe0
  a3475d:	48 0f a3 ce          	bt     rsi,rcx
  a34761:	73 2e                	jae    a34791 <_nv003853rm+0x1dc1>
  a34763:	48 c7 87 48 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x748],0x0	a3476a: R_X86_64_32S	_nv043671rm
  a3476e:	e9 9e ed ff ff       	jmp    a33511 <_nv003853rm+0xb41>
  a34773:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
  a34778:	48 c7 87 e0 06 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x6e0],0x0	a3477f: R_X86_64_32S	_nv043701rm
  a34783:	83 f9 1d             	cmp    ecx,0x1d
  a34786:	0f 84 51 ea ff ff    	je     a331dd <_nv003853rm+0x80d>
  a3478c:	e9 51 eb ff ff       	jmp    a332e2 <_nv003853rm+0x912>
  a34791:	48 c7 87 48 07 00 00 00 00 00 00 	mov    QWORD PTR [rdi+0x748],0x0	a34798: R_X86_64_32S	.text+0xa325d0
  a3479c:	e9 70 ed ff ff       	jmp    a33511 <_nv003853rm+0xb41>
