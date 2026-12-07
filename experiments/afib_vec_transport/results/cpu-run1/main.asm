
C:\Users\Fabia\AppData\Local\Temp\opencode\afib-vec-runs\afib-vec-cpu-6097bf0db2\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <run_pool.constprop.0+0x4b4>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00004397          	auipc	t2,0x4
      38:	eb438393          	addi	t2,t2,-332 # 3ee8 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <total_mmio_w>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <total_mmio_w>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <total_mmio_w>
      54:	80006597          	auipc	a1,0x80006
      58:	d1c58593          	addi	a1,a1,-740 # 80005d70 <__crt0_bss_end>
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
     124:	7a840413          	addi	s0,s0,1960 # 38c8 <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	7a048493          	addi	s1,s1,1952 # 38c8 <__fini_array_end>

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
     148:	d8860613          	addi	a2,a2,-632 # 1ecc <main>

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
     184:	74840413          	addi	s0,s0,1864 # 38c8 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00003497          	auipc	s1,0x3
     18c:	74048493          	addi	s1,s1,1856 # 38c8 <__fini_array_end>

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
     1cc:	01868693          	addi	a3,a3,24 # 80001018 <prof>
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
     210:	03478793          	addi	a5,a5,52 # 80001034 <q_shift>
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
     23c:	05d78793          	addi	a5,a5,93 # 8000105d <w_buf+0x5>
     240:	00f12023          	sw	a5,0(sp)
     244:	800017b7          	lui	a5,0x80001
     248:	05e78793          	addi	a5,a5,94 # 8000105e <w_buf+0x6>
     24c:	00f12223          	sw	a5,4(sp)
     250:	800017b7          	lui	a5,0x80001
     254:	05f78793          	addi	a5,a5,95 # 8000105f <w_buf+0x7>
     258:	00f12423          	sw	a5,8(sp)
     25c:	800017b7          	lui	a5,0x80001
     260:	06078793          	addi	a5,a5,96 # 80001060 <w_buf+0x8>
     264:	00f12623          	sw	a5,12(sp)
     268:	800017b7          	lui	a5,0x80001
     26c:	06178793          	addi	a5,a5,97 # 80001061 <w_buf+0x9>
     270:	00f12823          	sw	a5,16(sp)
     274:	800017b7          	lui	a5,0x80001
     278:	06278793          	addi	a5,a5,98 # 80001062 <w_buf+0xa>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     27c:	80001737          	lui	a4,0x80001
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     280:	00f12a23          	sw	a5,20(sp)
     284:	800017b7          	lui	a5,0x80001
    const int32_t corrected = raw + q_bias[ch];
     288:	04c68693          	addi	a3,a3,76 # 8000104c <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     28c:	04070713          	addi	a4,a4,64 # 80001040 <q_mult>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     290:	06378793          	addi	a5,a5,99 # 80001063 <w_buf+0xb>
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
     2e4:	06478793          	addi	a5,a5,100 # 80001064 <w_buf+0xc>
