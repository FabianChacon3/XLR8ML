
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80002217          	auipc	tp,0x80002
       8:	ffc20213          	addi	tp,tp,-4 # 80002000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x3f0>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	45438393          	addi	t2,t2,1108 # 2488 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <output_hw>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <output_hw>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <output_hw>
      54:	80000597          	auipc	a1,0x80000
      58:	14c58593          	addi	a1,a1,332 # 800001a0 <__crt0_bss_end>
      5c:	00000613          	li	a2,0
      60:	00000693          	li	a3,0
      64:	00000713          	li	a4,0
      68:	00000793          	li	a5,0
      6c:	00000813          	li	a6,0
      70:	00000893          	li	a7,0
      74:	00000913          	li	s2,0
      78:	00000993          	li	s3,0
      7c:	00000a13          	li	s4,0
      80:	00000a93          	li	s5,0
      84:	00000b13          	li	s6,0
      88:	00000b93          	li	s7,0
      8c:	00000c13          	li	s8,0
      90:	00000c93          	li	s9,0
      94:	00000d13          	li	s10,0
      98:	00000d93          	li	s11,0
      9c:	00000e13          	li	t3,0
      a0:	00000e93          	li	t4,0
      a4:	00000f13          	li	t5,0
      a8:	00000f93          	li	t6,0

000000ac <__crt0_smp_check>:
      ac:	04008463          	beqz	ra,f4 <__crt0_data_copy>

000000b0 <__crt0_smp_setup>:
      b0:	00000797          	auipc	a5,0x0
      b4:	01c78793          	addi	a5,a5,28 # cc <__crt0_smp_wakeup>
      b8:	30579073          	csrw	mtvec,a5
      bc:	30445073          	csrwi	mie,8
      c0:	30046073          	csrsi	mstatus,8

000000c4 <__crt0_smp_sleep>:
      c4:	10500073          	wfi
      c8:	ffdff06f          	j	c4 <__crt0_smp_sleep>

000000cc <__crt0_smp_wakeup>:
      cc:	00000797          	auipc	a5,0x0
      d0:	0ec78793          	addi	a5,a5,236 # 1b8 <__crt0_panic>
      d4:	30579073          	csrw	mtvec,a5
      d8:	30405073          	csrwi	mie,0
      dc:	fff44737          	lui	a4,0xfff44
      e0:	00872103          	lw	sp,8(a4) # fff44008 <__crt0_stack_top+0x7ff42008>
      e4:	00c72603          	lw	a2,12(a4)
      e8:	fff40737          	lui	a4,0xfff40
      ec:	00072223          	sw	zero,4(a4) # fff40004 <__crt0_stack_top+0x7ff3e004>
      f0:	05c0006f          	j	14c <__crt0_main_entry>

000000f4 <__crt0_data_copy>:
      f4:	00838e63          	beq	t2,s0,110 <__crt0_bss_clear>
      f8:	00947c63          	bgeu	s0,s1,110 <__crt0_bss_clear>

000000fc <__crt0_data_copy_loop>:
      fc:	0003a783          	lw	a5,0(t2)
     100:	00f42023          	sw	a5,0(s0)
     104:	00438393          	addi	t2,t2,4
     108:	00440413          	addi	s0,s0,4
     10c:	fe9468e3          	bltu	s0,s1,fc <__crt0_data_copy_loop>

00000110 <__crt0_bss_clear>:
     110:	00b57863          	bgeu	a0,a1,120 <__crt0_bss_clear_end>

00000114 <__crt0_bss_clear_loop>:
     114:	00052023          	sw	zero,0(a0)
     118:	00450513          	addi	a0,a0,4
     11c:	feb56ce3          	bltu	a0,a1,114 <__crt0_bss_clear_loop>

00000120 <__crt0_bss_clear_end>:
// (t0-t6, a0-a7, ra). Loop counters use s0/s1 (callee-saved), which are
// preserved by the called functions according to the RISC-V calling convention.
// ************************************************************************************************
#ifndef MAKE_BOOTLOADER
__crt0_constructors_primary:
  la    x8, __init_array_start
     120:	00002417          	auipc	s0,0x2
     124:	db440413          	addi	s0,s0,-588 # 1ed4 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	dac48493          	addi	s1,s1,-596 # 1ed4 <__fini_array_end>

00000130 <__crt0_constructors>:

__crt0_constructors:
  bgeu  x8, x9, __crt0_constructors_end  // skip if empty
     130:	00947a63          	bgeu	s0,s1,144 <__crt0_constructors_end>

00000134 <__crt0_constructors_loop>:

__crt0_constructors_loop:
  lw    x1, 0(x8)
     134:	00042083          	lw	ra,0(s0)
  jalr  x1, 0(x1) // call constructor function; put return address in ra
     138:	000080e7          	jalr	ra
  addi  x8, x8, 4
     13c:	00440413          	addi	s0,s0,4
  bltu  x8, x9, __crt0_constructors_loop
     140:	fe946ae3          	bltu	s0,s1,134 <__crt0_constructors_loop>

00000144 <__crt0_constructors_end>:

// ************************************************************************************************
// Setup arguments and call main function.
// ************************************************************************************************
__crt0_main_primary:
  la    x12, main         // primary core's (core0) entry point (#1169)
     144:	00000617          	auipc	a2,0x0
     148:	51c60613          	addi	a2,a2,1308 # 660 <main>

0000014c <__crt0_main_entry>:
__crt0_main_entry:
  fence                   // synchronize loads/stores
     14c:	0ff0000f          	fence
  fence.i                 // synchronize instruction fetch
     150:	0000100f          	fence.i
  li    x10, 0            // x10 = a0 = argc = 0
     154:	00000513          	li	a0,0
  li    x11, 0            // x11 = a1 = argv = 0
     158:	00000593          	li	a1,0
  jalr  x1, x12           // call actual main function
     15c:	000600e7          	jalr	a2

00000160 <__crt0_main_exit>:

.global __crt0_main_exit
__crt0_main_exit:         // main's "return" and "exit" will arrive here
  csrci mstatus, 1 << 3   // disable machine-level interrupts
     160:	30047073          	csrci	mstatus,8
  csrw  mie, zero         // disable all interrupt sources
     164:	30401073          	csrw	mie,zero
  la    x11, __crt0_panic // re-install default crt0 trap handler
     168:	00000597          	auipc	a1,0x0
     16c:	05058593          	addi	a1,a1,80 # 1b8 <__crt0_panic>
  csrw  mtvec, x11
     170:	30559073          	csrw	mtvec,a1
  csrw  mscratch, x10     // backup main's return code to mscratch (for debugger or destructors)
     174:	34051073          	csrw	mscratch,a0

00000178 <__crt0_destructors_primary>:
// (t0-t6, a0-a7, ra). Loop counters use s0/s1 (callee-saved), which are
// preserved by the called functions according to the RISC-V calling convention.
// ************************************************************************************************
#ifndef MAKE_BOOTLOADER
__crt0_destructors_primary:
  csrr  x8, mhartid
     178:	f1402473          	csrr	s0,mhartid
  bnez  x8, __crt0_destructors_end // execute destructors only on core 0
     17c:	02041463          	bnez	s0,1a4 <__crt0_destructors_end>

  la    x8, __fini_array_end       // execute destructors in REVERSE order
     180:	00002417          	auipc	s0,0x2
     184:	d5440413          	addi	s0,s0,-684 # 1ed4 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	d4c48493          	addi	s1,s1,-692 # 1ed4 <__fini_array_end>

00000190 <__crt0_destructors_loop>:

__crt0_destructors_loop:
  beq   x8, x9, __crt0_destructors_end
     190:	00940a63          	beq	s0,s1,1a4 <__crt0_destructors_end>
  addi  x8, x8, -4
     194:	ffc40413          	addi	s0,s0,-4
  lw    x5, 0(x8)
     198:	00042283          	lw	t0,0(s0)
  jalr  x1, 0(x5)                  // call destructor function; put return address in ra
     19c:	000280e7          	jalr	t0
  j     __crt0_destructors_loop
     1a0:	ff1ff06f          	j	190 <__crt0_destructors_loop>

000001a4 <__crt0_destructors_end>:
// ************************************************************************************************
// Halt CPU. Bootloader should never return; if it does -> panic.
// ************************************************************************************************
#ifndef MAKE_BOOTLOADER
__crt0_halting:
  csrr x8, mhartid
     1a4:	f1402473          	csrr	s0,mhartid
  bnez x8, __crt0_halt
     1a8:	00041463          	bnez	s0,1b0 <__crt0_halt>

000001ac <__crt0_halt_primary>:

.global __crt0_halt_primary
__crt0_halt_primary:
  ebreak     // execution done; try to transfer control to external debugger; otherwise -> panic
     1ac:	00100073          	ebreak

000001b0 <__crt0_halt>:

.global __crt0_halt
__crt0_halt: // same code as trap handler but with different label/address to track origin
  wfi
     1b0:	10500073          	wfi
  j __crt0_halt
     1b4:	ffdff06f          	j	1b0 <__crt0_halt>

000001b8 <__crt0_panic>:
// ************************************************************************************************
.balign 4     // trap handler has to be 32-bit aligned
.option norvc // no compressed instruction to make this valid code on any platform configuration
.global __crt0_panic
__crt0_panic:
  wfi
     1b8:	10500073          	wfi
  j __crt0_panic
     1bc:	ffdff06f          	j	1b8 <__crt0_panic>

000001c0 <gemm_axi.constprop.0>:
}

static inline uint32_t pack4(const int8_t values[DIMENSION]) {
    return (uint32_t)(uint8_t)values[0] |
           ((uint32_t)(uint8_t)values[1] << 8) |
           ((uint32_t)(uint8_t)values[2] << 16) |
     1c0:	8901a683          	lw	a3,-1904(gp) # 80000090 <matrix_a>
static __attribute__((noinline)) uint32_t gemm_axi(const int8_t a[MATRIX_ELEMENTS],
                                                    const int8_t b[MATRIX_ELEMENTS],
                                                    uint32_t c[MATRIX_ELEMENTS]) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)AXI_GEMM_BASE;
    for (uint32_t i = 0; i < DIMENSION; ++i) {
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     1c4:	f00007b7          	lui	a5,0xf0000
           ((uint32_t)(uint8_t)values[2] << 16) |
     1c8:	89018713          	addi	a4,gp,-1904 # 80000090 <matrix_a>
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     1cc:	00d7a823          	sw	a3,16(a5) # f0000010 <__crt0_stack_top+0x6fffe010>
           ((uint32_t)(uint8_t)values[2] << 16) |
     1d0:	8801a503          	lw	a0,-1920(gp) # 80000080 <matrix_b>
     1d4:	00472583          	lw	a1,4(a4)
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
     1d8:	f0000637          	lui	a2,0xf0000
           ((uint32_t)(uint8_t)values[2] << 16) |
     1dc:	88018793          	addi	a5,gp,-1920 # 80000080 <matrix_b>
     1e0:	0047a803          	lw	a6,4(a5)
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
     1e4:	02a62023          	sw	a0,32(a2) # f0000020 <__crt0_stack_top+0x6fffe020>
           ((uint32_t)(uint8_t)values[2] << 16) |
     1e8:	00872503          	lw	a0,8(a4)
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     1ec:	00b62a23          	sw	a1,20(a2)
           ((uint32_t)(uint8_t)values[2] << 16) |
     1f0:	0087a583          	lw	a1,8(a5)
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     1f4:	00060693          	mv	a3,a2
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
     1f8:	03062223          	sw	a6,36(a2)
           ((uint32_t)(uint8_t)values[2] << 16) |
     1fc:	00c72603          	lw	a2,12(a4)
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     200:	00a6ac23          	sw	a0,24(a3)
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
     204:	00068713          	mv	a4,a3
           ((uint32_t)(uint8_t)values[2] << 16) |
     208:	00c7a683          	lw	a3,12(a5)
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
     20c:	02b72423          	sw	a1,40(a4)
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     210:	00c72e23          	sw	a2,28(a4)
        regs[B_FIRST_WORD + i] = pack4(&b[DIMENSION * i]);
     214:	02d72623          	sw	a3,44(a4)
        regs[A_FIRST_WORD + i] = pack4(&a[DIMENSION * i]);
     218:	f00007b7          	lui	a5,0xf0000
    }
    regs[START_WORD] = START_COMMAND;
     21c:	00100713          	li	a4,1
     220:	00e7a023          	sw	a4,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>

    uint32_t polls = 0;
     224:	00000513          	li	a0,0
    do {
        ++polls;
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     228:	00478713          	addi	a4,a5,4
            for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
                c[i] = regs[C_FIRST_WORD + i];
            }
            return polls;
        }
    } while (polls < POLL_LIMIT);
     22c:	20000693          	li	a3,512
     230:	0080006f          	j	238 <gemm_axi.constprop.0+0x78>
     234:	10d50063          	beq	a0,a3,334 <gemm_axi.constprop.0+0x174>
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     238:	00072783          	lw	a5,0(a4)
        ++polls;
     23c:	00150513          	addi	a0,a0,1
        if ((regs[STATUS_WORD] & STATUS_DONE) != 0U) {
     240:	0017f793          	andi	a5,a5,1
     244:	fe0788e3          	beqz	a5,234 <gemm_axi.constprop.0+0x74>
                c[i] = regs[C_FIRST_WORD + i];
     248:	f00007b7          	lui	a5,0xf0000
     24c:	0407a703          	lw	a4,64(a5) # f0000040 <__crt0_stack_top+0x6fffe040>
     250:	f00002b7          	lui	t0,0xf0000
     254:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) uint32_t gemm_axi(const int8_t a[MATRIX_ELEMENTS],
     258:	ff010113          	addi	sp,sp,-16
                c[i] = regs[C_FIRST_WORD + i];
     25c:	04428293          	addi	t0,t0,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     260:	00e7a023          	sw	a4,0(a5) # 80000000 <output_hw>
     264:	f0000fb7          	lui	t6,0xf0000
     268:	0002a283          	lw	t0,0(t0)
     26c:	048f8f93          	addi	t6,t6,72 # f0000048 <__crt0_stack_top+0x6fffe048>
     270:	000faf83          	lw	t6,0(t6)
     274:	f0000f37          	lui	t5,0xf0000
static __attribute__((noinline)) uint32_t gemm_axi(const int8_t a[MATRIX_ELEMENTS],
     278:	00812623          	sw	s0,12(sp)
     27c:	00912423          	sw	s1,8(sp)
                c[i] = regs[C_FIRST_WORD + i];
     280:	00078793          	mv	a5,a5
     284:	000f0e93          	mv	t4,t5
     288:	000f0e13          	mv	t3,t5
     28c:	00028413          	mv	s0,t0
     290:	000f0313          	mv	t1,t5
     294:	000f0893          	mv	a7,t5
     298:	000f0813          	mv	a6,t5
     29c:	000f0593          	mv	a1,t5
     2a0:	04cf2283          	lw	t0,76(t5) # f000004c <__crt0_stack_top+0x6fffe04c>
     2a4:	000f8493          	mv	s1,t6
     2a8:	050f2f03          	lw	t5,80(t5)
     2ac:	f0000737          	lui	a4,0xf0000
     2b0:	054eaf83          	lw	t6,84(t4)
     2b4:	058eae83          	lw	t4,88(t4)
     2b8:	05ce2383          	lw	t2,92(t3)
     2bc:	060e2e03          	lw	t3,96(t3)
     2c0:	06432303          	lw	t1,100(t1)
     2c4:	0688a883          	lw	a7,104(a7)
     2c8:	06c82803          	lw	a6,108(a6)
     2cc:	0705a583          	lw	a1,112(a1)
     2d0:	0087a223          	sw	s0,4(a5)
     2d4:	07472603          	lw	a2,116(a4) # f0000074 <__crt0_stack_top+0x6fffe074>
     2d8:	0097a423          	sw	s1,8(a5)
     2dc:	f0000737          	lui	a4,0xf0000
     2e0:	07872683          	lw	a3,120(a4) # f0000078 <__crt0_stack_top+0x6fffe078>
     2e4:	f0000737          	lui	a4,0xf0000
     2e8:	0057a623          	sw	t0,12(a5)
     2ec:	07c70713          	addi	a4,a4,124 # f000007c <__crt0_stack_top+0x6fffe07c>
     2f0:	00072703          	lw	a4,0(a4)
     2f4:	01e7a823          	sw	t5,16(a5)
     2f8:	01f7aa23          	sw	t6,20(a5)
     2fc:	01d7ac23          	sw	t4,24(a5)
     300:	0077ae23          	sw	t2,28(a5)
     304:	03c7a023          	sw	t3,32(a5)
     308:	0267a223          	sw	t1,36(a5)
     30c:	0317a423          	sw	a7,40(a5)
     310:	0307a623          	sw	a6,44(a5)
     314:	02b7a823          	sw	a1,48(a5)
     318:	02c7aa23          	sw	a2,52(a5)

    return 0;
}
     31c:	00c12403          	lw	s0,12(sp)
                c[i] = regs[C_FIRST_WORD + i];
     320:	02d7ac23          	sw	a3,56(a5)
     324:	02e7ae23          	sw	a4,60(a5)
}
     328:	00812483          	lw	s1,8(sp)
     32c:	01010113          	addi	sp,sp,16
     330:	00008067          	ret
    return 0;
     334:	00000513          	li	a0,0
}
     338:	00008067          	ret

