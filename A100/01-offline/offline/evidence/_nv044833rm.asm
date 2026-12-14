
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

00000000007c10f0 <_nv044833rm>:
  7c10f0:	f3 0f 1e fa          	endbr64 
  7c10f4:	41 57                	push   r15
  7c10f6:	41 56                	push   r14
  7c10f8:	49 89 fe             	mov    r14,rdi
  7c10fb:	41 55                	push   r13
  7c10fd:	49 89 cd             	mov    r13,rcx
  7c1100:	41 54                	push   r12
  7c1102:	53                   	push   rbx
  7c1103:	48 83 ed 10          	sub    rbp,0x10
  7c1107:	48 8b 87 60 1e 00 00 	mov    rax,QWORD PTR [rdi+0x1e60]
  7c110e:	48 89 f3             	mov    rbx,rsi
  7c1111:	4c 8b bf 80 1f 00 00 	mov    r15,QWORD PTR [rdi+0x1f80]
  7c1118:	48 89 45 08          	mov    QWORD PTR [rbp+0x8],rax
  7c111c:	48 85 c0             	test   rax,rax
  7c111f:	74 09                	je     7c112a <_nv044833rm+0x3a>
  7c1121:	80 b8 c5 0c 00 00 00 	cmp    BYTE PTR [rax+0xcc5],0x0
  7c1128:	75 0e                	jne    7c1138 <_nv044833rm+0x48>
  7c112a:	41 80 bd 45 02 00 00 00 	cmp    BYTE PTR [r13+0x245],0x0
  7c1132:	0f 85 c8 02 00 00    	jne    7c1400 <_nv044833rm+0x310>
  7c1138:	0f b7 d2             	movzx  edx,dx
  7c113b:	4c 89 e9             	mov    rcx,r13
  7c113e:	48 89 de             	mov    rsi,rbx
  7c1141:	4c 89 f7             	mov    rdi,r14
  7c1144:	e8 00 00 00 00       	call   7c1149 <_nv044833rm+0x59>	7c1145: R_X86_64_PC32	_nv015992rm-0x4
  7c1149:	41 89 c4             	mov    r12d,eax
  7c114c:	85 c0                	test   eax,eax
  7c114e:	74 18                	je     7c1168 <_nv044833rm+0x78>
  7c1150:	5b                   	pop    rbx
  7c1151:	44 89 e0             	mov    eax,r12d
  7c1154:	41 5c                	pop    r12
  7c1156:	41 5d                	pop    r13
  7c1158:	41 5e                	pop    r14
  7c115a:	41 5f                	pop    r15
  7c115c:	48 83 c5 10          	add    rbp,0x10
  7c1160:	c3                   	ret    
  7c1161:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  7c1168:	48 8b 1b             	mov    rbx,QWORD PTR [rbx]
  7c116b:	31 ff                	xor    edi,edi
  7c116d:	45 31 c0             	xor    r8d,r8d
  7c1170:	41 b9 01 00 00 00    	mov    r9d,0x1
  7c1176:	31 c9                	xor    ecx,ecx
  7c1178:	4c 89 fe             	mov    rsi,r15
  7c117b:	48 c7 43 08 00 00 00 00 	mov    QWORD PTR [rbx+0x8],0x0	7c117f: R_X86_64_32S	.data+0x4b520
  7c1183:	48 89 da             	mov    rdx,rbx
  7c1186:	48 c7 43 18 00 00 00 00 	mov    QWORD PTR [rbx+0x18],0x0	7c118a: R_X86_64_32S	_nv044827rm
  7c118e:	41 0f b6 45 28       	movzx  eax,BYTE PTR [r13+0x28]
  7c1193:	c6 43 29 00          	mov    BYTE PTR [rbx+0x29],0x0
  7c1197:	88 43 28             	mov    BYTE PTR [rbx+0x28],al
  7c119a:	41 0f b6 45 2a       	movzx  eax,BYTE PTR [r13+0x2a]
  7c119f:	88 43 2a             	mov    BYTE PTR [rbx+0x2a],al
  7c11a2:	41 0f b6 85 44 02 00 00 	movzx  eax,BYTE PTR [r13+0x244]
  7c11aa:	88 83 44 02 00 00    	mov    BYTE PTR [rbx+0x244],al
  7c11b0:	41 0f b7 85 45 02 00 00 	movzx  eax,WORD PTR [r13+0x245]
  7c11b8:	66 89 83 45 02 00 00 	mov    WORD PTR [rbx+0x245],ax
  7c11bf:	41 8b 45 40          	mov    eax,DWORD PTR [r13+0x40]
  7c11c3:	66 89 bb b4 01 00 00 	mov    WORD PTR [rbx+0x1b4],di
  7c11ca:	4c 89 f7             	mov    rdi,r14
  7c11cd:	66 44 89 83 fc 01 00 00 	mov    WORD PTR [rbx+0x1fc],r8w
  7c11d5:	41 b8 fe 00 00 00    	mov    r8d,0xfe
  7c11db:	89 43 40             	mov    DWORD PTR [rbx+0x40],eax
  7c11de:	c6 43 44 01          	mov    BYTE PTR [rbx+0x44],0x1
  7c11e2:	c7 43 2c 00 00 00 00 	mov    DWORD PTR [rbx+0x2c],0x0
  7c11e9:	66 44 89 4b 4c       	mov    WORD PTR [rbx+0x4c],r9w
  7c11ee:	45 8b 4d 30          	mov    r9d,DWORD PTR [r13+0x30]
  7c11f2:	e8 00 00 00 00       	call   7c11f7 <_nv044833rm+0x107>	7c11f3: R_X86_64_PC32	_nv044886rm-0x4
  7c11f7:	41 89 c4             	mov    r12d,eax
  7c11fa:	85 c0                	test   eax,eax
  7c11fc:	0f 85 4e 02 00 00    	jne    7c1450 <_nv044833rm+0x360>
  7c1202:	31 f6                	xor    esi,esi
  7c1204:	41 b8 fe 00 00 00    	mov    r8d,0xfe
  7c120a:	b9 02 00 00 00       	mov    ecx,0x2
  7c120f:	48 89 da             	mov    rdx,rbx
  7c1212:	66 89 b3 dc 00 00 00 	mov    WORD PTR [rbx+0xdc],si
  7c1219:	45 8b 4d 38          	mov    r9d,DWORD PTR [r13+0x38]
  7c121d:	4c 89 fe             	mov    rsi,r15
  7c1220:	4c 89 f7             	mov    rdi,r14
  7c1223:	e8 00 00 00 00       	call   7c1228 <_nv044833rm+0x138>	7c1224: R_X86_64_PC32	_nv044886rm-0x4
  7c1228:	41 89 c4             	mov    r12d,eax
  7c122b:	85 c0                	test   eax,eax
  7c122d:	0f 85 3d 02 00 00    	jne    7c1470 <_nv044833rm+0x380>
  7c1233:	31 c9                	xor    ecx,ecx
  7c1235:	41 b8 fe 00 00 00    	mov    r8d,0xfe
  7c123b:	48 89 da             	mov    rdx,rbx
  7c123e:	4c 89 fe             	mov    rsi,r15
  7c1241:	66 89 8b 94 00 00 00 	mov    WORD PTR [rbx+0x94],cx
  7c1248:	45 8b 4d 34          	mov    r9d,DWORD PTR [r13+0x34]
  7c124c:	4c 89 f7             	mov    rdi,r14
  7c124f:	b9 01 00 00 00       	mov    ecx,0x1
  7c1254:	e8 00 00 00 00       	call   7c1259 <_nv044833rm+0x169>	7c1255: R_X86_64_PC32	_nv044886rm-0x4
  7c1259:	41 89 c4             	mov    r12d,eax
  7c125c:	85 c0                	test   eax,eax
  7c125e:	0f 85 2c 02 00 00    	jne    7c1490 <_nv044833rm+0x3a0>
  7c1264:	31 d2                	xor    edx,edx
  7c1266:	41 ba ff ff ff ff    	mov    r10d,0xffffffff
  7c126c:	b9 04 00 00 00       	mov    ecx,0x4
  7c1271:	4c 89 fe             	mov    rsi,r15
  7c1274:	66 89 93 24 01 00 00 	mov    WORD PTR [rbx+0x124],dx
  7c127b:	45 8b 4d 3c          	mov    r9d,DWORD PTR [r13+0x3c]
  7c127f:	48 89 da             	mov    rdx,rbx
  7c1282:	4c 89 f7             	mov    rdi,r14
  7c1285:	41 b8 fe 00 00 00    	mov    r8d,0xfe
  7c128b:	45 85 c9             	test   r9d,r9d
  7c128e:	45 0f 44 ca          	cmove  r9d,r10d
  7c1292:	e8 00 00 00 00       	call   7c1297 <_nv044833rm+0x1a7>	7c1293: R_X86_64_PC32	_nv044886rm-0x4
  7c1297:	41 ba ff ff ff ff    	mov    r10d,0xffffffff
  7c129d:	85 c0                	test   eax,eax
  7c129f:	41 89 c4             	mov    r12d,eax
  7c12a2:	0f 85 08 02 00 00    	jne    7c14b0 <_nv044833rm+0x3c0>
  7c12a8:	31 c0                	xor    eax,eax
  7c12aa:	41 b8 fe 00 00 00    	mov    r8d,0xfe
  7c12b0:	b9 05 00 00 00       	mov    ecx,0x5
  7c12b5:	48 89 da             	mov    rdx,rbx
  7c12b8:	66 89 83 6c 01 00 00 	mov    WORD PTR [rbx+0x16c],ax
  7c12bf:	45 8b 4d 40          	mov    r9d,DWORD PTR [r13+0x40]
  7c12c3:	4c 89 fe             	mov    rsi,r15
  7c12c6:	4c 89 f7             	mov    rdi,r14
  7c12c9:	45 85 c9             	test   r9d,r9d
  7c12cc:	45 0f 44 ca          	cmove  r9d,r10d
  7c12d0:	e8 00 00 00 00       	call   7c12d5 <_nv044833rm+0x1e5>	7c12d1: R_X86_64_PC32	_nv044886rm-0x4
  7c12d5:	41 89 c4             	mov    r12d,eax
  7c12d8:	85 c0                	test   eax,eax
  7c12da:	0f 85 f0 01 00 00    	jne    7c14d0 <_nv044833rm+0x3e0>
  7c12e0:	41 80 7d 46 00       	cmp    BYTE PTR [r13+0x46],0x0
  7c12e5:	74 1a                	je     7c1301 <_nv044833rm+0x211>
  7c12e7:	48 8b 45 08          	mov    rax,QWORD PTR [rbp+0x8]
  7c12eb:	48 85 c0             	test   rax,rax
  7c12ee:	0f 84 3c 01 00 00    	je     7c1430 <_nv044833rm+0x340>
  7c12f4:	80 b8 c6 0c 00 00 00 	cmp    BYTE PTR [rax+0xcc6],0x0
  7c12fb:	0f 84 2f 01 00 00    	je     7c1430 <_nv044833rm+0x340>
  7c1301:	49 8d 55 46          	lea    rdx,[r13+0x46]
  7c1305:	48 8d 7b 46          	lea    rdi,[rbx+0x46]
  7c1309:	b9 06 00 00 00       	mov    ecx,0x6
  7c130e:	be 06 00 00 00       	mov    esi,0x6
  7c1313:	e8 00 00 00 00       	call   7c1318 <_nv044833rm+0x228>	7c1314: R_X86_64_PC32	_nv044112rm-0x4
  7c1318:	48 c7 83 48 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x248],0x0	7c131f: R_X86_64_32S	.text+0x7bd150
  7c1323:	48 c7 83 50 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x250],0x0	7c132a: R_X86_64_32S	_nv044980rm
  7c132e:	48 c7 83 58 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x258],0x0	7c1335: R_X86_64_32S	_nv044979rm
  7c1339:	48 c7 83 60 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x260],0x0	7c1340: R_X86_64_32S	_nv044981rm
  7c1344:	48 c7 83 68 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x268],0x0	7c134b: R_X86_64_32S	_nv044982rm
  7c134f:	48 c7 83 70 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x270],0x0	7c1356: R_X86_64_32S	_nv044888rm
  7c135a:	48 c7 83 78 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x278],0x0	7c1361: R_X86_64_32S	_nv044886rm
  7c1365:	48 c7 83 80 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x280],0x0	7c136c: R_X86_64_32S	.text+0x7bda00
  7c1370:	48 c7 83 88 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x288],0x0	7c1377: R_X86_64_32S	.text+0x7bd950
  7c137b:	48 c7 83 90 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x290],0x0	7c1382: R_X86_64_32S	.text+0x7bd170
  7c1386:	48 c7 83 98 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x298],0x0	7c138d: R_X86_64_32S	.text+0x7bd180
  7c1391:	48 c7 83 a0 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2a0],0x0	7c1398: R_X86_64_32S	.text+0x7bd190
  7c139c:	48 c7 83 a8 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2a8],0x0	7c13a3: R_X86_64_32S	_nv044986rm
  7c13a7:	48 c7 83 b0 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2b0],0x0	7c13ae: R_X86_64_32S	_nv044887rm
  7c13b2:	48 c7 83 b8 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2b8],0x0	7c13b9: R_X86_64_32S	_nv044896rm
  7c13bd:	48 c7 83 c0 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2c0],0x0	7c13c4: R_X86_64_32S	.text+0x7bd1a0
  7c13c8:	48 c7 83 c8 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2c8],0x0	7c13cf: R_X86_64_32S	_nv044976rm
  7c13d3:	48 c7 83 d0 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2d0],0x0	7c13da: R_X86_64_32S	.text+0x7bd160
  7c13de:	48 c7 83 d8 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2d8],0x0	7c13e5: R_X86_64_32S	_nv044885rm
  7c13e9:	48 c7 83 e0 02 00 00 00 00 00 00 	mov    QWORD PTR [rbx+0x2e0],0x0	7c13f0: R_X86_64_32S	_nv044978rm
  7c13f4:	e9 57 fd ff ff       	jmp    7c1150 <_nv044833rm+0x60>
  7c13f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
  7c1400:	be 00 00 18 0b       	mov    esi,0xb180000
  7c1405:	bf 85 8a 92 0e       	mov    edi,0xe928a85
  7c140a:	31 c0                	xor    eax,eax
  7c140c:	41 bc 40 00 00 00    	mov    r12d,0x40
  7c1412:	e8 00 00 00 00       	call   7c1417 <_nv044833rm+0x327>	7c1413: R_X86_64_PC32	_nv039914rm-0x4
  7c1417:	bf 18 0b 00 00       	mov    edi,0xb18
  7c141c:	e8 00 00 00 00       	call   7c1421 <_nv044833rm+0x331>	7c141d: R_X86_64_PC32	_nv039090rm-0x4
  7c1421:	e9 2a fd ff ff       	jmp    7c1150 <_nv044833rm+0x60>
  7c1426:	66 2e 0f 1f 84 00 00 00 00 00 	nop    WORD PTR cs:[rax+rax*1+0x0]
  7c1430:	be 00 00 ac 0b       	mov    esi,0xbac0000
  7c1435:	bf 85 8a 92 0e       	mov    edi,0xe928a85
  7c143a:	31 c0                	xor    eax,eax
  7c143c:	41 bc 56 00 00 00    	mov    r12d,0x56
  7c1442:	e8 00 00 00 00       	call   7c1447 <_nv044833rm+0x357>	7c1443: R_X86_64_PC32	_nv039914rm-0x4
  7c1447:	e9 04 fd ff ff       	jmp    7c1150 <_nv044833rm+0x60>
  7c144c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
  7c1450:	be 00 00 64 0b       	mov    esi,0xb640000
  7c1455:	bf 85 8a 92 0e       	mov    edi,0xe928a85
  7c145a:	31 c0                	xor    eax,eax
  7c145c:	e8 00 00 00 00       	call   7c1461 <_nv044833rm+0x371>	7c145d: R_X86_64_PC32	_nv039914rm-0x4
  7c1461:	bf 64 0b 00 00       	mov    edi,0xb64
  7c1466:	e8 00 00 00 00       	call   7c146b <_nv044833rm+0x37b>	7c1467: R_X86_64_PC32	_nv039090rm-0x4
  7c146b:	e9 e0 fc ff ff       	jmp    7c1150 <_nv044833rm+0x60>
  7c1470:	be 00 00 6f 0b       	mov    esi,0xb6f0000
  7c1475:	bf 85 8a 92 0e       	mov    edi,0xe928a85
  7c147a:	31 c0                	xor    eax,eax
  7c147c:	e8 00 00 00 00       	call   7c1481 <_nv044833rm+0x391>	7c147d: R_X86_64_PC32	_nv039914rm-0x4
  7c1481:	bf 6f 0b 00 00       	mov    edi,0xb6f
  7c1486:	e8 00 00 00 00       	call   7c148b <_nv044833rm+0x39b>	7c1487: R_X86_64_PC32	_nv039090rm-0x4
  7c148b:	e9 c0 fc ff ff       	jmp    7c1150 <_nv044833rm+0x60>
  7c1490:	be 00 00 8c 0b       	mov    esi,0xb8c0000
  7c1495:	bf 85 8a 92 0e       	mov    edi,0xe928a85
  7c149a:	31 c0                	xor    eax,eax
  7c149c:	e8 00 00 00 00       	call   7c14a1 <_nv044833rm+0x3b1>	7c149d: R_X86_64_PC32	_nv039914rm-0x4
  7c14a1:	bf 8c 0b 00 00       	mov    edi,0xb8c
  7c14a6:	e8 00 00 00 00       	call   7c14ab <_nv044833rm+0x3bb>	7c14a7: R_X86_64_PC32	_nv039090rm-0x4
  7c14ab:	e9 a0 fc ff ff       	jmp    7c1150 <_nv044833rm+0x60>
  7c14b0:	be 00 00 99 0b       	mov    esi,0xb990000
  7c14b5:	bf 85 8a 92 0e       	mov    edi,0xe928a85
  7c14ba:	31 c0                	xor    eax,eax
  7c14bc:	e8 00 00 00 00       	call   7c14c1 <_nv044833rm+0x3d1>	7c14bd: R_X86_64_PC32	_nv039914rm-0x4
  7c14c1:	bf 99 0b 00 00       	mov    edi,0xb99
  7c14c6:	e8 00 00 00 00       	call   7c14cb <_nv044833rm+0x3db>	7c14c7: R_X86_64_PC32	_nv039090rm-0x4
  7c14cb:	e9 80 fc ff ff       	jmp    7c1150 <_nv044833rm+0x60>
  7c14d0:	be 00 00 a6 0b       	mov    esi,0xba60000
  7c14d5:	bf 85 8a 92 0e       	mov    edi,0xe928a85
  7c14da:	31 c0                	xor    eax,eax
  7c14dc:	e8 00 00 00 00       	call   7c14e1 <_nv044833rm+0x3f1>	7c14dd: R_X86_64_PC32	_nv039914rm-0x4
  7c14e1:	bf a6 0b 00 00       	mov    edi,0xba6
  7c14e6:	e8 00 00 00 00       	call   7c14eb <_nv044833rm+0x3fb>	7c14e7: R_X86_64_PC32	_nv039090rm-0x4
  7c14eb:	e9 60 fc ff ff       	jmp    7c1150 <_nv044833rm+0x60>
