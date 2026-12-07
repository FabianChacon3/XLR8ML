
C:\Users\Fabia\AppData\Local\Temp\opencode\afib-vec-baseline\afib-scratchpad-9810b7b2c0\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x5c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	ac038393          	addi	t2,t2,-1344 # 2af4 <__crt0_copy_data_src_begin>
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
     124:	42c40413          	addi	s0,s0,1068 # 254c <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	42448493          	addi	s1,s1,1060 # 254c <__fini_array_end>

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
     148:	cbc60613          	addi	a2,a2,-836 # e00 <main>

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
     184:	3cc40413          	addi	s0,s0,972 # 254c <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	3c448493          	addi	s1,s1,964 # 254c <__fini_array_end>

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
    for (uint32_t i = 0; i < words; ++i)
     1c0:	02060063          	beqz	a2,1e0 <copy_words+0x20>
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
     1dc:	fee598e3          	bne	a1,a4,1cc <copy_words+0xc>
}
     1e0:	00008067          	ret

000001e4 <pool_2ch_hw.constprop.0>:
}

static void pool_2ch_hw(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
                        uint32_t len_in, uint32_t stride, uint32_t reg_out) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    if (stride == 2U) {
     1e4:	00200793          	li	a5,2
        regs[REG_VEC_PCFG] = 1U;
     1e8:	f0000337          	lui	t1,0xf0000
    if (stride == 2U) {
     1ec:	08f68463          	beq	a3,a5,274 <pool_2ch_hw.constprop.0+0x90>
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
     200:	040e0063          	beqz	t3,240 <pool_2ch_hw.constprop.0+0x5c>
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
     23c:	ff0e10e3          	bne	t3,a6,21c <pool_2ch_hw.constprop.0+0x38>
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
     280:	04088263          	beqz	a7,2c4 <pool_2ch_hw.constprop.0+0xe0>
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
     2c0:	ff1790e3          	bne	a5,a7,2a0 <pool_2ch_hw.constprop.0+0xbc>
        if (len_in & 1U) {
     2c4:	00167793          	andi	a5,a2,1
     2c8:	fa0784e3          	beqz	a5,270 <pool_2ch_hw.constprop.0+0x8c>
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

00000310 <preact_relu_hw.constprop.0>:
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
     310:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
     314:	0006a783          	lw	a5,0(a3)
     318:	f0000e37          	lui	t3,0xf0000
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
     31c:	80000737          	lui	a4,0x80000
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
     320:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
     324:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
     328:	00072783          	lw	a5,0(a4)
     32c:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     330:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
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
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
     354:	0046a303          	lw	t1,4(a3)
     358:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
     35c:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
     360:	40682223          	sw	t1,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
     364:	00472303          	lw	t1,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     368:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c]  = (uint32_t)q_mult[c];
     36c:	4466a223          	sw	t1,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     370:	0047a783          	lw	a5,4(a5)
        regs[REG_QBIAS + c]  = (uint32_t)q_bias[c];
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
     38c:	06078463          	beqz	a5,3f4 <preact_relu_hw.constprop.0+0xe4>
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
     3b8:	fef894e3          	bne	a7,a5,3a0 <preact_relu_hw.constprop.0+0x90>
    if (rem) {
     3bc:	020e0a63          	beqz	t3,3f0 <preact_relu_hw.constprop.0+0xe0>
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
     3e0:	00060863          	beqz	a2,3f0 <preact_relu_hw.constprop.0+0xe0>
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     3e4:	00875713          	srli	a4,a4,0x8
     3e8:	00e780a3          	sb	a4,1(a5)
}
     3ec:	00008067          	ret
     3f0:	00008067          	ret
    if (rem) {
     3f4:	fe0e0ee3          	beqz	t3,3f0 <preact_relu_hw.constprop.0+0xe0>
        regs[REG_VEC_PREACT] = in->words[full_words];
     3f8:	00052703          	lw	a4,0(a0)
     3fc:	00058793          	mv	a5,a1
     400:	10e32a23          	sw	a4,276(t1)
        const uint32_t v = regs[REG_VEC_PREACT];
     404:	11432703          	lw	a4,276(t1)
            out->bytes[(full_words << 2) + b] = (int8_t)(v >> (8U * b));
     408:	00e58023          	sb	a4,0(a1)
        for (uint32_t b = 0; b < rem; ++b)
     40c:	fd9ff06f          	j	3e4 <preact_relu_hw.constprop.0+0xd4>

00000410 <conv1d_sw.constprop.0>:
    const uint32_t shift = q_shift[ch];
     410:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) void conv1d_sw(
     414:	fb010113          	addi	sp,sp,-80
    const uint32_t shift = q_shift[ch];
     418:	00078793          	mv	a5,a5
static __attribute__((noinline)) void conv1d_sw(
     41c:	05312023          	sw	s3,64(sp)
     420:	03412e23          	sw	s4,60(sp)
    const uint32_t shift = q_shift[ch];
     424:	0047a983          	lw	s3,4(a5) # 80000004 <q_shift+0x4>
     428:	0007aa03          	lw	s4,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     42c:	00100793          	li	a5,1
     430:	014792b3          	sll	t0,a5,s4
     434:	013797b3          	sll	a5,a5,s3
     438:	fff78e93          	addi	t4,a5,-1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     43c:	800007b7          	lui	a5,0x80000
     440:	02978793          	addi	a5,a5,41 # 80000029 <w_buf+0x5>
     444:	00f12023          	sw	a5,0(sp)
     448:	800007b7          	lui	a5,0x80000
     44c:	02a78793          	addi	a5,a5,42 # 8000002a <w_buf+0x6>
     450:	00f12223          	sw	a5,4(sp)
     454:	800007b7          	lui	a5,0x80000
     458:	02b78793          	addi	a5,a5,43 # 8000002b <w_buf+0x7>
     45c:	00f12423          	sw	a5,8(sp)
     460:	800007b7          	lui	a5,0x80000
     464:	02c78793          	addi	a5,a5,44 # 8000002c <w_buf+0x8>
     468:	00f12623          	sw	a5,12(sp)
     46c:	800007b7          	lui	a5,0x80000
     470:	02d78793          	addi	a5,a5,45 # 8000002d <w_buf+0x9>
     474:	00f12823          	sw	a5,16(sp)
     478:	800007b7          	lui	a5,0x80000
     47c:	02e78793          	addi	a5,a5,46 # 8000002e <w_buf+0xa>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     480:	80000737          	lui	a4,0x80000
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     484:	00f12a23          	sw	a5,20(sp)
     488:	800007b7          	lui	a5,0x80000
    const int32_t corrected = raw + q_bias[ch];
     48c:	81818693          	addi	a3,gp,-2024 # 80000018 <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
     490:	00c70713          	addi	a4,a4,12 # 8000000c <q_mult>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     494:	02f78793          	addi	a5,a5,47 # 8000002f <w_buf+0xb>
static __attribute__((noinline)) void conv1d_sw(
     498:	03812623          	sw	s8,44(sp)
     49c:	03912423          	sw	s9,40(sp)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4a0:	00f12c23          	sw	a5,24(sp)
    const int32_t corrected = raw + q_bias[ch];
     4a4:	0006ac83          	lw	s9,0(a3)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4a8:	800007b7          	lui	a5,0x80000
    const int64_t product = (int64_t)corrected * q_mult[ch];
     4ac:	00072f83          	lw	t6,0(a4)
    const int32_t corrected = raw + q_bias[ch];
     4b0:	0046ac03          	lw	s8,4(a3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     4b4:	00472f03          	lw	t5,4(a4)
static __attribute__((noinline)) void conv1d_sw(
     4b8:	04812623          	sw	s0,76(sp)
     4bc:	04912423          	sw	s1,72(sp)
     4c0:	05212223          	sw	s2,68(sp)
     4c4:	03512c23          	sw	s5,56(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     4c8:	fff28293          	addi	t0,t0,-1
     4cc:	800018b7          	lui	a7,0x80001
     4d0:	80003837          	lui	a6,0x80003
     4d4:	80000937          	lui	s2,0x80000
     4d8:	800004b7          	lui	s1,0x80000
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     4dc:	80000437          	lui	s0,0x80000
     4e0:	800003b7          	lui	t2,0x80000
     4e4:	80000ab7          	lui	s5,0x80000
     4e8:	03078793          	addi	a5,a5,48 # 80000030 <w_buf+0xc>
static __attribute__((noinline)) void conv1d_sw(
     4ec:	03612a23          	sw	s6,52(sp)
     4f0:	03712823          	sw	s7,48(sp)
     4f4:	03a12223          	sw	s10,36(sp)
     4f8:	03b12023          	sw	s11,32(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     4fc:	0012db93          	srli	s7,t0,0x1
     500:	001edb13          	srli	s6,t4,0x1
     504:	c2c88893          	addi	a7,a7,-980 # 80000c2c <buf_skip>
     508:	ff900613          	li	a2,-7
     50c:	c3480813          	addi	a6,a6,-972 # 80002c34 <buf0>
     510:	02490913          	addi	s2,s2,36 # 80000024 <w_buf>
     514:	02548493          	addi	s1,s1,37 # 80000025 <w_buf+0x1>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     518:	02640413          	addi	s0,s0,38 # 80000026 <w_buf+0x2>
     51c:	02738393          	addi	t2,t2,39 # 80000027 <w_buf+0x3>
     520:	028a8a93          	addi	s5,s5,40 # 80000028 <w_buf+0x4>
     524:	00f12e23          	sw	a5,28(sp)
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     528:	40c00533          	neg	a0,a2
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     52c:	01000313          	li	t1,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     530:	02064263          	bltz	a2,554 <conv1d_sw.constprop.0+0x144>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     534:	00760793          	addi	a5,a2,7
     538:	7f800713          	li	a4,2040
     53c:	00000513          	li	a0,0
     540:	01000313          	li	t1,16
     544:	00f77863          	bgeu	a4,a5,554 <conv1d_sw.constprop.0+0x144>
     548:	00001337          	lui	t1,0x1
     54c:	80130313          	addi	t1,t1,-2047 # 801 <conv1d_sw.constprop.0+0x3f1>
     550:	40c30333          	sub	t1,t1,a2
            const int8_t *w_ptr = w + tap * c_in * c_out;
     554:	00151693          	slli	a3,a0,0x1
                const int32_t a = in_ptr[ic];
     558:	00a607b3          	add	a5,a2,a0
     55c:	00f807b3          	add	a5,a6,a5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     560:	00d485b3          	add	a1,s1,a3
     564:	00d90733          	add	a4,s2,a3
                const int32_t a = in_ptr[ic];
     568:	00078e03          	lb	t3,0(a5)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     56c:	00070703          	lb	a4,0(a4)
     570:	00058783          	lb	a5,0(a1)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     574:	00150593          	addi	a1,a0,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     578:	03c70733          	mul	a4,a4,t3
     57c:	03c787b3          	mul	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     580:	3c65f463          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                const int32_t a = in_ptr[ic];
     584:	00b605b3          	add	a1,a2,a1
     588:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     58c:	00868d33          	add	s10,a3,s0
     590:	00768e33          	add	t3,a3,t2
                const int32_t a = in_ptr[ic];
     594:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     598:	000d0d03          	lb	s10,0(s10)
     59c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5a0:	00250593          	addi	a1,a0,2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5a4:	03bd0d33          	mul	s10,s10,s11
     5a8:	03be0e33          	mul	t3,t3,s11
     5ac:	01a70733          	add	a4,a4,s10
     5b0:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5b4:	3865fa63          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5b8:	00012e03          	lw	t3,0(sp)
                const int32_t a = in_ptr[ic];
     5bc:	00b605b3          	add	a1,a2,a1
     5c0:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5c4:	01568d33          	add	s10,a3,s5
     5c8:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     5cc:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5d0:	000d0d03          	lb	s10,0(s10)
     5d4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5d8:	00350593          	addi	a1,a0,3
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5dc:	03bd0d33          	mul	s10,s10,s11
     5e0:	03be0e33          	mul	t3,t3,s11
     5e4:	01a70733          	add	a4,a4,s10
     5e8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     5ec:	3465fe63          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5f0:	00412e03          	lw	t3,4(sp)
                const int32_t a = in_ptr[ic];
     5f4:	00b605b3          	add	a1,a2,a1
     5f8:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     5fc:	01c68d33          	add	s10,a3,t3
     600:	00812e03          	lw	t3,8(sp)
                const int32_t a = in_ptr[ic];
     604:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     608:	000d0d03          	lb	s10,0(s10)
     60c:	01c68e33          	add	t3,a3,t3
     610:	000e0e03          	lb	t3,0(t3)
     614:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     618:	00450593          	addi	a1,a0,4
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     61c:	03be0e33          	mul	t3,t3,s11
     620:	01a70733          	add	a4,a4,s10
     624:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     628:	3265f063          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     62c:	00c12e03          	lw	t3,12(sp)
                const int32_t a = in_ptr[ic];
     630:	00b605b3          	add	a1,a2,a1
     634:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     638:	01c68d33          	add	s10,a3,t3
     63c:	01012e03          	lw	t3,16(sp)
                const int32_t a = in_ptr[ic];
     640:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     644:	000d0d03          	lb	s10,0(s10)
     648:	01c68e33          	add	t3,a3,t3
     64c:	000e0e03          	lb	t3,0(t3)
     650:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     654:	00550593          	addi	a1,a0,5
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     658:	03be0e33          	mul	t3,t3,s11
     65c:	01a70733          	add	a4,a4,s10
     660:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     664:	2e65f263          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     668:	01412e03          	lw	t3,20(sp)
                const int32_t a = in_ptr[ic];
     66c:	00b605b3          	add	a1,a2,a1
     670:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     674:	01c68d33          	add	s10,a3,t3
     678:	01812e03          	lw	t3,24(sp)
                const int32_t a = in_ptr[ic];
     67c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     680:	000d0d03          	lb	s10,0(s10)
     684:	01c68e33          	add	t3,a3,t3
     688:	000e0e03          	lb	t3,0(t3)
     68c:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     690:	00650593          	addi	a1,a0,6
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     694:	03be0e33          	mul	t3,t3,s11
     698:	01a70733          	add	a4,a4,s10
     69c:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6a0:	2a65f463          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6a4:	01c12e03          	lw	t3,28(sp)
                const int32_t a = in_ptr[ic];
     6a8:	00b605b3          	add	a1,a2,a1
     6ac:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6b0:	01c68d33          	add	s10,a3,t3
     6b4:	80000e37          	lui	t3,0x80000
     6b8:	031e0e13          	addi	t3,t3,49 # 80000031 <w_buf+0xd>
     6bc:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     6c0:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6c4:	000d0d03          	lb	s10,0(s10)
     6c8:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6cc:	00750593          	addi	a1,a0,7
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6d0:	03bd0d33          	mul	s10,s10,s11
     6d4:	03be0e33          	mul	t3,t3,s11
     6d8:	01a70733          	add	a4,a4,s10
     6dc:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6e0:	2665f463          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6e4:	80000d37          	lui	s10,0x80000
     6e8:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     6ec:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6f0:	032d0d13          	addi	s10,s10,50 # 80000032 <w_buf+0xe>
     6f4:	033e0e13          	addi	t3,t3,51 # 80000033 <w_buf+0xf>
                const int32_t a = in_ptr[ic];
     6f8:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     6fc:	01a68d33          	add	s10,a3,s10
     700:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     704:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     708:	000d0d03          	lb	s10,0(s10)
     70c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     710:	00850593          	addi	a1,a0,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     714:	03bd0d33          	mul	s10,s10,s11
     718:	03be0e33          	mul	t3,t3,s11
     71c:	01a70733          	add	a4,a4,s10
     720:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     724:	2265f263          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     728:	80000d37          	lui	s10,0x80000
     72c:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     730:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     734:	034d0d13          	addi	s10,s10,52 # 80000034 <w_buf+0x10>
     738:	035e0e13          	addi	t3,t3,53 # 80000035 <w_buf+0x11>
                const int32_t a = in_ptr[ic];
     73c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     740:	01a68d33          	add	s10,a3,s10
     744:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     748:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     74c:	000d0d03          	lb	s10,0(s10)
     750:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     754:	00950593          	addi	a1,a0,9
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     758:	03bd0d33          	mul	s10,s10,s11
     75c:	03be0e33          	mul	t3,t3,s11
     760:	01a70733          	add	a4,a4,s10
     764:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     768:	1e65f063          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     76c:	80000d37          	lui	s10,0x80000
     770:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     774:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     778:	036d0d13          	addi	s10,s10,54 # 80000036 <w_buf+0x12>
     77c:	037e0e13          	addi	t3,t3,55 # 80000037 <w_buf+0x13>
                const int32_t a = in_ptr[ic];
     780:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     784:	01a68d33          	add	s10,a3,s10
     788:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     78c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     790:	000d0d03          	lb	s10,0(s10)
     794:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     798:	00a50593          	addi	a1,a0,10
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     79c:	03bd0d33          	mul	s10,s10,s11
     7a0:	03be0e33          	mul	t3,t3,s11
     7a4:	01a70733          	add	a4,a4,s10
     7a8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7ac:	1865fe63          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7b0:	80000d37          	lui	s10,0x80000
     7b4:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     7b8:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7bc:	038d0d13          	addi	s10,s10,56 # 80000038 <w_buf+0x14>
     7c0:	039e0e13          	addi	t3,t3,57 # 80000039 <w_buf+0x15>
                const int32_t a = in_ptr[ic];
     7c4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7c8:	01a68d33          	add	s10,a3,s10
     7cc:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     7d0:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7d4:	000d0d03          	lb	s10,0(s10)
     7d8:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7dc:	00b50593          	addi	a1,a0,11
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7e0:	03bd0d33          	mul	s10,s10,s11
     7e4:	03be0e33          	mul	t3,t3,s11
     7e8:	01a70733          	add	a4,a4,s10
     7ec:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     7f0:	1465fc63          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     7f4:	80000d37          	lui	s10,0x80000
     7f8:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     7fc:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     800:	03ad0d13          	addi	s10,s10,58 # 8000003a <w_buf+0x16>
     804:	03be0e13          	addi	t3,t3,59 # 8000003b <w_buf+0x17>
                const int32_t a = in_ptr[ic];
     808:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     80c:	01a68d33          	add	s10,a3,s10
     810:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     814:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     818:	000d0d03          	lb	s10,0(s10)
     81c:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     820:	00c50593          	addi	a1,a0,12
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     824:	03bd0d33          	mul	s10,s10,s11
     828:	03be0e33          	mul	t3,t3,s11
     82c:	01a70733          	add	a4,a4,s10
     830:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     834:	1065fa63          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     838:	80000d37          	lui	s10,0x80000
     83c:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     840:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     844:	03cd0d13          	addi	s10,s10,60 # 8000003c <w_buf+0x18>
     848:	03de0e13          	addi	t3,t3,61 # 8000003d <w_buf+0x19>
                const int32_t a = in_ptr[ic];
     84c:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     850:	01a68d33          	add	s10,a3,s10
     854:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     858:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     85c:	000d0d03          	lb	s10,0(s10)
     860:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     864:	00d50593          	addi	a1,a0,13
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     868:	03bd0d33          	mul	s10,s10,s11
     86c:	03be0e33          	mul	t3,t3,s11
     870:	01a70733          	add	a4,a4,s10
     874:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     878:	0c65f863          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     87c:	80000d37          	lui	s10,0x80000
     880:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     884:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     888:	03ed0d13          	addi	s10,s10,62 # 8000003e <w_buf+0x1a>
     88c:	03fe0e13          	addi	t3,t3,63 # 8000003f <w_buf+0x1b>
                const int32_t a = in_ptr[ic];
     890:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     894:	01a68d33          	add	s10,a3,s10
     898:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     89c:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8a0:	000d0d03          	lb	s10,0(s10)
     8a4:	000e0e03          	lb	t3,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     8a8:	00e50593          	addi	a1,a0,14
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8ac:	03bd0d33          	mul	s10,s10,s11
     8b0:	03be0e33          	mul	t3,t3,s11
     8b4:	01a70733          	add	a4,a4,s10
     8b8:	01c787b3          	add	a5,a5,t3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     8bc:	0865f663          	bgeu	a1,t1,948 <conv1d_sw.constprop.0+0x538>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8c0:	80000d37          	lui	s10,0x80000
     8c4:	80000e37          	lui	t3,0x80000
                const int32_t a = in_ptr[ic];
     8c8:	00b605b3          	add	a1,a2,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8cc:	040d0d13          	addi	s10,s10,64 # 80000040 <w_buf+0x1c>
     8d0:	041e0e13          	addi	t3,t3,65 # 80000041 <w_buf+0x1d>
                const int32_t a = in_ptr[ic];
     8d4:	00b805b3          	add	a1,a6,a1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8d8:	01a68d33          	add	s10,a3,s10
     8dc:	01c68e33          	add	t3,a3,t3
                const int32_t a = in_ptr[ic];
     8e0:	00058d83          	lb	s11,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8e4:	000d0d03          	lb	s10,0(s10)
     8e8:	000e0583          	lb	a1,0(t3)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     8ec:	00a03533          	snez	a0,a0
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8f0:	03bd0d33          	mul	s10,s10,s11
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     8f4:	00f50513          	addi	a0,a0,15
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8f8:	03b585b3          	mul	a1,a1,s11
     8fc:	01a70733          	add	a4,a4,s10
     900:	00b787b3          	add	a5,a5,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     904:	04657263          	bgeu	a0,t1,948 <conv1d_sw.constprop.0+0x538>
                const int32_t a = in_ptr[ic];
     908:	80003537          	lui	a0,0x80003
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     90c:	800005b7          	lui	a1,0x80000
     910:	80000337          	lui	t1,0x80000
                const int32_t a = in_ptr[ic];
     914:	c4350513          	addi	a0,a0,-957 # 80002c43 <buf0+0xf>
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     918:	04258593          	addi	a1,a1,66 # 80000042 <w_buf+0x1e>
     91c:	04330313          	addi	t1,t1,67 # 80000043 <w_buf+0x1f>
     920:	00b685b3          	add	a1,a3,a1
                const int32_t a = in_ptr[ic];
     924:	00c50533          	add	a0,a0,a2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     928:	006686b3          	add	a3,a3,t1
                const int32_t a = in_ptr[ic];
     92c:	00050503          	lb	a0,0(a0)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     930:	00058583          	lb	a1,0(a1)
     934:	00068683          	lb	a3,0(a3)
     938:	02a585b3          	mul	a1,a1,a0
     93c:	02a686b3          	mul	a3,a3,a0
     940:	00b70733          	add	a4,a4,a1
     944:	00d787b3          	add	a5,a5,a3
    const int32_t corrected = raw + q_bias[ch];
     948:	00ec8733          	add	a4,s9,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     94c:	03f705b3          	mul	a1,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     950:	400006b7          	lui	a3,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     954:	00000513          	li	a0,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     958:	03f71733          	mulh	a4,a4,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     95c:	00d586b3          	add	a3,a1,a3
     960:	00b6b5b3          	sltu	a1,a3,a1
     964:	01f6d693          	srli	a3,a3,0x1f
     968:	00e58733          	add	a4,a1,a4
     96c:	00171713          	slli	a4,a4,0x1
     970:	00d766b3          	or	a3,a4,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     974:	01f6d713          	srli	a4,a3,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     978:	00d2f5b3          	and	a1,t0,a3
    const uint32_t threshold = (mask >> 1) + (high < 0);
     97c:	01770733          	add	a4,a4,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     980:	00b73733          	sltu	a4,a4,a1
     984:	4146d6b3          	sra	a3,a3,s4
     988:	00d70733          	add	a4,a4,a3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     98c:	00074a63          	bltz	a4,9a0 <conv1d_sw.constprop.0+0x590>
     990:	07f00513          	li	a0,127
     994:	00e54663          	blt	a0,a4,9a0 <conv1d_sw.constprop.0+0x590>
     998:	01871513          	slli	a0,a4,0x18
     99c:	41855513          	srai	a0,a0,0x18
    const int32_t corrected = raw + q_bias[ch];
     9a0:	00fc07b3          	add	a5,s8,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     9a4:	03e786b3          	mul	a3,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     9a8:	40000737          	lui	a4,0x40000
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     9ac:	00a88023          	sb	a0,0(a7)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     9b0:	00000593          	li	a1,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     9b4:	03e797b3          	mulh	a5,a5,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     9b8:	00e68733          	add	a4,a3,a4
     9bc:	00d736b3          	sltu	a3,a4,a3
     9c0:	01f75713          	srli	a4,a4,0x1f
     9c4:	00f687b3          	add	a5,a3,a5
     9c8:	00179793          	slli	a5,a5,0x1
     9cc:	00e7e733          	or	a4,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     9d0:	01f75793          	srli	a5,a4,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     9d4:	00eef6b3          	and	a3,t4,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
     9d8:	016787b3          	add	a5,a5,s6
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     9dc:	00d7b7b3          	sltu	a5,a5,a3
     9e0:	41375733          	sra	a4,a4,s3
     9e4:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     9e8:	0007ca63          	bltz	a5,9fc <conv1d_sw.constprop.0+0x5ec>
     9ec:	07f00593          	li	a1,127
     9f0:	00f5c663          	blt	a1,a5,9fc <conv1d_sw.constprop.0+0x5ec>
     9f4:	01879593          	slli	a1,a5,0x18
     9f8:	4185d593          	srai	a1,a1,0x18
            out[pos * c_out + oc] = requant_sample(sums[oc], oc, clamp_min);
     9fc:	00b880a3          	sb	a1,1(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     a00:	00160613          	addi	a2,a2,1
     a04:	7fa00793          	li	a5,2042
     a08:	00288893          	addi	a7,a7,2
     a0c:	b0f61ee3          	bne	a2,a5,528 <conv1d_sw.constprop.0+0x118>
}
     a10:	04c12403          	lw	s0,76(sp)
     a14:	04812483          	lw	s1,72(sp)
     a18:	04412903          	lw	s2,68(sp)
     a1c:	04012983          	lw	s3,64(sp)
     a20:	03c12a03          	lw	s4,60(sp)
     a24:	03812a83          	lw	s5,56(sp)
     a28:	03412b03          	lw	s6,52(sp)
     a2c:	03012b83          	lw	s7,48(sp)
     a30:	02c12c03          	lw	s8,44(sp)
     a34:	02812c83          	lw	s9,40(sp)
     a38:	02412d03          	lw	s10,36(sp)
     a3c:	02012d83          	lw	s11,32(sp)
     a40:	05010113          	addi	sp,sp,80
     a44:	00008067          	ret

00000a48 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a48:	00052703          	lw	a4,0(a0)
     a4c:	001967b7          	lui	a5,0x196
     a50:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     a54:	02f70733          	mul	a4,a4,a5
     a58:	3c6ef6b7          	lui	a3,0x3c6ef
     a5c:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a60:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a64:	400008b7          	lui	a7,0x40000
     a68:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     a6c:	80000837          	lui	a6,0x80000
     a70:	00c80813          	addi	a6,a6,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a74:	800005b7          	lui	a1,0x80000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a78:	00d70733          	add	a4,a4,a3
     a7c:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a80:	01475713          	srli	a4,a4,0x14
     a84:	80070713          	addi	a4,a4,-2048 # 3ffff800 <__neorv32_ram_size+0x3ffef800>
     a88:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a8c:	00058593          	mv	a1,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a90:	00d60633          	add	a2,a2,a3
     a94:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a98:	00667633          	and	a2,a2,t1
     a9c:	01166633          	or	a2,a2,a7
     aa0:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aa4:	00d70733          	add	a4,a4,a3
     aa8:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     aac:	01875713          	srli	a4,a4,0x18
     ab0:	00777713          	andi	a4,a4,7
     ab4:	00570713          	addi	a4,a4,5
     ab8:	00e5a023          	sw	a4,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     abc:	00d60633          	add	a2,a2,a3
     ac0:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     ac4:	01465613          	srli	a2,a2,0x14
     ac8:	80060613          	addi	a2,a2,-2048
     acc:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ad0:	00d70733          	add	a4,a4,a3
     ad4:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ad8:	00677733          	and	a4,a4,t1
     adc:	01176733          	or	a4,a4,a7
     ae0:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ae4:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ae8:	0187d713          	srli	a4,a5,0x18
     aec:	00777713          	andi	a4,a4,7
     af0:	00570713          	addi	a4,a4,5
     af4:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     af8:	00f52023          	sw	a5,0(a0)
}
     afc:	00008067          	ret

00000b00 <run_conv_layer.constprop.0>:
            sum += (int32_t)in[i] * (int32_t)wc[i];
        out[c] = requant_sample(sum, c, -128);
    }
}

static int run_conv_layer(
     b00:	fd010113          	addi	sp,sp,-48
     b04:	80000f37          	lui	t5,0x80000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b08:	00196e37          	lui	t3,0x196
     b0c:	3c6efeb7          	lui	t4,0x3c6ef
static int run_conv_layer(
     b10:	02912223          	sw	s1,36(sp)
     b14:	03212023          	sw	s2,32(sp)
     b18:	01312e23          	sw	s3,28(sp)
     b1c:	01512a23          	sw	s5,20(sp)
     b20:	01612823          	sw	s6,16(sp)
     b24:	01712623          	sw	s7,12(sp)
     b28:	00060b13          	mv	s6,a2
     b2c:	00068913          	mv	s2,a3
     b30:	00088993          	mv	s3,a7
     b34:	02112623          	sw	ra,44(sp)
     b38:	02812423          	sw	s0,40(sp)
     b3c:	01412c23          	sw	s4,24(sp)
     b40:	01812423          	sw	s8,8(sp)
     b44:	01912223          	sw	s9,4(sp)
     b48:	00070493          	mv	s1,a4
     b4c:	00058b93          	mv	s7,a1
     b50:	00078a93          	mv	s5,a5
    volatile void *regs_ptr, uint32_t *rng, const act_tensor_t *in, act_tensor_t *out,
    uint32_t len_in, uint32_t c_in, uint32_t stride, int32_t clamp_min, uint32_t *conv_cyc) {
    fill_i8(w_buf.bytes, KERNEL * c_in * 2U, rng);
     b54:	00571613          	slli	a2,a4,0x5
    for (uint32_t i = 0; i < count; ++i)
     b58:	024f0893          	addi	a7,t5,36 # 80000024 <w_buf>
     b5c:	00000693          	li	a3,0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b60:	60de0e13          	addi	t3,t3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     b64:	35fe8e93          	addi	t4,t4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     b68:	00052303          	lw	t1,0(a0)
    for (uint32_t i = 0; i < count; ++i)
     b6c:	00188893          	addi	a7,a7,1
     b70:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b74:	03c30333          	mul	t1,t1,t3
     b78:	01d30333          	add	t1,t1,t4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     b7c:	01835713          	srli	a4,t1,0x18
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b80:	00652023          	sw	t1,0(a0)
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     b84:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
     b88:	fee88fa3          	sb	a4,-1(a7)
    for (uint32_t i = 0; i < count; ++i)
     b8c:	fcc6eee3          	bltu	a3,a2,b68 <run_conv_layer.constprop.0+0x68>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b90:	00052783          	lw	a5,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b94:	81818893          	addi	a7,gp,-2024 # 80000018 <q_bias>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b98:	03c787b3          	mul	a5,a5,t3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b9c:	40000337          	lui	t1,0x40000
     ba0:	fff30f93          	addi	t6,t1,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     ba4:	800005b7          	lui	a1,0x80000
     ba8:	00c58593          	addi	a1,a1,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     bac:	800006b7          	lui	a3,0x80000
     bb0:	00068693          	mv	a3,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bb4:	01d787b3          	add	a5,a5,t4
     bb8:	03c78733          	mul	a4,a5,t3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     bbc:	0147d793          	srli	a5,a5,0x14
     bc0:	80078793          	addi	a5,a5,-2048
     bc4:	00f8a023          	sw	a5,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bc8:	01d70733          	add	a4,a4,t4
     bcc:	03c707b3          	mul	a5,a4,t3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     bd0:	01f77733          	and	a4,a4,t6
     bd4:	00676733          	or	a4,a4,t1
     bd8:	00e5a023          	sw	a4,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bdc:	01d787b3          	add	a5,a5,t4
     be0:	03c78733          	mul	a4,a5,t3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     be4:	0187d793          	srli	a5,a5,0x18
     be8:	0077f793          	andi	a5,a5,7
     bec:	00578793          	addi	a5,a5,5
     bf0:	00f6a023          	sw	a5,0(a3) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bf4:	01d70733          	add	a4,a4,t4
     bf8:	03c707b3          	mul	a5,a4,t3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     bfc:	01475713          	srli	a4,a4,0x14
     c00:	80070713          	addi	a4,a4,-2048
     c04:	00e8a223          	sw	a4,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c08:	01d787b3          	add	a5,a5,t4
     c0c:	03c78733          	mul	a4,a5,t3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c10:	01f7f7b3          	and	a5,a5,t6
     c14:	0067e7b3          	or	a5,a5,t1
     c18:	00f5a223          	sw	a5,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c1c:	01d70733          	add	a4,a4,t4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c20:	01875793          	srli	a5,a4,0x18
     c24:	0077f793          	andi	a5,a5,7
     c28:	00578793          	addi	a5,a5,5
     c2c:	00f6a223          	sw	a5,4(a3)
    for (uint32_t c = 0; c < ch; ++c) {
     c30:	00e52023          	sw	a4,0(a0)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c34:	b0002473          	csrr	s0,mcycle
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
     c38:	fff48793          	addi	a5,s1,-1
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     c3c:	ffea8713          	addi	a4,s5,-2
     c40:	00c91513          	slli	a0,s2,0xc
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
     c44:	00f037b3          	snez	a5,a5
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     c48:	00173713          	seqz	a4,a4
     c4c:	00a7e7b3          	or	a5,a5,a0
     c50:	00671713          	slli	a4,a4,0x6
     c54:	00001537          	lui	a0,0x1
     c58:	00e7e7b3          	or	a5,a5,a4
     c5c:	f0850513          	addi	a0,a0,-248 # f08 <main+0x108>
     c60:	f0000cb7          	lui	s9,0xf0000
     c64:	00a7e7b3          	or	a5,a5,a0
     c68:	00fca623          	sw	a5,12(s9) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c6c:	0008a783          	lw	a5,0(a7)
     c70:	f0000e37          	lui	t3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c74:	f0000337          	lui	t1,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c78:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c7c:	0005a703          	lw	a4,0(a1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c80:	f00007b7          	lui	a5,0xf0000
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     c84:	fffa8c13          	addi	s8,s5,-1
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c88:	44e32023          	sw	a4,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c8c:	0006a503          	lw	a0,0(a3)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c90:	f0000737          	lui	a4,0xf0000
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     c94:	012c0c33          	add	s8,s8,s2
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c98:	40a00533          	neg	a0,a0
     c9c:	48a7a023          	sw	a0,1152(a5) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ca0:	0048a503          	lw	a0,4(a7)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ca4:	f00007b7          	lui	a5,0xf0000
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     ca8:	00265613          	srli	a2,a2,0x2
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     cac:	40a72223          	sw	a0,1028(a4) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     cb0:	0045a503          	lw	a0,4(a1)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     cb4:	000105b7          	lui	a1,0x10
     cb8:	f0058593          	addi	a1,a1,-256 # ff00 <__crt0_copy_data_src_begin+0xd40c>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     cbc:	44a7a223          	sw	a0,1092(a5) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cc0:	0046a683          	lw	a3,4(a3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     cc4:	00881793          	slli	a5,a6,0x8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cc8:	f0000737          	lui	a4,0xf0000
     ccc:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     cd0:	00b7f7b3          	and	a5,a5,a1
     cd4:	007f05b7          	lui	a1,0x7f0
     cd8:	00b7e7b3          	or	a5,a5,a1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cdc:	48d72223          	sw	a3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     ce0:	4cfca023          	sw	a5,1216(s9)
    copy_words(regs + REG_WEIGHT, w_buf.words, w_words);
     ce4:	024f0593          	addi	a1,t5,36
     ce8:	f0001537          	lui	a0,0xf0001
     cec:	cd4ff0ef          	jal	1c0 <copy_words>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     cf0:	035c5a33          	divu	s4,s8,s5
    __asm__ volatile ("fence" ::: "memory");
     cf4:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     cf8:	017ca823          	sw	s7,16(s9)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     cfc:	005a9893          	slli	a7,s5,0x5
     d00:	415886b3          	sub	a3,a7,s5
     d04:	016caa23          	sw	s6,20(s9)
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d08:	00968693          	addi	a3,a3,9
    uint32_t pushed_steps = 0;
     d0c:	00000813          	li	a6,0
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d10:	00000713          	li	a4,0
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     d14:	02000313          	li	t1,32
        regs[REG_START] = start;
     d18:	f00005b7          	lui	a1,0xf0000
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d1c:	095c6663          	bltu	s8,s5,da8 <run_conv_layer.constprop.0+0x2a8>
        if (need_end > len_in) need_end = len_in;
     d20:	00090793          	mv	a5,s2
     d24:	0126f463          	bgeu	a3,s2,d2c <run_conv_layer.constprop.0+0x22c>
     d28:	00068793          	mv	a5,a3
        if (pushed_steps < need_end) {
     d2c:	00000513          	li	a0,0
     d30:	02f87463          	bgeu	a6,a5,d58 <run_conv_layer.constprop.0+0x258>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     d34:	02f487b3          	mul	a5,s1,a5
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     d38:	03048633          	mul	a2,s1,a6
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     d3c:	00378793          	addi	a5,a5,3
            pushed_steps = (need_words << 2) / c_in;
     d40:	ffc7f513          	andi	a0,a5,-4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     d44:	0027d793          	srli	a5,a5,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     d48:	00265613          	srli	a2,a2,0x2
            const uint32_t nw = need_words - start_word;
     d4c:	40c787b3          	sub	a5,a5,a2
            pushed_steps = (need_words << 2) / c_in;
     d50:	02955833          	divu	a6,a0,s1
        start |= (input_words << 20) | (valid << 26);
     d54:	01479513          	slli	a0,a5,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     d58:	40ea07b3          	sub	a5,s4,a4
     d5c:	00f37463          	bgeu	t1,a5,d64 <run_conv_layer.constprop.0+0x264>
     d60:	02000793          	li	a5,32
        start |= (input_words << 20) | (valid << 26);
     d64:	00871613          	slli	a2,a4,0x8
     d68:	00a66633          	or	a2,a2,a0
     d6c:	01a79793          	slli	a5,a5,0x1a
     d70:	00c7e7b3          	or	a5,a5,a2
     d74:	0077e793          	ori	a5,a5,7
        regs[REG_START] = start;
     d78:	00001637          	lui	a2,0x1
     d7c:	00f5a023          	sw	a5,0(a1) # f0000000 <__crt0_stack_top+0x6fff0000>
     d80:	80060613          	addi	a2,a2,-2048 # 800 <conv1d_sw.constprop.0+0x3f0>
     d84:	0080006f          	j	d8c <run_conv_layer.constprop.0+0x28c>
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d88:	06060863          	beqz	a2,df8 <run_conv_layer.constprop.0+0x2f8>
            status = regs[REG_STATUS];
     d8c:	0045a783          	lw	a5,4(a1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d90:	fff60613          	addi	a2,a2,-1
     d94:	0017f793          	andi	a5,a5,1
     d98:	fe0788e3          	beqz	a5,d88 <run_conv_layer.constprop.0+0x288>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     d9c:	02070713          	addi	a4,a4,32
     da0:	011686b3          	add	a3,a3,a7
     da4:	f7476ee3          	bltu	a4,s4,d20 <run_conv_layer.constprop.0+0x220>
    __asm__ volatile ("fence" ::: "memory");
     da8:	0ff0000f          	fence
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     dac:	b0002773          	csrr	a4,mcycle
    conv1d_sw(in->bytes, w_buf.bytes, out->bytes, len_in, c_in, 2U, stride, clamp_min);
#else
    if (conv1d_hw((volatile uint32_t *)regs_ptr, in, out, len_in, c_in, 2U, stride, clamp_min))
        return 1;
#endif
    *conv_cyc += cycle() - t0;
     db0:	0009a783          	lw	a5,0(s3)
    return 0;
     db4:	00000513          	li	a0,0
    *conv_cyc += cycle() - t0;
     db8:	408787b3          	sub	a5,a5,s0
     dbc:	00e787b3          	add	a5,a5,a4
     dc0:	00f9a023          	sw	a5,0(s3)
}
     dc4:	02c12083          	lw	ra,44(sp)
     dc8:	02812403          	lw	s0,40(sp)
     dcc:	02412483          	lw	s1,36(sp)
     dd0:	02012903          	lw	s2,32(sp)
     dd4:	01c12983          	lw	s3,28(sp)
     dd8:	01812a03          	lw	s4,24(sp)
     ddc:	01412a83          	lw	s5,20(sp)
     de0:	01012b03          	lw	s6,16(sp)
     de4:	00c12b83          	lw	s7,12(sp)
     de8:	00812c03          	lw	s8,8(sp)
     dec:	00412c83          	lw	s9,4(sp)
     df0:	03010113          	addi	sp,sp,48
     df4:	00008067          	ret
        return 1;
     df8:	00100513          	li	a0,1
     dfc:	fc9ff06f          	j	dc4 <run_conv_layer.constprop.0+0x2c4>

00000e00 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     e00:	f8010113          	addi	sp,sp,-128
     e04:	06112e23          	sw	ra,124(sp)
     e08:	07312623          	sw	s3,108(sp)
     e0c:	07612023          	sw	s6,96(sp)
     e10:	05a12823          	sw	s10,80(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     e14:	148010ef          	jal	1f5c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     e18:	000055b7          	lui	a1,0x5
     e1c:	00000613          	li	a2,0
     e20:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x200c>
     e24:	fff50537          	lui	a0,0xfff50
     e28:	1e8010ef          	jal	2010 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     e2c:	00100793          	li	a5,1
     e30:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     e34:	80003d37          	lui	s10,0x80003
     e38:	00001637          	lui	a2,0x1
     e3c:	c34d0b13          	addi	s6,s10,-972 # 80002c34 <buf0>
     e40:	80160613          	addi	a2,a2,-2047 # 801 <conv1d_sw.constprop.0+0x3f1>
     e44:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e48:	00196537          	lui	a0,0x196
     e4c:	3c6ef5b7          	lui	a1,0x3c6ef
     e50:	00cb0633          	add	a2,s6,a2
     e54:	c34d0713          	addi	a4,s10,-972
     e58:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     e5c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     e60:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     e64:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     e68:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     e6c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     e70:	0187d693          	srli	a3,a5,0x18
     e74:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     e78:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     e7c:	fee614e3          	bne	a2,a4,e64 <main+0x64>
     e80:	02f12a23          	sw	a5,52(sp)
    fill_i8(buf0.bytes, 2049U, &rng);
#endif

    act_tensor_t *p_main = &buf0;
    act_tensor_t *p_next = &buf1;
    uint32_t conv_cyc = 0, hw_red1 = 0, stage_xor = 0;
     e84:	02012c23          	sw	zero,56(sp)
     e88:	02012e23          	sw	zero,60(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     e8c:	b00027f3          	csrr	a5,mcycle
        input_load_cycles = cycle() - t_start;
        neorv32_gpio_port_set(1U);
    }
#endif
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
     e90:	800029b7          	lui	s3,0x80002
     e94:	000016b7          	lui	a3,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     e98:	00f12c23          	sw	a5,24(sp)
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 1U, 1U, 0, &hw_red1)) {
     e9c:	03c10893          	addi	a7,sp,60
     ea0:	00000813          	li	a6,0
     ea4:	00100793          	li	a5,1
     ea8:	00100713          	li	a4,1
     eac:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x3f1>
     eb0:	c3098613          	addi	a2,s3,-976 # 80001c30 <buf1>
     eb4:	c34d0593          	addi	a1,s10,-972
     eb8:	03410513          	addi	a0,sp,52
     ebc:	c45ff0ef          	jal	b00 <run_conv_layer.constprop.0>
     ec0:	3e051c63          	bnez	a0,12b8 <main+0x4b8>
        LOG("AFIB_E2E_ERROR,RED1\n");
        return 1;
    }
    conv_cyc += hw_red1;
     ec4:	03812783          	lw	a5,56(sp)
     ec8:	03c12703          	lw	a4,60(sp)
     ecc:	06812c23          	sw	s0,120(sp)
     ed0:	06912a23          	sw	s1,116(sp)
     ed4:	00e787b3          	add	a5,a5,a4
     ed8:	07212823          	sw	s2,112(sp)
     edc:	07412423          	sw	s4,104(sp)
     ee0:	07512223          	sw	s5,100(sp)
     ee4:	05712e23          	sw	s7,92(sp)
     ee8:	05812c23          	sw	s8,88(sp)
     eec:	05912a23          	sw	s9,84(sp)
     ef0:	05b12623          	sw	s11,76(sp)
     ef4:	02f12c23          	sw	a5,56(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ef8:	b00027f3          	csrr	a5,mcycle
     efc:	00f12e23          	sw	a5,28(sp)
#ifndef AFIB_DDR2_CNN1
    // Inline Red 1 C parity check using exact same weights/qparams still in w_buf/q_*
    const uint32_t tc0 = cycle();
    conv1d_sw(p_main->bytes, w_buf.bytes, buf_skip.bytes, 2049U, 1U, 2U, 1U, 0);
     f00:	d10ff0ef          	jal	410 <conv1d_sw.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f04:	b00027f3          	csrr	a5,mcycle
     f08:	00001737          	lui	a4,0x1
     f0c:	c3098c13          	addi	s8,s3,-976
     f10:	00270713          	addi	a4,a4,2 # 1002 <main+0x202>
    uint32_t hash = UINT32_C(2166136261);
     f14:	811cae37          	lui	t3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     f18:	010006b7          	lui	a3,0x1000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f1c:	02f12023          	sw	a5,32(sp)
    for (uint32_t i = 0; i < count; ++i)
     f20:	00ec0733          	add	a4,s8,a4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     f24:	c3098413          	addi	s0,s3,-976
     f28:	c3098793          	addi	a5,s3,-976
    uint32_t hash = UINT32_C(2166136261);
     f2c:	dc5e0e13          	addi	t3,t3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     f30:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     f34:	0007cd83          	lbu	s11,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     f38:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     f3c:	01cdcdb3          	xor	s11,s11,t3
     f40:	02dd8e33          	mul	t3,s11,a3
    for (uint32_t i = 0; i < count; ++i)
     f44:	fef718e3          	bne	a4,a5,f34 <main+0x134>
     f48:	80001ab7          	lui	s5,0x80001
     f4c:	00001737          	lui	a4,0x1
     f50:	c2ca8b93          	addi	s7,s5,-980 # 80000c2c <buf_skip>
     f54:	00270713          	addi	a4,a4,2 # 1002 <main+0x202>
    uint32_t hash = UINT32_C(2166136261);
     f58:	811cacb7          	lui	s9,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     f5c:	010006b7          	lui	a3,0x1000
     f60:	00eb8733          	add	a4,s7,a4
    for (uint32_t i = 0; i < count; ++i)
     f64:	c2ca8793          	addi	a5,s5,-980
    uint32_t hash = UINT32_C(2166136261);
     f68:	dc5c8c93          	addi	s9,s9,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     f6c:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     f70:	0007c483          	lbu	s1,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     f74:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     f78:	0194c4b3          	xor	s1,s1,s9
     f7c:	02d48cb3          	mul	s9,s1,a3
    for (uint32_t i = 0; i < count; ++i)
     f80:	fef718e3          	bne	a4,a5,f70 <main+0x170>
        regs[REG_VEC_PCFG] = 1U;
     f84:	f00007b7          	lui	a5,0xf0000
     f88:	00100713          	li	a4,1
            out->words[ow] = regs[reg_out];
     f8c:	f00005b7          	lui	a1,0xf0000
     f90:	00001537          	lui	a0,0x1
        regs[REG_VEC_PCFG] = 1U;
     f94:	10e7a423          	sw	a4,264(a5) # f0000108 <__crt0_stack_top+0x6fff0108>
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     f98:	00ac0533          	add	a0,s8,a0
        regs[REG_VEC_PCFG] = 1U;
     f9c:	000b8713          	mv	a4,s7
     fa0:	000c0793          	mv	a5,s8
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     fa4:	f00006b7          	lui	a3,0xf0000
            out->words[ow] = regs[reg_out];
     fa8:	10c58593          	addi	a1,a1,268 # f000010c <__crt0_stack_top+0x6fff010c>
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     fac:	0007a603          	lw	a2,0(a5)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     fb0:	00878793          	addi	a5,a5,8
     fb4:	00470713          	addi	a4,a4,4
            regs[REG_VEC_PMAX] = in->words[2U * ow];
     fb8:	10c6a623          	sw	a2,268(a3) # f000010c <__crt0_stack_top+0x6fff010c>
            regs[REG_VEC_PMAX] = in->words[2U * ow + 1U];
     fbc:	ffc7a603          	lw	a2,-4(a5)
     fc0:	10c6a623          	sw	a2,268(a3)
            out->words[ow] = regs[reg_out];
     fc4:	0005a603          	lw	a2,0(a1)
     fc8:	fec72e23          	sw	a2,-4(a4)
        for (uint32_t ow = 0; ow < full_words; ++ow) {
     fcc:	fef510e3          	bne	a0,a5,fac <main+0x1ac>
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     fd0:	00001937          	lui	s2,0x1
     fd4:	01240a33          	add	s4,s0,s2
     fd8:	000a5283          	lhu	t0,0(s4)
     fdc:	800017b7          	lui	a5,0x80001
     fe0:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
    p_main = &buf1; p_next = &buf0;

#if AFIB_VEC_ACCEL && !defined(AFIB_HOST_CHECK)
    // Red 2: (2049 -> 1025, 2->2)
    pool_2ch_hw(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
     fe4:	000016b7          	lui	a3,0x1
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
     fe8:	01278933          	add	s2,a5,s2
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
     fec:	03810893          	addi	a7,sp,56
     ff0:	00000813          	li	a6,0
     ff4:	00100793          	li	a5,1
     ff8:	00200713          	li	a4,2
     ffc:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x3f1>
    1000:	c34d0613          	addi	a2,s10,-972
    1004:	c3098593          	addi	a1,s3,-976
    1008:	03410513          	addi	a0,sp,52
            out->bytes[(len_out - 1U) * 2U]      = in->bytes[(len_in - 1U) * 2U];
    100c:	01c12a23          	sw	t3,20(sp)
    1010:	80591023          	sh	t0,-2048(s2) # 800 <conv1d_sw.constprop.0+0x3f0>
    if (run_conv_layer(regs, &rng, p_main, p_next, 2049U, 2U, 1U, 0, &conv_cyc)) return 1;
    1014:	aedff0ef          	jal	b00 <run_conv_layer.constprop.0>
    1018:	01412e03          	lw	t3,20(sp)
    101c:	04050263          	beqz	a0,1060 <main+0x260>
    1020:	07812403          	lw	s0,120(sp)
    1024:	07412483          	lw	s1,116(sp)
    1028:	07012903          	lw	s2,112(sp)
    102c:	06812a03          	lw	s4,104(sp)
    1030:	06412a83          	lw	s5,100(sp)
    1034:	05c12b83          	lw	s7,92(sp)
    1038:	05812c03          	lw	s8,88(sp)
    103c:	05412c83          	lw	s9,84(sp)
    1040:	04c12d83          	lw	s11,76(sp)
        return 1;
    1044:	00100513          	li	a0,1
#ifdef AFIB_DDR2_CNN1
    return 0;
#else
    return h_red1_hw != h_red1_sw;
#endif
}
    1048:	07c12083          	lw	ra,124(sp)
    104c:	06c12983          	lw	s3,108(sp)
    1050:	06012b03          	lw	s6,96(sp)
    1054:	05012d03          	lw	s10,80(sp)
    1058:	08010113          	addi	sp,sp,128
    105c:	00008067          	ret
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    1060:	000016b7          	lui	a3,0x1
    1064:	03810893          	addi	a7,sp,56
    1068:	f8000813          	li	a6,-128
    106c:	00200793          	li	a5,2
    1070:	00200713          	li	a4,2
    1074:	80168693          	addi	a3,a3,-2047 # 801 <conv1d_sw.constprop.0+0x3f1>
    1078:	c3098613          	addi	a2,s3,-976
    107c:	c34d0593          	addi	a1,s10,-972
    1080:	03410513          	addi	a0,sp,52
    1084:	01c12a23          	sw	t3,20(sp)
    1088:	a79ff0ef          	jal	b00 <run_conv_layer.constprop.0>
    108c:	f8051ae3          	bnez	a0,1020 <main+0x220>
    1090:	000015b7          	lui	a1,0x1
        regs[REG_VEC_A] = a->words[w];
    1094:	01412e03          	lw	t3,20(sp)
    1098:	80058593          	addi	a1,a1,-2048 # 800 <conv1d_sw.constprop.0+0x3f0>
    109c:	00bc05b3          	add	a1,s8,a1
    if (run_conv_layer(regs, &rng, p_next, p_main, 2049U, 2U, 2U, -128, &conv_cyc)) return 1;
    10a0:	000b0693          	mv	a3,s6
    10a4:	000b8713          	mv	a4,s7
        regs[REG_VEC_A] = a->words[w];
    10a8:	f00007b7          	lui	a5,0xf0000
    10ac:	000c2603          	lw	a2,0(s8)
    for (uint32_t w = 0; w < full_words; ++w) {
    10b0:	00470713          	addi	a4,a4,4
    10b4:	00468693          	addi	a3,a3,4
        regs[REG_VEC_A] = a->words[w];
    10b8:	10c7a023          	sw	a2,256(a5) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
    10bc:	ffc72603          	lw	a2,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    10c0:	004c0c13          	addi	s8,s8,4
        regs[REG_VEC_B] = b->words[w];
    10c4:	10c7a223          	sw	a2,260(a5)
        out->words[w] = regs[REG_VEC_B];
    10c8:	1047a603          	lw	a2,260(a5)
    10cc:	fec6ae23          	sw	a2,-4(a3)
    for (uint32_t w = 0; w < full_words; ++w) {
    10d0:	fd859ee3          	bne	a1,s8,10ac <main+0x2ac>
        regs[REG_VEC_A] = a->words[full_words];
    10d4:	800a2683          	lw	a3,-2048(s4)
        regs[REG_VEC_B] = b->words[full_words];
    10d8:	80092703          	lw	a4,-2048(s2)
    uint32_t hash = UINT32_C(2166136261);
    10dc:	811ca937          	lui	s2,0x811ca
        regs[REG_VEC_A] = a->words[full_words];
    10e0:	10d7a023          	sw	a3,256(a5)
        regs[REG_VEC_B] = b->words[full_words];
    10e4:	10e7a223          	sw	a4,260(a5)
        const uint32_t v = regs[REG_VEC_B];
    10e8:	1047a603          	lw	a2,260(a5)
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    10ec:	800036b7          	lui	a3,0x80003
    10f0:	c3468693          	addi	a3,a3,-972 # 80002c34 <buf0>
    10f4:	00001737          	lui	a4,0x1
    10f8:	000017b7          	lui	a5,0x1
    10fc:	00f687b3          	add	a5,a3,a5
    1100:	80270713          	addi	a4,a4,-2046 # 802 <conv1d_sw.constprop.0+0x3f2>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1104:	010006b7          	lui	a3,0x1000
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    1108:	80c79023          	sh	a2,-2048(a5) # 800 <conv1d_sw.constprop.0+0x3f0>
    for (uint32_t i = 0; i < count; ++i)
    110c:	00eb0733          	add	a4,s6,a4
    uint32_t hash = UINT32_C(2166136261);
    1110:	dc590913          	addi	s2,s2,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1114:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1118:	000b4783          	lbu	a5,0(s6)
    for (uint32_t i = 0; i < count; ++i)
    111c:	001b0b13          	addi	s6,s6,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1120:	0127c933          	xor	s2,a5,s2
    1124:	02d90933          	mul	s2,s2,a3
    for (uint32_t i = 0; i < count; ++i)
    1128:	ff6718e3          	bne	a4,s6,1118 <main+0x318>
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    112c:	800036b7          	lui	a3,0x80003
    uint32_t hash = UINT32_C(2166136261);
    1130:	811ca737          	lui	a4,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1134:	01000c37          	lui	s8,0x1000
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    1138:	012e47b3          	xor	a5,t3,s2
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    113c:	193c0c13          	addi	s8,s8,403 # 1000193 <__neorv32_ram_size+0xff0193>
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    1140:	c3468993          	addi	s3,a3,-972 # 80002c34 <buf0>
    uint32_t hash = UINT32_C(2166136261);
    1144:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    1148:	00200693          	li	a3,2
    stage_xor ^= fnv1a(p_main->bytes, 1025U * 2U);
    114c:	00040d13          	mv	s10,s0
    1150:	00912a23          	sw	s1,20(sp)
    1154:	03912223          	sw	s9,36(sp)
    1158:	03b12423          	sw	s11,40(sp)
    115c:	00000b13          	li	s6,0
    1160:	000c0d93          	mv	s11,s8
    1164:	40100a13          	li	s4,1025
        regs[REG_VEC_A] = a->words[w];
    1168:	f0000437          	lui	s0,0xf0000
    for (uint32_t i = 0; i < count; ++i)
    116c:	40200913          	li	s2,1026
    1170:	00068493          	mv	s1,a3
    1174:	03c12623          	sw	t3,44(sp)
    1178:	00070c93          	mv	s9,a4
    117c:	00078c13          	mv	s8,a5
        pool_2ch_hw(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
    1180:	04300713          	li	a4,67
    1184:	00048693          	mv	a3,s1
    1188:	000a0613          	mv	a2,s4
    118c:	c2ca8593          	addi	a1,s5,-980
    1190:	00098513          	mv	a0,s3
    1194:	850ff0ef          	jal	1e4 <pool_2ch_hw.constprop.0>
        fill_qparams(2U, &rng);
    1198:	03410513          	addi	a0,sp,52
    119c:	8adff0ef          	jal	a48 <fill_qparams.constprop.0>
        preact_relu_hw(regs, p_main, p_next, cur_len, 2U);
    11a0:	000a0613          	mv	a2,s4
    11a4:	000d0593          	mv	a1,s10
    11a8:	00098513          	mv	a0,s3
    11ac:	964ff0ef          	jal	310 <preact_relu_hw.constprop.0>
        if (run_conv_layer(regs, &rng, p_next, p_main, cur_len, 2U, 1U, 0, &conv_cyc)) return 1;
    11b0:	03810893          	addi	a7,sp,56
    11b4:	00000813          	li	a6,0
    11b8:	00100793          	li	a5,1
    11bc:	00200713          	li	a4,2
    11c0:	000a0693          	mv	a3,s4
    11c4:	00098613          	mv	a2,s3
    11c8:	000d0593          	mv	a1,s10
    11cc:	03410513          	addi	a0,sp,52
    11d0:	931ff0ef          	jal	b00 <run_conv_layer.constprop.0>
    11d4:	e40516e3          	bnez	a0,1020 <main+0x220>
        if (run_conv_layer(regs, &rng, p_main, p_next, cur_len, 2U, 1U, -128, &conv_cyc)) return 1;
    11d8:	03810893          	addi	a7,sp,56
    11dc:	f8000813          	li	a6,-128
    11e0:	00100793          	li	a5,1
    11e4:	00200713          	li	a4,2
    11e8:	000a0693          	mv	a3,s4
    11ec:	000d0613          	mv	a2,s10
    11f0:	00098593          	mv	a1,s3
    11f4:	03410513          	addi	a0,sp,52
    11f8:	909ff0ef          	jal	b00 <run_conv_layer.constprop.0>
    11fc:	e20512e3          	bnez	a0,1020 <main+0x220>
        pool_2ch_hw(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    1200:	04400713          	li	a4,68
    1204:	00048693          	mv	a3,s1
    1208:	00098593          	mv	a1,s3
    120c:	000a0613          	mv	a2,s4
    1210:	000d0513          	mv	a0,s10
    1214:	fd1fe0ef          	jal	1e4 <pool_2ch_hw.constprop.0>
    for (uint32_t w = 0; w < full_words; ++w) {
    1218:	00098793          	mv	a5,s3
    121c:	000d0693          	mv	a3,s10
    1220:	40098593          	addi	a1,s3,1024
        pool_2ch_hw(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
    1224:	000b8713          	mv	a4,s7
        regs[REG_VEC_A] = a->words[w];
    1228:	0007a603          	lw	a2,0(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
    122c:	00470713          	addi	a4,a4,4
    1230:	00468693          	addi	a3,a3,4
        regs[REG_VEC_A] = a->words[w];
    1234:	10c42023          	sw	a2,256(s0) # f0000100 <__crt0_stack_top+0x6fff0100>
        regs[REG_VEC_B] = b->words[w];
    1238:	ffc72603          	lw	a2,-4(a4)
    for (uint32_t w = 0; w < full_words; ++w) {
    123c:	00478793          	addi	a5,a5,4
        regs[REG_VEC_B] = b->words[w];
    1240:	10c42223          	sw	a2,260(s0)
        out->words[w] = regs[REG_VEC_B];
    1244:	10442603          	lw	a2,260(s0)
    1248:	fec6ae23          	sw	a2,-4(a3)
    for (uint32_t w = 0; w < full_words; ++w) {
    124c:	fcf59ee3          	bne	a1,a5,1228 <main+0x428>
        regs[REG_VEC_B] = b->words[full_words];
    1250:	800017b7          	lui	a5,0x80001
        regs[REG_VEC_A] = a->words[full_words];
    1254:	4009a683          	lw	a3,1024(s3)
        regs[REG_VEC_B] = b->words[full_words];
    1258:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
    125c:	4007a703          	lw	a4,1024(a5)
        regs[REG_VEC_A] = a->words[full_words];
    1260:	10d42023          	sw	a3,256(s0)
    uint32_t hash = UINT32_C(2166136261);
    1264:	000c8793          	mv	a5,s9
        regs[REG_VEC_B] = b->words[full_words];
    1268:	10e42223          	sw	a4,260(s0)
        const uint32_t v = regs[REG_VEC_B];
    126c:	10442703          	lw	a4,260(s0)
    for (uint32_t i = 0; i < count; ++i)
    1270:	00000693          	li	a3,0
            out->bytes[(full_words << 2) + k] = (int8_t)(v >> (8U * k));
    1274:	40ed1023          	sh	a4,1024(s10)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1278:	00dd0733          	add	a4,s10,a3
    127c:	00074703          	lbu	a4,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    1280:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1284:	00f747b3          	xor	a5,a4,a5
    1288:	03b787b3          	mul	a5,a5,s11
    for (uint32_t i = 0; i < count; ++i)
    128c:	ff2696e3          	bne	a3,s2,1278 <main+0x478>
        stage_xor ^= fnv1a(p_main->bytes, cur_len * 2U);
    1290:	00fc4c33          	xor	s8,s8,a5
    for (uint32_t b = 0; b < 8U; ++b) {
    1294:	001b0b13          	addi	s6,s6,1
    1298:	00800793          	li	a5,8
        const uint32_t ds = (b == 0U) ? 2U : 1U;
    129c:	00100493          	li	s1,1
    12a0:	20100a13          	li	s4,513
    for (uint32_t b = 0; b < 8U; ++b) {
    12a4:	02fb0463          	beq	s6,a5,12cc <main+0x4cc>
    12a8:	00098793          	mv	a5,s3
    12ac:	000d0993          	mv	s3,s10
    12b0:	00078d13          	mv	s10,a5
    12b4:	ecdff06f          	j	1180 <main+0x380>
        LOG("AFIB_E2E_ERROR,RED1\n");
    12b8:	000025b7          	lui	a1,0x2
    12bc:	54c58593          	addi	a1,a1,1356 # 254c <__fini_array_end>
    12c0:	fff50537          	lui	a0,0xfff50
    12c4:	1c0010ef          	jal	2484 <neorv32_uart_printf>
        return 1;
    12c8:	d7dff06f          	j	1044 <main+0x244>
    fill_qparams(2U, &rng);
    12cc:	02c12e03          	lw	t3,44(sp)
    12d0:	03410513          	addi	a0,sp,52
    12d4:	01412483          	lw	s1,20(sp)
    12d8:	02412c83          	lw	s9,36(sp)
    12dc:	01c12a23          	sw	t3,20(sp)
    12e0:	02812d83          	lw	s11,40(sp)
    12e4:	f64ff0ef          	jal	a48 <fill_qparams.constprop.0>
    preact_relu_hw(regs, p_main, p_next, 513U, 2U);
    12e8:	20100613          	li	a2,513
    12ec:	00098593          	mv	a1,s3
    12f0:	000d0513          	mv	a0,s10
    12f4:	81cff0ef          	jal	310 <preact_relu_hw.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
    12f8:	80000737          	lui	a4,0x80000
    12fc:	00001637          	lui	a2,0x1
    1300:	03412783          	lw	a5,52(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1304:	01412e03          	lw	t3,20(sp)
    1308:	02470513          	addi	a0,a4,36 # 80000024 <w_buf>
    130c:	c0660613          	addi	a2,a2,-1018 # c06 <run_conv_layer.constprop.0+0x106>
    1310:	00196837          	lui	a6,0x196
    1314:	3c6ef5b7          	lui	a1,0x3c6ef
    fill_qparams(2U, &rng);
    1318:	000c0913          	mv	s2,s8
    131c:	00c50633          	add	a2,a0,a2
    preact_relu_hw(regs, p_main, p_next, 513U, 2U);
    1320:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1324:	60d80813          	addi	a6,a6,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1328:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    132c:	030787b3          	mul	a5,a5,a6
    for (uint32_t i = 0; i < count; ++i)
    1330:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1334:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1338:	0187d693          	srli	a3,a5,0x18
    133c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    1340:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    1344:	fee614e3          	bne	a2,a4,132c <main+0x52c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1348:	00196f37          	lui	t5,0x196
    134c:	3c6ef8b7          	lui	a7,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1350:	400002b7          	lui	t0,0x40000
    1354:	800005b7          	lui	a1,0x80000
    1358:	80000637          	lui	a2,0x80000
    135c:	00000693          	li	a3,0
    1360:	81818813          	addi	a6,gp,-2024 # 80000018 <q_bias>
    1364:	00c58593          	addi	a1,a1,12 # 8000000c <q_mult>
    1368:	00060613          	mv	a2,a2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    136c:	60df0f13          	addi	t5,t5,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1370:	35f88893          	addi	a7,a7,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1374:	fff28413          	addi	s0,t0,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    for (uint32_t c = 0; c < ch; ++c) {
    1378:	00c00393          	li	t2,12
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    137c:	03e787b3          	mul	a5,a5,t5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1380:	01068fb3          	add	t6,a3,a6
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1384:	00b68eb3          	add	t4,a3,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1388:	00c68333          	add	t1,a3,a2
    for (uint32_t c = 0; c < ch; ++c) {
    138c:	00468693          	addi	a3,a3,4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1390:	011787b3          	add	a5,a5,a7
    1394:	03e78733          	mul	a4,a5,t5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1398:	0147d793          	srli	a5,a5,0x14
    139c:	80078793          	addi	a5,a5,-2048
    13a0:	00ffa023          	sw	a5,0(t6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13a4:	01170733          	add	a4,a4,a7
    13a8:	03e707b3          	mul	a5,a4,t5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    13ac:	00877733          	and	a4,a4,s0
    13b0:	00576733          	or	a4,a4,t0
    13b4:	00eea023          	sw	a4,0(t4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13b8:	011787b3          	add	a5,a5,a7
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    13bc:	0187d713          	srli	a4,a5,0x18
    13c0:	00777713          	andi	a4,a4,7
    13c4:	00570713          	addi	a4,a4,5
    13c8:	00e32023          	sw	a4,0(t1)
    for (uint32_t c = 0; c < ch; ++c) {
    13cc:	fa7698e3          	bne	a3,t2,137c <main+0x57c>
    for (uint32_t c = 0; c < 3U; ++c) {
    13d0:	00001437          	lui	s0,0x1
    13d4:	02f12a23          	sw	a5,52(sp)
    13d8:	03010393          	addi	t2,sp,48
    13dc:	00058293          	mv	t0,a1
    13e0:	00060f93          	mv	t6,a2
    for (uint32_t c = 0; c < ch; ++c) {
    13e4:	00000f13          	li	t5,0
    13e8:	40298893          	addi	a7,s3,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    13ec:	40000b37          	lui	s6,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    13f0:	00100a93          	li	s5,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    13f4:	f8000a13          	li	s4,-128
    13f8:	07f00b93          	li	s7,127
    for (uint32_t c = 0; c < 3U; ++c) {
    13fc:	c0640413          	addi	s0,s0,-1018 # c06 <run_conv_layer.constprop.0+0x106>
        for (uint32_t i = 0; i < flat_len; ++i)
    1400:	00098793          	mv	a5,s3
    1404:	01e506b3          	add	a3,a0,t5
        int32_t sum = 0;
    1408:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    140c:	00078703          	lb	a4,0(a5)
    1410:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    1414:	00178793          	addi	a5,a5,1
    1418:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    141c:	02b70733          	mul	a4,a4,a1
    1420:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1424:	ff1794e3          	bne	a5,a7,140c <main+0x60c>
    const int32_t corrected = raw + q_bias[ch];
    1428:	00082703          	lw	a4,0(a6)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    142c:	0002a783          	lw	a5,0(t0)
    const uint32_t shift = q_shift[ch];
    1430:	000fa683          	lw	a3,0(t6)
    const int32_t corrected = raw + q_bias[ch];
    1434:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1438:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    143c:	00da9333          	sll	t1,s5,a3
    1440:	fff30313          	addi	t1,t1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1444:	00135e93          	srli	t4,t1,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1448:	f8000593          	li	a1,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    144c:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1450:	016707b3          	add	a5,a4,s6
    1454:	00e7b733          	sltu	a4,a5,a4
    1458:	01f7d793          	srli	a5,a5,0x1f
    145c:	00c70733          	add	a4,a4,a2
    1460:	00171713          	slli	a4,a4,0x1
    1464:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1468:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    146c:	00f37333          	and	t1,t1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1470:	00ee8733          	add	a4,t4,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1474:	00673733          	sltu	a4,a4,t1
    1478:	40d7d7b3          	sra	a5,a5,a3
    147c:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1480:	0147c863          	blt	a5,s4,1490 <main+0x690>
    1484:	10fbce63          	blt	s7,a5,15a0 <main+0x7a0>
    1488:	01879593          	slli	a1,a5,0x18
    148c:	4185d593          	srai	a1,a1,0x18
        out[c] = requant_sample(sum, c, -128);
    1490:	00b38023          	sb	a1,0(t2)
    for (uint32_t c = 0; c < 3U; ++c) {
    1494:	402f0f13          	addi	t5,t5,1026
    1498:	00138393          	addi	t2,t2,1
    149c:	00480813          	addi	a6,a6,4
    14a0:	00428293          	addi	t0,t0,4
    14a4:	004f8f93          	addi	t6,t6,4
    14a8:	f48f1ce3          	bne	t5,s0,1400 <main+0x600>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    14ac:	b0002773          	csrr	a4,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14b0:	03010a83          	lb	s5,48(sp)
    14b4:	811ca7b7          	lui	a5,0x811ca
    14b8:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    14bc:	0ffaf993          	zext.b	s3,s5
    14c0:	01000a37          	lui	s4,0x1000
    14c4:	193a0a13          	addi	s4,s4,403 # 1000193 <__neorv32_ram_size+0xff0193>
    14c8:	00f9c9b3          	xor	s3,s3,a5
    14cc:	034989b3          	mul	s3,s3,s4
    14d0:	03110b83          	lb	s7,49(sp)
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    14d4:	01c12603          	lw	a2,28(sp)
    14d8:	01812683          	lw	a3,24(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14dc:	0ffbf793          	zext.b	a5,s7
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    14e0:	02012583          	lw	a1,32(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14e4:	03210d03          	lb	s10,50(sp)
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    14e8:	40d60433          	sub	s0,a2,a3
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    14ec:	03c12683          	lw	a3,60(sp)
    14f0:	40c58633          	sub	a2,a1,a2
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    14f4:	00f9c9b3          	xor	s3,s3,a5
    14f8:	034989b3          	mul	s3,s3,s4
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    14fc:	40b40433          	sub	s0,s0,a1
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1500:	000025b7          	lui	a1,0x2
    const uint32_t total_e2e = (t_end - t_start) - sw_red1;
    1504:	00e40433          	add	s0,s0,a4
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1508:	000e0793          	mv	a5,t3
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    150c:	0ffd7813          	zext.b	a6,s10
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1510:	000c8713          	mv	a4,s9
    1514:	56458593          	addi	a1,a1,1380 # 2564 <__fini_array_end+0x18>
    1518:	fff50537          	lui	a0,0xfff50
    const uint32_t non_conv = total_e2e - conv_cyc;
    151c:	03812b03          	lw	s6,56(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1520:	0109c9b3          	xor	s3,s3,a6
    LOG("AFIB_E2E_RED1,%u,%u,%u,%u\n", sw_red1, hw_red1, h_red1_sw, h_red1_hw);
    1524:	761000ef          	jal	2484 <neorv32_uart_printf>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1528:	03498533          	mul	a0,s3,s4
    const uint32_t non_conv = total_e2e - conv_cyc;
    152c:	41640c33          	sub	s8,s0,s6
    LOG("AFIB_E2E_RESULT,%u,%u,%u,%d,%d,%d,%u,%u\n",
    1530:	000025b7          	lui	a1,0x2
    1534:	000b8813          	mv	a6,s7
    1538:	000a8793          	mv	a5,s5
    153c:	000c0713          	mv	a4,s8
    1540:	00040613          	mv	a2,s0
    1544:	01212223          	sw	s2,4(sp)
    1548:	000d0893          	mv	a7,s10
    154c:	000b0693          	mv	a3,s6
    1550:	58058593          	addi	a1,a1,1408 # 2580 <__fini_array_end+0x34>
    1554:	00a12023          	sw	a0,0(sp)
    1558:	fff50537          	lui	a0,0xfff50
    155c:	729000ef          	jal	2484 <neorv32_uart_printf>
    LOG("END_AFIB_E2E\n");
    1560:	000025b7          	lui	a1,0x2
    1564:	fff50537          	lui	a0,0xfff50
    1568:	5ac58593          	addi	a1,a1,1452 # 25ac <__fini_array_end+0x60>
    156c:	719000ef          	jal	2484 <neorv32_uart_printf>
    return h_red1_hw != h_red1_sw;
    1570:	41b48533          	sub	a0,s1,s11
    1574:	07812403          	lw	s0,120(sp)
    1578:	07412483          	lw	s1,116(sp)
    157c:	07012903          	lw	s2,112(sp)
    1580:	06812a03          	lw	s4,104(sp)
    1584:	06412a83          	lw	s5,100(sp)
    1588:	05c12b83          	lw	s7,92(sp)
    158c:	05812c03          	lw	s8,88(sp)
    1590:	05412c83          	lw	s9,84(sp)
    1594:	04c12d83          	lw	s11,76(sp)
    1598:	00a03533          	snez	a0,a0
    159c:	aadff06f          	j	1048 <main+0x248>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    15a0:	07f00593          	li	a1,127
    15a4:	eedff06f          	j	1490 <main+0x690>

000015a8 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    15a8:	000027b7          	lui	a5,0x2
    15ac:	5bc78793          	addi	a5,a5,1468 # 25bc <__fini_array_end+0x70>
    15b0:	0047a683          	lw	a3,4(a5)
    15b4:	0087a703          	lw	a4,8(a5)
    15b8:	0007a803          	lw	a6,0(a5)
    15bc:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    15c0:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    15c4:	00d12823          	sw	a3,16(sp)
    15c8:	00e12a23          	sw	a4,20(sp)
    15cc:	00f12c23          	sw	a5,24(sp)
    15d0:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    15d4:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    15d8:	ffe60693          	addi	a3,a2,-2 # 7ffffffe <__neorv32_ram_size+0x7ffefffe>
    15dc:	00e00793          	li	a5,14
    tmp[i] = 0;
    15e0:	02012023          	sw	zero,32(sp)
    15e4:	02012223          	sw	zero,36(sp)
    15e8:	02012423          	sw	zero,40(sp)
    15ec:	02012623          	sw	zero,44(sp)
    15f0:	02012823          	sw	zero,48(sp)
    15f4:	02012a23          	sw	zero,52(sp)
    15f8:	02012c23          	sw	zero,56(sp)
    15fc:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1600:	03f10713          	addi	a4,sp,63
    1604:	04d7e463          	bltu	a5,a3,164c <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1608:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    160c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1610:	00058693          	mv	a3,a1
    1614:	04078793          	addi	a5,a5,64
    1618:	002787b3          	add	a5,a5,sp
    161c:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    1620:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1624:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1628:	fec6f0e3          	bgeu	a3,a2,1608 <neorv32_aux_itoa+0x60>
    162c:	01c10793          	addi	a5,sp,28
    1630:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1634:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1638:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    163c:	00070663          	beqz	a4,1648 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    1640:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1644:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1648:	fef696e3          	bne	a3,a5,1634 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    164c:	00050023          	sb	zero,0(a0)
}
    1650:	04010113          	addi	sp,sp,64
    1654:	00008067          	ret

00001658 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1658:	34011073          	csrw	mscratch,sp
    165c:	f8010113          	addi	sp,sp,-128
    1660:	00112223          	sw	ra,4(sp)
    1664:	340110f3          	csrrw	ra,mscratch,sp
    1668:	00112423          	sw	ra,8(sp)
    166c:	00312623          	sw	gp,12(sp)
    1670:	00412823          	sw	tp,16(sp)
    1674:	00512a23          	sw	t0,20(sp)
    1678:	00612c23          	sw	t1,24(sp)
    167c:	00712e23          	sw	t2,28(sp)
    1680:	02812023          	sw	s0,32(sp)
    1684:	02912223          	sw	s1,36(sp)
    1688:	02a12423          	sw	a0,40(sp)
    168c:	02b12623          	sw	a1,44(sp)
    1690:	02c12823          	sw	a2,48(sp)
    1694:	02d12a23          	sw	a3,52(sp)
    1698:	02e12c23          	sw	a4,56(sp)
    169c:	02f12e23          	sw	a5,60(sp)
    16a0:	05012023          	sw	a6,64(sp)
    16a4:	05112223          	sw	a7,68(sp)
    16a8:	05212423          	sw	s2,72(sp)
    16ac:	05312623          	sw	s3,76(sp)
    16b0:	05412823          	sw	s4,80(sp)
    16b4:	05512a23          	sw	s5,84(sp)
    16b8:	05612c23          	sw	s6,88(sp)
    16bc:	05712e23          	sw	s7,92(sp)
    16c0:	07812023          	sw	s8,96(sp)
    16c4:	07912223          	sw	s9,100(sp)
    16c8:	07a12423          	sw	s10,104(sp)
    16cc:	07b12623          	sw	s11,108(sp)
    16d0:	07c12823          	sw	t3,112(sp)
    16d4:	07d12a23          	sw	t4,116(sp)
    16d8:	07e12c23          	sw	t5,120(sp)
    16dc:	07f12e23          	sw	t6,124(sp)
    16e0:	34202573          	csrr	a0,mcause
    16e4:	01855593          	srli	a1,a0,0x18
    16e8:	01f57613          	andi	a2,a0,31
    16ec:	00261613          	slli	a2,a2,0x2
    16f0:	00b60633          	add	a2,a2,a1
    16f4:	80002517          	auipc	a0,0x80002
    16f8:	54450513          	addi	a0,a0,1348 # 80003c38 <__neorv32_rte_vector_lut>
    16fc:	00a60633          	add	a2,a2,a0
    1700:	00062603          	lw	a2,0(a2)
    1704:	000600e7          	jalr	a2
    1708:	34202573          	csrr	a0,mcause
    170c:	00054c63          	bltz	a0,1724 <__neorv32_rte_core+0xcc>
    1710:	00100593          	li	a1,1
    1714:	00b50863          	beq	a0,a1,1724 <__neorv32_rte_core+0xcc>
    1718:	341025f3          	csrr	a1,mepc
    171c:	00458513          	addi	a0,a1,4
    1720:	34151073          	csrw	mepc,a0
    1724:	00412083          	lw	ra,4(sp)
    1728:	00c12183          	lw	gp,12(sp)
    172c:	01012203          	lw	tp,16(sp)
    1730:	01412283          	lw	t0,20(sp)
    1734:	01812303          	lw	t1,24(sp)
    1738:	01c12383          	lw	t2,28(sp)
    173c:	02012403          	lw	s0,32(sp)
    1740:	02412483          	lw	s1,36(sp)
    1744:	02812503          	lw	a0,40(sp)
    1748:	02c12583          	lw	a1,44(sp)
    174c:	03012603          	lw	a2,48(sp)
    1750:	03412683          	lw	a3,52(sp)
    1754:	03812703          	lw	a4,56(sp)
    1758:	03c12783          	lw	a5,60(sp)
    175c:	04012803          	lw	a6,64(sp)
    1760:	04412883          	lw	a7,68(sp)
    1764:	04812903          	lw	s2,72(sp)
    1768:	04c12983          	lw	s3,76(sp)
    176c:	05012a03          	lw	s4,80(sp)
    1770:	05412a83          	lw	s5,84(sp)
    1774:	05812b03          	lw	s6,88(sp)
    1778:	05c12b83          	lw	s7,92(sp)
    177c:	06012c03          	lw	s8,96(sp)
    1780:	06412c83          	lw	s9,100(sp)
    1784:	06812d03          	lw	s10,104(sp)
    1788:	06c12d83          	lw	s11,108(sp)
    178c:	07012e03          	lw	t3,112(sp)
    1790:	07412e83          	lw	t4,116(sp)
    1794:	07812f03          	lw	t5,120(sp)
    1798:	07c12f83          	lw	t6,124(sp)
    179c:	00812103          	lw	sp,8(sp)
    17a0:	30200073          	mret

000017a4 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    17a4:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a8:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    17ac:	02112e23          	sw	ra,60(sp)
    17b0:	02912a23          	sw	s1,52(sp)
    17b4:	03212823          	sw	s2,48(sp)
    17b8:	03312623          	sw	s3,44(sp)
    17bc:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c0:	00d000ef          	jal	1fcc <neorv32_uart_available>
    17c4:	0c051463          	bnez	a0,188c <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    17c8:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    17cc:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d0:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    17d4:	08078e63          	beqz	a5,1870 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d8:	7f4000ef          	jal	1fcc <neorv32_uart_available>
    17dc:	0c051263          	bnez	a0,18a0 <__neorv32_rte_panic+0xfc>
    17e0:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    17e4:	00b7d713          	srli	a4,a5,0xb
    17e8:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17ec:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    17f0:	04070263          	beqz	a4,1834 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f4:	7d8000ef          	jal	1fcc <neorv32_uart_available>
    17f8:	0a051e63          	bnez	a0,18b4 <__neorv32_rte_panic+0x110>
    17fc:	34202973          	csrr	s2,mcause
  switch (cause) {
    1800:	00b00793          	li	a5,11
    1804:	0527fa63          	bgeu	a5,s2,1858 <__neorv32_rte_panic+0xb4>
    1808:	800007b7          	lui	a5,0x80000
    180c:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1810:	00f907b3          	add	a5,s2,a5
    1814:	01c00713          	li	a4,28
    1818:	0af76863          	bltu	a4,a5,18c8 <__neorv32_rte_panic+0x124>
    181c:	00003737          	lui	a4,0x3
    1820:	00279793          	slli	a5,a5,0x2
    1824:	8f470713          	addi	a4,a4,-1804 # 28f4 <__fini_array_end+0x3a8>
    1828:	00e787b3          	add	a5,a5,a4
    182c:	0007a783          	lw	a5,0(a5)
    1830:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1834:	798000ef          	jal	1fcc <neorv32_uart_available>
    1838:	fc0502e3          	beqz	a0,17fc <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    183c:	000025b7          	lui	a1,0x2
    1840:	60058593          	addi	a1,a1,1536 # 2600 <__fini_array_end+0xb4>
    1844:	fff50537          	lui	a0,0xfff50
    1848:	06d000ef          	jal	20b4 <neorv32_uart_puts>
    184c:	34202973          	csrr	s2,mcause
  switch (cause) {
    1850:	00b00793          	li	a5,11
    1854:	fb27eae3          	bltu	a5,s2,1808 <__neorv32_rte_panic+0x64>
    1858:	00003737          	lui	a4,0x3
    185c:	00291793          	slli	a5,s2,0x2
    1860:	96870713          	addi	a4,a4,-1688 # 2968 <__fini_array_end+0x41c>
    1864:	00e787b3          	add	a5,a5,a4
    1868:	0007a783          	lw	a5,0(a5)
    186c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1870:	75c000ef          	jal	1fcc <neorv32_uart_available>
    1874:	f60506e3          	beqz	a0,17e0 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1878:	000025b7          	lui	a1,0x2
    187c:	5f458593          	addi	a1,a1,1524 # 25f4 <__fini_array_end+0xa8>
    1880:	fff50537          	lui	a0,0xfff50
    1884:	031000ef          	jal	20b4 <neorv32_uart_puts>
}
    1888:	f59ff06f          	j	17e0 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    188c:	000025b7          	lui	a1,0x2
    1890:	5d058593          	addi	a1,a1,1488 # 25d0 <__fini_array_end+0x84>
    1894:	fff50537          	lui	a0,0xfff50
    1898:	01d000ef          	jal	20b4 <neorv32_uart_puts>
}
    189c:	f2dff06f          	j	17c8 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a0:	000025b7          	lui	a1,0x2
    18a4:	5ec58593          	addi	a1,a1,1516 # 25ec <__fini_array_end+0xa0>
    18a8:	fff50537          	lui	a0,0xfff50
    18ac:	009000ef          	jal	20b4 <neorv32_uart_puts>
}
    18b0:	f31ff06f          	j	17e0 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    18b4:	000025b7          	lui	a1,0x2
    18b8:	5fc58593          	addi	a1,a1,1532 # 25fc <__fini_array_end+0xb0>
    18bc:	fff50537          	lui	a0,0xfff50
    18c0:	7f4000ef          	jal	20b4 <neorv32_uart_puts>
}
    18c4:	f39ff06f          	j	17fc <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c8:	fff50537          	lui	a0,0xfff50
    18cc:	700000ef          	jal	1fcc <neorv32_uart_available>
    18d0:	64051863          	bnez	a0,1f20 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    18d4:	000034b7          	lui	s1,0x3
    18d8:	8e048493          	addi	s1,s1,-1824 # 28e0 <__fini_array_end+0x394>
    18dc:	0004a583          	lw	a1,0(s1)
    18e0:	0044a603          	lw	a2,4(s1)
    18e4:	0084a683          	lw	a3,8(s1)
    18e8:	00c4a703          	lw	a4,12(s1)
    18ec:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    18f4:	00b12623          	sw	a1,12(sp)
    18f8:	00c12823          	sw	a2,16(sp)
    18fc:	00d12a23          	sw	a3,20(sp)
    1900:	00e12c23          	sw	a4,24(sp)
    1904:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1908:	6c4000ef          	jal	1fcc <neorv32_uart_available>
    190c:	50051c63          	bnez	a0,1e24 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1910:	00100993          	li	s3,1
    1914:	0480006f          	j	195c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1918:	fff50537          	lui	a0,0xfff50
    191c:	000034b7          	lui	s1,0x3
    1920:	6ac000ef          	jal	1fcc <neorv32_uart_available>
    1924:	8e048493          	addi	s1,s1,-1824 # 28e0 <__fini_array_end+0x394>
    1928:	fe0504e3          	beqz	a0,1910 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    192c:	000025b7          	lui	a1,0x2
    1930:	63458593          	addi	a1,a1,1588 # 2634 <__fini_array_end+0xe8>
    1934:	fff50537          	lui	a0,0xfff50
    1938:	77c000ef          	jal	20b4 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    193c:	00100993          	li	s3,1
    1940:	01c0006f          	j	195c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1944:	fff50537          	lui	a0,0xfff50
    1948:	684000ef          	jal	1fcc <neorv32_uart_available>
    194c:	5e051463          	bnez	a0,1f34 <__neorv32_rte_panic_halt+0x4a8>
    1950:	000034b7          	lui	s1,0x3
  uint32_t fatal = 0;
    1954:	00000993          	li	s3,0
    1958:	8e048493          	addi	s1,s1,-1824 # 28e0 <__fini_array_end+0x394>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    195c:	fff50537          	lui	a0,0xfff50
    1960:	66c000ef          	jal	1fcc <neorv32_uart_available>
    1964:	58051063          	bnez	a0,1ee4 <__neorv32_rte_panic_halt+0x458>
    1968:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    196c:	0004a583          	lw	a1,0(s1)
    1970:	0044a603          	lw	a2,4(s1)
    1974:	0084a683          	lw	a3,8(s1)
    1978:	00c4a703          	lw	a4,12(s1)
    197c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1980:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1984:	00b12623          	sw	a1,12(sp)
    1988:	00c12823          	sw	a2,16(sp)
    198c:	00d12a23          	sw	a3,20(sp)
    1990:	00e12c23          	sw	a4,24(sp)
    1994:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1998:	634000ef          	jal	1fcc <neorv32_uart_available>
    199c:	4e051863          	bnez	a0,1e8c <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19a0:	fff50537          	lui	a0,0xfff50
    19a4:	628000ef          	jal	1fcc <neorv32_uart_available>
    19a8:	4c051863          	bnez	a0,1e78 <__neorv32_rte_panic_halt+0x3ec>
    19ac:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    19b0:	0004a583          	lw	a1,0(s1)
    19b4:	0044a603          	lw	a2,4(s1)
    19b8:	0084a683          	lw	a3,8(s1)
    19bc:	00c4a703          	lw	a4,12(s1)
    19c0:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c4:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    19c8:	00b12623          	sw	a1,12(sp)
    19cc:	00c12823          	sw	a2,16(sp)
    19d0:	00d12a23          	sw	a3,20(sp)
    19d4:	00e12c23          	sw	a4,24(sp)
    19d8:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19dc:	5f0000ef          	jal	1fcc <neorv32_uart_available>
    19e0:	02051a63          	bnez	a0,1a14 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    19e4:	08094063          	bltz	s2,1a64 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    19e8:	08099c63          	bnez	s3,1a80 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19ec:	fff50537          	lui	a0,0xfff50
    19f0:	5dc000ef          	jal	1fcc <neorv32_uart_available>
    19f4:	0a051663          	bnez	a0,1aa0 <__neorv32_rte_panic_halt+0x14>
}
    19f8:	03c12083          	lw	ra,60(sp)
    19fc:	03412483          	lw	s1,52(sp)
    1a00:	03012903          	lw	s2,48(sp)
    1a04:	02c12983          	lw	s3,44(sp)
    1a08:	02812a03          	lw	s4,40(sp)
    1a0c:	04010113          	addi	sp,sp,64
    1a10:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1a14:	03000593          	li	a1,48
    1a18:	fff50537          	lui	a0,0xfff50
    1a1c:	02812c23          	sw	s0,56(sp)
    1a20:	680000ef          	jal	20a0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1a24:	07800593          	li	a1,120
    1a28:	fff50537          	lui	a0,0xfff50
    1a2c:	674000ef          	jal	20a0 <neorv32_uart_putc>
    1a30:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1a34:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a38:	008a57b3          	srl	a5,s4,s0
    1a3c:	00f7f793          	andi	a5,a5,15
    1a40:	02078793          	addi	a5,a5,32
    1a44:	002787b3          	add	a5,a5,sp
    1a48:	fec7c583          	lbu	a1,-20(a5)
    1a4c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1a50:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a54:	64c000ef          	jal	20a0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1a58:	fe9410e3          	bne	s0,s1,1a38 <__neorv32_rte_panic+0x294>
    1a5c:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1a60:	f80954e3          	bgez	s2,19e8 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a64:	fff50537          	lui	a0,0xfff50
    1a68:	564000ef          	jal	1fcc <neorv32_uart_available>
    1a6c:	4a051063          	bnez	a0,1f0c <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1a70:	00100793          	li	a5,1
    1a74:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a78:	3047b073          	csrc	mie,a5
  if (fatal) {
    1a7c:	f60988e3          	beqz	s3,19ec <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a80:	fff50537          	lui	a0,0xfff50
    1a84:	548000ef          	jal	1fcc <neorv32_uart_available>
    1a88:	46051863          	bnez	a0,1ef8 <__neorv32_rte_panic_halt+0x46c>

00001a8c <__neorv32_rte_panic_halt>:
    asm volatile (
    1a8c:	10500073          	wfi
    1a90:	ffdff06f          	j	1a8c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	534000ef          	jal	1fcc <neorv32_uart_available>
    1a9c:	f4050ee3          	beqz	a0,19f8 <__neorv32_rte_panic+0x254>
}
    1aa0:	03c12083          	lw	ra,60(sp)
    1aa4:	03412483          	lw	s1,52(sp)
    1aa8:	03012903          	lw	s2,48(sp)
    1aac:	02c12983          	lw	s3,44(sp)
    1ab0:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1ab4:	000035b7          	lui	a1,0x3
    1ab8:	8c458593          	addi	a1,a1,-1852 # 28c4 <__fini_array_end+0x378>
    1abc:	fff50537          	lui	a0,0xfff50
}
    1ac0:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac4:	5f00006f          	j	20b4 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ac8:	fff50537          	lui	a0,0xfff50
    1acc:	500000ef          	jal	1fcc <neorv32_uart_available>
    1ad0:	46051c63          	bnez	a0,1f48 <__neorv32_rte_panic_halt+0x4bc>
    1ad4:	000034b7          	lui	s1,0x3
    1ad8:	8e048493          	addi	s1,s1,-1824 # 28e0 <__fini_array_end+0x394>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1adc:	00100993          	li	s3,1
    1ae0:	e7dff06f          	j	195c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ae4:	fff50537          	lui	a0,0xfff50
    1ae8:	4e4000ef          	jal	1fcc <neorv32_uart_available>
    1aec:	e60502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1af0:	000025b7          	lui	a1,0x2
    1af4:	69858593          	addi	a1,a1,1688 # 2698 <__fini_array_end+0x14c>
    1af8:	fff50537          	lui	a0,0xfff50
    1afc:	5b8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1b00:	e51ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b04:	fff50537          	lui	a0,0xfff50
    1b08:	4c4000ef          	jal	1fcc <neorv32_uart_available>
    1b0c:	e40502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b10:	000025b7          	lui	a1,0x2
    1b14:	6b458593          	addi	a1,a1,1716 # 26b4 <__fini_array_end+0x168>
    1b18:	fff50537          	lui	a0,0xfff50
    1b1c:	598000ef          	jal	20b4 <neorv32_uart_puts>
}
    1b20:	e31ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b24:	fff50537          	lui	a0,0xfff50
    1b28:	4a4000ef          	jal	1fcc <neorv32_uart_available>
    1b2c:	e20502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b30:	000025b7          	lui	a1,0x2
    1b34:	6c858593          	addi	a1,a1,1736 # 26c8 <__fini_array_end+0x17c>
    1b38:	fff50537          	lui	a0,0xfff50
    1b3c:	578000ef          	jal	20b4 <neorv32_uart_puts>
}
    1b40:	e11ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b44:	fff50537          	lui	a0,0xfff50
    1b48:	484000ef          	jal	1fcc <neorv32_uart_available>
    1b4c:	e00502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b50:	000025b7          	lui	a1,0x2
    1b54:	6e858593          	addi	a1,a1,1768 # 26e8 <__fini_array_end+0x19c>
    1b58:	fff50537          	lui	a0,0xfff50
    1b5c:	558000ef          	jal	20b4 <neorv32_uart_puts>
}
    1b60:	df1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b64:	fff50537          	lui	a0,0xfff50
    1b68:	464000ef          	jal	1fcc <neorv32_uart_available>
    1b6c:	de0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b70:	000025b7          	lui	a1,0x2
    1b74:	66c58593          	addi	a1,a1,1644 # 266c <__fini_array_end+0x120>
    1b78:	fff50537          	lui	a0,0xfff50
    1b7c:	538000ef          	jal	20b4 <neorv32_uart_puts>
}
    1b80:	dd1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b84:	fff50537          	lui	a0,0xfff50
    1b88:	444000ef          	jal	1fcc <neorv32_uart_available>
    1b8c:	dc0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b90:	000025b7          	lui	a1,0x2
    1b94:	68458593          	addi	a1,a1,1668 # 2684 <__fini_array_end+0x138>
    1b98:	fff50537          	lui	a0,0xfff50
    1b9c:	518000ef          	jal	20b4 <neorv32_uart_puts>
}
    1ba0:	db1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ba4:	fff50537          	lui	a0,0xfff50
    1ba8:	424000ef          	jal	1fcc <neorv32_uart_available>
    1bac:	da0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bb0:	000025b7          	lui	a1,0x2
    1bb4:	65458593          	addi	a1,a1,1620 # 2654 <__fini_array_end+0x108>
    1bb8:	fff50537          	lui	a0,0xfff50
    1bbc:	4f8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1bc0:	d91ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bc4:	fff50537          	lui	a0,0xfff50
    1bc8:	404000ef          	jal	1fcc <neorv32_uart_available>
    1bcc:	d80502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bd0:	000025b7          	lui	a1,0x2
    1bd4:	73458593          	addi	a1,a1,1844 # 2734 <__fini_array_end+0x1e8>
    1bd8:	fff50537          	lui	a0,0xfff50
    1bdc:	4d8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1be0:	d71ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1be4:	fff50537          	lui	a0,0xfff50
    1be8:	3e4000ef          	jal	1fcc <neorv32_uart_available>
    1bec:	d60502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bf0:	000025b7          	lui	a1,0x2
    1bf4:	72058593          	addi	a1,a1,1824 # 2720 <__fini_array_end+0x1d4>
    1bf8:	fff50537          	lui	a0,0xfff50
    1bfc:	4b8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1c00:	d51ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c04:	fff50537          	lui	a0,0xfff50
    1c08:	3c4000ef          	jal	1fcc <neorv32_uart_available>
    1c0c:	d40502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c10:	000035b7          	lui	a1,0x3
    1c14:	84858593          	addi	a1,a1,-1976 # 2848 <__fini_array_end+0x2fc>
    1c18:	fff50537          	lui	a0,0xfff50
    1c1c:	498000ef          	jal	20b4 <neorv32_uart_puts>
}
    1c20:	d31ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c24:	fff50537          	lui	a0,0xfff50
    1c28:	3a4000ef          	jal	1fcc <neorv32_uart_available>
    1c2c:	d20502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c30:	000025b7          	lui	a1,0x2
    1c34:	77058593          	addi	a1,a1,1904 # 2770 <__fini_array_end+0x224>
    1c38:	fff50537          	lui	a0,0xfff50
    1c3c:	478000ef          	jal	20b4 <neorv32_uart_puts>
}
    1c40:	d11ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c44:	fff50537          	lui	a0,0xfff50
    1c48:	384000ef          	jal	1fcc <neorv32_uart_available>
    1c4c:	d00502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c50:	000035b7          	lui	a1,0x3
    1c54:	83858593          	addi	a1,a1,-1992 # 2838 <__fini_array_end+0x2ec>
    1c58:	fff50537          	lui	a0,0xfff50
    1c5c:	458000ef          	jal	20b4 <neorv32_uart_puts>
}
    1c60:	cf1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c64:	fff50537          	lui	a0,0xfff50
    1c68:	364000ef          	jal	1fcc <neorv32_uart_available>
    1c6c:	ce0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c70:	000025b7          	lui	a1,0x2
    1c74:	76058593          	addi	a1,a1,1888 # 2760 <__fini_array_end+0x214>
    1c78:	fff50537          	lui	a0,0xfff50
    1c7c:	438000ef          	jal	20b4 <neorv32_uart_puts>
}
    1c80:	cd1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c84:	fff50537          	lui	a0,0xfff50
    1c88:	344000ef          	jal	1fcc <neorv32_uart_available>
    1c8c:	cc0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c90:	000025b7          	lui	a1,0x2
    1c94:	74c58593          	addi	a1,a1,1868 # 274c <__fini_array_end+0x200>
    1c98:	fff50537          	lui	a0,0xfff50
    1c9c:	418000ef          	jal	20b4 <neorv32_uart_puts>
}
    1ca0:	cb1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ca4:	fff50537          	lui	a0,0xfff50
    1ca8:	324000ef          	jal	1fcc <neorv32_uart_available>
    1cac:	ca0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cb0:	000035b7          	lui	a1,0x3
    1cb4:	82458593          	addi	a1,a1,-2012 # 2824 <__fini_array_end+0x2d8>
    1cb8:	fff50537          	lui	a0,0xfff50
    1cbc:	3f8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1cc0:	c91ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cc4:	fff50537          	lui	a0,0xfff50
    1cc8:	304000ef          	jal	1fcc <neorv32_uart_available>
    1ccc:	c80502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cd0:	000035b7          	lui	a1,0x3
    1cd4:	81458593          	addi	a1,a1,-2028 # 2814 <__fini_array_end+0x2c8>
    1cd8:	fff50537          	lui	a0,0xfff50
    1cdc:	3d8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1ce0:	c71ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ce4:	fff50537          	lui	a0,0xfff50
    1ce8:	2e4000ef          	jal	1fcc <neorv32_uart_available>
    1cec:	c60502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cf0:	000035b7          	lui	a1,0x3
    1cf4:	80458593          	addi	a1,a1,-2044 # 2804 <__fini_array_end+0x2b8>
    1cf8:	fff50537          	lui	a0,0xfff50
    1cfc:	3b8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1d00:	c51ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d04:	fff50537          	lui	a0,0xfff50
    1d08:	2c4000ef          	jal	1fcc <neorv32_uart_available>
    1d0c:	c40502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d10:	000025b7          	lui	a1,0x2
    1d14:	7f458593          	addi	a1,a1,2036 # 27f4 <__fini_array_end+0x2a8>
    1d18:	fff50537          	lui	a0,0xfff50
    1d1c:	398000ef          	jal	20b4 <neorv32_uart_puts>
}
    1d20:	c31ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d24:	fff50537          	lui	a0,0xfff50
    1d28:	2a4000ef          	jal	1fcc <neorv32_uart_available>
    1d2c:	c20502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d30:	000025b7          	lui	a1,0x2
    1d34:	7e458593          	addi	a1,a1,2020 # 27e4 <__fini_array_end+0x298>
    1d38:	fff50537          	lui	a0,0xfff50
    1d3c:	378000ef          	jal	20b4 <neorv32_uart_puts>
}
    1d40:	c11ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d44:	fff50537          	lui	a0,0xfff50
    1d48:	284000ef          	jal	1fcc <neorv32_uart_available>
    1d4c:	c00502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d50:	000025b7          	lui	a1,0x2
    1d54:	7d458593          	addi	a1,a1,2004 # 27d4 <__fini_array_end+0x288>
    1d58:	fff50537          	lui	a0,0xfff50
    1d5c:	358000ef          	jal	20b4 <neorv32_uart_puts>
}
    1d60:	bf1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d64:	fff50537          	lui	a0,0xfff50
    1d68:	264000ef          	jal	1fcc <neorv32_uart_available>
    1d6c:	be0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d70:	000025b7          	lui	a1,0x2
    1d74:	7c458593          	addi	a1,a1,1988 # 27c4 <__fini_array_end+0x278>
    1d78:	fff50537          	lui	a0,0xfff50
    1d7c:	338000ef          	jal	20b4 <neorv32_uart_puts>
}
    1d80:	bd1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d84:	fff50537          	lui	a0,0xfff50
    1d88:	244000ef          	jal	1fcc <neorv32_uart_available>
    1d8c:	bc0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d90:	000025b7          	lui	a1,0x2
    1d94:	7b458593          	addi	a1,a1,1972 # 27b4 <__fini_array_end+0x268>
    1d98:	fff50537          	lui	a0,0xfff50
    1d9c:	318000ef          	jal	20b4 <neorv32_uart_puts>
}
    1da0:	bb1ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1da4:	fff50537          	lui	a0,0xfff50
    1da8:	224000ef          	jal	1fcc <neorv32_uart_available>
    1dac:	ba0502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1db0:	000025b7          	lui	a1,0x2
    1db4:	7a058593          	addi	a1,a1,1952 # 27a0 <__fini_array_end+0x254>
    1db8:	fff50537          	lui	a0,0xfff50
    1dbc:	2f8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1dc0:	b91ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dc4:	fff50537          	lui	a0,0xfff50
    1dc8:	204000ef          	jal	1fcc <neorv32_uart_available>
    1dcc:	b80502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dd0:	000025b7          	lui	a1,0x2
    1dd4:	79058593          	addi	a1,a1,1936 # 2790 <__fini_array_end+0x244>
    1dd8:	fff50537          	lui	a0,0xfff50
    1ddc:	2d8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1de0:	b71ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1de4:	fff50537          	lui	a0,0xfff50
    1de8:	1e4000ef          	jal	1fcc <neorv32_uart_available>
    1dec:	b60502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1df0:	000025b7          	lui	a1,0x2
    1df4:	78058593          	addi	a1,a1,1920 # 2780 <__fini_array_end+0x234>
    1df8:	fff50537          	lui	a0,0xfff50
    1dfc:	2b8000ef          	jal	20b4 <neorv32_uart_puts>
}
    1e00:	b51ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e04:	fff50537          	lui	a0,0xfff50
    1e08:	1c4000ef          	jal	1fcc <neorv32_uart_available>
    1e0c:	b40502e3          	beqz	a0,1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e10:	000025b7          	lui	a1,0x2
    1e14:	70858593          	addi	a1,a1,1800 # 2708 <__fini_array_end+0x1bc>
    1e18:	fff50537          	lui	a0,0xfff50
    1e1c:	298000ef          	jal	20b4 <neorv32_uart_puts>
}
    1e20:	b31ff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1e24:	03000593          	li	a1,48
    1e28:	fff50537          	lui	a0,0xfff50
    1e2c:	02812c23          	sw	s0,56(sp)
    1e30:	270000ef          	jal	20a0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1e34:	07800593          	li	a1,120
    1e38:	fff50537          	lui	a0,0xfff50
    1e3c:	264000ef          	jal	20a0 <neorv32_uart_putc>
    1e40:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1e44:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e48:	008957b3          	srl	a5,s2,s0
    1e4c:	00f7f793          	andi	a5,a5,15
    1e50:	02078793          	addi	a5,a5,32
    1e54:	002787b3          	add	a5,a5,sp
    1e58:	fec7c583          	lbu	a1,-20(a5)
    1e5c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1e60:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e64:	23c000ef          	jal	20a0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e68:	ff3410e3          	bne	s0,s3,1e48 <__neorv32_rte_panic_halt+0x3bc>
    1e6c:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1e70:	00100993          	li	s3,1
    1e74:	ae9ff06f          	j	195c <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e78:	000035b7          	lui	a1,0x3
    1e7c:	87458593          	addi	a1,a1,-1932 # 2874 <__fini_array_end+0x328>
    1e80:	fff50537          	lui	a0,0xfff50
    1e84:	230000ef          	jal	20b4 <neorv32_uart_puts>
}
    1e88:	b25ff06f          	j	19ac <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1e8c:	03000593          	li	a1,48
    1e90:	fff50537          	lui	a0,0xfff50
    1e94:	02812c23          	sw	s0,56(sp)
    1e98:	03512223          	sw	s5,36(sp)
    1e9c:	204000ef          	jal	20a0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ea0:	07800593          	li	a1,120
    1ea4:	fff50537          	lui	a0,0xfff50
    1ea8:	1f8000ef          	jal	20a0 <neorv32_uart_putc>
    1eac:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1eb0:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1eb4:	008a57b3          	srl	a5,s4,s0
    1eb8:	00f7f793          	andi	a5,a5,15
    1ebc:	02078793          	addi	a5,a5,32
    1ec0:	002787b3          	add	a5,a5,sp
    1ec4:	fec7c583          	lbu	a1,-20(a5)
    1ec8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1ecc:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1ed0:	1d0000ef          	jal	20a0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1ed4:	ff5410e3          	bne	s0,s5,1eb4 <__neorv32_rte_panic_halt+0x428>
    1ed8:	03812403          	lw	s0,56(sp)
    1edc:	02412a83          	lw	s5,36(sp)
    1ee0:	ac1ff06f          	j	19a0 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ee4:	000035b7          	lui	a1,0x3
    1ee8:	86c58593          	addi	a1,a1,-1940 # 286c <__fini_array_end+0x320>
    1eec:	fff50537          	lui	a0,0xfff50
    1ef0:	1c4000ef          	jal	20b4 <neorv32_uart_puts>
}
    1ef4:	a75ff06f          	j	1968 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ef8:	000035b7          	lui	a1,0x3
    1efc:	89458593          	addi	a1,a1,-1900 # 2894 <__fini_array_end+0x348>
    1f00:	fff50537          	lui	a0,0xfff50
    1f04:	1b0000ef          	jal	20b4 <neorv32_uart_puts>
}
    1f08:	b85ff06f          	j	1a8c <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f0c:	000035b7          	lui	a1,0x3
    1f10:	87c58593          	addi	a1,a1,-1924 # 287c <__fini_array_end+0x330>
    1f14:	fff50537          	lui	a0,0xfff50
    1f18:	19c000ef          	jal	20b4 <neorv32_uart_puts>
}
    1f1c:	b55ff06f          	j	1a70 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f20:	000035b7          	lui	a1,0x3
    1f24:	85858593          	addi	a1,a1,-1960 # 2858 <__fini_array_end+0x30c>
    1f28:	fff50537          	lui	a0,0xfff50
    1f2c:	188000ef          	jal	20b4 <neorv32_uart_puts>
}
    1f30:	9a5ff06f          	j	18d4 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f34:	000025b7          	lui	a1,0x2
    1f38:	62058593          	addi	a1,a1,1568 # 2620 <__fini_array_end+0xd4>
    1f3c:	fff50537          	lui	a0,0xfff50
    1f40:	174000ef          	jal	20b4 <neorv32_uart_puts>
}
    1f44:	a0dff06f          	j	1950 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f48:	000025b7          	lui	a1,0x2
    1f4c:	60458593          	addi	a1,a1,1540 # 2604 <__fini_array_end+0xb8>
    1f50:	fff50537          	lui	a0,0xfff50
    1f54:	160000ef          	jal	20b4 <neorv32_uart_puts>
    1f58:	b7dff06f          	j	1ad4 <__neorv32_rte_panic_halt+0x48>

00001f5c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1f5c:	000027b7          	lui	a5,0x2
    1f60:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x5c>
    1f64:	30079073          	csrw	mstatus,a5
    1f68:	00000793          	li	a5,0
    1f6c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1f70:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1f74:	04079063          	bnez	a5,1fb4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f78:	000015b7          	lui	a1,0x1
    1f7c:	80004637          	lui	a2,0x80004
    1f80:	7a458593          	addi	a1,a1,1956 # 17a4 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1f84:	00000713          	li	a4,0
    1f88:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    1f8c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f90:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f94:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f98:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f9c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1fa0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1fa4:	00f607b3          	add	a5,a2,a5
    1fa8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1fac:	00170713          	addi	a4,a4,1
    1fb0:	fea710e3          	bne	a4,a0,1f90 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1fb4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1fb8:	000017b7          	lui	a5,0x1
    1fbc:	65878793          	addi	a5,a5,1624 # 1658 <__neorv32_rte_core>
    1fc0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1fc4:	30579073          	csrw	mtvec,a5
}
    1fc8:	00008067          	ret

00001fcc <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1fcc:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1fd0:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1fd4:	02e50463          	beq	a0,a4,1ffc <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1fd8:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1fdc:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1fe0:	00e78463          	beq	a5,a4,1fe8 <neorv32_uart_available+0x1c>
  }
}
    1fe4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1fe8:	fffe07b7          	lui	a5,0xfffe0
    1fec:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1ff0:	020007b7          	lui	a5,0x2000
    1ff4:	00f57533          	and	a0,a0,a5
}
    1ff8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1ffc:	fffe07b7          	lui	a5,0xfffe0
    2000:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    2004:	000207b7          	lui	a5,0x20
    2008:	00f57533          	and	a0,a0,a5
    200c:	00008067          	ret

00002010 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    2010:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    2014:	fffe07b7          	lui	a5,0xfffe0
    2018:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    201c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    2020:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    2024:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    2028:	00000693          	li	a3,0
    202c:	02f77c63          	bgeu	a4,a5,2064 <neorv32_uart_setup+0x54>
    2030:	3ff00593          	li	a1,1023
    2034:	0100006f          	j	2044 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    2038:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    203c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2040:	00f5fe63          	bgeu	a1,a5,205c <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    2044:	ffe68713          	addi	a4,a3,-2
    2048:	ffd77713          	andi	a4,a4,-3
    204c:	fe0716e3          	bnez	a4,2038 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    2050:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    2054:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2058:	fef5e6e3          	bltu	a1,a5,2044 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    205c:	00369693          	slli	a3,a3,0x3
    2060:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2064:	fff78793          	addi	a5,a5,-1
    2068:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    206c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2070:	00679793          	slli	a5,a5,0x6
    2074:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd4cc>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2078:	00e67733          	and	a4,a2,a4
    207c:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2080:	00b7f7b3          	and	a5,a5,a1
    2084:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2088:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    208c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2090:	00d50463          	beq	a0,a3,2098 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2094:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    2098:	00e52023          	sw	a4,0(a0)
}
    209c:	00008067          	ret

000020a0 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20a0:	00052783          	lw	a5,0(a0)
    20a4:	00c79713          	slli	a4,a5,0xc
    20a8:	fe075ce3          	bgez	a4,20a0 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20ac:	00b52223          	sw	a1,4(a0)
}
    20b0:	00008067          	ret

000020b4 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    20b4:	0005c683          	lbu	a3,0(a1)
    20b8:	00158613          	addi	a2,a1,1
    20bc:	02068663          	beqz	a3,20e8 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    20c0:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20c4:	00d00813          	li	a6,13
    if (c == '\n') {
    20c8:	02b68263          	beq	a3,a1,20ec <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20cc:	00052783          	lw	a5,0(a0)
    20d0:	00c79713          	slli	a4,a5,0xc
    20d4:	fe075ce3          	bgez	a4,20cc <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20d8:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    20dc:	00064683          	lbu	a3,0(a2)
    20e0:	00160613          	addi	a2,a2,1
    20e4:	fe0692e3          	bnez	a3,20c8 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    20e8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20ec:	00052783          	lw	a5,0(a0)
    20f0:	00c79713          	slli	a4,a5,0xc
    20f4:	fe075ce3          	bgez	a4,20ec <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20f8:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20fc:	fd1ff06f          	j	20cc <neorv32_uart_puts+0x18>

00002100 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2100:	fa010113          	addi	sp,sp,-96
    2104:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    2108:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    210c:	00012623          	sw	zero,12(sp)
    2110:	00012823          	sw	zero,16(sp)
    2114:	00012a23          	sw	zero,20(sp)
    2118:	00012c23          	sw	zero,24(sp)
    211c:	00012e23          	sw	zero,28(sp)
    2120:	02012023          	sw	zero,32(sp)
    2124:	02012223          	sw	zero,36(sp)
    2128:	02012423          	sw	zero,40(sp)
    212c:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    2130:	0c070663          	beqz	a4,21fc <neorv32_uart_vprintf+0xfc>
    2134:	05212823          	sw	s2,80(sp)
    2138:	05312623          	sw	s3,76(sp)
    213c:	00003937          	lui	s2,0x3
    2140:	000039b7          	lui	s3,0x3
    2144:	04812c23          	sw	s0,88(sp)
    2148:	04912a23          	sw	s1,84(sp)
    214c:	05412423          	sw	s4,72(sp)
    2150:	05512223          	sw	s5,68(sp)
    2154:	00060813          	mv	a6,a2
    2158:	05612023          	sw	s6,64(sp)
    215c:	03712e23          	sw	s7,60(sp)
    2160:	00050413          	mv	s0,a0
    2164:	00158613          	addi	a2,a1,1
    2168:	02500493          	li	s1,37
    216c:	00a00a93          	li	s5,10
    2170:	9f190913          	addi	s2,s2,-1551 # 29f1 <_ctype_+0x1>
    2174:	00100a13          	li	s4,1
    2178:	99898993          	addi	s3,s3,-1640 # 2998 <__fini_array_end+0x44c>
    if (c == '%') {
    217c:	2a971c63          	bne	a4,s1,2434 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    2180:	0015c783          	lbu	a5,1(a1)
    2184:	00258b13          	addi	s6,a1,2
    2188:	01278733          	add	a4,a5,s2
    218c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2190:	00377713          	andi	a4,a4,3
    2194:	09470c63          	beq	a4,s4,222c <neorv32_uart_vprintf+0x12c>
      switch (c) {
    2198:	02978063          	beq	a5,s1,21b8 <neorv32_uart_vprintf+0xb8>
    219c:	f9d78713          	addi	a4,a5,-99
    21a0:	01500693          	li	a3,21
    21a4:	06e6e263          	bltu	a3,a4,2208 <neorv32_uart_vprintf+0x108>
    21a8:	00271713          	slli	a4,a4,0x2
    21ac:	01370733          	add	a4,a4,s3
    21b0:	00072703          	lw	a4,0(a4)
    21b4:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21b8:	00042783          	lw	a5,0(s0)
    21bc:	00c79713          	slli	a4,a5,0xc
    21c0:	fe075ce3          	bgez	a4,21b8 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21c4:	02500793          	li	a5,37
    21c8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    21cc:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    21d0:	0005c703          	lbu	a4,0(a1)
    21d4:	00158613          	addi	a2,a1,1
    21d8:	fa0712e3          	bnez	a4,217c <neorv32_uart_vprintf+0x7c>
    21dc:	05812403          	lw	s0,88(sp)
    21e0:	05412483          	lw	s1,84(sp)
    21e4:	05012903          	lw	s2,80(sp)
    21e8:	04c12983          	lw	s3,76(sp)
    21ec:	04812a03          	lw	s4,72(sp)
    21f0:	04412a83          	lw	s5,68(sp)
    21f4:	04012b03          	lw	s6,64(sp)
    21f8:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    21fc:	05c12083          	lw	ra,92(sp)
    2200:	06010113          	addi	sp,sp,96
    2204:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2208:	00042703          	lw	a4,0(s0)
    220c:	00c71693          	slli	a3,a4,0xc
    2210:	fe06dce3          	bgez	a3,2208 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2214:	02500713          	li	a4,37
    2218:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    221c:	00042703          	lw	a4,0(s0)
    2220:	00c71693          	slli	a3,a4,0xc
    2224:	fe06dce3          	bgez	a3,221c <neorv32_uart_vprintf+0x11c>
    2228:	fa1ff06f          	j	21c8 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    222c:	02078793          	addi	a5,a5,32
    2230:	0ff7f793          	zext.b	a5,a5
    2234:	f65ff06f          	j	2198 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2238:	00082583          	lw	a1,0(a6)
    223c:	01000613          	li	a2,16
    2240:	00c10513          	addi	a0,sp,12
    2244:	00480b93          	addi	s7,a6,4
    2248:	b60ff0ef          	jal	15a8 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    224c:	00c10513          	addi	a0,sp,12
    2250:	270000ef          	jal	24c0 <strlen>
          while (i--) { // add leading zeros
    2254:	00700693          	li	a3,7
    2258:	00800793          	li	a5,8
    225c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2260:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2264:	fff00613          	li	a2,-1
    2268:	00f50e63          	beq	a0,a5,2284 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    226c:	00042783          	lw	a5,0(s0)
    2270:	00c79713          	slli	a4,a5,0xc
    2274:	fe075ce3          	bgez	a4,226c <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2278:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    227c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2280:	fec696e3          	bne	a3,a2,226c <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    2284:	00c14683          	lbu	a3,12(sp)
    2288:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    228c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2290:	00d00513          	li	a0,13
  while ((c = *s++)) {
    2294:	02068263          	beqz	a3,22b8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2298:	02b68663          	beq	a3,a1,22c4 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    229c:	00042783          	lw	a5,0(s0)
    22a0:	00c79713          	slli	a4,a5,0xc
    22a4:	fe075ce3          	bgez	a4,229c <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    22a8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22ac:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    22b0:	fff64683          	lbu	a3,-1(a2)
    22b4:	fe0692e3          	bnez	a3,2298 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    22b8:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    22bc:	000b0593          	mv	a1,s6
    22c0:	f11ff06f          	j	21d0 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22c4:	00042783          	lw	a5,0(s0)
    22c8:	00c79713          	slli	a4,a5,0xc
    22cc:	fe075ce3          	bgez	a4,22c4 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22d0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22d4:	fc9ff06f          	j	229c <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    22d8:	00082583          	lw	a1,0(a6)
    22dc:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    22e0:	1805c463          	bltz	a1,2468 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    22e4:	00a00613          	li	a2,10
    22e8:	00c10513          	addi	a0,sp,12
    22ec:	abcff0ef          	jal	15a8 <neorv32_aux_itoa>
  while ((c = *s++)) {
    22f0:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    22f4:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    22f8:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    22fc:	ec068ae3          	beqz	a3,21d0 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2300:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2304:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2308:	00d00513          	li	a0,13
    if (c == '\n') {
    230c:	02b68263          	beq	a3,a1,2330 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2310:	00042783          	lw	a5,0(s0)
    2314:	00c79713          	slli	a4,a5,0xc
    2318:	fe075ce3          	bgez	a4,2310 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    231c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2320:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2324:	fff64683          	lbu	a3,-1(a2)
    2328:	f80688e3          	beqz	a3,22b8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    232c:	feb692e3          	bne	a3,a1,2310 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2330:	00042783          	lw	a5,0(s0)
    2334:	00c79713          	slli	a4,a5,0xc
    2338:	fe075ce3          	bgez	a4,2330 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    233c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2340:	fd1ff06f          	j	2310 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2344:	00082683          	lw	a3,0(a6)
    2348:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    234c:	00042783          	lw	a5,0(s0)
    2350:	00c79713          	slli	a4,a5,0xc
    2354:	fe075ce3          	bgez	a4,234c <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2358:	0ff6f793          	zext.b	a5,a3
    235c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2360:	000b0593          	mv	a1,s6
}
    2364:	e6dff06f          	j	21d0 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2368:	00082583          	lw	a1,0(a6)
    236c:	00a00613          	li	a2,10
    2370:	00c10513          	addi	a0,sp,12
    2374:	00480b93          	addi	s7,a6,4
    2378:	a30ff0ef          	jal	15a8 <neorv32_aux_itoa>
  while ((c = *s++)) {
    237c:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2380:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2384:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2388:	e40684e3          	beqz	a3,21d0 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    238c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2390:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2394:	00d00513          	li	a0,13
    if (c == '\n') {
    2398:	02b68263          	beq	a3,a1,23bc <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    239c:	00042783          	lw	a5,0(s0)
    23a0:	00c79713          	slli	a4,a5,0xc
    23a4:	fe075ce3          	bgez	a4,239c <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    23a8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23ac:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    23b0:	fff64683          	lbu	a3,-1(a2)
    23b4:	f00682e3          	beqz	a3,22b8 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    23b8:	feb692e3          	bne	a3,a1,239c <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23bc:	00042783          	lw	a5,0(s0)
    23c0:	00c79713          	slli	a4,a5,0xc
    23c4:	fe075ce3          	bgez	a4,23bc <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23c8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23cc:	fd1ff06f          	j	239c <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    23d0:	00082503          	lw	a0,0(a6)
    23d4:	00480893          	addi	a7,a6,4
    23d8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    23dc:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    23e0:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    23e4:	00150513          	addi	a0,a0,1
    23e8:	de0684e3          	beqz	a3,21d0 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    23ec:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23f0:	00d00593          	li	a1,13
    if (c == '\n') {
    23f4:	02c68663          	beq	a3,a2,2420 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23f8:	00042783          	lw	a5,0(s0)
    23fc:	00c79713          	slli	a4,a5,0xc
    2400:	fe075ce3          	bgez	a4,23f8 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2404:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2408:	00054683          	lbu	a3,0(a0)
    240c:	00150513          	addi	a0,a0,1
    2410:	fe0692e3          	bnez	a3,23f4 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2414:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2418:	000b0593          	mv	a1,s6
    241c:	db5ff06f          	j	21d0 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2420:	00042783          	lw	a5,0(s0)
    2424:	00c79713          	slli	a4,a5,0xc
    2428:	fe075ce3          	bgez	a4,2420 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    242c:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2430:	fc9ff06f          	j	23f8 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    2434:	01570e63          	beq	a4,s5,2450 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2438:	00042783          	lw	a5,0(s0)
    243c:	00c79693          	slli	a3,a5,0xc
    2440:	fe06dce3          	bgez	a3,2438 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2444:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2448:	00060593          	mv	a1,a2
}
    244c:	d85ff06f          	j	21d0 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2450:	00042783          	lw	a5,0(s0)
    2454:	00c79693          	slli	a3,a5,0xc
    2458:	fe06dce3          	bgez	a3,2450 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    245c:	00d00793          	li	a5,13
    2460:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2464:	fd5ff06f          	j	2438 <neorv32_uart_vprintf+0x338>
            n = -n;
    2468:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    246c:	00042783          	lw	a5,0(s0)
    2470:	00c79713          	slli	a4,a5,0xc
    2474:	fe075ce3          	bgez	a4,246c <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2478:	02d00793          	li	a5,45
    247c:	00f42223          	sw	a5,4(s0)
}
    2480:	e65ff06f          	j	22e4 <neorv32_uart_vprintf+0x1e4>

00002484 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2484:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2488:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    248c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2490:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2494:	00112e23          	sw	ra,28(sp)
    2498:	02d12623          	sw	a3,44(sp)
    249c:	02e12823          	sw	a4,48(sp)
    24a0:	02f12a23          	sw	a5,52(sp)
    24a4:	03012c23          	sw	a6,56(sp)
    24a8:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    24ac:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    24b0:	c51ff0ef          	jal	2100 <neorv32_uart_vprintf>
  va_end(args);
}
    24b4:	01c12083          	lw	ra,28(sp)
    24b8:	04010113          	addi	sp,sp,64
    24bc:	00008067          	ret

000024c0 <strlen>:
    24c0:	00357793          	andi	a5,a0,3
    24c4:	00050713          	mv	a4,a0
    24c8:	04079c63          	bnez	a5,2520 <strlen+0x60>
    24cc:	7f7f86b7          	lui	a3,0x7f7f8
    24d0:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    24d4:	fff00593          	li	a1,-1
    24d8:	00072603          	lw	a2,0(a4)
    24dc:	00470713          	addi	a4,a4,4
    24e0:	00d677b3          	and	a5,a2,a3
    24e4:	00d787b3          	add	a5,a5,a3
    24e8:	00c7e7b3          	or	a5,a5,a2
    24ec:	00d7e7b3          	or	a5,a5,a3
    24f0:	feb784e3          	beq	a5,a1,24d8 <strlen+0x18>
    24f4:	ffc74683          	lbu	a3,-4(a4)
    24f8:	40a707b3          	sub	a5,a4,a0
    24fc:	04068463          	beqz	a3,2544 <strlen+0x84>
    2500:	ffd74683          	lbu	a3,-3(a4)
    2504:	02068c63          	beqz	a3,253c <strlen+0x7c>
    2508:	ffe74503          	lbu	a0,-2(a4)
    250c:	00a03533          	snez	a0,a0
    2510:	00f50533          	add	a0,a0,a5
    2514:	ffe50513          	addi	a0,a0,-2
    2518:	00008067          	ret
    251c:	fa0688e3          	beqz	a3,24cc <strlen+0xc>
    2520:	00074783          	lbu	a5,0(a4)
    2524:	00170713          	addi	a4,a4,1
    2528:	00377693          	andi	a3,a4,3
    252c:	fe0798e3          	bnez	a5,251c <strlen+0x5c>
    2530:	40a70733          	sub	a4,a4,a0
    2534:	fff70513          	addi	a0,a4,-1
    2538:	00008067          	ret
    253c:	ffd78513          	addi	a0,a5,-3
    2540:	00008067          	ret
    2544:	ffc78513          	addi	a0,a5,-4
    2548:	00008067          	ret