0000033c <gemm_sw.constprop.0>:
static __attribute__((noinline)) void gemm_sw(const int8_t a[MATRIX_ELEMENTS],
     33c:	fc010113          	addi	sp,sp,-64
     340:	02812e23          	sw	s0,60(sp)
     344:	03612223          	sw	s6,36(sp)
     348:	03712023          	sw	s7,32(sp)
     34c:	01a12a23          	sw	s10,20(sp)
     350:	01b12823          	sw	s11,16(sp)
     354:	02912c23          	sw	s1,56(sp)
     358:	03212a23          	sw	s2,52(sp)
     35c:	03312823          	sw	s3,48(sp)
     360:	03412623          	sw	s4,44(sp)
     364:	03512423          	sw	s5,40(sp)
     368:	01812e23          	sw	s8,28(sp)
     36c:	01912c23          	sw	s9,24(sp)
                sum += (int32_t)a[row * DIMENSION + k] *
     370:	89018713          	addi	a4,gp,-1904 # 80000090 <matrix_a>
                       (int32_t)b[k * DIMENSION + col];
     374:	88018e93          	addi	t4,gp,-1920 # 80000080 <matrix_b>
     378:	88018e03          	lb	t3,-1920(gp) # 80000080 <matrix_b>
     37c:	004e8983          	lb	s3,4(t4)
                sum += (int32_t)a[row * DIMENSION + k] *
     380:	89018403          	lb	s0,-1904(gp) # 80000090 <matrix_a>
     384:	00170a83          	lb	s5,1(a4)
                       (int32_t)b[k * DIMENSION + col];
     388:	00ee8783          	lb	a5,14(t4)
     38c:	008e8803          	lb	a6,8(t4)
                sum += (int32_t)a[row * DIMENSION + k] *
     390:	00270383          	lb	t2,2(a4)
                       (int32_t)b[k * DIMENSION + col];
     394:	002e8883          	lb	a7,2(t4)
     398:	007e8c83          	lb	s9,7(t4)
     39c:	003e8c03          	lb	s8,3(t4)
     3a0:	00ce8503          	lb	a0,12(t4)
     3a4:	00de8603          	lb	a2,13(t4)
     3a8:	005e8903          	lb	s2,5(t4)
     3ac:	001e8303          	lb	t1,1(t4)
     3b0:	006e8483          	lb	s1,6(t4)
                sum += (int32_t)a[row * DIMENSION + k] *
     3b4:	00570a03          	lb	s4,5(a4)
                       (int32_t)b[k * DIMENSION + col];
     3b8:	009e8583          	lb	a1,9(t4)
     3bc:	00ae8683          	lb	a3,10(t4)
                sum += (int32_t)a[row * DIMENSION + k] *
     3c0:	00370283          	lb	t0,3(a4)
     3c4:	03598b33          	mul	s6,s3,s5
                       (int32_t)b[k * DIMENSION + col];
     3c8:	00f12423          	sw	a5,8(sp)
            c[row * DIMENSION + col] = sum;
     3cc:	80000d37          	lui	s10,0x80000
                       (int32_t)b[k * DIMENSION + col];
     3d0:	00be8b83          	lb	s7,11(t4)
     3d4:	00fe8e83          	lb	t4,15(t4)
                sum += (int32_t)a[row * DIMENSION + k] *
     3d8:	00470f83          	lb	t6,4(a4)
     3dc:	00670f03          	lb	t5,6(a4)
     3e0:	028e07b3          	mul	a5,t3,s0
                       (int32_t)b[k * DIMENSION + col];
     3e4:	01d12623          	sw	t4,12(sp)
                sum += (int32_t)a[row * DIMENSION + k] *
     3e8:	00770e83          	lb	t4,7(a4)
     3ec:	02780db3          	mul	s11,a6,t2
     3f0:	00fb0b33          	add	s6,s6,a5
            c[row * DIMENSION + col] = sum;
     3f4:	040d0793          	addi	a5,s10,64 # 80000040 <output_sw>
                sum += (int32_t)a[row * DIMENSION + k] *
     3f8:	016d8b33          	add	s6,s11,s6
     3fc:	02550db3          	mul	s11,a0,t0
     400:	016d8db3          	add	s11,s11,s6
            c[row * DIMENSION + col] = sum;
     404:	05bd2023          	sw	s11,64(s10)
                sum += (int32_t)a[row * DIMENSION + k] *
     408:	02830b33          	mul	s6,t1,s0
     40c:	03590d33          	mul	s10,s2,s5
     410:	016d0b33          	add	s6,s10,s6
     414:	02b38d33          	mul	s10,t2,a1
     418:	016d0b33          	add	s6,s10,s6
     41c:	02c28d33          	mul	s10,t0,a2
     420:	016d0d33          	add	s10,s10,s6
            c[row * DIMENSION + col] = sum;
     424:	01a7a223          	sw	s10,4(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     428:	02888b33          	mul	s6,a7,s0
     42c:	029a8d33          	mul	s10,s5,s1
     430:	03840433          	mul	s0,s0,s8
     434:	016d0b33          	add	s6,s10,s6
     438:	039a8ab3          	mul	s5,s5,s9
     43c:	02d38d33          	mul	s10,t2,a3
     440:	008a8433          	add	s0,s5,s0
     444:	00812a83          	lw	s5,8(sp)
     448:	037383b3          	mul	t2,t2,s7
     44c:	016d0d33          	add	s10,s10,s6
     450:	03528ab3          	mul	s5,t0,s5
     454:	00838433          	add	s0,t2,s0
     458:	00c12383          	lw	t2,12(sp)
     45c:	027282b3          	mul	t0,t0,t2
     460:	01aa8ab3          	add	s5,s5,s10
            c[row * DIMENSION + col] = sum;
     464:	0157a423          	sw	s5,8(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     468:	033a03b3          	mul	t2,s4,s3
     46c:	008282b3          	add	t0,t0,s0
            c[row * DIMENSION + col] = sum;
     470:	0057a623          	sw	t0,12(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     474:	03cf8433          	mul	s0,t6,t3
     478:	030f0ab3          	mul	s5,t5,a6
     47c:	008383b3          	add	t2,t2,s0
     480:	026f82b3          	mul	t0,t6,t1
     484:	007a8ab3          	add	s5,s5,t2
     488:	02ae83b3          	mul	t2,t4,a0
     48c:	032a0433          	mul	s0,s4,s2
     490:	015383b3          	add	t2,t2,s5
            c[row * DIMENSION + col] = sum;
     494:	0077a823          	sw	t2,16(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     498:	038f83b3          	mul	t2,t6,s8
     49c:	008282b3          	add	t0,t0,s0
     4a0:	031f8433          	mul	s0,t6,a7
     4a4:	029a0fb3          	mul	t6,s4,s1
     4a8:	02bf0ab3          	mul	s5,t5,a1
     4ac:	01f40433          	add	s0,s0,t6
     4b0:	02ce8fb3          	mul	t6,t4,a2
     4b4:	005a8ab3          	add	s5,s5,t0
     4b8:	039a0a33          	mul	s4,s4,s9
     4bc:	015f8fb3          	add	t6,t6,s5
            c[row * DIMENSION + col] = sum;
     4c0:	01f7aa23          	sw	t6,20(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     4c4:	00812f83          	lw	t6,8(sp)
     4c8:	02df02b3          	mul	t0,t5,a3
     4cc:	014383b3          	add	t2,t2,s4
     4d0:	037f0f33          	mul	t5,t5,s7
     4d4:	008282b3          	add	t0,t0,s0
     4d8:	00970403          	lb	s0,9(a4)
     4dc:	03fe8fb3          	mul	t6,t4,t6
     4e0:	007f0f33          	add	t5,t5,t2
     4e4:	00c12383          	lw	t2,12(sp)
     4e8:	027e8eb3          	mul	t4,t4,t2
     4ec:	00d70383          	lb	t2,13(a4)
     4f0:	005f8fb3          	add	t6,t6,t0
     4f4:	00870283          	lb	t0,8(a4)
            c[row * DIMENSION + col] = sum;
     4f8:	01f7ac23          	sw	t6,24(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     4fc:	00a70f83          	lb	t6,10(a4)
     500:	02898a33          	mul	s4,s3,s0
     504:	01ee8eb3          	add	t4,t4,t5
            c[row * DIMENSION + col] = sum;
     508:	01d7ae23          	sw	t4,28(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     50c:	00b70e83          	lb	t4,11(a4)
     510:	025e0f33          	mul	t5,t3,t0
     514:	033389b3          	mul	s3,t2,s3
     518:	014f0f33          	add	t5,t5,s4
     51c:	00c70a03          	lb	s4,12(a4)
     520:	03ca0e33          	mul	t3,s4,t3
     524:	03f80b33          	mul	s6,a6,t6
     528:	013e09b3          	add	s3,t3,s3
     52c:	00e70e03          	lb	t3,14(a4)
     530:	00f70703          	lb	a4,15(a4)
     534:	02ae8ab3          	mul	s5,t4,a0
     538:	01eb0b33          	add	s6,s6,t5
     53c:	030e0f33          	mul	t5,t3,a6
     540:	016a8ab3          	add	s5,s5,s6
            c[row * DIMENSION + col] = sum;
     544:	0357a023          	sw	s5,32(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     548:	02530833          	mul	a6,t1,t0
     54c:	013f0f33          	add	t5,t5,s3
     550:	028909b3          	mul	s3,s2,s0
     554:	03f58ab3          	mul	s5,a1,t6
     558:	01380833          	add	a6,a6,s3
     55c:	03238933          	mul	s2,t2,s2
     560:	010a8ab3          	add	s5,s5,a6
     564:	026a0333          	mul	t1,s4,t1
     568:	02ce89b3          	mul	s3,t4,a2
     56c:	01230333          	add	t1,t1,s2
     570:	02be05b3          	mul	a1,t3,a1
     574:	02588933          	mul	s2,a7,t0
     578:	00658833          	add	a6,a1,t1
     57c:	015985b3          	add	a1,s3,s5
            c[row * DIMENSION + col] = sum;
     580:	02b7a223          	sw	a1,36(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     584:	028485b3          	mul	a1,s1,s0
     588:	025c02b3          	mul	t0,s8,t0
     58c:	00b90933          	add	s2,s2,a1
     590:	028c8433          	mul	s0,s9,s0
     594:	029384b3          	mul	s1,t2,s1
     598:	008282b3          	add	t0,t0,s0
     59c:	031a05b3          	mul	a1,s4,a7
     5a0:	03f68433          	mul	s0,a3,t6
     5a4:	009585b3          	add	a1,a1,s1
     5a8:	02de06b3          	mul	a3,t3,a3
     5ac:	039383b3          	mul	t2,t2,s9
     5b0:	00b685b3          	add	a1,a3,a1
     5b4:	00812683          	lw	a3,8(sp)
     5b8:	038a0a33          	mul	s4,s4,s8
     5bc:	037e0e33          	mul	t3,t3,s7
     5c0:	007a08b3          	add	a7,s4,t2
     5c4:	012403b3          	add	t2,s0,s2
     5c8:	03fb8333          	mul	t1,s7,t6
     5cc:	02de8fb3          	mul	t6,t4,a3
     5d0:	011e06b3          	add	a3,t3,a7
     5d4:	00c12883          	lw	a7,12(sp)
     5d8:	00530333          	add	t1,t1,t0
     5dc:	031e8eb3          	mul	t4,t4,a7
     5e0:	007f88b3          	add	a7,t6,t2
            c[row * DIMENSION + col] = sum;
     5e4:	0317a423          	sw	a7,40(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     5e8:	02a708b3          	mul	a7,a4,a0
     5ec:	006e8533          	add	a0,t4,t1
            c[row * DIMENSION + col] = sum;
     5f0:	02a7a623          	sw	a0,44(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     5f4:	02c70533          	mul	a0,a4,a2
     5f8:	01e88633          	add	a2,a7,t5
            c[row * DIMENSION + col] = sum;
     5fc:	02c7a823          	sw	a2,48(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     600:	00812603          	lw	a2,8(sp)
}
     604:	03c12403          	lw	s0,60(sp)
     608:	03812483          	lw	s1,56(sp)
                sum += (int32_t)a[row * DIMENSION + k] *
     60c:	02c70633          	mul	a2,a4,a2
}
     610:	03412903          	lw	s2,52(sp)
                sum += (int32_t)a[row * DIMENSION + k] *
     614:	01050533          	add	a0,a0,a6
            c[row * DIMENSION + col] = sum;
     618:	02a7aa23          	sw	a0,52(a5)
                sum += (int32_t)a[row * DIMENSION + k] *
     61c:	00c12503          	lw	a0,12(sp)
}
     620:	03012983          	lw	s3,48(sp)
     624:	02c12a03          	lw	s4,44(sp)
                sum += (int32_t)a[row * DIMENSION + k] *
     628:	02a70733          	mul	a4,a4,a0
}
     62c:	02812a83          	lw	s5,40(sp)
     630:	02412b03          	lw	s6,36(sp)
                sum += (int32_t)a[row * DIMENSION + k] *
     634:	00b60633          	add	a2,a2,a1
            c[row * DIMENSION + col] = sum;
     638:	02c7ac23          	sw	a2,56(a5)
}
     63c:	02012b83          	lw	s7,32(sp)
     640:	01c12c03          	lw	s8,28(sp)
     644:	01812c83          	lw	s9,24(sp)
     648:	01412d03          	lw	s10,20(sp)
     64c:	01012d83          	lw	s11,16(sp)
                sum += (int32_t)a[row * DIMENSION + k] *
     650:	00d70733          	add	a4,a4,a3
            c[row * DIMENSION + col] = sum;
     654:	02e7ae23          	sw	a4,60(a5)
}
     658:	04010113          	addi	sp,sp,64
     65c:	00008067          	ret

00000660 <main>:

int main(void) {
     660:	f7010113          	addi	sp,sp,-144
     664:	08112623          	sw	ra,140(sp)
     668:	08812423          	sw	s0,136(sp)
     66c:	08912223          	sw	s1,132(sp)
     670:	09212023          	sw	s2,128(sp)
     674:	07312e23          	sw	s3,124(sp)
     678:	07412c23          	sw	s4,120(sp)
     67c:	07512a23          	sw	s5,116(sp)
     680:	07612823          	sw	s6,112(sp)
     684:	07712623          	sw	s7,108(sp)
     688:	07812423          	sw	s8,104(sp)
     68c:	07912223          	sw	s9,100(sp)
     690:	07a12023          	sw	s10,96(sp)
     694:	05b12e23          	sw	s11,92(sp)
    neorv32_rte_setup();
     698:	234010ef          	jal	18cc <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     69c:	000055b7          	lui	a1,0x5
     6a0:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     6a4:	00000613          	li	a2,0
     6a8:	fff50537          	lui	a0,0xfff50
     6ac:	2d4010ef          	jal	1980 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     6b0:	00100793          	li	a5,1
     6b4:	3207b073          	csrc	mcountinhibit,a5
            matrix_a[i] = mixed_a[i];
     6b8:	00002c37          	lui	s8,0x2
     6bc:	278c0c13          	addi	s8,s8,632 # 2278 <mixed_a.1>
     6c0:	00cc2583          	lw	a1,12(s8)
            matrix_b[i] = mixed_b[i];
     6c4:	00002b37          	lui	s6,0x2
     6c8:	268b0b13          	addi	s6,s6,616 # 2268 <mixed_b.0>
            matrix_a[i] = mixed_a[i];
     6cc:	89018c93          	addi	s9,gp,-1904 # 80000090 <matrix_a>
            matrix_b[i] = mixed_b[i];
     6d0:	004b2683          	lw	a3,4(s6)
     6d4:	008b2703          	lw	a4,8(s6)
     6d8:	00cb2783          	lw	a5,12(s6)
            matrix_a[i] = mixed_a[i];
     6dc:	00bca623          	sw	a1,12(s9)
            matrix_b[i] = mixed_b[i];
     6e0:	88018993          	addi	s3,gp,-1920 # 80000080 <matrix_b>
            matrix_a[i] = mixed_a[i];
     6e4:	000c2883          	lw	a7,0(s8)
     6e8:	004c2803          	lw	a6,4(s8)
     6ec:	008c2503          	lw	a0,8(s8)
            matrix_b[i] = mixed_b[i];
     6f0:	000b2603          	lw	a2,0(s6)
     6f4:	00d9a223          	sw	a3,4(s3)
     6f8:	00e9a423          	sw	a4,8(s3)
     6fc:	00f9a623          	sw	a5,12(s3)
     700:	b11c45b7          	lui	a1,0xb11c4
        for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
        }
        failures += mismatches;

        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
     704:	000027b7          	lui	a5,0x2
            matrix_b[i] = mixed_b[i];
     708:	86c2b6b7          	lui	a3,0x86c2b
     70c:	2d8de737          	lui	a4,0x2d8de
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
     710:	80000e37          	lui	t3,0x80000
     714:	80000337          	lui	t1,0x80000
            matrix_b[i] = mixed_b[i];
     718:	1dc58593          	addi	a1,a1,476 # b11c41dc <__crt0_stack_top+0x311c21dc>
     71c:	eb97fd37          	lui	s10,0xeb97f
     720:	36e68693          	addi	a3,a3,878 # 86c2b36e <__crt0_stack_top+0x6c2936e>
     724:	3f570713          	addi	a4,a4,1013 # 2d8de3f5 <__neorv32_rom_size+0x2d8da3f5>
        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
     728:	f0078793          	addi	a5,a5,-256 # 1f00 <__fini_array_end+0x2c>
     72c:	0fb86a37          	lui	s4,0xfb86
            matrix_a[i] = mixed_a[i];
     730:	011ca023          	sw	a7,0(s9)
     734:	010ca223          	sw	a6,4(s9)
     738:	00aca423          	sw	a0,8(s9)
            matrix_b[i] = mixed_b[i];
     73c:	00c9a023          	sw	a2,0(s3)
     740:	02b12223          	sw	a1,36(sp)
     744:	38bd0d13          	addi	s10,s10,907 # eb97f38b <__crt0_stack_top+0x6b97d38b>
     748:	02d12023          	sw	a3,32(sp)
     74c:	00e12e23          	sw	a4,28(sp)
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
     750:	000e0913          	mv	s2,t3
     754:	04030d93          	addi	s11,t1,64 # 80000040 <output_sw>
        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
     758:	04f12623          	sw	a5,76(sp)
            matrix_b[i] = mixed_b[i];
     75c:	00000b93          	li	s7,0
     760:	00000493          	li	s1,0
     764:	e31a0a13          	addi	s4,s4,-463 # fb85e31 <__neorv32_rom_size+0xfb81e31>
    const uint64_t value = neorv32_cpu_get_cycle();
     768:	059000ef          	jal	fc0 <neorv32_cpu_get_cycle>
     76c:	02a12623          	sw	a0,44(sp)
     770:	02b12823          	sw	a1,48(sp)
     774:	04d000ef          	jal	fc0 <neorv32_cpu_get_cycle>
     778:	00050413          	mv	s0,a0
     77c:	02b12a23          	sw	a1,52(sp)
     780:	041000ef          	jal	fc0 <neorv32_cpu_get_cycle>
     784:	02a12c23          	sw	a0,56(sp)
     788:	02b12e23          	sw	a1,60(sp)
        gemm_sw(matrix_a, matrix_b, output_sw);
     78c:	bb1ff0ef          	jal	33c <gemm_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     790:	031000ef          	jal	fc0 <neorv32_cpu_get_cycle>
     794:	00050a93          	mv	s5,a0
     798:	04b12023          	sw	a1,64(sp)
     79c:	025000ef          	jal	fc0 <neorv32_cpu_get_cycle>
     7a0:	04a12223          	sw	a0,68(sp)
     7a4:	04b12423          	sw	a1,72(sp)
        const uint32_t polls = gemm_axi(matrix_a, matrix_b, output_hw);
     7a8:	a19ff0ef          	jal	1c0 <gemm_axi.constprop.0>
     7ac:	02a12423          	sw	a0,40(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     7b0:	011000ef          	jal	fc0 <neorv32_cpu_get_cycle>
        if (polls == 0U) {
     7b4:	02812883          	lw	a7,40(sp)
     7b8:	74088063          	beqz	a7,ef8 <main+0x898>
        const uint64_t empty_cycles = read_cycles() - empty_start;
     7bc:	02c12783          	lw	a5,44(sp)
     7c0:	03012683          	lw	a3,48(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     7c4:	03c12603          	lw	a2,60(sp)
        const uint64_t empty_cycles = read_cycles() - empty_start;
     7c8:	40f40833          	sub	a6,s0,a5
     7cc:	03412783          	lw	a5,52(sp)
     7d0:	01043733          	sltu	a4,s0,a6
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     7d4:	00100313          	li	t1,1
        const uint64_t empty_cycles = read_cycles() - empty_start;
     7d8:	40d78433          	sub	s0,a5,a3
        const uint64_t sw_cycles = read_cycles() - sw_start;
     7dc:	03812783          	lw	a5,56(sp)
        const uint64_t empty_cycles = read_cycles() - empty_start;
     7e0:	40e40433          	sub	s0,s0,a4
        const uint64_t sw_cycles = read_cycles() - sw_start;
     7e4:	04012703          	lw	a4,64(sp)
     7e8:	40fa86b3          	sub	a3,s5,a5
     7ec:	00dab7b3          	sltu	a5,s5,a3
     7f0:	40c70733          	sub	a4,a4,a2
     7f4:	40f707b3          	sub	a5,a4,a5
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     7f8:	00886733          	or	a4,a6,s0
     7fc:	00173713          	seqz	a4,a4
     800:	60f46263          	bltu	s0,a5,e04 <main+0x7a4>
     804:	5e878e63          	beq	a5,s0,e00 <main+0x7a0>
     808:	00676733          	or	a4,a4,t1
     80c:	0ff77713          	zext.b	a4,a4
     810:	60071263          	bnez	a4,e14 <main+0x7b4>
        const uint64_t hw_cycles = read_cycles() - hw_start;
     814:	04412703          	lw	a4,68(sp)
     818:	04812603          	lw	a2,72(sp)
     81c:	40e50733          	sub	a4,a0,a4
     820:	00e53533          	sltu	a0,a0,a4
     824:	40c585b3          	sub	a1,a1,a2
     828:	40a585b3          	sub	a1,a1,a0
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     82c:	5eb47063          	bgeu	s0,a1,e0c <main+0x7ac>
            sw_cycles > UINT32_MAX || hw_cycles > UINT32_MAX) {
     830:	00b7e7b3          	or	a5,a5,a1
     834:	5e079063          	bnez	a5,e14 <main+0x7b4>
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
     838:	000dae03          	lw	t3,0(s11)
     83c:	00092503          	lw	a0,0(s2)
     840:	004da303          	lw	t1,4(s11)
     844:	00492583          	lw	a1,4(s2)
     848:	00892783          	lw	a5,8(s2)
     84c:	41c50533          	sub	a0,a0,t3
     850:	008dae03          	lw	t3,8(s11)
     854:	406585b3          	sub	a1,a1,t1
     858:	00c92303          	lw	t1,12(s2)
     85c:	41c787b3          	sub	a5,a5,t3
     860:	00cdae03          	lw	t3,12(s11)
     864:	00b035b3          	snez	a1,a1
     868:	00a03533          	snez	a0,a0
     86c:	00b50533          	add	a0,a0,a1
     870:	41c30333          	sub	t1,t1,t3
     874:	01092583          	lw	a1,16(s2)
     878:	010dae03          	lw	t3,16(s11)
     87c:	00f037b3          	snez	a5,a5
     880:	00a787b3          	add	a5,a5,a0
     884:	41c585b3          	sub	a1,a1,t3
     888:	01492503          	lw	a0,20(s2)
     88c:	014dae03          	lw	t3,20(s11)
     890:	00603333          	snez	t1,t1
     894:	00f30333          	add	t1,t1,a5
     898:	41c50533          	sub	a0,a0,t3
     89c:	01892783          	lw	a5,24(s2)
     8a0:	018dae03          	lw	t3,24(s11)
     8a4:	00b035b3          	snez	a1,a1
     8a8:	006585b3          	add	a1,a1,t1
     8ac:	41c787b3          	sub	a5,a5,t3
     8b0:	01c92303          	lw	t1,28(s2)
     8b4:	01cdae03          	lw	t3,28(s11)
     8b8:	00a03533          	snez	a0,a0
     8bc:	00b50533          	add	a0,a0,a1
     8c0:	41c30333          	sub	t1,t1,t3
     8c4:	02092583          	lw	a1,32(s2)
     8c8:	020dae03          	lw	t3,32(s11)
     8cc:	00f037b3          	snez	a5,a5
     8d0:	00a787b3          	add	a5,a5,a0
     8d4:	41c585b3          	sub	a1,a1,t3
     8d8:	02492503          	lw	a0,36(s2)
     8dc:	024dae03          	lw	t3,36(s11)
     8e0:	00603333          	snez	t1,t1
     8e4:	028dae83          	lw	t4,40(s11)
     8e8:	00f30333          	add	t1,t1,a5
     8ec:	02892783          	lw	a5,40(s2)
     8f0:	41c50533          	sub	a0,a0,t3
     8f4:	00b035b3          	snez	a1,a1
     8f8:	006585b3          	add	a1,a1,t1
     8fc:	02c92e03          	lw	t3,44(s2)
     900:	02cda303          	lw	t1,44(s11)
     904:	00a03533          	snez	a0,a0
     908:	00b50533          	add	a0,a0,a1
     90c:	41d787b3          	sub	a5,a5,t4
     910:	03092583          	lw	a1,48(s2)
     914:	030dae83          	lw	t4,48(s11)
     918:	00f037b3          	snez	a5,a5
     91c:	00a787b3          	add	a5,a5,a0
     920:	406e0e33          	sub	t3,t3,t1
     924:	034da503          	lw	a0,52(s11)
     928:	03492303          	lw	t1,52(s2)
     92c:	41d585b3          	sub	a1,a1,t4
     930:	01c03e33          	snez	t3,t3
     934:	00fe0e33          	add	t3,t3,a5
     938:	00b035b3          	snez	a1,a1
     93c:	01c585b3          	add	a1,a1,t3
     940:	40a30333          	sub	t1,t1,a0
     944:	038dae03          	lw	t3,56(s11)
     948:	03892503          	lw	a0,56(s2)
        const uint32_t core_cycles = regs[CORE_CYCLES_WORD];
     94c:	f00007b7          	lui	a5,0xf0000
     950:	00878793          	addi	a5,a5,8 # f0000008 <__crt0_stack_top+0x6fffe008>
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
     954:	00603333          	snez	t1,t1
        const uint32_t core_cycles = regs[CORE_CYCLES_WORD];
     958:	0007a783          	lw	a5,0(a5)
            mismatches += output_hw[i] != (uint32_t)output_sw[i];
     95c:	00b30333          	add	t1,t1,a1
     960:	41c50533          	sub	a0,a0,t3
     964:	03c92583          	lw	a1,60(s2)
     968:	03cdae03          	lw	t3,60(s11)
     96c:	00a03533          	snez	a0,a0
     970:	00650533          	add	a0,a0,t1
     974:	41c585b3          	sub	a1,a1,t3
     978:	00b035b3          	snez	a1,a1
     97c:	00a585b3          	add	a1,a1,a0
        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
     980:	00b12023          	sw	a1,0(sp)
        failures += mismatches;
     984:	00bb8bb3          	add	s7,s7,a1
        neorv32_uart0_printf("RESULT,%u,%u,%u,%u,%u,%u,%u\n",
     988:	04c12583          	lw	a1,76(sp)
     98c:	00048613          	mv	a2,s1
     990:	fff50537          	lui	a0,0xfff50
     994:	478010ef          	jal	1e0c <neorv32_uart_printf>
    for (uint32_t test = 0; test < TEST_CASES; ++test) {
     998:	00148493          	addi	s1,s1,1
     99c:	00900793          	li	a5,9
     9a0:	48f48663          	beq	s1,a5,e2c <main+0x7cc>
     9a4:	0979e6b7          	lui	a3,0x979e
     9a8:	79168693          	addi	a3,a3,1937 # 979e791 <__neorv32_rom_size+0x979a791>
     9ac:	00dd0d33          	add	s10,s10,a3
     9b0:	02012683          	lw	a3,32(sp)
     9b4:	aa9d9737          	lui	a4,0xaa9d9
     9b8:	85d70713          	addi	a4,a4,-1955 # aa9d885d <__crt0_stack_top+0x2a9d685d>
     9bc:	00e68733          	add	a4,a3,a4
     9c0:	02412603          	lw	a2,36(sp)
     9c4:	02e12023          	sw	a4,32(sp)
     9c8:	01c12703          	lw	a4,28(sp)
     9cc:	af4915b7          	lui	a1,0xaf491
     9d0:	bf6a07b7          	lui	a5,0xbf6a0
     9d4:	a9558593          	addi	a1,a1,-1387 # af490a95 <__crt0_stack_top+0x2f48ea95>
     9d8:	ab978793          	addi	a5,a5,-1351 # bf69fab9 <__crt0_stack_top+0x3f69dab9>
     9dc:	17386537          	lui	a0,0x17386
     9e0:	00b60633          	add	a2,a2,a1
     9e4:	00f707b3          	add	a5,a4,a5
     9e8:	ca950513          	addi	a0,a0,-855 # 17385ca9 <__neorv32_rom_size+0x17381ca9>
     9ec:	00100813          	li	a6,1
     9f0:	02c12223          	sw	a2,36(sp)
     9f4:	00f12e23          	sw	a5,28(sp)
     9f8:	00aa0a33          	add	s4,s4,a0
     9fc:	49048463          	beq	s1,a6,e84 <main+0x824>
     a00:	00200793          	li	a5,2
     a04:	4af48a63          	beq	s1,a5,eb8 <main+0x858>
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     a08:	6e587737          	lui	a4,0x6e587
     a0c:	16570713          	addi	a4,a4,357 # 6e587165 <__neorv32_rom_size+0x6e583165>
     a10:	02e48733          	mul	a4,s1,a4
     a14:	ea8907b7          	lui	a5,0xea890
     a18:	02178793          	addi	a5,a5,33 # ea890021 <__crt0_stack_top+0x6a88e021>
     a1c:	58642537          	lui	a0,0x58642
     a20:	4d050513          	addi	a0,a0,1232 # 586424d0 <__neorv32_rom_size+0x5863e4d0>
     a24:	823b25b7          	lui	a1,0x823b2
     a28:	7ad58593          	addi	a1,a1,1965 # 823b27ad <__crt0_stack_top+0x23b07ad>
     a2c:	02f487b3          	mul	a5,s1,a5
     a30:	0eb4f837          	lui	a6,0xeb4f
     a34:	1c980813          	addi	a6,a6,457 # eb4f1c9 <__neorv32_rom_size+0xeb4b1c9>
     a38:	00a70733          	add	a4,a4,a0
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     a3c:	01875713          	srli	a4,a4,0x18
     a40:	f8070713          	addi	a4,a4,-128
            matrix_a[i] = next_int8(&seed);
     a44:	00ec81a3          	sb	a4,3(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     a48:	02b48733          	mul	a4,s1,a1
     a4c:	387fb5b7          	lui	a1,0x387fb
     a50:	1ef58593          	addi	a1,a1,495 # 387fb1ef <__neorv32_rom_size+0x387f71ef>
     a54:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     a58:	0187d793          	srli	a5,a5,0x18
     a5c:	f8078793          	addi	a5,a5,-128
            matrix_b[i] = mixed_b[i];
     a60:	00f981a3          	sb	a5,3(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     a64:	03048833          	mul	a6,s1,a6
     a68:	5c2737b7          	lui	a5,0x5c273
     a6c:	68278793          	addi	a5,a5,1666 # 5c273682 <__neorv32_rom_size+0x5c26f682>
     a70:	00f70733          	add	a4,a4,a5
     a74:	742768b7          	lui	a7,0x74276
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     a78:	01875713          	srli	a4,a4,0x18
     a7c:	f8070713          	addi	a4,a4,-128
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     a80:	d3588893          	addi	a7,a7,-715 # 74275d35 <__neorv32_rom_size+0x74271d35>
            matrix_a[i] = next_int8(&seed);
     a84:	00ec8223          	sb	a4,4(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     a88:	031488b3          	mul	a7,s1,a7
     a8c:	af4fe6b7          	lui	a3,0xaf4fe
     a90:	dcd68737          	lui	a4,0xdcd68
     a94:	9b168693          	addi	a3,a3,-1615 # af4fd9b1 <__crt0_stack_top+0x2f4fb9b1>
     a98:	3f970713          	addi	a4,a4,1017 # dcd683f9 <__crt0_stack_top+0x5cd663f9>
     a9c:	00e80833          	add	a6,a6,a4
     aa0:	fa139537          	lui	a0,0xfa139
     aa4:	02d48733          	mul	a4,s1,a3
     aa8:	3fd50513          	addi	a0,a0,1021 # fa1393fd <__crt0_stack_top+0x7a1373fd>
     aac:	cf39e6b7          	lui	a3,0xcf39e
     ab0:	d0468693          	addi	a3,a3,-764 # cf39dd04 <__crt0_stack_top+0x4f39bd04>
     ab4:	00d888b3          	add	a7,a7,a3
     ab8:	f3aa57b7          	lui	a5,0xf3aa5
     abc:	65d2c6b7          	lui	a3,0x65d2c
     ac0:	02a48533          	mul	a0,s1,a0
     ac4:	49368693          	addi	a3,a3,1171 # 65d2c493 <__neorv32_rom_size+0x65d28493>
     ac8:	1d978793          	addi	a5,a5,473 # f3aa51d9 <__crt0_stack_top+0x73aa31d9>
     acc:	00d70733          	add	a4,a4,a3
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     ad0:	01875713          	srli	a4,a4,0x18
     ad4:	f8070713          	addi	a4,a4,-128
            matrix_b[i] = mixed_b[i];
     ad8:	00e982a3          	sb	a4,5(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     adc:	02f487b3          	mul	a5,s1,a5
     ae0:	3a73a5b7          	lui	a1,0x3a73a
     ae4:	94d08737          	lui	a4,0x94d08
     ae8:	0d670713          	addi	a4,a4,214 # 94d080d6 <__crt0_stack_top+0x14d060d6>
     aec:	e0558593          	addi	a1,a1,-507 # 3a739e05 <__neorv32_rom_size+0x3a735e05>
     af0:	00e50533          	add	a0,a0,a4
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     af4:	01885813          	srli	a6,a6,0x18
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     af8:	02b485b3          	mul	a1,s1,a1
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     afc:	01855513          	srli	a0,a0,0x18
     b00:	f8080813          	addi	a6,a6,-128
     b04:	f8050513          	addi	a0,a0,-128
            matrix_b[i] = mixed_b[i];
     b08:	01098223          	sb	a6,4(s3)
            matrix_a[i] = next_int8(&seed);
     b0c:	00ac8323          	sb	a0,6(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     b10:	77520837          	lui	a6,0x77520
     b14:	7340c537          	lui	a0,0x7340c
     b18:	23d50513          	addi	a0,a0,573 # 7340c23d <__neorv32_rom_size+0x7340823d>
     b1c:	44180813          	addi	a6,a6,1089 # 77520441 <__neorv32_rom_size+0x7751c441>
     b20:	00a787b3          	add	a5,a5,a0
     b24:	03048833          	mul	a6,s1,a6
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     b28:	0187d793          	srli	a5,a5,0x18
     b2c:	f8078793          	addi	a5,a5,-128
            matrix_b[i] = mixed_b[i];
     b30:	00f98323          	sb	a5,6(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     b34:	273526b7          	lui	a3,0x27352
     b38:	dc1227b7          	lui	a5,0xdc122
     b3c:	e7878793          	addi	a5,a5,-392 # dc121e78 <__crt0_stack_top+0x5c11fe78>
     b40:	d4d68693          	addi	a3,a3,-691 # 27351d4d <__neorv32_rom_size+0x2734dd4d>
     b44:	00f585b3          	add	a1,a1,a5
     b48:	02d486b3          	mul	a3,s1,a3
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     b4c:	0185d593          	srli	a1,a1,0x18
     b50:	f8058593          	addi	a1,a1,-128
            matrix_a[i] = next_int8(&seed);
     b54:	00bc83a3          	sb	a1,7(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     b58:	03e43737          	lui	a4,0x3e43
     b5c:	9b3655b7          	lui	a1,0x9b365
     b60:	f7758593          	addi	a1,a1,-137 # 9b364f77 <__crt0_stack_top+0x1b362f77>
     b64:	ae970713          	addi	a4,a4,-1303 # 3e42ae9 <__neorv32_rom_size+0x3e3eae9>
     b68:	00b80833          	add	a6,a6,a1
     b6c:	02e48733          	mul	a4,s1,a4
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     b70:	01885813          	srli	a6,a6,0x18
     b74:	f8080813          	addi	a6,a6,-128
            matrix_b[i] = mixed_b[i];
     b78:	010983a3          	sb	a6,7(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     b7c:	4c700537          	lui	a0,0x4c700
     b80:	84796837          	lui	a6,0x84796
     b84:	66a80813          	addi	a6,a6,1642 # 8479666a <__crt0_stack_top+0x479466a>
     b88:	3d550513          	addi	a0,a0,981 # 4c7003d5 <__neorv32_rom_size+0x4c6fc3d5>
     b8c:	010686b3          	add	a3,a3,a6
     b90:	02a48533          	mul	a0,s1,a0
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     b94:	0186d693          	srli	a3,a3,0x18
     b98:	f8068693          	addi	a3,a3,-128
            matrix_a[i] = next_int8(&seed);
     b9c:	00dc8423          	sb	a3,8(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     ba0:	e30417b7          	lui	a5,0xe3041
     ba4:	55c166b7          	lui	a3,0x55c16
     ba8:	2c168693          	addi	a3,a3,705 # 55c162c1 <__neorv32_rom_size+0x55c122c1>
     bac:	fd178793          	addi	a5,a5,-47 # e3040fd1 <__crt0_stack_top+0x6303efd1>
     bb0:	00d70733          	add	a4,a4,a3
     bb4:	02f487b3          	mul	a5,s1,a5
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     bb8:	01875713          	srli	a4,a4,0x18
     bbc:	f8070713          	addi	a4,a4,-128
            matrix_b[i] = mixed_b[i];
     bc0:	00e98423          	sb	a4,8(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     bc4:	b0eb15b7          	lui	a1,0xb0eb1
     bc8:	4972e737          	lui	a4,0x4972e
     bcc:	d2c70713          	addi	a4,a4,-724 # 4972dd2c <__neorv32_rom_size+0x49729d2c>
     bd0:	39d58593          	addi	a1,a1,925 # b0eb139d <__crt0_stack_top+0x30eaf39d>
     bd4:	00e50533          	add	a0,a0,a4
     bd8:	02b485b3          	mul	a1,s1,a1
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     bdc:	01855513          	srli	a0,a0,0x18
     be0:	f8050513          	addi	a0,a0,-128
            matrix_a[i] = next_int8(&seed);
     be4:	00ac84a3          	sb	a0,9(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     be8:	90159837          	lui	a6,0x90159
     bec:	54afb537          	lui	a0,0x54afb
     bf0:	69b50513          	addi	a0,a0,1691 # 54afb69b <__neorv32_rom_size+0x54af769b>
     bf4:	cf980813          	addi	a6,a6,-775 # 90158cf9 <__crt0_stack_top+0x10156cf9>
     bf8:	00a787b3          	add	a5,a5,a0
     bfc:	03048833          	mul	a6,s1,a6
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     c00:	0187d793          	srli	a5,a5,0x18
     c04:	f8078793          	addi	a5,a5,-128
            matrix_b[i] = mixed_b[i];
     c08:	00f984a3          	sb	a5,9(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     c0c:	ab9466b7          	lui	a3,0xab946
     c10:	614007b7          	lui	a5,0x61400
     c14:	b3e78793          	addi	a5,a5,-1218 # 613ffb3e <__neorv32_rom_size+0x613fbb3e>
     c18:	ea568693          	addi	a3,a3,-347 # ab945ea5 <__crt0_stack_top+0x2b943ea5>
     c1c:	00f585b3          	add	a1,a1,a5
     c20:	02d486b3          	mul	a3,s1,a3
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     c24:	0185d593          	srli	a1,a1,0x18
     c28:	f8058593          	addi	a1,a1,-128
            matrix_a[i] = next_int8(&seed);
     c2c:	00bc8523          	sb	a1,10(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     c30:	125b9737          	lui	a4,0x125b9
     c34:	33d775b7          	lui	a1,0x33d77
     c38:	98558593          	addi	a1,a1,-1659 # 33d76985 <__neorv32_rom_size+0x33d72985>
     c3c:	c6170713          	addi	a4,a4,-927 # 125b8c61 <__neorv32_rom_size+0x125b4c61>
     c40:	00b80833          	add	a6,a6,a1
     c44:	02e48733          	mul	a4,s1,a4
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     c48:	01885813          	srli	a6,a6,0x18
     c4c:	f8080813          	addi	a6,a6,-128
            matrix_b[i] = mixed_b[i];
     c50:	01098523          	sb	a6,10(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     c54:	1e0dc537          	lui	a0,0x1e0dc
     c58:	00675837          	lui	a6,0x675
     c5c:	d2080813          	addi	a6,a6,-736 # 674d20 <__neorv32_rom_size+0x670d20>
     c60:	6ed50513          	addi	a0,a0,1773 # 1e0dc6ed <__neorv32_rom_size+0x1e0d86ed>
     c64:	010686b3          	add	a3,a3,a6
     c68:	02a48533          	mul	a0,s1,a0
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     c6c:	0186d693          	srli	a3,a3,0x18
     c70:	f8068693          	addi	a3,a3,-128
            matrix_a[i] = next_int8(&seed);
     c74:	00dc85a3          	sb	a3,11(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     c78:	711a97b7          	lui	a5,0x711a9
     c7c:	f288a6b7          	lui	a3,0xf288a
     c80:	dff68693          	addi	a3,a3,-513 # f2889dff <__crt0_stack_top+0x72887dff>
     c84:	80978793          	addi	a5,a5,-2039 # 711a8809 <__neorv32_rom_size+0x711a4809>
     c88:	00d70733          	add	a4,a4,a3
     c8c:	02f487b3          	mul	a5,s1,a5
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     c90:	01875713          	srli	a4,a4,0x18
     c94:	f8070713          	addi	a4,a4,-128
            matrix_b[i] = mixed_b[i];
     c98:	00e985a3          	sb	a4,11(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     c9c:	996d85b7          	lui	a1,0x996d8
     ca0:	6a399737          	lui	a4,0x6a399
     ca4:	35270713          	addi	a4,a4,850 # 6a399352 <__neorv32_rom_size+0x6a395352>
     ca8:	e7558593          	addi	a1,a1,-395 # 996d7e75 <__crt0_stack_top+0x196d5e75>
     cac:	00e50533          	add	a0,a0,a4
     cb0:	02b485b3          	mul	a1,s1,a1
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     cb4:	01855513          	srli	a0,a0,0x18
     cb8:	f8050513          	addi	a0,a0,-128
            matrix_a[i] = next_int8(&seed);
     cbc:	00ac8623          	sb	a0,12(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     cc0:	c45f1837          	lui	a6,0xc45f1
     cc4:	f5102537          	lui	a0,0xf5102
     cc8:	a8950513          	addi	a0,a0,-1399 # f5101a89 <__crt0_stack_top+0x750ffa89>
     ccc:	9f180813          	addi	a6,a6,-1551 # c45f09f1 <__crt0_stack_top+0x445ee9f1>
     cd0:	00a787b3          	add	a5,a5,a0
     cd4:	03048833          	mul	a6,s1,a6
     cd8:	cf5286b7          	lui	a3,0xcf528
     cdc:	73d68693          	addi	a3,a3,1853 # cf52873d <__crt0_stack_top+0x4f52673d>
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     ce0:	0187d793          	srli	a5,a5,0x18
     ce4:	f8078793          	addi	a5,a5,-128
            matrix_b[i] = mixed_b[i];
     ce8:	00f98623          	sb	a5,12(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     cec:	b033e7b7          	lui	a5,0xb033e
     cf0:	02d486b3          	mul	a3,s1,a3
     cf4:	25478793          	addi	a5,a5,596 # b033e254 <__crt0_stack_top+0x3033c254>
     cf8:	00f585b3          	add	a1,a1,a5
     cfc:	9e083737          	lui	a4,0x9e083
     d00:	c1970713          	addi	a4,a4,-999 # 9e082c19 <__crt0_stack_top+0x1e080c19>
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d04:	0185d593          	srli	a1,a1,0x18
     d08:	f8058593          	addi	a1,a1,-128
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d0c:	02e48733          	mul	a4,s1,a4
            matrix_a[i] = next_int8(&seed);
     d10:	00bc86a3          	sb	a1,13(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d14:	f572f5b7          	lui	a1,0xf572f
     d18:	9a358593          	addi	a1,a1,-1629 # f572e9a3 <__crt0_stack_top+0x7572c9a3>
     d1c:	00b80833          	add	a6,a6,a1
     d20:	966d3537          	lui	a0,0x966d3
     d24:	4d46c5b7          	lui	a1,0x4d46c
     d28:	34550513          	addi	a0,a0,837 # 966d3345 <__crt0_stack_top+0x166d1345>
     d2c:	2a658593          	addi	a1,a1,678 # 4d46c2a6 <__neorv32_rom_size+0x4d4682a6>
     d30:	00b686b3          	add	a3,a3,a1
     d34:	27b627b7          	lui	a5,0x27b62
     d38:	02a485b3          	mul	a1,s1,a0
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d3c:	0188d893          	srli	a7,a7,0x18
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d40:	88178793          	addi	a5,a5,-1919 # 27b61881 <__neorv32_rom_size+0x27b5d881>
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d44:	f8088893          	addi	a7,a7,-128
            matrix_a[i] = next_int8(&seed);
     d48:	011c82a3          	sb	a7,5(s9)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d4c:	5ccb08b7          	lui	a7,0x5ccb0
     d50:	9cd88893          	addi	a7,a7,-1587 # 5ccaf9cd <__neorv32_rom_size+0x5ccab9cd>
     d54:	02f487b3          	mul	a5,s1,a5
     d58:	01170733          	add	a4,a4,a7
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d5c:	01875713          	srli	a4,a4,0x18
     d60:	f8070713          	addi	a4,a4,-128
            matrix_b[i] = mixed_b[i];
     d64:	00e98723          	sb	a4,14(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d68:	374a5537          	lui	a0,0x374a5
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d6c:	02012703          	lw	a4,32(sp)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d70:	0c850513          	addi	a0,a0,200 # 374a50c8 <__neorv32_rom_size+0x374a10c8>
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d74:	0186d693          	srli	a3,a3,0x18
     d78:	f8068693          	addi	a3,a3,-128
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d7c:	00a585b3          	add	a1,a1,a0
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d80:	01885813          	srli	a6,a6,0x18
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d84:	8aecc537          	lui	a0,0x8aecc
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d88:	f8080813          	addi	a6,a6,-128
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     d8c:	d8750513          	addi	a0,a0,-633 # 8aecbd87 <__crt0_stack_top+0xaec9d87>
            matrix_a[i] = next_int8(&seed);
     d90:	00dc8723          	sb	a3,14(s9)
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     d94:	01875693          	srli	a3,a4,0x18
     d98:	01c12703          	lw	a4,28(sp)
            matrix_b[i] = mixed_b[i];
     d9c:	010986a3          	sb	a6,13(s3)
    *seed = *seed * UINT32_C(1664525) + UINT32_C(1013904223);
     da0:	00a787b3          	add	a5,a5,a0
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     da4:	018a5813          	srli	a6,s4,0x18
     da8:	f8080893          	addi	a7,a6,-128
     dac:	0185d593          	srli	a1,a1,0x18
     db0:	0187d793          	srli	a5,a5,0x18
     db4:	01865513          	srli	a0,a2,0x18
     db8:	018d5813          	srli	a6,s10,0x18
     dbc:	f8078793          	addi	a5,a5,-128
     dc0:	f8058593          	addi	a1,a1,-128
     dc4:	f8050513          	addi	a0,a0,-128
     dc8:	f8080813          	addi	a6,a6,-128
     dcc:	f8068693          	addi	a3,a3,-128
     dd0:	01875713          	srli	a4,a4,0x18
            matrix_b[i] = mixed_b[i];
     dd4:	00f987a3          	sb	a5,15(s3)
            matrix_a[i] = next_int8(&seed);
     dd8:	00bc87a3          	sb	a1,15(s9)
    return (int8_t)((int32_t)(*seed >> 24) - 128);
     ddc:	f8070713          	addi	a4,a4,-128
            matrix_a[i] = next_int8(&seed);
     de0:	02800793          	li	a5,40
            matrix_b[i] = mixed_b[i];
     de4:	01198023          	sb	a7,0(s3)
            matrix_a[i] = next_int8(&seed);
     de8:	00ac80a3          	sb	a0,1(s9)
            matrix_b[i] = mixed_b[i];
     dec:	010980a3          	sb	a6,1(s3)
            matrix_a[i] = next_int8(&seed);
     df0:	00dc8123          	sb	a3,2(s9)
            matrix_b[i] = mixed_b[i];
     df4:	00e98123          	sb	a4,2(s3)
            matrix_a[i] = next_int8(&seed);
     df8:	00fc8023          	sb	a5,0(s9)
    for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     dfc:	96dff06f          	j	768 <main+0x108>
        if (empty_cycles == 0U || sw_cycles <= empty_cycles || hw_cycles <= empty_cycles ||
     e00:	a0d874e3          	bgeu	a6,a3,808 <main+0x1a8>
     e04:	00000313          	li	t1,0
     e08:	a01ff06f          	j	808 <main+0x1a8>
     e0c:	00859463          	bne	a1,s0,e14 <main+0x7b4>
     e10:	a2e860e3          	bltu	a6,a4,830 <main+0x1d0>
            neorv32_uart0_printf("ERROR,CYCLE_RANGE,%u\n", test);
     e14:	000025b7          	lui	a1,0x2
     e18:	00048613          	mv	a2,s1
     e1c:	ee858593          	addi	a1,a1,-280 # 1ee8 <__fini_array_end+0x14>
     e20:	fff50537          	lui	a0,0xfff50
     e24:	7e9000ef          	jal	1e0c <neorv32_uart_printf>
            ++failures;
     e28:	001b8b93          	addi	s7,s7,1
                             test, (uint32_t)sw_cycles, (uint32_t)hw_cycles,
                             core_cycles, (uint32_t)empty_cycles, polls, mismatches);
    }

    neorv32_uart0_puts("END_AXI_GEMM\n");
     e2c:	000025b7          	lui	a1,0x2
     e30:	f2058593          	addi	a1,a1,-224 # 1f20 <__fini_array_end+0x4c>
     e34:	fff50537          	lui	a0,0xfff50
     e38:	3e1000ef          	jal	1a18 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     e3c:	80000537          	lui	a0,0x80000
     e40:	194000ef          	jal	fd4 <neorv32_gpio_port_set>
#endif
    return failures != 0U;
}
     e44:	08c12083          	lw	ra,140(sp)
     e48:	08812403          	lw	s0,136(sp)
     e4c:	08412483          	lw	s1,132(sp)
     e50:	08012903          	lw	s2,128(sp)
     e54:	07c12983          	lw	s3,124(sp)
     e58:	07812a03          	lw	s4,120(sp)
     e5c:	07412a83          	lw	s5,116(sp)
     e60:	07012b03          	lw	s6,112(sp)
     e64:	06812c03          	lw	s8,104(sp)
     e68:	06412c83          	lw	s9,100(sp)
     e6c:	06012d03          	lw	s10,96(sp)
     e70:	05c12d83          	lw	s11,92(sp)
     e74:	01703533          	snez	a0,s7
     e78:	06c12b83          	lw	s7,108(sp)
     e7c:	09010113          	addi	sp,sp,144
     e80:	00008067          	ret
            matrix_b[i] = mixed_b[i];
     e84:	000b2783          	lw	a5,0(s6)
     e88:	004b2703          	lw	a4,4(s6)
            matrix_a[i] = 0;
     e8c:	000ca023          	sw	zero,0(s9)
            matrix_b[i] = mixed_b[i];
     e90:	00f9a023          	sw	a5,0(s3)
     e94:	008b2783          	lw	a5,8(s6)
            matrix_a[i] = 0;
     e98:	000ca223          	sw	zero,4(s9)
     e9c:	000ca423          	sw	zero,8(s9)
            matrix_b[i] = mixed_b[i];
     ea0:	00f9a423          	sw	a5,8(s3)
     ea4:	00cb2783          	lw	a5,12(s6)
            matrix_a[i] = 0;
     ea8:	000ca623          	sw	zero,12(s9)
            matrix_b[i] = mixed_b[i];
     eac:	00e9a223          	sw	a4,4(s3)
     eb0:	00f9a623          	sw	a5,12(s3)
     eb4:	8b5ff06f          	j	768 <main+0x108>
     eb8:	8901a023          	sw	a6,-1920(gp) # 80000080 <matrix_b>
            matrix_a[i] = mixed_a[i];
     ebc:	004c2783          	lw	a5,4(s8)
     ec0:	000c2703          	lw	a4,0(s8)
     ec4:	00fca223          	sw	a5,4(s9)
     ec8:	00cc2783          	lw	a5,12(s8)
     ecc:	00eca023          	sw	a4,0(s9)
     ed0:	008c2703          	lw	a4,8(s8)
     ed4:	00fca623          	sw	a5,12(s9)
            matrix_b[i] = mixed_b[i];
     ed8:	10000793          	li	a5,256
     edc:	00f9a223          	sw	a5,4(s3)
     ee0:	000107b7          	lui	a5,0x10
            matrix_a[i] = mixed_a[i];
     ee4:	00eca423          	sw	a4,8(s9)
            matrix_b[i] = mixed_b[i];
     ee8:	00f9a423          	sw	a5,8(s3)
     eec:	010007b7          	lui	a5,0x1000
     ef0:	00f9a623          	sw	a5,12(s3)
    for (uint32_t i = 0; i < MATRIX_ELEMENTS; ++i) {
     ef4:	875ff06f          	j	768 <main+0x108>
            neorv32_uart0_printf("ERROR,TIMEOUT,%u\n", test);
     ef8:	000025b7          	lui	a1,0x2
     efc:	00048613          	mv	a2,s1
     f00:	ed458593          	addi	a1,a1,-300 # 1ed4 <__fini_array_end>
     f04:	fff50537          	lui	a0,0xfff50
     f08:	705000ef          	jal	1e0c <neorv32_uart_printf>
            ++failures;
     f0c:	001b8b93          	addi	s7,s7,1
            break;
     f10:	f1dff06f          	j	e2c <main+0x7cc>

00000f14 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     f14:	000027b7          	lui	a5,0x2
     f18:	f3078793          	addi	a5,a5,-208 # 1f30 <__fini_array_end+0x5c>
     f1c:	0047a683          	lw	a3,4(a5)
     f20:	0087a703          	lw	a4,8(a5)
     f24:	0007a803          	lw	a6,0(a5)
     f28:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     f2c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     f30:	00d12823          	sw	a3,16(sp)
     f34:	00e12a23          	sw	a4,20(sp)
     f38:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     f3c:	00012e23          	sw	zero,28(sp)
     f40:	02012023          	sw	zero,32(sp)
     f44:	02012223          	sw	zero,36(sp)
     f48:	02012423          	sw	zero,40(sp)
     f4c:	02012623          	sw	zero,44(sp)
     f50:	02012823          	sw	zero,48(sp)
     f54:	02012a23          	sw	zero,52(sp)
     f58:	02012c23          	sw	zero,56(sp)
     f5c:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     f60:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     f64:	ffe60693          	addi	a3,a2,-2
     f68:	00e00793          	li	a5,14
     f6c:	03f10713          	addi	a4,sp,63
     f70:	04d7e263          	bltu	a5,a3,fb4 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     f74:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     f78:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     f7c:	00058693          	mv	a3,a1
    num /= base;
     f80:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     f84:	00f107b3          	add	a5,sp,a5
     f88:	00c7c783          	lbu	a5,12(a5)
     f8c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     f90:	fec6f2e3          	bgeu	a3,a2,f74 <neorv32_aux_itoa+0x60>
     f94:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     f98:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     f9c:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     fa0:	00070663          	beqz	a4,fac <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     fa4:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
     fa8:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     fac:	04010713          	addi	a4,sp,64
     fb0:	fef714e3          	bne	a4,a5,f98 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     fb4:	00050023          	sb	zero,0(a0)
}
     fb8:	04010113          	addi	sp,sp,64
     fbc:	00008067          	ret

00000fc0 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     fc0:	c80027f3          	rdcycleh	a5
     fc4:	c0002573          	rdcycle	a0
     fc8:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
     fcc:	fef59ae3          	bne	a1,a5,fc0 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
     fd0:	00008067          	ret

00000fd4 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
     fd4:	fffc07b7          	lui	a5,0xfffc0
     fd8:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
     fdc:	00008067          	ret

00000fe0 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     fe0:	34011073          	csrw	mscratch,sp
     fe4:	f8010113          	addi	sp,sp,-128
     fe8:	00112223          	sw	ra,4(sp)
     fec:	340110f3          	csrrw	ra,mscratch,sp
     ff0:	00112423          	sw	ra,8(sp)
     ff4:	00312623          	sw	gp,12(sp)
     ff8:	00412823          	sw	tp,16(sp)
     ffc:	00512a23          	sw	t0,20(sp)
    1000:	00612c23          	sw	t1,24(sp)
    1004:	00712e23          	sw	t2,28(sp)
    1008:	02812023          	sw	s0,32(sp)
    100c:	02912223          	sw	s1,36(sp)
    1010:	02a12423          	sw	a0,40(sp)
    1014:	02b12623          	sw	a1,44(sp)
    1018:	02c12823          	sw	a2,48(sp)
    101c:	02d12a23          	sw	a3,52(sp)
    1020:	02e12c23          	sw	a4,56(sp)
    1024:	02f12e23          	sw	a5,60(sp)
    1028:	05012023          	sw	a6,64(sp)
    102c:	05112223          	sw	a7,68(sp)
    1030:	05212423          	sw	s2,72(sp)
    1034:	05312623          	sw	s3,76(sp)
    1038:	05412823          	sw	s4,80(sp)
    103c:	05512a23          	sw	s5,84(sp)
    1040:	05612c23          	sw	s6,88(sp)
    1044:	05712e23          	sw	s7,92(sp)
    1048:	07812023          	sw	s8,96(sp)
    104c:	07912223          	sw	s9,100(sp)
    1050:	07a12423          	sw	s10,104(sp)
    1054:	07b12623          	sw	s11,108(sp)
    1058:	07c12823          	sw	t3,112(sp)
    105c:	07d12a23          	sw	t4,116(sp)
    1060:	07e12c23          	sw	t5,120(sp)
    1064:	07f12e23          	sw	t6,124(sp)
    1068:	34202573          	csrr	a0,mcause
    106c:	01855593          	srli	a1,a0,0x18
    1070:	01f57613          	andi	a2,a0,31
    1074:	00261613          	slli	a2,a2,0x2
    1078:	00b60633          	add	a2,a2,a1
    107c:	7ffff517          	auipc	a0,0x7ffff
    1080:	02450513          	addi	a0,a0,36 # 800000a0 <__neorv32_rte_vector_lut>
    1084:	00a60633          	add	a2,a2,a0
    1088:	00062603          	lw	a2,0(a2)
    108c:	000600e7          	jalr	a2
    1090:	34202573          	csrr	a0,mcause
    1094:	00054c63          	bltz	a0,10ac <__neorv32_rte_core+0xcc>
    1098:	00100593          	li	a1,1
    109c:	00b50863          	beq	a0,a1,10ac <__neorv32_rte_core+0xcc>
    10a0:	341025f3          	csrr	a1,mepc
    10a4:	00458513          	addi	a0,a1,4
    10a8:	34151073          	csrw	mepc,a0
    10ac:	00412083          	lw	ra,4(sp)
    10b0:	00c12183          	lw	gp,12(sp)
    10b4:	01012203          	lw	tp,16(sp)
    10b8:	01412283          	lw	t0,20(sp)
    10bc:	01812303          	lw	t1,24(sp)
    10c0:	01c12383          	lw	t2,28(sp)
    10c4:	02012403          	lw	s0,32(sp)
    10c8:	02412483          	lw	s1,36(sp)
    10cc:	02812503          	lw	a0,40(sp)
    10d0:	02c12583          	lw	a1,44(sp)
    10d4:	03012603          	lw	a2,48(sp)
    10d8:	03412683          	lw	a3,52(sp)
    10dc:	03812703          	lw	a4,56(sp)
    10e0:	03c12783          	lw	a5,60(sp)
    10e4:	04012803          	lw	a6,64(sp)
    10e8:	04412883          	lw	a7,68(sp)
    10ec:	04812903          	lw	s2,72(sp)
    10f0:	04c12983          	lw	s3,76(sp)
    10f4:	05012a03          	lw	s4,80(sp)
    10f8:	05412a83          	lw	s5,84(sp)
    10fc:	05812b03          	lw	s6,88(sp)
    1100:	05c12b83          	lw	s7,92(sp)
    1104:	06012c03          	lw	s8,96(sp)
    1108:	06412c83          	lw	s9,100(sp)
    110c:	06812d03          	lw	s10,104(sp)
    1110:	06c12d83          	lw	s11,108(sp)
    1114:	07012e03          	lw	t3,112(sp)
    1118:	07412e83          	lw	t4,116(sp)
    111c:	07812f03          	lw	t5,120(sp)
    1120:	07c12f83          	lw	t6,124(sp)
    1124:	00812103          	lw	sp,8(sp)
    1128:	30200073          	mret

0000112c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    112c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1130:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1134:	02112e23          	sw	ra,60(sp)
    1138:	02812c23          	sw	s0,56(sp)
    113c:	02912a23          	sw	s1,52(sp)
    1140:	03212823          	sw	s2,48(sp)
    1144:	03312623          	sw	s3,44(sp)
    1148:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    114c:	7f0000ef          	jal	193c <neorv32_uart_available>
    1150:	0c051463          	bnez	a0,1218 <__neorv32_rte_panic+0xec>
    1154:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1158:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    115c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1160:	08078e63          	beqz	a5,11fc <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1164:	7d8000ef          	jal	193c <neorv32_uart_available>
    1168:	0c051263          	bnez	a0,122c <__neorv32_rte_panic+0x100>
    116c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1170:	00b7d713          	srli	a4,a5,0xb
    1174:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1178:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    117c:	04070263          	beqz	a4,11c0 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1180:	7bc000ef          	jal	193c <neorv32_uart_available>
    1184:	0a051e63          	bnez	a0,1240 <__neorv32_rte_panic+0x114>
    1188:	34202973          	csrr	s2,mcause
  switch (cause) {
    118c:	00b00793          	li	a5,11
    1190:	0527fa63          	bgeu	a5,s2,11e4 <__neorv32_rte_panic+0xb8>
    1194:	800007b7          	lui	a5,0x80000
    1198:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    119c:	00f907b3          	add	a5,s2,a5
    11a0:	01c00713          	li	a4,28
    11a4:	0af76863          	bltu	a4,a5,1254 <__neorv32_rte_panic+0x128>
    11a8:	00002737          	lui	a4,0x2
    11ac:	00279793          	slli	a5,a5,0x2
    11b0:	28870713          	addi	a4,a4,648 # 2288 <mixed_a.1+0x10>
    11b4:	00e787b3          	add	a5,a5,a4
    11b8:	0007a783          	lw	a5,0(a5)
    11bc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11c0:	77c000ef          	jal	193c <neorv32_uart_available>
    11c4:	fc0502e3          	beqz	a0,1188 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    11c8:	000025b7          	lui	a1,0x2
    11cc:	f7458593          	addi	a1,a1,-140 # 1f74 <__fini_array_end+0xa0>
    11d0:	fff50537          	lui	a0,0xfff50
    11d4:	045000ef          	jal	1a18 <neorv32_uart_puts>
    11d8:	34202973          	csrr	s2,mcause
  switch (cause) {
    11dc:	00b00793          	li	a5,11
    11e0:	fb27eae3          	bltu	a5,s2,1194 <__neorv32_rte_panic+0x68>
    11e4:	00002737          	lui	a4,0x2
    11e8:	2fc70713          	addi	a4,a4,764 # 22fc <mixed_a.1+0x84>
    11ec:	00291793          	slli	a5,s2,0x2
    11f0:	00e787b3          	add	a5,a5,a4
    11f4:	0007a783          	lw	a5,0(a5)
    11f8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11fc:	740000ef          	jal	193c <neorv32_uart_available>
    1200:	f60506e3          	beqz	a0,116c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1204:	000025b7          	lui	a1,0x2
    1208:	f6858593          	addi	a1,a1,-152 # 1f68 <__fini_array_end+0x94>
    120c:	fff50537          	lui	a0,0xfff50
    1210:	009000ef          	jal	1a18 <neorv32_uart_puts>
    1214:	f59ff06f          	j	116c <__neorv32_rte_panic+0x40>
    1218:	000025b7          	lui	a1,0x2
    121c:	f4458593          	addi	a1,a1,-188 # 1f44 <__fini_array_end+0x70>
    1220:	fff50537          	lui	a0,0xfff50
    1224:	7f4000ef          	jal	1a18 <neorv32_uart_puts>
    1228:	f2dff06f          	j	1154 <__neorv32_rte_panic+0x28>
    122c:	000025b7          	lui	a1,0x2
    1230:	f6058593          	addi	a1,a1,-160 # 1f60 <__fini_array_end+0x8c>
    1234:	fff50537          	lui	a0,0xfff50
    1238:	7e0000ef          	jal	1a18 <neorv32_uart_puts>
    123c:	f31ff06f          	j	116c <__neorv32_rte_panic+0x40>
    1240:	000025b7          	lui	a1,0x2
    1244:	f7058593          	addi	a1,a1,-144 # 1f70 <__fini_array_end+0x9c>
    1248:	fff50537          	lui	a0,0xfff50
    124c:	7cc000ef          	jal	1a18 <neorv32_uart_puts>
    1250:	f39ff06f          	j	1188 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1254:	fff50537          	lui	a0,0xfff50
    1258:	6e4000ef          	jal	193c <neorv32_uart_available>
    125c:	62051a63          	bnez	a0,1890 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    1260:	00002437          	lui	s0,0x2
    1264:	25440413          	addi	s0,s0,596 # 2254 <__neorv32_ram_size+0x254>
    1268:	00042583          	lw	a1,0(s0)
    126c:	00442603          	lw	a2,4(s0)
    1270:	00842683          	lw	a3,8(s0)
    1274:	00c42703          	lw	a4,12(s0)
    1278:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    127c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1280:	00b12623          	sw	a1,12(sp)
    1284:	00c12823          	sw	a2,16(sp)
    1288:	00d12a23          	sw	a3,20(sp)
    128c:	00e12c23          	sw	a4,24(sp)
    1290:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1294:	6a8000ef          	jal	193c <neorv32_uart_available>
    1298:	50051a63          	bnez	a0,17ac <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    129c:	00100993          	li	s3,1
    12a0:	0480006f          	j	12e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12a4:	fff50537          	lui	a0,0xfff50
    12a8:	00002437          	lui	s0,0x2
    12ac:	690000ef          	jal	193c <neorv32_uart_available>
    12b0:	25440413          	addi	s0,s0,596 # 2254 <__neorv32_ram_size+0x254>
    12b4:	fe0504e3          	beqz	a0,129c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    12b8:	000025b7          	lui	a1,0x2
    12bc:	fa858593          	addi	a1,a1,-88 # 1fa8 <__fini_array_end+0xd4>
    12c0:	fff50537          	lui	a0,0xfff50
    12c4:	754000ef          	jal	1a18 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    12c8:	00100993          	li	s3,1
    12cc:	01c0006f          	j	12e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12d0:	fff50537          	lui	a0,0xfff50
    12d4:	668000ef          	jal	193c <neorv32_uart_available>
    12d8:	5e051063          	bnez	a0,18b8 <__neorv32_rte_panic_halt+0x4a8>
    12dc:	00002437          	lui	s0,0x2
    12e0:	25440413          	addi	s0,s0,596 # 2254 <__neorv32_ram_size+0x254>
  uint32_t fatal = 0;
    12e4:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e8:	fff50537          	lui	a0,0xfff50
    12ec:	650000ef          	jal	193c <neorv32_uart_available>
    12f0:	56051263          	bnez	a0,1854 <__neorv32_rte_panic_halt+0x444>
    12f4:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    12f8:	00042583          	lw	a1,0(s0)
    12fc:	00442603          	lw	a2,4(s0)
    1300:	00842683          	lw	a3,8(s0)
    1304:	00c42703          	lw	a4,12(s0)
    1308:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    130c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1310:	00b12623          	sw	a1,12(sp)
    1314:	00c12823          	sw	a2,16(sp)
    1318:	00d12a23          	sw	a3,20(sp)
    131c:	00e12c23          	sw	a4,24(sp)
    1320:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1324:	618000ef          	jal	193c <neorv32_uart_available>
    1328:	4e051063          	bnez	a0,1808 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    132c:	fff50537          	lui	a0,0xfff50
    1330:	60c000ef          	jal	193c <neorv32_uart_available>
    1334:	4c051063          	bnez	a0,17f4 <__neorv32_rte_panic_halt+0x3e4>
    1338:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    133c:	00042583          	lw	a1,0(s0)
    1340:	00442603          	lw	a2,4(s0)
    1344:	00842683          	lw	a3,8(s0)
    1348:	00c42703          	lw	a4,12(s0)
    134c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1350:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1354:	00b12623          	sw	a1,12(sp)
    1358:	00c12823          	sw	a2,16(sp)
    135c:	00d12a23          	sw	a3,20(sp)
    1360:	00e12c23          	sw	a4,24(sp)
    1364:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1368:	5d4000ef          	jal	193c <neorv32_uart_available>
    136c:	02051c63          	bnez	a0,13a4 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1370:	06094c63          	bltz	s2,13e8 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1374:	08099863          	bnez	s3,1404 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1378:	fff50537          	lui	a0,0xfff50
    137c:	5c0000ef          	jal	193c <neorv32_uart_available>
    1380:	0a051263          	bnez	a0,1424 <__neorv32_rte_panic_halt+0x14>
}
    1384:	03c12083          	lw	ra,60(sp)
    1388:	03812403          	lw	s0,56(sp)
    138c:	03412483          	lw	s1,52(sp)
    1390:	03012903          	lw	s2,48(sp)
    1394:	02c12983          	lw	s3,44(sp)
    1398:	02812a03          	lw	s4,40(sp)
    139c:	04010113          	addi	sp,sp,64
    13a0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    13a4:	03000593          	li	a1,48
    13a8:	fff50537          	lui	a0,0xfff50
    13ac:	658000ef          	jal	1a04 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    13b0:	07800593          	li	a1,120
    13b4:	fff50537          	lui	a0,0xfff50
    13b8:	64c000ef          	jal	1a04 <neorv32_uart_putc>
    13bc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    13c0:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    13c4:	0084d7b3          	srl	a5,s1,s0
    13c8:	00f7f793          	andi	a5,a5,15
    13cc:	00f107b3          	add	a5,sp,a5
    13d0:	00c7c583          	lbu	a1,12(a5)
    13d4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    13d8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    13dc:	628000ef          	jal	1a04 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    13e0:	ff4412e3          	bne	s0,s4,13c4 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    13e4:	f80958e3          	bgez	s2,1374 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13e8:	fff50537          	lui	a0,0xfff50
    13ec:	550000ef          	jal	193c <neorv32_uart_available>
    13f0:	48051663          	bnez	a0,187c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    13f4:	00100793          	li	a5,1
    13f8:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    13fc:	3047b073          	csrc	mie,a5
  if (fatal) {
    1400:	f6098ce3          	beqz	s3,1378 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1404:	fff50537          	lui	a0,0xfff50
    1408:	534000ef          	jal	193c <neorv32_uart_available>
    140c:	44051e63          	bnez	a0,1868 <__neorv32_rte_panic_halt+0x458>

00001410 <__neorv32_rte_panic_halt>:
    asm volatile (
    1410:	10500073          	wfi
    1414:	ffdff06f          	j	1410 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1418:	fff50537          	lui	a0,0xfff50
    141c:	520000ef          	jal	193c <neorv32_uart_available>
    1420:	f60502e3          	beqz	a0,1384 <__neorv32_rte_panic+0x258>
}
    1424:	03812403          	lw	s0,56(sp)
    1428:	03c12083          	lw	ra,60(sp)
    142c:	03412483          	lw	s1,52(sp)
    1430:	03012903          	lw	s2,48(sp)
    1434:	02c12983          	lw	s3,44(sp)
    1438:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    143c:	000025b7          	lui	a1,0x2
    1440:	23858593          	addi	a1,a1,568 # 2238 <__neorv32_ram_size+0x238>
    1444:	fff50537          	lui	a0,0xfff50
}
    1448:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    144c:	5cc0006f          	j	1a18 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1450:	fff50537          	lui	a0,0xfff50
    1454:	4e8000ef          	jal	193c <neorv32_uart_available>
    1458:	44051663          	bnez	a0,18a4 <__neorv32_rte_panic_halt+0x494>
    145c:	00002437          	lui	s0,0x2
    1460:	25440413          	addi	s0,s0,596 # 2254 <__neorv32_ram_size+0x254>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1464:	00090993          	mv	s3,s2
    1468:	e81ff06f          	j	12e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    146c:	fff50537          	lui	a0,0xfff50
    1470:	4cc000ef          	jal	193c <neorv32_uart_available>
    1474:	e60504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1478:	000025b7          	lui	a1,0x2
    147c:	00c58593          	addi	a1,a1,12 # 200c <__neorv32_ram_size+0xc>
    1480:	fff50537          	lui	a0,0xfff50
    1484:	594000ef          	jal	1a18 <neorv32_uart_puts>
    1488:	e55ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    148c:	fff50537          	lui	a0,0xfff50
    1490:	4ac000ef          	jal	193c <neorv32_uart_available>
    1494:	e40504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1498:	000025b7          	lui	a1,0x2
    149c:	fe058593          	addi	a1,a1,-32 # 1fe0 <__fini_array_end+0x10c>
    14a0:	fff50537          	lui	a0,0xfff50
    14a4:	574000ef          	jal	1a18 <neorv32_uart_puts>
    14a8:	e35ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ac:	fff50537          	lui	a0,0xfff50
    14b0:	48c000ef          	jal	193c <neorv32_uart_available>
    14b4:	e20504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14b8:	000025b7          	lui	a1,0x2
    14bc:	ff858593          	addi	a1,a1,-8 # 1ff8 <__fini_array_end+0x124>
    14c0:	fff50537          	lui	a0,0xfff50
    14c4:	554000ef          	jal	1a18 <neorv32_uart_puts>
    14c8:	e15ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14cc:	fff50537          	lui	a0,0xfff50
    14d0:	46c000ef          	jal	193c <neorv32_uart_available>
    14d4:	e00504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14d8:	000025b7          	lui	a1,0x2
    14dc:	fc858593          	addi	a1,a1,-56 # 1fc8 <__fini_array_end+0xf4>
    14e0:	fff50537          	lui	a0,0xfff50
    14e4:	534000ef          	jal	1a18 <neorv32_uart_puts>
    14e8:	df5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ec:	fff50537          	lui	a0,0xfff50
    14f0:	44c000ef          	jal	193c <neorv32_uart_available>
    14f4:	de0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14f8:	000025b7          	lui	a1,0x2
    14fc:	03c58593          	addi	a1,a1,60 # 203c <__neorv32_ram_size+0x3c>
    1500:	fff50537          	lui	a0,0xfff50
    1504:	514000ef          	jal	1a18 <neorv32_uart_puts>
    1508:	dd5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    150c:	fff50537          	lui	a0,0xfff50
    1510:	42c000ef          	jal	193c <neorv32_uart_available>
    1514:	dc0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1518:	000025b7          	lui	a1,0x2
    151c:	05c58593          	addi	a1,a1,92 # 205c <__neorv32_ram_size+0x5c>
    1520:	fff50537          	lui	a0,0xfff50
    1524:	4f4000ef          	jal	1a18 <neorv32_uart_puts>
    1528:	db5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    152c:	fff50537          	lui	a0,0xfff50
    1530:	40c000ef          	jal	193c <neorv32_uart_available>
    1534:	da0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1538:	000025b7          	lui	a1,0x2
    153c:	02858593          	addi	a1,a1,40 # 2028 <__neorv32_ram_size+0x28>
    1540:	fff50537          	lui	a0,0xfff50
    1544:	4d4000ef          	jal	1a18 <neorv32_uart_puts>
    1548:	d95ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    154c:	fff50537          	lui	a0,0xfff50
    1550:	3ec000ef          	jal	193c <neorv32_uart_available>
    1554:	d80504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1558:	000025b7          	lui	a1,0x2
    155c:	0a858593          	addi	a1,a1,168 # 20a8 <__neorv32_ram_size+0xa8>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	4b4000ef          	jal	1a18 <neorv32_uart_puts>
    1568:	d75ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    156c:	fff50537          	lui	a0,0xfff50
    1570:	3cc000ef          	jal	193c <neorv32_uart_available>
    1574:	d60504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1578:	000025b7          	lui	a1,0x2
    157c:	09458593          	addi	a1,a1,148 # 2094 <__neorv32_ram_size+0x94>
    1580:	fff50537          	lui	a0,0xfff50
    1584:	494000ef          	jal	1a18 <neorv32_uart_puts>
    1588:	d55ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    158c:	fff50537          	lui	a0,0xfff50
    1590:	3ac000ef          	jal	193c <neorv32_uart_available>
    1594:	d40504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1598:	000025b7          	lui	a1,0x2
    159c:	1bc58593          	addi	a1,a1,444 # 21bc <__neorv32_ram_size+0x1bc>
    15a0:	fff50537          	lui	a0,0xfff50
    15a4:	474000ef          	jal	1a18 <neorv32_uart_puts>
    15a8:	d35ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ac:	fff50537          	lui	a0,0xfff50
    15b0:	38c000ef          	jal	193c <neorv32_uart_available>
    15b4:	d20504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15b8:	000025b7          	lui	a1,0x2
    15bc:	0e458593          	addi	a1,a1,228 # 20e4 <__neorv32_ram_size+0xe4>
    15c0:	fff50537          	lui	a0,0xfff50
    15c4:	454000ef          	jal	1a18 <neorv32_uart_puts>
    15c8:	d15ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15cc:	fff50537          	lui	a0,0xfff50
    15d0:	36c000ef          	jal	193c <neorv32_uart_available>
    15d4:	d00504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15d8:	000025b7          	lui	a1,0x2
    15dc:	1ac58593          	addi	a1,a1,428 # 21ac <__neorv32_ram_size+0x1ac>
    15e0:	fff50537          	lui	a0,0xfff50
    15e4:	434000ef          	jal	1a18 <neorv32_uart_puts>
    15e8:	cf5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ec:	fff50537          	lui	a0,0xfff50
    15f0:	34c000ef          	jal	193c <neorv32_uart_available>
    15f4:	ce0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15f8:	000025b7          	lui	a1,0x2
    15fc:	0d458593          	addi	a1,a1,212 # 20d4 <__neorv32_ram_size+0xd4>
    1600:	fff50537          	lui	a0,0xfff50
    1604:	414000ef          	jal	1a18 <neorv32_uart_puts>
    1608:	cd5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    160c:	fff50537          	lui	a0,0xfff50
    1610:	32c000ef          	jal	193c <neorv32_uart_available>
    1614:	cc0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1618:	000025b7          	lui	a1,0x2
    161c:	0c058593          	addi	a1,a1,192 # 20c0 <__neorv32_ram_size+0xc0>
    1620:	fff50537          	lui	a0,0xfff50
    1624:	3f4000ef          	jal	1a18 <neorv32_uart_puts>
    1628:	cb5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    162c:	fff50537          	lui	a0,0xfff50
    1630:	30c000ef          	jal	193c <neorv32_uart_available>
    1634:	ca0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1638:	000025b7          	lui	a1,0x2
    163c:	19858593          	addi	a1,a1,408 # 2198 <__neorv32_ram_size+0x198>
    1640:	fff50537          	lui	a0,0xfff50
    1644:	3d4000ef          	jal	1a18 <neorv32_uart_puts>
    1648:	c95ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    164c:	fff50537          	lui	a0,0xfff50
    1650:	2ec000ef          	jal	193c <neorv32_uart_available>
    1654:	c80504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1658:	000025b7          	lui	a1,0x2
    165c:	18858593          	addi	a1,a1,392 # 2188 <__neorv32_ram_size+0x188>
    1660:	fff50537          	lui	a0,0xfff50
    1664:	3b4000ef          	jal	1a18 <neorv32_uart_puts>
    1668:	c75ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    166c:	fff50537          	lui	a0,0xfff50
    1670:	2cc000ef          	jal	193c <neorv32_uart_available>
    1674:	c60504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1678:	000025b7          	lui	a1,0x2
    167c:	17858593          	addi	a1,a1,376 # 2178 <__neorv32_ram_size+0x178>
    1680:	fff50537          	lui	a0,0xfff50
    1684:	394000ef          	jal	1a18 <neorv32_uart_puts>
    1688:	c55ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    168c:	fff50537          	lui	a0,0xfff50
    1690:	2ac000ef          	jal	193c <neorv32_uart_available>
    1694:	c40504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1698:	000025b7          	lui	a1,0x2
    169c:	16858593          	addi	a1,a1,360 # 2168 <__neorv32_ram_size+0x168>
    16a0:	fff50537          	lui	a0,0xfff50
    16a4:	374000ef          	jal	1a18 <neorv32_uart_puts>
    16a8:	c35ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16ac:	fff50537          	lui	a0,0xfff50
    16b0:	28c000ef          	jal	193c <neorv32_uart_available>
    16b4:	c20504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16b8:	000025b7          	lui	a1,0x2
    16bc:	15858593          	addi	a1,a1,344 # 2158 <__neorv32_ram_size+0x158>
    16c0:	fff50537          	lui	a0,0xfff50
    16c4:	354000ef          	jal	1a18 <neorv32_uart_puts>
    16c8:	c15ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16cc:	fff50537          	lui	a0,0xfff50
    16d0:	26c000ef          	jal	193c <neorv32_uart_available>
    16d4:	c00504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16d8:	000025b7          	lui	a1,0x2
    16dc:	14858593          	addi	a1,a1,328 # 2148 <__neorv32_ram_size+0x148>
    16e0:	fff50537          	lui	a0,0xfff50
    16e4:	334000ef          	jal	1a18 <neorv32_uart_puts>
    16e8:	bf5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16ec:	fff50537          	lui	a0,0xfff50
    16f0:	24c000ef          	jal	193c <neorv32_uart_available>
    16f4:	be0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16f8:	000025b7          	lui	a1,0x2
    16fc:	13858593          	addi	a1,a1,312 # 2138 <__neorv32_ram_size+0x138>
    1700:	fff50537          	lui	a0,0xfff50
    1704:	314000ef          	jal	1a18 <neorv32_uart_puts>
    1708:	bd5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    170c:	fff50537          	lui	a0,0xfff50
    1710:	22c000ef          	jal	193c <neorv32_uart_available>
    1714:	bc0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1718:	000025b7          	lui	a1,0x2
    171c:	12858593          	addi	a1,a1,296 # 2128 <__neorv32_ram_size+0x128>
    1720:	fff50537          	lui	a0,0xfff50
    1724:	2f4000ef          	jal	1a18 <neorv32_uart_puts>
    1728:	bb5ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    172c:	fff50537          	lui	a0,0xfff50
    1730:	20c000ef          	jal	193c <neorv32_uart_available>
    1734:	ba0504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1738:	000025b7          	lui	a1,0x2
    173c:	11458593          	addi	a1,a1,276 # 2114 <__neorv32_ram_size+0x114>
    1740:	fff50537          	lui	a0,0xfff50
    1744:	2d4000ef          	jal	1a18 <neorv32_uart_puts>
    1748:	b95ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    174c:	fff50537          	lui	a0,0xfff50
    1750:	1ec000ef          	jal	193c <neorv32_uart_available>
    1754:	b80504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1758:	000025b7          	lui	a1,0x2
    175c:	10458593          	addi	a1,a1,260 # 2104 <__neorv32_ram_size+0x104>
    1760:	fff50537          	lui	a0,0xfff50
    1764:	2b4000ef          	jal	1a18 <neorv32_uart_puts>
    1768:	b75ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    176c:	fff50537          	lui	a0,0xfff50
    1770:	1cc000ef          	jal	193c <neorv32_uart_available>
    1774:	b60504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1778:	000025b7          	lui	a1,0x2
    177c:	0f458593          	addi	a1,a1,244 # 20f4 <__neorv32_ram_size+0xf4>
    1780:	fff50537          	lui	a0,0xfff50
    1784:	294000ef          	jal	1a18 <neorv32_uart_puts>
    1788:	b55ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    178c:	fff50537          	lui	a0,0xfff50
    1790:	1ac000ef          	jal	193c <neorv32_uart_available>
    1794:	b40504e3          	beqz	a0,12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1798:	000025b7          	lui	a1,0x2
    179c:	07c58593          	addi	a1,a1,124 # 207c <__neorv32_ram_size+0x7c>
    17a0:	fff50537          	lui	a0,0xfff50
    17a4:	274000ef          	jal	1a18 <neorv32_uart_puts>
    17a8:	b35ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    17ac:	03000593          	li	a1,48
    17b0:	fff50537          	lui	a0,0xfff50
    17b4:	250000ef          	jal	1a04 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    17b8:	07800593          	li	a1,120
    17bc:	fff50537          	lui	a0,0xfff50
    17c0:	244000ef          	jal	1a04 <neorv32_uart_putc>
    17c4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    17c8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17cc:	009957b3          	srl	a5,s2,s1
    17d0:	00f7f793          	andi	a5,a5,15
    17d4:	00f107b3          	add	a5,sp,a5
    17d8:	00c7c583          	lbu	a1,12(a5)
    17dc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    17e0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17e4:	220000ef          	jal	1a04 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    17e8:	ff3492e3          	bne	s1,s3,17cc <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    17ec:	00100993          	li	s3,1
    17f0:	af9ff06f          	j	12e8 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    17f4:	000025b7          	lui	a1,0x2
    17f8:	1e858593          	addi	a1,a1,488 # 21e8 <__neorv32_ram_size+0x1e8>
    17fc:	fff50537          	lui	a0,0xfff50
    1800:	218000ef          	jal	1a18 <neorv32_uart_puts>
    1804:	b35ff06f          	j	1338 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1808:	03000593          	li	a1,48
    180c:	fff50537          	lui	a0,0xfff50
    1810:	03512223          	sw	s5,36(sp)
    1814:	1f0000ef          	jal	1a04 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1818:	07800593          	li	a1,120
    181c:	fff50537          	lui	a0,0xfff50
    1820:	1e4000ef          	jal	1a04 <neorv32_uart_putc>
    1824:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1828:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    182c:	009a57b3          	srl	a5,s4,s1
    1830:	00f7f793          	andi	a5,a5,15
    1834:	00f107b3          	add	a5,sp,a5
    1838:	00c7c583          	lbu	a1,12(a5)
    183c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1840:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1844:	1c0000ef          	jal	1a04 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1848:	ff5492e3          	bne	s1,s5,182c <__neorv32_rte_panic_halt+0x41c>
    184c:	02412a83          	lw	s5,36(sp)
    1850:	addff06f          	j	132c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1854:	000025b7          	lui	a1,0x2
    1858:	1e058593          	addi	a1,a1,480 # 21e0 <__neorv32_ram_size+0x1e0>
    185c:	fff50537          	lui	a0,0xfff50
    1860:	1b8000ef          	jal	1a18 <neorv32_uart_puts>
    1864:	a91ff06f          	j	12f4 <__neorv32_rte_panic+0x1c8>
    1868:	000025b7          	lui	a1,0x2
    186c:	20858593          	addi	a1,a1,520 # 2208 <__neorv32_ram_size+0x208>
    1870:	fff50537          	lui	a0,0xfff50
    1874:	1a4000ef          	jal	1a18 <neorv32_uart_puts>
    1878:	b99ff06f          	j	1410 <__neorv32_rte_panic_halt>
    187c:	000025b7          	lui	a1,0x2
    1880:	1f058593          	addi	a1,a1,496 # 21f0 <__neorv32_ram_size+0x1f0>
    1884:	fff50537          	lui	a0,0xfff50
    1888:	190000ef          	jal	1a18 <neorv32_uart_puts>
    188c:	b69ff06f          	j	13f4 <__neorv32_rte_panic+0x2c8>
    1890:	000025b7          	lui	a1,0x2
    1894:	1cc58593          	addi	a1,a1,460 # 21cc <__neorv32_ram_size+0x1cc>
    1898:	fff50537          	lui	a0,0xfff50
    189c:	17c000ef          	jal	1a18 <neorv32_uart_puts>
    18a0:	9c1ff06f          	j	1260 <__neorv32_rte_panic+0x134>
    18a4:	000025b7          	lui	a1,0x2
    18a8:	f7858593          	addi	a1,a1,-136 # 1f78 <__fini_array_end+0xa4>
    18ac:	fff50537          	lui	a0,0xfff50
    18b0:	168000ef          	jal	1a18 <neorv32_uart_puts>
    18b4:	ba9ff06f          	j	145c <__neorv32_rte_panic_halt+0x4c>
    18b8:	000025b7          	lui	a1,0x2
    18bc:	f9458593          	addi	a1,a1,-108 # 1f94 <__fini_array_end+0xc0>
    18c0:	fff50537          	lui	a0,0xfff50
    18c4:	154000ef          	jal	1a18 <neorv32_uart_puts>
    18c8:	a15ff06f          	j	12dc <__neorv32_rte_panic+0x1b0>

000018cc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    18cc:	000027b7          	lui	a5,0x2
    18d0:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x3f0>
    18d4:	30079073          	csrw	mstatus,a5
    18d8:	00000793          	li	a5,0
    18dc:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    18e0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    18e4:	04079063          	bnez	a5,1924 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    18e8:	000015b7          	lui	a1,0x1
    18ec:	80000637          	lui	a2,0x80000
    18f0:	12c58593          	addi	a1,a1,300 # 112c <__neorv32_rte_panic>
    18f4:	0a060613          	addi	a2,a2,160 # 800000a0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    18f8:	00000713          	li	a4,0
    18fc:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1900:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1904:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1908:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    190c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1910:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1914:	00f607b3          	add	a5,a2,a5
    1918:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    191c:	00170713          	addi	a4,a4,1
    1920:	fea710e3          	bne	a4,a0,1900 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1924:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1928:	000017b7          	lui	a5,0x1
    192c:	fe078793          	addi	a5,a5,-32 # fe0 <__neorv32_rte_core>
    1930:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1934:	30579073          	csrw	mtvec,a5
}
    1938:	00008067          	ret

0000193c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    193c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1940:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1944:	02e50463          	beq	a0,a4,196c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1948:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    194c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1950:	00e78463          	beq	a5,a4,1958 <neorv32_uart_available+0x1c>
  }
}
    1954:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1958:	fffe07b7          	lui	a5,0xfffe0
    195c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1960:	020007b7          	lui	a5,0x2000
    1964:	00f57533          	and	a0,a0,a5
}
    1968:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    196c:	fffe07b7          	lui	a5,0xfffe0
    1970:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1974:	000207b7          	lui	a5,0x20
    1978:	00f57533          	and	a0,a0,a5
    197c:	00008067          	ret

00001980 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1980:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1984:	fffe07b7          	lui	a5,0xfffe0
    1988:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    198c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1990:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1994:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1998:	3ff00593          	li	a1,1023
    199c:	00f5ea63          	bltu	a1,a5,19b0 <neorv32_uart_setup+0x30>
    19a0:	0300006f          	j	19d0 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    19a4:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    19a8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    19ac:	00f5fe63          	bgeu	a1,a5,19c8 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    19b0:	ffe68713          	addi	a4,a3,-2
    19b4:	ffd77713          	andi	a4,a4,-3
    19b8:	fe0706e3          	beqz	a4,19a4 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    19bc:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    19c0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    19c4:	fef5e6e3          	bltu	a1,a5,19b0 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    19c8:	00369693          	slli	a3,a3,0x3
    19cc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    19d0:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    19d4:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    19d8:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    19dc:	3ff7f793          	andi	a5,a5,1023
    19e0:	00d66633          	or	a2,a2,a3
    19e4:	00679793          	slli	a5,a5,0x6
    19e8:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    19ec:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    19f0:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    19f4:	00d50463          	beq	a0,a3,19fc <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    19f8:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    19fc:	00e52023          	sw	a4,0(a0)
}
    1a00:	00008067          	ret

00001a04 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a04:	00052783          	lw	a5,0(a0)
    1a08:	00c79713          	slli	a4,a5,0xc
    1a0c:	fe075ce3          	bgez	a4,1a04 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a10:	00b52223          	sw	a1,4(a0)
}
    1a14:	00008067          	ret

00001a18 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1a18:	0005c683          	lbu	a3,0(a1)
    1a1c:	02068863          	beqz	a3,1a4c <neorv32_uart_puts+0x34>
    1a20:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a24:	00d00813          	li	a6,13
    if (c == '\n') {
    1a28:	00a00593          	li	a1,10
    1a2c:	02b68263          	beq	a3,a1,1a50 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a30:	00052783          	lw	a5,0(a0)
    1a34:	00c79713          	slli	a4,a5,0xc
    1a38:	fe075ce3          	bgez	a4,1a30 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a3c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1a40:	00064683          	lbu	a3,0(a2)
    1a44:	00160613          	addi	a2,a2,1
    1a48:	fe0692e3          	bnez	a3,1a2c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1a4c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a50:	00052783          	lw	a5,0(a0)
    1a54:	00c79713          	slli	a4,a5,0xc
    1a58:	fe075ce3          	bgez	a4,1a50 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a5c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a60:	fd1ff06f          	j	1a30 <neorv32_uart_puts+0x18>

00001a64 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1a64:	fa010113          	addi	sp,sp,-96
    1a68:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1a6c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1a70:	00012e23          	sw	zero,28(sp)
    1a74:	02012023          	sw	zero,32(sp)
    1a78:	02012223          	sw	zero,36(sp)
    1a7c:	02012423          	sw	zero,40(sp)
    1a80:	02012623          	sw	zero,44(sp)
    1a84:	02012823          	sw	zero,48(sp)
    1a88:	02012a23          	sw	zero,52(sp)
    1a8c:	02012c23          	sw	zero,56(sp)
    1a90:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1a94:	0a070e63          	beqz	a4,1b50 <neorv32_uart_vprintf+0xec>
    1a98:	05212823          	sw	s2,80(sp)
    1a9c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1aa0:	00002937          	lui	s2,0x2
      switch (c) {
    1aa4:	000029b7          	lui	s3,0x2
    1aa8:	04812c23          	sw	s0,88(sp)
    1aac:	04912a23          	sw	s1,84(sp)
    1ab0:	05412423          	sw	s4,72(sp)
    1ab4:	00060813          	mv	a6,a2
    1ab8:	05512223          	sw	s5,68(sp)
    1abc:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1ac0:	38590913          	addi	s2,s2,901 # 2385 <_ctype_+0x1>
      switch (c) {
    1ac4:	32c98993          	addi	s3,s3,812 # 232c <mixed_a.1+0xb4>
  while ((c = *format++)) {
    1ac8:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1acc:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1ad0:	00a00a13          	li	s4,10
    if (c == '%') {
    1ad4:	0c971063          	bne	a4,s1,1b94 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1ad8:	0015c783          	lbu	a5,1(a1)
    1adc:	00100693          	li	a3,1
    1ae0:	00258a93          	addi	s5,a1,2
    1ae4:	01278733          	add	a4,a5,s2
    1ae8:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1aec:	00377713          	andi	a4,a4,3
    1af0:	0cd70063          	beq	a4,a3,1bb0 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1af4:	02978063          	beq	a5,s1,1b14 <neorv32_uart_vprintf+0xb0>
    1af8:	f9d78713          	addi	a4,a5,-99
    1afc:	01500693          	li	a3,21
    1b00:	04e6ee63          	bltu	a3,a4,1b5c <neorv32_uart_vprintf+0xf8>
    1b04:	00271713          	slli	a4,a4,0x2
    1b08:	01370733          	add	a4,a4,s3
    1b0c:	00072703          	lw	a4,0(a4)
    1b10:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b14:	00042783          	lw	a5,0(s0)
    1b18:	00c79713          	slli	a4,a5,0xc
    1b1c:	fe075ce3          	bgez	a4,1b14 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b20:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1b24:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b28:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1b2c:	0005c703          	lbu	a4,0(a1)
    1b30:	00158613          	addi	a2,a1,1
    1b34:	fa0710e3          	bnez	a4,1ad4 <neorv32_uart_vprintf+0x70>
    1b38:	05812403          	lw	s0,88(sp)
    1b3c:	05412483          	lw	s1,84(sp)
    1b40:	05012903          	lw	s2,80(sp)
    1b44:	04c12983          	lw	s3,76(sp)
    1b48:	04812a03          	lw	s4,72(sp)
    1b4c:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1b50:	05c12083          	lw	ra,92(sp)
    1b54:	06010113          	addi	sp,sp,96
    1b58:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b5c:	00042703          	lw	a4,0(s0)
    1b60:	00c71693          	slli	a3,a4,0xc
    1b64:	fe06dce3          	bgez	a3,1b5c <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b68:	02500713          	li	a4,37
    1b6c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b70:	00042703          	lw	a4,0(s0)
    1b74:	00c71693          	slli	a3,a4,0xc
    1b78:	fe06dce3          	bgez	a3,1b70 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b7c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1b80:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1b84:	0005c703          	lbu	a4,0(a1)
    1b88:	00158613          	addi	a2,a1,1
    1b8c:	fa0706e3          	beqz	a4,1b38 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1b90:	f49704e3          	beq	a4,s1,1ad8 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1b94:	25470263          	beq	a4,s4,1dd8 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b98:	00042783          	lw	a5,0(s0)
    1b9c:	00c79693          	slli	a3,a5,0xc
    1ba0:	fe06dce3          	bgez	a3,1b98 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ba4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1ba8:	00060593          	mv	a1,a2
    1bac:	fd9ff06f          	j	1b84 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1bb0:	02078793          	addi	a5,a5,32
      switch (c) {
    1bb4:	0ff7f793          	zext.b	a5,a5
    1bb8:	f3dff06f          	j	1af4 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1bbc:	00082583          	lw	a1,0(a6)
    1bc0:	00480893          	addi	a7,a6,4
    1bc4:	01000613          	li	a2,16
    1bc8:	01c10513          	addi	a0,sp,28
    1bcc:	01112623          	sw	a7,12(sp)
    1bd0:	b44ff0ef          	jal	f14 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1bd4:	01c10513          	addi	a0,sp,28
    1bd8:	270000ef          	jal	1e48 <strlen>
          while (i--) { // add leading zeros
    1bdc:	00800793          	li	a5,8
    1be0:	00c12883          	lw	a7,12(sp)
    1be4:	02f50663          	beq	a0,a5,1c10 <neorv32_uart_vprintf+0x1ac>
    1be8:	00700693          	li	a3,7
    1bec:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bf0:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1bf4:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bf8:	00042783          	lw	a5,0(s0)
    1bfc:	00c79713          	slli	a4,a5,0xc
    1c00:	fe075ce3          	bgez	a4,1bf8 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c04:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1c08:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1c0c:	fec696e3          	bne	a3,a2,1bf8 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1c10:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1c14:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1c18:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1c1c:	f60684e3          	beqz	a3,1b84 <neorv32_uart_vprintf+0x120>
    1c20:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1c24:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c28:	00d00513          	li	a0,13
    if (c == '\n') {
    1c2c:	02b68663          	beq	a3,a1,1c58 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c30:	00042783          	lw	a5,0(s0)
    1c34:	00c79713          	slli	a4,a5,0xc
    1c38:	fe075ce3          	bgez	a4,1c30 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1c3c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c40:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c44:	fff64683          	lbu	a3,-1(a2)
    1c48:	fe0692e3          	bnez	a3,1c2c <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1c4c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1c50:	000a8593          	mv	a1,s5
    1c54:	f31ff06f          	j	1b84 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c58:	00042783          	lw	a5,0(s0)
    1c5c:	00c79713          	slli	a4,a5,0xc
    1c60:	fe075ce3          	bgez	a4,1c58 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c64:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c68:	fc9ff06f          	j	1c30 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1c6c:	00082583          	lw	a1,0(a6)
    1c70:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1c74:	1605ce63          	bltz	a1,1df0 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1c78:	00a00613          	li	a2,10
    1c7c:	01c10513          	addi	a0,sp,28
    1c80:	01112623          	sw	a7,12(sp)
    1c84:	a90ff0ef          	jal	f14 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1c88:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1c8c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1c90:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1c94:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c98:	ee0686e3          	beqz	a3,1b84 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1c9c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1ca0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ca4:	00d00513          	li	a0,13
    if (c == '\n') {
    1ca8:	02b68263          	beq	a3,a1,1ccc <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cac:	00042783          	lw	a5,0(s0)
    1cb0:	00c79713          	slli	a4,a5,0xc
    1cb4:	fe075ce3          	bgez	a4,1cac <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1cb8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cbc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1cc0:	fff64683          	lbu	a3,-1(a2)
    1cc4:	f80684e3          	beqz	a3,1c4c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1cc8:	feb692e3          	bne	a3,a1,1cac <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ccc:	00042783          	lw	a5,0(s0)
    1cd0:	00c79713          	slli	a4,a5,0xc
    1cd4:	fe075ce3          	bgez	a4,1ccc <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cd8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cdc:	fd1ff06f          	j	1cac <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1ce0:	00082683          	lw	a3,0(a6)
    1ce4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ce8:	00042783          	lw	a5,0(s0)
    1cec:	00c79713          	slli	a4,a5,0xc
    1cf0:	fe075ce3          	bgez	a4,1ce8 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cf4:	0ff6f793          	zext.b	a5,a3
    1cf8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1cfc:	000a8593          	mv	a1,s5
          break;
    1d00:	e85ff06f          	j	1b84 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1d04:	00082583          	lw	a1,0(a6)
    1d08:	00480893          	addi	a7,a6,4
    1d0c:	00a00613          	li	a2,10
    1d10:	01c10513          	addi	a0,sp,28
    1d14:	01112623          	sw	a7,12(sp)
    1d18:	9fcff0ef          	jal	f14 <neorv32_aux_itoa>
    1d1c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1d20:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1d24:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1d28:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1d2c:	e4068ce3          	beqz	a3,1b84 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1d30:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1d34:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d38:	00d00513          	li	a0,13
    if (c == '\n') {
    1d3c:	02b68263          	beq	a3,a1,1d60 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d40:	00042783          	lw	a5,0(s0)
    1d44:	00c79713          	slli	a4,a5,0xc
    1d48:	fe075ce3          	bgez	a4,1d40 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1d4c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d50:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1d54:	fff64683          	lbu	a3,-1(a2)
    1d58:	ee068ae3          	beqz	a3,1c4c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1d5c:	feb692e3          	bne	a3,a1,1d40 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d60:	00042783          	lw	a5,0(s0)
    1d64:	00c79713          	slli	a4,a5,0xc
    1d68:	fe075ce3          	bgez	a4,1d60 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d6c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d70:	fd1ff06f          	j	1d40 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1d74:	00082783          	lw	a5,0(a6)
    1d78:	00480513          	addi	a0,a6,4
    1d7c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1d80:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1d84:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1d88:	de068ee3          	beqz	a3,1b84 <neorv32_uart_vprintf+0x120>
    1d8c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1d90:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d94:	00d00813          	li	a6,13
    if (c == '\n') {
    1d98:	02b68663          	beq	a3,a1,1dc4 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d9c:	00042783          	lw	a5,0(s0)
    1da0:	00c79713          	slli	a4,a5,0xc
    1da4:	fe075ce3          	bgez	a4,1d9c <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1da8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1dac:	00064683          	lbu	a3,0(a2)
    1db0:	00160613          	addi	a2,a2,1
    1db4:	fe0692e3          	bnez	a3,1d98 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1db8:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1dbc:	000a8593          	mv	a1,s5
    1dc0:	dc5ff06f          	j	1b84 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dc4:	00042783          	lw	a5,0(s0)
    1dc8:	00c79713          	slli	a4,a5,0xc
    1dcc:	fe075ce3          	bgez	a4,1dc4 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dd0:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dd4:	fc9ff06f          	j	1d9c <neorv32_uart_vprintf+0x338>
    1dd8:	00042783          	lw	a5,0(s0)
    1ddc:	00c79693          	slli	a3,a5,0xc
    1de0:	fe06dce3          	bgez	a3,1dd8 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1de4:	00d00793          	li	a5,13
    1de8:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dec:	dadff06f          	j	1b98 <neorv32_uart_vprintf+0x134>
            n = -n;
    1df0:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1df4:	00042783          	lw	a5,0(s0)
    1df8:	00c79713          	slli	a4,a5,0xc
    1dfc:	fe075ce3          	bgez	a4,1df4 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e00:	02d00793          	li	a5,45
    1e04:	00f42223          	sw	a5,4(s0)
    1e08:	e71ff06f          	j	1c78 <neorv32_uart_vprintf+0x214>

00001e0c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1e0c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1e10:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1e14:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1e18:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1e1c:	00112e23          	sw	ra,28(sp)
    1e20:	02d12623          	sw	a3,44(sp)
    1e24:	02e12823          	sw	a4,48(sp)
    1e28:	02f12a23          	sw	a5,52(sp)
    1e2c:	03012c23          	sw	a6,56(sp)
    1e30:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1e34:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1e38:	c2dff0ef          	jal	1a64 <neorv32_uart_vprintf>
  va_end(args);
}
    1e3c:	01c12083          	lw	ra,28(sp)
    1e40:	04010113          	addi	sp,sp,64
    1e44:	00008067          	ret

00001e48 <strlen>:
    1e48:	00357793          	andi	a5,a0,3
    1e4c:	00050713          	mv	a4,a0
    1e50:	04079c63          	bnez	a5,1ea8 <strlen+0x60>
    1e54:	7f7f86b7          	lui	a3,0x7f7f8
    1e58:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    1e5c:	fff00593          	li	a1,-1
    1e60:	00072603          	lw	a2,0(a4)
    1e64:	00470713          	addi	a4,a4,4
    1e68:	00d677b3          	and	a5,a2,a3
    1e6c:	00d787b3          	add	a5,a5,a3
    1e70:	00c7e7b3          	or	a5,a5,a2
    1e74:	00d7e7b3          	or	a5,a5,a3
    1e78:	feb784e3          	beq	a5,a1,1e60 <strlen+0x18>
    1e7c:	ffc74683          	lbu	a3,-4(a4)
    1e80:	40a707b3          	sub	a5,a4,a0
    1e84:	04068463          	beqz	a3,1ecc <strlen+0x84>
    1e88:	ffd74683          	lbu	a3,-3(a4)
    1e8c:	02068c63          	beqz	a3,1ec4 <strlen+0x7c>
    1e90:	ffe74503          	lbu	a0,-2(a4)
    1e94:	00a03533          	snez	a0,a0
    1e98:	00f50533          	add	a0,a0,a5
    1e9c:	ffe50513          	addi	a0,a0,-2
    1ea0:	00008067          	ret
    1ea4:	fa0688e3          	beqz	a3,1e54 <strlen+0xc>
    1ea8:	00074783          	lbu	a5,0(a4)
    1eac:	00170713          	addi	a4,a4,1
    1eb0:	00377693          	andi	a3,a4,3
    1eb4:	fe0798e3          	bnez	a5,1ea4 <strlen+0x5c>
    1eb8:	40a70733          	sub	a4,a4,a0
    1ebc:	fff70513          	addi	a0,a4,-1
    1ec0:	00008067          	ret
    1ec4:	ffd78513          	addi	a0,a5,-3
    1ec8:	00008067          	ret
    1ecc:	ffc78513          	addi	a0,a5,-4
    1ed0:	00008067          	ret
