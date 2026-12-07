
C:\Users\Fabia\AppData\Local\Temp\afib-vec-dmem-e5e46e5d5e\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x254>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	5b838393          	addi	t2,t2,1464 # 25ec <__crt0_copy_data_src_begin>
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
     124:	f4c40413          	addi	s0,s0,-180 # 206c <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	f4448493          	addi	s1,s1,-188 # 206c <__fini_array_end>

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
     148:	3f060613          	addi	a2,a2,1008 # 534 <main>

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
     184:	eec40413          	addi	s0,s0,-276 # 206c <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	ee448493          	addi	s1,s1,-284 # 206c <__fini_array_end>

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
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                         uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1e4:	ffe68793          	addi	a5,a3,-2
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     1e8:	fe010113          	addi	sp,sp,-32
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1ec:	0017b793          	seqz	a5,a5
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     1f0:	00812c23          	sw	s0,24(sp)
     1f4:	01212823          	sw	s2,16(sp)
     1f8:	00060413          	mv	s0,a2
     1fc:	00068913          	mv	s2,a3
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     200:	00c61613          	slli	a2,a2,0xc
     204:	00679793          	slli	a5,a5,0x6
     208:	000016b7          	lui	a3,0x1
     20c:	00c7e7b3          	or	a5,a5,a2
     210:	f0968693          	addi	a3,a3,-247 # f09 <main+0x9d5>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     214:	00912a23          	sw	s1,20(sp)
     218:	01312623          	sw	s3,12(sp)
     21c:	01412423          	sw	s4,8(sp)
     220:	01512223          	sw	s5,4(sp)
     224:	01612023          	sw	s6,0(sp)
     228:	00112e23          	sw	ra,28(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     22c:	f0000a37          	lui	s4,0xf0000
     230:	00d7e7b3          	or	a5,a5,a3
     234:	00fa2623          	sw	a5,12(s4) # f000000c <__crt0_stack_top+0x6fff000c>
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     238:	81818613          	addi	a2,gp,-2024 # 80000018 <q_bias>
     23c:	00062783          	lw	a5,0(a2)
     240:	f0000e37          	lui	t3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     244:	800006b7          	lui	a3,0x80000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     248:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     24c:	00c68693          	addi	a3,a3,12 # 8000000c <q_mult>
     250:	0006a783          	lw	a5,0(a3)
     254:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     258:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     25c:	44f32023          	sw	a5,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     260:	800007b7          	lui	a5,0x80000
     264:	00078793          	mv	a5,a5
     268:	0007a883          	lw	a7,0(a5) # 80000000 <q_shift>
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     26c:	00010eb7          	lui	t4,0x10
     270:	f00e8e93          	addi	t4,t4,-256 # ff00 <__crt0_copy_data_src_begin+0xd914>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     274:	411008b3          	neg	a7,a7
     278:	49182023          	sw	a7,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     27c:	00462603          	lw	a2,4(a2)
     280:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     284:	f0000837          	lui	a6,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     288:	40c8a223          	sw	a2,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     28c:	0046a683          	lw	a3,4(a3)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     290:	fff90993          	addi	s3,s2,-1
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     294:	00058a93          	mv	s5,a1
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     298:	44d82223          	sw	a3,1092(a6) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     29c:	0047a603          	lw	a2,4(a5)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2a0:	00871793          	slli	a5,a4,0x8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2a4:	f00006b7          	lui	a3,0xf0000
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2a8:	01d7f7b3          	and	a5,a5,t4
     2ac:	007f0737          	lui	a4,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2b0:	40c00633          	neg	a2,a2
     2b4:	48c6a223          	sw	a2,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2b8:	00e7e7b3          	or	a5,a5,a4
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     2bc:	800005b7          	lui	a1,0x80000
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     2c0:	00050b13          	mv	s6,a0
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2c4:	008989b3          	add	s3,s3,s0
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2c8:	4cfa2023          	sw	a5,1216(s4)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     2cc:	01000613          	li	a2,16
     2d0:	02458593          	addi	a1,a1,36 # 80000024 <w_buf>
     2d4:	f0001537          	lui	a0,0xf0001
     2d8:	ee9ff0ef          	jal	1c0 <copy_words_min>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2dc:	0329d4b3          	divu	s1,s3,s2
    __asm__ volatile ("fence" ::: "memory");
     2e0:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     2e4:	016a2823          	sw	s6,16(s4)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     2e8:	00591613          	slli	a2,s2,0x5
     2ec:	41260833          	sub	a6,a2,s2
     2f0:	80000e37          	lui	t3,0x80000
     2f4:	015a2a23          	sw	s5,20(s4)

    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     2f8:	00980813          	addi	a6,a6,9
     2fc:	00000893          	li	a7,0
     300:	00000513          	li	a0,0
     304:	ffee0e13          	addi	t3,t3,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
     308:	02000313          	li	t1,32
     30c:	f00005b7          	lui	a1,0xf0000
     310:	0929e463          	bltu	s3,s2,398 <conv1d_hw_min.constprop.0+0x1b4>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
     314:	00040793          	mv	a5,s0
     318:	00887463          	bgeu	a6,s0,320 <conv1d_hw_min.constprop.0+0x13c>
     31c:	00080793          	mv	a5,a6
        uint32_t input_words = 0;
        if (pushed_steps < need_end) {
     320:	00000693          	li	a3,0
     324:	02f8f263          	bgeu	a7,a5,348 <conv1d_hw_min.constprop.0+0x164>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     328:	00179793          	slli	a5,a5,0x1
     32c:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     330:	0018d893          	srli	a7,a7,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     334:	0027d693          	srli	a3,a5,0x2
            input_words = need_words - start_word;
     338:	411686b3          	sub	a3,a3,a7
            pushed_steps = (need_words << 2) / c_in;
     33c:	0017d793          	srli	a5,a5,0x1
     340:	01c7f8b3          	and	a7,a5,t3
        }
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     344:	01469693          	slli	a3,a3,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     348:	40a487b3          	sub	a5,s1,a0
     34c:	00f37463          	bgeu	t1,a5,354 <conv1d_hw_min.constprop.0+0x170>
     350:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     354:	00851713          	slli	a4,a0,0x8
     358:	00d76733          	or	a4,a4,a3
     35c:	01a79793          	slli	a5,a5,0x1a
     360:	00e7e7b3          	or	a5,a5,a4
     364:	0077e793          	ori	a5,a5,7
     368:	00001737          	lui	a4,0x1
     36c:	00f5a023          	sw	a5,0(a1) # f0000000 <__crt0_stack_top+0x6fff0000>
     370:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     374:	0080006f          	j	37c <conv1d_hw_min.constprop.0+0x198>
        uint32_t polls = 0, status = 0;
        do {
            status = regs[REG_STATUS];
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     378:	04070863          	beqz	a4,3c8 <conv1d_hw_min.constprop.0+0x1e4>
            status = regs[REG_STATUS];
     37c:	0045a783          	lw	a5,4(a1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     380:	fff70713          	addi	a4,a4,-1
     384:	0017f793          	andi	a5,a5,1
     388:	fe0788e3          	beqz	a5,378 <conv1d_hw_min.constprop.0+0x194>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     38c:	02050513          	addi	a0,a0,32 # f0001020 <__crt0_stack_top+0x6fff1020>
     390:	00c80833          	add	a6,a6,a2
     394:	f89560e3          	bltu	a0,s1,314 <conv1d_hw_min.constprop.0+0x130>
        if ((status & 1U) == 0U) return 1;
    }
    __asm__ volatile ("fence" ::: "memory");
     398:	0ff0000f          	fence
    return 0;
     39c:	00000513          	li	a0,0
}
     3a0:	01c12083          	lw	ra,28(sp)
     3a4:	01812403          	lw	s0,24(sp)
     3a8:	01412483          	lw	s1,20(sp)
     3ac:	01012903          	lw	s2,16(sp)
     3b0:	00c12983          	lw	s3,12(sp)
     3b4:	00812a03          	lw	s4,8(sp)
     3b8:	00412a83          	lw	s5,4(sp)
     3bc:	00012b03          	lw	s6,0(sp)
     3c0:	02010113          	addi	sp,sp,32
     3c4:	00008067          	ret
        if ((status & 1U) == 0U) return 1;
     3c8:	00100513          	li	a0,1
     3cc:	fd5ff06f          	j	3a0 <conv1d_hw_min.constprop.0+0x1bc>

000003d0 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     3d0:	00052703          	lw	a4,0(a0)
     3d4:	001967b7          	lui	a5,0x196
     3d8:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     3dc:	02f70733          	mul	a4,a4,a5
     3e0:	3c6ef6b7          	lui	a3,0x3c6ef
     3e4:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     3e8:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     3ec:	400008b7          	lui	a7,0x40000
     3f0:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     3f4:	80000837          	lui	a6,0x80000
     3f8:	00c80813          	addi	a6,a6,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     3fc:	800005b7          	lui	a1,0x80000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     400:	00d70733          	add	a4,a4,a3
     404:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     408:	01475713          	srli	a4,a4,0x14
     40c:	80070713          	addi	a4,a4,-2048
     410:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     414:	00058593          	mv	a1,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     418:	00d60633          	add	a2,a2,a3
     41c:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     420:	00667633          	and	a2,a2,t1
     424:	01166633          	or	a2,a2,a7
     428:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     42c:	00d70733          	add	a4,a4,a3
     430:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     434:	01875713          	srli	a4,a4,0x18
     438:	00777713          	andi	a4,a4,7
     43c:	00570713          	addi	a4,a4,5
     440:	00e5a023          	sw	a4,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     444:	00d60633          	add	a2,a2,a3
     448:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     44c:	01465613          	srli	a2,a2,0x14
     450:	80060613          	addi	a2,a2,-2048
     454:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     458:	00d70733          	add	a4,a4,a3
     45c:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     460:	00677733          	and	a4,a4,t1
     464:	01176733          	or	a4,a4,a7
     468:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     46c:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     470:	0187d713          	srli	a4,a5,0x18
     474:	00777713          	andi	a4,a4,7
     478:	00570713          	addi	a4,a4,5
     47c:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     480:	00f52023          	sw	a5,0(a0)
}
     484:	00008067          	ret

00000488 <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     488:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
     48c:	0006a783          	lw	a5,0(a3)
     490:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     494:	80000737          	lui	a4,0x80000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     498:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     49c:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
     4a0:	00072783          	lw	a5,0(a4)
     4a4:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4a8:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4ac:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4b0:	800007b7          	lui	a5,0x80000
     4b4:	00078793          	mv	a5,a5
     4b8:	0007ae03          	lw	t3,0(a5) # 80000000 <q_shift>
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     4bc:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4c0:	41c00e33          	neg	t3,t3
     4c4:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4c8:	0046ae03          	lw	t3,4(a3)
     4cc:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4d0:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4d4:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4d8:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4dc:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4e0:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4e4:	0047a783          	lw	a5,4(a5)
     4e8:	40f00e33          	neg	t3,a5
     4ec:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4f0:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     4f4:	007f0737          	lui	a4,0x7f0
     4f8:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     4fc:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     500:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     504:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     508:	00001737          	lui	a4,0x1
     50c:	12c7a623          	sw	a2,300(a5)
     510:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     514:	0080006f          	j	51c <preact_relu_dmem_min.constprop.0.isra.0+0x94>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     518:	00070a63          	beqz	a4,52c <preact_relu_dmem_min.constprop.0.isra.0+0xa4>
        status = regs[REG_VDMEM_CTRL];
     51c:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     520:	fff70713          	addi	a4,a4,-1
     524:	0017f793          	andi	a5,a5,1
     528:	fe0788e3          	beqz	a5,518 <preact_relu_dmem_min.constprop.0.isra.0+0x90>
    __asm__ volatile ("fence" ::: "memory");
     52c:	0ff0000f          	fence
}
     530:	00008067          	ret

