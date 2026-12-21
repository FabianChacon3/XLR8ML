
C:\Users\Fabia\AppData\Local\Temp\afib-roofline-dmem_baseline-be7fc8221c\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x230>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	8e438393          	addi	t2,t2,-1820 # 2918 <__crt0_copy_data_src_begin>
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
     120:	00002417          	auipc	s0,0x2
     124:	25840413          	addi	s0,s0,600 # 2378 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	25048493          	addi	s1,s1,592 # 2378 <__fini_array_end>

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
     148:	51460613          	addi	a2,a2,1300 # 658 <main>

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
     184:	1f840413          	addi	s0,s0,504 # 2378 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	1f048493          	addi	s1,s1,496 # 2378 <__fini_array_end>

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

000001c0 <copy_words_min>:
}

#if (defined(AFIB_MINIMAL_BENCH) || defined(AFIB_SWEEP_BENCH)) && !defined(AFIB_HOST_CHECK)
static __attribute__((noinline, noclone)) void copy_words_min(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i)
     1c0:	02060063          	beqz	a2,1e0 <copy_words_min+0x20>
     1c4:	00261613          	slli	a2,a2,0x2
     1c8:	00c58733          	add	a4,a1,a2
        dst[i] = src[i];
     1cc:	0005a783          	lw	a5,0(a1)
    for (uint32_t i = 0; i < words; ++i)
     1d0:	00458593          	addi	a1,a1,4
     1d4:	00450513          	addi	a0,a0,4
        dst[i] = src[i];
     1d8:	fef52e23          	sw	a5,-4(a0)
    for (uint32_t i = 0; i < words; ++i)
     1dc:	fee598e3          	bne	a1,a4,1cc <copy_words_min+0xc>
}
     1e0:	00008067          	ret

000001e4 <conv1d_hw_min.constprop.0>:

