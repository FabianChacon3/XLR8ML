
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80008217          	auipc	tp,0x80008
       8:	ffc20213          	addi	tp,tp,-4 # 80008000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <run_afib_layer.constprop.2+0x9c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00004397          	auipc	t2,0x4
      38:	48038393          	addi	t2,t2,1152 # 44b4 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <q_shift>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <q_shift>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <q_shift>
      54:	80004597          	auipc	a1,0x80004
      58:	1c458593          	addi	a1,a1,452 # 80004218 <__crt0_bss_end>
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
      e0:	00872103          	lw	sp,8(a4) # fff44008 <__crt0_stack_top+0x7ff3c008>
      e4:	00c72603          	lw	a2,12(a4)
      e8:	fff40737          	lui	a4,0xfff40
      ec:	00072223          	sw	zero,4(a4) # fff40004 <__crt0_stack_top+0x7ff38004>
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
     120:	00004417          	auipc	s0,0x4
     124:	d7440413          	addi	s0,s0,-652 # 3e94 <__fini_array_end>
  la    x9, __init_array_end
     128:	00004497          	auipc	s1,0x4
     12c:	d6c48493          	addi	s1,s1,-660 # 3e94 <__fini_array_end>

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
     148:	2b460613          	addi	a2,a2,692 # 23f8 <main>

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
     180:	00004417          	auipc	s0,0x4
     184:	d1440413          	addi	s0,s0,-748 # 3e94 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00004497          	auipc	s1,0x4
     18c:	d0c48493          	addi	s1,s1,-756 # 3e94 <__fini_array_end>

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
    return value;
}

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

000001e4 <conv1d_c.constprop.0>:

