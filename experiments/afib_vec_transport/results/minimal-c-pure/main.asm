
C:\Users\Fabia\AppData\Local\Temp\afib-vec-c_pure-6ea96d3fbc\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <neorv32_aux_itoa+0x4c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	c9038393          	addi	t2,t2,-880 # 2cc4 <__crt0_copy_data_src_begin>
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
     120:	00002417          	auipc	s0,0x2
     124:	63840413          	addi	s0,s0,1592 # 2758 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	63048493          	addi	s1,s1,1584 # 2758 <__fini_array_end>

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
     148:	b7460613          	addi	a2,a2,-1164 # cb8 <main>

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
     184:	5d840413          	addi	s0,s0,1496 # 2758 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	5d048493          	addi	s1,s1,1488 # 2758 <__fini_array_end>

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

static inline int8_t requant_sample(int32_t raw, uint32_t ch, int32_t clamp_min) {
    const int32_t corrected = raw + q_bias[ch];
    const int64_t product = (int64_t)corrected * q_mult[ch];
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    const uint32_t shift = q_shift[ch];
     1c0:	800007b7          	lui	a5,0x80000
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
}

#ifndef AFIB_DDR2_CNN1
static __attribute__((noinline)) void conv1d_sw(
     1c4:	fb010113          	addi	sp,sp,-80
    const uint32_t shift = q_shift[ch];
     1c8:	00078793          	mv	a5,a5
static __attribute__((noinline)) void conv1d_sw(
     1cc:	05312023          	sw	s3,64(sp)
     1d0:	03412e23          	sw	s4,60(sp)
    const uint32_t shift = q_shift[ch];
     1d4:	0047a983          	lw	s3,4(a5) # 80000004 <q_shift+0x4>
     1d8:	0007aa03          	lw	s4,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     1dc:	00100793          	li	a5,1
     1e0:	014792b3          	sll	t0,a5,s4
     1e4:	013797b3          	sll	a5,a5,s3
     1e8:	fff78e93          	addi	t4,a5,-1
            const int8_t *in_ptr = in + (uint32_t)(first_in + (int32_t)tap) * c_in;
            const int8_t *w_ptr = w + tap * c_in * c_out;
            for (uint32_t ic = 0; ic < c_in; ++ic) {
                const int32_t a = in_ptr[ic];
                for (uint32_t oc = 0; oc < c_out; ++oc)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     1ec:	800007b7          	lui	a5,0x80000
     1f0:	02978793          	addi	a5,a5,41 # 80000029 <w_buf+0x5>
     1f4:	00f12023          	sw	a5,0(sp)
     1f8:	800007b7          	lui	a5,0x80000
     1fc:	02a78793          	addi	a5,a5,42 # 8000002a <w_buf+0x6>
     200:	00f12223          	sw	a5,4(sp)
     204:	800007b7          	lui	a5,0x80000
     208:	02b78793          	addi	a5,a5,43 # 8000002b <w_buf+0x7>
     20c:	00f12423          	sw	a5,8(sp)
     210:	800007b7          	lui	a5,0x80000
     214:	02c78793          	addi	a5,a5,44 # 8000002c <w_buf+0x8>
     218:	00f12623          	sw	a5,12(sp)
     21c:	800007b7          	lui	a5,0x80000
     220:	02d78793          	addi	a5,a5,45 # 8000002d <w_buf+0x9>
     224:	00f12823          	sw	a5,16(sp)
     228:	800007b7          	lui	a5,0x80000
     22c:	02e78793          	addi	a5,a5,46 # 8000002e <w_buf+0xa>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     230:	80000737          	lui	a4,0x80000
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     234:	00f12a23          	sw	a5,20(sp)
     238:	800007b7          	lui	a5,0x80000
    const int32_t corrected = raw + q_bias[ch];
     23c:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     240:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     244:	02f78793          	addi	a5,a5,47 # 8000002f <w_buf+0xb>
static __attribute__((noinline)) void conv1d_sw(
     248:	03812623          	sw	s8,44(sp)
     24c:	03912423          	sw	s9,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     250:	00f12c23          	sw	a5,24(sp)
    const int32_t corrected = raw + q_bias[ch];
     254:	0006ac83          	lw	s9,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     258:	800007b7          	lui	a5,0x80000
    const int64_t product = (int64_t)corrected * q_mult[ch];
     25c:	00072f83          	lw	t6,0(a4)
    const int32_t corrected = raw + q_bias[ch];
     260:	0046ac03          	lw	s8,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     264:	00472f03          	lw	t5,4(a4)
static __attribute__((noinline)) void conv1d_sw(
     268:	04812623          	sw	s0,76(sp)
     26c:	04912423          	sw	s1,72(sp)
     270:	05212223          	sw	s2,68(sp)
     274:	03512c23          	sw	s5,56(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     278:	fff28293          	addi	t0,t0,-1
     27c:	800028b7          	lui	a7,0x80002
     280:	80003837          	lui	a6,0x80003
     284:	80000937          	lui	s2,0x80000
     288:	800004b7          	lui	s1,0x80000
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     28c:	80000437          	lui	s0,0x80000
     290:	800003b7          	lui	t2,0x80000
     294:	80000ab7          	lui	s5,0x80000
     298:	03078793          	addi	a5,a5,48 # 80000030 <w_buf+0xc>
static __attribute__((noinline)) void conv1d_sw(
     29c:	03612a23          	sw	s6,52(sp)
     2a0:	03712823          	sw	s7,48(sp)
     2a4:	03a12223          	sw	s10,36(sp)
     2a8:	03b12023          	sw	s11,32(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2ac:	0012db93          	srli	s7,t0,0x1
     2b0:	001edb13          	srli	s6,t4,0x1
     2b4:	c3088893          	addi	a7,a7,-976 # 80001c30 <buf1>
     2b8:	ff900613          	li	a2,-7
     2bc:	c3480813          	addi	a6,a6,-972 # 80002c34 <buf0>
     2c0:	02490913          	addi	s2,s2,36 # 80000024 <w_buf>
     2c4:	02548493          	addi	s1,s1,37 # 80000025 <w_buf+0x1>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     2c8:	02640413          	addi	s0,s0,38 # 80000026 <w_buf+0x2>
     2cc:	02738393          	addi	t2,t2,39 # 80000027 <w_buf+0x3>
     2d0:	028a8a93          	addi	s5,s5,40 # 80000028 <w_buf+0x4>
     2d4:	00f12e23          	sw	a5,28(sp)
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     2d8:	40c00533          	neg	a0,a2
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     2dc:	01000313          	li	t1,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     2e0:	02064263          	bltz	a2,304 <conv1d_sw.constprop.1+0x144>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     2e4:	00760793          	addi	a5,a2,7
     2e8:	7f800713          	li	a4,2040
     2ec:	00000513          	li	a0,0
     2f0:	01000313          	li	t1,16
     2f4:	00f77863          	bgeu	a4,a5,304 <conv1d_sw.constprop.1+0x144>
     2f8:	00001337          	lui	t1,0x1
     2fc:	80130313          	addi	t1,t1,-2047 # 801 <fill_qparams.constprop.0+0x9>
     300:	40c30333          	sub	t1,t1,a2
            const int8_t *w_ptr = w + tap * c_in * c_out;
     304:	00151693          	slli	a3,a0,0x1
                const int32_t a = in_ptr[ic];
     308:	00a607b3          	add	a5,a2,a0
     30c:	00f807b3          	add	a5,a6,a5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     310:	00d485b3          	add	a1,s1,a3
     314:	00d90733          	add	a4,s2,a3
                const int32_t a = in_ptr[ic];
     318:	00078e03          	lb	t3,0(a5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     31c:	00070703          	lb	a4,0(a4)
     320:	00058783          	lb	a5,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     324:	00150593          	addi	a1,a0,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     328:	03c70733          	mul	a4,a4,t3
     32c:	03c787b3          	mul	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     330:	3c65f463          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                const int32_t a = in_ptr[ic];
     334:	00b605b3          	add	a1,a2,a1
     338:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     33c:	00868d33          	add	s10,a3,s0
     340:	00768e33          	add	t3,a3,t2
                const int32_t a = in_ptr[ic];
     344:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     348:	000d0d03          	lb	s10,0(s10)
     34c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     350:	00250593          	addi	a1,a0,2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     354:	03bd0d33          	mul	s10,s10,s11
     358:	03be0e33          	mul	t3,t3,s11
     35c:	01a70733          	add	a4,a4,s10
     360:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     364:	3865fa63          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     368:	00012e03          	lw	t3,0(sp)
                const int32_t a = in_ptr[ic];
     36c:	00b605b3          	add	a1,a2,a1
     370:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     374:	01568d33          	add	s10,a3,s5
     378:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     37c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     380:	000d0d03          	lb	s10,0(s10)
     384:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     388:	00350593          	addi	a1,a0,3
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     38c:	03bd0d33          	mul	s10,s10,s11
     390:	03be0e33          	mul	t3,t3,s11
     394:	01a70733          	add	a4,a4,s10
     398:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     39c:	3465fe63          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3a0:	00412e03          	lw	t3,4(sp)
                const int32_t a = in_ptr[ic];
     3a4:	00b605b3          	add	a1,a2,a1
     3a8:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3ac:	01c68d33          	add	s10,a3,t3
     3b0:	00812e03          	lw	t3,8(sp)
                const int32_t a = in_ptr[ic];
     3b4:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3b8:	000d0d03          	lb	s10,0(s10)
     3bc:	01c68e33          	add	t3,a3,t3
     3c0:	000e0e03          	lb	t3,0(t3)
     3c4:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3c8:	00450593          	addi	a1,a0,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3cc:	03be0e33          	mul	t3,t3,s11
     3d0:	01a70733          	add	a4,a4,s10
     3d4:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3d8:	3265f063          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3dc:	00c12e03          	lw	t3,12(sp)
                const int32_t a = in_ptr[ic];
     3e0:	00b605b3          	add	a1,a2,a1
     3e4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3e8:	01c68d33          	add	s10,a3,t3
     3ec:	01012e03          	lw	t3,16(sp)
                const int32_t a = in_ptr[ic];
     3f0:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3f4:	000d0d03          	lb	s10,0(s10)
     3f8:	01c68e33          	add	t3,a3,t3
     3fc:	000e0e03          	lb	t3,0(t3)
     400:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     404:	00550593          	addi	a1,a0,5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     408:	03be0e33          	mul	t3,t3,s11
     40c:	01a70733          	add	a4,a4,s10
     410:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     414:	2e65f263          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     418:	01412e03          	lw	t3,20(sp)
                const int32_t a = in_ptr[ic];
     41c:	00b605b3          	add	a1,a2,a1
     420:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     424:	01c68d33          	add	s10,a3,t3
     428:	01812e03          	lw	t3,24(sp)
                const int32_t a = in_ptr[ic];
     42c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     430:	000d0d03          	lb	s10,0(s10)
     434:	01c68e33          	add	t3,a3,t3
     438:	000e0e03          	lb	t3,0(t3)
     43c:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     440:	00650593          	addi	a1,a0,6
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     444:	03be0e33          	mul	t3,t3,s11
     448:	01a70733          	add	a4,a4,s10
     44c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     450:	2a65f463          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     454:	01c12e03          	lw	t3,28(sp)
                const int32_t a = in_ptr[ic];
     458:	00b605b3          	add	a1,a2,a1
     45c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     460:	01c68d33          	add	s10,a3,t3
     464:	80000e37          	lui	t3,0x80000
     468:	031e0e13          	addi	t3,t3,49 # 80000031 <w_buf+0xd>
     46c:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     470:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     474:	000d0d03          	lb	s10,0(s10)
     478:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     47c:	00750593          	addi	a1,a0,7
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     480:	03bd0d33          	mul	s10,s10,s11
     484:	03be0e33          	mul	t3,t3,s11
     488:	01a70733          	add	a4,a4,s10
     48c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     490:	2665f463          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     494:	80000d37          	lui	s10,0x80000
     498:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     49c:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4a0:	032d0d13          	addi	s10,s10,50 # 80000032 <w_buf+0xe>
     4a4:	033e0e13          	addi	t3,t3,51 # 80000033 <w_buf+0xf>
                const int32_t a = in_ptr[ic];
     4a8:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4ac:	01a68d33          	add	s10,a3,s10
     4b0:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     4b4:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4b8:	000d0d03          	lb	s10,0(s10)
     4bc:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4c0:	00850593          	addi	a1,a0,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4c4:	03bd0d33          	mul	s10,s10,s11
     4c8:	03be0e33          	mul	t3,t3,s11
     4cc:	01a70733          	add	a4,a4,s10
     4d0:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4d4:	2265f263          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4d8:	80000d37          	lui	s10,0x80000
     4dc:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     4e0:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4e4:	034d0d13          	addi	s10,s10,52 # 80000034 <w_buf+0x10>
     4e8:	035e0e13          	addi	t3,t3,53 # 80000035 <w_buf+0x11>
                const int32_t a = in_ptr[ic];
     4ec:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4f0:	01a68d33          	add	s10,a3,s10
     4f4:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     4f8:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4fc:	000d0d03          	lb	s10,0(s10)
     500:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     504:	00950593          	addi	a1,a0,9
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     508:	03bd0d33          	mul	s10,s10,s11
     50c:	03be0e33          	mul	t3,t3,s11
     510:	01a70733          	add	a4,a4,s10
     514:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     518:	1e65f063          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     51c:	80000d37          	lui	s10,0x80000
     520:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     524:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     528:	036d0d13          	addi	s10,s10,54 # 80000036 <w_buf+0x12>
     52c:	037e0e13          	addi	t3,t3,55 # 80000037 <w_buf+0x13>
                const int32_t a = in_ptr[ic];
     530:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     534:	01a68d33          	add	s10,a3,s10
     538:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     53c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     540:	000d0d03          	lb	s10,0(s10)
     544:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     548:	00a50593          	addi	a1,a0,10
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     54c:	03bd0d33          	mul	s10,s10,s11
     550:	03be0e33          	mul	t3,t3,s11
     554:	01a70733          	add	a4,a4,s10
     558:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     55c:	1865fe63          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     560:	80000d37          	lui	s10,0x80000
     564:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     568:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     56c:	038d0d13          	addi	s10,s10,56 # 80000038 <w_buf+0x14>
     570:	039e0e13          	addi	t3,t3,57 # 80000039 <w_buf+0x15>
                const int32_t a = in_ptr[ic];
     574:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     578:	01a68d33          	add	s10,a3,s10
     57c:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     580:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     584:	000d0d03          	lb	s10,0(s10)
     588:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     58c:	00b50593          	addi	a1,a0,11
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     590:	03bd0d33          	mul	s10,s10,s11
     594:	03be0e33          	mul	t3,t3,s11
     598:	01a70733          	add	a4,a4,s10
     59c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5a0:	1465fc63          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5a4:	80000d37          	lui	s10,0x80000
     5a8:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     5ac:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5b0:	03ad0d13          	addi	s10,s10,58 # 8000003a <w_buf+0x16>
     5b4:	03be0e13          	addi	t3,t3,59 # 8000003b <w_buf+0x17>
                const int32_t a = in_ptr[ic];
     5b8:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5bc:	01a68d33          	add	s10,a3,s10
     5c0:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     5c4:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5c8:	000d0d03          	lb	s10,0(s10)
     5cc:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5d0:	00c50593          	addi	a1,a0,12
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5d4:	03bd0d33          	mul	s10,s10,s11
     5d8:	03be0e33          	mul	t3,t3,s11
     5dc:	01a70733          	add	a4,a4,s10
     5e0:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5e4:	1065fa63          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5e8:	80000d37          	lui	s10,0x80000
     5ec:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     5f0:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5f4:	03cd0d13          	addi	s10,s10,60 # 8000003c <w_buf+0x18>
     5f8:	03de0e13          	addi	t3,t3,61 # 8000003d <w_buf+0x19>
                const int32_t a = in_ptr[ic];
     5fc:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     600:	01a68d33          	add	s10,a3,s10
     604:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     608:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     60c:	000d0d03          	lb	s10,0(s10)
     610:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     614:	00d50593          	addi	a1,a0,13
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     618:	03bd0d33          	mul	s10,s10,s11
     61c:	03be0e33          	mul	t3,t3,s11
     620:	01a70733          	add	a4,a4,s10
     624:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     628:	0c65f863          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     62c:	80000d37          	lui	s10,0x80000
     630:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     634:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     638:	03ed0d13          	addi	s10,s10,62 # 8000003e <w_buf+0x1a>
     63c:	03fe0e13          	addi	t3,t3,63 # 8000003f <w_buf+0x1b>
                const int32_t a = in_ptr[ic];
     640:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     644:	01a68d33          	add	s10,a3,s10
     648:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     64c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     650:	000d0d03          	lb	s10,0(s10)
     654:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     658:	00e50593          	addi	a1,a0,14
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     65c:	03bd0d33          	mul	s10,s10,s11
     660:	03be0e33          	mul	t3,t3,s11
     664:	01a70733          	add	a4,a4,s10
     668:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     66c:	0865f663          	bgeu	a1,t1,6f8 <conv1d_sw.constprop.1+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     670:	80000d37          	lui	s10,0x80000
     674:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     678:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     67c:	040d0d13          	addi	s10,s10,64 # 80000040 <w_buf+0x1c>
     680:	041e0e13          	addi	t3,t3,65 # 80000041 <w_buf+0x1d>
                const int32_t a = in_ptr[ic];
     684:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     688:	01a68d33          	add	s10,a3,s10
     68c:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     690:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     694:	000d0d03          	lb	s10,0(s10)
     698:	000e0583          	lb	a1,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     69c:	00a03533          	snez	a0,a0
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6a0:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6a4:	00f50513          	addi	a0,a0,15
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6a8:	03b585b3          	mul	a1,a1,s11
     6ac:	01a70733          	add	a4,a4,s10
     6b0:	00b787b3          	add	a5,a5,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6b4:	04657263          	bgeu	a0,t1,6f8 <conv1d_sw.constprop.1+0x538>
                const int32_t a = in_ptr[ic];
     6b8:	80003537          	lui	a0,0x80003
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6bc:	800005b7          	lui	a1,0x80000
     6c0:	80000337          	lui	t1,0x80000
                const int32_t a = in_ptr[ic];
     6c4:	c4350513          	addi	a0,a0,-957 # 80002c43 <buf0+0xf>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6c8:	04258593          	addi	a1,a1,66 # 80000042 <w_buf+0x1e>
     6cc:	04330313          	addi	t1,t1,67 # 80000043 <w_buf+0x1f>
     6d0:	00b685b3          	add	a1,a3,a1
                const int32_t a = in_ptr[ic];
     6d4:	00c50533          	add	a0,a0,a2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6d8:	006686b3          	add	a3,a3,t1
                const int32_t a = in_ptr[ic];
     6dc:	00050503          	lb	a0,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6e0:	00058583          	lb	a1,0(a1)
     6e4:	00068683          	lb	a3,0(a3)
     6e8:	02a585b3          	mul	a1,a1,a0
     6ec:	02a686b3          	mul	a3,a3,a0
     6f0:	00b70733          	add	a4,a4,a1
     6f4:	00d787b3          	add	a5,a5,a3
    const int32_t corrected = raw + q_bias[ch];
     6f8:	00ec8733          	add	a4,s9,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     6fc:	03f705b3          	mul	a1,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     700:	400006b7          	lui	a3,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     704:	00000513          	li	a0,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     708:	03f71733          	mulh	a4,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     70c:	00d586b3          	add	a3,a1,a3
     710:	00b6b5b3          	sltu	a1,a3,a1
     714:	01f6d693          	srli	a3,a3,0x1f
     718:	00e58733          	add	a4,a1,a4
     71c:	00171713          	slli	a4,a4,0x1
     720:	00d766b3          	or	a3,a4,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     724:	01f6d713          	srli	a4,a3,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     728:	00d2f5b3          	and	a1,t0,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     72c:	01770733          	add	a4,a4,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     730:	00b73733          	sltu	a4,a4,a1
     734:	4146d6b3          	sra	a3,a3,s4
     738:	00d70733          	add	a4,a4,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     73c:	00074a63          	bltz	a4,750 <conv1d_sw.constprop.1+0x590>
     740:	07f00513          	li	a0,127
     744:	00e54663          	blt	a0,a4,750 <conv1d_sw.constprop.1+0x590>
     748:	01871513          	slli	a0,a4,0x18
     74c:	41855513          	srai	a0,a0,0x18
    const int32_t corrected = raw + q_bias[ch];
     750:	00fc07b3          	add	a5,s8,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     754:	03e786b3          	mul	a3,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     758:	40000737          	lui	a4,0x40000
            }
        }
        for (uint32_t oc = 0; oc < c_out; ++oc)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     75c:	00a88023          	sb	a0,0(a7)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     760:	00000593          	li	a1,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     764:	03e797b3          	mulh	a5,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     768:	00e68733          	add	a4,a3,a4
     76c:	00d736b3          	sltu	a3,a4,a3
     770:	01f75713          	srli	a4,a4,0x1f
     774:	00f687b3          	add	a5,a3,a5
     778:	00179793          	slli	a5,a5,0x1
     77c:	00e7e733          	or	a4,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     780:	01f75793          	srli	a5,a4,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     784:	00eef6b3          	and	a3,t4,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     788:	016787b3          	add	a5,a5,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     78c:	00d7b7b3          	sltu	a5,a5,a3
     790:	41375733          	sra	a4,a4,s3
     794:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     798:	0007ca63          	bltz	a5,7ac <conv1d_sw.constprop.1+0x5ec>
     79c:	07f00593          	li	a1,127
     7a0:	00f5c663          	blt	a1,a5,7ac <conv1d_sw.constprop.1+0x5ec>
     7a4:	01879593          	slli	a1,a5,0x18
     7a8:	4185d593          	srai	a1,a1,0x18
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     7ac:	00b880a3          	sb	a1,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     7b0:	00160613          	addi	a2,a2,1
     7b4:	7fa00793          	li	a5,2042
     7b8:	00288893          	addi	a7,a7,2
     7bc:	b0f61ee3          	bne	a2,a5,2d8 <conv1d_sw.constprop.1+0x118>
    }
}
     7c0:	04c12403          	lw	s0,76(sp)
     7c4:	04812483          	lw	s1,72(sp)
     7c8:	04412903          	lw	s2,68(sp)
     7cc:	04012983          	lw	s3,64(sp)
     7d0:	03c12a03          	lw	s4,60(sp)
     7d4:	03812a83          	lw	s5,56(sp)
     7d8:	03412b03          	lw	s6,52(sp)
     7dc:	03012b83          	lw	s7,48(sp)
     7e0:	02c12c03          	lw	s8,44(sp)
     7e4:	02812c83          	lw	s9,40(sp)
     7e8:	02412d03          	lw	s10,36(sp)
     7ec:	02012d83          	lw	s11,32(sp)
     7f0:	05010113          	addi	sp,sp,80
     7f4:	00008067          	ret

000007f8 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7f8:	00052703          	lw	a4,0(a0)
     7fc:	001967b7          	lui	a5,0x196
     800:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     804:	02f70733          	mul	a4,a4,a5
     808:	3c6ef6b7          	lui	a3,0x3c6ef
     80c:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     810:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     814:	400008b7          	lui	a7,0x40000
     818:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     81c:	80000837          	lui	a6,0x80000
     820:	00c80813          	addi	a6,a6,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     824:	800005b7          	lui	a1,0x80000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     828:	00d70733          	add	a4,a4,a3
     82c:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     830:	01475713          	srli	a4,a4,0x14
     834:	80070713          	addi	a4,a4,-2048 # 3ffff800 <__neorv32_ram_size+0x3ffef800>
     838:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     83c:	00058593          	mv	a1,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     840:	00d60633          	add	a2,a2,a3
     844:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     848:	00667633          	and	a2,a2,t1
     84c:	01166633          	or	a2,a2,a7
     850:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     854:	00d70733          	add	a4,a4,a3
     858:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     85c:	01875713          	srli	a4,a4,0x18
     860:	00777713          	andi	a4,a4,7
     864:	00570713          	addi	a4,a4,5
     868:	00e5a023          	sw	a4,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     86c:	00d60633          	add	a2,a2,a3
     870:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     874:	01465613          	srli	a2,a2,0x14
     878:	80060613          	addi	a2,a2,-2048
     87c:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     880:	00d70733          	add	a4,a4,a3
     884:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     888:	00677733          	and	a4,a4,t1
     88c:	01176733          	or	a4,a4,a7
     890:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     894:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     898:	0187d713          	srli	a4,a5,0x18
     89c:	00777713          	andi	a4,a4,7
     8a0:	00570713          	addi	a4,a4,5
     8a4:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     8a8:	00f52023          	sw	a5,0(a0)
}
     8ac:	00008067          	ret

000008b0 <preact_relu.constprop.0>:
}
#endif
#endif

static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t pos = 0; pos < len; ++pos) {
     8b0:	16060263          	beqz	a2,a14 <preact_relu.constprop.0+0x164>
    const uint32_t shift = q_shift[ch];
     8b4:	80000737          	lui	a4,0x80000
     8b8:	00070713          	mv	a4,a4
     8bc:	00072f83          	lw	t6,0(a4) # 80000000 <q_shift>
     8c0:	00472f03          	lw	t5,4(a4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8c4:	80000837          	lui	a6,0x80000
     8c8:	00c80813          	addi	a6,a6,12 # 8000000c <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     8cc:	00100713          	li	a4,1
     8d0:	01f71eb3          	sll	t4,a4,t6
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8d4:	00082883          	lw	a7,0(a6)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     8d8:	01e71733          	sll	a4,a4,t5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8dc:	00482803          	lw	a6,4(a6)
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     8e0:	fe010113          	addi	sp,sp,-32
    const int32_t corrected = raw + q_bias[ch];
     8e4:	81818313          	addi	t1,gp,-2024 # 80000018 <q_bias>
     8e8:	00161793          	slli	a5,a2,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     8ec:	fffe8e93          	addi	t4,t4,-1
     8f0:	fff70e13          	addi	t3,a4,-1
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     8f4:	00812e23          	sw	s0,28(sp)
     8f8:	00912c23          	sw	s1,24(sp)
     8fc:	01212a23          	sw	s2,20(sp)
    const int32_t corrected = raw + q_bias[ch];
     900:	00432483          	lw	s1,4(t1)
     904:	00032903          	lw	s2,0(t1)
     908:	00050693          	mv	a3,a0
     90c:	00f50333          	add	t1,a0,a5
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     910:	01312823          	sw	s3,16(sp)
     914:	01412623          	sw	s4,12(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     918:	001ed413          	srli	s0,t4,0x1
     91c:	001e5393          	srli	t2,t3,0x1
     920:	00058613          	mv	a2,a1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     924:	40000537          	lui	a0,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     928:	07f00293          	li	t0,127
        for (uint32_t c = 0; c < ch; ++c)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     92c:	00068783          	lb	a5,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     930:	00000a13          	li	s4,0
     934:	00000593          	li	a1,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     938:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     93c:	012787b3          	add	a5,a5,s2
    const int64_t product = (int64_t)corrected * q_mult[ch];
     940:	03178733          	mul	a4,a5,a7
     944:	031799b3          	mulh	s3,a5,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     948:	00a707b3          	add	a5,a4,a0
     94c:	00e7b733          	sltu	a4,a5,a4
     950:	01f7d793          	srli	a5,a5,0x1f
     954:	01370733          	add	a4,a4,s3
     958:	00171713          	slli	a4,a4,0x1
     95c:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     960:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     964:	00fef9b3          	and	s3,t4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     968:	00870733          	add	a4,a4,s0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     96c:	01373733          	sltu	a4,a4,s3
     970:	41f7d7b3          	sra	a5,a5,t6
     974:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     978:	0007ca63          	bltz	a5,98c <preact_relu.constprop.0+0xdc>
     97c:	07f00a13          	li	s4,127
     980:	00f2c663          	blt	t0,a5,98c <preact_relu.constprop.0+0xdc>
     984:	01879a13          	slli	s4,a5,0x18
     988:	418a5a13          	srai	s4,s4,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     98c:	01460023          	sb	s4,0(a2)
     990:	00168783          	lb	a5,1(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
     994:	00268693          	addi	a3,a3,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     998:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     99c:	009787b3          	add	a5,a5,s1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     9a0:	03078733          	mul	a4,a5,a6
     9a4:	030799b3          	mulh	s3,a5,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     9a8:	00a707b3          	add	a5,a4,a0
     9ac:	00e7b733          	sltu	a4,a5,a4
     9b0:	01f7d793          	srli	a5,a5,0x1f
     9b4:	01370733          	add	a4,a4,s3
     9b8:	00171713          	slli	a4,a4,0x1
     9bc:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     9c0:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     9c4:	00fe79b3          	and	s3,t3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     9c8:	00770733          	add	a4,a4,t2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     9cc:	01373733          	sltu	a4,a4,s3
     9d0:	41e7d7b3          	sra	a5,a5,t5
     9d4:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     9d8:	0007ca63          	bltz	a5,9ec <preact_relu.constprop.0+0x13c>
     9dc:	07f00593          	li	a1,127
     9e0:	00f2c663          	blt	t0,a5,9ec <preact_relu.constprop.0+0x13c>
     9e4:	01879593          	slli	a1,a5,0x18
     9e8:	4185d593          	srai	a1,a1,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     9ec:	00b600a3          	sb	a1,1(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
     9f0:	00260613          	addi	a2,a2,2
     9f4:	f2669ce3          	bne	a3,t1,92c <preact_relu.constprop.0+0x7c>
    }
}
     9f8:	01c12403          	lw	s0,28(sp)
     9fc:	01812483          	lw	s1,24(sp)
     a00:	01412903          	lw	s2,20(sp)
     a04:	01012983          	lw	s3,16(sp)
     a08:	00c12a03          	lw	s4,12(sp)
     a0c:	02010113          	addi	sp,sp,32
     a10:	00008067          	ret
     a14:	00008067          	ret

00000a18 <conv1d_sw.constprop.0>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     a18:	fff68793          	addi	a5,a3,-1
     a1c:	00c787b3          	add	a5,a5,a2
     a20:	02d7d8b3          	divu	a7,a5,a3
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     a24:	28d7e863          	bltu	a5,a3,cb4 <conv1d_sw.constprop.0+0x29c>
    const uint32_t shift = q_shift[ch];
     a28:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) void conv1d_sw(
     a2c:	fb010113          	addi	sp,sp,-80
    const uint32_t shift = q_shift[ch];
     a30:	00078793          	mv	a5,a5
static __attribute__((noinline)) void conv1d_sw(
     a34:	03a12223          	sw	s10,36(sp)
     a38:	03b12023          	sw	s11,32(sp)
    const uint32_t shift = q_shift[ch];
     a3c:	0007ad03          	lw	s10,0(a5) # 80000000 <q_shift>
     a40:	0047ad83          	lw	s11,4(a5)
static __attribute__((noinline)) void conv1d_sw(
     a44:	05212223          	sw	s2,68(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a48:	00100793          	li	a5,1
     a4c:	00070913          	mv	s2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     a50:	80000737          	lui	a4,0x80000
     a54:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
static __attribute__((noinline)) void conv1d_sw(
     a58:	03712823          	sw	s7,48(sp)
     a5c:	00060b93          	mv	s7,a2
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a60:	01a79633          	sll	a2,a5,s10
     a64:	01b797b3          	sll	a5,a5,s11
static __attribute__((noinline)) void conv1d_sw(
     a68:	03512c23          	sw	s5,56(sp)
     a6c:	03612a23          	sw	s6,52(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     a70:	00472a83          	lw	s5,4(a4)
     a74:	00072b03          	lw	s6,0(a4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a78:	fff78713          	addi	a4,a5,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     a7c:	00175793          	srli	a5,a4,0x1
     a80:	00068293          	mv	t0,a3
     a84:	00f12823          	sw	a5,16(sp)
    const int32_t corrected = raw + q_bias[ch];
     a88:	800007b7          	lui	a5,0x80000
     a8c:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     a90:	fff60613          	addi	a2,a2,-1
static __attribute__((noinline)) void conv1d_sw(
     a94:	05312023          	sw	s3,64(sp)
     a98:	02478793          	addi	a5,a5,36 # 80000024 <w_buf>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     a9c:	01891993          	slli	s3,s2,0x18
static __attribute__((noinline)) void conv1d_sw(
     aa0:	04812623          	sw	s0,76(sp)
     aa4:	04912423          	sw	s1,72(sp)
     aa8:	03412e23          	sw	s4,60(sp)
     aac:	03812623          	sw	s8,44(sp)
     ab0:	03912423          	sw	s9,40(sp)
    const int32_t corrected = raw + q_bias[ch];
     ab4:	0046ac03          	lw	s8,4(a3)
     ab8:	0006ac83          	lw	s9,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     abc:	01a12c23          	sw	s10,24(sp)
     ac0:	00050f93          	mv	t6,a0
    const uint32_t threshold = (mask >> 1) + (high < 0);
     ac4:	00165313          	srli	t1,a2,0x1
     ac8:	00058e13          	mv	t3,a1
     acc:	00800413          	li	s0,8
     ad0:	00700493          	li	s1,7
     ad4:	ff900e93          	li	t4,-7
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     ad8:	00000393          	li	t2,0
     adc:	00f12e23          	sw	a5,28(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     ae0:	40000a37          	lui	s4,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     ae4:	4189d993          	srai	s3,s3,0x18
     ae8:	01112a23          	sw	a7,20(sp)
     aec:	00060693          	mv	a3,a2
     af0:	000d8d13          	mv	s10,s11
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     af4:	1a0ec063          	bltz	t4,c94 <conv1d_sw.constprop.0+0x27c>
     af8:	00000813          	li	a6,0
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     afc:	01000d93          	li	s11,16
     b00:	1b745063          	bge	s0,s7,ca0 <conv1d_sw.constprop.0+0x288>
     b04:	01c12783          	lw	a5,28(sp)
     b08:	00281513          	slli	a0,a6,0x2
        int32_t sums[2] = {0, 0};
     b0c:	00000613          	li	a2,0
     b10:	00f50533          	add	a0,a0,a5
     b14:	00712223          	sw	t2,4(sp)
     b18:	00000793          	li	a5,0
     b1c:	01912423          	sw	s9,8(sp)
     b20:	01612623          	sw	s6,12(sp)
            const int8_t *in_ptr = in + (uint32_t)(first_in + (int32_t)tap) * c_in;
     b24:	01d80f33          	add	t5,a6,t4
     b28:	001f1f13          	slli	t5,t5,0x1
                const int32_t a = in_ptr[ic];
     b2c:	01ef8f33          	add	t5,t6,t5
     b30:	000f0b03          	lb	s6,0(t5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b34:	00050883          	lb	a7,0(a0) # 40000000 <__neorv32_ram_size+0x3fff0000>
     b38:	00150583          	lb	a1,1(a0)
                const int32_t a = in_ptr[ic];
     b3c:	001f0383          	lb	t2,1(t5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b40:	036888b3          	mul	a7,a7,s6
     b44:	00250c83          	lb	s9,2(a0)
     b48:	00350f03          	lb	t5,3(a0)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b4c:	00180813          	addi	a6,a6,1
     b50:	00450513          	addi	a0,a0,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b54:	036585b3          	mul	a1,a1,s6
     b58:	00c888b3          	add	a7,a7,a2
     b5c:	027f0f33          	mul	t5,t5,t2
     b60:	00f585b3          	add	a1,a1,a5
     b64:	027c8633          	mul	a2,s9,t2
     b68:	01e587b3          	add	a5,a1,t5
     b6c:	00c88633          	add	a2,a7,a2
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b70:	fbb86ae3          	bltu	a6,s11,b24 <conv1d_sw.constprop.0+0x10c>
    const int32_t corrected = raw + q_bias[ch];
     b74:	00812c83          	lw	s9,8(sp)
     b78:	00412383          	lw	t2,4(sp)
     b7c:	00c12b03          	lw	s6,12(sp)
     b80:	00cc8633          	add	a2,s9,a2
     b84:	00fc07b3          	add	a5,s8,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     b88:	03660833          	mul	a6,a2,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     b8c:	01812583          	lw	a1,24(sp)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     b90:	00098513          	mv	a0,s3
    const int64_t product = (int64_t)corrected * q_mult[ch];
     b94:	036618b3          	mulh	a7,a2,s6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     b98:	01480633          	add	a2,a6,s4
     b9c:	01063833          	sltu	a6,a2,a6
     ba0:	01f65613          	srli	a2,a2,0x1f
     ba4:	01180833          	add	a6,a6,a7
     ba8:	00181813          	slli	a6,a6,0x1
     bac:	00c86633          	or	a2,a6,a2
    const uint32_t threshold = (mask >> 1) + (high < 0);
     bb0:	01f65813          	srli	a6,a2,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     bb4:	00c6f8b3          	and	a7,a3,a2
    const uint32_t threshold = (mask >> 1) + (high < 0);
     bb8:	00680833          	add	a6,a6,t1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     bbc:	01183833          	sltu	a6,a6,a7
     bc0:	40b65633          	sra	a2,a2,a1
     bc4:	00c80633          	add	a2,a6,a2
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     bc8:	01264c63          	blt	a2,s2,be0 <conv1d_sw.constprop.0+0x1c8>
     bcc:	07f00593          	li	a1,127
     bd0:	07f00513          	li	a0,127
     bd4:	00c5c663          	blt	a1,a2,be0 <conv1d_sw.constprop.0+0x1c8>
     bd8:	01861513          	slli	a0,a2,0x18
     bdc:	41855513          	srai	a0,a0,0x18
    const int64_t product = (int64_t)corrected * q_mult[ch];
     be0:	03578633          	mul	a2,a5,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     be4:	01012583          	lw	a1,16(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     be8:	00ae0023          	sb	a0,0(t3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     bec:	00098513          	mv	a0,s3
    const int64_t product = (int64_t)corrected * q_mult[ch];
     bf0:	03579833          	mulh	a6,a5,s5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     bf4:	014607b3          	add	a5,a2,s4
     bf8:	00c7b633          	sltu	a2,a5,a2
     bfc:	01f7d793          	srli	a5,a5,0x1f
     c00:	01060633          	add	a2,a2,a6
     c04:	00161613          	slli	a2,a2,0x1
     c08:	00f667b3          	or	a5,a2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     c0c:	01f7d613          	srli	a2,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     c10:	00f77833          	and	a6,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     c14:	00b60633          	add	a2,a2,a1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     c18:	01063633          	sltu	a2,a2,a6
     c1c:	41a7d7b3          	sra	a5,a5,s10
     c20:	00f607b3          	add	a5,a2,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     c24:	0127cc63          	blt	a5,s2,c3c <conv1d_sw.constprop.0+0x224>
     c28:	07f00613          	li	a2,127
     c2c:	07f00513          	li	a0,127
     c30:	00f64663          	blt	a2,a5,c3c <conv1d_sw.constprop.0+0x224>
     c34:	01879513          	slli	a0,a5,0x18
     c38:	41855513          	srai	a0,a0,0x18
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     c3c:	01412783          	lw	a5,20(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     c40:	00ae00a3          	sb	a0,1(t3)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     c44:	00138393          	addi	t2,t2,1
     c48:	005e8eb3          	add	t4,t4,t0
     c4c:	002e0e13          	addi	t3,t3,2
     c50:	405484b3          	sub	s1,s1,t0
     c54:	00540433          	add	s0,s0,t0
     c58:	e8f3eee3          	bltu	t2,a5,af4 <conv1d_sw.constprop.0+0xdc>
}
     c5c:	04c12403          	lw	s0,76(sp)
     c60:	04812483          	lw	s1,72(sp)
     c64:	04412903          	lw	s2,68(sp)
     c68:	04012983          	lw	s3,64(sp)
     c6c:	03c12a03          	lw	s4,60(sp)
     c70:	03812a83          	lw	s5,56(sp)
     c74:	03412b03          	lw	s6,52(sp)
     c78:	03012b83          	lw	s7,48(sp)
     c7c:	02c12c03          	lw	s8,44(sp)
     c80:	02812c83          	lw	s9,40(sp)
     c84:	02412d03          	lw	s10,36(sp)
     c88:	02012d83          	lw	s11,32(sp)
     c8c:	05010113          	addi	sp,sp,80
     c90:	00008067          	ret
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     c94:	00048813          	mv	a6,s1
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     c98:	01000d93          	li	s11,16
     c9c:	01744463          	blt	s0,s7,ca4 <conv1d_sw.constprop.0+0x28c>
     ca0:	009b8db3          	add	s11,s7,s1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     ca4:	000c0793          	mv	a5,s8
     ca8:	000c8613          	mv	a2,s9
     cac:	e5b86ce3          	bltu	a6,s11,b04 <conv1d_sw.constprop.0+0xec>
     cb0:	ed9ff06f          	j	b88 <conv1d_sw.constprop.0+0x170>
     cb4:	00008067          	ret

00000cb8 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     cb8:	f9010113          	addi	sp,sp,-112
     cbc:	06112623          	sw	ra,108(sp)
     cc0:	06812423          	sw	s0,104(sp)
     cc4:	06912223          	sw	s1,100(sp)
     cc8:	07212023          	sw	s2,96(sp)
     ccc:	05312e23          	sw	s3,92(sp)
     cd0:	05412c23          	sw	s4,88(sp)
     cd4:	05512a23          	sw	s5,84(sp)
     cd8:	05612823          	sw	s6,80(sp)
     cdc:	05712623          	sw	s7,76(sp)
     ce0:	05812423          	sw	s8,72(sp)
     ce4:	05912223          	sw	s9,68(sp)
     ce8:	05a12023          	sw	s10,64(sp)
     cec:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     cf0:	478010ef          	jal	2168 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     cf4:	000055b7          	lui	a1,0x5
     cf8:	00000613          	li	a2,0
     cfc:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x1e3c>
     d00:	fff50537          	lui	a0,0xfff50
     d04:	518010ef          	jal	221c <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     d08:	00100793          	li	a5,1
     d0c:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     d10:	80003ab7          	lui	s5,0x80003
     d14:	00001637          	lui	a2,0x1
     d18:	c34a8493          	addi	s1,s5,-972 # 80002c34 <buf0>
     d1c:	80160613          	addi	a2,a2,-2047 # 801 <fill_qparams.constprop.0+0x9>
     d20:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d24:	00196537          	lui	a0,0x196
     d28:	3c6ef5b7          	lui	a1,0x3c6ef
     d2c:	00c48633          	add	a2,s1,a2
     d30:	c34a8a13          	addi	s4,s5,-972
     d34:	c34a8713          	addi	a4,s5,-972
     d38:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     d3c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     d40:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     d44:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     d48:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d4c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     d50:	0187d693          	srli	a3,a5,0x18
     d54:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     d58:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     d5c:	fee614e3          	bne	a2,a4,d44 <main+0x8c>
     d60:	02f12623          	sw	a5,44(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d64:	b00027f3          	csrr	a5,mcycle
     d68:	80000737          	lui	a4,0x80000
     d6c:	00f12e23          	sw	a5,28(sp)
    for (uint32_t i = 0; i < count; ++i)
     d70:	02c12783          	lw	a5,44(sp)
     d74:	02470e93          	addi	t4,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d78:	001965b7          	lui	a1,0x196
     d7c:	3c6ef637          	lui	a2,0x3c6ef
     d80:	020e8513          	addi	a0,t4,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d84:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d88:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     d8c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     d90:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     d94:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d98:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     d9c:	0187d693          	srli	a3,a5,0x18
     da0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     da4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     da8:	fee514e3          	bne	a0,a4,d90 <main+0xd8>
    int8_t logits[3];

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    fill_i8(w_buf.bytes, KERNEL * 1U * 2U, &rng);
    fill_qparams(2U, &rng);
     dac:	02c10513          	addi	a0,sp,44
     db0:	01d12023          	sw	t4,0(sp)
     db4:	02f12623          	sw	a5,44(sp)
     db8:	a41ff0ef          	jal	7f8 <fill_qparams.constprop.0>
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
     dbc:	c04ff0ef          	jal	1c0 <conv1d_sw.constprop.1>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     dc0:	800017b7          	lui	a5,0x80001
     dc4:	00078693          	mv	a3,a5
     dc8:	00001837          	lui	a6,0x1
            out[pos * 2U + c] = v;
     dcc:	00012e83          	lw	t4,0(sp)
     dd0:	80002b37          	lui	s6,0x80002
     dd4:	c2c78713          	addi	a4,a5,-980 # 80000c2c <buf_skip>
            if (has_next) {
     dd8:	c2c68613          	addi	a2,a3,-980
     ddc:	80280813          	addi	a6,a6,-2046 # 802 <fill_qparams.constprop.0+0xa>
     de0:	000018b7          	lui	a7,0x1
     de4:	00100313          	li	t1,1
            out[pos * 2U + c] = v;
     de8:	00001f37          	lui	t5,0x1
     dec:	c2c68693          	addi	a3,a3,-980
     df0:	01070833          	add	a6,a4,a6
     df4:	c30b0413          	addi	s0,s6,-976 # 80001c30 <buf1>
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
     df8:	c2c78793          	addi	a5,a5,-980
     dfc:	c30b0993          	addi	s3,s6,-976
     e00:	c30b0713          	addi	a4,s6,-976
            if (has_next) {
     e04:	40c30333          	sub	t1,t1,a2
     e08:	80188893          	addi	a7,a7,-2047 # 801 <fill_qparams.constprop.0+0x9>
            out[pos * 2U + c] = v;
     e0c:	01e68f33          	add	t5,a3,t5
            if (has_next) {
     e10:	00f306b3          	add	a3,t1,a5
            int8_t v = in[i0 * 2U + c];
     e14:	00070503          	lb	a0,0(a4)
     e18:	00170583          	lb	a1,1(a4)
            if (has_next) {
     e1c:	15169ae3          	bne	a3,a7,1770 <main+0xab8>
            out[pos * 2U + c] = v;
     e20:	80af0023          	sb	a0,-2048(t5) # 800 <fill_qparams.constprop.0+0x8>
     e24:	00b780a3          	sb	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e28:	00278793          	addi	a5,a5,2
     e2c:	00470713          	addi	a4,a4,4
     e30:	ff0790e3          	bne	a5,a6,e10 <main+0x158>
     e34:	02c12783          	lw	a5,44(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e38:	001965b7          	lui	a1,0x196
     e3c:	3c6ef637          	lui	a2,0x3c6ef
     e40:	040e8913          	addi	s2,t4,64
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
     e44:	000e8713          	mv	a4,t4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e48:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     e4c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     e50:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     e54:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e58:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     e5c:	0187d693          	srli	a3,a5,0x18
     e60:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     e64:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     e68:	fee914e3          	bne	s2,a4,e50 <main+0x198>
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     e6c:	02c10513          	addi	a0,sp,44
     e70:	01d12023          	sw	t4,0(sp)
     e74:	02f12623          	sw	a5,44(sp)
     e78:	981ff0ef          	jal	7f8 <fill_qparams.constprop.0>
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
     e7c:	00001637          	lui	a2,0x1
     e80:	00000713          	li	a4,0
     e84:	80160613          	addi	a2,a2,-2047 # 801 <fill_qparams.constprop.0+0x9>
     e88:	c34a8593          	addi	a1,s5,-972
     e8c:	00100693          	li	a3,1
     e90:	c30b0513          	addi	a0,s6,-976
     e94:	b85ff0ef          	jal	a18 <conv1d_sw.constprop.0>
     e98:	00012e83          	lw	t4,0(sp)
     e9c:	02c12783          	lw	a5,44(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ea0:	001965b7          	lui	a1,0x196
     ea4:	3c6ef637          	lui	a2,0x3c6ef
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
     ea8:	000e8713          	mv	a4,t4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     eac:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     eb0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     eb4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     eb8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ebc:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     ec0:	0187d693          	srli	a3,a5,0x18
     ec4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     ec8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     ecc:	fee914e3          	bne	s2,a4,eb4 <main+0x1fc>
#else
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     ed0:	02c10513          	addi	a0,sp,44
     ed4:	01d12023          	sw	t4,0(sp)
     ed8:	02f12623          	sw	a5,44(sp)
     edc:	91dff0ef          	jal	7f8 <fill_qparams.constprop.0>
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
     ee0:	00001637          	lui	a2,0x1
     ee4:	80160613          	addi	a2,a2,-2047 # 801 <fill_qparams.constprop.0+0x9>
     ee8:	c30b0593          	addi	a1,s6,-976
     eec:	c34a8513          	addi	a0,s5,-972
     ef0:	f8000713          	li	a4,-128
     ef4:	00200693          	li	a3,2
     ef8:	b21ff0ef          	jal	a18 <conv1d_sw.constprop.0>
    for (uint32_t i = 0; i < count; ++i) {
     efc:	00001837          	lui	a6,0x1
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     f00:	00012e83          	lw	t4,0(sp)
     f04:	80280813          	addi	a6,a6,-2046 # 802 <fill_qparams.constprop.0+0xa>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     f08:	000088b7          	lui	a7,0x8
    conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
     f0c:	800017b7          	lui	a5,0x80001
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     f10:	00010337          	lui	t1,0x10
     f14:	01040833          	add	a6,s0,a6
    conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
     f18:	c2c78613          	addi	a2,a5,-980 # 80000c2c <buf_skip>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     f1c:	3b000537          	lui	a0,0x3b000
     f20:	450005b7          	lui	a1,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     f24:	fff30313          	addi	t1,t1,-1 # ffff <__crt0_copy_data_src_begin+0xd33b>
     f28:	00188893          	addi	a7,a7,1 # 8001 <__crt0_copy_data_src_begin+0x533d>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     f2c:	08000e13          	li	t3,128
     f30:	07f00f13          	li	t5,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     f34:	00060f83          	lb	t6,0(a2)
     f38:	00040683          	lb	a3,0(s0)
     f3c:	41ffd793          	srai	a5,t6,0x1f
     f40:	41f6d713          	srai	a4,a3,0x1f
     f44:	010fd393          	srli	t2,t6,0x10
     f48:	0106d293          	srli	t0,a3,0x10
     f4c:	01079793          	slli	a5,a5,0x10
     f50:	01071713          	slli	a4,a4,0x10
     f54:	00f3e7b3          	or	a5,t2,a5
     f58:	010f9f93          	slli	t6,t6,0x10
     f5c:	00e2e733          	or	a4,t0,a4
     f60:	01069693          	slli	a3,a3,0x10
     f64:	03f53fb3          	mulhu	t6,a0,t6
     f68:	02d5b6b3          	mulhu	a3,a1,a3
     f6c:	02f507b3          	mul	a5,a0,a5
     f70:	02e58733          	mul	a4,a1,a4
     f74:	01f787b3          	add	a5,a5,t6
     f78:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     f7c:	00e787b3          	add	a5,a5,a4
     f80:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     f84:	00f7d713          	srli	a4,a5,0xf
     f88:	0067f6b3          	and	a3,a5,t1
     f8c:	00177713          	andi	a4,a4,1
     f90:	0116b6b3          	sltu	a3,a3,a7
     f94:	4107df93          	srai	t6,a5,0x10
     f98:	0016b693          	seqz	a3,a3
     f9c:	01f70733          	add	a4,a4,t6
     fa0:	7a07ca63          	bltz	a5,1754 <main+0xa9c>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     fa4:	7bc71a63          	bne	a4,t3,1758 <main+0xaa0>
     fa8:	01e48023          	sb	t5,0(s1)
    for (uint32_t i = 0; i < count; ++i) {
     fac:	00140413          	addi	s0,s0,1
     fb0:	00160613          	addi	a2,a2,1
     fb4:	00148493          	addi	s1,s1,1
     fb8:	f6881ee3          	bne	a6,s0,f34 <main+0x27c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fbc:	c34a8793          	addi	a5,s5,-972
     fc0:	02c12b03          	lw	s6,44(sp)
     fc4:	01412223          	sw	s4,4(sp)
     fc8:	00f12423          	sw	a5,8(sp)
     fcc:	001964b7          	lui	s1,0x196
     fd0:	3c6ef437          	lui	s0,0x3c6ef
     fd4:	81818d13          	addi	s10,gp,-2024 # 80000018 <q_bias>
     fd8:	00412583          	lw	a1,4(sp)
     fdc:	800007b7          	lui	a5,0x80000
     fe0:	00200a13          	li	s4,2
     fe4:	35f40413          	addi	s0,s0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     fe8:	40000db7          	lui	s11,0x40000
     fec:	00c78c93          	addi	s9,a5,12 # 8000000c <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ff0:	60d48493          	addi	s1,s1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     ff4:	800007b7          	lui	a5,0x80000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     ff8:	00010bb7          	lui	s7,0x10
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ffc:	01312023          	sw	s3,0(sp)
    1000:	000b0e13          	mv	t3,s6
    1004:	40100613          	li	a2,1025
    1008:	00040b13          	mv	s6,s0
    100c:	00012823          	sw	zero,16(sp)
    1010:	000a0413          	mv	s0,s4
    1014:	00078c13          	mv	s8,a5
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1018:	20100a93          	li	s5,513
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    101c:	fffd8993          	addi	s3,s11,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1020:	fffb8b93          	addi	s7,s7,-1 # ffff <__crt0_copy_data_src_begin+0xd33b>
    1024:	01d12623          	sw	t4,12(sp)
    1028:	00048a13          	mv	s4,s1
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    102c:	800017b7          	lui	a5,0x80001
    1030:	00141493          	slli	s1,s0,0x1
    1034:	c2c78513          	addi	a0,a5,-980 # 80000c2c <buf_skip>
    1038:	00100313          	li	t1,1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    103c:	00000e93          	li	t4,0
            int8_t v = in[i0 * 2U + c];
    1040:	00058803          	lb	a6,0(a1) # 45000000 <__neorv32_ram_size+0x44ff0000>
    1044:	00158683          	lb	a3,1(a1)
            if (has_next) {
    1048:	66c36a63          	bltu	t1,a2,16bc <main+0xa04>
            out[pos * 2U + c] = v;
    104c:	01050023          	sb	a6,0(a0) # 3b000000 <__neorv32_ram_size+0x3aff0000>
    1050:	00d500a3          	sb	a3,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1054:	001e8e93          	addi	t4,t4,1
    1058:	009585b3          	add	a1,a1,s1
    105c:	00830333          	add	t1,t1,s0
    1060:	00250513          	addi	a0,a0,2
    1064:	fd5e9ee3          	bne	t4,s5,1040 <main+0x388>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1068:	034e0e33          	mul	t3,t3,s4
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        fill_qparams(2U, &rng);
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
    106c:	00012583          	lw	a1,0(sp)
    1070:	00812503          	lw	a0,8(sp)
    1074:	00c12c23          	sw	a2,24(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1078:	016e0e33          	add	t3,t3,s6
    107c:	034e0733          	mul	a4,t3,s4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1080:	014e5e13          	srli	t3,t3,0x14
    1084:	800e0e13          	addi	t3,t3,-2048
    1088:	01cd2023          	sw	t3,0(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    108c:	01670733          	add	a4,a4,s6
    1090:	034707b3          	mul	a5,a4,s4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1094:	01377733          	and	a4,a4,s3
    1098:	01b76733          	or	a4,a4,s11
    109c:	00eca023          	sw	a4,0(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10a0:	016787b3          	add	a5,a5,s6
    10a4:	03478733          	mul	a4,a5,s4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10a8:	0187d793          	srli	a5,a5,0x18
    10ac:	0077f793          	andi	a5,a5,7
    10b0:	00578793          	addi	a5,a5,5
    10b4:	00fc2023          	sw	a5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10b8:	016707b3          	add	a5,a4,s6
    10bc:	03478733          	mul	a4,a5,s4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10c0:	0147d793          	srli	a5,a5,0x14
    10c4:	80078793          	addi	a5,a5,-2048
    10c8:	00fd2223          	sw	a5,4(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10cc:	01670733          	add	a4,a4,s6
    10d0:	034707b3          	mul	a5,a4,s4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10d4:	01377733          	and	a4,a4,s3
    10d8:	01b76733          	or	a4,a4,s11
    10dc:	00eca223          	sw	a4,4(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10e0:	016787b3          	add	a5,a5,s6
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10e4:	0187d713          	srli	a4,a5,0x18
    10e8:	00777713          	andi	a4,a4,7
    10ec:	00570713          	addi	a4,a4,5
    10f0:	00f12a23          	sw	a5,20(sp)
    10f4:	00ec2223          	sw	a4,4(s8)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
    10f8:	fb8ff0ef          	jal	8b0 <preact_relu.constprop.0>
    10fc:	00c12703          	lw	a4,12(sp)
    1100:	01412783          	lw	a5,20(sp)
    1104:	01812603          	lw	a2,24(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1108:	034787b3          	mul	a5,a5,s4
    for (uint32_t i = 0; i < count; ++i)
    110c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1110:	016787b3          	add	a5,a5,s6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1114:	0187d693          	srli	a3,a5,0x18
    1118:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    111c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1120:	fee914e3          	bne	s2,a4,1108 <main+0x450>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1124:	034787b3          	mul	a5,a5,s4
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
#endif
        fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
        fill_qparams(2U, &rng);
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
    1128:	00812583          	lw	a1,8(sp)
    112c:	00012503          	lw	a0,0(sp)
    1130:	00000713          	li	a4,0
    1134:	00100693          	li	a3,1
    1138:	00c12c23          	sw	a2,24(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    113c:	016787b3          	add	a5,a5,s6
    1140:	03478333          	mul	t1,a5,s4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1144:	0147d793          	srli	a5,a5,0x14
    1148:	80078793          	addi	a5,a5,-2048
    114c:	00fd2023          	sw	a5,0(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1150:	01630333          	add	t1,t1,s6
    1154:	034307b3          	mul	a5,t1,s4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1158:	01337333          	and	t1,t1,s3
    115c:	01b36333          	or	t1,t1,s11
    1160:	006ca023          	sw	t1,0(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1164:	016787b3          	add	a5,a5,s6
    1168:	03478333          	mul	t1,a5,s4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    116c:	0187d793          	srli	a5,a5,0x18
    1170:	0077f793          	andi	a5,a5,7
    1174:	00578793          	addi	a5,a5,5
    1178:	00fc2023          	sw	a5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    117c:	016307b3          	add	a5,t1,s6
    1180:	03478333          	mul	t1,a5,s4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1184:	0147d793          	srli	a5,a5,0x14
    1188:	80078793          	addi	a5,a5,-2048
    118c:	00fd2223          	sw	a5,4(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1190:	01630333          	add	t1,t1,s6
    1194:	034307b3          	mul	a5,t1,s4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1198:	01337333          	and	t1,t1,s3
    119c:	01b36333          	or	t1,t1,s11
    11a0:	006ca223          	sw	t1,4(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11a4:	016787b3          	add	a5,a5,s6
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    11a8:	0187d313          	srli	t1,a5,0x18
    11ac:	00737313          	andi	t1,t1,7
    11b0:	00530313          	addi	t1,t1,5
    11b4:	00f12a23          	sw	a5,20(sp)
    11b8:	006c2223          	sw	t1,4(s8)
        conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
    11bc:	85dff0ef          	jal	a18 <conv1d_sw.constprop.0>
    11c0:	00c12703          	lw	a4,12(sp)
    11c4:	01412783          	lw	a5,20(sp)
    11c8:	01812603          	lw	a2,24(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11cc:	034787b3          	mul	a5,a5,s4
    for (uint32_t i = 0; i < count; ++i)
    11d0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11d4:	016787b3          	add	a5,a5,s6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    11d8:	0187d693          	srli	a3,a5,0x18
    11dc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    11e0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    11e4:	fee914e3          	bne	s2,a4,11cc <main+0x514>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11e8:	034787b3          	mul	a5,a5,s4
        if (conv1d_hw_min(regs, p_next, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
#endif
        fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
        fill_qparams(2U, &rng);
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
    11ec:	00012583          	lw	a1,0(sp)
    11f0:	00812503          	lw	a0,8(sp)
    11f4:	f8000713          	li	a4,-128
    11f8:	00100693          	li	a3,1
    11fc:	00c12c23          	sw	a2,24(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1200:	016787b3          	add	a5,a5,s6
    1204:	03478333          	mul	t1,a5,s4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1208:	0147d793          	srli	a5,a5,0x14
    120c:	80078793          	addi	a5,a5,-2048
    1210:	00fd2023          	sw	a5,0(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1214:	01630333          	add	t1,t1,s6
    1218:	034307b3          	mul	a5,t1,s4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    121c:	01337333          	and	t1,t1,s3
    1220:	01b36333          	or	t1,t1,s11
    1224:	006ca023          	sw	t1,0(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1228:	016787b3          	add	a5,a5,s6
    122c:	03478333          	mul	t1,a5,s4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1230:	0187d793          	srli	a5,a5,0x18
    1234:	0077f793          	andi	a5,a5,7
    1238:	00578793          	addi	a5,a5,5
    123c:	00fc2023          	sw	a5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1240:	01630333          	add	t1,t1,s6
    1244:	034307b3          	mul	a5,t1,s4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1248:	01435313          	srli	t1,t1,0x14
    124c:	80030313          	addi	t1,t1,-2048
    1250:	006d2223          	sw	t1,4(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1254:	016787b3          	add	a5,a5,s6
    1258:	03478e33          	mul	t3,a5,s4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    125c:	0137f7b3          	and	a5,a5,s3
    1260:	01b7e7b3          	or	a5,a5,s11
    1264:	00fca223          	sw	a5,4(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1268:	016e0e33          	add	t3,t3,s6
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    126c:	018e5793          	srli	a5,t3,0x18
    1270:	0077f793          	andi	a5,a5,7
    1274:	00578793          	addi	a5,a5,5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1278:	03c12623          	sw	t3,44(sp)
    127c:	01c12a23          	sw	t3,20(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1280:	00fc2223          	sw	a5,4(s8)
        conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
    1284:	f94ff0ef          	jal	a18 <conv1d_sw.constprop.0>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1288:	00012703          	lw	a4,0(sp)
    128c:	00412683          	lw	a3,4(sp)
    1290:	01412e03          	lw	t3,20(sp)
    1294:	01812603          	lw	a2,24(sp)
        conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
    1298:	00100513          	li	a0,1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    129c:	00000593          	li	a1,0
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    12a0:	00070783          	lb	a5,0(a4)
        if (i0 + 1U < len_in) {
    12a4:	46c56263          	bltu	a0,a2,1708 <main+0xa50>
            out[pos * 2U] = in[i0 * 2U];
    12a8:	00f68023          	sb	a5,0(a3)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
    12ac:	00170783          	lb	a5,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    12b0:	00158593          	addi	a1,a1,1
    12b4:	00850533          	add	a0,a0,s0
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    12b8:	00f680a3          	sb	a5,1(a3)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    12bc:	00970733          	add	a4,a4,s1
    12c0:	00268693          	addi	a3,a3,2
    12c4:	fd559ee3          	bne	a1,s5,12a0 <main+0x5e8>
    for (uint32_t i = 0; i < count; ++i) {
    12c8:	00412783          	lw	a5,4(sp)
    12cc:	00012803          	lw	a6,0(sp)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    12d0:	00008fb7          	lui	t6,0x8
    12d4:	00078593          	mv	a1,a5
    12d8:	40278293          	addi	t0,a5,1026
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    12dc:	800017b7          	lui	a5,0x80001
    12e0:	c2c78513          	addi	a0,a5,-980 # 80000c2c <buf_skip>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    12e4:	3b000337          	lui	t1,0x3b000
    12e8:	450008b7          	lui	a7,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    12ec:	001f8f93          	addi	t6,t6,1 # 8001 <__crt0_copy_data_src_begin+0x533d>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    12f0:	08000393          	li	t2,128
    12f4:	07f00093          	li	ra,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
    12f8:	00058683          	lb	a3,0(a1)
    12fc:	00050603          	lb	a2,0(a0)
    1300:	41f6d713          	srai	a4,a3,0x1f
    1304:	41f65793          	srai	a5,a2,0x1f
    1308:	01065f13          	srli	t5,a2,0x10
    130c:	0106de93          	srli	t4,a3,0x10
    1310:	01079793          	slli	a5,a5,0x10
    1314:	01071713          	slli	a4,a4,0x10
    1318:	00ff67b3          	or	a5,t5,a5
    131c:	01061613          	slli	a2,a2,0x10
    1320:	00eee733          	or	a4,t4,a4
    1324:	01069693          	slli	a3,a3,0x10
    1328:	02c33633          	mulhu	a2,t1,a2
    132c:	02d8b6b3          	mulhu	a3,a7,a3
    1330:	02f307b3          	mul	a5,t1,a5
    1334:	02e88733          	mul	a4,a7,a4
    1338:	00c787b3          	add	a5,a5,a2
    133c:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
    1340:	00e787b3          	add	a5,a5,a4
    1344:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1348:	00f7d713          	srli	a4,a5,0xf
    134c:	0177f6b3          	and	a3,a5,s7
    1350:	00177713          	andi	a4,a4,1
    1354:	01f6b6b3          	sltu	a3,a3,t6
    1358:	4107d613          	srai	a2,a5,0x10
    135c:	0016b693          	seqz	a3,a3
    1360:	00c70733          	add	a4,a4,a2
    1364:	0407cc63          	bltz	a5,13bc <main+0x704>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1368:	04771c63          	bne	a4,t2,13c0 <main+0x708>
    136c:	00180023          	sb	ra,0(a6)
    for (uint32_t i = 0; i < count; ++i) {
    1370:	00158593          	addi	a1,a1,1
    1374:	00150513          	addi	a0,a0,1
    1378:	00180813          	addi	a6,a6,1
    137c:	f6559ee3          	bne	a1,t0,12f8 <main+0x640>
    for (uint32_t b = 0; b < 8U; ++b) {
    1380:	01012783          	lw	a5,16(sp)
    1384:	00178793          	addi	a5,a5,1
    1388:	00078713          	mv	a4,a5
    138c:	00f12823          	sw	a5,16(sp)
    1390:	00800793          	li	a5,8
    1394:	04f70c63          	beq	a4,a5,13ec <main+0x734>
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
    1398:	00012783          	lw	a5,0(sp)
    139c:	00412703          	lw	a4,4(sp)
    13a0:	20100613          	li	a2,513
    13a4:	00f12423          	sw	a5,8(sp)
    13a8:	00e12023          	sw	a4,0(sp)
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    13ac:	00100413          	li	s0,1
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
    13b0:	00f12223          	sw	a5,4(sp)
    13b4:	00078593          	mv	a1,a5
    13b8:	c75ff06f          	j	102c <main+0x374>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    13bc:	00c68733          	add	a4,a3,a2
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    13c0:	00e80023          	sb	a4,0(a6)
    for (uint32_t i = 0; i < count; ++i) {
    13c4:	00158593          	addi	a1,a1,1
    13c8:	00150513          	addi	a0,a0,1
    13cc:	00180813          	addi	a6,a6,1
    13d0:	f25594e3          	bne	a1,t0,12f8 <main+0x640>
    for (uint32_t b = 0; b < 8U; ++b) {
    13d4:	01012783          	lw	a5,16(sp)
    13d8:	00178793          	addi	a5,a5,1
    13dc:	00078713          	mv	a4,a5
    13e0:	00f12823          	sw	a5,16(sp)
    13e4:	00800793          	li	a5,8
    13e8:	faf718e3          	bne	a4,a5,1398 <main+0x6e0>
        { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }
        cur_len = next_len;
    }

    // Head: PreAct ReLU + Dense(1026 -> 3)
    fill_qparams(2U, &rng);
    13ec:	00c12e83          	lw	t4,12(sp)
    13f0:	02c10513          	addi	a0,sp,44
    13f4:	01d12223          	sw	t4,4(sp)
    13f8:	c00ff0ef          	jal	7f8 <fill_qparams.constprop.0>
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    13fc:	00012503          	lw	a0,0(sp)
    1400:	00812583          	lw	a1,8(sp)
    1404:	20100613          	li	a2,513
    1408:	ca8ff0ef          	jal	8b0 <preact_relu.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
    140c:	00412e83          	lw	t4,4(sp)
    1410:	00001537          	lui	a0,0x1
    1414:	02c12783          	lw	a5,44(sp)
    1418:	c0650513          	addi	a0,a0,-1018 # c06 <conv1d_sw.constprop.0+0x1ee>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    141c:	001966b7          	lui	a3,0x196
    1420:	3c6ef637          	lui	a2,0x3c6ef
    1424:	00ae8533          	add	a0,t4,a0
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    1428:	000e8713          	mv	a4,t4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    142c:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1430:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1434:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
    1438:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    143c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1440:	0187d593          	srli	a1,a5,0x18
    1444:	f8058593          	addi	a1,a1,-128
        dst[i] = lcg_i8(state);
    1448:	feb70fa3          	sb	a1,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    144c:	fea714e3          	bne	a4,a0,1434 <main+0x77c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1450:	02d787b3          	mul	a5,a5,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1454:	40000737          	lui	a4,0x40000
    1458:	fff70593          	addi	a1,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    145c:	00812903          	lw	s2,8(sp)
    1460:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
    1464:	80000537          	lui	a0,0x80000
    for (uint32_t c = 0; c < 3U; ++c) {
    1468:	00001337          	lui	t1,0x1
    146c:	00c50f13          	addi	t5,a0,12 # 8000000c <q_mult>
    1470:	80000537          	lui	a0,0x80000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1474:	00c787b3          	add	a5,a5,a2
    1478:	02d784b3          	mul	s1,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    147c:	0147d793          	srli	a5,a5,0x14
    1480:	80078793          	addi	a5,a5,-2048
    1484:	00fd2023          	sw	a5,0(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1488:	00050f93          	mv	t6,a0
    148c:	02810893          	addi	a7,sp,40
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1490:	00000813          	li	a6,0
    1494:	40290513          	addi	a0,s2,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1498:	400000b7          	lui	ra,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    149c:	00100393          	li	t2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14a0:	00c484b3          	add	s1,s1,a2
    14a4:	02d487b3          	mul	a5,s1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    14a8:	00b4f4b3          	and	s1,s1,a1
    14ac:	00e4e4b3          	or	s1,s1,a4
    14b0:	009ca023          	sw	s1,0(s9)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    14b4:	f8000293          	li	t0,-128
    14b8:	07f00413          	li	s0,127
    for (uint32_t c = 0; c < 3U; ++c) {
    14bc:	c0630313          	addi	t1,t1,-1018 # c06 <conv1d_sw.constprop.0+0x1ee>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14c0:	00c787b3          	add	a5,a5,a2
    14c4:	02d784b3          	mul	s1,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    14c8:	0187d793          	srli	a5,a5,0x18
    14cc:	0077f793          	andi	a5,a5,7
    14d0:	00578793          	addi	a5,a5,5
    14d4:	00fc2023          	sw	a5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14d8:	00c487b3          	add	a5,s1,a2
    14dc:	02d784b3          	mul	s1,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    14e0:	0147d793          	srli	a5,a5,0x14
    14e4:	80078793          	addi	a5,a5,-2048
    14e8:	00fd2223          	sw	a5,4(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    14ec:	00c484b3          	add	s1,s1,a2
    14f0:	02d487b3          	mul	a5,s1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    14f4:	00b4f4b3          	and	s1,s1,a1
    14f8:	00e4e4b3          	or	s1,s1,a4
    14fc:	009ca223          	sw	s1,4(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1500:	00c787b3          	add	a5,a5,a2
    1504:	02d784b3          	mul	s1,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1508:	0187d793          	srli	a5,a5,0x18
    150c:	0077f793          	andi	a5,a5,7
    1510:	00578793          	addi	a5,a5,5
    1514:	00fc2223          	sw	a5,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1518:	00c487b3          	add	a5,s1,a2
    151c:	02d784b3          	mul	s1,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1520:	0147d793          	srli	a5,a5,0x14
    1524:	80078793          	addi	a5,a5,-2048
    1528:	00fd2423          	sw	a5,8(s10)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    152c:	00c484b3          	add	s1,s1,a2
    1530:	02d487b3          	mul	a5,s1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1534:	00b4f4b3          	and	s1,s1,a1
    1538:	00e4e733          	or	a4,s1,a4
    153c:	00eca423          	sw	a4,8(s9)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1540:	00090493          	mv	s1,s2
    1544:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1548:	0187d713          	srli	a4,a5,0x18
    154c:	00777713          	andi	a4,a4,7
    1550:	00570713          	addi	a4,a4,5
    1554:	00ec2423          	sw	a4,8(s8)
    for (uint32_t c = 0; c < ch; ++c) {
    1558:	02f12623          	sw	a5,44(sp)
        for (uint32_t i = 0; i < flat_len; ++i)
    155c:	00048793          	mv	a5,s1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1560:	000e8693          	mv	a3,t4
        int32_t sum = 0;
    1564:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1568:	00078703          	lb	a4,0(a5)
    156c:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    1570:	00178793          	addi	a5,a5,1
    1574:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1578:	02b70733          	mul	a4,a4,a1
    157c:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1580:	fef514e3          	bne	a0,a5,1568 <main+0x8b0>
    const int32_t corrected = raw + q_bias[ch];
    1584:	000e2703          	lw	a4,0(t3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1588:	000f2783          	lw	a5,0(t5)
    const uint32_t shift = q_shift[ch];
    158c:	000fa983          	lw	s3,0(t6)
    const int32_t corrected = raw + q_bias[ch];
    1590:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1594:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1598:	013395b3          	sll	a1,t2,s3
    159c:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    15a0:	0015d693          	srli	a3,a1,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    15a4:	f8000913          	li	s2,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    15a8:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    15ac:	001707b3          	add	a5,a4,ra
    15b0:	00e7b733          	sltu	a4,a5,a4
    15b4:	01f7d793          	srli	a5,a5,0x1f
    15b8:	00c70733          	add	a4,a4,a2
    15bc:	00171713          	slli	a4,a4,0x1
    15c0:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    15c4:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    15c8:	00f5f5b3          	and	a1,a1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    15cc:	00e68733          	add	a4,a3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    15d0:	00b73733          	sltu	a4,a4,a1
    15d4:	4137d7b3          	sra	a5,a5,s3
    15d8:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    15dc:	0057ca63          	blt	a5,t0,15f0 <main+0x938>
    15e0:	07f00913          	li	s2,127
    15e4:	00f44663          	blt	s0,a5,15f0 <main+0x938>
    15e8:	01879913          	slli	s2,a5,0x18
    15ec:	41895913          	srai	s2,s2,0x18
        out[c] = requant_sample(sum, c, -128);
    15f0:	01288023          	sb	s2,0(a7) # 45000000 <__neorv32_ram_size+0x44ff0000>
    for (uint32_t c = 0; c < 3U; ++c) {
    15f4:	40280813          	addi	a6,a6,1026
    15f8:	00188893          	addi	a7,a7,1
    15fc:	004e0e13          	addi	t3,t3,4
    1600:	004f0f13          	addi	t5,t5,4
    1604:	004f8f93          	addi	t6,t6,4
    1608:	402e8e93          	addi	t4,t4,1026
    160c:	f46818e3          	bne	a6,t1,155c <main+0x8a4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1610:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1614:	02810683          	lb	a3,40(sp)
    1618:	811ca7b7          	lui	a5,0x811ca
    161c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1620:	0ff6f593          	zext.b	a1,a3
    1624:	01000837          	lui	a6,0x1000
    1628:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    162c:	00f5c5b3          	xor	a1,a1,a5
    1630:	030585b3          	mul	a1,a1,a6
    1634:	02910703          	lb	a4,41(sp)
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
    const uint32_t t_end = cycle();

    const uint32_t total_cycles = t_end - t_start;
    const uint32_t h_final = fnv1a(logits, 3U);
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1638:	01c12883          	lw	a7,28(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    163c:	02a10783          	lb	a5,42(sp)
    1640:	0ff77513          	zext.b	a0,a4
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1644:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1648:	0ff7f313          	zext.b	t1,a5
    164c:	00a5c5b3          	xor	a1,a1,a0
    1650:	030588b3          	mul	a7,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1654:	000025b7          	lui	a1,0x2
    1658:	75858593          	addi	a1,a1,1880 # 2758 <__fini_array_end>
    165c:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1660:	0068c8b3          	xor	a7,a7,t1
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1664:	03088833          	mul	a6,a7,a6
    1668:	028010ef          	jal	2690 <neorv32_uart_printf>
        total_cycles, (int)logits[0], (int)logits[1], (int)logits[2], h_final);
    LOG("END_AFIB_MIN\n");
    166c:	000025b7          	lui	a1,0x2
    1670:	fff50537          	lui	a0,0xfff50
    1674:	77858593          	addi	a1,a1,1912 # 2778 <__fini_array_end+0x20>
    1678:	018010ef          	jal	2690 <neorv32_uart_printf>
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    167c:	06c12083          	lw	ra,108(sp)
    1680:	06812403          	lw	s0,104(sp)
    1684:	06412483          	lw	s1,100(sp)
    1688:	06012903          	lw	s2,96(sp)
    168c:	05c12983          	lw	s3,92(sp)
    1690:	05812a03          	lw	s4,88(sp)
    1694:	05412a83          	lw	s5,84(sp)
    1698:	05012b03          	lw	s6,80(sp)
    169c:	04c12b83          	lw	s7,76(sp)
    16a0:	04812c03          	lw	s8,72(sp)
    16a4:	04412c83          	lw	s9,68(sp)
    16a8:	04012d03          	lw	s10,64(sp)
    16ac:	03c12d83          	lw	s11,60(sp)
    16b0:	00000513          	li	a0,0
    16b4:	07010113          	addi	sp,sp,112
    16b8:	00008067          	ret
                if (v1 > v) v = v1;
    16bc:	0025c783          	lbu	a5,2(a1)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16c0:	001e8e93          	addi	t4,t4,1
    16c4:	00830333          	add	t1,t1,s0
                if (v1 > v) v = v1;
    16c8:	01879893          	slli	a7,a5,0x18
    16cc:	4188d893          	srai	a7,a7,0x18
    16d0:	00078713          	mv	a4,a5
    16d4:	0108d463          	bge	a7,a6,16dc <main+0xa24>
    16d8:	00080713          	mv	a4,a6
    16dc:	0035c783          	lbu	a5,3(a1)
            out[pos * 2U + c] = v;
    16e0:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16e4:	009585b3          	add	a1,a1,s1
                if (v1 > v) v = v1;
    16e8:	01879713          	slli	a4,a5,0x18
    16ec:	41875713          	srai	a4,a4,0x18
    16f0:	00d75463          	bge	a4,a3,16f8 <main+0xa40>
    16f4:	00068793          	mv	a5,a3
            out[pos * 2U + c] = v;
    16f8:	00f500a3          	sb	a5,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16fc:	00250513          	addi	a0,a0,2
    1700:	955e90e3          	bne	t4,s5,1040 <main+0x388>
    1704:	965ff06f          	j	1068 <main+0x3b0>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1708:	00270803          	lb	a6,2(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    170c:	00268693          	addi	a3,a3,2
    1710:	00158593          	addi	a1,a1,1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1714:	00f80833          	add	a6,a6,a5
    1718:	01f85793          	srli	a5,a6,0x1f
    171c:	010787b3          	add	a5,a5,a6
    1720:	4017d793          	srai	a5,a5,0x1
    1724:	fef68f23          	sb	a5,-2(a3)
    1728:	00370783          	lb	a5,3(a4)
    172c:	00170803          	lb	a6,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1730:	00850533          	add	a0,a0,s0
    1734:	00970733          	add	a4,a4,s1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1738:	00f80833          	add	a6,a6,a5
    173c:	01f85793          	srli	a5,a6,0x1f
    1740:	010787b3          	add	a5,a5,a6
    1744:	4017d793          	srai	a5,a5,0x1
    1748:	fef68fa3          	sb	a5,-1(a3)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    174c:	b5559ae3          	bne	a1,s5,12a0 <main+0x5e8>
    1750:	b79ff06f          	j	12c8 <main+0x610>
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
    1754:	01f68733          	add	a4,a3,t6
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    1758:	00e48023          	sb	a4,0(s1)
    for (uint32_t i = 0; i < count; ++i) {
    175c:	00140413          	addi	s0,s0,1
    1760:	00160613          	addi	a2,a2,1
    1764:	00148493          	addi	s1,s1,1
    1768:	fd041663          	bne	s0,a6,f34 <main+0x27c>
    176c:	851ff06f          	j	fbc <main+0x304>
                if (v1 > v) v = v1;
    1770:	00274683          	lbu	a3,2(a4)
    1774:	01869e13          	slli	t3,a3,0x18
    1778:	418e5e13          	srai	t3,t3,0x18
    177c:	00068613          	mv	a2,a3
    1780:	00ae5463          	bge	t3,a0,1788 <main+0xad0>
    1784:	00050613          	mv	a2,a0
    1788:	00374683          	lbu	a3,3(a4)
            out[pos * 2U + c] = v;
    178c:	00c78023          	sb	a2,0(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1790:	00470713          	addi	a4,a4,4
                if (v1 > v) v = v1;
    1794:	01869613          	slli	a2,a3,0x18
    1798:	41865613          	srai	a2,a2,0x18
    179c:	00b65463          	bge	a2,a1,17a4 <main+0xaec>
    17a0:	00058693          	mv	a3,a1
            out[pos * 2U + c] = v;
    17a4:	00d780a3          	sb	a3,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    17a8:	00278793          	addi	a5,a5,2
    17ac:	e6f81263          	bne	a6,a5,e10 <main+0x158>
    17b0:	e84ff06f          	j	e34 <main+0x17c>

000017b4 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    17b4:	000027b7          	lui	a5,0x2
    17b8:	78878793          	addi	a5,a5,1928 # 2788 <__fini_array_end+0x30>
    17bc:	0047a683          	lw	a3,4(a5)
    17c0:	0087a703          	lw	a4,8(a5)
    17c4:	0007a803          	lw	a6,0(a5)
    17c8:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    17cc:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    17d0:	00d12823          	sw	a3,16(sp)
    17d4:	00e12a23          	sw	a4,20(sp)
    17d8:	00f12c23          	sw	a5,24(sp)
    17dc:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    17e0:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    17e4:	ffe60693          	addi	a3,a2,-2
    17e8:	00e00793          	li	a5,14
    tmp[i] = 0;
    17ec:	02012023          	sw	zero,32(sp)
    17f0:	02012223          	sw	zero,36(sp)
    17f4:	02012423          	sw	zero,40(sp)
    17f8:	02012623          	sw	zero,44(sp)
    17fc:	02012823          	sw	zero,48(sp)
    1800:	02012a23          	sw	zero,52(sp)
    1804:	02012c23          	sw	zero,56(sp)
    1808:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    180c:	03f10713          	addi	a4,sp,63
    1810:	04d7e463          	bltu	a5,a3,1858 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1814:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1818:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    181c:	00058693          	mv	a3,a1
    1820:	04078793          	addi	a5,a5,64
    1824:	002787b3          	add	a5,a5,sp
    1828:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    182c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1830:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1834:	fec6f0e3          	bgeu	a3,a2,1814 <neorv32_aux_itoa+0x60>
    1838:	01c10793          	addi	a5,sp,28
    183c:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1840:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1844:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1848:	00070663          	beqz	a4,1854 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    184c:	00e50023          	sb	a4,0(a0)
      buffer++;
    1850:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1854:	fef696e3          	bne	a3,a5,1840 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    1858:	00050023          	sb	zero,0(a0)
}
    185c:	04010113          	addi	sp,sp,64
    1860:	00008067          	ret

00001864 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1864:	34011073          	csrw	mscratch,sp
    1868:	f8010113          	addi	sp,sp,-128
    186c:	00112223          	sw	ra,4(sp)
    1870:	340110f3          	csrrw	ra,mscratch,sp
    1874:	00112423          	sw	ra,8(sp)
    1878:	00312623          	sw	gp,12(sp)
    187c:	00412823          	sw	tp,16(sp)
    1880:	00512a23          	sw	t0,20(sp)
    1884:	00612c23          	sw	t1,24(sp)
    1888:	00712e23          	sw	t2,28(sp)
    188c:	02812023          	sw	s0,32(sp)
    1890:	02912223          	sw	s1,36(sp)
    1894:	02a12423          	sw	a0,40(sp)
    1898:	02b12623          	sw	a1,44(sp)
    189c:	02c12823          	sw	a2,48(sp)
    18a0:	02d12a23          	sw	a3,52(sp)
    18a4:	02e12c23          	sw	a4,56(sp)
    18a8:	02f12e23          	sw	a5,60(sp)
    18ac:	05012023          	sw	a6,64(sp)
    18b0:	05112223          	sw	a7,68(sp)
    18b4:	05212423          	sw	s2,72(sp)
    18b8:	05312623          	sw	s3,76(sp)
    18bc:	05412823          	sw	s4,80(sp)
    18c0:	05512a23          	sw	s5,84(sp)
    18c4:	05612c23          	sw	s6,88(sp)
    18c8:	05712e23          	sw	s7,92(sp)
    18cc:	07812023          	sw	s8,96(sp)
    18d0:	07912223          	sw	s9,100(sp)
    18d4:	07a12423          	sw	s10,104(sp)
    18d8:	07b12623          	sw	s11,108(sp)
    18dc:	07c12823          	sw	t3,112(sp)
    18e0:	07d12a23          	sw	t4,116(sp)
    18e4:	07e12c23          	sw	t5,120(sp)
    18e8:	07f12e23          	sw	t6,124(sp)
    18ec:	34202573          	csrr	a0,mcause
    18f0:	01855593          	srli	a1,a0,0x18
    18f4:	01f57613          	andi	a2,a0,31
    18f8:	00261613          	slli	a2,a2,0x2
    18fc:	00b60633          	add	a2,a2,a1
    1900:	80002517          	auipc	a0,0x80002
    1904:	33850513          	addi	a0,a0,824 # 80003c38 <__neorv32_rte_vector_lut>
    1908:	00a60633          	add	a2,a2,a0
    190c:	00062603          	lw	a2,0(a2)
    1910:	000600e7          	jalr	a2
    1914:	34202573          	csrr	a0,mcause
    1918:	00054c63          	bltz	a0,1930 <__neorv32_rte_core+0xcc>
    191c:	00100593          	li	a1,1
    1920:	00b50863          	beq	a0,a1,1930 <__neorv32_rte_core+0xcc>
    1924:	341025f3          	csrr	a1,mepc
    1928:	00458513          	addi	a0,a1,4
    192c:	34151073          	csrw	mepc,a0
    1930:	00412083          	lw	ra,4(sp)
    1934:	00c12183          	lw	gp,12(sp)
    1938:	01012203          	lw	tp,16(sp)
    193c:	01412283          	lw	t0,20(sp)
    1940:	01812303          	lw	t1,24(sp)
    1944:	01c12383          	lw	t2,28(sp)
    1948:	02012403          	lw	s0,32(sp)
    194c:	02412483          	lw	s1,36(sp)
    1950:	02812503          	lw	a0,40(sp)
    1954:	02c12583          	lw	a1,44(sp)
    1958:	03012603          	lw	a2,48(sp)
    195c:	03412683          	lw	a3,52(sp)
    1960:	03812703          	lw	a4,56(sp)
    1964:	03c12783          	lw	a5,60(sp)
    1968:	04012803          	lw	a6,64(sp)
    196c:	04412883          	lw	a7,68(sp)
    1970:	04812903          	lw	s2,72(sp)
    1974:	04c12983          	lw	s3,76(sp)
    1978:	05012a03          	lw	s4,80(sp)
    197c:	05412a83          	lw	s5,84(sp)
    1980:	05812b03          	lw	s6,88(sp)
    1984:	05c12b83          	lw	s7,92(sp)
    1988:	06012c03          	lw	s8,96(sp)
    198c:	06412c83          	lw	s9,100(sp)
    1990:	06812d03          	lw	s10,104(sp)
    1994:	06c12d83          	lw	s11,108(sp)
    1998:	07012e03          	lw	t3,112(sp)
    199c:	07412e83          	lw	t4,116(sp)
    19a0:	07812f03          	lw	t5,120(sp)
    19a4:	07c12f83          	lw	t6,124(sp)
    19a8:	00812103          	lw	sp,8(sp)
    19ac:	30200073          	mret

000019b0 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    19b0:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b4:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    19b8:	02112e23          	sw	ra,60(sp)
    19bc:	02912a23          	sw	s1,52(sp)
    19c0:	03212823          	sw	s2,48(sp)
    19c4:	03312623          	sw	s3,44(sp)
    19c8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19cc:	00d000ef          	jal	21d8 <neorv32_uart_available>
    19d0:	0c051463          	bnez	a0,1a98 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    19d4:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    19d8:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19dc:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    19e0:	08078e63          	beqz	a5,1a7c <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19e4:	7f4000ef          	jal	21d8 <neorv32_uart_available>
    19e8:	0c051263          	bnez	a0,1aac <__neorv32_rte_panic+0xfc>
    19ec:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    19f0:	00b7d713          	srli	a4,a5,0xb
    19f4:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    19fc:	04070263          	beqz	a4,1a40 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a00:	7d8000ef          	jal	21d8 <neorv32_uart_available>
    1a04:	0a051e63          	bnez	a0,1ac0 <__neorv32_rte_panic+0x110>
    1a08:	34202973          	csrr	s2,mcause
  switch (cause) {
    1a0c:	00b00793          	li	a5,11
    1a10:	0527fa63          	bgeu	a5,s2,1a64 <__neorv32_rte_panic+0xb4>
    1a14:	800007b7          	lui	a5,0x80000
    1a18:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1a1c:	00f907b3          	add	a5,s2,a5
    1a20:	01c00713          	li	a4,28
    1a24:	0af76863          	bltu	a4,a5,1ad4 <__neorv32_rte_panic+0x124>
    1a28:	00003737          	lui	a4,0x3
    1a2c:	00279793          	slli	a5,a5,0x2
    1a30:	ac470713          	addi	a4,a4,-1340 # 2ac4 <__fini_array_end+0x36c>
    1a34:	00e787b3          	add	a5,a5,a4
    1a38:	0007a783          	lw	a5,0(a5)
    1a3c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a40:	798000ef          	jal	21d8 <neorv32_uart_available>
    1a44:	fc0502e3          	beqz	a0,1a08 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a48:	000025b7          	lui	a1,0x2
    1a4c:	7d058593          	addi	a1,a1,2000 # 27d0 <__fini_array_end+0x78>
    1a50:	fff50537          	lui	a0,0xfff50
    1a54:	06d000ef          	jal	22c0 <neorv32_uart_puts>
    1a58:	34202973          	csrr	s2,mcause
  switch (cause) {
    1a5c:	00b00793          	li	a5,11
    1a60:	fb27eae3          	bltu	a5,s2,1a14 <__neorv32_rte_panic+0x64>
    1a64:	00003737          	lui	a4,0x3
    1a68:	00291793          	slli	a5,s2,0x2
    1a6c:	b3870713          	addi	a4,a4,-1224 # 2b38 <__fini_array_end+0x3e0>
    1a70:	00e787b3          	add	a5,a5,a4
    1a74:	0007a783          	lw	a5,0(a5)
    1a78:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a7c:	75c000ef          	jal	21d8 <neorv32_uart_available>
    1a80:	f60506e3          	beqz	a0,19ec <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a84:	000025b7          	lui	a1,0x2
    1a88:	7c458593          	addi	a1,a1,1988 # 27c4 <__fini_array_end+0x6c>
    1a8c:	fff50537          	lui	a0,0xfff50
    1a90:	031000ef          	jal	22c0 <neorv32_uart_puts>
}
    1a94:	f59ff06f          	j	19ec <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a98:	000025b7          	lui	a1,0x2
    1a9c:	79c58593          	addi	a1,a1,1948 # 279c <__fini_array_end+0x44>
    1aa0:	fff50537          	lui	a0,0xfff50
    1aa4:	01d000ef          	jal	22c0 <neorv32_uart_puts>
}
    1aa8:	f2dff06f          	j	19d4 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aac:	000025b7          	lui	a1,0x2
    1ab0:	7b858593          	addi	a1,a1,1976 # 27b8 <__fini_array_end+0x60>
    1ab4:	fff50537          	lui	a0,0xfff50
    1ab8:	009000ef          	jal	22c0 <neorv32_uart_puts>
}
    1abc:	f31ff06f          	j	19ec <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac0:	000025b7          	lui	a1,0x2
    1ac4:	7cc58593          	addi	a1,a1,1996 # 27cc <__fini_array_end+0x74>
    1ac8:	fff50537          	lui	a0,0xfff50
    1acc:	7f4000ef          	jal	22c0 <neorv32_uart_puts>
}
    1ad0:	f39ff06f          	j	1a08 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad4:	fff50537          	lui	a0,0xfff50
    1ad8:	700000ef          	jal	21d8 <neorv32_uart_available>
    1adc:	64051863          	bnez	a0,212c <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1ae0:	000034b7          	lui	s1,0x3
    1ae4:	ab048493          	addi	s1,s1,-1360 # 2ab0 <__fini_array_end+0x358>
    1ae8:	0004a583          	lw	a1,0(s1)
    1aec:	0044a603          	lw	a2,4(s1)
    1af0:	0084a683          	lw	a3,8(s1)
    1af4:	00c4a703          	lw	a4,12(s1)
    1af8:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1afc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1b00:	00b12623          	sw	a1,12(sp)
    1b04:	00c12823          	sw	a2,16(sp)
    1b08:	00d12a23          	sw	a3,20(sp)
    1b0c:	00e12c23          	sw	a4,24(sp)
    1b10:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b14:	6c4000ef          	jal	21d8 <neorv32_uart_available>
    1b18:	50051c63          	bnez	a0,2030 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b1c:	00100993          	li	s3,1
    1b20:	0480006f          	j	1b68 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b24:	fff50537          	lui	a0,0xfff50
    1b28:	000034b7          	lui	s1,0x3
    1b2c:	6ac000ef          	jal	21d8 <neorv32_uart_available>
    1b30:	ab048493          	addi	s1,s1,-1360 # 2ab0 <__fini_array_end+0x358>
    1b34:	fe0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b38:	000035b7          	lui	a1,0x3
    1b3c:	80458593          	addi	a1,a1,-2044 # 2804 <__fini_array_end+0xac>
    1b40:	fff50537          	lui	a0,0xfff50
    1b44:	77c000ef          	jal	22c0 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b48:	00100993          	li	s3,1
    1b4c:	01c0006f          	j	1b68 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b50:	fff50537          	lui	a0,0xfff50
    1b54:	684000ef          	jal	21d8 <neorv32_uart_available>
    1b58:	5e051463          	bnez	a0,2140 <__neorv32_rte_panic_halt+0x4a8>
    1b5c:	000034b7          	lui	s1,0x3
  uint32_t fatal = 0;
    1b60:	00000993          	li	s3,0
    1b64:	ab048493          	addi	s1,s1,-1360 # 2ab0 <__fini_array_end+0x358>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b68:	fff50537          	lui	a0,0xfff50
    1b6c:	66c000ef          	jal	21d8 <neorv32_uart_available>
    1b70:	58051063          	bnez	a0,20f0 <__neorv32_rte_panic_halt+0x458>
    1b74:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1b78:	0004a583          	lw	a1,0(s1)
    1b7c:	0044a603          	lw	a2,4(s1)
    1b80:	0084a683          	lw	a3,8(s1)
    1b84:	00c4a703          	lw	a4,12(s1)
    1b88:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b8c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1b90:	00b12623          	sw	a1,12(sp)
    1b94:	00c12823          	sw	a2,16(sp)
    1b98:	00d12a23          	sw	a3,20(sp)
    1b9c:	00e12c23          	sw	a4,24(sp)
    1ba0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ba4:	634000ef          	jal	21d8 <neorv32_uart_available>
    1ba8:	4e051863          	bnez	a0,2098 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bac:	fff50537          	lui	a0,0xfff50
    1bb0:	628000ef          	jal	21d8 <neorv32_uart_available>
    1bb4:	4c051863          	bnez	a0,2084 <__neorv32_rte_panic_halt+0x3ec>
    1bb8:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1bbc:	0004a583          	lw	a1,0(s1)
    1bc0:	0044a603          	lw	a2,4(s1)
    1bc4:	0084a683          	lw	a3,8(s1)
    1bc8:	00c4a703          	lw	a4,12(s1)
    1bcc:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bd0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1bd4:	00b12623          	sw	a1,12(sp)
    1bd8:	00c12823          	sw	a2,16(sp)
    1bdc:	00d12a23          	sw	a3,20(sp)
    1be0:	00e12c23          	sw	a4,24(sp)
    1be4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1be8:	5f0000ef          	jal	21d8 <neorv32_uart_available>
    1bec:	02051a63          	bnez	a0,1c20 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1bf0:	08094063          	bltz	s2,1c70 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1bf4:	08099c63          	bnez	s3,1c8c <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bf8:	fff50537          	lui	a0,0xfff50
    1bfc:	5dc000ef          	jal	21d8 <neorv32_uart_available>
    1c00:	0a051663          	bnez	a0,1cac <__neorv32_rte_panic_halt+0x14>
}
    1c04:	03c12083          	lw	ra,60(sp)
    1c08:	03412483          	lw	s1,52(sp)
    1c0c:	03012903          	lw	s2,48(sp)
    1c10:	02c12983          	lw	s3,44(sp)
    1c14:	02812a03          	lw	s4,40(sp)
    1c18:	04010113          	addi	sp,sp,64
    1c1c:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c20:	03000593          	li	a1,48
    1c24:	fff50537          	lui	a0,0xfff50
    1c28:	02812c23          	sw	s0,56(sp)
    1c2c:	680000ef          	jal	22ac <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1c30:	07800593          	li	a1,120
    1c34:	fff50537          	lui	a0,0xfff50
    1c38:	674000ef          	jal	22ac <neorv32_uart_putc>
    1c3c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1c40:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c44:	008a57b3          	srl	a5,s4,s0
    1c48:	00f7f793          	andi	a5,a5,15
    1c4c:	02078793          	addi	a5,a5,32
    1c50:	002787b3          	add	a5,a5,sp
    1c54:	fec7c583          	lbu	a1,-20(a5)
    1c58:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1c5c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c60:	64c000ef          	jal	22ac <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1c64:	fe9410e3          	bne	s0,s1,1c44 <__neorv32_rte_panic+0x294>
    1c68:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1c6c:	f80954e3          	bgez	s2,1bf4 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c70:	fff50537          	lui	a0,0xfff50
    1c74:	564000ef          	jal	21d8 <neorv32_uart_available>
    1c78:	4a051063          	bnez	a0,2118 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1c7c:	00100793          	li	a5,1
    1c80:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c84:	3047b073          	csrc	mie,a5
  if (fatal) {
    1c88:	f60988e3          	beqz	s3,1bf8 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c8c:	fff50537          	lui	a0,0xfff50
    1c90:	548000ef          	jal	21d8 <neorv32_uart_available>
    1c94:	46051863          	bnez	a0,2104 <__neorv32_rte_panic_halt+0x46c>

00001c98 <__neorv32_rte_panic_halt>:
    asm volatile (
    1c98:	10500073          	wfi
    1c9c:	ffdff06f          	j	1c98 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ca0:	fff50537          	lui	a0,0xfff50
    1ca4:	534000ef          	jal	21d8 <neorv32_uart_available>
    1ca8:	f4050ee3          	beqz	a0,1c04 <__neorv32_rte_panic+0x254>
}
    1cac:	03c12083          	lw	ra,60(sp)
    1cb0:	03412483          	lw	s1,52(sp)
    1cb4:	03012903          	lw	s2,48(sp)
    1cb8:	02c12983          	lw	s3,44(sp)
    1cbc:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1cc0:	000035b7          	lui	a1,0x3
    1cc4:	a9458593          	addi	a1,a1,-1388 # 2a94 <__fini_array_end+0x33c>
    1cc8:	fff50537          	lui	a0,0xfff50
}
    1ccc:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1cd0:	5f00006f          	j	22c0 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cd4:	fff50537          	lui	a0,0xfff50
    1cd8:	500000ef          	jal	21d8 <neorv32_uart_available>
    1cdc:	46051c63          	bnez	a0,2154 <__neorv32_rte_panic_halt+0x4bc>
    1ce0:	000034b7          	lui	s1,0x3
    1ce4:	ab048493          	addi	s1,s1,-1360 # 2ab0 <__fini_array_end+0x358>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1ce8:	00100993          	li	s3,1
    1cec:	e7dff06f          	j	1b68 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cf0:	fff50537          	lui	a0,0xfff50
    1cf4:	4e4000ef          	jal	21d8 <neorv32_uart_available>
    1cf8:	e60502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cfc:	000035b7          	lui	a1,0x3
    1d00:	86858593          	addi	a1,a1,-1944 # 2868 <__fini_array_end+0x110>
    1d04:	fff50537          	lui	a0,0xfff50
    1d08:	5b8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1d0c:	e51ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d10:	fff50537          	lui	a0,0xfff50
    1d14:	4c4000ef          	jal	21d8 <neorv32_uart_available>
    1d18:	e40502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d1c:	000035b7          	lui	a1,0x3
    1d20:	88458593          	addi	a1,a1,-1916 # 2884 <__fini_array_end+0x12c>
    1d24:	fff50537          	lui	a0,0xfff50
    1d28:	598000ef          	jal	22c0 <neorv32_uart_puts>
}
    1d2c:	e31ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d30:	fff50537          	lui	a0,0xfff50
    1d34:	4a4000ef          	jal	21d8 <neorv32_uart_available>
    1d38:	e20502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d3c:	000035b7          	lui	a1,0x3
    1d40:	89858593          	addi	a1,a1,-1896 # 2898 <__fini_array_end+0x140>
    1d44:	fff50537          	lui	a0,0xfff50
    1d48:	578000ef          	jal	22c0 <neorv32_uart_puts>
}
    1d4c:	e11ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d50:	fff50537          	lui	a0,0xfff50
    1d54:	484000ef          	jal	21d8 <neorv32_uart_available>
    1d58:	e00502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d5c:	000035b7          	lui	a1,0x3
    1d60:	8b858593          	addi	a1,a1,-1864 # 28b8 <__fini_array_end+0x160>
    1d64:	fff50537          	lui	a0,0xfff50
    1d68:	558000ef          	jal	22c0 <neorv32_uart_puts>
}
    1d6c:	df1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d70:	fff50537          	lui	a0,0xfff50
    1d74:	464000ef          	jal	21d8 <neorv32_uart_available>
    1d78:	de0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d7c:	000035b7          	lui	a1,0x3
    1d80:	83c58593          	addi	a1,a1,-1988 # 283c <__fini_array_end+0xe4>
    1d84:	fff50537          	lui	a0,0xfff50
    1d88:	538000ef          	jal	22c0 <neorv32_uart_puts>
}
    1d8c:	dd1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d90:	fff50537          	lui	a0,0xfff50
    1d94:	444000ef          	jal	21d8 <neorv32_uart_available>
    1d98:	dc0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d9c:	000035b7          	lui	a1,0x3
    1da0:	85458593          	addi	a1,a1,-1964 # 2854 <__fini_array_end+0xfc>
    1da4:	fff50537          	lui	a0,0xfff50
    1da8:	518000ef          	jal	22c0 <neorv32_uart_puts>
}
    1dac:	db1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1db0:	fff50537          	lui	a0,0xfff50
    1db4:	424000ef          	jal	21d8 <neorv32_uart_available>
    1db8:	da0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dbc:	000035b7          	lui	a1,0x3
    1dc0:	82458593          	addi	a1,a1,-2012 # 2824 <__fini_array_end+0xcc>
    1dc4:	fff50537          	lui	a0,0xfff50
    1dc8:	4f8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1dcc:	d91ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dd0:	fff50537          	lui	a0,0xfff50
    1dd4:	404000ef          	jal	21d8 <neorv32_uart_available>
    1dd8:	d80502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ddc:	000035b7          	lui	a1,0x3
    1de0:	90458593          	addi	a1,a1,-1788 # 2904 <__fini_array_end+0x1ac>
    1de4:	fff50537          	lui	a0,0xfff50
    1de8:	4d8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1dec:	d71ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1df0:	fff50537          	lui	a0,0xfff50
    1df4:	3e4000ef          	jal	21d8 <neorv32_uart_available>
    1df8:	d60502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dfc:	000035b7          	lui	a1,0x3
    1e00:	8f058593          	addi	a1,a1,-1808 # 28f0 <__fini_array_end+0x198>
    1e04:	fff50537          	lui	a0,0xfff50
    1e08:	4b8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1e0c:	d51ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e10:	fff50537          	lui	a0,0xfff50
    1e14:	3c4000ef          	jal	21d8 <neorv32_uart_available>
    1e18:	d40502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e1c:	000035b7          	lui	a1,0x3
    1e20:	a1858593          	addi	a1,a1,-1512 # 2a18 <__fini_array_end+0x2c0>
    1e24:	fff50537          	lui	a0,0xfff50
    1e28:	498000ef          	jal	22c0 <neorv32_uart_puts>
}
    1e2c:	d31ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e30:	fff50537          	lui	a0,0xfff50
    1e34:	3a4000ef          	jal	21d8 <neorv32_uart_available>
    1e38:	d20502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e3c:	000035b7          	lui	a1,0x3
    1e40:	94058593          	addi	a1,a1,-1728 # 2940 <__fini_array_end+0x1e8>
    1e44:	fff50537          	lui	a0,0xfff50
    1e48:	478000ef          	jal	22c0 <neorv32_uart_puts>
}
    1e4c:	d11ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e50:	fff50537          	lui	a0,0xfff50
    1e54:	384000ef          	jal	21d8 <neorv32_uart_available>
    1e58:	d00502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e5c:	000035b7          	lui	a1,0x3
    1e60:	a0858593          	addi	a1,a1,-1528 # 2a08 <__fini_array_end+0x2b0>
    1e64:	fff50537          	lui	a0,0xfff50
    1e68:	458000ef          	jal	22c0 <neorv32_uart_puts>
}
    1e6c:	cf1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e70:	fff50537          	lui	a0,0xfff50
    1e74:	364000ef          	jal	21d8 <neorv32_uart_available>
    1e78:	ce0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e7c:	000035b7          	lui	a1,0x3
    1e80:	93058593          	addi	a1,a1,-1744 # 2930 <__fini_array_end+0x1d8>
    1e84:	fff50537          	lui	a0,0xfff50
    1e88:	438000ef          	jal	22c0 <neorv32_uart_puts>
}
    1e8c:	cd1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e90:	fff50537          	lui	a0,0xfff50
    1e94:	344000ef          	jal	21d8 <neorv32_uart_available>
    1e98:	cc0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e9c:	000035b7          	lui	a1,0x3
    1ea0:	91c58593          	addi	a1,a1,-1764 # 291c <__fini_array_end+0x1c4>
    1ea4:	fff50537          	lui	a0,0xfff50
    1ea8:	418000ef          	jal	22c0 <neorv32_uart_puts>
}
    1eac:	cb1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1eb0:	fff50537          	lui	a0,0xfff50
    1eb4:	324000ef          	jal	21d8 <neorv32_uart_available>
    1eb8:	ca0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ebc:	000035b7          	lui	a1,0x3
    1ec0:	9f458593          	addi	a1,a1,-1548 # 29f4 <__fini_array_end+0x29c>
    1ec4:	fff50537          	lui	a0,0xfff50
    1ec8:	3f8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1ecc:	c91ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ed0:	fff50537          	lui	a0,0xfff50
    1ed4:	304000ef          	jal	21d8 <neorv32_uart_available>
    1ed8:	c80502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1edc:	000035b7          	lui	a1,0x3
    1ee0:	9e458593          	addi	a1,a1,-1564 # 29e4 <__fini_array_end+0x28c>
    1ee4:	fff50537          	lui	a0,0xfff50
    1ee8:	3d8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1eec:	c71ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ef0:	fff50537          	lui	a0,0xfff50
    1ef4:	2e4000ef          	jal	21d8 <neorv32_uart_available>
    1ef8:	c60502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1efc:	000035b7          	lui	a1,0x3
    1f00:	9d458593          	addi	a1,a1,-1580 # 29d4 <__fini_array_end+0x27c>
    1f04:	fff50537          	lui	a0,0xfff50
    1f08:	3b8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1f0c:	c51ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f10:	fff50537          	lui	a0,0xfff50
    1f14:	2c4000ef          	jal	21d8 <neorv32_uart_available>
    1f18:	c40502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f1c:	000035b7          	lui	a1,0x3
    1f20:	9c458593          	addi	a1,a1,-1596 # 29c4 <__fini_array_end+0x26c>
    1f24:	fff50537          	lui	a0,0xfff50
    1f28:	398000ef          	jal	22c0 <neorv32_uart_puts>
}
    1f2c:	c31ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f30:	fff50537          	lui	a0,0xfff50
    1f34:	2a4000ef          	jal	21d8 <neorv32_uart_available>
    1f38:	c20502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f3c:	000035b7          	lui	a1,0x3
    1f40:	9b458593          	addi	a1,a1,-1612 # 29b4 <__fini_array_end+0x25c>
    1f44:	fff50537          	lui	a0,0xfff50
    1f48:	378000ef          	jal	22c0 <neorv32_uart_puts>
}
    1f4c:	c11ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f50:	fff50537          	lui	a0,0xfff50
    1f54:	284000ef          	jal	21d8 <neorv32_uart_available>
    1f58:	c00502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f5c:	000035b7          	lui	a1,0x3
    1f60:	9a458593          	addi	a1,a1,-1628 # 29a4 <__fini_array_end+0x24c>
    1f64:	fff50537          	lui	a0,0xfff50
    1f68:	358000ef          	jal	22c0 <neorv32_uart_puts>
}
    1f6c:	bf1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f70:	fff50537          	lui	a0,0xfff50
    1f74:	264000ef          	jal	21d8 <neorv32_uart_available>
    1f78:	be0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f7c:	000035b7          	lui	a1,0x3
    1f80:	99458593          	addi	a1,a1,-1644 # 2994 <__fini_array_end+0x23c>
    1f84:	fff50537          	lui	a0,0xfff50
    1f88:	338000ef          	jal	22c0 <neorv32_uart_puts>
}
    1f8c:	bd1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f90:	fff50537          	lui	a0,0xfff50
    1f94:	244000ef          	jal	21d8 <neorv32_uart_available>
    1f98:	bc0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f9c:	000035b7          	lui	a1,0x3
    1fa0:	98458593          	addi	a1,a1,-1660 # 2984 <__fini_array_end+0x22c>
    1fa4:	fff50537          	lui	a0,0xfff50
    1fa8:	318000ef          	jal	22c0 <neorv32_uart_puts>
}
    1fac:	bb1ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fb0:	fff50537          	lui	a0,0xfff50
    1fb4:	224000ef          	jal	21d8 <neorv32_uart_available>
    1fb8:	ba0502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fbc:	000035b7          	lui	a1,0x3
    1fc0:	97058593          	addi	a1,a1,-1680 # 2970 <__fini_array_end+0x218>
    1fc4:	fff50537          	lui	a0,0xfff50
    1fc8:	2f8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1fcc:	b91ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fd0:	fff50537          	lui	a0,0xfff50
    1fd4:	204000ef          	jal	21d8 <neorv32_uart_available>
    1fd8:	b80502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fdc:	000035b7          	lui	a1,0x3
    1fe0:	96058593          	addi	a1,a1,-1696 # 2960 <__fini_array_end+0x208>
    1fe4:	fff50537          	lui	a0,0xfff50
    1fe8:	2d8000ef          	jal	22c0 <neorv32_uart_puts>
}
    1fec:	b71ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ff0:	fff50537          	lui	a0,0xfff50
    1ff4:	1e4000ef          	jal	21d8 <neorv32_uart_available>
    1ff8:	b60502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ffc:	000035b7          	lui	a1,0x3
    2000:	95058593          	addi	a1,a1,-1712 # 2950 <__fini_array_end+0x1f8>
    2004:	fff50537          	lui	a0,0xfff50
    2008:	2b8000ef          	jal	22c0 <neorv32_uart_puts>
}
    200c:	b51ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2010:	fff50537          	lui	a0,0xfff50
    2014:	1c4000ef          	jal	21d8 <neorv32_uart_available>
    2018:	b40502e3          	beqz	a0,1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    201c:	000035b7          	lui	a1,0x3
    2020:	8d858593          	addi	a1,a1,-1832 # 28d8 <__fini_array_end+0x180>
    2024:	fff50537          	lui	a0,0xfff50
    2028:	298000ef          	jal	22c0 <neorv32_uart_puts>
}
    202c:	b31ff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2030:	03000593          	li	a1,48
    2034:	fff50537          	lui	a0,0xfff50
    2038:	02812c23          	sw	s0,56(sp)
    203c:	270000ef          	jal	22ac <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2040:	07800593          	li	a1,120
    2044:	fff50537          	lui	a0,0xfff50
    2048:	264000ef          	jal	22ac <neorv32_uart_putc>
    204c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2050:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2054:	008957b3          	srl	a5,s2,s0
    2058:	00f7f793          	andi	a5,a5,15
    205c:	02078793          	addi	a5,a5,32
    2060:	002787b3          	add	a5,a5,sp
    2064:	fec7c583          	lbu	a1,-20(a5)
    2068:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    206c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2070:	23c000ef          	jal	22ac <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2074:	ff3410e3          	bne	s0,s3,2054 <__neorv32_rte_panic_halt+0x3bc>
    2078:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    207c:	00100993          	li	s3,1
    2080:	ae9ff06f          	j	1b68 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    2084:	000035b7          	lui	a1,0x3
    2088:	a4458593          	addi	a1,a1,-1468 # 2a44 <__fini_array_end+0x2ec>
    208c:	fff50537          	lui	a0,0xfff50
    2090:	230000ef          	jal	22c0 <neorv32_uart_puts>
}
    2094:	b25ff06f          	j	1bb8 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2098:	03000593          	li	a1,48
    209c:	fff50537          	lui	a0,0xfff50
    20a0:	02812c23          	sw	s0,56(sp)
    20a4:	03512223          	sw	s5,36(sp)
    20a8:	204000ef          	jal	22ac <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    20ac:	07800593          	li	a1,120
    20b0:	fff50537          	lui	a0,0xfff50
    20b4:	1f8000ef          	jal	22ac <neorv32_uart_putc>
    20b8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    20bc:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    20c0:	008a57b3          	srl	a5,s4,s0
    20c4:	00f7f793          	andi	a5,a5,15
    20c8:	02078793          	addi	a5,a5,32
    20cc:	002787b3          	add	a5,a5,sp
    20d0:	fec7c583          	lbu	a1,-20(a5)
    20d4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    20d8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    20dc:	1d0000ef          	jal	22ac <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    20e0:	ff5410e3          	bne	s0,s5,20c0 <__neorv32_rte_panic_halt+0x428>
    20e4:	03812403          	lw	s0,56(sp)
    20e8:	02412a83          	lw	s5,36(sp)
    20ec:	ac1ff06f          	j	1bac <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    20f0:	000035b7          	lui	a1,0x3
    20f4:	a3c58593          	addi	a1,a1,-1476 # 2a3c <__fini_array_end+0x2e4>
    20f8:	fff50537          	lui	a0,0xfff50
    20fc:	1c4000ef          	jal	22c0 <neorv32_uart_puts>
}
    2100:	a75ff06f          	j	1b74 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    2104:	000035b7          	lui	a1,0x3
    2108:	a6458593          	addi	a1,a1,-1436 # 2a64 <__fini_array_end+0x30c>
    210c:	fff50537          	lui	a0,0xfff50
    2110:	1b0000ef          	jal	22c0 <neorv32_uart_puts>
}
    2114:	b85ff06f          	j	1c98 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    2118:	000035b7          	lui	a1,0x3
    211c:	a4c58593          	addi	a1,a1,-1460 # 2a4c <__fini_array_end+0x2f4>
    2120:	fff50537          	lui	a0,0xfff50
    2124:	19c000ef          	jal	22c0 <neorv32_uart_puts>
}
    2128:	b55ff06f          	j	1c7c <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    212c:	000035b7          	lui	a1,0x3
    2130:	a2858593          	addi	a1,a1,-1496 # 2a28 <__fini_array_end+0x2d0>
    2134:	fff50537          	lui	a0,0xfff50
    2138:	188000ef          	jal	22c0 <neorv32_uart_puts>
}
    213c:	9a5ff06f          	j	1ae0 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    2140:	000025b7          	lui	a1,0x2
    2144:	7f058593          	addi	a1,a1,2032 # 27f0 <__fini_array_end+0x98>
    2148:	fff50537          	lui	a0,0xfff50
    214c:	174000ef          	jal	22c0 <neorv32_uart_puts>
}
    2150:	a0dff06f          	j	1b5c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2154:	000025b7          	lui	a1,0x2
    2158:	7d458593          	addi	a1,a1,2004 # 27d4 <__fini_array_end+0x7c>
    215c:	fff50537          	lui	a0,0xfff50
    2160:	160000ef          	jal	22c0 <neorv32_uart_puts>
    2164:	b7dff06f          	j	1ce0 <__neorv32_rte_panic_halt+0x48>

00002168 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2168:	000027b7          	lui	a5,0x2
    216c:	80078793          	addi	a5,a5,-2048 # 1800 <neorv32_aux_itoa+0x4c>
    2170:	30079073          	csrw	mstatus,a5
    2174:	00000793          	li	a5,0
    2178:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    217c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    2180:	04079063          	bnez	a5,21c0 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2184:	000025b7          	lui	a1,0x2
    2188:	80004637          	lui	a2,0x80004
    218c:	9b058593          	addi	a1,a1,-1616 # 19b0 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    2190:	00000713          	li	a4,0
    2194:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    2198:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    219c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    21a0:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    21a4:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    21a8:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    21ac:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    21b0:	00f607b3          	add	a5,a2,a5
    21b4:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    21b8:	00170713          	addi	a4,a4,1
    21bc:	fea710e3          	bne	a4,a0,219c <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    21c0:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    21c4:	000027b7          	lui	a5,0x2
    21c8:	86478793          	addi	a5,a5,-1948 # 1864 <__neorv32_rte_core>
    21cc:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    21d0:	30579073          	csrw	mtvec,a5
}
    21d4:	00008067          	ret

000021d8 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    21d8:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    21dc:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    21e0:	02e50463          	beq	a0,a4,2208 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    21e4:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    21e8:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    21ec:	00e78463          	beq	a5,a4,21f4 <neorv32_uart_available+0x1c>
  }
}
    21f0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    21f4:	fffe07b7          	lui	a5,0xfffe0
    21f8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    21fc:	020007b7          	lui	a5,0x2000
    2200:	00f57533          	and	a0,a0,a5
}
    2204:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    2208:	fffe07b7          	lui	a5,0xfffe0
    220c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2210:	000207b7          	lui	a5,0x20
    2214:	00f57533          	and	a0,a0,a5
    2218:	00008067          	ret

0000221c <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    221c:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    2220:	fffe07b7          	lui	a5,0xfffe0
    2224:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    2228:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    222c:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    2230:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    2234:	00000693          	li	a3,0
    2238:	02f77c63          	bgeu	a4,a5,2270 <neorv32_uart_setup+0x54>
    223c:	3ff00593          	li	a1,1023
    2240:	0100006f          	j	2250 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    2244:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    2248:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    224c:	00f5fe63          	bgeu	a1,a5,2268 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    2250:	ffe68713          	addi	a4,a3,-2
    2254:	ffd77713          	andi	a4,a4,-3
    2258:	fe0716e3          	bnez	a4,2244 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    225c:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    2260:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2264:	fef5e6e3          	bltu	a1,a5,2250 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    2268:	00369693          	slli	a3,a3,0x3
    226c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2270:	fff78793          	addi	a5,a5,-1
    2274:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2278:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    227c:	00679793          	slli	a5,a5,0x6
    2280:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd2fc>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2284:	00e67733          	and	a4,a2,a4
    2288:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    228c:	00b7f7b3          	and	a5,a5,a1
    2290:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2294:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2298:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    229c:	00d50463          	beq	a0,a3,22a4 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    22a0:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    22a4:	00e52023          	sw	a4,0(a0)
}
    22a8:	00008067          	ret

000022ac <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22ac:	00052783          	lw	a5,0(a0)
    22b0:	00c79713          	slli	a4,a5,0xc
    22b4:	fe075ce3          	bgez	a4,22ac <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22b8:	00b52223          	sw	a1,4(a0)
}
    22bc:	00008067          	ret

000022c0 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    22c0:	0005c683          	lbu	a3,0(a1)
    22c4:	00158613          	addi	a2,a1,1
    22c8:	02068663          	beqz	a3,22f4 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    22cc:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22d0:	00d00813          	li	a6,13
    if (c == '\n') {
    22d4:	02b68263          	beq	a3,a1,22f8 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22d8:	00052783          	lw	a5,0(a0)
    22dc:	00c79713          	slli	a4,a5,0xc
    22e0:	fe075ce3          	bgez	a4,22d8 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22e4:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    22e8:	00064683          	lbu	a3,0(a2)
    22ec:	00160613          	addi	a2,a2,1
    22f0:	fe0692e3          	bnez	a3,22d4 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    22f4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22f8:	00052783          	lw	a5,0(a0)
    22fc:	00c79713          	slli	a4,a5,0xc
    2300:	fe075ce3          	bgez	a4,22f8 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2304:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2308:	fd1ff06f          	j	22d8 <neorv32_uart_puts+0x18>

0000230c <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    230c:	fa010113          	addi	sp,sp,-96
    2310:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    2314:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    2318:	00012623          	sw	zero,12(sp)
    231c:	00012823          	sw	zero,16(sp)
    2320:	00012a23          	sw	zero,20(sp)
    2324:	00012c23          	sw	zero,24(sp)
    2328:	00012e23          	sw	zero,28(sp)
    232c:	02012023          	sw	zero,32(sp)
    2330:	02012223          	sw	zero,36(sp)
    2334:	02012423          	sw	zero,40(sp)
    2338:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    233c:	0c070663          	beqz	a4,2408 <neorv32_uart_vprintf+0xfc>
    2340:	05212823          	sw	s2,80(sp)
    2344:	05312623          	sw	s3,76(sp)
    2348:	00003937          	lui	s2,0x3
    234c:	000039b7          	lui	s3,0x3
    2350:	04812c23          	sw	s0,88(sp)
    2354:	04912a23          	sw	s1,84(sp)
    2358:	05412423          	sw	s4,72(sp)
    235c:	05512223          	sw	s5,68(sp)
    2360:	00060813          	mv	a6,a2
    2364:	05612023          	sw	s6,64(sp)
    2368:	03712e23          	sw	s7,60(sp)
    236c:	00050413          	mv	s0,a0
    2370:	00158613          	addi	a2,a1,1
    2374:	02500493          	li	s1,37
    2378:	00a00a93          	li	s5,10
    237c:	bc190913          	addi	s2,s2,-1087 # 2bc1 <_ctype_+0x1>
    2380:	00100a13          	li	s4,1
    2384:	b6898993          	addi	s3,s3,-1176 # 2b68 <__fini_array_end+0x410>
    if (c == '%') {
    2388:	2a971c63          	bne	a4,s1,2640 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    238c:	0015c783          	lbu	a5,1(a1)
    2390:	00258b13          	addi	s6,a1,2
    2394:	01278733          	add	a4,a5,s2
    2398:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    239c:	00377713          	andi	a4,a4,3
    23a0:	09470c63          	beq	a4,s4,2438 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    23a4:	02978063          	beq	a5,s1,23c4 <neorv32_uart_vprintf+0xb8>
    23a8:	f9d78713          	addi	a4,a5,-99
    23ac:	01500693          	li	a3,21
    23b0:	06e6e263          	bltu	a3,a4,2414 <neorv32_uart_vprintf+0x108>
    23b4:	00271713          	slli	a4,a4,0x2
    23b8:	01370733          	add	a4,a4,s3
    23bc:	00072703          	lw	a4,0(a4)
    23c0:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23c4:	00042783          	lw	a5,0(s0)
    23c8:	00c79713          	slli	a4,a5,0xc
    23cc:	fe075ce3          	bgez	a4,23c4 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23d0:	02500793          	li	a5,37
    23d4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    23d8:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    23dc:	0005c703          	lbu	a4,0(a1)
    23e0:	00158613          	addi	a2,a1,1
    23e4:	fa0712e3          	bnez	a4,2388 <neorv32_uart_vprintf+0x7c>
    23e8:	05812403          	lw	s0,88(sp)
    23ec:	05412483          	lw	s1,84(sp)
    23f0:	05012903          	lw	s2,80(sp)
    23f4:	04c12983          	lw	s3,76(sp)
    23f8:	04812a03          	lw	s4,72(sp)
    23fc:	04412a83          	lw	s5,68(sp)
    2400:	04012b03          	lw	s6,64(sp)
    2404:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2408:	05c12083          	lw	ra,92(sp)
    240c:	06010113          	addi	sp,sp,96
    2410:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2414:	00042703          	lw	a4,0(s0)
    2418:	00c71693          	slli	a3,a4,0xc
    241c:	fe06dce3          	bgez	a3,2414 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2420:	02500713          	li	a4,37
    2424:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2428:	00042703          	lw	a4,0(s0)
    242c:	00c71693          	slli	a3,a4,0xc
    2430:	fe06dce3          	bgez	a3,2428 <neorv32_uart_vprintf+0x11c>
    2434:	fa1ff06f          	j	23d4 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    2438:	02078793          	addi	a5,a5,32
    243c:	0ff7f793          	zext.b	a5,a5
    2440:	f65ff06f          	j	23a4 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2444:	00082583          	lw	a1,0(a6)
    2448:	01000613          	li	a2,16
    244c:	00c10513          	addi	a0,sp,12
    2450:	00480b93          	addi	s7,a6,4
    2454:	b60ff0ef          	jal	17b4 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2458:	00c10513          	addi	a0,sp,12
    245c:	270000ef          	jal	26cc <strlen>
          while (i--) { // add leading zeros
    2460:	00700693          	li	a3,7
    2464:	00800793          	li	a5,8
    2468:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    246c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2470:	fff00613          	li	a2,-1
    2474:	00f50e63          	beq	a0,a5,2490 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2478:	00042783          	lw	a5,0(s0)
    247c:	00c79713          	slli	a4,a5,0xc
    2480:	fe075ce3          	bgez	a4,2478 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2484:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2488:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    248c:	fec696e3          	bne	a3,a2,2478 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    2490:	00c14683          	lbu	a3,12(sp)
    2494:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    2498:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    249c:	00d00513          	li	a0,13
  while ((c = *s++)) {
    24a0:	02068263          	beqz	a3,24c4 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    24a4:	02b68663          	beq	a3,a1,24d0 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24a8:	00042783          	lw	a5,0(s0)
    24ac:	00c79713          	slli	a4,a5,0xc
    24b0:	fe075ce3          	bgez	a4,24a8 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    24b4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24b8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    24bc:	fff64683          	lbu	a3,-1(a2)
    24c0:	fe0692e3          	bnez	a3,24a4 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    24c4:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    24c8:	000b0593          	mv	a1,s6
    24cc:	f11ff06f          	j	23dc <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24d0:	00042783          	lw	a5,0(s0)
    24d4:	00c79713          	slli	a4,a5,0xc
    24d8:	fe075ce3          	bgez	a4,24d0 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24dc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24e0:	fc9ff06f          	j	24a8 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    24e4:	00082583          	lw	a1,0(a6)
    24e8:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    24ec:	1805c463          	bltz	a1,2674 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    24f0:	00a00613          	li	a2,10
    24f4:	00c10513          	addi	a0,sp,12
    24f8:	abcff0ef          	jal	17b4 <neorv32_aux_itoa>
  while ((c = *s++)) {
    24fc:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    2500:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2504:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2508:	ec068ae3          	beqz	a3,23dc <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    250c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2510:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2514:	00d00513          	li	a0,13
    if (c == '\n') {
    2518:	02b68263          	beq	a3,a1,253c <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    251c:	00042783          	lw	a5,0(s0)
    2520:	00c79713          	slli	a4,a5,0xc
    2524:	fe075ce3          	bgez	a4,251c <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    2528:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    252c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2530:	fff64683          	lbu	a3,-1(a2)
    2534:	f80688e3          	beqz	a3,24c4 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2538:	feb692e3          	bne	a3,a1,251c <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    253c:	00042783          	lw	a5,0(s0)
    2540:	00c79713          	slli	a4,a5,0xc
    2544:	fe075ce3          	bgez	a4,253c <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2548:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    254c:	fd1ff06f          	j	251c <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2550:	00082683          	lw	a3,0(a6)
    2554:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2558:	00042783          	lw	a5,0(s0)
    255c:	00c79713          	slli	a4,a5,0xc
    2560:	fe075ce3          	bgez	a4,2558 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2564:	0ff6f793          	zext.b	a5,a3
    2568:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    256c:	000b0593          	mv	a1,s6
}
    2570:	e6dff06f          	j	23dc <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2574:	00082583          	lw	a1,0(a6)
    2578:	00a00613          	li	a2,10
    257c:	00c10513          	addi	a0,sp,12
    2580:	00480b93          	addi	s7,a6,4
    2584:	a30ff0ef          	jal	17b4 <neorv32_aux_itoa>
  while ((c = *s++)) {
    2588:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    258c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2590:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2594:	e40684e3          	beqz	a3,23dc <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2598:	00a00593          	li	a1,10
  while ((c = *s++)) {
    259c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25a0:	00d00513          	li	a0,13
    if (c == '\n') {
    25a4:	02b68263          	beq	a3,a1,25c8 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25a8:	00042783          	lw	a5,0(s0)
    25ac:	00c79713          	slli	a4,a5,0xc
    25b0:	fe075ce3          	bgez	a4,25a8 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    25b4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25b8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    25bc:	fff64683          	lbu	a3,-1(a2)
    25c0:	f00682e3          	beqz	a3,24c4 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    25c4:	feb692e3          	bne	a3,a1,25a8 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25c8:	00042783          	lw	a5,0(s0)
    25cc:	00c79713          	slli	a4,a5,0xc
    25d0:	fe075ce3          	bgez	a4,25c8 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25d4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25d8:	fd1ff06f          	j	25a8 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    25dc:	00082503          	lw	a0,0(a6)
    25e0:	00480893          	addi	a7,a6,4
    25e4:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    25e8:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    25ec:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    25f0:	00150513          	addi	a0,a0,1
    25f4:	de0684e3          	beqz	a3,23dc <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    25f8:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25fc:	00d00593          	li	a1,13
    if (c == '\n') {
    2600:	02c68663          	beq	a3,a2,262c <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2604:	00042783          	lw	a5,0(s0)
    2608:	00c79713          	slli	a4,a5,0xc
    260c:	fe075ce3          	bgez	a4,2604 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2610:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2614:	00054683          	lbu	a3,0(a0)
    2618:	00150513          	addi	a0,a0,1
    261c:	fe0692e3          	bnez	a3,2600 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2620:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2624:	000b0593          	mv	a1,s6
    2628:	db5ff06f          	j	23dc <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    262c:	00042783          	lw	a5,0(s0)
    2630:	00c79713          	slli	a4,a5,0xc
    2634:	fe075ce3          	bgez	a4,262c <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2638:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    263c:	fc9ff06f          	j	2604 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    2640:	01570e63          	beq	a4,s5,265c <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2644:	00042783          	lw	a5,0(s0)
    2648:	00c79693          	slli	a3,a5,0xc
    264c:	fe06dce3          	bgez	a3,2644 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2650:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2654:	00060593          	mv	a1,a2
}
    2658:	d85ff06f          	j	23dc <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    265c:	00042783          	lw	a5,0(s0)
    2660:	00c79693          	slli	a3,a5,0xc
    2664:	fe06dce3          	bgez	a3,265c <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2668:	00d00793          	li	a5,13
    266c:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2670:	fd5ff06f          	j	2644 <neorv32_uart_vprintf+0x338>
            n = -n;
    2674:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2678:	00042783          	lw	a5,0(s0)
    267c:	00c79713          	slli	a4,a5,0xc
    2680:	fe075ce3          	bgez	a4,2678 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2684:	02d00793          	li	a5,45
    2688:	00f42223          	sw	a5,4(s0)
}
    268c:	e65ff06f          	j	24f0 <neorv32_uart_vprintf+0x1e4>

00002690 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2690:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2694:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2698:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    269c:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    26a0:	00112e23          	sw	ra,28(sp)
    26a4:	02d12623          	sw	a3,44(sp)
    26a8:	02e12823          	sw	a4,48(sp)
    26ac:	02f12a23          	sw	a5,52(sp)
    26b0:	03012c23          	sw	a6,56(sp)
    26b4:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    26b8:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    26bc:	c51ff0ef          	jal	230c <neorv32_uart_vprintf>
  va_end(args);
}
    26c0:	01c12083          	lw	ra,28(sp)
    26c4:	04010113          	addi	sp,sp,64
    26c8:	00008067          	ret

000026cc <strlen>:
    26cc:	00357793          	andi	a5,a0,3
    26d0:	00050713          	mv	a4,a0
    26d4:	04079c63          	bnez	a5,272c <strlen+0x60>
    26d8:	7f7f86b7          	lui	a3,0x7f7f8
    26dc:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    26e0:	fff00593          	li	a1,-1
    26e4:	00072603          	lw	a2,0(a4)
    26e8:	00470713          	addi	a4,a4,4
    26ec:	00d677b3          	and	a5,a2,a3
    26f0:	00d787b3          	add	a5,a5,a3
    26f4:	00c7e7b3          	or	a5,a5,a2
    26f8:	00d7e7b3          	or	a5,a5,a3
    26fc:	feb784e3          	beq	a5,a1,26e4 <strlen+0x18>
    2700:	ffc74683          	lbu	a3,-4(a4)
    2704:	40a707b3          	sub	a5,a4,a0
    2708:	04068463          	beqz	a3,2750 <strlen+0x84>
    270c:	ffd74683          	lbu	a3,-3(a4)
    2710:	02068c63          	beqz	a3,2748 <strlen+0x7c>
    2714:	ffe74503          	lbu	a0,-2(a4)
    2718:	00a03533          	snez	a0,a0
    271c:	00f50533          	add	a0,a0,a5
    2720:	ffe50513          	addi	a0,a0,-2
    2724:	00008067          	ret
    2728:	fa0688e3          	beqz	a3,26d8 <strlen+0xc>
    272c:	00074783          	lbu	a5,0(a4)
    2730:	00170713          	addi	a4,a4,1
    2734:	00377693          	andi	a3,a4,3
    2738:	fe0798e3          	bnez	a5,2728 <strlen+0x5c>
    273c:	40a70733          	sub	a4,a4,a0
    2740:	fff70513          	addi	a0,a4,-1
    2744:	00008067          	ret
    2748:	ffd78513          	addi	a0,a5,-3
    274c:	00008067          	ret
    2750:	ffc78513          	addi	a0,a5,-4
    2754:	00008067          	ret
