
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

000000000017a320 <_nv017602rm>:
  17a320:	endbr64 
  17a324:	push   r15
  17a326:	movzx  edx,dx
  17a329:	push   r14
  17a32b:	mov    r14,rsi
  17a32e:	push   r13
  17a330:	mov    r13,rdi
  17a333:	push   r12
  17a335:	push   rbx
  17a336:	sub    rbp,0x10
  17a33a:	mov    rbx,rcx
  17a33d:	call   17a342 <_nv017602rm+0x22>	17a33e: R_X86_64_PC32	_nv017604rm-0x4
  17a342:	mov    r12d,eax
  17a345:	test   eax,eax
  17a347:	jne    17a550 <_nv017602rm+0x230>
  17a34d:	mov    rdx,QWORD PTR [rbx]
  17a350:	mov    rsi,r14
  17a353:	mov    rdi,r13
  17a356:	call   17a35b <_nv017602rm+0x3b>	17a357: R_X86_64_PC32	_nv017598rm-0x4
  17a35b:	mov    r12d,eax
  17a35e:	test   eax,eax
  17a360:	jne    17a528 <_nv017602rm+0x208>
  17a366:	mov    rbx,QWORD PTR [rbx]
  17a369:	test   rbx,rbx
  17a36c:	je     17a630 <_nv017602rm+0x310>
  17a372:	mov    rax,QWORD PTR [rbx+0x20]
  17a376:	test   rax,rax
  17a379:	je     17a5c0 <_nv017602rm+0x2a0>
  17a37f:	mov    rax,QWORD PTR [rax]
  17a382:	mov    esi,0x1
  17a387:	mov    rdi,rbx
  17a38a:	call   17a38f <_nv017602rm+0x6f>	17a38b: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  17a38f:	mov    r14,rax
  17a392:	test   rax,rax
  17a395:	je     17a5ca <_nv017602rm+0x2aa>
  17a39b:	mov    QWORD PTR [r14+0x8],0x0	17a39f: R_X86_64_32S	.text+0x1799d0
  17a3a3:	lea    r15,[rbx+0x4250]
  17a3aa:	mov    QWORD PTR [r14+0xa8],0x0	17a3b1: R_X86_64_32S	.text+0x17a100
  17a3b5:	mov    rdi,r15
  17a3b8:	mov    QWORD PTR [r14+0xb0],0x0	17a3bf: R_X86_64_32S	.text+0x179fb0
  17a3c3:	mov    QWORD PTR [r14+0xc8],0x0	17a3ca: R_X86_64_32S	.text+0x179e70
  17a3ce:	mov    QWORD PTR [r14+0x10],0x0	17a3d2: R_X86_64_32S	.text+0x179cd0
  17a3d6:	mov    QWORD PTR [r14+0x18],0x0	17a3da: R_X86_64_32S	.text+0x179b10
  17a3de:	call   17a3e3 <_nv017602rm+0xc3>	17a3df: R_X86_64_PC32	_nv015837rm-0x4
  17a3e3:	mov    r12d,eax
  17a3e6:	test   eax,eax
  17a3e8:	jne    17a568 <_nv017602rm+0x248>
  17a3ee:	lea    rsi,[rbx+0x83b8]
  17a3f5:	lea    rcx,[rbp+0xf]
  17a3f9:	mov    rdi,r13
  17a3fc:	mov    BYTE PTR [rbp+0xf],0x0
  17a400:	mov    rdx,0x0	17a403: R_X86_64_32S	.rodata+0x21fb4a8
  17a407:	call   17a40c <_nv017602rm+0xec>	17a408: R_X86_64_PC32	_nv015831rm-0x4
  17a40c:	mov    r12d,eax
  17a40f:	test   eax,eax
  17a411:	jne    17a640 <_nv017602rm+0x320>
  17a417:	mov    QWORD PTR [rbx+0x4270],0x0	17a41e: R_X86_64_32S	.rodata+0x21fb4b0
  17a422:	mov    esi,0x1
  17a427:	mov    rdi,r15
  17a42a:	call   17a42f <_nv017602rm+0x10f>	17a42b: R_X86_64_PC32	.text+0x17987c
  17a42f:	mov    rbx,rax
  17a432:	test   rax,rax
  17a435:	je     17a580 <_nv017602rm+0x260>
  17a43b:	mov    rdi,rax
  17a43e:	call   17a443 <_nv017602rm+0x123>	17a43f: R_X86_64_PC32	_nv015842rm-0x4
  17a443:	mov    r12d,eax
  17a446:	test   eax,eax
  17a448:	jne    17a608 <_nv017602rm+0x2e8>
  17a44e:	mov    QWORD PTR [rbx+0x30],0x0	17a452: R_X86_64_32S	.text+0x179980
  17a456:	mov    rdi,r14
  17a459:	mov    QWORD PTR [rbx+0x38],0x0	17a45d: R_X86_64_32S	.text+0x1798a0
  17a461:	mov    QWORD PTR [rbx+0x40],0x0	17a465: R_X86_64_32S	.text+0x179920
  17a469:	mov    QWORD PTR [rbx+0xd0],0x0	17a470: R_X86_64_32S	.text+0x1798c0
  17a474:	mov    QWORD PTR [rbx+0xd8],0x0	17a47b: R_X86_64_32S	_nv018708rm
  17a47f:	call   17a484 <_nv017602rm+0x164>	17a480: R_X86_64_PC32	_nv015907rm-0x4
  17a484:	test   rax,rax
  17a487:	je     17a48d <_nv017602rm+0x16d>	17a489: R_X86_64_PC32	.text+0x17a2f3
  17a48d:	mov    BYTE PTR [r14+0x5b],0x0
  17a492:	mov    ecx,0x110
  17a497:	mov    rsi,r14
  17a49a:	mov    rdi,r13
  17a49d:	mov    BYTE PTR [r14+0x58],0xd
  17a4a2:	lea    rdx,[r14+0x60]
  17a4a6:	mov    r9d,0x20220
  17a4ac:	mov    r8d,0x20
  17a4b2:	mov    BYTE PTR [rax+0x3],0x5
  17a4b6:	push   0x0
  17a4b8:	push   0x768b0
  17a4bd:	call   17a4c2 <_nv017602rm+0x1a2>	17a4be: R_X86_64_PC32	_nv015846rm-0x4
  17a4c2:	pop    rcx
  17a4c3:	pop    rsi
  17a4c4:	mov    r12d,eax
  17a4c7:	test   eax,eax
  17a4c9:	jne    17a668 <_nv017602rm+0x348>
  17a4cf:	push   0x0
  17a4d1:	lea    rdx,[r14+0x78]
  17a4d5:	mov    r9d,0x90220
  17a4db:	mov    rsi,r14
  17a4de:	push   0xa4d80
  17a4e3:	mov    r8d,0x90
  17a4e9:	mov    ecx,0x110
  17a4ee:	mov    rdi,r13
  17a4f1:	call   17a4f6 <_nv017602rm+0x1d6>	17a4f2: R_X86_64_PC32	_nv015846rm-0x4
  17a4f6:	mov    r12d,eax
  17a4f9:	pop    rax
  17a4fa:	pop    rdx
  17a4fb:	test   r12d,r12d
  17a4fe:	je     17a53b <_nv017602rm+0x21b>
  17a500:	mov    edx,r12d
  17a503:	mov    esi,0xb21000
  17a508:	mov    edi,0xe6fb277
  17a50d:	xor    eax,eax
  17a50f:	call   17a514 <_nv017602rm+0x1f4>	17a510: R_X86_64_PC32	_nv039914rm-0x4
  17a514:	mov    esi,0xb2
  17a519:	mov    edi,r12d
  17a51c:	call   17a521 <_nv017602rm+0x201>	17a51d: R_X86_64_PC32	_nv039092rm-0x4
  17a521:	jmp    17a53b <_nv017602rm+0x21b>
  17a523:	nop    DWORD PTR [rax+rax*1+0x0]
  17a528:	mov    edx,eax
  17a52a:	mov    esi,0x691000
  17a52f:	mov    edi,0xe6fb277
  17a534:	xor    eax,eax
  17a536:	call   17a53b <_nv017602rm+0x21b>	17a537: R_X86_64_PC32	_nv039914rm-0x4
  17a53b:	pop    rbx
  17a53c:	mov    eax,r12d
  17a53f:	pop    r12
  17a541:	pop    r13
  17a543:	pop    r14
  17a545:	pop    r15
  17a547:	add    rbp,0x10
  17a54b:	ret    
  17a54c:	nop    DWORD PTR [rax+0x0]
  17a550:	mov    edx,eax
  17a552:	mov    esi,0x5e1000
  17a557:	mov    edi,0xe6fb277
  17a55c:	xor    eax,eax
  17a55e:	call   17a563 <_nv017602rm+0x243>	17a55f: R_X86_64_PC32	_nv039914rm-0x4
  17a563:	jmp    17a53b <_nv017602rm+0x21b>
  17a565:	nop    DWORD PTR [rax]
  17a568:	mov    edx,eax
  17a56a:	mov    esi,0x831000
  17a56f:	mov    edi,0xe6fb277
  17a574:	xor    eax,eax
  17a576:	call   17a57b <_nv017602rm+0x25b>	17a577: R_X86_64_PC32	_nv039914rm-0x4
  17a57b:	jmp    17a53b <_nv017602rm+0x21b>
  17a57d:	nop    DWORD PTR [rax]
  17a580:	mov    edi,0x2d1
  17a585:	mov    r12d,0x40
  17a58b:	call   17a590 <_nv017602rm+0x270>	17a58c: R_X86_64_PC32	_nv039089rm-0x4
  17a590:	mov    edx,0x40
  17a595:	mov    esi,0x941000
  17a59a:	xor    eax,eax
  17a59c:	mov    edi,0xe6fb277
  17a5a1:	call   17a5a6 <_nv017602rm+0x286>	17a5a2: R_X86_64_PC32	_nv039914rm-0x4
  17a5a6:	mov    esi,0x94
  17a5ab:	mov    edi,0x40
  17a5b0:	call   17a5b5 <_nv017602rm+0x295>	17a5b1: R_X86_64_PC32	_nv039092rm-0x4
  17a5b5:	jmp    17a53b <_nv017602rm+0x21b>
  17a5b7:	nop    WORD PTR [rax+rax*1+0x0]
  17a5c0:	mov    edi,0x214
  17a5c5:	call   17a5ca <_nv017602rm+0x2aa>	17a5c6: R_X86_64_PC32	_nv039089rm-0x4
  17a5ca:	mov    edi,0x2d1
  17a5cf:	call   17a5d4 <_nv017602rm+0x2b4>	17a5d0: R_X86_64_PC32	_nv039089rm-0x4
  17a5d4:	mov    edx,0x40
  17a5d9:	mov    esi,0x711000
  17a5de:	mov    edi,0xe6fb277
  17a5e3:	xor    eax,eax
  17a5e5:	call   17a5ea <_nv017602rm+0x2ca>	17a5e6: R_X86_64_PC32	_nv039914rm-0x4
  17a5ea:	mov    esi,0x71
  17a5ef:	mov    edi,0x40
  17a5f4:	mov    r12d,0x40
  17a5fa:	call   17a5ff <_nv017602rm+0x2df>	17a5fb: R_X86_64_PC32	_nv039092rm-0x4
  17a5ff:	jmp    17a53b <_nv017602rm+0x21b>
  17a604:	nop    DWORD PTR [rax+0x0]
  17a608:	mov    edx,eax
  17a60a:	mov    esi,0x9a1000
  17a60f:	mov    edi,0xe6fb277
  17a614:	xor    eax,eax
  17a616:	call   17a61b <_nv017602rm+0x2fb>	17a617: R_X86_64_PC32	_nv039914rm-0x4
  17a61b:	mov    esi,0x9a
  17a620:	mov    edi,r12d
  17a623:	call   17a628 <_nv017602rm+0x308>	17a624: R_X86_64_PC32	_nv039092rm-0x4
  17a628:	jmp    17a53b <_nv017602rm+0x21b>
  17a62d:	nop    DWORD PTR [rax]
  17a630:	mov    edi,0x2cb
  17a635:	call   17a63a <_nv017602rm+0x31a>	17a636: R_X86_64_PC32	_nv039089rm-0x4
  17a63a:	jmp    17a5d4 <_nv017602rm+0x2b4>
  17a63c:	nop    DWORD PTR [rax+0x0]
  17a640:	mov    edx,eax
  17a642:	mov    esi,0x8a1000
  17a647:	mov    edi,0xe6fb277
  17a64c:	xor    eax,eax
  17a64e:	call   17a653 <_nv017602rm+0x333>	17a64f: R_X86_64_PC32	_nv039914rm-0x4
  17a653:	mov    esi,0x8a
  17a658:	mov    edi,r12d
  17a65b:	call   17a660 <_nv017602rm+0x340>	17a65c: R_X86_64_PC32	_nv039092rm-0x4
  17a660:	jmp    17a53b <_nv017602rm+0x21b>
  17a665:	nop    DWORD PTR [rax]
  17a668:	mov    edx,eax
  17a66a:	mov    esi,0xa71000
  17a66f:	mov    edi,0xe6fb277
  17a674:	xor    eax,eax
  17a676:	call   17a67b <_nv017602rm+0x35b>	17a677: R_X86_64_PC32	_nv039914rm-0x4
  17a67b:	mov    esi,0xa7
  17a680:	mov    edi,r12d
  17a683:	call   17a688 <_nv017602rm+0x368>	17a684: R_X86_64_PC32	_nv039092rm-0x4
  17a688:	jmp    17a53b <_nv017602rm+0x21b>
