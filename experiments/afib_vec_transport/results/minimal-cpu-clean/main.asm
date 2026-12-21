
C:\Users\Fabia\AppData\Local\Temp\afib-vec-cpu-1f77e6859b\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0xa8>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	76438393          	addi	t2,t2,1892 # 2798 <__crt0_copy_data_src_begin>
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
     124:	0f840413          	addi	s0,s0,248 # 2218 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	0f048493          	addi	s1,s1,240 # 2218 <__fini_array_end>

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
     148:	64060613          	addi	a2,a2,1600 # 784 <main>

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
     184:	09840413          	addi	s0,s0,152 # 2218 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	09048493          	addi	s1,s1,144 # 2218 <__fini_array_end>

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
     1e4:	fd010113          	addi	sp,sp,-48
     1e8:	02912223          	sw	s1,36(sp)
     1ec:	00070493          	mv	s1,a4
                         act_tensor_t *out, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                         uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1f0:	ffe78713          	addi	a4,a5,-2
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     1f4:	01312e23          	sw	s3,28(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1f8:	00173713          	seqz	a4,a4
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     1fc:	00078993          	mv	s3,a5
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
     200:	fff48793          	addi	a5,s1,-1
     204:	00f037b3          	snez	a5,a5
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     208:	00671713          	slli	a4,a4,0x6
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     20c:	02812423          	sw	s0,40(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     210:	00f76733          	or	a4,a4,a5
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     214:	00068413          	mv	s0,a3
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     218:	000017b7          	lui	a5,0x1
     21c:	00c69693          	slli	a3,a3,0xc
     220:	00d76733          	or	a4,a4,a3
     224:	f0878793          	addi	a5,a5,-248 # f08 <main+0x784>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     228:	03212023          	sw	s2,32(sp)
     22c:	01412c23          	sw	s4,24(sp)
     230:	01512a23          	sw	s5,20(sp)
     234:	01612823          	sw	s6,16(sp)
     238:	01712623          	sw	s7,12(sp)
     23c:	02112623          	sw	ra,44(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     240:	f0000ab7          	lui	s5,0xf0000
     244:	00f76733          	or	a4,a4,a5
     248:	00eaa623          	sw	a4,12(s5) # f000000c <__crt0_stack_top+0x6fff000c>
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     24c:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
     250:	0006a783          	lw	a5,0(a3)
     254:	f0000e37          	lui	t3,0xf0000
     258:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     25c:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
     260:	00072783          	lw	a5,0(a4)
     264:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     268:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     26c:	44f32023          	sw	a5,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     270:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
     274:	0007ae83          	lw	t4,0(a5)
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     278:	00010f37          	lui	t5,0x10
     27c:	f00f0f13          	addi	t5,t5,-256 # ff00 <__crt0_copy_data_src_begin+0xd768>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     280:	41d00eb3          	neg	t4,t4
     284:	49d8a023          	sw	t4,1152(a7) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     288:	0046ae83          	lw	t4,4(a3)
     28c:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     290:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     294:	41d8a223          	sw	t4,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     298:	00472703          	lw	a4,4(a4)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     29c:	fff98a13          	addi	s4,s3,-1
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     2a0:	00050b93          	mv	s7,a0
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     2a4:	44e6a223          	sw	a4,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2a8:	0047ae83          	lw	t4,4(a5)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2ac:	00881793          	slli	a5,a6,0x8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2b0:	f0000737          	lui	a4,0xf0000
     2b4:	41d00eb3          	neg	t4,t4
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2b8:	01e7f7b3          	and	a5,a5,t5
     2bc:	007f0837          	lui	a6,0x7f0
     2c0:	0107e7b3          	or	a5,a5,a6
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2c4:	49d72223          	sw	t4,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
     2c8:	00549813          	slli	a6,s1,0x5
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     2cc:	00060b13          	mv	s6,a2
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2d0:	008a0a33          	add	s4,s4,s0
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2d4:	4cfaa023          	sw	a5,1216(s5)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     2d8:	00285613          	srli	a2,a6,0x2
     2dc:	f0001537          	lui	a0,0xf0001
     2e0:	ee1ff0ef          	jal	1c0 <copy_words_min>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2e4:	033a5933          	divu	s2,s4,s3
    __asm__ volatile ("fence" ::: "memory");
     2e8:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     2ec:	017aa823          	sw	s7,16(s5)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     2f0:	00599313          	slli	t1,s3,0x5
     2f4:	41330833          	sub	a6,t1,s3
     2f8:	016aaa23          	sw	s6,20(s5)

    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     2fc:	00980813          	addi	a6,a6,9 # 7f0009 <__neorv32_ram_size+0x7e0009>
     300:	00000893          	li	a7,0
     304:	00000513          	li	a0,0
     308:	02000e13          	li	t3,32
     30c:	f00005b7          	lui	a1,0xf0000
     310:	093a6663          	bltu	s4,s3,39c <conv1d_hw_min.constprop.0+0x1b8>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
     314:	00040793          	mv	a5,s0
     318:	00887463          	bgeu	a6,s0,320 <conv1d_hw_min.constprop.0+0x13c>
     31c:	00080793          	mv	a5,a6
        uint32_t input_words = 0;
        if (pushed_steps < need_end) {
     320:	00000693          	li	a3,0
     324:	02f8f463          	bgeu	a7,a5,34c <conv1d_hw_min.constprop.0+0x168>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     328:	02f487b3          	mul	a5,s1,a5
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     32c:	03148733          	mul	a4,s1,a7
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     330:	00378793          	addi	a5,a5,3
            input_words = need_words - start_word;
            pushed_steps = (need_words << 2) / c_in;
     334:	ffc7f693          	andi	a3,a5,-4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     338:	0027d793          	srli	a5,a5,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     33c:	00275713          	srli	a4,a4,0x2
            input_words = need_words - start_word;
     340:	40e787b3          	sub	a5,a5,a4
            pushed_steps = (need_words << 2) / c_in;
     344:	0296d8b3          	divu	a7,a3,s1
        }
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     348:	01479693          	slli	a3,a5,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     34c:	40a907b3          	sub	a5,s2,a0
     350:	00fe7463          	bgeu	t3,a5,358 <conv1d_hw_min.constprop.0+0x174>
     354:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     358:	00851613          	slli	a2,a0,0x8
     35c:	00d66633          	or	a2,a2,a3
     360:	01a79793          	slli	a5,a5,0x1a
     364:	00c7e7b3          	or	a5,a5,a2
     368:	0077e793          	ori	a5,a5,7
     36c:	00001637          	lui	a2,0x1
     370:	00f5a023          	sw	a5,0(a1) # f0000000 <__crt0_stack_top+0x6fff0000>
     374:	80060613          	addi	a2,a2,-2048 # 800 <main+0x7c>
     378:	0080006f          	j	380 <conv1d_hw_min.constprop.0+0x19c>
        uint32_t polls = 0, status = 0;
        do {
            status = regs[REG_STATUS];
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     37c:	04060a63          	beqz	a2,3d0 <conv1d_hw_min.constprop.0+0x1ec>
            status = regs[REG_STATUS];
     380:	0045a783          	lw	a5,4(a1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     384:	fff60613          	addi	a2,a2,-1
     388:	0017f793          	andi	a5,a5,1
     38c:	fe0788e3          	beqz	a5,37c <conv1d_hw_min.constprop.0+0x198>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     390:	02050513          	addi	a0,a0,32 # f0001020 <__crt0_stack_top+0x6fff1020>
     394:	00680833          	add	a6,a6,t1
     398:	f7256ee3          	bltu	a0,s2,314 <conv1d_hw_min.constprop.0+0x130>
        if ((status & 1U) == 0U) return 1;
    }
    __asm__ volatile ("fence" ::: "memory");
     39c:	0ff0000f          	fence
    return 0;
     3a0:	00000513          	li	a0,0
}
     3a4:	02c12083          	lw	ra,44(sp)
     3a8:	02812403          	lw	s0,40(sp)
     3ac:	02412483          	lw	s1,36(sp)
     3b0:	02012903          	lw	s2,32(sp)
     3b4:	01c12983          	lw	s3,28(sp)
     3b8:	01812a03          	lw	s4,24(sp)
     3bc:	01412a83          	lw	s5,20(sp)
     3c0:	01012b03          	lw	s6,16(sp)
     3c4:	00c12b83          	lw	s7,12(sp)
     3c8:	03010113          	addi	sp,sp,48
     3cc:	00008067          	ret
        if ((status & 1U) == 0U) return 1;
     3d0:	00100513          	li	a0,1
     3d4:	fd1ff06f          	j	3a4 <conv1d_hw_min.constprop.0+0x1c0>

000003d8 <residual_add.constprop.0>:
    for (uint32_t i = 0; i < count; ++i) {
     3d8:	80001837          	lui	a6,0x80001
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     3dc:	00010e37          	lui	t3,0x10
     3e0:	00008fb7          	lui	t6,0x8
     3e4:	50080813          	addi	a6,a6,1280 # 80001500 <buf_skip>
     3e8:	00c50f33          	add	t5,a0,a2
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     3ec:	3b000337          	lui	t1,0x3b000
     3f0:	450008b7          	lui	a7,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     3f4:	fffe0e13          	addi	t3,t3,-1 # ffff <__crt0_copy_data_src_begin+0xd867>
     3f8:	ffff8f93          	addi	t6,t6,-1 # 7fff <__crt0_copy_data_src_begin+0x5867>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     3fc:	08000e93          	li	t4,128
     400:	07f00293          	li	t0,127
    for (uint32_t i = 0; i < count; ++i) {
     404:	0c060463          	beqz	a2,4cc <residual_add.constprop.0+0xf4>
static void residual_add(const int8_t *a, const int8_t *b, int8_t *out, uint32_t count) {
     408:	ff010113          	addi	sp,sp,-16
     40c:	00812623          	sw	s0,12(sp)
     410:	00912423          	sw	s1,8(sp)
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     414:	00080603          	lb	a2,0(a6)
     418:	00050683          	lb	a3,0(a0)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     41c:	000083b7          	lui	t2,0x8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     420:	41f65793          	srai	a5,a2,0x1f
     424:	41f6d713          	srai	a4,a3,0x1f
     428:	01065493          	srli	s1,a2,0x10
     42c:	0106d413          	srli	s0,a3,0x10
     430:	01079793          	slli	a5,a5,0x10
     434:	01071713          	slli	a4,a4,0x10
     438:	00f4e7b3          	or	a5,s1,a5
     43c:	01061613          	slli	a2,a2,0x10
     440:	00e46733          	or	a4,s0,a4
     444:	01069693          	slli	a3,a3,0x10
     448:	02d8b6b3          	mulhu	a3,a7,a3
     44c:	02f307b3          	mul	a5,t1,a5
     450:	02c33633          	mulhu	a2,t1,a2
     454:	02e88733          	mul	a4,a7,a4
     458:	00c787b3          	add	a5,a5,a2
     45c:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     460:	00e787b3          	add	a5,a5,a4
     464:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     468:	4107d713          	srai	a4,a5,0x10
     46c:	01c7f6b3          	and	a3,a5,t3
     470:	0007c463          	bltz	a5,478 <residual_add.constprop.0+0xa0>
     474:	000f8393          	mv	t2,t6
     478:	00d3b7b3          	sltu	a5,t2,a3
     47c:	00e787b3          	add	a5,a5,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     480:	03d78463          	beq	a5,t4,4a8 <residual_add.constprop.0+0xd0>
     484:	00f58023          	sb	a5,0(a1)
    for (uint32_t i = 0; i < count; ++i) {
     488:	00150513          	addi	a0,a0,1
     48c:	00180813          	addi	a6,a6,1
     490:	00158593          	addi	a1,a1,1
     494:	f8af10e3          	bne	t5,a0,414 <residual_add.constprop.0+0x3c>
}
     498:	00c12403          	lw	s0,12(sp)
     49c:	00812483          	lw	s1,8(sp)
     4a0:	01010113          	addi	sp,sp,16
     4a4:	00008067          	ret
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     4a8:	00558023          	sb	t0,0(a1)
    for (uint32_t i = 0; i < count; ++i) {
     4ac:	00150513          	addi	a0,a0,1
     4b0:	00180813          	addi	a6,a6,1
     4b4:	00158593          	addi	a1,a1,1
     4b8:	f4af1ee3          	bne	t5,a0,414 <residual_add.constprop.0+0x3c>
}
     4bc:	00c12403          	lw	s0,12(sp)
     4c0:	00812483          	lw	s1,8(sp)
     4c4:	01010113          	addi	sp,sp,16
     4c8:	00008067          	ret
     4cc:	00008067          	ret

000004d0 <maxpool_2ch.constprop.0>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     4d0:	fff60813          	addi	a6,a2,-1
     4d4:	00b80833          	add	a6,a6,a1
     4d8:	800017b7          	lui	a5,0x80001
     4dc:	02c85e33          	divu	t3,a6,a2
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     4e0:	00161313          	slli	t1,a2,0x1
     4e4:	50078793          	addi	a5,a5,1280 # 80001500 <buf_skip>
     4e8:	00100713          	li	a4,1
     4ec:	00000693          	li	a3,0
     4f0:	08c86063          	bltu	a6,a2,570 <maxpool_2ch.constprop.0+0xa0>
            int8_t v = in[i0 * 2U + c];
     4f4:	00050883          	lb	a7,0(a0)
            if (has_next) {
     4f8:	02b76463          	bltu	a4,a1,520 <maxpool_2ch.constprop.0+0x50>
            out[pos * 2U + c] = v;
     4fc:	01178023          	sb	a7,0(a5)
            int8_t v = in[i0 * 2U + c];
     500:	00150803          	lb	a6,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     504:	00168693          	addi	a3,a3,1
     508:	00c70733          	add	a4,a4,a2
            out[pos * 2U + c] = v;
     50c:	010780a3          	sb	a6,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     510:	00650533          	add	a0,a0,t1
     514:	00278793          	addi	a5,a5,2
     518:	fdc6eee3          	bltu	a3,t3,4f4 <maxpool_2ch.constprop.0+0x24>
     51c:	00008067          	ret
                if (v1 > v) v = v1;
     520:	00254803          	lbu	a6,2(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     524:	00168693          	addi	a3,a3,1
     528:	00c70733          	add	a4,a4,a2
                if (v1 > v) v = v1;
     52c:	01881e93          	slli	t4,a6,0x18
     530:	418ede93          	srai	t4,t4,0x18
     534:	011ed463          	bge	t4,a7,53c <maxpool_2ch.constprop.0+0x6c>
     538:	00088813          	mv	a6,a7
            out[pos * 2U + c] = v;
     53c:	01078023          	sb	a6,0(a5)
                if (v1 > v) v = v1;
     540:	00354883          	lbu	a7,3(a0)
     544:	00154803          	lbu	a6,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     548:	00650533          	add	a0,a0,t1
                if (v1 > v) v = v1;
     54c:	01889e93          	slli	t4,a7,0x18
     550:	01881f13          	slli	t5,a6,0x18
     554:	418ede93          	srai	t4,t4,0x18
     558:	418f5f13          	srai	t5,t5,0x18
     55c:	01df5463          	bge	t5,t4,564 <maxpool_2ch.constprop.0+0x94>
     560:	00088813          	mv	a6,a7
            out[pos * 2U + c] = v;
     564:	010780a3          	sb	a6,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     568:	00278793          	addi	a5,a5,2
     56c:	f9c6e4e3          	bltu	a3,t3,4f4 <maxpool_2ch.constprop.0+0x24>
}
     570:	00008067          	ret

00000574 <preact_relu.constprop.0>:
    for (uint32_t pos = 0; pos < len; ++pos) {
     574:	14060e63          	beqz	a2,6d0 <preact_relu.constprop.0+0x15c>
    const uint32_t shift = q_shift[ch];
     578:	0d418713          	addi	a4,gp,212 # 800008d4 <q_shift>
     57c:	00072f83          	lw	t6,0(a4)
     580:	00472f03          	lw	t5,4(a4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     584:	0e018813          	addi	a6,gp,224 # 800008e0 <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     588:	00100713          	li	a4,1
     58c:	01f71eb3          	sll	t4,a4,t6
    const int64_t product = (int64_t)corrected * q_mult[ch];
     590:	00082883          	lw	a7,0(a6)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     594:	01e71733          	sll	a4,a4,t5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     598:	00482803          	lw	a6,4(a6)
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     59c:	fe010113          	addi	sp,sp,-32
    const int32_t corrected = raw + q_bias[ch];
     5a0:	0ec18313          	addi	t1,gp,236 # 800008ec <q_bias>
     5a4:	00161793          	slli	a5,a2,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     5a8:	fffe8e93          	addi	t4,t4,-1
     5ac:	fff70e13          	addi	t3,a4,-1
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     5b0:	00812e23          	sw	s0,28(sp)
     5b4:	00912c23          	sw	s1,24(sp)
     5b8:	01212a23          	sw	s2,20(sp)
    const int32_t corrected = raw + q_bias[ch];
     5bc:	00432483          	lw	s1,4(t1) # 3b000004 <__neorv32_ram_size+0x3aff0004>
     5c0:	00032903          	lw	s2,0(t1)
     5c4:	00050693          	mv	a3,a0
     5c8:	00f50333          	add	t1,a0,a5
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     5cc:	01312823          	sw	s3,16(sp)
     5d0:	01412623          	sw	s4,12(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     5d4:	001ed413          	srli	s0,t4,0x1
     5d8:	001e5393          	srli	t2,t3,0x1
     5dc:	00058613          	mv	a2,a1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     5e0:	40000537          	lui	a0,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     5e4:	07f00293          	li	t0,127
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     5e8:	00068783          	lb	a5,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     5ec:	00000a13          	li	s4,0
     5f0:	00000593          	li	a1,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     5f4:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     5f8:	012787b3          	add	a5,a5,s2
    const int64_t product = (int64_t)corrected * q_mult[ch];
     5fc:	03178733          	mul	a4,a5,a7
     600:	031799b3          	mulh	s3,a5,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     604:	00a707b3          	add	a5,a4,a0
     608:	00e7b733          	sltu	a4,a5,a4
     60c:	01f7d793          	srli	a5,a5,0x1f
     610:	01370733          	add	a4,a4,s3
     614:	00171713          	slli	a4,a4,0x1
     618:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     61c:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     620:	00fef9b3          	and	s3,t4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     624:	00870733          	add	a4,a4,s0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     628:	01373733          	sltu	a4,a4,s3
     62c:	41f7d7b3          	sra	a5,a5,t6
     630:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     634:	0007ca63          	bltz	a5,648 <preact_relu.constprop.0+0xd4>
     638:	07f00a13          	li	s4,127
     63c:	00f2c663          	blt	t0,a5,648 <preact_relu.constprop.0+0xd4>
     640:	01879a13          	slli	s4,a5,0x18
     644:	418a5a13          	srai	s4,s4,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     648:	01460023          	sb	s4,0(a2)
     64c:	00168783          	lb	a5,1(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
     650:	00268693          	addi	a3,a3,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     654:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     658:	009787b3          	add	a5,a5,s1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     65c:	03078733          	mul	a4,a5,a6
     660:	030799b3          	mulh	s3,a5,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     664:	00a707b3          	add	a5,a4,a0
     668:	00e7b733          	sltu	a4,a5,a4
     66c:	01f7d793          	srli	a5,a5,0x1f
     670:	01370733          	add	a4,a4,s3
     674:	00171713          	slli	a4,a4,0x1
     678:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     67c:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     680:	00fe79b3          	and	s3,t3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     684:	00770733          	add	a4,a4,t2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     688:	01373733          	sltu	a4,a4,s3
     68c:	41e7d7b3          	sra	a5,a5,t5
     690:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     694:	0007ca63          	bltz	a5,6a8 <preact_relu.constprop.0+0x134>
     698:	07f00593          	li	a1,127
     69c:	00f2c663          	blt	t0,a5,6a8 <preact_relu.constprop.0+0x134>
     6a0:	01879593          	slli	a1,a5,0x18
     6a4:	4185d593          	srai	a1,a1,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     6a8:	00b600a3          	sb	a1,1(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
     6ac:	00260613          	addi	a2,a2,2
     6b0:	f2669ce3          	bne	a3,t1,5e8 <preact_relu.constprop.0+0x74>
}
     6b4:	01c12403          	lw	s0,28(sp)
     6b8:	01812483          	lw	s1,24(sp)
     6bc:	01412903          	lw	s2,20(sp)
     6c0:	01012983          	lw	s3,16(sp)
     6c4:	00c12a03          	lw	s4,12(sp)
     6c8:	02010113          	addi	sp,sp,32
     6cc:	00008067          	ret
     6d0:	00008067          	ret

000006d4 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6d4:	00052703          	lw	a4,0(a0) # 40000000 <__neorv32_ram_size+0x3fff0000>
     6d8:	001967b7          	lui	a5,0x196
     6dc:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     6e0:	02f70733          	mul	a4,a4,a5
     6e4:	3c6ef6b7          	lui	a3,0x3c6ef
     6e8:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     6ec:	0ec18e13          	addi	t3,gp,236 # 800008ec <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6f0:	400008b7          	lui	a7,0x40000
     6f4:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     6f8:	0e018813          	addi	a6,gp,224 # 800008e0 <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6fc:	00d70733          	add	a4,a4,a3
     700:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     704:	01475713          	srli	a4,a4,0x14
     708:	80070713          	addi	a4,a4,-2048
     70c:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     710:	0d418593          	addi	a1,gp,212 # 800008d4 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     714:	00d60633          	add	a2,a2,a3
     718:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     71c:	00667633          	and	a2,a2,t1
     720:	01166633          	or	a2,a2,a7
     724:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     728:	00d70733          	add	a4,a4,a3
     72c:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     730:	01875713          	srli	a4,a4,0x18
     734:	00777713          	andi	a4,a4,7
     738:	00570713          	addi	a4,a4,5
     73c:	00e5a023          	sw	a4,0(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     740:	00d60633          	add	a2,a2,a3
     744:	02f60733          	mul	a4,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     748:	01465613          	srli	a2,a2,0x14
     74c:	80060613          	addi	a2,a2,-2048
     750:	00ce2223          	sw	a2,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     754:	00d70733          	add	a4,a4,a3
     758:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     75c:	00677733          	and	a4,a4,t1
     760:	01176733          	or	a4,a4,a7
     764:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     768:	00d787b3          	add	a5,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     76c:	0187d713          	srli	a4,a5,0x18
     770:	00777713          	andi	a4,a4,7
     774:	00570713          	addi	a4,a4,5
     778:	00e5a223          	sw	a4,4(a1)
    for (uint32_t c = 0; c < ch; ++c) {
     77c:	00f52023          	sw	a5,0(a0)
}
     780:	00008067          	ret

00000784 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     784:	f9010113          	addi	sp,sp,-112
     788:	06112623          	sw	ra,108(sp)
     78c:	06812423          	sw	s0,104(sp)
     790:	06912223          	sw	s1,100(sp)
     794:	07212023          	sw	s2,96(sp)
     798:	05312e23          	sw	s3,92(sp)
     79c:	05412c23          	sw	s4,88(sp)
     7a0:	05512a23          	sw	s5,84(sp)
     7a4:	05612823          	sw	s6,80(sp)
     7a8:	05712623          	sw	s7,76(sp)
     7ac:	05812423          	sw	s8,72(sp)
     7b0:	05912223          	sw	s9,68(sp)
     7b4:	05a12023          	sw	s10,64(sp)
     7b8:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     7bc:	46c010ef          	jal	1c28 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     7c0:	000055b7          	lui	a1,0x5
     7c4:	00000613          	li	a2,0
     7c8:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2368>
     7cc:	fff50537          	lui	a0,0xfff50
     7d0:	50c010ef          	jal	1cdc <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     7d4:	00100793          	li	a5,1
     7d8:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     7dc:	800036b7          	lui	a3,0x80003
     7e0:	00001637          	lui	a2,0x1
     7e4:	80160613          	addi	a2,a2,-2047 # 801 <main+0x7d>
     7e8:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7ec:	00196537          	lui	a0,0x196
     7f0:	3c6ef5b7          	lui	a1,0x3c6ef
     7f4:	50868713          	addi	a4,a3,1288 # 80003508 <buf0>
     7f8:	50868693          	addi	a3,a3,1288
     7fc:	00c68633          	add	a2,a3,a2
     800:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     804:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     808:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     80c:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     810:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     814:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     818:	0187d693          	srli	a3,a5,0x18
     81c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     820:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     824:	fee614e3          	bne	a2,a4,80c <main+0x88>
     828:	80000737          	lui	a4,0x80000
     82c:	41470b13          	addi	s6,a4,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     830:	001965b7          	lui	a1,0x196
     834:	3c6ef637          	lui	a2,0x3c6ef
     838:	020b0513          	addi	a0,s6,32
    for (uint32_t i = 0; i < count; ++i)
     83c:	41470713          	addi	a4,a4,1044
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
     860:	fee514e3          	bne	a0,a4,848 <main+0xc4>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     864:	02c10513          	addi	a0,sp,44
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     868:	02f12623          	sw	a5,44(sp)
     86c:	0ec18913          	addi	s2,gp,236 # 800008ec <q_bias>
        fill_qparams(2U, &rng);
     870:	e65ff0ef          	jal	6d4 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     874:	0e018493          	addi	s1,gp,224 # 800008e0 <q_mult>
     878:	0d418413          	addi	s0,gp,212 # 800008d4 <q_shift>
     87c:	00492e03          	lw	t3,4(s2)
     880:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
     884:	0044a803          	lw	a6,4(s1)
     888:	0d41a503          	lw	a0,212(gp) # 800008d4 <q_shift>
     88c:	00442683          	lw	a3,4(s0)
     890:	0ec1ae83          	lw	t4,236(gp) # 800008ec <q_bias>
     894:	80000cb7          	lui	s9,0x80000
     898:	02c12783          	lw	a5,44(sp)
     89c:	000c8713          	mv	a4,s9
     8a0:	000c8c13          	mv	s8,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8a4:	001965b7          	lui	a1,0x196
     8a8:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8ac:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8b0:	01c72223          	sw	t3,4(a4)
     8b4:	00672623          	sw	t1,12(a4)
     8b8:	01072823          	sw	a6,16(a4)
     8bc:	00a72c23          	sw	a0,24(a4)
     8c0:	01dca023          	sw	t4,0(s9) # 80000000 <min_qparams.0>
     8c4:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     8c8:	080b0513          	addi	a0,s6,128
     8cc:	048c0e13          	addi	t3,s8,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8d0:	000c8b93          	mv	s7,s9
     8d4:	000c8813          	mv	a6,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8d8:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     8dc:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8e0:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     8e4:	fc050713          	addi	a4,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8e8:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     8ec:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8f0:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     8f4:	0187d693          	srli	a3,a5,0x18
     8f8:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     8fc:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     900:	fee514e3          	bne	a0,a4,8e8 <main+0x164>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     904:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     908:	02480813          	addi	a6,a6,36
     90c:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     910:	00c787b3          	add	a5,a5,a2
     914:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     918:	0147d793          	srli	a5,a5,0x14
     91c:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     920:	00f82023          	sw	a5,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     924:	00c70733          	add	a4,a4,a2
     928:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     92c:	00677733          	and	a4,a4,t1
     930:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     934:	00e82623          	sw	a4,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     938:	00c787b3          	add	a5,a5,a2
     93c:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     940:	0187d793          	srli	a5,a5,0x18
     944:	0077f793          	andi	a5,a5,7
     948:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     94c:	00f82c23          	sw	a5,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     950:	00c707b3          	add	a5,a4,a2
     954:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     958:	0147d793          	srli	a5,a5,0x14
     95c:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     960:	00f82223          	sw	a5,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     964:	00c70733          	add	a4,a4,a2
     968:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     96c:	00677733          	and	a4,a4,t1
     970:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     974:	00e82823          	sw	a4,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     978:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     97c:	0187d713          	srli	a4,a5,0x18
     980:	00777713          	andi	a4,a4,7
     984:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     988:	00e82e23          	sw	a4,28(a6)
        for (uint32_t k = 0; k < 2U; ++k) {
     98c:	f50e1ce3          	bne	t3,a6,8e4 <main+0x160>
     990:	80000f37          	lui	t5,0x80000
     994:	100b0093          	addi	ra,s6,256
     998:	00300393          	li	t2,3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     99c:	001966b7          	lui	a3,0x196
     9a0:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9a4:	40000fb7          	lui	t6,0x40000
     9a8:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
     9ac:	00112223          	sw	ra,4(sp)
     9b0:	00008593          	mv	a1,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b4:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     9b8:	00038093          	mv	ra,t2
     9bc:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9c0:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     9c4:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     9c8:	01300d93          	li	s11,19
     9cc:	000f0393          	mv	t2,t5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9d0:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9d4:	00058513          	mv	a0,a1
     9d8:	00038f13          	mv	t5,t2
     9dc:	00200b13          	li	s6,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9e0:	00e787b3          	add	a5,a5,a4
     9e4:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9e8:	0147d793          	srli	a5,a5,0x14
     9ec:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9f0:	00f3a023          	sw	a5,0(t2) # 8000 <__crt0_copy_data_src_begin+0x5868>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9f4:	00e60633          	add	a2,a2,a4
     9f8:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9fc:	00567633          	and	a2,a2,t0
     a00:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a04:	00c3a623          	sw	a2,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a08:	00e787b3          	add	a5,a5,a4
     a0c:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a10:	0187d793          	srli	a5,a5,0x18
     a14:	0077f793          	andi	a5,a5,7
     a18:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a1c:	00f3ac23          	sw	a5,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a20:	00e607b3          	add	a5,a2,a4
     a24:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a28:	0147d793          	srli	a5,a5,0x14
     a2c:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a30:	00f3a223          	sw	a5,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a34:	00e60633          	add	a2,a2,a4
     a38:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a3c:	00567633          	and	a2,a2,t0
     a40:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a44:	00c3a823          	sw	a2,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a48:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a4c:	0187d613          	srli	a2,a5,0x18
     a50:	00767613          	andi	a2,a2,7
     a54:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a58:	00c3ae23          	sw	a2,28(t2)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     a5c:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a60:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     a64:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a68:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a6c:	0187d813          	srli	a6,a5,0x18
     a70:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     a74:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     a78:	fec514e3          	bne	a0,a2,a60 <main+0x2dc>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a7c:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     a80:	024f0f13          	addi	t5,t5,36
     a84:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a88:	00ee0e33          	add	t3,t3,a4
     a8c:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a90:	014e5e13          	srli	t3,t3,0x14
     a94:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a98:	01cf2023          	sw	t3,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a9c:	00e30333          	add	t1,t1,a4
     aa0:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     aa4:	00537333          	and	t1,t1,t0
     aa8:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     aac:	006f2623          	sw	t1,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ab0:	00e787b3          	add	a5,a5,a4
     ab4:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ab8:	0187d613          	srli	a2,a5,0x18
     abc:	00767613          	andi	a2,a2,7
     ac0:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ac4:	00cf2c23          	sw	a2,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ac8:	00e888b3          	add	a7,a7,a4
     acc:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     ad0:	0148d893          	srli	a7,a7,0x14
     ad4:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ad8:	011f2223          	sw	a7,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     adc:	00e80833          	add	a6,a6,a4
     ae0:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ae4:	00587833          	and	a6,a6,t0
     ae8:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     aec:	010f2823          	sw	a6,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     af0:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     af4:	0187de93          	srli	t4,a5,0x18
     af8:	007efe93          	andi	t4,t4,7
     afc:	005e8e93          	addi	t4,t4,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b00:	01df2e23          	sw	t4,28(t5)
            for (uint32_t k = 0; k < 2U; ++k) {
     b04:	01ab0663          	beq	s6,s10,b10 <main+0x38c>
     b08:	00100b13          	li	s6,1
     b0c:	f51ff06f          	j	a5c <main+0x2d8>
     b10:	00208093          	addi	ra,ra,2
        for (uint32_t b = 0; b < 8U; ++b) {
     b14:	06c38393          	addi	t2,t2,108
     b18:	08058593          	addi	a1,a1,128
     b1c:	ebb09ae3          	bne	ra,s11,9d0 <main+0x24c>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     b20:	02c10513          	addi	a0,sp,44
     b24:	01c92023          	sw	t3,0(s2)
     b28:	0064a023          	sw	t1,0(s1)
     b2c:	00c42023          	sw	a2,0(s0)
     b30:	01192223          	sw	a7,4(s2)
     b34:	0104a223          	sw	a6,4(s1)
     b38:	02f12623          	sw	a5,44(sp)
     b3c:	01d42223          	sw	t4,4(s0)
     b40:	b95ff0ef          	jal	6d4 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b44:	00442683          	lw	a3,4(s0)
     b48:	00492e03          	lw	t3,4(s2)
     b4c:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
     b50:	0044a883          	lw	a7,4(s1)
     b54:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     b58:	0ec1ae83          	lw	t4,236(gp) # 800008ec <q_bias>
     b5c:	80001737          	lui	a4,0x80001
     b60:	00001537          	lui	a0,0x1
     b64:	02c12783          	lw	a5,44(sp)
     b68:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x482>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b6c:	00196637          	lui	a2,0x196
     b70:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b74:	3edba423          	sw	a3,1000(s7)
     b78:	8f870693          	addi	a3,a4,-1800 # 800008f8 <w_buf>
     b7c:	3ddba623          	sw	t4,972(s7)
     b80:	3dcba823          	sw	t3,976(s7)
     b84:	3c6bac23          	sw	t1,984(s7)
     b88:	3d1bae23          	sw	a7,988(s7)
     b8c:	3f0ba223          	sw	a6,996(s7)
     b90:	00a68533          	add	a0,a3,a0
     b94:	8f870713          	addi	a4,a4,-1800
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b98:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     b9c:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     ba0:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     ba4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ba8:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     bac:	0187d693          	srli	a3,a5,0x18
     bb0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     bb4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     bb8:	fee514e3          	bne	a0,a4,ba0 <main+0x41c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bbc:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     bc0:	40000737          	lui	a4,0x40000
     bc4:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bc8:	00b787b3          	add	a5,a5,a1
     bcc:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     bd0:	0147d793          	srli	a5,a5,0x14
     bd4:	80078793          	addi	a5,a5,-2048
     bd8:	00f92023          	sw	a5,0(s2)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     bdc:	3efba823          	sw	a5,1008(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     be0:	00b50533          	add	a0,a0,a1
     be4:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     be8:	00d57533          	and	a0,a0,a3
     bec:	00e56533          	or	a0,a0,a4
     bf0:	00a4a023          	sw	a0,0(s1)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     bf4:	3eabae23          	sw	a0,1020(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bf8:	00b787b3          	add	a5,a5,a1
     bfc:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c00:	0187d793          	srli	a5,a5,0x18
     c04:	0077f793          	andi	a5,a5,7
     c08:	00578793          	addi	a5,a5,5
     c0c:	00f42023          	sw	a5,0(s0)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     c10:	40fba423          	sw	a5,1032(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c14:	00b507b3          	add	a5,a0,a1
     c18:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c1c:	0147d793          	srli	a5,a5,0x14
     c20:	80078793          	addi	a5,a5,-2048
     c24:	00f92223          	sw	a5,4(s2)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     c28:	3efbaa23          	sw	a5,1012(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c2c:	00b50533          	add	a0,a0,a1
     c30:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c34:	00d57533          	and	a0,a0,a3
     c38:	00e56533          	or	a0,a0,a4
     c3c:	00a4a223          	sw	a0,4(s1)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     c40:	40aba023          	sw	a0,1024(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c44:	00b787b3          	add	a5,a5,a1
     c48:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c4c:	0187d793          	srli	a5,a5,0x18
     c50:	0077f793          	andi	a5,a5,7
     c54:	00578793          	addi	a5,a5,5
     c58:	00f42223          	sw	a5,4(s0)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     c5c:	40fba623          	sw	a5,1036(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c60:	00b507b3          	add	a5,a0,a1
     c64:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     c68:	0147d793          	srli	a5,a5,0x14
     c6c:	80078793          	addi	a5,a5,-2048
     c70:	00f92423          	sw	a5,8(s2)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     c74:	3efbac23          	sw	a5,1016(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c78:	00b50533          	add	a0,a0,a1
     c7c:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     c80:	00d57533          	and	a0,a0,a3
     c84:	00e56733          	or	a4,a0,a4
     c88:	00e4a423          	sw	a4,8(s1)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     c8c:	40eba223          	sw	a4,1028(s7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c90:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c94:	0187d713          	srli	a4,a5,0x18
     c98:	00777713          	andi	a4,a4,7
     c9c:	00570713          	addi	a4,a4,5
     ca0:	00e42423          	sw	a4,8(s0)
    for (uint32_t c = 0; c < ch; ++c) {
     ca4:	02f12623          	sw	a5,44(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ca8:	40eba823          	sw	a4,1040(s7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cac:	b00027f3          	csrr	a5,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     cb0:	000caf03          	lw	t5,0(s9)
     cb4:	004bae83          	lw	t4,4(s7)
     cb8:	00cbae03          	lw	t3,12(s7)
     cbc:	010ba303          	lw	t1,16(s7)
     cc0:	018ba883          	lw	a7,24(s7)
     cc4:	01cbaf83          	lw	t6,28(s7)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     cc8:	80002cb7          	lui	s9,0x80002
     ccc:	000016b7          	lui	a3,0x1
     cd0:	800005b7          	lui	a1,0x80000
     cd4:	80003537          	lui	a0,0x80003
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cd8:	00f12e23          	sw	a5,28(sp)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     cdc:	00000813          	li	a6,0
     ce0:	00100793          	li	a5,1
     ce4:	00100713          	li	a4,1
     ce8:	80168693          	addi	a3,a3,-2047 # 801 <main+0x7d>
     cec:	504c8613          	addi	a2,s9,1284 # 80002504 <buf1>
     cf0:	41458593          	addi	a1,a1,1044 # 80000414 <min_conv_w.1>
     cf4:	50850513          	addi	a0,a0,1288 # 80003508 <buf0>
    LOAD_MIN_QP(qi, 2U); ++qi;
     cf8:	0fe1a623          	sw	t5,236(gp) # 800008ec <q_bias>
     cfc:	01d92223          	sw	t4,4(s2)
     d00:	0fc1a023          	sw	t3,224(gp) # 800008e0 <q_mult>
     d04:	0064a223          	sw	t1,4(s1)
     d08:	0d11aa23          	sw	a7,212(gp) # 800008d4 <q_shift>
     d0c:	01f42223          	sw	t6,4(s0)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     d10:	cd4ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     d14:	2c051063          	bnez	a0,fd4 <main+0x850>
    ++wi;
    p_main = &buf1; p_next = &buf0;

    // Red 2: (2049 -> 1025, 2->2)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    maxpool_2ch(p_main->bytes, buf_skip.bytes, 2049U, 2U);
     d18:	000015b7          	lui	a1,0x1
     d1c:	00200613          	li	a2,2
     d20:	80158593          	addi	a1,a1,-2047 # 801 <main+0x7d>
     d24:	504c8513          	addi	a0,s9,1284
     d28:	fa8ff0ef          	jal	4d0 <maxpool_2ch.constprop.0>
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     d2c:	028baf03          	lw	t5,40(s7)
     d30:	030bae83          	lw	t4,48(s7)
     d34:	034bae03          	lw	t3,52(s7)
     d38:	03cba303          	lw	t1,60(s7)
     d3c:	040ba883          	lw	a7,64(s7)
     d40:	024baf83          	lw	t6,36(s7)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d44:	000016b7          	lui	a3,0x1
     d48:	80003637          	lui	a2,0x80003
     d4c:	800005b7          	lui	a1,0x80000
     d50:	00000813          	li	a6,0
     d54:	00100793          	li	a5,1
     d58:	00200713          	li	a4,2
     d5c:	80168693          	addi	a3,a3,-2047 # 801 <main+0x7d>
     d60:	50860613          	addi	a2,a2,1288 # 80003508 <buf0>
     d64:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     d68:	504c8513          	addi	a0,s9,1284
    LOAD_MIN_QP(qi, 2U); ++qi;
     d6c:	0ff1a623          	sw	t6,236(gp) # 800008ec <q_bias>
     d70:	01e92223          	sw	t5,4(s2)
     d74:	0fd1a023          	sw	t4,224(gp) # 800008e0 <q_mult>
     d78:	01c4a223          	sw	t3,4(s1)
     d7c:	0c61aa23          	sw	t1,212(gp) # 800008d4 <q_shift>
     d80:	01142223          	sw	a7,4(s0)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d84:	c60ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     d88:	24051e63          	bnez	a0,fe4 <main+0x860>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     d8c:	04cbaf03          	lw	t5,76(s7)
     d90:	054bae83          	lw	t4,84(s7)
     d94:	058bae03          	lw	t3,88(s7)
     d98:	060ba303          	lw	t1,96(s7)
     d9c:	064ba883          	lw	a7,100(s7)
     da0:	048baf83          	lw	t6,72(s7)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     da4:	000016b7          	lui	a3,0x1
     da8:	80003d37          	lui	s10,0x80003
     dac:	f8000813          	li	a6,-128
     db0:	00200793          	li	a5,2
     db4:	00200713          	li	a4,2
     db8:	80168693          	addi	a3,a3,-2047 # 801 <main+0x7d>
     dbc:	504c8613          	addi	a2,s9,1284
     dc0:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
     dc4:	508d0513          	addi	a0,s10,1288 # 80003508 <buf0>
    LOAD_MIN_QP(qi, 2U); ++qi;
     dc8:	0ff1a623          	sw	t6,236(gp) # 800008ec <q_bias>
     dcc:	01e92223          	sw	t5,4(s2)
     dd0:	0fd1a023          	sw	t4,224(gp) # 800008e0 <q_mult>
     dd4:	01c4a223          	sw	t3,4(s1)
     dd8:	0c61aa23          	sw	t1,212(gp) # 800008d4 <q_shift>
     ddc:	01142223          	sw	a7,4(s0)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     de0:	c04ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     de4:	20051063          	bnez	a0,fe4 <main+0x860>
#endif
    ++wi;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, 1025U * 2U);
     de8:	00001637          	lui	a2,0x1
     dec:	508d0593          	addi	a1,s10,1288
     df0:	504c8513          	addi	a0,s9,1284
     df4:	80260613          	addi	a2,a2,-2046 # 802 <main+0x7e>
     df8:	de0ff0ef          	jal	3d8 <residual_add.constprop.0>
#endif
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
     dfc:	00412783          	lw	a5,4(sp)
    residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, 1025U * 2U);
     e00:	504c8c93          	addi	s9,s9,1284
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     e04:	00200893          	li	a7,2
     e08:	00f12423          	sw	a5,8(sp)
    residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, 1025U * 2U);
     e0c:	00300793          	li	a5,3
     e10:	00f12623          	sw	a5,12(sp)
     e14:	508d0793          	addi	a5,s10,1288
     e18:	40100d13          	li	s10,1025
     e1c:	01912223          	sw	s9,4(sp)
     e20:	01612823          	sw	s6,16(sp)
     e24:	000c0c93          	mv	s9,s8
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e28:	20100d93          	li	s11,513
     e2c:	000d0c13          	mv	s8,s10
     e30:	00078b13          	mv	s6,a5
     e34:	00088d13          	mv	s10,a7
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
     e38:	000d0613          	mv	a2,s10
     e3c:	000c0593          	mv	a1,s8
     e40:	000b0513          	mv	a0,s6
     e44:	01612c23          	sw	s6,24(sp)
     e48:	e88ff0ef          	jal	4d0 <maxpool_2ch.constprop.0>
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     e4c:	06ccaf03          	lw	t5,108(s9)
     e50:	070cae83          	lw	t4,112(s9)
     e54:	078cae03          	lw	t3,120(s9)
     e58:	07cca803          	lw	a6,124(s9)
     e5c:	084ca703          	lw	a4,132(s9)
     e60:	088ca783          	lw	a5,136(s9)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
     e64:	00412583          	lw	a1,4(sp)
     e68:	000c0613          	mv	a2,s8
     e6c:	000b0513          	mv	a0,s6
        LOAD_MIN_QP(qi, 2U); ++qi;
     e70:	0fe1a623          	sw	t5,236(gp) # 800008ec <q_bias>
     e74:	01d92223          	sw	t4,4(s2)
     e78:	0fc1a023          	sw	t3,224(gp) # 800008e0 <q_mult>
     e7c:	0104a223          	sw	a6,4(s1)
     e80:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
     e84:	00f42223          	sw	a5,4(s0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
     e88:	eecff0ef          	jal	574 <preact_relu.constprop.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     e8c:	00812503          	lw	a0,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     e90:	090ca383          	lw	t2,144(s9)
     e94:	094ca283          	lw	t0,148(s9)
     e98:	09ccaf83          	lw	t6,156(s9)
     e9c:	0a0caf03          	lw	t5,160(s9)
     ea0:	0a8cae83          	lw	t4,168(s9)
     ea4:	0accae03          	lw	t3,172(s9)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     ea8:	fc050593          	addi	a1,a0,-64
     eac:	00412503          	lw	a0,4(sp)
     eb0:	00000813          	li	a6,0
     eb4:	00100793          	li	a5,1
     eb8:	00200713          	li	a4,2
     ebc:	000c0693          	mv	a3,s8
     ec0:	000b0613          	mv	a2,s6
        LOAD_MIN_QP(qi, 2U); ++qi;
     ec4:	0e71a623          	sw	t2,236(gp) # 800008ec <q_bias>
     ec8:	00592223          	sw	t0,4(s2)
     ecc:	0ff1a023          	sw	t6,224(gp) # 800008e0 <q_mult>
     ed0:	01e4a223          	sw	t5,4(s1)
     ed4:	0dd1aa23          	sw	t4,212(gp) # 800008d4 <q_shift>
     ed8:	01c42223          	sw	t3,4(s0)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     edc:	b08ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     ee0:	10051263          	bnez	a0,fe4 <main+0x860>
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
     ee4:	00c12883          	lw	a7,12(sp)
     ee8:	0d0cae03          	lw	t3,208(s9)
     eec:	0b4ca383          	lw	t2,180(s9)
     ef0:	0b8ca283          	lw	t0,184(s9)
     ef4:	0c0caf83          	lw	t6,192(s9)
     ef8:	0c4caf03          	lw	t5,196(s9)
     efc:	0cccae83          	lw	t4,204(s9)
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
#else
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     f00:	00412603          	lw	a2,4(sp)
     f04:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f08:	00388893          	addi	a7,a7,3
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     f0c:	f8000813          	li	a6,-128
     f10:	00100793          	li	a5,1
     f14:	00200713          	li	a4,2
     f18:	000c0693          	mv	a3,s8
     f1c:	000b0513          	mv	a0,s6
        LOAD_MIN_QP(qi, 2U); ++qi;
     f20:	01c42223          	sw	t3,4(s0)
     f24:	0e71a623          	sw	t2,236(gp) # 800008ec <q_bias>
     f28:	00592223          	sw	t0,4(s2)
     f2c:	0ff1a023          	sw	t6,224(gp) # 800008e0 <q_mult>
     f30:	01e4a223          	sw	t5,4(s1)
     f34:	0dd1aa23          	sw	t4,212(gp) # 800008d4 <q_shift>
     f38:	01112623          	sw	a7,12(sp)
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     f3c:	aa8ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     f40:	00050e13          	mv	t3,a0
     f44:	0a051063          	bnez	a0,fe4 <main+0x860>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     f48:	00412783          	lw	a5,4(sp)
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     f4c:	01012583          	lw	a1,16(sp)
     f50:	001d1e93          	slli	t4,s10,0x1
     f54:	000b0713          	mv	a4,s6
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     f58:	00000613          	li	a2,0
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
     f5c:	00078683          	lb	a3,0(a5)
        if (i0 + 1U < len_in) {
     f60:	0d85e463          	bltu	a1,s8,1028 <main+0x8a4>
            out[pos * 2U] = in[i0 * 2U];
     f64:	00d70023          	sb	a3,0(a4)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
     f68:	00178683          	lb	a3,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     f6c:	00160613          	addi	a2,a2,1
     f70:	01a585b3          	add	a1,a1,s10
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
     f74:	00d700a3          	sb	a3,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     f78:	01d787b3          	add	a5,a5,t4
     f7c:	00270713          	addi	a4,a4,2
     f80:	fdb61ee3          	bne	a2,s11,f5c <main+0x7d8>
        pool_2ch_mmio_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
#else
        pool_2ch_dmem_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
#endif
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, next_len * 2U);
     f84:	00412d03          	lw	s10,4(sp)
     f88:	000b0513          	mv	a0,s6
     f8c:	40200613          	li	a2,1026
     f90:	000d0593          	mv	a1,s10
     f94:	01c12a23          	sw	t3,20(sp)
     f98:	c40ff0ef          	jal	3d8 <residual_add.constprop.0>
    for (uint32_t b = 0; b < 8U; ++b) {
     f9c:	00812703          	lw	a4,8(sp)
     fa0:	01b00693          	li	a3,27
     fa4:	000b0793          	mv	a5,s6
     fa8:	08070713          	addi	a4,a4,128
     fac:	00e12423          	sw	a4,8(sp)
     fb0:	00c12703          	lw	a4,12(sp)
     fb4:	01412e03          	lw	t3,20(sp)
     fb8:	06cc8c93          	addi	s9,s9,108
     fbc:	20100c13          	li	s8,513
     fc0:	000d0b13          	mv	s6,s10
     fc4:	0ad70863          	beq	a4,a3,1074 <main+0x8f0>
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     fc8:	01012d03          	lw	s10,16(sp)
     fcc:	00f12223          	sw	a5,4(sp)
     fd0:	e69ff06f          	j	e38 <main+0x6b4>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     fd4:	000025b7          	lui	a1,0x2
     fd8:	21858593          	addi	a1,a1,536 # 2218 <__fini_array_end>
     fdc:	fff50537          	lui	a0,0xfff50
     fe0:	170010ef          	jal	2150 <neorv32_uart_printf>
     fe4:	00100e13          	li	t3,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     fe8:	06c12083          	lw	ra,108(sp)
     fec:	06812403          	lw	s0,104(sp)
     ff0:	06412483          	lw	s1,100(sp)
     ff4:	06012903          	lw	s2,96(sp)
     ff8:	05c12983          	lw	s3,92(sp)
     ffc:	05812a03          	lw	s4,88(sp)
    1000:	05412a83          	lw	s5,84(sp)
    1004:	05012b03          	lw	s6,80(sp)
    1008:	04c12b83          	lw	s7,76(sp)
    100c:	04812c03          	lw	s8,72(sp)
    1010:	04412c83          	lw	s9,68(sp)
    1014:	04012d03          	lw	s10,64(sp)
    1018:	03c12d83          	lw	s11,60(sp)
    101c:	000e0513          	mv	a0,t3
    1020:	07010113          	addi	sp,sp,112
    1024:	00008067          	ret
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1028:	00278503          	lb	a0,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    102c:	00270713          	addi	a4,a4,2
    1030:	00160613          	addi	a2,a2,1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1034:	00d50533          	add	a0,a0,a3
    1038:	01f55693          	srli	a3,a0,0x1f
    103c:	00a686b3          	add	a3,a3,a0
    1040:	4016d693          	srai	a3,a3,0x1
    1044:	fed70f23          	sb	a3,-2(a4)
    1048:	00378683          	lb	a3,3(a5)
    104c:	00178503          	lb	a0,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1050:	01a585b3          	add	a1,a1,s10
    1054:	01d787b3          	add	a5,a5,t4
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
    1058:	00d50533          	add	a0,a0,a3
    105c:	01f55693          	srli	a3,a0,0x1f
    1060:	00a686b3          	add	a3,a3,a0
    1064:	4016d693          	srai	a3,a3,0x1
    1068:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    106c:	efb618e3          	bne	a2,s11,f5c <main+0x7d8>
    1070:	f15ff06f          	j	f84 <main+0x800>
    1074:	00412c83          	lw	s9,4(sp)
    1078:	01812583          	lw	a1,24(sp)
    LOAD_MIN_QP(qi, 2U); ++qi;
    107c:	3d0ba883          	lw	a7,976(s7)
    1080:	3d8ba803          	lw	a6,984(s7)
    1084:	3dcba683          	lw	a3,988(s7)
    1088:	3e4ba703          	lw	a4,996(s7)
    108c:	3e8ba783          	lw	a5,1000(s7)
    1090:	3ccba303          	lw	t1,972(s7)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    1094:	20100613          	li	a2,513
    1098:	000c8513          	mv	a0,s9
    LOAD_MIN_QP(qi, 2U); ++qi;
    109c:	0e61a623          	sw	t1,236(gp) # 800008ec <q_bias>
    10a0:	0f01a023          	sw	a6,224(gp) # 800008e0 <q_mult>
    10a4:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
    10a8:	01c12423          	sw	t3,8(sp)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    10ac:	00b12223          	sw	a1,4(sp)
    LOAD_MIN_QP(qi, 2U); ++qi;
    10b0:	01192223          	sw	a7,4(s2)
    10b4:	00d4a223          	sw	a3,4(s1)
    10b8:	00f42223          	sw	a5,4(s0)
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
    10bc:	cb8ff0ef          	jal	574 <preact_relu.constprop.0>
    LOAD_MIN_QP(qi, 3U); ++qi;
    10c0:	3f0baf03          	lw	t5,1008(s7)
    10c4:	3f4bae83          	lw	t4,1012(s7)
    10c8:	3f8ba883          	lw	a7,1016(s7)
    10cc:	3fcba803          	lw	a6,1020(s7)
    10d0:	400ba503          	lw	a0,1024(s7)
    10d4:	404ba603          	lw	a2,1028(s7)
    10d8:	408ba683          	lw	a3,1032(s7)
    10dc:	40cba703          	lw	a4,1036(s7)
    10e0:	410ba783          	lw	a5,1040(s7)
    10e4:	00412583          	lw	a1,4(sp)
    for (uint32_t c = 0; c < 3U; ++c) {
    10e8:	00812e03          	lw	t3,8(sp)
    10ec:	00001337          	lui	t1,0x1
    LOAD_MIN_QP(qi, 3U); ++qi;
    10f0:	01e92023          	sw	t5,0(s2)
    10f4:	01d92223          	sw	t4,4(s2)
    10f8:	01192423          	sw	a7,8(s2)
    10fc:	0104a023          	sw	a6,0(s1)
    1100:	00a4a223          	sw	a0,4(s1)
    1104:	00c4a423          	sw	a2,8(s1)
    1108:	00d42023          	sw	a3,0(s0)
    110c:	00e42223          	sw	a4,4(s0)
    1110:	00f42423          	sw	a5,8(s0)
    1114:	02810e93          	addi	t4,sp,40
    1118:	0ec18a93          	addi	s5,gp,236 # 800008ec <q_bias>
    111c:	0e018a13          	addi	s4,gp,224 # 800008e0 <q_mult>
    1120:	0d418993          	addi	s3,gp,212 # 800008d4 <q_shift>
    1124:	00000893          	li	a7,0
    1128:	40258813          	addi	a6,a1,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    112c:	400002b7          	lui	t0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1130:	00100f93          	li	t6,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1134:	f8000f13          	li	t5,-128
    1138:	07f00393          	li	t2,127
    for (uint32_t c = 0; c < 3U; ++c) {
    113c:	c0630313          	addi	t1,t1,-1018 # c06 <main+0x482>
        for (uint32_t i = 0; i < flat_len; ++i)
    1140:	80001737          	lui	a4,0x80001
    1144:	8f870713          	addi	a4,a4,-1800 # 800008f8 <w_buf>
    1148:	00058793          	mv	a5,a1
    114c:	00e886b3          	add	a3,a7,a4
        int32_t sum = 0;
    1150:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1154:	00078703          	lb	a4,0(a5)
    1158:	00068503          	lb	a0,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    115c:	00178793          	addi	a5,a5,1
    1160:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1164:	02a70733          	mul	a4,a4,a0
    1168:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    116c:	ff0794e3          	bne	a5,a6,1154 <main+0x9d0>
    const int32_t corrected = raw + q_bias[ch];
    1170:	000aa703          	lw	a4,0(s5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1174:	000a2783          	lw	a5,0(s4)
    const uint32_t shift = q_shift[ch];
    1178:	0009a403          	lw	s0,0(s3)
    const int32_t corrected = raw + q_bias[ch];
    117c:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1180:	02f606b3          	mul	a3,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1184:	008f9533          	sll	a0,t6,s0
    1188:	fff50513          	addi	a0,a0,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    const uint32_t threshold = (mask >> 1) + (high < 0);
    118c:	00155713          	srli	a4,a0,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1190:	f8000093          	li	ra,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1194:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1198:	005687b3          	add	a5,a3,t0
    119c:	00d7b6b3          	sltu	a3,a5,a3
    11a0:	01f7d793          	srli	a5,a5,0x1f
    11a4:	00c686b3          	add	a3,a3,a2
    11a8:	00169693          	slli	a3,a3,0x1
    11ac:	00f6e7b3          	or	a5,a3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    11b0:	01f7d693          	srli	a3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    11b4:	00f57533          	and	a0,a0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    11b8:	00d70733          	add	a4,a4,a3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    11bc:	00a73733          	sltu	a4,a4,a0
    11c0:	4087d7b3          	sra	a5,a5,s0
    11c4:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    11c8:	01e7c863          	blt	a5,t5,11d8 <main+0xa54>
    11cc:	0af3c063          	blt	t2,a5,126c <main+0xae8>
    11d0:	01879093          	slli	ra,a5,0x18
    11d4:	4180d093          	srai	ra,ra,0x18
        out[c] = requant_sample(sum, c, -128);
    11d8:	001e8023          	sb	ra,0(t4)
    for (uint32_t c = 0; c < 3U; ++c) {
    11dc:	40288893          	addi	a7,a7,1026
    11e0:	001e8e93          	addi	t4,t4,1
    11e4:	004a8a93          	addi	s5,s5,4
    11e8:	004a0a13          	addi	s4,s4,4
    11ec:	00498993          	addi	s3,s3,4
    11f0:	f46898e3          	bne	a7,t1,1140 <main+0x9bc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11f4:	01c12223          	sw	t3,4(sp)
    11f8:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    11fc:	02810683          	lb	a3,40(sp)
    1200:	811ca7b7          	lui	a5,0x811ca
    1204:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1208:	0ff6f593          	zext.b	a1,a3
    120c:	01000837          	lui	a6,0x1000
    1210:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1214:	00f5c5b3          	xor	a1,a1,a5
    1218:	030585b3          	mul	a1,a1,a6
    121c:	02910703          	lb	a4,41(sp)
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1220:	01c12883          	lw	a7,28(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1224:	02a10783          	lb	a5,42(sp)
    1228:	0ff77513          	zext.b	a0,a4
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    122c:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1230:	0ff7f313          	zext.b	t1,a5
    1234:	00a5c5b3          	xor	a1,a1,a0
    1238:	030588b3          	mul	a7,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    123c:	000025b7          	lui	a1,0x2
    1240:	23058593          	addi	a1,a1,560 # 2230 <__fini_array_end+0x18>
    1244:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1248:	0068c8b3          	xor	a7,a7,t1
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    124c:	03088833          	mul	a6,a7,a6
    1250:	701000ef          	jal	2150 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    1254:	000025b7          	lui	a1,0x2
    1258:	25058593          	addi	a1,a1,592 # 2250 <__fini_array_end+0x38>
    125c:	fff50537          	lui	a0,0xfff50
    1260:	6f1000ef          	jal	2150 <neorv32_uart_printf>
    1264:	00412e03          	lw	t3,4(sp)
    return 0;
    1268:	d81ff06f          	j	fe8 <main+0x864>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    126c:	07f00093          	li	ra,127
    1270:	f69ff06f          	j	11d8 <main+0xa54>

00001274 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1274:	000027b7          	lui	a5,0x2
    1278:	26078793          	addi	a5,a5,608 # 2260 <__fini_array_end+0x48>
    127c:	0047a683          	lw	a3,4(a5)
    1280:	0087a703          	lw	a4,8(a5)
    1284:	0007a803          	lw	a6,0(a5)
    1288:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    128c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1290:	00d12823          	sw	a3,16(sp)
    1294:	00e12a23          	sw	a4,20(sp)
    1298:	00f12c23          	sw	a5,24(sp)
    129c:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    12a0:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    12a4:	ffe60693          	addi	a3,a2,-2
    12a8:	00e00793          	li	a5,14
    tmp[i] = 0;
    12ac:	02012023          	sw	zero,32(sp)
    12b0:	02012223          	sw	zero,36(sp)
    12b4:	02012423          	sw	zero,40(sp)
    12b8:	02012623          	sw	zero,44(sp)
    12bc:	02012823          	sw	zero,48(sp)
    12c0:	02012a23          	sw	zero,52(sp)
    12c4:	02012c23          	sw	zero,56(sp)
    12c8:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    12cc:	03f10713          	addi	a4,sp,63
    12d0:	04d7e463          	bltu	a5,a3,1318 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    12d4:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    12d8:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    12dc:	00058693          	mv	a3,a1
    12e0:	04078793          	addi	a5,a5,64
    12e4:	002787b3          	add	a5,a5,sp
    12e8:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    12ec:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    12f0:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    12f4:	fec6f0e3          	bgeu	a3,a2,12d4 <neorv32_aux_itoa+0x60>
    12f8:	01c10793          	addi	a5,sp,28
    12fc:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1300:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1304:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1308:	00070663          	beqz	a4,1314 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    130c:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1310:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1314:	fef696e3          	bne	a3,a5,1300 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    1318:	00050023          	sb	zero,0(a0)
}
    131c:	04010113          	addi	sp,sp,64
    1320:	00008067          	ret

00001324 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1324:	34011073          	csrw	mscratch,sp
    1328:	f8010113          	addi	sp,sp,-128
    132c:	00112223          	sw	ra,4(sp)
    1330:	340110f3          	csrrw	ra,mscratch,sp
    1334:	00112423          	sw	ra,8(sp)
    1338:	00312623          	sw	gp,12(sp)
    133c:	00412823          	sw	tp,16(sp)
    1340:	00512a23          	sw	t0,20(sp)
    1344:	00612c23          	sw	t1,24(sp)
    1348:	00712e23          	sw	t2,28(sp)
    134c:	02812023          	sw	s0,32(sp)
    1350:	02912223          	sw	s1,36(sp)
    1354:	02a12423          	sw	a0,40(sp)
    1358:	02b12623          	sw	a1,44(sp)
    135c:	02c12823          	sw	a2,48(sp)
    1360:	02d12a23          	sw	a3,52(sp)
    1364:	02e12c23          	sw	a4,56(sp)
    1368:	02f12e23          	sw	a5,60(sp)
    136c:	05012023          	sw	a6,64(sp)
    1370:	05112223          	sw	a7,68(sp)
    1374:	05212423          	sw	s2,72(sp)
    1378:	05312623          	sw	s3,76(sp)
    137c:	05412823          	sw	s4,80(sp)
    1380:	05512a23          	sw	s5,84(sp)
    1384:	05612c23          	sw	s6,88(sp)
    1388:	05712e23          	sw	s7,92(sp)
    138c:	07812023          	sw	s8,96(sp)
    1390:	07912223          	sw	s9,100(sp)
    1394:	07a12423          	sw	s10,104(sp)
    1398:	07b12623          	sw	s11,108(sp)
    139c:	07c12823          	sw	t3,112(sp)
    13a0:	07d12a23          	sw	t4,116(sp)
    13a4:	07e12c23          	sw	t5,120(sp)
    13a8:	07f12e23          	sw	t6,124(sp)
    13ac:	34202573          	csrr	a0,mcause
    13b0:	01855593          	srli	a1,a0,0x18
    13b4:	01f57613          	andi	a2,a0,31
    13b8:	00261613          	slli	a2,a2,0x2
    13bc:	00b60633          	add	a2,a2,a1
    13c0:	80003517          	auipc	a0,0x80003
    13c4:	14c50513          	addi	a0,a0,332 # 8000450c <__neorv32_rte_vector_lut>
    13c8:	00a60633          	add	a2,a2,a0
    13cc:	00062603          	lw	a2,0(a2)
    13d0:	000600e7          	jalr	a2
    13d4:	34202573          	csrr	a0,mcause
    13d8:	00054c63          	bltz	a0,13f0 <__neorv32_rte_core+0xcc>
    13dc:	00100593          	li	a1,1
    13e0:	00b50863          	beq	a0,a1,13f0 <__neorv32_rte_core+0xcc>
    13e4:	341025f3          	csrr	a1,mepc
    13e8:	00458513          	addi	a0,a1,4
    13ec:	34151073          	csrw	mepc,a0
    13f0:	00412083          	lw	ra,4(sp)
    13f4:	00c12183          	lw	gp,12(sp)
    13f8:	01012203          	lw	tp,16(sp)
    13fc:	01412283          	lw	t0,20(sp)
    1400:	01812303          	lw	t1,24(sp)
    1404:	01c12383          	lw	t2,28(sp)
    1408:	02012403          	lw	s0,32(sp)
    140c:	02412483          	lw	s1,36(sp)
    1410:	02812503          	lw	a0,40(sp)
    1414:	02c12583          	lw	a1,44(sp)
    1418:	03012603          	lw	a2,48(sp)
    141c:	03412683          	lw	a3,52(sp)
    1420:	03812703          	lw	a4,56(sp)
    1424:	03c12783          	lw	a5,60(sp)
    1428:	04012803          	lw	a6,64(sp)
    142c:	04412883          	lw	a7,68(sp)
    1430:	04812903          	lw	s2,72(sp)
    1434:	04c12983          	lw	s3,76(sp)
    1438:	05012a03          	lw	s4,80(sp)
    143c:	05412a83          	lw	s5,84(sp)
    1440:	05812b03          	lw	s6,88(sp)
    1444:	05c12b83          	lw	s7,92(sp)
    1448:	06012c03          	lw	s8,96(sp)
    144c:	06412c83          	lw	s9,100(sp)
    1450:	06812d03          	lw	s10,104(sp)
    1454:	06c12d83          	lw	s11,108(sp)
    1458:	07012e03          	lw	t3,112(sp)
    145c:	07412e83          	lw	t4,116(sp)
    1460:	07812f03          	lw	t5,120(sp)
    1464:	07c12f83          	lw	t6,124(sp)
    1468:	00812103          	lw	sp,8(sp)
    146c:	30200073          	mret

00001470 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1470:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1474:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1478:	02112e23          	sw	ra,60(sp)
    147c:	02912a23          	sw	s1,52(sp)
    1480:	03212823          	sw	s2,48(sp)
    1484:	03312623          	sw	s3,44(sp)
    1488:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    148c:	00d000ef          	jal	1c98 <neorv32_uart_available>
    1490:	0c051463          	bnez	a0,1558 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1494:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1498:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    149c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    14a0:	08078e63          	beqz	a5,153c <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a4:	7f4000ef          	jal	1c98 <neorv32_uart_available>
    14a8:	0c051263          	bnez	a0,156c <__neorv32_rte_panic+0xfc>
    14ac:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14b0:	00b7d713          	srli	a4,a5,0xb
    14b4:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14bc:	04070263          	beqz	a4,1500 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14c0:	7d8000ef          	jal	1c98 <neorv32_uart_available>
    14c4:	0a051e63          	bnez	a0,1580 <__neorv32_rte_panic+0x110>
    14c8:	34202973          	csrr	s2,mcause
  switch (cause) {
    14cc:	00b00793          	li	a5,11
    14d0:	0527fa63          	bgeu	a5,s2,1524 <__neorv32_rte_panic+0xb4>
    14d4:	800007b7          	lui	a5,0x80000
    14d8:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    14dc:	00f907b3          	add	a5,s2,a5
    14e0:	01c00713          	li	a4,28
    14e4:	0af76863          	bltu	a4,a5,1594 <__neorv32_rte_panic+0x124>
    14e8:	00002737          	lui	a4,0x2
    14ec:	00279793          	slli	a5,a5,0x2
    14f0:	59870713          	addi	a4,a4,1432 # 2598 <__fini_array_end+0x380>
    14f4:	00e787b3          	add	a5,a5,a4
    14f8:	0007a783          	lw	a5,0(a5)
    14fc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1500:	798000ef          	jal	1c98 <neorv32_uart_available>
    1504:	fc0502e3          	beqz	a0,14c8 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    1508:	000025b7          	lui	a1,0x2
    150c:	2a458593          	addi	a1,a1,676 # 22a4 <__fini_array_end+0x8c>
    1510:	fff50537          	lui	a0,0xfff50
    1514:	06d000ef          	jal	1d80 <neorv32_uart_puts>
    1518:	34202973          	csrr	s2,mcause
  switch (cause) {
    151c:	00b00793          	li	a5,11
    1520:	fb27eae3          	bltu	a5,s2,14d4 <__neorv32_rte_panic+0x64>
    1524:	00002737          	lui	a4,0x2
    1528:	00291793          	slli	a5,s2,0x2
    152c:	60c70713          	addi	a4,a4,1548 # 260c <__fini_array_end+0x3f4>
    1530:	00e787b3          	add	a5,a5,a4
    1534:	0007a783          	lw	a5,0(a5)
    1538:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    153c:	75c000ef          	jal	1c98 <neorv32_uart_available>
    1540:	f60506e3          	beqz	a0,14ac <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1544:	000025b7          	lui	a1,0x2
    1548:	29858593          	addi	a1,a1,664 # 2298 <__fini_array_end+0x80>
    154c:	fff50537          	lui	a0,0xfff50
    1550:	031000ef          	jal	1d80 <neorv32_uart_puts>
}
    1554:	f59ff06f          	j	14ac <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1558:	000025b7          	lui	a1,0x2
    155c:	27458593          	addi	a1,a1,628 # 2274 <__fini_array_end+0x5c>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	01d000ef          	jal	1d80 <neorv32_uart_puts>
}
    1568:	f2dff06f          	j	1494 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    156c:	000025b7          	lui	a1,0x2
    1570:	29058593          	addi	a1,a1,656 # 2290 <__fini_array_end+0x78>
    1574:	fff50537          	lui	a0,0xfff50
    1578:	009000ef          	jal	1d80 <neorv32_uart_puts>
}
    157c:	f31ff06f          	j	14ac <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1580:	000025b7          	lui	a1,0x2
    1584:	2a058593          	addi	a1,a1,672 # 22a0 <__fini_array_end+0x88>
    1588:	fff50537          	lui	a0,0xfff50
    158c:	7f4000ef          	jal	1d80 <neorv32_uart_puts>
}
    1590:	f39ff06f          	j	14c8 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1594:	fff50537          	lui	a0,0xfff50
    1598:	700000ef          	jal	1c98 <neorv32_uart_available>
    159c:	64051863          	bnez	a0,1bec <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    15a0:	000024b7          	lui	s1,0x2
    15a4:	58448493          	addi	s1,s1,1412 # 2584 <__fini_array_end+0x36c>
    15a8:	0004a583          	lw	a1,0(s1)
    15ac:	0044a603          	lw	a2,4(s1)
    15b0:	0084a683          	lw	a3,8(s1)
    15b4:	00c4a703          	lw	a4,12(s1)
    15b8:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15bc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15c0:	00b12623          	sw	a1,12(sp)
    15c4:	00c12823          	sw	a2,16(sp)
    15c8:	00d12a23          	sw	a3,20(sp)
    15cc:	00e12c23          	sw	a4,24(sp)
    15d0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d4:	6c4000ef          	jal	1c98 <neorv32_uart_available>
    15d8:	50051c63          	bnez	a0,1af0 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15dc:	00100993          	li	s3,1
    15e0:	0480006f          	j	1628 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e4:	fff50537          	lui	a0,0xfff50
    15e8:	000024b7          	lui	s1,0x2
    15ec:	6ac000ef          	jal	1c98 <neorv32_uart_available>
    15f0:	58448493          	addi	s1,s1,1412 # 2584 <__fini_array_end+0x36c>
    15f4:	fe0504e3          	beqz	a0,15dc <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    15f8:	000025b7          	lui	a1,0x2
    15fc:	2d858593          	addi	a1,a1,728 # 22d8 <__fini_array_end+0xc0>
    1600:	fff50537          	lui	a0,0xfff50
    1604:	77c000ef          	jal	1d80 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1608:	00100993          	li	s3,1
    160c:	01c0006f          	j	1628 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1610:	fff50537          	lui	a0,0xfff50
    1614:	684000ef          	jal	1c98 <neorv32_uart_available>
    1618:	5e051463          	bnez	a0,1c00 <__neorv32_rte_panic_halt+0x4a8>
    161c:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    1620:	00000993          	li	s3,0
    1624:	58448493          	addi	s1,s1,1412 # 2584 <__fini_array_end+0x36c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1628:	fff50537          	lui	a0,0xfff50
    162c:	66c000ef          	jal	1c98 <neorv32_uart_available>
    1630:	58051063          	bnez	a0,1bb0 <__neorv32_rte_panic_halt+0x458>
    1634:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1638:	0004a583          	lw	a1,0(s1)
    163c:	0044a603          	lw	a2,4(s1)
    1640:	0084a683          	lw	a3,8(s1)
    1644:	00c4a703          	lw	a4,12(s1)
    1648:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    164c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1650:	00b12623          	sw	a1,12(sp)
    1654:	00c12823          	sw	a2,16(sp)
    1658:	00d12a23          	sw	a3,20(sp)
    165c:	00e12c23          	sw	a4,24(sp)
    1660:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1664:	634000ef          	jal	1c98 <neorv32_uart_available>
    1668:	4e051863          	bnez	a0,1b58 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    166c:	fff50537          	lui	a0,0xfff50
    1670:	628000ef          	jal	1c98 <neorv32_uart_available>
    1674:	4c051863          	bnez	a0,1b44 <__neorv32_rte_panic_halt+0x3ec>
    1678:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    167c:	0004a583          	lw	a1,0(s1)
    1680:	0044a603          	lw	a2,4(s1)
    1684:	0084a683          	lw	a3,8(s1)
    1688:	00c4a703          	lw	a4,12(s1)
    168c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1690:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1694:	00b12623          	sw	a1,12(sp)
    1698:	00c12823          	sw	a2,16(sp)
    169c:	00d12a23          	sw	a3,20(sp)
    16a0:	00e12c23          	sw	a4,24(sp)
    16a4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a8:	5f0000ef          	jal	1c98 <neorv32_uart_available>
    16ac:	02051a63          	bnez	a0,16e0 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    16b0:	08094063          	bltz	s2,1730 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    16b4:	08099c63          	bnez	s3,174c <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16b8:	fff50537          	lui	a0,0xfff50
    16bc:	5dc000ef          	jal	1c98 <neorv32_uart_available>
    16c0:	0a051663          	bnez	a0,176c <__neorv32_rte_panic_halt+0x14>
}
    16c4:	03c12083          	lw	ra,60(sp)
    16c8:	03412483          	lw	s1,52(sp)
    16cc:	03012903          	lw	s2,48(sp)
    16d0:	02c12983          	lw	s3,44(sp)
    16d4:	02812a03          	lw	s4,40(sp)
    16d8:	04010113          	addi	sp,sp,64
    16dc:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    16e0:	03000593          	li	a1,48
    16e4:	fff50537          	lui	a0,0xfff50
    16e8:	02812c23          	sw	s0,56(sp)
    16ec:	680000ef          	jal	1d6c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    16f0:	07800593          	li	a1,120
    16f4:	fff50537          	lui	a0,0xfff50
    16f8:	674000ef          	jal	1d6c <neorv32_uart_putc>
    16fc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1700:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1704:	008a57b3          	srl	a5,s4,s0
    1708:	00f7f793          	andi	a5,a5,15
    170c:	02078793          	addi	a5,a5,32
    1710:	002787b3          	add	a5,a5,sp
    1714:	fec7c583          	lbu	a1,-20(a5)
    1718:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    171c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1720:	64c000ef          	jal	1d6c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1724:	fe9410e3          	bne	s0,s1,1704 <__neorv32_rte_panic+0x294>
    1728:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    172c:	f80954e3          	bgez	s2,16b4 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1730:	fff50537          	lui	a0,0xfff50
    1734:	564000ef          	jal	1c98 <neorv32_uart_available>
    1738:	4a051063          	bnez	a0,1bd8 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    173c:	00100793          	li	a5,1
    1740:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1744:	3047b073          	csrc	mie,a5
  if (fatal) {
    1748:	f60988e3          	beqz	s3,16b8 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    174c:	fff50537          	lui	a0,0xfff50
    1750:	548000ef          	jal	1c98 <neorv32_uart_available>
    1754:	46051863          	bnez	a0,1bc4 <__neorv32_rte_panic_halt+0x46c>

00001758 <__neorv32_rte_panic_halt>:
    asm volatile (
    1758:	10500073          	wfi
    175c:	ffdff06f          	j	1758 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1760:	fff50537          	lui	a0,0xfff50
    1764:	534000ef          	jal	1c98 <neorv32_uart_available>
    1768:	f4050ee3          	beqz	a0,16c4 <__neorv32_rte_panic+0x254>
}
    176c:	03c12083          	lw	ra,60(sp)
    1770:	03412483          	lw	s1,52(sp)
    1774:	03012903          	lw	s2,48(sp)
    1778:	02c12983          	lw	s3,44(sp)
    177c:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1780:	000025b7          	lui	a1,0x2
    1784:	56858593          	addi	a1,a1,1384 # 2568 <__fini_array_end+0x350>
    1788:	fff50537          	lui	a0,0xfff50
}
    178c:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1790:	5f00006f          	j	1d80 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1794:	fff50537          	lui	a0,0xfff50
    1798:	500000ef          	jal	1c98 <neorv32_uart_available>
    179c:	46051c63          	bnez	a0,1c14 <__neorv32_rte_panic_halt+0x4bc>
    17a0:	000024b7          	lui	s1,0x2
    17a4:	58448493          	addi	s1,s1,1412 # 2584 <__fini_array_end+0x36c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    17a8:	00100993          	li	s3,1
    17ac:	e7dff06f          	j	1628 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17b0:	fff50537          	lui	a0,0xfff50
    17b4:	4e4000ef          	jal	1c98 <neorv32_uart_available>
    17b8:	e60502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17bc:	000025b7          	lui	a1,0x2
    17c0:	33c58593          	addi	a1,a1,828 # 233c <__fini_array_end+0x124>
    17c4:	fff50537          	lui	a0,0xfff50
    17c8:	5b8000ef          	jal	1d80 <neorv32_uart_puts>
}
    17cc:	e51ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d0:	fff50537          	lui	a0,0xfff50
    17d4:	4c4000ef          	jal	1c98 <neorv32_uart_available>
    17d8:	e40502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17dc:	000025b7          	lui	a1,0x2
    17e0:	35858593          	addi	a1,a1,856 # 2358 <__fini_array_end+0x140>
    17e4:	fff50537          	lui	a0,0xfff50
    17e8:	598000ef          	jal	1d80 <neorv32_uart_puts>
}
    17ec:	e31ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f0:	fff50537          	lui	a0,0xfff50
    17f4:	4a4000ef          	jal	1c98 <neorv32_uart_available>
    17f8:	e20502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17fc:	000025b7          	lui	a1,0x2
    1800:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x154>
    1804:	fff50537          	lui	a0,0xfff50
    1808:	578000ef          	jal	1d80 <neorv32_uart_puts>
}
    180c:	e11ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1810:	fff50537          	lui	a0,0xfff50
    1814:	484000ef          	jal	1c98 <neorv32_uart_available>
    1818:	e00502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    181c:	000025b7          	lui	a1,0x2
    1820:	38c58593          	addi	a1,a1,908 # 238c <__fini_array_end+0x174>
    1824:	fff50537          	lui	a0,0xfff50
    1828:	558000ef          	jal	1d80 <neorv32_uart_puts>
}
    182c:	df1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1830:	fff50537          	lui	a0,0xfff50
    1834:	464000ef          	jal	1c98 <neorv32_uart_available>
    1838:	de0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    183c:	000025b7          	lui	a1,0x2
    1840:	31058593          	addi	a1,a1,784 # 2310 <__fini_array_end+0xf8>
    1844:	fff50537          	lui	a0,0xfff50
    1848:	538000ef          	jal	1d80 <neorv32_uart_puts>
}
    184c:	dd1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1850:	fff50537          	lui	a0,0xfff50
    1854:	444000ef          	jal	1c98 <neorv32_uart_available>
    1858:	dc0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    185c:	000025b7          	lui	a1,0x2
    1860:	32858593          	addi	a1,a1,808 # 2328 <__fini_array_end+0x110>
    1864:	fff50537          	lui	a0,0xfff50
    1868:	518000ef          	jal	1d80 <neorv32_uart_puts>
}
    186c:	db1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1870:	fff50537          	lui	a0,0xfff50
    1874:	424000ef          	jal	1c98 <neorv32_uart_available>
    1878:	da0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    187c:	000025b7          	lui	a1,0x2
    1880:	2f858593          	addi	a1,a1,760 # 22f8 <__fini_array_end+0xe0>
    1884:	fff50537          	lui	a0,0xfff50
    1888:	4f8000ef          	jal	1d80 <neorv32_uart_puts>
}
    188c:	d91ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1890:	fff50537          	lui	a0,0xfff50
    1894:	404000ef          	jal	1c98 <neorv32_uart_available>
    1898:	d80502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    189c:	000025b7          	lui	a1,0x2
    18a0:	3d858593          	addi	a1,a1,984 # 23d8 <__fini_array_end+0x1c0>
    18a4:	fff50537          	lui	a0,0xfff50
    18a8:	4d8000ef          	jal	1d80 <neorv32_uart_puts>
}
    18ac:	d71ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b0:	fff50537          	lui	a0,0xfff50
    18b4:	3e4000ef          	jal	1c98 <neorv32_uart_available>
    18b8:	d60502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18bc:	000025b7          	lui	a1,0x2
    18c0:	3c458593          	addi	a1,a1,964 # 23c4 <__fini_array_end+0x1ac>
    18c4:	fff50537          	lui	a0,0xfff50
    18c8:	4b8000ef          	jal	1d80 <neorv32_uart_puts>
}
    18cc:	d51ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18d0:	fff50537          	lui	a0,0xfff50
    18d4:	3c4000ef          	jal	1c98 <neorv32_uart_available>
    18d8:	d40502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18dc:	000025b7          	lui	a1,0x2
    18e0:	4ec58593          	addi	a1,a1,1260 # 24ec <__fini_array_end+0x2d4>
    18e4:	fff50537          	lui	a0,0xfff50
    18e8:	498000ef          	jal	1d80 <neorv32_uart_puts>
}
    18ec:	d31ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f0:	fff50537          	lui	a0,0xfff50
    18f4:	3a4000ef          	jal	1c98 <neorv32_uart_available>
    18f8:	d20502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18fc:	000025b7          	lui	a1,0x2
    1900:	41458593          	addi	a1,a1,1044 # 2414 <__fini_array_end+0x1fc>
    1904:	fff50537          	lui	a0,0xfff50
    1908:	478000ef          	jal	1d80 <neorv32_uart_puts>
}
    190c:	d11ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1910:	fff50537          	lui	a0,0xfff50
    1914:	384000ef          	jal	1c98 <neorv32_uart_available>
    1918:	d00502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    191c:	000025b7          	lui	a1,0x2
    1920:	4dc58593          	addi	a1,a1,1244 # 24dc <__fini_array_end+0x2c4>
    1924:	fff50537          	lui	a0,0xfff50
    1928:	458000ef          	jal	1d80 <neorv32_uart_puts>
}
    192c:	cf1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1930:	fff50537          	lui	a0,0xfff50
    1934:	364000ef          	jal	1c98 <neorv32_uart_available>
    1938:	ce0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    193c:	000025b7          	lui	a1,0x2
    1940:	40458593          	addi	a1,a1,1028 # 2404 <__fini_array_end+0x1ec>
    1944:	fff50537          	lui	a0,0xfff50
    1948:	438000ef          	jal	1d80 <neorv32_uart_puts>
}
    194c:	cd1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1950:	fff50537          	lui	a0,0xfff50
    1954:	344000ef          	jal	1c98 <neorv32_uart_available>
    1958:	cc0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    195c:	000025b7          	lui	a1,0x2
    1960:	3f058593          	addi	a1,a1,1008 # 23f0 <__fini_array_end+0x1d8>
    1964:	fff50537          	lui	a0,0xfff50
    1968:	418000ef          	jal	1d80 <neorv32_uart_puts>
}
    196c:	cb1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1970:	fff50537          	lui	a0,0xfff50
    1974:	324000ef          	jal	1c98 <neorv32_uart_available>
    1978:	ca0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    197c:	000025b7          	lui	a1,0x2
    1980:	4c858593          	addi	a1,a1,1224 # 24c8 <__fini_array_end+0x2b0>
    1984:	fff50537          	lui	a0,0xfff50
    1988:	3f8000ef          	jal	1d80 <neorv32_uart_puts>
}
    198c:	c91ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1990:	fff50537          	lui	a0,0xfff50
    1994:	304000ef          	jal	1c98 <neorv32_uart_available>
    1998:	c80502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    199c:	000025b7          	lui	a1,0x2
    19a0:	4b858593          	addi	a1,a1,1208 # 24b8 <__fini_array_end+0x2a0>
    19a4:	fff50537          	lui	a0,0xfff50
    19a8:	3d8000ef          	jal	1d80 <neorv32_uart_puts>
}
    19ac:	c71ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b0:	fff50537          	lui	a0,0xfff50
    19b4:	2e4000ef          	jal	1c98 <neorv32_uart_available>
    19b8:	c60502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19bc:	000025b7          	lui	a1,0x2
    19c0:	4a858593          	addi	a1,a1,1192 # 24a8 <__fini_array_end+0x290>
    19c4:	fff50537          	lui	a0,0xfff50
    19c8:	3b8000ef          	jal	1d80 <neorv32_uart_puts>
}
    19cc:	c51ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19d0:	fff50537          	lui	a0,0xfff50
    19d4:	2c4000ef          	jal	1c98 <neorv32_uart_available>
    19d8:	c40502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19dc:	000025b7          	lui	a1,0x2
    19e0:	49858593          	addi	a1,a1,1176 # 2498 <__fini_array_end+0x280>
    19e4:	fff50537          	lui	a0,0xfff50
    19e8:	398000ef          	jal	1d80 <neorv32_uart_puts>
}
    19ec:	c31ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f0:	fff50537          	lui	a0,0xfff50
    19f4:	2a4000ef          	jal	1c98 <neorv32_uart_available>
    19f8:	c20502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19fc:	000025b7          	lui	a1,0x2
    1a00:	48858593          	addi	a1,a1,1160 # 2488 <__fini_array_end+0x270>
    1a04:	fff50537          	lui	a0,0xfff50
    1a08:	378000ef          	jal	1d80 <neorv32_uart_puts>
}
    1a0c:	c11ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	284000ef          	jal	1c98 <neorv32_uart_available>
    1a18:	c00502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a1c:	000025b7          	lui	a1,0x2
    1a20:	47858593          	addi	a1,a1,1144 # 2478 <__fini_array_end+0x260>
    1a24:	fff50537          	lui	a0,0xfff50
    1a28:	358000ef          	jal	1d80 <neorv32_uart_puts>
}
    1a2c:	bf1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a30:	fff50537          	lui	a0,0xfff50
    1a34:	264000ef          	jal	1c98 <neorv32_uart_available>
    1a38:	be0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a3c:	000025b7          	lui	a1,0x2
    1a40:	46858593          	addi	a1,a1,1128 # 2468 <__fini_array_end+0x250>
    1a44:	fff50537          	lui	a0,0xfff50
    1a48:	338000ef          	jal	1d80 <neorv32_uart_puts>
}
    1a4c:	bd1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a50:	fff50537          	lui	a0,0xfff50
    1a54:	244000ef          	jal	1c98 <neorv32_uart_available>
    1a58:	bc0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a5c:	000025b7          	lui	a1,0x2
    1a60:	45858593          	addi	a1,a1,1112 # 2458 <__fini_array_end+0x240>
    1a64:	fff50537          	lui	a0,0xfff50
    1a68:	318000ef          	jal	1d80 <neorv32_uart_puts>
}
    1a6c:	bb1ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a70:	fff50537          	lui	a0,0xfff50
    1a74:	224000ef          	jal	1c98 <neorv32_uart_available>
    1a78:	ba0502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a7c:	000025b7          	lui	a1,0x2
    1a80:	44458593          	addi	a1,a1,1092 # 2444 <__fini_array_end+0x22c>
    1a84:	fff50537          	lui	a0,0xfff50
    1a88:	2f8000ef          	jal	1d80 <neorv32_uart_puts>
}
    1a8c:	b91ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a90:	fff50537          	lui	a0,0xfff50
    1a94:	204000ef          	jal	1c98 <neorv32_uart_available>
    1a98:	b80502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a9c:	000025b7          	lui	a1,0x2
    1aa0:	43458593          	addi	a1,a1,1076 # 2434 <__fini_array_end+0x21c>
    1aa4:	fff50537          	lui	a0,0xfff50
    1aa8:	2d8000ef          	jal	1d80 <neorv32_uart_puts>
}
    1aac:	b71ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ab0:	fff50537          	lui	a0,0xfff50
    1ab4:	1e4000ef          	jal	1c98 <neorv32_uart_available>
    1ab8:	b60502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1abc:	000025b7          	lui	a1,0x2
    1ac0:	42458593          	addi	a1,a1,1060 # 2424 <__fini_array_end+0x20c>
    1ac4:	fff50537          	lui	a0,0xfff50
    1ac8:	2b8000ef          	jal	1d80 <neorv32_uart_puts>
}
    1acc:	b51ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad0:	fff50537          	lui	a0,0xfff50
    1ad4:	1c4000ef          	jal	1c98 <neorv32_uart_available>
    1ad8:	b40502e3          	beqz	a0,161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1adc:	000025b7          	lui	a1,0x2
    1ae0:	3ac58593          	addi	a1,a1,940 # 23ac <__fini_array_end+0x194>
    1ae4:	fff50537          	lui	a0,0xfff50
    1ae8:	298000ef          	jal	1d80 <neorv32_uart_puts>
}
    1aec:	b31ff06f          	j	161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1af0:	03000593          	li	a1,48
    1af4:	fff50537          	lui	a0,0xfff50
    1af8:	02812c23          	sw	s0,56(sp)
    1afc:	270000ef          	jal	1d6c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b00:	07800593          	li	a1,120
    1b04:	fff50537          	lui	a0,0xfff50
    1b08:	264000ef          	jal	1d6c <neorv32_uart_putc>
    1b0c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1b10:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b14:	008957b3          	srl	a5,s2,s0
    1b18:	00f7f793          	andi	a5,a5,15
    1b1c:	02078793          	addi	a5,a5,32
    1b20:	002787b3          	add	a5,a5,sp
    1b24:	fec7c583          	lbu	a1,-20(a5)
    1b28:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b2c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b30:	23c000ef          	jal	1d6c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b34:	ff3410e3          	bne	s0,s3,1b14 <__neorv32_rte_panic_halt+0x3bc>
    1b38:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b3c:	00100993          	li	s3,1
    1b40:	ae9ff06f          	j	1628 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b44:	000025b7          	lui	a1,0x2
    1b48:	51858593          	addi	a1,a1,1304 # 2518 <__fini_array_end+0x300>
    1b4c:	fff50537          	lui	a0,0xfff50
    1b50:	230000ef          	jal	1d80 <neorv32_uart_puts>
}
    1b54:	b25ff06f          	j	1678 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b58:	03000593          	li	a1,48
    1b5c:	fff50537          	lui	a0,0xfff50
    1b60:	02812c23          	sw	s0,56(sp)
    1b64:	03512223          	sw	s5,36(sp)
    1b68:	204000ef          	jal	1d6c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b6c:	07800593          	li	a1,120
    1b70:	fff50537          	lui	a0,0xfff50
    1b74:	1f8000ef          	jal	1d6c <neorv32_uart_putc>
    1b78:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1b7c:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b80:	008a57b3          	srl	a5,s4,s0
    1b84:	00f7f793          	andi	a5,a5,15
    1b88:	02078793          	addi	a5,a5,32
    1b8c:	002787b3          	add	a5,a5,sp
    1b90:	fec7c583          	lbu	a1,-20(a5)
    1b94:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b98:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b9c:	1d0000ef          	jal	1d6c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1ba0:	ff5410e3          	bne	s0,s5,1b80 <__neorv32_rte_panic_halt+0x428>
    1ba4:	03812403          	lw	s0,56(sp)
    1ba8:	02412a83          	lw	s5,36(sp)
    1bac:	ac1ff06f          	j	166c <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bb0:	000025b7          	lui	a1,0x2
    1bb4:	51058593          	addi	a1,a1,1296 # 2510 <__fini_array_end+0x2f8>
    1bb8:	fff50537          	lui	a0,0xfff50
    1bbc:	1c4000ef          	jal	1d80 <neorv32_uart_puts>
}
    1bc0:	a75ff06f          	j	1634 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bc4:	000025b7          	lui	a1,0x2
    1bc8:	53858593          	addi	a1,a1,1336 # 2538 <__fini_array_end+0x320>
    1bcc:	fff50537          	lui	a0,0xfff50
    1bd0:	1b0000ef          	jal	1d80 <neorv32_uart_puts>
}
    1bd4:	b85ff06f          	j	1758 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bd8:	000025b7          	lui	a1,0x2
    1bdc:	52058593          	addi	a1,a1,1312 # 2520 <__fini_array_end+0x308>
    1be0:	fff50537          	lui	a0,0xfff50
    1be4:	19c000ef          	jal	1d80 <neorv32_uart_puts>
}
    1be8:	b55ff06f          	j	173c <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bec:	000025b7          	lui	a1,0x2
    1bf0:	4fc58593          	addi	a1,a1,1276 # 24fc <__fini_array_end+0x2e4>
    1bf4:	fff50537          	lui	a0,0xfff50
    1bf8:	188000ef          	jal	1d80 <neorv32_uart_puts>
}
    1bfc:	9a5ff06f          	j	15a0 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c00:	000025b7          	lui	a1,0x2
    1c04:	2c458593          	addi	a1,a1,708 # 22c4 <__fini_array_end+0xac>
    1c08:	fff50537          	lui	a0,0xfff50
    1c0c:	174000ef          	jal	1d80 <neorv32_uart_puts>
}
    1c10:	a0dff06f          	j	161c <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c14:	000025b7          	lui	a1,0x2
    1c18:	2a858593          	addi	a1,a1,680 # 22a8 <__fini_array_end+0x90>
    1c1c:	fff50537          	lui	a0,0xfff50
    1c20:	160000ef          	jal	1d80 <neorv32_uart_puts>
    1c24:	b7dff06f          	j	17a0 <__neorv32_rte_panic_halt+0x48>