static __attribute__((noinline)) void conv1d_sw(
     2e8:	03612a23          	sw	s6,52(sp)
     2ec:	03712823          	sw	s7,48(sp)
     2f0:	03a12223          	sw	s10,36(sp)
     2f4:	03b12023          	sw	s11,32(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2f8:	0012db93          	srli	s7,t0,0x1
     2fc:	001edb13          	srli	s6,t4,0x1
     300:	c6488893          	addi	a7,a7,-924 # 80002c64 <buf_skip>
     304:	ff900613          	li	a2,-7
     308:	c6c80813          	addi	a6,a6,-916 # 80004c6c <buf0>
     30c:	05890913          	addi	s2,s2,88 # 80001058 <w_buf>
     310:	05948493          	addi	s1,s1,89 # 80001059 <w_buf+0x1>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     314:	05a40413          	addi	s0,s0,90 # 8000105a <w_buf+0x2>
     318:	05b38393          	addi	t2,t2,91 # 8000105b <w_buf+0x3>
     31c:	05ca8a93          	addi	s5,s5,92 # 8000105c <w_buf+0x4>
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
     4b4:	065e0e13          	addi	t3,t3,101 # 80001065 <w_buf+0xd>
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
     4ec:	066d0d13          	addi	s10,s10,102 # 80001066 <w_buf+0xe>
     4f0:	067e0e13          	addi	t3,t3,103 # 80001067 <w_buf+0xf>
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
     530:	068d0d13          	addi	s10,s10,104 # 80001068 <w_buf+0x10>
     534:	069e0e13          	addi	t3,t3,105 # 80001069 <w_buf+0x11>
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
     574:	06ad0d13          	addi	s10,s10,106 # 8000106a <w_buf+0x12>
     578:	06be0e13          	addi	t3,t3,107 # 8000106b <w_buf+0x13>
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
     5b8:	06cd0d13          	addi	s10,s10,108 # 8000106c <w_buf+0x14>
     5bc:	06de0e13          	addi	t3,t3,109 # 8000106d <w_buf+0x15>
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
     5fc:	06ed0d13          	addi	s10,s10,110 # 8000106e <w_buf+0x16>
     600:	06fe0e13          	addi	t3,t3,111 # 8000106f <w_buf+0x17>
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
     640:	070d0d13          	addi	s10,s10,112 # 80001070 <w_buf+0x18>
     644:	071e0e13          	addi	t3,t3,113 # 80001071 <w_buf+0x19>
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
     684:	072d0d13          	addi	s10,s10,114 # 80001072 <w_buf+0x1a>
     688:	073e0e13          	addi	t3,t3,115 # 80001073 <w_buf+0x1b>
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
     6c8:	074d0d13          	addi	s10,s10,116 # 80001074 <w_buf+0x1c>
     6cc:	075e0e13          	addi	t3,t3,117 # 80001075 <w_buf+0x1d>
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
     710:	c7b50513          	addi	a0,a0,-901 # 80004c7b <buf0+0xf>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     714:	07658593          	addi	a1,a1,118 # 80001076 <w_buf+0x1e>
     718:	07730313          	addi	t1,t1,119 # 80001077 <w_buf+0x1f>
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
     860:	04ce0e13          	addi	t3,t3,76 # 8000104c <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     864:	400008b7          	lui	a7,0x40000
     868:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     86c:	80001837          	lui	a6,0x80001
     870:	04080813          	addi	a6,a6,64 # 80001040 <q_mult>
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
     88c:	03458593          	addi	a1,a1,52 # 80001034 <q_shift>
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
     904:	80001737          	lui	a4,0x80001
static void run_residual(volatile uint32_t *regs, const act_tensor_t *a, const act_tensor_t *b,
     908:	06812623          	sw	s0,108(sp)
     90c:	06912423          	sw	s1,104(sp)
     910:	07212223          	sw	s2,100(sp)
     914:	07312023          	sw	s3,96(sp)
     918:	05412e23          	sw	s4,92(sp)
     91c:	05512c23          	sw	s5,88(sp)
     920:	05612a23          	sw	s6,84(sp)
     924:	05712823          	sw	s7,80(sp)
    prof = (profile_t){0};
     928:	01870713          	addi	a4,a4,24 # 80001018 <prof>
                         act_tensor_t *out, uint32_t len, uint32_t ch) {
    const uint32_t count = len * ch;
     92c:	00161e13          	slli	t3,a2,0x1
    prof = (profile_t){0};
     930:	00072023          	sw	zero,0(a4)
     934:	00072223          	sw	zero,4(a4)
     938:	00072423          	sw	zero,8(a4)
     93c:	00072623          	sw	zero,12(a4)
     940:	00072823          	sw	zero,16(a4)
     944:	00072a23          	sw	zero,20(a4)
     948:	00072c23          	sw	zero,24(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     94c:	b00029f3          	csrr	s3,mcycle
    for (uint32_t i = 0; i < count; ++i) {
     950:	800038b7          	lui	a7,0x80003
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     954:	000102b7          	lui	t0,0x10
     958:	000084b7          	lui	s1,0x8
     95c:	00050313          	mv	t1,a0
     960:	c6488893          	addi	a7,a7,-924 # 80002c64 <buf_skip>
     964:	00058e93          	mv	t4,a1
     968:	00ae0433          	add	s0,t3,a0
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     96c:	3b000fb7          	lui	t6,0x3b000
     970:	45000f37          	lui	t5,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     974:	fff28293          	addi	t0,t0,-1 # ffff <__crt0_copy_data_src_begin+0xc117>
     978:	fff48493          	addi	s1,s1,-1 # 7fff <__crt0_copy_data_src_begin+0x4117>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     97c:	08000393          	li	t2,128
     980:	07f00913          	li	s2,127
    for (uint32_t i = 0; i < count; ++i) {
     984:	080e0463          	beqz	t3,a0c <run_residual.constprop.0+0x10c>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     988:	00088a83          	lb	s5,0(a7)
     98c:	00030a03          	lb	s4,0(t1)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     990:	00008837          	lui	a6,0x8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     994:	41fad793          	srai	a5,s5,0x1f
     998:	41fa5693          	srai	a3,s4,0x1f
     99c:	010adb93          	srli	s7,s5,0x10
     9a0:	010a5b13          	srli	s6,s4,0x10
     9a4:	01079793          	slli	a5,a5,0x10
     9a8:	01069693          	slli	a3,a3,0x10
     9ac:	00fbe7b3          	or	a5,s7,a5
     9b0:	010a9a93          	slli	s5,s5,0x10
     9b4:	00db66b3          	or	a3,s6,a3
     9b8:	010a1a13          	slli	s4,s4,0x10
     9bc:	034f3a33          	mulhu	s4,t5,s4
     9c0:	02ff87b3          	mul	a5,t6,a5
     9c4:	035fbab3          	mulhu	s5,t6,s5
     9c8:	02df06b3          	mul	a3,t5,a3
     9cc:	015787b3          	add	a5,a5,s5
     9d0:	014686b3          	add	a3,a3,s4
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     9d4:	00d787b3          	add	a5,a5,a3
     9d8:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     9dc:	4107d693          	srai	a3,a5,0x10
     9e0:	0057fa33          	and	s4,a5,t0
     9e4:	0007c463          	bltz	a5,9ec <run_residual.constprop.0+0xec>
     9e8:	00048813          	mv	a6,s1
     9ec:	01483833          	sltu	a6,a6,s4
     9f0:	00d80833          	add	a6,a6,a3
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     9f4:	36780263          	beq	a6,t2,d58 <run_residual.constprop.0+0x458>
     9f8:	010e8023          	sb	a6,0(t4)
    for (uint32_t i = 0; i < count; ++i) {
     9fc:	00130313          	addi	t1,t1,1
     a00:	00188893          	addi	a7,a7,1
     a04:	001e8e93          	addi	t4,t4,1
     a08:	f88310e3          	bne	t1,s0,988 <run_residual.constprop.0+0x88>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a0c:	b00023f3          	csrr	t2,mcycle
    residual_add_hw(regs, a, b, out, count);
#else
    residual_add(a->bytes, b->bytes, out->bytes, count);
#endif
    const uint32_t total = cycle() - t0;
    const profile_t chosen = prof;
     a10:	00072f03          	lw	t5,0(a4)
     a14:	00472e83          	lw	t4,4(a4)
     a18:	00872303          	lw	t1,8(a4)
     a1c:	00c72883          	lw	a7,12(a4)
     a20:	01072803          	lw	a6,16(a4)
     a24:	01472683          	lw	a3,20(a4)
     a28:	01872783          	lw	a5,24(a4)
     a2c:	01e12423          	sw	t5,8(sp)
     a30:	01d12623          	sw	t4,12(sp)
     a34:	00612823          	sw	t1,16(sp)
     a38:	01112a23          	sw	a7,20(sp)
     a3c:	01012c23          	sw	a6,24(sp)
     a40:	00d12e23          	sw	a3,28(sp)
     a44:	02f12023          	sw	a5,32(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a48:	b0002973          	csrr	s2,mcycle
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
     a4c:	80000fb7          	lui	t6,0x80000
     a50:	80000f37          	lui	t5,0x80000
    uint32_t hash = UINT32_C(2166136261);
     a54:	811ca2b7          	lui	t0,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     a58:	01000837          	lui	a6,0x1000
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
     a5c:	004fa483          	lw	s1,4(t6) # 80000004 <total_mmio_r>
     a60:	000f2403          	lw	s0,0(t5) # 80000000 <total_mmio_w>
    for (uint32_t i = 0; i < count; ++i)
     a64:	01c58a33          	add	s4,a1,t3
     a68:	00058793          	mv	a5,a1
    uint32_t hash = UINT32_C(2166136261);
     a6c:	dc528293          	addi	t0,t0,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     a70:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
     a74:	300e0e63          	beqz	t3,d90 <run_residual.constprop.0+0x490>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     a78:	0007c683          	lbu	a3,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     a7c:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     a80:	0056c6b3          	xor	a3,a3,t0
     a84:	030682b3          	mul	t0,a3,a6
    for (uint32_t i = 0; i < count; ++i)
     a88:	ff4798e3          	bne	a5,s4,a78 <run_residual.constprop.0+0x178>
    prof = (profile_t){0};
     a8c:	80003bb7          	lui	s7,0x80003
     a90:	80002337          	lui	t1,0x80002
     a94:	00072023          	sw	zero,0(a4)
     a98:	00072223          	sw	zero,4(a4)
     a9c:	00072423          	sw	zero,8(a4)
     aa0:	00072623          	sw	zero,12(a4)
     aa4:	00072823          	sw	zero,16(a4)
     aa8:	00072a23          	sw	zero,20(a4)
     aac:	00072c23          	sw	zero,24(a4)
    const uint32_t full_words = count >> 2;
     ab0:	002e5b13          	srli	s6,t3,0x2
    for (uint32_t w = 0; w < full_words; ++w) {
     ab4:	c64b8b93          	addi	s7,s7,-924 # 80002c64 <buf_skip>
     ab8:	c6030313          	addi	t1,t1,-928 # 80001c60 <buf_verify>
     abc:	0c0b0a63          	beqz	s6,b90 <run_residual.constprop.0+0x290>
     ac0:	800038b7          	lui	a7,0x80003
     ac4:	80002837          	lui	a6,0x80002
     ac8:	002b1b13          	slli	s6,s6,0x2
     acc:	c6488b93          	addi	s7,a7,-924 # 80002c64 <buf_skip>
     ad0:	c6080313          	addi	t1,a6,-928 # 80001c60 <buf_verify>
     ad4:	05812623          	sw	s8,76(sp)
     ad8:	05912423          	sw	s9,72(sp)
     adc:	05a12223          	sw	s10,68(sp)
     ae0:	00050693          	mv	a3,a0
     ae4:	c6488893          	addi	a7,a7,-924
     ae8:	c6080813          	addi	a6,a6,-928
     aec:	01650ab3          	add	s5,a0,s6
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     af0:	f0000eb7          	lui	t4,0xf0000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     af4:	b0002c73          	csrr	s8,mcycle
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     af8:	01472783          	lw	a5,20(a4)
     afc:	0006ad03          	lw	s10,0(a3)
     b00:	000f2c83          	lw	s9,0(t5)
        PROF_WRITE(regs[REG_VEC_B], b->words[w]);
     b04:	00278793          	addi	a5,a5,2
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     b08:	11aea023          	sw	s10,256(t4) # f0000100 <__crt0_stack_top+0x6fff0100>
        PROF_WRITE(regs[REG_VEC_B], b->words[w]);
     b0c:	00f72a23          	sw	a5,20(a4)
     b10:	0008a783          	lw	a5,0(a7)
     b14:	002c8c93          	addi	s9,s9,2
     b18:	019f2023          	sw	s9,0(t5)
     b1c:	10fea223          	sw	a5,260(t4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b20:	b00027f3          	csrr	a5,mcycle
        prof.move_in += cycle() - t0;
     b24:	00472c83          	lw	s9,4(a4)
     b28:	019787b3          	add	a5,a5,s9
     b2c:	418787b3          	sub	a5,a5,s8
     b30:	00f72223          	sw	a5,4(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b34:	b0002c73          	csrr	s8,mcycle
        out->words[w] = PROF_READ(regs[REG_VEC_B]);
     b38:	004fac83          	lw	s9,4(t6)
     b3c:	01072783          	lw	a5,16(a4)
     b40:	001c8c93          	addi	s9,s9,1
     b44:	019fa223          	sw	s9,4(t6)
     b48:	104eac83          	lw	s9,260(t4)
     b4c:	00178793          	addi	a5,a5,1
     b50:	00f72823          	sw	a5,16(a4)
     b54:	01982023          	sw	s9,0(a6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b58:	b00027f3          	csrr	a5,mcycle
        prof.move_out_wait += cycle() - t0;
     b5c:	00872c83          	lw	s9,8(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     b60:	00468693          	addi	a3,a3,4
     b64:	00488893          	addi	a7,a7,4
        prof.move_out_wait += cycle() - t0;
     b68:	019787b3          	add	a5,a5,s9
     b6c:	418787b3          	sub	a5,a5,s8
     b70:	00f72423          	sw	a5,8(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     b74:	00480813          	addi	a6,a6,4
     b78:	f7569ee3          	bne	a3,s5,af4 <run_residual.constprop.0+0x1f4>
    const uint32_t rem = count & 3U;
     b7c:	003e7793          	andi	a5,t3,3
    if (rem) {
     b80:	1e078863          	beqz	a5,d70 <run_residual.constprop.0+0x470>
     b84:	04c12c03          	lw	s8,76(sp)
     b88:	04812c83          	lw	s9,72(sp)
     b8c:	04412d03          	lw	s10,68(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b90:	b0002873          	csrr	a6,mcycle
        PROF_WRITE(regs[REG_VEC_A], a->words[full_words]);
     b94:	01650533          	add	a0,a0,s6
     b98:	00052783          	lw	a5,0(a0)
     b9c:	f0000537          	lui	a0,0xf0000
     ba0:	000f2683          	lw	a3,0(t5)
     ba4:	10f52023          	sw	a5,256(a0) # f0000100 <__crt0_stack_top+0x6fff0100>
     ba8:	01472783          	lw	a5,20(a4)
        PROF_WRITE(regs[REG_VEC_B], b->words[full_words]);
     bac:	016b8bb3          	add	s7,s7,s6
     bb0:	000ba883          	lw	a7,0(s7)
     bb4:	00268693          	addi	a3,a3,2
     bb8:	00278793          	addi	a5,a5,2
     bbc:	00df2023          	sw	a3,0(t5)
     bc0:	00f72a23          	sw	a5,20(a4)
     bc4:	11152223          	sw	a7,260(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     bc8:	b00027f3          	csrr	a5,mcycle
        prof.move_in += cycle() - t0;
     bcc:	00472683          	lw	a3,4(a4)
     bd0:	00d787b3          	add	a5,a5,a3
     bd4:	410787b3          	sub	a5,a5,a6
     bd8:	00f72223          	sw	a5,4(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     bdc:	b00028f3          	csrr	a7,mcycle
        const uint32_t v = PROF_READ(regs[REG_VEC_B]);
     be0:	004fa803          	lw	a6,4(t6)
     be4:	01072683          	lw	a3,16(a4)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     be8:	ffce7793          	andi	a5,t3,-4
        const uint32_t v = PROF_READ(regs[REG_VEC_B]);
     bec:	00180813          	addi	a6,a6,1
     bf0:	010fa223          	sw	a6,4(t6)
     bf4:	10452503          	lw	a0,260(a0)
     bf8:	00168693          	addi	a3,a3,1
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     bfc:	00f307b3          	add	a5,t1,a5
        const uint32_t v = PROF_READ(regs[REG_VEC_B]);
     c00:	00d72823          	sw	a3,16(a4)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     c04:	00a78023          	sb	a0,0(a5)
        for (uint32_t k = 0; k < rem; ++k)
     c08:	002e7e13          	andi	t3,t3,2
     c0c:	000e0663          	beqz	t3,c18 <run_residual.constprop.0+0x318>
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     c10:	00855513          	srli	a0,a0,0x8
     c14:	00a780a3          	sb	a0,1(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c18:	b00026f3          	csrr	a3,mcycle
        prof.move_out_wait += cycle() - t0;
     c1c:	00872783          	lw	a5,8(a4)
    verify_mmio_r += total_mmio_r - mmio_r0;
     c20:	004fa803          	lw	a6,4(t6)
    verify_mmio_w += total_mmio_w - mmio_w0;
     c24:	000f2503          	lw	a0,0(t5)
        prof.move_out_wait += cycle() - t0;
     c28:	411787b3          	sub	a5,a5,a7
     c2c:	00d787b3          	add	a5,a5,a3
     c30:	00f72423          	sw	a5,8(a4)
    uint32_t errors = 0;
     c34:	00000e13          	li	t3,0
        errors += a[i] != b[i];
     c38:	00058783          	lb	a5,0(a1)
     c3c:	00030703          	lb	a4,0(t1)
    for (uint32_t i = 0; i < count; ++i)
     c40:	00158593          	addi	a1,a1,1
     c44:	00130313          	addi	t1,t1,1
        errors += a[i] != b[i];
     c48:	40e787b3          	sub	a5,a5,a4
     c4c:	00f037b3          	snez	a5,a5
     c50:	00fe0e33          	add	t3,t3,a5
    for (uint32_t i = 0; i < count; ++i)
     c54:	ff4592e3          	bne	a1,s4,c38 <run_residual.constprop.0+0x338>
    verify_mmio_r += total_mmio_r - mmio_r0;
     c58:	80c1a703          	lw	a4,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
     c5c:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_mmio_w>
    verify_mmio_r += total_mmio_r - mmio_r0;
     c60:	40970733          	sub	a4,a4,s1
    verify_mmio_w += total_mmio_w - mmio_w0;
     c64:	408787b3          	sub	a5,a5,s0
    verify_mmio_r += total_mmio_r - mmio_r0;
     c68:	01070733          	add	a4,a4,a6
    verify_mmio_w += total_mmio_w - mmio_w0;
     c6c:	00a787b3          	add	a5,a5,a0
    verify_mmio_r += total_mmio_r - mmio_r0;
     c70:	80e1a623          	sw	a4,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
     c74:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_mmio_w>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c78:	b00025f3          	csrr	a1,mcycle
    verify_cycles += cycle() - t0;
     c7c:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     c80:	8141a703          	lw	a4,-2028(gp) # 80000014 <metric_count>
    verify_cycles += cycle() - t0;
     c84:	412787b3          	sub	a5,a5,s2
     c88:	00b787b3          	add	a5,a5,a1
     c8c:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     c90:	03f00793          	li	a5,63
     c94:	00812303          	lw	t1,8(sp)
     c98:	00c12883          	lw	a7,12(sp)
     c9c:	01012803          	lw	a6,16(sp)
     ca0:	01412483          	lw	s1,20(sp)
     ca4:	01812403          	lw	s0,24(sp)
     ca8:	01c12f83          	lw	t6,28(sp)
     cac:	02012f03          	lw	t5,32(sp)
     cb0:	08e7e063          	bltu	a5,a4,d30 <run_residual.constprop.0+0x430>
    m->kind = kind;
     cb4:	800006b7          	lui	a3,0x80000
     cb8:	01868693          	addi	a3,a3,24 # 80000018 <metrics>
     cbc:	00671e93          	slli	t4,a4,0x6
     cc0:	01d687b3          	add	a5,a3,t4
    m->len = len;
     cc4:	02c7a223          	sw	a2,36(a5)
    m->ch = ch;
     cc8:	00200613          	li	a2,2
     ccc:	02c7a423          	sw	a2,40(a5)
    const uint32_t total = cycle() - t0;
     cd0:	413383b3          	sub	t2,t2,s3
    m->stride = stride;
     cd4:	00100613          	li	a2,1
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     cd8:	011305b3          	add	a1,t1,a7
    m->kind = kind;
     cdc:	00400913          	li	s2,4
    m->stride = stride;
     ce0:	02c7a623          	sw	a2,44(a5)
    m->kind = kind;
     ce4:	0127ae23          	sw	s2,28(a5)
    m->index = metric_count;
     ce8:	02e7a023          	sw	a4,32(a5)
    m->total = total;
     cec:	0277a823          	sw	t2,48(a5)
    m->hash = hash;
     cf0:	0257ac23          	sw	t0,56(a5)
    m->errors = errors;
     cf4:	03c7ae23          	sw	t3,60(a5)
    m->p = chosen;
     cf8:	0067a023          	sw	t1,0(a5)
     cfc:	0117a223          	sw	a7,4(a5)
     d00:	0107a423          	sw	a6,8(a5)
     d04:	0097a623          	sw	s1,12(a5)
     d08:	0087a823          	sw	s0,16(a5)
     d0c:	01f7aa23          	sw	t6,20(a5)
     d10:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     d14:	010587b3          	add	a5,a1,a6
    m->other = total > accounted ? total - accounted : 0U;
     d18:	00000613          	li	a2,0
     d1c:	0677e663          	bltu	a5,t2,d88 <run_residual.constprop.0+0x488>
     d20:	01d686b3          	add	a3,a3,t4
    ++metric_count;
     d24:	00170713          	addi	a4,a4,1
    m->other = total > accounted ? total - accounted : 0U;
     d28:	02c6aa23          	sw	a2,52(a3)
    ++metric_count;
     d2c:	80e1aa23          	sw	a4,-2028(gp) # 80000014 <metric_count>
    residual_add_hw(regs, a, b, &buf_verify, count);
#endif
    const uint32_t errors = bytes_diff(out->bytes, buf_verify.bytes, count);
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_ADD, len, ch, 1U, total, h, errors, chosen);
}
     d30:	06c12403          	lw	s0,108(sp)
     d34:	06812483          	lw	s1,104(sp)
     d38:	06412903          	lw	s2,100(sp)
     d3c:	06012983          	lw	s3,96(sp)
     d40:	05c12a03          	lw	s4,92(sp)
     d44:	05812a83          	lw	s5,88(sp)
     d48:	05412b03          	lw	s6,84(sp)
     d4c:	05012b83          	lw	s7,80(sp)
     d50:	07010113          	addi	sp,sp,112
     d54:	00008067          	ret
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     d58:	012e8023          	sb	s2,0(t4)
    for (uint32_t i = 0; i < count; ++i) {
     d5c:	00130313          	addi	t1,t1,1
     d60:	00188893          	addi	a7,a7,1
     d64:	001e8e93          	addi	t4,t4,1
     d68:	c26410e3          	bne	s0,t1,988 <run_residual.constprop.0+0x88>
     d6c:	ca1ff06f          	j	a0c <run_residual.constprop.0+0x10c>
    verify_mmio_r += total_mmio_r - mmio_r0;
     d70:	004fa803          	lw	a6,4(t6)
    verify_mmio_w += total_mmio_w - mmio_w0;
     d74:	000f2503          	lw	a0,0(t5)
     d78:	04c12c03          	lw	s8,76(sp)
     d7c:	04812c83          	lw	s9,72(sp)
     d80:	04412d03          	lw	s10,68(sp)
     d84:	eb1ff06f          	j	c34 <run_residual.constprop.0+0x334>
    m->other = total > accounted ? total - accounted : 0U;
     d88:	40f38633          	sub	a2,t2,a5
     d8c:	f95ff06f          	j	d20 <run_residual.constprop.0+0x420>
    prof = (profile_t){0};
     d90:	00072023          	sw	zero,0(a4)
     d94:	00072223          	sw	zero,4(a4)
     d98:	00072423          	sw	zero,8(a4)
     d9c:	00072623          	sw	zero,12(a4)
     da0:	00072823          	sw	zero,16(a4)
     da4:	00072a23          	sw	zero,20(a4)
     da8:	00072c23          	sw	zero,24(a4)
     dac:	00040513          	mv	a0,s0
     db0:	00048813          	mv	a6,s1
     db4:	ea5ff06f          	j	c58 <run_residual.constprop.0+0x358>

00000db8 <run_preact.constprop.0>:
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     db8:	f8010113          	addi	sp,sp,-128
    prof = (profile_t){0};
     dbc:	800017b7          	lui	a5,0x80001
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     dc0:	07712023          	sw	s7,96(sp)
     dc4:	05b12823          	sw	s11,80(sp)
     dc8:	06812e23          	sw	s0,124(sp)
     dcc:	06912c23          	sw	s1,120(sp)
     dd0:	07212a23          	sw	s2,116(sp)
     dd4:	07312823          	sw	s3,112(sp)
     dd8:	07412623          	sw	s4,108(sp)
     ddc:	07512423          	sw	s5,104(sp)
     de0:	05812e23          	sw	s8,92(sp)
     de4:	05912c23          	sw	s9,88(sp)
     de8:	05a12a23          	sw	s10,84(sp)
    prof = (profile_t){0};
     dec:	01878793          	addi	a5,a5,24 # 80001018 <prof>
static void run_preact(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     df0:	00050b93          	mv	s7,a0
     df4:	00060d93          	mv	s11,a2
    prof = (profile_t){0};
     df8:	0007a023          	sw	zero,0(a5)
     dfc:	0007a223          	sw	zero,4(a5)
     e00:	0007a423          	sw	zero,8(a5)
     e04:	0007a623          	sw	zero,12(a5)
     e08:	0007a823          	sw	zero,16(a5)
     e0c:	0007aa23          	sw	zero,20(a5)
     e10:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     e14:	b0002773          	csrr	a4,mcycle
    for (uint32_t pos = 0; pos < len; ++pos) {
     e18:	50060a63          	beqz	a2,132c <run_preact.constprop.0+0x574>
    const uint32_t shift = q_shift[ch];
     e1c:	80001c37          	lui	s8,0x80001
     e20:	034c0c13          	addi	s8,s8,52 # 80001034 <q_shift>
     e24:	000c2403          	lw	s0,0(s8)
     e28:	004c2503          	lw	a0,4(s8)
    const int32_t corrected = raw + q_bias[ch];
     e2c:	80001d37          	lui	s10,0x80001
    const int64_t product = (int64_t)corrected * q_mult[ch];
     e30:	80001cb7          	lui	s9,0x80001
    const int32_t corrected = raw + q_bias[ch];
     e34:	04cd0d13          	addi	s10,s10,76 # 8000104c <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     e38:	040c8c93          	addi	s9,s9,64 # 80001040 <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     e3c:	00100693          	li	a3,1
     e40:	008693b3          	sll	t2,a3,s0
     e44:	07612223          	sw	s6,100(sp)
     e48:	00a696b3          	sll	a3,a3,a0
    const int32_t corrected = raw + q_bias[ch];
     e4c:	000d2b03          	lw	s6,0(s10)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     e50:	000caf83          	lw	t6,0(s9)
    const int32_t corrected = raw + q_bias[ch];
     e54:	004d2a83          	lw	s5,4(s10)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     e58:	004caf03          	lw	t5,4(s9)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     e5c:	fff38393          	addi	t2,t2,-1
     e60:	fff68293          	addi	t0,a3,-1
     e64:	00161e13          	slli	t3,a2,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     e68:	0013da13          	srli	s4,t2,0x1
     e6c:	0012d993          	srli	s3,t0,0x1
     e70:	000b8813          	mv	a6,s7
     e74:	00058893          	mv	a7,a1
     e78:	01cb8933          	add	s2,s7,t3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     e7c:	40000eb7          	lui	t4,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     e80:	07f00493          	li	s1,127
     e84:	01712423          	sw	s7,8(sp)
     e88:	00b12623          	sw	a1,12(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     e8c:	00080583          	lb	a1,0(a6)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     e90:	00000b93          	li	s7,0
     e94:	00000313          	li	t1,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     e98:	00459593          	slli	a1,a1,0x4
    const int32_t corrected = raw + q_bias[ch];
     e9c:	016585b3          	add	a1,a1,s6
    const int64_t product = (int64_t)corrected * q_mult[ch];
     ea0:	03f58633          	mul	a2,a1,t6
     ea4:	03f595b3          	mulh	a1,a1,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     ea8:	01d606b3          	add	a3,a2,t4
     eac:	00c6b633          	sltu	a2,a3,a2
     eb0:	01f6d693          	srli	a3,a3,0x1f
     eb4:	00b60633          	add	a2,a2,a1
     eb8:	00161613          	slli	a2,a2,0x1
     ebc:	00d666b3          	or	a3,a2,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     ec0:	01f6d613          	srli	a2,a3,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     ec4:	00d3f5b3          	and	a1,t2,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     ec8:	01460633          	add	a2,a2,s4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     ecc:	00b63633          	sltu	a2,a2,a1
     ed0:	4086d6b3          	sra	a3,a3,s0
     ed4:	00d60633          	add	a2,a2,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     ed8:	00064a63          	bltz	a2,eec <run_preact.constprop.0+0x134>
     edc:	07f00b93          	li	s7,127
     ee0:	00c4c663          	blt	s1,a2,eec <run_preact.constprop.0+0x134>
     ee4:	01861b93          	slli	s7,a2,0x18
     ee8:	418bdb93          	srai	s7,s7,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     eec:	01788023          	sb	s7,0(a7)
     ef0:	00180583          	lb	a1,1(a6)
    for (uint32_t pos = 0; pos < len; ++pos) {
     ef4:	00280813          	addi	a6,a6,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     ef8:	00459593          	slli	a1,a1,0x4
    const int32_t corrected = raw + q_bias[ch];
     efc:	015585b3          	add	a1,a1,s5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     f00:	03e58633          	mul	a2,a1,t5
     f04:	03e595b3          	mulh	a1,a1,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     f08:	01d606b3          	add	a3,a2,t4
     f0c:	00c6b633          	sltu	a2,a3,a2
     f10:	01f6d693          	srli	a3,a3,0x1f
     f14:	00b60633          	add	a2,a2,a1
     f18:	00161613          	slli	a2,a2,0x1
     f1c:	00d666b3          	or	a3,a2,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     f20:	01f6d613          	srli	a2,a3,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     f24:	00d2f5b3          	and	a1,t0,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     f28:	01360633          	add	a2,a2,s3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     f2c:	00b63633          	sltu	a2,a2,a1
     f30:	40a6d6b3          	sra	a3,a3,a0
     f34:	00d60633          	add	a2,a2,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     f38:	00064a63          	bltz	a2,f4c <run_preact.constprop.0+0x194>
     f3c:	07f00313          	li	t1,127
     f40:	00c4c663          	blt	s1,a2,f4c <run_preact.constprop.0+0x194>
     f44:	01861313          	slli	t1,a2,0x18
     f48:	41835313          	srai	t1,t1,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     f4c:	006880a3          	sb	t1,1(a7)
    for (uint32_t pos = 0; pos < len; ++pos) {
     f50:	00288893          	addi	a7,a7,2
     f54:	f3281ce3          	bne	a6,s2,e8c <run_preact.constprop.0+0xd4>
     f58:	00812b83          	lw	s7,8(sp)
     f5c:	00c12583          	lw	a1,12(sp)
     f60:	06412b03          	lw	s6,100(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f64:	b0002373          	csrr	t1,mcycle
    const profile_t chosen = prof;
     f68:	0007af03          	lw	t5,0(a5)
     f6c:	0047ae83          	lw	t4,4(a5)
     f70:	0087a883          	lw	a7,8(a5)
     f74:	00c7a803          	lw	a6,12(a5)
     f78:	0107a503          	lw	a0,16(a5)
     f7c:	0147a603          	lw	a2,20(a5)
     f80:	0187a683          	lw	a3,24(a5)
     f84:	01e12c23          	sw	t5,24(sp)
     f88:	01d12e23          	sw	t4,28(sp)
     f8c:	03112023          	sw	a7,32(sp)
     f90:	03012223          	sw	a6,36(sp)
     f94:	02a12423          	sw	a0,40(sp)
     f98:	02c12623          	sw	a2,44(sp)
     f9c:	02d12823          	sw	a3,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     fa0:	b0002ff3          	csrr	t6,mcycle
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
     fa4:	800008b7          	lui	a7,0x80000
     fa8:	80000837          	lui	a6,0x80000
    uint32_t hash = UINT32_C(2166136261);
     fac:	811ca6b7          	lui	a3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     fb0:	010002b7          	lui	t0,0x1000
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
     fb4:	0048ae83          	lw	t4,4(a7) # 80000004 <total_mmio_r>
     fb8:	00082f03          	lw	t5,0(a6) # 80000000 <total_mmio_w>
    const uint32_t h = fnv1a(out->bytes, len * ch);
     fbc:	000e0413          	mv	s0,t3
    for (uint32_t i = 0; i < count; ++i)
     fc0:	00058613          	mv	a2,a1
     fc4:	01c583b3          	add	t2,a1,t3
    uint32_t hash = UINT32_C(2166136261);
     fc8:	dc568693          	addi	a3,a3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     fcc:	19328293          	addi	t0,t0,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
     fd0:	000e0c63          	beqz	t3,fe8 <run_preact.constprop.0+0x230>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     fd4:	00064503          	lbu	a0,0(a2)
    for (uint32_t i = 0; i < count; ++i)
     fd8:	00160613          	addi	a2,a2,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     fdc:	00d546b3          	xor	a3,a0,a3
     fe0:	025686b3          	mul	a3,a3,t0
    for (uint32_t i = 0; i < count; ++i)
     fe4:	fe7618e3          	bne	a2,t2,fd4 <run_preact.constprop.0+0x21c>
    prof = (profile_t){0};
     fe8:	0007a023          	sw	zero,0(a5)
     fec:	0007a223          	sw	zero,4(a5)
     ff0:	0007a423          	sw	zero,8(a5)
     ff4:	0007a623          	sw	zero,12(a5)
     ff8:	0007a823          	sw	zero,16(a5)
     ffc:	0007aa23          	sw	zero,20(a5)
    1000:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1004:	b0002973          	csrr	s2,mcycle
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1008:	000d2383          	lw	t2,0(s10)
    100c:	f0000537          	lui	a0,0xf0000
    1010:	00082283          	lw	t0,0(a6)
    1014:	0147a603          	lw	a2,20(a5)
    1018:	40752023          	sw	t2,1024(a0) # f0000400 <__crt0_stack_top+0x6fff0400>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    101c:	000ca503          	lw	a0,0(s9)
    1020:	f00004b7          	lui	s1,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1024:	00328293          	addi	t0,t0,3
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1028:	44a4a023          	sw	a0,1088(s1) # f0000440 <__crt0_stack_top+0x6fff0440>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    102c:	000c2503          	lw	a0,0(s8)
    1030:	00582023          	sw	t0,0(a6)
    1034:	f00003b7          	lui	t2,0xf0000
    1038:	40a00533          	neg	a0,a0
    103c:	48a3a023          	sw	a0,1152(t2) # f0000480 <__crt0_stack_top+0x6fff0480>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1040:	004d2283          	lw	t0,4(s10)
    1044:	f0000537          	lui	a0,0xf0000
    1048:	00082a03          	lw	s4,0(a6)
    104c:	40552223          	sw	t0,1028(a0) # f0000404 <__crt0_stack_top+0x6fff0404>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1050:	004ca503          	lw	a0,4(s9)
    1054:	f00002b7          	lui	t0,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1058:	003a0a13          	addi	s4,s4,3
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    105c:	44a2a223          	sw	a0,1092(t0) # f0000444 <__crt0_stack_top+0x6fff0444>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1060:	004c2983          	lw	s3,4(s8)
    1064:	01482023          	sw	s4,0(a6)
    1068:	f0000537          	lui	a0,0xf0000
    106c:	413009b3          	neg	s3,s3
    1070:	49352223          	sw	s3,1156(a0) # f0000484 <__crt0_stack_top+0x6fff0484>
    PROF_WRITE(regs[REG_QGLOB], UINT32_C(0x007f0000));
    1074:	00082983          	lw	s3,0(a6)
    1078:	00760613          	addi	a2,a2,7
    107c:	00c7aa23          	sw	a2,20(a5)
    1080:	00198993          	addi	s3,s3,1
    1084:	01382023          	sw	s3,0(a6)
    1088:	f0000637          	lui	a2,0xf0000
    108c:	007f0537          	lui	a0,0x7f0
    1090:	4ca62023          	sw	a0,1216(a2) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1094:	b0002673          	csrr	a2,mcycle
    prof.setup += cycle() - setup0;
    1098:	0007a503          	lw	a0,0(a5)
    109c:	800022b7          	lui	t0,0x80002
    10a0:	ffce7993          	andi	s3,t3,-4
    10a4:	00a60633          	add	a2,a2,a0
    10a8:	41260633          	sub	a2,a2,s2
    10ac:	00c7a023          	sw	a2,0(a5)
    const uint32_t full_words = total_bytes >> 2;
    10b0:	002e5613          	srli	a2,t3,0x2
    for (uint32_t w = 0; w < full_words; ++w) {
    10b4:	c6028393          	addi	t2,t0,-928 # 80001c60 <buf_verify>
    10b8:	000b8513          	mv	a0,s7
    10bc:	c6028293          	addi	t0,t0,-928
    10c0:	013b8933          	add	s2,s7,s3
    10c4:	24060e63          	beqz	a2,1320 <run_preact.constprop.0+0x568>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    10c8:	b0002a73          	csrr	s4,mcycle
        PROF_WRITE(regs[REG_VEC_PREACT], in->words[w]);
    10cc:	00082403          	lw	s0,0(a6)
    10d0:	0147a603          	lw	a2,20(a5)
    10d4:	00052a83          	lw	s5,0(a0) # 7f0000 <__neorv32_ram_size+0x7e0000>
    10d8:	00140413          	addi	s0,s0,1
    10dc:	00160613          	addi	a2,a2,1
    10e0:	00882023          	sw	s0,0(a6)
    10e4:	00c7aa23          	sw	a2,20(a5)
    10e8:	1154aa23          	sw	s5,276(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    10ec:	b0002673          	csrr	a2,mcycle
        prof.move_in += cycle() - t0;
    10f0:	0047a403          	lw	s0,4(a5)
    10f4:	00860633          	add	a2,a2,s0
    10f8:	41460633          	sub	a2,a2,s4
    10fc:	00c7a223          	sw	a2,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1100:	b0002a73          	csrr	s4,mcycle
        out->words[w] = PROF_READ(regs[REG_VEC_PREACT]);
    1104:	0048a403          	lw	s0,4(a7)
    1108:	0107a603          	lw	a2,16(a5)
    110c:	00140413          	addi	s0,s0,1
    1110:	0088a223          	sw	s0,4(a7)
    1114:	1144a403          	lw	s0,276(s1)
    1118:	00160613          	addi	a2,a2,1
    111c:	00c7a823          	sw	a2,16(a5)
    1120:	0082a023          	sw	s0,0(t0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1124:	b0002673          	csrr	a2,mcycle
        prof.move_out_wait += cycle() - t0;
    1128:	0087a403          	lw	s0,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    112c:	00450513          	addi	a0,a0,4
    1130:	00428293          	addi	t0,t0,4
        prof.move_out_wait += cycle() - t0;
    1134:	00860633          	add	a2,a2,s0
    1138:	41460633          	sub	a2,a2,s4
    113c:	00c7a423          	sw	a2,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    1140:	f92514e3          	bne	a0,s2,10c8 <run_preact.constprop.0+0x310>
    const uint32_t rem = total_bytes & 3U;
    1144:	003e7613          	andi	a2,t3,3
    if (rem) {
    1148:	08060a63          	beqz	a2,11dc <run_preact.constprop.0+0x424>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    114c:	b00022f3          	csrr	t0,mcycle
        PROF_WRITE(regs[REG_VEC_PREACT], in->words[full_words]);
    1150:	00082503          	lw	a0,0(a6)
    1154:	0147a603          	lw	a2,20(a5)
    1158:	013b89b3          	add	s3,s7,s3
    115c:	0009a483          	lw	s1,0(s3)
    1160:	00150513          	addi	a0,a0,1
    1164:	00160613          	addi	a2,a2,1
    1168:	00a82023          	sw	a0,0(a6)
    116c:	f0000437          	lui	s0,0xf0000
    1170:	00c7aa23          	sw	a2,20(a5)
    1174:	10942a23          	sw	s1,276(s0) # f0000114 <__crt0_stack_top+0x6fff0114>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1178:	b0002673          	csrr	a2,mcycle
        prof.move_in += cycle() - t0;
    117c:	0047a503          	lw	a0,4(a5)
    1180:	00a60633          	add	a2,a2,a0
    1184:	40560633          	sub	a2,a2,t0
    1188:	00c7a223          	sw	a2,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    118c:	b00024f3          	csrr	s1,mcycle
        const uint32_t v = PROF_READ(regs[REG_VEC_PREACT]);
    1190:	0048a283          	lw	t0,4(a7)
    1194:	0107a503          	lw	a0,16(a5)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    1198:	ffce7613          	andi	a2,t3,-4
        const uint32_t v = PROF_READ(regs[REG_VEC_PREACT]);
    119c:	00128293          	addi	t0,t0,1
    11a0:	0058a223          	sw	t0,4(a7)
    11a4:	11442283          	lw	t0,276(s0)
    11a8:	00150513          	addi	a0,a0,1
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    11ac:	00c38633          	add	a2,t2,a2
        const uint32_t v = PROF_READ(regs[REG_VEC_PREACT]);
    11b0:	00a7a823          	sw	a0,16(a5)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    11b4:	00560023          	sb	t0,0(a2)
        for (uint32_t b = 0; b < rem; ++b)
    11b8:	002e7513          	andi	a0,t3,2
    11bc:	00050663          	beqz	a0,11c8 <run_preact.constprop.0+0x410>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    11c0:	0082d293          	srli	t0,t0,0x8
    11c4:	005600a3          	sb	t0,1(a2)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11c8:	b0002573          	csrr	a0,mcycle
        prof.move_out_wait += cycle() - t0;
    11cc:	0087a603          	lw	a2,8(a5)
    11d0:	40960633          	sub	a2,a2,s1
    11d4:	00a60633          	add	a2,a2,a0
    11d8:	00c7a423          	sw	a2,8(a5)
    for (uint32_t i = 0; i < count; ++i)
    11dc:	01c58e33          	add	t3,a1,t3
    uint32_t errors = 0;
    11e0:	00000413          	li	s0,0
        errors += a[i] != b[i];
    11e4:	00058783          	lb	a5,0(a1)
    11e8:	00038603          	lb	a2,0(t2)
    for (uint32_t i = 0; i < count; ++i)
    11ec:	00158593          	addi	a1,a1,1
    11f0:	00138393          	addi	t2,t2,1
        errors += a[i] != b[i];
    11f4:	40c787b3          	sub	a5,a5,a2
    11f8:	00f037b3          	snez	a5,a5
    11fc:	00f40433          	add	s0,s0,a5
    for (uint32_t i = 0; i < count; ++i)
    1200:	febe12e3          	bne	t3,a1,11e4 <run_preact.constprop.0+0x42c>
    verify_mmio_r += total_mmio_r - mmio_r0;
    1204:	80c1a283          	lw	t0,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
    1208:	8081ae03          	lw	t3,-2040(gp) # 80000008 <verify_mmio_w>
    verify_mmio_r += total_mmio_r - mmio_r0;
    120c:	0048a603          	lw	a2,4(a7)
    verify_mmio_w += total_mmio_w - mmio_w0;
    1210:	00082783          	lw	a5,0(a6)
    verify_mmio_r += total_mmio_r - mmio_r0;
    1214:	00560633          	add	a2,a2,t0
    verify_mmio_w += total_mmio_w - mmio_w0;
    1218:	01c787b3          	add	a5,a5,t3
    verify_mmio_r += total_mmio_r - mmio_r0;
    121c:	41d60633          	sub	a2,a2,t4
    verify_mmio_w += total_mmio_w - mmio_w0;
    1220:	41e787b3          	sub	a5,a5,t5
    verify_mmio_r += total_mmio_r - mmio_r0;
    1224:	80c1a623          	sw	a2,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
    1228:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_mmio_w>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    122c:	b0002873          	csrr	a6,mcycle
    verify_cycles += cycle() - t0;
    1230:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1234:	8141a603          	lw	a2,-2028(gp) # 80000014 <metric_count>
    verify_cycles += cycle() - t0;
    1238:	41f787b3          	sub	a5,a5,t6
    123c:	010787b3          	add	a5,a5,a6
    1240:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1244:	03f00793          	li	a5,63
    1248:	01812e03          	lw	t3,24(sp)
    124c:	01c12883          	lw	a7,28(sp)
    1250:	02012803          	lw	a6,32(sp)
    1254:	02412383          	lw	t2,36(sp)
    1258:	02812283          	lw	t0,40(sp)
    125c:	02c12f83          	lw	t6,44(sp)
    1260:	03012f03          	lw	t5,48(sp)
    1264:	08c7e063          	bltu	a5,a2,12e4 <run_preact.constprop.0+0x52c>
    m->kind = kind;
    1268:	800005b7          	lui	a1,0x80000
    126c:	01858593          	addi	a1,a1,24 # 80000018 <metrics>
    1270:	00661e93          	slli	t4,a2,0x6
    1274:	01d587b3          	add	a5,a1,t4
    1278:	00300493          	li	s1,3
    127c:	0097ae23          	sw	s1,28(a5)
    m->ch = ch;
    1280:	00200493          	li	s1,2
    const uint32_t total = cycle() - t0;
    1284:	40e30333          	sub	t1,t1,a4
    m->ch = ch;
    1288:	0297a423          	sw	s1,40(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    128c:	011e0733          	add	a4,t3,a7
    m->stride = stride;
    1290:	00100493          	li	s1,1
    m->index = metric_count;
    1294:	02c7a023          	sw	a2,32(a5)
    m->len = len;
    1298:	03b7a223          	sw	s11,36(a5)
    m->stride = stride;
    129c:	0297a623          	sw	s1,44(a5)
    m->total = total;
    12a0:	0267a823          	sw	t1,48(a5)
    m->hash = hash;
    12a4:	02d7ac23          	sw	a3,56(a5)
    m->errors = errors;
    12a8:	0287ae23          	sw	s0,60(a5)
    m->p = chosen;
    12ac:	01c7a023          	sw	t3,0(a5)
    12b0:	0117a223          	sw	a7,4(a5)
    12b4:	0107a423          	sw	a6,8(a5)
    12b8:	0077a623          	sw	t2,12(a5)
    12bc:	0057a823          	sw	t0,16(a5)
    12c0:	01f7aa23          	sw	t6,20(a5)
    12c4:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    12c8:	010707b3          	add	a5,a4,a6
    m->other = total > accounted ? total - accounted : 0U;
    12cc:	00000713          	li	a4,0
    12d0:	0467e463          	bltu	a5,t1,1318 <run_preact.constprop.0+0x560>
    12d4:	01d585b3          	add	a1,a1,t4
    ++metric_count;
    12d8:	00160613          	addi	a2,a2,1
    m->other = total > accounted ? total - accounted : 0U;
    12dc:	02e5aa23          	sw	a4,52(a1)
    ++metric_count;
    12e0:	80c1aa23          	sw	a2,-2028(gp) # 80000014 <metric_count>
}
    12e4:	07c12403          	lw	s0,124(sp)
    12e8:	07812483          	lw	s1,120(sp)
    12ec:	07412903          	lw	s2,116(sp)
    12f0:	07012983          	lw	s3,112(sp)
    12f4:	06c12a03          	lw	s4,108(sp)
    12f8:	06812a83          	lw	s5,104(sp)
    12fc:	06012b83          	lw	s7,96(sp)
    1300:	05c12c03          	lw	s8,92(sp)
    1304:	05812c83          	lw	s9,88(sp)
    1308:	05412d03          	lw	s10,84(sp)
    130c:	05012d83          	lw	s11,80(sp)
    1310:	08010113          	addi	sp,sp,128
    1314:	00008067          	ret
    m->other = total > accounted ? total - accounted : 0U;
    1318:	40f30733          	sub	a4,t1,a5
    131c:	fb9ff06f          	j	12d4 <run_preact.constprop.0+0x51c>
    if (rem) {
    1320:	00000993          	li	s3,0
    1324:	ee0e00e3          	beqz	t3,1204 <run_preact.constprop.0+0x44c>
    1328:	e25ff06f          	j	114c <run_preact.constprop.0+0x394>
    132c:	80001d37          	lui	s10,0x80001
    1330:	80001cb7          	lui	s9,0x80001
    1334:	80001c37          	lui	s8,0x80001
    1338:	00000e13          	li	t3,0
    133c:	04cd0d13          	addi	s10,s10,76 # 8000104c <q_bias>
    1340:	040c8c93          	addi	s9,s9,64 # 80001040 <q_mult>
    1344:	034c0c13          	addi	s8,s8,52 # 80001034 <q_shift>
    1348:	c1dff06f          	j	f64 <run_preact.constprop.0+0x1ac>

0000134c <run_pool.constprop.0>:
static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
    134c:	f9010113          	addi	sp,sp,-112
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1350:	fff68e93          	addi	t4,a3,-1
    prof = (profile_t){0};
    1354:	800017b7          	lui	a5,0x80001
static void run_pool(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
    1358:	07212223          	sw	s2,100(sp)
    135c:	06812623          	sw	s0,108(sp)
    1360:	06912423          	sw	s1,104(sp)
    1364:	07312023          	sw	s3,96(sp)
    1368:	05412e23          	sw	s4,92(sp)
    136c:	05512c23          	sw	s5,88(sp)
    1370:	05612a23          	sw	s6,84(sp)
    prof = (profile_t){0};
    1374:	01878793          	addi	a5,a5,24 # 80001018 <prof>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1378:	00ce8eb3          	add	t4,t4,a2
    137c:	02ded933          	divu	s2,t4,a3
    prof = (profile_t){0};
    1380:	0007a023          	sw	zero,0(a5)
    1384:	0007a223          	sw	zero,4(a5)
    1388:	0007a423          	sw	zero,8(a5)
    138c:	0007a623          	sw	zero,12(a5)
    1390:	0007a823          	sw	zero,16(a5)
    1394:	0007aa23          	sw	zero,20(a5)
    1398:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    139c:	b00024f3          	csrr	s1,mcycle
    if (is_avg) avgpool_2ch(in->bytes, out->bytes, len_in, stride);
    13a0:	04400813          	li	a6,68
    13a4:	53070863          	beq	a4,a6,18d4 <run_pool.constprop.0+0x588>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    13a8:	04dee063          	bltu	t4,a3,13e8 <run_pool.constprop.0+0x9c>
    13ac:	00169f93          	slli	t6,a3,0x1
    13b0:	00050813          	mv	a6,a0
    13b4:	00058893          	mv	a7,a1
    13b8:	00100313          	li	t1,1
    13bc:	00000e13          	li	t3,0
            int8_t v = in[i0 * 2U + c];
    13c0:	00080f03          	lb	t5,0(a6)
            if (has_next) {
    13c4:	36c36663          	bltu	t1,a2,1730 <run_pool.constprop.0+0x3e4>
            out[pos * 2U + c] = v;
    13c8:	01e88023          	sb	t5,0(a7)
            int8_t v = in[i0 * 2U + c];
    13cc:	00180e83          	lb	t4,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    13d0:	001e0e13          	addi	t3,t3,1
    13d4:	00d30333          	add	t1,t1,a3
            out[pos * 2U + c] = v;
    13d8:	01d880a3          	sb	t4,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    13dc:	01f80833          	add	a6,a6,t6
    13e0:	00288893          	addi	a7,a7,2
    13e4:	fd2e6ee3          	bltu	t3,s2,13c0 <run_pool.constprop.0+0x74>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    13e8:	b0002ff3          	csrr	t6,mcycle
    const profile_t chosen = prof;
    13ec:	0007a283          	lw	t0,0(a5)
    13f0:	0047af03          	lw	t5,4(a5)
    13f4:	0087ae83          	lw	t4,8(a5)
    13f8:	00c7ae03          	lw	t3,12(a5)
    13fc:	0107a303          	lw	t1,16(a5)
    1400:	0147a883          	lw	a7,20(a5)
    1404:	0187a803          	lw	a6,24(a5)
    1408:	00512423          	sw	t0,8(sp)
    140c:	01e12623          	sw	t5,12(sp)
    1410:	01d12823          	sw	t4,16(sp)
    1414:	01c12a23          	sw	t3,20(sp)
    1418:	00612c23          	sw	t1,24(sp)
    141c:	01112e23          	sw	a7,28(sp)
    1420:	03012023          	sw	a6,32(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1424:	b00022f3          	csrr	t0,mcycle
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    1428:	80000f37          	lui	t5,0x80000
    142c:	80000e37          	lui	t3,0x80000
    const uint32_t h = fnv1a(out->bytes, len_out * 2U);
    1430:	00191313          	slli	t1,s2,0x1
    uint32_t hash = UINT32_C(2166136261);
    1434:	811caeb7          	lui	t4,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1438:	010009b7          	lui	s3,0x1000
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    143c:	004f2403          	lw	s0,4(t5) # 80000004 <total_mmio_r>
    1440:	000e2383          	lw	t2,0(t3) # 80000000 <total_mmio_w>
    for (uint32_t i = 0; i < count; ++i)
    1444:	00058813          	mv	a6,a1
    1448:	00b30a33          	add	s4,t1,a1
    uint32_t hash = UINT32_C(2166136261);
    144c:	dc5e8e93          	addi	t4,t4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1450:	19398993          	addi	s3,s3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
    1454:	00030c63          	beqz	t1,146c <run_pool.constprop.0+0x120>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1458:	00084883          	lbu	a7,0(a6)
    for (uint32_t i = 0; i < count; ++i)
    145c:	00180813          	addi	a6,a6,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1460:	01d8c8b3          	xor	a7,a7,t4
    1464:	03388eb3          	mul	t4,a7,s3
    for (uint32_t i = 0; i < count; ++i)
    1468:	ff0a18e3          	bne	s4,a6,1458 <run_pool.constprop.0+0x10c>
    prof = (profile_t){0};
    146c:	0007a023          	sw	zero,0(a5)
    1470:	0007a223          	sw	zero,4(a5)
    1474:	0007a423          	sw	zero,8(a5)
    1478:	0007a623          	sw	zero,12(a5)
    147c:	0007a823          	sw	zero,16(a5)
    1480:	0007aa23          	sw	zero,20(a5)
    1484:	0007ac23          	sw	zero,24(a5)
    if (stride == 2U) {
    1488:	00200813          	li	a6,2
    148c:	31068063          	beq	a3,a6,178c <run_pool.constprop.0+0x440>
    1490:	05712823          	sw	s7,80(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1494:	b0002973          	csrr	s2,mcycle
        PROF_WRITE(regs[REG_VEC_PCFG], 0U);
    1498:	000e2883          	lw	a7,0(t3)
    149c:	0147a803          	lw	a6,20(a5)
    14a0:	f0000a37          	lui	s4,0xf0000
    14a4:	00188893          	addi	a7,a7,1
    14a8:	00180813          	addi	a6,a6,1
    14ac:	011e2023          	sw	a7,0(t3)
    14b0:	0107aa23          	sw	a6,20(a5)
    14b4:	100a2423          	sw	zero,264(s4) # f0000108 <__crt0_stack_top+0x6fff0108>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    14b8:	b0002873          	csrr	a6,mcycle
        prof.setup += cycle() - setup0;
    14bc:	0007a883          	lw	a7,0(a5)
    14c0:	01180833          	add	a6,a6,a7
    14c4:	41280833          	sub	a6,a6,s2
    14c8:	0107a023          	sw	a6,0(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    14cc:	b00029f3          	csrr	s3,mcycle
        PROF_WRITE(regs[REG_VEC_PMAX], in->words[0]);
    14d0:	000e2883          	lw	a7,0(t3)
    14d4:	0147a803          	lw	a6,20(a5)
    14d8:	00052903          	lw	s2,0(a0)
    14dc:	00188893          	addi	a7,a7,1
    14e0:	00180813          	addi	a6,a6,1
    14e4:	011e2023          	sw	a7,0(t3)
    14e8:	0107aa23          	sw	a6,20(a5)
    14ec:	112a2623          	sw	s2,268(s4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    14f0:	b0002873          	csrr	a6,mcycle
        prof.move_in += cycle() - t0;
    14f4:	0047aa83          	lw	s5,4(a5)
    14f8:	800028b7          	lui	a7,0x80002
            out->words[k - 1U] = PROF_READ(regs[reg_out]);
    14fc:	00271913          	slli	s2,a4,0x2
        prof.move_in += cycle() - t0;
    1500:	01580833          	add	a6,a6,s5
    1504:	41380833          	sub	a6,a6,s3
    1508:	0107a223          	sw	a6,4(a5)
        const uint32_t pairs_w = len_in >> 1;
    150c:	00165a93          	srli	s5,a2,0x1
            out->words[k - 1U] = PROF_READ(regs[reg_out]);
    1510:	012a0a33          	add	s4,s4,s2
    1514:	c6088b93          	addi	s7,a7,-928 # 80001c60 <buf_verify>
    1518:	00450993          	addi	s3,a0,4
    151c:	c6088893          	addi	a7,a7,-928
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    1520:	00100913          	li	s2,1
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[k]);
    1524:	f0000b37          	lui	s6,0xf0000
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    1528:	0a0a8063          	beqz	s5,15c8 <run_pool.constprop.0+0x27c>
    152c:	05812623          	sw	s8,76(sp)
    1530:	05912423          	sw	s9,72(sp)
    1534:	05a12223          	sw	s10,68(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1538:	b0002c73          	csrr	s8,mcycle
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[k]);
    153c:	000e2c83          	lw	s9,0(t3)
    1540:	0147a803          	lw	a6,20(a5)
    1544:	0009ad03          	lw	s10,0(s3)
    1548:	001c8c93          	addi	s9,s9,1
    154c:	00180813          	addi	a6,a6,1
    1550:	019e2023          	sw	s9,0(t3)
    1554:	0107aa23          	sw	a6,20(a5)
    1558:	11ab2623          	sw	s10,268(s6) # f000010c <__crt0_stack_top+0x6fff010c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    155c:	b0002873          	csrr	a6,mcycle
            prof.move_in += cycle() - t0;
    1560:	0047ac83          	lw	s9,4(a5)
    1564:	01980833          	add	a6,a6,s9
    1568:	41880833          	sub	a6,a6,s8
    156c:	0107a223          	sw	a6,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1570:	b0002c73          	csrr	s8,mcycle
            out->words[k - 1U] = PROF_READ(regs[reg_out]);
    1574:	004f2c83          	lw	s9,4(t5)
    1578:	0107a803          	lw	a6,16(a5)
    157c:	000a2d03          	lw	s10,0(s4)
    1580:	001c8c93          	addi	s9,s9,1
    1584:	00180813          	addi	a6,a6,1
    1588:	019f2223          	sw	s9,4(t5)
    158c:	0107a823          	sw	a6,16(a5)
    1590:	01a8a023          	sw	s10,0(a7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1594:	b0002873          	csrr	a6,mcycle
            prof.move_out_wait += cycle() - t0;
    1598:	0087ad03          	lw	s10,8(a5)
    159c:	00090c93          	mv	s9,s2
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    15a0:	00498993          	addi	s3,s3,4
            prof.move_out_wait += cycle() - t0;
    15a4:	01a80833          	add	a6,a6,s10
    15a8:	41880833          	sub	a6,a6,s8
    15ac:	0107a423          	sw	a6,8(a5)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
    15b0:	00190913          	addi	s2,s2,1
    15b4:	00488893          	addi	a7,a7,4
    15b8:	f95c90e3          	bne	s9,s5,1538 <run_pool.constprop.0+0x1ec>
    15bc:	04c12c03          	lw	s8,76(sp)
    15c0:	04812c83          	lw	s9,72(sp)
    15c4:	04412d03          	lw	s10,68(sp)
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    15c8:	fff60813          	addi	a6,a2,-1
    15cc:	00181813          	slli	a6,a6,0x1
    15d0:	010507b3          	add	a5,a0,a6
    15d4:	00078883          	lb	a7,0(a5)
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    15d8:	00161793          	slli	a5,a2,0x1
    15dc:	fff78793          	addi	a5,a5,-1
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    15e0:	010b8833          	add	a6,s7,a6
    15e4:	01180023          	sb	a7,0(a6)
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    15e8:	00f50533          	add	a0,a0,a5
    15ec:	00050503          	lb	a0,0(a0)
    15f0:	00fb87b3          	add	a5,s7,a5
    15f4:	05012b83          	lw	s7,80(sp)
    15f8:	00a78023          	sb	a0,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    15fc:	02030a63          	beqz	t1,1630 <run_pool.constprop.0+0x2e4>
    1600:	80002537          	lui	a0,0x80002
    1604:	006588b3          	add	a7,a1,t1
    1608:	c6050513          	addi	a0,a0,-928 # 80001c60 <buf_verify>
    uint32_t errors = 0;
    160c:	00000313          	li	t1,0
        errors += a[i] != b[i];
    1610:	00058783          	lb	a5,0(a1)
    1614:	00050803          	lb	a6,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    1618:	00158593          	addi	a1,a1,1
    161c:	00150513          	addi	a0,a0,1
        errors += a[i] != b[i];
    1620:	410787b3          	sub	a5,a5,a6
    1624:	00f037b3          	snez	a5,a5
    1628:	00f30333          	add	t1,t1,a5
    for (uint32_t i = 0; i < count; ++i)
    162c:	ff1592e3          	bne	a1,a7,1610 <run_pool.constprop.0+0x2c4>
    verify_mmio_r += total_mmio_r - mmio_r0;
    1630:	80c1a903          	lw	s2,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
    1634:	8081a883          	lw	a7,-2040(gp) # 80000008 <verify_mmio_w>
    verify_mmio_r += total_mmio_r - mmio_r0;
    1638:	004f2583          	lw	a1,4(t5)
    verify_mmio_w += total_mmio_w - mmio_w0;
    163c:	000e2783          	lw	a5,0(t3)
    verify_mmio_r += total_mmio_r - mmio_r0;
    1640:	012585b3          	add	a1,a1,s2
    verify_mmio_w += total_mmio_w - mmio_w0;
    1644:	011787b3          	add	a5,a5,a7
    verify_mmio_r += total_mmio_r - mmio_r0;
    1648:	408585b3          	sub	a1,a1,s0
    verify_mmio_w += total_mmio_w - mmio_w0;
    164c:	407787b3          	sub	a5,a5,t2
    verify_mmio_r += total_mmio_r - mmio_r0;
    1650:	80b1a623          	sw	a1,-2036(gp) # 8000000c <verify_mmio_r>
    verify_mmio_w += total_mmio_w - mmio_w0;
    1654:	80f1a423          	sw	a5,-2040(gp) # 80000008 <verify_mmio_w>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1658:	b0002873          	csrr	a6,mcycle
    verify_cycles += cycle() - t0;
    165c:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1660:	8141a583          	lw	a1,-2028(gp) # 80000014 <metric_count>
    verify_cycles += cycle() - t0;
    1664:	405787b3          	sub	a5,a5,t0
    1668:	010787b3          	add	a5,a5,a6
    166c:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1670:	03f00793          	li	a5,63
    1674:	00812283          	lw	t0,8(sp)
    1678:	00c12f03          	lw	t5,12(sp)
    167c:	01012e03          	lw	t3,16(sp)
    1680:	01412a03          	lw	s4,20(sp)
    1684:	01812983          	lw	s3,24(sp)
    1688:	01c12903          	lw	s2,28(sp)
    168c:	02012403          	lw	s0,32(sp)
    1690:	06b7ee63          	bltu	a5,a1,170c <run_pool.constprop.0+0x3c0>
    m->kind = kind;
    1694:	80000537          	lui	a0,0x80000
    1698:	01850513          	addi	a0,a0,24 # 80000018 <metrics>
    169c:	00659393          	slli	t2,a1,0x6
    16a0:	007507b3          	add	a5,a0,t2
    16a4:	fbe70713          	addi	a4,a4,-66
    16a8:	00e7ae23          	sw	a4,28(a5)
    const uint32_t total = cycle() - t0;
    16ac:	409f8fb3          	sub	t6,t6,s1
    m->ch = ch;
    16b0:	00200713          	li	a4,2
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    16b4:	01e28833          	add	a6,t0,t5
    m->ch = ch;
    16b8:	02e7a423          	sw	a4,40(a5)
    m->index = metric_count;
    16bc:	02b7a023          	sw	a1,32(a5)
    m->len = len;
    16c0:	02c7a223          	sw	a2,36(a5)
    m->stride = stride;
    16c4:	02d7a623          	sw	a3,44(a5)
    m->total = total;
    16c8:	03f7a823          	sw	t6,48(a5)
    m->hash = hash;
    16cc:	03d7ac23          	sw	t4,56(a5)
    m->errors = errors;
    16d0:	0267ae23          	sw	t1,60(a5)
    m->p = chosen;
    16d4:	0057a023          	sw	t0,0(a5)
    16d8:	01e7a223          	sw	t5,4(a5)
    16dc:	01c7a423          	sw	t3,8(a5)
    16e0:	0147a623          	sw	s4,12(a5)
    16e4:	0137a823          	sw	s3,16(a5)
    16e8:	0127aa23          	sw	s2,20(a5)
    16ec:	0087ac23          	sw	s0,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    16f0:	01c807b3          	add	a5,a6,t3
    m->other = total > accounted ? total - accounted : 0U;
    16f4:	00000713          	li	a4,0
    16f8:	09f7e663          	bltu	a5,t6,1784 <run_pool.constprop.0+0x438>
    16fc:	00750533          	add	a0,a0,t2
    ++metric_count;
    1700:	00158593          	addi	a1,a1,1
    m->other = total > accounted ? total - accounted : 0U;
    1704:	02e52a23          	sw	a4,52(a0)
    ++metric_count;
    1708:	80b1aa23          	sw	a1,-2028(gp) # 80000014 <metric_count>
}
    170c:	06c12403          	lw	s0,108(sp)
    1710:	06812483          	lw	s1,104(sp)
    1714:	06412903          	lw	s2,100(sp)
    1718:	06012983          	lw	s3,96(sp)
    171c:	05c12a03          	lw	s4,92(sp)
    1720:	05812a83          	lw	s5,88(sp)
    1724:	05412b03          	lw	s6,84(sp)
    1728:	07010113          	addi	sp,sp,112
    172c:	00008067          	ret
                if (v1 > v) v = v1;
    1730:	00284e83          	lbu	t4,2(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1734:	001e0e13          	addi	t3,t3,1
    1738:	00d30333          	add	t1,t1,a3
                if (v1 > v) v = v1;
    173c:	018e9293          	slli	t0,t4,0x18
    1740:	4182d293          	srai	t0,t0,0x18
    1744:	01e2d463          	bge	t0,t5,174c <run_pool.constprop.0+0x400>
    1748:	000f0e93          	mv	t4,t5
            out[pos * 2U + c] = v;
    174c:	01d88023          	sb	t4,0(a7)
                if (v1 > v) v = v1;
    1750:	00384f03          	lbu	t5,3(a6)
    1754:	00184e83          	lbu	t4,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1758:	01f80833          	add	a6,a6,t6
                if (v1 > v) v = v1;
    175c:	018f1293          	slli	t0,t5,0x18
    1760:	018e9393          	slli	t2,t4,0x18
    1764:	4182d293          	srai	t0,t0,0x18
    1768:	4183d393          	srai	t2,t2,0x18
    176c:	0053d463          	bge	t2,t0,1774 <run_pool.constprop.0+0x428>
    1770:	000f0e93          	mv	t4,t5
            out[pos * 2U + c] = v;
    1774:	01d880a3          	sb	t4,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1778:	00288893          	addi	a7,a7,2
    177c:	c52e62e3          	bltu	t3,s2,13c0 <run_pool.constprop.0+0x74>
    1780:	c69ff06f          	j	13e8 <run_pool.constprop.0+0x9c>
    m->other = total > accounted ? total - accounted : 0U;
    1784:	40ff8733          	sub	a4,t6,a5
    1788:	f75ff06f          	j	16fc <run_pool.constprop.0+0x3b0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    178c:	b0002a73          	csrr	s4,mcycle
        PROF_WRITE(regs[REG_VEC_PCFG], 1U);
    1790:	000e2883          	lw	a7,0(t3)
    1794:	0147a803          	lw	a6,20(a5)
    1798:	f0000b37          	lui	s6,0xf0000
    179c:	00188893          	addi	a7,a7,1
    17a0:	00180813          	addi	a6,a6,1
    17a4:	0107aa23          	sw	a6,20(a5)
    17a8:	011e2023          	sw	a7,0(t3)
    17ac:	00100813          	li	a6,1
    17b0:	110b2423          	sw	a6,264(s6) # f0000108 <__crt0_stack_top+0x6fff0108>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    17b4:	b0002873          	csrr	a6,mcycle
        prof.setup += cycle() - setup0;
    17b8:	0007a883          	lw	a7,0(a5)
            out->words[ow] = PROF_READ(regs[reg_out]);
    17bc:	00271993          	slli	s3,a4,0x2
    17c0:	ffc67a93          	andi	s5,a2,-4
        prof.setup += cycle() - setup0;
    17c4:	01180833          	add	a6,a6,a7
    17c8:	41480833          	sub	a6,a6,s4
    17cc:	800028b7          	lui	a7,0x80002
    17d0:	c6088893          	addi	a7,a7,-928 # 80001c60 <buf_verify>
    17d4:	0107a023          	sw	a6,0(a5)
        const uint32_t full_words = (len_in >> 2);
    17d8:	00265813          	srli	a6,a2,0x2
            out->words[ow] = PROF_READ(regs[reg_out]);
    17dc:	013b0b33          	add	s6,s6,s3
    17e0:	011a8ab3          	add	s5,s5,a7
    17e4:	00050993          	mv	s3,a0
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow]);
    17e8:	f0000a37          	lui	s4,0xf0000
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    17ec:	0a080063          	beqz	a6,188c <run_pool.constprop.0+0x540>
    17f0:	05712823          	sw	s7,80(sp)
    17f4:	05812623          	sw	s8,76(sp)
    17f8:	05912423          	sw	s9,72(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    17fc:	b0002c73          	csrr	s8,mcycle
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow]);
    1800:	0009ac83          	lw	s9,0(s3)
    1804:	000e2b83          	lw	s7,0(t3)
    1808:	0147a803          	lw	a6,20(a5)
    180c:	119a2623          	sw	s9,268(s4) # f000010c <__crt0_stack_top+0x6fff010c>
            PROF_WRITE(regs[REG_VEC_PMAX], in->words[2U * ow + 1U]);
    1810:	0049ac83          	lw	s9,4(s3)
    1814:	002b8b93          	addi	s7,s7,2
    1818:	00280813          	addi	a6,a6,2
    181c:	017e2023          	sw	s7,0(t3)
    1820:	0107aa23          	sw	a6,20(a5)
    1824:	119a2623          	sw	s9,268(s4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1828:	b0002873          	csrr	a6,mcycle
            prof.move_in += cycle() - t0;
    182c:	0047ab83          	lw	s7,4(a5)
    1830:	01780833          	add	a6,a6,s7
    1834:	41880833          	sub	a6,a6,s8
    1838:	0107a223          	sw	a6,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    183c:	b0002c73          	csrr	s8,mcycle
            out->words[ow] = PROF_READ(regs[reg_out]);
    1840:	004f2b83          	lw	s7,4(t5)
    1844:	0107a803          	lw	a6,16(a5)
    1848:	000b2c83          	lw	s9,0(s6)
    184c:	001b8b93          	addi	s7,s7,1
    1850:	00180813          	addi	a6,a6,1
    1854:	017f2223          	sw	s7,4(t5)
    1858:	0107a823          	sw	a6,16(a5)
    185c:	0198a023          	sw	s9,0(a7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1860:	b0002873          	csrr	a6,mcycle
            prof.move_out_wait += cycle() - t0;
    1864:	0087ab83          	lw	s7,8(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    1868:	00488893          	addi	a7,a7,4
    186c:	00898993          	addi	s3,s3,8
            prof.move_out_wait += cycle() - t0;
    1870:	01780833          	add	a6,a6,s7
    1874:	41880833          	sub	a6,a6,s8
    1878:	0107a423          	sw	a6,8(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    187c:	f95890e3          	bne	a7,s5,17fc <run_pool.constprop.0+0x4b0>
    1880:	05012b83          	lw	s7,80(sp)
    1884:	04c12c03          	lw	s8,76(sp)
    1888:	04812c83          	lw	s9,72(sp)
        if (len_in & 1U) {
    188c:	00167793          	andi	a5,a2,1
    1890:	d60786e3          	beqz	a5,15fc <run_pool.constprop.0+0x2b0>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    1894:	fff60793          	addi	a5,a2,-1
    1898:	00179793          	slli	a5,a5,0x1
    189c:	00f507b3          	add	a5,a0,a5
    18a0:	00078983          	lb	s3,0(a5)
    18a4:	80002837          	lui	a6,0x80002
    18a8:	fff90793          	addi	a5,s2,-1
    18ac:	c6080813          	addi	a6,a6,-928 # 80001c60 <buf_verify>
    18b0:	00179793          	slli	a5,a5,0x1
    18b4:	00f807b3          	add	a5,a6,a5
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    18b8:	00161893          	slli	a7,a2,0x1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    18bc:	01378023          	sb	s3,0(a5)
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
    18c0:	011507b3          	add	a5,a0,a7
    18c4:	fff78783          	lb	a5,-1(a5)
    18c8:	00680833          	add	a6,a6,t1
    18cc:	fef80fa3          	sb	a5,-1(a6)
    18d0:	d2dff06f          	j	15fc <run_pool.constprop.0+0x2b0>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    18d4:	00169f93          	slli	t6,a3,0x1
    18d8:	00050813          	mv	a6,a0
    18dc:	00058893          	mv	a7,a1
    18e0:	00100e13          	li	t3,1
    18e4:	00000313          	li	t1,0
    18e8:	b0dee0e3          	bltu	t4,a3,13e8 <run_pool.constprop.0+0x9c>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    18ec:	00080e83          	lb	t4,0(a6)
        if (i0 + 1U < len_in) {
    18f0:	02ce6663          	bltu	t3,a2,191c <run_pool.constprop.0+0x5d0>
            out[pos * 2U] = in[i0 * 2U];
    18f4:	01d88023          	sb	t4,0(a7)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
    18f8:	00180e83          	lb	t4,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    18fc:	00130313          	addi	t1,t1,1
    1900:	00de0e33          	add	t3,t3,a3
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1904:	01d880a3          	sb	t4,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1908:	01f80833          	add	a6,a6,t6
    190c:	00288893          	addi	a7,a7,2
    1910:	ad237ce3          	bgeu	t1,s2,13e8 <run_pool.constprop.0+0x9c>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1914:	00080e83          	lb	t4,0(a6)
        if (i0 + 1U < len_in) {
    1918:	fcce7ee3          	bgeu	t3,a2,18f4 <run_pool.constprop.0+0x5a8>
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    191c:	00280f03          	lb	t5,2(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1920:	00288893          	addi	a7,a7,2
    1924:	00130313          	addi	t1,t1,1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1928:	01df0f33          	add	t5,t5,t4
    192c:	01ff5e93          	srli	t4,t5,0x1f
    1930:	01ee8eb3          	add	t4,t4,t5
    1934:	401ede93          	srai	t4,t4,0x1
    1938:	ffd88f23          	sb	t4,-2(a7)
    193c:	00380e83          	lb	t4,3(a6)
    1940:	00180f03          	lb	t5,1(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1944:	00de0e33          	add	t3,t3,a3
    1948:	01f80833          	add	a6,a6,t6
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    194c:	01df0f33          	add	t5,t5,t4
    1950:	01ff5e93          	srli	t4,t5,0x1f
    1954:	01ee8eb3          	add	t4,t4,t5
    1958:	401ede93          	srai	t4,t4,0x1
    195c:	ffd88fa3          	sb	t4,-1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1960:	f92366e3          	bltu	t1,s2,18ec <run_pool.constprop.0+0x5a0>
    1964:	a85ff06f          	j	13e8 <run_pool.constprop.0+0x9c>

00001968 <run_conv_layer.constprop.0>:
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_DENSE, flat_len, 3U, 1U, total, h, 0U, chosen);
}
#endif

static int run_conv_layer(
    1968:	f7010113          	addi	sp,sp,-144
    196c:	80001eb7          	lui	t4,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1970:	00196337          	lui	t1,0x196
    1974:	3c6efe37          	lui	t3,0x3c6ef
static int run_conv_layer(
    1978:	07312e23          	sw	s3,124(sp)
    197c:	07512a23          	sw	s5,116(sp)
    1980:	07612823          	sw	s6,112(sp)
    1984:	07712623          	sw	s7,108(sp)
    1988:	07812423          	sw	s8,104(sp)
    198c:	07912223          	sw	s9,100(sp)
    1990:	00060b13          	mv	s6,a2
    1994:	00068993          	mv	s3,a3
    1998:	00088c13          	mv	s8,a7
    199c:	08112623          	sw	ra,140(sp)
    19a0:	08812423          	sw	s0,136(sp)
    19a4:	08912223          	sw	s1,132(sp)
    19a8:	09212023          	sw	s2,128(sp)
    19ac:	07412c23          	sw	s4,120(sp)
    19b0:	07a12023          	sw	s10,96(sp)
    19b4:	05b12e23          	sw	s11,92(sp)
    19b8:	00070a93          	mv	s5,a4
    19bc:	00058c93          	mv	s9,a1
    19c0:	00078b93          	mv	s7,a5
    volatile void *regs_ptr, uint32_t *rng, const act_tensor_t *in, act_tensor_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t stride, int32_t clamp_min, uint32_t *conv_cyc) {
    fill_i8(w_buf.bytes, KERNEL * c_in * 2U, rng);
    19c4:	00571613          	slli	a2,a4,0x5
    for (uint32_t i = 0; i < count; ++i)
    19c8:	058e8893          	addi	a7,t4,88 # 80001058 <w_buf>
    19cc:	00000693          	li	a3,0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    19d0:	60d30313          	addi	t1,t1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    19d4:	35fe0e13          	addi	t3,t3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    19d8:	00052783          	lw	a5,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    19dc:	00188893          	addi	a7,a7,1
    19e0:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    19e4:	026787b3          	mul	a5,a5,t1
    19e8:	01c787b3          	add	a5,a5,t3
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    19ec:	0187d713          	srli	a4,a5,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    19f0:	00f52023          	sw	a5,0(a0)
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    19f4:	f8070793          	addi	a5,a4,-128
        dst[i] = lcg_i8(state);
    19f8:	fef88fa3          	sb	a5,-1(a7)
    for (uint32_t i = 0; i < count; ++i)
    19fc:	fcc6eee3          	bltu	a3,a2,19d8 <run_conv_layer.constprop.0+0x70>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a00:	00052783          	lw	a5,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a04:	800015b7          	lui	a1,0x80001
    1a08:	04c58593          	addi	a1,a1,76 # 8000104c <q_bias>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a0c:	026787b3          	mul	a5,a5,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1a10:	400008b7          	lui	a7,0x40000
    1a14:	fff88f13          	addi	t5,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    1a18:	800016b7          	lui	a3,0x80001
    1a1c:	04068693          	addi	a3,a3,64 # 80001040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1a20:	80001737          	lui	a4,0x80001
    1a24:	03470713          	addi	a4,a4,52 # 80001034 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a28:	01c787b3          	add	a5,a5,t3
    1a2c:	02678fb3          	mul	t6,a5,t1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a30:	0147d793          	srli	a5,a5,0x14
    1a34:	80078793          	addi	a5,a5,-2048
    1a38:	00f5a023          	sw	a5,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a3c:	01cf8fb3          	add	t6,t6,t3
    1a40:	026f87b3          	mul	a5,t6,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1a44:	01efffb3          	and	t6,t6,t5
    1a48:	011fefb3          	or	t6,t6,a7
    1a4c:	01f6a023          	sw	t6,0(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a50:	01c787b3          	add	a5,a5,t3
    1a54:	02678fb3          	mul	t6,a5,t1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1a58:	0187d793          	srli	a5,a5,0x18
    1a5c:	0077f793          	andi	a5,a5,7
    1a60:	00578793          	addi	a5,a5,5
    1a64:	00f72023          	sw	a5,0(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a68:	01cf87b3          	add	a5,t6,t3
    1a6c:	02678fb3          	mul	t6,a5,t1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a70:	0147d793          	srli	a5,a5,0x14
    1a74:	80078793          	addi	a5,a5,-2048
    1a78:	00f5a223          	sw	a5,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a7c:	01cf8fb3          	add	t6,t6,t3
    1a80:	026f87b3          	mul	a5,t6,t1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1a84:	01efffb3          	and	t6,t6,t5
    1a88:	011fe8b3          	or	a7,t6,a7
    1a8c:	0116a223          	sw	a7,4(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a90:	01c787b3          	add	a5,a5,t3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1a94:	0187d893          	srli	a7,a5,0x18
    1a98:	0078f893          	andi	a7,a7,7
    1a9c:	00588893          	addi	a7,a7,5
    1aa0:	01172223          	sw	a7,4(a4)
    for (uint32_t c = 0; c < ch; ++c) {
    1aa4:	00f52023          	sw	a5,0(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1aa8:	b00027f3          	csrr	a5,mcycle
    prof = (profile_t){0};
    1aac:	80001437          	lui	s0,0x80001
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1ab0:	fffb8d93          	addi	s11,s7,-1
    prof = (profile_t){0};
    1ab4:	01840413          	addi	s0,s0,24 # 80001018 <prof>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1ab8:	013d8db3          	add	s11,s11,s3
    1abc:	037dda33          	divu	s4,s11,s7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1ac0:	00f12623          	sw	a5,12(sp)
    prof = (profile_t){0};
    1ac4:	00042023          	sw	zero,0(s0)
    1ac8:	00042223          	sw	zero,4(s0)
    1acc:	00042423          	sw	zero,8(s0)
    1ad0:	00042623          	sw	zero,12(s0)
    1ad4:	00042823          	sw	zero,16(s0)
    1ad8:	00042a23          	sw	zero,20(s0)
    1adc:	00042c23          	sw	zero,24(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1ae0:	b0002d73          	csrr	s10,mcycle
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    1ae4:	fffa8793          	addi	a5,s5,-1
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    1ae8:	ffeb8513          	addi	a0,s7,-2
    1aec:	00c99893          	slli	a7,s3,0xc
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    1af0:	00f037b3          	snez	a5,a5
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    1af4:	00153513          	seqz	a0,a0
    1af8:	0117e7b3          	or	a5,a5,a7
    1afc:	00651513          	slli	a0,a0,0x6
    1b00:	00001337          	lui	t1,0x1
    1b04:	00a7e7b3          	or	a5,a5,a0
    1b08:	f0830313          	addi	t1,t1,-248 # f08 <run_preact.constprop.0+0x150>
    1b0c:	80000937          	lui	s2,0x80000
    1b10:	f00004b7          	lui	s1,0xf0000
    1b14:	0067e7b3          	or	a5,a5,t1
    1b18:	00092f03          	lw	t5,0(s2) # 80000000 <total_mmio_w>
    1b1c:	00f4a623          	sw	a5,12(s1) # f000000c <__crt0_stack_top+0x6fff000c>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1b20:	0005a303          	lw	t1,0(a1)
    1b24:	f00007b7          	lui	a5,0xf0000
    PROF_WRITE(regs[REG_SHAPE], cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12));
    1b28:	01442503          	lw	a0,20(s0)
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1b2c:	4067a023          	sw	t1,1024(a5) # f0000400 <__crt0_stack_top+0x6fff0400>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1b30:	0006a783          	lw	a5,0(a3)
    1b34:	f0000e37          	lui	t3,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1b38:	004f0f13          	addi	t5,t5,4
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1b3c:	44fe2023          	sw	a5,1088(t3) # f0000440 <__crt0_stack_top+0x6fff0440>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1b40:	00072783          	lw	a5,0(a4)
    1b44:	01e92023          	sw	t5,0(s2)
    1b48:	f0000337          	lui	t1,0xf0000
    1b4c:	40f007b3          	neg	a5,a5
    1b50:	48f32023          	sw	a5,1152(t1) # f0000480 <__crt0_stack_top+0x6fff0480>
        PROF_WRITE(regs[REG_QBIAS + c], (uint32_t)q_bias[c]);
    1b54:	0045af03          	lw	t5,4(a1)
    1b58:	f00007b7          	lui	a5,0xf0000
    1b5c:	00092583          	lw	a1,0(s2)
    1b60:	41e7a223          	sw	t5,1028(a5) # f0000404 <__crt0_stack_top+0x6fff0404>
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1b64:	0046a783          	lw	a5,4(a3)
    1b68:	f00006b7          	lui	a3,0xf0000
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1b6c:	00358593          	addi	a1,a1,3
        PROF_WRITE(regs[REG_QMULT + c], (uint32_t)q_mult[c]);
    1b70:	44f6a223          	sw	a5,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        PROF_WRITE(regs[REG_QSHIFT + c], (uint32_t)(-(int32_t)q_shift[c]));
    1b74:	00472783          	lw	a5,4(a4)
    1b78:	00b92023          	sw	a1,0(s2)
    1b7c:	f0000f37          	lui	t5,0xf0000
    1b80:	40f007b3          	neg	a5,a5
    1b84:	48ff2223          	sw	a5,1156(t5) # f0000484 <__crt0_stack_top+0x6fff0484>
    PROF_WRITE(regs[REG_QGLOB], (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16));
    1b88:	00092703          	lw	a4,0(s2)
    1b8c:	000105b7          	lui	a1,0x10
    1b90:	00881793          	slli	a5,a6,0x8
    1b94:	f0058593          	addi	a1,a1,-256 # ff00 <__crt0_copy_data_src_begin+0xc018>
    1b98:	00170713          	addi	a4,a4,1
    1b9c:	00e92023          	sw	a4,0(s2)
    1ba0:	00b7f7b3          	and	a5,a5,a1
    1ba4:	007f0737          	lui	a4,0x7f0
    1ba8:	00e7e7b3          	or	a5,a5,a4
    1bac:	4cf4a023          	sw	a5,1216(s1)
    1bb0:	00850713          	addi	a4,a0,8
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1bb4:	00265613          	srli	a2,a2,0x2
    1bb8:	058e8593          	addi	a1,t4,88
    1bbc:	f0001537          	lui	a0,0xf0001
    PROF_WRITE(regs[REG_QGLOB], (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16));
    1bc0:	00e42a23          	sw	a4,20(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1bc4:	dfcfe0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("fence" ::: "memory");
    1bc8:	0ff0000f          	fence
    PROF_WRITE(regs[REG_SPAD_IN], (uint32_t)(uintptr_t)in);
    1bcc:	00092703          	lw	a4,0(s2)
    1bd0:	01442783          	lw	a5,20(s0)
    1bd4:	0194a823          	sw	s9,16(s1)
    PROF_WRITE(regs[REG_SPAD_OUT], (uint32_t)(uintptr_t)out);
    1bd8:	00270713          	addi	a4,a4,2 # 7f0002 <__neorv32_ram_size+0x7e0002>
    1bdc:	00278793          	addi	a5,a5,2
    1be0:	00e92023          	sw	a4,0(s2)
    1be4:	00f42a23          	sw	a5,20(s0)
    1be8:	000b0693          	mv	a3,s6
    1bec:	0164aa23          	sw	s6,20(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1bf0:	b00027f3          	csrr	a5,mcycle
    prof.setup += cycle() - setup0;
    1bf4:	00042703          	lw	a4,0(s0)
    1bf8:	005b9c93          	slli	s9,s7,0x5
    1bfc:	417c83b3          	sub	t2,s9,s7
    1c00:	00e787b3          	add	a5,a5,a4
    1c04:	41a787b3          	sub	a5,a5,s10
    1c08:	000018b7          	lui	a7,0x1
    1c0c:	00f42023          	sw	a5,0(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1c10:	00938393          	addi	t2,t2,9
    uint32_t pushed_steps = 0;
    1c14:	00000713          	li	a4,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1c18:	00000293          	li	t0,0
    1c1c:	800007b7          	lui	a5,0x80000
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1c20:	02000d13          	li	s10,32
        PROF_WRITE(regs[REG_START], start);
    1c24:	f0000fb7          	lui	t6,0xf0000
    1c28:	80088893          	addi	a7,a7,-2048 # 800 <conv1d_sw.constprop.0+0x5f8>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1c2c:	117dee63          	bltu	s11,s7,1d48 <run_conv_layer.constprop.0+0x3e0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c30:	b0002573          	csrr	a0,mcycle
        if (need_end > len_in) need_end = len_in;
    1c34:	00098613          	mv	a2,s3
    1c38:	0133f463          	bgeu	t2,s3,1c40 <run_conv_layer.constprop.0+0x2d8>
    1c3c:	00038613          	mv	a2,t2
        if (pushed_steps < need_end) {
    1c40:	00000813          	li	a6,0
    1c44:	02c77463          	bgeu	a4,a2,1c6c <run_conv_layer.constprop.0+0x304>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1c48:	02ca8633          	mul	a2,s5,a2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1c4c:	02ea85b3          	mul	a1,s5,a4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1c50:	00360613          	addi	a2,a2,3
            pushed_steps = (need_words << 2) / c_in;
    1c54:	ffc67813          	andi	a6,a2,-4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1c58:	00265613          	srli	a2,a2,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1c5c:	0025d593          	srli	a1,a1,0x2
            const uint32_t nw = need_words - start_word;
    1c60:	40b60633          	sub	a2,a2,a1
            pushed_steps = (need_words << 2) / c_in;
    1c64:	03585733          	divu	a4,a6,s5
        start |= (input_words << 20) | (valid << 26);
    1c68:	01461813          	slli	a6,a2,0x14
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c6c:	b00025f3          	csrr	a1,mcycle
        prof.move_in += cycle() - input0;
    1c70:	00442603          	lw	a2,4(s0)
    1c74:	40a60633          	sub	a2,a2,a0
    1c78:	00b60633          	add	a2,a2,a1
    1c7c:	00c42223          	sw	a2,4(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c80:	b0002673          	csrr	a2,mcycle
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1c84:	405a05b3          	sub	a1,s4,t0
    1c88:	00bd7463          	bgeu	s10,a1,1c90 <run_conv_layer.constprop.0+0x328>
    1c8c:	02000593          	li	a1,32
        PROF_WRITE(regs[REG_START], start);
    1c90:	00092303          	lw	t1,0(s2)
        start |= (input_words << 20) | (valid << 26);
    1c94:	00829513          	slli	a0,t0,0x8
    1c98:	01056533          	or	a0,a0,a6
    1c9c:	01a59593          	slli	a1,a1,0x1a
    1ca0:	00a5e5b3          	or	a1,a1,a0
        PROF_WRITE(regs[REG_START], start);
    1ca4:	00130513          	addi	a0,t1,1
        start |= (input_words << 20) | (valid << 26);
    1ca8:	0075e593          	ori	a1,a1,7
        PROF_WRITE(regs[REG_START], start);
    1cac:	00a92023          	sw	a0,0(s2)
    1cb0:	00bfa023          	sw	a1,0(t6) # f0000000 <__crt0_stack_top+0x6fff0000>
    1cb4:	01442803          	lw	a6,20(s0)
    1cb8:	0047a303          	lw	t1,4(a5) # 80000004 <total_mmio_r>
            ++prof.polls;
    1cbc:	01842e03          	lw	t3,24(s0)
        PROF_WRITE(regs[REG_START], start);
    1cc0:	00180813          	addi	a6,a6,1
            ++prof.polls;
    1cc4:	00030593          	mv	a1,t1
            status = PROF_READ(regs[REG_STATUS]);
    1cc8:	01042503          	lw	a0,16(s0)
        PROF_WRITE(regs[REG_START], start);
    1ccc:	01042a23          	sw	a6,20(s0)
        uint32_t polls = 0, status = 0;
    1cd0:	01130333          	add	t1,t1,a7
    1cd4:	40be0e33          	sub	t3,t3,a1
    1cd8:	0080006f          	j	1ce0 <run_conv_layer.constprop.0+0x378>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1cdc:	1e658263          	beq	a1,t1,1ec0 <run_conv_layer.constprop.0+0x558>
            status = PROF_READ(regs[REG_STATUS]);
    1ce0:	004fa803          	lw	a6,4(t6)
            ++prof.polls;
    1ce4:	00058f13          	mv	t5,a1
            status = PROF_READ(regs[REG_STATUS]);
    1ce8:	00158593          	addi	a1,a1,1
    1cec:	00050e93          	mv	t4,a0
            ++prof.polls;
    1cf0:	00be0db3          	add	s11,t3,a1
            status = PROF_READ(regs[REG_STATUS]);
    1cf4:	00150513          	addi	a0,a0,1 # f0001001 <__crt0_stack_top+0x6fff1001>
    1cf8:	00a42823          	sw	a0,16(s0)
            ++prof.polls;
    1cfc:	01b42c23          	sw	s11,24(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1d00:	00187813          	andi	a6,a6,1
    1d04:	fc080ce3          	beqz	a6,1cdc <run_conv_layer.constprop.0+0x374>
        prof.core += PROF_READ(regs[REG_CYCLES]);
    1d08:	002f0f13          	addi	t5,t5,2
    1d0c:	01e7a223          	sw	t5,4(a5)
    1d10:	008fa503          	lw	a0,8(t6)
    1d14:	00c42583          	lw	a1,12(s0)
    1d18:	002e8e93          	addi	t4,t4,2
    1d1c:	01d42823          	sw	t4,16(s0)
    1d20:	00a585b3          	add	a1,a1,a0
    1d24:	00b42623          	sw	a1,12(s0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1d28:	b0002573          	csrr	a0,mcycle
        prof.move_out_wait += cycle() - wait0;
    1d2c:	00842583          	lw	a1,8(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1d30:	02028293          	addi	t0,t0,32
    1d34:	019383b3          	add	t2,t2,s9
        prof.move_out_wait += cycle() - wait0;
    1d38:	40c58633          	sub	a2,a1,a2
    1d3c:	00a60633          	add	a2,a2,a0
    1d40:	00c42423          	sw	a2,8(s0)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1d44:	ef42e6e3          	bltu	t0,s4,1c30 <run_conv_layer.constprop.0+0x2c8>
    __asm__ volatile ("fence" ::: "memory");
    1d48:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1d4c:	b00025f3          	csrr	a1,mcycle
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    const uint32_t total = cycle() - t0;
    1d50:	00c12e83          	lw	t4,12(sp)
    *conv_cyc += total;
    1d54:	000c2783          	lw	a5,0(s8)
#ifndef AFIB_HOST_CHECK
    const profile_t chosen = prof;
    1d58:	00042e03          	lw	t3,0(s0)
    1d5c:	00442303          	lw	t1,4(s0)
    1d60:	00842883          	lw	a7,8(s0)
    1d64:	00c42803          	lw	a6,12(s0)
    1d68:	01042503          	lw	a0,16(s0)
    1d6c:	01442603          	lw	a2,20(s0)
    1d70:	01842703          	lw	a4,24(s0)
    const uint32_t total = cycle() - t0;
    1d74:	41d585b3          	sub	a1,a1,t4
    *conv_cyc += total;
    1d78:	00b787b3          	add	a5,a5,a1
    1d7c:	00fc2023          	sw	a5,0(s8)
    const profile_t chosen = prof;
    1d80:	01c12c23          	sw	t3,24(sp)
    1d84:	00612e23          	sw	t1,28(sp)
    1d88:	03112023          	sw	a7,32(sp)
    1d8c:	03012223          	sw	a6,36(sp)
    1d90:	02a12423          	sw	a0,40(sp)
    1d94:	02c12623          	sw	a2,44(sp)
    1d98:	02e12823          	sw	a4,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1d9c:	b00028f3          	csrr	a7,mcycle
    uint32_t hash = UINT32_C(2166136261);
    1da0:	811ca737          	lui	a4,0x811ca
    const uint32_t tv = cycle(), mmio_r0 = total_mmio_r, mmio_w0 = total_mmio_w;
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t h = fnv1a(out->bytes, len_out * 2U);
    1da4:	001a1a13          	slli	s4,s4,0x1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1da8:	01000637          	lui	a2,0x1000
    1dac:	014b0b33          	add	s6,s6,s4
    uint32_t hash = UINT32_C(2166136261);
    1db0:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1db4:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
    1db8:	000a0c63          	beqz	s4,1dd0 <run_conv_layer.constprop.0+0x468>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1dbc:	0006c783          	lbu	a5,0(a3)
    for (uint32_t i = 0; i < count; ++i)
    1dc0:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1dc4:	00e7c7b3          	xor	a5,a5,a4
    1dc8:	02c78733          	mul	a4,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1dcc:	ff6698e3          	bne	a3,s6,1dbc <run_conv_layer.constprop.0+0x454>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1dd0:	b0002573          	csrr	a0,mcycle
    verify_cycles += cycle() - t0;
    1dd4:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1dd8:	8141a683          	lw	a3,-2028(gp) # 80000014 <metric_count>
    verify_cycles += cycle() - t0;
    1ddc:	411787b3          	sub	a5,a5,a7
    1de0:	00a787b3          	add	a5,a5,a0
    1de4:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    1de8:	03f00793          	li	a5,63
    1dec:	01812e03          	lw	t3,24(sp)
    1df0:	01c12303          	lw	t1,28(sp)
    1df4:	02012883          	lw	a7,32(sp)
    1df8:	02412383          	lw	t2,36(sp)
    1dfc:	02812283          	lw	t0,40(sp)
    1e00:	02c12f83          	lw	t6,44(sp)
    1e04:	03012f03          	lw	t5,48(sp)
    1e08:	06d7ec63          	bltu	a5,a3,1e80 <run_conv_layer.constprop.0+0x518>
    m->kind = kind;
    1e0c:	80000637          	lui	a2,0x80000
    1e10:	01860613          	addi	a2,a2,24 # 80000018 <metrics>
    1e14:	00669e93          	slli	t4,a3,0x6
    1e18:	01d607b3          	add	a5,a2,t4
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    1e1c:	01c30533          	add	a0,t1,t3
    m->ch = ch;
    1e20:	00200413          	li	s0,2
    m->hash = hash;
    1e24:	02e7ac23          	sw	a4,56(a5)
    m->kind = kind;
    1e28:	0007ae23          	sw	zero,28(a5)
    m->index = metric_count;
    1e2c:	02d7a023          	sw	a3,32(a5)
    m->len = len;
    1e30:	0337a223          	sw	s3,36(a5)
    m->ch = ch;
    1e34:	0287a423          	sw	s0,40(a5)
    m->stride = stride;
    1e38:	0377a623          	sw	s7,44(a5)
    m->total = total;
    1e3c:	02b7a823          	sw	a1,48(a5)
    m->errors = errors;
    1e40:	0207ae23          	sw	zero,60(a5)
    m->p = chosen;
    1e44:	01c7a023          	sw	t3,0(a5)
    1e48:	0067a223          	sw	t1,4(a5)
    1e4c:	0117a423          	sw	a7,8(a5)
    1e50:	0077a623          	sw	t2,12(a5)
    1e54:	0057a823          	sw	t0,16(a5)
    1e58:	01f7aa23          	sw	t6,20(a5)
    1e5c:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    1e60:	011507b3          	add	a5,a0,a7
    m->other = total > accounted ? total - accounted : 0U;
    1e64:	00000713          	li	a4,0
    1e68:	00b7f463          	bgeu	a5,a1,1e70 <run_conv_layer.constprop.0+0x508>
    1e6c:	40f58733          	sub	a4,a1,a5
    1e70:	01d60633          	add	a2,a2,t4
    ++metric_count;
    1e74:	00168693          	addi	a3,a3,1
    m->other = total > accounted ? total - accounted : 0U;
    1e78:	02e62a23          	sw	a4,52(a2)
    ++metric_count;
    1e7c:	80d1aa23          	sw	a3,-2028(gp) # 80000014 <metric_count>
    finish_verify(tv, mmio_r0, mmio_w0);
    metric_add(METRIC_CONV, len_in, 2U, stride, total, h, 0U, chosen);
#endif
    return 0;
    1e80:	00000513          	li	a0,0
}
    1e84:	08c12083          	lw	ra,140(sp)
    1e88:	08812403          	lw	s0,136(sp)
    1e8c:	08412483          	lw	s1,132(sp)
    1e90:	08012903          	lw	s2,128(sp)
    1e94:	07c12983          	lw	s3,124(sp)
    1e98:	07812a03          	lw	s4,120(sp)
    1e9c:	07412a83          	lw	s5,116(sp)
    1ea0:	07012b03          	lw	s6,112(sp)
    1ea4:	06c12b83          	lw	s7,108(sp)
    1ea8:	06812c03          	lw	s8,104(sp)
    1eac:	06412c83          	lw	s9,100(sp)
    1eb0:	06012d03          	lw	s10,96(sp)
    1eb4:	05c12d83          	lw	s11,92(sp)
    1eb8:	09010113          	addi	sp,sp,144
    1ebc:	00008067          	ret
    1ec0:	00b7a223          	sw	a1,4(a5)
        return 1;
    1ec4:	00100513          	li	a0,1
    1ec8:	fbdff06f          	j	1e84 <run_conv_layer.constprop.0+0x51c>

00001ecc <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
    1ecc:	f2010113          	addi	sp,sp,-224
    1ed0:	0c112e23          	sw	ra,220(sp)
    1ed4:	0d312623          	sw	s3,204(sp)
    1ed8:	0d512223          	sw	s5,196(sp)
    1edc:	0b912a23          	sw	s9,180(sp)
    1ee0:	0bb12623          	sw	s11,172(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    1ee4:	318010ef          	jal	31fc <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    1ee8:	000055b7          	lui	a1,0x5
    1eec:	00000613          	li	a2,0
    1ef0:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0xc18>
    1ef4:	fff50537          	lui	a0,0xfff50
    1ef8:	3b8010ef          	jal	32b0 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1efc:	00100793          	li	a5,1
    1f00:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
    1f04:	800059b7          	lui	s3,0x80005
    1f08:	00001637          	lui	a2,0x1
    1f0c:	c6c98d93          	addi	s11,s3,-916 # 80004c6c <buf0>
    1f10:	80160613          	addi	a2,a2,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    1f14:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f18:	00196537          	lui	a0,0x196
    1f1c:	3c6ef5b7          	lui	a1,0x3c6ef
    1f20:	00cd8633          	add	a2,s11,a2
    1f24:	c6c98a93          	addi	s5,s3,-916
    1f28:	c6c98713          	addi	a4,s3,-916
    1f2c:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
    1f30:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1f34:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1f38:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    1f3c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f40:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1f44:	0187d693          	srli	a3,a5,0x18
    1f48:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1f4c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1f50:	fee614e3          	bne	a2,a4,1f38 <main+0x6c>
    1f54:	04f12e23          	sw	a5,92(sp)
    fill_i8(buf0.bytes, 2049U, &rng);
#endif

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, hw_red1 = 0, stage_xor = 0;
    1f58:	06012023          	sw	zero,96(sp)
    1f5c:	06012223          	sw	zero,100(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1f60:	b00027f3          	csrr	a5,mcycle
        input_load_cycles = cycle() - t_start;
        neorv32_gpio_port_set(1U);
    }
#endif
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
    1f64:	80004cb7          	lui	s9,0x80004
    1f68:	000016b7          	lui	a3,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1f6c:	02f12e23          	sw	a5,60(sp)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
    1f70:	06410893          	addi	a7,sp,100
    1f74:	00000813          	li	a6,0
    1f78:	00100793          	li	a5,1
    1f7c:	00100713          	li	a4,1
    1f80:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    1f84:	c68c8613          	addi	a2,s9,-920 # 80003c68 <buf1>
    1f88:	c6c98593          	addi	a1,s3,-916
    1f8c:	05c10513          	addi	a0,sp,92
    1f90:	9d9ff0ef          	jal	1968 <run_conv_layer.constprop.0>
    1f94:	34051c63          	bnez	a0,22ec <main+0x420>
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
    1f98:	06012783          	lw	a5,96(sp)
    1f9c:	06412703          	lw	a4,100(sp)
    1fa0:	0c812c23          	sw	s0,216(sp)
    1fa4:	0c912a23          	sw	s1,212(sp)
    1fa8:	00e787b3          	add	a5,a5,a4
    1fac:	0d212823          	sw	s2,208(sp)
    1fb0:	0d412423          	sw	s4,200(sp)
    1fb4:	0d612023          	sw	s6,192(sp)
    1fb8:	0b712e23          	sw	s7,188(sp)
    1fbc:	0b812c23          	sw	s8,184(sp)
    1fc0:	0ba12823          	sw	s10,176(sp)
    1fc4:	06f12023          	sw	a5,96(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1fc8:	b0002473          	csrr	s0,mcycle
#ifndef AFIB_DDR2_CNN1
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    1fcc:	a3cfe0ef          	jal	208 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1fd0:	b0002c73          	csrr	s8,mcycle
    sw_red1 = cycle() - tc0;
    verify_cycles += sw_red1;
    1fd4:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    sw_red1 = cycle() - tc0;
    1fd8:	408c0733          	sub	a4,s8,s0
    1fdc:	04e12023          	sw	a4,64(sp)
    verify_cycles += sw_red1;
    1fe0:	00e787b3          	add	a5,a5,a4
    1fe4:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1fe8:	b0002673          	csrr	a2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1fec:	00001737          	lui	a4,0x1
    1ff0:	c68c8a13          	addi	s4,s9,-920
    1ff4:	00270713          	addi	a4,a4,2 # 1002 <run_preact.constprop.0+0x24a>
    uint32_t hash = UINT32_C(2166136261);
    1ff8:	811ca937          	lui	s2,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1ffc:	010006b7          	lui	a3,0x1000
    2000:	c68c8793          	addi	a5,s9,-920
    2004:	00ea0733          	add	a4,s4,a4
    uint32_t hash = UINT32_C(2166136261);
    2008:	dc590913          	addi	s2,s2,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    200c:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2010:	0007c403          	lbu	s0,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    2014:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2018:	01244433          	xor	s0,s0,s2
    201c:	02d40933          	mul	s2,s0,a3
    for (uint32_t i = 0; i < count; ++i)
    2020:	fef718e3          	bne	a4,a5,2010 <main+0x144>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2024:	b0002773          	csrr	a4,mcycle
    verify_cycles += cycle() - t0;
    2028:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    202c:	40c787b3          	sub	a5,a5,a2
    2030:	00e787b3          	add	a5,a5,a4
    2034:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2038:	b00025f3          	csrr	a1,mcycle
    for (uint32_t i = 0; i < count; ++i)
    203c:	80003bb7          	lui	s7,0x80003
    2040:	00001737          	lui	a4,0x1
    2044:	c64b8793          	addi	a5,s7,-924 # 80002c64 <buf_skip>
    2048:	00270713          	addi	a4,a4,2 # 1002 <run_preact.constprop.0+0x24a>
    uint32_t hash = UINT32_C(2166136261);
    204c:	811cab37          	lui	s6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2050:	010006b7          	lui	a3,0x1000
    2054:	00e78733          	add	a4,a5,a4
    uint32_t hash = UINT32_C(2166136261);
    2058:	dc5b0b13          	addi	s6,s6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    205c:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2060:	0007c483          	lbu	s1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    2064:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2068:	0164c4b3          	xor	s1,s1,s6
    206c:	02d48b33          	mul	s6,s1,a3
    for (uint32_t i = 0; i < count; ++i)
    2070:	fef718e3          	bne	a4,a5,2060 <main+0x194>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2074:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    2078:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    stage_xor ^= h_red1_hw;
    p_main = &buf1; p_next = &buf0;

#ifndef AFIB_HOST_CHECK
    // Red 2: (2049 -> 1025, 2->2)
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    207c:	00001637          	lui	a2,0x1
    2080:	04300713          	li	a4,67
    verify_cycles += cycle() - t0;
    2084:	40b787b3          	sub	a5,a5,a1
    2088:	00d787b3          	add	a5,a5,a3
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    208c:	80160613          	addi	a2,a2,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    2090:	00200693          	li	a3,2
    2094:	c64b8593          	addi	a1,s7,-924
    2098:	c68c8513          	addi	a0,s9,-920
    verify_cycles += cycle() - t0;
    209c:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    run_pool(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    20a0:	aacff0ef          	jal	134c <run_pool.constprop.0>
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    20a4:	000016b7          	lui	a3,0x1
    20a8:	06010893          	addi	a7,sp,96
    20ac:	00000813          	li	a6,0
    20b0:	00100793          	li	a5,1
    20b4:	00200713          	li	a4,2
    20b8:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    20bc:	c6c98613          	addi	a2,s3,-916
    20c0:	c68c8593          	addi	a1,s9,-920
    20c4:	05c10513          	addi	a0,sp,92
    20c8:	8a1ff0ef          	jal	1968 <run_conv_layer.constprop.0>
    20cc:	04050263          	beqz	a0,2110 <main+0x244>
    20d0:	0d812403          	lw	s0,216(sp)
    20d4:	0d412483          	lw	s1,212(sp)
    20d8:	0d012903          	lw	s2,208(sp)
    20dc:	0c812a03          	lw	s4,200(sp)
    20e0:	0c012b03          	lw	s6,192(sp)
    20e4:	0bc12b83          	lw	s7,188(sp)
    20e8:	0b812c03          	lw	s8,184(sp)
    20ec:	0b012d03          	lw	s10,176(sp)
        return 1;
    20f0:	00100513          	li	a0,1
#ifdef AFIB_DDR2_CNN1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
}
    20f4:	0dc12083          	lw	ra,220(sp)
    20f8:	0cc12983          	lw	s3,204(sp)
    20fc:	0c412a83          	lw	s5,196(sp)
    2100:	0b412c83          	lw	s9,180(sp)
    2104:	0ac12d83          	lw	s11,172(sp)
    2108:	0e010113          	addi	sp,sp,224
    210c:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    2110:	000016b7          	lui	a3,0x1
    2114:	06010893          	addi	a7,sp,96
    2118:	f8000813          	li	a6,-128
    211c:	00200793          	li	a5,2
    2120:	00200713          	li	a4,2
    2124:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x5f9>
    2128:	c68c8613          	addi	a2,s9,-920
    212c:	c6c98593          	addi	a1,s3,-916
    2130:	05c10513          	addi	a0,sp,92
    2134:	835ff0ef          	jal	1968 <run_conv_layer.constprop.0>
    2138:	f8051ce3          	bnez	a0,20d0 <main+0x204>
    run_residual(regs, p_main, &buf_skip, p_next, 1025U, 2U);
    213c:	40100613          	li	a2,1025
    2140:	c6c98593          	addi	a1,s3,-916
    2144:	c68c8513          	addi	a0,s9,-920
    2148:	fb8fe0ef          	jal	900 <run_residual.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    214c:	b0002673          	csrr	a2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    2150:	00001737          	lui	a4,0x1
    2154:	80270713          	addi	a4,a4,-2046 # 802 <conv1d_sw.constprop.0+0x5fa>
    uint32_t hash = UINT32_C(2166136261);
    2158:	811ca9b7          	lui	s3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    215c:	010006b7          	lui	a3,0x1000
    2160:	00ed8733          	add	a4,s11,a4
    uint32_t hash = UINT32_C(2166136261);
    2164:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2168:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    216c:	000dc783          	lbu	a5,0(s11)
    for (uint32_t i = 0; i < count; ++i)
    2170:	001d8d93          	addi	s11,s11,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2174:	0137c9b3          	xor	s3,a5,s3
    2178:	02d989b3          	mul	s3,s3,a3
    for (uint32_t i = 0; i < count; ++i)
    217c:	ffb718e3          	bne	a4,s11,216c <main+0x2a0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2180:	b0002773          	csrr	a4,mcycle
    verify_cycles += cycle() - t0;
    2184:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    uint32_t hash = UINT32_C(2166136261);
    2188:	811ca5b7          	lui	a1,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    218c:	01000db7          	lui	s11,0x1000
    verify_cycles += cycle() - t0;
    2190:	40c787b3          	sub	a5,a5,a2
    2194:	00e787b3          	add	a5,a5,a4
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    2198:	00200c13          	li	s8,2
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    219c:	193d8d93          	addi	s11,s11,403 # 1000193 <__neorv32_ram_size+0xff0193>
    verify_cycles += cycle() - t0;
    21a0:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    uint32_t hash = UINT32_C(2166136261);
    21a4:	dc558593          	addi	a1,a1,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);
    21a8:	013947b3          	xor	a5,s2,s3
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    21ac:	04812423          	sw	s0,72(sp)
    21b0:	05212623          	sw	s2,76(sp)
    21b4:	000c0413          	mv	s0,s8
    21b8:	000d8913          	mv	s2,s11
    stage_xor ^= hash_outside(p_main->bytes, 1025U * 2U);
    21bc:	00000c93          	li	s9,0
    21c0:	40100993          	li	s3,1025
    21c4:	04912223          	sw	s1,68(sp)
    21c8:	00078c13          	mv	s8,a5
    21cc:	00058d93          	mv	s11,a1
        run_pool(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    21d0:	04300713          	li	a4,67
    21d4:	00040693          	mv	a3,s0
    21d8:	00098613          	mv	a2,s3
    21dc:	c64b8593          	addi	a1,s7,-924
    21e0:	000a8513          	mv	a0,s5
    21e4:	968ff0ef          	jal	134c <run_pool.constprop.0>
        fill_qparams(2U, &rng);
    21e8:	05c10513          	addi	a0,sp,92
    21ec:	e58fe0ef          	jal	844 <fill_qparams.constprop.0>
        run_preact(regs, p_main, p_next, cur_len, 2U);
    21f0:	00098613          	mv	a2,s3
    21f4:	000a0593          	mv	a1,s4
    21f8:	000a8513          	mv	a0,s5
    21fc:	bbdfe0ef          	jal	db8 <run_preact.constprop.0>
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    2200:	fff98493          	addi	s1,s3,-1
    2204:	008484b3          	add	s1,s1,s0
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    2208:	06010893          	addi	a7,sp,96
    220c:	00000813          	li	a6,0
    2210:	00100793          	li	a5,1
    2214:	00200713          	li	a4,2
    2218:	00098693          	mv	a3,s3
    221c:	000a8613          	mv	a2,s5
    2220:	000a0593          	mv	a1,s4
    2224:	05c10513          	addi	a0,sp,92
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    2228:	0284d4b3          	divu	s1,s1,s0
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    222c:	f3cff0ef          	jal	1968 <run_conv_layer.constprop.0>
    2230:	ea0510e3          	bnez	a0,20d0 <main+0x204>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    2234:	06010893          	addi	a7,sp,96
    2238:	f8000813          	li	a6,-128
    223c:	00100793          	li	a5,1
    2240:	00200713          	li	a4,2
    2244:	00098693          	mv	a3,s3
    2248:	000a0613          	mv	a2,s4
    224c:	000a8593          	mv	a1,s5
    2250:	05c10513          	addi	a0,sp,92
    2254:	f14ff0ef          	jal	1968 <run_conv_layer.constprop.0>
    2258:	e6051ce3          	bnez	a0,20d0 <main+0x204>
        run_pool(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    225c:	04400713          	li	a4,68
    2260:	00040693          	mv	a3,s0
    2264:	00098613          	mv	a2,s3
    2268:	000a8593          	mv	a1,s5
    226c:	000a0513          	mv	a0,s4
    2270:	8dcff0ef          	jal	134c <run_pool.constprop.0>
        run_residual(regs, p_main, &buf_skip, p_next, next_len, 2U);
    2274:	00048613          	mv	a2,s1
    2278:	000a0593          	mv	a1,s4
    227c:	000a8513          	mv	a0,s5
    2280:	e80fe0ef          	jal	900 <run_residual.constprop.0>
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    2284:	00149613          	slli	a2,s1,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2288:	b00025f3          	csrr	a1,mcycle
    uint32_t hash = UINT32_C(2166136261);
    228c:	000d8793          	mv	a5,s11
    for (uint32_t i = 0; i < count; ++i)
    2290:	02060063          	beqz	a2,22b0 <main+0x3e4>
    2294:	000a0713          	mv	a4,s4
    2298:	01460633          	add	a2,a2,s4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    229c:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    22a0:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    22a4:	00f6c7b3          	xor	a5,a3,a5
    22a8:	032787b3          	mul	a5,a5,s2
    for (uint32_t i = 0; i < count; ++i)
    22ac:	fee618e3          	bne	a2,a4,229c <main+0x3d0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    22b0:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    22b4:	8101a703          	lw	a4,-2032(gp) # 80000010 <verify_cycles>
        stage_xor ^= hash_outside(p_main->bytes, cur_len * 2U);
    22b8:	00fc4c33          	xor	s8,s8,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    22bc:	001c8c93          	addi	s9,s9,1
    verify_cycles += cycle() - t0;
    22c0:	40b707b3          	sub	a5,a4,a1
    22c4:	00d787b3          	add	a5,a5,a3
    22c8:	80f1a823          	sw	a5,-2032(gp) # 80000010 <verify_cycles>
    for (uint32_t b = 0; b < 8U; ++b) {
    22cc:	00800793          	li	a5,8
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    22d0:	00100413          	li	s0,1
    for (uint32_t b = 0; b < 8U; ++b) {
    22d4:	02fc8663          	beq	s9,a5,2300 <main+0x434>
    22d8:	000a8793          	mv	a5,s5
    22dc:	00048993          	mv	s3,s1
    22e0:	000a0a93          	mv	s5,s4
    22e4:	00078a13          	mv	s4,a5
    22e8:	ee9ff06f          	j	21d0 <main+0x304>
        LOG("AFIB_E2E_ERROR,RED1\n");
    22ec:	000045b7          	lui	a1,0x4
    22f0:	8c858593          	addi	a1,a1,-1848 # 38c8 <__fini_array_end>
    22f4:	fff50537          	lui	a0,0xfff50
    22f8:	42c010ef          	jal	3724 <neorv32_uart_printf>
        return 1;
    22fc:	df5ff06f          	j	20f0 <main+0x224>
    fill_qparams(2U, &rng);
    2300:	05c10513          	addi	a0,sp,92
    2304:	04412483          	lw	s1,68(sp)
    2308:	04812403          	lw	s0,72(sp)
    230c:	04c12903          	lw	s2,76(sp)
    2310:	d34fe0ef          	jal	844 <fill_qparams.constprop.0>
    run_preact(regs, p_main, p_next, 513U, 2U);
    2314:	20100613          	li	a2,513
    2318:	000a8593          	mv	a1,s5
    231c:	000a0513          	mv	a0,s4
    2320:	a99fe0ef          	jal	db8 <run_preact.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
    2324:	80001737          	lui	a4,0x80001
    2328:	00001637          	lui	a2,0x1
    232c:	05c12783          	lw	a5,92(sp)
    2330:	05870b93          	addi	s7,a4,88 # 80001058 <w_buf>
    2334:	c0660613          	addi	a2,a2,-1018 # c06 <run_residual.constprop.0+0x306>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2338:	00196537          	lui	a0,0x196
    233c:	3c6ef5b7          	lui	a1,0x3c6ef
    2340:	00cb8633          	add	a2,s7,a2
    run_preact(regs, p_main, p_next, 513U, 2U);
    2344:	05870713          	addi	a4,a4,88
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2348:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    234c:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    2350:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    2354:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2358:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    235c:	0187d693          	srli	a3,a5,0x18
    2360:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    2364:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    2368:	fee614e3          	bne	a2,a4,2350 <main+0x484>
    236c:	80001537          	lui	a0,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2370:	001968b7          	lui	a7,0x196
    2374:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    2378:	40000e37          	lui	t3,0x40000
    237c:	80001837          	lui	a6,0x80001
    2380:	800015b7          	lui	a1,0x80001
    2384:	04050d93          	addi	s11,a0,64 # 80001040 <q_mult>
    2388:	00000693          	li	a3,0
    238c:	04c80813          	addi	a6,a6,76 # 8000104c <q_bias>
    2390:	03458c93          	addi	s9,a1,52 # 80001034 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2394:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18660d>
    2398:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    239c:	fffe0e93          	addi	t4,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    for (uint32_t c = 0; c < ch; ++c) {
    23a0:	00c00513          	li	a0,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    23a4:	031787b3          	mul	a5,a5,a7
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    23a8:	01068f33          	add	t5,a3,a6
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    23ac:	01b68333          	add	t1,a3,s11
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    23b0:	019685b3          	add	a1,a3,s9
    for (uint32_t c = 0; c < ch; ++c) {
    23b4:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    23b8:	00c787b3          	add	a5,a5,a2
    23bc:	03178733          	mul	a4,a5,a7
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    23c0:	0147d793          	srli	a5,a5,0x14
    23c4:	80078793          	addi	a5,a5,-2048
    23c8:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    23cc:	00c70733          	add	a4,a4,a2
    23d0:	031707b3          	mul	a5,a4,a7
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    23d4:	01d77733          	and	a4,a4,t4
    23d8:	01c76733          	or	a4,a4,t3
    23dc:	00e32023          	sw	a4,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    23e0:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    23e4:	0187d713          	srli	a4,a5,0x18
    23e8:	00777713          	andi	a4,a4,7
    23ec:	00570713          	addi	a4,a4,5
    23f0:	00e5a023          	sw	a4,0(a1)
    for (uint32_t c = 0; c < ch; ++c) {
    23f4:	faa698e3          	bne	a3,a0,23a4 <main+0x4d8>
    prof = (profile_t){0};
    23f8:	80001a37          	lui	s4,0x80001
    23fc:	01c00613          	li	a2,28
    2400:	00000593          	li	a1,0
    2404:	018a0513          	addi	a0,s4,24 # 80001018 <prof>
    2408:	04f12e23          	sw	a5,92(sp)
    240c:	354010ef          	jal	3760 <memset>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2410:	b0002773          	csrr	a4,mcycle
    for (uint32_t c = 0; c < 3U; ++c) {
    2414:	00001fb7          	lui	t6,0x1
    2418:	800017b7          	lui	a5,0x80001
    241c:	000d8513          	mv	a0,s11
    2420:	000c8593          	mv	a1,s9
    2424:	05810e13          	addi	t3,sp,88
    2428:	04c78813          	addi	a6,a5,76 # 8000104c <q_bias>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    242c:	00000893          	li	a7,0
    2430:	402a8693          	addi	a3,s5,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2434:	40000db7          	lui	s11,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2438:	00100c93          	li	s9,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    243c:	f8000393          	li	t2,-128
    2440:	07f00313          	li	t1,127
    for (uint32_t c = 0; c < 3U; ++c) {
    2444:	c06f8f93          	addi	t6,t6,-1018 # c06 <run_residual.constprop.0+0x306>
        for (uint32_t i = 0; i < flat_len; ++i)
    2448:	000a8793          	mv	a5,s5
    244c:	011b8eb3          	add	t4,s7,a7
        int32_t sum = 0;
    2450:	00000f13          	li	t5,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    2454:	00078603          	lb	a2,0(a5)
    2458:	000e8283          	lb	t0,0(t4)
        for (uint32_t i = 0; i < flat_len; ++i)
    245c:	00178793          	addi	a5,a5,1
    2460:	001e8e93          	addi	t4,t4,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    2464:	02560633          	mul	a2,a2,t0
    2468:	00cf0f33          	add	t5,t5,a2
        for (uint32_t i = 0; i < flat_len; ++i)
    246c:	fed794e3          	bne	a5,a3,2454 <main+0x588>
    const int32_t corrected = raw + q_bias[ch];
    2470:	00082603          	lw	a2,0(a6)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2474:	00052783          	lw	a5,0(a0)
    const uint32_t shift = q_shift[ch];
    2478:	0005a083          	lw	ra,0(a1)
    const int32_t corrected = raw + q_bias[ch];
    247c:	00cf0f33          	add	t5,t5,a2
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2480:	02ff0633          	mul	a2,t5,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2484:	001c92b3          	sll	t0,s9,ra
    2488:	fff28293          	addi	t0,t0,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    248c:	0012de93          	srli	t4,t0,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2490:	f8000993          	li	s3,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2494:	02ff1f33          	mulh	t5,t5,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2498:	01b607b3          	add	a5,a2,s11
    249c:	00c7b633          	sltu	a2,a5,a2
    24a0:	01f7d793          	srli	a5,a5,0x1f
    24a4:	01e60633          	add	a2,a2,t5
    24a8:	00161613          	slli	a2,a2,0x1
    24ac:	00f667b3          	or	a5,a2,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    24b0:	01f7d613          	srli	a2,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    24b4:	00f2f2b3          	and	t0,t0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    24b8:	00ce8eb3          	add	t4,t4,a2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    24bc:	005ebeb3          	sltu	t4,t4,t0
    24c0:	4017d7b3          	sra	a5,a5,ra
    24c4:	00fe87b3          	add	a5,t4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    24c8:	0077c863          	blt	a5,t2,24d8 <main+0x60c>
    24cc:	36f34663          	blt	t1,a5,2838 <main+0x96c>
    24d0:	01879993          	slli	s3,a5,0x18
    24d4:	4189d993          	srai	s3,s3,0x18
        out[c] = requant_sample(sum, c, -128);
    24d8:	013e0023          	sb	s3,0(t3)
    for (uint32_t c = 0; c < 3U; ++c) {
    24dc:	40288893          	addi	a7,a7,1026
    24e0:	001e0e13          	addi	t3,t3,1
    24e4:	00480813          	addi	a6,a6,4
    24e8:	00450513          	addi	a0,a0,4
    24ec:	00458593          	addi	a1,a1,4
    24f0:	f5f89ce3          	bne	a7,t6,2448 <main+0x57c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    24f4:	b0002ff3          	csrr	t6,mcycle
    const profile_t chosen = prof;
    24f8:	018a0a13          	addi	s4,s4,24
    24fc:	000a2883          	lw	a7,0(s4)
    2500:	004a2803          	lw	a6,4(s4)
    2504:	008a2503          	lw	a0,8(s4)
    2508:	00ca2583          	lw	a1,12(s4)
    250c:	010a2603          	lw	a2,16(s4)
    2510:	014a2683          	lw	a3,20(s4)
    2514:	018a2783          	lw	a5,24(s4)
    2518:	07112423          	sw	a7,104(sp)
    251c:	07012623          	sw	a6,108(sp)
    2520:	06a12823          	sw	a0,112(sp)
    2524:	06b12a23          	sw	a1,116(sp)
    2528:	06c12c23          	sw	a2,120(sp)
    252c:	06d12e23          	sw	a3,124(sp)
    2530:	08f12023          	sw	a5,128(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2534:	b00023f3          	csrr	t2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2538:	05810783          	lb	a5,88(sp)
    253c:	05910083          	lb	ra,89(sp)
    2540:	05a10283          	lb	t0,90(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2544:	b00026f3          	csrr	a3,mcycle
    verify_cycles += cycle() - t0;
    2548:	8101a603          	lw	a2,-2032(gp) # 80000010 <verify_cycles>
    254c:	06812803          	lw	a6,104(sp)
    2550:	06c12503          	lw	a0,108(sp)
    2554:	07012583          	lw	a1,112(sp)
    2558:	07412f03          	lw	t5,116(sp)
    255c:	07812e83          	lw	t4,120(sp)
    2560:	07c12e03          	lw	t3,124(sp)
    2564:	08012883          	lw	a7,128(sp)
    2568:	00c686b3          	add	a3,a3,a2
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    256c:	8141a603          	lw	a2,-2028(gp) # 80000014 <metric_count>
    verify_cycles += cycle() - t0;
    2570:	407686b3          	sub	a3,a3,t2
    2574:	80d1a823          	sw	a3,-2032(gp) # 80000010 <verify_cycles>
    metric_add(METRIC_DENSE, flat_len, 3U, 1U, total, h, 0U, chosen);
    2578:	09012223          	sw	a6,132(sp)
    257c:	08a12423          	sw	a0,136(sp)
    2580:	08b12623          	sw	a1,140(sp)
    2584:	09e12823          	sw	t5,144(sp)
    2588:	09d12a23          	sw	t4,148(sp)
    258c:	09c12c23          	sw	t3,152(sp)
    2590:	09112e23          	sw	a7,156(sp)
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
    2594:	03f00693          	li	a3,63
    2598:	0ac6ec63          	bltu	a3,a2,2650 <main+0x784>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    259c:	811caa37          	lui	s4,0x811ca
    25a0:	0ff7f693          	zext.b	a3,a5
    25a4:	dc5a0a13          	addi	s4,s4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    25a8:	010003b7          	lui	t2,0x1000
    25ac:	19338393          	addi	t2,t2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    25b0:	0146c6b3          	xor	a3,a3,s4
    25b4:	027686b3          	mul	a3,a3,t2
    25b8:	0ff0f093          	zext.b	ra,ra
    const uint32_t total = cycle() - t0;
    25bc:	40ef8fb3          	sub	t6,t6,a4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    25c0:	0ff2fb93          	zext.b	s7,t0
    m->kind = kind;
    25c4:	800002b7          	lui	t0,0x80000
    25c8:	01828293          	addi	t0,t0,24 # 80000018 <metrics>
    25cc:	00661a13          	slli	s4,a2,0x6
    25d0:	014287b3          	add	a5,t0,s4
    m->p = chosen;
    25d4:	00b7a423          	sw	a1,8(a5)
    m->index = metric_count;
    25d8:	02c7a023          	sw	a2,32(a5)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    25dc:	0016c733          	xor	a4,a3,ra
    25e0:	02770733          	mul	a4,a4,t2
    m->kind = kind;
    25e4:	00500093          	li	ra,5
    25e8:	0017ae23          	sw	ra,28(a5)
    m->len = len;
    25ec:	40200093          	li	ra,1026
    25f0:	0217a223          	sw	ra,36(a5)
    m->ch = ch;
    25f4:	00300093          	li	ra,3
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    25f8:	010506b3          	add	a3,a0,a6
    m->ch = ch;
    25fc:	0217a423          	sw	ra,40(a5)
    m->stride = stride;
    2600:	00100093          	li	ra,1
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
    2604:	00b686b3          	add	a3,a3,a1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2608:	01774733          	xor	a4,a4,s7
    260c:	02770733          	mul	a4,a4,t2
    m->stride = stride;
    2610:	0217a623          	sw	ra,44(a5)
    m->total = total;
    2614:	03f7a823          	sw	t6,48(a5)
    m->errors = errors;
    2618:	0207ae23          	sw	zero,60(a5)
    m->p = chosen;
    261c:	0107a023          	sw	a6,0(a5)
    2620:	00a7a223          	sw	a0,4(a5)
    2624:	01e7a623          	sw	t5,12(a5)
    2628:	01d7a823          	sw	t4,16(a5)
    262c:	01c7aa23          	sw	t3,20(a5)
    2630:	0117ac23          	sw	a7,24(a5)
    m->hash = hash;
    2634:	02e7ac23          	sw	a4,56(a5)
    m->other = total > accounted ? total - accounted : 0U;
    2638:	00000593          	li	a1,0
    263c:	21f6e263          	bltu	a3,t6,2840 <main+0x974>
    2640:	01428733          	add	a4,t0,s4
    ++metric_count;
    2644:	00160793          	addi	a5,a2,1
    m->other = total > accounted ? total - accounted : 0U;
    2648:	02b72a23          	sw	a1,52(a4)
    ++metric_count;
    264c:	80f1aa23          	sw	a5,-2028(gp) # 80000014 <metric_count>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2650:	b0002cf3          	csrr	s9,mcycle
    const uint32_t total_e2e = (t_end - t_start) - verify_cycles;
    2654:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    2658:	03c12703          	lw	a4,60(sp)
    const uint32_t non_conv = total_e2e - conv_cyc;
    265c:	06012a03          	lw	s4,96(sp)
    const uint32_t total_e2e = (t_end - t_start) - verify_cycles;
    2660:	00f707b3          	add	a5,a4,a5
    2664:	40fc8cb3          	sub	s9,s9,a5
    const uint32_t non_conv = total_e2e - conv_cyc;
    2668:	414c8a33          	sub	s4,s9,s4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    266c:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2670:	05814783          	lbu	a5,88(sp)
    2674:	811ca737          	lui	a4,0x811ca
    2678:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    267c:	010009b7          	lui	s3,0x1000
    2680:	19398993          	addi	s3,s3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2684:	00e7c7b3          	xor	a5,a5,a4
    2688:	033787b3          	mul	a5,a5,s3
    268c:	05914703          	lbu	a4,89(sp)
    2690:	05a14503          	lbu	a0,90(sp)
    2694:	00e7c7b3          	xor	a5,a5,a4
    2698:	033787b3          	mul	a5,a5,s3
    269c:	00f54bb3          	xor	s7,a0,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    26a0:	b0002873          	csrr	a6,mcycle
    verify_cycles += cycle() - t0;
    26a4:	8101a783          	lw	a5,-2032(gp) # 80000010 <verify_cycles>
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    26a8:	06412683          	lw	a3,100(sp)
    26ac:	000045b7          	lui	a1,0x4
    verify_cycles += cycle() - t0;
    26b0:	00f80833          	add	a6,a6,a5
    26b4:	40c80833          	sub	a6,a6,a2
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    26b8:	04012603          	lw	a2,64(sp)
    26bc:	00090793          	mv	a5,s2
    26c0:	000b0713          	mv	a4,s6
    26c4:	8e058593          	addi	a1,a1,-1824 # 38e0 <__fini_array_end+0x18>
    26c8:	fff50537          	lui	a0,0xfff50
    verify_cycles += cycle() - t0;
    26cc:	8101a823          	sw	a6,-2032(gp) # 80000010 <verify_cycles>
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    26d0:	054010ef          	jal	3724 <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    26d4:	033b8533          	mul	a0,s7,s3
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    26d8:	05a10883          	lb	a7,90(sp)
    26dc:	05910803          	lb	a6,89(sp)
    26e0:	05810783          	lb	a5,88(sp)
    26e4:	06012683          	lw	a3,96(sp)
    26e8:	000045b7          	lui	a1,0x4
    26ec:	01812223          	sw	s8,4(sp)
    26f0:	000a0713          	mv	a4,s4
    26f4:	000c8613          	mv	a2,s9
    26f8:	8fc58593          	addi	a1,a1,-1796 # 38fc <__fini_array_end+0x34>
    26fc:	00a12023          	sw	a0,0(sp)
    2700:	fff50537          	lui	a0,0xfff50
    2704:	020010ef          	jal	3724 <neorv32_uart_printf>
    for (uint32_t i = 0; i < metric_count; ++i) {
    2708:	8141a983          	lw	s3,-2028(gp) # 80000014 <metric_count>
    270c:	0a098063          	beqz	s3,27ac <main+0x8e0>
    2710:	80000937          	lui	s2,0x80000
    2714:	01890913          	addi	s2,s2,24 # 80000018 <metrics>
    2718:	00000a13          	li	s4,0
    uint32_t sw_red1 = 0, parity_errors = 0;
    271c:	00000993          	li	s3,0
    2720:	00004b37          	lui	s6,0x4
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2724:	00492503          	lw	a0,4(s2)
    2728:	00092583          	lw	a1,0(s2)
    272c:	01092083          	lw	ra,16(s2)
    2730:	03492383          	lw	t2,52(s2)
    2734:	00c92283          	lw	t0,12(s2)
    2738:	00892f83          	lw	t6,8(s2)
        parity_errors += m->errors;
    273c:	03c92303          	lw	t1,60(s2)
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2740:	02892783          	lw	a5,40(s2)
    2744:	03892f03          	lw	t5,56(s2)
    2748:	01892e83          	lw	t4,24(s2)
    274c:	01492e03          	lw	t3,20(s2)
    2750:	03092883          	lw	a7,48(s2)
    2754:	02c92803          	lw	a6,44(s2)
    2758:	02492703          	lw	a4,36(s2)
    275c:	02092683          	lw	a3,32(s2)
    2760:	01c92603          	lw	a2,28(s2)
    2764:	00a12223          	sw	a0,4(sp)
    2768:	00b12023          	sw	a1,0(sp)
    276c:	00112a23          	sw	ra,20(sp)
    2770:	00712823          	sw	t2,16(sp)
    2774:	00512623          	sw	t0,12(sp)
    2778:	01f12423          	sw	t6,8(sp)
    277c:	928b0593          	addi	a1,s6,-1752 # 3928 <__fini_array_end+0x60>
    2780:	fff50537          	lui	a0,0xfff50
        parity_errors += m->errors;
    2784:	006989b3          	add	s3,s3,t1
        LOG("AFIB_OP,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2788:	02612223          	sw	t1,36(sp)
    278c:	03e12023          	sw	t5,32(sp)
    2790:	01d12e23          	sw	t4,28(sp)
    2794:	01c12c23          	sw	t3,24(sp)
    2798:	78d000ef          	jal	3724 <neorv32_uart_printf>
    for (uint32_t i = 0; i < metric_count; ++i) {
    279c:	8141a783          	lw	a5,-2028(gp) # 80000014 <metric_count>
    27a0:	001a0a13          	addi	s4,s4,1
    27a4:	04090913          	addi	s2,s2,64
    27a8:	f6fa6ee3          	bltu	s4,a5,2724 <main+0x858>
    LOG("AFIB_PARITY,%u\n", parity_errors);
    27ac:	000045b7          	lui	a1,0x4
    27b0:	00098613          	mv	a2,s3
    27b4:	96458593          	addi	a1,a1,-1692 # 3964 <__fini_array_end+0x9c>
    27b8:	fff50537          	lui	a0,0xfff50
    27bc:	769000ef          	jal	3724 <neorv32_uart_printf>
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
    27c0:	800006b7          	lui	a3,0x80000
    27c4:	80000637          	lui	a2,0x80000
    27c8:	8081a783          	lw	a5,-2040(gp) # 80000008 <verify_mmio_w>
    27cc:	80c1a703          	lw	a4,-2036(gp) # 8000000c <verify_mmio_r>
    27d0:	0006a683          	lw	a3,0(a3) # 80000000 <total_mmio_w>
    27d4:	00462603          	lw	a2,4(a2) # 80000004 <total_mmio_r>
    27d8:	000045b7          	lui	a1,0x4
    27dc:	97458593          	addi	a1,a1,-1676 # 3974 <__fini_array_end+0xac>
    27e0:	fff50537          	lui	a0,0xfff50
    27e4:	741000ef          	jal	3724 <neorv32_uart_printf>
    LOG("AFIB_WINDOW,%u\n", verify_cycles);
    27e8:	8101a603          	lw	a2,-2032(gp) # 80000010 <verify_cycles>
    27ec:	000045b7          	lui	a1,0x4
    27f0:	99058593          	addi	a1,a1,-1648 # 3990 <__fini_array_end+0xc8>
    27f4:	fff50537          	lui	a0,0xfff50
    27f8:	72d000ef          	jal	3724 <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    27fc:	000045b7          	lui	a1,0x4
    2800:	9a058593          	addi	a1,a1,-1632 # 39a0 <__fini_array_end+0xd8>
    2804:	fff50537          	lui	a0,0xfff50
    2808:	71d000ef          	jal	3724 <neorv32_uart_printf>
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
    280c:	8c8492e3          	bne	s1,s0,20d0 <main+0x204>
    2810:	0d812403          	lw	s0,216(sp)
    2814:	0d412483          	lw	s1,212(sp)
    2818:	0d012903          	lw	s2,208(sp)
    281c:	0c812a03          	lw	s4,200(sp)
    2820:	0c012b03          	lw	s6,192(sp)
    2824:	0bc12b83          	lw	s7,188(sp)
    2828:	0b812c03          	lw	s8,184(sp)
    282c:	0b012d03          	lw	s10,176(sp)
    2830:	01303533          	snez	a0,s3
    2834:	8c1ff06f          	j	20f4 <main+0x228>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2838:	07f00993          	li	s3,127
    283c:	c9dff06f          	j	24d8 <main+0x60c>
    m->other = total > accounted ? total - accounted : 0U;
    2840:	40df85b3          	sub	a1,t6,a3
    2844:	dfdff06f          	j	2640 <main+0x774>

00002848 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    2848:	000047b7          	lui	a5,0x4
    284c:	9b078793          	addi	a5,a5,-1616 # 39b0 <__fini_array_end+0xe8>
    2850:	0047a683          	lw	a3,4(a5)
    2854:	0087a703          	lw	a4,8(a5)
    2858:	0007a803          	lw	a6,0(a5)
    285c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    2860:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    2864:	00d12823          	sw	a3,16(sp)
    2868:	00e12a23          	sw	a4,20(sp)
    286c:	00f12c23          	sw	a5,24(sp)
    2870:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    2874:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    2878:	ffe60693          	addi	a3,a2,-2
    287c:	00e00793          	li	a5,14
    tmp[i] = 0;
    2880:	02012023          	sw	zero,32(sp)
    2884:	02012223          	sw	zero,36(sp)
    2888:	02012423          	sw	zero,40(sp)
    288c:	02012623          	sw	zero,44(sp)
    2890:	02012823          	sw	zero,48(sp)
    2894:	02012a23          	sw	zero,52(sp)
    2898:	02012c23          	sw	zero,56(sp)
    289c:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    28a0:	03f10713          	addi	a4,sp,63
    28a4:	04d7e463          	bltu	a5,a3,28ec <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    28a8:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    28ac:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    28b0:	00058693          	mv	a3,a1
    28b4:	04078793          	addi	a5,a5,64
    28b8:	002787b3          	add	a5,a5,sp
    28bc:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    28c0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    28c4:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    28c8:	fec6f0e3          	bgeu	a3,a2,28a8 <neorv32_aux_itoa+0x60>
    28cc:	01c10793          	addi	a5,sp,28
    28d0:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    28d4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    28d8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    28dc:	00070663          	beqz	a4,28e8 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    28e0:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    28e4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    28e8:	fef696e3          	bne	a3,a5,28d4 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    28ec:	00050023          	sb	zero,0(a0)
}
    28f0:	04010113          	addi	sp,sp,64
    28f4:	00008067          	ret

000028f8 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    28f8:	34011073          	csrw	mscratch,sp
    28fc:	f8010113          	addi	sp,sp,-128
    2900:	00112223          	sw	ra,4(sp)
    2904:	340110f3          	csrrw	ra,mscratch,sp
    2908:	00112423          	sw	ra,8(sp)
    290c:	00312623          	sw	gp,12(sp)
    2910:	00412823          	sw	tp,16(sp)
    2914:	00512a23          	sw	t0,20(sp)
    2918:	00612c23          	sw	t1,24(sp)
    291c:	00712e23          	sw	t2,28(sp)
    2920:	02812023          	sw	s0,32(sp)
    2924:	02912223          	sw	s1,36(sp)
    2928:	02a12423          	sw	a0,40(sp)
    292c:	02b12623          	sw	a1,44(sp)
    2930:	02c12823          	sw	a2,48(sp)
    2934:	02d12a23          	sw	a3,52(sp)
    2938:	02e12c23          	sw	a4,56(sp)
    293c:	02f12e23          	sw	a5,60(sp)
    2940:	05012023          	sw	a6,64(sp)
    2944:	05112223          	sw	a7,68(sp)
    2948:	05212423          	sw	s2,72(sp)
    294c:	05312623          	sw	s3,76(sp)
    2950:	05412823          	sw	s4,80(sp)
    2954:	05512a23          	sw	s5,84(sp)
    2958:	05612c23          	sw	s6,88(sp)
    295c:	05712e23          	sw	s7,92(sp)
    2960:	07812023          	sw	s8,96(sp)
    2964:	07912223          	sw	s9,100(sp)
    2968:	07a12423          	sw	s10,104(sp)
    296c:	07b12623          	sw	s11,108(sp)
    2970:	07c12823          	sw	t3,112(sp)
    2974:	07d12a23          	sw	t4,116(sp)
    2978:	07e12c23          	sw	t5,120(sp)
    297c:	07f12e23          	sw	t6,124(sp)
    2980:	34202573          	csrr	a0,mcause
    2984:	01855593          	srli	a1,a0,0x18
    2988:	01f57613          	andi	a2,a0,31
    298c:	00261613          	slli	a2,a2,0x2
    2990:	00b60633          	add	a2,a2,a1
    2994:	80003517          	auipc	a0,0x80003
    2998:	2dc50513          	addi	a0,a0,732 # 80005c70 <__neorv32_rte_vector_lut>
    299c:	00a60633          	add	a2,a2,a0
    29a0:	00062603          	lw	a2,0(a2)
    29a4:	000600e7          	jalr	a2
    29a8:	34202573          	csrr	a0,mcause
    29ac:	00054c63          	bltz	a0,29c4 <__neorv32_rte_core+0xcc>
    29b0:	00100593          	li	a1,1
    29b4:	00b50863          	beq	a0,a1,29c4 <__neorv32_rte_core+0xcc>
    29b8:	341025f3          	csrr	a1,mepc
    29bc:	00458513          	addi	a0,a1,4
    29c0:	34151073          	csrw	mepc,a0
    29c4:	00412083          	lw	ra,4(sp)
    29c8:	00c12183          	lw	gp,12(sp)
    29cc:	01012203          	lw	tp,16(sp)
    29d0:	01412283          	lw	t0,20(sp)
    29d4:	01812303          	lw	t1,24(sp)
    29d8:	01c12383          	lw	t2,28(sp)
    29dc:	02012403          	lw	s0,32(sp)
    29e0:	02412483          	lw	s1,36(sp)
    29e4:	02812503          	lw	a0,40(sp)
    29e8:	02c12583          	lw	a1,44(sp)
    29ec:	03012603          	lw	a2,48(sp)
    29f0:	03412683          	lw	a3,52(sp)
    29f4:	03812703          	lw	a4,56(sp)
    29f8:	03c12783          	lw	a5,60(sp)
    29fc:	04012803          	lw	a6,64(sp)
    2a00:	04412883          	lw	a7,68(sp)
    2a04:	04812903          	lw	s2,72(sp)
    2a08:	04c12983          	lw	s3,76(sp)
    2a0c:	05012a03          	lw	s4,80(sp)
    2a10:	05412a83          	lw	s5,84(sp)
    2a14:	05812b03          	lw	s6,88(sp)
    2a18:	05c12b83          	lw	s7,92(sp)
    2a1c:	06012c03          	lw	s8,96(sp)
    2a20:	06412c83          	lw	s9,100(sp)
    2a24:	06812d03          	lw	s10,104(sp)
    2a28:	06c12d83          	lw	s11,108(sp)
    2a2c:	07012e03          	lw	t3,112(sp)
    2a30:	07412e83          	lw	t4,116(sp)
    2a34:	07812f03          	lw	t5,120(sp)
    2a38:	07c12f83          	lw	t6,124(sp)
    2a3c:	00812103          	lw	sp,8(sp)
    2a40:	30200073          	mret

00002a44 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    2a44:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a48:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    2a4c:	02112e23          	sw	ra,60(sp)
    2a50:	02912a23          	sw	s1,52(sp)
    2a54:	03212823          	sw	s2,48(sp)
    2a58:	03312623          	sw	s3,44(sp)
    2a5c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a60:	00d000ef          	jal	326c <neorv32_uart_available>
    2a64:	0c051463          	bnez	a0,2b2c <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2a68:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2a6c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a70:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2a74:	08078e63          	beqz	a5,2b10 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a78:	7f4000ef          	jal	326c <neorv32_uart_available>
    2a7c:	0c051263          	bnez	a0,2b40 <__neorv32_rte_panic+0xfc>
    2a80:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2a84:	00b7d713          	srli	a4,a5,0xb
    2a88:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a8c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2a90:	04070263          	beqz	a4,2ad4 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2a94:	7d8000ef          	jal	326c <neorv32_uart_available>
    2a98:	0a051e63          	bnez	a0,2b54 <__neorv32_rte_panic+0x110>
    2a9c:	34202973          	csrr	s2,mcause
  switch (cause) {
    2aa0:	00b00793          	li	a5,11
    2aa4:	0527fa63          	bgeu	a5,s2,2af8 <__neorv32_rte_panic+0xb4>
    2aa8:	800007b7          	lui	a5,0x80000
    2aac:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    2ab0:	00f907b3          	add	a5,s2,a5
    2ab4:	01c00713          	li	a4,28
    2ab8:	0af76863          	bltu	a4,a5,2b68 <__neorv32_rte_panic+0x124>
    2abc:	00004737          	lui	a4,0x4
    2ac0:	00279793          	slli	a5,a5,0x2
    2ac4:	ce870713          	addi	a4,a4,-792 # 3ce8 <__fini_array_end+0x420>
    2ac8:	00e787b3          	add	a5,a5,a4
    2acc:	0007a783          	lw	a5,0(a5)
    2ad0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ad4:	798000ef          	jal	326c <neorv32_uart_available>
    2ad8:	fc0502e3          	beqz	a0,2a9c <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    2adc:	000045b7          	lui	a1,0x4
    2ae0:	9f458593          	addi	a1,a1,-1548 # 39f4 <__fini_array_end+0x12c>
    2ae4:	fff50537          	lui	a0,0xfff50
    2ae8:	06d000ef          	jal	3354 <neorv32_uart_puts>
    2aec:	34202973          	csrr	s2,mcause
  switch (cause) {
    2af0:	00b00793          	li	a5,11
    2af4:	fb27eae3          	bltu	a5,s2,2aa8 <__neorv32_rte_panic+0x64>
    2af8:	00004737          	lui	a4,0x4
    2afc:	00291793          	slli	a5,s2,0x2
    2b00:	d5c70713          	addi	a4,a4,-676 # 3d5c <__fini_array_end+0x494>
    2b04:	00e787b3          	add	a5,a5,a4
    2b08:	0007a783          	lw	a5,0(a5)
    2b0c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b10:	75c000ef          	jal	326c <neorv32_uart_available>
    2b14:	f60506e3          	beqz	a0,2a80 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b18:	000045b7          	lui	a1,0x4
    2b1c:	9e858593          	addi	a1,a1,-1560 # 39e8 <__fini_array_end+0x120>
    2b20:	fff50537          	lui	a0,0xfff50
    2b24:	031000ef          	jal	3354 <neorv32_uart_puts>
}
    2b28:	f59ff06f          	j	2a80 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b2c:	000045b7          	lui	a1,0x4
    2b30:	9c458593          	addi	a1,a1,-1596 # 39c4 <__fini_array_end+0xfc>
    2b34:	fff50537          	lui	a0,0xfff50
    2b38:	01d000ef          	jal	3354 <neorv32_uart_puts>
}
    2b3c:	f2dff06f          	j	2a68 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b40:	000045b7          	lui	a1,0x4
    2b44:	9e058593          	addi	a1,a1,-1568 # 39e0 <__fini_array_end+0x118>
    2b48:	fff50537          	lui	a0,0xfff50
    2b4c:	009000ef          	jal	3354 <neorv32_uart_puts>
}
    2b50:	f31ff06f          	j	2a80 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2b54:	000045b7          	lui	a1,0x4
    2b58:	9f058593          	addi	a1,a1,-1552 # 39f0 <__fini_array_end+0x128>
    2b5c:	fff50537          	lui	a0,0xfff50
    2b60:	7f4000ef          	jal	3354 <neorv32_uart_puts>
}
    2b64:	f39ff06f          	j	2a9c <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b68:	fff50537          	lui	a0,0xfff50
    2b6c:	700000ef          	jal	326c <neorv32_uart_available>
    2b70:	64051863          	bnez	a0,31c0 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    2b74:	000044b7          	lui	s1,0x4
    2b78:	cd448493          	addi	s1,s1,-812 # 3cd4 <__fini_array_end+0x40c>
    2b7c:	0004a583          	lw	a1,0(s1)
    2b80:	0044a603          	lw	a2,4(s1)
    2b84:	0084a683          	lw	a3,8(s1)
    2b88:	00c4a703          	lw	a4,12(s1)
    2b8c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2b90:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2b94:	00b12623          	sw	a1,12(sp)
    2b98:	00c12823          	sw	a2,16(sp)
    2b9c:	00d12a23          	sw	a3,20(sp)
    2ba0:	00e12c23          	sw	a4,24(sp)
    2ba4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ba8:	6c4000ef          	jal	326c <neorv32_uart_available>
    2bac:	50051c63          	bnez	a0,30c4 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2bb0:	00100993          	li	s3,1
    2bb4:	0480006f          	j	2bfc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2bb8:	fff50537          	lui	a0,0xfff50
    2bbc:	000044b7          	lui	s1,0x4
    2bc0:	6ac000ef          	jal	326c <neorv32_uart_available>
    2bc4:	cd448493          	addi	s1,s1,-812 # 3cd4 <__fini_array_end+0x40c>
    2bc8:	fe0504e3          	beqz	a0,2bb0 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    2bcc:	000045b7          	lui	a1,0x4
    2bd0:	a2858593          	addi	a1,a1,-1496 # 3a28 <__fini_array_end+0x160>
    2bd4:	fff50537          	lui	a0,0xfff50
    2bd8:	77c000ef          	jal	3354 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2bdc:	00100993          	li	s3,1
    2be0:	01c0006f          	j	2bfc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2be4:	fff50537          	lui	a0,0xfff50
    2be8:	684000ef          	jal	326c <neorv32_uart_available>
    2bec:	5e051463          	bnez	a0,31d4 <__neorv32_rte_panic_halt+0x4a8>
    2bf0:	000044b7          	lui	s1,0x4
  uint32_t fatal = 0;
    2bf4:	00000993          	li	s3,0
    2bf8:	cd448493          	addi	s1,s1,-812 # 3cd4 <__fini_array_end+0x40c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2bfc:	fff50537          	lui	a0,0xfff50
    2c00:	66c000ef          	jal	326c <neorv32_uart_available>
    2c04:	58051063          	bnez	a0,3184 <__neorv32_rte_panic_halt+0x458>
    2c08:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    2c0c:	0004a583          	lw	a1,0(s1)
    2c10:	0044a603          	lw	a2,4(s1)
    2c14:	0084a683          	lw	a3,8(s1)
    2c18:	00c4a703          	lw	a4,12(s1)
    2c1c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c20:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2c24:	00b12623          	sw	a1,12(sp)
    2c28:	00c12823          	sw	a2,16(sp)
    2c2c:	00d12a23          	sw	a3,20(sp)
    2c30:	00e12c23          	sw	a4,24(sp)
    2c34:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c38:	634000ef          	jal	326c <neorv32_uart_available>
    2c3c:	4e051863          	bnez	a0,312c <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c40:	fff50537          	lui	a0,0xfff50
    2c44:	628000ef          	jal	326c <neorv32_uart_available>
    2c48:	4c051863          	bnez	a0,3118 <__neorv32_rte_panic_halt+0x3ec>
    2c4c:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    2c50:	0004a583          	lw	a1,0(s1)
    2c54:	0044a603          	lw	a2,4(s1)
    2c58:	0084a683          	lw	a3,8(s1)
    2c5c:	00c4a703          	lw	a4,12(s1)
    2c60:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c64:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2c68:	00b12623          	sw	a1,12(sp)
    2c6c:	00c12823          	sw	a2,16(sp)
    2c70:	00d12a23          	sw	a3,20(sp)
    2c74:	00e12c23          	sw	a4,24(sp)
    2c78:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c7c:	5f0000ef          	jal	326c <neorv32_uart_available>
    2c80:	02051a63          	bnez	a0,2cb4 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    2c84:	08094063          	bltz	s2,2d04 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    2c88:	08099c63          	bnez	s3,2d20 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2c8c:	fff50537          	lui	a0,0xfff50
    2c90:	5dc000ef          	jal	326c <neorv32_uart_available>
    2c94:	0a051663          	bnez	a0,2d40 <__neorv32_rte_panic_halt+0x14>
}
    2c98:	03c12083          	lw	ra,60(sp)
    2c9c:	03412483          	lw	s1,52(sp)
    2ca0:	03012903          	lw	s2,48(sp)
    2ca4:	02c12983          	lw	s3,44(sp)
    2ca8:	02812a03          	lw	s4,40(sp)
    2cac:	04010113          	addi	sp,sp,64
    2cb0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    2cb4:	03000593          	li	a1,48
    2cb8:	fff50537          	lui	a0,0xfff50
    2cbc:	02812c23          	sw	s0,56(sp)
    2cc0:	680000ef          	jal	3340 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2cc4:	07800593          	li	a1,120
    2cc8:	fff50537          	lui	a0,0xfff50
    2ccc:	674000ef          	jal	3340 <neorv32_uart_putc>
    2cd0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    2cd4:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2cd8:	008a57b3          	srl	a5,s4,s0
    2cdc:	00f7f793          	andi	a5,a5,15
    2ce0:	02078793          	addi	a5,a5,32
    2ce4:	002787b3          	add	a5,a5,sp
    2ce8:	fec7c583          	lbu	a1,-20(a5)
    2cec:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2cf0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2cf4:	64c000ef          	jal	3340 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2cf8:	fe9410e3          	bne	s0,s1,2cd8 <__neorv32_rte_panic+0x294>
    2cfc:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    2d00:	f80954e3          	bgez	s2,2c88 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d04:	fff50537          	lui	a0,0xfff50
    2d08:	564000ef          	jal	326c <neorv32_uart_available>
    2d0c:	4a051063          	bnez	a0,31ac <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    2d10:	00100793          	li	a5,1
    2d14:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2d18:	3047b073          	csrc	mie,a5
  if (fatal) {
    2d1c:	f60988e3          	beqz	s3,2c8c <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d20:	fff50537          	lui	a0,0xfff50
    2d24:	548000ef          	jal	326c <neorv32_uart_available>
    2d28:	46051863          	bnez	a0,3198 <__neorv32_rte_panic_halt+0x46c>

00002d2c <__neorv32_rte_panic_halt>:
    asm volatile (
    2d2c:	10500073          	wfi
    2d30:	ffdff06f          	j	2d2c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d34:	fff50537          	lui	a0,0xfff50
    2d38:	534000ef          	jal	326c <neorv32_uart_available>
    2d3c:	f4050ee3          	beqz	a0,2c98 <__neorv32_rte_panic+0x254>
}
    2d40:	03c12083          	lw	ra,60(sp)
    2d44:	03412483          	lw	s1,52(sp)
    2d48:	03012903          	lw	s2,48(sp)
    2d4c:	02c12983          	lw	s3,44(sp)
    2d50:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    2d54:	000045b7          	lui	a1,0x4
    2d58:	cb858593          	addi	a1,a1,-840 # 3cb8 <__fini_array_end+0x3f0>
    2d5c:	fff50537          	lui	a0,0xfff50
}
    2d60:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    2d64:	5f00006f          	j	3354 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d68:	fff50537          	lui	a0,0xfff50
    2d6c:	500000ef          	jal	326c <neorv32_uart_available>
    2d70:	46051c63          	bnez	a0,31e8 <__neorv32_rte_panic_halt+0x4bc>
    2d74:	000044b7          	lui	s1,0x4
    2d78:	cd448493          	addi	s1,s1,-812 # 3cd4 <__fini_array_end+0x40c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2d7c:	00100993          	li	s3,1
    2d80:	e7dff06f          	j	2bfc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2d84:	fff50537          	lui	a0,0xfff50
    2d88:	4e4000ef          	jal	326c <neorv32_uart_available>
    2d8c:	e60502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2d90:	000045b7          	lui	a1,0x4
    2d94:	a8c58593          	addi	a1,a1,-1396 # 3a8c <__fini_array_end+0x1c4>
    2d98:	fff50537          	lui	a0,0xfff50
    2d9c:	5b8000ef          	jal	3354 <neorv32_uart_puts>
}
    2da0:	e51ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2da4:	fff50537          	lui	a0,0xfff50
    2da8:	4c4000ef          	jal	326c <neorv32_uart_available>
    2dac:	e40502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2db0:	000045b7          	lui	a1,0x4
    2db4:	aa858593          	addi	a1,a1,-1368 # 3aa8 <__fini_array_end+0x1e0>
    2db8:	fff50537          	lui	a0,0xfff50
    2dbc:	598000ef          	jal	3354 <neorv32_uart_puts>
}
    2dc0:	e31ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2dc4:	fff50537          	lui	a0,0xfff50
    2dc8:	4a4000ef          	jal	326c <neorv32_uart_available>
    2dcc:	e20502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2dd0:	000045b7          	lui	a1,0x4
    2dd4:	abc58593          	addi	a1,a1,-1348 # 3abc <__fini_array_end+0x1f4>
    2dd8:	fff50537          	lui	a0,0xfff50
    2ddc:	578000ef          	jal	3354 <neorv32_uart_puts>
}
    2de0:	e11ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2de4:	fff50537          	lui	a0,0xfff50
    2de8:	484000ef          	jal	326c <neorv32_uart_available>
    2dec:	e00502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2df0:	000045b7          	lui	a1,0x4
    2df4:	adc58593          	addi	a1,a1,-1316 # 3adc <__fini_array_end+0x214>
    2df8:	fff50537          	lui	a0,0xfff50
    2dfc:	558000ef          	jal	3354 <neorv32_uart_puts>
}
    2e00:	df1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e04:	fff50537          	lui	a0,0xfff50
    2e08:	464000ef          	jal	326c <neorv32_uart_available>
    2e0c:	de0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e10:	000045b7          	lui	a1,0x4
    2e14:	a6058593          	addi	a1,a1,-1440 # 3a60 <__fini_array_end+0x198>
    2e18:	fff50537          	lui	a0,0xfff50
    2e1c:	538000ef          	jal	3354 <neorv32_uart_puts>
}
    2e20:	dd1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e24:	fff50537          	lui	a0,0xfff50
    2e28:	444000ef          	jal	326c <neorv32_uart_available>
    2e2c:	dc0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e30:	000045b7          	lui	a1,0x4
    2e34:	a7858593          	addi	a1,a1,-1416 # 3a78 <__fini_array_end+0x1b0>
    2e38:	fff50537          	lui	a0,0xfff50
    2e3c:	518000ef          	jal	3354 <neorv32_uart_puts>
}
    2e40:	db1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e44:	fff50537          	lui	a0,0xfff50
    2e48:	424000ef          	jal	326c <neorv32_uart_available>
    2e4c:	da0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e50:	000045b7          	lui	a1,0x4
    2e54:	a4858593          	addi	a1,a1,-1464 # 3a48 <__fini_array_end+0x180>
    2e58:	fff50537          	lui	a0,0xfff50
    2e5c:	4f8000ef          	jal	3354 <neorv32_uart_puts>
}
    2e60:	d91ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e64:	fff50537          	lui	a0,0xfff50
    2e68:	404000ef          	jal	326c <neorv32_uart_available>
    2e6c:	d80502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e70:	000045b7          	lui	a1,0x4
    2e74:	b2858593          	addi	a1,a1,-1240 # 3b28 <__fini_array_end+0x260>
    2e78:	fff50537          	lui	a0,0xfff50
    2e7c:	4d8000ef          	jal	3354 <neorv32_uart_puts>
}
    2e80:	d71ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2e84:	fff50537          	lui	a0,0xfff50
    2e88:	3e4000ef          	jal	326c <neorv32_uart_available>
    2e8c:	d60502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2e90:	000045b7          	lui	a1,0x4
    2e94:	b1458593          	addi	a1,a1,-1260 # 3b14 <__fini_array_end+0x24c>
    2e98:	fff50537          	lui	a0,0xfff50
    2e9c:	4b8000ef          	jal	3354 <neorv32_uart_puts>
}
    2ea0:	d51ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ea4:	fff50537          	lui	a0,0xfff50
    2ea8:	3c4000ef          	jal	326c <neorv32_uart_available>
    2eac:	d40502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2eb0:	000045b7          	lui	a1,0x4
    2eb4:	c3c58593          	addi	a1,a1,-964 # 3c3c <__fini_array_end+0x374>
    2eb8:	fff50537          	lui	a0,0xfff50
    2ebc:	498000ef          	jal	3354 <neorv32_uart_puts>
}
    2ec0:	d31ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ec4:	fff50537          	lui	a0,0xfff50
    2ec8:	3a4000ef          	jal	326c <neorv32_uart_available>
    2ecc:	d20502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ed0:	000045b7          	lui	a1,0x4
    2ed4:	b6458593          	addi	a1,a1,-1180 # 3b64 <__fini_array_end+0x29c>
    2ed8:	fff50537          	lui	a0,0xfff50
    2edc:	478000ef          	jal	3354 <neorv32_uart_puts>
}
    2ee0:	d11ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2ee4:	fff50537          	lui	a0,0xfff50
    2ee8:	384000ef          	jal	326c <neorv32_uart_available>
    2eec:	d00502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ef0:	000045b7          	lui	a1,0x4
    2ef4:	c2c58593          	addi	a1,a1,-980 # 3c2c <__fini_array_end+0x364>
    2ef8:	fff50537          	lui	a0,0xfff50
    2efc:	458000ef          	jal	3354 <neorv32_uart_puts>
}
    2f00:	cf1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f04:	fff50537          	lui	a0,0xfff50
    2f08:	364000ef          	jal	326c <neorv32_uart_available>
    2f0c:	ce0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f10:	000045b7          	lui	a1,0x4
    2f14:	b5458593          	addi	a1,a1,-1196 # 3b54 <__fini_array_end+0x28c>
    2f18:	fff50537          	lui	a0,0xfff50
    2f1c:	438000ef          	jal	3354 <neorv32_uart_puts>
}
    2f20:	cd1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f24:	fff50537          	lui	a0,0xfff50
    2f28:	344000ef          	jal	326c <neorv32_uart_available>
    2f2c:	cc0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f30:	000045b7          	lui	a1,0x4
    2f34:	b4058593          	addi	a1,a1,-1216 # 3b40 <__fini_array_end+0x278>
    2f38:	fff50537          	lui	a0,0xfff50
    2f3c:	418000ef          	jal	3354 <neorv32_uart_puts>
}
    2f40:	cb1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f44:	fff50537          	lui	a0,0xfff50
    2f48:	324000ef          	jal	326c <neorv32_uart_available>
    2f4c:	ca0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f50:	000045b7          	lui	a1,0x4
    2f54:	c1858593          	addi	a1,a1,-1000 # 3c18 <__fini_array_end+0x350>
    2f58:	fff50537          	lui	a0,0xfff50
    2f5c:	3f8000ef          	jal	3354 <neorv32_uart_puts>
}
    2f60:	c91ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f64:	fff50537          	lui	a0,0xfff50
    2f68:	304000ef          	jal	326c <neorv32_uart_available>
    2f6c:	c80502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f70:	000045b7          	lui	a1,0x4
    2f74:	c0858593          	addi	a1,a1,-1016 # 3c08 <__fini_array_end+0x340>
    2f78:	fff50537          	lui	a0,0xfff50
    2f7c:	3d8000ef          	jal	3354 <neorv32_uart_puts>
}
    2f80:	c71ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2f84:	fff50537          	lui	a0,0xfff50
    2f88:	2e4000ef          	jal	326c <neorv32_uart_available>
    2f8c:	c60502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2f90:	000045b7          	lui	a1,0x4
    2f94:	bf858593          	addi	a1,a1,-1032 # 3bf8 <__fini_array_end+0x330>
    2f98:	fff50537          	lui	a0,0xfff50
    2f9c:	3b8000ef          	jal	3354 <neorv32_uart_puts>
}
    2fa0:	c51ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2fa4:	fff50537          	lui	a0,0xfff50
    2fa8:	2c4000ef          	jal	326c <neorv32_uart_available>
    2fac:	c40502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2fb0:	000045b7          	lui	a1,0x4
    2fb4:	be858593          	addi	a1,a1,-1048 # 3be8 <__fini_array_end+0x320>
    2fb8:	fff50537          	lui	a0,0xfff50
    2fbc:	398000ef          	jal	3354 <neorv32_uart_puts>
}
    2fc0:	c31ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2fc4:	fff50537          	lui	a0,0xfff50
    2fc8:	2a4000ef          	jal	326c <neorv32_uart_available>
    2fcc:	c20502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2fd0:	000045b7          	lui	a1,0x4
    2fd4:	bd858593          	addi	a1,a1,-1064 # 3bd8 <__fini_array_end+0x310>
    2fd8:	fff50537          	lui	a0,0xfff50
    2fdc:	378000ef          	jal	3354 <neorv32_uart_puts>
}
    2fe0:	c11ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2fe4:	fff50537          	lui	a0,0xfff50
    2fe8:	284000ef          	jal	326c <neorv32_uart_available>
    2fec:	c00502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    2ff0:	000045b7          	lui	a1,0x4
    2ff4:	bc858593          	addi	a1,a1,-1080 # 3bc8 <__fini_array_end+0x300>
    2ff8:	fff50537          	lui	a0,0xfff50
    2ffc:	358000ef          	jal	3354 <neorv32_uart_puts>
}
    3000:	bf1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3004:	fff50537          	lui	a0,0xfff50
    3008:	264000ef          	jal	326c <neorv32_uart_available>
    300c:	be0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    3010:	000045b7          	lui	a1,0x4
    3014:	bb858593          	addi	a1,a1,-1096 # 3bb8 <__fini_array_end+0x2f0>
    3018:	fff50537          	lui	a0,0xfff50
    301c:	338000ef          	jal	3354 <neorv32_uart_puts>
}
    3020:	bd1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3024:	fff50537          	lui	a0,0xfff50
    3028:	244000ef          	jal	326c <neorv32_uart_available>
    302c:	bc0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    3030:	000045b7          	lui	a1,0x4
    3034:	ba858593          	addi	a1,a1,-1112 # 3ba8 <__fini_array_end+0x2e0>
    3038:	fff50537          	lui	a0,0xfff50
    303c:	318000ef          	jal	3354 <neorv32_uart_puts>
}
    3040:	bb1ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3044:	fff50537          	lui	a0,0xfff50
    3048:	224000ef          	jal	326c <neorv32_uart_available>
    304c:	ba0502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    3050:	000045b7          	lui	a1,0x4
    3054:	b9458593          	addi	a1,a1,-1132 # 3b94 <__fini_array_end+0x2cc>
    3058:	fff50537          	lui	a0,0xfff50
    305c:	2f8000ef          	jal	3354 <neorv32_uart_puts>
}
    3060:	b91ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3064:	fff50537          	lui	a0,0xfff50
    3068:	204000ef          	jal	326c <neorv32_uart_available>
    306c:	b80502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    3070:	000045b7          	lui	a1,0x4
    3074:	b8458593          	addi	a1,a1,-1148 # 3b84 <__fini_array_end+0x2bc>
    3078:	fff50537          	lui	a0,0xfff50
    307c:	2d8000ef          	jal	3354 <neorv32_uart_puts>
}
    3080:	b71ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3084:	fff50537          	lui	a0,0xfff50
    3088:	1e4000ef          	jal	326c <neorv32_uart_available>
    308c:	b60502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    3090:	000045b7          	lui	a1,0x4
    3094:	b7458593          	addi	a1,a1,-1164 # 3b74 <__fini_array_end+0x2ac>
    3098:	fff50537          	lui	a0,0xfff50
    309c:	2b8000ef          	jal	3354 <neorv32_uart_puts>
}
    30a0:	b51ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    30a4:	fff50537          	lui	a0,0xfff50
    30a8:	1c4000ef          	jal	326c <neorv32_uart_available>
    30ac:	b40502e3          	beqz	a0,2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    30b0:	000045b7          	lui	a1,0x4
    30b4:	afc58593          	addi	a1,a1,-1284 # 3afc <__fini_array_end+0x234>
    30b8:	fff50537          	lui	a0,0xfff50
    30bc:	298000ef          	jal	3354 <neorv32_uart_puts>
}
    30c0:	b31ff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    30c4:	03000593          	li	a1,48
    30c8:	fff50537          	lui	a0,0xfff50
    30cc:	02812c23          	sw	s0,56(sp)
    30d0:	270000ef          	jal	3340 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    30d4:	07800593          	li	a1,120
    30d8:	fff50537          	lui	a0,0xfff50
    30dc:	264000ef          	jal	3340 <neorv32_uart_putc>
    30e0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    30e4:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    30e8:	008957b3          	srl	a5,s2,s0
    30ec:	00f7f793          	andi	a5,a5,15
    30f0:	02078793          	addi	a5,a5,32
    30f4:	002787b3          	add	a5,a5,sp
    30f8:	fec7c583          	lbu	a1,-20(a5)
    30fc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    3100:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    3104:	23c000ef          	jal	3340 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    3108:	ff3410e3          	bne	s0,s3,30e8 <__neorv32_rte_panic_halt+0x3bc>
    310c:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    3110:	00100993          	li	s3,1
    3114:	ae9ff06f          	j	2bfc <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    3118:	000045b7          	lui	a1,0x4
    311c:	c6858593          	addi	a1,a1,-920 # 3c68 <__fini_array_end+0x3a0>
    3120:	fff50537          	lui	a0,0xfff50
    3124:	230000ef          	jal	3354 <neorv32_uart_puts>
}
    3128:	b25ff06f          	j	2c4c <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    312c:	03000593          	li	a1,48
    3130:	fff50537          	lui	a0,0xfff50
    3134:	02812c23          	sw	s0,56(sp)
    3138:	03512223          	sw	s5,36(sp)
    313c:	204000ef          	jal	3340 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    3140:	07800593          	li	a1,120
    3144:	fff50537          	lui	a0,0xfff50
    3148:	1f8000ef          	jal	3340 <neorv32_uart_putc>
    314c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    3150:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    3154:	008a57b3          	srl	a5,s4,s0
    3158:	00f7f793          	andi	a5,a5,15
    315c:	02078793          	addi	a5,a5,32
    3160:	002787b3          	add	a5,a5,sp
    3164:	fec7c583          	lbu	a1,-20(a5)
    3168:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    316c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    3170:	1d0000ef          	jal	3340 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    3174:	ff5410e3          	bne	s0,s5,3154 <__neorv32_rte_panic_halt+0x428>
    3178:	03812403          	lw	s0,56(sp)
    317c:	02412a83          	lw	s5,36(sp)
    3180:	ac1ff06f          	j	2c40 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    3184:	000045b7          	lui	a1,0x4
    3188:	c6058593          	addi	a1,a1,-928 # 3c60 <__fini_array_end+0x398>
    318c:	fff50537          	lui	a0,0xfff50
    3190:	1c4000ef          	jal	3354 <neorv32_uart_puts>
}
    3194:	a75ff06f          	j	2c08 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    3198:	000045b7          	lui	a1,0x4
    319c:	c8858593          	addi	a1,a1,-888 # 3c88 <__fini_array_end+0x3c0>
    31a0:	fff50537          	lui	a0,0xfff50
    31a4:	1b0000ef          	jal	3354 <neorv32_uart_puts>
}
    31a8:	b85ff06f          	j	2d2c <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    31ac:	000045b7          	lui	a1,0x4
    31b0:	c7058593          	addi	a1,a1,-912 # 3c70 <__fini_array_end+0x3a8>
    31b4:	fff50537          	lui	a0,0xfff50
    31b8:	19c000ef          	jal	3354 <neorv32_uart_puts>
}
    31bc:	b55ff06f          	j	2d10 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    31c0:	000045b7          	lui	a1,0x4
    31c4:	c4c58593          	addi	a1,a1,-948 # 3c4c <__fini_array_end+0x384>
    31c8:	fff50537          	lui	a0,0xfff50
    31cc:	188000ef          	jal	3354 <neorv32_uart_puts>
}
    31d0:	9a5ff06f          	j	2b74 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    31d4:	000045b7          	lui	a1,0x4
    31d8:	a1458593          	addi	a1,a1,-1516 # 3a14 <__fini_array_end+0x14c>
    31dc:	fff50537          	lui	a0,0xfff50
    31e0:	174000ef          	jal	3354 <neorv32_uart_puts>
}
    31e4:	a0dff06f          	j	2bf0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    31e8:	000045b7          	lui	a1,0x4
    31ec:	9f858593          	addi	a1,a1,-1544 # 39f8 <__fini_array_end+0x130>
    31f0:	fff50537          	lui	a0,0xfff50
    31f4:	160000ef          	jal	3354 <neorv32_uart_puts>
    31f8:	b7dff06f          	j	2d74 <__neorv32_rte_panic_halt+0x48>

000031fc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    31fc:	000027b7          	lui	a5,0x2
    3200:	80078793          	addi	a5,a5,-2048 # 1800 <run_pool.constprop.0+0x4b4>
    3204:	30079073          	csrw	mstatus,a5
    3208:	00000793          	li	a5,0
    320c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    3210:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    3214:	04079063          	bnez	a5,3254 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    3218:	000035b7          	lui	a1,0x3
    321c:	80006637          	lui	a2,0x80006
    3220:	a4458593          	addi	a1,a1,-1468 # 2a44 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    3224:	00000713          	li	a4,0
    3228:	c7060613          	addi	a2,a2,-912 # 80005c70 <__neorv32_rte_vector_lut>
    322c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    3230:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    3234:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    3238:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    323c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    3240:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    3244:	00f607b3          	add	a5,a2,a5
    3248:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    324c:	00170713          	addi	a4,a4,1
    3250:	fea710e3          	bne	a4,a0,3230 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    3254:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    3258:	000037b7          	lui	a5,0x3
    325c:	8f878793          	addi	a5,a5,-1800 # 28f8 <__neorv32_rte_core>
    3260:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    3264:	30579073          	csrw	mtvec,a5
}
    3268:	00008067          	ret

0000326c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    326c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    3270:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    3274:	02e50463          	beq	a0,a4,329c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    3278:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    327c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    3280:	00e78463          	beq	a5,a4,3288 <neorv32_uart_available+0x1c>
  }
}
    3284:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    3288:	fffe07b7          	lui	a5,0xfffe0
    328c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    3290:	020007b7          	lui	a5,0x2000
    3294:	00f57533          	and	a0,a0,a5
}
    3298:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    329c:	fffe07b7          	lui	a5,0xfffe0
    32a0:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    32a4:	000207b7          	lui	a5,0x20
    32a8:	00f57533          	and	a0,a0,a5
    32ac:	00008067          	ret

000032b0 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    32b0:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    32b4:	fffe07b7          	lui	a5,0xfffe0
    32b8:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    32bc:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    32c0:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    32c4:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    32c8:	00000693          	li	a3,0
    32cc:	02f77c63          	bgeu	a4,a5,3304 <neorv32_uart_setup+0x54>
    32d0:	3ff00593          	li	a1,1023
    32d4:	0100006f          	j	32e4 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    32d8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    32dc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    32e0:	00f5fe63          	bgeu	a1,a5,32fc <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    32e4:	ffe68713          	addi	a4,a3,-2
    32e8:	ffd77713          	andi	a4,a4,-3
    32ec:	fe0716e3          	bnez	a4,32d8 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    32f0:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    32f4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    32f8:	fef5e6e3          	bltu	a1,a5,32e4 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    32fc:	00369693          	slli	a3,a3,0x3
    3300:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    3304:	fff78793          	addi	a5,a5,-1
    3308:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    330c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    3310:	00679793          	slli	a5,a5,0x6
    3314:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xc0d8>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    3318:	00e67733          	and	a4,a2,a4
    331c:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    3320:	00b7f7b3          	and	a5,a5,a1
    3324:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    3328:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    332c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    3330:	00d50463          	beq	a0,a3,3338 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    3334:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    3338:	00e52023          	sw	a4,0(a0)
}
    333c:	00008067          	ret

00003340 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3340:	00052783          	lw	a5,0(a0)
    3344:	00c79713          	slli	a4,a5,0xc
    3348:	fe075ce3          	bgez	a4,3340 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    334c:	00b52223          	sw	a1,4(a0)
}
    3350:	00008067          	ret

00003354 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    3354:	0005c683          	lbu	a3,0(a1)
    3358:	00158613          	addi	a2,a1,1
    335c:	02068663          	beqz	a3,3388 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    3360:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3364:	00d00813          	li	a6,13
    if (c == '\n') {
    3368:	02b68263          	beq	a3,a1,338c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    336c:	00052783          	lw	a5,0(a0)
    3370:	00c79713          	slli	a4,a5,0xc
    3374:	fe075ce3          	bgez	a4,336c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3378:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    337c:	00064683          	lbu	a3,0(a2)
    3380:	00160613          	addi	a2,a2,1
    3384:	fe0692e3          	bnez	a3,3368 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    3388:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    338c:	00052783          	lw	a5,0(a0)
    3390:	00c79713          	slli	a4,a5,0xc
    3394:	fe075ce3          	bgez	a4,338c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3398:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    339c:	fd1ff06f          	j	336c <neorv32_uart_puts+0x18>

000033a0 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    33a0:	fa010113          	addi	sp,sp,-96
    33a4:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    33a8:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    33ac:	00012623          	sw	zero,12(sp)
    33b0:	00012823          	sw	zero,16(sp)
    33b4:	00012a23          	sw	zero,20(sp)
    33b8:	00012c23          	sw	zero,24(sp)
    33bc:	00012e23          	sw	zero,28(sp)
    33c0:	02012023          	sw	zero,32(sp)
    33c4:	02012223          	sw	zero,36(sp)
    33c8:	02012423          	sw	zero,40(sp)
    33cc:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    33d0:	0c070663          	beqz	a4,349c <neorv32_uart_vprintf+0xfc>
    33d4:	05212823          	sw	s2,80(sp)
    33d8:	05312623          	sw	s3,76(sp)
    33dc:	00004937          	lui	s2,0x4
    33e0:	000049b7          	lui	s3,0x4
    33e4:	04812c23          	sw	s0,88(sp)
    33e8:	04912a23          	sw	s1,84(sp)
    33ec:	05412423          	sw	s4,72(sp)
    33f0:	05512223          	sw	s5,68(sp)
    33f4:	00060813          	mv	a6,a2
    33f8:	05612023          	sw	s6,64(sp)
    33fc:	03712e23          	sw	s7,60(sp)
    3400:	00050413          	mv	s0,a0
    3404:	00158613          	addi	a2,a1,1
    3408:	02500493          	li	s1,37
    340c:	00a00a93          	li	s5,10
    3410:	de590913          	addi	s2,s2,-539 # 3de5 <_ctype_+0x1>
    3414:	00100a13          	li	s4,1
    3418:	d8c98993          	addi	s3,s3,-628 # 3d8c <__fini_array_end+0x4c4>
    if (c == '%') {
    341c:	2a971c63          	bne	a4,s1,36d4 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    3420:	0015c783          	lbu	a5,1(a1)
    3424:	00258b13          	addi	s6,a1,2
    3428:	01278733          	add	a4,a5,s2
    342c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    3430:	00377713          	andi	a4,a4,3
    3434:	09470c63          	beq	a4,s4,34cc <neorv32_uart_vprintf+0x12c>
      switch (c) {
    3438:	02978063          	beq	a5,s1,3458 <neorv32_uart_vprintf+0xb8>
    343c:	f9d78713          	addi	a4,a5,-99
    3440:	01500693          	li	a3,21
    3444:	06e6e263          	bltu	a3,a4,34a8 <neorv32_uart_vprintf+0x108>
    3448:	00271713          	slli	a4,a4,0x2
    344c:	01370733          	add	a4,a4,s3
    3450:	00072703          	lw	a4,0(a4)
    3454:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3458:	00042783          	lw	a5,0(s0)
    345c:	00c79713          	slli	a4,a5,0xc
    3460:	fe075ce3          	bgez	a4,3458 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3464:	02500793          	li	a5,37
    3468:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    346c:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    3470:	0005c703          	lbu	a4,0(a1)
    3474:	00158613          	addi	a2,a1,1
    3478:	fa0712e3          	bnez	a4,341c <neorv32_uart_vprintf+0x7c>
    347c:	05812403          	lw	s0,88(sp)
    3480:	05412483          	lw	s1,84(sp)
    3484:	05012903          	lw	s2,80(sp)
    3488:	04c12983          	lw	s3,76(sp)
    348c:	04812a03          	lw	s4,72(sp)
    3490:	04412a83          	lw	s5,68(sp)
    3494:	04012b03          	lw	s6,64(sp)
    3498:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    349c:	05c12083          	lw	ra,92(sp)
    34a0:	06010113          	addi	sp,sp,96
    34a4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    34a8:	00042703          	lw	a4,0(s0)
    34ac:	00c71693          	slli	a3,a4,0xc
    34b0:	fe06dce3          	bgez	a3,34a8 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    34b4:	02500713          	li	a4,37
    34b8:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    34bc:	00042703          	lw	a4,0(s0)
    34c0:	00c71693          	slli	a3,a4,0xc
    34c4:	fe06dce3          	bgez	a3,34bc <neorv32_uart_vprintf+0x11c>
    34c8:	fa1ff06f          	j	3468 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    34cc:	02078793          	addi	a5,a5,32
    34d0:	0ff7f793          	zext.b	a5,a5
    34d4:	f65ff06f          	j	3438 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    34d8:	00082583          	lw	a1,0(a6)
    34dc:	01000613          	li	a2,16
    34e0:	00c10513          	addi	a0,sp,12
    34e4:	00480b93          	addi	s7,a6,4
    34e8:	b60ff0ef          	jal	2848 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    34ec:	00c10513          	addi	a0,sp,12
    34f0:	34c000ef          	jal	383c <strlen>
          while (i--) { // add leading zeros
    34f4:	00700693          	li	a3,7
    34f8:	00800793          	li	a5,8
    34fc:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3500:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    3504:	fff00613          	li	a2,-1
    3508:	00f50e63          	beq	a0,a5,3524 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    350c:	00042783          	lw	a5,0(s0)
    3510:	00c79713          	slli	a4,a5,0xc
    3514:	fe075ce3          	bgez	a4,350c <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3518:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    351c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    3520:	fec696e3          	bne	a3,a2,350c <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    3524:	00c14683          	lbu	a3,12(sp)
    3528:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    352c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3530:	00d00513          	li	a0,13
  while ((c = *s++)) {
    3534:	02068263          	beqz	a3,3558 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    3538:	02b68663          	beq	a3,a1,3564 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    353c:	00042783          	lw	a5,0(s0)
    3540:	00c79713          	slli	a4,a5,0xc
    3544:	fe075ce3          	bgez	a4,353c <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    3548:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    354c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3550:	fff64683          	lbu	a3,-1(a2)
    3554:	fe0692e3          	bnez	a3,3538 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    3558:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    355c:	000b0593          	mv	a1,s6
    3560:	f11ff06f          	j	3470 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3564:	00042783          	lw	a5,0(s0)
    3568:	00c79713          	slli	a4,a5,0xc
    356c:	fe075ce3          	bgez	a4,3564 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3570:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3574:	fc9ff06f          	j	353c <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    3578:	00082583          	lw	a1,0(a6)
    357c:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    3580:	1805c463          	bltz	a1,3708 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    3584:	00a00613          	li	a2,10
    3588:	00c10513          	addi	a0,sp,12
    358c:	abcff0ef          	jal	2848 <neorv32_aux_itoa>
  while ((c = *s++)) {
    3590:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    3594:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    3598:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    359c:	ec068ae3          	beqz	a3,3470 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    35a0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    35a4:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    35a8:	00d00513          	li	a0,13
    if (c == '\n') {
    35ac:	02b68263          	beq	a3,a1,35d0 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35b0:	00042783          	lw	a5,0(s0)
    35b4:	00c79713          	slli	a4,a5,0xc
    35b8:	fe075ce3          	bgez	a4,35b0 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    35bc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    35c0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    35c4:	fff64683          	lbu	a3,-1(a2)
    35c8:	f80688e3          	beqz	a3,3558 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    35cc:	feb692e3          	bne	a3,a1,35b0 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35d0:	00042783          	lw	a5,0(s0)
    35d4:	00c79713          	slli	a4,a5,0xc
    35d8:	fe075ce3          	bgez	a4,35d0 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    35dc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35e0:	fd1ff06f          	j	35b0 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    35e4:	00082683          	lw	a3,0(a6)
    35e8:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    35ec:	00042783          	lw	a5,0(s0)
    35f0:	00c79713          	slli	a4,a5,0xc
    35f4:	fe075ce3          	bgez	a4,35ec <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    35f8:	0ff6f793          	zext.b	a5,a3
    35fc:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    3600:	000b0593          	mv	a1,s6
}
    3604:	e6dff06f          	j	3470 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    3608:	00082583          	lw	a1,0(a6)
    360c:	00a00613          	li	a2,10
    3610:	00c10513          	addi	a0,sp,12
    3614:	00480b93          	addi	s7,a6,4
    3618:	a30ff0ef          	jal	2848 <neorv32_aux_itoa>
  while ((c = *s++)) {
    361c:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    3620:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    3624:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    3628:	e40684e3          	beqz	a3,3470 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    362c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    3630:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3634:	00d00513          	li	a0,13
    if (c == '\n') {
    3638:	02b68263          	beq	a3,a1,365c <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    363c:	00042783          	lw	a5,0(s0)
    3640:	00c79713          	slli	a4,a5,0xc
    3644:	fe075ce3          	bgez	a4,363c <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    3648:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    364c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3650:	fff64683          	lbu	a3,-1(a2)
    3654:	f00682e3          	beqz	a3,3558 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    3658:	feb692e3          	bne	a3,a1,363c <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    365c:	00042783          	lw	a5,0(s0)
    3660:	00c79713          	slli	a4,a5,0xc
    3664:	fe075ce3          	bgez	a4,365c <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3668:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    366c:	fd1ff06f          	j	363c <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    3670:	00082503          	lw	a0,0(a6)
    3674:	00480893          	addi	a7,a6,4
    3678:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    367c:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    3680:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    3684:	00150513          	addi	a0,a0,1
    3688:	de0684e3          	beqz	a3,3470 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    368c:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3690:	00d00593          	li	a1,13
    if (c == '\n') {
    3694:	02c68663          	beq	a3,a2,36c0 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3698:	00042783          	lw	a5,0(s0)
    369c:	00c79713          	slli	a4,a5,0xc
    36a0:	fe075ce3          	bgez	a4,3698 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    36a4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    36a8:	00054683          	lbu	a3,0(a0)
    36ac:	00150513          	addi	a0,a0,1
    36b0:	fe0692e3          	bnez	a3,3694 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    36b4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    36b8:	000b0593          	mv	a1,s6
    36bc:	db5ff06f          	j	3470 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    36c0:	00042783          	lw	a5,0(s0)
    36c4:	00c79713          	slli	a4,a5,0xc
    36c8:	fe075ce3          	bgez	a4,36c0 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    36cc:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    36d0:	fc9ff06f          	j	3698 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    36d4:	01570e63          	beq	a4,s5,36f0 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    36d8:	00042783          	lw	a5,0(s0)
    36dc:	00c79693          	slli	a3,a5,0xc
    36e0:	fe06dce3          	bgez	a3,36d8 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    36e4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    36e8:	00060593          	mv	a1,a2
}
    36ec:	d85ff06f          	j	3470 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    36f0:	00042783          	lw	a5,0(s0)
    36f4:	00c79693          	slli	a3,a5,0xc
    36f8:	fe06dce3          	bgez	a3,36f0 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    36fc:	00d00793          	li	a5,13
    3700:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3704:	fd5ff06f          	j	36d8 <neorv32_uart_vprintf+0x338>
            n = -n;
    3708:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    370c:	00042783          	lw	a5,0(s0)
    3710:	00c79713          	slli	a4,a5,0xc
    3714:	fe075ce3          	bgez	a4,370c <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3718:	02d00793          	li	a5,45
    371c:	00f42223          	sw	a5,4(s0)
}
    3720:	e65ff06f          	j	3584 <neorv32_uart_vprintf+0x1e4>

00003724 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3724:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    3728:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    372c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    3730:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3734:	00112e23          	sw	ra,28(sp)
    3738:	02d12623          	sw	a3,44(sp)
    373c:	02e12823          	sw	a4,48(sp)
    3740:	02f12a23          	sw	a5,52(sp)
    3744:	03012c23          	sw	a6,56(sp)
    3748:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    374c:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    3750:	c51ff0ef          	jal	33a0 <neorv32_uart_vprintf>
  va_end(args);
}
    3754:	01c12083          	lw	ra,28(sp)
    3758:	04010113          	addi	sp,sp,64
    375c:	00008067          	ret

00003760 <memset>:
    3760:	00f00313          	li	t1,15
    3764:	00050713          	mv	a4,a0
    3768:	02c37e63          	bgeu	t1,a2,37a4 <memset+0x44>
    376c:	00f77793          	andi	a5,a4,15
    3770:	0a079063          	bnez	a5,3810 <memset+0xb0>
    3774:	08059263          	bnez	a1,37f8 <memset+0x98>
    3778:	ff067693          	andi	a3,a2,-16
    377c:	00f67613          	andi	a2,a2,15
    3780:	00e686b3          	add	a3,a3,a4
    3784:	00b72023          	sw	a1,0(a4)
    3788:	00b72223          	sw	a1,4(a4)
    378c:	00b72423          	sw	a1,8(a4)
    3790:	00b72623          	sw	a1,12(a4)
    3794:	01070713          	addi	a4,a4,16
    3798:	fed766e3          	bltu	a4,a3,3784 <memset+0x24>
    379c:	00061463          	bnez	a2,37a4 <memset+0x44>
    37a0:	00008067          	ret
    37a4:	40c306b3          	sub	a3,t1,a2
    37a8:	00269693          	slli	a3,a3,0x2
    37ac:	00000297          	auipc	t0,0x0
    37b0:	005686b3          	add	a3,a3,t0
    37b4:	00c68067          	jr	12(a3)
    37b8:	00b70723          	sb	a1,14(a4)
    37bc:	00b706a3          	sb	a1,13(a4)
    37c0:	00b70623          	sb	a1,12(a4)
    37c4:	00b705a3          	sb	a1,11(a4)
    37c8:	00b70523          	sb	a1,10(a4)
    37cc:	00b704a3          	sb	a1,9(a4)
    37d0:	00b70423          	sb	a1,8(a4)
    37d4:	00b703a3          	sb	a1,7(a4)
    37d8:	00b70323          	sb	a1,6(a4)
    37dc:	00b702a3          	sb	a1,5(a4)
    37e0:	00b70223          	sb	a1,4(a4)
    37e4:	00b701a3          	sb	a1,3(a4)
    37e8:	00b70123          	sb	a1,2(a4)
    37ec:	00b700a3          	sb	a1,1(a4)
    37f0:	00b70023          	sb	a1,0(a4)
    37f4:	00008067          	ret
    37f8:	0ff5f593          	zext.b	a1,a1
    37fc:	00859693          	slli	a3,a1,0x8
    3800:	00d5e5b3          	or	a1,a1,a3
    3804:	01059693          	slli	a3,a1,0x10
    3808:	00d5e5b3          	or	a1,a1,a3
    380c:	f6dff06f          	j	3778 <memset+0x18>
    3810:	00279693          	slli	a3,a5,0x2
    3814:	00000297          	auipc	t0,0x0
    3818:	005686b3          	add	a3,a3,t0
    381c:	00008293          	mv	t0,ra
    3820:	fa0680e7          	jalr	-96(a3)
    3824:	00028093          	mv	ra,t0
    3828:	ff078793          	addi	a5,a5,-16
    382c:	40f70733          	sub	a4,a4,a5
    3830:	00f60633          	add	a2,a2,a5
    3834:	f6c378e3          	bgeu	t1,a2,37a4 <memset+0x44>
    3838:	f3dff06f          	j	3774 <memset+0x14>

0000383c <strlen>:
    383c:	00357793          	andi	a5,a0,3
    3840:	00050713          	mv	a4,a0
    3844:	04079c63          	bnez	a5,389c <strlen+0x60>
    3848:	7f7f86b7          	lui	a3,0x7f7f8
    384c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    3850:	fff00593          	li	a1,-1
    3854:	00072603          	lw	a2,0(a4)
    3858:	00470713          	addi	a4,a4,4
    385c:	00d677b3          	and	a5,a2,a3
    3860:	00d787b3          	add	a5,a5,a3
    3864:	00c7e7b3          	or	a5,a5,a2
    3868:	00d7e7b3          	or	a5,a5,a3
    386c:	feb784e3          	beq	a5,a1,3854 <strlen+0x18>
    3870:	ffc74683          	lbu	a3,-4(a4)
    3874:	40a707b3          	sub	a5,a4,a0
    3878:	04068463          	beqz	a3,38c0 <strlen+0x84>
    387c:	ffd74683          	lbu	a3,-3(a4)
    3880:	02068c63          	beqz	a3,38b8 <strlen+0x7c>
    3884:	ffe74503          	lbu	a0,-2(a4)
    3888:	00a03533          	snez	a0,a0
    388c:	00f50533          	add	a0,a0,a5
    3890:	ffe50513          	addi	a0,a0,-2
    3894:	00008067          	ret
    3898:	fa0688e3          	beqz	a3,3848 <strlen+0xc>
    389c:	00074783          	lbu	a5,0(a4)
    38a0:	00170713          	addi	a4,a4,1
    38a4:	00377693          	andi	a3,a4,3
    38a8:	fe0798e3          	bnez	a5,3898 <strlen+0x5c>
    38ac:	40a70733          	sub	a4,a4,a0
    38b0:	fff70513          	addi	a0,a4,-1
    38b4:	00008067          	ret
    38b8:	ffd78513          	addi	a0,a5,-3
    38bc:	00008067          	ret
    38c0:	ffc78513          	addi	a0,a5,-4
    38c4:	00008067          	ret
