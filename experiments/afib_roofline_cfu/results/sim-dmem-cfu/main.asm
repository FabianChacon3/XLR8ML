
C:\Users\Fabia\AppData\Local\Temp\afib-roofline-dmem_cfu-907e9f957d\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x1ac>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	98838393          	addi	t2,t2,-1656 # 29bc <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <min_qparams.0>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <min_qparams.0>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <min_qparams.0>
      54:	80005597          	auipc	a1,0x80005
      58:	1c458593          	addi	a1,a1,452 # 80005218 <__crt0_bss_end>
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
     124:	2dc40413          	addi	s0,s0,732 # 23fc <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	2d448493          	addi	s1,s1,724 # 23fc <__fini_array_end>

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
     148:	5a460613          	addi	a2,a2,1444 # 6e8 <main>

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
     184:	27c40413          	addi	s0,s0,636 # 23fc <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	27448493          	addi	s1,s1,628 # 23fc <__fini_array_end>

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
     224:	f0878793          	addi	a5,a5,-248 # f08 <main+0x820>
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
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     248:	800016b7          	lui	a3,0x80001
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     24c:	00eaa623          	sw	a4,12(s5) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     250:	4f868693          	addi	a3,a3,1272 # 800014f8 <q_bias>
     254:	0006a783          	lw	a5,0(a3)
     258:	f0000e37          	lui	t3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     25c:	80001737          	lui	a4,0x80001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     260:	40fe2023          	sw	a5,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     264:	4ec70713          	addi	a4,a4,1260 # 800014ec <q_mult>
     268:	00072783          	lw	a5,0(a4)
     26c:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     270:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     274:	44f32023          	sw	a5,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     278:	800017b7          	lui	a5,0x80001
     27c:	4e078793          	addi	a5,a5,1248 # 800014e0 <q_shift>
     280:	0007ae83          	lw	t4,0(a5)
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     284:	00010f37          	lui	t5,0x10
     288:	f00f0f13          	addi	t5,t5,-256 # ff00 <__crt0_copy_data_src_begin+0xd544>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     28c:	41d00eb3          	neg	t4,t4
     290:	49d8a023          	sw	t4,1152(a7) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     294:	0046ae83          	lw	t4,4(a3)
     298:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     29c:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     2a0:	41d8a223          	sw	t4,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     2a4:	00472703          	lw	a4,4(a4)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2a8:	fff98a13          	addi	s4,s3,-1
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     2ac:	00050b93          	mv	s7,a0
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     2b0:	44e6a223          	sw	a4,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2b4:	0047ae83          	lw	t4,4(a5)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2b8:	00881793          	slli	a5,a6,0x8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2bc:	f0000737          	lui	a4,0xf0000
     2c0:	41d00eb3          	neg	t4,t4
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2c4:	01e7f7b3          	and	a5,a5,t5
     2c8:	007f0837          	lui	a6,0x7f0
     2cc:	0107e7b3          	or	a5,a5,a6
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2d0:	49d72223          	sw	t4,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
     2d4:	00549813          	slli	a6,s1,0x5
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     2d8:	00060b13          	mv	s6,a2
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2dc:	008a0a33          	add	s4,s4,s0
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2e0:	4cfaa023          	sw	a5,1216(s5)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     2e4:	00285613          	srli	a2,a6,0x2
     2e8:	f0001537          	lui	a0,0xf0001
     2ec:	ed5ff0ef          	jal	1c0 <copy_words_min>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     2f0:	033a5933          	divu	s2,s4,s3
    __asm__ volatile ("fence" ::: "memory");
     2f4:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     2f8:	017aa823          	sw	s7,16(s5)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     2fc:	00599313          	slli	t1,s3,0x5
     300:	41330833          	sub	a6,t1,s3
     304:	016aaa23          	sw	s6,20(s5)

    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     308:	00980813          	addi	a6,a6,9 # 7f0009 <__neorv32_ram_size+0x7e0009>
     30c:	00000893          	li	a7,0
     310:	00000513          	li	a0,0
     314:	02000e13          	li	t3,32
     318:	f00005b7          	lui	a1,0xf0000
     31c:	093a6663          	bltu	s4,s3,3a8 <conv1d_hw_min.constprop.0+0x1c4>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
     320:	00040793          	mv	a5,s0
     324:	00887463          	bgeu	a6,s0,32c <conv1d_hw_min.constprop.0+0x148>
     328:	00080793          	mv	a5,a6
        uint32_t input_words = 0;
        if (pushed_steps < need_end) {
     32c:	00000693          	li	a3,0
     330:	02f8f463          	bgeu	a7,a5,358 <conv1d_hw_min.constprop.0+0x174>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     334:	02f487b3          	mul	a5,s1,a5
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     338:	03148733          	mul	a4,s1,a7
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     33c:	00378793          	addi	a5,a5,3
            input_words = need_words - start_word;
            pushed_steps = (need_words << 2) / c_in;
     340:	ffc7f693          	andi	a3,a5,-4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     344:	0027d793          	srli	a5,a5,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     348:	00275713          	srli	a4,a4,0x2
            input_words = need_words - start_word;
     34c:	40e787b3          	sub	a5,a5,a4
            pushed_steps = (need_words << 2) / c_in;
     350:	0296d8b3          	divu	a7,a3,s1
        }
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     354:	01479693          	slli	a3,a5,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     358:	40a907b3          	sub	a5,s2,a0
     35c:	00fe7463          	bgeu	t3,a5,364 <conv1d_hw_min.constprop.0+0x180>
     360:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     364:	00851613          	slli	a2,a0,0x8
     368:	00d66633          	or	a2,a2,a3
     36c:	01a79793          	slli	a5,a5,0x1a
     370:	00c7e7b3          	or	a5,a5,a2
     374:	0077e793          	ori	a5,a5,7
     378:	00001637          	lui	a2,0x1
     37c:	00f5a023          	sw	a5,0(a1) # f0000000 <__crt0_stack_top+0x6fff0000>
     380:	80060613          	addi	a2,a2,-2048 # 800 <main+0x118>
     384:	0080006f          	j	38c <conv1d_hw_min.constprop.0+0x1a8>
        uint32_t polls = 0, status = 0;
        do {
            status = regs[REG_STATUS];
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     388:	04060a63          	beqz	a2,3dc <conv1d_hw_min.constprop.0+0x1f8>
            status = regs[REG_STATUS];
     38c:	0045a783          	lw	a5,4(a1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     390:	fff60613          	addi	a2,a2,-1
     394:	0017f793          	andi	a5,a5,1
     398:	fe0788e3          	beqz	a5,388 <conv1d_hw_min.constprop.0+0x1a4>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     39c:	02050513          	addi	a0,a0,32 # f0001020 <__crt0_stack_top+0x6fff1020>
     3a0:	00680833          	add	a6,a6,t1
     3a4:	f7256ee3          	bltu	a0,s2,320 <conv1d_hw_min.constprop.0+0x13c>
        if ((status & 1U) == 0U) return 1;
    }
    __asm__ volatile ("fence" ::: "memory");
     3a8:	0ff0000f          	fence
    return 0;
     3ac:	00000513          	li	a0,0
}
     3b0:	02c12083          	lw	ra,44(sp)
     3b4:	02812403          	lw	s0,40(sp)
     3b8:	02412483          	lw	s1,36(sp)
     3bc:	02012903          	lw	s2,32(sp)
     3c0:	01c12983          	lw	s3,28(sp)
     3c4:	01812a03          	lw	s4,24(sp)
     3c8:	01412a83          	lw	s5,20(sp)
     3cc:	01012b03          	lw	s6,16(sp)
     3d0:	00c12b83          	lw	s7,12(sp)
     3d4:	03010113          	addi	sp,sp,48
     3d8:	00008067          	ret
        if ((status & 1U) == 0U) return 1;
     3dc:	00100513          	li	a0,1
     3e0:	fd1ff06f          	j	3b0 <conv1d_hw_min.constprop.0+0x1cc>