00001c28 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c28:	000027b7          	lui	a5,0x2
    1c2c:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0xa8>
    1c30:	30079073          	csrw	mstatus,a5
    1c34:	00000793          	li	a5,0
    1c38:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1c3c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1c40:	04079063          	bnez	a5,1c80 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c44:	000015b7          	lui	a1,0x1
    1c48:	80004637          	lui	a2,0x80004
    1c4c:	47058593          	addi	a1,a1,1136 # 1470 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1c50:	00000713          	li	a4,0
    1c54:	50c60613          	addi	a2,a2,1292 # 8000450c <__neorv32_rte_vector_lut>
    1c58:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c5c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c60:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c64:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c68:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c6c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c70:	00f607b3          	add	a5,a2,a5
    1c74:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1c78:	00170713          	addi	a4,a4,1
    1c7c:	fea710e3          	bne	a4,a0,1c5c <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1c80:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1c84:	000017b7          	lui	a5,0x1
    1c88:	32478793          	addi	a5,a5,804 # 1324 <__neorv32_rte_core>
    1c8c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c90:	30579073          	csrw	mtvec,a5
}
    1c94:	00008067          	ret

00001c98 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1c98:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1c9c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1ca0:	02e50463          	beq	a0,a4,1cc8 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1ca4:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1ca8:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1cac:	00e78463          	beq	a5,a4,1cb4 <neorv32_uart_available+0x1c>
  }
}
    1cb0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1cb4:	fffe07b7          	lui	a5,0xfffe0
    1cb8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1cbc:	020007b7          	lui	a5,0x2000
    1cc0:	00f57533          	and	a0,a0,a5
}
    1cc4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1cc8:	fffe07b7          	lui	a5,0xfffe0
    1ccc:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1cd0:	000207b7          	lui	a5,0x20
    1cd4:	00f57533          	and	a0,a0,a5
    1cd8:	00008067          	ret