static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     1e4:	fe010113          	addi	sp,sp,-32
                         act_tensor_t *out, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                         uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1e8:	ffe70813          	addi	a6,a4,-2
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     1ec:	00812c23          	sw	s0,24(sp)
     1f0:	00068413          	mv	s0,a3
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1f4:	00183693          	seqz	a3,a6
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     1f8:	01212823          	sw	s2,16(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1fc:	00c41813          	slli	a6,s0,0xc
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     200:	00070913          	mv	s2,a4
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     204:	00669693          	slli	a3,a3,0x6
     208:	00001737          	lui	a4,0x1
     20c:	0106e6b3          	or	a3,a3,a6
     210:	f0970713          	addi	a4,a4,-247 # f09 <main+0x8b1>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     214:	00912a23          	sw	s1,20(sp)
     218:	01312623          	sw	s3,12(sp)
     21c:	01412423          	sw	s4,8(sp)
     220:	01512223          	sw	s5,4(sp)
     224:	01612023          	sw	s6,0(sp)
     228:	00112e23          	sw	ra,28(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     22c:	f0000a37          	lui	s4,0xf0000
     230:	00e6e6b3          	or	a3,a3,a4
     234:	00da2623          	sw	a3,12(s4) # f000000c <__crt0_stack_top+0x6fff000c>
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     238:	0ec18813          	addi	a6,gp,236 # 800008ec <q_bias>
     23c:	00082703          	lw	a4,0(a6)
     240:	f0000e37          	lui	t3,0xf0000
     244:	40ee2023          	sw	a4,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     248:	0e018693          	addi	a3,gp,224 # 800008e0 <q_mult>
     24c:	0006a703          	lw	a4,0(a3)
     250:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     254:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     258:	44e32023          	sw	a4,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     25c:	0d418713          	addi	a4,gp,212 # 800008d4 <q_shift>
     260:	00072e83          	lw	t4,0(a4)
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     264:	00879793          	slli	a5,a5,0x8
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     268:	fff90993          	addi	s3,s2,-1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     26c:	41d00eb3          	neg	t4,t4
     270:	49d8a023          	sw	t4,1152(a7) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     274:	00482e83          	lw	t4,4(a6)
     278:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     27c:	f0000837          	lui	a6,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     280:	41d8a223          	sw	t4,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     284:	0046a683          	lw	a3,4(a3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     288:	00010eb7          	lui	t4,0x10
     28c:	f00e8e93          	addi	t4,t4,-256 # ff00 <__crt0_copy_data_src_begin+0xd5e8>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     290:	44d82223          	sw	a3,1092(a6) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     294:	00472683          	lw	a3,4(a4)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     298:	01d7f7b3          	and	a5,a5,t4
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     29c:	f0000737          	lui	a4,0xf0000
     2a0:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2a4:	007f0eb7          	lui	t4,0x7f0
     2a8:	01d7e7b3          	or	a5,a5,t4
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2ac:	48d72223          	sw	a3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     2b0:	00050b13          	mv	s6,a0
     2b4:	00060a93          	mv	s5,a2
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2b8:	008989b3          	add	s3,s3,s0
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2bc:	4cfa2023          	sw	a5,1216(s4)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     2c0:	01000613          	li	a2,16
     2c4:	f0001537          	lui	a0,0xf0001
     2c8:	ef9ff0ef          	jal	1c0 <copy_words_min>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2cc:	0329d4b3          	divu	s1,s3,s2
    __asm__ volatile ("fence" ::: "memory");
     2d0:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     2d4:	016a2823          	sw	s6,16(s4)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     2d8:	00591693          	slli	a3,s2,0x5
     2dc:	41268833          	sub	a6,a3,s2
     2e0:	80000e37          	lui	t3,0x80000
     2e4:	015a2a23          	sw	s5,20(s4)

    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     2e8:	00980813          	addi	a6,a6,9
     2ec:	00000893          	li	a7,0
     2f0:	00000593          	li	a1,0
     2f4:	ffee0e13          	addi	t3,t3,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
     2f8:	02000313          	li	t1,32
     2fc:	f0000637          	lui	a2,0xf0000
     300:	0929e463          	bltu	s3,s2,388 <conv1d_hw_min.constprop.0+0x1a4>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
     304:	00040793          	mv	a5,s0
     308:	00887463          	bgeu	a6,s0,310 <conv1d_hw_min.constprop.0+0x12c>
     30c:	00080793          	mv	a5,a6
        uint32_t input_words = 0;
        if (pushed_steps < need_end) {
     310:	00000513          	li	a0,0
     314:	02f8f263          	bgeu	a7,a5,338 <conv1d_hw_min.constprop.0+0x154>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     318:	00179793          	slli	a5,a5,0x1
     31c:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     320:	0018d893          	srli	a7,a7,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     324:	0027d513          	srli	a0,a5,0x2
            input_words = need_words - start_word;
     328:	41150533          	sub	a0,a0,a7
            pushed_steps = (need_words << 2) / c_in;
     32c:	0017d793          	srli	a5,a5,0x1
     330:	01c7f8b3          	and	a7,a5,t3
        }
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     334:	01451513          	slli	a0,a0,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     338:	40b487b3          	sub	a5,s1,a1
     33c:	00f37463          	bgeu	t1,a5,344 <conv1d_hw_min.constprop.0+0x160>
     340:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     344:	00859713          	slli	a4,a1,0x8
     348:	00a76733          	or	a4,a4,a0
     34c:	01a79793          	slli	a5,a5,0x1a
     350:	00e7e7b3          	or	a5,a5,a4
     354:	0077e793          	ori	a5,a5,7
     358:	00001737          	lui	a4,0x1
     35c:	00f62023          	sw	a5,0(a2) # f0000000 <__crt0_stack_top+0x6fff0000>
     360:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
     364:	0080006f          	j	36c <conv1d_hw_min.constprop.0+0x188>
        uint32_t polls = 0, status = 0;
        do {
            status = regs[REG_STATUS];
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     368:	04070863          	beqz	a4,3b8 <conv1d_hw_min.constprop.0+0x1d4>
            status = regs[REG_STATUS];
     36c:	00462783          	lw	a5,4(a2)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     370:	fff70713          	addi	a4,a4,-1
     374:	0017f793          	andi	a5,a5,1
     378:	fe0788e3          	beqz	a5,368 <conv1d_hw_min.constprop.0+0x184>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     37c:	02058593          	addi	a1,a1,32
     380:	00d80833          	add	a6,a6,a3
     384:	f895e0e3          	bltu	a1,s1,304 <conv1d_hw_min.constprop.0+0x120>
        if ((status & 1U) == 0U) return 1;
    }
    __asm__ volatile ("fence" ::: "memory");
     388:	0ff0000f          	fence
    return 0;
     38c:	00000513          	li	a0,0
}
     390:	01c12083          	lw	ra,28(sp)
     394:	01812403          	lw	s0,24(sp)
     398:	01412483          	lw	s1,20(sp)
     39c:	01012903          	lw	s2,16(sp)
     3a0:	00c12983          	lw	s3,12(sp)
     3a4:	00812a03          	lw	s4,8(sp)
     3a8:	00412a83          	lw	s5,4(sp)
     3ac:	00012b03          	lw	s6,0(sp)
     3b0:	02010113          	addi	sp,sp,32
     3b4:	00008067          	ret
        if ((status & 1U) == 0U) return 1;
     3b8:	00100513          	li	a0,1
     3bc:	fd5ff06f          	j	390 <conv1d_hw_min.constprop.0+0x1ac>

000003c0 <dense_3.constprop.0>:
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     3c0:	fe010113          	addi	sp,sp,-32
    for (uint32_t c = 0; c < 3U; ++c) {
     3c4:	000012b7          	lui	t0,0x1
     3c8:	80001337          	lui	t1,0x80001
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     3cc:	00812e23          	sw	s0,28(sp)
     3d0:	00912c23          	sw	s1,24(sp)
     3d4:	01212a23          	sw	s2,20(sp)
     3d8:	01312823          	sw	s3,16(sp)
     3dc:	01412623          	sw	s4,12(sp)
     3e0:	0ec18f13          	addi	t5,gp,236 # 800008ec <q_bias>
     3e4:	0e018e93          	addi	t4,gp,224 # 800008e0 <q_mult>
     3e8:	0d418e13          	addi	t3,gp,212 # 800008d4 <q_shift>
     3ec:	8f830313          	addi	t1,t1,-1800 # 800008f8 <w_buf>
     3f0:	00000f93          	li	t6,0
     3f4:	40250893          	addi	a7,a0,1026 # f0001402 <__crt0_stack_top+0x6fff1402>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     3f8:	400004b7          	lui	s1,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     3fc:	00100413          	li	s0,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     400:	f8000393          	li	t2,-128
     404:	07f00913          	li	s2,127
    for (uint32_t c = 0; c < 3U; ++c) {
     408:	c0628293          	addi	t0,t0,-1018 # c06 <main+0x5ae>
        for (uint32_t i = 0; i < flat_len; ++i)
     40c:	00050793          	mv	a5,a0
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     410:	00030693          	mv	a3,t1
        int32_t sum = 0;
     414:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
     418:	00078703          	lb	a4,0(a5)
     41c:	00068803          	lb	a6,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
     420:	00178793          	addi	a5,a5,1
     424:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
     428:	03070733          	mul	a4,a4,a6
     42c:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
     430:	fef894e3          	bne	a7,a5,418 <dense_3.constprop.0+0x58>
    const int32_t corrected = raw + q_bias[ch];
     434:	000f2703          	lw	a4,0(t5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     438:	000ea783          	lw	a5,0(t4) # 7f0000 <__neorv32_ram_size+0x7e0000>
    const uint32_t shift = q_shift[ch];
     43c:	000e2983          	lw	s3,0(t3)
    const int32_t corrected = raw + q_bias[ch];
     440:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     444:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     448:	01341a33          	sll	s4,s0,s3
     44c:	fffa0a13          	addi	s4,s4,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     450:	001a5693          	srli	a3,s4,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     454:	f8000813          	li	a6,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
     458:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     45c:	009707b3          	add	a5,a4,s1
     460:	00e7b733          	sltu	a4,a5,a4
     464:	01f7d793          	srli	a5,a5,0x1f
     468:	00c70733          	add	a4,a4,a2
     46c:	00171713          	slli	a4,a4,0x1
     470:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     474:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     478:	00fa7a33          	and	s4,s4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     47c:	00e68733          	add	a4,a3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     480:	01473733          	sltu	a4,a4,s4
     484:	4137d7b3          	sra	a5,a5,s3
     488:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     48c:	0077ca63          	blt	a5,t2,4a0 <dense_3.constprop.0+0xe0>
     490:	07f00813          	li	a6,127
     494:	00f94663          	blt	s2,a5,4a0 <dense_3.constprop.0+0xe0>
     498:	01879813          	slli	a6,a5,0x18
     49c:	41885813          	srai	a6,a6,0x18
        out[c] = requant_sample(sum, c, -128);
     4a0:	01058023          	sb	a6,0(a1)
    for (uint32_t c = 0; c < 3U; ++c) {
     4a4:	402f8f93          	addi	t6,t6,1026
     4a8:	00158593          	addi	a1,a1,1
     4ac:	004f0f13          	addi	t5,t5,4
     4b0:	004e8e93          	addi	t4,t4,4
     4b4:	004e0e13          	addi	t3,t3,4
     4b8:	40230313          	addi	t1,t1,1026
     4bc:	f45f98e3          	bne	t6,t0,40c <dense_3.constprop.0+0x4c>
}
     4c0:	01c12403          	lw	s0,28(sp)
     4c4:	01812483          	lw	s1,24(sp)
     4c8:	01412903          	lw	s2,20(sp)
     4cc:	01012983          	lw	s3,16(sp)
     4d0:	00c12a03          	lw	s4,12(sp)
     4d4:	02010113          	addi	sp,sp,32
     4d8:	00008067          	ret

000004dc <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4dc:	00052603          	lw	a2,0(a0)
     4e0:	00196737          	lui	a4,0x196
     4e4:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18660d>
     4e8:	02e60633          	mul	a2,a2,a4
     4ec:	3c6ef7b7          	lui	a5,0x3c6ef
     4f0:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4f4:	0ec18313          	addi	t1,gp,236 # 800008ec <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     4f8:	40000e37          	lui	t3,0x40000
     4fc:	fffe0693          	addi	a3,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     500:	0e018893          	addi	a7,gp,224 # 800008e0 <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     504:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     508:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     50c:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     510:	80058613          	addi	a2,a1,-2048
     514:	00c32023          	sw	a2,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     518:	00052603          	lw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     51c:	0d418813          	addi	a6,gp,212 # 800008d4 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     520:	02e60633          	mul	a2,a2,a4
     524:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     528:	00d675b3          	and	a1,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     52c:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     530:	01c5e633          	or	a2,a1,t3
     534:	00c8a023          	sw	a2,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     538:	00052603          	lw	a2,0(a0)
     53c:	02e60633          	mul	a2,a2,a4
     540:	00f60633          	add	a2,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     544:	01865593          	srli	a1,a2,0x18
     548:	0075f593          	andi	a1,a1,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     54c:	00c52023          	sw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     550:	00558613          	addi	a2,a1,5
     554:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     558:	00052603          	lw	a2,0(a0)
     55c:	02e60633          	mul	a2,a2,a4
     560:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     564:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     568:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     56c:	80058613          	addi	a2,a1,-2048
     570:	00c32223          	sw	a2,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     574:	00052603          	lw	a2,0(a0)
     578:	02e60633          	mul	a2,a2,a4
     57c:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     580:	00d676b3          	and	a3,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     584:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     588:	01c6e6b3          	or	a3,a3,t3
     58c:	00d8a223          	sw	a3,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     590:	00052683          	lw	a3,0(a0)
     594:	02e68733          	mul	a4,a3,a4
     598:	00f707b3          	add	a5,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     59c:	0187d713          	srli	a4,a5,0x18
     5a0:	00777713          	andi	a4,a4,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5a4:	00f52023          	sw	a5,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5a8:	00570793          	addi	a5,a4,5
     5ac:	00f82223          	sw	a5,4(a6)
}
     5b0:	00008067          	ret

000005b4 <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     5b4:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
     5b8:	0006a783          	lw	a5,0(a3)
     5bc:	f0000337          	lui	t1,0xf0000
     5c0:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5c4:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
     5c8:	00072783          	lw	a5,0(a4)
     5cc:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5d0:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5d4:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5d8:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
     5dc:	0007ae03          	lw	t3,0(a5)
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     5e0:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5e4:	41c00e33          	neg	t3,t3
     5e8:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     5ec:	0046ae03          	lw	t3,4(a3)
     5f0:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5f4:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     5f8:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5fc:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     600:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     604:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     608:	0047a783          	lw	a5,4(a5)
     60c:	40f00e33          	neg	t3,a5
     610:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     614:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     618:	007f0737          	lui	a4,0x7f0
     61c:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     620:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     624:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     628:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     62c:	00001737          	lui	a4,0x1
     630:	12c7a623          	sw	a2,300(a5)
     634:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
     638:	0080006f          	j	640 <preact_relu_dmem_min.constprop.0.isra.0+0x8c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     63c:	00070a63          	beqz	a4,650 <preact_relu_dmem_min.constprop.0.isra.0+0x9c>
        status = regs[REG_VDMEM_CTRL];
     640:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     644:	fff70713          	addi	a4,a4,-1
     648:	0017f793          	andi	a5,a5,1
     64c:	fe0788e3          	beqz	a5,63c <preact_relu_dmem_min.constprop.0.isra.0+0x88>
    __asm__ volatile ("fence" ::: "memory");
     650:	0ff0000f          	fence
}
     654:	00008067          	ret

00000658 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     658:	f8010113          	addi	sp,sp,-128
     65c:	06112e23          	sw	ra,124(sp)
     660:	06812c23          	sw	s0,120(sp)
     664:	06912a23          	sw	s1,116(sp)
     668:	07212823          	sw	s2,112(sp)
     66c:	07312623          	sw	s3,108(sp)
     670:	07412423          	sw	s4,104(sp)
     674:	07512223          	sw	s5,100(sp)
     678:	07612023          	sw	s6,96(sp)
     67c:	05712e23          	sw	s7,92(sp)
     680:	05812c23          	sw	s8,88(sp)
     684:	05912a23          	sw	s9,84(sp)
     688:	05a12823          	sw	s10,80(sp)
     68c:	05b12623          	sw	s11,76(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     690:	6f8010ef          	jal	1d88 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     694:	000055b7          	lui	a1,0x5
     698:	00000613          	li	a2,0
     69c:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x21e8>
     6a0:	fff50537          	lui	a0,0xfff50
     6a4:	798010ef          	jal	1e3c <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     6a8:	00100793          	li	a5,1
     6ac:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     6b0:	80003937          	lui	s2,0x80003
     6b4:	00001637          	lui	a2,0x1
     6b8:	80160613          	addi	a2,a2,-2047 # 801 <main+0x1a9>
     6bc:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6c0:	00196537          	lui	a0,0x196
     6c4:	3c6ef5b7          	lui	a1,0x3c6ef
     6c8:	50890713          	addi	a4,s2,1288 # 80003508 <buf0>
     6cc:	00c70633          	add	a2,a4,a2
     6d0:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     6d4:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     6d8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     6dc:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     6e0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6e4:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     6e8:	0187d693          	srli	a3,a5,0x18
     6ec:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     6f0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     6f4:	fee614e3          	bne	a2,a4,6dc <main+0x84>
     6f8:	800009b7          	lui	s3,0x80000
     6fc:	41498c93          	addi	s9,s3,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     700:	001965b7          	lui	a1,0x196
     704:	3c6ef637          	lui	a2,0x3c6ef
     708:	020c8513          	addi	a0,s9,32
    for (uint32_t i = 0; i < count; ++i)
     70c:	41498713          	addi	a4,s3,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     710:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     714:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     718:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     71c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     720:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     724:	0187d693          	srli	a3,a5,0x18
     728:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     72c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     730:	fee514e3          	bne	a0,a4,718 <main+0xc0>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     734:	03c10513          	addi	a0,sp,60
     738:	02f12e23          	sw	a5,60(sp)
     73c:	da1ff0ef          	jal	4dc <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     740:	0ec18c13          	addi	s8,gp,236 # 800008ec <q_bias>
     744:	0e018b93          	addi	s7,gp,224 # 800008e0 <q_mult>
     748:	0d418b13          	addi	s6,gp,212 # 800008d4 <q_shift>
     74c:	0e01ae03          	lw	t3,224(gp) # 800008e0 <q_mult>
     750:	004ba303          	lw	t1,4(s7)
     754:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     758:	0ec1af03          	lw	t5,236(gp) # 800008ec <q_bias>
     75c:	004c2e83          	lw	t4,4(s8)
     760:	004b2683          	lw	a3,4(s6)
     764:	80000537          	lui	a0,0x80000
     768:	03c12783          	lw	a5,60(sp)
     76c:	00050713          	mv	a4,a0
     770:	00050a13          	mv	s4,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     774:	001965b7          	lui	a1,0x196
     778:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     77c:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     780:	01e52023          	sw	t5,0(a0) # 80000000 <min_qparams.0>
     784:	01c72623          	sw	t3,12(a4)
     788:	00672823          	sw	t1,16(a4)
     78c:	01072c23          	sw	a6,24(a4)
     790:	00050a93          	mv	s5,a0
     794:	01d72223          	sw	t4,4(a4)
     798:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     79c:	080c8813          	addi	a6,s9,128
     7a0:	048a0e13          	addi	t3,s4,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7a4:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7a8:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     7ac:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7b0:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     7b4:	fc080713          	addi	a4,a6,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7b8:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     7bc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7c0:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     7c4:	0187d693          	srli	a3,a5,0x18
     7c8:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     7cc:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     7d0:	fee814e3          	bne	a6,a4,7b8 <main+0x160>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7d4:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     7d8:	02450513          	addi	a0,a0,36
     7dc:	04080813          	addi	a6,a6,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7e0:	00c787b3          	add	a5,a5,a2
     7e4:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     7e8:	0147d793          	srli	a5,a5,0x14
     7ec:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7f0:	00f52023          	sw	a5,0(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7f4:	00c70733          	add	a4,a4,a2
     7f8:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7fc:	00677733          	and	a4,a4,t1
     800:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     804:	00e52623          	sw	a4,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     808:	00c787b3          	add	a5,a5,a2
     80c:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     810:	0187d793          	srli	a5,a5,0x18
     814:	0077f793          	andi	a5,a5,7
     818:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     81c:	00f52c23          	sw	a5,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     820:	00c707b3          	add	a5,a4,a2
     824:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     828:	0147d793          	srli	a5,a5,0x14
     82c:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     830:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     834:	00c70733          	add	a4,a4,a2
     838:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     83c:	00677733          	and	a4,a4,t1
     840:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     844:	00e52823          	sw	a4,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     848:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     84c:	0187d713          	srli	a4,a5,0x18
     850:	00777713          	andi	a4,a4,7
     854:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     858:	00e52e23          	sw	a4,28(a0)
        for (uint32_t k = 0; k < 2U; ++k) {
     85c:	f4ae1ce3          	bne	t3,a0,7b4 <main+0x15c>
     860:	100c8c93          	addi	s9,s9,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     864:	001966b7          	lui	a3,0x196
     868:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     86c:	40000fb7          	lui	t6,0x40000
     870:	80000f37          	lui	t5,0x80000
        for (uint32_t k = 0; k < 2U; ++k) {
     874:	00300093          	li	ra,3
     878:	01912223          	sw	s9,4(sp)
     87c:	000c8593          	mv	a1,s9
     880:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     884:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     888:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     88c:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     890:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     894:	01300d93          	li	s11,19
     898:	00008c93          	mv	s9,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     89c:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8a0:	00058513          	mv	a0,a1
     8a4:	000f0393          	mv	t2,t5
     8a8:	00200093          	li	ra,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8ac:	00e787b3          	add	a5,a5,a4
     8b0:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8b4:	0147d793          	srli	a5,a5,0x14
     8b8:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8bc:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8c0:	00e60633          	add	a2,a2,a4
     8c4:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8c8:	00567633          	and	a2,a2,t0
     8cc:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8d0:	00cf2623          	sw	a2,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8d4:	00e787b3          	add	a5,a5,a4
     8d8:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8dc:	0187d793          	srli	a5,a5,0x18
     8e0:	0077f793          	andi	a5,a5,7
     8e4:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8e8:	00ff2c23          	sw	a5,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8ec:	00e607b3          	add	a5,a2,a4
     8f0:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8f4:	0147d793          	srli	a5,a5,0x14
     8f8:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8fc:	00ff2223          	sw	a5,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     900:	00e60633          	add	a2,a2,a4
     904:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     908:	00567633          	and	a2,a2,t0
     90c:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     910:	00cf2823          	sw	a2,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     914:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     918:	0187d613          	srli	a2,a5,0x18
     91c:	00767613          	andi	a2,a2,7
     920:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     924:	00cf2e23          	sw	a2,28(t5)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     928:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     92c:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     930:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     934:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     938:	0187d813          	srli	a6,a5,0x18
     93c:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     940:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     944:	fec514e3          	bne	a0,a2,92c <main+0x2d4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     948:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     94c:	02438393          	addi	t2,t2,36
     950:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     954:	00ee0e33          	add	t3,t3,a4
     958:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     95c:	014e5e13          	srli	t3,t3,0x14
     960:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     964:	01c3a023          	sw	t3,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     968:	00e30333          	add	t1,t1,a4
     96c:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     970:	00537333          	and	t1,t1,t0
     974:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     978:	0063a623          	sw	t1,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     97c:	00e787b3          	add	a5,a5,a4
     980:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     984:	0187d613          	srli	a2,a5,0x18
     988:	00767613          	andi	a2,a2,7
     98c:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     990:	00c3ac23          	sw	a2,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     994:	00e888b3          	add	a7,a7,a4
     998:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     99c:	0148d893          	srli	a7,a7,0x14
     9a0:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9a4:	0113a223          	sw	a7,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9a8:	00e80833          	add	a6,a6,a4
     9ac:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9b0:	00587833          	and	a6,a6,t0
     9b4:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9b8:	0103a823          	sw	a6,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9bc:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9c0:	0187de93          	srli	t4,a5,0x18
     9c4:	007efe93          	andi	t4,t4,7
     9c8:	005e8e93          	addi	t4,t4,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9cc:	01d3ae23          	sw	t4,28(t2)
            for (uint32_t k = 0; k < 2U; ++k) {
     9d0:	01a08663          	beq	ra,s10,9dc <main+0x384>
     9d4:	00100093          	li	ra,1
     9d8:	f51ff06f          	j	928 <main+0x2d0>
     9dc:	002c8c93          	addi	s9,s9,2
        for (uint32_t b = 0; b < 8U; ++b) {
     9e0:	06cf0f13          	addi	t5,t5,108
     9e4:	08058593          	addi	a1,a1,128
     9e8:	ebbc9ae3          	bne	s9,s11,89c <main+0x244>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     9ec:	03c10513          	addi	a0,sp,60
     9f0:	01cc2023          	sw	t3,0(s8)
     9f4:	006ba023          	sw	t1,0(s7)
     9f8:	00cb2023          	sw	a2,0(s6)
     9fc:	011c2223          	sw	a7,4(s8)
     a00:	010ba223          	sw	a6,4(s7)
     a04:	02f12e23          	sw	a5,60(sp)
     a08:	01db2223          	sw	t4,4(s6)
     a0c:	ad1ff0ef          	jal	4dc <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a10:	0ec1ae83          	lw	t4,236(gp) # 800008ec <q_bias>
     a14:	004c2e03          	lw	t3,4(s8)
     a18:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
     a1c:	004ba883          	lw	a7,4(s7)
     a20:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     a24:	004b2683          	lw	a3,4(s6)
     a28:	00001537          	lui	a0,0x1
     a2c:	80001737          	lui	a4,0x80001
     a30:	03c12783          	lw	a5,60(sp)
     a34:	8f870713          	addi	a4,a4,-1800 # 800008f8 <w_buf>
     a38:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x5ae>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a3c:	00196637          	lui	a2,0x196
     a40:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a44:	3ddaa623          	sw	t4,972(s5)
     a48:	3dcaa823          	sw	t3,976(s5)
     a4c:	3c6aac23          	sw	t1,984(s5)
     a50:	3d1aae23          	sw	a7,988(s5)
     a54:	3f0aa223          	sw	a6,996(s5)
     a58:	3edaa423          	sw	a3,1000(s5)
    for (uint32_t i = 0; i < count; ++i)
     a5c:	00a70533          	add	a0,a4,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a60:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     a64:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     a68:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     a6c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a70:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a74:	0187d693          	srli	a3,a5,0x18
     a78:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     a7c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     a80:	fee514e3          	bne	a0,a4,a68 <main+0x410>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a84:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a88:	40000737          	lui	a4,0x40000
     a8c:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a90:	00b787b3          	add	a5,a5,a1
     a94:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a98:	0147d793          	srli	a5,a5,0x14
     a9c:	80078793          	addi	a5,a5,-2048
     aa0:	00fc2023          	sw	a5,0(s8)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     aa4:	3efaa823          	sw	a5,1008(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aa8:	00b50533          	add	a0,a0,a1
     aac:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ab0:	00d57533          	and	a0,a0,a3
     ab4:	00e56533          	or	a0,a0,a4
     ab8:	00aba023          	sw	a0,0(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     abc:	3eaaae23          	sw	a0,1020(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ac0:	00b787b3          	add	a5,a5,a1
     ac4:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ac8:	0187d793          	srli	a5,a5,0x18
     acc:	0077f793          	andi	a5,a5,7
     ad0:	00578793          	addi	a5,a5,5
     ad4:	00fb2023          	sw	a5,0(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ad8:	40faa423          	sw	a5,1032(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     adc:	00b507b3          	add	a5,a0,a1
     ae0:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     ae4:	0147d793          	srli	a5,a5,0x14
     ae8:	80078793          	addi	a5,a5,-2048
     aec:	00fc2223          	sw	a5,4(s8)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     af0:	3efaaa23          	sw	a5,1012(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     af4:	00b50533          	add	a0,a0,a1
     af8:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     afc:	00d57533          	and	a0,a0,a3
     b00:	00e56533          	or	a0,a0,a4
     b04:	00aba223          	sw	a0,4(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b08:	40aaa023          	sw	a0,1024(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b0c:	00b787b3          	add	a5,a5,a1
     b10:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b14:	0187d793          	srli	a5,a5,0x18
     b18:	0077f793          	andi	a5,a5,7
     b1c:	00578793          	addi	a5,a5,5
     b20:	00fb2223          	sw	a5,4(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b24:	40faa623          	sw	a5,1036(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b28:	00b507b3          	add	a5,a0,a1
     b2c:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b30:	0147d793          	srli	a5,a5,0x14
     b34:	80078793          	addi	a5,a5,-2048
     b38:	00fc2423          	sw	a5,8(s8)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b3c:	3efaac23          	sw	a5,1016(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b40:	00b50533          	add	a0,a0,a1
     b44:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b48:	00d57533          	and	a0,a0,a3
     b4c:	00e56733          	or	a4,a0,a4
     b50:	00eba423          	sw	a4,8(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b54:	40eaa223          	sw	a4,1028(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b58:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b5c:	0187d713          	srli	a4,a5,0x18
     b60:	00777713          	andi	a4,a4,7
     b64:	00570713          	addi	a4,a4,5
     b68:	00eb2423          	sw	a4,8(s6)
    for (uint32_t c = 0; c < ch; ++c) {
     b6c:	02f12e23          	sw	a5,60(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b70:	40eaa823          	sw	a4,1040(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b74:	b00027f3          	csrr	a5,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     b78:	000aa683          	lw	a3,0(s5)
     b7c:	00caa803          	lw	a6,12(s5)
     b80:	018aa503          	lw	a0,24(s5)
     b84:	010aa603          	lw	a2,16(s5)
     b88:	004aa583          	lw	a1,4(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b8c:	02f12423          	sw	a5,40(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     b90:	00802737          	lui	a4,0x802
    LOAD_MIN_QP(qi, 2U); ++qi;
     b94:	01caa783          	lw	a5,28(s5)
     b98:	0f01a023          	sw	a6,224(gp) # 800008e0 <q_mult>
     b9c:	0ca1aa23          	sw	a0,212(gp) # 800008d4 <q_shift>
     ba0:	00dc2023          	sw	a3,0(s8)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ba4:	f0000d37          	lui	s10,0xf0000
     ba8:	f0870713          	addi	a4,a4,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
     bac:	00ed2623          	sw	a4,12(s10) # f000000c <__crt0_stack_top+0x6fff000c>
    LOAD_MIN_QP(qi, 2U); ++qi;
     bb0:	00bc2223          	sw	a1,4(s8)
     bb4:	00cba223          	sw	a2,4(s7)
     bb8:	00fb2223          	sw	a5,4(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     bbc:	f0000337          	lui	t1,0xf0000
     bc0:	40d32023          	sw	a3,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     bc4:	000ba683          	lw	a3,0(s7)
     bc8:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bcc:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     bd0:	44d8a023          	sw	a3,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bd4:	000b2683          	lw	a3,0(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     bd8:	f0000837          	lui	a6,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bdc:	40f007b3          	neg	a5,a5
     be0:	40d006b3          	neg	a3,a3
     be4:	48d72023          	sw	a3,1152(a4) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     be8:	40b82223          	sw	a1,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     bec:	f00006b7          	lui	a3,0xf0000
     bf0:	44c6a223          	sw	a2,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bf4:	f0000737          	lui	a4,0xf0000
     bf8:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     bfc:	007f07b7          	lui	a5,0x7f0
     c00:	4cfd2023          	sw	a5,1216(s10)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     c04:	00800613          	li	a2,8
     c08:	41498593          	addi	a1,s3,1044
     c0c:	f0001537          	lui	a0,0xf0001
     c10:	db0ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     c14:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     c18:	800037b7          	lui	a5,0x80003
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     c1c:	80002cb7          	lui	s9,0x80002
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     c20:	50878793          	addi	a5,a5,1288 # 80003508 <buf0>
     c24:	00fd2823          	sw	a5,16(s10)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     c28:	504c8d93          	addi	s11,s9,1284 # 80002504 <buf1>
        if (need_end > len_in) need_end = len_in;
     c2c:	00001537          	lui	a0,0x1
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     c30:	00001837          	lui	a6,0x1
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     c34:	01bd2a23          	sw	s11,20(s10)
    uint32_t pushed_steps = 0;
     c38:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     c3c:	00000613          	li	a2,0
        if (need_end > len_in) need_end = len_in;
     c40:	80150513          	addi	a0,a0,-2047 # 801 <main+0x1a9>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     c44:	02000893          	li	a7,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     c48:	f00006b7          	lui	a3,0xf0000
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     c4c:	82080813          	addi	a6,a6,-2016 # 820 <main+0x1c8>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     c50:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     c54:	00f57463          	bgeu	a0,a5,c5c <main+0x604>
     c58:	00050793          	mv	a5,a0
        if (pushed_steps < need_end) {
     c5c:	00000313          	li	t1,0
     c60:	00f5fe63          	bgeu	a1,a5,c7c <main+0x624>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     c64:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     c68:	0025d593          	srli	a1,a1,0x2
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     c6c:	0027d313          	srli	t1,a5,0x2
            input_words = need_words - start_word;
     c70:	40b30333          	sub	t1,t1,a1
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     c74:	01431313          	slli	t1,t1,0x14
            pushed_steps = (need_words << 2) / c_in;
     c78:	ffc7f593          	andi	a1,a5,-4
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     c7c:	40c507b3          	sub	a5,a0,a2
     c80:	00f8f463          	bgeu	a7,a5,c88 <main+0x630>
     c84:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     c88:	00861713          	slli	a4,a2,0x8
     c8c:	00676733          	or	a4,a4,t1
     c90:	01a79793          	slli	a5,a5,0x1a
     c94:	00e7e7b3          	or	a5,a5,a4
     c98:	0077e793          	ori	a5,a5,7
     c9c:	00001737          	lui	a4,0x1
     ca0:	00f6a023          	sw	a5,0(a3) # f0000000 <__crt0_stack_top+0x6fff0000>
     ca4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
     ca8:	0080006f          	j	cb0 <main+0x658>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     cac:	58070e63          	beqz	a4,1248 <main+0xbf0>
            status = regs[REG_STATUS];
     cb0:	0046a783          	lw	a5,4(a3)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     cb4:	fff70713          	addi	a4,a4,-1
     cb8:	0017f793          	andi	a5,a5,1
     cbc:	fe0788e3          	beqz	a5,cac <main+0x654>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     cc0:	02060613          	addi	a2,a2,32
     cc4:	f90616e3          	bne	a2,a6,c50 <main+0x5f8>
    __asm__ volatile ("fence" ::: "memory");
     cc8:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     ccc:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cd0:	800019b7          	lui	s3,0x80001
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     cd4:	13b6a023          	sw	s11,288(a3)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cd8:	50098793          	addi	a5,s3,1280 # 80001500 <buf_skip>
     cdc:	00078713          	mv	a4,a5
     ce0:	00f12623          	sw	a5,12(sp)
    regs[REG_VDMEM_CTRL] = ctrl;
     ce4:	000807b7          	lui	a5,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     ce8:	12e6a423          	sw	a4,296(a3)
    regs[REG_VDMEM_CTRL] = ctrl;
     cec:	10a78793          	addi	a5,a5,266 # 8010a <__neorv32_ram_size+0x7010a>
     cf0:	00001737          	lui	a4,0x1
     cf4:	12f6a623          	sw	a5,300(a3)
     cf8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
        status = regs[REG_VDMEM_CTRL];
     cfc:	f00006b7          	lui	a3,0xf0000
     d00:	0080006f          	j	d08 <main+0x6b0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d04:	00070a63          	beqz	a4,d18 <main+0x6c0>
        status = regs[REG_VDMEM_CTRL];
     d08:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d0c:	fff70713          	addi	a4,a4,-1
     d10:	0017f793          	andi	a5,a5,1
     d14:	fe0788e3          	beqz	a5,d04 <main+0x6ac>
    __asm__ volatile ("fence" ::: "memory");
     d18:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     d1c:	028aae83          	lw	t4,40(s5)
     d20:	030aae03          	lw	t3,48(s5)
     d24:	034aa303          	lw	t1,52(s5)
     d28:	03caa883          	lw	a7,60(s5)
     d2c:	040aa803          	lw	a6,64(s5)
     d30:	024aaf03          	lw	t5,36(s5)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d34:	000016b7          	lui	a3,0x1
     d38:	800005b7          	lui	a1,0x80000
     d3c:	00000793          	li	a5,0
     d40:	00100713          	li	a4,1
     d44:	80168693          	addi	a3,a3,-2047 # 801 <main+0x1a9>
     d48:	50890613          	addi	a2,s2,1288
     d4c:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     d50:	504c8513          	addi	a0,s9,1284
    LOAD_MIN_QP(qi, 2U); ++qi;
     d54:	0fe1a623          	sw	t5,236(gp) # 800008ec <q_bias>
     d58:	01dc2223          	sw	t4,4(s8)
     d5c:	0fc1a023          	sw	t3,224(gp) # 800008e0 <q_mult>
     d60:	006ba223          	sw	t1,4(s7)
     d64:	0d11aa23          	sw	a7,212(gp) # 800008d4 <q_shift>
     d68:	010b2223          	sw	a6,4(s6)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d6c:	c78ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     d70:	4e051463          	bnez	a0,1258 <main+0xc00>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     d74:	04caae83          	lw	t4,76(s5)
     d78:	054aae03          	lw	t3,84(s5)
     d7c:	058aa303          	lw	t1,88(s5)
     d80:	060aa883          	lw	a7,96(s5)
     d84:	064aa803          	lw	a6,100(s5)
     d88:	048aaf03          	lw	t5,72(s5)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     d8c:	000016b7          	lui	a3,0x1
     d90:	50890513          	addi	a0,s2,1288
     d94:	f8000793          	li	a5,-128
     d98:	00200713          	li	a4,2
     d9c:	80168693          	addi	a3,a3,-2047 # 801 <main+0x1a9>
     da0:	504c8613          	addi	a2,s9,1284
     da4:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
    LOAD_MIN_QP(qi, 2U); ++qi;
     da8:	0fe1a623          	sw	t5,236(gp) # 800008ec <q_bias>
     dac:	01dc2223          	sw	t4,4(s8)
     db0:	0fc1a023          	sw	t3,224(gp) # 800008e0 <q_mult>
     db4:	006ba223          	sw	t1,4(s7)
     db8:	0d11aa23          	sw	a7,212(gp) # 800008d4 <q_shift>
     dbc:	010b2223          	sw	a6,4(s6)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     dc0:	c24ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     dc4:	00050913          	mv	s2,a0
     dc8:	48051863          	bnez	a0,1258 <main+0xc00>
    __asm__ volatile ("fence" ::: "memory");
     dcc:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     dd0:	00c12703          	lw	a4,12(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     dd4:	f00007b7          	lui	a5,0xf0000
     dd8:	13b7a023          	sw	s11,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     ddc:	12e7a223          	sw	a4,292(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     de0:	80003737          	lui	a4,0x80003
     de4:	50870713          	addi	a4,a4,1288 # 80003508 <buf0>
    regs[REG_VDMEM_CTRL] = ctrl;
     de8:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     dec:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     df0:	20168693          	addi	a3,a3,513 # 80201 <__neorv32_ram_size+0x70201>
     df4:	00001737          	lui	a4,0x1
     df8:	12d7a623          	sw	a3,300(a5)
     dfc:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
        status = regs[REG_VDMEM_CTRL];
     e00:	f00006b7          	lui	a3,0xf0000
     e04:	0080006f          	j	e0c <main+0x7b4>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e08:	00070a63          	beqz	a4,e1c <main+0x7c4>
        status = regs[REG_VDMEM_CTRL];
     e0c:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e10:	fff70713          	addi	a4,a4,-1
     e14:	0017f793          	andi	a5,a5,1
     e18:	fe0788e3          	beqz	a5,e08 <main+0x7b0>
    __asm__ volatile ("fence" ::: "memory");
     e1c:	0ff0000f          	fence
     e20:	00300793          	li	a5,3
            pushed_steps = (need_words << 2) / c_in;
     e24:	80000cb7          	lui	s9,0x80000
    __asm__ volatile ("fence" ::: "memory");
     e28:	40100713          	li	a4,1025
            pushed_steps = (need_words << 2) / c_in;
     e2c:	ffec8c93          	addi	s9,s9,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     e30:	000013b7          	lui	t2,0x1
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e34:	f0000fb7          	lui	t6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e38:	f0000f37          	lui	t5,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e3c:	f00002b7          	lui	t0,0xf0000
    __asm__ volatile ("fence" ::: "memory");
     e40:	00f12423          	sw	a5,8(sp)
     e44:	800037b7          	lui	a5,0x80003
     e48:	000d8993          	mv	s3,s11
     e4c:	50878d13          	addi	s10,a5,1288 # 80003508 <buf0>
     e50:	000a0693          	mv	a3,s4
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     e54:	f0938393          	addi	t2,t2,-247 # f09 <main+0x8b1>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e58:	400f8f93          	addi	t6,t6,1024 # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e5c:	440f0f13          	addi	t5,t5,1088 # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e60:	48028293          	addi	t0,t0,1152 # f0000480 <__crt0_stack_top+0x6fff0480>
     e64:	03212623          	sw	s2,44(sp)
     e68:	00070913          	mv	s2,a4
     e6c:	000c8713          	mv	a4,s9
     e70:	000d0a13          	mv	s4,s10
     e74:	00098c93          	mv	s9,s3
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e78:	00800793          	li	a5,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     e7c:	f0000db7          	lui	s11,0xf0000
     e80:	02712223          	sw	t2,36(sp)
     e84:	01f12823          	sw	t6,16(sp)
     e88:	01e12a23          	sw	t5,20(sp)
     e8c:	00512c23          	sw	t0,24(sp)
     e90:	00070993          	mv	s3,a4
     e94:	00068d13          	mv	s10,a3
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e98:	00891693          	slli	a3,s2,0x8
     e9c:	00f6e7b3          	or	a5,a3,a5
     ea0:	02f12023          	sw	a5,32(sp)
     ea4:	0027e793          	ori	a5,a5,2
    __asm__ volatile ("fence" ::: "memory");
     ea8:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     eac:	00c12703          	lw	a4,12(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     eb0:	134da023          	sw	s4,288(s11) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_CTRL] = ctrl;
     eb4:	000016b7          	lui	a3,0x1
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     eb8:	12eda423          	sw	a4,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     ebc:	12fda623          	sw	a5,300(s11)
     ec0:	80068693          	addi	a3,a3,-2048 # 800 <main+0x1a8>
     ec4:	0080006f          	j	ecc <main+0x874>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ec8:	00068a63          	beqz	a3,edc <main+0x884>
        status = regs[REG_VDMEM_CTRL];
     ecc:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ed0:	fff68693          	addi	a3,a3,-1
     ed4:	0017f793          	andi	a5,a5,1
     ed8:	fe0788e3          	beqz	a5,ec8 <main+0x870>
    __asm__ volatile ("fence" ::: "memory");
     edc:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     ee0:	06cd2283          	lw	t0,108(s10)
     ee4:	070d2f83          	lw	t6,112(s10)
     ee8:	078d2f03          	lw	t5,120(s10)
     eec:	07cd2e83          	lw	t4,124(s10)
     ef0:	084d2683          	lw	a3,132(s10)
     ef4:	088d2783          	lw	a5,136(s10)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     ef8:	00090613          	mv	a2,s2
     efc:	000c8593          	mv	a1,s9
     f00:	000a0513          	mv	a0,s4
        LOAD_MIN_QP(qi, 2U); ++qi;
     f04:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
     f08:	01fc2223          	sw	t6,4(s8)
     f0c:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     f10:	01dba223          	sw	t4,4(s7)
     f14:	0cd1aa23          	sw	a3,212(gp) # 800008d4 <q_shift>
     f18:	00fb2223          	sw	a5,4(s6)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     f1c:	e98ff0ef          	jal	5b4 <preact_relu_dmem_min.constprop.0.isra.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     f20:	090d2603          	lw	a2,144(s10)
     f24:	09cd2503          	lw	a0,156(s10)
     f28:	0a8d2583          	lw	a1,168(s10)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f2c:	02412703          	lw	a4,36(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f30:	0acd2783          	lw	a5,172(s10)
     f34:	094d2e83          	lw	t4,148(s10)
     f38:	0a0d2f03          	lw	t5,160(s10)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f3c:	00c91693          	slli	a3,s2,0xc
        LOAD_MIN_QP(qi, 2U); ++qi;
     f40:	0ea1a023          	sw	a0,224(gp) # 800008e0 <q_mult>
     f44:	0cb1aa23          	sw	a1,212(gp) # 800008d4 <q_shift>
     f48:	00cc2023          	sw	a2,0(s8)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f4c:	00e6e6b3          	or	a3,a3,a4
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f50:	01012703          	lw	a4,16(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f54:	00dda623          	sw	a3,12(s11)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f58:	01dc2223          	sw	t4,4(s8)
     f5c:	00fb2223          	sw	a5,4(s6)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f60:	00d12e23          	sw	a3,28(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f64:	01eba223          	sw	t5,4(s7)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f68:	00c72023          	sw	a2,0(a4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f6c:	000ba603          	lw	a2,0(s7)
     f70:	01412703          	lw	a4,20(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f74:	f00005b7          	lui	a1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f78:	40f007b3          	neg	a5,a5
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f7c:	00c72023          	sw	a2,0(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f80:	000b2503          	lw	a0,0(s6)
     f84:	01812703          	lw	a4,24(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f88:	f0000637          	lui	a2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f8c:	40a00533          	neg	a0,a0
     f90:	00a72023          	sw	a0,0(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f94:	41d5a223          	sw	t4,1028(a1) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f98:	45e62223          	sw	t5,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f9c:	f0000eb7          	lui	t4,0xf0000
     fa0:	48fea223          	sw	a5,1156(t4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     fa4:	007f07b7          	lui	a5,0x7f0
     fa8:	4cfda023          	sw	a5,1216(s11)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     fac:	00412783          	lw	a5,4(sp)
     fb0:	01000613          	li	a2,16
     fb4:	f0001537          	lui	a0,0xf0001
     fb8:	fc078593          	addi	a1,a5,-64 # 7effc0 <__neorv32_ram_size+0x7dffc0>
     fbc:	a04ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     fc0:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     fc4:	01c12683          	lw	a3,28(sp)
     fc8:	019da823          	sw	s9,16(s11)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     fcc:	014daa23          	sw	s4,20(s11)
    uint32_t pushed_steps = 0;
     fd0:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     fd4:	00000613          	li	a2,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     fd8:	02000513          	li	a0,32
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     fdc:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     fe0:	00f97463          	bgeu	s2,a5,fe8 <main+0x990>
     fe4:	00090793          	mv	a5,s2
        if (pushed_steps < need_end) {
     fe8:	00000813          	li	a6,0
     fec:	02f5f263          	bgeu	a1,a5,1010 <main+0x9b8>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ff0:	00179793          	slli	a5,a5,0x1
     ff4:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     ff8:	0015d593          	srli	a1,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ffc:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
    1000:	40b80833          	sub	a6,a6,a1
            pushed_steps = (need_words << 2) / c_in;
    1004:	0017d793          	srli	a5,a5,0x1
    1008:	0137f5b3          	and	a1,a5,s3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    100c:	01481813          	slli	a6,a6,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1010:	40c907b3          	sub	a5,s2,a2
    1014:	00f57463          	bgeu	a0,a5,101c <main+0x9c4>
    1018:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    101c:	00861713          	slli	a4,a2,0x8
    1020:	01076733          	or	a4,a4,a6
    1024:	01a79793          	slli	a5,a5,0x1a
    1028:	00e7e7b3          	or	a5,a5,a4
    102c:	0077e793          	ori	a5,a5,7
    1030:	00001737          	lui	a4,0x1
    1034:	00fda023          	sw	a5,0(s11)
    1038:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
    103c:	0080006f          	j	1044 <main+0x9ec>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1040:	20070c63          	beqz	a4,1258 <main+0xc00>
            status = regs[REG_STATUS];
    1044:	004da783          	lw	a5,4(s11)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1048:	fff70713          	addi	a4,a4,-1
    104c:	0017f793          	andi	a5,a5,1
    1050:	fe0788e3          	beqz	a5,1040 <main+0x9e8>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1054:	02060613          	addi	a2,a2,32
    1058:	f92662e3          	bltu	a2,s2,fdc <main+0x984>
    __asm__ volatile ("fence" ::: "memory");
    105c:	0ff0000f          	fence
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
    1060:	0b4d2603          	lw	a2,180(s10)
    1064:	0ccd2583          	lw	a1,204(s10)
    1068:	0c0d2f03          	lw	t5,192(s10)
    106c:	0d0d2783          	lw	a5,208(s10)
    1070:	0c4d2503          	lw	a0,196(s10)
    1074:	0b8d2e83          	lw	t4,184(s10)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1078:	01012703          	lw	a4,16(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
    107c:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
    1080:	0cb1aa23          	sw	a1,212(gp) # 800008d4 <q_shift>
    1084:	00cc2023          	sw	a2,0(s8)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    1088:	00dda623          	sw	a3,12(s11)
        LOAD_MIN_QP(qi, 2U); ++qi;
    108c:	00aba223          	sw	a0,4(s7)
    1090:	00fb2223          	sw	a5,4(s6)
    1094:	01dc2223          	sw	t4,4(s8)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1098:	00c72023          	sw	a2,0(a4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    109c:	000ba603          	lw	a2,0(s7)
    10a0:	01412703          	lw	a4,20(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    10a4:	f00006b7          	lui	a3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    10a8:	40f007b3          	neg	a5,a5
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    10ac:	00c72023          	sw	a2,0(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    10b0:	000b2583          	lw	a1,0(s6)
    10b4:	01812703          	lw	a4,24(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    10b8:	f0000637          	lui	a2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    10bc:	40b005b3          	neg	a1,a1
    10c0:	00b72023          	sw	a1,0(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    10c4:	41d6a223          	sw	t4,1028(a3) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    10c8:	44a62223          	sw	a0,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    10cc:	f00006b7          	lui	a3,0xf0000
    10d0:	48f6a223          	sw	a5,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    10d4:	007f87b7          	lui	a5,0x7f8
    10d8:	4cfda023          	sw	a5,1216(s11)
        LOAD_MIN_QP(qi, 2U); ++qi;
    10dc:	00812783          	lw	a5,8(sp)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    10e0:	00412583          	lw	a1,4(sp)
    10e4:	01000613          	li	a2,16
        LOAD_MIN_QP(qi, 2U); ++qi;
    10e8:	00378793          	addi	a5,a5,3 # 7f8003 <__neorv32_ram_size+0x7e8003>
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    10ec:	f0001537          	lui	a0,0xf0001
        LOAD_MIN_QP(qi, 2U); ++qi;
    10f0:	00f12423          	sw	a5,8(sp)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    10f4:	8ccff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
    10f8:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
    10fc:	014da823          	sw	s4,16(s11)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
    1100:	019daa23          	sw	s9,20(s11)
    uint32_t pushed_steps = 0;
    1104:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1108:	00000613          	li	a2,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    110c:	02000513          	li	a0,32
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
    1110:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
    1114:	00f97463          	bgeu	s2,a5,111c <main+0xac4>
    1118:	00090793          	mv	a5,s2
        if (pushed_steps < need_end) {
    111c:	00000693          	li	a3,0
    1120:	02f5f263          	bgeu	a1,a5,1144 <main+0xaec>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1124:	00179793          	slli	a5,a5,0x1
    1128:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    112c:	0015d593          	srli	a1,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1130:	0027d693          	srli	a3,a5,0x2
            input_words = need_words - start_word;
    1134:	40b686b3          	sub	a3,a3,a1
            pushed_steps = (need_words << 2) / c_in;
    1138:	0017d793          	srli	a5,a5,0x1
    113c:	0137f5b3          	and	a1,a5,s3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    1140:	01469693          	slli	a3,a3,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1144:	40c907b3          	sub	a5,s2,a2
    1148:	00f57463          	bgeu	a0,a5,1150 <main+0xaf8>
    114c:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    1150:	00861713          	slli	a4,a2,0x8
    1154:	00d76733          	or	a4,a4,a3
    1158:	01a79793          	slli	a5,a5,0x1a
    115c:	00e7e7b3          	or	a5,a5,a4
    1160:	0077e793          	ori	a5,a5,7
    1164:	00001737          	lui	a4,0x1
    1168:	00fda023          	sw	a5,0(s11)
    116c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
    1170:	0080006f          	j	1178 <main+0xb20>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1174:	0e070263          	beqz	a4,1258 <main+0xc00>
            status = regs[REG_STATUS];
    1178:	004da783          	lw	a5,4(s11)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    117c:	fff70713          	addi	a4,a4,-1
    1180:	0017f793          	andi	a5,a5,1
    1184:	fe0788e3          	beqz	a5,1174 <main+0xb1c>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1188:	02060613          	addi	a2,a2,32
    118c:	f92662e3          	bltu	a2,s2,1110 <main+0xab8>
    __asm__ volatile ("fence" ::: "memory");
    1190:	0ff0000f          	fence
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
    1194:	02012783          	lw	a5,32(sp)
    1198:	0037e913          	ori	s2,a5,3
    __asm__ volatile ("fence" ::: "memory");
    119c:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    11a0:	139da023          	sw	s9,288(s11)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    11a4:	134da423          	sw	s4,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    11a8:	00001737          	lui	a4,0x1
    11ac:	132da623          	sw	s2,300(s11)
    11b0:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
    11b4:	0080006f          	j	11bc <main+0xb64>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    11b8:	00070a63          	beqz	a4,11cc <main+0xb74>
        status = regs[REG_VDMEM_CTRL];
    11bc:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    11c0:	fff70713          	addi	a4,a4,-1
    11c4:	0017f793          	andi	a5,a5,1
    11c8:	fe0788e3          	beqz	a5,11b8 <main+0xb60>
    __asm__ volatile ("fence" ::: "memory");
    11cc:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
    11d0:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    11d4:	00c12783          	lw	a5,12(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    11d8:	134da023          	sw	s4,288(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    11dc:	00001737          	lui	a4,0x1
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    11e0:	12fda223          	sw	a5,292(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    11e4:	000407b7          	lui	a5,0x40
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    11e8:	139da423          	sw	s9,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    11ec:	20178793          	addi	a5,a5,513 # 40201 <__neorv32_ram_size+0x30201>
    11f0:	12fda623          	sw	a5,300(s11)
    11f4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1a8>
    11f8:	0080006f          	j	1200 <main+0xba8>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    11fc:	00070a63          	beqz	a4,1210 <main+0xbb8>
        status = regs[REG_VDMEM_CTRL];
    1200:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1204:	fff70713          	addi	a4,a4,-1
    1208:	0017f793          	andi	a5,a5,1
    120c:	fe0788e3          	beqz	a5,11fc <main+0xba4>
    __asm__ volatile ("fence" ::: "memory");
    1210:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
    1214:	00412783          	lw	a5,4(sp)
    1218:	00812703          	lw	a4,8(sp)
    121c:	01b00693          	li	a3,27
    1220:	08078793          	addi	a5,a5,128
    1224:	00f12223          	sw	a5,4(sp)
    1228:	06cd0d13          	addi	s10,s10,108
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
    122c:	00000793          	li	a5,0
    1230:	20100913          	li	s2,513
    for (uint32_t b = 0; b < 8U; ++b) {
    1234:	06d70463          	beq	a4,a3,129c <main+0xc44>
    1238:	000a0693          	mv	a3,s4
    123c:	000c8a13          	mv	s4,s9
    1240:	00068c93          	mv	s9,a3
    1244:	c55ff06f          	j	e98 <main+0x840>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
    1248:	000025b7          	lui	a1,0x2
    124c:	37858593          	addi	a1,a1,888 # 2378 <__fini_array_end>
    1250:	fff50537          	lui	a0,0xfff50
    1254:	05c010ef          	jal	22b0 <neorv32_uart_printf>
    1258:	00100913          	li	s2,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    125c:	07c12083          	lw	ra,124(sp)
    1260:	07812403          	lw	s0,120(sp)
    1264:	07412483          	lw	s1,116(sp)
    1268:	06c12983          	lw	s3,108(sp)
    126c:	06812a03          	lw	s4,104(sp)
    1270:	06412a83          	lw	s5,100(sp)
    1274:	06012b03          	lw	s6,96(sp)
    1278:	05c12b83          	lw	s7,92(sp)
    127c:	05812c03          	lw	s8,88(sp)
    1280:	05412c83          	lw	s9,84(sp)
    1284:	05012d03          	lw	s10,80(sp)
    1288:	04c12d83          	lw	s11,76(sp)
    128c:	00090513          	mv	a0,s2
    1290:	07012903          	lw	s2,112(sp)
    1294:	08010113          	addi	sp,sp,128
    1298:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
    129c:	3d0aae03          	lw	t3,976(s5)
    12a0:	3d8aa303          	lw	t1,984(s5)
    12a4:	3dcaa683          	lw	a3,988(s5)
    12a8:	3e4aa703          	lw	a4,996(s5)
    12ac:	3e8aa783          	lw	a5,1000(s5)
    12b0:	3ccaae83          	lw	t4,972(s5)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    12b4:	000a0593          	mv	a1,s4
    12b8:	000c8513          	mv	a0,s9
    12bc:	20100613          	li	a2,513
    LOAD_MIN_QP(qi, 2U); ++qi;
    12c0:	0fd1a623          	sw	t4,236(gp) # 800008ec <q_bias>
    12c4:	01cc2223          	sw	t3,4(s8)
    12c8:	0e61a023          	sw	t1,224(gp) # 800008e0 <q_mult>
    12cc:	00dba223          	sw	a3,4(s7)
    12d0:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
    12d4:	00fb2223          	sw	a5,4(s6)
    12d8:	02c12903          	lw	s2,44(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    12dc:	ad8ff0ef          	jal	5b4 <preact_relu_dmem_min.constprop.0.isra.0>
    LOAD_MIN_QP(qi, 3U); ++qi;
    12e0:	3f0aaf03          	lw	t5,1008(s5)
    12e4:	3f4aae83          	lw	t4,1012(s5)
    12e8:	3f8aae03          	lw	t3,1016(s5)
    12ec:	3fcaa303          	lw	t1,1020(s5)
    12f0:	400aa803          	lw	a6,1024(s5)
    12f4:	404aa603          	lw	a2,1028(s5)
    12f8:	408aa683          	lw	a3,1032(s5)
    12fc:	40caa703          	lw	a4,1036(s5)
    1300:	410aa783          	lw	a5,1040(s5)
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
    1304:	03410593          	addi	a1,sp,52
    1308:	000a0513          	mv	a0,s4
    LOAD_MIN_QP(qi, 3U); ++qi;
    130c:	01ec2023          	sw	t5,0(s8)
    1310:	01dc2223          	sw	t4,4(s8)
    1314:	01cc2423          	sw	t3,8(s8)
    1318:	006ba023          	sw	t1,0(s7)
    131c:	010ba223          	sw	a6,4(s7)
    1320:	00cba423          	sw	a2,8(s7)
    1324:	00db2023          	sw	a3,0(s6)
    1328:	00eb2223          	sw	a4,4(s6)
    132c:	00fb2423          	sw	a5,8(s6)
    LOAD_MIN_QP(qi, 2U); ++qi;
    1330:	000a0d13          	mv	s10,s4
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
    1334:	88cff0ef          	jal	3c0 <dense_3.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1338:	b00024f3          	csrr	s1,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    133c:	03414783          	lbu	a5,52(sp)
    1340:	811ca737          	lui	a4,0x811ca
    1344:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1348:	01000437          	lui	s0,0x1000
    134c:	19340413          	addi	s0,s0,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1350:	00e7c7b3          	xor	a5,a5,a4
    1354:	028787b3          	mul	a5,a5,s0
    1358:	03514703          	lbu	a4,53(sp)
    135c:	03614983          	lbu	s3,54(sp)
    const uint32_t total_cycles = t_end - t_start;
    1360:	02812683          	lw	a3,40(sp)
    1364:	40d484b3          	sub	s1,s1,a3
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1368:	00e7c7b3          	xor	a5,a5,a4
    136c:	028787b3          	mul	a5,a5,s0
    1370:	00f9c9b3          	xor	s3,s3,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1374:	b0002a73          	csrr	s4,mcycle
    dense_3(p_next->bytes, w_buf.bytes, dense_ref, 1026U);
    1378:	03810593          	addi	a1,sp,56
    137c:	000d0513          	mv	a0,s10
    1380:	840ff0ef          	jal	3c0 <dense_3.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1384:	b0002673          	csrr	a2,mcycle
    LOG("AFIB_DENSE_COMPARE,%u,0,0,0\n", dense_sw_cycles);
    1388:	000025b7          	lui	a1,0x2
    138c:	41460633          	sub	a2,a2,s4
    1390:	39058593          	addi	a1,a1,912 # 2390 <__fini_array_end+0x18>
    1394:	fff50537          	lui	a0,0xfff50
    1398:	719000ef          	jal	22b0 <neorv32_uart_printf>
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    139c:	02898833          	mul	a6,s3,s0
    13a0:	03610783          	lb	a5,54(sp)
    13a4:	03510703          	lb	a4,53(sp)
    13a8:	03410683          	lb	a3,52(sp)
    13ac:	000025b7          	lui	a1,0x2
    13b0:	00048613          	mv	a2,s1
    13b4:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x38>
    13b8:	fff50537          	lui	a0,0xfff50
    13bc:	6f5000ef          	jal	22b0 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    13c0:	000025b7          	lui	a1,0x2
    13c4:	3d058593          	addi	a1,a1,976 # 23d0 <__fini_array_end+0x58>
    13c8:	fff50537          	lui	a0,0xfff50
    13cc:	6e5000ef          	jal	22b0 <neorv32_uart_printf>
    return 0;
    13d0:	e8dff06f          	j	125c <main+0xc04>

000013d4 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    13d4:	000027b7          	lui	a5,0x2
    13d8:	3e078793          	addi	a5,a5,992 # 23e0 <__fini_array_end+0x68>
    13dc:	0047a683          	lw	a3,4(a5)
    13e0:	0087a703          	lw	a4,8(a5)
    13e4:	0007a803          	lw	a6,0(a5)
    13e8:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    13ec:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    13f0:	00d12823          	sw	a3,16(sp)
    13f4:	00e12a23          	sw	a4,20(sp)
    13f8:	00f12c23          	sw	a5,24(sp)
    13fc:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1400:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1404:	ffe60693          	addi	a3,a2,-2
    1408:	00e00793          	li	a5,14
    tmp[i] = 0;
    140c:	02012023          	sw	zero,32(sp)
    1410:	02012223          	sw	zero,36(sp)
    1414:	02012423          	sw	zero,40(sp)
    1418:	02012623          	sw	zero,44(sp)
    141c:	02012823          	sw	zero,48(sp)
    1420:	02012a23          	sw	zero,52(sp)
    1424:	02012c23          	sw	zero,56(sp)
    1428:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    142c:	03f10713          	addi	a4,sp,63
    1430:	04d7e463          	bltu	a5,a3,1478 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1434:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1438:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    143c:	00058693          	mv	a3,a1
    1440:	04078793          	addi	a5,a5,64
    1444:	002787b3          	add	a5,a5,sp
    1448:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    144c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1450:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1454:	fec6f0e3          	bgeu	a3,a2,1434 <neorv32_aux_itoa+0x60>
    1458:	01c10793          	addi	a5,sp,28
    145c:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1460:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1464:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1468:	00070663          	beqz	a4,1474 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    146c:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1470:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1474:	fef696e3          	bne	a3,a5,1460 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    1478:	00050023          	sb	zero,0(a0)
}
    147c:	04010113          	addi	sp,sp,64
    1480:	00008067          	ret

00001484 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1484:	34011073          	csrw	mscratch,sp
    1488:	f8010113          	addi	sp,sp,-128
    148c:	00112223          	sw	ra,4(sp)
    1490:	340110f3          	csrrw	ra,mscratch,sp
    1494:	00112423          	sw	ra,8(sp)
    1498:	00312623          	sw	gp,12(sp)
    149c:	00412823          	sw	tp,16(sp)
    14a0:	00512a23          	sw	t0,20(sp)
    14a4:	00612c23          	sw	t1,24(sp)
    14a8:	00712e23          	sw	t2,28(sp)
    14ac:	02812023          	sw	s0,32(sp)
    14b0:	02912223          	sw	s1,36(sp)
    14b4:	02a12423          	sw	a0,40(sp)
    14b8:	02b12623          	sw	a1,44(sp)
    14bc:	02c12823          	sw	a2,48(sp)
    14c0:	02d12a23          	sw	a3,52(sp)
    14c4:	02e12c23          	sw	a4,56(sp)
    14c8:	02f12e23          	sw	a5,60(sp)
    14cc:	05012023          	sw	a6,64(sp)
    14d0:	05112223          	sw	a7,68(sp)
    14d4:	05212423          	sw	s2,72(sp)
    14d8:	05312623          	sw	s3,76(sp)
    14dc:	05412823          	sw	s4,80(sp)
    14e0:	05512a23          	sw	s5,84(sp)
    14e4:	05612c23          	sw	s6,88(sp)
    14e8:	05712e23          	sw	s7,92(sp)
    14ec:	07812023          	sw	s8,96(sp)
    14f0:	07912223          	sw	s9,100(sp)
    14f4:	07a12423          	sw	s10,104(sp)
    14f8:	07b12623          	sw	s11,108(sp)
    14fc:	07c12823          	sw	t3,112(sp)
    1500:	07d12a23          	sw	t4,116(sp)
    1504:	07e12c23          	sw	t5,120(sp)
    1508:	07f12e23          	sw	t6,124(sp)
    150c:	34202573          	csrr	a0,mcause
    1510:	01855593          	srli	a1,a0,0x18
    1514:	01f57613          	andi	a2,a0,31
    1518:	00261613          	slli	a2,a2,0x2
    151c:	00b60633          	add	a2,a2,a1
    1520:	80003517          	auipc	a0,0x80003
    1524:	fec50513          	addi	a0,a0,-20 # 8000450c <__neorv32_rte_vector_lut>
    1528:	00a60633          	add	a2,a2,a0
    152c:	00062603          	lw	a2,0(a2)
    1530:	000600e7          	jalr	a2
    1534:	34202573          	csrr	a0,mcause
    1538:	00054c63          	bltz	a0,1550 <__neorv32_rte_core+0xcc>
    153c:	00100593          	li	a1,1
    1540:	00b50863          	beq	a0,a1,1550 <__neorv32_rte_core+0xcc>
    1544:	341025f3          	csrr	a1,mepc
    1548:	00458513          	addi	a0,a1,4
    154c:	34151073          	csrw	mepc,a0
    1550:	00412083          	lw	ra,4(sp)
    1554:	00c12183          	lw	gp,12(sp)
    1558:	01012203          	lw	tp,16(sp)
    155c:	01412283          	lw	t0,20(sp)
    1560:	01812303          	lw	t1,24(sp)
    1564:	01c12383          	lw	t2,28(sp)
    1568:	02012403          	lw	s0,32(sp)
    156c:	02412483          	lw	s1,36(sp)
    1570:	02812503          	lw	a0,40(sp)
    1574:	02c12583          	lw	a1,44(sp)
    1578:	03012603          	lw	a2,48(sp)
    157c:	03412683          	lw	a3,52(sp)
    1580:	03812703          	lw	a4,56(sp)
    1584:	03c12783          	lw	a5,60(sp)
    1588:	04012803          	lw	a6,64(sp)
    158c:	04412883          	lw	a7,68(sp)
    1590:	04812903          	lw	s2,72(sp)
    1594:	04c12983          	lw	s3,76(sp)
    1598:	05012a03          	lw	s4,80(sp)
    159c:	05412a83          	lw	s5,84(sp)
    15a0:	05812b03          	lw	s6,88(sp)
    15a4:	05c12b83          	lw	s7,92(sp)
    15a8:	06012c03          	lw	s8,96(sp)
    15ac:	06412c83          	lw	s9,100(sp)
    15b0:	06812d03          	lw	s10,104(sp)
    15b4:	06c12d83          	lw	s11,108(sp)
    15b8:	07012e03          	lw	t3,112(sp)
    15bc:	07412e83          	lw	t4,116(sp)
    15c0:	07812f03          	lw	t5,120(sp)
    15c4:	07c12f83          	lw	t6,124(sp)
    15c8:	00812103          	lw	sp,8(sp)
    15cc:	30200073          	mret

000015d0 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    15d0:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d4:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    15d8:	02112e23          	sw	ra,60(sp)
    15dc:	02912a23          	sw	s1,52(sp)
    15e0:	03212823          	sw	s2,48(sp)
    15e4:	03312623          	sw	s3,44(sp)
    15e8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ec:	00d000ef          	jal	1df8 <neorv32_uart_available>
    15f0:	0c051463          	bnez	a0,16b8 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    15f4:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    15f8:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15fc:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1600:	08078e63          	beqz	a5,169c <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1604:	7f4000ef          	jal	1df8 <neorv32_uart_available>
    1608:	0c051263          	bnez	a0,16cc <__neorv32_rte_panic+0xfc>
    160c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1610:	00b7d713          	srli	a4,a5,0xb
    1614:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1618:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    161c:	04070263          	beqz	a4,1660 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1620:	7d8000ef          	jal	1df8 <neorv32_uart_available>
    1624:	0a051e63          	bnez	a0,16e0 <__neorv32_rte_panic+0x110>
    1628:	34202973          	csrr	s2,mcause
  switch (cause) {
    162c:	00b00793          	li	a5,11
    1630:	0527fa63          	bgeu	a5,s2,1684 <__neorv32_rte_panic+0xb4>
    1634:	800007b7          	lui	a5,0x80000
    1638:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    163c:	00f907b3          	add	a5,s2,a5
    1640:	01c00713          	li	a4,28
    1644:	0af76863          	bltu	a4,a5,16f4 <__neorv32_rte_panic+0x124>
    1648:	00002737          	lui	a4,0x2
    164c:	00279793          	slli	a5,a5,0x2
    1650:	71870713          	addi	a4,a4,1816 # 2718 <__fini_array_end+0x3a0>
    1654:	00e787b3          	add	a5,a5,a4
    1658:	0007a783          	lw	a5,0(a5)
    165c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1660:	798000ef          	jal	1df8 <neorv32_uart_available>
    1664:	fc0502e3          	beqz	a0,1628 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    1668:	000025b7          	lui	a1,0x2
    166c:	42458593          	addi	a1,a1,1060 # 2424 <__fini_array_end+0xac>
    1670:	fff50537          	lui	a0,0xfff50
    1674:	06d000ef          	jal	1ee0 <neorv32_uart_puts>
    1678:	34202973          	csrr	s2,mcause
  switch (cause) {
    167c:	00b00793          	li	a5,11
    1680:	fb27eae3          	bltu	a5,s2,1634 <__neorv32_rte_panic+0x64>
    1684:	00002737          	lui	a4,0x2
    1688:	00291793          	slli	a5,s2,0x2
    168c:	78c70713          	addi	a4,a4,1932 # 278c <__fini_array_end+0x414>
    1690:	00e787b3          	add	a5,a5,a4
    1694:	0007a783          	lw	a5,0(a5)
    1698:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    169c:	75c000ef          	jal	1df8 <neorv32_uart_available>
    16a0:	f60506e3          	beqz	a0,160c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    16a4:	000025b7          	lui	a1,0x2
    16a8:	41858593          	addi	a1,a1,1048 # 2418 <__fini_array_end+0xa0>
    16ac:	fff50537          	lui	a0,0xfff50
    16b0:	031000ef          	jal	1ee0 <neorv32_uart_puts>
}
    16b4:	f59ff06f          	j	160c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    16b8:	000025b7          	lui	a1,0x2
    16bc:	3f458593          	addi	a1,a1,1012 # 23f4 <__fini_array_end+0x7c>
    16c0:	fff50537          	lui	a0,0xfff50
    16c4:	01d000ef          	jal	1ee0 <neorv32_uart_puts>
}
    16c8:	f2dff06f          	j	15f4 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    16cc:	000025b7          	lui	a1,0x2
    16d0:	41058593          	addi	a1,a1,1040 # 2410 <__fini_array_end+0x98>
    16d4:	fff50537          	lui	a0,0xfff50
    16d8:	009000ef          	jal	1ee0 <neorv32_uart_puts>
}
    16dc:	f31ff06f          	j	160c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e0:	000025b7          	lui	a1,0x2
    16e4:	42058593          	addi	a1,a1,1056 # 2420 <__fini_array_end+0xa8>
    16e8:	fff50537          	lui	a0,0xfff50
    16ec:	7f4000ef          	jal	1ee0 <neorv32_uart_puts>
}
    16f0:	f39ff06f          	j	1628 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16f4:	fff50537          	lui	a0,0xfff50
    16f8:	700000ef          	jal	1df8 <neorv32_uart_available>
    16fc:	64051863          	bnez	a0,1d4c <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1700:	000024b7          	lui	s1,0x2
    1704:	70448493          	addi	s1,s1,1796 # 2704 <__fini_array_end+0x38c>
    1708:	0004a583          	lw	a1,0(s1)
    170c:	0044a603          	lw	a2,4(s1)
    1710:	0084a683          	lw	a3,8(s1)
    1714:	00c4a703          	lw	a4,12(s1)
    1718:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    171c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1720:	00b12623          	sw	a1,12(sp)
    1724:	00c12823          	sw	a2,16(sp)
    1728:	00d12a23          	sw	a3,20(sp)
    172c:	00e12c23          	sw	a4,24(sp)
    1730:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1734:	6c4000ef          	jal	1df8 <neorv32_uart_available>
    1738:	50051c63          	bnez	a0,1c50 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    173c:	00100993          	li	s3,1
    1740:	0480006f          	j	1788 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1744:	fff50537          	lui	a0,0xfff50
    1748:	000024b7          	lui	s1,0x2
    174c:	6ac000ef          	jal	1df8 <neorv32_uart_available>
    1750:	70448493          	addi	s1,s1,1796 # 2704 <__fini_array_end+0x38c>
    1754:	fe0504e3          	beqz	a0,173c <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1758:	000025b7          	lui	a1,0x2
    175c:	45858593          	addi	a1,a1,1112 # 2458 <__fini_array_end+0xe0>
    1760:	fff50537          	lui	a0,0xfff50
    1764:	77c000ef          	jal	1ee0 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1768:	00100993          	li	s3,1
    176c:	01c0006f          	j	1788 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1770:	fff50537          	lui	a0,0xfff50
    1774:	684000ef          	jal	1df8 <neorv32_uart_available>
    1778:	5e051463          	bnez	a0,1d60 <__neorv32_rte_panic_halt+0x4a8>
    177c:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    1780:	00000993          	li	s3,0
    1784:	70448493          	addi	s1,s1,1796 # 2704 <__fini_array_end+0x38c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1788:	fff50537          	lui	a0,0xfff50
    178c:	66c000ef          	jal	1df8 <neorv32_uart_available>
    1790:	58051063          	bnez	a0,1d10 <__neorv32_rte_panic_halt+0x458>
    1794:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1798:	0004a583          	lw	a1,0(s1)
    179c:	0044a603          	lw	a2,4(s1)
    17a0:	0084a683          	lw	a3,8(s1)
    17a4:	00c4a703          	lw	a4,12(s1)
    17a8:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17ac:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    17b0:	00b12623          	sw	a1,12(sp)
    17b4:	00c12823          	sw	a2,16(sp)
    17b8:	00d12a23          	sw	a3,20(sp)
    17bc:	00e12c23          	sw	a4,24(sp)
    17c0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c4:	634000ef          	jal	1df8 <neorv32_uart_available>
    17c8:	4e051863          	bnez	a0,1cb8 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17cc:	fff50537          	lui	a0,0xfff50
    17d0:	628000ef          	jal	1df8 <neorv32_uart_available>
    17d4:	4c051863          	bnez	a0,1ca4 <__neorv32_rte_panic_halt+0x3ec>
    17d8:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    17dc:	0004a583          	lw	a1,0(s1)
    17e0:	0044a603          	lw	a2,4(s1)
    17e4:	0084a683          	lw	a3,8(s1)
    17e8:	00c4a703          	lw	a4,12(s1)
    17ec:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    17f4:	00b12623          	sw	a1,12(sp)
    17f8:	00c12823          	sw	a2,16(sp)
    17fc:	00d12a23          	sw	a3,20(sp)
    1800:	00e12c23          	sw	a4,24(sp)
    1804:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1808:	5f0000ef          	jal	1df8 <neorv32_uart_available>
    180c:	02051a63          	bnez	a0,1840 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1810:	08094063          	bltz	s2,1890 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1814:	08099c63          	bnez	s3,18ac <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1818:	fff50537          	lui	a0,0xfff50
    181c:	5dc000ef          	jal	1df8 <neorv32_uart_available>
    1820:	0a051663          	bnez	a0,18cc <__neorv32_rte_panic_halt+0x14>
}
    1824:	03c12083          	lw	ra,60(sp)
    1828:	03412483          	lw	s1,52(sp)
    182c:	03012903          	lw	s2,48(sp)
    1830:	02c12983          	lw	s3,44(sp)
    1834:	02812a03          	lw	s4,40(sp)
    1838:	04010113          	addi	sp,sp,64
    183c:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1840:	03000593          	li	a1,48
    1844:	fff50537          	lui	a0,0xfff50
    1848:	02812c23          	sw	s0,56(sp)
    184c:	680000ef          	jal	1ecc <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1850:	07800593          	li	a1,120
    1854:	fff50537          	lui	a0,0xfff50
    1858:	674000ef          	jal	1ecc <neorv32_uart_putc>
    185c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1860:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1864:	008a57b3          	srl	a5,s4,s0
    1868:	00f7f793          	andi	a5,a5,15
    186c:	02078793          	addi	a5,a5,32
    1870:	002787b3          	add	a5,a5,sp
    1874:	fec7c583          	lbu	a1,-20(a5)
    1878:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    187c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1880:	64c000ef          	jal	1ecc <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1884:	fe9410e3          	bne	s0,s1,1864 <__neorv32_rte_panic+0x294>
    1888:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    188c:	f80954e3          	bgez	s2,1814 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1890:	fff50537          	lui	a0,0xfff50
    1894:	564000ef          	jal	1df8 <neorv32_uart_available>
    1898:	4a051063          	bnez	a0,1d38 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    189c:	00100793          	li	a5,1
    18a0:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    18a4:	3047b073          	csrc	mie,a5
  if (fatal) {
    18a8:	f60988e3          	beqz	s3,1818 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18ac:	fff50537          	lui	a0,0xfff50
    18b0:	548000ef          	jal	1df8 <neorv32_uart_available>
    18b4:	46051863          	bnez	a0,1d24 <__neorv32_rte_panic_halt+0x46c>

000018b8 <__neorv32_rte_panic_halt>:
    asm volatile (
    18b8:	10500073          	wfi
    18bc:	ffdff06f          	j	18b8 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c0:	fff50537          	lui	a0,0xfff50
    18c4:	534000ef          	jal	1df8 <neorv32_uart_available>
    18c8:	f4050ee3          	beqz	a0,1824 <__neorv32_rte_panic+0x254>
}
    18cc:	03c12083          	lw	ra,60(sp)
    18d0:	03412483          	lw	s1,52(sp)
    18d4:	03012903          	lw	s2,48(sp)
    18d8:	02c12983          	lw	s3,44(sp)
    18dc:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    18e0:	000025b7          	lui	a1,0x2
    18e4:	6e858593          	addi	a1,a1,1768 # 26e8 <__fini_array_end+0x370>
    18e8:	fff50537          	lui	a0,0xfff50
}
    18ec:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    18f0:	5f00006f          	j	1ee0 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f4:	fff50537          	lui	a0,0xfff50
    18f8:	500000ef          	jal	1df8 <neorv32_uart_available>
    18fc:	46051c63          	bnez	a0,1d74 <__neorv32_rte_panic_halt+0x4bc>
    1900:	000024b7          	lui	s1,0x2
    1904:	70448493          	addi	s1,s1,1796 # 2704 <__fini_array_end+0x38c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1908:	00100993          	li	s3,1
    190c:	e7dff06f          	j	1788 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1910:	fff50537          	lui	a0,0xfff50
    1914:	4e4000ef          	jal	1df8 <neorv32_uart_available>
    1918:	e60502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    191c:	000025b7          	lui	a1,0x2
    1920:	4bc58593          	addi	a1,a1,1212 # 24bc <__fini_array_end+0x144>
    1924:	fff50537          	lui	a0,0xfff50
    1928:	5b8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    192c:	e51ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1930:	fff50537          	lui	a0,0xfff50
    1934:	4c4000ef          	jal	1df8 <neorv32_uart_available>
    1938:	e40502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    193c:	000025b7          	lui	a1,0x2
    1940:	4d858593          	addi	a1,a1,1240 # 24d8 <__fini_array_end+0x160>
    1944:	fff50537          	lui	a0,0xfff50
    1948:	598000ef          	jal	1ee0 <neorv32_uart_puts>
}
    194c:	e31ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1950:	fff50537          	lui	a0,0xfff50
    1954:	4a4000ef          	jal	1df8 <neorv32_uart_available>
    1958:	e20502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    195c:	000025b7          	lui	a1,0x2
    1960:	4ec58593          	addi	a1,a1,1260 # 24ec <__fini_array_end+0x174>
    1964:	fff50537          	lui	a0,0xfff50
    1968:	578000ef          	jal	1ee0 <neorv32_uart_puts>
}
    196c:	e11ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1970:	fff50537          	lui	a0,0xfff50
    1974:	484000ef          	jal	1df8 <neorv32_uart_available>
    1978:	e00502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    197c:	000025b7          	lui	a1,0x2
    1980:	50c58593          	addi	a1,a1,1292 # 250c <__fini_array_end+0x194>
    1984:	fff50537          	lui	a0,0xfff50
    1988:	558000ef          	jal	1ee0 <neorv32_uart_puts>
}
    198c:	df1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1990:	fff50537          	lui	a0,0xfff50
    1994:	464000ef          	jal	1df8 <neorv32_uart_available>
    1998:	de0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    199c:	000025b7          	lui	a1,0x2
    19a0:	49058593          	addi	a1,a1,1168 # 2490 <__fini_array_end+0x118>
    19a4:	fff50537          	lui	a0,0xfff50
    19a8:	538000ef          	jal	1ee0 <neorv32_uart_puts>
}
    19ac:	dd1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b0:	fff50537          	lui	a0,0xfff50
    19b4:	444000ef          	jal	1df8 <neorv32_uart_available>
    19b8:	dc0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19bc:	000025b7          	lui	a1,0x2
    19c0:	4a858593          	addi	a1,a1,1192 # 24a8 <__fini_array_end+0x130>
    19c4:	fff50537          	lui	a0,0xfff50
    19c8:	518000ef          	jal	1ee0 <neorv32_uart_puts>
}
    19cc:	db1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19d0:	fff50537          	lui	a0,0xfff50
    19d4:	424000ef          	jal	1df8 <neorv32_uart_available>
    19d8:	da0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19dc:	000025b7          	lui	a1,0x2
    19e0:	47858593          	addi	a1,a1,1144 # 2478 <__fini_array_end+0x100>
    19e4:	fff50537          	lui	a0,0xfff50
    19e8:	4f8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    19ec:	d91ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f0:	fff50537          	lui	a0,0xfff50
    19f4:	404000ef          	jal	1df8 <neorv32_uart_available>
    19f8:	d80502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19fc:	000025b7          	lui	a1,0x2
    1a00:	55858593          	addi	a1,a1,1368 # 2558 <__fini_array_end+0x1e0>
    1a04:	fff50537          	lui	a0,0xfff50
    1a08:	4d8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1a0c:	d71ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	3e4000ef          	jal	1df8 <neorv32_uart_available>
    1a18:	d60502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a1c:	000025b7          	lui	a1,0x2
    1a20:	54458593          	addi	a1,a1,1348 # 2544 <__fini_array_end+0x1cc>
    1a24:	fff50537          	lui	a0,0xfff50
    1a28:	4b8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1a2c:	d51ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a30:	fff50537          	lui	a0,0xfff50
    1a34:	3c4000ef          	jal	1df8 <neorv32_uart_available>
    1a38:	d40502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a3c:	000025b7          	lui	a1,0x2
    1a40:	66c58593          	addi	a1,a1,1644 # 266c <__fini_array_end+0x2f4>
    1a44:	fff50537          	lui	a0,0xfff50
    1a48:	498000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1a4c:	d31ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a50:	fff50537          	lui	a0,0xfff50
    1a54:	3a4000ef          	jal	1df8 <neorv32_uart_available>
    1a58:	d20502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a5c:	000025b7          	lui	a1,0x2
    1a60:	59458593          	addi	a1,a1,1428 # 2594 <__fini_array_end+0x21c>
    1a64:	fff50537          	lui	a0,0xfff50
    1a68:	478000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1a6c:	d11ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a70:	fff50537          	lui	a0,0xfff50
    1a74:	384000ef          	jal	1df8 <neorv32_uart_available>
    1a78:	d00502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a7c:	000025b7          	lui	a1,0x2
    1a80:	65c58593          	addi	a1,a1,1628 # 265c <__fini_array_end+0x2e4>
    1a84:	fff50537          	lui	a0,0xfff50
    1a88:	458000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1a8c:	cf1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a90:	fff50537          	lui	a0,0xfff50
    1a94:	364000ef          	jal	1df8 <neorv32_uart_available>
    1a98:	ce0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a9c:	000025b7          	lui	a1,0x2
    1aa0:	58458593          	addi	a1,a1,1412 # 2584 <__fini_array_end+0x20c>
    1aa4:	fff50537          	lui	a0,0xfff50
    1aa8:	438000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1aac:	cd1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ab0:	fff50537          	lui	a0,0xfff50
    1ab4:	344000ef          	jal	1df8 <neorv32_uart_available>
    1ab8:	cc0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1abc:	000025b7          	lui	a1,0x2
    1ac0:	57058593          	addi	a1,a1,1392 # 2570 <__fini_array_end+0x1f8>
    1ac4:	fff50537          	lui	a0,0xfff50
    1ac8:	418000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1acc:	cb1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad0:	fff50537          	lui	a0,0xfff50
    1ad4:	324000ef          	jal	1df8 <neorv32_uart_available>
    1ad8:	ca0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1adc:	000025b7          	lui	a1,0x2
    1ae0:	64858593          	addi	a1,a1,1608 # 2648 <__fini_array_end+0x2d0>
    1ae4:	fff50537          	lui	a0,0xfff50
    1ae8:	3f8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1aec:	c91ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1af0:	fff50537          	lui	a0,0xfff50
    1af4:	304000ef          	jal	1df8 <neorv32_uart_available>
    1af8:	c80502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1afc:	000025b7          	lui	a1,0x2
    1b00:	63858593          	addi	a1,a1,1592 # 2638 <__fini_array_end+0x2c0>
    1b04:	fff50537          	lui	a0,0xfff50
    1b08:	3d8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1b0c:	c71ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	2e4000ef          	jal	1df8 <neorv32_uart_available>
    1b18:	c60502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b1c:	000025b7          	lui	a1,0x2
    1b20:	62858593          	addi	a1,a1,1576 # 2628 <__fini_array_end+0x2b0>
    1b24:	fff50537          	lui	a0,0xfff50
    1b28:	3b8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1b2c:	c51ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b30:	fff50537          	lui	a0,0xfff50
    1b34:	2c4000ef          	jal	1df8 <neorv32_uart_available>
    1b38:	c40502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b3c:	000025b7          	lui	a1,0x2
    1b40:	61858593          	addi	a1,a1,1560 # 2618 <__fini_array_end+0x2a0>
    1b44:	fff50537          	lui	a0,0xfff50
    1b48:	398000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1b4c:	c31ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b50:	fff50537          	lui	a0,0xfff50
    1b54:	2a4000ef          	jal	1df8 <neorv32_uart_available>
    1b58:	c20502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b5c:	000025b7          	lui	a1,0x2
    1b60:	60858593          	addi	a1,a1,1544 # 2608 <__fini_array_end+0x290>
    1b64:	fff50537          	lui	a0,0xfff50
    1b68:	378000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1b6c:	c11ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b70:	fff50537          	lui	a0,0xfff50
    1b74:	284000ef          	jal	1df8 <neorv32_uart_available>
    1b78:	c00502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b7c:	000025b7          	lui	a1,0x2
    1b80:	5f858593          	addi	a1,a1,1528 # 25f8 <__fini_array_end+0x280>
    1b84:	fff50537          	lui	a0,0xfff50
    1b88:	358000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1b8c:	bf1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b90:	fff50537          	lui	a0,0xfff50
    1b94:	264000ef          	jal	1df8 <neorv32_uart_available>
    1b98:	be0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b9c:	000025b7          	lui	a1,0x2
    1ba0:	5e858593          	addi	a1,a1,1512 # 25e8 <__fini_array_end+0x270>
    1ba4:	fff50537          	lui	a0,0xfff50
    1ba8:	338000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1bac:	bd1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bb0:	fff50537          	lui	a0,0xfff50
    1bb4:	244000ef          	jal	1df8 <neorv32_uart_available>
    1bb8:	bc0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bbc:	000025b7          	lui	a1,0x2
    1bc0:	5d858593          	addi	a1,a1,1496 # 25d8 <__fini_array_end+0x260>
    1bc4:	fff50537          	lui	a0,0xfff50
    1bc8:	318000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1bcc:	bb1ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bd0:	fff50537          	lui	a0,0xfff50
    1bd4:	224000ef          	jal	1df8 <neorv32_uart_available>
    1bd8:	ba0502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bdc:	000025b7          	lui	a1,0x2
    1be0:	5c458593          	addi	a1,a1,1476 # 25c4 <__fini_array_end+0x24c>
    1be4:	fff50537          	lui	a0,0xfff50
    1be8:	2f8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1bec:	b91ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bf0:	fff50537          	lui	a0,0xfff50
    1bf4:	204000ef          	jal	1df8 <neorv32_uart_available>
    1bf8:	b80502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bfc:	000025b7          	lui	a1,0x2
    1c00:	5b458593          	addi	a1,a1,1460 # 25b4 <__fini_array_end+0x23c>
    1c04:	fff50537          	lui	a0,0xfff50
    1c08:	2d8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1c0c:	b71ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c10:	fff50537          	lui	a0,0xfff50
    1c14:	1e4000ef          	jal	1df8 <neorv32_uart_available>
    1c18:	b60502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c1c:	000025b7          	lui	a1,0x2
    1c20:	5a458593          	addi	a1,a1,1444 # 25a4 <__fini_array_end+0x22c>
    1c24:	fff50537          	lui	a0,0xfff50
    1c28:	2b8000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1c2c:	b51ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c30:	fff50537          	lui	a0,0xfff50
    1c34:	1c4000ef          	jal	1df8 <neorv32_uart_available>
    1c38:	b40502e3          	beqz	a0,177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c3c:	000025b7          	lui	a1,0x2
    1c40:	52c58593          	addi	a1,a1,1324 # 252c <__fini_array_end+0x1b4>
    1c44:	fff50537          	lui	a0,0xfff50
    1c48:	298000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1c4c:	b31ff06f          	j	177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c50:	03000593          	li	a1,48
    1c54:	fff50537          	lui	a0,0xfff50
    1c58:	02812c23          	sw	s0,56(sp)
    1c5c:	270000ef          	jal	1ecc <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1c60:	07800593          	li	a1,120
    1c64:	fff50537          	lui	a0,0xfff50
    1c68:	264000ef          	jal	1ecc <neorv32_uart_putc>
    1c6c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1c70:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c74:	008957b3          	srl	a5,s2,s0
    1c78:	00f7f793          	andi	a5,a5,15
    1c7c:	02078793          	addi	a5,a5,32
    1c80:	002787b3          	add	a5,a5,sp
    1c84:	fec7c583          	lbu	a1,-20(a5)
    1c88:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1c8c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c90:	23c000ef          	jal	1ecc <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1c94:	ff3410e3          	bne	s0,s3,1c74 <__neorv32_rte_panic_halt+0x3bc>
    1c98:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1c9c:	00100993          	li	s3,1
    1ca0:	ae9ff06f          	j	1788 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ca4:	000025b7          	lui	a1,0x2
    1ca8:	69858593          	addi	a1,a1,1688 # 2698 <__fini_array_end+0x320>
    1cac:	fff50537          	lui	a0,0xfff50
    1cb0:	230000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1cb4:	b25ff06f          	j	17d8 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1cb8:	03000593          	li	a1,48
    1cbc:	fff50537          	lui	a0,0xfff50
    1cc0:	02812c23          	sw	s0,56(sp)
    1cc4:	03512223          	sw	s5,36(sp)
    1cc8:	204000ef          	jal	1ecc <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ccc:	07800593          	li	a1,120
    1cd0:	fff50537          	lui	a0,0xfff50
    1cd4:	1f8000ef          	jal	1ecc <neorv32_uart_putc>
    1cd8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1cdc:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1ce0:	008a57b3          	srl	a5,s4,s0
    1ce4:	00f7f793          	andi	a5,a5,15
    1ce8:	02078793          	addi	a5,a5,32
    1cec:	002787b3          	add	a5,a5,sp
    1cf0:	fec7c583          	lbu	a1,-20(a5)
    1cf4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1cf8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1cfc:	1d0000ef          	jal	1ecc <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1d00:	ff5410e3          	bne	s0,s5,1ce0 <__neorv32_rte_panic_halt+0x428>
    1d04:	03812403          	lw	s0,56(sp)
    1d08:	02412a83          	lw	s5,36(sp)
    1d0c:	ac1ff06f          	j	17cc <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d10:	000025b7          	lui	a1,0x2
    1d14:	69058593          	addi	a1,a1,1680 # 2690 <__fini_array_end+0x318>
    1d18:	fff50537          	lui	a0,0xfff50
    1d1c:	1c4000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1d20:	a75ff06f          	j	1794 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d24:	000025b7          	lui	a1,0x2
    1d28:	6b858593          	addi	a1,a1,1720 # 26b8 <__fini_array_end+0x340>
    1d2c:	fff50537          	lui	a0,0xfff50
    1d30:	1b0000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1d34:	b85ff06f          	j	18b8 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d38:	000025b7          	lui	a1,0x2
    1d3c:	6a058593          	addi	a1,a1,1696 # 26a0 <__fini_array_end+0x328>
    1d40:	fff50537          	lui	a0,0xfff50
    1d44:	19c000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1d48:	b55ff06f          	j	189c <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d4c:	000025b7          	lui	a1,0x2
    1d50:	67c58593          	addi	a1,a1,1660 # 267c <__fini_array_end+0x304>
    1d54:	fff50537          	lui	a0,0xfff50
    1d58:	188000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1d5c:	9a5ff06f          	j	1700 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d60:	000025b7          	lui	a1,0x2
    1d64:	44458593          	addi	a1,a1,1092 # 2444 <__fini_array_end+0xcc>
    1d68:	fff50537          	lui	a0,0xfff50
    1d6c:	174000ef          	jal	1ee0 <neorv32_uart_puts>
}
    1d70:	a0dff06f          	j	177c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d74:	000025b7          	lui	a1,0x2
    1d78:	42858593          	addi	a1,a1,1064 # 2428 <__fini_array_end+0xb0>
    1d7c:	fff50537          	lui	a0,0xfff50
    1d80:	160000ef          	jal	1ee0 <neorv32_uart_puts>
    1d84:	b7dff06f          	j	1900 <__neorv32_rte_panic_halt+0x48>

00001d88 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1d88:	000027b7          	lui	a5,0x2
    1d8c:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x230>
    1d90:	30079073          	csrw	mstatus,a5
    1d94:	00000793          	li	a5,0
    1d98:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1d9c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1da0:	04079063          	bnez	a5,1de0 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1da4:	000015b7          	lui	a1,0x1
    1da8:	80004637          	lui	a2,0x80004
    1dac:	5d058593          	addi	a1,a1,1488 # 15d0 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1db0:	00000713          	li	a4,0
    1db4:	50c60613          	addi	a2,a2,1292 # 8000450c <__neorv32_rte_vector_lut>
    1db8:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1dbc:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1dc0:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1dc4:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1dc8:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1dcc:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1dd0:	00f607b3          	add	a5,a2,a5
    1dd4:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1dd8:	00170713          	addi	a4,a4,1
    1ddc:	fea710e3          	bne	a4,a0,1dbc <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1de0:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1de4:	000017b7          	lui	a5,0x1
    1de8:	48478793          	addi	a5,a5,1156 # 1484 <__neorv32_rte_core>
    1dec:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1df0:	30579073          	csrw	mtvec,a5
}
    1df4:	00008067          	ret

00001df8 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1df8:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1dfc:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1e00:	02e50463          	beq	a0,a4,1e28 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1e04:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1e08:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1e0c:	00e78463          	beq	a5,a4,1e14 <neorv32_uart_available+0x1c>
  }
}
    1e10:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1e14:	fffe07b7          	lui	a5,0xfffe0
    1e18:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1e1c:	020007b7          	lui	a5,0x2000
    1e20:	00f57533          	and	a0,a0,a5
}
    1e24:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1e28:	fffe07b7          	lui	a5,0xfffe0
    1e2c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1e30:	000207b7          	lui	a5,0x20
    1e34:	00f57533          	and	a0,a0,a5
    1e38:	00008067          	ret

00001e3c <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1e3c:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1e40:	fffe07b7          	lui	a5,0xfffe0
    1e44:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1e48:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1e4c:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1e50:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1e54:	00000693          	li	a3,0
    1e58:	02f77c63          	bgeu	a4,a5,1e90 <neorv32_uart_setup+0x54>
    1e5c:	3ff00593          	li	a1,1023
    1e60:	0100006f          	j	1e70 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1e64:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1e68:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1e6c:	00f5fe63          	bgeu	a1,a5,1e88 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1e70:	ffe68713          	addi	a4,a3,-2
    1e74:	ffd77713          	andi	a4,a4,-3
    1e78:	fe0716e3          	bnez	a4,1e64 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1e7c:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1e80:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1e84:	fef5e6e3          	bltu	a1,a5,1e70 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1e88:	00369693          	slli	a3,a3,0x3
    1e8c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e90:	fff78793          	addi	a5,a5,-1
    1e94:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e98:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e9c:	00679793          	slli	a5,a5,0x6
    1ea0:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd6a8>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1ea4:	00e67733          	and	a4,a2,a4
    1ea8:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1eac:	00b7f7b3          	and	a5,a5,a1
    1eb0:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1eb4:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1eb8:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1ebc:	00d50463          	beq	a0,a3,1ec4 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1ec0:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1ec4:	00e52023          	sw	a4,0(a0)
}
    1ec8:	00008067          	ret

00001ecc <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ecc:	00052783          	lw	a5,0(a0)
    1ed0:	00c79713          	slli	a4,a5,0xc
    1ed4:	fe075ce3          	bgez	a4,1ecc <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ed8:	00b52223          	sw	a1,4(a0)
}
    1edc:	00008067          	ret

00001ee0 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1ee0:	0005c683          	lbu	a3,0(a1)
    1ee4:	00158613          	addi	a2,a1,1
    1ee8:	02068663          	beqz	a3,1f14 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1eec:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ef0:	00d00813          	li	a6,13
    if (c == '\n') {
    1ef4:	02b68263          	beq	a3,a1,1f18 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef8:	00052783          	lw	a5,0(a0)
    1efc:	00c79713          	slli	a4,a5,0xc
    1f00:	fe075ce3          	bgez	a4,1ef8 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f04:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1f08:	00064683          	lbu	a3,0(a2)
    1f0c:	00160613          	addi	a2,a2,1
    1f10:	fe0692e3          	bnez	a3,1ef4 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1f14:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f18:	00052783          	lw	a5,0(a0)
    1f1c:	00c79713          	slli	a4,a5,0xc
    1f20:	fe075ce3          	bgez	a4,1f18 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f24:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f28:	fd1ff06f          	j	1ef8 <neorv32_uart_puts+0x18>

00001f2c <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1f2c:	fa010113          	addi	sp,sp,-96
    1f30:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1f34:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1f38:	00012623          	sw	zero,12(sp)
    1f3c:	00012823          	sw	zero,16(sp)
    1f40:	00012a23          	sw	zero,20(sp)
    1f44:	00012c23          	sw	zero,24(sp)
    1f48:	00012e23          	sw	zero,28(sp)
    1f4c:	02012023          	sw	zero,32(sp)
    1f50:	02012223          	sw	zero,36(sp)
    1f54:	02012423          	sw	zero,40(sp)
    1f58:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1f5c:	0c070663          	beqz	a4,2028 <neorv32_uart_vprintf+0xfc>
    1f60:	05212823          	sw	s2,80(sp)
    1f64:	05312623          	sw	s3,76(sp)
    1f68:	00003937          	lui	s2,0x3
    1f6c:	000029b7          	lui	s3,0x2
    1f70:	04812c23          	sw	s0,88(sp)
    1f74:	04912a23          	sw	s1,84(sp)
    1f78:	05412423          	sw	s4,72(sp)
    1f7c:	05512223          	sw	s5,68(sp)
    1f80:	00060813          	mv	a6,a2
    1f84:	05612023          	sw	s6,64(sp)
    1f88:	03712e23          	sw	s7,60(sp)
    1f8c:	00050413          	mv	s0,a0
    1f90:	00158613          	addi	a2,a1,1
    1f94:	02500493          	li	s1,37
    1f98:	00a00a93          	li	s5,10
    1f9c:	81590913          	addi	s2,s2,-2027 # 2815 <_ctype_+0x1>
    1fa0:	00100a13          	li	s4,1
    1fa4:	7bc98993          	addi	s3,s3,1980 # 27bc <__fini_array_end+0x444>
    if (c == '%') {
    1fa8:	2a971c63          	bne	a4,s1,2260 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1fac:	0015c783          	lbu	a5,1(a1)
    1fb0:	00258b13          	addi	s6,a1,2
    1fb4:	01278733          	add	a4,a5,s2
    1fb8:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1fbc:	00377713          	andi	a4,a4,3
    1fc0:	09470c63          	beq	a4,s4,2058 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1fc4:	02978063          	beq	a5,s1,1fe4 <neorv32_uart_vprintf+0xb8>
    1fc8:	f9d78713          	addi	a4,a5,-99
    1fcc:	01500693          	li	a3,21
    1fd0:	06e6e263          	bltu	a3,a4,2034 <neorv32_uart_vprintf+0x108>
    1fd4:	00271713          	slli	a4,a4,0x2
    1fd8:	01370733          	add	a4,a4,s3
    1fdc:	00072703          	lw	a4,0(a4)
    1fe0:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fe4:	00042783          	lw	a5,0(s0)
    1fe8:	00c79713          	slli	a4,a5,0xc
    1fec:	fe075ce3          	bgez	a4,1fe4 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff0:	02500793          	li	a5,37
    1ff4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1ff8:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1ffc:	0005c703          	lbu	a4,0(a1)
    2000:	00158613          	addi	a2,a1,1
    2004:	fa0712e3          	bnez	a4,1fa8 <neorv32_uart_vprintf+0x7c>
    2008:	05812403          	lw	s0,88(sp)
    200c:	05412483          	lw	s1,84(sp)
    2010:	05012903          	lw	s2,80(sp)
    2014:	04c12983          	lw	s3,76(sp)
    2018:	04812a03          	lw	s4,72(sp)
    201c:	04412a83          	lw	s5,68(sp)
    2020:	04012b03          	lw	s6,64(sp)
    2024:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2028:	05c12083          	lw	ra,92(sp)
    202c:	06010113          	addi	sp,sp,96
    2030:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2034:	00042703          	lw	a4,0(s0)
    2038:	00c71693          	slli	a3,a4,0xc
    203c:	fe06dce3          	bgez	a3,2034 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2040:	02500713          	li	a4,37
    2044:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2048:	00042703          	lw	a4,0(s0)
    204c:	00c71693          	slli	a3,a4,0xc
    2050:	fe06dce3          	bgez	a3,2048 <neorv32_uart_vprintf+0x11c>
    2054:	fa1ff06f          	j	1ff4 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    2058:	02078793          	addi	a5,a5,32
    205c:	0ff7f793          	zext.b	a5,a5
    2060:	f65ff06f          	j	1fc4 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2064:	00082583          	lw	a1,0(a6)
    2068:	01000613          	li	a2,16
    206c:	00c10513          	addi	a0,sp,12
    2070:	00480b93          	addi	s7,a6,4
    2074:	b60ff0ef          	jal	13d4 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2078:	00c10513          	addi	a0,sp,12
    207c:	270000ef          	jal	22ec <strlen>
          while (i--) { // add leading zeros
    2080:	00700693          	li	a3,7
    2084:	00800793          	li	a5,8
    2088:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    208c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2090:	fff00613          	li	a2,-1
    2094:	00f50e63          	beq	a0,a5,20b0 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2098:	00042783          	lw	a5,0(s0)
    209c:	00c79713          	slli	a4,a5,0xc
    20a0:	fe075ce3          	bgez	a4,2098 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20a4:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    20a8:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    20ac:	fec696e3          	bne	a3,a2,2098 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    20b0:	00c14683          	lbu	a3,12(sp)
    20b4:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    20b8:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20bc:	00d00513          	li	a0,13
  while ((c = *s++)) {
    20c0:	02068263          	beqz	a3,20e4 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    20c4:	02b68663          	beq	a3,a1,20f0 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c8:	00042783          	lw	a5,0(s0)
    20cc:	00c79713          	slli	a4,a5,0xc
    20d0:	fe075ce3          	bgez	a4,20c8 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    20d4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20d8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20dc:	fff64683          	lbu	a3,-1(a2)
    20e0:	fe0692e3          	bnez	a3,20c4 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    20e4:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    20e8:	000b0593          	mv	a1,s6
    20ec:	f11ff06f          	j	1ffc <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20f0:	00042783          	lw	a5,0(s0)
    20f4:	00c79713          	slli	a4,a5,0xc
    20f8:	fe075ce3          	bgez	a4,20f0 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20fc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2100:	fc9ff06f          	j	20c8 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    2104:	00082583          	lw	a1,0(a6)
    2108:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    210c:	1805c463          	bltz	a1,2294 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2110:	00a00613          	li	a2,10
    2114:	00c10513          	addi	a0,sp,12
    2118:	abcff0ef          	jal	13d4 <neorv32_aux_itoa>
  while ((c = *s++)) {
    211c:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    2120:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2124:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2128:	ec068ae3          	beqz	a3,1ffc <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    212c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2130:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2134:	00d00513          	li	a0,13
    if (c == '\n') {
    2138:	02b68263          	beq	a3,a1,215c <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    213c:	00042783          	lw	a5,0(s0)
    2140:	00c79713          	slli	a4,a5,0xc
    2144:	fe075ce3          	bgez	a4,213c <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    2148:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    214c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2150:	fff64683          	lbu	a3,-1(a2)
    2154:	f80688e3          	beqz	a3,20e4 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2158:	feb692e3          	bne	a3,a1,213c <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    215c:	00042783          	lw	a5,0(s0)
    2160:	00c79713          	slli	a4,a5,0xc
    2164:	fe075ce3          	bgez	a4,215c <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2168:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    216c:	fd1ff06f          	j	213c <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2170:	00082683          	lw	a3,0(a6)
    2174:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2178:	00042783          	lw	a5,0(s0)
    217c:	00c79713          	slli	a4,a5,0xc
    2180:	fe075ce3          	bgez	a4,2178 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2184:	0ff6f793          	zext.b	a5,a3
    2188:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    218c:	000b0593          	mv	a1,s6
}
    2190:	e6dff06f          	j	1ffc <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2194:	00082583          	lw	a1,0(a6)
    2198:	00a00613          	li	a2,10
    219c:	00c10513          	addi	a0,sp,12
    21a0:	00480b93          	addi	s7,a6,4
    21a4:	a30ff0ef          	jal	13d4 <neorv32_aux_itoa>
  while ((c = *s++)) {
    21a8:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    21ac:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    21b0:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    21b4:	e40684e3          	beqz	a3,1ffc <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    21b8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    21bc:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21c0:	00d00513          	li	a0,13
    if (c == '\n') {
    21c4:	02b68263          	beq	a3,a1,21e8 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21c8:	00042783          	lw	a5,0(s0)
    21cc:	00c79713          	slli	a4,a5,0xc
    21d0:	fe075ce3          	bgez	a4,21c8 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    21d4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21d8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    21dc:	fff64683          	lbu	a3,-1(a2)
    21e0:	f00682e3          	beqz	a3,20e4 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    21e4:	feb692e3          	bne	a3,a1,21c8 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21e8:	00042783          	lw	a5,0(s0)
    21ec:	00c79713          	slli	a4,a5,0xc
    21f0:	fe075ce3          	bgez	a4,21e8 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21f4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21f8:	fd1ff06f          	j	21c8 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    21fc:	00082503          	lw	a0,0(a6)
    2200:	00480893          	addi	a7,a6,4
    2204:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2208:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    220c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2210:	00150513          	addi	a0,a0,1
    2214:	de0684e3          	beqz	a3,1ffc <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2218:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    221c:	00d00593          	li	a1,13
    if (c == '\n') {
    2220:	02c68663          	beq	a3,a2,224c <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2224:	00042783          	lw	a5,0(s0)
    2228:	00c79713          	slli	a4,a5,0xc
    222c:	fe075ce3          	bgez	a4,2224 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2230:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2234:	00054683          	lbu	a3,0(a0)
    2238:	00150513          	addi	a0,a0,1
    223c:	fe0692e3          	bnez	a3,2220 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2240:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2244:	000b0593          	mv	a1,s6
    2248:	db5ff06f          	j	1ffc <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    224c:	00042783          	lw	a5,0(s0)
    2250:	00c79713          	slli	a4,a5,0xc
    2254:	fe075ce3          	bgez	a4,224c <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2258:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    225c:	fc9ff06f          	j	2224 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    2260:	01570e63          	beq	a4,s5,227c <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2264:	00042783          	lw	a5,0(s0)
    2268:	00c79693          	slli	a3,a5,0xc
    226c:	fe06dce3          	bgez	a3,2264 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2270:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2274:	00060593          	mv	a1,a2
}
    2278:	d85ff06f          	j	1ffc <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    227c:	00042783          	lw	a5,0(s0)
    2280:	00c79693          	slli	a3,a5,0xc
    2284:	fe06dce3          	bgez	a3,227c <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2288:	00d00793          	li	a5,13
    228c:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2290:	fd5ff06f          	j	2264 <neorv32_uart_vprintf+0x338>
            n = -n;
    2294:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2298:	00042783          	lw	a5,0(s0)
    229c:	00c79713          	slli	a4,a5,0xc
    22a0:	fe075ce3          	bgez	a4,2298 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22a4:	02d00793          	li	a5,45
    22a8:	00f42223          	sw	a5,4(s0)
}
    22ac:	e65ff06f          	j	2110 <neorv32_uart_vprintf+0x1e4>

000022b0 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    22b0:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    22b4:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    22b8:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    22bc:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    22c0:	00112e23          	sw	ra,28(sp)
    22c4:	02d12623          	sw	a3,44(sp)
    22c8:	02e12823          	sw	a4,48(sp)
    22cc:	02f12a23          	sw	a5,52(sp)
    22d0:	03012c23          	sw	a6,56(sp)
    22d4:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    22d8:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    22dc:	c51ff0ef          	jal	1f2c <neorv32_uart_vprintf>
  va_end(args);
}
    22e0:	01c12083          	lw	ra,28(sp)
    22e4:	04010113          	addi	sp,sp,64
    22e8:	00008067          	ret

000022ec <strlen>:
    22ec:	00357793          	andi	a5,a0,3
    22f0:	00050713          	mv	a4,a0
    22f4:	04079c63          	bnez	a5,234c <strlen+0x60>
    22f8:	7f7f86b7          	lui	a3,0x7f7f8
    22fc:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2300:	fff00593          	li	a1,-1
    2304:	00072603          	lw	a2,0(a4)
    2308:	00470713          	addi	a4,a4,4
    230c:	00d677b3          	and	a5,a2,a3
    2310:	00d787b3          	add	a5,a5,a3
    2314:	00c7e7b3          	or	a5,a5,a2
    2318:	00d7e7b3          	or	a5,a5,a3
    231c:	feb784e3          	beq	a5,a1,2304 <strlen+0x18>
    2320:	ffc74683          	lbu	a3,-4(a4)
    2324:	40a707b3          	sub	a5,a4,a0
    2328:	04068463          	beqz	a3,2370 <strlen+0x84>
    232c:	ffd74683          	lbu	a3,-3(a4)
    2330:	02068c63          	beqz	a3,2368 <strlen+0x7c>
    2334:	ffe74503          	lbu	a0,-2(a4)
    2338:	00a03533          	snez	a0,a0
    233c:	00f50533          	add	a0,a0,a5
    2340:	ffe50513          	addi	a0,a0,-2
    2344:	00008067          	ret
    2348:	fa0688e3          	beqz	a3,22f8 <strlen+0xc>
    234c:	00074783          	lbu	a5,0(a4)
    2350:	00170713          	addi	a4,a4,1
    2354:	00377693          	andi	a3,a4,3
    2358:	fe0798e3          	bnez	a5,2348 <strlen+0x5c>
    235c:	40a70733          	sub	a4,a4,a0
    2360:	fff70513          	addi	a0,a4,-1
    2364:	00008067          	ret
    2368:	ffd78513          	addi	a0,a5,-3
    236c:	00008067          	ret
    2370:	ffc78513          	addi	a0,a5,-4
    2374:	00008067          	ret
