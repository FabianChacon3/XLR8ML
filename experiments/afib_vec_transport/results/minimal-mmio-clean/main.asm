
C:\Users\Fabia\AppData\Local\Temp\afib-vec-mmio-d0f89f2a10\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0xc0>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	a3438393          	addi	t2,t2,-1484 # 2a68 <__crt0_copy_data_src_begin>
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
     124:	3c840413          	addi	s0,s0,968 # 24e8 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	3c048493          	addi	s1,s1,960 # 24e8 <__fini_array_end>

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
     148:	55060613          	addi	a2,a2,1360 # 694 <main>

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
     184:	36840413          	addi	s0,s0,872 # 24e8 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	36048493          	addi	s1,s1,864 # 24e8 <__fini_array_end>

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
     310:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
     314:	0006a783          	lw	a5,0(a3)
     318:	f0000e37          	lui	t3,0xf0000
     31c:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     320:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
     324:	00072783          	lw	a5,0(a4)
     328:	f00008b7          	lui	a7,0xf0000
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     32c:	f0000837          	lui	a6,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     330:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     334:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
     338:	0007a303          	lw	t1,0(a5)
    const uint32_t total_bytes = len * ch;
     33c:	00161613          	slli	a2,a2,0x1
    const uint32_t rem = total_bytes & 3U;
     340:	00367e13          	andi	t3,a2,3
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     344:	40600333          	neg	t1,t1
     348:	48682023          	sw	t1,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     34c:	0046a303          	lw	t1,4(a3)
     350:	f0000837          	lui	a6,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     354:	f00006b7          	lui	a3,0xf0000
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     358:	40682223          	sw	t1,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     35c:	00472303          	lw	t1,4(a4)
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     360:	f0000737          	lui	a4,0xf0000
            regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     364:	4466a223          	sw	t1,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     368:	0047a783          	lw	a5,4(a5)
            regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     36c:	f0000337          	lui	t1,0xf0000
            regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     370:	40f007b3          	neg	a5,a5
     374:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     378:	007f07b7          	lui	a5,0x7f0
     37c:	4cf32023          	sw	a5,1216(t1) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    const uint32_t full_words = total_bytes >> 2;
     380:	00265793          	srli	a5,a2,0x2
    for (uint32_t w = 0; w < full_words; ++w) {
     384:	06078463          	beqz	a5,3ec <preact_relu_mmio_min.constprop.0+0xdc>
     388:	00279313          	slli	t1,a5,0x2
     38c:	00058713          	mv	a4,a1
     390:	00050793          	mv	a5,a0
     394:	006508b3          	add	a7,a0,t1
        regs[REG_VEC_PREACT] = in->words[w];
     398:	0007a803          	lw	a6,0(a5) # 7f0000 <__neorv32_ram_size+0x7e0000>
    for (uint32_t w = 0; w < full_words; ++w) {
     39c:	00470713          	addi	a4,a4,4
     3a0:	00478793          	addi	a5,a5,4
        regs[REG_VEC_PREACT] = in->words[w];
     3a4:	1106aa23          	sw	a6,276(a3)
        out->words[w] = regs[REG_VEC_PREACT];
     3a8:	1146a803          	lw	a6,276(a3)
     3ac:	ff072e23          	sw	a6,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     3b0:	fef894e3          	bne	a7,a5,398 <preact_relu_mmio_min.constprop.0+0x88>
    if (rem) {
     3b4:	020e0a63          	beqz	t3,3e8 <preact_relu_mmio_min.constprop.0+0xd8>
        regs[REG_VEC_PREACT] = in->words[full_words];
     3b8:	00650533          	add	a0,a0,t1
     3bc:	00052703          	lw	a4,0(a0)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     3c0:	ffc67793          	andi	a5,a2,-4
     3c4:	00f587b3          	add	a5,a1,a5
        regs[REG_VEC_PREACT] = in->words[full_words];
     3c8:	10e6aa23          	sw	a4,276(a3)
        const uint32_t v = regs[REG_VEC_PREACT];
     3cc:	1146a703          	lw	a4,276(a3)
        for (uint32_t b = 0; b < rem; ++b)
     3d0:	00267613          	andi	a2,a2,2
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     3d4:	00e78023          	sb	a4,0(a5)
        for (uint32_t b = 0; b < rem; ++b)
     3d8:	00060863          	beqz	a2,3e8 <preact_relu_mmio_min.constprop.0+0xd8>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     3dc:	00875713          	srli	a4,a4,0x8
     3e0:	00e780a3          	sb	a4,1(a5)
}
     3e4:	00008067          	ret
     3e8:	00008067          	ret
    if (rem) {
     3ec:	fe0e0ee3          	beqz	t3,3e8 <preact_relu_mmio_min.constprop.0+0xd8>
        regs[REG_VEC_PREACT] = in->words[full_words];
     3f0:	00052703          	lw	a4,0(a0)
     3f4:	00058793          	mv	a5,a1
     3f8:	10e32a23          	sw	a4,276(t1)
        const uint32_t v = regs[REG_VEC_PREACT];
     3fc:	11432703          	lw	a4,276(t1)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     400:	00e58023          	sb	a4,0(a1)
        for (uint32_t b = 0; b < rem; ++b)
     404:	fd9ff06f          	j	3dc <preact_relu_mmio_min.constprop.0+0xcc>

00000408 <conv1d_hw_min.constprop.0>:
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     408:	fe010113          	addi	sp,sp,-32
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     40c:	ffe70813          	addi	a6,a4,-2
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     410:	00812c23          	sw	s0,24(sp)
     414:	00068413          	mv	s0,a3
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     418:	00183693          	seqz	a3,a6
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     41c:	01212823          	sw	s2,16(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     420:	00c41813          	slli	a6,s0,0xc
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     424:	00070913          	mv	s2,a4
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     428:	00669693          	slli	a3,a3,0x6
     42c:	00001737          	lui	a4,0x1
     430:	0106e6b3          	or	a3,a3,a6
     434:	f0970713          	addi	a4,a4,-247 # f09 <main+0x875>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     438:	00912a23          	sw	s1,20(sp)
     43c:	01312623          	sw	s3,12(sp)
     440:	01412423          	sw	s4,8(sp)
     444:	01512223          	sw	s5,4(sp)
     448:	01612023          	sw	s6,0(sp)
     44c:	00112e23          	sw	ra,28(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     450:	f0000a37          	lui	s4,0xf0000
     454:	00e6e6b3          	or	a3,a3,a4
     458:	00da2623          	sw	a3,12(s4) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     45c:	0ec18813          	addi	a6,gp,236 # 800008ec <q_bias>
     460:	00082703          	lw	a4,0(a6)
     464:	f0000e37          	lui	t3,0xf0000
     468:	40ee2023          	sw	a4,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     46c:	0e018693          	addi	a3,gp,224 # 800008e0 <q_mult>
     470:	0006a703          	lw	a4,0(a3)
     474:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     478:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     47c:	44e32023          	sw	a4,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     480:	0d418713          	addi	a4,gp,212 # 800008d4 <q_shift>
     484:	00072e83          	lw	t4,0(a4)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     488:	00879793          	slli	a5,a5,0x8
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     48c:	fff90993          	addi	s3,s2,-1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     490:	41d00eb3          	neg	t4,t4
     494:	49d8a023          	sw	t4,1152(a7) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     498:	00482e83          	lw	t4,4(a6)
     49c:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4a0:	f0000837          	lui	a6,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     4a4:	41d8a223          	sw	t4,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4a8:	0046a683          	lw	a3,4(a3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4ac:	00010eb7          	lui	t4,0x10
     4b0:	f00e8e93          	addi	t4,t4,-256 # ff00 <__crt0_copy_data_src_begin+0xd498>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     4b4:	44d82223          	sw	a3,1092(a6) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4b8:	00472683          	lw	a3,4(a4)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4bc:	01d7f7b3          	and	a5,a5,t4
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4c0:	f0000737          	lui	a4,0xf0000
     4c4:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4c8:	007f0eb7          	lui	t4,0x7f0
     4cc:	01d7e7b3          	or	a5,a5,t4
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     4d0:	48d72223          	sw	a3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     4d4:	00050b13          	mv	s6,a0
     4d8:	00060a93          	mv	s5,a2
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     4dc:	008989b3          	add	s3,s3,s0
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     4e0:	4cfa2023          	sw	a5,1216(s4)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     4e4:	01000613          	li	a2,16
     4e8:	f0001537          	lui	a0,0xf0001
     4ec:	cd5ff0ef          	jal	1c0 <copy_words_min>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     4f0:	0329d4b3          	divu	s1,s3,s2
    __asm__ volatile ("fence" ::: "memory");
     4f4:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     4f8:	016a2823          	sw	s6,16(s4)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     4fc:	00591693          	slli	a3,s2,0x5
     500:	41268833          	sub	a6,a3,s2
     504:	80000e37          	lui	t3,0x80000
     508:	015a2a23          	sw	s5,20(s4)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     50c:	00980813          	addi	a6,a6,9
     510:	00000893          	li	a7,0
     514:	00000593          	li	a1,0
     518:	ffee0e13          	addi	t3,t3,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
     51c:	02000313          	li	t1,32
     520:	f0000637          	lui	a2,0xf0000
     524:	0929e463          	bltu	s3,s2,5ac <conv1d_hw_min.constprop.0+0x1a4>
        if (need_end > len_in) need_end = len_in;
     528:	00040793          	mv	a5,s0
     52c:	00887463          	bgeu	a6,s0,534 <conv1d_hw_min.constprop.0+0x12c>
     530:	00080793          	mv	a5,a6
        if (pushed_steps < need_end) {
     534:	00000513          	li	a0,0
     538:	02f8f263          	bgeu	a7,a5,55c <conv1d_hw_min.constprop.0+0x154>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     53c:	00179793          	slli	a5,a5,0x1
     540:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     544:	0018d893          	srli	a7,a7,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     548:	0027d513          	srli	a0,a5,0x2
            input_words = need_words - start_word;
     54c:	41150533          	sub	a0,a0,a7
            pushed_steps = (need_words << 2) / c_in;
     550:	0017d793          	srli	a5,a5,0x1
     554:	01c7f8b3          	and	a7,a5,t3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     558:	01451513          	slli	a0,a0,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     55c:	40b487b3          	sub	a5,s1,a1
     560:	00f37463          	bgeu	t1,a5,568 <conv1d_hw_min.constprop.0+0x160>
     564:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     568:	00859713          	slli	a4,a1,0x8
     56c:	00a76733          	or	a4,a4,a0
     570:	01a79793          	slli	a5,a5,0x1a
     574:	00e7e7b3          	or	a5,a5,a4
     578:	0077e793          	ori	a5,a5,7
     57c:	00001737          	lui	a4,0x1
     580:	00f62023          	sw	a5,0(a2) # f0000000 <__crt0_stack_top+0x6fff0000>
     584:	80070713          	addi	a4,a4,-2048 # 800 <main+0x16c>
     588:	0080006f          	j	590 <conv1d_hw_min.constprop.0+0x188>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     58c:	04070863          	beqz	a4,5dc <conv1d_hw_min.constprop.0+0x1d4>
            status = regs[REG_STATUS];
     590:	00462783          	lw	a5,4(a2)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     594:	fff70713          	addi	a4,a4,-1
     598:	0017f793          	andi	a5,a5,1
     59c:	fe0788e3          	beqz	a5,58c <conv1d_hw_min.constprop.0+0x184>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     5a0:	02058593          	addi	a1,a1,32
     5a4:	00d80833          	add	a6,a6,a3
     5a8:	f895e0e3          	bltu	a1,s1,528 <conv1d_hw_min.constprop.0+0x120>
    __asm__ volatile ("fence" ::: "memory");
     5ac:	0ff0000f          	fence
    return 0;
     5b0:	00000513          	li	a0,0
}
     5b4:	01c12083          	lw	ra,28(sp)
     5b8:	01812403          	lw	s0,24(sp)
     5bc:	01412483          	lw	s1,20(sp)
     5c0:	01012903          	lw	s2,16(sp)
     5c4:	00c12983          	lw	s3,12(sp)
     5c8:	00812a03          	lw	s4,8(sp)
     5cc:	00412a83          	lw	s5,4(sp)
     5d0:	00012b03          	lw	s6,0(sp)
     5d4:	02010113          	addi	sp,sp,32
     5d8:	00008067          	ret
        if ((status & 1U) == 0U) return 1;
     5dc:	00100513          	li	a0,1
     5e0:	fd5ff06f          	j	5b4 <conv1d_hw_min.constprop.0+0x1ac>

000005e4 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5e4:	00052703          	lw	a4,0(a0) # f0001000 <__crt0_stack_top+0x6fff1000>
     5e8:	001967b7          	lui	a5,0x196
     5ec:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     5f0:	02f70733          	mul	a4,a4,a5
     5f4:	3c6ef6b7          	lui	a3,0x3c6ef
     5f8:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     5fc:	0ec18e13          	addi	t3,gp,236 # 800008ec <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     600:	400008b7          	lui	a7,0x40000
     604:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     608:	0e018813          	addi	a6,gp,224 # 800008e0 <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     60c:	00d70733          	add	a4,a4,a3
     610:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     614:	01475713          	srli	a4,a4,0x14
     618:	80070713          	addi	a4,a4,-2048
     61c:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     620:	0d418593          	addi	a1,gp,212 # 800008d4 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     624:	00d60633          	add	a2,a2,a3
     628:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     62c:	00667633          	and	a2,a2,t1
     630:	01166633          	or	a2,a2,a7
     634:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     638:	00d70733          	add	a4,a4,a3
     63c:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     640:	01875713          	srli	a4,a4,0x18
     644:	00777713          	andi	a4,a4,7
     648:	00570713          	addi	a4,a4,5
     64c:	00e5a023          	sw	a4,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     650:	00d60633          	add	a2,a2,a3
     654:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     658:	01465613          	srli	a2,a2,0x14
     65c:	80060613          	addi	a2,a2,-2048
     660:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     664:	00d70733          	add	a4,a4,a3
     668:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     66c:	00677733          	and	a4,a4,t1
     670:	01176733          	or	a4,a4,a7
     674:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     678:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     67c:	0187d713          	srli	a4,a5,0x18
     680:	00777713          	andi	a4,a4,7
     684:	00570713          	addi	a4,a4,5
     688:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     68c:	00f52023          	sw	a5,0(a0)
}
     690:	00008067          	ret

00000694 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     694:	f7010113          	addi	sp,sp,-144
     698:	08112623          	sw	ra,140(sp)
     69c:	08812423          	sw	s0,136(sp)
     6a0:	08912223          	sw	s1,132(sp)
     6a4:	09212023          	sw	s2,128(sp)
     6a8:	07312e23          	sw	s3,124(sp)
     6ac:	07412c23          	sw	s4,120(sp)
     6b0:	07512a23          	sw	s5,116(sp)
     6b4:	07612823          	sw	s6,112(sp)
     6b8:	07712623          	sw	s7,108(sp)
     6bc:	07812423          	sw	s8,104(sp)
     6c0:	07912223          	sw	s9,100(sp)
     6c4:	07a12023          	sw	s10,96(sp)
     6c8:	05b12e23          	sw	s11,92(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     6cc:	02d010ef          	jal	1ef8 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     6d0:	000055b7          	lui	a1,0x5
     6d4:	00000613          	li	a2,0
     6d8:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2098>
     6dc:	fff50537          	lui	a0,0xfff50
     6e0:	0cd010ef          	jal	1fac <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     6e4:	00100793          	li	a5,1
     6e8:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     6ec:	80003737          	lui	a4,0x80003
     6f0:	00001637          	lui	a2,0x1
     6f4:	50870c13          	addi	s8,a4,1288 # 80003508 <buf0>
     6f8:	80160613          	addi	a2,a2,-2047 # 801 <main+0x16d>
     6fc:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     700:	00196537          	lui	a0,0x196
     704:	3c6ef5b7          	lui	a1,0x3c6ef
     708:	00cc0633          	add	a2,s8,a2
     70c:	50870713          	addi	a4,a4,1288
     710:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     714:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     718:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     71c:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     720:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     724:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     728:	0187d693          	srli	a3,a5,0x18
     72c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     730:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     734:	fee614e3          	bne	a2,a4,71c <main+0x88>
     738:	800009b7          	lui	s3,0x80000
     73c:	41498c93          	addi	s9,s3,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     740:	001965b7          	lui	a1,0x196
     744:	3c6ef637          	lui	a2,0x3c6ef
     748:	020c8513          	addi	a0,s9,32
    for (uint32_t i = 0; i < count; ++i)
     74c:	41498713          	addi	a4,s3,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     750:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     754:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     758:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     75c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     760:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     764:	0187d693          	srli	a3,a5,0x18
     768:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     76c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     770:	fee514e3          	bne	a0,a4,758 <main+0xc4>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     774:	04c10513          	addi	a0,sp,76
     778:	04f12623          	sw	a5,76(sp)
     77c:	e69ff0ef          	jal	5e4 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     780:	0ec18413          	addi	s0,gp,236 # 800008ec <q_bias>
     784:	0e018b93          	addi	s7,gp,224 # 800008e0 <q_mult>
     788:	0d418b13          	addi	s6,gp,212 # 800008d4 <q_shift>
     78c:	0e01ae03          	lw	t3,224(gp) # 800008e0 <q_mult>
     790:	004ba303          	lw	t1,4(s7)
     794:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     798:	0ec1af03          	lw	t5,236(gp) # 800008ec <q_bias>
     79c:	00442e83          	lw	t4,4(s0)
     7a0:	004b2683          	lw	a3,4(s6)
     7a4:	80000537          	lui	a0,0x80000
     7a8:	04c12783          	lw	a5,76(sp)
     7ac:	00050713          	mv	a4,a0
     7b0:	00050a13          	mv	s4,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7b4:	001965b7          	lui	a1,0x196
     7b8:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7bc:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7c0:	01e52023          	sw	t5,0(a0) # 80000000 <min_qparams.0>
     7c4:	01c72623          	sw	t3,12(a4)
     7c8:	00672823          	sw	t1,16(a4)
     7cc:	01072c23          	sw	a6,24(a4)
     7d0:	00050a93          	mv	s5,a0
     7d4:	01d72223          	sw	t4,4(a4)
     7d8:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     7dc:	080c8813          	addi	a6,s9,128
     7e0:	048a0e13          	addi	t3,s4,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7e4:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7e8:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     7ec:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7f0:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     7f4:	fc080713          	addi	a4,a6,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7f8:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     7fc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     800:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     804:	0187d693          	srli	a3,a5,0x18
     808:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     80c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     810:	fee814e3          	bne	a6,a4,7f8 <main+0x164>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     814:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     818:	02450513          	addi	a0,a0,36
     81c:	04080813          	addi	a6,a6,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     820:	00c787b3          	add	a5,a5,a2
     824:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     828:	0147d793          	srli	a5,a5,0x14
     82c:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     830:	00f52023          	sw	a5,0(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     834:	00c70733          	add	a4,a4,a2
     838:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     83c:	00677733          	and	a4,a4,t1
     840:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     844:	00e52623          	sw	a4,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     848:	00c787b3          	add	a5,a5,a2
     84c:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     850:	0187d793          	srli	a5,a5,0x18
     854:	0077f793          	andi	a5,a5,7
     858:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     85c:	00f52c23          	sw	a5,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     860:	00c707b3          	add	a5,a4,a2
     864:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     868:	0147d793          	srli	a5,a5,0x14
     86c:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     870:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     874:	00c70733          	add	a4,a4,a2
     878:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     87c:	00677733          	and	a4,a4,t1
     880:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     884:	00e52823          	sw	a4,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     888:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     88c:	0187d713          	srli	a4,a5,0x18
     890:	00777713          	andi	a4,a4,7
     894:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     898:	00e52e23          	sw	a4,28(a0)
        for (uint32_t k = 0; k < 2U; ++k) {
     89c:	f4ae1ce3          	bne	t3,a0,7f4 <main+0x160>
     8a0:	100c8c93          	addi	s9,s9,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8a4:	001966b7          	lui	a3,0x196
     8a8:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8ac:	40000fb7          	lui	t6,0x40000
     8b0:	80000f37          	lui	t5,0x80000
        for (uint32_t k = 0; k < 2U; ++k) {
     8b4:	00300093          	li	ra,3
     8b8:	01912623          	sw	s9,12(sp)
     8bc:	000c8593          	mv	a1,s9
     8c0:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8c4:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     8c8:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8cc:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     8d0:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     8d4:	01300d93          	li	s11,19
     8d8:	00008c93          	mv	s9,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8dc:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8e0:	00058513          	mv	a0,a1
     8e4:	000f0393          	mv	t2,t5
     8e8:	00200093          	li	ra,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8ec:	00e787b3          	add	a5,a5,a4
     8f0:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8f4:	0147d793          	srli	a5,a5,0x14
     8f8:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8fc:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     900:	00e60633          	add	a2,a2,a4
     904:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     908:	00567633          	and	a2,a2,t0
     90c:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     910:	00cf2623          	sw	a2,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     914:	00e787b3          	add	a5,a5,a4
     918:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     91c:	0187d793          	srli	a5,a5,0x18
     920:	0077f793          	andi	a5,a5,7
     924:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     928:	00ff2c23          	sw	a5,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     92c:	00e607b3          	add	a5,a2,a4
     930:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     934:	0147d793          	srli	a5,a5,0x14
     938:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     93c:	00ff2223          	sw	a5,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     940:	00e60633          	add	a2,a2,a4
     944:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     948:	00567633          	and	a2,a2,t0
     94c:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     950:	00cf2823          	sw	a2,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     954:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     958:	0187d613          	srli	a2,a5,0x18
     95c:	00767613          	andi	a2,a2,7
     960:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     964:	00cf2e23          	sw	a2,28(t5)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     968:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     96c:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     970:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     974:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     978:	0187d813          	srli	a6,a5,0x18
     97c:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     980:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     984:	fec514e3          	bne	a0,a2,96c <main+0x2d8>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     988:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     98c:	02438393          	addi	t2,t2,36
     990:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     994:	00ee0e33          	add	t3,t3,a4
     998:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     99c:	014e5e13          	srli	t3,t3,0x14
     9a0:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9a4:	01c3a023          	sw	t3,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9a8:	00e30333          	add	t1,t1,a4
     9ac:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9b0:	00537333          	and	t1,t1,t0
     9b4:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9b8:	0063a623          	sw	t1,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9bc:	00e787b3          	add	a5,a5,a4
     9c0:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9c4:	0187d613          	srli	a2,a5,0x18
     9c8:	00767613          	andi	a2,a2,7
     9cc:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9d0:	00c3ac23          	sw	a2,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9d4:	00e888b3          	add	a7,a7,a4
     9d8:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9dc:	0148d893          	srli	a7,a7,0x14
     9e0:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9e4:	0113a223          	sw	a7,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9e8:	00e80833          	add	a6,a6,a4
     9ec:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9f0:	00587833          	and	a6,a6,t0
     9f4:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9f8:	0103a823          	sw	a6,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9fc:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a00:	0187de93          	srli	t4,a5,0x18
     a04:	007efe93          	andi	t4,t4,7
     a08:	005e8e93          	addi	t4,t4,5 # 7f0005 <__neorv32_ram_size+0x7e0005>
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a0c:	01d3ae23          	sw	t4,28(t2)
            for (uint32_t k = 0; k < 2U; ++k) {
     a10:	01a08663          	beq	ra,s10,a1c <main+0x388>
     a14:	00100093          	li	ra,1
     a18:	f51ff06f          	j	968 <main+0x2d4>
     a1c:	002c8c93          	addi	s9,s9,2
        for (uint32_t b = 0; b < 8U; ++b) {
     a20:	06cf0f13          	addi	t5,t5,108
     a24:	08058593          	addi	a1,a1,128
     a28:	ebbc9ae3          	bne	s9,s11,8dc <main+0x248>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     a2c:	04c10513          	addi	a0,sp,76
     a30:	01c42023          	sw	t3,0(s0)
     a34:	006ba023          	sw	t1,0(s7)
     a38:	00cb2023          	sw	a2,0(s6)
     a3c:	01142223          	sw	a7,4(s0)
     a40:	010ba223          	sw	a6,4(s7)
     a44:	04f12623          	sw	a5,76(sp)
     a48:	01db2223          	sw	t4,4(s6)
     a4c:	b99ff0ef          	jal	5e4 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a50:	004b2683          	lw	a3,4(s6)
     a54:	0ec1ae83          	lw	t4,236(gp) # 800008ec <q_bias>
     a58:	00442e03          	lw	t3,4(s0)
     a5c:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
     a60:	004ba883          	lw	a7,4(s7)
     a64:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     a68:	80001737          	lui	a4,0x80001
     a6c:	00001537          	lui	a0,0x1
     a70:	04c12783          	lw	a5,76(sp)
     a74:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x572>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a78:	00196637          	lui	a2,0x196
     a7c:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a80:	3edaa423          	sw	a3,1000(s5)
     a84:	8f870693          	addi	a3,a4,-1800 # 800008f8 <w_buf>
     a88:	3ddaa623          	sw	t4,972(s5)
     a8c:	3dcaa823          	sw	t3,976(s5)
     a90:	3c6aac23          	sw	t1,984(s5)
     a94:	3d1aae23          	sw	a7,988(s5)
     a98:	3f0aa223          	sw	a6,996(s5)
     a9c:	00a68533          	add	a0,a3,a0
     aa0:	8f870713          	addi	a4,a4,-1800
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aa4:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     aa8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     aac:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     ab0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ab4:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     ab8:	0187d693          	srli	a3,a5,0x18
     abc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     ac0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     ac4:	fee514e3          	bne	a0,a4,aac <main+0x418>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ac8:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     acc:	40000737          	lui	a4,0x40000
     ad0:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ad4:	00b787b3          	add	a5,a5,a1
     ad8:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     adc:	0147d793          	srli	a5,a5,0x14
     ae0:	80078793          	addi	a5,a5,-2048
     ae4:	00f42023          	sw	a5,0(s0)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ae8:	3efaa823          	sw	a5,1008(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aec:	00b50533          	add	a0,a0,a1
     af0:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     af4:	00d57533          	and	a0,a0,a3
     af8:	00e56533          	or	a0,a0,a4
     afc:	00aba023          	sw	a0,0(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b00:	3eaaae23          	sw	a0,1020(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b04:	00b787b3          	add	a5,a5,a1
     b08:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b0c:	0187d793          	srli	a5,a5,0x18
     b10:	0077f793          	andi	a5,a5,7
     b14:	00578793          	addi	a5,a5,5
     b18:	00fb2023          	sw	a5,0(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b1c:	40faa423          	sw	a5,1032(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b20:	00b507b3          	add	a5,a0,a1
     b24:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b28:	0147d793          	srli	a5,a5,0x14
     b2c:	80078793          	addi	a5,a5,-2048
     b30:	00f42223          	sw	a5,4(s0)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b34:	3efaaa23          	sw	a5,1012(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b38:	00b50533          	add	a0,a0,a1
     b3c:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b40:	00d57533          	and	a0,a0,a3
     b44:	00e56533          	or	a0,a0,a4
     b48:	00aba223          	sw	a0,4(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b4c:	40aaa023          	sw	a0,1024(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b50:	00b787b3          	add	a5,a5,a1
     b54:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b58:	0187d793          	srli	a5,a5,0x18
     b5c:	0077f793          	andi	a5,a5,7
     b60:	00578793          	addi	a5,a5,5
     b64:	00fb2223          	sw	a5,4(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b68:	40faa623          	sw	a5,1036(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b6c:	00b507b3          	add	a5,a0,a1
     b70:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b74:	0147d793          	srli	a5,a5,0x14
     b78:	80078793          	addi	a5,a5,-2048
     b7c:	00f42423          	sw	a5,8(s0)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b80:	3efaac23          	sw	a5,1016(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b84:	00b50533          	add	a0,a0,a1
     b88:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b8c:	00d57533          	and	a0,a0,a3
     b90:	00e56733          	or	a4,a0,a4
     b94:	00eba423          	sw	a4,8(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b98:	40eaa223          	sw	a4,1028(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b9c:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ba0:	0187d713          	srli	a4,a5,0x18
     ba4:	00777713          	andi	a4,a4,7
     ba8:	00570713          	addi	a4,a4,5
     bac:	00eb2423          	sw	a4,8(s6)
    for (uint32_t c = 0; c < ch; ++c) {
     bb0:	04f12623          	sw	a5,76(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     bb4:	40eaa823          	sw	a4,1040(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     bb8:	b00027f3          	csrr	a5,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     bbc:	000aa683          	lw	a3,0(s5)
     bc0:	00caa803          	lw	a6,12(s5)
     bc4:	018aa503          	lw	a0,24(s5)
     bc8:	010aa603          	lw	a2,16(s5)
     bcc:	004aa583          	lw	a1,4(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     bd0:	02f12c23          	sw	a5,56(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     bd4:	00802737          	lui	a4,0x802
    LOAD_MIN_QP(qi, 2U); ++qi;
     bd8:	01caa783          	lw	a5,28(s5)
     bdc:	0f01a023          	sw	a6,224(gp) # 800008e0 <q_mult>
     be0:	0ca1aa23          	sw	a0,212(gp) # 800008d4 <q_shift>
     be4:	00d42023          	sw	a3,0(s0)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     be8:	f0000cb7          	lui	s9,0xf0000
     bec:	f0870713          	addi	a4,a4,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
     bf0:	00eca623          	sw	a4,12(s9) # f000000c <__crt0_stack_top+0x6fff000c>
    LOAD_MIN_QP(qi, 2U); ++qi;
     bf4:	00b42223          	sw	a1,4(s0)
     bf8:	00cba223          	sw	a2,4(s7)
     bfc:	00fb2223          	sw	a5,4(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c00:	f0000337          	lui	t1,0xf0000
     c04:	40d32023          	sw	a3,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c08:	000ba683          	lw	a3,0(s7)
     c0c:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c10:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c14:	44d8a023          	sw	a3,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c18:	000b2683          	lw	a3,0(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c1c:	f0000837          	lui	a6,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c20:	40f007b3          	neg	a5,a5
     c24:	40d006b3          	neg	a3,a3
     c28:	48d72023          	sw	a3,1152(a4) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c2c:	40b82223          	sw	a1,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c30:	f00006b7          	lui	a3,0xf0000
     c34:	44c6a223          	sw	a2,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c38:	f0000737          	lui	a4,0xf0000
     c3c:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     c40:	007f07b7          	lui	a5,0x7f0
     c44:	4cfca023          	sw	a5,1216(s9)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     c48:	00800613          	li	a2,8
     c4c:	41498593          	addi	a1,s3,1044
     c50:	f0001537          	lui	a0,0xf0001
     c54:	d6cff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     c58:	0ff0000f          	fence
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     c5c:	80002db7          	lui	s11,0x80002
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     c60:	018ca823          	sw	s8,16(s9)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     c64:	504d8d13          	addi	s10,s11,1284 # 80002504 <buf1>
        if (need_end > len_in) need_end = len_in;
     c68:	00001537          	lui	a0,0x1
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     c6c:	000018b7          	lui	a7,0x1
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     c70:	504d8993          	addi	s3,s11,1284
     c74:	01acaa23          	sw	s10,20(s9)
    uint32_t pushed_steps = 0;
     c78:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     c7c:	00000613          	li	a2,0
        if (need_end > len_in) need_end = len_in;
     c80:	80150513          	addi	a0,a0,-2047 # 801 <main+0x16d>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     c84:	02000e13          	li	t3,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     c88:	f00006b7          	lui	a3,0xf0000
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     c8c:	82088893          	addi	a7,a7,-2016 # 820 <main+0x18c>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
     c90:	02860793          	addi	a5,a2,40
        if (need_end > len_in) need_end = len_in;
     c94:	00f57463          	bgeu	a0,a5,c9c <main+0x608>
     c98:	00050793          	mv	a5,a0
        if (pushed_steps < need_end) {
     c9c:	00000813          	li	a6,0
     ca0:	00f5fe63          	bgeu	a1,a5,cbc <main+0x628>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ca4:	00378793          	addi	a5,a5,3 # 7f0003 <__neorv32_ram_size+0x7e0003>
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     ca8:	0025d593          	srli	a1,a1,0x2
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     cac:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
     cb0:	40b80833          	sub	a6,a6,a1
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     cb4:	01481813          	slli	a6,a6,0x14
            pushed_steps = (need_words << 2) / c_in;
     cb8:	ffc7f593          	andi	a1,a5,-4
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     cbc:	40c507b3          	sub	a5,a0,a2
     cc0:	00fe7463          	bgeu	t3,a5,cc8 <main+0x634>
     cc4:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     cc8:	00861713          	slli	a4,a2,0x8
     ccc:	01076733          	or	a4,a4,a6
     cd0:	01a79793          	slli	a5,a5,0x1a
     cd4:	00e7e7b3          	or	a5,a5,a4
     cd8:	0077e793          	ori	a5,a5,7
     cdc:	00001737          	lui	a4,0x1
     ce0:	00f6a023          	sw	a5,0(a3) # f0000000 <__crt0_stack_top+0x6fff0000>
     ce4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x16c>
     ce8:	0080006f          	j	cf0 <main+0x65c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     cec:	5c070463          	beqz	a4,12b4 <main+0xc20>
            status = regs[REG_STATUS];
     cf0:	0046a783          	lw	a5,4(a3)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     cf4:	fff70713          	addi	a4,a4,-1
     cf8:	0017f793          	andi	a5,a5,1
     cfc:	fe0788e3          	beqz	a5,cec <main+0x658>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d00:	02060613          	addi	a2,a2,32
     d04:	f91616e3          	bne	a2,a7,c90 <main+0x5fc>
    __asm__ volatile ("fence" ::: "memory");
     d08:	0ff0000f          	fence
        regs[REG_VEC_PCFG] = 1U;
     d0c:	00100793          	li	a5,1
     d10:	10f6a423          	sw	a5,264(a3)
            out->words[ow] = regs[reg_out];
     d14:	f00005b7          	lui	a1,0xf0000
        regs[REG_VEC_PCFG] = 1U;
     d18:	800017b7          	lui	a5,0x80001
     d1c:	00001537          	lui	a0,0x1
     d20:	50078713          	addi	a4,a5,1280 # 80001500 <buf_skip>
     d24:	00ad0533          	add	a0,s10,a0
     d28:	000d0793          	mv	a5,s10
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     d2c:	f00006b7          	lui	a3,0xf0000
            out->words[ow] = regs[reg_out];
     d30:	10c58593          	addi	a1,a1,268 # f000010c <__crt0_stack_top+0x6fff010c>
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     d34:	0007a603          	lw	a2,0(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     d38:	00878793          	addi	a5,a5,8
     d3c:	00470713          	addi	a4,a4,4
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     d40:	10c6a623          	sw	a2,268(a3) # f000010c <__crt0_stack_top+0x6fff010c>
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
     d44:	ffc7a603          	lw	a2,-4(a5)
     d48:	10c6a623          	sw	a2,268(a3)
            out->words[ow] = regs[reg_out];
     d4c:	0005a603          	lw	a2,0(a1)
     d50:	fec72e23          	sw	a2,-4(a4)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     d54:	fef510e3          	bne	a0,a5,d34 <main+0x6a0>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     d58:	80003737          	lui	a4,0x80003
     d5c:	50470713          	addi	a4,a4,1284 # 80003504 <buf1+0x1000>
     d60:	00075e03          	lhu	t3,0(a4)
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     d64:	028aae83          	lw	t4,40(s5)
     d68:	030aaf03          	lw	t5,48(s5)
     d6c:	034aaf83          	lw	t6,52(s5)
     d70:	03caa283          	lw	t0,60(s5)
     d74:	040aa383          	lw	t2,64(s5)
     d78:	024aa883          	lw	a7,36(s5)
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     d7c:	80001737          	lui	a4,0x80001
     d80:	000017b7          	lui	a5,0x1
     d84:	50070713          	addi	a4,a4,1280 # 80001500 <buf_skip>
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d88:	000016b7          	lui	a3,0x1
     d8c:	80003637          	lui	a2,0x80003
     d90:	800005b7          	lui	a1,0x80000
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     d94:	00f70cb3          	add	s9,a4,a5
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d98:	00000793          	li	a5,0
     d9c:	00100713          	li	a4,1
     da0:	80168693          	addi	a3,a3,-2047 # 801 <main+0x16d>
     da4:	50860613          	addi	a2,a2,1288 # 80003508 <buf0>
     da8:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     dac:	504d8513          	addi	a0,s11,1284
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     db0:	81cc9023          	sh	t3,-2048(s9)
    LOAD_MIN_QP(qi, 2U); ++qi;
     db4:	0f11a623          	sw	a7,236(gp) # 800008ec <q_bias>
     db8:	01d42223          	sw	t4,4(s0)
     dbc:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     dc0:	01fba223          	sw	t6,4(s7)
     dc4:	0c51aa23          	sw	t0,212(gp) # 800008d4 <q_shift>
     dc8:	007b2223          	sw	t2,4(s6)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     dcc:	e3cff0ef          	jal	408 <conv1d_hw_min.constprop.0>
     dd0:	4e051a63          	bnez	a0,12c4 <main+0xc30>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     dd4:	04caa883          	lw	a7,76(s5)
     dd8:	054aae83          	lw	t4,84(s5)
     ddc:	058aaf03          	lw	t5,88(s5)
     de0:	060aaf83          	lw	t6,96(s5)
     de4:	064aa283          	lw	t0,100(s5)
     de8:	048aae03          	lw	t3,72(s5)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     dec:	000016b7          	lui	a3,0x1
     df0:	80003537          	lui	a0,0x80003
     df4:	f8000793          	li	a5,-128
     df8:	00200713          	li	a4,2
     dfc:	80168693          	addi	a3,a3,-2047 # 801 <main+0x16d>
     e00:	504d8613          	addi	a2,s11,1284
     e04:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
     e08:	50850513          	addi	a0,a0,1288 # 80003508 <buf0>
    LOAD_MIN_QP(qi, 2U); ++qi;
     e0c:	01142223          	sw	a7,4(s0)
     e10:	0fc1a623          	sw	t3,236(gp) # 800008ec <q_bias>
     e14:	0fd1a023          	sw	t4,224(gp) # 800008e0 <q_mult>
     e18:	01eba223          	sw	t5,4(s7)
     e1c:	0df1aa23          	sw	t6,212(gp) # 800008d4 <q_shift>
     e20:	005b2223          	sw	t0,4(s6)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     e24:	de4ff0ef          	jal	408 <conv1d_hw_min.constprop.0>
     e28:	00050893          	mv	a7,a0
     e2c:	48051c63          	bnez	a0,12c4 <main+0xc30>
     e30:	000017b7          	lui	a5,0x1
     e34:	80078793          	addi	a5,a5,-2048 # 800 <main+0x16c>
     e38:	00fd0333          	add	t1,s10,a5
     e3c:	800017b7          	lui	a5,0x80001
     e40:	50078713          	addi	a4,a5,1280 # 80001500 <buf_skip>
        regs[REG_VEC_A] = a->words[w];
     e44:	f00007b7          	lui	a5,0xf0000
     e48:	0009a683          	lw	a3,0(s3)
    for (uint32_t w = 0; w < full_words; ++w) {
     e4c:	00470713          	addi	a4,a4,4
     e50:	004c0c13          	addi	s8,s8,4
        regs[REG_VEC_A] = a->words[w];
     e54:	10d7a023          	sw	a3,256(a5) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
     e58:	ffc72683          	lw	a3,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
     e5c:	00498993          	addi	s3,s3,4
        regs[REG_VEC_B] = b->words[w];
     e60:	10d7a223          	sw	a3,260(a5)
        out->words[w] = regs[REG_VEC_B];
     e64:	1047a683          	lw	a3,260(a5)
     e68:	fedc2e23          	sw	a3,-4(s8)
    for (uint32_t w = 0; w < full_words; ++w) {
     e6c:	fd331ee3          	bne	t1,s3,e48 <main+0x7b4>
        regs[REG_VEC_A] = a->words[full_words];
     e70:	80003737          	lui	a4,0x80003
     e74:	50470713          	addi	a4,a4,1284 # 80003504 <buf1+0x1000>
     e78:	80072683          	lw	a3,-2048(a4)
        regs[REG_VEC_B] = b->words[full_words];
     e7c:	800ca703          	lw	a4,-2048(s9)
            pushed_steps = (need_words << 2) / c_in;
     e80:	80000cb7          	lui	s9,0x80000
        regs[REG_VEC_A] = a->words[full_words];
     e84:	10d7a023          	sw	a3,256(a5)
        regs[REG_VEC_B] = b->words[full_words];
     e88:	10e7a223          	sw	a4,260(a5)
        const uint32_t v = regs[REG_VEC_B];
     e8c:	1047a703          	lw	a4,260(a5)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     e90:	800036b7          	lui	a3,0x80003
     e94:	50868613          	addi	a2,a3,1288 # 80003508 <buf0>
     e98:	000017b7          	lui	a5,0x1
     e9c:	00f607b3          	add	a5,a2,a5
            pushed_steps = (need_words << 2) / c_in;
     ea0:	ffec8c93          	addi	s9,s9,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ea4:	00001e37          	lui	t3,0x1
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ea8:	f00003b7          	lui	t2,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     eac:	f00000b7          	lui	ra,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     eb0:	f0000537          	lui	a0,0xf0000
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     eb4:	80e79023          	sh	a4,-2048(a5) # 800 <main+0x16c>
     eb8:	00300793          	li	a5,3
     ebc:	50868d13          	addi	s10,a3,1288
     ec0:	40100993          	li	s3,1025
     ec4:	00f12a23          	sw	a5,20(sp)
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     ec8:	00200693          	li	a3,2
     ecc:	000c8793          	mv	a5,s9
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ed0:	f09e0e13          	addi	t3,t3,-247 # f09 <main+0x875>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ed4:	40038393          	addi	t2,t2,1024 # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ed8:	44008093          	addi	ra,ra,1088 # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     edc:	48050513          	addi	a0,a0,1152 # f0000480 <__crt0_stack_top+0x6fff0480>
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
     ee0:	504d8c13          	addi	s8,s11,1284
     ee4:	000d0c93          	mv	s9,s10
     ee8:	02012623          	sw	zero,44(sp)
     eec:	000a0d13          	mv	s10,s4
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ef0:	f0000db7          	lui	s11,0xf0000
     ef4:	00098a13          	mv	s4,s3
     ef8:	00d12823          	sw	a3,16(sp)
     efc:	03112e23          	sw	a7,60(sp)
     f00:	03c12a23          	sw	t3,52(sp)
     f04:	00712c23          	sw	t2,24(sp)
     f08:	00112e23          	sw	ra,28(sp)
     f0c:	02a12023          	sw	a0,32(sp)
     f10:	00078993          	mv	s3,a5
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
     f14:	800017b7          	lui	a5,0x80001
     f18:	000a0613          	mv	a2,s4
     f1c:	50078593          	addi	a1,a5,1280 # 80001500 <buf_skip>
     f20:	000c8513          	mv	a0,s9
     f24:	04300713          	li	a4,67
     f28:	abcff0ef          	jal	1e4 <pool_2ch_mmio_min.constprop.0>
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     f2c:	06cd2f83          	lw	t6,108(s10)
     f30:	070d2f03          	lw	t5,112(s10)
     f34:	078d2883          	lw	a7,120(s10)
     f38:	07cd2683          	lw	a3,124(s10)
     f3c:	084d2703          	lw	a4,132(s10)
     f40:	088d2783          	lw	a5,136(s10)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
     f44:	000a0613          	mv	a2,s4
     f48:	000c0593          	mv	a1,s8
     f4c:	000c8513          	mv	a0,s9
        LOAD_MIN_QP(qi, 2U); ++qi;
     f50:	0ff1a623          	sw	t6,236(gp) # 800008ec <q_bias>
     f54:	01e42223          	sw	t5,4(s0)
     f58:	0f11a023          	sw	a7,224(gp) # 800008e0 <q_mult>
     f5c:	00dba223          	sw	a3,4(s7)
     f60:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
     f64:	00fb2223          	sw	a5,4(s6)
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
     f68:	ba8ff0ef          	jal	310 <preact_relu_mmio_min.constprop.0>
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     f6c:	0a8d2603          	lw	a2,168(s10)
     f70:	090d2683          	lw	a3,144(s10)
     f74:	09cd2583          	lw	a1,156(s10)
     f78:	0acd2783          	lw	a5,172(s10)
     f7c:	0a0d2503          	lw	a0,160(s10)
     f80:	094d2883          	lw	a7,148(s10)
     f84:	0cc1aa23          	sw	a2,212(gp) # 800008d4 <q_shift>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f88:	03412603          	lw	a2,52(sp)
     f8c:	00ca1713          	slli	a4,s4,0xc
        LOAD_MIN_QP(qi, 2U); ++qi;
     f90:	0eb1a023          	sw	a1,224(gp) # 800008e0 <q_mult>
     f94:	00d42023          	sw	a3,0(s0)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     f98:	00c76733          	or	a4,a4,a2
     f9c:	00eda623          	sw	a4,12(s11) # f000000c <__crt0_stack_top+0x6fff000c>
     fa0:	02e12223          	sw	a4,36(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     fa4:	01812703          	lw	a4,24(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     fa8:	00aba223          	sw	a0,4(s7)
     fac:	00fb2223          	sw	a5,4(s6)
     fb0:	01142223          	sw	a7,4(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     fb4:	00d72023          	sw	a3,0(a4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     fb8:	000ba603          	lw	a2,0(s7)
     fbc:	01c12703          	lw	a4,28(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     fc0:	f00006b7          	lui	a3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     fc4:	40f007b3          	neg	a5,a5
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     fc8:	00c72023          	sw	a2,0(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     fcc:	000b2583          	lw	a1,0(s6)
     fd0:	02012703          	lw	a4,32(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     fd4:	f0000637          	lui	a2,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     fd8:	40b005b3          	neg	a1,a1
     fdc:	00b72023          	sw	a1,0(a4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     fe0:	4116a223          	sw	a7,1028(a3) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     fe4:	44a62223          	sw	a0,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     fe8:	f00006b7          	lui	a3,0xf0000
     fec:	48f6a223          	sw	a5,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     ff0:	007f07b7          	lui	a5,0x7f0
     ff4:	4cfda023          	sw	a5,1216(s11)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     ff8:	00c12783          	lw	a5,12(sp)
     ffc:	01000613          	li	a2,16
    1000:	f0001537          	lui	a0,0xf0001
    1004:	fc078593          	addi	a1,a5,-64 # 7effc0 <__neorv32_ram_size+0x7dffc0>
    1008:	9b8ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
    100c:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
    1010:	02412703          	lw	a4,36(sp)
    1014:	018da823          	sw	s8,16(s11)
    1018:	000c0893          	mv	a7,s8
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
    101c:	019daa23          	sw	s9,20(s11)
    uint32_t pushed_steps = 0;
    1020:	00000613          	li	a2,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1024:	00000693          	li	a3,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1028:	02000593          	li	a1,32
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
    102c:	02868793          	addi	a5,a3,40
        if (need_end > len_in) need_end = len_in;
    1030:	00fa7463          	bgeu	s4,a5,1038 <main+0x9a4>
    1034:	000a0793          	mv	a5,s4
        if (pushed_steps < need_end) {
    1038:	00000813          	li	a6,0
    103c:	02f67263          	bgeu	a2,a5,1060 <main+0x9cc>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1040:	00179793          	slli	a5,a5,0x1
    1044:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1048:	00165613          	srli	a2,a2,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    104c:	0027d813          	srli	a6,a5,0x2
            input_words = need_words - start_word;
    1050:	40c80833          	sub	a6,a6,a2
            pushed_steps = (need_words << 2) / c_in;
    1054:	0017d793          	srli	a5,a5,0x1
    1058:	0137f633          	and	a2,a5,s3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    105c:	01481813          	slli	a6,a6,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1060:	40da07b3          	sub	a5,s4,a3
    1064:	00f5f463          	bgeu	a1,a5,106c <main+0x9d8>
    1068:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    106c:	00869513          	slli	a0,a3,0x8
    1070:	01056533          	or	a0,a0,a6
    1074:	01a79793          	slli	a5,a5,0x1a
    1078:	00a7e7b3          	or	a5,a5,a0
    107c:	0077e793          	ori	a5,a5,7
    1080:	00001537          	lui	a0,0x1
    1084:	00fda023          	sw	a5,0(s11)
    1088:	80050513          	addi	a0,a0,-2048 # 800 <main+0x16c>
    108c:	0080006f          	j	1094 <main+0xa00>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1090:	22050a63          	beqz	a0,12c4 <main+0xc30>
            status = regs[REG_STATUS];
    1094:	004da783          	lw	a5,4(s11)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1098:	fff50513          	addi	a0,a0,-1
    109c:	0017f793          	andi	a5,a5,1
    10a0:	fe0788e3          	beqz	a5,1090 <main+0x9fc>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    10a4:	02068693          	addi	a3,a3,32
    10a8:	f946e2e3          	bltu	a3,s4,102c <main+0x998>
    10ac:	03112423          	sw	a7,40(sp)
    __asm__ volatile ("fence" ::: "memory");
    10b0:	0ff0000f          	fence
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
    10b4:	0b4d2683          	lw	a3,180(s10)
    10b8:	0ccd2603          	lw	a2,204(s10)
    10bc:	0c0d2f03          	lw	t5,192(s10)
    10c0:	0d0d2783          	lw	a5,208(s10)
    10c4:	0c4d2583          	lw	a1,196(s10)
    10c8:	0b8d2503          	lw	a0,184(s10)
    10cc:	0cc1aa23          	sw	a2,212(gp) # 800008d4 <q_shift>
    10d0:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
    10d4:	00d42023          	sw	a3,0(s0)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    10d8:	00eda623          	sw	a4,12(s11)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    10dc:	01812703          	lw	a4,24(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
    10e0:	00a42223          	sw	a0,4(s0)
    10e4:	00bba223          	sw	a1,4(s7)
    10e8:	00fb2223          	sw	a5,4(s6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    10ec:	00d72023          	sw	a3,0(a4)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    10f0:	000ba683          	lw	a3,0(s7)
    10f4:	01c12603          	lw	a2,28(sp)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    10f8:	02012803          	lw	a6,32(sp)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    10fc:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1100:	00d62023          	sw	a3,0(a2)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1104:	000b2603          	lw	a2,0(s6)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1108:	f00006b7          	lui	a3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    110c:	40f007b3          	neg	a5,a5
    1110:	40c00633          	neg	a2,a2
    1114:	00c82023          	sw	a2,0(a6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1118:	40a72223          	sw	a0,1028(a4) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    111c:	44b6a223          	sw	a1,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1120:	f0000737          	lui	a4,0xf0000
    1124:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1128:	007f87b7          	lui	a5,0x7f8
    112c:	4cfda023          	sw	a5,1216(s11)
        LOAD_MIN_QP(qi, 2U); ++qi;
    1130:	01412783          	lw	a5,20(sp)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    1134:	00c12583          	lw	a1,12(sp)
    1138:	01000613          	li	a2,16
        LOAD_MIN_QP(qi, 2U); ++qi;
    113c:	00378793          	addi	a5,a5,3 # 7f8003 <__neorv32_ram_size+0x7e8003>
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    1140:	f0001537          	lui	a0,0xf0001
        LOAD_MIN_QP(qi, 2U); ++qi;
    1144:	02f12223          	sw	a5,36(sp)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    1148:	878ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
    114c:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
    1150:	02812883          	lw	a7,40(sp)
    1154:	019da823          	sw	s9,16(s11)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
    1158:	018daa23          	sw	s8,20(s11)
    uint32_t pushed_steps = 0;
    115c:	00000613          	li	a2,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1160:	00000693          	li	a3,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    1164:	02000593          	li	a1,32
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
    1168:	02868793          	addi	a5,a3,40
        if (need_end > len_in) need_end = len_in;
    116c:	00fa7463          	bgeu	s4,a5,1174 <main+0xae0>
    1170:	000a0793          	mv	a5,s4
        if (pushed_steps < need_end) {
    1174:	00000513          	li	a0,0
    1178:	02f67263          	bgeu	a2,a5,119c <main+0xb08>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    117c:	00179793          	slli	a5,a5,0x1
    1180:	00378793          	addi	a5,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1184:	00165613          	srli	a2,a2,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1188:	0027d513          	srli	a0,a5,0x2
            input_words = need_words - start_word;
    118c:	40c50533          	sub	a0,a0,a2
            pushed_steps = (need_words << 2) / c_in;
    1190:	0017d793          	srli	a5,a5,0x1
    1194:	0137f633          	and	a2,a5,s3
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    1198:	01451513          	slli	a0,a0,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
    119c:	40da07b3          	sub	a5,s4,a3
    11a0:	00f5f463          	bgeu	a1,a5,11a8 <main+0xb14>
    11a4:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
    11a8:	00869713          	slli	a4,a3,0x8
    11ac:	00a76733          	or	a4,a4,a0
    11b0:	01a79793          	slli	a5,a5,0x1a
    11b4:	00e7e7b3          	or	a5,a5,a4
    11b8:	0077e793          	ori	a5,a5,7
    11bc:	00001737          	lui	a4,0x1
    11c0:	00fda023          	sw	a5,0(s11)
    11c4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x16c>
    11c8:	0080006f          	j	11d0 <main+0xb3c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    11cc:	0e070c63          	beqz	a4,12c4 <main+0xc30>
            status = regs[REG_STATUS];
    11d0:	004da783          	lw	a5,4(s11)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    11d4:	fff70713          	addi	a4,a4,-1
    11d8:	0017f793          	andi	a5,a5,1
    11dc:	fe0788e3          	beqz	a5,11cc <main+0xb38>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    11e0:	02068693          	addi	a3,a3,32
    11e4:	f946e2e3          	bltu	a3,s4,1168 <main+0xad4>
    11e8:	03112823          	sw	a7,48(sp)
    11ec:	02f12423          	sw	a5,40(sp)
    __asm__ volatile ("fence" ::: "memory");
    11f0:	0ff0000f          	fence
#endif
        ++wi;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        avgpool_2ch(p_next->bytes, p_main->bytes, cur_len, ds);
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    11f4:	01012683          	lw	a3,16(sp)
    11f8:	04400713          	li	a4,68
    11fc:	000c8593          	mv	a1,s9
    1200:	000a0613          	mv	a2,s4
    1204:	000c0513          	mv	a0,s8
    1208:	fddfe0ef          	jal	1e4 <pool_2ch_mmio_min.constprop.0>
    120c:	800017b7          	lui	a5,0x80001
    1210:	50078693          	addi	a3,a5,1280 # 80001500 <buf_skip>
    1214:	03012883          	lw	a7,48(sp)
    1218:	02812783          	lw	a5,40(sp)
    121c:	400c8593          	addi	a1,s9,1024
    1220:	000c8713          	mv	a4,s9
        regs[REG_VEC_A] = a->words[w];
    1224:	00072603          	lw	a2,0(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    1228:	00468693          	addi	a3,a3,4
    122c:	00488893          	addi	a7,a7,4
        regs[REG_VEC_A] = a->words[w];
    1230:	10cda023          	sw	a2,256(s11)
        regs[REG_VEC_B] = b->words[w];
    1234:	ffc6a603          	lw	a2,-4(a3)
    for (uint32_t w = 0; w < full_words; ++w) {
    1238:	00470713          	addi	a4,a4,4
        regs[REG_VEC_B] = b->words[w];
    123c:	10cda223          	sw	a2,260(s11)
        out->words[w] = regs[REG_VEC_B];
    1240:	104da603          	lw	a2,260(s11)
    1244:	fec8ae23          	sw	a2,-4(a7)
    for (uint32_t w = 0; w < full_words; ++w) {
    1248:	fcb71ee3          	bne	a4,a1,1224 <main+0xb90>
    for (uint32_t b = 0; b < 8U; ++b) {
    124c:	02c12603          	lw	a2,44(sp)
        regs[REG_VEC_B] = b->words[full_words];
    1250:	80001737          	lui	a4,0x80001
        regs[REG_VEC_A] = a->words[full_words];
    1254:	400ca683          	lw	a3,1024(s9)
        regs[REG_VEC_B] = b->words[full_words];
    1258:	50070713          	addi	a4,a4,1280 # 80001500 <buf_skip>
    125c:	40072703          	lw	a4,1024(a4)
    for (uint32_t b = 0; b < 8U; ++b) {
    1260:	00160613          	addi	a2,a2,1
    1264:	02c12623          	sw	a2,44(sp)
        regs[REG_VEC_A] = a->words[full_words];
    1268:	10dda023          	sw	a3,256(s11)
        regs[REG_VEC_B] = b->words[full_words];
    126c:	10eda223          	sw	a4,260(s11)
        const uint32_t v = regs[REG_VEC_B];
    1270:	104da683          	lw	a3,260(s11)
    for (uint32_t b = 0; b < 8U; ++b) {
    1274:	00800713          	li	a4,8
    1278:	06cd0d13          	addi	s10,s10,108
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    127c:	40dc1023          	sh	a3,1024(s8)
    for (uint32_t b = 0; b < 8U; ++b) {
    1280:	00c12683          	lw	a3,12(sp)
    1284:	20100a13          	li	s4,513
    1288:	08068693          	addi	a3,a3,128
    128c:	00d12623          	sw	a3,12(sp)
    1290:	06e60c63          	beq	a2,a4,1308 <main+0xc74>
    1294:	02412683          	lw	a3,36(sp)
    1298:	000c8713          	mv	a4,s9
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    129c:	00f12823          	sw	a5,16(sp)
    12a0:	00d12a23          	sw	a3,20(sp)
    12a4:	000c0c93          	mv	s9,s8
    12a8:	00078693          	mv	a3,a5
    12ac:	00070c13          	mv	s8,a4
    12b0:	c65ff06f          	j	f14 <main+0x880>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
    12b4:	000025b7          	lui	a1,0x2
    12b8:	4e858593          	addi	a1,a1,1256 # 24e8 <__fini_array_end>
    12bc:	fff50537          	lui	a0,0xfff50
    12c0:	160010ef          	jal	2420 <neorv32_uart_printf>
    12c4:	00100893          	li	a7,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    12c8:	08c12083          	lw	ra,140(sp)
    12cc:	08812403          	lw	s0,136(sp)
    12d0:	08412483          	lw	s1,132(sp)
    12d4:	08012903          	lw	s2,128(sp)
    12d8:	07c12983          	lw	s3,124(sp)
    12dc:	07812a03          	lw	s4,120(sp)
    12e0:	07412a83          	lw	s5,116(sp)
    12e4:	07012b03          	lw	s6,112(sp)
    12e8:	06c12b83          	lw	s7,108(sp)
    12ec:	06812c03          	lw	s8,104(sp)
    12f0:	06412c83          	lw	s9,100(sp)
    12f4:	06012d03          	lw	s10,96(sp)
    12f8:	05c12d83          	lw	s11,92(sp)
    12fc:	00088513          	mv	a0,a7
    1300:	09010113          	addi	sp,sp,144
    1304:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
    1308:	02412783          	lw	a5,36(sp)
    130c:	02400993          	li	s3,36
    1310:	03c12883          	lw	a7,60(sp)
    1314:	033787b3          	mul	a5,a5,s3
    preact_relu_mmio_min(regs, p_main, p_next, 513U, 2U);
    1318:	20100613          	li	a2,513
    131c:	000c8593          	mv	a1,s9
    1320:	000c0513          	mv	a0,s8
    LOAD_MIN_QP(qi, 2U); ++qi;
    1324:	01112623          	sw	a7,12(sp)
    1328:	000c8d13          	mv	s10,s9
    132c:	01078713          	addi	a4,a5,16
    1330:	00ea8733          	add	a4,s5,a4
    1334:	00fa87b3          	add	a5,s5,a5
    1338:	0007af03          	lw	t5,0(a5)
    133c:	00c7a303          	lw	t1,12(a5)
    1340:	00872683          	lw	a3,8(a4)
    1344:	0047ae83          	lw	t4,4(a5)
    1348:	0107a803          	lw	a6,16(a5)
    134c:	00c72783          	lw	a5,12(a4)
    1350:	0e61a023          	sw	t1,224(gp) # 800008e0 <q_mult>
    1354:	0cd1aa23          	sw	a3,212(gp) # 800008d4 <q_shift>
    1358:	0fe1a623          	sw	t5,236(gp) # 800008ec <q_bias>
    135c:	01d42223          	sw	t4,4(s0)
    1360:	010ba223          	sw	a6,4(s7)
    1364:	00fb2223          	sw	a5,4(s6)
    preact_relu_mmio_min(regs, p_main, p_next, 513U, 2U);
    1368:	fa9fe0ef          	jal	310 <preact_relu_mmio_min.constprop.0>
    LOAD_MIN_QP(qi, 2U); ++qi;
    136c:	01412783          	lw	a5,20(sp)
    LOAD_MIN_QP(qi, 3U); ++qi;
    1370:	80000737          	lui	a4,0x80000
    1374:	800006b7          	lui	a3,0x80000
    LOAD_MIN_QP(qi, 2U); ++qi;
    1378:	00478793          	addi	a5,a5,4
    137c:	033787b3          	mul	a5,a5,s3
    LOAD_MIN_QP(qi, 3U); ++qi;
    1380:	01868693          	addi	a3,a3,24 # 80000018 <min_qparams.0+0x18>
    1384:	00c70713          	addi	a4,a4,12 # 8000000c <min_qparams.0+0xc>
    for (uint32_t c = 0; c < 3U; ++c) {
    1388:	00c12883          	lw	a7,12(sp)
    138c:	00001337          	lui	t1,0x1
    1390:	04810813          	addi	a6,sp,72
    1394:	0ec18e93          	addi	t4,gp,236 # 800008ec <q_bias>
    1398:	0e018913          	addi	s2,gp,224 # 800008e0 <q_mult>
    139c:	0d418493          	addi	s1,gp,212 # 800008d4 <q_shift>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    13a0:	400003b7          	lui	t2,0x40000
    LOAD_MIN_QP(qi, 3U); ++qi;
    13a4:	00e78733          	add	a4,a5,a4
    13a8:	00fa8ab3          	add	s5,s5,a5
    13ac:	00d787b3          	add	a5,a5,a3
    13b0:	00072503          	lw	a0,0(a4)
    13b4:	000aa283          	lw	t0,0(s5)
    13b8:	004aaf83          	lw	t6,4(s5)
    13bc:	008aaf03          	lw	t5,8(s5)
    13c0:	00472583          	lw	a1,4(a4)
    13c4:	00872603          	lw	a2,8(a4)
    13c8:	0007a683          	lw	a3,0(a5)
    13cc:	0047a703          	lw	a4,4(a5)
    13d0:	0087a783          	lw	a5,8(a5)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    13d4:	07f00093          	li	ra,127
    LOAD_MIN_QP(qi, 3U); ++qi;
    13d8:	00542023          	sw	t0,0(s0)
    13dc:	01f42223          	sw	t6,4(s0)
    13e0:	01e42423          	sw	t5,8(s0)
    13e4:	00aba023          	sw	a0,0(s7)
    13e8:	00bba223          	sw	a1,4(s7)
    13ec:	00cba423          	sw	a2,8(s7)
    13f0:	00db2023          	sw	a3,0(s6)
    13f4:	00eb2223          	sw	a4,4(s6)
    13f8:	00fb2423          	sw	a5,8(s6)
    13fc:	00000f13          	li	t5,0
    1400:	402c8513          	addi	a0,s9,1026
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1404:	00100293          	li	t0,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1408:	f8000f93          	li	t6,-128
    for (uint32_t c = 0; c < 3U; ++c) {
    140c:	c0630313          	addi	t1,t1,-1018 # c06 <main+0x572>
        for (uint32_t i = 0; i < flat_len; ++i)
    1410:	800017b7          	lui	a5,0x80001
    1414:	8f878793          	addi	a5,a5,-1800 # 800008f8 <w_buf>
    1418:	00ff06b3          	add	a3,t5,a5
        int32_t sum = 0;
    141c:	00000613          	li	a2,0
    LOAD_MIN_QP(qi, 3U); ++qi;
    1420:	000d0793          	mv	a5,s10
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1424:	00078703          	lb	a4,0(a5)
    1428:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    142c:	00178793          	addi	a5,a5,1
    1430:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1434:	02b70733          	mul	a4,a4,a1
    1438:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    143c:	fef514e3          	bne	a0,a5,1424 <main+0xd90>
    const int32_t corrected = raw + q_bias[ch];
    1440:	000ea703          	lw	a4,0(t4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1444:	00092783          	lw	a5,0(s2)
    const uint32_t shift = q_shift[ch];
    1448:	0004a403          	lw	s0,0(s1)
    const int32_t corrected = raw + q_bias[ch];
    144c:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1450:	02f606b3          	mul	a3,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1454:	008295b3          	sll	a1,t0,s0
    1458:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    145c:	0015d713          	srli	a4,a1,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1460:	f8000e13          	li	t3,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1464:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1468:	007687b3          	add	a5,a3,t2
    146c:	00d7b6b3          	sltu	a3,a5,a3
    1470:	01f7d793          	srli	a5,a5,0x1f
    1474:	00c686b3          	add	a3,a3,a2
    1478:	00169693          	slli	a3,a3,0x1
    147c:	00f6e7b3          	or	a5,a3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1480:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1484:	00f5f5b3          	and	a1,a1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1488:	00d70733          	add	a4,a4,a3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    148c:	00b73733          	sltu	a4,a4,a1
    1490:	4087d7b3          	sra	a5,a5,s0
    1494:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1498:	01f7c863          	blt	a5,t6,14a8 <main+0xe14>
    149c:	0af0c063          	blt	ra,a5,153c <main+0xea8>
    14a0:	01879e13          	slli	t3,a5,0x18
    14a4:	418e5e13          	srai	t3,t3,0x18
        out[c] = requant_sample(sum, c, -128);
    14a8:	01c80023          	sb	t3,0(a6)
    for (uint32_t c = 0; c < 3U; ++c) {
    14ac:	402f0f13          	addi	t5,t5,1026
    14b0:	00180813          	addi	a6,a6,1
    14b4:	004e8e93          	addi	t4,t4,4
    14b8:	00490913          	addi	s2,s2,4
    14bc:	00448493          	addi	s1,s1,4
    14c0:	f46f18e3          	bne	t5,t1,1410 <main+0xd7c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    14c4:	01112623          	sw	a7,12(sp)
    14c8:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14cc:	04810683          	lb	a3,72(sp)
    14d0:	811ca7b7          	lui	a5,0x811ca
    14d4:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    14d8:	0ff6f593          	zext.b	a1,a3
    14dc:	01000837          	lui	a6,0x1000
    14e0:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    14e4:	00f5c5b3          	xor	a1,a1,a5
    14e8:	030585b3          	mul	a1,a1,a6
    14ec:	04910703          	lb	a4,73(sp)
    14f0:	04a10783          	lb	a5,74(sp)
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    14f4:	03812883          	lw	a7,56(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14f8:	0ff77513          	zext.b	a0,a4
    14fc:	0ff7fe13          	zext.b	t3,a5
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1500:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1504:	00a5c5b3          	xor	a1,a1,a0
    1508:	03058333          	mul	t1,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    150c:	000025b7          	lui	a1,0x2
    1510:	50058593          	addi	a1,a1,1280 # 2500 <__fini_array_end+0x18>
    1514:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1518:	01c34333          	xor	t1,t1,t3
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    151c:	03030833          	mul	a6,t1,a6
    1520:	701000ef          	jal	2420 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    1524:	000025b7          	lui	a1,0x2
    1528:	52058593          	addi	a1,a1,1312 # 2520 <__fini_array_end+0x38>
    152c:	fff50537          	lui	a0,0xfff50
    1530:	6f1000ef          	jal	2420 <neorv32_uart_printf>
    1534:	00c12883          	lw	a7,12(sp)
    return 0;
    1538:	d91ff06f          	j	12c8 <main+0xc34>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    153c:	07f00e13          	li	t3,127
    1540:	f69ff06f          	j	14a8 <main+0xe14>

00001544 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1544:	000027b7          	lui	a5,0x2
    1548:	53078793          	addi	a5,a5,1328 # 2530 <__fini_array_end+0x48>
    154c:	0047a683          	lw	a3,4(a5)
    1550:	0087a703          	lw	a4,8(a5)
    1554:	0007a803          	lw	a6,0(a5)
    1558:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    155c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1560:	00d12823          	sw	a3,16(sp)
    1564:	00e12a23          	sw	a4,20(sp)
    1568:	00f12c23          	sw	a5,24(sp)
    156c:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1570:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1574:	ffe60693          	addi	a3,a2,-2
    1578:	00e00793          	li	a5,14
    tmp[i] = 0;
    157c:	02012023          	sw	zero,32(sp)
    1580:	02012223          	sw	zero,36(sp)
    1584:	02012423          	sw	zero,40(sp)
    1588:	02012623          	sw	zero,44(sp)
    158c:	02012823          	sw	zero,48(sp)
    1590:	02012a23          	sw	zero,52(sp)
    1594:	02012c23          	sw	zero,56(sp)
    1598:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    159c:	03f10713          	addi	a4,sp,63
    15a0:	04d7e463          	bltu	a5,a3,15e8 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    15a4:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    15a8:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    15ac:	00058693          	mv	a3,a1
    15b0:	04078793          	addi	a5,a5,64
    15b4:	002787b3          	add	a5,a5,sp
    15b8:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    15bc:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    15c0:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    15c4:	fec6f0e3          	bgeu	a3,a2,15a4 <neorv32_aux_itoa+0x60>
    15c8:	01c10793          	addi	a5,sp,28
    15cc:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    15d0:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    15d4:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    15d8:	00070663          	beqz	a4,15e4 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    15dc:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    15e0:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    15e4:	fef696e3          	bne	a3,a5,15d0 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    15e8:	00050023          	sb	zero,0(a0)
}
    15ec:	04010113          	addi	sp,sp,64
    15f0:	00008067          	ret

000015f4 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    15f4:	34011073          	csrw	mscratch,sp
    15f8:	f8010113          	addi	sp,sp,-128
    15fc:	00112223          	sw	ra,4(sp)
    1600:	340110f3          	csrrw	ra,mscratch,sp
    1604:	00112423          	sw	ra,8(sp)
    1608:	00312623          	sw	gp,12(sp)
    160c:	00412823          	sw	tp,16(sp)
    1610:	00512a23          	sw	t0,20(sp)
    1614:	00612c23          	sw	t1,24(sp)
    1618:	00712e23          	sw	t2,28(sp)
    161c:	02812023          	sw	s0,32(sp)
    1620:	02912223          	sw	s1,36(sp)
    1624:	02a12423          	sw	a0,40(sp)
    1628:	02b12623          	sw	a1,44(sp)
    162c:	02c12823          	sw	a2,48(sp)
    1630:	02d12a23          	sw	a3,52(sp)
    1634:	02e12c23          	sw	a4,56(sp)
    1638:	02f12e23          	sw	a5,60(sp)
    163c:	05012023          	sw	a6,64(sp)
    1640:	05112223          	sw	a7,68(sp)
    1644:	05212423          	sw	s2,72(sp)
    1648:	05312623          	sw	s3,76(sp)
    164c:	05412823          	sw	s4,80(sp)
    1650:	05512a23          	sw	s5,84(sp)
    1654:	05612c23          	sw	s6,88(sp)
    1658:	05712e23          	sw	s7,92(sp)
    165c:	07812023          	sw	s8,96(sp)
    1660:	07912223          	sw	s9,100(sp)
    1664:	07a12423          	sw	s10,104(sp)
    1668:	07b12623          	sw	s11,108(sp)
    166c:	07c12823          	sw	t3,112(sp)
    1670:	07d12a23          	sw	t4,116(sp)
    1674:	07e12c23          	sw	t5,120(sp)
    1678:	07f12e23          	sw	t6,124(sp)
    167c:	34202573          	csrr	a0,mcause
    1680:	01855593          	srli	a1,a0,0x18
    1684:	01f57613          	andi	a2,a0,31
    1688:	00261613          	slli	a2,a2,0x2
    168c:	00b60633          	add	a2,a2,a1
    1690:	80003517          	auipc	a0,0x80003
    1694:	e7c50513          	addi	a0,a0,-388 # 8000450c <__neorv32_rte_vector_lut>
    1698:	00a60633          	add	a2,a2,a0
    169c:	00062603          	lw	a2,0(a2)
    16a0:	000600e7          	jalr	a2
    16a4:	34202573          	csrr	a0,mcause
    16a8:	00054c63          	bltz	a0,16c0 <__neorv32_rte_core+0xcc>
    16ac:	00100593          	li	a1,1
    16b0:	00b50863          	beq	a0,a1,16c0 <__neorv32_rte_core+0xcc>
    16b4:	341025f3          	csrr	a1,mepc
    16b8:	00458513          	addi	a0,a1,4
    16bc:	34151073          	csrw	mepc,a0
    16c0:	00412083          	lw	ra,4(sp)
    16c4:	00c12183          	lw	gp,12(sp)
    16c8:	01012203          	lw	tp,16(sp)
    16cc:	01412283          	lw	t0,20(sp)
    16d0:	01812303          	lw	t1,24(sp)
    16d4:	01c12383          	lw	t2,28(sp)
    16d8:	02012403          	lw	s0,32(sp)
    16dc:	02412483          	lw	s1,36(sp)
    16e0:	02812503          	lw	a0,40(sp)
    16e4:	02c12583          	lw	a1,44(sp)
    16e8:	03012603          	lw	a2,48(sp)
    16ec:	03412683          	lw	a3,52(sp)
    16f0:	03812703          	lw	a4,56(sp)
    16f4:	03c12783          	lw	a5,60(sp)
    16f8:	04012803          	lw	a6,64(sp)
    16fc:	04412883          	lw	a7,68(sp)
    1700:	04812903          	lw	s2,72(sp)
    1704:	04c12983          	lw	s3,76(sp)
    1708:	05012a03          	lw	s4,80(sp)
    170c:	05412a83          	lw	s5,84(sp)
    1710:	05812b03          	lw	s6,88(sp)
    1714:	05c12b83          	lw	s7,92(sp)
    1718:	06012c03          	lw	s8,96(sp)
    171c:	06412c83          	lw	s9,100(sp)
    1720:	06812d03          	lw	s10,104(sp)
    1724:	06c12d83          	lw	s11,108(sp)
    1728:	07012e03          	lw	t3,112(sp)
    172c:	07412e83          	lw	t4,116(sp)
    1730:	07812f03          	lw	t5,120(sp)
    1734:	07c12f83          	lw	t6,124(sp)
    1738:	00812103          	lw	sp,8(sp)
    173c:	30200073          	mret

00001740 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1740:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1744:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1748:	02112e23          	sw	ra,60(sp)
    174c:	02912a23          	sw	s1,52(sp)
    1750:	03212823          	sw	s2,48(sp)
    1754:	03312623          	sw	s3,44(sp)
    1758:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    175c:	00d000ef          	jal	1f68 <neorv32_uart_available>
    1760:	0c051463          	bnez	a0,1828 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1764:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1768:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    176c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1770:	08078e63          	beqz	a5,180c <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1774:	7f4000ef          	jal	1f68 <neorv32_uart_available>
    1778:	0c051263          	bnez	a0,183c <__neorv32_rte_panic+0xfc>
    177c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1780:	00b7d713          	srli	a4,a5,0xb
    1784:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1788:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    178c:	04070263          	beqz	a4,17d0 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1790:	7d8000ef          	jal	1f68 <neorv32_uart_available>
    1794:	0a051e63          	bnez	a0,1850 <__neorv32_rte_panic+0x110>
    1798:	34202973          	csrr	s2,mcause
  switch (cause) {
    179c:	00b00793          	li	a5,11
    17a0:	0527fa63          	bgeu	a5,s2,17f4 <__neorv32_rte_panic+0xb4>
    17a4:	800007b7          	lui	a5,0x80000
    17a8:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    17ac:	00f907b3          	add	a5,s2,a5
    17b0:	01c00713          	li	a4,28
    17b4:	0af76863          	bltu	a4,a5,1864 <__neorv32_rte_panic+0x124>
    17b8:	00003737          	lui	a4,0x3
    17bc:	00279793          	slli	a5,a5,0x2
    17c0:	86870713          	addi	a4,a4,-1944 # 2868 <__fini_array_end+0x380>
    17c4:	00e787b3          	add	a5,a5,a4
    17c8:	0007a783          	lw	a5,0(a5)
    17cc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d0:	798000ef          	jal	1f68 <neorv32_uart_available>
    17d4:	fc0502e3          	beqz	a0,1798 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d8:	000025b7          	lui	a1,0x2
    17dc:	57458593          	addi	a1,a1,1396 # 2574 <__fini_array_end+0x8c>
    17e0:	fff50537          	lui	a0,0xfff50
    17e4:	06d000ef          	jal	2050 <neorv32_uart_puts>
    17e8:	34202973          	csrr	s2,mcause
  switch (cause) {
    17ec:	00b00793          	li	a5,11
    17f0:	fb27eae3          	bltu	a5,s2,17a4 <__neorv32_rte_panic+0x64>
    17f4:	00003737          	lui	a4,0x3
    17f8:	00291793          	slli	a5,s2,0x2
    17fc:	8dc70713          	addi	a4,a4,-1828 # 28dc <__fini_array_end+0x3f4>
    1800:	00e787b3          	add	a5,a5,a4
    1804:	0007a783          	lw	a5,0(a5)
    1808:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    180c:	75c000ef          	jal	1f68 <neorv32_uart_available>
    1810:	f60506e3          	beqz	a0,177c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1814:	000025b7          	lui	a1,0x2
    1818:	56858593          	addi	a1,a1,1384 # 2568 <__fini_array_end+0x80>
    181c:	fff50537          	lui	a0,0xfff50
    1820:	031000ef          	jal	2050 <neorv32_uart_puts>
}
    1824:	f59ff06f          	j	177c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1828:	000025b7          	lui	a1,0x2
    182c:	54458593          	addi	a1,a1,1348 # 2544 <__fini_array_end+0x5c>
    1830:	fff50537          	lui	a0,0xfff50
    1834:	01d000ef          	jal	2050 <neorv32_uart_puts>
}
    1838:	f2dff06f          	j	1764 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    183c:	000025b7          	lui	a1,0x2
    1840:	56058593          	addi	a1,a1,1376 # 2560 <__fini_array_end+0x78>
    1844:	fff50537          	lui	a0,0xfff50
    1848:	009000ef          	jal	2050 <neorv32_uart_puts>
}
    184c:	f31ff06f          	j	177c <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1850:	000025b7          	lui	a1,0x2
    1854:	57058593          	addi	a1,a1,1392 # 2570 <__fini_array_end+0x88>
    1858:	fff50537          	lui	a0,0xfff50
    185c:	7f4000ef          	jal	2050 <neorv32_uart_puts>
}
    1860:	f39ff06f          	j	1798 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1864:	fff50537          	lui	a0,0xfff50
    1868:	700000ef          	jal	1f68 <neorv32_uart_available>
    186c:	64051863          	bnez	a0,1ebc <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1870:	000034b7          	lui	s1,0x3
    1874:	85448493          	addi	s1,s1,-1964 # 2854 <__fini_array_end+0x36c>
    1878:	0004a583          	lw	a1,0(s1)
    187c:	0044a603          	lw	a2,4(s1)
    1880:	0084a683          	lw	a3,8(s1)
    1884:	00c4a703          	lw	a4,12(s1)
    1888:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    188c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1890:	00b12623          	sw	a1,12(sp)
    1894:	00c12823          	sw	a2,16(sp)
    1898:	00d12a23          	sw	a3,20(sp)
    189c:	00e12c23          	sw	a4,24(sp)
    18a0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a4:	6c4000ef          	jal	1f68 <neorv32_uart_available>
    18a8:	50051c63          	bnez	a0,1dc0 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    18ac:	00100993          	li	s3,1
    18b0:	0480006f          	j	18f8 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b4:	fff50537          	lui	a0,0xfff50
    18b8:	000034b7          	lui	s1,0x3
    18bc:	6ac000ef          	jal	1f68 <neorv32_uart_available>
    18c0:	85448493          	addi	s1,s1,-1964 # 2854 <__fini_array_end+0x36c>
    18c4:	fe0504e3          	beqz	a0,18ac <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c8:	000025b7          	lui	a1,0x2
    18cc:	5a858593          	addi	a1,a1,1448 # 25a8 <__fini_array_end+0xc0>
    18d0:	fff50537          	lui	a0,0xfff50
    18d4:	77c000ef          	jal	2050 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    18d8:	00100993          	li	s3,1
    18dc:	01c0006f          	j	18f8 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e0:	fff50537          	lui	a0,0xfff50
    18e4:	684000ef          	jal	1f68 <neorv32_uart_available>
    18e8:	5e051463          	bnez	a0,1ed0 <__neorv32_rte_panic_halt+0x4a8>
    18ec:	000034b7          	lui	s1,0x3
  uint32_t fatal = 0;
    18f0:	00000993          	li	s3,0
    18f4:	85448493          	addi	s1,s1,-1964 # 2854 <__fini_array_end+0x36c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	66c000ef          	jal	1f68 <neorv32_uart_available>
    1900:	58051063          	bnez	a0,1e80 <__neorv32_rte_panic_halt+0x458>
    1904:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1908:	0004a583          	lw	a1,0(s1)
    190c:	0044a603          	lw	a2,4(s1)
    1910:	0084a683          	lw	a3,8(s1)
    1914:	00c4a703          	lw	a4,12(s1)
    1918:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    191c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1920:	00b12623          	sw	a1,12(sp)
    1924:	00c12823          	sw	a2,16(sp)
    1928:	00d12a23          	sw	a3,20(sp)
    192c:	00e12c23          	sw	a4,24(sp)
    1930:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1934:	634000ef          	jal	1f68 <neorv32_uart_available>
    1938:	4e051863          	bnez	a0,1e28 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    193c:	fff50537          	lui	a0,0xfff50
    1940:	628000ef          	jal	1f68 <neorv32_uart_available>
    1944:	4c051863          	bnez	a0,1e14 <__neorv32_rte_panic_halt+0x3ec>
    1948:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    194c:	0004a583          	lw	a1,0(s1)
    1950:	0044a603          	lw	a2,4(s1)
    1954:	0084a683          	lw	a3,8(s1)
    1958:	00c4a703          	lw	a4,12(s1)
    195c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1960:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1964:	00b12623          	sw	a1,12(sp)
    1968:	00c12823          	sw	a2,16(sp)
    196c:	00d12a23          	sw	a3,20(sp)
    1970:	00e12c23          	sw	a4,24(sp)
    1974:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1978:	5f0000ef          	jal	1f68 <neorv32_uart_available>
    197c:	02051a63          	bnez	a0,19b0 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1980:	08094063          	bltz	s2,1a00 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1984:	08099c63          	bnez	s3,1a1c <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1988:	fff50537          	lui	a0,0xfff50
    198c:	5dc000ef          	jal	1f68 <neorv32_uart_available>
    1990:	0a051663          	bnez	a0,1a3c <__neorv32_rte_panic_halt+0x14>
}
    1994:	03c12083          	lw	ra,60(sp)
    1998:	03412483          	lw	s1,52(sp)
    199c:	03012903          	lw	s2,48(sp)
    19a0:	02c12983          	lw	s3,44(sp)
    19a4:	02812a03          	lw	s4,40(sp)
    19a8:	04010113          	addi	sp,sp,64
    19ac:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    19b0:	03000593          	li	a1,48
    19b4:	fff50537          	lui	a0,0xfff50
    19b8:	02812c23          	sw	s0,56(sp)
    19bc:	680000ef          	jal	203c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    19c0:	07800593          	li	a1,120
    19c4:	fff50537          	lui	a0,0xfff50
    19c8:	674000ef          	jal	203c <neorv32_uart_putc>
    19cc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    19d0:	ffc00493          	li	s1,-4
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
    19f0:	64c000ef          	jal	203c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    19f4:	fe9410e3          	bne	s0,s1,19d4 <__neorv32_rte_panic+0x294>
    19f8:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    19fc:	f80954e3          	bgez	s2,1984 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a00:	fff50537          	lui	a0,0xfff50
    1a04:	564000ef          	jal	1f68 <neorv32_uart_available>
    1a08:	4a051063          	bnez	a0,1ea8 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1a0c:	00100793          	li	a5,1
    1a10:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a14:	3047b073          	csrc	mie,a5
  if (fatal) {
    1a18:	f60988e3          	beqz	s3,1988 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a1c:	fff50537          	lui	a0,0xfff50
    1a20:	548000ef          	jal	1f68 <neorv32_uart_available>
    1a24:	46051863          	bnez	a0,1e94 <__neorv32_rte_panic_halt+0x46c>

00001a28 <__neorv32_rte_panic_halt>:
    asm volatile (
    1a28:	10500073          	wfi
    1a2c:	ffdff06f          	j	1a28 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a30:	fff50537          	lui	a0,0xfff50
    1a34:	534000ef          	jal	1f68 <neorv32_uart_available>
    1a38:	f4050ee3          	beqz	a0,1994 <__neorv32_rte_panic+0x254>
}
    1a3c:	03c12083          	lw	ra,60(sp)
    1a40:	03412483          	lw	s1,52(sp)
    1a44:	03012903          	lw	s2,48(sp)
    1a48:	02c12983          	lw	s3,44(sp)
    1a4c:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1a50:	000035b7          	lui	a1,0x3
    1a54:	83858593          	addi	a1,a1,-1992 # 2838 <__fini_array_end+0x350>
    1a58:	fff50537          	lui	a0,0xfff50
}
    1a5c:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1a60:	5f00006f          	j	2050 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a64:	fff50537          	lui	a0,0xfff50
    1a68:	500000ef          	jal	1f68 <neorv32_uart_available>
    1a6c:	46051c63          	bnez	a0,1ee4 <__neorv32_rte_panic_halt+0x4bc>
    1a70:	000034b7          	lui	s1,0x3
    1a74:	85448493          	addi	s1,s1,-1964 # 2854 <__fini_array_end+0x36c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1a78:	00100993          	li	s3,1
    1a7c:	e7dff06f          	j	18f8 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a80:	fff50537          	lui	a0,0xfff50
    1a84:	4e4000ef          	jal	1f68 <neorv32_uart_available>
    1a88:	e60502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a8c:	000025b7          	lui	a1,0x2
    1a90:	60c58593          	addi	a1,a1,1548 # 260c <__fini_array_end+0x124>
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	5b8000ef          	jal	2050 <neorv32_uart_puts>
}
    1a9c:	e51ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1aa0:	fff50537          	lui	a0,0xfff50
    1aa4:	4c4000ef          	jal	1f68 <neorv32_uart_available>
    1aa8:	e40502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aac:	000025b7          	lui	a1,0x2
    1ab0:	62858593          	addi	a1,a1,1576 # 2628 <__fini_array_end+0x140>
    1ab4:	fff50537          	lui	a0,0xfff50
    1ab8:	598000ef          	jal	2050 <neorv32_uart_puts>
}
    1abc:	e31ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ac0:	fff50537          	lui	a0,0xfff50
    1ac4:	4a4000ef          	jal	1f68 <neorv32_uart_available>
    1ac8:	e20502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1acc:	000025b7          	lui	a1,0x2
    1ad0:	63c58593          	addi	a1,a1,1596 # 263c <__fini_array_end+0x154>
    1ad4:	fff50537          	lui	a0,0xfff50
    1ad8:	578000ef          	jal	2050 <neorv32_uart_puts>
}
    1adc:	e11ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ae0:	fff50537          	lui	a0,0xfff50
    1ae4:	484000ef          	jal	1f68 <neorv32_uart_available>
    1ae8:	e00502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aec:	000025b7          	lui	a1,0x2
    1af0:	65c58593          	addi	a1,a1,1628 # 265c <__fini_array_end+0x174>
    1af4:	fff50537          	lui	a0,0xfff50
    1af8:	558000ef          	jal	2050 <neorv32_uart_puts>
}
    1afc:	df1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b00:	fff50537          	lui	a0,0xfff50
    1b04:	464000ef          	jal	1f68 <neorv32_uart_available>
    1b08:	de0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b0c:	000025b7          	lui	a1,0x2
    1b10:	5e058593          	addi	a1,a1,1504 # 25e0 <__fini_array_end+0xf8>
    1b14:	fff50537          	lui	a0,0xfff50
    1b18:	538000ef          	jal	2050 <neorv32_uart_puts>
}
    1b1c:	dd1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b20:	fff50537          	lui	a0,0xfff50
    1b24:	444000ef          	jal	1f68 <neorv32_uart_available>
    1b28:	dc0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b2c:	000025b7          	lui	a1,0x2
    1b30:	5f858593          	addi	a1,a1,1528 # 25f8 <__fini_array_end+0x110>
    1b34:	fff50537          	lui	a0,0xfff50
    1b38:	518000ef          	jal	2050 <neorv32_uart_puts>
}
    1b3c:	db1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b40:	fff50537          	lui	a0,0xfff50
    1b44:	424000ef          	jal	1f68 <neorv32_uart_available>
    1b48:	da0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b4c:	000025b7          	lui	a1,0x2
    1b50:	5c858593          	addi	a1,a1,1480 # 25c8 <__fini_array_end+0xe0>
    1b54:	fff50537          	lui	a0,0xfff50
    1b58:	4f8000ef          	jal	2050 <neorv32_uart_puts>
}
    1b5c:	d91ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b60:	fff50537          	lui	a0,0xfff50
    1b64:	404000ef          	jal	1f68 <neorv32_uart_available>
    1b68:	d80502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b6c:	000025b7          	lui	a1,0x2
    1b70:	6a858593          	addi	a1,a1,1704 # 26a8 <__fini_array_end+0x1c0>
    1b74:	fff50537          	lui	a0,0xfff50
    1b78:	4d8000ef          	jal	2050 <neorv32_uart_puts>
}
    1b7c:	d71ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b80:	fff50537          	lui	a0,0xfff50
    1b84:	3e4000ef          	jal	1f68 <neorv32_uart_available>
    1b88:	d60502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b8c:	000025b7          	lui	a1,0x2
    1b90:	69458593          	addi	a1,a1,1684 # 2694 <__fini_array_end+0x1ac>
    1b94:	fff50537          	lui	a0,0xfff50
    1b98:	4b8000ef          	jal	2050 <neorv32_uart_puts>
}
    1b9c:	d51ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ba0:	fff50537          	lui	a0,0xfff50
    1ba4:	3c4000ef          	jal	1f68 <neorv32_uart_available>
    1ba8:	d40502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bac:	000025b7          	lui	a1,0x2
    1bb0:	7bc58593          	addi	a1,a1,1980 # 27bc <__fini_array_end+0x2d4>
    1bb4:	fff50537          	lui	a0,0xfff50
    1bb8:	498000ef          	jal	2050 <neorv32_uart_puts>
}
    1bbc:	d31ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bc0:	fff50537          	lui	a0,0xfff50
    1bc4:	3a4000ef          	jal	1f68 <neorv32_uart_available>
    1bc8:	d20502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bcc:	000025b7          	lui	a1,0x2
    1bd0:	6e458593          	addi	a1,a1,1764 # 26e4 <__fini_array_end+0x1fc>
    1bd4:	fff50537          	lui	a0,0xfff50
    1bd8:	478000ef          	jal	2050 <neorv32_uart_puts>
}
    1bdc:	d11ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1be0:	fff50537          	lui	a0,0xfff50
    1be4:	384000ef          	jal	1f68 <neorv32_uart_available>
    1be8:	d00502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bec:	000025b7          	lui	a1,0x2
    1bf0:	7ac58593          	addi	a1,a1,1964 # 27ac <__fini_array_end+0x2c4>
    1bf4:	fff50537          	lui	a0,0xfff50
    1bf8:	458000ef          	jal	2050 <neorv32_uart_puts>
}
    1bfc:	cf1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c00:	fff50537          	lui	a0,0xfff50
    1c04:	364000ef          	jal	1f68 <neorv32_uart_available>
    1c08:	ce0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c0c:	000025b7          	lui	a1,0x2
    1c10:	6d458593          	addi	a1,a1,1748 # 26d4 <__fini_array_end+0x1ec>
    1c14:	fff50537          	lui	a0,0xfff50
    1c18:	438000ef          	jal	2050 <neorv32_uart_puts>
}
    1c1c:	cd1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c20:	fff50537          	lui	a0,0xfff50
    1c24:	344000ef          	jal	1f68 <neorv32_uart_available>
    1c28:	cc0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c2c:	000025b7          	lui	a1,0x2
    1c30:	6c058593          	addi	a1,a1,1728 # 26c0 <__fini_array_end+0x1d8>
    1c34:	fff50537          	lui	a0,0xfff50
    1c38:	418000ef          	jal	2050 <neorv32_uart_puts>
}
    1c3c:	cb1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c40:	fff50537          	lui	a0,0xfff50
    1c44:	324000ef          	jal	1f68 <neorv32_uart_available>
    1c48:	ca0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c4c:	000025b7          	lui	a1,0x2
    1c50:	79858593          	addi	a1,a1,1944 # 2798 <__fini_array_end+0x2b0>
    1c54:	fff50537          	lui	a0,0xfff50
    1c58:	3f8000ef          	jal	2050 <neorv32_uart_puts>
}
    1c5c:	c91ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c60:	fff50537          	lui	a0,0xfff50
    1c64:	304000ef          	jal	1f68 <neorv32_uart_available>
    1c68:	c80502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c6c:	000025b7          	lui	a1,0x2
    1c70:	78858593          	addi	a1,a1,1928 # 2788 <__fini_array_end+0x2a0>
    1c74:	fff50537          	lui	a0,0xfff50
    1c78:	3d8000ef          	jal	2050 <neorv32_uart_puts>
}
    1c7c:	c71ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c80:	fff50537          	lui	a0,0xfff50
    1c84:	2e4000ef          	jal	1f68 <neorv32_uart_available>
    1c88:	c60502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c8c:	000025b7          	lui	a1,0x2
    1c90:	77858593          	addi	a1,a1,1912 # 2778 <__fini_array_end+0x290>
    1c94:	fff50537          	lui	a0,0xfff50
    1c98:	3b8000ef          	jal	2050 <neorv32_uart_puts>
}
    1c9c:	c51ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ca0:	fff50537          	lui	a0,0xfff50
    1ca4:	2c4000ef          	jal	1f68 <neorv32_uart_available>
    1ca8:	c40502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cac:	000025b7          	lui	a1,0x2
    1cb0:	76858593          	addi	a1,a1,1896 # 2768 <__fini_array_end+0x280>
    1cb4:	fff50537          	lui	a0,0xfff50
    1cb8:	398000ef          	jal	2050 <neorv32_uart_puts>
}
    1cbc:	c31ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cc0:	fff50537          	lui	a0,0xfff50
    1cc4:	2a4000ef          	jal	1f68 <neorv32_uart_available>
    1cc8:	c20502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ccc:	000025b7          	lui	a1,0x2
    1cd0:	75858593          	addi	a1,a1,1880 # 2758 <__fini_array_end+0x270>
    1cd4:	fff50537          	lui	a0,0xfff50
    1cd8:	378000ef          	jal	2050 <neorv32_uart_puts>
}
    1cdc:	c11ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ce0:	fff50537          	lui	a0,0xfff50
    1ce4:	284000ef          	jal	1f68 <neorv32_uart_available>
    1ce8:	c00502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cec:	000025b7          	lui	a1,0x2
    1cf0:	74858593          	addi	a1,a1,1864 # 2748 <__fini_array_end+0x260>
    1cf4:	fff50537          	lui	a0,0xfff50
    1cf8:	358000ef          	jal	2050 <neorv32_uart_puts>
}
    1cfc:	bf1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d00:	fff50537          	lui	a0,0xfff50
    1d04:	264000ef          	jal	1f68 <neorv32_uart_available>
    1d08:	be0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d0c:	000025b7          	lui	a1,0x2
    1d10:	73858593          	addi	a1,a1,1848 # 2738 <__fini_array_end+0x250>
    1d14:	fff50537          	lui	a0,0xfff50
    1d18:	338000ef          	jal	2050 <neorv32_uart_puts>
}
    1d1c:	bd1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d20:	fff50537          	lui	a0,0xfff50
    1d24:	244000ef          	jal	1f68 <neorv32_uart_available>
    1d28:	bc0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d2c:	000025b7          	lui	a1,0x2
    1d30:	72858593          	addi	a1,a1,1832 # 2728 <__fini_array_end+0x240>
    1d34:	fff50537          	lui	a0,0xfff50
    1d38:	318000ef          	jal	2050 <neorv32_uart_puts>
}
    1d3c:	bb1ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d40:	fff50537          	lui	a0,0xfff50
    1d44:	224000ef          	jal	1f68 <neorv32_uart_available>
    1d48:	ba0502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d4c:	000025b7          	lui	a1,0x2
    1d50:	71458593          	addi	a1,a1,1812 # 2714 <__fini_array_end+0x22c>
    1d54:	fff50537          	lui	a0,0xfff50
    1d58:	2f8000ef          	jal	2050 <neorv32_uart_puts>
}
    1d5c:	b91ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d60:	fff50537          	lui	a0,0xfff50
    1d64:	204000ef          	jal	1f68 <neorv32_uart_available>
    1d68:	b80502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d6c:	000025b7          	lui	a1,0x2
    1d70:	70458593          	addi	a1,a1,1796 # 2704 <__fini_array_end+0x21c>
    1d74:	fff50537          	lui	a0,0xfff50
    1d78:	2d8000ef          	jal	2050 <neorv32_uart_puts>
}
    1d7c:	b71ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d80:	fff50537          	lui	a0,0xfff50
    1d84:	1e4000ef          	jal	1f68 <neorv32_uart_available>
    1d88:	b60502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d8c:	000025b7          	lui	a1,0x2
    1d90:	6f458593          	addi	a1,a1,1780 # 26f4 <__fini_array_end+0x20c>
    1d94:	fff50537          	lui	a0,0xfff50
    1d98:	2b8000ef          	jal	2050 <neorv32_uart_puts>
}
    1d9c:	b51ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1da0:	fff50537          	lui	a0,0xfff50
    1da4:	1c4000ef          	jal	1f68 <neorv32_uart_available>
    1da8:	b40502e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dac:	000025b7          	lui	a1,0x2
    1db0:	67c58593          	addi	a1,a1,1660 # 267c <__fini_array_end+0x194>
    1db4:	fff50537          	lui	a0,0xfff50
    1db8:	298000ef          	jal	2050 <neorv32_uart_puts>
}
    1dbc:	b31ff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1dc0:	03000593          	li	a1,48
    1dc4:	fff50537          	lui	a0,0xfff50
    1dc8:	02812c23          	sw	s0,56(sp)
    1dcc:	270000ef          	jal	203c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1dd0:	07800593          	li	a1,120
    1dd4:	fff50537          	lui	a0,0xfff50
    1dd8:	264000ef          	jal	203c <neorv32_uart_putc>
    1ddc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1de0:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1de4:	008957b3          	srl	a5,s2,s0
    1de8:	00f7f793          	andi	a5,a5,15
    1dec:	02078793          	addi	a5,a5,32
    1df0:	002787b3          	add	a5,a5,sp
    1df4:	fec7c583          	lbu	a1,-20(a5)
    1df8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1dfc:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e00:	23c000ef          	jal	203c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e04:	ff3410e3          	bne	s0,s3,1de4 <__neorv32_rte_panic_halt+0x3bc>
    1e08:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1e0c:	00100993          	li	s3,1
    1e10:	ae9ff06f          	j	18f8 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e14:	000025b7          	lui	a1,0x2
    1e18:	7e858593          	addi	a1,a1,2024 # 27e8 <__fini_array_end+0x300>
    1e1c:	fff50537          	lui	a0,0xfff50
    1e20:	230000ef          	jal	2050 <neorv32_uart_puts>
}
    1e24:	b25ff06f          	j	1948 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1e28:	03000593          	li	a1,48
    1e2c:	fff50537          	lui	a0,0xfff50
    1e30:	02812c23          	sw	s0,56(sp)
    1e34:	03512223          	sw	s5,36(sp)
    1e38:	204000ef          	jal	203c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1e3c:	07800593          	li	a1,120
    1e40:	fff50537          	lui	a0,0xfff50
    1e44:	1f8000ef          	jal	203c <neorv32_uart_putc>
    1e48:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1e4c:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e50:	008a57b3          	srl	a5,s4,s0
    1e54:	00f7f793          	andi	a5,a5,15
    1e58:	02078793          	addi	a5,a5,32
    1e5c:	002787b3          	add	a5,a5,sp
    1e60:	fec7c583          	lbu	a1,-20(a5)
    1e64:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1e68:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e6c:	1d0000ef          	jal	203c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e70:	ff5410e3          	bne	s0,s5,1e50 <__neorv32_rte_panic_halt+0x428>
    1e74:	03812403          	lw	s0,56(sp)
    1e78:	02412a83          	lw	s5,36(sp)
    1e7c:	ac1ff06f          	j	193c <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e80:	000025b7          	lui	a1,0x2
    1e84:	7e058593          	addi	a1,a1,2016 # 27e0 <__fini_array_end+0x2f8>
    1e88:	fff50537          	lui	a0,0xfff50
    1e8c:	1c4000ef          	jal	2050 <neorv32_uart_puts>
}
    1e90:	a75ff06f          	j	1904 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e94:	000035b7          	lui	a1,0x3
    1e98:	80858593          	addi	a1,a1,-2040 # 2808 <__fini_array_end+0x320>
    1e9c:	fff50537          	lui	a0,0xfff50
    1ea0:	1b0000ef          	jal	2050 <neorv32_uart_puts>
}
    1ea4:	b85ff06f          	j	1a28 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ea8:	000025b7          	lui	a1,0x2
    1eac:	7f058593          	addi	a1,a1,2032 # 27f0 <__fini_array_end+0x308>
    1eb0:	fff50537          	lui	a0,0xfff50
    1eb4:	19c000ef          	jal	2050 <neorv32_uart_puts>
}
    1eb8:	b55ff06f          	j	1a0c <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ebc:	000025b7          	lui	a1,0x2
    1ec0:	7cc58593          	addi	a1,a1,1996 # 27cc <__fini_array_end+0x2e4>
    1ec4:	fff50537          	lui	a0,0xfff50
    1ec8:	188000ef          	jal	2050 <neorv32_uart_puts>
}
    1ecc:	9a5ff06f          	j	1870 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ed0:	000025b7          	lui	a1,0x2
    1ed4:	59458593          	addi	a1,a1,1428 # 2594 <__fini_array_end+0xac>
    1ed8:	fff50537          	lui	a0,0xfff50
    1edc:	174000ef          	jal	2050 <neorv32_uart_puts>
}
    1ee0:	a0dff06f          	j	18ec <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ee4:	000025b7          	lui	a1,0x2
    1ee8:	57858593          	addi	a1,a1,1400 # 2578 <__fini_array_end+0x90>
    1eec:	fff50537          	lui	a0,0xfff50
    1ef0:	160000ef          	jal	2050 <neorv32_uart_puts>
    1ef4:	b7dff06f          	j	1a70 <__neorv32_rte_panic_halt+0x48>

00001ef8 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1ef8:	000027b7          	lui	a5,0x2
    1efc:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0xc0>
    1f00:	30079073          	csrw	mstatus,a5
    1f04:	00000793          	li	a5,0
    1f08:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1f0c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1f10:	04079063          	bnez	a5,1f50 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f14:	000015b7          	lui	a1,0x1
    1f18:	80004637          	lui	a2,0x80004
    1f1c:	74058593          	addi	a1,a1,1856 # 1740 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1f20:	00000713          	li	a4,0
    1f24:	50c60613          	addi	a2,a2,1292 # 8000450c <__neorv32_rte_vector_lut>
    1f28:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f2c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f30:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f34:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f38:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f3c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f40:	00f607b3          	add	a5,a2,a5
    1f44:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1f48:	00170713          	addi	a4,a4,1
    1f4c:	fea710e3          	bne	a4,a0,1f2c <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1f50:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1f54:	000017b7          	lui	a5,0x1
    1f58:	5f478793          	addi	a5,a5,1524 # 15f4 <__neorv32_rte_core>
    1f5c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1f60:	30579073          	csrw	mtvec,a5
}
    1f64:	00008067          	ret

00001f68 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1f68:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1f6c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1f70:	02e50463          	beq	a0,a4,1f98 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1f74:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1f78:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1f7c:	00e78463          	beq	a5,a4,1f84 <neorv32_uart_available+0x1c>
  }
}
    1f80:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1f84:	fffe07b7          	lui	a5,0xfffe0
    1f88:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1f8c:	020007b7          	lui	a5,0x2000
    1f90:	00f57533          	and	a0,a0,a5
}
    1f94:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1f98:	fffe07b7          	lui	a5,0xfffe0
    1f9c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1fa0:	000207b7          	lui	a5,0x20
    1fa4:	00f57533          	and	a0,a0,a5
    1fa8:	00008067          	ret

00001fac <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1fac:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1fb0:	fffe07b7          	lui	a5,0xfffe0
    1fb4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1fb8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1fbc:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1fc0:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1fc4:	00000693          	li	a3,0
    1fc8:	02f77c63          	bgeu	a4,a5,2000 <neorv32_uart_setup+0x54>
    1fcc:	3ff00593          	li	a1,1023
    1fd0:	0100006f          	j	1fe0 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1fd4:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1fd8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1fdc:	00f5fe63          	bgeu	a1,a5,1ff8 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1fe0:	ffe68713          	addi	a4,a3,-2
    1fe4:	ffd77713          	andi	a4,a4,-3
    1fe8:	fe0716e3          	bnez	a4,1fd4 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1fec:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1ff0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1ff4:	fef5e6e3          	bltu	a1,a5,1fe0 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1ff8:	00369693          	slli	a3,a3,0x3
    1ffc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2000:	fff78793          	addi	a5,a5,-1
    2004:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2008:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    200c:	00679793          	slli	a5,a5,0x6
    2010:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd558>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2014:	00e67733          	and	a4,a2,a4
    2018:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    201c:	00b7f7b3          	and	a5,a5,a1
    2020:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2024:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2028:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    202c:	00d50463          	beq	a0,a3,2034 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2030:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    2034:	00e52023          	sw	a4,0(a0)
}
    2038:	00008067          	ret

0000203c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    203c:	00052783          	lw	a5,0(a0)
    2040:	00c79713          	slli	a4,a5,0xc
    2044:	fe075ce3          	bgez	a4,203c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2048:	00b52223          	sw	a1,4(a0)
}
    204c:	00008067          	ret

00002050 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2050:	0005c683          	lbu	a3,0(a1)
    2054:	00158613          	addi	a2,a1,1
    2058:	02068663          	beqz	a3,2084 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    205c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2060:	00d00813          	li	a6,13
    if (c == '\n') {
    2064:	02b68263          	beq	a3,a1,2088 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2068:	00052783          	lw	a5,0(a0)
    206c:	00c79713          	slli	a4,a5,0xc
    2070:	fe075ce3          	bgez	a4,2068 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2074:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    2078:	00064683          	lbu	a3,0(a2)
    207c:	00160613          	addi	a2,a2,1
    2080:	fe0692e3          	bnez	a3,2064 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    2084:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2088:	00052783          	lw	a5,0(a0)
    208c:	00c79713          	slli	a4,a5,0xc
    2090:	fe075ce3          	bgez	a4,2088 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2094:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2098:	fd1ff06f          	j	2068 <neorv32_uart_puts+0x18>

0000209c <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    209c:	fa010113          	addi	sp,sp,-96
    20a0:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    20a4:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    20a8:	00012623          	sw	zero,12(sp)
    20ac:	00012823          	sw	zero,16(sp)
    20b0:	00012a23          	sw	zero,20(sp)
    20b4:	00012c23          	sw	zero,24(sp)
    20b8:	00012e23          	sw	zero,28(sp)
    20bc:	02012023          	sw	zero,32(sp)
    20c0:	02012223          	sw	zero,36(sp)
    20c4:	02012423          	sw	zero,40(sp)
    20c8:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    20cc:	0c070663          	beqz	a4,2198 <neorv32_uart_vprintf+0xfc>
    20d0:	05212823          	sw	s2,80(sp)
    20d4:	05312623          	sw	s3,76(sp)
    20d8:	00003937          	lui	s2,0x3
    20dc:	000039b7          	lui	s3,0x3
    20e0:	04812c23          	sw	s0,88(sp)
    20e4:	04912a23          	sw	s1,84(sp)
    20e8:	05412423          	sw	s4,72(sp)
    20ec:	05512223          	sw	s5,68(sp)
    20f0:	00060813          	mv	a6,a2
    20f4:	05612023          	sw	s6,64(sp)
    20f8:	03712e23          	sw	s7,60(sp)
    20fc:	00050413          	mv	s0,a0
    2100:	00158613          	addi	a2,a1,1
    2104:	02500493          	li	s1,37
    2108:	00a00a93          	li	s5,10
    210c:	96590913          	addi	s2,s2,-1691 # 2965 <_ctype_+0x1>
    2110:	00100a13          	li	s4,1
    2114:	90c98993          	addi	s3,s3,-1780 # 290c <__fini_array_end+0x424>
    if (c == '%') {
    2118:	2a971c63          	bne	a4,s1,23d0 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    211c:	0015c783          	lbu	a5,1(a1)
    2120:	00258b13          	addi	s6,a1,2
    2124:	01278733          	add	a4,a5,s2
    2128:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    212c:	00377713          	andi	a4,a4,3
    2130:	09470c63          	beq	a4,s4,21c8 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    2134:	02978063          	beq	a5,s1,2154 <neorv32_uart_vprintf+0xb8>
    2138:	f9d78713          	addi	a4,a5,-99
    213c:	01500693          	li	a3,21
    2140:	06e6e263          	bltu	a3,a4,21a4 <neorv32_uart_vprintf+0x108>
    2144:	00271713          	slli	a4,a4,0x2
    2148:	01370733          	add	a4,a4,s3
    214c:	00072703          	lw	a4,0(a4)
    2150:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2154:	00042783          	lw	a5,0(s0)
    2158:	00c79713          	slli	a4,a5,0xc
    215c:	fe075ce3          	bgez	a4,2154 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2160:	02500793          	li	a5,37
    2164:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2168:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    216c:	0005c703          	lbu	a4,0(a1)
    2170:	00158613          	addi	a2,a1,1
    2174:	fa0712e3          	bnez	a4,2118 <neorv32_uart_vprintf+0x7c>
    2178:	05812403          	lw	s0,88(sp)
    217c:	05412483          	lw	s1,84(sp)
    2180:	05012903          	lw	s2,80(sp)
    2184:	04c12983          	lw	s3,76(sp)
    2188:	04812a03          	lw	s4,72(sp)
    218c:	04412a83          	lw	s5,68(sp)
    2190:	04012b03          	lw	s6,64(sp)
    2194:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2198:	05c12083          	lw	ra,92(sp)
    219c:	06010113          	addi	sp,sp,96
    21a0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21a4:	00042703          	lw	a4,0(s0)
    21a8:	00c71693          	slli	a3,a4,0xc
    21ac:	fe06dce3          	bgez	a3,21a4 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21b0:	02500713          	li	a4,37
    21b4:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21b8:	00042703          	lw	a4,0(s0)
    21bc:	00c71693          	slli	a3,a4,0xc
    21c0:	fe06dce3          	bgez	a3,21b8 <neorv32_uart_vprintf+0x11c>
    21c4:	fa1ff06f          	j	2164 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    21c8:	02078793          	addi	a5,a5,32
    21cc:	0ff7f793          	zext.b	a5,a5
    21d0:	f65ff06f          	j	2134 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    21d4:	00082583          	lw	a1,0(a6)
    21d8:	01000613          	li	a2,16
    21dc:	00c10513          	addi	a0,sp,12
    21e0:	00480b93          	addi	s7,a6,4
    21e4:	b60ff0ef          	jal	1544 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    21e8:	00c10513          	addi	a0,sp,12
    21ec:	270000ef          	jal	245c <strlen>
          while (i--) { // add leading zeros
    21f0:	00700693          	li	a3,7
    21f4:	00800793          	li	a5,8
    21f8:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21fc:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2200:	fff00613          	li	a2,-1
    2204:	00f50e63          	beq	a0,a5,2220 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2208:	00042783          	lw	a5,0(s0)
    220c:	00c79713          	slli	a4,a5,0xc
    2210:	fe075ce3          	bgez	a4,2208 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2214:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2218:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    221c:	fec696e3          	bne	a3,a2,2208 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    2220:	00c14683          	lbu	a3,12(sp)
    2224:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    2228:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    222c:	00d00513          	li	a0,13
  while ((c = *s++)) {
    2230:	02068263          	beqz	a3,2254 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2234:	02b68663          	beq	a3,a1,2260 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2238:	00042783          	lw	a5,0(s0)
    223c:	00c79713          	slli	a4,a5,0xc
    2240:	fe075ce3          	bgez	a4,2238 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    2244:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2248:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    224c:	fff64683          	lbu	a3,-1(a2)
    2250:	fe0692e3          	bnez	a3,2234 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2254:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2258:	000b0593          	mv	a1,s6
    225c:	f11ff06f          	j	216c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2260:	00042783          	lw	a5,0(s0)
    2264:	00c79713          	slli	a4,a5,0xc
    2268:	fe075ce3          	bgez	a4,2260 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    226c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2270:	fc9ff06f          	j	2238 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    2274:	00082583          	lw	a1,0(a6)
    2278:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    227c:	1805c463          	bltz	a1,2404 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2280:	00a00613          	li	a2,10
    2284:	00c10513          	addi	a0,sp,12
    2288:	abcff0ef          	jal	1544 <neorv32_aux_itoa>
  while ((c = *s++)) {
    228c:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    2290:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2294:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2298:	ec068ae3          	beqz	a3,216c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    229c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    22a0:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22a4:	00d00513          	li	a0,13
    if (c == '\n') {
    22a8:	02b68263          	beq	a3,a1,22cc <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22ac:	00042783          	lw	a5,0(s0)
    22b0:	00c79713          	slli	a4,a5,0xc
    22b4:	fe075ce3          	bgez	a4,22ac <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    22b8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22bc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    22c0:	fff64683          	lbu	a3,-1(a2)
    22c4:	f80688e3          	beqz	a3,2254 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    22c8:	feb692e3          	bne	a3,a1,22ac <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22cc:	00042783          	lw	a5,0(s0)
    22d0:	00c79713          	slli	a4,a5,0xc
    22d4:	fe075ce3          	bgez	a4,22cc <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22d8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22dc:	fd1ff06f          	j	22ac <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    22e0:	00082683          	lw	a3,0(a6)
    22e4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22e8:	00042783          	lw	a5,0(s0)
    22ec:	00c79713          	slli	a4,a5,0xc
    22f0:	fe075ce3          	bgez	a4,22e8 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22f4:	0ff6f793          	zext.b	a5,a3
    22f8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    22fc:	000b0593          	mv	a1,s6
}
    2300:	e6dff06f          	j	216c <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2304:	00082583          	lw	a1,0(a6)
    2308:	00a00613          	li	a2,10
    230c:	00c10513          	addi	a0,sp,12
    2310:	00480b93          	addi	s7,a6,4
    2314:	a30ff0ef          	jal	1544 <neorv32_aux_itoa>
  while ((c = *s++)) {
    2318:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    231c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2320:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2324:	e40684e3          	beqz	a3,216c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2328:	00a00593          	li	a1,10
  while ((c = *s++)) {
    232c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2330:	00d00513          	li	a0,13
    if (c == '\n') {
    2334:	02b68263          	beq	a3,a1,2358 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2338:	00042783          	lw	a5,0(s0)
    233c:	00c79713          	slli	a4,a5,0xc
    2340:	fe075ce3          	bgez	a4,2338 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    2344:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2348:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    234c:	fff64683          	lbu	a3,-1(a2)
    2350:	f00682e3          	beqz	a3,2254 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2354:	feb692e3          	bne	a3,a1,2338 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2358:	00042783          	lw	a5,0(s0)
    235c:	00c79713          	slli	a4,a5,0xc
    2360:	fe075ce3          	bgez	a4,2358 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2364:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2368:	fd1ff06f          	j	2338 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    236c:	00082503          	lw	a0,0(a6)
    2370:	00480893          	addi	a7,a6,4
    2374:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2378:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    237c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2380:	00150513          	addi	a0,a0,1
    2384:	de0684e3          	beqz	a3,216c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2388:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    238c:	00d00593          	li	a1,13
    if (c == '\n') {
    2390:	02c68663          	beq	a3,a2,23bc <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2394:	00042783          	lw	a5,0(s0)
    2398:	00c79713          	slli	a4,a5,0xc
    239c:	fe075ce3          	bgez	a4,2394 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23a0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    23a4:	00054683          	lbu	a3,0(a0)
    23a8:	00150513          	addi	a0,a0,1
    23ac:	fe0692e3          	bnez	a3,2390 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    23b0:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    23b4:	000b0593          	mv	a1,s6
    23b8:	db5ff06f          	j	216c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23bc:	00042783          	lw	a5,0(s0)
    23c0:	00c79713          	slli	a4,a5,0xc
    23c4:	fe075ce3          	bgez	a4,23bc <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23c8:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23cc:	fc9ff06f          	j	2394 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    23d0:	01570e63          	beq	a4,s5,23ec <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23d4:	00042783          	lw	a5,0(s0)
    23d8:	00c79693          	slli	a3,a5,0xc
    23dc:	fe06dce3          	bgez	a3,23d4 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23e0:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    23e4:	00060593          	mv	a1,a2
}
    23e8:	d85ff06f          	j	216c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23ec:	00042783          	lw	a5,0(s0)
    23f0:	00c79693          	slli	a3,a5,0xc
    23f4:	fe06dce3          	bgez	a3,23ec <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23f8:	00d00793          	li	a5,13
    23fc:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2400:	fd5ff06f          	j	23d4 <neorv32_uart_vprintf+0x338>
            n = -n;
    2404:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2408:	00042783          	lw	a5,0(s0)
    240c:	00c79713          	slli	a4,a5,0xc
    2410:	fe075ce3          	bgez	a4,2408 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2414:	02d00793          	li	a5,45
    2418:	00f42223          	sw	a5,4(s0)
}
    241c:	e65ff06f          	j	2280 <neorv32_uart_vprintf+0x1e4>

00002420 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2420:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2424:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2428:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    242c:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2430:	00112e23          	sw	ra,28(sp)
    2434:	02d12623          	sw	a3,44(sp)
    2438:	02e12823          	sw	a4,48(sp)
    243c:	02f12a23          	sw	a5,52(sp)
    2440:	03012c23          	sw	a6,56(sp)
    2444:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2448:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    244c:	c51ff0ef          	jal	209c <neorv32_uart_vprintf>
  va_end(args);
}
    2450:	01c12083          	lw	ra,28(sp)
    2454:	04010113          	addi	sp,sp,64
    2458:	00008067          	ret

0000245c <strlen>:
    245c:	00357793          	andi	a5,a0,3
    2460:	00050713          	mv	a4,a0
    2464:	04079c63          	bnez	a5,24bc <strlen+0x60>
    2468:	7f7f86b7          	lui	a3,0x7f7f8
    246c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2470:	fff00593          	li	a1,-1
    2474:	00072603          	lw	a2,0(a4)
    2478:	00470713          	addi	a4,a4,4
    247c:	00d677b3          	and	a5,a2,a3
    2480:	00d787b3          	add	a5,a5,a3
    2484:	00c7e7b3          	or	a5,a5,a2
    2488:	00d7e7b3          	or	a5,a5,a3
    248c:	feb784e3          	beq	a5,a1,2474 <strlen+0x18>
    2490:	ffc74683          	lbu	a3,-4(a4)
    2494:	40a707b3          	sub	a5,a4,a0
    2498:	04068463          	beqz	a3,24e0 <strlen+0x84>
    249c:	ffd74683          	lbu	a3,-3(a4)
    24a0:	02068c63          	beqz	a3,24d8 <strlen+0x7c>
    24a4:	ffe74503          	lbu	a0,-2(a4)
    24a8:	00a03533          	snez	a0,a0
    24ac:	00f50533          	add	a0,a0,a5
    24b0:	ffe50513          	addi	a0,a0,-2
    24b4:	00008067          	ret
    24b8:	fa0688e3          	beqz	a3,2468 <strlen+0xc>
    24bc:	00074783          	lbu	a5,0(a4)
    24c0:	00170713          	addi	a4,a4,1
    24c4:	00377693          	andi	a3,a4,3
    24c8:	fe0798e3          	bnez	a5,24b8 <strlen+0x5c>
    24cc:	40a70733          	sub	a4,a4,a0
    24d0:	fff70513          	addi	a0,a4,-1
    24d4:	00008067          	ret
    24d8:	ffd78513          	addi	a0,a5,-3
    24dc:	00008067          	ret
    24e0:	ffc78513          	addi	a0,a5,-4
    24e4:	00008067          	ret
