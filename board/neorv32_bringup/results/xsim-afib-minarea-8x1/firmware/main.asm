
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <main+0x86c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	37838393          	addi	t2,t2,888 # 33ac <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <q_shift>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <q_shift>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <q_shift>
      54:	80004597          	auipc	a1,0x80004
      58:	ce458593          	addi	a1,a1,-796 # 80003d38 <__crt0_bss_end>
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
      e0:	00872103          	lw	sp,8(a4) # fff44008 <__crt0_stack_top+0x7ff34008>
      e4:	00c72603          	lw	a2,12(a4)
      e8:	fff40737          	lui	a4,0xfff40
      ec:	00072223          	sw	zero,4(a4) # fff40004 <__crt0_stack_top+0x7ff30004>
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
     120:	00003417          	auipc	s0,0x3
     124:	ce440413          	addi	s0,s0,-796 # 2e04 <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	cdc48493          	addi	s1,s1,-804 # 2e04 <__fini_array_end>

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
     144:	00001617          	auipc	a2,0x1
     148:	e5060613          	addi	a2,a2,-432 # f94 <main>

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
     180:	00003417          	auipc	s0,0x3
     184:	c8440413          	addi	s0,s0,-892 # 2e04 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00003497          	auipc	s1,0x3
     18c:	c7c48493          	addi	s1,s1,-900 # 2e04 <__fini_array_end>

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

000001c0 <copy_words>:
}

#ifndef AFIB_HOST_CHECK
static __attribute__((noinline, noclone)) void copy_words(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i)
     1c0:	02060063          	beqz	a2,1e0 <copy_words+0x20>
     1c4:	00261613          	slli	a2,a2,0x2
     1c8:	00c58633          	add	a2,a1,a2
        dst[i] = src[i];
     1cc:	0005a783          	lw	a5,0(a1)
    for (uint32_t i = 0; i < words; ++i)
     1d0:	00458593          	addi	a1,a1,4
     1d4:	00450513          	addi	a0,a0,4
        dst[i] = src[i];
     1d8:	fef52e23          	sw	a5,-4(a0)
    for (uint32_t i = 0; i < words; ++i)
     1dc:	fec598e3          	bne	a1,a2,1cc <copy_words+0xc>
}
     1e0:	00008067          	ret

