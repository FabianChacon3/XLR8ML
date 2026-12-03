
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <main+0x720>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	24838393          	addi	t2,t2,584 # 327c <__crt0_copy_data_src_begin>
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
     120:	00003417          	auipc	s0,0x3
     124:	bb440413          	addi	s0,s0,-1100 # 2cd4 <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	bac48493          	addi	s1,s1,-1108 # 2cd4 <__fini_array_end>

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
     148:	f9c60613          	addi	a2,a2,-100 # 10e0 <main>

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
     184:	b5440413          	addi	s0,s0,-1196 # 2cd4 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00003497          	auipc	s1,0x3
     18c:	b4c48493          	addi	s1,s1,-1204 # 2cd4 <__fini_array_end>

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
}

#ifndef AFIB_HOST_CHECK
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

000001e4 <pool_2ch_hw.constprop.0>:
}

static void pool_2ch_hw(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                        uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    if (stride == 2U) {
     1e4:	00200793          	li	a5,2
     1e8:	08f68063          	beq	a3,a5,268 <pool_2ch_hw.constprop.0+0x84>
        if (len_in & 1U) {
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
        }
    } else {
        regs[REG_VEC_PCFG] = 0U;
     1ec:	f0000337          	lui	t1,0xf0000
     1f0:	10032423          	sw	zero,264(t1) # f0000108 <__crt0_stack_top+0x6fff0108>
        regs[REG_VEC_PMAX] = in->words[0];
     1f4:	00052783          	lw	a5,0(a0)
        const uint32_t pairs_w = len_in >> 1;
     1f8:	00165e13          	srli	t3,a2,0x1
        regs[REG_VEC_PMAX] = in->words[0];
     1fc:	10f32623          	sw	a5,268(t1)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     200:	020e0e63          	beqz	t3,23c <pool_2ch_hw.constprop.0+0x58>
            regs[REG_VEC_PMAX] = in->words[k];
            out->words[k - 1U] = regs[reg_out];
     204:	00271713          	slli	a4,a4,0x2
     208:	00670733          	add	a4,a4,t1
     20c:	001e0e13          	addi	t3,t3,1
     210:	00450813          	addi	a6,a0,4
     214:	00058693          	mv	a3,a1
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     218:	00100793          	li	a5,1
            regs[REG_VEC_PMAX] = in->words[k];
     21c:	00082883          	lw	a7,0(a6)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     220:	00178793          	addi	a5,a5,1
     224:	00480813          	addi	a6,a6,4
            regs[REG_VEC_PMAX] = in->words[k];
     228:	11132623          	sw	a7,268(t1)
            out->words[k - 1U] = regs[reg_out];
     22c:	00072883          	lw	a7,0(a4)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     230:	00468693          	addi	a3,a3,4
            out->words[k - 1U] = regs[reg_out];
     234:	ff16ae23          	sw	a7,-4(a3)
        for (uint32_t k = 1U; k <= pairs_w; ++k) {
     238:	fefe12e3          	bne	t3,a5,21c <pool_2ch_hw.constprop.0+0x38>
        }
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     23c:	00161793          	slli	a5,a2,0x1
     240:	00f50733          	add	a4,a0,a5
     244:	ffe70703          	lb	a4,-2(a4)
     248:	00f587b3          	add	a5,a1,a5
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     24c:	00161613          	slli	a2,a2,0x1
        out->bytes[(len_in - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     250:	fee78f23          	sb	a4,-2(a5)
        out->bytes[(len_in - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     254:	00c50533          	add	a0,a0,a2
     258:	fff50783          	lb	a5,-1(a0)
     25c:	00c585b3          	add	a1,a1,a2
     260:	fef58fa3          	sb	a5,-1(a1)
    }
}
     264:	00008067          	ret
        regs[REG_VEC_PCFG] = 1U;
     268:	f0000837          	lui	a6,0xf0000
     26c:	00100793          	li	a5,1
     270:	10f82423          	sw	a5,264(a6) # f0000108 <__crt0_stack_top+0x6fff0108>
        const uint32_t full_words = (len_in >> 2);
     274:	00265313          	srli	t1,a2,0x2
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     278:	04030063          	beqz	t1,2b8 <pool_2ch_hw.constprop.0+0xd4>
            out->words[ow] = regs[reg_out];
     27c:	00271713          	slli	a4,a4,0x2
     280:	00231313          	slli	t1,t1,0x2
     284:	010707b3          	add	a5,a4,a6
     288:	00658333          	add	t1,a1,t1
     28c:	00050693          	mv	a3,a0
     290:	00058713          	mv	a4,a1
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     294:	0006a883          	lw	a7,0(a3)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     298:	00470713          	addi	a4,a4,4
     29c:	00868693          	addi	a3,a3,8
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     2a0:	11182623          	sw	a7,268(a6)
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
     2a4:	ffc6a883          	lw	a7,-4(a3)
     2a8:	11182623          	sw	a7,268(a6)
            out->words[ow] = regs[reg_out];
     2ac:	0007a883          	lw	a7,0(a5)
     2b0:	ff172e23          	sw	a7,-4(a4)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     2b4:	fe6710e3          	bne	a4,t1,294 <pool_2ch_hw.constprop.0+0xb0>
        if (len_in & 1U) {
     2b8:	00167793          	andi	a5,a2,1
     2bc:	fa0784e3          	beqz	a5,264 <pool_2ch_hw.constprop.0+0x80>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     2c0:	00161793          	slli	a5,a2,0x1
     2c4:	00f507b3          	add	a5,a0,a5
     2c8:	ffe78683          	lb	a3,-2(a5)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2cc:	00160793          	addi	a5,a2,1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     2d0:	ffe7f793          	andi	a5,a5,-2
     2d4:	00f587b3          	add	a5,a1,a5
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     2d8:	00161713          	slli	a4,a2,0x1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     2dc:	fed78f23          	sb	a3,-2(a5)
            out->bytes[(len_out - 1U) * 2U + 1U] = in->bytes[(len_in - 1U) * 2U + 1U];
     2e0:	00e50733          	add	a4,a0,a4
     2e4:	fff70783          	lb	a5,-1(a4)
     2e8:	00c58633          	add	a2,a1,a2
     2ec:	00f60023          	sb	a5,0(a2)
     2f0:	00008067          	ret

000002f4 <conv1d_sw.constprop.0>:
    const uint32_t shift = q_shift[ch];
     2f4:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) void conv1d_sw(
     2f8:	f3010113          	addi	sp,sp,-208
    const uint32_t shift = q_shift[ch];
     2fc:	00078793          	mv	a5,a5
static __attribute__((noinline)) void conv1d_sw(
     300:	0b912423          	sw	s9,168(sp)
    const uint32_t shift = q_shift[ch];
     304:	0007ac83          	lw	s9,0(a5) # 80000000 <q_shift>
static __attribute__((noinline)) void conv1d_sw(
     308:	0ba12223          	sw	s10,164(sp)
    const int32_t corrected = raw + q_bias[ch];
     30c:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
    const uint32_t shift = q_shift[ch];
     310:	0047ad03          	lw	s10,4(a5)
    const int32_t corrected = raw + q_bias[ch];
     314:	0006a603          	lw	a2,0(a3)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     318:	00100793          	li	a5,1
    const int32_t corrected = raw + q_bias[ch];
     31c:	0046a683          	lw	a3,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     320:	80000737          	lui	a4,0x80000
     324:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
static __attribute__((noinline)) void conv1d_sw(
     328:	0b512c23          	sw	s5,184(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     32c:	01979ab3          	sll	s5,a5,s9
static __attribute__((noinline)) void conv1d_sw(
     330:	0d312023          	sw	s3,192(sp)
     334:	0b412e23          	sw	s4,188(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     338:	00072983          	lw	s3,0(a4)
     33c:	00472a03          	lw	s4,4(a4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     340:	01a797b3          	sll	a5,a5,s10
     344:	80001737          	lui	a4,0x80001
     348:	fffa8a93          	addi	s5,s5,-1
    const int32_t corrected = raw + q_bias[ch];
     34c:	00d12823          	sw	a3,16(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     350:	fff78393          	addi	t2,a5,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     354:	001ade93          	srli	t4,s5,0x1
     358:	c2c70793          	addi	a5,a4,-980 # 80000c2c <buf_skip>
     35c:	80003e37          	lui	t3,0x80003
     360:	80003337          	lui	t1,0x80003
     364:	800038b7          	lui	a7,0x80003
     368:	80003837          	lui	a6,0x80003
     36c:	80003537          	lui	a0,0x80003
     370:	800005b7          	lui	a1,0x80000
     374:	800006b7          	lui	a3,0x80000
     378:	06f12823          	sw	a5,112(sp)
     37c:	01d12623          	sw	t4,12(sp)
     380:	c3880813          	addi	a6,a6,-968 # 80002c38 <buf0+0x4>
     384:	0013de93          	srli	t4,t2,0x1
     388:	02658593          	addi	a1,a1,38 # 80000026 <w_buf+0x2>
     38c:	80000737          	lui	a4,0x80000
     390:	800007b7          	lui	a5,0x80000
     394:	c35e0e13          	addi	t3,t3,-971 # 80002c35 <buf0+0x1>
     398:	c3630313          	addi	t1,t1,-970 # 80002c36 <buf0+0x2>
     39c:	c3788893          	addi	a7,a7,-969 # 80002c37 <buf0+0x3>
     3a0:	c3950513          	addi	a0,a0,-967 # 80002c39 <buf0+0x5>
     3a4:	02868693          	addi	a3,a3,40 # 80000028 <w_buf+0x4>
static __attribute__((noinline)) void conv1d_sw(
     3a8:	0c812623          	sw	s0,204(sp)
     3ac:	0c912423          	sw	s1,200(sp)
     3b0:	0d212223          	sw	s2,196(sp)
     3b4:	0b612a23          	sw	s6,180(sp)
     3b8:	0b712823          	sw	s7,176(sp)
     3bc:	0b812623          	sw	s8,172(sp)
     3c0:	0bb12023          	sw	s11,160(sp)
    const int32_t corrected = raw + q_bias[ch];
     3c4:	00c12423          	sw	a2,8(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3c8:	01d12a23          	sw	t4,20(sp)
     3cc:	80000637          	lui	a2,0x80000
     3d0:	03012223          	sw	a6,36(sp)
     3d4:	02b12823          	sw	a1,48(sp)
     3d8:	02c78793          	addi	a5,a5,44 # 8000002c <w_buf+0x8>
     3dc:	01c12c23          	sw	t3,24(sp)
     3e0:	00612e23          	sw	t1,28(sp)
     3e4:	03112023          	sw	a7,32(sp)
     3e8:	02a12423          	sw	a0,40(sp)
     3ec:	02d12c23          	sw	a3,56(sp)
     3f0:	02a70713          	addi	a4,a4,42 # 8000002a <w_buf+0x6>
     3f4:	07012e83          	lw	t4,112(sp)
     3f8:	80000f37          	lui	t5,0x80000
     3fc:	04e12023          	sw	a4,64(sp)
     400:	04f12423          	sw	a5,72(sp)
     404:	02e60793          	addi	a5,a2,46 # 8000002e <w_buf+0xa>
     408:	80000fb7          	lui	t6,0x80000
     40c:	04f12823          	sw	a5,80(sp)
     410:	030f0793          	addi	a5,t5,48 # 80000030 <w_buf+0xc>
     414:	80000437          	lui	s0,0x80000
     418:	04f12c23          	sw	a5,88(sp)
     41c:	032f8793          	addi	a5,t6,50 # 80000032 <w_buf+0xe>
     420:	800004b7          	lui	s1,0x80000
     424:	06f12023          	sw	a5,96(sp)
     428:	03440793          	addi	a5,s0,52 # 80000034 <w_buf+0x10>
     42c:	80000937          	lui	s2,0x80000
     430:	06f12423          	sw	a5,104(sp)
     434:	02548793          	addi	a5,s1,37 # 80000025 <w_buf+0x1>
     438:	80000db7          	lui	s11,0x80000
     43c:	02f12623          	sw	a5,44(sp)
     440:	02790793          	addi	a5,s2,39 # 80000027 <w_buf+0x3>
     444:	02f12a23          	sw	a5,52(sp)
     448:	029d8793          	addi	a5,s11,41 # 80000029 <w_buf+0x5>
     44c:	02f12e23          	sw	a5,60(sp)
     450:	800007b7          	lui	a5,0x80000
     454:	02b78793          	addi	a5,a5,43 # 8000002b <w_buf+0x7>
     458:	04f12223          	sw	a5,68(sp)
     45c:	800007b7          	lui	a5,0x80000
     460:	02d78793          	addi	a5,a5,45 # 8000002d <w_buf+0x9>
     464:	04f12623          	sw	a5,76(sp)
     468:	800007b7          	lui	a5,0x80000
     46c:	02f78793          	addi	a5,a5,47 # 8000002f <w_buf+0xb>
     470:	04f12a23          	sw	a5,84(sp)
     474:	800007b7          	lui	a5,0x80000
     478:	03178793          	addi	a5,a5,49 # 80000031 <w_buf+0xd>
     47c:	04f12e23          	sw	a5,92(sp)
     480:	800007b7          	lui	a5,0x80000
     484:	03378793          	addi	a5,a5,51 # 80000033 <w_buf+0xf>
     488:	06f12223          	sw	a5,100(sp)
     48c:	800007b7          	lui	a5,0x80000
     490:	03578793          	addi	a5,a5,53 # 80000035 <w_buf+0x11>
     494:	06f12623          	sw	a5,108(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     498:	800007b7          	lui	a5,0x80000
     49c:	03678793          	addi	a5,a5,54 # 80000036 <w_buf+0x12>
     4a0:	06f12a23          	sw	a5,116(sp)
     4a4:	800007b7          	lui	a5,0x80000
     4a8:	03778793          	addi	a5,a5,55 # 80000037 <w_buf+0x13>
     4ac:	06f12c23          	sw	a5,120(sp)
     4b0:	800007b7          	lui	a5,0x80000
     4b4:	03878793          	addi	a5,a5,56 # 80000038 <w_buf+0x14>
     4b8:	06f12e23          	sw	a5,124(sp)
     4bc:	800007b7          	lui	a5,0x80000
     4c0:	03978793          	addi	a5,a5,57 # 80000039 <w_buf+0x15>
     4c4:	08f12023          	sw	a5,128(sp)
     4c8:	800007b7          	lui	a5,0x80000
     4cc:	03a78793          	addi	a5,a5,58 # 8000003a <w_buf+0x16>
     4d0:	08f12223          	sw	a5,132(sp)
     4d4:	800007b7          	lui	a5,0x80000
     4d8:	03b78793          	addi	a5,a5,59 # 8000003b <w_buf+0x17>
     4dc:	08f12423          	sw	a5,136(sp)
     4e0:	800007b7          	lui	a5,0x80000
     4e4:	03c78793          	addi	a5,a5,60 # 8000003c <w_buf+0x18>
     4e8:	08f12623          	sw	a5,140(sp)
     4ec:	800007b7          	lui	a5,0x80000
     4f0:	03d78793          	addi	a5,a5,61 # 8000003d <w_buf+0x19>
     4f4:	08f12823          	sw	a5,144(sp)
     4f8:	800007b7          	lui	a5,0x80000
     4fc:	03e78793          	addi	a5,a5,62 # 8000003e <w_buf+0x1a>
     500:	08f12a23          	sw	a5,148(sp)
     504:	800007b7          	lui	a5,0x80000
     508:	03f78793          	addi	a5,a5,63 # 8000003f <w_buf+0x1b>
     50c:	08f12c23          	sw	a5,152(sp)
     510:	800007b7          	lui	a5,0x80000
     514:	800032b7          	lui	t0,0x80003
     518:	80003b37          	lui	s6,0x80003
     51c:	80003bb7          	lui	s7,0x80003
     520:	80003c37          	lui	s8,0x80003
     524:	800005b7          	lui	a1,0x80000
     528:	04078793          	addi	a5,a5,64 # 80000040 <w_buf+0x1c>
     52c:	c3428293          	addi	t0,t0,-972 # 80002c34 <buf0>
     530:	c3ab0b13          	addi	s6,s6,-966 # 80002c3a <buf0+0x6>
     534:	c3bb8b93          	addi	s7,s7,-965 # 80002c3b <buf0+0x7>
     538:	c3cc0c13          	addi	s8,s8,-964 # 80002c3c <buf0+0x8>
     53c:	02458813          	addi	a6,a1,36 # 80000024 <w_buf>
     540:	08f12e23          	sw	a5,156(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     544:	ff900613          	li	a2,-7
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     548:	41f65793          	srai	a5,a2,0x1f
     54c:	40c008b3          	neg	a7,a2
     550:	00f8f8b3          	and	a7,a7,a5
                const int32_t a = in_ptr[ic];
     554:	01160333          	add	t1,a2,a7
     558:	006285b3          	add	a1,t0,t1
     55c:	00058f83          	lb	t6,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     560:	03812583          	lw	a1,56(sp)
            const int8_t *w_ptr = w + tap * c_in * c_out;
     564:	00189793          	slli	a5,a7,0x1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     568:	03012703          	lw	a4,48(sp)
     56c:	00f585b3          	add	a1,a1,a5
     570:	00058f03          	lb	t5,0(a1)
                const int32_t a = in_ptr[ic];
     574:	02012583          	lw	a1,32(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     578:	00f70533          	add	a0,a4,a5
                const int32_t a = in_ptr[ic];
     57c:	01812703          	lw	a4,24(sp)
     580:	00658e33          	add	t3,a1,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     584:	04012583          	lw	a1,64(sp)
                const int32_t a = in_ptr[ic];
     588:	000e0903          	lb	s2,0(t3)
     58c:	006706b3          	add	a3,a4,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     590:	00f585b3          	add	a1,a1,a5
     594:	00058e03          	lb	t3,0(a1)
                const int32_t a = in_ptr[ic];
     598:	02412583          	lw	a1,36(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     59c:	00f80733          	add	a4,a6,a5
     5a0:	00070d83          	lb	s11,0(a4)
                const int32_t a = in_ptr[ic];
     5a4:	00658433          	add	s0,a1,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5a8:	04812583          	lw	a1,72(sp)
                const int32_t a = in_ptr[ic];
     5ac:	00040483          	lb	s1,0(s0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5b0:	03fd8db3          	mul	s11,s11,t6
     5b4:	00f585b3          	add	a1,a1,a5
     5b8:	00058403          	lb	s0,0(a1)
     5bc:	02c12583          	lw	a1,44(sp)
                const int32_t a = in_ptr[ic];
     5c0:	01c12703          	lw	a4,28(sp)
     5c4:	00068683          	lb	a3,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5c8:	00f585b3          	add	a1,a1,a5
     5cc:	00058583          	lb	a1,0(a1)
     5d0:	00050503          	lb	a0,0(a0)
                const int32_t a = in_ptr[ic];
     5d4:	00670733          	add	a4,a4,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5d8:	03f585b3          	mul	a1,a1,t6
     5dc:	03412f83          	lw	t6,52(sp)
                const int32_t a = in_ptr[ic];
     5e0:	00070703          	lb	a4,0(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5e4:	00ff8fb3          	add	t6,t6,a5
     5e8:	000f8f83          	lb	t6,0(t6)
     5ec:	02d50533          	mul	a0,a0,a3
     5f0:	02df8fb3          	mul	t6,t6,a3
     5f4:	03c12683          	lw	a3,60(sp)
     5f8:	01b50533          	add	a0,a0,s11
     5fc:	00f686b3          	add	a3,a3,a5
     600:	00068683          	lb	a3,0(a3)
                const int32_t a = in_ptr[ic];
     604:	02812d83          	lw	s11,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     608:	02ef0f33          	mul	t5,t5,a4
                const int32_t a = in_ptr[ic];
     60c:	006d8db3          	add	s11,s11,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     610:	01f585b3          	add	a1,a1,t6
     614:	04412f83          	lw	t6,68(sp)
                const int32_t a = in_ptr[ic];
     618:	000d8d83          	lb	s11,0(s11)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     61c:	02e686b3          	mul	a3,a3,a4
     620:	04c12703          	lw	a4,76(sp)
     624:	00ff8fb3          	add	t6,t6,a5
     628:	01e50533          	add	a0,a0,t5
     62c:	05012f03          	lw	t5,80(sp)
     630:	000f8f83          	lb	t6,0(t6)
     634:	00f70733          	add	a4,a4,a5
     638:	00070703          	lb	a4,0(a4)
     63c:	00ff0f33          	add	t5,t5,a5
     640:	000f0f03          	lb	t5,0(t5)
     644:	032e0e33          	mul	t3,t3,s2
     648:	00d585b3          	add	a1,a1,a3
     64c:	05412683          	lw	a3,84(sp)
     650:	00f686b3          	add	a3,a3,a5
     654:	00068683          	lb	a3,0(a3)
     658:	032f8fb3          	mul	t6,t6,s2
                const int32_t a = in_ptr[ic];
     65c:	006b0933          	add	s2,s6,t1
     660:	00090903          	lb	s2,0(s2)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     664:	01c50533          	add	a0,a0,t3
     668:	05812e03          	lw	t3,88(sp)
     66c:	02940433          	mul	s0,s0,s1
     670:	00fe0e33          	add	t3,t3,a5
     674:	000e0e03          	lb	t3,0(t3)
     678:	01f585b3          	add	a1,a1,t6
     67c:	05c12f83          	lw	t6,92(sp)
     680:	02970733          	mul	a4,a4,s1
                const int32_t a = in_ptr[ic];
     684:	006b84b3          	add	s1,s7,t1
     688:	006c0333          	add	t1,s8,t1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     68c:	00850533          	add	a0,a0,s0
                const int32_t a = in_ptr[ic];
     690:	00030403          	lb	s0,0(t1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     694:	06012303          	lw	t1,96(sp)
     698:	00ff8fb3          	add	t6,t6,a5
     69c:	03bf0f33          	mul	t5,t5,s11
     6a0:	000f8f83          	lb	t6,0(t6)
     6a4:	00f30333          	add	t1,t1,a5
     6a8:	00e585b3          	add	a1,a1,a4
     6ac:	06412703          	lw	a4,100(sp)
                const int32_t a = in_ptr[ic];
     6b0:	00048483          	lb	s1,0(s1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6b4:	00030303          	lb	t1,0(t1)
     6b8:	03b68db3          	mul	s11,a3,s11
     6bc:	06812683          	lw	a3,104(sp)
     6c0:	00f70733          	add	a4,a4,a5
     6c4:	01e50f33          	add	t5,a0,t5
     6c8:	06c12503          	lw	a0,108(sp)
     6cc:	00070703          	lb	a4,0(a4)
     6d0:	00f686b3          	add	a3,a3,a5
     6d4:	00f50533          	add	a0,a0,a5
     6d8:	00068683          	lb	a3,0(a3)
     6dc:	00050503          	lb	a0,0(a0)
     6e0:	032e0e33          	mul	t3,t3,s2
     6e4:	01b58db3          	add	s11,a1,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6e8:	00988593          	addi	a1,a7,9
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6ec:	032f8fb3          	mul	t6,t6,s2
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6f0:	01000913          	li	s2,16
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6f4:	01cf0e33          	add	t3,t5,t3
     6f8:	02930333          	mul	t1,t1,s1
     6fc:	01fd8db3          	add	s11,s11,t6
     700:	02970733          	mul	a4,a4,s1
     704:	006e0333          	add	t1,t3,t1
     708:	028686b3          	mul	a3,a3,s0
     70c:	00ed8733          	add	a4,s11,a4
     710:	02850533          	mul	a0,a0,s0
     714:	00d306b3          	add	a3,t1,a3
     718:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     71c:	19258a63          	beq	a1,s2,8b0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     720:	07412503          	lw	a0,116(sp)
                const int32_t a = in_ptr[ic];
     724:	00b605b3          	add	a1,a2,a1
     728:	00b285b3          	add	a1,t0,a1
     72c:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     730:	00a785b3          	add	a1,a5,a0
     734:	00058303          	lb	t1,0(a1)
     738:	07812583          	lw	a1,120(sp)
     73c:	03c30333          	mul	t1,t1,t3
     740:	00b785b3          	add	a1,a5,a1
     744:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     748:	00a88593          	addi	a1,a7,10
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     74c:	03c50533          	mul	a0,a0,t3
     750:	006686b3          	add	a3,a3,t1
     754:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     758:	15258c63          	beq	a1,s2,8b0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     75c:	07c12503          	lw	a0,124(sp)
                const int32_t a = in_ptr[ic];
     760:	00b605b3          	add	a1,a2,a1
     764:	00b285b3          	add	a1,t0,a1
     768:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     76c:	00a785b3          	add	a1,a5,a0
     770:	00058303          	lb	t1,0(a1)
     774:	08012583          	lw	a1,128(sp)
     778:	03c30333          	mul	t1,t1,t3
     77c:	00b785b3          	add	a1,a5,a1
     780:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     784:	00b88593          	addi	a1,a7,11
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     788:	03c50533          	mul	a0,a0,t3
     78c:	006686b3          	add	a3,a3,t1
     790:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     794:	11258e63          	beq	a1,s2,8b0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     798:	08412503          	lw	a0,132(sp)
                const int32_t a = in_ptr[ic];
     79c:	00b605b3          	add	a1,a2,a1
     7a0:	00b285b3          	add	a1,t0,a1
     7a4:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7a8:	00a785b3          	add	a1,a5,a0
     7ac:	00058303          	lb	t1,0(a1)
     7b0:	08812583          	lw	a1,136(sp)
     7b4:	03c30333          	mul	t1,t1,t3
     7b8:	00b785b3          	add	a1,a5,a1
     7bc:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7c0:	00c88593          	addi	a1,a7,12
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7c4:	03c50533          	mul	a0,a0,t3
     7c8:	006686b3          	add	a3,a3,t1
     7cc:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7d0:	0f258063          	beq	a1,s2,8b0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7d4:	08c12503          	lw	a0,140(sp)
                const int32_t a = in_ptr[ic];
     7d8:	00b605b3          	add	a1,a2,a1
     7dc:	00b285b3          	add	a1,t0,a1
     7e0:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7e4:	00a785b3          	add	a1,a5,a0
     7e8:	00058303          	lb	t1,0(a1)
     7ec:	09012583          	lw	a1,144(sp)
     7f0:	03c30333          	mul	t1,t1,t3
     7f4:	00b785b3          	add	a1,a5,a1
     7f8:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7fc:	00d88593          	addi	a1,a7,13
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     800:	03c50533          	mul	a0,a0,t3
     804:	006686b3          	add	a3,a3,t1
     808:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     80c:	0b258263          	beq	a1,s2,8b0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     810:	09412503          	lw	a0,148(sp)
                const int32_t a = in_ptr[ic];
     814:	00b605b3          	add	a1,a2,a1
     818:	00b285b3          	add	a1,t0,a1
     81c:	00058e03          	lb	t3,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     820:	00a785b3          	add	a1,a5,a0
     824:	00058303          	lb	t1,0(a1)
     828:	09812583          	lw	a1,152(sp)
     82c:	03c30333          	mul	t1,t1,t3
     830:	00b785b3          	add	a1,a5,a1
     834:	00058503          	lb	a0,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     838:	00e88593          	addi	a1,a7,14
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     83c:	03c50533          	mul	a0,a0,t3
     840:	006686b3          	add	a3,a3,t1
     844:	00a70733          	add	a4,a4,a0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     848:	07258463          	beq	a1,s2,8b0 <conv1d_sw.constprop.0+0x5bc>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     84c:	09c12303          	lw	t1,156(sp)
     850:	80000537          	lui	a0,0x80000
                const int32_t a = in_ptr[ic];
     854:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     858:	04150513          	addi	a0,a0,65 # 80000041 <w_buf+0x1d>
                const int32_t a = in_ptr[ic];
     85c:	00b285b3          	add	a1,t0,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     860:	00a78533          	add	a0,a5,a0
     864:	006787b3          	add	a5,a5,t1
     868:	00078783          	lb	a5,0(a5)
                const int32_t a = in_ptr[ic];
     86c:	00058303          	lb	t1,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     870:	00050583          	lb	a1,0(a0)
     874:	026787b3          	mul	a5,a5,t1
     878:	026585b3          	mul	a1,a1,t1
     87c:	00f686b3          	add	a3,a3,a5
     880:	00b70733          	add	a4,a4,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     884:	02089663          	bnez	a7,8b0 <conv1d_sw.constprop.0+0x5bc>
                const int32_t a = in_ptr[ic];
     888:	800037b7          	lui	a5,0x80003
     88c:	c4378793          	addi	a5,a5,-957 # 80002c43 <buf0+0xf>
     890:	00c787b3          	add	a5,a5,a2
     894:	00078503          	lb	a0,0(a5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     898:	01e80583          	lb	a1,30(a6)
     89c:	01f80783          	lb	a5,31(a6)
     8a0:	02a585b3          	mul	a1,a1,a0
     8a4:	02a787b3          	mul	a5,a5,a0
     8a8:	00b686b3          	add	a3,a3,a1
     8ac:	00f70733          	add	a4,a4,a5
    const int32_t corrected = raw + q_bias[ch];
     8b0:	00812783          	lw	a5,8(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     8b4:	400008b7          	lui	a7,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     8b8:	00000513          	li	a0,0
    const int32_t corrected = raw + q_bias[ch];
     8bc:	00d787b3          	add	a5,a5,a3
    const int64_t product = (int64_t)corrected * q_mult[ch];
     8c0:	033785b3          	mul	a1,a5,s3
     8c4:	033796b3          	mulh	a3,a5,s3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     8c8:	011587b3          	add	a5,a1,a7
     8cc:	00b7b5b3          	sltu	a1,a5,a1
     8d0:	01f7d793          	srli	a5,a5,0x1f
     8d4:	00d586b3          	add	a3,a1,a3
     8d8:	00169693          	slli	a3,a3,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     8dc:	00c12583          	lw	a1,12(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     8e0:	00f687b3          	add	a5,a3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     8e4:	01f7d693          	srli	a3,a5,0x1f
     8e8:	00b686b3          	add	a3,a3,a1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     8ec:	00faf5b3          	and	a1,s5,a5
     8f0:	00b6b6b3          	sltu	a3,a3,a1
     8f4:	4197d7b3          	sra	a5,a5,s9
     8f8:	00f687b3          	add	a5,a3,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     8fc:	0007c863          	bltz	a5,90c <conv1d_sw.constprop.0+0x618>
     900:	07f00513          	li	a0,127
     904:	00f54463          	blt	a0,a5,90c <conv1d_sw.constprop.0+0x618>
     908:	00078513          	mv	a0,a5
    const int32_t corrected = raw + q_bias[ch];
     90c:	01012783          	lw	a5,16(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     910:	00ae8023          	sb	a0,0(t4)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     914:	00000593          	li	a1,0
    const int32_t corrected = raw + q_bias[ch];
     918:	00e78733          	add	a4,a5,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     91c:	034706b3          	mul	a3,a4,s4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     920:	400007b7          	lui	a5,0x40000
    const int64_t product = (int64_t)corrected * q_mult[ch];
     924:	03471733          	mulh	a4,a4,s4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     928:	00f687b3          	add	a5,a3,a5
     92c:	00d7b6b3          	sltu	a3,a5,a3
     930:	01f7d793          	srli	a5,a5,0x1f
     934:	00e68733          	add	a4,a3,a4
     938:	00171713          	slli	a4,a4,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     93c:	01412683          	lw	a3,20(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     940:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     944:	01f7d713          	srli	a4,a5,0x1f
     948:	00d70733          	add	a4,a4,a3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     94c:	00f3f6b3          	and	a3,t2,a5
     950:	00d73733          	sltu	a4,a4,a3
     954:	41a7d7b3          	sra	a5,a5,s10
     958:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     95c:	0007c863          	bltz	a5,96c <conv1d_sw.constprop.0+0x678>
     960:	07f00593          	li	a1,127
     964:	00f5c463          	blt	a1,a5,96c <conv1d_sw.constprop.0+0x678>
     968:	00078593          	mv	a1,a5
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     96c:	00be80a3          	sb	a1,1(t4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     970:	00160613          	addi	a2,a2,1
     974:	7f200793          	li	a5,2034
     978:	002e8e93          	addi	t4,t4,2
     97c:	bcf616e3          	bne	a2,a5,548 <conv1d_sw.constprop.0+0x254>
     980:	07012783          	lw	a5,112(sp)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     984:	7f900913          	li	s2,2041
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     988:	400004b7          	lui	s1,0x40000
     98c:	7f378593          	addi	a1,a5,2035 # 400007f3 <__neorv32_ram_size+0x3fff07f3>
     990:	7ff58593          	addi	a1,a1,2047
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     994:	7fa00d93          	li	s11,2042
                const int32_t a = in_ptr[ic];
     998:	02012503          	lw	a0,32(sp)
     99c:	01812783          	lw	a5,24(sp)
     9a0:	00c28733          	add	a4,t0,a2
     9a4:	00c50533          	add	a0,a0,a2
     9a8:	00050e03          	lb	t3,0(a0)
     9ac:	02412503          	lw	a0,36(sp)
     9b0:	00c787b3          	add	a5,a5,a2
     9b4:	00078303          	lb	t1,0(a5)
     9b8:	00c50533          	add	a0,a0,a2
     9bc:	00050f83          	lb	t6,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9c0:	00280783          	lb	a5,2(a6)
     9c4:	00380503          	lb	a0,3(a6)
                const int32_t a = in_ptr[ic];
     9c8:	00070e83          	lb	t4,0(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9cc:	80000737          	lui	a4,0x80000
     9d0:	02470f03          	lb	t5,36(a4) # 80000024 <w_buf>
                const int32_t a = in_ptr[ic];
     9d4:	01c12703          	lw	a4,28(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9d8:	026787b3          	mul	a5,a5,t1
     9dc:	00480683          	lb	a3,4(a6)
                const int32_t a = in_ptr[ic];
     9e0:	00c70733          	add	a4,a4,a2
     9e4:	00070703          	lb	a4,0(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     9e8:	00680403          	lb	s0,6(a6)
     9ec:	00880883          	lb	a7,8(a6)
     9f0:	02650533          	mul	a0,a0,t1
     9f4:	00180303          	lb	t1,1(a6)
     9f8:	03df0f33          	mul	t5,t5,t4
     9fc:	03d30333          	mul	t1,t1,t4
     a00:	00580e83          	lb	t4,5(a6)
     a04:	01e787b3          	add	a5,a5,t5
                const int32_t a = in_ptr[ic];
     a08:	02812f03          	lw	t5,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a0c:	02e686b3          	mul	a3,a3,a4
                const int32_t a = in_ptr[ic];
     a10:	00cf0f33          	add	t5,t5,a2
     a14:	000f0f03          	lb	t5,0(t5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a18:	00650533          	add	a0,a0,t1
     a1c:	00780303          	lb	t1,7(a6)
     a20:	02ee8eb3          	mul	t4,t4,a4
     a24:	00980703          	lb	a4,9(a6)
     a28:	00d787b3          	add	a5,a5,a3
     a2c:	00a80683          	lb	a3,10(a6)
     a30:	03c40433          	mul	s0,s0,t3
     a34:	01d50533          	add	a0,a0,t4
                const int32_t a = in_ptr[ic];
     a38:	00cb0eb3          	add	t4,s6,a2
     a3c:	000e8e83          	lb	t4,0(t4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a40:	03c30333          	mul	t1,t1,t3
     a44:	00b80e03          	lb	t3,11(a6)
     a48:	008787b3          	add	a5,a5,s0
     a4c:	00c80403          	lb	s0,12(a6)
     a50:	03f888b3          	mul	a7,a7,t6
     a54:	00650333          	add	t1,a0,t1
                const int32_t a = in_ptr[ic];
     a58:	00cb8533          	add	a0,s7,a2
     a5c:	00050503          	lb	a0,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     a60:	03f70733          	mul	a4,a4,t6
     a64:	00d80f83          	lb	t6,13(a6)
     a68:	011788b3          	add	a7,a5,a7
     a6c:	00e80783          	lb	a5,14(a6)
     a70:	03e686b3          	mul	a3,a3,t5
     a74:	00e30733          	add	a4,t1,a4
     a78:	00f80303          	lb	t1,15(a6)
     a7c:	03ee0e33          	mul	t3,t3,t5
     a80:	00d886b3          	add	a3,a7,a3
     a84:	03d40433          	mul	s0,s0,t4
     a88:	01c708b3          	add	a7,a4,t3
     a8c:	03df8fb3          	mul	t6,t6,t4
     a90:	00868733          	add	a4,a3,s0
     a94:	02a30333          	mul	t1,t1,a0
     a98:	02a786b3          	mul	a3,a5,a0
     a9c:	01f887b3          	add	a5,a7,t6
     aa0:	006787b3          	add	a5,a5,t1
     aa4:	00d70733          	add	a4,a4,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     aa8:	13260e63          	beq	a2,s2,be4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     aac:	00cc06b3          	add	a3,s8,a2
     ab0:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     ab4:	01080503          	lb	a0,16(a6)
     ab8:	01180683          	lb	a3,17(a6)
     abc:	03150533          	mul	a0,a0,a7
     ac0:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     ac4:	7f800893          	li	a7,2040
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     ac8:	00a70733          	add	a4,a4,a0
     acc:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     ad0:	11160a63          	beq	a2,a7,be4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     ad4:	800036b7          	lui	a3,0x80003
     ad8:	c3d68693          	addi	a3,a3,-963 # 80002c3d <buf0+0x9>
     adc:	00d606b3          	add	a3,a2,a3
     ae0:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     ae4:	01280503          	lb	a0,18(a6)
     ae8:	01380683          	lb	a3,19(a6)
     aec:	03150533          	mul	a0,a0,a7
     af0:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     af4:	7f700893          	li	a7,2039
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     af8:	00a70733          	add	a4,a4,a0
     afc:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b00:	0f160263          	beq	a2,a7,be4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     b04:	800036b7          	lui	a3,0x80003
     b08:	c3e68693          	addi	a3,a3,-962 # 80002c3e <buf0+0xa>
     b0c:	00d606b3          	add	a3,a2,a3
     b10:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b14:	01480503          	lb	a0,20(a6)
     b18:	01580683          	lb	a3,21(a6)
     b1c:	03150533          	mul	a0,a0,a7
     b20:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b24:	7f600893          	li	a7,2038
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b28:	00a70733          	add	a4,a4,a0
     b2c:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b30:	0b160a63          	beq	a2,a7,be4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     b34:	800036b7          	lui	a3,0x80003
     b38:	c3f68693          	addi	a3,a3,-961 # 80002c3f <buf0+0xb>
     b3c:	00d606b3          	add	a3,a2,a3
     b40:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b44:	01680503          	lb	a0,22(a6)
     b48:	01780683          	lb	a3,23(a6)
     b4c:	03150533          	mul	a0,a0,a7
     b50:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b54:	7f500893          	li	a7,2037
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b58:	00a70733          	add	a4,a4,a0
     b5c:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b60:	09160263          	beq	a2,a7,be4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     b64:	800036b7          	lui	a3,0x80003
     b68:	c4068693          	addi	a3,a3,-960 # 80002c40 <buf0+0xc>
     b6c:	00d606b3          	add	a3,a2,a3
     b70:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b74:	01880503          	lb	a0,24(a6)
     b78:	01980683          	lb	a3,25(a6)
     b7c:	03150533          	mul	a0,a0,a7
     b80:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b84:	7f400893          	li	a7,2036
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     b88:	00a70733          	add	a4,a4,a0
     b8c:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     b90:	05160a63          	beq	a2,a7,be4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     b94:	800036b7          	lui	a3,0x80003
     b98:	c4168693          	addi	a3,a3,-959 # 80002c41 <buf0+0xd>
     b9c:	00d606b3          	add	a3,a2,a3
     ba0:	00068883          	lb	a7,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     ba4:	01a80503          	lb	a0,26(a6)
     ba8:	01b80683          	lb	a3,27(a6)
     bac:	03150533          	mul	a0,a0,a7
     bb0:	031686b3          	mul	a3,a3,a7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     bb4:	7f200893          	li	a7,2034
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     bb8:	00a70733          	add	a4,a4,a0
     bbc:	00d787b3          	add	a5,a5,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     bc0:	03161263          	bne	a2,a7,be4 <conv1d_sw.constprop.0+0x8f0>
                const int32_t a = in_ptr[ic];
     bc4:	800036b7          	lui	a3,0x80003
     bc8:	43468883          	lb	a7,1076(a3) # 80003434 <buf0+0x800>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     bcc:	01c80503          	lb	a0,28(a6)
     bd0:	01d80683          	lb	a3,29(a6)
     bd4:	03150533          	mul	a0,a0,a7
     bd8:	031686b3          	mul	a3,a3,a7
     bdc:	00a70733          	add	a4,a4,a0
     be0:	00d787b3          	add	a5,a5,a3
    const int32_t corrected = raw + q_bias[ch];
     be4:	00812683          	lw	a3,8(sp)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     be8:	00000893          	li	a7,0
    const int32_t corrected = raw + q_bias[ch];
     bec:	00e68733          	add	a4,a3,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     bf0:	03370533          	mul	a0,a4,s3
     bf4:	03371733          	mulh	a4,a4,s3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     bf8:	009506b3          	add	a3,a0,s1
     bfc:	00a6b533          	sltu	a0,a3,a0
     c00:	01f6d693          	srli	a3,a3,0x1f
     c04:	00e50733          	add	a4,a0,a4
     c08:	00171713          	slli	a4,a4,0x1
     c0c:	00d706b3          	add	a3,a4,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     c10:	00c12703          	lw	a4,12(sp)
     c14:	01f6d513          	srli	a0,a3,0x1f
     c18:	00e50533          	add	a0,a0,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     c1c:	00daf733          	and	a4,s5,a3
     c20:	00e53733          	sltu	a4,a0,a4
     c24:	4196d6b3          	sra	a3,a3,s9
     c28:	00d70733          	add	a4,a4,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     c2c:	00074863          	bltz	a4,c3c <conv1d_sw.constprop.0+0x948>
     c30:	07f00893          	li	a7,127
     c34:	00e8c463          	blt	a7,a4,c3c <conv1d_sw.constprop.0+0x948>
     c38:	00070893          	mv	a7,a4
    const int32_t corrected = raw + q_bias[ch];
     c3c:	01012703          	lw	a4,16(sp)
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     c40:	01158023          	sb	a7,0(a1)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     c44:	00000513          	li	a0,0
    const int32_t corrected = raw + q_bias[ch];
     c48:	00f707b3          	add	a5,a4,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     c4c:	034786b3          	mul	a3,a5,s4
     c50:	034797b3          	mulh	a5,a5,s4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     c54:	00968733          	add	a4,a3,s1
     c58:	00d736b3          	sltu	a3,a4,a3
     c5c:	01f75713          	srli	a4,a4,0x1f
     c60:	00f687b3          	add	a5,a3,a5
     c64:	00179793          	slli	a5,a5,0x1
     c68:	00e78733          	add	a4,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     c6c:	01412783          	lw	a5,20(sp)
     c70:	01f75693          	srli	a3,a4,0x1f
     c74:	00f686b3          	add	a3,a3,a5
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     c78:	00e3f7b3          	and	a5,t2,a4
     c7c:	00f6b7b3          	sltu	a5,a3,a5
     c80:	41a75733          	sra	a4,a4,s10
     c84:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     c88:	0007c863          	bltz	a5,c98 <conv1d_sw.constprop.0+0x9a4>
     c8c:	07f00513          	li	a0,127
     c90:	00f54463          	blt	a0,a5,c98 <conv1d_sw.constprop.0+0x9a4>
     c94:	00078513          	mv	a0,a5
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     c98:	00a580a3          	sb	a0,1(a1)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     c9c:	00160613          	addi	a2,a2,1
     ca0:	00258593          	addi	a1,a1,2
     ca4:	cfb61ae3          	bne	a2,s11,998 <conv1d_sw.constprop.0+0x6a4>
}
     ca8:	0cc12403          	lw	s0,204(sp)
     cac:	0c812483          	lw	s1,200(sp)
     cb0:	0c412903          	lw	s2,196(sp)
     cb4:	0c012983          	lw	s3,192(sp)
     cb8:	0bc12a03          	lw	s4,188(sp)
     cbc:	0b812a83          	lw	s5,184(sp)
     cc0:	0b412b03          	lw	s6,180(sp)
     cc4:	0b012b83          	lw	s7,176(sp)
     cc8:	0ac12c03          	lw	s8,172(sp)
     ccc:	0a812c83          	lw	s9,168(sp)
     cd0:	0a412d03          	lw	s10,164(sp)
     cd4:	0a012d83          	lw	s11,160(sp)
     cd8:	0d010113          	addi	sp,sp,208
     cdc:	00008067          	ret

00000ce0 <run_conv_layer.constprop.0>:
            sum += (int32_t)in[i] * (int32_t)wc[i];
        out[c] = requant_sample(sum, c, -128);
    }
}

static int run_conv_layer(
     ce0:	fb010113          	addi	sp,sp,-80
     ce4:	80000337          	lui	t1,0x80000
     ce8:	03312e23          	sw	s3,60(sp)
     cec:	02430893          	addi	a7,t1,36 # 80000024 <w_buf>
     cf0:	00b12223          	sw	a1,4(sp)
     cf4:	00070993          	mv	s3,a4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     cf8:	001965b7          	lui	a1,0x196
     cfc:	3c6ef737          	lui	a4,0x3c6ef
static int run_conv_layer(
     d00:	03612823          	sw	s6,48(sp)
     d04:	03712623          	sw	s7,44(sp)
     d08:	01012423          	sw	a6,8(sp)
     d0c:	04112623          	sw	ra,76(sp)
     d10:	04812423          	sw	s0,72(sp)
     d14:	03512a23          	sw	s5,52(sp)
     d18:	00060b93          	mv	s7,a2
     d1c:	00068b13          	mv	s6,a3
     d20:	04088813          	addi	a6,a7,64 # 40000040 <__neorv32_ram_size+0x3fff0040>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d24:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     d28:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     d2c:	00052683          	lw	a3,0(a0)
    for (uint32_t i = 0; i < count; ++i)
     d30:	00188893          	addi	a7,a7,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d34:	02b686b3          	mul	a3,a3,a1
     d38:	00e686b3          	add	a3,a3,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     d3c:	0186d613          	srli	a2,a3,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d40:	00d52023          	sw	a3,0(a0)
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     d44:	f8060693          	addi	a3,a2,-128
        dst[i] = lcg_i8(state);
     d48:	fed88fa3          	sb	a3,-1(a7)
    for (uint32_t i = 0; i < count; ++i)
     d4c:	ff0890e3          	bne	a7,a6,d2c <run_conv_layer.constprop.0+0x4c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d50:	00052603          	lw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     d54:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d58:	02b60633          	mul	a2,a2,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     d5c:	40000eb7          	lui	t4,0x40000
     d60:	800008b7          	lui	a7,0x80000
     d64:	00c88893          	addi	a7,a7,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     d68:	80000837          	lui	a6,0x80000
     d6c:	00080813          	mv	a6,a6
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d70:	00e60633          	add	a2,a2,a4
     d74:	02b606b3          	mul	a3,a2,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     d78:	01465613          	srli	a2,a2,0x14
     d7c:	80060613          	addi	a2,a2,-2048
     d80:	00ce2023          	sw	a2,0(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d84:	00e686b3          	add	a3,a3,a4
     d88:	02b68633          	mul	a2,a3,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     d8c:	00269693          	slli	a3,a3,0x2
     d90:	0026d693          	srli	a3,a3,0x2
     d94:	01d6e6b3          	or	a3,a3,t4
     d98:	00d8a023          	sw	a3,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     d9c:	00e60633          	add	a2,a2,a4
     da0:	02b606b3          	mul	a3,a2,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     da4:	01865613          	srli	a2,a2,0x18
     da8:	00767613          	andi	a2,a2,7
     dac:	00560613          	addi	a2,a2,5
     db0:	00c82023          	sw	a2,0(a6) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     db4:	00e686b3          	add	a3,a3,a4
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     db8:	0146d613          	srli	a2,a3,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     dbc:	02b686b3          	mul	a3,a3,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     dc0:	80060613          	addi	a2,a2,-2048
     dc4:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     dc8:	00e68633          	add	a2,a3,a4
     dcc:	02b606b3          	mul	a3,a2,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     dd0:	00261613          	slli	a2,a2,0x2
     dd4:	00265613          	srli	a2,a2,0x2
     dd8:	01d66633          	or	a2,a2,t4
     ddc:	00c8a223          	sw	a2,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     de0:	00e686b3          	add	a3,a3,a4
    return *state;
     de4:	00d52023          	sw	a3,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     de8:	0186d693          	srli	a3,a3,0x18
     dec:	0076f693          	andi	a3,a3,7
     df0:	00568693          	addi	a3,a3,5
     df4:	00d82223          	sw	a3,4(a6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     df8:	b0002773          	csrr	a4,mcycle
     dfc:	00e12623          	sw	a4,12(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     e00:	ffe98713          	addi	a4,s3,-2
     e04:	00173713          	seqz	a4,a4
     e08:	00cb1613          	slli	a2,s6,0xc
     e0c:	00671713          	slli	a4,a4,0x6
     e10:	000016b7          	lui	a3,0x1
     e14:	00c76733          	or	a4,a4,a2
     e18:	f0968693          	addi	a3,a3,-247 # f09 <run_conv_layer.constprop.0+0x229>
     e1c:	f0000437          	lui	s0,0xf0000
     e20:	00d76733          	or	a4,a4,a3
     e24:	00e42623          	sw	a4,12(s0) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e28:	000e2683          	lw	a3,0(t3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     e2c:	0ff7f793          	zext.b	a5,a5
     e30:	00879793          	slli	a5,a5,0x8
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e34:	40d42023          	sw	a3,1024(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e38:	0008a683          	lw	a3,0(a7)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     e3c:	fff98a93          	addi	s5,s3,-1
     e40:	016a8ab3          	add	s5,s5,s6
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e44:	44d42023          	sw	a3,1088(s0)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e48:	00082603          	lw	a2,0(a6)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e4c:	004e2583          	lw	a1,4(t3)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e50:	0048a503          	lw	a0,4(a7)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e54:	00482683          	lw	a3,4(a6)
     e58:	40c00633          	neg	a2,a2
     e5c:	48c42023          	sw	a2,1152(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e60:	40b42223          	sw	a1,1028(s0)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e64:	44a42223          	sw	a0,1092(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     e68:	007f05b7          	lui	a1,0x7f0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e6c:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     e70:	00b7e7b3          	or	a5,a5,a1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e74:	48d42223          	sw	a3,1156(s0)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     e78:	4cf42023          	sw	a5,1216(s0)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     e7c:	02430593          	addi	a1,t1,36
     e80:	01000613          	li	a2,16
     e84:	f0001537          	lui	a0,0xf0001
     e88:	b38ff0ef          	jal	1c0 <copy_words>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     e8c:	173aea63          	bltu	s5,s3,1000 <run_conv_layer.constprop.0+0x320>
     e90:	03912223          	sw	s9,36(sp)
     e94:	00499c93          	slli	s9,s3,0x4
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     e98:	033adab3          	divu	s5,s5,s3
     e9c:	04912223          	sw	s1,68(sp)
     ea0:	413c89b3          	sub	s3,s9,s3
            pushed_steps = (need_words << 2) / c_in;
     ea4:	800004b7          	lui	s1,0x80000
     ea8:	03412c23          	sw	s4,56(sp)
     eac:	03a12023          	sw	s10,32(sp)
     eb0:	01b12e23          	sw	s11,28(sp)
     eb4:	00998a13          	addi	s4,s3,9
     eb8:	05212023          	sw	s2,64(sp)
     ebc:	ffe48493          	addi	s1,s1,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
    uint32_t pushed_steps = 0;
     ec0:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     ec4:	00000993          	li	s3,0
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
     ec8:	00001d37          	lui	s10,0x1
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     ecc:	01000d93          	li	s11,16
        if (need_end > len_in) need_end = len_in;
     ed0:	000b0793          	mv	a5,s6
     ed4:	016a7463          	bgeu	s4,s6,edc <run_conv_layer.constprop.0+0x1fc>
     ed8:	000a0793          	mv	a5,s4
        if (pushed_steps < need_end) {
     edc:	02f5f463          	bgeu	a1,a5,f04 <run_conv_layer.constprop.0+0x224>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     ee0:	00179793          	slli	a5,a5,0x1
     ee4:	00378913          	addi	s2,a5,3
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     ee8:	0015d713          	srli	a4,a1,0x1
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     eec:	00295513          	srli	a0,s2,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     ef0:	00159593          	slli	a1,a1,0x1
            const uint32_t nw = need_words - start_word;
     ef4:	40e50633          	sub	a2,a0,a4
            if (nw > 0)
     ef8:	18e51a63          	bne	a0,a4,108c <run_conv_layer.constprop.0+0x3ac>
            pushed_steps = (need_words << 2) / c_in;
     efc:	00195793          	srli	a5,s2,0x1
     f00:	0097f5b3          	and	a1,a5,s1
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
     f04:	00899793          	slli	a5,s3,0x8
     f08:	0077e793          	ori	a5,a5,7
     f0c:	00f42023          	sw	a5,0(s0)
     f10:	800d0713          	addi	a4,s10,-2048 # 800 <conv1d_sw.constprop.0+0x50c>
     f14:	0080006f          	j	f1c <run_conv_layer.constprop.0+0x23c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f18:	18070663          	beqz	a4,10a4 <run_conv_layer.constprop.0+0x3c4>
            status = regs[REG_STATUS];
     f1c:	00442783          	lw	a5,4(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f20:	fff70713          	addi	a4,a4,-1
     f24:	0017f793          	andi	a5,a5,1
     f28:	fe0788e3          	beqz	a5,f18 <run_conv_layer.constprop.0+0x238>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     f2c:	413a8733          	sub	a4,s5,s3
     f30:	10edfa63          	bgeu	s11,a4,1044 <run_conv_layer.constprop.0+0x364>
     f34:	01000713          	li	a4,16
     f38:	00800793          	li	a5,8
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f3c:	30042503          	lw	a0,768(s0)
     f40:	00199613          	slli	a2,s3,0x1
     f44:	00cb8633          	add	a2,s7,a2
     f48:	00a62023          	sw	a0,0(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     f4c:	00100513          	li	a0,1
     f50:	12a78863          	beq	a5,a0,1080 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f54:	f0000537          	lui	a0,0xf0000
     f58:	30452803          	lw	a6,772(a0) # f0000304 <__crt0_stack_top+0x6fff0304>
        for (uint32_t w = 0; w < full_words; ++w)
     f5c:	00200513          	li	a0,2
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f60:	01062223          	sw	a6,4(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     f64:	10a78e63          	beq	a5,a0,1080 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f68:	f0000537          	lui	a0,0xf0000
     f6c:	30852803          	lw	a6,776(a0) # f0000308 <__crt0_stack_top+0x6fff0308>
        for (uint32_t w = 0; w < full_words; ++w)
     f70:	00300513          	li	a0,3
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f74:	01062423          	sw	a6,8(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     f78:	10a78463          	beq	a5,a0,1080 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f7c:	f0000537          	lui	a0,0xf0000
     f80:	30c52803          	lw	a6,780(a0) # f000030c <__crt0_stack_top+0x6fff030c>
        for (uint32_t w = 0; w < full_words; ++w)
     f84:	00400513          	li	a0,4
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f88:	01062623          	sw	a6,12(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     f8c:	0ea78a63          	beq	a5,a0,1080 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f90:	f0000537          	lui	a0,0xf0000
     f94:	31052803          	lw	a6,784(a0) # f0000310 <__crt0_stack_top+0x6fff0310>
        for (uint32_t w = 0; w < full_words; ++w)
     f98:	00500513          	li	a0,5
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f9c:	01062823          	sw	a6,16(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     fa0:	0ea78063          	beq	a5,a0,1080 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fa4:	f0000537          	lui	a0,0xf0000
     fa8:	31452803          	lw	a6,788(a0) # f0000314 <__crt0_stack_top+0x6fff0314>
        for (uint32_t w = 0; w < full_words; ++w)
     fac:	00600513          	li	a0,6
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fb0:	01062a23          	sw	a6,20(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     fb4:	0ca78663          	beq	a5,a0,1080 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fb8:	f0000537          	lui	a0,0xf0000
     fbc:	31852803          	lw	a6,792(a0) # f0000318 <__crt0_stack_top+0x6fff0318>
        for (uint32_t w = 0; w < full_words; ++w)
     fc0:	00800513          	li	a0,8
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fc4:	01062c23          	sw	a6,24(a2)
        for (uint32_t w = 0; w < full_words; ++w)
     fc8:	0aa79c63          	bne	a5,a0,1080 <run_conv_layer.constprop.0+0x3a0>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fcc:	f00007b7          	lui	a5,0xf0000
     fd0:	31c78793          	addi	a5,a5,796 # f000031c <__crt0_stack_top+0x6fff031c>
     fd4:	0007a783          	lw	a5,0(a5)
     fd8:	00f62e23          	sw	a5,28(a2)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     fdc:	01098993          	addi	s3,s3,16
     fe0:	019a0a33          	add	s4,s4,s9
     fe4:	ef59e6e3          	bltu	s3,s5,ed0 <run_conv_layer.constprop.0+0x1f0>
     fe8:	04412483          	lw	s1,68(sp)
     fec:	04012903          	lw	s2,64(sp)
     ff0:	03812a03          	lw	s4,56(sp)
     ff4:	02412c83          	lw	s9,36(sp)
     ff8:	02012d03          	lw	s10,32(sp)
     ffc:	01c12d83          	lw	s11,28(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1000:	b0002773          	csrr	a4,mcycle
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    *conv_cyc += cycle() - t0;
    1004:	00812783          	lw	a5,8(sp)
    1008:	00c12683          	lw	a3,12(sp)
    return 0;
}
    100c:	04c12083          	lw	ra,76(sp)
    *conv_cyc += cycle() - t0;
    1010:	0007a783          	lw	a5,0(a5)
}
    1014:	04812403          	lw	s0,72(sp)
    1018:	03c12983          	lw	s3,60(sp)
    *conv_cyc += cycle() - t0;
    101c:	40d787b3          	sub	a5,a5,a3
    1020:	00e787b3          	add	a5,a5,a4
    1024:	00812703          	lw	a4,8(sp)
}
    1028:	03412a83          	lw	s5,52(sp)
    102c:	03012b03          	lw	s6,48(sp)
    *conv_cyc += cycle() - t0;
    1030:	00f72023          	sw	a5,0(a4)
}
    1034:	02c12b83          	lw	s7,44(sp)
    return 0;
    1038:	00000513          	li	a0,0
}
    103c:	05010113          	addi	sp,sp,80
    1040:	00008067          	ret
        const uint32_t full_words = valid >> 1;
    1044:	00175793          	srli	a5,a4,0x1
        for (uint32_t w = 0; w < full_words; ++w)
    1048:	ee079ae3          	bnez	a5,f3c <run_conv_layer.constprop.0+0x25c>
            const uint32_t last = regs[REG_RES + full_words];
    104c:	0c078793          	addi	a5,a5,192
    1050:	00279793          	slli	a5,a5,0x2
    1054:	00f407b3          	add	a5,s0,a5
    1058:	0007a603          	lw	a2,0(a5)
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    105c:	01370733          	add	a4,a4,s3
    1060:	00171793          	slli	a5,a4,0x1
    1064:	00fb87b3          	add	a5,s7,a5
            out->bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    1068:	00171713          	slli	a4,a4,0x1
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    106c:	fec78f23          	sb	a2,-2(a5)
            out->bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    1070:	00eb8733          	add	a4,s7,a4
    1074:	00865613          	srli	a2,a2,0x8
    1078:	fec70fa3          	sb	a2,-1(a4)
    107c:	f61ff06f          	j	fdc <run_conv_layer.constprop.0+0x2fc>
        if (valid & 1U) {
    1080:	00177613          	andi	a2,a4,1
    1084:	fc0614e3          	bnez	a2,104c <run_conv_layer.constprop.0+0x36c>
    1088:	f55ff06f          	j	fdc <run_conv_layer.constprop.0+0x2fc>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
    108c:	00412783          	lw	a5,4(sp)
    1090:	f0001537          	lui	a0,0xf0001
    1094:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
    1098:	00b785b3          	add	a1,a5,a1
    109c:	924ff0ef          	jal	1c0 <copy_words>
    10a0:	e5dff06f          	j	efc <run_conv_layer.constprop.0+0x21c>
}
    10a4:	04c12083          	lw	ra,76(sp)
    10a8:	04812403          	lw	s0,72(sp)
    10ac:	04412483          	lw	s1,68(sp)
    10b0:	04012903          	lw	s2,64(sp)
    10b4:	03812a03          	lw	s4,56(sp)
    10b8:	02412c83          	lw	s9,36(sp)
    10bc:	02012d03          	lw	s10,32(sp)
    10c0:	01c12d83          	lw	s11,28(sp)
    10c4:	03c12983          	lw	s3,60(sp)
    10c8:	03412a83          	lw	s5,52(sp)
    10cc:	03012b03          	lw	s6,48(sp)
    10d0:	02c12b83          	lw	s7,44(sp)
        return 1;
    10d4:	00100513          	li	a0,1
}
    10d8:	05010113          	addi	sp,sp,80
    10dc:	00008067          	ret

000010e0 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
    10e0:	f7010113          	addi	sp,sp,-144
    10e4:	08112623          	sw	ra,140(sp)
    10e8:	08812423          	sw	s0,136(sp)
    10ec:	08912223          	sw	s1,132(sp)
    10f0:	09212023          	sw	s2,128(sp)
    10f4:	07312e23          	sw	s3,124(sp)
    10f8:	07412c23          	sw	s4,120(sp)
    10fc:	07512a23          	sw	s5,116(sp)
    1100:	07612823          	sw	s6,112(sp)
    1104:	07712623          	sw	s7,108(sp)
    1108:	07812423          	sw	s8,104(sp)
    110c:	07912223          	sw	s9,100(sp)
    1110:	07a12023          	sw	s10,96(sp)
    1114:	05b12e23          	sw	s11,92(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    1118:	5b4010ef          	jal	26cc <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    111c:	000055b7          	lui	a1,0x5
    1120:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x1884>
    1124:	00000613          	li	a2,0
    1128:	fff50537          	lui	a0,0xfff50
    112c:	654010ef          	jal	2780 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1130:	00100793          	li	a5,1
    1134:	3207b073          	csrc	mcountinhibit,a5
        dst[i] = lcg_i8(state);
    1138:	80003cb7          	lui	s9,0x80003
    113c:	c34c8913          	addi	s2,s9,-972 # 80002c34 <buf0>
    1140:	04b00793          	li	a5,75
    1144:	c2fc8a23          	sb	a5,-972(s9)
    for (uint32_t i = 0; i < count; ++i)
    1148:	00290513          	addi	a0,s2,2
        dst[i] = lcg_i8(state);
    114c:	cba347b7          	lui	a5,0xcba34
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1150:	001965b7          	lui	a1,0x196
    1154:	3c6ef637          	lui	a2,0x3c6ef
    1158:	7ff50513          	addi	a0,a0,2047 # fff507ff <__crt0_stack_top+0x7ff407ff>
    115c:	00090b93          	mv	s7,s2
    1160:	00190713          	addi	a4,s2,1
        dst[i] = lcg_i8(state);
    1164:	36c78793          	addi	a5,a5,876 # cba3436c <__crt0_stack_top+0x4ba2436c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1168:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    116c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1170:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    1174:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1178:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    117c:	0187d693          	srli	a3,a5,0x18
    1180:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1184:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1188:	fee514e3          	bne	a0,a4,1170 <main+0x90>
    uint32_t rng = UINT32_C(0x20261201);
    fill_i8(buf0.bytes, 2049U, &rng);

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, sw_red1 = 0, hw_red1 = 0, stage_xor = 0;
    118c:	04f12423          	sw	a5,72(sp)
    1190:	04012623          	sw	zero,76(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1194:	b00027f3          	csrr	a5,mcycle
    1198:	800005b7          	lui	a1,0x80000
    119c:	00f12e23          	sw	a5,28(sp)
    for (uint32_t i = 0; i < count; ++i)
    11a0:	04812783          	lw	a5,72(sp)
    11a4:	02458693          	addi	a3,a1,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11a8:	00196637          	lui	a2,0x196
    11ac:	3c6ef537          	lui	a0,0x3c6ef
    11b0:	02068893          	addi	a7,a3,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11b4:	00068713          	mv	a4,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11b8:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    11bc:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    11c0:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    11c4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11c8:	00a787b3          	add	a5,a5,a0
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    11cc:	0187d693          	srli	a3,a5,0x18
    11d0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    11d4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    11d8:	fee894e3          	bne	a7,a4,11c0 <main+0xe0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11dc:	02c787b3          	mul	a5,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    11e0:	81818c13          	addi	s8,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    11e4:	400006b7          	lui	a3,0x40000
    11e8:	80000b37          	lui	s6,0x80000
    11ec:	00cb0b13          	addi	s6,s6,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    11f0:	80000ab7          	lui	s5,0x80000
    11f4:	000a8a93          	mv	s5,s5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11f8:	00a787b3          	add	a5,a5,a0
    11fc:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1200:	0147d793          	srli	a5,a5,0x14
    1204:	80078793          	addi	a5,a5,-2048
    1208:	00fc2023          	sw	a5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    120c:	00a70733          	add	a4,a4,a0
    1210:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1214:	00271713          	slli	a4,a4,0x2
    1218:	00275713          	srli	a4,a4,0x2
    121c:	00d76733          	or	a4,a4,a3
    1220:	00eb2023          	sw	a4,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1224:	00a787b3          	add	a5,a5,a0
    1228:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    122c:	0187d793          	srli	a5,a5,0x18
    1230:	0077f793          	andi	a5,a5,7
    1234:	00578793          	addi	a5,a5,5
    1238:	00faa023          	sw	a5,0(s5) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    123c:	00a707b3          	add	a5,a4,a0
    1240:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1244:	0147d793          	srli	a5,a5,0x14
    1248:	80078793          	addi	a5,a5,-2048
    124c:	00fc2223          	sw	a5,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1250:	00a70733          	add	a4,a4,a0
    1254:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1258:	00271713          	slli	a4,a4,0x2
    125c:	00275713          	srli	a4,a4,0x2
    1260:	00d76733          	or	a4,a4,a3
    1264:	00eb2223          	sw	a4,4(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1268:	00a787b3          	add	a5,a5,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    126c:	0187d713          	srli	a4,a5,0x18
    1270:	04f12423          	sw	a5,72(sp)
    1274:	00777793          	andi	a5,a4,7
    1278:	00578793          	addi	a5,a5,5
    127c:	00faa223          	sw	a5,4(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1280:	b0002df3          	csrr	s11,mcycle
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    1284:	008027b7          	lui	a5,0x802
    1288:	f00004b7          	lui	s1,0xf0000
    128c:	f0878793          	addi	a5,a5,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
    1290:	00f4a623          	sw	a5,12(s1) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1294:	000c2703          	lw	a4,0(s8)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1298:	007f07b7          	lui	a5,0x7f0
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    129c:	02458593          	addi	a1,a1,36
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12a0:	40e4a023          	sw	a4,1024(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12a4:	000b2703          	lw	a4,0(s6)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    12a8:	f0001537          	lui	a0,0xf0001
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    12ac:	800029b7          	lui	s3,0x80002
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12b0:	44e4a023          	sw	a4,1088(s1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12b4:	000aa703          	lw	a4,0(s5)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12b8:	004c2603          	lw	a2,4(s8)
        if (need_end > len_in) need_end = len_in;
    12bc:	00001d37          	lui	s10,0x1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12c0:	40e00733          	neg	a4,a4
    12c4:	48e4a023          	sw	a4,1152(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12c8:	004b2683          	lw	a3,4(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12cc:	004aa703          	lw	a4,4(s5)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    12d0:	40c4a223          	sw	a2,1028(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    12d4:	44d4a223          	sw	a3,1092(s1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    12d8:	40e00733          	neg	a4,a4
    12dc:	48e4a223          	sw	a4,1156(s1)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    12e0:	4cf4a023          	sw	a5,1216(s1)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    12e4:	00800613          	li	a2,8
    12e8:	ed9fe0ef          	jal	1c0 <copy_words>
        if (need_end > len_in) need_end = len_in;
    12ec:	801d0d13          	addi	s10,s10,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    12f0:	30048713          	addi	a4,s1,768
    12f4:	c3098993          	addi	s3,s3,-976 # 80001c30 <buf1>
    uint32_t pushed_steps = 0;
    12f8:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    12fc:	00000a13          	li	s4,0
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
    1300:	000016b7          	lui	a3,0x1
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
    1304:	018a0793          	addi	a5,s4,24
        if (need_end > len_in) need_end = len_in;
    1308:	00fd7663          	bgeu	s10,a5,1314 <main+0x234>
    130c:	000017b7          	lui	a5,0x1
    1310:	80178793          	addi	a5,a5,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
        if (pushed_steps < need_end) {
    1314:	00f5fe63          	bgeu	a1,a5,1330 <main+0x250>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    1318:	00378413          	addi	s0,a5,3
    131c:	00245513          	srli	a0,s0,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    1320:	0025d793          	srli	a5,a1,0x2
            const uint32_t nw = need_words - start_word;
    1324:	40f50633          	sub	a2,a0,a5
            if (nw > 0)
    1328:	0cf51663          	bne	a0,a5,13f4 <main+0x314>
            pushed_steps = (need_words << 2) / c_in;
    132c:	ffc47593          	andi	a1,s0,-4
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
    1330:	008a1793          	slli	a5,s4,0x8
    1334:	0077e793          	ori	a5,a5,7
    1338:	00f4a023          	sw	a5,0(s1)
    133c:	80068793          	addi	a5,a3,-2048 # 800 <conv1d_sw.constprop.0+0x50c>
    1340:	0080006f          	j	1348 <main+0x268>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1344:	62078063          	beqz	a5,1964 <main+0x884>
            status = regs[REG_STATUS];
    1348:	0044a403          	lw	s0,4(s1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    134c:	fff78793          	addi	a5,a5,-1
    1350:	00147413          	andi	s0,s0,1
    1354:	fe0408e3          	beqz	s0,1344 <main+0x264>
        for (uint32_t w = 0; w < full_words; ++w)
    1358:	800a0793          	addi	a5,s4,-2048
    135c:	0a078c63          	beqz	a5,1414 <main+0x334>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1360:	00072803          	lw	a6,0(a4)
    1364:	001a5793          	srli	a5,s4,0x1
    1368:	00279513          	slli	a0,a5,0x2
    136c:	00a98533          	add	a0,s3,a0
    1370:	01052023          	sw	a6,0(a0) # f0001000 <__crt0_stack_top+0x6fff1000>
    1374:	f0000637          	lui	a2,0xf0000
    1378:	30462803          	lw	a6,772(a2) # f0000304 <__crt0_stack_top+0x6fff0304>
    137c:	00279613          	slli	a2,a5,0x2
    1380:	00c98633          	add	a2,s3,a2
    1384:	01062223          	sw	a6,4(a2)
    1388:	f0000537          	lui	a0,0xf0000
    138c:	30852803          	lw	a6,776(a0) # f0000308 <__crt0_stack_top+0x6fff0308>
    1390:	00279613          	slli	a2,a5,0x2
    1394:	00c98633          	add	a2,s3,a2
    1398:	01062423          	sw	a6,8(a2)
    139c:	30c52803          	lw	a6,780(a0)
    13a0:	00279613          	slli	a2,a5,0x2
    13a4:	00c98633          	add	a2,s3,a2
    13a8:	01062623          	sw	a6,12(a2)
    13ac:	31052803          	lw	a6,784(a0)
    13b0:	00279613          	slli	a2,a5,0x2
    13b4:	00c98633          	add	a2,s3,a2
    13b8:	01062823          	sw	a6,16(a2)
    13bc:	31452803          	lw	a6,788(a0)
    13c0:	00279613          	slli	a2,a5,0x2
    13c4:	00c98633          	add	a2,s3,a2
    13c8:	01062a23          	sw	a6,20(a2)
    13cc:	31852803          	lw	a6,792(a0)
    13d0:	00279613          	slli	a2,a5,0x2
    13d4:	00c98633          	add	a2,s3,a2
    13d8:	01062c23          	sw	a6,24(a2)
    13dc:	31c52603          	lw	a2,796(a0)
    13e0:	00279793          	slli	a5,a5,0x2
    13e4:	00f987b3          	add	a5,s3,a5
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    13e8:	010a0a13          	addi	s4,s4,16
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    13ec:	00c7ae23          	sw	a2,28(a5)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    13f0:	f15ff06f          	j	1304 <main+0x224>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
    13f4:	f0001537          	lui	a0,0xf0001
    13f8:	00b905b3          	add	a1,s2,a1
    13fc:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
    1400:	dc1fe0ef          	jal	1c0 <copy_words>
    1404:	f0000737          	lui	a4,0xf0000
    1408:	30070713          	addi	a4,a4,768 # f0000300 <__crt0_stack_top+0x6fff0300>
    140c:	000016b7          	lui	a3,0x1
    1410:	f1dff06f          	j	132c <main+0x24c>
            const uint32_t last = regs[REG_RES + full_words];
    1414:	f00007b7          	lui	a5,0xf0000
    1418:	30078793          	addi	a5,a5,768 # f0000300 <__crt0_stack_top+0x6fff0300>
    141c:	0007a783          	lw	a5,0(a5)
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    1420:	800024b7          	lui	s1,0x80002
    1424:	c3048493          	addi	s1,s1,-976 # 80001c30 <buf1>
    1428:	00001eb7          	lui	t4,0x1
    142c:	01d48d33          	add	s10,s1,t4
    1430:	00fd1023          	sh	a5,0(s10)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1434:	b0002a73          	csrr	s4,mcycle
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
    1438:	04c12783          	lw	a5,76(sp)
    *conv_cyc += cycle() - t0;
    143c:	41ba0a33          	sub	s4,s4,s11
    conv_cyc += hw_red1;
    1440:	014787b3          	add	a5,a5,s4
    1444:	04f12623          	sw	a5,76(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1448:	b00027f3          	csrr	a5,mcycle
    144c:	00f12823          	sw	a5,16(sp)
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    1450:	ea5fe0ef          	jal	2f4 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1454:	b00023f3          	csrr	t2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1458:	000017b7          	lui	a5,0x1
    145c:	00278793          	addi	a5,a5,2 # 1002 <run_conv_layer.constprop.0+0x322>
    uint32_t hash = UINT32_C(2166136261);
    1460:	811ca9b7          	lui	s3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1464:	010006b7          	lui	a3,0x1000
    1468:	00048f13          	mv	t5,s1
    146c:	00f487b3          	add	a5,s1,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1470:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    1474:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1478:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    147c:	00074e03          	lbu	t3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    1480:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1484:	013e4e33          	xor	t3,t3,s3
    1488:	02de09b3          	mul	s3,t3,a3
    for (uint32_t i = 0; i < count; ++i)
    148c:	fee798e3          	bne	a5,a4,147c <main+0x39c>
    1490:	800017b7          	lui	a5,0x80001
    1494:	00001737          	lui	a4,0x1
    1498:	c2c78613          	addi	a2,a5,-980 # 80000c2c <buf_skip>
    149c:	00270713          	addi	a4,a4,2 # 1002 <run_conv_layer.constprop.0+0x322>
    uint32_t hash = UINT32_C(2166136261);
    14a0:	811ca8b7          	lui	a7,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14a4:	010006b7          	lui	a3,0x1000
    14a8:	00e60733          	add	a4,a2,a4
    for (uint32_t i = 0; i < count; ++i)
    14ac:	00060793          	mv	a5,a2
    uint32_t hash = UINT32_C(2166136261);
    14b0:	dc588893          	addi	a7,a7,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14b4:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    14b8:	0007c303          	lbu	t1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    14bc:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14c0:	01134333          	xor	t1,t1,a7
    14c4:	02d308b3          	mul	a7,t1,a3
    for (uint32_t i = 0; i < count; ++i)
    14c8:	fef718e3          	bne	a4,a5,14b8 <main+0x3d8>
        regs[REG_VEC_PCFG] = 1U;
    14cc:	f00006b7          	lui	a3,0xf0000
    14d0:	00100793          	li	a5,1
    14d4:	10f6a423          	sw	a5,264(a3) # f0000108 <__crt0_stack_top+0x6fff0108>
    14d8:	800017b7          	lui	a5,0x80001
    14dc:	c2c78713          	addi	a4,a5,-980 # 80000c2c <buf_skip>
            out->words[ow] = regs[reg_out];
    14e0:	10c68593          	addi	a1,a3,268
        regs[REG_VEC_PCFG] = 1U;
    14e4:	00048793          	mv	a5,s1
            regs[REG_VEC_PMAX] = in->words[2U * ow];
    14e8:	0007a603          	lw	a2,0(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    14ec:	00878793          	addi	a5,a5,8
    14f0:	00470713          	addi	a4,a4,4
            regs[REG_VEC_PMAX] = in->words[2U * ow];
    14f4:	10c6a623          	sw	a2,268(a3)
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
    14f8:	ffc7a603          	lw	a2,-4(a5)
    14fc:	10c6a623          	sw	a2,268(a3)
            out->words[ow] = regs[reg_out];
    1500:	0005a603          	lw	a2,0(a1)
    1504:	fec72e23          	sw	a2,-4(a4)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    1508:	fefd10e3          	bne	s10,a5,14e8 <main+0x408>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    150c:	000d5783          	lhu	a5,0(s10)
    1510:	80001737          	lui	a4,0x80001
    1514:	c2c70613          	addi	a2,a4,-980 # 80000c2c <buf_skip>
    1518:	00001db7          	lui	s11,0x1
    p_main = &buf1; p_next = &buf0;

#if AFIB_VEC_ACCEL && !defined(AFIB_HOST_CHECK)
    // Red 2: (2049 -> 1025, 2->2)
    pool_2ch_hw(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    151c:	801d8693          	addi	a3,s11,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    1520:	01b60db3          	add	s11,a2,s11
    1524:	80fd9023          	sh	a5,-2048(s11)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1528:	04c10813          	addi	a6,sp,76
    152c:	04810513          	addi	a0,sp,72
    1530:	00000793          	li	a5,0
    1534:	00100713          	li	a4,1
    1538:	c34c8613          	addi	a2,s9,-972
    153c:	00048593          	mv	a1,s1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    1540:	02612423          	sw	t1,40(sp)
    1544:	03112223          	sw	a7,36(sp)
    1548:	03c12023          	sw	t3,32(sp)
    154c:	01e12c23          	sw	t5,24(sp)
    1550:	00712a23          	sw	t2,20(sp)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1554:	f8cff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    1558:	04050063          	beqz	a0,1598 <main+0x4b8>
        (int)logits[0], (int)logits[1], (int)logits[2], h_final, stage_xor);
    LOG("END_AFIB_E2E\n");
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
#endif
    return h_red1_hw != h_red1_sw;
}
    155c:	08c12083          	lw	ra,140(sp)
    1560:	08812403          	lw	s0,136(sp)
    1564:	08412483          	lw	s1,132(sp)
    1568:	08012903          	lw	s2,128(sp)
    156c:	07c12983          	lw	s3,124(sp)
    1570:	07812a03          	lw	s4,120(sp)
    1574:	07412a83          	lw	s5,116(sp)
    1578:	07012b03          	lw	s6,112(sp)
    157c:	06c12b83          	lw	s7,108(sp)
    1580:	06812c03          	lw	s8,104(sp)
    1584:	06412c83          	lw	s9,100(sp)
    1588:	06012d03          	lw	s10,96(sp)
    158c:	05c12d83          	lw	s11,92(sp)
    1590:	09010113          	addi	sp,sp,144
    1594:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    1598:	000016b7          	lui	a3,0x1
    159c:	c34c8593          	addi	a1,s9,-972
    15a0:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
    15a4:	04c10813          	addi	a6,sp,76
    15a8:	f8000793          	li	a5,-128
    15ac:	00200713          	li	a4,2
    15b0:	00048613          	mv	a2,s1
    15b4:	04810513          	addi	a0,sp,72
    15b8:	f28ff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    15bc:	fa0510e3          	bnez	a0,155c <main+0x47c>
        regs[REG_VEC_A] = a->words[w];
    15c0:	02812303          	lw	t1,40(sp)
    15c4:	02412883          	lw	a7,36(sp)
    15c8:	02012e03          	lw	t3,32(sp)
    15cc:	01812f03          	lw	t5,24(sp)
    15d0:	01412383          	lw	t2,20(sp)
    15d4:	00148593          	addi	a1,s1,1
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    15d8:	800017b7          	lui	a5,0x80001
    15dc:	7ff58593          	addi	a1,a1,2047
    15e0:	00090713          	mv	a4,s2
    15e4:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
        regs[REG_VEC_A] = a->words[w];
    15e8:	f0000637          	lui	a2,0xf0000
    15ec:	000f2683          	lw	a3,0(t5)
    for (uint32_t w = 0; w < full_words; ++w) {
    15f0:	004f0f13          	addi	t5,t5,4
    15f4:	00478793          	addi	a5,a5,4
        regs[REG_VEC_A] = a->words[w];
    15f8:	10d62023          	sw	a3,256(a2) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
    15fc:	ffc7a683          	lw	a3,-4(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    1600:	00470713          	addi	a4,a4,4
        regs[REG_VEC_B] = b->words[w];
    1604:	10d62223          	sw	a3,260(a2)
        out->words[w] = regs[REG_VEC_B];
    1608:	10462683          	lw	a3,260(a2)
    160c:	fed72e23          	sw	a3,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    1610:	fde59ee3          	bne	a1,t5,15ec <main+0x50c>
        regs[REG_VEC_A] = a->words[full_words];
    1614:	800d2683          	lw	a3,-2048(s10)
        regs[REG_VEC_B] = b->words[full_words];
    1618:	800da703          	lw	a4,-2048(s11)
        regs[REG_VEC_A] = a->words[full_words];
    161c:	000017b7          	lui	a5,0x1
    1620:	10d62023          	sw	a3,256(a2)
        regs[REG_VEC_B] = b->words[full_words];
    1624:	10e62223          	sw	a4,260(a2)
        const uint32_t v = regs[REG_VEC_B];
    1628:	10462703          	lw	a4,260(a2)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    162c:	00f907b3          	add	a5,s2,a5
    1630:	00390613          	addi	a2,s2,3
    1634:	80e79023          	sh	a4,-2048(a5) # 800 <conv1d_sw.constprop.0+0x50c>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1638:	010006b7          	lui	a3,0x1000
    uint32_t hash = UINT32_C(2166136261);
    163c:	811ca7b7          	lui	a5,0x811ca
    1640:	7ff60613          	addi	a2,a2,2047
    1644:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1648:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    164c:	000bc703          	lbu	a4,0(s7)
    for (uint32_t i = 0; i < count; ++i)
    1650:	001b8b93          	addi	s7,s7,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1654:	00f747b3          	xor	a5,a4,a5
    1658:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
    165c:	ff7618e3          	bne	a2,s7,164c <main+0x56c>
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    1660:	00f9c7b3          	xor	a5,s3,a5
    1664:	02f12223          	sw	a5,36(sp)
        pool_2ch_hw(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    1668:	800017b7          	lui	a5,0x80001
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    166c:	00090c93          	mv	s9,s2
        pool_2ch_hw(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    1670:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
    1674:	00f12c23          	sw	a5,24(sp)
    1678:	03412c23          	sw	s4,56(sp)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    167c:	f00007b7          	lui	a5,0xf0000
    1680:	000c8a13          	mv	s4,s9
    1684:	00048c93          	mv	s9,s1
    1688:	02412483          	lw	s1,36(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    168c:	00196db7          	lui	s11,0x196
    1690:	3c6efd37          	lui	s10,0x3c6ef
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1694:	40078793          	addi	a5,a5,1024 # f0000400 <__crt0_stack_top+0x6fff0400>
    1698:	03312a23          	sw	s3,52(sp)
    169c:	02812023          	sw	s0,32(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16a0:	60dd8d93          	addi	s11,s11,1549 # 19660d <__neorv32_ram_size+0x18660d>
    16a4:	35fd0d13          	addi	s10,s10,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    16a8:	00f12a23          	sw	a5,20(sp)
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    16ac:	00200b93          	li	s7,2
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    16b0:	f0000937          	lui	s2,0xf0000
    16b4:	02612423          	sw	t1,40(sp)
    16b8:	03112623          	sw	a7,44(sp)
    16bc:	03c12823          	sw	t3,48(sp)
    16c0:	00000413          	li	s0,0
    16c4:	40100993          	li	s3,1025
    16c8:	02712e23          	sw	t2,60(sp)
        pool_2ch_hw(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    16cc:	01812583          	lw	a1,24(sp)
    16d0:	04300713          	li	a4,67
    16d4:	000b8693          	mv	a3,s7
    16d8:	000a0513          	mv	a0,s4
    16dc:	00098613          	mv	a2,s3
    16e0:	b05fe0ef          	jal	1e4 <pool_2ch_hw.constprop.0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16e4:	04812783          	lw	a5,72(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    16e8:	400008b7          	lui	a7,0x40000
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    16ec:	f0000fb7          	lui	t6,0xf0000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    16f0:	03b787b3          	mul	a5,a5,s11
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    16f4:	007f0eb7          	lui	t4,0x7f0
    const uint32_t total_bytes = len * ch;
    16f8:	00199593          	slli	a1,s3,0x1
    const uint32_t full_words = total_bytes >> 2;
    16fc:	0025d513          	srli	a0,a1,0x2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1700:	01a787b3          	add	a5,a5,s10
    1704:	03b78733          	mul	a4,a5,s11
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1708:	0147d793          	srli	a5,a5,0x14
    170c:	80078f13          	addi	t5,a5,-2048
    1710:	01ec2023          	sw	t5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1714:	01a70733          	add	a4,a4,s10
    1718:	03b707b3          	mul	a5,a4,s11
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    171c:	00271713          	slli	a4,a4,0x2
    1720:	00275713          	srli	a4,a4,0x2
    1724:	01176733          	or	a4,a4,a7
    1728:	00eb2023          	sw	a4,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    172c:	01a787b3          	add	a5,a5,s10
    1730:	03b78733          	mul	a4,a5,s11
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1734:	0187d793          	srli	a5,a5,0x18
    1738:	0077f793          	andi	a5,a5,7
    173c:	00578793          	addi	a5,a5,5
    1740:	00faa023          	sw	a5,0(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1744:	01a707b3          	add	a5,a4,s10
    1748:	03b78733          	mul	a4,a5,s11
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    174c:	0147d793          	srli	a5,a5,0x14
    1750:	80078693          	addi	a3,a5,-2048
    1754:	00dc2223          	sw	a3,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1758:	01a70733          	add	a4,a4,s10
    175c:	03b707b3          	mul	a5,a4,s11
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1760:	00271713          	slli	a4,a4,0x2
    1764:	00275713          	srli	a4,a4,0x2
    1768:	01176733          	or	a4,a4,a7
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    176c:	01412883          	lw	a7,20(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1770:	00eb2223          	sw	a4,4(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1774:	01a787b3          	add	a5,a5,s10
    1778:	04f12423          	sw	a5,72(sp)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    177c:	01e8a023          	sw	t5,0(a7) # 40000000 <__neorv32_ram_size+0x3fff0000>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    1780:	000b2f03          	lw	t5,0(s6)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1784:	0187d793          	srli	a5,a5,0x18
    1788:	0077f793          	andi	a5,a5,7
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    178c:	45efa023          	sw	t5,1088(t6) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1790:	000aaf03          	lw	t5,0(s5)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1794:	00578793          	addi	a5,a5,5
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1798:	41e00f33          	neg	t5,t5
    179c:	49efa023          	sw	t5,1152(t6)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    17a0:	40dfa223          	sw	a3,1028(t6)
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    17a4:	44efa223          	sw	a4,1092(t6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    17a8:	40f00733          	neg	a4,a5
    17ac:	48efa223          	sw	a4,1156(t6)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    17b0:	00faa223          	sw	a5,4(s5)
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    17b4:	4dd92023          	sw	t4,1216(s2) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    for (uint32_t w = 0; w < full_words; ++w) {
    17b8:	02050863          	beqz	a0,17e8 <main+0x708>
    17bc:	00251613          	slli	a2,a0,0x2
    17c0:	01460633          	add	a2,a2,s4
    17c4:	000a0793          	mv	a5,s4
    17c8:	000c8713          	mv	a4,s9
        regs[REG_VEC_PREACT] = in->words[w];
    17cc:	0007a683          	lw	a3,0(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    17d0:	00478793          	addi	a5,a5,4
    17d4:	00470713          	addi	a4,a4,4
        regs[REG_VEC_PREACT] = in->words[w];
    17d8:	10d92a23          	sw	a3,276(s2)
        out->words[w] = regs[REG_VEC_PREACT];
    17dc:	11492683          	lw	a3,276(s2)
    17e0:	fed72e23          	sw	a3,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    17e4:	fef614e3          	bne	a2,a5,17cc <main+0x6ec>
    const uint32_t rem = total_bytes & 3U;
    17e8:	0035f793          	andi	a5,a1,3
    if (rem) {
    17ec:	02078663          	beqz	a5,1818 <main+0x738>
        regs[REG_VEC_PREACT] = in->words[full_words];
    17f0:	00251793          	slli	a5,a0,0x2
    17f4:	00fa07b3          	add	a5,s4,a5
    17f8:	0007a703          	lw	a4,0(a5)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    17fc:	ffc5f793          	andi	a5,a1,-4
    1800:	00fc87b3          	add	a5,s9,a5
        regs[REG_VEC_PREACT] = in->words[full_words];
    1804:	10e92a23          	sw	a4,276(s2)
        const uint32_t v = regs[REG_VEC_PREACT];
    1808:	11492703          	lw	a4,276(s2)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    180c:	00e78023          	sb	a4,0(a5)
    1810:	00875713          	srli	a4,a4,0x8
    1814:	00e780a3          	sb	a4,1(a5)
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    1818:	04c10813          	addi	a6,sp,76
    181c:	00000793          	li	a5,0
    1820:	00100713          	li	a4,1
    1824:	00098693          	mv	a3,s3
    1828:	000a0613          	mv	a2,s4
    182c:	000c8593          	mv	a1,s9
    1830:	04810513          	addi	a0,sp,72
    1834:	cacff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    1838:	d20512e3          	bnez	a0,155c <main+0x47c>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    183c:	04c10813          	addi	a6,sp,76
    1840:	f8000793          	li	a5,-128
    1844:	00100713          	li	a4,1
    1848:	00098693          	mv	a3,s3
    184c:	000c8613          	mv	a2,s9
    1850:	000a0593          	mv	a1,s4
    1854:	04810513          	addi	a0,sp,72
    1858:	c88ff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    185c:	d00510e3          	bnez	a0,155c <main+0x47c>
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    1860:	fff98793          	addi	a5,s3,-1
    1864:	017787b3          	add	a5,a5,s7
        pool_2ch_hw(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    1868:	000b8693          	mv	a3,s7
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    186c:	0377dbb3          	divu	s7,a5,s7
        pool_2ch_hw(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    1870:	000a0593          	mv	a1,s4
    1874:	00098613          	mv	a2,s3
    1878:	04400713          	li	a4,68
    187c:	000c8513          	mv	a0,s9
    1880:	965fe0ef          	jal	1e4 <pool_2ch_hw.constprop.0>
        residual_add_hw(regs, p_main, &buf_skip, p_next, next_len * 2U);
    1884:	001b9593          	slli	a1,s7,0x1
    const uint32_t full_words = count >> 2;
    1888:	0025d793          	srli	a5,a1,0x2
    const uint32_t rem = count & 3U;
    188c:	0035fe13          	andi	t3,a1,3
    for (uint32_t w = 0; w < full_words; ++w) {
    1890:	48078463          	beqz	a5,1d18 <main+0xc38>
    1894:	00279813          	slli	a6,a5,0x2
    1898:	80001737          	lui	a4,0x80001
    189c:	010a0533          	add	a0,s4,a6
    18a0:	000a0793          	mv	a5,s4
    18a4:	000c8693          	mv	a3,s9
    18a8:	c2c70713          	addi	a4,a4,-980 # 80000c2c <buf_skip>
        regs[REG_VEC_A] = a->words[w];
    18ac:	0007a603          	lw	a2,0(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    18b0:	00478793          	addi	a5,a5,4
    18b4:	00470713          	addi	a4,a4,4
        regs[REG_VEC_A] = a->words[w];
    18b8:	10c92023          	sw	a2,256(s2)
        regs[REG_VEC_B] = b->words[w];
    18bc:	ffc72603          	lw	a2,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    18c0:	00468693          	addi	a3,a3,4
        regs[REG_VEC_B] = b->words[w];
    18c4:	10c92223          	sw	a2,260(s2)
        out->words[w] = regs[REG_VEC_B];
    18c8:	10492603          	lw	a2,260(s2)
    18cc:	fec6ae23          	sw	a2,-4(a3)
    for (uint32_t w = 0; w < full_words; ++w) {
    18d0:	fcf51ee3          	bne	a0,a5,18ac <main+0x7cc>
    if (rem) {
    18d4:	020e0e63          	beqz	t3,1910 <main+0x830>
        regs[REG_VEC_A] = a->words[full_words];
    18d8:	010a07b3          	add	a5,s4,a6
    18dc:	0007a683          	lw	a3,0(a5)
        regs[REG_VEC_B] = b->words[full_words];
    18e0:	800017b7          	lui	a5,0x80001
    18e4:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
        regs[REG_VEC_A] = a->words[full_words];
    18e8:	10d92023          	sw	a3,256(s2)
        regs[REG_VEC_B] = b->words[full_words];
    18ec:	010787b3          	add	a5,a5,a6
    18f0:	0007a683          	lw	a3,0(a5)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    18f4:	ffc5f793          	andi	a5,a1,-4
    18f8:	00fc87b3          	add	a5,s9,a5
        regs[REG_VEC_B] = b->words[full_words];
    18fc:	10d92223          	sw	a3,260(s2)
        const uint32_t v = regs[REG_VEC_B];
    1900:	10492703          	lw	a4,260(s2)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    1904:	00875693          	srli	a3,a4,0x8
    1908:	00d780a3          	sb	a3,1(a5)
    190c:	00e78023          	sb	a4,0(a5)
    uint32_t hash = UINT32_C(2166136261);
    1910:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1914:	01000637          	lui	a2,0x1000
    uint32_t hash = UINT32_C(2166136261);
    1918:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    191c:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
    1920:	00000693          	li	a3,0
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1924:	00dc8733          	add	a4,s9,a3
    1928:	00074703          	lbu	a4,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    192c:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1930:	00f747b3          	xor	a5,a4,a5
    1934:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1938:	feb6e6e3          	bltu	a3,a1,1924 <main+0x844>
        stage_xor ^= fnv1a(p_main->bytes, cur_len * 2U);
    193c:	00f4c4b3          	xor	s1,s1,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    1940:	00140413          	addi	s0,s0,1
    1944:	00800793          	li	a5,8
    1948:	02f40a63          	beq	s0,a5,197c <main+0x89c>
    194c:	000c8793          	mv	a5,s9
    1950:	000b8993          	mv	s3,s7
    1954:	000a0c93          	mv	s9,s4
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1958:	02012b83          	lw	s7,32(sp)
    for (uint32_t b = 0; b < 8U; ++b) {
    195c:	00078a13          	mv	s4,a5
    1960:	d6dff06f          	j	16cc <main+0x5ec>
        LOG("AFIB_E2E_ERROR,RED1\n");
    1964:	000035b7          	lui	a1,0x3
    1968:	fff50537          	lui	a0,0xfff50
    196c:	cd458593          	addi	a1,a1,-812 # 2cd4 <__fini_array_end>
    1970:	29c010ef          	jal	2c0c <neorv32_uart_printf>
        return 1;
    1974:	00100513          	li	a0,1
    1978:	be5ff06f          	j	155c <main+0x47c>
    197c:	03c12383          	lw	t2,60(sp)
    sw_red1 = cycle() - tc0;
    1980:	01012703          	lw	a4,16(sp)
    1984:	02912223          	sw	s1,36(sp)
    1988:	02812303          	lw	t1,40(sp)
    198c:	000c8493          	mv	s1,s9
    1990:	02c12883          	lw	a7,44(sp)
    1994:	000a0c93          	mv	s9,s4
    1998:	03012e03          	lw	t3,48(sp)
    199c:	03412983          	lw	s3,52(sp)
    19a0:	03812a03          	lw	s4,56(sp)
    19a4:	04812783          	lw	a5,72(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    19a8:	00196537          	lui	a0,0x196
    19ac:	3c6ef5b7          	lui	a1,0x3c6ef
    19b0:	00040f93          	mv	t6,s0
    19b4:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    19b8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    sw_red1 = cycle() - tc0;
    19bc:	40e38633          	sub	a2,t2,a4
    19c0:	00000693          	li	a3,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    19c4:	40000f37          	lui	t5,0x40000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    19c8:	02a787b3          	mul	a5,a5,a0
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    19cc:	00dc02b3          	add	t0,s8,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    19d0:	00db0eb3          	add	t4,s6,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    19d4:	00da8833          	add	a6,s5,a3
    for (uint32_t c = 0; c < ch; ++c) {
    19d8:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    19dc:	00b787b3          	add	a5,a5,a1
    19e0:	02a78733          	mul	a4,a5,a0
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    19e4:	0147d793          	srli	a5,a5,0x14
    19e8:	80078793          	addi	a5,a5,-2048
    19ec:	00f2a023          	sw	a5,0(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    19f0:	00b70733          	add	a4,a4,a1
    19f4:	02a707b3          	mul	a5,a4,a0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    19f8:	00271713          	slli	a4,a4,0x2
    19fc:	00275713          	srli	a4,a4,0x2
    1a00:	01e76733          	or	a4,a4,t5
    1a04:	00eea023          	sw	a4,0(t4) # 7f0000 <__neorv32_ram_size+0x7e0000>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a08:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1a0c:	0187d713          	srli	a4,a5,0x18
    1a10:	00777713          	andi	a4,a4,7
    1a14:	00570713          	addi	a4,a4,5
    1a18:	00e82023          	sw	a4,0(a6)
    for (uint32_t c = 0; c < ch; ++c) {
    1a1c:	fbf696e3          	bne	a3,t6,19c8 <main+0x8e8>
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1a20:	000c2703          	lw	a4,0(s8)
    1a24:	04f12423          	sw	a5,72(sp)
    1a28:	f00007b7          	lui	a5,0xf0000
    1a2c:	40e7a023          	sw	a4,1024(a5) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    1a30:	000b2703          	lw	a4,0(s6)
    1a34:	f00007b7          	lui	a5,0xf0000
    1a38:	40048513          	addi	a0,s1,1024
    1a3c:	44e7a023          	sw	a4,1088(a5) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1a40:	000aa703          	lw	a4,0(s5)
    1a44:	f00007b7          	lui	a5,0xf0000
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1a48:	004c2583          	lw	a1,4(s8)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1a4c:	40e00733          	neg	a4,a4
    1a50:	48e7a023          	sw	a4,1152(a5) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    1a54:	004b2683          	lw	a3,4(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1a58:	004aa703          	lw	a4,4(s5)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1a5c:	f00007b7          	lui	a5,0xf0000
    1a60:	40b7a223          	sw	a1,1028(a5) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    1a64:	f00007b7          	lui	a5,0xf0000
    1a68:	44d7a223          	sw	a3,1092(a5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1a6c:	40e00733          	neg	a4,a4
    1a70:	f00007b7          	lui	a5,0xf0000
    1a74:	48e7a223          	sw	a4,1156(a5) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1a78:	f00006b7          	lui	a3,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    1a7c:	007f07b7          	lui	a5,0x7f0
    1a80:	4cf6a023          	sw	a5,1216(a3) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    1a84:	000c8713          	mv	a4,s9
    1a88:	00048793          	mv	a5,s1
        regs[REG_VEC_PREACT] = in->words[w];
    1a8c:	0007a583          	lw	a1,0(a5) # 7f0000 <__neorv32_ram_size+0x7e0000>
    for (uint32_t w = 0; w < full_words; ++w) {
    1a90:	00478793          	addi	a5,a5,4
    1a94:	00470713          	addi	a4,a4,4
        regs[REG_VEC_PREACT] = in->words[w];
    1a98:	10b6aa23          	sw	a1,276(a3)
        out->words[w] = regs[REG_VEC_PREACT];
    1a9c:	1146a583          	lw	a1,276(a3)
    1aa0:	feb72e23          	sw	a1,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    1aa4:	fef514e3          	bne	a0,a5,1a8c <main+0x9ac>
        regs[REG_VEC_PREACT] = in->words[full_words];
    1aa8:	4004a783          	lw	a5,1024(s1)
    1aac:	80000eb7          	lui	t4,0x80000
    1ab0:	024e8713          	addi	a4,t4,36 # 80000024 <w_buf>
    1ab4:	10f6aa23          	sw	a5,276(a3)
        const uint32_t v = regs[REG_VEC_PREACT];
    1ab8:	40770813          	addi	a6,a4,1031
    1abc:	1146a703          	lw	a4,276(a3)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    1ac0:	04812783          	lw	a5,72(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ac4:	00196537          	lui	a0,0x196
    1ac8:	3c6ef5b7          	lui	a1,0x3c6ef
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    1acc:	40ec9023          	sh	a4,1024(s9)
    for (uint32_t i = 0; i < count; ++i)
    1ad0:	7ff80813          	addi	a6,a6,2047
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ad4:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1ad8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    1adc:	024e8713          	addi	a4,t4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ae0:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    1ae4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ae8:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1aec:	0187d693          	srli	a3,a5,0x18
    1af0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1af4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1af8:	fee814e3          	bne	a6,a4,1ae0 <main+0xa00>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1afc:	001965b7          	lui	a1,0x196
    1b00:	3c6ef6b7          	lui	a3,0x3c6ef
    1b04:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1b08:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t i = 0; i < count; ++i)
    1b0c:	00000713          	li	a4,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b10:	40000f37          	lui	t5,0x40000
    for (uint32_t c = 0; c < ch; ++c) {
    1b14:	00c00813          	li	a6,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b18:	02b787b3          	mul	a5,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1b1c:	00ec02b3          	add	t0,s8,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b20:	00eb0fb3          	add	t6,s6,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1b24:	00ea8eb3          	add	t4,s5,a4
    for (uint32_t c = 0; c < ch; ++c) {
    1b28:	00470713          	addi	a4,a4,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b2c:	00d787b3          	add	a5,a5,a3
    1b30:	02b78533          	mul	a0,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1b34:	0147d793          	srli	a5,a5,0x14
    1b38:	80078793          	addi	a5,a5,-2048
    1b3c:	00f2a023          	sw	a5,0(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b40:	00d50533          	add	a0,a0,a3
    1b44:	02b507b3          	mul	a5,a0,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b48:	00251513          	slli	a0,a0,0x2
    1b4c:	00255513          	srli	a0,a0,0x2
    1b50:	01e56533          	or	a0,a0,t5
    1b54:	00afa023          	sw	a0,0(t6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b58:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1b5c:	0187d513          	srli	a0,a5,0x18
    1b60:	00757513          	andi	a0,a0,7
    1b64:	00550513          	addi	a0,a0,5
    1b68:	00aea023          	sw	a0,0(t4)
    for (uint32_t c = 0; c < ch; ++c) {
    1b6c:	fb0716e3          	bne	a4,a6,1b18 <main+0xa38>
    for (uint32_t c = 0; c < 3U; ++c) {
    1b70:	000012b7          	lui	t0,0x1
    1b74:	04f12423          	sw	a5,72(sp)
    1b78:	c0628293          	addi	t0,t0,-1018 # c06 <conv1d_sw.constprop.0+0x912>
    1b7c:	04410813          	addi	a6,sp,68
    for (uint32_t c = 0; c < ch; ++c) {
    1b80:	00000513          	li	a0,0
    1b84:	402c8693          	addi	a3,s9,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1b88:	40000937          	lui	s2,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1b8c:	00100493          	li	s1,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1b90:	f8000b93          	li	s7,-128
    1b94:	07f00e93          	li	t4,127
        for (uint32_t i = 0; i < flat_len; ++i)
    1b98:	800007b7          	lui	a5,0x80000
    1b9c:	02478793          	addi	a5,a5,36 # 80000024 <w_buf>
    1ba0:	00f505b3          	add	a1,a0,a5
        int32_t sum = 0;
    1ba4:	00000f13          	li	t5,0
    for (uint32_t c = 0; c < ch; ++c) {
    1ba8:	000c8793          	mv	a5,s9
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1bac:	00078703          	lb	a4,0(a5)
    1bb0:	00058f83          	lb	t6,0(a1)
        for (uint32_t i = 0; i < flat_len; ++i)
    1bb4:	00178793          	addi	a5,a5,1
    1bb8:	00158593          	addi	a1,a1,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1bbc:	03f70733          	mul	a4,a4,t6
    1bc0:	00ef0f33          	add	t5,t5,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1bc4:	fef694e3          	bne	a3,a5,1bac <main+0xacc>
    const int32_t corrected = raw + q_bias[ch];
    1bc8:	000c2703          	lw	a4,0(s8)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1bcc:	000b2783          	lw	a5,0(s6)
    const uint32_t shift = q_shift[ch];
    1bd0:	000aa583          	lw	a1,0(s5)
    const int32_t corrected = raw + q_bias[ch];
    1bd4:	00ef0f33          	add	t5,t5,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1bd8:	02ff0733          	mul	a4,t5,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1bdc:	00b49fb3          	sll	t6,s1,a1
    1be0:	ffff8f93          	addi	t6,t6,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1be4:	001fd413          	srli	s0,t6,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1be8:	f8000d13          	li	s10,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1bec:	02ff1f33          	mulh	t5,t5,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1bf0:	012707b3          	add	a5,a4,s2
    1bf4:	00e7b733          	sltu	a4,a5,a4
    1bf8:	01f7d793          	srli	a5,a5,0x1f
    1bfc:	01e70733          	add	a4,a4,t5
    1c00:	00171713          	slli	a4,a4,0x1
    1c04:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1c08:	01f7d713          	srli	a4,a5,0x1f
    1c0c:	00e40433          	add	s0,s0,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1c10:	00ffffb3          	and	t6,t6,a5
    1c14:	40b7d733          	sra	a4,a5,a1
    1c18:	01f437b3          	sltu	a5,s0,t6
    1c1c:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1c20:	0177c663          	blt	a5,s7,1c2c <main+0xb4c>
    1c24:	10fec463          	blt	t4,a5,1d2c <main+0xc4c>
    1c28:	00078d13          	mv	s10,a5
        out[c] = requant_sample(sum, c, -128);
    1c2c:	01a80023          	sb	s10,0(a6)
    for (uint32_t c = 0; c < 3U; ++c) {
    1c30:	40250513          	addi	a0,a0,1026
    1c34:	00180813          	addi	a6,a6,1
    1c38:	004c0c13          	addi	s8,s8,4
    1c3c:	004b0b13          	addi	s6,s6,4
    1c40:	004a8a93          	addi	s5,s5,4
    1c44:	f4551ae3          	bne	a0,t0,1b98 <main+0xab8>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1c48:	00612c23          	sw	t1,24(sp)
    1c4c:	01c12a23          	sw	t3,20(sp)
    1c50:	b0002773          	csrr	a4,mcycle
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1c54:	01c12683          	lw	a3,28(sp)
    1c58:	01012783          	lw	a5,16(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1c5c:	04414503          	lbu	a0,68(sp)
    1c60:	01000937          	lui	s2,0x1000
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1c64:	40d787b3          	sub	a5,a5,a3
    1c68:	407787b3          	sub	a5,a5,t2
    1c6c:	00e78433          	add	s0,a5,a4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1c70:	811ca7b7          	lui	a5,0x811ca
    1c74:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1c78:	19390913          	addi	s2,s2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1c7c:	00f54533          	xor	a0,a0,a5
    1c80:	03250533          	mul	a0,a0,s2
    1c84:	04514803          	lbu	a6,69(sp)
    1c88:	04614e83          	lbu	t4,70(sp)
    const uint32_t non_conv = total_e2e - conv_cyc;
    1c8c:	04c12f03          	lw	t5,76(sp)
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1c90:	000035b7          	lui	a1,0x3
    1c94:	00098793          	mv	a5,s3
    1c98:	00088713          	mv	a4,a7
    1c9c:	000a0693          	mv	a3,s4
    1ca0:	cec58593          	addi	a1,a1,-788 # 2cec <__fini_array_end+0x18>
    const uint32_t non_conv = total_e2e - conv_cyc;
    1ca4:	41e409b3          	sub	s3,s0,t5
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1ca8:	01054533          	xor	a0,a0,a6
    1cac:	03250833          	mul	a6,a0,s2
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1cb0:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cb4:	010ec4b3          	xor	s1,t4,a6
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1cb8:	755000ef          	jal	2c0c <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1cbc:	03248533          	mul	a0,s1,s2
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    1cc0:	02412783          	lw	a5,36(sp)
    1cc4:	04610883          	lb	a7,70(sp)
    1cc8:	04510803          	lb	a6,69(sp)
    1ccc:	04c12683          	lw	a3,76(sp)
    1cd0:	00f12223          	sw	a5,4(sp)
    1cd4:	04410783          	lb	a5,68(sp)
    1cd8:	000035b7          	lui	a1,0x3
    1cdc:	00098713          	mv	a4,s3
    1ce0:	00040613          	mv	a2,s0
    1ce4:	d0858593          	addi	a1,a1,-760 # 2d08 <__fini_array_end+0x34>
    1ce8:	00a12023          	sw	a0,0(sp)
    1cec:	fff50537          	lui	a0,0xfff50
    1cf0:	71d000ef          	jal	2c0c <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    1cf4:	000035b7          	lui	a1,0x3
    1cf8:	fff50537          	lui	a0,0xfff50
    1cfc:	d3458593          	addi	a1,a1,-716 # 2d34 <__fini_array_end+0x60>
    1d00:	70d000ef          	jal	2c0c <neorv32_uart_printf>
    return h_red1_hw != h_red1_sw;
    1d04:	01412e03          	lw	t3,20(sp)
    1d08:	01812303          	lw	t1,24(sp)
    1d0c:	41c30333          	sub	t1,t1,t3
    1d10:	00603533          	snez	a0,t1
    1d14:	849ff06f          	j	155c <main+0x47c>
    if (rem) {
    1d18:	00000813          	li	a6,0
    1d1c:	ba0e1ee3          	bnez	t3,18d8 <main+0x7f8>
    uint32_t hash = UINT32_C(2166136261);
    1d20:	811ca7b7          	lui	a5,0x811ca
    1d24:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1d28:	c15ff06f          	j	193c <main+0x85c>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1d2c:	07f00d13          	li	s10,127
    1d30:	efdff06f          	j	1c2c <main+0xb4c>

00001d34 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1d34:	000037b7          	lui	a5,0x3
    1d38:	d4478793          	addi	a5,a5,-700 # 2d44 <__fini_array_end+0x70>
    1d3c:	0047a683          	lw	a3,4(a5)
    1d40:	0087a703          	lw	a4,8(a5)
    1d44:	0007a803          	lw	a6,0(a5)
    1d48:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1d4c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1d50:	00d12823          	sw	a3,16(sp)
    1d54:	00e12a23          	sw	a4,20(sp)
    1d58:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1d5c:	00012e23          	sw	zero,28(sp)
    1d60:	02012023          	sw	zero,32(sp)
    1d64:	02012223          	sw	zero,36(sp)
    1d68:	02012423          	sw	zero,40(sp)
    1d6c:	02012623          	sw	zero,44(sp)
    1d70:	02012823          	sw	zero,48(sp)
    1d74:	02012a23          	sw	zero,52(sp)
    1d78:	02012c23          	sw	zero,56(sp)
    1d7c:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1d80:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1d84:	ffe60693          	addi	a3,a2,-2
    1d88:	00e00793          	li	a5,14
    1d8c:	03f10713          	addi	a4,sp,63
    1d90:	04d7e263          	bltu	a5,a3,1dd4 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1d94:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1d98:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1d9c:	00058693          	mv	a3,a1
    num /= base;
    1da0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1da4:	00f107b3          	add	a5,sp,a5
    1da8:	00c7c783          	lbu	a5,12(a5)
    1dac:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1db0:	fec6f2e3          	bgeu	a3,a2,1d94 <neorv32_aux_itoa+0x60>
    1db4:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1db8:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1dbc:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1dc0:	00070663          	beqz	a4,1dcc <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1dc4:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1dc8:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1dcc:	04010713          	addi	a4,sp,64
    1dd0:	fef714e3          	bne	a4,a5,1db8 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1dd4:	00050023          	sb	zero,0(a0)
}
    1dd8:	04010113          	addi	sp,sp,64
    1ddc:	00008067          	ret

00001de0 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1de0:	34011073          	csrw	mscratch,sp
    1de4:	f8010113          	addi	sp,sp,-128
    1de8:	00112223          	sw	ra,4(sp)
    1dec:	340110f3          	csrrw	ra,mscratch,sp
    1df0:	00112423          	sw	ra,8(sp)
    1df4:	00312623          	sw	gp,12(sp)
    1df8:	00412823          	sw	tp,16(sp)
    1dfc:	00512a23          	sw	t0,20(sp)
    1e00:	00612c23          	sw	t1,24(sp)
    1e04:	00712e23          	sw	t2,28(sp)
    1e08:	02812023          	sw	s0,32(sp)
    1e0c:	02912223          	sw	s1,36(sp)
    1e10:	02a12423          	sw	a0,40(sp)
    1e14:	02b12623          	sw	a1,44(sp)
    1e18:	02c12823          	sw	a2,48(sp)
    1e1c:	02d12a23          	sw	a3,52(sp)
    1e20:	02e12c23          	sw	a4,56(sp)
    1e24:	02f12e23          	sw	a5,60(sp)
    1e28:	05012023          	sw	a6,64(sp)
    1e2c:	05112223          	sw	a7,68(sp)
    1e30:	05212423          	sw	s2,72(sp)
    1e34:	05312623          	sw	s3,76(sp)
    1e38:	05412823          	sw	s4,80(sp)
    1e3c:	05512a23          	sw	s5,84(sp)
    1e40:	05612c23          	sw	s6,88(sp)
    1e44:	05712e23          	sw	s7,92(sp)
    1e48:	07812023          	sw	s8,96(sp)
    1e4c:	07912223          	sw	s9,100(sp)
    1e50:	07a12423          	sw	s10,104(sp)
    1e54:	07b12623          	sw	s11,108(sp)
    1e58:	07c12823          	sw	t3,112(sp)
    1e5c:	07d12a23          	sw	t4,116(sp)
    1e60:	07e12c23          	sw	t5,120(sp)
    1e64:	07f12e23          	sw	t6,124(sp)
    1e68:	34202573          	csrr	a0,mcause
    1e6c:	01855593          	srli	a1,a0,0x18
    1e70:	01f57613          	andi	a2,a0,31
    1e74:	00261613          	slli	a2,a2,0x2
    1e78:	00b60633          	add	a2,a2,a1
    1e7c:	80002517          	auipc	a0,0x80002
    1e80:	dbc50513          	addi	a0,a0,-580 # 80003c38 <__neorv32_rte_vector_lut>
    1e84:	00a60633          	add	a2,a2,a0
    1e88:	00062603          	lw	a2,0(a2)
    1e8c:	000600e7          	jalr	a2
    1e90:	34202573          	csrr	a0,mcause
    1e94:	00054c63          	bltz	a0,1eac <__neorv32_rte_core+0xcc>
    1e98:	00100593          	li	a1,1
    1e9c:	00b50863          	beq	a0,a1,1eac <__neorv32_rte_core+0xcc>
    1ea0:	341025f3          	csrr	a1,mepc
    1ea4:	00458513          	addi	a0,a1,4
    1ea8:	34151073          	csrw	mepc,a0
    1eac:	00412083          	lw	ra,4(sp)
    1eb0:	00c12183          	lw	gp,12(sp)
    1eb4:	01012203          	lw	tp,16(sp)
    1eb8:	01412283          	lw	t0,20(sp)
    1ebc:	01812303          	lw	t1,24(sp)
    1ec0:	01c12383          	lw	t2,28(sp)
    1ec4:	02012403          	lw	s0,32(sp)
    1ec8:	02412483          	lw	s1,36(sp)
    1ecc:	02812503          	lw	a0,40(sp)
    1ed0:	02c12583          	lw	a1,44(sp)
    1ed4:	03012603          	lw	a2,48(sp)
    1ed8:	03412683          	lw	a3,52(sp)
    1edc:	03812703          	lw	a4,56(sp)
    1ee0:	03c12783          	lw	a5,60(sp)
    1ee4:	04012803          	lw	a6,64(sp)
    1ee8:	04412883          	lw	a7,68(sp)
    1eec:	04812903          	lw	s2,72(sp)
    1ef0:	04c12983          	lw	s3,76(sp)
    1ef4:	05012a03          	lw	s4,80(sp)
    1ef8:	05412a83          	lw	s5,84(sp)
    1efc:	05812b03          	lw	s6,88(sp)
    1f00:	05c12b83          	lw	s7,92(sp)
    1f04:	06012c03          	lw	s8,96(sp)
    1f08:	06412c83          	lw	s9,100(sp)
    1f0c:	06812d03          	lw	s10,104(sp)
    1f10:	06c12d83          	lw	s11,108(sp)
    1f14:	07012e03          	lw	t3,112(sp)
    1f18:	07412e83          	lw	t4,116(sp)
    1f1c:	07812f03          	lw	t5,120(sp)
    1f20:	07c12f83          	lw	t6,124(sp)
    1f24:	00812103          	lw	sp,8(sp)
    1f28:	30200073          	mret

00001f2c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1f2c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f30:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1f34:	02112e23          	sw	ra,60(sp)
    1f38:	02812c23          	sw	s0,56(sp)
    1f3c:	02912a23          	sw	s1,52(sp)
    1f40:	03212823          	sw	s2,48(sp)
    1f44:	03312623          	sw	s3,44(sp)
    1f48:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f4c:	7f0000ef          	jal	273c <neorv32_uart_available>
    1f50:	0c051463          	bnez	a0,2018 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1f54:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1f58:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f5c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1f60:	08078e63          	beqz	a5,1ffc <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f64:	7d8000ef          	jal	273c <neorv32_uart_available>
    1f68:	0c051263          	bnez	a0,202c <__neorv32_rte_panic+0x100>
    1f6c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1f70:	00b7d713          	srli	a4,a5,0xb
    1f74:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f78:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1f7c:	04070263          	beqz	a4,1fc0 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f80:	7bc000ef          	jal	273c <neorv32_uart_available>
    1f84:	0a051e63          	bnez	a0,2040 <__neorv32_rte_panic+0x114>
    1f88:	34202973          	csrr	s2,mcause
  switch (cause) {
    1f8c:	00b00793          	li	a5,11
    1f90:	0527fa63          	bgeu	a5,s2,1fe4 <__neorv32_rte_panic+0xb8>
    1f94:	800007b7          	lui	a5,0x80000
    1f98:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1f9c:	00f907b3          	add	a5,s2,a5
    1fa0:	01c00713          	li	a4,28
    1fa4:	0af76863          	bltu	a4,a5,2054 <__neorv32_rte_panic+0x128>
    1fa8:	00003737          	lui	a4,0x3
    1fac:	00279793          	slli	a5,a5,0x2
    1fb0:	07c70713          	addi	a4,a4,124 # 307c <__fini_array_end+0x3a8>
    1fb4:	00e787b3          	add	a5,a5,a4
    1fb8:	0007a783          	lw	a5,0(a5)
    1fbc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fc0:	77c000ef          	jal	273c <neorv32_uart_available>
    1fc4:	fc0502e3          	beqz	a0,1f88 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fc8:	000035b7          	lui	a1,0x3
    1fcc:	d8858593          	addi	a1,a1,-632 # 2d88 <__fini_array_end+0xb4>
    1fd0:	fff50537          	lui	a0,0xfff50
    1fd4:	045000ef          	jal	2818 <neorv32_uart_puts>
    1fd8:	34202973          	csrr	s2,mcause
  switch (cause) {
    1fdc:	00b00793          	li	a5,11
    1fe0:	fb27eae3          	bltu	a5,s2,1f94 <__neorv32_rte_panic+0x68>
    1fe4:	00003737          	lui	a4,0x3
    1fe8:	0f070713          	addi	a4,a4,240 # 30f0 <__fini_array_end+0x41c>
    1fec:	00291793          	slli	a5,s2,0x2
    1ff0:	00e787b3          	add	a5,a5,a4
    1ff4:	0007a783          	lw	a5,0(a5)
    1ff8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ffc:	740000ef          	jal	273c <neorv32_uart_available>
    2000:	f60506e3          	beqz	a0,1f6c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    2004:	000035b7          	lui	a1,0x3
    2008:	d7c58593          	addi	a1,a1,-644 # 2d7c <__fini_array_end+0xa8>
    200c:	fff50537          	lui	a0,0xfff50
    2010:	009000ef          	jal	2818 <neorv32_uart_puts>
    2014:	f59ff06f          	j	1f6c <__neorv32_rte_panic+0x40>
    2018:	000035b7          	lui	a1,0x3
    201c:	d5858593          	addi	a1,a1,-680 # 2d58 <__fini_array_end+0x84>
    2020:	fff50537          	lui	a0,0xfff50
    2024:	7f4000ef          	jal	2818 <neorv32_uart_puts>
    2028:	f2dff06f          	j	1f54 <__neorv32_rte_panic+0x28>
    202c:	000035b7          	lui	a1,0x3
    2030:	d7458593          	addi	a1,a1,-652 # 2d74 <__fini_array_end+0xa0>
    2034:	fff50537          	lui	a0,0xfff50
    2038:	7e0000ef          	jal	2818 <neorv32_uart_puts>
    203c:	f31ff06f          	j	1f6c <__neorv32_rte_panic+0x40>
    2040:	000035b7          	lui	a1,0x3
    2044:	d8458593          	addi	a1,a1,-636 # 2d84 <__fini_array_end+0xb0>
    2048:	fff50537          	lui	a0,0xfff50
    204c:	7cc000ef          	jal	2818 <neorv32_uart_puts>
    2050:	f39ff06f          	j	1f88 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2054:	fff50537          	lui	a0,0xfff50
    2058:	6e4000ef          	jal	273c <neorv32_uart_available>
    205c:	62051a63          	bnez	a0,2690 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    2060:	00003437          	lui	s0,0x3
    2064:	06840413          	addi	s0,s0,104 # 3068 <__fini_array_end+0x394>
    2068:	00042583          	lw	a1,0(s0)
    206c:	00442603          	lw	a2,4(s0)
    2070:	00842683          	lw	a3,8(s0)
    2074:	00c42703          	lw	a4,12(s0)
    2078:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    207c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2080:	00b12623          	sw	a1,12(sp)
    2084:	00c12823          	sw	a2,16(sp)
    2088:	00d12a23          	sw	a3,20(sp)
    208c:	00e12c23          	sw	a4,24(sp)
    2090:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2094:	6a8000ef          	jal	273c <neorv32_uart_available>
    2098:	50051a63          	bnez	a0,25ac <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    209c:	00100993          	li	s3,1
    20a0:	0480006f          	j	20e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20a4:	fff50537          	lui	a0,0xfff50
    20a8:	00003437          	lui	s0,0x3
    20ac:	690000ef          	jal	273c <neorv32_uart_available>
    20b0:	06840413          	addi	s0,s0,104 # 3068 <__fini_array_end+0x394>
    20b4:	fe0504e3          	beqz	a0,209c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    20b8:	000035b7          	lui	a1,0x3
    20bc:	dbc58593          	addi	a1,a1,-580 # 2dbc <__fini_array_end+0xe8>
    20c0:	fff50537          	lui	a0,0xfff50
    20c4:	754000ef          	jal	2818 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    20c8:	00100993          	li	s3,1
    20cc:	01c0006f          	j	20e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20d0:	fff50537          	lui	a0,0xfff50
    20d4:	668000ef          	jal	273c <neorv32_uart_available>
    20d8:	5e051063          	bnez	a0,26b8 <__neorv32_rte_panic_halt+0x4a8>
    20dc:	00003437          	lui	s0,0x3
    20e0:	06840413          	addi	s0,s0,104 # 3068 <__fini_array_end+0x394>
  uint32_t fatal = 0;
    20e4:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20e8:	fff50537          	lui	a0,0xfff50
    20ec:	650000ef          	jal	273c <neorv32_uart_available>
    20f0:	56051263          	bnez	a0,2654 <__neorv32_rte_panic_halt+0x444>
    20f4:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    20f8:	00042583          	lw	a1,0(s0)
    20fc:	00442603          	lw	a2,4(s0)
    2100:	00842683          	lw	a3,8(s0)
    2104:	00c42703          	lw	a4,12(s0)
    2108:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    210c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2110:	00b12623          	sw	a1,12(sp)
    2114:	00c12823          	sw	a2,16(sp)
    2118:	00d12a23          	sw	a3,20(sp)
    211c:	00e12c23          	sw	a4,24(sp)
    2120:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2124:	618000ef          	jal	273c <neorv32_uart_available>
    2128:	4e051063          	bnez	a0,2608 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    212c:	fff50537          	lui	a0,0xfff50
    2130:	60c000ef          	jal	273c <neorv32_uart_available>
    2134:	4c051063          	bnez	a0,25f4 <__neorv32_rte_panic_halt+0x3e4>
    2138:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    213c:	00042583          	lw	a1,0(s0)
    2140:	00442603          	lw	a2,4(s0)
    2144:	00842683          	lw	a3,8(s0)
    2148:	00c42703          	lw	a4,12(s0)
    214c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2150:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2154:	00b12623          	sw	a1,12(sp)
    2158:	00c12823          	sw	a2,16(sp)
    215c:	00d12a23          	sw	a3,20(sp)
    2160:	00e12c23          	sw	a4,24(sp)
    2164:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2168:	5d4000ef          	jal	273c <neorv32_uart_available>
    216c:	02051c63          	bnez	a0,21a4 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    2170:	06094c63          	bltz	s2,21e8 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    2174:	08099863          	bnez	s3,2204 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2178:	fff50537          	lui	a0,0xfff50
    217c:	5c0000ef          	jal	273c <neorv32_uart_available>
    2180:	0a051263          	bnez	a0,2224 <__neorv32_rte_panic_halt+0x14>
}
    2184:	03c12083          	lw	ra,60(sp)
    2188:	03812403          	lw	s0,56(sp)
    218c:	03412483          	lw	s1,52(sp)
    2190:	03012903          	lw	s2,48(sp)
    2194:	02c12983          	lw	s3,44(sp)
    2198:	02812a03          	lw	s4,40(sp)
    219c:	04010113          	addi	sp,sp,64
    21a0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    21a4:	03000593          	li	a1,48
    21a8:	fff50537          	lui	a0,0xfff50
    21ac:	658000ef          	jal	2804 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    21b0:	07800593          	li	a1,120
    21b4:	fff50537          	lui	a0,0xfff50
    21b8:	64c000ef          	jal	2804 <neorv32_uart_putc>
    21bc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    21c0:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    21c4:	0084d7b3          	srl	a5,s1,s0
    21c8:	00f7f793          	andi	a5,a5,15
    21cc:	00f107b3          	add	a5,sp,a5
    21d0:	00c7c583          	lbu	a1,12(a5)
    21d4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    21d8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    21dc:	628000ef          	jal	2804 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    21e0:	ff4412e3          	bne	s0,s4,21c4 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    21e4:	f80958e3          	bgez	s2,2174 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21e8:	fff50537          	lui	a0,0xfff50
    21ec:	550000ef          	jal	273c <neorv32_uart_available>
    21f0:	48051663          	bnez	a0,267c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    21f4:	00100793          	li	a5,1
    21f8:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    21fc:	3047b073          	csrc	mie,a5
  if (fatal) {
    2200:	f6098ce3          	beqz	s3,2178 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2204:	fff50537          	lui	a0,0xfff50
    2208:	534000ef          	jal	273c <neorv32_uart_available>
    220c:	44051e63          	bnez	a0,2668 <__neorv32_rte_panic_halt+0x458>

00002210 <__neorv32_rte_panic_halt>:
    asm volatile (
    2210:	10500073          	wfi
    2214:	ffdff06f          	j	2210 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2218:	fff50537          	lui	a0,0xfff50
    221c:	520000ef          	jal	273c <neorv32_uart_available>
    2220:	f60502e3          	beqz	a0,2184 <__neorv32_rte_panic+0x258>
}
    2224:	03812403          	lw	s0,56(sp)
    2228:	03c12083          	lw	ra,60(sp)
    222c:	03412483          	lw	s1,52(sp)
    2230:	03012903          	lw	s2,48(sp)
    2234:	02c12983          	lw	s3,44(sp)
    2238:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    223c:	000035b7          	lui	a1,0x3
    2240:	04c58593          	addi	a1,a1,76 # 304c <__fini_array_end+0x378>
    2244:	fff50537          	lui	a0,0xfff50
}
    2248:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    224c:	5cc0006f          	j	2818 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2250:	fff50537          	lui	a0,0xfff50
    2254:	4e8000ef          	jal	273c <neorv32_uart_available>
    2258:	44051663          	bnez	a0,26a4 <__neorv32_rte_panic_halt+0x494>
    225c:	00003437          	lui	s0,0x3
    2260:	06840413          	addi	s0,s0,104 # 3068 <__fini_array_end+0x394>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2264:	00090993          	mv	s3,s2
    2268:	e81ff06f          	j	20e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    226c:	fff50537          	lui	a0,0xfff50
    2270:	4cc000ef          	jal	273c <neorv32_uart_available>
    2274:	e60504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2278:	000035b7          	lui	a1,0x3
    227c:	e2058593          	addi	a1,a1,-480 # 2e20 <__fini_array_end+0x14c>
    2280:	fff50537          	lui	a0,0xfff50
    2284:	594000ef          	jal	2818 <neorv32_uart_puts>
    2288:	e55ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    228c:	fff50537          	lui	a0,0xfff50
    2290:	4ac000ef          	jal	273c <neorv32_uart_available>
    2294:	e40504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2298:	000035b7          	lui	a1,0x3
    229c:	df458593          	addi	a1,a1,-524 # 2df4 <__fini_array_end+0x120>
    22a0:	fff50537          	lui	a0,0xfff50
    22a4:	574000ef          	jal	2818 <neorv32_uart_puts>
    22a8:	e35ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    22ac:	fff50537          	lui	a0,0xfff50
    22b0:	48c000ef          	jal	273c <neorv32_uart_available>
    22b4:	e20504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    22b8:	000035b7          	lui	a1,0x3
    22bc:	e0c58593          	addi	a1,a1,-500 # 2e0c <__fini_array_end+0x138>
    22c0:	fff50537          	lui	a0,0xfff50
    22c4:	554000ef          	jal	2818 <neorv32_uart_puts>
    22c8:	e15ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    22cc:	fff50537          	lui	a0,0xfff50
    22d0:	46c000ef          	jal	273c <neorv32_uart_available>
    22d4:	e00504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    22d8:	000035b7          	lui	a1,0x3
    22dc:	ddc58593          	addi	a1,a1,-548 # 2ddc <__fini_array_end+0x108>
    22e0:	fff50537          	lui	a0,0xfff50
    22e4:	534000ef          	jal	2818 <neorv32_uart_puts>
    22e8:	df5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    22ec:	fff50537          	lui	a0,0xfff50
    22f0:	44c000ef          	jal	273c <neorv32_uart_available>
    22f4:	de0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    22f8:	000035b7          	lui	a1,0x3
    22fc:	e5058593          	addi	a1,a1,-432 # 2e50 <__fini_array_end+0x17c>
    2300:	fff50537          	lui	a0,0xfff50
    2304:	514000ef          	jal	2818 <neorv32_uart_puts>
    2308:	dd5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    230c:	fff50537          	lui	a0,0xfff50
    2310:	42c000ef          	jal	273c <neorv32_uart_available>
    2314:	dc0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2318:	000035b7          	lui	a1,0x3
    231c:	e7058593          	addi	a1,a1,-400 # 2e70 <__fini_array_end+0x19c>
    2320:	fff50537          	lui	a0,0xfff50
    2324:	4f4000ef          	jal	2818 <neorv32_uart_puts>
    2328:	db5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    232c:	fff50537          	lui	a0,0xfff50
    2330:	40c000ef          	jal	273c <neorv32_uart_available>
    2334:	da0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2338:	000035b7          	lui	a1,0x3
    233c:	e3c58593          	addi	a1,a1,-452 # 2e3c <__fini_array_end+0x168>
    2340:	fff50537          	lui	a0,0xfff50
    2344:	4d4000ef          	jal	2818 <neorv32_uart_puts>
    2348:	d95ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    234c:	fff50537          	lui	a0,0xfff50
    2350:	3ec000ef          	jal	273c <neorv32_uart_available>
    2354:	d80504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2358:	000035b7          	lui	a1,0x3
    235c:	ebc58593          	addi	a1,a1,-324 # 2ebc <__fini_array_end+0x1e8>
    2360:	fff50537          	lui	a0,0xfff50
    2364:	4b4000ef          	jal	2818 <neorv32_uart_puts>
    2368:	d75ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    236c:	fff50537          	lui	a0,0xfff50
    2370:	3cc000ef          	jal	273c <neorv32_uart_available>
    2374:	d60504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2378:	000035b7          	lui	a1,0x3
    237c:	ea858593          	addi	a1,a1,-344 # 2ea8 <__fini_array_end+0x1d4>
    2380:	fff50537          	lui	a0,0xfff50
    2384:	494000ef          	jal	2818 <neorv32_uart_puts>
    2388:	d55ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    238c:	fff50537          	lui	a0,0xfff50
    2390:	3ac000ef          	jal	273c <neorv32_uart_available>
    2394:	d40504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2398:	000035b7          	lui	a1,0x3
    239c:	fd058593          	addi	a1,a1,-48 # 2fd0 <__fini_array_end+0x2fc>
    23a0:	fff50537          	lui	a0,0xfff50
    23a4:	474000ef          	jal	2818 <neorv32_uart_puts>
    23a8:	d35ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23ac:	fff50537          	lui	a0,0xfff50
    23b0:	38c000ef          	jal	273c <neorv32_uart_available>
    23b4:	d20504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23b8:	000035b7          	lui	a1,0x3
    23bc:	ef858593          	addi	a1,a1,-264 # 2ef8 <__fini_array_end+0x224>
    23c0:	fff50537          	lui	a0,0xfff50
    23c4:	454000ef          	jal	2818 <neorv32_uart_puts>
    23c8:	d15ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23cc:	fff50537          	lui	a0,0xfff50
    23d0:	36c000ef          	jal	273c <neorv32_uart_available>
    23d4:	d00504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23d8:	000035b7          	lui	a1,0x3
    23dc:	fc058593          	addi	a1,a1,-64 # 2fc0 <__fini_array_end+0x2ec>
    23e0:	fff50537          	lui	a0,0xfff50
    23e4:	434000ef          	jal	2818 <neorv32_uart_puts>
    23e8:	cf5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23ec:	fff50537          	lui	a0,0xfff50
    23f0:	34c000ef          	jal	273c <neorv32_uart_available>
    23f4:	ce0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23f8:	000035b7          	lui	a1,0x3
    23fc:	ee858593          	addi	a1,a1,-280 # 2ee8 <__fini_array_end+0x214>
    2400:	fff50537          	lui	a0,0xfff50
    2404:	414000ef          	jal	2818 <neorv32_uart_puts>
    2408:	cd5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    240c:	fff50537          	lui	a0,0xfff50
    2410:	32c000ef          	jal	273c <neorv32_uart_available>
    2414:	cc0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2418:	000035b7          	lui	a1,0x3
    241c:	ed458593          	addi	a1,a1,-300 # 2ed4 <__fini_array_end+0x200>
    2420:	fff50537          	lui	a0,0xfff50
    2424:	3f4000ef          	jal	2818 <neorv32_uart_puts>
    2428:	cb5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    242c:	fff50537          	lui	a0,0xfff50
    2430:	30c000ef          	jal	273c <neorv32_uart_available>
    2434:	ca0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2438:	000035b7          	lui	a1,0x3
    243c:	fac58593          	addi	a1,a1,-84 # 2fac <__fini_array_end+0x2d8>
    2440:	fff50537          	lui	a0,0xfff50
    2444:	3d4000ef          	jal	2818 <neorv32_uart_puts>
    2448:	c95ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    244c:	fff50537          	lui	a0,0xfff50
    2450:	2ec000ef          	jal	273c <neorv32_uart_available>
    2454:	c80504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2458:	000035b7          	lui	a1,0x3
    245c:	f9c58593          	addi	a1,a1,-100 # 2f9c <__fini_array_end+0x2c8>
    2460:	fff50537          	lui	a0,0xfff50
    2464:	3b4000ef          	jal	2818 <neorv32_uart_puts>
    2468:	c75ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    246c:	fff50537          	lui	a0,0xfff50
    2470:	2cc000ef          	jal	273c <neorv32_uart_available>
    2474:	c60504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2478:	000035b7          	lui	a1,0x3
    247c:	f8c58593          	addi	a1,a1,-116 # 2f8c <__fini_array_end+0x2b8>
    2480:	fff50537          	lui	a0,0xfff50
    2484:	394000ef          	jal	2818 <neorv32_uart_puts>
    2488:	c55ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    248c:	fff50537          	lui	a0,0xfff50
    2490:	2ac000ef          	jal	273c <neorv32_uart_available>
    2494:	c40504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2498:	000035b7          	lui	a1,0x3
    249c:	f7c58593          	addi	a1,a1,-132 # 2f7c <__fini_array_end+0x2a8>
    24a0:	fff50537          	lui	a0,0xfff50
    24a4:	374000ef          	jal	2818 <neorv32_uart_puts>
    24a8:	c35ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24ac:	fff50537          	lui	a0,0xfff50
    24b0:	28c000ef          	jal	273c <neorv32_uart_available>
    24b4:	c20504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24b8:	000035b7          	lui	a1,0x3
    24bc:	f6c58593          	addi	a1,a1,-148 # 2f6c <__fini_array_end+0x298>
    24c0:	fff50537          	lui	a0,0xfff50
    24c4:	354000ef          	jal	2818 <neorv32_uart_puts>
    24c8:	c15ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24cc:	fff50537          	lui	a0,0xfff50
    24d0:	26c000ef          	jal	273c <neorv32_uart_available>
    24d4:	c00504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24d8:	000035b7          	lui	a1,0x3
    24dc:	f5c58593          	addi	a1,a1,-164 # 2f5c <__fini_array_end+0x288>
    24e0:	fff50537          	lui	a0,0xfff50
    24e4:	334000ef          	jal	2818 <neorv32_uart_puts>
    24e8:	bf5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24ec:	fff50537          	lui	a0,0xfff50
    24f0:	24c000ef          	jal	273c <neorv32_uart_available>
    24f4:	be0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24f8:	000035b7          	lui	a1,0x3
    24fc:	f4c58593          	addi	a1,a1,-180 # 2f4c <__fini_array_end+0x278>
    2500:	fff50537          	lui	a0,0xfff50
    2504:	314000ef          	jal	2818 <neorv32_uart_puts>
    2508:	bd5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    250c:	fff50537          	lui	a0,0xfff50
    2510:	22c000ef          	jal	273c <neorv32_uart_available>
    2514:	bc0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2518:	000035b7          	lui	a1,0x3
    251c:	f3c58593          	addi	a1,a1,-196 # 2f3c <__fini_array_end+0x268>
    2520:	fff50537          	lui	a0,0xfff50
    2524:	2f4000ef          	jal	2818 <neorv32_uart_puts>
    2528:	bb5ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    252c:	fff50537          	lui	a0,0xfff50
    2530:	20c000ef          	jal	273c <neorv32_uart_available>
    2534:	ba0504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2538:	000035b7          	lui	a1,0x3
    253c:	f2858593          	addi	a1,a1,-216 # 2f28 <__fini_array_end+0x254>
    2540:	fff50537          	lui	a0,0xfff50
    2544:	2d4000ef          	jal	2818 <neorv32_uart_puts>
    2548:	b95ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    254c:	fff50537          	lui	a0,0xfff50
    2550:	1ec000ef          	jal	273c <neorv32_uart_available>
    2554:	b80504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2558:	000035b7          	lui	a1,0x3
    255c:	f1858593          	addi	a1,a1,-232 # 2f18 <__fini_array_end+0x244>
    2560:	fff50537          	lui	a0,0xfff50
    2564:	2b4000ef          	jal	2818 <neorv32_uart_puts>
    2568:	b75ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    256c:	fff50537          	lui	a0,0xfff50
    2570:	1cc000ef          	jal	273c <neorv32_uart_available>
    2574:	b60504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2578:	000035b7          	lui	a1,0x3
    257c:	f0858593          	addi	a1,a1,-248 # 2f08 <__fini_array_end+0x234>
    2580:	fff50537          	lui	a0,0xfff50
    2584:	294000ef          	jal	2818 <neorv32_uart_puts>
    2588:	b55ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    258c:	fff50537          	lui	a0,0xfff50
    2590:	1ac000ef          	jal	273c <neorv32_uart_available>
    2594:	b40504e3          	beqz	a0,20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2598:	000035b7          	lui	a1,0x3
    259c:	e9058593          	addi	a1,a1,-368 # 2e90 <__fini_array_end+0x1bc>
    25a0:	fff50537          	lui	a0,0xfff50
    25a4:	274000ef          	jal	2818 <neorv32_uart_puts>
    25a8:	b35ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    25ac:	03000593          	li	a1,48
    25b0:	fff50537          	lui	a0,0xfff50
    25b4:	250000ef          	jal	2804 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    25b8:	07800593          	li	a1,120
    25bc:	fff50537          	lui	a0,0xfff50
    25c0:	244000ef          	jal	2804 <neorv32_uart_putc>
    25c4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    25c8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    25cc:	009957b3          	srl	a5,s2,s1
    25d0:	00f7f793          	andi	a5,a5,15
    25d4:	00f107b3          	add	a5,sp,a5
    25d8:	00c7c583          	lbu	a1,12(a5)
    25dc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    25e0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    25e4:	220000ef          	jal	2804 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    25e8:	ff3492e3          	bne	s1,s3,25cc <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    25ec:	00100993          	li	s3,1
    25f0:	af9ff06f          	j	20e8 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    25f4:	000035b7          	lui	a1,0x3
    25f8:	ffc58593          	addi	a1,a1,-4 # 2ffc <__fini_array_end+0x328>
    25fc:	fff50537          	lui	a0,0xfff50
    2600:	218000ef          	jal	2818 <neorv32_uart_puts>
    2604:	b35ff06f          	j	2138 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2608:	03000593          	li	a1,48
    260c:	fff50537          	lui	a0,0xfff50
    2610:	03512223          	sw	s5,36(sp)
    2614:	1f0000ef          	jal	2804 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2618:	07800593          	li	a1,120
    261c:	fff50537          	lui	a0,0xfff50
    2620:	1e4000ef          	jal	2804 <neorv32_uart_putc>
    2624:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    2628:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    262c:	009a57b3          	srl	a5,s4,s1
    2630:	00f7f793          	andi	a5,a5,15
    2634:	00f107b3          	add	a5,sp,a5
    2638:	00c7c583          	lbu	a1,12(a5)
    263c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2640:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2644:	1c0000ef          	jal	2804 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2648:	ff5492e3          	bne	s1,s5,262c <__neorv32_rte_panic_halt+0x41c>
    264c:	02412a83          	lw	s5,36(sp)
    2650:	addff06f          	j	212c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    2654:	000035b7          	lui	a1,0x3
    2658:	ff458593          	addi	a1,a1,-12 # 2ff4 <__fini_array_end+0x320>
    265c:	fff50537          	lui	a0,0xfff50
    2660:	1b8000ef          	jal	2818 <neorv32_uart_puts>
    2664:	a91ff06f          	j	20f4 <__neorv32_rte_panic+0x1c8>
    2668:	000035b7          	lui	a1,0x3
    266c:	01c58593          	addi	a1,a1,28 # 301c <__fini_array_end+0x348>
    2670:	fff50537          	lui	a0,0xfff50
    2674:	1a4000ef          	jal	2818 <neorv32_uart_puts>
    2678:	b99ff06f          	j	2210 <__neorv32_rte_panic_halt>
    267c:	000035b7          	lui	a1,0x3
    2680:	00458593          	addi	a1,a1,4 # 3004 <__fini_array_end+0x330>
    2684:	fff50537          	lui	a0,0xfff50
    2688:	190000ef          	jal	2818 <neorv32_uart_puts>
    268c:	b69ff06f          	j	21f4 <__neorv32_rte_panic+0x2c8>
    2690:	000035b7          	lui	a1,0x3
    2694:	fe058593          	addi	a1,a1,-32 # 2fe0 <__fini_array_end+0x30c>
    2698:	fff50537          	lui	a0,0xfff50
    269c:	17c000ef          	jal	2818 <neorv32_uart_puts>
    26a0:	9c1ff06f          	j	2060 <__neorv32_rte_panic+0x134>
    26a4:	000035b7          	lui	a1,0x3
    26a8:	d8c58593          	addi	a1,a1,-628 # 2d8c <__fini_array_end+0xb8>
    26ac:	fff50537          	lui	a0,0xfff50
    26b0:	168000ef          	jal	2818 <neorv32_uart_puts>
    26b4:	ba9ff06f          	j	225c <__neorv32_rte_panic_halt+0x4c>
    26b8:	000035b7          	lui	a1,0x3
    26bc:	da858593          	addi	a1,a1,-600 # 2da8 <__fini_array_end+0xd4>
    26c0:	fff50537          	lui	a0,0xfff50
    26c4:	154000ef          	jal	2818 <neorv32_uart_puts>
    26c8:	a15ff06f          	j	20dc <__neorv32_rte_panic+0x1b0>

000026cc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    26cc:	000027b7          	lui	a5,0x2
    26d0:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x720>
    26d4:	30079073          	csrw	mstatus,a5
    26d8:	00000793          	li	a5,0
    26dc:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    26e0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    26e4:	04079063          	bnez	a5,2724 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    26e8:	000025b7          	lui	a1,0x2
    26ec:	80004637          	lui	a2,0x80004
    26f0:	f2c58593          	addi	a1,a1,-212 # 1f2c <__neorv32_rte_panic>
    26f4:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    26f8:	00000713          	li	a4,0
    26fc:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2700:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2704:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2708:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    270c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2710:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2714:	00f607b3          	add	a5,a2,a5
    2718:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    271c:	00170713          	addi	a4,a4,1
    2720:	fea710e3          	bne	a4,a0,2700 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    2724:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    2728:	000027b7          	lui	a5,0x2
    272c:	de078793          	addi	a5,a5,-544 # 1de0 <__neorv32_rte_core>
    2730:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2734:	30579073          	csrw	mtvec,a5
}
    2738:	00008067          	ret

0000273c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    273c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    2740:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    2744:	02e50463          	beq	a0,a4,276c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    2748:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    274c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    2750:	00e78463          	beq	a5,a4,2758 <neorv32_uart_available+0x1c>
  }
}
    2754:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    2758:	fffe07b7          	lui	a5,0xfffe0
    275c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2760:	020007b7          	lui	a5,0x2000
    2764:	00f57533          	and	a0,a0,a5
}
    2768:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    276c:	fffe07b7          	lui	a5,0xfffe0
    2770:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2774:	000207b7          	lui	a5,0x20
    2778:	00f57533          	and	a0,a0,a5
    277c:	00008067          	ret

00002780 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    2780:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    2784:	fffe07b7          	lui	a5,0xfffe0
    2788:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    278c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    2790:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    2794:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    2798:	3ff00593          	li	a1,1023
    279c:	00f5ea63          	bltu	a1,a5,27b0 <neorv32_uart_setup+0x30>
    27a0:	0300006f          	j	27d0 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    27a4:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    27a8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    27ac:	00f5fe63          	bgeu	a1,a5,27c8 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    27b0:	ffe68713          	addi	a4,a3,-2
    27b4:	ffd77713          	andi	a4,a4,-3
    27b8:	fe0706e3          	beqz	a4,27a4 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    27bc:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    27c0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    27c4:	fef5e6e3          	bltu	a1,a5,27b0 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    27c8:	00369693          	slli	a3,a3,0x3
    27cc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    27d0:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    27d4:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    27d8:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    27dc:	3ff7f793          	andi	a5,a5,1023
    27e0:	00d66633          	or	a2,a2,a3
    27e4:	00679793          	slli	a5,a5,0x6
    27e8:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    27ec:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    27f0:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    27f4:	00d50463          	beq	a0,a3,27fc <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    27f8:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    27fc:	00e52023          	sw	a4,0(a0)
}
    2800:	00008067          	ret

00002804 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2804:	00052783          	lw	a5,0(a0)
    2808:	00c79713          	slli	a4,a5,0xc
    280c:	fe075ce3          	bgez	a4,2804 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2810:	00b52223          	sw	a1,4(a0)
}
    2814:	00008067          	ret

00002818 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2818:	0005c683          	lbu	a3,0(a1)
    281c:	02068863          	beqz	a3,284c <neorv32_uart_puts+0x34>
    2820:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2824:	00d00813          	li	a6,13
    if (c == '\n') {
    2828:	00a00593          	li	a1,10
    282c:	02b68263          	beq	a3,a1,2850 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2830:	00052783          	lw	a5,0(a0)
    2834:	00c79713          	slli	a4,a5,0xc
    2838:	fe075ce3          	bgez	a4,2830 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    283c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    2840:	00064683          	lbu	a3,0(a2)
    2844:	00160613          	addi	a2,a2,1
    2848:	fe0692e3          	bnez	a3,282c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    284c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2850:	00052783          	lw	a5,0(a0)
    2854:	00c79713          	slli	a4,a5,0xc
    2858:	fe075ce3          	bgez	a4,2850 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    285c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2860:	fd1ff06f          	j	2830 <neorv32_uart_puts+0x18>

00002864 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2864:	fa010113          	addi	sp,sp,-96
    2868:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    286c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    2870:	00012e23          	sw	zero,28(sp)
    2874:	02012023          	sw	zero,32(sp)
    2878:	02012223          	sw	zero,36(sp)
    287c:	02012423          	sw	zero,40(sp)
    2880:	02012623          	sw	zero,44(sp)
    2884:	02012823          	sw	zero,48(sp)
    2888:	02012a23          	sw	zero,52(sp)
    288c:	02012c23          	sw	zero,56(sp)
    2890:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    2894:	0a070e63          	beqz	a4,2950 <neorv32_uart_vprintf+0xec>
    2898:	05212823          	sw	s2,80(sp)
    289c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    28a0:	00003937          	lui	s2,0x3
      switch (c) {
    28a4:	000039b7          	lui	s3,0x3
    28a8:	04812c23          	sw	s0,88(sp)
    28ac:	04912a23          	sw	s1,84(sp)
    28b0:	05412423          	sw	s4,72(sp)
    28b4:	00060813          	mv	a6,a2
    28b8:	05512223          	sw	s5,68(sp)
    28bc:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    28c0:	17990913          	addi	s2,s2,377 # 3179 <_ctype_+0x1>
      switch (c) {
    28c4:	12098993          	addi	s3,s3,288 # 3120 <__fini_array_end+0x44c>
  while ((c = *format++)) {
    28c8:	00158613          	addi	a2,a1,1
    if (c == '%') {
    28cc:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    28d0:	00a00a13          	li	s4,10
    if (c == '%') {
    28d4:	0c971063          	bne	a4,s1,2994 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    28d8:	0015c783          	lbu	a5,1(a1)
    28dc:	00100693          	li	a3,1
    28e0:	00258a93          	addi	s5,a1,2
    28e4:	01278733          	add	a4,a5,s2
    28e8:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    28ec:	00377713          	andi	a4,a4,3
    28f0:	0cd70063          	beq	a4,a3,29b0 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    28f4:	02978063          	beq	a5,s1,2914 <neorv32_uart_vprintf+0xb0>
    28f8:	f9d78713          	addi	a4,a5,-99
    28fc:	01500693          	li	a3,21
    2900:	04e6ee63          	bltu	a3,a4,295c <neorv32_uart_vprintf+0xf8>
    2904:	00271713          	slli	a4,a4,0x2
    2908:	01370733          	add	a4,a4,s3
    290c:	00072703          	lw	a4,0(a4)
    2910:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2914:	00042783          	lw	a5,0(s0)
    2918:	00c79713          	slli	a4,a5,0xc
    291c:	fe075ce3          	bgez	a4,2914 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2920:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    2924:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2928:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    292c:	0005c703          	lbu	a4,0(a1)
    2930:	00158613          	addi	a2,a1,1
    2934:	fa0710e3          	bnez	a4,28d4 <neorv32_uart_vprintf+0x70>
    2938:	05812403          	lw	s0,88(sp)
    293c:	05412483          	lw	s1,84(sp)
    2940:	05012903          	lw	s2,80(sp)
    2944:	04c12983          	lw	s3,76(sp)
    2948:	04812a03          	lw	s4,72(sp)
    294c:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2950:	05c12083          	lw	ra,92(sp)
    2954:	06010113          	addi	sp,sp,96
    2958:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    295c:	00042703          	lw	a4,0(s0)
    2960:	00c71693          	slli	a3,a4,0xc
    2964:	fe06dce3          	bgez	a3,295c <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2968:	02500713          	li	a4,37
    296c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2970:	00042703          	lw	a4,0(s0)
    2974:	00c71693          	slli	a3,a4,0xc
    2978:	fe06dce3          	bgez	a3,2970 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    297c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2980:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    2984:	0005c703          	lbu	a4,0(a1)
    2988:	00158613          	addi	a2,a1,1
    298c:	fa0706e3          	beqz	a4,2938 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    2990:	f49704e3          	beq	a4,s1,28d8 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    2994:	25470263          	beq	a4,s4,2bd8 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2998:	00042783          	lw	a5,0(s0)
    299c:	00c79693          	slli	a3,a5,0xc
    29a0:	fe06dce3          	bgez	a3,2998 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    29a4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    29a8:	00060593          	mv	a1,a2
    29ac:	fd9ff06f          	j	2984 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    29b0:	02078793          	addi	a5,a5,32
      switch (c) {
    29b4:	0ff7f793          	zext.b	a5,a5
    29b8:	f3dff06f          	j	28f4 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    29bc:	00082583          	lw	a1,0(a6)
    29c0:	00480893          	addi	a7,a6,4
    29c4:	01000613          	li	a2,16
    29c8:	01c10513          	addi	a0,sp,28
    29cc:	01112623          	sw	a7,12(sp)
    29d0:	b64ff0ef          	jal	1d34 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    29d4:	01c10513          	addi	a0,sp,28
    29d8:	270000ef          	jal	2c48 <strlen>
          while (i--) { // add leading zeros
    29dc:	00800793          	li	a5,8
    29e0:	00c12883          	lw	a7,12(sp)
    29e4:	02f50663          	beq	a0,a5,2a10 <neorv32_uart_vprintf+0x1ac>
    29e8:	00700693          	li	a3,7
    29ec:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    29f0:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    29f4:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    29f8:	00042783          	lw	a5,0(s0)
    29fc:	00c79713          	slli	a4,a5,0xc
    2a00:	fe075ce3          	bgez	a4,29f8 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a04:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2a08:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2a0c:	fec696e3          	bne	a3,a2,29f8 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    2a10:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2a14:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2a18:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2a1c:	f60684e3          	beqz	a3,2984 <neorv32_uart_vprintf+0x120>
    2a20:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    2a24:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a28:	00d00513          	li	a0,13
    if (c == '\n') {
    2a2c:	02b68663          	beq	a3,a1,2a58 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a30:	00042783          	lw	a5,0(s0)
    2a34:	00c79713          	slli	a4,a5,0xc
    2a38:	fe075ce3          	bgez	a4,2a30 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    2a3c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a40:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2a44:	fff64683          	lbu	a3,-1(a2)
    2a48:	fe0692e3          	bnez	a3,2a2c <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2a4c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2a50:	000a8593          	mv	a1,s5
    2a54:	f31ff06f          	j	2984 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a58:	00042783          	lw	a5,0(s0)
    2a5c:	00c79713          	slli	a4,a5,0xc
    2a60:	fe075ce3          	bgez	a4,2a58 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a64:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a68:	fc9ff06f          	j	2a30 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    2a6c:	00082583          	lw	a1,0(a6)
    2a70:	00480893          	addi	a7,a6,4
          if (n < 0) {
    2a74:	1605ce63          	bltz	a1,2bf0 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2a78:	00a00613          	li	a2,10
    2a7c:	01c10513          	addi	a0,sp,28
    2a80:	01112623          	sw	a7,12(sp)
    2a84:	ab0ff0ef          	jal	1d34 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    2a88:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2a8c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2a90:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    2a94:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2a98:	ee0686e3          	beqz	a3,2984 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2a9c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2aa0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2aa4:	00d00513          	li	a0,13
    if (c == '\n') {
    2aa8:	02b68263          	beq	a3,a1,2acc <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2aac:	00042783          	lw	a5,0(s0)
    2ab0:	00c79713          	slli	a4,a5,0xc
    2ab4:	fe075ce3          	bgez	a4,2aac <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    2ab8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2abc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2ac0:	fff64683          	lbu	a3,-1(a2)
    2ac4:	f80684e3          	beqz	a3,2a4c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2ac8:	feb692e3          	bne	a3,a1,2aac <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2acc:	00042783          	lw	a5,0(s0)
    2ad0:	00c79713          	slli	a4,a5,0xc
    2ad4:	fe075ce3          	bgez	a4,2acc <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2ad8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2adc:	fd1ff06f          	j	2aac <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2ae0:	00082683          	lw	a3,0(a6)
    2ae4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ae8:	00042783          	lw	a5,0(s0)
    2aec:	00c79713          	slli	a4,a5,0xc
    2af0:	fe075ce3          	bgez	a4,2ae8 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2af4:	0ff6f793          	zext.b	a5,a3
    2af8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2afc:	000a8593          	mv	a1,s5
          break;
    2b00:	e85ff06f          	j	2984 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2b04:	00082583          	lw	a1,0(a6)
    2b08:	00480893          	addi	a7,a6,4
    2b0c:	00a00613          	li	a2,10
    2b10:	01c10513          	addi	a0,sp,28
    2b14:	01112623          	sw	a7,12(sp)
    2b18:	a1cff0ef          	jal	1d34 <neorv32_aux_itoa>
    2b1c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2b20:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2b24:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2b28:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2b2c:	e4068ce3          	beqz	a3,2984 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2b30:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2b34:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b38:	00d00513          	li	a0,13
    if (c == '\n') {
    2b3c:	02b68263          	beq	a3,a1,2b60 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b40:	00042783          	lw	a5,0(s0)
    2b44:	00c79713          	slli	a4,a5,0xc
    2b48:	fe075ce3          	bgez	a4,2b40 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    2b4c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b50:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2b54:	fff64683          	lbu	a3,-1(a2)
    2b58:	ee068ae3          	beqz	a3,2a4c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2b5c:	feb692e3          	bne	a3,a1,2b40 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b60:	00042783          	lw	a5,0(s0)
    2b64:	00c79713          	slli	a4,a5,0xc
    2b68:	fe075ce3          	bgez	a4,2b60 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b6c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b70:	fd1ff06f          	j	2b40 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2b74:	00082783          	lw	a5,0(a6)
    2b78:	00480513          	addi	a0,a6,4
    2b7c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2b80:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2b84:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2b88:	de068ee3          	beqz	a3,2984 <neorv32_uart_vprintf+0x120>
    2b8c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2b90:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b94:	00d00813          	li	a6,13
    if (c == '\n') {
    2b98:	02b68663          	beq	a3,a1,2bc4 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b9c:	00042783          	lw	a5,0(s0)
    2ba0:	00c79713          	slli	a4,a5,0xc
    2ba4:	fe075ce3          	bgez	a4,2b9c <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2ba8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2bac:	00064683          	lbu	a3,0(a2)
    2bb0:	00160613          	addi	a2,a2,1
    2bb4:	fe0692e3          	bnez	a3,2b98 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2bb8:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2bbc:	000a8593          	mv	a1,s5
    2bc0:	dc5ff06f          	j	2984 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bc4:	00042783          	lw	a5,0(s0)
    2bc8:	00c79713          	slli	a4,a5,0xc
    2bcc:	fe075ce3          	bgez	a4,2bc4 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2bd0:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bd4:	fc9ff06f          	j	2b9c <neorv32_uart_vprintf+0x338>
    2bd8:	00042783          	lw	a5,0(s0)
    2bdc:	00c79693          	slli	a3,a5,0xc
    2be0:	fe06dce3          	bgez	a3,2bd8 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2be4:	00d00793          	li	a5,13
    2be8:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bec:	dadff06f          	j	2998 <neorv32_uart_vprintf+0x134>
            n = -n;
    2bf0:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bf4:	00042783          	lw	a5,0(s0)
    2bf8:	00c79713          	slli	a4,a5,0xc
    2bfc:	fe075ce3          	bgez	a4,2bf4 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c00:	02d00793          	li	a5,45
    2c04:	00f42223          	sw	a5,4(s0)
    2c08:	e71ff06f          	j	2a78 <neorv32_uart_vprintf+0x214>

00002c0c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2c0c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2c10:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2c14:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2c18:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2c1c:	00112e23          	sw	ra,28(sp)
    2c20:	02d12623          	sw	a3,44(sp)
    2c24:	02e12823          	sw	a4,48(sp)
    2c28:	02f12a23          	sw	a5,52(sp)
    2c2c:	03012c23          	sw	a6,56(sp)
    2c30:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2c34:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2c38:	c2dff0ef          	jal	2864 <neorv32_uart_vprintf>
  va_end(args);
}
    2c3c:	01c12083          	lw	ra,28(sp)
    2c40:	04010113          	addi	sp,sp,64
    2c44:	00008067          	ret

00002c48 <strlen>:
    2c48:	00357793          	andi	a5,a0,3
    2c4c:	00050713          	mv	a4,a0
    2c50:	04079c63          	bnez	a5,2ca8 <strlen+0x60>
    2c54:	7f7f86b7          	lui	a3,0x7f7f8
    2c58:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2c5c:	fff00593          	li	a1,-1
    2c60:	00072603          	lw	a2,0(a4)
    2c64:	00470713          	addi	a4,a4,4
    2c68:	00d677b3          	and	a5,a2,a3
    2c6c:	00d787b3          	add	a5,a5,a3
    2c70:	00c7e7b3          	or	a5,a5,a2
    2c74:	00d7e7b3          	or	a5,a5,a3
    2c78:	feb784e3          	beq	a5,a1,2c60 <strlen+0x18>
    2c7c:	ffc74683          	lbu	a3,-4(a4)
    2c80:	40a707b3          	sub	a5,a4,a0
    2c84:	04068463          	beqz	a3,2ccc <strlen+0x84>
    2c88:	ffd74683          	lbu	a3,-3(a4)
    2c8c:	02068c63          	beqz	a3,2cc4 <strlen+0x7c>
    2c90:	ffe74503          	lbu	a0,-2(a4)
    2c94:	00a03533          	snez	a0,a0
    2c98:	00f50533          	add	a0,a0,a5
    2c9c:	ffe50513          	addi	a0,a0,-2
    2ca0:	00008067          	ret
    2ca4:	fa0688e3          	beqz	a3,2c54 <strlen+0xc>
    2ca8:	00074783          	lbu	a5,0(a4)
    2cac:	00170713          	addi	a4,a4,1
    2cb0:	00377693          	andi	a3,a4,3
    2cb4:	fe0798e3          	bnez	a5,2ca4 <strlen+0x5c>
    2cb8:	40a70733          	sub	a4,a4,a0
    2cbc:	fff70513          	addi	a0,a4,-1
    2cc0:	00008067          	ret
    2cc4:	ffd78513          	addi	a0,a5,-3
    2cc8:	00008067          	ret
    2ccc:	ffc78513          	addi	a0,a5,-4
    2cd0:	00008067          	ret