00001cdc <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1cdc:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1ce0:	fffe07b7          	lui	a5,0xfffe0
    1ce4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1ce8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1cec:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1cf0:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1cf4:	00000693          	li	a3,0
    1cf8:	02f77c63          	bgeu	a4,a5,1d30 <neorv32_uart_setup+0x54>
    1cfc:	3ff00593          	li	a1,1023
    1d00:	0100006f          	j	1d10 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1d04:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1d08:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1d0c:	00f5fe63          	bgeu	a1,a5,1d28 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1d10:	ffe68713          	addi	a4,a3,-2
    1d14:	ffd77713          	andi	a4,a4,-3
    1d18:	fe0716e3          	bnez	a4,1d04 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1d1c:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1d20:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1d24:	fef5e6e3          	bltu	a1,a5,1d10 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1d28:	00369693          	slli	a3,a3,0x3
    1d2c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d30:	fff78793          	addi	a5,a5,-1
    1d34:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d38:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d3c:	00679793          	slli	a5,a5,0x6
    1d40:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd828>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d44:	00e67733          	and	a4,a2,a4
    1d48:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d4c:	00b7f7b3          	and	a5,a5,a1
    1d50:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d54:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1d58:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d5c:	00d50463          	beq	a0,a3,1d64 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d60:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1d64:	00e52023          	sw	a4,0(a0)
}
    1d68:	00008067          	ret

