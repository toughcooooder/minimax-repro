
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c2140 <_nv044845rm>:
  7c2140:	f3 0f 1e fa          	endbr64 
  7c2144:	41 56                	push   r14
  7c2146:	0f b7 d2             	movzx  edx,dx
  7c2149:	49 89 fe             	mov    r14,rdi
  7c214c:	41 55                	push   r13
  7c214e:	49 89 f5             	mov    r13,rsi
  7c2151:	41 54                	push   r12
  7c2153:	53                   	push   rbx
  7c2154:	48 89 cb             	mov    rbx,rcx
  7c2157:	48 83 ec 08          	sub    rsp,0x8
  7c215b:	e8 00 00 00 00       	call   7c2160 <_nv044845rm+0x20>	7c215c: R_X86_64_PC32	_nv044833rm-0x4
  7c2160:	41 89 c4             	mov    r12d,eax
  7c2163:	85 c0                	test   eax,eax
  7c2165:	74 19                	je     7c2180 <_nv044845rm+0x40>
  7c2167:	48 83 c4 08          	add    rsp,0x8
  7c216b:	44 89 e0             	mov    eax,r12d
  7c216e:	5b                   	pop    rbx
  7c216f:	41 5c                	pop    r12
  7c2171:	41 5d                	pop    r13
  7c2173:	41 5e                	pop    r14
  7c2175:	c3                   	ret    
  7c2176:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7c2180:	4d 8b 6d 00          	mov    r13,QWORD PTR [r13+0x0]
  7c2184:	48 8d 8b e8 02 00 00 	lea    rcx,[rbx+0x2e8]
  7c218b:	48 c7 c2 00 00 00 00 	mov    rdx,0x0	7c218e: R_X86_64_32S	.data+0x4b530
  7c2192:	4c 89 f7             	mov    rdi,r14
  7c2195:	49 8d b5 e8 02 00 00 	lea    rsi,[r13+0x2e8]
  7c219c:	e8 00 00 00 00       	call   7c21a1 <_nv044845rm+0x61>	7c219d: R_X86_64_PC32	_nv015955rm-0x4
  7c21a1:	41 89 c4             	mov    r12d,eax
  7c21a4:	85 c0                	test   eax,eax
  7c21a6:	75 78                	jne    7c2220 <_nv044845rm+0xe0>
  7c21a8:	49 c7 45 08 00 00 00 00 	mov    QWORD PTR [r13+0x8],0x0	7c21ac: R_X86_64_32S	.data+0x4b528
  7c21b0:	48 8b 05 00 00 00 00 	mov    rax,QWORD PTR [rip+0x0]        # 7c21b7 <_nv044845rm+0x77>	7c21b3: R_X86_64_PC32	.data+0x4b524
  7c21b7:	be 01 00 00 00       	mov    esi,0x1
  7c21bc:	4c 89 ef             	mov    rdi,r13
  7c21bf:	e8 00 00 00 00       	call   7c21c4 <_nv044845rm+0x84>	7c21c0: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c21c4:	48 89 c3             	mov    rbx,rax
  7c21c7:	48 85 c0             	test   rax,rax
  7c21ca:	74 7c                	je     7c2248 <_nv044845rm+0x108>
  7c21cc:	48 89 c7             	mov    rdi,rax
  7c21cf:	e8 00 00 00 00       	call   7c21d4 <_nv044845rm+0x94>	7c21d0: R_X86_64_PC32	_nv044858rm-0x4
  7c21d4:	41 89 c4             	mov    r12d,eax
  7c21d7:	85 c0                	test   eax,eax
  7c21d9:	0f 85 a1 00 00 00    	jne    7c2280 <_nv044845rm+0x140>
  7c21df:	49 c7 45 18 00 00 00 00 	mov    QWORD PTR [r13+0x18],0x0	7c21e3: R_X86_64_32S	.text+0x7c2040
  7c21e7:	44 89 e0             	mov    eax,r12d
  7c21ea:	48 c7 43 10 00 00 00 00 	mov    QWORD PTR [rbx+0x10],0x0	7c21ee: R_X86_64_32S	_nv044863rm
  7c21f2:	48 c7 43 08 00 00 00 00 	mov    QWORD PTR [rbx+0x8],0x0	7c21f6: R_X86_64_32S	_nv044966rm
  7c21fa:	48 c7 43 20 00 00 00 00 	mov    QWORD PTR [rbx+0x20],0x0	7c21fe: R_X86_64_32S	_nv044956rm
  7c2202:	48 c7 43 28 00 00 00 00 	mov    QWORD PTR [rbx+0x28],0x0	7c2206: R_X86_64_32S	_nv044959rm
  7c220a:	48 c7 43 30 00 00 00 00 	mov    QWORD PTR [rbx+0x30],0x0	7c220e: R_X86_64_32S	_nv044969rm
  7c2212:	48 83 c4 08          	add    rsp,0x8
  7c2216:	5b                   	pop    rbx
  7c2217:	41 5c                	pop    r12
  7c2219:	41 5d                	pop    r13
  7c221b:	41 5e                	pop    r14
  7c221d:	c3                   	ret    
  7c221e:	66 90                	xchg   ax,ax
  7c2220:	89 c2                	mov    edx,eax
  7c2222:	be 00 10 45 00       	mov    esi,0x451000
  7c2227:	bf 05 46 71 0e       	mov    edi,0xe714605
  7c222c:	31 c0                	xor    eax,eax
  7c222e:	e8 00 00 00 00       	call   7c2233 <_nv044845rm+0xf3>	7c222f: R_X86_64_PC32	_nv039914rm-0x4
  7c2233:	be 45 00 00 00       	mov    esi,0x45
  7c2238:	44 89 e7             	mov    edi,r12d
  7c223b:	e8 00 00 00 00       	call   7c2240 <_nv044845rm+0x100>	7c223c: R_X86_64_PC32	_nv039092rm-0x4
  7c2240:	e9 22 ff ff ff       	jmp    7c2167 <_nv044845rm+0x27>
  7c2245:	0f 1f 00             	nop    DWORD PTR [rax]
  7c2248:	bf 01 01 00 00       	mov    edi,0x101
  7c224d:	41 bc 40 00 00 00    	mov    r12d,0x40
  7c2253:	e8 00 00 00 00       	call   7c2258 <_nv044845rm+0x118>	7c2254: R_X86_64_PC32	_nv039089rm-0x4
  7c2258:	be 00 00 4e 00       	mov    esi,0x4e0000
  7c225d:	bf 05 46 71 0e       	mov    edi,0xe714605
  7c2262:	31 c0                	xor    eax,eax
  7c2264:	e8 00 00 00 00       	call   7c2269 <_nv044845rm+0x129>	7c2265: R_X86_64_PC32	_nv039914rm-0x4
  7c2269:	bf 4e 00 00 00       	mov    edi,0x4e
  7c226e:	e8 00 00 00 00       	call   7c2273 <_nv044845rm+0x133>	7c226f: R_X86_64_PC32	_nv039090rm-0x4
  7c2273:	e9 ef fe ff ff       	jmp    7c2167 <_nv044845rm+0x27>
  7c2278:	0f 1f 84 00 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
  7c2280:	89 c2                	mov    edx,eax
  7c2282:	be 00 10 53 00       	mov    esi,0x531000
  7c2287:	bf 05 46 71 0e       	mov    edi,0xe714605
  7c228c:	31 c0                	xor    eax,eax
  7c228e:	e8 00 00 00 00       	call   7c2293 <_nv044845rm+0x153>	7c228f: R_X86_64_PC32	_nv039914rm-0x4
  7c2293:	be 53 00 00 00       	mov    esi,0x53
  7c2298:	44 89 e7             	mov    edi,r12d
  7c229b:	e8 00 00 00 00       	call   7c22a0 <_nv044845rm+0x160>	7c229c: R_X86_64_PC32	_nv039092rm-0x4
  7c22a0:	e9 c2 fe ff ff       	jmp    7c2167 <_nv044845rm+0x27>
