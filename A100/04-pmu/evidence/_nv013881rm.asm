
nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c30d0 <_nv013881rm>:
  7c30d0:	endbr64 
  7c30d4:	push   r15
  7c30d6:	push   r14
  7c30d8:	push   r13
  7c30da:	mov    r13,rdx
  7c30dd:	push   r12
  7c30df:	mov    r12,rdi
  7c30e2:	push   rbx
  7c30e3:	sub    rbp,0x20
  7c30e7:	mov    rax,QWORD PTR [rdi+0x1e60]
  7c30ee:	mov    rbx,rcx
  7c30f1:	test   rax,rax
  7c30f4:	je     7c3250 <_nv013881rm+0x180>
  7c30fa:	cmp    BYTE PTR [rax+0xce5],0x0
  7c3101:	mov    QWORD PTR [rbp+0x8],rsi
  7c3105:	jne    7c3290 <_nv013881rm+0x1c0>
  7c310b:	cmp    BYTE PTR [rax+0xce4],0x0
  7c3112:	je     7c3250 <_nv013881rm+0x180>
  7c3118:	lea    r14,[rbp+0x14]
  7c311c:	mov    r15,QWORD PTR [rdi+0x1f80]
  7c3123:	lea    rsi,[rcx+0x4]
  7c3127:	mov    rdi,r14
  7c312a:	call   7c312f <_nv013881rm+0x5f>	7c312b: R_X86_64_PC32	_nv015929rm-0x4
  7c312f:	mov    r9,QWORD PTR [rbp+0x8]
  7c3133:	test   eax,eax
  7c3135:	jne    7c3538 <_nv013881rm+0x468>
  7c313b:	xor    ecx,ecx
  7c313d:	mov    r8,r14
  7c3140:	mov    rdx,r13
  7c3143:	mov    rsi,r9
  7c3146:	mov    rdi,r12
  7c3149:	call   7c314e <_nv013881rm+0x7e>	7c314a: R_X86_64_PC32	_nv015860rm-0x4
  7c314e:	test   eax,eax
  7c3150:	jne    7c3570 <_nv013881rm+0x4a0>
  7c3156:	lea    rsi,[rbx+0x1f8ec]
  7c315d:	mov    rdi,r14
  7c3160:	call   7c3165 <_nv013881rm+0x95>	7c3161: R_X86_64_PC32	_nv015929rm-0x4
  7c3165:	test   eax,eax
  7c3167:	jne    7c35a0 <_nv013881rm+0x4d0>
  7c316d:	mov    rax,QWORD PTR [r15+0x10e8]
  7c3174:	lea    rdi,[r15+0x10c8]
  7c317b:	test   rax,rax
  7c317e:	je     7c3448 <_nv013881rm+0x378>
  7c3184:	mov    esi,0x1
  7c3189:	mov    rax,QWORD PTR [rax]
  7c318c:	call   7c3191 <_nv013881rm+0xc1>	7c318d: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c3191:	mov    rsi,rax
  7c3194:	test   rax,rax
  7c3197:	je     7c3452 <_nv013881rm+0x382>
  7c319d:	xor    ecx,ecx
  7c319f:	lea    rdx,[r13+0xfa70]
  7c31a6:	mov    r8,r14
  7c31a9:	mov    rdi,r12
  7c31ac:	call   7c31b1 <_nv013881rm+0xe1>	7c31ad: R_X86_64_PC32	_nv044904rm-0x4
  7c31b1:	test   eax,eax
  7c31b3:	jne    7c3618 <_nv013881rm+0x548>
  7c31b9:	lea    rsi,[rbx+0x20cf4]
  7c31c0:	mov    rdi,r14
  7c31c3:	call   7c31c8 <_nv013881rm+0xf8>	7c31c4: R_X86_64_PC32	_nv015929rm-0x4
  7c31c8:	test   eax,eax
  7c31ca:	jne    7c3650 <_nv013881rm+0x580>
  7c31d0:	mov    rax,QWORD PTR [r15+0x1340]
  7c31d7:	lea    rdi,[r15+0x1320]
  7c31de:	test   rax,rax
  7c31e1:	je     7c33d0 <_nv013881rm+0x300>
  7c31e7:	mov    esi,0x1
  7c31ec:	mov    rax,QWORD PTR [rax]
  7c31ef:	call   7c31f4 <_nv013881rm+0x124>	7c31f0: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c31f4:	mov    rsi,rax
  7c31f7:	test   rax,rax
  7c31fa:	je     7c33da <_nv013881rm+0x30a>
  7c3200:	mov    r8,r14
  7c3203:	lea    rdx,[r13+0x10480]
  7c320a:	xor    ecx,ecx
  7c320c:	mov    rdi,r12
  7c320f:	call   7c3214 <_nv013881rm+0x144>	7c3210: R_X86_64_PC32	_nv045021rm-0x4
  7c3214:	mov    r8d,eax
  7c3217:	test   eax,eax
  7c3219:	je     7c327b <_nv013881rm+0x1ab>
  7c321b:	mov    edx,eax
  7c321d:	mov    DWORD PTR [rbp+0x8],eax
  7c3220:	mov    esi,0x4841000
  7c3225:	mov    edi,0xe45c372
  7c322a:	xor    eax,eax
  7c322c:	call   7c3231 <_nv013881rm+0x161>	7c322d: R_X86_64_PC32	_nv039914rm-0x4
  7c3231:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3235:	mov    esi,0x484
  7c323a:	mov    edi,r8d
  7c323d:	call   7c3242 <_nv013881rm+0x172>	7c323e: R_X86_64_PC32	_nv039092rm-0x4
  7c3242:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3246:	jmp    7c3410 <_nv013881rm+0x340>
  7c324b:	nop    DWORD PTR [rax+rax*1+0x0]
  7c3250:	mov    edx,0x56
  7c3255:	mov    esi,0x4351000
  7c325a:	mov    edi,0xe45c372
  7c325f:	xor    eax,eax
  7c3261:	call   7c3266 <_nv013881rm+0x196>	7c3262: R_X86_64_PC32	_nv039914rm-0x4
  7c3266:	mov    esi,0x435
  7c326b:	mov    edi,0x56
  7c3270:	call   7c3275 <_nv013881rm+0x1a5>	7c3271: R_X86_64_PC32	_nv039092rm-0x4
  7c3275:	mov    r8d,0x56
  7c327b:	pop    rbx
  7c327c:	mov    eax,r8d
  7c327f:	pop    r12
  7c3281:	pop    r13
  7c3283:	pop    r14
  7c3285:	pop    r15
  7c3287:	add    rbp,0x20
  7c328b:	ret    
  7c328c:	nop    DWORD PTR [rax+0x0]
  7c3290:	lea    r14,[rbp+0x14]
  7c3294:	mov    r15,QWORD PTR [rdi+0x1f80]
  7c329b:	lea    rsi,[rcx+0x4]
  7c329f:	mov    rdi,r14
  7c32a2:	call   7c32a7 <_nv013881rm+0x1d7>	7c32a3: R_X86_64_PC32	_nv015929rm-0x4
  7c32a7:	mov    r9,QWORD PTR [rbp+0x8]
  7c32ab:	test   eax,eax
  7c32ad:	jne    7c3680 <_nv013881rm+0x5b0>
  7c32b3:	xor    ecx,ecx
  7c32b5:	mov    r8,r14
  7c32b8:	mov    rdx,r13
  7c32bb:	mov    rsi,r9
  7c32be:	mov    rdi,r12
  7c32c1:	call   7c32c6 <_nv013881rm+0x1f6>	7c32c2: R_X86_64_PC32	_nv015860rm-0x4
  7c32c6:	test   eax,eax
  7c32c8:	jne    7c3508 <_nv013881rm+0x438>
  7c32ce:	lea    rsi,[rbx+0x1f8ec]
  7c32d5:	mov    rdi,r14
  7c32d8:	call   7c32dd <_nv013881rm+0x20d>	7c32d9: R_X86_64_PC32	_nv015929rm-0x4
  7c32dd:	test   eax,eax
  7c32df:	jne    7c36b0 <_nv013881rm+0x5e0>
  7c32e5:	mov    rax,QWORD PTR [r15+0x10e8]
  7c32ec:	lea    rdi,[r15+0x10c8]
  7c32f3:	test   rax,rax
  7c32f6:	je     7c3490 <_nv013881rm+0x3c0>
  7c32fc:	mov    esi,0x1
  7c3301:	mov    rax,QWORD PTR [rax]
  7c3304:	call   7c3309 <_nv013881rm+0x239>	7c3305: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c3309:	mov    rsi,rax
  7c330c:	test   rax,rax
  7c330f:	je     7c349a <_nv013881rm+0x3ca>
  7c3315:	xor    ecx,ecx
  7c3317:	lea    rdx,[r13+0x1e870]
  7c331e:	mov    r8,r14
  7c3321:	mov    rdi,r12
  7c3324:	call   7c3329 <_nv013881rm+0x259>	7c3325: R_X86_64_PC32	_nv044904rm-0x4
  7c3329:	test   eax,eax
  7c332b:	jne    7c36e0 <_nv013881rm+0x610>
  7c3331:	lea    rsi,[rbx+0x20cf4]
  7c3338:	mov    rdi,r14
  7c333b:	call   7c3340 <_nv013881rm+0x270>	7c333c: R_X86_64_PC32	_nv015929rm-0x4
  7c3340:	test   eax,eax
  7c3342:	jne    7c3710 <_nv013881rm+0x640>
  7c3348:	mov    rax,QWORD PTR [r15+0x1340]
  7c334f:	lea    rdi,[r15+0x1320]
  7c3356:	test   rax,rax
  7c3359:	je     7c35d0 <_nv013881rm+0x500>
  7c335f:	mov    esi,0x1
  7c3364:	mov    rax,QWORD PTR [rax]
  7c3367:	call   7c336c <_nv013881rm+0x29c>	7c3368: R_X86_64_PC32	__x86_indirect_thunk_rax-0x4
  7c336c:	mov    rsi,rax
  7c336f:	test   rax,rax
  7c3372:	je     7c35da <_nv013881rm+0x50a>
  7c3378:	mov    r8,r14
  7c337b:	lea    rdx,[r13+0x1f280]
  7c3382:	xor    ecx,ecx
  7c3384:	mov    rdi,r12
  7c3387:	call   7c338c <_nv013881rm+0x2bc>	7c3388: R_X86_64_PC32	_nv045021rm-0x4
  7c338c:	mov    r8d,eax
  7c338f:	test   eax,eax
  7c3391:	je     7c327b <_nv013881rm+0x1ab>
  7c3397:	mov    edx,eax
  7c3399:	mov    DWORD PTR [rbp+0x8],eax
  7c339c:	mov    esi,0x4d61000
  7c33a1:	mov    edi,0xe45c372
  7c33a6:	xor    eax,eax
  7c33a8:	call   7c33ad <_nv013881rm+0x2dd>	7c33a9: R_X86_64_PC32	_nv039914rm-0x4
  7c33ad:	mov    r8d,DWORD PTR [rbp+0x8]
  7c33b1:	mov    esi,0x4d6
  7c33b6:	mov    edi,r8d
  7c33b9:	call   7c33be <_nv013881rm+0x2ee>	7c33ba: R_X86_64_PC32	_nv039092rm-0x4
  7c33be:	mov    r8d,DWORD PTR [rbp+0x8]
  7c33c2:	jmp    7c34cf <_nv013881rm+0x3ff>
  7c33c7:	nop    WORD PTR [rax+rax*1+0x0]
  7c33d0:	mov    edi,0x214
  7c33d5:	call   7c33da <_nv013881rm+0x30a>	7c33d6: R_X86_64_PC32	_nv039089rm-0x4
  7c33da:	mov    edi,0x2d1
  7c33df:	call   7c33e4 <_nv013881rm+0x314>	7c33e0: R_X86_64_PC32	_nv039089rm-0x4
  7c33e4:	mov    edx,0x40
  7c33e9:	mov    esi,0x47f1000
  7c33ee:	xor    eax,eax
  7c33f0:	mov    edi,0xe45c372
  7c33f5:	call   7c33fa <_nv013881rm+0x32a>	7c33f6: R_X86_64_PC32	_nv039914rm-0x4
  7c33fa:	mov    esi,0x47f
  7c33ff:	mov    edi,0x40
  7c3404:	call   7c3409 <_nv013881rm+0x339>	7c3405: R_X86_64_PC32	_nv039092rm-0x4
  7c3409:	mov    r8d,0x40
  7c340f:	nop
  7c3410:	mov    edx,r8d
  7c3413:	mov    esi,0x42a1000
  7c3418:	mov    edi,0xe45c372
  7c341d:	xor    eax,eax
  7c341f:	mov    DWORD PTR [rbp+0x8],r8d
  7c3423:	call   7c3428 <_nv013881rm+0x358>	7c3424: R_X86_64_PC32	_nv039914rm-0x4
  7c3428:	mov    r8d,DWORD PTR [rbp+0x8]
  7c342c:	mov    esi,0x42a
  7c3431:	mov    edi,r8d
  7c3434:	call   7c3439 <_nv013881rm+0x369>	7c3435: R_X86_64_PC32	_nv039092rm-0x4
  7c3439:	mov    r8d,DWORD PTR [rbp+0x8]
  7c343d:	jmp    7c327b <_nv013881rm+0x1ab>
  7c3442:	nop    WORD PTR [rax+rax*1+0x0]
  7c3448:	mov    edi,0x214
  7c344d:	call   7c3452 <_nv013881rm+0x382>	7c344e: R_X86_64_PC32	_nv039089rm-0x4
  7c3452:	mov    edi,0x2d1
  7c3457:	call   7c345c <_nv013881rm+0x38c>	7c3458: R_X86_64_PC32	_nv039089rm-0x4
  7c345c:	mov    edx,0x40
  7c3461:	mov    esi,0x46c1000
  7c3466:	xor    eax,eax
  7c3468:	mov    edi,0xe45c372
  7c346d:	call   7c3472 <_nv013881rm+0x3a2>	7c346e: R_X86_64_PC32	_nv039914rm-0x4
  7c3472:	mov    esi,0x46c
  7c3477:	mov    edi,0x40
  7c347c:	call   7c3481 <_nv013881rm+0x3b1>	7c347d: R_X86_64_PC32	_nv039092rm-0x4
  7c3481:	mov    r8d,0x40
  7c3487:	jmp    7c3410 <_nv013881rm+0x340>
  7c3489:	nop    DWORD PTR [rax+0x0]
  7c3490:	mov    edi,0x214
  7c3495:	call   7c349a <_nv013881rm+0x3ca>	7c3496: R_X86_64_PC32	_nv039089rm-0x4
  7c349a:	mov    edi,0x2d1
  7c349f:	call   7c34a4 <_nv013881rm+0x3d4>	7c34a0: R_X86_64_PC32	_nv039089rm-0x4
  7c34a4:	mov    edx,0x40
  7c34a9:	mov    esi,0x4be1000
  7c34ae:	xor    eax,eax
  7c34b0:	mov    edi,0xe45c372
  7c34b5:	call   7c34ba <_nv013881rm+0x3ea>	7c34b6: R_X86_64_PC32	_nv039914rm-0x4
  7c34ba:	mov    esi,0x4be
  7c34bf:	mov    edi,0x40
  7c34c4:	call   7c34c9 <_nv013881rm+0x3f9>	7c34c5: R_X86_64_PC32	_nv039092rm-0x4
  7c34c9:	mov    r8d,0x40
  7c34cf:	mov    edx,r8d
  7c34d2:	mov    esi,0x4231000
  7c34d7:	mov    edi,0xe45c372
  7c34dc:	xor    eax,eax
  7c34de:	mov    DWORD PTR [rbp+0x8],r8d
  7c34e2:	call   7c34e7 <_nv013881rm+0x417>	7c34e3: R_X86_64_PC32	_nv039914rm-0x4
  7c34e7:	mov    r8d,DWORD PTR [rbp+0x8]
  7c34eb:	mov    esi,0x423
  7c34f0:	mov    edi,r8d
  7c34f3:	call   7c34f8 <_nv013881rm+0x428>	7c34f4: R_X86_64_PC32	_nv039092rm-0x4
  7c34f8:	mov    r8d,DWORD PTR [rbp+0x8]
  7c34fc:	jmp    7c327b <_nv013881rm+0x1ab>
  7c3501:	nop    DWORD PTR [rax+0x0]
  7c3508:	mov    edx,eax
  7c350a:	mov    DWORD PTR [rbp+0x8],eax
  7c350d:	mov    esi,0x4b31000
  7c3512:	mov    edi,0xe45c372
  7c3517:	xor    eax,eax
  7c3519:	call   7c351e <_nv013881rm+0x44e>	7c351a: R_X86_64_PC32	_nv039914rm-0x4
  7c351e:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3522:	mov    esi,0x4b3
  7c3527:	mov    edi,r8d
  7c352a:	call   7c352f <_nv013881rm+0x45f>	7c352b: R_X86_64_PC32	_nv039092rm-0x4
  7c352f:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3533:	jmp    7c34cf <_nv013881rm+0x3ff>
  7c3535:	nop    DWORD PTR [rax]
  7c3538:	mov    edx,eax
  7c353a:	mov    DWORD PTR [rbp+0x8],eax
  7c353d:	mov    esi,0x45c1000
  7c3542:	mov    edi,0xe45c372
  7c3547:	xor    eax,eax
  7c3549:	call   7c354e <_nv013881rm+0x47e>	7c354a: R_X86_64_PC32	_nv039914rm-0x4
  7c354e:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3552:	mov    esi,0x45c
  7c3557:	mov    edi,r8d
  7c355a:	call   7c355f <_nv013881rm+0x48f>	7c355b: R_X86_64_PC32	_nv039092rm-0x4
  7c355f:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3563:	jmp    7c3410 <_nv013881rm+0x340>
  7c3568:	nop    DWORD PTR [rax+rax*1+0x0]
  7c3570:	mov    edx,eax
  7c3572:	mov    DWORD PTR [rbp+0x8],eax
  7c3575:	mov    esi,0x4611000
  7c357a:	mov    edi,0xe45c372
  7c357f:	xor    eax,eax
  7c3581:	call   7c3586 <_nv013881rm+0x4b6>	7c3582: R_X86_64_PC32	_nv039914rm-0x4
  7c3586:	mov    r8d,DWORD PTR [rbp+0x8]
  7c358a:	mov    esi,0x461
  7c358f:	mov    edi,r8d
  7c3592:	call   7c3597 <_nv013881rm+0x4c7>	7c3593: R_X86_64_PC32	_nv039092rm-0x4
  7c3597:	mov    r8d,DWORD PTR [rbp+0x8]
  7c359b:	jmp    7c3410 <_nv013881rm+0x340>
  7c35a0:	mov    edx,eax
  7c35a2:	mov    DWORD PTR [rbp+0x8],eax
  7c35a5:	mov    esi,0x4671000
  7c35aa:	mov    edi,0xe45c372
  7c35af:	xor    eax,eax
  7c35b1:	call   7c35b6 <_nv013881rm+0x4e6>	7c35b2: R_X86_64_PC32	_nv039914rm-0x4
  7c35b6:	mov    r8d,DWORD PTR [rbp+0x8]
  7c35ba:	mov    esi,0x467
  7c35bf:	mov    edi,r8d
  7c35c2:	call   7c35c7 <_nv013881rm+0x4f7>	7c35c3: R_X86_64_PC32	_nv039092rm-0x4
  7c35c7:	mov    r8d,DWORD PTR [rbp+0x8]
  7c35cb:	jmp    7c3410 <_nv013881rm+0x340>
  7c35d0:	mov    edi,0x214
  7c35d5:	call   7c35da <_nv013881rm+0x50a>	7c35d6: R_X86_64_PC32	_nv039089rm-0x4
  7c35da:	mov    edi,0x2d1
  7c35df:	call   7c35e4 <_nv013881rm+0x514>	7c35e0: R_X86_64_PC32	_nv039089rm-0x4
  7c35e4:	mov    edx,0x40
  7c35e9:	mov    esi,0x4d11000
  7c35ee:	xor    eax,eax
  7c35f0:	mov    edi,0xe45c372
  7c35f5:	call   7c35fa <_nv013881rm+0x52a>	7c35f6: R_X86_64_PC32	_nv039914rm-0x4
  7c35fa:	mov    esi,0x4d1
  7c35ff:	mov    edi,0x40
  7c3604:	call   7c3609 <_nv013881rm+0x539>	7c3605: R_X86_64_PC32	_nv039092rm-0x4
  7c3609:	mov    r8d,0x40
  7c360f:	jmp    7c34cf <_nv013881rm+0x3ff>
  7c3614:	nop    DWORD PTR [rax+0x0]
  7c3618:	mov    edx,eax
  7c361a:	mov    DWORD PTR [rbp+0x8],eax
  7c361d:	mov    esi,0x4711000
  7c3622:	mov    edi,0xe45c372
  7c3627:	xor    eax,eax
  7c3629:	call   7c362e <_nv013881rm+0x55e>	7c362a: R_X86_64_PC32	_nv039914rm-0x4
  7c362e:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3632:	mov    esi,0x471
  7c3637:	mov    edi,r8d
  7c363a:	call   7c363f <_nv013881rm+0x56f>	7c363b: R_X86_64_PC32	_nv039092rm-0x4
  7c363f:	mov    r8d,DWORD PTR [rbp+0x8]
  7c3643:	jmp    7c3410 <_nv013881rm+0x340>
  7c3648:	nop    DWORD PTR [rax+rax*1+0x0]
  7c3650:	mov    edx,eax
  7c3652:	mov    DWORD PTR [rbp+0x8],eax
  7c3655:	mov    esi,0x47a1000
  7c365a:	mov    edi,0xe45c372
  7c365f:	xor    eax,eax
  7c3661:	call   7c3666 <_nv013881rm+0x596>	7c3662: R_X86_64_PC32	_nv039914rm-0x4
  7c3666:	mov    r8d,DWORD PTR [rbp+0x8]
  7c366a:	mov    esi,0x47a
  7c366f:	mov    edi,r8d
  7c3672:	call   7c3677 <_nv013881rm+0x5a7>	7c3673: R_X86_64_PC32	_nv039092rm-0x4
  7c3677:	mov    r8d,DWORD PTR [rbp+0x8]
  7c367b:	jmp    7c3410 <_nv013881rm+0x340>
  7c3680:	mov    edx,eax
  7c3682:	mov    DWORD PTR [rbp+0x8],eax
  7c3685:	mov    esi,0x4ae1000
  7c368a:	mov    edi,0xe45c372
  7c368f:	xor    eax,eax
  7c3691:	call   7c3696 <_nv013881rm+0x5c6>	7c3692: R_X86_64_PC32	_nv039914rm-0x4
  7c3696:	mov    r8d,DWORD PTR [rbp+0x8]
  7c369a:	mov    esi,0x4ae
  7c369f:	mov    edi,r8d
  7c36a2:	call   7c36a7 <_nv013881rm+0x5d7>	7c36a3: R_X86_64_PC32	_nv039092rm-0x4
  7c36a7:	mov    r8d,DWORD PTR [rbp+0x8]
  7c36ab:	jmp    7c34cf <_nv013881rm+0x3ff>
  7c36b0:	mov    edx,eax
  7c36b2:	mov    DWORD PTR [rbp+0x8],eax
  7c36b5:	mov    esi,0x4b91000
  7c36ba:	mov    edi,0xe45c372
  7c36bf:	xor    eax,eax
  7c36c1:	call   7c36c6 <_nv013881rm+0x5f6>	7c36c2: R_X86_64_PC32	_nv039914rm-0x4
  7c36c6:	mov    r8d,DWORD PTR [rbp+0x8]
  7c36ca:	mov    esi,0x4b9
  7c36cf:	mov    edi,r8d
  7c36d2:	call   7c36d7 <_nv013881rm+0x607>	7c36d3: R_X86_64_PC32	_nv039092rm-0x4
  7c36d7:	mov    r8d,DWORD PTR [rbp+0x8]
  7c36db:	jmp    7c34cf <_nv013881rm+0x3ff>
  7c36e0:	mov    edx,eax
  7c36e2:	mov    DWORD PTR [rbp+0x8],eax
  7c36e5:	mov    esi,0x4c31000
  7c36ea:	mov    edi,0xe45c372
  7c36ef:	xor    eax,eax
  7c36f1:	call   7c36f6 <_nv013881rm+0x626>	7c36f2: R_X86_64_PC32	_nv039914rm-0x4
  7c36f6:	mov    r8d,DWORD PTR [rbp+0x8]
  7c36fa:	mov    esi,0x4c3
  7c36ff:	mov    edi,r8d
  7c3702:	call   7c3707 <_nv013881rm+0x637>	7c3703: R_X86_64_PC32	_nv039092rm-0x4
  7c3707:	mov    r8d,DWORD PTR [rbp+0x8]
  7c370b:	jmp    7c34cf <_nv013881rm+0x3ff>
  7c3710:	mov    edx,eax
  7c3712:	mov    DWORD PTR [rbp+0x8],eax
  7c3715:	mov    esi,0x4cc1000
  7c371a:	mov    edi,0xe45c372
  7c371f:	xor    eax,eax
  7c3721:	call   7c3726 <_nv013881rm+0x656>	7c3722: R_X86_64_PC32	_nv039914rm-0x4
  7c3726:	mov    r8d,DWORD PTR [rbp+0x8]
  7c372a:	mov    esi,0x4cc
  7c372f:	mov    edi,r8d
  7c3732:	call   7c3737 <_nv013881rm+0x667>	7c3733: R_X86_64_PC32	_nv039092rm-0x4
  7c3737:	mov    r8d,DWORD PTR [rbp+0x8]
  7c373b:	jmp    7c34cf <_nv013881rm+0x3ff>