00001d6c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d6c:	00052783          	lw	a5,0(a0)
    1d70:	00c79713          	slli	a4,a5,0xc
    1d74:	fe075ce3          	bgez	a4,1d6c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d78:	00b52223          	sw	a1,4(a0)
}
    1d7c:	00008067          	ret

00001d80 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1d80:	0005c683          	lbu	a3,0(a1)
    1d84:	00158613          	addi	a2,a1,1
    1d88:	02068663          	beqz	a3,1db4 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1d8c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d90:	00d00813          	li	a6,13
    if (c == '\n') {
    1d94:	02b68263          	beq	a3,a1,1db8 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d98:	00052783          	lw	a5,0(a0)
    1d9c:	00c79713          	slli	a4,a5,0xc
    1da0:	fe075ce3          	bgez	a4,1d98 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1da4:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1da8:	00064683          	lbu	a3,0(a2)
    1dac:	00160613          	addi	a2,a2,1
    1db0:	fe0692e3          	bnez	a3,1d94 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1db4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1db8:	00052783          	lw	a5,0(a0)
    1dbc:	00c79713          	slli	a4,a5,0xc
    1dc0:	fe075ce3          	bgez	a4,1db8 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dc4:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dc8:	fd1ff06f          	j	1d98 <neorv32_uart_puts+0x18>

00001dcc <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1dcc:	fa010113          	addi	sp,sp,-96
    1dd0:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1dd4:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1dd8:	00012623          	sw	zero,12(sp)
    1ddc:	00012823          	sw	zero,16(sp)
    1de0:	00012a23          	sw	zero,20(sp)
    1de4:	00012c23          	sw	zero,24(sp)
    1de8:	00012e23          	sw	zero,28(sp)
    1dec:	02012023          	sw	zero,32(sp)
    1df0:	02012223          	sw	zero,36(sp)
    1df4:	02012423          	sw	zero,40(sp)
    1df8:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1dfc:	0c070663          	beqz	a4,1ec8 <neorv32_uart_vprintf+0xfc>
    1e00:	05212823          	sw	s2,80(sp)
    1e04:	05312623          	sw	s3,76(sp)
    1e08:	00002937          	lui	s2,0x2
    1e0c:	000029b7          	lui	s3,0x2
    1e10:	04812c23          	sw	s0,88(sp)
    1e14:	04912a23          	sw	s1,84(sp)
    1e18:	05412423          	sw	s4,72(sp)
    1e1c:	05512223          	sw	s5,68(sp)
    1e20:	00060813          	mv	a6,a2
    1e24:	05612023          	sw	s6,64(sp)
    1e28:	03712e23          	sw	s7,60(sp)
    1e2c:	00050413          	mv	s0,a0
    1e30:	00158613          	addi	a2,a1,1
    1e34:	02500493          	li	s1,37
    1e38:	00a00a93          	li	s5,10
    1e3c:	69590913          	addi	s2,s2,1685 # 2695 <_ctype_+0x1>
    1e40:	00100a13          	li	s4,1
    1e44:	63c98993          	addi	s3,s3,1596 # 263c <__fini_array_end+0x424>
    if (c == '%') {
    1e48:	2a971c63          	bne	a4,s1,2100 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1e4c:	0015c783          	lbu	a5,1(a1)
    1e50:	00258b13          	addi	s6,a1,2
    1e54:	01278733          	add	a4,a5,s2
    1e58:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1e5c:	00377713          	andi	a4,a4,3
    1e60:	09470c63          	beq	a4,s4,1ef8 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1e64:	02978063          	beq	a5,s1,1e84 <neorv32_uart_vprintf+0xb8>
    1e68:	f9d78713          	addi	a4,a5,-99
    1e6c:	01500693          	li	a3,21
    1e70:	06e6e263          	bltu	a3,a4,1ed4 <neorv32_uart_vprintf+0x108>
    1e74:	00271713          	slli	a4,a4,0x2
    1e78:	01370733          	add	a4,a4,s3
    1e7c:	00072703          	lw	a4,0(a4)
    1e80:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e84:	00042783          	lw	a5,0(s0)
    1e88:	00c79713          	slli	a4,a5,0xc
    1e8c:	fe075ce3          	bgez	a4,1e84 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e90:	02500793          	li	a5,37
    1e94:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e98:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1e9c:	0005c703          	lbu	a4,0(a1)
    1ea0:	00158613          	addi	a2,a1,1
    1ea4:	fa0712e3          	bnez	a4,1e48 <neorv32_uart_vprintf+0x7c>
    1ea8:	05812403          	lw	s0,88(sp)
    1eac:	05412483          	lw	s1,84(sp)
    1eb0:	05012903          	lw	s2,80(sp)
    1eb4:	04c12983          	lw	s3,76(sp)
    1eb8:	04812a03          	lw	s4,72(sp)
    1ebc:	04412a83          	lw	s5,68(sp)
    1ec0:	04012b03          	lw	s6,64(sp)
    1ec4:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1ec8:	05c12083          	lw	ra,92(sp)
    1ecc:	06010113          	addi	sp,sp,96
    1ed0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ed4:	00042703          	lw	a4,0(s0)
    1ed8:	00c71693          	slli	a3,a4,0xc
    1edc:	fe06dce3          	bgez	a3,1ed4 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ee0:	02500713          	li	a4,37
    1ee4:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ee8:	00042703          	lw	a4,0(s0)
    1eec:	00c71693          	slli	a3,a4,0xc
    1ef0:	fe06dce3          	bgez	a3,1ee8 <neorv32_uart_vprintf+0x11c>
    1ef4:	fa1ff06f          	j	1e94 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1ef8:	02078793          	addi	a5,a5,32
    1efc:	0ff7f793          	zext.b	a5,a5
    1f00:	f65ff06f          	j	1e64 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f04:	00082583          	lw	a1,0(a6)
    1f08:	01000613          	li	a2,16
    1f0c:	00c10513          	addi	a0,sp,12
    1f10:	00480b93          	addi	s7,a6,4
    1f14:	b60ff0ef          	jal	1274 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1f18:	00c10513          	addi	a0,sp,12
    1f1c:	270000ef          	jal	218c <strlen>
          while (i--) { // add leading zeros
    1f20:	00700693          	li	a3,7
    1f24:	00800793          	li	a5,8
    1f28:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f2c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1f30:	fff00613          	li	a2,-1
    1f34:	00f50e63          	beq	a0,a5,1f50 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f38:	00042783          	lw	a5,0(s0)
    1f3c:	00c79713          	slli	a4,a5,0xc
    1f40:	fe075ce3          	bgez	a4,1f38 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f44:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1f48:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1f4c:	fec696e3          	bne	a3,a2,1f38 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1f50:	00c14683          	lbu	a3,12(sp)
    1f54:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1f58:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f5c:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1f60:	02068263          	beqz	a3,1f84 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1f64:	02b68663          	beq	a3,a1,1f90 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f68:	00042783          	lw	a5,0(s0)
    1f6c:	00c79713          	slli	a4,a5,0xc
    1f70:	fe075ce3          	bgez	a4,1f68 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1f74:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f78:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f7c:	fff64683          	lbu	a3,-1(a2)
    1f80:	fe0692e3          	bnez	a3,1f64 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f84:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1f88:	000b0593          	mv	a1,s6
    1f8c:	f11ff06f          	j	1e9c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f90:	00042783          	lw	a5,0(s0)
    1f94:	00c79713          	slli	a4,a5,0xc
    1f98:	fe075ce3          	bgez	a4,1f90 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f9c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fa0:	fc9ff06f          	j	1f68 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1fa4:	00082583          	lw	a1,0(a6)
    1fa8:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    1fac:	1805c463          	bltz	a1,2134 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1fb0:	00a00613          	li	a2,10
    1fb4:	00c10513          	addi	a0,sp,12
    1fb8:	abcff0ef          	jal	1274 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1fbc:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1fc0:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1fc4:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1fc8:	ec068ae3          	beqz	a3,1e9c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1fcc:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1fd0:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fd4:	00d00513          	li	a0,13
    if (c == '\n') {
    1fd8:	02b68263          	beq	a3,a1,1ffc <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fdc:	00042783          	lw	a5,0(s0)
    1fe0:	00c79713          	slli	a4,a5,0xc
    1fe4:	fe075ce3          	bgez	a4,1fdc <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1fe8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fec:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ff0:	fff64683          	lbu	a3,-1(a2)
    1ff4:	f80688e3          	beqz	a3,1f84 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1ff8:	feb692e3          	bne	a3,a1,1fdc <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ffc:	00042783          	lw	a5,0(s0)
    2000:	00c79713          	slli	a4,a5,0xc
    2004:	fe075ce3          	bgez	a4,1ffc <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2008:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    200c:	fd1ff06f          	j	1fdc <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2010:	00082683          	lw	a3,0(a6)
    2014:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2018:	00042783          	lw	a5,0(s0)
    201c:	00c79713          	slli	a4,a5,0xc
    2020:	fe075ce3          	bgez	a4,2018 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2024:	0ff6f793          	zext.b	a5,a3
    2028:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    202c:	000b0593          	mv	a1,s6
}
    2030:	e6dff06f          	j	1e9c <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2034:	00082583          	lw	a1,0(a6)
    2038:	00a00613          	li	a2,10
    203c:	00c10513          	addi	a0,sp,12
    2040:	00480b93          	addi	s7,a6,4
    2044:	a30ff0ef          	jal	1274 <neorv32_aux_itoa>
  while ((c = *s++)) {
    2048:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    204c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2050:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2054:	e40684e3          	beqz	a3,1e9c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2058:	00a00593          	li	a1,10
  while ((c = *s++)) {
    205c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2060:	00d00513          	li	a0,13
    if (c == '\n') {
    2064:	02b68263          	beq	a3,a1,2088 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2068:	00042783          	lw	a5,0(s0)
    206c:	00c79713          	slli	a4,a5,0xc
    2070:	fe075ce3          	bgez	a4,2068 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    2074:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2078:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    207c:	fff64683          	lbu	a3,-1(a2)
    2080:	f00682e3          	beqz	a3,1f84 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2084:	feb692e3          	bne	a3,a1,2068 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2088:	00042783          	lw	a5,0(s0)
    208c:	00c79713          	slli	a4,a5,0xc
    2090:	fe075ce3          	bgez	a4,2088 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2094:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2098:	fd1ff06f          	j	2068 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    209c:	00082503          	lw	a0,0(a6)
    20a0:	00480893          	addi	a7,a6,4
    20a4:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    20a8:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    20ac:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    20b0:	00150513          	addi	a0,a0,1
    20b4:	de0684e3          	beqz	a3,1e9c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    20b8:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20bc:	00d00593          	li	a1,13
    if (c == '\n') {
    20c0:	02c68663          	beq	a3,a2,20ec <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c4:	00042783          	lw	a5,0(s0)
    20c8:	00c79713          	slli	a4,a5,0xc
    20cc:	fe075ce3          	bgez	a4,20c4 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20d0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20d4:	00054683          	lbu	a3,0(a0)
    20d8:	00150513          	addi	a0,a0,1
    20dc:	fe0692e3          	bnez	a3,20c0 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    20e0:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    20e4:	000b0593          	mv	a1,s6
    20e8:	db5ff06f          	j	1e9c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20ec:	00042783          	lw	a5,0(s0)
    20f0:	00c79713          	slli	a4,a5,0xc
    20f4:	fe075ce3          	bgez	a4,20ec <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20f8:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20fc:	fc9ff06f          	j	20c4 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    2100:	01570e63          	beq	a4,s5,211c <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2104:	00042783          	lw	a5,0(s0)
    2108:	00c79693          	slli	a3,a5,0xc
    210c:	fe06dce3          	bgez	a3,2104 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2110:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2114:	00060593          	mv	a1,a2
}
    2118:	d85ff06f          	j	1e9c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    211c:	00042783          	lw	a5,0(s0)
    2120:	00c79693          	slli	a3,a5,0xc
    2124:	fe06dce3          	bgez	a3,211c <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2128:	00d00793          	li	a5,13
    212c:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2130:	fd5ff06f          	j	2104 <neorv32_uart_vprintf+0x338>
            n = -n;
    2134:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2138:	00042783          	lw	a5,0(s0)
    213c:	00c79713          	slli	a4,a5,0xc
    2140:	fe075ce3          	bgez	a4,2138 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2144:	02d00793          	li	a5,45
    2148:	00f42223          	sw	a5,4(s0)
}
    214c:	e65ff06f          	j	1fb0 <neorv32_uart_vprintf+0x1e4>

00002150 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2150:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2154:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2158:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    215c:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2160:	00112e23          	sw	ra,28(sp)
    2164:	02d12623          	sw	a3,44(sp)
    2168:	02e12823          	sw	a4,48(sp)
    216c:	02f12a23          	sw	a5,52(sp)
    2170:	03012c23          	sw	a6,56(sp)
    2174:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2178:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    217c:	c51ff0ef          	jal	1dcc <neorv32_uart_vprintf>
  va_end(args);
}
    2180:	01c12083          	lw	ra,28(sp)
    2184:	04010113          	addi	sp,sp,64
    2188:	00008067          	ret

0000218c <strlen>:
    218c:	00357793          	andi	a5,a0,3
    2190:	00050713          	mv	a4,a0
    2194:	04079c63          	bnez	a5,21ec <strlen+0x60>
    2198:	7f7f86b7          	lui	a3,0x7f7f8
    219c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    21a0:	fff00593          	li	a1,-1
    21a4:	00072603          	lw	a2,0(a4)
    21a8:	00470713          	addi	a4,a4,4
    21ac:	00d677b3          	and	a5,a2,a3
    21b0:	00d787b3          	add	a5,a5,a3
    21b4:	00c7e7b3          	or	a5,a5,a2
    21b8:	00d7e7b3          	or	a5,a5,a3
    21bc:	feb784e3          	beq	a5,a1,21a4 <strlen+0x18>
    21c0:	ffc74683          	lbu	a3,-4(a4)
    21c4:	40a707b3          	sub	a5,a4,a0
    21c8:	04068463          	beqz	a3,2210 <strlen+0x84>
    21cc:	ffd74683          	lbu	a3,-3(a4)
    21d0:	02068c63          	beqz	a3,2208 <strlen+0x7c>
    21d4:	ffe74503          	lbu	a0,-2(a4)
    21d8:	00a03533          	snez	a0,a0
    21dc:	00f50533          	add	a0,a0,a5
    21e0:	ffe50513          	addi	a0,a0,-2
    21e4:	00008067          	ret
    21e8:	fa0688e3          	beqz	a3,2198 <strlen+0xc>
    21ec:	00074783          	lbu	a5,0(a4)
    21f0:	00170713          	addi	a4,a4,1
    21f4:	00377693          	andi	a3,a4,3
    21f8:	fe0798e3          	bnez	a5,21e8 <strlen+0x5c>
    21fc:	40a70733          	sub	a4,a4,a0
    2200:	fff70513          	addi	a0,a4,-1
    2204:	00008067          	ret
    2208:	ffd78513          	addi	a0,a5,-3
    220c:	00008067          	ret
    2210:	ffc78513          	addi	a0,a5,-4
    2214:	00008067          	ret
