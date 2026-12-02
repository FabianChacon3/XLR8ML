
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <main+0x830>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	3ec38393          	addi	t2,t2,1004 # 3420 <__crt0_copy_data_src_begin>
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
     124:	d5840413          	addi	s0,s0,-680 # 2e78 <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	d5048493          	addi	s1,s1,-688 # 2e78 <__fini_array_end>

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
     148:	e8c60613          	addi	a2,a2,-372 # fd0 <main>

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
     184:	cf840413          	addi	s0,s0,-776 # 2e78 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00003497          	auipc	s1,0x3
     18c:	cf048493          	addi	s1,s1,-784 # 2e78 <__fini_array_end>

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
     bd8:	03312e23          	sw	s3,60(sp)
     bdc:	02430893          	addi	a7,t1,36 # 80000024 <w_buf>
     be0:	00b12223          	sw	a1,4(sp)
     be4:	00070993          	mv	s3,a4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     be8:	001965b7          	lui	a1,0x196
     bec:	3c6ef737          	lui	a4,0x3c6ef
static int run_conv_layer(
     bf0:	03612823          	sw	s6,48(sp)
     bf4:	03712623          	sw	s7,44(sp)
     bf8:	01012423          	sw	a6,8(sp)
     bfc:	04112623          	sw	ra,76(sp)
     c00:	04812423          	sw	s0,72(sp)
     c04:	03512a23          	sw	s5,52(sp)
     c08:	00060b93          	mv	s7,a2
     c0c:	00068b13          	mv	s6,a3
     c10:	04088813          	addi	a6,a7,64 # 40000040 <__neorv32_ram_size+0x3fff0040>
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
     c3c:	ff1810e3          	bne	a6,a7,c1c <run_conv_layer.constprop.0+0x4c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c40:	00052603          	lw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c44:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c48:	02b60633          	mul	a2,a2,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c4c:	40000eb7          	lui	t4,0x40000
     c50:	800008b7          	lui	a7,0x80000
     c54:	00c88893          	addi	a7,a7,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c58:	80000837          	lui	a6,0x80000
     c5c:	00080813          	mv	a6,a6
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c60:	00e60633          	add	a2,a2,a4
     c64:	02b606b3          	mul	a3,a2,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c68:	01465613          	srli	a2,a2,0x14
     c6c:	80060613          	addi	a2,a2,-2048
     c70:	00ce2023          	sw	a2,0(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c74:	00e686b3          	add	a3,a3,a4
     c78:	02b68633          	mul	a2,a3,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c7c:	00269693          	slli	a3,a3,0x2
     c80:	0026d693          	srli	a3,a3,0x2
     c84:	01d6e6b3          	or	a3,a3,t4
     c88:	00d8a023          	sw	a3,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c8c:	00e60633          	add	a2,a2,a4
     c90:	02b606b3          	mul	a3,a2,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c94:	01865613          	srli	a2,a2,0x18
     c98:	00767613          	andi	a2,a2,7
     c9c:	00560613          	addi	a2,a2,5
     ca0:	00c82023          	sw	a2,0(a6) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ca4:	00e686b3          	add	a3,a3,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     ca8:	0146d613          	srli	a2,a3,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cac:	02b686b3          	mul	a3,a3,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     cb0:	80060613          	addi	a2,a2,-2048
     cb4:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cb8:	00e68633          	add	a2,a3,a4
     cbc:	02b606b3          	mul	a3,a2,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     cc0:	00261613          	slli	a2,a2,0x2
     cc4:	00265613          	srli	a2,a2,0x2
     cc8:	01d66633          	or	a2,a2,t4
     ccc:	00c8a223          	sw	a2,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cd0:	00e686b3          	add	a3,a3,a4
    return *state;
     cd4:	00d52023          	sw	a3,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     cd8:	0186d693          	srli	a3,a3,0x18
     cdc:	0076f693          	andi	a3,a3,7
     ce0:	00568693          	addi	a3,a3,5
     ce4:	00d82223          	sw	a3,4(a6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ce8:	b0002773          	csrr	a4,mcycle
     cec:	00e12623          	sw	a4,12(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     cf0:	ffe98713          	addi	a4,s3,-2
     cf4:	00173713          	seqz	a4,a4
     cf8:	00cb1613          	slli	a2,s6,0xc
     cfc:	00671713          	slli	a4,a4,0x6
     d00:	000016b7          	lui	a3,0x1
     d04:	00c76733          	or	a4,a4,a2
     d08:	f0968693          	addi	a3,a3,-247 # f09 <run_conv_layer.constprop.0+0x339>
     d0c:	f0000437          	lui	s0,0xf0000
     d10:	00d76733          	or	a4,a4,a3
     d14:	00e42623          	sw	a4,12(s0) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d18:	000e2683          	lw	a3,0(t3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d1c:	0ff7f793          	zext.b	a5,a5
     d20:	00879793          	slli	a5,a5,0x8
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d24:	40d42023          	sw	a3,1024(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d28:	0008a683          	lw	a3,0(a7)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     d2c:	fff98a93          	addi	s5,s3,-1
     d30:	016a8ab3          	add	s5,s5,s6
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d34:	44d42023          	sw	a3,1088(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d38:	00082603          	lw	a2,0(a6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d3c:	004e2583          	lw	a1,4(t3)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d40:	0048a503          	lw	a0,4(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d44:	00482683          	lw	a3,4(a6)
     d48:	40c00633          	neg	a2,a2
     d4c:	48c42023          	sw	a2,1152(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d50:	40b42223          	sw	a1,1028(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d54:	44a42223          	sw	a0,1092(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d58:	007f05b7          	lui	a1,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d5c:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d60:	00b7e7b3          	or	a5,a5,a1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d64:	48d42223          	sw	a3,1156(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     d68:	4cf42023          	sw	a5,1216(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     d6c:	02430593          	addi	a1,t1,36
     d70:	01000613          	li	a2,16
     d74:	f0001537          	lui	a0,0xf0001
     d78:	c48ff0ef          	jal	1c0 <copy_words>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d7c:	173aea63          	bltu	s5,s3,ef0 <run_conv_layer.constprop.0+0x320>
     d80:	03912223          	sw	s9,36(sp)
     d84:	00499c93          	slli	s9,s3,0x4
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     d88:	033adab3          	divu	s5,s5,s3
     d8c:	04912223          	sw	s1,68(sp)
     d90:	413c89b3          	sub	s3,s9,s3
            pushed_steps = (need_words << 2) / c_in;
     d94:	800004b7          	lui	s1,0x80000
     d98:	03412c23          	sw	s4,56(sp)
     d9c:	03a12023          	sw	s10,32(sp)
     da0:	01b12e23          	sw	s11,28(sp)
     da4:	00998a13          	addi	s4,s3,9
     da8:	05212023          	sw	s2,64(sp)
     dac:	ffe48493          	addi	s1,s1,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
    uint32_t pushed_steps = 0;
     db0:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     db4:	00000993          	li	s3,0
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
     db8:	00001d37          	lui	s10,0x1
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     dbc:	01000d93          	li	s11,16
        if (need_end > len_in) need_end = len_in;
     dc0:	000b0793          	mv	a5,s6
     dc4:	016a7463          	bgeu	s4,s6,dcc <run_conv_layer.constprop.0+0x1fc>
     dc8:	000a0793          	mv	a5,s4
        if (pushed_steps < need_end) {
     dcc:	02f5f463          	bgeu	a1,a5,df4 <run_conv_layer.constprop.0+0x224>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     dd0:	00179793          	slli	a5,a5,0x1
     dd4:	00378913          	addi	s2,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     dd8:	0015d713          	srli	a4,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ddc:	00295513          	srli	a0,s2,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     de0:	00159593          	slli	a1,a1,0x1
            const uint32_t nw = need_words - start_word;
     de4:	40e50633          	sub	a2,a0,a4
            if (nw > 0)
     de8:	18e51a63          	bne	a0,a4,f7c <run_conv_layer.constprop.0+0x3ac>
            pushed_steps = (need_words << 2) / c_in;
     dec:	00195793          	srli	a5,s2,0x1
     df0:	0097f5b3          	and	a1,a5,s1
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
     df4:	00899793          	slli	a5,s3,0x8
     df8:	0077e793          	ori	a5,a5,7
     dfc:	00f42023          	sw	a5,0(s0)
     e00:	800d0713          	addi	a4,s10,-2048 # 800 <conv1d_sw.constprop.0+0x61c>
     e04:	0080006f          	j	e0c <run_conv_layer.constprop.0+0x23c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e08:	18070663          	beqz	a4,f94 <run_conv_layer.constprop.0+0x3c4>
            status = regs[REG_STATUS];
     e0c:	00442783          	lw	a5,4(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e10:	fff70713          	addi	a4,a4,-1
     e14:	0017f793          	andi	a5,a5,1
     e18:	fe0788e3          	beqz	a5,e08 <run_conv_layer.constprop.0+0x238>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     e1c:	413a8733          	sub	a4,s5,s3
     e20:	10edfa63          	bgeu	s11,a4,f34 <run_conv_layer.constprop.0+0x364>
     e24:	01000713          	li	a4,16
     e28:	00800793          	li	a5,8
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e2c:	30042503          	lw	a0,768(s0)
     e30:	00199613          	slli	a2,s3,0x1
     e34:	00cb8633          	add	a2,s7,a2
     e38:	00a62023          	sw	a0,0(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     e3c:	00100513          	li	a0,1
     e40:	12a78863          	beq	a5,a0,f70 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e44:	f0000537          	lui	a0,0xf0000
     e48:	30452803          	lw	a6,772(a0) # f0000304 <__crt0_stack_top+0x6fff0304>
        for (uint32_t w = 0; w < full_words; ++w)
     e4c:	00200513          	li	a0,2
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e50:	01062223          	sw	a6,4(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     e54:	10a78e63          	beq	a5,a0,f70 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e58:	f0000537          	lui	a0,0xf0000
     e5c:	30852803          	lw	a6,776(a0) # f0000308 <__crt0_stack_top+0x6fff0308>
        for (uint32_t w = 0; w < full_words; ++w)
     e60:	00300513          	li	a0,3
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e64:	01062423          	sw	a6,8(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     e68:	10a78463          	beq	a5,a0,f70 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e6c:	f0000537          	lui	a0,0xf0000
     e70:	30c52803          	lw	a6,780(a0) # f000030c <__crt0_stack_top+0x6fff030c>
        for (uint32_t w = 0; w < full_words; ++w)
     e74:	00400513          	li	a0,4
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e78:	01062623          	sw	a6,12(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     e7c:	0ea78a63          	beq	a5,a0,f70 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e80:	f0000537          	lui	a0,0xf0000
     e84:	31052803          	lw	a6,784(a0) # f0000310 <__crt0_stack_top+0x6fff0310>
        for (uint32_t w = 0; w < full_words; ++w)
     e88:	00500513          	li	a0,5
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e8c:	01062823          	sw	a6,16(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     e90:	0ea78063          	beq	a5,a0,f70 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     e94:	f0000537          	lui	a0,0xf0000
     e98:	31452803          	lw	a6,788(a0) # f0000314 <__crt0_stack_top+0x6fff0314>
        for (uint32_t w = 0; w < full_words; ++w)
     e9c:	00600513          	li	a0,6
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     ea0:	01062a23          	sw	a6,20(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     ea4:	0ca78663          	beq	a5,a0,f70 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     ea8:	f0000537          	lui	a0,0xf0000
     eac:	31852803          	lw	a6,792(a0) # f0000318 <__crt0_stack_top+0x6fff0318>
        for (uint32_t w = 0; w < full_words; ++w)
     eb0:	00800513          	li	a0,8
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     eb4:	01062c23          	sw	a6,24(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     eb8:	0aa79c63          	bne	a5,a0,f70 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     ebc:	f00007b7          	lui	a5,0xf0000
     ec0:	31c78793          	addi	a5,a5,796 # f000031c <__crt0_stack_top+0x6fff031c>
     ec4:	0007a783          	lw	a5,0(a5)
     ec8:	00f62e23          	sw	a5,28(a2)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     ecc:	01098993          	addi	s3,s3,16
     ed0:	019a0a33          	add	s4,s4,s9
     ed4:	ef59e6e3          	bltu	s3,s5,dc0 <run_conv_layer.constprop.0+0x1f0>
     ed8:	04412483          	lw	s1,68(sp)
     edc:	04012903          	lw	s2,64(sp)
     ee0:	03812a03          	lw	s4,56(sp)
     ee4:	02412c83          	lw	s9,36(sp)
     ee8:	02012d03          	lw	s10,32(sp)
     eec:	01c12d83          	lw	s11,28(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ef0:	b0002773          	csrr	a4,mcycle
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    *conv_cyc += cycle() - t0;
     ef4:	00812783          	lw	a5,8(sp)
     ef8:	00c12683          	lw	a3,12(sp)
    return 0;
}
     efc:	04c12083          	lw	ra,76(sp)
    *conv_cyc += cycle() - t0;
     f00:	0007a783          	lw	a5,0(a5)
}
     f04:	04812403          	lw	s0,72(sp)
     f08:	03c12983          	lw	s3,60(sp)
    *conv_cyc += cycle() - t0;
     f0c:	40d787b3          	sub	a5,a5,a3
     f10:	00e787b3          	add	a5,a5,a4
     f14:	00812703          	lw	a4,8(sp)
}
     f18:	03412a83          	lw	s5,52(sp)
     f1c:	03012b03          	lw	s6,48(sp)
    *conv_cyc += cycle() - t0;
     f20:	00f72023          	sw	a5,0(a4)
}
     f24:	02c12b83          	lw	s7,44(sp)
    return 0;
     f28:	00000513          	li	a0,0
}
     f2c:	05010113          	addi	sp,sp,80
     f30:	00008067          	ret
        const uint32_t full_words = valid >> 1;
     f34:	00175793          	srli	a5,a4,0x1
        for (uint32_t w = 0; w < full_words; ++w)
     f38:	ee079ae3          	bnez	a5,e2c <run_conv_layer.constprop.0+0x25c>
            const uint32_t last = regs[REG_RES + full_words];
     f3c:	0c078793          	addi	a5,a5,192
     f40:	00279793          	slli	a5,a5,0x2
     f44:	00f407b3          	add	a5,s0,a5
     f48:	0007a603          	lw	a2,0(a5)
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
     f4c:	01370733          	add	a4,a4,s3
     f50:	00171793          	slli	a5,a4,0x1
     f54:	00fb87b3          	add	a5,s7,a5
            out->bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
     f58:	00171713          	slli	a4,a4,0x1
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
     f5c:	fec78f23          	sb	a2,-2(a5)
            out->bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
     f60:	00eb8733          	add	a4,s7,a4
     f64:	00865613          	srli	a2,a2,0x8
     f68:	fec70fa3          	sb	a2,-1(a4)
     f6c:	f61ff06f          	j	ecc <run_conv_layer.constprop.0+0x2fc>
        if (valid & 1U) {
     f70:	00177613          	andi	a2,a4,1
     f74:	fc0614e3          	bnez	a2,f3c <run_conv_layer.constprop.0+0x36c>
     f78:	f55ff06f          	j	ecc <run_conv_layer.constprop.0+0x2fc>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
     f7c:	00412783          	lw	a5,4(sp)
     f80:	f0001537          	lui	a0,0xf0001
     f84:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
     f88:	00b785b3          	add	a1,a5,a1
     f8c:	a34ff0ef          	jal	1c0 <copy_words>
     f90:	e5dff06f          	j	dec <run_conv_layer.constprop.0+0x21c>
}
     f94:	04c12083          	lw	ra,76(sp)
     f98:	04812403          	lw	s0,72(sp)
     f9c:	04412483          	lw	s1,68(sp)
     fa0:	04012903          	lw	s2,64(sp)
     fa4:	03812a03          	lw	s4,56(sp)
     fa8:	02412c83          	lw	s9,36(sp)
     fac:	02012d03          	lw	s10,32(sp)
     fb0:	01c12d83          	lw	s11,28(sp)
     fb4:	03c12983          	lw	s3,60(sp)
     fb8:	03412a83          	lw	s5,52(sp)
     fbc:	03012b03          	lw	s6,48(sp)
     fc0:	02c12b83          	lw	s7,44(sp)
        return 1;
     fc4:	00100513          	li	a0,1
}
     fc8:	05010113          	addi	sp,sp,80
     fcc:	00008067          	ret

00000fd0 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     fd0:	f6010113          	addi	sp,sp,-160
     fd4:	08112e23          	sw	ra,156(sp)
     fd8:	08812c23          	sw	s0,152(sp)
     fdc:	08912a23          	sw	s1,148(sp)
     fe0:	09212823          	sw	s2,144(sp)
     fe4:	09312623          	sw	s3,140(sp)
     fe8:	09412423          	sw	s4,136(sp)
     fec:	09512223          	sw	s5,132(sp)
     ff0:	09612023          	sw	s6,128(sp)
     ff4:	07712e23          	sw	s7,124(sp)
     ff8:	07812c23          	sw	s8,120(sp)
     ffc:	07912a23          	sw	s9,116(sp)
    1000:	07a12823          	sw	s10,112(sp)
    1004:	07b12623          	sw	s11,108(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    1008:	075010ef          	jal	287c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    100c:	000055b7          	lui	a1,0x5
    1010:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x16e0>
    1014:	00000613          	li	a2,0
    1018:	fff50537          	lui	a0,0xfff50
    101c:	115010ef          	jal	2930 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1020:	00100793          	li	a5,1
    1024:	3207b073          	csrc	mcountinhibit,a5
    return *state;
    1028:	80003737          	lui	a4,0x80003
    102c:	c3470a13          	addi	s4,a4,-972 # 80002c34 <buf0>
        dst[i] = lcg_i8(state);
    1030:	04b00793          	li	a5,75
    1034:	c2f70a23          	sb	a5,-972(a4)
    for (uint32_t i = 0; i < count; ++i)
    1038:	002a0513          	addi	a0,s4,2
        dst[i] = lcg_i8(state);
    103c:	cba347b7          	lui	a5,0xcba34
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1040:	001965b7          	lui	a1,0x196
    1044:	3c6ef637          	lui	a2,0x3c6ef
    1048:	7ff50513          	addi	a0,a0,2047 # fff507ff <__crt0_stack_top+0x7ff407ff>
    104c:	000a0993          	mv	s3,s4
    1050:	001a0713          	addi	a4,s4,1
        dst[i] = lcg_i8(state);
    1054:	36c78793          	addi	a5,a5,876 # cba3436c <__crt0_stack_top+0x4ba2436c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1058:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    105c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1060:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    1064:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1068:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    106c:	0187d693          	srli	a3,a5,0x18
    1070:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1074:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1078:	fea714e3          	bne	a4,a0,1060 <main+0x90>
    uint32_t rng = UINT32_C(0x20261201);
    fill_i8(buf0.bytes, 2049U, &rng);

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, sw_red1 = 0, hw_red1 = 0, stage_xor = 0;
    107c:	04f12c23          	sw	a5,88(sp)
    1080:	04012e23          	sw	zero,92(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1084:	b00027f3          	csrr	a5,mcycle
    1088:	800005b7          	lui	a1,0x80000
    108c:	02f12823          	sw	a5,48(sp)
    for (uint32_t i = 0; i < count; ++i)
    1090:	05812783          	lw	a5,88(sp)
    1094:	02458693          	addi	a3,a1,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1098:	00196637          	lui	a2,0x196
    109c:	3c6ef537          	lui	a0,0x3c6ef
    10a0:	02068893          	addi	a7,a3,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    10a4:	00068713          	mv	a4,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10a8:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    10ac:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    10b0:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    10b4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10b8:	00a787b3          	add	a5,a5,a0
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    10bc:	0187d693          	srli	a3,a5,0x18
    10c0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    10c4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    10c8:	ff1714e3          	bne	a4,a7,10b0 <main+0xe0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10cc:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10d0:	80000737          	lui	a4,0x80000
    10d4:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
    10d8:	00e12a23          	sw	a4,20(sp)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10dc:	81818d93          	addi	s11,gp,-2024 # 80000018 <q_bias>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10e0:	80000837          	lui	a6,0x80000
    10e4:	00080813          	mv	a6,a6
    10e8:	01012823          	sw	a6,16(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10ec:	01412803          	lw	a6,20(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10f0:	00a787b3          	add	a5,a5,a0
    10f4:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10f8:	0147d793          	srli	a5,a5,0x14
    10fc:	80078793          	addi	a5,a5,-2048
    1100:	00fda023          	sw	a5,0(s11)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1104:	400006b7          	lui	a3,0x40000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1108:	00a70733          	add	a4,a4,a0
    110c:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1110:	00271713          	slli	a4,a4,0x2
    1114:	00275713          	srli	a4,a4,0x2
    1118:	00d76733          	or	a4,a4,a3
    111c:	00e82023          	sw	a4,0(a6) # 80000000 <q_shift>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1120:	01012803          	lw	a6,16(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1124:	00a787b3          	add	a5,a5,a0
    1128:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    112c:	0187d793          	srli	a5,a5,0x18
    1130:	0077f793          	andi	a5,a5,7
    1134:	00578793          	addi	a5,a5,5
    1138:	00f82023          	sw	a5,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    113c:	00a707b3          	add	a5,a4,a0
    1140:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1144:	0147d793          	srli	a5,a5,0x14
    1148:	80078793          	addi	a5,a5,-2048
    114c:	00fda223          	sw	a5,4(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1150:	00a70733          	add	a4,a4,a0
    1154:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1158:	00271713          	slli	a4,a4,0x2
    115c:	00275713          	srli	a4,a4,0x2
    1160:	00d76733          	or	a4,a4,a3
    1164:	01412683          	lw	a3,20(sp)
    1168:	00e6a223          	sw	a4,4(a3) # 40000004 <__neorv32_ram_size+0x3fff0004>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    116c:	00a787b3          	add	a5,a5,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1170:	0187d713          	srli	a4,a5,0x18
    1174:	04f12c23          	sw	a5,88(sp)
    1178:	00777793          	andi	a5,a4,7
    117c:	00578793          	addi	a5,a5,5
    1180:	00f82223          	sw	a5,4(a6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1184:	b0002c73          	csrr	s8,mcycle
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    1188:	008027b7          	lui	a5,0x802
    118c:	f00004b7          	lui	s1,0xf0000
    1190:	f0878793          	addi	a5,a5,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
    1194:	00f4a623          	sw	a5,12(s1) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1198:	000da703          	lw	a4,0(s11)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    119c:	01412783          	lw	a5,20(sp)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    11a0:	02458593          	addi	a1,a1,36
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    11a4:	40e4a023          	sw	a4,1024(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    11a8:	0007a703          	lw	a4,0(a5)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11ac:	01012783          	lw	a5,16(sp)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    11b0:	f0001537          	lui	a0,0xf0001
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    11b4:	44e4a023          	sw	a4,1088(s1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11b8:	0007a703          	lw	a4,0(a5)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    11bc:	004da603          	lw	a2,4(s11)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    11c0:	007f07b7          	lui	a5,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11c4:	40e00733          	neg	a4,a4
    11c8:	48e4a023          	sw	a4,1152(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    11cc:	01412703          	lw	a4,20(sp)
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    11d0:	80002937          	lui	s2,0x80002
        if (need_end > len_in) need_end = len_in;
    11d4:	00001bb7          	lui	s7,0x1
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    11d8:	00472683          	lw	a3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11dc:	01012703          	lw	a4,16(sp)
        if (need_end > len_in) need_end = len_in;
    11e0:	801b8b93          	addi	s7,s7,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    11e4:	30048c93          	addi	s9,s1,768
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11e8:	00472703          	lw	a4,4(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    11ec:	40c4a223          	sw	a2,1028(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    11f0:	44d4a223          	sw	a3,1092(s1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    11f4:	40e00733          	neg	a4,a4
    11f8:	48e4a223          	sw	a4,1156(s1)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    11fc:	4cf4a023          	sw	a5,1216(s1)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1200:	00800613          	li	a2,8
    1204:	fbdfe0ef          	jal	1c0 <copy_words>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1208:	c3090913          	addi	s2,s2,-976 # 80001c30 <buf1>
    uint32_t pushed_steps = 0;
    120c:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1210:	00000b13          	li	s6,0
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
    1214:	00001d37          	lui	s10,0x1
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
    1218:	018b0793          	addi	a5,s6,24
        if (need_end > len_in) need_end = len_in;
    121c:	00fbf663          	bgeu	s7,a5,1228 <main+0x258>
    1220:	000017b7          	lui	a5,0x1
    1224:	80178793          	addi	a5,a5,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
        if (pushed_steps < need_end) {
    1228:	00f5fe63          	bgeu	a1,a5,1244 <main+0x274>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    122c:	00378413          	addi	s0,a5,3
    1230:	00245713          	srli	a4,s0,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1234:	0025d793          	srli	a5,a1,0x2
            const uint32_t nw = need_words - start_word;
    1238:	40f70633          	sub	a2,a4,a5
            if (nw > 0)
    123c:	0cf71663          	bne	a4,a5,1308 <main+0x338>
            pushed_steps = (need_words << 2) / c_in;
    1240:	ffc47593          	andi	a1,s0,-4
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
    1244:	008b1793          	slli	a5,s6,0x8
    1248:	0077e793          	ori	a5,a5,7
    124c:	00f4a023          	sw	a5,0(s1)
    1250:	800d0793          	addi	a5,s10,-2048 # 800 <conv1d_sw.constprop.0+0x61c>
    1254:	0080006f          	j	125c <main+0x28c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1258:	02078ae3          	beqz	a5,1a8c <main+0xabc>
            status = regs[REG_STATUS];
    125c:	0044a403          	lw	s0,4(s1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1260:	fff78793          	addi	a5,a5,-1
    1264:	00147413          	andi	s0,s0,1
    1268:	fe0408e3          	beqz	s0,1258 <main+0x288>
        for (uint32_t w = 0; w < full_words; ++w)
    126c:	800b0793          	addi	a5,s6,-2048
    1270:	0a078663          	beqz	a5,131c <main+0x34c>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1274:	000ca603          	lw	a2,0(s9)
    1278:	001b5793          	srli	a5,s6,0x1
    127c:	00279693          	slli	a3,a5,0x2
    1280:	00d906b3          	add	a3,s2,a3
    1284:	00c6a023          	sw	a2,0(a3)
    1288:	f0000737          	lui	a4,0xf0000
    128c:	30472603          	lw	a2,772(a4) # f0000304 <__crt0_stack_top+0x6fff0304>
    1290:	00279713          	slli	a4,a5,0x2
    1294:	00e90733          	add	a4,s2,a4
    1298:	00c72223          	sw	a2,4(a4)
    129c:	f00006b7          	lui	a3,0xf0000
    12a0:	3086a603          	lw	a2,776(a3) # f0000308 <__crt0_stack_top+0x6fff0308>
    12a4:	00279713          	slli	a4,a5,0x2
    12a8:	00e90733          	add	a4,s2,a4
    12ac:	00c72423          	sw	a2,8(a4)
    12b0:	30c6a603          	lw	a2,780(a3)
    12b4:	00279713          	slli	a4,a5,0x2
    12b8:	00e90733          	add	a4,s2,a4
    12bc:	00c72623          	sw	a2,12(a4)
    12c0:	3106a603          	lw	a2,784(a3)
    12c4:	00279713          	slli	a4,a5,0x2
    12c8:	00e90733          	add	a4,s2,a4
    12cc:	00c72823          	sw	a2,16(a4)
    12d0:	3146a603          	lw	a2,788(a3)
    12d4:	00279713          	slli	a4,a5,0x2
    12d8:	00e90733          	add	a4,s2,a4
    12dc:	00c72a23          	sw	a2,20(a4)
    12e0:	3186a603          	lw	a2,792(a3)
    12e4:	00279713          	slli	a4,a5,0x2
    12e8:	00e90733          	add	a4,s2,a4
    12ec:	00c72c23          	sw	a2,24(a4)
    12f0:	31c6a703          	lw	a4,796(a3)
    12f4:	00279793          	slli	a5,a5,0x2
    12f8:	00f907b3          	add	a5,s2,a5
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    12fc:	010b0b13          	addi	s6,s6,16
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1300:	00e7ae23          	sw	a4,28(a5)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1304:	f15ff06f          	j	1218 <main+0x248>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
    1308:	f0001537          	lui	a0,0xf0001
    130c:	00ba05b3          	add	a1,s4,a1
    1310:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
    1314:	eadfe0ef          	jal	1c0 <copy_words>
    1318:	f29ff06f          	j	1240 <main+0x270>
            const uint32_t last = regs[REG_RES + full_words];
    131c:	f00007b7          	lui	a5,0xf0000
    1320:	3007a703          	lw	a4,768(a5) # f0000300 <__crt0_stack_top+0x6fff0300>
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    1324:	80002937          	lui	s2,0x80002
    1328:	c3090a93          	addi	s5,s2,-976 # 80001c30 <buf1>
    132c:	000017b7          	lui	a5,0x1
    1330:	00fa87b3          	add	a5,s5,a5
    1334:	00e79023          	sh	a4,0(a5) # 1000 <main+0x30>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1338:	b00027f3          	csrr	a5,mcycle
    *conv_cyc += cycle() - t0;
    133c:	41878d33          	sub	s10,a5,s8
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
    1340:	05c12783          	lw	a5,92(sp)
    1344:	01a787b3          	add	a5,a5,s10
    1348:	04f12e23          	sw	a5,92(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    134c:	b0002bf3          	csrr	s7,mcycle
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    1350:	e95fe0ef          	jal	1e4 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1354:	b00023f3          	csrr	t2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1358:	000017b7          	lui	a5,0x1
    135c:	00278793          	addi	a5,a5,2 # 1002 <main+0x32>
    uint32_t hash = UINT32_C(2166136261);
    1360:	811ca4b7          	lui	s1,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1364:	010006b7          	lui	a3,0x1000
    1368:	000a8313          	mv	t1,s5
    136c:	00fa87b3          	add	a5,s5,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1370:	000a8713          	mv	a4,s5
    uint32_t hash = UINT32_C(2166136261);
    1374:	dc548493          	addi	s1,s1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1378:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    137c:	00074c83          	lbu	s9,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    1380:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1384:	009cccb3          	xor	s9,s9,s1
    1388:	02dc84b3          	mul	s1,s9,a3
    for (uint32_t i = 0; i < count; ++i)
    138c:	fef718e3          	bne	a4,a5,137c <main+0x3ac>
    1390:	800017b7          	lui	a5,0x80001
    1394:	000016b7          	lui	a3,0x1
    1398:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
    139c:	00268693          	addi	a3,a3,2 # 1002 <main+0x32>
    uint32_t hash = UINT32_C(2166136261);
    13a0:	811cab37          	lui	s6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    13a4:	01000637          	lui	a2,0x1000
    13a8:	00f12c23          	sw	a5,24(sp)
    13ac:	00d786b3          	add	a3,a5,a3
    uint32_t hash = UINT32_C(2166136261);
    13b0:	dc5b0b13          	addi	s6,s6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    13b4:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    13b8:	0007cc03          	lbu	s8,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    13bc:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    13c0:	016c4c33          	xor	s8,s8,s6
    13c4:	02cc0b33          	mul	s6,s8,a2
    for (uint32_t i = 0; i < count; ++i)
    13c8:	fed798e3          	bne	a5,a3,13b8 <main+0x3e8>
    13cc:	01812783          	lw	a5,24(sp)
            if (has_next) {
    13d0:	00001f37          	lui	t5,0x1
    13d4:	00100593          	li	a1,1
    13d8:	00378513          	addi	a0,a5,3
    13dc:	801f0613          	addi	a2,t5,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
    13e0:	7ff50513          	addi	a0,a0,2047
    13e4:	40f585b3          	sub	a1,a1,a5
            out[pos * 2U + c] = v;
    13e8:	01e78f33          	add	t5,a5,t5
    for (uint32_t i = 0; i < count; ++i)
    13ec:	000a8713          	mv	a4,s5
    13f0:	04c0006f          	j	143c <main+0x46c>
                if (v1 > v) v = v1;
    13f4:	00274683          	lbu	a3,2(a4)
    13f8:	01869893          	slli	a7,a3,0x18
    13fc:	4188d893          	srai	a7,a7,0x18
    1400:	0108d463          	bge	a7,a6,1408 <main+0x438>
    1404:	00080693          	mv	a3,a6
            out[pos * 2U + c] = v;
    1408:	00d78023          	sb	a3,0(a5)
                if (v1 > v) v = v1;
    140c:	00174803          	lbu	a6,1(a4)
    1410:	00374683          	lbu	a3,3(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1414:	00470713          	addi	a4,a4,4
                if (v1 > v) v = v1;
    1418:	01881893          	slli	a7,a6,0x18
    141c:	01869e13          	slli	t3,a3,0x18
    1420:	4188d893          	srai	a7,a7,0x18
    1424:	418e5e13          	srai	t3,t3,0x18
    1428:	011e5463          	bge	t3,a7,1430 <main+0x460>
    142c:	00080693          	mv	a3,a6
            out[pos * 2U + c] = v;
    1430:	00d780a3          	sb	a3,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1434:	00278793          	addi	a5,a5,2
    1438:	02f50463          	beq	a0,a5,1460 <main+0x490>
            if (has_next) {
    143c:	00f586b3          	add	a3,a1,a5
            int8_t v = in[i0 * 2U + c];
    1440:	00070803          	lb	a6,0(a4)
            if (has_next) {
    1444:	fac698e3          	bne	a3,a2,13f4 <main+0x424>
            int8_t v = in[i0 * 2U + c];
    1448:	00170683          	lb	a3,1(a4)
            out[pos * 2U + c] = v;
    144c:	810f0023          	sb	a6,-2048(t5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1450:	00278793          	addi	a5,a5,2
            out[pos * 2U + c] = v;
    1454:	fed78fa3          	sb	a3,-1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1458:	00470713          	addi	a4,a4,4
    145c:	fef510e3          	bne	a0,a5,143c <main+0x46c>
    stage_xor ^= h_red1_hw;
    p_main = &buf1; p_next = &buf0;

    // Red 2: (2049 -> 1025, 2->2)
    maxpool_2ch(p_main->bytes, buf_skip.bytes, 2049U, 2U);
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1460:	000016b7          	lui	a3,0x1
    1464:	80003637          	lui	a2,0x80003
    1468:	05c10813          	addi	a6,sp,92
    146c:	05810513          	addi	a0,sp,88
    1470:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
    1474:	00000793          	li	a5,0
    1478:	00100713          	li	a4,1
    147c:	c3460613          	addi	a2,a2,-972 # 80002c34 <buf0>
    1480:	c3090593          	addi	a1,s2,-976
    1484:	02612023          	sw	t1,32(sp)
    1488:	00712e23          	sw	t2,28(sp)
    148c:	f44ff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    1490:	04050063          	beqz	a0,14d0 <main+0x500>
    LOG("END_AFIB_E2E\n");
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return h_red1_hw != h_red1_sw;
}
    1494:	09c12083          	lw	ra,156(sp)
    1498:	09812403          	lw	s0,152(sp)
    149c:	09412483          	lw	s1,148(sp)
    14a0:	09012903          	lw	s2,144(sp)
    14a4:	08c12983          	lw	s3,140(sp)
    14a8:	08812a03          	lw	s4,136(sp)
    14ac:	08412a83          	lw	s5,132(sp)
    14b0:	08012b03          	lw	s6,128(sp)
    14b4:	07c12b83          	lw	s7,124(sp)
    14b8:	07812c03          	lw	s8,120(sp)
    14bc:	07412c83          	lw	s9,116(sp)
    14c0:	07012d03          	lw	s10,112(sp)
    14c4:	06c12d83          	lw	s11,108(sp)
    14c8:	0a010113          	addi	sp,sp,160
    14cc:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    14d0:	800037b7          	lui	a5,0x80003
    14d4:	000016b7          	lui	a3,0x1
    14d8:	c3478593          	addi	a1,a5,-972 # 80002c34 <buf0>
    14dc:	c3090613          	addi	a2,s2,-976
    14e0:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x61d>
    14e4:	05c10813          	addi	a6,sp,92
    14e8:	f8000793          	li	a5,-128
    14ec:	00200713          	li	a4,2
    14f0:	05810513          	addi	a0,sp,88
    14f4:	edcff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    14f8:	f8051ee3          	bnez	a0,1494 <main+0x4c4>
    14fc:	01812503          	lw	a0,24(sp)
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1500:	02012303          	lw	t1,32(sp)
    1504:	01c12383          	lw	t2,28(sp)
    1508:	003a8f13          	addi	t5,s5,3
    150c:	7fff0f13          	addi	t5,t5,2047
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    1510:	000a0813          	mv	a6,s4
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1514:	3b000eb7          	lui	t4,0x3b000
    1518:	45000e37          	lui	t3,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    151c:	000082b7          	lui	t0,0x8
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1520:	07f00f93          	li	t6,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1524:	00050683          	lb	a3,0(a0)
    1528:	00030603          	lb	a2,0(t1)
    for (uint32_t i = 0; i < count; ++i) {
    152c:	00150513          	addi	a0,a0,1
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1530:	41f6d793          	srai	a5,a3,0x1f
    1534:	0106d713          	srli	a4,a3,0x10
    1538:	01079793          	slli	a5,a5,0x10
    153c:	00f707b3          	add	a5,a4,a5
    1540:	41f65713          	srai	a4,a2,0x1f
    1544:	01069593          	slli	a1,a3,0x10
    1548:	01071713          	slli	a4,a4,0x10
    154c:	01065693          	srli	a3,a2,0x10
    1550:	00e68733          	add	a4,a3,a4
    1554:	01061613          	slli	a2,a2,0x10
    1558:	03c63633          	mulhu	a2,a2,t3
    for (uint32_t i = 0; i < count; ++i) {
    155c:	00130313          	addi	t1,t1,1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1560:	fff28693          	addi	a3,t0,-1 # 7fff <__crt0_copy_data_src_begin+0x4bdf>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1564:	03d787b3          	mul	a5,a5,t4
    1568:	03d5b5b3          	mulhu	a1,a1,t4
    156c:	03c70733          	mul	a4,a4,t3
    1570:	00b787b3          	add	a5,a5,a1
    1574:	00c70733          	add	a4,a4,a2
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
    1578:	00e787b3          	add	a5,a5,a4
    157c:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1580:	01079613          	slli	a2,a5,0x10
    1584:	4107d713          	srai	a4,a5,0x10
    1588:	01065613          	srli	a2,a2,0x10
    158c:	0007d463          	bgez	a5,1594 <main+0x5c4>
    1590:	000086b7          	lui	a3,0x8
    1594:	00c6b7b3          	sltu	a5,a3,a2
    1598:	00e787b3          	add	a5,a5,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    159c:	00ffd463          	bge	t6,a5,15a4 <main+0x5d4>
    15a0:	07f00793          	li	a5,127
    15a4:	00f80023          	sb	a5,0(a6)
    for (uint32_t i = 0; i < count; ++i) {
    15a8:	00180813          	addi	a6,a6,1
    15ac:	f7e31ce3          	bne	t1,t5,1524 <main+0x554>
    15b0:	003a0613          	addi	a2,s4,3
    uint32_t hash = UINT32_C(2166136261);
    15b4:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15b8:	010006b7          	lui	a3,0x1000
    15bc:	7ff60613          	addi	a2,a2,2047
    uint32_t hash = UINT32_C(2166136261);
    15c0:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15c4:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    15c8:	0009c703          	lbu	a4,0(s3)
    for (uint32_t i = 0; i < count; ++i)
    15cc:	00198993          	addi	s3,s3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15d0:	00f747b3          	xor	a5,a4,a5
    15d4:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
    15d8:	ff3618e3          	bne	a2,s3,15c8 <main+0x5f8>
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    15dc:	00f4c7b3          	xor	a5,s1,a5
    15e0:	02f12423          	sw	a5,40(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    15e4:	001967b7          	lui	a5,0x196
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    15e8:	000a8693          	mv	a3,s5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    15ec:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
    15f0:	000a0913          	mv	s2,s4
    15f4:	03612c23          	sw	s6,56(sp)
    15f8:	00f12e23          	sw	a5,28(sp)
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    15fc:	02012023          	sw	zero,32(sp)
    1600:	40100993          	li	s3,1025
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1604:	00200a13          	li	s4,2
    1608:	40000ab7          	lui	s5,0x40000
    160c:	03812a23          	sw	s8,52(sp)
    1610:	03912e23          	sw	s9,60(sp)
    1614:	04912023          	sw	s1,64(sp)
    1618:	05a12223          	sw	s10,68(sp)
    161c:	02812223          	sw	s0,36(sp)
    1620:	00068b13          	mv	s6,a3
    1624:	05712423          	sw	s7,72(sp)
    1628:	04712623          	sw	t2,76(sp)
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    162c:	fff98493          	addi	s1,s3,-1
    1630:	009a04b3          	add	s1,s4,s1
    1634:	0144beb3          	sltu	t4,s1,s4
    1638:	000e8413          	mv	s0,t4
    163c:	0344d4b3          	divu	s1,s1,s4
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1640:	080e9a63          	bnez	t4,16d4 <main+0x704>
    1644:	02412683          	lw	a3,36(sp)
    1648:	00090793          	mv	a5,s2
    164c:	01812703          	lw	a4,24(sp)
            int8_t v = in[i0 * 2U + c];
    1650:	00078503          	lb	a0,0(a5)
    1654:	001a1813          	slli	a6,s4,0x1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1658:	00000613          	li	a2,0
            if (has_next) {
    165c:	0336e663          	bltu	a3,s3,1688 <main+0x6b8>
            out[pos * 2U + c] = v;
    1660:	00a70023          	sb	a0,0(a4)
            int8_t v = in[i0 * 2U + c];
    1664:	00178583          	lb	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1668:	00160613          	addi	a2,a2,1
    166c:	014686b3          	add	a3,a3,s4
            out[pos * 2U + c] = v;
    1670:	00b700a3          	sb	a1,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1674:	010787b3          	add	a5,a5,a6
    1678:	04967e63          	bgeu	a2,s1,16d4 <main+0x704>
            int8_t v = in[i0 * 2U + c];
    167c:	00078503          	lb	a0,0(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1680:	00270713          	addi	a4,a4,2
            if (has_next) {
    1684:	fd36fee3          	bgeu	a3,s3,1660 <main+0x690>
                if (v1 > v) v = v1;
    1688:	0027c583          	lbu	a1,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    168c:	00160613          	addi	a2,a2,1
    1690:	014686b3          	add	a3,a3,s4
                if (v1 > v) v = v1;
    1694:	01859893          	slli	a7,a1,0x18
    1698:	4188d893          	srai	a7,a7,0x18
    169c:	00a8d463          	bge	a7,a0,16a4 <main+0x6d4>
    16a0:	00050593          	mv	a1,a0
            out[pos * 2U + c] = v;
    16a4:	00b70023          	sb	a1,0(a4)
                if (v1 > v) v = v1;
    16a8:	0037c503          	lbu	a0,3(a5)
    16ac:	0017c583          	lbu	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16b0:	010787b3          	add	a5,a5,a6
                if (v1 > v) v = v1;
    16b4:	01851893          	slli	a7,a0,0x18
    16b8:	01859313          	slli	t1,a1,0x18
    16bc:	4188d893          	srai	a7,a7,0x18
    16c0:	41835313          	srai	t1,t1,0x18
    16c4:	01135463          	bge	t1,a7,16cc <main+0x6fc>
    16c8:	00050593          	mv	a1,a0
            out[pos * 2U + c] = v;
    16cc:	00b700a3          	sb	a1,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16d0:	fa9666e3          	bltu	a2,s1,167c <main+0x6ac>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16d4:	05812703          	lw	a4,88(sp)
    16d8:	01c12683          	lw	a3,28(sp)
    16dc:	3c6ef7b7          	lui	a5,0x3c6ef
    16e0:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    16e4:	02d70733          	mul	a4,a4,a3
    16e8:	00f70733          	add	a4,a4,a5
    16ec:	02d706b3          	mul	a3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    16f0:	01475713          	srli	a4,a4,0x14
    16f4:	80070f13          	addi	t5,a4,-2048
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16f8:	01c12703          	lw	a4,28(sp)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    16fc:	01eda023          	sw	t5,0(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1700:	00f686b3          	add	a3,a3,a5
    1704:	02e68733          	mul	a4,a3,a4
    1708:	00269813          	slli	a6,a3,0x2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    170c:	01412683          	lw	a3,20(sp)
    1710:	00285813          	srli	a6,a6,0x2
    1714:	01586833          	or	a6,a6,s5
    1718:	0106a023          	sw	a6,0(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    171c:	01c12683          	lw	a3,28(sp)
    1720:	00f70733          	add	a4,a4,a5
    1724:	02d70633          	mul	a2,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1728:	01875693          	srli	a3,a4,0x18
    172c:	01012703          	lw	a4,16(sp)
    1730:	0076f693          	andi	a3,a3,7
    1734:	00568693          	addi	a3,a3,5
    1738:	00d72023          	sw	a3,0(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    173c:	01c12703          	lw	a4,28(sp)
    1740:	00f60633          	add	a2,a2,a5
    1744:	02e60733          	mul	a4,a2,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1748:	01465613          	srli	a2,a2,0x14
    174c:	80060f93          	addi	t6,a2,-2048
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1750:	01c12603          	lw	a2,28(sp)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1754:	01fda223          	sw	t6,4(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1758:	00f70733          	add	a4,a4,a5
    175c:	02c70633          	mul	a2,a4,a2
    1760:	00271893          	slli	a7,a4,0x2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1764:	01412703          	lw	a4,20(sp)
    1768:	0028d893          	srli	a7,a7,0x2
    176c:	0158e8b3          	or	a7,a7,s5
    1770:	01172223          	sw	a7,4(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1774:	00f60633          	add	a2,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1778:	01865e13          	srli	t3,a2,0x18
    177c:	01012783          	lw	a5,16(sp)
    1780:	007e7e13          	andi	t3,t3,7
    1784:	005e0e13          	addi	t3,t3,5 # 45000005 <__neorv32_ram_size+0x44ff0005>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1788:	04c12c23          	sw	a2,88(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    178c:	01c7a223          	sw	t3,4(a5)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1790:	10098063          	beqz	s3,1890 <main+0x8c0>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1794:	00100793          	li	a5,1
    1798:	00d793b3          	sll	t2,a5,a3
    179c:	01c792b3          	sll	t0,a5,t3
    17a0:	fff38393          	addi	t2,t2,-1
    17a4:	fff28293          	addi	t0,t0,-1
    17a8:	00199b93          	slli	s7,s3,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    17ac:	0013dc93          	srli	s9,t2,0x1
    17b0:	0012dc13          	srli	s8,t0,0x1
    17b4:	012b8bb3          	add	s7,s7,s2
    17b8:	00090593          	mv	a1,s2
    17bc:	000b0513          	mv	a0,s6
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    17c0:	08000d13          	li	s10,128
    17c4:	03412623          	sw	s4,44(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    17c8:	00058603          	lb	a2,0(a1)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    17cc:	00000313          	li	t1,0
    17d0:	00000a13          	li	s4,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    17d4:	00461613          	slli	a2,a2,0x4
    const int32_t corrected = raw + q_bias[ch];
    17d8:	01e60633          	add	a2,a2,t5
    const int64_t product = (int64_t)corrected * q_mult[ch];
    17dc:	03060733          	mul	a4,a2,a6
    17e0:	03061633          	mulh	a2,a2,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    17e4:	015707b3          	add	a5,a4,s5
    17e8:	00e7b733          	sltu	a4,a5,a4
    17ec:	01f7d793          	srli	a5,a5,0x1f
    17f0:	00c70733          	add	a4,a4,a2
    17f4:	00171713          	slli	a4,a4,0x1
    17f8:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    17fc:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1800:	00f3f633          	and	a2,t2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1804:	01970733          	add	a4,a4,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1808:	00c73733          	sltu	a4,a4,a2
    180c:	40d7d7b3          	sra	a5,a5,a3
    1810:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1814:	00074863          	bltz	a4,1824 <main+0x854>
    1818:	07f00a13          	li	s4,127
    181c:	01a70463          	beq	a4,s10,1824 <main+0x854>
    1820:	00070a13          	mv	s4,a4
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1824:	01450023          	sb	s4,0(a0)
    1828:	00158603          	lb	a2,1(a1)
    for (uint32_t pos = 0; pos < len; ++pos) {
    182c:	00258593          	addi	a1,a1,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1830:	00461613          	slli	a2,a2,0x4
    const int32_t corrected = raw + q_bias[ch];
    1834:	01f60633          	add	a2,a2,t6
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1838:	03160733          	mul	a4,a2,a7
    183c:	03161633          	mulh	a2,a2,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1840:	015707b3          	add	a5,a4,s5
    1844:	00e7b733          	sltu	a4,a5,a4
    1848:	01f7d793          	srli	a5,a5,0x1f
    184c:	00c70733          	add	a4,a4,a2
    1850:	00171713          	slli	a4,a4,0x1
    1854:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1858:	01f7d613          	srli	a2,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    185c:	00f2f733          	and	a4,t0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1860:	01860633          	add	a2,a2,s8
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1864:	00e63733          	sltu	a4,a2,a4
    1868:	41c7d7b3          	sra	a5,a5,t3
    186c:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1870:	0007c863          	bltz	a5,1880 <main+0x8b0>
    1874:	07f00313          	li	t1,127
    1878:	01a78463          	beq	a5,s10,1880 <main+0x8b0>
    187c:	00078313          	mv	t1,a5
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1880:	006500a3          	sb	t1,1(a0)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1884:	00250513          	addi	a0,a0,2
    1888:	f57590e3          	bne	a1,s7,17c8 <main+0x7f8>
    188c:	02c12a03          	lw	s4,44(sp)
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    1890:	05c10813          	addi	a6,sp,92
    1894:	00000793          	li	a5,0
    1898:	00100713          	li	a4,1
    189c:	00098693          	mv	a3,s3
    18a0:	00090613          	mv	a2,s2
    18a4:	000b0593          	mv	a1,s6
    18a8:	05810513          	addi	a0,sp,88
    18ac:	03d12623          	sw	t4,44(sp)
    18b0:	b20ff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    18b4:	be0510e3          	bnez	a0,1494 <main+0x4c4>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    18b8:	05c10813          	addi	a6,sp,92
    18bc:	f8000793          	li	a5,-128
    18c0:	00100713          	li	a4,1
    18c4:	00098693          	mv	a3,s3
    18c8:	000b0613          	mv	a2,s6
    18cc:	00090593          	mv	a1,s2
    18d0:	05810513          	addi	a0,sp,88
    18d4:	afcff0ef          	jal	bd0 <run_conv_layer.constprop.0>
    18d8:	ba051ee3          	bnez	a0,1494 <main+0x4c4>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    18dc:	02c12e83          	lw	t4,44(sp)
    18e0:	080e9463          	bnez	t4,1968 <main+0x998>
    18e4:	02412683          	lw	a3,36(sp)
            out[pos * 2U] = in[i0 * 2U];
    18e8:	000b0793          	mv	a5,s6
    18ec:	00078603          	lb	a2,0(a5)
    18f0:	001a1593          	slli	a1,s4,0x1
    18f4:	00090713          	mv	a4,s2
        if (i0 + 1U < len_in) {
    18f8:	0336e663          	bltu	a3,s3,1924 <main+0x954>
            out[pos * 2U] = in[i0 * 2U];
    18fc:	00c70023          	sb	a2,0(a4)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
    1900:	00178603          	lb	a2,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1904:	00140413          	addi	s0,s0,1
    1908:	014686b3          	add	a3,a3,s4
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    190c:	00c700a3          	sb	a2,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1910:	00b787b3          	add	a5,a5,a1
    1914:	04947a63          	bgeu	s0,s1,1968 <main+0x998>
            out[pos * 2U] = in[i0 * 2U];
    1918:	00078603          	lb	a2,0(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    191c:	00270713          	addi	a4,a4,2
        if (i0 + 1U < len_in) {
    1920:	fd36fee3          	bgeu	a3,s3,18fc <main+0x92c>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1924:	00278503          	lb	a0,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1928:	00140413          	addi	s0,s0,1
    192c:	014686b3          	add	a3,a3,s4
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1930:	00c50533          	add	a0,a0,a2
    1934:	01f55613          	srli	a2,a0,0x1f
    1938:	00a60633          	add	a2,a2,a0
    193c:	40165613          	srai	a2,a2,0x1
    1940:	00c70023          	sb	a2,0(a4)
    1944:	00378603          	lb	a2,3(a5)
    1948:	00178503          	lb	a0,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    194c:	00b787b3          	add	a5,a5,a1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1950:	00c50533          	add	a0,a0,a2
    1954:	01f55613          	srli	a2,a0,0x1f
    1958:	00a60633          	add	a2,a2,a0
    195c:	40165613          	srai	a2,a2,0x1
    1960:	00c700a3          	sb	a2,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1964:	fa946ae3          	bltu	s0,s1,1918 <main+0x948>
    uint32_t hash = UINT32_C(2166136261);
    1968:	811ca7b7          	lui	a5,0x811ca
        residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, next_len * 2U);
    196c:	00149f13          	slli	t5,s1,0x1
    uint32_t hash = UINT32_C(2166136261);
    1970:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    for (uint32_t i = 0; i < count; ++i) {
    1974:	0c0f0e63          	beqz	t5,1a50 <main+0xa80>
    1978:	01812883          	lw	a7,24(sp)
    197c:	00090813          	mv	a6,s2
    1980:	000b0513          	mv	a0,s6
    1984:	012f02b3          	add	t0,t5,s2
    1988:	000b0313          	mv	t1,s6
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    198c:	3b000eb7          	lui	t4,0x3b000
    1990:	45000e37          	lui	t3,0x45000
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1994:	07f00f93          	li	t6,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1998:	00088603          	lb	a2,0(a7)
    199c:	00080683          	lb	a3,0(a6)
    for (uint32_t i = 0; i < count; ++i) {
    19a0:	00188893          	addi	a7,a7,1
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    19a4:	41f65793          	srai	a5,a2,0x1f
    19a8:	01065713          	srli	a4,a2,0x10
    19ac:	01079793          	slli	a5,a5,0x10
    19b0:	00f707b3          	add	a5,a4,a5
    19b4:	41f6d713          	srai	a4,a3,0x1f
    19b8:	0106d593          	srli	a1,a3,0x10
    19bc:	01071713          	slli	a4,a4,0x10
    19c0:	00e58733          	add	a4,a1,a4
    19c4:	01061613          	slli	a2,a2,0x10
    19c8:	01069693          	slli	a3,a3,0x10
    19cc:	03c6b6b3          	mulhu	a3,a3,t3
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    19d0:	000085b7          	lui	a1,0x8
    for (uint32_t i = 0; i < count; ++i) {
    19d4:	00180813          	addi	a6,a6,1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    19d8:	fff58593          	addi	a1,a1,-1 # 7fff <__crt0_copy_data_src_begin+0x4bdf>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    19dc:	03d787b3          	mul	a5,a5,t4
    19e0:	03d63633          	mulhu	a2,a2,t4
    19e4:	03c70733          	mul	a4,a4,t3
    19e8:	00c787b3          	add	a5,a5,a2
    19ec:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
    19f0:	00e787b3          	add	a5,a5,a4
    19f4:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    19f8:	01079693          	slli	a3,a5,0x10
    19fc:	4107d713          	srai	a4,a5,0x10
    1a00:	0106d693          	srli	a3,a3,0x10
    1a04:	0007d463          	bgez	a5,1a0c <main+0xa3c>
    1a08:	000085b7          	lui	a1,0x8
    1a0c:	00d5b7b3          	sltu	a5,a1,a3
    1a10:	00e787b3          	add	a5,a5,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1a14:	00ffd463          	bge	t6,a5,1a1c <main+0xa4c>
    1a18:	07f00793          	li	a5,127
    1a1c:	00f30023          	sb	a5,0(t1)
    for (uint32_t i = 0; i < count; ++i) {
    1a20:	00130313          	addi	t1,t1,1
    1a24:	f6581ae3          	bne	a6,t0,1998 <main+0x9c8>
    uint32_t hash = UINT32_C(2166136261);
    1a28:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1a2c:	010006b7          	lui	a3,0x1000
    1a30:	01eb0f33          	add	t5,s6,t5
    uint32_t hash = UINT32_C(2166136261);
    1a34:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1a38:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1a3c:	00054703          	lbu	a4,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    1a40:	00150513          	addi	a0,a0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1a44:	00f747b3          	xor	a5,a4,a5
    1a48:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
    1a4c:	feaf18e3          	bne	t5,a0,1a3c <main+0xa6c>
    for (uint32_t b = 0; b < 8U; ++b) {
    1a50:	02012703          	lw	a4,32(sp)
    1a54:	00170713          	addi	a4,a4,1
    1a58:	02e12023          	sw	a4,32(sp)
        stage_xor ^= fnv1a(p_main->bytes, cur_len * 2U);
    1a5c:	02812703          	lw	a4,40(sp)
    1a60:	00f747b3          	xor	a5,a4,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    1a64:	02012703          	lw	a4,32(sp)
        stage_xor ^= fnv1a(p_main->bytes, cur_len * 2U);
    1a68:	02f12423          	sw	a5,40(sp)
    for (uint32_t b = 0; b < 8U; ++b) {
    1a6c:	00800793          	li	a5,8
    1a70:	02f70a63          	beq	a4,a5,1aa4 <main+0xad4>
    1a74:	000b0793          	mv	a5,s6
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1a78:	02412a03          	lw	s4,36(sp)
    for (uint32_t b = 0; b < 8U; ++b) {
    1a7c:	00090b13          	mv	s6,s2
    1a80:	00048993          	mv	s3,s1
    1a84:	00078913          	mv	s2,a5
    1a88:	ba5ff06f          	j	162c <main+0x65c>
        LOG("AFIB_E2E_ERROR,RED1\n");
    1a8c:	000035b7          	lui	a1,0x3
    1a90:	fff50537          	lui	a0,0xfff50
    1a94:	e7858593          	addi	a1,a1,-392 # 2e78 <__fini_array_end>
    1a98:	318010ef          	jal	2db0 <neorv32_uart_printf>
        return 1;
    1a9c:	00100513          	li	a0,1
    1aa0:	9f5ff06f          	j	1494 <main+0x4c4>
    1aa4:	04812b83          	lw	s7,72(sp)
    1aa8:	04c12383          	lw	t2,76(sp)
    1aac:	000b0293          	mv	t0,s6
    1ab0:	03412c03          	lw	s8,52(sp)
    1ab4:	03c12c83          	lw	s9,60(sp)
    1ab8:	04012483          	lw	s1,64(sp)
    1abc:	04412d03          	lw	s10,68(sp)
    1ac0:	03812b03          	lw	s6,56(sp)
    1ac4:	05812783          	lw	a5,88(sp)
    for (uint32_t c = 0; c < ch; ++c) {
    1ac8:	02012883          	lw	a7,32(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1acc:	001965b7          	lui	a1,0x196
    1ad0:	3c6ef637          	lui	a2,0x3c6ef
    sw_red1 = cycle() - tc0;
    1ad4:	41738733          	sub	a4,t2,s7
    1ad8:	00090e13          	mv	t3,s2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1adc:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1ae0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    sw_red1 = cycle() - tc0;
    1ae4:	00e12c23          	sw	a4,24(sp)
    1ae8:	00000693          	li	a3,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1aec:	40000837          	lui	a6,0x40000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1af0:	02b787b3          	mul	a5,a5,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1af4:	01412703          	lw	a4,20(sp)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1af8:	00dd8eb3          	add	t4,s11,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1afc:	00d70333          	add	t1,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1b00:	01012703          	lw	a4,16(sp)
    1b04:	00d70533          	add	a0,a4,a3
    for (uint32_t c = 0; c < ch; ++c) {
    1b08:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b0c:	00c787b3          	add	a5,a5,a2
    1b10:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1b14:	0147d793          	srli	a5,a5,0x14
    1b18:	80078793          	addi	a5,a5,-2048
    1b1c:	00fea023          	sw	a5,0(t4) # 3b000000 <__neorv32_ram_size+0x3aff0000>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b20:	00c70733          	add	a4,a4,a2
    1b24:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b28:	00271713          	slli	a4,a4,0x2
    1b2c:	00275713          	srli	a4,a4,0x2
    1b30:	01076733          	or	a4,a4,a6
    1b34:	00e32023          	sw	a4,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b38:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1b3c:	0187d713          	srli	a4,a5,0x18
    1b40:	00777713          	andi	a4,a4,7
    1b44:	00570713          	addi	a4,a4,5
    1b48:	00e52023          	sw	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
    for (uint32_t c = 0; c < ch; ++c) {
    1b4c:	fb1692e3          	bne	a3,a7,1af0 <main+0xb20>
    1b50:	04f12c23          	sw	a5,88(sp)
    const uint32_t shift = q_shift[ch];
    1b54:	01012783          	lw	a5,16(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1b58:	01412703          	lw	a4,20(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1b5c:	000e0593          	mv	a1,t3
    const uint32_t shift = q_shift[ch];
    1b60:	0007af03          	lw	t5,0(a5)
    1b64:	0047ae83          	lw	t4,4(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1b68:	00100793          	li	a5,1
    1b6c:	01e79fb3          	sll	t6,a5,t5
    1b70:	01d797b3          	sll	a5,a5,t4
    1b74:	ffff8f93          	addi	t6,t6,-1
    1b78:	fff78513          	addi	a0,a5,-1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1b7c:	01c12e23          	sw	t3,28(sp)
    const int32_t corrected = raw + q_bias[ch];
    1b80:	000da903          	lw	s2,0(s11)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1b84:	00072303          	lw	t1,0(a4)
    const int32_t corrected = raw + q_bias[ch];
    1b88:	004da983          	lw	s3,4(s11)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1b8c:	00472883          	lw	a7,4(a4)
    1b90:	00028613          	mv	a2,t0
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1b94:	001fda13          	srli	s4,t6,0x1
    1b98:	00155a93          	srli	s5,a0,0x1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1b9c:	40000837          	lui	a6,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1ba0:	07f00413          	li	s0,127
    1ba4:	40228e13          	addi	t3,t0,1026
    1ba8:	0700006f          	j	1c18 <main+0xc48>
    1bac:	00070293          	mv	t0,a4
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1bb0:	00558023          	sb	t0,0(a1)
    1bb4:	00160683          	lb	a3,1(a2)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1bb8:	00000293          	li	t0,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1bbc:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    1bc0:	013686b3          	add	a3,a3,s3
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1bc4:	03168733          	mul	a4,a3,a7
    1bc8:	031696b3          	mulh	a3,a3,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1bcc:	010707b3          	add	a5,a4,a6
    1bd0:	00e7b733          	sltu	a4,a5,a4
    1bd4:	01f7d793          	srli	a5,a5,0x1f
    1bd8:	00d70733          	add	a4,a4,a3
    1bdc:	00171713          	slli	a4,a4,0x1
    1be0:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1be4:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1be8:	00f576b3          	and	a3,a0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1bec:	01570733          	add	a4,a4,s5
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1bf0:	00d73733          	sltu	a4,a4,a3
    1bf4:	41d7d7b3          	sra	a5,a5,t4
    1bf8:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1bfc:	00074663          	bltz	a4,1c08 <main+0xc38>
    1c00:	06e44863          	blt	s0,a4,1c70 <main+0xca0>
    1c04:	00070293          	mv	t0,a4
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1c08:	005580a3          	sb	t0,1(a1)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1c0c:	00260613          	addi	a2,a2,2
    1c10:	00258593          	addi	a1,a1,2
    1c14:	07c60263          	beq	a2,t3,1c78 <main+0xca8>
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1c18:	00060683          	lb	a3,0(a2)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1c1c:	00000293          	li	t0,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1c20:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    1c24:	012686b3          	add	a3,a3,s2
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1c28:	02668733          	mul	a4,a3,t1
    1c2c:	026696b3          	mulh	a3,a3,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1c30:	010707b3          	add	a5,a4,a6
    1c34:	00e7b733          	sltu	a4,a5,a4
    1c38:	01f7d793          	srli	a5,a5,0x1f
    1c3c:	00d70733          	add	a4,a4,a3
    1c40:	00171713          	slli	a4,a4,0x1
    1c44:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1c48:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1c4c:	00fff6b3          	and	a3,t6,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1c50:	01470733          	add	a4,a4,s4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1c54:	00d73733          	sltu	a4,a4,a3
    1c58:	41e7d7b3          	sra	a5,a5,t5
    1c5c:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1c60:	f40748e3          	bltz	a4,1bb0 <main+0xbe0>
    1c64:	f4e454e3          	bge	s0,a4,1bac <main+0xbdc>
    1c68:	07f00293          	li	t0,127
    1c6c:	f45ff06f          	j	1bb0 <main+0xbe0>
    1c70:	07f00293          	li	t0,127
    1c74:	f95ff06f          	j	1c08 <main+0xc38>
    1c78:	80000737          	lui	a4,0x80000
    1c7c:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
    1c80:	01c12e03          	lw	t3,28(sp)
    1c84:	05812783          	lw	a5,88(sp)
    1c88:	40768513          	addi	a0,a3,1031
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c8c:	001965b7          	lui	a1,0x196
    1c90:	3c6ef637          	lui	a2,0x3c6ef
    1c94:	7ff50513          	addi	a0,a0,2047
    1c98:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1c9c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t pos = 0; pos < len; ++pos) {
    1ca0:	00068713          	mv	a4,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ca4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    1ca8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1cac:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1cb0:	0187d693          	srli	a3,a5,0x18
    1cb4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1cb8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1cbc:	fea714e3          	bne	a4,a0,1ca4 <main+0xcd4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1cc0:	00196637          	lui	a2,0x196
    1cc4:	3c6ef6b7          	lui	a3,0x3c6ef
    1cc8:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1ccc:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t i = 0; i < count; ++i)
    1cd0:	00000713          	li	a4,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1cd4:	40000837          	lui	a6,0x40000
    for (uint32_t c = 0; c < ch; ++c) {
    1cd8:	00c00513          	li	a0,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1cdc:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1ce0:	01412583          	lw	a1,20(sp)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1ce4:	00ed8eb3          	add	t4,s11,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1ce8:	00e58333          	add	t1,a1,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1cec:	01012583          	lw	a1,16(sp)
    1cf0:	00e588b3          	add	a7,a1,a4
    for (uint32_t c = 0; c < ch; ++c) {
    1cf4:	00470713          	addi	a4,a4,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1cf8:	00d787b3          	add	a5,a5,a3
    1cfc:	02c785b3          	mul	a1,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1d00:	0147d793          	srli	a5,a5,0x14
    1d04:	80078793          	addi	a5,a5,-2048
    1d08:	00fea023          	sw	a5,0(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1d0c:	00d585b3          	add	a1,a1,a3
    1d10:	02c587b3          	mul	a5,a1,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1d14:	00259593          	slli	a1,a1,0x2
    1d18:	0025d593          	srli	a1,a1,0x2
    1d1c:	0105e5b3          	or	a1,a1,a6
    1d20:	00b32023          	sw	a1,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1d24:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1d28:	0187d593          	srli	a1,a5,0x18
    1d2c:	0075f593          	andi	a1,a1,7
    1d30:	00558593          	addi	a1,a1,5
    1d34:	00b8a023          	sw	a1,0(a7)
    for (uint32_t c = 0; c < ch; ++c) {
    1d38:	faa712e3          	bne	a4,a0,1cdc <main+0xd0c>
    1d3c:	04f12c23          	sw	a5,88(sp)
    1d40:	01412303          	lw	t1,20(sp)
    1d44:	01012783          	lw	a5,16(sp)
    for (uint32_t c = 0; c < 3U; ++c) {
    1d48:	000012b7          	lui	t0,0x1
    1d4c:	000d8e93          	mv	t4,s11
    1d50:	c0628293          	addi	t0,t0,-1018 # c06 <run_conv_layer.constprop.0+0x36>
    1d54:	05410893          	addi	a7,sp,84
    for (uint32_t c = 0; c < ch; ++c) {
    1d58:	00000813          	li	a6,0
    1d5c:	402e0693          	addi	a3,t3,1026 # 45000402 <__neorv32_ram_size+0x44ff0402>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1d60:	400009b7          	lui	s3,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1d64:	00100913          	li	s2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1d68:	f8000a13          	li	s4,-128
    1d6c:	07f00a93          	li	s5,127
        for (uint32_t i = 0; i < flat_len; ++i)
    1d70:	80000737          	lui	a4,0x80000
    1d74:	02470713          	addi	a4,a4,36 # 80000024 <w_buf>
    1d78:	00e805b3          	add	a1,a6,a4
        int32_t sum = 0;
    1d7c:	00000513          	li	a0,0
    for (uint32_t c = 0; c < ch; ++c) {
    1d80:	000e0713          	mv	a4,t3
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1d84:	00070603          	lb	a2,0(a4)
    1d88:	00058f03          	lb	t5,0(a1)
        for (uint32_t i = 0; i < flat_len; ++i)
    1d8c:	00170713          	addi	a4,a4,1
    1d90:	00158593          	addi	a1,a1,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1d94:	03e60633          	mul	a2,a2,t5
    1d98:	00c50533          	add	a0,a0,a2
        for (uint32_t i = 0; i < flat_len; ++i)
    1d9c:	fee694e3          	bne	a3,a4,1d84 <main+0xdb4>
    const int32_t corrected = raw + q_bias[ch];
    1da0:	000ea603          	lw	a2,0(t4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1da4:	00032703          	lw	a4,0(t1)
    const uint32_t shift = q_shift[ch];
    1da8:	0007af03          	lw	t5,0(a5)
    const int32_t corrected = raw + q_bias[ch];
    1dac:	00c50533          	add	a0,a0,a2
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1db0:	02e505b3          	mul	a1,a0,a4
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1db4:	01e91fb3          	sll	t6,s2,t5
    1db8:	ffff8f93          	addi	t6,t6,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1dbc:	001fd613          	srli	a2,t6,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1dc0:	02e51533          	mulh	a0,a0,a4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1dc4:	01358733          	add	a4,a1,s3
    1dc8:	00b73433          	sltu	s0,a4,a1
    1dcc:	01f75713          	srli	a4,a4,0x1f
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1dd0:	f8000593          	li	a1,-128
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1dd4:	00a40533          	add	a0,s0,a0
    1dd8:	00151513          	slli	a0,a0,0x1
    1ddc:	00e50733          	add	a4,a0,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1de0:	01f75513          	srli	a0,a4,0x1f
    1de4:	00a60633          	add	a2,a2,a0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1de8:	00efffb3          	and	t6,t6,a4
    1dec:	41e75533          	sra	a0,a4,t5
    1df0:	01f63733          	sltu	a4,a2,t6
    1df4:	00a70733          	add	a4,a4,a0
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1df8:	01474663          	blt	a4,s4,1e04 <main+0xe34>
    1dfc:	0eeac063          	blt	s5,a4,1edc <main+0xf0c>
    1e00:	00070593          	mv	a1,a4
        out[c] = requant_sample(sum, c, -128);
    1e04:	00b88023          	sb	a1,0(a7)
    for (uint32_t c = 0; c < 3U; ++c) {
    1e08:	40280813          	addi	a6,a6,1026 # 40000402 <__neorv32_ram_size+0x3fff0402>
    1e0c:	00188893          	addi	a7,a7,1
    1e10:	004e8e93          	addi	t4,t4,4
    1e14:	00430313          	addi	t1,t1,4
    1e18:	00478793          	addi	a5,a5,4
    1e1c:	f4581ae3          	bne	a6,t0,1d70 <main+0xda0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1e20:	b00027f3          	csrr	a5,mcycle
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1e24:	03012703          	lw	a4,48(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e28:	05414503          	lbu	a0,84(sp)
    1e2c:	01000937          	lui	s2,0x1000
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1e30:	40eb8433          	sub	s0,s7,a4
    1e34:	40740433          	sub	s0,s0,t2
    1e38:	00f40433          	add	s0,s0,a5
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e3c:	811ca7b7          	lui	a5,0x811ca
    1e40:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1e44:	19390913          	addi	s2,s2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1e48:	00f54533          	xor	a0,a0,a5
    1e4c:	03250533          	mul	a0,a0,s2
    1e50:	05514803          	lbu	a6,85(sp)
    1e54:	05614883          	lbu	a7,86(sp)
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1e58:	01812603          	lw	a2,24(sp)
    1e5c:	000035b7          	lui	a1,0x3
    1e60:	00048793          	mv	a5,s1
    1e64:	000b0713          	mv	a4,s6
    1e68:	000d0693          	mv	a3,s10
    1e6c:	e9058593          	addi	a1,a1,-368 # 2e90 <__fini_array_end+0x18>
    const uint32_t non_conv = total_e2e - conv_cyc;
    1e70:	05c12983          	lw	s3,92(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e74:	01054533          	xor	a0,a0,a6
    1e78:	03250833          	mul	a6,a0,s2
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1e7c:	fff50537          	lui	a0,0xfff50
    return h_red1_hw != h_red1_sw;
    1e80:	419c0c33          	sub	s8,s8,s9
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e84:	0108c4b3          	xor	s1,a7,a6
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1e88:	729000ef          	jal	2db0 <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1e8c:	03248533          	mul	a0,s1,s2
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    1e90:	02812783          	lw	a5,40(sp)
    1e94:	05610883          	lb	a7,86(sp)
    1e98:	05510803          	lb	a6,85(sp)
    1e9c:	00f12223          	sw	a5,4(sp)
    1ea0:	05410783          	lb	a5,84(sp)
    1ea4:	000035b7          	lui	a1,0x3
    1ea8:	41340733          	sub	a4,s0,s3
    1eac:	00098693          	mv	a3,s3
    1eb0:	00040613          	mv	a2,s0
    1eb4:	eac58593          	addi	a1,a1,-340 # 2eac <__fini_array_end+0x34>
    1eb8:	00a12023          	sw	a0,0(sp)
    1ebc:	fff50537          	lui	a0,0xfff50
    1ec0:	6f1000ef          	jal	2db0 <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    1ec4:	000035b7          	lui	a1,0x3
    1ec8:	fff50537          	lui	a0,0xfff50
    1ecc:	ed858593          	addi	a1,a1,-296 # 2ed8 <__fini_array_end+0x60>
    1ed0:	6e1000ef          	jal	2db0 <neorv32_uart_printf>
    return h_red1_hw != h_red1_sw;
    1ed4:	01803533          	snez	a0,s8
    1ed8:	dbcff06f          	j	1494 <main+0x4c4>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1edc:	07f00593          	li	a1,127
    1ee0:	f25ff06f          	j	1e04 <main+0xe34>

00001ee4 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1ee4:	000037b7          	lui	a5,0x3
    1ee8:	ee878793          	addi	a5,a5,-280 # 2ee8 <__fini_array_end+0x70>
    1eec:	0047a683          	lw	a3,4(a5)
    1ef0:	0087a703          	lw	a4,8(a5)
    1ef4:	0007a803          	lw	a6,0(a5)
    1ef8:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1efc:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1f00:	00d12823          	sw	a3,16(sp)
    1f04:	00e12a23          	sw	a4,20(sp)
    1f08:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1f0c:	00012e23          	sw	zero,28(sp)
    1f10:	02012023          	sw	zero,32(sp)
    1f14:	02012223          	sw	zero,36(sp)
    1f18:	02012423          	sw	zero,40(sp)
    1f1c:	02012623          	sw	zero,44(sp)
    1f20:	02012823          	sw	zero,48(sp)
    1f24:	02012a23          	sw	zero,52(sp)
    1f28:	02012c23          	sw	zero,56(sp)
    1f2c:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1f30:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1f34:	ffe60693          	addi	a3,a2,-2
    1f38:	00e00793          	li	a5,14
    1f3c:	03f10713          	addi	a4,sp,63
    1f40:	04d7e263          	bltu	a5,a3,1f84 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1f44:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1f48:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1f4c:	00058693          	mv	a3,a1
    num /= base;
    1f50:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1f54:	00f107b3          	add	a5,sp,a5
    1f58:	00c7c783          	lbu	a5,12(a5)
    1f5c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1f60:	fec6f2e3          	bgeu	a3,a2,1f44 <neorv32_aux_itoa+0x60>
    1f64:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1f68:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1f6c:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1f70:	00070663          	beqz	a4,1f7c <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1f74:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1f78:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1f7c:	04010713          	addi	a4,sp,64
    1f80:	fef714e3          	bne	a4,a5,1f68 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1f84:	00050023          	sb	zero,0(a0)
}
    1f88:	04010113          	addi	sp,sp,64
    1f8c:	00008067          	ret

00001f90 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1f90:	34011073          	csrw	mscratch,sp
    1f94:	f8010113          	addi	sp,sp,-128
    1f98:	00112223          	sw	ra,4(sp)
    1f9c:	340110f3          	csrrw	ra,mscratch,sp
    1fa0:	00112423          	sw	ra,8(sp)
    1fa4:	00312623          	sw	gp,12(sp)
    1fa8:	00412823          	sw	tp,16(sp)
    1fac:	00512a23          	sw	t0,20(sp)
    1fb0:	00612c23          	sw	t1,24(sp)
    1fb4:	00712e23          	sw	t2,28(sp)
    1fb8:	02812023          	sw	s0,32(sp)
    1fbc:	02912223          	sw	s1,36(sp)
    1fc0:	02a12423          	sw	a0,40(sp)
    1fc4:	02b12623          	sw	a1,44(sp)
    1fc8:	02c12823          	sw	a2,48(sp)
    1fcc:	02d12a23          	sw	a3,52(sp)
    1fd0:	02e12c23          	sw	a4,56(sp)
    1fd4:	02f12e23          	sw	a5,60(sp)
    1fd8:	05012023          	sw	a6,64(sp)
    1fdc:	05112223          	sw	a7,68(sp)
    1fe0:	05212423          	sw	s2,72(sp)
    1fe4:	05312623          	sw	s3,76(sp)
    1fe8:	05412823          	sw	s4,80(sp)
    1fec:	05512a23          	sw	s5,84(sp)
    1ff0:	05612c23          	sw	s6,88(sp)
    1ff4:	05712e23          	sw	s7,92(sp)
    1ff8:	07812023          	sw	s8,96(sp)
    1ffc:	07912223          	sw	s9,100(sp)
    2000:	07a12423          	sw	s10,104(sp)
    2004:	07b12623          	sw	s11,108(sp)
    2008:	07c12823          	sw	t3,112(sp)
    200c:	07d12a23          	sw	t4,116(sp)
    2010:	07e12c23          	sw	t5,120(sp)
    2014:	07f12e23          	sw	t6,124(sp)
    2018:	34202573          	csrr	a0,mcause
    201c:	01855593          	srli	a1,a0,0x18
    2020:	01f57613          	andi	a2,a0,31
    2024:	00261613          	slli	a2,a2,0x2
    2028:	00b60633          	add	a2,a2,a1
    202c:	80002517          	auipc	a0,0x80002
    2030:	c0c50513          	addi	a0,a0,-1012 # 80003c38 <__neorv32_rte_vector_lut>
    2034:	00a60633          	add	a2,a2,a0
    2038:	00062603          	lw	a2,0(a2)
    203c:	000600e7          	jalr	a2
    2040:	34202573          	csrr	a0,mcause
    2044:	00054c63          	bltz	a0,205c <__neorv32_rte_core+0xcc>
    2048:	00100593          	li	a1,1
    204c:	00b50863          	beq	a0,a1,205c <__neorv32_rte_core+0xcc>
    2050:	341025f3          	csrr	a1,mepc
    2054:	00458513          	addi	a0,a1,4
    2058:	34151073          	csrw	mepc,a0
    205c:	00412083          	lw	ra,4(sp)
    2060:	00c12183          	lw	gp,12(sp)
    2064:	01012203          	lw	tp,16(sp)
    2068:	01412283          	lw	t0,20(sp)
    206c:	01812303          	lw	t1,24(sp)
    2070:	01c12383          	lw	t2,28(sp)
    2074:	02012403          	lw	s0,32(sp)
    2078:	02412483          	lw	s1,36(sp)
    207c:	02812503          	lw	a0,40(sp)
    2080:	02c12583          	lw	a1,44(sp)
    2084:	03012603          	lw	a2,48(sp)
    2088:	03412683          	lw	a3,52(sp)
    208c:	03812703          	lw	a4,56(sp)
    2090:	03c12783          	lw	a5,60(sp)
    2094:	04012803          	lw	a6,64(sp)
    2098:	04412883          	lw	a7,68(sp)
    209c:	04812903          	lw	s2,72(sp)
    20a0:	04c12983          	lw	s3,76(sp)
    20a4:	05012a03          	lw	s4,80(sp)
    20a8:	05412a83          	lw	s5,84(sp)
    20ac:	05812b03          	lw	s6,88(sp)
    20b0:	05c12b83          	lw	s7,92(sp)
    20b4:	06012c03          	lw	s8,96(sp)
    20b8:	06412c83          	lw	s9,100(sp)
    20bc:	06812d03          	lw	s10,104(sp)
    20c0:	06c12d83          	lw	s11,108(sp)
    20c4:	07012e03          	lw	t3,112(sp)
    20c8:	07412e83          	lw	t4,116(sp)
    20cc:	07812f03          	lw	t5,120(sp)
    20d0:	07c12f83          	lw	t6,124(sp)
    20d4:	00812103          	lw	sp,8(sp)
    20d8:	30200073          	mret

000020dc <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    20dc:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20e0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    20e4:	02112e23          	sw	ra,60(sp)
    20e8:	02812c23          	sw	s0,56(sp)
    20ec:	02912a23          	sw	s1,52(sp)
    20f0:	03212823          	sw	s2,48(sp)
    20f4:	03312623          	sw	s3,44(sp)
    20f8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20fc:	7f0000ef          	jal	28ec <neorv32_uart_available>
    2100:	0c051463          	bnez	a0,21c8 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2104:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2108:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    210c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2110:	08078e63          	beqz	a5,21ac <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2114:	7d8000ef          	jal	28ec <neorv32_uart_available>
    2118:	0c051263          	bnez	a0,21dc <__neorv32_rte_panic+0x100>
    211c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2120:	00b7d713          	srli	a4,a5,0xb
    2124:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2128:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    212c:	04070263          	beqz	a4,2170 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2130:	7bc000ef          	jal	28ec <neorv32_uart_available>
    2134:	0a051e63          	bnez	a0,21f0 <__neorv32_rte_panic+0x114>
    2138:	34202973          	csrr	s2,mcause
  switch (cause) {
    213c:	00b00793          	li	a5,11
    2140:	0527fa63          	bgeu	a5,s2,2194 <__neorv32_rte_panic+0xb8>
    2144:	800007b7          	lui	a5,0x80000
    2148:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    214c:	00f907b3          	add	a5,s2,a5
    2150:	01c00713          	li	a4,28
    2154:	0af76863          	bltu	a4,a5,2204 <__neorv32_rte_panic+0x128>
    2158:	00003737          	lui	a4,0x3
    215c:	00279793          	slli	a5,a5,0x2
    2160:	22070713          	addi	a4,a4,544 # 3220 <__fini_array_end+0x3a8>
    2164:	00e787b3          	add	a5,a5,a4
    2168:	0007a783          	lw	a5,0(a5)
    216c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2170:	77c000ef          	jal	28ec <neorv32_uart_available>
    2174:	fc0502e3          	beqz	a0,2138 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2178:	000035b7          	lui	a1,0x3
    217c:	f2c58593          	addi	a1,a1,-212 # 2f2c <__fini_array_end+0xb4>
    2180:	fff50537          	lui	a0,0xfff50
    2184:	039000ef          	jal	29bc <neorv32_uart_puts>
    2188:	34202973          	csrr	s2,mcause
  switch (cause) {
    218c:	00b00793          	li	a5,11
    2190:	fb27eae3          	bltu	a5,s2,2144 <__neorv32_rte_panic+0x68>
    2194:	00003737          	lui	a4,0x3
    2198:	29470713          	addi	a4,a4,660 # 3294 <__fini_array_end+0x41c>
    219c:	00291793          	slli	a5,s2,0x2
    21a0:	00e787b3          	add	a5,a5,a4
    21a4:	0007a783          	lw	a5,0(a5)
    21a8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21ac:	740000ef          	jal	28ec <neorv32_uart_available>
    21b0:	f60506e3          	beqz	a0,211c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    21b4:	000035b7          	lui	a1,0x3
    21b8:	f2058593          	addi	a1,a1,-224 # 2f20 <__fini_array_end+0xa8>
    21bc:	fff50537          	lui	a0,0xfff50
    21c0:	7fc000ef          	jal	29bc <neorv32_uart_puts>
    21c4:	f59ff06f          	j	211c <__neorv32_rte_panic+0x40>
    21c8:	000035b7          	lui	a1,0x3
    21cc:	efc58593          	addi	a1,a1,-260 # 2efc <__fini_array_end+0x84>
    21d0:	fff50537          	lui	a0,0xfff50
    21d4:	7e8000ef          	jal	29bc <neorv32_uart_puts>
    21d8:	f2dff06f          	j	2104 <__neorv32_rte_panic+0x28>
    21dc:	000035b7          	lui	a1,0x3
    21e0:	f1858593          	addi	a1,a1,-232 # 2f18 <__fini_array_end+0xa0>
    21e4:	fff50537          	lui	a0,0xfff50
    21e8:	7d4000ef          	jal	29bc <neorv32_uart_puts>
    21ec:	f31ff06f          	j	211c <__neorv32_rte_panic+0x40>
    21f0:	000035b7          	lui	a1,0x3
    21f4:	f2858593          	addi	a1,a1,-216 # 2f28 <__fini_array_end+0xb0>
    21f8:	fff50537          	lui	a0,0xfff50
    21fc:	7c0000ef          	jal	29bc <neorv32_uart_puts>
    2200:	f39ff06f          	j	2138 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2204:	fff50537          	lui	a0,0xfff50
    2208:	6e4000ef          	jal	28ec <neorv32_uart_available>
    220c:	62051a63          	bnez	a0,2840 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    2210:	00003437          	lui	s0,0x3
    2214:	20c40413          	addi	s0,s0,524 # 320c <__fini_array_end+0x394>
    2218:	00042583          	lw	a1,0(s0)
    221c:	00442603          	lw	a2,4(s0)
    2220:	00842683          	lw	a3,8(s0)
    2224:	00c42703          	lw	a4,12(s0)
    2228:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    222c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2230:	00b12623          	sw	a1,12(sp)
    2234:	00c12823          	sw	a2,16(sp)
    2238:	00d12a23          	sw	a3,20(sp)
    223c:	00e12c23          	sw	a4,24(sp)
    2240:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2244:	6a8000ef          	jal	28ec <neorv32_uart_available>
    2248:	50051a63          	bnez	a0,275c <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    224c:	00100993          	li	s3,1
    2250:	0480006f          	j	2298 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2254:	fff50537          	lui	a0,0xfff50
    2258:	00003437          	lui	s0,0x3
    225c:	690000ef          	jal	28ec <neorv32_uart_available>
    2260:	20c40413          	addi	s0,s0,524 # 320c <__fini_array_end+0x394>
    2264:	fe0504e3          	beqz	a0,224c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    2268:	000035b7          	lui	a1,0x3
    226c:	f6058593          	addi	a1,a1,-160 # 2f60 <__fini_array_end+0xe8>
    2270:	fff50537          	lui	a0,0xfff50
    2274:	748000ef          	jal	29bc <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2278:	00100993          	li	s3,1
    227c:	01c0006f          	j	2298 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2280:	fff50537          	lui	a0,0xfff50
    2284:	668000ef          	jal	28ec <neorv32_uart_available>
    2288:	5e051063          	bnez	a0,2868 <__neorv32_rte_panic_halt+0x4a8>
    228c:	00003437          	lui	s0,0x3
    2290:	20c40413          	addi	s0,s0,524 # 320c <__fini_array_end+0x394>
  uint32_t fatal = 0;
    2294:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2298:	fff50537          	lui	a0,0xfff50
    229c:	650000ef          	jal	28ec <neorv32_uart_available>
    22a0:	56051263          	bnez	a0,2804 <__neorv32_rte_panic_halt+0x444>
    22a4:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    22a8:	00042583          	lw	a1,0(s0)
    22ac:	00442603          	lw	a2,4(s0)
    22b0:	00842683          	lw	a3,8(s0)
    22b4:	00c42703          	lw	a4,12(s0)
    22b8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    22bc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    22c0:	00b12623          	sw	a1,12(sp)
    22c4:	00c12823          	sw	a2,16(sp)
    22c8:	00d12a23          	sw	a3,20(sp)
    22cc:	00e12c23          	sw	a4,24(sp)
    22d0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    22d4:	618000ef          	jal	28ec <neorv32_uart_available>
    22d8:	4e051063          	bnez	a0,27b8 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    22dc:	fff50537          	lui	a0,0xfff50
    22e0:	60c000ef          	jal	28ec <neorv32_uart_available>
    22e4:	4c051063          	bnez	a0,27a4 <__neorv32_rte_panic_halt+0x3e4>
    22e8:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    22ec:	00042583          	lw	a1,0(s0)
    22f0:	00442603          	lw	a2,4(s0)
    22f4:	00842683          	lw	a3,8(s0)
    22f8:	00c42703          	lw	a4,12(s0)
    22fc:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2300:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2304:	00b12623          	sw	a1,12(sp)
    2308:	00c12823          	sw	a2,16(sp)
    230c:	00d12a23          	sw	a3,20(sp)
    2310:	00e12c23          	sw	a4,24(sp)
    2314:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2318:	5d4000ef          	jal	28ec <neorv32_uart_available>
    231c:	02051c63          	bnez	a0,2354 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    2320:	06094c63          	bltz	s2,2398 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    2324:	08099863          	bnez	s3,23b4 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2328:	fff50537          	lui	a0,0xfff50
    232c:	5c0000ef          	jal	28ec <neorv32_uart_available>
    2330:	0a051263          	bnez	a0,23d4 <__neorv32_rte_panic_halt+0x14>
}
    2334:	03c12083          	lw	ra,60(sp)
    2338:	03812403          	lw	s0,56(sp)
    233c:	03412483          	lw	s1,52(sp)
    2340:	03012903          	lw	s2,48(sp)
    2344:	02c12983          	lw	s3,44(sp)
    2348:	02812a03          	lw	s4,40(sp)
    234c:	04010113          	addi	sp,sp,64
    2350:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    2354:	03000593          	li	a1,48
    2358:	fff50537          	lui	a0,0xfff50
    235c:	64c000ef          	jal	29a8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2360:	07800593          	li	a1,120
    2364:	fff50537          	lui	a0,0xfff50
    2368:	640000ef          	jal	29a8 <neorv32_uart_putc>
    236c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2370:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2374:	0084d7b3          	srl	a5,s1,s0
    2378:	00f7f793          	andi	a5,a5,15
    237c:	00f107b3          	add	a5,sp,a5
    2380:	00c7c583          	lbu	a1,12(a5)
    2384:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2388:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    238c:	61c000ef          	jal	29a8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2390:	ff4412e3          	bne	s0,s4,2374 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    2394:	f80958e3          	bgez	s2,2324 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2398:	fff50537          	lui	a0,0xfff50
    239c:	550000ef          	jal	28ec <neorv32_uart_available>
    23a0:	48051663          	bnez	a0,282c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    23a4:	00100793          	li	a5,1
    23a8:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    23ac:	3047b073          	csrc	mie,a5
  if (fatal) {
    23b0:	f6098ce3          	beqz	s3,2328 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23b4:	fff50537          	lui	a0,0xfff50
    23b8:	534000ef          	jal	28ec <neorv32_uart_available>
    23bc:	44051e63          	bnez	a0,2818 <__neorv32_rte_panic_halt+0x458>

000023c0 <__neorv32_rte_panic_halt>:
    asm volatile (
    23c0:	10500073          	wfi
    23c4:	ffdff06f          	j	23c0 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23c8:	fff50537          	lui	a0,0xfff50
    23cc:	520000ef          	jal	28ec <neorv32_uart_available>
    23d0:	f60502e3          	beqz	a0,2334 <__neorv32_rte_panic+0x258>
}
    23d4:	03812403          	lw	s0,56(sp)
    23d8:	03c12083          	lw	ra,60(sp)
    23dc:	03412483          	lw	s1,52(sp)
    23e0:	03012903          	lw	s2,48(sp)
    23e4:	02c12983          	lw	s3,44(sp)
    23e8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    23ec:	000035b7          	lui	a1,0x3
    23f0:	1f058593          	addi	a1,a1,496 # 31f0 <__fini_array_end+0x378>
    23f4:	fff50537          	lui	a0,0xfff50
}
    23f8:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    23fc:	5c00006f          	j	29bc <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2400:	fff50537          	lui	a0,0xfff50
    2404:	4e8000ef          	jal	28ec <neorv32_uart_available>
    2408:	44051663          	bnez	a0,2854 <__neorv32_rte_panic_halt+0x494>
    240c:	00003437          	lui	s0,0x3
    2410:	20c40413          	addi	s0,s0,524 # 320c <__fini_array_end+0x394>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2414:	00090993          	mv	s3,s2
    2418:	e81ff06f          	j	2298 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    241c:	fff50537          	lui	a0,0xfff50
    2420:	4cc000ef          	jal	28ec <neorv32_uart_available>
    2424:	e60504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2428:	000035b7          	lui	a1,0x3
    242c:	fc458593          	addi	a1,a1,-60 # 2fc4 <__fini_array_end+0x14c>
    2430:	fff50537          	lui	a0,0xfff50
    2434:	588000ef          	jal	29bc <neorv32_uart_puts>
    2438:	e55ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    243c:	fff50537          	lui	a0,0xfff50
    2440:	4ac000ef          	jal	28ec <neorv32_uart_available>
    2444:	e40504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2448:	000035b7          	lui	a1,0x3
    244c:	f9858593          	addi	a1,a1,-104 # 2f98 <__fini_array_end+0x120>
    2450:	fff50537          	lui	a0,0xfff50
    2454:	568000ef          	jal	29bc <neorv32_uart_puts>
    2458:	e35ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    245c:	fff50537          	lui	a0,0xfff50
    2460:	48c000ef          	jal	28ec <neorv32_uart_available>
    2464:	e20504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2468:	000035b7          	lui	a1,0x3
    246c:	fb058593          	addi	a1,a1,-80 # 2fb0 <__fini_array_end+0x138>
    2470:	fff50537          	lui	a0,0xfff50
    2474:	548000ef          	jal	29bc <neorv32_uart_puts>
    2478:	e15ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    247c:	fff50537          	lui	a0,0xfff50
    2480:	46c000ef          	jal	28ec <neorv32_uart_available>
    2484:	e00504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2488:	000035b7          	lui	a1,0x3
    248c:	f8058593          	addi	a1,a1,-128 # 2f80 <__fini_array_end+0x108>
    2490:	fff50537          	lui	a0,0xfff50
    2494:	528000ef          	jal	29bc <neorv32_uart_puts>
    2498:	df5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    249c:	fff50537          	lui	a0,0xfff50
    24a0:	44c000ef          	jal	28ec <neorv32_uart_available>
    24a4:	de0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24a8:	000035b7          	lui	a1,0x3
    24ac:	ff458593          	addi	a1,a1,-12 # 2ff4 <__fini_array_end+0x17c>
    24b0:	fff50537          	lui	a0,0xfff50
    24b4:	508000ef          	jal	29bc <neorv32_uart_puts>
    24b8:	dd5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24bc:	fff50537          	lui	a0,0xfff50
    24c0:	42c000ef          	jal	28ec <neorv32_uart_available>
    24c4:	dc0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24c8:	000035b7          	lui	a1,0x3
    24cc:	01458593          	addi	a1,a1,20 # 3014 <__fini_array_end+0x19c>
    24d0:	fff50537          	lui	a0,0xfff50
    24d4:	4e8000ef          	jal	29bc <neorv32_uart_puts>
    24d8:	db5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24dc:	fff50537          	lui	a0,0xfff50
    24e0:	40c000ef          	jal	28ec <neorv32_uart_available>
    24e4:	da0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24e8:	000035b7          	lui	a1,0x3
    24ec:	fe058593          	addi	a1,a1,-32 # 2fe0 <__fini_array_end+0x168>
    24f0:	fff50537          	lui	a0,0xfff50
    24f4:	4c8000ef          	jal	29bc <neorv32_uart_puts>
    24f8:	d95ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24fc:	fff50537          	lui	a0,0xfff50
    2500:	3ec000ef          	jal	28ec <neorv32_uart_available>
    2504:	d80504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2508:	000035b7          	lui	a1,0x3
    250c:	06058593          	addi	a1,a1,96 # 3060 <__fini_array_end+0x1e8>
    2510:	fff50537          	lui	a0,0xfff50
    2514:	4a8000ef          	jal	29bc <neorv32_uart_puts>
    2518:	d75ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    251c:	fff50537          	lui	a0,0xfff50
    2520:	3cc000ef          	jal	28ec <neorv32_uart_available>
    2524:	d60504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2528:	000035b7          	lui	a1,0x3
    252c:	04c58593          	addi	a1,a1,76 # 304c <__fini_array_end+0x1d4>
    2530:	fff50537          	lui	a0,0xfff50
    2534:	488000ef          	jal	29bc <neorv32_uart_puts>
    2538:	d55ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    253c:	fff50537          	lui	a0,0xfff50
    2540:	3ac000ef          	jal	28ec <neorv32_uart_available>
    2544:	d40504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2548:	000035b7          	lui	a1,0x3
    254c:	17458593          	addi	a1,a1,372 # 3174 <__fini_array_end+0x2fc>
    2550:	fff50537          	lui	a0,0xfff50
    2554:	468000ef          	jal	29bc <neorv32_uart_puts>
    2558:	d35ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    255c:	fff50537          	lui	a0,0xfff50
    2560:	38c000ef          	jal	28ec <neorv32_uart_available>
    2564:	d20504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2568:	000035b7          	lui	a1,0x3
    256c:	09c58593          	addi	a1,a1,156 # 309c <__fini_array_end+0x224>
    2570:	fff50537          	lui	a0,0xfff50
    2574:	448000ef          	jal	29bc <neorv32_uart_puts>
    2578:	d15ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    257c:	fff50537          	lui	a0,0xfff50
    2580:	36c000ef          	jal	28ec <neorv32_uart_available>
    2584:	d00504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2588:	000035b7          	lui	a1,0x3
    258c:	16458593          	addi	a1,a1,356 # 3164 <__fini_array_end+0x2ec>
    2590:	fff50537          	lui	a0,0xfff50
    2594:	428000ef          	jal	29bc <neorv32_uart_puts>
    2598:	cf5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    259c:	fff50537          	lui	a0,0xfff50
    25a0:	34c000ef          	jal	28ec <neorv32_uart_available>
    25a4:	ce0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25a8:	000035b7          	lui	a1,0x3
    25ac:	08c58593          	addi	a1,a1,140 # 308c <__fini_array_end+0x214>
    25b0:	fff50537          	lui	a0,0xfff50
    25b4:	408000ef          	jal	29bc <neorv32_uart_puts>
    25b8:	cd5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25bc:	fff50537          	lui	a0,0xfff50
    25c0:	32c000ef          	jal	28ec <neorv32_uart_available>
    25c4:	cc0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25c8:	000035b7          	lui	a1,0x3
    25cc:	07858593          	addi	a1,a1,120 # 3078 <__fini_array_end+0x200>
    25d0:	fff50537          	lui	a0,0xfff50
    25d4:	3e8000ef          	jal	29bc <neorv32_uart_puts>
    25d8:	cb5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25dc:	fff50537          	lui	a0,0xfff50
    25e0:	30c000ef          	jal	28ec <neorv32_uart_available>
    25e4:	ca0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25e8:	000035b7          	lui	a1,0x3
    25ec:	15058593          	addi	a1,a1,336 # 3150 <__fini_array_end+0x2d8>
    25f0:	fff50537          	lui	a0,0xfff50
    25f4:	3c8000ef          	jal	29bc <neorv32_uart_puts>
    25f8:	c95ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25fc:	fff50537          	lui	a0,0xfff50
    2600:	2ec000ef          	jal	28ec <neorv32_uart_available>
    2604:	c80504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2608:	000035b7          	lui	a1,0x3
    260c:	14058593          	addi	a1,a1,320 # 3140 <__fini_array_end+0x2c8>
    2610:	fff50537          	lui	a0,0xfff50
    2614:	3a8000ef          	jal	29bc <neorv32_uart_puts>
    2618:	c75ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    261c:	fff50537          	lui	a0,0xfff50
    2620:	2cc000ef          	jal	28ec <neorv32_uart_available>
    2624:	c60504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2628:	000035b7          	lui	a1,0x3
    262c:	13058593          	addi	a1,a1,304 # 3130 <__fini_array_end+0x2b8>
    2630:	fff50537          	lui	a0,0xfff50
    2634:	388000ef          	jal	29bc <neorv32_uart_puts>
    2638:	c55ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    263c:	fff50537          	lui	a0,0xfff50
    2640:	2ac000ef          	jal	28ec <neorv32_uart_available>
    2644:	c40504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2648:	000035b7          	lui	a1,0x3
    264c:	12058593          	addi	a1,a1,288 # 3120 <__fini_array_end+0x2a8>
    2650:	fff50537          	lui	a0,0xfff50
    2654:	368000ef          	jal	29bc <neorv32_uart_puts>
    2658:	c35ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    265c:	fff50537          	lui	a0,0xfff50
    2660:	28c000ef          	jal	28ec <neorv32_uart_available>
    2664:	c20504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2668:	000035b7          	lui	a1,0x3
    266c:	11058593          	addi	a1,a1,272 # 3110 <__fini_array_end+0x298>
    2670:	fff50537          	lui	a0,0xfff50
    2674:	348000ef          	jal	29bc <neorv32_uart_puts>
    2678:	c15ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    267c:	fff50537          	lui	a0,0xfff50
    2680:	26c000ef          	jal	28ec <neorv32_uart_available>
    2684:	c00504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2688:	000035b7          	lui	a1,0x3
    268c:	10058593          	addi	a1,a1,256 # 3100 <__fini_array_end+0x288>
    2690:	fff50537          	lui	a0,0xfff50
    2694:	328000ef          	jal	29bc <neorv32_uart_puts>
    2698:	bf5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    269c:	fff50537          	lui	a0,0xfff50
    26a0:	24c000ef          	jal	28ec <neorv32_uart_available>
    26a4:	be0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    26a8:	000035b7          	lui	a1,0x3
    26ac:	0f058593          	addi	a1,a1,240 # 30f0 <__fini_array_end+0x278>
    26b0:	fff50537          	lui	a0,0xfff50
    26b4:	308000ef          	jal	29bc <neorv32_uart_puts>
    26b8:	bd5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    26bc:	fff50537          	lui	a0,0xfff50
    26c0:	22c000ef          	jal	28ec <neorv32_uart_available>
    26c4:	bc0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    26c8:	000035b7          	lui	a1,0x3
    26cc:	0e058593          	addi	a1,a1,224 # 30e0 <__fini_array_end+0x268>
    26d0:	fff50537          	lui	a0,0xfff50
    26d4:	2e8000ef          	jal	29bc <neorv32_uart_puts>
    26d8:	bb5ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    26dc:	fff50537          	lui	a0,0xfff50
    26e0:	20c000ef          	jal	28ec <neorv32_uart_available>
    26e4:	ba0504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    26e8:	000035b7          	lui	a1,0x3
    26ec:	0cc58593          	addi	a1,a1,204 # 30cc <__fini_array_end+0x254>
    26f0:	fff50537          	lui	a0,0xfff50
    26f4:	2c8000ef          	jal	29bc <neorv32_uart_puts>
    26f8:	b95ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    26fc:	fff50537          	lui	a0,0xfff50
    2700:	1ec000ef          	jal	28ec <neorv32_uart_available>
    2704:	b80504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2708:	000035b7          	lui	a1,0x3
    270c:	0bc58593          	addi	a1,a1,188 # 30bc <__fini_array_end+0x244>
    2710:	fff50537          	lui	a0,0xfff50
    2714:	2a8000ef          	jal	29bc <neorv32_uart_puts>
    2718:	b75ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    271c:	fff50537          	lui	a0,0xfff50
    2720:	1cc000ef          	jal	28ec <neorv32_uart_available>
    2724:	b60504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2728:	000035b7          	lui	a1,0x3
    272c:	0ac58593          	addi	a1,a1,172 # 30ac <__fini_array_end+0x234>
    2730:	fff50537          	lui	a0,0xfff50
    2734:	288000ef          	jal	29bc <neorv32_uart_puts>
    2738:	b55ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    273c:	fff50537          	lui	a0,0xfff50
    2740:	1ac000ef          	jal	28ec <neorv32_uart_available>
    2744:	b40504e3          	beqz	a0,228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2748:	000035b7          	lui	a1,0x3
    274c:	03458593          	addi	a1,a1,52 # 3034 <__fini_array_end+0x1bc>
    2750:	fff50537          	lui	a0,0xfff50
    2754:	268000ef          	jal	29bc <neorv32_uart_puts>
    2758:	b35ff06f          	j	228c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    275c:	03000593          	li	a1,48
    2760:	fff50537          	lui	a0,0xfff50
    2764:	244000ef          	jal	29a8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2768:	07800593          	li	a1,120
    276c:	fff50537          	lui	a0,0xfff50
    2770:	238000ef          	jal	29a8 <neorv32_uart_putc>
    2774:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    2778:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    277c:	009957b3          	srl	a5,s2,s1
    2780:	00f7f793          	andi	a5,a5,15
    2784:	00f107b3          	add	a5,sp,a5
    2788:	00c7c583          	lbu	a1,12(a5)
    278c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2790:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2794:	214000ef          	jal	29a8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2798:	ff3492e3          	bne	s1,s3,277c <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    279c:	00100993          	li	s3,1
    27a0:	af9ff06f          	j	2298 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    27a4:	000035b7          	lui	a1,0x3
    27a8:	1a058593          	addi	a1,a1,416 # 31a0 <__fini_array_end+0x328>
    27ac:	fff50537          	lui	a0,0xfff50
    27b0:	20c000ef          	jal	29bc <neorv32_uart_puts>
    27b4:	b35ff06f          	j	22e8 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    27b8:	03000593          	li	a1,48
    27bc:	fff50537          	lui	a0,0xfff50
    27c0:	03512223          	sw	s5,36(sp)
    27c4:	1e4000ef          	jal	29a8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    27c8:	07800593          	li	a1,120
    27cc:	fff50537          	lui	a0,0xfff50
    27d0:	1d8000ef          	jal	29a8 <neorv32_uart_putc>
    27d4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    27d8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    27dc:	009a57b3          	srl	a5,s4,s1
    27e0:	00f7f793          	andi	a5,a5,15
    27e4:	00f107b3          	add	a5,sp,a5
    27e8:	00c7c583          	lbu	a1,12(a5)
    27ec:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    27f0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    27f4:	1b4000ef          	jal	29a8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    27f8:	ff5492e3          	bne	s1,s5,27dc <__neorv32_rte_panic_halt+0x41c>
    27fc:	02412a83          	lw	s5,36(sp)
    2800:	addff06f          	j	22dc <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    2804:	000035b7          	lui	a1,0x3
    2808:	19858593          	addi	a1,a1,408 # 3198 <__fini_array_end+0x320>
    280c:	fff50537          	lui	a0,0xfff50
    2810:	1ac000ef          	jal	29bc <neorv32_uart_puts>
    2814:	a91ff06f          	j	22a4 <__neorv32_rte_panic+0x1c8>
    2818:	000035b7          	lui	a1,0x3
    281c:	1c058593          	addi	a1,a1,448 # 31c0 <__fini_array_end+0x348>
    2820:	fff50537          	lui	a0,0xfff50
    2824:	198000ef          	jal	29bc <neorv32_uart_puts>
    2828:	b99ff06f          	j	23c0 <__neorv32_rte_panic_halt>
    282c:	000035b7          	lui	a1,0x3
    2830:	1a858593          	addi	a1,a1,424 # 31a8 <__fini_array_end+0x330>
    2834:	fff50537          	lui	a0,0xfff50
    2838:	184000ef          	jal	29bc <neorv32_uart_puts>
    283c:	b69ff06f          	j	23a4 <__neorv32_rte_panic+0x2c8>
    2840:	000035b7          	lui	a1,0x3
    2844:	18458593          	addi	a1,a1,388 # 3184 <__fini_array_end+0x30c>
    2848:	fff50537          	lui	a0,0xfff50
    284c:	170000ef          	jal	29bc <neorv32_uart_puts>
    2850:	9c1ff06f          	j	2210 <__neorv32_rte_panic+0x134>
    2854:	000035b7          	lui	a1,0x3
    2858:	f3058593          	addi	a1,a1,-208 # 2f30 <__fini_array_end+0xb8>
    285c:	fff50537          	lui	a0,0xfff50
    2860:	15c000ef          	jal	29bc <neorv32_uart_puts>
    2864:	ba9ff06f          	j	240c <__neorv32_rte_panic_halt+0x4c>
    2868:	000035b7          	lui	a1,0x3
    286c:	f4c58593          	addi	a1,a1,-180 # 2f4c <__fini_array_end+0xd4>
    2870:	fff50537          	lui	a0,0xfff50
    2874:	148000ef          	jal	29bc <neorv32_uart_puts>
    2878:	a15ff06f          	j	228c <__neorv32_rte_panic+0x1b0>

0000287c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    287c:	000027b7          	lui	a5,0x2
    2880:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x830>
    2884:	30079073          	csrw	mstatus,a5
    2888:	00000793          	li	a5,0
    288c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2890:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    2894:	04079063          	bnez	a5,28d4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2898:	000025b7          	lui	a1,0x2
    289c:	80004637          	lui	a2,0x80004
    28a0:	0dc58593          	addi	a1,a1,220 # 20dc <__neorv32_rte_panic>
    28a4:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    28a8:	00000713          	li	a4,0
    28ac:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    28b0:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    28b4:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    28b8:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    28bc:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    28c0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    28c4:	00f607b3          	add	a5,a2,a5
    28c8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    28cc:	00170713          	addi	a4,a4,1
    28d0:	fea710e3          	bne	a4,a0,28b0 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    28d4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    28d8:	000027b7          	lui	a5,0x2
    28dc:	f9078793          	addi	a5,a5,-112 # 1f90 <__neorv32_rte_core>
    28e0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    28e4:	30579073          	csrw	mtvec,a5
}
    28e8:	00008067          	ret

000028ec <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    28ec:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    28f0:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    28f4:	02e50463          	beq	a0,a4,291c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    28f8:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    28fc:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    2900:	00e78463          	beq	a5,a4,2908 <neorv32_uart_available+0x1c>
  }
}
    2904:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    2908:	fffe07b7          	lui	a5,0xfffe0
    290c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2910:	020007b7          	lui	a5,0x2000
    2914:	00f57533          	and	a0,a0,a5
}
    2918:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    291c:	fffe07b7          	lui	a5,0xfffe0
    2920:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2924:	000207b7          	lui	a5,0x20
    2928:	00f57533          	and	a0,a0,a5
    292c:	00008067          	ret

00002930 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    2930:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    2934:	fffe07b7          	lui	a5,0xfffe0
    2938:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    293c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    2940:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    2944:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    2948:	3ff00593          	li	a1,1023
    294c:	00f5ea63          	bltu	a1,a5,2960 <neorv32_uart_setup+0x30>
    2950:	0300006f          	j	2980 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    2954:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    2958:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    295c:	00f5fe63          	bgeu	a1,a5,2978 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    2960:	ffe68713          	addi	a4,a3,-2
    2964:	ffd77713          	andi	a4,a4,-3
    2968:	fe0706e3          	beqz	a4,2954 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    296c:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    2970:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2974:	fef5e6e3          	bltu	a1,a5,2960 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    2978:	00369693          	slli	a3,a3,0x3
    297c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2980:	fff78793          	addi	a5,a5,-1
    2984:	3ff7f793          	andi	a5,a5,1023
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2988:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    298c:	00679793          	slli	a5,a5,0x6
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2990:	00e67633          	and	a2,a2,a4
    2994:	00c7e7b3          	or	a5,a5,a2
    2998:	00d7e7b3          	or	a5,a5,a3
    299c:	0017e793          	ori	a5,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    29a0:	00f52023          	sw	a5,0(a0)
}
    29a4:	00008067          	ret

000029a8 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    29a8:	00052783          	lw	a5,0(a0)
    29ac:	00c79713          	slli	a4,a5,0xc
    29b0:	fe075ce3          	bgez	a4,29a8 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    29b4:	00b52223          	sw	a1,4(a0)
}
    29b8:	00008067          	ret

000029bc <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    29bc:	0005c683          	lbu	a3,0(a1)
    29c0:	02068863          	beqz	a3,29f0 <neorv32_uart_puts+0x34>
    29c4:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    29c8:	00d00813          	li	a6,13
    if (c == '\n') {
    29cc:	00a00593          	li	a1,10
    29d0:	02b68263          	beq	a3,a1,29f4 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    29d4:	00052783          	lw	a5,0(a0)
    29d8:	00c79713          	slli	a4,a5,0xc
    29dc:	fe075ce3          	bgez	a4,29d4 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    29e0:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    29e4:	00064683          	lbu	a3,0(a2)
    29e8:	00160613          	addi	a2,a2,1
    29ec:	fe0692e3          	bnez	a3,29d0 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    29f0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    29f4:	00052783          	lw	a5,0(a0)
    29f8:	00c79713          	slli	a4,a5,0xc
    29fc:	fe075ce3          	bgez	a4,29f4 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a00:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a04:	fd1ff06f          	j	29d4 <neorv32_uart_puts+0x18>

00002a08 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2a08:	fa010113          	addi	sp,sp,-96
    2a0c:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    2a10:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    2a14:	00012e23          	sw	zero,28(sp)
    2a18:	02012023          	sw	zero,32(sp)
    2a1c:	02012223          	sw	zero,36(sp)
    2a20:	02012423          	sw	zero,40(sp)
    2a24:	02012623          	sw	zero,44(sp)
    2a28:	02012823          	sw	zero,48(sp)
    2a2c:	02012a23          	sw	zero,52(sp)
    2a30:	02012c23          	sw	zero,56(sp)
    2a34:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    2a38:	0a070e63          	beqz	a4,2af4 <neorv32_uart_vprintf+0xec>
    2a3c:	05212823          	sw	s2,80(sp)
    2a40:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    2a44:	00003937          	lui	s2,0x3
      switch (c) {
    2a48:	000039b7          	lui	s3,0x3
    2a4c:	04812c23          	sw	s0,88(sp)
    2a50:	04912a23          	sw	s1,84(sp)
    2a54:	05412423          	sw	s4,72(sp)
    2a58:	00060813          	mv	a6,a2
    2a5c:	05512223          	sw	s5,68(sp)
    2a60:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    2a64:	31d90913          	addi	s2,s2,797 # 331d <_ctype_+0x1>
      switch (c) {
    2a68:	2c498993          	addi	s3,s3,708 # 32c4 <__fini_array_end+0x44c>
  while ((c = *format++)) {
    2a6c:	00158613          	addi	a2,a1,1
    if (c == '%') {
    2a70:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    2a74:	00a00a13          	li	s4,10
    if (c == '%') {
    2a78:	0c971063          	bne	a4,s1,2b38 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    2a7c:	0015c783          	lbu	a5,1(a1)
    2a80:	00100693          	li	a3,1
    2a84:	00258a93          	addi	s5,a1,2
    2a88:	01278733          	add	a4,a5,s2
    2a8c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2a90:	00377713          	andi	a4,a4,3
    2a94:	0cd70063          	beq	a4,a3,2b54 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    2a98:	02978063          	beq	a5,s1,2ab8 <neorv32_uart_vprintf+0xb0>
    2a9c:	f9d78713          	addi	a4,a5,-99
    2aa0:	01500693          	li	a3,21
    2aa4:	04e6ee63          	bltu	a3,a4,2b00 <neorv32_uart_vprintf+0xf8>
    2aa8:	00271713          	slli	a4,a4,0x2
    2aac:	01370733          	add	a4,a4,s3
    2ab0:	00072703          	lw	a4,0(a4)
    2ab4:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ab8:	00042783          	lw	a5,0(s0)
    2abc:	00c79713          	slli	a4,a5,0xc
    2ac0:	fe075ce3          	bgez	a4,2ab8 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2ac4:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    2ac8:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2acc:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    2ad0:	0005c703          	lbu	a4,0(a1)
    2ad4:	00158613          	addi	a2,a1,1
    2ad8:	fa0710e3          	bnez	a4,2a78 <neorv32_uart_vprintf+0x70>
    2adc:	05812403          	lw	s0,88(sp)
    2ae0:	05412483          	lw	s1,84(sp)
    2ae4:	05012903          	lw	s2,80(sp)
    2ae8:	04c12983          	lw	s3,76(sp)
    2aec:	04812a03          	lw	s4,72(sp)
    2af0:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2af4:	05c12083          	lw	ra,92(sp)
    2af8:	06010113          	addi	sp,sp,96
    2afc:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b00:	00042703          	lw	a4,0(s0)
    2b04:	00c71693          	slli	a3,a4,0xc
    2b08:	fe06dce3          	bgez	a3,2b00 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b0c:	02500713          	li	a4,37
    2b10:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b14:	00042703          	lw	a4,0(s0)
    2b18:	00c71693          	slli	a3,a4,0xc
    2b1c:	fe06dce3          	bgez	a3,2b14 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b20:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2b24:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    2b28:	0005c703          	lbu	a4,0(a1)
    2b2c:	00158613          	addi	a2,a1,1
    2b30:	fa0706e3          	beqz	a4,2adc <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    2b34:	f49704e3          	beq	a4,s1,2a7c <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    2b38:	25470263          	beq	a4,s4,2d7c <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b3c:	00042783          	lw	a5,0(s0)
    2b40:	00c79693          	slli	a3,a5,0xc
    2b44:	fe06dce3          	bgez	a3,2b3c <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b48:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2b4c:	00060593          	mv	a1,a2
    2b50:	fd9ff06f          	j	2b28 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    2b54:	02078793          	addi	a5,a5,32
      switch (c) {
    2b58:	0ff7f793          	zext.b	a5,a5
    2b5c:	f3dff06f          	j	2a98 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2b60:	00082583          	lw	a1,0(a6)
    2b64:	00480893          	addi	a7,a6,4
    2b68:	01000613          	li	a2,16
    2b6c:	01c10513          	addi	a0,sp,28
    2b70:	01112623          	sw	a7,12(sp)
    2b74:	b70ff0ef          	jal	1ee4 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2b78:	01c10513          	addi	a0,sp,28
    2b7c:	270000ef          	jal	2dec <strlen>
          while (i--) { // add leading zeros
    2b80:	00800793          	li	a5,8
    2b84:	00c12883          	lw	a7,12(sp)
    2b88:	02f50663          	beq	a0,a5,2bb4 <neorv32_uart_vprintf+0x1ac>
    2b8c:	00700693          	li	a3,7
    2b90:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b94:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2b98:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b9c:	00042783          	lw	a5,0(s0)
    2ba0:	00c79713          	slli	a4,a5,0xc
    2ba4:	fe075ce3          	bgez	a4,2b9c <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2ba8:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2bac:	fff68693          	addi	a3,a3,-1
    2bb0:	fec696e3          	bne	a3,a2,2b9c <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    2bb4:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2bb8:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2bbc:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2bc0:	f60684e3          	beqz	a3,2b28 <neorv32_uart_vprintf+0x120>
    2bc4:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    2bc8:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2bcc:	00d00513          	li	a0,13
    if (c == '\n') {
    2bd0:	02b68663          	beq	a3,a1,2bfc <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bd4:	00042783          	lw	a5,0(s0)
    2bd8:	00c79713          	slli	a4,a5,0xc
    2bdc:	fe075ce3          	bgez	a4,2bd4 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    2be0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2be4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2be8:	fff64683          	lbu	a3,-1(a2)
    2bec:	fe0692e3          	bnez	a3,2bd0 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2bf0:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2bf4:	000a8593          	mv	a1,s5
    2bf8:	f31ff06f          	j	2b28 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bfc:	00042783          	lw	a5,0(s0)
    2c00:	00c79713          	slli	a4,a5,0xc
    2c04:	fe075ce3          	bgez	a4,2bfc <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c08:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c0c:	fc9ff06f          	j	2bd4 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    2c10:	00082583          	lw	a1,0(a6)
    2c14:	00480893          	addi	a7,a6,4
          if (n < 0) {
    2c18:	1605ce63          	bltz	a1,2d94 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2c1c:	00a00613          	li	a2,10
    2c20:	01c10513          	addi	a0,sp,28
    2c24:	01112623          	sw	a7,12(sp)
    2c28:	abcff0ef          	jal	1ee4 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    2c2c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2c30:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2c34:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    2c38:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2c3c:	ee0686e3          	beqz	a3,2b28 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2c40:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2c44:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c48:	00d00513          	li	a0,13
    if (c == '\n') {
    2c4c:	02b68263          	beq	a3,a1,2c70 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c50:	00042783          	lw	a5,0(s0)
    2c54:	00c79713          	slli	a4,a5,0xc
    2c58:	fe075ce3          	bgez	a4,2c50 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    2c5c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c60:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2c64:	fff64683          	lbu	a3,-1(a2)
    2c68:	f80684e3          	beqz	a3,2bf0 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2c6c:	feb692e3          	bne	a3,a1,2c50 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c70:	00042783          	lw	a5,0(s0)
    2c74:	00c79713          	slli	a4,a5,0xc
    2c78:	fe075ce3          	bgez	a4,2c70 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c7c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c80:	fd1ff06f          	j	2c50 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2c84:	00082683          	lw	a3,0(a6)
    2c88:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c8c:	00042783          	lw	a5,0(s0)
    2c90:	00c79713          	slli	a4,a5,0xc
    2c94:	fe075ce3          	bgez	a4,2c8c <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c98:	0ff6f793          	zext.b	a5,a3
    2c9c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2ca0:	000a8593          	mv	a1,s5
          break;
    2ca4:	e85ff06f          	j	2b28 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2ca8:	00082583          	lw	a1,0(a6)
    2cac:	00480893          	addi	a7,a6,4
    2cb0:	00a00613          	li	a2,10
    2cb4:	01c10513          	addi	a0,sp,28
    2cb8:	01112623          	sw	a7,12(sp)
    2cbc:	a28ff0ef          	jal	1ee4 <neorv32_aux_itoa>
    2cc0:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2cc4:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2cc8:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2ccc:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2cd0:	e4068ce3          	beqz	a3,2b28 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2cd4:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2cd8:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2cdc:	00d00513          	li	a0,13
    if (c == '\n') {
    2ce0:	02b68263          	beq	a3,a1,2d04 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ce4:	00042783          	lw	a5,0(s0)
    2ce8:	00c79713          	slli	a4,a5,0xc
    2cec:	fe075ce3          	bgez	a4,2ce4 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    2cf0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2cf4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2cf8:	fff64683          	lbu	a3,-1(a2)
    2cfc:	ee068ae3          	beqz	a3,2bf0 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2d00:	feb692e3          	bne	a3,a1,2ce4 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d04:	00042783          	lw	a5,0(s0)
    2d08:	00c79713          	slli	a4,a5,0xc
    2d0c:	fe075ce3          	bgez	a4,2d04 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d10:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d14:	fd1ff06f          	j	2ce4 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2d18:	00082783          	lw	a5,0(a6)
    2d1c:	00480513          	addi	a0,a6,4
    2d20:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2d24:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2d28:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2d2c:	de068ee3          	beqz	a3,2b28 <neorv32_uart_vprintf+0x120>
    2d30:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2d34:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d38:	00d00813          	li	a6,13
    if (c == '\n') {
    2d3c:	02b68663          	beq	a3,a1,2d68 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d40:	00042783          	lw	a5,0(s0)
    2d44:	00c79713          	slli	a4,a5,0xc
    2d48:	fe075ce3          	bgez	a4,2d40 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d4c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2d50:	00064683          	lbu	a3,0(a2)
    2d54:	00160613          	addi	a2,a2,1
    2d58:	fe0692e3          	bnez	a3,2d3c <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2d5c:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2d60:	000a8593          	mv	a1,s5
    2d64:	dc5ff06f          	j	2b28 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d68:	00042783          	lw	a5,0(s0)
    2d6c:	00c79713          	slli	a4,a5,0xc
    2d70:	fe075ce3          	bgez	a4,2d68 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d74:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d78:	fc9ff06f          	j	2d40 <neorv32_uart_vprintf+0x338>
    2d7c:	00042783          	lw	a5,0(s0)
    2d80:	00c79693          	slli	a3,a5,0xc
    2d84:	fe06dce3          	bgez	a3,2d7c <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d88:	00d00793          	li	a5,13
    2d8c:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d90:	dadff06f          	j	2b3c <neorv32_uart_vprintf+0x134>
            n = -n;
    2d94:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d98:	00042783          	lw	a5,0(s0)
    2d9c:	00c79713          	slli	a4,a5,0xc
    2da0:	fe075ce3          	bgez	a4,2d98 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2da4:	02d00793          	li	a5,45
    2da8:	00f42223          	sw	a5,4(s0)
    2dac:	e71ff06f          	j	2c1c <neorv32_uart_vprintf+0x214>

00002db0 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2db0:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2db4:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2db8:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2dbc:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2dc0:	00112e23          	sw	ra,28(sp)
    2dc4:	02d12623          	sw	a3,44(sp)
    2dc8:	02e12823          	sw	a4,48(sp)
    2dcc:	02f12a23          	sw	a5,52(sp)
    2dd0:	03012c23          	sw	a6,56(sp)
    2dd4:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2dd8:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2ddc:	c2dff0ef          	jal	2a08 <neorv32_uart_vprintf>
  va_end(args);
}
    2de0:	01c12083          	lw	ra,28(sp)
    2de4:	04010113          	addi	sp,sp,64
    2de8:	00008067          	ret

00002dec <strlen>:
    2dec:	00357793          	andi	a5,a0,3
    2df0:	00050713          	mv	a4,a0
    2df4:	04079c63          	bnez	a5,2e4c <strlen+0x60>
    2df8:	7f7f86b7          	lui	a3,0x7f7f8
    2dfc:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2e00:	fff00593          	li	a1,-1
    2e04:	00072603          	lw	a2,0(a4)
    2e08:	00470713          	addi	a4,a4,4
    2e0c:	00d677b3          	and	a5,a2,a3
    2e10:	00d787b3          	add	a5,a5,a3
    2e14:	00c7e7b3          	or	a5,a5,a2
    2e18:	00d7e7b3          	or	a5,a5,a3
    2e1c:	feb784e3          	beq	a5,a1,2e04 <strlen+0x18>
    2e20:	ffc74683          	lbu	a3,-4(a4)
    2e24:	40a707b3          	sub	a5,a4,a0
    2e28:	04068463          	beqz	a3,2e70 <strlen+0x84>
    2e2c:	ffd74683          	lbu	a3,-3(a4)
    2e30:	02068c63          	beqz	a3,2e68 <strlen+0x7c>
    2e34:	ffe74503          	lbu	a0,-2(a4)
    2e38:	00a03533          	snez	a0,a0
    2e3c:	00f50533          	add	a0,a0,a5
    2e40:	ffe50513          	addi	a0,a0,-2
    2e44:	00008067          	ret
    2e48:	fa0688e3          	beqz	a3,2df8 <strlen+0xc>
    2e4c:	00074783          	lbu	a5,0(a4)
    2e50:	00170713          	addi	a4,a4,1
    2e54:	00377693          	andi	a3,a4,3
    2e58:	fe0798e3          	bnez	a5,2e48 <strlen+0x5c>
    2e5c:	40a70733          	sub	a4,a4,a0
    2e60:	fff70513          	addi	a0,a4,-1
    2e64:	00008067          	ret
    2e68:	ffd78513          	addi	a0,a5,-3
    2e6c:	00008067          	ret
    2e70:	ffc78513          	addi	a0,a5,-4
    2e74:	00008067          	ret
