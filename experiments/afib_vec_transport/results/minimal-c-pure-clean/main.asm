
C:\Users\Fabia\AppData\Local\Temp\afib-vec-c_pure-38a0883fcf\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <main+0xb74>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	e8c38393          	addi	t2,t2,-372 # 2ec0 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <min_qparams.0>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <min_qparams.0>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <min_qparams.0>
      54:	80004597          	auipc	a1,0x80004
      58:	5b858593          	addi	a1,a1,1464 # 8000460c <__crt0_bss_end>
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
     124:	83440413          	addi	s0,s0,-1996 # 2954 <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	82c48493          	addi	s1,s1,-2004 # 2954 <__fini_array_end>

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
     148:	b4860613          	addi	a2,a2,-1208 # c8c <main>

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
     184:	7d440413          	addi	s0,s0,2004 # 2954 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	7cc48493          	addi	s1,s1,1996 # 2954 <__fini_array_end>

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

000001c0 <conv1d_sw.constprop.1>:
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
}

#ifndef AFIB_DDR2_CNN1
static __attribute__((noinline)) void conv1d_sw(
     1c0:	fb010113          	addi	sp,sp,-80
    const uint32_t shift = q_shift[ch];
     1c4:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
static __attribute__((noinline)) void conv1d_sw(
     1c8:	05312023          	sw	s3,64(sp)
     1cc:	03412e23          	sw	s4,60(sp)
    const uint32_t shift = q_shift[ch];
     1d0:	0047a983          	lw	s3,4(a5)
     1d4:	0007aa03          	lw	s4,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     1d8:	00100793          	li	a5,1
     1dc:	014792b3          	sll	t0,a5,s4
     1e0:	013797b3          	sll	a5,a5,s3
     1e4:	fff78e93          	addi	t4,a5,-1
            const int8_t *in_ptr = in + (uint32_t)(first_in + (int32_t)tap) * c_in;
            const int8_t *w_ptr = w + tap * c_in * c_out;
            for (uint32_t ic = 0; ic < c_in; ++ic) {
                const int32_t a = in_ptr[ic];
                for (uint32_t oc = 0; oc < c_out; ++oc)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     1e8:	800007b7          	lui	a5,0x80000
     1ec:	41978793          	addi	a5,a5,1049 # 80000419 <min_conv_w.1+0x5>
     1f0:	00f12023          	sw	a5,0(sp)
     1f4:	800007b7          	lui	a5,0x80000
     1f8:	41a78793          	addi	a5,a5,1050 # 8000041a <min_conv_w.1+0x6>
     1fc:	00f12223          	sw	a5,4(sp)
     200:	800007b7          	lui	a5,0x80000
     204:	41b78793          	addi	a5,a5,1051 # 8000041b <min_conv_w.1+0x7>
     208:	00f12423          	sw	a5,8(sp)
     20c:	800007b7          	lui	a5,0x80000
     210:	41c78793          	addi	a5,a5,1052 # 8000041c <min_conv_w.1+0x8>
     214:	00f12623          	sw	a5,12(sp)
     218:	800007b7          	lui	a5,0x80000
     21c:	41d78793          	addi	a5,a5,1053 # 8000041d <min_conv_w.1+0x9>
     220:	00f12823          	sw	a5,16(sp)
     224:	800007b7          	lui	a5,0x80000
     228:	41e78793          	addi	a5,a5,1054 # 8000041e <min_conv_w.1+0xa>
     22c:	00f12a23          	sw	a5,20(sp)
     230:	800007b7          	lui	a5,0x80000
    const int32_t corrected = raw + q_bias[ch];
     234:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     238:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     23c:	41f78793          	addi	a5,a5,1055 # 8000041f <min_conv_w.1+0xb>
static __attribute__((noinline)) void conv1d_sw(
     240:	03812623          	sw	s8,44(sp)
     244:	03912423          	sw	s9,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     248:	00f12c23          	sw	a5,24(sp)
    const int32_t corrected = raw + q_bias[ch];
     24c:	0006ac83          	lw	s9,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     250:	800007b7          	lui	a5,0x80000
    const int64_t product = (int64_t)corrected * q_mult[ch];
     254:	00072f83          	lw	t6,0(a4)
    const int32_t corrected = raw + q_bias[ch];
     258:	0046ac03          	lw	s8,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     25c:	00472f03          	lw	t5,4(a4)
static __attribute__((noinline)) void conv1d_sw(
     260:	04812623          	sw	s0,76(sp)
     264:	04912423          	sw	s1,72(sp)
     268:	05212223          	sw	s2,68(sp)
     26c:	03512c23          	sw	s5,56(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     270:	fff28293          	addi	t0,t0,-1
     274:	800028b7          	lui	a7,0x80002
     278:	80003837          	lui	a6,0x80003
     27c:	80000937          	lui	s2,0x80000
     280:	800004b7          	lui	s1,0x80000
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     284:	80000437          	lui	s0,0x80000
     288:	800003b7          	lui	t2,0x80000
     28c:	80000ab7          	lui	s5,0x80000
     290:	42078793          	addi	a5,a5,1056 # 80000420 <min_conv_w.1+0xc>
static __attribute__((noinline)) void conv1d_sw(
     294:	03612a23          	sw	s6,52(sp)
     298:	03712823          	sw	s7,48(sp)
     29c:	03a12223          	sw	s10,36(sp)
     2a0:	03b12023          	sw	s11,32(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2a4:	0012db93          	srli	s7,t0,0x1
     2a8:	001edb13          	srli	s6,t4,0x1
     2ac:	50488893          	addi	a7,a7,1284 # 80002504 <buf1>
     2b0:	ff900613          	li	a2,-7
     2b4:	50880813          	addi	a6,a6,1288 # 80003508 <buf0>
     2b8:	41490913          	addi	s2,s2,1044 # 80000414 <min_conv_w.1>
     2bc:	41548493          	addi	s1,s1,1045 # 80000415 <min_conv_w.1+0x1>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     2c0:	41640413          	addi	s0,s0,1046 # 80000416 <min_conv_w.1+0x2>
     2c4:	41738393          	addi	t2,t2,1047 # 80000417 <min_conv_w.1+0x3>
     2c8:	418a8a93          	addi	s5,s5,1048 # 80000418 <min_conv_w.1+0x4>
     2cc:	00f12e23          	sw	a5,28(sp)
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     2d0:	40c00533          	neg	a0,a2
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     2d4:	01000313          	li	t1,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     2d8:	02064263          	bltz	a2,2fc <conv1d_sw.constprop.1+0x13c>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     2dc:	00760793          	addi	a5,a2,7
     2e0:	7f800713          	li	a4,2040
     2e4:	00000513          	li	a0,0
     2e8:	01000313          	li	t1,16
     2ec:	00f77863          	bgeu	a4,a5,2fc <conv1d_sw.constprop.1+0x13c>
     2f0:	00001337          	lui	t1,0x1
     2f4:	80130313          	addi	t1,t1,-2047 # 801 <fill_qparams.constprop.0+0x11>
     2f8:	40c30333          	sub	t1,t1,a2
            const int8_t *w_ptr = w + tap * c_in * c_out;
     2fc:	00151693          	slli	a3,a0,0x1
                const int32_t a = in_ptr[ic];
     300:	00a607b3          	add	a5,a2,a0
     304:	00f807b3          	add	a5,a6,a5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     308:	00d485b3          	add	a1,s1,a3
     30c:	00d90733          	add	a4,s2,a3
                const int32_t a = in_ptr[ic];
     310:	00078e03          	lb	t3,0(a5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     314:	00070703          	lb	a4,0(a4)
     318:	00058783          	lb	a5,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     31c:	00150593          	addi	a1,a0,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     320:	03c70733          	mul	a4,a4,t3
     324:	03c787b3          	mul	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     328:	3c65f463          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                const int32_t a = in_ptr[ic];
     32c:	00b605b3          	add	a1,a2,a1
     330:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     334:	00868d33          	add	s10,a3,s0
     338:	00768e33          	add	t3,a3,t2
                const int32_t a = in_ptr[ic];
     33c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     340:	000d0d03          	lb	s10,0(s10)
     344:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     348:	00250593          	addi	a1,a0,2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     34c:	03bd0d33          	mul	s10,s10,s11
     350:	03be0e33          	mul	t3,t3,s11
     354:	01a70733          	add	a4,a4,s10
     358:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     35c:	3865fa63          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     360:	00012e03          	lw	t3,0(sp)
                const int32_t a = in_ptr[ic];
     364:	00b605b3          	add	a1,a2,a1
     368:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     36c:	01568d33          	add	s10,a3,s5
     370:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     374:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     378:	000d0d03          	lb	s10,0(s10)
     37c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     380:	00350593          	addi	a1,a0,3
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     384:	03bd0d33          	mul	s10,s10,s11
     388:	03be0e33          	mul	t3,t3,s11
     38c:	01a70733          	add	a4,a4,s10
     390:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     394:	3465fe63          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     398:	00412e03          	lw	t3,4(sp)
                const int32_t a = in_ptr[ic];
     39c:	00b605b3          	add	a1,a2,a1
     3a0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3a4:	01c68d33          	add	s10,a3,t3
     3a8:	00812e03          	lw	t3,8(sp)
                const int32_t a = in_ptr[ic];
     3ac:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3b0:	000d0d03          	lb	s10,0(s10)
     3b4:	01c68e33          	add	t3,a3,t3
     3b8:	000e0e03          	lb	t3,0(t3)
     3bc:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3c0:	00450593          	addi	a1,a0,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3c4:	03be0e33          	mul	t3,t3,s11
     3c8:	01a70733          	add	a4,a4,s10
     3cc:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3d0:	3265f063          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3d4:	00c12e03          	lw	t3,12(sp)
                const int32_t a = in_ptr[ic];
     3d8:	00b605b3          	add	a1,a2,a1
     3dc:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3e0:	01c68d33          	add	s10,a3,t3
     3e4:	01012e03          	lw	t3,16(sp)
                const int32_t a = in_ptr[ic];
     3e8:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3ec:	000d0d03          	lb	s10,0(s10)
     3f0:	01c68e33          	add	t3,a3,t3
     3f4:	000e0e03          	lb	t3,0(t3)
     3f8:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3fc:	00550593          	addi	a1,a0,5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     400:	03be0e33          	mul	t3,t3,s11
     404:	01a70733          	add	a4,a4,s10
     408:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     40c:	2e65f263          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     410:	01412e03          	lw	t3,20(sp)
                const int32_t a = in_ptr[ic];
     414:	00b605b3          	add	a1,a2,a1
     418:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     41c:	01c68d33          	add	s10,a3,t3
     420:	01812e03          	lw	t3,24(sp)
                const int32_t a = in_ptr[ic];
     424:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     428:	000d0d03          	lb	s10,0(s10)
     42c:	01c68e33          	add	t3,a3,t3
     430:	000e0e03          	lb	t3,0(t3)
     434:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     438:	00650593          	addi	a1,a0,6
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     43c:	03be0e33          	mul	t3,t3,s11
     440:	01a70733          	add	a4,a4,s10
     444:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     448:	2a65f463          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     44c:	01c12e03          	lw	t3,28(sp)
                const int32_t a = in_ptr[ic];
     450:	00b605b3          	add	a1,a2,a1
     454:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     458:	01c68d33          	add	s10,a3,t3
     45c:	80000e37          	lui	t3,0x80000
     460:	421e0e13          	addi	t3,t3,1057 # 80000421 <min_conv_w.1+0xd>
     464:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     468:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     46c:	000d0d03          	lb	s10,0(s10)
     470:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     474:	00750593          	addi	a1,a0,7
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     478:	03bd0d33          	mul	s10,s10,s11
     47c:	03be0e33          	mul	t3,t3,s11
     480:	01a70733          	add	a4,a4,s10
     484:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     488:	2665f463          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     48c:	80000d37          	lui	s10,0x80000
     490:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     494:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     498:	422d0d13          	addi	s10,s10,1058 # 80000422 <min_conv_w.1+0xe>
     49c:	423e0e13          	addi	t3,t3,1059 # 80000423 <min_conv_w.1+0xf>
                const int32_t a = in_ptr[ic];
     4a0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4a4:	01a68d33          	add	s10,a3,s10
     4a8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     4ac:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4b0:	000d0d03          	lb	s10,0(s10)
     4b4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4b8:	00850593          	addi	a1,a0,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4bc:	03bd0d33          	mul	s10,s10,s11
     4c0:	03be0e33          	mul	t3,t3,s11
     4c4:	01a70733          	add	a4,a4,s10
     4c8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4cc:	2265f263          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4d0:	80000d37          	lui	s10,0x80000
     4d4:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     4d8:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4dc:	424d0d13          	addi	s10,s10,1060 # 80000424 <min_conv_w.1+0x10>
     4e0:	425e0e13          	addi	t3,t3,1061 # 80000425 <min_conv_w.1+0x11>
                const int32_t a = in_ptr[ic];
     4e4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4e8:	01a68d33          	add	s10,a3,s10
     4ec:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     4f0:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4f4:	000d0d03          	lb	s10,0(s10)
     4f8:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4fc:	00950593          	addi	a1,a0,9
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     500:	03bd0d33          	mul	s10,s10,s11
     504:	03be0e33          	mul	t3,t3,s11
     508:	01a70733          	add	a4,a4,s10
     50c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     510:	1e65f063          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     514:	80000d37          	lui	s10,0x80000
     518:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     51c:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     520:	426d0d13          	addi	s10,s10,1062 # 80000426 <min_conv_w.1+0x12>
     524:	427e0e13          	addi	t3,t3,1063 # 80000427 <min_conv_w.1+0x13>
                const int32_t a = in_ptr[ic];
     528:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     52c:	01a68d33          	add	s10,a3,s10
     530:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     534:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     538:	000d0d03          	lb	s10,0(s10)
     53c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     540:	00a50593          	addi	a1,a0,10
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     544:	03bd0d33          	mul	s10,s10,s11
     548:	03be0e33          	mul	t3,t3,s11
     54c:	01a70733          	add	a4,a4,s10
     550:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     554:	1865fe63          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     558:	80000d37          	lui	s10,0x80000
     55c:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     560:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     564:	428d0d13          	addi	s10,s10,1064 # 80000428 <min_conv_w.1+0x14>
     568:	429e0e13          	addi	t3,t3,1065 # 80000429 <min_conv_w.1+0x15>
                const int32_t a = in_ptr[ic];
     56c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     570:	01a68d33          	add	s10,a3,s10
     574:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     578:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     57c:	000d0d03          	lb	s10,0(s10)
     580:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     584:	00b50593          	addi	a1,a0,11
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     588:	03bd0d33          	mul	s10,s10,s11
     58c:	03be0e33          	mul	t3,t3,s11
     590:	01a70733          	add	a4,a4,s10
     594:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     598:	1465fc63          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     59c:	80000d37          	lui	s10,0x80000
     5a0:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     5a4:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5a8:	42ad0d13          	addi	s10,s10,1066 # 8000042a <min_conv_w.1+0x16>
     5ac:	42be0e13          	addi	t3,t3,1067 # 8000042b <min_conv_w.1+0x17>
                const int32_t a = in_ptr[ic];
     5b0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5b4:	01a68d33          	add	s10,a3,s10
     5b8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     5bc:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5c0:	000d0d03          	lb	s10,0(s10)
     5c4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5c8:	00c50593          	addi	a1,a0,12
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5cc:	03bd0d33          	mul	s10,s10,s11
     5d0:	03be0e33          	mul	t3,t3,s11
     5d4:	01a70733          	add	a4,a4,s10
     5d8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5dc:	1065fa63          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5e0:	80000d37          	lui	s10,0x80000
     5e4:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     5e8:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5ec:	42cd0d13          	addi	s10,s10,1068 # 8000042c <min_conv_w.1+0x18>
     5f0:	42de0e13          	addi	t3,t3,1069 # 8000042d <min_conv_w.1+0x19>
                const int32_t a = in_ptr[ic];
     5f4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5f8:	01a68d33          	add	s10,a3,s10
     5fc:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     600:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     604:	000d0d03          	lb	s10,0(s10)
     608:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     60c:	00d50593          	addi	a1,a0,13
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     610:	03bd0d33          	mul	s10,s10,s11
     614:	03be0e33          	mul	t3,t3,s11
     618:	01a70733          	add	a4,a4,s10
     61c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     620:	0c65f863          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     624:	80000d37          	lui	s10,0x80000
     628:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     62c:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     630:	42ed0d13          	addi	s10,s10,1070 # 8000042e <min_conv_w.1+0x1a>
     634:	42fe0e13          	addi	t3,t3,1071 # 8000042f <min_conv_w.1+0x1b>
                const int32_t a = in_ptr[ic];
     638:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     63c:	01a68d33          	add	s10,a3,s10
     640:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     644:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     648:	000d0d03          	lb	s10,0(s10)
     64c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     650:	00e50593          	addi	a1,a0,14
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     654:	03bd0d33          	mul	s10,s10,s11
     658:	03be0e33          	mul	t3,t3,s11
     65c:	01a70733          	add	a4,a4,s10
     660:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     664:	0865f663          	bgeu	a1,t1,6f0 <conv1d_sw.constprop.1+0x530>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     668:	80000d37          	lui	s10,0x80000
     66c:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     670:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     674:	430d0d13          	addi	s10,s10,1072 # 80000430 <min_conv_w.1+0x1c>
     678:	431e0e13          	addi	t3,t3,1073 # 80000431 <min_conv_w.1+0x1d>
                const int32_t a = in_ptr[ic];
     67c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     680:	01a68d33          	add	s10,a3,s10
     684:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     688:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     68c:	000d0d03          	lb	s10,0(s10)
     690:	000e0583          	lb	a1,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     694:	00a03533          	snez	a0,a0
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     698:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     69c:	00f50513          	addi	a0,a0,15
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6a0:	03b585b3          	mul	a1,a1,s11
     6a4:	01a70733          	add	a4,a4,s10
     6a8:	00b787b3          	add	a5,a5,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6ac:	04657263          	bgeu	a0,t1,6f0 <conv1d_sw.constprop.1+0x530>
                const int32_t a = in_ptr[ic];
     6b0:	80003537          	lui	a0,0x80003
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6b4:	800005b7          	lui	a1,0x80000
     6b8:	80000337          	lui	t1,0x80000
                const int32_t a = in_ptr[ic];
     6bc:	51750513          	addi	a0,a0,1303 # 80003517 <buf0+0xf>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6c0:	43258593          	addi	a1,a1,1074 # 80000432 <min_conv_w.1+0x1e>
     6c4:	43330313          	addi	t1,t1,1075 # 80000433 <min_conv_w.1+0x1f>
     6c8:	00b685b3          	add	a1,a3,a1
                const int32_t a = in_ptr[ic];
     6cc:	00c50533          	add	a0,a0,a2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6d0:	006686b3          	add	a3,a3,t1
                const int32_t a = in_ptr[ic];
     6d4:	00050503          	lb	a0,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6d8:	00058583          	lb	a1,0(a1)
     6dc:	00068683          	lb	a3,0(a3)
     6e0:	02a585b3          	mul	a1,a1,a0
     6e4:	02a686b3          	mul	a3,a3,a0
     6e8:	00b70733          	add	a4,a4,a1
     6ec:	00d787b3          	add	a5,a5,a3
    const int32_t corrected = raw + q_bias[ch];
     6f0:	00ec8733          	add	a4,s9,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     6f4:	03f705b3          	mul	a1,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     6f8:	400006b7          	lui	a3,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     6fc:	00000513          	li	a0,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     700:	03f71733          	mulh	a4,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     704:	00d586b3          	add	a3,a1,a3
     708:	00b6b5b3          	sltu	a1,a3,a1
     70c:	01f6d693          	srli	a3,a3,0x1f
     710:	00e58733          	add	a4,a1,a4
     714:	00171713          	slli	a4,a4,0x1
     718:	00d766b3          	or	a3,a4,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     71c:	01f6d713          	srli	a4,a3,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     720:	00d2f5b3          	and	a1,t0,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     724:	01770733          	add	a4,a4,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     728:	00b73733          	sltu	a4,a4,a1
     72c:	4146d6b3          	sra	a3,a3,s4
     730:	00d70733          	add	a4,a4,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     734:	00074a63          	bltz	a4,748 <conv1d_sw.constprop.1+0x588>
     738:	07f00513          	li	a0,127
     73c:	00e54663          	blt	a0,a4,748 <conv1d_sw.constprop.1+0x588>
     740:	01871513          	slli	a0,a4,0x18
     744:	41855513          	srai	a0,a0,0x18
    const int32_t corrected = raw + q_bias[ch];
     748:	00fc07b3          	add	a5,s8,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     74c:	03e786b3          	mul	a3,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     750:	40000737          	lui	a4,0x40000
            }
        }
        for (uint32_t oc = 0; oc < c_out; ++oc)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     754:	00a88023          	sb	a0,0(a7)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     758:	00000593          	li	a1,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     75c:	03e797b3          	mulh	a5,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     760:	00e68733          	add	a4,a3,a4
     764:	00d736b3          	sltu	a3,a4,a3
     768:	01f75713          	srli	a4,a4,0x1f
     76c:	00f687b3          	add	a5,a3,a5
     770:	00179793          	slli	a5,a5,0x1
     774:	00e7e733          	or	a4,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     778:	01f75793          	srli	a5,a4,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     77c:	00eef6b3          	and	a3,t4,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     780:	016787b3          	add	a5,a5,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     784:	00d7b7b3          	sltu	a5,a5,a3
     788:	41375733          	sra	a4,a4,s3
     78c:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     790:	0007ca63          	bltz	a5,7a4 <conv1d_sw.constprop.1+0x5e4>
     794:	07f00593          	li	a1,127
     798:	00f5c663          	blt	a1,a5,7a4 <conv1d_sw.constprop.1+0x5e4>
     79c:	01879593          	slli	a1,a5,0x18
     7a0:	4185d593          	srai	a1,a1,0x18
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     7a4:	00b880a3          	sb	a1,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     7a8:	00160613          	addi	a2,a2,1
     7ac:	7fa00793          	li	a5,2042
     7b0:	00288893          	addi	a7,a7,2
     7b4:	b0f61ee3          	bne	a2,a5,2d0 <conv1d_sw.constprop.1+0x110>
    }
}
     7b8:	04c12403          	lw	s0,76(sp)
     7bc:	04812483          	lw	s1,72(sp)
     7c0:	04412903          	lw	s2,68(sp)
     7c4:	04012983          	lw	s3,64(sp)
     7c8:	03c12a03          	lw	s4,60(sp)
     7cc:	03812a83          	lw	s5,56(sp)
     7d0:	03412b03          	lw	s6,52(sp)
     7d4:	03012b83          	lw	s7,48(sp)
     7d8:	02c12c03          	lw	s8,44(sp)
     7dc:	02812c83          	lw	s9,40(sp)
     7e0:	02412d03          	lw	s10,36(sp)
     7e4:	02012d83          	lw	s11,32(sp)
     7e8:	05010113          	addi	sp,sp,80
     7ec:	00008067          	ret

000007f0 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7f0:	00052703          	lw	a4,0(a0)
     7f4:	001967b7          	lui	a5,0x196
     7f8:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     7fc:	02f70733          	mul	a4,a4,a5
     800:	3c6ef6b7          	lui	a3,0x3c6ef
     804:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     808:	0ec18e13          	addi	t3,gp,236 # 800008ec <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     80c:	400008b7          	lui	a7,0x40000
     810:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     814:	0e018813          	addi	a6,gp,224 # 800008e0 <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     818:	00d70733          	add	a4,a4,a3
     81c:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     820:	01475713          	srli	a4,a4,0x14
     824:	80070713          	addi	a4,a4,-2048 # 3ffff800 <__neorv32_ram_size+0x3ffef800>
     828:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     82c:	0d418593          	addi	a1,gp,212 # 800008d4 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     830:	00d60633          	add	a2,a2,a3
     834:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     838:	00667633          	and	a2,a2,t1
     83c:	01166633          	or	a2,a2,a7
     840:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     844:	00d70733          	add	a4,a4,a3
     848:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     84c:	01875713          	srli	a4,a4,0x18
     850:	00777713          	andi	a4,a4,7
     854:	00570713          	addi	a4,a4,5
     858:	00e5a023          	sw	a4,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     85c:	00d60633          	add	a2,a2,a3
     860:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     864:	01465613          	srli	a2,a2,0x14
     868:	80060613          	addi	a2,a2,-2048
     86c:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     870:	00d70733          	add	a4,a4,a3
     874:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     878:	00677733          	and	a4,a4,t1
     87c:	01176733          	or	a4,a4,a7
     880:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     884:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     888:	0187d713          	srli	a4,a5,0x18
     88c:	00777713          	andi	a4,a4,7
     890:	00570713          	addi	a4,a4,5
     894:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     898:	00f52023          	sw	a5,0(a0)
}
     89c:	00008067          	ret

000008a0 <preact_relu.constprop.0>:
}
#endif
#endif

static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t pos = 0; pos < len; ++pos) {
     8a0:	14060e63          	beqz	a2,9fc <preact_relu.constprop.0+0x15c>
    const uint32_t shift = q_shift[ch];
     8a4:	0d418713          	addi	a4,gp,212 # 800008d4 <q_shift>
     8a8:	00072f83          	lw	t6,0(a4)
     8ac:	00472f03          	lw	t5,4(a4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8b0:	0e018813          	addi	a6,gp,224 # 800008e0 <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     8b4:	00100713          	li	a4,1
     8b8:	01f71eb3          	sll	t4,a4,t6
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8bc:	00082883          	lw	a7,0(a6)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     8c0:	01e71733          	sll	a4,a4,t5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8c4:	00482803          	lw	a6,4(a6)
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     8c8:	fe010113          	addi	sp,sp,-32
    const int32_t corrected = raw + q_bias[ch];
     8cc:	0ec18313          	addi	t1,gp,236 # 800008ec <q_bias>
     8d0:	00161793          	slli	a5,a2,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     8d4:	fffe8e93          	addi	t4,t4,-1
     8d8:	fff70e13          	addi	t3,a4,-1
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     8dc:	00812e23          	sw	s0,28(sp)
     8e0:	00912c23          	sw	s1,24(sp)
     8e4:	01212a23          	sw	s2,20(sp)
    const int32_t corrected = raw + q_bias[ch];
     8e8:	00432483          	lw	s1,4(t1)
     8ec:	00032903          	lw	s2,0(t1)
     8f0:	00050693          	mv	a3,a0
     8f4:	00f50333          	add	t1,a0,a5
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     8f8:	01312823          	sw	s3,16(sp)
     8fc:	01412623          	sw	s4,12(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     900:	001ed413          	srli	s0,t4,0x1
     904:	001e5393          	srli	t2,t3,0x1
     908:	00058613          	mv	a2,a1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     90c:	40000537          	lui	a0,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     910:	07f00293          	li	t0,127
        for (uint32_t c = 0; c < ch; ++c)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     914:	00068783          	lb	a5,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     918:	00000a13          	li	s4,0
     91c:	00000593          	li	a1,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     920:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     924:	012787b3          	add	a5,a5,s2
    const int64_t product = (int64_t)corrected * q_mult[ch];
     928:	03178733          	mul	a4,a5,a7
     92c:	031799b3          	mulh	s3,a5,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     930:	00a707b3          	add	a5,a4,a0
     934:	00e7b733          	sltu	a4,a5,a4
     938:	01f7d793          	srli	a5,a5,0x1f
     93c:	01370733          	add	a4,a4,s3
     940:	00171713          	slli	a4,a4,0x1
     944:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     948:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     94c:	00fef9b3          	and	s3,t4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     950:	00870733          	add	a4,a4,s0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     954:	01373733          	sltu	a4,a4,s3
     958:	41f7d7b3          	sra	a5,a5,t6
     95c:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     960:	0007ca63          	bltz	a5,974 <preact_relu.constprop.0+0xd4>
     964:	07f00a13          	li	s4,127
     968:	00f2c663          	blt	t0,a5,974 <preact_relu.constprop.0+0xd4>
     96c:	01879a13          	slli	s4,a5,0x18
     970:	418a5a13          	srai	s4,s4,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     974:	01460023          	sb	s4,0(a2)
     978:	00168783          	lb	a5,1(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
     97c:	00268693          	addi	a3,a3,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     980:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     984:	009787b3          	add	a5,a5,s1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     988:	03078733          	mul	a4,a5,a6
     98c:	030799b3          	mulh	s3,a5,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     990:	00a707b3          	add	a5,a4,a0
     994:	00e7b733          	sltu	a4,a5,a4
     998:	01f7d793          	srli	a5,a5,0x1f
     99c:	01370733          	add	a4,a4,s3
     9a0:	00171713          	slli	a4,a4,0x1
     9a4:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     9a8:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     9ac:	00fe79b3          	and	s3,t3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     9b0:	00770733          	add	a4,a4,t2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     9b4:	01373733          	sltu	a4,a4,s3
     9b8:	41e7d7b3          	sra	a5,a5,t5
     9bc:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     9c0:	0007ca63          	bltz	a5,9d4 <preact_relu.constprop.0+0x134>
     9c4:	07f00593          	li	a1,127
     9c8:	00f2c663          	blt	t0,a5,9d4 <preact_relu.constprop.0+0x134>
     9cc:	01879593          	slli	a1,a5,0x18
     9d0:	4185d593          	srai	a1,a1,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     9d4:	00b600a3          	sb	a1,1(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
     9d8:	00260613          	addi	a2,a2,2
     9dc:	f2669ce3          	bne	a3,t1,914 <preact_relu.constprop.0+0x74>
    }
}
     9e0:	01c12403          	lw	s0,28(sp)
     9e4:	01812483          	lw	s1,24(sp)
     9e8:	01412903          	lw	s2,20(sp)
     9ec:	01012983          	lw	s3,16(sp)
     9f0:	00c12a03          	lw	s4,12(sp)
     9f4:	02010113          	addi	sp,sp,32
     9f8:	00008067          	ret
     9fc:	00008067          	ret

00000a00 <conv1d_sw.constprop.0>:
static __attribute__((noinline)) void conv1d_sw(
     a00:	00070293          	mv	t0,a4
     a04:	fb010113          	addi	sp,sp,-80
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     a08:	fff70713          	addi	a4,a4,-1
     a0c:	00d70733          	add	a4,a4,a3
static __attribute__((noinline)) void conv1d_sw(
     a10:	00b12e23          	sw	a1,28(sp)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     a14:	025758b3          	divu	a7,a4,t0
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     a18:	24576663          	bltu	a4,t0,c64 <conv1d_sw.constprop.0+0x264>
     a1c:	05212223          	sw	s2,68(sp)
     a20:	00078913          	mv	s2,a5
    const uint32_t shift = q_shift[ch];
     a24:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
     a28:	03a12223          	sw	s10,36(sp)
     a2c:	03b12023          	sw	s11,32(sp)
     a30:	0007ad03          	lw	s10,0(a5)
     a34:	0047ad83          	lw	s11,4(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a38:	00100793          	li	a5,1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     a3c:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
     a40:	00060e13          	mv	t3,a2
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a44:	01a79633          	sll	a2,a5,s10
     a48:	01b797b3          	sll	a5,a5,s11
     a4c:	03512c23          	sw	s5,56(sp)
     a50:	03612a23          	sw	s6,52(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     a54:	00472a83          	lw	s5,4(a4)
     a58:	03712823          	sw	s7,48(sp)
     a5c:	00068b13          	mv	s6,a3
     a60:	00072b83          	lw	s7,0(a4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a64:	fff78713          	addi	a4,a5,-1
    const int32_t corrected = raw + q_bias[ch];
     a68:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a6c:	fff60613          	addi	a2,a2,-1
     a70:	05312023          	sw	s3,64(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     a74:	00175793          	srli	a5,a4,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     a78:	01891993          	slli	s3,s2,0x18
     a7c:	04812623          	sw	s0,76(sp)
     a80:	04912423          	sw	s1,72(sp)
     a84:	03412e23          	sw	s4,60(sp)
     a88:	03812623          	sw	s8,44(sp)
     a8c:	03912423          	sw	s9,40(sp)
    const int32_t corrected = raw + q_bias[ch];
     a90:	0046ac03          	lw	s8,4(a3)
     a94:	0006ac83          	lw	s9,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     a98:	01a12c23          	sw	s10,24(sp)
     a9c:	00050f93          	mv	t6,a0
    const uint32_t threshold = (mask >> 1) + (high < 0);
     aa0:	00165313          	srli	t1,a2,0x1
     aa4:	00f12823          	sw	a5,16(sp)
     aa8:	00800413          	li	s0,8
     aac:	00700493          	li	s1,7
     ab0:	ff900e93          	li	t4,-7
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     ab4:	00000393          	li	t2,0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     ab8:	40000a37          	lui	s4,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     abc:	4189d993          	srai	s3,s3,0x18
     ac0:	01112a23          	sw	a7,20(sp)
     ac4:	00060693          	mv	a3,a2
     ac8:	000d8d13          	mv	s10,s11
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     acc:	1a0ec063          	bltz	t4,c6c <conv1d_sw.constprop.0+0x26c>
     ad0:	00000813          	li	a6,0
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     ad4:	01000d93          	li	s11,16
     ad8:	1b645063          	bge	s0,s6,c78 <conv1d_sw.constprop.0+0x278>
     adc:	01c12783          	lw	a5,28(sp)
     ae0:	00281513          	slli	a0,a6,0x2
        int32_t sums[2] = {0, 0};
     ae4:	00000613          	li	a2,0
     ae8:	00a78533          	add	a0,a5,a0
     aec:	00712223          	sw	t2,4(sp)
     af0:	00000793          	li	a5,0
     af4:	01912423          	sw	s9,8(sp)
     af8:	01712623          	sw	s7,12(sp)
            const int8_t *in_ptr = in + (uint32_t)(first_in + (int32_t)tap) * c_in;
     afc:	01d80f33          	add	t5,a6,t4
     b00:	001f1f13          	slli	t5,t5,0x1
                const int32_t a = in_ptr[ic];
     b04:	01ef8f33          	add	t5,t6,t5
     b08:	000f0b83          	lb	s7,0(t5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b0c:	00050883          	lb	a7,0(a0) # 40000000 <__neorv32_ram_size+0x3fff0000>
     b10:	00150583          	lb	a1,1(a0)
                const int32_t a = in_ptr[ic];
     b14:	001f0383          	lb	t2,1(t5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b18:	037888b3          	mul	a7,a7,s7
     b1c:	00250c83          	lb	s9,2(a0)
     b20:	00350f03          	lb	t5,3(a0)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b24:	00180813          	addi	a6,a6,1
     b28:	00450513          	addi	a0,a0,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b2c:	037585b3          	mul	a1,a1,s7
     b30:	00c888b3          	add	a7,a7,a2
     b34:	027f0f33          	mul	t5,t5,t2
     b38:	00f585b3          	add	a1,a1,a5
     b3c:	027c8633          	mul	a2,s9,t2
     b40:	01e587b3          	add	a5,a1,t5
     b44:	00c88633          	add	a2,a7,a2
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b48:	fbb86ae3          	bltu	a6,s11,afc <conv1d_sw.constprop.0+0xfc>
    const int32_t corrected = raw + q_bias[ch];
     b4c:	00812c83          	lw	s9,8(sp)
     b50:	00412383          	lw	t2,4(sp)
     b54:	00c12b83          	lw	s7,12(sp)
     b58:	00cc8633          	add	a2,s9,a2
     b5c:	00fc07b3          	add	a5,s8,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     b60:	03760533          	mul	a0,a2,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     b64:	01812583          	lw	a1,24(sp)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     b68:	00098813          	mv	a6,s3
    const int64_t product = (int64_t)corrected * q_mult[ch];
     b6c:	037618b3          	mulh	a7,a2,s7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     b70:	01450633          	add	a2,a0,s4
     b74:	00a63533          	sltu	a0,a2,a0
     b78:	01f65613          	srli	a2,a2,0x1f
     b7c:	01150533          	add	a0,a0,a7
     b80:	00151513          	slli	a0,a0,0x1
     b84:	00c56633          	or	a2,a0,a2
    const uint32_t threshold = (mask >> 1) + (high < 0);
     b88:	01f65893          	srli	a7,a2,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     b8c:	00c6f533          	and	a0,a3,a2
    const uint32_t threshold = (mask >> 1) + (high < 0);
     b90:	006888b3          	add	a7,a7,t1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     b94:	00a8b533          	sltu	a0,a7,a0
     b98:	40b65633          	sra	a2,a2,a1
     b9c:	00c50533          	add	a0,a0,a2
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     ba0:	01254c63          	blt	a0,s2,bb8 <conv1d_sw.constprop.0+0x1b8>
     ba4:	07f00613          	li	a2,127
     ba8:	07f00813          	li	a6,127
     bac:	00a64663          	blt	a2,a0,bb8 <conv1d_sw.constprop.0+0x1b8>
     bb0:	01851813          	slli	a6,a0,0x18
     bb4:	41885813          	srai	a6,a6,0x18
    const int64_t product = (int64_t)corrected * q_mult[ch];
     bb8:	03578533          	mul	a0,a5,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     bbc:	01012583          	lw	a1,16(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     bc0:	010e0023          	sb	a6,0(t3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     bc4:	00098813          	mv	a6,s3
    const int64_t product = (int64_t)corrected * q_mult[ch];
     bc8:	035797b3          	mulh	a5,a5,s5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     bcc:	01450633          	add	a2,a0,s4
     bd0:	00a63533          	sltu	a0,a2,a0
     bd4:	01f65613          	srli	a2,a2,0x1f
     bd8:	00f50533          	add	a0,a0,a5
     bdc:	00151793          	slli	a5,a0,0x1
     be0:	00c7e633          	or	a2,a5,a2
    const uint32_t threshold = (mask >> 1) + (high < 0);
     be4:	01f65793          	srli	a5,a2,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     be8:	00c77533          	and	a0,a4,a2
    const uint32_t threshold = (mask >> 1) + (high < 0);
     bec:	00b787b3          	add	a5,a5,a1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     bf0:	00a7b7b3          	sltu	a5,a5,a0
     bf4:	41a65633          	sra	a2,a2,s10
     bf8:	00c787b3          	add	a5,a5,a2
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     bfc:	0127cc63          	blt	a5,s2,c14 <conv1d_sw.constprop.0+0x214>
     c00:	07f00613          	li	a2,127
     c04:	07f00813          	li	a6,127
     c08:	00f64663          	blt	a2,a5,c14 <conv1d_sw.constprop.0+0x214>
     c0c:	01879813          	slli	a6,a5,0x18
     c10:	41885813          	srai	a6,a6,0x18
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     c14:	01412783          	lw	a5,20(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     c18:	010e00a3          	sb	a6,1(t3)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     c1c:	00138393          	addi	t2,t2,1
     c20:	005e8eb3          	add	t4,t4,t0
     c24:	002e0e13          	addi	t3,t3,2
     c28:	405484b3          	sub	s1,s1,t0
     c2c:	00540433          	add	s0,s0,t0
     c30:	e8f3eee3          	bltu	t2,a5,acc <conv1d_sw.constprop.0+0xcc>
     c34:	04c12403          	lw	s0,76(sp)
     c38:	04812483          	lw	s1,72(sp)
     c3c:	04412903          	lw	s2,68(sp)
     c40:	04012983          	lw	s3,64(sp)
     c44:	03c12a03          	lw	s4,60(sp)
     c48:	03812a83          	lw	s5,56(sp)
     c4c:	03412b03          	lw	s6,52(sp)
     c50:	03012b83          	lw	s7,48(sp)
     c54:	02c12c03          	lw	s8,44(sp)
     c58:	02812c83          	lw	s9,40(sp)
     c5c:	02412d03          	lw	s10,36(sp)
     c60:	02012d83          	lw	s11,32(sp)
}
     c64:	05010113          	addi	sp,sp,80
     c68:	00008067          	ret
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     c6c:	00048813          	mv	a6,s1
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     c70:	01000d93          	li	s11,16
     c74:	01644463          	blt	s0,s6,c7c <conv1d_sw.constprop.0+0x27c>
     c78:	009b0db3          	add	s11,s6,s1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     c7c:	000c0793          	mv	a5,s8
     c80:	000c8613          	mv	a2,s9
     c84:	e5b86ce3          	bltu	a6,s11,adc <conv1d_sw.constprop.0+0xdc>
     c88:	ed9ff06f          	j	b60 <conv1d_sw.constprop.0+0x160>

00000c8c <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     c8c:	f9010113          	addi	sp,sp,-112
     c90:	06112623          	sw	ra,108(sp)
     c94:	06812423          	sw	s0,104(sp)
     c98:	06912223          	sw	s1,100(sp)
     c9c:	07212023          	sw	s2,96(sp)
     ca0:	05312e23          	sw	s3,92(sp)
     ca4:	05412c23          	sw	s4,88(sp)
     ca8:	05512a23          	sw	s5,84(sp)
     cac:	05612823          	sw	s6,80(sp)
     cb0:	05712623          	sw	s7,76(sp)
     cb4:	05812423          	sw	s8,72(sp)
     cb8:	05912223          	sw	s9,68(sp)
     cbc:	05a12023          	sw	s10,64(sp)
     cc0:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     cc4:	6a0010ef          	jal	2364 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     cc8:	000055b7          	lui	a1,0x5
     ccc:	00000613          	li	a2,0
     cd0:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x1c40>
     cd4:	fff50537          	lui	a0,0xfff50
     cd8:	740010ef          	jal	2418 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     cdc:	00100793          	li	a5,1
     ce0:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     ce4:	800034b7          	lui	s1,0x80003
     ce8:	00001637          	lui	a2,0x1
     cec:	50848c13          	addi	s8,s1,1288 # 80003508 <buf0>
     cf0:	80160613          	addi	a2,a2,-2047 # 801 <fill_qparams.constprop.0+0x11>
     cf4:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cf8:	00196537          	lui	a0,0x196
     cfc:	3c6ef5b7          	lui	a1,0x3c6ef
     d00:	00cc0633          	add	a2,s8,a2
     d04:	50848713          	addi	a4,s1,1288
     d08:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     d0c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     d10:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     d14:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     d18:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d1c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     d20:	0187d693          	srli	a3,a5,0x18
     d24:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     d28:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     d2c:	fee614e3          	bne	a2,a4,d14 <main+0x88>
     d30:	80000737          	lui	a4,0x80000
     d34:	41470b13          	addi	s6,a4,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d38:	001965b7          	lui	a1,0x196
     d3c:	3c6ef637          	lui	a2,0x3c6ef
     d40:	020b0513          	addi	a0,s6,32
    for (uint32_t i = 0; i < count; ++i)
     d44:	41470713          	addi	a4,a4,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d48:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     d4c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     d50:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     d54:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d58:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     d5c:	0187d693          	srli	a3,a5,0x18
     d60:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     d64:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     d68:	fee514e3          	bne	a0,a4,d50 <main+0xc4>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     d6c:	02c10513          	addi	a0,sp,44
     d70:	02f12623          	sw	a5,44(sp)
     d74:	a7dff0ef          	jal	7f0 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     d78:	0e018a13          	addi	s4,gp,224 # 800008e0 <q_mult>
     d7c:	0d418993          	addi	s3,gp,212 # 800008d4 <q_shift>
     d80:	0ec18a93          	addi	s5,gp,236 # 800008ec <q_bias>
     d84:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
     d88:	0d41a503          	lw	a0,212(gp) # 800008d4 <q_shift>
     d8c:	004aae03          	lw	t3,4(s5)
     d90:	004a2803          	lw	a6,4(s4) # 40000004 <__neorv32_ram_size+0x3fff0004>
     d94:	0049a683          	lw	a3,4(s3)
     d98:	0ec1ae83          	lw	t4,236(gp) # 800008ec <q_bias>
     d9c:	80000cb7          	lui	s9,0x80000
     da0:	02c12783          	lw	a5,44(sp)
     da4:	000c8713          	mv	a4,s9
     da8:	000c8413          	mv	s0,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     dac:	001965b7          	lui	a1,0x196
     db0:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     db4:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     db8:	01c72223          	sw	t3,4(a4)
     dbc:	00672623          	sw	t1,12(a4)
     dc0:	01072823          	sw	a6,16(a4)
     dc4:	00a72c23          	sw	a0,24(a4)
     dc8:	01dca023          	sw	t4,0(s9) # 80000000 <min_qparams.0>
     dcc:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     dd0:	080b0513          	addi	a0,s6,128
     dd4:	04840e13          	addi	t3,s0,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     dd8:	000c8b93          	mv	s7,s9
     ddc:	000c8813          	mv	a6,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     de0:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     de4:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     de8:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     dec:	fc050713          	addi	a4,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     df0:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     df4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     df8:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     dfc:	0187d693          	srli	a3,a5,0x18
     e00:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     e04:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     e08:	fee514e3          	bne	a0,a4,df0 <main+0x164>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e0c:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     e10:	02480813          	addi	a6,a6,36
     e14:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e18:	00c787b3          	add	a5,a5,a2
     e1c:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     e20:	0147d793          	srli	a5,a5,0x14
     e24:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     e28:	00f82023          	sw	a5,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e2c:	00c70733          	add	a4,a4,a2
     e30:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     e34:	00677733          	and	a4,a4,t1
     e38:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     e3c:	00e82623          	sw	a4,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e40:	00c787b3          	add	a5,a5,a2
     e44:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     e48:	0187d793          	srli	a5,a5,0x18
     e4c:	0077f793          	andi	a5,a5,7
     e50:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     e54:	00f82c23          	sw	a5,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e58:	00c707b3          	add	a5,a4,a2
     e5c:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     e60:	0147d793          	srli	a5,a5,0x14
     e64:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     e68:	00f82223          	sw	a5,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e6c:	00c70733          	add	a4,a4,a2
     e70:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     e74:	00677733          	and	a4,a4,t1
     e78:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     e7c:	00e82823          	sw	a4,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e80:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     e84:	0187d713          	srli	a4,a5,0x18
     e88:	00777713          	andi	a4,a4,7
     e8c:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     e90:	00e82e23          	sw	a4,28(a6)
        for (uint32_t k = 0; k < 2U; ++k) {
     e94:	f50e1ce3          	bne	t3,a6,dec <main+0x160>
     e98:	80000f37          	lui	t5,0x80000
     e9c:	100b0393          	addi	t2,s6,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ea0:	001966b7          	lui	a3,0x196
     ea4:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ea8:	40000fb7          	lui	t6,0x40000
     eac:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
     eb0:	00038593          	mv	a1,t2
        for (uint32_t k = 0; k < 2U; ++k) {
     eb4:	00300093          	li	ra,3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     eb8:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     ebc:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ec0:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     ec4:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     ec8:	01300d93          	li	s11,19
     ecc:	000f0393          	mv	t2,t5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ed0:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ed4:	00058513          	mv	a0,a1
     ed8:	00038f13          	mv	t5,t2
     edc:	00200b13          	li	s6,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ee0:	00e787b3          	add	a5,a5,a4
     ee4:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     ee8:	0147d793          	srli	a5,a5,0x14
     eec:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ef0:	00f3a023          	sw	a5,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ef4:	00e60633          	add	a2,a2,a4
     ef8:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     efc:	00567633          	and	a2,a2,t0
     f00:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     f04:	00c3a623          	sw	a2,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f08:	00e787b3          	add	a5,a5,a4
     f0c:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     f10:	0187d793          	srli	a5,a5,0x18
     f14:	0077f793          	andi	a5,a5,7
     f18:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     f1c:	00f3ac23          	sw	a5,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f20:	00e607b3          	add	a5,a2,a4
     f24:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     f28:	0147d793          	srli	a5,a5,0x14
     f2c:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     f30:	00f3a223          	sw	a5,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f34:	00e60633          	add	a2,a2,a4
     f38:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     f3c:	00567633          	and	a2,a2,t0
     f40:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     f44:	00c3a823          	sw	a2,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f48:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     f4c:	0187d613          	srli	a2,a5,0x18
     f50:	00767613          	andi	a2,a2,7
     f54:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     f58:	00c3ae23          	sw	a2,28(t2)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     f5c:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f60:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     f64:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f68:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     f6c:	0187d813          	srli	a6,a5,0x18
     f70:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     f74:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     f78:	fec514e3          	bne	a0,a2,f60 <main+0x2d4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f7c:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     f80:	024f0f13          	addi	t5,t5,36
     f84:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f88:	00ee0e33          	add	t3,t3,a4
     f8c:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     f90:	014e5e13          	srli	t3,t3,0x14
     f94:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     f98:	01cf2023          	sw	t3,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f9c:	00e30333          	add	t1,t1,a4
     fa0:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     fa4:	00537333          	and	t1,t1,t0
     fa8:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     fac:	006f2623          	sw	t1,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fb0:	00e787b3          	add	a5,a5,a4
     fb4:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     fb8:	0187d613          	srli	a2,a5,0x18
     fbc:	00767613          	andi	a2,a2,7
     fc0:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     fc4:	00cf2c23          	sw	a2,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fc8:	00e888b3          	add	a7,a7,a4
     fcc:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     fd0:	0148d893          	srli	a7,a7,0x14
     fd4:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     fd8:	011f2223          	sw	a7,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fdc:	00e80833          	add	a6,a6,a4
     fe0:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     fe4:	00587833          	and	a6,a6,t0
     fe8:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     fec:	010f2823          	sw	a6,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ff0:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ff4:	0187de93          	srli	t4,a5,0x18
     ff8:	007efe93          	andi	t4,t4,7
     ffc:	005e8e93          	addi	t4,t4,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1000:	01df2e23          	sw	t4,28(t5)
            for (uint32_t k = 0; k < 2U; ++k) {
    1004:	01ab0663          	beq	s6,s10,1010 <main+0x384>
    1008:	00100b13          	li	s6,1
    100c:	f51ff06f          	j	f5c <main+0x2d0>
    1010:	00208093          	addi	ra,ra,2
        for (uint32_t b = 0; b < 8U; ++b) {
    1014:	06c38393          	addi	t2,t2,108
    1018:	08058593          	addi	a1,a1,128
    101c:	ebb09ae3          	bne	ra,s11,ed0 <main+0x244>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
    1020:	02c10513          	addi	a0,sp,44
    1024:	01caa023          	sw	t3,0(s5)
    1028:	006a2023          	sw	t1,0(s4)
    102c:	00c9a023          	sw	a2,0(s3)
    1030:	011aa223          	sw	a7,4(s5)
    1034:	010a2223          	sw	a6,4(s4)
    1038:	02f12623          	sw	a5,44(sp)
    103c:	01d9a223          	sw	t4,4(s3)
    1040:	fb0ff0ef          	jal	7f0 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1044:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
    1048:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
    104c:	004aae83          	lw	t4,4(s5)
    1050:	004a2883          	lw	a7,4(s4)
    1054:	0049a683          	lw	a3,4(s3)
    1058:	0ec1af03          	lw	t5,236(gp) # 800008ec <q_bias>
    105c:	80001737          	lui	a4,0x80001
    1060:	00001537          	lui	a0,0x1
    1064:	02c12783          	lw	a5,44(sp)
    1068:	8f870e13          	addi	t3,a4,-1800 # 800008f8 <w_buf>
    106c:	c0650513          	addi	a0,a0,-1018 # c06 <conv1d_sw.constprop.0+0x206>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1070:	00196637          	lui	a2,0x196
    1074:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1078:	3deba623          	sw	t5,972(s7)
    107c:	3ddba823          	sw	t4,976(s7)
    1080:	3c6bac23          	sw	t1,984(s7)
    1084:	3d1bae23          	sw	a7,988(s7)
    1088:	3f0ba223          	sw	a6,996(s7)
    108c:	3edba423          	sw	a3,1000(s7)
    for (uint32_t i = 0; i < count; ++i)
    1090:	00ae0533          	add	a0,t3,a0
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1094:	8f870713          	addi	a4,a4,-1800
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1098:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    109c:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    10a0:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    10a4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10a8:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    10ac:	0187d693          	srli	a3,a5,0x18
    10b0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    10b4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    10b8:	fee514e3          	bne	a0,a4,10a0 <main+0x414>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10bc:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10c0:	40000737          	lui	a4,0x40000
    10c4:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10c8:	01c12023          	sw	t3,0(sp)
    10cc:	00b787b3          	add	a5,a5,a1
    10d0:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10d4:	0147d793          	srli	a5,a5,0x14
    10d8:	80078793          	addi	a5,a5,-2048
    10dc:	00faa023          	sw	a5,0(s5)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    10e0:	3efba823          	sw	a5,1008(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10e4:	00b50533          	add	a0,a0,a1
    10e8:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10ec:	00d57533          	and	a0,a0,a3
    10f0:	00e56533          	or	a0,a0,a4
    10f4:	00aa2023          	sw	a0,0(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    10f8:	3eabae23          	sw	a0,1020(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10fc:	00b787b3          	add	a5,a5,a1
    1100:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1104:	0187d793          	srli	a5,a5,0x18
    1108:	0077f793          	andi	a5,a5,7
    110c:	00578793          	addi	a5,a5,5
    1110:	00f9a023          	sw	a5,0(s3)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1114:	40fba423          	sw	a5,1032(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1118:	00b507b3          	add	a5,a0,a1
    111c:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1120:	0147d793          	srli	a5,a5,0x14
    1124:	80078793          	addi	a5,a5,-2048
    1128:	00faa223          	sw	a5,4(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    112c:	3efbaa23          	sw	a5,1012(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1130:	00b50533          	add	a0,a0,a1
    1134:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1138:	00d57533          	and	a0,a0,a3
    113c:	00e56533          	or	a0,a0,a4
    1140:	00aa2223          	sw	a0,4(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1144:	40aba023          	sw	a0,1024(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1148:	00b787b3          	add	a5,a5,a1
    114c:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1150:	0187d793          	srli	a5,a5,0x18
    1154:	0077f793          	andi	a5,a5,7
    1158:	00578793          	addi	a5,a5,5
    115c:	00f9a223          	sw	a5,4(s3)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1160:	40fba623          	sw	a5,1036(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1164:	00b507b3          	add	a5,a0,a1
    1168:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    116c:	0147d793          	srli	a5,a5,0x14
    1170:	80078793          	addi	a5,a5,-2048
    1174:	00faa423          	sw	a5,8(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1178:	3efbac23          	sw	a5,1016(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    117c:	00b50533          	add	a0,a0,a1
    1180:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1184:	00d57533          	and	a0,a0,a3
    1188:	00e56733          	or	a4,a0,a4
    118c:	00ea2423          	sw	a4,8(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    1190:	40eba223          	sw	a4,1028(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1194:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1198:	0187d713          	srli	a4,a5,0x18
    119c:	00777713          	andi	a4,a4,7
    11a0:	00570713          	addi	a4,a4,5
    11a4:	00e9a423          	sw	a4,8(s3)
    for (uint32_t c = 0; c < ch; ++c) {
    11a8:	02f12623          	sw	a5,44(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
    11ac:	40eba823          	sw	a4,1040(s7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11b0:	b00027f3          	csrr	a5,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
    11b4:	004ba503          	lw	a0,4(s7)
    11b8:	010ba683          	lw	a3,16(s7)
    11bc:	000ca603          	lw	a2,0(s9)
    11c0:	00cba583          	lw	a1,12(s7)
    11c4:	018ba703          	lw	a4,24(s7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11c8:	00f12c23          	sw	a5,24(sp)
    LOAD_MIN_QP(qi, 2U); ++qi;
    11cc:	01cba783          	lw	a5,28(s7)
    11d0:	00aaa223          	sw	a0,4(s5)
    11d4:	00da2223          	sw	a3,4(s4)
    11d8:	0eb1a023          	sw	a1,224(gp) # 800008e0 <q_mult>
    11dc:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
    11e0:	0ec1a623          	sw	a2,236(gp) # 800008ec <q_bias>
    11e4:	00f9a223          	sw	a5,4(s3)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
    11e8:	fd9fe0ef          	jal	1c0 <conv1d_sw.constprop.1>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    11ec:	800017b7          	lui	a5,0x80001
    11f0:	00078693          	mv	a3,a5
    11f4:	000015b7          	lui	a1,0x1
            out[pos * 2U + c] = v;
    11f8:	00012e03          	lw	t3,0(sp)
    11fc:	80002db7          	lui	s11,0x80002
    1200:	50078713          	addi	a4,a5,1280 # 80001500 <buf_skip>
            if (has_next) {
    1204:	50068613          	addi	a2,a3,1280
    1208:	80258593          	addi	a1,a1,-2046 # 802 <fill_qparams.constprop.0+0x12>
    120c:	00001537          	lui	a0,0x1
    1210:	00100813          	li	a6,1
            out[pos * 2U + c] = v;
    1214:	000018b7          	lui	a7,0x1
    1218:	50068693          	addi	a3,a3,1280
    121c:	00b705b3          	add	a1,a4,a1
    1220:	504d8d13          	addi	s10,s11,1284 # 80002504 <buf1>
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
    1224:	50078793          	addi	a5,a5,1280
    1228:	504d8c93          	addi	s9,s11,1284
    122c:	504d8713          	addi	a4,s11,1284
            if (has_next) {
    1230:	40c80833          	sub	a6,a6,a2
    1234:	80150513          	addi	a0,a0,-2047 # 801 <fill_qparams.constprop.0+0x11>
            out[pos * 2U + c] = v;
    1238:	011688b3          	add	a7,a3,a7
            if (has_next) {
    123c:	00f806b3          	add	a3,a6,a5
            int8_t v = in[i0 * 2U + c];
    1240:	00070e83          	lb	t4,0(a4)
    1244:	00170303          	lb	t1,1(a4)
            if (has_next) {
    1248:	4ea69c63          	bne	a3,a0,1740 <main+0xab4>
            out[pos * 2U + c] = v;
    124c:	81d88023          	sb	t4,-2048(a7) # 800 <fill_qparams.constprop.0+0x10>
    1250:	006780a3          	sb	t1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1254:	00278793          	addi	a5,a5,2
    1258:	00470713          	addi	a4,a4,4
    125c:	feb790e3          	bne	a5,a1,123c <main+0x5b0>
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
    1260:	028ba303          	lw	t1,40(s7)
    1264:	034ba803          	lw	a6,52(s7)
    1268:	030ba883          	lw	a7,48(s7)
    126c:	03cbaf03          	lw	t5,60(s7)
    1270:	040baf83          	lw	t6,64(s7)
    1274:	024bae83          	lw	t4,36(s7)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
    1278:	000016b7          	lui	a3,0x1
    127c:	800005b7          	lui	a1,0x80000
    1280:	00000793          	li	a5,0
    1284:	00100713          	li	a4,1
    1288:	80168693          	addi	a3,a3,-2047 # 801 <fill_qparams.constprop.0+0x11>
    128c:	50848613          	addi	a2,s1,1288
    1290:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
    1294:	504d8513          	addi	a0,s11,1284
    LOAD_MIN_QP(qi, 2U); ++qi;
    1298:	006aa223          	sw	t1,4(s5)
    129c:	010a2223          	sw	a6,4(s4)
    12a0:	01c12023          	sw	t3,0(sp)
    12a4:	0f11a023          	sw	a7,224(gp) # 800008e0 <q_mult>
    12a8:	0de1aa23          	sw	t5,212(gp) # 800008d4 <q_shift>
    12ac:	0fd1a623          	sw	t4,236(gp) # 800008ec <q_bias>
    12b0:	01f9a223          	sw	t6,4(s3)
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
    12b4:	f4cff0ef          	jal	a00 <conv1d_sw.constprop.0>
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
    12b8:	04cba303          	lw	t1,76(s7)
    12bc:	058ba803          	lw	a6,88(s7)
    12c0:	060baf03          	lw	t5,96(s7)
    12c4:	064baf83          	lw	t6,100(s7)
    12c8:	048bae83          	lw	t4,72(s7)
    12cc:	054ba883          	lw	a7,84(s7)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
    12d0:	000016b7          	lui	a3,0x1
    12d4:	f8000793          	li	a5,-128
    12d8:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
    12dc:	50848513          	addi	a0,s1,1288
    LOAD_MIN_QP(qi, 2U); ++qi;
    12e0:	006aa223          	sw	t1,4(s5)
    12e4:	010a2223          	sw	a6,4(s4)
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
    12e8:	00200713          	li	a4,2
    12ec:	80168693          	addi	a3,a3,-2047 # 801 <fill_qparams.constprop.0+0x11>
    12f0:	504d8613          	addi	a2,s11,1284
    LOAD_MIN_QP(qi, 2U); ++qi;
    12f4:	0de1aa23          	sw	t5,212(gp) # 800008d4 <q_shift>
    12f8:	0fd1a623          	sw	t4,236(gp) # 800008ec <q_bias>
    12fc:	01f9a223          	sw	t6,4(s3)
    1300:	0f11a023          	sw	a7,224(gp) # 800008e0 <q_mult>
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
    1304:	efcff0ef          	jal	a00 <conv1d_sw.constprop.0>
    for (uint32_t i = 0; i < count; ++i) {
    1308:	00001eb7          	lui	t4,0x1
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    130c:	00012e03          	lw	t3,0(sp)
    1310:	802e8e93          	addi	t4,t4,-2046 # 802 <fill_qparams.constprop.0+0x12>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1314:	00008f37          	lui	t5,0x8
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
    1318:	800017b7          	lui	a5,0x80001
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    131c:	00010fb7          	lui	t6,0x10
    1320:	01dd0eb3          	add	t4,s10,t4
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
    1324:	50078593          	addi	a1,a5,1280 # 80001500 <buf_skip>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1328:	45000837          	lui	a6,0x45000
    132c:	3b000537          	lui	a0,0x3b000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1330:	ffff8f93          	addi	t6,t6,-1 # ffff <__crt0_copy_data_src_begin+0xd13f>
    1334:	001f0f13          	addi	t5,t5,1 # 8001 <__crt0_copy_data_src_begin+0x5141>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1338:	08000293          	li	t0,128
    133c:	07f00393          	li	t2,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1340:	000d0603          	lb	a2,0(s10)
    1344:	00058683          	lb	a3,0(a1)
    1348:	41f65793          	srai	a5,a2,0x1f
    134c:	41f6d713          	srai	a4,a3,0x1f
    1350:	01065313          	srli	t1,a2,0x10
    1354:	0106d893          	srli	a7,a3,0x10
    1358:	01079793          	slli	a5,a5,0x10
    135c:	01071713          	slli	a4,a4,0x10
    1360:	00f367b3          	or	a5,t1,a5
    1364:	01061613          	slli	a2,a2,0x10
    1368:	00e8e733          	or	a4,a7,a4
    136c:	01069693          	slli	a3,a3,0x10
    1370:	02c83633          	mulhu	a2,a6,a2
    1374:	02d536b3          	mulhu	a3,a0,a3
    1378:	02f807b3          	mul	a5,a6,a5
    137c:	02e50733          	mul	a4,a0,a4
    1380:	00c787b3          	add	a5,a5,a2
    1384:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
    1388:	00e787b3          	add	a5,a5,a4
    138c:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1390:	00f7d713          	srli	a4,a5,0xf
    1394:	01f7f6b3          	and	a3,a5,t6
    1398:	00177713          	andi	a4,a4,1
    139c:	01e6b6b3          	sltu	a3,a3,t5
    13a0:	4107d613          	srai	a2,a5,0x10
    13a4:	0016b693          	seqz	a3,a3
    13a8:	00c70733          	add	a4,a4,a2
    13ac:	3607cc63          	bltz	a5,1724 <main+0xa98>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    13b0:	36571c63          	bne	a4,t0,1728 <main+0xa9c>
    13b4:	007c0023          	sb	t2,0(s8)
    for (uint32_t i = 0; i < count; ++i) {
    13b8:	001d0d13          	addi	s10,s10,1
    13bc:	00158593          	addi	a1,a1,1
    13c0:	001c0c13          	addi	s8,s8,1
    13c4:	f7ae9ee3          	bne	t4,s10,1340 <main+0x6b4>
    13c8:	cd418793          	addi	a5,gp,-812 # 800004d4 <min_conv_w.1+0xc0>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    13cc:	00008337          	lui	t1,0x8
    13d0:	00130313          	addi	t1,t1,1 # 8001 <__crt0_copy_data_src_begin+0x5141>
    13d4:	00f12023          	sw	a5,0(sp)
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
    13d8:	800037b7          	lui	a5,0x80003
    13dc:	40100493          	li	s1,1025
    13e0:	00040713          	mv	a4,s0
    13e4:	50878d93          	addi	s11,a5,1288 # 80003508 <buf0>
    13e8:	00030793          	mv	a5,t1
    13ec:	000c8c13          	mv	s8,s9
    13f0:	00048413          	mv	s0,s1
    13f4:	000b0313          	mv	t1,s6
    13f8:	00000e93          	li	t4,0
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    13fc:	00200813          	li	a6,2
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1400:	20100d13          	li	s10,513
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    1404:	3b000cb7          	lui	s9,0x3b000
    1408:	01c12e23          	sw	t3,28(sp)
    140c:	00078b13          	mv	s6,a5
    1410:	00070493          	mv	s1,a4
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
    1414:	80001737          	lui	a4,0x80001
    1418:	01b12a23          	sw	s11,20(sp)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    141c:	00181e13          	slli	t3,a6,0x1
    1420:	000d8793          	mv	a5,s11
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
    1424:	50070713          	addi	a4,a4,1280 # 80001500 <buf_skip>
    1428:	00030613          	mv	a2,t1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    142c:	00000593          	li	a1,0
            int8_t v = in[i0 * 2U + c];
    1430:	00078f83          	lb	t6,0(a5)
    1434:	00178f03          	lb	t5,1(a5)
            if (has_next) {
    1438:	24866a63          	bltu	a2,s0,168c <main+0xa00>
            out[pos * 2U + c] = v;
    143c:	01f70023          	sb	t6,0(a4)
    1440:	01e700a3          	sb	t5,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1444:	00158593          	addi	a1,a1,1
    1448:	01c787b3          	add	a5,a5,t3
    144c:	01060633          	add	a2,a2,a6
    1450:	00270713          	addi	a4,a4,2
    1454:	fda59ee3          	bne	a1,s10,1430 <main+0x7a4>
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
    1458:	07c4a703          	lw	a4,124(s1)
    145c:	06c4a283          	lw	t0,108(s1)
    1460:	0704af83          	lw	t6,112(s1)
    1464:	0784af03          	lw	t5,120(s1)
    1468:	0844a783          	lw	a5,132(s1)
    146c:	0884a383          	lw	t2,136(s1)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
    1470:	00040613          	mv	a2,s0
    1474:	000c0593          	mv	a1,s8
    1478:	000d8513          	mv	a0,s11
        LOAD_MIN_QP(qi, 2U); ++qi;
    147c:	00ea2223          	sw	a4,4(s4)
    1480:	01d12623          	sw	t4,12(sp)
    1484:	01c12223          	sw	t3,4(sp)
    1488:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
    148c:	0cf1aa23          	sw	a5,212(gp) # 800008d4 <q_shift>
    1490:	00612823          	sw	t1,16(sp)
    1494:	01012423          	sw	a6,8(sp)
    1498:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
    149c:	01faa223          	sw	t6,4(s5)
    14a0:	0079a223          	sw	t2,4(s3)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
    14a4:	bfcff0ef          	jal	8a0 <preact_relu.constprop.0>
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
    14a8:	0904af83          	lw	t6,144(s1)
    14ac:	0944af03          	lw	t5,148(s1)
    14b0:	09c4a283          	lw	t0,156(s1)
    14b4:	0a04a383          	lw	t2,160(s1)
    14b8:	0a84a083          	lw	ra,168(s1)
    14bc:	0e51a023          	sw	t0,224(gp) # 800008e0 <q_mult>
    14c0:	0c11aa23          	sw	ra,212(gp) # 800008d4 <q_shift>
    14c4:	0ff1a623          	sw	t6,236(gp) # 800008ec <q_bias>
    14c8:	01eaa223          	sw	t5,4(s5)
    14cc:	007a2223          	sw	t2,4(s4)
    14d0:	0ac4a303          	lw	t1,172(s1)
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
    14d4:	00012583          	lw	a1,0(sp)
    14d8:	00000793          	li	a5,0
    14dc:	00100713          	li	a4,1
    14e0:	00040693          	mv	a3,s0
    14e4:	000d8613          	mv	a2,s11
    14e8:	000c0513          	mv	a0,s8
        LOAD_MIN_QP(qi, 2U); ++qi;
    14ec:	0069a223          	sw	t1,4(s3)
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
    14f0:	d10ff0ef          	jal	a00 <conv1d_sw.constprop.0>
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
    14f4:	0b44af83          	lw	t6,180(s1)
    14f8:	0b84af03          	lw	t5,184(s1)
    14fc:	0c04a283          	lw	t0,192(s1)
    1500:	0c44a383          	lw	t2,196(s1)
    1504:	0cc4a083          	lw	ra,204(s1)
    1508:	0c11aa23          	sw	ra,212(gp) # 800008d4 <q_shift>
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
    150c:	00012583          	lw	a1,0(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
    1510:	0ff1a623          	sw	t6,236(gp) # 800008ec <q_bias>
    1514:	01eaa223          	sw	t5,4(s5)
    1518:	0e51a023          	sw	t0,224(gp) # 800008e0 <q_mult>
    151c:	007a2223          	sw	t2,4(s4)
    1520:	0d04a803          	lw	a6,208(s1)
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
    1524:	f8000793          	li	a5,-128
    1528:	00100713          	li	a4,1
    152c:	00040693          	mv	a3,s0
    1530:	000c0613          	mv	a2,s8
    1534:	04058593          	addi	a1,a1,64
    1538:	000d8513          	mv	a0,s11
        LOAD_MIN_QP(qi, 2U); ++qi;
    153c:	0109a223          	sw	a6,4(s3)
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
    1540:	cc0ff0ef          	jal	a00 <conv1d_sw.constprop.0>
    1544:	01012303          	lw	t1,16(sp)
    1548:	00812803          	lw	a6,8(sp)
    154c:	00c12e83          	lw	t4,12(sp)
    1550:	00412e03          	lw	t3,4(sp)
    1554:	000106b7          	lui	a3,0x10
    1558:	000c0793          	mv	a5,s8
    155c:	000d8713          	mv	a4,s11
    1560:	00030593          	mv	a1,t1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1564:	00000613          	li	a2,0
    1568:	fff68893          	addi	a7,a3,-1 # ffff <__crt0_copy_data_src_begin+0xd13f>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    156c:	00078683          	lb	a3,0(a5)
        if (i0 + 1U < len_in) {
    1570:	1685e463          	bltu	a1,s0,16d8 <main+0xa4c>
            out[pos * 2U] = in[i0 * 2U];
    1574:	00d70023          	sb	a3,0(a4)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
    1578:	00178683          	lb	a3,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    157c:	00160613          	addi	a2,a2,1
    1580:	010585b3          	add	a1,a1,a6
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1584:	00d700a3          	sb	a3,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1588:	01c787b3          	add	a5,a5,t3
    158c:	00270713          	addi	a4,a4,2
    1590:	fda61ee3          	bne	a2,s10,156c <main+0x8e0>
    1594:	800017b7          	lui	a5,0x80001
    1598:	000d8593          	mv	a1,s11
    159c:	000c0813          	mv	a6,s8
    15a0:	402d8293          	addi	t0,s11,1026
    15a4:	50078513          	addi	a0,a5,1280 # 80001500 <buf_skip>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    15a8:	45000e37          	lui	t3,0x45000
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    15ac:	08000393          	li	t2,128
    15b0:	07f00093          	li	ra,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    15b4:	00058683          	lb	a3,0(a1)
    15b8:	00050603          	lb	a2,0(a0) # 3b000000 <__neorv32_ram_size+0x3aff0000>
    15bc:	41f6d713          	srai	a4,a3,0x1f
    15c0:	41f65793          	srai	a5,a2,0x1f
    15c4:	01065f93          	srli	t6,a2,0x10
    15c8:	0106df13          	srli	t5,a3,0x10
    15cc:	01079793          	slli	a5,a5,0x10
    15d0:	01071713          	slli	a4,a4,0x10
    15d4:	00ffe7b3          	or	a5,t6,a5
    15d8:	01061613          	slli	a2,a2,0x10
    15dc:	00ef6733          	or	a4,t5,a4
    15e0:	01069693          	slli	a3,a3,0x10
    15e4:	02ccb633          	mulhu	a2,s9,a2
    15e8:	02de36b3          	mulhu	a3,t3,a3
    15ec:	02fc87b3          	mul	a5,s9,a5
    15f0:	02ee0733          	mul	a4,t3,a4
    15f4:	00c787b3          	add	a5,a5,a2
    15f8:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
    15fc:	00e787b3          	add	a5,a5,a4
    1600:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1604:	00f7d713          	srli	a4,a5,0xf
    1608:	0117f6b3          	and	a3,a5,a7
    160c:	00177713          	andi	a4,a4,1
    1610:	0166b6b3          	sltu	a3,a3,s6
    1614:	4107d613          	srai	a2,a5,0x10
    1618:	0016b693          	seqz	a3,a3
    161c:	00c70733          	add	a4,a4,a2
    1620:	0407c863          	bltz	a5,1670 <main+0x9e4>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1624:	04771863          	bne	a4,t2,1674 <main+0x9e8>
    1628:	00180023          	sb	ra,0(a6) # 45000000 <__neorv32_ram_size+0x44ff0000>
    for (uint32_t i = 0; i < count; ++i) {
    162c:	00158593          	addi	a1,a1,1
    1630:	00150513          	addi	a0,a0,1
    1634:	00180813          	addi	a6,a6,1
    1638:	f6559ee3          	bne	a1,t0,15b4 <main+0x928>
    for (uint32_t b = 0; b < 8U; ++b) {
    163c:	00012683          	lw	a3,0(sp)
    1640:	001e8e93          	addi	t4,t4,1
    1644:	00800793          	li	a5,8
    1648:	08068693          	addi	a3,a3,128
    164c:	00d12023          	sw	a3,0(sp)
    1650:	000d8713          	mv	a4,s11
    1654:	06c48493          	addi	s1,s1,108
    1658:	20100413          	li	s0,513
    165c:	000c0d93          	mv	s11,s8
    1660:	12fe8263          	beq	t4,a5,1784 <main+0xaf8>
    1664:	00070c13          	mv	s8,a4
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1668:	00030813          	mv	a6,t1
    166c:	da9ff06f          	j	1414 <main+0x788>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1670:	00c68733          	add	a4,a3,a2
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1674:	00e80023          	sb	a4,0(a6)
    for (uint32_t i = 0; i < count; ++i) {
    1678:	00158593          	addi	a1,a1,1
    167c:	00150513          	addi	a0,a0,1
    1680:	00180813          	addi	a6,a6,1
    1684:	f2b298e3          	bne	t0,a1,15b4 <main+0x928>
    1688:	fb5ff06f          	j	163c <main+0x9b0>
                if (v1 > v) v = v1;
    168c:	0027c683          	lbu	a3,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1690:	00158593          	addi	a1,a1,1
    1694:	01060633          	add	a2,a2,a6
                if (v1 > v) v = v1;
    1698:	01869293          	slli	t0,a3,0x18
    169c:	4182d293          	srai	t0,t0,0x18
    16a0:	00068513          	mv	a0,a3
    16a4:	01f2d463          	bge	t0,t6,16ac <main+0xa20>
    16a8:	000f8513          	mv	a0,t6
    16ac:	0037c683          	lbu	a3,3(a5)
            out[pos * 2U + c] = v;
    16b0:	00a70023          	sb	a0,0(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16b4:	01c787b3          	add	a5,a5,t3
                if (v1 > v) v = v1;
    16b8:	01869513          	slli	a0,a3,0x18
    16bc:	41855513          	srai	a0,a0,0x18
    16c0:	01e55463          	bge	a0,t5,16c8 <main+0xa3c>
    16c4:	000f0693          	mv	a3,t5
            out[pos * 2U + c] = v;
    16c8:	00d700a3          	sb	a3,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16cc:	00270713          	addi	a4,a4,2
    16d0:	d7a590e3          	bne	a1,s10,1430 <main+0x7a4>
    16d4:	d85ff06f          	j	1458 <main+0x7cc>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    16d8:	00278503          	lb	a0,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16dc:	00270713          	addi	a4,a4,2
    16e0:	00160613          	addi	a2,a2,1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    16e4:	00d50533          	add	a0,a0,a3
    16e8:	01f55693          	srli	a3,a0,0x1f
    16ec:	00a686b3          	add	a3,a3,a0
    16f0:	4016d693          	srai	a3,a3,0x1
    16f4:	fed70f23          	sb	a3,-2(a4)
    16f8:	00378683          	lb	a3,3(a5)
    16fc:	00178503          	lb	a0,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1700:	010585b3          	add	a1,a1,a6
    1704:	01c787b3          	add	a5,a5,t3
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1708:	00d50533          	add	a0,a0,a3
    170c:	01f55693          	srli	a3,a0,0x1f
    1710:	00a686b3          	add	a3,a3,a0
    1714:	4016d693          	srai	a3,a3,0x1
    1718:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    171c:	e5a618e3          	bne	a2,s10,156c <main+0x8e0>
    1720:	e75ff06f          	j	1594 <main+0x908>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1724:	00c68733          	add	a4,a3,a2
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1728:	00ec0023          	sb	a4,0(s8)
    for (uint32_t i = 0; i < count; ++i) {
    172c:	001d0d13          	addi	s10,s10,1
    1730:	00158593          	addi	a1,a1,1
    1734:	001c0c13          	addi	s8,s8,1
    1738:	c1ae94e3          	bne	t4,s10,1340 <main+0x6b4>
    173c:	c8dff06f          	j	13c8 <main+0x73c>
                if (v1 > v) v = v1;
    1740:	00274683          	lbu	a3,2(a4)
    1744:	01869f13          	slli	t5,a3,0x18
    1748:	418f5f13          	srai	t5,t5,0x18
    174c:	00068613          	mv	a2,a3
    1750:	01df5463          	bge	t5,t4,1758 <main+0xacc>
    1754:	000e8613          	mv	a2,t4
    1758:	00374683          	lbu	a3,3(a4)
            out[pos * 2U + c] = v;
    175c:	00c78023          	sb	a2,0(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1760:	00470713          	addi	a4,a4,4
                if (v1 > v) v = v1;
    1764:	01869613          	slli	a2,a3,0x18
    1768:	41865613          	srai	a2,a2,0x18
    176c:	00665463          	bge	a2,t1,1774 <main+0xae8>
    1770:	00030693          	mv	a3,t1
            out[pos * 2U + c] = v;
    1774:	00d780a3          	sb	a3,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1778:	00278793          	addi	a5,a5,2
    177c:	acf590e3          	bne	a1,a5,123c <main+0x5b0>
    1780:	ae1ff06f          	j	1260 <main+0x5d4>
    }

    // Head: PreAct ReLU + Dense(1026 -> 3)
    LOAD_MIN_QP(qi, 2U); ++qi;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    1784:	01412c83          	lw	s9,20(sp)
    1788:	01c12e03          	lw	t3,28(sp)
    LOAD_MIN_QP(qi, 2U); ++qi;
    178c:	3d0ba883          	lw	a7,976(s7)
    1790:	3d8ba803          	lw	a6,984(s7)
    1794:	3dcba683          	lw	a3,988(s7)
    1798:	3e4ba703          	lw	a4,996(s7)
    179c:	3e8ba783          	lw	a5,1000(s7)
    17a0:	3ccba303          	lw	t1,972(s7)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    17a4:	20100613          	li	a2,513
    17a8:	000c8593          	mv	a1,s9
    17ac:	000c0513          	mv	a0,s8
    LOAD_MIN_QP(qi, 2U); ++qi;
    17b0:	0e61a623          	sw	t1,236(gp) # 800008ec <q_bias>
    17b4:	01c12023          	sw	t3,0(sp)
    17b8:	011aa223          	sw	a7,4(s5)
    17bc:	0f01a023          	sw	a6,224(gp) # 800008e0 <q_mult>
    17c0:	00da2223          	sw	a3,4(s4)
    17c4:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
    17c8:	00f9a223          	sw	a5,4(s3)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    17cc:	8d4ff0ef          	jal	8a0 <preact_relu.constprop.0>
#elif AFIB_VEC_ACCEL == 1
    preact_relu_mmio_min(regs, p_main, p_next, 513U, 2U);
#else
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
#endif
    LOAD_MIN_QP(qi, 3U); ++qi;
    17d0:	3f0bae83          	lw	t4,1008(s7)
    17d4:	3f4ba883          	lw	a7,1012(s7)
    17d8:	3f8ba803          	lw	a6,1016(s7)
    17dc:	3fcba503          	lw	a0,1020(s7)
    17e0:	400ba583          	lw	a1,1024(s7)
    17e4:	404ba603          	lw	a2,1028(s7)
    17e8:	408ba683          	lw	a3,1032(s7)
    17ec:	40cba703          	lw	a4,1036(s7)
    17f0:	410ba783          	lw	a5,1040(s7)
    for (uint32_t c = 0; c < 3U; ++c) {
    17f4:	00012e03          	lw	t3,0(sp)
    17f8:	00001337          	lui	t1,0x1
    LOAD_MIN_QP(qi, 3U); ++qi;
    17fc:	01daa023          	sw	t4,0(s5)
    1800:	011aa223          	sw	a7,4(s5)
    1804:	010aa423          	sw	a6,8(s5)
    1808:	00aa2023          	sw	a0,0(s4)
    180c:	00ba2223          	sw	a1,4(s4)
    1810:	00ca2423          	sw	a2,8(s4)
    1814:	00d9a023          	sw	a3,0(s3)
    1818:	00e9a223          	sw	a4,4(s3)
    181c:	00f9a423          	sw	a5,8(s3)
    1820:	02810e93          	addi	t4,sp,40
    1824:	0ec18913          	addi	s2,gp,236 # 800008ec <q_bias>
    1828:	0e018493          	addi	s1,gp,224 # 800008e0 <q_mult>
    182c:	0d418893          	addi	a7,gp,212 # 800008d4 <q_shift>
    1830:	00000813          	li	a6,0
    1834:	000c8093          	mv	ra,s9
    1838:	402c8513          	addi	a0,s9,1026 # 3b000402 <__neorv32_ram_size+0x3aff0402>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    183c:	400002b7          	lui	t0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1840:	00100f93          	li	t6,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1844:	f8000f13          	li	t5,-128
    1848:	07f00393          	li	t2,127
    for (uint32_t c = 0; c < 3U; ++c) {
    184c:	c0630313          	addi	t1,t1,-1018 # c06 <conv1d_sw.constprop.0+0x206>
        for (uint32_t i = 0; i < flat_len; ++i)
    1850:	00008793          	mv	a5,ra
    LOAD_MIN_QP(qi, 3U); ++qi;
    1854:	000e0693          	mv	a3,t3
        int32_t sum = 0;
    1858:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    185c:	00078703          	lb	a4,0(a5)
    1860:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    1864:	00178793          	addi	a5,a5,1
    1868:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    186c:	02b70733          	mul	a4,a4,a1
    1870:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1874:	fef514e3          	bne	a0,a5,185c <main+0xbd0>
    const int32_t corrected = raw + q_bias[ch];
    1878:	00092703          	lw	a4,0(s2)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    187c:	0004a783          	lw	a5,0(s1)
    const uint32_t shift = q_shift[ch];
    1880:	0008a983          	lw	s3,0(a7)
    const int32_t corrected = raw + q_bias[ch];
    1884:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1888:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    188c:	013f95b3          	sll	a1,t6,s3
    1890:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1894:	0015d693          	srli	a3,a1,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1898:	f8000413          	li	s0,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    189c:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    18a0:	005707b3          	add	a5,a4,t0
    18a4:	00e7b733          	sltu	a4,a5,a4
    18a8:	01f7d793          	srli	a5,a5,0x1f
    18ac:	00c70733          	add	a4,a4,a2
    18b0:	00171713          	slli	a4,a4,0x1
    18b4:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    18b8:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    18bc:	00f5f5b3          	and	a1,a1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    18c0:	00e68733          	add	a4,a3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    18c4:	00b73733          	sltu	a4,a4,a1
    18c8:	4137d7b3          	sra	a5,a5,s3
    18cc:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    18d0:	01e7ca63          	blt	a5,t5,18e4 <main+0xc58>
    18d4:	07f00413          	li	s0,127
    18d8:	00f3c663          	blt	t2,a5,18e4 <main+0xc58>
    18dc:	01879413          	slli	s0,a5,0x18
    18e0:	41845413          	srai	s0,s0,0x18
        out[c] = requant_sample(sum, c, -128);
    18e4:	008e8023          	sb	s0,0(t4)
    for (uint32_t c = 0; c < 3U; ++c) {
    18e8:	40280813          	addi	a6,a6,1026
    18ec:	001e8e93          	addi	t4,t4,1
    18f0:	00490913          	addi	s2,s2,4
    18f4:	00448493          	addi	s1,s1,4
    18f8:	00488893          	addi	a7,a7,4
    18fc:	402e0e13          	addi	t3,t3,1026 # 45000402 <__neorv32_ram_size+0x44ff0402>
    1900:	f46818e3          	bne	a6,t1,1850 <main+0xbc4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1904:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1908:	02810683          	lb	a3,40(sp)
    190c:	811ca7b7          	lui	a5,0x811ca
    1910:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1914:	0ff6f593          	zext.b	a1,a3
    1918:	01000837          	lui	a6,0x1000
    191c:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1920:	00f5c5b3          	xor	a1,a1,a5
    1924:	030585b3          	mul	a1,a1,a6
    1928:	02910703          	lb	a4,41(sp)
    const uint32_t t_end = cycle();
#undef LOAD_MIN_QP

    const uint32_t total_cycles = t_end - t_start;
    const uint32_t h_final = fnv1a(logits, 3U);
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    192c:	01812883          	lw	a7,24(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1930:	02a10783          	lb	a5,42(sp)
    1934:	0ff77513          	zext.b	a0,a4
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1938:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    193c:	0ff7f313          	zext.b	t1,a5
    1940:	00a5c5b3          	xor	a1,a1,a0
    1944:	030588b3          	mul	a7,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1948:	000035b7          	lui	a1,0x3
    194c:	95458593          	addi	a1,a1,-1708 # 2954 <__fini_array_end>
    1950:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1954:	0068c8b3          	xor	a7,a7,t1
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1958:	03088833          	mul	a6,a7,a6
    195c:	731000ef          	jal	288c <neorv32_uart_printf>
        total_cycles, (int)logits[0], (int)logits[1], (int)logits[2], h_final);
    LOG("END_AFIB_MIN\n");
    1960:	000035b7          	lui	a1,0x3
    1964:	fff50537          	lui	a0,0xfff50
    1968:	97458593          	addi	a1,a1,-1676 # 2974 <__fini_array_end+0x20>
    196c:	721000ef          	jal	288c <neorv32_uart_printf>
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    1970:	06c12083          	lw	ra,108(sp)
    1974:	06812403          	lw	s0,104(sp)
    1978:	06412483          	lw	s1,100(sp)
    197c:	06012903          	lw	s2,96(sp)
    1980:	05c12983          	lw	s3,92(sp)
    1984:	05812a03          	lw	s4,88(sp)
    1988:	05412a83          	lw	s5,84(sp)
    198c:	05012b03          	lw	s6,80(sp)
    1990:	04c12b83          	lw	s7,76(sp)
    1994:	04812c03          	lw	s8,72(sp)
    1998:	04412c83          	lw	s9,68(sp)
    199c:	04012d03          	lw	s10,64(sp)
    19a0:	03c12d83          	lw	s11,60(sp)
    19a4:	00000513          	li	a0,0
    19a8:	07010113          	addi	sp,sp,112
    19ac:	00008067          	ret

000019b0 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    19b0:	000037b7          	lui	a5,0x3
    19b4:	98478793          	addi	a5,a5,-1660 # 2984 <__fini_array_end+0x30>
    19b8:	0047a683          	lw	a3,4(a5)
    19bc:	0087a703          	lw	a4,8(a5)
    19c0:	0007a803          	lw	a6,0(a5)
    19c4:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    19c8:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    19cc:	00d12823          	sw	a3,16(sp)
    19d0:	00e12a23          	sw	a4,20(sp)
    19d4:	00f12c23          	sw	a5,24(sp)
    19d8:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    19dc:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    19e0:	ffe60693          	addi	a3,a2,-2
    19e4:	00e00793          	li	a5,14
    tmp[i] = 0;
    19e8:	02012023          	sw	zero,32(sp)
    19ec:	02012223          	sw	zero,36(sp)
    19f0:	02012423          	sw	zero,40(sp)
    19f4:	02012623          	sw	zero,44(sp)
    19f8:	02012823          	sw	zero,48(sp)
    19fc:	02012a23          	sw	zero,52(sp)
    1a00:	02012c23          	sw	zero,56(sp)
    1a04:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1a08:	03f10713          	addi	a4,sp,63
    1a0c:	04d7e463          	bltu	a5,a3,1a54 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1a10:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1a14:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1a18:	00058693          	mv	a3,a1
    1a1c:	04078793          	addi	a5,a5,64
    1a20:	002787b3          	add	a5,a5,sp
    1a24:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    1a28:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1a2c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1a30:	fec6f0e3          	bgeu	a3,a2,1a10 <neorv32_aux_itoa+0x60>
    1a34:	01c10793          	addi	a5,sp,28
    1a38:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1a3c:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1a40:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1a44:	00070663          	beqz	a4,1a50 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    1a48:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1a4c:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1a50:	fef696e3          	bne	a3,a5,1a3c <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    1a54:	00050023          	sb	zero,0(a0)
}
    1a58:	04010113          	addi	sp,sp,64
    1a5c:	00008067          	ret

00001a60 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1a60:	34011073          	csrw	mscratch,sp
    1a64:	f8010113          	addi	sp,sp,-128
    1a68:	00112223          	sw	ra,4(sp)
    1a6c:	340110f3          	csrrw	ra,mscratch,sp
    1a70:	00112423          	sw	ra,8(sp)
    1a74:	00312623          	sw	gp,12(sp)
    1a78:	00412823          	sw	tp,16(sp)
    1a7c:	00512a23          	sw	t0,20(sp)
    1a80:	00612c23          	sw	t1,24(sp)
    1a84:	00712e23          	sw	t2,28(sp)
    1a88:	02812023          	sw	s0,32(sp)
    1a8c:	02912223          	sw	s1,36(sp)
    1a90:	02a12423          	sw	a0,40(sp)
    1a94:	02b12623          	sw	a1,44(sp)
    1a98:	02c12823          	sw	a2,48(sp)
    1a9c:	02d12a23          	sw	a3,52(sp)
    1aa0:	02e12c23          	sw	a4,56(sp)
    1aa4:	02f12e23          	sw	a5,60(sp)
    1aa8:	05012023          	sw	a6,64(sp)
    1aac:	05112223          	sw	a7,68(sp)
    1ab0:	05212423          	sw	s2,72(sp)
    1ab4:	05312623          	sw	s3,76(sp)
    1ab8:	05412823          	sw	s4,80(sp)
    1abc:	05512a23          	sw	s5,84(sp)
    1ac0:	05612c23          	sw	s6,88(sp)
    1ac4:	05712e23          	sw	s7,92(sp)
    1ac8:	07812023          	sw	s8,96(sp)
    1acc:	07912223          	sw	s9,100(sp)
    1ad0:	07a12423          	sw	s10,104(sp)
    1ad4:	07b12623          	sw	s11,108(sp)
    1ad8:	07c12823          	sw	t3,112(sp)
    1adc:	07d12a23          	sw	t4,116(sp)
    1ae0:	07e12c23          	sw	t5,120(sp)
    1ae4:	07f12e23          	sw	t6,124(sp)
    1ae8:	34202573          	csrr	a0,mcause
    1aec:	01855593          	srli	a1,a0,0x18
    1af0:	01f57613          	andi	a2,a0,31
    1af4:	00261613          	slli	a2,a2,0x2
    1af8:	00b60633          	add	a2,a2,a1
    1afc:	80003517          	auipc	a0,0x80003
    1b00:	a1050513          	addi	a0,a0,-1520 # 8000450c <__neorv32_rte_vector_lut>
    1b04:	00a60633          	add	a2,a2,a0
    1b08:	00062603          	lw	a2,0(a2)
    1b0c:	000600e7          	jalr	a2
    1b10:	34202573          	csrr	a0,mcause
    1b14:	00054c63          	bltz	a0,1b2c <__neorv32_rte_core+0xcc>
    1b18:	00100593          	li	a1,1
    1b1c:	00b50863          	beq	a0,a1,1b2c <__neorv32_rte_core+0xcc>
    1b20:	341025f3          	csrr	a1,mepc
    1b24:	00458513          	addi	a0,a1,4
    1b28:	34151073          	csrw	mepc,a0
    1b2c:	00412083          	lw	ra,4(sp)
    1b30:	00c12183          	lw	gp,12(sp)
    1b34:	01012203          	lw	tp,16(sp)
    1b38:	01412283          	lw	t0,20(sp)
    1b3c:	01812303          	lw	t1,24(sp)
    1b40:	01c12383          	lw	t2,28(sp)
    1b44:	02012403          	lw	s0,32(sp)
    1b48:	02412483          	lw	s1,36(sp)
    1b4c:	02812503          	lw	a0,40(sp)
    1b50:	02c12583          	lw	a1,44(sp)
    1b54:	03012603          	lw	a2,48(sp)
    1b58:	03412683          	lw	a3,52(sp)
    1b5c:	03812703          	lw	a4,56(sp)
    1b60:	03c12783          	lw	a5,60(sp)
    1b64:	04012803          	lw	a6,64(sp)
    1b68:	04412883          	lw	a7,68(sp)
    1b6c:	04812903          	lw	s2,72(sp)
    1b70:	04c12983          	lw	s3,76(sp)
    1b74:	05012a03          	lw	s4,80(sp)
    1b78:	05412a83          	lw	s5,84(sp)
    1b7c:	05812b03          	lw	s6,88(sp)
    1b80:	05c12b83          	lw	s7,92(sp)
    1b84:	06012c03          	lw	s8,96(sp)
    1b88:	06412c83          	lw	s9,100(sp)
    1b8c:	06812d03          	lw	s10,104(sp)
    1b90:	06c12d83          	lw	s11,108(sp)
    1b94:	07012e03          	lw	t3,112(sp)
    1b98:	07412e83          	lw	t4,116(sp)
    1b9c:	07812f03          	lw	t5,120(sp)
    1ba0:	07c12f83          	lw	t6,124(sp)
    1ba4:	00812103          	lw	sp,8(sp)
    1ba8:	30200073          	mret

00001bac <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1bac:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bb0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1bb4:	02112e23          	sw	ra,60(sp)
    1bb8:	02912a23          	sw	s1,52(sp)
    1bbc:	03212823          	sw	s2,48(sp)
    1bc0:	03312623          	sw	s3,44(sp)
    1bc4:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bc8:	00d000ef          	jal	23d4 <neorv32_uart_available>
    1bcc:	0c051463          	bnez	a0,1c94 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1bd0:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1bd4:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bd8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1bdc:	08078e63          	beqz	a5,1c78 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1be0:	7f4000ef          	jal	23d4 <neorv32_uart_available>
    1be4:	0c051263          	bnez	a0,1ca8 <__neorv32_rte_panic+0xfc>
    1be8:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1bec:	00b7d713          	srli	a4,a5,0xb
    1bf0:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bf4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1bf8:	04070263          	beqz	a4,1c3c <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bfc:	7d8000ef          	jal	23d4 <neorv32_uart_available>
    1c00:	0a051e63          	bnez	a0,1cbc <__neorv32_rte_panic+0x110>
    1c04:	34202973          	csrr	s2,mcause
  switch (cause) {
    1c08:	00b00793          	li	a5,11
    1c0c:	0527fa63          	bgeu	a5,s2,1c60 <__neorv32_rte_panic+0xb4>
    1c10:	800007b7          	lui	a5,0x80000
    1c14:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1c18:	00f907b3          	add	a5,s2,a5
    1c1c:	01c00713          	li	a4,28
    1c20:	0af76863          	bltu	a4,a5,1cd0 <__neorv32_rte_panic+0x124>
    1c24:	00003737          	lui	a4,0x3
    1c28:	00279793          	slli	a5,a5,0x2
    1c2c:	cc070713          	addi	a4,a4,-832 # 2cc0 <__fini_array_end+0x36c>
    1c30:	00e787b3          	add	a5,a5,a4
    1c34:	0007a783          	lw	a5,0(a5)
    1c38:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c3c:	798000ef          	jal	23d4 <neorv32_uart_available>
    1c40:	fc0502e3          	beqz	a0,1c04 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c44:	000035b7          	lui	a1,0x3
    1c48:	9cc58593          	addi	a1,a1,-1588 # 29cc <__fini_array_end+0x78>
    1c4c:	fff50537          	lui	a0,0xfff50
    1c50:	06d000ef          	jal	24bc <neorv32_uart_puts>
    1c54:	34202973          	csrr	s2,mcause
  switch (cause) {
    1c58:	00b00793          	li	a5,11
    1c5c:	fb27eae3          	bltu	a5,s2,1c10 <__neorv32_rte_panic+0x64>
    1c60:	00003737          	lui	a4,0x3
    1c64:	00291793          	slli	a5,s2,0x2
    1c68:	d3470713          	addi	a4,a4,-716 # 2d34 <__fini_array_end+0x3e0>
    1c6c:	00e787b3          	add	a5,a5,a4
    1c70:	0007a783          	lw	a5,0(a5)
    1c74:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c78:	75c000ef          	jal	23d4 <neorv32_uart_available>
    1c7c:	f60506e3          	beqz	a0,1be8 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c80:	000035b7          	lui	a1,0x3
    1c84:	9c058593          	addi	a1,a1,-1600 # 29c0 <__fini_array_end+0x6c>
    1c88:	fff50537          	lui	a0,0xfff50
    1c8c:	031000ef          	jal	24bc <neorv32_uart_puts>
}
    1c90:	f59ff06f          	j	1be8 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c94:	000035b7          	lui	a1,0x3
    1c98:	99858593          	addi	a1,a1,-1640 # 2998 <__fini_array_end+0x44>
    1c9c:	fff50537          	lui	a0,0xfff50
    1ca0:	01d000ef          	jal	24bc <neorv32_uart_puts>
}
    1ca4:	f2dff06f          	j	1bd0 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ca8:	000035b7          	lui	a1,0x3
    1cac:	9b458593          	addi	a1,a1,-1612 # 29b4 <__fini_array_end+0x60>
    1cb0:	fff50537          	lui	a0,0xfff50
    1cb4:	009000ef          	jal	24bc <neorv32_uart_puts>
}
    1cb8:	f31ff06f          	j	1be8 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cbc:	000035b7          	lui	a1,0x3
    1cc0:	9c858593          	addi	a1,a1,-1592 # 29c8 <__fini_array_end+0x74>
    1cc4:	fff50537          	lui	a0,0xfff50
    1cc8:	7f4000ef          	jal	24bc <neorv32_uart_puts>
}
    1ccc:	f39ff06f          	j	1c04 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cd0:	fff50537          	lui	a0,0xfff50
    1cd4:	700000ef          	jal	23d4 <neorv32_uart_available>
    1cd8:	64051863          	bnez	a0,2328 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1cdc:	000034b7          	lui	s1,0x3
    1ce0:	cac48493          	addi	s1,s1,-852 # 2cac <__fini_array_end+0x358>
    1ce4:	0004a583          	lw	a1,0(s1)
    1ce8:	0044a603          	lw	a2,4(s1)
    1cec:	0084a683          	lw	a3,8(s1)
    1cf0:	00c4a703          	lw	a4,12(s1)
    1cf4:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cf8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1cfc:	00b12623          	sw	a1,12(sp)
    1d00:	00c12823          	sw	a2,16(sp)
    1d04:	00d12a23          	sw	a3,20(sp)
    1d08:	00e12c23          	sw	a4,24(sp)
    1d0c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d10:	6c4000ef          	jal	23d4 <neorv32_uart_available>
    1d14:	50051c63          	bnez	a0,222c <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1d18:	00100993          	li	s3,1
    1d1c:	0480006f          	j	1d64 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d20:	fff50537          	lui	a0,0xfff50
    1d24:	000034b7          	lui	s1,0x3
    1d28:	6ac000ef          	jal	23d4 <neorv32_uart_available>
    1d2c:	cac48493          	addi	s1,s1,-852 # 2cac <__fini_array_end+0x358>
    1d30:	fe0504e3          	beqz	a0,1d18 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d34:	000035b7          	lui	a1,0x3
    1d38:	a0058593          	addi	a1,a1,-1536 # 2a00 <__fini_array_end+0xac>
    1d3c:	fff50537          	lui	a0,0xfff50
    1d40:	77c000ef          	jal	24bc <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1d44:	00100993          	li	s3,1
    1d48:	01c0006f          	j	1d64 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d4c:	fff50537          	lui	a0,0xfff50
    1d50:	684000ef          	jal	23d4 <neorv32_uart_available>
    1d54:	5e051463          	bnez	a0,233c <__neorv32_rte_panic_halt+0x4a8>
    1d58:	000034b7          	lui	s1,0x3
  uint32_t fatal = 0;
    1d5c:	00000993          	li	s3,0
    1d60:	cac48493          	addi	s1,s1,-852 # 2cac <__fini_array_end+0x358>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d64:	fff50537          	lui	a0,0xfff50
    1d68:	66c000ef          	jal	23d4 <neorv32_uart_available>
    1d6c:	58051063          	bnez	a0,22ec <__neorv32_rte_panic_halt+0x458>
    1d70:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1d74:	0004a583          	lw	a1,0(s1)
    1d78:	0044a603          	lw	a2,4(s1)
    1d7c:	0084a683          	lw	a3,8(s1)
    1d80:	00c4a703          	lw	a4,12(s1)
    1d84:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d88:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1d8c:	00b12623          	sw	a1,12(sp)
    1d90:	00c12823          	sw	a2,16(sp)
    1d94:	00d12a23          	sw	a3,20(sp)
    1d98:	00e12c23          	sw	a4,24(sp)
    1d9c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1da0:	634000ef          	jal	23d4 <neorv32_uart_available>
    1da4:	4e051863          	bnez	a0,2294 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1da8:	fff50537          	lui	a0,0xfff50
    1dac:	628000ef          	jal	23d4 <neorv32_uart_available>
    1db0:	4c051863          	bnez	a0,2280 <__neorv32_rte_panic_halt+0x3ec>
    1db4:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1db8:	0004a583          	lw	a1,0(s1)
    1dbc:	0044a603          	lw	a2,4(s1)
    1dc0:	0084a683          	lw	a3,8(s1)
    1dc4:	00c4a703          	lw	a4,12(s1)
    1dc8:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dcc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1dd0:	00b12623          	sw	a1,12(sp)
    1dd4:	00c12823          	sw	a2,16(sp)
    1dd8:	00d12a23          	sw	a3,20(sp)
    1ddc:	00e12c23          	sw	a4,24(sp)
    1de0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1de4:	5f0000ef          	jal	23d4 <neorv32_uart_available>
    1de8:	02051a63          	bnez	a0,1e1c <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1dec:	08094063          	bltz	s2,1e6c <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1df0:	08099c63          	bnez	s3,1e88 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1df4:	fff50537          	lui	a0,0xfff50
    1df8:	5dc000ef          	jal	23d4 <neorv32_uart_available>
    1dfc:	0a051663          	bnez	a0,1ea8 <__neorv32_rte_panic_halt+0x14>
}
    1e00:	03c12083          	lw	ra,60(sp)
    1e04:	03412483          	lw	s1,52(sp)
    1e08:	03012903          	lw	s2,48(sp)
    1e0c:	02c12983          	lw	s3,44(sp)
    1e10:	02812a03          	lw	s4,40(sp)
    1e14:	04010113          	addi	sp,sp,64
    1e18:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1e1c:	03000593          	li	a1,48
    1e20:	fff50537          	lui	a0,0xfff50
    1e24:	02812c23          	sw	s0,56(sp)
    1e28:	680000ef          	jal	24a8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1e2c:	07800593          	li	a1,120
    1e30:	fff50537          	lui	a0,0xfff50
    1e34:	674000ef          	jal	24a8 <neorv32_uart_putc>
    1e38:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1e3c:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e40:	008a57b3          	srl	a5,s4,s0
    1e44:	00f7f793          	andi	a5,a5,15
    1e48:	02078793          	addi	a5,a5,32
    1e4c:	002787b3          	add	a5,a5,sp
    1e50:	fec7c583          	lbu	a1,-20(a5)
    1e54:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1e58:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e5c:	64c000ef          	jal	24a8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e60:	fe9410e3          	bne	s0,s1,1e40 <__neorv32_rte_panic+0x294>
    1e64:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1e68:	f80954e3          	bgez	s2,1df0 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e6c:	fff50537          	lui	a0,0xfff50
    1e70:	564000ef          	jal	23d4 <neorv32_uart_available>
    1e74:	4a051063          	bnez	a0,2314 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1e78:	00100793          	li	a5,1
    1e7c:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1e80:	3047b073          	csrc	mie,a5
  if (fatal) {
    1e84:	f60988e3          	beqz	s3,1df4 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e88:	fff50537          	lui	a0,0xfff50
    1e8c:	548000ef          	jal	23d4 <neorv32_uart_available>
    1e90:	46051863          	bnez	a0,2300 <__neorv32_rte_panic_halt+0x46c>

00001e94 <__neorv32_rte_panic_halt>:
    asm volatile (
    1e94:	10500073          	wfi
    1e98:	ffdff06f          	j	1e94 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e9c:	fff50537          	lui	a0,0xfff50
    1ea0:	534000ef          	jal	23d4 <neorv32_uart_available>
    1ea4:	f4050ee3          	beqz	a0,1e00 <__neorv32_rte_panic+0x254>
}
    1ea8:	03c12083          	lw	ra,60(sp)
    1eac:	03412483          	lw	s1,52(sp)
    1eb0:	03012903          	lw	s2,48(sp)
    1eb4:	02c12983          	lw	s3,44(sp)
    1eb8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1ebc:	000035b7          	lui	a1,0x3
    1ec0:	c9058593          	addi	a1,a1,-880 # 2c90 <__fini_array_end+0x33c>
    1ec4:	fff50537          	lui	a0,0xfff50
}
    1ec8:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1ecc:	5f00006f          	j	24bc <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ed0:	fff50537          	lui	a0,0xfff50
    1ed4:	500000ef          	jal	23d4 <neorv32_uart_available>
    1ed8:	46051c63          	bnez	a0,2350 <__neorv32_rte_panic_halt+0x4bc>
    1edc:	000034b7          	lui	s1,0x3
    1ee0:	cac48493          	addi	s1,s1,-852 # 2cac <__fini_array_end+0x358>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1ee4:	00100993          	li	s3,1
    1ee8:	e7dff06f          	j	1d64 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1eec:	fff50537          	lui	a0,0xfff50
    1ef0:	4e4000ef          	jal	23d4 <neorv32_uart_available>
    1ef4:	e60502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ef8:	000035b7          	lui	a1,0x3
    1efc:	a6458593          	addi	a1,a1,-1436 # 2a64 <__fini_array_end+0x110>
    1f00:	fff50537          	lui	a0,0xfff50
    1f04:	5b8000ef          	jal	24bc <neorv32_uart_puts>
}
    1f08:	e51ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f0c:	fff50537          	lui	a0,0xfff50
    1f10:	4c4000ef          	jal	23d4 <neorv32_uart_available>
    1f14:	e40502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f18:	000035b7          	lui	a1,0x3
    1f1c:	a8058593          	addi	a1,a1,-1408 # 2a80 <__fini_array_end+0x12c>
    1f20:	fff50537          	lui	a0,0xfff50
    1f24:	598000ef          	jal	24bc <neorv32_uart_puts>
}
    1f28:	e31ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f2c:	fff50537          	lui	a0,0xfff50
    1f30:	4a4000ef          	jal	23d4 <neorv32_uart_available>
    1f34:	e20502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f38:	000035b7          	lui	a1,0x3
    1f3c:	a9458593          	addi	a1,a1,-1388 # 2a94 <__fini_array_end+0x140>
    1f40:	fff50537          	lui	a0,0xfff50
    1f44:	578000ef          	jal	24bc <neorv32_uart_puts>
}
    1f48:	e11ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f4c:	fff50537          	lui	a0,0xfff50
    1f50:	484000ef          	jal	23d4 <neorv32_uart_available>
    1f54:	e00502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f58:	000035b7          	lui	a1,0x3
    1f5c:	ab458593          	addi	a1,a1,-1356 # 2ab4 <__fini_array_end+0x160>
    1f60:	fff50537          	lui	a0,0xfff50
    1f64:	558000ef          	jal	24bc <neorv32_uart_puts>
}
    1f68:	df1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f6c:	fff50537          	lui	a0,0xfff50
    1f70:	464000ef          	jal	23d4 <neorv32_uart_available>
    1f74:	de0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f78:	000035b7          	lui	a1,0x3
    1f7c:	a3858593          	addi	a1,a1,-1480 # 2a38 <__fini_array_end+0xe4>
    1f80:	fff50537          	lui	a0,0xfff50
    1f84:	538000ef          	jal	24bc <neorv32_uart_puts>
}
    1f88:	dd1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f8c:	fff50537          	lui	a0,0xfff50
    1f90:	444000ef          	jal	23d4 <neorv32_uart_available>
    1f94:	dc0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f98:	000035b7          	lui	a1,0x3
    1f9c:	a5058593          	addi	a1,a1,-1456 # 2a50 <__fini_array_end+0xfc>
    1fa0:	fff50537          	lui	a0,0xfff50
    1fa4:	518000ef          	jal	24bc <neorv32_uart_puts>
}
    1fa8:	db1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fac:	fff50537          	lui	a0,0xfff50
    1fb0:	424000ef          	jal	23d4 <neorv32_uart_available>
    1fb4:	da0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fb8:	000035b7          	lui	a1,0x3
    1fbc:	a2058593          	addi	a1,a1,-1504 # 2a20 <__fini_array_end+0xcc>
    1fc0:	fff50537          	lui	a0,0xfff50
    1fc4:	4f8000ef          	jal	24bc <neorv32_uart_puts>
}
    1fc8:	d91ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fcc:	fff50537          	lui	a0,0xfff50
    1fd0:	404000ef          	jal	23d4 <neorv32_uart_available>
    1fd4:	d80502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fd8:	000035b7          	lui	a1,0x3
    1fdc:	b0058593          	addi	a1,a1,-1280 # 2b00 <__fini_array_end+0x1ac>
    1fe0:	fff50537          	lui	a0,0xfff50
    1fe4:	4d8000ef          	jal	24bc <neorv32_uart_puts>
}
    1fe8:	d71ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fec:	fff50537          	lui	a0,0xfff50
    1ff0:	3e4000ef          	jal	23d4 <neorv32_uart_available>
    1ff4:	d60502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ff8:	000035b7          	lui	a1,0x3
    1ffc:	aec58593          	addi	a1,a1,-1300 # 2aec <__fini_array_end+0x198>
    2000:	fff50537          	lui	a0,0xfff50
    2004:	4b8000ef          	jal	24bc <neorv32_uart_puts>
}
    2008:	d51ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    200c:	fff50537          	lui	a0,0xfff50
    2010:	3c4000ef          	jal	23d4 <neorv32_uart_available>
    2014:	d40502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2018:	000035b7          	lui	a1,0x3
    201c:	c1458593          	addi	a1,a1,-1004 # 2c14 <__fini_array_end+0x2c0>
    2020:	fff50537          	lui	a0,0xfff50
    2024:	498000ef          	jal	24bc <neorv32_uart_puts>
}
    2028:	d31ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    202c:	fff50537          	lui	a0,0xfff50
    2030:	3a4000ef          	jal	23d4 <neorv32_uart_available>
    2034:	d20502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2038:	000035b7          	lui	a1,0x3
    203c:	b3c58593          	addi	a1,a1,-1220 # 2b3c <__fini_array_end+0x1e8>
    2040:	fff50537          	lui	a0,0xfff50
    2044:	478000ef          	jal	24bc <neorv32_uart_puts>
}
    2048:	d11ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    204c:	fff50537          	lui	a0,0xfff50
    2050:	384000ef          	jal	23d4 <neorv32_uart_available>
    2054:	d00502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2058:	000035b7          	lui	a1,0x3
    205c:	c0458593          	addi	a1,a1,-1020 # 2c04 <__fini_array_end+0x2b0>
    2060:	fff50537          	lui	a0,0xfff50
    2064:	458000ef          	jal	24bc <neorv32_uart_puts>
}
    2068:	cf1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    206c:	fff50537          	lui	a0,0xfff50
    2070:	364000ef          	jal	23d4 <neorv32_uart_available>
    2074:	ce0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2078:	000035b7          	lui	a1,0x3
    207c:	b2c58593          	addi	a1,a1,-1236 # 2b2c <__fini_array_end+0x1d8>
    2080:	fff50537          	lui	a0,0xfff50
    2084:	438000ef          	jal	24bc <neorv32_uart_puts>
}
    2088:	cd1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    208c:	fff50537          	lui	a0,0xfff50
    2090:	344000ef          	jal	23d4 <neorv32_uart_available>
    2094:	cc0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2098:	000035b7          	lui	a1,0x3
    209c:	b1858593          	addi	a1,a1,-1256 # 2b18 <__fini_array_end+0x1c4>
    20a0:	fff50537          	lui	a0,0xfff50
    20a4:	418000ef          	jal	24bc <neorv32_uart_puts>
}
    20a8:	cb1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20ac:	fff50537          	lui	a0,0xfff50
    20b0:	324000ef          	jal	23d4 <neorv32_uart_available>
    20b4:	ca0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    20b8:	000035b7          	lui	a1,0x3
    20bc:	bf058593          	addi	a1,a1,-1040 # 2bf0 <__fini_array_end+0x29c>
    20c0:	fff50537          	lui	a0,0xfff50
    20c4:	3f8000ef          	jal	24bc <neorv32_uart_puts>
}
    20c8:	c91ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20cc:	fff50537          	lui	a0,0xfff50
    20d0:	304000ef          	jal	23d4 <neorv32_uart_available>
    20d4:	c80502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    20d8:	000035b7          	lui	a1,0x3
    20dc:	be058593          	addi	a1,a1,-1056 # 2be0 <__fini_array_end+0x28c>
    20e0:	fff50537          	lui	a0,0xfff50
    20e4:	3d8000ef          	jal	24bc <neorv32_uart_puts>
}
    20e8:	c71ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20ec:	fff50537          	lui	a0,0xfff50
    20f0:	2e4000ef          	jal	23d4 <neorv32_uart_available>
    20f4:	c60502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    20f8:	000035b7          	lui	a1,0x3
    20fc:	bd058593          	addi	a1,a1,-1072 # 2bd0 <__fini_array_end+0x27c>
    2100:	fff50537          	lui	a0,0xfff50
    2104:	3b8000ef          	jal	24bc <neorv32_uart_puts>
}
    2108:	c51ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    210c:	fff50537          	lui	a0,0xfff50
    2110:	2c4000ef          	jal	23d4 <neorv32_uart_available>
    2114:	c40502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2118:	000035b7          	lui	a1,0x3
    211c:	bc058593          	addi	a1,a1,-1088 # 2bc0 <__fini_array_end+0x26c>
    2120:	fff50537          	lui	a0,0xfff50
    2124:	398000ef          	jal	24bc <neorv32_uart_puts>
}
    2128:	c31ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    212c:	fff50537          	lui	a0,0xfff50
    2130:	2a4000ef          	jal	23d4 <neorv32_uart_available>
    2134:	c20502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2138:	000035b7          	lui	a1,0x3
    213c:	bb058593          	addi	a1,a1,-1104 # 2bb0 <__fini_array_end+0x25c>
    2140:	fff50537          	lui	a0,0xfff50
    2144:	378000ef          	jal	24bc <neorv32_uart_puts>
}
    2148:	c11ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    214c:	fff50537          	lui	a0,0xfff50
    2150:	284000ef          	jal	23d4 <neorv32_uart_available>
    2154:	c00502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2158:	000035b7          	lui	a1,0x3
    215c:	ba058593          	addi	a1,a1,-1120 # 2ba0 <__fini_array_end+0x24c>
    2160:	fff50537          	lui	a0,0xfff50
    2164:	358000ef          	jal	24bc <neorv32_uart_puts>
}
    2168:	bf1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    216c:	fff50537          	lui	a0,0xfff50
    2170:	264000ef          	jal	23d4 <neorv32_uart_available>
    2174:	be0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2178:	000035b7          	lui	a1,0x3
    217c:	b9058593          	addi	a1,a1,-1136 # 2b90 <__fini_array_end+0x23c>
    2180:	fff50537          	lui	a0,0xfff50
    2184:	338000ef          	jal	24bc <neorv32_uart_puts>
}
    2188:	bd1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    218c:	fff50537          	lui	a0,0xfff50
    2190:	244000ef          	jal	23d4 <neorv32_uart_available>
    2194:	bc0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2198:	000035b7          	lui	a1,0x3
    219c:	b8058593          	addi	a1,a1,-1152 # 2b80 <__fini_array_end+0x22c>
    21a0:	fff50537          	lui	a0,0xfff50
    21a4:	318000ef          	jal	24bc <neorv32_uart_puts>
}
    21a8:	bb1ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21ac:	fff50537          	lui	a0,0xfff50
    21b0:	224000ef          	jal	23d4 <neorv32_uart_available>
    21b4:	ba0502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    21b8:	000035b7          	lui	a1,0x3
    21bc:	b6c58593          	addi	a1,a1,-1172 # 2b6c <__fini_array_end+0x218>
    21c0:	fff50537          	lui	a0,0xfff50
    21c4:	2f8000ef          	jal	24bc <neorv32_uart_puts>
}
    21c8:	b91ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21cc:	fff50537          	lui	a0,0xfff50
    21d0:	204000ef          	jal	23d4 <neorv32_uart_available>
    21d4:	b80502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    21d8:	000035b7          	lui	a1,0x3
    21dc:	b5c58593          	addi	a1,a1,-1188 # 2b5c <__fini_array_end+0x208>
    21e0:	fff50537          	lui	a0,0xfff50
    21e4:	2d8000ef          	jal	24bc <neorv32_uart_puts>
}
    21e8:	b71ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21ec:	fff50537          	lui	a0,0xfff50
    21f0:	1e4000ef          	jal	23d4 <neorv32_uart_available>
    21f4:	b60502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    21f8:	000035b7          	lui	a1,0x3
    21fc:	b4c58593          	addi	a1,a1,-1204 # 2b4c <__fini_array_end+0x1f8>
    2200:	fff50537          	lui	a0,0xfff50
    2204:	2b8000ef          	jal	24bc <neorv32_uart_puts>
}
    2208:	b51ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    220c:	fff50537          	lui	a0,0xfff50
    2210:	1c4000ef          	jal	23d4 <neorv32_uart_available>
    2214:	b40502e3          	beqz	a0,1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2218:	000035b7          	lui	a1,0x3
    221c:	ad458593          	addi	a1,a1,-1324 # 2ad4 <__fini_array_end+0x180>
    2220:	fff50537          	lui	a0,0xfff50
    2224:	298000ef          	jal	24bc <neorv32_uart_puts>
}
    2228:	b31ff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    222c:	03000593          	li	a1,48
    2230:	fff50537          	lui	a0,0xfff50
    2234:	02812c23          	sw	s0,56(sp)
    2238:	270000ef          	jal	24a8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    223c:	07800593          	li	a1,120
    2240:	fff50537          	lui	a0,0xfff50
    2244:	264000ef          	jal	24a8 <neorv32_uart_putc>
    2248:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    224c:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2250:	008957b3          	srl	a5,s2,s0
    2254:	00f7f793          	andi	a5,a5,15
    2258:	02078793          	addi	a5,a5,32
    225c:	002787b3          	add	a5,a5,sp
    2260:	fec7c583          	lbu	a1,-20(a5)
    2264:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2268:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    226c:	23c000ef          	jal	24a8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2270:	ff3410e3          	bne	s0,s3,2250 <__neorv32_rte_panic_halt+0x3bc>
    2274:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2278:	00100993          	li	s3,1
    227c:	ae9ff06f          	j	1d64 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    2280:	000035b7          	lui	a1,0x3
    2284:	c4058593          	addi	a1,a1,-960 # 2c40 <__fini_array_end+0x2ec>
    2288:	fff50537          	lui	a0,0xfff50
    228c:	230000ef          	jal	24bc <neorv32_uart_puts>
}
    2290:	b25ff06f          	j	1db4 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2294:	03000593          	li	a1,48
    2298:	fff50537          	lui	a0,0xfff50
    229c:	02812c23          	sw	s0,56(sp)
    22a0:	03512223          	sw	s5,36(sp)
    22a4:	204000ef          	jal	24a8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    22a8:	07800593          	li	a1,120
    22ac:	fff50537          	lui	a0,0xfff50
    22b0:	1f8000ef          	jal	24a8 <neorv32_uart_putc>
    22b4:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    22b8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    22bc:	008a57b3          	srl	a5,s4,s0
    22c0:	00f7f793          	andi	a5,a5,15
    22c4:	02078793          	addi	a5,a5,32
    22c8:	002787b3          	add	a5,a5,sp
    22cc:	fec7c583          	lbu	a1,-20(a5)
    22d0:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    22d4:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    22d8:	1d0000ef          	jal	24a8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    22dc:	ff5410e3          	bne	s0,s5,22bc <__neorv32_rte_panic_halt+0x428>
    22e0:	03812403          	lw	s0,56(sp)
    22e4:	02412a83          	lw	s5,36(sp)
    22e8:	ac1ff06f          	j	1da8 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    22ec:	000035b7          	lui	a1,0x3
    22f0:	c3858593          	addi	a1,a1,-968 # 2c38 <__fini_array_end+0x2e4>
    22f4:	fff50537          	lui	a0,0xfff50
    22f8:	1c4000ef          	jal	24bc <neorv32_uart_puts>
}
    22fc:	a75ff06f          	j	1d70 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    2300:	000035b7          	lui	a1,0x3
    2304:	c6058593          	addi	a1,a1,-928 # 2c60 <__fini_array_end+0x30c>
    2308:	fff50537          	lui	a0,0xfff50
    230c:	1b0000ef          	jal	24bc <neorv32_uart_puts>
}
    2310:	b85ff06f          	j	1e94 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    2314:	000035b7          	lui	a1,0x3
    2318:	c4858593          	addi	a1,a1,-952 # 2c48 <__fini_array_end+0x2f4>
    231c:	fff50537          	lui	a0,0xfff50
    2320:	19c000ef          	jal	24bc <neorv32_uart_puts>
}
    2324:	b55ff06f          	j	1e78 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    2328:	000035b7          	lui	a1,0x3
    232c:	c2458593          	addi	a1,a1,-988 # 2c24 <__fini_array_end+0x2d0>
    2330:	fff50537          	lui	a0,0xfff50
    2334:	188000ef          	jal	24bc <neorv32_uart_puts>
}
    2338:	9a5ff06f          	j	1cdc <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    233c:	000035b7          	lui	a1,0x3
    2340:	9ec58593          	addi	a1,a1,-1556 # 29ec <__fini_array_end+0x98>
    2344:	fff50537          	lui	a0,0xfff50
    2348:	174000ef          	jal	24bc <neorv32_uart_puts>
}
    234c:	a0dff06f          	j	1d58 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2350:	000035b7          	lui	a1,0x3
    2354:	9d058593          	addi	a1,a1,-1584 # 29d0 <__fini_array_end+0x7c>
    2358:	fff50537          	lui	a0,0xfff50
    235c:	160000ef          	jal	24bc <neorv32_uart_puts>
    2360:	b7dff06f          	j	1edc <__neorv32_rte_panic_halt+0x48>

00002364 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2364:	000027b7          	lui	a5,0x2
    2368:	80078793          	addi	a5,a5,-2048 # 1800 <main+0xb74>
    236c:	30079073          	csrw	mstatus,a5
    2370:	00000793          	li	a5,0
    2374:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2378:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    237c:	04079063          	bnez	a5,23bc <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2380:	000025b7          	lui	a1,0x2
    2384:	80004637          	lui	a2,0x80004
    2388:	bac58593          	addi	a1,a1,-1108 # 1bac <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    238c:	00000713          	li	a4,0
    2390:	50c60613          	addi	a2,a2,1292 # 8000450c <__neorv32_rte_vector_lut>
    2394:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2398:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    239c:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    23a0:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    23a4:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    23a8:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    23ac:	00f607b3          	add	a5,a2,a5
    23b0:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    23b4:	00170713          	addi	a4,a4,1
    23b8:	fea710e3          	bne	a4,a0,2398 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    23bc:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    23c0:	000027b7          	lui	a5,0x2
    23c4:	a6078793          	addi	a5,a5,-1440 # 1a60 <__neorv32_rte_core>
    23c8:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    23cc:	30579073          	csrw	mtvec,a5
}
    23d0:	00008067          	ret

000023d4 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    23d4:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    23d8:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    23dc:	02e50463          	beq	a0,a4,2404 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    23e0:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    23e4:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    23e8:	00e78463          	beq	a5,a4,23f0 <neorv32_uart_available+0x1c>
  }
}
    23ec:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    23f0:	fffe07b7          	lui	a5,0xfffe0
    23f4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    23f8:	020007b7          	lui	a5,0x2000
    23fc:	00f57533          	and	a0,a0,a5
}
    2400:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    2404:	fffe07b7          	lui	a5,0xfffe0
    2408:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    240c:	000207b7          	lui	a5,0x20
    2410:	00f57533          	and	a0,a0,a5
    2414:	00008067          	ret

00002418 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    2418:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    241c:	fffe07b7          	lui	a5,0xfffe0
    2420:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    2424:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    2428:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    242c:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    2430:	00000693          	li	a3,0
    2434:	02f77c63          	bgeu	a4,a5,246c <neorv32_uart_setup+0x54>
    2438:	3ff00593          	li	a1,1023
    243c:	0100006f          	j	244c <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    2440:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    2444:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2448:	00f5fe63          	bgeu	a1,a5,2464 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    244c:	ffe68713          	addi	a4,a3,-2
    2450:	ffd77713          	andi	a4,a4,-3
    2454:	fe0716e3          	bnez	a4,2440 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    2458:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    245c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2460:	fef5e6e3          	bltu	a1,a5,244c <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    2464:	00369693          	slli	a3,a3,0x3
    2468:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    246c:	fff78793          	addi	a5,a5,-1
    2470:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2474:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2478:	00679793          	slli	a5,a5,0x6
    247c:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd100>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2480:	00e67733          	and	a4,a2,a4
    2484:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2488:	00b7f7b3          	and	a5,a5,a1
    248c:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2490:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2494:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2498:	00d50463          	beq	a0,a3,24a0 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    249c:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    24a0:	00e52023          	sw	a4,0(a0)
}
    24a4:	00008067          	ret

000024a8 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24a8:	00052783          	lw	a5,0(a0)
    24ac:	00c79713          	slli	a4,a5,0xc
    24b0:	fe075ce3          	bgez	a4,24a8 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24b4:	00b52223          	sw	a1,4(a0)
}
    24b8:	00008067          	ret

000024bc <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    24bc:	0005c683          	lbu	a3,0(a1)
    24c0:	00158613          	addi	a2,a1,1
    24c4:	02068663          	beqz	a3,24f0 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    24c8:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24cc:	00d00813          	li	a6,13
    if (c == '\n') {
    24d0:	02b68263          	beq	a3,a1,24f4 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24d4:	00052783          	lw	a5,0(a0)
    24d8:	00c79713          	slli	a4,a5,0xc
    24dc:	fe075ce3          	bgez	a4,24d4 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24e0:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    24e4:	00064683          	lbu	a3,0(a2)
    24e8:	00160613          	addi	a2,a2,1
    24ec:	fe0692e3          	bnez	a3,24d0 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    24f0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24f4:	00052783          	lw	a5,0(a0)
    24f8:	00c79713          	slli	a4,a5,0xc
    24fc:	fe075ce3          	bgez	a4,24f4 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2500:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2504:	fd1ff06f          	j	24d4 <neorv32_uart_puts+0x18>

00002508 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2508:	fa010113          	addi	sp,sp,-96
    250c:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    2510:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    2514:	00012623          	sw	zero,12(sp)
    2518:	00012823          	sw	zero,16(sp)
    251c:	00012a23          	sw	zero,20(sp)
    2520:	00012c23          	sw	zero,24(sp)
    2524:	00012e23          	sw	zero,28(sp)
    2528:	02012023          	sw	zero,32(sp)
    252c:	02012223          	sw	zero,36(sp)
    2530:	02012423          	sw	zero,40(sp)
    2534:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    2538:	0c070663          	beqz	a4,2604 <neorv32_uart_vprintf+0xfc>
    253c:	05212823          	sw	s2,80(sp)
    2540:	05312623          	sw	s3,76(sp)
    2544:	00003937          	lui	s2,0x3
    2548:	000039b7          	lui	s3,0x3
    254c:	04812c23          	sw	s0,88(sp)
    2550:	04912a23          	sw	s1,84(sp)
    2554:	05412423          	sw	s4,72(sp)
    2558:	05512223          	sw	s5,68(sp)
    255c:	00060813          	mv	a6,a2
    2560:	05612023          	sw	s6,64(sp)
    2564:	03712e23          	sw	s7,60(sp)
    2568:	00050413          	mv	s0,a0
    256c:	00158613          	addi	a2,a1,1
    2570:	02500493          	li	s1,37
    2574:	00a00a93          	li	s5,10
    2578:	dbd90913          	addi	s2,s2,-579 # 2dbd <_ctype_+0x1>
    257c:	00100a13          	li	s4,1
    2580:	d6498993          	addi	s3,s3,-668 # 2d64 <__fini_array_end+0x410>
    if (c == '%') {
    2584:	2a971c63          	bne	a4,s1,283c <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    2588:	0015c783          	lbu	a5,1(a1)
    258c:	00258b13          	addi	s6,a1,2
    2590:	01278733          	add	a4,a5,s2
    2594:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2598:	00377713          	andi	a4,a4,3
    259c:	09470c63          	beq	a4,s4,2634 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    25a0:	02978063          	beq	a5,s1,25c0 <neorv32_uart_vprintf+0xb8>
    25a4:	f9d78713          	addi	a4,a5,-99
    25a8:	01500693          	li	a3,21
    25ac:	06e6e263          	bltu	a3,a4,2610 <neorv32_uart_vprintf+0x108>
    25b0:	00271713          	slli	a4,a4,0x2
    25b4:	01370733          	add	a4,a4,s3
    25b8:	00072703          	lw	a4,0(a4)
    25bc:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25c0:	00042783          	lw	a5,0(s0)
    25c4:	00c79713          	slli	a4,a5,0xc
    25c8:	fe075ce3          	bgez	a4,25c0 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25cc:	02500793          	li	a5,37
    25d0:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    25d4:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    25d8:	0005c703          	lbu	a4,0(a1)
    25dc:	00158613          	addi	a2,a1,1
    25e0:	fa0712e3          	bnez	a4,2584 <neorv32_uart_vprintf+0x7c>
    25e4:	05812403          	lw	s0,88(sp)
    25e8:	05412483          	lw	s1,84(sp)
    25ec:	05012903          	lw	s2,80(sp)
    25f0:	04c12983          	lw	s3,76(sp)
    25f4:	04812a03          	lw	s4,72(sp)
    25f8:	04412a83          	lw	s5,68(sp)
    25fc:	04012b03          	lw	s6,64(sp)
    2600:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2604:	05c12083          	lw	ra,92(sp)
    2608:	06010113          	addi	sp,sp,96
    260c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2610:	00042703          	lw	a4,0(s0)
    2614:	00c71693          	slli	a3,a4,0xc
    2618:	fe06dce3          	bgez	a3,2610 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    261c:	02500713          	li	a4,37
    2620:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2624:	00042703          	lw	a4,0(s0)
    2628:	00c71693          	slli	a3,a4,0xc
    262c:	fe06dce3          	bgez	a3,2624 <neorv32_uart_vprintf+0x11c>
    2630:	fa1ff06f          	j	25d0 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    2634:	02078793          	addi	a5,a5,32
    2638:	0ff7f793          	zext.b	a5,a5
    263c:	f65ff06f          	j	25a0 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2640:	00082583          	lw	a1,0(a6)
    2644:	01000613          	li	a2,16
    2648:	00c10513          	addi	a0,sp,12
    264c:	00480b93          	addi	s7,a6,4
    2650:	b60ff0ef          	jal	19b0 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2654:	00c10513          	addi	a0,sp,12
    2658:	270000ef          	jal	28c8 <strlen>
          while (i--) { // add leading zeros
    265c:	00700693          	li	a3,7
    2660:	00800793          	li	a5,8
    2664:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2668:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    266c:	fff00613          	li	a2,-1
    2670:	00f50e63          	beq	a0,a5,268c <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2674:	00042783          	lw	a5,0(s0)
    2678:	00c79713          	slli	a4,a5,0xc
    267c:	fe075ce3          	bgez	a4,2674 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2680:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2684:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2688:	fec696e3          	bne	a3,a2,2674 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    268c:	00c14683          	lbu	a3,12(sp)
    2690:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    2694:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2698:	00d00513          	li	a0,13
  while ((c = *s++)) {
    269c:	02068263          	beqz	a3,26c0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    26a0:	02b68663          	beq	a3,a1,26cc <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    26a4:	00042783          	lw	a5,0(s0)
    26a8:	00c79713          	slli	a4,a5,0xc
    26ac:	fe075ce3          	bgez	a4,26a4 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    26b0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    26b4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    26b8:	fff64683          	lbu	a3,-1(a2)
    26bc:	fe0692e3          	bnez	a3,26a0 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    26c0:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    26c4:	000b0593          	mv	a1,s6
    26c8:	f11ff06f          	j	25d8 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    26cc:	00042783          	lw	a5,0(s0)
    26d0:	00c79713          	slli	a4,a5,0xc
    26d4:	fe075ce3          	bgez	a4,26cc <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    26d8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    26dc:	fc9ff06f          	j	26a4 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    26e0:	00082583          	lw	a1,0(a6)
    26e4:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    26e8:	1805c463          	bltz	a1,2870 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    26ec:	00a00613          	li	a2,10
    26f0:	00c10513          	addi	a0,sp,12
    26f4:	abcff0ef          	jal	19b0 <neorv32_aux_itoa>
  while ((c = *s++)) {
    26f8:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    26fc:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2700:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2704:	ec068ae3          	beqz	a3,25d8 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2708:	00a00593          	li	a1,10
  while ((c = *s++)) {
    270c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2710:	00d00513          	li	a0,13
    if (c == '\n') {
    2714:	02b68263          	beq	a3,a1,2738 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2718:	00042783          	lw	a5,0(s0)
    271c:	00c79713          	slli	a4,a5,0xc
    2720:	fe075ce3          	bgez	a4,2718 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    2724:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2728:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    272c:	fff64683          	lbu	a3,-1(a2)
    2730:	f80688e3          	beqz	a3,26c0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2734:	feb692e3          	bne	a3,a1,2718 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2738:	00042783          	lw	a5,0(s0)
    273c:	00c79713          	slli	a4,a5,0xc
    2740:	fe075ce3          	bgez	a4,2738 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2744:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2748:	fd1ff06f          	j	2718 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    274c:	00082683          	lw	a3,0(a6)
    2750:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2754:	00042783          	lw	a5,0(s0)
    2758:	00c79713          	slli	a4,a5,0xc
    275c:	fe075ce3          	bgez	a4,2754 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2760:	0ff6f793          	zext.b	a5,a3
    2764:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2768:	000b0593          	mv	a1,s6
}
    276c:	e6dff06f          	j	25d8 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2770:	00082583          	lw	a1,0(a6)
    2774:	00a00613          	li	a2,10
    2778:	00c10513          	addi	a0,sp,12
    277c:	00480b93          	addi	s7,a6,4
    2780:	a30ff0ef          	jal	19b0 <neorv32_aux_itoa>
  while ((c = *s++)) {
    2784:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2788:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    278c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2790:	e40684e3          	beqz	a3,25d8 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2794:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2798:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    279c:	00d00513          	li	a0,13
    if (c == '\n') {
    27a0:	02b68263          	beq	a3,a1,27c4 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    27a4:	00042783          	lw	a5,0(s0)
    27a8:	00c79713          	slli	a4,a5,0xc
    27ac:	fe075ce3          	bgez	a4,27a4 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    27b0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    27b4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    27b8:	fff64683          	lbu	a3,-1(a2)
    27bc:	f00682e3          	beqz	a3,26c0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    27c0:	feb692e3          	bne	a3,a1,27a4 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    27c4:	00042783          	lw	a5,0(s0)
    27c8:	00c79713          	slli	a4,a5,0xc
    27cc:	fe075ce3          	bgez	a4,27c4 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    27d0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    27d4:	fd1ff06f          	j	27a4 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    27d8:	00082503          	lw	a0,0(a6)
    27dc:	00480893          	addi	a7,a6,4
    27e0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    27e4:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    27e8:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    27ec:	00150513          	addi	a0,a0,1
    27f0:	de0684e3          	beqz	a3,25d8 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    27f4:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    27f8:	00d00593          	li	a1,13
    if (c == '\n') {
    27fc:	02c68663          	beq	a3,a2,2828 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2800:	00042783          	lw	a5,0(s0)
    2804:	00c79713          	slli	a4,a5,0xc
    2808:	fe075ce3          	bgez	a4,2800 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    280c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2810:	00054683          	lbu	a3,0(a0)
    2814:	00150513          	addi	a0,a0,1
    2818:	fe0692e3          	bnez	a3,27fc <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    281c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2820:	000b0593          	mv	a1,s6
    2824:	db5ff06f          	j	25d8 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2828:	00042783          	lw	a5,0(s0)
    282c:	00c79713          	slli	a4,a5,0xc
    2830:	fe075ce3          	bgez	a4,2828 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2834:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2838:	fc9ff06f          	j	2800 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    283c:	01570e63          	beq	a4,s5,2858 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2840:	00042783          	lw	a5,0(s0)
    2844:	00c79693          	slli	a3,a5,0xc
    2848:	fe06dce3          	bgez	a3,2840 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    284c:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2850:	00060593          	mv	a1,a2
}
    2854:	d85ff06f          	j	25d8 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2858:	00042783          	lw	a5,0(s0)
    285c:	00c79693          	slli	a3,a5,0xc
    2860:	fe06dce3          	bgez	a3,2858 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2864:	00d00793          	li	a5,13
    2868:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    286c:	fd5ff06f          	j	2840 <neorv32_uart_vprintf+0x338>
            n = -n;
    2870:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2874:	00042783          	lw	a5,0(s0)
    2878:	00c79713          	slli	a4,a5,0xc
    287c:	fe075ce3          	bgez	a4,2874 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2880:	02d00793          	li	a5,45
    2884:	00f42223          	sw	a5,4(s0)
}
    2888:	e65ff06f          	j	26ec <neorv32_uart_vprintf+0x1e4>

0000288c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    288c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2890:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2894:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2898:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    289c:	00112e23          	sw	ra,28(sp)
    28a0:	02d12623          	sw	a3,44(sp)
    28a4:	02e12823          	sw	a4,48(sp)
    28a8:	02f12a23          	sw	a5,52(sp)
    28ac:	03012c23          	sw	a6,56(sp)
    28b0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    28b4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    28b8:	c51ff0ef          	jal	2508 <neorv32_uart_vprintf>
  va_end(args);
}
    28bc:	01c12083          	lw	ra,28(sp)
    28c0:	04010113          	addi	sp,sp,64
    28c4:	00008067          	ret

000028c8 <strlen>:
    28c8:	00357793          	andi	a5,a0,3
    28cc:	00050713          	mv	a4,a0
    28d0:	04079c63          	bnez	a5,2928 <strlen+0x60>
    28d4:	7f7f86b7          	lui	a3,0x7f7f8
    28d8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    28dc:	fff00593          	li	a1,-1
    28e0:	00072603          	lw	a2,0(a4)
    28e4:	00470713          	addi	a4,a4,4
    28e8:	00d677b3          	and	a5,a2,a3
    28ec:	00d787b3          	add	a5,a5,a3
    28f0:	00c7e7b3          	or	a5,a5,a2
    28f4:	00d7e7b3          	or	a5,a5,a3
    28f8:	feb784e3          	beq	a5,a1,28e0 <strlen+0x18>
    28fc:	ffc74683          	lbu	a3,-4(a4)
    2900:	40a707b3          	sub	a5,a4,a0
    2904:	04068463          	beqz	a3,294c <strlen+0x84>
    2908:	ffd74683          	lbu	a3,-3(a4)
    290c:	02068c63          	beqz	a3,2944 <strlen+0x7c>
    2910:	ffe74503          	lbu	a0,-2(a4)
    2914:	00a03533          	snez	a0,a0
    2918:	00f50533          	add	a0,a0,a5
    291c:	ffe50513          	addi	a0,a0,-2
    2920:	00008067          	ret
    2924:	fa0688e3          	beqz	a3,28d4 <strlen+0xc>
    2928:	00074783          	lbu	a5,0(a4)
    292c:	00170713          	addi	a4,a4,1
    2930:	00377693          	andi	a3,a4,3
    2934:	fe0798e3          	bnez	a5,2924 <strlen+0x5c>
    2938:	40a70733          	sub	a4,a4,a0
    293c:	fff70513          	addi	a0,a4,-1
    2940:	00008067          	ret
    2944:	ffd78513          	addi	a0,a5,-3
    2948:	00008067          	ret
    294c:	ffc78513          	addi	a0,a5,-4
    2950:	00008067          	ret