00000534 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     534:	f9010113          	addi	sp,sp,-112
     538:	06112623          	sw	ra,108(sp)
     53c:	06812423          	sw	s0,104(sp)
     540:	06912223          	sw	s1,100(sp)
     544:	07212023          	sw	s2,96(sp)
     548:	05312e23          	sw	s3,92(sp)
     54c:	05512a23          	sw	s5,84(sp)
     550:	05612823          	sw	s6,80(sp)
     554:	05712623          	sw	s7,76(sp)
     558:	05812423          	sw	s8,72(sp)
     55c:	05912223          	sw	s9,68(sp)
     560:	05a12023          	sw	s10,64(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     564:	518010ef          	jal	1a7c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     568:	000055b7          	lui	a1,0x5
     56c:	00000613          	li	a2,0
     570:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2514>
     574:	fff50537          	lui	a0,0xfff50
     578:	5b8010ef          	jal	1b30 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     57c:	00100793          	li	a5,1
     580:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     584:	80003437          	lui	s0,0x80003
     588:	00001637          	lui	a2,0x1
     58c:	c3440493          	addi	s1,s0,-972 # 80002c34 <buf0>
     590:	80160613          	addi	a2,a2,-2047 # 801 <main+0x2cd>
     594:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     598:	00196537          	lui	a0,0x196
     59c:	3c6ef5b7          	lui	a1,0x3c6ef
     5a0:	00c48633          	add	a2,s1,a2
     5a4:	c3440d13          	addi	s10,s0,-972
     5a8:	c3440713          	addi	a4,s0,-972
     5ac:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     5b0:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     5b4:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     5b8:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     5bc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5c0:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     5c4:	0187d693          	srli	a3,a5,0x18
     5c8:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     5cc:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     5d0:	fee614e3          	bne	a2,a4,5b8 <main+0x84>
     5d4:	02f12623          	sw	a5,44(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     5d8:	b00027f3          	csrr	a5,mcycle
     5dc:	80000737          	lui	a4,0x80000
     5e0:	00f12c23          	sw	a5,24(sp)
    for (uint32_t i = 0; i < count; ++i)
     5e4:	02c12783          	lw	a5,44(sp)
     5e8:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5ec:	001965b7          	lui	a1,0x196
     5f0:	3c6ef637          	lui	a2,0x3c6ef
     5f4:	02068513          	addi	a0,a3,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     5f8:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5fc:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     600:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     604:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     608:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     60c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     610:	0187d693          	srli	a3,a5,0x18
     614:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     618:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     61c:	fee514e3          	bne	a0,a4,604 <main+0xd0>
    int8_t logits[3];

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    fill_i8(w_buf.bytes, KERNEL * 1U * 2U, &rng);
    fill_qparams(2U, &rng);
     620:	02c10513          	addi	a0,sp,44
     624:	02f12623          	sw	a5,44(sp)
     628:	da9ff0ef          	jal	3d0 <fill_qparams.constprop.0>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     62c:	008027b7          	lui	a5,0x802
     630:	f00009b7          	lui	s3,0xf0000
     634:	f0878793          	addi	a5,a5,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
     638:	00f9a623          	sw	a5,12(s3) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     63c:	81818b93          	addi	s7,gp,-2024 # 80000018 <q_bias>
     640:	000ba783          	lw	a5,0(s7)
     644:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     648:	80000b37          	lui	s6,0x80000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     64c:	40f82023          	sw	a5,1024(a6) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     650:	00cb0b13          	addi	s6,s6,12 # 8000000c <q_mult>
     654:	000b2783          	lw	a5,0(s6)
     658:	f00006b7          	lui	a3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     65c:	80000ab7          	lui	s5,0x80000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     660:	44f6a023          	sw	a5,1088(a3) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     664:	000a8a93          	mv	s5,s5
     668:	000aa703          	lw	a4,0(s5) # 80000000 <q_shift>
     66c:	f00007b7          	lui	a5,0xf0000
     670:	f00005b7          	lui	a1,0xf0000
     674:	40e00733          	neg	a4,a4
     678:	48e7a023          	sw	a4,1152(a5) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     67c:	004ba603          	lw	a2,4(s7)
     680:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     684:	f00007b7          	lui	a5,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     688:	40c72223          	sw	a2,1028(a4) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     68c:	004b2603          	lw	a2,4(s6)
     690:	44c7a223          	sw	a2,1092(a5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     694:	004aa503          	lw	a0,4(s5)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     698:	800007b7          	lui	a5,0x80000
     69c:	00800613          	li	a2,8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     6a0:	40a00533          	neg	a0,a0
     6a4:	48a5a223          	sw	a0,1156(a1) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     6a8:	007f05b7          	lui	a1,0x7f0
     6ac:	4cb9a023          	sw	a1,1216(s3)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     6b0:	f0001537          	lui	a0,0xf0001
     6b4:	02478593          	addi	a1,a5,36 # 80000024 <w_buf>
     6b8:	b09ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     6bc:	0ff0000f          	fence
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     6c0:	80002937          	lui	s2,0x80002
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     6c4:	0099a823          	sw	s1,16(s3)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     6c8:	c3090c13          	addi	s8,s2,-976 # 80001c30 <buf1>
        if (need_end > len_in) need_end = len_in;
     6cc:	00001537          	lui	a0,0x1
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     6d0:	00001837          	lui	a6,0x1
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     6d4:	0189aa23          	sw	s8,20(s3)
    uint32_t pushed_steps = 0;
     6d8:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     6dc:	00000613          	li	a2,0
        if (need_end > len_in) need_end = len_in;
     6e0:	80150513          	addi	a0,a0,-2047 # 801 <main+0x2cd>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     6e4:	02000893          	li	a7,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     6e8:	f00006b7          	lui	a3,0xf0000
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     6ec:	82080813          	addi	a6,a6,-2016 # 820 <main+0x2ec>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     6f0:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     6f4:	00f57463          	bgeu	a0,a5,6fc <main+0x1c8>
     6f8:	00050793          	mv	a5,a0
        if (pushed_steps < need_end) {
     6fc:	00000313          	li	t1,0
     700:	00f5fe63          	bgeu	a1,a5,71c <main+0x1e8>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     704:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     708:	0025d593          	srli	a1,a1,0x2
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     70c:	0027d313          	srli	t1,a5,0x2
            input_words = need_words - start_word;
     710:	40b30333          	sub	t1,t1,a1
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     714:	01431313          	slli	t1,t1,0x14
            pushed_steps = (need_words << 2) / c_in;
     718:	ffc7f593          	andi	a1,a5,-4
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     71c:	40c507b3          	sub	a5,a0,a2
     720:	00f8f463          	bgeu	a7,a5,728 <main+0x1f4>
     724:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     728:	00861713          	slli	a4,a2,0x8
     72c:	00676733          	or	a4,a4,t1
     730:	01a79793          	slli	a5,a5,0x1a
     734:	00e7e7b3          	or	a5,a5,a4
     738:	0077e793          	ori	a5,a5,7
     73c:	00001737          	lui	a4,0x1
     740:	00f6a023          	sw	a5,0(a3) # f0000000 <__crt0_stack_top+0x6fff0000>
     744:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     748:	0080006f          	j	750 <main+0x21c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     74c:	72070a63          	beqz	a4,e80 <main+0x94c>
            status = regs[REG_STATUS];
     750:	0046a783          	lw	a5,4(a3)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     754:	fff70713          	addi	a4,a4,-1
     758:	0017f793          	andi	a5,a5,1
     75c:	fe0788e3          	beqz	a5,74c <main+0x218>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     760:	02060613          	addi	a2,a2,32
     764:	f90616e3          	bne	a2,a6,6f0 <main+0x1bc>
     768:	05412c23          	sw	s4,88(sp)
    __asm__ volatile ("fence" ::: "memory");
     76c:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     770:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     774:	800017b7          	lui	a5,0x80001
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     778:	1386a023          	sw	s8,288(a3)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     77c:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
     780:	00078713          	mv	a4,a5
     784:	00f12423          	sw	a5,8(sp)
    regs[REG_VDMEM_CTRL] = ctrl;
     788:	000807b7          	lui	a5,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     78c:	12e6a423          	sw	a4,296(a3)
    regs[REG_VDMEM_CTRL] = ctrl;
     790:	10a78793          	addi	a5,a5,266 # 8010a <__neorv32_ram_size+0x7010a>
     794:	00001737          	lui	a4,0x1
     798:	12f6a623          	sw	a5,300(a3)
     79c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
        status = regs[REG_VDMEM_CTRL];
     7a0:	f00006b7          	lui	a3,0xf0000
     7a4:	0080006f          	j	7ac <main+0x278>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     7a8:	00070a63          	beqz	a4,7bc <main+0x288>
        status = regs[REG_VDMEM_CTRL];
     7ac:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     7b0:	fff70713          	addi	a4,a4,-1
     7b4:	0017f793          	andi	a5,a5,1
     7b8:	fe0788e3          	beqz	a5,7a8 <main+0x274>
    __asm__ volatile ("fence" ::: "memory");
     7bc:	0ff0000f          	fence
    for (uint32_t i = 0; i < count; ++i)
     7c0:	80000737          	lui	a4,0x80000
     7c4:	02c12783          	lw	a5,44(sp)
     7c8:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7cc:	001965b7          	lui	a1,0x196
     7d0:	3c6ef637          	lui	a2,0x3c6ef
     7d4:	04068a13          	addi	s4,a3,64
    __asm__ volatile ("fence" ::: "memory");
     7d8:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7dc:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     7e0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     7e4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     7e8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7ec:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     7f0:	0187d693          	srli	a3,a5,0x18
     7f4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     7f8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     7fc:	feea14e3          	bne	s4,a4,7e4 <main+0x2b0>
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     800:	02c10513          	addi	a0,sp,44
     804:	02f12623          	sw	a5,44(sp)
     808:	bc9ff0ef          	jal	3d0 <fill_qparams.constprop.0>
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     80c:	00001637          	lui	a2,0x1
     810:	00000713          	li	a4,0
     814:	00100693          	li	a3,1
     818:	80160613          	addi	a2,a2,-2047 # 801 <main+0x2cd>
     81c:	c3440593          	addi	a1,s0,-972
     820:	c3090513          	addi	a0,s2,-976
     824:	9c1ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     828:	60051663          	bnez	a0,e34 <main+0x900>
     82c:	02c12783          	lw	a5,44(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     830:	001965b7          	lui	a1,0x196
     834:	3c6ef637          	lui	a2,0x3c6ef
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     838:	80000737          	lui	a4,0x80000
     83c:	02470713          	addi	a4,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     840:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     844:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     848:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     84c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     850:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     854:	0187d693          	srli	a3,a5,0x18
     858:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     85c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     860:	feea14e3          	bne	s4,a4,848 <main+0x314>
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     864:	02c10513          	addi	a0,sp,44
     868:	02f12623          	sw	a5,44(sp)
     86c:	b65ff0ef          	jal	3d0 <fill_qparams.constprop.0>
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     870:	00001637          	lui	a2,0x1
     874:	f8000713          	li	a4,-128
     878:	00200693          	li	a3,2
     87c:	80160613          	addi	a2,a2,-2047 # 801 <main+0x2cd>
     880:	c3090593          	addi	a1,s2,-976
     884:	c3440513          	addi	a0,s0,-972
     888:	95dff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     88c:	00050c93          	mv	s9,a0
     890:	5a051263          	bnez	a0,e34 <main+0x900>
     894:	03b12e23          	sw	s11,60(sp)
    __asm__ volatile ("fence" ::: "memory");
     898:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     89c:	00812703          	lw	a4,8(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     8a0:	f00007b7          	lui	a5,0xf0000
     8a4:	1387a023          	sw	s8,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     8a8:	12e7a223          	sw	a4,292(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     8ac:	000806b7          	lui	a3,0x80
     8b0:	20168693          	addi	a3,a3,513 # 80201 <__neorv32_ram_size+0x70201>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     8b4:	1297a423          	sw	s1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     8b8:	00001737          	lui	a4,0x1
     8bc:	12d7a623          	sw	a3,300(a5)
     8c0:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
        status = regs[REG_VDMEM_CTRL];
     8c4:	f00006b7          	lui	a3,0xf0000
     8c8:	0080006f          	j	8d0 <main+0x39c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8cc:	00070a63          	beqz	a4,8e0 <main+0x3ac>
        status = regs[REG_VDMEM_CTRL];
     8d0:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8d4:	fff70713          	addi	a4,a4,-1
     8d8:	0017f793          	andi	a5,a5,1
     8dc:	fe0788e3          	beqz	a5,8cc <main+0x398>
    __asm__ volatile ("fence" ::: "memory");
     8e0:	0ff0000f          	fence
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     8e4:	00001737          	lui	a4,0x1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8e8:	001969b7          	lui	s3,0x196
     8ec:	3c6ef937          	lui	s2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8f0:	40000db7          	lui	s11,0x40000
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     8f4:	f0970713          	addi	a4,a4,-247 # f09 <main+0x9d5>
    __asm__ volatile ("fence" ::: "memory");
     8f8:	00012823          	sw	zero,16(sp)
     8fc:	40100493          	li	s1,1025
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     900:	00800793          	li	a5,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     904:	f0000437          	lui	s0,0xf0000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     908:	60d98993          	addi	s3,s3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     90c:	35f90913          	addi	s2,s2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     910:	fffd8893          	addi	a7,s11,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     914:	00e12a23          	sw	a4,20(sp)
     918:	01912e23          	sw	s9,28(sp)
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     91c:	00849713          	slli	a4,s1,0x8
     920:	00f76cb3          	or	s9,a4,a5
     924:	002ce793          	ori	a5,s9,2
    __asm__ volatile ("fence" ::: "memory");
     928:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     92c:	00812703          	lw	a4,8(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     930:	13a42023          	sw	s10,288(s0) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     934:	12e42423          	sw	a4,296(s0)
    regs[REG_VDMEM_CTRL] = ctrl;
     938:	00001737          	lui	a4,0x1
     93c:	12f42623          	sw	a5,300(s0)
     940:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     944:	0080006f          	j	94c <main+0x418>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     948:	00070a63          	beqz	a4,95c <main+0x428>
        status = regs[REG_VDMEM_CTRL];
     94c:	12c42783          	lw	a5,300(s0)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     950:	fff70713          	addi	a4,a4,-1
     954:	0017f793          	andi	a5,a5,1
     958:	fe0788e3          	beqz	a5,948 <main+0x414>
    __asm__ volatile ("fence" ::: "memory");
     95c:	0ff0000f          	fence
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     960:	02c12783          	lw	a5,44(sp)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     964:	00048613          	mv	a2,s1
     968:	000c0593          	mv	a1,s8
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     96c:	033787b3          	mul	a5,a5,s3
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     970:	000d0513          	mv	a0,s10
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     974:	012787b3          	add	a5,a5,s2
     978:	03378733          	mul	a4,a5,s3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     97c:	0147d793          	srli	a5,a5,0x14
     980:	80078793          	addi	a5,a5,-2048
     984:	00fba023          	sw	a5,0(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     988:	01270733          	add	a4,a4,s2
     98c:	033707b3          	mul	a5,a4,s3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     990:	01177733          	and	a4,a4,a7
     994:	01b76733          	or	a4,a4,s11
     998:	00eb2023          	sw	a4,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     99c:	012787b3          	add	a5,a5,s2
     9a0:	03378733          	mul	a4,a5,s3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9a4:	0187d793          	srli	a5,a5,0x18
     9a8:	0077f793          	andi	a5,a5,7
     9ac:	00578793          	addi	a5,a5,5
     9b0:	00faa023          	sw	a5,0(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b4:	012707b3          	add	a5,a4,s2
     9b8:	03378733          	mul	a4,a5,s3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9bc:	0147d793          	srli	a5,a5,0x14
     9c0:	80078793          	addi	a5,a5,-2048
     9c4:	00fba223          	sw	a5,4(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9c8:	01270733          	add	a4,a4,s2
     9cc:	033707b3          	mul	a5,a4,s3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9d0:	01177733          	and	a4,a4,a7
     9d4:	01b76733          	or	a4,a4,s11
     9d8:	00eb2223          	sw	a4,4(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9dc:	012787b3          	add	a5,a5,s2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9e0:	0187d713          	srli	a4,a5,0x18
     9e4:	00777713          	andi	a4,a4,7
     9e8:	00570713          	addi	a4,a4,5
     9ec:	00f12623          	sw	a5,12(sp)
     9f0:	00eaa223          	sw	a4,4(s5)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     9f4:	a95ff0ef          	jal	488 <preact_relu_dmem_min.constprop.0.isra.0>
     9f8:	800007b7          	lui	a5,0x80000
     9fc:	02478713          	addi	a4,a5,36 # 80000024 <w_buf>
     a00:	00c12783          	lw	a5,12(sp)
     a04:	400006b7          	lui	a3,0x40000
     a08:	fff68893          	addi	a7,a3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a0c:	033787b3          	mul	a5,a5,s3
    for (uint32_t i = 0; i < count; ++i)
     a10:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a14:	012787b3          	add	a5,a5,s2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a18:	0187d693          	srli	a3,a5,0x18
     a1c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     a20:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     a24:	feea14e3          	bne	s4,a4,a0c <main+0x4d8>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a28:	033787b3          	mul	a5,a5,s3
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     a2c:	01412703          	lw	a4,20(sp)
     a30:	00c49313          	slli	t1,s1,0xc
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a34:	f00000b7          	lui	ra,0xf0000
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     a38:	00e36333          	or	t1,t1,a4
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a3c:	f00003b7          	lui	t2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a40:	f00002b7          	lui	t0,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     a44:	f0000fb7          	lui	t6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     a48:	f0000f37          	lui	t5,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     a4c:	f0000eb7          	lui	t4,0xf0000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a50:	012787b3          	add	a5,a5,s2
     a54:	033786b3          	mul	a3,a5,s3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a58:	0147d793          	srli	a5,a5,0x14
     a5c:	80078793          	addi	a5,a5,-2048
     a60:	00fba023          	sw	a5,0(s7)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     a64:	01000613          	li	a2,16
     a68:	f0001537          	lui	a0,0xf0001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a6c:	012686b3          	add	a3,a3,s2
     a70:	03368733          	mul	a4,a3,s3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a74:	0116f6b3          	and	a3,a3,a7
     a78:	01b6e6b3          	or	a3,a3,s11
     a7c:	00db2023          	sw	a3,0(s6)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     a80:	800006b7          	lui	a3,0x80000
     a84:	02468593          	addi	a1,a3,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a88:	01270733          	add	a4,a4,s2
     a8c:	033706b3          	mul	a3,a4,s3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a90:	01875713          	srli	a4,a4,0x18
     a94:	00777713          	andi	a4,a4,7
     a98:	00570713          	addi	a4,a4,5
     a9c:	00eaa023          	sw	a4,0(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aa0:	012686b3          	add	a3,a3,s2
     aa4:	03368733          	mul	a4,a3,s3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     aa8:	0146d693          	srli	a3,a3,0x14
     aac:	80068693          	addi	a3,a3,-2048
     ab0:	00dba223          	sw	a3,4(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ab4:	01270733          	add	a4,a4,s2
     ab8:	03370e33          	mul	t3,a4,s3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     abc:	01177733          	and	a4,a4,a7
     ac0:	01b76733          	or	a4,a4,s11
     ac4:	00eb2223          	sw	a4,4(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ac8:	012e0e33          	add	t3,t3,s2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     acc:	018e5813          	srli	a6,t3,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ad0:	03c12623          	sw	t3,44(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ad4:	00787813          	andi	a6,a6,7
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ad8:	00642623          	sw	t1,12(s0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     adc:	00580813          	addi	a6,a6,5
     ae0:	010aa223          	sw	a6,4(s5)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ae4:	00612623          	sw	t1,12(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ae8:	40f0a023          	sw	a5,1024(ra) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     aec:	000b2783          	lw	a5,0(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     af0:	41000833          	neg	a6,a6
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     af4:	44f3a023          	sw	a5,1088(t2) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     af8:	000aa783          	lw	a5,0(s5)
     afc:	40f007b3          	neg	a5,a5
     b00:	48f2a023          	sw	a5,1152(t0) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     b04:	40dfa223          	sw	a3,1028(t6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     b08:	44ef2223          	sw	a4,1092(t5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b0c:	490ea223          	sw	a6,1156(t4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     b10:	007f07b7          	lui	a5,0x7f0
     b14:	4cf42023          	sw	a5,1216(s0)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     b18:	ea8ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     b1c:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     b20:	00c12303          	lw	t1,12(sp)
            pushed_steps = (need_words << 2) / c_in;
     b24:	80000537          	lui	a0,0x80000
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     b28:	01842823          	sw	s8,16(s0)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     b2c:	400007b7          	lui	a5,0x40000
     b30:	01a42a23          	sw	s10,20(s0)
    uint32_t pushed_steps = 0;
     b34:	00000613          	li	a2,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     b38:	00000693          	li	a3,0
            pushed_steps = (need_words << 2) / c_in;
     b3c:	ffe50513          	addi	a0,a0,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     b40:	02000593          	li	a1,32
     b44:	fff78893          	addi	a7,a5,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     b48:	02868793          	addi	a5,a3,40
        if (need_end > len_in) need_end = len_in;
     b4c:	00f4f463          	bgeu	s1,a5,b54 <main+0x620>
     b50:	00048793          	mv	a5,s1
        if (pushed_steps < need_end) {
     b54:	00000813          	li	a6,0
     b58:	02f67263          	bgeu	a2,a5,b7c <main+0x648>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     b5c:	00179793          	slli	a5,a5,0x1
     b60:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     b64:	00165613          	srli	a2,a2,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     b68:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
     b6c:	40c80833          	sub	a6,a6,a2
            pushed_steps = (need_words << 2) / c_in;
     b70:	0017d793          	srli	a5,a5,0x1
     b74:	00a7f633          	and	a2,a5,a0
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     b78:	01481813          	slli	a6,a6,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     b7c:	40d487b3          	sub	a5,s1,a3
     b80:	00f5f463          	bgeu	a1,a5,b88 <main+0x654>
     b84:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     b88:	00869713          	slli	a4,a3,0x8
     b8c:	01076733          	or	a4,a4,a6
     b90:	01a79793          	slli	a5,a5,0x1a
     b94:	00e7e7b3          	or	a5,a5,a4
     b98:	0077e793          	ori	a5,a5,7
     b9c:	00001737          	lui	a4,0x1
     ba0:	00f42023          	sw	a5,0(s0)
     ba4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     ba8:	0080006f          	j	bb0 <main+0x67c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     bac:	2c070463          	beqz	a4,e74 <main+0x940>
            status = regs[REG_STATUS];
     bb0:	00442783          	lw	a5,4(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     bb4:	fff70713          	addi	a4,a4,-1
     bb8:	0017f793          	andi	a5,a5,1
     bbc:	fe0788e3          	beqz	a5,bac <main+0x678>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     bc0:	02068693          	addi	a3,a3,32
     bc4:	f896e2e3          	bltu	a3,s1,b48 <main+0x614>
    __asm__ volatile ("fence" ::: "memory");
     bc8:	0ff0000f          	fence
    for (uint32_t i = 0; i < count; ++i)
     bcc:	02c12783          	lw	a5,44(sp)
    __asm__ volatile ("fence" ::: "memory");
     bd0:	80000737          	lui	a4,0x80000
     bd4:	02470713          	addi	a4,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bd8:	033787b3          	mul	a5,a5,s3
    for (uint32_t i = 0; i < count; ++i)
     bdc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     be0:	012787b3          	add	a5,a5,s2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     be4:	0187d693          	srli	a3,a5,0x18
     be8:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     bec:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     bf0:	feea14e3          	bne	s4,a4,bd8 <main+0x6a4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bf4:	033787b3          	mul	a5,a5,s3
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     bf8:	800006b7          	lui	a3,0x80000
     bfc:	02468593          	addi	a1,a3,36 # 80000024 <w_buf>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c00:	f00000b7          	lui	ra,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c04:	f00003b7          	lui	t2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c08:	f00002b7          	lui	t0,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c0c:	f0000fb7          	lui	t6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c10:	f0000f37          	lui	t5,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c14:	f0000eb7          	lui	t4,0xf0000
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     c18:	01000613          	li	a2,16
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c1c:	012787b3          	add	a5,a5,s2
     c20:	03378733          	mul	a4,a5,s3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c24:	0147d793          	srli	a5,a5,0x14
     c28:	80078793          	addi	a5,a5,-2048
     c2c:	00fba023          	sw	a5,0(s7)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     c30:	f0001537          	lui	a0,0xf0001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c34:	012706b3          	add	a3,a4,s2
     c38:	03368733          	mul	a4,a3,s3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c3c:	0116f6b3          	and	a3,a3,a7
     c40:	01b6e6b3          	or	a3,a3,s11
     c44:	00db2023          	sw	a3,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c48:	01270733          	add	a4,a4,s2
     c4c:	033706b3          	mul	a3,a4,s3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c50:	01875713          	srli	a4,a4,0x18
     c54:	00777713          	andi	a4,a4,7
     c58:	00570713          	addi	a4,a4,5
     c5c:	00eaa023          	sw	a4,0(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c60:	012686b3          	add	a3,a3,s2
     c64:	03368733          	mul	a4,a3,s3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c68:	0146d693          	srli	a3,a3,0x14
     c6c:	80068693          	addi	a3,a3,-2048
     c70:	00dba223          	sw	a3,4(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c74:	01270733          	add	a4,a4,s2
     c78:	03370e33          	mul	t3,a4,s3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c7c:	01177733          	and	a4,a4,a7
     c80:	01b76733          	or	a4,a4,s11
     c84:	00eb2223          	sw	a4,4(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c88:	012e0e33          	add	t3,t3,s2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c8c:	018e5813          	srli	a6,t3,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c90:	03c12623          	sw	t3,44(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c94:	00787813          	andi	a6,a6,7
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     c98:	00642623          	sw	t1,12(s0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c9c:	00580813          	addi	a6,a6,5
     ca0:	010aa223          	sw	a6,4(s5)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ca4:	40f0a023          	sw	a5,1024(ra) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ca8:	000b2783          	lw	a5,0(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cac:	41000833          	neg	a6,a6
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     cb0:	44f3a023          	sw	a5,1088(t2) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cb4:	000aa783          	lw	a5,0(s5)
     cb8:	40f007b3          	neg	a5,a5
     cbc:	48f2a023          	sw	a5,1152(t0) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     cc0:	40dfa223          	sw	a3,1028(t6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     cc4:	44ef2223          	sw	a4,1092(t5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cc8:	490ea223          	sw	a6,1156(t4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     ccc:	007f87b7          	lui	a5,0x7f8
     cd0:	4cf42023          	sw	a5,1216(s0)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     cd4:	cecff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     cd8:	0ff0000f          	fence
            pushed_steps = (need_words << 2) / c_in;
     cdc:	80000537          	lui	a0,0x80000
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     ce0:	01a42823          	sw	s10,16(s0)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     ce4:	400007b7          	lui	a5,0x40000
     ce8:	01842a23          	sw	s8,20(s0)
    uint32_t pushed_steps = 0;
     cec:	00000613          	li	a2,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     cf0:	00000693          	li	a3,0
            pushed_steps = (need_words << 2) / c_in;
     cf4:	ffe50513          	addi	a0,a0,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     cf8:	02000593          	li	a1,32
     cfc:	fff78893          	addi	a7,a5,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     d00:	02868793          	addi	a5,a3,40
        if (need_end > len_in) need_end = len_in;
     d04:	00f4f463          	bgeu	s1,a5,d0c <main+0x7d8>
     d08:	00048793          	mv	a5,s1
        if (pushed_steps < need_end) {
     d0c:	00000813          	li	a6,0
     d10:	02f67263          	bgeu	a2,a5,d34 <main+0x800>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     d14:	00179793          	slli	a5,a5,0x1
     d18:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     d1c:	00165613          	srli	a2,a2,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     d20:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
     d24:	40c80833          	sub	a6,a6,a2
            pushed_steps = (need_words << 2) / c_in;
     d28:	0017d793          	srli	a5,a5,0x1
     d2c:	00a7f633          	and	a2,a5,a0
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     d30:	01481813          	slli	a6,a6,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     d34:	40d487b3          	sub	a5,s1,a3
     d38:	00f5f463          	bgeu	a1,a5,d40 <main+0x80c>
     d3c:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     d40:	00869713          	slli	a4,a3,0x8
     d44:	01076733          	or	a4,a4,a6
     d48:	01a79793          	slli	a5,a5,0x1a
     d4c:	00e7e7b3          	or	a5,a5,a4
     d50:	0077e793          	ori	a5,a5,7
     d54:	00001737          	lui	a4,0x1
     d58:	00f42023          	sw	a5,0(s0)
     d5c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     d60:	0080006f          	j	d68 <main+0x834>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d64:	10070863          	beqz	a4,e74 <main+0x940>
            status = regs[REG_STATUS];
     d68:	00442783          	lw	a5,4(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d6c:	fff70713          	addi	a4,a4,-1
     d70:	0017f793          	andi	a5,a5,1
     d74:	fe0788e3          	beqz	a5,d64 <main+0x830>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d78:	02068693          	addi	a3,a3,32
     d7c:	f896e2e3          	bltu	a3,s1,d00 <main+0x7cc>
    __asm__ volatile ("fence" ::: "memory");
     d80:	0ff0000f          	fence
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     d84:	003cec93          	ori	s9,s9,3
    __asm__ volatile ("fence" ::: "memory");
     d88:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     d8c:	f00007b7          	lui	a5,0xf0000
     d90:	1387a023          	sw	s8,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     d94:	13a7a423          	sw	s10,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     d98:	00001737          	lui	a4,0x1
     d9c:	1397a623          	sw	s9,300(a5)
     da0:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     da4:	0080006f          	j	dac <main+0x878>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     da8:	00070a63          	beqz	a4,dbc <main+0x888>
        status = regs[REG_VDMEM_CTRL];
     dac:	12c42783          	lw	a5,300(s0)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     db0:	fff70713          	addi	a4,a4,-1
     db4:	0017f793          	andi	a5,a5,1
     db8:	fe0788e3          	beqz	a5,da8 <main+0x874>
    __asm__ volatile ("fence" ::: "memory");
     dbc:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     dc0:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     dc4:	00812783          	lw	a5,8(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     dc8:	13a42023          	sw	s10,288(s0)
    regs[REG_VDMEM_CTRL] = ctrl;
     dcc:	00001737          	lui	a4,0x1
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     dd0:	12f42223          	sw	a5,292(s0)
    regs[REG_VDMEM_CTRL] = ctrl;
     dd4:	000407b7          	lui	a5,0x40
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     dd8:	13842423          	sw	s8,296(s0)
    regs[REG_VDMEM_CTRL] = ctrl;
     ddc:	20178793          	addi	a5,a5,513 # 40201 <__neorv32_ram_size+0x30201>
     de0:	12f42623          	sw	a5,300(s0)
     de4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x2cc>
     de8:	0080006f          	j	df0 <main+0x8bc>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     dec:	00070a63          	beqz	a4,e00 <main+0x8cc>
        status = regs[REG_VDMEM_CTRL];
     df0:	12c42783          	lw	a5,300(s0)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     df4:	fff70713          	addi	a4,a4,-1
     df8:	0017f793          	andi	a5,a5,1
     dfc:	fe0788e3          	beqz	a5,dec <main+0x8b8>
    __asm__ volatile ("fence" ::: "memory");
     e00:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
     e04:	01012783          	lw	a5,16(sp)
     e08:	00800713          	li	a4,8
     e0c:	20100493          	li	s1,513
     e10:	00178793          	addi	a5,a5,1
     e14:	00078693          	mv	a3,a5
     e18:	00f12823          	sw	a5,16(sp)
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e1c:	00000793          	li	a5,0
    for (uint32_t b = 0; b < 8U; ++b) {
     e20:	06e68a63          	beq	a3,a4,e94 <main+0x960>
     e24:	000d0713          	mv	a4,s10
     e28:	000c0d13          	mv	s10,s8
     e2c:	00070c13          	mv	s8,a4
     e30:	aedff06f          	j	91c <main+0x3e8>
     e34:	05812a03          	lw	s4,88(sp)
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     e38:	00100c93          	li	s9,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     e3c:	06c12083          	lw	ra,108(sp)
     e40:	06812403          	lw	s0,104(sp)
     e44:	06412483          	lw	s1,100(sp)
     e48:	06012903          	lw	s2,96(sp)
     e4c:	05c12983          	lw	s3,92(sp)
     e50:	05412a83          	lw	s5,84(sp)
     e54:	05012b03          	lw	s6,80(sp)
     e58:	04c12b83          	lw	s7,76(sp)
     e5c:	04812c03          	lw	s8,72(sp)
     e60:	04012d03          	lw	s10,64(sp)
     e64:	000c8513          	mv	a0,s9
     e68:	04412c83          	lw	s9,68(sp)
     e6c:	07010113          	addi	sp,sp,112
     e70:	00008067          	ret
     e74:	05812a03          	lw	s4,88(sp)
     e78:	03c12d83          	lw	s11,60(sp)
     e7c:	fbdff06f          	j	e38 <main+0x904>
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     e80:	000025b7          	lui	a1,0x2
     e84:	06c58593          	addi	a1,a1,108 # 206c <__fini_array_end>
     e88:	fff50537          	lui	a0,0xfff50
     e8c:	118010ef          	jal	1fa4 <neorv32_uart_printf>
     e90:	fa9ff06f          	j	e38 <main+0x904>
    fill_qparams(2U, &rng);
     e94:	02c10513          	addi	a0,sp,44
     e98:	01c12c83          	lw	s9,28(sp)
     e9c:	d34ff0ef          	jal	3d0 <fill_qparams.constprop.0>
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
     ea0:	20100613          	li	a2,513
     ea4:	000d0593          	mv	a1,s10
     ea8:	000c0513          	mv	a0,s8
     eac:	ddcff0ef          	jal	488 <preact_relu_dmem_min.constprop.0.isra.0>
    for (uint32_t i = 0; i < count; ++i)
     eb0:	80000737          	lui	a4,0x80000
     eb4:	00001637          	lui	a2,0x1
     eb8:	02c12783          	lw	a5,44(sp)
     ebc:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
     ec0:	c0660613          	addi	a2,a2,-1018 # c06 <main+0x6d2>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ec4:	00196537          	lui	a0,0x196
     ec8:	3c6ef5b7          	lui	a1,0x3c6ef
     ecc:	00c68633          	add	a2,a3,a2
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
     ed0:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ed4:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     ed8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     edc:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     ee0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ee4:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     ee8:	0187d693          	srli	a3,a5,0x18
     eec:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     ef0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     ef4:	fee614e3          	bne	a2,a4,edc <main+0x9a8>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ef8:	001965b7          	lui	a1,0x196
     efc:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     f00:	40000537          	lui	a0,0x40000
     f04:	00000693          	li	a3,0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f08:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     f0c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     f10:	fff50e13          	addi	t3,a0,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    for (uint32_t c = 0; c < ch; ++c) {
     f14:	00c00313          	li	t1,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f18:	02b787b3          	mul	a5,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     f1c:	01768eb3          	add	t4,a3,s7
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     f20:	016688b3          	add	a7,a3,s6
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     f24:	01568833          	add	a6,a3,s5
    for (uint32_t c = 0; c < ch; ++c) {
     f28:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f2c:	00c787b3          	add	a5,a5,a2
     f30:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     f34:	0147d793          	srli	a5,a5,0x14
     f38:	80078793          	addi	a5,a5,-2048
     f3c:	00fea023          	sw	a5,0(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f40:	00c70733          	add	a4,a4,a2
     f44:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     f48:	01c77733          	and	a4,a4,t3
     f4c:	00a76733          	or	a4,a4,a0
     f50:	00e8a023          	sw	a4,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     f54:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     f58:	0187d713          	srli	a4,a5,0x18
     f5c:	00777713          	andi	a4,a4,7
     f60:	00570713          	addi	a4,a4,5
     f64:	00e82023          	sw	a4,0(a6)
    for (uint32_t c = 0; c < ch; ++c) {
     f68:	fa6698e3          	bne	a3,t1,f18 <main+0x9e4>
    for (uint32_t c = 0; c < 3U; ++c) {
     f6c:	00001337          	lui	t1,0x1
     f70:	02f12623          	sw	a5,44(sp)
     f74:	02810893          	addi	a7,sp,40
    for (uint32_t c = 0; c < ch; ++c) {
     f78:	00000813          	li	a6,0
     f7c:	402d0513          	addi	a0,s10,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     f80:	40000f37          	lui	t5,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     f84:	00100e93          	li	t4,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     f88:	f8000e13          	li	t3,-128
     f8c:	07f00f93          	li	t6,127
    for (uint32_t c = 0; c < 3U; ++c) {
     f90:	c0630313          	addi	t1,t1,-1018 # c06 <main+0x6d2>
        for (uint32_t i = 0; i < flat_len; ++i)
     f94:	800007b7          	lui	a5,0x80000
     f98:	02478793          	addi	a5,a5,36 # 80000024 <w_buf>
     f9c:	010786b3          	add	a3,a5,a6
        int32_t sum = 0;
     fa0:	00000613          	li	a2,0
    for (uint32_t c = 0; c < ch; ++c) {
     fa4:	000d0793          	mv	a5,s10
            sum += (int32_t)in[i] * (int32_t)wc[i];
     fa8:	00078703          	lb	a4,0(a5)
     fac:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
     fb0:	00178793          	addi	a5,a5,1
     fb4:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
     fb8:	02b70733          	mul	a4,a4,a1
     fbc:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
     fc0:	fef514e3          	bne	a0,a5,fa8 <main+0xa74>
    const int32_t corrected = raw + q_bias[ch];
     fc4:	000ba703          	lw	a4,0(s7)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     fc8:	000b2783          	lw	a5,0(s6)
    const uint32_t shift = q_shift[ch];
     fcc:	000aa383          	lw	t2,0(s5)
    const int32_t corrected = raw + q_bias[ch];
     fd0:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     fd4:	02f606b3          	mul	a3,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     fd8:	007e95b3          	sll	a1,t4,t2
     fdc:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     fe0:	0015d713          	srli	a4,a1,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     fe4:	f8000293          	li	t0,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
     fe8:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     fec:	01e687b3          	add	a5,a3,t5
     ff0:	00d7b6b3          	sltu	a3,a5,a3
     ff4:	01f7d793          	srli	a5,a5,0x1f
     ff8:	00c686b3          	add	a3,a3,a2
     ffc:	00169693          	slli	a3,a3,0x1
    1000:	00f6e7b3          	or	a5,a3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1004:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1008:	00f5f5b3          	and	a1,a1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    100c:	00d70733          	add	a4,a4,a3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1010:	00b73733          	sltu	a4,a4,a1
    1014:	4077d7b3          	sra	a5,a5,t2
    1018:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    101c:	01c7c863          	blt	a5,t3,102c <main+0xaf8>
    1020:	0affc063          	blt	t6,a5,10c0 <main+0xb8c>
    1024:	01879293          	slli	t0,a5,0x18
    1028:	4182d293          	srai	t0,t0,0x18
        out[c] = requant_sample(sum, c, -128);
    102c:	00588023          	sb	t0,0(a7)
    for (uint32_t c = 0; c < 3U; ++c) {
    1030:	40280813          	addi	a6,a6,1026
    1034:	00188893          	addi	a7,a7,1
    1038:	004b8b93          	addi	s7,s7,4
    103c:	004b0b13          	addi	s6,s6,4
    1040:	004a8a93          	addi	s5,s5,4
    1044:	f46818e3          	bne	a6,t1,f94 <main+0xa60>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1048:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    104c:	02810683          	lb	a3,40(sp)
    1050:	811ca7b7          	lui	a5,0x811ca
    1054:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1058:	0ff6f593          	zext.b	a1,a3
    105c:	01000837          	lui	a6,0x1000
    1060:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1064:	00f5c5b3          	xor	a1,a1,a5
    1068:	030585b3          	mul	a1,a1,a6
    106c:	02910703          	lb	a4,41(sp)
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1070:	01812883          	lw	a7,24(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1074:	02a10783          	lb	a5,42(sp)
    1078:	0ff77513          	zext.b	a0,a4
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    107c:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1080:	0ff7f313          	zext.b	t1,a5
    1084:	00a5c5b3          	xor	a1,a1,a0
    1088:	030588b3          	mul	a7,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    108c:	000025b7          	lui	a1,0x2
    1090:	08458593          	addi	a1,a1,132 # 2084 <__fini_array_end+0x18>
    1094:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1098:	0068c8b3          	xor	a7,a7,t1
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    109c:	03088833          	mul	a6,a7,a6
    10a0:	705000ef          	jal	1fa4 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    10a4:	000025b7          	lui	a1,0x2
    10a8:	0a458593          	addi	a1,a1,164 # 20a4 <__fini_array_end+0x38>
    10ac:	fff50537          	lui	a0,0xfff50
    10b0:	6f5000ef          	jal	1fa4 <neorv32_uart_printf>
    10b4:	05812a03          	lw	s4,88(sp)
    10b8:	03c12d83          	lw	s11,60(sp)
    return 0;
    10bc:	d81ff06f          	j	e3c <main+0x908>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    10c0:	07f00293          	li	t0,127
    10c4:	f69ff06f          	j	102c <main+0xaf8>

000010c8 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    10c8:	000027b7          	lui	a5,0x2
    10cc:	0b478793          	addi	a5,a5,180 # 20b4 <__fini_array_end+0x48>
    10d0:	0047a683          	lw	a3,4(a5)
    10d4:	0087a703          	lw	a4,8(a5)
    10d8:	0007a803          	lw	a6,0(a5)
    10dc:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    10e0:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    10e4:	00d12823          	sw	a3,16(sp)
    10e8:	00e12a23          	sw	a4,20(sp)
    10ec:	00f12c23          	sw	a5,24(sp)
    10f0:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    10f4:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    10f8:	ffe60693          	addi	a3,a2,-2
    10fc:	00e00793          	li	a5,14
    tmp[i] = 0;
    1100:	02012023          	sw	zero,32(sp)
    1104:	02012223          	sw	zero,36(sp)
    1108:	02012423          	sw	zero,40(sp)
    110c:	02012623          	sw	zero,44(sp)
    1110:	02012823          	sw	zero,48(sp)
    1114:	02012a23          	sw	zero,52(sp)
    1118:	02012c23          	sw	zero,56(sp)
    111c:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1120:	03f10713          	addi	a4,sp,63
    1124:	04d7e463          	bltu	a5,a3,116c <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1128:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    112c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1130:	00058693          	mv	a3,a1
    1134:	04078793          	addi	a5,a5,64
    1138:	002787b3          	add	a5,a5,sp
    113c:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    1140:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1144:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1148:	fec6f0e3          	bgeu	a3,a2,1128 <neorv32_aux_itoa+0x60>
    114c:	01c10793          	addi	a5,sp,28
    1150:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1154:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1158:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    115c:	00070663          	beqz	a4,1168 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    1160:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1164:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1168:	fef696e3          	bne	a3,a5,1154 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    116c:	00050023          	sb	zero,0(a0)
}
    1170:	04010113          	addi	sp,sp,64
    1174:	00008067          	ret

00001178 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1178:	34011073          	csrw	mscratch,sp
    117c:	f8010113          	addi	sp,sp,-128
    1180:	00112223          	sw	ra,4(sp)
    1184:	340110f3          	csrrw	ra,mscratch,sp
    1188:	00112423          	sw	ra,8(sp)
    118c:	00312623          	sw	gp,12(sp)
    1190:	00412823          	sw	tp,16(sp)
    1194:	00512a23          	sw	t0,20(sp)
    1198:	00612c23          	sw	t1,24(sp)
    119c:	00712e23          	sw	t2,28(sp)
    11a0:	02812023          	sw	s0,32(sp)
    11a4:	02912223          	sw	s1,36(sp)
    11a8:	02a12423          	sw	a0,40(sp)
    11ac:	02b12623          	sw	a1,44(sp)
    11b0:	02c12823          	sw	a2,48(sp)
    11b4:	02d12a23          	sw	a3,52(sp)
    11b8:	02e12c23          	sw	a4,56(sp)
    11bc:	02f12e23          	sw	a5,60(sp)
    11c0:	05012023          	sw	a6,64(sp)
    11c4:	05112223          	sw	a7,68(sp)
    11c8:	05212423          	sw	s2,72(sp)
    11cc:	05312623          	sw	s3,76(sp)
    11d0:	05412823          	sw	s4,80(sp)
    11d4:	05512a23          	sw	s5,84(sp)
    11d8:	05612c23          	sw	s6,88(sp)
    11dc:	05712e23          	sw	s7,92(sp)
    11e0:	07812023          	sw	s8,96(sp)
    11e4:	07912223          	sw	s9,100(sp)
    11e8:	07a12423          	sw	s10,104(sp)
    11ec:	07b12623          	sw	s11,108(sp)
    11f0:	07c12823          	sw	t3,112(sp)
    11f4:	07d12a23          	sw	t4,116(sp)
    11f8:	07e12c23          	sw	t5,120(sp)
    11fc:	07f12e23          	sw	t6,124(sp)
    1200:	34202573          	csrr	a0,mcause
    1204:	01855593          	srli	a1,a0,0x18
    1208:	01f57613          	andi	a2,a0,31
    120c:	00261613          	slli	a2,a2,0x2
    1210:	00b60633          	add	a2,a2,a1
    1214:	80003517          	auipc	a0,0x80003
    1218:	a2450513          	addi	a0,a0,-1500 # 80003c38 <__neorv32_rte_vector_lut>
    121c:	00a60633          	add	a2,a2,a0
    1220:	00062603          	lw	a2,0(a2)
    1224:	000600e7          	jalr	a2
    1228:	34202573          	csrr	a0,mcause
    122c:	00054c63          	bltz	a0,1244 <__neorv32_rte_core+0xcc>
    1230:	00100593          	li	a1,1
    1234:	00b50863          	beq	a0,a1,1244 <__neorv32_rte_core+0xcc>
    1238:	341025f3          	csrr	a1,mepc
    123c:	00458513          	addi	a0,a1,4
    1240:	34151073          	csrw	mepc,a0
    1244:	00412083          	lw	ra,4(sp)
    1248:	00c12183          	lw	gp,12(sp)
    124c:	01012203          	lw	tp,16(sp)
    1250:	01412283          	lw	t0,20(sp)
    1254:	01812303          	lw	t1,24(sp)
    1258:	01c12383          	lw	t2,28(sp)
    125c:	02012403          	lw	s0,32(sp)
    1260:	02412483          	lw	s1,36(sp)
    1264:	02812503          	lw	a0,40(sp)
    1268:	02c12583          	lw	a1,44(sp)
    126c:	03012603          	lw	a2,48(sp)
    1270:	03412683          	lw	a3,52(sp)
    1274:	03812703          	lw	a4,56(sp)
    1278:	03c12783          	lw	a5,60(sp)
    127c:	04012803          	lw	a6,64(sp)
    1280:	04412883          	lw	a7,68(sp)
    1284:	04812903          	lw	s2,72(sp)
    1288:	04c12983          	lw	s3,76(sp)
    128c:	05012a03          	lw	s4,80(sp)
    1290:	05412a83          	lw	s5,84(sp)
    1294:	05812b03          	lw	s6,88(sp)
    1298:	05c12b83          	lw	s7,92(sp)
    129c:	06012c03          	lw	s8,96(sp)
    12a0:	06412c83          	lw	s9,100(sp)
    12a4:	06812d03          	lw	s10,104(sp)
    12a8:	06c12d83          	lw	s11,108(sp)
    12ac:	07012e03          	lw	t3,112(sp)
    12b0:	07412e83          	lw	t4,116(sp)
    12b4:	07812f03          	lw	t5,120(sp)
    12b8:	07c12f83          	lw	t6,124(sp)
    12bc:	00812103          	lw	sp,8(sp)
    12c0:	30200073          	mret

000012c4 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    12c4:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12c8:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    12cc:	02112e23          	sw	ra,60(sp)
    12d0:	02912a23          	sw	s1,52(sp)
    12d4:	03212823          	sw	s2,48(sp)
    12d8:	03312623          	sw	s3,44(sp)
    12dc:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e0:	00d000ef          	jal	1aec <neorv32_uart_available>
    12e4:	0c051463          	bnez	a0,13ac <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    12e8:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    12ec:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12f0:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    12f4:	08078e63          	beqz	a5,1390 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12f8:	7f4000ef          	jal	1aec <neorv32_uart_available>
    12fc:	0c051263          	bnez	a0,13c0 <__neorv32_rte_panic+0xfc>
    1300:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1304:	00b7d713          	srli	a4,a5,0xb
    1308:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    130c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1310:	04070263          	beqz	a4,1354 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1314:	7d8000ef          	jal	1aec <neorv32_uart_available>
    1318:	0a051e63          	bnez	a0,13d4 <__neorv32_rte_panic+0x110>
    131c:	34202973          	csrr	s2,mcause
  switch (cause) {
    1320:	00b00793          	li	a5,11
    1324:	0527fa63          	bgeu	a5,s2,1378 <__neorv32_rte_panic+0xb4>
    1328:	800007b7          	lui	a5,0x80000
    132c:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1330:	00f907b3          	add	a5,s2,a5
    1334:	01c00713          	li	a4,28
    1338:	0af76863          	bltu	a4,a5,13e8 <__neorv32_rte_panic+0x124>
    133c:	00002737          	lui	a4,0x2
    1340:	00279793          	slli	a5,a5,0x2
    1344:	3ec70713          	addi	a4,a4,1004 # 23ec <__fini_array_end+0x380>
    1348:	00e787b3          	add	a5,a5,a4
    134c:	0007a783          	lw	a5,0(a5)
    1350:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1354:	798000ef          	jal	1aec <neorv32_uart_available>
    1358:	fc0502e3          	beqz	a0,131c <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    135c:	000025b7          	lui	a1,0x2
    1360:	0f858593          	addi	a1,a1,248 # 20f8 <__fini_array_end+0x8c>
    1364:	fff50537          	lui	a0,0xfff50
    1368:	06d000ef          	jal	1bd4 <neorv32_uart_puts>
    136c:	34202973          	csrr	s2,mcause
  switch (cause) {
    1370:	00b00793          	li	a5,11
    1374:	fb27eae3          	bltu	a5,s2,1328 <__neorv32_rte_panic+0x64>
    1378:	00002737          	lui	a4,0x2
    137c:	00291793          	slli	a5,s2,0x2
    1380:	46070713          	addi	a4,a4,1120 # 2460 <__fini_array_end+0x3f4>
    1384:	00e787b3          	add	a5,a5,a4
    1388:	0007a783          	lw	a5,0(a5)
    138c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1390:	75c000ef          	jal	1aec <neorv32_uart_available>
    1394:	f60506e3          	beqz	a0,1300 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1398:	000025b7          	lui	a1,0x2
    139c:	0ec58593          	addi	a1,a1,236 # 20ec <__fini_array_end+0x80>
    13a0:	fff50537          	lui	a0,0xfff50
    13a4:	031000ef          	jal	1bd4 <neorv32_uart_puts>
}
    13a8:	f59ff06f          	j	1300 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    13ac:	000025b7          	lui	a1,0x2
    13b0:	0c858593          	addi	a1,a1,200 # 20c8 <__fini_array_end+0x5c>
    13b4:	fff50537          	lui	a0,0xfff50
    13b8:	01d000ef          	jal	1bd4 <neorv32_uart_puts>
}
    13bc:	f2dff06f          	j	12e8 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    13c0:	000025b7          	lui	a1,0x2
    13c4:	0e458593          	addi	a1,a1,228 # 20e4 <__fini_array_end+0x78>
    13c8:	fff50537          	lui	a0,0xfff50
    13cc:	009000ef          	jal	1bd4 <neorv32_uart_puts>
}
    13d0:	f31ff06f          	j	1300 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    13d4:	000025b7          	lui	a1,0x2
    13d8:	0f458593          	addi	a1,a1,244 # 20f4 <__fini_array_end+0x88>
    13dc:	fff50537          	lui	a0,0xfff50
    13e0:	7f4000ef          	jal	1bd4 <neorv32_uart_puts>
}
    13e4:	f39ff06f          	j	131c <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13e8:	fff50537          	lui	a0,0xfff50
    13ec:	700000ef          	jal	1aec <neorv32_uart_available>
    13f0:	64051863          	bnez	a0,1a40 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    13f4:	000024b7          	lui	s1,0x2
    13f8:	3d848493          	addi	s1,s1,984 # 23d8 <__fini_array_end+0x36c>
    13fc:	0004a583          	lw	a1,0(s1)
    1400:	0044a603          	lw	a2,4(s1)
    1404:	0084a683          	lw	a3,8(s1)
    1408:	00c4a703          	lw	a4,12(s1)
    140c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1410:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1414:	00b12623          	sw	a1,12(sp)
    1418:	00c12823          	sw	a2,16(sp)
    141c:	00d12a23          	sw	a3,20(sp)
    1420:	00e12c23          	sw	a4,24(sp)
    1424:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1428:	6c4000ef          	jal	1aec <neorv32_uart_available>
    142c:	50051c63          	bnez	a0,1944 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1430:	00100993          	li	s3,1
    1434:	0480006f          	j	147c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1438:	fff50537          	lui	a0,0xfff50
    143c:	000024b7          	lui	s1,0x2
    1440:	6ac000ef          	jal	1aec <neorv32_uart_available>
    1444:	3d848493          	addi	s1,s1,984 # 23d8 <__fini_array_end+0x36c>
    1448:	fe0504e3          	beqz	a0,1430 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    144c:	000025b7          	lui	a1,0x2
    1450:	12c58593          	addi	a1,a1,300 # 212c <__fini_array_end+0xc0>
    1454:	fff50537          	lui	a0,0xfff50
    1458:	77c000ef          	jal	1bd4 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    145c:	00100993          	li	s3,1
    1460:	01c0006f          	j	147c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1464:	fff50537          	lui	a0,0xfff50
    1468:	684000ef          	jal	1aec <neorv32_uart_available>
    146c:	5e051463          	bnez	a0,1a54 <__neorv32_rte_panic_halt+0x4a8>
    1470:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    1474:	00000993          	li	s3,0
    1478:	3d848493          	addi	s1,s1,984 # 23d8 <__fini_array_end+0x36c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    147c:	fff50537          	lui	a0,0xfff50
    1480:	66c000ef          	jal	1aec <neorv32_uart_available>
    1484:	58051063          	bnez	a0,1a04 <__neorv32_rte_panic_halt+0x458>
    1488:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    148c:	0004a583          	lw	a1,0(s1)
    1490:	0044a603          	lw	a2,4(s1)
    1494:	0084a683          	lw	a3,8(s1)
    1498:	00c4a703          	lw	a4,12(s1)
    149c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    14a4:	00b12623          	sw	a1,12(sp)
    14a8:	00c12823          	sw	a2,16(sp)
    14ac:	00d12a23          	sw	a3,20(sp)
    14b0:	00e12c23          	sw	a4,24(sp)
    14b4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b8:	634000ef          	jal	1aec <neorv32_uart_available>
    14bc:	4e051863          	bnez	a0,19ac <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14c0:	fff50537          	lui	a0,0xfff50
    14c4:	628000ef          	jal	1aec <neorv32_uart_available>
    14c8:	4c051863          	bnez	a0,1998 <__neorv32_rte_panic_halt+0x3ec>
    14cc:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    14d0:	0004a583          	lw	a1,0(s1)
    14d4:	0044a603          	lw	a2,4(s1)
    14d8:	0084a683          	lw	a3,8(s1)
    14dc:	00c4a703          	lw	a4,12(s1)
    14e0:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14e4:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    14e8:	00b12623          	sw	a1,12(sp)
    14ec:	00c12823          	sw	a2,16(sp)
    14f0:	00d12a23          	sw	a3,20(sp)
    14f4:	00e12c23          	sw	a4,24(sp)
    14f8:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14fc:	5f0000ef          	jal	1aec <neorv32_uart_available>
    1500:	02051a63          	bnez	a0,1534 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1504:	08094063          	bltz	s2,1584 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1508:	08099c63          	bnez	s3,15a0 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    150c:	fff50537          	lui	a0,0xfff50
    1510:	5dc000ef          	jal	1aec <neorv32_uart_available>
    1514:	0a051663          	bnez	a0,15c0 <__neorv32_rte_panic_halt+0x14>
}
    1518:	03c12083          	lw	ra,60(sp)
    151c:	03412483          	lw	s1,52(sp)
    1520:	03012903          	lw	s2,48(sp)
    1524:	02c12983          	lw	s3,44(sp)
    1528:	02812a03          	lw	s4,40(sp)
    152c:	04010113          	addi	sp,sp,64
    1530:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1534:	03000593          	li	a1,48
    1538:	fff50537          	lui	a0,0xfff50
    153c:	02812c23          	sw	s0,56(sp)
    1540:	680000ef          	jal	1bc0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1544:	07800593          	li	a1,120
    1548:	fff50537          	lui	a0,0xfff50
    154c:	674000ef          	jal	1bc0 <neorv32_uart_putc>
    1550:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1554:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1558:	008a57b3          	srl	a5,s4,s0
    155c:	00f7f793          	andi	a5,a5,15
    1560:	02078793          	addi	a5,a5,32
    1564:	002787b3          	add	a5,a5,sp
    1568:	fec7c583          	lbu	a1,-20(a5)
    156c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1570:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1574:	64c000ef          	jal	1bc0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1578:	fe9410e3          	bne	s0,s1,1558 <__neorv32_rte_panic+0x294>
    157c:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1580:	f80954e3          	bgez	s2,1508 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1584:	fff50537          	lui	a0,0xfff50
    1588:	564000ef          	jal	1aec <neorv32_uart_available>
    158c:	4a051063          	bnez	a0,1a2c <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1590:	00100793          	li	a5,1
    1594:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1598:	3047b073          	csrc	mie,a5
  if (fatal) {
    159c:	f60988e3          	beqz	s3,150c <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a0:	fff50537          	lui	a0,0xfff50
    15a4:	548000ef          	jal	1aec <neorv32_uart_available>
    15a8:	46051863          	bnez	a0,1a18 <__neorv32_rte_panic_halt+0x46c>

000015ac <__neorv32_rte_panic_halt>:
    asm volatile (
    15ac:	10500073          	wfi
    15b0:	ffdff06f          	j	15ac <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15b4:	fff50537          	lui	a0,0xfff50
    15b8:	534000ef          	jal	1aec <neorv32_uart_available>
    15bc:	f4050ee3          	beqz	a0,1518 <__neorv32_rte_panic+0x254>
}
    15c0:	03c12083          	lw	ra,60(sp)
    15c4:	03412483          	lw	s1,52(sp)
    15c8:	03012903          	lw	s2,48(sp)
    15cc:	02c12983          	lw	s3,44(sp)
    15d0:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    15d4:	000025b7          	lui	a1,0x2
    15d8:	3bc58593          	addi	a1,a1,956 # 23bc <__fini_array_end+0x350>
    15dc:	fff50537          	lui	a0,0xfff50
}
    15e0:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    15e4:	5f00006f          	j	1bd4 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e8:	fff50537          	lui	a0,0xfff50
    15ec:	500000ef          	jal	1aec <neorv32_uart_available>
    15f0:	46051c63          	bnez	a0,1a68 <__neorv32_rte_panic_halt+0x4bc>
    15f4:	000024b7          	lui	s1,0x2
    15f8:	3d848493          	addi	s1,s1,984 # 23d8 <__fini_array_end+0x36c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15fc:	00100993          	li	s3,1
    1600:	e7dff06f          	j	147c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1604:	fff50537          	lui	a0,0xfff50
    1608:	4e4000ef          	jal	1aec <neorv32_uart_available>
    160c:	e60502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1610:	000025b7          	lui	a1,0x2
    1614:	19058593          	addi	a1,a1,400 # 2190 <__fini_array_end+0x124>
    1618:	fff50537          	lui	a0,0xfff50
    161c:	5b8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1620:	e51ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1624:	fff50537          	lui	a0,0xfff50
    1628:	4c4000ef          	jal	1aec <neorv32_uart_available>
    162c:	e40502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1630:	000025b7          	lui	a1,0x2
    1634:	1ac58593          	addi	a1,a1,428 # 21ac <__fini_array_end+0x140>
    1638:	fff50537          	lui	a0,0xfff50
    163c:	598000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1640:	e31ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1644:	fff50537          	lui	a0,0xfff50
    1648:	4a4000ef          	jal	1aec <neorv32_uart_available>
    164c:	e20502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1650:	000025b7          	lui	a1,0x2
    1654:	1c058593          	addi	a1,a1,448 # 21c0 <__fini_array_end+0x154>
    1658:	fff50537          	lui	a0,0xfff50
    165c:	578000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1660:	e11ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1664:	fff50537          	lui	a0,0xfff50
    1668:	484000ef          	jal	1aec <neorv32_uart_available>
    166c:	e00502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1670:	000025b7          	lui	a1,0x2
    1674:	1e058593          	addi	a1,a1,480 # 21e0 <__fini_array_end+0x174>
    1678:	fff50537          	lui	a0,0xfff50
    167c:	558000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1680:	df1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1684:	fff50537          	lui	a0,0xfff50
    1688:	464000ef          	jal	1aec <neorv32_uart_available>
    168c:	de0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1690:	000025b7          	lui	a1,0x2
    1694:	16458593          	addi	a1,a1,356 # 2164 <__fini_array_end+0xf8>
    1698:	fff50537          	lui	a0,0xfff50
    169c:	538000ef          	jal	1bd4 <neorv32_uart_puts>
}
    16a0:	dd1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a4:	fff50537          	lui	a0,0xfff50
    16a8:	444000ef          	jal	1aec <neorv32_uart_available>
    16ac:	dc0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16b0:	000025b7          	lui	a1,0x2
    16b4:	17c58593          	addi	a1,a1,380 # 217c <__fini_array_end+0x110>
    16b8:	fff50537          	lui	a0,0xfff50
    16bc:	518000ef          	jal	1bd4 <neorv32_uart_puts>
}
    16c0:	db1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16c4:	fff50537          	lui	a0,0xfff50
    16c8:	424000ef          	jal	1aec <neorv32_uart_available>
    16cc:	da0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16d0:	000025b7          	lui	a1,0x2
    16d4:	14c58593          	addi	a1,a1,332 # 214c <__fini_array_end+0xe0>
    16d8:	fff50537          	lui	a0,0xfff50
    16dc:	4f8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    16e0:	d91ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16e4:	fff50537          	lui	a0,0xfff50
    16e8:	404000ef          	jal	1aec <neorv32_uart_available>
    16ec:	d80502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16f0:	000025b7          	lui	a1,0x2
    16f4:	22c58593          	addi	a1,a1,556 # 222c <__fini_array_end+0x1c0>
    16f8:	fff50537          	lui	a0,0xfff50
    16fc:	4d8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1700:	d71ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1704:	fff50537          	lui	a0,0xfff50
    1708:	3e4000ef          	jal	1aec <neorv32_uart_available>
    170c:	d60502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1710:	000025b7          	lui	a1,0x2
    1714:	21858593          	addi	a1,a1,536 # 2218 <__fini_array_end+0x1ac>
    1718:	fff50537          	lui	a0,0xfff50
    171c:	4b8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1720:	d51ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1724:	fff50537          	lui	a0,0xfff50
    1728:	3c4000ef          	jal	1aec <neorv32_uart_available>
    172c:	d40502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1730:	000025b7          	lui	a1,0x2
    1734:	34058593          	addi	a1,a1,832 # 2340 <__fini_array_end+0x2d4>
    1738:	fff50537          	lui	a0,0xfff50
    173c:	498000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1740:	d31ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1744:	fff50537          	lui	a0,0xfff50
    1748:	3a4000ef          	jal	1aec <neorv32_uart_available>
    174c:	d20502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1750:	000025b7          	lui	a1,0x2
    1754:	26858593          	addi	a1,a1,616 # 2268 <__fini_array_end+0x1fc>
    1758:	fff50537          	lui	a0,0xfff50
    175c:	478000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1760:	d11ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1764:	fff50537          	lui	a0,0xfff50
    1768:	384000ef          	jal	1aec <neorv32_uart_available>
    176c:	d00502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1770:	000025b7          	lui	a1,0x2
    1774:	33058593          	addi	a1,a1,816 # 2330 <__fini_array_end+0x2c4>
    1778:	fff50537          	lui	a0,0xfff50
    177c:	458000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1780:	cf1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1784:	fff50537          	lui	a0,0xfff50
    1788:	364000ef          	jal	1aec <neorv32_uart_available>
    178c:	ce0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1790:	000025b7          	lui	a1,0x2
    1794:	25858593          	addi	a1,a1,600 # 2258 <__fini_array_end+0x1ec>
    1798:	fff50537          	lui	a0,0xfff50
    179c:	438000ef          	jal	1bd4 <neorv32_uart_puts>
}
    17a0:	cd1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a4:	fff50537          	lui	a0,0xfff50
    17a8:	344000ef          	jal	1aec <neorv32_uart_available>
    17ac:	cc0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17b0:	000025b7          	lui	a1,0x2
    17b4:	24458593          	addi	a1,a1,580 # 2244 <__fini_array_end+0x1d8>
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	418000ef          	jal	1bd4 <neorv32_uart_puts>
}
    17c0:	cb1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c4:	fff50537          	lui	a0,0xfff50
    17c8:	324000ef          	jal	1aec <neorv32_uart_available>
    17cc:	ca0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d0:	000025b7          	lui	a1,0x2
    17d4:	31c58593          	addi	a1,a1,796 # 231c <__fini_array_end+0x2b0>
    17d8:	fff50537          	lui	a0,0xfff50
    17dc:	3f8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    17e0:	c91ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e4:	fff50537          	lui	a0,0xfff50
    17e8:	304000ef          	jal	1aec <neorv32_uart_available>
    17ec:	c80502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17f0:	000025b7          	lui	a1,0x2
    17f4:	30c58593          	addi	a1,a1,780 # 230c <__fini_array_end+0x2a0>
    17f8:	fff50537          	lui	a0,0xfff50
    17fc:	3d8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1800:	c71ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1804:	fff50537          	lui	a0,0xfff50
    1808:	2e4000ef          	jal	1aec <neorv32_uart_available>
    180c:	c60502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1810:	000025b7          	lui	a1,0x2
    1814:	2fc58593          	addi	a1,a1,764 # 22fc <__fini_array_end+0x290>
    1818:	fff50537          	lui	a0,0xfff50
    181c:	3b8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1820:	c51ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1824:	fff50537          	lui	a0,0xfff50
    1828:	2c4000ef          	jal	1aec <neorv32_uart_available>
    182c:	c40502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1830:	000025b7          	lui	a1,0x2
    1834:	2ec58593          	addi	a1,a1,748 # 22ec <__fini_array_end+0x280>
    1838:	fff50537          	lui	a0,0xfff50
    183c:	398000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1840:	c31ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1844:	fff50537          	lui	a0,0xfff50
    1848:	2a4000ef          	jal	1aec <neorv32_uart_available>
    184c:	c20502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1850:	000025b7          	lui	a1,0x2
    1854:	2dc58593          	addi	a1,a1,732 # 22dc <__fini_array_end+0x270>
    1858:	fff50537          	lui	a0,0xfff50
    185c:	378000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1860:	c11ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1864:	fff50537          	lui	a0,0xfff50
    1868:	284000ef          	jal	1aec <neorv32_uart_available>
    186c:	c00502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1870:	000025b7          	lui	a1,0x2
    1874:	2cc58593          	addi	a1,a1,716 # 22cc <__fini_array_end+0x260>
    1878:	fff50537          	lui	a0,0xfff50
    187c:	358000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1880:	bf1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1884:	fff50537          	lui	a0,0xfff50
    1888:	264000ef          	jal	1aec <neorv32_uart_available>
    188c:	be0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1890:	000025b7          	lui	a1,0x2
    1894:	2bc58593          	addi	a1,a1,700 # 22bc <__fini_array_end+0x250>
    1898:	fff50537          	lui	a0,0xfff50
    189c:	338000ef          	jal	1bd4 <neorv32_uart_puts>
}
    18a0:	bd1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a4:	fff50537          	lui	a0,0xfff50
    18a8:	244000ef          	jal	1aec <neorv32_uart_available>
    18ac:	bc0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18b0:	000025b7          	lui	a1,0x2
    18b4:	2ac58593          	addi	a1,a1,684 # 22ac <__fini_array_end+0x240>
    18b8:	fff50537          	lui	a0,0xfff50
    18bc:	318000ef          	jal	1bd4 <neorv32_uart_puts>
}
    18c0:	bb1ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c4:	fff50537          	lui	a0,0xfff50
    18c8:	224000ef          	jal	1aec <neorv32_uart_available>
    18cc:	ba0502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18d0:	000025b7          	lui	a1,0x2
    18d4:	29858593          	addi	a1,a1,664 # 2298 <__fini_array_end+0x22c>
    18d8:	fff50537          	lui	a0,0xfff50
    18dc:	2f8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    18e0:	b91ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e4:	fff50537          	lui	a0,0xfff50
    18e8:	204000ef          	jal	1aec <neorv32_uart_available>
    18ec:	b80502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18f0:	000025b7          	lui	a1,0x2
    18f4:	28858593          	addi	a1,a1,648 # 2288 <__fini_array_end+0x21c>
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	2d8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1900:	b71ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1904:	fff50537          	lui	a0,0xfff50
    1908:	1e4000ef          	jal	1aec <neorv32_uart_available>
    190c:	b60502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1910:	000025b7          	lui	a1,0x2
    1914:	27858593          	addi	a1,a1,632 # 2278 <__fini_array_end+0x20c>
    1918:	fff50537          	lui	a0,0xfff50
    191c:	2b8000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1920:	b51ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1924:	fff50537          	lui	a0,0xfff50
    1928:	1c4000ef          	jal	1aec <neorv32_uart_available>
    192c:	b40502e3          	beqz	a0,1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1930:	000025b7          	lui	a1,0x2
    1934:	20058593          	addi	a1,a1,512 # 2200 <__fini_array_end+0x194>
    1938:	fff50537          	lui	a0,0xfff50
    193c:	298000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1940:	b31ff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1944:	03000593          	li	a1,48
    1948:	fff50537          	lui	a0,0xfff50
    194c:	02812c23          	sw	s0,56(sp)
    1950:	270000ef          	jal	1bc0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1954:	07800593          	li	a1,120
    1958:	fff50537          	lui	a0,0xfff50
    195c:	264000ef          	jal	1bc0 <neorv32_uart_putc>
    1960:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1964:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1968:	008957b3          	srl	a5,s2,s0
    196c:	00f7f793          	andi	a5,a5,15
    1970:	02078793          	addi	a5,a5,32
    1974:	002787b3          	add	a5,a5,sp
    1978:	fec7c583          	lbu	a1,-20(a5)
    197c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1980:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1984:	23c000ef          	jal	1bc0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1988:	ff3410e3          	bne	s0,s3,1968 <__neorv32_rte_panic_halt+0x3bc>
    198c:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1990:	00100993          	li	s3,1
    1994:	ae9ff06f          	j	147c <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1998:	000025b7          	lui	a1,0x2
    199c:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x300>
    19a0:	fff50537          	lui	a0,0xfff50
    19a4:	230000ef          	jal	1bd4 <neorv32_uart_puts>
}
    19a8:	b25ff06f          	j	14cc <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    19ac:	03000593          	li	a1,48
    19b0:	fff50537          	lui	a0,0xfff50
    19b4:	02812c23          	sw	s0,56(sp)
    19b8:	03512223          	sw	s5,36(sp)
    19bc:	204000ef          	jal	1bc0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    19c0:	07800593          	li	a1,120
    19c4:	fff50537          	lui	a0,0xfff50
    19c8:	1f8000ef          	jal	1bc0 <neorv32_uart_putc>
    19cc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    19d0:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19d4:	008a57b3          	srl	a5,s4,s0
    19d8:	00f7f793          	andi	a5,a5,15
    19dc:	02078793          	addi	a5,a5,32
    19e0:	002787b3          	add	a5,a5,sp
    19e4:	fec7c583          	lbu	a1,-20(a5)
    19e8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    19ec:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19f0:	1d0000ef          	jal	1bc0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    19f4:	ff5410e3          	bne	s0,s5,19d4 <__neorv32_rte_panic_halt+0x428>
    19f8:	03812403          	lw	s0,56(sp)
    19fc:	02412a83          	lw	s5,36(sp)
    1a00:	ac1ff06f          	j	14c0 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a04:	000025b7          	lui	a1,0x2
    1a08:	36458593          	addi	a1,a1,868 # 2364 <__fini_array_end+0x2f8>
    1a0c:	fff50537          	lui	a0,0xfff50
    1a10:	1c4000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1a14:	a75ff06f          	j	1488 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a18:	000025b7          	lui	a1,0x2
    1a1c:	38c58593          	addi	a1,a1,908 # 238c <__fini_array_end+0x320>
    1a20:	fff50537          	lui	a0,0xfff50
    1a24:	1b0000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1a28:	b85ff06f          	j	15ac <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a2c:	000025b7          	lui	a1,0x2
    1a30:	37458593          	addi	a1,a1,884 # 2374 <__fini_array_end+0x308>
    1a34:	fff50537          	lui	a0,0xfff50
    1a38:	19c000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1a3c:	b55ff06f          	j	1590 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a40:	000025b7          	lui	a1,0x2
    1a44:	35058593          	addi	a1,a1,848 # 2350 <__fini_array_end+0x2e4>
    1a48:	fff50537          	lui	a0,0xfff50
    1a4c:	188000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1a50:	9a5ff06f          	j	13f4 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a54:	000025b7          	lui	a1,0x2
    1a58:	11858593          	addi	a1,a1,280 # 2118 <__fini_array_end+0xac>
    1a5c:	fff50537          	lui	a0,0xfff50
    1a60:	174000ef          	jal	1bd4 <neorv32_uart_puts>
}
    1a64:	a0dff06f          	j	1470 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a68:	000025b7          	lui	a1,0x2
    1a6c:	0fc58593          	addi	a1,a1,252 # 20fc <__fini_array_end+0x90>
    1a70:	fff50537          	lui	a0,0xfff50
    1a74:	160000ef          	jal	1bd4 <neorv32_uart_puts>
    1a78:	b7dff06f          	j	15f4 <__neorv32_rte_panic_halt+0x48>

00001a7c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a7c:	000027b7          	lui	a5,0x2
    1a80:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x254>
    1a84:	30079073          	csrw	mstatus,a5
    1a88:	00000793          	li	a5,0
    1a8c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1a90:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1a94:	04079063          	bnez	a5,1ad4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a98:	000015b7          	lui	a1,0x1
    1a9c:	80004637          	lui	a2,0x80004
    1aa0:	2c458593          	addi	a1,a1,708 # 12c4 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1aa4:	00000713          	li	a4,0
    1aa8:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    1aac:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ab0:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1ab4:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ab8:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1abc:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ac0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1ac4:	00f607b3          	add	a5,a2,a5
    1ac8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1acc:	00170713          	addi	a4,a4,1
    1ad0:	fea710e3          	bne	a4,a0,1ab0 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1ad4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1ad8:	000017b7          	lui	a5,0x1
    1adc:	17878793          	addi	a5,a5,376 # 1178 <__neorv32_rte_core>
    1ae0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1ae4:	30579073          	csrw	mtvec,a5
}
    1ae8:	00008067          	ret

00001aec <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1aec:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1af0:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1af4:	02e50463          	beq	a0,a4,1b1c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1af8:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1afc:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1b00:	00e78463          	beq	a5,a4,1b08 <neorv32_uart_available+0x1c>
  }
}
    1b04:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1b08:	fffe07b7          	lui	a5,0xfffe0
    1b0c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1b10:	020007b7          	lui	a5,0x2000
    1b14:	00f57533          	and	a0,a0,a5
}
    1b18:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1b1c:	fffe07b7          	lui	a5,0xfffe0
    1b20:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1b24:	000207b7          	lui	a5,0x20
    1b28:	00f57533          	and	a0,a0,a5
    1b2c:	00008067          	ret

00001b30 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1b30:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1b34:	fffe07b7          	lui	a5,0xfffe0
    1b38:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1b3c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1b40:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1b44:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1b48:	00000693          	li	a3,0
    1b4c:	02f77c63          	bgeu	a4,a5,1b84 <neorv32_uart_setup+0x54>
    1b50:	3ff00593          	li	a1,1023
    1b54:	0100006f          	j	1b64 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1b58:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1b5c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1b60:	00f5fe63          	bgeu	a1,a5,1b7c <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1b64:	ffe68713          	addi	a4,a3,-2
    1b68:	ffd77713          	andi	a4,a4,-3
    1b6c:	fe0716e3          	bnez	a4,1b58 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1b70:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1b74:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1b78:	fef5e6e3          	bltu	a1,a5,1b64 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1b7c:	00369693          	slli	a3,a3,0x3
    1b80:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1b84:	fff78793          	addi	a5,a5,-1
    1b88:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1b8c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1b90:	00679793          	slli	a5,a5,0x6
    1b94:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd9d4>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1b98:	00e67733          	and	a4,a2,a4
    1b9c:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1ba0:	00b7f7b3          	and	a5,a5,a1
    1ba4:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1ba8:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1bac:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1bb0:	00d50463          	beq	a0,a3,1bb8 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1bb4:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1bb8:	00e52023          	sw	a4,0(a0)
}
    1bbc:	00008067          	ret

00001bc0 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bc0:	00052783          	lw	a5,0(a0)
    1bc4:	00c79713          	slli	a4,a5,0xc
    1bc8:	fe075ce3          	bgez	a4,1bc0 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bcc:	00b52223          	sw	a1,4(a0)
}
    1bd0:	00008067          	ret

00001bd4 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1bd4:	0005c683          	lbu	a3,0(a1)
    1bd8:	00158613          	addi	a2,a1,1
    1bdc:	02068663          	beqz	a3,1c08 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1be0:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1be4:	00d00813          	li	a6,13
    if (c == '\n') {
    1be8:	02b68263          	beq	a3,a1,1c0c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bec:	00052783          	lw	a5,0(a0)
    1bf0:	00c79713          	slli	a4,a5,0xc
    1bf4:	fe075ce3          	bgez	a4,1bec <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bf8:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1bfc:	00064683          	lbu	a3,0(a2)
    1c00:	00160613          	addi	a2,a2,1
    1c04:	fe0692e3          	bnez	a3,1be8 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1c08:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c0c:	00052783          	lw	a5,0(a0)
    1c10:	00c79713          	slli	a4,a5,0xc
    1c14:	fe075ce3          	bgez	a4,1c0c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c18:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c1c:	fd1ff06f          	j	1bec <neorv32_uart_puts+0x18>

00001c20 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1c20:	fa010113          	addi	sp,sp,-96
    1c24:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1c28:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1c2c:	00012623          	sw	zero,12(sp)
    1c30:	00012823          	sw	zero,16(sp)
    1c34:	00012a23          	sw	zero,20(sp)
    1c38:	00012c23          	sw	zero,24(sp)
    1c3c:	00012e23          	sw	zero,28(sp)
    1c40:	02012023          	sw	zero,32(sp)
    1c44:	02012223          	sw	zero,36(sp)
    1c48:	02012423          	sw	zero,40(sp)
    1c4c:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1c50:	0c070663          	beqz	a4,1d1c <neorv32_uart_vprintf+0xfc>
    1c54:	05212823          	sw	s2,80(sp)
    1c58:	05312623          	sw	s3,76(sp)
    1c5c:	00002937          	lui	s2,0x2
    1c60:	000029b7          	lui	s3,0x2
    1c64:	04812c23          	sw	s0,88(sp)
    1c68:	04912a23          	sw	s1,84(sp)
    1c6c:	05412423          	sw	s4,72(sp)
    1c70:	05512223          	sw	s5,68(sp)
    1c74:	00060813          	mv	a6,a2
    1c78:	05612023          	sw	s6,64(sp)
    1c7c:	03712e23          	sw	s7,60(sp)
    1c80:	00050413          	mv	s0,a0
    1c84:	00158613          	addi	a2,a1,1
    1c88:	02500493          	li	s1,37
    1c8c:	00a00a93          	li	s5,10
    1c90:	4e990913          	addi	s2,s2,1257 # 24e9 <_ctype_+0x1>
    1c94:	00100a13          	li	s4,1
    1c98:	49098993          	addi	s3,s3,1168 # 2490 <__fini_array_end+0x424>
    if (c == '%') {
    1c9c:	2a971c63          	bne	a4,s1,1f54 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1ca0:	0015c783          	lbu	a5,1(a1)
    1ca4:	00258b13          	addi	s6,a1,2
    1ca8:	01278733          	add	a4,a5,s2
    1cac:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1cb0:	00377713          	andi	a4,a4,3
    1cb4:	09470c63          	beq	a4,s4,1d4c <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1cb8:	02978063          	beq	a5,s1,1cd8 <neorv32_uart_vprintf+0xb8>
    1cbc:	f9d78713          	addi	a4,a5,-99
    1cc0:	01500693          	li	a3,21
    1cc4:	06e6e263          	bltu	a3,a4,1d28 <neorv32_uart_vprintf+0x108>
    1cc8:	00271713          	slli	a4,a4,0x2
    1ccc:	01370733          	add	a4,a4,s3
    1cd0:	00072703          	lw	a4,0(a4)
    1cd4:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd8:	00042783          	lw	a5,0(s0)
    1cdc:	00c79713          	slli	a4,a5,0xc
    1ce0:	fe075ce3          	bgez	a4,1cd8 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ce4:	02500793          	li	a5,37
    1ce8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1cec:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1cf0:	0005c703          	lbu	a4,0(a1)
    1cf4:	00158613          	addi	a2,a1,1
    1cf8:	fa0712e3          	bnez	a4,1c9c <neorv32_uart_vprintf+0x7c>
    1cfc:	05812403          	lw	s0,88(sp)
    1d00:	05412483          	lw	s1,84(sp)
    1d04:	05012903          	lw	s2,80(sp)
    1d08:	04c12983          	lw	s3,76(sp)
    1d0c:	04812a03          	lw	s4,72(sp)
    1d10:	04412a83          	lw	s5,68(sp)
    1d14:	04012b03          	lw	s6,64(sp)
    1d18:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1d1c:	05c12083          	lw	ra,92(sp)
    1d20:	06010113          	addi	sp,sp,96
    1d24:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d28:	00042703          	lw	a4,0(s0)
    1d2c:	00c71693          	slli	a3,a4,0xc
    1d30:	fe06dce3          	bgez	a3,1d28 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d34:	02500713          	li	a4,37
    1d38:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d3c:	00042703          	lw	a4,0(s0)
    1d40:	00c71693          	slli	a3,a4,0xc
    1d44:	fe06dce3          	bgez	a3,1d3c <neorv32_uart_vprintf+0x11c>
    1d48:	fa1ff06f          	j	1ce8 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1d4c:	02078793          	addi	a5,a5,32
    1d50:	0ff7f793          	zext.b	a5,a5
    1d54:	f65ff06f          	j	1cb8 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1d58:	00082583          	lw	a1,0(a6)
    1d5c:	01000613          	li	a2,16
    1d60:	00c10513          	addi	a0,sp,12
    1d64:	00480b93          	addi	s7,a6,4
    1d68:	b60ff0ef          	jal	10c8 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1d6c:	00c10513          	addi	a0,sp,12
    1d70:	270000ef          	jal	1fe0 <strlen>
          while (i--) { // add leading zeros
    1d74:	00700693          	li	a3,7
    1d78:	00800793          	li	a5,8
    1d7c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d80:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1d84:	fff00613          	li	a2,-1
    1d88:	00f50e63          	beq	a0,a5,1da4 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d8c:	00042783          	lw	a5,0(s0)
    1d90:	00c79713          	slli	a4,a5,0xc
    1d94:	fe075ce3          	bgez	a4,1d8c <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d98:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1d9c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1da0:	fec696e3          	bne	a3,a2,1d8c <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1da4:	00c14683          	lbu	a3,12(sp)
    1da8:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1dac:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db0:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1db4:	02068263          	beqz	a3,1dd8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1db8:	02b68663          	beq	a3,a1,1de4 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dbc:	00042783          	lw	a5,0(s0)
    1dc0:	00c79713          	slli	a4,a5,0xc
    1dc4:	fe075ce3          	bgez	a4,1dbc <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1dc8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dcc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1dd0:	fff64683          	lbu	a3,-1(a2)
    1dd4:	fe0692e3          	bnez	a3,1db8 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1dd8:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1ddc:	000b0593          	mv	a1,s6
    1de0:	f11ff06f          	j	1cf0 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1de4:	00042783          	lw	a5,0(s0)
    1de8:	00c79713          	slli	a4,a5,0xc
    1dec:	fe075ce3          	bgez	a4,1de4 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1df0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1df4:	fc9ff06f          	j	1dbc <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1df8:	00082583          	lw	a1,0(a6)
    1dfc:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    1e00:	1805c463          	bltz	a1,1f88 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1e04:	00a00613          	li	a2,10
    1e08:	00c10513          	addi	a0,sp,12
    1e0c:	abcff0ef          	jal	10c8 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1e10:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1e14:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1e18:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1e1c:	ec068ae3          	beqz	a3,1cf0 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1e20:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1e24:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e28:	00d00513          	li	a0,13
    if (c == '\n') {
    1e2c:	02b68263          	beq	a3,a1,1e50 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e30:	00042783          	lw	a5,0(s0)
    1e34:	00c79713          	slli	a4,a5,0xc
    1e38:	fe075ce3          	bgez	a4,1e30 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1e3c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e40:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1e44:	fff64683          	lbu	a3,-1(a2)
    1e48:	f80688e3          	beqz	a3,1dd8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1e4c:	feb692e3          	bne	a3,a1,1e30 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e50:	00042783          	lw	a5,0(s0)
    1e54:	00c79713          	slli	a4,a5,0xc
    1e58:	fe075ce3          	bgez	a4,1e50 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e5c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e60:	fd1ff06f          	j	1e30 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1e64:	00082683          	lw	a3,0(a6)
    1e68:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e6c:	00042783          	lw	a5,0(s0)
    1e70:	00c79713          	slli	a4,a5,0xc
    1e74:	fe075ce3          	bgez	a4,1e6c <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e78:	0ff6f793          	zext.b	a5,a3
    1e7c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e80:	000b0593          	mv	a1,s6
}
    1e84:	e6dff06f          	j	1cf0 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1e88:	00082583          	lw	a1,0(a6)
    1e8c:	00a00613          	li	a2,10
    1e90:	00c10513          	addi	a0,sp,12
    1e94:	00480b93          	addi	s7,a6,4
    1e98:	a30ff0ef          	jal	10c8 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1e9c:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1ea0:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1ea4:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1ea8:	e40684e3          	beqz	a3,1cf0 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1eac:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1eb0:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1eb4:	00d00513          	li	a0,13
    if (c == '\n') {
    1eb8:	02b68263          	beq	a3,a1,1edc <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ebc:	00042783          	lw	a5,0(s0)
    1ec0:	00c79713          	slli	a4,a5,0xc
    1ec4:	fe075ce3          	bgez	a4,1ebc <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    1ec8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ecc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ed0:	fff64683          	lbu	a3,-1(a2)
    1ed4:	f00682e3          	beqz	a3,1dd8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1ed8:	feb692e3          	bne	a3,a1,1ebc <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1edc:	00042783          	lw	a5,0(s0)
    1ee0:	00c79713          	slli	a4,a5,0xc
    1ee4:	fe075ce3          	bgez	a4,1edc <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ee8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1eec:	fd1ff06f          	j	1ebc <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1ef0:	00082503          	lw	a0,0(a6)
    1ef4:	00480893          	addi	a7,a6,4
    1ef8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1efc:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    1f00:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1f04:	00150513          	addi	a0,a0,1
    1f08:	de0684e3          	beqz	a3,1cf0 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1f0c:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f10:	00d00593          	li	a1,13
    if (c == '\n') {
    1f14:	02c68663          	beq	a3,a2,1f40 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f18:	00042783          	lw	a5,0(s0)
    1f1c:	00c79713          	slli	a4,a5,0xc
    1f20:	fe075ce3          	bgez	a4,1f18 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f24:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f28:	00054683          	lbu	a3,0(a0)
    1f2c:	00150513          	addi	a0,a0,1
    1f30:	fe0692e3          	bnez	a3,1f14 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1f34:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f38:	000b0593          	mv	a1,s6
    1f3c:	db5ff06f          	j	1cf0 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f40:	00042783          	lw	a5,0(s0)
    1f44:	00c79713          	slli	a4,a5,0xc
    1f48:	fe075ce3          	bgez	a4,1f40 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f4c:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f50:	fc9ff06f          	j	1f18 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    1f54:	01570e63          	beq	a4,s5,1f70 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f58:	00042783          	lw	a5,0(s0)
    1f5c:	00c79693          	slli	a3,a5,0xc
    1f60:	fe06dce3          	bgez	a3,1f58 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f64:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1f68:	00060593          	mv	a1,a2
}
    1f6c:	d85ff06f          	j	1cf0 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f70:	00042783          	lw	a5,0(s0)
    1f74:	00c79693          	slli	a3,a5,0xc
    1f78:	fe06dce3          	bgez	a3,1f70 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f7c:	00d00793          	li	a5,13
    1f80:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f84:	fd5ff06f          	j	1f58 <neorv32_uart_vprintf+0x338>
            n = -n;
    1f88:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f8c:	00042783          	lw	a5,0(s0)
    1f90:	00c79713          	slli	a4,a5,0xc
    1f94:	fe075ce3          	bgez	a4,1f8c <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f98:	02d00793          	li	a5,45
    1f9c:	00f42223          	sw	a5,4(s0)
}
    1fa0:	e65ff06f          	j	1e04 <neorv32_uart_vprintf+0x1e4>

00001fa4 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fa4:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1fa8:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fac:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1fb0:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fb4:	00112e23          	sw	ra,28(sp)
    1fb8:	02d12623          	sw	a3,44(sp)
    1fbc:	02e12823          	sw	a4,48(sp)
    1fc0:	02f12a23          	sw	a5,52(sp)
    1fc4:	03012c23          	sw	a6,56(sp)
    1fc8:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1fcc:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1fd0:	c51ff0ef          	jal	1c20 <neorv32_uart_vprintf>
  va_end(args);
}
    1fd4:	01c12083          	lw	ra,28(sp)
    1fd8:	04010113          	addi	sp,sp,64
    1fdc:	00008067          	ret

00001fe0 <strlen>:
    1fe0:	00357793          	andi	a5,a0,3
    1fe4:	00050713          	mv	a4,a0
    1fe8:	04079c63          	bnez	a5,2040 <strlen+0x60>
    1fec:	7f7f86b7          	lui	a3,0x7f7f8
    1ff0:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    1ff4:	fff00593          	li	a1,-1
    1ff8:	00072603          	lw	a2,0(a4)
    1ffc:	00470713          	addi	a4,a4,4
    2000:	00d677b3          	and	a5,a2,a3
    2004:	00d787b3          	add	a5,a5,a3
    2008:	00c7e7b3          	or	a5,a5,a2
    200c:	00d7e7b3          	or	a5,a5,a3
    2010:	feb784e3          	beq	a5,a1,1ff8 <strlen+0x18>
    2014:	ffc74683          	lbu	a3,-4(a4)
    2018:	40a707b3          	sub	a5,a4,a0
    201c:	04068463          	beqz	a3,2064 <strlen+0x84>
    2020:	ffd74683          	lbu	a3,-3(a4)
    2024:	02068c63          	beqz	a3,205c <strlen+0x7c>
    2028:	ffe74503          	lbu	a0,-2(a4)
    202c:	00a03533          	snez	a0,a0
    2030:	00f50533          	add	a0,a0,a5
    2034:	ffe50513          	addi	a0,a0,-2
    2038:	00008067          	ret
    203c:	fa0688e3          	beqz	a3,1fec <strlen+0xc>
    2040:	00074783          	lbu	a5,0(a4)
    2044:	00170713          	addi	a4,a4,1
    2048:	00377693          	andi	a3,a4,3
    204c:	fe0798e3          	bnez	a5,203c <strlen+0x5c>
    2050:	40a70733          	sub	a4,a4,a0
    2054:	fff70513          	addi	a0,a4,-1
    2058:	00008067          	ret
    205c:	ffd78513          	addi	a0,a5,-3
    2060:	00008067          	ret
    2064:	ffc78513          	addi	a0,a5,-4
    2068:	00008067          	ret