000003e4 <dense_3_cfu.constprop.0>:
static __attribute__((noinline)) void dense_3_cfu(
     3e4:	fe010113          	addi	sp,sp,-32
     3e8:	80001337          	lui	t1,0x80001
     3ec:	80001f37          	lui	t5,0x80001
     3f0:	80001eb7          	lui	t4,0x80001
     3f4:	80001e37          	lui	t3,0x80001
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     3f8:	00010fb7          	lui	t6,0x10
static __attribute__((noinline)) void dense_3_cfu(
     3fc:	00812e23          	sw	s0,28(sp)
     400:	00912c23          	sw	s1,24(sp)
     404:	01212a23          	sw	s2,20(sp)
     408:	01312823          	sw	s3,16(sp)
     40c:	01412623          	sw	s4,12(sp)
     410:	01512423          	sw	s5,8(sp)
     414:	8d430313          	addi	t1,t1,-1836 # 800008d4 <dense_w_packed>
     418:	4f8f0f13          	addi	t5,t5,1272 # 800014f8 <q_bias>
     41c:	4ece8e93          	addi	t4,t4,1260 # 800014ec <q_mult>
     420:	4e0e0e13          	addi	t3,t3,1248 # 800014e0 <q_shift>
     424:	00358493          	addi	s1,a1,3
     428:	40050893          	addi	a7,a0,1024
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     42c:	ffff8f93          	addi	t6,t6,-1 # ffff <__crt0_copy_data_src_begin+0xd643>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     430:	40000437          	lui	s0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     434:	00100393          	li	t2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     438:	f8000293          	li	t0,-128
     43c:	07f00913          	li	s2,127
        for (; wi + 3U < full_words; wi += 4U) {
     440:	00050713          	mv	a4,a0
        const uint32_t *wc = w_packed[c];
     444:	00030613          	mv	a2,t1
        int32_t sum = 0;
     448:	00000693          	li	a3,0
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     44c:	00072783          	lw	a5,0(a4)
     450:	00062803          	lw	a6,0(a2)
     454:	0107878b          	.insn	4, 0x0107878b
            sum += dot4(in_words[wi],      wc[wi]);
     458:	00d787b3          	add	a5,a5,a3
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     45c:	00472803          	lw	a6,4(a4)
     460:	00462683          	lw	a3,4(a2)
     464:	00d8068b          	.insn	4, 0x00d8068b
            sum += dot4(in_words[wi + 1U], wc[wi + 1U]);
     468:	00d787b3          	add	a5,a5,a3
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     46c:	00872803          	lw	a6,8(a4)
     470:	00862683          	lw	a3,8(a2)
     474:	00d8080b          	.insn	4, 0x00d8080b
            sum += dot4(in_words[wi + 2U], wc[wi + 2U]);
     478:	010787b3          	add	a5,a5,a6
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     47c:	00c72683          	lw	a3,12(a4)
     480:	00c62803          	lw	a6,12(a2)
     484:	0106868b          	.insn	4, 0x0106868b
        for (; wi + 3U < full_words; wi += 4U) {
     488:	01070713          	addi	a4,a4,16
            sum += dot4(in_words[wi + 3U], wc[wi + 3U]);
     48c:	00d786b3          	add	a3,a5,a3
        for (; wi + 3U < full_words; wi += 4U) {
     490:	01060613          	addi	a2,a2,16
     494:	fae89ce3          	bne	a7,a4,44c <dense_3_cfu.constprop.0+0x68>
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     498:	40052783          	lw	a5,1024(a0)
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     49c:	40032703          	lw	a4,1024(t1)
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     4a0:	01f7f7b3          	and	a5,a5,t6
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     4a4:	00e7878b          	.insn	4, 0x00e7878b
    const int32_t corrected = raw + q_bias[ch];
     4a8:	000f2703          	lw	a4,0(t5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     4ac:	000eaa83          	lw	s5,0(t4)
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     4b0:	00f686b3          	add	a3,a3,a5
    const int32_t corrected = raw + q_bias[ch];
     4b4:	00e686b3          	add	a3,a3,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     4b8:	03568733          	mul	a4,a3,s5
    const uint32_t shift = q_shift[ch];
     4bc:	000e2a03          	lw	s4,0(t3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     4c0:	f8000813          	li	a6,-128
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     4c4:	014399b3          	sll	s3,t2,s4
     4c8:	fff98993          	addi	s3,s3,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     4cc:	0019d613          	srli	a2,s3,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     4d0:	035696b3          	mulh	a3,a3,s5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     4d4:	008707b3          	add	a5,a4,s0
     4d8:	00e7b733          	sltu	a4,a5,a4
     4dc:	01f7d793          	srli	a5,a5,0x1f
     4e0:	00d70733          	add	a4,a4,a3
     4e4:	00171713          	slli	a4,a4,0x1
     4e8:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     4ec:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     4f0:	00f9f9b3          	and	s3,s3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     4f4:	00e60733          	add	a4,a2,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     4f8:	01373733          	sltu	a4,a4,s3
     4fc:	4147d7b3          	sra	a5,a5,s4
     500:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     504:	0057ca63          	blt	a5,t0,518 <dense_3_cfu.constprop.0+0x134>
     508:	07f00813          	li	a6,127
     50c:	00f94663          	blt	s2,a5,518 <dense_3_cfu.constprop.0+0x134>
     510:	01879813          	slli	a6,a5,0x18
     514:	41885813          	srai	a6,a6,0x18
        out[c] = requant_sample(sum, c, -128);
     518:	01058023          	sb	a6,0(a1)
    for (uint32_t c = 0; c < 3U; ++c) {
     51c:	00158593          	addi	a1,a1,1
     520:	40430313          	addi	t1,t1,1028
     524:	004f0f13          	addi	t5,t5,4
     528:	004e8e93          	addi	t4,t4,4
     52c:	004e0e13          	addi	t3,t3,4
     530:	f0b498e3          	bne	s1,a1,440 <dense_3_cfu.constprop.0+0x5c>
}
     534:	01c12403          	lw	s0,28(sp)
     538:	01812483          	lw	s1,24(sp)
     53c:	01412903          	lw	s2,20(sp)
     540:	01012983          	lw	s3,16(sp)
     544:	00c12a03          	lw	s4,12(sp)
     548:	00812a83          	lw	s5,8(sp)
     54c:	02010113          	addi	sp,sp,32
     550:	00008067          	ret

00000554 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     554:	00052603          	lw	a2,0(a0)
     558:	00196737          	lui	a4,0x196
     55c:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18660d>
     560:	02e60633          	mul	a2,a2,a4
     564:	3c6ef7b7          	lui	a5,0x3c6ef
     568:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     56c:	80001337          	lui	t1,0x80001
     570:	4f830313          	addi	t1,t1,1272 # 800014f8 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     574:	40000e37          	lui	t3,0x40000
     578:	fffe0693          	addi	a3,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     57c:	800018b7          	lui	a7,0x80001
     580:	4ec88893          	addi	a7,a7,1260 # 800014ec <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     584:	80001837          	lui	a6,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     588:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     58c:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     590:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     594:	80058613          	addi	a2,a1,-2048
     598:	00c32023          	sw	a2,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     59c:	00052603          	lw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5a0:	4e080813          	addi	a6,a6,1248 # 800014e0 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5a4:	02e60633          	mul	a2,a2,a4
     5a8:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     5ac:	00d675b3          	and	a1,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5b0:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     5b4:	01c5e633          	or	a2,a1,t3
     5b8:	00c8a023          	sw	a2,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5bc:	00052603          	lw	a2,0(a0)
     5c0:	02e60633          	mul	a2,a2,a4
     5c4:	00f60633          	add	a2,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5c8:	01865593          	srli	a1,a2,0x18
     5cc:	0075f593          	andi	a1,a1,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5d0:	00c52023          	sw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     5d4:	00558613          	addi	a2,a1,5
     5d8:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5dc:	00052603          	lw	a2,0(a0)
     5e0:	02e60633          	mul	a2,a2,a4
     5e4:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     5e8:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5ec:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     5f0:	80058613          	addi	a2,a1,-2048
     5f4:	00c32223          	sw	a2,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5f8:	00052603          	lw	a2,0(a0)
     5fc:	02e60633          	mul	a2,a2,a4
     600:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     604:	00d676b3          	and	a3,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     608:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     60c:	01c6e6b3          	or	a3,a3,t3
     610:	00d8a223          	sw	a3,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     614:	00052683          	lw	a3,0(a0)
     618:	02e68733          	mul	a4,a3,a4
     61c:	00f707b3          	add	a5,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     620:	0187d713          	srli	a4,a5,0x18
     624:	00777713          	andi	a4,a4,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     628:	00f52023          	sw	a5,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     62c:	00570793          	addi	a5,a4,5
     630:	00f82223          	sw	a5,4(a6)
}
     634:	00008067          	ret

00000638 <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     638:	800016b7          	lui	a3,0x80001
     63c:	4f868693          	addi	a3,a3,1272 # 800014f8 <q_bias>
     640:	0006a783          	lw	a5,0(a3)
     644:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     648:	80001737          	lui	a4,0x80001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     64c:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     650:	4ec70713          	addi	a4,a4,1260 # 800014ec <q_mult>
     654:	00072783          	lw	a5,0(a4)
     658:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     65c:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     660:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     664:	800017b7          	lui	a5,0x80001
     668:	4e078793          	addi	a5,a5,1248 # 800014e0 <q_shift>
     66c:	0007ae03          	lw	t3,0(a5)
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     670:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     674:	41c00e33          	neg	t3,t3
     678:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     67c:	0046ae03          	lw	t3,4(a3)
     680:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     684:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     688:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     68c:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     690:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     694:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     698:	0047a783          	lw	a5,4(a5)
     69c:	40f00e33          	neg	t3,a5
     6a0:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     6a4:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     6a8:	007f0737          	lui	a4,0x7f0
     6ac:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     6b0:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     6b4:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     6b8:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     6bc:	00001737          	lui	a4,0x1
     6c0:	12c7a623          	sw	a2,300(a5)
     6c4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x118>
     6c8:	0080006f          	j	6d0 <preact_relu_dmem_min.constprop.0.isra.0+0x98>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     6cc:	00070a63          	beqz	a4,6e0 <preact_relu_dmem_min.constprop.0.isra.0+0xa8>
        status = regs[REG_VDMEM_CTRL];
     6d0:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     6d4:	fff70713          	addi	a4,a4,-1
     6d8:	0017f793          	andi	a5,a5,1
     6dc:	fe0788e3          	beqz	a5,6cc <preact_relu_dmem_min.constprop.0.isra.0+0x94>
    __asm__ volatile ("fence" ::: "memory");
     6e0:	0ff0000f          	fence
}
     6e4:	00008067          	ret

000006e8 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     6e8:	f9010113          	addi	sp,sp,-112
     6ec:	06112623          	sw	ra,108(sp)
     6f0:	06812423          	sw	s0,104(sp)
     6f4:	06912223          	sw	s1,100(sp)
     6f8:	07212023          	sw	s2,96(sp)
     6fc:	05312e23          	sw	s3,92(sp)
     700:	05412c23          	sw	s4,88(sp)
     704:	05512a23          	sw	s5,84(sp)
     708:	05612823          	sw	s6,80(sp)
     70c:	05712623          	sw	s7,76(sp)
     710:	05812423          	sw	s8,72(sp)
     714:	05912223          	sw	s9,68(sp)
     718:	05a12023          	sw	s10,64(sp)
     71c:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     720:	6ec010ef          	jal	1e0c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     724:	000055b7          	lui	a1,0x5
     728:	00000613          	li	a2,0
     72c:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2144>
     730:	fff50537          	lui	a0,0xfff50
     734:	78c010ef          	jal	1ec0 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     738:	00100793          	li	a5,1
     73c:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     740:	80004737          	lui	a4,0x80004
     744:	00001637          	lui	a2,0x1
     748:	11470693          	addi	a3,a4,276 # 80004114 <buf0>
     74c:	80160613          	addi	a2,a2,-2047 # 801 <main+0x119>
     750:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     754:	00196537          	lui	a0,0x196
     758:	3c6ef5b7          	lui	a1,0x3c6ef
     75c:	00c68633          	add	a2,a3,a2
     760:	11470713          	addi	a4,a4,276
     764:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     768:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     76c:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     770:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     774:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     778:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     77c:	0187d693          	srli	a3,a5,0x18
     780:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     784:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     788:	fee614e3          	bne	a2,a4,770 <main+0x88>
     78c:	80000737          	lui	a4,0x80000
     790:	41470c13          	addi	s8,a4,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     794:	001965b7          	lui	a1,0x196
     798:	3c6ef637          	lui	a2,0x3c6ef
     79c:	020c0513          	addi	a0,s8,32
    for (uint32_t i = 0; i < count; ++i)
     7a0:	41470713          	addi	a4,a4,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7a4:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     7a8:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     7ac:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     7b0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7b4:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     7b8:	0187d693          	srli	a3,a5,0x18
     7bc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     7c0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     7c4:	fee514e3          	bne	a0,a4,7ac <main+0xc4>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     7c8:	02c10513          	addi	a0,sp,44
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7cc:	80001937          	lui	s2,0x80001
     7d0:	800014b7          	lui	s1,0x80001
     7d4:	80001437          	lui	s0,0x80001
     7d8:	02f12623          	sw	a5,44(sp)
     7dc:	4f890b93          	addi	s7,s2,1272 # 800014f8 <q_bias>
        fill_qparams(2U, &rng);
     7e0:	d75ff0ef          	jal	554 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7e4:	4ec48b13          	addi	s6,s1,1260 # 800014ec <q_mult>
     7e8:	4e040a93          	addi	s5,s0,1248 # 800014e0 <q_shift>
     7ec:	004bae03          	lw	t3,4(s7)
     7f0:	4ec4a303          	lw	t1,1260(s1)
     7f4:	004b2803          	lw	a6,4(s6)
     7f8:	4e042503          	lw	a0,1248(s0)
     7fc:	004aa683          	lw	a3,4(s5)
     800:	4f892e83          	lw	t4,1272(s2)
     804:	80000cb7          	lui	s9,0x80000
     808:	02c12783          	lw	a5,44(sp)
     80c:	000c8713          	mv	a4,s9
     810:	000c8993          	mv	s3,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     814:	001965b7          	lui	a1,0x196
     818:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     81c:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     820:	01c72223          	sw	t3,4(a4)
     824:	00672623          	sw	t1,12(a4)
     828:	01072823          	sw	a6,16(a4)
     82c:	00a72c23          	sw	a0,24(a4)
     830:	01dca023          	sw	t4,0(s9) # 80000000 <min_qparams.0>
     834:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     838:	080c0513          	addi	a0,s8,128
     83c:	04898e13          	addi	t3,s3,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     840:	000c8a13          	mv	s4,s9
     844:	000c8813          	mv	a6,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     848:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     84c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     850:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     854:	fc050713          	addi	a4,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     858:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     85c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     860:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     864:	0187d693          	srli	a3,a5,0x18
     868:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     86c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     870:	fee514e3          	bne	a0,a4,858 <main+0x170>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     874:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     878:	02480813          	addi	a6,a6,36
     87c:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     880:	00c787b3          	add	a5,a5,a2
     884:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     888:	0147d793          	srli	a5,a5,0x14
     88c:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     890:	00f82023          	sw	a5,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     894:	00c70733          	add	a4,a4,a2
     898:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     89c:	00677733          	and	a4,a4,t1
     8a0:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8a4:	00e82623          	sw	a4,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8a8:	00c787b3          	add	a5,a5,a2
     8ac:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8b0:	0187d793          	srli	a5,a5,0x18
     8b4:	0077f793          	andi	a5,a5,7
     8b8:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8bc:	00f82c23          	sw	a5,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8c0:	00c707b3          	add	a5,a4,a2
     8c4:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8c8:	0147d793          	srli	a5,a5,0x14
     8cc:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8d0:	00f82223          	sw	a5,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8d4:	00c70733          	add	a4,a4,a2
     8d8:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8dc:	00677733          	and	a4,a4,t1
     8e0:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8e4:	00e82823          	sw	a4,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8e8:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8ec:	0187d713          	srli	a4,a5,0x18
     8f0:	00777713          	andi	a4,a4,7
     8f4:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8f8:	00e82e23          	sw	a4,28(a6)
        for (uint32_t k = 0; k < 2U; ++k) {
     8fc:	f50e1ce3          	bne	t3,a6,854 <main+0x16c>
     900:	100c0c13          	addi	s8,s8,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     904:	001966b7          	lui	a3,0x196
     908:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     90c:	40000fb7          	lui	t6,0x40000
     910:	80000f37          	lui	t5,0x80000
        for (uint32_t k = 0; k < 2U; ++k) {
     914:	00300093          	li	ra,3
     918:	01812423          	sw	s8,8(sp)
     91c:	000c0593          	mv	a1,s8
     920:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     924:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     928:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     92c:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     930:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     934:	01300d93          	li	s11,19
     938:	00008c13          	mv	s8,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     93c:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     940:	00058513          	mv	a0,a1
     944:	000f0393          	mv	t2,t5
     948:	00200093          	li	ra,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     94c:	00e787b3          	add	a5,a5,a4
     950:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     954:	0147d793          	srli	a5,a5,0x14
     958:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     95c:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     960:	00e60633          	add	a2,a2,a4
     964:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     968:	00567633          	and	a2,a2,t0
     96c:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     970:	00cf2623          	sw	a2,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     974:	00e787b3          	add	a5,a5,a4
     978:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     97c:	0187d793          	srli	a5,a5,0x18
     980:	0077f793          	andi	a5,a5,7
     984:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     988:	00ff2c23          	sw	a5,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     98c:	00e607b3          	add	a5,a2,a4
     990:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     994:	0147d793          	srli	a5,a5,0x14
     998:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     99c:	00ff2223          	sw	a5,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9a0:	00e60633          	add	a2,a2,a4
     9a4:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9a8:	00567633          	and	a2,a2,t0
     9ac:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9b0:	00cf2823          	sw	a2,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b4:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9b8:	0187d613          	srli	a2,a5,0x18
     9bc:	00767613          	andi	a2,a2,7
     9c0:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9c4:	00cf2e23          	sw	a2,28(t5)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     9c8:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9cc:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     9d0:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9d4:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     9d8:	0187d813          	srli	a6,a5,0x18
     9dc:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     9e0:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     9e4:	fec514e3          	bne	a0,a2,9cc <main+0x2e4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9e8:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     9ec:	02438393          	addi	t2,t2,36
     9f0:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9f4:	00ee0e33          	add	t3,t3,a4
     9f8:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9fc:	014e5e13          	srli	t3,t3,0x14
     a00:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a04:	01c3a023          	sw	t3,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a08:	00e30333          	add	t1,t1,a4
     a0c:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a10:	00537333          	and	t1,t1,t0
     a14:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a18:	0063a623          	sw	t1,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a1c:	00e787b3          	add	a5,a5,a4
     a20:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a24:	0187d613          	srli	a2,a5,0x18
     a28:	00767613          	andi	a2,a2,7
     a2c:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a30:	00c3ac23          	sw	a2,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a34:	00e888b3          	add	a7,a7,a4
     a38:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a3c:	0148d893          	srli	a7,a7,0x14
     a40:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a44:	0113a223          	sw	a7,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a48:	00e80833          	add	a6,a6,a4
     a4c:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a50:	00587833          	and	a6,a6,t0
     a54:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a58:	0103a823          	sw	a6,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a5c:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a60:	0187de93          	srli	t4,a5,0x18
     a64:	007efe93          	andi	t4,t4,7
     a68:	005e8e93          	addi	t4,t4,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a6c:	01d3ae23          	sw	t4,28(t2)
            for (uint32_t k = 0; k < 2U; ++k) {
     a70:	01a08663          	beq	ra,s10,a7c <main+0x394>
     a74:	00100093          	li	ra,1
     a78:	f51ff06f          	j	9c8 <main+0x2e0>
     a7c:	002c0c13          	addi	s8,s8,2
        for (uint32_t b = 0; b < 8U; ++b) {
     a80:	06cf0f13          	addi	t5,t5,108
     a84:	08058593          	addi	a1,a1,128
     a88:	ebbc1ae3          	bne	s8,s11,93c <main+0x254>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     a8c:	02c10513          	addi	a0,sp,44
     a90:	01cba023          	sw	t3,0(s7)
     a94:	006b2023          	sw	t1,0(s6)
     a98:	00caa023          	sw	a2,0(s5)
     a9c:	011ba223          	sw	a7,4(s7)
     aa0:	010b2223          	sw	a6,4(s6)
     aa4:	02f12623          	sw	a5,44(sp)
     aa8:	01daa223          	sw	t4,4(s5)
     aac:	aa9ff0ef          	jal	554 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ab0:	004aa683          	lw	a3,4(s5)
     ab4:	004bae03          	lw	t3,4(s7)
     ab8:	4ec4a303          	lw	t1,1260(s1)
     abc:	004b2883          	lw	a7,4(s6)
     ac0:	4e042803          	lw	a6,1248(s0)
     ac4:	4f892e83          	lw	t4,1272(s2)
     ac8:	80001737          	lui	a4,0x80001
     acc:	00001537          	lui	a0,0x1
     ad0:	02c12783          	lw	a5,44(sp)
     ad4:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x51e>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ad8:	00196637          	lui	a2,0x196
     adc:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ae0:	3eda2423          	sw	a3,1000(s4)
     ae4:	50470693          	addi	a3,a4,1284 # 80001504 <w_buf>
     ae8:	3dda2623          	sw	t4,972(s4)
     aec:	3dca2823          	sw	t3,976(s4)
     af0:	3c6a2c23          	sw	t1,984(s4)
     af4:	3d1a2e23          	sw	a7,988(s4)
     af8:	3f0a2223          	sw	a6,996(s4)
     afc:	00a68533          	add	a0,a3,a0
     b00:	50470713          	addi	a4,a4,1284
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b04:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     b08:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     b0c:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     b10:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b14:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     b18:	0187d693          	srli	a3,a5,0x18
     b1c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     b20:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     b24:	fee514e3          	bne	a0,a4,b0c <main+0x424>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b28:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b2c:	40000737          	lui	a4,0x40000
     b30:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b34:	00b787b3          	add	a5,a5,a1
     b38:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b3c:	0147d793          	srli	a5,a5,0x14
     b40:	80078793          	addi	a5,a5,-2048
     b44:	00fba023          	sw	a5,0(s7)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b48:	3efa2823          	sw	a5,1008(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b4c:	00b50533          	add	a0,a0,a1
     b50:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b54:	00d57533          	and	a0,a0,a3
     b58:	00e56533          	or	a0,a0,a4
     b5c:	00ab2023          	sw	a0,0(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b60:	3eaa2e23          	sw	a0,1020(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b64:	00b787b3          	add	a5,a5,a1
     b68:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b6c:	0187d793          	srli	a5,a5,0x18
     b70:	0077f793          	andi	a5,a5,7
     b74:	00578793          	addi	a5,a5,5
     b78:	00faa023          	sw	a5,0(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b7c:	40fa2423          	sw	a5,1032(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b80:	00b507b3          	add	a5,a0,a1
     b84:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b88:	0147d793          	srli	a5,a5,0x14
     b8c:	80078793          	addi	a5,a5,-2048
     b90:	00fba223          	sw	a5,4(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b94:	3efa2a23          	sw	a5,1012(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b98:	00b50533          	add	a0,a0,a1
     b9c:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ba0:	00d57533          	and	a0,a0,a3
     ba4:	00e56533          	or	a0,a0,a4
     ba8:	00ab2223          	sw	a0,4(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     bac:	40aa2023          	sw	a0,1024(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bb0:	00b787b3          	add	a5,a5,a1
     bb4:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     bb8:	0187d793          	srli	a5,a5,0x18
     bbc:	0077f793          	andi	a5,a5,7
     bc0:	00578793          	addi	a5,a5,5
     bc4:	00faa223          	sw	a5,4(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     bc8:	40fa2623          	sw	a5,1036(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bcc:	00b507b3          	add	a5,a0,a1
     bd0:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     bd4:	0147d793          	srli	a5,a5,0x14
     bd8:	80078793          	addi	a5,a5,-2048
     bdc:	00fba423          	sw	a5,8(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     be0:	3efa2c23          	sw	a5,1016(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     be4:	00b50533          	add	a0,a0,a1
     be8:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     bec:	00d57533          	and	a0,a0,a3
     bf0:	00e56733          	or	a4,a0,a4
     bf4:	00eb2423          	sw	a4,8(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     bf8:	40ea2223          	sw	a4,1028(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     bfc:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     c00:	0187d713          	srli	a4,a5,0x18
     c04:	00777713          	andi	a4,a4,7
     c08:	00570713          	addi	a4,a4,5
     c0c:	00eaa423          	sw	a4,8(s5)
    for (uint32_t c = 0; c < ch; ++c) {
     c10:	02f12623          	sw	a5,44(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     c14:	40ea2823          	sw	a4,1040(s4)
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     c18:	00000793          	li	a5,0
     c1c:	fff00713          	li	a4,-1
     c20:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c24:	50079e63          	bnez	a5,1140 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     c28:	80808737          	lui	a4,0x80808
     c2c:	08070713          	addi	a4,a4,128 # 80808080 <__crt0_stack_top+0x7f8080>
     c30:	00e7068b          	.insn	4, 0x00e7068b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c34:	000107b7          	lui	a5,0x10
     c38:	50f69463          	bne	a3,a5,1140 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     c3c:	7f7f87b7          	lui	a5,0x7f7f8
     c40:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
     c44:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c48:	ffff0737          	lui	a4,0xffff0
     c4c:	20070713          	addi	a4,a4,512 # ffff0200 <__crt0_stack_top+0x7ffe0200>
     c50:	4ee79863          	bne	a5,a4,1140 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     c54:	040407b7          	lui	a5,0x4040
     c58:	03ff0737          	lui	a4,0x3ff0
     c5c:	e0178793          	addi	a5,a5,-511 # 403fe01 <__neorv32_ram_size+0x402fe01>
     c60:	10270713          	addi	a4,a4,258 # 3ff0102 <__neorv32_ram_size+0x3fe0102>
     c64:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c68:	00900713          	li	a4,9
     c6c:	4ce79a63          	bne	a5,a4,1140 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     c70:	817f87b7          	lui	a5,0x817f8
     c74:	01ff0737          	lui	a4,0x1ff0
     c78:	00178793          	addi	a5,a5,1 # 817f8001 <__crt0_stack_top+0x17e8001>
     c7c:	28070713          	addi	a4,a4,640 # 1ff0280 <__neorv32_ram_size+0x1fe0280>
     c80:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c84:	d8200713          	li	a4,-638
     c88:	4ae79c63          	bne	a5,a4,1140 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     c8c:	ff0107b7          	lui	a5,0xff010
     c90:	7f010737          	lui	a4,0x7f010
     c94:	20378793          	addi	a5,a5,515 # ff010203 <__crt0_stack_top+0x7f000203>
     c98:	f0270713          	addi	a4,a4,-254 # 7f00ff02 <__neorv32_ram_size+0x7effff02>
     c9c:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     ca0:	f8500713          	li	a4,-123
     ca4:	48e79e63          	bne	a5,a4,1140 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     ca8:	800107b7          	lui	a5,0x80010
     cac:	00d7878b          	.insn	4, 0x00d7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     cb0:	00100713          	li	a4,1
     cb4:	48e79663          	bne	a5,a4,1140 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     cb8:	fe0307b7          	lui	a5,0xfe030
     cbc:	01020737          	lui	a4,0x1020
     cc0:	58178793          	addi	a5,a5,1409 # fe030581 <__crt0_stack_top+0x7e020581>
     cc4:	30470713          	addi	a4,a4,772 # 1020304 <__neorv32_ram_size+0x1010304>
     cc8:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     ccc:	e1700713          	li	a4,-489
     cd0:	46e79863          	bne	a5,a4,1140 <main+0xa58>
        ++qi;
    }

#ifdef AFIB_DENSE_CFU
    const unsigned cfu_vectors = cfu_self_test();
    if (cfu_vectors == 0U) {
     cd4:	800017b7          	lui	a5,0x80001
    for (uint32_t c = 0; c < 3U; ++c) {
     cd8:	00001337          	lui	t1,0x1
     cdc:	80001837          	lui	a6,0x80001
     ce0:	50478793          	addi	a5,a5,1284 # 80001504 <w_buf>
     ce4:	8d480813          	addi	a6,a6,-1836 # 800008d4 <dense_w_packed>
     ce8:	40278513          	addi	a0,a5,1026
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     cec:	00300893          	li	a7,3
    for (uint32_t c = 0; c < 3U; ++c) {
     cf0:	c0930313          	addi	t1,t1,-1015 # c09 <main+0x521>
                    packed |= (uint32_t)(uint8_t)wc[base + b] << (8U * b);
     cf4:	bff54583          	lbu	a1,-1025(a0)
     cf8:	bfe54783          	lbu	a5,-1026(a0)
     cfc:	c0050713          	addi	a4,a0,-1024
     d00:	00859593          	slli	a1,a1,0x8
     d04:	00f5e5b3          	or	a1,a1,a5
     d08:	00080e13          	mv	t3,a6
     d0c:	00074783          	lbu	a5,0(a4)
     d10:	00174603          	lbu	a2,1(a4)
     d14:	00374683          	lbu	a3,3(a4)
     d18:	01079793          	slli	a5,a5,0x10
     d1c:	01861613          	slli	a2,a2,0x18
     d20:	00274e83          	lbu	t4,2(a4)
     d24:	00c7e7b3          	or	a5,a5,a2
     d28:	00b7e7b3          	or	a5,a5,a1
            dense_w_packed[c][wi] = packed;
     d2c:	00fe2023          	sw	a5,0(t3)
                if (base + b < flat_len)
     d30:	00470713          	addi	a4,a4,4
                    packed |= (uint32_t)(uint8_t)wc[base + b] << (8U * b);
     d34:	00869793          	slli	a5,a3,0x8
     d38:	01d7e5b3          	or	a1,a5,t4
                if (base + b < flat_len)
     d3c:	004e0e13          	addi	t3,t3,4
     d40:	fca716e3          	bne	a4,a0,d0c <main+0x624>
            dense_w_packed[c][wi] = packed;
     d44:	40b82023          	sw	a1,1024(a6)
    for (uint32_t c = 0; c < 3U; ++c) {
     d48:	40288893          	addi	a7,a7,1026
     d4c:	40480813          	addi	a6,a6,1028
     d50:	40270513          	addi	a0,a4,1026
     d54:	fa6890e3          	bne	a7,t1,cf4 <main+0x60c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d58:	b0002c73          	csrr	s8,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     d5c:	004a2e83          	lw	t4,4(s4)
     d60:	00ca2e03          	lw	t3,12(s4)
     d64:	010a2303          	lw	t1,16(s4)
     d68:	018a2883          	lw	a7,24(s4)
     d6c:	01ca2f83          	lw	t6,28(s4)
     d70:	000caf03          	lw	t5,0(s9)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     d74:	80003db7          	lui	s11,0x80003
     d78:	000016b7          	lui	a3,0x1
     d7c:	800005b7          	lui	a1,0x80000
     d80:	80004537          	lui	a0,0x80004
     d84:	00000813          	li	a6,0
     d88:	00100793          	li	a5,1
     d8c:	00100713          	li	a4,1
     d90:	80168693          	addi	a3,a3,-2047 # 801 <main+0x119>
     d94:	110d8613          	addi	a2,s11,272 # 80003110 <buf1>
     d98:	41458593          	addi	a1,a1,1044 # 80000414 <min_conv_w.1>
     d9c:	11450513          	addi	a0,a0,276 # 80004114 <buf0>
    LOAD_MIN_QP(qi, 2U); ++qi;
     da0:	4fe92c23          	sw	t5,1272(s2)
     da4:	01dba223          	sw	t4,4(s7)
     da8:	4fc4a623          	sw	t3,1260(s1)
     dac:	006b2223          	sw	t1,4(s6)
     db0:	4f142023          	sw	a7,1248(s0)
     db4:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     db8:	c2cff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     dbc:	68051063          	bnez	a0,143c <main+0xd54>
    __asm__ volatile ("fence" ::: "memory");
     dc0:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     dc4:	f00007b7          	lui	a5,0xf0000
     dc8:	110d8c93          	addi	s9,s11,272
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     dcc:	80002d37          	lui	s10,0x80002
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     dd0:	1397a023          	sw	s9,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     dd4:	10cd0713          	addi	a4,s10,268 # 8000210c <buf_skip>
     dd8:	00e12823          	sw	a4,16(sp)
    regs[REG_VDMEM_CTRL] = ctrl;
     ddc:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     de0:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     de4:	10a68693          	addi	a3,a3,266 # 8010a <__neorv32_ram_size+0x7010a>
     de8:	00001737          	lui	a4,0x1
     dec:	12d7a623          	sw	a3,300(a5)
     df0:	80070713          	addi	a4,a4,-2048 # 800 <main+0x118>
        status = regs[REG_VDMEM_CTRL];
     df4:	f00006b7          	lui	a3,0xf0000
     df8:	0080006f          	j	e00 <main+0x718>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     dfc:	00070a63          	beqz	a4,e10 <main+0x728>
        status = regs[REG_VDMEM_CTRL];
     e00:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e04:	fff70713          	addi	a4,a4,-1
     e08:	0017f793          	andi	a5,a5,1
     e0c:	fe0788e3          	beqz	a5,dfc <main+0x714>
    __asm__ volatile ("fence" ::: "memory");
     e10:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     e14:	028a2e03          	lw	t3,40(s4)
     e18:	030a2303          	lw	t1,48(s4)
     e1c:	034a2883          	lw	a7,52(s4)
     e20:	03ca2f03          	lw	t5,60(s4)
     e24:	040a2f83          	lw	t6,64(s4)
     e28:	024a2e83          	lw	t4,36(s4)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     e2c:	000016b7          	lui	a3,0x1
     e30:	80004d37          	lui	s10,0x80004
     e34:	800005b7          	lui	a1,0x80000
     e38:	00000813          	li	a6,0
     e3c:	00100793          	li	a5,1
     e40:	00200713          	li	a4,2
     e44:	80168693          	addi	a3,a3,-2047 # 801 <main+0x119>
     e48:	114d0613          	addi	a2,s10,276 # 80004114 <buf0>
     e4c:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     e50:	110d8513          	addi	a0,s11,272
    LOAD_MIN_QP(qi, 2U); ++qi;
     e54:	4fd92c23          	sw	t4,1272(s2)
     e58:	01cba223          	sw	t3,4(s7)
     e5c:	4e64a623          	sw	t1,1260(s1)
     e60:	011b2223          	sw	a7,4(s6)
     e64:	4fe42023          	sw	t5,1248(s0)
     e68:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     e6c:	b78ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     e70:	2e051063          	bnez	a0,1150 <main+0xa68>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     e74:	04ca2e03          	lw	t3,76(s4)
     e78:	054a2303          	lw	t1,84(s4)
     e7c:	058a2883          	lw	a7,88(s4)
     e80:	060a2f03          	lw	t5,96(s4)
     e84:	064a2f83          	lw	t6,100(s4)
     e88:	048a2e83          	lw	t4,72(s4)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     e8c:	000016b7          	lui	a3,0x1
     e90:	f8000813          	li	a6,-128
     e94:	00200793          	li	a5,2
     e98:	00200713          	li	a4,2
     e9c:	80168693          	addi	a3,a3,-2047 # 801 <main+0x119>
     ea0:	110d8613          	addi	a2,s11,272
     ea4:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
     ea8:	114d0513          	addi	a0,s10,276
    LOAD_MIN_QP(qi, 2U); ++qi;
     eac:	4fd92c23          	sw	t4,1272(s2)
     eb0:	01cba223          	sw	t3,4(s7)
     eb4:	4e64a623          	sw	t1,1260(s1)
     eb8:	011b2223          	sw	a7,4(s6)
     ebc:	4fe42023          	sw	t5,1248(s0)
     ec0:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     ec4:	b20ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     ec8:	28051463          	bnez	a0,1150 <main+0xa68>
    __asm__ volatile ("fence" ::: "memory");
     ecc:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     ed0:	01012703          	lw	a4,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     ed4:	f00007b7          	lui	a5,0xf0000
     ed8:	1397a023          	sw	s9,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     edc:	12e7a223          	sw	a4,292(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     ee0:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     ee4:	114d0713          	addi	a4,s10,276
     ee8:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     eec:	20168693          	addi	a3,a3,513 # 80201 <__neorv32_ram_size+0x70201>
     ef0:	00001737          	lui	a4,0x1
     ef4:	12d7a623          	sw	a3,300(a5)
     ef8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x118>
        status = regs[REG_VDMEM_CTRL];
     efc:	f00006b7          	lui	a3,0xf0000
     f00:	0080006f          	j	f08 <main+0x820>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f04:	00070a63          	beqz	a4,f18 <main+0x830>
        status = regs[REG_VDMEM_CTRL];
     f08:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f0c:	fff70713          	addi	a4,a4,-1
     f10:	0017f793          	andi	a5,a5,1
     f14:	fe0788e3          	beqz	a5,f04 <main+0x81c>
    __asm__ volatile ("fence" ::: "memory");
     f18:	0ff0000f          	fence
     f1c:	00300793          	li	a5,3
     f20:	00f12623          	sw	a5,12(sp)
     f24:	800047b7          	lui	a5,0x80004
     f28:	11478d13          	addi	s10,a5,276 # 80004114 <buf0>
    regs[REG_VDMEM_CTRL] = ctrl;
     f2c:	00040637          	lui	a2,0x40
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     f30:	000d0713          	mv	a4,s10
    regs[REG_VDMEM_CTRL] = ctrl;
     f34:	20160613          	addi	a2,a2,513 # 40201 <__neorv32_ram_size+0x30201>
     f38:	00098d13          	mv	s10,s3
    __asm__ volatile ("fence" ::: "memory");
     f3c:	40100693          	li	a3,1025
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     f40:	00800793          	li	a5,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     f44:	f0000db7          	lui	s11,0xf0000
     f48:	01812e23          	sw	s8,28(sp)
     f4c:	00c12c23          	sw	a2,24(sp)
     f50:	00070993          	mv	s3,a4
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     f54:	00869713          	slli	a4,a3,0x8
     f58:	00f76c33          	or	s8,a4,a5
     f5c:	002c6793          	ori	a5,s8,2
    __asm__ volatile ("fence" ::: "memory");
     f60:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     f64:	01012703          	lw	a4,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     f68:	133da023          	sw	s3,288(s11) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     f6c:	12eda423          	sw	a4,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     f70:	00001737          	lui	a4,0x1
     f74:	12fda623          	sw	a5,300(s11)
     f78:	80070713          	addi	a4,a4,-2048 # 800 <main+0x118>
     f7c:	0080006f          	j	f84 <main+0x89c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f80:	00070a63          	beqz	a4,f94 <main+0x8ac>
        status = regs[REG_VDMEM_CTRL];
     f84:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f88:	fff70713          	addi	a4,a4,-1
     f8c:	0017f793          	andi	a5,a5,1
     f90:	fe0788e3          	beqz	a5,f80 <main+0x898>
    __asm__ volatile ("fence" ::: "memory");
     f94:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     f98:	06cd2f03          	lw	t5,108(s10)
     f9c:	070d2e83          	lw	t4,112(s10)
     fa0:	078d2e03          	lw	t3,120(s10)
     fa4:	07cd2803          	lw	a6,124(s10)
     fa8:	084d2703          	lw	a4,132(s10)
     fac:	088d2783          	lw	a5,136(s10)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     fb0:	00068613          	mv	a2,a3
     fb4:	000c8593          	mv	a1,s9
     fb8:	00098513          	mv	a0,s3
     fbc:	00d12a23          	sw	a3,20(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     fc0:	4fe92c23          	sw	t5,1272(s2)
     fc4:	01dba223          	sw	t4,4(s7)
     fc8:	4fc4a623          	sw	t3,1260(s1)
     fcc:	010b2223          	sw	a6,4(s6)
     fd0:	4ee42023          	sw	a4,1248(s0)
     fd4:	00faa223          	sw	a5,4(s5)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     fd8:	e60ff0ef          	jal	638 <preact_relu_dmem_min.constprop.0.isra.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     fdc:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     fe0:	090d2383          	lw	t2,144(s10)
     fe4:	094d2283          	lw	t0,148(s10)
     fe8:	09cd2f83          	lw	t6,156(s10)
     fec:	0a0d2f03          	lw	t5,160(s10)
     ff0:	0a8d2e83          	lw	t4,168(s10)
     ff4:	0acd2e03          	lw	t3,172(s10)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     ff8:	01412683          	lw	a3,20(sp)
     ffc:	00000813          	li	a6,0
    1000:	00100793          	li	a5,1
    1004:	00200713          	li	a4,2
    1008:	00098613          	mv	a2,s3
    100c:	fc058593          	addi	a1,a1,-64
    1010:	000c8513          	mv	a0,s9
        LOAD_MIN_QP(qi, 2U); ++qi;
    1014:	4e792c23          	sw	t2,1272(s2)
    1018:	005ba223          	sw	t0,4(s7)
    101c:	4ff4a623          	sw	t6,1260(s1)
    1020:	01eb2223          	sw	t5,4(s6)
    1024:	4fd42023          	sw	t4,1248(s0)
    1028:	01caa223          	sw	t3,4(s5)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
    102c:	9b8ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
    1030:	12051063          	bnez	a0,1150 <main+0xa68>
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
    1034:	00c12883          	lw	a7,12(sp)
    1038:	0b4d2383          	lw	t2,180(s10)
    103c:	0b8d2283          	lw	t0,184(s10)
    1040:	0c0d2f83          	lw	t6,192(s10)
    1044:	0c4d2f03          	lw	t5,196(s10)
    1048:	0ccd2e83          	lw	t4,204(s10)
    104c:	0d0d2e03          	lw	t3,208(s10)
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
#else
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
    1050:	01412683          	lw	a3,20(sp)
    1054:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
    1058:	00388893          	addi	a7,a7,3
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
    105c:	f8000813          	li	a6,-128
    1060:	00100793          	li	a5,1
    1064:	00200713          	li	a4,2
    1068:	000c8613          	mv	a2,s9
    106c:	00098513          	mv	a0,s3
        LOAD_MIN_QP(qi, 2U); ++qi;
    1070:	4e792c23          	sw	t2,1272(s2)
    1074:	005ba223          	sw	t0,4(s7)
    1078:	4ff4a623          	sw	t6,1260(s1)
    107c:	01eb2223          	sw	t5,4(s6)
    1080:	4fd42023          	sw	t4,1248(s0)
    1084:	01caa223          	sw	t3,4(s5)
    1088:	01112623          	sw	a7,12(sp)
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
    108c:	958ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
    1090:	0c051063          	bnez	a0,1150 <main+0xa68>
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
    1094:	003c6c13          	ori	s8,s8,3
    __asm__ volatile ("fence" ::: "memory");
    1098:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    109c:	139da023          	sw	s9,288(s11)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    10a0:	133da423          	sw	s3,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    10a4:	00001737          	lui	a4,0x1
    10a8:	138da623          	sw	s8,300(s11)
    10ac:	80070713          	addi	a4,a4,-2048 # 800 <main+0x118>
    10b0:	0080006f          	j	10b8 <main+0x9d0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    10b4:	00070a63          	beqz	a4,10c8 <main+0x9e0>
        status = regs[REG_VDMEM_CTRL];
    10b8:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    10bc:	fff70713          	addi	a4,a4,-1
    10c0:	0017f793          	andi	a5,a5,1
    10c4:	fe0788e3          	beqz	a5,10b4 <main+0x9cc>
    __asm__ volatile ("fence" ::: "memory");
    10c8:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
    10cc:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    10d0:	01012783          	lw	a5,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    10d4:	133da023          	sw	s3,288(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    10d8:	00001737          	lui	a4,0x1
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    10dc:	12fda223          	sw	a5,292(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    10e0:	01812783          	lw	a5,24(sp)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    10e4:	139da423          	sw	s9,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    10e8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x118>
    10ec:	12fda623          	sw	a5,300(s11)
    uint32_t polls = 0, status = 0;
    10f0:	0080006f          	j	10f8 <main+0xa10>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    10f4:	00070a63          	beqz	a4,1108 <main+0xa20>
        status = regs[REG_VDMEM_CTRL];
    10f8:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    10fc:	fff70713          	addi	a4,a4,-1
    1100:	0017f793          	andi	a5,a5,1
    1104:	fe0788e3          	beqz	a5,10f4 <main+0xa0c>
    __asm__ volatile ("fence" ::: "memory");
    1108:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
    110c:	00812703          	lw	a4,8(sp)
    1110:	01b00613          	li	a2,27
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
    1114:	00000793          	li	a5,0
    for (uint32_t b = 0; b < 8U; ++b) {
    1118:	08070713          	addi	a4,a4,128
    111c:	00e12423          	sw	a4,8(sp)
    1120:	00c12703          	lw	a4,12(sp)
    1124:	06cd0d13          	addi	s10,s10,108
    1128:	20100693          	li	a3,513
    112c:	06c70463          	beq	a4,a2,1194 <main+0xaac>
    1130:	000c8713          	mv	a4,s9
    1134:	00098c93          	mv	s9,s3
    1138:	00070993          	mv	s3,a4
    113c:	e19ff06f          	j	f54 <main+0x86c>
        LOG("AFIB_MIN_ERROR,CFU_SELFTEST\n");
    1140:	000025b7          	lui	a1,0x2
    1144:	3fc58593          	addi	a1,a1,1020 # 23fc <__fini_array_end>
    1148:	fff50537          	lui	a0,0xfff50
    114c:	1e8010ef          	jal	2334 <neorv32_uart_printf>
        return 1;
    1150:	00100e13          	li	t3,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    1154:	06c12083          	lw	ra,108(sp)
    1158:	06812403          	lw	s0,104(sp)
    115c:	06412483          	lw	s1,100(sp)
    1160:	06012903          	lw	s2,96(sp)
    1164:	05c12983          	lw	s3,92(sp)
    1168:	05812a03          	lw	s4,88(sp)
    116c:	05412a83          	lw	s5,84(sp)
    1170:	05012b03          	lw	s6,80(sp)
    1174:	04c12b83          	lw	s7,76(sp)
    1178:	04812c03          	lw	s8,72(sp)
    117c:	04412c83          	lw	s9,68(sp)
    1180:	04012d03          	lw	s10,64(sp)
    1184:	03c12d83          	lw	s11,60(sp)
    1188:	000e0513          	mv	a0,t3
    118c:	07010113          	addi	sp,sp,112
    1190:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
    1194:	3d0a2883          	lw	a7,976(s4)
    1198:	3d8a2803          	lw	a6,984(s4)
    119c:	3dca2683          	lw	a3,988(s4)
    11a0:	3e4a2703          	lw	a4,996(s4)
    11a4:	3e8a2783          	lw	a5,1000(s4)
    11a8:	3cca2e83          	lw	t4,972(s4)
    11ac:	00a12423          	sw	a0,8(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    11b0:	00098593          	mv	a1,s3
    11b4:	000c8513          	mv	a0,s9
    11b8:	20100613          	li	a2,513
    LOAD_MIN_QP(qi, 2U); ++qi;
    11bc:	4fd92c23          	sw	t4,1272(s2)
    11c0:	011ba223          	sw	a7,4(s7)
    11c4:	4f04a623          	sw	a6,1260(s1)
    11c8:	00db2223          	sw	a3,4(s6)
    11cc:	4ee42023          	sw	a4,1248(s0)
    11d0:	00faa223          	sw	a5,4(s5)
    11d4:	01c12c03          	lw	s8,28(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    11d8:	c60ff0ef          	jal	638 <preact_relu_dmem_min.constprop.0.isra.0>
    LOAD_MIN_QP(qi, 3U); ++qi;
    11dc:	3f0a2f83          	lw	t6,1008(s4)
    11e0:	3f4a2f03          	lw	t5,1012(s4)
    11e4:	3f8a2e83          	lw	t4,1016(s4)
    11e8:	3fca2883          	lw	a7,1020(s4)
    11ec:	400a2803          	lw	a6,1024(s4)
    11f0:	404a2603          	lw	a2,1028(s4)
    11f4:	408a2683          	lw	a3,1032(s4)
    11f8:	40ca2703          	lw	a4,1036(s4)
    11fc:	410a2783          	lw	a5,1040(s4)
    dense_3_cfu(p_next->words, dense_w_packed, logits, 1026U);
    1200:	02010593          	addi	a1,sp,32
    1204:	00098513          	mv	a0,s3
    LOAD_MIN_QP(qi, 3U); ++qi;
    1208:	01fba023          	sw	t6,0(s7)
    120c:	01eba223          	sw	t5,4(s7)
    1210:	01dba423          	sw	t4,8(s7)
    1214:	011b2023          	sw	a7,0(s6)
    1218:	010b2223          	sw	a6,4(s6)
    121c:	00cb2423          	sw	a2,8(s6)
    1220:	00daa023          	sw	a3,0(s5)
    1224:	00eaa223          	sw	a4,4(s5)
    1228:	00faa423          	sw	a5,8(s5)
    LOAD_MIN_QP(qi, 2U); ++qi;
    122c:	00098d13          	mv	s10,s3
    dense_3_cfu(p_next->words, dense_w_packed, logits, 1026U);
    1230:	9b4ff0ef          	jal	3e4 <dense_3_cfu.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1234:	b00029f3          	csrr	s3,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1238:	02014783          	lbu	a5,32(sp)
    123c:	811ca6b7          	lui	a3,0x811ca
    1240:	dc568693          	addi	a3,a3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1244:	01000737          	lui	a4,0x1000
    1248:	19370713          	addi	a4,a4,403 # 1000193 <__neorv32_ram_size+0xff0193>
    124c:	00d7c7b3          	xor	a5,a5,a3
    1250:	02e787b3          	mul	a5,a5,a4
    1254:	02114683          	lbu	a3,33(sp)
    1258:	02214a03          	lbu	s4,34(sp)
    const uint32_t total_cycles = t_end - t_start;
    125c:	418989b3          	sub	s3,s3,s8
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1260:	00d7c7b3          	xor	a5,a5,a3
    1264:	02e787b3          	mul	a5,a5,a4
    1268:	00fa4a33          	xor	s4,s4,a5
    126c:	02ea0a33          	mul	s4,s4,a4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1270:	b00026f3          	csrr	a3,mcycle
    for (uint32_t c = 0; c < 3U; ++c) {
    1274:	00812e03          	lw	t3,8(sp)
    1278:	00001eb7          	lui	t4,0x1
    127c:	02410893          	addi	a7,sp,36
    1280:	4f890913          	addi	s2,s2,1272
    1284:	4ec48493          	addi	s1,s1,1260
    1288:	4e040413          	addi	s0,s0,1248
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    128c:	00000813          	li	a6,0
    1290:	402d0513          	addi	a0,s10,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1294:	400002b7          	lui	t0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1298:	00100f93          	li	t6,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    129c:	f8000f13          	li	t5,-128
    12a0:	07f00393          	li	t2,127
    for (uint32_t c = 0; c < 3U; ++c) {
    12a4:	c06e8e93          	addi	t4,t4,-1018 # c06 <main+0x51e>
        for (uint32_t i = 0; i < flat_len; ++i)
    12a8:	800017b7          	lui	a5,0x80001
    12ac:	50478793          	addi	a5,a5,1284 # 80001504 <w_buf>
    12b0:	00f80633          	add	a2,a6,a5
        int32_t sum = 0;
    12b4:	00000593          	li	a1,0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12b8:	000d0793          	mv	a5,s10
            sum += (int32_t)in[i] * (int32_t)wc[i];
    12bc:	00078703          	lb	a4,0(a5)
    12c0:	00060303          	lb	t1,0(a2)
        for (uint32_t i = 0; i < flat_len; ++i)
    12c4:	00178793          	addi	a5,a5,1
    12c8:	00160613          	addi	a2,a2,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    12cc:	02670733          	mul	a4,a4,t1
    12d0:	00e585b3          	add	a1,a1,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    12d4:	fef514e3          	bne	a0,a5,12bc <main+0xbd4>
    const int32_t corrected = raw + q_bias[ch];
    12d8:	00092703          	lw	a4,0(s2)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    12dc:	0004a783          	lw	a5,0(s1)
    const uint32_t shift = q_shift[ch];
    12e0:	00042303          	lw	t1,0(s0)
    const int32_t corrected = raw + q_bias[ch];
    12e4:	00e585b3          	add	a1,a1,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    12e8:	02f58733          	mul	a4,a1,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    12ec:	006f90b3          	sll	ra,t6,t1
    12f0:	fff08093          	addi	ra,ra,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    12f4:	0010da93          	srli	s5,ra,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    12f8:	f8000613          	li	a2,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    12fc:	02f595b3          	mulh	a1,a1,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1300:	005707b3          	add	a5,a4,t0
    1304:	00e7b733          	sltu	a4,a5,a4
    1308:	01f7d793          	srli	a5,a5,0x1f
    130c:	00b70733          	add	a4,a4,a1
    1310:	00171713          	slli	a4,a4,0x1
    1314:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1318:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    131c:	00f0f5b3          	and	a1,ra,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1320:	00ea8733          	add	a4,s5,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1324:	00b73733          	sltu	a4,a4,a1
    1328:	4067d7b3          	sra	a5,a5,t1
    132c:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1330:	01e7c863          	blt	a5,t5,1340 <main+0xc58>
    1334:	10f3ce63          	blt	t2,a5,1450 <main+0xd68>
    1338:	01879613          	slli	a2,a5,0x18
    133c:	41865613          	srai	a2,a2,0x18
        out[c] = requant_sample(sum, c, -128);
    1340:	00c88023          	sb	a2,0(a7)
    for (uint32_t c = 0; c < 3U; ++c) {
    1344:	40280813          	addi	a6,a6,1026
    1348:	00188893          	addi	a7,a7,1
    134c:	00490913          	addi	s2,s2,4
    1350:	00448493          	addi	s1,s1,4
    1354:	00440413          	addi	s0,s0,4
    1358:	f5d818e3          	bne	a6,t4,12a8 <main+0xbc0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    135c:	01c12423          	sw	t3,8(sp)
    1360:	b0002473          	csrr	s0,mcycle
    const uint32_t dense_sw_cycles = cycle() - td0;
    1364:	40d40433          	sub	s0,s0,a3
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1368:	b0002b73          	csrr	s6,mcycle
    dense_3_cfu(p_next->words, dense_w_packed, dense_cfu_out, 1026U);
    136c:	02810593          	addi	a1,sp,40
    1370:	000d0513          	mv	a0,s10
    1374:	870ff0ef          	jal	3e4 <dense_3_cfu.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1378:	b00026f3          	csrr	a3,mcycle
        errors += a[i] != b[i];
    137c:	02410583          	lb	a1,36(sp)
    1380:	02510603          	lb	a2,37(sp)
    1384:	02810703          	lb	a4,40(sp)
    1388:	02910803          	lb	a6,41(sp)
    138c:	02610783          	lb	a5,38(sp)
    1390:	02a10503          	lb	a0,42(sp)
    1394:	02010483          	lb	s1,32(sp)
    1398:	02110903          	lb	s2,33(sp)
    139c:	40b70733          	sub	a4,a4,a1
    13a0:	40c80833          	sub	a6,a6,a2
    13a4:	02210a83          	lb	s5,34(sp)
    13a8:	01003833          	snez	a6,a6
    13ac:	40f50533          	sub	a0,a0,a5
    13b0:	00e03733          	snez	a4,a4
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    13b4:	01070733          	add	a4,a4,a6
        errors += a[i] != b[i];
    13b8:	00a03533          	snez	a0,a0
    13bc:	409585b3          	sub	a1,a1,s1
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    13c0:	00a70733          	add	a4,a4,a0
        errors += a[i] != b[i];
    13c4:	00b035b3          	snez	a1,a1
    13c8:	41260633          	sub	a2,a2,s2
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    13cc:	00b70733          	add	a4,a4,a1
        errors += a[i] != b[i];
    13d0:	00c03633          	snez	a2,a2
    13d4:	40fa87b3          	sub	a5,s5,a5
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    13d8:	00c70733          	add	a4,a4,a2
    LOG("AFIB_DENSE_COMPARE,%u,%u,%u,%u\n",
    13dc:	000025b7          	lui	a1,0x2
        errors += a[i] != b[i];
    13e0:	00f03633          	snez	a2,a5
    LOG("AFIB_DENSE_COMPARE,%u,%u,%u,%u\n",
    13e4:	00c70733          	add	a4,a4,a2
    13e8:	00800793          	li	a5,8
    13ec:	416686b3          	sub	a3,a3,s6
    13f0:	00040613          	mv	a2,s0
    13f4:	43458593          	addi	a1,a1,1076 # 2434 <__fini_array_end+0x38>
    13f8:	fff50537          	lui	a0,0xfff50
    13fc:	739000ef          	jal	2334 <neorv32_uart_printf>
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1400:	000025b7          	lui	a1,0x2
    1404:	000a0813          	mv	a6,s4
    1408:	000a8793          	mv	a5,s5
    140c:	00090713          	mv	a4,s2
    1410:	00048693          	mv	a3,s1
    1414:	00098613          	mv	a2,s3
    1418:	45458593          	addi	a1,a1,1108 # 2454 <__fini_array_end+0x58>
    141c:	fff50537          	lui	a0,0xfff50
    1420:	715000ef          	jal	2334 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    1424:	000025b7          	lui	a1,0x2
    1428:	47458593          	addi	a1,a1,1140 # 2474 <__fini_array_end+0x78>
    142c:	fff50537          	lui	a0,0xfff50
    1430:	705000ef          	jal	2334 <neorv32_uart_printf>
    1434:	00812e03          	lw	t3,8(sp)
    return 0;
    1438:	d1dff06f          	j	1154 <main+0xa6c>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
    143c:	000025b7          	lui	a1,0x2
    1440:	41c58593          	addi	a1,a1,1052 # 241c <__fini_array_end+0x20>
    1444:	fff50537          	lui	a0,0xfff50
    1448:	6ed000ef          	jal	2334 <neorv32_uart_printf>
    144c:	d05ff06f          	j	1150 <main+0xa68>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1450:	07f00613          	li	a2,127
    1454:	eedff06f          	j	1340 <main+0xc58>

00001458 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1458:	000027b7          	lui	a5,0x2
    145c:	48478793          	addi	a5,a5,1156 # 2484 <__fini_array_end+0x88>
    1460:	0047a683          	lw	a3,4(a5)
    1464:	0087a703          	lw	a4,8(a5)
    1468:	0007a803          	lw	a6,0(a5)
    146c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1470:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1474:	00d12823          	sw	a3,16(sp)
    1478:	00e12a23          	sw	a4,20(sp)
    147c:	00f12c23          	sw	a5,24(sp)
    1480:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1484:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1488:	ffe60693          	addi	a3,a2,-2
    148c:	00e00793          	li	a5,14
    tmp[i] = 0;
    1490:	02012023          	sw	zero,32(sp)
    1494:	02012223          	sw	zero,36(sp)
    1498:	02012423          	sw	zero,40(sp)
    149c:	02012623          	sw	zero,44(sp)
    14a0:	02012823          	sw	zero,48(sp)
    14a4:	02012a23          	sw	zero,52(sp)
    14a8:	02012c23          	sw	zero,56(sp)
    14ac:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    14b0:	03f10713          	addi	a4,sp,63
    14b4:	04d7e463          	bltu	a5,a3,14fc <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    14b8:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    14bc:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    14c0:	00058693          	mv	a3,a1
    14c4:	04078793          	addi	a5,a5,64
    14c8:	002787b3          	add	a5,a5,sp
    14cc:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    14d0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    14d4:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    14d8:	fec6f0e3          	bgeu	a3,a2,14b8 <neorv32_aux_itoa+0x60>
    14dc:	01c10793          	addi	a5,sp,28
    14e0:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    14e4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    14e8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    14ec:	00070663          	beqz	a4,14f8 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    14f0:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    14f4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    14f8:	fef696e3          	bne	a3,a5,14e4 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    14fc:	00050023          	sb	zero,0(a0)
}
    1500:	04010113          	addi	sp,sp,64
    1504:	00008067          	ret

00001508 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1508:	34011073          	csrw	mscratch,sp
    150c:	f8010113          	addi	sp,sp,-128
    1510:	00112223          	sw	ra,4(sp)
    1514:	340110f3          	csrrw	ra,mscratch,sp
    1518:	00112423          	sw	ra,8(sp)
    151c:	00312623          	sw	gp,12(sp)
    1520:	00412823          	sw	tp,16(sp)
    1524:	00512a23          	sw	t0,20(sp)
    1528:	00612c23          	sw	t1,24(sp)
    152c:	00712e23          	sw	t2,28(sp)
    1530:	02812023          	sw	s0,32(sp)
    1534:	02912223          	sw	s1,36(sp)
    1538:	02a12423          	sw	a0,40(sp)
    153c:	02b12623          	sw	a1,44(sp)
    1540:	02c12823          	sw	a2,48(sp)
    1544:	02d12a23          	sw	a3,52(sp)
    1548:	02e12c23          	sw	a4,56(sp)
    154c:	02f12e23          	sw	a5,60(sp)
    1550:	05012023          	sw	a6,64(sp)
    1554:	05112223          	sw	a7,68(sp)
    1558:	05212423          	sw	s2,72(sp)
    155c:	05312623          	sw	s3,76(sp)
    1560:	05412823          	sw	s4,80(sp)
    1564:	05512a23          	sw	s5,84(sp)
    1568:	05612c23          	sw	s6,88(sp)
    156c:	05712e23          	sw	s7,92(sp)
    1570:	07812023          	sw	s8,96(sp)
    1574:	07912223          	sw	s9,100(sp)
    1578:	07a12423          	sw	s10,104(sp)
    157c:	07b12623          	sw	s11,108(sp)
    1580:	07c12823          	sw	t3,112(sp)
    1584:	07d12a23          	sw	t4,116(sp)
    1588:	07e12c23          	sw	t5,120(sp)
    158c:	07f12e23          	sw	t6,124(sp)
    1590:	34202573          	csrr	a0,mcause
    1594:	01855593          	srli	a1,a0,0x18
    1598:	01f57613          	andi	a2,a0,31
    159c:	00261613          	slli	a2,a2,0x2
    15a0:	00b60633          	add	a2,a2,a1
    15a4:	80004517          	auipc	a0,0x80004
    15a8:	b7450513          	addi	a0,a0,-1164 # 80005118 <__neorv32_rte_vector_lut>
    15ac:	00a60633          	add	a2,a2,a0
    15b0:	00062603          	lw	a2,0(a2)
    15b4:	000600e7          	jalr	a2
    15b8:	34202573          	csrr	a0,mcause
    15bc:	00054c63          	bltz	a0,15d4 <__neorv32_rte_core+0xcc>
    15c0:	00100593          	li	a1,1
    15c4:	00b50863          	beq	a0,a1,15d4 <__neorv32_rte_core+0xcc>
    15c8:	341025f3          	csrr	a1,mepc
    15cc:	00458513          	addi	a0,a1,4
    15d0:	34151073          	csrw	mepc,a0
    15d4:	00412083          	lw	ra,4(sp)
    15d8:	00c12183          	lw	gp,12(sp)
    15dc:	01012203          	lw	tp,16(sp)
    15e0:	01412283          	lw	t0,20(sp)
    15e4:	01812303          	lw	t1,24(sp)
    15e8:	01c12383          	lw	t2,28(sp)
    15ec:	02012403          	lw	s0,32(sp)
    15f0:	02412483          	lw	s1,36(sp)
    15f4:	02812503          	lw	a0,40(sp)
    15f8:	02c12583          	lw	a1,44(sp)
    15fc:	03012603          	lw	a2,48(sp)
    1600:	03412683          	lw	a3,52(sp)
    1604:	03812703          	lw	a4,56(sp)
    1608:	03c12783          	lw	a5,60(sp)
    160c:	04012803          	lw	a6,64(sp)
    1610:	04412883          	lw	a7,68(sp)
    1614:	04812903          	lw	s2,72(sp)
    1618:	04c12983          	lw	s3,76(sp)
    161c:	05012a03          	lw	s4,80(sp)
    1620:	05412a83          	lw	s5,84(sp)
    1624:	05812b03          	lw	s6,88(sp)
    1628:	05c12b83          	lw	s7,92(sp)
    162c:	06012c03          	lw	s8,96(sp)
    1630:	06412c83          	lw	s9,100(sp)
    1634:	06812d03          	lw	s10,104(sp)
    1638:	06c12d83          	lw	s11,108(sp)
    163c:	07012e03          	lw	t3,112(sp)
    1640:	07412e83          	lw	t4,116(sp)
    1644:	07812f03          	lw	t5,120(sp)
    1648:	07c12f83          	lw	t6,124(sp)
    164c:	00812103          	lw	sp,8(sp)
    1650:	30200073          	mret

00001654 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1654:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1658:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    165c:	02112e23          	sw	ra,60(sp)
    1660:	02912a23          	sw	s1,52(sp)
    1664:	03212823          	sw	s2,48(sp)
    1668:	03312623          	sw	s3,44(sp)
    166c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1670:	00d000ef          	jal	1e7c <neorv32_uart_available>
    1674:	0c051463          	bnez	a0,173c <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1678:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    167c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1680:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1684:	08078e63          	beqz	a5,1720 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1688:	7f4000ef          	jal	1e7c <neorv32_uart_available>
    168c:	0c051263          	bnez	a0,1750 <__neorv32_rte_panic+0xfc>
    1690:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1694:	00b7d713          	srli	a4,a5,0xb
    1698:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    169c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    16a0:	04070263          	beqz	a4,16e4 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a4:	7d8000ef          	jal	1e7c <neorv32_uart_available>
    16a8:	0a051e63          	bnez	a0,1764 <__neorv32_rte_panic+0x110>
    16ac:	34202973          	csrr	s2,mcause
  switch (cause) {
    16b0:	00b00793          	li	a5,11
    16b4:	0527fa63          	bgeu	a5,s2,1708 <__neorv32_rte_panic+0xb4>
    16b8:	800007b7          	lui	a5,0x80000
    16bc:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    16c0:	00f907b3          	add	a5,s2,a5
    16c4:	01c00713          	li	a4,28
    16c8:	0af76863          	bltu	a4,a5,1778 <__neorv32_rte_panic+0x124>
    16cc:	00002737          	lui	a4,0x2
    16d0:	00279793          	slli	a5,a5,0x2
    16d4:	7bc70713          	addi	a4,a4,1980 # 27bc <__fini_array_end+0x3c0>
    16d8:	00e787b3          	add	a5,a5,a4
    16dc:	0007a783          	lw	a5,0(a5)
    16e0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16e4:	798000ef          	jal	1e7c <neorv32_uart_available>
    16e8:	fc0502e3          	beqz	a0,16ac <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    16ec:	000025b7          	lui	a1,0x2
    16f0:	4c858593          	addi	a1,a1,1224 # 24c8 <__fini_array_end+0xcc>
    16f4:	fff50537          	lui	a0,0xfff50
    16f8:	06d000ef          	jal	1f64 <neorv32_uart_puts>
    16fc:	34202973          	csrr	s2,mcause
  switch (cause) {
    1700:	00b00793          	li	a5,11
    1704:	fb27eae3          	bltu	a5,s2,16b8 <__neorv32_rte_panic+0x64>
    1708:	00003737          	lui	a4,0x3
    170c:	00291793          	slli	a5,s2,0x2
    1710:	83070713          	addi	a4,a4,-2000 # 2830 <__fini_array_end+0x434>
    1714:	00e787b3          	add	a5,a5,a4
    1718:	0007a783          	lw	a5,0(a5)
    171c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1720:	75c000ef          	jal	1e7c <neorv32_uart_available>
    1724:	f60506e3          	beqz	a0,1690 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1728:	000025b7          	lui	a1,0x2
    172c:	4bc58593          	addi	a1,a1,1212 # 24bc <__fini_array_end+0xc0>
    1730:	fff50537          	lui	a0,0xfff50
    1734:	031000ef          	jal	1f64 <neorv32_uart_puts>
}
    1738:	f59ff06f          	j	1690 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    173c:	000025b7          	lui	a1,0x2
    1740:	49858593          	addi	a1,a1,1176 # 2498 <__fini_array_end+0x9c>
    1744:	fff50537          	lui	a0,0xfff50
    1748:	01d000ef          	jal	1f64 <neorv32_uart_puts>
}
    174c:	f2dff06f          	j	1678 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1750:	000025b7          	lui	a1,0x2
    1754:	4b458593          	addi	a1,a1,1204 # 24b4 <__fini_array_end+0xb8>
    1758:	fff50537          	lui	a0,0xfff50
    175c:	009000ef          	jal	1f64 <neorv32_uart_puts>
}
    1760:	f31ff06f          	j	1690 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1764:	000025b7          	lui	a1,0x2
    1768:	4c458593          	addi	a1,a1,1220 # 24c4 <__fini_array_end+0xc8>
    176c:	fff50537          	lui	a0,0xfff50
    1770:	7f4000ef          	jal	1f64 <neorv32_uart_puts>
}
    1774:	f39ff06f          	j	16ac <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1778:	fff50537          	lui	a0,0xfff50
    177c:	700000ef          	jal	1e7c <neorv32_uart_available>
    1780:	64051863          	bnez	a0,1dd0 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1784:	000024b7          	lui	s1,0x2
    1788:	7a848493          	addi	s1,s1,1960 # 27a8 <__fini_array_end+0x3ac>
    178c:	0004a583          	lw	a1,0(s1)
    1790:	0044a603          	lw	a2,4(s1)
    1794:	0084a683          	lw	a3,8(s1)
    1798:	00c4a703          	lw	a4,12(s1)
    179c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    17a4:	00b12623          	sw	a1,12(sp)
    17a8:	00c12823          	sw	a2,16(sp)
    17ac:	00d12a23          	sw	a3,20(sp)
    17b0:	00e12c23          	sw	a4,24(sp)
    17b4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17b8:	6c4000ef          	jal	1e7c <neorv32_uart_available>
    17bc:	50051c63          	bnez	a0,1cd4 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    17c0:	00100993          	li	s3,1
    17c4:	0480006f          	j	180c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c8:	fff50537          	lui	a0,0xfff50
    17cc:	000024b7          	lui	s1,0x2
    17d0:	6ac000ef          	jal	1e7c <neorv32_uart_available>
    17d4:	7a848493          	addi	s1,s1,1960 # 27a8 <__fini_array_end+0x3ac>
    17d8:	fe0504e3          	beqz	a0,17c0 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    17dc:	000025b7          	lui	a1,0x2
    17e0:	4fc58593          	addi	a1,a1,1276 # 24fc <__fini_array_end+0x100>
    17e4:	fff50537          	lui	a0,0xfff50
    17e8:	77c000ef          	jal	1f64 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    17ec:	00100993          	li	s3,1
    17f0:	01c0006f          	j	180c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f4:	fff50537          	lui	a0,0xfff50
    17f8:	684000ef          	jal	1e7c <neorv32_uart_available>
    17fc:	5e051463          	bnez	a0,1de4 <__neorv32_rte_panic_halt+0x4a8>
    1800:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    1804:	00000993          	li	s3,0
    1808:	7a848493          	addi	s1,s1,1960 # 27a8 <__fini_array_end+0x3ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    180c:	fff50537          	lui	a0,0xfff50
    1810:	66c000ef          	jal	1e7c <neorv32_uart_available>
    1814:	58051063          	bnez	a0,1d94 <__neorv32_rte_panic_halt+0x458>
    1818:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    181c:	0004a583          	lw	a1,0(s1)
    1820:	0044a603          	lw	a2,4(s1)
    1824:	0084a683          	lw	a3,8(s1)
    1828:	00c4a703          	lw	a4,12(s1)
    182c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1830:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1834:	00b12623          	sw	a1,12(sp)
    1838:	00c12823          	sw	a2,16(sp)
    183c:	00d12a23          	sw	a3,20(sp)
    1840:	00e12c23          	sw	a4,24(sp)
    1844:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1848:	634000ef          	jal	1e7c <neorv32_uart_available>
    184c:	4e051863          	bnez	a0,1d3c <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1850:	fff50537          	lui	a0,0xfff50
    1854:	628000ef          	jal	1e7c <neorv32_uart_available>
    1858:	4c051863          	bnez	a0,1d28 <__neorv32_rte_panic_halt+0x3ec>
    185c:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1860:	0004a583          	lw	a1,0(s1)
    1864:	0044a603          	lw	a2,4(s1)
    1868:	0084a683          	lw	a3,8(s1)
    186c:	00c4a703          	lw	a4,12(s1)
    1870:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1874:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1878:	00b12623          	sw	a1,12(sp)
    187c:	00c12823          	sw	a2,16(sp)
    1880:	00d12a23          	sw	a3,20(sp)
    1884:	00e12c23          	sw	a4,24(sp)
    1888:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    188c:	5f0000ef          	jal	1e7c <neorv32_uart_available>
    1890:	02051a63          	bnez	a0,18c4 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1894:	08094063          	bltz	s2,1914 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1898:	08099c63          	bnez	s3,1930 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    189c:	fff50537          	lui	a0,0xfff50
    18a0:	5dc000ef          	jal	1e7c <neorv32_uart_available>
    18a4:	0a051663          	bnez	a0,1950 <__neorv32_rte_panic_halt+0x14>
}
    18a8:	03c12083          	lw	ra,60(sp)
    18ac:	03412483          	lw	s1,52(sp)
    18b0:	03012903          	lw	s2,48(sp)
    18b4:	02c12983          	lw	s3,44(sp)
    18b8:	02812a03          	lw	s4,40(sp)
    18bc:	04010113          	addi	sp,sp,64
    18c0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    18c4:	03000593          	li	a1,48
    18c8:	fff50537          	lui	a0,0xfff50
    18cc:	02812c23          	sw	s0,56(sp)
    18d0:	680000ef          	jal	1f50 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    18d4:	07800593          	li	a1,120
    18d8:	fff50537          	lui	a0,0xfff50
    18dc:	674000ef          	jal	1f50 <neorv32_uart_putc>
    18e0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    18e4:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    18e8:	008a57b3          	srl	a5,s4,s0
    18ec:	00f7f793          	andi	a5,a5,15
    18f0:	02078793          	addi	a5,a5,32
    18f4:	002787b3          	add	a5,a5,sp
    18f8:	fec7c583          	lbu	a1,-20(a5)
    18fc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1900:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1904:	64c000ef          	jal	1f50 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1908:	fe9410e3          	bne	s0,s1,18e8 <__neorv32_rte_panic+0x294>
    190c:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1910:	f80954e3          	bgez	s2,1898 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1914:	fff50537          	lui	a0,0xfff50
    1918:	564000ef          	jal	1e7c <neorv32_uart_available>
    191c:	4a051063          	bnez	a0,1dbc <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1920:	00100793          	li	a5,1
    1924:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1928:	3047b073          	csrc	mie,a5
  if (fatal) {
    192c:	f60988e3          	beqz	s3,189c <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1930:	fff50537          	lui	a0,0xfff50
    1934:	548000ef          	jal	1e7c <neorv32_uart_available>
    1938:	46051863          	bnez	a0,1da8 <__neorv32_rte_panic_halt+0x46c>

0000193c <__neorv32_rte_panic_halt>:
    asm volatile (
    193c:	10500073          	wfi
    1940:	ffdff06f          	j	193c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1944:	fff50537          	lui	a0,0xfff50
    1948:	534000ef          	jal	1e7c <neorv32_uart_available>
    194c:	f4050ee3          	beqz	a0,18a8 <__neorv32_rte_panic+0x254>
}
    1950:	03c12083          	lw	ra,60(sp)
    1954:	03412483          	lw	s1,52(sp)
    1958:	03012903          	lw	s2,48(sp)
    195c:	02c12983          	lw	s3,44(sp)
    1960:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1964:	000025b7          	lui	a1,0x2
    1968:	78c58593          	addi	a1,a1,1932 # 278c <__fini_array_end+0x390>
    196c:	fff50537          	lui	a0,0xfff50
}
    1970:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1974:	5f00006f          	j	1f64 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1978:	fff50537          	lui	a0,0xfff50
    197c:	500000ef          	jal	1e7c <neorv32_uart_available>
    1980:	46051c63          	bnez	a0,1df8 <__neorv32_rte_panic_halt+0x4bc>
    1984:	000024b7          	lui	s1,0x2
    1988:	7a848493          	addi	s1,s1,1960 # 27a8 <__fini_array_end+0x3ac>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    198c:	00100993          	li	s3,1
    1990:	e7dff06f          	j	180c <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1994:	fff50537          	lui	a0,0xfff50
    1998:	4e4000ef          	jal	1e7c <neorv32_uart_available>
    199c:	e60502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19a0:	000025b7          	lui	a1,0x2
    19a4:	56058593          	addi	a1,a1,1376 # 2560 <__fini_array_end+0x164>
    19a8:	fff50537          	lui	a0,0xfff50
    19ac:	5b8000ef          	jal	1f64 <neorv32_uart_puts>
}
    19b0:	e51ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b4:	fff50537          	lui	a0,0xfff50
    19b8:	4c4000ef          	jal	1e7c <neorv32_uart_available>
    19bc:	e40502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19c0:	000025b7          	lui	a1,0x2
    19c4:	57c58593          	addi	a1,a1,1404 # 257c <__fini_array_end+0x180>
    19c8:	fff50537          	lui	a0,0xfff50
    19cc:	598000ef          	jal	1f64 <neorv32_uart_puts>
}
    19d0:	e31ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19d4:	fff50537          	lui	a0,0xfff50
    19d8:	4a4000ef          	jal	1e7c <neorv32_uart_available>
    19dc:	e20502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e0:	000025b7          	lui	a1,0x2
    19e4:	59058593          	addi	a1,a1,1424 # 2590 <__fini_array_end+0x194>
    19e8:	fff50537          	lui	a0,0xfff50
    19ec:	578000ef          	jal	1f64 <neorv32_uart_puts>
}
    19f0:	e11ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f4:	fff50537          	lui	a0,0xfff50
    19f8:	484000ef          	jal	1e7c <neorv32_uart_available>
    19fc:	e00502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a00:	000025b7          	lui	a1,0x2
    1a04:	5b058593          	addi	a1,a1,1456 # 25b0 <__fini_array_end+0x1b4>
    1a08:	fff50537          	lui	a0,0xfff50
    1a0c:	558000ef          	jal	1f64 <neorv32_uart_puts>
}
    1a10:	df1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a14:	fff50537          	lui	a0,0xfff50
    1a18:	464000ef          	jal	1e7c <neorv32_uart_available>
    1a1c:	de0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a20:	000025b7          	lui	a1,0x2
    1a24:	53458593          	addi	a1,a1,1332 # 2534 <__fini_array_end+0x138>
    1a28:	fff50537          	lui	a0,0xfff50
    1a2c:	538000ef          	jal	1f64 <neorv32_uart_puts>
}
    1a30:	dd1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a34:	fff50537          	lui	a0,0xfff50
    1a38:	444000ef          	jal	1e7c <neorv32_uart_available>
    1a3c:	dc0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a40:	000025b7          	lui	a1,0x2
    1a44:	54c58593          	addi	a1,a1,1356 # 254c <__fini_array_end+0x150>
    1a48:	fff50537          	lui	a0,0xfff50
    1a4c:	518000ef          	jal	1f64 <neorv32_uart_puts>
}
    1a50:	db1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a54:	fff50537          	lui	a0,0xfff50
    1a58:	424000ef          	jal	1e7c <neorv32_uart_available>
    1a5c:	da0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a60:	000025b7          	lui	a1,0x2
    1a64:	51c58593          	addi	a1,a1,1308 # 251c <__fini_array_end+0x120>
    1a68:	fff50537          	lui	a0,0xfff50
    1a6c:	4f8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1a70:	d91ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a74:	fff50537          	lui	a0,0xfff50
    1a78:	404000ef          	jal	1e7c <neorv32_uart_available>
    1a7c:	d80502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a80:	000025b7          	lui	a1,0x2
    1a84:	5fc58593          	addi	a1,a1,1532 # 25fc <__fini_array_end+0x200>
    1a88:	fff50537          	lui	a0,0xfff50
    1a8c:	4d8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1a90:	d71ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	3e4000ef          	jal	1e7c <neorv32_uart_available>
    1a9c:	d60502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa0:	000025b7          	lui	a1,0x2
    1aa4:	5e858593          	addi	a1,a1,1512 # 25e8 <__fini_array_end+0x1ec>
    1aa8:	fff50537          	lui	a0,0xfff50
    1aac:	4b8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1ab0:	d51ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ab4:	fff50537          	lui	a0,0xfff50
    1ab8:	3c4000ef          	jal	1e7c <neorv32_uart_available>
    1abc:	d40502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac0:	000025b7          	lui	a1,0x2
    1ac4:	71058593          	addi	a1,a1,1808 # 2710 <__fini_array_end+0x314>
    1ac8:	fff50537          	lui	a0,0xfff50
    1acc:	498000ef          	jal	1f64 <neorv32_uart_puts>
}
    1ad0:	d31ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad4:	fff50537          	lui	a0,0xfff50
    1ad8:	3a4000ef          	jal	1e7c <neorv32_uart_available>
    1adc:	d20502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ae0:	000025b7          	lui	a1,0x2
    1ae4:	63858593          	addi	a1,a1,1592 # 2638 <__fini_array_end+0x23c>
    1ae8:	fff50537          	lui	a0,0xfff50
    1aec:	478000ef          	jal	1f64 <neorv32_uart_puts>
}
    1af0:	d11ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1af4:	fff50537          	lui	a0,0xfff50
    1af8:	384000ef          	jal	1e7c <neorv32_uart_available>
    1afc:	d00502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b00:	000025b7          	lui	a1,0x2
    1b04:	70058593          	addi	a1,a1,1792 # 2700 <__fini_array_end+0x304>
    1b08:	fff50537          	lui	a0,0xfff50
    1b0c:	458000ef          	jal	1f64 <neorv32_uart_puts>
}
    1b10:	cf1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b14:	fff50537          	lui	a0,0xfff50
    1b18:	364000ef          	jal	1e7c <neorv32_uart_available>
    1b1c:	ce0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b20:	000025b7          	lui	a1,0x2
    1b24:	62858593          	addi	a1,a1,1576 # 2628 <__fini_array_end+0x22c>
    1b28:	fff50537          	lui	a0,0xfff50
    1b2c:	438000ef          	jal	1f64 <neorv32_uart_puts>
}
    1b30:	cd1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b34:	fff50537          	lui	a0,0xfff50
    1b38:	344000ef          	jal	1e7c <neorv32_uart_available>
    1b3c:	cc0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b40:	000025b7          	lui	a1,0x2
    1b44:	61458593          	addi	a1,a1,1556 # 2614 <__fini_array_end+0x218>
    1b48:	fff50537          	lui	a0,0xfff50
    1b4c:	418000ef          	jal	1f64 <neorv32_uart_puts>
}
    1b50:	cb1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b54:	fff50537          	lui	a0,0xfff50
    1b58:	324000ef          	jal	1e7c <neorv32_uart_available>
    1b5c:	ca0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b60:	000025b7          	lui	a1,0x2
    1b64:	6ec58593          	addi	a1,a1,1772 # 26ec <__fini_array_end+0x2f0>
    1b68:	fff50537          	lui	a0,0xfff50
    1b6c:	3f8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1b70:	c91ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b74:	fff50537          	lui	a0,0xfff50
    1b78:	304000ef          	jal	1e7c <neorv32_uart_available>
    1b7c:	c80502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b80:	000025b7          	lui	a1,0x2
    1b84:	6dc58593          	addi	a1,a1,1756 # 26dc <__fini_array_end+0x2e0>
    1b88:	fff50537          	lui	a0,0xfff50
    1b8c:	3d8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1b90:	c71ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b94:	fff50537          	lui	a0,0xfff50
    1b98:	2e4000ef          	jal	1e7c <neorv32_uart_available>
    1b9c:	c60502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ba0:	000025b7          	lui	a1,0x2
    1ba4:	6cc58593          	addi	a1,a1,1740 # 26cc <__fini_array_end+0x2d0>
    1ba8:	fff50537          	lui	a0,0xfff50
    1bac:	3b8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1bb0:	c51ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bb4:	fff50537          	lui	a0,0xfff50
    1bb8:	2c4000ef          	jal	1e7c <neorv32_uart_available>
    1bbc:	c40502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bc0:	000025b7          	lui	a1,0x2
    1bc4:	6bc58593          	addi	a1,a1,1724 # 26bc <__fini_array_end+0x2c0>
    1bc8:	fff50537          	lui	a0,0xfff50
    1bcc:	398000ef          	jal	1f64 <neorv32_uart_puts>
}
    1bd0:	c31ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bd4:	fff50537          	lui	a0,0xfff50
    1bd8:	2a4000ef          	jal	1e7c <neorv32_uart_available>
    1bdc:	c20502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1be0:	000025b7          	lui	a1,0x2
    1be4:	6ac58593          	addi	a1,a1,1708 # 26ac <__fini_array_end+0x2b0>
    1be8:	fff50537          	lui	a0,0xfff50
    1bec:	378000ef          	jal	1f64 <neorv32_uart_puts>
}
    1bf0:	c11ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bf4:	fff50537          	lui	a0,0xfff50
    1bf8:	284000ef          	jal	1e7c <neorv32_uart_available>
    1bfc:	c00502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c00:	000025b7          	lui	a1,0x2
    1c04:	69c58593          	addi	a1,a1,1692 # 269c <__fini_array_end+0x2a0>
    1c08:	fff50537          	lui	a0,0xfff50
    1c0c:	358000ef          	jal	1f64 <neorv32_uart_puts>
}
    1c10:	bf1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c14:	fff50537          	lui	a0,0xfff50
    1c18:	264000ef          	jal	1e7c <neorv32_uart_available>
    1c1c:	be0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c20:	000025b7          	lui	a1,0x2
    1c24:	68c58593          	addi	a1,a1,1676 # 268c <__fini_array_end+0x290>
    1c28:	fff50537          	lui	a0,0xfff50
    1c2c:	338000ef          	jal	1f64 <neorv32_uart_puts>
}
    1c30:	bd1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c34:	fff50537          	lui	a0,0xfff50
    1c38:	244000ef          	jal	1e7c <neorv32_uart_available>
    1c3c:	bc0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c40:	000025b7          	lui	a1,0x2
    1c44:	67c58593          	addi	a1,a1,1660 # 267c <__fini_array_end+0x280>
    1c48:	fff50537          	lui	a0,0xfff50
    1c4c:	318000ef          	jal	1f64 <neorv32_uart_puts>
}
    1c50:	bb1ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c54:	fff50537          	lui	a0,0xfff50
    1c58:	224000ef          	jal	1e7c <neorv32_uart_available>
    1c5c:	ba0502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c60:	000025b7          	lui	a1,0x2
    1c64:	66858593          	addi	a1,a1,1640 # 2668 <__fini_array_end+0x26c>
    1c68:	fff50537          	lui	a0,0xfff50
    1c6c:	2f8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1c70:	b91ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c74:	fff50537          	lui	a0,0xfff50
    1c78:	204000ef          	jal	1e7c <neorv32_uart_available>
    1c7c:	b80502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c80:	000025b7          	lui	a1,0x2
    1c84:	65858593          	addi	a1,a1,1624 # 2658 <__fini_array_end+0x25c>
    1c88:	fff50537          	lui	a0,0xfff50
    1c8c:	2d8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1c90:	b71ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c94:	fff50537          	lui	a0,0xfff50
    1c98:	1e4000ef          	jal	1e7c <neorv32_uart_available>
    1c9c:	b60502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ca0:	000025b7          	lui	a1,0x2
    1ca4:	64858593          	addi	a1,a1,1608 # 2648 <__fini_array_end+0x24c>
    1ca8:	fff50537          	lui	a0,0xfff50
    1cac:	2b8000ef          	jal	1f64 <neorv32_uart_puts>
}
    1cb0:	b51ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cb4:	fff50537          	lui	a0,0xfff50
    1cb8:	1c4000ef          	jal	1e7c <neorv32_uart_available>
    1cbc:	b40502e3          	beqz	a0,1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cc0:	000025b7          	lui	a1,0x2
    1cc4:	5d058593          	addi	a1,a1,1488 # 25d0 <__fini_array_end+0x1d4>
    1cc8:	fff50537          	lui	a0,0xfff50
    1ccc:	298000ef          	jal	1f64 <neorv32_uart_puts>
}
    1cd0:	b31ff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1cd4:	03000593          	li	a1,48
    1cd8:	fff50537          	lui	a0,0xfff50
    1cdc:	02812c23          	sw	s0,56(sp)
    1ce0:	270000ef          	jal	1f50 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ce4:	07800593          	li	a1,120
    1ce8:	fff50537          	lui	a0,0xfff50
    1cec:	264000ef          	jal	1f50 <neorv32_uart_putc>
    1cf0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1cf4:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1cf8:	008957b3          	srl	a5,s2,s0
    1cfc:	00f7f793          	andi	a5,a5,15
    1d00:	02078793          	addi	a5,a5,32
    1d04:	002787b3          	add	a5,a5,sp
    1d08:	fec7c583          	lbu	a1,-20(a5)
    1d0c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1d10:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1d14:	23c000ef          	jal	1f50 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1d18:	ff3410e3          	bne	s0,s3,1cf8 <__neorv32_rte_panic_halt+0x3bc>
    1d1c:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1d20:	00100993          	li	s3,1
    1d24:	ae9ff06f          	j	180c <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d28:	000025b7          	lui	a1,0x2
    1d2c:	73c58593          	addi	a1,a1,1852 # 273c <__fini_array_end+0x340>
    1d30:	fff50537          	lui	a0,0xfff50
    1d34:	230000ef          	jal	1f64 <neorv32_uart_puts>
}
    1d38:	b25ff06f          	j	185c <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1d3c:	03000593          	li	a1,48
    1d40:	fff50537          	lui	a0,0xfff50
    1d44:	02812c23          	sw	s0,56(sp)
    1d48:	03512223          	sw	s5,36(sp)
    1d4c:	204000ef          	jal	1f50 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1d50:	07800593          	li	a1,120
    1d54:	fff50537          	lui	a0,0xfff50
    1d58:	1f8000ef          	jal	1f50 <neorv32_uart_putc>
    1d5c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1d60:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1d64:	008a57b3          	srl	a5,s4,s0
    1d68:	00f7f793          	andi	a5,a5,15
    1d6c:	02078793          	addi	a5,a5,32
    1d70:	002787b3          	add	a5,a5,sp
    1d74:	fec7c583          	lbu	a1,-20(a5)
    1d78:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1d7c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1d80:	1d0000ef          	jal	1f50 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1d84:	ff5410e3          	bne	s0,s5,1d64 <__neorv32_rte_panic_halt+0x428>
    1d88:	03812403          	lw	s0,56(sp)
    1d8c:	02412a83          	lw	s5,36(sp)
    1d90:	ac1ff06f          	j	1850 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d94:	000025b7          	lui	a1,0x2
    1d98:	73458593          	addi	a1,a1,1844 # 2734 <__fini_array_end+0x338>
    1d9c:	fff50537          	lui	a0,0xfff50
    1da0:	1c4000ef          	jal	1f64 <neorv32_uart_puts>
}
    1da4:	a75ff06f          	j	1818 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1da8:	000025b7          	lui	a1,0x2
    1dac:	75c58593          	addi	a1,a1,1884 # 275c <__fini_array_end+0x360>
    1db0:	fff50537          	lui	a0,0xfff50
    1db4:	1b0000ef          	jal	1f64 <neorv32_uart_puts>
}
    1db8:	b85ff06f          	j	193c <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dbc:	000025b7          	lui	a1,0x2
    1dc0:	74458593          	addi	a1,a1,1860 # 2744 <__fini_array_end+0x348>
    1dc4:	fff50537          	lui	a0,0xfff50
    1dc8:	19c000ef          	jal	1f64 <neorv32_uart_puts>
}
    1dcc:	b55ff06f          	j	1920 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dd0:	000025b7          	lui	a1,0x2
    1dd4:	72058593          	addi	a1,a1,1824 # 2720 <__fini_array_end+0x324>
    1dd8:	fff50537          	lui	a0,0xfff50
    1ddc:	188000ef          	jal	1f64 <neorv32_uart_puts>
}
    1de0:	9a5ff06f          	j	1784 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1de4:	000025b7          	lui	a1,0x2
    1de8:	4e858593          	addi	a1,a1,1256 # 24e8 <__fini_array_end+0xec>
    1dec:	fff50537          	lui	a0,0xfff50
    1df0:	174000ef          	jal	1f64 <neorv32_uart_puts>
}
    1df4:	a0dff06f          	j	1800 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1df8:	000025b7          	lui	a1,0x2
    1dfc:	4cc58593          	addi	a1,a1,1228 # 24cc <__fini_array_end+0xd0>
    1e00:	fff50537          	lui	a0,0xfff50
    1e04:	160000ef          	jal	1f64 <neorv32_uart_puts>
    1e08:	b7dff06f          	j	1984 <__neorv32_rte_panic_halt+0x48>

00001e0c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1e0c:	000027b7          	lui	a5,0x2
    1e10:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x1ac>
    1e14:	30079073          	csrw	mstatus,a5
    1e18:	00000793          	li	a5,0
    1e1c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1e20:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1e24:	04079063          	bnez	a5,1e64 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1e28:	000015b7          	lui	a1,0x1
    1e2c:	80005637          	lui	a2,0x80005
    1e30:	65458593          	addi	a1,a1,1620 # 1654 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1e34:	00000713          	li	a4,0
    1e38:	11860613          	addi	a2,a2,280 # 80005118 <__neorv32_rte_vector_lut>
    1e3c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1e40:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1e44:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1e48:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1e4c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1e50:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1e54:	00f607b3          	add	a5,a2,a5
    1e58:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1e5c:	00170713          	addi	a4,a4,1
    1e60:	fea710e3          	bne	a4,a0,1e40 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1e64:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1e68:	000017b7          	lui	a5,0x1
    1e6c:	50878793          	addi	a5,a5,1288 # 1508 <__neorv32_rte_core>
    1e70:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1e74:	30579073          	csrw	mtvec,a5
}
    1e78:	00008067          	ret

00001e7c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1e7c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1e80:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1e84:	02e50463          	beq	a0,a4,1eac <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1e88:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1e8c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1e90:	00e78463          	beq	a5,a4,1e98 <neorv32_uart_available+0x1c>
  }
}
    1e94:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1e98:	fffe07b7          	lui	a5,0xfffe0
    1e9c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1ea0:	020007b7          	lui	a5,0x2000
    1ea4:	00f57533          	and	a0,a0,a5
}
    1ea8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1eac:	fffe07b7          	lui	a5,0xfffe0
    1eb0:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1eb4:	000207b7          	lui	a5,0x20
    1eb8:	00f57533          	and	a0,a0,a5
    1ebc:	00008067          	ret

00001ec0 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1ec0:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1ec4:	fffe07b7          	lui	a5,0xfffe0
    1ec8:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1ecc:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1ed0:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1ed4:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1ed8:	00000693          	li	a3,0
    1edc:	02f77c63          	bgeu	a4,a5,1f14 <neorv32_uart_setup+0x54>
    1ee0:	3ff00593          	li	a1,1023
    1ee4:	0100006f          	j	1ef4 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1ee8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1eec:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1ef0:	00f5fe63          	bgeu	a1,a5,1f0c <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1ef4:	ffe68713          	addi	a4,a3,-2
    1ef8:	ffd77713          	andi	a4,a4,-3
    1efc:	fe0716e3          	bnez	a4,1ee8 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1f00:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1f04:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1f08:	fef5e6e3          	bltu	a1,a5,1ef4 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1f0c:	00369693          	slli	a3,a3,0x3
    1f10:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1f14:	fff78793          	addi	a5,a5,-1
    1f18:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1f1c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1f20:	00679793          	slli	a5,a5,0x6
    1f24:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd604>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1f28:	00e67733          	and	a4,a2,a4
    1f2c:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1f30:	00b7f7b3          	and	a5,a5,a1
    1f34:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1f38:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1f3c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1f40:	00d50463          	beq	a0,a3,1f48 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1f44:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1f48:	00e52023          	sw	a4,0(a0)
}
    1f4c:	00008067          	ret

00001f50 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f50:	00052783          	lw	a5,0(a0)
    1f54:	00c79713          	slli	a4,a5,0xc
    1f58:	fe075ce3          	bgez	a4,1f50 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f5c:	00b52223          	sw	a1,4(a0)
}
    1f60:	00008067          	ret

00001f64 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1f64:	0005c683          	lbu	a3,0(a1)
    1f68:	00158613          	addi	a2,a1,1
    1f6c:	02068663          	beqz	a3,1f98 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1f70:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f74:	00d00813          	li	a6,13
    if (c == '\n') {
    1f78:	02b68263          	beq	a3,a1,1f9c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f7c:	00052783          	lw	a5,0(a0)
    1f80:	00c79713          	slli	a4,a5,0xc
    1f84:	fe075ce3          	bgez	a4,1f7c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f88:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1f8c:	00064683          	lbu	a3,0(a2)
    1f90:	00160613          	addi	a2,a2,1
    1f94:	fe0692e3          	bnez	a3,1f78 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1f98:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f9c:	00052783          	lw	a5,0(a0)
    1fa0:	00c79713          	slli	a4,a5,0xc
    1fa4:	fe075ce3          	bgez	a4,1f9c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fa8:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fac:	fd1ff06f          	j	1f7c <neorv32_uart_puts+0x18>

00001fb0 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1fb0:	fa010113          	addi	sp,sp,-96
    1fb4:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1fb8:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1fbc:	00012623          	sw	zero,12(sp)
    1fc0:	00012823          	sw	zero,16(sp)
    1fc4:	00012a23          	sw	zero,20(sp)
    1fc8:	00012c23          	sw	zero,24(sp)
    1fcc:	00012e23          	sw	zero,28(sp)
    1fd0:	02012023          	sw	zero,32(sp)
    1fd4:	02012223          	sw	zero,36(sp)
    1fd8:	02012423          	sw	zero,40(sp)
    1fdc:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1fe0:	0c070663          	beqz	a4,20ac <neorv32_uart_vprintf+0xfc>
    1fe4:	05212823          	sw	s2,80(sp)
    1fe8:	05312623          	sw	s3,76(sp)
    1fec:	00003937          	lui	s2,0x3
    1ff0:	000039b7          	lui	s3,0x3
    1ff4:	04812c23          	sw	s0,88(sp)
    1ff8:	04912a23          	sw	s1,84(sp)
    1ffc:	05412423          	sw	s4,72(sp)
    2000:	05512223          	sw	s5,68(sp)
    2004:	00060813          	mv	a6,a2
    2008:	05612023          	sw	s6,64(sp)
    200c:	03712e23          	sw	s7,60(sp)
    2010:	00050413          	mv	s0,a0
    2014:	00158613          	addi	a2,a1,1
    2018:	02500493          	li	s1,37
    201c:	00a00a93          	li	s5,10
    2020:	8b990913          	addi	s2,s2,-1863 # 28b9 <_ctype_+0x1>
    2024:	00100a13          	li	s4,1
    2028:	86098993          	addi	s3,s3,-1952 # 2860 <__fini_array_end+0x464>
    if (c == '%') {
    202c:	2a971c63          	bne	a4,s1,22e4 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    2030:	0015c783          	lbu	a5,1(a1)
    2034:	00258b13          	addi	s6,a1,2
    2038:	01278733          	add	a4,a5,s2
    203c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2040:	00377713          	andi	a4,a4,3
    2044:	09470c63          	beq	a4,s4,20dc <neorv32_uart_vprintf+0x12c>
      switch (c) {
    2048:	02978063          	beq	a5,s1,2068 <neorv32_uart_vprintf+0xb8>
    204c:	f9d78713          	addi	a4,a5,-99
    2050:	01500693          	li	a3,21
    2054:	06e6e263          	bltu	a3,a4,20b8 <neorv32_uart_vprintf+0x108>
    2058:	00271713          	slli	a4,a4,0x2
    205c:	01370733          	add	a4,a4,s3
    2060:	00072703          	lw	a4,0(a4)
    2064:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2068:	00042783          	lw	a5,0(s0)
    206c:	00c79713          	slli	a4,a5,0xc
    2070:	fe075ce3          	bgez	a4,2068 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2074:	02500793          	li	a5,37
    2078:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    207c:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    2080:	0005c703          	lbu	a4,0(a1)
    2084:	00158613          	addi	a2,a1,1
    2088:	fa0712e3          	bnez	a4,202c <neorv32_uart_vprintf+0x7c>
    208c:	05812403          	lw	s0,88(sp)
    2090:	05412483          	lw	s1,84(sp)
    2094:	05012903          	lw	s2,80(sp)
    2098:	04c12983          	lw	s3,76(sp)
    209c:	04812a03          	lw	s4,72(sp)
    20a0:	04412a83          	lw	s5,68(sp)
    20a4:	04012b03          	lw	s6,64(sp)
    20a8:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    20ac:	05c12083          	lw	ra,92(sp)
    20b0:	06010113          	addi	sp,sp,96
    20b4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20b8:	00042703          	lw	a4,0(s0)
    20bc:	00c71693          	slli	a3,a4,0xc
    20c0:	fe06dce3          	bgez	a3,20b8 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20c4:	02500713          	li	a4,37
    20c8:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20cc:	00042703          	lw	a4,0(s0)
    20d0:	00c71693          	slli	a3,a4,0xc
    20d4:	fe06dce3          	bgez	a3,20cc <neorv32_uart_vprintf+0x11c>
    20d8:	fa1ff06f          	j	2078 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    20dc:	02078793          	addi	a5,a5,32
    20e0:	0ff7f793          	zext.b	a5,a5
    20e4:	f65ff06f          	j	2048 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    20e8:	00082583          	lw	a1,0(a6)
    20ec:	01000613          	li	a2,16
    20f0:	00c10513          	addi	a0,sp,12
    20f4:	00480b93          	addi	s7,a6,4
    20f8:	b60ff0ef          	jal	1458 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    20fc:	00c10513          	addi	a0,sp,12
    2100:	270000ef          	jal	2370 <strlen>
          while (i--) { // add leading zeros
    2104:	00700693          	li	a3,7
    2108:	00800793          	li	a5,8
    210c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2110:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2114:	fff00613          	li	a2,-1
    2118:	00f50e63          	beq	a0,a5,2134 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    211c:	00042783          	lw	a5,0(s0)
    2120:	00c79713          	slli	a4,a5,0xc
    2124:	fe075ce3          	bgez	a4,211c <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2128:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    212c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2130:	fec696e3          	bne	a3,a2,211c <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    2134:	00c14683          	lbu	a3,12(sp)
    2138:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    213c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2140:	00d00513          	li	a0,13
  while ((c = *s++)) {
    2144:	02068263          	beqz	a3,2168 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2148:	02b68663          	beq	a3,a1,2174 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    214c:	00042783          	lw	a5,0(s0)
    2150:	00c79713          	slli	a4,a5,0xc
    2154:	fe075ce3          	bgez	a4,214c <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    2158:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    215c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2160:	fff64683          	lbu	a3,-1(a2)
    2164:	fe0692e3          	bnez	a3,2148 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2168:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    216c:	000b0593          	mv	a1,s6
    2170:	f11ff06f          	j	2080 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2174:	00042783          	lw	a5,0(s0)
    2178:	00c79713          	slli	a4,a5,0xc
    217c:	fe075ce3          	bgez	a4,2174 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2180:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2184:	fc9ff06f          	j	214c <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    2188:	00082583          	lw	a1,0(a6)
    218c:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    2190:	1805c463          	bltz	a1,2318 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2194:	00a00613          	li	a2,10
    2198:	00c10513          	addi	a0,sp,12
    219c:	abcff0ef          	jal	1458 <neorv32_aux_itoa>
  while ((c = *s++)) {
    21a0:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    21a4:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    21a8:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    21ac:	ec068ae3          	beqz	a3,2080 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    21b0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    21b4:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21b8:	00d00513          	li	a0,13
    if (c == '\n') {
    21bc:	02b68263          	beq	a3,a1,21e0 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21c0:	00042783          	lw	a5,0(s0)
    21c4:	00c79713          	slli	a4,a5,0xc
    21c8:	fe075ce3          	bgez	a4,21c0 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    21cc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21d0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    21d4:	fff64683          	lbu	a3,-1(a2)
    21d8:	f80688e3          	beqz	a3,2168 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    21dc:	feb692e3          	bne	a3,a1,21c0 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21e0:	00042783          	lw	a5,0(s0)
    21e4:	00c79713          	slli	a4,a5,0xc
    21e8:	fe075ce3          	bgez	a4,21e0 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21ec:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21f0:	fd1ff06f          	j	21c0 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    21f4:	00082683          	lw	a3,0(a6)
    21f8:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21fc:	00042783          	lw	a5,0(s0)
    2200:	00c79713          	slli	a4,a5,0xc
    2204:	fe075ce3          	bgez	a4,21fc <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2208:	0ff6f793          	zext.b	a5,a3
    220c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2210:	000b0593          	mv	a1,s6
}
    2214:	e6dff06f          	j	2080 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2218:	00082583          	lw	a1,0(a6)
    221c:	00a00613          	li	a2,10
    2220:	00c10513          	addi	a0,sp,12
    2224:	00480b93          	addi	s7,a6,4
    2228:	a30ff0ef          	jal	1458 <neorv32_aux_itoa>
  while ((c = *s++)) {
    222c:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2230:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2234:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2238:	e40684e3          	beqz	a3,2080 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    223c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2240:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2244:	00d00513          	li	a0,13
    if (c == '\n') {
    2248:	02b68263          	beq	a3,a1,226c <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    224c:	00042783          	lw	a5,0(s0)
    2250:	00c79713          	slli	a4,a5,0xc
    2254:	fe075ce3          	bgez	a4,224c <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    2258:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    225c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2260:	fff64683          	lbu	a3,-1(a2)
    2264:	f00682e3          	beqz	a3,2168 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2268:	feb692e3          	bne	a3,a1,224c <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    226c:	00042783          	lw	a5,0(s0)
    2270:	00c79713          	slli	a4,a5,0xc
    2274:	fe075ce3          	bgez	a4,226c <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2278:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    227c:	fd1ff06f          	j	224c <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2280:	00082503          	lw	a0,0(a6)
    2284:	00480893          	addi	a7,a6,4
    2288:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    228c:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    2290:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2294:	00150513          	addi	a0,a0,1
    2298:	de0684e3          	beqz	a3,2080 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    229c:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22a0:	00d00593          	li	a1,13
    if (c == '\n') {
    22a4:	02c68663          	beq	a3,a2,22d0 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22a8:	00042783          	lw	a5,0(s0)
    22ac:	00c79713          	slli	a4,a5,0xc
    22b0:	fe075ce3          	bgez	a4,22a8 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22b4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    22b8:	00054683          	lbu	a3,0(a0)
    22bc:	00150513          	addi	a0,a0,1
    22c0:	fe0692e3          	bnez	a3,22a4 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    22c4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    22c8:	000b0593          	mv	a1,s6
    22cc:	db5ff06f          	j	2080 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22d0:	00042783          	lw	a5,0(s0)
    22d4:	00c79713          	slli	a4,a5,0xc
    22d8:	fe075ce3          	bgez	a4,22d0 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22dc:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22e0:	fc9ff06f          	j	22a8 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    22e4:	01570e63          	beq	a4,s5,2300 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22e8:	00042783          	lw	a5,0(s0)
    22ec:	00c79693          	slli	a3,a5,0xc
    22f0:	fe06dce3          	bgez	a3,22e8 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22f4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    22f8:	00060593          	mv	a1,a2
}
    22fc:	d85ff06f          	j	2080 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2300:	00042783          	lw	a5,0(s0)
    2304:	00c79693          	slli	a3,a5,0xc
    2308:	fe06dce3          	bgez	a3,2300 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    230c:	00d00793          	li	a5,13
    2310:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2314:	fd5ff06f          	j	22e8 <neorv32_uart_vprintf+0x338>
            n = -n;
    2318:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    231c:	00042783          	lw	a5,0(s0)
    2320:	00c79713          	slli	a4,a5,0xc
    2324:	fe075ce3          	bgez	a4,231c <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2328:	02d00793          	li	a5,45
    232c:	00f42223          	sw	a5,4(s0)
}
    2330:	e65ff06f          	j	2194 <neorv32_uart_vprintf+0x1e4>

00002334 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2334:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2338:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    233c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2340:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2344:	00112e23          	sw	ra,28(sp)
    2348:	02d12623          	sw	a3,44(sp)
    234c:	02e12823          	sw	a4,48(sp)
    2350:	02f12a23          	sw	a5,52(sp)
    2354:	03012c23          	sw	a6,56(sp)
    2358:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    235c:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2360:	c51ff0ef          	jal	1fb0 <neorv32_uart_vprintf>
  va_end(args);
}
    2364:	01c12083          	lw	ra,28(sp)
    2368:	04010113          	addi	sp,sp,64
    236c:	00008067          	ret

00002370 <strlen>:
    2370:	00357793          	andi	a5,a0,3
    2374:	00050713          	mv	a4,a0
    2378:	04079c63          	bnez	a5,23d0 <strlen+0x60>
    237c:	7f7f86b7          	lui	a3,0x7f7f8
    2380:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2384:	fff00593          	li	a1,-1
    2388:	00072603          	lw	a2,0(a4)
    238c:	00470713          	addi	a4,a4,4
    2390:	00d677b3          	and	a5,a2,a3
    2394:	00d787b3          	add	a5,a5,a3
    2398:	00c7e7b3          	or	a5,a5,a2
    239c:	00d7e7b3          	or	a5,a5,a3
    23a0:	feb784e3          	beq	a5,a1,2388 <strlen+0x18>
    23a4:	ffc74683          	lbu	a3,-4(a4)
    23a8:	40a707b3          	sub	a5,a4,a0
    23ac:	04068463          	beqz	a3,23f4 <strlen+0x84>
    23b0:	ffd74683          	lbu	a3,-3(a4)
    23b4:	02068c63          	beqz	a3,23ec <strlen+0x7c>
    23b8:	ffe74503          	lbu	a0,-2(a4)
    23bc:	00a03533          	snez	a0,a0
    23c0:	00f50533          	add	a0,a0,a5
    23c4:	ffe50513          	addi	a0,a0,-2
    23c8:	00008067          	ret
    23cc:	fa0688e3          	beqz	a3,237c <strlen+0xc>
    23d0:	00074783          	lbu	a5,0(a4)
    23d4:	00170713          	addi	a4,a4,1
    23d8:	00377693          	andi	a3,a4,3
    23dc:	fe0798e3          	bnez	a5,23cc <strlen+0x5c>
    23e0:	40a70733          	sub	a4,a4,a0
    23e4:	fff70513          	addi	a0,a4,-1
    23e8:	00008067          	ret
    23ec:	ffd78513          	addi	a0,a5,-3
    23f0:	00008067          	ret
    23f4:	ffc78513          	addi	a0,a5,-4
    23f8:	00008067          	ret
