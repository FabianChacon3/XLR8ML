
C:\Users\Fabia\AppData\Local\Temp\opencode\afib-vec-runs\afib-vec-mmio-303c0ea8b9\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <run_pool.constprop.0+0x57c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00004397          	auipc	t2,0x4
      38:	da838393          	addi	t2,t2,-600 # 3ddc <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <total_mmio_w>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <total_mmio_w>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <total_mmio_w>
      54:	80006597          	auipc	a1,0x80006
      58:	d1458593          	addi	a1,a1,-748 # 80005d68 <__crt0_bss_end>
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
     124:	69c40413          	addi	s0,s0,1692 # 37bc <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	69448493          	addi	s1,s1,1684 # 37bc <__fini_array_end>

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
     144:	00002617          	auipc	a2,0x2
     148:	c7c60613          	addi	a2,a2,-900 # 1dc0 <main>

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
     184:	63c40413          	addi	s0,s0,1596 # 37bc <__fini_array_end>
  la    x9, __fini_array_start
     188:	00003497          	auipc	s1,0x3
     18c:	63448493          	addi	s1,s1,1588 # 37bc <__fini_array_end>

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
#endif

#ifndef AFIB_HOST_CHECK
static __attribute__((noinline, noclone)) void copy_words(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) {
     1c0:	04060263          	beqz	a2,204 <copy_words+0x44>
     1c4:	800016b7          	lui	a3,0x80001
     1c8:	800008b7          	lui	a7,0x80000
     1cc:	01068693          	addi	a3,a3,16 # 80001010 <prof>
     1d0:	0008a303          	lw	t1,0(a7) # 80000000 <total_mmio_w>
     1d4:	0146a803          	lw	a6,20(a3)
     1d8:	00261713          	slli	a4,a2,0x2
     1dc:	00e58733          	add	a4,a1,a4
        ++total_mmio_w;
        ++prof.mmio_w;
        dst[i] = src[i];
     1e0:	0005a783          	lw	a5,0(a1)
    for (uint32_t i = 0; i < words; ++i) {
     1e4:	00458593          	addi	a1,a1,4
     1e8:	00450513          	addi	a0,a0,4
        dst[i] = src[i];
     1ec:	fef52e23          	sw	a5,-4(a0)
    for (uint32_t i = 0; i < words; ++i) {
     1f0:	fee598e3          	bne	a1,a4,1e0 <copy_words+0x20>
     1f4:	010607b3          	add	a5,a2,a6
     1f8:	00660633          	add	a2,a2,t1
     1fc:	00f6aa23          	sw	a5,20(a3)
     200:	00c8a023          	sw	a2,0(a7)
    }
}
     204:	00008067          	ret

00000208 <conv1d_sw.constprop.0>:
    const uint32_t shift = q_shift[ch];
     208:	800017b7          	lui	a5,0x80001
static __attribute__((noinline)) void conv1d_sw(
     20c:	fb010113          	addi	sp,sp,-80
    const uint32_t shift = q_shift[ch];
     210:	02c78793          	addi	a5,a5,44 # 8000102c <q_shift>
static __attribute__((noinline)) void conv1d_sw(
     214:	05312023          	sw	s3,64(sp)
     218:	03412e23          	sw	s4,60(sp)
    const uint32_t shift = q_shift[ch];
     21c:	0047a983          	lw	s3,4(a5)
     220:	0007aa03          	lw	s4,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     224:	00100793          	li	a5,1
    const int32_t corrected = raw + q_bias[ch];
     228:	800016b7          	lui	a3,0x80001
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     22c:	014792b3          	sll	t0,a5,s4
     230:	013797b3          	sll	a5,a5,s3
     234:	fff78e93          	addi	t4,a5,-1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     238:	800017b7          	lui	a5,0x80001
     23c:	05578793          	addi	a5,a5,85 # 80001055 <w_buf+0x5>
     240:	00f12023          	sw	a5,0(sp)
     244:	800017b7          	lui	a5,0x80001
     248:	05678793          	addi	a5,a5,86 # 80001056 <w_buf+0x6>
     24c:	00f12223          	sw	a5,4(sp)
     250:	800017b7          	lui	a5,0x80001
     254:	05778793          	addi	a5,a5,87 # 80001057 <w_buf+0x7>
     258:	00f12423          	sw	a5,8(sp)
     25c:	800017b7          	lui	a5,0x80001
     260:	05878793          	addi	a5,a5,88 # 80001058 <w_buf+0x8>
     264:	00f12623          	sw	a5,12(sp)
     268:	800017b7          	lui	a5,0x80001
     26c:	05978793          	addi	a5,a5,89 # 80001059 <w_buf+0x9>
     270:	00f12823          	sw	a5,16(sp)
     274:	800017b7          	lui	a5,0x80001
     278:	05a78793          	addi	a5,a5,90 # 8000105a <w_buf+0xa>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     27c:	80001737          	lui	a4,0x80001
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     280:	00f12a23          	sw	a5,20(sp)
     284:	800017b7          	lui	a5,0x80001
    const int32_t corrected = raw + q_bias[ch];
     288:	04468693          	addi	a3,a3,68 # 80001044 <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     28c:	03870713          	addi	a4,a4,56 # 80001038 <q_mult>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     290:	05b78793          	addi	a5,a5,91 # 8000105b <w_buf+0xb>
static __attribute__((noinline)) void conv1d_sw(
     294:	03812623          	sw	s8,44(sp)
     298:	03912423          	sw	s9,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     29c:	00f12c23          	sw	a5,24(sp)
    const int32_t corrected = raw + q_bias[ch];
     2a0:	0006ac83          	lw	s9,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     2a4:	800017b7          	lui	a5,0x80001
    const int64_t product = (int64_t)corrected * q_mult[ch];
     2a8:	00072f83          	lw	t6,0(a4)
    const int32_t corrected = raw + q_bias[ch];
     2ac:	0046ac03          	lw	s8,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     2b0:	00472f03          	lw	t5,4(a4)
static __attribute__((noinline)) void conv1d_sw(
     2b4:	04812623          	sw	s0,76(sp)
     2b8:	04912423          	sw	s1,72(sp)
     2bc:	05212223          	sw	s2,68(sp)
     2c0:	03512c23          	sw	s5,56(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     2c4:	fff28293          	addi	t0,t0,-1
     2c8:	800038b7          	lui	a7,0x80003
     2cc:	80005837          	lui	a6,0x80005
     2d0:	80001937          	lui	s2,0x80001
     2d4:	800014b7          	lui	s1,0x80001
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     2d8:	80001437          	lui	s0,0x80001
     2dc:	800013b7          	lui	t2,0x80001
     2e0:	80001ab7          	lui	s5,0x80001
     2e4:	05c78793          	addi	a5,a5,92 # 8000105c <w_buf+0xc>
static __attribute__((noinline)) void conv1d_sw(
     2e8:	03612a23          	sw	s6,52(sp)
     2ec:	03712823          	sw	s7,48(sp)
     2f0:	03a12223          	sw	s10,36(sp)
     2f4:	03b12023          	sw	s11,32(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2f8:	0012db93          	srli	s7,t0,0x1
     2fc:	001edb13          	srli	s6,t4,0x1
     300:	c5c88893          	addi	a7,a7,-932 # 80002c5c <buf_skip>
     304:	ff900613          	li	a2,-7
     308:	c6480813          	addi	a6,a6,-924 # 80004c64 <buf0>
     30c:	05090913          	addi	s2,s2,80 # 80001050 <w_buf>
     310:	05148493          	addi	s1,s1,81 # 80001051 <w_buf+0x1>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     314:	05240413          	addi	s0,s0,82 # 80001052 <w_buf+0x2>
     318:	05338393          	addi	t2,t2,83 # 80001053 <w_buf+0x3>
     31c:	054a8a93          	addi	s5,s5,84 # 80001054 <w_buf+0x4>
     320:	00f12e23          	sw	a5,28(sp)
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     324:	40c00533          	neg	a0,a2
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     328:	01000313          	li	t1,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     32c:	02064263          	bltz	a2,350 <conv1d_sw.constprop.0+0x148>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     330:	00760793          	addi	a5,a2,7
     334:	7f800713          	li	a4,2040
     338:	00000513          	li	a0,0
     33c:	01000313          	li	t1,16
     340:	00f77863          	bgeu	a4,a5,350 <conv1d_sw.constprop.0+0x148>
     344:	00001337          	lui	t1,0x1
     348:	80130313          	addi	t1,t1,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
     34c:	40c30333          	sub	t1,t1,a2
            const int8_t *w_ptr = w + tap * c_in * c_out;
     350:	00151693          	slli	a3,a0,0x1
                const int32_t a = in_ptr[ic];
     354:	00a607b3          	add	a5,a2,a0
     358:	00f807b3          	add	a5,a6,a5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     35c:	00d485b3          	add	a1,s1,a3
     360:	00d90733          	add	a4,s2,a3
                const int32_t a = in_ptr[ic];
     364:	00078e03          	lb	t3,0(a5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     368:	00070703          	lb	a4,0(a4)
     36c:	00058783          	lb	a5,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     370:	00150593          	addi	a1,a0,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     374:	03c70733          	mul	a4,a4,t3
     378:	03c787b3          	mul	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     37c:	3c65f463          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                const int32_t a = in_ptr[ic];
     380:	00b605b3          	add	a1,a2,a1
     384:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     388:	00868d33          	add	s10,a3,s0
     38c:	00768e33          	add	t3,a3,t2
                const int32_t a = in_ptr[ic];
     390:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     394:	000d0d03          	lb	s10,0(s10)
     398:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     39c:	00250593          	addi	a1,a0,2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3a0:	03bd0d33          	mul	s10,s10,s11
     3a4:	03be0e33          	mul	t3,t3,s11
     3a8:	01a70733          	add	a4,a4,s10
     3ac:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3b0:	3865fa63          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3b4:	00012e03          	lw	t3,0(sp)
                const int32_t a = in_ptr[ic];
     3b8:	00b605b3          	add	a1,a2,a1
     3bc:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3c0:	01568d33          	add	s10,a3,s5
     3c4:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     3c8:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3cc:	000d0d03          	lb	s10,0(s10)
     3d0:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3d4:	00350593          	addi	a1,a0,3
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3d8:	03bd0d33          	mul	s10,s10,s11
     3dc:	03be0e33          	mul	t3,t3,s11
     3e0:	01a70733          	add	a4,a4,s10
     3e4:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     3e8:	3465fe63          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3ec:	00412e03          	lw	t3,4(sp)
                const int32_t a = in_ptr[ic];
     3f0:	00b605b3          	add	a1,a2,a1
     3f4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     3f8:	01c68d33          	add	s10,a3,t3
     3fc:	00812e03          	lw	t3,8(sp)
                const int32_t a = in_ptr[ic];
     400:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     404:	000d0d03          	lb	s10,0(s10)
     408:	01c68e33          	add	t3,a3,t3
     40c:	000e0e03          	lb	t3,0(t3)
     410:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     414:	00450593          	addi	a1,a0,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     418:	03be0e33          	mul	t3,t3,s11
     41c:	01a70733          	add	a4,a4,s10
     420:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     424:	3265f063          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     428:	00c12e03          	lw	t3,12(sp)
                const int32_t a = in_ptr[ic];
     42c:	00b605b3          	add	a1,a2,a1
     430:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     434:	01c68d33          	add	s10,a3,t3
     438:	01012e03          	lw	t3,16(sp)
                const int32_t a = in_ptr[ic];
     43c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     440:	000d0d03          	lb	s10,0(s10)
     444:	01c68e33          	add	t3,a3,t3
     448:	000e0e03          	lb	t3,0(t3)
     44c:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     450:	00550593          	addi	a1,a0,5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     454:	03be0e33          	mul	t3,t3,s11
     458:	01a70733          	add	a4,a4,s10
     45c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     460:	2e65f263          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     464:	01412e03          	lw	t3,20(sp)
                const int32_t a = in_ptr[ic];
     468:	00b605b3          	add	a1,a2,a1
     46c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     470:	01c68d33          	add	s10,a3,t3
     474:	01812e03          	lw	t3,24(sp)
                const int32_t a = in_ptr[ic];
     478:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     47c:	000d0d03          	lb	s10,0(s10)
     480:	01c68e33          	add	t3,a3,t3
     484:	000e0e03          	lb	t3,0(t3)
     488:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     48c:	00650593          	addi	a1,a0,6
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     490:	03be0e33          	mul	t3,t3,s11
     494:	01a70733          	add	a4,a4,s10
     498:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     49c:	2a65f463          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4a0:	01c12e03          	lw	t3,28(sp)
                const int32_t a = in_ptr[ic];
     4a4:	00b605b3          	add	a1,a2,a1
     4a8:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4ac:	01c68d33          	add	s10,a3,t3
     4b0:	80001e37          	lui	t3,0x80001
     4b4:	05de0e13          	addi	t3,t3,93 # 8000105d <w_buf+0xd>
     4b8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     4bc:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4c0:	000d0d03          	lb	s10,0(s10)
     4c4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4c8:	00750593          	addi	a1,a0,7
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4cc:	03bd0d33          	mul	s10,s10,s11
     4d0:	03be0e33          	mul	t3,t3,s11
     4d4:	01a70733          	add	a4,a4,s10
     4d8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4dc:	2665f463          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4e0:	80001d37          	lui	s10,0x80001
     4e4:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     4e8:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4ec:	05ed0d13          	addi	s10,s10,94 # 8000105e <w_buf+0xe>
     4f0:	05fe0e13          	addi	t3,t3,95 # 8000105f <w_buf+0xf>
                const int32_t a = in_ptr[ic];
     4f4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4f8:	01a68d33          	add	s10,a3,s10
     4fc:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     500:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     504:	000d0d03          	lb	s10,0(s10)
     508:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     50c:	00850593          	addi	a1,a0,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     510:	03bd0d33          	mul	s10,s10,s11
     514:	03be0e33          	mul	t3,t3,s11
     518:	01a70733          	add	a4,a4,s10
     51c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     520:	2265f263          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     524:	80001d37          	lui	s10,0x80001
     528:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     52c:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     530:	060d0d13          	addi	s10,s10,96 # 80001060 <w_buf+0x10>
     534:	061e0e13          	addi	t3,t3,97 # 80001061 <w_buf+0x11>
                const int32_t a = in_ptr[ic];
     538:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     53c:	01a68d33          	add	s10,a3,s10
     540:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     544:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     548:	000d0d03          	lb	s10,0(s10)
     54c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     550:	00950593          	addi	a1,a0,9
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     554:	03bd0d33          	mul	s10,s10,s11
     558:	03be0e33          	mul	t3,t3,s11
     55c:	01a70733          	add	a4,a4,s10
     560:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     564:	1e65f063          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     568:	80001d37          	lui	s10,0x80001
     56c:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     570:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     574:	062d0d13          	addi	s10,s10,98 # 80001062 <w_buf+0x12>
     578:	063e0e13          	addi	t3,t3,99 # 80001063 <w_buf+0x13>
                const int32_t a = in_ptr[ic];
     57c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     580:	01a68d33          	add	s10,a3,s10
     584:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     588:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     58c:	000d0d03          	lb	s10,0(s10)
     590:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     594:	00a50593          	addi	a1,a0,10
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     598:	03bd0d33          	mul	s10,s10,s11
     59c:	03be0e33          	mul	t3,t3,s11
     5a0:	01a70733          	add	a4,a4,s10
     5a4:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5a8:	1865fe63          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5ac:	80001d37          	lui	s10,0x80001
     5b0:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     5b4:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5b8:	064d0d13          	addi	s10,s10,100 # 80001064 <w_buf+0x14>
     5bc:	065e0e13          	addi	t3,t3,101 # 80001065 <w_buf+0x15>
                const int32_t a = in_ptr[ic];
     5c0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5c4:	01a68d33          	add	s10,a3,s10
     5c8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     5cc:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5d0:	000d0d03          	lb	s10,0(s10)
     5d4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5d8:	00b50593          	addi	a1,a0,11
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5dc:	03bd0d33          	mul	s10,s10,s11
     5e0:	03be0e33          	mul	t3,t3,s11
     5e4:	01a70733          	add	a4,a4,s10
     5e8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5ec:	1465fc63          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5f0:	80001d37          	lui	s10,0x80001
     5f4:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     5f8:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5fc:	066d0d13          	addi	s10,s10,102 # 80001066 <w_buf+0x16>
     600:	067e0e13          	addi	t3,t3,103 # 80001067 <w_buf+0x17>
                const int32_t a = in_ptr[ic];
     604:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     608:	01a68d33          	add	s10,a3,s10
     60c:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     610:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     614:	000d0d03          	lb	s10,0(s10)
     618:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     61c:	00c50593          	addi	a1,a0,12
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     620:	03bd0d33          	mul	s10,s10,s11
     624:	03be0e33          	mul	t3,t3,s11
     628:	01a70733          	add	a4,a4,s10
     62c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     630:	1065fa63          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     634:	80001d37          	lui	s10,0x80001
     638:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     63c:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     640:	068d0d13          	addi	s10,s10,104 # 80001068 <w_buf+0x18>
     644:	069e0e13          	addi	t3,t3,105 # 80001069 <w_buf+0x19>
                const int32_t a = in_ptr[ic];
     648:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     64c:	01a68d33          	add	s10,a3,s10
     650:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     654:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     658:	000d0d03          	lb	s10,0(s10)
     65c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     660:	00d50593          	addi	a1,a0,13
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     664:	03bd0d33          	mul	s10,s10,s11
     668:	03be0e33          	mul	t3,t3,s11
     66c:	01a70733          	add	a4,a4,s10
     670:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     674:	0c65f863          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     678:	80001d37          	lui	s10,0x80001
     67c:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     680:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     684:	06ad0d13          	addi	s10,s10,106 # 8000106a <w_buf+0x1a>
     688:	06be0e13          	addi	t3,t3,107 # 8000106b <w_buf+0x1b>
                const int32_t a = in_ptr[ic];
     68c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     690:	01a68d33          	add	s10,a3,s10
     694:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     698:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     69c:	000d0d03          	lb	s10,0(s10)
     6a0:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6a4:	00e50593          	addi	a1,a0,14
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6a8:	03bd0d33          	mul	s10,s10,s11
     6ac:	03be0e33          	mul	t3,t3,s11
     6b0:	01a70733          	add	a4,a4,s10
     6b4:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6b8:	0865f663          	bgeu	a1,t1,744 <conv1d_sw.constprop.0+0x53c>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6bc:	80001d37          	lui	s10,0x80001
     6c0:	80001e37          	lui	t3,0x80001
                const int32_t a = in_ptr[ic];
     6c4:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6c8:	06cd0d13          	addi	s10,s10,108 # 8000106c <w_buf+0x1c>
     6cc:	06de0e13          	addi	t3,t3,109 # 8000106d <w_buf+0x1d>
                const int32_t a = in_ptr[ic];
     6d0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6d4:	01a68d33          	add	s10,a3,s10
     6d8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     6dc:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6e0:	000d0d03          	lb	s10,0(s10)
     6e4:	000e0583          	lb	a1,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6e8:	00a03533          	snez	a0,a0
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6ec:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6f0:	00f50513          	addi	a0,a0,15
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6f4:	03b585b3          	mul	a1,a1,s11
     6f8:	01a70733          	add	a4,a4,s10
     6fc:	00b787b3          	add	a5,a5,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     700:	04657263          	bgeu	a0,t1,744 <conv1d_sw.constprop.0+0x53c>
                const int32_t a = in_ptr[ic];
     704:	80005537          	lui	a0,0x80005
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     708:	800015b7          	lui	a1,0x80001
     70c:	80001337          	lui	t1,0x80001
                const int32_t a = in_ptr[ic];
     710:	c7350513          	addi	a0,a0,-909 # 80004c73 <buf0+0xf>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     714:	06e58593          	addi	a1,a1,110 # 8000106e <w_buf+0x1e>
     718:	06f30313          	addi	t1,t1,111 # 8000106f <w_buf+0x1f>
     71c:	00b685b3          	add	a1,a3,a1
                const int32_t a = in_ptr[ic];
     720:	00c50533          	add	a0,a0,a2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     724:	006686b3          	add	a3,a3,t1
                const int32_t a = in_ptr[ic];
     728:	00050503          	lb	a0,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     72c:	00058583          	lb	a1,0(a1)
     730:	00068683          	lb	a3,0(a3)
     734:	02a585b3          	mul	a1,a1,a0
     738:	02a686b3          	mul	a3,a3,a0
     73c:	00b70733          	add	a4,a4,a1
     740:	00d787b3          	add	a5,a5,a3
    const int32_t corrected = raw + q_bias[ch];
     744:	00ec8733          	add	a4,s9,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     748:	03f705b3          	mul	a1,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     74c:	400006b7          	lui	a3,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     750:	00000513          	li	a0,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     754:	03f71733          	mulh	a4,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     758:	00d586b3          	add	a3,a1,a3
     75c:	00b6b5b3          	sltu	a1,a3,a1
     760:	01f6d693          	srli	a3,a3,0x1f
     764:	00e58733          	add	a4,a1,a4
     768:	00171713          	slli	a4,a4,0x1
     76c:	00d766b3          	or	a3,a4,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     770:	01f6d713          	srli	a4,a3,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     774:	00d2f5b3          	and	a1,t0,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     778:	01770733          	add	a4,a4,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     77c:	00b73733          	sltu	a4,a4,a1
     780:	4146d6b3          	sra	a3,a3,s4
     784:	00d70733          	add	a4,a4,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     788:	00074a63          	bltz	a4,79c <conv1d_sw.constprop.0+0x594>
     78c:	07f00513          	li	a0,127
     790:	00e54663          	blt	a0,a4,79c <conv1d_sw.constprop.0+0x594>
     794:	01871513          	slli	a0,a4,0x18
     798:	41855513          	srai	a0,a0,0x18
    const int32_t corrected = raw + q_bias[ch];
     79c:	00fc07b3          	add	a5,s8,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     7a0:	03e786b3          	mul	a3,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     7a4:	40000737          	lui	a4,0x40000
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     7a8:	00a88023          	sb	a0,0(a7)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     7ac:	00000593          	li	a1,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     7b0:	03e797b3          	mulh	a5,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     7b4:	00e68733          	add	a4,a3,a4
     7b8:	00d736b3          	sltu	a3,a4,a3
     7bc:	01f75713          	srli	a4,a4,0x1f
     7c0:	00f687b3          	add	a5,a3,a5
     7c4:	00179793          	slli	a5,a5,0x1
     7c8:	00e7e733          	or	a4,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     7cc:	01f75793          	srli	a5,a4,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     7d0:	00eef6b3          	and	a3,t4,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     7d4:	016787b3          	add	a5,a5,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     7d8:	00d7b7b3          	sltu	a5,a5,a3
     7dc:	41375733          	sra	a4,a4,s3
     7e0:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     7e4:	0007ca63          	bltz	a5,7f8 <conv1d_sw.constprop.0+0x5f0>
     7e8:	07f00593          	li	a1,127
     7ec:	00f5c663          	blt	a1,a5,7f8 <conv1d_sw.constprop.0+0x5f0>
     7f0:	01879593          	slli	a1,a5,0x18
     7f4:	4185d593          	srai	a1,a1,0x18
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     7f8:	00b880a3          	sb	a1,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     7fc:	00160613          	addi	a2,a2,1
     800:	7fa00793          	li	a5,2042
     804:	00288893          	addi	a7,a7,2
     808:	b0f61ee3          	bne	a2,a5,324 <conv1d_sw.constprop.0+0x11c>
}
     80c:	04c12403          	lw	s0,76(sp)
     810:	04812483          	lw	s1,72(sp)
     814:	04412903          	lw	s2,68(sp)
     818:	04012983          	lw	s3,64(sp)
     81c:	03c12a03          	lw	s4,60(sp)
     820:	03812a83          	lw	s5,56(sp)
     824:	03412b03          	lw	s6,52(sp)
     828:	03012b83          	lw	s7,48(sp)
     82c:	02c12c03          	lw	s8,44(sp)
     830:	02812c83          	lw	s9,40(sp)
     834:	02412d03          	lw	s10,36(sp)
     838:	02012d83          	lw	s11,32(sp)
     83c:	05010113          	addi	sp,sp,80
     840:	00008067          	ret

00000844 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     844:	00052703          	lw	a4,0(a0)
     848:	001967b7          	lui	a5,0x196
     84c:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     850:	02f70733          	mul	a4,a4,a5
     854:	3c6ef6b7          	lui	a3,0x3c6ef
     858:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     85c:	80001e37          	lui	t3,0x80001
     860:	044e0e13          	addi	t3,t3,68 # 80001044 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     864:	400008b7          	lui	a7,0x40000
     868:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     86c:	80001837          	lui	a6,0x80001
     870:	03880813          	addi	a6,a6,56 # 80001038 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     874:	800015b7          	lui	a1,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     878:	00d70733          	add	a4,a4,a3
     87c:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     880:	01475713          	srli	a4,a4,0x14
     884:	80070713          	addi	a4,a4,-2048 # 3ffff800 <__neorv32_ram_size+0x3ffef800>
     888:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     88c:	02c58593          	addi	a1,a1,44 # 8000102c <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     890:	00d60633          	add	a2,a2,a3
     894:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     898:	00667633          	and	a2,a2,t1
     89c:	01166633          	or	a2,a2,a7
     8a0:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8a4:	00d70733          	add	a4,a4,a3
     8a8:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8ac:	01875713          	srli	a4,a4,0x18
     8b0:	00777713          	andi	a4,a4,7
     8b4:	00570713          	addi	a4,a4,5
     8b8:	00e5a023          	sw	a4,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8bc:	00d60633          	add	a2,a2,a3
     8c0:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8c4:	01465613          	srli	a2,a2,0x14
     8c8:	80060613          	addi	a2,a2,-2048
     8cc:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8d0:	00d70733          	add	a4,a4,a3
     8d4:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8d8:	00677733          	and	a4,a4,t1
     8dc:	01176733          	or	a4,a4,a7
     8e0:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8e4:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8e8:	0187d713          	srli	a4,a5,0x18
     8ec:	00777713          	andi	a4,a4,7
     8f0:	00570713          	addi	a4,a4,5
     8f4:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     8f8:	00f52023          	sw	a5,0(a0)
}
     8fc:	00008067          	ret

00000900 <run_residual.constprop.0>:
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, len_out * 2U);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(is_avg ? METRIC_AVGPOOL : METRIC_MAXPOOL, len_in, 2U, stride, total, h, errors, chosen);
}

static void run_residual(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
     900:	f9010113          	addi	sp,sp,-112
    prof = (profile_t){0};
     904:	800017b7          	lui	a5,0x80001
static void run_residual(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
     908:	06812623          	sw	s0,108(sp)
     90c:	06912423          	sw	s1,104(sp)
     910:	07212223          	sw	s2,100(sp)
     914:	05412e23          	sw	s4,92(sp)
     918:	05512c23          	sw	s5,88(sp)
    prof = (profile_t){0};
     91c:	01078793          	addi	a5,a5,16 # 80001010 <prof>
                         act_tensor_t *out, uint32_t len, uint32_t ch) {
    const uint32_t count = len * ch;
     920:	00161813          	slli	a6,a2,0x1
    prof = (profile_t){0};
     924:	0007a023          	sw	zero,0(a5)
     928:	0007a223          	sw	zero,4(a5)
     92c:	0007a423          	sw	zero,8(a5)
     930:	0007a623          	sw	zero,12(a5)
     934:	0007a823          	sw	zero,16(a5)
     938:	0007aa23          	sw	zero,20(a5)
     93c:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     940:	b0002a73          	csrr	s4,mcycle
    prof = (profile_t){0};
     944:	0007a023          	sw	zero,0(a5)
     948:	0007a223          	sw	zero,4(a5)
     94c:	0007a423          	sw	zero,8(a5)
     950:	0007a623          	sw	zero,12(a5)
     954:	0007a823          	sw	zero,16(a5)
     958:	0007aa23          	sw	zero,20(a5)
     95c:	0007ac23          	sw	zero,24(a5)
    const uint32_t full_words = count >> 2;
     960:	00285393          	srli	t2,a6,0x2
    for (uint32_t w = 0; w < full_words; ++w) {
     964:	0a038863          	beqz	t2,a14 <run_residual.constprop.0+0x114>
     968:	00239293          	slli	t0,t2,0x2
     96c:	80003337          	lui	t1,0x80003
     970:	00050693          	mv	a3,a0
     974:	c5c30313          	addi	t1,t1,-932 # 80002c5c <buf_skip>
     978:	00058e93          	mv	t4,a1
     97c:	00a282b3          	add	t0,t0,a0
     980:	80000fb7          	lui	t6,0x80000
     984:	80000f37          	lui	t5,0x80000
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     988:	f0000e37          	lui	t3,0xf0000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     98c:	b0002473          	csrr	s0,mcycle
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     990:	0006a483          	lw	s1,0(a3)
     994:	000fa883          	lw	a7,0(t6) # 80000000 <total_mmio_w>
     998:	0147a703          	lw	a4,20(a5)
     99c:	109e2023          	sw	s1,256(t3) # f0000100 <__crt0_stack_top+0x6fff0100>
        PROF_WRITE(regs[REG_VEC_B], b->words[w]);
     9a0:	00032483          	lw	s1,0(t1)
     9a4:	00288893          	addi	a7,a7,2
     9a8:	00270713          	addi	a4,a4,2
     9ac:	011fa023          	sw	a7,0(t6)
     9b0:	00e7aa23          	sw	a4,20(a5)
     9b4:	109e2223          	sw	s1,260(t3)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     9b8:	b0002773          	csrr	a4,mcycle
        prof.move_in += cycle() - t0;
     9bc:	0047a883          	lw	a7,4(a5)
     9c0:	01170733          	add	a4,a4,a7
     9c4:	40870733          	sub	a4,a4,s0
     9c8:	00e7a223          	sw	a4,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     9cc:	b0002473          	csrr	s0,mcycle
        out->words[w] = PROF_READ(regs[REG_VEC_B]);
     9d0:	004f2883          	lw	a7,4(t5) # 80000004 <total_mmio_r>
     9d4:	0107a703          	lw	a4,16(a5)
     9d8:	00188893          	addi	a7,a7,1
     9dc:	011f2223          	sw	a7,4(t5)
     9e0:	104e2883          	lw	a7,260(t3)
     9e4:	00170713          	addi	a4,a4,1
     9e8:	00e7a823          	sw	a4,16(a5)
     9ec:	011ea023          	sw	a7,0(t4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     9f0:	b0002773          	csrr	a4,mcycle
        prof.move_out_wait += cycle() - t0;
     9f4:	0087a883          	lw	a7,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
     9f8:	00468693          	addi	a3,a3,4
     9fc:	00430313          	addi	t1,t1,4
        prof.move_out_wait += cycle() - t0;
     a00:	01170733          	add	a4,a4,a7
     a04:	40870733          	sub	a4,a4,s0
     a08:	00e7a423          	sw	a4,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
     a0c:	004e8e93          	addi	t4,t4,4
     a10:	f6d29ee3          	bne	t0,a3,98c <run_residual.constprop.0+0x8c>
    const uint32_t rem = count & 3U;
     a14:	00387713          	andi	a4,a6,3
    if (rem) {
     a18:	0a070a63          	beqz	a4,acc <run_residual.constprop.0+0x1cc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a1c:	b0002ef3          	csrr	t4,mcycle
        PROF_WRITE(regs[REG_VEC_A], a->words[full_words]);
     a20:	00239393          	slli	t2,t2,0x2
     a24:	00750733          	add	a4,a0,t2
     a28:	00072683          	lw	a3,0(a4)
     a2c:	80000e37          	lui	t3,0x80000
     a30:	f00008b7          	lui	a7,0xf0000
     a34:	000e2303          	lw	t1,0(t3) # 80000000 <total_mmio_w>
        PROF_WRITE(regs[REG_VEC_B], b->words[full_words]);
     a38:	80003737          	lui	a4,0x80003
        PROF_WRITE(regs[REG_VEC_A], a->words[full_words]);
     a3c:	10d8a023          	sw	a3,256(a7) # f0000100 <__crt0_stack_top+0x6fff0100>
     a40:	0147a683          	lw	a3,20(a5)
        PROF_WRITE(regs[REG_VEC_B], b->words[full_words]);
     a44:	c5c70713          	addi	a4,a4,-932 # 80002c5c <buf_skip>
     a48:	00770733          	add	a4,a4,t2
     a4c:	00072f03          	lw	t5,0(a4)
     a50:	00230713          	addi	a4,t1,2
     a54:	00ee2023          	sw	a4,0(t3)
     a58:	00268713          	addi	a4,a3,2
     a5c:	00e7aa23          	sw	a4,20(a5)
     a60:	11e8a223          	sw	t5,260(a7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a64:	b0002773          	csrr	a4,mcycle
        prof.move_in += cycle() - t0;
     a68:	0047a683          	lw	a3,4(a5)
     a6c:	00d70733          	add	a4,a4,a3
     a70:	41d70733          	sub	a4,a4,t4
     a74:	00e7a223          	sw	a4,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a78:	b0002ef3          	csrr	t4,mcycle
        const uint32_t v = PROF_READ(regs[REG_VEC_B]);
     a7c:	80000e37          	lui	t3,0x80000
     a80:	004e2303          	lw	t1,4(t3) # 80000004 <total_mmio_r>
     a84:	0107a683          	lw	a3,16(a5)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     a88:	ffc87713          	andi	a4,a6,-4
        const uint32_t v = PROF_READ(regs[REG_VEC_B]);
     a8c:	00130313          	addi	t1,t1,1
     a90:	006e2223          	sw	t1,4(t3)
     a94:	1048a883          	lw	a7,260(a7)
     a98:	00168693          	addi	a3,a3,1
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     a9c:	00e58733          	add	a4,a1,a4
        const uint32_t v = PROF_READ(regs[REG_VEC_B]);
     aa0:	00d7a823          	sw	a3,16(a5)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     aa4:	01170023          	sb	a7,0(a4)
        for (uint32_t k = 0; k < rem; ++k)
     aa8:	00287693          	andi	a3,a6,2
     aac:	00068663          	beqz	a3,ab8 <run_residual.constprop.0+0x1b8>
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     ab0:	0088d893          	srli	a7,a7,0x8
     ab4:	011700a3          	sb	a7,1(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ab8:	b00026f3          	csrr	a3,mcycle
        prof.move_out_wait += cycle() - t0;
     abc:	0087a703          	lw	a4,8(a5)
     ac0:	41d70733          	sub	a4,a4,t4
     ac4:	00d70733          	add	a4,a4,a3
     ac8:	00e7a423          	sw	a4,8(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     acc:	b0002973          	csrr	s2,mcycle
    residual_add_hw(regs, a, b, out, count);
#else
    residual_add(a->bytes, b->bytes, out->bytes, count);
#endif
    const uint32_t total = cycle() - t0;
    const profile_t chosen = prof;
     ad0:	0007ae83          	lw	t4,0(a5)
     ad4:	0047ae03          	lw	t3,4(a5)
     ad8:	0087a303          	lw	t1,8(a5)
     adc:	00c7a883          	lw	a7,12(a5)
     ae0:	0107a683          	lw	a3,16(a5)
     ae4:	0147a703          	lw	a4,20(a5)
     ae8:	0187a783          	lw	a5,24(a5)
     aec:	01d12423          	sw	t4,8(sp)
     af0:	01c12623          	sw	t3,12(sp)
     af4:	00612823          	sw	t1,16(sp)
     af8:	01112a23          	sw	a7,20(sp)
     afc:	00d12c23          	sw	a3,24(sp)
     b00:	00e12e23          	sw	a4,28(sp)
     b04:	02f12023          	sw	a5,32(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b08:	b0002af3          	csrr	s5,mcycle
    uint32_t hash = UINT32_C(2166136261);
     b0c:	811caeb7          	lui	t4,0x811ca
     b10:	dc5e8e93          	addi	t4,t4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    for (uint32_t i = 0; i < count; ++i)
     b14:	12080863          	beqz	a6,c44 <run_residual.constprop.0+0x344>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b18:	010006b7          	lui	a3,0x1000
     b1c:	07312023          	sw	s3,96(sp)
     b20:	05612a23          	sw	s6,84(sp)
     b24:	05712823          	sw	s7,80(sp)
     b28:	05812623          	sw	s8,76(sp)
     b2c:	05912423          	sw	s9,72(sp)
     b30:	01058f33          	add	t5,a1,a6
    for (uint32_t i = 0; i < count; ++i)
     b34:	00058793          	mv	a5,a1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b38:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     b3c:	0007c703          	lbu	a4,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     b40:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     b44:	01d74733          	xor	a4,a4,t4
     b48:	02d70eb3          	mul	t4,a4,a3
    for (uint32_t i = 0; i < count; ++i)
     b4c:	ffe798e3          	bne	a5,t5,b3c <run_residual.constprop.0+0x23c>
    for (uint32_t i = 0; i < count; ++i) {
     b50:	800028b7          	lui	a7,0x80002
     b54:	80003337          	lui	t1,0x80003
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     b58:	000103b7          	lui	t2,0x10
     b5c:	000084b7          	lui	s1,0x8
     b60:	c5888e13          	addi	t3,a7,-936 # 80001c58 <buf_verify>
     b64:	c5c30313          	addi	t1,t1,-932 # 80002c5c <buf_skip>
     b68:	01050833          	add	a6,a0,a6
    for (uint32_t i = 0; i < count; ++i)
     b6c:	c5888893          	addi	a7,a7,-936
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     b70:	3b0002b7          	lui	t0,0x3b000
     b74:	45000fb7          	lui	t6,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     b78:	fff38393          	addi	t2,t2,-1 # ffff <__crt0_copy_data_src_begin+0xc223>
     b7c:	fff48493          	addi	s1,s1,-1 # 7fff <__crt0_copy_data_src_begin+0x4223>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     b80:	08000413          	li	s0,128
     b84:	07f00993          	li	s3,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     b88:	00050b03          	lb	s6,0(a0)
     b8c:	00030b83          	lb	s7,0(t1)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     b90:	000086b7          	lui	a3,0x8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     b94:	41fb5713          	srai	a4,s6,0x1f
     b98:	41fbd793          	srai	a5,s7,0x1f
     b9c:	010bdc93          	srli	s9,s7,0x10
     ba0:	010b5c13          	srli	s8,s6,0x10
     ba4:	01079793          	slli	a5,a5,0x10
     ba8:	01071713          	slli	a4,a4,0x10
     bac:	00fce7b3          	or	a5,s9,a5
     bb0:	010b9b93          	slli	s7,s7,0x10
     bb4:	00ec6733          	or	a4,s8,a4
     bb8:	010b1b13          	slli	s6,s6,0x10
     bbc:	036fbb33          	mulhu	s6,t6,s6
     bc0:	02f287b3          	mul	a5,t0,a5
     bc4:	0372bbb3          	mulhu	s7,t0,s7
     bc8:	02ef8733          	mul	a4,t6,a4
     bcc:	017787b3          	add	a5,a5,s7
     bd0:	01670733          	add	a4,a4,s6
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     bd4:	00e787b3          	add	a5,a5,a4
     bd8:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     bdc:	4107d713          	srai	a4,a5,0x10
     be0:	0077fb33          	and	s6,a5,t2
     be4:	0007c463          	bltz	a5,bec <run_residual.constprop.0+0x2ec>
     be8:	00048693          	mv	a3,s1
     bec:	0166b6b3          	sltu	a3,a3,s6
     bf0:	00e686b3          	add	a3,a3,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     bf4:	12868263          	beq	a3,s0,d18 <run_residual.constprop.0+0x418>
     bf8:	00d88023          	sb	a3,0(a7)
    for (uint32_t i = 0; i < count; ++i) {
     bfc:	00150513          	addi	a0,a0,1
     c00:	00130313          	addi	t1,t1,1
     c04:	00188893          	addi	a7,a7,1
     c08:	f90510e3          	bne	a0,a6,b88 <run_residual.constprop.0+0x288>
    uint32_t errors = 0;
     c0c:	00000813          	li	a6,0
        errors += a[i] != b[i];
     c10:	00058783          	lb	a5,0(a1)
     c14:	000e0703          	lb	a4,0(t3)
    for (uint32_t i = 0; i < count; ++i)
     c18:	00158593          	addi	a1,a1,1
     c1c:	001e0e13          	addi	t3,t3,1
        errors += a[i] != b[i];
     c20:	40e787b3          	sub	a5,a5,a4
     c24:	00f037b3          	snez	a5,a5
     c28:	00f80833          	add	a6,a6,a5
    for (uint32_t i = 0; i < count; ++i)
     c2c:	ffe592e3          	bne	a1,t5,c10 <run_residual.constprop.0+0x310>
     c30:	06012983          	lw	s3,96(sp)
     c34:	05412b03          	lw	s6,84(sp)
     c38:	05012b83          	lw	s7,80(sp)
     c3c:	04c12c03          	lw	s8,76(sp)
     c40:	04812c83          	lw	s9,72(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c44:	b00025f3          	csrr	a1,mcycle
    verify_cycles += cycle() - t0;
     c48:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     c4c:	80c1a703          	lw	a4,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
     c50:	415787b3          	sub	a5,a5,s5
     c54:	00b787b3          	add	a5,a5,a1
     c58:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     c5c:	03f00793          	li	a5,63
     c60:	00812e03          	lw	t3,8(sp)
     c64:	00c12303          	lw	t1,12(sp)
     c68:	01012883          	lw	a7,16(sp)
     c6c:	01412403          	lw	s0,20(sp)
     c70:	01812383          	lw	t2,24(sp)
     c74:	01c12283          	lw	t0,28(sp)
     c78:	02012f83          	lw	t6,32(sp)
     c7c:	08e7e063          	bltu	a5,a4,cfc <run_residual.constprop.0+0x3fc>
    m->kind = kind;
     c80:	800006b7          	lui	a3,0x80000
     c84:	01068693          	addi	a3,a3,16 # 80000010 <metrics>
     c88:	00671f13          	slli	t5,a4,0x6
     c8c:	01e687b3          	add	a5,a3,t5
    m->len = len;
     c90:	02c7a223          	sw	a2,36(a5)
    m->ch = ch;
     c94:	00200613          	li	a2,2
     c98:	02c7a423          	sw	a2,40(a5)
    const uint32_t total = cycle() - t0;
     c9c:	41490933          	sub	s2,s2,s4
    m->stride = stride;
     ca0:	00100613          	li	a2,1
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     ca4:	006e05b3          	add	a1,t3,t1
    m->kind = kind;
     ca8:	00400493          	li	s1,4
    m->stride = stride;
     cac:	02c7a623          	sw	a2,44(a5)
    m->kind = kind;
     cb0:	0097ae23          	sw	s1,28(a5)
    m->index = metric_count;
     cb4:	02e7a023          	sw	a4,32(a5)
    m->total = total;
     cb8:	0327a823          	sw	s2,48(a5)
    m->hash = hash;
     cbc:	03d7ac23          	sw	t4,56(a5)
    m->errors = errors;
     cc0:	0307ae23          	sw	a6,60(a5)
    m->p = chosen;
     cc4:	01c7a023          	sw	t3,0(a5)
     cc8:	0067a223          	sw	t1,4(a5)
     ccc:	0117a423          	sw	a7,8(a5)
     cd0:	0087a623          	sw	s0,12(a5)
     cd4:	0077a823          	sw	t2,16(a5)
     cd8:	0057aa23          	sw	t0,20(a5)
     cdc:	01f7ac23          	sw	t6,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     ce0:	011587b3          	add	a5,a1,a7
    m->other = total > accounted ? total - accounted : 0U;
     ce4:	00000613          	li	a2,0
     ce8:	0527e463          	bltu	a5,s2,d30 <run_residual.constprop.0+0x430>
     cec:	01e686b3          	add	a3,a3,t5
    ++metric_count;
     cf0:	00170713          	addi	a4,a4,1
    m->other = total > accounted ? total - accounted : 0U;
     cf4:	02c6aa23          	sw	a2,52(a3)
    ++metric_count;
     cf8:	80e1a623          	sw	a4,-2036(gp) # 8000000c <metric_count>
    residual_add_hw(regs, a, b, &buf_verify, count);
#endif
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, count);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_ADD, len, ch, 1U, total, h, errors, chosen);
}
     cfc:	06c12403          	lw	s0,108(sp)
     d00:	06812483          	lw	s1,104(sp)
     d04:	06412903          	lw	s2,100(sp)
     d08:	05c12a03          	lw	s4,92(sp)
     d0c:	05812a83          	lw	s5,88(sp)
     d10:	07010113          	addi	sp,sp,112
     d14:	00008067          	ret
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     d18:	01388023          	sb	s3,0(a7)
    for (uint32_t i = 0; i < count; ++i) {
     d1c:	00150513          	addi	a0,a0,1
     d20:	00130313          	addi	t1,t1,1
     d24:	00188893          	addi	a7,a7,1
     d28:	e70510e3          	bne	a0,a6,b88 <run_residual.constprop.0+0x288>
     d2c:	ee1ff06f          	j	c0c <run_residual.constprop.0+0x30c>
    m->other = total > accounted ? total - accounted : 0U;
     d30:	40f90633          	sub	a2,s2,a5
     d34:	fb9ff06f          	j	cec <run_residual.constprop.0+0x3ec>

00000d38 <run_preact.constprop.0>:
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     d38:	f8010113          	addi	sp,sp,-128
    prof = (profile_t){0};
     d3c:	800017b7          	lui	a5,0x80001
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     d40:	06912c23          	sw	s1,120(sp)
     d44:	06812e23          	sw	s0,124(sp)
     d48:	07212a23          	sw	s2,116(sp)
     d4c:	07312823          	sw	s3,112(sp)
     d50:	05a12a23          	sw	s10,84(sp)
     d54:	05b12823          	sw	s11,80(sp)
    prof = (profile_t){0};
     d58:	01078793          	addi	a5,a5,16 # 80001010 <prof>
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     d5c:	00060493          	mv	s1,a2
    prof = (profile_t){0};
     d60:	0007a023          	sw	zero,0(a5)
     d64:	0007a223          	sw	zero,4(a5)
     d68:	0007a423          	sw	zero,8(a5)
     d6c:	0007a623          	sw	zero,12(a5)
     d70:	0007a823          	sw	zero,16(a5)
     d74:	0007aa23          	sw	zero,20(a5)
     d78:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d7c:	b0002df3          	csrr	s11,mcycle
    prof = (profile_t){0};
     d80:	0007a023          	sw	zero,0(a5)
     d84:	0007a223          	sw	zero,4(a5)
     d88:	0007a423          	sw	zero,8(a5)
     d8c:	0007a623          	sw	zero,12(a5)
     d90:	0007a823          	sw	zero,16(a5)
     d94:	0007aa23          	sw	zero,20(a5)
     d98:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d9c:	b0002473          	csrr	s0,mcycle
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
     da0:	80001e37          	lui	t3,0x80001
     da4:	044e0e13          	addi	t3,t3,68 # 80001044 <q_bias>
     da8:	000e2803          	lw	a6,0(t3)
     dac:	80000f37          	lui	t5,0x80000
     db0:	f00006b7          	lui	a3,0xf0000
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
     db4:	800018b7          	lui	a7,0x80001
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
     db8:	000f2603          	lw	a2,0(t5) # 80000000 <total_mmio_w>
     dbc:	0147a703          	lw	a4,20(a5)
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
     dc0:	03888893          	addi	a7,a7,56 # 80001038 <q_mult>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
     dc4:	4106a023          	sw	a6,1024(a3) # f0000400 <__crt0_stack_top+0x6fff0400>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
     dc8:	0008a683          	lw	a3,0(a7)
     dcc:	f0000337          	lui	t1,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
     dd0:	80001eb7          	lui	t4,0x80001
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
     dd4:	44d32023          	sw	a3,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
     dd8:	02ce8e93          	addi	t4,t4,44 # 8000102c <q_shift>
     ddc:	000ea683          	lw	a3,0(t4)
     de0:	00360613          	addi	a2,a2,3
     de4:	00cf2023          	sw	a2,0(t5)
     de8:	f0000837          	lui	a6,0xf0000
     dec:	40d006b3          	neg	a3,a3
     df0:	48d82023          	sw	a3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
     df4:	004e2603          	lw	a2,4(t3)
     df8:	f00006b7          	lui	a3,0xf0000
     dfc:	000f2283          	lw	t0,0(t5)
     e00:	40c6a223          	sw	a2,1028(a3) # f0000404 <__crt0_stack_top+0x6fff0404>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
     e04:	0048a683          	lw	a3,4(a7)
     e08:	f0000637          	lui	a2,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
     e0c:	00328293          	addi	t0,t0,3 # 3b000003 <__neorv32_ram_size+0x3aff0003>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
     e10:	44d62223          	sw	a3,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
     e14:	004eaf83          	lw	t6,4(t4)
     e18:	005f2023          	sw	t0,0(t5)
     e1c:	f00006b7          	lui	a3,0xf0000
     e20:	41f00fb3          	neg	t6,t6
     e24:	49f6a223          	sw	t6,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    PROF_WRITE(regs[REG_QGLOB], UINT32_C(0x007f0000));
     e28:	000f2f83          	lw	t6,0(t5)
     e2c:	00770713          	addi	a4,a4,7
     e30:	00e7aa23          	sw	a4,20(a5)
     e34:	001f8f93          	addi	t6,t6,1 # 45000001 <__neorv32_ram_size+0x44ff0001>
     e38:	01ff2023          	sw	t6,0(t5)
     e3c:	f0000737          	lui	a4,0xf0000
     e40:	007f06b7          	lui	a3,0x7f0
     e44:	4cd72023          	sw	a3,1216(a4) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     e48:	b0002773          	csrr	a4,mcycle
    prof.setup += cycle() - setup0;
     e4c:	0007a683          	lw	a3,0(a5)
    const uint32_t total_bytes = len * ch;
     e50:	00149313          	slli	t1,s1,0x1
     e54:	ffc37393          	andi	t2,t1,-4
    prof.setup += cycle() - setup0;
     e58:	00d70733          	add	a4,a4,a3
     e5c:	40870733          	sub	a4,a4,s0
     e60:	00e7a023          	sw	a4,0(a5)
    const uint32_t full_words = total_bytes >> 2;
     e64:	00235613          	srli	a2,t1,0x2
    for (uint32_t w = 0; w < full_words; ++w) {
     e68:	00a383b3          	add	t2,t2,a0
     e6c:	00050693          	mv	a3,a0
     e70:	00058813          	mv	a6,a1
     e74:	800002b7          	lui	t0,0x80000
     e78:	f0000fb7          	lui	t6,0xf0000
     e7c:	08060063          	beqz	a2,efc <run_preact.constprop.0+0x1c4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     e80:	b0002973          	csrr	s2,mcycle
        PROF_WRITE(regs[REG_VEC_PREACT], in->words[w]);
     e84:	000f2403          	lw	s0,0(t5)
     e88:	0147a703          	lw	a4,20(a5)
     e8c:	0006a983          	lw	s3,0(a3) # 7f0000 <__neorv32_ram_size+0x7e0000>
     e90:	00140413          	addi	s0,s0,1
     e94:	00170713          	addi	a4,a4,1
     e98:	008f2023          	sw	s0,0(t5)
     e9c:	00e7aa23          	sw	a4,20(a5)
     ea0:	113faa23          	sw	s3,276(t6) # f0000114 <__crt0_stack_top+0x6fff0114>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ea4:	b0002773          	csrr	a4,mcycle
        prof.move_in += cycle() - t0;
     ea8:	0047a403          	lw	s0,4(a5)
     eac:	00870733          	add	a4,a4,s0
     eb0:	41270733          	sub	a4,a4,s2
     eb4:	00e7a223          	sw	a4,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     eb8:	b0002973          	csrr	s2,mcycle
        out->words[w] = PROF_READ(regs[REG_VEC_PREACT]);
     ebc:	0042a403          	lw	s0,4(t0) # 80000004 <total_mmio_r>
     ec0:	0107a703          	lw	a4,16(a5)
     ec4:	00140413          	addi	s0,s0,1
     ec8:	0082a223          	sw	s0,4(t0)
     ecc:	114fa403          	lw	s0,276(t6)
     ed0:	00170713          	addi	a4,a4,1
     ed4:	00e7a823          	sw	a4,16(a5)
     ed8:	00882023          	sw	s0,0(a6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     edc:	b0002773          	csrr	a4,mcycle
        prof.move_out_wait += cycle() - t0;
     ee0:	0087a403          	lw	s0,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
     ee4:	00468693          	addi	a3,a3,4
     ee8:	00480813          	addi	a6,a6,4
        prof.move_out_wait += cycle() - t0;
     eec:	00870733          	add	a4,a4,s0
     ef0:	41270733          	sub	a4,a4,s2
     ef4:	00e7a423          	sw	a4,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
     ef8:	f87694e3          	bne	a3,t2,e80 <run_preact.constprop.0+0x148>
    const uint32_t rem = total_bytes & 3U;
     efc:	00337713          	andi	a4,t1,3
    if (rem) {
     f00:	08070e63          	beqz	a4,f9c <run_preact.constprop.0+0x264>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f04:	b0002ff3          	csrr	t6,mcycle
        PROF_WRITE(regs[REG_VEC_PREACT], in->words[full_words]);
     f08:	000f2803          	lw	a6,0(t5)
     f0c:	0147a683          	lw	a3,20(a5)
     f10:	00261713          	slli	a4,a2,0x2
     f14:	00e50733          	add	a4,a0,a4
     f18:	00072603          	lw	a2,0(a4)
     f1c:	00180713          	addi	a4,a6,1
     f20:	00ef2023          	sw	a4,0(t5)
     f24:	00168713          	addi	a4,a3,1
     f28:	f0000837          	lui	a6,0xf0000
     f2c:	00e7aa23          	sw	a4,20(a5)
     f30:	10c82a23          	sw	a2,276(a6) # f0000114 <__crt0_stack_top+0x6fff0114>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f34:	b0002773          	csrr	a4,mcycle
        prof.move_in += cycle() - t0;
     f38:	0047a683          	lw	a3,4(a5)
     f3c:	00d70733          	add	a4,a4,a3
     f40:	41f70733          	sub	a4,a4,t6
     f44:	00e7a223          	sw	a4,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f48:	b0002ff3          	csrr	t6,mcycle
        const uint32_t v = PROF_READ(regs[REG_VEC_PREACT]);
     f4c:	80000f37          	lui	t5,0x80000
     f50:	004f2603          	lw	a2,4(t5) # 80000004 <total_mmio_r>
     f54:	0107a683          	lw	a3,16(a5)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     f58:	ffc37713          	andi	a4,t1,-4
        const uint32_t v = PROF_READ(regs[REG_VEC_PREACT]);
     f5c:	00160613          	addi	a2,a2,1
     f60:	00cf2223          	sw	a2,4(t5)
     f64:	11482603          	lw	a2,276(a6)
     f68:	00168693          	addi	a3,a3,1
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     f6c:	00e58733          	add	a4,a1,a4
        const uint32_t v = PROF_READ(regs[REG_VEC_PREACT]);
     f70:	00d7a823          	sw	a3,16(a5)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     f74:	00c70023          	sb	a2,0(a4)
        for (uint32_t b = 0; b < rem; ++b)
     f78:	00237693          	andi	a3,t1,2
     f7c:	00068663          	beqz	a3,f88 <run_preact.constprop.0+0x250>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     f80:	00865613          	srli	a2,a2,0x8
     f84:	00c700a3          	sb	a2,1(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f88:	b00026f3          	csrr	a3,mcycle
        prof.move_out_wait += cycle() - t0;
     f8c:	0087a703          	lw	a4,8(a5)
     f90:	41f70733          	sub	a4,a4,t6
     f94:	00d70733          	add	a4,a4,a3
     f98:	00e7a423          	sw	a4,8(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f9c:	b0002ff3          	csrr	t6,mcycle
    const profile_t chosen = prof;
     fa0:	0007a283          	lw	t0,0(a5)
     fa4:	0047af03          	lw	t5,4(a5)
     fa8:	0087a803          	lw	a6,8(a5)
     fac:	00c7a603          	lw	a2,12(a5)
     fb0:	0107a683          	lw	a3,16(a5)
     fb4:	0147a703          	lw	a4,20(a5)
     fb8:	0187a783          	lw	a5,24(a5)
     fbc:	00512c23          	sw	t0,24(sp)
     fc0:	01e12e23          	sw	t5,28(sp)
     fc4:	03012023          	sw	a6,32(sp)
     fc8:	02c12223          	sw	a2,36(sp)
     fcc:	02d12423          	sw	a3,40(sp)
     fd0:	02e12623          	sw	a4,44(sp)
     fd4:	02f12823          	sw	a5,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     fd8:	b0002d73          	csrr	s10,mcycle
    uint32_t hash = UINT32_C(2166136261);
     fdc:	811ca837          	lui	a6,0x811ca
    for (uint32_t i = 0; i < count; ++i)
     fe0:	28030863          	beqz	t1,1270 <run_preact.constprop.0+0x538>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     fe4:	010006b7          	lui	a3,0x1000
     fe8:	00058793          	mv	a5,a1
     fec:	00b30633          	add	a2,t1,a1
    uint32_t hash = UINT32_C(2166136261);
     ff0:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     ff4:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     ff8:	0007c703          	lbu	a4,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     ffc:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1000:	01074833          	xor	a6,a4,a6
    1004:	02d80833          	mul	a6,a6,a3
    for (uint32_t i = 0; i < count; ++i)
    1008:	fef618e3          	bne	a2,a5,ff8 <run_preact.constprop.0+0x2c0>
    for (uint32_t pos = 0; pos < len; ++pos) {
    100c:	26048863          	beqz	s1,127c <run_preact.constprop.0+0x544>
    const uint32_t shift = q_shift[ch];
    1010:	004ea983          	lw	s3,4(t4)
    1014:	07412623          	sw	s4,108(sp)
    1018:	000eaa03          	lw	s4,0(t4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    101c:	00100793          	li	a5,1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1020:	0008a603          	lw	a2,0(a7)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1024:	01479933          	sll	s2,a5,s4
    1028:	013797b3          	sll	a5,a5,s3
    const int64_t product = (int64_t)corrected * q_mult[ch];
    102c:	0048a383          	lw	t2,4(a7)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1030:	fff90913          	addi	s2,s2,-1
    1034:	800028b7          	lui	a7,0x80002
    1038:	fff78413          	addi	s0,a5,-1
    103c:	07512423          	sw	s5,104(sp)
    1040:	07612223          	sw	s6,100(sp)
    1044:	07712023          	sw	s7,96(sp)
    1048:	05812e23          	sw	s8,92(sp)
    104c:	05912c23          	sw	s9,88(sp)
    const int32_t corrected = raw + q_bias[ch];
    1050:	004e2c03          	lw	s8,4(t3)
    1054:	000e2c83          	lw	s9,0(t3)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1058:	00195b93          	srli	s7,s2,0x1
    105c:	c5888e13          	addi	t3,a7,-936 # 80001c58 <buf_verify>
    1060:	00145b13          	srli	s6,s0,0x1
    1064:	c5888893          	addi	a7,a7,-936
    for (uint32_t pos = 0; pos < len; ++pos) {
    1068:	00000e93          	li	t4,0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    106c:	400002b7          	lui	t0,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1070:	07f00a93          	li	s5,127
    1074:	01012623          	sw	a6,12(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1078:	00050683          	lb	a3,0(a0)
    for (uint32_t pos = 0; pos < len; ++pos) {
    107c:	001e8e93          	addi	t4,t4,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1080:	00000f13          	li	t5,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    1084:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    1088:	019686b3          	add	a3,a3,s9
    const int64_t product = (int64_t)corrected * q_mult[ch];
    108c:	02c68733          	mul	a4,a3,a2
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1090:	00000813          	li	a6,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1094:	02c696b3          	mulh	a3,a3,a2
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1098:	005707b3          	add	a5,a4,t0
    109c:	00e7b733          	sltu	a4,a5,a4
    10a0:	01f7d793          	srli	a5,a5,0x1f
    10a4:	00d70733          	add	a4,a4,a3
    10a8:	00171713          	slli	a4,a4,0x1
    10ac:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    10b0:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    10b4:	00f976b3          	and	a3,s2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    10b8:	01770733          	add	a4,a4,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    10bc:	00d73733          	sltu	a4,a4,a3
    10c0:	4147d7b3          	sra	a5,a5,s4
    10c4:	00f70733          	add	a4,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    10c8:	00074a63          	bltz	a4,10dc <run_preact.constprop.0+0x3a4>
    10cc:	07f00f13          	li	t5,127
    10d0:	00eac663          	blt	s5,a4,10dc <run_preact.constprop.0+0x3a4>
    10d4:	01871f13          	slli	t5,a4,0x18
    10d8:	418f5f13          	srai	t5,t5,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    10dc:	01e88023          	sb	t5,0(a7)
    10e0:	00150683          	lb	a3,1(a0)
    for (uint32_t pos = 0; pos < len; ++pos) {
    10e4:	00250513          	addi	a0,a0,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    10e8:	00469693          	slli	a3,a3,0x4
    const int32_t corrected = raw + q_bias[ch];
    10ec:	018686b3          	add	a3,a3,s8
    const int64_t product = (int64_t)corrected * q_mult[ch];
    10f0:	02768733          	mul	a4,a3,t2
    10f4:	027696b3          	mulh	a3,a3,t2
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    10f8:	005707b3          	add	a5,a4,t0
    10fc:	00e7b733          	sltu	a4,a5,a4
    1100:	01f7d793          	srli	a5,a5,0x1f
    1104:	00d70733          	add	a4,a4,a3
    1108:	00171713          	slli	a4,a4,0x1
    110c:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1110:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1114:	00f47733          	and	a4,s0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1118:	016686b3          	add	a3,a3,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    111c:	00e6b733          	sltu	a4,a3,a4
    1120:	4137d7b3          	sra	a5,a5,s3
    1124:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1128:	0007ca63          	bltz	a5,113c <run_preact.constprop.0+0x404>
    112c:	07f00813          	li	a6,127
    1130:	00fac663          	blt	s5,a5,113c <run_preact.constprop.0+0x404>
    1134:	01879813          	slli	a6,a5,0x18
    1138:	41885813          	srai	a6,a6,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    113c:	010880a3          	sb	a6,1(a7)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1140:	00288893          	addi	a7,a7,2
    1144:	f29eeae3          	bltu	t4,s1,1078 <run_preact.constprop.0+0x340>
    1148:	00c12803          	lw	a6,12(sp)
    for (uint32_t i = 0; i < count; ++i)
    114c:	02030663          	beqz	t1,1178 <run_preact.constprop.0+0x440>
    1150:	006586b3          	add	a3,a1,t1
    uint32_t errors = 0;
    1154:	00000313          	li	t1,0
        errors += a[i] != b[i];
    1158:	00058783          	lb	a5,0(a1)
    115c:	000e0703          	lb	a4,0(t3)
    for (uint32_t i = 0; i < count; ++i)
    1160:	00158593          	addi	a1,a1,1
    1164:	001e0e13          	addi	t3,t3,1
        errors += a[i] != b[i];
    1168:	40e787b3          	sub	a5,a5,a4
    116c:	00f037b3          	snez	a5,a5
    1170:	00f30333          	add	t1,t1,a5
    for (uint32_t i = 0; i < count; ++i)
    1174:	feb692e3          	bne	a3,a1,1158 <run_preact.constprop.0+0x420>
    1178:	06c12a03          	lw	s4,108(sp)
    117c:	06812a83          	lw	s5,104(sp)
    1180:	06412b03          	lw	s6,100(sp)
    1184:	06012b83          	lw	s7,96(sp)
    1188:	05c12c03          	lw	s8,92(sp)
    118c:	05812c83          	lw	s9,88(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1190:	b0002673          	csrr	a2,mcycle
    verify_cycles += cycle() - t0;
    1194:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1198:	80c1a703          	lw	a4,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
    119c:	41a787b3          	sub	a5,a5,s10
    11a0:	00c787b3          	add	a5,a5,a2
    11a4:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    11a8:	03f00793          	li	a5,63
    11ac:	01812e03          	lw	t3,24(sp)
    11b0:	01c12883          	lw	a7,28(sp)
    11b4:	02012503          	lw	a0,32(sp)
    11b8:	02412403          	lw	s0,36(sp)
    11bc:	02812383          	lw	t2,40(sp)
    11c0:	02c12283          	lw	t0,44(sp)
    11c4:	03012f03          	lw	t5,48(sp)
    11c8:	08e7e063          	bltu	a5,a4,1248 <run_preact.constprop.0+0x510>
    m->kind = kind;
    11cc:	800006b7          	lui	a3,0x80000
    11d0:	01068693          	addi	a3,a3,16 # 80000010 <metrics>
    11d4:	00671e93          	slli	t4,a4,0x6
    11d8:	01d687b3          	add	a5,a3,t4
    m->len = len;
    11dc:	0297a223          	sw	s1,36(a5)
    m->ch = ch;
    11e0:	00200493          	li	s1,2
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    11e4:	011e0633          	add	a2,t3,a7
    m->ch = ch;
    11e8:	0297a423          	sw	s1,40(a5)
    const uint32_t total = cycle() - t0;
    11ec:	41bf8fb3          	sub	t6,t6,s11
    m->kind = kind;
    11f0:	00300913          	li	s2,3
    m->stride = stride;
    11f4:	00100493          	li	s1,1
    m->kind = kind;
    11f8:	0127ae23          	sw	s2,28(a5)
    m->index = metric_count;
    11fc:	02e7a023          	sw	a4,32(a5)
    m->stride = stride;
    1200:	0297a623          	sw	s1,44(a5)
    m->total = total;
    1204:	03f7a823          	sw	t6,48(a5)
    m->hash = hash;
    1208:	0307ac23          	sw	a6,56(a5)
    m->errors = errors;
    120c:	0267ae23          	sw	t1,60(a5)
    m->p = chosen;
    1210:	01c7a023          	sw	t3,0(a5)
    1214:	0117a223          	sw	a7,4(a5)
    1218:	00a7a423          	sw	a0,8(a5)
    121c:	0087a623          	sw	s0,12(a5)
    1220:	0077a823          	sw	t2,16(a5)
    1224:	0057aa23          	sw	t0,20(a5)
    1228:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    122c:	00a607b3          	add	a5,a2,a0
    m->other = total > accounted ? total - accounted : 0U;
    1230:	00000613          	li	a2,0
    1234:	03f7ea63          	bltu	a5,t6,1268 <run_preact.constprop.0+0x530>
    1238:	01d686b3          	add	a3,a3,t4
    ++metric_count;
    123c:	00170713          	addi	a4,a4,1
    m->other = total > accounted ? total - accounted : 0U;
    1240:	02c6aa23          	sw	a2,52(a3)
    ++metric_count;
    1244:	80e1a623          	sw	a4,-2036(gp) # 8000000c <metric_count>
}
    1248:	07c12403          	lw	s0,124(sp)
    124c:	07812483          	lw	s1,120(sp)
    1250:	07412903          	lw	s2,116(sp)
    1254:	07012983          	lw	s3,112(sp)
    1258:	05412d03          	lw	s10,84(sp)
    125c:	05012d83          	lw	s11,80(sp)
    1260:	08010113          	addi	sp,sp,128
    1264:	00008067          	ret
    m->other = total > accounted ? total - accounted : 0U;
    1268:	40ff8633          	sub	a2,t6,a5
    126c:	fcdff06f          	j	1238 <run_preact.constprop.0+0x500>
    uint32_t hash = UINT32_C(2166136261);
    1270:	dc580813          	addi	a6,a6,-571
    for (uint32_t pos = 0; pos < len; ++pos) {
    1274:	d8049ee3          	bnez	s1,1010 <run_preact.constprop.0+0x2d8>
    1278:	f19ff06f          	j	1190 <run_preact.constprop.0+0x458>
    uint32_t errors = 0;
    127c:	00000313          	li	t1,0
    1280:	f11ff06f          	j	1190 <run_preact.constprop.0+0x458>

00001284 <run_pool.constprop.0>:
static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
    1284:	fa010113          	addi	sp,sp,-96
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1288:	fff68393          	addi	t2,a3,-1
    prof = (profile_t){0};
    128c:	800017b7          	lui	a5,0x80001
static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
    1290:	04812e23          	sw	s0,92(sp)
    1294:	04912c23          	sw	s1,88(sp)
    1298:	05212a23          	sw	s2,84(sp)
    129c:	05312823          	sw	s3,80(sp)
    12a0:	05412623          	sw	s4,76(sp)
    prof = (profile_t){0};
    12a4:	01078793          	addi	a5,a5,16 # 80001010 <prof>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    12a8:	00c383b3          	add	t2,t2,a2
    12ac:	02d3de33          	divu	t3,t2,a3
    prof = (profile_t){0};
    12b0:	0007a023          	sw	zero,0(a5)
    12b4:	0007a223          	sw	zero,4(a5)
    12b8:	0007a423          	sw	zero,8(a5)
    12bc:	0007a623          	sw	zero,12(a5)
    12c0:	0007a823          	sw	zero,16(a5)
    12c4:	0007aa23          	sw	zero,20(a5)
    12c8:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12cc:	b0002373          	csrr	t1,mcycle
    if (stride == 2U) {
    12d0:	00200813          	li	a6,2
    prof = (profile_t){0};
    12d4:	0007a023          	sw	zero,0(a5)
    12d8:	0007a223          	sw	zero,4(a5)
    12dc:	0007a423          	sw	zero,8(a5)
    12e0:	0007a623          	sw	zero,12(a5)
    12e4:	0007a823          	sw	zero,16(a5)
    12e8:	0007aa23          	sw	zero,20(a5)
    12ec:	0007ac23          	sw	zero,24(a5)
    if (stride == 2U) {
    12f0:	37068a63          	beq	a3,a6,1664 <run_pool.constprop.0+0x3e0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12f4:	b0002f73          	csrr	t5,mcycle
        PROF_WRITE(regs[REG_VEC_PCFG], 0U);
    12f8:	80000eb7          	lui	t4,0x80000
    12fc:	000ea883          	lw	a7,0(t4) # 80000000 <total_mmio_w>
    1300:	0147a803          	lw	a6,20(a5)
    1304:	f00004b7          	lui	s1,0xf0000
    1308:	00188893          	addi	a7,a7,1
    130c:	00180813          	addi	a6,a6,1
    1310:	011ea023          	sw	a7,0(t4)
    1314:	0107aa23          	sw	a6,20(a5)
    1318:	1004a423          	sw	zero,264(s1) # f0000108 <__crt0_stack_top+0x6fff0108>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    131c:	b0002873          	csrr	a6,mcycle
        prof.setup += cycle() - setup0;
    1320:	0007a883          	lw	a7,0(a5)
    1324:	01180833          	add	a6,a6,a7
    1328:	41e80833          	sub	a6,a6,t5
    132c:	0107a023          	sw	a6,0(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1330:	b0002f73          	csrr	t5,mcycle
        PROF_WRITE(regs[REG_VEC_PMAX], in->words[0]);
    1334:	000ea883          	lw	a7,0(t4)
    1338:	0147a803          	lw	a6,20(a5)
    133c:	00052f83          	lw	t6,0(a0)
    1340:	00188893          	addi	a7,a7,1
    1344:	00180813          	addi	a6,a6,1
    1348:	011ea023          	sw	a7,0(t4)
    134c:	0107aa23          	sw	a6,20(a5)
    1350:	11f4a623          	sw	t6,268(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1354:	b0002873          	csrr	a6,mcycle
        prof.move_in += cycle() - t0;
    1358:	0047af83          	lw	t6,4(a5)
            out->words[k - 1U] = PROF_READ(regs[reg_out]);
    135c:	00271893          	slli	a7,a4,0x2
        const uint32_t pairs_w = len_in >> 1;
    1360:	00165913          	srli	s2,a2,0x1
        prof.move_in += cycle() - t0;
    1364:	01f80833          	add	a6,a6,t6
    1368:	41e80833          	sub	a6,a6,t5
    136c:	0107a223          	sw	a6,4(a5)
            out->words[k - 1U] = PROF_READ(regs[reg_out]);
    1370:	011484b3          	add	s1,s1,a7
    1374:	00450413          	addi	s0,a0,4
    1378:	00058293          	mv	t0,a1
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    137c:	00100f93          	li	t6,1
    1380:	80000f37          	lui	t5,0x80000
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[k]);
    1384:	f00009b7          	lui	s3,0xf0000
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    1388:	08090863          	beqz	s2,1418 <run_pool.constprop.0+0x194>
    138c:	05512423          	sw	s5,72(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1390:	b0002a73          	csrr	s4,mcycle
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[k]);
    1394:	000ea883          	lw	a7,0(t4)
    1398:	0147a803          	lw	a6,20(a5)
    139c:	00042a83          	lw	s5,0(s0)
    13a0:	00188893          	addi	a7,a7,1
    13a4:	00180813          	addi	a6,a6,1
    13a8:	011ea023          	sw	a7,0(t4)
    13ac:	0107aa23          	sw	a6,20(a5)
    13b0:	1159a623          	sw	s5,268(s3) # f000010c <__crt0_stack_top+0x6fff010c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    13b4:	b0002873          	csrr	a6,mcycle
            prof.move_in += cycle() - t0;
    13b8:	0047a883          	lw	a7,4(a5)
    13bc:	01180833          	add	a6,a6,a7
    13c0:	41480833          	sub	a6,a6,s4
    13c4:	0107a223          	sw	a6,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    13c8:	b0002a73          	csrr	s4,mcycle
            out->words[k - 1U] = PROF_READ(regs[reg_out]);
    13cc:	004f2883          	lw	a7,4(t5) # 80000004 <total_mmio_r>
    13d0:	0107a803          	lw	a6,16(a5)
    13d4:	0004aa83          	lw	s5,0(s1)
    13d8:	00188893          	addi	a7,a7,1
    13dc:	00180813          	addi	a6,a6,1
    13e0:	011f2223          	sw	a7,4(t5)
    13e4:	0107a823          	sw	a6,16(a5)
    13e8:	0152a023          	sw	s5,0(t0) # 40000000 <__neorv32_ram_size+0x3fff0000>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    13ec:	b0002873          	csrr	a6,mcycle
            prof.move_out_wait += cycle() - t0;
    13f0:	0087aa83          	lw	s5,8(a5)
    13f4:	000f8893          	mv	a7,t6
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    13f8:	00440413          	addi	s0,s0,4
            prof.move_out_wait += cycle() - t0;
    13fc:	01580833          	add	a6,a6,s5
    1400:	41480833          	sub	a6,a6,s4
    1404:	0107a423          	sw	a6,8(a5)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    1408:	001f8f93          	addi	t6,t6,1
    140c:	00428293          	addi	t0,t0,4
    1410:	f91910e3          	bne	s2,a7,1390 <run_pool.constprop.0+0x10c>
    1414:	04812a83          	lw	s5,72(sp)
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    1418:	fff60893          	addi	a7,a2,-1
    141c:	00189893          	slli	a7,a7,0x1
    1420:	01150833          	add	a6,a0,a7
    1424:	00080e83          	lb	t4,0(a6)
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    1428:	00161813          	slli	a6,a2,0x1
    142c:	fff80813          	addi	a6,a6,-1
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    1430:	011588b3          	add	a7,a1,a7
    1434:	01d88023          	sb	t4,0(a7)
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    1438:	010508b3          	add	a7,a0,a6
    143c:	00088e83          	lb	t4,0(a7)
    1440:	01058833          	add	a6,a1,a6
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    1444:	001e1893          	slli	a7,t3,0x1
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    1448:	01d80023          	sb	t4,0(a6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    144c:	b00022f3          	csrr	t0,mcycle
    const profile_t chosen = prof;
    1450:	0007a483          	lw	s1,0(a5)
    1454:	0047a403          	lw	s0,4(a5)
    1458:	0087af83          	lw	t6,8(a5)
    145c:	00c7af03          	lw	t5,12(a5)
    1460:	0107ae83          	lw	t4,16(a5)
    1464:	0147a803          	lw	a6,20(a5)
    1468:	0187a783          	lw	a5,24(a5)
    146c:	00912423          	sw	s1,8(sp)
    1470:	00812623          	sw	s0,12(sp)
    1474:	01f12823          	sw	t6,16(sp)
    1478:	01e12a23          	sw	t5,20(sp)
    147c:	01d12c23          	sw	t4,24(sp)
    1480:	01012e23          	sw	a6,28(sp)
    1484:	02f12023          	sw	a5,32(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1488:	b0002473          	csrr	s0,mcycle
    for (uint32_t i = 0; i < count; ++i)
    148c:	3a088263          	beqz	a7,1830 <run_pool.constprop.0+0x5ac>
    uint32_t hash = UINT32_C(2166136261);
    1490:	811caeb7          	lui	t4,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1494:	01000f37          	lui	t5,0x1000
    1498:	00058793          	mv	a5,a1
    149c:	01158fb3          	add	t6,a1,a7
    uint32_t hash = UINT32_C(2166136261);
    14a0:	dc5e8e93          	addi	t4,t4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14a4:	193f0f13          	addi	t5,t5,403 # 1000193 <__neorv32_ram_size+0xff0193>
    14a8:	0007c803          	lbu	a6,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    14ac:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14b0:	01d84833          	xor	a6,a6,t4
    14b4:	03e80eb3          	mul	t4,a6,t5
    for (uint32_t i = 0; i < count; ++i)
    14b8:	feff98e3          	bne	t6,a5,14a8 <run_pool.constprop.0+0x224>
    if (is_avg) avgpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
    14bc:	04400793          	li	a5,68
    14c0:	2cf70a63          	beq	a4,a5,1794 <run_pool.constprop.0+0x510>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    14c4:	38d3e263          	bltu	t2,a3,1848 <run_pool.constprop.0+0x5c4>
    14c8:	800027b7          	lui	a5,0x80002
    14cc:	00050813          	mv	a6,a0
    14d0:	00169913          	slli	s2,a3,0x1
    14d4:	c5878513          	addi	a0,a5,-936 # 80001c58 <buf_verify>
    uint32_t hash = UINT32_C(2166136261);
    14d8:	00100f13          	li	t5,1
    14dc:	c5878793          	addi	a5,a5,-936
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    14e0:	00000f93          	li	t6,0
            int8_t v = in[i0 * 2U + c];
    14e4:	00080483          	lb	s1,0(a6)
            if (has_next) {
    14e8:	12cf6063          	bltu	t5,a2,1608 <run_pool.constprop.0+0x384>
            out[pos * 2U + c] = v;
    14ec:	00978023          	sb	s1,0(a5)
            int8_t v = in[i0 * 2U + c];
    14f0:	00180383          	lb	t2,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    14f4:	001f8f93          	addi	t6,t6,1
    14f8:	00df0f33          	add	t5,t5,a3
            out[pos * 2U + c] = v;
    14fc:	007780a3          	sb	t2,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1500:	01280833          	add	a6,a6,s2
    1504:	00278793          	addi	a5,a5,2
    1508:	fdcfeee3          	bltu	t6,t3,14e4 <run_pool.constprop.0+0x260>
    for (uint32_t i = 0; i < count; ++i)
    150c:	02088663          	beqz	a7,1538 <run_pool.constprop.0+0x2b4>
    1510:	00a88e33          	add	t3,a7,a0
    uint32_t errors = 0;
    1514:	00000893          	li	a7,0
        errors += a[i] != b[i];
    1518:	00058783          	lb	a5,0(a1)
    151c:	00050803          	lb	a6,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    1520:	00150513          	addi	a0,a0,1
    1524:	00158593          	addi	a1,a1,1
        errors += a[i] != b[i];
    1528:	410787b3          	sub	a5,a5,a6
    152c:	00f037b3          	snez	a5,a5
    1530:	00f888b3          	add	a7,a7,a5
    for (uint32_t i = 0; i < count; ++i)
    1534:	ffc512e3          	bne	a0,t3,1518 <run_pool.constprop.0+0x294>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1538:	b0002873          	csrr	a6,mcycle
    verify_cycles += cycle() - t0;
    153c:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1540:	80c1a583          	lw	a1,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
    1544:	408787b3          	sub	a5,a5,s0
    1548:	010787b3          	add	a5,a5,a6
    154c:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1550:	03f00793          	li	a5,63
    1554:	00812383          	lw	t2,8(sp)
    1558:	00c12f83          	lw	t6,12(sp)
    155c:	01012f03          	lw	t5,16(sp)
    1560:	01412a03          	lw	s4,20(sp)
    1564:	01812983          	lw	s3,24(sp)
    1568:	01c12903          	lw	s2,28(sp)
    156c:	02012483          	lw	s1,32(sp)
    1570:	06b7ee63          	bltu	a5,a1,15ec <run_pool.constprop.0+0x368>
    m->kind = kind;
    1574:	80000537          	lui	a0,0x80000
    1578:	01050513          	addi	a0,a0,16 # 80000010 <metrics>
    157c:	00659413          	slli	s0,a1,0x6
    1580:	008507b3          	add	a5,a0,s0
    1584:	fbe70713          	addi	a4,a4,-66
    1588:	00e7ae23          	sw	a4,28(a5)
    const uint32_t total = cycle() - t0;
    158c:	406282b3          	sub	t0,t0,t1
    m->ch = ch;
    1590:	00200713          	li	a4,2
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    1594:	01f38833          	add	a6,t2,t6
    m->ch = ch;
    1598:	02e7a423          	sw	a4,40(a5)
    m->index = metric_count;
    159c:	02b7a023          	sw	a1,32(a5)
    m->len = len;
    15a0:	02c7a223          	sw	a2,36(a5)
    m->stride = stride;
    15a4:	02d7a623          	sw	a3,44(a5)
    m->total = total;
    15a8:	0257a823          	sw	t0,48(a5)
    m->hash = hash;
    15ac:	03d7ac23          	sw	t4,56(a5)
    m->errors = errors;
    15b0:	0317ae23          	sw	a7,60(a5)
    m->p = chosen;
    15b4:	0077a023          	sw	t2,0(a5)
    15b8:	01f7a223          	sw	t6,4(a5)
    15bc:	01e7a423          	sw	t5,8(a5)
    15c0:	0147a623          	sw	s4,12(a5)
    15c4:	0137a823          	sw	s3,16(a5)
    15c8:	0127aa23          	sw	s2,20(a5)
    15cc:	0097ac23          	sw	s1,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    15d0:	01e807b3          	add	a5,a6,t5
    m->other = total > accounted ? total - accounted : 0U;
    15d4:	00000713          	li	a4,0
    15d8:	0857e263          	bltu	a5,t0,165c <run_pool.constprop.0+0x3d8>
    15dc:	00850533          	add	a0,a0,s0
    ++metric_count;
    15e0:	00158593          	addi	a1,a1,1
    m->other = total > accounted ? total - accounted : 0U;
    15e4:	02e52a23          	sw	a4,52(a0)
    ++metric_count;
    15e8:	80b1a623          	sw	a1,-2036(gp) # 8000000c <metric_count>
}
    15ec:	05c12403          	lw	s0,92(sp)
    15f0:	05812483          	lw	s1,88(sp)
    15f4:	05412903          	lw	s2,84(sp)
    15f8:	05012983          	lw	s3,80(sp)
    15fc:	04c12a03          	lw	s4,76(sp)
    1600:	06010113          	addi	sp,sp,96
    1604:	00008067          	ret
                if (v1 > v) v = v1;
    1608:	00284383          	lbu	t2,2(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    160c:	001f8f93          	addi	t6,t6,1
    1610:	00df0f33          	add	t5,t5,a3
                if (v1 > v) v = v1;
    1614:	01839993          	slli	s3,t2,0x18
    1618:	4189d993          	srai	s3,s3,0x18
    161c:	0099d463          	bge	s3,s1,1624 <run_pool.constprop.0+0x3a0>
    1620:	00048393          	mv	t2,s1
            out[pos * 2U + c] = v;
    1624:	00778023          	sb	t2,0(a5)
                if (v1 > v) v = v1;
    1628:	00384483          	lbu	s1,3(a6)
    162c:	00184383          	lbu	t2,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1630:	01280833          	add	a6,a6,s2
                if (v1 > v) v = v1;
    1634:	01849993          	slli	s3,s1,0x18
    1638:	01839a13          	slli	s4,t2,0x18
    163c:	4189d993          	srai	s3,s3,0x18
    1640:	418a5a13          	srai	s4,s4,0x18
    1644:	013a5463          	bge	s4,s3,164c <run_pool.constprop.0+0x3c8>
    1648:	00048393          	mv	t2,s1
            out[pos * 2U + c] = v;
    164c:	007780a3          	sb	t2,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1650:	00278793          	addi	a5,a5,2
    1654:	e9cfe8e3          	bltu	t6,t3,14e4 <run_pool.constprop.0+0x260>
    1658:	eb5ff06f          	j	150c <run_pool.constprop.0+0x288>
    m->other = total > accounted ? total - accounted : 0U;
    165c:	40f28733          	sub	a4,t0,a5
    1660:	f7dff06f          	j	15dc <run_pool.constprop.0+0x358>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1664:	b0002f73          	csrr	t5,mcycle
        PROF_WRITE(regs[REG_VEC_PCFG], 1U);
    1668:	80000eb7          	lui	t4,0x80000
    166c:	000ea883          	lw	a7,0(t4) # 80000000 <total_mmio_w>
    1670:	0147a803          	lw	a6,20(a5)
    1674:	f0000937          	lui	s2,0xf0000
    1678:	00188893          	addi	a7,a7,1
    167c:	00180813          	addi	a6,a6,1
    1680:	0107aa23          	sw	a6,20(a5)
    1684:	011ea023          	sw	a7,0(t4)
    1688:	00100813          	li	a6,1
    168c:	11092423          	sw	a6,264(s2) # f0000108 <__crt0_stack_top+0x6fff0108>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1690:	b0002873          	csrr	a6,mcycle
        prof.setup += cycle() - setup0;
    1694:	0007af83          	lw	t6,0(a5)
            out->words[ow] = PROF_READ(regs[reg_out]);
    1698:	00271893          	slli	a7,a4,0x2
    169c:	ffc67493          	andi	s1,a2,-4
        prof.setup += cycle() - setup0;
    16a0:	01f80833          	add	a6,a6,t6
    16a4:	41e80833          	sub	a6,a6,t5
    16a8:	0107a023          	sw	a6,0(a5)
        const uint32_t full_words = (len_in >> 2);
    16ac:	00265813          	srli	a6,a2,0x2
            out->words[ow] = PROF_READ(regs[reg_out]);
    16b0:	01190933          	add	s2,s2,a7
    16b4:	00050f93          	mv	t6,a0
    16b8:	00058893          	mv	a7,a1
    16bc:	00b484b3          	add	s1,s1,a1
    16c0:	80000f37          	lui	t5,0x80000
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow]);
    16c4:	f0000437          	lui	s0,0xf0000
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    16c8:	08080463          	beqz	a6,1750 <run_pool.constprop.0+0x4cc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    16cc:	b00029f3          	csrr	s3,mcycle
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow]);
    16d0:	000faa03          	lw	s4,0(t6)
    16d4:	000ea283          	lw	t0,0(t4)
    16d8:	0147a803          	lw	a6,20(a5)
    16dc:	11442623          	sw	s4,268(s0) # f000010c <__crt0_stack_top+0x6fff010c>
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow + 1U]);
    16e0:	004faa03          	lw	s4,4(t6)
    16e4:	00228293          	addi	t0,t0,2
    16e8:	00280813          	addi	a6,a6,2
    16ec:	005ea023          	sw	t0,0(t4)
    16f0:	0107aa23          	sw	a6,20(a5)
    16f4:	11442623          	sw	s4,268(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    16f8:	b0002873          	csrr	a6,mcycle
            prof.move_in += cycle() - t0;
    16fc:	0047a283          	lw	t0,4(a5)
    1700:	00580833          	add	a6,a6,t0
    1704:	41380833          	sub	a6,a6,s3
    1708:	0107a223          	sw	a6,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    170c:	b00029f3          	csrr	s3,mcycle
            out->words[ow] = PROF_READ(regs[reg_out]);
    1710:	004f2283          	lw	t0,4(t5) # 80000004 <total_mmio_r>
    1714:	0107a803          	lw	a6,16(a5)
    1718:	00092a03          	lw	s4,0(s2)
    171c:	00128293          	addi	t0,t0,1
    1720:	00180813          	addi	a6,a6,1
    1724:	005f2223          	sw	t0,4(t5)
    1728:	0107a823          	sw	a6,16(a5)
    172c:	0148a023          	sw	s4,0(a7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1730:	b0002873          	csrr	a6,mcycle
            prof.move_out_wait += cycle() - t0;
    1734:	0087a283          	lw	t0,8(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    1738:	00488893          	addi	a7,a7,4
    173c:	008f8f93          	addi	t6,t6,8
            prof.move_out_wait += cycle() - t0;
    1740:	00580833          	add	a6,a6,t0
    1744:	41380833          	sub	a6,a6,s3
    1748:	0107a423          	sw	a6,8(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    174c:	f89890e3          	bne	a7,s1,16cc <run_pool.constprop.0+0x448>
        if (len_in & 1U) {
    1750:	00167813          	andi	a6,a2,1
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    1754:	001e1893          	slli	a7,t3,0x1
        if (len_in & 1U) {
    1758:	ce080ae3          	beqz	a6,144c <run_pool.constprop.0+0x1c8>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    175c:	fff60813          	addi	a6,a2,-1
    1760:	00181813          	slli	a6,a6,0x1
    1764:	01050833          	add	a6,a0,a6
    1768:	00080f03          	lb	t5,0(a6)
    176c:	fffe0e93          	addi	t4,t3,-1
    1770:	001e9e93          	slli	t4,t4,0x1
    1774:	01d58eb3          	add	t4,a1,t4
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    1778:	00161813          	slli	a6,a2,0x1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    177c:	01ee8023          	sb	t5,0(t4)
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    1780:	01050833          	add	a6,a0,a6
    1784:	fff80e83          	lb	t4,-1(a6)
    1788:	01158833          	add	a6,a1,a7
    178c:	ffd80fa3          	sb	t4,-1(a6)
    1790:	cbdff06f          	j	144c <run_pool.constprop.0+0x1c8>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1794:	0ad3ea63          	bltu	t2,a3,1848 <run_pool.constprop.0+0x5c4>
    1798:	800027b7          	lui	a5,0x80002
    179c:	00050813          	mv	a6,a0
    17a0:	00169913          	slli	s2,a3,0x1
    17a4:	c5878513          	addi	a0,a5,-936 # 80001c58 <buf_verify>
    uint32_t hash = UINT32_C(2166136261);
    17a8:	00100f93          	li	t6,1
    17ac:	c5878793          	addi	a5,a5,-936
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    17b0:	00000f13          	li	t5,0
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    17b4:	00080383          	lb	t2,0(a6)
        if (i0 + 1U < len_in) {
    17b8:	02cfe663          	bltu	t6,a2,17e4 <run_pool.constprop.0+0x560>
            out[pos * 2U] = in[i0 * 2U];
    17bc:	00778023          	sb	t2,0(a5)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
    17c0:	00180383          	lb	t2,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    17c4:	001f0f13          	addi	t5,t5,1
    17c8:	00df8fb3          	add	t6,t6,a3
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    17cc:	007780a3          	sb	t2,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    17d0:	01280833          	add	a6,a6,s2
    17d4:	00278793          	addi	a5,a5,2
    17d8:	d3cf7ae3          	bgeu	t5,t3,150c <run_pool.constprop.0+0x288>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    17dc:	00080383          	lb	t2,0(a6)
        if (i0 + 1U < len_in) {
    17e0:	fccffee3          	bgeu	t6,a2,17bc <run_pool.constprop.0+0x538>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    17e4:	00280483          	lb	s1,2(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    17e8:	00278793          	addi	a5,a5,2
    17ec:	001f0f13          	addi	t5,t5,1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    17f0:	007484b3          	add	s1,s1,t2
    17f4:	01f4d393          	srli	t2,s1,0x1f
    17f8:	009383b3          	add	t2,t2,s1
    17fc:	4013d393          	srai	t2,t2,0x1
    1800:	fe778f23          	sb	t2,-2(a5)
    1804:	00380383          	lb	t2,3(a6)
    1808:	00180483          	lb	s1,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    180c:	00df8fb3          	add	t6,t6,a3
    1810:	01280833          	add	a6,a6,s2
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1814:	007484b3          	add	s1,s1,t2
    1818:	01f4d393          	srli	t2,s1,0x1f
    181c:	009383b3          	add	t2,t2,s1
    1820:	4013d393          	srai	t2,t2,0x1
    1824:	fe778fa3          	sb	t2,-1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1828:	f9cf66e3          	bltu	t5,t3,17b4 <run_pool.constprop.0+0x530>
    182c:	ce1ff06f          	j	150c <run_pool.constprop.0+0x288>
    uint32_t hash = UINT32_C(2166136261);
    1830:	811caeb7          	lui	t4,0x811ca
    if (is_avg) avgpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
    1834:	04400793          	li	a5,68
    uint32_t hash = UINT32_C(2166136261);
    1838:	dc5e8e93          	addi	t4,t4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    if (is_avg) avgpool_2ch(in->bytes, buf_verify.bytes, len_in, stride);
    183c:	00f70c63          	beq	a4,a5,1854 <run_pool.constprop.0+0x5d0>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1840:	c8d3f4e3          	bgeu	t2,a3,14c8 <run_pool.constprop.0+0x244>
    1844:	cf5ff06f          	j	1538 <run_pool.constprop.0+0x2b4>
    1848:	80002537          	lui	a0,0x80002
    184c:	c5850513          	addi	a0,a0,-936 # 80001c58 <buf_verify>
    1850:	cc1ff06f          	j	1510 <run_pool.constprop.0+0x28c>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1854:	f4d3f2e3          	bgeu	t2,a3,1798 <run_pool.constprop.0+0x514>
    1858:	ce1ff06f          	j	1538 <run_pool.constprop.0+0x2b4>

0000185c <run_conv_layer.constprop.0>:
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_DENSE, flat_len, 3U, 1U, total, h, 0U, chosen);
}
#endif

static int run_conv_layer(
    185c:	f7010113          	addi	sp,sp,-144
    1860:	80001eb7          	lui	t4,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1864:	00196337          	lui	t1,0x196
    1868:	3c6efe37          	lui	t3,0x3c6ef
static int run_conv_layer(
    186c:	07312e23          	sw	s3,124(sp)
    1870:	07512a23          	sw	s5,116(sp)
    1874:	07612823          	sw	s6,112(sp)
    1878:	07712623          	sw	s7,108(sp)
    187c:	07812423          	sw	s8,104(sp)
    1880:	07912223          	sw	s9,100(sp)
    1884:	00060b13          	mv	s6,a2
    1888:	00068993          	mv	s3,a3
    188c:	00088c13          	mv	s8,a7
    1890:	08112623          	sw	ra,140(sp)
    1894:	08812423          	sw	s0,136(sp)
    1898:	08912223          	sw	s1,132(sp)
    189c:	09212023          	sw	s2,128(sp)
    18a0:	07412c23          	sw	s4,120(sp)
    18a4:	07a12023          	sw	s10,96(sp)
    18a8:	05b12e23          	sw	s11,92(sp)
    18ac:	00070a93          	mv	s5,a4
    18b0:	00058c93          	mv	s9,a1
    18b4:	00078b93          	mv	s7,a5
    volatile void *regs_ptr, uint32_t *rng, const act_tensor_t *in, act_tensor_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t stride, int32_t clamp_min, uint32_t *conv_cyc) {
    fill_i8(w_buf.bytes, KERNEL * c_in * 2U, rng);
    18b8:	00571613          	slli	a2,a4,0x5
    for (uint32_t i = 0; i < count; ++i)
    18bc:	050e8893          	addi	a7,t4,80 # 80001050 <w_buf>
    18c0:	00000693          	li	a3,0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18c4:	60d30313          	addi	t1,t1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    18c8:	35fe0e13          	addi	t3,t3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    18cc:	00052783          	lw	a5,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    18d0:	00188893          	addi	a7,a7,1
    18d4:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18d8:	026787b3          	mul	a5,a5,t1
    18dc:	01c787b3          	add	a5,a5,t3
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    18e0:	0187d713          	srli	a4,a5,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18e4:	00f52023          	sw	a5,0(a0)
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    18e8:	f8070793          	addi	a5,a4,-128
        dst[i] = lcg_i8(state);
    18ec:	fef88fa3          	sb	a5,-1(a7)
    for (uint32_t i = 0; i < count; ++i)
    18f0:	fcc6eee3          	bltu	a3,a2,18cc <run_conv_layer.constprop.0+0x70>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18f4:	00052783          	lw	a5,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    18f8:	800015b7          	lui	a1,0x80001
    18fc:	04458593          	addi	a1,a1,68 # 80001044 <q_bias>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1900:	026787b3          	mul	a5,a5,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1904:	400008b7          	lui	a7,0x40000
    1908:	fff88f13          	addi	t5,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    190c:	800016b7          	lui	a3,0x80001
    1910:	03868693          	addi	a3,a3,56 # 80001038 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1914:	80001737          	lui	a4,0x80001
    1918:	02c70713          	addi	a4,a4,44 # 8000102c <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    191c:	01c787b3          	add	a5,a5,t3
    1920:	02678fb3          	mul	t6,a5,t1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1924:	0147d793          	srli	a5,a5,0x14
    1928:	80078793          	addi	a5,a5,-2048
    192c:	00f5a023          	sw	a5,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1930:	01cf8fb3          	add	t6,t6,t3
    1934:	026f87b3          	mul	a5,t6,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1938:	01efffb3          	and	t6,t6,t5
    193c:	011fefb3          	or	t6,t6,a7
    1940:	01f6a023          	sw	t6,0(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1944:	01c787b3          	add	a5,a5,t3
    1948:	02678fb3          	mul	t6,a5,t1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    194c:	0187d793          	srli	a5,a5,0x18
    1950:	0077f793          	andi	a5,a5,7
    1954:	00578793          	addi	a5,a5,5
    1958:	00f72023          	sw	a5,0(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    195c:	01cf87b3          	add	a5,t6,t3
    1960:	02678fb3          	mul	t6,a5,t1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1964:	0147d793          	srli	a5,a5,0x14
    1968:	80078793          	addi	a5,a5,-2048
    196c:	00f5a223          	sw	a5,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1970:	01cf8fb3          	add	t6,t6,t3
    1974:	026f87b3          	mul	a5,t6,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1978:	01efffb3          	and	t6,t6,t5
    197c:	011fe8b3          	or	a7,t6,a7
    1980:	0116a223          	sw	a7,4(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1984:	01c787b3          	add	a5,a5,t3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1988:	0187d893          	srli	a7,a5,0x18
    198c:	0078f893          	andi	a7,a7,7
    1990:	00588893          	addi	a7,a7,5
    1994:	01172223          	sw	a7,4(a4)
    for (uint32_t c = 0; c < ch; ++c) {
    1998:	00f52023          	sw	a5,0(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    199c:	b00027f3          	csrr	a5,mcycle
    prof = (profile_t){0};
    19a0:	80001437          	lui	s0,0x80001
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    19a4:	fffb8d93          	addi	s11,s7,-1
    prof = (profile_t){0};
    19a8:	01040413          	addi	s0,s0,16 # 80001010 <prof>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    19ac:	013d8db3          	add	s11,s11,s3
    19b0:	037dda33          	divu	s4,s11,s7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    19b4:	00f12623          	sw	a5,12(sp)
    prof = (profile_t){0};
    19b8:	00042023          	sw	zero,0(s0)
    19bc:	00042223          	sw	zero,4(s0)
    19c0:	00042423          	sw	zero,8(s0)
    19c4:	00042623          	sw	zero,12(s0)
    19c8:	00042823          	sw	zero,16(s0)
    19cc:	00042a23          	sw	zero,20(s0)
    19d0:	00042c23          	sw	zero,24(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    19d4:	b0002d73          	csrr	s10,mcycle
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    19d8:	fffa8793          	addi	a5,s5,-1
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    19dc:	ffeb8513          	addi	a0,s7,-2
    19e0:	00c99893          	slli	a7,s3,0xc
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    19e4:	00f037b3          	snez	a5,a5
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    19e8:	00153513          	seqz	a0,a0
    19ec:	0117e7b3          	or	a5,a5,a7
    19f0:	00651513          	slli	a0,a0,0x6
    19f4:	00001337          	lui	t1,0x1
    19f8:	00a7e7b3          	or	a5,a5,a0
    19fc:	f0830313          	addi	t1,t1,-248 # f08 <run_preact.constprop.0+0x1d0>
    1a00:	80000937          	lui	s2,0x80000
    1a04:	f00004b7          	lui	s1,0xf0000
    1a08:	0067e7b3          	or	a5,a5,t1
    1a0c:	00092f03          	lw	t5,0(s2) # 80000000 <total_mmio_w>
    1a10:	00f4a623          	sw	a5,12(s1) # f000000c <__crt0_stack_top+0x6fff000c>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1a14:	0005a303          	lw	t1,0(a1)
    1a18:	f00007b7          	lui	a5,0xf0000
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    1a1c:	01442503          	lw	a0,20(s0)
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1a20:	4067a023          	sw	t1,1024(a5) # f0000400 <__crt0_stack_top+0x6fff0400>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1a24:	0006a783          	lw	a5,0(a3)
    1a28:	f0000e37          	lui	t3,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1a2c:	004f0f13          	addi	t5,t5,4
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1a30:	44fe2023          	sw	a5,1088(t3) # f0000440 <__crt0_stack_top+0x6fff0440>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1a34:	00072783          	lw	a5,0(a4)
    1a38:	01e92023          	sw	t5,0(s2)
    1a3c:	f0000337          	lui	t1,0xf0000
    1a40:	40f007b3          	neg	a5,a5
    1a44:	48f32023          	sw	a5,1152(t1) # f0000480 <__crt0_stack_top+0x6fff0480>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1a48:	0045af03          	lw	t5,4(a1)
    1a4c:	f00007b7          	lui	a5,0xf0000
    1a50:	00092583          	lw	a1,0(s2)
    1a54:	41e7a223          	sw	t5,1028(a5) # f0000404 <__crt0_stack_top+0x6fff0404>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1a58:	0046a783          	lw	a5,4(a3)
    1a5c:	f00006b7          	lui	a3,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1a60:	00358593          	addi	a1,a1,3
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1a64:	44f6a223          	sw	a5,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1a68:	00472783          	lw	a5,4(a4)
    1a6c:	00b92023          	sw	a1,0(s2)
    1a70:	f0000f37          	lui	t5,0xf0000
    1a74:	40f007b3          	neg	a5,a5
    1a78:	48ff2223          	sw	a5,1156(t5) # f0000484 <__crt0_stack_top+0x6fff0484>
    PROF_WRITE(regs[REG_QGLOB], (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16));
    1a7c:	00092703          	lw	a4,0(s2)
    1a80:	000105b7          	lui	a1,0x10
    1a84:	00881793          	slli	a5,a6,0x8
    1a88:	f0058593          	addi	a1,a1,-256 # ff00 <__crt0_copy_data_src_begin+0xc124>
    1a8c:	00170713          	addi	a4,a4,1
    1a90:	00e92023          	sw	a4,0(s2)
    1a94:	00b7f7b3          	and	a5,a5,a1
    1a98:	007f0737          	lui	a4,0x7f0
    1a9c:	00e7e7b3          	or	a5,a5,a4
    1aa0:	4cf4a023          	sw	a5,1216(s1)
    1aa4:	00850713          	addi	a4,a0,8
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1aa8:	00265613          	srli	a2,a2,0x2
    1aac:	050e8593          	addi	a1,t4,80
    1ab0:	f0001537          	lui	a0,0xf0001
    PROF_WRITE(regs[REG_QGLOB], (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16));
    1ab4:	00e42a23          	sw	a4,20(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1ab8:	f08fe0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("fence" ::: "memory");
    1abc:	0ff0000f          	fence
    PROF_WRITE(regs[REG_SPAD_IN], (uint32_t)(uintptr_t)in);
    1ac0:	00092703          	lw	a4,0(s2)
    1ac4:	01442783          	lw	a5,20(s0)
    1ac8:	0194a823          	sw	s9,16(s1)
    PROF_WRITE(regs[REG_SPAD_OUT], (uint32_t)(uintptr_t)out);
    1acc:	00270713          	addi	a4,a4,2 # 7f0002 <__neorv32_ram_size+0x7e0002>
    1ad0:	00278793          	addi	a5,a5,2
    1ad4:	00e92023          	sw	a4,0(s2)
    1ad8:	00f42a23          	sw	a5,20(s0)
    1adc:	000b0693          	mv	a3,s6
    1ae0:	0164aa23          	sw	s6,20(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1ae4:	b00027f3          	csrr	a5,mcycle
    prof.setup += cycle() - setup0;
    1ae8:	00042703          	lw	a4,0(s0)
    1aec:	005b9c93          	slli	s9,s7,0x5
    1af0:	417c83b3          	sub	t2,s9,s7
    1af4:	00e787b3          	add	a5,a5,a4
    1af8:	41a787b3          	sub	a5,a5,s10
    1afc:	000018b7          	lui	a7,0x1
    1b00:	00f42023          	sw	a5,0(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1b04:	00938393          	addi	t2,t2,9
    uint32_t pushed_steps = 0;
    1b08:	00000713          	li	a4,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1b0c:	00000293          	li	t0,0
    1b10:	800007b7          	lui	a5,0x80000
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1b14:	02000d13          	li	s10,32
        PROF_WRITE(regs[REG_START], start);
    1b18:	f0000fb7          	lui	t6,0xf0000
    1b1c:	80088893          	addi	a7,a7,-2048 # 800 <conv1d_sw.constprop.0+0x5f8>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1b20:	117dee63          	bltu	s11,s7,1c3c <run_conv_layer.constprop.0+0x3e0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b24:	b0002573          	csrr	a0,mcycle
        if (need_end > len_in) need_end = len_in;
    1b28:	00098613          	mv	a2,s3
    1b2c:	0133f463          	bgeu	t2,s3,1b34 <run_conv_layer.constprop.0+0x2d8>
    1b30:	00038613          	mv	a2,t2
        if (pushed_steps < need_end) {
    1b34:	00000813          	li	a6,0
    1b38:	02c77463          	bgeu	a4,a2,1b60 <run_conv_layer.constprop.0+0x304>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1b3c:	02ca8633          	mul	a2,s5,a2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1b40:	02ea85b3          	mul	a1,s5,a4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1b44:	00360613          	addi	a2,a2,3
            pushed_steps = (need_words << 2) / c_in;
    1b48:	ffc67813          	andi	a6,a2,-4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1b4c:	00265613          	srli	a2,a2,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1b50:	0025d593          	srli	a1,a1,0x2
            const uint32_t nw = need_words - start_word;
    1b54:	40b60633          	sub	a2,a2,a1
            pushed_steps = (need_words << 2) / c_in;
    1b58:	03585733          	divu	a4,a6,s5
        start |= (input_words << 20) | (valid << 26);
    1b5c:	01461813          	slli	a6,a2,0x14
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b60:	b00025f3          	csrr	a1,mcycle
        prof.move_in += cycle() - input0;
    1b64:	00442603          	lw	a2,4(s0)
    1b68:	40a60633          	sub	a2,a2,a0
    1b6c:	00b60633          	add	a2,a2,a1
    1b70:	00c42223          	sw	a2,4(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b74:	b0002673          	csrr	a2,mcycle
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1b78:	405a05b3          	sub	a1,s4,t0
    1b7c:	00bd7463          	bgeu	s10,a1,1b84 <run_conv_layer.constprop.0+0x328>
    1b80:	02000593          	li	a1,32
        PROF_WRITE(regs[REG_START], start);
    1b84:	00092303          	lw	t1,0(s2)
        start |= (input_words << 20) | (valid << 26);
    1b88:	00829513          	slli	a0,t0,0x8
    1b8c:	01056533          	or	a0,a0,a6
    1b90:	01a59593          	slli	a1,a1,0x1a
    1b94:	00a5e5b3          	or	a1,a1,a0
        PROF_WRITE(regs[REG_START], start);
    1b98:	00130513          	addi	a0,t1,1
        start |= (input_words << 20) | (valid << 26);
    1b9c:	0075e593          	ori	a1,a1,7
        PROF_WRITE(regs[REG_START], start);
    1ba0:	00a92023          	sw	a0,0(s2)
    1ba4:	00bfa023          	sw	a1,0(t6) # f0000000 <__crt0_stack_top+0x6fff0000>
    1ba8:	01442803          	lw	a6,20(s0)
    1bac:	0047a303          	lw	t1,4(a5) # 80000004 <total_mmio_r>
            ++prof.polls;
    1bb0:	01842e03          	lw	t3,24(s0)
        PROF_WRITE(regs[REG_START], start);
    1bb4:	00180813          	addi	a6,a6,1
            ++prof.polls;
    1bb8:	00030593          	mv	a1,t1
            status = PROF_READ(regs[REG_STATUS]);
    1bbc:	01042503          	lw	a0,16(s0)
        PROF_WRITE(regs[REG_START], start);
    1bc0:	01042a23          	sw	a6,20(s0)
        uint32_t polls = 0, status = 0;
    1bc4:	01130333          	add	t1,t1,a7
    1bc8:	40be0e33          	sub	t3,t3,a1
    1bcc:	0080006f          	j	1bd4 <run_conv_layer.constprop.0+0x378>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1bd0:	1e658263          	beq	a1,t1,1db4 <run_conv_layer.constprop.0+0x558>
            status = PROF_READ(regs[REG_STATUS]);
    1bd4:	004fa803          	lw	a6,4(t6)
            ++prof.polls;
    1bd8:	00058f13          	mv	t5,a1
            status = PROF_READ(regs[REG_STATUS]);
    1bdc:	00158593          	addi	a1,a1,1
    1be0:	00050e93          	mv	t4,a0
            ++prof.polls;
    1be4:	00be0db3          	add	s11,t3,a1
            status = PROF_READ(regs[REG_STATUS]);
    1be8:	00150513          	addi	a0,a0,1 # f0001001 <__crt0_stack_top+0x6fff1001>
    1bec:	00a42823          	sw	a0,16(s0)
            ++prof.polls;
    1bf0:	01b42c23          	sw	s11,24(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1bf4:	00187813          	andi	a6,a6,1
    1bf8:	fc080ce3          	beqz	a6,1bd0 <run_conv_layer.constprop.0+0x374>
        prof.core += PROF_READ(regs[REG_CYCLES]);
    1bfc:	002f0f13          	addi	t5,t5,2
    1c00:	01e7a223          	sw	t5,4(a5)
    1c04:	008fa503          	lw	a0,8(t6)
    1c08:	00c42583          	lw	a1,12(s0)
    1c0c:	002e8e93          	addi	t4,t4,2
    1c10:	01d42823          	sw	t4,16(s0)
    1c14:	00a585b3          	add	a1,a1,a0
    1c18:	00b42623          	sw	a1,12(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c1c:	b0002573          	csrr	a0,mcycle
        prof.move_out_wait += cycle() - wait0;
    1c20:	00842583          	lw	a1,8(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1c24:	02028293          	addi	t0,t0,32
    1c28:	019383b3          	add	t2,t2,s9
        prof.move_out_wait += cycle() - wait0;
    1c2c:	40c58633          	sub	a2,a1,a2
    1c30:	00a60633          	add	a2,a2,a0
    1c34:	00c42423          	sw	a2,8(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1c38:	ef42e6e3          	bltu	t0,s4,1b24 <run_conv_layer.constprop.0+0x2c8>
    __asm__ volatile ("fence" ::: "memory");
    1c3c:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c40:	b00025f3          	csrr	a1,mcycle
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    const uint32_t total = cycle() - t0;
    1c44:	00c12e83          	lw	t4,12(sp)
    *conv_cyc += total;
    1c48:	000c2783          	lw	a5,0(s8)
#ifndef AFIB_HOST_CHECK
    const profile_t chosen = prof;
    1c4c:	00042e03          	lw	t3,0(s0)
    1c50:	00442303          	lw	t1,4(s0)
    1c54:	00842883          	lw	a7,8(s0)
    1c58:	00c42803          	lw	a6,12(s0)
    1c5c:	01042503          	lw	a0,16(s0)
    1c60:	01442603          	lw	a2,20(s0)
    1c64:	01842703          	lw	a4,24(s0)
    const uint32_t total = cycle() - t0;
    1c68:	41d585b3          	sub	a1,a1,t4
    *conv_cyc += total;
    1c6c:	00b787b3          	add	a5,a5,a1
    1c70:	00fc2023          	sw	a5,0(s8)
    const profile_t chosen = prof;
    1c74:	01c12c23          	sw	t3,24(sp)
    1c78:	00612e23          	sw	t1,28(sp)
    1c7c:	03112023          	sw	a7,32(sp)
    1c80:	03012223          	sw	a6,36(sp)
    1c84:	02a12423          	sw	a0,40(sp)
    1c88:	02c12623          	sw	a2,44(sp)
    1c8c:	02e12823          	sw	a4,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c90:	b00028f3          	csrr	a7,mcycle
    uint32_t hash = UINT32_C(2166136261);
    1c94:	811ca737          	lui	a4,0x811ca
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t h = fnv1a(out->bytes, len_out * 2U);
    1c98:	001a1a13          	slli	s4,s4,0x1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1c9c:	01000637          	lui	a2,0x1000
    1ca0:	014b0b33          	add	s6,s6,s4
    uint32_t hash = UINT32_C(2166136261);
    1ca4:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1ca8:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
    1cac:	000a0c63          	beqz	s4,1cc4 <run_conv_layer.constprop.0+0x468>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cb0:	0006c783          	lbu	a5,0(a3)
    for (uint32_t i = 0; i < count; ++i)
    1cb4:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cb8:	00e7c7b3          	xor	a5,a5,a4
    1cbc:	02c78733          	mul	a4,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1cc0:	ff6698e3          	bne	a3,s6,1cb0 <run_conv_layer.constprop.0+0x454>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1cc4:	b0002573          	csrr	a0,mcycle
    verify_cycles += cycle() - t0;
    1cc8:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1ccc:	80c1a683          	lw	a3,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
    1cd0:	411787b3          	sub	a5,a5,a7
    1cd4:	00a787b3          	add	a5,a5,a0
    1cd8:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1cdc:	03f00793          	li	a5,63
    1ce0:	01812e03          	lw	t3,24(sp)
    1ce4:	01c12303          	lw	t1,28(sp)
    1ce8:	02012883          	lw	a7,32(sp)
    1cec:	02412383          	lw	t2,36(sp)
    1cf0:	02812283          	lw	t0,40(sp)
    1cf4:	02c12f83          	lw	t6,44(sp)
    1cf8:	03012f03          	lw	t5,48(sp)
    1cfc:	06d7ec63          	bltu	a5,a3,1d74 <run_conv_layer.constprop.0+0x518>
    m->kind = kind;
    1d00:	80000637          	lui	a2,0x80000
    1d04:	01060613          	addi	a2,a2,16 # 80000010 <metrics>
    1d08:	00669e93          	slli	t4,a3,0x6
    1d0c:	01d607b3          	add	a5,a2,t4
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    1d10:	01c30533          	add	a0,t1,t3
    m->ch = ch;
    1d14:	00200413          	li	s0,2
    m->hash = hash;
    1d18:	02e7ac23          	sw	a4,56(a5)
    m->kind = kind;
    1d1c:	0007ae23          	sw	zero,28(a5)
    m->index = metric_count;
    1d20:	02d7a023          	sw	a3,32(a5)
    m->len = len;
    1d24:	0337a223          	sw	s3,36(a5)
    m->ch = ch;
    1d28:	0287a423          	sw	s0,40(a5)
    m->stride = stride;
    1d2c:	0377a623          	sw	s7,44(a5)
    m->total = total;
    1d30:	02b7a823          	sw	a1,48(a5)
    m->errors = errors;
    1d34:	0207ae23          	sw	zero,60(a5)
    m->p = chosen;
    1d38:	01c7a023          	sw	t3,0(a5)
    1d3c:	0067a223          	sw	t1,4(a5)
    1d40:	0117a423          	sw	a7,8(a5)
    1d44:	0077a623          	sw	t2,12(a5)
    1d48:	0057a823          	sw	t0,16(a5)
    1d4c:	01f7aa23          	sw	t6,20(a5)
    1d50:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    1d54:	011507b3          	add	a5,a0,a7
    m->other = total > accounted ? total - accounted : 0U;
    1d58:	00000713          	li	a4,0
    1d5c:	00b7f463          	bgeu	a5,a1,1d64 <run_conv_layer.constprop.0+0x508>
    1d60:	40f58733          	sub	a4,a1,a5
    1d64:	01d60633          	add	a2,a2,t4
    ++metric_count;
    1d68:	00168693          	addi	a3,a3,1
    m->other = total > accounted ? total - accounted : 0U;
    1d6c:	02e62a23          	sw	a4,52(a2)
    ++metric_count;
    1d70:	80d1a623          	sw	a3,-2036(gp) # 8000000c <metric_count>
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_CONV, len_in, 2U, stride, total, h, 0U, chosen);
#endif
    return 0;
    1d74:	00000513          	li	a0,0
}
    1d78:	08c12083          	lw	ra,140(sp)
    1d7c:	08812403          	lw	s0,136(sp)
    1d80:	08412483          	lw	s1,132(sp)
    1d84:	08012903          	lw	s2,128(sp)
    1d88:	07c12983          	lw	s3,124(sp)
    1d8c:	07812a03          	lw	s4,120(sp)
    1d90:	07412a83          	lw	s5,116(sp)
    1d94:	07012b03          	lw	s6,112(sp)
    1d98:	06c12b83          	lw	s7,108(sp)
    1d9c:	06812c03          	lw	s8,104(sp)
    1da0:	06412c83          	lw	s9,100(sp)
    1da4:	06012d03          	lw	s10,96(sp)
    1da8:	05c12d83          	lw	s11,92(sp)
    1dac:	09010113          	addi	sp,sp,144
    1db0:	00008067          	ret
    1db4:	00b7a223          	sw	a1,4(a5)
        return 1;
    1db8:	00100513          	li	a0,1
    1dbc:	fbdff06f          	j	1d78 <run_conv_layer.constprop.0+0x51c>

00001dc0 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
    1dc0:	f2010113          	addi	sp,sp,-224
    1dc4:	0c112e23          	sw	ra,220(sp)
    1dc8:	0d312623          	sw	s3,204(sp)
    1dcc:	0d512223          	sw	s5,196(sp)
    1dd0:	0b912a23          	sw	s9,180(sp)
    1dd4:	0bb12623          	sw	s11,172(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    1dd8:	318010ef          	jal	30f0 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    1ddc:	000055b7          	lui	a1,0x5
    1de0:	00000613          	li	a2,0
    1de4:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0xd24>
    1de8:	fff50537          	lui	a0,0xfff50
    1dec:	3b8010ef          	jal	31a4 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1df0:	00100793          	li	a5,1
    1df4:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
    1df8:	800059b7          	lui	s3,0x80005
    1dfc:	00001637          	lui	a2,0x1
    1e00:	c6498d93          	addi	s11,s3,-924 # 80004c64 <buf0>
    1e04:	80160613          	addi	a2,a2,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    1e08:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1e0c:	00196537          	lui	a0,0x196
    1e10:	3c6ef5b7          	lui	a1,0x3c6ef
    1e14:	00cd8633          	add	a2,s11,a2
    1e18:	c6498a93          	addi	s5,s3,-924
    1e1c:	c6498713          	addi	a4,s3,-924
    1e20:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
    1e24:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1e28:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1e2c:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    1e30:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1e34:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1e38:	0187d693          	srli	a3,a5,0x18
    1e3c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1e40:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1e44:	fee614e3          	bne	a2,a4,1e2c <main+0x6c>
    1e48:	04f12e23          	sw	a5,92(sp)
    fill_i8(buf0.bytes, 2049U, &rng);
#endif

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, hw_red1 = 0, stage_xor = 0;
    1e4c:	06012023          	sw	zero,96(sp)
    1e50:	06012223          	sw	zero,100(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1e54:	b00027f3          	csrr	a5,mcycle
        input_load_cycles = cycle() - t_start;
        neorv32_gpio_port_set(1U);
    }
#endif
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
    1e58:	80004cb7          	lui	s9,0x80004
    1e5c:	000016b7          	lui	a3,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1e60:	02f12e23          	sw	a5,60(sp)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
    1e64:	06410893          	addi	a7,sp,100
    1e68:	00000813          	li	a6,0
    1e6c:	00100793          	li	a5,1
    1e70:	00100713          	li	a4,1
    1e74:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    1e78:	c60c8613          	addi	a2,s9,-928 # 80003c60 <buf1>
    1e7c:	c6498593          	addi	a1,s3,-924
    1e80:	05c10513          	addi	a0,sp,92
    1e84:	9d9ff0ef          	jal	185c <run_conv_layer.constprop.0>
    1e88:	34051c63          	bnez	a0,21e0 <main+0x420>
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
    1e8c:	06012783          	lw	a5,96(sp)
    1e90:	06412703          	lw	a4,100(sp)
    1e94:	0c812c23          	sw	s0,216(sp)
    1e98:	0c912a23          	sw	s1,212(sp)
    1e9c:	00e787b3          	add	a5,a5,a4
    1ea0:	0d212823          	sw	s2,208(sp)
    1ea4:	0d412423          	sw	s4,200(sp)
    1ea8:	0d612023          	sw	s6,192(sp)
    1eac:	0b712e23          	sw	s7,188(sp)
    1eb0:	0b812c23          	sw	s8,184(sp)
    1eb4:	0ba12823          	sw	s10,176(sp)
    1eb8:	06f12023          	sw	a5,96(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1ebc:	b0002473          	csrr	s0,mcycle
#ifndef AFIB_DDR2_CNN1
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    1ec0:	b48fe0ef          	jal	208 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1ec4:	b0002c73          	csrr	s8,mcycle
    sw_red1 = cycle() - tc0;
    verify_cycles += sw_red1;
    1ec8:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    sw_red1 = cycle() - tc0;
    1ecc:	408c0733          	sub	a4,s8,s0
    1ed0:	04e12023          	sw	a4,64(sp)
    verify_cycles += sw_red1;
    1ed4:	00e787b3          	add	a5,a5,a4
    1ed8:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1edc:	b0002673          	csrr	a2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1ee0:	00001737          	lui	a4,0x1
    1ee4:	c60c8a13          	addi	s4,s9,-928
    1ee8:	00270713          	addi	a4,a4,2 # 1002 <run_preact.constprop.0+0x2ca>
    uint32_t hash = UINT32_C(2166136261);
    1eec:	811ca937          	lui	s2,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1ef0:	010006b7          	lui	a3,0x1000
    1ef4:	c60c8793          	addi	a5,s9,-928
    1ef8:	00ea0733          	add	a4,s4,a4
    uint32_t hash = UINT32_C(2166136261);
    1efc:	dc590913          	addi	s2,s2,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1f00:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1f04:	0007c403          	lbu	s0,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    1f08:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1f0c:	01244433          	xor	s0,s0,s2
    1f10:	02d40933          	mul	s2,s0,a3
    for (uint32_t i = 0; i < count; ++i)
    1f14:	fef718e3          	bne	a4,a5,1f04 <main+0x144>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1f18:	b0002773          	csrr	a4,mcycle
    verify_cycles += cycle() - t0;
    1f1c:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    1f20:	40c787b3          	sub	a5,a5,a2
    1f24:	00e787b3          	add	a5,a5,a4
    1f28:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1f2c:	b00025f3          	csrr	a1,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1f30:	80003bb7          	lui	s7,0x80003
    1f34:	00001737          	lui	a4,0x1
    1f38:	c5cb8793          	addi	a5,s7,-932 # 80002c5c <buf_skip>
    1f3c:	00270713          	addi	a4,a4,2 # 1002 <run_preact.constprop.0+0x2ca>
    uint32_t hash = UINT32_C(2166136261);
    1f40:	811cab37          	lui	s6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1f44:	010006b7          	lui	a3,0x1000
    1f48:	00e78733          	add	a4,a5,a4
    uint32_t hash = UINT32_C(2166136261);
    1f4c:	dc5b0b13          	addi	s6,s6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1f50:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1f54:	0007c483          	lbu	s1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    1f58:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1f5c:	0164c4b3          	xor	s1,s1,s6
    1f60:	02d48b33          	mul	s6,s1,a3
    for (uint32_t i = 0; i < count; ++i)
    1f64:	fef718e3          	bne	a4,a5,1f54 <main+0x194>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1f68:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    1f6c:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    stage_xor ^= h_red1_hw;
    p_main = &buf1; p_next = &buf0;

#ifndef AFIB_HOST_CHECK
    // Red 2: (2049 -> 1025, 2->2)
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    1f70:	00001637          	lui	a2,0x1
    1f74:	04300713          	li	a4,67
    verify_cycles += cycle() - t0;
    1f78:	40b787b3          	sub	a5,a5,a1
    1f7c:	00d787b3          	add	a5,a5,a3
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    1f80:	80160613          	addi	a2,a2,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    1f84:	00200693          	li	a3,2
    1f88:	c5cb8593          	addi	a1,s7,-932
    1f8c:	c60c8513          	addi	a0,s9,-928
    verify_cycles += cycle() - t0;
    1f90:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    1f94:	af0ff0ef          	jal	1284 <run_pool.constprop.0>
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1f98:	000016b7          	lui	a3,0x1
    1f9c:	06010893          	addi	a7,sp,96
    1fa0:	00000813          	li	a6,0
    1fa4:	00100793          	li	a5,1
    1fa8:	00200713          	li	a4,2
    1fac:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    1fb0:	c6498613          	addi	a2,s3,-924
    1fb4:	c60c8593          	addi	a1,s9,-928
    1fb8:	05c10513          	addi	a0,sp,92
    1fbc:	8a1ff0ef          	jal	185c <run_conv_layer.constprop.0>
    1fc0:	04050263          	beqz	a0,2004 <main+0x244>
    1fc4:	0d812403          	lw	s0,216(sp)
    1fc8:	0d412483          	lw	s1,212(sp)
    1fcc:	0d012903          	lw	s2,208(sp)
    1fd0:	0c812a03          	lw	s4,200(sp)
    1fd4:	0c012b03          	lw	s6,192(sp)
    1fd8:	0bc12b83          	lw	s7,188(sp)
    1fdc:	0b812c03          	lw	s8,184(sp)
    1fe0:	0b012d03          	lw	s10,176(sp)
        return 1;
    1fe4:	00100513          	li	a0,1
#ifdef AFIB_DDR2_CNN1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
}
    1fe8:	0dc12083          	lw	ra,220(sp)
    1fec:	0cc12983          	lw	s3,204(sp)
    1ff0:	0c412a83          	lw	s5,196(sp)
    1ff4:	0b412c83          	lw	s9,180(sp)
    1ff8:	0ac12d83          	lw	s11,172(sp)
    1ffc:	0e010113          	addi	sp,sp,224
    2000:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    2004:	000016b7          	lui	a3,0x1
    2008:	06010893          	addi	a7,sp,96
    200c:	f8000813          	li	a6,-128
    2010:	00200793          	li	a5,2
    2014:	00200713          	li	a4,2
    2018:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    201c:	c60c8613          	addi	a2,s9,-928
    2020:	c6498593          	addi	a1,s3,-924
    2024:	05c10513          	addi	a0,sp,92
    2028:	835ff0ef          	jal	185c <run_conv_layer.constprop.0>
    202c:	f8051ce3          	bnez	a0,1fc4 <main+0x204>
    run_residual(regs, p_main, &buf_skip, p_next, 1025U, 2U);
    2030:	40100613          	li	a2,1025
    2034:	c6498593          	addi	a1,s3,-924
    2038:	c60c8513          	addi	a0,s9,-928
    203c:	8c5fe0ef          	jal	900 <run_residual.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2040:	b0002673          	csrr	a2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    2044:	00001737          	lui	a4,0x1
    2048:	80270713          	addi	a4,a4,-2046 # 802 <conv1d_sw.constprop.0+0x5fa>
    uint32_t hash = UINT32_C(2166136261);
    204c:	811ca9b7          	lui	s3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2050:	010006b7          	lui	a3,0x1000
    2054:	00ed8733          	add	a4,s11,a4
    uint32_t hash = UINT32_C(2166136261);
    2058:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    205c:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2060:	000dc783          	lbu	a5,0(s11)
    for (uint32_t i = 0; i < count; ++i)
    2064:	001d8d93          	addi	s11,s11,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2068:	0137c9b3          	xor	s3,a5,s3
    206c:	02d989b3          	mul	s3,s3,a3
    for (uint32_t i = 0; i < count; ++i)
    2070:	ffb718e3          	bne	a4,s11,2060 <main+0x2a0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2074:	b0002773          	csrr	a4,mcycle
    verify_cycles += cycle() - t0;
    2078:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    uint32_t hash = UINT32_C(2166136261);
    207c:	811ca5b7          	lui	a1,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2080:	01000db7          	lui	s11,0x1000
    verify_cycles += cycle() - t0;
    2084:	40c787b3          	sub	a5,a5,a2
    2088:	00e787b3          	add	a5,a5,a4
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    208c:	00200c13          	li	s8,2
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2090:	193d8d93          	addi	s11,s11,403 # 1000193 <__neorv32_ram_size+0xff0193>
    verify_cycles += cycle() - t0;
    2094:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    uint32_t hash = UINT32_C(2166136261);
    2098:	dc558593          	addi	a1,a1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);
    209c:	013947b3          	xor	a5,s2,s3
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    20a0:	04812423          	sw	s0,72(sp)
    20a4:	05212623          	sw	s2,76(sp)
    20a8:	000c0413          	mv	s0,s8
    20ac:	000d8913          	mv	s2,s11
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);
    20b0:	00000c93          	li	s9,0
    20b4:	40100993          	li	s3,1025
    20b8:	04912223          	sw	s1,68(sp)
    20bc:	00078c13          	mv	s8,a5
    20c0:	00058d93          	mv	s11,a1
        run_pool(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    20c4:	04300713          	li	a4,67
    20c8:	00040693          	mv	a3,s0
    20cc:	00098613          	mv	a2,s3
    20d0:	c5cb8593          	addi	a1,s7,-932
    20d4:	000a8513          	mv	a0,s5
    20d8:	9acff0ef          	jal	1284 <run_pool.constprop.0>
        fill_qparams(2U, &rng);
    20dc:	05c10513          	addi	a0,sp,92
    20e0:	f64fe0ef          	jal	844 <fill_qparams.constprop.0>
        run_preact(regs, p_main, p_next, cur_len, 2U);
    20e4:	00098613          	mv	a2,s3
    20e8:	000a0593          	mv	a1,s4
    20ec:	000a8513          	mv	a0,s5
    20f0:	c49fe0ef          	jal	d38 <run_preact.constprop.0>
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    20f4:	fff98493          	addi	s1,s3,-1
    20f8:	008484b3          	add	s1,s1,s0
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    20fc:	06010893          	addi	a7,sp,96
    2100:	00000813          	li	a6,0
    2104:	00100793          	li	a5,1
    2108:	00200713          	li	a4,2
    210c:	00098693          	mv	a3,s3
    2110:	000a8613          	mv	a2,s5
    2114:	000a0593          	mv	a1,s4
    2118:	05c10513          	addi	a0,sp,92
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    211c:	0284d4b3          	divu	s1,s1,s0
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    2120:	f3cff0ef          	jal	185c <run_conv_layer.constprop.0>
    2124:	ea0510e3          	bnez	a0,1fc4 <main+0x204>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    2128:	06010893          	addi	a7,sp,96
    212c:	f8000813          	li	a6,-128
    2130:	00100793          	li	a5,1
    2134:	00200713          	li	a4,2
    2138:	00098693          	mv	a3,s3
    213c:	000a0613          	mv	a2,s4
    2140:	000a8593          	mv	a1,s5
    2144:	05c10513          	addi	a0,sp,92
    2148:	f14ff0ef          	jal	185c <run_conv_layer.constprop.0>
    214c:	e6051ce3          	bnez	a0,1fc4 <main+0x204>
        run_pool(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    2150:	04400713          	li	a4,68
    2154:	00040693          	mv	a3,s0
    2158:	00098613          	mv	a2,s3
    215c:	000a8593          	mv	a1,s5
    2160:	000a0513          	mv	a0,s4
    2164:	920ff0ef          	jal	1284 <run_pool.constprop.0>
        run_residual(regs, p_main, &buf_skip, p_next, next_len, 2U);
    2168:	00048613          	mv	a2,s1
    216c:	000a0593          	mv	a1,s4
    2170:	000a8513          	mv	a0,s5
    2174:	f8cfe0ef          	jal	900 <run_residual.constprop.0>
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    2178:	00149613          	slli	a2,s1,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    217c:	b00025f3          	csrr	a1,mcycle
    uint32_t hash = UINT32_C(2166136261);
    2180:	000d8793          	mv	a5,s11
    for (uint32_t i = 0; i < count; ++i)
    2184:	02060063          	beqz	a2,21a4 <main+0x3e4>
    2188:	000a0713          	mv	a4,s4
    218c:	01460633          	add	a2,a2,s4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2190:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    2194:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2198:	00f6c7b3          	xor	a5,a3,a5
    219c:	032787b3          	mul	a5,a5,s2
    for (uint32_t i = 0; i < count; ++i)
    21a0:	fee618e3          	bne	a2,a4,2190 <main+0x3d0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    21a4:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    21a8:	8081a703          	lw	a4,-2040(gp) # 80000008 <verify_cycles>
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    21ac:	00fc4c33          	xor	s8,s8,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    21b0:	001c8c93          	addi	s9,s9,1
    verify_cycles += cycle() - t0;
    21b4:	40b707b3          	sub	a5,a4,a1
    21b8:	00d787b3          	add	a5,a5,a3
    21bc:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_cycles>
    for (uint32_t b = 0; b < 8U; ++b) {
    21c0:	00800793          	li	a5,8
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    21c4:	00100413          	li	s0,1
    for (uint32_t b = 0; b < 8U; ++b) {
    21c8:	02fc8663          	beq	s9,a5,21f4 <main+0x434>
    21cc:	000a8793          	mv	a5,s5
    21d0:	00048993          	mv	s3,s1
    21d4:	000a0a93          	mv	s5,s4
    21d8:	00078a13          	mv	s4,a5
    21dc:	ee9ff06f          	j	20c4 <main+0x304>
        LOG("AFIB_E2E_ERROR,RED1\n");
    21e0:	000035b7          	lui	a1,0x3
    21e4:	7bc58593          	addi	a1,a1,1980 # 37bc <__fini_array_end>
    21e8:	fff50537          	lui	a0,0xfff50
    21ec:	42c010ef          	jal	3618 <neorv32_uart_printf>
        return 1;
    21f0:	df5ff06f          	j	1fe4 <main+0x224>
    fill_qparams(2U, &rng);
    21f4:	05c10513          	addi	a0,sp,92
    21f8:	04412483          	lw	s1,68(sp)
    21fc:	04812403          	lw	s0,72(sp)
    2200:	04c12903          	lw	s2,76(sp)
    2204:	e40fe0ef          	jal	844 <fill_qparams.constprop.0>
    run_preact(regs, p_main, p_next, 513U, 2U);
    2208:	20100613          	li	a2,513
    220c:	000a8593          	mv	a1,s5
    2210:	000a0513          	mv	a0,s4
    2214:	b25fe0ef          	jal	d38 <run_preact.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
    2218:	80001737          	lui	a4,0x80001
    221c:	00001637          	lui	a2,0x1
    2220:	05c12783          	lw	a5,92(sp)
    2224:	05070b93          	addi	s7,a4,80 # 80001050 <w_buf>
    2228:	c0660613          	addi	a2,a2,-1018 # c06 <run_residual.constprop.0+0x306>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    222c:	00196537          	lui	a0,0x196
    2230:	3c6ef5b7          	lui	a1,0x3c6ef
    2234:	00cb8633          	add	a2,s7,a2
    run_preact(regs, p_main, p_next, 513U, 2U);
    2238:	05070713          	addi	a4,a4,80
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    223c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    2240:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    2244:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    2248:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    224c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    2250:	0187d693          	srli	a3,a5,0x18
    2254:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    2258:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    225c:	fee614e3          	bne	a2,a4,2244 <main+0x484>
    2260:	80001537          	lui	a0,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2264:	001968b7          	lui	a7,0x196
    2268:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    226c:	40000e37          	lui	t3,0x40000
    2270:	80001837          	lui	a6,0x80001
    2274:	800015b7          	lui	a1,0x80001
    2278:	03850d93          	addi	s11,a0,56 # 80001038 <q_mult>
    227c:	00000693          	li	a3,0
    2280:	04480813          	addi	a6,a6,68 # 80001044 <q_bias>
    2284:	02c58c93          	addi	s9,a1,44 # 8000102c <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2288:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18660d>
    228c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    2290:	fffe0e93          	addi	t4,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    for (uint32_t c = 0; c < ch; ++c) {
    2294:	00c00513          	li	a0,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2298:	031787b3          	mul	a5,a5,a7
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    229c:	01068f33          	add	t5,a3,a6
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    22a0:	01b68333          	add	t1,a3,s11
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    22a4:	019685b3          	add	a1,a3,s9
    for (uint32_t c = 0; c < ch; ++c) {
    22a8:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    22ac:	00c787b3          	add	a5,a5,a2
    22b0:	03178733          	mul	a4,a5,a7
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    22b4:	0147d793          	srli	a5,a5,0x14
    22b8:	80078793          	addi	a5,a5,-2048
    22bc:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    22c0:	00c70733          	add	a4,a4,a2
    22c4:	031707b3          	mul	a5,a4,a7
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    22c8:	01d77733          	and	a4,a4,t4
    22cc:	01c76733          	or	a4,a4,t3
    22d0:	00e32023          	sw	a4,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    22d4:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    22d8:	0187d713          	srli	a4,a5,0x18
    22dc:	00777713          	andi	a4,a4,7
    22e0:	00570713          	addi	a4,a4,5
    22e4:	00e5a023          	sw	a4,0(a1)
    for (uint32_t c = 0; c < ch; ++c) {
    22e8:	faa698e3          	bne	a3,a0,2298 <main+0x4d8>
    prof = (profile_t){0};
    22ec:	80001a37          	lui	s4,0x80001
    22f0:	01c00613          	li	a2,28
    22f4:	00000593          	li	a1,0
    22f8:	010a0513          	addi	a0,s4,16 # 80001010 <prof>
    22fc:	04f12e23          	sw	a5,92(sp)
    2300:	354010ef          	jal	3654 <memset>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2304:	b0002773          	csrr	a4,mcycle
    for (uint32_t c = 0; c < 3U; ++c) {
    2308:	00001fb7          	lui	t6,0x1
    230c:	800017b7          	lui	a5,0x80001
    2310:	000d8513          	mv	a0,s11
    2314:	000c8593          	mv	a1,s9
    2318:	05810e13          	addi	t3,sp,88
    231c:	04478813          	addi	a6,a5,68 # 80001044 <q_bias>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2320:	00000893          	li	a7,0
    2324:	402a8693          	addi	a3,s5,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2328:	40000db7          	lui	s11,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    232c:	00100c93          	li	s9,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2330:	f8000393          	li	t2,-128
    2334:	07f00313          	li	t1,127
    for (uint32_t c = 0; c < 3U; ++c) {
    2338:	c06f8f93          	addi	t6,t6,-1018 # c06 <run_residual.constprop.0+0x306>
        for (uint32_t i = 0; i < flat_len; ++i)
    233c:	000a8793          	mv	a5,s5
    2340:	011b8eb3          	add	t4,s7,a7
        int32_t sum = 0;
    2344:	00000f13          	li	t5,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    2348:	00078603          	lb	a2,0(a5)
    234c:	000e8283          	lb	t0,0(t4)
        for (uint32_t i = 0; i < flat_len; ++i)
    2350:	00178793          	addi	a5,a5,1
    2354:	001e8e93          	addi	t4,t4,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    2358:	02560633          	mul	a2,a2,t0
    235c:	00cf0f33          	add	t5,t5,a2
        for (uint32_t i = 0; i < flat_len; ++i)
    2360:	fed794e3          	bne	a5,a3,2348 <main+0x588>
    const int32_t corrected = raw + q_bias[ch];
    2364:	00082603          	lw	a2,0(a6)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2368:	00052783          	lw	a5,0(a0)
    const uint32_t shift = q_shift[ch];
    236c:	0005a083          	lw	ra,0(a1)
    const int32_t corrected = raw + q_bias[ch];
    2370:	00cf0f33          	add	t5,t5,a2
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2374:	02ff0633          	mul	a2,t5,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2378:	001c92b3          	sll	t0,s9,ra
    237c:	fff28293          	addi	t0,t0,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2380:	0012de93          	srli	t4,t0,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2384:	f8000993          	li	s3,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2388:	02ff1f33          	mulh	t5,t5,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    238c:	01b607b3          	add	a5,a2,s11
    2390:	00c7b633          	sltu	a2,a5,a2
    2394:	01f7d793          	srli	a5,a5,0x1f
    2398:	01e60633          	add	a2,a2,t5
    239c:	00161613          	slli	a2,a2,0x1
    23a0:	00f667b3          	or	a5,a2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    23a4:	01f7d613          	srli	a2,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    23a8:	00f2f2b3          	and	t0,t0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    23ac:	00ce8eb3          	add	t4,t4,a2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    23b0:	005ebeb3          	sltu	t4,t4,t0
    23b4:	4017d7b3          	sra	a5,a5,ra
    23b8:	00fe87b3          	add	a5,t4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    23bc:	0077c863          	blt	a5,t2,23cc <main+0x60c>
    23c0:	36f34663          	blt	t1,a5,272c <main+0x96c>
    23c4:	01879993          	slli	s3,a5,0x18
    23c8:	4189d993          	srai	s3,s3,0x18
        out[c] = requant_sample(sum, c, -128);
    23cc:	013e0023          	sb	s3,0(t3)
    for (uint32_t c = 0; c < 3U; ++c) {
    23d0:	40288893          	addi	a7,a7,1026
    23d4:	001e0e13          	addi	t3,t3,1
    23d8:	00480813          	addi	a6,a6,4
    23dc:	00450513          	addi	a0,a0,4
    23e0:	00458593          	addi	a1,a1,4
    23e4:	f5f89ce3          	bne	a7,t6,233c <main+0x57c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    23e8:	b0002ff3          	csrr	t6,mcycle
    const profile_t chosen = prof;
    23ec:	010a0a13          	addi	s4,s4,16
    23f0:	000a2883          	lw	a7,0(s4)
    23f4:	004a2803          	lw	a6,4(s4)
    23f8:	008a2503          	lw	a0,8(s4)
    23fc:	00ca2583          	lw	a1,12(s4)
    2400:	010a2603          	lw	a2,16(s4)
    2404:	014a2683          	lw	a3,20(s4)
    2408:	018a2783          	lw	a5,24(s4)
    240c:	07112423          	sw	a7,104(sp)
    2410:	07012623          	sw	a6,108(sp)
    2414:	06a12823          	sw	a0,112(sp)
    2418:	06b12a23          	sw	a1,116(sp)
    241c:	06c12c23          	sw	a2,120(sp)
    2420:	06d12e23          	sw	a3,124(sp)
    2424:	08f12023          	sw	a5,128(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2428:	b00023f3          	csrr	t2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    242c:	05810783          	lb	a5,88(sp)
    2430:	05910083          	lb	ra,89(sp)
    2434:	05a10283          	lb	t0,90(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2438:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    243c:	8081a603          	lw	a2,-2040(gp) # 80000008 <verify_cycles>
    2440:	06812803          	lw	a6,104(sp)
    2444:	06c12503          	lw	a0,108(sp)
    2448:	07012583          	lw	a1,112(sp)
    244c:	07412f03          	lw	t5,116(sp)
    2450:	07812e83          	lw	t4,120(sp)
    2454:	07c12e03          	lw	t3,124(sp)
    2458:	08012883          	lw	a7,128(sp)
    245c:	00c686b3          	add	a3,a3,a2
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    2460:	80c1a603          	lw	a2,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
    2464:	407686b3          	sub	a3,a3,t2
    2468:	80d1a423          	sw	a3,-2040(gp) # 80000008 <verify_cycles>
    metric_add(METRIC_DENSE, flat_len, 3U, 1U, total, h, 0U, chosen);
    246c:	09012223          	sw	a6,132(sp)
    2470:	08a12423          	sw	a0,136(sp)
    2474:	08b12623          	sw	a1,140(sp)
    2478:	09e12823          	sw	t5,144(sp)
    247c:	09d12a23          	sw	t4,148(sp)
    2480:	09c12c23          	sw	t3,152(sp)
    2484:	09112e23          	sw	a7,156(sp)
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    2488:	03f00693          	li	a3,63
    248c:	0ac6ec63          	bltu	a3,a2,2544 <main+0x784>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2490:	811caa37          	lui	s4,0x811ca
    2494:	0ff7f693          	zext.b	a3,a5
    2498:	dc5a0a13          	addi	s4,s4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    249c:	010003b7          	lui	t2,0x1000
    24a0:	19338393          	addi	t2,t2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    24a4:	0146c6b3          	xor	a3,a3,s4
    24a8:	027686b3          	mul	a3,a3,t2
    24ac:	0ff0f093          	zext.b	ra,ra
    const uint32_t total = cycle() - t0;
    24b0:	40ef8fb3          	sub	t6,t6,a4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    24b4:	0ff2fb93          	zext.b	s7,t0
    m->kind = kind;
    24b8:	800002b7          	lui	t0,0x80000
    24bc:	01028293          	addi	t0,t0,16 # 80000010 <metrics>
    24c0:	00661a13          	slli	s4,a2,0x6
    24c4:	014287b3          	add	a5,t0,s4
    m->p = chosen;
    24c8:	00b7a423          	sw	a1,8(a5)
    m->index = metric_count;
    24cc:	02c7a023          	sw	a2,32(a5)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    24d0:	0016c733          	xor	a4,a3,ra
    24d4:	02770733          	mul	a4,a4,t2
    m->kind = kind;
    24d8:	00500093          	li	ra,5
    24dc:	0017ae23          	sw	ra,28(a5)
    m->len = len;
    24e0:	40200093          	li	ra,1026
    24e4:	0217a223          	sw	ra,36(a5)
    m->ch = ch;
    24e8:	00300093          	li	ra,3
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    24ec:	010506b3          	add	a3,a0,a6
    m->ch = ch;
    24f0:	0217a423          	sw	ra,40(a5)
    m->stride = stride;
    24f4:	00100093          	li	ra,1
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    24f8:	00b686b3          	add	a3,a3,a1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    24fc:	01774733          	xor	a4,a4,s7
    2500:	02770733          	mul	a4,a4,t2
    m->stride = stride;
    2504:	0217a623          	sw	ra,44(a5)
    m->total = total;
    2508:	03f7a823          	sw	t6,48(a5)
    m->errors = errors;
    250c:	0207ae23          	sw	zero,60(a5)
    m->p = chosen;
    2510:	0107a023          	sw	a6,0(a5)
    2514:	00a7a223          	sw	a0,4(a5)
    2518:	01e7a623          	sw	t5,12(a5)
    251c:	01d7a823          	sw	t4,16(a5)
    2520:	01c7aa23          	sw	t3,20(a5)
    2524:	0117ac23          	sw	a7,24(a5)
    m->hash = hash;
    2528:	02e7ac23          	sw	a4,56(a5)
    m->other = total > accounted ? total - accounted : 0U;
    252c:	00000593          	li	a1,0
    2530:	21f6e263          	bltu	a3,t6,2734 <main+0x974>
    2534:	01428733          	add	a4,t0,s4
    ++metric_count;
    2538:	00160793          	addi	a5,a2,1
    m->other = total > accounted ? total - accounted : 0U;
    253c:	02b72a23          	sw	a1,52(a4)
    ++metric_count;
    2540:	80f1a623          	sw	a5,-2036(gp) # 8000000c <metric_count>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2544:	b0002cf3          	csrr	s9,mcycle
    const uint32_t total_e2e = (t_end - t_start) - verify_cycles;
    2548:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    254c:	03c12703          	lw	a4,60(sp)
    const uint32_t non_conv = total_e2e - conv_cyc;
    2550:	06012a03          	lw	s4,96(sp)
    const uint32_t total_e2e = (t_end - t_start) - verify_cycles;
    2554:	00f707b3          	add	a5,a4,a5
    2558:	40fc8cb3          	sub	s9,s9,a5
    const uint32_t non_conv = total_e2e - conv_cyc;
    255c:	414c8a33          	sub	s4,s9,s4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2560:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2564:	05814783          	lbu	a5,88(sp)
    2568:	811ca737          	lui	a4,0x811ca
    256c:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    2570:	010009b7          	lui	s3,0x1000
    2574:	19398993          	addi	s3,s3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2578:	00e7c7b3          	xor	a5,a5,a4
    257c:	033787b3          	mul	a5,a5,s3
    2580:	05914703          	lbu	a4,89(sp)
    2584:	05a14503          	lbu	a0,90(sp)
    2588:	00e7c7b3          	xor	a5,a5,a4
    258c:	033787b3          	mul	a5,a5,s3
    2590:	00f54bb3          	xor	s7,a0,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2594:	b0002873          	csrr	a6,mcycle
    verify_cycles += cycle() - t0;
    2598:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_cycles>
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    259c:	06412683          	lw	a3,100(sp)
    25a0:	000035b7          	lui	a1,0x3
    verify_cycles += cycle() - t0;
    25a4:	00f80833          	add	a6,a6,a5
    25a8:	40c80833          	sub	a6,a6,a2
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    25ac:	04012603          	lw	a2,64(sp)
    25b0:	00090793          	mv	a5,s2
    25b4:	000b0713          	mv	a4,s6
    25b8:	7d458593          	addi	a1,a1,2004 # 37d4 <__fini_array_end+0x18>
    25bc:	fff50537          	lui	a0,0xfff50
    verify_cycles += cycle() - t0;
    25c0:	8101a423          	sw	a6,-2040(gp) # 80000008 <verify_cycles>
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    25c4:	054010ef          	jal	3618 <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    25c8:	033b8533          	mul	a0,s7,s3
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    25cc:	05a10883          	lb	a7,90(sp)
    25d0:	05910803          	lb	a6,89(sp)
    25d4:	05810783          	lb	a5,88(sp)
    25d8:	06012683          	lw	a3,96(sp)
    25dc:	000035b7          	lui	a1,0x3
    25e0:	01812223          	sw	s8,4(sp)
    25e4:	000a0713          	mv	a4,s4
    25e8:	000c8613          	mv	a2,s9
    25ec:	7f058593          	addi	a1,a1,2032 # 37f0 <__fini_array_end+0x34>
    25f0:	00a12023          	sw	a0,0(sp)
    25f4:	fff50537          	lui	a0,0xfff50
    25f8:	020010ef          	jal	3618 <neorv32_uart_printf>
    for (uint32_t i = 0; i < metric_count; ++i) {
    25fc:	80c1a983          	lw	s3,-2036(gp) # 8000000c <metric_count>
    2600:	0a098063          	beqz	s3,26a0 <main+0x8e0>
    2604:	80000937          	lui	s2,0x80000
    2608:	01090913          	addi	s2,s2,16 # 80000010 <metrics>
    260c:	00000a13          	li	s4,0
    uint32_t sw_red1 = 0, parity_errors = 0;
    2610:	00000993          	li	s3,0
    2614:	00004b37          	lui	s6,0x4
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2618:	00492503          	lw	a0,4(s2)
    261c:	00092583          	lw	a1,0(s2)
    2620:	01092083          	lw	ra,16(s2)
    2624:	03492383          	lw	t2,52(s2)
    2628:	00c92283          	lw	t0,12(s2)
    262c:	00892f83          	lw	t6,8(s2)
        parity_errors += m->errors;
    2630:	03c92303          	lw	t1,60(s2)
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2634:	02892783          	lw	a5,40(s2)
    2638:	03892f03          	lw	t5,56(s2)
    263c:	01892e83          	lw	t4,24(s2)
    2640:	01492e03          	lw	t3,20(s2)
    2644:	03092883          	lw	a7,48(s2)
    2648:	02c92803          	lw	a6,44(s2)
    264c:	02492703          	lw	a4,36(s2)
    2650:	02092683          	lw	a3,32(s2)
    2654:	01c92603          	lw	a2,28(s2)
    2658:	00a12223          	sw	a0,4(sp)
    265c:	00b12023          	sw	a1,0(sp)
    2660:	00112a23          	sw	ra,20(sp)
    2664:	00712823          	sw	t2,16(sp)
    2668:	00512623          	sw	t0,12(sp)
    266c:	01f12423          	sw	t6,8(sp)
    2670:	81cb0593          	addi	a1,s6,-2020 # 381c <__fini_array_end+0x60>
    2674:	fff50537          	lui	a0,0xfff50
        parity_errors += m->errors;
    2678:	006989b3          	add	s3,s3,t1
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    267c:	02612223          	sw	t1,36(sp)
    2680:	03e12023          	sw	t5,32(sp)
    2684:	01d12e23          	sw	t4,28(sp)
    2688:	01c12c23          	sw	t3,24(sp)
    268c:	78d000ef          	jal	3618 <neorv32_uart_printf>
    for (uint32_t i = 0; i < metric_count; ++i) {
    2690:	80c1a783          	lw	a5,-2036(gp) # 8000000c <metric_count>
    2694:	001a0a13          	addi	s4,s4,1
    2698:	04090913          	addi	s2,s2,64
    269c:	f6fa6ee3          	bltu	s4,a5,2618 <main+0x858>
    LOG("AFIB_PARITY,%u\n", parity_errors);
    26a0:	000045b7          	lui	a1,0x4
    26a4:	00098613          	mv	a2,s3
    26a8:	85858593          	addi	a1,a1,-1960 # 3858 <__fini_array_end+0x9c>
    26ac:	fff50537          	lui	a0,0xfff50
    26b0:	769000ef          	jal	3618 <neorv32_uart_printf>
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
    26b4:	800007b7          	lui	a5,0x80000
    26b8:	0007a683          	lw	a3,0(a5) # 80000000 <total_mmio_w>
    26bc:	800007b7          	lui	a5,0x80000
    26c0:	0047a603          	lw	a2,4(a5) # 80000004 <total_mmio_r>
    26c4:	000045b7          	lui	a1,0x4
    26c8:	00000793          	li	a5,0
    26cc:	00000713          	li	a4,0
    26d0:	86858593          	addi	a1,a1,-1944 # 3868 <__fini_array_end+0xac>
    26d4:	fff50537          	lui	a0,0xfff50
    26d8:	741000ef          	jal	3618 <neorv32_uart_printf>
    LOG("AFIB_WINDOW,%u\n", verify_cycles);
    26dc:	8081a603          	lw	a2,-2040(gp) # 80000008 <verify_cycles>
    26e0:	000045b7          	lui	a1,0x4
    26e4:	88458593          	addi	a1,a1,-1916 # 3884 <__fini_array_end+0xc8>
    26e8:	fff50537          	lui	a0,0xfff50
    26ec:	72d000ef          	jal	3618 <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    26f0:	000045b7          	lui	a1,0x4
    26f4:	89458593          	addi	a1,a1,-1900 # 3894 <__fini_array_end+0xd8>
    26f8:	fff50537          	lui	a0,0xfff50
    26fc:	71d000ef          	jal	3618 <neorv32_uart_printf>
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
    2700:	8c8492e3          	bne	s1,s0,1fc4 <main+0x204>
    2704:	0d812403          	lw	s0,216(sp)
    2708:	0d412483          	lw	s1,212(sp)
    270c:	0d012903          	lw	s2,208(sp)
    2710:	0c812a03          	lw	s4,200(sp)
    2714:	0c012b03          	lw	s6,192(sp)
    2718:	0bc12b83          	lw	s7,188(sp)
    271c:	0b812c03          	lw	s8,184(sp)
    2720:	0b012d03          	lw	s10,176(sp)
    2724:	01303533          	snez	a0,s3
    2728:	8c1ff06f          	j	1fe8 <main+0x228>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    272c:	07f00993          	li	s3,127
    2730:	c9dff06f          	j	23cc <main+0x60c>
    m->other = total > accounted ? total - accounted : 0U;
    2734:	40df85b3          	sub	a1,t6,a3
    2738:	dfdff06f          	j	2534 <main+0x774>

0000273c <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    273c:	000047b7          	lui	a5,0x4
    2740:	8a478793          	addi	a5,a5,-1884 # 38a4 <__fini_array_end+0xe8>
    2744:	0047a683          	lw	a3,4(a5)
    2748:	0087a703          	lw	a4,8(a5)
    274c:	0007a803          	lw	a6,0(a5)
    2750:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    2754:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    2758:	00d12823          	sw	a3,16(sp)
    275c:	00e12a23          	sw	a4,20(sp)
    2760:	00f12c23          	sw	a5,24(sp)
    2764:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    2768:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    276c:	ffe60693          	addi	a3,a2,-2
    2770:	00e00793          	li	a5,14
    tmp[i] = 0;
    2774:	02012023          	sw	zero,32(sp)
    2778:	02012223          	sw	zero,36(sp)
    277c:	02012423          	sw	zero,40(sp)
    2780:	02012623          	sw	zero,44(sp)
    2784:	02012823          	sw	zero,48(sp)
    2788:	02012a23          	sw	zero,52(sp)
    278c:	02012c23          	sw	zero,56(sp)
    2790:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    2794:	03f10713          	addi	a4,sp,63
    2798:	04d7e463          	bltu	a5,a3,27e0 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    279c:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    27a0:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    27a4:	00058693          	mv	a3,a1
    27a8:	04078793          	addi	a5,a5,64
    27ac:	002787b3          	add	a5,a5,sp
    27b0:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    27b4:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    27b8:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    27bc:	fec6f0e3          	bgeu	a3,a2,279c <neorv32_aux_itoa+0x60>
    27c0:	01c10793          	addi	a5,sp,28
    27c4:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    27c8:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    27cc:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    27d0:	00070663          	beqz	a4,27dc <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    27d4:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    27d8:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    27dc:	fef696e3          	bne	a3,a5,27c8 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    27e0:	00050023          	sb	zero,0(a0)
}
    27e4:	04010113          	addi	sp,sp,64
    27e8:	00008067          	ret

000027ec <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    27ec:	34011073          	csrw	mscratch,sp
    27f0:	f8010113          	addi	sp,sp,-128
    27f4:	00112223          	sw	ra,4(sp)
    27f8:	340110f3          	csrrw	ra,mscratch,sp
    27fc:	00112423          	sw	ra,8(sp)
    2800:	00312623          	sw	gp,12(sp)
    2804:	00412823          	sw	tp,16(sp)
    2808:	00512a23          	sw	t0,20(sp)
    280c:	00612c23          	sw	t1,24(sp)
    2810:	00712e23          	sw	t2,28(sp)
    2814:	02812023          	sw	s0,32(sp)
    2818:	02912223          	sw	s1,36(sp)
    281c:	02a12423          	sw	a0,40(sp)
    2820:	02b12623          	sw	a1,44(sp)
    2824:	02c12823          	sw	a2,48(sp)
    2828:	02d12a23          	sw	a3,52(sp)
    282c:	02e12c23          	sw	a4,56(sp)
    2830:	02f12e23          	sw	a5,60(sp)
    2834:	05012023          	sw	a6,64(sp)
    2838:	05112223          	sw	a7,68(sp)
    283c:	05212423          	sw	s2,72(sp)
    2840:	05312623          	sw	s3,76(sp)
    2844:	05412823          	sw	s4,80(sp)
    2848:	05512a23          	sw	s5,84(sp)
    284c:	05612c23          	sw	s6,88(sp)
    2850:	05712e23          	sw	s7,92(sp)
    2854:	07812023          	sw	s8,96(sp)
    2858:	07912223          	sw	s9,100(sp)
    285c:	07a12423          	sw	s10,104(sp)
    2860:	07b12623          	sw	s11,108(sp)
    2864:	07c12823          	sw	t3,112(sp)
    2868:	07d12a23          	sw	t4,116(sp)
    286c:	07e12c23          	sw	t5,120(sp)
    2870:	07f12e23          	sw	t6,124(sp)
    2874:	34202573          	csrr	a0,mcause
    2878:	01855593          	srli	a1,a0,0x18
    287c:	01f57613          	andi	a2,a0,31
    2880:	00261613          	slli	a2,a2,0x2
    2884:	00b60633          	add	a2,a2,a1
    2888:	80003517          	auipc	a0,0x80003
    288c:	3e050513          	addi	a0,a0,992 # 80005c68 <__neorv32_rte_vector_lut>
    2890:	00a60633          	add	a2,a2,a0
    2894:	00062603          	lw	a2,0(a2)
    2898:	000600e7          	jalr	a2
    289c:	34202573          	csrr	a0,mcause
    28a0:	00054c63          	bltz	a0,28b8 <__neorv32_rte_core+0xcc>
    28a4:	00100593          	li	a1,1
    28a8:	00b50863          	beq	a0,a1,28b8 <__neorv32_rte_core+0xcc>
    28ac:	341025f3          	csrr	a1,mepc
    28b0:	00458513          	addi	a0,a1,4
    28b4:	34151073          	csrw	mepc,a0
    28b8:	00412083          	lw	ra,4(sp)
    28bc:	00c12183          	lw	gp,12(sp)
    28c0:	01012203          	lw	tp,16(sp)
    28c4:	01412283          	lw	t0,20(sp)
    28c8:	01812303          	lw	t1,24(sp)
    28cc:	01c12383          	lw	t2,28(sp)
    28d0:	02012403          	lw	s0,32(sp)
    28d4:	02412483          	lw	s1,36(sp)
    28d8:	02812503          	lw	a0,40(sp)
    28dc:	02c12583          	lw	a1,44(sp)
    28e0:	03012603          	lw	a2,48(sp)
    28e4:	03412683          	lw	a3,52(sp)
    28e8:	03812703          	lw	a4,56(sp)
    28ec:	03c12783          	lw	a5,60(sp)
    28f0:	04012803          	lw	a6,64(sp)
    28f4:	04412883          	lw	a7,68(sp)
    28f8:	04812903          	lw	s2,72(sp)
    28fc:	04c12983          	lw	s3,76(sp)
    2900:	05012a03          	lw	s4,80(sp)
    2904:	05412a83          	lw	s5,84(sp)
    2908:	05812b03          	lw	s6,88(sp)
    290c:	05c12b83          	lw	s7,92(sp)
    2910:	06012c03          	lw	s8,96(sp)
    2914:	06412c83          	lw	s9,100(sp)
    2918:	06812d03          	lw	s10,104(sp)
    291c:	06c12d83          	lw	s11,108(sp)
    2920:	07012e03          	lw	t3,112(sp)
    2924:	07412e83          	lw	t4,116(sp)
    2928:	07812f03          	lw	t5,120(sp)
    292c:	07c12f83          	lw	t6,124(sp)
    2930:	00812103          	lw	sp,8(sp)
    2934:	30200073          	mret

00002938 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    2938:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    293c:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    2940:	02112e23          	sw	ra,60(sp)
    2944:	02912a23          	sw	s1,52(sp)
    2948:	03212823          	sw	s2,48(sp)
    294c:	03312623          	sw	s3,44(sp)
    2950:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2954:	00d000ef          	jal	3160 <neorv32_uart_available>
    2958:	0c051463          	bnez	a0,2a20 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    295c:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2960:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2964:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2968:	08078e63          	beqz	a5,2a04 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    296c:	7f4000ef          	jal	3160 <neorv32_uart_available>
    2970:	0c051263          	bnez	a0,2a34 <__neorv32_rte_panic+0xfc>
    2974:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2978:	00b7d713          	srli	a4,a5,0xb
    297c:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2980:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2984:	04070263          	beqz	a4,29c8 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2988:	7d8000ef          	jal	3160 <neorv32_uart_available>
    298c:	0a051e63          	bnez	a0,2a48 <__neorv32_rte_panic+0x110>
    2990:	34202973          	csrr	s2,mcause
  switch (cause) {
    2994:	00b00793          	li	a5,11
    2998:	0527fa63          	bgeu	a5,s2,29ec <__neorv32_rte_panic+0xb4>
    299c:	800007b7          	lui	a5,0x80000
    29a0:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    29a4:	00f907b3          	add	a5,s2,a5
    29a8:	01c00713          	li	a4,28
    29ac:	0af76863          	bltu	a4,a5,2a5c <__neorv32_rte_panic+0x124>
    29b0:	00004737          	lui	a4,0x4
    29b4:	00279793          	slli	a5,a5,0x2
    29b8:	bdc70713          	addi	a4,a4,-1060 # 3bdc <__fini_array_end+0x420>
    29bc:	00e787b3          	add	a5,a5,a4
    29c0:	0007a783          	lw	a5,0(a5)
    29c4:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    29c8:	798000ef          	jal	3160 <neorv32_uart_available>
    29cc:	fc0502e3          	beqz	a0,2990 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    29d0:	000045b7          	lui	a1,0x4
    29d4:	8e858593          	addi	a1,a1,-1816 # 38e8 <__fini_array_end+0x12c>
    29d8:	fff50537          	lui	a0,0xfff50
    29dc:	06d000ef          	jal	3248 <neorv32_uart_puts>
    29e0:	34202973          	csrr	s2,mcause
  switch (cause) {
    29e4:	00b00793          	li	a5,11
    29e8:	fb27eae3          	bltu	a5,s2,299c <__neorv32_rte_panic+0x64>
    29ec:	00004737          	lui	a4,0x4
    29f0:	00291793          	slli	a5,s2,0x2
    29f4:	c5070713          	addi	a4,a4,-944 # 3c50 <__fini_array_end+0x494>
    29f8:	00e787b3          	add	a5,a5,a4
    29fc:	0007a783          	lw	a5,0(a5)
    2a00:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a04:	75c000ef          	jal	3160 <neorv32_uart_available>
    2a08:	f60506e3          	beqz	a0,2974 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a0c:	000045b7          	lui	a1,0x4
    2a10:	8dc58593          	addi	a1,a1,-1828 # 38dc <__fini_array_end+0x120>
    2a14:	fff50537          	lui	a0,0xfff50
    2a18:	031000ef          	jal	3248 <neorv32_uart_puts>
}
    2a1c:	f59ff06f          	j	2974 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a20:	000045b7          	lui	a1,0x4
    2a24:	8b858593          	addi	a1,a1,-1864 # 38b8 <__fini_array_end+0xfc>
    2a28:	fff50537          	lui	a0,0xfff50
    2a2c:	01d000ef          	jal	3248 <neorv32_uart_puts>
}
    2a30:	f2dff06f          	j	295c <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a34:	000045b7          	lui	a1,0x4
    2a38:	8d458593          	addi	a1,a1,-1836 # 38d4 <__fini_array_end+0x118>
    2a3c:	fff50537          	lui	a0,0xfff50
    2a40:	009000ef          	jal	3248 <neorv32_uart_puts>
}
    2a44:	f31ff06f          	j	2974 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2a48:	000045b7          	lui	a1,0x4
    2a4c:	8e458593          	addi	a1,a1,-1820 # 38e4 <__fini_array_end+0x128>
    2a50:	fff50537          	lui	a0,0xfff50
    2a54:	7f4000ef          	jal	3248 <neorv32_uart_puts>
}
    2a58:	f39ff06f          	j	2990 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a5c:	fff50537          	lui	a0,0xfff50
    2a60:	700000ef          	jal	3160 <neorv32_uart_available>
    2a64:	64051863          	bnez	a0,30b4 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    2a68:	000044b7          	lui	s1,0x4
    2a6c:	bc848493          	addi	s1,s1,-1080 # 3bc8 <__fini_array_end+0x40c>
    2a70:	0004a583          	lw	a1,0(s1)
    2a74:	0044a603          	lw	a2,4(s1)
    2a78:	0084a683          	lw	a3,8(s1)
    2a7c:	00c4a703          	lw	a4,12(s1)
    2a80:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a84:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2a88:	00b12623          	sw	a1,12(sp)
    2a8c:	00c12823          	sw	a2,16(sp)
    2a90:	00d12a23          	sw	a3,20(sp)
    2a94:	00e12c23          	sw	a4,24(sp)
    2a98:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a9c:	6c4000ef          	jal	3160 <neorv32_uart_available>
    2aa0:	50051c63          	bnez	a0,2fb8 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2aa4:	00100993          	li	s3,1
    2aa8:	0480006f          	j	2af0 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2aac:	fff50537          	lui	a0,0xfff50
    2ab0:	000044b7          	lui	s1,0x4
    2ab4:	6ac000ef          	jal	3160 <neorv32_uart_available>
    2ab8:	bc848493          	addi	s1,s1,-1080 # 3bc8 <__fini_array_end+0x40c>
    2abc:	fe0504e3          	beqz	a0,2aa4 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ac0:	000045b7          	lui	a1,0x4
    2ac4:	91c58593          	addi	a1,a1,-1764 # 391c <__fini_array_end+0x160>
    2ac8:	fff50537          	lui	a0,0xfff50
    2acc:	77c000ef          	jal	3248 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2ad0:	00100993          	li	s3,1
    2ad4:	01c0006f          	j	2af0 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ad8:	fff50537          	lui	a0,0xfff50
    2adc:	684000ef          	jal	3160 <neorv32_uart_available>
    2ae0:	5e051463          	bnez	a0,30c8 <__neorv32_rte_panic_halt+0x4a8>
    2ae4:	000044b7          	lui	s1,0x4
  uint32_t fatal = 0;
    2ae8:	00000993          	li	s3,0
    2aec:	bc848493          	addi	s1,s1,-1080 # 3bc8 <__fini_array_end+0x40c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2af0:	fff50537          	lui	a0,0xfff50
    2af4:	66c000ef          	jal	3160 <neorv32_uart_available>
    2af8:	58051063          	bnez	a0,3078 <__neorv32_rte_panic_halt+0x458>
    2afc:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    2b00:	0004a583          	lw	a1,0(s1)
    2b04:	0044a603          	lw	a2,4(s1)
    2b08:	0084a683          	lw	a3,8(s1)
    2b0c:	00c4a703          	lw	a4,12(s1)
    2b10:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b14:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2b18:	00b12623          	sw	a1,12(sp)
    2b1c:	00c12823          	sw	a2,16(sp)
    2b20:	00d12a23          	sw	a3,20(sp)
    2b24:	00e12c23          	sw	a4,24(sp)
    2b28:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b2c:	634000ef          	jal	3160 <neorv32_uart_available>
    2b30:	4e051863          	bnez	a0,3020 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b34:	fff50537          	lui	a0,0xfff50
    2b38:	628000ef          	jal	3160 <neorv32_uart_available>
    2b3c:	4c051863          	bnez	a0,300c <__neorv32_rte_panic_halt+0x3ec>
    2b40:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    2b44:	0004a583          	lw	a1,0(s1)
    2b48:	0044a603          	lw	a2,4(s1)
    2b4c:	0084a683          	lw	a3,8(s1)
    2b50:	00c4a703          	lw	a4,12(s1)
    2b54:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b58:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2b5c:	00b12623          	sw	a1,12(sp)
    2b60:	00c12823          	sw	a2,16(sp)
    2b64:	00d12a23          	sw	a3,20(sp)
    2b68:	00e12c23          	sw	a4,24(sp)
    2b6c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b70:	5f0000ef          	jal	3160 <neorv32_uart_available>
    2b74:	02051a63          	bnez	a0,2ba8 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    2b78:	08094063          	bltz	s2,2bf8 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    2b7c:	08099c63          	bnez	s3,2c14 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b80:	fff50537          	lui	a0,0xfff50
    2b84:	5dc000ef          	jal	3160 <neorv32_uart_available>
    2b88:	0a051663          	bnez	a0,2c34 <__neorv32_rte_panic_halt+0x14>
}
    2b8c:	03c12083          	lw	ra,60(sp)
    2b90:	03412483          	lw	s1,52(sp)
    2b94:	03012903          	lw	s2,48(sp)
    2b98:	02c12983          	lw	s3,44(sp)
    2b9c:	02812a03          	lw	s4,40(sp)
    2ba0:	04010113          	addi	sp,sp,64
    2ba4:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    2ba8:	03000593          	li	a1,48
    2bac:	fff50537          	lui	a0,0xfff50
    2bb0:	02812c23          	sw	s0,56(sp)
    2bb4:	680000ef          	jal	3234 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2bb8:	07800593          	li	a1,120
    2bbc:	fff50537          	lui	a0,0xfff50
    2bc0:	674000ef          	jal	3234 <neorv32_uart_putc>
    2bc4:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2bc8:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2bcc:	008a57b3          	srl	a5,s4,s0
    2bd0:	00f7f793          	andi	a5,a5,15
    2bd4:	02078793          	addi	a5,a5,32
    2bd8:	002787b3          	add	a5,a5,sp
    2bdc:	fec7c583          	lbu	a1,-20(a5)
    2be0:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2be4:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2be8:	64c000ef          	jal	3234 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2bec:	fe9410e3          	bne	s0,s1,2bcc <__neorv32_rte_panic+0x294>
    2bf0:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    2bf4:	f80954e3          	bgez	s2,2b7c <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2bf8:	fff50537          	lui	a0,0xfff50
    2bfc:	564000ef          	jal	3160 <neorv32_uart_available>
    2c00:	4a051063          	bnez	a0,30a0 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    2c04:	00100793          	li	a5,1
    2c08:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2c0c:	3047b073          	csrc	mie,a5
  if (fatal) {
    2c10:	f60988e3          	beqz	s3,2b80 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c14:	fff50537          	lui	a0,0xfff50
    2c18:	548000ef          	jal	3160 <neorv32_uart_available>
    2c1c:	46051863          	bnez	a0,308c <__neorv32_rte_panic_halt+0x46c>

00002c20 <__neorv32_rte_panic_halt>:
    asm volatile (
    2c20:	10500073          	wfi
    2c24:	ffdff06f          	j	2c20 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c28:	fff50537          	lui	a0,0xfff50
    2c2c:	534000ef          	jal	3160 <neorv32_uart_available>
    2c30:	f4050ee3          	beqz	a0,2b8c <__neorv32_rte_panic+0x254>
}
    2c34:	03c12083          	lw	ra,60(sp)
    2c38:	03412483          	lw	s1,52(sp)
    2c3c:	03012903          	lw	s2,48(sp)
    2c40:	02c12983          	lw	s3,44(sp)
    2c44:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    2c48:	000045b7          	lui	a1,0x4
    2c4c:	bac58593          	addi	a1,a1,-1108 # 3bac <__fini_array_end+0x3f0>
    2c50:	fff50537          	lui	a0,0xfff50
}
    2c54:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    2c58:	5f00006f          	j	3248 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c5c:	fff50537          	lui	a0,0xfff50
    2c60:	500000ef          	jal	3160 <neorv32_uart_available>
    2c64:	46051c63          	bnez	a0,30dc <__neorv32_rte_panic_halt+0x4bc>
    2c68:	000044b7          	lui	s1,0x4
    2c6c:	bc848493          	addi	s1,s1,-1080 # 3bc8 <__fini_array_end+0x40c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2c70:	00100993          	li	s3,1
    2c74:	e7dff06f          	j	2af0 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c78:	fff50537          	lui	a0,0xfff50
    2c7c:	4e4000ef          	jal	3160 <neorv32_uart_available>
    2c80:	e60502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2c84:	000045b7          	lui	a1,0x4
    2c88:	98058593          	addi	a1,a1,-1664 # 3980 <__fini_array_end+0x1c4>
    2c8c:	fff50537          	lui	a0,0xfff50
    2c90:	5b8000ef          	jal	3248 <neorv32_uart_puts>
}
    2c94:	e51ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c98:	fff50537          	lui	a0,0xfff50
    2c9c:	4c4000ef          	jal	3160 <neorv32_uart_available>
    2ca0:	e40502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ca4:	000045b7          	lui	a1,0x4
    2ca8:	99c58593          	addi	a1,a1,-1636 # 399c <__fini_array_end+0x1e0>
    2cac:	fff50537          	lui	a0,0xfff50
    2cb0:	598000ef          	jal	3248 <neorv32_uart_puts>
}
    2cb4:	e31ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2cb8:	fff50537          	lui	a0,0xfff50
    2cbc:	4a4000ef          	jal	3160 <neorv32_uart_available>
    2cc0:	e20502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2cc4:	000045b7          	lui	a1,0x4
    2cc8:	9b058593          	addi	a1,a1,-1616 # 39b0 <__fini_array_end+0x1f4>
    2ccc:	fff50537          	lui	a0,0xfff50
    2cd0:	578000ef          	jal	3248 <neorv32_uart_puts>
}
    2cd4:	e11ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2cd8:	fff50537          	lui	a0,0xfff50
    2cdc:	484000ef          	jal	3160 <neorv32_uart_available>
    2ce0:	e00502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ce4:	000045b7          	lui	a1,0x4
    2ce8:	9d058593          	addi	a1,a1,-1584 # 39d0 <__fini_array_end+0x214>
    2cec:	fff50537          	lui	a0,0xfff50
    2cf0:	558000ef          	jal	3248 <neorv32_uart_puts>
}
    2cf4:	df1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2cf8:	fff50537          	lui	a0,0xfff50
    2cfc:	464000ef          	jal	3160 <neorv32_uart_available>
    2d00:	de0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d04:	000045b7          	lui	a1,0x4
    2d08:	95458593          	addi	a1,a1,-1708 # 3954 <__fini_array_end+0x198>
    2d0c:	fff50537          	lui	a0,0xfff50
    2d10:	538000ef          	jal	3248 <neorv32_uart_puts>
}
    2d14:	dd1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d18:	fff50537          	lui	a0,0xfff50
    2d1c:	444000ef          	jal	3160 <neorv32_uart_available>
    2d20:	dc0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d24:	000045b7          	lui	a1,0x4
    2d28:	96c58593          	addi	a1,a1,-1684 # 396c <__fini_array_end+0x1b0>
    2d2c:	fff50537          	lui	a0,0xfff50
    2d30:	518000ef          	jal	3248 <neorv32_uart_puts>
}
    2d34:	db1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d38:	fff50537          	lui	a0,0xfff50
    2d3c:	424000ef          	jal	3160 <neorv32_uart_available>
    2d40:	da0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d44:	000045b7          	lui	a1,0x4
    2d48:	93c58593          	addi	a1,a1,-1732 # 393c <__fini_array_end+0x180>
    2d4c:	fff50537          	lui	a0,0xfff50
    2d50:	4f8000ef          	jal	3248 <neorv32_uart_puts>
}
    2d54:	d91ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d58:	fff50537          	lui	a0,0xfff50
    2d5c:	404000ef          	jal	3160 <neorv32_uart_available>
    2d60:	d80502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d64:	000045b7          	lui	a1,0x4
    2d68:	a1c58593          	addi	a1,a1,-1508 # 3a1c <__fini_array_end+0x260>
    2d6c:	fff50537          	lui	a0,0xfff50
    2d70:	4d8000ef          	jal	3248 <neorv32_uart_puts>
}
    2d74:	d71ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d78:	fff50537          	lui	a0,0xfff50
    2d7c:	3e4000ef          	jal	3160 <neorv32_uart_available>
    2d80:	d60502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d84:	000045b7          	lui	a1,0x4
    2d88:	a0858593          	addi	a1,a1,-1528 # 3a08 <__fini_array_end+0x24c>
    2d8c:	fff50537          	lui	a0,0xfff50
    2d90:	4b8000ef          	jal	3248 <neorv32_uart_puts>
}
    2d94:	d51ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d98:	fff50537          	lui	a0,0xfff50
    2d9c:	3c4000ef          	jal	3160 <neorv32_uart_available>
    2da0:	d40502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2da4:	000045b7          	lui	a1,0x4
    2da8:	b3058593          	addi	a1,a1,-1232 # 3b30 <__fini_array_end+0x374>
    2dac:	fff50537          	lui	a0,0xfff50
    2db0:	498000ef          	jal	3248 <neorv32_uart_puts>
}
    2db4:	d31ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2db8:	fff50537          	lui	a0,0xfff50
    2dbc:	3a4000ef          	jal	3160 <neorv32_uart_available>
    2dc0:	d20502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2dc4:	000045b7          	lui	a1,0x4
    2dc8:	a5858593          	addi	a1,a1,-1448 # 3a58 <__fini_array_end+0x29c>
    2dcc:	fff50537          	lui	a0,0xfff50
    2dd0:	478000ef          	jal	3248 <neorv32_uart_puts>
}
    2dd4:	d11ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2dd8:	fff50537          	lui	a0,0xfff50
    2ddc:	384000ef          	jal	3160 <neorv32_uart_available>
    2de0:	d00502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2de4:	000045b7          	lui	a1,0x4
    2de8:	b2058593          	addi	a1,a1,-1248 # 3b20 <__fini_array_end+0x364>
    2dec:	fff50537          	lui	a0,0xfff50
    2df0:	458000ef          	jal	3248 <neorv32_uart_puts>
}
    2df4:	cf1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2df8:	fff50537          	lui	a0,0xfff50
    2dfc:	364000ef          	jal	3160 <neorv32_uart_available>
    2e00:	ce0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e04:	000045b7          	lui	a1,0x4
    2e08:	a4858593          	addi	a1,a1,-1464 # 3a48 <__fini_array_end+0x28c>
    2e0c:	fff50537          	lui	a0,0xfff50
    2e10:	438000ef          	jal	3248 <neorv32_uart_puts>
}
    2e14:	cd1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e18:	fff50537          	lui	a0,0xfff50
    2e1c:	344000ef          	jal	3160 <neorv32_uart_available>
    2e20:	cc0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e24:	000045b7          	lui	a1,0x4
    2e28:	a3458593          	addi	a1,a1,-1484 # 3a34 <__fini_array_end+0x278>
    2e2c:	fff50537          	lui	a0,0xfff50
    2e30:	418000ef          	jal	3248 <neorv32_uart_puts>
}
    2e34:	cb1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e38:	fff50537          	lui	a0,0xfff50
    2e3c:	324000ef          	jal	3160 <neorv32_uart_available>
    2e40:	ca0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e44:	000045b7          	lui	a1,0x4
    2e48:	b0c58593          	addi	a1,a1,-1268 # 3b0c <__fini_array_end+0x350>
    2e4c:	fff50537          	lui	a0,0xfff50
    2e50:	3f8000ef          	jal	3248 <neorv32_uart_puts>
}
    2e54:	c91ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e58:	fff50537          	lui	a0,0xfff50
    2e5c:	304000ef          	jal	3160 <neorv32_uart_available>
    2e60:	c80502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e64:	000045b7          	lui	a1,0x4
    2e68:	afc58593          	addi	a1,a1,-1284 # 3afc <__fini_array_end+0x340>
    2e6c:	fff50537          	lui	a0,0xfff50
    2e70:	3d8000ef          	jal	3248 <neorv32_uart_puts>
}
    2e74:	c71ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e78:	fff50537          	lui	a0,0xfff50
    2e7c:	2e4000ef          	jal	3160 <neorv32_uart_available>
    2e80:	c60502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e84:	000045b7          	lui	a1,0x4
    2e88:	aec58593          	addi	a1,a1,-1300 # 3aec <__fini_array_end+0x330>
    2e8c:	fff50537          	lui	a0,0xfff50
    2e90:	3b8000ef          	jal	3248 <neorv32_uart_puts>
}
    2e94:	c51ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e98:	fff50537          	lui	a0,0xfff50
    2e9c:	2c4000ef          	jal	3160 <neorv32_uart_available>
    2ea0:	c40502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ea4:	000045b7          	lui	a1,0x4
    2ea8:	adc58593          	addi	a1,a1,-1316 # 3adc <__fini_array_end+0x320>
    2eac:	fff50537          	lui	a0,0xfff50
    2eb0:	398000ef          	jal	3248 <neorv32_uart_puts>
}
    2eb4:	c31ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2eb8:	fff50537          	lui	a0,0xfff50
    2ebc:	2a4000ef          	jal	3160 <neorv32_uart_available>
    2ec0:	c20502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ec4:	000045b7          	lui	a1,0x4
    2ec8:	acc58593          	addi	a1,a1,-1332 # 3acc <__fini_array_end+0x310>
    2ecc:	fff50537          	lui	a0,0xfff50
    2ed0:	378000ef          	jal	3248 <neorv32_uart_puts>
}
    2ed4:	c11ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ed8:	fff50537          	lui	a0,0xfff50
    2edc:	284000ef          	jal	3160 <neorv32_uart_available>
    2ee0:	c00502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ee4:	000045b7          	lui	a1,0x4
    2ee8:	abc58593          	addi	a1,a1,-1348 # 3abc <__fini_array_end+0x300>
    2eec:	fff50537          	lui	a0,0xfff50
    2ef0:	358000ef          	jal	3248 <neorv32_uart_puts>
}
    2ef4:	bf1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ef8:	fff50537          	lui	a0,0xfff50
    2efc:	264000ef          	jal	3160 <neorv32_uart_available>
    2f00:	be0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f04:	000045b7          	lui	a1,0x4
    2f08:	aac58593          	addi	a1,a1,-1364 # 3aac <__fini_array_end+0x2f0>
    2f0c:	fff50537          	lui	a0,0xfff50
    2f10:	338000ef          	jal	3248 <neorv32_uart_puts>
}
    2f14:	bd1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f18:	fff50537          	lui	a0,0xfff50
    2f1c:	244000ef          	jal	3160 <neorv32_uart_available>
    2f20:	bc0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f24:	000045b7          	lui	a1,0x4
    2f28:	a9c58593          	addi	a1,a1,-1380 # 3a9c <__fini_array_end+0x2e0>
    2f2c:	fff50537          	lui	a0,0xfff50
    2f30:	318000ef          	jal	3248 <neorv32_uart_puts>
}
    2f34:	bb1ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f38:	fff50537          	lui	a0,0xfff50
    2f3c:	224000ef          	jal	3160 <neorv32_uart_available>
    2f40:	ba0502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f44:	000045b7          	lui	a1,0x4
    2f48:	a8858593          	addi	a1,a1,-1400 # 3a88 <__fini_array_end+0x2cc>
    2f4c:	fff50537          	lui	a0,0xfff50
    2f50:	2f8000ef          	jal	3248 <neorv32_uart_puts>
}
    2f54:	b91ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f58:	fff50537          	lui	a0,0xfff50
    2f5c:	204000ef          	jal	3160 <neorv32_uart_available>
    2f60:	b80502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f64:	000045b7          	lui	a1,0x4
    2f68:	a7858593          	addi	a1,a1,-1416 # 3a78 <__fini_array_end+0x2bc>
    2f6c:	fff50537          	lui	a0,0xfff50
    2f70:	2d8000ef          	jal	3248 <neorv32_uart_puts>
}
    2f74:	b71ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f78:	fff50537          	lui	a0,0xfff50
    2f7c:	1e4000ef          	jal	3160 <neorv32_uart_available>
    2f80:	b60502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f84:	000045b7          	lui	a1,0x4
    2f88:	a6858593          	addi	a1,a1,-1432 # 3a68 <__fini_array_end+0x2ac>
    2f8c:	fff50537          	lui	a0,0xfff50
    2f90:	2b8000ef          	jal	3248 <neorv32_uart_puts>
}
    2f94:	b51ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f98:	fff50537          	lui	a0,0xfff50
    2f9c:	1c4000ef          	jal	3160 <neorv32_uart_available>
    2fa0:	b40502e3          	beqz	a0,2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2fa4:	000045b7          	lui	a1,0x4
    2fa8:	9f058593          	addi	a1,a1,-1552 # 39f0 <__fini_array_end+0x234>
    2fac:	fff50537          	lui	a0,0xfff50
    2fb0:	298000ef          	jal	3248 <neorv32_uart_puts>
}
    2fb4:	b31ff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2fb8:	03000593          	li	a1,48
    2fbc:	fff50537          	lui	a0,0xfff50
    2fc0:	02812c23          	sw	s0,56(sp)
    2fc4:	270000ef          	jal	3234 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2fc8:	07800593          	li	a1,120
    2fcc:	fff50537          	lui	a0,0xfff50
    2fd0:	264000ef          	jal	3234 <neorv32_uart_putc>
    2fd4:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2fd8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2fdc:	008957b3          	srl	a5,s2,s0
    2fe0:	00f7f793          	andi	a5,a5,15
    2fe4:	02078793          	addi	a5,a5,32
    2fe8:	002787b3          	add	a5,a5,sp
    2fec:	fec7c583          	lbu	a1,-20(a5)
    2ff0:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2ff4:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2ff8:	23c000ef          	jal	3234 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2ffc:	ff3410e3          	bne	s0,s3,2fdc <__neorv32_rte_panic_halt+0x3bc>
    3000:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    3004:	00100993          	li	s3,1
    3008:	ae9ff06f          	j	2af0 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    300c:	000045b7          	lui	a1,0x4
    3010:	b5c58593          	addi	a1,a1,-1188 # 3b5c <__fini_array_end+0x3a0>
    3014:	fff50537          	lui	a0,0xfff50
    3018:	230000ef          	jal	3248 <neorv32_uart_puts>
}
    301c:	b25ff06f          	j	2b40 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    3020:	03000593          	li	a1,48
    3024:	fff50537          	lui	a0,0xfff50
    3028:	02812c23          	sw	s0,56(sp)
    302c:	03512223          	sw	s5,36(sp)
    3030:	204000ef          	jal	3234 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    3034:	07800593          	li	a1,120
    3038:	fff50537          	lui	a0,0xfff50
    303c:	1f8000ef          	jal	3234 <neorv32_uart_putc>
    3040:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    3044:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    3048:	008a57b3          	srl	a5,s4,s0
    304c:	00f7f793          	andi	a5,a5,15
    3050:	02078793          	addi	a5,a5,32
    3054:	002787b3          	add	a5,a5,sp
    3058:	fec7c583          	lbu	a1,-20(a5)
    305c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    3060:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    3064:	1d0000ef          	jal	3234 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    3068:	ff5410e3          	bne	s0,s5,3048 <__neorv32_rte_panic_halt+0x428>
    306c:	03812403          	lw	s0,56(sp)
    3070:	02412a83          	lw	s5,36(sp)
    3074:	ac1ff06f          	j	2b34 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    3078:	000045b7          	lui	a1,0x4
    307c:	b5458593          	addi	a1,a1,-1196 # 3b54 <__fini_array_end+0x398>
    3080:	fff50537          	lui	a0,0xfff50
    3084:	1c4000ef          	jal	3248 <neorv32_uart_puts>
}
    3088:	a75ff06f          	j	2afc <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    308c:	000045b7          	lui	a1,0x4
    3090:	b7c58593          	addi	a1,a1,-1156 # 3b7c <__fini_array_end+0x3c0>
    3094:	fff50537          	lui	a0,0xfff50
    3098:	1b0000ef          	jal	3248 <neorv32_uart_puts>
}
    309c:	b85ff06f          	j	2c20 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    30a0:	000045b7          	lui	a1,0x4
    30a4:	b6458593          	addi	a1,a1,-1180 # 3b64 <__fini_array_end+0x3a8>
    30a8:	fff50537          	lui	a0,0xfff50
    30ac:	19c000ef          	jal	3248 <neorv32_uart_puts>
}
    30b0:	b55ff06f          	j	2c04 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    30b4:	000045b7          	lui	a1,0x4
    30b8:	b4058593          	addi	a1,a1,-1216 # 3b40 <__fini_array_end+0x384>
    30bc:	fff50537          	lui	a0,0xfff50
    30c0:	188000ef          	jal	3248 <neorv32_uart_puts>
}
    30c4:	9a5ff06f          	j	2a68 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    30c8:	000045b7          	lui	a1,0x4
    30cc:	90858593          	addi	a1,a1,-1784 # 3908 <__fini_array_end+0x14c>
    30d0:	fff50537          	lui	a0,0xfff50
    30d4:	174000ef          	jal	3248 <neorv32_uart_puts>
}
    30d8:	a0dff06f          	j	2ae4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    30dc:	000045b7          	lui	a1,0x4
    30e0:	8ec58593          	addi	a1,a1,-1812 # 38ec <__fini_array_end+0x130>
    30e4:	fff50537          	lui	a0,0xfff50
    30e8:	160000ef          	jal	3248 <neorv32_uart_puts>
    30ec:	b7dff06f          	j	2c68 <__neorv32_rte_panic_halt+0x48>

000030f0 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    30f0:	000027b7          	lui	a5,0x2
    30f4:	80078793          	addi	a5,a5,-2048 # 1800 <run_pool.constprop.0+0x57c>
    30f8:	30079073          	csrw	mstatus,a5
    30fc:	00000793          	li	a5,0
    3100:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    3104:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    3108:	04079063          	bnez	a5,3148 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    310c:	000035b7          	lui	a1,0x3
    3110:	80006637          	lui	a2,0x80006
    3114:	93858593          	addi	a1,a1,-1736 # 2938 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    3118:	00000713          	li	a4,0
    311c:	c6860613          	addi	a2,a2,-920 # 80005c68 <__neorv32_rte_vector_lut>
    3120:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    3124:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    3128:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    312c:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    3130:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    3134:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    3138:	00f607b3          	add	a5,a2,a5
    313c:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    3140:	00170713          	addi	a4,a4,1
    3144:	fea710e3          	bne	a4,a0,3124 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    3148:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    314c:	000027b7          	lui	a5,0x2
    3150:	7ec78793          	addi	a5,a5,2028 # 27ec <__neorv32_rte_core>
    3154:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    3158:	30579073          	csrw	mtvec,a5
}
    315c:	00008067          	ret

00003160 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    3160:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    3164:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    3168:	02e50463          	beq	a0,a4,3190 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    316c:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    3170:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    3174:	00e78463          	beq	a5,a4,317c <neorv32_uart_available+0x1c>
  }
}
    3178:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    317c:	fffe07b7          	lui	a5,0xfffe0
    3180:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    3184:	020007b7          	lui	a5,0x2000
    3188:	00f57533          	and	a0,a0,a5
}
    318c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    3190:	fffe07b7          	lui	a5,0xfffe0
    3194:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    3198:	000207b7          	lui	a5,0x20
    319c:	00f57533          	and	a0,a0,a5
    31a0:	00008067          	ret

000031a4 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    31a4:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    31a8:	fffe07b7          	lui	a5,0xfffe0
    31ac:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    31b0:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    31b4:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    31b8:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    31bc:	00000693          	li	a3,0
    31c0:	02f77c63          	bgeu	a4,a5,31f8 <neorv32_uart_setup+0x54>
    31c4:	3ff00593          	li	a1,1023
    31c8:	0100006f          	j	31d8 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    31cc:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    31d0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    31d4:	00f5fe63          	bgeu	a1,a5,31f0 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    31d8:	ffe68713          	addi	a4,a3,-2
    31dc:	ffd77713          	andi	a4,a4,-3
    31e0:	fe0716e3          	bnez	a4,31cc <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    31e4:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    31e8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    31ec:	fef5e6e3          	bltu	a1,a5,31d8 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    31f0:	00369693          	slli	a3,a3,0x3
    31f4:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    31f8:	fff78793          	addi	a5,a5,-1
    31fc:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    3200:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    3204:	00679793          	slli	a5,a5,0x6
    3208:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xc1e4>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    320c:	00e67733          	and	a4,a2,a4
    3210:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    3214:	00b7f7b3          	and	a5,a5,a1
    3218:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    321c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    3220:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    3224:	00d50463          	beq	a0,a3,322c <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    3228:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    322c:	00e52023          	sw	a4,0(a0)
}
    3230:	00008067          	ret

00003234 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3234:	00052783          	lw	a5,0(a0)
    3238:	00c79713          	slli	a4,a5,0xc
    323c:	fe075ce3          	bgez	a4,3234 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3240:	00b52223          	sw	a1,4(a0)
}
    3244:	00008067          	ret

00003248 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    3248:	0005c683          	lbu	a3,0(a1)
    324c:	00158613          	addi	a2,a1,1
    3250:	02068663          	beqz	a3,327c <neorv32_uart_puts+0x34>
    if (c == '\n') {
    3254:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3258:	00d00813          	li	a6,13
    if (c == '\n') {
    325c:	02b68263          	beq	a3,a1,3280 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3260:	00052783          	lw	a5,0(a0)
    3264:	00c79713          	slli	a4,a5,0xc
    3268:	fe075ce3          	bgez	a4,3260 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    326c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    3270:	00064683          	lbu	a3,0(a2)
    3274:	00160613          	addi	a2,a2,1
    3278:	fe0692e3          	bnez	a3,325c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    327c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3280:	00052783          	lw	a5,0(a0)
    3284:	00c79713          	slli	a4,a5,0xc
    3288:	fe075ce3          	bgez	a4,3280 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    328c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3290:	fd1ff06f          	j	3260 <neorv32_uart_puts+0x18>

00003294 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    3294:	fa010113          	addi	sp,sp,-96
    3298:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    329c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    32a0:	00012623          	sw	zero,12(sp)
    32a4:	00012823          	sw	zero,16(sp)
    32a8:	00012a23          	sw	zero,20(sp)
    32ac:	00012c23          	sw	zero,24(sp)
    32b0:	00012e23          	sw	zero,28(sp)
    32b4:	02012023          	sw	zero,32(sp)
    32b8:	02012223          	sw	zero,36(sp)
    32bc:	02012423          	sw	zero,40(sp)
    32c0:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    32c4:	0c070663          	beqz	a4,3390 <neorv32_uart_vprintf+0xfc>
    32c8:	05212823          	sw	s2,80(sp)
    32cc:	05312623          	sw	s3,76(sp)
    32d0:	00004937          	lui	s2,0x4
    32d4:	000049b7          	lui	s3,0x4
    32d8:	04812c23          	sw	s0,88(sp)
    32dc:	04912a23          	sw	s1,84(sp)
    32e0:	05412423          	sw	s4,72(sp)
    32e4:	05512223          	sw	s5,68(sp)
    32e8:	00060813          	mv	a6,a2
    32ec:	05612023          	sw	s6,64(sp)
    32f0:	03712e23          	sw	s7,60(sp)
    32f4:	00050413          	mv	s0,a0
    32f8:	00158613          	addi	a2,a1,1
    32fc:	02500493          	li	s1,37
    3300:	00a00a93          	li	s5,10
    3304:	cd990913          	addi	s2,s2,-807 # 3cd9 <_ctype_+0x1>
    3308:	00100a13          	li	s4,1
    330c:	c8098993          	addi	s3,s3,-896 # 3c80 <__fini_array_end+0x4c4>
    if (c == '%') {
    3310:	2a971c63          	bne	a4,s1,35c8 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    3314:	0015c783          	lbu	a5,1(a1)
    3318:	00258b13          	addi	s6,a1,2
    331c:	01278733          	add	a4,a5,s2
    3320:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    3324:	00377713          	andi	a4,a4,3
    3328:	09470c63          	beq	a4,s4,33c0 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    332c:	02978063          	beq	a5,s1,334c <neorv32_uart_vprintf+0xb8>
    3330:	f9d78713          	addi	a4,a5,-99
    3334:	01500693          	li	a3,21
    3338:	06e6e263          	bltu	a3,a4,339c <neorv32_uart_vprintf+0x108>
    333c:	00271713          	slli	a4,a4,0x2
    3340:	01370733          	add	a4,a4,s3
    3344:	00072703          	lw	a4,0(a4)
    3348:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    334c:	00042783          	lw	a5,0(s0)
    3350:	00c79713          	slli	a4,a5,0xc
    3354:	fe075ce3          	bgez	a4,334c <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3358:	02500793          	li	a5,37
    335c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    3360:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    3364:	0005c703          	lbu	a4,0(a1)
    3368:	00158613          	addi	a2,a1,1
    336c:	fa0712e3          	bnez	a4,3310 <neorv32_uart_vprintf+0x7c>
    3370:	05812403          	lw	s0,88(sp)
    3374:	05412483          	lw	s1,84(sp)
    3378:	05012903          	lw	s2,80(sp)
    337c:	04c12983          	lw	s3,76(sp)
    3380:	04812a03          	lw	s4,72(sp)
    3384:	04412a83          	lw	s5,68(sp)
    3388:	04012b03          	lw	s6,64(sp)
    338c:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    3390:	05c12083          	lw	ra,92(sp)
    3394:	06010113          	addi	sp,sp,96
    3398:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    339c:	00042703          	lw	a4,0(s0)
    33a0:	00c71693          	slli	a3,a4,0xc
    33a4:	fe06dce3          	bgez	a3,339c <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    33a8:	02500713          	li	a4,37
    33ac:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    33b0:	00042703          	lw	a4,0(s0)
    33b4:	00c71693          	slli	a3,a4,0xc
    33b8:	fe06dce3          	bgez	a3,33b0 <neorv32_uart_vprintf+0x11c>
    33bc:	fa1ff06f          	j	335c <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    33c0:	02078793          	addi	a5,a5,32
    33c4:	0ff7f793          	zext.b	a5,a5
    33c8:	f65ff06f          	j	332c <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    33cc:	00082583          	lw	a1,0(a6)
    33d0:	01000613          	li	a2,16
    33d4:	00c10513          	addi	a0,sp,12
    33d8:	00480b93          	addi	s7,a6,4
    33dc:	b60ff0ef          	jal	273c <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    33e0:	00c10513          	addi	a0,sp,12
    33e4:	34c000ef          	jal	3730 <strlen>
          while (i--) { // add leading zeros
    33e8:	00700693          	li	a3,7
    33ec:	00800793          	li	a5,8
    33f0:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    33f4:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    33f8:	fff00613          	li	a2,-1
    33fc:	00f50e63          	beq	a0,a5,3418 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3400:	00042783          	lw	a5,0(s0)
    3404:	00c79713          	slli	a4,a5,0xc
    3408:	fe075ce3          	bgez	a4,3400 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    340c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    3410:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    3414:	fec696e3          	bne	a3,a2,3400 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    3418:	00c14683          	lbu	a3,12(sp)
    341c:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    3420:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3424:	00d00513          	li	a0,13
  while ((c = *s++)) {
    3428:	02068263          	beqz	a3,344c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    342c:	02b68663          	beq	a3,a1,3458 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3430:	00042783          	lw	a5,0(s0)
    3434:	00c79713          	slli	a4,a5,0xc
    3438:	fe075ce3          	bgez	a4,3430 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    343c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3440:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3444:	fff64683          	lbu	a3,-1(a2)
    3448:	fe0692e3          	bnez	a3,342c <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    344c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    3450:	000b0593          	mv	a1,s6
    3454:	f11ff06f          	j	3364 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3458:	00042783          	lw	a5,0(s0)
    345c:	00c79713          	slli	a4,a5,0xc
    3460:	fe075ce3          	bgez	a4,3458 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3464:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3468:	fc9ff06f          	j	3430 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    346c:	00082583          	lw	a1,0(a6)
    3470:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    3474:	1805c463          	bltz	a1,35fc <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    3478:	00a00613          	li	a2,10
    347c:	00c10513          	addi	a0,sp,12
    3480:	abcff0ef          	jal	273c <neorv32_aux_itoa>
  while ((c = *s++)) {
    3484:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    3488:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    348c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    3490:	ec068ae3          	beqz	a3,3364 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    3494:	00a00593          	li	a1,10
  while ((c = *s++)) {
    3498:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    349c:	00d00513          	li	a0,13
    if (c == '\n') {
    34a0:	02b68263          	beq	a3,a1,34c4 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    34a4:	00042783          	lw	a5,0(s0)
    34a8:	00c79713          	slli	a4,a5,0xc
    34ac:	fe075ce3          	bgez	a4,34a4 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    34b0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    34b4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    34b8:	fff64683          	lbu	a3,-1(a2)
    34bc:	f80688e3          	beqz	a3,344c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    34c0:	feb692e3          	bne	a3,a1,34a4 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    34c4:	00042783          	lw	a5,0(s0)
    34c8:	00c79713          	slli	a4,a5,0xc
    34cc:	fe075ce3          	bgez	a4,34c4 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    34d0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    34d4:	fd1ff06f          	j	34a4 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    34d8:	00082683          	lw	a3,0(a6)
    34dc:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    34e0:	00042783          	lw	a5,0(s0)
    34e4:	00c79713          	slli	a4,a5,0xc
    34e8:	fe075ce3          	bgez	a4,34e0 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    34ec:	0ff6f793          	zext.b	a5,a3
    34f0:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    34f4:	000b0593          	mv	a1,s6
}
    34f8:	e6dff06f          	j	3364 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    34fc:	00082583          	lw	a1,0(a6)
    3500:	00a00613          	li	a2,10
    3504:	00c10513          	addi	a0,sp,12
    3508:	00480b93          	addi	s7,a6,4
    350c:	a30ff0ef          	jal	273c <neorv32_aux_itoa>
  while ((c = *s++)) {
    3510:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    3514:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    3518:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    351c:	e40684e3          	beqz	a3,3364 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    3520:	00a00593          	li	a1,10
  while ((c = *s++)) {
    3524:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3528:	00d00513          	li	a0,13
    if (c == '\n') {
    352c:	02b68263          	beq	a3,a1,3550 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3530:	00042783          	lw	a5,0(s0)
    3534:	00c79713          	slli	a4,a5,0xc
    3538:	fe075ce3          	bgez	a4,3530 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    353c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3540:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3544:	fff64683          	lbu	a3,-1(a2)
    3548:	f00682e3          	beqz	a3,344c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    354c:	feb692e3          	bne	a3,a1,3530 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3550:	00042783          	lw	a5,0(s0)
    3554:	00c79713          	slli	a4,a5,0xc
    3558:	fe075ce3          	bgez	a4,3550 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    355c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3560:	fd1ff06f          	j	3530 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    3564:	00082503          	lw	a0,0(a6)
    3568:	00480893          	addi	a7,a6,4
    356c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    3570:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    3574:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    3578:	00150513          	addi	a0,a0,1
    357c:	de0684e3          	beqz	a3,3364 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    3580:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3584:	00d00593          	li	a1,13
    if (c == '\n') {
    3588:	02c68663          	beq	a3,a2,35b4 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    358c:	00042783          	lw	a5,0(s0)
    3590:	00c79713          	slli	a4,a5,0xc
    3594:	fe075ce3          	bgez	a4,358c <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3598:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    359c:	00054683          	lbu	a3,0(a0)
    35a0:	00150513          	addi	a0,a0,1
    35a4:	fe0692e3          	bnez	a3,3588 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    35a8:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    35ac:	000b0593          	mv	a1,s6
    35b0:	db5ff06f          	j	3364 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35b4:	00042783          	lw	a5,0(s0)
    35b8:	00c79713          	slli	a4,a5,0xc
    35bc:	fe075ce3          	bgez	a4,35b4 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    35c0:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35c4:	fc9ff06f          	j	358c <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    35c8:	01570e63          	beq	a4,s5,35e4 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35cc:	00042783          	lw	a5,0(s0)
    35d0:	00c79693          	slli	a3,a5,0xc
    35d4:	fe06dce3          	bgez	a3,35cc <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    35d8:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    35dc:	00060593          	mv	a1,a2
}
    35e0:	d85ff06f          	j	3364 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35e4:	00042783          	lw	a5,0(s0)
    35e8:	00c79693          	slli	a3,a5,0xc
    35ec:	fe06dce3          	bgez	a3,35e4 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    35f0:	00d00793          	li	a5,13
    35f4:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35f8:	fd5ff06f          	j	35cc <neorv32_uart_vprintf+0x338>
            n = -n;
    35fc:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3600:	00042783          	lw	a5,0(s0)
    3604:	00c79713          	slli	a4,a5,0xc
    3608:	fe075ce3          	bgez	a4,3600 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    360c:	02d00793          	li	a5,45
    3610:	00f42223          	sw	a5,4(s0)
}
    3614:	e65ff06f          	j	3478 <neorv32_uart_vprintf+0x1e4>

00003618 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3618:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    361c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3620:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    3624:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3628:	00112e23          	sw	ra,28(sp)
    362c:	02d12623          	sw	a3,44(sp)
    3630:	02e12823          	sw	a4,48(sp)
    3634:	02f12a23          	sw	a5,52(sp)
    3638:	03012c23          	sw	a6,56(sp)
    363c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    3640:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    3644:	c51ff0ef          	jal	3294 <neorv32_uart_vprintf>
  va_end(args);
}
    3648:	01c12083          	lw	ra,28(sp)
    364c:	04010113          	addi	sp,sp,64
    3650:	00008067          	ret

00003654 <memset>:
    3654:	00f00313          	li	t1,15
    3658:	00050713          	mv	a4,a0
    365c:	02c37e63          	bgeu	t1,a2,3698 <memset+0x44>
    3660:	00f77793          	andi	a5,a4,15
    3664:	0a079063          	bnez	a5,3704 <memset+0xb0>
    3668:	08059263          	bnez	a1,36ec <memset+0x98>
    366c:	ff067693          	andi	a3,a2,-16
    3670:	00f67613          	andi	a2,a2,15
    3674:	00e686b3          	add	a3,a3,a4
    3678:	00b72023          	sw	a1,0(a4)
    367c:	00b72223          	sw	a1,4(a4)
    3680:	00b72423          	sw	a1,8(a4)
    3684:	00b72623          	sw	a1,12(a4)
    3688:	01070713          	addi	a4,a4,16
    368c:	fed766e3          	bltu	a4,a3,3678 <memset+0x24>
    3690:	00061463          	bnez	a2,3698 <memset+0x44>
    3694:	00008067          	ret
    3698:	40c306b3          	sub	a3,t1,a2
    369c:	00269693          	slli	a3,a3,0x2
    36a0:	00000297          	auipc	t0,0x0
    36a4:	005686b3          	add	a3,a3,t0
    36a8:	00c68067          	jr	12(a3)
    36ac:	00b70723          	sb	a1,14(a4)
    36b0:	00b706a3          	sb	a1,13(a4)
    36b4:	00b70623          	sb	a1,12(a4)
    36b8:	00b705a3          	sb	a1,11(a4)
    36bc:	00b70523          	sb	a1,10(a4)
    36c0:	00b704a3          	sb	a1,9(a4)
    36c4:	00b70423          	sb	a1,8(a4)
    36c8:	00b703a3          	sb	a1,7(a4)
    36cc:	00b70323          	sb	a1,6(a4)
    36d0:	00b702a3          	sb	a1,5(a4)
    36d4:	00b70223          	sb	a1,4(a4)
    36d8:	00b701a3          	sb	a1,3(a4)
    36dc:	00b70123          	sb	a1,2(a4)
    36e0:	00b700a3          	sb	a1,1(a4)
    36e4:	00b70023          	sb	a1,0(a4)
    36e8:	00008067          	ret
    36ec:	0ff5f593          	zext.b	a1,a1
    36f0:	00859693          	slli	a3,a1,0x8
    36f4:	00d5e5b3          	or	a1,a1,a3
    36f8:	01059693          	slli	a3,a1,0x10
    36fc:	00d5e5b3          	or	a1,a1,a3
    3700:	f6dff06f          	j	366c <memset+0x18>
    3704:	00279693          	slli	a3,a5,0x2
    3708:	00000297          	auipc	t0,0x0
    370c:	005686b3          	add	a3,a3,t0
    3710:	00008293          	mv	t0,ra
    3714:	fa0680e7          	jalr	-96(a3)
    3718:	00028093          	mv	ra,t0
    371c:	ff078793          	addi	a5,a5,-16
    3720:	40f70733          	sub	a4,a4,a5
    3724:	00f60633          	add	a2,a2,a5
    3728:	f6c378e3          	bgeu	t1,a2,3698 <memset+0x44>
    372c:	f3dff06f          	j	3668 <memset+0x14>

00003730 <strlen>:
    3730:	00357793          	andi	a5,a0,3
    3734:	00050713          	mv	a4,a0
    3738:	04079c63          	bnez	a5,3790 <strlen+0x60>
    373c:	7f7f86b7          	lui	a3,0x7f7f8
    3740:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    3744:	fff00593          	li	a1,-1
    3748:	00072603          	lw	a2,0(a4)
    374c:	00470713          	addi	a4,a4,4
    3750:	00d677b3          	and	a5,a2,a3
    3754:	00d787b3          	add	a5,a5,a3
    3758:	00c7e7b3          	or	a5,a5,a2
    375c:	00d7e7b3          	or	a5,a5,a3
    3760:	feb784e3          	beq	a5,a1,3748 <strlen+0x18>
    3764:	ffc74683          	lbu	a3,-4(a4)
    3768:	40a707b3          	sub	a5,a4,a0
    376c:	04068463          	beqz	a3,37b4 <strlen+0x84>
    3770:	ffd74683          	lbu	a3,-3(a4)
    3774:	02068c63          	beqz	a3,37ac <strlen+0x7c>
    3778:	ffe74503          	lbu	a0,-2(a4)
    377c:	00a03533          	snez	a0,a0
    3780:	00f50533          	add	a0,a0,a5
    3784:	ffe50513          	addi	a0,a0,-2
    3788:	00008067          	ret
    378c:	fa0688e3          	beqz	a3,373c <strlen+0xc>
    3790:	00074783          	lbu	a5,0(a4)
    3794:	00170713          	addi	a4,a4,1
    3798:	00377693          	andi	a3,a4,3
    379c:	fe0798e3          	bnez	a5,378c <strlen+0x5c>
    37a0:	40a70733          	sub	a4,a4,a0
    37a4:	fff70513          	addi	a0,a4,-1
    37a8:	00008067          	ret
    37ac:	ffd78513          	addi	a0,a5,-3
    37b0:	00008067          	ret
    37b4:	ffc78513          	addi	a0,a5,-4
    37b8:	00008067          	ret
