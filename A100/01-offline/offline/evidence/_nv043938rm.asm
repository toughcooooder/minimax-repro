
/usr/src/nvidia-550.90.07/nvidia/nv-kernel.o_binary:     file format elf64-x86-64


Disassembly of section .text:

0000000000854df0 <_nv043938rm>:
  854df0:	f3 0f 1e fa          	endbr64 
  854df4:	b8 01 01 00 00       	mov    eax,0x101
  854df9:	ba 01 01 00 00       	mov    edx,0x101
  854dfe:	b9 01 01 00 00       	mov    ecx,0x101
  854e03:	bf 01 01 00 00       	mov    edi,0x101
  854e08:	41 b8 01 01 00 00    	mov    r8d,0x101
  854e0e:	66 89 86 5f 09 00 00 	mov    WORD PTR [rsi+0x95f],ax
  854e15:	41 b9 01 01 00 00    	mov    r9d,0x101
  854e1b:	48 b8 01 01 01 01 01 01 01 01 	movabs rax,0x101010101010101
  854e25:	66 89 96 70 09 00 00 	mov    WORD PTR [rsi+0x970],dx
  854e2c:	41 ba 01 01 00 00    	mov    r10d,0x101
  854e32:	41 bb 01 01 00 00    	mov    r11d,0x101
  854e38:	ba 01 01 00 00       	mov    edx,0x101
  854e3d:	66 89 8e 87 09 00 00 	mov    WORD PTR [rsi+0x987],cx
  854e44:	b9 01 01 00 00       	mov    ecx,0x101
  854e49:	66 89 be 8b 09 00 00 	mov    WORD PTR [rsi+0x98b],di
  854e50:	bf 01 01 00 00       	mov    edi,0x101
  854e55:	66 44 89 86 8e 09 00 00 	mov    WORD PTR [rsi+0x98e],r8w
  854e5d:	41 b8 01 01 00 00    	mov    r8d,0x101
  854e63:	48 89 86 9a 09 00 00 	mov    QWORD PTR [rsi+0x99a],rax
  854e6a:	66 44 89 8e bf 09 00 00 	mov    WORD PTR [rsi+0x9bf],r9w
  854e72:	41 b9 01 01 00 00    	mov    r9d,0x101
  854e78:	66 44 89 96 c2 09 00 00 	mov    WORD PTR [rsi+0x9c2],r10w
  854e80:	41 ba 01 01 00 00    	mov    r10d,0x101
  854e86:	66 44 89 9e d7 09 00 00 	mov    WORD PTR [rsi+0x9d7],r11w
  854e8e:	41 bb 01 01 00 00    	mov    r11d,0x101
  854e94:	66 89 96 e0 09 00 00 	mov    WORD PTR [rsi+0x9e0],dx
  854e9b:	ba 01 01 00 00       	mov    edx,0x101
  854ea0:	66 89 8e e4 09 00 00 	mov    WORD PTR [rsi+0x9e4],cx
  854ea7:	b9 01 01 00 00       	mov    ecx,0x101
  854eac:	c7 86 64 09 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0x964],0x1010101
  854eb6:	c6 86 6a 09 00 00 01 	mov    BYTE PTR [rsi+0x96a],0x1
  854ebd:	c6 86 6d 09 00 00 01 	mov    BYTE PTR [rsi+0x96d],0x1
  854ec4:	c6 86 6f 09 00 00 01 	mov    BYTE PTR [rsi+0x96f],0x1
  854ecb:	c6 86 74 09 00 00 01 	mov    BYTE PTR [rsi+0x974],0x1
  854ed2:	c6 86 76 09 00 00 01 	mov    BYTE PTR [rsi+0x976],0x1
  854ed9:	c6 86 97 09 00 00 01 	mov    BYTE PTR [rsi+0x997],0x1
  854ee0:	c7 86 a5 09 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0x9a5],0x1010101
  854eea:	c6 86 ab 09 00 00 01 	mov    BYTE PTR [rsi+0x9ab],0x1
  854ef1:	c6 86 af 09 00 00 01 	mov    BYTE PTR [rsi+0x9af],0x1
  854ef8:	c6 86 b2 09 00 00 01 	mov    BYTE PTR [rsi+0x9b2],0x1
  854eff:	c7 86 b5 09 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0x9b5],0x1010101
  854f09:	c6 86 bb 09 00 00 01 	mov    BYTE PTR [rsi+0x9bb],0x1
  854f10:	c6 86 c7 09 00 00 01 	mov    BYTE PTR [rsi+0x9c7],0x1
  854f17:	c7 86 cd 09 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0x9cd],0x1010101
  854f21:	c6 86 d1 09 00 00 01 	mov    BYTE PTR [rsi+0x9d1],0x1
  854f28:	c6 86 da 09 00 00 01 	mov    BYTE PTR [rsi+0x9da],0x1
  854f2f:	c6 86 e7 09 00 00 01 	mov    BYTE PTR [rsi+0x9e7],0x1
  854f36:	c7 86 e8 09 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0x9e8],0x1010101
  854f40:	c6 86 ee 09 00 00 01 	mov    BYTE PTR [rsi+0x9ee],0x1
  854f47:	c6 86 f0 09 00 00 01 	mov    BYTE PTR [rsi+0x9f0],0x1
  854f4e:	c6 86 f3 09 00 00 01 	mov    BYTE PTR [rsi+0x9f3],0x1
  854f55:	66 89 be f4 09 00 00 	mov    WORD PTR [rsi+0x9f4],di
  854f5c:	bf 01 01 00 00       	mov    edi,0x101
  854f61:	66 44 89 86 f8 09 00 00 	mov    WORD PTR [rsi+0x9f8],r8w
  854f69:	41 b8 01 01 00 00    	mov    r8d,0x101
  854f6f:	66 44 89 8e 0a 0a 00 00 	mov    WORD PTR [rsi+0xa0a],r9w
  854f77:	41 b9 01 01 00 00    	mov    r9d,0x101
  854f7d:	66 44 89 96 0f 0a 00 00 	mov    WORD PTR [rsi+0xa0f],r10w
  854f85:	41 ba 01 01 00 00    	mov    r10d,0x101
  854f8b:	66 44 89 9e 19 0a 00 00 	mov    WORD PTR [rsi+0xa19],r11w
  854f93:	41 bb 01 01 00 00    	mov    r11d,0x101
  854f99:	66 89 96 22 0a 00 00 	mov    WORD PTR [rsi+0xa22],dx
  854fa0:	ba 01 01 00 00       	mov    edx,0x101
  854fa5:	66 89 8e 31 0a 00 00 	mov    WORD PTR [rsi+0xa31],cx
  854fac:	b9 01 01 00 00       	mov    ecx,0x101
  854fb1:	66 89 be 36 0a 00 00 	mov    WORD PTR [rsi+0xa36],di
  854fb8:	bf 01 01 00 00       	mov    edi,0x101
  854fbd:	66 44 89 86 46 0a 00 00 	mov    WORD PTR [rsi+0xa46],r8w
  854fc5:	41 b8 01 01 00 00    	mov    r8d,0x101
  854fcb:	66 44 89 8e 5a 0a 00 00 	mov    WORD PTR [rsi+0xa5a],r9w
  854fd3:	41 b9 01 01 00 00    	mov    r9d,0x101
  854fd9:	66 44 89 96 5e 0a 00 00 	mov    WORD PTR [rsi+0xa5e],r10w
  854fe1:	41 ba 01 01 00 00    	mov    r10d,0x101
  854fe7:	c6 86 f7 09 00 00 01 	mov    BYTE PTR [rsi+0x9f7],0x1
  854fee:	c6 86 04 0a 00 00 01 	mov    BYTE PTR [rsi+0xa04],0x1
  854ff5:	c6 86 07 0a 00 00 01 	mov    BYTE PTR [rsi+0xa07],0x1
  854ffc:	c6 86 14 0a 00 00 01 	mov    BYTE PTR [rsi+0xa14],0x1
  855003:	c6 86 1f 0a 00 00 01 	mov    BYTE PTR [rsi+0xa1f],0x1
  85500a:	c6 86 21 0a 00 00 01 	mov    BYTE PTR [rsi+0xa21],0x1
  855011:	c6 86 25 0a 00 00 01 	mov    BYTE PTR [rsi+0xa25],0x1
  855018:	c6 86 27 0a 00 00 01 	mov    BYTE PTR [rsi+0xa27],0x1
  85501f:	c6 86 2e 0a 00 00 01 	mov    BYTE PTR [rsi+0xa2e],0x1
  855026:	c6 86 35 0a 00 00 01 	mov    BYTE PTR [rsi+0xa35],0x1
  85502d:	c6 86 39 0a 00 00 01 	mov    BYTE PTR [rsi+0xa39],0x1
  855034:	c6 86 3b 0a 00 00 01 	mov    BYTE PTR [rsi+0xa3b],0x1
  85503b:	c6 86 3e 0a 00 00 01 	mov    BYTE PTR [rsi+0xa3e],0x1
  855042:	c6 86 41 0a 00 00 01 	mov    BYTE PTR [rsi+0xa41],0x1
  855049:	c6 86 4c 0a 00 00 01 	mov    BYTE PTR [rsi+0xa4c],0x1
  855050:	c6 86 4f 0a 00 00 01 	mov    BYTE PTR [rsi+0xa4f],0x1
  855057:	c6 86 53 0a 00 00 01 	mov    BYTE PTR [rsi+0xa53],0x1
  85505e:	c6 86 56 0a 00 00 01 	mov    BYTE PTR [rsi+0xa56],0x1
  855065:	c6 86 58 0a 00 00 01 	mov    BYTE PTR [rsi+0xa58],0x1
  85506c:	c7 86 60 0a 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xa60],0x1010101
  855076:	c6 86 65 0a 00 00 01 	mov    BYTE PTR [rsi+0xa65],0x1
  85507d:	c6 86 6b 0a 00 00 01 	mov    BYTE PTR [rsi+0xa6b],0x1
  855084:	66 44 89 9e 78 0a 00 00 	mov    WORD PTR [rsi+0xa78],r11w
  85508c:	41 bb 01 01 00 00    	mov    r11d,0x101
  855092:	66 89 96 80 0a 00 00 	mov    WORD PTR [rsi+0xa80],dx
  855099:	ba 01 01 00 00       	mov    edx,0x101
  85509e:	66 89 8e 90 0a 00 00 	mov    WORD PTR [rsi+0xa90],cx
  8550a5:	b9 01 01 00 00       	mov    ecx,0x101
  8550aa:	66 89 be a0 0a 00 00 	mov    WORD PTR [rsi+0xaa0],di
  8550b1:	bf 01 01 00 00       	mov    edi,0x101
  8550b6:	66 44 89 86 a4 0a 00 00 	mov    WORD PTR [rsi+0xaa4],r8w
  8550be:	41 b8 01 01 00 00    	mov    r8d,0x101
  8550c4:	66 44 89 8e b0 0a 00 00 	mov    WORD PTR [rsi+0xab0],r9w
  8550cc:	41 b9 01 01 00 00    	mov    r9d,0x101
  8550d2:	66 44 89 96 0b 0b 00 00 	mov    WORD PTR [rsi+0xb0b],r10w
  8550da:	41 ba 01 01 00 00    	mov    r10d,0x101
  8550e0:	66 44 89 9e 10 0b 00 00 	mov    WORD PTR [rsi+0xb10],r11w
  8550e8:	41 bb 01 01 00 00    	mov    r11d,0x101
  8550ee:	66 89 96 18 0b 00 00 	mov    WORD PTR [rsi+0xb18],dx
  8550f5:	ba 01 01 00 00       	mov    edx,0x101
  8550fa:	66 89 8e 1c 0b 00 00 	mov    WORD PTR [rsi+0xb1c],cx
  855101:	b9 01 01 00 00       	mov    ecx,0x101
  855106:	66 89 be 1f 0b 00 00 	mov    WORD PTR [rsi+0xb1f],di
  85510d:	bf 01 01 00 00       	mov    edi,0x101
  855112:	66 44 89 86 26 0b 00 00 	mov    WORD PTR [rsi+0xb26],r8w
  85511a:	41 b8 01 01 00 00    	mov    r8d,0x101
  855120:	48 89 86 a8 0a 00 00 	mov    QWORD PTR [rsi+0xaa8],rax
  855127:	66 44 89 8e 33 0b 00 00 	mov    WORD PTR [rsi+0xb33],r9w
  85512f:	41 b9 01 01 00 00    	mov    r9d,0x101
  855135:	66 44 89 96 39 0b 00 00 	mov    WORD PTR [rsi+0xb39],r10w
  85513d:	41 ba 01 01 00 00    	mov    r10d,0x101
  855143:	c6 86 7b 0a 00 00 01 	mov    BYTE PTR [rsi+0xa7b],0x1
  85514a:	c6 86 7d 0a 00 00 01 	mov    BYTE PTR [rsi+0xa7d],0x1
  855151:	c6 86 7f 0a 00 00 01 	mov    BYTE PTR [rsi+0xa7f],0x1
  855158:	c6 86 8d 0a 00 00 01 	mov    BYTE PTR [rsi+0xa8d],0x1
  85515f:	c6 86 93 0a 00 00 01 	mov    BYTE PTR [rsi+0xa93],0x1
  855166:	c7 86 95 0a 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xa95],0x1010101
  855170:	c6 86 9a 0a 00 00 01 	mov    BYTE PTR [rsi+0xa9a],0x1
  855177:	c7 86 9c 0a 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xa9c],0x1010101
  855181:	c6 86 a3 0a 00 00 01 	mov    BYTE PTR [rsi+0xaa3],0x1
  855188:	c6 86 e0 0a 00 00 01 	mov    BYTE PTR [rsi+0xae0],0x1
  85518f:	c6 86 0f 0b 00 00 01 	mov    BYTE PTR [rsi+0xb0f],0x1
  855196:	c6 86 14 0b 00 00 01 	mov    BYTE PTR [rsi+0xb14],0x1
  85519d:	c6 86 17 0b 00 00 01 	mov    BYTE PTR [rsi+0xb17],0x1
  8551a4:	c6 86 1b 0b 00 00 01 	mov    BYTE PTR [rsi+0xb1b],0x1
  8551ab:	c6 86 22 0b 00 00 01 	mov    BYTE PTR [rsi+0xb22],0x1
  8551b2:	c6 86 24 0b 00 00 01 	mov    BYTE PTR [rsi+0xb24],0x1
  8551b9:	c6 86 2e 0b 00 00 01 	mov    BYTE PTR [rsi+0xb2e],0x1
  8551c0:	c6 86 3c 0b 00 00 01 	mov    BYTE PTR [rsi+0xb3c],0x1
  8551c7:	66 44 89 9e 3e 0b 00 00 	mov    WORD PTR [rsi+0xb3e],r11w
  8551cf:	41 bb 01 01 00 00    	mov    r11d,0x101
  8551d5:	66 89 96 41 0b 00 00 	mov    WORD PTR [rsi+0xb41],dx
  8551dc:	ba 01 01 00 00       	mov    edx,0x101
  8551e1:	66 89 8e 44 0b 00 00 	mov    WORD PTR [rsi+0xb44],cx
  8551e8:	b9 01 01 00 00       	mov    ecx,0x101
  8551ed:	66 89 be 48 0b 00 00 	mov    WORD PTR [rsi+0xb48],di
  8551f4:	bf 01 01 00 00       	mov    edi,0x101
  8551f9:	66 44 89 86 6a 0b 00 00 	mov    WORD PTR [rsi+0xb6a],r8w
  855201:	41 b8 01 01 00 00    	mov    r8d,0x101
  855207:	48 89 86 52 0b 00 00 	mov    QWORD PTR [rsi+0xb52],rax
  85520e:	66 44 89 8e 72 0b 00 00 	mov    WORD PTR [rsi+0xb72],r9w
  855216:	41 b9 01 01 00 00    	mov    r9d,0x101
  85521c:	66 44 89 96 76 0b 00 00 	mov    WORD PTR [rsi+0xb76],r10w
  855224:	41 ba 01 01 00 00    	mov    r10d,0x101
  85522a:	66 44 89 9e 7c 0b 00 00 	mov    WORD PTR [rsi+0xb7c],r11w
  855232:	41 bb 01 01 00 00    	mov    r11d,0x101
  855238:	66 89 96 94 0b 00 00 	mov    WORD PTR [rsi+0xb94],dx
  85523f:	ba 01 01 00 00       	mov    edx,0x101
  855244:	66 89 8e 9c 0b 00 00 	mov    WORD PTR [rsi+0xb9c],cx
  85524b:	b9 01 01 00 00       	mov    ecx,0x101
  855250:	c7 86 5a 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xb5a],0x1010101
  85525a:	c6 86 60 0b 00 00 01 	mov    BYTE PTR [rsi+0xb60],0x1
  855261:	c6 86 62 0b 00 00 01 	mov    BYTE PTR [rsi+0xb62],0x1
  855268:	c6 86 64 0b 00 00 01 	mov    BYTE PTR [rsi+0xb64],0x1
  85526f:	c6 86 66 0b 00 00 01 	mov    BYTE PTR [rsi+0xb66],0x1
  855276:	c6 86 6e 0b 00 00 01 	mov    BYTE PTR [rsi+0xb6e],0x1
  85527d:	c6 86 71 0b 00 00 01 	mov    BYTE PTR [rsi+0xb71],0x1
  855284:	c6 86 75 0b 00 00 01 	mov    BYTE PTR [rsi+0xb75],0x1
  85528b:	c6 86 7a 0b 00 00 01 	mov    BYTE PTR [rsi+0xb7a],0x1
  855292:	c7 86 80 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xb80],0x1010101
  85529c:	c6 86 8a 0b 00 00 01 	mov    BYTE PTR [rsi+0xb8a],0x1
  8552a3:	c6 86 8d 0b 00 00 01 	mov    BYTE PTR [rsi+0xb8d],0x1
  8552aa:	c6 86 91 0b 00 00 01 	mov    BYTE PTR [rsi+0xb91],0x1
  8552b1:	c6 86 93 0b 00 00 01 	mov    BYTE PTR [rsi+0xb93],0x1
  8552b8:	c7 86 97 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xb97],0x1010101
  8552c2:	c7 86 a0 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xba0],0x1010101
  8552cc:	c6 86 a6 0b 00 00 01 	mov    BYTE PTR [rsi+0xba6],0x1
  8552d3:	c6 86 a9 0b 00 00 01 	mov    BYTE PTR [rsi+0xba9],0x1
  8552da:	c6 86 ac 0b 00 00 01 	mov    BYTE PTR [rsi+0xbac],0x1
  8552e1:	c6 86 af 0b 00 00 01 	mov    BYTE PTR [rsi+0xbaf],0x1
  8552e8:	c6 86 b1 0b 00 00 01 	mov    BYTE PTR [rsi+0xbb1],0x1
  8552ef:	c7 86 b6 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xbb6],0x1010101
  8552f9:	66 89 be c4 0b 00 00 	mov    WORD PTR [rsi+0xbc4],di
  855300:	bf 01 01 00 00       	mov    edi,0x101
  855305:	66 44 89 86 fc 0b 00 00 	mov    WORD PTR [rsi+0xbfc],r8w
  85530d:	41 b8 01 01 00 00    	mov    r8d,0x101
  855313:	66 44 89 8e 02 0c 00 00 	mov    WORD PTR [rsi+0xc02],r9w
  85531b:	41 b9 01 01 00 00    	mov    r9d,0x101
  855321:	66 44 89 96 14 0c 00 00 	mov    WORD PTR [rsi+0xc14],r10w
  855329:	41 ba 01 01 00 00    	mov    r10d,0x101
  85532f:	66 44 89 9e 18 0c 00 00 	mov    WORD PTR [rsi+0xc18],r11w
  855337:	41 bb 01 01 00 00    	mov    r11d,0x101
  85533d:	66 89 96 25 0c 00 00 	mov    WORD PTR [rsi+0xc25],dx
  855344:	ba 01 01 00 00       	mov    edx,0x101
  855349:	48 89 86 28 0c 00 00 	mov    QWORD PTR [rsi+0xc28],rax
  855350:	66 89 8e 30 0c 00 00 	mov    WORD PTR [rsi+0xc30],cx
  855357:	b9 01 01 00 00       	mov    ecx,0x101
  85535c:	c7 86 bc 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xbbc],0x1010101
  855366:	c6 86 c6 0b 00 00 01 	mov    BYTE PTR [rsi+0xbc6],0x1
  85536d:	c6 86 c8 0b 00 00 01 	mov    BYTE PTR [rsi+0xbc8],0x1
  855374:	c6 86 cc 0b 00 00 01 	mov    BYTE PTR [rsi+0xbcc],0x1
  85537b:	c6 86 cf 0b 00 00 01 	mov    BYTE PTR [rsi+0xbcf],0x1
  855382:	c6 86 d1 0b 00 00 01 	mov    BYTE PTR [rsi+0xbd1],0x1
  855389:	c6 86 d3 0b 00 00 01 	mov    BYTE PTR [rsi+0xbd3],0x1
  855390:	c7 86 d6 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xbd6],0x1010101
  85539a:	c6 86 dc 0b 00 00 01 	mov    BYTE PTR [rsi+0xbdc],0x1
  8553a1:	c6 86 de 0b 00 00 01 	mov    BYTE PTR [rsi+0xbde],0x1
  8553a8:	c6 86 e0 0b 00 00 01 	mov    BYTE PTR [rsi+0xbe0],0x1
  8553af:	c6 86 e2 0b 00 00 01 	mov    BYTE PTR [rsi+0xbe2],0x1
  8553b6:	c7 86 e4 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xbe4],0x1010101
  8553c0:	c7 86 eb 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xbeb],0x1010101
  8553ca:	c7 86 f2 0b 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xbf2],0x1010101
  8553d4:	c6 86 fa 0b 00 00 01 	mov    BYTE PTR [rsi+0xbfa],0x1
  8553db:	c6 86 fe 0b 00 00 01 	mov    BYTE PTR [rsi+0xbfe],0x1
  8553e2:	c6 86 00 0c 00 00 01 	mov    BYTE PTR [rsi+0xc00],0x1
  8553e9:	c7 86 05 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xc05],0x1010101
  8553f3:	c6 86 09 0c 00 00 01 	mov    BYTE PTR [rsi+0xc09],0x1
  8553fa:	c6 86 0e 0c 00 00 01 	mov    BYTE PTR [rsi+0xc0e],0x1
  855401:	c7 86 10 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xc10],0x1010101
  85540b:	c6 86 1c 0c 00 00 01 	mov    BYTE PTR [rsi+0xc1c],0x1
  855412:	c6 86 1f 0c 00 00 01 	mov    BYTE PTR [rsi+0xc1f],0x1
  855419:	c7 86 34 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xc34],0x1010101
  855423:	66 89 be 38 0c 00 00 	mov    WORD PTR [rsi+0xc38],di
  85542a:	bf 01 01 00 00       	mov    edi,0x101
  85542f:	66 44 89 86 3b 0c 00 00 	mov    WORD PTR [rsi+0xc3b],r8w
  855437:	41 b8 01 01 00 00    	mov    r8d,0x101
  85543d:	66 44 89 8e 4c 0c 00 00 	mov    WORD PTR [rsi+0xc4c],r9w
  855445:	41 b9 01 01 00 00    	mov    r9d,0x101
  85544b:	66 44 89 96 50 0c 00 00 	mov    WORD PTR [rsi+0xc50],r10w
  855453:	41 ba 01 01 00 00    	mov    r10d,0x101
  855459:	66 44 89 9e 57 0c 00 00 	mov    WORD PTR [rsi+0xc57],r11w
  855461:	41 bb 01 01 00 00    	mov    r11d,0x101
  855467:	66 89 96 68 0c 00 00 	mov    WORD PTR [rsi+0xc68],dx
  85546e:	ba 01 01 00 00       	mov    edx,0x101
  855473:	66 89 8e 6b 0c 00 00 	mov    WORD PTR [rsi+0xc6b],cx
  85547a:	b9 01 01 00 00       	mov    ecx,0x101
  85547f:	66 89 be 71 0c 00 00 	mov    WORD PTR [rsi+0xc71],di
  855486:	bf 01 01 00 00       	mov    edi,0x101
  85548b:	66 44 89 86 9a 0c 00 00 	mov    WORD PTR [rsi+0xc9a],r8w
  855493:	41 b8 01 01 00 00    	mov    r8d,0x101
  855499:	48 89 86 77 0c 00 00 	mov    QWORD PTR [rsi+0xc77],rax
  8554a0:	66 44 89 8e 9d 0c 00 00 	mov    WORD PTR [rsi+0xc9d],r9w
  8554a8:	41 b9 01 01 00 00    	mov    r9d,0x101
  8554ae:	66 44 89 96 a7 0c 00 00 	mov    WORD PTR [rsi+0xca7],r10w
  8554b6:	41 ba 01 01 00 00    	mov    r10d,0x101
  8554bc:	66 44 89 9e aa 0c 00 00 	mov    WORD PTR [rsi+0xcaa],r11w
  8554c4:	41 bb 01 01 00 00    	mov    r11d,0x101
  8554ca:	c6 86 3f 0c 00 00 01 	mov    BYTE PTR [rsi+0xc3f],0x1
  8554d1:	c7 86 48 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xc48],0x1010101
  8554db:	c6 86 4e 0c 00 00 01 	mov    BYTE PTR [rsi+0xc4e],0x1
  8554e2:	c6 86 52 0c 00 00 01 	mov    BYTE PTR [rsi+0xc52],0x1
  8554e9:	c6 86 54 0c 00 00 01 	mov    BYTE PTR [rsi+0xc54],0x1
  8554f0:	c6 86 5f 0c 00 00 01 	mov    BYTE PTR [rsi+0xc5f],0x1
  8554f7:	c6 86 63 0c 00 00 01 	mov    BYTE PTR [rsi+0xc63],0x1
  8554fe:	c6 86 6e 0c 00 00 01 	mov    BYTE PTR [rsi+0xc6e],0x1
  855505:	c6 86 74 0c 00 00 01 	mov    BYTE PTR [rsi+0xc74],0x1
  85550c:	c6 86 82 0c 00 00 01 	mov    BYTE PTR [rsi+0xc82],0x1
  855513:	c6 86 84 0c 00 00 01 	mov    BYTE PTR [rsi+0xc84],0x1
  85551a:	c6 86 87 0c 00 00 01 	mov    BYTE PTR [rsi+0xc87],0x1
  855521:	c7 86 8d 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xc8d],0x1010101
  85552b:	c6 86 91 0c 00 00 01 	mov    BYTE PTR [rsi+0xc91],0x1
  855532:	c6 86 93 0c 00 00 01 	mov    BYTE PTR [rsi+0xc93],0x1
  855539:	c6 86 96 0c 00 00 01 	mov    BYTE PTR [rsi+0xc96],0x1
  855540:	c6 86 98 0c 00 00 01 	mov    BYTE PTR [rsi+0xc98],0x1
  855547:	c7 86 a2 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xca2],0x1010101
  855551:	c7 86 b0 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xcb0],0x1010101
  85555b:	c6 86 b4 0c 00 00 01 	mov    BYTE PTR [rsi+0xcb4],0x1
  855562:	66 89 96 c5 0c 00 00 	mov    WORD PTR [rsi+0xcc5],dx
  855569:	ba 01 01 00 00       	mov    edx,0x101
  85556e:	66 89 8e c8 0c 00 00 	mov    WORD PTR [rsi+0xcc8],cx
  855575:	b9 01 01 00 00       	mov    ecx,0x101
  85557a:	66 89 be d1 0c 00 00 	mov    WORD PTR [rsi+0xcd1],di
  855581:	bf 01 01 00 00       	mov    edi,0x101
  855586:	66 44 89 86 d4 0c 00 00 	mov    WORD PTR [rsi+0xcd4],r8w
  85558e:	41 b8 01 01 00 00    	mov    r8d,0x101
  855594:	48 89 86 d9 0c 00 00 	mov    QWORD PTR [rsi+0xcd9],rax
  85559b:	66 44 89 8e e1 0c 00 00 	mov    WORD PTR [rsi+0xce1],r9w
  8555a3:	41 b9 01 01 00 00    	mov    r9d,0x101
  8555a9:	66 44 89 96 ea 0c 00 00 	mov    WORD PTR [rsi+0xcea],r10w
  8555b1:	41 ba 01 01 00 00    	mov    r10d,0x101
  8555b7:	66 44 89 9e f4 0c 00 00 	mov    WORD PTR [rsi+0xcf4],r11w
  8555bf:	41 bb 01 01 00 00    	mov    r11d,0x101
  8555c5:	48 89 86 02 0d 00 00 	mov    QWORD PTR [rsi+0xd02],rax
  8555cc:	48 89 86 0a 0d 00 00 	mov    QWORD PTR [rsi+0xd0a],rax
  8555d3:	48 89 86 12 0d 00 00 	mov    QWORD PTR [rsi+0xd12],rax
  8555da:	66 89 96 1a 0d 00 00 	mov    WORD PTR [rsi+0xd1a],dx
  8555e1:	ba 01 01 00 00       	mov    edx,0x101
  8555e6:	66 89 8e 32 0d 00 00 	mov    WORD PTR [rsi+0xd32],cx
  8555ed:	b9 01 01 00 00       	mov    ecx,0x101
  8555f2:	c6 86 b9 0c 00 00 01 	mov    BYTE PTR [rsi+0xcb9],0x1
  8555f9:	c7 86 bb 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xcbb],0x1010101
  855603:	c7 86 c1 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xcc1],0x1010101
  85560d:	c7 86 cd 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xccd],0x1010101
  855617:	c6 86 d7 0c 00 00 01 	mov    BYTE PTR [rsi+0xcd7],0x1
  85561e:	c6 86 e3 0c 00 00 01 	mov    BYTE PTR [rsi+0xce3],0x1
  855625:	c6 86 e5 0c 00 00 01 	mov    BYTE PTR [rsi+0xce5],0x1
  85562c:	c6 86 e7 0c 00 00 01 	mov    BYTE PTR [rsi+0xce7],0x1
  855633:	c6 86 ec 0c 00 00 01 	mov    BYTE PTR [rsi+0xcec],0x1
  85563a:	c6 86 ef 0c 00 00 01 	mov    BYTE PTR [rsi+0xcef],0x1
  855641:	c6 86 f2 0c 00 00 01 	mov    BYTE PTR [rsi+0xcf2],0x1
  855648:	c6 86 f7 0c 00 00 01 	mov    BYTE PTR [rsi+0xcf7],0x1
  85564f:	c7 86 f8 0c 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xcf8],0x1010101
  855659:	c6 86 1c 0d 00 00 01 	mov    BYTE PTR [rsi+0xd1c],0x1
  855660:	c6 86 27 0d 00 00 01 	mov    BYTE PTR [rsi+0xd27],0x1
  855667:	c6 86 2a 0d 00 00 01 	mov    BYTE PTR [rsi+0xd2a],0x1
  85566e:	c7 86 2c 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xd2c],0x1010101
  855678:	c6 86 34 0d 00 00 01 	mov    BYTE PTR [rsi+0xd34],0x1
  85567f:	c7 86 36 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xd36],0x1010101
  855689:	c7 86 3b 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xd3b],0x1010101
  855693:	66 89 be 42 0d 00 00 	mov    WORD PTR [rsi+0xd42],di
  85569a:	bf 01 01 00 00       	mov    edi,0x101
  85569f:	66 44 89 86 46 0d 00 00 	mov    WORD PTR [rsi+0xd46],r8w
  8556a7:	41 b8 01 01 00 00    	mov    r8d,0x101
  8556ad:	48 89 86 58 0d 00 00 	mov    QWORD PTR [rsi+0xd58],rax
  8556b4:	48 89 86 6d 0d 00 00 	mov    QWORD PTR [rsi+0xd6d],rax
  8556bb:	48 89 86 a7 0d 00 00 	mov    QWORD PTR [rsi+0xda7],rax
  8556c2:	31 c0                	xor    eax,eax
  8556c4:	c6 86 44 0d 00 00 01 	mov    BYTE PTR [rsi+0xd44],0x1
  8556cb:	c6 86 49 0d 00 00 01 	mov    BYTE PTR [rsi+0xd49],0x1
  8556d2:	c7 86 4b 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xd4b],0x1010101
  8556dc:	66 44 89 8e 4f 0d 00 00 	mov    WORD PTR [rsi+0xd4f],r9w
  8556e4:	66 44 89 96 52 0d 00 00 	mov    WORD PTR [rsi+0xd52],r10w
  8556ec:	66 44 89 9e 56 0d 00 00 	mov    WORD PTR [rsi+0xd56],r11w
  8556f4:	c6 86 60 0d 00 00 01 	mov    BYTE PTR [rsi+0xd60],0x1
  8556fb:	c7 86 63 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xd63],0x1010101
  855705:	66 89 96 6a 0d 00 00 	mov    WORD PTR [rsi+0xd6a],dx
  85570c:	c6 86 75 0d 00 00 01 	mov    BYTE PTR [rsi+0xd75],0x1
  855713:	c6 86 79 0d 00 00 01 	mov    BYTE PTR [rsi+0xd79],0x1
  85571a:	c6 86 7b 0d 00 00 01 	mov    BYTE PTR [rsi+0xd7b],0x1
  855721:	66 89 8e 7e 0d 00 00 	mov    WORD PTR [rsi+0xd7e],cx
  855728:	c6 86 80 0d 00 00 01 	mov    BYTE PTR [rsi+0xd80],0x1
  85572f:	c6 86 82 0d 00 00 01 	mov    BYTE PTR [rsi+0xd82],0x1
  855736:	c6 86 84 0d 00 00 01 	mov    BYTE PTR [rsi+0xd84],0x1
  85573d:	c7 86 89 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xd89],0x1010101
  855747:	c6 86 8d 0d 00 00 01 	mov    BYTE PTR [rsi+0xd8d],0x1
  85574e:	c6 86 8f 0d 00 00 01 	mov    BYTE PTR [rsi+0xd8f],0x1
  855755:	c7 86 a2 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xda2],0x1010101
  85575f:	66 89 be b0 0d 00 00 	mov    WORD PTR [rsi+0xdb0],di
  855766:	c6 86 b2 0d 00 00 01 	mov    BYTE PTR [rsi+0xdb2],0x1
  85576d:	c6 86 b5 0d 00 00 01 	mov    BYTE PTR [rsi+0xdb5],0x1
  855774:	c6 86 bb 0d 00 00 01 	mov    BYTE PTR [rsi+0xdbb],0x1
  85577b:	c6 86 bf 0d 00 00 01 	mov    BYTE PTR [rsi+0xdbf],0x1
  855782:	c6 86 c1 0d 00 00 01 	mov    BYTE PTR [rsi+0xdc1],0x1
  855789:	66 44 89 86 c6 0d 00 00 	mov    WORD PTR [rsi+0xdc6],r8w
  855791:	c6 86 c9 0d 00 00 01 	mov    BYTE PTR [rsi+0xdc9],0x1
  855798:	c6 86 cb 0d 00 00 01 	mov    BYTE PTR [rsi+0xdcb],0x1
  85579f:	c7 86 cd 0d 00 00 01 01 01 01 	mov    DWORD PTR [rsi+0xdcd],0x1010101
  8557a9:	c6 86 d1 0d 00 00 01 	mov    BYTE PTR [rsi+0xdd1],0x1
  8557b0:	c3                   	ret    
