
C:\Users\Fabia\AppData\Local\Temp\afib-vec-dmem-9a0aa6a575\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x2c8>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	82c38393          	addi	t2,t2,-2004 # 2860 <__crt0_copy_data_src_begin>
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
     124:	1c040413          	addi	s0,s0,448 # 22e0 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	1b848493          	addi	s1,s1,440 # 22e0 <__fini_array_end>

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
     148:	3d060613          	addi	a2,a2,976 # 514 <main>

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
     184:	16040413          	addi	s0,s0,352 # 22e0 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	15848493          	addi	s1,s1,344 # 22e0 <__fini_array_end>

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
     210:	f0970713          	addi	a4,a4,-247 # f09 <main+0x9f5>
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
     28c:	f00e8e93          	addi	t4,t4,-256 # ff00 <__crt0_copy_data_src_begin+0xd6a0>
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
     360:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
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

000003c0 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     3c0:	00052703          	lw	a4,0(a0) # f0001000 <__crt0_stack_top+0x6fff1000>
     3c4:	001967b7          	lui	a5,0x196
     3c8:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     3cc:	02f70733          	mul	a4,a4,a5
     3d0:	3c6ef6b7          	lui	a3,0x3c6ef
     3d4:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     3d8:	0ec18e13          	addi	t3,gp,236 # 800008ec <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     3dc:	400008b7          	lui	a7,0x40000
     3e0:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     3e4:	0e018813          	addi	a6,gp,224 # 800008e0 <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     3e8:	00d70733          	add	a4,a4,a3
     3ec:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     3f0:	01475713          	srli	a4,a4,0x14
     3f4:	80070713          	addi	a4,a4,-2048
     3f8:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     3fc:	0d418593          	addi	a1,gp,212 # 800008d4 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     400:	00d60633          	add	a2,a2,a3
     404:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     408:	00667633          	and	a2,a2,t1
     40c:	01166633          	or	a2,a2,a7
     410:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     414:	00d70733          	add	a4,a4,a3
     418:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     41c:	01875713          	srli	a4,a4,0x18
     420:	00777713          	andi	a4,a4,7
     424:	00570713          	addi	a4,a4,5
     428:	00e5a023          	sw	a4,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     42c:	00d60633          	add	a2,a2,a3
     430:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     434:	01465613          	srli	a2,a2,0x14
     438:	80060613          	addi	a2,a2,-2048
     43c:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     440:	00d70733          	add	a4,a4,a3
     444:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     448:	00677733          	and	a4,a4,t1
     44c:	01176733          	or	a4,a4,a7
     450:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     454:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     458:	0187d713          	srli	a4,a5,0x18
     45c:	00777713          	andi	a4,a4,7
     460:	00570713          	addi	a4,a4,5
     464:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     468:	00f52023          	sw	a5,0(a0)
}
     46c:	00008067          	ret

00000470 <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     470:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
     474:	0006a783          	lw	a5,0(a3)
     478:	f0000337          	lui	t1,0xf0000
     47c:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     480:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
     484:	00072783          	lw	a5,0(a4)
     488:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     48c:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     490:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     494:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
     498:	0007ae03          	lw	t3,0(a5)
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     49c:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4a0:	41c00e33          	neg	t3,t3
     4a4:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4a8:	0046ae03          	lw	t3,4(a3)
     4ac:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4b0:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4b4:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4b8:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4bc:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4c0:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4c4:	0047a783          	lw	a5,4(a5)
     4c8:	40f00e33          	neg	t3,a5
     4cc:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4d0:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     4d4:	007f0737          	lui	a4,0x7f0
     4d8:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     4dc:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     4e0:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     4e4:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     4e8:	00001737          	lui	a4,0x1
     4ec:	12c7a623          	sw	a2,300(a5)
     4f0:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
     4f4:	0080006f          	j	4fc <preact_relu_dmem_min.constprop.0.isra.0+0x8c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     4f8:	00070a63          	beqz	a4,50c <preact_relu_dmem_min.constprop.0.isra.0+0x9c>
        status = regs[REG_VDMEM_CTRL];
     4fc:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     500:	fff70713          	addi	a4,a4,-1
     504:	0017f793          	andi	a5,a5,1
     508:	fe0788e3          	beqz	a5,4f8 <preact_relu_dmem_min.constprop.0.isra.0+0x88>
    __asm__ volatile ("fence" ::: "memory");
     50c:	0ff0000f          	fence
}
     510:	00008067          	ret

