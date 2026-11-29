
/out/neorv32.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	80002117          	auipc	sp,0x80002
   4:	00010113          	mv	sp,sp
   8:	3200f073          	csrci	mcountinhibit,1
   c:	02c000ef          	jal	38 <main>
  10:	0000006f          	j	10 <_start+0x10>

00000014 <copy_words>:
  14:	02060063          	beqz	a2,34 <copy_words+0x20>
  18:	00261613          	slli	a2,a2,0x2
  1c:	00c58633          	add	a2,a1,a2
  20:	0005a783          	lw	a5,0(a1)
  24:	00458593          	addi	a1,a1,4
  28:	00450513          	addi	a0,a0,4
  2c:	fef52e23          	sw	a5,-4(a0)
  30:	fec598e3          	bne	a1,a2,20 <copy_words+0xc>
  34:	00008067          	ret

00000038 <main>:
  38:	fb010113          	addi	sp,sp,-80 # 80001fb0 <destination+0x1bb0>
  3c:	36e4b7b7          	lui	a5,0x36e4b
  40:	04812423          	sw	s0,72(sp)
  44:	03312e23          	sw	s3,60(sp)
  48:	03a12023          	sw	s10,32(sp)
  4c:	80000837          	lui	a6,0x80000
  50:	80000437          	lui	s0,0x80000
  54:	0ed78793          	addi	a5,a5,237 # 36e4b0ed <words_by_size+0x36e4af0d>
  58:	f0001d37          	lui	s10,0xf0001
  5c:	03712623          	sw	s7,44(sp)
  60:	04112623          	sw	ra,76(sp)
  64:	04912223          	sw	s1,68(sp)
  68:	05212023          	sw	s2,64(sp)
  6c:	03412c23          	sw	s4,56(sp)
  70:	03512a23          	sw	s5,52(sp)
  74:	03612823          	sw	s6,48(sp)
  78:	03812423          	sw	s8,40(sp)
  7c:	03912223          	sw	s9,36(sp)
  80:	01b12e23          	sw	s11,28(sp)
  84:	1e000993          	li	s3,480
  88:	00080b93          	mv	s7,a6
  8c:	40040413          	addi	s0,s0,1024 # 80000400 <destination>
  90:	00f12623          	sw	a5,12(sp)
  94:	400d0d13          	addi	s10,s10,1024 # f0001400 <__stack_top+0x6ffff400>
  98:	0009a483          	lw	s1,0(s3)
  9c:	00000d93          	li	s11,0
  a0:	00249913          	slli	s2,s1,0x2
  a4:	00849793          	slli	a5,s1,0x8
  a8:	012b8cb3          	add	s9,s7,s2
  ac:	00f12423          	sw	a5,8(sp)
  b0:	00812783          	lw	a5,8(sp)
  b4:	00c12703          	lw	a4,12(sp)
  b8:	00040c13          	mv	s8,s0
  bc:	01b7c7b3          	xor	a5,a5,s11
  c0:	00e7c7b3          	xor	a5,a5,a4
  c4:	00040613          	mv	a2,s0
  c8:	000b8713          	mv	a4,s7
  cc:	00779693          	slli	a3,a5,0x7
  d0:	0097d593          	srli	a1,a5,0x9
  d4:	00b6c6b3          	xor	a3,a3,a1
  d8:	00879793          	slli	a5,a5,0x8
  dc:	00f6c7b3          	xor	a5,a3,a5
  e0:	fff7c693          	not	a3,a5
  e4:	00f72023          	sw	a5,0(a4)
  e8:	00d62023          	sw	a3,0(a2)
  ec:	00470713          	addi	a4,a4,4
  f0:	00460613          	addi	a2,a2,4
  f4:	fcec9ce3          	bne	s9,a4,cc <main+0x94>
  f8:	b00027f3          	csrr	a5,mcycle
  fc:	b0002373          	csrr	t1,mcycle
 100:	40f30ab3          	sub	s5,t1,a5
 104:	b0002b73          	csrr	s6,mcycle
 108:	f0001537          	lui	a0,0xf0001
 10c:	00048613          	mv	a2,s1
 110:	000b8593          	mv	a1,s7
 114:	f01ff0ef          	jal	14 <copy_words>
 118:	b00028f3          	csrr	a7,mcycle
 11c:	41688b33          	sub	s6,a7,s6
 120:	b0002a73          	csrr	s4,mcycle
 124:	f00015b7          	lui	a1,0xf0001
 128:	00048613          	mv	a2,s1
 12c:	00040513          	mv	a0,s0
 130:	ee5ff0ef          	jal	14 <copy_words>
 134:	b00025f3          	csrr	a1,mcycle
 138:	00000693          	li	a3,0
 13c:	414585b3          	sub	a1,a1,s4
 140:	000b8713          	mv	a4,s7
 144:	00072783          	lw	a5,0(a4)
 148:	000c2603          	lw	a2,0(s8)
 14c:	00470713          	addi	a4,a4,4
 150:	004c0c13          	addi	s8,s8,4
 154:	40c787b3          	sub	a5,a5,a2
 158:	00f037b3          	snez	a5,a5
 15c:	00f686b3          	add	a3,a3,a5
 160:	feec92e3          	bne	s9,a4,144 <main+0x10c>
 164:	012d2023          	sw	s2,0(s10)
 168:	01bd2023          	sw	s11,0(s10)
 16c:	015d2023          	sw	s5,0(s10)
 170:	016d2023          	sw	s6,0(s10)
 174:	00bd2023          	sw	a1,0(s10)
 178:	00dd2023          	sw	a3,0(s10)
 17c:	001d8d93          	addi	s11,s11,1
 180:	00300793          	li	a5,3
 184:	f2fd96e3          	bne	s11,a5,b0 <main+0x78>
 188:	00498993          	addi	s3,s3,4
 18c:	1f400793          	li	a5,500
 190:	f13794e3          	bne	a5,s3,98 <main+0x60>
 194:	04c12083          	lw	ra,76(sp)
 198:	04812403          	lw	s0,72(sp)
 19c:	ec40d7b7          	lui	a5,0xec40d
 1a0:	00e78793          	addi	a5,a5,14 # ec40d00e <__stack_top+0x6c40b00e>
 1a4:	00fd2023          	sw	a5,0(s10)
 1a8:	04412483          	lw	s1,68(sp)
 1ac:	04012903          	lw	s2,64(sp)
 1b0:	03c12983          	lw	s3,60(sp)
 1b4:	03812a03          	lw	s4,56(sp)
 1b8:	03412a83          	lw	s5,52(sp)
 1bc:	03012b03          	lw	s6,48(sp)
 1c0:	02c12b83          	lw	s7,44(sp)
 1c4:	02812c03          	lw	s8,40(sp)
 1c8:	02412c83          	lw	s9,36(sp)
 1cc:	02012d03          	lw	s10,32(sp)
 1d0:	01c12d83          	lw	s11,28(sp)
 1d4:	00000513          	li	a0,0
 1d8:	05010113          	addi	sp,sp,80
 1dc:	00008067          	ret

000001e0 <words_by_size>:
 1e0:	00000001 00000008 00000010 00000040     ............@...
 1f0:	00000100                                ....
