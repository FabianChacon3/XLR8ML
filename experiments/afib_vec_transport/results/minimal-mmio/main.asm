
C:\Users\Fabia\AppData\Local\Temp\afib-vec-mmio-7efd7f0545\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0xbc>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	75038393          	addi	t2,t2,1872 # 2784 <__crt0_copy_data_src_begin>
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
     124:	0e440413          	addi	s0,s0,228 # 2204 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	0dc48493          	addi	s1,s1,220 # 2204 <__fini_array_end>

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
     148:	57060613          	addi	a2,a2,1392 # 6b4 <main>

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
     184:	08440413          	addi	s0,s0,132 # 2204 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	07c48493          	addi	s1,s1,124 # 2204 <__fini_array_end>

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

000001e4 <pool_2ch_mmio_min.constprop.0>:
}

static void pool_2ch_mmio_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                              uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    if (stride == 2U) {
     1e4:	00200793          	li	a5,2
        regs[REG_VEC_PCFG] = 1U;
     1e8:	f0000337          	lui	t1,0xf0000
    if (stride == 2U) {
     1ec:	08f68463          	beq	a3,a5,274 <pool_2ch_mmio_min.constprop.0+0x90>
        if (len_in & 1U) {
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
        }
    } else {
        regs[REG_VEC_PCFG] = 0U;
     1f0:	10032423          	sw	zero,264(t1) # f0000108 <__crt0_stack_top+0x6fff0108>
        regs[REG_VEC_PMAX] = in->words[0];
     1f4:	00052783          	lw	a5,0(a0)
        const uint32_t pairs_w = len_in >> 1;
     1f8:	00165e13          	srli	t3,a2,0x1
        regs[REG_VEC_PMAX] = in->words[0];
     1fc:	10f32623          	sw	a5,268(t1)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     200:	040e0063          	beqz	t3,240 <pool_2ch_mmio_min.constprop.0+0x5c>
            regs[REG_VEC_PMAX] = in->words[k];
            out->words[k - 1U] = regs[reg_out];
     204:	00271713          	slli	a4,a4,0x2
     208:	00e30333          	add	t1,t1,a4
     20c:	00450693          	addi	a3,a0,4
     210:	00058713          	mv	a4,a1
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     214:	00100793          	li	a5,1
            regs[REG_VEC_PMAX] = in->words[k];
     218:	f0000eb7          	lui	t4,0xf0000
     21c:	0006a883          	lw	a7,0(a3)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     220:	00470713          	addi	a4,a4,4
     224:	00078813          	mv	a6,a5
            regs[REG_VEC_PMAX] = in->words[k];
     228:	111ea623          	sw	a7,268(t4) # f000010c <__crt0_stack_top+0x6fff010c>
            out->words[k - 1U] = regs[reg_out];
     22c:	00032883          	lw	a7,0(t1)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     230:	00468693          	addi	a3,a3,4
     234:	00178793          	addi	a5,a5,1
            out->words[k - 1U] = regs[reg_out];
     238:	ff172e23          	sw	a7,-4(a4)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     23c:	ff0e10e3          	bne	t3,a6,21c <pool_2ch_mmio_min.constprop.0+0x38>
        }
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     240:	fff60793          	addi	a5,a2,-1
     244:	00179793          	slli	a5,a5,0x1
     248:	00f50733          	add	a4,a0,a5
     24c:	00070703          	lb	a4,0(a4)
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     250:	00161613          	slli	a2,a2,0x1
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     254:	00f587b3          	add	a5,a1,a5
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     258:	fff60613          	addi	a2,a2,-1
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     25c:	00e78023          	sb	a4,0(a5)
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     260:	00c50533          	add	a0,a0,a2
     264:	00050783          	lb	a5,0(a0)
     268:	00c585b3          	add	a1,a1,a2
     26c:	00f58023          	sb	a5,0(a1)
    }
}
     270:	00008067          	ret
        regs[REG_VEC_PCFG] = 1U;
     274:	00100793          	li	a5,1
     278:	10f32423          	sw	a5,264(t1)
        const uint32_t full_words = (len_in >> 2);
     27c:	00265893          	srli	a7,a2,0x2
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     280:	04088263          	beqz	a7,2c4 <pool_2ch_mmio_min.constprop.0+0xe0>
            out->words[ow] = regs[reg_out];
     284:	00271713          	slli	a4,a4,0x2
     288:	00289893          	slli	a7,a7,0x2
     28c:	00e30333          	add	t1,t1,a4
     290:	00058793          	mv	a5,a1
     294:	00050713          	mv	a4,a0
     298:	00b888b3          	add	a7,a7,a1
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     29c:	f00006b7          	lui	a3,0xf0000
     2a0:	00072803          	lw	a6,0(a4)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     2a4:	00870713          	addi	a4,a4,8
     2a8:	00478793          	addi	a5,a5,4
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     2ac:	1106a623          	sw	a6,268(a3) # f000010c <__crt0_stack_top+0x6fff010c>
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
     2b0:	ffc72803          	lw	a6,-4(a4)
     2b4:	1106a623          	sw	a6,268(a3)
            out->words[ow] = regs[reg_out];
     2b8:	00032803          	lw	a6,0(t1)
     2bc:	ff07ae23          	sw	a6,-4(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     2c0:	ff1790e3          	bne	a5,a7,2a0 <pool_2ch_mmio_min.constprop.0+0xbc>
        if (len_in & 1U) {
     2c4:	00167793          	andi	a5,a2,1
     2c8:	fa0784e3          	beqz	a5,270 <pool_2ch_mmio_min.constprop.0+0x8c>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     2cc:	fff60713          	addi	a4,a2,-1
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2d0:	00160793          	addi	a5,a2,1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     2d4:	00171713          	slli	a4,a4,0x1
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2d8:	0017d793          	srli	a5,a5,0x1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     2dc:	00e50733          	add	a4,a0,a4
     2e0:	00070683          	lb	a3,0(a4)
     2e4:	fff78713          	addi	a4,a5,-1
     2e8:	00171713          	slli	a4,a4,0x1
     2ec:	00e58733          	add	a4,a1,a4
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     2f0:	00161613          	slli	a2,a2,0x1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     2f4:	00d70023          	sb	a3,0(a4)
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     2f8:	00c50633          	add	a2,a0,a2
     2fc:	fff60703          	lb	a4,-1(a2)
     300:	00179793          	slli	a5,a5,0x1
     304:	00f587b3          	add	a5,a1,a5
     308:	fee78fa3          	sb	a4,-1(a5)
     30c:	00008067          	ret

00000310 <preact_relu_mmio_min.constprop.0>:
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     310:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
     314:	0006a783          	lw	a5,0(a3)
     318:	f0000e37          	lui	t3,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     31c:	80000737          	lui	a4,0x80000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     320:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     324:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
     328:	00072783          	lw	a5,0(a4)
     32c:	f00008b7          	lui	a7,0xf0000
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     330:	f0000837          	lui	a6,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     334:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     338:	800007b7          	lui	a5,0x80000
     33c:	00078793          	mv	a5,a5
     340:	0007a303          	lw	t1,0(a5) # 80000000 <q_shift>
    const uint32_t total_bytes = len * ch;
     344:	00161613          	slli	a2,a2,0x1
    const uint32_t rem = total_bytes & 3U;
     348:	00367e13          	andi	t3,a2,3
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     34c:	40600333          	neg	t1,t1
     350:	48682023          	sw	t1,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     354:	0046a303          	lw	t1,4(a3)
     358:	f0000837          	lui	a6,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     35c:	f00006b7          	lui	a3,0xf0000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     360:	40682223          	sw	t1,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     364:	00472303          	lw	t1,4(a4)
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     368:	f0000737          	lui	a4,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     36c:	4466a223          	sw	t1,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     370:	0047a783          	lw	a5,4(a5)
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     374:	f0000337          	lui	t1,0xf0000
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     378:	40f007b3          	neg	a5,a5
     37c:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     380:	007f07b7          	lui	a5,0x7f0
     384:	4cf32023          	sw	a5,1216(t1) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    const uint32_t full_words = total_bytes >> 2;
     388:	00265793          	srli	a5,a2,0x2
    for (uint32_t w = 0; w < full_words; ++w) {
     38c:	06078463          	beqz	a5,3f4 <preact_relu_mmio_min.constprop.0+0xe4>
     390:	00279313          	slli	t1,a5,0x2
     394:	00058713          	mv	a4,a1
     398:	00050793          	mv	a5,a0
     39c:	006508b3          	add	a7,a0,t1
        regs[REG_VEC_PREACT] = in->words[w];
     3a0:	0007a803          	lw	a6,0(a5) # 7f0000 <__neorv32_ram_size+0x7e0000>
    for (uint32_t w = 0; w < full_words; ++w) {
     3a4:	00470713          	addi	a4,a4,4
     3a8:	00478793          	addi	a5,a5,4
        regs[REG_VEC_PREACT] = in->words[w];
     3ac:	1106aa23          	sw	a6,276(a3)
        out->words[w] = regs[REG_VEC_PREACT];
     3b0:	1146a803          	lw	a6,276(a3)
     3b4:	ff072e23          	sw	a6,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     3b8:	fef894e3          	bne	a7,a5,3a0 <preact_relu_mmio_min.constprop.0+0x90>
    if (rem) {
     3bc:	020e0a63          	beqz	t3,3f0 <preact_relu_mmio_min.constprop.0+0xe0>
        regs[REG_VEC_PREACT] = in->words[full_words];
     3c0:	00650533          	add	a0,a0,t1
     3c4:	00052703          	lw	a4,0(a0)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     3c8:	ffc67793          	andi	a5,a2,-4
     3cc:	00f587b3          	add	a5,a1,a5
        regs[REG_VEC_PREACT] = in->words[full_words];
     3d0:	10e6aa23          	sw	a4,276(a3)
        const uint32_t v = regs[REG_VEC_PREACT];
     3d4:	1146a703          	lw	a4,276(a3)
        for (uint32_t b = 0; b < rem; ++b)
     3d8:	00267613          	andi	a2,a2,2
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     3dc:	00e78023          	sb	a4,0(a5)
        for (uint32_t b = 0; b < rem; ++b)
     3e0:	00060863          	beqz	a2,3f0 <preact_relu_mmio_min.constprop.0+0xe0>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     3e4:	00875713          	srli	a4,a4,0x8
     3e8:	00e780a3          	sb	a4,1(a5)
}
     3ec:	00008067          	ret
     3f0:	00008067          	ret
    if (rem) {
     3f4:	fe0e0ee3          	beqz	t3,3f0 <preact_relu_mmio_min.constprop.0+0xe0>
        regs[REG_VEC_PREACT] = in->words[full_words];
     3f8:	00052703          	lw	a4,0(a0)
     3fc:	00058793          	mv	a5,a1
     400:	10e32a23          	sw	a4,276(t1)
        const uint32_t v = regs[REG_VEC_PREACT];
     404:	11432703          	lw	a4,276(t1)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     408:	00e58023          	sb	a4,0(a1)
        for (uint32_t b = 0; b < rem; ++b)
     40c:	fd9ff06f          	j	3e4 <preact_relu_mmio_min.constprop.0+0xd4>

00000410 <conv1d_hw_min.constprop.0>:
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     410:	ffe68793          	addi	a5,a3,-2
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     414:	fe010113          	addi	sp,sp,-32
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     418:	0017b793          	seqz	a5,a5
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     41c:	00812c23          	sw	s0,24(sp)
     420:	01212823          	sw	s2,16(sp)
     424:	00060413          	mv	s0,a2
     428:	00068913          	mv	s2,a3
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     42c:	00c61613          	slli	a2,a2,0xc
     430:	00679793          	slli	a5,a5,0x6
     434:	000016b7          	lui	a3,0x1
     438:	00c7e7b3          	or	a5,a5,a2
     43c:	f0968693          	addi	a3,a3,-247 # f09 <main+0x855>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     440:	00912a23          	sw	s1,20(sp)
     444:	01312623          	sw	s3,12(sp)
     448:	01412423          	sw	s4,8(sp)
     44c:	01512223          	sw	s5,4(sp)
     450:	01612023          	sw	s6,0(sp)
     454:	00112e23          	sw	ra,28(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     458:	f0000a37          	lui	s4,0xf0000
     45c:	00d7e7b3          	or	a5,a5,a3
     460:	00fa2623          	sw	a5,12(s4) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     464:	81818613          	addi	a2,gp,-2024 # 80000018 <q_bias>
     468:	00062783          	lw	a5,0(a2)
     46c:	f0000e37          	lui	t3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     470:	800006b7          	lui	a3,0x80000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     474:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     478:	00c68693          	addi	a3,a3,12 # 8000000c <q_mult>
     47c:	0006a783          	lw	a5,0(a3)
     480:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     484:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     488:	44f32023          	sw	a5,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     48c:	800007b7          	lui	a5,0x80000
     490:	00078793          	mv	a5,a5
     494:	0007a883          	lw	a7,0(a5) # 80000000 <q_shift>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     498:	00010eb7          	lui	t4,0x10
     49c:	f00e8e93          	addi	t4,t4,-256 # ff00 <__crt0_copy_data_src_begin+0xd77c>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4a0:	411008b3          	neg	a7,a7
     4a4:	49182023          	sw	a7,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4a8:	00462603          	lw	a2,4(a2)
     4ac:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4b0:	f0000837          	lui	a6,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4b4:	40c8a223          	sw	a2,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4b8:	0046a683          	lw	a3,4(a3)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     4bc:	fff90993          	addi	s3,s2,-1
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     4c0:	00058a93          	mv	s5,a1
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4c4:	44d82223          	sw	a3,1092(a6) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4c8:	0047a603          	lw	a2,4(a5)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4cc:	00871793          	slli	a5,a4,0x8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4d0:	f00006b7          	lui	a3,0xf0000
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4d4:	01d7f7b3          	and	a5,a5,t4
     4d8:	007f0737          	lui	a4,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4dc:	40c00633          	neg	a2,a2
     4e0:	48c6a223          	sw	a2,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4e4:	00e7e7b3          	or	a5,a5,a4
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     4e8:	800005b7          	lui	a1,0x80000
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     4ec:	00050b13          	mv	s6,a0
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     4f0:	008989b3          	add	s3,s3,s0
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4f4:	4cfa2023          	sw	a5,1216(s4)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     4f8:	01000613          	li	a2,16
     4fc:	02458593          	addi	a1,a1,36 # 80000024 <w_buf>
     500:	f0001537          	lui	a0,0xf0001
     504:	cbdff0ef          	jal	1c0 <copy_words_min>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     508:	0329d4b3          	divu	s1,s3,s2
    __asm__ volatile ("fence" ::: "memory");
     50c:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     510:	016a2823          	sw	s6,16(s4)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     514:	00591613          	slli	a2,s2,0x5
     518:	41260833          	sub	a6,a2,s2
     51c:	80000e37          	lui	t3,0x80000
     520:	015a2a23          	sw	s5,20(s4)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     524:	00980813          	addi	a6,a6,9
     528:	00000893          	li	a7,0
     52c:	00000513          	li	a0,0
     530:	ffee0e13          	addi	t3,t3,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
     534:	02000313          	li	t1,32
     538:	f00005b7          	lui	a1,0xf0000
     53c:	0929e463          	bltu	s3,s2,5c4 <conv1d_hw_min.constprop.0+0x1b4>
        if (need_end > len_in) need_end = len_in;
     540:	00040793          	mv	a5,s0
     544:	00887463          	bgeu	a6,s0,54c <conv1d_hw_min.constprop.0+0x13c>
     548:	00080793          	mv	a5,a6
        if (pushed_steps < need_end) {
     54c:	00000693          	li	a3,0
     550:	02f8f263          	bgeu	a7,a5,574 <conv1d_hw_min.constprop.0+0x164>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     554:	00179793          	slli	a5,a5,0x1
     558:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     55c:	0018d893          	srli	a7,a7,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     560:	0027d693          	srli	a3,a5,0x2
            input_words = need_words - start_word;
     564:	411686b3          	sub	a3,a3,a7
            pushed_steps = (need_words << 2) / c_in;
     568:	0017d793          	srli	a5,a5,0x1
     56c:	01c7f8b3          	and	a7,a5,t3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     570:	01469693          	slli	a3,a3,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     574:	40a487b3          	sub	a5,s1,a0
     578:	00f37463          	bgeu	t1,a5,580 <conv1d_hw_min.constprop.0+0x170>
     57c:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     580:	00851713          	slli	a4,a0,0x8
     584:	00d76733          	or	a4,a4,a3
     588:	01a79793          	slli	a5,a5,0x1a
     58c:	00e7e7b3          	or	a5,a5,a4
     590:	0077e793          	ori	a5,a5,7
     594:	00001737          	lui	a4,0x1
     598:	00f5a023          	sw	a5,0(a1) # f0000000 <__crt0_stack_top+0x6fff0000>
     59c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x14c>
     5a0:	0080006f          	j	5a8 <conv1d_hw_min.constprop.0+0x198>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     5a4:	04070863          	beqz	a4,5f4 <conv1d_hw_min.constprop.0+0x1e4>
            status = regs[REG_STATUS];
     5a8:	0045a783          	lw	a5,4(a1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     5ac:	fff70713          	addi	a4,a4,-1
     5b0:	0017f793          	andi	a5,a5,1
     5b4:	fe0788e3          	beqz	a5,5a4 <conv1d_hw_min.constprop.0+0x194>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     5b8:	02050513          	addi	a0,a0,32 # f0001020 <__crt0_stack_top+0x6fff1020>
     5bc:	00c80833          	add	a6,a6,a2
     5c0:	f89560e3          	bltu	a0,s1,540 <conv1d_hw_min.constprop.0+0x130>
    __asm__ volatile ("fence" ::: "memory");
     5c4:	0ff0000f          	fence
    return 0;
     5c8:	00000513          	li	a0,0
}
     5cc:	01c12083          	lw	ra,28(sp)
     5d0:	01812403          	lw	s0,24(sp)
     5d4:	01412483          	lw	s1,20(sp)
     5d8:	01012903          	lw	s2,16(sp)
     5dc:	00c12983          	lw	s3,12(sp)
     5e0:	00812a03          	lw	s4,8(sp)
     5e4:	00412a83          	lw	s5,4(sp)
     5e8:	00012b03          	lw	s6,0(sp)
     5ec:	02010113          	addi	sp,sp,32
     5f0:	00008067          	ret
        if ((status & 1U) == 0U) return 1;
     5f4:	00100513          	li	a0,1
     5f8:	fd5ff06f          	j	5cc <conv1d_hw_min.constprop.0+0x1bc>

000005fc <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5fc:	00052703          	lw	a4,0(a0)
     600:	001967b7          	lui	a5,0x196
     604:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     608:	02f70733          	mul	a4,a4,a5
     60c:	3c6ef6b7          	lui	a3,0x3c6ef
     610:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     614:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     618:	400008b7          	lui	a7,0x40000
     61c:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     620:	80000837          	lui	a6,0x80000
     624:	00c80813          	addi	a6,a6,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     628:	800005b7          	lui	a1,0x80000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     62c:	00d70733          	add	a4,a4,a3
     630:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     634:	01475713          	srli	a4,a4,0x14
     638:	80070713          	addi	a4,a4,-2048
     63c:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     640:	00058593          	mv	a1,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     644:	00d60633          	add	a2,a2,a3
     648:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     64c:	00667633          	and	a2,a2,t1
     650:	01166633          	or	a2,a2,a7
     654:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     658:	00d70733          	add	a4,a4,a3
     65c:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     660:	01875713          	srli	a4,a4,0x18
     664:	00777713          	andi	a4,a4,7
     668:	00570713          	addi	a4,a4,5
     66c:	00e5a023          	sw	a4,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     670:	00d60633          	add	a2,a2,a3
     674:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     678:	01465613          	srli	a2,a2,0x14
     67c:	80060613          	addi	a2,a2,-2048
     680:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     684:	00d70733          	add	a4,a4,a3
     688:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     68c:	00677733          	and	a4,a4,t1
     690:	01176733          	or	a4,a4,a7
     694:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     698:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     69c:	0187d713          	srli	a4,a5,0x18
     6a0:	00777713          	andi	a4,a4,7
     6a4:	00570713          	addi	a4,a4,5
     6a8:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     6ac:	00f52023          	sw	a5,0(a0)
}
     6b0:	00008067          	ret

000006b4 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     6b4:	f9010113          	addi	sp,sp,-112
     6b8:	06112623          	sw	ra,108(sp)
     6bc:	06812423          	sw	s0,104(sp)
     6c0:	06912223          	sw	s1,100(sp)
     6c4:	05312e23          	sw	s3,92(sp)
     6c8:	05512a23          	sw	s5,84(sp)
     6cc:	05612823          	sw	s6,80(sp)
     6d0:	05712623          	sw	s7,76(sp)
     6d4:	05812423          	sw	s8,72(sp)
     6d8:	05912223          	sw	s9,68(sp)
     6dc:	05a12023          	sw	s10,64(sp)
     6e0:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     6e4:	530010ef          	jal	1c14 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     6e8:	000055b7          	lui	a1,0x5
     6ec:	00000613          	li	a2,0
     6f0:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x237c>
     6f4:	fff50537          	lui	a0,0xfff50
     6f8:	5d0010ef          	jal	1cc8 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     6fc:	00100793          	li	a5,1
     700:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     704:	80003ab7          	lui	s5,0x80003
     708:	00001637          	lui	a2,0x1
     70c:	c34a8d93          	addi	s11,s5,-972 # 80002c34 <buf0>
     710:	80160613          	addi	a2,a2,-2047 # 801 <main+0x14d>
     714:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     718:	00196537          	lui	a0,0x196
     71c:	3c6ef5b7          	lui	a1,0x3c6ef
     720:	00cd8633          	add	a2,s11,a2
     724:	c34a8713          	addi	a4,s5,-972
     728:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     72c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     730:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     734:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     738:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     73c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     740:	0187d693          	srli	a3,a5,0x18
     744:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     748:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     74c:	fee614e3          	bne	a2,a4,734 <main+0x80>
     750:	02f12623          	sw	a5,44(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     754:	b00027f3          	csrr	a5,mcycle
     758:	80000737          	lui	a4,0x80000
     75c:	00f12c23          	sw	a5,24(sp)
    for (uint32_t i = 0; i < count; ++i)
     760:	02c12783          	lw	a5,44(sp)
     764:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     768:	001965b7          	lui	a1,0x196
     76c:	3c6ef637          	lui	a2,0x3c6ef
     770:	02068513          	addi	a0,a3,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     774:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     778:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     77c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     780:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     784:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     788:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     78c:	0187d693          	srli	a3,a5,0x18
     790:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     794:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     798:	fee514e3          	bne	a0,a4,780 <main+0xcc>
    int8_t logits[3];

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    fill_i8(w_buf.bytes, KERNEL * 1U * 2U, &rng);
    fill_qparams(2U, &rng);
     79c:	02c10513          	addi	a0,sp,44
     7a0:	02f12623          	sw	a5,44(sp)
     7a4:	e59ff0ef          	jal	5fc <fill_qparams.constprop.0>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     7a8:	008027b7          	lui	a5,0x802
     7ac:	f0000437          	lui	s0,0xf0000
     7b0:	f0878793          	addi	a5,a5,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
     7b4:	00f42623          	sw	a5,12(s0) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     7b8:	81818c13          	addi	s8,gp,-2024 # 80000018 <q_bias>
     7bc:	000c2783          	lw	a5,0(s8)
     7c0:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     7c4:	80000bb7          	lui	s7,0x80000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     7c8:	40f82023          	sw	a5,1024(a6) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     7cc:	00cb8b93          	addi	s7,s7,12 # 8000000c <q_mult>
     7d0:	000ba783          	lw	a5,0(s7)
     7d4:	f00006b7          	lui	a3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     7d8:	80000b37          	lui	s6,0x80000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     7dc:	44f6a023          	sw	a5,1088(a3) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     7e0:	000b0b13          	mv	s6,s6
     7e4:	000b2703          	lw	a4,0(s6) # 80000000 <q_shift>
     7e8:	f00007b7          	lui	a5,0xf0000
     7ec:	f00005b7          	lui	a1,0xf0000
     7f0:	40e00733          	neg	a4,a4
     7f4:	48e7a023          	sw	a4,1152(a5) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     7f8:	004c2603          	lw	a2,4(s8)
     7fc:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     800:	f00007b7          	lui	a5,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     804:	40c72223          	sw	a2,1028(a4) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     808:	004ba603          	lw	a2,4(s7)
     80c:	44c7a223          	sw	a2,1092(a5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     810:	004b2503          	lw	a0,4(s6)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     814:	800007b7          	lui	a5,0x80000
     818:	00800613          	li	a2,8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     81c:	40a00533          	neg	a0,a0
     820:	48a5a223          	sw	a0,1156(a1) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     824:	007f05b7          	lui	a1,0x7f0
     828:	4cb42023          	sw	a1,1216(s0)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     82c:	f0001537          	lui	a0,0xf0001
     830:	02478593          	addi	a1,a5,36 # 80000024 <w_buf>
     834:	98dff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     838:	0ff0000f          	fence
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     83c:	80002cb7          	lui	s9,0x80002
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     840:	01b42823          	sw	s11,16(s0)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     844:	c30c8493          	addi	s1,s9,-976 # 80001c30 <buf1>
        if (need_end > len_in) need_end = len_in;
     848:	00001537          	lui	a0,0x1
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     84c:	000018b7          	lui	a7,0x1
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     850:	c30c8d13          	addi	s10,s9,-976
     854:	00942a23          	sw	s1,20(s0)
    uint32_t pushed_steps = 0;
     858:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     85c:	00000613          	li	a2,0
        if (need_end > len_in) need_end = len_in;
     860:	80150513          	addi	a0,a0,-2047 # 801 <main+0x14d>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     864:	02000313          	li	t1,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     868:	f00006b7          	lui	a3,0xf0000
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     86c:	82088893          	addi	a7,a7,-2016 # 820 <main+0x16c>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     870:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     874:	00f57463          	bgeu	a0,a5,87c <main+0x1c8>
     878:	00050793          	mv	a5,a0
        if (pushed_steps < need_end) {
     87c:	00000813          	li	a6,0
     880:	00f5fe63          	bgeu	a1,a5,89c <main+0x1e8>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     884:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     888:	0025d593          	srli	a1,a1,0x2
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     88c:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
     890:	40b80833          	sub	a6,a6,a1
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     894:	01481813          	slli	a6,a6,0x14
            pushed_steps = (need_words << 2) / c_in;
     898:	ffc7f593          	andi	a1,a5,-4
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     89c:	40c507b3          	sub	a5,a0,a2
     8a0:	00f37463          	bgeu	t1,a5,8a8 <main+0x1f4>
     8a4:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     8a8:	00861713          	slli	a4,a2,0x8
     8ac:	01076733          	or	a4,a4,a6
     8b0:	01a79793          	slli	a5,a5,0x1a
     8b4:	00e7e7b3          	or	a5,a5,a4
     8b8:	0077e793          	ori	a5,a5,7
     8bc:	00001737          	lui	a4,0x1
     8c0:	00f6a023          	sw	a5,0(a3) # f0000000 <__crt0_stack_top+0x6fff0000>
     8c4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x14c>
     8c8:	0080006f          	j	8d0 <main+0x21c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8cc:	74070663          	beqz	a4,1018 <main+0x964>
            status = regs[REG_STATUS];
     8d0:	0046a783          	lw	a5,4(a3)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8d4:	fff70713          	addi	a4,a4,-1
     8d8:	0017f793          	andi	a5,a5,1
     8dc:	fe0788e3          	beqz	a5,8cc <main+0x218>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     8e0:	02060613          	addi	a2,a2,32
     8e4:	f91616e3          	bne	a2,a7,870 <main+0x1bc>
     8e8:	07212023          	sw	s2,96(sp)
     8ec:	05412c23          	sw	s4,88(sp)
    __asm__ volatile ("fence" ::: "memory");
     8f0:	0ff0000f          	fence
        regs[REG_VEC_PCFG] = 1U;
     8f4:	00100793          	li	a5,1
     8f8:	10f6a423          	sw	a5,264(a3)
            out->words[ow] = regs[reg_out];
     8fc:	f00005b7          	lui	a1,0xf0000
        regs[REG_VEC_PCFG] = 1U;
     900:	800017b7          	lui	a5,0x80001
     904:	00001537          	lui	a0,0x1
     908:	c2c78713          	addi	a4,a5,-980 # 80000c2c <buf_skip>
     90c:	00a48533          	add	a0,s1,a0
     910:	00048793          	mv	a5,s1
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     914:	f00006b7          	lui	a3,0xf0000
            out->words[ow] = regs[reg_out];
     918:	10c58593          	addi	a1,a1,268 # f000010c <__crt0_stack_top+0x6fff010c>
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     91c:	0007a603          	lw	a2,0(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     920:	00878793          	addi	a5,a5,8
     924:	00470713          	addi	a4,a4,4
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     928:	10c6a623          	sw	a2,268(a3) # f000010c <__crt0_stack_top+0x6fff010c>
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
     92c:	ffc7a603          	lw	a2,-4(a5)
     930:	10c6a623          	sw	a2,268(a3)
            out->words[ow] = regs[reg_out];
     934:	0005a603          	lw	a2,0(a1)
     938:	fec72e23          	sw	a2,-4(a4)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     93c:	fef510e3          	bne	a0,a5,91c <main+0x268>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     940:	00001437          	lui	s0,0x1
     944:	00848933          	add	s2,s1,s0
     948:	00095703          	lhu	a4,0(s2)
     94c:	800016b7          	lui	a3,0x80001
     950:	c2c68693          	addi	a3,a3,-980 # 80000c2c <buf_skip>
     954:	00868433          	add	s0,a3,s0
     958:	80e41023          	sh	a4,-2048(s0) # 800 <main+0x14c>
    for (uint32_t i = 0; i < count; ++i)
     95c:	02c12783          	lw	a5,44(sp)
     960:	80000737          	lui	a4,0x80000
     964:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     968:	001965b7          	lui	a1,0x196
     96c:	3c6ef637          	lui	a2,0x3c6ef
     970:	04068a13          	addi	s4,a3,64
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     974:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     978:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     97c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     980:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     984:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     988:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     98c:	0187d693          	srli	a3,a5,0x18
     990:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     994:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     998:	feea14e3          	bne	s4,a4,980 <main+0x2cc>
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     99c:	02c10513          	addi	a0,sp,44
     9a0:	02f12623          	sw	a5,44(sp)
     9a4:	c59ff0ef          	jal	5fc <fill_qparams.constprop.0>
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     9a8:	00001637          	lui	a2,0x1
     9ac:	00000713          	li	a4,0
     9b0:	00100693          	li	a3,1
     9b4:	80160613          	addi	a2,a2,-2047 # 801 <main+0x14d>
     9b8:	c34a8593          	addi	a1,s5,-972
     9bc:	c30c8513          	addi	a0,s9,-976
     9c0:	a51ff0ef          	jal	410 <conv1d_hw_min.constprop.0>
     9c4:	60051863          	bnez	a0,fd4 <main+0x920>
     9c8:	02c12783          	lw	a5,44(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9cc:	001965b7          	lui	a1,0x196
     9d0:	3c6ef637          	lui	a2,0x3c6ef
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     9d4:	80000737          	lui	a4,0x80000
     9d8:	02470713          	addi	a4,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9dc:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     9e0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     9e4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     9e8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9ec:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     9f0:	0187d693          	srli	a3,a5,0x18
     9f4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     9f8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     9fc:	feea14e3          	bne	s4,a4,9e4 <main+0x330>
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     a00:	02c10513          	addi	a0,sp,44
     a04:	02f12623          	sw	a5,44(sp)
     a08:	bf5ff0ef          	jal	5fc <fill_qparams.constprop.0>
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     a0c:	00001637          	lui	a2,0x1
     a10:	f8000713          	li	a4,-128
     a14:	00200693          	li	a3,2
     a18:	80160613          	addi	a2,a2,-2047 # 801 <main+0x14d>
     a1c:	c30c8593          	addi	a1,s9,-976
     a20:	c34a8513          	addi	a0,s5,-972
     a24:	9edff0ef          	jal	410 <conv1d_hw_min.constprop.0>
     a28:	00050993          	mv	s3,a0
     a2c:	5a051463          	bnez	a0,fd4 <main+0x920>
     a30:	000017b7          	lui	a5,0x1
     a34:	80078793          	addi	a5,a5,-2048 # 800 <main+0x14c>
     a38:	00f48833          	add	a6,s1,a5
     a3c:	800017b7          	lui	a5,0x80001
     a40:	c2c78713          	addi	a4,a5,-980 # 80000c2c <buf_skip>
        regs[REG_VEC_A] = a->words[w];
     a44:	f00007b7          	lui	a5,0xf0000
     a48:	000d2683          	lw	a3,0(s10)
    for (uint32_t w = 0; w < full_words; ++w) {
     a4c:	00470713          	addi	a4,a4,4
     a50:	004d8d93          	addi	s11,s11,4
        regs[REG_VEC_A] = a->words[w];
     a54:	10d7a023          	sw	a3,256(a5) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
     a58:	ffc72683          	lw	a3,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     a5c:	004d0d13          	addi	s10,s10,4
        regs[REG_VEC_B] = b->words[w];
     a60:	10d7a223          	sw	a3,260(a5)
        out->words[w] = regs[REG_VEC_B];
     a64:	1047a683          	lw	a3,260(a5)
     a68:	feddae23          	sw	a3,-4(s11)
    for (uint32_t w = 0; w < full_words; ++w) {
     a6c:	fda81ee3          	bne	a6,s10,a48 <main+0x394>
        regs[REG_VEC_A] = a->words[full_words];
     a70:	80092683          	lw	a3,-2048(s2)
        regs[REG_VEC_B] = b->words[full_words];
     a74:	80042703          	lw	a4,-2048(s0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a78:	00196937          	lui	s2,0x196
        regs[REG_VEC_A] = a->words[full_words];
     a7c:	10d7a023          	sw	a3,256(a5)
        regs[REG_VEC_B] = b->words[full_words];
     a80:	10e7a223          	sw	a4,260(a5)
        const uint32_t v = regs[REG_VEC_B];
     a84:	1047a703          	lw	a4,260(a5)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     a88:	800036b7          	lui	a3,0x80003
     a8c:	c3468693          	addi	a3,a3,-972 # 80002c34 <buf0>
     a90:	000017b7          	lui	a5,0x1
     a94:	00f687b3          	add	a5,a3,a5
     a98:	80e79023          	sh	a4,-2048(a5) # 800 <main+0x14c>
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     a9c:	00200793          	li	a5,2
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     aa0:	000016b7          	lui	a3,0x1
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     aa4:	00f12423          	sw	a5,8(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     aa8:	f0968793          	addi	a5,a3,-247 # f09 <main+0x855>
     aac:	00812683          	lw	a3,8(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ab0:	3c6ef4b7          	lui	s1,0x3c6ef
            pushed_steps = (need_words << 2) / c_in;
     ab4:	80000db7          	lui	s11,0x80000
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ab8:	40000d37          	lui	s10,0x40000
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     abc:	c30c8c93          	addi	s9,s9,-976
     ac0:	c34a8a93          	addi	s5,s5,-972
     ac4:	40100413          	li	s0,1025
     ac8:	00012823          	sw	zero,16(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     acc:	60d90913          	addi	s2,s2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     ad0:	35f48493          	addi	s1,s1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ad4:	00f12a23          	sw	a5,20(sp)
            pushed_steps = (need_words << 2) / c_in;
     ad8:	ffed8d93          	addi	s11,s11,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
     adc:	01312e23          	sw	s3,28(sp)
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
     ae0:	800017b7          	lui	a5,0x80001
     ae4:	c2c78593          	addi	a1,a5,-980 # 80000c2c <buf_skip>
     ae8:	04300713          	li	a4,67
     aec:	00040613          	mv	a2,s0
     af0:	000a8513          	mv	a0,s5
     af4:	ef0ff0ef          	jal	1e4 <pool_2ch_mmio_min.constprop.0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     af8:	02c12783          	lw	a5,44(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     afc:	400006b7          	lui	a3,0x40000
     b00:	fff68813          	addi	a6,a3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b04:	032787b3          	mul	a5,a5,s2
#endif
        fill_qparams(2U, &rng);
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
     b08:	00040613          	mv	a2,s0
     b0c:	000c8593          	mv	a1,s9
     b10:	000a8513          	mv	a0,s5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b14:	009787b3          	add	a5,a5,s1
     b18:	03278733          	mul	a4,a5,s2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b1c:	0147d793          	srli	a5,a5,0x14
     b20:	80078793          	addi	a5,a5,-2048
     b24:	00fc2023          	sw	a5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b28:	00970733          	add	a4,a4,s1
     b2c:	032707b3          	mul	a5,a4,s2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b30:	01077733          	and	a4,a4,a6
     b34:	01a76733          	or	a4,a4,s10
     b38:	00eba023          	sw	a4,0(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b3c:	009787b3          	add	a5,a5,s1
     b40:	03278733          	mul	a4,a5,s2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b44:	0187d793          	srli	a5,a5,0x18
     b48:	0077f793          	andi	a5,a5,7
     b4c:	00578793          	addi	a5,a5,5
     b50:	00fb2023          	sw	a5,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b54:	00970733          	add	a4,a4,s1
     b58:	032707b3          	mul	a5,a4,s2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b5c:	01475713          	srli	a4,a4,0x14
     b60:	80070713          	addi	a4,a4,-2048
     b64:	00ec2223          	sw	a4,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b68:	009787b3          	add	a5,a5,s1
     b6c:	032789b3          	mul	s3,a5,s2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b70:	0107f7b3          	and	a5,a5,a6
     b74:	01a7e7b3          	or	a5,a5,s10
     b78:	00fba223          	sw	a5,4(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b7c:	009989b3          	add	s3,s3,s1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b80:	0189d793          	srli	a5,s3,0x18
     b84:	0077f793          	andi	a5,a5,7
     b88:	00578793          	addi	a5,a5,5
     b8c:	00fb2223          	sw	a5,4(s6)
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
     b90:	f80ff0ef          	jal	310 <preact_relu_mmio_min.constprop.0>
     b94:	800007b7          	lui	a5,0x80000
     b98:	02478793          	addi	a5,a5,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b9c:	032989b3          	mul	s3,s3,s2
    for (uint32_t i = 0; i < count; ++i)
     ba0:	00178793          	addi	a5,a5,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ba4:	009989b3          	add	s3,s3,s1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     ba8:	0189d713          	srli	a4,s3,0x18
     bac:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
     bb0:	fee78fa3          	sb	a4,-1(a5)
    for (uint32_t i = 0; i < count; ++i)
     bb4:	fefa14e3          	bne	s4,a5,b9c <main+0x4e8>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bb8:	032987b3          	mul	a5,s3,s2
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     bbc:	01412703          	lw	a4,20(sp)
     bc0:	00c41313          	slli	t1,s0,0xc
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     bc4:	40000837          	lui	a6,0x40000
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     bc8:	00e36333          	or	t1,t1,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     bcc:	fff80613          	addi	a2,a6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     bd0:	fff80813          	addi	a6,a6,-1
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     bd4:	f00008b7          	lui	a7,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     bd8:	f00000b7          	lui	ra,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     bdc:	f00003b7          	lui	t2,0xf0000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     be0:	009787b3          	add	a5,a5,s1
     be4:	032786b3          	mul	a3,a5,s2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     be8:	0147d793          	srli	a5,a5,0x14
     bec:	80078793          	addi	a5,a5,-2048
     bf0:	00fc2023          	sw	a5,0(s8)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bf4:	f00002b7          	lui	t0,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     bf8:	f0000fb7          	lui	t6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     bfc:	f0000f37          	lui	t5,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c00:	f0000eb7          	lui	t4,0xf0000
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     c04:	f0001537          	lui	a0,0xf0001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c08:	009686b3          	add	a3,a3,s1
     c0c:	03268733          	mul	a4,a3,s2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c10:	00c6f6b3          	and	a3,a3,a2
     c14:	01a6e6b3          	or	a3,a3,s10
     c18:	00dba023          	sw	a3,0(s7)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     c1c:	800006b7          	lui	a3,0x80000
     c20:	02468593          	addi	a1,a3,36 # 80000024 <w_buf>
     c24:	01000613          	li	a2,16
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c28:	00970733          	add	a4,a4,s1
     c2c:	032706b3          	mul	a3,a4,s2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c30:	01875713          	srli	a4,a4,0x18
     c34:	00777713          	andi	a4,a4,7
     c38:	00570713          	addi	a4,a4,5
     c3c:	00eb2023          	sw	a4,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c40:	009686b3          	add	a3,a3,s1
     c44:	03268733          	mul	a4,a3,s2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c48:	0146d693          	srli	a3,a3,0x14
     c4c:	80068693          	addi	a3,a3,-2048
     c50:	00dc2223          	sw	a3,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c54:	00970733          	add	a4,a4,s1
     c58:	03270e33          	mul	t3,a4,s2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c5c:	01077733          	and	a4,a4,a6
     c60:	01a76733          	or	a4,a4,s10
     c64:	00eba223          	sw	a4,4(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c68:	009e0e33          	add	t3,t3,s1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c6c:	018e5813          	srli	a6,t3,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c70:	03c12623          	sw	t3,44(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c74:	00787813          	andi	a6,a6,7
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     c78:	0068a623          	sw	t1,12(a7) # f000000c <__crt0_stack_top+0x6fff000c>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c7c:	00580813          	addi	a6,a6,5
     c80:	010b2223          	sw	a6,4(s6)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     c84:	00612623          	sw	t1,12(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c88:	40f0a023          	sw	a5,1024(ra) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c8c:	000ba783          	lw	a5,0(s7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c90:	41000833          	neg	a6,a6
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c94:	44f3a023          	sw	a5,1088(t2) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c98:	000b2783          	lw	a5,0(s6)
     c9c:	40f007b3          	neg	a5,a5
     ca0:	48f2a023          	sw	a5,1152(t0) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ca4:	40dfa223          	sw	a3,1028(t6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ca8:	44ef2223          	sw	a4,1092(t5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cac:	490ea223          	sw	a6,1156(t4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     cb0:	007f07b7          	lui	a5,0x7f0
     cb4:	4cf8a023          	sw	a5,1216(a7)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     cb8:	d08ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     cbc:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     cc0:	f00008b7          	lui	a7,0xf0000
     cc4:	00c12303          	lw	t1,12(sp)
     cc8:	0198a823          	sw	s9,16(a7) # f0000010 <__crt0_stack_top+0x6fff0010>
     ccc:	000c8993          	mv	s3,s9
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     cd0:	0158aa23          	sw	s5,20(a7)
    uint32_t pushed_steps = 0;
     cd4:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     cd8:	00000613          	li	a2,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     cdc:	02000513          	li	a0,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     ce0:	f00006b7          	lui	a3,0xf0000
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     ce4:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     ce8:	00f47463          	bgeu	s0,a5,cf0 <main+0x63c>
     cec:	00040793          	mv	a5,s0
        if (pushed_steps < need_end) {
     cf0:	00000813          	li	a6,0
     cf4:	02f5f263          	bgeu	a1,a5,d18 <main+0x664>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     cf8:	00179793          	slli	a5,a5,0x1
     cfc:	00378793          	addi	a5,a5,3 # 7f0003 <__neorv32_ram_size+0x7e0003>
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     d00:	0015d593          	srli	a1,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     d04:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
     d08:	40b80833          	sub	a6,a6,a1
            pushed_steps = (need_words << 2) / c_in;
     d0c:	0017d793          	srli	a5,a5,0x1
     d10:	01b7f5b3          	and	a1,a5,s11
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     d14:	01481813          	slli	a6,a6,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     d18:	40c407b3          	sub	a5,s0,a2
     d1c:	00f57463          	bgeu	a0,a5,d24 <main+0x670>
     d20:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     d24:	00861713          	slli	a4,a2,0x8
     d28:	01076733          	or	a4,a4,a6
     d2c:	01a79793          	slli	a5,a5,0x1a
     d30:	00e7e7b3          	or	a5,a5,a4
     d34:	0077e793          	ori	a5,a5,7
     d38:	00001737          	lui	a4,0x1
     d3c:	00f6a023          	sw	a5,0(a3) # f0000000 <__crt0_stack_top+0x6fff0000>
     d40:	80070713          	addi	a4,a4,-2048 # 800 <main+0x14c>
     d44:	0080006f          	j	d4c <main+0x698>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d48:	28070663          	beqz	a4,fd4 <main+0x920>
            status = regs[REG_STATUS];
     d4c:	0046a783          	lw	a5,4(a3)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d50:	fff70713          	addi	a4,a4,-1
     d54:	0017f793          	andi	a5,a5,1
     d58:	fe0788e3          	beqz	a5,d48 <main+0x694>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d5c:	02060613          	addi	a2,a2,32
     d60:	f88662e3          	bltu	a2,s0,ce4 <main+0x630>
    __asm__ volatile ("fence" ::: "memory");
     d64:	0ff0000f          	fence
    for (uint32_t i = 0; i < count; ++i)
     d68:	02c12783          	lw	a5,44(sp)
    __asm__ volatile ("fence" ::: "memory");
     d6c:	80000737          	lui	a4,0x80000
     d70:	02470713          	addi	a4,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d74:	032787b3          	mul	a5,a5,s2
    for (uint32_t i = 0; i < count; ++i)
     d78:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d7c:	009787b3          	add	a5,a5,s1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     d80:	0187d693          	srli	a3,a5,0x18
     d84:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     d88:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     d8c:	feea14e3          	bne	s4,a4,d74 <main+0x6c0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d90:	032787b3          	mul	a5,a5,s2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     d94:	40000837          	lui	a6,0x40000
     d98:	fff80593          	addi	a1,a6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     d9c:	fff80813          	addi	a6,a6,-1
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     da0:	f00008b7          	lui	a7,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     da4:	f00000b7          	lui	ra,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     da8:	f00003b7          	lui	t2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     dac:	f00002b7          	lui	t0,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     db0:	f0000fb7          	lui	t6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     db4:	f0000f37          	lui	t5,0xf0000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     db8:	009787b3          	add	a5,a5,s1
     dbc:	03278733          	mul	a4,a5,s2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     dc0:	0147d793          	srli	a5,a5,0x14
     dc4:	80078793          	addi	a5,a5,-2048
     dc8:	00fc2023          	sw	a5,0(s8)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     dcc:	f0000eb7          	lui	t4,0xf0000
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     dd0:	01000613          	li	a2,16
     dd4:	f0001537          	lui	a0,0xf0001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     dd8:	009706b3          	add	a3,a4,s1
     ddc:	03268733          	mul	a4,a3,s2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     de0:	00b6f6b3          	and	a3,a3,a1
     de4:	01a6e6b3          	or	a3,a3,s10
     de8:	00dba023          	sw	a3,0(s7)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     dec:	800006b7          	lui	a3,0x80000
     df0:	02468593          	addi	a1,a3,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     df4:	00970733          	add	a4,a4,s1
     df8:	032706b3          	mul	a3,a4,s2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     dfc:	01875713          	srli	a4,a4,0x18
     e00:	00777713          	andi	a4,a4,7
     e04:	00570713          	addi	a4,a4,5
     e08:	00eb2023          	sw	a4,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e0c:	009686b3          	add	a3,a3,s1
     e10:	03268733          	mul	a4,a3,s2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     e14:	0146d693          	srli	a3,a3,0x14
     e18:	80068693          	addi	a3,a3,-2048
     e1c:	00dc2223          	sw	a3,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e20:	00970733          	add	a4,a4,s1
     e24:	03270e33          	mul	t3,a4,s2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     e28:	01077733          	and	a4,a4,a6
     e2c:	01a76733          	or	a4,a4,s10
     e30:	00eba223          	sw	a4,4(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e34:	009e0e33          	add	t3,t3,s1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     e38:	018e5813          	srli	a6,t3,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e3c:	03c12623          	sw	t3,44(sp)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     e40:	00787813          	andi	a6,a6,7
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     e44:	0068a623          	sw	t1,12(a7) # f000000c <__crt0_stack_top+0x6fff000c>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     e48:	00580813          	addi	a6,a6,5
     e4c:	010b2223          	sw	a6,4(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e50:	40f0a023          	sw	a5,1024(ra) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e54:	000ba783          	lw	a5,0(s7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e58:	41000833          	neg	a6,a6
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e5c:	44f3a023          	sw	a5,1088(t2) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e60:	000b2783          	lw	a5,0(s6)
     e64:	40f007b3          	neg	a5,a5
     e68:	48f2a023          	sw	a5,1152(t0) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e6c:	40dfa223          	sw	a3,1028(t6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e70:	44ef2223          	sw	a4,1092(t5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e74:	490ea223          	sw	a6,1156(t4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     e78:	007f87b7          	lui	a5,0x7f8
     e7c:	4cf8a023          	sw	a5,1216(a7)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     e80:	b40ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     e84:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     e88:	f00008b7          	lui	a7,0xf0000
     e8c:	0158a823          	sw	s5,16(a7) # f0000010 <__crt0_stack_top+0x6fff0010>
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     e90:	0198aa23          	sw	s9,20(a7)
    uint32_t pushed_steps = 0;
     e94:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     e98:	00000613          	li	a2,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     e9c:	02000513          	li	a0,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     ea0:	f00006b7          	lui	a3,0xf0000
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     ea4:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     ea8:	00f47463          	bgeu	s0,a5,eb0 <main+0x7fc>
     eac:	00040793          	mv	a5,s0
        if (pushed_steps < need_end) {
     eb0:	00000813          	li	a6,0
     eb4:	02f5f263          	bgeu	a1,a5,ed8 <main+0x824>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     eb8:	00179793          	slli	a5,a5,0x1
     ebc:	00378793          	addi	a5,a5,3 # 7f8003 <__neorv32_ram_size+0x7e8003>
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     ec0:	0015d593          	srli	a1,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ec4:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
     ec8:	40b80833          	sub	a6,a6,a1
            pushed_steps = (need_words << 2) / c_in;
     ecc:	0017d793          	srli	a5,a5,0x1
     ed0:	01b7f5b3          	and	a1,a5,s11
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     ed4:	01481813          	slli	a6,a6,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     ed8:	40c407b3          	sub	a5,s0,a2
     edc:	00f57463          	bgeu	a0,a5,ee4 <main+0x830>
     ee0:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     ee4:	00861713          	slli	a4,a2,0x8
     ee8:	01076733          	or	a4,a4,a6
     eec:	01a79793          	slli	a5,a5,0x1a
     ef0:	00e7e7b3          	or	a5,a5,a4
     ef4:	0077e793          	ori	a5,a5,7
     ef8:	00001737          	lui	a4,0x1
     efc:	00f6a023          	sw	a5,0(a3) # f0000000 <__crt0_stack_top+0x6fff0000>
     f00:	80070713          	addi	a4,a4,-2048 # 800 <main+0x14c>
     f04:	0080006f          	j	f0c <main+0x858>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f08:	0c070663          	beqz	a4,fd4 <main+0x920>
            status = regs[REG_STATUS];
     f0c:	0046a783          	lw	a5,4(a3)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f10:	fff70713          	addi	a4,a4,-1
     f14:	0017f793          	andi	a5,a5,1
     f18:	fe0788e3          	beqz	a5,f08 <main+0x854>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     f1c:	02060613          	addi	a2,a2,32
     f20:	f88662e3          	bltu	a2,s0,ea4 <main+0x7f0>
     f24:	00f12623          	sw	a5,12(sp)
    __asm__ volatile ("fence" ::: "memory");
     f28:	0ff0000f          	fence
        if (conv1d_hw_min(regs, p_main, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
#endif
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        avgpool_2ch(p_next->bytes, p_main->bytes, cur_len, ds);
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
     f2c:	00812683          	lw	a3,8(sp)
     f30:	04400713          	li	a4,68
     f34:	00040613          	mv	a2,s0
     f38:	000c8513          	mv	a0,s9
     f3c:	000a8593          	mv	a1,s5
     f40:	aa4ff0ef          	jal	1e4 <pool_2ch_mmio_min.constprop.0>
     f44:	800017b7          	lui	a5,0x80001
     f48:	c2c78613          	addi	a2,a5,-980 # 80000c2c <buf_skip>
     f4c:	00c12783          	lw	a5,12(sp)
     f50:	400a8513          	addi	a0,s5,1024
     f54:	000a8713          	mv	a4,s5
        regs[REG_VEC_A] = a->words[w];
     f58:	f00006b7          	lui	a3,0xf0000
     f5c:	00072583          	lw	a1,0(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     f60:	00460613          	addi	a2,a2,4
     f64:	00498993          	addi	s3,s3,4
        regs[REG_VEC_A] = a->words[w];
     f68:	10b6a023          	sw	a1,256(a3) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
     f6c:	ffc62583          	lw	a1,-4(a2)
    for (uint32_t w = 0; w < full_words; ++w) {
     f70:	00470713          	addi	a4,a4,4
        regs[REG_VEC_B] = b->words[w];
     f74:	10b6a223          	sw	a1,260(a3)
        out->words[w] = regs[REG_VEC_B];
     f78:	1046a583          	lw	a1,260(a3)
     f7c:	feb9ae23          	sw	a1,-4(s3)
    for (uint32_t w = 0; w < full_words; ++w) {
     f80:	fce51ee3          	bne	a0,a4,f5c <main+0x8a8>
    for (uint32_t b = 0; b < 8U; ++b) {
     f84:	01012583          	lw	a1,16(sp)
        regs[REG_VEC_B] = b->words[full_words];
     f88:	80001737          	lui	a4,0x80001
        regs[REG_VEC_A] = a->words[full_words];
     f8c:	400aa603          	lw	a2,1024(s5)
        regs[REG_VEC_B] = b->words[full_words];
     f90:	c2c70713          	addi	a4,a4,-980 # 80000c2c <buf_skip>
     f94:	40072703          	lw	a4,1024(a4)
    for (uint32_t b = 0; b < 8U; ++b) {
     f98:	00158593          	addi	a1,a1,1
     f9c:	00b12823          	sw	a1,16(sp)
        regs[REG_VEC_A] = a->words[full_words];
     fa0:	10c6a023          	sw	a2,256(a3)
        regs[REG_VEC_B] = b->words[full_words];
     fa4:	10e6a223          	sw	a4,260(a3)
        const uint32_t v = regs[REG_VEC_B];
     fa8:	1046a683          	lw	a3,260(a3)
    for (uint32_t b = 0; b < 8U; ++b) {
     fac:	00800713          	li	a4,8
     fb0:	20100413          	li	s0,513
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     fb4:	40dc9023          	sh	a3,1024(s9)
    for (uint32_t b = 0; b < 8U; ++b) {
     fb8:	06e58a63          	beq	a1,a4,102c <main+0x978>
     fbc:	000a8713          	mv	a4,s5
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     fc0:	00f12423          	sw	a5,8(sp)
     fc4:	000c8a93          	mv	s5,s9
     fc8:	00078693          	mv	a3,a5
     fcc:	00070c93          	mv	s9,a4
     fd0:	b11ff06f          	j	ae0 <main+0x42c>
     fd4:	06012903          	lw	s2,96(sp)
     fd8:	05812a03          	lw	s4,88(sp)
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     fdc:	00100993          	li	s3,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     fe0:	06c12083          	lw	ra,108(sp)
     fe4:	06812403          	lw	s0,104(sp)
     fe8:	06412483          	lw	s1,100(sp)
     fec:	05412a83          	lw	s5,84(sp)
     ff0:	05012b03          	lw	s6,80(sp)
     ff4:	04c12b83          	lw	s7,76(sp)
     ff8:	04812c03          	lw	s8,72(sp)
     ffc:	04412c83          	lw	s9,68(sp)
    1000:	04012d03          	lw	s10,64(sp)
    1004:	03c12d83          	lw	s11,60(sp)
    1008:	00098513          	mv	a0,s3
    100c:	05c12983          	lw	s3,92(sp)
    1010:	07010113          	addi	sp,sp,112
    1014:	00008067          	ret
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
    1018:	000025b7          	lui	a1,0x2
    101c:	20458593          	addi	a1,a1,516 # 2204 <__fini_array_end>
    1020:	fff50537          	lui	a0,0xfff50
    1024:	118010ef          	jal	213c <neorv32_uart_printf>
    1028:	fb5ff06f          	j	fdc <main+0x928>
    fill_qparams(2U, &rng);
    102c:	02c10513          	addi	a0,sp,44
    1030:	01c12983          	lw	s3,28(sp)
    1034:	dc8ff0ef          	jal	5fc <fill_qparams.constprop.0>
    preact_relu_mmio_min(regs, p_main, p_next, 513U, 2U);
    1038:	20100613          	li	a2,513
    103c:	000a8593          	mv	a1,s5
    1040:	000c8513          	mv	a0,s9
    1044:	accff0ef          	jal	310 <preact_relu_mmio_min.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
    1048:	80000737          	lui	a4,0x80000
    104c:	00001637          	lui	a2,0x1
    1050:	02c12783          	lw	a5,44(sp)
    1054:	02470693          	addi	a3,a4,36 # 80000024 <w_buf>
    1058:	c0660613          	addi	a2,a2,-1018 # c06 <main+0x552>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    105c:	00196537          	lui	a0,0x196
    1060:	3c6ef5b7          	lui	a1,0x3c6ef
    1064:	00c68633          	add	a2,a3,a2
    preact_relu_mmio_min(regs, p_main, p_next, 513U, 2U);
    1068:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    106c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1070:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1074:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    1078:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    107c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1080:	0187d693          	srli	a3,a5,0x18
    1084:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1088:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    108c:	fee614e3          	bne	a2,a4,1074 <main+0x9c0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1090:	001965b7          	lui	a1,0x196
    1094:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1098:	40000537          	lui	a0,0x40000
    109c:	00000693          	li	a3,0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10a0:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    10a4:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10a8:	fff50e13          	addi	t3,a0,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    for (uint32_t c = 0; c < ch; ++c) {
    10ac:	00c00313          	li	t1,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10b0:	02b787b3          	mul	a5,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10b4:	01868eb3          	add	t4,a3,s8
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10b8:	017688b3          	add	a7,a3,s7
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10bc:	01668833          	add	a6,a3,s6
    for (uint32_t c = 0; c < ch; ++c) {
    10c0:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10c4:	00c787b3          	add	a5,a5,a2
    10c8:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    10cc:	0147d793          	srli	a5,a5,0x14
    10d0:	80078793          	addi	a5,a5,-2048
    10d4:	00fea023          	sw	a5,0(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10d8:	00c70733          	add	a4,a4,a2
    10dc:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    10e0:	01c77733          	and	a4,a4,t3
    10e4:	00a76733          	or	a4,a4,a0
    10e8:	00e8a023          	sw	a4,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    10ec:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    10f0:	0187d713          	srli	a4,a5,0x18
    10f4:	00777713          	andi	a4,a4,7
    10f8:	00570713          	addi	a4,a4,5
    10fc:	00e82023          	sw	a4,0(a6)
    for (uint32_t c = 0; c < ch; ++c) {
    1100:	fa6698e3          	bne	a3,t1,10b0 <main+0x9fc>
    for (uint32_t c = 0; c < 3U; ++c) {
    1104:	00001337          	lui	t1,0x1
    1108:	02f12623          	sw	a5,44(sp)
    110c:	02810893          	addi	a7,sp,40
    for (uint32_t c = 0; c < ch; ++c) {
    1110:	00000813          	li	a6,0
    1114:	402a8513          	addi	a0,s5,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1118:	40000f37          	lui	t5,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    111c:	00100e93          	li	t4,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1120:	f8000e13          	li	t3,-128
    1124:	07f00f93          	li	t6,127
    for (uint32_t c = 0; c < 3U; ++c) {
    1128:	c0630313          	addi	t1,t1,-1018 # c06 <main+0x552>
        for (uint32_t i = 0; i < flat_len; ++i)
    112c:	800007b7          	lui	a5,0x80000
    1130:	02478793          	addi	a5,a5,36 # 80000024 <w_buf>
    1134:	010786b3          	add	a3,a5,a6
        int32_t sum = 0;
    1138:	00000613          	li	a2,0
    for (uint32_t c = 0; c < ch; ++c) {
    113c:	000a8793          	mv	a5,s5
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1140:	00078703          	lb	a4,0(a5)
    1144:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    1148:	00178793          	addi	a5,a5,1
    114c:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1150:	02b70733          	mul	a4,a4,a1
    1154:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1158:	fef514e3          	bne	a0,a5,1140 <main+0xa8c>
    const int32_t corrected = raw + q_bias[ch];
    115c:	000c2703          	lw	a4,0(s8)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1160:	000ba783          	lw	a5,0(s7)
    const uint32_t shift = q_shift[ch];
    1164:	000b2383          	lw	t2,0(s6)
    const int32_t corrected = raw + q_bias[ch];
    1168:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    116c:	02f606b3          	mul	a3,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1170:	007e95b3          	sll	a1,t4,t2
    1174:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1178:	0015d713          	srli	a4,a1,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    117c:	f8000293          	li	t0,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1180:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1184:	01e687b3          	add	a5,a3,t5
    1188:	00d7b6b3          	sltu	a3,a5,a3
    118c:	01f7d793          	srli	a5,a5,0x1f
    1190:	00c686b3          	add	a3,a3,a2
    1194:	00169693          	slli	a3,a3,0x1
    1198:	00f6e7b3          	or	a5,a3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    119c:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    11a0:	00f5f5b3          	and	a1,a1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    11a4:	00d70733          	add	a4,a4,a3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    11a8:	00b73733          	sltu	a4,a4,a1
    11ac:	4077d7b3          	sra	a5,a5,t2
    11b0:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    11b4:	01c7c863          	blt	a5,t3,11c4 <main+0xb10>
    11b8:	0affc063          	blt	t6,a5,1258 <main+0xba4>
    11bc:	01879293          	slli	t0,a5,0x18
    11c0:	4182d293          	srai	t0,t0,0x18
        out[c] = requant_sample(sum, c, -128);
    11c4:	00588023          	sb	t0,0(a7)
    for (uint32_t c = 0; c < 3U; ++c) {
    11c8:	40280813          	addi	a6,a6,1026
    11cc:	00188893          	addi	a7,a7,1
    11d0:	004c0c13          	addi	s8,s8,4
    11d4:	004b8b93          	addi	s7,s7,4
    11d8:	004b0b13          	addi	s6,s6,4
    11dc:	f46818e3          	bne	a6,t1,112c <main+0xa78>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11e0:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    11e4:	02810683          	lb	a3,40(sp)
    11e8:	811ca7b7          	lui	a5,0x811ca
    11ec:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    11f0:	0ff6f593          	zext.b	a1,a3
    11f4:	01000837          	lui	a6,0x1000
    11f8:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    11fc:	00f5c5b3          	xor	a1,a1,a5
    1200:	030585b3          	mul	a1,a1,a6
    1204:	02910703          	lb	a4,41(sp)
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1208:	01812883          	lw	a7,24(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    120c:	02a10783          	lb	a5,42(sp)
    1210:	0ff77513          	zext.b	a0,a4
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1214:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1218:	0ff7f313          	zext.b	t1,a5
    121c:	00a5c5b3          	xor	a1,a1,a0
    1220:	030588b3          	mul	a7,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1224:	000025b7          	lui	a1,0x2
    1228:	21c58593          	addi	a1,a1,540 # 221c <__fini_array_end+0x18>
    122c:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1230:	0068c8b3          	xor	a7,a7,t1
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1234:	03088833          	mul	a6,a7,a6
    1238:	705000ef          	jal	213c <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    123c:	000025b7          	lui	a1,0x2
    1240:	23c58593          	addi	a1,a1,572 # 223c <__fini_array_end+0x38>
    1244:	fff50537          	lui	a0,0xfff50
    1248:	6f5000ef          	jal	213c <neorv32_uart_printf>
    124c:	06012903          	lw	s2,96(sp)
    1250:	05812a03          	lw	s4,88(sp)
    return 0;
    1254:	d8dff06f          	j	fe0 <main+0x92c>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1258:	07f00293          	li	t0,127
    125c:	f69ff06f          	j	11c4 <main+0xb10>

00001260 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1260:	000027b7          	lui	a5,0x2
    1264:	24c78793          	addi	a5,a5,588 # 224c <__fini_array_end+0x48>
    1268:	0047a683          	lw	a3,4(a5)
    126c:	0087a703          	lw	a4,8(a5)
    1270:	0007a803          	lw	a6,0(a5)
    1274:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1278:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    127c:	00d12823          	sw	a3,16(sp)
    1280:	00e12a23          	sw	a4,20(sp)
    1284:	00f12c23          	sw	a5,24(sp)
    1288:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    128c:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1290:	ffe60693          	addi	a3,a2,-2
    1294:	00e00793          	li	a5,14
    tmp[i] = 0;
    1298:	02012023          	sw	zero,32(sp)
    129c:	02012223          	sw	zero,36(sp)
    12a0:	02012423          	sw	zero,40(sp)
    12a4:	02012623          	sw	zero,44(sp)
    12a8:	02012823          	sw	zero,48(sp)
    12ac:	02012a23          	sw	zero,52(sp)
    12b0:	02012c23          	sw	zero,56(sp)
    12b4:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    12b8:	03f10713          	addi	a4,sp,63
    12bc:	04d7e463          	bltu	a5,a3,1304 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    12c0:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    12c4:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    12c8:	00058693          	mv	a3,a1
    12cc:	04078793          	addi	a5,a5,64
    12d0:	002787b3          	add	a5,a5,sp
    12d4:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    12d8:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    12dc:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    12e0:	fec6f0e3          	bgeu	a3,a2,12c0 <neorv32_aux_itoa+0x60>
    12e4:	01c10793          	addi	a5,sp,28
    12e8:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    12ec:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    12f0:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    12f4:	00070663          	beqz	a4,1300 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    12f8:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    12fc:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1300:	fef696e3          	bne	a3,a5,12ec <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    1304:	00050023          	sb	zero,0(a0)
}
    1308:	04010113          	addi	sp,sp,64
    130c:	00008067          	ret

00001310 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1310:	34011073          	csrw	mscratch,sp
    1314:	f8010113          	addi	sp,sp,-128
    1318:	00112223          	sw	ra,4(sp)
    131c:	340110f3          	csrrw	ra,mscratch,sp
    1320:	00112423          	sw	ra,8(sp)
    1324:	00312623          	sw	gp,12(sp)
    1328:	00412823          	sw	tp,16(sp)
    132c:	00512a23          	sw	t0,20(sp)
    1330:	00612c23          	sw	t1,24(sp)
    1334:	00712e23          	sw	t2,28(sp)
    1338:	02812023          	sw	s0,32(sp)
    133c:	02912223          	sw	s1,36(sp)
    1340:	02a12423          	sw	a0,40(sp)
    1344:	02b12623          	sw	a1,44(sp)
    1348:	02c12823          	sw	a2,48(sp)
    134c:	02d12a23          	sw	a3,52(sp)
    1350:	02e12c23          	sw	a4,56(sp)
    1354:	02f12e23          	sw	a5,60(sp)
    1358:	05012023          	sw	a6,64(sp)
    135c:	05112223          	sw	a7,68(sp)
    1360:	05212423          	sw	s2,72(sp)
    1364:	05312623          	sw	s3,76(sp)
    1368:	05412823          	sw	s4,80(sp)
    136c:	05512a23          	sw	s5,84(sp)
    1370:	05612c23          	sw	s6,88(sp)
    1374:	05712e23          	sw	s7,92(sp)
    1378:	07812023          	sw	s8,96(sp)
    137c:	07912223          	sw	s9,100(sp)
    1380:	07a12423          	sw	s10,104(sp)
    1384:	07b12623          	sw	s11,108(sp)
    1388:	07c12823          	sw	t3,112(sp)
    138c:	07d12a23          	sw	t4,116(sp)
    1390:	07e12c23          	sw	t5,120(sp)
    1394:	07f12e23          	sw	t6,124(sp)
    1398:	34202573          	csrr	a0,mcause
    139c:	01855593          	srli	a1,a0,0x18
    13a0:	01f57613          	andi	a2,a0,31
    13a4:	00261613          	slli	a2,a2,0x2
    13a8:	00b60633          	add	a2,a2,a1
    13ac:	80003517          	auipc	a0,0x80003
    13b0:	88c50513          	addi	a0,a0,-1908 # 80003c38 <__neorv32_rte_vector_lut>
    13b4:	00a60633          	add	a2,a2,a0
    13b8:	00062603          	lw	a2,0(a2)
    13bc:	000600e7          	jalr	a2
    13c0:	34202573          	csrr	a0,mcause
    13c4:	00054c63          	bltz	a0,13dc <__neorv32_rte_core+0xcc>
    13c8:	00100593          	li	a1,1
    13cc:	00b50863          	beq	a0,a1,13dc <__neorv32_rte_core+0xcc>
    13d0:	341025f3          	csrr	a1,mepc
    13d4:	00458513          	addi	a0,a1,4
    13d8:	34151073          	csrw	mepc,a0
    13dc:	00412083          	lw	ra,4(sp)
    13e0:	00c12183          	lw	gp,12(sp)
    13e4:	01012203          	lw	tp,16(sp)
    13e8:	01412283          	lw	t0,20(sp)
    13ec:	01812303          	lw	t1,24(sp)
    13f0:	01c12383          	lw	t2,28(sp)
    13f4:	02012403          	lw	s0,32(sp)
    13f8:	02412483          	lw	s1,36(sp)
    13fc:	02812503          	lw	a0,40(sp)
    1400:	02c12583          	lw	a1,44(sp)
    1404:	03012603          	lw	a2,48(sp)
    1408:	03412683          	lw	a3,52(sp)
    140c:	03812703          	lw	a4,56(sp)
    1410:	03c12783          	lw	a5,60(sp)
    1414:	04012803          	lw	a6,64(sp)
    1418:	04412883          	lw	a7,68(sp)
    141c:	04812903          	lw	s2,72(sp)
    1420:	04c12983          	lw	s3,76(sp)
    1424:	05012a03          	lw	s4,80(sp)
    1428:	05412a83          	lw	s5,84(sp)
    142c:	05812b03          	lw	s6,88(sp)
    1430:	05c12b83          	lw	s7,92(sp)
    1434:	06012c03          	lw	s8,96(sp)
    1438:	06412c83          	lw	s9,100(sp)
    143c:	06812d03          	lw	s10,104(sp)
    1440:	06c12d83          	lw	s11,108(sp)
    1444:	07012e03          	lw	t3,112(sp)
    1448:	07412e83          	lw	t4,116(sp)
    144c:	07812f03          	lw	t5,120(sp)
    1450:	07c12f83          	lw	t6,124(sp)
    1454:	00812103          	lw	sp,8(sp)
    1458:	30200073          	mret

0000145c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    145c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1460:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1464:	02112e23          	sw	ra,60(sp)
    1468:	02912a23          	sw	s1,52(sp)
    146c:	03212823          	sw	s2,48(sp)
    1470:	03312623          	sw	s3,44(sp)
    1474:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1478:	00d000ef          	jal	1c84 <neorv32_uart_available>
    147c:	0c051463          	bnez	a0,1544 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1480:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1484:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1488:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    148c:	08078e63          	beqz	a5,1528 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1490:	7f4000ef          	jal	1c84 <neorv32_uart_available>
    1494:	0c051263          	bnez	a0,1558 <__neorv32_rte_panic+0xfc>
    1498:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    149c:	00b7d713          	srli	a4,a5,0xb
    14a0:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14a8:	04070263          	beqz	a4,14ec <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ac:	7d8000ef          	jal	1c84 <neorv32_uart_available>
    14b0:	0a051e63          	bnez	a0,156c <__neorv32_rte_panic+0x110>
    14b4:	34202973          	csrr	s2,mcause
  switch (cause) {
    14b8:	00b00793          	li	a5,11
    14bc:	0527fa63          	bgeu	a5,s2,1510 <__neorv32_rte_panic+0xb4>
    14c0:	800007b7          	lui	a5,0x80000
    14c4:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    14c8:	00f907b3          	add	a5,s2,a5
    14cc:	01c00713          	li	a4,28
    14d0:	0af76863          	bltu	a4,a5,1580 <__neorv32_rte_panic+0x124>
    14d4:	00002737          	lui	a4,0x2
    14d8:	00279793          	slli	a5,a5,0x2
    14dc:	58470713          	addi	a4,a4,1412 # 2584 <__fini_array_end+0x380>
    14e0:	00e787b3          	add	a5,a5,a4
    14e4:	0007a783          	lw	a5,0(a5)
    14e8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ec:	798000ef          	jal	1c84 <neorv32_uart_available>
    14f0:	fc0502e3          	beqz	a0,14b4 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    14f4:	000025b7          	lui	a1,0x2
    14f8:	29058593          	addi	a1,a1,656 # 2290 <__fini_array_end+0x8c>
    14fc:	fff50537          	lui	a0,0xfff50
    1500:	06d000ef          	jal	1d6c <neorv32_uart_puts>
    1504:	34202973          	csrr	s2,mcause
  switch (cause) {
    1508:	00b00793          	li	a5,11
    150c:	fb27eae3          	bltu	a5,s2,14c0 <__neorv32_rte_panic+0x64>
    1510:	00002737          	lui	a4,0x2
    1514:	00291793          	slli	a5,s2,0x2
    1518:	5f870713          	addi	a4,a4,1528 # 25f8 <__fini_array_end+0x3f4>
    151c:	00e787b3          	add	a5,a5,a4
    1520:	0007a783          	lw	a5,0(a5)
    1524:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1528:	75c000ef          	jal	1c84 <neorv32_uart_available>
    152c:	f60506e3          	beqz	a0,1498 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1530:	000025b7          	lui	a1,0x2
    1534:	28458593          	addi	a1,a1,644 # 2284 <__fini_array_end+0x80>
    1538:	fff50537          	lui	a0,0xfff50
    153c:	031000ef          	jal	1d6c <neorv32_uart_puts>
}
    1540:	f59ff06f          	j	1498 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1544:	000025b7          	lui	a1,0x2
    1548:	26058593          	addi	a1,a1,608 # 2260 <__fini_array_end+0x5c>
    154c:	fff50537          	lui	a0,0xfff50
    1550:	01d000ef          	jal	1d6c <neorv32_uart_puts>
}
    1554:	f2dff06f          	j	1480 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1558:	000025b7          	lui	a1,0x2
    155c:	27c58593          	addi	a1,a1,636 # 227c <__fini_array_end+0x78>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	009000ef          	jal	1d6c <neorv32_uart_puts>
}
    1568:	f31ff06f          	j	1498 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    156c:	000025b7          	lui	a1,0x2
    1570:	28c58593          	addi	a1,a1,652 # 228c <__fini_array_end+0x88>
    1574:	fff50537          	lui	a0,0xfff50
    1578:	7f4000ef          	jal	1d6c <neorv32_uart_puts>
}
    157c:	f39ff06f          	j	14b4 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1580:	fff50537          	lui	a0,0xfff50
    1584:	700000ef          	jal	1c84 <neorv32_uart_available>
    1588:	64051863          	bnez	a0,1bd8 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    158c:	000024b7          	lui	s1,0x2
    1590:	57048493          	addi	s1,s1,1392 # 2570 <__fini_array_end+0x36c>
    1594:	0004a583          	lw	a1,0(s1)
    1598:	0044a603          	lw	a2,4(s1)
    159c:	0084a683          	lw	a3,8(s1)
    15a0:	00c4a703          	lw	a4,12(s1)
    15a4:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15ac:	00b12623          	sw	a1,12(sp)
    15b0:	00c12823          	sw	a2,16(sp)
    15b4:	00d12a23          	sw	a3,20(sp)
    15b8:	00e12c23          	sw	a4,24(sp)
    15bc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c0:	6c4000ef          	jal	1c84 <neorv32_uart_available>
    15c4:	50051c63          	bnez	a0,1adc <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15c8:	00100993          	li	s3,1
    15cc:	0480006f          	j	1614 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d0:	fff50537          	lui	a0,0xfff50
    15d4:	000024b7          	lui	s1,0x2
    15d8:	6ac000ef          	jal	1c84 <neorv32_uart_available>
    15dc:	57048493          	addi	s1,s1,1392 # 2570 <__fini_array_end+0x36c>
    15e0:	fe0504e3          	beqz	a0,15c8 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    15e4:	000025b7          	lui	a1,0x2
    15e8:	2c458593          	addi	a1,a1,708 # 22c4 <__fini_array_end+0xc0>
    15ec:	fff50537          	lui	a0,0xfff50
    15f0:	77c000ef          	jal	1d6c <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15f4:	00100993          	li	s3,1
    15f8:	01c0006f          	j	1614 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15fc:	fff50537          	lui	a0,0xfff50
    1600:	684000ef          	jal	1c84 <neorv32_uart_available>
    1604:	5e051463          	bnez	a0,1bec <__neorv32_rte_panic_halt+0x4a8>
    1608:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    160c:	00000993          	li	s3,0
    1610:	57048493          	addi	s1,s1,1392 # 2570 <__fini_array_end+0x36c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1614:	fff50537          	lui	a0,0xfff50
    1618:	66c000ef          	jal	1c84 <neorv32_uart_available>
    161c:	58051063          	bnez	a0,1b9c <__neorv32_rte_panic_halt+0x458>
    1620:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1624:	0004a583          	lw	a1,0(s1)
    1628:	0044a603          	lw	a2,4(s1)
    162c:	0084a683          	lw	a3,8(s1)
    1630:	00c4a703          	lw	a4,12(s1)
    1634:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1638:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    163c:	00b12623          	sw	a1,12(sp)
    1640:	00c12823          	sw	a2,16(sp)
    1644:	00d12a23          	sw	a3,20(sp)
    1648:	00e12c23          	sw	a4,24(sp)
    164c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1650:	634000ef          	jal	1c84 <neorv32_uart_available>
    1654:	4e051863          	bnez	a0,1b44 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1658:	fff50537          	lui	a0,0xfff50
    165c:	628000ef          	jal	1c84 <neorv32_uart_available>
    1660:	4c051863          	bnez	a0,1b30 <__neorv32_rte_panic_halt+0x3ec>
    1664:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1668:	0004a583          	lw	a1,0(s1)
    166c:	0044a603          	lw	a2,4(s1)
    1670:	0084a683          	lw	a3,8(s1)
    1674:	00c4a703          	lw	a4,12(s1)
    1678:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    167c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1680:	00b12623          	sw	a1,12(sp)
    1684:	00c12823          	sw	a2,16(sp)
    1688:	00d12a23          	sw	a3,20(sp)
    168c:	00e12c23          	sw	a4,24(sp)
    1690:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1694:	5f0000ef          	jal	1c84 <neorv32_uart_available>
    1698:	02051a63          	bnez	a0,16cc <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    169c:	08094063          	bltz	s2,171c <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    16a0:	08099c63          	bnez	s3,1738 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a4:	fff50537          	lui	a0,0xfff50
    16a8:	5dc000ef          	jal	1c84 <neorv32_uart_available>
    16ac:	0a051663          	bnez	a0,1758 <__neorv32_rte_panic_halt+0x14>
}
    16b0:	03c12083          	lw	ra,60(sp)
    16b4:	03412483          	lw	s1,52(sp)
    16b8:	03012903          	lw	s2,48(sp)
    16bc:	02c12983          	lw	s3,44(sp)
    16c0:	02812a03          	lw	s4,40(sp)
    16c4:	04010113          	addi	sp,sp,64
    16c8:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    16cc:	03000593          	li	a1,48
    16d0:	fff50537          	lui	a0,0xfff50
    16d4:	02812c23          	sw	s0,56(sp)
    16d8:	680000ef          	jal	1d58 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    16dc:	07800593          	li	a1,120
    16e0:	fff50537          	lui	a0,0xfff50
    16e4:	674000ef          	jal	1d58 <neorv32_uart_putc>
    16e8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    16ec:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16f0:	008a57b3          	srl	a5,s4,s0
    16f4:	00f7f793          	andi	a5,a5,15
    16f8:	02078793          	addi	a5,a5,32
    16fc:	002787b3          	add	a5,a5,sp
    1700:	fec7c583          	lbu	a1,-20(a5)
    1704:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1708:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    170c:	64c000ef          	jal	1d58 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1710:	fe9410e3          	bne	s0,s1,16f0 <__neorv32_rte_panic+0x294>
    1714:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1718:	f80954e3          	bgez	s2,16a0 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    171c:	fff50537          	lui	a0,0xfff50
    1720:	564000ef          	jal	1c84 <neorv32_uart_available>
    1724:	4a051063          	bnez	a0,1bc4 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1728:	00100793          	li	a5,1
    172c:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1730:	3047b073          	csrc	mie,a5
  if (fatal) {
    1734:	f60988e3          	beqz	s3,16a4 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1738:	fff50537          	lui	a0,0xfff50
    173c:	548000ef          	jal	1c84 <neorv32_uart_available>
    1740:	46051863          	bnez	a0,1bb0 <__neorv32_rte_panic_halt+0x46c>

00001744 <__neorv32_rte_panic_halt>:
    asm volatile (
    1744:	10500073          	wfi
    1748:	ffdff06f          	j	1744 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    174c:	fff50537          	lui	a0,0xfff50
    1750:	534000ef          	jal	1c84 <neorv32_uart_available>
    1754:	f4050ee3          	beqz	a0,16b0 <__neorv32_rte_panic+0x254>
}
    1758:	03c12083          	lw	ra,60(sp)
    175c:	03412483          	lw	s1,52(sp)
    1760:	03012903          	lw	s2,48(sp)
    1764:	02c12983          	lw	s3,44(sp)
    1768:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    176c:	000025b7          	lui	a1,0x2
    1770:	55458593          	addi	a1,a1,1364 # 2554 <__fini_array_end+0x350>
    1774:	fff50537          	lui	a0,0xfff50
}
    1778:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    177c:	5f00006f          	j	1d6c <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1780:	fff50537          	lui	a0,0xfff50
    1784:	500000ef          	jal	1c84 <neorv32_uart_available>
    1788:	46051c63          	bnez	a0,1c00 <__neorv32_rte_panic_halt+0x4bc>
    178c:	000024b7          	lui	s1,0x2
    1790:	57048493          	addi	s1,s1,1392 # 2570 <__fini_array_end+0x36c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1794:	00100993          	li	s3,1
    1798:	e7dff06f          	j	1614 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    179c:	fff50537          	lui	a0,0xfff50
    17a0:	4e4000ef          	jal	1c84 <neorv32_uart_available>
    17a4:	e60502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17a8:	000025b7          	lui	a1,0x2
    17ac:	32858593          	addi	a1,a1,808 # 2328 <__fini_array_end+0x124>
    17b0:	fff50537          	lui	a0,0xfff50
    17b4:	5b8000ef          	jal	1d6c <neorv32_uart_puts>
}
    17b8:	e51ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17bc:	fff50537          	lui	a0,0xfff50
    17c0:	4c4000ef          	jal	1c84 <neorv32_uart_available>
    17c4:	e40502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17c8:	000025b7          	lui	a1,0x2
    17cc:	34458593          	addi	a1,a1,836 # 2344 <__fini_array_end+0x140>
    17d0:	fff50537          	lui	a0,0xfff50
    17d4:	598000ef          	jal	1d6c <neorv32_uart_puts>
}
    17d8:	e31ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17dc:	fff50537          	lui	a0,0xfff50
    17e0:	4a4000ef          	jal	1c84 <neorv32_uart_available>
    17e4:	e20502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17e8:	000025b7          	lui	a1,0x2
    17ec:	35858593          	addi	a1,a1,856 # 2358 <__fini_array_end+0x154>
    17f0:	fff50537          	lui	a0,0xfff50
    17f4:	578000ef          	jal	1d6c <neorv32_uart_puts>
}
    17f8:	e11ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17fc:	fff50537          	lui	a0,0xfff50
    1800:	484000ef          	jal	1c84 <neorv32_uart_available>
    1804:	e00502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1808:	000025b7          	lui	a1,0x2
    180c:	37858593          	addi	a1,a1,888 # 2378 <__fini_array_end+0x174>
    1810:	fff50537          	lui	a0,0xfff50
    1814:	558000ef          	jal	1d6c <neorv32_uart_puts>
}
    1818:	df1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    181c:	fff50537          	lui	a0,0xfff50
    1820:	464000ef          	jal	1c84 <neorv32_uart_available>
    1824:	de0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1828:	000025b7          	lui	a1,0x2
    182c:	2fc58593          	addi	a1,a1,764 # 22fc <__fini_array_end+0xf8>
    1830:	fff50537          	lui	a0,0xfff50
    1834:	538000ef          	jal	1d6c <neorv32_uart_puts>
}
    1838:	dd1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    183c:	fff50537          	lui	a0,0xfff50
    1840:	444000ef          	jal	1c84 <neorv32_uart_available>
    1844:	dc0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1848:	000025b7          	lui	a1,0x2
    184c:	31458593          	addi	a1,a1,788 # 2314 <__fini_array_end+0x110>
    1850:	fff50537          	lui	a0,0xfff50
    1854:	518000ef          	jal	1d6c <neorv32_uart_puts>
}
    1858:	db1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    185c:	fff50537          	lui	a0,0xfff50
    1860:	424000ef          	jal	1c84 <neorv32_uart_available>
    1864:	da0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1868:	000025b7          	lui	a1,0x2
    186c:	2e458593          	addi	a1,a1,740 # 22e4 <__fini_array_end+0xe0>
    1870:	fff50537          	lui	a0,0xfff50
    1874:	4f8000ef          	jal	1d6c <neorv32_uart_puts>
}
    1878:	d91ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    187c:	fff50537          	lui	a0,0xfff50
    1880:	404000ef          	jal	1c84 <neorv32_uart_available>
    1884:	d80502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1888:	000025b7          	lui	a1,0x2
    188c:	3c458593          	addi	a1,a1,964 # 23c4 <__fini_array_end+0x1c0>
    1890:	fff50537          	lui	a0,0xfff50
    1894:	4d8000ef          	jal	1d6c <neorv32_uart_puts>
}
    1898:	d71ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    189c:	fff50537          	lui	a0,0xfff50
    18a0:	3e4000ef          	jal	1c84 <neorv32_uart_available>
    18a4:	d60502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a8:	000025b7          	lui	a1,0x2
    18ac:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x1ac>
    18b0:	fff50537          	lui	a0,0xfff50
    18b4:	4b8000ef          	jal	1d6c <neorv32_uart_puts>
}
    18b8:	d51ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18bc:	fff50537          	lui	a0,0xfff50
    18c0:	3c4000ef          	jal	1c84 <neorv32_uart_available>
    18c4:	d40502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c8:	000025b7          	lui	a1,0x2
    18cc:	4d858593          	addi	a1,a1,1240 # 24d8 <__fini_array_end+0x2d4>
    18d0:	fff50537          	lui	a0,0xfff50
    18d4:	498000ef          	jal	1d6c <neorv32_uart_puts>
}
    18d8:	d31ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18dc:	fff50537          	lui	a0,0xfff50
    18e0:	3a4000ef          	jal	1c84 <neorv32_uart_available>
    18e4:	d20502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18e8:	000025b7          	lui	a1,0x2
    18ec:	40058593          	addi	a1,a1,1024 # 2400 <__fini_array_end+0x1fc>
    18f0:	fff50537          	lui	a0,0xfff50
    18f4:	478000ef          	jal	1d6c <neorv32_uart_puts>
}
    18f8:	d11ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18fc:	fff50537          	lui	a0,0xfff50
    1900:	384000ef          	jal	1c84 <neorv32_uart_available>
    1904:	d00502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1908:	000025b7          	lui	a1,0x2
    190c:	4c858593          	addi	a1,a1,1224 # 24c8 <__fini_array_end+0x2c4>
    1910:	fff50537          	lui	a0,0xfff50
    1914:	458000ef          	jal	1d6c <neorv32_uart_puts>
}
    1918:	cf1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    191c:	fff50537          	lui	a0,0xfff50
    1920:	364000ef          	jal	1c84 <neorv32_uart_available>
    1924:	ce0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1928:	000025b7          	lui	a1,0x2
    192c:	3f058593          	addi	a1,a1,1008 # 23f0 <__fini_array_end+0x1ec>
    1930:	fff50537          	lui	a0,0xfff50
    1934:	438000ef          	jal	1d6c <neorv32_uart_puts>
}
    1938:	cd1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    193c:	fff50537          	lui	a0,0xfff50
    1940:	344000ef          	jal	1c84 <neorv32_uart_available>
    1944:	cc0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1948:	000025b7          	lui	a1,0x2
    194c:	3dc58593          	addi	a1,a1,988 # 23dc <__fini_array_end+0x1d8>
    1950:	fff50537          	lui	a0,0xfff50
    1954:	418000ef          	jal	1d6c <neorv32_uart_puts>
}
    1958:	cb1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    195c:	fff50537          	lui	a0,0xfff50
    1960:	324000ef          	jal	1c84 <neorv32_uart_available>
    1964:	ca0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1968:	000025b7          	lui	a1,0x2
    196c:	4b458593          	addi	a1,a1,1204 # 24b4 <__fini_array_end+0x2b0>
    1970:	fff50537          	lui	a0,0xfff50
    1974:	3f8000ef          	jal	1d6c <neorv32_uart_puts>
}
    1978:	c91ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    197c:	fff50537          	lui	a0,0xfff50
    1980:	304000ef          	jal	1c84 <neorv32_uart_available>
    1984:	c80502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1988:	000025b7          	lui	a1,0x2
    198c:	4a458593          	addi	a1,a1,1188 # 24a4 <__fini_array_end+0x2a0>
    1990:	fff50537          	lui	a0,0xfff50
    1994:	3d8000ef          	jal	1d6c <neorv32_uart_puts>
}
    1998:	c71ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    199c:	fff50537          	lui	a0,0xfff50
    19a0:	2e4000ef          	jal	1c84 <neorv32_uart_available>
    19a4:	c60502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19a8:	000025b7          	lui	a1,0x2
    19ac:	49458593          	addi	a1,a1,1172 # 2494 <__fini_array_end+0x290>
    19b0:	fff50537          	lui	a0,0xfff50
    19b4:	3b8000ef          	jal	1d6c <neorv32_uart_puts>
}
    19b8:	c51ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19bc:	fff50537          	lui	a0,0xfff50
    19c0:	2c4000ef          	jal	1c84 <neorv32_uart_available>
    19c4:	c40502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19c8:	000025b7          	lui	a1,0x2
    19cc:	48458593          	addi	a1,a1,1156 # 2484 <__fini_array_end+0x280>
    19d0:	fff50537          	lui	a0,0xfff50
    19d4:	398000ef          	jal	1d6c <neorv32_uart_puts>
}
    19d8:	c31ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19dc:	fff50537          	lui	a0,0xfff50
    19e0:	2a4000ef          	jal	1c84 <neorv32_uart_available>
    19e4:	c20502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e8:	000025b7          	lui	a1,0x2
    19ec:	47458593          	addi	a1,a1,1140 # 2474 <__fini_array_end+0x270>
    19f0:	fff50537          	lui	a0,0xfff50
    19f4:	378000ef          	jal	1d6c <neorv32_uart_puts>
}
    19f8:	c11ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19fc:	fff50537          	lui	a0,0xfff50
    1a00:	284000ef          	jal	1c84 <neorv32_uart_available>
    1a04:	c00502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a08:	000025b7          	lui	a1,0x2
    1a0c:	46458593          	addi	a1,a1,1124 # 2464 <__fini_array_end+0x260>
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	358000ef          	jal	1d6c <neorv32_uart_puts>
}
    1a18:	bf1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a1c:	fff50537          	lui	a0,0xfff50
    1a20:	264000ef          	jal	1c84 <neorv32_uart_available>
    1a24:	be0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a28:	000025b7          	lui	a1,0x2
    1a2c:	45458593          	addi	a1,a1,1108 # 2454 <__fini_array_end+0x250>
    1a30:	fff50537          	lui	a0,0xfff50
    1a34:	338000ef          	jal	1d6c <neorv32_uart_puts>
}
    1a38:	bd1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a3c:	fff50537          	lui	a0,0xfff50
    1a40:	244000ef          	jal	1c84 <neorv32_uart_available>
    1a44:	bc0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a48:	000025b7          	lui	a1,0x2
    1a4c:	44458593          	addi	a1,a1,1092 # 2444 <__fini_array_end+0x240>
    1a50:	fff50537          	lui	a0,0xfff50
    1a54:	318000ef          	jal	1d6c <neorv32_uart_puts>
}
    1a58:	bb1ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a5c:	fff50537          	lui	a0,0xfff50
    1a60:	224000ef          	jal	1c84 <neorv32_uart_available>
    1a64:	ba0502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a68:	000025b7          	lui	a1,0x2
    1a6c:	43058593          	addi	a1,a1,1072 # 2430 <__fini_array_end+0x22c>
    1a70:	fff50537          	lui	a0,0xfff50
    1a74:	2f8000ef          	jal	1d6c <neorv32_uart_puts>
}
    1a78:	b91ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a7c:	fff50537          	lui	a0,0xfff50
    1a80:	204000ef          	jal	1c84 <neorv32_uart_available>
    1a84:	b80502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a88:	000025b7          	lui	a1,0x2
    1a8c:	42058593          	addi	a1,a1,1056 # 2420 <__fini_array_end+0x21c>
    1a90:	fff50537          	lui	a0,0xfff50
    1a94:	2d8000ef          	jal	1d6c <neorv32_uart_puts>
}
    1a98:	b71ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a9c:	fff50537          	lui	a0,0xfff50
    1aa0:	1e4000ef          	jal	1c84 <neorv32_uart_available>
    1aa4:	b60502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa8:	000025b7          	lui	a1,0x2
    1aac:	41058593          	addi	a1,a1,1040 # 2410 <__fini_array_end+0x20c>
    1ab0:	fff50537          	lui	a0,0xfff50
    1ab4:	2b8000ef          	jal	1d6c <neorv32_uart_puts>
}
    1ab8:	b51ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1abc:	fff50537          	lui	a0,0xfff50
    1ac0:	1c4000ef          	jal	1c84 <neorv32_uart_available>
    1ac4:	b40502e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac8:	000025b7          	lui	a1,0x2
    1acc:	39858593          	addi	a1,a1,920 # 2398 <__fini_array_end+0x194>
    1ad0:	fff50537          	lui	a0,0xfff50
    1ad4:	298000ef          	jal	1d6c <neorv32_uart_puts>
}
    1ad8:	b31ff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1adc:	03000593          	li	a1,48
    1ae0:	fff50537          	lui	a0,0xfff50
    1ae4:	02812c23          	sw	s0,56(sp)
    1ae8:	270000ef          	jal	1d58 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1aec:	07800593          	li	a1,120
    1af0:	fff50537          	lui	a0,0xfff50
    1af4:	264000ef          	jal	1d58 <neorv32_uart_putc>
    1af8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1afc:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b00:	008957b3          	srl	a5,s2,s0
    1b04:	00f7f793          	andi	a5,a5,15
    1b08:	02078793          	addi	a5,a5,32
    1b0c:	002787b3          	add	a5,a5,sp
    1b10:	fec7c583          	lbu	a1,-20(a5)
    1b14:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b18:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b1c:	23c000ef          	jal	1d58 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b20:	ff3410e3          	bne	s0,s3,1b00 <__neorv32_rte_panic_halt+0x3bc>
    1b24:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b28:	00100993          	li	s3,1
    1b2c:	ae9ff06f          	j	1614 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b30:	000025b7          	lui	a1,0x2
    1b34:	50458593          	addi	a1,a1,1284 # 2504 <__fini_array_end+0x300>
    1b38:	fff50537          	lui	a0,0xfff50
    1b3c:	230000ef          	jal	1d6c <neorv32_uart_puts>
}
    1b40:	b25ff06f          	j	1664 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b44:	03000593          	li	a1,48
    1b48:	fff50537          	lui	a0,0xfff50
    1b4c:	02812c23          	sw	s0,56(sp)
    1b50:	03512223          	sw	s5,36(sp)
    1b54:	204000ef          	jal	1d58 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b58:	07800593          	li	a1,120
    1b5c:	fff50537          	lui	a0,0xfff50
    1b60:	1f8000ef          	jal	1d58 <neorv32_uart_putc>
    1b64:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1b68:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b6c:	008a57b3          	srl	a5,s4,s0
    1b70:	00f7f793          	andi	a5,a5,15
    1b74:	02078793          	addi	a5,a5,32
    1b78:	002787b3          	add	a5,a5,sp
    1b7c:	fec7c583          	lbu	a1,-20(a5)
    1b80:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b84:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b88:	1d0000ef          	jal	1d58 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b8c:	ff5410e3          	bne	s0,s5,1b6c <__neorv32_rte_panic_halt+0x428>
    1b90:	03812403          	lw	s0,56(sp)
    1b94:	02412a83          	lw	s5,36(sp)
    1b98:	ac1ff06f          	j	1658 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b9c:	000025b7          	lui	a1,0x2
    1ba0:	4fc58593          	addi	a1,a1,1276 # 24fc <__fini_array_end+0x2f8>
    1ba4:	fff50537          	lui	a0,0xfff50
    1ba8:	1c4000ef          	jal	1d6c <neorv32_uart_puts>
}
    1bac:	a75ff06f          	j	1620 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bb0:	000025b7          	lui	a1,0x2
    1bb4:	52458593          	addi	a1,a1,1316 # 2524 <__fini_array_end+0x320>
    1bb8:	fff50537          	lui	a0,0xfff50
    1bbc:	1b0000ef          	jal	1d6c <neorv32_uart_puts>
}
    1bc0:	b85ff06f          	j	1744 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bc4:	000025b7          	lui	a1,0x2
    1bc8:	50c58593          	addi	a1,a1,1292 # 250c <__fini_array_end+0x308>
    1bcc:	fff50537          	lui	a0,0xfff50
    1bd0:	19c000ef          	jal	1d6c <neorv32_uart_puts>
}
    1bd4:	b55ff06f          	j	1728 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bd8:	000025b7          	lui	a1,0x2
    1bdc:	4e858593          	addi	a1,a1,1256 # 24e8 <__fini_array_end+0x2e4>
    1be0:	fff50537          	lui	a0,0xfff50
    1be4:	188000ef          	jal	1d6c <neorv32_uart_puts>
}
    1be8:	9a5ff06f          	j	158c <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bec:	000025b7          	lui	a1,0x2
    1bf0:	2b058593          	addi	a1,a1,688 # 22b0 <__fini_array_end+0xac>
    1bf4:	fff50537          	lui	a0,0xfff50
    1bf8:	174000ef          	jal	1d6c <neorv32_uart_puts>
}
    1bfc:	a0dff06f          	j	1608 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c00:	000025b7          	lui	a1,0x2
    1c04:	29458593          	addi	a1,a1,660 # 2294 <__fini_array_end+0x90>
    1c08:	fff50537          	lui	a0,0xfff50
    1c0c:	160000ef          	jal	1d6c <neorv32_uart_puts>
    1c10:	b7dff06f          	j	178c <__neorv32_rte_panic_halt+0x48>

00001c14 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c14:	000027b7          	lui	a5,0x2
    1c18:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0xbc>
    1c1c:	30079073          	csrw	mstatus,a5
    1c20:	00000793          	li	a5,0
    1c24:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1c28:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1c2c:	04079063          	bnez	a5,1c6c <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c30:	000015b7          	lui	a1,0x1
    1c34:	80004637          	lui	a2,0x80004
    1c38:	45c58593          	addi	a1,a1,1116 # 145c <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1c3c:	00000713          	li	a4,0
    1c40:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    1c44:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c48:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c4c:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c50:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c54:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c58:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c5c:	00f607b3          	add	a5,a2,a5
    1c60:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1c64:	00170713          	addi	a4,a4,1
    1c68:	fea710e3          	bne	a4,a0,1c48 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1c6c:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1c70:	000017b7          	lui	a5,0x1
    1c74:	31078793          	addi	a5,a5,784 # 1310 <__neorv32_rte_core>
    1c78:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c7c:	30579073          	csrw	mtvec,a5
}
    1c80:	00008067          	ret

00001c84 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1c84:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1c88:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1c8c:	02e50463          	beq	a0,a4,1cb4 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1c90:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1c94:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1c98:	00e78463          	beq	a5,a4,1ca0 <neorv32_uart_available+0x1c>
  }
}
    1c9c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1ca0:	fffe07b7          	lui	a5,0xfffe0
    1ca4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1ca8:	020007b7          	lui	a5,0x2000
    1cac:	00f57533          	and	a0,a0,a5
}
    1cb0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1cb4:	fffe07b7          	lui	a5,0xfffe0
    1cb8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1cbc:	000207b7          	lui	a5,0x20
    1cc0:	00f57533          	and	a0,a0,a5
    1cc4:	00008067          	ret

00001cc8 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1cc8:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1ccc:	fffe07b7          	lui	a5,0xfffe0
    1cd0:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1cd4:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1cd8:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1cdc:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1ce0:	00000693          	li	a3,0
    1ce4:	02f77c63          	bgeu	a4,a5,1d1c <neorv32_uart_setup+0x54>
    1ce8:	3ff00593          	li	a1,1023
    1cec:	0100006f          	j	1cfc <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1cf0:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1cf4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1cf8:	00f5fe63          	bgeu	a1,a5,1d14 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1cfc:	ffe68713          	addi	a4,a3,-2
    1d00:	ffd77713          	andi	a4,a4,-3
    1d04:	fe0716e3          	bnez	a4,1cf0 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1d08:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1d0c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1d10:	fef5e6e3          	bltu	a1,a5,1cfc <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1d14:	00369693          	slli	a3,a3,0x3
    1d18:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d1c:	fff78793          	addi	a5,a5,-1
    1d20:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d24:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d28:	00679793          	slli	a5,a5,0x6
    1d2c:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd83c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d30:	00e67733          	and	a4,a2,a4
    1d34:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d38:	00b7f7b3          	and	a5,a5,a1
    1d3c:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d40:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1d44:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d48:	00d50463          	beq	a0,a3,1d50 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d4c:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1d50:	00e52023          	sw	a4,0(a0)
}
    1d54:	00008067          	ret

00001d58 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d58:	00052783          	lw	a5,0(a0)
    1d5c:	00c79713          	slli	a4,a5,0xc
    1d60:	fe075ce3          	bgez	a4,1d58 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d64:	00b52223          	sw	a1,4(a0)
}
    1d68:	00008067          	ret

00001d6c <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1d6c:	0005c683          	lbu	a3,0(a1)
    1d70:	00158613          	addi	a2,a1,1
    1d74:	02068663          	beqz	a3,1da0 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1d78:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d7c:	00d00813          	li	a6,13
    if (c == '\n') {
    1d80:	02b68263          	beq	a3,a1,1da4 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d84:	00052783          	lw	a5,0(a0)
    1d88:	00c79713          	slli	a4,a5,0xc
    1d8c:	fe075ce3          	bgez	a4,1d84 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d90:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1d94:	00064683          	lbu	a3,0(a2)
    1d98:	00160613          	addi	a2,a2,1
    1d9c:	fe0692e3          	bnez	a3,1d80 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1da0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1da4:	00052783          	lw	a5,0(a0)
    1da8:	00c79713          	slli	a4,a5,0xc
    1dac:	fe075ce3          	bgez	a4,1da4 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db0:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1db4:	fd1ff06f          	j	1d84 <neorv32_uart_puts+0x18>

00001db8 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1db8:	fa010113          	addi	sp,sp,-96
    1dbc:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1dc0:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1dc4:	00012623          	sw	zero,12(sp)
    1dc8:	00012823          	sw	zero,16(sp)
    1dcc:	00012a23          	sw	zero,20(sp)
    1dd0:	00012c23          	sw	zero,24(sp)
    1dd4:	00012e23          	sw	zero,28(sp)
    1dd8:	02012023          	sw	zero,32(sp)
    1ddc:	02012223          	sw	zero,36(sp)
    1de0:	02012423          	sw	zero,40(sp)
    1de4:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1de8:	0c070663          	beqz	a4,1eb4 <neorv32_uart_vprintf+0xfc>
    1dec:	05212823          	sw	s2,80(sp)
    1df0:	05312623          	sw	s3,76(sp)
    1df4:	00002937          	lui	s2,0x2
    1df8:	000029b7          	lui	s3,0x2
    1dfc:	04812c23          	sw	s0,88(sp)
    1e00:	04912a23          	sw	s1,84(sp)
    1e04:	05412423          	sw	s4,72(sp)
    1e08:	05512223          	sw	s5,68(sp)
    1e0c:	00060813          	mv	a6,a2
    1e10:	05612023          	sw	s6,64(sp)
    1e14:	03712e23          	sw	s7,60(sp)
    1e18:	00050413          	mv	s0,a0
    1e1c:	00158613          	addi	a2,a1,1
    1e20:	02500493          	li	s1,37
    1e24:	00a00a93          	li	s5,10
    1e28:	68190913          	addi	s2,s2,1665 # 2681 <_ctype_+0x1>
    1e2c:	00100a13          	li	s4,1
    1e30:	62898993          	addi	s3,s3,1576 # 2628 <__fini_array_end+0x424>
    if (c == '%') {
    1e34:	2a971c63          	bne	a4,s1,20ec <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1e38:	0015c783          	lbu	a5,1(a1)
    1e3c:	00258b13          	addi	s6,a1,2
    1e40:	01278733          	add	a4,a5,s2
    1e44:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1e48:	00377713          	andi	a4,a4,3
    1e4c:	09470c63          	beq	a4,s4,1ee4 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1e50:	02978063          	beq	a5,s1,1e70 <neorv32_uart_vprintf+0xb8>
    1e54:	f9d78713          	addi	a4,a5,-99
    1e58:	01500693          	li	a3,21
    1e5c:	06e6e263          	bltu	a3,a4,1ec0 <neorv32_uart_vprintf+0x108>
    1e60:	00271713          	slli	a4,a4,0x2
    1e64:	01370733          	add	a4,a4,s3
    1e68:	00072703          	lw	a4,0(a4)
    1e6c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e70:	00042783          	lw	a5,0(s0)
    1e74:	00c79713          	slli	a4,a5,0xc
    1e78:	fe075ce3          	bgez	a4,1e70 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e7c:	02500793          	li	a5,37
    1e80:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e84:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1e88:	0005c703          	lbu	a4,0(a1)
    1e8c:	00158613          	addi	a2,a1,1
    1e90:	fa0712e3          	bnez	a4,1e34 <neorv32_uart_vprintf+0x7c>
    1e94:	05812403          	lw	s0,88(sp)
    1e98:	05412483          	lw	s1,84(sp)
    1e9c:	05012903          	lw	s2,80(sp)
    1ea0:	04c12983          	lw	s3,76(sp)
    1ea4:	04812a03          	lw	s4,72(sp)
    1ea8:	04412a83          	lw	s5,68(sp)
    1eac:	04012b03          	lw	s6,64(sp)
    1eb0:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1eb4:	05c12083          	lw	ra,92(sp)
    1eb8:	06010113          	addi	sp,sp,96
    1ebc:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ec0:	00042703          	lw	a4,0(s0)
    1ec4:	00c71693          	slli	a3,a4,0xc
    1ec8:	fe06dce3          	bgez	a3,1ec0 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ecc:	02500713          	li	a4,37
    1ed0:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ed4:	00042703          	lw	a4,0(s0)
    1ed8:	00c71693          	slli	a3,a4,0xc
    1edc:	fe06dce3          	bgez	a3,1ed4 <neorv32_uart_vprintf+0x11c>
    1ee0:	fa1ff06f          	j	1e80 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1ee4:	02078793          	addi	a5,a5,32
    1ee8:	0ff7f793          	zext.b	a5,a5
    1eec:	f65ff06f          	j	1e50 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1ef0:	00082583          	lw	a1,0(a6)
    1ef4:	01000613          	li	a2,16
    1ef8:	00c10513          	addi	a0,sp,12
    1efc:	00480b93          	addi	s7,a6,4
    1f00:	b60ff0ef          	jal	1260 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1f04:	00c10513          	addi	a0,sp,12
    1f08:	270000ef          	jal	2178 <strlen>
          while (i--) { // add leading zeros
    1f0c:	00700693          	li	a3,7
    1f10:	00800793          	li	a5,8
    1f14:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f18:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1f1c:	fff00613          	li	a2,-1
    1f20:	00f50e63          	beq	a0,a5,1f3c <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f24:	00042783          	lw	a5,0(s0)
    1f28:	00c79713          	slli	a4,a5,0xc
    1f2c:	fe075ce3          	bgez	a4,1f24 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f30:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1f34:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1f38:	fec696e3          	bne	a3,a2,1f24 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1f3c:	00c14683          	lbu	a3,12(sp)
    1f40:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1f44:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f48:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1f4c:	02068263          	beqz	a3,1f70 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1f50:	02b68663          	beq	a3,a1,1f7c <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f54:	00042783          	lw	a5,0(s0)
    1f58:	00c79713          	slli	a4,a5,0xc
    1f5c:	fe075ce3          	bgez	a4,1f54 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1f60:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f64:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f68:	fff64683          	lbu	a3,-1(a2)
    1f6c:	fe0692e3          	bnez	a3,1f50 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f70:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1f74:	000b0593          	mv	a1,s6
    1f78:	f11ff06f          	j	1e88 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f7c:	00042783          	lw	a5,0(s0)
    1f80:	00c79713          	slli	a4,a5,0xc
    1f84:	fe075ce3          	bgez	a4,1f7c <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f88:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f8c:	fc9ff06f          	j	1f54 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1f90:	00082583          	lw	a1,0(a6)
    1f94:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    1f98:	1805c463          	bltz	a1,2120 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1f9c:	00a00613          	li	a2,10
    1fa0:	00c10513          	addi	a0,sp,12
    1fa4:	abcff0ef          	jal	1260 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1fa8:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1fac:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1fb0:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1fb4:	ec068ae3          	beqz	a3,1e88 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1fb8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1fbc:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fc0:	00d00513          	li	a0,13
    if (c == '\n') {
    1fc4:	02b68263          	beq	a3,a1,1fe8 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fc8:	00042783          	lw	a5,0(s0)
    1fcc:	00c79713          	slli	a4,a5,0xc
    1fd0:	fe075ce3          	bgez	a4,1fc8 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1fd4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fd8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1fdc:	fff64683          	lbu	a3,-1(a2)
    1fe0:	f80688e3          	beqz	a3,1f70 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1fe4:	feb692e3          	bne	a3,a1,1fc8 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fe8:	00042783          	lw	a5,0(s0)
    1fec:	00c79713          	slli	a4,a5,0xc
    1ff0:	fe075ce3          	bgez	a4,1fe8 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ff8:	fd1ff06f          	j	1fc8 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1ffc:	00082683          	lw	a3,0(a6)
    2000:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2004:	00042783          	lw	a5,0(s0)
    2008:	00c79713          	slli	a4,a5,0xc
    200c:	fe075ce3          	bgez	a4,2004 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2010:	0ff6f793          	zext.b	a5,a3
    2014:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2018:	000b0593          	mv	a1,s6
}
    201c:	e6dff06f          	j	1e88 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2020:	00082583          	lw	a1,0(a6)
    2024:	00a00613          	li	a2,10
    2028:	00c10513          	addi	a0,sp,12
    202c:	00480b93          	addi	s7,a6,4
    2030:	a30ff0ef          	jal	1260 <neorv32_aux_itoa>
  while ((c = *s++)) {
    2034:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2038:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    203c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2040:	e40684e3          	beqz	a3,1e88 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2044:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2048:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    204c:	00d00513          	li	a0,13
    if (c == '\n') {
    2050:	02b68263          	beq	a3,a1,2074 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2054:	00042783          	lw	a5,0(s0)
    2058:	00c79713          	slli	a4,a5,0xc
    205c:	fe075ce3          	bgez	a4,2054 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    2060:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2064:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2068:	fff64683          	lbu	a3,-1(a2)
    206c:	f00682e3          	beqz	a3,1f70 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2070:	feb692e3          	bne	a3,a1,2054 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2074:	00042783          	lw	a5,0(s0)
    2078:	00c79713          	slli	a4,a5,0xc
    207c:	fe075ce3          	bgez	a4,2074 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2080:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2084:	fd1ff06f          	j	2054 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2088:	00082503          	lw	a0,0(a6)
    208c:	00480893          	addi	a7,a6,4
    2090:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2094:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    2098:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    209c:	00150513          	addi	a0,a0,1
    20a0:	de0684e3          	beqz	a3,1e88 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    20a4:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20a8:	00d00593          	li	a1,13
    if (c == '\n') {
    20ac:	02c68663          	beq	a3,a2,20d8 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20b0:	00042783          	lw	a5,0(s0)
    20b4:	00c79713          	slli	a4,a5,0xc
    20b8:	fe075ce3          	bgez	a4,20b0 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20bc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20c0:	00054683          	lbu	a3,0(a0)
    20c4:	00150513          	addi	a0,a0,1
    20c8:	fe0692e3          	bnez	a3,20ac <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    20cc:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    20d0:	000b0593          	mv	a1,s6
    20d4:	db5ff06f          	j	1e88 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20d8:	00042783          	lw	a5,0(s0)
    20dc:	00c79713          	slli	a4,a5,0xc
    20e0:	fe075ce3          	bgez	a4,20d8 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20e4:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20e8:	fc9ff06f          	j	20b0 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    20ec:	01570e63          	beq	a4,s5,2108 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20f0:	00042783          	lw	a5,0(s0)
    20f4:	00c79693          	slli	a3,a5,0xc
    20f8:	fe06dce3          	bgez	a3,20f0 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20fc:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2100:	00060593          	mv	a1,a2
}
    2104:	d85ff06f          	j	1e88 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2108:	00042783          	lw	a5,0(s0)
    210c:	00c79693          	slli	a3,a5,0xc
    2110:	fe06dce3          	bgez	a3,2108 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2114:	00d00793          	li	a5,13
    2118:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    211c:	fd5ff06f          	j	20f0 <neorv32_uart_vprintf+0x338>
            n = -n;
    2120:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2124:	00042783          	lw	a5,0(s0)
    2128:	00c79713          	slli	a4,a5,0xc
    212c:	fe075ce3          	bgez	a4,2124 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2130:	02d00793          	li	a5,45
    2134:	00f42223          	sw	a5,4(s0)
}
    2138:	e65ff06f          	j	1f9c <neorv32_uart_vprintf+0x1e4>

0000213c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    213c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2140:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2144:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2148:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    214c:	00112e23          	sw	ra,28(sp)
    2150:	02d12623          	sw	a3,44(sp)
    2154:	02e12823          	sw	a4,48(sp)
    2158:	02f12a23          	sw	a5,52(sp)
    215c:	03012c23          	sw	a6,56(sp)
    2160:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2164:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2168:	c51ff0ef          	jal	1db8 <neorv32_uart_vprintf>
  va_end(args);
}
    216c:	01c12083          	lw	ra,28(sp)
    2170:	04010113          	addi	sp,sp,64
    2174:	00008067          	ret

00002178 <strlen>:
    2178:	00357793          	andi	a5,a0,3
    217c:	00050713          	mv	a4,a0
    2180:	04079c63          	bnez	a5,21d8 <strlen+0x60>
    2184:	7f7f86b7          	lui	a3,0x7f7f8
    2188:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    218c:	fff00593          	li	a1,-1
    2190:	00072603          	lw	a2,0(a4)
    2194:	00470713          	addi	a4,a4,4
    2198:	00d677b3          	and	a5,a2,a3
    219c:	00d787b3          	add	a5,a5,a3
    21a0:	00c7e7b3          	or	a5,a5,a2
    21a4:	00d7e7b3          	or	a5,a5,a3
    21a8:	feb784e3          	beq	a5,a1,2190 <strlen+0x18>
    21ac:	ffc74683          	lbu	a3,-4(a4)
    21b0:	40a707b3          	sub	a5,a4,a0
    21b4:	04068463          	beqz	a3,21fc <strlen+0x84>
    21b8:	ffd74683          	lbu	a3,-3(a4)
    21bc:	02068c63          	beqz	a3,21f4 <strlen+0x7c>
    21c0:	ffe74503          	lbu	a0,-2(a4)
    21c4:	00a03533          	snez	a0,a0
    21c8:	00f50533          	add	a0,a0,a5
    21cc:	ffe50513          	addi	a0,a0,-2
    21d0:	00008067          	ret
    21d4:	fa0688e3          	beqz	a3,2184 <strlen+0xc>
    21d8:	00074783          	lbu	a5,0(a4)
    21dc:	00170713          	addi	a4,a4,1
    21e0:	00377693          	andi	a3,a4,3
    21e4:	fe0798e3          	bnez	a5,21d4 <strlen+0x5c>
    21e8:	40a70733          	sub	a4,a4,a0
    21ec:	fff70513          	addi	a0,a4,-1
    21f0:	00008067          	ret
    21f4:	ffd78513          	addi	a0,a5,-3
    21f8:	00008067          	ret
    21fc:	ffc78513          	addi	a0,a5,-4
    2200:	00008067          	ret