00000514 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     514:	f8010113          	addi	sp,sp,-128
     518:	06112e23          	sw	ra,124(sp)
     51c:	06812c23          	sw	s0,120(sp)
     520:	06912a23          	sw	s1,116(sp)
     524:	07212823          	sw	s2,112(sp)
     528:	07312623          	sw	s3,108(sp)
     52c:	07412423          	sw	s4,104(sp)
     530:	07512223          	sw	s5,100(sp)
     534:	07612023          	sw	s6,96(sp)
     538:	05712e23          	sw	s7,92(sp)
     53c:	05812c23          	sw	s8,88(sp)
     540:	05912a23          	sw	s9,84(sp)
     544:	05a12823          	sw	s10,80(sp)
     548:	05b12623          	sw	s11,76(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     54c:	7a4010ef          	jal	1cf0 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     550:	000055b7          	lui	a1,0x5
     554:	00000613          	li	a2,0
     558:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x22a0>
     55c:	fff50537          	lui	a0,0xfff50
     560:	045010ef          	jal	1da4 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     564:	00100793          	li	a5,1
     568:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     56c:	800034b7          	lui	s1,0x80003
     570:	00001637          	lui	a2,0x1
     574:	80160613          	addi	a2,a2,-2047 # 801 <main+0x2ed>
     578:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     57c:	00196537          	lui	a0,0x196
     580:	3c6ef5b7          	lui	a1,0x3c6ef
     584:	50848713          	addi	a4,s1,1288 # 80003508 <buf0>
     588:	00c70633          	add	a2,a4,a2
     58c:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     590:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     594:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     598:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     59c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5a0:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     5a4:	0187d693          	srli	a3,a5,0x18
     5a8:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     5ac:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     5b0:	fee614e3          	bne	a2,a4,598 <main+0x84>
     5b4:	800009b7          	lui	s3,0x80000
     5b8:	41498c93          	addi	s9,s3,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5bc:	001965b7          	lui	a1,0x196
     5c0:	3c6ef637          	lui	a2,0x3c6ef
     5c4:	020c8513          	addi	a0,s9,32
    for (uint32_t i = 0; i < count; ++i)
     5c8:	41498713          	addi	a4,s3,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5cc:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     5d0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     5d4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     5d8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5dc:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     5e0:	0187d693          	srli	a3,a5,0x18
     5e4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     5e8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     5ec:	fee514e3          	bne	a0,a4,5d4 <main+0xc0>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     5f0:	03c10513          	addi	a0,sp,60
     5f4:	02f12e23          	sw	a5,60(sp)
     5f8:	dc9ff0ef          	jal	3c0 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     5fc:	0ec18c13          	addi	s8,gp,236 # 800008ec <q_bias>
     600:	0e018b93          	addi	s7,gp,224 # 800008e0 <q_mult>
     604:	0d418b13          	addi	s6,gp,212 # 800008d4 <q_shift>
     608:	0e01ae03          	lw	t3,224(gp) # 800008e0 <q_mult>
     60c:	004ba303          	lw	t1,4(s7)
     610:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     614:	0ec1af03          	lw	t5,236(gp) # 800008ec <q_bias>
     618:	004c2e83          	lw	t4,4(s8)
     61c:	004b2683          	lw	a3,4(s6)
     620:	80000537          	lui	a0,0x80000
     624:	03c12783          	lw	a5,60(sp)
     628:	00050713          	mv	a4,a0
     62c:	00050a13          	mv	s4,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     630:	001965b7          	lui	a1,0x196
     634:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     638:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     63c:	01e52023          	sw	t5,0(a0) # 80000000 <min_qparams.0>
     640:	01c72623          	sw	t3,12(a4)
     644:	00672823          	sw	t1,16(a4)
     648:	01072c23          	sw	a6,24(a4)
     64c:	00050a93          	mv	s5,a0
     650:	01d72223          	sw	t4,4(a4)
     654:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     658:	080c8813          	addi	a6,s9,128
     65c:	048a0e13          	addi	t3,s4,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     660:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     664:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     668:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     66c:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     670:	fc080713          	addi	a4,a6,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     674:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     678:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     67c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     680:	0187d693          	srli	a3,a5,0x18
     684:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     688:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     68c:	fee814e3          	bne	a6,a4,674 <main+0x160>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     690:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     694:	02450513          	addi	a0,a0,36
     698:	04080813          	addi	a6,a6,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     69c:	00c787b3          	add	a5,a5,a2
     6a0:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     6a4:	0147d793          	srli	a5,a5,0x14
     6a8:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6ac:	00f52023          	sw	a5,0(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6b0:	00c70733          	add	a4,a4,a2
     6b4:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6b8:	00677733          	and	a4,a4,t1
     6bc:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6c0:	00e52623          	sw	a4,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6c4:	00c787b3          	add	a5,a5,a2
     6c8:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     6cc:	0187d793          	srli	a5,a5,0x18
     6d0:	0077f793          	andi	a5,a5,7
     6d4:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6d8:	00f52c23          	sw	a5,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6dc:	00c707b3          	add	a5,a4,a2
     6e0:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     6e4:	0147d793          	srli	a5,a5,0x14
     6e8:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6ec:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6f0:	00c70733          	add	a4,a4,a2
     6f4:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6f8:	00677733          	and	a4,a4,t1
     6fc:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     700:	00e52823          	sw	a4,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     704:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     708:	0187d713          	srli	a4,a5,0x18
     70c:	00777713          	andi	a4,a4,7
     710:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     714:	00e52e23          	sw	a4,28(a0)
        for (uint32_t k = 0; k < 2U; ++k) {
     718:	f4ae1ce3          	bne	t3,a0,670 <main+0x15c>
     71c:	100c8c93          	addi	s9,s9,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     720:	001966b7          	lui	a3,0x196
     724:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     728:	40000fb7          	lui	t6,0x40000
     72c:	80000f37          	lui	t5,0x80000
        for (uint32_t k = 0; k < 2U; ++k) {
     730:	00300093          	li	ra,3
     734:	01912223          	sw	s9,4(sp)
     738:	000c8593          	mv	a1,s9
     73c:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     740:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     744:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     748:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     74c:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     750:	01300d93          	li	s11,19
     754:	00008c93          	mv	s9,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     758:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     75c:	00058513          	mv	a0,a1
     760:	000f0393          	mv	t2,t5
     764:	00200093          	li	ra,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     768:	00e787b3          	add	a5,a5,a4
     76c:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     770:	0147d793          	srli	a5,a5,0x14
     774:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     778:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     77c:	00e60633          	add	a2,a2,a4
     780:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     784:	00567633          	and	a2,a2,t0
     788:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     78c:	00cf2623          	sw	a2,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     790:	00e787b3          	add	a5,a5,a4
     794:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     798:	0187d793          	srli	a5,a5,0x18
     79c:	0077f793          	andi	a5,a5,7
     7a0:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7a4:	00ff2c23          	sw	a5,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7a8:	00e607b3          	add	a5,a2,a4
     7ac:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     7b0:	0147d793          	srli	a5,a5,0x14
     7b4:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7b8:	00ff2223          	sw	a5,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7bc:	00e60633          	add	a2,a2,a4
     7c0:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7c4:	00567633          	and	a2,a2,t0
     7c8:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7cc:	00cf2823          	sw	a2,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7d0:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     7d4:	0187d613          	srli	a2,a5,0x18
     7d8:	00767613          	andi	a2,a2,7
     7dc:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7e0:	00cf2e23          	sw	a2,28(t5)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     7e4:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7e8:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     7ec:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7f0:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     7f4:	0187d813          	srli	a6,a5,0x18
     7f8:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     7fc:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     800:	fec514e3          	bne	a0,a2,7e8 <main+0x2d4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     804:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     808:	02438393          	addi	t2,t2,36
     80c:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     810:	00ee0e33          	add	t3,t3,a4
     814:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     818:	014e5e13          	srli	t3,t3,0x14
     81c:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     820:	01c3a023          	sw	t3,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     824:	00e30333          	add	t1,t1,a4
     828:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     82c:	00537333          	and	t1,t1,t0
     830:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     834:	0063a623          	sw	t1,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     838:	00e787b3          	add	a5,a5,a4
     83c:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     840:	0187d613          	srli	a2,a5,0x18
     844:	00767613          	andi	a2,a2,7
     848:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     84c:	00c3ac23          	sw	a2,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     850:	00e888b3          	add	a7,a7,a4
     854:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     858:	0148d893          	srli	a7,a7,0x14
     85c:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     860:	0113a223          	sw	a7,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     864:	00e80833          	add	a6,a6,a4
     868:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     86c:	00587833          	and	a6,a6,t0
     870:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     874:	0103a823          	sw	a6,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     878:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     87c:	0187de93          	srli	t4,a5,0x18
     880:	007efe93          	andi	t4,t4,7
     884:	005e8e93          	addi	t4,t4,5 # 7f0005 <__neorv32_ram_size+0x7e0005>
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     888:	01d3ae23          	sw	t4,28(t2)
            for (uint32_t k = 0; k < 2U; ++k) {
     88c:	01a08663          	beq	ra,s10,898 <main+0x384>
     890:	00100093          	li	ra,1
     894:	f51ff06f          	j	7e4 <main+0x2d0>
     898:	002c8c93          	addi	s9,s9,2
        for (uint32_t b = 0; b < 8U; ++b) {
     89c:	06cf0f13          	addi	t5,t5,108
     8a0:	08058593          	addi	a1,a1,128
     8a4:	ebbc9ae3          	bne	s9,s11,758 <main+0x244>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     8a8:	03c10513          	addi	a0,sp,60
     8ac:	01cc2023          	sw	t3,0(s8)
     8b0:	006ba023          	sw	t1,0(s7)
     8b4:	00cb2023          	sw	a2,0(s6)
     8b8:	011c2223          	sw	a7,4(s8)
     8bc:	010ba223          	sw	a6,4(s7)
     8c0:	02f12e23          	sw	a5,60(sp)
     8c4:	01db2223          	sw	t4,4(s6)
     8c8:	af9ff0ef          	jal	3c0 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8cc:	004b2683          	lw	a3,4(s6)
     8d0:	0ec1ae83          	lw	t4,236(gp) # 800008ec <q_bias>
     8d4:	004c2e03          	lw	t3,4(s8)
     8d8:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
     8dc:	004ba883          	lw	a7,4(s7)
     8e0:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     8e4:	80001737          	lui	a4,0x80001
     8e8:	00001537          	lui	a0,0x1
     8ec:	03c12783          	lw	a5,60(sp)
     8f0:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x6f2>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8f4:	00196637          	lui	a2,0x196
     8f8:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8fc:	3edaa423          	sw	a3,1000(s5)
     900:	8f870693          	addi	a3,a4,-1800 # 800008f8 <w_buf>
     904:	3ddaa623          	sw	t4,972(s5)
     908:	3dcaa823          	sw	t3,976(s5)
     90c:	3c6aac23          	sw	t1,984(s5)
     910:	3d1aae23          	sw	a7,988(s5)
     914:	3f0aa223          	sw	a6,996(s5)
     918:	00a68533          	add	a0,a3,a0
     91c:	8f870713          	addi	a4,a4,-1800
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     920:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     924:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     928:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     92c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     930:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     934:	0187d693          	srli	a3,a5,0x18
     938:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     93c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     940:	fee514e3          	bne	a0,a4,928 <main+0x414>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     944:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     948:	40000737          	lui	a4,0x40000
     94c:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     950:	00b787b3          	add	a5,a5,a1
     954:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     958:	0147d793          	srli	a5,a5,0x14
     95c:	80078793          	addi	a5,a5,-2048
     960:	00fc2023          	sw	a5,0(s8)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     964:	3efaa823          	sw	a5,1008(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     968:	00b50533          	add	a0,a0,a1
     96c:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     970:	00d57533          	and	a0,a0,a3
     974:	00e56533          	or	a0,a0,a4
     978:	00aba023          	sw	a0,0(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     97c:	3eaaae23          	sw	a0,1020(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     980:	00b787b3          	add	a5,a5,a1
     984:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     988:	0187d793          	srli	a5,a5,0x18
     98c:	0077f793          	andi	a5,a5,7
     990:	00578793          	addi	a5,a5,5
     994:	00fb2023          	sw	a5,0(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     998:	40faa423          	sw	a5,1032(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     99c:	00b507b3          	add	a5,a0,a1
     9a0:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9a4:	0147d793          	srli	a5,a5,0x14
     9a8:	80078793          	addi	a5,a5,-2048
     9ac:	00fc2223          	sw	a5,4(s8)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9b0:	3efaaa23          	sw	a5,1012(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b4:	00b50533          	add	a0,a0,a1
     9b8:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9bc:	00d57533          	and	a0,a0,a3
     9c0:	00e56533          	or	a0,a0,a4
     9c4:	00aba223          	sw	a0,4(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9c8:	40aaa023          	sw	a0,1024(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9cc:	00b787b3          	add	a5,a5,a1
     9d0:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9d4:	0187d793          	srli	a5,a5,0x18
     9d8:	0077f793          	andi	a5,a5,7
     9dc:	00578793          	addi	a5,a5,5
     9e0:	00fb2223          	sw	a5,4(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9e4:	40faa623          	sw	a5,1036(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9e8:	00b507b3          	add	a5,a0,a1
     9ec:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9f0:	0147d793          	srli	a5,a5,0x14
     9f4:	80078793          	addi	a5,a5,-2048
     9f8:	00fc2423          	sw	a5,8(s8)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9fc:	3efaac23          	sw	a5,1016(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a00:	00b50533          	add	a0,a0,a1
     a04:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a08:	00d57533          	and	a0,a0,a3
     a0c:	00e56733          	or	a4,a0,a4
     a10:	00eba423          	sw	a4,8(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a14:	40eaa223          	sw	a4,1028(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a18:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a1c:	0187d713          	srli	a4,a5,0x18
     a20:	00777713          	andi	a4,a4,7
     a24:	00570713          	addi	a4,a4,5
     a28:	00eb2423          	sw	a4,8(s6)
    for (uint32_t c = 0; c < ch; ++c) {
     a2c:	02f12e23          	sw	a5,60(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a30:	40eaa823          	sw	a4,1040(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a34:	b00027f3          	csrr	a5,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     a38:	000aa683          	lw	a3,0(s5)
     a3c:	00caa803          	lw	a6,12(s5)
     a40:	018aa503          	lw	a0,24(s5)
     a44:	010aa603          	lw	a2,16(s5)
     a48:	004aa583          	lw	a1,4(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a4c:	02f12423          	sw	a5,40(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     a50:	00802737          	lui	a4,0x802
    LOAD_MIN_QP(qi, 2U); ++qi;
     a54:	01caa783          	lw	a5,28(s5)
     a58:	0f01a023          	sw	a6,224(gp) # 800008e0 <q_mult>
     a5c:	0ca1aa23          	sw	a0,212(gp) # 800008d4 <q_shift>
     a60:	00dc2023          	sw	a3,0(s8)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     a64:	f0000db7          	lui	s11,0xf0000
     a68:	f0870713          	addi	a4,a4,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
     a6c:	00eda623          	sw	a4,12(s11) # f000000c <__crt0_stack_top+0x6fff000c>
    LOAD_MIN_QP(qi, 2U); ++qi;
     a70:	00bc2223          	sw	a1,4(s8)
     a74:	00cba223          	sw	a2,4(s7)
     a78:	00fb2223          	sw	a5,4(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a7c:	f0000337          	lui	t1,0xf0000
     a80:	40d32023          	sw	a3,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a84:	000ba683          	lw	a3,0(s7)
     a88:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a8c:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a90:	44d8a023          	sw	a3,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a94:	000b2683          	lw	a3,0(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a98:	f0000837          	lui	a6,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a9c:	40f007b3          	neg	a5,a5
     aa0:	40d006b3          	neg	a3,a3
     aa4:	48d72023          	sw	a3,1152(a4) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     aa8:	40b82223          	sw	a1,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     aac:	f00006b7          	lui	a3,0xf0000
     ab0:	44c6a223          	sw	a2,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ab4:	f0000737          	lui	a4,0xf0000
     ab8:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     abc:	007f07b7          	lui	a5,0x7f0
     ac0:	4cfda023          	sw	a5,1216(s11)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     ac4:	00800613          	li	a2,8
     ac8:	41498593          	addi	a1,s3,1044
     acc:	f0001537          	lui	a0,0xf0001
     ad0:	ef0ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     ad4:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     ad8:	800037b7          	lui	a5,0x80003
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     adc:	80002d37          	lui	s10,0x80002
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     ae0:	50878793          	addi	a5,a5,1288 # 80003508 <buf0>
     ae4:	00fda823          	sw	a5,16(s11)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     ae8:	504d0c93          	addi	s9,s10,1284 # 80002504 <buf1>
        if (need_end > len_in) need_end = len_in;
     aec:	00001537          	lui	a0,0x1
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     af0:	00001837          	lui	a6,0x1
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     af4:	019daa23          	sw	s9,20(s11)
    uint32_t pushed_steps = 0;
     af8:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     afc:	00000613          	li	a2,0
        if (need_end > len_in) need_end = len_in;
     b00:	80150513          	addi	a0,a0,-2047 # 801 <main+0x2ed>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     b04:	02000893          	li	a7,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     b08:	f00006b7          	lui	a3,0xf0000
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     b0c:	82080813          	addi	a6,a6,-2016 # 820 <main+0x30c>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     b10:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     b14:	00f57463          	bgeu	a0,a5,b1c <main+0x608>
     b18:	00050793          	mv	a5,a0
        if (pushed_steps < need_end) {
     b1c:	00000313          	li	t1,0
     b20:	00f5fe63          	bgeu	a1,a5,b3c <main+0x628>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     b24:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     b28:	0025d593          	srli	a1,a1,0x2
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     b2c:	0027d313          	srli	t1,a5,0x2
            input_words = need_words - start_word;
     b30:	40b30333          	sub	t1,t1,a1
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     b34:	01431313          	slli	t1,t1,0x14
            pushed_steps = (need_words << 2) / c_in;
     b38:	ffc7f593          	andi	a1,a5,-4
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     b3c:	40c507b3          	sub	a5,a0,a2
     b40:	00f8f463          	bgeu	a7,a5,b48 <main+0x634>
     b44:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     b48:	00861713          	slli	a4,a2,0x8
     b4c:	00676733          	or	a4,a4,t1
     b50:	01a79793          	slli	a5,a5,0x1a
     b54:	00e7e7b3          	or	a5,a5,a4
     b58:	0077e793          	ori	a5,a5,7
     b5c:	00001737          	lui	a4,0x1
     b60:	00f6a023          	sw	a5,0(a3) # f0000000 <__crt0_stack_top+0x6fff0000>
     b64:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
     b68:	0080006f          	j	b70 <main+0x65c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     b6c:	58070a63          	beqz	a4,1100 <main+0xbec>
            status = regs[REG_STATUS];
     b70:	0046a783          	lw	a5,4(a3)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     b74:	fff70713          	addi	a4,a4,-1
     b78:	0017f793          	andi	a5,a5,1
     b7c:	fe0788e3          	beqz	a5,b6c <main+0x658>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     b80:	02060613          	addi	a2,a2,32
     b84:	f90616e3          	bne	a2,a6,b10 <main+0x5fc>
    __asm__ volatile ("fence" ::: "memory");
     b88:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     b8c:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     b90:	800019b7          	lui	s3,0x80001
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     b94:	1396a023          	sw	s9,288(a3)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     b98:	50098793          	addi	a5,s3,1280 # 80001500 <buf_skip>
     b9c:	00078713          	mv	a4,a5
     ba0:	00f12623          	sw	a5,12(sp)
    regs[REG_VDMEM_CTRL] = ctrl;
     ba4:	000807b7          	lui	a5,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     ba8:	12e6a423          	sw	a4,296(a3)
    regs[REG_VDMEM_CTRL] = ctrl;
     bac:	10a78793          	addi	a5,a5,266 # 8010a <__neorv32_ram_size+0x7010a>
     bb0:	00001737          	lui	a4,0x1
     bb4:	12f6a623          	sw	a5,300(a3)
     bb8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
        status = regs[REG_VDMEM_CTRL];
     bbc:	f00006b7          	lui	a3,0xf0000
     bc0:	0080006f          	j	bc8 <main+0x6b4>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     bc4:	00070a63          	beqz	a4,bd8 <main+0x6c4>
        status = regs[REG_VDMEM_CTRL];
     bc8:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     bcc:	fff70713          	addi	a4,a4,-1
     bd0:	0017f793          	andi	a5,a5,1
     bd4:	fe0788e3          	beqz	a5,bc4 <main+0x6b0>
    __asm__ volatile ("fence" ::: "memory");
     bd8:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     bdc:	028aae03          	lw	t3,40(s5)
     be0:	030aa303          	lw	t1,48(s5)
     be4:	034aa883          	lw	a7,52(s5)
     be8:	03caa803          	lw	a6,60(s5)
     bec:	040aaf03          	lw	t5,64(s5)
     bf0:	024aae83          	lw	t4,36(s5)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     bf4:	000016b7          	lui	a3,0x1
     bf8:	800005b7          	lui	a1,0x80000
     bfc:	00000793          	li	a5,0
     c00:	00100713          	li	a4,1
     c04:	80168693          	addi	a3,a3,-2047 # 801 <main+0x2ed>
     c08:	50848613          	addi	a2,s1,1288
     c0c:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     c10:	504d0513          	addi	a0,s10,1284
    LOAD_MIN_QP(qi, 2U); ++qi;
     c14:	0fd1a623          	sw	t4,236(gp) # 800008ec <q_bias>
     c18:	01cc2223          	sw	t3,4(s8)
     c1c:	0e61a023          	sw	t1,224(gp) # 800008e0 <q_mult>
     c20:	011ba223          	sw	a7,4(s7)
     c24:	0d01aa23          	sw	a6,212(gp) # 800008d4 <q_shift>
     c28:	01eb2223          	sw	t5,4(s6)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     c2c:	db8ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     c30:	4e051063          	bnez	a0,1110 <main+0xbfc>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     c34:	04caae03          	lw	t3,76(s5)
     c38:	054aa303          	lw	t1,84(s5)
     c3c:	058aa883          	lw	a7,88(s5)
     c40:	060aa803          	lw	a6,96(s5)
     c44:	064aaf03          	lw	t5,100(s5)
     c48:	048aae83          	lw	t4,72(s5)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     c4c:	000016b7          	lui	a3,0x1
     c50:	50848513          	addi	a0,s1,1288
     c54:	f8000793          	li	a5,-128
     c58:	00200713          	li	a4,2
     c5c:	80168693          	addi	a3,a3,-2047 # 801 <main+0x2ed>
     c60:	504d0613          	addi	a2,s10,1284
     c64:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
    LOAD_MIN_QP(qi, 2U); ++qi;
     c68:	0fd1a623          	sw	t4,236(gp) # 800008ec <q_bias>
     c6c:	01cc2223          	sw	t3,4(s8)
     c70:	0e61a023          	sw	t1,224(gp) # 800008e0 <q_mult>
     c74:	011ba223          	sw	a7,4(s7)
     c78:	0d01aa23          	sw	a6,212(gp) # 800008d4 <q_shift>
     c7c:	01eb2223          	sw	t5,4(s6)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     c80:	d64ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     c84:	00050493          	mv	s1,a0
     c88:	48051463          	bnez	a0,1110 <main+0xbfc>
    __asm__ volatile ("fence" ::: "memory");
     c8c:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     c90:	00c12703          	lw	a4,12(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     c94:	f00007b7          	lui	a5,0xf0000
     c98:	1397a023          	sw	s9,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     c9c:	12e7a223          	sw	a4,292(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     ca0:	80003737          	lui	a4,0x80003
     ca4:	50870713          	addi	a4,a4,1288 # 80003508 <buf0>
    regs[REG_VDMEM_CTRL] = ctrl;
     ca8:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cac:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     cb0:	20168693          	addi	a3,a3,513 # 80201 <__neorv32_ram_size+0x70201>
     cb4:	00001737          	lui	a4,0x1
     cb8:	12d7a623          	sw	a3,300(a5)
     cbc:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
        status = regs[REG_VDMEM_CTRL];
     cc0:	f00006b7          	lui	a3,0xf0000
     cc4:	0080006f          	j	ccc <main+0x7b8>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     cc8:	00070a63          	beqz	a4,cdc <main+0x7c8>
        status = regs[REG_VDMEM_CTRL];
     ccc:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     cd0:	fff70713          	addi	a4,a4,-1
     cd4:	0017f793          	andi	a5,a5,1
     cd8:	fe0788e3          	beqz	a5,cc8 <main+0x7b4>
    __asm__ volatile ("fence" ::: "memory");
     cdc:	0ff0000f          	fence
     ce0:	800037b7          	lui	a5,0x80003
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ce4:	000012b7          	lui	t0,0x1
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ce8:	f0000f37          	lui	t5,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     cec:	f0000eb7          	lui	t4,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cf0:	f0000fb7          	lui	t6,0xf0000
    __asm__ volatile ("fence" ::: "memory");
     cf4:	000c8993          	mv	s3,s9
     cf8:	000a0713          	mv	a4,s4
            pushed_steps = (need_words << 2) / c_in;
     cfc:	80000e37          	lui	t3,0x80000
    __asm__ volatile ("fence" ::: "memory");
     d00:	50878c93          	addi	s9,a5,1288 # 80003508 <buf0>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     d04:	f0928293          	addi	t0,t0,-247 # f09 <main+0x9f5>
    __asm__ volatile ("fence" ::: "memory");
     d08:	00300793          	li	a5,3
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d0c:	400f0f13          	addi	t5,t5,1024 # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     d10:	440e8e93          	addi	t4,t4,1088 # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     d14:	480f8f93          	addi	t6,t6,1152 # f0000480 <__crt0_stack_top+0x6fff0480>
    __asm__ volatile ("fence" ::: "memory");
     d18:	00f12423          	sw	a5,8(sp)
     d1c:	00098a13          	mv	s4,s3
     d20:	40100d93          	li	s11,1025
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     d24:	00800793          	li	a5,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     d28:	f0000d37          	lui	s10,0xf0000
            pushed_steps = (need_words << 2) / c_in;
     d2c:	ffee0e13          	addi	t3,t3,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
     d30:	02912623          	sw	s1,44(sp)
     d34:	02512223          	sw	t0,36(sp)
     d38:	01e12823          	sw	t5,16(sp)
     d3c:	01d12a23          	sw	t4,20(sp)
     d40:	01f12c23          	sw	t6,24(sp)
     d44:	00070993          	mv	s3,a4
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     d48:	008d9713          	slli	a4,s11,0x8
     d4c:	00f764b3          	or	s1,a4,a5
     d50:	0024e793          	ori	a5,s1,2
    __asm__ volatile ("fence" ::: "memory");
     d54:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     d58:	00c12703          	lw	a4,12(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     d5c:	139d2023          	sw	s9,288(s10) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     d60:	12ed2423          	sw	a4,296(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
     d64:	00001737          	lui	a4,0x1
     d68:	12fd2623          	sw	a5,300(s10)
     d6c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
     d70:	0080006f          	j	d78 <main+0x864>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d74:	00070a63          	beqz	a4,d88 <main+0x874>
        status = regs[REG_VDMEM_CTRL];
     d78:	12cd2783          	lw	a5,300(s10)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d7c:	fff70713          	addi	a4,a4,-1
     d80:	0017f793          	andi	a5,a5,1
     d84:	fe0788e3          	beqz	a5,d74 <main+0x860>
    __asm__ volatile ("fence" ::: "memory");
     d88:	03c12023          	sw	t3,32(sp)
     d8c:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     d90:	06c9a283          	lw	t0,108(s3)
     d94:	0709af83          	lw	t6,112(s3)
     d98:	0789af03          	lw	t5,120(s3)
     d9c:	07c9ae83          	lw	t4,124(s3)
     da0:	0849a703          	lw	a4,132(s3)
     da4:	0889a783          	lw	a5,136(s3)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     da8:	000d8613          	mv	a2,s11
     dac:	000a0593          	mv	a1,s4
     db0:	000c8513          	mv	a0,s9
        LOAD_MIN_QP(qi, 2U); ++qi;
     db4:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
     db8:	01fc2223          	sw	t6,4(s8)
     dbc:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     dc0:	01dba223          	sw	t4,4(s7)
     dc4:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
     dc8:	00fb2223          	sw	a5,4(s6)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     dcc:	ea4ff0ef          	jal	470 <preact_relu_dmem_min.constprop.0.isra.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     dd0:	0909a603          	lw	a2,144(s3)
     dd4:	09c9a503          	lw	a0,156(s3)
     dd8:	0a89a583          	lw	a1,168(s3)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ddc:	02412683          	lw	a3,36(sp)
     de0:	00cd9713          	slli	a4,s11,0xc
        LOAD_MIN_QP(qi, 2U); ++qi;
     de4:	0ac9a783          	lw	a5,172(s3)
     de8:	0949ae83          	lw	t4,148(s3)
     dec:	0a09af03          	lw	t5,160(s3)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     df0:	00d76733          	or	a4,a4,a3
        LOAD_MIN_QP(qi, 2U); ++qi;
     df4:	0ea1a023          	sw	a0,224(gp) # 800008e0 <q_mult>
     df8:	0cb1aa23          	sw	a1,212(gp) # 800008d4 <q_shift>
     dfc:	00cc2023          	sw	a2,0(s8)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     e00:	00ed2623          	sw	a4,12(s10)
     e04:	00e12e23          	sw	a4,28(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e08:	01012703          	lw	a4,16(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     e0c:	01dc2223          	sw	t4,4(s8)
     e10:	00fb2223          	sw	a5,4(s6)
     e14:	01eba223          	sw	t5,4(s7)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e18:	00c72023          	sw	a2,0(a4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e1c:	000ba603          	lw	a2,0(s7)
     e20:	01412703          	lw	a4,20(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e24:	f00005b7          	lui	a1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e28:	40f007b3          	neg	a5,a5
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e2c:	00c72023          	sw	a2,0(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e30:	000b2503          	lw	a0,0(s6)
     e34:	01812703          	lw	a4,24(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e38:	f0000637          	lui	a2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e3c:	40a00533          	neg	a0,a0
     e40:	00a72023          	sw	a0,0(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e44:	41d5a223          	sw	t4,1028(a1) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e48:	45e62223          	sw	t5,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e4c:	f0000eb7          	lui	t4,0xf0000
     e50:	48fea223          	sw	a5,1156(t4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     e54:	007f07b7          	lui	a5,0x7f0
     e58:	4cfd2023          	sw	a5,1216(s10)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     e5c:	00412783          	lw	a5,4(sp)
     e60:	01000613          	li	a2,16
     e64:	f0001537          	lui	a0,0xf0001
     e68:	fc078593          	addi	a1,a5,-64 # 7effc0 <__neorv32_ram_size+0x7dffc0>
     e6c:	b54ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     e70:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     e74:	01c12703          	lw	a4,28(sp)
     e78:	02012e03          	lw	t3,32(sp)
     e7c:	014d2823          	sw	s4,16(s10)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     e80:	019d2a23          	sw	s9,20(s10)
    uint32_t pushed_steps = 0;
     e84:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     e88:	00000613          	li	a2,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     e8c:	02000513          	li	a0,32
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     e90:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     e94:	00fdf463          	bgeu	s11,a5,e9c <main+0x988>
     e98:	000d8793          	mv	a5,s11
        if (pushed_steps < need_end) {
     e9c:	00000813          	li	a6,0
     ea0:	02f5f263          	bgeu	a1,a5,ec4 <main+0x9b0>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ea4:	00179793          	slli	a5,a5,0x1
     ea8:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     eac:	0015d593          	srli	a1,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     eb0:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
     eb4:	40b80833          	sub	a6,a6,a1
            pushed_steps = (need_words << 2) / c_in;
     eb8:	0017d793          	srli	a5,a5,0x1
     ebc:	01c7f5b3          	and	a1,a5,t3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     ec0:	01481813          	slli	a6,a6,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     ec4:	40cd87b3          	sub	a5,s11,a2
     ec8:	00f57463          	bgeu	a0,a5,ed0 <main+0x9bc>
     ecc:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     ed0:	00861693          	slli	a3,a2,0x8
     ed4:	0106e6b3          	or	a3,a3,a6
     ed8:	01a79793          	slli	a5,a5,0x1a
     edc:	00d7e7b3          	or	a5,a5,a3
     ee0:	0077e793          	ori	a5,a5,7
     ee4:	000016b7          	lui	a3,0x1
     ee8:	00fd2023          	sw	a5,0(s10)
     eec:	80068693          	addi	a3,a3,-2048 # 800 <main+0x2ec>
     ef0:	0080006f          	j	ef8 <main+0x9e4>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ef4:	20068e63          	beqz	a3,1110 <main+0xbfc>
            status = regs[REG_STATUS];
     ef8:	004d2783          	lw	a5,4(s10)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     efc:	fff68693          	addi	a3,a3,-1
     f00:	0017f793          	andi	a5,a5,1
     f04:	fe0788e3          	beqz	a5,ef4 <main+0x9e0>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     f08:	02060613          	addi	a2,a2,32
     f0c:	f9b662e3          	bltu	a2,s11,e90 <main+0x97c>
     f10:	01c12e23          	sw	t3,28(sp)
    __asm__ volatile ("fence" ::: "memory");
     f14:	0ff0000f          	fence
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
     f18:	0b49a603          	lw	a2,180(s3)
     f1c:	0cc9a583          	lw	a1,204(s3)
     f20:	0c09af03          	lw	t5,192(s3)
     f24:	0d09a783          	lw	a5,208(s3)
     f28:	0c49a503          	lw	a0,196(s3)
     f2c:	0b89ae83          	lw	t4,184(s3)
     f30:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     f34:	0cb1aa23          	sw	a1,212(gp) # 800008d4 <q_shift>
     f38:	00cc2023          	sw	a2,0(s8)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f3c:	00ed2623          	sw	a4,12(s10)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f40:	01012703          	lw	a4,16(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f44:	00aba223          	sw	a0,4(s7)
     f48:	00fb2223          	sw	a5,4(s6)
     f4c:	01dc2223          	sw	t4,4(s8)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f50:	00c72023          	sw	a2,0(a4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f54:	000ba603          	lw	a2,0(s7)
     f58:	01412683          	lw	a3,20(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f5c:	f0000737          	lui	a4,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f60:	40f007b3          	neg	a5,a5
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f64:	00c6a023          	sw	a2,0(a3)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f68:	000b2583          	lw	a1,0(s6)
     f6c:	01812683          	lw	a3,24(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f70:	f0000637          	lui	a2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f74:	40b005b3          	neg	a1,a1
     f78:	00b6a023          	sw	a1,0(a3)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     f7c:	41d72223          	sw	t4,1028(a4) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     f80:	44a62223          	sw	a0,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     f84:	f0000737          	lui	a4,0xf0000
     f88:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     f8c:	007f87b7          	lui	a5,0x7f8
     f90:	4cfd2023          	sw	a5,1216(s10)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f94:	00812783          	lw	a5,8(sp)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     f98:	00412583          	lw	a1,4(sp)
     f9c:	01000613          	li	a2,16
        LOAD_MIN_QP(qi, 2U); ++qi;
     fa0:	00378793          	addi	a5,a5,3 # 7f8003 <__neorv32_ram_size+0x7e8003>
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     fa4:	f0001537          	lui	a0,0xf0001
        LOAD_MIN_QP(qi, 2U); ++qi;
     fa8:	00f12423          	sw	a5,8(sp)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     fac:	a14ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     fb0:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     fb4:	01c12e03          	lw	t3,28(sp)
     fb8:	019d2823          	sw	s9,16(s10)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     fbc:	014d2a23          	sw	s4,20(s10)
    uint32_t pushed_steps = 0;
     fc0:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     fc4:	00000613          	li	a2,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     fc8:	02000513          	li	a0,32
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     fcc:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     fd0:	00fdf463          	bgeu	s11,a5,fd8 <main+0xac4>
     fd4:	000d8793          	mv	a5,s11
        if (pushed_steps < need_end) {
     fd8:	00000693          	li	a3,0
     fdc:	02f5f263          	bgeu	a1,a5,1000 <main+0xaec>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     fe0:	00179793          	slli	a5,a5,0x1
     fe4:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     fe8:	0015d593          	srli	a1,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     fec:	0027d693          	srli	a3,a5,0x2
            input_words = need_words - start_word;
     ff0:	40b686b3          	sub	a3,a3,a1
            pushed_steps = (need_words << 2) / c_in;
     ff4:	0017d793          	srli	a5,a5,0x1
     ff8:	01c7f5b3          	and	a1,a5,t3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     ffc:	01469693          	slli	a3,a3,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1000:	40cd87b3          	sub	a5,s11,a2
    1004:	00f57463          	bgeu	a0,a5,100c <main+0xaf8>
    1008:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    100c:	00861713          	slli	a4,a2,0x8
    1010:	00d76733          	or	a4,a4,a3
    1014:	01a79793          	slli	a5,a5,0x1a
    1018:	00e7e7b3          	or	a5,a5,a4
    101c:	0077e793          	ori	a5,a5,7
    1020:	00001737          	lui	a4,0x1
    1024:	00fd2023          	sw	a5,0(s10)
    1028:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
    102c:	0080006f          	j	1034 <main+0xb20>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1030:	0e070063          	beqz	a4,1110 <main+0xbfc>
            status = regs[REG_STATUS];
    1034:	004d2783          	lw	a5,4(s10)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1038:	fff70713          	addi	a4,a4,-1
    103c:	0017f793          	andi	a5,a5,1
    1040:	fe0788e3          	beqz	a5,1030 <main+0xb1c>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1044:	02060613          	addi	a2,a2,32
    1048:	f9b662e3          	bltu	a2,s11,fcc <main+0xab8>
    __asm__ volatile ("fence" ::: "memory");
    104c:	0ff0000f          	fence
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
    1050:	0034e493          	ori	s1,s1,3
    __asm__ volatile ("fence" ::: "memory");
    1054:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    1058:	134d2023          	sw	s4,288(s10)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    105c:	139d2423          	sw	s9,296(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
    1060:	00001737          	lui	a4,0x1
    1064:	129d2623          	sw	s1,300(s10)
    1068:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
    106c:	0080006f          	j	1074 <main+0xb60>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1070:	00070a63          	beqz	a4,1084 <main+0xb70>
        status = regs[REG_VDMEM_CTRL];
    1074:	12cd2783          	lw	a5,300(s10)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1078:	fff70713          	addi	a4,a4,-1
    107c:	0017f793          	andi	a5,a5,1
    1080:	fe0788e3          	beqz	a5,1070 <main+0xb5c>
    __asm__ volatile ("fence" ::: "memory");
    1084:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
    1088:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    108c:	00c12783          	lw	a5,12(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    1090:	139d2023          	sw	s9,288(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
    1094:	00001737          	lui	a4,0x1
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    1098:	12fd2223          	sw	a5,292(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
    109c:	000407b7          	lui	a5,0x40
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    10a0:	134d2423          	sw	s4,296(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
    10a4:	20178793          	addi	a5,a5,513 # 40201 <__neorv32_ram_size+0x30201>
    10a8:	12fd2623          	sw	a5,300(s10)
    10ac:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2ec>
    10b0:	0080006f          	j	10b8 <main+0xba4>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    10b4:	00070a63          	beqz	a4,10c8 <main+0xbb4>
        status = regs[REG_VDMEM_CTRL];
    10b8:	12cd2783          	lw	a5,300(s10)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    10bc:	fff70713          	addi	a4,a4,-1
    10c0:	0017f793          	andi	a5,a5,1
    10c4:	fe0788e3          	beqz	a5,10b4 <main+0xba0>
    __asm__ volatile ("fence" ::: "memory");
    10c8:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
    10cc:	00412783          	lw	a5,4(sp)
    10d0:	00812683          	lw	a3,8(sp)
    10d4:	01b00713          	li	a4,27
    10d8:	08078793          	addi	a5,a5,128
    10dc:	00f12223          	sw	a5,4(sp)
    10e0:	06c98993          	addi	s3,s3,108
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
    10e4:	00000793          	li	a5,0
    10e8:	20100d93          	li	s11,513
    for (uint32_t b = 0; b < 8U; ++b) {
    10ec:	06e68463          	beq	a3,a4,1154 <main+0xc40>
    10f0:	000c8713          	mv	a4,s9
    10f4:	000a0c93          	mv	s9,s4
    10f8:	00070a13          	mv	s4,a4
    10fc:	c4dff06f          	j	d48 <main+0x834>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
    1100:	000025b7          	lui	a1,0x2
    1104:	2e058593          	addi	a1,a1,736 # 22e0 <__fini_array_end>
    1108:	fff50537          	lui	a0,0xfff50
    110c:	10c010ef          	jal	2218 <neorv32_uart_printf>
    1110:	00100493          	li	s1,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    1114:	07c12083          	lw	ra,124(sp)
    1118:	07812403          	lw	s0,120(sp)
    111c:	07012903          	lw	s2,112(sp)
    1120:	06c12983          	lw	s3,108(sp)
    1124:	06812a03          	lw	s4,104(sp)
    1128:	06412a83          	lw	s5,100(sp)
    112c:	06012b03          	lw	s6,96(sp)
    1130:	05c12b83          	lw	s7,92(sp)
    1134:	05812c03          	lw	s8,88(sp)
    1138:	05412c83          	lw	s9,84(sp)
    113c:	05012d03          	lw	s10,80(sp)
    1140:	04c12d83          	lw	s11,76(sp)
    1144:	00048513          	mv	a0,s1
    1148:	07412483          	lw	s1,116(sp)
    114c:	08010113          	addi	sp,sp,128
    1150:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
    1154:	3d0aae03          	lw	t3,976(s5)
    1158:	3d8aa303          	lw	t1,984(s5)
    115c:	3dcaa683          	lw	a3,988(s5)
    1160:	3e4aa703          	lw	a4,996(s5)
    1164:	3e8aa783          	lw	a5,1000(s5)
    1168:	3ccaae83          	lw	t4,972(s5)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    116c:	20100613          	li	a2,513
    1170:	000c8593          	mv	a1,s9
    1174:	000a0513          	mv	a0,s4
    LOAD_MIN_QP(qi, 2U); ++qi;
    1178:	0e61a023          	sw	t1,224(gp) # 800008e0 <q_mult>
    117c:	0fd1a623          	sw	t4,236(gp) # 800008ec <q_bias>
    1180:	01cc2223          	sw	t3,4(s8)
    1184:	00dba223          	sw	a3,4(s7)
    1188:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
    118c:	00fb2223          	sw	a5,4(s6)
    1190:	02c12483          	lw	s1,44(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    1194:	adcff0ef          	jal	470 <preact_relu_dmem_min.constprop.0.isra.0>
    LOAD_MIN_QP(qi, 3U); ++qi;
    1198:	3f0aae83          	lw	t4,1008(s5)
    119c:	3f4aa303          	lw	t1,1012(s5)
    11a0:	3f8aa803          	lw	a6,1016(s5)
    11a4:	3fcaa503          	lw	a0,1020(s5)
    11a8:	400aa583          	lw	a1,1024(s5)
    11ac:	404aa603          	lw	a2,1028(s5)
    11b0:	408aa683          	lw	a3,1032(s5)
    11b4:	40caa703          	lw	a4,1036(s5)
    11b8:	410aa783          	lw	a5,1040(s5)
    for (uint32_t c = 0; c < 3U; ++c) {
    11bc:	00001e37          	lui	t3,0x1
    LOAD_MIN_QP(qi, 3U); ++qi;
    11c0:	01dc2023          	sw	t4,0(s8)
    11c4:	006c2223          	sw	t1,4(s8)
    11c8:	010c2423          	sw	a6,8(s8)
    11cc:	00aba023          	sw	a0,0(s7)
    11d0:	00bba223          	sw	a1,4(s7)
    11d4:	00cba423          	sw	a2,8(s7)
    11d8:	00db2023          	sw	a3,0(s6)
    11dc:	00eb2223          	sw	a4,4(s6)
    11e0:	00fb2423          	sw	a5,8(s6)
    for (uint32_t c = 0; c < 3U; ++c) {
    11e4:	03810f13          	addi	t5,sp,56
    11e8:	0ec18e93          	addi	t4,gp,236 # 800008ec <q_bias>
    11ec:	0e018413          	addi	s0,gp,224 # 800008e0 <q_mult>
    11f0:	0d418313          	addi	t1,gp,212 # 800008d4 <q_shift>
    LOAD_MIN_QP(qi, 3U); ++qi;
    11f4:	00000813          	li	a6,0
    11f8:	402c8513          	addi	a0,s9,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    11fc:	400003b7          	lui	t2,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1200:	00100293          	li	t0,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1204:	f8000f93          	li	t6,-128
    1208:	07f00093          	li	ra,127
    for (uint32_t c = 0; c < 3U; ++c) {
    120c:	c06e0e13          	addi	t3,t3,-1018 # c06 <main+0x6f2>
        for (uint32_t i = 0; i < flat_len; ++i)
    1210:	800017b7          	lui	a5,0x80001
    1214:	8f878793          	addi	a5,a5,-1800 # 800008f8 <w_buf>
    1218:	00f806b3          	add	a3,a6,a5
        int32_t sum = 0;
    121c:	00000613          	li	a2,0
    LOAD_MIN_QP(qi, 3U); ++qi;
    1220:	000c8793          	mv	a5,s9
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1224:	00078703          	lb	a4,0(a5)
    1228:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    122c:	00178793          	addi	a5,a5,1
    1230:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1234:	02b70733          	mul	a4,a4,a1
    1238:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    123c:	fef514e3          	bne	a0,a5,1224 <main+0xd10>
    const int32_t corrected = raw + q_bias[ch];
    1240:	000ea703          	lw	a4,0(t4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1244:	00042783          	lw	a5,0(s0)
    const uint32_t shift = q_shift[ch];
    1248:	00032903          	lw	s2,0(t1)
    const int32_t corrected = raw + q_bias[ch];
    124c:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1250:	02f606b3          	mul	a3,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1254:	012295b3          	sll	a1,t0,s2
    1258:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    125c:	0015d713          	srli	a4,a1,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1260:	f8000893          	li	a7,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1264:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1268:	007687b3          	add	a5,a3,t2
    126c:	00d7b6b3          	sltu	a3,a5,a3
    1270:	01f7d793          	srli	a5,a5,0x1f
    1274:	00c686b3          	add	a3,a3,a2
    1278:	00169693          	slli	a3,a3,0x1
    127c:	00f6e7b3          	or	a5,a3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1280:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1284:	00f5f5b3          	and	a1,a1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1288:	00d70733          	add	a4,a4,a3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    128c:	00b73733          	sltu	a4,a4,a1
    1290:	4127d7b3          	sra	a5,a5,s2
    1294:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1298:	01f7c863          	blt	a5,t6,12a8 <main+0xd94>
    129c:	08f0cc63          	blt	ra,a5,1334 <main+0xe20>
    12a0:	01879893          	slli	a7,a5,0x18
    12a4:	4188d893          	srai	a7,a7,0x18
        out[c] = requant_sample(sum, c, -128);
    12a8:	011f0023          	sb	a7,0(t5)
    for (uint32_t c = 0; c < 3U; ++c) {
    12ac:	40280813          	addi	a6,a6,1026
    12b0:	001f0f13          	addi	t5,t5,1
    12b4:	004e8e93          	addi	t4,t4,4
    12b8:	00440413          	addi	s0,s0,4
    12bc:	00430313          	addi	t1,t1,4
    12c0:	f5c818e3          	bne	a6,t3,1210 <main+0xcfc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12c4:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    12c8:	03810683          	lb	a3,56(sp)
    12cc:	811ca7b7          	lui	a5,0x811ca
    12d0:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    12d4:	0ff6f593          	zext.b	a1,a3
    12d8:	01000837          	lui	a6,0x1000
    12dc:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    12e0:	00f5c5b3          	xor	a1,a1,a5
    12e4:	030585b3          	mul	a1,a1,a6
    12e8:	03910703          	lb	a4,57(sp)
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    12ec:	02812883          	lw	a7,40(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    12f0:	03a10783          	lb	a5,58(sp)
    12f4:	0ff77513          	zext.b	a0,a4
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    12f8:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    12fc:	0ff7f313          	zext.b	t1,a5
    1300:	00a5c5b3          	xor	a1,a1,a0
    1304:	030588b3          	mul	a7,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1308:	000025b7          	lui	a1,0x2
    130c:	2f858593          	addi	a1,a1,760 # 22f8 <__fini_array_end+0x18>
    1310:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1314:	0068c8b3          	xor	a7,a7,t1
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1318:	03088833          	mul	a6,a7,a6
    131c:	6fd000ef          	jal	2218 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    1320:	000025b7          	lui	a1,0x2
    1324:	31858593          	addi	a1,a1,792 # 2318 <__fini_array_end+0x38>
    1328:	fff50537          	lui	a0,0xfff50
    132c:	6ed000ef          	jal	2218 <neorv32_uart_printf>
    return 0;
    1330:	de5ff06f          	j	1114 <main+0xc00>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1334:	07f00893          	li	a7,127
    1338:	f71ff06f          	j	12a8 <main+0xd94>

0000133c <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    133c:	000027b7          	lui	a5,0x2
    1340:	32878793          	addi	a5,a5,808 # 2328 <__fini_array_end+0x48>
    1344:	0047a683          	lw	a3,4(a5)
    1348:	0087a703          	lw	a4,8(a5)
    134c:	0007a803          	lw	a6,0(a5)
    1350:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1354:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1358:	00d12823          	sw	a3,16(sp)
    135c:	00e12a23          	sw	a4,20(sp)
    1360:	00f12c23          	sw	a5,24(sp)
    1364:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1368:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    136c:	ffe60693          	addi	a3,a2,-2
    1370:	00e00793          	li	a5,14
    tmp[i] = 0;
    1374:	02012023          	sw	zero,32(sp)
    1378:	02012223          	sw	zero,36(sp)
    137c:	02012423          	sw	zero,40(sp)
    1380:	02012623          	sw	zero,44(sp)
    1384:	02012823          	sw	zero,48(sp)
    1388:	02012a23          	sw	zero,52(sp)
    138c:	02012c23          	sw	zero,56(sp)
    1390:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1394:	03f10713          	addi	a4,sp,63
    1398:	04d7e463          	bltu	a5,a3,13e0 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    139c:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    13a0:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    13a4:	00058693          	mv	a3,a1
    13a8:	04078793          	addi	a5,a5,64
    13ac:	002787b3          	add	a5,a5,sp
    13b0:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    13b4:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    13b8:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    13bc:	fec6f0e3          	bgeu	a3,a2,139c <neorv32_aux_itoa+0x60>
    13c0:	01c10793          	addi	a5,sp,28
    13c4:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    13c8:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    13cc:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    13d0:	00070663          	beqz	a4,13dc <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    13d4:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    13d8:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    13dc:	fef696e3          	bne	a3,a5,13c8 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    13e0:	00050023          	sb	zero,0(a0)
}
    13e4:	04010113          	addi	sp,sp,64
    13e8:	00008067          	ret

000013ec <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    13ec:	34011073          	csrw	mscratch,sp
    13f0:	f8010113          	addi	sp,sp,-128
    13f4:	00112223          	sw	ra,4(sp)
    13f8:	340110f3          	csrrw	ra,mscratch,sp
    13fc:	00112423          	sw	ra,8(sp)
    1400:	00312623          	sw	gp,12(sp)
    1404:	00412823          	sw	tp,16(sp)
    1408:	00512a23          	sw	t0,20(sp)
    140c:	00612c23          	sw	t1,24(sp)
    1410:	00712e23          	sw	t2,28(sp)
    1414:	02812023          	sw	s0,32(sp)
    1418:	02912223          	sw	s1,36(sp)
    141c:	02a12423          	sw	a0,40(sp)
    1420:	02b12623          	sw	a1,44(sp)
    1424:	02c12823          	sw	a2,48(sp)
    1428:	02d12a23          	sw	a3,52(sp)
    142c:	02e12c23          	sw	a4,56(sp)
    1430:	02f12e23          	sw	a5,60(sp)
    1434:	05012023          	sw	a6,64(sp)
    1438:	05112223          	sw	a7,68(sp)
    143c:	05212423          	sw	s2,72(sp)
    1440:	05312623          	sw	s3,76(sp)
    1444:	05412823          	sw	s4,80(sp)
    1448:	05512a23          	sw	s5,84(sp)
    144c:	05612c23          	sw	s6,88(sp)
    1450:	05712e23          	sw	s7,92(sp)
    1454:	07812023          	sw	s8,96(sp)
    1458:	07912223          	sw	s9,100(sp)
    145c:	07a12423          	sw	s10,104(sp)
    1460:	07b12623          	sw	s11,108(sp)
    1464:	07c12823          	sw	t3,112(sp)
    1468:	07d12a23          	sw	t4,116(sp)
    146c:	07e12c23          	sw	t5,120(sp)
    1470:	07f12e23          	sw	t6,124(sp)
    1474:	34202573          	csrr	a0,mcause
    1478:	01855593          	srli	a1,a0,0x18
    147c:	01f57613          	andi	a2,a0,31
    1480:	00261613          	slli	a2,a2,0x2
    1484:	00b60633          	add	a2,a2,a1
    1488:	80003517          	auipc	a0,0x80003
    148c:	08450513          	addi	a0,a0,132 # 8000450c <__neorv32_rte_vector_lut>
    1490:	00a60633          	add	a2,a2,a0
    1494:	00062603          	lw	a2,0(a2)
    1498:	000600e7          	jalr	a2
    149c:	34202573          	csrr	a0,mcause
    14a0:	00054c63          	bltz	a0,14b8 <__neorv32_rte_core+0xcc>
    14a4:	00100593          	li	a1,1
    14a8:	00b50863          	beq	a0,a1,14b8 <__neorv32_rte_core+0xcc>
    14ac:	341025f3          	csrr	a1,mepc
    14b0:	00458513          	addi	a0,a1,4
    14b4:	34151073          	csrw	mepc,a0
    14b8:	00412083          	lw	ra,4(sp)
    14bc:	00c12183          	lw	gp,12(sp)
    14c0:	01012203          	lw	tp,16(sp)
    14c4:	01412283          	lw	t0,20(sp)
    14c8:	01812303          	lw	t1,24(sp)
    14cc:	01c12383          	lw	t2,28(sp)
    14d0:	02012403          	lw	s0,32(sp)
    14d4:	02412483          	lw	s1,36(sp)
    14d8:	02812503          	lw	a0,40(sp)
    14dc:	02c12583          	lw	a1,44(sp)
    14e0:	03012603          	lw	a2,48(sp)
    14e4:	03412683          	lw	a3,52(sp)
    14e8:	03812703          	lw	a4,56(sp)
    14ec:	03c12783          	lw	a5,60(sp)
    14f0:	04012803          	lw	a6,64(sp)
    14f4:	04412883          	lw	a7,68(sp)
    14f8:	04812903          	lw	s2,72(sp)
    14fc:	04c12983          	lw	s3,76(sp)
    1500:	05012a03          	lw	s4,80(sp)
    1504:	05412a83          	lw	s5,84(sp)
    1508:	05812b03          	lw	s6,88(sp)
    150c:	05c12b83          	lw	s7,92(sp)
    1510:	06012c03          	lw	s8,96(sp)
    1514:	06412c83          	lw	s9,100(sp)
    1518:	06812d03          	lw	s10,104(sp)
    151c:	06c12d83          	lw	s11,108(sp)
    1520:	07012e03          	lw	t3,112(sp)
    1524:	07412e83          	lw	t4,116(sp)
    1528:	07812f03          	lw	t5,120(sp)
    152c:	07c12f83          	lw	t6,124(sp)
    1530:	00812103          	lw	sp,8(sp)
    1534:	30200073          	mret

00001538 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1538:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    153c:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1540:	02112e23          	sw	ra,60(sp)
    1544:	02912a23          	sw	s1,52(sp)
    1548:	03212823          	sw	s2,48(sp)
    154c:	03312623          	sw	s3,44(sp)
    1550:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1554:	00d000ef          	jal	1d60 <neorv32_uart_available>
    1558:	0c051463          	bnez	a0,1620 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    155c:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1560:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1564:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1568:	08078e63          	beqz	a5,1604 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    156c:	7f4000ef          	jal	1d60 <neorv32_uart_available>
    1570:	0c051263          	bnez	a0,1634 <__neorv32_rte_panic+0xfc>
    1574:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1578:	00b7d713          	srli	a4,a5,0xb
    157c:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1580:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1584:	04070263          	beqz	a4,15c8 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1588:	7d8000ef          	jal	1d60 <neorv32_uart_available>
    158c:	0a051e63          	bnez	a0,1648 <__neorv32_rte_panic+0x110>
    1590:	34202973          	csrr	s2,mcause
  switch (cause) {
    1594:	00b00793          	li	a5,11
    1598:	0527fa63          	bgeu	a5,s2,15ec <__neorv32_rte_panic+0xb4>
    159c:	800007b7          	lui	a5,0x80000
    15a0:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    15a4:	00f907b3          	add	a5,s2,a5
    15a8:	01c00713          	li	a4,28
    15ac:	0af76863          	bltu	a4,a5,165c <__neorv32_rte_panic+0x124>
    15b0:	00002737          	lui	a4,0x2
    15b4:	00279793          	slli	a5,a5,0x2
    15b8:	66070713          	addi	a4,a4,1632 # 2660 <__fini_array_end+0x380>
    15bc:	00e787b3          	add	a5,a5,a4
    15c0:	0007a783          	lw	a5,0(a5)
    15c4:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c8:	798000ef          	jal	1d60 <neorv32_uart_available>
    15cc:	fc0502e3          	beqz	a0,1590 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    15d0:	000025b7          	lui	a1,0x2
    15d4:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x8c>
    15d8:	fff50537          	lui	a0,0xfff50
    15dc:	06d000ef          	jal	1e48 <neorv32_uart_puts>
    15e0:	34202973          	csrr	s2,mcause
  switch (cause) {
    15e4:	00b00793          	li	a5,11
    15e8:	fb27eae3          	bltu	a5,s2,159c <__neorv32_rte_panic+0x64>
    15ec:	00002737          	lui	a4,0x2
    15f0:	00291793          	slli	a5,s2,0x2
    15f4:	6d470713          	addi	a4,a4,1748 # 26d4 <__fini_array_end+0x3f4>
    15f8:	00e787b3          	add	a5,a5,a4
    15fc:	0007a783          	lw	a5,0(a5)
    1600:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1604:	75c000ef          	jal	1d60 <neorv32_uart_available>
    1608:	f60506e3          	beqz	a0,1574 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    160c:	000025b7          	lui	a1,0x2
    1610:	36058593          	addi	a1,a1,864 # 2360 <__fini_array_end+0x80>
    1614:	fff50537          	lui	a0,0xfff50
    1618:	031000ef          	jal	1e48 <neorv32_uart_puts>
}
    161c:	f59ff06f          	j	1574 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1620:	000025b7          	lui	a1,0x2
    1624:	33c58593          	addi	a1,a1,828 # 233c <__fini_array_end+0x5c>
    1628:	fff50537          	lui	a0,0xfff50
    162c:	01d000ef          	jal	1e48 <neorv32_uart_puts>
}
    1630:	f2dff06f          	j	155c <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1634:	000025b7          	lui	a1,0x2
    1638:	35858593          	addi	a1,a1,856 # 2358 <__fini_array_end+0x78>
    163c:	fff50537          	lui	a0,0xfff50
    1640:	009000ef          	jal	1e48 <neorv32_uart_puts>
}
    1644:	f31ff06f          	j	1574 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1648:	000025b7          	lui	a1,0x2
    164c:	36858593          	addi	a1,a1,872 # 2368 <__fini_array_end+0x88>
    1650:	fff50537          	lui	a0,0xfff50
    1654:	7f4000ef          	jal	1e48 <neorv32_uart_puts>
}
    1658:	f39ff06f          	j	1590 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    165c:	fff50537          	lui	a0,0xfff50
    1660:	700000ef          	jal	1d60 <neorv32_uart_available>
    1664:	64051863          	bnez	a0,1cb4 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1668:	000024b7          	lui	s1,0x2
    166c:	64c48493          	addi	s1,s1,1612 # 264c <__fini_array_end+0x36c>
    1670:	0004a583          	lw	a1,0(s1)
    1674:	0044a603          	lw	a2,4(s1)
    1678:	0084a683          	lw	a3,8(s1)
    167c:	00c4a703          	lw	a4,12(s1)
    1680:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1684:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1688:	00b12623          	sw	a1,12(sp)
    168c:	00c12823          	sw	a2,16(sp)
    1690:	00d12a23          	sw	a3,20(sp)
    1694:	00e12c23          	sw	a4,24(sp)
    1698:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    169c:	6c4000ef          	jal	1d60 <neorv32_uart_available>
    16a0:	50051c63          	bnez	a0,1bb8 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16a4:	00100993          	li	s3,1
    16a8:	0480006f          	j	16f0 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16ac:	fff50537          	lui	a0,0xfff50
    16b0:	000024b7          	lui	s1,0x2
    16b4:	6ac000ef          	jal	1d60 <neorv32_uart_available>
    16b8:	64c48493          	addi	s1,s1,1612 # 264c <__fini_array_end+0x36c>
    16bc:	fe0504e3          	beqz	a0,16a4 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    16c0:	000025b7          	lui	a1,0x2
    16c4:	3a058593          	addi	a1,a1,928 # 23a0 <__fini_array_end+0xc0>
    16c8:	fff50537          	lui	a0,0xfff50
    16cc:	77c000ef          	jal	1e48 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16d0:	00100993          	li	s3,1
    16d4:	01c0006f          	j	16f0 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16d8:	fff50537          	lui	a0,0xfff50
    16dc:	684000ef          	jal	1d60 <neorv32_uart_available>
    16e0:	5e051463          	bnez	a0,1cc8 <__neorv32_rte_panic_halt+0x4a8>
    16e4:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    16e8:	00000993          	li	s3,0
    16ec:	64c48493          	addi	s1,s1,1612 # 264c <__fini_array_end+0x36c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16f0:	fff50537          	lui	a0,0xfff50
    16f4:	66c000ef          	jal	1d60 <neorv32_uart_available>
    16f8:	58051063          	bnez	a0,1c78 <__neorv32_rte_panic_halt+0x458>
    16fc:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1700:	0004a583          	lw	a1,0(s1)
    1704:	0044a603          	lw	a2,4(s1)
    1708:	0084a683          	lw	a3,8(s1)
    170c:	00c4a703          	lw	a4,12(s1)
    1710:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1714:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1718:	00b12623          	sw	a1,12(sp)
    171c:	00c12823          	sw	a2,16(sp)
    1720:	00d12a23          	sw	a3,20(sp)
    1724:	00e12c23          	sw	a4,24(sp)
    1728:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    172c:	634000ef          	jal	1d60 <neorv32_uart_available>
    1730:	4e051863          	bnez	a0,1c20 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1734:	fff50537          	lui	a0,0xfff50
    1738:	628000ef          	jal	1d60 <neorv32_uart_available>
    173c:	4c051863          	bnez	a0,1c0c <__neorv32_rte_panic_halt+0x3ec>
    1740:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1744:	0004a583          	lw	a1,0(s1)
    1748:	0044a603          	lw	a2,4(s1)
    174c:	0084a683          	lw	a3,8(s1)
    1750:	00c4a703          	lw	a4,12(s1)
    1754:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1758:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    175c:	00b12623          	sw	a1,12(sp)
    1760:	00c12823          	sw	a2,16(sp)
    1764:	00d12a23          	sw	a3,20(sp)
    1768:	00e12c23          	sw	a4,24(sp)
    176c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1770:	5f0000ef          	jal	1d60 <neorv32_uart_available>
    1774:	02051a63          	bnez	a0,17a8 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1778:	08094063          	bltz	s2,17f8 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    177c:	08099c63          	bnez	s3,1814 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1780:	fff50537          	lui	a0,0xfff50
    1784:	5dc000ef          	jal	1d60 <neorv32_uart_available>
    1788:	0a051663          	bnez	a0,1834 <__neorv32_rte_panic_halt+0x14>
}
    178c:	03c12083          	lw	ra,60(sp)
    1790:	03412483          	lw	s1,52(sp)
    1794:	03012903          	lw	s2,48(sp)
    1798:	02c12983          	lw	s3,44(sp)
    179c:	02812a03          	lw	s4,40(sp)
    17a0:	04010113          	addi	sp,sp,64
    17a4:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    17a8:	03000593          	li	a1,48
    17ac:	fff50537          	lui	a0,0xfff50
    17b0:	02812c23          	sw	s0,56(sp)
    17b4:	680000ef          	jal	1e34 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    17b8:	07800593          	li	a1,120
    17bc:	fff50537          	lui	a0,0xfff50
    17c0:	674000ef          	jal	1e34 <neorv32_uart_putc>
    17c4:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    17c8:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17cc:	008a57b3          	srl	a5,s4,s0
    17d0:	00f7f793          	andi	a5,a5,15
    17d4:	02078793          	addi	a5,a5,32
    17d8:	002787b3          	add	a5,a5,sp
    17dc:	fec7c583          	lbu	a1,-20(a5)
    17e0:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    17e4:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17e8:	64c000ef          	jal	1e34 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    17ec:	fe9410e3          	bne	s0,s1,17cc <__neorv32_rte_panic+0x294>
    17f0:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    17f4:	f80954e3          	bgez	s2,177c <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f8:	fff50537          	lui	a0,0xfff50
    17fc:	564000ef          	jal	1d60 <neorv32_uart_available>
    1800:	4a051063          	bnez	a0,1ca0 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1804:	00100793          	li	a5,1
    1808:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    180c:	3047b073          	csrc	mie,a5
  if (fatal) {
    1810:	f60988e3          	beqz	s3,1780 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1814:	fff50537          	lui	a0,0xfff50
    1818:	548000ef          	jal	1d60 <neorv32_uart_available>
    181c:	46051863          	bnez	a0,1c8c <__neorv32_rte_panic_halt+0x46c>

00001820 <__neorv32_rte_panic_halt>:
    asm volatile (
    1820:	10500073          	wfi
    1824:	ffdff06f          	j	1820 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1828:	fff50537          	lui	a0,0xfff50
    182c:	534000ef          	jal	1d60 <neorv32_uart_available>
    1830:	f4050ee3          	beqz	a0,178c <__neorv32_rte_panic+0x254>
}
    1834:	03c12083          	lw	ra,60(sp)
    1838:	03412483          	lw	s1,52(sp)
    183c:	03012903          	lw	s2,48(sp)
    1840:	02c12983          	lw	s3,44(sp)
    1844:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1848:	000025b7          	lui	a1,0x2
    184c:	63058593          	addi	a1,a1,1584 # 2630 <__fini_array_end+0x350>
    1850:	fff50537          	lui	a0,0xfff50
}
    1854:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1858:	5f00006f          	j	1e48 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    185c:	fff50537          	lui	a0,0xfff50
    1860:	500000ef          	jal	1d60 <neorv32_uart_available>
    1864:	46051c63          	bnez	a0,1cdc <__neorv32_rte_panic_halt+0x4bc>
    1868:	000024b7          	lui	s1,0x2
    186c:	64c48493          	addi	s1,s1,1612 # 264c <__fini_array_end+0x36c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1870:	00100993          	li	s3,1
    1874:	e7dff06f          	j	16f0 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1878:	fff50537          	lui	a0,0xfff50
    187c:	4e4000ef          	jal	1d60 <neorv32_uart_available>
    1880:	e60502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1884:	000025b7          	lui	a1,0x2
    1888:	40458593          	addi	a1,a1,1028 # 2404 <__fini_array_end+0x124>
    188c:	fff50537          	lui	a0,0xfff50
    1890:	5b8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1894:	e51ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1898:	fff50537          	lui	a0,0xfff50
    189c:	4c4000ef          	jal	1d60 <neorv32_uart_available>
    18a0:	e40502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a4:	000025b7          	lui	a1,0x2
    18a8:	42058593          	addi	a1,a1,1056 # 2420 <__fini_array_end+0x140>
    18ac:	fff50537          	lui	a0,0xfff50
    18b0:	598000ef          	jal	1e48 <neorv32_uart_puts>
}
    18b4:	e31ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b8:	fff50537          	lui	a0,0xfff50
    18bc:	4a4000ef          	jal	1d60 <neorv32_uart_available>
    18c0:	e20502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c4:	000025b7          	lui	a1,0x2
    18c8:	43458593          	addi	a1,a1,1076 # 2434 <__fini_array_end+0x154>
    18cc:	fff50537          	lui	a0,0xfff50
    18d0:	578000ef          	jal	1e48 <neorv32_uart_puts>
}
    18d4:	e11ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18d8:	fff50537          	lui	a0,0xfff50
    18dc:	484000ef          	jal	1d60 <neorv32_uart_available>
    18e0:	e00502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18e4:	000025b7          	lui	a1,0x2
    18e8:	45458593          	addi	a1,a1,1108 # 2454 <__fini_array_end+0x174>
    18ec:	fff50537          	lui	a0,0xfff50
    18f0:	558000ef          	jal	1e48 <neorv32_uart_puts>
}
    18f4:	df1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	464000ef          	jal	1d60 <neorv32_uart_available>
    1900:	de0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1904:	000025b7          	lui	a1,0x2
    1908:	3d858593          	addi	a1,a1,984 # 23d8 <__fini_array_end+0xf8>
    190c:	fff50537          	lui	a0,0xfff50
    1910:	538000ef          	jal	1e48 <neorv32_uart_puts>
}
    1914:	dd1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1918:	fff50537          	lui	a0,0xfff50
    191c:	444000ef          	jal	1d60 <neorv32_uart_available>
    1920:	dc0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1924:	000025b7          	lui	a1,0x2
    1928:	3f058593          	addi	a1,a1,1008 # 23f0 <__fini_array_end+0x110>
    192c:	fff50537          	lui	a0,0xfff50
    1930:	518000ef          	jal	1e48 <neorv32_uart_puts>
}
    1934:	db1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1938:	fff50537          	lui	a0,0xfff50
    193c:	424000ef          	jal	1d60 <neorv32_uart_available>
    1940:	da0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1944:	000025b7          	lui	a1,0x2
    1948:	3c058593          	addi	a1,a1,960 # 23c0 <__fini_array_end+0xe0>
    194c:	fff50537          	lui	a0,0xfff50
    1950:	4f8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1954:	d91ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1958:	fff50537          	lui	a0,0xfff50
    195c:	404000ef          	jal	1d60 <neorv32_uart_available>
    1960:	d80502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1964:	000025b7          	lui	a1,0x2
    1968:	4a058593          	addi	a1,a1,1184 # 24a0 <__fini_array_end+0x1c0>
    196c:	fff50537          	lui	a0,0xfff50
    1970:	4d8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1974:	d71ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1978:	fff50537          	lui	a0,0xfff50
    197c:	3e4000ef          	jal	1d60 <neorv32_uart_available>
    1980:	d60502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1984:	000025b7          	lui	a1,0x2
    1988:	48c58593          	addi	a1,a1,1164 # 248c <__fini_array_end+0x1ac>
    198c:	fff50537          	lui	a0,0xfff50
    1990:	4b8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1994:	d51ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1998:	fff50537          	lui	a0,0xfff50
    199c:	3c4000ef          	jal	1d60 <neorv32_uart_available>
    19a0:	d40502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19a4:	000025b7          	lui	a1,0x2
    19a8:	5b458593          	addi	a1,a1,1460 # 25b4 <__fini_array_end+0x2d4>
    19ac:	fff50537          	lui	a0,0xfff50
    19b0:	498000ef          	jal	1e48 <neorv32_uart_puts>
}
    19b4:	d31ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b8:	fff50537          	lui	a0,0xfff50
    19bc:	3a4000ef          	jal	1d60 <neorv32_uart_available>
    19c0:	d20502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19c4:	000025b7          	lui	a1,0x2
    19c8:	4dc58593          	addi	a1,a1,1244 # 24dc <__fini_array_end+0x1fc>
    19cc:	fff50537          	lui	a0,0xfff50
    19d0:	478000ef          	jal	1e48 <neorv32_uart_puts>
}
    19d4:	d11ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19d8:	fff50537          	lui	a0,0xfff50
    19dc:	384000ef          	jal	1d60 <neorv32_uart_available>
    19e0:	d00502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e4:	000025b7          	lui	a1,0x2
    19e8:	5a458593          	addi	a1,a1,1444 # 25a4 <__fini_array_end+0x2c4>
    19ec:	fff50537          	lui	a0,0xfff50
    19f0:	458000ef          	jal	1e48 <neorv32_uart_puts>
}
    19f4:	cf1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f8:	fff50537          	lui	a0,0xfff50
    19fc:	364000ef          	jal	1d60 <neorv32_uart_available>
    1a00:	ce0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a04:	000025b7          	lui	a1,0x2
    1a08:	4cc58593          	addi	a1,a1,1228 # 24cc <__fini_array_end+0x1ec>
    1a0c:	fff50537          	lui	a0,0xfff50
    1a10:	438000ef          	jal	1e48 <neorv32_uart_puts>
}
    1a14:	cd1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a18:	fff50537          	lui	a0,0xfff50
    1a1c:	344000ef          	jal	1d60 <neorv32_uart_available>
    1a20:	cc0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a24:	000025b7          	lui	a1,0x2
    1a28:	4b858593          	addi	a1,a1,1208 # 24b8 <__fini_array_end+0x1d8>
    1a2c:	fff50537          	lui	a0,0xfff50
    1a30:	418000ef          	jal	1e48 <neorv32_uart_puts>
}
    1a34:	cb1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a38:	fff50537          	lui	a0,0xfff50
    1a3c:	324000ef          	jal	1d60 <neorv32_uart_available>
    1a40:	ca0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a44:	000025b7          	lui	a1,0x2
    1a48:	59058593          	addi	a1,a1,1424 # 2590 <__fini_array_end+0x2b0>
    1a4c:	fff50537          	lui	a0,0xfff50
    1a50:	3f8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1a54:	c91ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a58:	fff50537          	lui	a0,0xfff50
    1a5c:	304000ef          	jal	1d60 <neorv32_uart_available>
    1a60:	c80502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a64:	000025b7          	lui	a1,0x2
    1a68:	58058593          	addi	a1,a1,1408 # 2580 <__fini_array_end+0x2a0>
    1a6c:	fff50537          	lui	a0,0xfff50
    1a70:	3d8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1a74:	c71ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a78:	fff50537          	lui	a0,0xfff50
    1a7c:	2e4000ef          	jal	1d60 <neorv32_uart_available>
    1a80:	c60502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a84:	000025b7          	lui	a1,0x2
    1a88:	57058593          	addi	a1,a1,1392 # 2570 <__fini_array_end+0x290>
    1a8c:	fff50537          	lui	a0,0xfff50
    1a90:	3b8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1a94:	c51ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a98:	fff50537          	lui	a0,0xfff50
    1a9c:	2c4000ef          	jal	1d60 <neorv32_uart_available>
    1aa0:	c40502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa4:	000025b7          	lui	a1,0x2
    1aa8:	56058593          	addi	a1,a1,1376 # 2560 <__fini_array_end+0x280>
    1aac:	fff50537          	lui	a0,0xfff50
    1ab0:	398000ef          	jal	1e48 <neorv32_uart_puts>
}
    1ab4:	c31ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ab8:	fff50537          	lui	a0,0xfff50
    1abc:	2a4000ef          	jal	1d60 <neorv32_uart_available>
    1ac0:	c20502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac4:	000025b7          	lui	a1,0x2
    1ac8:	55058593          	addi	a1,a1,1360 # 2550 <__fini_array_end+0x270>
    1acc:	fff50537          	lui	a0,0xfff50
    1ad0:	378000ef          	jal	1e48 <neorv32_uart_puts>
}
    1ad4:	c11ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad8:	fff50537          	lui	a0,0xfff50
    1adc:	284000ef          	jal	1d60 <neorv32_uart_available>
    1ae0:	c00502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ae4:	000025b7          	lui	a1,0x2
    1ae8:	54058593          	addi	a1,a1,1344 # 2540 <__fini_array_end+0x260>
    1aec:	fff50537          	lui	a0,0xfff50
    1af0:	358000ef          	jal	1e48 <neorv32_uart_puts>
}
    1af4:	bf1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1af8:	fff50537          	lui	a0,0xfff50
    1afc:	264000ef          	jal	1d60 <neorv32_uart_available>
    1b00:	be0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b04:	000025b7          	lui	a1,0x2
    1b08:	53058593          	addi	a1,a1,1328 # 2530 <__fini_array_end+0x250>
    1b0c:	fff50537          	lui	a0,0xfff50
    1b10:	338000ef          	jal	1e48 <neorv32_uart_puts>
}
    1b14:	bd1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b18:	fff50537          	lui	a0,0xfff50
    1b1c:	244000ef          	jal	1d60 <neorv32_uart_available>
    1b20:	bc0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b24:	000025b7          	lui	a1,0x2
    1b28:	52058593          	addi	a1,a1,1312 # 2520 <__fini_array_end+0x240>
    1b2c:	fff50537          	lui	a0,0xfff50
    1b30:	318000ef          	jal	1e48 <neorv32_uart_puts>
}
    1b34:	bb1ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b38:	fff50537          	lui	a0,0xfff50
    1b3c:	224000ef          	jal	1d60 <neorv32_uart_available>
    1b40:	ba0502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b44:	000025b7          	lui	a1,0x2
    1b48:	50c58593          	addi	a1,a1,1292 # 250c <__fini_array_end+0x22c>
    1b4c:	fff50537          	lui	a0,0xfff50
    1b50:	2f8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1b54:	b91ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b58:	fff50537          	lui	a0,0xfff50
    1b5c:	204000ef          	jal	1d60 <neorv32_uart_available>
    1b60:	b80502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b64:	000025b7          	lui	a1,0x2
    1b68:	4fc58593          	addi	a1,a1,1276 # 24fc <__fini_array_end+0x21c>
    1b6c:	fff50537          	lui	a0,0xfff50
    1b70:	2d8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1b74:	b71ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b78:	fff50537          	lui	a0,0xfff50
    1b7c:	1e4000ef          	jal	1d60 <neorv32_uart_available>
    1b80:	b60502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b84:	000025b7          	lui	a1,0x2
    1b88:	4ec58593          	addi	a1,a1,1260 # 24ec <__fini_array_end+0x20c>
    1b8c:	fff50537          	lui	a0,0xfff50
    1b90:	2b8000ef          	jal	1e48 <neorv32_uart_puts>
}
    1b94:	b51ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b98:	fff50537          	lui	a0,0xfff50
    1b9c:	1c4000ef          	jal	1d60 <neorv32_uart_available>
    1ba0:	b40502e3          	beqz	a0,16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ba4:	000025b7          	lui	a1,0x2
    1ba8:	47458593          	addi	a1,a1,1140 # 2474 <__fini_array_end+0x194>
    1bac:	fff50537          	lui	a0,0xfff50
    1bb0:	298000ef          	jal	1e48 <neorv32_uart_puts>
}
    1bb4:	b31ff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1bb8:	03000593          	li	a1,48
    1bbc:	fff50537          	lui	a0,0xfff50
    1bc0:	02812c23          	sw	s0,56(sp)
    1bc4:	270000ef          	jal	1e34 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1bc8:	07800593          	li	a1,120
    1bcc:	fff50537          	lui	a0,0xfff50
    1bd0:	264000ef          	jal	1e34 <neorv32_uart_putc>
    1bd4:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1bd8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1bdc:	008957b3          	srl	a5,s2,s0
    1be0:	00f7f793          	andi	a5,a5,15
    1be4:	02078793          	addi	a5,a5,32
    1be8:	002787b3          	add	a5,a5,sp
    1bec:	fec7c583          	lbu	a1,-20(a5)
    1bf0:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1bf4:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1bf8:	23c000ef          	jal	1e34 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1bfc:	ff3410e3          	bne	s0,s3,1bdc <__neorv32_rte_panic_halt+0x3bc>
    1c00:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1c04:	00100993          	li	s3,1
    1c08:	ae9ff06f          	j	16f0 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c0c:	000025b7          	lui	a1,0x2
    1c10:	5e058593          	addi	a1,a1,1504 # 25e0 <__fini_array_end+0x300>
    1c14:	fff50537          	lui	a0,0xfff50
    1c18:	230000ef          	jal	1e48 <neorv32_uart_puts>
}
    1c1c:	b25ff06f          	j	1740 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c20:	03000593          	li	a1,48
    1c24:	fff50537          	lui	a0,0xfff50
    1c28:	02812c23          	sw	s0,56(sp)
    1c2c:	03512223          	sw	s5,36(sp)
    1c30:	204000ef          	jal	1e34 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1c34:	07800593          	li	a1,120
    1c38:	fff50537          	lui	a0,0xfff50
    1c3c:	1f8000ef          	jal	1e34 <neorv32_uart_putc>
    1c40:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1c44:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c48:	008a57b3          	srl	a5,s4,s0
    1c4c:	00f7f793          	andi	a5,a5,15
    1c50:	02078793          	addi	a5,a5,32
    1c54:	002787b3          	add	a5,a5,sp
    1c58:	fec7c583          	lbu	a1,-20(a5)
    1c5c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1c60:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c64:	1d0000ef          	jal	1e34 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1c68:	ff5410e3          	bne	s0,s5,1c48 <__neorv32_rte_panic_halt+0x428>
    1c6c:	03812403          	lw	s0,56(sp)
    1c70:	02412a83          	lw	s5,36(sp)
    1c74:	ac1ff06f          	j	1734 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c78:	000025b7          	lui	a1,0x2
    1c7c:	5d858593          	addi	a1,a1,1496 # 25d8 <__fini_array_end+0x2f8>
    1c80:	fff50537          	lui	a0,0xfff50
    1c84:	1c4000ef          	jal	1e48 <neorv32_uart_puts>
}
    1c88:	a75ff06f          	j	16fc <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c8c:	000025b7          	lui	a1,0x2
    1c90:	60058593          	addi	a1,a1,1536 # 2600 <__fini_array_end+0x320>
    1c94:	fff50537          	lui	a0,0xfff50
    1c98:	1b0000ef          	jal	1e48 <neorv32_uart_puts>
}
    1c9c:	b85ff06f          	j	1820 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ca0:	000025b7          	lui	a1,0x2
    1ca4:	5e858593          	addi	a1,a1,1512 # 25e8 <__fini_array_end+0x308>
    1ca8:	fff50537          	lui	a0,0xfff50
    1cac:	19c000ef          	jal	1e48 <neorv32_uart_puts>
}
    1cb0:	b55ff06f          	j	1804 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cb4:	000025b7          	lui	a1,0x2
    1cb8:	5c458593          	addi	a1,a1,1476 # 25c4 <__fini_array_end+0x2e4>
    1cbc:	fff50537          	lui	a0,0xfff50
    1cc0:	188000ef          	jal	1e48 <neorv32_uart_puts>
}
    1cc4:	9a5ff06f          	j	1668 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cc8:	000025b7          	lui	a1,0x2
    1ccc:	38c58593          	addi	a1,a1,908 # 238c <__fini_array_end+0xac>
    1cd0:	fff50537          	lui	a0,0xfff50
    1cd4:	174000ef          	jal	1e48 <neorv32_uart_puts>
}
    1cd8:	a0dff06f          	j	16e4 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cdc:	000025b7          	lui	a1,0x2
    1ce0:	37058593          	addi	a1,a1,880 # 2370 <__fini_array_end+0x90>
    1ce4:	fff50537          	lui	a0,0xfff50
    1ce8:	160000ef          	jal	1e48 <neorv32_uart_puts>
    1cec:	b7dff06f          	j	1868 <__neorv32_rte_panic_halt+0x48>

00001cf0 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1cf0:	000027b7          	lui	a5,0x2
    1cf4:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x2c8>
    1cf8:	30079073          	csrw	mstatus,a5
    1cfc:	00000793          	li	a5,0
    1d00:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1d04:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1d08:	04079063          	bnez	a5,1d48 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d0c:	000015b7          	lui	a1,0x1
    1d10:	80004637          	lui	a2,0x80004
    1d14:	53858593          	addi	a1,a1,1336 # 1538 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1d18:	00000713          	li	a4,0
    1d1c:	50c60613          	addi	a2,a2,1292 # 8000450c <__neorv32_rte_vector_lut>
    1d20:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d24:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d28:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d2c:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d30:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d34:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d38:	00f607b3          	add	a5,a2,a5
    1d3c:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1d40:	00170713          	addi	a4,a4,1
    1d44:	fea710e3          	bne	a4,a0,1d24 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1d48:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1d4c:	000017b7          	lui	a5,0x1
    1d50:	3ec78793          	addi	a5,a5,1004 # 13ec <__neorv32_rte_core>
    1d54:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1d58:	30579073          	csrw	mtvec,a5
}
    1d5c:	00008067          	ret

00001d60 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1d60:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1d64:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1d68:	02e50463          	beq	a0,a4,1d90 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1d6c:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1d70:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1d74:	00e78463          	beq	a5,a4,1d7c <neorv32_uart_available+0x1c>
  }
}
    1d78:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1d7c:	fffe07b7          	lui	a5,0xfffe0
    1d80:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1d84:	020007b7          	lui	a5,0x2000
    1d88:	00f57533          	and	a0,a0,a5
}
    1d8c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1d90:	fffe07b7          	lui	a5,0xfffe0
    1d94:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1d98:	000207b7          	lui	a5,0x20
    1d9c:	00f57533          	and	a0,a0,a5
    1da0:	00008067          	ret

00001da4 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1da4:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1da8:	fffe07b7          	lui	a5,0xfffe0
    1dac:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1db0:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1db4:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1db8:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1dbc:	00000693          	li	a3,0
    1dc0:	02f77c63          	bgeu	a4,a5,1df8 <neorv32_uart_setup+0x54>
    1dc4:	3ff00593          	li	a1,1023
    1dc8:	0100006f          	j	1dd8 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1dcc:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1dd0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1dd4:	00f5fe63          	bgeu	a1,a5,1df0 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1dd8:	ffe68713          	addi	a4,a3,-2
    1ddc:	ffd77713          	andi	a4,a4,-3
    1de0:	fe0716e3          	bnez	a4,1dcc <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1de4:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1de8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1dec:	fef5e6e3          	bltu	a1,a5,1dd8 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1df0:	00369693          	slli	a3,a3,0x3
    1df4:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1df8:	fff78793          	addi	a5,a5,-1
    1dfc:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e00:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e04:	00679793          	slli	a5,a5,0x6
    1e08:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd760>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e0c:	00e67733          	and	a4,a2,a4
    1e10:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e14:	00b7f7b3          	and	a5,a5,a1
    1e18:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e1c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1e20:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e24:	00d50463          	beq	a0,a3,1e2c <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e28:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1e2c:	00e52023          	sw	a4,0(a0)
}
    1e30:	00008067          	ret

00001e34 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e34:	00052783          	lw	a5,0(a0)
    1e38:	00c79713          	slli	a4,a5,0xc
    1e3c:	fe075ce3          	bgez	a4,1e34 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e40:	00b52223          	sw	a1,4(a0)
}
    1e44:	00008067          	ret

00001e48 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1e48:	0005c683          	lbu	a3,0(a1)
    1e4c:	00158613          	addi	a2,a1,1
    1e50:	02068663          	beqz	a3,1e7c <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1e54:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e58:	00d00813          	li	a6,13
    if (c == '\n') {
    1e5c:	02b68263          	beq	a3,a1,1e80 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e60:	00052783          	lw	a5,0(a0)
    1e64:	00c79713          	slli	a4,a5,0xc
    1e68:	fe075ce3          	bgez	a4,1e60 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e6c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1e70:	00064683          	lbu	a3,0(a2)
    1e74:	00160613          	addi	a2,a2,1
    1e78:	fe0692e3          	bnez	a3,1e5c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1e7c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e80:	00052783          	lw	a5,0(a0)
    1e84:	00c79713          	slli	a4,a5,0xc
    1e88:	fe075ce3          	bgez	a4,1e80 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e8c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e90:	fd1ff06f          	j	1e60 <neorv32_uart_puts+0x18>

00001e94 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1e94:	fa010113          	addi	sp,sp,-96
    1e98:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1e9c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1ea0:	00012623          	sw	zero,12(sp)
    1ea4:	00012823          	sw	zero,16(sp)
    1ea8:	00012a23          	sw	zero,20(sp)
    1eac:	00012c23          	sw	zero,24(sp)
    1eb0:	00012e23          	sw	zero,28(sp)
    1eb4:	02012023          	sw	zero,32(sp)
    1eb8:	02012223          	sw	zero,36(sp)
    1ebc:	02012423          	sw	zero,40(sp)
    1ec0:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1ec4:	0c070663          	beqz	a4,1f90 <neorv32_uart_vprintf+0xfc>
    1ec8:	05212823          	sw	s2,80(sp)
    1ecc:	05312623          	sw	s3,76(sp)
    1ed0:	00002937          	lui	s2,0x2
    1ed4:	000029b7          	lui	s3,0x2
    1ed8:	04812c23          	sw	s0,88(sp)
    1edc:	04912a23          	sw	s1,84(sp)
    1ee0:	05412423          	sw	s4,72(sp)
    1ee4:	05512223          	sw	s5,68(sp)
    1ee8:	00060813          	mv	a6,a2
    1eec:	05612023          	sw	s6,64(sp)
    1ef0:	03712e23          	sw	s7,60(sp)
    1ef4:	00050413          	mv	s0,a0
    1ef8:	00158613          	addi	a2,a1,1
    1efc:	02500493          	li	s1,37
    1f00:	00a00a93          	li	s5,10
    1f04:	75d90913          	addi	s2,s2,1885 # 275d <_ctype_+0x1>
    1f08:	00100a13          	li	s4,1
    1f0c:	70498993          	addi	s3,s3,1796 # 2704 <__fini_array_end+0x424>
    if (c == '%') {
    1f10:	2a971c63          	bne	a4,s1,21c8 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1f14:	0015c783          	lbu	a5,1(a1)
    1f18:	00258b13          	addi	s6,a1,2
    1f1c:	01278733          	add	a4,a5,s2
    1f20:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1f24:	00377713          	andi	a4,a4,3
    1f28:	09470c63          	beq	a4,s4,1fc0 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1f2c:	02978063          	beq	a5,s1,1f4c <neorv32_uart_vprintf+0xb8>
    1f30:	f9d78713          	addi	a4,a5,-99
    1f34:	01500693          	li	a3,21
    1f38:	06e6e263          	bltu	a3,a4,1f9c <neorv32_uart_vprintf+0x108>
    1f3c:	00271713          	slli	a4,a4,0x2
    1f40:	01370733          	add	a4,a4,s3
    1f44:	00072703          	lw	a4,0(a4)
    1f48:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f4c:	00042783          	lw	a5,0(s0)
    1f50:	00c79713          	slli	a4,a5,0xc
    1f54:	fe075ce3          	bgez	a4,1f4c <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f58:	02500793          	li	a5,37
    1f5c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1f60:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1f64:	0005c703          	lbu	a4,0(a1)
    1f68:	00158613          	addi	a2,a1,1
    1f6c:	fa0712e3          	bnez	a4,1f10 <neorv32_uart_vprintf+0x7c>
    1f70:	05812403          	lw	s0,88(sp)
    1f74:	05412483          	lw	s1,84(sp)
    1f78:	05012903          	lw	s2,80(sp)
    1f7c:	04c12983          	lw	s3,76(sp)
    1f80:	04812a03          	lw	s4,72(sp)
    1f84:	04412a83          	lw	s5,68(sp)
    1f88:	04012b03          	lw	s6,64(sp)
    1f8c:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1f90:	05c12083          	lw	ra,92(sp)
    1f94:	06010113          	addi	sp,sp,96
    1f98:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f9c:	00042703          	lw	a4,0(s0)
    1fa0:	00c71693          	slli	a3,a4,0xc
    1fa4:	fe06dce3          	bgez	a3,1f9c <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fa8:	02500713          	li	a4,37
    1fac:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fb0:	00042703          	lw	a4,0(s0)
    1fb4:	00c71693          	slli	a3,a4,0xc
    1fb8:	fe06dce3          	bgez	a3,1fb0 <neorv32_uart_vprintf+0x11c>
    1fbc:	fa1ff06f          	j	1f5c <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1fc0:	02078793          	addi	a5,a5,32
    1fc4:	0ff7f793          	zext.b	a5,a5
    1fc8:	f65ff06f          	j	1f2c <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1fcc:	00082583          	lw	a1,0(a6)
    1fd0:	01000613          	li	a2,16
    1fd4:	00c10513          	addi	a0,sp,12
    1fd8:	00480b93          	addi	s7,a6,4
    1fdc:	b60ff0ef          	jal	133c <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1fe0:	00c10513          	addi	a0,sp,12
    1fe4:	270000ef          	jal	2254 <strlen>
          while (i--) { // add leading zeros
    1fe8:	00700693          	li	a3,7
    1fec:	00800793          	li	a5,8
    1ff0:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff4:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1ff8:	fff00613          	li	a2,-1
    1ffc:	00f50e63          	beq	a0,a5,2018 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2000:	00042783          	lw	a5,0(s0)
    2004:	00c79713          	slli	a4,a5,0xc
    2008:	fe075ce3          	bgez	a4,2000 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    200c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2010:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2014:	fec696e3          	bne	a3,a2,2000 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    2018:	00c14683          	lbu	a3,12(sp)
    201c:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    2020:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2024:	00d00513          	li	a0,13
  while ((c = *s++)) {
    2028:	02068263          	beqz	a3,204c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    202c:	02b68663          	beq	a3,a1,2058 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2030:	00042783          	lw	a5,0(s0)
    2034:	00c79713          	slli	a4,a5,0xc
    2038:	fe075ce3          	bgez	a4,2030 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    203c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2040:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2044:	fff64683          	lbu	a3,-1(a2)
    2048:	fe0692e3          	bnez	a3,202c <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    204c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2050:	000b0593          	mv	a1,s6
    2054:	f11ff06f          	j	1f64 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2058:	00042783          	lw	a5,0(s0)
    205c:	00c79713          	slli	a4,a5,0xc
    2060:	fe075ce3          	bgez	a4,2058 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2064:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2068:	fc9ff06f          	j	2030 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    206c:	00082583          	lw	a1,0(a6)
    2070:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    2074:	1805c463          	bltz	a1,21fc <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2078:	00a00613          	li	a2,10
    207c:	00c10513          	addi	a0,sp,12
    2080:	abcff0ef          	jal	133c <neorv32_aux_itoa>
  while ((c = *s++)) {
    2084:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    2088:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    208c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2090:	ec068ae3          	beqz	a3,1f64 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2094:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2098:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    209c:	00d00513          	li	a0,13
    if (c == '\n') {
    20a0:	02b68263          	beq	a3,a1,20c4 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20a4:	00042783          	lw	a5,0(s0)
    20a8:	00c79713          	slli	a4,a5,0xc
    20ac:	fe075ce3          	bgez	a4,20a4 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    20b0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20b4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20b8:	fff64683          	lbu	a3,-1(a2)
    20bc:	f80688e3          	beqz	a3,204c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    20c0:	feb692e3          	bne	a3,a1,20a4 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c4:	00042783          	lw	a5,0(s0)
    20c8:	00c79713          	slli	a4,a5,0xc
    20cc:	fe075ce3          	bgez	a4,20c4 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20d0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20d4:	fd1ff06f          	j	20a4 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    20d8:	00082683          	lw	a3,0(a6)
    20dc:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20e0:	00042783          	lw	a5,0(s0)
    20e4:	00c79713          	slli	a4,a5,0xc
    20e8:	fe075ce3          	bgez	a4,20e0 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20ec:	0ff6f793          	zext.b	a5,a3
    20f0:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    20f4:	000b0593          	mv	a1,s6
}
    20f8:	e6dff06f          	j	1f64 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    20fc:	00082583          	lw	a1,0(a6)
    2100:	00a00613          	li	a2,10
    2104:	00c10513          	addi	a0,sp,12
    2108:	00480b93          	addi	s7,a6,4
    210c:	a30ff0ef          	jal	133c <neorv32_aux_itoa>
  while ((c = *s++)) {
    2110:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2114:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2118:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    211c:	e40684e3          	beqz	a3,1f64 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2120:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2124:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2128:	00d00513          	li	a0,13
    if (c == '\n') {
    212c:	02b68263          	beq	a3,a1,2150 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2130:	00042783          	lw	a5,0(s0)
    2134:	00c79713          	slli	a4,a5,0xc
    2138:	fe075ce3          	bgez	a4,2130 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    213c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2140:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2144:	fff64683          	lbu	a3,-1(a2)
    2148:	f00682e3          	beqz	a3,204c <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    214c:	feb692e3          	bne	a3,a1,2130 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2150:	00042783          	lw	a5,0(s0)
    2154:	00c79713          	slli	a4,a5,0xc
    2158:	fe075ce3          	bgez	a4,2150 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    215c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2160:	fd1ff06f          	j	2130 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2164:	00082503          	lw	a0,0(a6)
    2168:	00480893          	addi	a7,a6,4
    216c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2170:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    2174:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2178:	00150513          	addi	a0,a0,1
    217c:	de0684e3          	beqz	a3,1f64 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2180:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2184:	00d00593          	li	a1,13
    if (c == '\n') {
    2188:	02c68663          	beq	a3,a2,21b4 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    218c:	00042783          	lw	a5,0(s0)
    2190:	00c79713          	slli	a4,a5,0xc
    2194:	fe075ce3          	bgez	a4,218c <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2198:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    219c:	00054683          	lbu	a3,0(a0)
    21a0:	00150513          	addi	a0,a0,1
    21a4:	fe0692e3          	bnez	a3,2188 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    21a8:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    21ac:	000b0593          	mv	a1,s6
    21b0:	db5ff06f          	j	1f64 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21b4:	00042783          	lw	a5,0(s0)
    21b8:	00c79713          	slli	a4,a5,0xc
    21bc:	fe075ce3          	bgez	a4,21b4 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21c0:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21c4:	fc9ff06f          	j	218c <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    21c8:	01570e63          	beq	a4,s5,21e4 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21cc:	00042783          	lw	a5,0(s0)
    21d0:	00c79693          	slli	a3,a5,0xc
    21d4:	fe06dce3          	bgez	a3,21cc <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21d8:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    21dc:	00060593          	mv	a1,a2
}
    21e0:	d85ff06f          	j	1f64 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21e4:	00042783          	lw	a5,0(s0)
    21e8:	00c79693          	slli	a3,a5,0xc
    21ec:	fe06dce3          	bgez	a3,21e4 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21f0:	00d00793          	li	a5,13
    21f4:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21f8:	fd5ff06f          	j	21cc <neorv32_uart_vprintf+0x338>
            n = -n;
    21fc:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2200:	00042783          	lw	a5,0(s0)
    2204:	00c79713          	slli	a4,a5,0xc
    2208:	fe075ce3          	bgez	a4,2200 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    220c:	02d00793          	li	a5,45
    2210:	00f42223          	sw	a5,4(s0)
}
    2214:	e65ff06f          	j	2078 <neorv32_uart_vprintf+0x1e4>

00002218 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2218:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    221c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2220:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2224:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2228:	00112e23          	sw	ra,28(sp)
    222c:	02d12623          	sw	a3,44(sp)
    2230:	02e12823          	sw	a4,48(sp)
    2234:	02f12a23          	sw	a5,52(sp)
    2238:	03012c23          	sw	a6,56(sp)
    223c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2240:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2244:	c51ff0ef          	jal	1e94 <neorv32_uart_vprintf>
  va_end(args);
}
    2248:	01c12083          	lw	ra,28(sp)
    224c:	04010113          	addi	sp,sp,64
    2250:	00008067          	ret

00002254 <strlen>:
    2254:	00357793          	andi	a5,a0,3
    2258:	00050713          	mv	a4,a0
    225c:	04079c63          	bnez	a5,22b4 <strlen+0x60>
    2260:	7f7f86b7          	lui	a3,0x7f7f8
    2264:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2268:	fff00593          	li	a1,-1
    226c:	00072603          	lw	a2,0(a4)
    2270:	00470713          	addi	a4,a4,4
    2274:	00d677b3          	and	a5,a2,a3
    2278:	00d787b3          	add	a5,a5,a3
    227c:	00c7e7b3          	or	a5,a5,a2
    2280:	00d7e7b3          	or	a5,a5,a3
    2284:	feb784e3          	beq	a5,a1,226c <strlen+0x18>
    2288:	ffc74683          	lbu	a3,-4(a4)
    228c:	40a707b3          	sub	a5,a4,a0
    2290:	04068463          	beqz	a3,22d8 <strlen+0x84>
    2294:	ffd74683          	lbu	a3,-3(a4)
    2298:	02068c63          	beqz	a3,22d0 <strlen+0x7c>
    229c:	ffe74503          	lbu	a0,-2(a4)
    22a0:	00a03533          	snez	a0,a0
    22a4:	00f50533          	add	a0,a0,a5
    22a8:	ffe50513          	addi	a0,a0,-2
    22ac:	00008067          	ret
    22b0:	fa0688e3          	beqz	a3,2260 <strlen+0xc>
    22b4:	00074783          	lbu	a5,0(a4)
    22b8:	00170713          	addi	a4,a4,1
    22bc:	00377693          	andi	a3,a4,3
    22c0:	fe0798e3          	bnez	a5,22b0 <strlen+0x5c>
    22c4:	40a70733          	sub	a4,a4,a0
    22c8:	fff70513          	addi	a0,a4,-1
    22cc:	00008067          	ret
    22d0:	ffd78513          	addi	a0,a5,-3
    22d4:	00008067          	ret
    22d8:	ffc78513          	addi	a0,a5,-4
    22dc:	00008067          	ret