static __attribute__((noinline)) void conv1d_c(
    const int8_t *in, const int8_t *w, int32_t *acc, int8_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t c_out, int32_t clamp_min) {
    for (uint32_t pos = 0; pos < len_in; ++pos) {
     1e4:	80000eb7          	lui	t4,0x80000
static __attribute__((noinline)) void conv1d_c(
     1e8:	fe010113          	addi	sp,sp,-32
     1ec:	0c0e8e93          	addi	t4,t4,192 # 800000c0 <acc_buf>
     1f0:	800033b7          	lui	t2,0x80003
     1f4:	800012b7          	lui	t0,0x80001
     1f8:	00812e23          	sw	s0,28(sp)
     1fc:	00912c23          	sw	s1,24(sp)
     200:	01212a23          	sw	s2,20(sp)
     204:	01312823          	sw	s3,16(sp)
     208:	01412623          	sw	s4,12(sp)
        const int32_t first_in = (int32_t)pos - PAD_LEFT;
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     20c:	000e8f13          	mv	t5,t4
     210:	00750f93          	addi	t6,a0,7
     214:	ff950413          	addi	s0,a0,-7
     218:	11438393          	addi	t2,t2,276 # 80003114 <act_buf>
     21c:	11028293          	addi	t0,t0,272 # 80001110 <w_buf>
     220:	ff900e13          	li	t3,-7
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     224:	41fe5713          	srai	a4,t3,0x1f
     228:	41c007b3          	neg	a5,t3
     22c:	00e7f7b3          	and	a5,a5,a4
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     230:	00fe0713          	addi	a4,t3,15
     234:	00078313          	mv	t1,a5
     238:	1ca74663          	blt	a4,a0,404 <conv1d_c.constprop.0+0x220>
        int32_t sums[2] = {0, 0};
     23c:	00000693          	li	a3,0
     240:	00000613          	li	a2,0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     244:	000f8493          	mv	s1,t6
     248:	07f7f663          	bgeu	a5,t6,2b4 <conv1d_c.constprop.0+0xd0>
     24c:	007e0713          	addi	a4,t3,7
     250:	00f70733          	add	a4,a4,a5
     254:	00171713          	slli	a4,a4,0x1
     258:	00279793          	slli	a5,a5,0x2
     25c:	00770733          	add	a4,a4,t2
     260:	005787b3          	add	a5,a5,t0
        int32_t sums[2] = {0, 0};
     264:	00000693          	li	a3,0
     268:	00000613          	li	a2,0
            const int8_t *in_ptr = in + (uint32_t)(first_in + (int32_t)tap) * c_in;
            const int8_t *w_ptr = w + tap * c_in * c_out;
            for (uint32_t ic = 0; ic < c_in; ++ic) {
                const int32_t a = in_ptr[ic];
     26c:	ff270a03          	lb	s4,-14(a4)
                for (uint32_t oc = 0; oc < c_out; ++oc)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     270:	00078903          	lb	s2,0(a5)
     274:	00178883          	lb	a7,1(a5)
                const int32_t a = in_ptr[ic];
     278:	ff370983          	lb	s3,-13(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     27c:	00278803          	lb	a6,2(a5)
     280:	00378583          	lb	a1,3(a5)
     284:	03490933          	mul	s2,s2,s4
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     288:	00130313          	addi	t1,t1,1
     28c:	00270713          	addi	a4,a4,2
     290:	00478793          	addi	a5,a5,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     294:	034888b3          	mul	a7,a7,s4
     298:	00c90633          	add	a2,s2,a2
     29c:	03380833          	mul	a6,a6,s3
     2a0:	00d886b3          	add	a3,a7,a3
     2a4:	033585b3          	mul	a1,a1,s3
     2a8:	01060633          	add	a2,a2,a6
     2ac:	00b686b3          	add	a3,a3,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     2b0:	fa936ee3          	bltu	t1,s1,26c <conv1d_c.constprop.0+0x88>
            }
        }
        for (uint32_t oc = 0; oc < c_out; ++oc)
            acc[pos * c_out + oc] = sums[oc];
     2b4:	00cf2023          	sw	a2,0(t5)
     2b8:	00df2223          	sw	a3,4(t5)
    for (uint32_t pos = 0; pos < len_in; ++pos) {
     2bc:	001e0e13          	addi	t3,t3,1
     2c0:	008f0f13          	addi	t5,t5,8
     2c4:	ffff8f93          	addi	t6,t6,-1
     2c8:	f5c41ee3          	bne	s0,t3,224 <conv1d_c.constprop.0+0x40>
    for (uint32_t pos = 0; pos < len_in; ++pos) {
        for (uint32_t c = 0; c < c_out; ++c) {
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
            const int64_t product = (int64_t)corrected * q_mult[c];
            const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
            const uint32_t shift = q_shift[c];
     2cc:	800007b7          	lui	a5,0x80000
     2d0:	00078793          	mv	a5,a5
     2d4:	0007af83          	lw	t6,0(a5) # 80000000 <q_shift>
     2d8:	0047af03          	lw	t5,4(a5)
            const int64_t product = (int64_t)corrected * q_mult[c];
     2dc:	80000737          	lui	a4,0x80000
            const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     2e0:	00100793          	li	a5,1
            const int64_t product = (int64_t)corrected * q_mult[c];
     2e4:	04070713          	addi	a4,a4,64 # 80000040 <q_mult>
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
     2e8:	88018693          	addi	a3,gp,-1920 # 80000080 <q_bias>
            const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     2ec:	01f79e33          	sll	t3,a5,t6
            const int64_t product = (int64_t)corrected * q_mult[c];
     2f0:	00072303          	lw	t1,0(a4)
            const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     2f4:	01e797b3          	sll	a5,a5,t5
            const int64_t product = (int64_t)corrected * q_mult[c];
     2f8:	00472883          	lw	a7,4(a4)
     2fc:	00351613          	slli	a2,a0,0x3
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
     300:	0006a483          	lw	s1,0(a3)
     304:	0046a403          	lw	s0,4(a3)
            const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     308:	fffe0e13          	addi	t3,t3,-1
     30c:	fff78813          	addi	a6,a5,-1
     310:	800026b7          	lui	a3,0x80002
     314:	01d60633          	add	a2,a2,t4
            const uint32_t threshold = (mask >> 1) + (high < 0);
     318:	001e5393          	srli	t2,t3,0x1
     31c:	00185293          	srli	t0,a6,0x1
     320:	11068693          	addi	a3,a3,272 # 80002110 <out_buf>
            const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     324:	40000537          	lui	a0,0x40000
            const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
            out[pos * c_out + c] = q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     328:	07f00913          	li	s2,127
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
     32c:	000ea783          	lw	a5,0(t4)
            out[pos * c_out + c] = q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     330:	00000a13          	li	s4,0
     334:	00000593          	li	a1,0
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
     338:	00f487b3          	add	a5,s1,a5
            const int64_t product = (int64_t)corrected * q_mult[c];
     33c:	02678733          	mul	a4,a5,t1
     340:	026799b3          	mulh	s3,a5,t1
            const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     344:	00a707b3          	add	a5,a4,a0
     348:	00e7b733          	sltu	a4,a5,a4
     34c:	01f7d793          	srli	a5,a5,0x1f
     350:	01370733          	add	a4,a4,s3
     354:	00171713          	slli	a4,a4,0x1
     358:	00f707b3          	add	a5,a4,a5
            const uint32_t threshold = (mask >> 1) + (high < 0);
     35c:	01f7d993          	srli	s3,a5,0x1f
            const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     360:	00fe7733          	and	a4,t3,a5
            const uint32_t threshold = (mask >> 1) + (high < 0);
     364:	007989b3          	add	s3,s3,t2
            const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     368:	00e9b733          	sltu	a4,s3,a4
     36c:	41f7d7b3          	sra	a5,a5,t6
     370:	00f707b3          	add	a5,a4,a5
            out[pos * c_out + c] = q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     374:	0007c863          	bltz	a5,384 <conv1d_c.constprop.0+0x1a0>
     378:	07f00a13          	li	s4,127
     37c:	00f94463          	blt	s2,a5,384 <conv1d_c.constprop.0+0x1a0>
     380:	00078a13          	mv	s4,a5
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
     384:	004ea783          	lw	a5,4(t4)
            out[pos * c_out + c] = q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     388:	01468023          	sb	s4,0(a3)
    for (uint32_t pos = 0; pos < len_in; ++pos) {
     38c:	008e8e93          	addi	t4,t4,8
            const int32_t corrected = acc[pos * c_out + c] + q_bias[c];
     390:	00f407b3          	add	a5,s0,a5
            const int64_t product = (int64_t)corrected * q_mult[c];
     394:	03178733          	mul	a4,a5,a7
     398:	031799b3          	mulh	s3,a5,a7
            const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     39c:	00a707b3          	add	a5,a4,a0
     3a0:	00e7b733          	sltu	a4,a5,a4
     3a4:	01f7d793          	srli	a5,a5,0x1f
     3a8:	01370733          	add	a4,a4,s3
     3ac:	00171713          	slli	a4,a4,0x1
     3b0:	00f707b3          	add	a5,a4,a5
            const uint32_t threshold = (mask >> 1) + (high < 0);
     3b4:	01f7d993          	srli	s3,a5,0x1f
            const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3b8:	00f87733          	and	a4,a6,a5
            const uint32_t threshold = (mask >> 1) + (high < 0);
     3bc:	005989b3          	add	s3,s3,t0
            const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3c0:	00e9b733          	sltu	a4,s3,a4
     3c4:	41e7d7b3          	sra	a5,a5,t5
     3c8:	00f707b3          	add	a5,a4,a5
            out[pos * c_out + c] = q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3cc:	0007c863          	bltz	a5,3dc <conv1d_c.constprop.0+0x1f8>
     3d0:	07f00593          	li	a1,127
     3d4:	00f94463          	blt	s2,a5,3dc <conv1d_c.constprop.0+0x1f8>
     3d8:	00078593          	mv	a1,a5
     3dc:	00b680a3          	sb	a1,1(a3)
    for (uint32_t pos = 0; pos < len_in; ++pos) {
     3e0:	00268693          	addi	a3,a3,2
     3e4:	f5d614e3          	bne	a2,t4,32c <conv1d_c.constprop.0+0x148>
        }
    }
}
     3e8:	01c12403          	lw	s0,28(sp)
     3ec:	01812483          	lw	s1,24(sp)
     3f0:	01412903          	lw	s2,20(sp)
     3f4:	01012983          	lw	s3,16(sp)
     3f8:	00c12a03          	lw	s4,12(sp)
     3fc:	02010113          	addi	sp,sp,32
     400:	00008067          	ret
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     404:	01000493          	li	s1,16
     408:	e45ff06f          	j	24c <conv1d_c.constprop.0+0x68>

0000040c <run_afib_layer.constprop.1>:
}

static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
                           uint32_t c_in, uint32_t c_out, uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    uint32_t state = UINT32_C(0x6432a567) + id;
     40c:	6432a7b7          	lui	a5,0x6432a
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
     410:	f7010113          	addi	sp,sp,-144
    fill_i8(act_buf.bytes, len_in * c_in, &state);
     414:	00759713          	slli	a4,a1,0x7
     418:	800036b7          	lui	a3,0x80003
    uint32_t state = UINT32_C(0x6432a567) + id;
     41c:	56778793          	addi	a5,a5,1383 # 6432a567 <__neorv32_ram_size+0x64322567>
     420:	11468693          	addi	a3,a3,276 # 80003114 <act_buf>
    fill_i8(act_buf.bytes, len_in * c_in, &state);
     424:	00b70733          	add	a4,a4,a1
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
     428:	07312e23          	sw	s3,124(sp)
    uint32_t state = UINT32_C(0x6432a567) + id;
     42c:	00f507b3          	add	a5,a0,a5
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
     430:	00050993          	mv	s3,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     434:	00196837          	lui	a6,0x196
     438:	3c6ef537          	lui	a0,0x3c6ef
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
     43c:	07512a23          	sw	s5,116(sp)
     440:	08112623          	sw	ra,140(sp)
     444:	00058a93          	mv	s5,a1
     448:	08812423          	sw	s0,136(sp)
     44c:	00e685b3          	add	a1,a3,a4
     450:	08912223          	sw	s1,132(sp)
     454:	07412c23          	sw	s4,120(sp)
     458:	07612823          	sw	s6,112(sp)
     45c:	07712623          	sw	s7,108(sp)
     460:	07812423          	sw	s8,104(sp)
     464:	07912223          	sw	s9,100(sp)
     468:	07a12023          	sw	s10,96(sp)
     46c:	05b12e23          	sw	s11,92(sp)
     470:	02d12423          	sw	a3,40(sp)
     474:	00068713          	mv	a4,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     478:	60d80813          	addi	a6,a6,1549 # 19660d <__neorv32_ram_size+0x18e60d>
     47c:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
     480:	030787b3          	mul	a5,a5,a6
    for (uint32_t i = 0; i < count; ++i)
     484:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     488:	00a787b3          	add	a5,a5,a0
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     48c:	0187d693          	srli	a3,a5,0x18
     490:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     494:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     498:	feb714e3          	bne	a4,a1,480 <run_afib_layer.constprop.1+0x74>
    fill_i8(w_buf.bytes, KERNEL * c_in * c_out, &state);
     49c:	800015b7          	lui	a1,0x80001
     4a0:	11058513          	addi	a0,a1,272 # 80001110 <w_buf>
     4a4:	008a9e13          	slli	t3,s5,0x8
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4a8:	00196737          	lui	a4,0x196
     4ac:	3c6ef6b7          	lui	a3,0x3c6ef
     4b0:	00ae08b3          	add	a7,t3,a0
     4b4:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18e60d>
     4b8:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
     4bc:	02e787b3          	mul	a5,a5,a4
    for (uint32_t i = 0; i < count; ++i)
     4c0:	00150513          	addi	a0,a0,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4c4:	00d787b3          	add	a5,a5,a3
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     4c8:	0187d813          	srli	a6,a5,0x18
     4cc:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     4d0:	ff050fa3          	sb	a6,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
     4d4:	ff1514e3          	bne	a0,a7,4bc <run_afib_layer.constprop.1+0xb0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4d8:	02e787b3          	mul	a5,a5,a4
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
     4dc:	002e5493          	srli	s1,t3,0x2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4e0:	88018893          	addi	a7,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     4e4:	40000337          	lui	t1,0x40000
     4e8:	80000837          	lui	a6,0x80000
     4ec:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4f0:	80000537          	lui	a0,0x80000
     4f4:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4f8:	00d787b3          	add	a5,a5,a3
     4fc:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     500:	0147d793          	srli	a5,a5,0x14
     504:	80078793          	addi	a5,a5,-2048
     508:	00f8a023          	sw	a5,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     50c:	00de0e33          	add	t3,t3,a3
     510:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     514:	002e1e13          	slli	t3,t3,0x2
     518:	002e5e13          	srli	t3,t3,0x2
     51c:	006e6e33          	or	t3,t3,t1
     520:	01c82023          	sw	t3,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     524:	00d787b3          	add	a5,a5,a3
     528:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     52c:	0187d793          	srli	a5,a5,0x18
     530:	0077f793          	andi	a5,a5,7
     534:	00578793          	addi	a5,a5,5
     538:	00f52023          	sw	a5,0(a0) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     53c:	00de07b3          	add	a5,t3,a3
     540:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     544:	0147d793          	srli	a5,a5,0x14
     548:	80078793          	addi	a5,a5,-2048
     54c:	00f8a223          	sw	a5,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     550:	00de0e33          	add	t3,t3,a3
     554:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     558:	002e1e13          	slli	t3,t3,0x2
     55c:	002e5e13          	srli	t3,t3,0x2
     560:	006e6e33          	or	t3,t3,t1
     564:	01c82223          	sw	t3,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     568:	00d787b3          	add	a5,a5,a3
     56c:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     570:	0187d793          	srli	a5,a5,0x18
     574:	0077f793          	andi	a5,a5,7
     578:	00578793          	addi	a5,a5,5
     57c:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     580:	00de07b3          	add	a5,t3,a3
     584:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     588:	0147d793          	srli	a5,a5,0x14
     58c:	80078793          	addi	a5,a5,-2048
     590:	00f8a423          	sw	a5,8(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     594:	00de0e33          	add	t3,t3,a3
     598:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     59c:	002e1e13          	slli	t3,t3,0x2
     5a0:	002e5e13          	srli	t3,t3,0x2
     5a4:	006e6e33          	or	t3,t3,t1
     5a8:	01c82423          	sw	t3,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5ac:	00d787b3          	add	a5,a5,a3
     5b0:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5b4:	0187d793          	srli	a5,a5,0x18
     5b8:	0077f793          	andi	a5,a5,7
     5bc:	00578793          	addi	a5,a5,5
     5c0:	00f52423          	sw	a5,8(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5c4:	00de07b3          	add	a5,t3,a3
     5c8:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     5cc:	0147d793          	srli	a5,a5,0x14
     5d0:	80078793          	addi	a5,a5,-2048
     5d4:	00f8a623          	sw	a5,12(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5d8:	00de0e33          	add	t3,t3,a3
     5dc:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     5e0:	002e1e13          	slli	t3,t3,0x2
     5e4:	002e5e13          	srli	t3,t3,0x2
     5e8:	006e6e33          	or	t3,t3,t1
     5ec:	01c82623          	sw	t3,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5f0:	00d787b3          	add	a5,a5,a3
     5f4:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5f8:	0187d793          	srli	a5,a5,0x18
     5fc:	0077f793          	andi	a5,a5,7
     600:	00578793          	addi	a5,a5,5
     604:	00f52623          	sw	a5,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     608:	00de07b3          	add	a5,t3,a3
     60c:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     610:	0147d793          	srli	a5,a5,0x14
     614:	80078793          	addi	a5,a5,-2048
     618:	00f8a823          	sw	a5,16(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     61c:	00de0e33          	add	t3,t3,a3
     620:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     624:	002e1e13          	slli	t3,t3,0x2
     628:	002e5e13          	srli	t3,t3,0x2
     62c:	006e6e33          	or	t3,t3,t1
     630:	01c82823          	sw	t3,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     634:	00d787b3          	add	a5,a5,a3
     638:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     63c:	0187d793          	srli	a5,a5,0x18
     640:	0077f793          	andi	a5,a5,7
     644:	00578793          	addi	a5,a5,5
     648:	00f52823          	sw	a5,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     64c:	00de07b3          	add	a5,t3,a3
     650:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     654:	0147d793          	srli	a5,a5,0x14
     658:	80078793          	addi	a5,a5,-2048
     65c:	00f8aa23          	sw	a5,20(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     660:	00de0e33          	add	t3,t3,a3
     664:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     668:	002e1e13          	slli	t3,t3,0x2
     66c:	002e5e13          	srli	t3,t3,0x2
     670:	006e6e33          	or	t3,t3,t1
     674:	01c82a23          	sw	t3,20(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     678:	00d787b3          	add	a5,a5,a3
     67c:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     680:	0187d793          	srli	a5,a5,0x18
     684:	0077f793          	andi	a5,a5,7
     688:	00578793          	addi	a5,a5,5
     68c:	00f52a23          	sw	a5,20(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     690:	00de07b3          	add	a5,t3,a3
     694:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     698:	0147d793          	srli	a5,a5,0x14
     69c:	80078793          	addi	a5,a5,-2048
     6a0:	00f8ac23          	sw	a5,24(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6a4:	00de0e33          	add	t3,t3,a3
     6a8:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6ac:	002e1e13          	slli	t3,t3,0x2
     6b0:	002e5e13          	srli	t3,t3,0x2
     6b4:	006e6e33          	or	t3,t3,t1
     6b8:	01c82c23          	sw	t3,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6bc:	00d787b3          	add	a5,a5,a3
     6c0:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     6c4:	0187d793          	srli	a5,a5,0x18
     6c8:	0077f793          	andi	a5,a5,7
     6cc:	00578793          	addi	a5,a5,5
     6d0:	00f52c23          	sw	a5,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6d4:	00de07b3          	add	a5,t3,a3
     6d8:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     6dc:	0147d793          	srli	a5,a5,0x14
     6e0:	80078793          	addi	a5,a5,-2048
     6e4:	00f8ae23          	sw	a5,28(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6e8:	00de0e33          	add	t3,t3,a3
     6ec:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6f0:	002e1e13          	slli	t3,t3,0x2
     6f4:	002e5e13          	srli	t3,t3,0x2
     6f8:	006e6e33          	or	t3,t3,t1
     6fc:	01c82e23          	sw	t3,28(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     700:	00d787b3          	add	a5,a5,a3
     704:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     708:	0187d793          	srli	a5,a5,0x18
     70c:	0077f793          	andi	a5,a5,7
     710:	00578793          	addi	a5,a5,5
     714:	00f52e23          	sw	a5,28(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     718:	00de07b3          	add	a5,t3,a3
     71c:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     720:	0147d793          	srli	a5,a5,0x14
     724:	80078793          	addi	a5,a5,-2048
     728:	02f8a023          	sw	a5,32(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     72c:	00de0e33          	add	t3,t3,a3
     730:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     734:	002e1e13          	slli	t3,t3,0x2
     738:	002e5e13          	srli	t3,t3,0x2
     73c:	006e6e33          	or	t3,t3,t1
     740:	03c82023          	sw	t3,32(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     744:	00d787b3          	add	a5,a5,a3
     748:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     74c:	0187d793          	srli	a5,a5,0x18
     750:	0077f793          	andi	a5,a5,7
     754:	00578793          	addi	a5,a5,5
     758:	02f52023          	sw	a5,32(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     75c:	00de07b3          	add	a5,t3,a3
     760:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     764:	0147d793          	srli	a5,a5,0x14
     768:	80078793          	addi	a5,a5,-2048
     76c:	02f8a223          	sw	a5,36(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     770:	00de0e33          	add	t3,t3,a3
     774:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     778:	002e1e13          	slli	t3,t3,0x2
     77c:	002e5e13          	srli	t3,t3,0x2
     780:	006e6e33          	or	t3,t3,t1
     784:	03c82223          	sw	t3,36(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     788:	00d787b3          	add	a5,a5,a3
     78c:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     790:	0187d793          	srli	a5,a5,0x18
     794:	0077f793          	andi	a5,a5,7
     798:	00578793          	addi	a5,a5,5
     79c:	02f52223          	sw	a5,36(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7a0:	00de07b3          	add	a5,t3,a3
     7a4:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     7a8:	0147d793          	srli	a5,a5,0x14
     7ac:	80078793          	addi	a5,a5,-2048
     7b0:	02f8a423          	sw	a5,40(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7b4:	00de0e33          	add	t3,t3,a3
     7b8:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7bc:	002e1e13          	slli	t3,t3,0x2
     7c0:	002e5e13          	srli	t3,t3,0x2
     7c4:	006e6e33          	or	t3,t3,t1
     7c8:	03c82423          	sw	t3,40(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7cc:	00d787b3          	add	a5,a5,a3
     7d0:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     7d4:	0187d793          	srli	a5,a5,0x18
     7d8:	0077f793          	andi	a5,a5,7
     7dc:	00578793          	addi	a5,a5,5
     7e0:	02f52423          	sw	a5,40(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7e4:	00de07b3          	add	a5,t3,a3
     7e8:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     7ec:	0147d793          	srli	a5,a5,0x14
     7f0:	80078793          	addi	a5,a5,-2048
     7f4:	02f8a623          	sw	a5,44(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7f8:	00de0e33          	add	t3,t3,a3
     7fc:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     800:	002e1e13          	slli	t3,t3,0x2
     804:	002e5e13          	srli	t3,t3,0x2
     808:	006e6e33          	or	t3,t3,t1
     80c:	03c82623          	sw	t3,44(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     810:	00d787b3          	add	a5,a5,a3
     814:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     818:	0187d793          	srli	a5,a5,0x18
     81c:	0077f793          	andi	a5,a5,7
     820:	00578793          	addi	a5,a5,5
     824:	02f52623          	sw	a5,44(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     828:	00de07b3          	add	a5,t3,a3
     82c:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     830:	0147d793          	srli	a5,a5,0x14
     834:	80078793          	addi	a5,a5,-2048
     838:	02f8a823          	sw	a5,48(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     83c:	00de0e33          	add	t3,t3,a3
     840:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     844:	002e1e13          	slli	t3,t3,0x2
     848:	002e5e13          	srli	t3,t3,0x2
     84c:	006e6e33          	or	t3,t3,t1
     850:	03c82823          	sw	t3,48(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     854:	00d787b3          	add	a5,a5,a3
     858:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     85c:	0187d793          	srli	a5,a5,0x18
     860:	0077f793          	andi	a5,a5,7
     864:	00578793          	addi	a5,a5,5
     868:	02f52823          	sw	a5,48(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     86c:	00de07b3          	add	a5,t3,a3
     870:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     874:	0147d793          	srli	a5,a5,0x14
     878:	80078793          	addi	a5,a5,-2048
     87c:	02f8aa23          	sw	a5,52(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     880:	00de0e33          	add	t3,t3,a3
     884:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     888:	002e1e13          	slli	t3,t3,0x2
     88c:	002e5e13          	srli	t3,t3,0x2
     890:	006e6e33          	or	t3,t3,t1
     894:	03c82a23          	sw	t3,52(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     898:	00d787b3          	add	a5,a5,a3
     89c:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8a0:	0187d793          	srli	a5,a5,0x18
     8a4:	0077f793          	andi	a5,a5,7
     8a8:	00578793          	addi	a5,a5,5
     8ac:	02f52a23          	sw	a5,52(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8b0:	00de07b3          	add	a5,t3,a3
     8b4:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8b8:	0147d793          	srli	a5,a5,0x14
     8bc:	80078793          	addi	a5,a5,-2048
     8c0:	02f8ac23          	sw	a5,56(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8c4:	00de0e33          	add	t3,t3,a3
     8c8:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8cc:	002e1e13          	slli	t3,t3,0x2
     8d0:	002e5e13          	srli	t3,t3,0x2
     8d4:	006e6e33          	or	t3,t3,t1
     8d8:	03c82c23          	sw	t3,56(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8dc:	00d787b3          	add	a5,a5,a3
     8e0:	02e78e33          	mul	t3,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8e4:	0187d793          	srli	a5,a5,0x18
     8e8:	0077f793          	andi	a5,a5,7
     8ec:	00578793          	addi	a5,a5,5
     8f0:	02f52c23          	sw	a5,56(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8f4:	00de07b3          	add	a5,t3,a3
     8f8:	02e78e33          	mul	t3,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8fc:	0147d793          	srli	a5,a5,0x14
     900:	80078793          	addi	a5,a5,-2048
     904:	02f8ae23          	sw	a5,60(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     908:	00de0e33          	add	t3,t3,a3
     90c:	02ee07b3          	mul	a5,t3,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     910:	002e1713          	slli	a4,t3,0x2
     914:	00275713          	srli	a4,a4,0x2
     918:	00676733          	or	a4,a4,t1
     91c:	02e82e23          	sw	a4,60(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     920:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     924:	0187d793          	srli	a5,a5,0x18
     928:	0077f793          	andi	a5,a5,7
     92c:	00578793          	addi	a5,a5,5
     930:	02f52e23          	sw	a5,60(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     934:	b0002bf3          	csrr	s7,mcycle
    while ((1U << l) < v) ++l;
     938:	00100693          	li	a3,1
    uint32_t l = 0;
     93c:	00000793          	li	a5,0
    while ((1U << l) < v) ++l;
     940:	00da8863          	beq	s5,a3,950 <run_afib_layer.constprop.1+0x544>
     944:	00178793          	addi	a5,a5,1
     948:	00f69733          	sll	a4,a3,a5
     94c:	ff576ce3          	bltu	a4,s5,944 <run_afib_layer.constprop.1+0x538>
                      ((KERNEL - 1U) << 8) | (len_in << 12);
     950:	00082737          	lui	a4,0x82
     954:	f2070713          	addi	a4,a4,-224 # 81f20 <__neorv32_ram_size+0x79f20>
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
     958:	f0000437          	lui	s0,0xf0000
                      ((KERNEL - 1U) << 8) | (len_in << 12);
     95c:	00e7e7b3          	or	a5,a5,a4
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
     960:	00f42623          	sw	a5,12(s0) # f000000c <__crt0_stack_top+0x6fff800c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     964:	0008a703          	lw	a4,0(a7)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     968:	0ff67613          	zext.b	a2,a2
     96c:	00861613          	slli	a2,a2,0x8
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     970:	40e42023          	sw	a4,1024(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     974:	00082703          	lw	a4,0(a6)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     978:	11058593          	addi	a1,a1,272
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     97c:	44e42023          	sw	a4,1088(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     980:	00052703          	lw	a4,0(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     984:	0048a303          	lw	t1,4(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     988:	40e00733          	neg	a4,a4
     98c:	48e42023          	sw	a4,1152(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     990:	00482683          	lw	a3,4(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     994:	00452703          	lw	a4,4(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     998:	40642223          	sw	t1,1028(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     99c:	44d42223          	sw	a3,1092(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9a0:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9a4:	0088a303          	lw	t1,8(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9a8:	48e42223          	sw	a4,1156(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9ac:	00882683          	lw	a3,8(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9b0:	00852703          	lw	a4,8(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9b4:	40642423          	sw	t1,1032(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9b8:	44d42423          	sw	a3,1096(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9bc:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9c0:	00c8a303          	lw	t1,12(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9c4:	48e42423          	sw	a4,1160(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9c8:	00c82683          	lw	a3,12(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9cc:	00c52703          	lw	a4,12(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9d0:	40642623          	sw	t1,1036(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9d4:	44d42623          	sw	a3,1100(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9d8:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9dc:	0108a303          	lw	t1,16(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9e0:	48e42623          	sw	a4,1164(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9e4:	01082683          	lw	a3,16(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9e8:	01052703          	lw	a4,16(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9ec:	40642823          	sw	t1,1040(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9f0:	44d42823          	sw	a3,1104(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9f4:	0148a683          	lw	a3,20(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9f8:	40e00733          	neg	a4,a4
     9fc:	48e42823          	sw	a4,1168(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a00:	40d42a23          	sw	a3,1044(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a04:	01482683          	lw	a3,20(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a08:	01452703          	lw	a4,20(a0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a0c:	44d42a23          	sw	a3,1108(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a10:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a14:	0188a303          	lw	t1,24(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a18:	48e42a23          	sw	a4,1172(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a1c:	01882683          	lw	a3,24(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a20:	01852703          	lw	a4,24(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a24:	40642c23          	sw	t1,1048(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a28:	44d42c23          	sw	a3,1112(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a2c:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a30:	01c8a303          	lw	t1,28(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a34:	48e42c23          	sw	a4,1176(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a38:	01c82683          	lw	a3,28(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a3c:	01c52703          	lw	a4,28(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a40:	40642e23          	sw	t1,1052(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a44:	44d42e23          	sw	a3,1116(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a48:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a4c:	0208a303          	lw	t1,32(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a50:	48e42e23          	sw	a4,1180(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a54:	02082683          	lw	a3,32(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a58:	02052703          	lw	a4,32(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a5c:	42642023          	sw	t1,1056(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a60:	46d42023          	sw	a3,1120(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a64:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a68:	0248a303          	lw	t1,36(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a6c:	4ae42023          	sw	a4,1184(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a70:	02482683          	lw	a3,36(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a74:	02452703          	lw	a4,36(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a78:	42642223          	sw	t1,1060(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a7c:	46d42223          	sw	a3,1124(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a80:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a84:	0288a683          	lw	a3,40(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a88:	4ae42223          	sw	a4,1188(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a8c:	02882703          	lw	a4,40(a6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a90:	42d42423          	sw	a3,1064(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a94:	46e42423          	sw	a4,1128(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a98:	02852703          	lw	a4,40(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a9c:	02c8a303          	lw	t1,44(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     aa0:	40e00733          	neg	a4,a4
     aa4:	4ae42423          	sw	a4,1192(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     aa8:	02c82683          	lw	a3,44(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     aac:	02c52703          	lw	a4,44(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ab0:	42642623          	sw	t1,1068(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ab4:	46d42623          	sw	a3,1132(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ab8:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     abc:	0308a303          	lw	t1,48(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ac0:	4ae42623          	sw	a4,1196(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ac4:	03082683          	lw	a3,48(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ac8:	03052703          	lw	a4,48(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     acc:	42642823          	sw	t1,1072(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ad0:	46d42823          	sw	a3,1136(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ad4:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ad8:	0348a303          	lw	t1,52(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     adc:	4ae42823          	sw	a4,1200(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ae0:	03482683          	lw	a3,52(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ae4:	03452703          	lw	a4,52(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ae8:	42642a23          	sw	t1,1076(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     aec:	46d42a23          	sw	a3,1140(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     af0:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     af4:	0388a303          	lw	t1,56(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     af8:	4ae42a23          	sw	a4,1204(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     afc:	03882703          	lw	a4,56(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b00:	03852683          	lw	a3,56(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     b04:	42642c23          	sw	t1,1080(s0)
     b08:	03c8a883          	lw	a7,60(a7)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     b0c:	46e42c23          	sw	a4,1144(s0)
     b10:	03c82803          	lw	a6,60(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b14:	03c52703          	lw	a4,60(a0)
     b18:	40d006b3          	neg	a3,a3
     b1c:	4ad42c23          	sw	a3,1208(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     b20:	43142e23          	sw	a7,1084(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     b24:	47042e23          	sw	a6,1148(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     b28:	007f06b7          	lui	a3,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b2c:	40e00733          	neg	a4,a4
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     b30:	00d66633          	or	a2,a2,a3
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b34:	4ae42e23          	sw	a4,1212(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     b38:	4cc42023          	sw	a2,1216(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     b3c:	f0001537          	lui	a0,0xf0001
     b40:	00048613          	mv	a2,s1
     b44:	e7cff0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b48:	b0002a73          	csrr	s4,mcycle
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     b4c:	800027b7          	lui	a5,0x80002
     b50:	11078793          	addi	a5,a5,272 # 80002110 <out_buf>
     b54:	02f12223          	sw	a5,36(sp)
    uint32_t setup = 0, push = 0, wait = 0, rd = 0, hw = 0, polls = 0, act_w = 0;
     b58:	00000313          	li	t1,0
     b5c:	00000893          	li	a7,0
     b60:	00000813          	li	a6,0
     b64:	02012e23          	sw	zero,60(sp)
    uint32_t pushed_steps = 0;
     b68:	00000d13          	li	s10,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     b6c:	00000c93          	li	s9,0
            if (2U * w + 1U < valid) {
     b70:	00100b13          	li	s6,1
     b74:	02012623          	sw	zero,44(sp)
     b78:	04912023          	sw	s1,64(sp)
     b7c:	05712223          	sw	s7,68(sp)
     b80:	05412423          	sw	s4,72(sp)
        uint32_t need_end = tail * stride - PAD_LEFT + KERNEL;
     b84:	018c8793          	addi	a5,s9,24
        if (need_end > len_in) need_end = len_in;
     b88:	08100713          	li	a4,129
     b8c:	00f77463          	bgeu	a4,a5,b94 <run_afib_layer.constprop.1+0x788>
     b90:	00070793          	mv	a5,a4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b94:	b0002773          	csrr	a4,mcycle
     b98:	02e12823          	sw	a4,48(sp)
        if (pushed_steps < need_end) {
     b9c:	02fd7463          	bgeu	s10,a5,bc4 <run_afib_layer.constprop.1+0x7b8>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ba0:	02fa87b3          	mul	a5,s5,a5
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     ba4:	03aa8d33          	mul	s10,s5,s10
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ba8:	00378493          	addi	s1,a5,3
     bac:	0024d693          	srli	a3,s1,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     bb0:	002d5793          	srli	a5,s10,0x2
            const uint32_t nw = need_words - start_word;
     bb4:	40f68a33          	sub	s4,a3,a5
            if (nw > 0) {
     bb8:	30f69c63          	bne	a3,a5,ed0 <run_afib_layer.constprop.1+0xac4>
            pushed_steps = (need_words << 2) / c_in;
     bbc:	ffc4f493          	andi	s1,s1,-4
     bc0:	0354dd33          	divu	s10,s1,s5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     bc4:	b00025f3          	csrr	a1,mcycle
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
     bc8:	02412703          	lw	a4,36(sp)
     bcc:	004c9793          	slli	a5,s9,0x4
            const uint32_t word = regs[REG_RES + w];
     bd0:	f00004b7          	lui	s1,0xf0000
     bd4:	f00003b7          	lui	t2,0xf0000
     bd8:	f00002b7          	lui	t0,0xf0000
     bdc:	f0000fb7          	lui	t6,0xf0000
     be0:	f0000f37          	lui	t5,0xf0000
     be4:	f0000eb7          	lui	t4,0xf0000
     be8:	f0000e37          	lui	t3,0xf0000
     bec:	00e787b3          	add	a5,a5,a4
     bf0:	008c9b93          	slli	s7,s9,0x8
     bf4:	00070513          	mv	a0,a4
     bf8:	f80c8d93          	addi	s11,s9,-128
     bfc:	30448493          	addi	s1,s1,772 # f0000304 <__crt0_stack_top+0x6fff8304>
     c00:	30838393          	addi	t2,t2,776 # f0000308 <__crt0_stack_top+0x6fff8308>
     c04:	30c28293          	addi	t0,t0,780 # f000030c <__crt0_stack_top+0x6fff830c>
     c08:	310f8f93          	addi	t6,t6,784 # f0000310 <__crt0_stack_top+0x6fff8310>
     c0c:	314f0f13          	addi	t5,t5,788 # f0000314 <__crt0_stack_top+0x6fff8314>
     c10:	318e8e93          	addi	t4,t4,792 # f0000318 <__crt0_stack_top+0x6fff8318>
     c14:	31ce0e13          	addi	t3,t3,796 # f000031c <__crt0_stack_top+0x6fff831c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c18:	00000693          	li	a3,0
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
     c1c:	00001a37          	lui	s4,0x1
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
     c20:	08000c13          	li	s8,128
     c24:	03a12a23          	sw	s10,52(sp)
     c28:	03912c23          	sw	s9,56(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c2c:	b0002673          	csrr	a2,mcycle
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
     c30:	00dbe733          	or	a4,s7,a3
     c34:	00776713          	ori	a4,a4,7
     c38:	00e42023          	sw	a4,0(s0)
     c3c:	800a0c93          	addi	s9,s4,-2048 # 800 <run_afib_layer.constprop.1+0x3f4>
     c40:	0080006f          	j	c48 <run_afib_layer.constprop.1+0x83c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     c44:	240c8263          	beqz	s9,e88 <run_afib_layer.constprop.1+0xa7c>
        status = regs[REG_STATUS];
     c48:	00442703          	lw	a4,4(s0)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     c4c:	fffc8c93          	addi	s9,s9,-1
     c50:	00177713          	andi	a4,a4,1
     c54:	fe0708e3          	beqz	a4,c44 <run_afib_layer.constprop.1+0x838>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c58:	b0002cf3          	csrr	s9,mcycle
            const uint32_t word = regs[REG_RES + w];
     c5c:	30042703          	lw	a4,768(s0)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     c60:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     c64:	00e78023          	sb	a4,0(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     c68:	01a780a3          	sb	s10,1(a5)
            if (2U * w + 1U < valid) {
     c6c:	0fbb7a63          	bgeu	s6,s11,d60 <run_afib_layer.constprop.1+0x954>
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     c70:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     c74:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     c78:	01a78823          	sb	s10,16(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     c7c:	00e788a3          	sb	a4,17(a5)
            const uint32_t word = regs[REG_RES + w];
     c80:	0004a703          	lw	a4,0(s1)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     c84:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     c88:	02e78023          	sb	a4,32(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     c8c:	03a780a3          	sb	s10,33(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     c90:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     c94:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     c98:	03a78823          	sb	s10,48(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     c9c:	02e788a3          	sb	a4,49(a5)
            const uint32_t word = regs[REG_RES + w];
     ca0:	0003a703          	lw	a4,0(t2)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     ca4:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     ca8:	04e78023          	sb	a4,64(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     cac:	05a780a3          	sb	s10,65(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     cb0:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     cb4:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     cb8:	05a78823          	sb	s10,80(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     cbc:	04e788a3          	sb	a4,81(a5)
            const uint32_t word = regs[REG_RES + w];
     cc0:	0002a703          	lw	a4,0(t0)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     cc4:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     cc8:	06e78023          	sb	a4,96(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     ccc:	07a780a3          	sb	s10,97(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     cd0:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     cd4:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     cd8:	07a78823          	sb	s10,112(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     cdc:	06e788a3          	sb	a4,113(a5)
            const uint32_t word = regs[REG_RES + w];
     ce0:	000fa703          	lw	a4,0(t6)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     ce4:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     ce8:	08e78023          	sb	a4,128(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     cec:	09a780a3          	sb	s10,129(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     cf0:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     cf4:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     cf8:	09a78823          	sb	s10,144(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     cfc:	08e788a3          	sb	a4,145(a5)
            const uint32_t word = regs[REG_RES + w];
     d00:	000f2703          	lw	a4,0(t5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     d04:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     d08:	0ae78023          	sb	a4,160(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     d0c:	0ba780a3          	sb	s10,161(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     d10:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     d14:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     d18:	0ba78823          	sb	s10,176(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     d1c:	0ae788a3          	sb	a4,177(a5)
            const uint32_t word = regs[REG_RES + w];
     d20:	000ea703          	lw	a4,0(t4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     d24:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     d28:	0ce78023          	sb	a4,192(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     d2c:	0da780a3          	sb	s10,193(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     d30:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     d34:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     d38:	0da78823          	sb	s10,208(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     d3c:	0ce788a3          	sb	a4,209(a5)
            const uint32_t word = regs[REG_RES + w];
     d40:	000e2703          	lw	a4,0(t3)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     d44:	00875d13          	srli	s10,a4,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
     d48:	0ee78023          	sb	a4,224(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
     d4c:	0fa780a3          	sb	s10,225(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     d50:	01075d13          	srli	s10,a4,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     d54:	01875713          	srli	a4,a4,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
     d58:	0fa78823          	sb	s10,240(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
     d5c:	0ee788a3          	sb	a4,241(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d60:	b0002773          	csrr	a4,mcycle
            hw += regs[REG_CYCLES];
     d64:	00842d03          	lw	s10,8(s0)
     d68:	40c80633          	sub	a2,a6,a2
     d6c:	419888b3          	sub	a7,a7,s9
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
     d70:	01068693          	addi	a3,a3,16 # 7f0010 <__neorv32_ram_size+0x7e8010>
            wait += ts1 - ts0;
     d74:	01960833          	add	a6,a2,s9
            rd += ts2 - ts1;
     d78:	00e888b3          	add	a7,a7,a4
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
     d7c:	00278793          	addi	a5,a5,2
            hw += regs[REG_CYCLES];
     d80:	01a30333          	add	t1,t1,s10
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
     d84:	eb8694e3          	bne	a3,s8,c2c <run_afib_layer.constprop.1+0x820>
     d88:	02c12783          	lw	a5,44(sp)
     d8c:	03012703          	lw	a4,48(sp)
     d90:	03812c83          	lw	s9,56(sp)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d94:	09000693          	li	a3,144
     d98:	40e787b3          	sub	a5,a5,a4
        push += tp1 - tp0;
     d9c:	00b787b3          	add	a5,a5,a1
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     da0:	010c8c93          	addi	s9,s9,16
        push += tp1 - tp0;
     da4:	02f12623          	sw	a5,44(sp)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     da8:	03412d03          	lw	s10,52(sp)
     dac:	dcdc9ce3          	bne	s9,a3,b84 <run_afib_layer.constprop.1+0x778>
    setup = cycle() - t0;
     db0:	00078d93          	mv	s11,a5
     db4:	02412783          	lw	a5,36(sp)
     db8:	04412b83          	lw	s7,68(sp)
     dbc:	04812a03          	lw	s4,72(sp)
     dc0:	04012483          	lw	s1,64(sp)
     dc4:	01178693          	addi	a3,a5,17
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     dc8:	01000637          	lui	a2,0x1000
    uint32_t hash = UINT32_C(2166136261);
     dcc:	811ca7b7          	lui	a5,0x811ca
    setup = cycle() - t0;
     dd0:	417a0a33          	sub	s4,s4,s7
     dd4:	7ff68693          	addi	a3,a3,2047
    uint32_t hash = UINT32_C(2166136261);
     dd8:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c1dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     ddc:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff8193>
     de0:	00054703          	lbu	a4,0(a0) # f0001000 <__crt0_stack_top+0x6fff9000>
    for (uint32_t i = 0; i < count; ++i)
     de4:	00150513          	addi	a0,a0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     de8:	00f747b3          	xor	a5,a4,a5
     dec:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     df0:	fea698e3          	bne	a3,a0,de0 <run_afib_layer.constprop.1+0x9d4>
                        &sc, &pc, &wc, &rc, &hc, &aw, &ww)) {
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
        return;
    }
    const uint32_t h = fnv1a(out_buf.bytes, len_out * c_out);
    neorv32_uart0_printf("LAYER_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     df4:	03c12703          	lw	a4,60(sp)
     df8:	01ba06b3          	add	a3,s4,s11
     dfc:	010686b3          	add	a3,a3,a6
     e00:	00e484b3          	add	s1,s1,a4
     e04:	011686b3          	add	a3,a3,a7
     e08:	08100713          	li	a4,129
     e0c:	000045b7          	lui	a1,0x4
     e10:	00912c23          	sw	s1,24(sp)
     e14:	00f12e23          	sw	a5,28(sp)
     e18:	01112823          	sw	a7,16(sp)
     e1c:	01012623          	sw	a6,12(sp)
     e20:	01b12423          	sw	s11,8(sp)
     e24:	00d12023          	sw	a3,0(sp)
     e28:	01412223          	sw	s4,4(sp)
     e2c:	00612a23          	sw	t1,20(sp)
     e30:	000a8793          	mv	a5,s5
     e34:	00098613          	mv	a2,s3
     e38:	00070693          	mv	a3,a4
     e3c:	eb058593          	addi	a1,a1,-336 # 3eb0 <__fini_array_end+0x1c>
     e40:	00100893          	li	a7,1
     e44:	01000813          	li	a6,16
     e48:	fff50537          	lui	a0,0xfff50
     e4c:	781020ef          	jal	3dcc <neorv32_uart_printf>
                         id, len_in, len_out, c_in, c_out, stride,
                         sc + pc + wc + rc, sc, pc, wc, rc, hc, aw + ww, h);
}
     e50:	08c12083          	lw	ra,140(sp)
     e54:	08812403          	lw	s0,136(sp)
     e58:	08412483          	lw	s1,132(sp)
     e5c:	07c12983          	lw	s3,124(sp)
     e60:	07812a03          	lw	s4,120(sp)
     e64:	07412a83          	lw	s5,116(sp)
     e68:	07012b03          	lw	s6,112(sp)
     e6c:	06c12b83          	lw	s7,108(sp)
     e70:	06812c03          	lw	s8,104(sp)
     e74:	06412c83          	lw	s9,100(sp)
     e78:	06012d03          	lw	s10,96(sp)
     e7c:	05c12d83          	lw	s11,92(sp)
     e80:	09010113          	addi	sp,sp,144
     e84:	00008067          	ret
     e88:	08812403          	lw	s0,136(sp)
     e8c:	08c12083          	lw	ra,140(sp)
     e90:	08412483          	lw	s1,132(sp)
     e94:	07812a03          	lw	s4,120(sp)
     e98:	07412a83          	lw	s5,116(sp)
     e9c:	07012b03          	lw	s6,112(sp)
     ea0:	06c12b83          	lw	s7,108(sp)
     ea4:	06812c03          	lw	s8,104(sp)
     ea8:	06412c83          	lw	s9,100(sp)
     eac:	06012d03          	lw	s10,96(sp)
     eb0:	05c12d83          	lw	s11,92(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
     eb4:	00098613          	mv	a2,s3
}
     eb8:	07c12983          	lw	s3,124(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
     ebc:	000045b7          	lui	a1,0x4
     ec0:	e9458593          	addi	a1,a1,-364 # 3e94 <__fini_array_end>
     ec4:	fff50537          	lui	a0,0xfff50
}
     ec8:	09010113          	addi	sp,sp,144
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
     ecc:	7010206f          	j	3dcc <neorv32_uart_printf>
                copy_words(regs + REG_PUSH, act_buf.words + start_word, nw);
     ed0:	02812703          	lw	a4,40(sp)
     ed4:	00279793          	slli	a5,a5,0x2
     ed8:	f0001537          	lui	a0,0xf0001
     edc:	00f705b3          	add	a1,a4,a5
     ee0:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff8800>
     ee4:	000a0613          	mv	a2,s4
     ee8:	04612623          	sw	t1,76(sp)
     eec:	03112c23          	sw	a7,56(sp)
     ef0:	03012a23          	sw	a6,52(sp)
     ef4:	accff0ef          	jal	1c0 <copy_words>
                act_w += nw;
     ef8:	03c12783          	lw	a5,60(sp)
     efc:	04c12303          	lw	t1,76(sp)
     f00:	03812883          	lw	a7,56(sp)
     f04:	014787b3          	add	a5,a5,s4
     f08:	03412803          	lw	a6,52(sp)
     f0c:	02f12e23          	sw	a5,60(sp)
     f10:	cadff06f          	j	bbc <run_afib_layer.constprop.1+0x7b0>

00000f14 <run_afib_layer.constprop.3>:
    fill_i8(act_buf.bytes, len_in * c_in, &state);
     f14:	02c58833          	mul	a6,a1,a2
    uint32_t state = UINT32_C(0x6432a567) + id;
     f18:	6432a7b7          	lui	a5,0x6432a
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
     f1c:	f6010113          	addi	sp,sp,-160
     f20:	80003737          	lui	a4,0x80003
    uint32_t state = UINT32_C(0x6432a567) + id;
     f24:	56778793          	addi	a5,a5,1383 # 6432a567 <__neorv32_ram_size+0x64322567>
     f28:	11470713          	addi	a4,a4,276 # 80003114 <act_buf>
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
     f2c:	09212823          	sw	s2,144(sp)
     f30:	07a12823          	sw	s10,112(sp)
     f34:	00050913          	mv	s2,a0
     f38:	00058d13          	mv	s10,a1
    uint32_t state = UINT32_C(0x6432a567) + id;
     f3c:	00f507b3          	add	a5,a0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f40:	3c6ef5b7          	lui	a1,0x3c6ef
     f44:	00196537          	lui	a0,0x196
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
     f48:	08912a23          	sw	s1,148(sp)
     f4c:	08112e23          	sw	ra,156(sp)
     f50:	08812c23          	sw	s0,152(sp)
     f54:	09312623          	sw	s3,140(sp)
     f58:	09412423          	sw	s4,136(sp)
     f5c:	09512223          	sw	s5,132(sp)
     f60:	09612023          	sw	s6,128(sp)
     f64:	07712e23          	sw	s7,124(sp)
     f68:	07812c23          	sw	s8,120(sp)
     f6c:	07912a23          	sw	s9,116(sp)
     f70:	07b12623          	sw	s11,108(sp)
     f74:	00060493          	mv	s1,a2
    for (uint32_t i = 0; i < count; ++i)
     f78:	04e12423          	sw	a4,72(sp)
     f7c:	01070833          	add	a6,a4,a6
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f80:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18e60d>
     f84:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
     f88:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     f8c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f90:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     f94:	0187d613          	srli	a2,a5,0x18
     f98:	f8060613          	addi	a2,a2,-128
        dst[i] = lcg_i8(state);
     f9c:	fec70fa3          	sb	a2,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     fa0:	ff0714e3          	bne	a4,a6,f88 <run_afib_layer.constprop.3+0x74>
    fill_i8(w_buf.bytes, KERNEL * c_in * c_out, &state);
     fa4:	800015b7          	lui	a1,0x80001
     fa8:	11058513          	addi	a0,a1,272 # 80001110 <w_buf>
     fac:	00749313          	slli	t1,s1,0x7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fb0:	00196737          	lui	a4,0x196
     fb4:	3c6ef637          	lui	a2,0x3c6ef
     fb8:	00a308b3          	add	a7,t1,a0
     fbc:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18e60d>
     fc0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
     fc4:	02e787b3          	mul	a5,a5,a4
    for (uint32_t i = 0; i < count; ++i)
     fc8:	00150513          	addi	a0,a0,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fcc:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     fd0:	0187d813          	srli	a6,a5,0x18
     fd4:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     fd8:	ff050fa3          	sb	a6,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
     fdc:	ff1514e3          	bne	a0,a7,fc4 <run_afib_layer.constprop.3+0xb0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fe0:	02e787b3          	mul	a5,a5,a4
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
     fe4:	00235993          	srli	s3,t1,0x2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     fe8:	88018893          	addi	a7,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     fec:	40000e37          	lui	t3,0x40000
     ff0:	80000837          	lui	a6,0x80000
     ff4:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ff8:	80000537          	lui	a0,0x80000
     ffc:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1000:	00c787b3          	add	a5,a5,a2
    1004:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1008:	0147d793          	srli	a5,a5,0x14
    100c:	80078793          	addi	a5,a5,-2048
    1010:	00f8a023          	sw	a5,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1014:	00c30333          	add	t1,t1,a2
    1018:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    101c:	00231313          	slli	t1,t1,0x2
    1020:	00235313          	srli	t1,t1,0x2
    1024:	01c36333          	or	t1,t1,t3
    1028:	00682023          	sw	t1,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    102c:	00c787b3          	add	a5,a5,a2
    1030:	02e78333          	mul	t1,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1034:	0187d793          	srli	a5,a5,0x18
    1038:	0077f793          	andi	a5,a5,7
    103c:	00578793          	addi	a5,a5,5
    1040:	00f52023          	sw	a5,0(a0) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1044:	00c307b3          	add	a5,t1,a2
    1048:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    104c:	0147d793          	srli	a5,a5,0x14
    1050:	80078793          	addi	a5,a5,-2048
    1054:	00f8a223          	sw	a5,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1058:	00c30333          	add	t1,t1,a2
    105c:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1060:	00231313          	slli	t1,t1,0x2
    1064:	00235313          	srli	t1,t1,0x2
    1068:	01c36333          	or	t1,t1,t3
    106c:	00682223          	sw	t1,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1070:	00c787b3          	add	a5,a5,a2
    1074:	02e78333          	mul	t1,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1078:	0187d793          	srli	a5,a5,0x18
    107c:	0077f793          	andi	a5,a5,7
    1080:	00578793          	addi	a5,a5,5
    1084:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1088:	00c307b3          	add	a5,t1,a2
    108c:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1090:	0147d793          	srli	a5,a5,0x14
    1094:	80078793          	addi	a5,a5,-2048
    1098:	00f8a423          	sw	a5,8(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    109c:	00c30333          	add	t1,t1,a2
    10a0:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10a4:	00231313          	slli	t1,t1,0x2
    10a8:	00235313          	srli	t1,t1,0x2
    10ac:	01c36333          	or	t1,t1,t3
    10b0:	00682423          	sw	t1,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10b4:	00c787b3          	add	a5,a5,a2
    10b8:	02e78333          	mul	t1,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10bc:	0187d793          	srli	a5,a5,0x18
    10c0:	0077f793          	andi	a5,a5,7
    10c4:	00578793          	addi	a5,a5,5
    10c8:	00f52423          	sw	a5,8(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10cc:	00c307b3          	add	a5,t1,a2
    10d0:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10d4:	0147d793          	srli	a5,a5,0x14
    10d8:	80078793          	addi	a5,a5,-2048
    10dc:	00f8a623          	sw	a5,12(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10e0:	00c30333          	add	t1,t1,a2
    10e4:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10e8:	00231313          	slli	t1,t1,0x2
    10ec:	00235313          	srli	t1,t1,0x2
    10f0:	01c36333          	or	t1,t1,t3
    10f4:	00682623          	sw	t1,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10f8:	00c787b3          	add	a5,a5,a2
    10fc:	02e78333          	mul	t1,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1100:	0187d793          	srli	a5,a5,0x18
    1104:	0077f793          	andi	a5,a5,7
    1108:	00578793          	addi	a5,a5,5
    110c:	00f52623          	sw	a5,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1110:	00c307b3          	add	a5,t1,a2
    1114:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1118:	0147d793          	srli	a5,a5,0x14
    111c:	80078793          	addi	a5,a5,-2048
    1120:	00f8a823          	sw	a5,16(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1124:	00c30333          	add	t1,t1,a2
    1128:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    112c:	00231313          	slli	t1,t1,0x2
    1130:	00235313          	srli	t1,t1,0x2
    1134:	01c36333          	or	t1,t1,t3
    1138:	00682823          	sw	t1,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    113c:	00c787b3          	add	a5,a5,a2
    1140:	02e78333          	mul	t1,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1144:	0187d793          	srli	a5,a5,0x18
    1148:	0077f793          	andi	a5,a5,7
    114c:	00578793          	addi	a5,a5,5
    1150:	00f52823          	sw	a5,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1154:	00c307b3          	add	a5,t1,a2
    1158:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    115c:	0147d793          	srli	a5,a5,0x14
    1160:	80078793          	addi	a5,a5,-2048
    1164:	00f8aa23          	sw	a5,20(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1168:	00c30333          	add	t1,t1,a2
    116c:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1170:	00231313          	slli	t1,t1,0x2
    1174:	00235313          	srli	t1,t1,0x2
    1178:	01c36333          	or	t1,t1,t3
    117c:	00682a23          	sw	t1,20(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1180:	00c787b3          	add	a5,a5,a2
    1184:	02e78333          	mul	t1,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1188:	0187d793          	srli	a5,a5,0x18
    118c:	0077f793          	andi	a5,a5,7
    1190:	00578793          	addi	a5,a5,5
    1194:	00f52a23          	sw	a5,20(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1198:	00c307b3          	add	a5,t1,a2
    119c:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    11a0:	0147d793          	srli	a5,a5,0x14
    11a4:	80078793          	addi	a5,a5,-2048
    11a8:	00f8ac23          	sw	a5,24(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11ac:	00c30333          	add	t1,t1,a2
    11b0:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    11b4:	00231313          	slli	t1,t1,0x2
    11b8:	00235313          	srli	t1,t1,0x2
    11bc:	01c36333          	or	t1,t1,t3
    11c0:	00682c23          	sw	t1,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11c4:	00c787b3          	add	a5,a5,a2
    11c8:	02e78333          	mul	t1,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    11cc:	0187d793          	srli	a5,a5,0x18
    11d0:	0077f793          	andi	a5,a5,7
    11d4:	00578793          	addi	a5,a5,5
    11d8:	00f52c23          	sw	a5,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11dc:	00c307b3          	add	a5,t1,a2
    11e0:	02e78333          	mul	t1,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    11e4:	0147d793          	srli	a5,a5,0x14
    11e8:	80078793          	addi	a5,a5,-2048
    11ec:	00f8ae23          	sw	a5,28(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11f0:	00c30333          	add	t1,t1,a2
    11f4:	02e307b3          	mul	a5,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    11f8:	00231713          	slli	a4,t1,0x2
    11fc:	00275713          	srli	a4,a4,0x2
    1200:	01c76733          	or	a4,a4,t3
    1204:	00e82e23          	sw	a4,28(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1208:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    120c:	0187d793          	srli	a5,a5,0x18
    1210:	0077f793          	andi	a5,a5,7
    1214:	00578793          	addi	a5,a5,5
    1218:	00f52e23          	sw	a5,28(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    121c:	b0002af3          	csrr	s5,mcycle
    while ((1U << l) < v) ++l;
    1220:	00100613          	li	a2,1
    uint32_t l = 0;
    1224:	00000793          	li	a5,0
    while ((1U << l) < v) ++l;
    1228:	00c48863          	beq	s1,a2,1238 <run_afib_layer.constprop.3+0x324>
    122c:	00178793          	addi	a5,a5,1
    1230:	00f61733          	sll	a4,a2,a5
    1234:	fe976ce3          	bltu	a4,s1,122c <run_afib_layer.constprop.3+0x318>
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    1238:	00cd1713          	slli	a4,s10,0xc
    123c:	00f767b3          	or	a5,a4,a5
    1240:	00001737          	lui	a4,0x1
    1244:	f1870713          	addi	a4,a4,-232 # f18 <run_afib_layer.constprop.3+0x4>
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1248:	f0000437          	lui	s0,0xf0000
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    124c:	00e7e7b3          	or	a5,a5,a4
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1250:	00f42623          	sw	a5,12(s0) # f000000c <__crt0_stack_top+0x6fff800c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1254:	0008a703          	lw	a4,0(a7)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1258:	0ff6f693          	zext.b	a3,a3
    125c:	00869693          	slli	a3,a3,0x8
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1260:	40e42023          	sw	a4,1024(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1264:	00082703          	lw	a4,0(a6)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1268:	11058593          	addi	a1,a1,272
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    126c:	44e42023          	sw	a4,1088(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1270:	00052703          	lw	a4,0(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1274:	0048a303          	lw	t1,4(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1278:	40e00733          	neg	a4,a4
    127c:	48e42023          	sw	a4,1152(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1280:	00482603          	lw	a2,4(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1284:	00452703          	lw	a4,4(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1288:	40642223          	sw	t1,1028(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    128c:	44c42223          	sw	a2,1092(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1290:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1294:	0088a303          	lw	t1,8(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1298:	48e42223          	sw	a4,1156(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    129c:	00882603          	lw	a2,8(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12a0:	00852703          	lw	a4,8(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12a4:	40642423          	sw	t1,1032(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12a8:	44c42423          	sw	a2,1096(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12ac:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12b0:	00c8a303          	lw	t1,12(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12b4:	48e42423          	sw	a4,1160(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12b8:	00c82603          	lw	a2,12(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12bc:	00c52703          	lw	a4,12(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12c0:	40642623          	sw	t1,1036(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12c4:	44c42623          	sw	a2,1100(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12c8:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12cc:	0108a303          	lw	t1,16(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12d0:	48e42623          	sw	a4,1164(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12d4:	01082603          	lw	a2,16(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12d8:	01052703          	lw	a4,16(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12dc:	40642823          	sw	t1,1040(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12e0:	44c42823          	sw	a2,1104(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12e4:	0148a603          	lw	a2,20(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12e8:	40e00733          	neg	a4,a4
    12ec:	48e42823          	sw	a4,1168(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12f0:	40c42a23          	sw	a2,1044(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12f4:	01482603          	lw	a2,20(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12f8:	01452703          	lw	a4,20(a0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12fc:	44c42a23          	sw	a2,1108(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1300:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1304:	0188a303          	lw	t1,24(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1308:	48e42a23          	sw	a4,1172(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    130c:	01882703          	lw	a4,24(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1310:	01852603          	lw	a2,24(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1314:	40642c23          	sw	t1,1048(s0)
    1318:	01c8a883          	lw	a7,28(a7)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    131c:	44e42c23          	sw	a4,1112(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1320:	01c52703          	lw	a4,28(a0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1324:	01c82803          	lw	a6,28(a6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1328:	40c00633          	neg	a2,a2
    132c:	48c42c23          	sw	a2,1176(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1330:	41142e23          	sw	a7,1052(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1334:	45042e23          	sw	a6,1116(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1338:	40e00733          	neg	a4,a4
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    133c:	007f0637          	lui	a2,0x7f0
    1340:	00c6e6b3          	or	a3,a3,a2
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1344:	48e42e23          	sw	a4,1180(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1348:	4cd42023          	sw	a3,1216(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    134c:	00098613          	mv	a2,s3
    1350:	f0001537          	lui	a0,0xf0001
    1354:	e6dfe0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1358:	b0002a73          	csrr	s4,mcycle
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    135c:	800027b7          	lui	a5,0x80002
    1360:	00fd0713          	addi	a4,s10,15
    1364:	11078793          	addi	a5,a5,272 # 80002110 <out_buf>
    1368:	04e12623          	sw	a4,76(sp)
    136c:	02f12623          	sw	a5,44(sp)
            const uint32_t word = regs[REG_RES + w];
    1370:	30040e13          	addi	t3,s0,768
    uint32_t setup = 0, push = 0, wait = 0, rd = 0, hw = 0, polls = 0, act_w = 0;
    1374:	00000313          	li	t1,0
    1378:	00000813          	li	a6,0
    137c:	00000693          	li	a3,0
    1380:	02012823          	sw	zero,48(sp)
    1384:	04012223          	sw	zero,68(sp)
    uint32_t pushed_steps = 0;
    1388:	00000d93          	li	s11,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    138c:	00000c93          	li	s9,0
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    1390:	00001f37          	lui	t5,0x1
            if (2U * w + 1U < valid) {
    1394:	00100393          	li	t2,1
    1398:	05312823          	sw	s3,80(sp)
    139c:	05512a23          	sw	s5,84(sp)
    13a0:	05412c23          	sw	s4,88(sp)
    13a4:	00048713          	mv	a4,s1
        uint32_t need_end = tail * stride - PAD_LEFT + KERNEL;
    13a8:	018c8793          	addi	a5,s9,24
        if (need_end > len_in) need_end = len_in;
    13ac:	00fd7463          	bgeu	s10,a5,13b4 <run_afib_layer.constprop.3+0x4a0>
    13b0:	000d0793          	mv	a5,s10
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    13b4:	b00022f3          	csrr	t0,mcycle
        if (pushed_steps < need_end) {
    13b8:	02fdf463          	bgeu	s11,a5,13e0 <run_afib_layer.constprop.3+0x4cc>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    13bc:	02f707b3          	mul	a5,a4,a5
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    13c0:	03b70db3          	mul	s11,a4,s11
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    13c4:	00378493          	addi	s1,a5,3
    13c8:	0024d593          	srli	a1,s1,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    13cc:	002dd793          	srli	a5,s11,0x2
            const uint32_t nw = need_words - start_word;
    13d0:	40f589b3          	sub	s3,a1,a5
            if (nw > 0) {
    13d4:	32f59663          	bne	a1,a5,1700 <run_afib_layer.constprop.3+0x7ec>
            pushed_steps = (need_words << 2) / c_in;
    13d8:	ffc4f493          	andi	s1,s1,-4
    13dc:	02e4ddb3          	divu	s11,s1,a4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    13e0:	b00025f3          	csrr	a1,mcycle
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
    13e4:	02c12603          	lw	a2,44(sp)
    13e8:	003c9793          	slli	a5,s9,0x3
            const uint32_t word = regs[REG_RES + w];
    13ec:	f0000c37          	lui	s8,0xf0000
    13f0:	f0000bb7          	lui	s7,0xf0000
    13f4:	f0000b37          	lui	s6,0xf0000
    13f8:	f0000ab7          	lui	s5,0xf0000
    13fc:	f0000a37          	lui	s4,0xf0000
    1400:	f00009b7          	lui	s3,0xf0000
    1404:	f00004b7          	lui	s1,0xf0000
    1408:	00c787b3          	add	a5,a5,a2
    140c:	02c12a23          	sw	a2,52(sp)
    1410:	008c9893          	slli	a7,s9,0x8
    1414:	419d0fb3          	sub	t6,s10,s9
    1418:	304c0c13          	addi	s8,s8,772 # f0000304 <__crt0_stack_top+0x6fff8304>
    141c:	308b8b93          	addi	s7,s7,776 # f0000308 <__crt0_stack_top+0x6fff8308>
    1420:	30cb0b13          	addi	s6,s6,780 # f000030c <__crt0_stack_top+0x6fff830c>
    1424:	310a8a93          	addi	s5,s5,784 # f0000310 <__crt0_stack_top+0x6fff8310>
    1428:	314a0a13          	addi	s4,s4,788 # f0000314 <__crt0_stack_top+0x6fff8314>
    142c:	31898993          	addi	s3,s3,792 # f0000318 <__crt0_stack_top+0x6fff8318>
    1430:	31c48493          	addi	s1,s1,796 # f000031c <__crt0_stack_top+0x6fff831c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1434:	00000613          	li	a2,0
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
    1438:	04000e93          	li	t4,64
    143c:	03b12c23          	sw	s11,56(sp)
    1440:	03912e23          	sw	s9,60(sp)
    1444:	04512023          	sw	t0,64(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1448:	b00022f3          	csrr	t0,mcycle
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    144c:	00c8e533          	or	a0,a7,a2
    1450:	00756513          	ori	a0,a0,7
    1454:	00a42023          	sw	a0,0(s0)
    1458:	800f0c93          	addi	s9,t5,-2048 # 800 <run_afib_layer.constprop.1+0x3f4>
    145c:	0080006f          	j	1464 <run_afib_layer.constprop.3+0x550>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1460:	240c8a63          	beqz	s9,16b4 <run_afib_layer.constprop.3+0x7a0>
        status = regs[REG_STATUS];
    1464:	00442503          	lw	a0,4(s0)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1468:	fffc8c93          	addi	s9,s9,-1
    146c:	00157513          	andi	a0,a0,1
    1470:	fe0508e3          	beqz	a0,1460 <run_afib_layer.constprop.3+0x54c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1474:	b0002cf3          	csrr	s9,mcycle
            const uint32_t word = regs[REG_RES + w];
    1478:	000e2503          	lw	a0,0(t3) # 40000000 <__neorv32_ram_size+0x3fff8000>
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    147c:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1480:	00a78023          	sb	a0,0(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1484:	01b780a3          	sb	s11,1(a5)
            if (2U * w + 1U < valid) {
    1488:	0e7f8a63          	beq	t6,t2,157c <run_afib_layer.constprop.3+0x668>
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    148c:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1490:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1494:	01b78423          	sb	s11,8(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1498:	00a784a3          	sb	a0,9(a5)
            const uint32_t word = regs[REG_RES + w];
    149c:	000c2503          	lw	a0,0(s8)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    14a0:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    14a4:	00a78823          	sb	a0,16(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    14a8:	01b788a3          	sb	s11,17(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    14ac:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    14b0:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    14b4:	01b78c23          	sb	s11,24(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    14b8:	00a78ca3          	sb	a0,25(a5)
            const uint32_t word = regs[REG_RES + w];
    14bc:	000ba503          	lw	a0,0(s7)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    14c0:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    14c4:	02a78023          	sb	a0,32(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    14c8:	03b780a3          	sb	s11,33(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    14cc:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    14d0:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    14d4:	03b78423          	sb	s11,40(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    14d8:	02a784a3          	sb	a0,41(a5)
            const uint32_t word = regs[REG_RES + w];
    14dc:	000b2503          	lw	a0,0(s6)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    14e0:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    14e4:	02a78823          	sb	a0,48(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    14e8:	03b788a3          	sb	s11,49(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    14ec:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    14f0:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    14f4:	03b78c23          	sb	s11,56(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    14f8:	02a78ca3          	sb	a0,57(a5)
            const uint32_t word = regs[REG_RES + w];
    14fc:	000aa503          	lw	a0,0(s5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1500:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1504:	04a78023          	sb	a0,64(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1508:	05b780a3          	sb	s11,65(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    150c:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1510:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1514:	05b78423          	sb	s11,72(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1518:	04a784a3          	sb	a0,73(a5)
            const uint32_t word = regs[REG_RES + w];
    151c:	000a2503          	lw	a0,0(s4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1520:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1524:	04a78823          	sb	a0,80(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1528:	05b788a3          	sb	s11,81(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    152c:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1530:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1534:	05b78c23          	sb	s11,88(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1538:	04a78ca3          	sb	a0,89(a5)
            const uint32_t word = regs[REG_RES + w];
    153c:	0009a503          	lw	a0,0(s3)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1540:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1544:	06a78023          	sb	a0,96(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1548:	07b780a3          	sb	s11,97(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    154c:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1550:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1554:	07b78423          	sb	s11,104(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1558:	06a784a3          	sb	a0,105(a5)
            const uint32_t word = regs[REG_RES + w];
    155c:	0004a503          	lw	a0,0(s1)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1560:	00855d93          	srli	s11,a0,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1564:	06a78823          	sb	a0,112(a5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1568:	07b788a3          	sb	s11,113(a5)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    156c:	01055d93          	srli	s11,a0,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1570:	01855513          	srli	a0,a0,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1574:	07b78c23          	sb	s11,120(a5)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1578:	06a78ca3          	sb	a0,121(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    157c:	b0002573          	csrr	a0,mcycle
            hw += regs[REG_CYCLES];
    1580:	00842d83          	lw	s11,8(s0)
    1584:	405682b3          	sub	t0,a3,t0
    1588:	41980833          	sub	a6,a6,s9
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
    158c:	01060613          	addi	a2,a2,16 # 7f0010 <__neorv32_ram_size+0x7e8010>
            wait += ts1 - ts0;
    1590:	019286b3          	add	a3,t0,s9
            rd += ts2 - ts1;
    1594:	00a80833          	add	a6,a6,a0
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
    1598:	00278793          	addi	a5,a5,2
            hw += regs[REG_CYCLES];
    159c:	01b30333          	add	t1,t1,s11
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
    15a0:	ebd614e3          	bne	a2,t4,1448 <run_afib_layer.constprop.3+0x534>
    15a4:	03012783          	lw	a5,48(sp)
    15a8:	04012283          	lw	t0,64(sp)
    15ac:	03c12c83          	lw	s9,60(sp)
    15b0:	03812d83          	lw	s11,56(sp)
    15b4:	405782b3          	sub	t0,a5,t0
        push += tp1 - tp0;
    15b8:	005587b3          	add	a5,a1,t0
    15bc:	02f12823          	sw	a5,48(sp)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    15c0:	04c12783          	lw	a5,76(sp)
    15c4:	010c8c93          	addi	s9,s9,16
    15c8:	defc90e3          	bne	s9,a5,13a8 <run_afib_layer.constprop.3+0x494>
    15cc:	02c12783          	lw	a5,44(sp)
    setup = cycle() - t0;
    15d0:	05412a83          	lw	s5,84(sp)
    15d4:	05812a03          	lw	s4,88(sp)
    const uint32_t h = fnv1a(out_buf.bytes, len_out * c_out);
    15d8:	003d1593          	slli	a1,s10,0x3
    setup = cycle() - t0;
    15dc:	05012983          	lw	s3,80(sp)
    15e0:	03412883          	lw	a7,52(sp)
    15e4:	00f585b3          	add	a1,a1,a5
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15e8:	01000637          	lui	a2,0x1000
    uint32_t hash = UINT32_C(2166136261);
    15ec:	811ca7b7          	lui	a5,0x811ca
    setup = cycle() - t0;
    15f0:	00070493          	mv	s1,a4
    15f4:	415a0a33          	sub	s4,s4,s5
    uint32_t hash = UINT32_C(2166136261);
    15f8:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c1dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15fc:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff8193>
    1600:	0008c703          	lbu	a4,0(a7)
    for (uint32_t i = 0; i < count; ++i)
    1604:	00188893          	addi	a7,a7,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1608:	00f747b3          	xor	a5,a4,a5
    160c:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1610:	feb898e3          	bne	a7,a1,1600 <run_afib_layer.constprop.3+0x6ec>
    neorv32_uart0_printf("LAYER_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1614:	03012703          	lw	a4,48(sp)
    1618:	04412603          	lw	a2,68(sp)
    161c:	00f12e23          	sw	a5,28(sp)
    1620:	00ea0733          	add	a4,s4,a4
    1624:	03012783          	lw	a5,48(sp)
    1628:	00d70733          	add	a4,a4,a3
    162c:	00c989b3          	add	s3,s3,a2
    1630:	01070733          	add	a4,a4,a6
    1634:	000045b7          	lui	a1,0x4
    1638:	01312c23          	sw	s3,24(sp)
    163c:	01012823          	sw	a6,16(sp)
    1640:	00d12623          	sw	a3,12(sp)
    1644:	00f12423          	sw	a5,8(sp)
    1648:	00e12023          	sw	a4,0(sp)
    164c:	01412223          	sw	s4,4(sp)
    1650:	00612a23          	sw	t1,20(sp)
    1654:	00048793          	mv	a5,s1
    1658:	00090613          	mv	a2,s2
    165c:	000d0713          	mv	a4,s10
    1660:	000d0693          	mv	a3,s10
    1664:	eb058593          	addi	a1,a1,-336 # 3eb0 <__fini_array_end+0x1c>
    1668:	00100893          	li	a7,1
    166c:	00800813          	li	a6,8
    1670:	fff50537          	lui	a0,0xfff50
    1674:	758020ef          	jal	3dcc <neorv32_uart_printf>
}
    1678:	09c12083          	lw	ra,156(sp)
    167c:	09812403          	lw	s0,152(sp)
    1680:	09412483          	lw	s1,148(sp)
    1684:	09012903          	lw	s2,144(sp)
    1688:	08c12983          	lw	s3,140(sp)
    168c:	08812a03          	lw	s4,136(sp)
    1690:	08412a83          	lw	s5,132(sp)
    1694:	08012b03          	lw	s6,128(sp)
    1698:	07c12b83          	lw	s7,124(sp)
    169c:	07812c03          	lw	s8,120(sp)
    16a0:	07412c83          	lw	s9,116(sp)
    16a4:	07012d03          	lw	s10,112(sp)
    16a8:	06c12d83          	lw	s11,108(sp)
    16ac:	0a010113          	addi	sp,sp,160
    16b0:	00008067          	ret
    16b4:	09812403          	lw	s0,152(sp)
    16b8:	09c12083          	lw	ra,156(sp)
    16bc:	09412483          	lw	s1,148(sp)
    16c0:	08c12983          	lw	s3,140(sp)
    16c4:	08812a03          	lw	s4,136(sp)
    16c8:	08412a83          	lw	s5,132(sp)
    16cc:	08012b03          	lw	s6,128(sp)
    16d0:	07c12b83          	lw	s7,124(sp)
    16d4:	07812c03          	lw	s8,120(sp)
    16d8:	07412c83          	lw	s9,116(sp)
    16dc:	07012d03          	lw	s10,112(sp)
    16e0:	06c12d83          	lw	s11,108(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    16e4:	00090613          	mv	a2,s2
}
    16e8:	09012903          	lw	s2,144(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    16ec:	000045b7          	lui	a1,0x4
    16f0:	e9458593          	addi	a1,a1,-364 # 3e94 <__fini_array_end>
    16f4:	fff50537          	lui	a0,0xfff50
}
    16f8:	0a010113          	addi	sp,sp,160
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    16fc:	6d00206f          	j	3dcc <neorv32_uart_printf>
                copy_words(regs + REG_PUSH, act_buf.words + start_word, nw);
    1700:	04e12e23          	sw	a4,92(sp)
    1704:	04812703          	lw	a4,72(sp)
    1708:	00279793          	slli	a5,a5,0x2
    170c:	f0001537          	lui	a0,0xf0001
    1710:	00f705b3          	add	a1,a4,a5
    1714:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff8800>
    1718:	00098613          	mv	a2,s3
    171c:	05012023          	sw	a6,64(sp)
    1720:	02612e23          	sw	t1,60(sp)
    1724:	02d12c23          	sw	a3,56(sp)
    1728:	02512a23          	sw	t0,52(sp)
    172c:	a95fe0ef          	jal	1c0 <copy_words>
                act_w += nw;
    1730:	04412783          	lw	a5,68(sp)
    1734:	f0000e37          	lui	t3,0xf0000
    1738:	05c12703          	lw	a4,92(sp)
    173c:	013787b3          	add	a5,a5,s3
    1740:	04012803          	lw	a6,64(sp)
    1744:	03c12303          	lw	t1,60(sp)
    1748:	03812683          	lw	a3,56(sp)
    174c:	03412283          	lw	t0,52(sp)
    1750:	04f12223          	sw	a5,68(sp)
    1754:	00100393          	li	t2,1
    1758:	300e0e13          	addi	t3,t3,768 # f0000300 <__crt0_stack_top+0x6fff8300>
    175c:	00001f37          	lui	t5,0x1
    1760:	c79ff06f          	j	13d8 <run_afib_layer.constprop.3+0x4c4>

00001764 <run_afib_layer.constprop.2>:
    fill_i8(act_buf.bytes, len_in * c_in, &state);
    1764:	02c58833          	mul	a6,a1,a2
    uint32_t state = UINT32_C(0x6432a567) + id;
    1768:	6432a7b7          	lui	a5,0x6432a
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
    176c:	f6010113          	addi	sp,sp,-160
    1770:	80003737          	lui	a4,0x80003
    uint32_t state = UINT32_C(0x6432a567) + id;
    1774:	56778793          	addi	a5,a5,1383 # 6432a567 <__neorv32_ram_size+0x64322567>
    1778:	11470713          	addi	a4,a4,276 # 80003114 <act_buf>
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
    177c:	09212823          	sw	s2,144(sp)
    1780:	07912a23          	sw	s9,116(sp)
    1784:	00050913          	mv	s2,a0
    1788:	00058c93          	mv	s9,a1
    uint32_t state = UINT32_C(0x6432a567) + id;
    178c:	00f507b3          	add	a5,a0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1790:	3c6ef5b7          	lui	a1,0x3c6ef
    1794:	00196537          	lui	a0,0x196
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
    1798:	08912a23          	sw	s1,148(sp)
    179c:	08112e23          	sw	ra,156(sp)
    17a0:	08812c23          	sw	s0,152(sp)
    17a4:	09312623          	sw	s3,140(sp)
    17a8:	09412423          	sw	s4,136(sp)
    17ac:	09512223          	sw	s5,132(sp)
    17b0:	09612023          	sw	s6,128(sp)
    17b4:	07712e23          	sw	s7,124(sp)
    17b8:	07812c23          	sw	s8,120(sp)
    17bc:	07a12823          	sw	s10,112(sp)
    17c0:	07b12623          	sw	s11,108(sp)
    17c4:	00060493          	mv	s1,a2
    for (uint32_t i = 0; i < count; ++i)
    17c8:	04e12223          	sw	a4,68(sp)
    17cc:	01070833          	add	a6,a4,a6
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17d0:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18e60d>
    17d4:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
    17d8:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    17dc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17e0:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    17e4:	0187d613          	srli	a2,a5,0x18
    17e8:	f8060613          	addi	a2,a2,-128
        dst[i] = lcg_i8(state);
    17ec:	fec70fa3          	sb	a2,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    17f0:	fee814e3          	bne	a6,a4,17d8 <run_afib_layer.constprop.2+0x74>
    fill_i8(w_buf.bytes, KERNEL * c_in * c_out, &state);
    17f4:	800015b7          	lui	a1,0x80001
    17f8:	11058713          	addi	a4,a1,272 # 80001110 <w_buf>
    17fc:	00649e13          	slli	t3,s1,0x6
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1800:	00196637          	lui	a2,0x196
    1804:	3c6ef837          	lui	a6,0x3c6ef
    1808:	00ee08b3          	add	a7,t3,a4
    180c:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18e60d>
    1810:	35f80813          	addi	a6,a6,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
    1814:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1818:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    181c:	010787b3          	add	a5,a5,a6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1820:	0187d513          	srli	a0,a5,0x18
    1824:	f8050513          	addi	a0,a0,-128
        dst[i] = lcg_i8(state);
    1828:	fea70fa3          	sb	a0,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    182c:	ff1714e3          	bne	a4,a7,1814 <run_afib_layer.constprop.2+0xb0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1830:	02c787b3          	mul	a5,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1834:	88018313          	addi	t1,gp,-1920 # 80000080 <q_bias>
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    1838:	002e5993          	srli	s3,t3,0x2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    183c:	800008b7          	lui	a7,0x80000
    1840:	40000e37          	lui	t3,0x40000
    1844:	04088893          	addi	a7,a7,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1848:	80000537          	lui	a0,0x80000
    184c:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1850:	010787b3          	add	a5,a5,a6
    1854:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1858:	0147d793          	srli	a5,a5,0x14
    185c:	80078793          	addi	a5,a5,-2048
    1860:	00f32023          	sw	a5,0(t1) # 40000000 <__neorv32_ram_size+0x3fff8000>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1864:	01070733          	add	a4,a4,a6
    1868:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    186c:	00271713          	slli	a4,a4,0x2
    1870:	00275713          	srli	a4,a4,0x2
    1874:	01c76733          	or	a4,a4,t3
    1878:	00e8a023          	sw	a4,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    187c:	010787b3          	add	a5,a5,a6
    1880:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1884:	0187d793          	srli	a5,a5,0x18
    1888:	0077f793          	andi	a5,a5,7
    188c:	00578793          	addi	a5,a5,5
    1890:	00f52023          	sw	a5,0(a0) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1894:	010707b3          	add	a5,a4,a6
    1898:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    189c:	0147d793          	srli	a5,a5,0x14
    18a0:	80078793          	addi	a5,a5,-2048
    18a4:	00f32223          	sw	a5,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18a8:	01070733          	add	a4,a4,a6
    18ac:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    18b0:	00271713          	slli	a4,a4,0x2
    18b4:	00275713          	srli	a4,a4,0x2
    18b8:	01c76733          	or	a4,a4,t3
    18bc:	00e8a223          	sw	a4,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18c0:	010787b3          	add	a5,a5,a6
    18c4:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    18c8:	0187d793          	srli	a5,a5,0x18
    18cc:	0077f793          	andi	a5,a5,7
    18d0:	00578793          	addi	a5,a5,5
    18d4:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18d8:	010707b3          	add	a5,a4,a6
    18dc:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    18e0:	0147d793          	srli	a5,a5,0x14
    18e4:	80078793          	addi	a5,a5,-2048
    18e8:	00f32423          	sw	a5,8(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    18ec:	01070733          	add	a4,a4,a6
    18f0:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    18f4:	00271713          	slli	a4,a4,0x2
    18f8:	00275713          	srli	a4,a4,0x2
    18fc:	01c76733          	or	a4,a4,t3
    1900:	00e8a423          	sw	a4,8(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1904:	010787b3          	add	a5,a5,a6
    1908:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    190c:	0187d793          	srli	a5,a5,0x18
    1910:	0077f793          	andi	a5,a5,7
    1914:	00578793          	addi	a5,a5,5
    1918:	00f52423          	sw	a5,8(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    191c:	010707b3          	add	a5,a4,a6
    1920:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1924:	0147d793          	srli	a5,a5,0x14
    1928:	80078793          	addi	a5,a5,-2048
    192c:	00f32623          	sw	a5,12(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1930:	01070733          	add	a4,a4,a6
    1934:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1938:	00271713          	slli	a4,a4,0x2
    193c:	00275713          	srli	a4,a4,0x2
    1940:	01c76733          	or	a4,a4,t3
    1944:	00e8a623          	sw	a4,12(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1948:	010787b3          	add	a5,a5,a6
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    194c:	0187d793          	srli	a5,a5,0x18
    1950:	0077f793          	andi	a5,a5,7
    1954:	00578793          	addi	a5,a5,5
    1958:	00f52623          	sw	a5,12(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    195c:	b0002af3          	csrr	s5,mcycle
    while ((1U << l) < v) ++l;
    1960:	00100613          	li	a2,1
    uint32_t l = 0;
    1964:	00000793          	li	a5,0
    while ((1U << l) < v) ++l;
    1968:	00c48863          	beq	s1,a2,1978 <run_afib_layer.constprop.2+0x214>
    196c:	00178793          	addi	a5,a5,1
    1970:	00f61733          	sll	a4,a2,a5
    1974:	fe976ce3          	bltu	a4,s1,196c <run_afib_layer.constprop.2+0x208>
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    1978:	00cc9713          	slli	a4,s9,0xc
    197c:	00f767b3          	or	a5,a4,a5
    1980:	00001737          	lui	a4,0x1
    1984:	f1070713          	addi	a4,a4,-240 # f10 <run_afib_layer.constprop.1+0xb04>
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1988:	f0000437          	lui	s0,0xf0000
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    198c:	00e7e7b3          	or	a5,a5,a4
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1990:	00f42623          	sw	a5,12(s0) # f000000c <__crt0_stack_top+0x6fff800c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1994:	00032703          	lw	a4,0(t1)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1998:	0ff6f693          	zext.b	a3,a3
    199c:	00869693          	slli	a3,a3,0x8
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    19a0:	40e42023          	sw	a4,1024(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    19a4:	0008a703          	lw	a4,0(a7)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    19a8:	11058593          	addi	a1,a1,272
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    19ac:	44e42023          	sw	a4,1088(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19b0:	00052703          	lw	a4,0(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    19b4:	00432803          	lw	a6,4(t1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19b8:	40e00733          	neg	a4,a4
    19bc:	48e42023          	sw	a4,1152(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    19c0:	0048a603          	lw	a2,4(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19c4:	00452703          	lw	a4,4(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    19c8:	41042223          	sw	a6,1028(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    19cc:	44c42223          	sw	a2,1092(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19d0:	40e00733          	neg	a4,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    19d4:	00832803          	lw	a6,8(t1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19d8:	48e42223          	sw	a4,1156(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    19dc:	0088a703          	lw	a4,8(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19e0:	00852603          	lw	a2,8(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    19e4:	41042423          	sw	a6,1032(s0)
    19e8:	00c32303          	lw	t1,12(t1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    19ec:	44e42423          	sw	a4,1096(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19f0:	00c52703          	lw	a4,12(a0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    19f4:	00c8a803          	lw	a6,12(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    19f8:	40c00633          	neg	a2,a2
    19fc:	48c42423          	sw	a2,1160(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1a00:	40642623          	sw	t1,1036(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1a04:	45042623          	sw	a6,1100(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1a08:	40e00733          	neg	a4,a4
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1a0c:	007f0637          	lui	a2,0x7f0
    1a10:	00c6e6b3          	or	a3,a3,a2
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1a14:	48e42623          	sw	a4,1164(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1a18:	4cd42023          	sw	a3,1216(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1a1c:	00098613          	mv	a2,s3
    1a20:	f0001537          	lui	a0,0xf0001
    1a24:	f9cfe0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1a28:	b0002a73          	csrr	s4,mcycle
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1a2c:	800027b7          	lui	a5,0x80002
    1a30:	00fc8713          	addi	a4,s9,15
    1a34:	11078b13          	addi	s6,a5,272 # 80002110 <out_buf>
    1a38:	04e12423          	sw	a4,72(sp)
            const uint32_t word = regs[REG_RES + w];
    1a3c:	30040e13          	addi	t3,s0,768
    uint32_t setup = 0, push = 0, wait = 0, rd = 0, hw = 0, polls = 0, act_w = 0;
    1a40:	00000313          	li	t1,0
    1a44:	00000813          	li	a6,0
    1a48:	00000693          	li	a3,0
    1a4c:	04012023          	sw	zero,64(sp)
    uint32_t pushed_steps = 0;
    1a50:	00000d13          	li	s10,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1a54:	00000793          	li	a5,0
            if (2U * w + 1U < valid) {
    1a58:	00100293          	li	t0,1
    1a5c:	02012623          	sw	zero,44(sp)
    1a60:	05312623          	sw	s3,76(sp)
    1a64:	05512823          	sw	s5,80(sp)
    1a68:	05412a23          	sw	s4,84(sp)
    1a6c:	00048893          	mv	a7,s1
        uint32_t need_end = tail * stride - PAD_LEFT + KERNEL;
    1a70:	01878713          	addi	a4,a5,24
        if (need_end > len_in) need_end = len_in;
    1a74:	00ecf463          	bgeu	s9,a4,1a7c <run_afib_layer.constprop.2+0x318>
    1a78:	000c8713          	mv	a4,s9
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1a7c:	b0002673          	csrr	a2,mcycle
    1a80:	02c12823          	sw	a2,48(sp)
        if (pushed_steps < need_end) {
    1a84:	02ed7463          	bgeu	s10,a4,1aac <run_afib_layer.constprop.2+0x348>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1a88:	02e88733          	mul	a4,a7,a4
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1a8c:	03a88d33          	mul	s10,a7,s10
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1a90:	00370493          	addi	s1,a4,3
    1a94:	0024d593          	srli	a1,s1,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1a98:	002d5713          	srli	a4,s10,0x2
            const uint32_t nw = need_words - start_word;
    1a9c:	40e589b3          	sub	s3,a1,a4
            if (nw > 0) {
    1aa0:	32e59063          	bne	a1,a4,1dc0 <run_afib_layer.constprop.2+0x65c>
            pushed_steps = (need_words << 2) / c_in;
    1aa4:	ffc4f493          	andi	s1,s1,-4
    1aa8:	0314dd33          	divu	s10,s1,a7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1aac:	b00025f3          	csrr	a1,mcycle
            const uint32_t word = regs[REG_RES + w];
    1ab0:	f0000db7          	lui	s11,0xf0000
    1ab4:	00279713          	slli	a4,a5,0x2
    1ab8:	f0000c37          	lui	s8,0xf0000
    1abc:	f0000bb7          	lui	s7,0xf0000
    1ac0:	f0000ab7          	lui	s5,0xf0000
    1ac4:	f0000a37          	lui	s4,0xf0000
    1ac8:	f00009b7          	lui	s3,0xf0000
    1acc:	f00004b7          	lui	s1,0xf0000
    1ad0:	01670733          	add	a4,a4,s6
    1ad4:	00879f13          	slli	t5,a5,0x8
    1ad8:	03612a23          	sw	s6,52(sp)
    1adc:	40fc8fb3          	sub	t6,s9,a5
    1ae0:	304d8d93          	addi	s11,s11,772 # f0000304 <__crt0_stack_top+0x6fff8304>
    1ae4:	308c0c13          	addi	s8,s8,776 # f0000308 <__crt0_stack_top+0x6fff8308>
    1ae8:	30cb8b93          	addi	s7,s7,780 # f000030c <__crt0_stack_top+0x6fff830c>
    1aec:	310a8a93          	addi	s5,s5,784 # f0000310 <__crt0_stack_top+0x6fff8310>
    1af0:	314a0a13          	addi	s4,s4,788 # f0000314 <__crt0_stack_top+0x6fff8314>
    1af4:	31898993          	addi	s3,s3,792 # f0000318 <__crt0_stack_top+0x6fff8318>
    1af8:	31c48493          	addi	s1,s1,796 # f000031c <__crt0_stack_top+0x6fff831c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1afc:	00000513          	li	a0,0
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    1b00:	00001eb7          	lui	t4,0x1
    1b04:	03a12c23          	sw	s10,56(sp)
    1b08:	02f12e23          	sw	a5,60(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b0c:	b0002673          	csrr	a2,mcycle
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    1b10:	00af67b3          	or	a5,t5,a0
    1b14:	0077e793          	ori	a5,a5,7
    1b18:	00f42023          	sw	a5,0(s0)
    1b1c:	800e8393          	addi	t2,t4,-2048 # 800 <run_afib_layer.constprop.1+0x3f4>
    1b20:	0080006f          	j	1b28 <run_afib_layer.constprop.2+0x3c4>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1b24:	24038863          	beqz	t2,1d74 <run_afib_layer.constprop.2+0x610>
        status = regs[REG_STATUS];
    1b28:	00442783          	lw	a5,4(s0)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1b2c:	fff38393          	addi	t2,t2,-1
    1b30:	0017f793          	andi	a5,a5,1
    1b34:	fe0788e3          	beqz	a5,1b24 <run_afib_layer.constprop.2+0x3c0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1b38:	b00023f3          	csrr	t2,mcycle
            const uint32_t word = regs[REG_RES + w];
    1b3c:	000e2783          	lw	a5,0(t3) # 40000000 <__neorv32_ram_size+0x3fff8000>
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1b40:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1b44:	00f70023          	sb	a5,0(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1b48:	01a700a3          	sb	s10,1(a4)
            if (2U * w + 1U < valid) {
    1b4c:	0e5f8a63          	beq	t6,t0,1c40 <run_afib_layer.constprop.2+0x4dc>
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1b50:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1b54:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1b58:	01a70223          	sb	s10,4(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1b5c:	00f702a3          	sb	a5,5(a4)
            const uint32_t word = regs[REG_RES + w];
    1b60:	000da783          	lw	a5,0(s11)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1b64:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1b68:	00f70423          	sb	a5,8(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1b6c:	01a704a3          	sb	s10,9(a4)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1b70:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1b74:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1b78:	01a70623          	sb	s10,12(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1b7c:	00f706a3          	sb	a5,13(a4)
            const uint32_t word = regs[REG_RES + w];
    1b80:	000c2783          	lw	a5,0(s8)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1b84:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1b88:	00f70823          	sb	a5,16(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1b8c:	01a708a3          	sb	s10,17(a4)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1b90:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1b94:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1b98:	01a70a23          	sb	s10,20(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1b9c:	00f70aa3          	sb	a5,21(a4)
            const uint32_t word = regs[REG_RES + w];
    1ba0:	000ba783          	lw	a5,0(s7)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1ba4:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1ba8:	00f70c23          	sb	a5,24(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1bac:	01a70ca3          	sb	s10,25(a4)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1bb0:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1bb4:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1bb8:	01a70e23          	sb	s10,28(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1bbc:	00f70ea3          	sb	a5,29(a4)
            const uint32_t word = regs[REG_RES + w];
    1bc0:	000aa783          	lw	a5,0(s5)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1bc4:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1bc8:	02f70023          	sb	a5,32(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1bcc:	03a700a3          	sb	s10,33(a4)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1bd0:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1bd4:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1bd8:	03a70223          	sb	s10,36(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1bdc:	02f702a3          	sb	a5,37(a4)
            const uint32_t word = regs[REG_RES + w];
    1be0:	000a2783          	lw	a5,0(s4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1be4:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1be8:	02f70423          	sb	a5,40(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1bec:	03a704a3          	sb	s10,41(a4)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1bf0:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1bf4:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1bf8:	03a70623          	sb	s10,44(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1bfc:	02f706a3          	sb	a5,45(a4)
            const uint32_t word = regs[REG_RES + w];
    1c00:	0009a783          	lw	a5,0(s3)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1c04:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1c08:	02f70823          	sb	a5,48(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1c0c:	03a708a3          	sb	s10,49(a4)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1c10:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1c14:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1c18:	03a70a23          	sb	s10,52(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1c1c:	02f70aa3          	sb	a5,53(a4)
            const uint32_t word = regs[REG_RES + w];
    1c20:	0004a783          	lw	a5,0(s1)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1c24:	0087dd13          	srli	s10,a5,0x8
            out_buf.bytes[p0 * c_out + 2U * og] = (int8_t)word;
    1c28:	02f70c23          	sb	a5,56(a4)
            out_buf.bytes[p0 * c_out + 2U * og + 1U] = (int8_t)(word >> 8);
    1c2c:	03a70ca3          	sb	s10,57(a4)
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1c30:	0107dd13          	srli	s10,a5,0x10
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1c34:	0187d793          	srli	a5,a5,0x18
                out_buf.bytes[p1 * c_out + 2U * og] = (int8_t)(word >> 16);
    1c38:	03a70e23          	sb	s10,60(a4)
                out_buf.bytes[p1 * c_out + 2U * og + 1U] = (int8_t)(word >> 24);
    1c3c:	02f70ea3          	sb	a5,61(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c40:	b00027f3          	csrr	a5,mcycle
            hw += regs[REG_CYCLES];
    1c44:	00842d03          	lw	s10,8(s0)
    1c48:	40c68633          	sub	a2,a3,a2
    1c4c:	40780833          	sub	a6,a6,t2
            wait += ts1 - ts0;
    1c50:	007606b3          	add	a3,a2,t2
            rd += ts2 - ts1;
    1c54:	00f80833          	add	a6,a6,a5
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
    1c58:	00270713          	addi	a4,a4,2
            hw += regs[REG_CYCLES];
    1c5c:	01a30333          	add	t1,t1,s10
        for (uint32_t og = 0; og < (c_out >> 1); ++og) {
    1c60:	00051663          	bnez	a0,1c6c <run_afib_layer.constprop.2+0x508>
    1c64:	01000513          	li	a0,16
    1c68:	ea5ff06f          	j	1b0c <run_afib_layer.constprop.2+0x3a8>
    1c6c:	02c12703          	lw	a4,44(sp)
    1c70:	03012603          	lw	a2,48(sp)
    1c74:	03c12783          	lw	a5,60(sp)
    1c78:	03812d03          	lw	s10,56(sp)
    1c7c:	40c70733          	sub	a4,a4,a2
        push += tp1 - tp0;
    1c80:	00e58733          	add	a4,a1,a4
    1c84:	02e12623          	sw	a4,44(sp)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1c88:	04812703          	lw	a4,72(sp)
    1c8c:	01078793          	addi	a5,a5,16
    1c90:	dee790e3          	bne	a5,a4,1a70 <run_afib_layer.constprop.2+0x30c>
    setup = cycle() - t0;
    1c94:	05012a83          	lw	s5,80(sp)
    1c98:	05412a03          	lw	s4,84(sp)
    1c9c:	00088493          	mv	s1,a7
    1ca0:	02c12d83          	lw	s11,44(sp)
    1ca4:	04c12983          	lw	s3,76(sp)
    1ca8:	03412883          	lw	a7,52(sp)
    const uint32_t h = fnv1a(out_buf.bytes, len_out * c_out);
    1cac:	002c9593          	slli	a1,s9,0x2
    uint32_t hash = UINT32_C(2166136261);
    1cb0:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cb4:	01000637          	lui	a2,0x1000
    setup = cycle() - t0;
    1cb8:	415a0a33          	sub	s4,s4,s5
    for (uint32_t i = 0; i < count; ++i)
    1cbc:	016585b3          	add	a1,a1,s6
    uint32_t hash = UINT32_C(2166136261);
    1cc0:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c1dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cc4:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff8193>
    1cc8:	0008c703          	lbu	a4,0(a7)
    for (uint32_t i = 0; i < count; ++i)
    1ccc:	00188893          	addi	a7,a7,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cd0:	00f747b3          	xor	a5,a4,a5
    1cd4:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1cd8:	ff1598e3          	bne	a1,a7,1cc8 <run_afib_layer.constprop.2+0x564>
    neorv32_uart0_printf("LAYER_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1cdc:	04012603          	lw	a2,64(sp)
    1ce0:	01ba0733          	add	a4,s4,s11
    1ce4:	00d70733          	add	a4,a4,a3
    1ce8:	00c989b3          	add	s3,s3,a2
    1cec:	01070733          	add	a4,a4,a6
    1cf0:	000045b7          	lui	a1,0x4
    1cf4:	01312c23          	sw	s3,24(sp)
    1cf8:	00f12e23          	sw	a5,28(sp)
    1cfc:	01012823          	sw	a6,16(sp)
    1d00:	00d12623          	sw	a3,12(sp)
    1d04:	01b12423          	sw	s11,8(sp)
    1d08:	00e12023          	sw	a4,0(sp)
    1d0c:	01412223          	sw	s4,4(sp)
    1d10:	00612a23          	sw	t1,20(sp)
    1d14:	00048793          	mv	a5,s1
    1d18:	00090613          	mv	a2,s2
    1d1c:	000c8713          	mv	a4,s9
    1d20:	000c8693          	mv	a3,s9
    1d24:	eb058593          	addi	a1,a1,-336 # 3eb0 <__fini_array_end+0x1c>
    1d28:	00100893          	li	a7,1
    1d2c:	00400813          	li	a6,4
    1d30:	fff50537          	lui	a0,0xfff50
    1d34:	098020ef          	jal	3dcc <neorv32_uart_printf>
}
    1d38:	09c12083          	lw	ra,156(sp)
    1d3c:	09812403          	lw	s0,152(sp)
    1d40:	09412483          	lw	s1,148(sp)
    1d44:	09012903          	lw	s2,144(sp)
    1d48:	08c12983          	lw	s3,140(sp)
    1d4c:	08812a03          	lw	s4,136(sp)
    1d50:	08412a83          	lw	s5,132(sp)
    1d54:	08012b03          	lw	s6,128(sp)
    1d58:	07c12b83          	lw	s7,124(sp)
    1d5c:	07812c03          	lw	s8,120(sp)
    1d60:	07412c83          	lw	s9,116(sp)
    1d64:	07012d03          	lw	s10,112(sp)
    1d68:	06c12d83          	lw	s11,108(sp)
    1d6c:	0a010113          	addi	sp,sp,160
    1d70:	00008067          	ret
    1d74:	09812403          	lw	s0,152(sp)
    1d78:	09c12083          	lw	ra,156(sp)
    1d7c:	09412483          	lw	s1,148(sp)
    1d80:	08c12983          	lw	s3,140(sp)
    1d84:	08812a03          	lw	s4,136(sp)
    1d88:	08412a83          	lw	s5,132(sp)
    1d8c:	08012b03          	lw	s6,128(sp)
    1d90:	07c12b83          	lw	s7,124(sp)
    1d94:	07812c03          	lw	s8,120(sp)
    1d98:	07412c83          	lw	s9,116(sp)
    1d9c:	07012d03          	lw	s10,112(sp)
    1da0:	06c12d83          	lw	s11,108(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    1da4:	00090613          	mv	a2,s2
}
    1da8:	09012903          	lw	s2,144(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    1dac:	000045b7          	lui	a1,0x4
    1db0:	e9458593          	addi	a1,a1,-364 # 3e94 <__fini_array_end>
    1db4:	fff50537          	lui	a0,0xfff50
}
    1db8:	0a010113          	addi	sp,sp,160
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    1dbc:	0100206f          	j	3dcc <neorv32_uart_printf>
                copy_words(regs + REG_PUSH, act_buf.words + start_word, nw);
    1dc0:	02f12c23          	sw	a5,56(sp)
    1dc4:	04412783          	lw	a5,68(sp)
    1dc8:	00271713          	slli	a4,a4,0x2
    1dcc:	f0001537          	lui	a0,0xf0001
    1dd0:	00e785b3          	add	a1,a5,a4
    1dd4:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff8800>
    1dd8:	00098613          	mv	a2,s3
    1ddc:	05112e23          	sw	a7,92(sp)
    1de0:	05012c23          	sw	a6,88(sp)
    1de4:	02612e23          	sw	t1,60(sp)
    1de8:	02d12a23          	sw	a3,52(sp)
    1dec:	bd4fe0ef          	jal	1c0 <copy_words>
                act_w += nw;
    1df0:	04012783          	lw	a5,64(sp)
    1df4:	f0000e37          	lui	t3,0xf0000
    1df8:	05c12883          	lw	a7,92(sp)
    1dfc:	013787b3          	add	a5,a5,s3
    1e00:	04f12023          	sw	a5,64(sp)
    1e04:	05812803          	lw	a6,88(sp)
    1e08:	03c12303          	lw	t1,60(sp)
    1e0c:	03812783          	lw	a5,56(sp)
    1e10:	03412683          	lw	a3,52(sp)
    1e14:	00100293          	li	t0,1
    1e18:	300e0e13          	addi	t3,t3,768 # f0000300 <__crt0_stack_top+0x6fff8300>
    1e1c:	c89ff06f          	j	1aa4 <run_afib_layer.constprop.2+0x340>

00001e20 <run_afib_layer.constprop.0>:
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
    1e20:	f6010113          	addi	sp,sp,-160
    1e24:	09312623          	sw	s3,140(sp)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1e28:	fff68993          	addi	s3,a3,-1
    1e2c:	00b989b3          	add	s3,s3,a1
    1e30:	02d9d9b3          	divu	s3,s3,a3
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
    1e34:	09212823          	sw	s2,144(sp)
    1e38:	00050913          	mv	s2,a0
    1e3c:	09512223          	sw	s5,132(sp)
    uint32_t state = UINT32_C(0x6432a567) + id;
    1e40:	6432a7b7          	lui	a5,0x6432a
    1e44:	80003ab7          	lui	s5,0x80003
    1e48:	114a8a93          	addi	s5,s5,276 # 80003114 <act_buf>
    fill_i8(act_buf.bytes, len_in * c_in, &state);
    1e4c:	02c58533          	mul	a0,a1,a2
    uint32_t state = UINT32_C(0x6432a567) + id;
    1e50:	56778793          	addi	a5,a5,1383 # 6432a567 <__neorv32_ram_size+0x64322567>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1e54:	001968b7          	lui	a7,0x196
    1e58:	3c6ef837          	lui	a6,0x3c6ef
static void run_afib_layer(volatile uint32_t *regs, uint32_t id, uint32_t len_in,
    1e5c:	08912a23          	sw	s1,148(sp)
    1e60:	09412423          	sw	s4,136(sp)
    1e64:	00060493          	mv	s1,a2
    1e68:	08112e23          	sw	ra,156(sp)
    1e6c:	08812c23          	sw	s0,152(sp)
    1e70:	09612023          	sw	s6,128(sp)
    1e74:	07712e23          	sw	s7,124(sp)
    1e78:	07812c23          	sw	s8,120(sp)
    1e7c:	07912a23          	sw	s9,116(sp)
    1e80:	07a12823          	sw	s10,112(sp)
    1e84:	07b12623          	sw	s11,108(sp)
    1e88:	00058a13          	mv	s4,a1
    1e8c:	000a8613          	mv	a2,s5
    uint32_t state = UINT32_C(0x6432a567) + id;
    1e90:	00f907b3          	add	a5,s2,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1e94:	60d88893          	addi	a7,a7,1549 # 19660d <__neorv32_ram_size+0x18e60d>
    1e98:	35f80813          	addi	a6,a6,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
    1e9c:	00aa8533          	add	a0,s5,a0
    1ea0:	031787b3          	mul	a5,a5,a7
    for (uint32_t i = 0; i < count; ++i)
    1ea4:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ea8:	010787b3          	add	a5,a5,a6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1eac:	0187d593          	srli	a1,a5,0x18
    1eb0:	f8058593          	addi	a1,a1,-128
        dst[i] = lcg_i8(state);
    1eb4:	feb60fa3          	sb	a1,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
    1eb8:	fec514e3          	bne	a0,a2,1ea0 <run_afib_layer.constprop.0+0x80>
    fill_i8(w_buf.bytes, KERNEL * c_in * c_out, &state);
    1ebc:	800015b7          	lui	a1,0x80001
    1ec0:	11058613          	addi	a2,a1,272 # 80001110 <w_buf>
    1ec4:	00549e93          	slli	t4,s1,0x5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ec8:	00196837          	lui	a6,0x196
    1ecc:	3c6ef8b7          	lui	a7,0x3c6ef
    1ed0:	00ce8333          	add	t1,t4,a2
    1ed4:	60d80813          	addi	a6,a6,1549 # 19660d <__neorv32_ram_size+0x18e60d>
    1ed8:	35f88893          	addi	a7,a7,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
    1edc:	030787b3          	mul	a5,a5,a6
    for (uint32_t i = 0; i < count; ++i)
    1ee0:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ee4:	011787b3          	add	a5,a5,a7
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1ee8:	0187d513          	srli	a0,a5,0x18
    1eec:	f8050513          	addi	a0,a0,-128
        dst[i] = lcg_i8(state);
    1ef0:	fea60fa3          	sb	a0,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
    1ef4:	fec314e3          	bne	t1,a2,1edc <run_afib_layer.constprop.0+0xbc>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ef8:	030787b3          	mul	a5,a5,a6
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1efc:	88018e13          	addi	t3,gp,-1920 # 80000080 <q_bias>
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    1f00:	002edd93          	srli	s11,t4,0x2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1f04:	80000337          	lui	t1,0x80000
    1f08:	40000eb7          	lui	t4,0x40000
    1f0c:	04030313          	addi	t1,t1,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1f10:	80000537          	lui	a0,0x80000
    1f14:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f18:	011787b3          	add	a5,a5,a7
    1f1c:	03078633          	mul	a2,a5,a6
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1f20:	0147d793          	srli	a5,a5,0x14
    1f24:	80078793          	addi	a5,a5,-2048
    1f28:	00fe2023          	sw	a5,0(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f2c:	01160633          	add	a2,a2,a7
    1f30:	030607b3          	mul	a5,a2,a6
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1f34:	00261613          	slli	a2,a2,0x2
    1f38:	00265613          	srli	a2,a2,0x2
    1f3c:	01d66633          	or	a2,a2,t4
    1f40:	00c32023          	sw	a2,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f44:	011787b3          	add	a5,a5,a7
    1f48:	03078633          	mul	a2,a5,a6
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1f4c:	0187d793          	srli	a5,a5,0x18
    1f50:	0077f793          	andi	a5,a5,7
    1f54:	00578793          	addi	a5,a5,5
    1f58:	00f52023          	sw	a5,0(a0) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f5c:	01160633          	add	a2,a2,a7
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1f60:	01465793          	srli	a5,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f64:	03060633          	mul	a2,a2,a6
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1f68:	80078793          	addi	a5,a5,-2048
    1f6c:	00fe2223          	sw	a5,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f70:	01160633          	add	a2,a2,a7
    1f74:	030607b3          	mul	a5,a2,a6
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1f78:	00261613          	slli	a2,a2,0x2
    1f7c:	00265613          	srli	a2,a2,0x2
    1f80:	01d66633          	or	a2,a2,t4
    1f84:	00c32223          	sw	a2,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1f88:	011787b3          	add	a5,a5,a7
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1f8c:	0187d793          	srli	a5,a5,0x18
    1f90:	0077f793          	andi	a5,a5,7
    1f94:	00578793          	addi	a5,a5,5
    1f98:	00f52223          	sw	a5,4(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1f9c:	b0002d73          	csrr	s10,mcycle
    while ((1U << l) < v) ++l;
    1fa0:	00100813          	li	a6,1
    uint32_t l = 0;
    1fa4:	00000793          	li	a5,0
    while ((1U << l) < v) ++l;
    1fa8:	01048863          	beq	s1,a6,1fb8 <run_afib_layer.constprop.0+0x198>
    1fac:	00178793          	addi	a5,a5,1
    1fb0:	00f81633          	sll	a2,a6,a5
    1fb4:	fe966ce3          	bltu	a2,s1,1fac <run_afib_layer.constprop.0+0x18c>
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1fb8:	ffe68613          	addi	a2,a3,-2
    1fbc:	00163613          	seqz	a2,a2
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    1fc0:	00ca1813          	slli	a6,s4,0xc
    1fc4:	00f86833          	or	a6,a6,a5
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1fc8:	00661793          	slli	a5,a2,0x6
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    1fcc:	00001637          	lui	a2,0x1
    1fd0:	0107e7b3          	or	a5,a5,a6
    1fd4:	f0860613          	addi	a2,a2,-248 # f08 <run_afib_layer.constprop.1+0xafc>
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1fd8:	02d12223          	sw	a3,36(sp)
    1fdc:	f0000437          	lui	s0,0xf0000
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    1fe0:	00c7e7b3          	or	a5,a5,a2
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    1fe4:	00f42623          	sw	a5,12(s0) # f000000c <__crt0_stack_top+0x6fff800c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1fe8:	000e2603          	lw	a2,0(t3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1fec:	0ff77713          	zext.b	a4,a4
    1ff0:	00871713          	slli	a4,a4,0x8
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1ff4:	40c42023          	sw	a2,1024(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1ff8:	00032603          	lw	a2,0(t1)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1ffc:	11058593          	addi	a1,a1,272
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2000:	44c42023          	sw	a2,1088(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2004:	00052803          	lw	a6,0(a0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    2008:	004e2e03          	lw	t3,4(t3)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    200c:	00452603          	lw	a2,4(a0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2010:	00432883          	lw	a7,4(t1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2014:	41000833          	neg	a6,a6
    2018:	49042023          	sw	a6,1152(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    201c:	41c42223          	sw	t3,1028(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2020:	45142223          	sw	a7,1092(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    2024:	007f0537          	lui	a0,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2028:	40c00633          	neg	a2,a2
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    202c:	00a76733          	or	a4,a4,a0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2030:	48c42223          	sw	a2,1156(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    2034:	4ce42023          	sw	a4,1216(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    2038:	000d8613          	mv	a2,s11
    203c:	f0001537          	lui	a0,0xf0001
    2040:	980fe0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2044:	b0002cf3          	csrr	s9,mcycle
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    2048:	02412683          	lw	a3,36(sp)
    204c:	80002837          	lui	a6,0x80002
    2050:	11080813          	addi	a6,a6,272 # 80002110 <out_buf>
    2054:	00469b93          	slli	s7,a3,0x4
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2058:	30840793          	addi	a5,s0,776
    205c:	40db8fb3          	sub	t6,s7,a3
    2060:	30440613          	addi	a2,s0,772
    2064:	02f12423          	sw	a5,40(sp)
    2068:	009f8f93          	addi	t6,t6,9
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    206c:	00080893          	mv	a7,a6
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2070:	30040393          	addi	t2,s0,768
    2074:	02c12223          	sw	a2,36(sp)
    uint32_t setup = 0, push = 0, wait = 0, rd = 0, hw = 0, polls = 0, act_w = 0;
    2078:	00000293          	li	t0,0
    207c:	00000f13          	li	t5,0
    2080:	00000313          	li	t1,0
    2084:	00000793          	li	a5,0
    2088:	02012623          	sw	zero,44(sp)
    uint32_t pushed_steps = 0;
    208c:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    2090:	00000e93          	li	t4,0
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    2094:	00001c37          	lui	s8,0x1
        for (uint32_t w = 0; w < full_words; ++w)
    2098:	00100b13          	li	s6,1
    209c:	03012823          	sw	a6,48(sp)
    20a0:	03912a23          	sw	s9,52(sp)
    20a4:	02d12c23          	sw	a3,56(sp)
        if (need_end > len_in) need_end = len_in;
    20a8:	000a0693          	mv	a3,s4
    20ac:	014ff463          	bgeu	t6,s4,20b4 <run_afib_layer.constprop.0+0x294>
    20b0:	000f8693          	mv	a3,t6
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    20b4:	b0002773          	csrr	a4,mcycle
        if (pushed_steps < need_end) {
    20b8:	02d5f463          	bgeu	a1,a3,20e0 <run_afib_layer.constprop.0+0x2c0>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    20bc:	02d486b3          	mul	a3,s1,a3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    20c0:	02b485b3          	mul	a1,s1,a1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    20c4:	00368c93          	addi	s9,a3,3
    20c8:	002cd513          	srli	a0,s9,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    20cc:	0025d593          	srli	a1,a1,0x2
            const uint32_t nw = need_words - start_word;
    20d0:	40b50633          	sub	a2,a0,a1
            if (nw > 0) {
    20d4:	2ab51463          	bne	a0,a1,237c <run_afib_layer.constprop.0+0x55c>
            pushed_steps = (need_words << 2) / c_in;
    20d8:	ffccf693          	andi	a3,s9,-4
    20dc:	0296d5b3          	divu	a1,a3,s1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    20e0:	b0002573          	csrr	a0,mcycle
    20e4:	b0002cf3          	csrr	s9,mcycle
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    20e8:	008e9693          	slli	a3,t4,0x8
    20ec:	0076e693          	ori	a3,a3,7
    20f0:	00d42023          	sw	a3,0(s0)
    20f4:	800c0613          	addi	a2,s8,-2048 # 800 <run_afib_layer.constprop.1+0x3f4>
    20f8:	0080006f          	j	2100 <run_afib_layer.constprop.0+0x2e0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    20fc:	22060a63          	beqz	a2,2330 <run_afib_layer.constprop.0+0x510>
        status = regs[REG_STATUS];
    2100:	00442683          	lw	a3,4(s0)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    2104:	fff60613          	addi	a2,a2,-1
    2108:	0016f693          	andi	a3,a3,1
    210c:	fe0688e3          	beqz	a3,20fc <run_afib_layer.constprop.0+0x2dc>
    2110:	40e78733          	sub	a4,a5,a4
        push += tp1 - tp0;
    2114:	00a707b3          	add	a5,a4,a0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2118:	b0002673          	csrr	a2,mcycle
    const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    211c:	41d98533          	sub	a0,s3,t4
        for (uint32_t w = 0; w < full_words; ++w)
    2120:	0f650e63          	beq	a0,s6,221c <run_afib_layer.constprop.0+0x3fc>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2124:	0003ae03          	lw	t3,0(t2)
    2128:	001ed713          	srli	a4,t4,0x1
    212c:	00271693          	slli	a3,a4,0x2
    2130:	00d806b3          	add	a3,a6,a3
    2134:	01c6a023          	sw	t3,0(a3)
    2138:	02412683          	lw	a3,36(sp)
    213c:	0006ae03          	lw	t3,0(a3)
    2140:	00170693          	addi	a3,a4,1
    2144:	00269693          	slli	a3,a3,0x2
    2148:	00d806b3          	add	a3,a6,a3
    214c:	01c6a023          	sw	t3,0(a3)
    2150:	02812683          	lw	a3,40(sp)
    2154:	0006ae03          	lw	t3,0(a3)
    2158:	00270693          	addi	a3,a4,2
    215c:	00269693          	slli	a3,a3,0x2
    2160:	00d806b3          	add	a3,a6,a3
    2164:	01c6a023          	sw	t3,0(a3)
    2168:	f00006b7          	lui	a3,0xf0000
    216c:	30c6ae03          	lw	t3,780(a3) # f000030c <__crt0_stack_top+0x6fff830c>
    2170:	00370693          	addi	a3,a4,3
    2174:	00269693          	slli	a3,a3,0x2
    2178:	00d806b3          	add	a3,a6,a3
    217c:	01c6a023          	sw	t3,0(a3)
    2180:	f00006b7          	lui	a3,0xf0000
    2184:	3106ae03          	lw	t3,784(a3) # f0000310 <__crt0_stack_top+0x6fff8310>
    2188:	00470693          	addi	a3,a4,4
    218c:	00269693          	slli	a3,a3,0x2
    2190:	00d806b3          	add	a3,a6,a3
    2194:	01c6a023          	sw	t3,0(a3)
    2198:	f00006b7          	lui	a3,0xf0000
    219c:	3146ae03          	lw	t3,788(a3) # f0000314 <__crt0_stack_top+0x6fff8314>
    21a0:	00570693          	addi	a3,a4,5
    21a4:	00269693          	slli	a3,a3,0x2
    21a8:	00d806b3          	add	a3,a6,a3
    21ac:	01c6a023          	sw	t3,0(a3)
    21b0:	f00006b7          	lui	a3,0xf0000
    21b4:	3186ae03          	lw	t3,792(a3) # f0000318 <__crt0_stack_top+0x6fff8318>
    21b8:	00670693          	addi	a3,a4,6
    21bc:	00269693          	slli	a3,a3,0x2
    21c0:	00d806b3          	add	a3,a6,a3
    21c4:	01c6a023          	sw	t3,0(a3)
    21c8:	f00006b7          	lui	a3,0xf0000
    21cc:	31c68693          	addi	a3,a3,796 # f000031c <__crt0_stack_top+0x6fff831c>
    21d0:	0006a683          	lw	a3,0(a3)
    21d4:	00770713          	addi	a4,a4,7
    21d8:	00271713          	slli	a4,a4,0x2
    21dc:	00e80733          	add	a4,a6,a4
    21e0:	00d72023          	sw	a3,0(a4)
        if (valid & 1U) {
    21e4:	03650c63          	beq	a0,s6,221c <run_afib_layer.constprop.0+0x3fc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    21e8:	b0002573          	csrr	a0,mcycle
            hw += regs[REG_CYCLES];
    21ec:	f00006b7          	lui	a3,0xf0000
    21f0:	0086a683          	lw	a3,8(a3) # f0000008 <__crt0_stack_top+0x6fff8008>
    21f4:	41930733          	sub	a4,t1,s9
    21f8:	40cf0f33          	sub	t5,t5,a2
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    21fc:	010e8e93          	addi	t4,t4,16 # 40000010 <__neorv32_ram_size+0x3fff8010>
            wait += ts1 - ts0;
    2200:	00c70333          	add	t1,a4,a2
            rd += ts2 - ts1;
    2204:	01e50f33          	add	t5,a0,t5
            hw += regs[REG_CYCLES];
    2208:	00d282b3          	add	t0,t0,a3
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    220c:	053ef863          	bgeu	t4,s3,225c <run_afib_layer.constprop.0+0x43c>
    2210:	017f8fb3          	add	t6,t6,s7
    2214:	02088893          	addi	a7,a7,32
    2218:	e91ff06f          	j	20a8 <run_afib_layer.constprop.0+0x288>
            const uint32_t last = regs[REG_RES + full_words];
    221c:	f0000737          	lui	a4,0xf0000
    2220:	30070713          	addi	a4,a4,768 # f0000300 <__crt0_stack_top+0x6fff8300>
    2224:	00072703          	lw	a4,0(a4)
    2228:	f00006b7          	lui	a3,0xf0000
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    222c:	00e88023          	sb	a4,0(a7)
            out_buf.bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    2230:	00875713          	srli	a4,a4,0x8
    2234:	00e880a3          	sb	a4,1(a7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2238:	b0002773          	csrr	a4,mcycle
            hw += regs[REG_CYCLES];
    223c:	0086a683          	lw	a3,8(a3) # f0000008 <__crt0_stack_top+0x6fff8008>
    2240:	41930333          	sub	t1,t1,s9
    2244:	40cf0f33          	sub	t5,t5,a2
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    2248:	010e8e93          	addi	t4,t4,16
            hw += regs[REG_CYCLES];
    224c:	00d282b3          	add	t0,t0,a3
            wait += ts1 - ts0;
    2250:	00660333          	add	t1,a2,t1
            rd += ts2 - ts1;
    2254:	01e70f33          	add	t5,a4,t5
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    2258:	fb3eece3          	bltu	t4,s3,2210 <run_afib_layer.constprop.0+0x3f0>
    setup = cycle() - t0;
    225c:	03412c83          	lw	s9,52(sp)
    const uint32_t h = fnv1a(out_buf.bytes, len_out * c_out);
    2260:	00199613          	slli	a2,s3,0x1
    setup = cycle() - t0;
    2264:	03012703          	lw	a4,48(sp)
    2268:	03812683          	lw	a3,56(sp)
    226c:	00c80833          	add	a6,a6,a2
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2270:	01000537          	lui	a0,0x1000
    uint32_t hash = UINT32_C(2166136261);
    2274:	811ca637          	lui	a2,0x811ca
    setup = cycle() - t0;
    2278:	41ac8cb3          	sub	s9,s9,s10
    uint32_t hash = UINT32_C(2166136261);
    227c:	dc560613          	addi	a2,a2,-571 # 811c9dc5 <__crt0_stack_top+0x11c1dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2280:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_ram_size+0xff8193>
    2284:	00074583          	lbu	a1,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    2288:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    228c:	00c5c633          	xor	a2,a1,a2
    2290:	02a60633          	mul	a2,a2,a0
    for (uint32_t i = 0; i < count; ++i)
    2294:	ff0718e3          	bne	a4,a6,2284 <run_afib_layer.constprop.0+0x464>
    neorv32_uart0_printf("LAYER_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2298:	02c12583          	lw	a1,44(sp)
    229c:	00fc8733          	add	a4,s9,a5
    22a0:	00670733          	add	a4,a4,t1
    22a4:	00bd8db3          	add	s11,s11,a1
    22a8:	01e70733          	add	a4,a4,t5
    22ac:	000045b7          	lui	a1,0x4
    22b0:	01b12c23          	sw	s11,24(sp)
    22b4:	00c12e23          	sw	a2,28(sp)
    22b8:	00f12423          	sw	a5,8(sp)
    22bc:	00e12023          	sw	a4,0(sp)
    22c0:	01912223          	sw	s9,4(sp)
    22c4:	00512a23          	sw	t0,20(sp)
    22c8:	01e12823          	sw	t5,16(sp)
    22cc:	00612623          	sw	t1,12(sp)
    22d0:	00068893          	mv	a7,a3
    22d4:	00048793          	mv	a5,s1
    22d8:	00098713          	mv	a4,s3
    22dc:	000a0693          	mv	a3,s4
    22e0:	00090613          	mv	a2,s2
    22e4:	eb058593          	addi	a1,a1,-336 # 3eb0 <__fini_array_end+0x1c>
    22e8:	00200813          	li	a6,2
    22ec:	fff50537          	lui	a0,0xfff50
    22f0:	2dd010ef          	jal	3dcc <neorv32_uart_printf>
}
    22f4:	09c12083          	lw	ra,156(sp)
    22f8:	09812403          	lw	s0,152(sp)
    22fc:	09412483          	lw	s1,148(sp)
    2300:	09012903          	lw	s2,144(sp)
    2304:	08c12983          	lw	s3,140(sp)
    2308:	08812a03          	lw	s4,136(sp)
    230c:	08412a83          	lw	s5,132(sp)
    2310:	08012b03          	lw	s6,128(sp)
    2314:	07c12b83          	lw	s7,124(sp)
    2318:	07812c03          	lw	s8,120(sp)
    231c:	07412c83          	lw	s9,116(sp)
    2320:	07012d03          	lw	s10,112(sp)
    2324:	06c12d83          	lw	s11,108(sp)
    2328:	0a010113          	addi	sp,sp,160
    232c:	00008067          	ret
    2330:	09812403          	lw	s0,152(sp)
    2334:	09c12083          	lw	ra,156(sp)
    2338:	09412483          	lw	s1,148(sp)
    233c:	08c12983          	lw	s3,140(sp)
    2340:	08812a03          	lw	s4,136(sp)
    2344:	08412a83          	lw	s5,132(sp)
    2348:	08012b03          	lw	s6,128(sp)
    234c:	07c12b83          	lw	s7,124(sp)
    2350:	07812c03          	lw	s8,120(sp)
    2354:	07412c83          	lw	s9,116(sp)
    2358:	07012d03          	lw	s10,112(sp)
    235c:	06c12d83          	lw	s11,108(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    2360:	00090613          	mv	a2,s2
}
    2364:	09012903          	lw	s2,144(sp)
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    2368:	000045b7          	lui	a1,0x4
    236c:	e9458593          	addi	a1,a1,-364 # 3e94 <__fini_array_end>
    2370:	fff50537          	lui	a0,0xfff50
}
    2374:	0a010113          	addi	sp,sp,160
        neorv32_uart0_printf("AFIB1D_ERROR,LAYER,%u\n", id);
    2378:	2550106f          	j	3dcc <neorv32_uart_printf>
                copy_words(regs + REG_PUSH, act_buf.words + start_word, nw);
    237c:	00259593          	slli	a1,a1,0x2
    2380:	f0001537          	lui	a0,0xf0001
    2384:	00ba85b3          	add	a1,s5,a1
    2388:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff8800>
    238c:	05112e23          	sw	a7,92(sp)
    2390:	05f12c23          	sw	t6,88(sp)
    2394:	04f12a23          	sw	a5,84(sp)
    2398:	05e12823          	sw	t5,80(sp)
    239c:	04512623          	sw	t0,76(sp)
    23a0:	05d12423          	sw	t4,72(sp)
    23a4:	04612223          	sw	t1,68(sp)
    23a8:	04e12023          	sw	a4,64(sp)
    23ac:	02c12e23          	sw	a2,60(sp)
    23b0:	e11fd0ef          	jal	1c0 <copy_words>
                act_w += nw;
    23b4:	02c12783          	lw	a5,44(sp)
    23b8:	03c12603          	lw	a2,60(sp)
    23bc:	80002737          	lui	a4,0x80002
    23c0:	f00003b7          	lui	t2,0xf0000
    23c4:	00c787b3          	add	a5,a5,a2
    23c8:	02f12623          	sw	a5,44(sp)
    23cc:	11070813          	addi	a6,a4,272 # 80002110 <out_buf>
    23d0:	05c12883          	lw	a7,92(sp)
    23d4:	05812f83          	lw	t6,88(sp)
    23d8:	05412783          	lw	a5,84(sp)
    23dc:	05012f03          	lw	t5,80(sp)
    23e0:	04c12283          	lw	t0,76(sp)
    23e4:	04812e83          	lw	t4,72(sp)
    23e8:	04412303          	lw	t1,68(sp)
    23ec:	04012703          	lw	a4,64(sp)
    23f0:	30038393          	addi	t2,t2,768 # f0000300 <__crt0_stack_top+0x6fff8300>
    23f4:	ce5ff06f          	j	20d8 <run_afib_layer.constprop.0+0x2b8>

000023f8 <main>:

int main(void) {
    23f8:	f4010113          	addi	sp,sp,-192
    23fc:	0a112e23          	sw	ra,188(sp)
    2400:	0a812c23          	sw	s0,184(sp)
    2404:	0a912a23          	sw	s1,180(sp)
    2408:	0b212823          	sw	s2,176(sp)
    240c:	0b312623          	sw	s3,172(sp)
    2410:	0b412423          	sw	s4,168(sp)
    2414:	0b512223          	sw	s5,164(sp)
    2418:	0b612023          	sw	s6,160(sp)
    241c:	09712e23          	sw	s7,156(sp)
    2420:	09812c23          	sw	s8,152(sp)
    2424:	09912a23          	sw	s9,148(sp)
    2428:	09a12823          	sw	s10,144(sp)
    242c:	09b12623          	sw	s11,140(sp)
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    2430:	45c010ef          	jal	388c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    2434:	000055b7          	lui	a1,0x5
    2438:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x64c>
    243c:	00000613          	li	a2,0
    2440:	fff50537          	lui	a0,0xfff50
    2444:	4fc010ef          	jal	3940 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2448:	00100793          	li	a5,1
    244c:	3207b073          	csrc	mcountinhibit,a5
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);

    static const uint32_t sweep_lens[] = {1, 2, 4, 8, 16, 32, 64, 128, 257, 513};
    for (uint32_t i = 0; i < sizeof(sweep_lens) / sizeof(sweep_lens[0]); ++i)
    2450:	000047b7          	lui	a5,0x4
    2454:	28c78293          	addi	t0,a5,652 # 428c <sweep_lens.0>
    2458:	80003eb7          	lui	t4,0x80003
    245c:	80001e37          	lui	t3,0x80001
    2460:	800008b7          	lui	a7,0x80000
    2464:	80000837          	lui	a6,0x80000
    neorv32_uart0_printf("SWEEP_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2468:	000047b7          	lui	a5,0x4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    246c:	001966b7          	lui	a3,0x196
    2470:	80002537          	lui	a0,0x80002
    2474:	800015b7          	lui	a1,0x80001
    2478:	80001637          	lui	a2,0x80001
    247c:	114e8e93          	addi	t4,t4,276 # 80003114 <act_buf>
    2480:	150e0e13          	addi	t3,t3,336 # 80001150 <w_buf+0x40>
    2484:	88018313          	addi	t1,gp,-1920 # 80000080 <q_bias>
    2488:	04088893          	addi	a7,a7,64 # 80000040 <q_mult>
    248c:	00080813          	mv	a6,a6
    2490:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18e60d>
    2494:	3c6efdb7          	lui	s11,0x3c6ef
    neorv32_uart0_printf("SWEEP_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2498:	ef878793          	addi	a5,a5,-264 # 3ef8 <__fini_array_end+0x64>
    249c:	05d12623          	sw	t4,76(sp)
    24a0:	03c12623          	sw	t3,44(sp)
    24a4:	02612823          	sw	t1,48(sp)
    24a8:	03112c23          	sw	a7,56(sp)
    24ac:	03012a23          	sw	a6,52(sp)
    24b0:	11050d13          	addi	s10,a0,272 # 80002110 <out_buf>
    24b4:	0d058b13          	addi	s6,a1,208 # 800010d0 <strip_buf>
    24b8:	10e60c93          	addi	s9,a2,270 # 8000110e <strip_buf+0x3e>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    24bc:	02d12423          	sw	a3,40(sp)
    24c0:	35fd8d93          	addi	s11,s11,863 # 3c6ef35f <__neorv32_ram_size+0x3c6e735f>
    neorv32_uart0_printf("SWEEP_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    24c4:	06f12223          	sw	a5,100(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    24c8:	f0000c37          	lui	s8,0xf0000
    24cc:	02512e23          	sw	t0,60(sp)
        run_sweep_point(regs, sweep_lens[i]);
    24d0:	03c12783          	lw	a5,60(sp)
    24d4:	0007ab83          	lw	s7,0(a5)
    fill_i8(act_buf.bytes, len_in * 2U, &state);
    24d8:	04c12783          	lw	a5,76(sp)
    24dc:	001b9413          	slli	s0,s7,0x1
    24e0:	00078713          	mv	a4,a5
    24e4:	00878633          	add	a2,a5,s0
    uint32_t state = UINT32_C(0x51000000) + len_in;
    24e8:	510007b7          	lui	a5,0x51000
    24ec:	00fb87b3          	add	a5,s7,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    24f0:	02812683          	lw	a3,40(sp)
    for (uint32_t i = 0; i < count; ++i)
    24f4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    24f8:	02d787b3          	mul	a5,a5,a3
    24fc:	01b787b3          	add	a5,a5,s11
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    2500:	0187d693          	srli	a3,a5,0x18
    2504:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    2508:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    250c:	fee612e3          	bne	a2,a4,24f0 <main+0xf8>
    2510:	80001737          	lui	a4,0x80001
    2514:	11070713          	addi	a4,a4,272 # 80001110 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2518:	02812683          	lw	a3,40(sp)
    for (uint32_t i = 0; i < count; ++i)
    251c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2520:	02d787b3          	mul	a5,a5,a3
    2524:	01b787b3          	add	a5,a5,s11
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    2528:	0187d693          	srli	a3,a5,0x18
    252c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    2530:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    2534:	02c12683          	lw	a3,44(sp)
    2538:	fee690e3          	bne	a3,a4,2518 <main+0x120>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    253c:	02812703          	lw	a4,40(sp)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    2540:	03012603          	lw	a2,48(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    2544:	400006b7          	lui	a3,0x40000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2548:	02e787b3          	mul	a5,a5,a4
    254c:	01b787b3          	add	a5,a5,s11
    2550:	02e78733          	mul	a4,a5,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    2554:	0147d793          	srli	a5,a5,0x14
    2558:	80078793          	addi	a5,a5,-2048 # 50fff800 <__neorv32_ram_size+0x50ff7800>
    255c:	00f62023          	sw	a5,0(a2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2560:	02812783          	lw	a5,40(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    2564:	03812603          	lw	a2,56(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2568:	01b70733          	add	a4,a4,s11
    256c:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    2570:	00271713          	slli	a4,a4,0x2
    2574:	00275713          	srli	a4,a4,0x2
    2578:	00d76733          	or	a4,a4,a3
    257c:	00e62023          	sw	a4,0(a2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2580:	02812703          	lw	a4,40(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    2584:	03412603          	lw	a2,52(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2588:	01b787b3          	add	a5,a5,s11
    258c:	02e78733          	mul	a4,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    2590:	0187d793          	srli	a5,a5,0x18
    2594:	0077f793          	andi	a5,a5,7
    2598:	00578793          	addi	a5,a5,5
    259c:	00f62023          	sw	a5,0(a2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    25a0:	02812783          	lw	a5,40(sp)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    25a4:	03012603          	lw	a2,48(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    25a8:	01b70733          	add	a4,a4,s11
    25ac:	02f707b3          	mul	a5,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    25b0:	01475713          	srli	a4,a4,0x14
    25b4:	80070713          	addi	a4,a4,-2048
    25b8:	00e62223          	sw	a4,4(a2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    25bc:	02812703          	lw	a4,40(sp)
    25c0:	01b787b3          	add	a5,a5,s11
    25c4:	02e78733          	mul	a4,a5,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    25c8:	00279793          	slli	a5,a5,0x2
    25cc:	0027d793          	srli	a5,a5,0x2
    25d0:	00d7e7b3          	or	a5,a5,a3
    25d4:	03812683          	lw	a3,56(sp)
    25d8:	00f6a223          	sw	a5,4(a3) # 40000004 <__neorv32_ram_size+0x3fff8004>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    25dc:	01b707b3          	add	a5,a4,s11
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    25e0:	0187d793          	srli	a5,a5,0x18
    25e4:	03412703          	lw	a4,52(sp)
    25e8:	0077f793          	andi	a5,a5,7
    25ec:	00578793          	addi	a5,a5,5
    25f0:	00f72223          	sw	a5,4(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    25f4:	b00027f3          	csrr	a5,mcycle
    conv1d_c(act_buf.bytes, w_buf.bytes, acc_buf, out_buf.bytes, len_in, 2U, 2U, 0);
    25f8:	000b8513          	mv	a0,s7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    25fc:	04f12223          	sw	a5,68(sp)
    conv1d_c(act_buf.bytes, w_buf.bytes, acc_buf, out_buf.bytes, len_in, 2U, 2U, 0);
    2600:	be5fd0ef          	jal	1e4 <conv1d_c.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2604:	b00027f3          	csrr	a5,mcycle
    uint32_t hash = UINT32_C(2166136261);
    2608:	811ca737          	lui	a4,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    260c:	010006b7          	lui	a3,0x1000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2610:	04f12423          	sw	a5,72(sp)
    for (uint32_t i = 0; i < count; ++i)
    2614:	008d0e33          	add	t3,s10,s0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2618:	000d0793          	mv	a5,s10
    uint32_t hash = UINT32_C(2166136261);
    261c:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11c1dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2620:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff8193>
    2624:	0007c483          	lbu	s1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    2628:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    262c:	00e4c4b3          	xor	s1,s1,a4
    2630:	02d48733          	mul	a4,s1,a3
    for (uint32_t i = 0; i < count; ++i)
    2634:	fefe18e3          	bne	t3,a5,2624 <main+0x22c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2638:	b00026f3          	csrr	a3,mcycle
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    263c:	03012783          	lw	a5,48(sp)
    2640:	03012603          	lw	a2,48(sp)
    2644:	0007a703          	lw	a4,0(a5)
    2648:	f00007b7          	lui	a5,0xf0000
    264c:	40e7a023          	sw	a4,1024(a5) # f0000400 <__crt0_stack_top+0x6fff8400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2650:	03812783          	lw	a5,56(sp)
    2654:	0007a703          	lw	a4,0(a5)
    2658:	f00007b7          	lui	a5,0xf0000
    265c:	44e7a023          	sw	a4,1088(a5) # f0000440 <__crt0_stack_top+0x6fff8440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2660:	03412783          	lw	a5,52(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    2664:	00462583          	lw	a1,4(a2)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2668:	0007a703          	lw	a4,0(a5)
    266c:	f00007b7          	lui	a5,0xf0000
    2670:	40e00733          	neg	a4,a4
    2674:	48e7a023          	sw	a4,1152(a5) # f0000480 <__crt0_stack_top+0x6fff8480>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2678:	03812703          	lw	a4,56(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    267c:	f00007b7          	lui	a5,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2680:	00472603          	lw	a2,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2684:	03412703          	lw	a4,52(sp)
    2688:	00472703          	lw	a4,4(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    268c:	40b7a223          	sw	a1,1028(a5) # f0000404 <__crt0_stack_top+0x6fff8404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2690:	f00007b7          	lui	a5,0xf0000
    2694:	44c7a223          	sw	a2,1092(a5) # f0000444 <__crt0_stack_top+0x6fff8444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2698:	40e00733          	neg	a4,a4
    269c:	f00007b7          	lui	a5,0xf0000
    26a0:	48e7a223          	sw	a4,1156(a5) # f0000484 <__crt0_stack_top+0x6fff8484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    26a4:	007f07b7          	lui	a5,0x7f0
    26a8:	4cfc2023          	sw	a5,1216(s8) # f00004c0 <__crt0_stack_top+0x6fff84c0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    26ac:	b0002473          	csrr	s0,mcycle
    return value;
    26b0:	800037b7          	lui	a5,0x80003
    tot += cycle() - t_cfg0;
    26b4:	40d40433          	sub	s0,s0,a3
        regs[REG_SHAPE] = 1U | (1U << 3) | ((KERNEL - 1U) << 8) | (strip_len << 12);
    26b8:	00020937          	lui	s2,0x20
    26bc:	04912023          	sw	s1,64(sp)
    26c0:	10678993          	addi	s3,a5,262 # 80003106 <out_buf+0xff6>
    26c4:	f0990913          	addi	s2,s2,-247 # 1ff09 <__neorv32_ram_size+0x17f09>
    26c8:	00040493          	mv	s1,s0
    26cc:	05c12823          	sw	t3,80(sp)
    26d0:	00000a93          	li	s5,0
    26d4:	05a12a23          	sw	s10,84(sp)
    26d8:	ff900a13          	li	s4,-7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    26dc:	b0002473          	csrr	s0,mcycle
        for (uint32_t s = 0; s < strip_len; ++s) {
    26e0:	000b0793          	mv	a5,s6
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    26e4:	00098693          	mv	a3,s3
    26e8:	000a0713          	mv	a4,s4
            if (idx >= 0 && idx < (int32_t)len_in) {
    26ec:	1b777863          	bgeu	a4,s7,289c <main+0x4a4>
                strip_buf.bytes[2U * s]     = act_buf.bytes[2U * (uint32_t)idx];
    26f0:	0006c583          	lbu	a1,0(a3)
                strip_buf.bytes[2U * s + 1U] = act_buf.bytes[2U * (uint32_t)idx + 1U];
    26f4:	0016c603          	lbu	a2,1(a3)
        for (uint32_t s = 0; s < strip_len; ++s) {
    26f8:	00278793          	addi	a5,a5,2
                strip_buf.bytes[2U * s]     = act_buf.bytes[2U * (uint32_t)idx];
    26fc:	feb78f23          	sb	a1,-2(a5)
                strip_buf.bytes[2U * s + 1U] = act_buf.bytes[2U * (uint32_t)idx + 1U];
    2700:	fec78fa3          	sb	a2,-1(a5)
        for (uint32_t s = 0; s < strip_len; ++s) {
    2704:	00170713          	addi	a4,a4,1
    2708:	00268693          	addi	a3,a3,2
    270c:	fefc90e3          	bne	s9,a5,26ec <main+0x2f4>
        copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    2710:	800017b7          	lui	a5,0x80001
    2714:	11078593          	addi	a1,a5,272 # 80001110 <w_buf>
        regs[REG_SHAPE] = 1U | (1U << 3) | ((KERNEL - 1U) << 8) | (strip_len << 12);
    2718:	012c2623          	sw	s2,12(s8)
        copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    271c:	01000613          	li	a2,16
    2720:	f0001537          	lui	a0,0xf0001
        strip_buf.bytes[62] = 0;
    2724:	020b1f23          	sh	zero,62(s6)
        copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    2728:	a99fd0ef          	jal	1c0 <copy_words>
        copy_words(regs + REG_PUSH, strip_buf.words, 16U);
    272c:	f0001537          	lui	a0,0xf0001
    2730:	000b0593          	mv	a1,s6
    2734:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff8800>
    2738:	01000613          	li	a2,16
    273c:	a85fd0ef          	jal	1c0 <copy_words>
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (7U << 8);
    2740:	00001737          	lui	a4,0x1
    2744:	70700793          	li	a5,1799
    2748:	00fc2023          	sw	a5,0(s8)
    274c:	80070713          	addi	a4,a4,-2048 # 800 <run_afib_layer.constprop.1+0x3f4>
    2750:	0080006f          	j	2758 <main+0x360>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    2754:	78070063          	beqz	a4,2ed4 <main+0xadc>
        status = regs[REG_STATUS];
    2758:	004c2783          	lw	a5,4(s8)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    275c:	fff70713          	addi	a4,a4,-1
    2760:	0017f793          	andi	a5,a5,1
    2764:	fe0788e3          	beqz	a5,2754 <main+0x35c>
    const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    2768:	415b86b3          	sub	a3,s7,s5
    276c:	01000793          	li	a5,16
        act_w += 16U;
    2770:	010a8713          	addi	a4,s5,16
    const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    2774:	14d7f263          	bgeu	a5,a3,28b8 <main+0x4c0>
    2778:	00078693          	mv	a3,a5
    277c:	00800793          	li	a5,8
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2780:	f0000637          	lui	a2,0xf0000
    2784:	30062503          	lw	a0,768(a2) # f0000300 <__crt0_stack_top+0x6fff8300>
    2788:	001ad613          	srli	a2,s5,0x1
    278c:	00261593          	slli	a1,a2,0x2
    2790:	00bd05b3          	add	a1,s10,a1
    2794:	00a5a023          	sw	a0,0(a1)
        for (uint32_t w = 0; w < full_words; ++w)
    2798:	00100593          	li	a1,1
    279c:	66b78463          	beq	a5,a1,2e04 <main+0xa0c>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    27a0:	f00005b7          	lui	a1,0xf0000
    27a4:	3045a503          	lw	a0,772(a1) # f0000304 <__crt0_stack_top+0x6fff8304>
    27a8:	00160593          	addi	a1,a2,1
    27ac:	00259593          	slli	a1,a1,0x2
    27b0:	00bd05b3          	add	a1,s10,a1
    27b4:	00a5a023          	sw	a0,0(a1)
        for (uint32_t w = 0; w < full_words; ++w)
    27b8:	00200593          	li	a1,2
    27bc:	64b78463          	beq	a5,a1,2e04 <main+0xa0c>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    27c0:	f00005b7          	lui	a1,0xf0000
    27c4:	3085a503          	lw	a0,776(a1) # f0000308 <__crt0_stack_top+0x6fff8308>
    27c8:	00260593          	addi	a1,a2,2
    27cc:	00259593          	slli	a1,a1,0x2
    27d0:	00bd05b3          	add	a1,s10,a1
    27d4:	00a5a023          	sw	a0,0(a1)
        for (uint32_t w = 0; w < full_words; ++w)
    27d8:	00300593          	li	a1,3
    27dc:	62b78463          	beq	a5,a1,2e04 <main+0xa0c>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    27e0:	f00005b7          	lui	a1,0xf0000
    27e4:	30c5a503          	lw	a0,780(a1) # f000030c <__crt0_stack_top+0x6fff830c>
    27e8:	00360593          	addi	a1,a2,3
    27ec:	00259593          	slli	a1,a1,0x2
    27f0:	00bd05b3          	add	a1,s10,a1
    27f4:	00a5a023          	sw	a0,0(a1)
        for (uint32_t w = 0; w < full_words; ++w)
    27f8:	00400593          	li	a1,4
    27fc:	60b78463          	beq	a5,a1,2e04 <main+0xa0c>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2800:	f00005b7          	lui	a1,0xf0000
    2804:	3105a503          	lw	a0,784(a1) # f0000310 <__crt0_stack_top+0x6fff8310>
    2808:	00460593          	addi	a1,a2,4
    280c:	00259593          	slli	a1,a1,0x2
    2810:	00bd05b3          	add	a1,s10,a1
    2814:	00a5a023          	sw	a0,0(a1)
        for (uint32_t w = 0; w < full_words; ++w)
    2818:	00500593          	li	a1,5
    281c:	5eb78463          	beq	a5,a1,2e04 <main+0xa0c>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2820:	f00005b7          	lui	a1,0xf0000
    2824:	3145a503          	lw	a0,788(a1) # f0000314 <__crt0_stack_top+0x6fff8314>
    2828:	00560593          	addi	a1,a2,5
    282c:	00259593          	slli	a1,a1,0x2
    2830:	00bd05b3          	add	a1,s10,a1
    2834:	00a5a023          	sw	a0,0(a1)
        for (uint32_t w = 0; w < full_words; ++w)
    2838:	00600593          	li	a1,6
    283c:	5cb78463          	beq	a5,a1,2e04 <main+0xa0c>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2840:	f00005b7          	lui	a1,0xf0000
    2844:	3185a503          	lw	a0,792(a1) # f0000318 <__crt0_stack_top+0x6fff8318>
    2848:	00660593          	addi	a1,a2,6
    284c:	00259593          	slli	a1,a1,0x2
    2850:	00bd05b3          	add	a1,s10,a1
    2854:	00a5a023          	sw	a0,0(a1)
        for (uint32_t w = 0; w < full_words; ++w)
    2858:	00800593          	li	a1,8
    285c:	5ab79463          	bne	a5,a1,2e04 <main+0xa0c>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2860:	f00006b7          	lui	a3,0xf0000
    2864:	31c68693          	addi	a3,a3,796 # f000031c <__crt0_stack_top+0x6fff831c>
    2868:	0006a683          	lw	a3,0(a3)
    286c:	00760793          	addi	a5,a2,7
    2870:	00279793          	slli	a5,a5,0x2
    2874:	00fd07b3          	add	a5,s10,a5
    2878:	00d7a023          	sw	a3,0(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    287c:	b00027f3          	csrr	a5,mcycle
    return value;
    2880:	40848433          	sub	s0,s1,s0
        tot += cycle() - t0;
    2884:	00f404b3          	add	s1,s0,a5
    for (uint32_t out_pos = 0; out_pos < len_in; out_pos += LANES) {
    2888:	010a0a13          	addi	s4,s4,16
    288c:	02098993          	addi	s3,s3,32
    2890:	07777e63          	bgeu	a4,s7,290c <main+0x514>
    2894:	00070a93          	mv	s5,a4
    2898:	e45ff06f          	j	26dc <main+0x2e4>
                strip_buf.bytes[2U * s] = 0;
    289c:	00078023          	sb	zero,0(a5)
                strip_buf.bytes[2U * s + 1U] = act_buf.bytes[2U * (uint32_t)idx + 1U];
    28a0:	000780a3          	sb	zero,1(a5)
        for (uint32_t s = 0; s < strip_len; ++s) {
    28a4:	00278793          	addi	a5,a5,2
    28a8:	e6fc84e3          	beq	s9,a5,2710 <main+0x318>
    28ac:	00268693          	addi	a3,a3,2
    28b0:	00170713          	addi	a4,a4,1
    28b4:	e39ff06f          	j	26ec <main+0x2f4>
        const uint32_t full_words = valid >> 1;
    28b8:	0016d793          	srli	a5,a3,0x1
        for (uint32_t w = 0; w < full_words; ++w)
    28bc:	ec0792e3          	bnez	a5,2780 <main+0x388>
            const uint32_t last = regs[REG_RES + full_words];
    28c0:	0c078793          	addi	a5,a5,192
    28c4:	00279793          	slli	a5,a5,0x2
    28c8:	018787b3          	add	a5,a5,s8
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    28cc:	015686b3          	add	a3,a3,s5
            const uint32_t last = regs[REG_RES + full_words];
    28d0:	0007a603          	lw	a2,0(a5)
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    28d4:	fff68793          	addi	a5,a3,-1
    28d8:	00179793          	slli	a5,a5,0x1
    28dc:	00fd07b3          	add	a5,s10,a5
            out_buf.bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    28e0:	00169693          	slli	a3,a3,0x1
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    28e4:	00c78023          	sb	a2,0(a5)
            out_buf.bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    28e8:	00865613          	srli	a2,a2,0x8
    28ec:	00dd07b3          	add	a5,s10,a3
    28f0:	fec78fa3          	sb	a2,-1(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    28f4:	b00027f3          	csrr	a5,mcycle
    return value;
    28f8:	40848433          	sub	s0,s1,s0
        tot += cycle() - t0;
    28fc:	00f404b3          	add	s1,s0,a5
    for (uint32_t out_pos = 0; out_pos < len_in; out_pos += LANES) {
    2900:	010a0a13          	addi	s4,s4,16
    2904:	02098993          	addi	s3,s3,32
    2908:	f97766e3          	bltu	a4,s7,2894 <main+0x49c>
    290c:	00048413          	mv	s0,s1
    2910:	05012e03          	lw	t3,80(sp)
    2914:	04012483          	lw	s1,64(sp)
    2918:	05412e83          	lw	t4,84(sp)
    291c:	811ca6b7          	lui	a3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2920:	01000637          	lui	a2,0x1000
    for (uint32_t out_pos = 0; out_pos < len_in; out_pos += LANES) {
    2924:	dc568693          	addi	a3,a3,-571 # 811c9dc5 <__crt0_stack_top+0x11c1dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2928:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff8193>
    for (uint32_t out_pos = 0; out_pos < len_in; out_pos += LANES) {
    292c:	000d0793          	mv	a5,s10
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2930:	0007c903          	lbu	s2,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    2934:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2938:	00d94933          	xor	s2,s2,a3
    293c:	02c906b3          	mul	a3,s2,a2
    for (uint32_t i = 0; i < count; ++i)
    2940:	ffc798e3          	bne	a5,t3,2930 <main+0x538>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2944:	04e12c23          	sw	a4,88(sp)
    2948:	07c12023          	sw	t3,96(sp)
    294c:	05d12e23          	sw	t4,92(sp)
    2950:	b00027f3          	csrr	a5,mcycle
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    2954:	000016b7          	lui	a3,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2958:	04f12a23          	sw	a5,84(sp)
                      ((KERNEL - 1U) << 8) | (len_in << 12);
    295c:	f0968693          	addi	a3,a3,-247 # f09 <run_afib_layer.constprop.1+0xafd>
    2960:	00cb9793          	slli	a5,s7,0xc
    2964:	00d7e7b3          	or	a5,a5,a3
    regs[REG_SHAPE] = cin_l2 | (cout_l2 << 3) | ((stride == 2U) << 6) |
    2968:	00fc2623          	sw	a5,12(s8)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    296c:	03012783          	lw	a5,48(sp)
    2970:	03012703          	lw	a4,48(sp)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    2974:	f0001537          	lui	a0,0xf0001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    2978:	0007a683          	lw	a3,0(a5)
    297c:	f00007b7          	lui	a5,0xf0000
    2980:	40d7a023          	sw	a3,1024(a5) # f0000400 <__crt0_stack_top+0x6fff8400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    2984:	03812783          	lw	a5,56(sp)
    2988:	0007a683          	lw	a3,0(a5)
    298c:	f00007b7          	lui	a5,0xf0000
    2990:	44d7a023          	sw	a3,1088(a5) # f0000440 <__crt0_stack_top+0x6fff8440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    2994:	03412783          	lw	a5,52(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    2998:	00472583          	lw	a1,4(a4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    299c:	03812703          	lw	a4,56(sp)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    29a0:	0007a683          	lw	a3,0(a5)
    29a4:	f00007b7          	lui	a5,0xf0000
    29a8:	40d006b3          	neg	a3,a3
    29ac:	48d7a023          	sw	a3,1152(a5) # f0000480 <__crt0_stack_top+0x6fff8480>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    29b0:	00472603          	lw	a2,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    29b4:	03412703          	lw	a4,52(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    29b8:	f00007b7          	lui	a5,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    29bc:	00472683          	lw	a3,4(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    29c0:	40b7a223          	sw	a1,1028(a5) # f0000404 <__crt0_stack_top+0x6fff8404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    29c4:	f00007b7          	lui	a5,0xf0000
    29c8:	44c7a223          	sw	a2,1092(a5) # f0000444 <__crt0_stack_top+0x6fff8444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    29cc:	40d006b3          	neg	a3,a3
    29d0:	f00007b7          	lui	a5,0xf0000
    29d4:	48d7a223          	sw	a3,1156(a5) # f0000484 <__crt0_stack_top+0x6fff8484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    29d8:	007f07b7          	lui	a5,0x7f0
    29dc:	4cfc2023          	sw	a5,1216(s8)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    29e0:	800017b7          	lui	a5,0x80001
    29e4:	11078593          	addi	a1,a5,272 # 80001110 <w_buf>
    29e8:	01000613          	li	a2,16
    29ec:	fd4fd0ef          	jal	1c0 <copy_words>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    29f0:	b0002873          	csrr	a6,mcycle
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    29f4:	f0000737          	lui	a4,0xf0000
    29f8:	f00007b7          	lui	a5,0xf0000
        for (uint32_t w = 0; w < full_words; ++w)
    29fc:	06012e03          	lw	t3,96(sp)
    2a00:	05c12e83          	lw	t4,92(sp)
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2a04:	30478793          	addi	a5,a5,772 # f0000304 <__crt0_stack_top+0x6fff8304>
    2a08:	30070713          	addi	a4,a4,768 # f0000300 <__crt0_stack_top+0x6fff8300>
    2a0c:	04f12823          	sw	a5,80(sp)
    2a10:	04e12023          	sw	a4,64(sp)
    uint32_t setup = 0, push = 0, wait = 0, rd = 0, hw = 0, polls = 0, act_w = 0;
    2a14:	00000793          	li	a5,0
    2a18:	00000a93          	li	s5,0
    2a1c:	00000a13          	li	s4,0
    2a20:	00000313          	li	t1,0
    uint32_t pushed_steps = 0;
    2a24:	00000693          	li	a3,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    2a28:	00000993          	li	s3,0
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    2a2c:	00001f37          	lui	t5,0x1
    const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    2a30:	01000893          	li	a7,16
        uint32_t need_end = tail * stride - PAD_LEFT + KERNEL;
    2a34:	01898713          	addi	a4,s3,24
        if (need_end > len_in) need_end = len_in;
    2a38:	00ebf463          	bgeu	s7,a4,2a40 <main+0x648>
    2a3c:	000b8713          	mv	a4,s7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2a40:	b00022f3          	csrr	t0,mcycle
        if (pushed_steps < need_end) {
    2a44:	02e6f863          	bgeu	a3,a4,2a74 <main+0x67c>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    2a48:	00171713          	slli	a4,a4,0x1
    2a4c:	00370713          	addi	a4,a4,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    2a50:	0016d513          	srli	a0,a3,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    2a54:	00275f93          	srli	t6,a4,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    2a58:	00169693          	slli	a3,a3,0x1
            const uint32_t nw = need_words - start_word;
    2a5c:	40af8633          	sub	a2,t6,a0
            if (nw > 0) {
    2a60:	40af9863          	bne	t6,a0,2e70 <main+0xa78>
            pushed_steps = (need_words << 2) / c_in;
    2a64:	800006b7          	lui	a3,0x80000
    2a68:	00175713          	srli	a4,a4,0x1
    2a6c:	ffe68693          	addi	a3,a3,-2 # 7ffffffe <__neorv32_ram_size+0x7fff7ffe>
    2a70:	00d776b3          	and	a3,a4,a3
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2a74:	b00025f3          	csrr	a1,mcycle
    2a78:	b0002ff3          	csrr	t6,mcycle
            regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (og << 4) | (out_pos << 8);
    2a7c:	00899713          	slli	a4,s3,0x8
    2a80:	00776713          	ori	a4,a4,7
    2a84:	00ec2023          	sw	a4,0(s8)
    2a88:	800f0613          	addi	a2,t5,-2048 # 800 <run_afib_layer.constprop.1+0x3f4>
    2a8c:	0080006f          	j	2a94 <main+0x69c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    2a90:	3c060663          	beqz	a2,2e5c <main+0xa64>
        status = regs[REG_STATUS];
    2a94:	004c2703          	lw	a4,4(s8)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    2a98:	fff60613          	addi	a2,a2,-1
    2a9c:	00177713          	andi	a4,a4,1
    2aa0:	fe0708e3          	beqz	a4,2a90 <main+0x698>
    2aa4:	405a02b3          	sub	t0,s4,t0
        push += tp1 - tp0;
    2aa8:	00b28a33          	add	s4,t0,a1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2aac:	b00022f3          	csrr	t0,mcycle
    const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    2ab0:	413b8633          	sub	a2,s7,s3
    2ab4:	34c8fe63          	bgeu	a7,a2,2e10 <main+0xa18>
    2ab8:	01000613          	li	a2,16
    2abc:	00800713          	li	a4,8
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2ac0:	04012503          	lw	a0,64(sp)
    2ac4:	0019d593          	srli	a1,s3,0x1
    2ac8:	00052383          	lw	t2,0(a0) # f0001000 <__crt0_stack_top+0x6fff9000>
    2acc:	00259513          	slli	a0,a1,0x2
    2ad0:	00ad0533          	add	a0,s10,a0
    2ad4:	00752023          	sw	t2,0(a0)
        for (uint32_t w = 0; w < full_words; ++w)
    2ad8:	00100513          	li	a0,1
    2adc:	36a70a63          	beq	a4,a0,2e50 <main+0xa58>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2ae0:	05012383          	lw	t2,80(sp)
    2ae4:	00a58533          	add	a0,a1,a0
    2ae8:	00251513          	slli	a0,a0,0x2
    2aec:	0003a383          	lw	t2,0(t2)
    2af0:	00ad0533          	add	a0,s10,a0
    2af4:	00752023          	sw	t2,0(a0)
        for (uint32_t w = 0; w < full_words; ++w)
    2af8:	00200513          	li	a0,2
    2afc:	34a70a63          	beq	a4,a0,2e50 <main+0xa58>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2b00:	f0000537          	lui	a0,0xf0000
    2b04:	30852383          	lw	t2,776(a0) # f0000308 <__crt0_stack_top+0x6fff8308>
    2b08:	00258513          	addi	a0,a1,2
    2b0c:	00251513          	slli	a0,a0,0x2
    2b10:	00ad0533          	add	a0,s10,a0
    2b14:	00752023          	sw	t2,0(a0)
        for (uint32_t w = 0; w < full_words; ++w)
    2b18:	00300513          	li	a0,3
    2b1c:	32a70a63          	beq	a4,a0,2e50 <main+0xa58>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2b20:	f0000537          	lui	a0,0xf0000
    2b24:	30c52383          	lw	t2,780(a0) # f000030c <__crt0_stack_top+0x6fff830c>
    2b28:	00358513          	addi	a0,a1,3
    2b2c:	00251513          	slli	a0,a0,0x2
    2b30:	00ad0533          	add	a0,s10,a0
    2b34:	00752023          	sw	t2,0(a0)
        for (uint32_t w = 0; w < full_words; ++w)
    2b38:	00400513          	li	a0,4
    2b3c:	30a70a63          	beq	a4,a0,2e50 <main+0xa58>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2b40:	f0000537          	lui	a0,0xf0000
    2b44:	31052383          	lw	t2,784(a0) # f0000310 <__crt0_stack_top+0x6fff8310>
    2b48:	00458513          	addi	a0,a1,4
    2b4c:	00251513          	slli	a0,a0,0x2
    2b50:	00ad0533          	add	a0,s10,a0
    2b54:	00752023          	sw	t2,0(a0)
        for (uint32_t w = 0; w < full_words; ++w)
    2b58:	00500513          	li	a0,5
    2b5c:	2ea70a63          	beq	a4,a0,2e50 <main+0xa58>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2b60:	f0000537          	lui	a0,0xf0000
    2b64:	31452383          	lw	t2,788(a0) # f0000314 <__crt0_stack_top+0x6fff8314>
    2b68:	00558513          	addi	a0,a1,5
    2b6c:	00251513          	slli	a0,a0,0x2
    2b70:	00ad0533          	add	a0,s10,a0
    2b74:	00752023          	sw	t2,0(a0)
        for (uint32_t w = 0; w < full_words; ++w)
    2b78:	00600513          	li	a0,6
    2b7c:	2ca70a63          	beq	a4,a0,2e50 <main+0xa58>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2b80:	f0000537          	lui	a0,0xf0000
    2b84:	31852383          	lw	t2,792(a0) # f0000318 <__crt0_stack_top+0x6fff8318>
    2b88:	00658513          	addi	a0,a1,6
    2b8c:	00251513          	slli	a0,a0,0x2
    2b90:	00ad0533          	add	a0,s10,a0
    2b94:	00752023          	sw	t2,0(a0)
        for (uint32_t w = 0; w < full_words; ++w)
    2b98:	00800513          	li	a0,8
    2b9c:	2aa71a63          	bne	a4,a0,2e50 <main+0xa58>
            out_buf.words[(out_pos >> 1) + w] = regs[REG_RES + w];
    2ba0:	f0000637          	lui	a2,0xf0000
    2ba4:	31c60613          	addi	a2,a2,796 # f000031c <__crt0_stack_top+0x6fff831c>
    2ba8:	00062603          	lw	a2,0(a2)
    2bac:	00758713          	addi	a4,a1,7
    2bb0:	00271713          	slli	a4,a4,0x2
    2bb4:	00ed0733          	add	a4,s10,a4
    2bb8:	00c72023          	sw	a2,0(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2bbc:	b0002773          	csrr	a4,mcycle
            hw += regs[REG_CYCLES];
    2bc0:	008c2603          	lw	a2,8(s8)
    2bc4:	41fa8fb3          	sub	t6,s5,t6
    2bc8:	405787b3          	sub	a5,a5,t0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    2bcc:	01098993          	addi	s3,s3,16
            wait += ts1 - ts0;
    2bd0:	005f8ab3          	add	s5,t6,t0
            rd += ts2 - ts1;
    2bd4:	00e787b3          	add	a5,a5,a4
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    2bd8:	e579eee3          	bltu	s3,s7,2a34 <main+0x63c>
    setup = cycle() - t0;
    2bdc:	05412683          	lw	a3,84(sp)
    const uint32_t c_cyc = cycle() - tc0;
    2be0:	04412603          	lw	a2,68(sp)
    setup = cycle() - t0;
    2be4:	05812703          	lw	a4,88(sp)
    2be8:	40d80833          	sub	a6,a6,a3
    const uint32_t c_cyc = cycle() - tc0;
    2bec:	04812683          	lw	a3,72(sp)
    uint32_t hash = UINT32_C(2166136261);
    2bf0:	811ca537          	lui	a0,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2bf4:	010005b7          	lui	a1,0x1000
    const uint32_t c_cyc = cycle() - tc0;
    2bf8:	40c686b3          	sub	a3,a3,a2
    uint32_t hash = UINT32_C(2166136261);
    2bfc:	dc550513          	addi	a0,a0,-571 # 811c9dc5 <__crt0_stack_top+0x11c1dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2c00:	19358593          	addi	a1,a1,403 # 1000193 <__neorv32_ram_size+0xff8193>
    2c04:	000ec603          	lbu	a2,0(t4)
    for (uint32_t i = 0; i < count; ++i)
    2c08:	001e8e93          	addi	t4,t4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2c0c:	00a64633          	xor	a2,a2,a0
    2c10:	02b60533          	mul	a0,a2,a1
    for (uint32_t i = 0; i < count; ++i)
    2c14:	ffde18e3          	bne	t3,t4,2c04 <main+0x80c>
    neorv32_uart0_printf("SWEEP_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2c18:	412485b3          	sub	a1,s1,s2
    2c1c:	40c48633          	sub	a2,s1,a2
    2c20:	00b035b3          	snez	a1,a1
    const uint32_t sl_cyc = sc + pc + wc + rc;
    2c24:	014808b3          	add	a7,a6,s4
    neorv32_uart0_printf("SWEEP_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2c28:	00c03633          	snez	a2,a2
    2c2c:	00c58633          	add	a2,a1,a2
    const uint32_t sl_cyc = sc + pc + wc + rc;
    2c30:	015885b3          	add	a1,a7,s5
    neorv32_uart0_printf("SWEEP_1D,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2c34:	00f12223          	sw	a5,4(sp)
    2c38:	00f587b3          	add	a5,a1,a5
    2c3c:	06412583          	lw	a1,100(sp)
    2c40:	00171713          	slli	a4,a4,0x1
    2c44:	01000893          	li	a7,16
    2c48:	00c12a23          	sw	a2,20(sp)
    2c4c:	00e12823          	sw	a4,16(sp)
    2c50:	00a12c23          	sw	a0,24(sp)
    2c54:	01112623          	sw	a7,12(sp)
    2c58:	00612423          	sw	t1,8(sp)
    2c5c:	01512023          	sw	s5,0(sp)
    2c60:	00040713          	mv	a4,s0
    2c64:	000b8613          	mv	a2,s7
    2c68:	000a0893          	mv	a7,s4
    2c6c:	fff50537          	lui	a0,0xfff50
    2c70:	15c010ef          	jal	3dcc <neorv32_uart_printf>
    for (uint32_t i = 0; i < sizeof(sweep_lens) / sizeof(sweep_lens[0]); ++i)
    2c74:	03c12783          	lw	a5,60(sp)
    2c78:	00478793          	addi	a5,a5,4
    2c7c:	02f12e23          	sw	a5,60(sp)
    2c80:	03c12703          	lw	a4,60(sp)
    2c84:	000047b7          	lui	a5,0x4
    2c88:	2b478793          	addi	a5,a5,692 # 42b4 <sweep_lens.0+0x28>
    2c8c:	84e792e3          	bne	a5,a4,24d0 <main+0xd8>

    // All 13 unique Conv1D layers of CNN1 & CNN4 (using identical seeds to afib_profile/reference.py)
    run_afib_layer(regs, 0,  2049, 1,  2,  1, 0);
    2c90:	00100693          	li	a3,1
    2c94:	000015b7          	lui	a1,0x1
    2c98:	00068613          	mv	a2,a3
    2c9c:	80158593          	addi	a1,a1,-2047 # 801 <run_afib_layer.constprop.1+0x3f5>
    2ca0:	00000713          	li	a4,0
    2ca4:	00000513          	li	a0,0
    2ca8:	978ff0ef          	jal	1e20 <run_afib_layer.constprop.0>
    run_afib_layer(regs, 1,  2049, 2,  2,  1, 0);
    2cac:	00100693          	li	a3,1
    2cb0:	000015b7          	lui	a1,0x1
    2cb4:	00068513          	mv	a0,a3
    2cb8:	80158593          	addi	a1,a1,-2047 # 801 <run_afib_layer.constprop.1+0x3f5>
    2cbc:	00000713          	li	a4,0
    2cc0:	00200613          	li	a2,2
    2cc4:	95cff0ef          	jal	1e20 <run_afib_layer.constprop.0>
    run_afib_layer(regs, 2,  2049, 2,  2,  2, -128);
    2cc8:	00200693          	li	a3,2
    2ccc:	000015b7          	lui	a1,0x1
    2cd0:	00068613          	mv	a2,a3
    2cd4:	00068513          	mv	a0,a3
    2cd8:	80158593          	addi	a1,a1,-2047 # 801 <run_afib_layer.constprop.1+0x3f5>
    2cdc:	f8000713          	li	a4,-128
    2ce0:	940ff0ef          	jal	1e20 <run_afib_layer.constprop.0>
    run_afib_layer(regs, 3,  1025, 2,  2,  1, 0);
    2ce4:	00000713          	li	a4,0
    2ce8:	00100693          	li	a3,1
    2cec:	00200613          	li	a2,2
    2cf0:	40100593          	li	a1,1025
    2cf4:	00300513          	li	a0,3
    2cf8:	928ff0ef          	jal	1e20 <run_afib_layer.constprop.0>
    run_afib_layer(regs, 4,  513,  2,  2,  1, 0);
    2cfc:	00000713          	li	a4,0
    2d00:	00100693          	li	a3,1
    2d04:	00200613          	li	a2,2
    2d08:	20100593          	li	a1,513
    2d0c:	00400513          	li	a0,4
    2d10:	910ff0ef          	jal	1e20 <run_afib_layer.constprop.0>
    run_afib_layer(regs, 5,  513,  2,  4,  1, 0);
    2d14:	00000693          	li	a3,0
    2d18:	00200613          	li	a2,2
    2d1c:	20100593          	li	a1,513
    2d20:	00500513          	li	a0,5
    2d24:	a41fe0ef          	jal	1764 <run_afib_layer.constprop.2>
    run_afib_layer(regs, 6,  513,  4,  4,  1, -128);
    2d28:	f8000693          	li	a3,-128
    2d2c:	00400613          	li	a2,4
    2d30:	20100593          	li	a1,513
    2d34:	00600513          	li	a0,6
    2d38:	a2dfe0ef          	jal	1764 <run_afib_layer.constprop.2>
    run_afib_layer(regs, 7,  257,  4,  4,  1, 0);
    2d3c:	00000693          	li	a3,0
    2d40:	00400613          	li	a2,4
    2d44:	10100593          	li	a1,257
    2d48:	00700513          	li	a0,7
    2d4c:	a19fe0ef          	jal	1764 <run_afib_layer.constprop.2>
    run_afib_layer(regs, 8,  257,  4,  8,  1, 0);
    2d50:	00000693          	li	a3,0
    2d54:	00400613          	li	a2,4
    2d58:	10100593          	li	a1,257
    2d5c:	00800513          	li	a0,8
    2d60:	9b4fe0ef          	jal	f14 <run_afib_layer.constprop.3>
    run_afib_layer(regs, 9,  257,  8,  8,  1, -128);
    2d64:	f8000693          	li	a3,-128
    2d68:	00800613          	li	a2,8
    2d6c:	10100593          	li	a1,257
    2d70:	00900513          	li	a0,9
    2d74:	9a0fe0ef          	jal	f14 <run_afib_layer.constprop.3>
    run_afib_layer(regs, 10, 129,  8,  8,  1, 0);
    2d78:	00000693          	li	a3,0
    2d7c:	00800613          	li	a2,8
    2d80:	08100593          	li	a1,129
    2d84:	00a00513          	li	a0,10
    2d88:	98cfe0ef          	jal	f14 <run_afib_layer.constprop.3>
    run_afib_layer(regs, 11, 129,  8,  16, 1, 0);
    2d8c:	00000613          	li	a2,0
    2d90:	00800593          	li	a1,8
    2d94:	00b00513          	li	a0,11
    2d98:	e74fd0ef          	jal	40c <run_afib_layer.constprop.1>
    run_afib_layer(regs, 12, 129,  16, 16, 1, -128);
    2d9c:	f8000613          	li	a2,-128
    2da0:	01000593          	li	a1,16
    2da4:	00c00513          	li	a0,12
    2da8:	e64fd0ef          	jal	40c <run_afib_layer.constprop.1>

    neorv32_uart0_puts("AFIB1D_DONE\n");
    2dac:	000045b7          	lui	a1,0x4
    2db0:	f2c58593          	addi	a1,a1,-212 # 3f2c <__fini_array_end+0x98>
    2db4:	fff50537          	lui	a0,0xfff50
    2db8:	421000ef          	jal	39d8 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    2dbc:	80000537          	lui	a0,0x80000
    2dc0:	1d4000ef          	jal	2f94 <neorv32_gpio_port_set>
    return 0;
}
    2dc4:	0bc12083          	lw	ra,188(sp)
    2dc8:	0b812403          	lw	s0,184(sp)
    2dcc:	0b412483          	lw	s1,180(sp)
    2dd0:	0b012903          	lw	s2,176(sp)
    2dd4:	0ac12983          	lw	s3,172(sp)
    2dd8:	0a812a03          	lw	s4,168(sp)
    2ddc:	0a412a83          	lw	s5,164(sp)
    2de0:	0a012b03          	lw	s6,160(sp)
    2de4:	09c12b83          	lw	s7,156(sp)
    2de8:	09812c03          	lw	s8,152(sp)
    2dec:	09412c83          	lw	s9,148(sp)
    2df0:	09012d03          	lw	s10,144(sp)
    2df4:	08c12d83          	lw	s11,140(sp)
    2df8:	00000513          	li	a0,0
    2dfc:	0c010113          	addi	sp,sp,192
    2e00:	00008067          	ret
        if (valid & 1U) {
    2e04:	0016f613          	andi	a2,a3,1
    2e08:	aa061ce3          	bnez	a2,28c0 <main+0x4c8>
    2e0c:	a71ff06f          	j	287c <main+0x484>
        const uint32_t full_words = valid >> 1;
    2e10:	00165713          	srli	a4,a2,0x1
        for (uint32_t w = 0; w < full_words; ++w)
    2e14:	ca0716e3          	bnez	a4,2ac0 <main+0x6c8>
            const uint32_t last = regs[REG_RES + full_words];
    2e18:	0c070713          	addi	a4,a4,192
    2e1c:	00271713          	slli	a4,a4,0x2
    2e20:	01870733          	add	a4,a4,s8
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    2e24:	00c98633          	add	a2,s3,a2
            const uint32_t last = regs[REG_RES + full_words];
    2e28:	00072583          	lw	a1,0(a4)
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    2e2c:	fff60713          	addi	a4,a2,-1
    2e30:	00171713          	slli	a4,a4,0x1
    2e34:	00ed0733          	add	a4,s10,a4
            out_buf.bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    2e38:	00161613          	slli	a2,a2,0x1
            out_buf.bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    2e3c:	00b70023          	sb	a1,0(a4)
            out_buf.bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    2e40:	0085d593          	srli	a1,a1,0x8
    2e44:	00cd0733          	add	a4,s10,a2
    2e48:	feb70fa3          	sb	a1,-1(a4)
    2e4c:	d71ff06f          	j	2bbc <main+0x7c4>
        if (valid & 1U) {
    2e50:	00167593          	andi	a1,a2,1
    2e54:	fc0592e3          	bnez	a1,2e18 <main+0xa20>
    2e58:	d65ff06f          	j	2bbc <main+0x7c4>
        neorv32_uart0_puts("AFIB1D_ERROR,SLIDE\n");
    2e5c:	000045b7          	lui	a1,0x4
    2e60:	ee458593          	addi	a1,a1,-284 # 3ee4 <__fini_array_end+0x50>
    2e64:	fff50537          	lui	a0,0xfff50
    2e68:	371000ef          	jal	39d8 <neorv32_uart_puts>
        return;
    2e6c:	e09ff06f          	j	2c74 <main+0x87c>
                copy_words(regs + REG_PUSH, act_buf.words + start_word, nw);
    2e70:	06f12823          	sw	a5,112(sp)
    2e74:	04c12783          	lw	a5,76(sp)
    2e78:	f0001537          	lui	a0,0xf0001
    2e7c:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff8800>
    2e80:	00d785b3          	add	a1,a5,a3
    2e84:	07012e23          	sw	a6,124(sp)
    2e88:	07d12c23          	sw	t4,120(sp)
    2e8c:	07c12a23          	sw	t3,116(sp)
    2e90:	06612623          	sw	t1,108(sp)
    2e94:	06512423          	sw	t0,104(sp)
    2e98:	06e12023          	sw	a4,96(sp)
    2e9c:	04c12e23          	sw	a2,92(sp)
    2ea0:	b20fd0ef          	jal	1c0 <copy_words>
                act_w += nw;
    2ea4:	05c12603          	lw	a2,92(sp)
    2ea8:	06c12303          	lw	t1,108(sp)
    2eac:	07c12803          	lw	a6,124(sp)
    2eb0:	07812e83          	lw	t4,120(sp)
    2eb4:	07412e03          	lw	t3,116(sp)
    2eb8:	07012783          	lw	a5,112(sp)
    2ebc:	06812283          	lw	t0,104(sp)
    2ec0:	06012703          	lw	a4,96(sp)
    2ec4:	00c30333          	add	t1,t1,a2
    2ec8:	01000893          	li	a7,16
    2ecc:	00001f37          	lui	t5,0x1
    2ed0:	b95ff06f          	j	2a64 <main+0x66c>
        neorv32_uart0_puts("AFIB1D_ERROR,NOSLIDE\n");
    2ed4:	000045b7          	lui	a1,0x4
    2ed8:	f3c58593          	addi	a1,a1,-196 # 3f3c <__fini_array_end+0xa8>
    2edc:	fff50537          	lui	a0,0xfff50
    2ee0:	2f9000ef          	jal	39d8 <neorv32_uart_puts>
        return;
    2ee4:	d91ff06f          	j	2c74 <main+0x87c>

00002ee8 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    2ee8:	000047b7          	lui	a5,0x4
    2eec:	f5478793          	addi	a5,a5,-172 # 3f54 <__fini_array_end+0xc0>
    2ef0:	0047a683          	lw	a3,4(a5)
    2ef4:	0087a703          	lw	a4,8(a5)
    2ef8:	0007a803          	lw	a6,0(a5)
    2efc:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    2f00:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    2f04:	00d12823          	sw	a3,16(sp)
    2f08:	00e12a23          	sw	a4,20(sp)
    2f0c:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    2f10:	00012e23          	sw	zero,28(sp)
    2f14:	02012023          	sw	zero,32(sp)
    2f18:	02012223          	sw	zero,36(sp)
    2f1c:	02012423          	sw	zero,40(sp)
    2f20:	02012623          	sw	zero,44(sp)
    2f24:	02012823          	sw	zero,48(sp)
    2f28:	02012a23          	sw	zero,52(sp)
    2f2c:	02012c23          	sw	zero,56(sp)
    2f30:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    2f34:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    2f38:	ffe60693          	addi	a3,a2,-2
    2f3c:	00e00793          	li	a5,14
    2f40:	03f10713          	addi	a4,sp,63
    2f44:	04d7e263          	bltu	a5,a3,2f88 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    2f48:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    2f4c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    2f50:	00058693          	mv	a3,a1
    num /= base;
    2f54:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    2f58:	00f107b3          	add	a5,sp,a5
    2f5c:	00c7c783          	lbu	a5,12(a5)
    2f60:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    2f64:	fec6f2e3          	bgeu	a3,a2,2f48 <neorv32_aux_itoa+0x60>
    2f68:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    2f6c:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    2f70:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    2f74:	00070663          	beqz	a4,2f80 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    2f78:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff48000>
      buffer++;
    2f7c:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    2f80:	04010713          	addi	a4,sp,64
    2f84:	fef714e3          	bne	a4,a5,2f6c <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    2f88:	00050023          	sb	zero,0(a0)
}
    2f8c:	04010113          	addi	sp,sp,64
    2f90:	00008067          	ret

00002f94 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    2f94:	fffc07b7          	lui	a5,0xfffc0
    2f98:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffb8004>
}
    2f9c:	00008067          	ret

00002fa0 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    2fa0:	34011073          	csrw	mscratch,sp
    2fa4:	f8010113          	addi	sp,sp,-128
    2fa8:	00112223          	sw	ra,4(sp)
    2fac:	340110f3          	csrrw	ra,mscratch,sp
    2fb0:	00112423          	sw	ra,8(sp)
    2fb4:	00312623          	sw	gp,12(sp)
    2fb8:	00412823          	sw	tp,16(sp)
    2fbc:	00512a23          	sw	t0,20(sp)
    2fc0:	00612c23          	sw	t1,24(sp)
    2fc4:	00712e23          	sw	t2,28(sp)
    2fc8:	02812023          	sw	s0,32(sp)
    2fcc:	02912223          	sw	s1,36(sp)
    2fd0:	02a12423          	sw	a0,40(sp)
    2fd4:	02b12623          	sw	a1,44(sp)
    2fd8:	02c12823          	sw	a2,48(sp)
    2fdc:	02d12a23          	sw	a3,52(sp)
    2fe0:	02e12c23          	sw	a4,56(sp)
    2fe4:	02f12e23          	sw	a5,60(sp)
    2fe8:	05012023          	sw	a6,64(sp)
    2fec:	05112223          	sw	a7,68(sp)
    2ff0:	05212423          	sw	s2,72(sp)
    2ff4:	05312623          	sw	s3,76(sp)
    2ff8:	05412823          	sw	s4,80(sp)
    2ffc:	05512a23          	sw	s5,84(sp)
    3000:	05612c23          	sw	s6,88(sp)
    3004:	05712e23          	sw	s7,92(sp)
    3008:	07812023          	sw	s8,96(sp)
    300c:	07912223          	sw	s9,100(sp)
    3010:	07a12423          	sw	s10,104(sp)
    3014:	07b12623          	sw	s11,108(sp)
    3018:	07c12823          	sw	t3,112(sp)
    301c:	07d12a23          	sw	t4,116(sp)
    3020:	07e12c23          	sw	t5,120(sp)
    3024:	07f12e23          	sw	t6,124(sp)
    3028:	34202573          	csrr	a0,mcause
    302c:	01855593          	srli	a1,a0,0x18
    3030:	01f57613          	andi	a2,a0,31
    3034:	00261613          	slli	a2,a2,0x2
    3038:	00b60633          	add	a2,a2,a1
    303c:	80001517          	auipc	a0,0x80001
    3040:	0dc50513          	addi	a0,a0,220 # 80004118 <__neorv32_rte_vector_lut>
    3044:	00a60633          	add	a2,a2,a0
    3048:	00062603          	lw	a2,0(a2)
    304c:	000600e7          	jalr	a2
    3050:	34202573          	csrr	a0,mcause
    3054:	00054c63          	bltz	a0,306c <__neorv32_rte_core+0xcc>
    3058:	00100593          	li	a1,1
    305c:	00b50863          	beq	a0,a1,306c <__neorv32_rte_core+0xcc>
    3060:	341025f3          	csrr	a1,mepc
    3064:	00458513          	addi	a0,a1,4
    3068:	34151073          	csrw	mepc,a0
    306c:	00412083          	lw	ra,4(sp)
    3070:	00c12183          	lw	gp,12(sp)
    3074:	01012203          	lw	tp,16(sp)
    3078:	01412283          	lw	t0,20(sp)
    307c:	01812303          	lw	t1,24(sp)
    3080:	01c12383          	lw	t2,28(sp)
    3084:	02012403          	lw	s0,32(sp)
    3088:	02412483          	lw	s1,36(sp)
    308c:	02812503          	lw	a0,40(sp)
    3090:	02c12583          	lw	a1,44(sp)
    3094:	03012603          	lw	a2,48(sp)
    3098:	03412683          	lw	a3,52(sp)
    309c:	03812703          	lw	a4,56(sp)
    30a0:	03c12783          	lw	a5,60(sp)
    30a4:	04012803          	lw	a6,64(sp)
    30a8:	04412883          	lw	a7,68(sp)
    30ac:	04812903          	lw	s2,72(sp)
    30b0:	04c12983          	lw	s3,76(sp)
    30b4:	05012a03          	lw	s4,80(sp)
    30b8:	05412a83          	lw	s5,84(sp)
    30bc:	05812b03          	lw	s6,88(sp)
    30c0:	05c12b83          	lw	s7,92(sp)
    30c4:	06012c03          	lw	s8,96(sp)
    30c8:	06412c83          	lw	s9,100(sp)
    30cc:	06812d03          	lw	s10,104(sp)
    30d0:	06c12d83          	lw	s11,108(sp)
    30d4:	07012e03          	lw	t3,112(sp)
    30d8:	07412e83          	lw	t4,116(sp)
    30dc:	07812f03          	lw	t5,120(sp)
    30e0:	07c12f83          	lw	t6,124(sp)
    30e4:	00812103          	lw	sp,8(sp)
    30e8:	30200073          	mret

000030ec <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    30ec:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    30f0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    30f4:	02112e23          	sw	ra,60(sp)
    30f8:	02812c23          	sw	s0,56(sp)
    30fc:	02912a23          	sw	s1,52(sp)
    3100:	03212823          	sw	s2,48(sp)
    3104:	03312623          	sw	s3,44(sp)
    3108:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    310c:	7f0000ef          	jal	38fc <neorv32_uart_available>
    3110:	0c051463          	bnez	a0,31d8 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    3114:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    3118:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    311c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    3120:	08078e63          	beqz	a5,31bc <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3124:	7d8000ef          	jal	38fc <neorv32_uart_available>
    3128:	0c051263          	bnez	a0,31ec <__neorv32_rte_panic+0x100>
    312c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    3130:	00b7d713          	srli	a4,a5,0xb
    3134:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3138:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    313c:	04070263          	beqz	a4,3180 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3140:	7bc000ef          	jal	38fc <neorv32_uart_available>
    3144:	0a051e63          	bnez	a0,3200 <__neorv32_rte_panic+0x114>
    3148:	34202973          	csrr	s2,mcause
  switch (cause) {
    314c:	00b00793          	li	a5,11
    3150:	0527fa63          	bgeu	a5,s2,31a4 <__neorv32_rte_panic+0xb8>
    3154:	800007b7          	lui	a5,0x80000
    3158:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7fff7ffd>
    315c:	00f907b3          	add	a5,s2,a5
    3160:	01c00713          	li	a4,28
    3164:	0af76863          	bltu	a4,a5,3214 <__neorv32_rte_panic+0x128>
    3168:	00004737          	lui	a4,0x4
    316c:	00279793          	slli	a5,a5,0x2
    3170:	2b470713          	addi	a4,a4,692 # 42b4 <sweep_lens.0+0x28>
    3174:	00e787b3          	add	a5,a5,a4
    3178:	0007a783          	lw	a5,0(a5)
    317c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3180:	77c000ef          	jal	38fc <neorv32_uart_available>
    3184:	fc0502e3          	beqz	a0,3148 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    3188:	000045b7          	lui	a1,0x4
    318c:	f9858593          	addi	a1,a1,-104 # 3f98 <__fini_array_end+0x104>
    3190:	fff50537          	lui	a0,0xfff50
    3194:	045000ef          	jal	39d8 <neorv32_uart_puts>
    3198:	34202973          	csrr	s2,mcause
  switch (cause) {
    319c:	00b00793          	li	a5,11
    31a0:	fb27eae3          	bltu	a5,s2,3154 <__neorv32_rte_panic+0x68>
    31a4:	00004737          	lui	a4,0x4
    31a8:	32870713          	addi	a4,a4,808 # 4328 <sweep_lens.0+0x9c>
    31ac:	00291793          	slli	a5,s2,0x2
    31b0:	00e787b3          	add	a5,a5,a4
    31b4:	0007a783          	lw	a5,0(a5)
    31b8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    31bc:	740000ef          	jal	38fc <neorv32_uart_available>
    31c0:	f60506e3          	beqz	a0,312c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    31c4:	000045b7          	lui	a1,0x4
    31c8:	f8c58593          	addi	a1,a1,-116 # 3f8c <__fini_array_end+0xf8>
    31cc:	fff50537          	lui	a0,0xfff50
    31d0:	009000ef          	jal	39d8 <neorv32_uart_puts>
    31d4:	f59ff06f          	j	312c <__neorv32_rte_panic+0x40>
    31d8:	000045b7          	lui	a1,0x4
    31dc:	f6858593          	addi	a1,a1,-152 # 3f68 <__fini_array_end+0xd4>
    31e0:	fff50537          	lui	a0,0xfff50
    31e4:	7f4000ef          	jal	39d8 <neorv32_uart_puts>
    31e8:	f2dff06f          	j	3114 <__neorv32_rte_panic+0x28>
    31ec:	000045b7          	lui	a1,0x4
    31f0:	f8458593          	addi	a1,a1,-124 # 3f84 <__fini_array_end+0xf0>
    31f4:	fff50537          	lui	a0,0xfff50
    31f8:	7e0000ef          	jal	39d8 <neorv32_uart_puts>
    31fc:	f31ff06f          	j	312c <__neorv32_rte_panic+0x40>
    3200:	000045b7          	lui	a1,0x4
    3204:	f9458593          	addi	a1,a1,-108 # 3f94 <__fini_array_end+0x100>
    3208:	fff50537          	lui	a0,0xfff50
    320c:	7cc000ef          	jal	39d8 <neorv32_uart_puts>
    3210:	f39ff06f          	j	3148 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3214:	fff50537          	lui	a0,0xfff50
    3218:	6e4000ef          	jal	38fc <neorv32_uart_available>
    321c:	62051a63          	bnez	a0,3850 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    3220:	00004437          	lui	s0,0x4
    3224:	27840413          	addi	s0,s0,632 # 4278 <__fini_array_end+0x3e4>
    3228:	00042583          	lw	a1,0(s0)
    322c:	00442603          	lw	a2,4(s0)
    3230:	00842683          	lw	a3,8(s0)
    3234:	00c42703          	lw	a4,12(s0)
    3238:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    323c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    3240:	00b12623          	sw	a1,12(sp)
    3244:	00c12823          	sw	a2,16(sp)
    3248:	00d12a23          	sw	a3,20(sp)
    324c:	00e12c23          	sw	a4,24(sp)
    3250:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3254:	6a8000ef          	jal	38fc <neorv32_uart_available>
    3258:	50051a63          	bnez	a0,376c <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    325c:	00100993          	li	s3,1
    3260:	0480006f          	j	32a8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3264:	fff50537          	lui	a0,0xfff50
    3268:	00004437          	lui	s0,0x4
    326c:	690000ef          	jal	38fc <neorv32_uart_available>
    3270:	27840413          	addi	s0,s0,632 # 4278 <__fini_array_end+0x3e4>
    3274:	fe0504e3          	beqz	a0,325c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    3278:	000045b7          	lui	a1,0x4
    327c:	fcc58593          	addi	a1,a1,-52 # 3fcc <__fini_array_end+0x138>
    3280:	fff50537          	lui	a0,0xfff50
    3284:	754000ef          	jal	39d8 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    3288:	00100993          	li	s3,1
    328c:	01c0006f          	j	32a8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3290:	fff50537          	lui	a0,0xfff50
    3294:	668000ef          	jal	38fc <neorv32_uart_available>
    3298:	5e051063          	bnez	a0,3878 <__neorv32_rte_panic_halt+0x4a8>
    329c:	00004437          	lui	s0,0x4
    32a0:	27840413          	addi	s0,s0,632 # 4278 <__fini_array_end+0x3e4>
  uint32_t fatal = 0;
    32a4:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    32a8:	fff50537          	lui	a0,0xfff50
    32ac:	650000ef          	jal	38fc <neorv32_uart_available>
    32b0:	56051263          	bnez	a0,3814 <__neorv32_rte_panic_halt+0x444>
    32b4:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    32b8:	00042583          	lw	a1,0(s0)
    32bc:	00442603          	lw	a2,4(s0)
    32c0:	00842683          	lw	a3,8(s0)
    32c4:	00c42703          	lw	a4,12(s0)
    32c8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    32cc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    32d0:	00b12623          	sw	a1,12(sp)
    32d4:	00c12823          	sw	a2,16(sp)
    32d8:	00d12a23          	sw	a3,20(sp)
    32dc:	00e12c23          	sw	a4,24(sp)
    32e0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    32e4:	618000ef          	jal	38fc <neorv32_uart_available>
    32e8:	4e051063          	bnez	a0,37c8 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    32ec:	fff50537          	lui	a0,0xfff50
    32f0:	60c000ef          	jal	38fc <neorv32_uart_available>
    32f4:	4c051063          	bnez	a0,37b4 <__neorv32_rte_panic_halt+0x3e4>
    32f8:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    32fc:	00042583          	lw	a1,0(s0)
    3300:	00442603          	lw	a2,4(s0)
    3304:	00842683          	lw	a3,8(s0)
    3308:	00c42703          	lw	a4,12(s0)
    330c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3310:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    3314:	00b12623          	sw	a1,12(sp)
    3318:	00c12823          	sw	a2,16(sp)
    331c:	00d12a23          	sw	a3,20(sp)
    3320:	00e12c23          	sw	a4,24(sp)
    3324:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3328:	5d4000ef          	jal	38fc <neorv32_uart_available>
    332c:	02051c63          	bnez	a0,3364 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    3330:	06094c63          	bltz	s2,33a8 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    3334:	08099863          	bnez	s3,33c4 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3338:	fff50537          	lui	a0,0xfff50
    333c:	5c0000ef          	jal	38fc <neorv32_uart_available>
    3340:	0a051263          	bnez	a0,33e4 <__neorv32_rte_panic_halt+0x14>
}
    3344:	03c12083          	lw	ra,60(sp)
    3348:	03812403          	lw	s0,56(sp)
    334c:	03412483          	lw	s1,52(sp)
    3350:	03012903          	lw	s2,48(sp)
    3354:	02c12983          	lw	s3,44(sp)
    3358:	02812a03          	lw	s4,40(sp)
    335c:	04010113          	addi	sp,sp,64
    3360:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    3364:	03000593          	li	a1,48
    3368:	fff50537          	lui	a0,0xfff50
    336c:	658000ef          	jal	39c4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    3370:	07800593          	li	a1,120
    3374:	fff50537          	lui	a0,0xfff50
    3378:	64c000ef          	jal	39c4 <neorv32_uart_putc>
    337c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    3380:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    3384:	0084d7b3          	srl	a5,s1,s0
    3388:	00f7f793          	andi	a5,a5,15
    338c:	00f107b3          	add	a5,sp,a5
    3390:	00c7c583          	lbu	a1,12(a5)
    3394:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    3398:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    339c:	628000ef          	jal	39c4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    33a0:	ff4412e3          	bne	s0,s4,3384 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    33a4:	f80958e3          	bgez	s2,3334 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    33a8:	fff50537          	lui	a0,0xfff50
    33ac:	550000ef          	jal	38fc <neorv32_uart_available>
    33b0:	48051663          	bnez	a0,383c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    33b4:	00100793          	li	a5,1
    33b8:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    33bc:	3047b073          	csrc	mie,a5
  if (fatal) {
    33c0:	f6098ce3          	beqz	s3,3338 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    33c4:	fff50537          	lui	a0,0xfff50
    33c8:	534000ef          	jal	38fc <neorv32_uart_available>
    33cc:	44051e63          	bnez	a0,3828 <__neorv32_rte_panic_halt+0x458>

000033d0 <__neorv32_rte_panic_halt>:
    asm volatile (
    33d0:	10500073          	wfi
    33d4:	ffdff06f          	j	33d0 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    33d8:	fff50537          	lui	a0,0xfff50
    33dc:	520000ef          	jal	38fc <neorv32_uart_available>
    33e0:	f60502e3          	beqz	a0,3344 <__neorv32_rte_panic+0x258>
}
    33e4:	03812403          	lw	s0,56(sp)
    33e8:	03c12083          	lw	ra,60(sp)
    33ec:	03412483          	lw	s1,52(sp)
    33f0:	03012903          	lw	s2,48(sp)
    33f4:	02c12983          	lw	s3,44(sp)
    33f8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    33fc:	000045b7          	lui	a1,0x4
    3400:	25c58593          	addi	a1,a1,604 # 425c <__fini_array_end+0x3c8>
    3404:	fff50537          	lui	a0,0xfff50
}
    3408:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    340c:	5cc0006f          	j	39d8 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    3410:	fff50537          	lui	a0,0xfff50
    3414:	4e8000ef          	jal	38fc <neorv32_uart_available>
    3418:	44051663          	bnez	a0,3864 <__neorv32_rte_panic_halt+0x494>
    341c:	00004437          	lui	s0,0x4
    3420:	27840413          	addi	s0,s0,632 # 4278 <__fini_array_end+0x3e4>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    3424:	00090993          	mv	s3,s2
    3428:	e81ff06f          	j	32a8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    342c:	fff50537          	lui	a0,0xfff50
    3430:	4cc000ef          	jal	38fc <neorv32_uart_available>
    3434:	e60504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3438:	000045b7          	lui	a1,0x4
    343c:	03058593          	addi	a1,a1,48 # 4030 <__fini_array_end+0x19c>
    3440:	fff50537          	lui	a0,0xfff50
    3444:	594000ef          	jal	39d8 <neorv32_uart_puts>
    3448:	e55ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    344c:	fff50537          	lui	a0,0xfff50
    3450:	4ac000ef          	jal	38fc <neorv32_uart_available>
    3454:	e40504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3458:	000045b7          	lui	a1,0x4
    345c:	00458593          	addi	a1,a1,4 # 4004 <__fini_array_end+0x170>
    3460:	fff50537          	lui	a0,0xfff50
    3464:	574000ef          	jal	39d8 <neorv32_uart_puts>
    3468:	e35ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    346c:	fff50537          	lui	a0,0xfff50
    3470:	48c000ef          	jal	38fc <neorv32_uart_available>
    3474:	e20504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3478:	000045b7          	lui	a1,0x4
    347c:	01c58593          	addi	a1,a1,28 # 401c <__fini_array_end+0x188>
    3480:	fff50537          	lui	a0,0xfff50
    3484:	554000ef          	jal	39d8 <neorv32_uart_puts>
    3488:	e15ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    348c:	fff50537          	lui	a0,0xfff50
    3490:	46c000ef          	jal	38fc <neorv32_uart_available>
    3494:	e00504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3498:	000045b7          	lui	a1,0x4
    349c:	fec58593          	addi	a1,a1,-20 # 3fec <__fini_array_end+0x158>
    34a0:	fff50537          	lui	a0,0xfff50
    34a4:	534000ef          	jal	39d8 <neorv32_uart_puts>
    34a8:	df5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    34ac:	fff50537          	lui	a0,0xfff50
    34b0:	44c000ef          	jal	38fc <neorv32_uart_available>
    34b4:	de0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    34b8:	000045b7          	lui	a1,0x4
    34bc:	06058593          	addi	a1,a1,96 # 4060 <__fini_array_end+0x1cc>
    34c0:	fff50537          	lui	a0,0xfff50
    34c4:	514000ef          	jal	39d8 <neorv32_uart_puts>
    34c8:	dd5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    34cc:	fff50537          	lui	a0,0xfff50
    34d0:	42c000ef          	jal	38fc <neorv32_uart_available>
    34d4:	dc0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    34d8:	000045b7          	lui	a1,0x4
    34dc:	08058593          	addi	a1,a1,128 # 4080 <__fini_array_end+0x1ec>
    34e0:	fff50537          	lui	a0,0xfff50
    34e4:	4f4000ef          	jal	39d8 <neorv32_uart_puts>
    34e8:	db5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    34ec:	fff50537          	lui	a0,0xfff50
    34f0:	40c000ef          	jal	38fc <neorv32_uart_available>
    34f4:	da0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    34f8:	000045b7          	lui	a1,0x4
    34fc:	04c58593          	addi	a1,a1,76 # 404c <__fini_array_end+0x1b8>
    3500:	fff50537          	lui	a0,0xfff50
    3504:	4d4000ef          	jal	39d8 <neorv32_uart_puts>
    3508:	d95ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    350c:	fff50537          	lui	a0,0xfff50
    3510:	3ec000ef          	jal	38fc <neorv32_uart_available>
    3514:	d80504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3518:	000045b7          	lui	a1,0x4
    351c:	0cc58593          	addi	a1,a1,204 # 40cc <__fini_array_end+0x238>
    3520:	fff50537          	lui	a0,0xfff50
    3524:	4b4000ef          	jal	39d8 <neorv32_uart_puts>
    3528:	d75ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    352c:	fff50537          	lui	a0,0xfff50
    3530:	3cc000ef          	jal	38fc <neorv32_uart_available>
    3534:	d60504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3538:	000045b7          	lui	a1,0x4
    353c:	0b858593          	addi	a1,a1,184 # 40b8 <__fini_array_end+0x224>
    3540:	fff50537          	lui	a0,0xfff50
    3544:	494000ef          	jal	39d8 <neorv32_uart_puts>
    3548:	d55ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    354c:	fff50537          	lui	a0,0xfff50
    3550:	3ac000ef          	jal	38fc <neorv32_uart_available>
    3554:	d40504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3558:	000045b7          	lui	a1,0x4
    355c:	1e058593          	addi	a1,a1,480 # 41e0 <__fini_array_end+0x34c>
    3560:	fff50537          	lui	a0,0xfff50
    3564:	474000ef          	jal	39d8 <neorv32_uart_puts>
    3568:	d35ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    356c:	fff50537          	lui	a0,0xfff50
    3570:	38c000ef          	jal	38fc <neorv32_uart_available>
    3574:	d20504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3578:	000045b7          	lui	a1,0x4
    357c:	10858593          	addi	a1,a1,264 # 4108 <__fini_array_end+0x274>
    3580:	fff50537          	lui	a0,0xfff50
    3584:	454000ef          	jal	39d8 <neorv32_uart_puts>
    3588:	d15ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    358c:	fff50537          	lui	a0,0xfff50
    3590:	36c000ef          	jal	38fc <neorv32_uart_available>
    3594:	d00504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3598:	000045b7          	lui	a1,0x4
    359c:	1d058593          	addi	a1,a1,464 # 41d0 <__fini_array_end+0x33c>
    35a0:	fff50537          	lui	a0,0xfff50
    35a4:	434000ef          	jal	39d8 <neorv32_uart_puts>
    35a8:	cf5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    35ac:	fff50537          	lui	a0,0xfff50
    35b0:	34c000ef          	jal	38fc <neorv32_uart_available>
    35b4:	ce0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    35b8:	000045b7          	lui	a1,0x4
    35bc:	0f858593          	addi	a1,a1,248 # 40f8 <__fini_array_end+0x264>
    35c0:	fff50537          	lui	a0,0xfff50
    35c4:	414000ef          	jal	39d8 <neorv32_uart_puts>
    35c8:	cd5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    35cc:	fff50537          	lui	a0,0xfff50
    35d0:	32c000ef          	jal	38fc <neorv32_uart_available>
    35d4:	cc0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    35d8:	000045b7          	lui	a1,0x4
    35dc:	0e458593          	addi	a1,a1,228 # 40e4 <__fini_array_end+0x250>
    35e0:	fff50537          	lui	a0,0xfff50
    35e4:	3f4000ef          	jal	39d8 <neorv32_uart_puts>
    35e8:	cb5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    35ec:	fff50537          	lui	a0,0xfff50
    35f0:	30c000ef          	jal	38fc <neorv32_uart_available>
    35f4:	ca0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    35f8:	000045b7          	lui	a1,0x4
    35fc:	1bc58593          	addi	a1,a1,444 # 41bc <__fini_array_end+0x328>
    3600:	fff50537          	lui	a0,0xfff50
    3604:	3d4000ef          	jal	39d8 <neorv32_uart_puts>
    3608:	c95ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    360c:	fff50537          	lui	a0,0xfff50
    3610:	2ec000ef          	jal	38fc <neorv32_uart_available>
    3614:	c80504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3618:	000045b7          	lui	a1,0x4
    361c:	1ac58593          	addi	a1,a1,428 # 41ac <__fini_array_end+0x318>
    3620:	fff50537          	lui	a0,0xfff50
    3624:	3b4000ef          	jal	39d8 <neorv32_uart_puts>
    3628:	c75ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    362c:	fff50537          	lui	a0,0xfff50
    3630:	2cc000ef          	jal	38fc <neorv32_uart_available>
    3634:	c60504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3638:	000045b7          	lui	a1,0x4
    363c:	19c58593          	addi	a1,a1,412 # 419c <__fini_array_end+0x308>
    3640:	fff50537          	lui	a0,0xfff50
    3644:	394000ef          	jal	39d8 <neorv32_uart_puts>
    3648:	c55ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    364c:	fff50537          	lui	a0,0xfff50
    3650:	2ac000ef          	jal	38fc <neorv32_uart_available>
    3654:	c40504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3658:	000045b7          	lui	a1,0x4
    365c:	18c58593          	addi	a1,a1,396 # 418c <__fini_array_end+0x2f8>
    3660:	fff50537          	lui	a0,0xfff50
    3664:	374000ef          	jal	39d8 <neorv32_uart_puts>
    3668:	c35ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    366c:	fff50537          	lui	a0,0xfff50
    3670:	28c000ef          	jal	38fc <neorv32_uart_available>
    3674:	c20504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3678:	000045b7          	lui	a1,0x4
    367c:	17c58593          	addi	a1,a1,380 # 417c <__fini_array_end+0x2e8>
    3680:	fff50537          	lui	a0,0xfff50
    3684:	354000ef          	jal	39d8 <neorv32_uart_puts>
    3688:	c15ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    368c:	fff50537          	lui	a0,0xfff50
    3690:	26c000ef          	jal	38fc <neorv32_uart_available>
    3694:	c00504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3698:	000045b7          	lui	a1,0x4
    369c:	16c58593          	addi	a1,a1,364 # 416c <__fini_array_end+0x2d8>
    36a0:	fff50537          	lui	a0,0xfff50
    36a4:	334000ef          	jal	39d8 <neorv32_uart_puts>
    36a8:	bf5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    36ac:	fff50537          	lui	a0,0xfff50
    36b0:	24c000ef          	jal	38fc <neorv32_uart_available>
    36b4:	be0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    36b8:	000045b7          	lui	a1,0x4
    36bc:	15c58593          	addi	a1,a1,348 # 415c <__fini_array_end+0x2c8>
    36c0:	fff50537          	lui	a0,0xfff50
    36c4:	314000ef          	jal	39d8 <neorv32_uart_puts>
    36c8:	bd5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    36cc:	fff50537          	lui	a0,0xfff50
    36d0:	22c000ef          	jal	38fc <neorv32_uart_available>
    36d4:	bc0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    36d8:	000045b7          	lui	a1,0x4
    36dc:	14c58593          	addi	a1,a1,332 # 414c <__fini_array_end+0x2b8>
    36e0:	fff50537          	lui	a0,0xfff50
    36e4:	2f4000ef          	jal	39d8 <neorv32_uart_puts>
    36e8:	bb5ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    36ec:	fff50537          	lui	a0,0xfff50
    36f0:	20c000ef          	jal	38fc <neorv32_uart_available>
    36f4:	ba0504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    36f8:	000045b7          	lui	a1,0x4
    36fc:	13858593          	addi	a1,a1,312 # 4138 <__fini_array_end+0x2a4>
    3700:	fff50537          	lui	a0,0xfff50
    3704:	2d4000ef          	jal	39d8 <neorv32_uart_puts>
    3708:	b95ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    370c:	fff50537          	lui	a0,0xfff50
    3710:	1ec000ef          	jal	38fc <neorv32_uart_available>
    3714:	b80504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3718:	000045b7          	lui	a1,0x4
    371c:	12858593          	addi	a1,a1,296 # 4128 <__fini_array_end+0x294>
    3720:	fff50537          	lui	a0,0xfff50
    3724:	2b4000ef          	jal	39d8 <neorv32_uart_puts>
    3728:	b75ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    372c:	fff50537          	lui	a0,0xfff50
    3730:	1cc000ef          	jal	38fc <neorv32_uart_available>
    3734:	b60504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3738:	000045b7          	lui	a1,0x4
    373c:	11858593          	addi	a1,a1,280 # 4118 <__fini_array_end+0x284>
    3740:	fff50537          	lui	a0,0xfff50
    3744:	294000ef          	jal	39d8 <neorv32_uart_puts>
    3748:	b55ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    374c:	fff50537          	lui	a0,0xfff50
    3750:	1ac000ef          	jal	38fc <neorv32_uart_available>
    3754:	b40504e3          	beqz	a0,329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    3758:	000045b7          	lui	a1,0x4
    375c:	0a058593          	addi	a1,a1,160 # 40a0 <__fini_array_end+0x20c>
    3760:	fff50537          	lui	a0,0xfff50
    3764:	274000ef          	jal	39d8 <neorv32_uart_puts>
    3768:	b35ff06f          	j	329c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    376c:	03000593          	li	a1,48
    3770:	fff50537          	lui	a0,0xfff50
    3774:	250000ef          	jal	39c4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    3778:	07800593          	li	a1,120
    377c:	fff50537          	lui	a0,0xfff50
    3780:	244000ef          	jal	39c4 <neorv32_uart_putc>
    3784:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    3788:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    378c:	009957b3          	srl	a5,s2,s1
    3790:	00f7f793          	andi	a5,a5,15
    3794:	00f107b3          	add	a5,sp,a5
    3798:	00c7c583          	lbu	a1,12(a5)
    379c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    37a0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    37a4:	220000ef          	jal	39c4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    37a8:	ff3492e3          	bne	s1,s3,378c <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    37ac:	00100993          	li	s3,1
    37b0:	af9ff06f          	j	32a8 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    37b4:	000045b7          	lui	a1,0x4
    37b8:	20c58593          	addi	a1,a1,524 # 420c <__fini_array_end+0x378>
    37bc:	fff50537          	lui	a0,0xfff50
    37c0:	218000ef          	jal	39d8 <neorv32_uart_puts>
    37c4:	b35ff06f          	j	32f8 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    37c8:	03000593          	li	a1,48
    37cc:	fff50537          	lui	a0,0xfff50
    37d0:	03512223          	sw	s5,36(sp)
    37d4:	1f0000ef          	jal	39c4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    37d8:	07800593          	li	a1,120
    37dc:	fff50537          	lui	a0,0xfff50
    37e0:	1e4000ef          	jal	39c4 <neorv32_uart_putc>
    37e4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    37e8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    37ec:	009a57b3          	srl	a5,s4,s1
    37f0:	00f7f793          	andi	a5,a5,15
    37f4:	00f107b3          	add	a5,sp,a5
    37f8:	00c7c583          	lbu	a1,12(a5)
    37fc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    3800:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    3804:	1c0000ef          	jal	39c4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    3808:	ff5492e3          	bne	s1,s5,37ec <__neorv32_rte_panic_halt+0x41c>
    380c:	02412a83          	lw	s5,36(sp)
    3810:	addff06f          	j	32ec <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    3814:	000045b7          	lui	a1,0x4
    3818:	20458593          	addi	a1,a1,516 # 4204 <__fini_array_end+0x370>
    381c:	fff50537          	lui	a0,0xfff50
    3820:	1b8000ef          	jal	39d8 <neorv32_uart_puts>
    3824:	a91ff06f          	j	32b4 <__neorv32_rte_panic+0x1c8>
    3828:	000045b7          	lui	a1,0x4
    382c:	22c58593          	addi	a1,a1,556 # 422c <__fini_array_end+0x398>
    3830:	fff50537          	lui	a0,0xfff50
    3834:	1a4000ef          	jal	39d8 <neorv32_uart_puts>
    3838:	b99ff06f          	j	33d0 <__neorv32_rte_panic_halt>
    383c:	000045b7          	lui	a1,0x4
    3840:	21458593          	addi	a1,a1,532 # 4214 <__fini_array_end+0x380>
    3844:	fff50537          	lui	a0,0xfff50
    3848:	190000ef          	jal	39d8 <neorv32_uart_puts>
    384c:	b69ff06f          	j	33b4 <__neorv32_rte_panic+0x2c8>
    3850:	000045b7          	lui	a1,0x4
    3854:	1f058593          	addi	a1,a1,496 # 41f0 <__fini_array_end+0x35c>
    3858:	fff50537          	lui	a0,0xfff50
    385c:	17c000ef          	jal	39d8 <neorv32_uart_puts>
    3860:	9c1ff06f          	j	3220 <__neorv32_rte_panic+0x134>
    3864:	000045b7          	lui	a1,0x4
    3868:	f9c58593          	addi	a1,a1,-100 # 3f9c <__fini_array_end+0x108>
    386c:	fff50537          	lui	a0,0xfff50
    3870:	168000ef          	jal	39d8 <neorv32_uart_puts>
    3874:	ba9ff06f          	j	341c <__neorv32_rte_panic_halt+0x4c>
    3878:	000045b7          	lui	a1,0x4
    387c:	fb858593          	addi	a1,a1,-72 # 3fb8 <__fini_array_end+0x124>
    3880:	fff50537          	lui	a0,0xfff50
    3884:	154000ef          	jal	39d8 <neorv32_uart_puts>
    3888:	a15ff06f          	j	329c <__neorv32_rte_panic+0x1b0>

0000388c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    388c:	000027b7          	lui	a5,0x2
    3890:	80078793          	addi	a5,a5,-2048 # 1800 <run_afib_layer.constprop.2+0x9c>
    3894:	30079073          	csrw	mstatus,a5
    3898:	00000793          	li	a5,0
    389c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    38a0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    38a4:	04079063          	bnez	a5,38e4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    38a8:	000035b7          	lui	a1,0x3
    38ac:	80004637          	lui	a2,0x80004
    38b0:	0ec58593          	addi	a1,a1,236 # 30ec <__neorv32_rte_panic>
    38b4:	11860613          	addi	a2,a2,280 # 80004118 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    38b8:	00000713          	li	a4,0
    38bc:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    38c0:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    38c4:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    38c8:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    38cc:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    38d0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    38d4:	00f607b3          	add	a5,a2,a5
    38d8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    38dc:	00170713          	addi	a4,a4,1
    38e0:	fea710e3          	bne	a4,a0,38c0 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    38e4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    38e8:	000037b7          	lui	a5,0x3
    38ec:	fa078793          	addi	a5,a5,-96 # 2fa0 <__neorv32_rte_core>
    38f0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    38f4:	30579073          	csrw	mtvec,a5
}
    38f8:	00008067          	ret

000038fc <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    38fc:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    3900:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    3904:	02e50463          	beq	a0,a4,392c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    3908:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    390c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    3910:	00e78463          	beq	a5,a4,3918 <neorv32_uart_available+0x1c>
  }
}
    3914:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    3918:	fffe07b7          	lui	a5,0xfffe0
    391c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd8008>
    3920:	020007b7          	lui	a5,0x2000
    3924:	00f57533          	and	a0,a0,a5
}
    3928:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    392c:	fffe07b7          	lui	a5,0xfffe0
    3930:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd8008>
    3934:	000207b7          	lui	a5,0x20
    3938:	00f57533          	and	a0,a0,a5
    393c:	00008067          	ret

00003940 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    3940:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff48000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    3944:	fffe07b7          	lui	a5,0xfffe0
    3948:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd8000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    394c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    3950:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    3954:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    3958:	3ff00593          	li	a1,1023
    395c:	00f5ea63          	bltu	a1,a5,3970 <neorv32_uart_setup+0x30>
    3960:	0300006f          	j	3990 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    3964:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    3968:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    396c:	00f5fe63          	bgeu	a1,a5,3988 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    3970:	ffe68713          	addi	a4,a3,-2
    3974:	ffd77713          	andi	a4,a4,-3
    3978:	fe0706e3          	beqz	a4,3964 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    397c:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    3980:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    3984:	fef5e6e3          	bltu	a1,a5,3970 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    3988:	00369693          	slli	a3,a3,0x3
    398c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    3990:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    3994:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    3998:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    399c:	3ff7f793          	andi	a5,a5,1023
    39a0:	00d66633          	or	a2,a2,a3
    39a4:	00679793          	slli	a5,a5,0x6
    39a8:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    39ac:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    39b0:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    39b4:	00d50463          	beq	a0,a3,39bc <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    39b8:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    39bc:	00e52023          	sw	a4,0(a0)
}
    39c0:	00008067          	ret

000039c4 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    39c4:	00052783          	lw	a5,0(a0)
    39c8:	00c79713          	slli	a4,a5,0xc
    39cc:	fe075ce3          	bgez	a4,39c4 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    39d0:	00b52223          	sw	a1,4(a0)
}
    39d4:	00008067          	ret

000039d8 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    39d8:	0005c683          	lbu	a3,0(a1)
    39dc:	02068863          	beqz	a3,3a0c <neorv32_uart_puts+0x34>
    39e0:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    39e4:	00d00813          	li	a6,13
    if (c == '\n') {
    39e8:	00a00593          	li	a1,10
    39ec:	02b68263          	beq	a3,a1,3a10 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    39f0:	00052783          	lw	a5,0(a0)
    39f4:	00c79713          	slli	a4,a5,0xc
    39f8:	fe075ce3          	bgez	a4,39f0 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    39fc:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    3a00:	00064683          	lbu	a3,0(a2)
    3a04:	00160613          	addi	a2,a2,1
    3a08:	fe0692e3          	bnez	a3,39ec <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    3a0c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3a10:	00052783          	lw	a5,0(a0)
    3a14:	00c79713          	slli	a4,a5,0xc
    3a18:	fe075ce3          	bgez	a4,3a10 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3a1c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3a20:	fd1ff06f          	j	39f0 <neorv32_uart_puts+0x18>

00003a24 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    3a24:	fa010113          	addi	sp,sp,-96
    3a28:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    3a2c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    3a30:	00012e23          	sw	zero,28(sp)
    3a34:	02012023          	sw	zero,32(sp)
    3a38:	02012223          	sw	zero,36(sp)
    3a3c:	02012423          	sw	zero,40(sp)
    3a40:	02012623          	sw	zero,44(sp)
    3a44:	02012823          	sw	zero,48(sp)
    3a48:	02012a23          	sw	zero,52(sp)
    3a4c:	02012c23          	sw	zero,56(sp)
    3a50:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    3a54:	0a070e63          	beqz	a4,3b10 <neorv32_uart_vprintf+0xec>
    3a58:	05212823          	sw	s2,80(sp)
    3a5c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    3a60:	00004937          	lui	s2,0x4
      switch (c) {
    3a64:	000049b7          	lui	s3,0x4
    3a68:	04812c23          	sw	s0,88(sp)
    3a6c:	04912a23          	sw	s1,84(sp)
    3a70:	05412423          	sw	s4,72(sp)
    3a74:	00060813          	mv	a6,a2
    3a78:	05512223          	sw	s5,68(sp)
    3a7c:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    3a80:	3b190913          	addi	s2,s2,945 # 43b1 <_ctype_+0x1>
      switch (c) {
    3a84:	35898993          	addi	s3,s3,856 # 4358 <sweep_lens.0+0xcc>
  while ((c = *format++)) {
    3a88:	00158613          	addi	a2,a1,1
    if (c == '%') {
    3a8c:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    3a90:	00a00a13          	li	s4,10
    if (c == '%') {
    3a94:	0c971063          	bne	a4,s1,3b54 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    3a98:	0015c783          	lbu	a5,1(a1)
    3a9c:	00100693          	li	a3,1
    3aa0:	00258a93          	addi	s5,a1,2
    3aa4:	01278733          	add	a4,a5,s2
    3aa8:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef8000>
    3aac:	00377713          	andi	a4,a4,3
    3ab0:	0cd70063          	beq	a4,a3,3b70 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    3ab4:	02978063          	beq	a5,s1,3ad4 <neorv32_uart_vprintf+0xb0>
    3ab8:	f9d78713          	addi	a4,a5,-99
    3abc:	01500693          	li	a3,21
    3ac0:	04e6ee63          	bltu	a3,a4,3b1c <neorv32_uart_vprintf+0xf8>
    3ac4:	00271713          	slli	a4,a4,0x2
    3ac8:	01370733          	add	a4,a4,s3
    3acc:	00072703          	lw	a4,0(a4)
    3ad0:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3ad4:	00042783          	lw	a5,0(s0)
    3ad8:	00c79713          	slli	a4,a5,0xc
    3adc:	fe075ce3          	bgez	a4,3ad4 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3ae0:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    3ae4:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3ae8:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    3aec:	0005c703          	lbu	a4,0(a1)
    3af0:	00158613          	addi	a2,a1,1
    3af4:	fa0710e3          	bnez	a4,3a94 <neorv32_uart_vprintf+0x70>
    3af8:	05812403          	lw	s0,88(sp)
    3afc:	05412483          	lw	s1,84(sp)
    3b00:	05012903          	lw	s2,80(sp)
    3b04:	04c12983          	lw	s3,76(sp)
    3b08:	04812a03          	lw	s4,72(sp)
    3b0c:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    3b10:	05c12083          	lw	ra,92(sp)
    3b14:	06010113          	addi	sp,sp,96
    3b18:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3b1c:	00042703          	lw	a4,0(s0)
    3b20:	00c71693          	slli	a3,a4,0xc
    3b24:	fe06dce3          	bgez	a3,3b1c <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3b28:	02500713          	li	a4,37
    3b2c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3b30:	00042703          	lw	a4,0(s0)
    3b34:	00c71693          	slli	a3,a4,0xc
    3b38:	fe06dce3          	bgez	a3,3b30 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3b3c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    3b40:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    3b44:	0005c703          	lbu	a4,0(a1)
    3b48:	00158613          	addi	a2,a1,1
    3b4c:	fa0706e3          	beqz	a4,3af8 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    3b50:	f49704e3          	beq	a4,s1,3a98 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    3b54:	25470263          	beq	a4,s4,3d98 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3b58:	00042783          	lw	a5,0(s0)
    3b5c:	00c79693          	slli	a3,a5,0xc
    3b60:	fe06dce3          	bgez	a3,3b58 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3b64:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    3b68:	00060593          	mv	a1,a2
    3b6c:	fd9ff06f          	j	3b44 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    3b70:	02078793          	addi	a5,a5,32
      switch (c) {
    3b74:	0ff7f793          	zext.b	a5,a5
    3b78:	f3dff06f          	j	3ab4 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    3b7c:	00082583          	lw	a1,0(a6) # 80000000 <q_shift>
    3b80:	00480893          	addi	a7,a6,4
    3b84:	01000613          	li	a2,16
    3b88:	01c10513          	addi	a0,sp,28
    3b8c:	01112623          	sw	a7,12(sp)
    3b90:	b58ff0ef          	jal	2ee8 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    3b94:	01c10513          	addi	a0,sp,28
    3b98:	270000ef          	jal	3e08 <strlen>
          while (i--) { // add leading zeros
    3b9c:	00800793          	li	a5,8
    3ba0:	00c12883          	lw	a7,12(sp)
    3ba4:	02f50663          	beq	a0,a5,3bd0 <neorv32_uart_vprintf+0x1ac>
    3ba8:	00700693          	li	a3,7
    3bac:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3bb0:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    3bb4:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3bb8:	00042783          	lw	a5,0(s0)
    3bbc:	00c79713          	slli	a4,a5,0xc
    3bc0:	fe075ce3          	bgez	a4,3bb8 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3bc4:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    3bc8:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff47fff>
    3bcc:	fec696e3          	bne	a3,a2,3bb8 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    3bd0:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    3bd4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    3bd8:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    3bdc:	f60684e3          	beqz	a3,3b44 <neorv32_uart_vprintf+0x120>
    3be0:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    3be4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3be8:	00d00513          	li	a0,13
    if (c == '\n') {
    3bec:	02b68663          	beq	a3,a1,3c18 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3bf0:	00042783          	lw	a5,0(s0)
    3bf4:	00c79713          	slli	a4,a5,0xc
    3bf8:	fe075ce3          	bgez	a4,3bf0 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    3bfc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3c00:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3c04:	fff64683          	lbu	a3,-1(a2)
    3c08:	fe0692e3          	bnez	a3,3bec <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    3c0c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    3c10:	000a8593          	mv	a1,s5
    3c14:	f31ff06f          	j	3b44 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3c18:	00042783          	lw	a5,0(s0)
    3c1c:	00c79713          	slli	a4,a5,0xc
    3c20:	fe075ce3          	bgez	a4,3c18 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3c24:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3c28:	fc9ff06f          	j	3bf0 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    3c2c:	00082583          	lw	a1,0(a6)
    3c30:	00480893          	addi	a7,a6,4
          if (n < 0) {
    3c34:	1605ce63          	bltz	a1,3db0 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    3c38:	00a00613          	li	a2,10
    3c3c:	01c10513          	addi	a0,sp,28
    3c40:	01112623          	sw	a7,12(sp)
    3c44:	aa4ff0ef          	jal	2ee8 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    3c48:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    3c4c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    3c50:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    3c54:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    3c58:	ee0686e3          	beqz	a3,3b44 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    3c5c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    3c60:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3c64:	00d00513          	li	a0,13
    if (c == '\n') {
    3c68:	02b68263          	beq	a3,a1,3c8c <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3c6c:	00042783          	lw	a5,0(s0)
    3c70:	00c79713          	slli	a4,a5,0xc
    3c74:	fe075ce3          	bgez	a4,3c6c <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    3c78:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3c7c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3c80:	fff64683          	lbu	a3,-1(a2)
    3c84:	f80684e3          	beqz	a3,3c0c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    3c88:	feb692e3          	bne	a3,a1,3c6c <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3c8c:	00042783          	lw	a5,0(s0)
    3c90:	00c79713          	slli	a4,a5,0xc
    3c94:	fe075ce3          	bgez	a4,3c8c <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3c98:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3c9c:	fd1ff06f          	j	3c6c <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    3ca0:	00082683          	lw	a3,0(a6)
    3ca4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3ca8:	00042783          	lw	a5,0(s0)
    3cac:	00c79713          	slli	a4,a5,0xc
    3cb0:	fe075ce3          	bgez	a4,3ca8 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3cb4:	0ff6f793          	zext.b	a5,a3
    3cb8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    3cbc:	000a8593          	mv	a1,s5
          break;
    3cc0:	e85ff06f          	j	3b44 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    3cc4:	00082583          	lw	a1,0(a6)
    3cc8:	00480893          	addi	a7,a6,4
    3ccc:	00a00613          	li	a2,10
    3cd0:	01c10513          	addi	a0,sp,28
    3cd4:	01112623          	sw	a7,12(sp)
    3cd8:	a10ff0ef          	jal	2ee8 <neorv32_aux_itoa>
    3cdc:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    3ce0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    3ce4:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    3ce8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    3cec:	e4068ce3          	beqz	a3,3b44 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    3cf0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    3cf4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3cf8:	00d00513          	li	a0,13
    if (c == '\n') {
    3cfc:	02b68263          	beq	a3,a1,3d20 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3d00:	00042783          	lw	a5,0(s0)
    3d04:	00c79713          	slli	a4,a5,0xc
    3d08:	fe075ce3          	bgez	a4,3d00 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    3d0c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3d10:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3d14:	fff64683          	lbu	a3,-1(a2)
    3d18:	ee068ae3          	beqz	a3,3c0c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    3d1c:	feb692e3          	bne	a3,a1,3d00 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3d20:	00042783          	lw	a5,0(s0)
    3d24:	00c79713          	slli	a4,a5,0xc
    3d28:	fe075ce3          	bgez	a4,3d20 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3d2c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3d30:	fd1ff06f          	j	3d00 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    3d34:	00082783          	lw	a5,0(a6)
    3d38:	00480513          	addi	a0,a6,4
    3d3c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    3d40:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    3d44:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    3d48:	de068ee3          	beqz	a3,3b44 <neorv32_uart_vprintf+0x120>
    3d4c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    3d50:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3d54:	00d00813          	li	a6,13
    if (c == '\n') {
    3d58:	02b68663          	beq	a3,a1,3d84 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3d5c:	00042783          	lw	a5,0(s0)
    3d60:	00c79713          	slli	a4,a5,0xc
    3d64:	fe075ce3          	bgez	a4,3d5c <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3d68:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    3d6c:	00064683          	lbu	a3,0(a2)
    3d70:	00160613          	addi	a2,a2,1
    3d74:	fe0692e3          	bnez	a3,3d58 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    3d78:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    3d7c:	000a8593          	mv	a1,s5
    3d80:	dc5ff06f          	j	3b44 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3d84:	00042783          	lw	a5,0(s0)
    3d88:	00c79713          	slli	a4,a5,0xc
    3d8c:	fe075ce3          	bgez	a4,3d84 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3d90:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3d94:	fc9ff06f          	j	3d5c <neorv32_uart_vprintf+0x338>
    3d98:	00042783          	lw	a5,0(s0)
    3d9c:	00c79693          	slli	a3,a5,0xc
    3da0:	fe06dce3          	bgez	a3,3d98 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3da4:	00d00793          	li	a5,13
    3da8:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3dac:	dadff06f          	j	3b58 <neorv32_uart_vprintf+0x134>
            n = -n;
    3db0:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    3db4:	00042783          	lw	a5,0(s0)
    3db8:	00c79713          	slli	a4,a5,0xc
    3dbc:	fe075ce3          	bgez	a4,3db4 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    3dc0:	02d00793          	li	a5,45
    3dc4:	00f42223          	sw	a5,4(s0)
    3dc8:	e71ff06f          	j	3c38 <neorv32_uart_vprintf+0x214>

00003dcc <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3dcc:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    3dd0:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3dd4:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    3dd8:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    3ddc:	00112e23          	sw	ra,28(sp)
    3de0:	02d12623          	sw	a3,44(sp)
    3de4:	02e12823          	sw	a4,48(sp)
    3de8:	02f12a23          	sw	a5,52(sp)
    3dec:	03012c23          	sw	a6,56(sp)
    3df0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    3df4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    3df8:	c2dff0ef          	jal	3a24 <neorv32_uart_vprintf>
  va_end(args);
}
    3dfc:	01c12083          	lw	ra,28(sp)
    3e00:	04010113          	addi	sp,sp,64
    3e04:	00008067          	ret

00003e08 <strlen>:
    3e08:	00357793          	andi	a5,a0,3
    3e0c:	00050713          	mv	a4,a0
    3e10:	04079c63          	bnez	a5,3e68 <strlen+0x60>
    3e14:	7f7f86b7          	lui	a3,0x7f7f8
    3e18:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7eff7f>
    3e1c:	fff00593          	li	a1,-1
    3e20:	00072603          	lw	a2,0(a4)
    3e24:	00470713          	addi	a4,a4,4
    3e28:	00d677b3          	and	a5,a2,a3
    3e2c:	00d787b3          	add	a5,a5,a3
    3e30:	00c7e7b3          	or	a5,a5,a2
    3e34:	00d7e7b3          	or	a5,a5,a3
    3e38:	feb784e3          	beq	a5,a1,3e20 <strlen+0x18>
    3e3c:	ffc74683          	lbu	a3,-4(a4)
    3e40:	40a707b3          	sub	a5,a4,a0
    3e44:	04068463          	beqz	a3,3e8c <strlen+0x84>
    3e48:	ffd74683          	lbu	a3,-3(a4)
    3e4c:	02068c63          	beqz	a3,3e84 <strlen+0x7c>
    3e50:	ffe74503          	lbu	a0,-2(a4)
    3e54:	00a03533          	snez	a0,a0
    3e58:	00f50533          	add	a0,a0,a5
    3e5c:	ffe50513          	addi	a0,a0,-2
    3e60:	00008067          	ret
    3e64:	fa0688e3          	beqz	a3,3e14 <strlen+0xc>
    3e68:	00074783          	lbu	a5,0(a4)
    3e6c:	00170713          	addi	a4,a4,1
    3e70:	00377693          	andi	a3,a4,3
    3e74:	fe0798e3          	bnez	a5,3e64 <strlen+0x5c>
    3e78:	40a70733          	sub	a4,a4,a0
    3e7c:	fff70513          	addi	a0,a4,-1
    3e80:	00008067          	ret
    3e84:	ffd78513          	addi	a0,a5,-3
    3e88:	00008067          	ret
    3e8c:	ffc78513          	addi	a0,a5,-4
    3e90:	00008067          	ret