000001e4 <conv1d_sw.constprop.0>:
    const uint32_t shift = q_shift[ch];
     1e4:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) void conv1d_sw(
     1e8:	f3010113          	addi	sp,sp,-208
    const uint32_t shift = q_shift[ch];
     1ec:	00078793          	mv	a5,a5
static __attribute__((noinline)) void conv1d_sw(
     1f0:	0b912423          	sw	s9,168(sp)
    const uint32_t shift = q_shift[ch];
     1f4:	0007ac83          	lw	s9,0(a5) # 80000000 <q_shift>
static __attribute__((noinline)) void conv1d_sw(
     1f8:	0ba12223          	sw	s10,164(sp)
    const int32_t corrected = raw + q_bias[ch];
     1fc:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
    const uint32_t shift = q_shift[ch];
     200:	0047ad03          	lw	s10,4(a5)
    const int32_t corrected = raw + q_bias[ch];
     204:	0006a603          	lw	a2,0(a3)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     208:	00100793          	li	a5,1
    const int32_t corrected = raw + q_bias[ch];
     20c:	0046a683          	lw	a3,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     210:	80000737          	lui	a4,0x80000
     214:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
static __attribute__((noinline)) void conv1d_sw(
     218:	0b512c23          	sw	s5,184(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     21c:	01979ab3          	sll	s5,a5,s9
static __attribute__((noinline)) void conv1d_sw(
     220:	0d312023          	sw	s3,192(sp)
     224:	0b412e23          	sw	s4,188(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     228:	00072983          	lw	s3,0(a4)
     22c:	00472a03          	lw	s4,4(a4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     230:	01a797b3          	sll	a5,a5,s10
     234:	80001737          	lui	a4,0x80001
     238:	fffa8a93          	addi	s5,s5,-1
    const int32_t corrected = raw + q_bias[ch];
     23c:	00d12823          	sw	a3,16(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     240:	fff78393          	addi	t2,a5,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     244:	001ade93          	srli	t4,s5,0x1
     248:	c2c70793          	addi	a5,a4,-980 # 80000c2c <buf_skip>
     24c:	80003e37          	lui	t3,0x80003
     250:	80003337          	lui	t1,0x80003
     254:	800038b7          	lui	a7,0x80003
     258:	80003837          	lui	a6,0x80003
     25c:	80003537          	lui	a0,0x80003
     260:	800005b7          	lui	a1,0x80000
     264:	800006b7          	lui	a3,0x80000
     268:	06f12823          	sw	a5,112(sp)
     26c:	01d12623          	sw	t4,12(sp)
     270:	c3880813          	addi	a6,a6,-968 # 80002c38 <buf0+0x4>
     274:	0013de93          	srli	t4,t2,0x1
     278:	02658593          	addi	a1,a1,38 # 80000026 <w_buf+0x2>
     27c:	80000737          	lui	a4,0x80000
     280:	800007b7          	lui	a5,0x80000
     284:	c35e0e13          	addi	t3,t3,-971 # 80002c35 <buf0+0x1>
     288:	c3630313          	addi	t1,t1,-970 # 80002c36 <buf0+0x2>
     28c:	c3788893          	addi	a7,a7,-969 # 80002c37 <buf0+0x3>
     290:	c3950513          	addi	a0,a0,-967 # 80002c39 <buf0+0x5>
     294:	02868693          	addi	a3,a3,40 # 80000028 <w_buf+0x4>
static __attribute__((noinline)) void conv1d_sw(
     298:	0c812623          	sw	s0,204(sp)
     29c:	0c912423          	sw	s1,200(sp)
     2a0:	0d212223          	sw	s2,196(sp)
     2a4:	0b612a23          	sw	s6,180(sp)
     2a8:	0b712823          	sw	s7,176(sp)
     2ac:	0b812623          	sw	s8,172(sp)
     2b0:	0bb12023          	sw	s11,160(sp)
    const int32_t corrected = raw + q_bias[ch];
     2b4:	00c12423          	sw	a2,8(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2b8:	01d12a23          	sw	t4,20(sp)
     2bc:	80000637          	lui	a2,0x80000
     2c0:	03012223          	sw	a6,36(sp)
     2c4:	02b12823          	sw	a1,48(sp)
     2c8:	02c78793          	addi	a5,a5,44 # 8000002c <w_buf+0x8>
     2cc:	01c12c23          	sw	t3,24(sp)
     2d0:	00612e23          	sw	t1,28(sp)
     2d4:	03112023          	sw	a7,32(sp)
     2d8:	02a12423          	sw	a0,40(sp)
     2dc:	02d12c23          	sw	a3,56(sp)
     2e0:	02a70713          	addi	a4,a4,42 # 8000002a <w_buf+0x6>
     2e4:	07012e83          	lw	t4,112(sp)
     2e8:	80000f37          	lui	t5,0x80000
     2ec:	04e12023          	sw	a4,64(sp)
     2f0:	04f12423          	sw	a5,72(sp)
     2f4:	02e60793          	addi	a5,a2,46 # 8000002e <w_buf+0xa>
     2f8:	80000fb7          	lui	t6,0x80000
     2fc:	04f12823          	sw	a5,80(sp)
     300:	030f0793          	addi	a5,t5,48 # 80000030 <w_buf+0xc>
     304:	80000437          	lui	s0,0x80000
     308:	04f12c23          	sw	a5,88(sp)
     30c:	032f8793          	addi	a5,t6,50 # 80000032 <w_buf+0xe>
     310:	800004b7          	lui	s1,0x80000
     314:	06f12023          	sw	a5,96(sp)
     318:	03440793          	addi	a5,s0,52 # 80000034 <w_buf+0x10>
     31c:	80000937          	lui	s2,0x80000
     320:	06f12423          	sw	a5,104(sp)
     324:	02548793          	addi	a5,s1,37 # 80000025 <w_buf+0x1>
     328:	80000db7          	lui	s11,0x80000
     32c:	02f12623          	sw	a5,44(sp)
     330:	02790793          	addi	a5,s2,39 # 80000027 <w_buf+0x3>
     334:	02f12a23          	sw	a5,52(sp)
     338:	029d8793          	addi	a5,s11,41 # 80000029 <w_buf+0x5>
     33c:	02f12e23          	sw	a5,60(sp)
     340:	800007b7          	lui	a5,0x80000
     344:	02b78793          	addi	a5,a5,43 # 8000002b <w_buf+0x7>
     348:	04f12223          	sw	a5,68(sp)
     34c:	800007b7          	lui	a5,0x80000
     350:	02d78793          	addi	a5,a5,45 # 8000002d <w_buf+0x9>
     354:	04f12623          	sw	a5,76(sp)
     358:	800007b7          	lui	a5,0x80000
     35c:	02f78793          	addi	a5,a5,47 # 8000002f <w_buf+0xb>
     360:	04f12a23          	sw	a5,84(sp)
     364:	800007b7          	lui	a5,0x80000
     368:	03178793          	addi	a5,a5,49 # 80000031 <w_buf+0xd>
     36c:	04f12e23          	sw	a5,92(sp)
     370:	800007b7          	lui	a5,0x80000
     374:	03378793          	addi	a5,a5,51 # 80000033 <w_buf+0xf>
     378:	06f12223          	sw	a5,100(sp)
     37c:	800007b7          	lui	a5,0x80000
     380:	03578793          	addi	a5,a5,53 # 80000035 <w_buf+0x11>
     384:	06f12623          	sw	a5,108(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     388:	800007b7          	lui	a5,0x80000
     38c:	03678793          	addi	a5,a5,54 # 80000036 <w_buf+0x12>
     390:	06f12a23          	sw	a5,116(sp)
     394:	800007b7          	lui	a5,0x80000
     398:	03778793          	addi	a5,a5,55 # 80000037 <w_buf+0x13>
     39c:	06f12c23          	sw	a5,120(sp)
     3a0:	800007b7          	lui	a5,0x80000
     3a4:	03878793          	addi	a5,a5,56 # 80000038 <w_buf+0x14>
     3a8:	06f12e23          	sw	a5,124(sp)
     3ac:	800007b7          	lui	a5,0x80000
     3b0:	03978793          	addi	a5,a5,57 # 80000039 <w_buf+0x15>
     3b4:	08f12023          	sw	a5,128(sp)
     3b8:	800007b7          	lui	a5,0x80000
     3bc:	03a78793          	addi	a5,a5,58 # 8000003a <w_buf+0x16>
     3c0:	08f12223          	sw	a5,132(sp)
     3c4:	800007b7          	lui	a5,0x80000
     3c8:	03b78793          	addi	a5,a5,59 # 8000003b <w_buf+0x17>
     3cc:	08f12423          	sw	a5,136(sp)
     3d0:	800007b7          	lui	a5,0x80000
     3d4:	03c78793          	addi	a5,a5,60 # 8000003c <w_buf+0x18>
     3d8:	08f12623          	sw	a5,140(sp)
     3dc:	800007b7          	lui	a5,0x80000
     3e0:	03d78793          	addi	a5,a5,61 # 8000003d <w_buf+0x19>
     3e4:	08f12823          	sw	a5,144(sp)
     3e8:	800007b7          	lui	a5,0x80000
     3ec:	03e78793          	addi	a5,a5,62 # 8000003e <w_buf+0x1a>
     3f0:	08f12a23          	sw	a5,148(sp)
     3f4:	800007b7          	lui	a5,0x80000
     3f8:	03f78793          	addi	a5,a5,63 # 8000003f <w_buf+0x1b>
     3fc:	08f12c23          	sw	a5,152(sp)
     400:	800007b7          	lui	a5,0x80000
     404:	800032b7          	lui	t0,0x80003
     408:	80003b37          	lui	s6,0x80003
     40c:	80003bb7          	lui	s7,0x80003
     410:	80003c37          	lui	s8,0x80003
     414:	800005b7          	lui	a1,0x80000
     418:	04078793          	addi	a5,a5,64 # 80000040 <w_buf+0x1c>
     41c:	c3428293          	addi	t0,t0,-972 # 80002c34 <buf0>
     420:	c3ab0b13          	addi	s6,s6,-966 # 80002c3a <buf0+0x6>
     424:	c3bb8b93          	addi	s7,s7,-965 # 80002c3b <buf0+0x7>
     428:	c3cc0c13          	addi	s8,s8,-964 # 80002c3c <buf0+0x8>
     42c:	02458813          	addi	a6,a1,36 # 80000024 <w_buf>
     430:	08f12e23          	sw	a5,156(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     434:	ff900613          	li	a2,-7
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     438:	41f65793          	srai	a5,a2,0x1f
     43c:	40c008b3          	neg	a7,a2
     440:	00f8f8b3          	and	a7,a7,a5
                const int32_t a = in_ptr[ic];
     444:	01160333          	add	t1,a2,a7
     448:	006285b3          	add	a1,t0,t1
     44c:	00058f83          	lb	t6,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     450:	03812583          	lw	a1,56(sp)
            const int8_t *w_ptr = w + tap * c_in * c_out;
     454:	00189793          	slli	a5,a7,0x1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     458:	03012703          	lw	a4,48(sp)
     45c:	00f585b3          	add	a1,a1,a5
     460:	00058f03          	lb	t5,0(a1)
                const int32_t a = in_ptr[ic];
     464:	02012583          	lw	a1,32(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     468:	00f70533          	add	a0,a4,a5
                const int32_t a = in_ptr[ic];
     46c:	01812703          	lw	a4,24(sp)
     470:	00658e33          	add	t3,a1,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     474:	04012583          	lw	a1,64(sp)
                const int32_t a = in_ptr[ic];
     478:	000e0903          	lb	s2,0(t3)
     47c:	006706b3          	add	a3,a4,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     480:	00f585b3          	add	a1,a1,a5
     484:	00058e03          	lb	t3,0(a1)
                const int32_t a = in_ptr[ic];
     488:	02412583          	lw	a1,36(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     48c:	00f80733          	add	a4,a6,a5
     490:	00070d83          	lb	s11,0(a4)
                const int32_t a = in_ptr[ic];
     494:	00658433          	add	s0,a1,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     498:	04812583          	lw	a1,72(sp)
                const int32_t a = in_ptr[ic];
     49c:	00040483          	lb	s1,0(s0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4a0:	03fd8db3          	mul	s11,s11,t6
     4a4:	00f585b3          	add	a1,a1,a5
     4a8:	00058403          	lb	s0,0(a1)
     4ac:	02c12583          	lw	a1,44(sp)
                const int32_t a = in_ptr[ic];
     4b0:	01c12703          	lw	a4,28(sp)
     4b4:	00068683          	lb	a3,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4b8:	00f585b3          	add	a1,a1,a5
     4bc:	00058583          	lb	a1,0(a1)
     4c0:	00050503          	lb	a0,0(a0)
                const int32_t a = in_ptr[ic];
     4c4:	00670733          	add	a4,a4,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4c8:	03f585b3          	mul	a1,a1,t6
     4cc:	03412f83          	lw	t6,52(sp)
                const int32_t a = in_ptr[ic];
     4d0:	00070703          	lb	a4,0(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4d4:	00ff8fb3          	add	t6,t6,a5
     4d8:	000f8f83          	lb	t6,0(t6)
     4dc:	02d50533          	mul	a0,a0,a3
     4e0:	02df8fb3          	mul	t6,t6,a3
     4e4:	03c12683          	lw	a3,60(sp)
     4e8:	01b50533          	add	a0,a0,s11
     4ec:	00f686b3          	add	a3,a3,a5
     4f0:	00068683          	lb	a3,0(a3)
                const int32_t a = in_ptr[ic];
     4f4:	02812d83          	lw	s11,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4f8:	02ef0f33          	mul	t5,t5,a4
                const int32_t a = in_ptr[ic];
     4fc:	006d8db3          	add	s11,s11,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     500:	01f585b3          	add	a1,a1,t6
     504:	04412f83          	lw	t6,68(sp)
                const int32_t a = in_ptr[ic];
     508:	000d8d83          	lb	s11,0(s11)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     50c:	02e686b3          	mul	a3,a3,a4
     510:	04c12703          	lw	a4,76(sp)
     514:	00ff8fb3          	add	t6,t6,a5
     518:	01e50533          	add	a0,a0,t5
     51c:	05012f03          	lw	t5,80(sp)
     520:	000f8f83          	lb	t6,0(t6)
     524:	00f70733          	add	a4,a4,a5
     528:	00070703          	lb	a4,0(a4)
     52c:	00ff0f33          	add	t5,t5,a5
     530:	000f0f03          	lb	t5,0(t5)
     534:	032e0e33          	mul	t3,t3,s2
     538:	00d585b3          	add	a1,a1,a3
     53c:	05412683          	lw	a3,84(sp)
     540:	00f686b3          	add	a3,a3,a5
     544:	00068683          	lb	a3,0(a3)
     548:	032f8fb3          	mul	t6,t6,s2
                const int32_t a = in_ptr[ic];
     54c:	006b0933          	add	s2,s6,t1
     550:	00090903          	lb	s2,0(s2)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     554:	01c50533          	add	a0,a0,t3
     558:	05812e03          	lw	t3,88(sp)
     55c:	02940433          	mul	s0,s0,s1
     560:	00fe0e33          	add	t3,t3,a5
     564:	000e0e03          	lb	t3,0(t3)
     568:	01f585b3          	add	a1,a1,t6
     56c:	05c12f83          	lw	t6,92(sp)
     570:	02970733          	mul	a4,a4,s1
                const int32_t a = in_ptr[ic];
     574:	006b84b3          	add	s1,s7,t1
     578:	006c0333          	add	t1,s8,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     57c:	00850533          	add	a0,a0,s0
                const int32_t a = in_ptr[ic];
     580:	00030403          	lb	s0,0(t1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     584:	06012303          	lw	t1,96(sp)
     588:	00ff8fb3          	add	t6,t6,a5
     58c:	03bf0f33          	mul	t5,t5,s11
     590:	000f8f83          	lb	t6,0(t6)
     594:	00f30333          	add	t1,t1,a5
     598:	00e585b3          	add	a1,a1,a4
     59c:	06412703          	lw	a4,100(sp)
                const int32_t a = in_ptr[ic];
     5a0:	00048483          	lb	s1,0(s1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5a4:	00030303          	lb	t1,0(t1)
     5a8:	03b68db3          	mul	s11,a3,s11
     5ac:	06812683          	lw	a3,104(sp)
     5b0:	00f70733          	add	a4,a4,a5
     5b4:	01e50f33          	add	t5,a0,t5
     5b8:	06c12503          	lw	a0,108(sp)
     5bc:	00070703          	lb	a4,0(a4)
     5c0:	00f686b3          	add	a3,a3,a5
     5c4:	00f50533          	add	a0,a0,a5
     5c8:	00068683          	lb	a3,0(a3)
     5cc:	00050503          	lb	a0,0(a0)
     5d0:	032e0e33          	mul	t3,t3,s2
     5d4:	01b58db3          	add	s11,a1,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5d8:	00988593          	addi	a1,a7,9
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5dc:	032f8fb3          	mul	t6,t6,s2
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5e0:	01000913          	li	s2,16
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5e4:	01cf0e33          	add	t3,t5,t3
     5e8:	02930333          	mul	t1,t1,s1
     5ec:	01fd8db3          	add	s11,s11,t6
     5f0:	02970733          	mul	a4,a4,s1
     5f4:	006e0333          	add	t1,t3,t1
     5f8:	028686b3          	mul	a3,a3,s0
     5fc:	00ed8733          	add	a4,s11,a4
     600:	02850533          	mul	a0,a0,s0
     604:	00d306b3          	add	a3,t1,a3
     608:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     60c:	19258a63          	beq	a1,s2,7a0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     610:	07412503          	lw	a0,116(sp)
                const int32_t a = in_ptr[ic];
     614:	00b605b3          	add	a1,a2,a1
     618:	00b285b3          	add	a1,t0,a1
     61c:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     620:	00a785b3          	add	a1,a5,a0
     624:	00058303          	lb	t1,0(a1)
     628:	07812583          	lw	a1,120(sp)
     62c:	03c30333          	mul	t1,t1,t3
     630:	00b785b3          	add	a1,a5,a1
     634:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     638:	00a88593          	addi	a1,a7,10
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     63c:	03c50533          	mul	a0,a0,t3
     640:	006686b3          	add	a3,a3,t1
     644:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     648:	15258c63          	beq	a1,s2,7a0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     64c:	07c12503          	lw	a0,124(sp)
                const int32_t a = in_ptr[ic];
     650:	00b605b3          	add	a1,a2,a1
     654:	00b285b3          	add	a1,t0,a1
     658:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     65c:	00a785b3          	add	a1,a5,a0
     660:	00058303          	lb	t1,0(a1)
     664:	08012583          	lw	a1,128(sp)
     668:	03c30333          	mul	t1,t1,t3
     66c:	00b785b3          	add	a1,a5,a1
     670:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     674:	00b88593          	addi	a1,a7,11
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     678:	03c50533          	mul	a0,a0,t3
     67c:	006686b3          	add	a3,a3,t1
     680:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     684:	11258e63          	beq	a1,s2,7a0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     688:	08412503          	lw	a0,132(sp)
                const int32_t a = in_ptr[ic];
     68c:	00b605b3          	add	a1,a2,a1
     690:	00b285b3          	add	a1,t0,a1
     694:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     698:	00a785b3          	add	a1,a5,a0
     69c:	00058303          	lb	t1,0(a1)
     6a0:	08812583          	lw	a1,136(sp)
     6a4:	03c30333          	mul	t1,t1,t3
     6a8:	00b785b3          	add	a1,a5,a1
     6ac:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6b0:	00c88593          	addi	a1,a7,12
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6b4:	03c50533          	mul	a0,a0,t3
     6b8:	006686b3          	add	a3,a3,t1
     6bc:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6c0:	0f258063          	beq	a1,s2,7a0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6c4:	08c12503          	lw	a0,140(sp)
                const int32_t a = in_ptr[ic];
     6c8:	00b605b3          	add	a1,a2,a1
     6cc:	00b285b3          	add	a1,t0,a1
     6d0:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6d4:	00a785b3          	add	a1,a5,a0
     6d8:	00058303          	lb	t1,0(a1)
     6dc:	09012583          	lw	a1,144(sp)
     6e0:	03c30333          	mul	t1,t1,t3
     6e4:	00b785b3          	add	a1,a5,a1
     6e8:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6ec:	00d88593          	addi	a1,a7,13
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6f0:	03c50533          	mul	a0,a0,t3
     6f4:	006686b3          	add	a3,a3,t1
     6f8:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6fc:	0b258263          	beq	a1,s2,7a0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     700:	09412503          	lw	a0,148(sp)
                const int32_t a = in_ptr[ic];
     704:	00b605b3          	add	a1,a2,a1
     708:	00b285b3          	add	a1,t0,a1
     70c:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     710:	00a785b3          	add	a1,a5,a0
     714:	00058303          	lb	t1,0(a1)
     718:	09812583          	lw	a1,152(sp)
     71c:	03c30333          	mul	t1,t1,t3
     720:	00b785b3          	add	a1,a5,a1
     724:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     728:	00e88593          	addi	a1,a7,14
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     72c:	03c50533          	mul	a0,a0,t3
     730:	006686b3          	add	a3,a3,t1
     734:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     738:	07258463          	beq	a1,s2,7a0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     73c:	09c12303          	lw	t1,156(sp)
     740:	80000537          	lui	a0,0x80000
                const int32_t a = in_ptr[ic];
     744:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     748:	04150513          	addi	a0,a0,65 # 80000041 <w_buf+0x1d>
                const int32_t a = in_ptr[ic];
     74c:	00b285b3          	add	a1,t0,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     750:	00a78533          	add	a0,a5,a0
     754:	006787b3          	add	a5,a5,t1
     758:	00078783          	lb	a5,0(a5)
                const int32_t a = in_ptr[ic];
     75c:	00058303          	lb	t1,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     760:	00050583          	lb	a1,0(a0)
     764:	026787b3          	mul	a5,a5,t1
     768:	026585b3          	mul	a1,a1,t1
     76c:	00f686b3          	add	a3,a3,a5
     770:	00b70733          	add	a4,a4,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     774:	02089663          	bnez	a7,7a0 <conv1d_sw.constprop.0+0x5bc>
                const int32_t a = in_ptr[ic];
     778:	800037b7          	lui	a5,0x80003
     77c:	c4378793          	addi	a5,a5,-957 # 80002c43 <buf0+0xf>
     780:	00c787b3          	add	a5,a5,a2
     784:	00078503          	lb	a0,0(a5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     788:	01e80583          	lb	a1,30(a6)
     78c:	01f80783          	lb	a5,31(a6)
     790:	02a585b3          	mul	a1,a1,a0
     794:	02a787b3          	mul	a5,a5,a0
     798:	00b686b3          	add	a3,a3,a1
     79c:	00f70733          	add	a4,a4,a5
    const int32_t corrected = raw + q_bias[ch];
     7a0:	00812783          	lw	a5,8(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     7a4:	400008b7          	lui	a7,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     7a8:	00000513          	li	a0,0
    const int32_t corrected = raw + q_bias[ch];
     7ac:	00d787b3          	add	a5,a5,a3
    const int64_t product = (int64_t)corrected * q_mult[ch];
     7b0:	033785b3          	mul	a1,a5,s3
     7b4:	033796b3          	mulh	a3,a5,s3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     7b8:	011587b3          	add	a5,a1,a7
     7bc:	00b7b5b3          	sltu	a1,a5,a1
     7c0:	01f7d793          	srli	a5,a5,0x1f
     7c4:	00d586b3          	add	a3,a1,a3
     7c8:	00169693          	slli	a3,a3,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     7cc:	00c12583          	lw	a1,12(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     7d0:	00f687b3          	add	a5,a3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     7d4:	01f7d693          	srli	a3,a5,0x1f
     7d8:	00b686b3          	add	a3,a3,a1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     7dc:	00faf5b3          	and	a1,s5,a5
     7e0:	00b6b6b3          	sltu	a3,a3,a1
     7e4:	4197d7b3          	sra	a5,a5,s9
     7e8:	00f687b3          	add	a5,a3,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     7ec:	0007c863          	bltz	a5,7fc <conv1d_sw.constprop.0+0x618>
     7f0:	07f00513          	li	a0,127
     7f4:	00f54463          	blt	a0,a5,7fc <conv1d_sw.constprop.0+0x618>
     7f8:	00078513          	mv	a0,a5
    const int32_t corrected = raw + q_bias[ch];
     7fc:	01012783          	lw	a5,16(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     800:	00ae8023          	sb	a0,0(t4)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     804:	00000593          	li	a1,0
    const int32_t corrected = raw + q_bias[ch];
     808:	00e78733          	add	a4,a5,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     80c:	034706b3          	mul	a3,a4,s4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     810:	400007b7          	lui	a5,0x40000
    const int64_t product = (int64_t)corrected * q_mult[ch];
     814:	03471733          	mulh	a4,a4,s4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     818:	00f687b3          	add	a5,a3,a5
     81c:	00d7b6b3          	sltu	a3,a5,a3
     820:	01f7d793          	srli	a5,a5,0x1f
     824:	00e68733          	add	a4,a3,a4
     828:	00171713          	slli	a4,a4,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     82c:	01412683          	lw	a3,20(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     830:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     834:	01f7d713          	srli	a4,a5,0x1f
     838:	00d70733          	add	a4,a4,a3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     83c:	00f3f6b3          	and	a3,t2,a5
     840:	00d73733          	sltu	a4,a4,a3
     844:	41a7d7b3          	sra	a5,a5,s10
     848:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     84c:	0007c863          	bltz	a5,85c <conv1d_sw.constprop.0+0x678>
     850:	07f00593          	li	a1,127
     854:	00f5c463          	blt	a1,a5,85c <conv1d_sw.constprop.0+0x678>
     858:	00078593          	mv	a1,a5
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     85c:	00be80a3          	sb	a1,1(t4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     860:	00160613          	addi	a2,a2,1
     864:	7f200793          	li	a5,2034
     868:	002e8e93          	addi	t4,t4,2
     86c:	bcf616e3          	bne	a2,a5,438 <conv1d_sw.constprop.0+0x254>
     870:	07012783          	lw	a5,112(sp)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     874:	7f900913          	li	s2,2041
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     878:	400004b7          	lui	s1,0x40000
     87c:	7f378593          	addi	a1,a5,2035 # 400007f3 <__neorv32_ram_size+0x3fff07f3>
     880:	7ff58593          	addi	a1,a1,2047
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     884:	7fa00d93          	li	s11,2042
                const int32_t a = in_ptr[ic];
     888:	02012503          	lw	a0,32(sp)
     88c:	01812783          	lw	a5,24(sp)
     890:	00c28733          	add	a4,t0,a2
     894:	00c50533          	add	a0,a0,a2
     898:	00050e03          	lb	t3,0(a0)
     89c:	02412503          	lw	a0,36(sp)
     8a0:	00c787b3          	add	a5,a5,a2
     8a4:	00078303          	lb	t1,0(a5)
     8a8:	00c50533          	add	a0,a0,a2
     8ac:	00050f83          	lb	t6,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8b0:	00280783          	lb	a5,2(a6)
     8b4:	00380503          	lb	a0,3(a6)
                const int32_t a = in_ptr[ic];
     8b8:	00070e83          	lb	t4,0(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8bc:	80000737          	lui	a4,0x80000
     8c0:	02470f03          	lb	t5,36(a4) # 80000024 <w_buf>
                const int32_t a = in_ptr[ic];
     8c4:	01c12703          	lw	a4,28(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8c8:	026787b3          	mul	a5,a5,t1
     8cc:	00480683          	lb	a3,4(a6)
                const int32_t a = in_ptr[ic];
     8d0:	00c70733          	add	a4,a4,a2
     8d4:	00070703          	lb	a4,0(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8d8:	00680403          	lb	s0,6(a6)
     8dc:	00880883          	lb	a7,8(a6)
     8e0:	02650533          	mul	a0,a0,t1
     8e4:	00180303          	lb	t1,1(a6)
     8e8:	03df0f33          	mul	t5,t5,t4
     8ec:	03d30333          	mul	t1,t1,t4
     8f0:	00580e83          	lb	t4,5(a6)
     8f4:	01e787b3          	add	a5,a5,t5
                const int32_t a = in_ptr[ic];
     8f8:	02812f03          	lw	t5,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8fc:	02e686b3          	mul	a3,a3,a4
                const int32_t a = in_ptr[ic];
     900:	00cf0f33          	add	t5,t5,a2
     904:	000f0f03          	lb	t5,0(t5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     908:	00650533          	add	a0,a0,t1
     90c:	00780303          	lb	t1,7(a6)
     910:	02ee8eb3          	mul	t4,t4,a4
     914:	00980703          	lb	a4,9(a6)
     918:	00d787b3          	add	a5,a5,a3
     91c:	00a80683          	lb	a3,10(a6)
     920:	03c40433          	mul	s0,s0,t3
     924:	01d50533          	add	a0,a0,t4
                const int32_t a = in_ptr[ic];
     928:	00cb0eb3          	add	t4,s6,a2
     92c:	000e8e83          	lb	t4,0(t4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     930:	03c30333          	mul	t1,t1,t3
     934:	00b80e03          	lb	t3,11(a6)
     938:	008787b3          	add	a5,a5,s0
     93c:	00c80403          	lb	s0,12(a6)
     940:	03f888b3          	mul	a7,a7,t6
     944:	00650333          	add	t1,a0,t1
                const int32_t a = in_ptr[ic];
     948:	00cb8533          	add	a0,s7,a2
     94c:	00050503          	lb	a0,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     950:	03f70733          	mul	a4,a4,t6
     954:	00d80f83          	lb	t6,13(a6)
     958:	011788b3          	add	a7,a5,a7
     95c:	00e80783          	lb	a5,14(a6)
     960:	03e686b3          	mul	a3,a3,t5
     964:	00e30733          	add	a4,t1,a4
     968:	00f80303          	lb	t1,15(a6)
     96c:	03ee0e33          	mul	t3,t3,t5
     970:	00d886b3          	add	a3,a7,a3
     974:	03d40433          	mul	s0,s0,t4
     978:	01c708b3          	add	a7,a4,t3
     97c:	03df8fb3          	mul	t6,t6,t4
     980:	00868733          	add	a4,a3,s0
     984:	02a30333          	mul	t1,t1,a0
     988:	02a786b3          	mul	a3,a5,a0
     98c:	01f887b3          	add	a5,a7,t6
     990:	006787b3          	add	a5,a5,t1
     994:	00d70733          	add	a4,a4,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     998:	13260e63          	beq	a2,s2,ad4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     99c:	00cc06b3          	add	a3,s8,a2
     9a0:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9a4:	01080503          	lb	a0,16(a6)
     9a8:	01180683          	lb	a3,17(a6)
     9ac:	03150533          	mul	a0,a0,a7
     9b0:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     9b4:	7f800893          	li	a7,2040
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9b8:	00a70733          	add	a4,a4,a0
     9bc:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     9c0:	11160a63          	beq	a2,a7,ad4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     9c4:	800036b7          	lui	a3,0x80003
     9c8:	c3d68693          	addi	a3,a3,-963 # 80002c3d <buf0+0x9>
     9cc:	00d606b3          	add	a3,a2,a3
     9d0:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9d4:	01280503          	lb	a0,18(a6)
     9d8:	01380683          	lb	a3,19(a6)
     9dc:	03150533          	mul	a0,a0,a7
     9e0:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     9e4:	7f700893          	li	a7,2039
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9e8:	00a70733          	add	a4,a4,a0
     9ec:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     9f0:	0f160263          	beq	a2,a7,ad4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     9f4:	800036b7          	lui	a3,0x80003
     9f8:	c3e68693          	addi	a3,a3,-962 # 80002c3e <buf0+0xa>
     9fc:	00d606b3          	add	a3,a2,a3
     a00:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a04:	01480503          	lb	a0,20(a6)
     a08:	01580683          	lb	a3,21(a6)
     a0c:	03150533          	mul	a0,a0,a7
     a10:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     a14:	7f600893          	li	a7,2038
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a18:	00a70733          	add	a4,a4,a0
     a1c:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     a20:	0b160a63          	beq	a2,a7,ad4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     a24:	800036b7          	lui	a3,0x80003
     a28:	c3f68693          	addi	a3,a3,-961 # 80002c3f <buf0+0xb>
     a2c:	00d606b3          	add	a3,a2,a3
     a30:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a34:	01680503          	lb	a0,22(a6)
     a38:	01780683          	lb	a3,23(a6)
     a3c:	03150533          	mul	a0,a0,a7
     a40:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     a44:	7f500893          	li	a7,2037
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a48:	00a70733          	add	a4,a4,a0
     a4c:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     a50:	09160263          	beq	a2,a7,ad4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     a54:	800036b7          	lui	a3,0x80003
     a58:	c4068693          	addi	a3,a3,-960 # 80002c40 <buf0+0xc>
     a5c:	00d606b3          	add	a3,a2,a3
     a60:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a64:	01880503          	lb	a0,24(a6)
     a68:	01980683          	lb	a3,25(a6)
     a6c:	03150533          	mul	a0,a0,a7
     a70:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     a74:	7f400893          	li	a7,2036
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a78:	00a70733          	add	a4,a4,a0
     a7c:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     a80:	05160a63          	beq	a2,a7,ad4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     a84:	800036b7          	lui	a3,0x80003
     a88:	c4168693          	addi	a3,a3,-959 # 80002c41 <buf0+0xd>
     a8c:	00d606b3          	add	a3,a2,a3
     a90:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a94:	01a80503          	lb	a0,26(a6)
     a98:	01b80683          	lb	a3,27(a6)
     a9c:	03150533          	mul	a0,a0,a7
     aa0:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     aa4:	7f200893          	li	a7,2034
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     aa8:	00a70733          	add	a4,a4,a0
     aac:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     ab0:	03161263          	bne	a2,a7,ad4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     ab4:	800036b7          	lui	a3,0x80003
     ab8:	43468883          	lb	a7,1076(a3) # 80003434 <buf0+0x800>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     abc:	01c80503          	lb	a0,28(a6)
     ac0:	01d80683          	lb	a3,29(a6)
     ac4:	03150533          	mul	a0,a0,a7
     ac8:	031686b3          	mul	a3,a3,a7
     acc:	00a70733          	add	a4,a4,a0
     ad0:	00d787b3          	add	a5,a5,a3
    const int32_t corrected = raw + q_bias[ch];
     ad4:	00812683          	lw	a3,8(sp)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     ad8:	00000893          	li	a7,0
    const int32_t corrected = raw + q_bias[ch];
     adc:	00e68733          	add	a4,a3,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     ae0:	03370533          	mul	a0,a4,s3
     ae4:	03371733          	mulh	a4,a4,s3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     ae8:	009506b3          	add	a3,a0,s1
     aec:	00a6b533          	sltu	a0,a3,a0
     af0:	01f6d693          	srli	a3,a3,0x1f
     af4:	00e50733          	add	a4,a0,a4
     af8:	00171713          	slli	a4,a4,0x1
     afc:	00d706b3          	add	a3,a4,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     b00:	00c12703          	lw	a4,12(sp)
     b04:	01f6d513          	srli	a0,a3,0x1f
     b08:	00e50533          	add	a0,a0,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     b0c:	00daf733          	and	a4,s5,a3
     b10:	00e53733          	sltu	a4,a0,a4
     b14:	4196d6b3          	sra	a3,a3,s9
     b18:	00d70733          	add	a4,a4,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     b1c:	00074863          	bltz	a4,b2c <conv1d_sw.constprop.0+0x948>
     b20:	07f00893          	li	a7,127
     b24:	00e8c463          	blt	a7,a4,b2c <conv1d_sw.constprop.0+0x948>
     b28:	00070893          	mv	a7,a4
    const int32_t corrected = raw + q_bias[ch];
     b2c:	01012703          	lw	a4,16(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     b30:	01158023          	sb	a7,0(a1)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     b34:	00000513          	li	a0,0
    const int32_t corrected = raw + q_bias[ch];
     b38:	00f707b3          	add	a5,a4,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     b3c:	034786b3          	mul	a3,a5,s4
     b40:	034797b3          	mulh	a5,a5,s4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     b44:	00968733          	add	a4,a3,s1
     b48:	00d736b3          	sltu	a3,a4,a3
     b4c:	01f75713          	srli	a4,a4,0x1f
     b50:	00f687b3          	add	a5,a3,a5
     b54:	00179793          	slli	a5,a5,0x1
     b58:	00e78733          	add	a4,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     b5c:	01412783          	lw	a5,20(sp)
     b60:	01f75693          	srli	a3,a4,0x1f
     b64:	00f686b3          	add	a3,a3,a5
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     b68:	00e3f7b3          	and	a5,t2,a4
     b6c:	00f6b7b3          	sltu	a5,a3,a5
     b70:	41a75733          	sra	a4,a4,s10
     b74:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     b78:	0007c863          	bltz	a5,b88 <conv1d_sw.constprop.0+0x9a4>
     b7c:	07f00513          	li	a0,127
     b80:	00f54463          	blt	a0,a5,b88 <conv1d_sw.constprop.0+0x9a4>
     b84:	00078513          	mv	a0,a5
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     b88:	00a580a3          	sb	a0,1(a1)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     b8c:	00160613          	addi	a2,a2,1
     b90:	00258593          	addi	a1,a1,2
     b94:	cfb61ae3          	bne	a2,s11,888 <conv1d_sw.constprop.0+0x6a4>
}
     b98:	0cc12403          	lw	s0,204(sp)
     b9c:	0c812483          	lw	s1,200(sp)
     ba0:	0c412903          	lw	s2,196(sp)
     ba4:	0c012983          	lw	s3,192(sp)
     ba8:	0bc12a03          	lw	s4,188(sp)
     bac:	0b812a83          	lw	s5,184(sp)
     bb0:	0b412b03          	lw	s6,180(sp)
     bb4:	0b012b83          	lw	s7,176(sp)
     bb8:	0ac12c03          	lw	s8,172(sp)
     bbc:	0a812c83          	lw	s9,168(sp)
     bc0:	0a412d03          	lw	s10,164(sp)
     bc4:	0a012d83          	lw	s11,160(sp)
     bc8:	0d010113          	addi	sp,sp,208
     bcc:	00008067          	ret

00000bd0 <run_conv_layer.constprop.0>:
            sum += (int32_t)in[i] * (int32_t)wc[i];
        out[c] = requant_sample(sum, c, -128);
    }
}

static int run_conv_layer(
     bd0:	fb010113          	addi	sp,sp,-80
     bd4:	80000337          	lui	t1,0x80000
     bd8:	05212023          	sw	s2,64(sp)
     bdc:	02430893          	addi	a7,t1,36 # 80000024 <w_buf>
     be0:	00b12623          	sw	a1,12(sp)
     be4:	00070913          	mv	s2,a4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     be8:	001965b7          	lui	a1,0x196
     bec:	3c6ef737          	lui	a4,0x3c6ef
static int run_conv_layer(
     bf0:	04912223          	sw	s1,68(sp)
     bf4:	03312e23          	sw	s3,60(sp)
     bf8:	04112623          	sw	ra,76(sp)
     bfc:	04812423          	sw	s0,72(sp)
     c00:	03412c23          	sw	s4,56(sp)
     c04:	03512a23          	sw	s5,52(sp)
     c08:	00060493          	mv	s1,a2
     c0c:	00068993          	mv	s3,a3
     c10:	04088e13          	addi	t3,a7,64 # 40000040 <__neorv32_ram_size+0x3fff0040>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c14:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     c18:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     c1c:	00052683          	lw	a3,0(a0)
    for (uint32_t i = 0; i < count; ++i)
     c20:	00188893          	addi	a7,a7,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c24:	02b686b3          	mul	a3,a3,a1
     c28:	00e686b3          	add	a3,a3,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     c2c:	0186d613          	srli	a2,a3,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c30:	00d52023          	sw	a3,0(a0)
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     c34:	f8060693          	addi	a3,a2,-128
        dst[i] = lcg_i8(state);
     c38:	fed88fa3          	sb	a3,-1(a7)
    for (uint32_t i = 0; i < count; ++i)
     c3c:	ff1e10e3          	bne	t3,a7,c1c <run_conv_layer.constprop.0+0x4c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c40:	00052603          	lw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c44:	81818e93          	addi	t4,gp,-2024 # 80000018 <q_bias>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c48:	02b60633          	mul	a2,a2,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c4c:	40000f37          	lui	t5,0x40000
     c50:	80000e37          	lui	t3,0x80000
     c54:	00ce0e13          	addi	t3,t3,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c58:	800008b7          	lui	a7,0x80000
     c5c:	00088893          	mv	a7,a7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c60:	01012423          	sw	a6,8(sp)
     c64:	00e60633          	add	a2,a2,a4
     c68:	02b606b3          	mul	a3,a2,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c6c:	01465613          	srli	a2,a2,0x14
     c70:	80060613          	addi	a2,a2,-2048
     c74:	00cea023          	sw	a2,0(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c78:	00e686b3          	add	a3,a3,a4
     c7c:	02b68633          	mul	a2,a3,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c80:	00269693          	slli	a3,a3,0x2
     c84:	0026d693          	srli	a3,a3,0x2
     c88:	01e6e6b3          	or	a3,a3,t5
     c8c:	00de2023          	sw	a3,0(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c90:	00e60633          	add	a2,a2,a4
     c94:	02b606b3          	mul	a3,a2,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c98:	01865613          	srli	a2,a2,0x18
     c9c:	00767613          	andi	a2,a2,7
     ca0:	00560613          	addi	a2,a2,5
     ca4:	00c8a023          	sw	a2,0(a7) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ca8:	00e686b3          	add	a3,a3,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     cac:	0146d613          	srli	a2,a3,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cb0:	02b686b3          	mul	a3,a3,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     cb4:	80060613          	addi	a2,a2,-2048
     cb8:	00cea223          	sw	a2,4(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cbc:	00e68633          	add	a2,a3,a4
     cc0:	02b606b3          	mul	a3,a2,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     cc4:	00261613          	slli	a2,a2,0x2
     cc8:	00265613          	srli	a2,a2,0x2
     ccc:	01e66633          	or	a2,a2,t5
     cd0:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cd4:	00e686b3          	add	a3,a3,a4
    return *state;
     cd8:	00d52023          	sw	a3,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     cdc:	0186d693          	srli	a3,a3,0x18
     ce0:	0076f693          	andi	a3,a3,7
     ce4:	00568693          	addi	a3,a3,5
     ce8:	00d8a223          	sw	a3,4(a7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cec:	b0002af3          	csrr	s5,mcycle
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     cf0:	ffe90713          	addi	a4,s2,-2
     cf4:	00173713          	seqz	a4,a4
     cf8:	00c99613          	slli	a2,s3,0xc
     cfc:	00671713          	slli	a4,a4,0x6
     d00:	000016b7          	lui	a3,0x1
     d04:	00c76733          	or	a4,a4,a2
     d08:	f0968693          	addi	a3,a3,-247 # f09 <run_conv_layer.constprop.0+0x339>
     d0c:	f0000437          	lui	s0,0xf0000
     d10:	00d76733          	or	a4,a4,a3
     d14:	00e42623          	sw	a4,12(s0) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d18:	000ea683          	lw	a3,0(t4)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d1c:	0ff7f793          	zext.b	a5,a5
     d20:	00879793          	slli	a5,a5,0x8
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d24:	40d42023          	sw	a3,1024(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d28:	000e2683          	lw	a3,0(t3)
     d2c:	44d42023          	sw	a3,1088(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d30:	0008a603          	lw	a2,0(a7)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d34:	004ea583          	lw	a1,4(t4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d38:	004e2503          	lw	a0,4(t3)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d3c:	0048a683          	lw	a3,4(a7)
     d40:	40c00633          	neg	a2,a2
     d44:	48c42023          	sw	a2,1152(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d48:	40b42223          	sw	a1,1028(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d4c:	44a42223          	sw	a0,1092(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d50:	007f05b7          	lui	a1,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d54:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d58:	00b7e7b3          	or	a5,a5,a1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d5c:	48d42223          	sw	a3,1156(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     d60:	02430593          	addi	a1,t1,36
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d64:	4cf42023          	sw	a5,1216(s0)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     d68:	fff90313          	addi	t1,s2,-1
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     d6c:	01000613          	li	a2,16
     d70:	f0001537          	lui	a0,0xf0001
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     d74:	01330a33          	add	s4,t1,s3
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     d78:	c48ff0ef          	jal	1c0 <copy_words>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d7c:	00812803          	lw	a6,8(sp)
     d80:	1d2a6663          	bltu	s4,s2,f4c <run_conv_layer.constprop.0+0x37c>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     d84:	032a5333          	divu	t1,s4,s2
     d88:	03912223          	sw	s9,36(sp)
     d8c:	00391c93          	slli	s9,s2,0x3
     d90:	412c8933          	sub	s2,s9,s2
     d94:	03612823          	sw	s6,48(sp)
     d98:	03a12023          	sw	s10,32(sp)
     d9c:	00990a13          	addi	s4,s2,9
     da0:	03712623          	sw	s7,44(sp)
     da4:	03812423          	sw	s8,40(sp)
     da8:	01b12e23          	sw	s11,28(sp)
                const uint32_t v = regs[REG_RES + w];
     dac:	30040293          	addi	t0,s0,768
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     db0:	00100393          	li	t2,1
     db4:	00000913          	li	s2,0
     db8:	00000d13          	li	s10,0
     dbc:	00030b13          	mv	s6,t1
        if (need_end > len_in) need_end = len_in;
     dc0:	00098793          	mv	a5,s3
     dc4:	013a7463          	bgeu	s4,s3,dcc <run_conv_layer.constprop.0+0x1fc>
     dc8:	000a0793          	mv	a5,s4
        if (pushed_steps < need_end) {
     dcc:	02fd7863          	bgeu	s10,a5,dfc <run_conv_layer.constprop.0+0x22c>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     dd0:	00179793          	slli	a5,a5,0x1
     dd4:	00378b93          	addi	s7,a5,3
     dd8:	002bd713          	srli	a4,s7,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     ddc:	001d5793          	srli	a5,s10,0x1
     de0:	001d1593          	slli	a1,s10,0x1
            const uint32_t nw = need_words - start_word;
     de4:	40f70633          	sub	a2,a4,a5
            if (nw > 0)
     de8:	18f71063          	bne	a4,a5,f68 <run_conv_layer.constprop.0+0x398>
            pushed_steps = (need_words << 2) / c_in;
     dec:	80000d37          	lui	s10,0x80000
     df0:	001bdb93          	srli	s7,s7,0x1
     df4:	ffed0d13          	addi	s10,s10,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
     df8:	01abfd33          	and	s10,s7,s10
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     dfc:	412b05b3          	sub	a1,s6,s2
     e00:	00800713          	li	a4,8
     e04:	00058793          	mv	a5,a1
     e08:	00b77463          	bgeu	a4,a1,e10 <run_conv_layer.constprop.0+0x240>
     e0c:	00070793          	mv	a5,a4
            const uint32_t words = (valid + 3U) >> 2;
     e10:	00378793          	addi	a5,a5,3
     e14:	00191613          	slli	a2,s2,0x1
                const uint32_t v = regs[REG_RES + w];
     e18:	f0000fb7          	lui	t6,0xf0000
            const uint32_t words = (valid + 3U) >> 2;
     e1c:	0027de13          	srli	t3,a5,0x2
     e20:	00c48633          	add	a2,s1,a2
                const uint32_t v = regs[REG_RES + w];
     e24:	304f8f93          	addi	t6,t6,772 # f0000304 <__crt0_stack_top+0x6fff0304>
     e28:	00891f13          	slli	t5,s2,0x8
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     e2c:	00000513          	li	a0,0
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
     e30:	00001eb7          	lui	t4,0x1
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     e34:	00200893          	li	a7,2
     e38:	00300313          	li	t1,3
     e3c:	00400b93          	li	s7,4
     e40:	00500c13          	li	s8,5
     e44:	00600693          	li	a3,6
     e48:	00700d93          	li	s11,7
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
     e4c:	00af67b3          	or	a5,t5,a0
     e50:	0077e793          	ori	a5,a5,7
     e54:	00f42023          	sw	a5,0(s0)
     e58:	800e8713          	addi	a4,t4,-2048 # 800 <conv1d_sw.constprop.0+0x61c>
     e5c:	0080006f          	j	e64 <run_conv_layer.constprop.0+0x294>
            } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e60:	08070463          	beqz	a4,ee8 <run_conv_layer.constprop.0+0x318>
                status = regs[REG_STATUS];
     e64:	00442783          	lw	a5,4(s0)
            } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e68:	fff70713          	addi	a4,a4,-1
     e6c:	0017f793          	andi	a5,a5,1
     e70:	fe0788e3          	beqz	a5,e60 <run_conv_layer.constprop.0+0x290>
                const uint32_t v = regs[REG_RES + w];
     e74:	0002a783          	lw	a5,0(t0)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     e78:	032b0663          	beq	s6,s2,ea4 <run_conv_layer.constprop.0+0x2d4>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     e7c:	00f60023          	sb	a5,0(a2)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     e80:	02758263          	beq	a1,t2,ea4 <run_conv_layer.constprop.0+0x2d4>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     e84:	0087d713          	srli	a4,a5,0x8
     e88:	00e60123          	sb	a4,2(a2)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     e8c:	00b8fc63          	bgeu	a7,a1,ea4 <run_conv_layer.constprop.0+0x2d4>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     e90:	0107d713          	srli	a4,a5,0x10
     e94:	00e60223          	sb	a4,4(a2)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     e98:	00b37663          	bgeu	t1,a1,ea4 <run_conv_layer.constprop.0+0x2d4>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     e9c:	0187d793          	srli	a5,a5,0x18
     ea0:	00f60323          	sb	a5,6(a2)
            for (uint32_t w = 0; w < words; ++w) {
     ea4:	031e1a63          	bne	t3,a7,ed8 <run_conv_layer.constprop.0+0x308>
                const uint32_t v = regs[REG_RES + w];
     ea8:	000fa783          	lw	a5,0(t6)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     eac:	02bbf663          	bgeu	s7,a1,ed8 <run_conv_layer.constprop.0+0x308>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     eb0:	00f60423          	sb	a5,8(a2)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     eb4:	02bc7263          	bgeu	s8,a1,ed8 <run_conv_layer.constprop.0+0x308>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     eb8:	0087d713          	srli	a4,a5,0x8
     ebc:	00e60523          	sb	a4,10(a2)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     ec0:	00b6fc63          	bgeu	a3,a1,ed8 <run_conv_layer.constprop.0+0x308>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     ec4:	0107d713          	srli	a4,a5,0x10
     ec8:	00e60623          	sb	a4,12(a2)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
     ecc:	00bdf663          	bgeu	s11,a1,ed8 <run_conv_layer.constprop.0+0x308>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
     ed0:	0187d793          	srli	a5,a5,0x18
     ed4:	00f60723          	sb	a5,14(a2)
        for (uint32_t og = 0; og < c_out; ++og) {
     ed8:	00160613          	addi	a2,a2,1
     edc:	04051663          	bnez	a0,f28 <run_conv_layer.constprop.0+0x358>
     ee0:	01000513          	li	a0,16
     ee4:	f69ff06f          	j	e4c <run_conv_layer.constprop.0+0x27c>
     ee8:	03012b03          	lw	s6,48(sp)
     eec:	02c12b83          	lw	s7,44(sp)
     ef0:	02812c03          	lw	s8,40(sp)
     ef4:	02412c83          	lw	s9,36(sp)
     ef8:	02012d03          	lw	s10,32(sp)
     efc:	01c12d83          	lw	s11,28(sp)
#ifdef AFIB_HOST_CHECK
    (void)regs_ptr;
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
     f00:	00100513          	li	a0,1
#endif
    *conv_cyc += cycle() - t0;
    return 0;
}
     f04:	04c12083          	lw	ra,76(sp)
     f08:	04812403          	lw	s0,72(sp)
     f0c:	04412483          	lw	s1,68(sp)
     f10:	04012903          	lw	s2,64(sp)
     f14:	03c12983          	lw	s3,60(sp)
     f18:	03812a03          	lw	s4,56(sp)
     f1c:	03412a83          	lw	s5,52(sp)
     f20:	05010113          	addi	sp,sp,80
     f24:	00008067          	ret
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     f28:	00890913          	addi	s2,s2,8
     f2c:	019a0a33          	add	s4,s4,s9
     f30:	e96968e3          	bltu	s2,s6,dc0 <run_conv_layer.constprop.0+0x1f0>
     f34:	03012b03          	lw	s6,48(sp)
     f38:	02c12b83          	lw	s7,44(sp)
     f3c:	02812c03          	lw	s8,40(sp)
     f40:	02412c83          	lw	s9,36(sp)
     f44:	02012d03          	lw	s10,32(sp)
     f48:	01c12d83          	lw	s11,28(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f4c:	b0002773          	csrr	a4,mcycle
    *conv_cyc += cycle() - t0;
     f50:	00082783          	lw	a5,0(a6)
    return 0;
     f54:	00000513          	li	a0,0
    *conv_cyc += cycle() - t0;
     f58:	415787b3          	sub	a5,a5,s5
     f5c:	00e787b3          	add	a5,a5,a4
     f60:	00f82023          	sw	a5,0(a6)
    return 0;
     f64:	fa1ff06f          	j	f04 <run_conv_layer.constprop.0+0x334>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
     f68:	00c12783          	lw	a5,12(sp)
     f6c:	f0001537          	lui	a0,0xf0001
     f70:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
     f74:	00b785b3          	add	a1,a5,a1
     f78:	01012423          	sw	a6,8(sp)
     f7c:	a44ff0ef          	jal	1c0 <copy_words>
     f80:	f00002b7          	lui	t0,0xf0000
     f84:	00812803          	lw	a6,8(sp)
     f88:	00100393          	li	t2,1
     f8c:	30028293          	addi	t0,t0,768 # f0000300 <__crt0_stack_top+0x6fff0300>
     f90:	e5dff06f          	j	dec <run_conv_layer.constprop.0+0x21c>

00000f94 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     f94:	f6010113          	addi	sp,sp,-160
     f98:	08112e23          	sw	ra,156(sp)
     f9c:	08812c23          	sw	s0,152(sp)
     fa0:	08912a23          	sw	s1,148(sp)
     fa4:	09212823          	sw	s2,144(sp)
     fa8:	09312623          	sw	s3,140(sp)
     fac:	09412423          	sw	s4,136(sp)
     fb0:	09512223          	sw	s5,132(sp)
     fb4:	09612023          	sw	s6,128(sp)
     fb8:	07712e23          	sw	s7,124(sp)
     fbc:	07812c23          	sw	s8,120(sp)
     fc0:	07912a23          	sw	s9,116(sp)
     fc4:	07a12823          	sw	s10,112(sp)
     fc8:	07b12623          	sw	s11,108(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     fcc:	031010ef          	jal	27fc <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     fd0:	000055b7          	lui	a1,0x5
     fd4:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x1754>
     fd8:	00000613          	li	a2,0
     fdc:	fff50537          	lui	a0,0xfff50
     fe0:	0d1010ef          	jal	28b0 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     fe4:	00100793          	li	a5,1
     fe8:	3207b073          	csrc	mcountinhibit,a5
        dst[i] = lcg_i8(state);
     fec:	80003937          	lui	s2,0x80003
     ff0:	c3490a93          	addi	s5,s2,-972 # 80002c34 <buf0>
     ff4:	04b00793          	li	a5,75
     ff8:	c2f90a23          	sb	a5,-972(s2)
    for (uint32_t i = 0; i < count; ++i)
     ffc:	002a8513          	addi	a0,s5,2
        dst[i] = lcg_i8(state);
    1000:	cba347b7          	lui	a5,0xcba34
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1004:	001965b7          	lui	a1,0x196
    1008:	3c6ef637          	lui	a2,0x3c6ef
    100c:	7ff50513          	addi	a0,a0,2047 # fff507ff <__crt0_stack_top+0x7ff407ff>
    1010:	000a8993          	mv	s3,s5
    1014:	001a8713          	addi	a4,s5,1
        dst[i] = lcg_i8(state);
    1018:	36c78793          	addi	a5,a5,876 # cba3436c <__crt0_stack_top+0x4ba2436c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    101c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1020:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1024:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    1028:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    102c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1030:	0187d693          	srli	a3,a5,0x18
    1034:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1038:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    103c:	fea714e3          	bne	a4,a0,1024 <main+0x90>
    uint32_t rng = UINT32_C(0x20261201);
    fill_i8(buf0.bytes, 2049U, &rng);

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, sw_red1 = 0, hw_red1 = 0, stage_xor = 0;
    1040:	04f12c23          	sw	a5,88(sp)
    1044:	04012e23          	sw	zero,92(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1048:	b00027f3          	csrr	a5,mcycle
    104c:	800005b7          	lui	a1,0x80000
    1050:	02f12823          	sw	a5,48(sp)
    for (uint32_t i = 0; i < count; ++i)
    1054:	05812783          	lw	a5,88(sp)
    1058:	02458693          	addi	a3,a1,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    105c:	00196637          	lui	a2,0x196
    1060:	3c6ef537          	lui	a0,0x3c6ef
    1064:	02068893          	addi	a7,a3,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1068:	00068713          	mv	a4,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    106c:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1070:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1074:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1078:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    107c:	00a787b3          	add	a5,a5,a0
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1080:	0187d693          	srli	a3,a5,0x18
    1084:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1088:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    108c:	ff1714e3          	bne	a4,a7,1074 <main+0xe0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1090:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1094:	80000737          	lui	a4,0x80000
    1098:	00c70d93          	addi	s11,a4,12 # 8000000c <q_mult>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    109c:	81818893          	addi	a7,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10a0:	400006b7          	lui	a3,0x40000
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10a4:	80000837          	lui	a6,0x80000
    10a8:	00080813          	mv	a6,a6
    10ac:	01012a23          	sw	a6,20(sp)
    10b0:	01412803          	lw	a6,20(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10b4:	00a787b3          	add	a5,a5,a0
    10b8:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10bc:	0147d793          	srli	a5,a5,0x14
    10c0:	80078793          	addi	a5,a5,-2048
    10c4:	00f8a023          	sw	a5,0(a7)
    10c8:	01112823          	sw	a7,16(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10cc:	00a70733          	add	a4,a4,a0
    10d0:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10d4:	00271713          	slli	a4,a4,0x2
    10d8:	00275713          	srli	a4,a4,0x2
    10dc:	00d76733          	or	a4,a4,a3
    10e0:	00eda023          	sw	a4,0(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10e4:	00a787b3          	add	a5,a5,a0
    10e8:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10ec:	0187d793          	srli	a5,a5,0x18
    10f0:	0077f793          	andi	a5,a5,7
    10f4:	00578793          	addi	a5,a5,5
    10f8:	00f82023          	sw	a5,0(a6) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10fc:	00a707b3          	add	a5,a4,a0
    1100:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1104:	0147d793          	srli	a5,a5,0x14
    1108:	80078793          	addi	a5,a5,-2048
    110c:	00f8a223          	sw	a5,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1110:	00a70733          	add	a4,a4,a0
    1114:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1118:	00271713          	slli	a4,a4,0x2
    111c:	00275713          	srli	a4,a4,0x2
    1120:	00d76733          	or	a4,a4,a3
    1124:	00eda223          	sw	a4,4(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1128:	00a787b3          	add	a5,a5,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    112c:	0187d713          	srli	a4,a5,0x18
    1130:	04f12c23          	sw	a5,88(sp)
    1134:	00777793          	andi	a5,a4,7
    1138:	01412703          	lw	a4,20(sp)
    113c:	00578793          	addi	a5,a5,5
    1140:	00f72223          	sw	a5,4(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1144:	b00024f3          	csrr	s1,mcycle
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    1148:	008027b7          	lui	a5,0x802
    114c:	f0000b37          	lui	s6,0xf0000
    1150:	f0878793          	addi	a5,a5,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
    1154:	00fb2623          	sw	a5,12(s6) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1158:	01012783          	lw	a5,16(sp)
    115c:	01012683          	lw	a3,16(sp)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1160:	02458593          	addi	a1,a1,36
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1164:	0007a703          	lw	a4,0(a5)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1168:	01412783          	lw	a5,20(sp)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    116c:	f0001537          	lui	a0,0xf0001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1170:	40eb2023          	sw	a4,1024(s6)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1174:	000da703          	lw	a4,0(s11)
                const uint32_t v = regs[REG_RES + w];
    1178:	300b0b93          	addi	s7,s6,768
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    117c:	00000c93          	li	s9,0
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1180:	44eb2023          	sw	a4,1088(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1184:	0007a703          	lw	a4,0(a5)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1188:	0046a603          	lw	a2,4(a3) # 40000004 <__neorv32_ram_size+0x3fff0004>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    118c:	007f07b7          	lui	a5,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1190:	40e00733          	neg	a4,a4
    1194:	48eb2023          	sw	a4,1152(s6)
    1198:	01412703          	lw	a4,20(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    119c:	004da683          	lw	a3,4(s11)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
    11a0:	00100c13          	li	s8,1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11a4:	00472703          	lw	a4,4(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    11a8:	40cb2223          	sw	a2,1028(s6)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    11ac:	44db2223          	sw	a3,1092(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11b0:	40e00733          	neg	a4,a4
    11b4:	48eb2223          	sw	a4,1156(s6)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    11b8:	4cfb2023          	sw	a5,1216(s6)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    11bc:	00800613          	li	a2,8
    11c0:	800ff0ef          	jal	1c0 <copy_words>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    11c4:	800028b7          	lui	a7,0x80002
    11c8:	c3088a13          	addi	s4,a7,-976 # 80001c30 <buf1>
    11cc:	000a0d13          	mv	s10,s4
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    11d0:	000a0813          	mv	a6,s4
    uint32_t pushed_steps = 0;
    11d4:	00000593          	li	a1,0
        if (need_end > len_in) need_end = len_in;
    11d8:	00001737          	lui	a4,0x1
    11dc:	80170713          	addi	a4,a4,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
    11e0:	010c8793          	addi	a5,s9,16
        if (need_end > len_in) need_end = len_in;
    11e4:	00f77463          	bgeu	a4,a5,11ec <main+0x258>
    11e8:	00070793          	mv	a5,a4
        if (pushed_steps < need_end) {
    11ec:	00f5fe63          	bgeu	a1,a5,1208 <main+0x274>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    11f0:	00378413          	addi	s0,a5,3 # 7f0003 <__neorv32_ram_size+0x7e0003>
    11f4:	00245713          	srli	a4,s0,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    11f8:	0025d793          	srli	a5,a1,0x2
            const uint32_t nw = need_words - start_word;
    11fc:	40f70633          	sub	a2,a4,a5
            if (nw > 0)
    1200:	7ef71a63          	bne	a4,a5,19f4 <main+0xa60>
            pushed_steps = (need_words << 2) / c_in;
    1204:	ffc47593          	andi	a1,s0,-4
                const uint32_t v = regs[REG_RES + w];
    1208:	f0000337          	lui	t1,0xf0000
    120c:	30430313          	addi	t1,t1,772 # f0000304 <__crt0_stack_top+0x6fff0304>
    1210:	008c9513          	slli	a0,s9,0x8
    1214:	800c8e13          	addi	t3,s9,-2048
        for (uint32_t og = 0; og < c_out; ++og) {
    1218:	00080713          	mv	a4,a6
    121c:	00000693          	li	a3,0
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    1220:	00001637          	lui	a2,0x1
    1224:	00a6e7b3          	or	a5,a3,a0
    1228:	0077e793          	ori	a5,a5,7
    122c:	00fb2023          	sw	a5,0(s6)
    1230:	80060793          	addi	a5,a2,-2048 # 800 <conv1d_sw.constprop.0+0x61c>
    1234:	0080006f          	j	123c <main+0x2a8>
            } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1238:	7c078c63          	beqz	a5,1a10 <main+0xa7c>
                status = regs[REG_STATUS];
    123c:	004b2403          	lw	s0,4(s6)
            } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1240:	fff78793          	addi	a5,a5,-1
    1244:	00147413          	andi	s0,s0,1
    1248:	fe0408e3          	beqz	s0,1238 <main+0x2a4>
                const uint32_t v = regs[REG_RES + w];
    124c:	000ba783          	lw	a5,0(s7)
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
    1250:	00f70023          	sb	a5,0(a4)
                for (uint32_t b = 0; b < 4U && (4U * w + b) < valid; ++b)
    1254:	03cc7e63          	bgeu	s8,t3,1290 <main+0x2fc>
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
    1258:	0087de93          	srli	t4,a5,0x8
    125c:	01d70123          	sb	t4,2(a4)
    1260:	0107de93          	srli	t4,a5,0x10
    1264:	0187d793          	srli	a5,a5,0x18
    1268:	01d70223          	sb	t4,4(a4)
    126c:	00f70323          	sb	a5,6(a4)
                const uint32_t v = regs[REG_RES + w];
    1270:	00032783          	lw	a5,0(t1)
                    out->bytes[(out_pos + 4U * w + b) * c_out + og] = (int8_t)(v >> (8U * b));
    1274:	0087de93          	srli	t4,a5,0x8
    1278:	00f70423          	sb	a5,8(a4)
    127c:	01d70523          	sb	t4,10(a4)
    1280:	0107de93          	srli	t4,a5,0x10
    1284:	0187d793          	srli	a5,a5,0x18
    1288:	01d70623          	sb	t4,12(a4)
    128c:	00f70723          	sb	a5,14(a4)
        for (uint32_t og = 0; og < c_out; ++og) {
    1290:	00170713          	addi	a4,a4,1
    1294:	00069663          	bnez	a3,12a0 <main+0x30c>
    1298:	01000693          	li	a3,16
    129c:	f89ff06f          	j	1224 <main+0x290>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    12a0:	000017b7          	lui	a5,0x1
    12a4:	008c8c93          	addi	s9,s9,8
    12a8:	80878793          	addi	a5,a5,-2040 # 808 <conv1d_sw.constprop.0+0x624>
    12ac:	01080813          	addi	a6,a6,16
    12b0:	f2fc94e3          	bne	s9,a5,11d8 <main+0x244>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12b4:	b00027f3          	csrr	a5,mcycle
    *conv_cyc += cycle() - t0;
    12b8:	40978bb3          	sub	s7,a5,s1
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
    12bc:	05c12783          	lw	a5,92(sp)
    12c0:	017787b3          	add	a5,a5,s7
    12c4:	04f12e23          	sw	a5,92(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12c8:	b00027f3          	csrr	a5,mcycle
    12cc:	02f12a23          	sw	a5,52(sp)
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    12d0:	f15fe0ef          	jal	1e4 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12d4:	b00027f3          	csrr	a5,mcycle
    12d8:	000016b7          	lui	a3,0x1
    12dc:	00268693          	addi	a3,a3,2 # 1002 <main+0x6e>
    uint32_t hash = UINT32_C(2166136261);
    12e0:	811ca4b7          	lui	s1,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    12e4:	01000637          	lui	a2,0x1000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12e8:	02f12c23          	sw	a5,56(sp)
    for (uint32_t i = 0; i < count; ++i)
    12ec:	00da06b3          	add	a3,s4,a3
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12f0:	000a0793          	mv	a5,s4
    uint32_t hash = UINT32_C(2166136261);
    12f4:	dc548493          	addi	s1,s1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    12f8:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    12fc:	800028b7          	lui	a7,0x80002
    1300:	0007cc83          	lbu	s9,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    1304:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1308:	009cccb3          	xor	s9,s9,s1
    130c:	02cc84b3          	mul	s1,s9,a2
    for (uint32_t i = 0; i < count; ++i)
    1310:	fed798e3          	bne	a5,a3,1300 <main+0x36c>
    1314:	800017b7          	lui	a5,0x80001
    1318:	000016b7          	lui	a3,0x1
    131c:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
    1320:	00268693          	addi	a3,a3,2 # 1002 <main+0x6e>
    uint32_t hash = UINT32_C(2166136261);
    1324:	811cab37          	lui	s6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1328:	01000637          	lui	a2,0x1000
    132c:	00f12e23          	sw	a5,28(sp)
    1330:	00d786b3          	add	a3,a5,a3
    uint32_t hash = UINT32_C(2166136261);
    1334:	dc5b0b13          	addi	s6,s6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1338:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    133c:	0007cc03          	lbu	s8,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    1340:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1344:	016c4c33          	xor	s8,s8,s6
    1348:	02cc0b33          	mul	s6,s8,a2
    for (uint32_t i = 0; i < count; ++i)
    134c:	fed798e3          	bne	a5,a3,133c <main+0x3a8>
    1350:	01c12783          	lw	a5,28(sp)
            if (has_next) {
    1354:	00001eb7          	lui	t4,0x1
    1358:	00100593          	li	a1,1
    135c:	00378513          	addi	a0,a5,3
    1360:	801e8613          	addi	a2,t4,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
    1364:	7ff50513          	addi	a0,a0,2047 # f00017ff <__crt0_stack_top+0x6fff17ff>
    1368:	40f585b3          	sub	a1,a1,a5
            out[pos * 2U + c] = v;
    136c:	01d78eb3          	add	t4,a5,t4
    for (uint32_t i = 0; i < count; ++i)
    1370:	000a0713          	mv	a4,s4
    1374:	04c0006f          	j	13c0 <main+0x42c>
                if (v1 > v) v = v1;
    1378:	00274683          	lbu	a3,2(a4)
    137c:	01869313          	slli	t1,a3,0x18
    1380:	41835313          	srai	t1,t1,0x18
    1384:	01035463          	bge	t1,a6,138c <main+0x3f8>
    1388:	00080693          	mv	a3,a6
            out[pos * 2U + c] = v;
    138c:	00d78023          	sb	a3,0(a5)
                if (v1 > v) v = v1;
    1390:	00174803          	lbu	a6,1(a4)
    1394:	00374683          	lbu	a3,3(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1398:	00470713          	addi	a4,a4,4
                if (v1 > v) v = v1;
    139c:	01881313          	slli	t1,a6,0x18
    13a0:	01869e13          	slli	t3,a3,0x18
    13a4:	41835313          	srai	t1,t1,0x18
    13a8:	418e5e13          	srai	t3,t3,0x18
    13ac:	006e5463          	bge	t3,t1,13b4 <main+0x420>
    13b0:	00080693          	mv	a3,a6
            out[pos * 2U + c] = v;
    13b4:	00d780a3          	sb	a3,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    13b8:	00278793          	addi	a5,a5,2
    13bc:	02a78463          	beq	a5,a0,13e4 <main+0x450>
            if (has_next) {
    13c0:	00f586b3          	add	a3,a1,a5
            int8_t v = in[i0 * 2U + c];
    13c4:	00070803          	lb	a6,0(a4)
            if (has_next) {
    13c8:	fac698e3          	bne	a3,a2,1378 <main+0x3e4>
            int8_t v = in[i0 * 2U + c];
    13cc:	00170683          	lb	a3,1(a4)
            out[pos * 2U + c] = v;
    13d0:	810e8023          	sb	a6,-2048(t4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    13d4:	00278793          	addi	a5,a5,2
            out[pos * 2U + c] = v;
    13d8:	fed78fa3          	sb	a3,-1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    13dc:	00470713          	addi	a4,a4,4
    13e0:	fea790e3          	bne	a5,a0,13c0 <main+0x42c>
    fill_qparams(2U, &rng);
    preact_relu_hw(regs, p_main, p_next, 513U, 2U);
#else
    // Red 2: (2049 -> 1025, 2->2)
    maxpool_2ch(p_main->bytes, buf_skip.bytes, 2049U, 2U);
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    13e4:	000016b7          	lui	a3,0x1
    13e8:	05c10813          	addi	a6,sp,92
    13ec:	05810513          	addi	a0,sp,88
    13f0:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
    13f4:	00000793          	li	a5,0
    13f8:	00100713          	li	a4,1
    13fc:	c3490613          	addi	a2,s2,-972
    1400:	c3088593          	addi	a1,a7,-976 # 80001c30 <buf1>
    1404:	fccff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    1408:	04050063          	beqz	a0,1448 <main+0x4b4>
        (int)logits[0], (int)logits[1], (int)logits[2], h_final, stage_xor);
    LOG("END_AFIB_E2E\n");
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
#endif
    return h_red1_hw != h_red1_sw;
}
    140c:	09c12083          	lw	ra,156(sp)
    1410:	09812403          	lw	s0,152(sp)
    1414:	09412483          	lw	s1,148(sp)
    1418:	09012903          	lw	s2,144(sp)
    141c:	08c12983          	lw	s3,140(sp)
    1420:	08812a03          	lw	s4,136(sp)
    1424:	08412a83          	lw	s5,132(sp)
    1428:	08012b03          	lw	s6,128(sp)
    142c:	07c12b83          	lw	s7,124(sp)
    1430:	07812c03          	lw	s8,120(sp)
    1434:	07412c83          	lw	s9,116(sp)
    1438:	07012d03          	lw	s10,112(sp)
    143c:	06c12d83          	lw	s11,108(sp)
    1440:	0a010113          	addi	sp,sp,160
    1444:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    1448:	800028b7          	lui	a7,0x80002
    144c:	000016b7          	lui	a3,0x1
    1450:	c3088613          	addi	a2,a7,-976 # 80001c30 <buf1>
    1454:	c3490593          	addi	a1,s2,-972
    1458:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
    145c:	05c10813          	addi	a6,sp,92
    1460:	f8000793          	li	a5,-128
    1464:	00200713          	li	a4,2
    1468:	05810513          	addi	a0,sp,88
    146c:	f64ff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    1470:	f8051ee3          	bnez	a0,140c <main+0x478>
    1474:	01c12503          	lw	a0,28(sp)
    1478:	003a0e13          	addi	t3,s4,3
    147c:	7ffe0e13          	addi	t3,t3,2047
    1480:	000a8813          	mv	a6,s5
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1484:	3b000337          	lui	t1,0x3b000
    1488:	450008b7          	lui	a7,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    148c:	00008f37          	lui	t5,0x8
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1490:	07f00e93          	li	t4,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1494:	00050603          	lb	a2,0(a0)
    1498:	000d0683          	lb	a3,0(s10)
    for (uint32_t i = 0; i < count; ++i) {
    149c:	00150513          	addi	a0,a0,1
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    14a0:	41f65793          	srai	a5,a2,0x1f
    14a4:	01065713          	srli	a4,a2,0x10
    14a8:	01079793          	slli	a5,a5,0x10
    14ac:	00f707b3          	add	a5,a4,a5
    14b0:	41f6d713          	srai	a4,a3,0x1f
    14b4:	01061593          	slli	a1,a2,0x10
    14b8:	01071713          	slli	a4,a4,0x10
    14bc:	0106d613          	srli	a2,a3,0x10
    14c0:	00e60733          	add	a4,a2,a4
    14c4:	01069693          	slli	a3,a3,0x10
    14c8:	0316b6b3          	mulhu	a3,a3,a7
    for (uint32_t i = 0; i < count; ++i) {
    14cc:	001d0d13          	addi	s10,s10,1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    14d0:	ffff0613          	addi	a2,t5,-1 # 7fff <__crt0_copy_data_src_begin+0x4c53>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    14d4:	026787b3          	mul	a5,a5,t1
    14d8:	0265b5b3          	mulhu	a1,a1,t1
    14dc:	03170733          	mul	a4,a4,a7
    14e0:	00b787b3          	add	a5,a5,a1
    14e4:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
    14e8:	00e787b3          	add	a5,a5,a4
    14ec:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    14f0:	01079693          	slli	a3,a5,0x10
    14f4:	4107d713          	srai	a4,a5,0x10
    14f8:	0106d693          	srli	a3,a3,0x10
    14fc:	0007d463          	bgez	a5,1504 <main+0x570>
    1500:	00008637          	lui	a2,0x8
    1504:	00d637b3          	sltu	a5,a2,a3
    1508:	00e787b3          	add	a5,a5,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    150c:	00fed463          	bge	t4,a5,1514 <main+0x580>
    1510:	07f00793          	li	a5,127
    1514:	00f80023          	sb	a5,0(a6)
    for (uint32_t i = 0; i < count; ++i) {
    1518:	00180813          	addi	a6,a6,1
    151c:	f7cd1ce3          	bne	s10,t3,1494 <main+0x500>
    1520:	003a8613          	addi	a2,s5,3
    uint32_t hash = UINT32_C(2166136261);
    1524:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1528:	010006b7          	lui	a3,0x1000
    152c:	7ff60613          	addi	a2,a2,2047 # 87ff <__crt0_copy_data_src_begin+0x5453>
    uint32_t hash = UINT32_C(2166136261);
    1530:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1534:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1538:	0009c703          	lbu	a4,0(s3)
    for (uint32_t i = 0; i < count; ++i)
    153c:	00198993          	addi	s3,s3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1540:	00f747b3          	xor	a5,a4,a5
    1544:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
    1548:	fec998e3          	bne	s3,a2,1538 <main+0x5a4>
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    154c:	00f4c7b3          	xor	a5,s1,a5
    1550:	02f12223          	sw	a5,36(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1554:	001967b7          	lui	a5,0x196
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    1558:	000a0313          	mv	t1,s4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    155c:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1560:	000a8913          	mv	s2,s5
    1564:	05612023          	sw	s6,64(sp)
    1568:	00f12c23          	sw	a5,24(sp)
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    156c:	40100993          	li	s3,1025
    1570:	02012023          	sw	zero,32(sp)
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1574:	00200a13          	li	s4,2
    1578:	40000ab7          	lui	s5,0x40000
    157c:	03812e23          	sw	s8,60(sp)
    1580:	05912223          	sw	s9,68(sp)
    1584:	04912423          	sw	s1,72(sp)
    1588:	05712623          	sw	s7,76(sp)
    158c:	02812423          	sw	s0,40(sp)
    1590:	00030b13          	mv	s6,t1
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    1594:	fff98493          	addi	s1,s3,-1
    1598:	009a04b3          	add	s1,s4,s1
    159c:	0144bf33          	sltu	t5,s1,s4
    15a0:	000f0413          	mv	s0,t5
    15a4:	0344d4b3          	divu	s1,s1,s4
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    15a8:	080f1a63          	bnez	t5,163c <main+0x6a8>
    15ac:	02812683          	lw	a3,40(sp)
    15b0:	00090793          	mv	a5,s2
    15b4:	01c12703          	lw	a4,28(sp)
            int8_t v = in[i0 * 2U + c];
    15b8:	00078503          	lb	a0,0(a5)
    15bc:	001a1813          	slli	a6,s4,0x1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    15c0:	00000613          	li	a2,0
            if (has_next) {
    15c4:	0336e663          	bltu	a3,s3,15f0 <main+0x65c>
            out[pos * 2U + c] = v;
    15c8:	00a70023          	sb	a0,0(a4)
            int8_t v = in[i0 * 2U + c];
    15cc:	00178583          	lb	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    15d0:	00160613          	addi	a2,a2,1
    15d4:	014686b3          	add	a3,a3,s4
            out[pos * 2U + c] = v;
    15d8:	00b700a3          	sb	a1,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    15dc:	010787b3          	add	a5,a5,a6
    15e0:	04967e63          	bgeu	a2,s1,163c <main+0x6a8>
            int8_t v = in[i0 * 2U + c];
    15e4:	00078503          	lb	a0,0(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    15e8:	00270713          	addi	a4,a4,2
            if (has_next) {
    15ec:	fd36fee3          	bgeu	a3,s3,15c8 <main+0x634>
                if (v1 > v) v = v1;
    15f0:	0027c583          	lbu	a1,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    15f4:	00160613          	addi	a2,a2,1
    15f8:	014686b3          	add	a3,a3,s4
                if (v1 > v) v = v1;
    15fc:	01859893          	slli	a7,a1,0x18
    1600:	4188d893          	srai	a7,a7,0x18
    1604:	00a8d463          	bge	a7,a0,160c <main+0x678>
    1608:	00050593          	mv	a1,a0
            out[pos * 2U + c] = v;
    160c:	00b70023          	sb	a1,0(a4)
                if (v1 > v) v = v1;
    1610:	0037c503          	lbu	a0,3(a5)
    1614:	0017c583          	lbu	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1618:	010787b3          	add	a5,a5,a6
                if (v1 > v) v = v1;
    161c:	01851893          	slli	a7,a0,0x18
    1620:	01859313          	slli	t1,a1,0x18
    1624:	4188d893          	srai	a7,a7,0x18
    1628:	41835313          	srai	t1,t1,0x18
    162c:	01135463          	bge	t1,a7,1634 <main+0x6a0>
    1630:	00050593          	mv	a1,a0
            out[pos * 2U + c] = v;
    1634:	00b700a3          	sb	a1,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1638:	fa9666e3          	bltu	a2,s1,15e4 <main+0x650>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    163c:	05812703          	lw	a4,88(sp)
    1640:	01812683          	lw	a3,24(sp)
    1644:	3c6ef7b7          	lui	a5,0x3c6ef
    1648:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    164c:	02d70733          	mul	a4,a4,a3
    1650:	00f70733          	add	a4,a4,a5
    1654:	02d706b3          	mul	a3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1658:	01475713          	srli	a4,a4,0x14
    165c:	80070f93          	addi	t6,a4,-2048
    1660:	01012703          	lw	a4,16(sp)
    1664:	01f72023          	sw	t6,0(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1668:	01812703          	lw	a4,24(sp)
    166c:	00f686b3          	add	a3,a3,a5
    1670:	02e68733          	mul	a4,a3,a4
    1674:	00269813          	slli	a6,a3,0x2
    1678:	01812683          	lw	a3,24(sp)
    167c:	00285813          	srli	a6,a6,0x2
    1680:	01586833          	or	a6,a6,s5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1684:	010da023          	sw	a6,0(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1688:	00f70733          	add	a4,a4,a5
    168c:	02d70633          	mul	a2,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1690:	01875693          	srli	a3,a4,0x18
    1694:	01412703          	lw	a4,20(sp)
    1698:	0076f693          	andi	a3,a3,7
    169c:	00568693          	addi	a3,a3,5
    16a0:	00d72023          	sw	a3,0(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16a4:	01812703          	lw	a4,24(sp)
    16a8:	00f60633          	add	a2,a2,a5
    16ac:	02e60733          	mul	a4,a2,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    16b0:	01465613          	srli	a2,a2,0x14
    16b4:	80060293          	addi	t0,a2,-2048
    16b8:	01012603          	lw	a2,16(sp)
    16bc:	00562223          	sw	t0,4(a2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16c0:	01812603          	lw	a2,24(sp)
    16c4:	00f70733          	add	a4,a4,a5
    16c8:	02c70633          	mul	a2,a4,a2
    16cc:	00271893          	slli	a7,a4,0x2
    16d0:	0028d893          	srli	a7,a7,0x2
    16d4:	0158e8b3          	or	a7,a7,s5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    16d8:	011da223          	sw	a7,4(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16dc:	00f607b3          	add	a5,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    16e0:	0187d313          	srli	t1,a5,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16e4:	04f12c23          	sw	a5,88(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    16e8:	01412783          	lw	a5,20(sp)
    16ec:	00737313          	andi	t1,t1,7
    16f0:	00530313          	addi	t1,t1,5 # 3b000005 <__neorv32_ram_size+0x3aff0005>
    16f4:	0067a223          	sw	t1,4(a5)
    for (uint32_t pos = 0; pos < len; ++pos) {
    16f8:	10098063          	beqz	s3,17f8 <main+0x864>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    16fc:	00100793          	li	a5,1
    1700:	00d793b3          	sll	t2,a5,a3
    1704:	00679e33          	sll	t3,a5,t1
    1708:	fff38393          	addi	t2,t2,-1
    170c:	fffe0e13          	addi	t3,t3,-1
    1710:	00199b93          	slli	s7,s3,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1714:	0013dc93          	srli	s9,t2,0x1
    1718:	001e5c13          	srli	s8,t3,0x1
    171c:	012b8bb3          	add	s7,s7,s2
    1720:	00090593          	mv	a1,s2
    1724:	000b0513          	mv	a0,s6
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1728:	08000d13          	li	s10,128
    172c:	03412623          	sw	s4,44(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1730:	00058603          	lb	a2,0(a1)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1734:	00000e93          	li	t4,0
    1738:	00000a13          	li	s4,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    173c:	00461613          	slli	a2,a2,0x4
    const int32_t corrected = raw + q_bias[ch];
    1740:	01f60633          	add	a2,a2,t6
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1744:	03060733          	mul	a4,a2,a6
    1748:	03061633          	mulh	a2,a2,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    174c:	015707b3          	add	a5,a4,s5
    1750:	00e7b733          	sltu	a4,a5,a4
    1754:	01f7d793          	srli	a5,a5,0x1f
    1758:	00c70733          	add	a4,a4,a2
    175c:	00171713          	slli	a4,a4,0x1
    1760:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1764:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1768:	00f3f633          	and	a2,t2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    176c:	01970733          	add	a4,a4,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1770:	00c73733          	sltu	a4,a4,a2
    1774:	40d7d7b3          	sra	a5,a5,a3
    1778:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    177c:	00074863          	bltz	a4,178c <main+0x7f8>
    1780:	07f00a13          	li	s4,127
    1784:	01a70463          	beq	a4,s10,178c <main+0x7f8>
    1788:	00070a13          	mv	s4,a4
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    178c:	01450023          	sb	s4,0(a0)
    1790:	00158603          	lb	a2,1(a1)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1794:	00258593          	addi	a1,a1,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1798:	00461613          	slli	a2,a2,0x4
    const int32_t corrected = raw + q_bias[ch];
    179c:	00560633          	add	a2,a2,t0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    17a0:	03160733          	mul	a4,a2,a7
    17a4:	03161633          	mulh	a2,a2,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    17a8:	015707b3          	add	a5,a4,s5
    17ac:	00e7b733          	sltu	a4,a5,a4
    17b0:	01f7d793          	srli	a5,a5,0x1f
    17b4:	00c70733          	add	a4,a4,a2
    17b8:	00171713          	slli	a4,a4,0x1
    17bc:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    17c0:	01f7d613          	srli	a2,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    17c4:	00fe7733          	and	a4,t3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    17c8:	01860633          	add	a2,a2,s8
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    17cc:	00e63733          	sltu	a4,a2,a4
    17d0:	4067d7b3          	sra	a5,a5,t1
    17d4:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    17d8:	0007c863          	bltz	a5,17e8 <main+0x854>
    17dc:	07f00e93          	li	t4,127
    17e0:	01a78463          	beq	a5,s10,17e8 <main+0x854>
    17e4:	00078e93          	mv	t4,a5
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    17e8:	01d500a3          	sb	t4,1(a0)
    for (uint32_t pos = 0; pos < len; ++pos) {
    17ec:	00250513          	addi	a0,a0,2
    17f0:	f57590e3          	bne	a1,s7,1730 <main+0x79c>
    17f4:	02c12a03          	lw	s4,44(sp)
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    17f8:	05c10813          	addi	a6,sp,92
    17fc:	00000793          	li	a5,0
    1800:	00100713          	li	a4,1
    1804:	00098693          	mv	a3,s3
    1808:	00090613          	mv	a2,s2
    180c:	000b0593          	mv	a1,s6
    1810:	05810513          	addi	a0,sp,88
    1814:	03e12623          	sw	t5,44(sp)
    1818:	bb8ff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    181c:	be0518e3          	bnez	a0,140c <main+0x478>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    1820:	05c10813          	addi	a6,sp,92
    1824:	f8000793          	li	a5,-128
    1828:	00100713          	li	a4,1
    182c:	00098693          	mv	a3,s3
    1830:	000b0613          	mv	a2,s6
    1834:	00090593          	mv	a1,s2
    1838:	05810513          	addi	a0,sp,88
    183c:	b94ff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    1840:	bc0516e3          	bnez	a0,140c <main+0x478>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1844:	02c12f03          	lw	t5,44(sp)
    1848:	080f1463          	bnez	t5,18d0 <main+0x93c>
    184c:	02812683          	lw	a3,40(sp)
            out[pos * 2U] = in[i0 * 2U];
    1850:	000b0793          	mv	a5,s6
    1854:	00078603          	lb	a2,0(a5)
    1858:	001a1593          	slli	a1,s4,0x1
    185c:	00090713          	mv	a4,s2
        if (i0 + 1U < len_in) {
    1860:	0336e663          	bltu	a3,s3,188c <main+0x8f8>
            out[pos * 2U] = in[i0 * 2U];
    1864:	00c70023          	sb	a2,0(a4)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
    1868:	00178603          	lb	a2,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    186c:	00140413          	addi	s0,s0,1
    1870:	014686b3          	add	a3,a3,s4
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1874:	00c700a3          	sb	a2,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1878:	00b787b3          	add	a5,a5,a1
    187c:	04947a63          	bgeu	s0,s1,18d0 <main+0x93c>
            out[pos * 2U] = in[i0 * 2U];
    1880:	00078603          	lb	a2,0(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1884:	00270713          	addi	a4,a4,2
        if (i0 + 1U < len_in) {
    1888:	fd36fee3          	bgeu	a3,s3,1864 <main+0x8d0>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    188c:	00278503          	lb	a0,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1890:	00140413          	addi	s0,s0,1
    1894:	014686b3          	add	a3,a3,s4
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1898:	00c50533          	add	a0,a0,a2
    189c:	01f55613          	srli	a2,a0,0x1f
    18a0:	00a60633          	add	a2,a2,a0
    18a4:	40165613          	srai	a2,a2,0x1
    18a8:	00c70023          	sb	a2,0(a4)
    18ac:	00378603          	lb	a2,3(a5)
    18b0:	00178503          	lb	a0,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    18b4:	00b787b3          	add	a5,a5,a1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    18b8:	00c50533          	add	a0,a0,a2
    18bc:	01f55613          	srli	a2,a0,0x1f
    18c0:	00a60633          	add	a2,a2,a0
    18c4:	40165613          	srai	a2,a2,0x1
    18c8:	00c700a3          	sb	a2,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    18cc:	fa946ae3          	bltu	s0,s1,1880 <main+0x8ec>
    uint32_t hash = UINT32_C(2166136261);
    18d0:	811ca7b7          	lui	a5,0x811ca
        residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, next_len * 2U);
    18d4:	00149313          	slli	t1,s1,0x1
    uint32_t hash = UINT32_C(2166136261);
    18d8:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    for (uint32_t i = 0; i < count; ++i) {
    18dc:	0c030e63          	beqz	t1,19b8 <main+0xa24>
    18e0:	01c12583          	lw	a1,28(sp)
    18e4:	00090613          	mv	a2,s2
    18e8:	000b0693          	mv	a3,s6
    18ec:	01230eb3          	add	t4,t1,s2
    18f0:	000b0513          	mv	a0,s6
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    18f4:	3b0008b7          	lui	a7,0x3b000
    18f8:	45000837          	lui	a6,0x45000
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    18fc:	07f00e13          	li	t3,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1900:	00058f83          	lb	t6,0(a1)
    1904:	00060f03          	lb	t5,0(a2)
    for (uint32_t i = 0; i < count; ++i) {
    1908:	00158593          	addi	a1,a1,1
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    190c:	41ffd793          	srai	a5,t6,0x1f
    1910:	010fd713          	srli	a4,t6,0x10
    1914:	01079793          	slli	a5,a5,0x10
    1918:	00f707b3          	add	a5,a4,a5
    191c:	41ff5713          	srai	a4,t5,0x1f
    1920:	010f5293          	srli	t0,t5,0x10
    1924:	01071713          	slli	a4,a4,0x10
    1928:	00e28733          	add	a4,t0,a4
    192c:	010f9f93          	slli	t6,t6,0x10
    1930:	010f1f13          	slli	t5,t5,0x10
    1934:	030f3f33          	mulhu	t5,t5,a6
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1938:	000082b7          	lui	t0,0x8
    for (uint32_t i = 0; i < count; ++i) {
    193c:	00160613          	addi	a2,a2,1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1940:	fff28293          	addi	t0,t0,-1 # 7fff <__crt0_copy_data_src_begin+0x4c53>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1944:	031787b3          	mul	a5,a5,a7
    1948:	031fbfb3          	mulhu	t6,t6,a7
    194c:	03070733          	mul	a4,a4,a6
    1950:	01f787b3          	add	a5,a5,t6
    1954:	01e70733          	add	a4,a4,t5
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
    1958:	00e787b3          	add	a5,a5,a4
    195c:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1960:	01079f13          	slli	t5,a5,0x10
    1964:	4107d713          	srai	a4,a5,0x10
    1968:	010f5f13          	srli	t5,t5,0x10
    196c:	0007d463          	bgez	a5,1974 <main+0x9e0>
    1970:	000082b7          	lui	t0,0x8
    1974:	01e2b7b3          	sltu	a5,t0,t5
    1978:	00e787b3          	add	a5,a5,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    197c:	00fe5463          	bge	t3,a5,1984 <main+0x9f0>
    1980:	07f00793          	li	a5,127
    1984:	00f50023          	sb	a5,0(a0)
    for (uint32_t i = 0; i < count; ++i) {
    1988:	00150513          	addi	a0,a0,1
    198c:	f6ce9ae3          	bne	t4,a2,1900 <main+0x96c>
    uint32_t hash = UINT32_C(2166136261);
    1990:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1994:	01000637          	lui	a2,0x1000
    1998:	006b0333          	add	t1,s6,t1
    uint32_t hash = UINT32_C(2166136261);
    199c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    19a0:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    19a4:	0006c703          	lbu	a4,0(a3)
    for (uint32_t i = 0; i < count; ++i)
    19a8:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    19ac:	00f747b3          	xor	a5,a4,a5
    19b0:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    19b4:	fed318e3          	bne	t1,a3,19a4 <main+0xa10>
    for (uint32_t b = 0; b < 8U; ++b) {
    19b8:	02012703          	lw	a4,32(sp)
    19bc:	00170713          	addi	a4,a4,1
    19c0:	02e12023          	sw	a4,32(sp)
        stage_xor ^= fnv1a(p_main->bytes, cur_len * 2U);
    19c4:	02412703          	lw	a4,36(sp)
    19c8:	00f747b3          	xor	a5,a4,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    19cc:	02012703          	lw	a4,32(sp)
        stage_xor ^= fnv1a(p_main->bytes, cur_len * 2U);
    19d0:	02f12223          	sw	a5,36(sp)
    for (uint32_t b = 0; b < 8U; ++b) {
    19d4:	00800793          	li	a5,8
    19d8:	04f70863          	beq	a4,a5,1a28 <main+0xa94>
    19dc:	000b0793          	mv	a5,s6
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    19e0:	02812a03          	lw	s4,40(sp)
    for (uint32_t b = 0; b < 8U; ++b) {
    19e4:	00090b13          	mv	s6,s2
    19e8:	00048993          	mv	s3,s1
    19ec:	00078913          	mv	s2,a5
    19f0:	ba5ff06f          	j	1594 <main+0x600>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
    19f4:	f0001537          	lui	a0,0xf0001
    19f8:	00ba85b3          	add	a1,s5,a1
    19fc:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
    1a00:	01012c23          	sw	a6,24(sp)
    1a04:	fbcfe0ef          	jal	1c0 <copy_words>
    1a08:	01812803          	lw	a6,24(sp)
    1a0c:	ff8ff06f          	j	1204 <main+0x270>
        LOG("AFIB_E2E_ERROR,RED1\n");
    1a10:	000035b7          	lui	a1,0x3
    1a14:	fff50537          	lui	a0,0xfff50
    1a18:	e5c58593          	addi	a1,a1,-420 # 2e5c <__fini_array_end+0x58>
    1a1c:	320010ef          	jal	2d3c <neorv32_uart_printf>
        return 1;
    1a20:	00100513          	li	a0,1
    1a24:	9e9ff06f          	j	140c <main+0x478>
    sw_red1 = cycle() - tc0;
    1a28:	03412683          	lw	a3,52(sp)
    1a2c:	03812703          	lw	a4,56(sp)
    1a30:	000b0313          	mv	t1,s6
    1a34:	03c12c03          	lw	s8,60(sp)
    1a38:	04412c83          	lw	s9,68(sp)
    1a3c:	04812483          	lw	s1,72(sp)
    1a40:	04c12b83          	lw	s7,76(sp)
    1a44:	04012b03          	lw	s6,64(sp)
    1a48:	05812783          	lw	a5,88(sp)
    for (uint32_t c = 0; c < ch; ++c) {
    1a4c:	02012803          	lw	a6,32(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a50:	001965b7          	lui	a1,0x196
    1a54:	3c6ef637          	lui	a2,0x3c6ef
    sw_red1 = cycle() - tc0;
    1a58:	40d70d33          	sub	s10,a4,a3
    1a5c:	00090e13          	mv	t3,s2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a60:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1a64:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    sw_red1 = cycle() - tc0;
    1a68:	00000693          	li	a3,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1a6c:	40000537          	lui	a0,0x40000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a70:	02b787b3          	mul	a5,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a74:	01012703          	lw	a4,16(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1a78:	00dd8eb3          	add	t4,s11,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a7c:	00d70f33          	add	t5,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1a80:	01412703          	lw	a4,20(sp)
    1a84:	00d708b3          	add	a7,a4,a3
    for (uint32_t c = 0; c < ch; ++c) {
    1a88:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a8c:	00c787b3          	add	a5,a5,a2
    1a90:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a94:	0147d793          	srli	a5,a5,0x14
    1a98:	80078793          	addi	a5,a5,-2048
    1a9c:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1aa0:	00c70733          	add	a4,a4,a2
    1aa4:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1aa8:	00271713          	slli	a4,a4,0x2
    1aac:	00275713          	srli	a4,a4,0x2
    1ab0:	00a76733          	or	a4,a4,a0
    1ab4:	00eea023          	sw	a4,0(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ab8:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1abc:	0187d713          	srli	a4,a5,0x18
    1ac0:	00777713          	andi	a4,a4,7
    1ac4:	00570713          	addi	a4,a4,5
    1ac8:	00e8a023          	sw	a4,0(a7) # 3b000000 <__neorv32_ram_size+0x3aff0000>
    for (uint32_t c = 0; c < ch; ++c) {
    1acc:	fb0692e3          	bne	a3,a6,1a70 <main+0xadc>
    1ad0:	04f12c23          	sw	a5,88(sp)
    const uint32_t shift = q_shift[ch];
    1ad4:	01412783          	lw	a5,20(sp)
    const int32_t corrected = raw + q_bias[ch];
    1ad8:	01012683          	lw	a3,16(sp)
    1adc:	00030613          	mv	a2,t1
    const uint32_t shift = q_shift[ch];
    1ae0:	0007af83          	lw	t6,0(a5)
    1ae4:	0047af03          	lw	t5,4(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1ae8:	00100793          	li	a5,1
    1aec:	01f79733          	sll	a4,a5,t6
    1af0:	01e797b3          	sll	a5,a5,t5
    1af4:	fff70313          	addi	t1,a4,-1
    1af8:	fff78513          	addi	a0,a5,-1
    const int32_t corrected = raw + q_bias[ch];
    1afc:	0006a383          	lw	t2,0(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1b00:	000dae83          	lw	t4,0(s11)
    const int32_t corrected = raw + q_bias[ch];
    1b04:	0046a283          	lw	t0,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1b08:	004da883          	lw	a7,4(s11)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1b0c:	00135913          	srli	s2,t1,0x1
    1b10:	00155993          	srli	s3,a0,0x1
    1b14:	40260a13          	addi	s4,a2,1026
    1b18:	000e0593          	mv	a1,t3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1b1c:	40000837          	lui	a6,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1b20:	07f00a93          	li	s5,127
    1b24:	0700006f          	j	1b94 <main+0xc00>
    1b28:	00078413          	mv	s0,a5
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1b2c:	00858023          	sb	s0,0(a1)
    1b30:	00160683          	lb	a3,1(a2)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1b34:	00000413          	li	s0,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1b38:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    1b3c:	005686b3          	add	a3,a3,t0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1b40:	03168733          	mul	a4,a3,a7
    1b44:	031696b3          	mulh	a3,a3,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1b48:	010707b3          	add	a5,a4,a6
    1b4c:	00e7b733          	sltu	a4,a5,a4
    1b50:	01f7d793          	srli	a5,a5,0x1f
    1b54:	00d70733          	add	a4,a4,a3
    1b58:	00171713          	slli	a4,a4,0x1
    1b5c:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1b60:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1b64:	00f57733          	and	a4,a0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1b68:	013686b3          	add	a3,a3,s3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1b6c:	00e6b733          	sltu	a4,a3,a4
    1b70:	41e7d7b3          	sra	a5,a5,t5
    1b74:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1b78:	0007c663          	bltz	a5,1b84 <main+0xbf0>
    1b7c:	06fac863          	blt	s5,a5,1bec <main+0xc58>
    1b80:	00078413          	mv	s0,a5
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1b84:	008580a3          	sb	s0,1(a1)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1b88:	00260613          	addi	a2,a2,2
    1b8c:	00258593          	addi	a1,a1,2
    1b90:	07460263          	beq	a2,s4,1bf4 <main+0xc60>
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1b94:	00060683          	lb	a3,0(a2)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1b98:	00000413          	li	s0,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1b9c:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    1ba0:	007686b3          	add	a3,a3,t2
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1ba4:	03d68733          	mul	a4,a3,t4
    1ba8:	03d696b3          	mulh	a3,a3,t4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1bac:	010707b3          	add	a5,a4,a6
    1bb0:	00e7b733          	sltu	a4,a5,a4
    1bb4:	01f7d793          	srli	a5,a5,0x1f
    1bb8:	00d70733          	add	a4,a4,a3
    1bbc:	00171713          	slli	a4,a4,0x1
    1bc0:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1bc4:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1bc8:	00f37733          	and	a4,t1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1bcc:	012686b3          	add	a3,a3,s2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1bd0:	00e6b733          	sltu	a4,a3,a4
    1bd4:	41f7d7b3          	sra	a5,a5,t6
    1bd8:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1bdc:	f407c8e3          	bltz	a5,1b2c <main+0xb98>
    1be0:	f4fad4e3          	bge	s5,a5,1b28 <main+0xb94>
    1be4:	07f00413          	li	s0,127
    1be8:	f45ff06f          	j	1b2c <main+0xb98>
    1bec:	07f00413          	li	s0,127
    1bf0:	f95ff06f          	j	1b84 <main+0xbf0>
    1bf4:	80000737          	lui	a4,0x80000
    1bf8:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
    1bfc:	05812783          	lw	a5,88(sp)
    1c00:	40768513          	addi	a0,a3,1031
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c04:	001965b7          	lui	a1,0x196
    1c08:	3c6ef637          	lui	a2,0x3c6ef
    1c0c:	7ff50513          	addi	a0,a0,2047 # 400007ff <__neorv32_ram_size+0x3fff07ff>
    1c10:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1c14:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t pos = 0; pos < len; ++pos) {
    1c18:	00068713          	mv	a4,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c1c:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    1c20:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c24:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1c28:	0187d693          	srli	a3,a5,0x18
    1c2c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1c30:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1c34:	fee514e3          	bne	a0,a4,1c1c <main+0xc88>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c38:	00196637          	lui	a2,0x196
    1c3c:	3c6ef6b7          	lui	a3,0x3c6ef
    1c40:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1c44:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t i = 0; i < count; ++i)
    1c48:	00000713          	li	a4,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c4c:	40000537          	lui	a0,0x40000
    for (uint32_t c = 0; c < ch; ++c) {
    1c50:	00c00593          	li	a1,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c54:	02c787b3          	mul	a5,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1c58:	01012803          	lw	a6,16(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c5c:	00ed8333          	add	t1,s11,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1c60:	00e80eb3          	add	t4,a6,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1c64:	01412803          	lw	a6,20(sp)
    1c68:	00e808b3          	add	a7,a6,a4
    for (uint32_t c = 0; c < ch; ++c) {
    1c6c:	00470713          	addi	a4,a4,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c70:	00d787b3          	add	a5,a5,a3
    1c74:	02c78833          	mul	a6,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1c78:	0147d793          	srli	a5,a5,0x14
    1c7c:	80078793          	addi	a5,a5,-2048
    1c80:	00fea023          	sw	a5,0(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c84:	00d80833          	add	a6,a6,a3
    1c88:	02c807b3          	mul	a5,a6,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c8c:	00281813          	slli	a6,a6,0x2
    1c90:	00285813          	srli	a6,a6,0x2
    1c94:	00a86833          	or	a6,a6,a0
    1c98:	01032023          	sw	a6,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c9c:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1ca0:	0187d813          	srli	a6,a5,0x18
    1ca4:	00787813          	andi	a6,a6,7
    1ca8:	00580813          	addi	a6,a6,5 # 40000005 <__neorv32_ram_size+0x3fff0005>
    1cac:	0108a023          	sw	a6,0(a7)
    for (uint32_t c = 0; c < ch; ++c) {
    1cb0:	fab712e3          	bne	a4,a1,1c54 <main+0xcc0>
    1cb4:	01012f03          	lw	t5,16(sp)
    1cb8:	01412303          	lw	t1,20(sp)
    for (uint32_t c = 0; c < 3U; ++c) {
    1cbc:	000018b7          	lui	a7,0x1
    1cc0:	04f12c23          	sw	a5,88(sp)
    1cc4:	000d8e93          	mv	t4,s11
    1cc8:	c0688893          	addi	a7,a7,-1018 # c06 <run_conv_layer.constprop.0+0x36>
    1ccc:	05410813          	addi	a6,sp,84
    for (uint32_t c = 0; c < ch; ++c) {
    1cd0:	00000513          	li	a0,0
    1cd4:	402e0713          	addi	a4,t3,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1cd8:	400003b7          	lui	t2,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1cdc:	00100913          	li	s2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1ce0:	f8000993          	li	s3,-128
    1ce4:	07f00a13          	li	s4,127
        for (uint32_t i = 0; i < flat_len; ++i)
    1ce8:	800007b7          	lui	a5,0x80000
    1cec:	02478793          	addi	a5,a5,36 # 80000024 <w_buf>
    1cf0:	00f50633          	add	a2,a0,a5
        int32_t sum = 0;
    1cf4:	00000593          	li	a1,0
    for (uint32_t c = 0; c < ch; ++c) {
    1cf8:	000e0793          	mv	a5,t3
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1cfc:	00078683          	lb	a3,0(a5)
    1d00:	00060f83          	lb	t6,0(a2)
        for (uint32_t i = 0; i < flat_len; ++i)
    1d04:	00178793          	addi	a5,a5,1
    1d08:	00160613          	addi	a2,a2,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1d0c:	03f686b3          	mul	a3,a3,t6
    1d10:	00d585b3          	add	a1,a1,a3
        for (uint32_t i = 0; i < flat_len; ++i)
    1d14:	fef714e3          	bne	a4,a5,1cfc <main+0xd68>
    const int32_t corrected = raw + q_bias[ch];
    1d18:	000f2683          	lw	a3,0(t5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1d1c:	000ea783          	lw	a5,0(t4)
    const uint32_t shift = q_shift[ch];
    1d20:	00032283          	lw	t0,0(t1)
    const int32_t corrected = raw + q_bias[ch];
    1d24:	00d585b3          	add	a1,a1,a3
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1d28:	02f58633          	mul	a2,a1,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1d2c:	00591fb3          	sll	t6,s2,t0
    1d30:	ffff8f93          	addi	t6,t6,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1d34:	001fd693          	srli	a3,t6,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1d38:	f8000413          	li	s0,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1d3c:	02f595b3          	mulh	a1,a1,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1d40:	007607b3          	add	a5,a2,t2
    1d44:	00c7b633          	sltu	a2,a5,a2
    1d48:	01f7d793          	srli	a5,a5,0x1f
    1d4c:	00b60633          	add	a2,a2,a1
    1d50:	00161613          	slli	a2,a2,0x1
    1d54:	00f607b3          	add	a5,a2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1d58:	01f7d613          	srli	a2,a5,0x1f
    1d5c:	00c686b3          	add	a3,a3,a2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1d60:	00ffffb3          	and	t6,t6,a5
    1d64:	4057d633          	sra	a2,a5,t0
    1d68:	01f6b7b3          	sltu	a5,a3,t6
    1d6c:	00c787b3          	add	a5,a5,a2
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1d70:	0137c663          	blt	a5,s3,1d7c <main+0xde8>
    1d74:	0efa4463          	blt	s4,a5,1e5c <main+0xec8>
    1d78:	00078413          	mv	s0,a5
        out[c] = requant_sample(sum, c, -128);
    1d7c:	00880023          	sb	s0,0(a6)
    for (uint32_t c = 0; c < 3U; ++c) {
    1d80:	40250513          	addi	a0,a0,1026 # 40000402 <__neorv32_ram_size+0x3fff0402>
    1d84:	00180813          	addi	a6,a6,1
    1d88:	004f0f13          	addi	t5,t5,4
    1d8c:	004e8e93          	addi	t4,t4,4
    1d90:	00430313          	addi	t1,t1,4
    1d94:	f5151ae3          	bne	a0,a7,1ce8 <main+0xd54>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1d98:	b00027f3          	csrr	a5,mcycle
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1d9c:	03412703          	lw	a4,52(sp)
    1da0:	03012683          	lw	a3,48(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1da4:	05414503          	lbu	a0,84(sp)
    1da8:	01000937          	lui	s2,0x1000
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1dac:	40d70433          	sub	s0,a4,a3
    1db0:	03812703          	lw	a4,56(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1db4:	19390913          	addi	s2,s2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1db8:	05514803          	lbu	a6,85(sp)
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1dbc:	40e40433          	sub	s0,s0,a4
    1dc0:	00f40433          	add	s0,s0,a5
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1dc4:	811ca7b7          	lui	a5,0x811ca
    1dc8:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1dcc:	00f54533          	xor	a0,a0,a5
    1dd0:	03250533          	mul	a0,a0,s2
    1dd4:	05614883          	lbu	a7,86(sp)
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1dd8:	000035b7          	lui	a1,0x3
    1ddc:	00048793          	mv	a5,s1
    1de0:	000b0713          	mv	a4,s6
    1de4:	000b8693          	mv	a3,s7
    1de8:	000d0613          	mv	a2,s10
    1dec:	e0458593          	addi	a1,a1,-508 # 2e04 <__fini_array_end>
    const uint32_t non_conv = total_e2e - conv_cyc;
    1df0:	05c12983          	lw	s3,92(sp)
    return h_red1_hw != h_red1_sw;
    1df4:	419c0c33          	sub	s8,s8,s9
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1df8:	01054533          	xor	a0,a0,a6
    1dfc:	03250833          	mul	a6,a0,s2
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1e00:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e04:	0108c4b3          	xor	s1,a7,a6
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1e08:	735000ef          	jal	2d3c <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e0c:	03248533          	mul	a0,s1,s2
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    1e10:	02412783          	lw	a5,36(sp)
    1e14:	05610883          	lb	a7,86(sp)
    1e18:	05510803          	lb	a6,85(sp)
    1e1c:	00f12223          	sw	a5,4(sp)
    1e20:	05410783          	lb	a5,84(sp)
    1e24:	000035b7          	lui	a1,0x3
    1e28:	41340733          	sub	a4,s0,s3
    1e2c:	00098693          	mv	a3,s3
    1e30:	00040613          	mv	a2,s0
    1e34:	e2058593          	addi	a1,a1,-480 # 2e20 <__fini_array_end+0x1c>
    1e38:	00a12023          	sw	a0,0(sp)
    1e3c:	fff50537          	lui	a0,0xfff50
    1e40:	6fd000ef          	jal	2d3c <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    1e44:	000035b7          	lui	a1,0x3
    1e48:	fff50537          	lui	a0,0xfff50
    1e4c:	e4c58593          	addi	a1,a1,-436 # 2e4c <__fini_array_end+0x48>
    1e50:	6ed000ef          	jal	2d3c <neorv32_uart_printf>
    return h_red1_hw != h_red1_sw;
    1e54:	01803533          	snez	a0,s8
    1e58:	db4ff06f          	j	140c <main+0x478>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1e5c:	07f00413          	li	s0,127
    1e60:	f1dff06f          	j	1d7c <main+0xde8>

00001e64 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1e64:	000037b7          	lui	a5,0x3
    1e68:	e7478793          	addi	a5,a5,-396 # 2e74 <__fini_array_end+0x70>
    1e6c:	0047a683          	lw	a3,4(a5)
    1e70:	0087a703          	lw	a4,8(a5)
    1e74:	0007a803          	lw	a6,0(a5)
    1e78:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1e7c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1e80:	00d12823          	sw	a3,16(sp)
    1e84:	00e12a23          	sw	a4,20(sp)
    1e88:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1e8c:	00012e23          	sw	zero,28(sp)
    1e90:	02012023          	sw	zero,32(sp)
    1e94:	02012223          	sw	zero,36(sp)
    1e98:	02012423          	sw	zero,40(sp)
    1e9c:	02012623          	sw	zero,44(sp)
    1ea0:	02012823          	sw	zero,48(sp)
    1ea4:	02012a23          	sw	zero,52(sp)
    1ea8:	02012c23          	sw	zero,56(sp)
    1eac:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1eb0:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1eb4:	ffe60693          	addi	a3,a2,-2
    1eb8:	00e00793          	li	a5,14
    1ebc:	03f10713          	addi	a4,sp,63
    1ec0:	04d7e263          	bltu	a5,a3,1f04 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1ec4:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1ec8:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1ecc:	00058693          	mv	a3,a1
    num /= base;
    1ed0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1ed4:	00f107b3          	add	a5,sp,a5
    1ed8:	00c7c783          	lbu	a5,12(a5)
    1edc:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1ee0:	fec6f2e3          	bgeu	a3,a2,1ec4 <neorv32_aux_itoa+0x60>
    1ee4:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1ee8:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1eec:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1ef0:	00070663          	beqz	a4,1efc <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1ef4:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1ef8:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1efc:	04010713          	addi	a4,sp,64
    1f00:	fef714e3          	bne	a4,a5,1ee8 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1f04:	00050023          	sb	zero,0(a0)
}
    1f08:	04010113          	addi	sp,sp,64
    1f0c:	00008067          	ret

00001f10 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1f10:	34011073          	csrw	mscratch,sp
    1f14:	f8010113          	addi	sp,sp,-128
    1f18:	00112223          	sw	ra,4(sp)
    1f1c:	340110f3          	csrrw	ra,mscratch,sp
    1f20:	00112423          	sw	ra,8(sp)
    1f24:	00312623          	sw	gp,12(sp)
    1f28:	00412823          	sw	tp,16(sp)
    1f2c:	00512a23          	sw	t0,20(sp)
    1f30:	00612c23          	sw	t1,24(sp)
    1f34:	00712e23          	sw	t2,28(sp)
    1f38:	02812023          	sw	s0,32(sp)
    1f3c:	02912223          	sw	s1,36(sp)
    1f40:	02a12423          	sw	a0,40(sp)
    1f44:	02b12623          	sw	a1,44(sp)
    1f48:	02c12823          	sw	a2,48(sp)
    1f4c:	02d12a23          	sw	a3,52(sp)
    1f50:	02e12c23          	sw	a4,56(sp)
    1f54:	02f12e23          	sw	a5,60(sp)
    1f58:	05012023          	sw	a6,64(sp)
    1f5c:	05112223          	sw	a7,68(sp)
    1f60:	05212423          	sw	s2,72(sp)
    1f64:	05312623          	sw	s3,76(sp)
    1f68:	05412823          	sw	s4,80(sp)
    1f6c:	05512a23          	sw	s5,84(sp)
    1f70:	05612c23          	sw	s6,88(sp)
    1f74:	05712e23          	sw	s7,92(sp)
    1f78:	07812023          	sw	s8,96(sp)
    1f7c:	07912223          	sw	s9,100(sp)
    1f80:	07a12423          	sw	s10,104(sp)
    1f84:	07b12623          	sw	s11,108(sp)
    1f88:	07c12823          	sw	t3,112(sp)
    1f8c:	07d12a23          	sw	t4,116(sp)
    1f90:	07e12c23          	sw	t5,120(sp)
    1f94:	07f12e23          	sw	t6,124(sp)
    1f98:	34202573          	csrr	a0,mcause
    1f9c:	01855593          	srli	a1,a0,0x18
    1fa0:	01f57613          	andi	a2,a0,31
    1fa4:	00261613          	slli	a2,a2,0x2
    1fa8:	00b60633          	add	a2,a2,a1
    1fac:	80002517          	auipc	a0,0x80002
    1fb0:	c8c50513          	addi	a0,a0,-884 # 80003c38 <__neorv32_rte_vector_lut>
    1fb4:	00a60633          	add	a2,a2,a0
    1fb8:	00062603          	lw	a2,0(a2)
    1fbc:	000600e7          	jalr	a2
    1fc0:	34202573          	csrr	a0,mcause
    1fc4:	00054c63          	bltz	a0,1fdc <__neorv32_rte_core+0xcc>
    1fc8:	00100593          	li	a1,1
    1fcc:	00b50863          	beq	a0,a1,1fdc <__neorv32_rte_core+0xcc>
    1fd0:	341025f3          	csrr	a1,mepc
    1fd4:	00458513          	addi	a0,a1,4
    1fd8:	34151073          	csrw	mepc,a0
    1fdc:	00412083          	lw	ra,4(sp)
    1fe0:	00c12183          	lw	gp,12(sp)
    1fe4:	01012203          	lw	tp,16(sp)
    1fe8:	01412283          	lw	t0,20(sp)
    1fec:	01812303          	lw	t1,24(sp)
    1ff0:	01c12383          	lw	t2,28(sp)
    1ff4:	02012403          	lw	s0,32(sp)
    1ff8:	02412483          	lw	s1,36(sp)
    1ffc:	02812503          	lw	a0,40(sp)
    2000:	02c12583          	lw	a1,44(sp)
    2004:	03012603          	lw	a2,48(sp)
    2008:	03412683          	lw	a3,52(sp)
    200c:	03812703          	lw	a4,56(sp)
    2010:	03c12783          	lw	a5,60(sp)
    2014:	04012803          	lw	a6,64(sp)
    2018:	04412883          	lw	a7,68(sp)
    201c:	04812903          	lw	s2,72(sp)
    2020:	04c12983          	lw	s3,76(sp)
    2024:	05012a03          	lw	s4,80(sp)
    2028:	05412a83          	lw	s5,84(sp)
    202c:	05812b03          	lw	s6,88(sp)
    2030:	05c12b83          	lw	s7,92(sp)
    2034:	06012c03          	lw	s8,96(sp)
    2038:	06412c83          	lw	s9,100(sp)
    203c:	06812d03          	lw	s10,104(sp)
    2040:	06c12d83          	lw	s11,108(sp)
    2044:	07012e03          	lw	t3,112(sp)
    2048:	07412e83          	lw	t4,116(sp)
    204c:	07812f03          	lw	t5,120(sp)
    2050:	07c12f83          	lw	t6,124(sp)
    2054:	00812103          	lw	sp,8(sp)
    2058:	30200073          	mret

0000205c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    205c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2060:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    2064:	02112e23          	sw	ra,60(sp)
    2068:	02812c23          	sw	s0,56(sp)
    206c:	02912a23          	sw	s1,52(sp)
    2070:	03212823          	sw	s2,48(sp)
    2074:	03312623          	sw	s3,44(sp)
    2078:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    207c:	7f0000ef          	jal	286c <neorv32_uart_available>
    2080:	0c051463          	bnez	a0,2148 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2084:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2088:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    208c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2090:	08078e63          	beqz	a5,212c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2094:	7d8000ef          	jal	286c <neorv32_uart_available>
    2098:	0c051263          	bnez	a0,215c <__neorv32_rte_panic+0x100>
    209c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    20a0:	00b7d713          	srli	a4,a5,0xb
    20a4:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20a8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    20ac:	04070263          	beqz	a4,20f0 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20b0:	7bc000ef          	jal	286c <neorv32_uart_available>
    20b4:	0a051e63          	bnez	a0,2170 <__neorv32_rte_panic+0x114>
    20b8:	34202973          	csrr	s2,mcause
  switch (cause) {
    20bc:	00b00793          	li	a5,11
    20c0:	0527fa63          	bgeu	a5,s2,2114 <__neorv32_rte_panic+0xb8>
    20c4:	800007b7          	lui	a5,0x80000
    20c8:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    20cc:	00f907b3          	add	a5,s2,a5
    20d0:	01c00713          	li	a4,28
    20d4:	0af76863          	bltu	a4,a5,2184 <__neorv32_rte_panic+0x128>
    20d8:	00003737          	lui	a4,0x3
    20dc:	00279793          	slli	a5,a5,0x2
    20e0:	1ac70713          	addi	a4,a4,428 # 31ac <__fini_array_end+0x3a8>
    20e4:	00e787b3          	add	a5,a5,a4
    20e8:	0007a783          	lw	a5,0(a5)
    20ec:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20f0:	77c000ef          	jal	286c <neorv32_uart_available>
    20f4:	fc0502e3          	beqz	a0,20b8 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    20f8:	000035b7          	lui	a1,0x3
    20fc:	eb858593          	addi	a1,a1,-328 # 2eb8 <__fini_array_end+0xb4>
    2100:	fff50537          	lui	a0,0xfff50
    2104:	045000ef          	jal	2948 <neorv32_uart_puts>
    2108:	34202973          	csrr	s2,mcause
  switch (cause) {
    210c:	00b00793          	li	a5,11
    2110:	fb27eae3          	bltu	a5,s2,20c4 <__neorv32_rte_panic+0x68>
    2114:	00003737          	lui	a4,0x3
    2118:	22070713          	addi	a4,a4,544 # 3220 <__fini_array_end+0x41c>
    211c:	00291793          	slli	a5,s2,0x2
    2120:	00e787b3          	add	a5,a5,a4
    2124:	0007a783          	lw	a5,0(a5)
    2128:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    212c:	740000ef          	jal	286c <neorv32_uart_available>
    2130:	f60506e3          	beqz	a0,209c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    2134:	000035b7          	lui	a1,0x3
    2138:	eac58593          	addi	a1,a1,-340 # 2eac <__fini_array_end+0xa8>
    213c:	fff50537          	lui	a0,0xfff50
    2140:	009000ef          	jal	2948 <neorv32_uart_puts>
    2144:	f59ff06f          	j	209c <__neorv32_rte_panic+0x40>
    2148:	000035b7          	lui	a1,0x3
    214c:	e8858593          	addi	a1,a1,-376 # 2e88 <__fini_array_end+0x84>
    2150:	fff50537          	lui	a0,0xfff50
    2154:	7f4000ef          	jal	2948 <neorv32_uart_puts>
    2158:	f2dff06f          	j	2084 <__neorv32_rte_panic+0x28>
    215c:	000035b7          	lui	a1,0x3
    2160:	ea458593          	addi	a1,a1,-348 # 2ea4 <__fini_array_end+0xa0>
    2164:	fff50537          	lui	a0,0xfff50
    2168:	7e0000ef          	jal	2948 <neorv32_uart_puts>
    216c:	f31ff06f          	j	209c <__neorv32_rte_panic+0x40>
    2170:	000035b7          	lui	a1,0x3
    2174:	eb458593          	addi	a1,a1,-332 # 2eb4 <__fini_array_end+0xb0>
    2178:	fff50537          	lui	a0,0xfff50
    217c:	7cc000ef          	jal	2948 <neorv32_uart_puts>
    2180:	f39ff06f          	j	20b8 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2184:	fff50537          	lui	a0,0xfff50
    2188:	6e4000ef          	jal	286c <neorv32_uart_available>
    218c:	62051a63          	bnez	a0,27c0 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    2190:	00003437          	lui	s0,0x3
    2194:	19840413          	addi	s0,s0,408 # 3198 <__fini_array_end+0x394>
    2198:	00042583          	lw	a1,0(s0)
    219c:	00442603          	lw	a2,4(s0)
    21a0:	00842683          	lw	a3,8(s0)
    21a4:	00c42703          	lw	a4,12(s0)
    21a8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21ac:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    21b0:	00b12623          	sw	a1,12(sp)
    21b4:	00c12823          	sw	a2,16(sp)
    21b8:	00d12a23          	sw	a3,20(sp)
    21bc:	00e12c23          	sw	a4,24(sp)
    21c0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21c4:	6a8000ef          	jal	286c <neorv32_uart_available>
    21c8:	50051a63          	bnez	a0,26dc <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    21cc:	00100993          	li	s3,1
    21d0:	0480006f          	j	2218 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21d4:	fff50537          	lui	a0,0xfff50
    21d8:	00003437          	lui	s0,0x3
    21dc:	690000ef          	jal	286c <neorv32_uart_available>
    21e0:	19840413          	addi	s0,s0,408 # 3198 <__fini_array_end+0x394>
    21e4:	fe0504e3          	beqz	a0,21cc <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    21e8:	000035b7          	lui	a1,0x3
    21ec:	eec58593          	addi	a1,a1,-276 # 2eec <__fini_array_end+0xe8>
    21f0:	fff50537          	lui	a0,0xfff50
    21f4:	754000ef          	jal	2948 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    21f8:	00100993          	li	s3,1
    21fc:	01c0006f          	j	2218 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2200:	fff50537          	lui	a0,0xfff50
    2204:	668000ef          	jal	286c <neorv32_uart_available>
    2208:	5e051063          	bnez	a0,27e8 <__neorv32_rte_panic_halt+0x4a8>
    220c:	00003437          	lui	s0,0x3
    2210:	19840413          	addi	s0,s0,408 # 3198 <__fini_array_end+0x394>
  uint32_t fatal = 0;
    2214:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2218:	fff50537          	lui	a0,0xfff50
    221c:	650000ef          	jal	286c <neorv32_uart_available>
    2220:	56051263          	bnez	a0,2784 <__neorv32_rte_panic_halt+0x444>
    2224:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    2228:	00042583          	lw	a1,0(s0)
    222c:	00442603          	lw	a2,4(s0)
    2230:	00842683          	lw	a3,8(s0)
    2234:	00c42703          	lw	a4,12(s0)
    2238:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    223c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2240:	00b12623          	sw	a1,12(sp)
    2244:	00c12823          	sw	a2,16(sp)
    2248:	00d12a23          	sw	a3,20(sp)
    224c:	00e12c23          	sw	a4,24(sp)
    2250:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2254:	618000ef          	jal	286c <neorv32_uart_available>
    2258:	4e051063          	bnez	a0,2738 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    225c:	fff50537          	lui	a0,0xfff50
    2260:	60c000ef          	jal	286c <neorv32_uart_available>
    2264:	4c051063          	bnez	a0,2724 <__neorv32_rte_panic_halt+0x3e4>
    2268:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    226c:	00042583          	lw	a1,0(s0)
    2270:	00442603          	lw	a2,4(s0)
    2274:	00842683          	lw	a3,8(s0)
    2278:	00c42703          	lw	a4,12(s0)
    227c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2280:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2284:	00b12623          	sw	a1,12(sp)
    2288:	00c12823          	sw	a2,16(sp)
    228c:	00d12a23          	sw	a3,20(sp)
    2290:	00e12c23          	sw	a4,24(sp)
    2294:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2298:	5d4000ef          	jal	286c <neorv32_uart_available>
    229c:	02051c63          	bnez	a0,22d4 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    22a0:	06094c63          	bltz	s2,2318 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    22a4:	08099863          	bnez	s3,2334 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    22a8:	fff50537          	lui	a0,0xfff50
    22ac:	5c0000ef          	jal	286c <neorv32_uart_available>
    22b0:	0a051263          	bnez	a0,2354 <__neorv32_rte_panic_halt+0x14>
}
    22b4:	03c12083          	lw	ra,60(sp)
    22b8:	03812403          	lw	s0,56(sp)
    22bc:	03412483          	lw	s1,52(sp)
    22c0:	03012903          	lw	s2,48(sp)
    22c4:	02c12983          	lw	s3,44(sp)
    22c8:	02812a03          	lw	s4,40(sp)
    22cc:	04010113          	addi	sp,sp,64
    22d0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    22d4:	03000593          	li	a1,48
    22d8:	fff50537          	lui	a0,0xfff50
    22dc:	658000ef          	jal	2934 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    22e0:	07800593          	li	a1,120
    22e4:	fff50537          	lui	a0,0xfff50
    22e8:	64c000ef          	jal	2934 <neorv32_uart_putc>
    22ec:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    22f0:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    22f4:	0084d7b3          	srl	a5,s1,s0
    22f8:	00f7f793          	andi	a5,a5,15
    22fc:	00f107b3          	add	a5,sp,a5
    2300:	00c7c583          	lbu	a1,12(a5)
    2304:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2308:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    230c:	628000ef          	jal	2934 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2310:	ff4412e3          	bne	s0,s4,22f4 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    2314:	f80958e3          	bgez	s2,22a4 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2318:	fff50537          	lui	a0,0xfff50
    231c:	550000ef          	jal	286c <neorv32_uart_available>
    2320:	48051663          	bnez	a0,27ac <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    2324:	00100793          	li	a5,1
    2328:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    232c:	3047b073          	csrc	mie,a5
  if (fatal) {
    2330:	f6098ce3          	beqz	s3,22a8 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2334:	fff50537          	lui	a0,0xfff50
    2338:	534000ef          	jal	286c <neorv32_uart_available>
    233c:	44051e63          	bnez	a0,2798 <__neorv32_rte_panic_halt+0x458>

00002340 <__neorv32_rte_panic_halt>:
    asm volatile (
    2340:	10500073          	wfi
    2344:	ffdff06f          	j	2340 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2348:	fff50537          	lui	a0,0xfff50
    234c:	520000ef          	jal	286c <neorv32_uart_available>
    2350:	f60502e3          	beqz	a0,22b4 <__neorv32_rte_panic+0x258>
}
    2354:	03812403          	lw	s0,56(sp)
    2358:	03c12083          	lw	ra,60(sp)
    235c:	03412483          	lw	s1,52(sp)
    2360:	03012903          	lw	s2,48(sp)
    2364:	02c12983          	lw	s3,44(sp)
    2368:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    236c:	000035b7          	lui	a1,0x3
    2370:	17c58593          	addi	a1,a1,380 # 317c <__fini_array_end+0x378>
    2374:	fff50537          	lui	a0,0xfff50
}
    2378:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    237c:	5cc0006f          	j	2948 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2380:	fff50537          	lui	a0,0xfff50
    2384:	4e8000ef          	jal	286c <neorv32_uart_available>
    2388:	44051663          	bnez	a0,27d4 <__neorv32_rte_panic_halt+0x494>
    238c:	00003437          	lui	s0,0x3
    2390:	19840413          	addi	s0,s0,408 # 3198 <__fini_array_end+0x394>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2394:	00090993          	mv	s3,s2
    2398:	e81ff06f          	j	2218 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    239c:	fff50537          	lui	a0,0xfff50
    23a0:	4cc000ef          	jal	286c <neorv32_uart_available>
    23a4:	e60504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23a8:	000035b7          	lui	a1,0x3
    23ac:	f5058593          	addi	a1,a1,-176 # 2f50 <__fini_array_end+0x14c>
    23b0:	fff50537          	lui	a0,0xfff50
    23b4:	594000ef          	jal	2948 <neorv32_uart_puts>
    23b8:	e55ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23bc:	fff50537          	lui	a0,0xfff50
    23c0:	4ac000ef          	jal	286c <neorv32_uart_available>
    23c4:	e40504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23c8:	000035b7          	lui	a1,0x3
    23cc:	f2458593          	addi	a1,a1,-220 # 2f24 <__fini_array_end+0x120>
    23d0:	fff50537          	lui	a0,0xfff50
    23d4:	574000ef          	jal	2948 <neorv32_uart_puts>
    23d8:	e35ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23dc:	fff50537          	lui	a0,0xfff50
    23e0:	48c000ef          	jal	286c <neorv32_uart_available>
    23e4:	e20504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23e8:	000035b7          	lui	a1,0x3
    23ec:	f3c58593          	addi	a1,a1,-196 # 2f3c <__fini_array_end+0x138>
    23f0:	fff50537          	lui	a0,0xfff50
    23f4:	554000ef          	jal	2948 <neorv32_uart_puts>
    23f8:	e15ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23fc:	fff50537          	lui	a0,0xfff50
    2400:	46c000ef          	jal	286c <neorv32_uart_available>
    2404:	e00504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2408:	000035b7          	lui	a1,0x3
    240c:	f0c58593          	addi	a1,a1,-244 # 2f0c <__fini_array_end+0x108>
    2410:	fff50537          	lui	a0,0xfff50
    2414:	534000ef          	jal	2948 <neorv32_uart_puts>
    2418:	df5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    241c:	fff50537          	lui	a0,0xfff50
    2420:	44c000ef          	jal	286c <neorv32_uart_available>
    2424:	de0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2428:	000035b7          	lui	a1,0x3
    242c:	f8058593          	addi	a1,a1,-128 # 2f80 <__fini_array_end+0x17c>
    2430:	fff50537          	lui	a0,0xfff50
    2434:	514000ef          	jal	2948 <neorv32_uart_puts>
    2438:	dd5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    243c:	fff50537          	lui	a0,0xfff50
    2440:	42c000ef          	jal	286c <neorv32_uart_available>
    2444:	dc0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2448:	000035b7          	lui	a1,0x3
    244c:	fa058593          	addi	a1,a1,-96 # 2fa0 <__fini_array_end+0x19c>
    2450:	fff50537          	lui	a0,0xfff50
    2454:	4f4000ef          	jal	2948 <neorv32_uart_puts>
    2458:	db5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    245c:	fff50537          	lui	a0,0xfff50
    2460:	40c000ef          	jal	286c <neorv32_uart_available>
    2464:	da0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2468:	000035b7          	lui	a1,0x3
    246c:	f6c58593          	addi	a1,a1,-148 # 2f6c <__fini_array_end+0x168>
    2470:	fff50537          	lui	a0,0xfff50
    2474:	4d4000ef          	jal	2948 <neorv32_uart_puts>
    2478:	d95ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    247c:	fff50537          	lui	a0,0xfff50
    2480:	3ec000ef          	jal	286c <neorv32_uart_available>
    2484:	d80504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2488:	000035b7          	lui	a1,0x3
    248c:	fec58593          	addi	a1,a1,-20 # 2fec <__fini_array_end+0x1e8>
    2490:	fff50537          	lui	a0,0xfff50
    2494:	4b4000ef          	jal	2948 <neorv32_uart_puts>
    2498:	d75ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    249c:	fff50537          	lui	a0,0xfff50
    24a0:	3cc000ef          	jal	286c <neorv32_uart_available>
    24a4:	d60504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24a8:	000035b7          	lui	a1,0x3
    24ac:	fd858593          	addi	a1,a1,-40 # 2fd8 <__fini_array_end+0x1d4>
    24b0:	fff50537          	lui	a0,0xfff50
    24b4:	494000ef          	jal	2948 <neorv32_uart_puts>
    24b8:	d55ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24bc:	fff50537          	lui	a0,0xfff50
    24c0:	3ac000ef          	jal	286c <neorv32_uart_available>
    24c4:	d40504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24c8:	000035b7          	lui	a1,0x3
    24cc:	10058593          	addi	a1,a1,256 # 3100 <__fini_array_end+0x2fc>
    24d0:	fff50537          	lui	a0,0xfff50
    24d4:	474000ef          	jal	2948 <neorv32_uart_puts>
    24d8:	d35ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24dc:	fff50537          	lui	a0,0xfff50
    24e0:	38c000ef          	jal	286c <neorv32_uart_available>
    24e4:	d20504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24e8:	000035b7          	lui	a1,0x3
    24ec:	02858593          	addi	a1,a1,40 # 3028 <__fini_array_end+0x224>
    24f0:	fff50537          	lui	a0,0xfff50
    24f4:	454000ef          	jal	2948 <neorv32_uart_puts>
    24f8:	d15ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24fc:	fff50537          	lui	a0,0xfff50
    2500:	36c000ef          	jal	286c <neorv32_uart_available>
    2504:	d00504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2508:	000035b7          	lui	a1,0x3
    250c:	0f058593          	addi	a1,a1,240 # 30f0 <__fini_array_end+0x2ec>
    2510:	fff50537          	lui	a0,0xfff50
    2514:	434000ef          	jal	2948 <neorv32_uart_puts>
    2518:	cf5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    251c:	fff50537          	lui	a0,0xfff50
    2520:	34c000ef          	jal	286c <neorv32_uart_available>
    2524:	ce0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2528:	000035b7          	lui	a1,0x3
    252c:	01858593          	addi	a1,a1,24 # 3018 <__fini_array_end+0x214>
    2530:	fff50537          	lui	a0,0xfff50
    2534:	414000ef          	jal	2948 <neorv32_uart_puts>
    2538:	cd5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    253c:	fff50537          	lui	a0,0xfff50
    2540:	32c000ef          	jal	286c <neorv32_uart_available>
    2544:	cc0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2548:	000035b7          	lui	a1,0x3
    254c:	00458593          	addi	a1,a1,4 # 3004 <__fini_array_end+0x200>
    2550:	fff50537          	lui	a0,0xfff50
    2554:	3f4000ef          	jal	2948 <neorv32_uart_puts>
    2558:	cb5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    255c:	fff50537          	lui	a0,0xfff50
    2560:	30c000ef          	jal	286c <neorv32_uart_available>
    2564:	ca0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2568:	000035b7          	lui	a1,0x3
    256c:	0dc58593          	addi	a1,a1,220 # 30dc <__fini_array_end+0x2d8>
    2570:	fff50537          	lui	a0,0xfff50
    2574:	3d4000ef          	jal	2948 <neorv32_uart_puts>
    2578:	c95ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    257c:	fff50537          	lui	a0,0xfff50
    2580:	2ec000ef          	jal	286c <neorv32_uart_available>
    2584:	c80504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2588:	000035b7          	lui	a1,0x3
    258c:	0cc58593          	addi	a1,a1,204 # 30cc <__fini_array_end+0x2c8>
    2590:	fff50537          	lui	a0,0xfff50
    2594:	3b4000ef          	jal	2948 <neorv32_uart_puts>
    2598:	c75ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    259c:	fff50537          	lui	a0,0xfff50
    25a0:	2cc000ef          	jal	286c <neorv32_uart_available>
    25a4:	c60504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25a8:	000035b7          	lui	a1,0x3
    25ac:	0bc58593          	addi	a1,a1,188 # 30bc <__fini_array_end+0x2b8>
    25b0:	fff50537          	lui	a0,0xfff50
    25b4:	394000ef          	jal	2948 <neorv32_uart_puts>
    25b8:	c55ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25bc:	fff50537          	lui	a0,0xfff50
    25c0:	2ac000ef          	jal	286c <neorv32_uart_available>
    25c4:	c40504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25c8:	000035b7          	lui	a1,0x3
    25cc:	0ac58593          	addi	a1,a1,172 # 30ac <__fini_array_end+0x2a8>
    25d0:	fff50537          	lui	a0,0xfff50
    25d4:	374000ef          	jal	2948 <neorv32_uart_puts>
    25d8:	c35ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25dc:	fff50537          	lui	a0,0xfff50
    25e0:	28c000ef          	jal	286c <neorv32_uart_available>
    25e4:	c20504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25e8:	000035b7          	lui	a1,0x3
    25ec:	09c58593          	addi	a1,a1,156 # 309c <__fini_array_end+0x298>
    25f0:	fff50537          	lui	a0,0xfff50
    25f4:	354000ef          	jal	2948 <neorv32_uart_puts>
    25f8:	c15ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25fc:	fff50537          	lui	a0,0xfff50
    2600:	26c000ef          	jal	286c <neorv32_uart_available>
    2604:	c00504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2608:	000035b7          	lui	a1,0x3
    260c:	08c58593          	addi	a1,a1,140 # 308c <__fini_array_end+0x288>
    2610:	fff50537          	lui	a0,0xfff50
    2614:	334000ef          	jal	2948 <neorv32_uart_puts>
    2618:	bf5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    261c:	fff50537          	lui	a0,0xfff50
    2620:	24c000ef          	jal	286c <neorv32_uart_available>
    2624:	be0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2628:	000035b7          	lui	a1,0x3
    262c:	07c58593          	addi	a1,a1,124 # 307c <__fini_array_end+0x278>
    2630:	fff50537          	lui	a0,0xfff50
    2634:	314000ef          	jal	2948 <neorv32_uart_puts>
    2638:	bd5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    263c:	fff50537          	lui	a0,0xfff50
    2640:	22c000ef          	jal	286c <neorv32_uart_available>
    2644:	bc0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2648:	000035b7          	lui	a1,0x3
    264c:	06c58593          	addi	a1,a1,108 # 306c <__fini_array_end+0x268>
    2650:	fff50537          	lui	a0,0xfff50
    2654:	2f4000ef          	jal	2948 <neorv32_uart_puts>
    2658:	bb5ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    265c:	fff50537          	lui	a0,0xfff50
    2660:	20c000ef          	jal	286c <neorv32_uart_available>
    2664:	ba0504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2668:	000035b7          	lui	a1,0x3
    266c:	05858593          	addi	a1,a1,88 # 3058 <__fini_array_end+0x254>
    2670:	fff50537          	lui	a0,0xfff50
    2674:	2d4000ef          	jal	2948 <neorv32_uart_puts>
    2678:	b95ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    267c:	fff50537          	lui	a0,0xfff50
    2680:	1ec000ef          	jal	286c <neorv32_uart_available>
    2684:	b80504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2688:	000035b7          	lui	a1,0x3
    268c:	04858593          	addi	a1,a1,72 # 3048 <__fini_array_end+0x244>
    2690:	fff50537          	lui	a0,0xfff50
    2694:	2b4000ef          	jal	2948 <neorv32_uart_puts>
    2698:	b75ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    269c:	fff50537          	lui	a0,0xfff50
    26a0:	1cc000ef          	jal	286c <neorv32_uart_available>
    26a4:	b60504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    26a8:	000035b7          	lui	a1,0x3
    26ac:	03858593          	addi	a1,a1,56 # 3038 <__fini_array_end+0x234>
    26b0:	fff50537          	lui	a0,0xfff50
    26b4:	294000ef          	jal	2948 <neorv32_uart_puts>
    26b8:	b55ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    26bc:	fff50537          	lui	a0,0xfff50
    26c0:	1ac000ef          	jal	286c <neorv32_uart_available>
    26c4:	b40504e3          	beqz	a0,220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    26c8:	000035b7          	lui	a1,0x3
    26cc:	fc058593          	addi	a1,a1,-64 # 2fc0 <__fini_array_end+0x1bc>
    26d0:	fff50537          	lui	a0,0xfff50
    26d4:	274000ef          	jal	2948 <neorv32_uart_puts>
    26d8:	b35ff06f          	j	220c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    26dc:	03000593          	li	a1,48
    26e0:	fff50537          	lui	a0,0xfff50
    26e4:	250000ef          	jal	2934 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    26e8:	07800593          	li	a1,120
    26ec:	fff50537          	lui	a0,0xfff50
    26f0:	244000ef          	jal	2934 <neorv32_uart_putc>
    26f4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    26f8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    26fc:	009957b3          	srl	a5,s2,s1
    2700:	00f7f793          	andi	a5,a5,15
    2704:	00f107b3          	add	a5,sp,a5
    2708:	00c7c583          	lbu	a1,12(a5)
    270c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2710:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2714:	220000ef          	jal	2934 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2718:	ff3492e3          	bne	s1,s3,26fc <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    271c:	00100993          	li	s3,1
    2720:	af9ff06f          	j	2218 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    2724:	000035b7          	lui	a1,0x3
    2728:	12c58593          	addi	a1,a1,300 # 312c <__fini_array_end+0x328>
    272c:	fff50537          	lui	a0,0xfff50
    2730:	218000ef          	jal	2948 <neorv32_uart_puts>
    2734:	b35ff06f          	j	2268 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2738:	03000593          	li	a1,48
    273c:	fff50537          	lui	a0,0xfff50
    2740:	03512223          	sw	s5,36(sp)
    2744:	1f0000ef          	jal	2934 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2748:	07800593          	li	a1,120
    274c:	fff50537          	lui	a0,0xfff50
    2750:	1e4000ef          	jal	2934 <neorv32_uart_putc>
    2754:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    2758:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    275c:	009a57b3          	srl	a5,s4,s1
    2760:	00f7f793          	andi	a5,a5,15
    2764:	00f107b3          	add	a5,sp,a5
    2768:	00c7c583          	lbu	a1,12(a5)
    276c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2770:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2774:	1c0000ef          	jal	2934 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2778:	ff5492e3          	bne	s1,s5,275c <__neorv32_rte_panic_halt+0x41c>
    277c:	02412a83          	lw	s5,36(sp)
    2780:	addff06f          	j	225c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    2784:	000035b7          	lui	a1,0x3
    2788:	12458593          	addi	a1,a1,292 # 3124 <__fini_array_end+0x320>
    278c:	fff50537          	lui	a0,0xfff50
    2790:	1b8000ef          	jal	2948 <neorv32_uart_puts>
    2794:	a91ff06f          	j	2224 <__neorv32_rte_panic+0x1c8>
    2798:	000035b7          	lui	a1,0x3
    279c:	14c58593          	addi	a1,a1,332 # 314c <__fini_array_end+0x348>
    27a0:	fff50537          	lui	a0,0xfff50
    27a4:	1a4000ef          	jal	2948 <neorv32_uart_puts>
    27a8:	b99ff06f          	j	2340 <__neorv32_rte_panic_halt>
    27ac:	000035b7          	lui	a1,0x3
    27b0:	13458593          	addi	a1,a1,308 # 3134 <__fini_array_end+0x330>
    27b4:	fff50537          	lui	a0,0xfff50
    27b8:	190000ef          	jal	2948 <neorv32_uart_puts>
    27bc:	b69ff06f          	j	2324 <__neorv32_rte_panic+0x2c8>
    27c0:	000035b7          	lui	a1,0x3
    27c4:	11058593          	addi	a1,a1,272 # 3110 <__fini_array_end+0x30c>
    27c8:	fff50537          	lui	a0,0xfff50
    27cc:	17c000ef          	jal	2948 <neorv32_uart_puts>
    27d0:	9c1ff06f          	j	2190 <__neorv32_rte_panic+0x134>
    27d4:	000035b7          	lui	a1,0x3
    27d8:	ebc58593          	addi	a1,a1,-324 # 2ebc <__fini_array_end+0xb8>
    27dc:	fff50537          	lui	a0,0xfff50
    27e0:	168000ef          	jal	2948 <neorv32_uart_puts>
    27e4:	ba9ff06f          	j	238c <__neorv32_rte_panic_halt+0x4c>
    27e8:	000035b7          	lui	a1,0x3
    27ec:	ed858593          	addi	a1,a1,-296 # 2ed8 <__fini_array_end+0xd4>
    27f0:	fff50537          	lui	a0,0xfff50
    27f4:	154000ef          	jal	2948 <neorv32_uart_puts>
    27f8:	a15ff06f          	j	220c <__neorv32_rte_panic+0x1b0>

000027fc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    27fc:	000027b7          	lui	a5,0x2
    2800:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x86c>
    2804:	30079073          	csrw	mstatus,a5
    2808:	00000793          	li	a5,0
    280c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2810:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    2814:	04079063          	bnez	a5,2854 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2818:	000025b7          	lui	a1,0x2
    281c:	80004637          	lui	a2,0x80004
    2820:	05c58593          	addi	a1,a1,92 # 205c <__neorv32_rte_panic>
    2824:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    2828:	00000713          	li	a4,0
    282c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2830:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2834:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2838:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    283c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2840:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2844:	00f607b3          	add	a5,a2,a5
    2848:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    284c:	00170713          	addi	a4,a4,1
    2850:	fea710e3          	bne	a4,a0,2830 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    2854:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    2858:	000027b7          	lui	a5,0x2
    285c:	f1078793          	addi	a5,a5,-240 # 1f10 <__neorv32_rte_core>
    2860:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2864:	30579073          	csrw	mtvec,a5
}
    2868:	00008067          	ret

0000286c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    286c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    2870:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    2874:	02e50463          	beq	a0,a4,289c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    2878:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    287c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    2880:	00e78463          	beq	a5,a4,2888 <neorv32_uart_available+0x1c>
  }
}
    2884:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    2888:	fffe07b7          	lui	a5,0xfffe0
    288c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2890:	020007b7          	lui	a5,0x2000
    2894:	00f57533          	and	a0,a0,a5
}
    2898:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    289c:	fffe07b7          	lui	a5,0xfffe0
    28a0:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    28a4:	000207b7          	lui	a5,0x20
    28a8:	00f57533          	and	a0,a0,a5
    28ac:	00008067          	ret

000028b0 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    28b0:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    28b4:	fffe07b7          	lui	a5,0xfffe0
    28b8:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    28bc:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    28c0:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    28c4:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    28c8:	3ff00593          	li	a1,1023
    28cc:	00f5ea63          	bltu	a1,a5,28e0 <neorv32_uart_setup+0x30>
    28d0:	0300006f          	j	2900 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    28d4:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    28d8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    28dc:	00f5fe63          	bgeu	a1,a5,28f8 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    28e0:	ffe68713          	addi	a4,a3,-2
    28e4:	ffd77713          	andi	a4,a4,-3
    28e8:	fe0706e3          	beqz	a4,28d4 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    28ec:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    28f0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    28f4:	fef5e6e3          	bltu	a1,a5,28e0 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    28f8:	00369693          	slli	a3,a3,0x3
    28fc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2900:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2904:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2908:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    290c:	3ff7f793          	andi	a5,a5,1023
    2910:	00d66633          	or	a2,a2,a3
    2914:	00679793          	slli	a5,a5,0x6
    2918:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    291c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2920:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2924:	00d50463          	beq	a0,a3,292c <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2928:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    292c:	00e52023          	sw	a4,0(a0)
}
    2930:	00008067          	ret

00002934 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2934:	00052783          	lw	a5,0(a0)
    2938:	00c79713          	slli	a4,a5,0xc
    293c:	fe075ce3          	bgez	a4,2934 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2940:	00b52223          	sw	a1,4(a0)
}
    2944:	00008067          	ret

00002948 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2948:	0005c683          	lbu	a3,0(a1)
    294c:	02068863          	beqz	a3,297c <neorv32_uart_puts+0x34>
    2950:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2954:	00d00813          	li	a6,13
    if (c == '\n') {
    2958:	00a00593          	li	a1,10
    295c:	02b68263          	beq	a3,a1,2980 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2960:	00052783          	lw	a5,0(a0)
    2964:	00c79713          	slli	a4,a5,0xc
    2968:	fe075ce3          	bgez	a4,2960 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    296c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    2970:	00064683          	lbu	a3,0(a2)
    2974:	00160613          	addi	a2,a2,1
    2978:	fe0692e3          	bnez	a3,295c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    297c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2980:	00052783          	lw	a5,0(a0)
    2984:	00c79713          	slli	a4,a5,0xc
    2988:	fe075ce3          	bgez	a4,2980 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    298c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2990:	fd1ff06f          	j	2960 <neorv32_uart_puts+0x18>

00002994 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2994:	fa010113          	addi	sp,sp,-96
    2998:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    299c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    29a0:	00012e23          	sw	zero,28(sp)
    29a4:	02012023          	sw	zero,32(sp)
    29a8:	02012223          	sw	zero,36(sp)
    29ac:	02012423          	sw	zero,40(sp)
    29b0:	02012623          	sw	zero,44(sp)
    29b4:	02012823          	sw	zero,48(sp)
    29b8:	02012a23          	sw	zero,52(sp)
    29bc:	02012c23          	sw	zero,56(sp)
    29c0:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    29c4:	0a070e63          	beqz	a4,2a80 <neorv32_uart_vprintf+0xec>
    29c8:	05212823          	sw	s2,80(sp)
    29cc:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    29d0:	00003937          	lui	s2,0x3
      switch (c) {
    29d4:	000039b7          	lui	s3,0x3
    29d8:	04812c23          	sw	s0,88(sp)
    29dc:	04912a23          	sw	s1,84(sp)
    29e0:	05412423          	sw	s4,72(sp)
    29e4:	00060813          	mv	a6,a2
    29e8:	05512223          	sw	s5,68(sp)
    29ec:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    29f0:	2a990913          	addi	s2,s2,681 # 32a9 <_ctype_+0x1>
      switch (c) {
    29f4:	25098993          	addi	s3,s3,592 # 3250 <__fini_array_end+0x44c>
  while ((c = *format++)) {
    29f8:	00158613          	addi	a2,a1,1
    if (c == '%') {
    29fc:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    2a00:	00a00a13          	li	s4,10
    if (c == '%') {
    2a04:	0c971063          	bne	a4,s1,2ac4 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    2a08:	0015c783          	lbu	a5,1(a1)
    2a0c:	00100693          	li	a3,1
    2a10:	00258a93          	addi	s5,a1,2
    2a14:	01278733          	add	a4,a5,s2
    2a18:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2a1c:	00377713          	andi	a4,a4,3
    2a20:	0cd70063          	beq	a4,a3,2ae0 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    2a24:	02978063          	beq	a5,s1,2a44 <neorv32_uart_vprintf+0xb0>
    2a28:	f9d78713          	addi	a4,a5,-99
    2a2c:	01500693          	li	a3,21
    2a30:	04e6ee63          	bltu	a3,a4,2a8c <neorv32_uart_vprintf+0xf8>
    2a34:	00271713          	slli	a4,a4,0x2
    2a38:	01370733          	add	a4,a4,s3
    2a3c:	00072703          	lw	a4,0(a4)
    2a40:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a44:	00042783          	lw	a5,0(s0)
    2a48:	00c79713          	slli	a4,a5,0xc
    2a4c:	fe075ce3          	bgez	a4,2a44 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a50:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    2a54:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a58:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    2a5c:	0005c703          	lbu	a4,0(a1)
    2a60:	00158613          	addi	a2,a1,1
    2a64:	fa0710e3          	bnez	a4,2a04 <neorv32_uart_vprintf+0x70>
    2a68:	05812403          	lw	s0,88(sp)
    2a6c:	05412483          	lw	s1,84(sp)
    2a70:	05012903          	lw	s2,80(sp)
    2a74:	04c12983          	lw	s3,76(sp)
    2a78:	04812a03          	lw	s4,72(sp)
    2a7c:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2a80:	05c12083          	lw	ra,92(sp)
    2a84:	06010113          	addi	sp,sp,96
    2a88:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a8c:	00042703          	lw	a4,0(s0)
    2a90:	00c71693          	slli	a3,a4,0xc
    2a94:	fe06dce3          	bgez	a3,2a8c <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a98:	02500713          	li	a4,37
    2a9c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2aa0:	00042703          	lw	a4,0(s0)
    2aa4:	00c71693          	slli	a3,a4,0xc
    2aa8:	fe06dce3          	bgez	a3,2aa0 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2aac:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2ab0:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    2ab4:	0005c703          	lbu	a4,0(a1)
    2ab8:	00158613          	addi	a2,a1,1
    2abc:	fa0706e3          	beqz	a4,2a68 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    2ac0:	f49704e3          	beq	a4,s1,2a08 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    2ac4:	25470263          	beq	a4,s4,2d08 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ac8:	00042783          	lw	a5,0(s0)
    2acc:	00c79693          	slli	a3,a5,0xc
    2ad0:	fe06dce3          	bgez	a3,2ac8 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2ad4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2ad8:	00060593          	mv	a1,a2
    2adc:	fd9ff06f          	j	2ab4 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    2ae0:	02078793          	addi	a5,a5,32
      switch (c) {
    2ae4:	0ff7f793          	zext.b	a5,a5
    2ae8:	f3dff06f          	j	2a24 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2aec:	00082583          	lw	a1,0(a6)
    2af0:	00480893          	addi	a7,a6,4
    2af4:	01000613          	li	a2,16
    2af8:	01c10513          	addi	a0,sp,28
    2afc:	01112623          	sw	a7,12(sp)
    2b00:	b64ff0ef          	jal	1e64 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2b04:	01c10513          	addi	a0,sp,28
    2b08:	270000ef          	jal	2d78 <strlen>
          while (i--) { // add leading zeros
    2b0c:	00800793          	li	a5,8
    2b10:	00c12883          	lw	a7,12(sp)
    2b14:	02f50663          	beq	a0,a5,2b40 <neorv32_uart_vprintf+0x1ac>
    2b18:	00700693          	li	a3,7
    2b1c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b20:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2b24:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b28:	00042783          	lw	a5,0(s0)
    2b2c:	00c79713          	slli	a4,a5,0xc
    2b30:	fe075ce3          	bgez	a4,2b28 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b34:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2b38:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2b3c:	fec696e3          	bne	a3,a2,2b28 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    2b40:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2b44:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2b48:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2b4c:	f60684e3          	beqz	a3,2ab4 <neorv32_uart_vprintf+0x120>
    2b50:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    2b54:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b58:	00d00513          	li	a0,13
    if (c == '\n') {
    2b5c:	02b68663          	beq	a3,a1,2b88 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b60:	00042783          	lw	a5,0(s0)
    2b64:	00c79713          	slli	a4,a5,0xc
    2b68:	fe075ce3          	bgez	a4,2b60 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    2b6c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b70:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2b74:	fff64683          	lbu	a3,-1(a2)
    2b78:	fe0692e3          	bnez	a3,2b5c <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2b7c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2b80:	000a8593          	mv	a1,s5
    2b84:	f31ff06f          	j	2ab4 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b88:	00042783          	lw	a5,0(s0)
    2b8c:	00c79713          	slli	a4,a5,0xc
    2b90:	fe075ce3          	bgez	a4,2b88 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b94:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b98:	fc9ff06f          	j	2b60 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    2b9c:	00082583          	lw	a1,0(a6)
    2ba0:	00480893          	addi	a7,a6,4
          if (n < 0) {
    2ba4:	1605ce63          	bltz	a1,2d20 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2ba8:	00a00613          	li	a2,10
    2bac:	01c10513          	addi	a0,sp,28
    2bb0:	01112623          	sw	a7,12(sp)
    2bb4:	ab0ff0ef          	jal	1e64 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    2bb8:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2bbc:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2bc0:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    2bc4:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2bc8:	ee0686e3          	beqz	a3,2ab4 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2bcc:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2bd0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2bd4:	00d00513          	li	a0,13
    if (c == '\n') {
    2bd8:	02b68263          	beq	a3,a1,2bfc <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bdc:	00042783          	lw	a5,0(s0)
    2be0:	00c79713          	slli	a4,a5,0xc
    2be4:	fe075ce3          	bgez	a4,2bdc <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    2be8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2bec:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2bf0:	fff64683          	lbu	a3,-1(a2)
    2bf4:	f80684e3          	beqz	a3,2b7c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2bf8:	feb692e3          	bne	a3,a1,2bdc <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bfc:	00042783          	lw	a5,0(s0)
    2c00:	00c79713          	slli	a4,a5,0xc
    2c04:	fe075ce3          	bgez	a4,2bfc <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c08:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c0c:	fd1ff06f          	j	2bdc <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2c10:	00082683          	lw	a3,0(a6)
    2c14:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c18:	00042783          	lw	a5,0(s0)
    2c1c:	00c79713          	slli	a4,a5,0xc
    2c20:	fe075ce3          	bgez	a4,2c18 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c24:	0ff6f793          	zext.b	a5,a3
    2c28:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2c2c:	000a8593          	mv	a1,s5
          break;
    2c30:	e85ff06f          	j	2ab4 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2c34:	00082583          	lw	a1,0(a6)
    2c38:	00480893          	addi	a7,a6,4
    2c3c:	00a00613          	li	a2,10
    2c40:	01c10513          	addi	a0,sp,28
    2c44:	01112623          	sw	a7,12(sp)
    2c48:	a1cff0ef          	jal	1e64 <neorv32_aux_itoa>
    2c4c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2c50:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2c54:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2c58:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2c5c:	e4068ce3          	beqz	a3,2ab4 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2c60:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2c64:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c68:	00d00513          	li	a0,13
    if (c == '\n') {
    2c6c:	02b68263          	beq	a3,a1,2c90 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c70:	00042783          	lw	a5,0(s0)
    2c74:	00c79713          	slli	a4,a5,0xc
    2c78:	fe075ce3          	bgez	a4,2c70 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    2c7c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c80:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2c84:	fff64683          	lbu	a3,-1(a2)
    2c88:	ee068ae3          	beqz	a3,2b7c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2c8c:	feb692e3          	bne	a3,a1,2c70 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c90:	00042783          	lw	a5,0(s0)
    2c94:	00c79713          	slli	a4,a5,0xc
    2c98:	fe075ce3          	bgez	a4,2c90 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c9c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ca0:	fd1ff06f          	j	2c70 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2ca4:	00082783          	lw	a5,0(a6)
    2ca8:	00480513          	addi	a0,a6,4
    2cac:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2cb0:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2cb4:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2cb8:	de068ee3          	beqz	a3,2ab4 <neorv32_uart_vprintf+0x120>
    2cbc:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2cc0:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2cc4:	00d00813          	li	a6,13
    if (c == '\n') {
    2cc8:	02b68663          	beq	a3,a1,2cf4 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ccc:	00042783          	lw	a5,0(s0)
    2cd0:	00c79713          	slli	a4,a5,0xc
    2cd4:	fe075ce3          	bgez	a4,2ccc <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2cd8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2cdc:	00064683          	lbu	a3,0(a2)
    2ce0:	00160613          	addi	a2,a2,1
    2ce4:	fe0692e3          	bnez	a3,2cc8 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2ce8:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2cec:	000a8593          	mv	a1,s5
    2cf0:	dc5ff06f          	j	2ab4 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2cf4:	00042783          	lw	a5,0(s0)
    2cf8:	00c79713          	slli	a4,a5,0xc
    2cfc:	fe075ce3          	bgez	a4,2cf4 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d00:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d04:	fc9ff06f          	j	2ccc <neorv32_uart_vprintf+0x338>
    2d08:	00042783          	lw	a5,0(s0)
    2d0c:	00c79693          	slli	a3,a5,0xc
    2d10:	fe06dce3          	bgez	a3,2d08 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d14:	00d00793          	li	a5,13
    2d18:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d1c:	dadff06f          	j	2ac8 <neorv32_uart_vprintf+0x134>
            n = -n;
    2d20:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d24:	00042783          	lw	a5,0(s0)
    2d28:	00c79713          	slli	a4,a5,0xc
    2d2c:	fe075ce3          	bgez	a4,2d24 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d30:	02d00793          	li	a5,45
    2d34:	00f42223          	sw	a5,4(s0)
    2d38:	e71ff06f          	j	2ba8 <neorv32_uart_vprintf+0x214>

00002d3c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2d3c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2d40:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2d44:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2d48:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2d4c:	00112e23          	sw	ra,28(sp)
    2d50:	02d12623          	sw	a3,44(sp)
    2d54:	02e12823          	sw	a4,48(sp)
    2d58:	02f12a23          	sw	a5,52(sp)
    2d5c:	03012c23          	sw	a6,56(sp)
    2d60:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2d64:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2d68:	c2dff0ef          	jal	2994 <neorv32_uart_vprintf>
  va_end(args);
}
    2d6c:	01c12083          	lw	ra,28(sp)
    2d70:	04010113          	addi	sp,sp,64
    2d74:	00008067          	ret

00002d78 <strlen>:
    2d78:	00357793          	andi	a5,a0,3
    2d7c:	00050713          	mv	a4,a0
    2d80:	04079c63          	bnez	a5,2dd8 <strlen+0x60>
    2d84:	7f7f86b7          	lui	a3,0x7f7f8
    2d88:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2d8c:	fff00593          	li	a1,-1
    2d90:	00072603          	lw	a2,0(a4)
    2d94:	00470713          	addi	a4,a4,4
    2d98:	00d677b3          	and	a5,a2,a3
    2d9c:	00d787b3          	add	a5,a5,a3
    2da0:	00c7e7b3          	or	a5,a5,a2
    2da4:	00d7e7b3          	or	a5,a5,a3
    2da8:	feb784e3          	beq	a5,a1,2d90 <strlen+0x18>
    2dac:	ffc74683          	lbu	a3,-4(a4)
    2db0:	40a707b3          	sub	a5,a4,a0
    2db4:	04068463          	beqz	a3,2dfc <strlen+0x84>
    2db8:	ffd74683          	lbu	a3,-3(a4)
    2dbc:	02068c63          	beqz	a3,2df4 <strlen+0x7c>
    2dc0:	ffe74503          	lbu	a0,-2(a4)
    2dc4:	00a03533          	snez	a0,a0
    2dc8:	00f50533          	add	a0,a0,a5
    2dcc:	ffe50513          	addi	a0,a0,-2
    2dd0:	00008067          	ret
    2dd4:	fa0688e3          	beqz	a3,2d84 <strlen+0xc>
    2dd8:	00074783          	lbu	a5,0(a4)
    2ddc:	00170713          	addi	a4,a4,1
    2de0:	00377693          	andi	a3,a4,3
    2de4:	fe0798e3          	bnez	a5,2dd4 <strlen+0x5c>
    2de8:	40a70733          	sub	a4,a4,a0
    2dec:	fff70513          	addi	a0,a4,-1
    2df0:	00008067          	ret
    2df4:	ffd78513          	addi	a0,a5,-3
    2df8:	00008067          	ret
    2dfc:	ffc78513          	addi	a0,a5,-4
    2e00:	00008067          	ret
