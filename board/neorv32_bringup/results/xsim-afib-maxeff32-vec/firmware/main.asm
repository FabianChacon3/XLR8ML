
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <main+0x680>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	36838393          	addi	t2,t2,872 # 339c <__crt0_copy_data_src_begin>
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
     124:	cd440413          	addi	s0,s0,-812 # 2df4 <__fini_array_end>
  la    x9, __init_array_end
     128:	00003497          	auipc	s1,0x3
     12c:	ccc48493          	addi	s1,s1,-820 # 2df4 <__fini_array_end>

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
     148:	03c60613          	addi	a2,a2,60 # 1180 <main>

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
     184:	c7440413          	addi	s0,s0,-908 # 2df4 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00003497          	auipc	s1,0x3
     18c:	c6c48493          	addi	s1,s1,-916 # 2df4 <__fini_array_end>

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
     e8c:	213aea63          	bltu	s5,s3,10a0 <run_conv_layer.constprop.0+0x3c0>
     e90:	03912223          	sw	s9,36(sp)
     e94:	00599c93          	slli	s9,s3,0x5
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
     ecc:	02000d93          	li	s11,32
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
     ef8:	22e51a63          	bne	a0,a4,112c <run_conv_layer.constprop.0+0x44c>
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
     f18:	22070663          	beqz	a4,1144 <run_conv_layer.constprop.0+0x464>
            status = regs[REG_STATUS];
     f1c:	00442783          	lw	a5,4(s0)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f20:	fff70713          	addi	a4,a4,-1
     f24:	0017f793          	andi	a5,a5,1
     f28:	fe0788e3          	beqz	a5,f18 <run_conv_layer.constprop.0+0x238>
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     f2c:	413a8633          	sub	a2,s5,s3
     f30:	1acdfa63          	bgeu	s11,a2,10e4 <run_conv_layer.constprop.0+0x404>
     f34:	02000613          	li	a2,32
     f38:	01000793          	li	a5,16
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f3c:	30042503          	lw	a0,768(s0)
     f40:	00199713          	slli	a4,s3,0x1
     f44:	00eb8733          	add	a4,s7,a4
     f48:	00a72023          	sw	a0,0(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     f4c:	00100513          	li	a0,1
     f50:	1ca78863          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f54:	f0000537          	lui	a0,0xf0000
     f58:	30452803          	lw	a6,772(a0) # f0000304 <__crt0_stack_top+0x6fff0304>
        for (uint32_t w = 0; w < full_words; ++w)
     f5c:	00200513          	li	a0,2
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f60:	01072223          	sw	a6,4(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     f64:	1aa78e63          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f68:	f0000537          	lui	a0,0xf0000
     f6c:	30852803          	lw	a6,776(a0) # f0000308 <__crt0_stack_top+0x6fff0308>
        for (uint32_t w = 0; w < full_words; ++w)
     f70:	00300513          	li	a0,3
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f74:	01072423          	sw	a6,8(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     f78:	1aa78463          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f7c:	f0000537          	lui	a0,0xf0000
     f80:	30c52803          	lw	a6,780(a0) # f000030c <__crt0_stack_top+0x6fff030c>
        for (uint32_t w = 0; w < full_words; ++w)
     f84:	00400513          	li	a0,4
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f88:	01072623          	sw	a6,12(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     f8c:	18a78a63          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f90:	f0000537          	lui	a0,0xf0000
     f94:	31052803          	lw	a6,784(a0) # f0000310 <__crt0_stack_top+0x6fff0310>
        for (uint32_t w = 0; w < full_words; ++w)
     f98:	00500513          	li	a0,5
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     f9c:	01072823          	sw	a6,16(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     fa0:	18a78063          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fa4:	f0000537          	lui	a0,0xf0000
     fa8:	31452803          	lw	a6,788(a0) # f0000314 <__crt0_stack_top+0x6fff0314>
        for (uint32_t w = 0; w < full_words; ++w)
     fac:	00600513          	li	a0,6
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fb0:	01072a23          	sw	a6,20(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     fb4:	16a78663          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fb8:	f0000537          	lui	a0,0xf0000
     fbc:	31852803          	lw	a6,792(a0) # f0000318 <__crt0_stack_top+0x6fff0318>
        for (uint32_t w = 0; w < full_words; ++w)
     fc0:	00700513          	li	a0,7
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fc4:	01072c23          	sw	a6,24(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     fc8:	14a78c63          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fcc:	f0000537          	lui	a0,0xf0000
     fd0:	31c52803          	lw	a6,796(a0) # f000031c <__crt0_stack_top+0x6fff031c>
        for (uint32_t w = 0; w < full_words; ++w)
     fd4:	00800513          	li	a0,8
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fd8:	01072e23          	sw	a6,28(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     fdc:	14a78263          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fe0:	f0000537          	lui	a0,0xf0000
     fe4:	32052803          	lw	a6,800(a0) # f0000320 <__crt0_stack_top+0x6fff0320>
        for (uint32_t w = 0; w < full_words; ++w)
     fe8:	00900513          	li	a0,9
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     fec:	03072023          	sw	a6,32(a4)
        for (uint32_t w = 0; w < full_words; ++w)
     ff0:	12a78863          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
     ff4:	f0000537          	lui	a0,0xf0000
     ff8:	32452803          	lw	a6,804(a0) # f0000324 <__crt0_stack_top+0x6fff0324>
        for (uint32_t w = 0; w < full_words; ++w)
     ffc:	00a00513          	li	a0,10
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1000:	03072223          	sw	a6,36(a4)
        for (uint32_t w = 0; w < full_words; ++w)
    1004:	10a78e63          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1008:	f0000537          	lui	a0,0xf0000
    100c:	32852803          	lw	a6,808(a0) # f0000328 <__crt0_stack_top+0x6fff0328>
        for (uint32_t w = 0; w < full_words; ++w)
    1010:	00b00513          	li	a0,11
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1014:	03072423          	sw	a6,40(a4)
        for (uint32_t w = 0; w < full_words; ++w)
    1018:	10a78463          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    101c:	f0000537          	lui	a0,0xf0000
    1020:	32c52803          	lw	a6,812(a0) # f000032c <__crt0_stack_top+0x6fff032c>
        for (uint32_t w = 0; w < full_words; ++w)
    1024:	00c00513          	li	a0,12
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1028:	03072623          	sw	a6,44(a4)
        for (uint32_t w = 0; w < full_words; ++w)
    102c:	0ea78a63          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1030:	f0000537          	lui	a0,0xf0000
    1034:	33052803          	lw	a6,816(a0) # f0000330 <__crt0_stack_top+0x6fff0330>
        for (uint32_t w = 0; w < full_words; ++w)
    1038:	00d00513          	li	a0,13
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    103c:	03072823          	sw	a6,48(a4)
        for (uint32_t w = 0; w < full_words; ++w)
    1040:	0ea78063          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1044:	f0000537          	lui	a0,0xf0000
    1048:	33452803          	lw	a6,820(a0) # f0000334 <__crt0_stack_top+0x6fff0334>
        for (uint32_t w = 0; w < full_words; ++w)
    104c:	00e00513          	li	a0,14
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1050:	03072a23          	sw	a6,52(a4)
        for (uint32_t w = 0; w < full_words; ++w)
    1054:	0ca78663          	beq	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1058:	f0000537          	lui	a0,0xf0000
    105c:	33852803          	lw	a6,824(a0) # f0000338 <__crt0_stack_top+0x6fff0338>
        for (uint32_t w = 0; w < full_words; ++w)
    1060:	01000513          	li	a0,16
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1064:	03072c23          	sw	a6,56(a4)
        for (uint32_t w = 0; w < full_words; ++w)
    1068:	0aa79c63          	bne	a5,a0,1120 <run_conv_layer.constprop.0+0x440>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    106c:	f00007b7          	lui	a5,0xf0000
    1070:	33c78793          	addi	a5,a5,828 # f000033c <__crt0_stack_top+0x6fff033c>
    1074:	0007a783          	lw	a5,0(a5)
    1078:	02f72e23          	sw	a5,60(a4)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    107c:	02098993          	addi	s3,s3,32
    1080:	019a0a33          	add	s4,s4,s9
    1084:	e559e6e3          	bltu	s3,s5,ed0 <run_conv_layer.constprop.0+0x1f0>
    1088:	04412483          	lw	s1,68(sp)
    108c:	04012903          	lw	s2,64(sp)
    1090:	03812a03          	lw	s4,56(sp)
    1094:	02412c83          	lw	s9,36(sp)
    1098:	02012d03          	lw	s10,32(sp)
    109c:	01c12d83          	lw	s11,28(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    10a0:	b0002773          	csrr	a4,mcycle
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    *conv_cyc += cycle() - t0;
    10a4:	00812783          	lw	a5,8(sp)
    10a8:	00c12683          	lw	a3,12(sp)
    return 0;
}
    10ac:	04c12083          	lw	ra,76(sp)
    *conv_cyc += cycle() - t0;
    10b0:	0007a783          	lw	a5,0(a5)
}
    10b4:	04812403          	lw	s0,72(sp)
    10b8:	03c12983          	lw	s3,60(sp)
    *conv_cyc += cycle() - t0;
    10bc:	40d787b3          	sub	a5,a5,a3
    10c0:	00e787b3          	add	a5,a5,a4
    10c4:	00812703          	lw	a4,8(sp)
}
    10c8:	03412a83          	lw	s5,52(sp)
    10cc:	03012b03          	lw	s6,48(sp)
    *conv_cyc += cycle() - t0;
    10d0:	00f72023          	sw	a5,0(a4)
}
    10d4:	02c12b83          	lw	s7,44(sp)
    return 0;
    10d8:	00000513          	li	a0,0
}
    10dc:	05010113          	addi	sp,sp,80
    10e0:	00008067          	ret
        const uint32_t full_words = valid >> 1;
    10e4:	00165793          	srli	a5,a2,0x1
        for (uint32_t w = 0; w < full_words; ++w)
    10e8:	e4079ae3          	bnez	a5,f3c <run_conv_layer.constprop.0+0x25c>
            const uint32_t last = regs[REG_RES + full_words];
    10ec:	0c078793          	addi	a5,a5,192
    10f0:	00279793          	slli	a5,a5,0x2
    10f4:	00f407b3          	add	a5,s0,a5
    10f8:	0007a703          	lw	a4,0(a5)
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    10fc:	01360633          	add	a2,a2,s3
    1100:	00161793          	slli	a5,a2,0x1
    1104:	00fb87b3          	add	a5,s7,a5
            out->bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    1108:	00161613          	slli	a2,a2,0x1
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    110c:	fee78f23          	sb	a4,-2(a5)
            out->bytes[(out_pos + valid - 1U) * 2U + 1U] = (int8_t)(last >> 8);
    1110:	00cb8633          	add	a2,s7,a2
    1114:	00875713          	srli	a4,a4,0x8
    1118:	fee60fa3          	sb	a4,-1(a2)
    111c:	f61ff06f          	j	107c <run_conv_layer.constprop.0+0x39c>
        if (valid & 1U) {
    1120:	00167713          	andi	a4,a2,1
    1124:	fc0714e3          	bnez	a4,10ec <run_conv_layer.constprop.0+0x40c>
    1128:	f55ff06f          	j	107c <run_conv_layer.constprop.0+0x39c>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
    112c:	00412783          	lw	a5,4(sp)
    1130:	f0001537          	lui	a0,0xf0001
    1134:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
    1138:	00b785b3          	add	a1,a5,a1
    113c:	884ff0ef          	jal	1c0 <copy_words>
    1140:	dbdff06f          	j	efc <run_conv_layer.constprop.0+0x21c>
}
    1144:	04c12083          	lw	ra,76(sp)
    1148:	04812403          	lw	s0,72(sp)
    114c:	04412483          	lw	s1,68(sp)
    1150:	04012903          	lw	s2,64(sp)
    1154:	03812a03          	lw	s4,56(sp)
    1158:	02412c83          	lw	s9,36(sp)
    115c:	02012d03          	lw	s10,32(sp)
    1160:	01c12d83          	lw	s11,28(sp)
    1164:	03c12983          	lw	s3,60(sp)
    1168:	03412a83          	lw	s5,52(sp)
    116c:	03012b03          	lw	s6,48(sp)
    1170:	02c12b83          	lw	s7,44(sp)
        return 1;
    1174:	00100513          	li	a0,1
}
    1178:	05010113          	addi	sp,sp,80
    117c:	00008067          	ret

00001180 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
    1180:	f7010113          	addi	sp,sp,-144
    1184:	08112623          	sw	ra,140(sp)
    1188:	08812423          	sw	s0,136(sp)
    118c:	08912223          	sw	s1,132(sp)
    1190:	09212023          	sw	s2,128(sp)
    1194:	07312e23          	sw	s3,124(sp)
    1198:	07412c23          	sw	s4,120(sp)
    119c:	07512a23          	sw	s5,116(sp)
    11a0:	07612823          	sw	s6,112(sp)
    11a4:	07712623          	sw	s7,108(sp)
    11a8:	07812423          	sw	s8,104(sp)
    11ac:	07912223          	sw	s9,100(sp)
    11b0:	07a12023          	sw	s10,96(sp)
    11b4:	05b12e23          	sw	s11,92(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
    11b8:	634010ef          	jal	27ec <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    11bc:	000055b7          	lui	a1,0x5
    11c0:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x1764>
    11c4:	00000613          	li	a2,0
    11c8:	fff50537          	lui	a0,0xfff50
    11cc:	6d4010ef          	jal	28a0 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    11d0:	00100793          	li	a5,1
    11d4:	3207b073          	csrc	mcountinhibit,a5
        dst[i] = lcg_i8(state);
    11d8:	80003cb7          	lui	s9,0x80003
    11dc:	c34c8913          	addi	s2,s9,-972 # 80002c34 <buf0>
    11e0:	04b00793          	li	a5,75
    11e4:	c2fc8a23          	sb	a5,-972(s9)
    for (uint32_t i = 0; i < count; ++i)
    11e8:	00290513          	addi	a0,s2,2
        dst[i] = lcg_i8(state);
    11ec:	cba347b7          	lui	a5,0xcba34
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11f0:	001965b7          	lui	a1,0x196
    11f4:	3c6ef637          	lui	a2,0x3c6ef
    11f8:	7ff50513          	addi	a0,a0,2047 # fff507ff <__crt0_stack_top+0x7ff407ff>
    11fc:	00090b93          	mv	s7,s2
    1200:	00190713          	addi	a4,s2,1
        dst[i] = lcg_i8(state);
    1204:	36c78793          	addi	a5,a5,876 # cba3436c <__crt0_stack_top+0x4ba2436c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1208:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    120c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1210:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    1214:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1218:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    121c:	0187d693          	srli	a3,a5,0x18
    1220:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1224:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1228:	fee514e3          	bne	a0,a4,1210 <main+0x90>
    uint32_t rng = UINT32_C(0x20261201);
    fill_i8(buf0.bytes, 2049U, &rng);

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, sw_red1 = 0, hw_red1 = 0, stage_xor = 0;
    122c:	04f12423          	sw	a5,72(sp)
    1230:	04012623          	sw	zero,76(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1234:	b00027f3          	csrr	a5,mcycle
    1238:	800005b7          	lui	a1,0x80000
    123c:	00f12e23          	sw	a5,28(sp)
    for (uint32_t i = 0; i < count; ++i)
    1240:	04812783          	lw	a5,72(sp)
    1244:	02458693          	addi	a3,a1,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1248:	00196637          	lui	a2,0x196
    124c:	3c6ef537          	lui	a0,0x3c6ef
    1250:	02068893          	addi	a7,a3,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1254:	00068713          	mv	a4,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1258:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    125c:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1260:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1264:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1268:	00a787b3          	add	a5,a5,a0
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    126c:	0187d693          	srli	a3,a5,0x18
    1270:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1274:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1278:	fee894e3          	bne	a7,a4,1260 <main+0xe0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    127c:	02c787b3          	mul	a5,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1280:	81818c13          	addi	s8,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1284:	400006b7          	lui	a3,0x40000
    1288:	80000b37          	lui	s6,0x80000
    128c:	00cb0b13          	addi	s6,s6,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1290:	80000ab7          	lui	s5,0x80000
    1294:	000a8a93          	mv	s5,s5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1298:	00a787b3          	add	a5,a5,a0
    129c:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    12a0:	0147d793          	srli	a5,a5,0x14
    12a4:	80078793          	addi	a5,a5,-2048
    12a8:	00fc2023          	sw	a5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12ac:	00a70733          	add	a4,a4,a0
    12b0:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    12b4:	00271713          	slli	a4,a4,0x2
    12b8:	00275713          	srli	a4,a4,0x2
    12bc:	00d76733          	or	a4,a4,a3
    12c0:	00eb2023          	sw	a4,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12c4:	00a787b3          	add	a5,a5,a0
    12c8:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    12cc:	0187d793          	srli	a5,a5,0x18
    12d0:	0077f793          	andi	a5,a5,7
    12d4:	00578793          	addi	a5,a5,5
    12d8:	00faa023          	sw	a5,0(s5) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12dc:	00a707b3          	add	a5,a4,a0
    12e0:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    12e4:	0147d793          	srli	a5,a5,0x14
    12e8:	80078793          	addi	a5,a5,-2048
    12ec:	00fc2223          	sw	a5,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12f0:	00a70733          	add	a4,a4,a0
    12f4:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    12f8:	00271713          	slli	a4,a4,0x2
    12fc:	00275713          	srli	a4,a4,0x2
    1300:	00d76733          	or	a4,a4,a3
    1304:	00eb2223          	sw	a4,4(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1308:	00a787b3          	add	a5,a5,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    130c:	0187d713          	srli	a4,a5,0x18
    1310:	04f12423          	sw	a5,72(sp)
    1314:	00777793          	andi	a5,a4,7
    1318:	00578793          	addi	a5,a5,5
    131c:	00faa223          	sw	a5,4(s5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1320:	b0002df3          	csrr	s11,mcycle
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
    1324:	008027b7          	lui	a5,0x802
    1328:	f00004b7          	lui	s1,0xf0000
    132c:	f0878793          	addi	a5,a5,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
    1330:	00f4a623          	sw	a5,12(s1) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1334:	000c2703          	lw	a4,0(s8)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1338:	007f07b7          	lui	a5,0x7f0
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    133c:	02458593          	addi	a1,a1,36
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1340:	40e4a023          	sw	a4,1024(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1344:	000b2703          	lw	a4,0(s6)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1348:	f0001537          	lui	a0,0xf0001
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    134c:	800029b7          	lui	s3,0x80002
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1350:	44e4a023          	sw	a4,1088(s1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1354:	000aa703          	lw	a4,0(s5)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1358:	004c2603          	lw	a2,4(s8)
        if (need_end > len_in) need_end = len_in;
    135c:	00001d37          	lui	s10,0x1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1360:	40e00733          	neg	a4,a4
    1364:	48e4a023          	sw	a4,1152(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1368:	004b2683          	lw	a3,4(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    136c:	004aa703          	lw	a4,4(s5)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
    1370:	40c4a223          	sw	a2,1028(s1)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
    1374:	44d4a223          	sw	a3,1092(s1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1378:	40e00733          	neg	a4,a4
    137c:	48e4a223          	sw	a4,1156(s1)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
    1380:	4cf4a023          	sw	a5,1216(s1)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
    1384:	00800613          	li	a2,8
    1388:	e39fe0ef          	jal	1c0 <copy_words>
        if (need_end > len_in) need_end = len_in;
    138c:	801d0d13          	addi	s10,s10,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1390:	30048713          	addi	a4,s1,768
    1394:	c3098993          	addi	s3,s3,-976 # 80001c30 <buf1>
    uint32_t pushed_steps = 0;
    1398:	00000593          	li	a1,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    139c:	00000a13          	li	s4,0
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
    13a0:	000016b7          	lui	a3,0x1
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
    13a4:	028a0793          	addi	a5,s4,40
        if (need_end > len_in) need_end = len_in;
    13a8:	00fd7663          	bgeu	s10,a5,13b4 <main+0x234>
    13ac:	000017b7          	lui	a5,0x1
    13b0:	80178793          	addi	a5,a5,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
        if (pushed_steps < need_end) {
    13b4:	00f5fe63          	bgeu	a1,a5,13d0 <main+0x250>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
    13b8:	00378413          	addi	s0,a5,3
    13bc:	00245513          	srli	a0,s0,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
    13c0:	0025d793          	srli	a5,a1,0x2
            const uint32_t nw = need_words - start_word;
    13c4:	40f50633          	sub	a2,a0,a5
            if (nw > 0)
    13c8:	14f51663          	bne	a0,a5,1514 <main+0x394>
            pushed_steps = (need_words << 2) / c_in;
    13cc:	ffc47593          	andi	a1,s0,-4
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8);
    13d0:	008a1793          	slli	a5,s4,0x8
    13d4:	0077e793          	ori	a5,a5,7
    13d8:	00f4a023          	sw	a5,0(s1)
    13dc:	80068793          	addi	a5,a3,-2048 # 800 <conv1d_sw.constprop.0+0x50c>
    13e0:	0080006f          	j	13e8 <main+0x268>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    13e4:	6a078063          	beqz	a5,1a84 <main+0x904>
            status = regs[REG_STATUS];
    13e8:	0044a403          	lw	s0,4(s1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
    13ec:	fff78793          	addi	a5,a5,-1
    13f0:	00147413          	andi	s0,s0,1
    13f4:	fe0408e3          	beqz	s0,13e4 <main+0x264>
        for (uint32_t w = 0; w < full_words; ++w)
    13f8:	800a0793          	addi	a5,s4,-2048
    13fc:	12078c63          	beqz	a5,1534 <main+0x3b4>
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    1400:	00072803          	lw	a6,0(a4)
    1404:	001a5793          	srli	a5,s4,0x1
    1408:	00279513          	slli	a0,a5,0x2
    140c:	00a98533          	add	a0,s3,a0
    1410:	01052023          	sw	a6,0(a0) # f0001000 <__crt0_stack_top+0x6fff1000>
    1414:	f0000637          	lui	a2,0xf0000
    1418:	30462803          	lw	a6,772(a2) # f0000304 <__crt0_stack_top+0x6fff0304>
    141c:	00279613          	slli	a2,a5,0x2
    1420:	00c98633          	add	a2,s3,a2
    1424:	01062223          	sw	a6,4(a2)
    1428:	f0000537          	lui	a0,0xf0000
    142c:	30852803          	lw	a6,776(a0) # f0000308 <__crt0_stack_top+0x6fff0308>
    1430:	00279613          	slli	a2,a5,0x2
    1434:	00c98633          	add	a2,s3,a2
    1438:	01062423          	sw	a6,8(a2)
    143c:	30c52803          	lw	a6,780(a0)
    1440:	00279613          	slli	a2,a5,0x2
    1444:	00c98633          	add	a2,s3,a2
    1448:	01062623          	sw	a6,12(a2)
    144c:	31052803          	lw	a6,784(a0)
    1450:	00279613          	slli	a2,a5,0x2
    1454:	00c98633          	add	a2,s3,a2
    1458:	01062823          	sw	a6,16(a2)
    145c:	31452803          	lw	a6,788(a0)
    1460:	00279613          	slli	a2,a5,0x2
    1464:	00c98633          	add	a2,s3,a2
    1468:	01062a23          	sw	a6,20(a2)
    146c:	31852803          	lw	a6,792(a0)
    1470:	00279613          	slli	a2,a5,0x2
    1474:	00c98633          	add	a2,s3,a2
    1478:	01062c23          	sw	a6,24(a2)
    147c:	31c52803          	lw	a6,796(a0)
    1480:	00279613          	slli	a2,a5,0x2
    1484:	00c98633          	add	a2,s3,a2
    1488:	01062e23          	sw	a6,28(a2)
    148c:	32052803          	lw	a6,800(a0)
    1490:	00279613          	slli	a2,a5,0x2
    1494:	00c98633          	add	a2,s3,a2
    1498:	03062023          	sw	a6,32(a2)
    149c:	32452803          	lw	a6,804(a0)
    14a0:	00279613          	slli	a2,a5,0x2
    14a4:	00c98633          	add	a2,s3,a2
    14a8:	03062223          	sw	a6,36(a2)
    14ac:	32852803          	lw	a6,808(a0)
    14b0:	00279613          	slli	a2,a5,0x2
    14b4:	00c98633          	add	a2,s3,a2
    14b8:	03062423          	sw	a6,40(a2)
    14bc:	32c52803          	lw	a6,812(a0)
    14c0:	00279613          	slli	a2,a5,0x2
    14c4:	00c98633          	add	a2,s3,a2
    14c8:	03062623          	sw	a6,44(a2)
    14cc:	33052803          	lw	a6,816(a0)
    14d0:	00279613          	slli	a2,a5,0x2
    14d4:	00c98633          	add	a2,s3,a2
    14d8:	03062823          	sw	a6,48(a2)
    14dc:	33452803          	lw	a6,820(a0)
    14e0:	00279613          	slli	a2,a5,0x2
    14e4:	00c98633          	add	a2,s3,a2
    14e8:	03062a23          	sw	a6,52(a2)
    14ec:	33852803          	lw	a6,824(a0)
    14f0:	00279613          	slli	a2,a5,0x2
    14f4:	00c98633          	add	a2,s3,a2
    14f8:	03062c23          	sw	a6,56(a2)
    14fc:	33c52603          	lw	a2,828(a0)
    1500:	00279793          	slli	a5,a5,0x2
    1504:	00f987b3          	add	a5,s3,a5
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1508:	020a0a13          	addi	s4,s4,32
            out->words[(out_pos >> 1) + w] = regs[REG_RES + w];
    150c:	02c7ae23          	sw	a2,60(a5)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
    1510:	e95ff06f          	j	13a4 <main+0x224>
                copy_words(regs + REG_PUSH, in->words + start_word, nw);
    1514:	f0001537          	lui	a0,0xf0001
    1518:	00b905b3          	add	a1,s2,a1
    151c:	80050513          	addi	a0,a0,-2048 # f0000800 <__crt0_stack_top+0x6fff0800>
    1520:	ca1fe0ef          	jal	1c0 <copy_words>
    1524:	f0000737          	lui	a4,0xf0000
    1528:	30070713          	addi	a4,a4,768 # f0000300 <__crt0_stack_top+0x6fff0300>
    152c:	000016b7          	lui	a3,0x1
    1530:	e9dff06f          	j	13cc <main+0x24c>
            const uint32_t last = regs[REG_RES + full_words];
    1534:	f00007b7          	lui	a5,0xf0000
    1538:	30078793          	addi	a5,a5,768 # f0000300 <__crt0_stack_top+0x6fff0300>
    153c:	0007a783          	lw	a5,0(a5)
            out->bytes[(out_pos + valid - 1U) * 2U] = (int8_t)last;
    1540:	800024b7          	lui	s1,0x80002
    1544:	c3048493          	addi	s1,s1,-976 # 80001c30 <buf1>
    1548:	00001eb7          	lui	t4,0x1
    154c:	01d48d33          	add	s10,s1,t4
    1550:	00fd1023          	sh	a5,0(s10)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1554:	b0002a73          	csrr	s4,mcycle
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
    1558:	04c12783          	lw	a5,76(sp)
    *conv_cyc += cycle() - t0;
    155c:	41ba0a33          	sub	s4,s4,s11
    conv_cyc += hw_red1;
    1560:	014787b3          	add	a5,a5,s4
    1564:	04f12623          	sw	a5,76(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1568:	b00027f3          	csrr	a5,mcycle
    156c:	00f12823          	sw	a5,16(sp)
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
    1570:	d85fe0ef          	jal	2f4 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1574:	b00023f3          	csrr	t2,mcycle
    for (uint32_t i = 0; i < count; ++i)
    1578:	000017b7          	lui	a5,0x1
    157c:	00278793          	addi	a5,a5,2 # 1002 <run_conv_layer.constprop.0+0x322>
    uint32_t hash = UINT32_C(2166136261);
    1580:	811ca9b7          	lui	s3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1584:	010006b7          	lui	a3,0x1000
    1588:	00048f13          	mv	t5,s1
    158c:	00f487b3          	add	a5,s1,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1590:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    1594:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1598:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    159c:	00074e03          	lbu	t3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    15a0:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15a4:	013e4e33          	xor	t3,t3,s3
    15a8:	02de09b3          	mul	s3,t3,a3
    for (uint32_t i = 0; i < count; ++i)
    15ac:	fee798e3          	bne	a5,a4,159c <main+0x41c>
    15b0:	800017b7          	lui	a5,0x80001
    15b4:	00001737          	lui	a4,0x1
    15b8:	c2c78613          	addi	a2,a5,-980 # 80000c2c <buf_skip>
    15bc:	00270713          	addi	a4,a4,2 # 1002 <run_conv_layer.constprop.0+0x322>
    uint32_t hash = UINT32_C(2166136261);
    15c0:	811ca8b7          	lui	a7,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15c4:	010006b7          	lui	a3,0x1000
    15c8:	00e60733          	add	a4,a2,a4
    for (uint32_t i = 0; i < count; ++i)
    15cc:	00060793          	mv	a5,a2
    uint32_t hash = UINT32_C(2166136261);
    15d0:	dc588893          	addi	a7,a7,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15d4:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    15d8:	0007c303          	lbu	t1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
    15dc:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    15e0:	01134333          	xor	t1,t1,a7
    15e4:	02d308b3          	mul	a7,t1,a3
    for (uint32_t i = 0; i < count; ++i)
    15e8:	fef718e3          	bne	a4,a5,15d8 <main+0x458>
        regs[REG_VEC_PCFG] = 1U;
    15ec:	f00006b7          	lui	a3,0xf0000
    15f0:	00100793          	li	a5,1
    15f4:	10f6a423          	sw	a5,264(a3) # f0000108 <__crt0_stack_top+0x6fff0108>
    15f8:	800017b7          	lui	a5,0x80001
    15fc:	c2c78713          	addi	a4,a5,-980 # 80000c2c <buf_skip>
            out->words[ow] = regs[reg_out];
    1600:	10c68593          	addi	a1,a3,268
        regs[REG_VEC_PCFG] = 1U;
    1604:	00048793          	mv	a5,s1
            regs[REG_VEC_PMAX] = in->words[2U * ow];
    1608:	0007a603          	lw	a2,0(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    160c:	00878793          	addi	a5,a5,8
    1610:	00470713          	addi	a4,a4,4
            regs[REG_VEC_PMAX] = in->words[2U * ow];
    1614:	10c6a623          	sw	a2,268(a3)
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
    1618:	ffc7a603          	lw	a2,-4(a5)
    161c:	10c6a623          	sw	a2,268(a3)
            out->words[ow] = regs[reg_out];
    1620:	0005a603          	lw	a2,0(a1)
    1624:	fec72e23          	sw	a2,-4(a4)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
    1628:	fefd10e3          	bne	s10,a5,1608 <main+0x488>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    162c:	000d5783          	lhu	a5,0(s10)
    1630:	80001737          	lui	a4,0x80001
    1634:	c2c70613          	addi	a2,a4,-980 # 80000c2c <buf_skip>
    1638:	00001db7          	lui	s11,0x1
    p_main = &buf1; p_next = &buf0;

#if AFIB_VEC_ACCEL && !defined(AFIB_HOST_CHECK)
    // Red 2: (2049 -> 1025, 2->2)
    pool_2ch_hw(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    163c:	801d8693          	addi	a3,s11,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    1640:	01b60db3          	add	s11,a2,s11
    1644:	80fd9023          	sh	a5,-2048(s11)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1648:	04c10813          	addi	a6,sp,76
    164c:	04810513          	addi	a0,sp,72
    1650:	00000793          	li	a5,0
    1654:	00100713          	li	a4,1
    1658:	c34c8613          	addi	a2,s9,-972
    165c:	00048593          	mv	a1,s1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    1660:	02612423          	sw	t1,40(sp)
    1664:	03112223          	sw	a7,36(sp)
    1668:	03c12023          	sw	t3,32(sp)
    166c:	01e12c23          	sw	t5,24(sp)
    1670:	00712a23          	sw	t2,20(sp)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1674:	e6cff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    1678:	04050063          	beqz	a0,16b8 <main+0x538>
        (int)logits[0], (int)logits[1], (int)logits[2], h_final, stage_xor);
    LOG("END_AFIB_E2E\n");
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
#endif
    return h_red1_hw != h_red1_sw;
}
    167c:	08c12083          	lw	ra,140(sp)
    1680:	08812403          	lw	s0,136(sp)
    1684:	08412483          	lw	s1,132(sp)
    1688:	08012903          	lw	s2,128(sp)
    168c:	07c12983          	lw	s3,124(sp)
    1690:	07812a03          	lw	s4,120(sp)
    1694:	07412a83          	lw	s5,116(sp)
    1698:	07012b03          	lw	s6,112(sp)
    169c:	06c12b83          	lw	s7,108(sp)
    16a0:	06812c03          	lw	s8,104(sp)
    16a4:	06412c83          	lw	s9,100(sp)
    16a8:	06012d03          	lw	s10,96(sp)
    16ac:	05c12d83          	lw	s11,92(sp)
    16b0:	09010113          	addi	sp,sp,144
    16b4:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    16b8:	000016b7          	lui	a3,0x1
    16bc:	c34c8593          	addi	a1,s9,-972
    16c0:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x50d>
    16c4:	04c10813          	addi	a6,sp,76
    16c8:	f8000793          	li	a5,-128
    16cc:	00200713          	li	a4,2
    16d0:	00048613          	mv	a2,s1
    16d4:	04810513          	addi	a0,sp,72
    16d8:	e08ff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    16dc:	fa0510e3          	bnez	a0,167c <main+0x4fc>
        regs[REG_VEC_A] = a->words[w];
    16e0:	02812303          	lw	t1,40(sp)
    16e4:	02412883          	lw	a7,36(sp)
    16e8:	02012e03          	lw	t3,32(sp)
    16ec:	01812f03          	lw	t5,24(sp)
    16f0:	01412383          	lw	t2,20(sp)
    16f4:	00148593          	addi	a1,s1,1
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    16f8:	800017b7          	lui	a5,0x80001
    16fc:	7ff58593          	addi	a1,a1,2047
    1700:	00090713          	mv	a4,s2
    1704:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
        regs[REG_VEC_A] = a->words[w];
    1708:	f0000637          	lui	a2,0xf0000
    170c:	000f2683          	lw	a3,0(t5)
    for (uint32_t w = 0; w < full_words; ++w) {
    1710:	004f0f13          	addi	t5,t5,4
    1714:	00478793          	addi	a5,a5,4
        regs[REG_VEC_A] = a->words[w];
    1718:	10d62023          	sw	a3,256(a2) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
    171c:	ffc7a683          	lw	a3,-4(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    1720:	00470713          	addi	a4,a4,4
        regs[REG_VEC_B] = b->words[w];
    1724:	10d62223          	sw	a3,260(a2)
        out->words[w] = regs[REG_VEC_B];
    1728:	10462683          	lw	a3,260(a2)
    172c:	fed72e23          	sw	a3,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    1730:	fde59ee3          	bne	a1,t5,170c <main+0x58c>
        regs[REG_VEC_A] = a->words[full_words];
    1734:	800d2683          	lw	a3,-2048(s10)
        regs[REG_VEC_B] = b->words[full_words];
    1738:	800da703          	lw	a4,-2048(s11)
        regs[REG_VEC_A] = a->words[full_words];
    173c:	000017b7          	lui	a5,0x1
    1740:	10d62023          	sw	a3,256(a2)
        regs[REG_VEC_B] = b->words[full_words];
    1744:	10e62223          	sw	a4,260(a2)
        const uint32_t v = regs[REG_VEC_B];
    1748:	10462703          	lw	a4,260(a2)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    174c:	00f907b3          	add	a5,s2,a5
    1750:	00390613          	addi	a2,s2,3
    1754:	80e79023          	sh	a4,-2048(a5) # 800 <conv1d_sw.constprop.0+0x50c>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1758:	010006b7          	lui	a3,0x1000
    uint32_t hash = UINT32_C(2166136261);
    175c:	811ca7b7          	lui	a5,0x811ca
    1760:	7ff60613          	addi	a2,a2,2047
    1764:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1768:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    176c:	000bc703          	lbu	a4,0(s7)
    for (uint32_t i = 0; i < count; ++i)
    1770:	001b8b93          	addi	s7,s7,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1774:	00f747b3          	xor	a5,a4,a5
    1778:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
    177c:	ff7618e3          	bne	a2,s7,176c <main+0x5ec>
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    1780:	00f9c7b3          	xor	a5,s3,a5
    1784:	02f12223          	sw	a5,36(sp)
        pool_2ch_hw(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    1788:	800017b7          	lui	a5,0x80001
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    178c:	00090c93          	mv	s9,s2
        pool_2ch_hw(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    1790:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
    1794:	00f12c23          	sw	a5,24(sp)
    1798:	03412c23          	sw	s4,56(sp)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    179c:	f00007b7          	lui	a5,0xf0000
    17a0:	000c8a13          	mv	s4,s9
    17a4:	00048c93          	mv	s9,s1
    17a8:	02412483          	lw	s1,36(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17ac:	00196db7          	lui	s11,0x196
    17b0:	3c6efd37          	lui	s10,0x3c6ef
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    17b4:	40078793          	addi	a5,a5,1024 # f0000400 <__crt0_stack_top+0x6fff0400>
    17b8:	03312a23          	sw	s3,52(sp)
    17bc:	02812023          	sw	s0,32(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    17c0:	60dd8d93          	addi	s11,s11,1549 # 19660d <__neorv32_ram_size+0x18660d>
    17c4:	35fd0d13          	addi	s10,s10,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    17c8:	00f12a23          	sw	a5,20(sp)
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    17cc:	00200b93          	li	s7,2
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    17d0:	f0000937          	lui	s2,0xf0000
    17d4:	02612423          	sw	t1,40(sp)
    17d8:	03112623          	sw	a7,44(sp)
    17dc:	03c12823          	sw	t3,48(sp)
    17e0:	00000413          	li	s0,0
    17e4:	40100993          	li	s3,1025
    17e8:	02712e23          	sw	t2,60(sp)
        pool_2ch_hw(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    17ec:	01812583          	lw	a1,24(sp)
    17f0:	04300713          	li	a4,67
    17f4:	000b8693          	mv	a3,s7
    17f8:	000a0513          	mv	a0,s4
    17fc:	00098613          	mv	a2,s3
    1800:	9e5fe0ef          	jal	1e4 <pool_2ch_hw.constprop.0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1804:	04812783          	lw	a5,72(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1808:	400008b7          	lui	a7,0x40000
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    180c:	f0000fb7          	lui	t6,0xf0000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1810:	03b787b3          	mul	a5,a5,s11
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    1814:	007f0eb7          	lui	t4,0x7f0
    const uint32_t total_bytes = len * ch;
    1818:	00199593          	slli	a1,s3,0x1
    const uint32_t full_words = total_bytes >> 2;
    181c:	0025d513          	srli	a0,a1,0x2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1820:	01a787b3          	add	a5,a5,s10
    1824:	03b78733          	mul	a4,a5,s11
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1828:	0147d793          	srli	a5,a5,0x14
    182c:	80078f13          	addi	t5,a5,-2048
    1830:	01ec2023          	sw	t5,0(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1834:	01a70733          	add	a4,a4,s10
    1838:	03b707b3          	mul	a5,a4,s11
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    183c:	00271713          	slli	a4,a4,0x2
    1840:	00275713          	srli	a4,a4,0x2
    1844:	01176733          	or	a4,a4,a7
    1848:	00eb2023          	sw	a4,0(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    184c:	01a787b3          	add	a5,a5,s10
    1850:	03b78733          	mul	a4,a5,s11
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1854:	0187d793          	srli	a5,a5,0x18
    1858:	0077f793          	andi	a5,a5,7
    185c:	00578793          	addi	a5,a5,5
    1860:	00faa023          	sw	a5,0(s5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1864:	01a707b3          	add	a5,a4,s10
    1868:	03b78733          	mul	a4,a5,s11
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    186c:	0147d793          	srli	a5,a5,0x14
    1870:	80078693          	addi	a3,a5,-2048
    1874:	00dc2223          	sw	a3,4(s8)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1878:	01a70733          	add	a4,a4,s10
    187c:	03b707b3          	mul	a5,a4,s11
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1880:	00271713          	slli	a4,a4,0x2
    1884:	00275713          	srli	a4,a4,0x2
    1888:	01176733          	or	a4,a4,a7
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    188c:	01412883          	lw	a7,20(sp)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1890:	00eb2223          	sw	a4,4(s6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1894:	01a787b3          	add	a5,a5,s10
    1898:	04f12423          	sw	a5,72(sp)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    189c:	01e8a023          	sw	t5,0(a7) # 40000000 <__neorv32_ram_size+0x3fff0000>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    18a0:	000b2f03          	lw	t5,0(s6)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    18a4:	0187d793          	srli	a5,a5,0x18
    18a8:	0077f793          	andi	a5,a5,7
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    18ac:	45efa023          	sw	t5,1088(t6) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    18b0:	000aaf03          	lw	t5,0(s5)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    18b4:	00578793          	addi	a5,a5,5
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    18b8:	41e00f33          	neg	t5,t5
    18bc:	49efa023          	sw	t5,1152(t6)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    18c0:	40dfa223          	sw	a3,1028(t6)
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    18c4:	44efa223          	sw	a4,1092(t6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    18c8:	40f00733          	neg	a4,a5
    18cc:	48efa223          	sw	a4,1156(t6)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    18d0:	00faa223          	sw	a5,4(s5)
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    18d4:	4dd92023          	sw	t4,1216(s2) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    for (uint32_t w = 0; w < full_words; ++w) {
    18d8:	02050863          	beqz	a0,1908 <main+0x788>
    18dc:	00251613          	slli	a2,a0,0x2
    18e0:	01460633          	add	a2,a2,s4
    18e4:	000a0793          	mv	a5,s4
    18e8:	000c8713          	mv	a4,s9
        regs[REG_VEC_PREACT] = in->words[w];
    18ec:	0007a683          	lw	a3,0(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    18f0:	00478793          	addi	a5,a5,4
    18f4:	00470713          	addi	a4,a4,4
        regs[REG_VEC_PREACT] = in->words[w];
    18f8:	10d92a23          	sw	a3,276(s2)
        out->words[w] = regs[REG_VEC_PREACT];
    18fc:	11492683          	lw	a3,276(s2)
    1900:	fed72e23          	sw	a3,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    1904:	fef614e3          	bne	a2,a5,18ec <main+0x76c>
    const uint32_t rem = total_bytes & 3U;
    1908:	0035f793          	andi	a5,a1,3
    if (rem) {
    190c:	02078663          	beqz	a5,1938 <main+0x7b8>
        regs[REG_VEC_PREACT] = in->words[full_words];
    1910:	00251793          	slli	a5,a0,0x2
    1914:	00fa07b3          	add	a5,s4,a5
    1918:	0007a703          	lw	a4,0(a5)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    191c:	ffc5f793          	andi	a5,a1,-4
    1920:	00fc87b3          	add	a5,s9,a5
        regs[REG_VEC_PREACT] = in->words[full_words];
    1924:	10e92a23          	sw	a4,276(s2)
        const uint32_t v = regs[REG_VEC_PREACT];
    1928:	11492703          	lw	a4,276(s2)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    192c:	00e78023          	sb	a4,0(a5)
    1930:	00875713          	srli	a4,a4,0x8
    1934:	00e780a3          	sb	a4,1(a5)
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    1938:	04c10813          	addi	a6,sp,76
    193c:	00000793          	li	a5,0
    1940:	00100713          	li	a4,1
    1944:	00098693          	mv	a3,s3
    1948:	000a0613          	mv	a2,s4
    194c:	000c8593          	mv	a1,s9
    1950:	04810513          	addi	a0,sp,72
    1954:	b8cff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    1958:	d20512e3          	bnez	a0,167c <main+0x4fc>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    195c:	04c10813          	addi	a6,sp,76
    1960:	f8000793          	li	a5,-128
    1964:	00100713          	li	a4,1
    1968:	00098693          	mv	a3,s3
    196c:	000c8613          	mv	a2,s9
    1970:	000a0593          	mv	a1,s4
    1974:	04810513          	addi	a0,sp,72
    1978:	b68ff0ef          	jal	ce0 <run_conv_layer.constprop.0>
    197c:	d00510e3          	bnez	a0,167c <main+0x4fc>
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    1980:	fff98793          	addi	a5,s3,-1
    1984:	017787b3          	add	a5,a5,s7
        pool_2ch_hw(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    1988:	000b8693          	mv	a3,s7
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
    198c:	0377dbb3          	divu	s7,a5,s7
        pool_2ch_hw(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    1990:	000a0593          	mv	a1,s4
    1994:	00098613          	mv	a2,s3
    1998:	04400713          	li	a4,68
    199c:	000c8513          	mv	a0,s9
    19a0:	845fe0ef          	jal	1e4 <pool_2ch_hw.constprop.0>
        residual_add_hw(regs, p_main, &buf_skip, p_next, next_len * 2U);
    19a4:	001b9593          	slli	a1,s7,0x1
    const uint32_t full_words = count >> 2;
    19a8:	0025d793          	srli	a5,a1,0x2
    const uint32_t rem = count & 3U;
    19ac:	0035fe13          	andi	t3,a1,3
    for (uint32_t w = 0; w < full_words; ++w) {
    19b0:	48078463          	beqz	a5,1e38 <main+0xcb8>
    19b4:	00279813          	slli	a6,a5,0x2
    19b8:	80001737          	lui	a4,0x80001
    19bc:	010a0533          	add	a0,s4,a6
    19c0:	000a0793          	mv	a5,s4
    19c4:	000c8693          	mv	a3,s9
    19c8:	c2c70713          	addi	a4,a4,-980 # 80000c2c <buf_skip>
        regs[REG_VEC_A] = a->words[w];
    19cc:	0007a603          	lw	a2,0(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    19d0:	00478793          	addi	a5,a5,4
    19d4:	00470713          	addi	a4,a4,4
        regs[REG_VEC_A] = a->words[w];
    19d8:	10c92023          	sw	a2,256(s2)
        regs[REG_VEC_B] = b->words[w];
    19dc:	ffc72603          	lw	a2,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    19e0:	00468693          	addi	a3,a3,4
        regs[REG_VEC_B] = b->words[w];
    19e4:	10c92223          	sw	a2,260(s2)
        out->words[w] = regs[REG_VEC_B];
    19e8:	10492603          	lw	a2,260(s2)
    19ec:	fec6ae23          	sw	a2,-4(a3)
    for (uint32_t w = 0; w < full_words; ++w) {
    19f0:	fcf51ee3          	bne	a0,a5,19cc <main+0x84c>
    if (rem) {
    19f4:	020e0e63          	beqz	t3,1a30 <main+0x8b0>
        regs[REG_VEC_A] = a->words[full_words];
    19f8:	010a07b3          	add	a5,s4,a6
    19fc:	0007a683          	lw	a3,0(a5)
        regs[REG_VEC_B] = b->words[full_words];
    1a00:	800017b7          	lui	a5,0x80001
    1a04:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
        regs[REG_VEC_A] = a->words[full_words];
    1a08:	10d92023          	sw	a3,256(s2)
        regs[REG_VEC_B] = b->words[full_words];
    1a0c:	010787b3          	add	a5,a5,a6
    1a10:	0007a683          	lw	a3,0(a5)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    1a14:	ffc5f793          	andi	a5,a1,-4
    1a18:	00fc87b3          	add	a5,s9,a5
        regs[REG_VEC_B] = b->words[full_words];
    1a1c:	10d92223          	sw	a3,260(s2)
        const uint32_t v = regs[REG_VEC_B];
    1a20:	10492703          	lw	a4,260(s2)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    1a24:	00875693          	srli	a3,a4,0x8
    1a28:	00d780a3          	sb	a3,1(a5)
    1a2c:	00e78023          	sb	a4,0(a5)
    uint32_t hash = UINT32_C(2166136261);
    1a30:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1a34:	01000637          	lui	a2,0x1000
    uint32_t hash = UINT32_C(2166136261);
    1a38:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1a3c:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    for (uint32_t i = 0; i < count; ++i)
    1a40:	00000693          	li	a3,0
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1a44:	00dc8733          	add	a4,s9,a3
    1a48:	00074703          	lbu	a4,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    1a4c:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1a50:	00f747b3          	xor	a5,a4,a5
    1a54:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    1a58:	feb6e6e3          	bltu	a3,a1,1a44 <main+0x8c4>
        stage_xor ^= fnv1a(p_main->bytes, cur_len * 2U);
    1a5c:	00f4c4b3          	xor	s1,s1,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    1a60:	00140413          	addi	s0,s0,1
    1a64:	00800793          	li	a5,8
    1a68:	02f40a63          	beq	s0,a5,1a9c <main+0x91c>
    1a6c:	000c8793          	mv	a5,s9
    1a70:	000b8993          	mv	s3,s7
    1a74:	000a0c93          	mv	s9,s4
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1a78:	02012b83          	lw	s7,32(sp)
    for (uint32_t b = 0; b < 8U; ++b) {
    1a7c:	00078a13          	mv	s4,a5
    1a80:	d6dff06f          	j	17ec <main+0x66c>
        LOG("AFIB_E2E_ERROR,RED1\n");
    1a84:	000035b7          	lui	a1,0x3
    1a88:	fff50537          	lui	a0,0xfff50
    1a8c:	df458593          	addi	a1,a1,-524 # 2df4 <__fini_array_end>
    1a90:	29c010ef          	jal	2d2c <neorv32_uart_printf>
        return 1;
    1a94:	00100513          	li	a0,1
    1a98:	be5ff06f          	j	167c <main+0x4fc>
    1a9c:	03c12383          	lw	t2,60(sp)
    sw_red1 = cycle() - tc0;
    1aa0:	01012703          	lw	a4,16(sp)
    1aa4:	02912223          	sw	s1,36(sp)
    1aa8:	02812303          	lw	t1,40(sp)
    1aac:	000c8493          	mv	s1,s9
    1ab0:	02c12883          	lw	a7,44(sp)
    1ab4:	000a0c93          	mv	s9,s4
    1ab8:	03012e03          	lw	t3,48(sp)
    1abc:	03412983          	lw	s3,52(sp)
    1ac0:	03812a03          	lw	s4,56(sp)
    1ac4:	04812783          	lw	a5,72(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ac8:	00196537          	lui	a0,0x196
    1acc:	3c6ef5b7          	lui	a1,0x3c6ef
    1ad0:	00040f93          	mv	t6,s0
    1ad4:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1ad8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    sw_red1 = cycle() - tc0;
    1adc:	40e38633          	sub	a2,t2,a4
    1ae0:	00000693          	li	a3,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1ae4:	40000f37          	lui	t5,0x40000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ae8:	02a787b3          	mul	a5,a5,a0
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1aec:	00dc02b3          	add	t0,s8,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1af0:	00db0eb3          	add	t4,s6,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1af4:	00da8833          	add	a6,s5,a3
    for (uint32_t c = 0; c < ch; ++c) {
    1af8:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1afc:	00b787b3          	add	a5,a5,a1
    1b00:	02a78733          	mul	a4,a5,a0
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1b04:	0147d793          	srli	a5,a5,0x14
    1b08:	80078793          	addi	a5,a5,-2048
    1b0c:	00f2a023          	sw	a5,0(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b10:	00b70733          	add	a4,a4,a1
    1b14:	02a707b3          	mul	a5,a4,a0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b18:	00271713          	slli	a4,a4,0x2
    1b1c:	00275713          	srli	a4,a4,0x2
    1b20:	01e76733          	or	a4,a4,t5
    1b24:	00eea023          	sw	a4,0(t4) # 7f0000 <__neorv32_ram_size+0x7e0000>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b28:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1b2c:	0187d713          	srli	a4,a5,0x18
    1b30:	00777713          	andi	a4,a4,7
    1b34:	00570713          	addi	a4,a4,5
    1b38:	00e82023          	sw	a4,0(a6)
    for (uint32_t c = 0; c < ch; ++c) {
    1b3c:	fbf696e3          	bne	a3,t6,1ae8 <main+0x968>
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1b40:	000c2703          	lw	a4,0(s8)
    1b44:	04f12423          	sw	a5,72(sp)
    1b48:	f00007b7          	lui	a5,0xf0000
    1b4c:	40e7a023          	sw	a4,1024(a5) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    1b50:	000b2703          	lw	a4,0(s6)
    1b54:	f00007b7          	lui	a5,0xf0000
    1b58:	40048513          	addi	a0,s1,1024
    1b5c:	44e7a023          	sw	a4,1088(a5) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1b60:	000aa703          	lw	a4,0(s5)
    1b64:	f00007b7          	lui	a5,0xf0000
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1b68:	004c2583          	lw	a1,4(s8)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1b6c:	40e00733          	neg	a4,a4
    1b70:	48e7a023          	sw	a4,1152(a5) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    1b74:	004b2683          	lw	a3,4(s6)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1b78:	004aa703          	lw	a4,4(s5)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1b7c:	f00007b7          	lui	a5,0xf0000
    1b80:	40b7a223          	sw	a1,1028(a5) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
    1b84:	f00007b7          	lui	a5,0xf0000
    1b88:	44d7a223          	sw	a3,1092(a5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
    1b8c:	40e00733          	neg	a4,a4
    1b90:	f00007b7          	lui	a5,0xf0000
    1b94:	48e7a223          	sw	a4,1156(a5) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
    1b98:	f00006b7          	lui	a3,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    1b9c:	007f07b7          	lui	a5,0x7f0
    1ba0:	4cf6a023          	sw	a5,1216(a3) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    1ba4:	000c8713          	mv	a4,s9
    1ba8:	00048793          	mv	a5,s1
        regs[REG_VEC_PREACT] = in->words[w];
    1bac:	0007a583          	lw	a1,0(a5) # 7f0000 <__neorv32_ram_size+0x7e0000>
    for (uint32_t w = 0; w < full_words; ++w) {
    1bb0:	00478793          	addi	a5,a5,4
    1bb4:	00470713          	addi	a4,a4,4
        regs[REG_VEC_PREACT] = in->words[w];
    1bb8:	10b6aa23          	sw	a1,276(a3)
        out->words[w] = regs[REG_VEC_PREACT];
    1bbc:	1146a583          	lw	a1,276(a3)
    1bc0:	feb72e23          	sw	a1,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    1bc4:	fea794e3          	bne	a5,a0,1bac <main+0xa2c>
        regs[REG_VEC_PREACT] = in->words[full_words];
    1bc8:	4004a783          	lw	a5,1024(s1)
    1bcc:	80000eb7          	lui	t4,0x80000
    1bd0:	024e8713          	addi	a4,t4,36 # 80000024 <w_buf>
    1bd4:	10f6aa23          	sw	a5,276(a3)
        const uint32_t v = regs[REG_VEC_PREACT];
    1bd8:	40770813          	addi	a6,a4,1031
    1bdc:	1146a703          	lw	a4,276(a3)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    1be0:	04812783          	lw	a5,72(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1be4:	00196537          	lui	a0,0x196
    1be8:	3c6ef5b7          	lui	a1,0x3c6ef
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    1bec:	40ec9023          	sh	a4,1024(s9)
    for (uint32_t i = 0; i < count; ++i)
    1bf0:	7ff80813          	addi	a6,a6,2047
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1bf4:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1bf8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
    1bfc:	024e8713          	addi	a4,t4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c00:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
    1c04:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c08:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1c0c:	0187d693          	srli	a3,a5,0x18
    1c10:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1c14:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1c18:	ff0714e3          	bne	a4,a6,1c00 <main+0xa80>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c1c:	001965b7          	lui	a1,0x196
    1c20:	3c6ef6b7          	lui	a3,0x3c6ef
    1c24:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1c28:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t i = 0; i < count; ++i)
    1c2c:	00000713          	li	a4,0
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c30:	40000f37          	lui	t5,0x40000
    for (uint32_t c = 0; c < ch; ++c) {
    1c34:	00c00813          	li	a6,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c38:	02b787b3          	mul	a5,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1c3c:	00ec02b3          	add	t0,s8,a4
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c40:	00eb0fb3          	add	t6,s6,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1c44:	00ea8eb3          	add	t4,s5,a4
    for (uint32_t c = 0; c < ch; ++c) {
    1c48:	00470713          	addi	a4,a4,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c4c:	00d787b3          	add	a5,a5,a3
    1c50:	02b78533          	mul	a0,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1c54:	0147d793          	srli	a5,a5,0x14
    1c58:	80078793          	addi	a5,a5,-2048
    1c5c:	00f2a023          	sw	a5,0(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c60:	00d50533          	add	a0,a0,a3
    1c64:	02b507b3          	mul	a5,a0,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c68:	00251513          	slli	a0,a0,0x2
    1c6c:	00255513          	srli	a0,a0,0x2
    1c70:	01e56533          	or	a0,a0,t5
    1c74:	00afa023          	sw	a0,0(t6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c78:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1c7c:	0187d513          	srli	a0,a5,0x18
    1c80:	00757513          	andi	a0,a0,7
    1c84:	00550513          	addi	a0,a0,5
    1c88:	00aea023          	sw	a0,0(t4)
    for (uint32_t c = 0; c < ch; ++c) {
    1c8c:	fb0716e3          	bne	a4,a6,1c38 <main+0xab8>
    for (uint32_t c = 0; c < 3U; ++c) {
    1c90:	000012b7          	lui	t0,0x1
    1c94:	04f12423          	sw	a5,72(sp)
    1c98:	c0628293          	addi	t0,t0,-1018 # c06 <conv1d_sw.constprop.0+0x912>
    1c9c:	04410813          	addi	a6,sp,68
    for (uint32_t c = 0; c < ch; ++c) {
    1ca0:	00000513          	li	a0,0
    1ca4:	402c8693          	addi	a3,s9,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1ca8:	40000937          	lui	s2,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1cac:	00100493          	li	s1,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1cb0:	f8000b93          	li	s7,-128
    1cb4:	07f00e93          	li	t4,127
        for (uint32_t i = 0; i < flat_len; ++i)
    1cb8:	800007b7          	lui	a5,0x80000
    1cbc:	02478793          	addi	a5,a5,36 # 80000024 <w_buf>
    1cc0:	00f505b3          	add	a1,a0,a5
        int32_t sum = 0;
    1cc4:	00000f13          	li	t5,0
    for (uint32_t c = 0; c < ch; ++c) {
    1cc8:	000c8793          	mv	a5,s9
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1ccc:	00078703          	lb	a4,0(a5)
    1cd0:	00058f83          	lb	t6,0(a1)
        for (uint32_t i = 0; i < flat_len; ++i)
    1cd4:	00178793          	addi	a5,a5,1
    1cd8:	00158593          	addi	a1,a1,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1cdc:	03f70733          	mul	a4,a4,t6
    1ce0:	00ef0f33          	add	t5,t5,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1ce4:	fef694e3          	bne	a3,a5,1ccc <main+0xb4c>
    const int32_t corrected = raw + q_bias[ch];
    1ce8:	000c2703          	lw	a4,0(s8)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1cec:	000b2783          	lw	a5,0(s6)
    const uint32_t shift = q_shift[ch];
    1cf0:	000aa583          	lw	a1,0(s5)
    const int32_t corrected = raw + q_bias[ch];
    1cf4:	00ef0f33          	add	t5,t5,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1cf8:	02ff0733          	mul	a4,t5,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1cfc:	00b49fb3          	sll	t6,s1,a1
    1d00:	ffff8f93          	addi	t6,t6,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1d04:	001fd413          	srli	s0,t6,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1d08:	f8000d13          	li	s10,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1d0c:	02ff1f33          	mulh	t5,t5,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1d10:	012707b3          	add	a5,a4,s2
    1d14:	00e7b733          	sltu	a4,a5,a4
    1d18:	01f7d793          	srli	a5,a5,0x1f
    1d1c:	01e70733          	add	a4,a4,t5
    1d20:	00171713          	slli	a4,a4,0x1
    1d24:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1d28:	01f7d713          	srli	a4,a5,0x1f
    1d2c:	00e40433          	add	s0,s0,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1d30:	00ffffb3          	and	t6,t6,a5
    1d34:	40b7d733          	sra	a4,a5,a1
    1d38:	01f437b3          	sltu	a5,s0,t6
    1d3c:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1d40:	0177c663          	blt	a5,s7,1d4c <main+0xbcc>
    1d44:	10fec463          	blt	t4,a5,1e4c <main+0xccc>
    1d48:	00078d13          	mv	s10,a5
        out[c] = requant_sample(sum, c, -128);
    1d4c:	01a80023          	sb	s10,0(a6)
    for (uint32_t c = 0; c < 3U; ++c) {
    1d50:	40250513          	addi	a0,a0,1026
    1d54:	00180813          	addi	a6,a6,1
    1d58:	004c0c13          	addi	s8,s8,4
    1d5c:	004b0b13          	addi	s6,s6,4
    1d60:	004a8a93          	addi	s5,s5,4
    1d64:	f4551ae3          	bne	a0,t0,1cb8 <main+0xb38>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1d68:	00612c23          	sw	t1,24(sp)
    1d6c:	01c12a23          	sw	t3,20(sp)
    1d70:	b0002773          	csrr	a4,mcycle
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1d74:	01c12683          	lw	a3,28(sp)
    1d78:	01012783          	lw	a5,16(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1d7c:	04414503          	lbu	a0,68(sp)
    1d80:	01000937          	lui	s2,0x1000
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1d84:	40d787b3          	sub	a5,a5,a3
    1d88:	407787b3          	sub	a5,a5,t2
    1d8c:	00e78433          	add	s0,a5,a4
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1d90:	811ca7b7          	lui	a5,0x811ca
    1d94:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1d98:	19390913          	addi	s2,s2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1d9c:	00f54533          	xor	a0,a0,a5
    1da0:	03250533          	mul	a0,a0,s2
    1da4:	04514803          	lbu	a6,69(sp)
    1da8:	04614e83          	lbu	t4,70(sp)
    const uint32_t non_conv = total_e2e - conv_cyc;
    1dac:	04c12f03          	lw	t5,76(sp)
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1db0:	000035b7          	lui	a1,0x3
    1db4:	00098793          	mv	a5,s3
    1db8:	00088713          	mv	a4,a7
    1dbc:	000a0693          	mv	a3,s4
    1dc0:	e0c58593          	addi	a1,a1,-500 # 2e0c <__fini_array_end+0x18>
    const uint32_t non_conv = total_e2e - conv_cyc;
    1dc4:	41e409b3          	sub	s3,s0,t5
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1dc8:	01054533          	xor	a0,a0,a6
    1dcc:	03250833          	mul	a6,a0,s2
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1dd0:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1dd4:	010ec4b3          	xor	s1,t4,a6
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1dd8:	755000ef          	jal	2d2c <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1ddc:	03248533          	mul	a0,s1,s2
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    1de0:	02412783          	lw	a5,36(sp)
    1de4:	04610883          	lb	a7,70(sp)
    1de8:	04510803          	lb	a6,69(sp)
    1dec:	04c12683          	lw	a3,76(sp)
    1df0:	00f12223          	sw	a5,4(sp)
    1df4:	04410783          	lb	a5,68(sp)
    1df8:	000035b7          	lui	a1,0x3
    1dfc:	00098713          	mv	a4,s3
    1e00:	00040613          	mv	a2,s0
    1e04:	e2858593          	addi	a1,a1,-472 # 2e28 <__fini_array_end+0x34>
    1e08:	00a12023          	sw	a0,0(sp)
    1e0c:	fff50537          	lui	a0,0xfff50
    1e10:	71d000ef          	jal	2d2c <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    1e14:	000035b7          	lui	a1,0x3
    1e18:	fff50537          	lui	a0,0xfff50
    1e1c:	e5458593          	addi	a1,a1,-428 # 2e54 <__fini_array_end+0x60>
    1e20:	70d000ef          	jal	2d2c <neorv32_uart_printf>
    return h_red1_hw != h_red1_sw;
    1e24:	01412e03          	lw	t3,20(sp)
    1e28:	01812303          	lw	t1,24(sp)
    1e2c:	41c30333          	sub	t1,t1,t3
    1e30:	00603533          	snez	a0,t1
    1e34:	849ff06f          	j	167c <main+0x4fc>
    if (rem) {
    1e38:	00000813          	li	a6,0
    1e3c:	ba0e1ee3          	bnez	t3,19f8 <main+0x878>
    uint32_t hash = UINT32_C(2166136261);
    1e40:	811ca7b7          	lui	a5,0x811ca
    1e44:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1e48:	c15ff06f          	j	1a5c <main+0x8dc>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1e4c:	07f00d13          	li	s10,127
    1e50:	efdff06f          	j	1d4c <main+0xbcc>

00001e54 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1e54:	000037b7          	lui	a5,0x3
    1e58:	e6478793          	addi	a5,a5,-412 # 2e64 <__fini_array_end+0x70>
    1e5c:	0047a683          	lw	a3,4(a5)
    1e60:	0087a703          	lw	a4,8(a5)
    1e64:	0007a803          	lw	a6,0(a5)
    1e68:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1e6c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1e70:	00d12823          	sw	a3,16(sp)
    1e74:	00e12a23          	sw	a4,20(sp)
    1e78:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1e7c:	00012e23          	sw	zero,28(sp)
    1e80:	02012023          	sw	zero,32(sp)
    1e84:	02012223          	sw	zero,36(sp)
    1e88:	02012423          	sw	zero,40(sp)
    1e8c:	02012623          	sw	zero,44(sp)
    1e90:	02012823          	sw	zero,48(sp)
    1e94:	02012a23          	sw	zero,52(sp)
    1e98:	02012c23          	sw	zero,56(sp)
    1e9c:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1ea0:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1ea4:	ffe60693          	addi	a3,a2,-2
    1ea8:	00e00793          	li	a5,14
    1eac:	03f10713          	addi	a4,sp,63
    1eb0:	04d7e263          	bltu	a5,a3,1ef4 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1eb4:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1eb8:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1ebc:	00058693          	mv	a3,a1
    num /= base;
    1ec0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1ec4:	00f107b3          	add	a5,sp,a5
    1ec8:	00c7c783          	lbu	a5,12(a5)
    1ecc:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1ed0:	fec6f2e3          	bgeu	a3,a2,1eb4 <neorv32_aux_itoa+0x60>
    1ed4:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1ed8:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1edc:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1ee0:	00070663          	beqz	a4,1eec <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1ee4:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1ee8:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1eec:	04010713          	addi	a4,sp,64
    1ef0:	fef714e3          	bne	a4,a5,1ed8 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1ef4:	00050023          	sb	zero,0(a0)
}
    1ef8:	04010113          	addi	sp,sp,64
    1efc:	00008067          	ret

00001f00 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1f00:	34011073          	csrw	mscratch,sp
    1f04:	f8010113          	addi	sp,sp,-128
    1f08:	00112223          	sw	ra,4(sp)
    1f0c:	340110f3          	csrrw	ra,mscratch,sp
    1f10:	00112423          	sw	ra,8(sp)
    1f14:	00312623          	sw	gp,12(sp)
    1f18:	00412823          	sw	tp,16(sp)
    1f1c:	00512a23          	sw	t0,20(sp)
    1f20:	00612c23          	sw	t1,24(sp)
    1f24:	00712e23          	sw	t2,28(sp)
    1f28:	02812023          	sw	s0,32(sp)
    1f2c:	02912223          	sw	s1,36(sp)
    1f30:	02a12423          	sw	a0,40(sp)
    1f34:	02b12623          	sw	a1,44(sp)
    1f38:	02c12823          	sw	a2,48(sp)
    1f3c:	02d12a23          	sw	a3,52(sp)
    1f40:	02e12c23          	sw	a4,56(sp)
    1f44:	02f12e23          	sw	a5,60(sp)
    1f48:	05012023          	sw	a6,64(sp)
    1f4c:	05112223          	sw	a7,68(sp)
    1f50:	05212423          	sw	s2,72(sp)
    1f54:	05312623          	sw	s3,76(sp)
    1f58:	05412823          	sw	s4,80(sp)
    1f5c:	05512a23          	sw	s5,84(sp)
    1f60:	05612c23          	sw	s6,88(sp)
    1f64:	05712e23          	sw	s7,92(sp)
    1f68:	07812023          	sw	s8,96(sp)
    1f6c:	07912223          	sw	s9,100(sp)
    1f70:	07a12423          	sw	s10,104(sp)
    1f74:	07b12623          	sw	s11,108(sp)
    1f78:	07c12823          	sw	t3,112(sp)
    1f7c:	07d12a23          	sw	t4,116(sp)
    1f80:	07e12c23          	sw	t5,120(sp)
    1f84:	07f12e23          	sw	t6,124(sp)
    1f88:	34202573          	csrr	a0,mcause
    1f8c:	01855593          	srli	a1,a0,0x18
    1f90:	01f57613          	andi	a2,a0,31
    1f94:	00261613          	slli	a2,a2,0x2
    1f98:	00b60633          	add	a2,a2,a1
    1f9c:	80002517          	auipc	a0,0x80002
    1fa0:	c9c50513          	addi	a0,a0,-868 # 80003c38 <__neorv32_rte_vector_lut>
    1fa4:	00a60633          	add	a2,a2,a0
    1fa8:	00062603          	lw	a2,0(a2)
    1fac:	000600e7          	jalr	a2
    1fb0:	34202573          	csrr	a0,mcause
    1fb4:	00054c63          	bltz	a0,1fcc <__neorv32_rte_core+0xcc>
    1fb8:	00100593          	li	a1,1
    1fbc:	00b50863          	beq	a0,a1,1fcc <__neorv32_rte_core+0xcc>
    1fc0:	341025f3          	csrr	a1,mepc
    1fc4:	00458513          	addi	a0,a1,4
    1fc8:	34151073          	csrw	mepc,a0
    1fcc:	00412083          	lw	ra,4(sp)
    1fd0:	00c12183          	lw	gp,12(sp)
    1fd4:	01012203          	lw	tp,16(sp)
    1fd8:	01412283          	lw	t0,20(sp)
    1fdc:	01812303          	lw	t1,24(sp)
    1fe0:	01c12383          	lw	t2,28(sp)
    1fe4:	02012403          	lw	s0,32(sp)
    1fe8:	02412483          	lw	s1,36(sp)
    1fec:	02812503          	lw	a0,40(sp)
    1ff0:	02c12583          	lw	a1,44(sp)
    1ff4:	03012603          	lw	a2,48(sp)
    1ff8:	03412683          	lw	a3,52(sp)
    1ffc:	03812703          	lw	a4,56(sp)
    2000:	03c12783          	lw	a5,60(sp)
    2004:	04012803          	lw	a6,64(sp)
    2008:	04412883          	lw	a7,68(sp)
    200c:	04812903          	lw	s2,72(sp)
    2010:	04c12983          	lw	s3,76(sp)
    2014:	05012a03          	lw	s4,80(sp)
    2018:	05412a83          	lw	s5,84(sp)
    201c:	05812b03          	lw	s6,88(sp)
    2020:	05c12b83          	lw	s7,92(sp)
    2024:	06012c03          	lw	s8,96(sp)
    2028:	06412c83          	lw	s9,100(sp)
    202c:	06812d03          	lw	s10,104(sp)
    2030:	06c12d83          	lw	s11,108(sp)
    2034:	07012e03          	lw	t3,112(sp)
    2038:	07412e83          	lw	t4,116(sp)
    203c:	07812f03          	lw	t5,120(sp)
    2040:	07c12f83          	lw	t6,124(sp)
    2044:	00812103          	lw	sp,8(sp)
    2048:	30200073          	mret

0000204c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    204c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2050:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    2054:	02112e23          	sw	ra,60(sp)
    2058:	02812c23          	sw	s0,56(sp)
    205c:	02912a23          	sw	s1,52(sp)
    2060:	03212823          	sw	s2,48(sp)
    2064:	03312623          	sw	s3,44(sp)
    2068:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    206c:	7f0000ef          	jal	285c <neorv32_uart_available>
    2070:	0c051463          	bnez	a0,2138 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2074:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2078:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    207c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    2080:	08078e63          	beqz	a5,211c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2084:	7d8000ef          	jal	285c <neorv32_uart_available>
    2088:	0c051263          	bnez	a0,214c <__neorv32_rte_panic+0x100>
    208c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    2090:	00b7d713          	srli	a4,a5,0xb
    2094:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2098:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    209c:	04070263          	beqz	a4,20e0 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20a0:	7bc000ef          	jal	285c <neorv32_uart_available>
    20a4:	0a051e63          	bnez	a0,2160 <__neorv32_rte_panic+0x114>
    20a8:	34202973          	csrr	s2,mcause
  switch (cause) {
    20ac:	00b00793          	li	a5,11
    20b0:	0527fa63          	bgeu	a5,s2,2104 <__neorv32_rte_panic+0xb8>
    20b4:	800007b7          	lui	a5,0x80000
    20b8:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    20bc:	00f907b3          	add	a5,s2,a5
    20c0:	01c00713          	li	a4,28
    20c4:	0af76863          	bltu	a4,a5,2174 <__neorv32_rte_panic+0x128>
    20c8:	00003737          	lui	a4,0x3
    20cc:	00279793          	slli	a5,a5,0x2
    20d0:	19c70713          	addi	a4,a4,412 # 319c <__fini_array_end+0x3a8>
    20d4:	00e787b3          	add	a5,a5,a4
    20d8:	0007a783          	lw	a5,0(a5)
    20dc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    20e0:	77c000ef          	jal	285c <neorv32_uart_available>
    20e4:	fc0502e3          	beqz	a0,20a8 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    20e8:	000035b7          	lui	a1,0x3
    20ec:	ea858593          	addi	a1,a1,-344 # 2ea8 <__fini_array_end+0xb4>
    20f0:	fff50537          	lui	a0,0xfff50
    20f4:	045000ef          	jal	2938 <neorv32_uart_puts>
    20f8:	34202973          	csrr	s2,mcause
  switch (cause) {
    20fc:	00b00793          	li	a5,11
    2100:	fb27eae3          	bltu	a5,s2,20b4 <__neorv32_rte_panic+0x68>
    2104:	00003737          	lui	a4,0x3
    2108:	21070713          	addi	a4,a4,528 # 3210 <__fini_array_end+0x41c>
    210c:	00291793          	slli	a5,s2,0x2
    2110:	00e787b3          	add	a5,a5,a4
    2114:	0007a783          	lw	a5,0(a5)
    2118:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    211c:	740000ef          	jal	285c <neorv32_uart_available>
    2120:	f60506e3          	beqz	a0,208c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    2124:	000035b7          	lui	a1,0x3
    2128:	e9c58593          	addi	a1,a1,-356 # 2e9c <__fini_array_end+0xa8>
    212c:	fff50537          	lui	a0,0xfff50
    2130:	009000ef          	jal	2938 <neorv32_uart_puts>
    2134:	f59ff06f          	j	208c <__neorv32_rte_panic+0x40>
    2138:	000035b7          	lui	a1,0x3
    213c:	e7858593          	addi	a1,a1,-392 # 2e78 <__fini_array_end+0x84>
    2140:	fff50537          	lui	a0,0xfff50
    2144:	7f4000ef          	jal	2938 <neorv32_uart_puts>
    2148:	f2dff06f          	j	2074 <__neorv32_rte_panic+0x28>
    214c:	000035b7          	lui	a1,0x3
    2150:	e9458593          	addi	a1,a1,-364 # 2e94 <__fini_array_end+0xa0>
    2154:	fff50537          	lui	a0,0xfff50
    2158:	7e0000ef          	jal	2938 <neorv32_uart_puts>
    215c:	f31ff06f          	j	208c <__neorv32_rte_panic+0x40>
    2160:	000035b7          	lui	a1,0x3
    2164:	ea458593          	addi	a1,a1,-348 # 2ea4 <__fini_array_end+0xb0>
    2168:	fff50537          	lui	a0,0xfff50
    216c:	7cc000ef          	jal	2938 <neorv32_uart_puts>
    2170:	f39ff06f          	j	20a8 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2174:	fff50537          	lui	a0,0xfff50
    2178:	6e4000ef          	jal	285c <neorv32_uart_available>
    217c:	62051a63          	bnez	a0,27b0 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    2180:	00003437          	lui	s0,0x3
    2184:	18840413          	addi	s0,s0,392 # 3188 <__fini_array_end+0x394>
    2188:	00042583          	lw	a1,0(s0)
    218c:	00442603          	lw	a2,4(s0)
    2190:	00842683          	lw	a3,8(s0)
    2194:	00c42703          	lw	a4,12(s0)
    2198:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    219c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    21a0:	00b12623          	sw	a1,12(sp)
    21a4:	00c12823          	sw	a2,16(sp)
    21a8:	00d12a23          	sw	a3,20(sp)
    21ac:	00e12c23          	sw	a4,24(sp)
    21b0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21b4:	6a8000ef          	jal	285c <neorv32_uart_available>
    21b8:	50051a63          	bnez	a0,26cc <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    21bc:	00100993          	li	s3,1
    21c0:	0480006f          	j	2208 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21c4:	fff50537          	lui	a0,0xfff50
    21c8:	00003437          	lui	s0,0x3
    21cc:	690000ef          	jal	285c <neorv32_uart_available>
    21d0:	18840413          	addi	s0,s0,392 # 3188 <__fini_array_end+0x394>
    21d4:	fe0504e3          	beqz	a0,21bc <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    21d8:	000035b7          	lui	a1,0x3
    21dc:	edc58593          	addi	a1,a1,-292 # 2edc <__fini_array_end+0xe8>
    21e0:	fff50537          	lui	a0,0xfff50
    21e4:	754000ef          	jal	2938 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    21e8:	00100993          	li	s3,1
    21ec:	01c0006f          	j	2208 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    21f0:	fff50537          	lui	a0,0xfff50
    21f4:	668000ef          	jal	285c <neorv32_uart_available>
    21f8:	5e051063          	bnez	a0,27d8 <__neorv32_rte_panic_halt+0x4a8>
    21fc:	00003437          	lui	s0,0x3
    2200:	18840413          	addi	s0,s0,392 # 3188 <__fini_array_end+0x394>
  uint32_t fatal = 0;
    2204:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2208:	fff50537          	lui	a0,0xfff50
    220c:	650000ef          	jal	285c <neorv32_uart_available>
    2210:	56051263          	bnez	a0,2774 <__neorv32_rte_panic_halt+0x444>
    2214:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    2218:	00042583          	lw	a1,0(s0)
    221c:	00442603          	lw	a2,4(s0)
    2220:	00842683          	lw	a3,8(s0)
    2224:	00c42703          	lw	a4,12(s0)
    2228:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    222c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2230:	00b12623          	sw	a1,12(sp)
    2234:	00c12823          	sw	a2,16(sp)
    2238:	00d12a23          	sw	a3,20(sp)
    223c:	00e12c23          	sw	a4,24(sp)
    2240:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2244:	618000ef          	jal	285c <neorv32_uart_available>
    2248:	4e051063          	bnez	a0,2728 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    224c:	fff50537          	lui	a0,0xfff50
    2250:	60c000ef          	jal	285c <neorv32_uart_available>
    2254:	4c051063          	bnez	a0,2714 <__neorv32_rte_panic_halt+0x3e4>
    2258:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    225c:	00042583          	lw	a1,0(s0)
    2260:	00442603          	lw	a2,4(s0)
    2264:	00842683          	lw	a3,8(s0)
    2268:	00c42703          	lw	a4,12(s0)
    226c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2270:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    2274:	00b12623          	sw	a1,12(sp)
    2278:	00c12823          	sw	a2,16(sp)
    227c:	00d12a23          	sw	a3,20(sp)
    2280:	00e12c23          	sw	a4,24(sp)
    2284:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2288:	5d4000ef          	jal	285c <neorv32_uart_available>
    228c:	02051c63          	bnez	a0,22c4 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    2290:	06094c63          	bltz	s2,2308 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    2294:	08099863          	bnez	s3,2324 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2298:	fff50537          	lui	a0,0xfff50
    229c:	5c0000ef          	jal	285c <neorv32_uart_available>
    22a0:	0a051263          	bnez	a0,2344 <__neorv32_rte_panic_halt+0x14>
}
    22a4:	03c12083          	lw	ra,60(sp)
    22a8:	03812403          	lw	s0,56(sp)
    22ac:	03412483          	lw	s1,52(sp)
    22b0:	03012903          	lw	s2,48(sp)
    22b4:	02c12983          	lw	s3,44(sp)
    22b8:	02812a03          	lw	s4,40(sp)
    22bc:	04010113          	addi	sp,sp,64
    22c0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    22c4:	03000593          	li	a1,48
    22c8:	fff50537          	lui	a0,0xfff50
    22cc:	658000ef          	jal	2924 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    22d0:	07800593          	li	a1,120
    22d4:	fff50537          	lui	a0,0xfff50
    22d8:	64c000ef          	jal	2924 <neorv32_uart_putc>
    22dc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    22e0:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    22e4:	0084d7b3          	srl	a5,s1,s0
    22e8:	00f7f793          	andi	a5,a5,15
    22ec:	00f107b3          	add	a5,sp,a5
    22f0:	00c7c583          	lbu	a1,12(a5)
    22f4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    22f8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    22fc:	628000ef          	jal	2924 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2300:	ff4412e3          	bne	s0,s4,22e4 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    2304:	f80958e3          	bgez	s2,2294 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2308:	fff50537          	lui	a0,0xfff50
    230c:	550000ef          	jal	285c <neorv32_uart_available>
    2310:	48051663          	bnez	a0,279c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    2314:	00100793          	li	a5,1
    2318:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    231c:	3047b073          	csrc	mie,a5
  if (fatal) {
    2320:	f6098ce3          	beqz	s3,2298 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2324:	fff50537          	lui	a0,0xfff50
    2328:	534000ef          	jal	285c <neorv32_uart_available>
    232c:	44051e63          	bnez	a0,2788 <__neorv32_rte_panic_halt+0x458>

00002330 <__neorv32_rte_panic_halt>:
    asm volatile (
    2330:	10500073          	wfi
    2334:	ffdff06f          	j	2330 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2338:	fff50537          	lui	a0,0xfff50
    233c:	520000ef          	jal	285c <neorv32_uart_available>
    2340:	f60502e3          	beqz	a0,22a4 <__neorv32_rte_panic+0x258>
}
    2344:	03812403          	lw	s0,56(sp)
    2348:	03c12083          	lw	ra,60(sp)
    234c:	03412483          	lw	s1,52(sp)
    2350:	03012903          	lw	s2,48(sp)
    2354:	02c12983          	lw	s3,44(sp)
    2358:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    235c:	000035b7          	lui	a1,0x3
    2360:	16c58593          	addi	a1,a1,364 # 316c <__fini_array_end+0x378>
    2364:	fff50537          	lui	a0,0xfff50
}
    2368:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    236c:	5cc0006f          	j	2938 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    2370:	fff50537          	lui	a0,0xfff50
    2374:	4e8000ef          	jal	285c <neorv32_uart_available>
    2378:	44051663          	bnez	a0,27c4 <__neorv32_rte_panic_halt+0x494>
    237c:	00003437          	lui	s0,0x3
    2380:	18840413          	addi	s0,s0,392 # 3188 <__fini_array_end+0x394>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    2384:	00090993          	mv	s3,s2
    2388:	e81ff06f          	j	2208 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    238c:	fff50537          	lui	a0,0xfff50
    2390:	4cc000ef          	jal	285c <neorv32_uart_available>
    2394:	e60504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2398:	000035b7          	lui	a1,0x3
    239c:	f4058593          	addi	a1,a1,-192 # 2f40 <__fini_array_end+0x14c>
    23a0:	fff50537          	lui	a0,0xfff50
    23a4:	594000ef          	jal	2938 <neorv32_uart_puts>
    23a8:	e55ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23ac:	fff50537          	lui	a0,0xfff50
    23b0:	4ac000ef          	jal	285c <neorv32_uart_available>
    23b4:	e40504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23b8:	000035b7          	lui	a1,0x3
    23bc:	f1458593          	addi	a1,a1,-236 # 2f14 <__fini_array_end+0x120>
    23c0:	fff50537          	lui	a0,0xfff50
    23c4:	574000ef          	jal	2938 <neorv32_uart_puts>
    23c8:	e35ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23cc:	fff50537          	lui	a0,0xfff50
    23d0:	48c000ef          	jal	285c <neorv32_uart_available>
    23d4:	e20504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23d8:	000035b7          	lui	a1,0x3
    23dc:	f2c58593          	addi	a1,a1,-212 # 2f2c <__fini_array_end+0x138>
    23e0:	fff50537          	lui	a0,0xfff50
    23e4:	554000ef          	jal	2938 <neorv32_uart_puts>
    23e8:	e15ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    23ec:	fff50537          	lui	a0,0xfff50
    23f0:	46c000ef          	jal	285c <neorv32_uart_available>
    23f4:	e00504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    23f8:	000035b7          	lui	a1,0x3
    23fc:	efc58593          	addi	a1,a1,-260 # 2efc <__fini_array_end+0x108>
    2400:	fff50537          	lui	a0,0xfff50
    2404:	534000ef          	jal	2938 <neorv32_uart_puts>
    2408:	df5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    240c:	fff50537          	lui	a0,0xfff50
    2410:	44c000ef          	jal	285c <neorv32_uart_available>
    2414:	de0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2418:	000035b7          	lui	a1,0x3
    241c:	f7058593          	addi	a1,a1,-144 # 2f70 <__fini_array_end+0x17c>
    2420:	fff50537          	lui	a0,0xfff50
    2424:	514000ef          	jal	2938 <neorv32_uart_puts>
    2428:	dd5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    242c:	fff50537          	lui	a0,0xfff50
    2430:	42c000ef          	jal	285c <neorv32_uart_available>
    2434:	dc0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2438:	000035b7          	lui	a1,0x3
    243c:	f9058593          	addi	a1,a1,-112 # 2f90 <__fini_array_end+0x19c>
    2440:	fff50537          	lui	a0,0xfff50
    2444:	4f4000ef          	jal	2938 <neorv32_uart_puts>
    2448:	db5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    244c:	fff50537          	lui	a0,0xfff50
    2450:	40c000ef          	jal	285c <neorv32_uart_available>
    2454:	da0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2458:	000035b7          	lui	a1,0x3
    245c:	f5c58593          	addi	a1,a1,-164 # 2f5c <__fini_array_end+0x168>
    2460:	fff50537          	lui	a0,0xfff50
    2464:	4d4000ef          	jal	2938 <neorv32_uart_puts>
    2468:	d95ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    246c:	fff50537          	lui	a0,0xfff50
    2470:	3ec000ef          	jal	285c <neorv32_uart_available>
    2474:	d80504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2478:	000035b7          	lui	a1,0x3
    247c:	fdc58593          	addi	a1,a1,-36 # 2fdc <__fini_array_end+0x1e8>
    2480:	fff50537          	lui	a0,0xfff50
    2484:	4b4000ef          	jal	2938 <neorv32_uart_puts>
    2488:	d75ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    248c:	fff50537          	lui	a0,0xfff50
    2490:	3cc000ef          	jal	285c <neorv32_uart_available>
    2494:	d60504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2498:	000035b7          	lui	a1,0x3
    249c:	fc858593          	addi	a1,a1,-56 # 2fc8 <__fini_array_end+0x1d4>
    24a0:	fff50537          	lui	a0,0xfff50
    24a4:	494000ef          	jal	2938 <neorv32_uart_puts>
    24a8:	d55ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24ac:	fff50537          	lui	a0,0xfff50
    24b0:	3ac000ef          	jal	285c <neorv32_uart_available>
    24b4:	d40504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24b8:	000035b7          	lui	a1,0x3
    24bc:	0f058593          	addi	a1,a1,240 # 30f0 <__fini_array_end+0x2fc>
    24c0:	fff50537          	lui	a0,0xfff50
    24c4:	474000ef          	jal	2938 <neorv32_uart_puts>
    24c8:	d35ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24cc:	fff50537          	lui	a0,0xfff50
    24d0:	38c000ef          	jal	285c <neorv32_uart_available>
    24d4:	d20504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24d8:	000035b7          	lui	a1,0x3
    24dc:	01858593          	addi	a1,a1,24 # 3018 <__fini_array_end+0x224>
    24e0:	fff50537          	lui	a0,0xfff50
    24e4:	454000ef          	jal	2938 <neorv32_uart_puts>
    24e8:	d15ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    24ec:	fff50537          	lui	a0,0xfff50
    24f0:	36c000ef          	jal	285c <neorv32_uart_available>
    24f4:	d00504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    24f8:	000035b7          	lui	a1,0x3
    24fc:	0e058593          	addi	a1,a1,224 # 30e0 <__fini_array_end+0x2ec>
    2500:	fff50537          	lui	a0,0xfff50
    2504:	434000ef          	jal	2938 <neorv32_uart_puts>
    2508:	cf5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    250c:	fff50537          	lui	a0,0xfff50
    2510:	34c000ef          	jal	285c <neorv32_uart_available>
    2514:	ce0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2518:	000035b7          	lui	a1,0x3
    251c:	00858593          	addi	a1,a1,8 # 3008 <__fini_array_end+0x214>
    2520:	fff50537          	lui	a0,0xfff50
    2524:	414000ef          	jal	2938 <neorv32_uart_puts>
    2528:	cd5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    252c:	fff50537          	lui	a0,0xfff50
    2530:	32c000ef          	jal	285c <neorv32_uart_available>
    2534:	cc0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2538:	000035b7          	lui	a1,0x3
    253c:	ff458593          	addi	a1,a1,-12 # 2ff4 <__fini_array_end+0x200>
    2540:	fff50537          	lui	a0,0xfff50
    2544:	3f4000ef          	jal	2938 <neorv32_uart_puts>
    2548:	cb5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    254c:	fff50537          	lui	a0,0xfff50
    2550:	30c000ef          	jal	285c <neorv32_uart_available>
    2554:	ca0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2558:	000035b7          	lui	a1,0x3
    255c:	0cc58593          	addi	a1,a1,204 # 30cc <__fini_array_end+0x2d8>
    2560:	fff50537          	lui	a0,0xfff50
    2564:	3d4000ef          	jal	2938 <neorv32_uart_puts>
    2568:	c95ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    256c:	fff50537          	lui	a0,0xfff50
    2570:	2ec000ef          	jal	285c <neorv32_uart_available>
    2574:	c80504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2578:	000035b7          	lui	a1,0x3
    257c:	0bc58593          	addi	a1,a1,188 # 30bc <__fini_array_end+0x2c8>
    2580:	fff50537          	lui	a0,0xfff50
    2584:	3b4000ef          	jal	2938 <neorv32_uart_puts>
    2588:	c75ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    258c:	fff50537          	lui	a0,0xfff50
    2590:	2cc000ef          	jal	285c <neorv32_uart_available>
    2594:	c60504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2598:	000035b7          	lui	a1,0x3
    259c:	0ac58593          	addi	a1,a1,172 # 30ac <__fini_array_end+0x2b8>
    25a0:	fff50537          	lui	a0,0xfff50
    25a4:	394000ef          	jal	2938 <neorv32_uart_puts>
    25a8:	c55ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25ac:	fff50537          	lui	a0,0xfff50
    25b0:	2ac000ef          	jal	285c <neorv32_uart_available>
    25b4:	c40504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25b8:	000035b7          	lui	a1,0x3
    25bc:	09c58593          	addi	a1,a1,156 # 309c <__fini_array_end+0x2a8>
    25c0:	fff50537          	lui	a0,0xfff50
    25c4:	374000ef          	jal	2938 <neorv32_uart_puts>
    25c8:	c35ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25cc:	fff50537          	lui	a0,0xfff50
    25d0:	28c000ef          	jal	285c <neorv32_uart_available>
    25d4:	c20504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25d8:	000035b7          	lui	a1,0x3
    25dc:	08c58593          	addi	a1,a1,140 # 308c <__fini_array_end+0x298>
    25e0:	fff50537          	lui	a0,0xfff50
    25e4:	354000ef          	jal	2938 <neorv32_uart_puts>
    25e8:	c15ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    25ec:	fff50537          	lui	a0,0xfff50
    25f0:	26c000ef          	jal	285c <neorv32_uart_available>
    25f4:	c00504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    25f8:	000035b7          	lui	a1,0x3
    25fc:	07c58593          	addi	a1,a1,124 # 307c <__fini_array_end+0x288>
    2600:	fff50537          	lui	a0,0xfff50
    2604:	334000ef          	jal	2938 <neorv32_uart_puts>
    2608:	bf5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    260c:	fff50537          	lui	a0,0xfff50
    2610:	24c000ef          	jal	285c <neorv32_uart_available>
    2614:	be0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2618:	000035b7          	lui	a1,0x3
    261c:	06c58593          	addi	a1,a1,108 # 306c <__fini_array_end+0x278>
    2620:	fff50537          	lui	a0,0xfff50
    2624:	314000ef          	jal	2938 <neorv32_uart_puts>
    2628:	bd5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    262c:	fff50537          	lui	a0,0xfff50
    2630:	22c000ef          	jal	285c <neorv32_uart_available>
    2634:	bc0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2638:	000035b7          	lui	a1,0x3
    263c:	05c58593          	addi	a1,a1,92 # 305c <__fini_array_end+0x268>
    2640:	fff50537          	lui	a0,0xfff50
    2644:	2f4000ef          	jal	2938 <neorv32_uart_puts>
    2648:	bb5ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    264c:	fff50537          	lui	a0,0xfff50
    2650:	20c000ef          	jal	285c <neorv32_uart_available>
    2654:	ba0504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2658:	000035b7          	lui	a1,0x3
    265c:	04858593          	addi	a1,a1,72 # 3048 <__fini_array_end+0x254>
    2660:	fff50537          	lui	a0,0xfff50
    2664:	2d4000ef          	jal	2938 <neorv32_uart_puts>
    2668:	b95ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    266c:	fff50537          	lui	a0,0xfff50
    2670:	1ec000ef          	jal	285c <neorv32_uart_available>
    2674:	b80504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2678:	000035b7          	lui	a1,0x3
    267c:	03858593          	addi	a1,a1,56 # 3038 <__fini_array_end+0x244>
    2680:	fff50537          	lui	a0,0xfff50
    2684:	2b4000ef          	jal	2938 <neorv32_uart_puts>
    2688:	b75ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    268c:	fff50537          	lui	a0,0xfff50
    2690:	1cc000ef          	jal	285c <neorv32_uart_available>
    2694:	b60504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    2698:	000035b7          	lui	a1,0x3
    269c:	02858593          	addi	a1,a1,40 # 3028 <__fini_array_end+0x234>
    26a0:	fff50537          	lui	a0,0xfff50
    26a4:	294000ef          	jal	2938 <neorv32_uart_puts>
    26a8:	b55ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    26ac:	fff50537          	lui	a0,0xfff50
    26b0:	1ac000ef          	jal	285c <neorv32_uart_available>
    26b4:	b40504e3          	beqz	a0,21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    26b8:	000035b7          	lui	a1,0x3
    26bc:	fb058593          	addi	a1,a1,-80 # 2fb0 <__fini_array_end+0x1bc>
    26c0:	fff50537          	lui	a0,0xfff50
    26c4:	274000ef          	jal	2938 <neorv32_uart_puts>
    26c8:	b35ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    26cc:	03000593          	li	a1,48
    26d0:	fff50537          	lui	a0,0xfff50
    26d4:	250000ef          	jal	2924 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    26d8:	07800593          	li	a1,120
    26dc:	fff50537          	lui	a0,0xfff50
    26e0:	244000ef          	jal	2924 <neorv32_uart_putc>
    26e4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    26e8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    26ec:	009957b3          	srl	a5,s2,s1
    26f0:	00f7f793          	andi	a5,a5,15
    26f4:	00f107b3          	add	a5,sp,a5
    26f8:	00c7c583          	lbu	a1,12(a5)
    26fc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2700:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2704:	220000ef          	jal	2924 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2708:	ff3492e3          	bne	s1,s3,26ec <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    270c:	00100993          	li	s3,1
    2710:	af9ff06f          	j	2208 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    2714:	000035b7          	lui	a1,0x3
    2718:	11c58593          	addi	a1,a1,284 # 311c <__fini_array_end+0x328>
    271c:	fff50537          	lui	a0,0xfff50
    2720:	218000ef          	jal	2938 <neorv32_uart_puts>
    2724:	b35ff06f          	j	2258 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2728:	03000593          	li	a1,48
    272c:	fff50537          	lui	a0,0xfff50
    2730:	03512223          	sw	s5,36(sp)
    2734:	1f0000ef          	jal	2924 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2738:	07800593          	li	a1,120
    273c:	fff50537          	lui	a0,0xfff50
    2740:	1e4000ef          	jal	2924 <neorv32_uart_putc>
    2744:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    2748:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    274c:	009a57b3          	srl	a5,s4,s1
    2750:	00f7f793          	andi	a5,a5,15
    2754:	00f107b3          	add	a5,sp,a5
    2758:	00c7c583          	lbu	a1,12(a5)
    275c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2760:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2764:	1c0000ef          	jal	2924 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2768:	ff5492e3          	bne	s1,s5,274c <__neorv32_rte_panic_halt+0x41c>
    276c:	02412a83          	lw	s5,36(sp)
    2770:	addff06f          	j	224c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    2774:	000035b7          	lui	a1,0x3
    2778:	11458593          	addi	a1,a1,276 # 3114 <__fini_array_end+0x320>
    277c:	fff50537          	lui	a0,0xfff50
    2780:	1b8000ef          	jal	2938 <neorv32_uart_puts>
    2784:	a91ff06f          	j	2214 <__neorv32_rte_panic+0x1c8>
    2788:	000035b7          	lui	a1,0x3
    278c:	13c58593          	addi	a1,a1,316 # 313c <__fini_array_end+0x348>
    2790:	fff50537          	lui	a0,0xfff50
    2794:	1a4000ef          	jal	2938 <neorv32_uart_puts>
    2798:	b99ff06f          	j	2330 <__neorv32_rte_panic_halt>
    279c:	000035b7          	lui	a1,0x3
    27a0:	12458593          	addi	a1,a1,292 # 3124 <__fini_array_end+0x330>
    27a4:	fff50537          	lui	a0,0xfff50
    27a8:	190000ef          	jal	2938 <neorv32_uart_puts>
    27ac:	b69ff06f          	j	2314 <__neorv32_rte_panic+0x2c8>
    27b0:	000035b7          	lui	a1,0x3
    27b4:	10058593          	addi	a1,a1,256 # 3100 <__fini_array_end+0x30c>
    27b8:	fff50537          	lui	a0,0xfff50
    27bc:	17c000ef          	jal	2938 <neorv32_uart_puts>
    27c0:	9c1ff06f          	j	2180 <__neorv32_rte_panic+0x134>
    27c4:	000035b7          	lui	a1,0x3
    27c8:	eac58593          	addi	a1,a1,-340 # 2eac <__fini_array_end+0xb8>
    27cc:	fff50537          	lui	a0,0xfff50
    27d0:	168000ef          	jal	2938 <neorv32_uart_puts>
    27d4:	ba9ff06f          	j	237c <__neorv32_rte_panic_halt+0x4c>
    27d8:	000035b7          	lui	a1,0x3
    27dc:	ec858593          	addi	a1,a1,-312 # 2ec8 <__fini_array_end+0xd4>
    27e0:	fff50537          	lui	a0,0xfff50
    27e4:	154000ef          	jal	2938 <neorv32_uart_puts>
    27e8:	a15ff06f          	j	21fc <__neorv32_rte_panic+0x1b0>

000027ec <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    27ec:	000027b7          	lui	a5,0x2
    27f0:	80078793          	addi	a5,a5,-2048 # 1800 <main+0x680>
    27f4:	30079073          	csrw	mstatus,a5
    27f8:	00000793          	li	a5,0
    27fc:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2800:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    2804:	04079063          	bnez	a5,2844 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2808:	000025b7          	lui	a1,0x2
    280c:	80004637          	lui	a2,0x80004
    2810:	04c58593          	addi	a1,a1,76 # 204c <__neorv32_rte_panic>
    2814:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    2818:	00000713          	li	a4,0
    281c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2820:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2824:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2828:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    282c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2830:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2834:	00f607b3          	add	a5,a2,a5
    2838:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    283c:	00170713          	addi	a4,a4,1
    2840:	fea710e3          	bne	a4,a0,2820 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    2844:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    2848:	000027b7          	lui	a5,0x2
    284c:	f0078793          	addi	a5,a5,-256 # 1f00 <__neorv32_rte_core>
    2850:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2854:	30579073          	csrw	mtvec,a5
}
    2858:	00008067          	ret

0000285c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    285c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    2860:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    2864:	02e50463          	beq	a0,a4,288c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    2868:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    286c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    2870:	00e78463          	beq	a5,a4,2878 <neorv32_uart_available+0x1c>
  }
}
    2874:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    2878:	fffe07b7          	lui	a5,0xfffe0
    287c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2880:	020007b7          	lui	a5,0x2000
    2884:	00f57533          	and	a0,a0,a5
}
    2888:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    288c:	fffe07b7          	lui	a5,0xfffe0
    2890:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2894:	000207b7          	lui	a5,0x20
    2898:	00f57533          	and	a0,a0,a5
    289c:	00008067          	ret

000028a0 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    28a0:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    28a4:	fffe07b7          	lui	a5,0xfffe0
    28a8:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    28ac:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    28b0:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    28b4:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    28b8:	3ff00593          	li	a1,1023
    28bc:	00f5ea63          	bltu	a1,a5,28d0 <neorv32_uart_setup+0x30>
    28c0:	0300006f          	j	28f0 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    28c4:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    28c8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    28cc:	00f5fe63          	bgeu	a1,a5,28e8 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    28d0:	ffe68713          	addi	a4,a3,-2
    28d4:	ffd77713          	andi	a4,a4,-3
    28d8:	fe0706e3          	beqz	a4,28c4 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    28dc:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    28e0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    28e4:	fef5e6e3          	bltu	a1,a5,28d0 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    28e8:	00369693          	slli	a3,a3,0x3
    28ec:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    28f0:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    28f4:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    28f8:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    28fc:	3ff7f793          	andi	a5,a5,1023
    2900:	00d66633          	or	a2,a2,a3
    2904:	00679793          	slli	a5,a5,0x6
    2908:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    290c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2910:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2914:	00d50463          	beq	a0,a3,291c <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2918:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    291c:	00e52023          	sw	a4,0(a0)
}
    2920:	00008067          	ret

00002924 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2924:	00052783          	lw	a5,0(a0)
    2928:	00c79713          	slli	a4,a5,0xc
    292c:	fe075ce3          	bgez	a4,2924 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2930:	00b52223          	sw	a1,4(a0)
}
    2934:	00008067          	ret

00002938 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2938:	0005c683          	lbu	a3,0(a1)
    293c:	02068863          	beqz	a3,296c <neorv32_uart_puts+0x34>
    2940:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2944:	00d00813          	li	a6,13
    if (c == '\n') {
    2948:	00a00593          	li	a1,10
    294c:	02b68263          	beq	a3,a1,2970 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2950:	00052783          	lw	a5,0(a0)
    2954:	00c79713          	slli	a4,a5,0xc
    2958:	fe075ce3          	bgez	a4,2950 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    295c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    2960:	00064683          	lbu	a3,0(a2)
    2964:	00160613          	addi	a2,a2,1
    2968:	fe0692e3          	bnez	a3,294c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    296c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2970:	00052783          	lw	a5,0(a0)
    2974:	00c79713          	slli	a4,a5,0xc
    2978:	fe075ce3          	bgez	a4,2970 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    297c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2980:	fd1ff06f          	j	2950 <neorv32_uart_puts+0x18>

00002984 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2984:	fa010113          	addi	sp,sp,-96
    2988:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    298c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    2990:	00012e23          	sw	zero,28(sp)
    2994:	02012023          	sw	zero,32(sp)
    2998:	02012223          	sw	zero,36(sp)
    299c:	02012423          	sw	zero,40(sp)
    29a0:	02012623          	sw	zero,44(sp)
    29a4:	02012823          	sw	zero,48(sp)
    29a8:	02012a23          	sw	zero,52(sp)
    29ac:	02012c23          	sw	zero,56(sp)
    29b0:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    29b4:	0a070e63          	beqz	a4,2a70 <neorv32_uart_vprintf+0xec>
    29b8:	05212823          	sw	s2,80(sp)
    29bc:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    29c0:	00003937          	lui	s2,0x3
      switch (c) {
    29c4:	000039b7          	lui	s3,0x3
    29c8:	04812c23          	sw	s0,88(sp)
    29cc:	04912a23          	sw	s1,84(sp)
    29d0:	05412423          	sw	s4,72(sp)
    29d4:	00060813          	mv	a6,a2
    29d8:	05512223          	sw	s5,68(sp)
    29dc:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    29e0:	29990913          	addi	s2,s2,665 # 3299 <_ctype_+0x1>
      switch (c) {
    29e4:	24098993          	addi	s3,s3,576 # 3240 <__fini_array_end+0x44c>
  while ((c = *format++)) {
    29e8:	00158613          	addi	a2,a1,1
    if (c == '%') {
    29ec:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    29f0:	00a00a13          	li	s4,10
    if (c == '%') {
    29f4:	0c971063          	bne	a4,s1,2ab4 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    29f8:	0015c783          	lbu	a5,1(a1)
    29fc:	00100693          	li	a3,1
    2a00:	00258a93          	addi	s5,a1,2
    2a04:	01278733          	add	a4,a5,s2
    2a08:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2a0c:	00377713          	andi	a4,a4,3
    2a10:	0cd70063          	beq	a4,a3,2ad0 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    2a14:	02978063          	beq	a5,s1,2a34 <neorv32_uart_vprintf+0xb0>
    2a18:	f9d78713          	addi	a4,a5,-99
    2a1c:	01500693          	li	a3,21
    2a20:	04e6ee63          	bltu	a3,a4,2a7c <neorv32_uart_vprintf+0xf8>
    2a24:	00271713          	slli	a4,a4,0x2
    2a28:	01370733          	add	a4,a4,s3
    2a2c:	00072703          	lw	a4,0(a4)
    2a30:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a34:	00042783          	lw	a5,0(s0)
    2a38:	00c79713          	slli	a4,a5,0xc
    2a3c:	fe075ce3          	bgez	a4,2a34 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a40:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    2a44:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a48:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    2a4c:	0005c703          	lbu	a4,0(a1)
    2a50:	00158613          	addi	a2,a1,1
    2a54:	fa0710e3          	bnez	a4,29f4 <neorv32_uart_vprintf+0x70>
    2a58:	05812403          	lw	s0,88(sp)
    2a5c:	05412483          	lw	s1,84(sp)
    2a60:	05012903          	lw	s2,80(sp)
    2a64:	04c12983          	lw	s3,76(sp)
    2a68:	04812a03          	lw	s4,72(sp)
    2a6c:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2a70:	05c12083          	lw	ra,92(sp)
    2a74:	06010113          	addi	sp,sp,96
    2a78:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a7c:	00042703          	lw	a4,0(s0)
    2a80:	00c71693          	slli	a3,a4,0xc
    2a84:	fe06dce3          	bgez	a3,2a7c <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a88:	02500713          	li	a4,37
    2a8c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2a90:	00042703          	lw	a4,0(s0)
    2a94:	00c71693          	slli	a3,a4,0xc
    2a98:	fe06dce3          	bgez	a3,2a90 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2a9c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2aa0:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    2aa4:	0005c703          	lbu	a4,0(a1)
    2aa8:	00158613          	addi	a2,a1,1
    2aac:	fa0706e3          	beqz	a4,2a58 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    2ab0:	f49704e3          	beq	a4,s1,29f8 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    2ab4:	25470263          	beq	a4,s4,2cf8 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ab8:	00042783          	lw	a5,0(s0)
    2abc:	00c79693          	slli	a3,a5,0xc
    2ac0:	fe06dce3          	bgez	a3,2ab8 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2ac4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2ac8:	00060593          	mv	a1,a2
    2acc:	fd9ff06f          	j	2aa4 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    2ad0:	02078793          	addi	a5,a5,32
      switch (c) {
    2ad4:	0ff7f793          	zext.b	a5,a5
    2ad8:	f3dff06f          	j	2a14 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2adc:	00082583          	lw	a1,0(a6)
    2ae0:	00480893          	addi	a7,a6,4
    2ae4:	01000613          	li	a2,16
    2ae8:	01c10513          	addi	a0,sp,28
    2aec:	01112623          	sw	a7,12(sp)
    2af0:	b64ff0ef          	jal	1e54 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2af4:	01c10513          	addi	a0,sp,28
    2af8:	270000ef          	jal	2d68 <strlen>
          while (i--) { // add leading zeros
    2afc:	00800793          	li	a5,8
    2b00:	00c12883          	lw	a7,12(sp)
    2b04:	02f50663          	beq	a0,a5,2b30 <neorv32_uart_vprintf+0x1ac>
    2b08:	00700693          	li	a3,7
    2b0c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b10:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2b14:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b18:	00042783          	lw	a5,0(s0)
    2b1c:	00c79713          	slli	a4,a5,0xc
    2b20:	fe075ce3          	bgez	a4,2b18 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b24:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2b28:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2b2c:	fec696e3          	bne	a3,a2,2b18 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    2b30:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2b34:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2b38:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2b3c:	f60684e3          	beqz	a3,2aa4 <neorv32_uart_vprintf+0x120>
    2b40:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    2b44:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b48:	00d00513          	li	a0,13
    if (c == '\n') {
    2b4c:	02b68663          	beq	a3,a1,2b78 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b50:	00042783          	lw	a5,0(s0)
    2b54:	00c79713          	slli	a4,a5,0xc
    2b58:	fe075ce3          	bgez	a4,2b50 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    2b5c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b60:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2b64:	fff64683          	lbu	a3,-1(a2)
    2b68:	fe0692e3          	bnez	a3,2b4c <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2b6c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2b70:	000a8593          	mv	a1,s5
    2b74:	f31ff06f          	j	2aa4 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b78:	00042783          	lw	a5,0(s0)
    2b7c:	00c79713          	slli	a4,a5,0xc
    2b80:	fe075ce3          	bgez	a4,2b78 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2b84:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2b88:	fc9ff06f          	j	2b50 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    2b8c:	00082583          	lw	a1,0(a6)
    2b90:	00480893          	addi	a7,a6,4
          if (n < 0) {
    2b94:	1605ce63          	bltz	a1,2d10 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2b98:	00a00613          	li	a2,10
    2b9c:	01c10513          	addi	a0,sp,28
    2ba0:	01112623          	sw	a7,12(sp)
    2ba4:	ab0ff0ef          	jal	1e54 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    2ba8:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2bac:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2bb0:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    2bb4:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2bb8:	ee0686e3          	beqz	a3,2aa4 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2bbc:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2bc0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2bc4:	00d00513          	li	a0,13
    if (c == '\n') {
    2bc8:	02b68263          	beq	a3,a1,2bec <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bcc:	00042783          	lw	a5,0(s0)
    2bd0:	00c79713          	slli	a4,a5,0xc
    2bd4:	fe075ce3          	bgez	a4,2bcc <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    2bd8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2bdc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2be0:	fff64683          	lbu	a3,-1(a2)
    2be4:	f80684e3          	beqz	a3,2b6c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2be8:	feb692e3          	bne	a3,a1,2bcc <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bec:	00042783          	lw	a5,0(s0)
    2bf0:	00c79713          	slli	a4,a5,0xc
    2bf4:	fe075ce3          	bgez	a4,2bec <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2bf8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2bfc:	fd1ff06f          	j	2bcc <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2c00:	00082683          	lw	a3,0(a6)
    2c04:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c08:	00042783          	lw	a5,0(s0)
    2c0c:	00c79713          	slli	a4,a5,0xc
    2c10:	fe075ce3          	bgez	a4,2c08 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c14:	0ff6f793          	zext.b	a5,a3
    2c18:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2c1c:	000a8593          	mv	a1,s5
          break;
    2c20:	e85ff06f          	j	2aa4 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2c24:	00082583          	lw	a1,0(a6)
    2c28:	00480893          	addi	a7,a6,4
    2c2c:	00a00613          	li	a2,10
    2c30:	01c10513          	addi	a0,sp,28
    2c34:	01112623          	sw	a7,12(sp)
    2c38:	a1cff0ef          	jal	1e54 <neorv32_aux_itoa>
    2c3c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2c40:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2c44:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2c48:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2c4c:	e4068ce3          	beqz	a3,2aa4 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2c50:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2c54:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c58:	00d00513          	li	a0,13
    if (c == '\n') {
    2c5c:	02b68263          	beq	a3,a1,2c80 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c60:	00042783          	lw	a5,0(s0)
    2c64:	00c79713          	slli	a4,a5,0xc
    2c68:	fe075ce3          	bgez	a4,2c60 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    2c6c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c70:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2c74:	fff64683          	lbu	a3,-1(a2)
    2c78:	ee068ae3          	beqz	a3,2b6c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2c7c:	feb692e3          	bne	a3,a1,2c60 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c80:	00042783          	lw	a5,0(s0)
    2c84:	00c79713          	slli	a4,a5,0xc
    2c88:	fe075ce3          	bgez	a4,2c80 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2c8c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2c90:	fd1ff06f          	j	2c60 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2c94:	00082783          	lw	a5,0(a6)
    2c98:	00480513          	addi	a0,a6,4
    2c9c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2ca0:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2ca4:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2ca8:	de068ee3          	beqz	a3,2aa4 <neorv32_uart_vprintf+0x120>
    2cac:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2cb0:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2cb4:	00d00813          	li	a6,13
    if (c == '\n') {
    2cb8:	02b68663          	beq	a3,a1,2ce4 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2cbc:	00042783          	lw	a5,0(s0)
    2cc0:	00c79713          	slli	a4,a5,0xc
    2cc4:	fe075ce3          	bgez	a4,2cbc <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2cc8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2ccc:	00064683          	lbu	a3,0(a2)
    2cd0:	00160613          	addi	a2,a2,1
    2cd4:	fe0692e3          	bnez	a3,2cb8 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2cd8:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2cdc:	000a8593          	mv	a1,s5
    2ce0:	dc5ff06f          	j	2aa4 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2ce4:	00042783          	lw	a5,0(s0)
    2ce8:	00c79713          	slli	a4,a5,0xc
    2cec:	fe075ce3          	bgez	a4,2ce4 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2cf0:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2cf4:	fc9ff06f          	j	2cbc <neorv32_uart_vprintf+0x338>
    2cf8:	00042783          	lw	a5,0(s0)
    2cfc:	00c79693          	slli	a3,a5,0xc
    2d00:	fe06dce3          	bgez	a3,2cf8 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d04:	00d00793          	li	a5,13
    2d08:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d0c:	dadff06f          	j	2ab8 <neorv32_uart_vprintf+0x134>
            n = -n;
    2d10:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2d14:	00042783          	lw	a5,0(s0)
    2d18:	00c79713          	slli	a4,a5,0xc
    2d1c:	fe075ce3          	bgez	a4,2d14 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2d20:	02d00793          	li	a5,45
    2d24:	00f42223          	sw	a5,4(s0)
    2d28:	e71ff06f          	j	2b98 <neorv32_uart_vprintf+0x214>

00002d2c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2d2c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2d30:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2d34:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2d38:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2d3c:	00112e23          	sw	ra,28(sp)
    2d40:	02d12623          	sw	a3,44(sp)
    2d44:	02e12823          	sw	a4,48(sp)
    2d48:	02f12a23          	sw	a5,52(sp)
    2d4c:	03012c23          	sw	a6,56(sp)
    2d50:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2d54:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2d58:	c2dff0ef          	jal	2984 <neorv32_uart_vprintf>
  va_end(args);
}
    2d5c:	01c12083          	lw	ra,28(sp)
    2d60:	04010113          	addi	sp,sp,64
    2d64:	00008067          	ret

00002d68 <strlen>:
    2d68:	00357793          	andi	a5,a0,3
    2d6c:	00050713          	mv	a4,a0
    2d70:	04079c63          	bnez	a5,2dc8 <strlen+0x60>
    2d74:	7f7f86b7          	lui	a3,0x7f7f8
    2d78:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2d7c:	fff00593          	li	a1,-1
    2d80:	00072603          	lw	a2,0(a4)
    2d84:	00470713          	addi	a4,a4,4
    2d88:	00d677b3          	and	a5,a2,a3
    2d8c:	00d787b3          	add	a5,a5,a3
    2d90:	00c7e7b3          	or	a5,a5,a2
    2d94:	00d7e7b3          	or	a5,a5,a3
    2d98:	feb784e3          	beq	a5,a1,2d80 <strlen+0x18>
    2d9c:	ffc74683          	lbu	a3,-4(a4)
    2da0:	40a707b3          	sub	a5,a4,a0
    2da4:	04068463          	beqz	a3,2dec <strlen+0x84>
    2da8:	ffd74683          	lbu	a3,-3(a4)
    2dac:	02068c63          	beqz	a3,2de4 <strlen+0x7c>
    2db0:	ffe74503          	lbu	a0,-2(a4)
    2db4:	00a03533          	snez	a0,a0
    2db8:	00f50533          	add	a0,a0,a5
    2dbc:	ffe50513          	addi	a0,a0,-2
    2dc0:	00008067          	ret
    2dc4:	fa0688e3          	beqz	a3,2d74 <strlen+0xc>
    2dc8:	00074783          	lbu	a5,0(a4)
    2dcc:	00170713          	addi	a4,a4,1
    2dd0:	00377693          	andi	a3,a4,3
    2dd4:	fe0798e3          	bnez	a5,2dc4 <strlen+0x5c>
    2dd8:	40a70733          	sub	a4,a4,a0
    2ddc:	fff70513          	addi	a0,a4,-1
    2de0:	00008067          	ret
    2de4:	ffd78513          	addi	a0,a5,-3
    2de8:	00008067          	ret
    2dec:	ffc78513          	addi	a0,a5,-4
    2df0:	00008067          	ret
