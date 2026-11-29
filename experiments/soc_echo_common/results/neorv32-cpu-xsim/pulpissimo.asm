
/out/pulpissimo.elf:     file format elf32-littleriscv


Disassembly of section .text:

1a000080 <_start>:
1a000080:	02009117          	auipc	sp,0x2009
1a000084:	f8010113          	addi	sp,sp,-128 # 1c009000 <__stack_top>
1a000088:	3200f073          	csrci	mcountinhibit,1
1a00008c:	02c000ef          	jal	1a0000b8 <main>
1a000090:	0000006f          	j	1a000090 <_start+0x10>

1a000094 <copy_words>:
1a000094:	02060063          	beqz	a2,1a0000b4 <copy_words+0x20>
1a000098:	00261613          	slli	a2,a2,0x2
1a00009c:	00c58633          	add	a2,a1,a2
1a0000a0:	0005a783          	lw	a5,0(a1)
1a0000a4:	00458593          	addi	a1,a1,4
1a0000a8:	00450513          	addi	a0,a0,4
1a0000ac:	fef52e23          	sw	a5,-4(a0)
1a0000b0:	fec598e3          	bne	a1,a2,1a0000a0 <copy_words+0xc>
1a0000b4:	00008067          	ret

1a0000b8 <main>:
1a0000b8:	fb010113          	addi	sp,sp,-80
1a0000bc:	36e4b7b7          	lui	a5,0x36e4b
1a0000c0:	04812423          	sw	s0,72(sp)
1a0000c4:	03312e23          	sw	s3,60(sp)
1a0000c8:	03a12023          	sw	s10,32(sp)
1a0000cc:	1a0009b7          	lui	s3,0x1a000
1a0000d0:	1c000837          	lui	a6,0x1c000
1a0000d4:	1c000437          	lui	s0,0x1c000
1a0000d8:	0ed78793          	addi	a5,a5,237 # 36e4b0ed <__stack_top+0x1ae420ed>
1a0000dc:	10000d37          	lui	s10,0x10000
1a0000e0:	03712623          	sw	s7,44(sp)
1a0000e4:	04112623          	sw	ra,76(sp)
1a0000e8:	04912223          	sw	s1,68(sp)
1a0000ec:	05212023          	sw	s2,64(sp)
1a0000f0:	03412c23          	sw	s4,56(sp)
1a0000f4:	03512a23          	sw	s5,52(sp)
1a0000f8:	03612823          	sw	s6,48(sp)
1a0000fc:	03812423          	sw	s8,40(sp)
1a000100:	03912223          	sw	s9,36(sp)
1a000104:	01b12e23          	sw	s11,28(sp)
1a000108:	26898993          	addi	s3,s3,616 # 1a000268 <words_by_size>
1a00010c:	00080b93          	mv	s7,a6
1a000110:	40040413          	addi	s0,s0,1024 # 1c000400 <destination>
1a000114:	00f12623          	sw	a5,12(sp)
1a000118:	400d0d13          	addi	s10,s10,1024 # 10000400 <_start-0x9fffc80>
1a00011c:	0009a483          	lw	s1,0(s3)
1a000120:	00000d93          	li	s11,0
1a000124:	00249913          	slli	s2,s1,0x2
1a000128:	00849793          	slli	a5,s1,0x8
1a00012c:	012b8cb3          	add	s9,s7,s2
1a000130:	00f12423          	sw	a5,8(sp)
1a000134:	00812783          	lw	a5,8(sp)
1a000138:	00c12703          	lw	a4,12(sp)
1a00013c:	00040c13          	mv	s8,s0
1a000140:	01b7c7b3          	xor	a5,a5,s11
1a000144:	00e7c7b3          	xor	a5,a5,a4
1a000148:	00040613          	mv	a2,s0
1a00014c:	000b8713          	mv	a4,s7
1a000150:	00779693          	slli	a3,a5,0x7
1a000154:	0097d593          	srli	a1,a5,0x9
1a000158:	00b6c6b3          	xor	a3,a3,a1
1a00015c:	00879793          	slli	a5,a5,0x8
1a000160:	00f6c7b3          	xor	a5,a3,a5
1a000164:	fff7c693          	not	a3,a5
1a000168:	00f72023          	sw	a5,0(a4)
1a00016c:	00d62023          	sw	a3,0(a2)
1a000170:	00470713          	addi	a4,a4,4
1a000174:	00460613          	addi	a2,a2,4
1a000178:	fcec9ce3          	bne	s9,a4,1a000150 <main+0x98>
1a00017c:	b00027f3          	csrr	a5,mcycle
1a000180:	b0002373          	csrr	t1,mcycle
1a000184:	40f30ab3          	sub	s5,t1,a5
1a000188:	b0002b73          	csrr	s6,mcycle
1a00018c:	10000537          	lui	a0,0x10000
1a000190:	00048613          	mv	a2,s1
1a000194:	000b8593          	mv	a1,s7
1a000198:	efdff0ef          	jal	1a000094 <copy_words>
1a00019c:	b00028f3          	csrr	a7,mcycle
1a0001a0:	41688b33          	sub	s6,a7,s6
1a0001a4:	b0002a73          	csrr	s4,mcycle
1a0001a8:	100005b7          	lui	a1,0x10000
1a0001ac:	00048613          	mv	a2,s1
1a0001b0:	00040513          	mv	a0,s0
1a0001b4:	ee1ff0ef          	jal	1a000094 <copy_words>
1a0001b8:	b00025f3          	csrr	a1,mcycle
1a0001bc:	00000693          	li	a3,0
1a0001c0:	414585b3          	sub	a1,a1,s4
1a0001c4:	000b8713          	mv	a4,s7
1a0001c8:	00072783          	lw	a5,0(a4)
1a0001cc:	000c2603          	lw	a2,0(s8)
1a0001d0:	00470713          	addi	a4,a4,4
1a0001d4:	004c0c13          	addi	s8,s8,4
1a0001d8:	40c787b3          	sub	a5,a5,a2
1a0001dc:	00f037b3          	snez	a5,a5
1a0001e0:	00f686b3          	add	a3,a3,a5
1a0001e4:	feec92e3          	bne	s9,a4,1a0001c8 <main+0x110>
1a0001e8:	012d2023          	sw	s2,0(s10)
1a0001ec:	01bd2023          	sw	s11,0(s10)
1a0001f0:	015d2023          	sw	s5,0(s10)
1a0001f4:	016d2023          	sw	s6,0(s10)
1a0001f8:	00bd2023          	sw	a1,0(s10)
1a0001fc:	00dd2023          	sw	a3,0(s10)
1a000200:	001d8d93          	addi	s11,s11,1
1a000204:	00300793          	li	a5,3
1a000208:	f2fd96e3          	bne	s11,a5,1a000134 <main+0x7c>
1a00020c:	1a0007b7          	lui	a5,0x1a000
1a000210:	00498993          	addi	s3,s3,4
1a000214:	27c78793          	addi	a5,a5,636 # 1a00027c <words_by_size+0x14>
1a000218:	f13792e3          	bne	a5,s3,1a00011c <main+0x64>
1a00021c:	04c12083          	lw	ra,76(sp)
1a000220:	04812403          	lw	s0,72(sp)
1a000224:	ec40d7b7          	lui	a5,0xec40d
1a000228:	00e78793          	addi	a5,a5,14 # ec40d00e <__stack_top+0xd040400e>
1a00022c:	00fd2023          	sw	a5,0(s10)
1a000230:	04412483          	lw	s1,68(sp)
1a000234:	04012903          	lw	s2,64(sp)
1a000238:	03c12983          	lw	s3,60(sp)
1a00023c:	03812a03          	lw	s4,56(sp)
1a000240:	03412a83          	lw	s5,52(sp)
1a000244:	03012b03          	lw	s6,48(sp)
1a000248:	02c12b83          	lw	s7,44(sp)
1a00024c:	02812c03          	lw	s8,40(sp)
1a000250:	02412c83          	lw	s9,36(sp)
1a000254:	02012d03          	lw	s10,32(sp)
1a000258:	01c12d83          	lw	s11,28(sp)
1a00025c:	00000513          	li	a0,0
1a000260:	05010113          	addi	sp,sp,80
1a000264:	00008067          	ret

1a000268 <words_by_size>:
1a000268:	00000001 00000008 00000010 00000040     ............@...
1a000278:	00000100                                ....
