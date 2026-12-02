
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <main+0x21c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	e8c38393          	addi	t2,t2,-372 # 2ec0 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <q_shift>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <q_shift>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <q_shift>
      54:	80007597          	auipc	a1,0x80007
      58:	18458593          	addi	a1,a1,388 # 800071d8 <__crt0_bss_end>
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
     124:	82c40413          	addi	s0,s0,-2004 # 294c <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	82448493          	addi	s1,s1,-2012 # 294c <__fini_array_end>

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
     148:	4a060613          	addi	a2,a2,1184 # 15e4 <main>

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
     184:	7cc40413          	addi	s0,s0,1996 # 294c <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	7c448493          	addi	s1,s1,1988 # 294c <__fini_array_end>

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

000001c0 <requantize_i32.constprop.1>:
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
}

static __attribute__((noinline)) void requantize_i32(
    const int32_t *in, int8_t *out, uint32_t len, uint32_t ch, int32_t clamp_min) {
    for (uint32_t pos = 0; pos < len; ++pos) {
     1c0:	4e050663          	beqz	a0,6ac <requantize_i32.constprop.1+0x4ec>
    const int32_t corrected = raw + q_bias[ch];
     1c4:	88018713          	addi	a4,gp,-1920 # 80000080 <q_bias>
     1c8:	00072803          	lw	a6,0(a4)
static __attribute__((noinline)) void requantize_i32(
     1cc:	f7010113          	addi	sp,sp,-144
    const uint32_t shift = q_shift[ch];
     1d0:	800007b7          	lui	a5,0x80000
    const int32_t corrected = raw + q_bias[ch];
     1d4:	03012c23          	sw	a6,56(sp)
     1d8:	00472803          	lw	a6,4(a4)
    const uint32_t shift = q_shift[ch];
     1dc:	00078793          	mv	a5,a5
static __attribute__((noinline)) void requantize_i32(
     1e0:	09212223          	sw	s2,132(sp)
    const int32_t corrected = raw + q_bias[ch];
     1e4:	03012023          	sw	a6,32(sp)
     1e8:	00872803          	lw	a6,8(a4)
    const uint32_t shift = q_shift[ch];
     1ec:	0187a903          	lw	s2,24(a5) # 80000018 <q_shift+0x18>
static __attribute__((noinline)) void requantize_i32(
     1f0:	07812623          	sw	s8,108(sp)
    const int32_t corrected = raw + q_bias[ch];
     1f4:	03012823          	sw	a6,48(sp)
     1f8:	00c72803          	lw	a6,12(a4)
    const uint32_t shift = q_shift[ch];
     1fc:	0007ac03          	lw	s8,0(a5)
static __attribute__((noinline)) void requantize_i32(
     200:	07712823          	sw	s7,112(sp)
    const int32_t corrected = raw + q_bias[ch];
     204:	03012e23          	sw	a6,60(sp)
     208:	01072803          	lw	a6,16(a4)
    const uint32_t shift = q_shift[ch];
     20c:	0047ab83          	lw	s7,4(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     210:	00100693          	li	a3,1
    const int32_t corrected = raw + q_bias[ch];
     214:	05012423          	sw	a6,72(sp)
     218:	01472803          	lw	a6,20(a4)
static __attribute__((noinline)) void requantize_i32(
     21c:	08812623          	sw	s0,140(sp)
     220:	08912423          	sw	s1,136(sp)
     224:	09312023          	sw	s3,128(sp)
     228:	07412e23          	sw	s4,124(sp)
     22c:	07512c23          	sw	s5,120(sp)
     230:	07612a23          	sw	s6,116(sp)
     234:	07912423          	sw	s9,104(sp)
    const uint32_t shift = q_shift[ch];
     238:	0087ab03          	lw	s6,8(a5)
static __attribute__((noinline)) void requantize_i32(
     23c:	07a12223          	sw	s10,100(sp)
     240:	07b12023          	sw	s11,96(sp)
    const uint32_t shift = q_shift[ch];
     244:	00c7aa83          	lw	s5,12(a5)
     248:	0107aa03          	lw	s4,16(a5)
     24c:	0147a983          	lw	s3,20(a5)
     250:	01c7a483          	lw	s1,28(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     254:	01869433          	sll	s0,a3,s8
    const int32_t corrected = raw + q_bias[ch];
     258:	05012823          	sw	a6,80(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     25c:	01269633          	sll	a2,a3,s2
    const int32_t corrected = raw + q_bias[ch];
     260:	01872803          	lw	a6,24(a4)
     264:	01c72703          	lw	a4,28(a4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     268:	017693b3          	sll	t2,a3,s7
     26c:	fff60613          	addi	a2,a2,-1
     270:	fff40413          	addi	s0,s0,-1
     274:	01669db3          	sll	s11,a3,s6
     278:	00c12c23          	sw	a2,24(sp)
     27c:	fff38393          	addi	t2,t2,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     280:	00145613          	srli	a2,s0,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     284:	01569d33          	sll	s10,a3,s5
    const int32_t corrected = raw + q_bias[ch];
     288:	02e12423          	sw	a4,40(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     28c:	02c12a23          	sw	a2,52(sp)
     290:	00551713          	slli	a4,a0,0x5
     294:	0013d613          	srli	a2,t2,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     298:	fffd8513          	addi	a0,s11,-1
     29c:	01469cb3          	sll	s9,a3,s4
     2a0:	fffd0d13          	addi	s10,s10,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2a4:	00c12e23          	sw	a2,28(sp)
     2a8:	00155613          	srli	a2,a0,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     2ac:	013695b3          	sll	a1,a3,s3
     2b0:	fffc8c93          	addi	s9,s9,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2b4:	02c12623          	sw	a2,44(sp)
     2b8:	001d5613          	srli	a2,s10,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     2bc:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2c0:	04c12023          	sw	a2,64(sp)
     2c4:	001cd613          	srli	a2,s9,0x1
     2c8:	04c12623          	sw	a2,76(sp)
     2cc:	0015d613          	srli	a2,a1,0x1
     2d0:	04c12a23          	sw	a2,84(sp)
     2d4:	01812603          	lw	a2,24(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     2d8:	009696b3          	sll	a3,a3,s1
     2dc:	fff68693          	addi	a3,a3,-1
     2e0:	00d12423          	sw	a3,8(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2e4:	00165613          	srli	a2,a2,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     2e8:	800007b7          	lui	a5,0x80000
     2ec:	04078793          	addi	a5,a5,64 # 80000040 <q_mult>
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2f0:	04c12e23          	sw	a2,92(sp)
     2f4:	00812603          	lw	a2,8(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     2f8:	0007a283          	lw	t0,0(a5)
     2fc:	0047af83          	lw	t6,4(a5)
     300:	0087af03          	lw	t5,8(a5)
     304:	00c7ae83          	lw	t4,12(a5)
     308:	0107ae03          	lw	t3,16(a5)
     30c:	0147a303          	lw	t1,20(a5)
     310:	0187a883          	lw	a7,24(a5)
    const int32_t corrected = raw + q_bias[ch];
     314:	05012c23          	sw	a6,88(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     318:	01c7a803          	lw	a6,28(a5)
     31c:	800017b7          	lui	a5,0x80001
     320:	0c078793          	addi	a5,a5,192 # 800010c0 <acc_buf>
    const uint32_t threshold = (mask >> 1) + (high < 0);
     324:	00165613          	srli	a2,a2,0x1
     328:	800056b7          	lui	a3,0x80005
     32c:	00f70733          	add	a4,a4,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     330:	00b12a23          	sw	a1,20(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     334:	02c12223          	sw	a2,36(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     338:	01a12623          	sw	s10,12(sp)
     33c:	01912823          	sw	s9,16(sp)
     340:	04e12223          	sw	a4,68(sp)
     344:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     348:	40000637          	lui	a2,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     34c:	07f00593          	li	a1,127
    const int32_t corrected = raw + q_bias[ch];
     350:	03812703          	lw	a4,56(sp)
     354:	0007ad83          	lw	s11,0(a5)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     358:	00000d13          	li	s10,0
    const int32_t corrected = raw + q_bias[ch];
     35c:	01b70db3          	add	s11,a4,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
     360:	025d8cb3          	mul	s9,s11,t0
     364:	025d9db3          	mulh	s11,s11,t0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     368:	00cc8733          	add	a4,s9,a2
     36c:	01973cb3          	sltu	s9,a4,s9
     370:	01f75713          	srli	a4,a4,0x1f
     374:	01bc8cb3          	add	s9,s9,s11
     378:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     37c:	03412d83          	lw	s11,52(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     380:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     384:	01f75c93          	srli	s9,a4,0x1f
     388:	01bc8cb3          	add	s9,s9,s11
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     38c:	00e47db3          	and	s11,s0,a4
     390:	01bcbcb3          	sltu	s9,s9,s11
     394:	41875733          	sra	a4,a4,s8
     398:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     39c:	000cc863          	bltz	s9,3ac <requantize_i32.constprop.1+0x1ec>
     3a0:	07f00d13          	li	s10,127
     3a4:	0195c463          	blt	a1,s9,3ac <requantize_i32.constprop.1+0x1ec>
     3a8:	000c8d13          	mv	s10,s9
    const int32_t corrected = raw + q_bias[ch];
     3ac:	02012703          	lw	a4,32(sp)
        for (uint32_t c = 0; c < ch; ++c)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     3b0:	01a68023          	sb	s10,0(a3)
    const int32_t corrected = raw + q_bias[ch];
     3b4:	0047ad03          	lw	s10,4(a5)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3b8:	00000d93          	li	s11,0
    const int32_t corrected = raw + q_bias[ch];
     3bc:	01a70d33          	add	s10,a4,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3c0:	03fd0cb3          	mul	s9,s10,t6
     3c4:	03fd1d33          	mulh	s10,s10,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     3c8:	00cc8733          	add	a4,s9,a2
     3cc:	01973cb3          	sltu	s9,a4,s9
     3d0:	01f75713          	srli	a4,a4,0x1f
     3d4:	01ac8cb3          	add	s9,s9,s10
     3d8:	001c9c93          	slli	s9,s9,0x1
     3dc:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3e0:	01c12c83          	lw	s9,28(sp)
     3e4:	01f75d13          	srli	s10,a4,0x1f
     3e8:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3ec:	00e3fcb3          	and	s9,t2,a4
     3f0:	019d3cb3          	sltu	s9,s10,s9
     3f4:	41775733          	sra	a4,a4,s7
     3f8:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3fc:	000cc863          	bltz	s9,40c <requantize_i32.constprop.1+0x24c>
     400:	07f00d93          	li	s11,127
     404:	0195c463          	blt	a1,s9,40c <requantize_i32.constprop.1+0x24c>
     408:	000c8d93          	mv	s11,s9
    const int32_t corrected = raw + q_bias[ch];
     40c:	03012703          	lw	a4,48(sp)
     410:	0087ad03          	lw	s10,8(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     414:	01b680a3          	sb	s11,1(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     418:	00000d93          	li	s11,0
    const int32_t corrected = raw + q_bias[ch];
     41c:	01a70d33          	add	s10,a4,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     420:	03ed0cb3          	mul	s9,s10,t5
     424:	03ed1d33          	mulh	s10,s10,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     428:	00cc8733          	add	a4,s9,a2
     42c:	01973cb3          	sltu	s9,a4,s9
     430:	01f75713          	srli	a4,a4,0x1f
     434:	01ac8cb3          	add	s9,s9,s10
     438:	001c9c93          	slli	s9,s9,0x1
     43c:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     440:	02c12c83          	lw	s9,44(sp)
     444:	01f75d13          	srli	s10,a4,0x1f
     448:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     44c:	00e57cb3          	and	s9,a0,a4
     450:	019d3cb3          	sltu	s9,s10,s9
     454:	41675733          	sra	a4,a4,s6
     458:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     45c:	000cc863          	bltz	s9,46c <requantize_i32.constprop.1+0x2ac>
     460:	07f00d93          	li	s11,127
     464:	0195c463          	blt	a1,s9,46c <requantize_i32.constprop.1+0x2ac>
     468:	000c8d93          	mv	s11,s9
    const int32_t corrected = raw + q_bias[ch];
     46c:	03c12703          	lw	a4,60(sp)
     470:	00c7ad03          	lw	s10,12(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     474:	01b68123          	sb	s11,2(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     478:	00000d93          	li	s11,0
    const int32_t corrected = raw + q_bias[ch];
     47c:	01a70d33          	add	s10,a4,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     480:	03dd0cb3          	mul	s9,s10,t4
     484:	03dd1d33          	mulh	s10,s10,t4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     488:	00cc8733          	add	a4,s9,a2
     48c:	01973cb3          	sltu	s9,a4,s9
     490:	01f75713          	srli	a4,a4,0x1f
     494:	01ac8cb3          	add	s9,s9,s10
     498:	001c9c93          	slli	s9,s9,0x1
     49c:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     4a0:	04012c83          	lw	s9,64(sp)
     4a4:	01f75d13          	srli	s10,a4,0x1f
     4a8:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     4ac:	00c12c83          	lw	s9,12(sp)
     4b0:	00ecfcb3          	and	s9,s9,a4
     4b4:	019d3cb3          	sltu	s9,s10,s9
     4b8:	41575733          	sra	a4,a4,s5
     4bc:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     4c0:	000cc863          	bltz	s9,4d0 <requantize_i32.constprop.1+0x310>
     4c4:	07f00d93          	li	s11,127
     4c8:	0195c463          	blt	a1,s9,4d0 <requantize_i32.constprop.1+0x310>
     4cc:	000c8d93          	mv	s11,s9
    const int32_t corrected = raw + q_bias[ch];
     4d0:	04812703          	lw	a4,72(sp)
     4d4:	0107ad03          	lw	s10,16(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     4d8:	01b681a3          	sb	s11,3(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     4dc:	00000d93          	li	s11,0
    const int32_t corrected = raw + q_bias[ch];
     4e0:	01a70d33          	add	s10,a4,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     4e4:	03cd0cb3          	mul	s9,s10,t3
     4e8:	03cd1d33          	mulh	s10,s10,t3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     4ec:	00cc8733          	add	a4,s9,a2
     4f0:	01973cb3          	sltu	s9,a4,s9
     4f4:	01f75713          	srli	a4,a4,0x1f
     4f8:	01ac8cb3          	add	s9,s9,s10
     4fc:	001c9c93          	slli	s9,s9,0x1
     500:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     504:	04c12c83          	lw	s9,76(sp)
     508:	01f75d13          	srli	s10,a4,0x1f
     50c:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     510:	01012c83          	lw	s9,16(sp)
     514:	00ecfcb3          	and	s9,s9,a4
     518:	019d3cb3          	sltu	s9,s10,s9
     51c:	41475733          	sra	a4,a4,s4
     520:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     524:	000cc863          	bltz	s9,534 <requantize_i32.constprop.1+0x374>
     528:	07f00d93          	li	s11,127
     52c:	0195c463          	blt	a1,s9,534 <requantize_i32.constprop.1+0x374>
     530:	000c8d93          	mv	s11,s9
    const int32_t corrected = raw + q_bias[ch];
     534:	05012703          	lw	a4,80(sp)
     538:	0147ad03          	lw	s10,20(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     53c:	01b68223          	sb	s11,4(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     540:	00000d93          	li	s11,0
    const int32_t corrected = raw + q_bias[ch];
     544:	01a70d33          	add	s10,a4,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     548:	026d0cb3          	mul	s9,s10,t1
     54c:	026d1d33          	mulh	s10,s10,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     550:	00cc8733          	add	a4,s9,a2
     554:	01973cb3          	sltu	s9,a4,s9
     558:	01f75713          	srli	a4,a4,0x1f
     55c:	01ac8cb3          	add	s9,s9,s10
     560:	001c9c93          	slli	s9,s9,0x1
     564:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     568:	05412c83          	lw	s9,84(sp)
     56c:	01f75d13          	srli	s10,a4,0x1f
     570:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     574:	01412c83          	lw	s9,20(sp)
     578:	00ecfcb3          	and	s9,s9,a4
     57c:	019d3cb3          	sltu	s9,s10,s9
     580:	41375733          	sra	a4,a4,s3
     584:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     588:	000cc863          	bltz	s9,598 <requantize_i32.constprop.1+0x3d8>
     58c:	07f00d93          	li	s11,127
     590:	0195c463          	blt	a1,s9,598 <requantize_i32.constprop.1+0x3d8>
     594:	000c8d93          	mv	s11,s9
    const int32_t corrected = raw + q_bias[ch];
     598:	05812703          	lw	a4,88(sp)
     59c:	0187ad03          	lw	s10,24(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     5a0:	01b682a3          	sb	s11,5(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     5a4:	00000d93          	li	s11,0
    const int32_t corrected = raw + q_bias[ch];
     5a8:	01a70d33          	add	s10,a4,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     5ac:	031d0cb3          	mul	s9,s10,a7
     5b0:	031d1d33          	mulh	s10,s10,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     5b4:	00cc8733          	add	a4,s9,a2
     5b8:	01973cb3          	sltu	s9,a4,s9
     5bc:	01f75713          	srli	a4,a4,0x1f
     5c0:	01ac8cb3          	add	s9,s9,s10
     5c4:	001c9c93          	slli	s9,s9,0x1
     5c8:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     5cc:	05c12c83          	lw	s9,92(sp)
     5d0:	01f75d13          	srli	s10,a4,0x1f
     5d4:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     5d8:	01812c83          	lw	s9,24(sp)
     5dc:	00ecfcb3          	and	s9,s9,a4
     5e0:	019d3cb3          	sltu	s9,s10,s9
     5e4:	41275733          	sra	a4,a4,s2
     5e8:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     5ec:	000cc863          	bltz	s9,5fc <requantize_i32.constprop.1+0x43c>
     5f0:	07f00d93          	li	s11,127
     5f4:	0195c463          	blt	a1,s9,5fc <requantize_i32.constprop.1+0x43c>
     5f8:	000c8d93          	mv	s11,s9
    const int32_t corrected = raw + q_bias[ch];
     5fc:	02812703          	lw	a4,40(sp)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     600:	01b68323          	sb	s11,6(a3)
    const int32_t corrected = raw + q_bias[ch];
     604:	01c7ad83          	lw	s11,28(a5)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     608:	00000d13          	li	s10,0
    const int32_t corrected = raw + q_bias[ch];
     60c:	01b70db3          	add	s11,a4,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
     610:	030d8cb3          	mul	s9,s11,a6
     614:	030d9db3          	mulh	s11,s11,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     618:	00cc8733          	add	a4,s9,a2
     61c:	01973cb3          	sltu	s9,a4,s9
     620:	01f75713          	srli	a4,a4,0x1f
     624:	01bc8cb3          	add	s9,s9,s11
     628:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     62c:	02412d83          	lw	s11,36(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     630:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     634:	01f75c93          	srli	s9,a4,0x1f
     638:	01bc8cb3          	add	s9,s9,s11
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     63c:	00812d83          	lw	s11,8(sp)
     640:	00edfdb3          	and	s11,s11,a4
     644:	01bcbcb3          	sltu	s9,s9,s11
     648:	40975733          	sra	a4,a4,s1
     64c:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     650:	000cc863          	bltz	s9,660 <requantize_i32.constprop.1+0x4a0>
     654:	07f00d13          	li	s10,127
     658:	0195c463          	blt	a1,s9,660 <requantize_i32.constprop.1+0x4a0>
     65c:	000c8d13          	mv	s10,s9
    for (uint32_t pos = 0; pos < len; ++pos) {
     660:	04412703          	lw	a4,68(sp)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     664:	01a683a3          	sb	s10,7(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
     668:	02078793          	addi	a5,a5,32
     66c:	00868693          	addi	a3,a3,8
     670:	cef710e3          	bne	a4,a5,350 <requantize_i32.constprop.1+0x190>
    }
}
     674:	08c12403          	lw	s0,140(sp)
     678:	08812483          	lw	s1,136(sp)
     67c:	08412903          	lw	s2,132(sp)
     680:	08012983          	lw	s3,128(sp)
     684:	07c12a03          	lw	s4,124(sp)
     688:	07812a83          	lw	s5,120(sp)
     68c:	07412b03          	lw	s6,116(sp)
     690:	07012b83          	lw	s7,112(sp)
     694:	06c12c03          	lw	s8,108(sp)
     698:	06812c83          	lw	s9,104(sp)
     69c:	06412d03          	lw	s10,100(sp)
     6a0:	06012d83          	lw	s11,96(sp)
     6a4:	09010113          	addi	sp,sp,144
     6a8:	00008067          	ret
     6ac:	00008067          	ret

000006b0 <conv1d_mac.constprop.0>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     6b0:	50050063          	beqz	a0,bb0 <conv1d_mac.constprop.0+0x500>
static __attribute__((noinline)) void conv1d_mac(
     6b4:	fa010113          	addi	sp,sp,-96
     6b8:	03b12823          	sw	s11,48(sp)
     6bc:	04812e23          	sw	s0,92(sp)
     6c0:	04912c23          	sw	s1,88(sp)
     6c4:	05212a23          	sw	s2,84(sp)
     6c8:	05312823          	sw	s3,80(sp)
     6cc:	05412623          	sw	s4,76(sp)
     6d0:	05512423          	sw	s5,72(sp)
     6d4:	05612223          	sw	s6,68(sp)
     6d8:	05712023          	sw	s7,64(sp)
     6dc:	03812e23          	sw	s8,60(sp)
     6e0:	03912c23          	sw	s9,56(sp)
     6e4:	03a12a23          	sw	s10,52(sp)
     6e8:	fff50813          	addi	a6,a0,-1
     6ec:	07800793          	li	a5,120
     6f0:	00058d93          	mv	s11,a1
     6f4:	4b07ea63          	bltu	a5,a6,ba8 <conv1d_mac.constprop.0+0x4f8>
     6f8:	800017b7          	lui	a5,0x80001
     6fc:	0c078793          	addi	a5,a5,192 # 800010c0 <acc_buf>
     700:	02f12023          	sw	a5,32(sp)
     704:	80006737          	lui	a4,0x80006
     708:	0d470713          	addi	a4,a4,212 # 800060d4 <buf_a>
     70c:	800006b7          	lui	a3,0x80000
     710:	800007b7          	lui	a5,0x80000
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     714:	02012583          	lw	a1,32(sp)
     718:	0c068693          	addi	a3,a3,192 # 800000c0 <weights>
     71c:	0bf78793          	addi	a5,a5,191 # 800000bf <q_bias+0x3f>
     720:	00e12a23          	sw	a4,20(sp)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     724:	00050713          	mv	a4,a0
     728:	00d12e23          	sw	a3,28(sp)
     72c:	00f12c23          	sw	a5,24(sp)
     730:	ffa80513          	addi	a0,a6,-6
     734:	00080793          	mv	a5,a6
     738:	004d9c93          	slli	s9,s11,0x4
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     73c:	ff900693          	li	a3,-7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     740:	00070813          	mv	a6,a4
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     744:	41f6d613          	srai	a2,a3,0x1f
     748:	40d00733          	neg	a4,a3
     74c:	00c77733          	and	a4,a4,a2
     750:	00170613          	addi	a2,a4,1
     754:	00d70d33          	add	s10,a4,a3
     758:	03960c33          	mul	s8,a2,s9
     75c:	01c12383          	lw	t2,28(sp)
        int32_t sums[MAX_C] = {0};
     760:	02a12223          	sw	a0,36(sp)
     764:	02d12623          	sw	a3,44(sp)
     768:	00000893          	li	a7,0
     76c:	00000313          	li	t1,0
     770:	00000e13          	li	t3,0
     774:	03970733          	mul	a4,a4,s9
     778:	00000e93          	li	t4,0
     77c:	00000f13          	li	t5,0
     780:	01838c33          	add	s8,t2,s8
     784:	00000f93          	li	t6,0
     788:	00000293          	li	t0,0
     78c:	00000393          	li	t2,0
     790:	03bd0d33          	mul	s10,s10,s11
     794:	00000413          	li	s0,0
     798:	00000493          	li	s1,0
     79c:	00000913          	li	s2,0
     7a0:	00000993          	li	s3,0
     7a4:	00170713          	addi	a4,a4,1
     7a8:	00000a13          	li	s4,0
     7ac:	00000a93          	li	s5,0
     7b0:	00000b13          	li	s6,0
     7b4:	00000b93          	li	s7,0
     7b8:	02b12423          	sw	a1,40(sp)
     7bc:	00078513          	mv	a0,a5
     7c0:	000d8693          	mv	a3,s11
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     7c4:	01412783          	lw	a5,20(sp)
     7c8:	00e12423          	sw	a4,8(sp)
     7cc:	01912623          	sw	s9,12(sp)
     7d0:	01a78db3          	add	s11,a5,s10
     7d4:	01812783          	lw	a5,24(sp)
     7d8:	01a12823          	sw	s10,16(sp)
     7dc:	00e787b3          	add	a5,a5,a4
                const int32_t a = in_ptr[ic];
     7e0:	000d8703          	lb	a4,0(s11)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7e4:	00078583          	lb	a1,0(a5)
     7e8:	00178d03          	lb	s10,1(a5)
     7ec:	00378c83          	lb	s9,3(a5)
     7f0:	02e585b3          	mul	a1,a1,a4
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     7f4:	01078793          	addi	a5,a5,16
     7f8:	001d8d93          	addi	s11,s11,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7fc:	02ed0d33          	mul	s10,s10,a4
     800:	00bb8bb3          	add	s7,s7,a1
     804:	ff278583          	lb	a1,-14(a5)
     808:	02e585b3          	mul	a1,a1,a4
     80c:	01ab0b33          	add	s6,s6,s10
     810:	ff578d03          	lb	s10,-11(a5)
     814:	02ec8cb3          	mul	s9,s9,a4
     818:	00ba8ab3          	add	s5,s5,a1
     81c:	ff478583          	lb	a1,-12(a5)
     820:	02e585b3          	mul	a1,a1,a4
     824:	019a0a33          	add	s4,s4,s9
     828:	ff778c83          	lb	s9,-9(a5)
     82c:	02ed0d33          	mul	s10,s10,a4
     830:	00b989b3          	add	s3,s3,a1
     834:	ff678583          	lb	a1,-10(a5)
     838:	02e585b3          	mul	a1,a1,a4
     83c:	01a90933          	add	s2,s2,s10
     840:	ff978d03          	lb	s10,-7(a5)
     844:	02ec8cb3          	mul	s9,s9,a4
     848:	00b484b3          	add	s1,s1,a1
     84c:	ff878583          	lb	a1,-8(a5)
     850:	02e585b3          	mul	a1,a1,a4
     854:	01940433          	add	s0,s0,s9
     858:	ffb78c83          	lb	s9,-5(a5)
     85c:	02ed0d33          	mul	s10,s10,a4
     860:	00b383b3          	add	t2,t2,a1
     864:	ffa78583          	lb	a1,-6(a5)
     868:	02e585b3          	mul	a1,a1,a4
     86c:	01a282b3          	add	t0,t0,s10
     870:	ffd78d03          	lb	s10,-3(a5)
     874:	02ec8cb3          	mul	s9,s9,a4
     878:	00bf8fb3          	add	t6,t6,a1
     87c:	ffc78583          	lb	a1,-4(a5)
     880:	02e585b3          	mul	a1,a1,a4
     884:	019f0f33          	add	t5,t5,s9
     888:	ffe78c83          	lb	s9,-2(a5)
     88c:	02ed0d33          	mul	s10,s10,a4
     890:	00be8eb3          	add	t4,t4,a1
     894:	fff78583          	lb	a1,-1(a5)
     898:	02ec8cb3          	mul	s9,s9,a4
     89c:	01ae0e33          	add	t3,t3,s10
     8a0:	02e585b3          	mul	a1,a1,a4
     8a4:	01930333          	add	t1,t1,s9
     8a8:	00b888b3          	add	a7,a7,a1
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     8ac:	f2fc1ae3          	bne	s8,a5,7e0 <conv1d_mac.constprop.0+0x130>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     8b0:	00c12c83          	lw	s9,12(sp)
     8b4:	00812703          	lw	a4,8(sp)
     8b8:	01012d03          	lw	s10,16(sp)
     8bc:	01000793          	li	a5,16
     8c0:	01970733          	add	a4,a4,s9
     8c4:	00dd0d33          	add	s10,s10,a3
     8c8:	019c0c33          	add	s8,s8,s9
     8cc:	00f60663          	beq	a2,a5,8d8 <conv1d_mac.constprop.0+0x228>
     8d0:	00160613          	addi	a2,a2,1 # 40000001 <__neorv32_ram_size+0x3fff0001>
     8d4:	ef1ff06f          	j	7c4 <conv1d_mac.constprop.0+0x114>
            out[pos * c_out + oc] = sums[oc];
     8d8:	02812583          	lw	a1,40(sp)
     8dc:	00068d93          	mv	s11,a3
     8e0:	02c12683          	lw	a3,44(sp)
     8e4:	00050793          	mv	a5,a0
     8e8:	02412503          	lw	a0,36(sp)
     8ec:	0175a023          	sw	s7,0(a1)
     8f0:	0165a223          	sw	s6,4(a1)
     8f4:	0155a423          	sw	s5,8(a1)
     8f8:	0145a623          	sw	s4,12(a1)
     8fc:	0135a823          	sw	s3,16(a1)
     900:	0125aa23          	sw	s2,20(a1)
     904:	0095ac23          	sw	s1,24(a1)
     908:	0085ae23          	sw	s0,28(a1)
     90c:	0275a023          	sw	t2,32(a1)
     910:	0255a223          	sw	t0,36(a1)
     914:	03f5a423          	sw	t6,40(a1)
     918:	03e5a623          	sw	t5,44(a1)
     91c:	03d5a823          	sw	t4,48(a1)
     920:	03c5aa23          	sw	t3,52(a1)
     924:	0265ac23          	sw	t1,56(a1)
     928:	0315ae23          	sw	a7,60(a1)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     92c:	00168693          	addi	a3,a3,1
     930:	04058593          	addi	a1,a1,64
     934:	e0d518e3          	bne	a0,a3,744 <conv1d_mac.constprop.0+0x94>
     938:	00080713          	mv	a4,a6
     93c:	00078813          	mv	a6,a5
     940:	00050793          	mv	a5,a0
     944:	00070513          	mv	a0,a4
     948:	00180713          	addi	a4,a6,1
     94c:	0aa77263          	bgeu	a4,a0,9f0 <conv1d_mac.constprop.0+0x340>
     950:	02012703          	lw	a4,32(sp)
     954:	ff950513          	addi	a0,a0,-7
     958:	00681693          	slli	a3,a6,0x6
     95c:	04070593          	addi	a1,a4,64
     960:	08700713          	li	a4,135
     964:	00a12c23          	sw	a0,24(sp)
     968:	41070d33          	sub	s10,a4,a6
     96c:	00d58533          	add	a0,a1,a3
     970:	00060893          	mv	a7,a2
     974:	000d8593          	mv	a1,s11
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     978:	0a07c863          	bltz	a5,a28 <conv1d_mac.constprop.0+0x378>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     97c:	220d0c63          	beqz	s10,bb4 <conv1d_mac.constprop.0+0x504>
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     980:	01a12423          	sw	s10,8(sp)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     984:	00000713          	li	a4,0
     988:	0a80006f          	j	a30 <conv1d_mac.constprop.0+0x380>
     98c:	02012783          	lw	a5,32(sp)
     990:	02412d03          	lw	s10,36(sp)
     994:	02812503          	lw	a0,40(sp)
     998:	00070593          	mv	a1,a4
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     99c:	01812703          	lw	a4,24(sp)
            out[pos * c_out + oc] = sums[oc];
     9a0:	01852023          	sw	s8,0(a0)
     9a4:	01752223          	sw	s7,4(a0)
     9a8:	01652423          	sw	s6,8(a0)
     9ac:	01552623          	sw	s5,12(a0)
     9b0:	01452823          	sw	s4,16(a0)
     9b4:	01352a23          	sw	s3,20(a0)
     9b8:	01252c23          	sw	s2,24(a0)
     9bc:	00952e23          	sw	s1,28(a0)
     9c0:	02852023          	sw	s0,32(a0)
     9c4:	02752223          	sw	t2,36(a0)
     9c8:	02552423          	sw	t0,40(a0)
     9cc:	03f52623          	sw	t6,44(a0)
     9d0:	03e52823          	sw	t5,48(a0)
     9d4:	03d52a23          	sw	t4,52(a0)
     9d8:	03c52c23          	sw	t3,56(a0)
     9dc:	02652e23          	sw	t1,60(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     9e0:	00178793          	addi	a5,a5,1
     9e4:	04050513          	addi	a0,a0,64
     9e8:	fffd0d13          	addi	s10,s10,-1
     9ec:	f8f716e3          	bne	a4,a5,978 <conv1d_mac.constprop.0+0x2c8>
}
     9f0:	05c12403          	lw	s0,92(sp)
     9f4:	05812483          	lw	s1,88(sp)
     9f8:	05412903          	lw	s2,84(sp)
     9fc:	05012983          	lw	s3,80(sp)
     a00:	04c12a03          	lw	s4,76(sp)
     a04:	04812a83          	lw	s5,72(sp)
     a08:	04412b03          	lw	s6,68(sp)
     a0c:	04012b83          	lw	s7,64(sp)
     a10:	03c12c03          	lw	s8,60(sp)
     a14:	03812c83          	lw	s9,56(sp)
     a18:	03412d03          	lw	s10,52(sp)
     a1c:	03012d83          	lw	s11,48(sp)
     a20:	06010113          	addi	sp,sp,96
     a24:	00008067          	ret
     a28:	40f00733          	neg	a4,a5
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     a2c:	01112423          	sw	a7,8(sp)
     a30:	00170613          	addi	a2,a4,1
     a34:	00e786b3          	add	a3,a5,a4
     a38:	03960db3          	mul	s11,a2,s9
     a3c:	01c12803          	lw	a6,28(sp)
        int32_t sums[MAX_C] = {0};
     a40:	00000313          	li	t1,0
     a44:	00000e13          	li	t3,0
     a48:	00000e93          	li	t4,0
     a4c:	00000f13          	li	t5,0
     a50:	00000f93          	li	t6,0
     a54:	02b686b3          	mul	a3,a3,a1
     a58:	00000293          	li	t0,0
     a5c:	00000393          	li	t2,0
     a60:	01b80db3          	add	s11,a6,s11
     a64:	00000413          	li	s0,0
     a68:	00000493          	li	s1,0
     a6c:	00000913          	li	s2,0
     a70:	02ec8833          	mul	a6,s9,a4
     a74:	00000993          	li	s3,0
     a78:	00000a13          	li	s4,0
     a7c:	00000a93          	li	s5,0
     a80:	00000b13          	li	s6,0
     a84:	00000b93          	li	s7,0
     a88:	00000c13          	li	s8,0
     a8c:	02f12023          	sw	a5,32(sp)
     a90:	03a12223          	sw	s10,36(sp)
     a94:	02a12423          	sw	a0,40(sp)
     a98:	00058713          	mv	a4,a1
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     a9c:	01412783          	lw	a5,20(sp)
     aa0:	01912623          	sw	s9,12(sp)
     aa4:	01012823          	sw	a6,16(sp)
     aa8:	00d78d33          	add	s10,a5,a3
     aac:	01c12783          	lw	a5,28(sp)
     ab0:	010787b3          	add	a5,a5,a6
                const int32_t a = in_ptr[ic];
     ab4:	000d0583          	lb	a1,0(s10)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     ab8:	00078503          	lb	a0,0(a5)
     abc:	00178c83          	lb	s9,1(a5)
     ac0:	00378803          	lb	a6,3(a5)
     ac4:	02b50533          	mul	a0,a0,a1
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     ac8:	01078793          	addi	a5,a5,16
     acc:	001d0d13          	addi	s10,s10,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     ad0:	02bc8cb3          	mul	s9,s9,a1
     ad4:	00ac0c33          	add	s8,s8,a0
     ad8:	ff278503          	lb	a0,-14(a5)
     adc:	02b50533          	mul	a0,a0,a1
     ae0:	019b8bb3          	add	s7,s7,s9
     ae4:	ff578c83          	lb	s9,-11(a5)
     ae8:	02b80833          	mul	a6,a6,a1
     aec:	00ab0b33          	add	s6,s6,a0
     af0:	ff478503          	lb	a0,-12(a5)
     af4:	02b50533          	mul	a0,a0,a1
     af8:	010a8ab3          	add	s5,s5,a6
     afc:	ff778803          	lb	a6,-9(a5)
     b00:	02bc8cb3          	mul	s9,s9,a1
     b04:	00aa0a33          	add	s4,s4,a0
     b08:	ff678503          	lb	a0,-10(a5)
     b0c:	02b50533          	mul	a0,a0,a1
     b10:	019989b3          	add	s3,s3,s9
     b14:	ff978c83          	lb	s9,-7(a5)
     b18:	02b80833          	mul	a6,a6,a1
     b1c:	00a90933          	add	s2,s2,a0
     b20:	ff878503          	lb	a0,-8(a5)
     b24:	02b50533          	mul	a0,a0,a1
     b28:	010484b3          	add	s1,s1,a6
     b2c:	ffb78803          	lb	a6,-5(a5)
     b30:	02bc8cb3          	mul	s9,s9,a1
     b34:	00a40433          	add	s0,s0,a0
     b38:	ffa78503          	lb	a0,-6(a5)
     b3c:	02b50533          	mul	a0,a0,a1
     b40:	019383b3          	add	t2,t2,s9
     b44:	ffd78c83          	lb	s9,-3(a5)
     b48:	02b80833          	mul	a6,a6,a1
     b4c:	00a282b3          	add	t0,t0,a0
     b50:	ffc78503          	lb	a0,-4(a5)
     b54:	02b50533          	mul	a0,a0,a1
     b58:	010f8fb3          	add	t6,t6,a6
     b5c:	ffe78803          	lb	a6,-2(a5)
     b60:	02bc8cb3          	mul	s9,s9,a1
     b64:	00af0f33          	add	t5,t5,a0
     b68:	fff78503          	lb	a0,-1(a5)
     b6c:	02b80833          	mul	a6,a6,a1
     b70:	019e8eb3          	add	t4,t4,s9
     b74:	02b50533          	mul	a0,a0,a1
     b78:	010e0e33          	add	t3,t3,a6
     b7c:	00a30333          	add	t1,t1,a0
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     b80:	f2fd9ae3          	bne	s11,a5,ab4 <conv1d_mac.constprop.0+0x404>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b84:	00c12c83          	lw	s9,12(sp)
     b88:	01012803          	lw	a6,16(sp)
     b8c:	00812783          	lw	a5,8(sp)
     b90:	00e686b3          	add	a3,a3,a4
     b94:	01980833          	add	a6,a6,s9
     b98:	019d8db3          	add	s11,s11,s9
     b9c:	def678e3          	bgeu	a2,a5,98c <conv1d_mac.constprop.0+0x2dc>
     ba0:	00160613          	addi	a2,a2,1
     ba4:	ef9ff06f          	j	a9c <conv1d_mac.constprop.0+0x3ec>
     ba8:	00078813          	mv	a6,a5
     bac:	b4dff06f          	j	6f8 <conv1d_mac.constprop.0+0x48>
     bb0:	00008067          	ret
        int32_t sums[MAX_C] = {0};
     bb4:	00000313          	li	t1,0
     bb8:	00000e13          	li	t3,0
     bbc:	00000e93          	li	t4,0
     bc0:	00000f13          	li	t5,0
     bc4:	00000f93          	li	t6,0
     bc8:	00000293          	li	t0,0
     bcc:	00000393          	li	t2,0
     bd0:	00000413          	li	s0,0
     bd4:	00000493          	li	s1,0
     bd8:	00000913          	li	s2,0
     bdc:	00000993          	li	s3,0
     be0:	00000a13          	li	s4,0
     be4:	00000a93          	li	s5,0
     be8:	00000b13          	li	s6,0
     bec:	00000b93          	li	s7,0
     bf0:	00000c13          	li	s8,0
     bf4:	da9ff06f          	j	99c <conv1d_mac.constprop.0+0x2ec>

00000bf8 <conv1d_mac.constprop.1>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     bf8:	2c050463          	beqz	a0,ec0 <conv1d_mac.constprop.1+0x2c8>
static __attribute__((noinline)) void conv1d_mac(
     bfc:	fd010113          	addi	sp,sp,-48
     c00:	01612a23          	sw	s6,20(sp)
     c04:	01712823          	sw	s7,16(sp)
     c08:	02812623          	sw	s0,44(sp)
     c0c:	02912423          	sw	s1,40(sp)
     c10:	03212223          	sw	s2,36(sp)
     c14:	03312023          	sw	s3,32(sp)
     c18:	01412e23          	sw	s4,28(sp)
     c1c:	01512c23          	sw	s5,24(sp)
     c20:	01812623          	sw	s8,12(sp)
     c24:	01912423          	sw	s9,8(sp)
     c28:	01a12223          	sw	s10,4(sp)
     c2c:	01b12023          	sw	s11,0(sp)
     c30:	fff50b93          	addi	s7,a0,-1
     c34:	07800793          	li	a5,120
     c38:	00050b13          	mv	s6,a0
     c3c:	2777ee63          	bltu	a5,s7,eb8 <conv1d_mac.constprop.1+0x2c0>
     c40:	800014b7          	lui	s1,0x80001
     c44:	0c048493          	addi	s1,s1,192 # 800010c0 <acc_buf>
     c48:	80000cb7          	lui	s9,0x80000
     c4c:	80006937          	lui	s2,0x80006
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     c50:	00048a13          	mv	s4,s1
     c54:	100c8c93          	addi	s9,s9,256 # 80000100 <weights+0x40>
     c58:	09c90913          	addi	s2,s2,156 # 8000609c <buf_out+0xfcc>
     c5c:	ffab8a93          	addi	s5,s7,-6
     c60:	ff900c13          	li	s8,-7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     c64:	40000993          	li	s3,1024
     c68:	41fc5793          	srai	a5,s8,0x1f
     c6c:	41800533          	neg	a0,s8
     c70:	00f57533          	and	a0,a0,a5
     c74:	007c0413          	addi	s0,s8,7
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     c78:	00850433          	add	s0,a0,s0
     c7c:	00651513          	slli	a0,a0,0x6
     c80:	00341413          	slli	s0,s0,0x3
     c84:	00ac83b3          	add	t2,s9,a0
        int32_t sums[MAX_C] = {0};
     c88:	00000813          	li	a6,0
     c8c:	00000893          	li	a7,0
     c90:	00000313          	li	t1,0
     c94:	00000e13          	li	t3,0
     c98:	00000e93          	li	t4,0
     c9c:	00000f13          	li	t5,0
     ca0:	00000f93          	li	t6,0
     ca4:	00000293          	li	t0,0
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     ca8:	008905b3          	add	a1,s2,s0
     cac:	fc038793          	addi	a5,t2,-64
                const int32_t a = in_ptr[ic];
     cb0:	00058703          	lb	a4,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     cb4:	00078d83          	lb	s11,0(a5)
     cb8:	00178d03          	lb	s10,1(a5)
     cbc:	00278603          	lb	a2,2(a5)
     cc0:	00378683          	lb	a3,3(a5)
     cc4:	02ed8db3          	mul	s11,s11,a4
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     cc8:	00878793          	addi	a5,a5,8
     ccc:	00158593          	addi	a1,a1,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     cd0:	02ed0d33          	mul	s10,s10,a4
     cd4:	01b282b3          	add	t0,t0,s11
     cd8:	ffc78d83          	lb	s11,-4(a5)
     cdc:	02e60633          	mul	a2,a2,a4
     ce0:	01af8fb3          	add	t6,t6,s10
     ce4:	ffd78d03          	lb	s10,-3(a5)
     ce8:	02e686b3          	mul	a3,a3,a4
     cec:	00cf0f33          	add	t5,t5,a2
     cf0:	ffe78603          	lb	a2,-2(a5)
     cf4:	02ed8db3          	mul	s11,s11,a4
     cf8:	00de8eb3          	add	t4,t4,a3
     cfc:	fff78683          	lb	a3,-1(a5)
     d00:	02ed0d33          	mul	s10,s10,a4
     d04:	01be0e33          	add	t3,t3,s11
     d08:	02e60633          	mul	a2,a2,a4
     d0c:	01a30333          	add	t1,t1,s10
     d10:	02e68733          	mul	a4,a3,a4
     d14:	00c888b3          	add	a7,a7,a2
     d18:	00e80833          	add	a6,a6,a4
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     d1c:	f8f39ae3          	bne	t2,a5,cb0 <conv1d_mac.constprop.1+0xb8>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     d20:	04050513          	addi	a0,a0,64
     d24:	00840413          	addi	s0,s0,8
     d28:	04038393          	addi	t2,t2,64
     d2c:	f7351ee3          	bne	a0,s3,ca8 <conv1d_mac.constprop.1+0xb0>
            out[pos * c_out + oc] = sums[oc];
     d30:	005a2023          	sw	t0,0(s4)
     d34:	01fa2223          	sw	t6,4(s4)
     d38:	01ea2423          	sw	t5,8(s4)
     d3c:	01da2623          	sw	t4,12(s4)
     d40:	01ca2823          	sw	t3,16(s4)
     d44:	006a2a23          	sw	t1,20(s4)
     d48:	011a2c23          	sw	a7,24(s4)
     d4c:	010a2e23          	sw	a6,28(s4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     d50:	001c0c13          	addi	s8,s8,1
     d54:	020a0a13          	addi	s4,s4,32
     d58:	f18a98e3          	bne	s5,s8,c68 <conv1d_mac.constprop.1+0x70>
     d5c:	001b8793          	addi	a5,s7,1
     d60:	1367f063          	bgeu	a5,s6,e80 <conv1d_mac.constprop.1+0x288>
     d64:	02048413          	addi	s0,s1,32
     d68:	005b9793          	slli	a5,s7,0x5
     d6c:	08700a13          	li	s4,135
     d70:	ff9b0b13          	addi	s6,s6,-7
     d74:	00f40433          	add	s0,s0,a5
     d78:	417a0a33          	sub	s4,s4,s7
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     d7c:	415009b3          	neg	s3,s5
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     d80:	01000b93          	li	s7,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     d84:	000ac863          	bltz	s5,d94 <conv1d_mac.constprop.1+0x19c>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     d88:	120a0e63          	beqz	s4,ec4 <conv1d_mac.constprop.1+0x2cc>
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     d8c:	000a0b93          	mv	s7,s4
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     d90:	00000993          	li	s3,0
     d94:	007a8493          	addi	s1,s5,7
     d98:	013484b3          	add	s1,s1,s3
     d9c:	00699393          	slli	t2,s3,0x6
     da0:	00349493          	slli	s1,s1,0x3
     da4:	007c83b3          	add	t2,s9,t2
        int32_t sums[MAX_C] = {0};
     da8:	00000813          	li	a6,0
     dac:	00000893          	li	a7,0
     db0:	00000313          	li	t1,0
     db4:	00000e13          	li	t3,0
     db8:	00000e93          	li	t4,0
     dbc:	00000f13          	li	t5,0
     dc0:	00000f93          	li	t6,0
     dc4:	00000293          	li	t0,0
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     dc8:	00990533          	add	a0,s2,s1
     dcc:	fc038793          	addi	a5,t2,-64
                const int32_t a = in_ptr[ic];
     dd0:	00050703          	lb	a4,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     dd4:	00078603          	lb	a2,0(a5)
     dd8:	00178683          	lb	a3,1(a5)
     ddc:	00278d83          	lb	s11,2(a5)
     de0:	02e60633          	mul	a2,a2,a4
     de4:	00378d03          	lb	s10,3(a5)
     de8:	00478c03          	lb	s8,4(a5)
     dec:	00578583          	lb	a1,5(a5)
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     df0:	00878793          	addi	a5,a5,8
     df4:	00150513          	addi	a0,a0,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     df8:	02e686b3          	mul	a3,a3,a4
     dfc:	00c282b3          	add	t0,t0,a2
     e00:	ffe78603          	lb	a2,-2(a5)
     e04:	02ed8db3          	mul	s11,s11,a4
     e08:	00df8fb3          	add	t6,t6,a3
     e0c:	fff78683          	lb	a3,-1(a5)
     e10:	02ed0d33          	mul	s10,s10,a4
     e14:	01bf0f33          	add	t5,t5,s11
     e18:	02ec0c33          	mul	s8,s8,a4
     e1c:	01ae8eb3          	add	t4,t4,s10
     e20:	02e585b3          	mul	a1,a1,a4
     e24:	018e0e33          	add	t3,t3,s8
     e28:	02e60633          	mul	a2,a2,a4
     e2c:	00b30333          	add	t1,t1,a1
     e30:	02e68733          	mul	a4,a3,a4
     e34:	00c888b3          	add	a7,a7,a2
     e38:	00e80833          	add	a6,a6,a4
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     e3c:	f8f39ae3          	bne	t2,a5,dd0 <conv1d_mac.constprop.1+0x1d8>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     e40:	00198993          	addi	s3,s3,1
     e44:	00848493          	addi	s1,s1,8
     e48:	04038393          	addi	t2,t2,64
     e4c:	f779eee3          	bltu	s3,s7,dc8 <conv1d_mac.constprop.1+0x1d0>
            out[pos * c_out + oc] = sums[oc];
     e50:	00542023          	sw	t0,0(s0)
     e54:	01f42223          	sw	t6,4(s0)
     e58:	01e42423          	sw	t5,8(s0)
     e5c:	01d42623          	sw	t4,12(s0)
     e60:	01c42823          	sw	t3,16(s0)
     e64:	00642a23          	sw	t1,20(s0)
     e68:	01142c23          	sw	a7,24(s0)
     e6c:	01042e23          	sw	a6,28(s0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e70:	001a8a93          	addi	s5,s5,1
     e74:	02040413          	addi	s0,s0,32
     e78:	fffa0a13          	addi	s4,s4,-1
     e7c:	f15b10e3          	bne	s6,s5,d7c <conv1d_mac.constprop.1+0x184>
}
     e80:	02c12403          	lw	s0,44(sp)
     e84:	02812483          	lw	s1,40(sp)
     e88:	02412903          	lw	s2,36(sp)
     e8c:	02012983          	lw	s3,32(sp)
     e90:	01c12a03          	lw	s4,28(sp)
     e94:	01812a83          	lw	s5,24(sp)
     e98:	01412b03          	lw	s6,20(sp)
     e9c:	01012b83          	lw	s7,16(sp)
     ea0:	00c12c03          	lw	s8,12(sp)
     ea4:	00812c83          	lw	s9,8(sp)
     ea8:	00412d03          	lw	s10,4(sp)
     eac:	00012d83          	lw	s11,0(sp)
     eb0:	03010113          	addi	sp,sp,48
     eb4:	00008067          	ret
     eb8:	00078b93          	mv	s7,a5
     ebc:	d85ff06f          	j	c40 <conv1d_mac.constprop.1+0x48>
     ec0:	00008067          	ret
        int32_t sums[MAX_C] = {0};
     ec4:	00000813          	li	a6,0
     ec8:	00000893          	li	a7,0
     ecc:	00000313          	li	t1,0
     ed0:	00000e13          	li	t3,0
     ed4:	00000e93          	li	t4,0
     ed8:	00000f13          	li	t5,0
     edc:	00000f93          	li	t6,0
     ee0:	00000293          	li	t0,0
     ee4:	f6dff06f          	j	e50 <conv1d_mac.constprop.1+0x258>

00000ee8 <requantize_i32.constprop.0>:
    for (uint32_t pos = 0; pos < len; ++pos) {
     ee8:	12050a63          	beqz	a0,101c <requantize_i32.constprop.0+0x134>
static __attribute__((noinline)) void requantize_i32(
     eec:	fd010113          	addi	sp,sp,-48
     ef0:	02812623          	sw	s0,44(sp)
     ef4:	800053b7          	lui	t2,0x80005
     ef8:	80001437          	lui	s0,0x80001
     efc:	02912423          	sw	s1,40(sp)
     f00:	03212223          	sw	s2,36(sp)
     f04:	03312023          	sw	s3,32(sp)
     f08:	01412e23          	sw	s4,28(sp)
     f0c:	01512c23          	sw	s5,24(sp)
     f10:	01612a23          	sw	s6,20(sp)
     f14:	01712823          	sw	s7,16(sp)
     f18:	01812623          	sw	s8,12(sp)
     f1c:	00451913          	slli	s2,a0,0x4
     f20:	0c040413          	addi	s0,s0,192 # 800010c0 <acc_buf>
     f24:	0d038393          	addi	t2,t2,208 # 800050d0 <buf_out>
     f28:	8c018e93          	addi	t4,gp,-1856 # 800000c0 <weights>
    for (uint32_t pos = 0; pos < len; ++pos) {
     f2c:	00000493          	li	s1,0
     f30:	80000a37          	lui	s4,0x80000
     f34:	800009b7          	lui	s3,0x80000
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     f38:	40000fb7          	lui	t6,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     f3c:	00100f13          	li	t5,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     f40:	07f00293          	li	t0,127
        for (uint32_t c = 0; c < ch; ++c)
     f44:	88018613          	addi	a2,gp,-1920 # 80000080 <q_bias>
     f48:	040a0313          	addi	t1,s4,64 # 80000040 <q_mult>
     f4c:	00098893          	mv	a7,s3
    for (uint32_t pos = 0; pos < len; ++pos) {
     f50:	00038813          	mv	a6,t2
     f54:	00040513          	mv	a0,s0
    const int32_t corrected = raw + q_bias[ch];
     f58:	00052783          	lw	a5,0(a0)
     f5c:	00062703          	lw	a4,0(a2)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     f60:	00032c03          	lw	s8,0(t1)
    const uint32_t shift = q_shift[ch];
     f64:	0008ab03          	lw	s6,0(a7)
    const int32_t corrected = raw + q_bias[ch];
     f68:	00f70733          	add	a4,a4,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     f6c:	038706b3          	mul	a3,a4,s8
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     f70:	016f17b3          	sll	a5,t5,s6
     f74:	fff78793          	addi	a5,a5,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     f78:	0017db93          	srli	s7,a5,0x1
        for (uint32_t c = 0; c < ch; ++c)
     f7c:	00460613          	addi	a2,a2,4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     f80:	00058e13          	mv	t3,a1
        for (uint32_t c = 0; c < ch; ++c)
     f84:	00450513          	addi	a0,a0,4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     f88:	03871c33          	mulh	s8,a4,s8
        for (uint32_t c = 0; c < ch; ++c)
     f8c:	00430313          	addi	t1,t1,4
     f90:	00488893          	addi	a7,a7,4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     f94:	01f68733          	add	a4,a3,t6
     f98:	00d736b3          	sltu	a3,a4,a3
     f9c:	01f75713          	srli	a4,a4,0x1f
     fa0:	018686b3          	add	a3,a3,s8
     fa4:	00169693          	slli	a3,a3,0x1
     fa8:	00e68733          	add	a4,a3,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     fac:	01f75693          	srli	a3,a4,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     fb0:	00e7f7b3          	and	a5,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     fb4:	017686b3          	add	a3,a3,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     fb8:	41675733          	sra	a4,a4,s6
     fbc:	00f6b7b3          	sltu	a5,a3,a5
     fc0:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     fc4:	00b7c863          	blt	a5,a1,fd4 <requantize_i32.constprop.0+0xec>
     fc8:	07f00e13          	li	t3,127
     fcc:	00f2c463          	blt	t0,a5,fd4 <requantize_i32.constprop.0+0xec>
     fd0:	00078e13          	mv	t3,a5
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     fd4:	01c80023          	sb	t3,0(a6)
        for (uint32_t c = 0; c < ch; ++c)
     fd8:	00180813          	addi	a6,a6,1
     fdc:	f6ce9ee3          	bne	t4,a2,f58 <requantize_i32.constprop.0+0x70>
    for (uint32_t pos = 0; pos < len; ++pos) {
     fe0:	01048493          	addi	s1,s1,16
     fe4:	04040413          	addi	s0,s0,64
     fe8:	01038393          	addi	t2,t2,16
     fec:	f5249ce3          	bne	s1,s2,f44 <requantize_i32.constprop.0+0x5c>
}
     ff0:	02c12403          	lw	s0,44(sp)
     ff4:	02812483          	lw	s1,40(sp)
     ff8:	02412903          	lw	s2,36(sp)
     ffc:	02012983          	lw	s3,32(sp)
    1000:	01c12a03          	lw	s4,28(sp)
    1004:	01812a83          	lw	s5,24(sp)
    1008:	01412b03          	lw	s6,20(sp)
    100c:	01012b83          	lw	s7,16(sp)
    1010:	00c12c03          	lw	s8,12(sp)
    1014:	03010113          	addi	sp,sp,48
    1018:	00008067          	ret
    101c:	00008067          	ret

00001020 <bench_conv.constprop.0>:
#endif

static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                       uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    uint32_t state = UINT32_C(0x6432a567) + id;
    1020:	ff858313          	addi	t1,a1,-8
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1024:	00058793          	mv	a5,a1
    fill_i8(buf_a, len_in * c_in, &state);
    1028:	006035b3          	snez	a1,t1
    102c:	40b005b3          	neg	a1,a1
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1030:	fd010113          	addi	sp,sp,-48
    fill_i8(buf_a, len_in * c_in, &state);
    1034:	4085f593          	andi	a1,a1,1032
    1038:	800066b7          	lui	a3,0x80006
    uint32_t state = UINT32_C(0x6432a567) + id;
    103c:	6432a737          	lui	a4,0x6432a
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1040:	02812423          	sw	s0,40(sp)
    fill_i8(buf_a, len_in * c_in, &state);
    1044:	40858593          	addi	a1,a1,1032
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1048:	00050413          	mv	s0,a0
    104c:	0d468693          	addi	a3,a3,212 # 800060d4 <buf_a>
    uint32_t state = UINT32_C(0x6432a567) + id;
    1050:	56770713          	addi	a4,a4,1383 # 6432a567 <__neorv32_ram_size+0x6431a567>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1054:	001968b7          	lui	a7,0x196
    1058:	3c6ef837          	lui	a6,0x3c6ef
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    105c:	02112623          	sw	ra,44(sp)
    1060:	02912223          	sw	s1,36(sp)
    1064:	03212023          	sw	s2,32(sp)
    1068:	00d58533          	add	a0,a1,a3
    uint32_t state = UINT32_C(0x6432a567) + id;
    106c:	00e40733          	add	a4,s0,a4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1070:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1074:	35f80813          	addi	a6,a6,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1078:	03170733          	mul	a4,a4,a7
    for (uint32_t i = 0; i < count; ++i)
    107c:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1080:	01070733          	add	a4,a4,a6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1084:	01875593          	srli	a1,a4,0x18
    1088:	f8058593          	addi	a1,a1,-128
        dst[i] = lcg_i8(state);
    108c:	feb68fa3          	sb	a1,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
    1090:	fea694e3          	bne	a3,a0,1078 <bench_conv.constprop.0+0x58>
    1094:	80000537          	lui	a0,0x80000
    1098:	0c050513          	addi	a0,a0,192 # 800000c0 <weights>
    fill_i8(weights, KERNEL * c_in * c_out, &state);
    109c:	000018b7          	lui	a7,0x1
    10a0:	00031463          	bnez	t1,10a8 <bench_conv.constprop.0+0x88>
    10a4:	80088893          	addi	a7,a7,-2048 # 800 <conv1d_mac.constprop.0+0x150>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10a8:	001966b7          	lui	a3,0x196
    10ac:	3c6ef5b7          	lui	a1,0x3c6ef
    10b0:	00a888b3          	add	a7,a7,a0
    10b4:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
    10b8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    10bc:	02d70733          	mul	a4,a4,a3
    for (uint32_t i = 0; i < count; ++i)
    10c0:	00150513          	addi	a0,a0,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10c4:	00b70733          	add	a4,a4,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    10c8:	01875813          	srli	a6,a4,0x18
    10cc:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
    10d0:	ff050fa3          	sb	a6,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
    10d4:	ff1514e3          	bne	a0,a7,10bc <bench_conv.constprop.0+0x9c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10d8:	02d70733          	mul	a4,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10dc:	88018893          	addi	a7,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10e0:	40000337          	lui	t1,0x40000
    10e4:	80000837          	lui	a6,0x80000
    10e8:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10ec:	80000537          	lui	a0,0x80000
    10f0:	00050513          	mv	a0,a0
    10f4:	00c12e23          	sw	a2,28(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10f8:	00b70733          	add	a4,a4,a1
    10fc:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1100:	01475713          	srli	a4,a4,0x14
    1104:	80070713          	addi	a4,a4,-2048
    1108:	00e8a023          	sw	a4,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    110c:	00be0e33          	add	t3,t3,a1
    1110:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1114:	002e1e13          	slli	t3,t3,0x2
    1118:	002e5e13          	srli	t3,t3,0x2
    111c:	006e6e33          	or	t3,t3,t1
    1120:	01c82023          	sw	t3,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1124:	00b70733          	add	a4,a4,a1
    1128:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    112c:	01875713          	srli	a4,a4,0x18
    1130:	00777713          	andi	a4,a4,7
    1134:	00570713          	addi	a4,a4,5
    1138:	00e52023          	sw	a4,0(a0) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    113c:	00be0733          	add	a4,t3,a1
    1140:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1144:	01475713          	srli	a4,a4,0x14
    1148:	80070713          	addi	a4,a4,-2048
    114c:	00e8a223          	sw	a4,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1150:	00be0e33          	add	t3,t3,a1
    1154:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1158:	002e1e13          	slli	t3,t3,0x2
    115c:	002e5e13          	srli	t3,t3,0x2
    1160:	006e6e33          	or	t3,t3,t1
    1164:	01c82223          	sw	t3,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1168:	00b70733          	add	a4,a4,a1
    116c:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1170:	01875713          	srli	a4,a4,0x18
    1174:	00777713          	andi	a4,a4,7
    1178:	00570713          	addi	a4,a4,5
    117c:	00e52223          	sw	a4,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1180:	00be0733          	add	a4,t3,a1
    1184:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1188:	01475713          	srli	a4,a4,0x14
    118c:	80070713          	addi	a4,a4,-2048
    1190:	00e8a423          	sw	a4,8(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1194:	00be0e33          	add	t3,t3,a1
    1198:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    119c:	002e1e13          	slli	t3,t3,0x2
    11a0:	002e5e13          	srli	t3,t3,0x2
    11a4:	006e6e33          	or	t3,t3,t1
    11a8:	01c82423          	sw	t3,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11ac:	00b70733          	add	a4,a4,a1
    11b0:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    11b4:	01875713          	srli	a4,a4,0x18
    11b8:	00777713          	andi	a4,a4,7
    11bc:	00570713          	addi	a4,a4,5
    11c0:	00e52423          	sw	a4,8(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11c4:	00be0733          	add	a4,t3,a1
    11c8:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    11cc:	01475713          	srli	a4,a4,0x14
    11d0:	80070713          	addi	a4,a4,-2048
    11d4:	00e8a623          	sw	a4,12(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11d8:	00be0e33          	add	t3,t3,a1
    11dc:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    11e0:	002e1e13          	slli	t3,t3,0x2
    11e4:	002e5e13          	srli	t3,t3,0x2
    11e8:	006e6e33          	or	t3,t3,t1
    11ec:	01c82623          	sw	t3,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11f0:	00b70733          	add	a4,a4,a1
    11f4:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    11f8:	01875713          	srli	a4,a4,0x18
    11fc:	00777713          	andi	a4,a4,7
    1200:	00570713          	addi	a4,a4,5
    1204:	00e52623          	sw	a4,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1208:	00be0733          	add	a4,t3,a1
    120c:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1210:	01475713          	srli	a4,a4,0x14
    1214:	80070713          	addi	a4,a4,-2048
    1218:	00e8a823          	sw	a4,16(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    121c:	00be0e33          	add	t3,t3,a1
    1220:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1224:	002e1e13          	slli	t3,t3,0x2
    1228:	002e5e13          	srli	t3,t3,0x2
    122c:	006e6e33          	or	t3,t3,t1
    1230:	01c82823          	sw	t3,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1234:	00b70733          	add	a4,a4,a1
    1238:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    123c:	01875713          	srli	a4,a4,0x18
    1240:	00777713          	andi	a4,a4,7
    1244:	00570713          	addi	a4,a4,5
    1248:	00e52823          	sw	a4,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    124c:	00be0733          	add	a4,t3,a1
    1250:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1254:	01475713          	srli	a4,a4,0x14
    1258:	80070713          	addi	a4,a4,-2048
    125c:	00e8aa23          	sw	a4,20(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1260:	00be0e33          	add	t3,t3,a1
    1264:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1268:	002e1e13          	slli	t3,t3,0x2
    126c:	002e5e13          	srli	t3,t3,0x2
    1270:	006e6e33          	or	t3,t3,t1
    1274:	01c82a23          	sw	t3,20(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1278:	00b70733          	add	a4,a4,a1
    127c:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1280:	01875713          	srli	a4,a4,0x18
    1284:	00777713          	andi	a4,a4,7
    1288:	00570713          	addi	a4,a4,5
    128c:	00e52a23          	sw	a4,20(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1290:	00be0733          	add	a4,t3,a1
    1294:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1298:	01475713          	srli	a4,a4,0x14
    129c:	80070713          	addi	a4,a4,-2048
    12a0:	00e8ac23          	sw	a4,24(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12a4:	00be0e33          	add	t3,t3,a1
    12a8:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    12ac:	002e1e13          	slli	t3,t3,0x2
    12b0:	002e5e13          	srli	t3,t3,0x2
    12b4:	006e6e33          	or	t3,t3,t1
    12b8:	01c82c23          	sw	t3,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12bc:	00b70733          	add	a4,a4,a1
    12c0:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    12c4:	01875713          	srli	a4,a4,0x18
    12c8:	00777713          	andi	a4,a4,7
    12cc:	00570713          	addi	a4,a4,5
    12d0:	00e52c23          	sw	a4,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12d4:	00be0733          	add	a4,t3,a1
    12d8:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    12dc:	01475713          	srli	a4,a4,0x14
    12e0:	80070713          	addi	a4,a4,-2048
    12e4:	00e8ae23          	sw	a4,28(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12e8:	00be0e33          	add	t3,t3,a1
    12ec:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    12f0:	002e1e13          	slli	t3,t3,0x2
    12f4:	002e5e13          	srli	t3,t3,0x2
    12f8:	006e6e33          	or	t3,t3,t1
    12fc:	01c82e23          	sw	t3,28(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1300:	00b70733          	add	a4,a4,a1
    1304:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1308:	01875713          	srli	a4,a4,0x18
    130c:	00777713          	andi	a4,a4,7
    1310:	00570713          	addi	a4,a4,5
    1314:	00e52e23          	sw	a4,28(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1318:	00be0733          	add	a4,t3,a1
    131c:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1320:	01475713          	srli	a4,a4,0x14
    1324:	80070713          	addi	a4,a4,-2048
    1328:	02e8a023          	sw	a4,32(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    132c:	00be0e33          	add	t3,t3,a1
    1330:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1334:	002e1e13          	slli	t3,t3,0x2
    1338:	002e5e13          	srli	t3,t3,0x2
    133c:	006e6e33          	or	t3,t3,t1
    1340:	03c82023          	sw	t3,32(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1344:	00b70733          	add	a4,a4,a1
    1348:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    134c:	01875713          	srli	a4,a4,0x18
    1350:	00777713          	andi	a4,a4,7
    1354:	00570713          	addi	a4,a4,5
    1358:	02e52023          	sw	a4,32(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    135c:	00be0733          	add	a4,t3,a1
    1360:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1364:	01475713          	srli	a4,a4,0x14
    1368:	80070713          	addi	a4,a4,-2048
    136c:	02e8a223          	sw	a4,36(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1370:	00be0e33          	add	t3,t3,a1
    1374:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1378:	002e1e13          	slli	t3,t3,0x2
    137c:	002e5e13          	srli	t3,t3,0x2
    1380:	006e6e33          	or	t3,t3,t1
    1384:	03c82223          	sw	t3,36(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1388:	00b70733          	add	a4,a4,a1
    138c:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1390:	01875713          	srli	a4,a4,0x18
    1394:	00777713          	andi	a4,a4,7
    1398:	00570713          	addi	a4,a4,5
    139c:	02e52223          	sw	a4,36(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13a0:	00be0733          	add	a4,t3,a1
    13a4:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    13a8:	01475713          	srli	a4,a4,0x14
    13ac:	80070713          	addi	a4,a4,-2048
    13b0:	02e8a423          	sw	a4,40(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13b4:	00be0e33          	add	t3,t3,a1
    13b8:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    13bc:	002e1e13          	slli	t3,t3,0x2
    13c0:	002e5e13          	srli	t3,t3,0x2
    13c4:	006e6e33          	or	t3,t3,t1
    13c8:	03c82423          	sw	t3,40(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13cc:	00b70733          	add	a4,a4,a1
    13d0:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    13d4:	01875713          	srli	a4,a4,0x18
    13d8:	00777713          	andi	a4,a4,7
    13dc:	00570713          	addi	a4,a4,5
    13e0:	02e52423          	sw	a4,40(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13e4:	00be0733          	add	a4,t3,a1
    13e8:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    13ec:	01475713          	srli	a4,a4,0x14
    13f0:	80070713          	addi	a4,a4,-2048
    13f4:	02e8a623          	sw	a4,44(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13f8:	00be0e33          	add	t3,t3,a1
    13fc:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1400:	002e1e13          	slli	t3,t3,0x2
    1404:	002e5e13          	srli	t3,t3,0x2
    1408:	006e6e33          	or	t3,t3,t1
    140c:	03c82623          	sw	t3,44(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1410:	00b70733          	add	a4,a4,a1
    1414:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1418:	01875713          	srli	a4,a4,0x18
    141c:	00777713          	andi	a4,a4,7
    1420:	00570713          	addi	a4,a4,5
    1424:	02e52623          	sw	a4,44(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1428:	00be0733          	add	a4,t3,a1
    142c:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1430:	01475713          	srli	a4,a4,0x14
    1434:	80070713          	addi	a4,a4,-2048
    1438:	02e8a823          	sw	a4,48(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    143c:	00be0e33          	add	t3,t3,a1
    1440:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1444:	002e1e13          	slli	t3,t3,0x2
    1448:	002e5e13          	srli	t3,t3,0x2
    144c:	006e6e33          	or	t3,t3,t1
    1450:	03c82823          	sw	t3,48(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1454:	00b70733          	add	a4,a4,a1
    1458:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    145c:	01875713          	srli	a4,a4,0x18
    1460:	00777713          	andi	a4,a4,7
    1464:	00570713          	addi	a4,a4,5
    1468:	02e52823          	sw	a4,48(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    146c:	00be0733          	add	a4,t3,a1
    1470:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1474:	01475713          	srli	a4,a4,0x14
    1478:	80070713          	addi	a4,a4,-2048
    147c:	02e8aa23          	sw	a4,52(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1480:	00be0e33          	add	t3,t3,a1
    1484:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1488:	002e1e13          	slli	t3,t3,0x2
    148c:	002e5e13          	srli	t3,t3,0x2
    1490:	006e6e33          	or	t3,t3,t1
    1494:	03c82a23          	sw	t3,52(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1498:	00b70733          	add	a4,a4,a1
    149c:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    14a0:	01875713          	srli	a4,a4,0x18
    14a4:	00777713          	andi	a4,a4,7
    14a8:	00570713          	addi	a4,a4,5
    14ac:	02e52a23          	sw	a4,52(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14b0:	00be0733          	add	a4,t3,a1
    14b4:	02d70e33          	mul	t3,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    14b8:	01475713          	srli	a4,a4,0x14
    14bc:	80070713          	addi	a4,a4,-2048
    14c0:	02e8ac23          	sw	a4,56(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14c4:	00be0e33          	add	t3,t3,a1
    14c8:	02de0733          	mul	a4,t3,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    14cc:	002e1e13          	slli	t3,t3,0x2
    14d0:	002e5e13          	srli	t3,t3,0x2
    14d4:	006e6e33          	or	t3,t3,t1
    14d8:	03c82c23          	sw	t3,56(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14dc:	00b70733          	add	a4,a4,a1
    14e0:	02d70e33          	mul	t3,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    14e4:	01875713          	srli	a4,a4,0x18
    14e8:	00777713          	andi	a4,a4,7
    14ec:	00570713          	addi	a4,a4,5
    14f0:	02e52c23          	sw	a4,56(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14f4:	00be0e33          	add	t3,t3,a1
    14f8:	02de0733          	mul	a4,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    14fc:	014e5e13          	srli	t3,t3,0x14
    1500:	800e0e13          	addi	t3,t3,-2048
    1504:	03c8ae23          	sw	t3,60(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1508:	00b708b3          	add	a7,a4,a1
    150c:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1510:	00289893          	slli	a7,a7,0x2
    1514:	0028d893          	srli	a7,a7,0x2
    1518:	0068e8b3          	or	a7,a7,t1
    151c:	03182e23          	sw	a7,60(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1520:	00b70733          	add	a4,a4,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1524:	01875713          	srli	a4,a4,0x18
    1528:	00777713          	andi	a4,a4,7
    152c:	00570713          	addi	a4,a4,5
    1530:	02e52e23          	sw	a4,60(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1534:	b00024f3          	csrr	s1,mcycle
    fill_qparams(c_out, &state);
    const uint32_t t0 = cycle();
    conv1d_mac(buf_a, weights, acc_buf, len_in, len_out, c_in, c_out, stride);
    1538:	08100513          	li	a0,129
    153c:	00078593          	mv	a1,a5
    1540:	00f12c23          	sw	a5,24(sp)
    1544:	96cff0ef          	jal	6b0 <conv1d_mac.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1548:	b0002973          	csrr	s2,mcycle
    const uint32_t t1 = cycle();
    requantize_i32(acc_buf, buf_out, len_out, c_out, clamp_min);
    154c:	01c12583          	lw	a1,28(sp)
    1550:	08100513          	li	a0,129
    1554:	995ff0ef          	jal	ee8 <requantize_i32.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1558:	b0002873          	csrr	a6,mcycle
    const uint32_t t2 = cycle();
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    155c:	800056b7          	lui	a3,0x80005
    1560:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1564:	01812783          	lw	a5,24(sp)
    1568:	01168513          	addi	a0,a3,17
    uint32_t hash = UINT32_C(2166136261);
    156c:	811ca737          	lui	a4,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1570:	010005b7          	lui	a1,0x1000
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1574:	409904b3          	sub	s1,s2,s1
    1578:	41280833          	sub	a6,a6,s2
    for (uint32_t i = 0; i < count; ++i)
    157c:	7ff50513          	addi	a0,a0,2047
    uint32_t hash = UINT32_C(2166136261);
    1580:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1584:	19358593          	addi	a1,a1,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1588:	0006c603          	lbu	a2,0(a3)
    for (uint32_t i = 0; i < count; ++i)
    158c:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1590:	00e64733          	xor	a4,a2,a4
    1594:	02b70733          	mul	a4,a4,a1
    for (uint32_t i = 0; i < count; ++i)
    1598:	fea698e3          	bne	a3,a0,1588 <bench_conv.constprop.0+0x568>
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    159c:	00e12423          	sw	a4,8(sp)
    15a0:	000035b7          	lui	a1,0x3
    15a4:	08100713          	li	a4,129
    15a8:	01012223          	sw	a6,4(sp)
    15ac:	00912023          	sw	s1,0(sp)
    15b0:	00040613          	mv	a2,s0
    15b4:	00070693          	mv	a3,a4
    15b8:	94c58593          	addi	a1,a1,-1716 # 294c <__fini_array_end>
    15bc:	00100893          	li	a7,1
    15c0:	01000813          	li	a6,16
    15c4:	fff50537          	lui	a0,0xfff50
    15c8:	2bc010ef          	jal	2884 <neorv32_uart_printf>
        id, len_in, len_out, c_in, c_out, stride, t1 - t0, t2 - t1, fnv1a(buf_out, len_out * c_out));
}
    15cc:	02c12083          	lw	ra,44(sp)
    15d0:	02812403          	lw	s0,40(sp)
    15d4:	02412483          	lw	s1,36(sp)
    15d8:	02012903          	lw	s2,32(sp)
    15dc:	03010113          	addi	sp,sp,48
    15e0:	00008067          	ret

000015e4 <main>:
    const uint32_t t1 = cycle();
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
}
#endif

int main(void) {
    15e4:	fe010113          	addi	sp,sp,-32
    15e8:	00112e23          	sw	ra,28(sp)
    15ec:	00812c23          	sw	s0,24(sp)
    15f0:	00912a23          	sw	s1,20(sp)
#ifndef AFIB_HOST_CHECK
    neorv32_rte_setup();
    15f4:	551000ef          	jal	2344 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    15f8:	000055b7          	lui	a1,0x5
    15fc:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x1c40>
    1600:	00000613          	li	a2,0
    1604:	fff50537          	lui	a0,0xfff50
    1608:	5f1000ef          	jal	23f8 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    160c:	00100793          	li	a5,1
    1610:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
    1614:	80006737          	lui	a4,0x80006
    1618:	0d470713          	addi	a4,a4,212 # 800060d4 <buf_a>
    uint32_t state = UINT32_C(0x6432a567) + id;
    161c:	6432a7b7          	lui	a5,0x6432a
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1620:	001965b7          	lui	a1,0x196
    1624:	3c6ef637          	lui	a2,0x3c6ef
    1628:	40870513          	addi	a0,a4,1032
    uint32_t state = UINT32_C(0x6432a567) + id;
    162c:	57178793          	addi	a5,a5,1393 # 6432a571 <__neorv32_ram_size+0x6431a571>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1630:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1634:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1638:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    163c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1640:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1644:	0187d693          	srli	a3,a5,0x18
    1648:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    164c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1650:	fee514e3          	bne	a0,a4,1638 <main+0x54>
    1654:	800006b7          	lui	a3,0x80000
    1658:	0c068693          	addi	a3,a3,192 # 800000c0 <weights>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    165c:	00196737          	lui	a4,0x196
    1660:	3c6ef637          	lui	a2,0x3c6ef
    1664:	40068513          	addi	a0,a3,1024
    1668:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18660d>
    166c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1670:	02e787b3          	mul	a5,a5,a4
    for (uint32_t i = 0; i < count; ++i)
    1674:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1678:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    167c:	0187d593          	srli	a1,a5,0x18
    1680:	f8058593          	addi	a1,a1,-128
        dst[i] = lcg_i8(state);
    1684:	feb68fa3          	sb	a1,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
    1688:	fea694e3          	bne	a3,a0,1670 <main+0x8c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    168c:	02e787b3          	mul	a5,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1690:	88018813          	addi	a6,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1694:	400008b7          	lui	a7,0x40000
    1698:	800005b7          	lui	a1,0x80000
    169c:	04058593          	addi	a1,a1,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    16a0:	800006b7          	lui	a3,0x80000
    16a4:	00068693          	mv	a3,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16a8:	00c787b3          	add	a5,a5,a2
    16ac:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    16b0:	0147d793          	srli	a5,a5,0x14
    16b4:	80078793          	addi	a5,a5,-2048
    16b8:	00f82023          	sw	a5,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16bc:	00c50533          	add	a0,a0,a2
    16c0:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    16c4:	00251513          	slli	a0,a0,0x2
    16c8:	00255513          	srli	a0,a0,0x2
    16cc:	01156533          	or	a0,a0,a7
    16d0:	00a5a023          	sw	a0,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16d4:	00c787b3          	add	a5,a5,a2
    16d8:	02e78533          	mul	a0,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    16dc:	0187d793          	srli	a5,a5,0x18
    16e0:	0077f793          	andi	a5,a5,7
    16e4:	00578793          	addi	a5,a5,5
    16e8:	00f6a023          	sw	a5,0(a3) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16ec:	00c507b3          	add	a5,a0,a2
    16f0:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    16f4:	0147d793          	srli	a5,a5,0x14
    16f8:	80078793          	addi	a5,a5,-2048
    16fc:	00f82223          	sw	a5,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1700:	00c50533          	add	a0,a0,a2
    1704:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1708:	00251513          	slli	a0,a0,0x2
    170c:	00255513          	srli	a0,a0,0x2
    1710:	01156533          	or	a0,a0,a7
    1714:	00a5a223          	sw	a0,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1718:	00c787b3          	add	a5,a5,a2
    171c:	02e78533          	mul	a0,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1720:	0187d793          	srli	a5,a5,0x18
    1724:	0077f793          	andi	a5,a5,7
    1728:	00578793          	addi	a5,a5,5
    172c:	00f6a223          	sw	a5,4(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1730:	00c507b3          	add	a5,a0,a2
    1734:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1738:	0147d793          	srli	a5,a5,0x14
    173c:	80078793          	addi	a5,a5,-2048
    1740:	00f82423          	sw	a5,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1744:	00c50533          	add	a0,a0,a2
    1748:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    174c:	00251513          	slli	a0,a0,0x2
    1750:	00255513          	srli	a0,a0,0x2
    1754:	01156533          	or	a0,a0,a7
    1758:	00a5a423          	sw	a0,8(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    175c:	00c787b3          	add	a5,a5,a2
    1760:	02e78533          	mul	a0,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1764:	0187d793          	srli	a5,a5,0x18
    1768:	0077f793          	andi	a5,a5,7
    176c:	00578793          	addi	a5,a5,5
    1770:	00f6a423          	sw	a5,8(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1774:	00c507b3          	add	a5,a0,a2
    1778:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    177c:	0147d793          	srli	a5,a5,0x14
    1780:	80078793          	addi	a5,a5,-2048
    1784:	00f82623          	sw	a5,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1788:	00c50533          	add	a0,a0,a2
    178c:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1790:	00251513          	slli	a0,a0,0x2
    1794:	00255513          	srli	a0,a0,0x2
    1798:	01156533          	or	a0,a0,a7
    179c:	00a5a623          	sw	a0,12(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17a0:	00c787b3          	add	a5,a5,a2
    17a4:	02e78533          	mul	a0,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    17a8:	0187d793          	srli	a5,a5,0x18
    17ac:	0077f793          	andi	a5,a5,7
    17b0:	00578793          	addi	a5,a5,5
    17b4:	00f6a623          	sw	a5,12(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17b8:	00c507b3          	add	a5,a0,a2
    17bc:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    17c0:	0147d793          	srli	a5,a5,0x14
    17c4:	80078793          	addi	a5,a5,-2048
    17c8:	00f82823          	sw	a5,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17cc:	00c50533          	add	a0,a0,a2
    17d0:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    17d4:	00251513          	slli	a0,a0,0x2
    17d8:	00255513          	srli	a0,a0,0x2
    17dc:	01156533          	or	a0,a0,a7
    17e0:	00a5a823          	sw	a0,16(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17e4:	00c787b3          	add	a5,a5,a2
    17e8:	02e78533          	mul	a0,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    17ec:	0187d793          	srli	a5,a5,0x18
    17f0:	0077f793          	andi	a5,a5,7
    17f4:	00578793          	addi	a5,a5,5
    17f8:	00f6a823          	sw	a5,16(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17fc:	00c507b3          	add	a5,a0,a2
    1800:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1804:	0147d793          	srli	a5,a5,0x14
    1808:	80078793          	addi	a5,a5,-2048
    180c:	00f82a23          	sw	a5,20(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1810:	00c50533          	add	a0,a0,a2
    1814:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1818:	00251513          	slli	a0,a0,0x2
    181c:	00255513          	srli	a0,a0,0x2
    1820:	01156533          	or	a0,a0,a7
    1824:	00a5aa23          	sw	a0,20(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1828:	00c787b3          	add	a5,a5,a2
    182c:	02e78533          	mul	a0,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1830:	0187d793          	srli	a5,a5,0x18
    1834:	0077f793          	andi	a5,a5,7
    1838:	00578793          	addi	a5,a5,5
    183c:	00f6aa23          	sw	a5,20(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1840:	00c507b3          	add	a5,a0,a2
    1844:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1848:	0147d793          	srli	a5,a5,0x14
    184c:	80078793          	addi	a5,a5,-2048
    1850:	00f82c23          	sw	a5,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1854:	00c50533          	add	a0,a0,a2
    1858:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    185c:	00251513          	slli	a0,a0,0x2
    1860:	00255513          	srli	a0,a0,0x2
    1864:	01156533          	or	a0,a0,a7
    1868:	00a5ac23          	sw	a0,24(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    186c:	00c787b3          	add	a5,a5,a2
    1870:	02e78533          	mul	a0,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1874:	0187d793          	srli	a5,a5,0x18
    1878:	0077f793          	andi	a5,a5,7
    187c:	00578793          	addi	a5,a5,5
    1880:	00f6ac23          	sw	a5,24(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1884:	00c507b3          	add	a5,a0,a2
    1888:	02e78533          	mul	a0,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    188c:	0147d793          	srli	a5,a5,0x14
    1890:	80078793          	addi	a5,a5,-2048
    1894:	00f82e23          	sw	a5,28(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1898:	00c50533          	add	a0,a0,a2
    189c:	02e507b3          	mul	a5,a0,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    18a0:	00251513          	slli	a0,a0,0x2
    18a4:	00255513          	srli	a0,a0,0x2
    18a8:	01156533          	or	a0,a0,a7
    18ac:	00a5ae23          	sw	a0,28(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18b0:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    18b4:	0187d793          	srli	a5,a5,0x18
    18b8:	0077f793          	andi	a5,a5,7
    18bc:	00578793          	addi	a5,a5,5
    18c0:	00f6ae23          	sw	a5,28(a3)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    18c4:	b0002473          	csrr	s0,mcycle
    conv1d_mac(buf_a, weights, acc_buf, len_in, len_out, c_in, c_out, stride);
    18c8:	08100513          	li	a0,129
    18cc:	b2cff0ef          	jal	bf8 <conv1d_mac.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    18d0:	b00024f3          	csrr	s1,mcycle
    requantize_i32(acc_buf, buf_out, len_out, c_out, clamp_min);
    18d4:	08100513          	li	a0,129
    18d8:	8e9fe0ef          	jal	1c0 <requantize_i32.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    18dc:	b0002573          	csrr	a0,mcycle
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    18e0:	80005737          	lui	a4,0x80005
    18e4:	0d070713          	addi	a4,a4,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
    18e8:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    18ec:	01000637          	lui	a2,0x1000
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    18f0:	40848433          	sub	s0,s1,s0
    18f4:	40950533          	sub	a0,a0,s1
    for (uint32_t i = 0; i < count; ++i)
    18f8:	40870593          	addi	a1,a4,1032
    uint32_t hash = UINT32_C(2166136261);
    18fc:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1900:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1904:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    1908:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    190c:	00f6c7b3          	xor	a5,a3,a5
    1910:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1914:	fee598e3          	bne	a1,a4,1904 <main+0x320>
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1918:	00800813          	li	a6,8
    191c:	08100713          	li	a4,129
    1920:	000035b7          	lui	a1,0x3
    1924:	00070693          	mv	a3,a4
    1928:	00100893          	li	a7,1
    192c:	00f12423          	sw	a5,8(sp)
    1930:	00a12223          	sw	a0,4(sp)
    1934:	00080793          	mv	a5,a6
    1938:	00812023          	sw	s0,0(sp)
    193c:	94c58593          	addi	a1,a1,-1716 # 294c <__fini_array_end>
    1940:	00a00613          	li	a2,10
    1944:	fff50537          	lui	a0,0xfff50
    1948:	73d000ef          	jal	2884 <neorv32_uart_printf>
    bench_conv(7, 257, 4, 4, 1, 0);
    bench_conv(8, 257, 4, 8, 1, 0);
    bench_conv(9, 257, 8, 8, 1, -128);
#elif AFIB_GROUP == 2
    bench_conv(10, 129, 8, 8, 1, 0);
    bench_conv(11, 129, 8, 16, 1, 0);
    194c:	00000613          	li	a2,0
    1950:	00800593          	li	a1,8
    1954:	00b00513          	li	a0,11
    1958:	ec8ff0ef          	jal	1020 <bench_conv.constprop.0>
    bench_conv(12, 129, 16, 16, 1, -128);
    195c:	f8000613          	li	a2,-128
    1960:	01000593          	li	a1,16
    1964:	00c00513          	li	a0,12
    1968:	eb8ff0ef          	jal	1020 <bench_conv.constprop.0>
#else
#error "Unsupported AFIB_GROUP"
#endif

    LOG("AFIB_DONE,%u\n", (uint32_t)AFIB_GROUP);
    196c:	000035b7          	lui	a1,0x3
    1970:	97458593          	addi	a1,a1,-1676 # 2974 <__fini_array_end+0x28>
    1974:	00200613          	li	a2,2
    1978:	fff50537          	lui	a0,0xfff50
    197c:	709000ef          	jal	2884 <neorv32_uart_printf>
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    1980:	80000537          	lui	a0,0x80000
    1984:	0c8000ef          	jal	1a4c <neorv32_gpio_port_set>
#endif
    return 0;
}
    1988:	01c12083          	lw	ra,28(sp)
    198c:	01812403          	lw	s0,24(sp)
    1990:	01412483          	lw	s1,20(sp)
    1994:	00000513          	li	a0,0
    1998:	02010113          	addi	sp,sp,32
    199c:	00008067          	ret

000019a0 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    19a0:	000037b7          	lui	a5,0x3
    19a4:	98478793          	addi	a5,a5,-1660 # 2984 <__fini_array_end+0x38>
    19a8:	0047a683          	lw	a3,4(a5)
    19ac:	0087a703          	lw	a4,8(a5)
    19b0:	0007a803          	lw	a6,0(a5)
    19b4:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    19b8:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    19bc:	00d12823          	sw	a3,16(sp)
    19c0:	00e12a23          	sw	a4,20(sp)
    19c4:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    19c8:	00012e23          	sw	zero,28(sp)
    19cc:	02012023          	sw	zero,32(sp)
    19d0:	02012223          	sw	zero,36(sp)
    19d4:	02012423          	sw	zero,40(sp)
    19d8:	02012623          	sw	zero,44(sp)
    19dc:	02012823          	sw	zero,48(sp)
    19e0:	02012a23          	sw	zero,52(sp)
    19e4:	02012c23          	sw	zero,56(sp)
    19e8:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    19ec:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    19f0:	ffe60693          	addi	a3,a2,-2
    19f4:	00e00793          	li	a5,14
    19f8:	03f10713          	addi	a4,sp,63
    19fc:	04d7e263          	bltu	a5,a3,1a40 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1a00:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1a04:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1a08:	00058693          	mv	a3,a1
    num /= base;
    1a0c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1a10:	00f107b3          	add	a5,sp,a5
    1a14:	00c7c783          	lbu	a5,12(a5)
    1a18:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1a1c:	fec6f2e3          	bgeu	a3,a2,1a00 <neorv32_aux_itoa+0x60>
    1a20:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1a24:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1a28:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1a2c:	00070663          	beqz	a4,1a38 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1a30:	00e50023          	sb	a4,0(a0) # 80000000 <q_shift>
      buffer++;
    1a34:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1a38:	04010713          	addi	a4,sp,64
    1a3c:	fef714e3          	bne	a4,a5,1a24 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1a40:	00050023          	sb	zero,0(a0)
}
    1a44:	04010113          	addi	sp,sp,64
    1a48:	00008067          	ret

00001a4c <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1a4c:	fffc07b7          	lui	a5,0xfffc0
    1a50:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffb0004>
}
    1a54:	00008067          	ret

00001a58 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1a58:	34011073          	csrw	mscratch,sp
    1a5c:	f8010113          	addi	sp,sp,-128
    1a60:	00112223          	sw	ra,4(sp)
    1a64:	340110f3          	csrrw	ra,mscratch,sp
    1a68:	00112423          	sw	ra,8(sp)
    1a6c:	00312623          	sw	gp,12(sp)
    1a70:	00412823          	sw	tp,16(sp)
    1a74:	00512a23          	sw	t0,20(sp)
    1a78:	00612c23          	sw	t1,24(sp)
    1a7c:	00712e23          	sw	t2,28(sp)
    1a80:	02812023          	sw	s0,32(sp)
    1a84:	02912223          	sw	s1,36(sp)
    1a88:	02a12423          	sw	a0,40(sp)
    1a8c:	02b12623          	sw	a1,44(sp)
    1a90:	02c12823          	sw	a2,48(sp)
    1a94:	02d12a23          	sw	a3,52(sp)
    1a98:	02e12c23          	sw	a4,56(sp)
    1a9c:	02f12e23          	sw	a5,60(sp)
    1aa0:	05012023          	sw	a6,64(sp)
    1aa4:	05112223          	sw	a7,68(sp)
    1aa8:	05212423          	sw	s2,72(sp)
    1aac:	05312623          	sw	s3,76(sp)
    1ab0:	05412823          	sw	s4,80(sp)
    1ab4:	05512a23          	sw	s5,84(sp)
    1ab8:	05612c23          	sw	s6,88(sp)
    1abc:	05712e23          	sw	s7,92(sp)
    1ac0:	07812023          	sw	s8,96(sp)
    1ac4:	07912223          	sw	s9,100(sp)
    1ac8:	07a12423          	sw	s10,104(sp)
    1acc:	07b12623          	sw	s11,108(sp)
    1ad0:	07c12823          	sw	t3,112(sp)
    1ad4:	07d12a23          	sw	t4,116(sp)
    1ad8:	07e12c23          	sw	t5,120(sp)
    1adc:	07f12e23          	sw	t6,124(sp)
    1ae0:	34202573          	csrr	a0,mcause
    1ae4:	01855593          	srli	a1,a0,0x18
    1ae8:	01f57613          	andi	a2,a0,31
    1aec:	00261613          	slli	a2,a2,0x2
    1af0:	00b60633          	add	a2,a2,a1
    1af4:	80005517          	auipc	a0,0x80005
    1af8:	5e450513          	addi	a0,a0,1508 # 800070d8 <__neorv32_rte_vector_lut>
    1afc:	00a60633          	add	a2,a2,a0
    1b00:	00062603          	lw	a2,0(a2)
    1b04:	000600e7          	jalr	a2
    1b08:	34202573          	csrr	a0,mcause
    1b0c:	00054c63          	bltz	a0,1b24 <__neorv32_rte_core+0xcc>
    1b10:	00100593          	li	a1,1
    1b14:	00b50863          	beq	a0,a1,1b24 <__neorv32_rte_core+0xcc>
    1b18:	341025f3          	csrr	a1,mepc
    1b1c:	00458513          	addi	a0,a1,4
    1b20:	34151073          	csrw	mepc,a0
    1b24:	00412083          	lw	ra,4(sp)
    1b28:	00c12183          	lw	gp,12(sp)
    1b2c:	01012203          	lw	tp,16(sp)
    1b30:	01412283          	lw	t0,20(sp)
    1b34:	01812303          	lw	t1,24(sp)
    1b38:	01c12383          	lw	t2,28(sp)
    1b3c:	02012403          	lw	s0,32(sp)
    1b40:	02412483          	lw	s1,36(sp)
    1b44:	02812503          	lw	a0,40(sp)
    1b48:	02c12583          	lw	a1,44(sp)
    1b4c:	03012603          	lw	a2,48(sp)
    1b50:	03412683          	lw	a3,52(sp)
    1b54:	03812703          	lw	a4,56(sp)
    1b58:	03c12783          	lw	a5,60(sp)
    1b5c:	04012803          	lw	a6,64(sp)
    1b60:	04412883          	lw	a7,68(sp)
    1b64:	04812903          	lw	s2,72(sp)
    1b68:	04c12983          	lw	s3,76(sp)
    1b6c:	05012a03          	lw	s4,80(sp)
    1b70:	05412a83          	lw	s5,84(sp)
    1b74:	05812b03          	lw	s6,88(sp)
    1b78:	05c12b83          	lw	s7,92(sp)
    1b7c:	06012c03          	lw	s8,96(sp)
    1b80:	06412c83          	lw	s9,100(sp)
    1b84:	06812d03          	lw	s10,104(sp)
    1b88:	06c12d83          	lw	s11,108(sp)
    1b8c:	07012e03          	lw	t3,112(sp)
    1b90:	07412e83          	lw	t4,116(sp)
    1b94:	07812f03          	lw	t5,120(sp)
    1b98:	07c12f83          	lw	t6,124(sp)
    1b9c:	00812103          	lw	sp,8(sp)
    1ba0:	30200073          	mret

00001ba4 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1ba4:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ba8:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1bac:	02112e23          	sw	ra,60(sp)
    1bb0:	02812c23          	sw	s0,56(sp)
    1bb4:	02912a23          	sw	s1,52(sp)
    1bb8:	03212823          	sw	s2,48(sp)
    1bbc:	03312623          	sw	s3,44(sp)
    1bc0:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bc4:	7f0000ef          	jal	23b4 <neorv32_uart_available>
    1bc8:	0c051463          	bnez	a0,1c90 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1bcc:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1bd0:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bd4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1bd8:	08078e63          	beqz	a5,1c74 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bdc:	7d8000ef          	jal	23b4 <neorv32_uart_available>
    1be0:	0c051263          	bnez	a0,1ca4 <__neorv32_rte_panic+0x100>
    1be4:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1be8:	00b7d713          	srli	a4,a5,0xb
    1bec:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bf0:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1bf4:	04070263          	beqz	a4,1c38 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bf8:	7bc000ef          	jal	23b4 <neorv32_uart_available>
    1bfc:	0a051e63          	bnez	a0,1cb8 <__neorv32_rte_panic+0x114>
    1c00:	34202973          	csrr	s2,mcause
  switch (cause) {
    1c04:	00b00793          	li	a5,11
    1c08:	0527fa63          	bgeu	a5,s2,1c5c <__neorv32_rte_panic+0xb8>
    1c0c:	800007b7          	lui	a5,0x80000
    1c10:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1c14:	00f907b3          	add	a5,s2,a5
    1c18:	01c00713          	li	a4,28
    1c1c:	0af76863          	bltu	a4,a5,1ccc <__neorv32_rte_panic+0x128>
    1c20:	00003737          	lui	a4,0x3
    1c24:	00279793          	slli	a5,a5,0x2
    1c28:	cc070713          	addi	a4,a4,-832 # 2cc0 <__fini_array_end+0x374>
    1c2c:	00e787b3          	add	a5,a5,a4
    1c30:	0007a783          	lw	a5,0(a5)
    1c34:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c38:	77c000ef          	jal	23b4 <neorv32_uart_available>
    1c3c:	fc0502e3          	beqz	a0,1c00 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c40:	000035b7          	lui	a1,0x3
    1c44:	9cc58593          	addi	a1,a1,-1588 # 29cc <__fini_array_end+0x80>
    1c48:	fff50537          	lui	a0,0xfff50
    1c4c:	045000ef          	jal	2490 <neorv32_uart_puts>
    1c50:	34202973          	csrr	s2,mcause
  switch (cause) {
    1c54:	00b00793          	li	a5,11
    1c58:	fb27eae3          	bltu	a5,s2,1c0c <__neorv32_rte_panic+0x68>
    1c5c:	00003737          	lui	a4,0x3
    1c60:	d3470713          	addi	a4,a4,-716 # 2d34 <__fini_array_end+0x3e8>
    1c64:	00291793          	slli	a5,s2,0x2
    1c68:	00e787b3          	add	a5,a5,a4
    1c6c:	0007a783          	lw	a5,0(a5)
    1c70:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c74:	740000ef          	jal	23b4 <neorv32_uart_available>
    1c78:	f60506e3          	beqz	a0,1be4 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c7c:	000035b7          	lui	a1,0x3
    1c80:	9c058593          	addi	a1,a1,-1600 # 29c0 <__fini_array_end+0x74>
    1c84:	fff50537          	lui	a0,0xfff50
    1c88:	009000ef          	jal	2490 <neorv32_uart_puts>
    1c8c:	f59ff06f          	j	1be4 <__neorv32_rte_panic+0x40>
    1c90:	000035b7          	lui	a1,0x3
    1c94:	99858593          	addi	a1,a1,-1640 # 2998 <__fini_array_end+0x4c>
    1c98:	fff50537          	lui	a0,0xfff50
    1c9c:	7f4000ef          	jal	2490 <neorv32_uart_puts>
    1ca0:	f2dff06f          	j	1bcc <__neorv32_rte_panic+0x28>
    1ca4:	000035b7          	lui	a1,0x3
    1ca8:	9b458593          	addi	a1,a1,-1612 # 29b4 <__fini_array_end+0x68>
    1cac:	fff50537          	lui	a0,0xfff50
    1cb0:	7e0000ef          	jal	2490 <neorv32_uart_puts>
    1cb4:	f31ff06f          	j	1be4 <__neorv32_rte_panic+0x40>
    1cb8:	000035b7          	lui	a1,0x3
    1cbc:	9c858593          	addi	a1,a1,-1592 # 29c8 <__fini_array_end+0x7c>
    1cc0:	fff50537          	lui	a0,0xfff50
    1cc4:	7cc000ef          	jal	2490 <neorv32_uart_puts>
    1cc8:	f39ff06f          	j	1c00 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ccc:	fff50537          	lui	a0,0xfff50
    1cd0:	6e4000ef          	jal	23b4 <neorv32_uart_available>
    1cd4:	62051a63          	bnez	a0,2308 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    1cd8:	00003437          	lui	s0,0x3
    1cdc:	cac40413          	addi	s0,s0,-852 # 2cac <__fini_array_end+0x360>
    1ce0:	00042583          	lw	a1,0(s0)
    1ce4:	00442603          	lw	a2,4(s0)
    1ce8:	00842683          	lw	a3,8(s0)
    1cec:	00c42703          	lw	a4,12(s0)
    1cf0:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cf4:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1cf8:	00b12623          	sw	a1,12(sp)
    1cfc:	00c12823          	sw	a2,16(sp)
    1d00:	00d12a23          	sw	a3,20(sp)
    1d04:	00e12c23          	sw	a4,24(sp)
    1d08:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d0c:	6a8000ef          	jal	23b4 <neorv32_uart_available>
    1d10:	50051a63          	bnez	a0,2224 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1d14:	00100993          	li	s3,1
    1d18:	0480006f          	j	1d60 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d1c:	fff50537          	lui	a0,0xfff50
    1d20:	00003437          	lui	s0,0x3
    1d24:	690000ef          	jal	23b4 <neorv32_uart_available>
    1d28:	cac40413          	addi	s0,s0,-852 # 2cac <__fini_array_end+0x360>
    1d2c:	fe0504e3          	beqz	a0,1d14 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d30:	000035b7          	lui	a1,0x3
    1d34:	a0058593          	addi	a1,a1,-1536 # 2a00 <__fini_array_end+0xb4>
    1d38:	fff50537          	lui	a0,0xfff50
    1d3c:	754000ef          	jal	2490 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1d40:	00100993          	li	s3,1
    1d44:	01c0006f          	j	1d60 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d48:	fff50537          	lui	a0,0xfff50
    1d4c:	668000ef          	jal	23b4 <neorv32_uart_available>
    1d50:	5e051063          	bnez	a0,2330 <__neorv32_rte_panic_halt+0x4a8>
    1d54:	00003437          	lui	s0,0x3
    1d58:	cac40413          	addi	s0,s0,-852 # 2cac <__fini_array_end+0x360>
  uint32_t fatal = 0;
    1d5c:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d60:	fff50537          	lui	a0,0xfff50
    1d64:	650000ef          	jal	23b4 <neorv32_uart_available>
    1d68:	56051263          	bnez	a0,22cc <__neorv32_rte_panic_halt+0x444>
    1d6c:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1d70:	00042583          	lw	a1,0(s0)
    1d74:	00442603          	lw	a2,4(s0)
    1d78:	00842683          	lw	a3,8(s0)
    1d7c:	00c42703          	lw	a4,12(s0)
    1d80:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d84:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1d88:	00b12623          	sw	a1,12(sp)
    1d8c:	00c12823          	sw	a2,16(sp)
    1d90:	00d12a23          	sw	a3,20(sp)
    1d94:	00e12c23          	sw	a4,24(sp)
    1d98:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d9c:	618000ef          	jal	23b4 <neorv32_uart_available>
    1da0:	4e051063          	bnez	a0,2280 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1da4:	fff50537          	lui	a0,0xfff50
    1da8:	60c000ef          	jal	23b4 <neorv32_uart_available>
    1dac:	4c051063          	bnez	a0,226c <__neorv32_rte_panic_halt+0x3e4>
    1db0:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1db4:	00042583          	lw	a1,0(s0)
    1db8:	00442603          	lw	a2,4(s0)
    1dbc:	00842683          	lw	a3,8(s0)
    1dc0:	00c42703          	lw	a4,12(s0)
    1dc4:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dc8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1dcc:	00b12623          	sw	a1,12(sp)
    1dd0:	00c12823          	sw	a2,16(sp)
    1dd4:	00d12a23          	sw	a3,20(sp)
    1dd8:	00e12c23          	sw	a4,24(sp)
    1ddc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1de0:	5d4000ef          	jal	23b4 <neorv32_uart_available>
    1de4:	02051c63          	bnez	a0,1e1c <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1de8:	06094c63          	bltz	s2,1e60 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1dec:	08099863          	bnez	s3,1e7c <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1df0:	fff50537          	lui	a0,0xfff50
    1df4:	5c0000ef          	jal	23b4 <neorv32_uart_available>
    1df8:	0a051263          	bnez	a0,1e9c <__neorv32_rte_panic_halt+0x14>
}
    1dfc:	03c12083          	lw	ra,60(sp)
    1e00:	03812403          	lw	s0,56(sp)
    1e04:	03412483          	lw	s1,52(sp)
    1e08:	03012903          	lw	s2,48(sp)
    1e0c:	02c12983          	lw	s3,44(sp)
    1e10:	02812a03          	lw	s4,40(sp)
    1e14:	04010113          	addi	sp,sp,64
    1e18:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1e1c:	03000593          	li	a1,48
    1e20:	fff50537          	lui	a0,0xfff50
    1e24:	658000ef          	jal	247c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1e28:	07800593          	li	a1,120
    1e2c:	fff50537          	lui	a0,0xfff50
    1e30:	64c000ef          	jal	247c <neorv32_uart_putc>
    1e34:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1e38:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e3c:	0084d7b3          	srl	a5,s1,s0
    1e40:	00f7f793          	andi	a5,a5,15
    1e44:	00f107b3          	add	a5,sp,a5
    1e48:	00c7c583          	lbu	a1,12(a5)
    1e4c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1e50:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e54:	628000ef          	jal	247c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e58:	ff4412e3          	bne	s0,s4,1e3c <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1e5c:	f80958e3          	bgez	s2,1dec <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e60:	fff50537          	lui	a0,0xfff50
    1e64:	550000ef          	jal	23b4 <neorv32_uart_available>
    1e68:	48051663          	bnez	a0,22f4 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1e6c:	00100793          	li	a5,1
    1e70:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1e74:	3047b073          	csrc	mie,a5
  if (fatal) {
    1e78:	f6098ce3          	beqz	s3,1df0 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e7c:	fff50537          	lui	a0,0xfff50
    1e80:	534000ef          	jal	23b4 <neorv32_uart_available>
    1e84:	44051e63          	bnez	a0,22e0 <__neorv32_rte_panic_halt+0x458>

00001e88 <__neorv32_rte_panic_halt>:
    asm volatile (
    1e88:	10500073          	wfi
    1e8c:	ffdff06f          	j	1e88 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e90:	fff50537          	lui	a0,0xfff50
    1e94:	520000ef          	jal	23b4 <neorv32_uart_available>
    1e98:	f60502e3          	beqz	a0,1dfc <__neorv32_rte_panic+0x258>
}
    1e9c:	03812403          	lw	s0,56(sp)
    1ea0:	03c12083          	lw	ra,60(sp)
    1ea4:	03412483          	lw	s1,52(sp)
    1ea8:	03012903          	lw	s2,48(sp)
    1eac:	02c12983          	lw	s3,44(sp)
    1eb0:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1eb4:	000035b7          	lui	a1,0x3
    1eb8:	c9058593          	addi	a1,a1,-880 # 2c90 <__fini_array_end+0x344>
    1ebc:	fff50537          	lui	a0,0xfff50
}
    1ec0:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1ec4:	5cc0006f          	j	2490 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ec8:	fff50537          	lui	a0,0xfff50
    1ecc:	4e8000ef          	jal	23b4 <neorv32_uart_available>
    1ed0:	44051663          	bnez	a0,231c <__neorv32_rte_panic_halt+0x494>
    1ed4:	00003437          	lui	s0,0x3
    1ed8:	cac40413          	addi	s0,s0,-852 # 2cac <__fini_array_end+0x360>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1edc:	00090993          	mv	s3,s2
    1ee0:	e81ff06f          	j	1d60 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ee4:	fff50537          	lui	a0,0xfff50
    1ee8:	4cc000ef          	jal	23b4 <neorv32_uart_available>
    1eec:	e60504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ef0:	000035b7          	lui	a1,0x3
    1ef4:	a6458593          	addi	a1,a1,-1436 # 2a64 <__fini_array_end+0x118>
    1ef8:	fff50537          	lui	a0,0xfff50
    1efc:	594000ef          	jal	2490 <neorv32_uart_puts>
    1f00:	e55ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f04:	fff50537          	lui	a0,0xfff50
    1f08:	4ac000ef          	jal	23b4 <neorv32_uart_available>
    1f0c:	e40504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f10:	000035b7          	lui	a1,0x3
    1f14:	a3858593          	addi	a1,a1,-1480 # 2a38 <__fini_array_end+0xec>
    1f18:	fff50537          	lui	a0,0xfff50
    1f1c:	574000ef          	jal	2490 <neorv32_uart_puts>
    1f20:	e35ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f24:	fff50537          	lui	a0,0xfff50
    1f28:	48c000ef          	jal	23b4 <neorv32_uart_available>
    1f2c:	e20504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f30:	000035b7          	lui	a1,0x3
    1f34:	a5058593          	addi	a1,a1,-1456 # 2a50 <__fini_array_end+0x104>
    1f38:	fff50537          	lui	a0,0xfff50
    1f3c:	554000ef          	jal	2490 <neorv32_uart_puts>
    1f40:	e15ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f44:	fff50537          	lui	a0,0xfff50
    1f48:	46c000ef          	jal	23b4 <neorv32_uart_available>
    1f4c:	e00504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f50:	000035b7          	lui	a1,0x3
    1f54:	a2058593          	addi	a1,a1,-1504 # 2a20 <__fini_array_end+0xd4>
    1f58:	fff50537          	lui	a0,0xfff50
    1f5c:	534000ef          	jal	2490 <neorv32_uart_puts>
    1f60:	df5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f64:	fff50537          	lui	a0,0xfff50
    1f68:	44c000ef          	jal	23b4 <neorv32_uart_available>
    1f6c:	de0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f70:	000035b7          	lui	a1,0x3
    1f74:	a9458593          	addi	a1,a1,-1388 # 2a94 <__fini_array_end+0x148>
    1f78:	fff50537          	lui	a0,0xfff50
    1f7c:	514000ef          	jal	2490 <neorv32_uart_puts>
    1f80:	dd5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f84:	fff50537          	lui	a0,0xfff50
    1f88:	42c000ef          	jal	23b4 <neorv32_uart_available>
    1f8c:	dc0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f90:	000035b7          	lui	a1,0x3
    1f94:	ab458593          	addi	a1,a1,-1356 # 2ab4 <__fini_array_end+0x168>
    1f98:	fff50537          	lui	a0,0xfff50
    1f9c:	4f4000ef          	jal	2490 <neorv32_uart_puts>
    1fa0:	db5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fa4:	fff50537          	lui	a0,0xfff50
    1fa8:	40c000ef          	jal	23b4 <neorv32_uart_available>
    1fac:	da0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fb0:	000035b7          	lui	a1,0x3
    1fb4:	a8058593          	addi	a1,a1,-1408 # 2a80 <__fini_array_end+0x134>
    1fb8:	fff50537          	lui	a0,0xfff50
    1fbc:	4d4000ef          	jal	2490 <neorv32_uart_puts>
    1fc0:	d95ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fc4:	fff50537          	lui	a0,0xfff50
    1fc8:	3ec000ef          	jal	23b4 <neorv32_uart_available>
    1fcc:	d80504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fd0:	000035b7          	lui	a1,0x3
    1fd4:	b0058593          	addi	a1,a1,-1280 # 2b00 <__fini_array_end+0x1b4>
    1fd8:	fff50537          	lui	a0,0xfff50
    1fdc:	4b4000ef          	jal	2490 <neorv32_uart_puts>
    1fe0:	d75ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fe4:	fff50537          	lui	a0,0xfff50
    1fe8:	3cc000ef          	jal	23b4 <neorv32_uart_available>
    1fec:	d60504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ff0:	000035b7          	lui	a1,0x3
    1ff4:	aec58593          	addi	a1,a1,-1300 # 2aec <__fini_array_end+0x1a0>
    1ff8:	fff50537          	lui	a0,0xfff50
    1ffc:	494000ef          	jal	2490 <neorv32_uart_puts>
    2000:	d55ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2004:	fff50537          	lui	a0,0xfff50
    2008:	3ac000ef          	jal	23b4 <neorv32_uart_available>
    200c:	d40504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2010:	000035b7          	lui	a1,0x3
    2014:	c1458593          	addi	a1,a1,-1004 # 2c14 <__fini_array_end+0x2c8>
    2018:	fff50537          	lui	a0,0xfff50
    201c:	474000ef          	jal	2490 <neorv32_uart_puts>
    2020:	d35ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2024:	fff50537          	lui	a0,0xfff50
    2028:	38c000ef          	jal	23b4 <neorv32_uart_available>
    202c:	d20504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2030:	000035b7          	lui	a1,0x3
    2034:	b3c58593          	addi	a1,a1,-1220 # 2b3c <__fini_array_end+0x1f0>
    2038:	fff50537          	lui	a0,0xfff50
    203c:	454000ef          	jal	2490 <neorv32_uart_puts>
    2040:	d15ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2044:	fff50537          	lui	a0,0xfff50
    2048:	36c000ef          	jal	23b4 <neorv32_uart_available>
    204c:	d00504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2050:	000035b7          	lui	a1,0x3
    2054:	c0458593          	addi	a1,a1,-1020 # 2c04 <__fini_array_end+0x2b8>
    2058:	fff50537          	lui	a0,0xfff50
    205c:	434000ef          	jal	2490 <neorv32_uart_puts>
    2060:	cf5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2064:	fff50537          	lui	a0,0xfff50
    2068:	34c000ef          	jal	23b4 <neorv32_uart_available>
    206c:	ce0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2070:	000035b7          	lui	a1,0x3
    2074:	b2c58593          	addi	a1,a1,-1236 # 2b2c <__fini_array_end+0x1e0>
    2078:	fff50537          	lui	a0,0xfff50
    207c:	414000ef          	jal	2490 <neorv32_uart_puts>
    2080:	cd5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2084:	fff50537          	lui	a0,0xfff50
    2088:	32c000ef          	jal	23b4 <neorv32_uart_available>
    208c:	cc0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2090:	000035b7          	lui	a1,0x3
    2094:	b1858593          	addi	a1,a1,-1256 # 2b18 <__fini_array_end+0x1cc>
    2098:	fff50537          	lui	a0,0xfff50
    209c:	3f4000ef          	jal	2490 <neorv32_uart_puts>
    20a0:	cb5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20a4:	fff50537          	lui	a0,0xfff50
    20a8:	30c000ef          	jal	23b4 <neorv32_uart_available>
    20ac:	ca0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    20b0:	000035b7          	lui	a1,0x3
    20b4:	bf058593          	addi	a1,a1,-1040 # 2bf0 <__fini_array_end+0x2a4>
    20b8:	fff50537          	lui	a0,0xfff50
    20bc:	3d4000ef          	jal	2490 <neorv32_uart_puts>
    20c0:	c95ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20c4:	fff50537          	lui	a0,0xfff50
    20c8:	2ec000ef          	jal	23b4 <neorv32_uart_available>
    20cc:	c80504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    20d0:	000035b7          	lui	a1,0x3
    20d4:	be058593          	addi	a1,a1,-1056 # 2be0 <__fini_array_end+0x294>
    20d8:	fff50537          	lui	a0,0xfff50
    20dc:	3b4000ef          	jal	2490 <neorv32_uart_puts>
    20e0:	c75ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20e4:	fff50537          	lui	a0,0xfff50
    20e8:	2cc000ef          	jal	23b4 <neorv32_uart_available>
    20ec:	c60504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    20f0:	000035b7          	lui	a1,0x3
    20f4:	bd058593          	addi	a1,a1,-1072 # 2bd0 <__fini_array_end+0x284>
    20f8:	fff50537          	lui	a0,0xfff50
    20fc:	394000ef          	jal	2490 <neorv32_uart_puts>
    2100:	c55ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2104:	fff50537          	lui	a0,0xfff50
    2108:	2ac000ef          	jal	23b4 <neorv32_uart_available>
    210c:	c40504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2110:	000035b7          	lui	a1,0x3
    2114:	bc058593          	addi	a1,a1,-1088 # 2bc0 <__fini_array_end+0x274>
    2118:	fff50537          	lui	a0,0xfff50
    211c:	374000ef          	jal	2490 <neorv32_uart_puts>
    2120:	c35ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2124:	fff50537          	lui	a0,0xfff50
    2128:	28c000ef          	jal	23b4 <neorv32_uart_available>
    212c:	c20504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2130:	000035b7          	lui	a1,0x3
    2134:	bb058593          	addi	a1,a1,-1104 # 2bb0 <__fini_array_end+0x264>
    2138:	fff50537          	lui	a0,0xfff50
    213c:	354000ef          	jal	2490 <neorv32_uart_puts>
    2140:	c15ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2144:	fff50537          	lui	a0,0xfff50
    2148:	26c000ef          	jal	23b4 <neorv32_uart_available>
    214c:	c00504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2150:	000035b7          	lui	a1,0x3
    2154:	ba058593          	addi	a1,a1,-1120 # 2ba0 <__fini_array_end+0x254>
    2158:	fff50537          	lui	a0,0xfff50
    215c:	334000ef          	jal	2490 <neorv32_uart_puts>
    2160:	bf5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2164:	fff50537          	lui	a0,0xfff50
    2168:	24c000ef          	jal	23b4 <neorv32_uart_available>
    216c:	be0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2170:	000035b7          	lui	a1,0x3
    2174:	b9058593          	addi	a1,a1,-1136 # 2b90 <__fini_array_end+0x244>
    2178:	fff50537          	lui	a0,0xfff50
    217c:	314000ef          	jal	2490 <neorv32_uart_puts>
    2180:	bd5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2184:	fff50537          	lui	a0,0xfff50
    2188:	22c000ef          	jal	23b4 <neorv32_uart_available>
    218c:	bc0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2190:	000035b7          	lui	a1,0x3
    2194:	b8058593          	addi	a1,a1,-1152 # 2b80 <__fini_array_end+0x234>
    2198:	fff50537          	lui	a0,0xfff50
    219c:	2f4000ef          	jal	2490 <neorv32_uart_puts>
    21a0:	bb5ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21a4:	fff50537          	lui	a0,0xfff50
    21a8:	20c000ef          	jal	23b4 <neorv32_uart_available>
    21ac:	ba0504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    21b0:	000035b7          	lui	a1,0x3
    21b4:	b6c58593          	addi	a1,a1,-1172 # 2b6c <__fini_array_end+0x220>
    21b8:	fff50537          	lui	a0,0xfff50
    21bc:	2d4000ef          	jal	2490 <neorv32_uart_puts>
    21c0:	b95ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21c4:	fff50537          	lui	a0,0xfff50
    21c8:	1ec000ef          	jal	23b4 <neorv32_uart_available>
    21cc:	b80504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    21d0:	000035b7          	lui	a1,0x3
    21d4:	b5c58593          	addi	a1,a1,-1188 # 2b5c <__fini_array_end+0x210>
    21d8:	fff50537          	lui	a0,0xfff50
    21dc:	2b4000ef          	jal	2490 <neorv32_uart_puts>
    21e0:	b75ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21e4:	fff50537          	lui	a0,0xfff50
    21e8:	1cc000ef          	jal	23b4 <neorv32_uart_available>
    21ec:	b60504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    21f0:	000035b7          	lui	a1,0x3
    21f4:	b4c58593          	addi	a1,a1,-1204 # 2b4c <__fini_array_end+0x200>
    21f8:	fff50537          	lui	a0,0xfff50
    21fc:	294000ef          	jal	2490 <neorv32_uart_puts>
    2200:	b55ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2204:	fff50537          	lui	a0,0xfff50
    2208:	1ac000ef          	jal	23b4 <neorv32_uart_available>
    220c:	b40504e3          	beqz	a0,1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2210:	000035b7          	lui	a1,0x3
    2214:	ad458593          	addi	a1,a1,-1324 # 2ad4 <__fini_array_end+0x188>
    2218:	fff50537          	lui	a0,0xfff50
    221c:	274000ef          	jal	2490 <neorv32_uart_puts>
    2220:	b35ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2224:	03000593          	li	a1,48
    2228:	fff50537          	lui	a0,0xfff50
    222c:	250000ef          	jal	247c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2230:	07800593          	li	a1,120
    2234:	fff50537          	lui	a0,0xfff50
    2238:	244000ef          	jal	247c <neorv32_uart_putc>
    223c:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    2240:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2244:	009957b3          	srl	a5,s2,s1
    2248:	00f7f793          	andi	a5,a5,15
    224c:	00f107b3          	add	a5,sp,a5
    2250:	00c7c583          	lbu	a1,12(a5)
    2254:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2258:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    225c:	220000ef          	jal	247c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2260:	ff3492e3          	bne	s1,s3,2244 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2264:	00100993          	li	s3,1
    2268:	af9ff06f          	j	1d60 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    226c:	000035b7          	lui	a1,0x3
    2270:	c4058593          	addi	a1,a1,-960 # 2c40 <__fini_array_end+0x2f4>
    2274:	fff50537          	lui	a0,0xfff50
    2278:	218000ef          	jal	2490 <neorv32_uart_puts>
    227c:	b35ff06f          	j	1db0 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2280:	03000593          	li	a1,48
    2284:	fff50537          	lui	a0,0xfff50
    2288:	03512223          	sw	s5,36(sp)
    228c:	1f0000ef          	jal	247c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2290:	07800593          	li	a1,120
    2294:	fff50537          	lui	a0,0xfff50
    2298:	1e4000ef          	jal	247c <neorv32_uart_putc>
    229c:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    22a0:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    22a4:	009a57b3          	srl	a5,s4,s1
    22a8:	00f7f793          	andi	a5,a5,15
    22ac:	00f107b3          	add	a5,sp,a5
    22b0:	00c7c583          	lbu	a1,12(a5)
    22b4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    22b8:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    22bc:	1c0000ef          	jal	247c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    22c0:	ff5492e3          	bne	s1,s5,22a4 <__neorv32_rte_panic_halt+0x41c>
    22c4:	02412a83          	lw	s5,36(sp)
    22c8:	addff06f          	j	1da4 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    22cc:	000035b7          	lui	a1,0x3
    22d0:	c3858593          	addi	a1,a1,-968 # 2c38 <__fini_array_end+0x2ec>
    22d4:	fff50537          	lui	a0,0xfff50
    22d8:	1b8000ef          	jal	2490 <neorv32_uart_puts>
    22dc:	a91ff06f          	j	1d6c <__neorv32_rte_panic+0x1c8>
    22e0:	000035b7          	lui	a1,0x3
    22e4:	c6058593          	addi	a1,a1,-928 # 2c60 <__fini_array_end+0x314>
    22e8:	fff50537          	lui	a0,0xfff50
    22ec:	1a4000ef          	jal	2490 <neorv32_uart_puts>
    22f0:	b99ff06f          	j	1e88 <__neorv32_rte_panic_halt>
    22f4:	000035b7          	lui	a1,0x3
    22f8:	c4858593          	addi	a1,a1,-952 # 2c48 <__fini_array_end+0x2fc>
    22fc:	fff50537          	lui	a0,0xfff50
    2300:	190000ef          	jal	2490 <neorv32_uart_puts>
    2304:	b69ff06f          	j	1e6c <__neorv32_rte_panic+0x2c8>
    2308:	000035b7          	lui	a1,0x3
    230c:	c2458593          	addi	a1,a1,-988 # 2c24 <__fini_array_end+0x2d8>
    2310:	fff50537          	lui	a0,0xfff50
    2314:	17c000ef          	jal	2490 <neorv32_uart_puts>
    2318:	9c1ff06f          	j	1cd8 <__neorv32_rte_panic+0x134>
    231c:	000035b7          	lui	a1,0x3
    2320:	9d058593          	addi	a1,a1,-1584 # 29d0 <__fini_array_end+0x84>
    2324:	fff50537          	lui	a0,0xfff50
    2328:	168000ef          	jal	2490 <neorv32_uart_puts>
    232c:	ba9ff06f          	j	1ed4 <__neorv32_rte_panic_halt+0x4c>
    2330:	000035b7          	lui	a1,0x3
    2334:	9ec58593          	addi	a1,a1,-1556 # 29ec <__fini_array_end+0xa0>
    2338:	fff50537          	lui	a0,0xfff50
    233c:	154000ef          	jal	2490 <neorv32_uart_puts>
    2340:	a15ff06f          	j	1d54 <__neorv32_rte_panic+0x1b0>

00002344 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2344:	000027b7          	lui	a5,0x2
    2348:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x21c>
    234c:	30079073          	csrw	mstatus,a5
    2350:	00000793          	li	a5,0
    2354:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2358:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    235c:	04079063          	bnez	a5,239c <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2360:	000025b7          	lui	a1,0x2
    2364:	80007637          	lui	a2,0x80007
    2368:	ba458593          	addi	a1,a1,-1116 # 1ba4 <__neorv32_rte_panic>
    236c:	0d860613          	addi	a2,a2,216 # 800070d8 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    2370:	00000713          	li	a4,0
    2374:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2378:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    237c:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2380:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2384:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2388:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    238c:	00f607b3          	add	a5,a2,a5
    2390:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    2394:	00170713          	addi	a4,a4,1
    2398:	fea710e3          	bne	a4,a0,2378 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    239c:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    23a0:	000027b7          	lui	a5,0x2
    23a4:	a5878793          	addi	a5,a5,-1448 # 1a58 <__neorv32_rte_core>
    23a8:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    23ac:	30579073          	csrw	mtvec,a5
}
    23b0:	00008067          	ret

000023b4 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    23b4:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    23b8:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    23bc:	02e50463          	beq	a0,a4,23e4 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    23c0:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    23c4:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    23c8:	00e78463          	beq	a5,a4,23d0 <neorv32_uart_available+0x1c>
  }
}
    23cc:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    23d0:	fffe07b7          	lui	a5,0xfffe0
    23d4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    23d8:	020007b7          	lui	a5,0x2000
    23dc:	00f57533          	and	a0,a0,a5
}
    23e0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    23e4:	fffe07b7          	lui	a5,0xfffe0
    23e8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    23ec:	000207b7          	lui	a5,0x20
    23f0:	00f57533          	and	a0,a0,a5
    23f4:	00008067          	ret

000023f8 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    23f8:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    23fc:	fffe07b7          	lui	a5,0xfffe0
    2400:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    2404:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    2408:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    240c:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    2410:	3ff00593          	li	a1,1023
    2414:	00f5ea63          	bltu	a1,a5,2428 <neorv32_uart_setup+0x30>
    2418:	0300006f          	j	2448 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    241c:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    2420:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2424:	00f5fe63          	bgeu	a1,a5,2440 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    2428:	ffe68713          	addi	a4,a3,-2
    242c:	ffd77713          	andi	a4,a4,-3
    2430:	fe0706e3          	beqz	a4,241c <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    2434:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    2438:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    243c:	fef5e6e3          	bltu	a1,a5,2428 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    2440:	00369693          	slli	a3,a3,0x3
    2444:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2448:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    244c:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2450:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2454:	3ff7f793          	andi	a5,a5,1023
    2458:	00d66633          	or	a2,a2,a3
    245c:	00679793          	slli	a5,a5,0x6
    2460:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2464:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2468:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    246c:	00d50463          	beq	a0,a3,2474 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2470:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    2474:	00e52023          	sw	a4,0(a0)
}
    2478:	00008067          	ret

0000247c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    247c:	00052783          	lw	a5,0(a0)
    2480:	00c79713          	slli	a4,a5,0xc
    2484:	fe075ce3          	bgez	a4,247c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2488:	00b52223          	sw	a1,4(a0)
}
    248c:	00008067          	ret

00002490 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2490:	0005c683          	lbu	a3,0(a1)
    2494:	02068863          	beqz	a3,24c4 <neorv32_uart_puts+0x34>
    2498:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    249c:	00d00813          	li	a6,13
    if (c == '\n') {
    24a0:	00a00593          	li	a1,10
    24a4:	02b68263          	beq	a3,a1,24c8 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24a8:	00052783          	lw	a5,0(a0)
    24ac:	00c79713          	slli	a4,a5,0xc
    24b0:	fe075ce3          	bgez	a4,24a8 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24b4:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    24b8:	00064683          	lbu	a3,0(a2)
    24bc:	00160613          	addi	a2,a2,1
    24c0:	fe0692e3          	bnez	a3,24a4 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    24c4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24c8:	00052783          	lw	a5,0(a0)
    24cc:	00c79713          	slli	a4,a5,0xc
    24d0:	fe075ce3          	bgez	a4,24c8 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24d4:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24d8:	fd1ff06f          	j	24a8 <neorv32_uart_puts+0x18>

000024dc <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    24dc:	fa010113          	addi	sp,sp,-96
    24e0:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    24e4:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    24e8:	00012e23          	sw	zero,28(sp)
    24ec:	02012023          	sw	zero,32(sp)
    24f0:	02012223          	sw	zero,36(sp)
    24f4:	02012423          	sw	zero,40(sp)
    24f8:	02012623          	sw	zero,44(sp)
    24fc:	02012823          	sw	zero,48(sp)
    2500:	02012a23          	sw	zero,52(sp)
    2504:	02012c23          	sw	zero,56(sp)
    2508:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    250c:	0a070e63          	beqz	a4,25c8 <neorv32_uart_vprintf+0xec>
    2510:	05212823          	sw	s2,80(sp)
    2514:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    2518:	00003937          	lui	s2,0x3
      switch (c) {
    251c:	000039b7          	lui	s3,0x3
    2520:	04812c23          	sw	s0,88(sp)
    2524:	04912a23          	sw	s1,84(sp)
    2528:	05412423          	sw	s4,72(sp)
    252c:	00060813          	mv	a6,a2
    2530:	05512223          	sw	s5,68(sp)
    2534:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    2538:	dbd90913          	addi	s2,s2,-579 # 2dbd <_ctype_+0x1>
      switch (c) {
    253c:	d6498993          	addi	s3,s3,-668 # 2d64 <__fini_array_end+0x418>
  while ((c = *format++)) {
    2540:	00158613          	addi	a2,a1,1
    if (c == '%') {
    2544:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    2548:	00a00a13          	li	s4,10
    if (c == '%') {
    254c:	0c971063          	bne	a4,s1,260c <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    2550:	0015c783          	lbu	a5,1(a1)
    2554:	00100693          	li	a3,1
    2558:	00258a93          	addi	s5,a1,2
    255c:	01278733          	add	a4,a5,s2
    2560:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2564:	00377713          	andi	a4,a4,3
    2568:	0cd70063          	beq	a4,a3,2628 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    256c:	02978063          	beq	a5,s1,258c <neorv32_uart_vprintf+0xb0>
    2570:	f9d78713          	addi	a4,a5,-99
    2574:	01500693          	li	a3,21
    2578:	04e6ee63          	bltu	a3,a4,25d4 <neorv32_uart_vprintf+0xf8>
    257c:	00271713          	slli	a4,a4,0x2
    2580:	01370733          	add	a4,a4,s3
    2584:	00072703          	lw	a4,0(a4)
    2588:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    258c:	00042783          	lw	a5,0(s0)
    2590:	00c79713          	slli	a4,a5,0xc
    2594:	fe075ce3          	bgez	a4,258c <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2598:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    259c:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25a0:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    25a4:	0005c703          	lbu	a4,0(a1)
    25a8:	00158613          	addi	a2,a1,1
    25ac:	fa0710e3          	bnez	a4,254c <neorv32_uart_vprintf+0x70>
    25b0:	05812403          	lw	s0,88(sp)
    25b4:	05412483          	lw	s1,84(sp)
    25b8:	05012903          	lw	s2,80(sp)
    25bc:	04c12983          	lw	s3,76(sp)
    25c0:	04812a03          	lw	s4,72(sp)
    25c4:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    25c8:	05c12083          	lw	ra,92(sp)
    25cc:	06010113          	addi	sp,sp,96
    25d0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25d4:	00042703          	lw	a4,0(s0)
    25d8:	00c71693          	slli	a3,a4,0xc
    25dc:	fe06dce3          	bgez	a3,25d4 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25e0:	02500713          	li	a4,37
    25e4:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25e8:	00042703          	lw	a4,0(s0)
    25ec:	00c71693          	slli	a3,a4,0xc
    25f0:	fe06dce3          	bgez	a3,25e8 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25f4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    25f8:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    25fc:	0005c703          	lbu	a4,0(a1)
    2600:	00158613          	addi	a2,a1,1
    2604:	fa0706e3          	beqz	a4,25b0 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    2608:	f49704e3          	beq	a4,s1,2550 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    260c:	25470263          	beq	a4,s4,2850 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2610:	00042783          	lw	a5,0(s0)
    2614:	00c79693          	slli	a3,a5,0xc
    2618:	fe06dce3          	bgez	a3,2610 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    261c:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2620:	00060593          	mv	a1,a2
    2624:	fd9ff06f          	j	25fc <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    2628:	02078793          	addi	a5,a5,32
      switch (c) {
    262c:	0ff7f793          	zext.b	a5,a5
    2630:	f3dff06f          	j	256c <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2634:	00082583          	lw	a1,0(a6)
    2638:	00480893          	addi	a7,a6,4
    263c:	01000613          	li	a2,16
    2640:	01c10513          	addi	a0,sp,28
    2644:	01112623          	sw	a7,12(sp)
    2648:	b58ff0ef          	jal	19a0 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    264c:	01c10513          	addi	a0,sp,28
    2650:	270000ef          	jal	28c0 <strlen>
          while (i--) { // add leading zeros
    2654:	00800793          	li	a5,8
    2658:	00c12883          	lw	a7,12(sp)
    265c:	02f50663          	beq	a0,a5,2688 <neorv32_uart_vprintf+0x1ac>
    2660:	00700693          	li	a3,7
    2664:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2668:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    266c:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2670:	00042783          	lw	a5,0(s0)
    2674:	00c79713          	slli	a4,a5,0xc
    2678:	fe075ce3          	bgez	a4,2670 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    267c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2680:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2684:	fec696e3          	bne	a3,a2,2670 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    2688:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    268c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2690:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2694:	f60684e3          	beqz	a3,25fc <neorv32_uart_vprintf+0x120>
    2698:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    269c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    26a0:	00d00513          	li	a0,13
    if (c == '\n') {
    26a4:	02b68663          	beq	a3,a1,26d0 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    26a8:	00042783          	lw	a5,0(s0)
    26ac:	00c79713          	slli	a4,a5,0xc
    26b0:	fe075ce3          	bgez	a4,26a8 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    26b4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    26b8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    26bc:	fff64683          	lbu	a3,-1(a2)
    26c0:	fe0692e3          	bnez	a3,26a4 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    26c4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    26c8:	000a8593          	mv	a1,s5
    26cc:	f31ff06f          	j	25fc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    26d0:	00042783          	lw	a5,0(s0)
    26d4:	00c79713          	slli	a4,a5,0xc
    26d8:	fe075ce3          	bgez	a4,26d0 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    26dc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    26e0:	fc9ff06f          	j	26a8 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    26e4:	00082583          	lw	a1,0(a6)
    26e8:	00480893          	addi	a7,a6,4
          if (n < 0) {
    26ec:	1605ce63          	bltz	a1,2868 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    26f0:	00a00613          	li	a2,10
    26f4:	01c10513          	addi	a0,sp,28
    26f8:	01112623          	sw	a7,12(sp)
    26fc:	aa4ff0ef          	jal	19a0 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    2700:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2704:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2708:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    270c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2710:	ee0686e3          	beqz	a3,25fc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2714:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2718:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    271c:	00d00513          	li	a0,13
    if (c == '\n') {
    2720:	02b68263          	beq	a3,a1,2744 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2724:	00042783          	lw	a5,0(s0)
    2728:	00c79713          	slli	a4,a5,0xc
    272c:	fe075ce3          	bgez	a4,2724 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    2730:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2734:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2738:	fff64683          	lbu	a3,-1(a2)
    273c:	f80684e3          	beqz	a3,26c4 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2740:	feb692e3          	bne	a3,a1,2724 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2744:	00042783          	lw	a5,0(s0)
    2748:	00c79713          	slli	a4,a5,0xc
    274c:	fe075ce3          	bgez	a4,2744 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2750:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2754:	fd1ff06f          	j	2724 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2758:	00082683          	lw	a3,0(a6)
    275c:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2760:	00042783          	lw	a5,0(s0)
    2764:	00c79713          	slli	a4,a5,0xc
    2768:	fe075ce3          	bgez	a4,2760 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    276c:	0ff6f793          	zext.b	a5,a3
    2770:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2774:	000a8593          	mv	a1,s5
          break;
    2778:	e85ff06f          	j	25fc <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    277c:	00082583          	lw	a1,0(a6)
    2780:	00480893          	addi	a7,a6,4
    2784:	00a00613          	li	a2,10
    2788:	01c10513          	addi	a0,sp,28
    278c:	01112623          	sw	a7,12(sp)
    2790:	a10ff0ef          	jal	19a0 <neorv32_aux_itoa>
    2794:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2798:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    279c:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    27a0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    27a4:	e4068ce3          	beqz	a3,25fc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    27a8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    27ac:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    27b0:	00d00513          	li	a0,13
    if (c == '\n') {
    27b4:	02b68263          	beq	a3,a1,27d8 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    27b8:	00042783          	lw	a5,0(s0)
    27bc:	00c79713          	slli	a4,a5,0xc
    27c0:	fe075ce3          	bgez	a4,27b8 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    27c4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    27c8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    27cc:	fff64683          	lbu	a3,-1(a2)
    27d0:	ee068ae3          	beqz	a3,26c4 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    27d4:	feb692e3          	bne	a3,a1,27b8 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    27d8:	00042783          	lw	a5,0(s0)
    27dc:	00c79713          	slli	a4,a5,0xc
    27e0:	fe075ce3          	bgez	a4,27d8 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    27e4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    27e8:	fd1ff06f          	j	27b8 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    27ec:	00082783          	lw	a5,0(a6)
    27f0:	00480513          	addi	a0,a6,4
    27f4:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    27f8:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    27fc:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2800:	de068ee3          	beqz	a3,25fc <neorv32_uart_vprintf+0x120>
    2804:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2808:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    280c:	00d00813          	li	a6,13
    if (c == '\n') {
    2810:	02b68663          	beq	a3,a1,283c <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2814:	00042783          	lw	a5,0(s0)
    2818:	00c79713          	slli	a4,a5,0xc
    281c:	fe075ce3          	bgez	a4,2814 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2820:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2824:	00064683          	lbu	a3,0(a2)
    2828:	00160613          	addi	a2,a2,1
    282c:	fe0692e3          	bnez	a3,2810 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2830:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2834:	000a8593          	mv	a1,s5
    2838:	dc5ff06f          	j	25fc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    283c:	00042783          	lw	a5,0(s0)
    2840:	00c79713          	slli	a4,a5,0xc
    2844:	fe075ce3          	bgez	a4,283c <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2848:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    284c:	fc9ff06f          	j	2814 <neorv32_uart_vprintf+0x338>
    2850:	00042783          	lw	a5,0(s0)
    2854:	00c79693          	slli	a3,a5,0xc
    2858:	fe06dce3          	bgez	a3,2850 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    285c:	00d00793          	li	a5,13
    2860:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2864:	dadff06f          	j	2610 <neorv32_uart_vprintf+0x134>
            n = -n;
    2868:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    286c:	00042783          	lw	a5,0(s0)
    2870:	00c79713          	slli	a4,a5,0xc
    2874:	fe075ce3          	bgez	a4,286c <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2878:	02d00793          	li	a5,45
    287c:	00f42223          	sw	a5,4(s0)
    2880:	e71ff06f          	j	26f0 <neorv32_uart_vprintf+0x214>

00002884 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2884:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2888:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    288c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2890:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2894:	00112e23          	sw	ra,28(sp)
    2898:	02d12623          	sw	a3,44(sp)
    289c:	02e12823          	sw	a4,48(sp)
    28a0:	02f12a23          	sw	a5,52(sp)
    28a4:	03012c23          	sw	a6,56(sp)
    28a8:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    28ac:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    28b0:	c2dff0ef          	jal	24dc <neorv32_uart_vprintf>
  va_end(args);
}
    28b4:	01c12083          	lw	ra,28(sp)
    28b8:	04010113          	addi	sp,sp,64
    28bc:	00008067          	ret

000028c0 <strlen>:
    28c0:	00357793          	andi	a5,a0,3
    28c4:	00050713          	mv	a4,a0
    28c8:	04079c63          	bnez	a5,2920 <strlen+0x60>
    28cc:	7f7f86b7          	lui	a3,0x7f7f8
    28d0:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    28d4:	fff00593          	li	a1,-1
    28d8:	00072603          	lw	a2,0(a4)
    28dc:	00470713          	addi	a4,a4,4
    28e0:	00d677b3          	and	a5,a2,a3
    28e4:	00d787b3          	add	a5,a5,a3
    28e8:	00c7e7b3          	or	a5,a5,a2
    28ec:	00d7e7b3          	or	a5,a5,a3
    28f0:	feb784e3          	beq	a5,a1,28d8 <strlen+0x18>
    28f4:	ffc74683          	lbu	a3,-4(a4)
    28f8:	40a707b3          	sub	a5,a4,a0
    28fc:	04068463          	beqz	a3,2944 <strlen+0x84>
    2900:	ffd74683          	lbu	a3,-3(a4)
    2904:	02068c63          	beqz	a3,293c <strlen+0x7c>
    2908:	ffe74503          	lbu	a0,-2(a4)
    290c:	00a03533          	snez	a0,a0
    2910:	00f50533          	add	a0,a0,a5
    2914:	ffe50513          	addi	a0,a0,-2
    2918:	00008067          	ret
    291c:	fa0688e3          	beqz	a3,28cc <strlen+0xc>
    2920:	00074783          	lbu	a5,0(a4)
    2924:	00170713          	addi	a4,a4,1
    2928:	00377693          	andi	a3,a4,3
    292c:	fe0798e3          	bnez	a5,291c <strlen+0x5c>
    2930:	40a70733          	sub	a4,a4,a0
    2934:	fff70513          	addi	a0,a4,-1
    2938:	00008067          	ret
    293c:	ffd78513          	addi	a0,a5,-3
    2940:	00008067          	ret
    2944:	ffc78513          	addi	a0,a5,-4
    2948:	00008067          	ret
