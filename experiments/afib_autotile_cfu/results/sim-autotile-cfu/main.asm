
C:\Users\Fabia\AppData\Local\Temp\afib-autotile-autotile_cfu-9c04827095\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x258>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	8dc38393          	addi	t2,t2,-1828 # 2910 <__crt0_copy_data_src_begin>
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
     124:	23040413          	addi	s0,s0,560 # 2350 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	22848493          	addi	s1,s1,552 # 2350 <__fini_array_end>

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
     148:	4f860613          	addi	a2,a2,1272 # 63c <main>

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
     184:	1d040413          	addi	s0,s0,464 # 2350 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	1c848493          	addi	s1,s1,456 # 2350 <__fini_array_end>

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
                         act_tensor_t *out, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                         uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1e4:	ffe78793          	addi	a5,a5,-2
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
     1e8:	fff70893          	addi	a7,a4,-1
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1ec:	0017b793          	seqz	a5,a5
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
     1f0:	011038b3          	snez	a7,a7
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1f4:	00679793          	slli	a5,a5,0x6
     1f8:	0117e7b3          	or	a5,a5,a7
     1fc:	00c69693          	slli	a3,a3,0xc
     200:	000018b7          	lui	a7,0x1
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     204:	ff010113          	addi	sp,sp,-16
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     208:	00d7e7b3          	or	a5,a5,a3
     20c:	f0888893          	addi	a7,a7,-248 # f08 <main+0x8cc>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     210:	00812423          	sw	s0,8(sp)
     214:	00912223          	sw	s1,4(sp)
     218:	01212023          	sw	s2,0(sp)
     21c:	00112623          	sw	ra,12(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     220:	f0000437          	lui	s0,0xf0000
     224:	0117e7b3          	or	a5,a5,a7
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     228:	800018b7          	lui	a7,0x80001
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     22c:	00f42623          	sw	a5,12(s0) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     230:	4f888893          	addi	a7,a7,1272 # 800014f8 <q_bias>
     234:	0008a783          	lw	a5,0(a7)
     238:	f0000eb7          	lui	t4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     23c:	800016b7          	lui	a3,0x80001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     240:	40fea023          	sw	a5,1024(t4) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     244:	4ec68693          	addi	a3,a3,1260 # 800014ec <q_mult>
     248:	0006a783          	lw	a5,0(a3)
     24c:	f0000e37          	lui	t3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     250:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     254:	44fe2023          	sw	a5,1088(t3) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     258:	800017b7          	lui	a5,0x80001
     25c:	4e078793          	addi	a5,a5,1248 # 800014e0 <q_shift>
     260:	0007af03          	lw	t5,0(a5)
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     264:	00010fb7          	lui	t6,0x10
     268:	f00f8f93          	addi	t6,t6,-256 # ff00 <__crt0_copy_data_src_begin+0xd5f0>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     26c:	41e00f33          	neg	t5,t5
     270:	49e32023          	sw	t5,1152(t1) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     274:	0048af03          	lw	t5,4(a7)
     278:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     27c:	f00008b7          	lui	a7,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     280:	41e32223          	sw	t5,1028(t1) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     284:	0046a683          	lw	a3,4(a3)
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
     288:	00571713          	slli	a4,a4,0x5
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     28c:	00050913          	mv	s2,a0
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     290:	44d8a223          	sw	a3,1092(a7) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     294:	0047af03          	lw	t5,4(a5)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     298:	00881793          	slli	a5,a6,0x8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     29c:	f00006b7          	lui	a3,0xf0000
     2a0:	41e00f33          	neg	t5,t5
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2a4:	01f7f7b3          	and	a5,a5,t6
     2a8:	007f0837          	lui	a6,0x7f0
     2ac:	0107e7b3          	or	a5,a5,a6
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     2b0:	49e6a223          	sw	t5,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     2b4:	00060493          	mv	s1,a2
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     2b8:	4cf42023          	sw	a5,1216(s0)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     2bc:	00275613          	srli	a2,a4,0x2
     2c0:	f0001537          	lui	a0,0xf0001
     2c4:	efdff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     2c8:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     2cc:	01242823          	sw	s2,16(s0)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     2d0:	00942a23          	sw	s1,20(s0)

#ifdef AFIB_AUTOTILE
    (void)len_out;
    regs[REG_LAYER_START] = 7U;
     2d4:	00700793          	li	a5,7
     2d8:	00f42c23          	sw	a5,24(s0)
     2dc:	00004737          	lui	a4,0x4
    uint32_t polls = 0, status = 0;
    do {
        status = regs[REG_STATUS];
     2e0:	f00006b7          	lui	a3,0xf0000
     2e4:	0080006f          	j	2ec <conv1d_hw_min.constprop.0+0x108>
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     2e8:	02070a63          	beqz	a4,31c <conv1d_hw_min.constprop.0+0x138>
        status = regs[REG_STATUS];
     2ec:	0046a783          	lw	a5,4(a3) # f0000004 <__crt0_stack_top+0x6fff0004>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     2f0:	fff70713          	addi	a4,a4,-1 # 3fff <__crt0_copy_data_src_begin+0x16ef>
     2f4:	0017f793          	andi	a5,a5,1
     2f8:	fe0788e3          	beqz	a5,2e8 <conv1d_hw_min.constprop.0+0x104>
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
        if ((status & 1U) == 0U) return 1;
    }
#endif
    __asm__ volatile ("fence" ::: "memory");
     2fc:	0ff0000f          	fence
    return 0;
}
     300:	00c12083          	lw	ra,12(sp)
     304:	00812403          	lw	s0,8(sp)
     308:	00412483          	lw	s1,4(sp)
     30c:	00012903          	lw	s2,0(sp)
    return 0;
     310:	00000513          	li	a0,0
}
     314:	01010113          	addi	sp,sp,16
     318:	00008067          	ret
     31c:	00c12083          	lw	ra,12(sp)
     320:	00812403          	lw	s0,8(sp)
     324:	00412483          	lw	s1,4(sp)
     328:	00012903          	lw	s2,0(sp)
    if ((status & 1U) == 0U) return 1;
     32c:	00100513          	li	a0,1
}
     330:	01010113          	addi	sp,sp,16
     334:	00008067          	ret

00000338 <dense_3_cfu.constprop.0>:
static __attribute__((noinline)) void dense_3_cfu(
     338:	fe010113          	addi	sp,sp,-32
     33c:	80001337          	lui	t1,0x80001
     340:	80001f37          	lui	t5,0x80001
     344:	80001eb7          	lui	t4,0x80001
     348:	80001e37          	lui	t3,0x80001
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     34c:	00010fb7          	lui	t6,0x10
static __attribute__((noinline)) void dense_3_cfu(
     350:	00812e23          	sw	s0,28(sp)
     354:	00912c23          	sw	s1,24(sp)
     358:	01212a23          	sw	s2,20(sp)
     35c:	01312823          	sw	s3,16(sp)
     360:	01412623          	sw	s4,12(sp)
     364:	01512423          	sw	s5,8(sp)
     368:	8d430313          	addi	t1,t1,-1836 # 800008d4 <dense_w_packed>
     36c:	4f8f0f13          	addi	t5,t5,1272 # 800014f8 <q_bias>
     370:	4ece8e93          	addi	t4,t4,1260 # 800014ec <q_mult>
     374:	4e0e0e13          	addi	t3,t3,1248 # 800014e0 <q_shift>
     378:	00358493          	addi	s1,a1,3
     37c:	40050893          	addi	a7,a0,1024 # f0001400 <__crt0_stack_top+0x6fff1400>
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     380:	ffff8f93          	addi	t6,t6,-1 # ffff <__crt0_copy_data_src_begin+0xd6ef>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     384:	40000437          	lui	s0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     388:	00100393          	li	t2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     38c:	f8000293          	li	t0,-128
     390:	07f00913          	li	s2,127
        for (; wi + 3U < full_words; wi += 4U) {
     394:	00050713          	mv	a4,a0
        const uint32_t *wc = w_packed[c];
     398:	00030613          	mv	a2,t1
        int32_t sum = 0;
     39c:	00000693          	li	a3,0
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     3a0:	00072783          	lw	a5,0(a4)
     3a4:	00062803          	lw	a6,0(a2)
     3a8:	0107878b          	.insn	4, 0x0107878b
            sum += dot4(in_words[wi],      wc[wi]);
     3ac:	00d787b3          	add	a5,a5,a3
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     3b0:	00472803          	lw	a6,4(a4)
     3b4:	00462683          	lw	a3,4(a2)
     3b8:	00d8068b          	.insn	4, 0x00d8068b
            sum += dot4(in_words[wi + 1U], wc[wi + 1U]);
     3bc:	00d787b3          	add	a5,a5,a3
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     3c0:	00872803          	lw	a6,8(a4)
     3c4:	00862683          	lw	a3,8(a2)
     3c8:	00d8080b          	.insn	4, 0x00d8080b
            sum += dot4(in_words[wi + 2U], wc[wi + 2U]);
     3cc:	010787b3          	add	a5,a5,a6
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     3d0:	00c72683          	lw	a3,12(a4)
     3d4:	00c62803          	lw	a6,12(a2)
     3d8:	0106868b          	.insn	4, 0x0106868b
        for (; wi + 3U < full_words; wi += 4U) {
     3dc:	01070713          	addi	a4,a4,16
            sum += dot4(in_words[wi + 3U], wc[wi + 3U]);
     3e0:	00d786b3          	add	a3,a5,a3
        for (; wi + 3U < full_words; wi += 4U) {
     3e4:	01060613          	addi	a2,a2,16
     3e8:	fae89ce3          	bne	a7,a4,3a0 <dense_3_cfu.constprop.0+0x68>
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     3ec:	40052783          	lw	a5,1024(a0)
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     3f0:	40032703          	lw	a4,1024(t1)
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     3f4:	01f7f7b3          	and	a5,a5,t6
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     3f8:	00e7878b          	.insn	4, 0x00e7878b
    const int32_t corrected = raw + q_bias[ch];
     3fc:	000f2703          	lw	a4,0(t5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     400:	000eaa83          	lw	s5,0(t4)
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     404:	00f686b3          	add	a3,a3,a5
    const int32_t corrected = raw + q_bias[ch];
     408:	00e686b3          	add	a3,a3,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     40c:	03568733          	mul	a4,a3,s5
    const uint32_t shift = q_shift[ch];
     410:	000e2a03          	lw	s4,0(t3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     414:	f8000813          	li	a6,-128
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     418:	014399b3          	sll	s3,t2,s4
     41c:	fff98993          	addi	s3,s3,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     420:	0019d613          	srli	a2,s3,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     424:	035696b3          	mulh	a3,a3,s5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     428:	008707b3          	add	a5,a4,s0
     42c:	00e7b733          	sltu	a4,a5,a4
     430:	01f7d793          	srli	a5,a5,0x1f
     434:	00d70733          	add	a4,a4,a3
     438:	00171713          	slli	a4,a4,0x1
     43c:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     440:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     444:	00f9f9b3          	and	s3,s3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     448:	00e60733          	add	a4,a2,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     44c:	01373733          	sltu	a4,a4,s3
     450:	4147d7b3          	sra	a5,a5,s4
     454:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     458:	0057ca63          	blt	a5,t0,46c <dense_3_cfu.constprop.0+0x134>
     45c:	07f00813          	li	a6,127
     460:	00f94663          	blt	s2,a5,46c <dense_3_cfu.constprop.0+0x134>
     464:	01879813          	slli	a6,a5,0x18
     468:	41885813          	srai	a6,a6,0x18
        out[c] = requant_sample(sum, c, -128);
     46c:	01058023          	sb	a6,0(a1)
    for (uint32_t c = 0; c < 3U; ++c) {
     470:	00158593          	addi	a1,a1,1
     474:	40430313          	addi	t1,t1,1028
     478:	004f0f13          	addi	t5,t5,4
     47c:	004e8e93          	addi	t4,t4,4
     480:	004e0e13          	addi	t3,t3,4
     484:	f0b498e3          	bne	s1,a1,394 <dense_3_cfu.constprop.0+0x5c>
}
     488:	01c12403          	lw	s0,28(sp)
     48c:	01812483          	lw	s1,24(sp)
     490:	01412903          	lw	s2,20(sp)
     494:	01012983          	lw	s3,16(sp)
     498:	00c12a03          	lw	s4,12(sp)
     49c:	00812a83          	lw	s5,8(sp)
     4a0:	02010113          	addi	sp,sp,32
     4a4:	00008067          	ret

000004a8 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4a8:	00052603          	lw	a2,0(a0)
     4ac:	00196737          	lui	a4,0x196
     4b0:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18660d>
     4b4:	02e60633          	mul	a2,a2,a4
     4b8:	3c6ef7b7          	lui	a5,0x3c6ef
     4bc:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4c0:	80001337          	lui	t1,0x80001
     4c4:	4f830313          	addi	t1,t1,1272 # 800014f8 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     4c8:	40000e37          	lui	t3,0x40000
     4cc:	fffe0693          	addi	a3,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     4d0:	800018b7          	lui	a7,0x80001
     4d4:	4ec88893          	addi	a7,a7,1260 # 800014ec <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4d8:	80001837          	lui	a6,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4dc:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4e0:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4e4:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4e8:	80058613          	addi	a2,a1,-2048
     4ec:	00c32023          	sw	a2,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4f0:	00052603          	lw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4f4:	4e080813          	addi	a6,a6,1248 # 800014e0 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4f8:	02e60633          	mul	a2,a2,a4
     4fc:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     500:	00d675b3          	and	a1,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     504:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     508:	01c5e633          	or	a2,a1,t3
     50c:	00c8a023          	sw	a2,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     510:	00052603          	lw	a2,0(a0)
     514:	02e60633          	mul	a2,a2,a4
     518:	00f60633          	add	a2,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     51c:	01865593          	srli	a1,a2,0x18
     520:	0075f593          	andi	a1,a1,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     524:	00c52023          	sw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     528:	00558613          	addi	a2,a1,5
     52c:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     530:	00052603          	lw	a2,0(a0)
     534:	02e60633          	mul	a2,a2,a4
     538:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     53c:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     540:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     544:	80058613          	addi	a2,a1,-2048
     548:	00c32223          	sw	a2,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     54c:	00052603          	lw	a2,0(a0)
     550:	02e60633          	mul	a2,a2,a4
     554:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     558:	00d676b3          	and	a3,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     55c:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     560:	01c6e6b3          	or	a3,a3,t3
     564:	00d8a223          	sw	a3,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     568:	00052683          	lw	a3,0(a0)
     56c:	02e68733          	mul	a4,a3,a4
     570:	00f707b3          	add	a5,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     574:	0187d713          	srli	a4,a5,0x18
     578:	00777713          	andi	a4,a4,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     57c:	00f52023          	sw	a5,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     580:	00570793          	addi	a5,a4,5
     584:	00f82223          	sw	a5,4(a6)
}
     588:	00008067          	ret

0000058c <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     58c:	800016b7          	lui	a3,0x80001
     590:	4f868693          	addi	a3,a3,1272 # 800014f8 <q_bias>
     594:	0006a783          	lw	a5,0(a3)
     598:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     59c:	80001737          	lui	a4,0x80001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     5a0:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5a4:	4ec70713          	addi	a4,a4,1260 # 800014ec <q_mult>
     5a8:	00072783          	lw	a5,0(a4)
     5ac:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5b0:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5b4:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5b8:	800017b7          	lui	a5,0x80001
     5bc:	4e078793          	addi	a5,a5,1248 # 800014e0 <q_shift>
     5c0:	0007ae03          	lw	t3,0(a5)
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     5c4:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5c8:	41c00e33          	neg	t3,t3
     5cc:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     5d0:	0046ae03          	lw	t3,4(a3)
     5d4:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5d8:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     5dc:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5e0:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5e4:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     5e8:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     5ec:	0047a783          	lw	a5,4(a5)
     5f0:	40f00e33          	neg	t3,a5
     5f4:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     5f8:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     5fc:	007f0737          	lui	a4,0x7f0
     600:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     604:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     608:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     60c:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     610:	00001737          	lui	a4,0x1
     614:	12c7a623          	sw	a2,300(a5)
     618:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1c4>
     61c:	0080006f          	j	624 <preact_relu_dmem_min.constprop.0.isra.0+0x98>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     620:	00070a63          	beqz	a4,634 <preact_relu_dmem_min.constprop.0.isra.0+0xa8>
        status = regs[REG_VDMEM_CTRL];
     624:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     628:	fff70713          	addi	a4,a4,-1
     62c:	0017f793          	andi	a5,a5,1
     630:	fe0788e3          	beqz	a5,620 <preact_relu_dmem_min.constprop.0.isra.0+0x94>
    __asm__ volatile ("fence" ::: "memory");
     634:	0ff0000f          	fence
}
     638:	00008067          	ret

0000063c <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     63c:	f9010113          	addi	sp,sp,-112
     640:	06112623          	sw	ra,108(sp)
     644:	06812423          	sw	s0,104(sp)
     648:	06912223          	sw	s1,100(sp)
     64c:	07212023          	sw	s2,96(sp)
     650:	05312e23          	sw	s3,92(sp)
     654:	05412c23          	sw	s4,88(sp)
     658:	05512a23          	sw	s5,84(sp)
     65c:	05612823          	sw	s6,80(sp)
     660:	05712623          	sw	s7,76(sp)
     664:	05812423          	sw	s8,72(sp)
     668:	05912223          	sw	s9,68(sp)
     66c:	05a12023          	sw	s10,64(sp)
     670:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     674:	6ec010ef          	jal	1d60 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     678:	000055b7          	lui	a1,0x5
     67c:	00000613          	li	a2,0
     680:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x21f0>
     684:	fff50537          	lui	a0,0xfff50
     688:	78c010ef          	jal	1e14 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     68c:	00100793          	li	a5,1
     690:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     694:	80004737          	lui	a4,0x80004
     698:	00001637          	lui	a2,0x1
     69c:	11470693          	addi	a3,a4,276 # 80004114 <buf0>
     6a0:	80160613          	addi	a2,a2,-2047 # 801 <main+0x1c5>
     6a4:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6a8:	00196537          	lui	a0,0x196
     6ac:	3c6ef5b7          	lui	a1,0x3c6ef
     6b0:	00c68633          	add	a2,a3,a2
     6b4:	11470713          	addi	a4,a4,276
     6b8:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     6bc:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     6c0:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     6c4:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     6c8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6cc:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     6d0:	0187d693          	srli	a3,a5,0x18
     6d4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     6d8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     6dc:	fee614e3          	bne	a2,a4,6c4 <main+0x88>
     6e0:	80000737          	lui	a4,0x80000
     6e4:	41470c13          	addi	s8,a4,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6e8:	001965b7          	lui	a1,0x196
     6ec:	3c6ef637          	lui	a2,0x3c6ef
     6f0:	020c0513          	addi	a0,s8,32
    for (uint32_t i = 0; i < count; ++i)
     6f4:	41470713          	addi	a4,a4,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6f8:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     6fc:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     700:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     704:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     708:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     70c:	0187d693          	srli	a3,a5,0x18
     710:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     714:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     718:	fee514e3          	bne	a0,a4,700 <main+0xc4>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     71c:	02c10513          	addi	a0,sp,44
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     720:	80001937          	lui	s2,0x80001
     724:	800014b7          	lui	s1,0x80001
     728:	80001437          	lui	s0,0x80001
     72c:	02f12623          	sw	a5,44(sp)
     730:	4f890b93          	addi	s7,s2,1272 # 800014f8 <q_bias>
        fill_qparams(2U, &rng);
     734:	d75ff0ef          	jal	4a8 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     738:	4ec48b13          	addi	s6,s1,1260 # 800014ec <q_mult>
     73c:	4e040a93          	addi	s5,s0,1248 # 800014e0 <q_shift>
     740:	004bae03          	lw	t3,4(s7)
     744:	4ec4a303          	lw	t1,1260(s1)
     748:	004b2803          	lw	a6,4(s6)
     74c:	4e042503          	lw	a0,1248(s0)
     750:	004aa683          	lw	a3,4(s5)
     754:	4f892e83          	lw	t4,1272(s2)
     758:	80000cb7          	lui	s9,0x80000
     75c:	02c12783          	lw	a5,44(sp)
     760:	000c8713          	mv	a4,s9
     764:	000c8993          	mv	s3,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     768:	001965b7          	lui	a1,0x196
     76c:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     770:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     774:	01c72223          	sw	t3,4(a4)
     778:	00672623          	sw	t1,12(a4)
     77c:	01072823          	sw	a6,16(a4)
     780:	00a72c23          	sw	a0,24(a4)
     784:	01dca023          	sw	t4,0(s9) # 80000000 <min_qparams.0>
     788:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     78c:	080c0513          	addi	a0,s8,128
     790:	04898e13          	addi	t3,s3,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     794:	000c8a13          	mv	s4,s9
     798:	000c8813          	mv	a6,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     79c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     7a0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7a4:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     7a8:	fc050713          	addi	a4,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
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
     7c4:	fee514e3          	bne	a0,a4,7ac <main+0x170>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7c8:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     7cc:	02480813          	addi	a6,a6,36
     7d0:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7d4:	00c787b3          	add	a5,a5,a2
     7d8:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     7dc:	0147d793          	srli	a5,a5,0x14
     7e0:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7e4:	00f82023          	sw	a5,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7e8:	00c70733          	add	a4,a4,a2
     7ec:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7f0:	00677733          	and	a4,a4,t1
     7f4:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7f8:	00e82623          	sw	a4,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7fc:	00c787b3          	add	a5,a5,a2
     800:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     804:	0187d793          	srli	a5,a5,0x18
     808:	0077f793          	andi	a5,a5,7
     80c:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     810:	00f82c23          	sw	a5,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     814:	00c707b3          	add	a5,a4,a2
     818:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     81c:	0147d793          	srli	a5,a5,0x14
     820:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     824:	00f82223          	sw	a5,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     828:	00c70733          	add	a4,a4,a2
     82c:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     830:	00677733          	and	a4,a4,t1
     834:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     838:	00e82823          	sw	a4,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     83c:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     840:	0187d713          	srli	a4,a5,0x18
     844:	00777713          	andi	a4,a4,7
     848:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     84c:	00e82e23          	sw	a4,28(a6)
        for (uint32_t k = 0; k < 2U; ++k) {
     850:	f50e1ce3          	bne	t3,a6,7a8 <main+0x16c>
     854:	100c0c13          	addi	s8,s8,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     858:	001966b7          	lui	a3,0x196
     85c:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     860:	40000fb7          	lui	t6,0x40000
     864:	80000f37          	lui	t5,0x80000
        for (uint32_t k = 0; k < 2U; ++k) {
     868:	00300093          	li	ra,3
     86c:	01812423          	sw	s8,8(sp)
     870:	000c0593          	mv	a1,s8
     874:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     878:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     87c:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     880:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     884:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     888:	01300d93          	li	s11,19
     88c:	00008c13          	mv	s8,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     890:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     894:	00058513          	mv	a0,a1
     898:	000f0393          	mv	t2,t5
     89c:	00200093          	li	ra,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8a0:	00e787b3          	add	a5,a5,a4
     8a4:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8a8:	0147d793          	srli	a5,a5,0x14
     8ac:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8b0:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8b4:	00e60633          	add	a2,a2,a4
     8b8:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8bc:	00567633          	and	a2,a2,t0
     8c0:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8c4:	00cf2623          	sw	a2,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8c8:	00e787b3          	add	a5,a5,a4
     8cc:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8d0:	0187d793          	srli	a5,a5,0x18
     8d4:	0077f793          	andi	a5,a5,7
     8d8:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8dc:	00ff2c23          	sw	a5,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8e0:	00e607b3          	add	a5,a2,a4
     8e4:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8e8:	0147d793          	srli	a5,a5,0x14
     8ec:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8f0:	00ff2223          	sw	a5,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8f4:	00e60633          	add	a2,a2,a4
     8f8:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8fc:	00567633          	and	a2,a2,t0
     900:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     904:	00cf2823          	sw	a2,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     908:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     90c:	0187d613          	srli	a2,a5,0x18
     910:	00767613          	andi	a2,a2,7
     914:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     918:	00cf2e23          	sw	a2,28(t5)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     91c:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     920:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     924:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     928:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     92c:	0187d813          	srli	a6,a5,0x18
     930:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     934:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     938:	fec514e3          	bne	a0,a2,920 <main+0x2e4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     93c:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     940:	02438393          	addi	t2,t2,36
     944:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     948:	00ee0e33          	add	t3,t3,a4
     94c:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     950:	014e5e13          	srli	t3,t3,0x14
     954:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     958:	01c3a023          	sw	t3,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     95c:	00e30333          	add	t1,t1,a4
     960:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     964:	00537333          	and	t1,t1,t0
     968:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     96c:	0063a623          	sw	t1,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     970:	00e787b3          	add	a5,a5,a4
     974:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     978:	0187d613          	srli	a2,a5,0x18
     97c:	00767613          	andi	a2,a2,7
     980:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     984:	00c3ac23          	sw	a2,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     988:	00e888b3          	add	a7,a7,a4
     98c:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     990:	0148d893          	srli	a7,a7,0x14
     994:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     998:	0113a223          	sw	a7,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     99c:	00e80833          	add	a6,a6,a4
     9a0:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9a4:	00587833          	and	a6,a6,t0
     9a8:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9ac:	0103a823          	sw	a6,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b0:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     9b4:	0187de93          	srli	t4,a5,0x18
     9b8:	007efe93          	andi	t4,t4,7
     9bc:	005e8e93          	addi	t4,t4,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9c0:	01d3ae23          	sw	t4,28(t2)
            for (uint32_t k = 0; k < 2U; ++k) {
     9c4:	01a08663          	beq	ra,s10,9d0 <main+0x394>
     9c8:	00100093          	li	ra,1
     9cc:	f51ff06f          	j	91c <main+0x2e0>
     9d0:	002c0c13          	addi	s8,s8,2
        for (uint32_t b = 0; b < 8U; ++b) {
     9d4:	06cf0f13          	addi	t5,t5,108
     9d8:	08058593          	addi	a1,a1,128
     9dc:	ebbc1ae3          	bne	s8,s11,890 <main+0x254>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     9e0:	02c10513          	addi	a0,sp,44
     9e4:	01cba023          	sw	t3,0(s7)
     9e8:	006b2023          	sw	t1,0(s6)
     9ec:	00caa023          	sw	a2,0(s5)
     9f0:	011ba223          	sw	a7,4(s7)
     9f4:	010b2223          	sw	a6,4(s6)
     9f8:	02f12623          	sw	a5,44(sp)
     9fc:	01daa223          	sw	t4,4(s5)
     a00:	aa9ff0ef          	jal	4a8 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a04:	004aa683          	lw	a3,4(s5)
     a08:	004bae03          	lw	t3,4(s7)
     a0c:	4ec4a303          	lw	t1,1260(s1)
     a10:	004b2883          	lw	a7,4(s6)
     a14:	4e042803          	lw	a6,1248(s0)
     a18:	4f892e83          	lw	t4,1272(s2)
     a1c:	80001737          	lui	a4,0x80001
     a20:	00001537          	lui	a0,0x1
     a24:	02c12783          	lw	a5,44(sp)
     a28:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x5ca>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a2c:	00196637          	lui	a2,0x196
     a30:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a34:	3eda2423          	sw	a3,1000(s4)
     a38:	50470693          	addi	a3,a4,1284 # 80001504 <w_buf>
     a3c:	3dda2623          	sw	t4,972(s4)
     a40:	3dca2823          	sw	t3,976(s4)
     a44:	3c6a2c23          	sw	t1,984(s4)
     a48:	3d1a2e23          	sw	a7,988(s4)
     a4c:	3f0a2223          	sw	a6,996(s4)
     a50:	00a68533          	add	a0,a3,a0
     a54:	50470713          	addi	a4,a4,1284
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a58:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     a5c:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     a60:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     a64:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a68:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a6c:	0187d693          	srli	a3,a5,0x18
     a70:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     a74:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     a78:	fee514e3          	bne	a0,a4,a60 <main+0x424>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a7c:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a80:	40000737          	lui	a4,0x40000
     a84:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a88:	00b787b3          	add	a5,a5,a1
     a8c:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a90:	0147d793          	srli	a5,a5,0x14
     a94:	80078793          	addi	a5,a5,-2048
     a98:	00fba023          	sw	a5,0(s7)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a9c:	3efa2823          	sw	a5,1008(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aa0:	00b50533          	add	a0,a0,a1
     aa4:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     aa8:	00d57533          	and	a0,a0,a3
     aac:	00e56533          	or	a0,a0,a4
     ab0:	00ab2023          	sw	a0,0(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ab4:	3eaa2e23          	sw	a0,1020(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ab8:	00b787b3          	add	a5,a5,a1
     abc:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ac0:	0187d793          	srli	a5,a5,0x18
     ac4:	0077f793          	andi	a5,a5,7
     ac8:	00578793          	addi	a5,a5,5
     acc:	00faa023          	sw	a5,0(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ad0:	40fa2423          	sw	a5,1032(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ad4:	00b507b3          	add	a5,a0,a1
     ad8:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     adc:	0147d793          	srli	a5,a5,0x14
     ae0:	80078793          	addi	a5,a5,-2048
     ae4:	00fba223          	sw	a5,4(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ae8:	3efa2a23          	sw	a5,1012(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aec:	00b50533          	add	a0,a0,a1
     af0:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     af4:	00d57533          	and	a0,a0,a3
     af8:	00e56533          	or	a0,a0,a4
     afc:	00ab2223          	sw	a0,4(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b00:	40aa2023          	sw	a0,1024(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b04:	00b787b3          	add	a5,a5,a1
     b08:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b0c:	0187d793          	srli	a5,a5,0x18
     b10:	0077f793          	andi	a5,a5,7
     b14:	00578793          	addi	a5,a5,5
     b18:	00faa223          	sw	a5,4(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b1c:	40fa2623          	sw	a5,1036(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b20:	00b507b3          	add	a5,a0,a1
     b24:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b28:	0147d793          	srli	a5,a5,0x14
     b2c:	80078793          	addi	a5,a5,-2048
     b30:	00fba423          	sw	a5,8(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b34:	3efa2c23          	sw	a5,1016(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b38:	00b50533          	add	a0,a0,a1
     b3c:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b40:	00d57533          	and	a0,a0,a3
     b44:	00e56733          	or	a4,a0,a4
     b48:	00eb2423          	sw	a4,8(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b4c:	40ea2223          	sw	a4,1028(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b50:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b54:	0187d713          	srli	a4,a5,0x18
     b58:	00777713          	andi	a4,a4,7
     b5c:	00570713          	addi	a4,a4,5
     b60:	00eaa423          	sw	a4,8(s5)
    for (uint32_t c = 0; c < ch; ++c) {
     b64:	02f12623          	sw	a5,44(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     b68:	40ea2823          	sw	a4,1040(s4)
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b6c:	00000793          	li	a5,0
     b70:	fff00713          	li	a4,-1
     b74:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b78:	50079e63          	bnez	a5,1094 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b7c:	80808737          	lui	a4,0x80808
     b80:	08070713          	addi	a4,a4,128 # 80808080 <__crt0_stack_top+0x7f8080>
     b84:	00e7068b          	.insn	4, 0x00e7068b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b88:	000107b7          	lui	a5,0x10
     b8c:	50f69463          	bne	a3,a5,1094 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b90:	7f7f87b7          	lui	a5,0x7f7f8
     b94:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
     b98:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b9c:	ffff0737          	lui	a4,0xffff0
     ba0:	20070713          	addi	a4,a4,512 # ffff0200 <__crt0_stack_top+0x7ffe0200>
     ba4:	4ee79863          	bne	a5,a4,1094 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     ba8:	040407b7          	lui	a5,0x4040
     bac:	03ff0737          	lui	a4,0x3ff0
     bb0:	e0178793          	addi	a5,a5,-511 # 403fe01 <__neorv32_ram_size+0x402fe01>
     bb4:	10270713          	addi	a4,a4,258 # 3ff0102 <__neorv32_ram_size+0x3fe0102>
     bb8:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     bbc:	00900713          	li	a4,9
     bc0:	4ce79a63          	bne	a5,a4,1094 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     bc4:	817f87b7          	lui	a5,0x817f8
     bc8:	01ff0737          	lui	a4,0x1ff0
     bcc:	00178793          	addi	a5,a5,1 # 817f8001 <__crt0_stack_top+0x17e8001>
     bd0:	28070713          	addi	a4,a4,640 # 1ff0280 <__neorv32_ram_size+0x1fe0280>
     bd4:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     bd8:	d8200713          	li	a4,-638
     bdc:	4ae79c63          	bne	a5,a4,1094 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     be0:	ff0107b7          	lui	a5,0xff010
     be4:	7f010737          	lui	a4,0x7f010
     be8:	20378793          	addi	a5,a5,515 # ff010203 <__crt0_stack_top+0x7f000203>
     bec:	f0270713          	addi	a4,a4,-254 # 7f00ff02 <__neorv32_ram_size+0x7effff02>
     bf0:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     bf4:	f8500713          	li	a4,-123
     bf8:	48e79e63          	bne	a5,a4,1094 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     bfc:	800107b7          	lui	a5,0x80010
     c00:	00d7878b          	.insn	4, 0x00d7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c04:	00100713          	li	a4,1
     c08:	48e79663          	bne	a5,a4,1094 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     c0c:	fe0307b7          	lui	a5,0xfe030
     c10:	01020737          	lui	a4,0x1020
     c14:	58178793          	addi	a5,a5,1409 # fe030581 <__crt0_stack_top+0x7e020581>
     c18:	30470713          	addi	a4,a4,772 # 1020304 <__neorv32_ram_size+0x1010304>
     c1c:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c20:	e1700713          	li	a4,-489
     c24:	46e79863          	bne	a5,a4,1094 <main+0xa58>
        ++qi;
    }

#ifdef AFIB_DENSE_CFU
    const unsigned cfu_vectors = cfu_self_test();
    if (cfu_vectors == 0U) {
     c28:	800017b7          	lui	a5,0x80001
    for (uint32_t c = 0; c < 3U; ++c) {
     c2c:	00001337          	lui	t1,0x1
     c30:	80001837          	lui	a6,0x80001
     c34:	50478793          	addi	a5,a5,1284 # 80001504 <w_buf>
     c38:	8d480813          	addi	a6,a6,-1836 # 800008d4 <dense_w_packed>
     c3c:	40278513          	addi	a0,a5,1026
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     c40:	00300893          	li	a7,3
    for (uint32_t c = 0; c < 3U; ++c) {
     c44:	c0930313          	addi	t1,t1,-1015 # c09 <main+0x5cd>
                    packed |= (uint32_t)(uint8_t)wc[base + b] << (8U * b);
     c48:	bff54583          	lbu	a1,-1025(a0)
     c4c:	bfe54783          	lbu	a5,-1026(a0)
     c50:	c0050713          	addi	a4,a0,-1024
     c54:	00859593          	slli	a1,a1,0x8
     c58:	00f5e5b3          	or	a1,a1,a5
     c5c:	00080e13          	mv	t3,a6
     c60:	00074783          	lbu	a5,0(a4)
     c64:	00174603          	lbu	a2,1(a4)
     c68:	00374683          	lbu	a3,3(a4)
     c6c:	01079793          	slli	a5,a5,0x10
     c70:	01861613          	slli	a2,a2,0x18
     c74:	00274e83          	lbu	t4,2(a4)
     c78:	00c7e7b3          	or	a5,a5,a2
     c7c:	00b7e7b3          	or	a5,a5,a1
            dense_w_packed[c][wi] = packed;
     c80:	00fe2023          	sw	a5,0(t3)
                if (base + b < flat_len)
     c84:	00470713          	addi	a4,a4,4
                    packed |= (uint32_t)(uint8_t)wc[base + b] << (8U * b);
     c88:	00869793          	slli	a5,a3,0x8
     c8c:	01d7e5b3          	or	a1,a5,t4
                if (base + b < flat_len)
     c90:	004e0e13          	addi	t3,t3,4
     c94:	fca716e3          	bne	a4,a0,c60 <main+0x624>
            dense_w_packed[c][wi] = packed;
     c98:	40b82023          	sw	a1,1024(a6)
    for (uint32_t c = 0; c < 3U; ++c) {
     c9c:	40288893          	addi	a7,a7,1026
     ca0:	40480813          	addi	a6,a6,1028
     ca4:	40270513          	addi	a0,a4,1026
     ca8:	fa6890e3          	bne	a7,t1,c48 <main+0x60c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     cac:	b0002c73          	csrr	s8,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     cb0:	004a2e83          	lw	t4,4(s4)
     cb4:	00ca2e03          	lw	t3,12(s4)
     cb8:	010a2303          	lw	t1,16(s4)
     cbc:	018a2883          	lw	a7,24(s4)
     cc0:	01ca2f83          	lw	t6,28(s4)
     cc4:	000caf03          	lw	t5,0(s9)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     cc8:	80003db7          	lui	s11,0x80003
     ccc:	000016b7          	lui	a3,0x1
     cd0:	800005b7          	lui	a1,0x80000
     cd4:	80004537          	lui	a0,0x80004
     cd8:	00000813          	li	a6,0
     cdc:	00100793          	li	a5,1
     ce0:	00100713          	li	a4,1
     ce4:	80168693          	addi	a3,a3,-2047 # 801 <main+0x1c5>
     ce8:	110d8613          	addi	a2,s11,272 # 80003110 <buf1>
     cec:	41458593          	addi	a1,a1,1044 # 80000414 <min_conv_w.1>
     cf0:	11450513          	addi	a0,a0,276 # 80004114 <buf0>
    LOAD_MIN_QP(qi, 2U); ++qi;
     cf4:	4fe92c23          	sw	t5,1272(s2)
     cf8:	01dba223          	sw	t4,4(s7)
     cfc:	4fc4a623          	sw	t3,1260(s1)
     d00:	006b2223          	sw	t1,4(s6)
     d04:	4f142023          	sw	a7,1248(s0)
     d08:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     d0c:	cd8ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     d10:	68051063          	bnez	a0,1390 <main+0xd54>
    __asm__ volatile ("fence" ::: "memory");
     d14:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     d18:	f00007b7          	lui	a5,0xf0000
     d1c:	110d8c93          	addi	s9,s11,272
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     d20:	80002d37          	lui	s10,0x80002
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     d24:	1397a023          	sw	s9,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     d28:	10cd0713          	addi	a4,s10,268 # 8000210c <buf_skip>
     d2c:	00e12823          	sw	a4,16(sp)
    regs[REG_VDMEM_CTRL] = ctrl;
     d30:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     d34:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     d38:	10a68693          	addi	a3,a3,266 # 8010a <__neorv32_ram_size+0x7010a>
     d3c:	00001737          	lui	a4,0x1
     d40:	12d7a623          	sw	a3,300(a5)
     d44:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1c4>
        status = regs[REG_VDMEM_CTRL];
     d48:	f00006b7          	lui	a3,0xf0000
     d4c:	0080006f          	j	d54 <main+0x718>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d50:	00070a63          	beqz	a4,d64 <main+0x728>
        status = regs[REG_VDMEM_CTRL];
     d54:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d58:	fff70713          	addi	a4,a4,-1
     d5c:	0017f793          	andi	a5,a5,1
     d60:	fe0788e3          	beqz	a5,d50 <main+0x714>
    __asm__ volatile ("fence" ::: "memory");
     d64:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     d68:	028a2e03          	lw	t3,40(s4)
     d6c:	030a2303          	lw	t1,48(s4)
     d70:	034a2883          	lw	a7,52(s4)
     d74:	03ca2f03          	lw	t5,60(s4)
     d78:	040a2f83          	lw	t6,64(s4)
     d7c:	024a2e83          	lw	t4,36(s4)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d80:	000016b7          	lui	a3,0x1
     d84:	80004d37          	lui	s10,0x80004
     d88:	800005b7          	lui	a1,0x80000
     d8c:	00000813          	li	a6,0
     d90:	00100793          	li	a5,1
     d94:	00200713          	li	a4,2
     d98:	80168693          	addi	a3,a3,-2047 # 801 <main+0x1c5>
     d9c:	114d0613          	addi	a2,s10,276 # 80004114 <buf0>
     da0:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     da4:	110d8513          	addi	a0,s11,272
    LOAD_MIN_QP(qi, 2U); ++qi;
     da8:	4fd92c23          	sw	t4,1272(s2)
     dac:	01cba223          	sw	t3,4(s7)
     db0:	4e64a623          	sw	t1,1260(s1)
     db4:	011b2223          	sw	a7,4(s6)
     db8:	4fe42023          	sw	t5,1248(s0)
     dbc:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     dc0:	c24ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     dc4:	2e051063          	bnez	a0,10a4 <main+0xa68>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     dc8:	04ca2e03          	lw	t3,76(s4)
     dcc:	054a2303          	lw	t1,84(s4)
     dd0:	058a2883          	lw	a7,88(s4)
     dd4:	060a2f03          	lw	t5,96(s4)
     dd8:	064a2f83          	lw	t6,100(s4)
     ddc:	048a2e83          	lw	t4,72(s4)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     de0:	000016b7          	lui	a3,0x1
     de4:	f8000813          	li	a6,-128
     de8:	00200793          	li	a5,2
     dec:	00200713          	li	a4,2
     df0:	80168693          	addi	a3,a3,-2047 # 801 <main+0x1c5>
     df4:	110d8613          	addi	a2,s11,272
     df8:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
     dfc:	114d0513          	addi	a0,s10,276
    LOAD_MIN_QP(qi, 2U); ++qi;
     e00:	4fd92c23          	sw	t4,1272(s2)
     e04:	01cba223          	sw	t3,4(s7)
     e08:	4e64a623          	sw	t1,1260(s1)
     e0c:	011b2223          	sw	a7,4(s6)
     e10:	4fe42023          	sw	t5,1248(s0)
     e14:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     e18:	bccff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     e1c:	28051463          	bnez	a0,10a4 <main+0xa68>
    __asm__ volatile ("fence" ::: "memory");
     e20:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     e24:	01012703          	lw	a4,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     e28:	f00007b7          	lui	a5,0xf0000
     e2c:	1397a023          	sw	s9,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     e30:	12e7a223          	sw	a4,292(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     e34:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     e38:	114d0713          	addi	a4,s10,276
     e3c:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     e40:	20168693          	addi	a3,a3,513 # 80201 <__neorv32_ram_size+0x70201>
     e44:	00001737          	lui	a4,0x1
     e48:	12d7a623          	sw	a3,300(a5)
     e4c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1c4>
        status = regs[REG_VDMEM_CTRL];
     e50:	f00006b7          	lui	a3,0xf0000
     e54:	0080006f          	j	e5c <main+0x820>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e58:	00070a63          	beqz	a4,e6c <main+0x830>
        status = regs[REG_VDMEM_CTRL];
     e5c:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e60:	fff70713          	addi	a4,a4,-1
     e64:	0017f793          	andi	a5,a5,1
     e68:	fe0788e3          	beqz	a5,e58 <main+0x81c>
    __asm__ volatile ("fence" ::: "memory");
     e6c:	0ff0000f          	fence
     e70:	00300793          	li	a5,3
     e74:	00f12623          	sw	a5,12(sp)
     e78:	800047b7          	lui	a5,0x80004
     e7c:	11478d13          	addi	s10,a5,276 # 80004114 <buf0>
    regs[REG_VDMEM_CTRL] = ctrl;
     e80:	00040637          	lui	a2,0x40
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e84:	000d0713          	mv	a4,s10
    regs[REG_VDMEM_CTRL] = ctrl;
     e88:	20160613          	addi	a2,a2,513 # 40201 <__neorv32_ram_size+0x30201>
     e8c:	00098d13          	mv	s10,s3
    __asm__ volatile ("fence" ::: "memory");
     e90:	40100693          	li	a3,1025
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e94:	00800793          	li	a5,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     e98:	f0000db7          	lui	s11,0xf0000
     e9c:	01812e23          	sw	s8,28(sp)
     ea0:	00c12c23          	sw	a2,24(sp)
     ea4:	00070993          	mv	s3,a4
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     ea8:	00869713          	slli	a4,a3,0x8
     eac:	00f76c33          	or	s8,a4,a5
     eb0:	002c6793          	ori	a5,s8,2
    __asm__ volatile ("fence" ::: "memory");
     eb4:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     eb8:	01012703          	lw	a4,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     ebc:	133da023          	sw	s3,288(s11) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     ec0:	12eda423          	sw	a4,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     ec4:	00001737          	lui	a4,0x1
     ec8:	12fda623          	sw	a5,300(s11)
     ecc:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1c4>
     ed0:	0080006f          	j	ed8 <main+0x89c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ed4:	00070a63          	beqz	a4,ee8 <main+0x8ac>
        status = regs[REG_VDMEM_CTRL];
     ed8:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     edc:	fff70713          	addi	a4,a4,-1
     ee0:	0017f793          	andi	a5,a5,1
     ee4:	fe0788e3          	beqz	a5,ed4 <main+0x898>
    __asm__ volatile ("fence" ::: "memory");
     ee8:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     eec:	06cd2f03          	lw	t5,108(s10)
     ef0:	070d2e83          	lw	t4,112(s10)
     ef4:	078d2e03          	lw	t3,120(s10)
     ef8:	07cd2803          	lw	a6,124(s10)
     efc:	084d2703          	lw	a4,132(s10)
     f00:	088d2783          	lw	a5,136(s10)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     f04:	00068613          	mv	a2,a3
     f08:	000c8593          	mv	a1,s9
     f0c:	00098513          	mv	a0,s3
     f10:	00d12a23          	sw	a3,20(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f14:	4fe92c23          	sw	t5,1272(s2)
     f18:	01dba223          	sw	t4,4(s7)
     f1c:	4fc4a623          	sw	t3,1260(s1)
     f20:	010b2223          	sw	a6,4(s6)
     f24:	4ee42023          	sw	a4,1248(s0)
     f28:	00faa223          	sw	a5,4(s5)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     f2c:	e60ff0ef          	jal	58c <preact_relu_dmem_min.constprop.0.isra.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     f30:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f34:	090d2383          	lw	t2,144(s10)
     f38:	094d2283          	lw	t0,148(s10)
     f3c:	09cd2f83          	lw	t6,156(s10)
     f40:	0a0d2f03          	lw	t5,160(s10)
     f44:	0a8d2e83          	lw	t4,168(s10)
     f48:	0acd2e03          	lw	t3,172(s10)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     f4c:	01412683          	lw	a3,20(sp)
     f50:	00000813          	li	a6,0
     f54:	00100793          	li	a5,1
     f58:	00200713          	li	a4,2
     f5c:	00098613          	mv	a2,s3
     f60:	fc058593          	addi	a1,a1,-64
     f64:	000c8513          	mv	a0,s9
        LOAD_MIN_QP(qi, 2U); ++qi;
     f68:	4e792c23          	sw	t2,1272(s2)
     f6c:	005ba223          	sw	t0,4(s7)
     f70:	4ff4a623          	sw	t6,1260(s1)
     f74:	01eb2223          	sw	t5,4(s6)
     f78:	4fd42023          	sw	t4,1248(s0)
     f7c:	01caa223          	sw	t3,4(s5)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     f80:	a64ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     f84:	12051063          	bnez	a0,10a4 <main+0xa68>
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
     f88:	00c12883          	lw	a7,12(sp)
     f8c:	0b4d2383          	lw	t2,180(s10)
     f90:	0b8d2283          	lw	t0,184(s10)
     f94:	0c0d2f83          	lw	t6,192(s10)
     f98:	0c4d2f03          	lw	t5,196(s10)
     f9c:	0ccd2e83          	lw	t4,204(s10)
     fa0:	0d0d2e03          	lw	t3,208(s10)
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
#else
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     fa4:	01412683          	lw	a3,20(sp)
     fa8:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     fac:	00388893          	addi	a7,a7,3
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     fb0:	f8000813          	li	a6,-128
     fb4:	00100793          	li	a5,1
     fb8:	00200713          	li	a4,2
     fbc:	000c8613          	mv	a2,s9
     fc0:	00098513          	mv	a0,s3
        LOAD_MIN_QP(qi, 2U); ++qi;
     fc4:	4e792c23          	sw	t2,1272(s2)
     fc8:	005ba223          	sw	t0,4(s7)
     fcc:	4ff4a623          	sw	t6,1260(s1)
     fd0:	01eb2223          	sw	t5,4(s6)
     fd4:	4fd42023          	sw	t4,1248(s0)
     fd8:	01caa223          	sw	t3,4(s5)
     fdc:	01112623          	sw	a7,12(sp)
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     fe0:	a04ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     fe4:	0c051063          	bnez	a0,10a4 <main+0xa68>
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     fe8:	003c6c13          	ori	s8,s8,3
    __asm__ volatile ("fence" ::: "memory");
     fec:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     ff0:	139da023          	sw	s9,288(s11)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     ff4:	133da423          	sw	s3,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     ff8:	00001737          	lui	a4,0x1
     ffc:	138da623          	sw	s8,300(s11)
    1000:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1c4>
    1004:	0080006f          	j	100c <main+0x9d0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1008:	00070a63          	beqz	a4,101c <main+0x9e0>
        status = regs[REG_VDMEM_CTRL];
    100c:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1010:	fff70713          	addi	a4,a4,-1
    1014:	0017f793          	andi	a5,a5,1
    1018:	fe0788e3          	beqz	a5,1008 <main+0x9cc>
    __asm__ volatile ("fence" ::: "memory");
    101c:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
    1020:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    1024:	01012783          	lw	a5,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
    1028:	133da023          	sw	s3,288(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    102c:	00001737          	lui	a4,0x1
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
    1030:	12fda223          	sw	a5,292(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    1034:	01812783          	lw	a5,24(sp)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
    1038:	139da423          	sw	s9,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
    103c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x1c4>
    1040:	12fda623          	sw	a5,300(s11)
    uint32_t polls = 0, status = 0;
    1044:	0080006f          	j	104c <main+0xa10>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1048:	00070a63          	beqz	a4,105c <main+0xa20>
        status = regs[REG_VDMEM_CTRL];
    104c:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
    1050:	fff70713          	addi	a4,a4,-1
    1054:	0017f793          	andi	a5,a5,1
    1058:	fe0788e3          	beqz	a5,1048 <main+0xa0c>
    __asm__ volatile ("fence" ::: "memory");
    105c:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
    1060:	00812703          	lw	a4,8(sp)
    1064:	01b00613          	li	a2,27
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
    1068:	00000793          	li	a5,0
    for (uint32_t b = 0; b < 8U; ++b) {
    106c:	08070713          	addi	a4,a4,128
    1070:	00e12423          	sw	a4,8(sp)
    1074:	00c12703          	lw	a4,12(sp)
    1078:	06cd0d13          	addi	s10,s10,108
    107c:	20100693          	li	a3,513
    1080:	06c70463          	beq	a4,a2,10e8 <main+0xaac>
    1084:	000c8713          	mv	a4,s9
    1088:	00098c93          	mv	s9,s3
    108c:	00070993          	mv	s3,a4
    1090:	e19ff06f          	j	ea8 <main+0x86c>
        LOG("AFIB_MIN_ERROR,CFU_SELFTEST\n");
    1094:	000025b7          	lui	a1,0x2
    1098:	35058593          	addi	a1,a1,848 # 2350 <__fini_array_end>
    109c:	fff50537          	lui	a0,0xfff50
    10a0:	1e8010ef          	jal	2288 <neorv32_uart_printf>
        return 1;
    10a4:	00100e13          	li	t3,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    10a8:	06c12083          	lw	ra,108(sp)
    10ac:	06812403          	lw	s0,104(sp)
    10b0:	06412483          	lw	s1,100(sp)
    10b4:	06012903          	lw	s2,96(sp)
    10b8:	05c12983          	lw	s3,92(sp)
    10bc:	05812a03          	lw	s4,88(sp)
    10c0:	05412a83          	lw	s5,84(sp)
    10c4:	05012b03          	lw	s6,80(sp)
    10c8:	04c12b83          	lw	s7,76(sp)
    10cc:	04812c03          	lw	s8,72(sp)
    10d0:	04412c83          	lw	s9,68(sp)
    10d4:	04012d03          	lw	s10,64(sp)
    10d8:	03c12d83          	lw	s11,60(sp)
    10dc:	000e0513          	mv	a0,t3
    10e0:	07010113          	addi	sp,sp,112
    10e4:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
    10e8:	3d0a2883          	lw	a7,976(s4)
    10ec:	3d8a2803          	lw	a6,984(s4)
    10f0:	3dca2683          	lw	a3,988(s4)
    10f4:	3e4a2703          	lw	a4,996(s4)
    10f8:	3e8a2783          	lw	a5,1000(s4)
    10fc:	3cca2e83          	lw	t4,972(s4)
    1100:	00a12423          	sw	a0,8(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    1104:	00098593          	mv	a1,s3
    1108:	000c8513          	mv	a0,s9
    110c:	20100613          	li	a2,513
    LOAD_MIN_QP(qi, 2U); ++qi;
    1110:	4fd92c23          	sw	t4,1272(s2)
    1114:	011ba223          	sw	a7,4(s7)
    1118:	4f04a623          	sw	a6,1260(s1)
    111c:	00db2223          	sw	a3,4(s6)
    1120:	4ee42023          	sw	a4,1248(s0)
    1124:	00faa223          	sw	a5,4(s5)
    1128:	01c12c03          	lw	s8,28(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    112c:	c60ff0ef          	jal	58c <preact_relu_dmem_min.constprop.0.isra.0>
    LOAD_MIN_QP(qi, 3U); ++qi;
    1130:	3f0a2f83          	lw	t6,1008(s4)
    1134:	3f4a2f03          	lw	t5,1012(s4)
    1138:	3f8a2e83          	lw	t4,1016(s4)
    113c:	3fca2883          	lw	a7,1020(s4)
    1140:	400a2803          	lw	a6,1024(s4)
    1144:	404a2603          	lw	a2,1028(s4)
    1148:	408a2683          	lw	a3,1032(s4)
    114c:	40ca2703          	lw	a4,1036(s4)
    1150:	410a2783          	lw	a5,1040(s4)
    dense_3_cfu(p_next->words, dense_w_packed, logits, 1026U);
    1154:	02010593          	addi	a1,sp,32
    1158:	00098513          	mv	a0,s3
    LOAD_MIN_QP(qi, 3U); ++qi;
    115c:	01fba023          	sw	t6,0(s7)
    1160:	01eba223          	sw	t5,4(s7)
    1164:	01dba423          	sw	t4,8(s7)
    1168:	011b2023          	sw	a7,0(s6)
    116c:	010b2223          	sw	a6,4(s6)
    1170:	00cb2423          	sw	a2,8(s6)
    1174:	00daa023          	sw	a3,0(s5)
    1178:	00eaa223          	sw	a4,4(s5)
    117c:	00faa423          	sw	a5,8(s5)
    LOAD_MIN_QP(qi, 2U); ++qi;
    1180:	00098d13          	mv	s10,s3
    dense_3_cfu(p_next->words, dense_w_packed, logits, 1026U);
    1184:	9b4ff0ef          	jal	338 <dense_3_cfu.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1188:	b00029f3          	csrr	s3,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    118c:	02014783          	lbu	a5,32(sp)
    1190:	811ca6b7          	lui	a3,0x811ca
    1194:	dc568693          	addi	a3,a3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1198:	01000737          	lui	a4,0x1000
    119c:	19370713          	addi	a4,a4,403 # 1000193 <__neorv32_ram_size+0xff0193>
    11a0:	00d7c7b3          	xor	a5,a5,a3
    11a4:	02e787b3          	mul	a5,a5,a4
    11a8:	02114683          	lbu	a3,33(sp)
    11ac:	02214a03          	lbu	s4,34(sp)
    const uint32_t total_cycles = t_end - t_start;
    11b0:	418989b3          	sub	s3,s3,s8
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    11b4:	00d7c7b3          	xor	a5,a5,a3
    11b8:	02e787b3          	mul	a5,a5,a4
    11bc:	00fa4a33          	xor	s4,s4,a5
    11c0:	02ea0a33          	mul	s4,s4,a4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11c4:	b00026f3          	csrr	a3,mcycle
    for (uint32_t c = 0; c < 3U; ++c) {
    11c8:	00812e03          	lw	t3,8(sp)
    11cc:	00001eb7          	lui	t4,0x1
    11d0:	02410893          	addi	a7,sp,36
    11d4:	4f890913          	addi	s2,s2,1272
    11d8:	4ec48493          	addi	s1,s1,1260
    11dc:	4e040413          	addi	s0,s0,1248
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11e0:	00000813          	li	a6,0
    11e4:	402d0513          	addi	a0,s10,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    11e8:	400002b7          	lui	t0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    11ec:	00100f93          	li	t6,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    11f0:	f8000f13          	li	t5,-128
    11f4:	07f00393          	li	t2,127
    for (uint32_t c = 0; c < 3U; ++c) {
    11f8:	c06e8e93          	addi	t4,t4,-1018 # c06 <main+0x5ca>
        for (uint32_t i = 0; i < flat_len; ++i)
    11fc:	800017b7          	lui	a5,0x80001
    1200:	50478793          	addi	a5,a5,1284 # 80001504 <w_buf>
    1204:	00f80633          	add	a2,a6,a5
        int32_t sum = 0;
    1208:	00000593          	li	a1,0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    120c:	000d0793          	mv	a5,s10
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1210:	00078703          	lb	a4,0(a5)
    1214:	00060303          	lb	t1,0(a2)
        for (uint32_t i = 0; i < flat_len; ++i)
    1218:	00178793          	addi	a5,a5,1
    121c:	00160613          	addi	a2,a2,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1220:	02670733          	mul	a4,a4,t1
    1224:	00e585b3          	add	a1,a1,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1228:	fef514e3          	bne	a0,a5,1210 <main+0xbd4>
    const int32_t corrected = raw + q_bias[ch];
    122c:	00092703          	lw	a4,0(s2)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1230:	0004a783          	lw	a5,0(s1)
    const uint32_t shift = q_shift[ch];
    1234:	00042303          	lw	t1,0(s0)
    const int32_t corrected = raw + q_bias[ch];
    1238:	00e585b3          	add	a1,a1,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    123c:	02f58733          	mul	a4,a1,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1240:	006f90b3          	sll	ra,t6,t1
    1244:	fff08093          	addi	ra,ra,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1248:	0010da93          	srli	s5,ra,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    124c:	f8000613          	li	a2,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1250:	02f595b3          	mulh	a1,a1,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1254:	005707b3          	add	a5,a4,t0
    1258:	00e7b733          	sltu	a4,a5,a4
    125c:	01f7d793          	srli	a5,a5,0x1f
    1260:	00b70733          	add	a4,a4,a1
    1264:	00171713          	slli	a4,a4,0x1
    1268:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    126c:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1270:	00f0f5b3          	and	a1,ra,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1274:	00ea8733          	add	a4,s5,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1278:	00b73733          	sltu	a4,a4,a1
    127c:	4067d7b3          	sra	a5,a5,t1
    1280:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1284:	01e7c863          	blt	a5,t5,1294 <main+0xc58>
    1288:	10f3ce63          	blt	t2,a5,13a4 <main+0xd68>
    128c:	01879613          	slli	a2,a5,0x18
    1290:	41865613          	srai	a2,a2,0x18
        out[c] = requant_sample(sum, c, -128);
    1294:	00c88023          	sb	a2,0(a7)
    for (uint32_t c = 0; c < 3U; ++c) {
    1298:	40280813          	addi	a6,a6,1026
    129c:	00188893          	addi	a7,a7,1
    12a0:	00490913          	addi	s2,s2,4
    12a4:	00448493          	addi	s1,s1,4
    12a8:	00440413          	addi	s0,s0,4
    12ac:	f5d818e3          	bne	a6,t4,11fc <main+0xbc0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12b0:	01c12423          	sw	t3,8(sp)
    12b4:	b0002473          	csrr	s0,mcycle
    const uint32_t dense_sw_cycles = cycle() - td0;
    12b8:	40d40433          	sub	s0,s0,a3
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12bc:	b0002b73          	csrr	s6,mcycle
    dense_3_cfu(p_next->words, dense_w_packed, dense_cfu_out, 1026U);
    12c0:	02810593          	addi	a1,sp,40
    12c4:	000d0513          	mv	a0,s10
    12c8:	870ff0ef          	jal	338 <dense_3_cfu.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12cc:	b00026f3          	csrr	a3,mcycle
        errors += a[i] != b[i];
    12d0:	02410583          	lb	a1,36(sp)
    12d4:	02510603          	lb	a2,37(sp)
    12d8:	02810703          	lb	a4,40(sp)
    12dc:	02910803          	lb	a6,41(sp)
    12e0:	02610783          	lb	a5,38(sp)
    12e4:	02a10503          	lb	a0,42(sp)
    12e8:	02010483          	lb	s1,32(sp)
    12ec:	02110903          	lb	s2,33(sp)
    12f0:	40b70733          	sub	a4,a4,a1
    12f4:	40c80833          	sub	a6,a6,a2
    12f8:	02210a83          	lb	s5,34(sp)
    12fc:	01003833          	snez	a6,a6
    1300:	40f50533          	sub	a0,a0,a5
    1304:	00e03733          	snez	a4,a4
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    1308:	01070733          	add	a4,a4,a6
        errors += a[i] != b[i];
    130c:	00a03533          	snez	a0,a0
    1310:	409585b3          	sub	a1,a1,s1
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    1314:	00a70733          	add	a4,a4,a0
        errors += a[i] != b[i];
    1318:	00b035b3          	snez	a1,a1
    131c:	41260633          	sub	a2,a2,s2
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    1320:	00b70733          	add	a4,a4,a1
        errors += a[i] != b[i];
    1324:	00c03633          	snez	a2,a2
    1328:	40fa87b3          	sub	a5,s5,a5
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    132c:	00c70733          	add	a4,a4,a2
    LOG("AFIB_DENSE_COMPARE,%u,%u,%u,%u\n",
    1330:	000025b7          	lui	a1,0x2
        errors += a[i] != b[i];
    1334:	00f03633          	snez	a2,a5
    LOG("AFIB_DENSE_COMPARE,%u,%u,%u,%u\n",
    1338:	00c70733          	add	a4,a4,a2
    133c:	00800793          	li	a5,8
    1340:	416686b3          	sub	a3,a3,s6
    1344:	00040613          	mv	a2,s0
    1348:	38858593          	addi	a1,a1,904 # 2388 <__fini_array_end+0x38>
    134c:	fff50537          	lui	a0,0xfff50
    1350:	739000ef          	jal	2288 <neorv32_uart_printf>
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    1354:	000025b7          	lui	a1,0x2
    1358:	000a0813          	mv	a6,s4
    135c:	000a8793          	mv	a5,s5
    1360:	00090713          	mv	a4,s2
    1364:	00048693          	mv	a3,s1
    1368:	00098613          	mv	a2,s3
    136c:	3a858593          	addi	a1,a1,936 # 23a8 <__fini_array_end+0x58>
    1370:	fff50537          	lui	a0,0xfff50
    1374:	715000ef          	jal	2288 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    1378:	000025b7          	lui	a1,0x2
    137c:	3c858593          	addi	a1,a1,968 # 23c8 <__fini_array_end+0x78>
    1380:	fff50537          	lui	a0,0xfff50
    1384:	705000ef          	jal	2288 <neorv32_uart_printf>
    1388:	00812e03          	lw	t3,8(sp)
    return 0;
    138c:	d1dff06f          	j	10a8 <main+0xa6c>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
    1390:	000025b7          	lui	a1,0x2
    1394:	37058593          	addi	a1,a1,880 # 2370 <__fini_array_end+0x20>
    1398:	fff50537          	lui	a0,0xfff50
    139c:	6ed000ef          	jal	2288 <neorv32_uart_printf>
    13a0:	d05ff06f          	j	10a4 <main+0xa68>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    13a4:	07f00613          	li	a2,127
    13a8:	eedff06f          	j	1294 <main+0xc58>

000013ac <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    13ac:	000027b7          	lui	a5,0x2
    13b0:	3d878793          	addi	a5,a5,984 # 23d8 <__fini_array_end+0x88>
    13b4:	0047a683          	lw	a3,4(a5)
    13b8:	0087a703          	lw	a4,8(a5)
    13bc:	0007a803          	lw	a6,0(a5)
    13c0:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    13c4:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    13c8:	00d12823          	sw	a3,16(sp)
    13cc:	00e12a23          	sw	a4,20(sp)
    13d0:	00f12c23          	sw	a5,24(sp)
    13d4:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    13d8:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    13dc:	ffe60693          	addi	a3,a2,-2
    13e0:	00e00793          	li	a5,14
    tmp[i] = 0;
    13e4:	02012023          	sw	zero,32(sp)
    13e8:	02012223          	sw	zero,36(sp)
    13ec:	02012423          	sw	zero,40(sp)
    13f0:	02012623          	sw	zero,44(sp)
    13f4:	02012823          	sw	zero,48(sp)
    13f8:	02012a23          	sw	zero,52(sp)
    13fc:	02012c23          	sw	zero,56(sp)
    1400:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1404:	03f10713          	addi	a4,sp,63
    1408:	04d7e463          	bltu	a5,a3,1450 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    140c:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1410:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1414:	00058693          	mv	a3,a1
    1418:	04078793          	addi	a5,a5,64
    141c:	002787b3          	add	a5,a5,sp
    1420:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    1424:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1428:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    142c:	fec6f0e3          	bgeu	a3,a2,140c <neorv32_aux_itoa+0x60>
    1430:	01c10793          	addi	a5,sp,28
    1434:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1438:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    143c:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1440:	00070663          	beqz	a4,144c <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    1444:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    1448:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    144c:	fef696e3          	bne	a3,a5,1438 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    1450:	00050023          	sb	zero,0(a0)
}
    1454:	04010113          	addi	sp,sp,64
    1458:	00008067          	ret

0000145c <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    145c:	34011073          	csrw	mscratch,sp
    1460:	f8010113          	addi	sp,sp,-128
    1464:	00112223          	sw	ra,4(sp)
    1468:	340110f3          	csrrw	ra,mscratch,sp
    146c:	00112423          	sw	ra,8(sp)
    1470:	00312623          	sw	gp,12(sp)
    1474:	00412823          	sw	tp,16(sp)
    1478:	00512a23          	sw	t0,20(sp)
    147c:	00612c23          	sw	t1,24(sp)
    1480:	00712e23          	sw	t2,28(sp)
    1484:	02812023          	sw	s0,32(sp)
    1488:	02912223          	sw	s1,36(sp)
    148c:	02a12423          	sw	a0,40(sp)
    1490:	02b12623          	sw	a1,44(sp)
    1494:	02c12823          	sw	a2,48(sp)
    1498:	02d12a23          	sw	a3,52(sp)
    149c:	02e12c23          	sw	a4,56(sp)
    14a0:	02f12e23          	sw	a5,60(sp)
    14a4:	05012023          	sw	a6,64(sp)
    14a8:	05112223          	sw	a7,68(sp)
    14ac:	05212423          	sw	s2,72(sp)
    14b0:	05312623          	sw	s3,76(sp)
    14b4:	05412823          	sw	s4,80(sp)
    14b8:	05512a23          	sw	s5,84(sp)
    14bc:	05612c23          	sw	s6,88(sp)
    14c0:	05712e23          	sw	s7,92(sp)
    14c4:	07812023          	sw	s8,96(sp)
    14c8:	07912223          	sw	s9,100(sp)
    14cc:	07a12423          	sw	s10,104(sp)
    14d0:	07b12623          	sw	s11,108(sp)
    14d4:	07c12823          	sw	t3,112(sp)
    14d8:	07d12a23          	sw	t4,116(sp)
    14dc:	07e12c23          	sw	t5,120(sp)
    14e0:	07f12e23          	sw	t6,124(sp)
    14e4:	34202573          	csrr	a0,mcause
    14e8:	01855593          	srli	a1,a0,0x18
    14ec:	01f57613          	andi	a2,a0,31
    14f0:	00261613          	slli	a2,a2,0x2
    14f4:	00b60633          	add	a2,a2,a1
    14f8:	80004517          	auipc	a0,0x80004
    14fc:	c2050513          	addi	a0,a0,-992 # 80005118 <__neorv32_rte_vector_lut>
    1500:	00a60633          	add	a2,a2,a0
    1504:	00062603          	lw	a2,0(a2)
    1508:	000600e7          	jalr	a2
    150c:	34202573          	csrr	a0,mcause
    1510:	00054c63          	bltz	a0,1528 <__neorv32_rte_core+0xcc>
    1514:	00100593          	li	a1,1
    1518:	00b50863          	beq	a0,a1,1528 <__neorv32_rte_core+0xcc>
    151c:	341025f3          	csrr	a1,mepc
    1520:	00458513          	addi	a0,a1,4
    1524:	34151073          	csrw	mepc,a0
    1528:	00412083          	lw	ra,4(sp)
    152c:	00c12183          	lw	gp,12(sp)
    1530:	01012203          	lw	tp,16(sp)
    1534:	01412283          	lw	t0,20(sp)
    1538:	01812303          	lw	t1,24(sp)
    153c:	01c12383          	lw	t2,28(sp)
    1540:	02012403          	lw	s0,32(sp)
    1544:	02412483          	lw	s1,36(sp)
    1548:	02812503          	lw	a0,40(sp)
    154c:	02c12583          	lw	a1,44(sp)
    1550:	03012603          	lw	a2,48(sp)
    1554:	03412683          	lw	a3,52(sp)
    1558:	03812703          	lw	a4,56(sp)
    155c:	03c12783          	lw	a5,60(sp)
    1560:	04012803          	lw	a6,64(sp)
    1564:	04412883          	lw	a7,68(sp)
    1568:	04812903          	lw	s2,72(sp)
    156c:	04c12983          	lw	s3,76(sp)
    1570:	05012a03          	lw	s4,80(sp)
    1574:	05412a83          	lw	s5,84(sp)
    1578:	05812b03          	lw	s6,88(sp)
    157c:	05c12b83          	lw	s7,92(sp)
    1580:	06012c03          	lw	s8,96(sp)
    1584:	06412c83          	lw	s9,100(sp)
    1588:	06812d03          	lw	s10,104(sp)
    158c:	06c12d83          	lw	s11,108(sp)
    1590:	07012e03          	lw	t3,112(sp)
    1594:	07412e83          	lw	t4,116(sp)
    1598:	07812f03          	lw	t5,120(sp)
    159c:	07c12f83          	lw	t6,124(sp)
    15a0:	00812103          	lw	sp,8(sp)
    15a4:	30200073          	mret

000015a8 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    15a8:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ac:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    15b0:	02112e23          	sw	ra,60(sp)
    15b4:	02912a23          	sw	s1,52(sp)
    15b8:	03212823          	sw	s2,48(sp)
    15bc:	03312623          	sw	s3,44(sp)
    15c0:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c4:	00d000ef          	jal	1dd0 <neorv32_uart_available>
    15c8:	0c051463          	bnez	a0,1690 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    15cc:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    15d0:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    15d8:	08078e63          	beqz	a5,1674 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15dc:	7f4000ef          	jal	1dd0 <neorv32_uart_available>
    15e0:	0c051263          	bnez	a0,16a4 <__neorv32_rte_panic+0xfc>
    15e4:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    15e8:	00b7d713          	srli	a4,a5,0xb
    15ec:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f0:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    15f4:	04070263          	beqz	a4,1638 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f8:	7d8000ef          	jal	1dd0 <neorv32_uart_available>
    15fc:	0a051e63          	bnez	a0,16b8 <__neorv32_rte_panic+0x110>
    1600:	34202973          	csrr	s2,mcause
  switch (cause) {
    1604:	00b00793          	li	a5,11
    1608:	0527fa63          	bgeu	a5,s2,165c <__neorv32_rte_panic+0xb4>
    160c:	800007b7          	lui	a5,0x80000
    1610:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1614:	00f907b3          	add	a5,s2,a5
    1618:	01c00713          	li	a4,28
    161c:	0af76863          	bltu	a4,a5,16cc <__neorv32_rte_panic+0x124>
    1620:	00002737          	lui	a4,0x2
    1624:	00279793          	slli	a5,a5,0x2
    1628:	71070713          	addi	a4,a4,1808 # 2710 <__fini_array_end+0x3c0>
    162c:	00e787b3          	add	a5,a5,a4
    1630:	0007a783          	lw	a5,0(a5)
    1634:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1638:	798000ef          	jal	1dd0 <neorv32_uart_available>
    163c:	fc0502e3          	beqz	a0,1600 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    1640:	000025b7          	lui	a1,0x2
    1644:	41c58593          	addi	a1,a1,1052 # 241c <__fini_array_end+0xcc>
    1648:	fff50537          	lui	a0,0xfff50
    164c:	06d000ef          	jal	1eb8 <neorv32_uart_puts>
    1650:	34202973          	csrr	s2,mcause
  switch (cause) {
    1654:	00b00793          	li	a5,11
    1658:	fb27eae3          	bltu	a5,s2,160c <__neorv32_rte_panic+0x64>
    165c:	00002737          	lui	a4,0x2
    1660:	00291793          	slli	a5,s2,0x2
    1664:	78470713          	addi	a4,a4,1924 # 2784 <__fini_array_end+0x434>
    1668:	00e787b3          	add	a5,a5,a4
    166c:	0007a783          	lw	a5,0(a5)
    1670:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1674:	75c000ef          	jal	1dd0 <neorv32_uart_available>
    1678:	f60506e3          	beqz	a0,15e4 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    167c:	000025b7          	lui	a1,0x2
    1680:	41058593          	addi	a1,a1,1040 # 2410 <__fini_array_end+0xc0>
    1684:	fff50537          	lui	a0,0xfff50
    1688:	031000ef          	jal	1eb8 <neorv32_uart_puts>
}
    168c:	f59ff06f          	j	15e4 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1690:	000025b7          	lui	a1,0x2
    1694:	3ec58593          	addi	a1,a1,1004 # 23ec <__fini_array_end+0x9c>
    1698:	fff50537          	lui	a0,0xfff50
    169c:	01d000ef          	jal	1eb8 <neorv32_uart_puts>
}
    16a0:	f2dff06f          	j	15cc <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    16a4:	000025b7          	lui	a1,0x2
    16a8:	40858593          	addi	a1,a1,1032 # 2408 <__fini_array_end+0xb8>
    16ac:	fff50537          	lui	a0,0xfff50
    16b0:	009000ef          	jal	1eb8 <neorv32_uart_puts>
}
    16b4:	f31ff06f          	j	15e4 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    16b8:	000025b7          	lui	a1,0x2
    16bc:	41858593          	addi	a1,a1,1048 # 2418 <__fini_array_end+0xc8>
    16c0:	fff50537          	lui	a0,0xfff50
    16c4:	7f4000ef          	jal	1eb8 <neorv32_uart_puts>
}
    16c8:	f39ff06f          	j	1600 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16cc:	fff50537          	lui	a0,0xfff50
    16d0:	700000ef          	jal	1dd0 <neorv32_uart_available>
    16d4:	64051863          	bnez	a0,1d24 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    16d8:	000024b7          	lui	s1,0x2
    16dc:	6fc48493          	addi	s1,s1,1788 # 26fc <__fini_array_end+0x3ac>
    16e0:	0004a583          	lw	a1,0(s1)
    16e4:	0044a603          	lw	a2,4(s1)
    16e8:	0084a683          	lw	a3,8(s1)
    16ec:	00c4a703          	lw	a4,12(s1)
    16f0:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16f4:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    16f8:	00b12623          	sw	a1,12(sp)
    16fc:	00c12823          	sw	a2,16(sp)
    1700:	00d12a23          	sw	a3,20(sp)
    1704:	00e12c23          	sw	a4,24(sp)
    1708:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    170c:	6c4000ef          	jal	1dd0 <neorv32_uart_available>
    1710:	50051c63          	bnez	a0,1c28 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1714:	00100993          	li	s3,1
    1718:	0480006f          	j	1760 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    171c:	fff50537          	lui	a0,0xfff50
    1720:	000024b7          	lui	s1,0x2
    1724:	6ac000ef          	jal	1dd0 <neorv32_uart_available>
    1728:	6fc48493          	addi	s1,s1,1788 # 26fc <__fini_array_end+0x3ac>
    172c:	fe0504e3          	beqz	a0,1714 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1730:	000025b7          	lui	a1,0x2
    1734:	45058593          	addi	a1,a1,1104 # 2450 <__fini_array_end+0x100>
    1738:	fff50537          	lui	a0,0xfff50
    173c:	77c000ef          	jal	1eb8 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1740:	00100993          	li	s3,1
    1744:	01c0006f          	j	1760 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1748:	fff50537          	lui	a0,0xfff50
    174c:	684000ef          	jal	1dd0 <neorv32_uart_available>
    1750:	5e051463          	bnez	a0,1d38 <__neorv32_rte_panic_halt+0x4a8>
    1754:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    1758:	00000993          	li	s3,0
    175c:	6fc48493          	addi	s1,s1,1788 # 26fc <__fini_array_end+0x3ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1760:	fff50537          	lui	a0,0xfff50
    1764:	66c000ef          	jal	1dd0 <neorv32_uart_available>
    1768:	58051063          	bnez	a0,1ce8 <__neorv32_rte_panic_halt+0x458>
    176c:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1770:	0004a583          	lw	a1,0(s1)
    1774:	0044a603          	lw	a2,4(s1)
    1778:	0084a683          	lw	a3,8(s1)
    177c:	00c4a703          	lw	a4,12(s1)
    1780:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1784:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1788:	00b12623          	sw	a1,12(sp)
    178c:	00c12823          	sw	a2,16(sp)
    1790:	00d12a23          	sw	a3,20(sp)
    1794:	00e12c23          	sw	a4,24(sp)
    1798:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    179c:	634000ef          	jal	1dd0 <neorv32_uart_available>
    17a0:	4e051863          	bnez	a0,1c90 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a4:	fff50537          	lui	a0,0xfff50
    17a8:	628000ef          	jal	1dd0 <neorv32_uart_available>
    17ac:	4c051863          	bnez	a0,1c7c <__neorv32_rte_panic_halt+0x3ec>
    17b0:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    17b4:	0004a583          	lw	a1,0(s1)
    17b8:	0044a603          	lw	a2,4(s1)
    17bc:	0084a683          	lw	a3,8(s1)
    17c0:	00c4a703          	lw	a4,12(s1)
    17c4:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    17cc:	00b12623          	sw	a1,12(sp)
    17d0:	00c12823          	sw	a2,16(sp)
    17d4:	00d12a23          	sw	a3,20(sp)
    17d8:	00e12c23          	sw	a4,24(sp)
    17dc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e0:	5f0000ef          	jal	1dd0 <neorv32_uart_available>
    17e4:	02051a63          	bnez	a0,1818 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    17e8:	08094063          	bltz	s2,1868 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    17ec:	08099c63          	bnez	s3,1884 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f0:	fff50537          	lui	a0,0xfff50
    17f4:	5dc000ef          	jal	1dd0 <neorv32_uart_available>
    17f8:	0a051663          	bnez	a0,18a4 <__neorv32_rte_panic_halt+0x14>
}
    17fc:	03c12083          	lw	ra,60(sp)
    1800:	03412483          	lw	s1,52(sp)
    1804:	03012903          	lw	s2,48(sp)
    1808:	02c12983          	lw	s3,44(sp)
    180c:	02812a03          	lw	s4,40(sp)
    1810:	04010113          	addi	sp,sp,64
    1814:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1818:	03000593          	li	a1,48
    181c:	fff50537          	lui	a0,0xfff50
    1820:	02812c23          	sw	s0,56(sp)
    1824:	680000ef          	jal	1ea4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1828:	07800593          	li	a1,120
    182c:	fff50537          	lui	a0,0xfff50
    1830:	674000ef          	jal	1ea4 <neorv32_uart_putc>
    1834:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1838:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    183c:	008a57b3          	srl	a5,s4,s0
    1840:	00f7f793          	andi	a5,a5,15
    1844:	02078793          	addi	a5,a5,32
    1848:	002787b3          	add	a5,a5,sp
    184c:	fec7c583          	lbu	a1,-20(a5)
    1850:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1854:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1858:	64c000ef          	jal	1ea4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    185c:	fe9410e3          	bne	s0,s1,183c <__neorv32_rte_panic+0x294>
    1860:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1864:	f80954e3          	bgez	s2,17ec <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1868:	fff50537          	lui	a0,0xfff50
    186c:	564000ef          	jal	1dd0 <neorv32_uart_available>
    1870:	4a051063          	bnez	a0,1d10 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1874:	00100793          	li	a5,1
    1878:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    187c:	3047b073          	csrc	mie,a5
  if (fatal) {
    1880:	f60988e3          	beqz	s3,17f0 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1884:	fff50537          	lui	a0,0xfff50
    1888:	548000ef          	jal	1dd0 <neorv32_uart_available>
    188c:	46051863          	bnez	a0,1cfc <__neorv32_rte_panic_halt+0x46c>

00001890 <__neorv32_rte_panic_halt>:
    asm volatile (
    1890:	10500073          	wfi
    1894:	ffdff06f          	j	1890 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1898:	fff50537          	lui	a0,0xfff50
    189c:	534000ef          	jal	1dd0 <neorv32_uart_available>
    18a0:	f4050ee3          	beqz	a0,17fc <__neorv32_rte_panic+0x254>
}
    18a4:	03c12083          	lw	ra,60(sp)
    18a8:	03412483          	lw	s1,52(sp)
    18ac:	03012903          	lw	s2,48(sp)
    18b0:	02c12983          	lw	s3,44(sp)
    18b4:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    18b8:	000025b7          	lui	a1,0x2
    18bc:	6e058593          	addi	a1,a1,1760 # 26e0 <__fini_array_end+0x390>
    18c0:	fff50537          	lui	a0,0xfff50
}
    18c4:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    18c8:	5f00006f          	j	1eb8 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18cc:	fff50537          	lui	a0,0xfff50
    18d0:	500000ef          	jal	1dd0 <neorv32_uart_available>
    18d4:	46051c63          	bnez	a0,1d4c <__neorv32_rte_panic_halt+0x4bc>
    18d8:	000024b7          	lui	s1,0x2
    18dc:	6fc48493          	addi	s1,s1,1788 # 26fc <__fini_array_end+0x3ac>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    18e0:	00100993          	li	s3,1
    18e4:	e7dff06f          	j	1760 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e8:	fff50537          	lui	a0,0xfff50
    18ec:	4e4000ef          	jal	1dd0 <neorv32_uart_available>
    18f0:	e60502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18f4:	000025b7          	lui	a1,0x2
    18f8:	4b458593          	addi	a1,a1,1204 # 24b4 <__fini_array_end+0x164>
    18fc:	fff50537          	lui	a0,0xfff50
    1900:	5b8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1904:	e51ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1908:	fff50537          	lui	a0,0xfff50
    190c:	4c4000ef          	jal	1dd0 <neorv32_uart_available>
    1910:	e40502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1914:	000025b7          	lui	a1,0x2
    1918:	4d058593          	addi	a1,a1,1232 # 24d0 <__fini_array_end+0x180>
    191c:	fff50537          	lui	a0,0xfff50
    1920:	598000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1924:	e31ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1928:	fff50537          	lui	a0,0xfff50
    192c:	4a4000ef          	jal	1dd0 <neorv32_uart_available>
    1930:	e20502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1934:	000025b7          	lui	a1,0x2
    1938:	4e458593          	addi	a1,a1,1252 # 24e4 <__fini_array_end+0x194>
    193c:	fff50537          	lui	a0,0xfff50
    1940:	578000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1944:	e11ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1948:	fff50537          	lui	a0,0xfff50
    194c:	484000ef          	jal	1dd0 <neorv32_uart_available>
    1950:	e00502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1954:	000025b7          	lui	a1,0x2
    1958:	50458593          	addi	a1,a1,1284 # 2504 <__fini_array_end+0x1b4>
    195c:	fff50537          	lui	a0,0xfff50
    1960:	558000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1964:	df1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1968:	fff50537          	lui	a0,0xfff50
    196c:	464000ef          	jal	1dd0 <neorv32_uart_available>
    1970:	de0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1974:	000025b7          	lui	a1,0x2
    1978:	48858593          	addi	a1,a1,1160 # 2488 <__fini_array_end+0x138>
    197c:	fff50537          	lui	a0,0xfff50
    1980:	538000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1984:	dd1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1988:	fff50537          	lui	a0,0xfff50
    198c:	444000ef          	jal	1dd0 <neorv32_uart_available>
    1990:	dc0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1994:	000025b7          	lui	a1,0x2
    1998:	4a058593          	addi	a1,a1,1184 # 24a0 <__fini_array_end+0x150>
    199c:	fff50537          	lui	a0,0xfff50
    19a0:	518000ef          	jal	1eb8 <neorv32_uart_puts>
}
    19a4:	db1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19a8:	fff50537          	lui	a0,0xfff50
    19ac:	424000ef          	jal	1dd0 <neorv32_uart_available>
    19b0:	da0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19b4:	000025b7          	lui	a1,0x2
    19b8:	47058593          	addi	a1,a1,1136 # 2470 <__fini_array_end+0x120>
    19bc:	fff50537          	lui	a0,0xfff50
    19c0:	4f8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    19c4:	d91ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c8:	fff50537          	lui	a0,0xfff50
    19cc:	404000ef          	jal	1dd0 <neorv32_uart_available>
    19d0:	d80502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19d4:	000025b7          	lui	a1,0x2
    19d8:	55058593          	addi	a1,a1,1360 # 2550 <__fini_array_end+0x200>
    19dc:	fff50537          	lui	a0,0xfff50
    19e0:	4d8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    19e4:	d71ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19e8:	fff50537          	lui	a0,0xfff50
    19ec:	3e4000ef          	jal	1dd0 <neorv32_uart_available>
    19f0:	d60502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19f4:	000025b7          	lui	a1,0x2
    19f8:	53c58593          	addi	a1,a1,1340 # 253c <__fini_array_end+0x1ec>
    19fc:	fff50537          	lui	a0,0xfff50
    1a00:	4b8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1a04:	d51ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a08:	fff50537          	lui	a0,0xfff50
    1a0c:	3c4000ef          	jal	1dd0 <neorv32_uart_available>
    1a10:	d40502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a14:	000025b7          	lui	a1,0x2
    1a18:	66458593          	addi	a1,a1,1636 # 2664 <__fini_array_end+0x314>
    1a1c:	fff50537          	lui	a0,0xfff50
    1a20:	498000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1a24:	d31ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a28:	fff50537          	lui	a0,0xfff50
    1a2c:	3a4000ef          	jal	1dd0 <neorv32_uart_available>
    1a30:	d20502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a34:	000025b7          	lui	a1,0x2
    1a38:	58c58593          	addi	a1,a1,1420 # 258c <__fini_array_end+0x23c>
    1a3c:	fff50537          	lui	a0,0xfff50
    1a40:	478000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1a44:	d11ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a48:	fff50537          	lui	a0,0xfff50
    1a4c:	384000ef          	jal	1dd0 <neorv32_uart_available>
    1a50:	d00502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a54:	000025b7          	lui	a1,0x2
    1a58:	65458593          	addi	a1,a1,1620 # 2654 <__fini_array_end+0x304>
    1a5c:	fff50537          	lui	a0,0xfff50
    1a60:	458000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1a64:	cf1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a68:	fff50537          	lui	a0,0xfff50
    1a6c:	364000ef          	jal	1dd0 <neorv32_uart_available>
    1a70:	ce0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a74:	000025b7          	lui	a1,0x2
    1a78:	57c58593          	addi	a1,a1,1404 # 257c <__fini_array_end+0x22c>
    1a7c:	fff50537          	lui	a0,0xfff50
    1a80:	438000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1a84:	cd1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a88:	fff50537          	lui	a0,0xfff50
    1a8c:	344000ef          	jal	1dd0 <neorv32_uart_available>
    1a90:	cc0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a94:	000025b7          	lui	a1,0x2
    1a98:	56858593          	addi	a1,a1,1384 # 2568 <__fini_array_end+0x218>
    1a9c:	fff50537          	lui	a0,0xfff50
    1aa0:	418000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1aa4:	cb1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1aa8:	fff50537          	lui	a0,0xfff50
    1aac:	324000ef          	jal	1dd0 <neorv32_uart_available>
    1ab0:	ca0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ab4:	000025b7          	lui	a1,0x2
    1ab8:	64058593          	addi	a1,a1,1600 # 2640 <__fini_array_end+0x2f0>
    1abc:	fff50537          	lui	a0,0xfff50
    1ac0:	3f8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1ac4:	c91ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ac8:	fff50537          	lui	a0,0xfff50
    1acc:	304000ef          	jal	1dd0 <neorv32_uart_available>
    1ad0:	c80502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ad4:	000025b7          	lui	a1,0x2
    1ad8:	63058593          	addi	a1,a1,1584 # 2630 <__fini_array_end+0x2e0>
    1adc:	fff50537          	lui	a0,0xfff50
    1ae0:	3d8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1ae4:	c71ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ae8:	fff50537          	lui	a0,0xfff50
    1aec:	2e4000ef          	jal	1dd0 <neorv32_uart_available>
    1af0:	c60502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1af4:	000025b7          	lui	a1,0x2
    1af8:	62058593          	addi	a1,a1,1568 # 2620 <__fini_array_end+0x2d0>
    1afc:	fff50537          	lui	a0,0xfff50
    1b00:	3b8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1b04:	c51ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b08:	fff50537          	lui	a0,0xfff50
    1b0c:	2c4000ef          	jal	1dd0 <neorv32_uart_available>
    1b10:	c40502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b14:	000025b7          	lui	a1,0x2
    1b18:	61058593          	addi	a1,a1,1552 # 2610 <__fini_array_end+0x2c0>
    1b1c:	fff50537          	lui	a0,0xfff50
    1b20:	398000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1b24:	c31ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b28:	fff50537          	lui	a0,0xfff50
    1b2c:	2a4000ef          	jal	1dd0 <neorv32_uart_available>
    1b30:	c20502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b34:	000025b7          	lui	a1,0x2
    1b38:	60058593          	addi	a1,a1,1536 # 2600 <__fini_array_end+0x2b0>
    1b3c:	fff50537          	lui	a0,0xfff50
    1b40:	378000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1b44:	c11ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b48:	fff50537          	lui	a0,0xfff50
    1b4c:	284000ef          	jal	1dd0 <neorv32_uart_available>
    1b50:	c00502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b54:	000025b7          	lui	a1,0x2
    1b58:	5f058593          	addi	a1,a1,1520 # 25f0 <__fini_array_end+0x2a0>
    1b5c:	fff50537          	lui	a0,0xfff50
    1b60:	358000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1b64:	bf1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b68:	fff50537          	lui	a0,0xfff50
    1b6c:	264000ef          	jal	1dd0 <neorv32_uart_available>
    1b70:	be0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b74:	000025b7          	lui	a1,0x2
    1b78:	5e058593          	addi	a1,a1,1504 # 25e0 <__fini_array_end+0x290>
    1b7c:	fff50537          	lui	a0,0xfff50
    1b80:	338000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1b84:	bd1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b88:	fff50537          	lui	a0,0xfff50
    1b8c:	244000ef          	jal	1dd0 <neorv32_uart_available>
    1b90:	bc0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b94:	000025b7          	lui	a1,0x2
    1b98:	5d058593          	addi	a1,a1,1488 # 25d0 <__fini_array_end+0x280>
    1b9c:	fff50537          	lui	a0,0xfff50
    1ba0:	318000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1ba4:	bb1ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ba8:	fff50537          	lui	a0,0xfff50
    1bac:	224000ef          	jal	1dd0 <neorv32_uart_available>
    1bb0:	ba0502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bb4:	000025b7          	lui	a1,0x2
    1bb8:	5bc58593          	addi	a1,a1,1468 # 25bc <__fini_array_end+0x26c>
    1bbc:	fff50537          	lui	a0,0xfff50
    1bc0:	2f8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1bc4:	b91ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bc8:	fff50537          	lui	a0,0xfff50
    1bcc:	204000ef          	jal	1dd0 <neorv32_uart_available>
    1bd0:	b80502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bd4:	000025b7          	lui	a1,0x2
    1bd8:	5ac58593          	addi	a1,a1,1452 # 25ac <__fini_array_end+0x25c>
    1bdc:	fff50537          	lui	a0,0xfff50
    1be0:	2d8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1be4:	b71ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1be8:	fff50537          	lui	a0,0xfff50
    1bec:	1e4000ef          	jal	1dd0 <neorv32_uart_available>
    1bf0:	b60502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bf4:	000025b7          	lui	a1,0x2
    1bf8:	59c58593          	addi	a1,a1,1436 # 259c <__fini_array_end+0x24c>
    1bfc:	fff50537          	lui	a0,0xfff50
    1c00:	2b8000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1c04:	b51ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c08:	fff50537          	lui	a0,0xfff50
    1c0c:	1c4000ef          	jal	1dd0 <neorv32_uart_available>
    1c10:	b40502e3          	beqz	a0,1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c14:	000025b7          	lui	a1,0x2
    1c18:	52458593          	addi	a1,a1,1316 # 2524 <__fini_array_end+0x1d4>
    1c1c:	fff50537          	lui	a0,0xfff50
    1c20:	298000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1c24:	b31ff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c28:	03000593          	li	a1,48
    1c2c:	fff50537          	lui	a0,0xfff50
    1c30:	02812c23          	sw	s0,56(sp)
    1c34:	270000ef          	jal	1ea4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1c38:	07800593          	li	a1,120
    1c3c:	fff50537          	lui	a0,0xfff50
    1c40:	264000ef          	jal	1ea4 <neorv32_uart_putc>
    1c44:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1c48:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c4c:	008957b3          	srl	a5,s2,s0
    1c50:	00f7f793          	andi	a5,a5,15
    1c54:	02078793          	addi	a5,a5,32
    1c58:	002787b3          	add	a5,a5,sp
    1c5c:	fec7c583          	lbu	a1,-20(a5)
    1c60:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1c64:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c68:	23c000ef          	jal	1ea4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1c6c:	ff3410e3          	bne	s0,s3,1c4c <__neorv32_rte_panic_halt+0x3bc>
    1c70:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1c74:	00100993          	li	s3,1
    1c78:	ae9ff06f          	j	1760 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c7c:	000025b7          	lui	a1,0x2
    1c80:	69058593          	addi	a1,a1,1680 # 2690 <__fini_array_end+0x340>
    1c84:	fff50537          	lui	a0,0xfff50
    1c88:	230000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1c8c:	b25ff06f          	j	17b0 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c90:	03000593          	li	a1,48
    1c94:	fff50537          	lui	a0,0xfff50
    1c98:	02812c23          	sw	s0,56(sp)
    1c9c:	03512223          	sw	s5,36(sp)
    1ca0:	204000ef          	jal	1ea4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ca4:	07800593          	li	a1,120
    1ca8:	fff50537          	lui	a0,0xfff50
    1cac:	1f8000ef          	jal	1ea4 <neorv32_uart_putc>
    1cb0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1cb4:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1cb8:	008a57b3          	srl	a5,s4,s0
    1cbc:	00f7f793          	andi	a5,a5,15
    1cc0:	02078793          	addi	a5,a5,32
    1cc4:	002787b3          	add	a5,a5,sp
    1cc8:	fec7c583          	lbu	a1,-20(a5)
    1ccc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1cd0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1cd4:	1d0000ef          	jal	1ea4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1cd8:	ff5410e3          	bne	s0,s5,1cb8 <__neorv32_rte_panic_halt+0x428>
    1cdc:	03812403          	lw	s0,56(sp)
    1ce0:	02412a83          	lw	s5,36(sp)
    1ce4:	ac1ff06f          	j	17a4 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ce8:	000025b7          	lui	a1,0x2
    1cec:	68858593          	addi	a1,a1,1672 # 2688 <__fini_array_end+0x338>
    1cf0:	fff50537          	lui	a0,0xfff50
    1cf4:	1c4000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1cf8:	a75ff06f          	j	176c <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cfc:	000025b7          	lui	a1,0x2
    1d00:	6b058593          	addi	a1,a1,1712 # 26b0 <__fini_array_end+0x360>
    1d04:	fff50537          	lui	a0,0xfff50
    1d08:	1b0000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1d0c:	b85ff06f          	j	1890 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d10:	000025b7          	lui	a1,0x2
    1d14:	69858593          	addi	a1,a1,1688 # 2698 <__fini_array_end+0x348>
    1d18:	fff50537          	lui	a0,0xfff50
    1d1c:	19c000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1d20:	b55ff06f          	j	1874 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d24:	000025b7          	lui	a1,0x2
    1d28:	67458593          	addi	a1,a1,1652 # 2674 <__fini_array_end+0x324>
    1d2c:	fff50537          	lui	a0,0xfff50
    1d30:	188000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1d34:	9a5ff06f          	j	16d8 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d38:	000025b7          	lui	a1,0x2
    1d3c:	43c58593          	addi	a1,a1,1084 # 243c <__fini_array_end+0xec>
    1d40:	fff50537          	lui	a0,0xfff50
    1d44:	174000ef          	jal	1eb8 <neorv32_uart_puts>
}
    1d48:	a0dff06f          	j	1754 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d4c:	000025b7          	lui	a1,0x2
    1d50:	42058593          	addi	a1,a1,1056 # 2420 <__fini_array_end+0xd0>
    1d54:	fff50537          	lui	a0,0xfff50
    1d58:	160000ef          	jal	1eb8 <neorv32_uart_puts>
    1d5c:	b7dff06f          	j	18d8 <__neorv32_rte_panic_halt+0x48>

00001d60 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1d60:	000027b7          	lui	a5,0x2
    1d64:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x258>
    1d68:	30079073          	csrw	mstatus,a5
    1d6c:	00000793          	li	a5,0
    1d70:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1d74:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1d78:	04079063          	bnez	a5,1db8 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d7c:	000015b7          	lui	a1,0x1
    1d80:	80005637          	lui	a2,0x80005
    1d84:	5a858593          	addi	a1,a1,1448 # 15a8 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1d88:	00000713          	li	a4,0
    1d8c:	11860613          	addi	a2,a2,280 # 80005118 <__neorv32_rte_vector_lut>
    1d90:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d94:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d98:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d9c:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1da0:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1da4:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1da8:	00f607b3          	add	a5,a2,a5
    1dac:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1db0:	00170713          	addi	a4,a4,1
    1db4:	fea710e3          	bne	a4,a0,1d94 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1db8:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1dbc:	000017b7          	lui	a5,0x1
    1dc0:	45c78793          	addi	a5,a5,1116 # 145c <__neorv32_rte_core>
    1dc4:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1dc8:	30579073          	csrw	mtvec,a5
}
    1dcc:	00008067          	ret

00001dd0 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1dd0:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1dd4:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1dd8:	02e50463          	beq	a0,a4,1e00 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1ddc:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1de0:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1de4:	00e78463          	beq	a5,a4,1dec <neorv32_uart_available+0x1c>
  }
}
    1de8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1dec:	fffe07b7          	lui	a5,0xfffe0
    1df0:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1df4:	020007b7          	lui	a5,0x2000
    1df8:	00f57533          	and	a0,a0,a5
}
    1dfc:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1e00:	fffe07b7          	lui	a5,0xfffe0
    1e04:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1e08:	000207b7          	lui	a5,0x20
    1e0c:	00f57533          	and	a0,a0,a5
    1e10:	00008067          	ret

00001e14 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1e14:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1e18:	fffe07b7          	lui	a5,0xfffe0
    1e1c:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1e20:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1e24:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1e28:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1e2c:	00000693          	li	a3,0
    1e30:	02f77c63          	bgeu	a4,a5,1e68 <neorv32_uart_setup+0x54>
    1e34:	3ff00593          	li	a1,1023
    1e38:	0100006f          	j	1e48 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1e3c:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1e40:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1e44:	00f5fe63          	bgeu	a1,a5,1e60 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1e48:	ffe68713          	addi	a4,a3,-2
    1e4c:	ffd77713          	andi	a4,a4,-3
    1e50:	fe0716e3          	bnez	a4,1e3c <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1e54:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1e58:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1e5c:	fef5e6e3          	bltu	a1,a5,1e48 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1e60:	00369693          	slli	a3,a3,0x3
    1e64:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e68:	fff78793          	addi	a5,a5,-1
    1e6c:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e70:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e74:	00679793          	slli	a5,a5,0x6
    1e78:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd6b0>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e7c:	00e67733          	and	a4,a2,a4
    1e80:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e84:	00b7f7b3          	and	a5,a5,a1
    1e88:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e8c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1e90:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e94:	00d50463          	beq	a0,a3,1e9c <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e98:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1e9c:	00e52023          	sw	a4,0(a0)
}
    1ea0:	00008067          	ret

00001ea4 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ea4:	00052783          	lw	a5,0(a0)
    1ea8:	00c79713          	slli	a4,a5,0xc
    1eac:	fe075ce3          	bgez	a4,1ea4 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1eb0:	00b52223          	sw	a1,4(a0)
}
    1eb4:	00008067          	ret

00001eb8 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1eb8:	0005c683          	lbu	a3,0(a1)
    1ebc:	00158613          	addi	a2,a1,1
    1ec0:	02068663          	beqz	a3,1eec <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1ec4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ec8:	00d00813          	li	a6,13
    if (c == '\n') {
    1ecc:	02b68263          	beq	a3,a1,1ef0 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ed0:	00052783          	lw	a5,0(a0)
    1ed4:	00c79713          	slli	a4,a5,0xc
    1ed8:	fe075ce3          	bgez	a4,1ed0 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1edc:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1ee0:	00064683          	lbu	a3,0(a2)
    1ee4:	00160613          	addi	a2,a2,1
    1ee8:	fe0692e3          	bnez	a3,1ecc <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1eec:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef0:	00052783          	lw	a5,0(a0)
    1ef4:	00c79713          	slli	a4,a5,0xc
    1ef8:	fe075ce3          	bgez	a4,1ef0 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1efc:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f00:	fd1ff06f          	j	1ed0 <neorv32_uart_puts+0x18>

00001f04 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1f04:	fa010113          	addi	sp,sp,-96
    1f08:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1f0c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1f10:	00012623          	sw	zero,12(sp)
    1f14:	00012823          	sw	zero,16(sp)
    1f18:	00012a23          	sw	zero,20(sp)
    1f1c:	00012c23          	sw	zero,24(sp)
    1f20:	00012e23          	sw	zero,28(sp)
    1f24:	02012023          	sw	zero,32(sp)
    1f28:	02012223          	sw	zero,36(sp)
    1f2c:	02012423          	sw	zero,40(sp)
    1f30:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1f34:	0c070663          	beqz	a4,2000 <neorv32_uart_vprintf+0xfc>
    1f38:	05212823          	sw	s2,80(sp)
    1f3c:	05312623          	sw	s3,76(sp)
    1f40:	00003937          	lui	s2,0x3
    1f44:	000029b7          	lui	s3,0x2
    1f48:	04812c23          	sw	s0,88(sp)
    1f4c:	04912a23          	sw	s1,84(sp)
    1f50:	05412423          	sw	s4,72(sp)
    1f54:	05512223          	sw	s5,68(sp)
    1f58:	00060813          	mv	a6,a2
    1f5c:	05612023          	sw	s6,64(sp)
    1f60:	03712e23          	sw	s7,60(sp)
    1f64:	00050413          	mv	s0,a0
    1f68:	00158613          	addi	a2,a1,1
    1f6c:	02500493          	li	s1,37
    1f70:	00a00a93          	li	s5,10
    1f74:	80d90913          	addi	s2,s2,-2035 # 280d <_ctype_+0x1>
    1f78:	00100a13          	li	s4,1
    1f7c:	7b498993          	addi	s3,s3,1972 # 27b4 <__fini_array_end+0x464>
    if (c == '%') {
    1f80:	2a971c63          	bne	a4,s1,2238 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1f84:	0015c783          	lbu	a5,1(a1)
    1f88:	00258b13          	addi	s6,a1,2
    1f8c:	01278733          	add	a4,a5,s2
    1f90:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1f94:	00377713          	andi	a4,a4,3
    1f98:	09470c63          	beq	a4,s4,2030 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1f9c:	02978063          	beq	a5,s1,1fbc <neorv32_uart_vprintf+0xb8>
    1fa0:	f9d78713          	addi	a4,a5,-99
    1fa4:	01500693          	li	a3,21
    1fa8:	06e6e263          	bltu	a3,a4,200c <neorv32_uart_vprintf+0x108>
    1fac:	00271713          	slli	a4,a4,0x2
    1fb0:	01370733          	add	a4,a4,s3
    1fb4:	00072703          	lw	a4,0(a4)
    1fb8:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fbc:	00042783          	lw	a5,0(s0)
    1fc0:	00c79713          	slli	a4,a5,0xc
    1fc4:	fe075ce3          	bgez	a4,1fbc <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fc8:	02500793          	li	a5,37
    1fcc:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1fd0:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1fd4:	0005c703          	lbu	a4,0(a1)
    1fd8:	00158613          	addi	a2,a1,1
    1fdc:	fa0712e3          	bnez	a4,1f80 <neorv32_uart_vprintf+0x7c>
    1fe0:	05812403          	lw	s0,88(sp)
    1fe4:	05412483          	lw	s1,84(sp)
    1fe8:	05012903          	lw	s2,80(sp)
    1fec:	04c12983          	lw	s3,76(sp)
    1ff0:	04812a03          	lw	s4,72(sp)
    1ff4:	04412a83          	lw	s5,68(sp)
    1ff8:	04012b03          	lw	s6,64(sp)
    1ffc:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2000:	05c12083          	lw	ra,92(sp)
    2004:	06010113          	addi	sp,sp,96
    2008:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    200c:	00042703          	lw	a4,0(s0)
    2010:	00c71693          	slli	a3,a4,0xc
    2014:	fe06dce3          	bgez	a3,200c <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2018:	02500713          	li	a4,37
    201c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2020:	00042703          	lw	a4,0(s0)
    2024:	00c71693          	slli	a3,a4,0xc
    2028:	fe06dce3          	bgez	a3,2020 <neorv32_uart_vprintf+0x11c>
    202c:	fa1ff06f          	j	1fcc <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    2030:	02078793          	addi	a5,a5,32
    2034:	0ff7f793          	zext.b	a5,a5
    2038:	f65ff06f          	j	1f9c <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    203c:	00082583          	lw	a1,0(a6)
    2040:	01000613          	li	a2,16
    2044:	00c10513          	addi	a0,sp,12
    2048:	00480b93          	addi	s7,a6,4
    204c:	b60ff0ef          	jal	13ac <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2050:	00c10513          	addi	a0,sp,12
    2054:	270000ef          	jal	22c4 <strlen>
          while (i--) { // add leading zeros
    2058:	00700693          	li	a3,7
    205c:	00800793          	li	a5,8
    2060:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2064:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2068:	fff00613          	li	a2,-1
    206c:	00f50e63          	beq	a0,a5,2088 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2070:	00042783          	lw	a5,0(s0)
    2074:	00c79713          	slli	a4,a5,0xc
    2078:	fe075ce3          	bgez	a4,2070 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    207c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2080:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2084:	fec696e3          	bne	a3,a2,2070 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    2088:	00c14683          	lbu	a3,12(sp)
    208c:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    2090:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2094:	00d00513          	li	a0,13
  while ((c = *s++)) {
    2098:	02068263          	beqz	a3,20bc <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    209c:	02b68663          	beq	a3,a1,20c8 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20a0:	00042783          	lw	a5,0(s0)
    20a4:	00c79713          	slli	a4,a5,0xc
    20a8:	fe075ce3          	bgez	a4,20a0 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    20ac:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20b0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20b4:	fff64683          	lbu	a3,-1(a2)
    20b8:	fe0692e3          	bnez	a3,209c <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    20bc:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    20c0:	000b0593          	mv	a1,s6
    20c4:	f11ff06f          	j	1fd4 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c8:	00042783          	lw	a5,0(s0)
    20cc:	00c79713          	slli	a4,a5,0xc
    20d0:	fe075ce3          	bgez	a4,20c8 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20d4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20d8:	fc9ff06f          	j	20a0 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    20dc:	00082583          	lw	a1,0(a6)
    20e0:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    20e4:	1805c463          	bltz	a1,226c <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    20e8:	00a00613          	li	a2,10
    20ec:	00c10513          	addi	a0,sp,12
    20f0:	abcff0ef          	jal	13ac <neorv32_aux_itoa>
  while ((c = *s++)) {
    20f4:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    20f8:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    20fc:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2100:	ec068ae3          	beqz	a3,1fd4 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2104:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2108:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    210c:	00d00513          	li	a0,13
    if (c == '\n') {
    2110:	02b68263          	beq	a3,a1,2134 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2114:	00042783          	lw	a5,0(s0)
    2118:	00c79713          	slli	a4,a5,0xc
    211c:	fe075ce3          	bgez	a4,2114 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    2120:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2124:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2128:	fff64683          	lbu	a3,-1(a2)
    212c:	f80688e3          	beqz	a3,20bc <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2130:	feb692e3          	bne	a3,a1,2114 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2134:	00042783          	lw	a5,0(s0)
    2138:	00c79713          	slli	a4,a5,0xc
    213c:	fe075ce3          	bgez	a4,2134 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2140:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2144:	fd1ff06f          	j	2114 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2148:	00082683          	lw	a3,0(a6)
    214c:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2150:	00042783          	lw	a5,0(s0)
    2154:	00c79713          	slli	a4,a5,0xc
    2158:	fe075ce3          	bgez	a4,2150 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    215c:	0ff6f793          	zext.b	a5,a3
    2160:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2164:	000b0593          	mv	a1,s6
}
    2168:	e6dff06f          	j	1fd4 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    216c:	00082583          	lw	a1,0(a6)
    2170:	00a00613          	li	a2,10
    2174:	00c10513          	addi	a0,sp,12
    2178:	00480b93          	addi	s7,a6,4
    217c:	a30ff0ef          	jal	13ac <neorv32_aux_itoa>
  while ((c = *s++)) {
    2180:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2184:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2188:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    218c:	e40684e3          	beqz	a3,1fd4 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2190:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2194:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2198:	00d00513          	li	a0,13
    if (c == '\n') {
    219c:	02b68263          	beq	a3,a1,21c0 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21a0:	00042783          	lw	a5,0(s0)
    21a4:	00c79713          	slli	a4,a5,0xc
    21a8:	fe075ce3          	bgez	a4,21a0 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    21ac:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21b0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    21b4:	fff64683          	lbu	a3,-1(a2)
    21b8:	f00682e3          	beqz	a3,20bc <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    21bc:	feb692e3          	bne	a3,a1,21a0 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21c0:	00042783          	lw	a5,0(s0)
    21c4:	00c79713          	slli	a4,a5,0xc
    21c8:	fe075ce3          	bgez	a4,21c0 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21cc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21d0:	fd1ff06f          	j	21a0 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    21d4:	00082503          	lw	a0,0(a6)
    21d8:	00480893          	addi	a7,a6,4
    21dc:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    21e0:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    21e4:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    21e8:	00150513          	addi	a0,a0,1
    21ec:	de0684e3          	beqz	a3,1fd4 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    21f0:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21f4:	00d00593          	li	a1,13
    if (c == '\n') {
    21f8:	02c68663          	beq	a3,a2,2224 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21fc:	00042783          	lw	a5,0(s0)
    2200:	00c79713          	slli	a4,a5,0xc
    2204:	fe075ce3          	bgez	a4,21fc <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2208:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    220c:	00054683          	lbu	a3,0(a0)
    2210:	00150513          	addi	a0,a0,1
    2214:	fe0692e3          	bnez	a3,21f8 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2218:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    221c:	000b0593          	mv	a1,s6
    2220:	db5ff06f          	j	1fd4 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2224:	00042783          	lw	a5,0(s0)
    2228:	00c79713          	slli	a4,a5,0xc
    222c:	fe075ce3          	bgez	a4,2224 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2230:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2234:	fc9ff06f          	j	21fc <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    2238:	01570e63          	beq	a4,s5,2254 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    223c:	00042783          	lw	a5,0(s0)
    2240:	00c79693          	slli	a3,a5,0xc
    2244:	fe06dce3          	bgez	a3,223c <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2248:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    224c:	00060593          	mv	a1,a2
}
    2250:	d85ff06f          	j	1fd4 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2254:	00042783          	lw	a5,0(s0)
    2258:	00c79693          	slli	a3,a5,0xc
    225c:	fe06dce3          	bgez	a3,2254 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2260:	00d00793          	li	a5,13
    2264:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2268:	fd5ff06f          	j	223c <neorv32_uart_vprintf+0x338>
            n = -n;
    226c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2270:	00042783          	lw	a5,0(s0)
    2274:	00c79713          	slli	a4,a5,0xc
    2278:	fe075ce3          	bgez	a4,2270 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    227c:	02d00793          	li	a5,45
    2280:	00f42223          	sw	a5,4(s0)
}
    2284:	e65ff06f          	j	20e8 <neorv32_uart_vprintf+0x1e4>

00002288 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2288:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    228c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2290:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2294:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2298:	00112e23          	sw	ra,28(sp)
    229c:	02d12623          	sw	a3,44(sp)
    22a0:	02e12823          	sw	a4,48(sp)
    22a4:	02f12a23          	sw	a5,52(sp)
    22a8:	03012c23          	sw	a6,56(sp)
    22ac:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    22b0:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    22b4:	c51ff0ef          	jal	1f04 <neorv32_uart_vprintf>
  va_end(args);
}
    22b8:	01c12083          	lw	ra,28(sp)
    22bc:	04010113          	addi	sp,sp,64
    22c0:	00008067          	ret

000022c4 <strlen>:
    22c4:	00357793          	andi	a5,a0,3
    22c8:	00050713          	mv	a4,a0
    22cc:	04079c63          	bnez	a5,2324 <strlen+0x60>
    22d0:	7f7f86b7          	lui	a3,0x7f7f8
    22d4:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    22d8:	fff00593          	li	a1,-1
    22dc:	00072603          	lw	a2,0(a4)
    22e0:	00470713          	addi	a4,a4,4
    22e4:	00d677b3          	and	a5,a2,a3
    22e8:	00d787b3          	add	a5,a5,a3
    22ec:	00c7e7b3          	or	a5,a5,a2
    22f0:	00d7e7b3          	or	a5,a5,a3
    22f4:	feb784e3          	beq	a5,a1,22dc <strlen+0x18>
    22f8:	ffc74683          	lbu	a3,-4(a4)
    22fc:	40a707b3          	sub	a5,a4,a0
    2300:	04068463          	beqz	a3,2348 <strlen+0x84>
    2304:	ffd74683          	lbu	a3,-3(a4)
    2308:	02068c63          	beqz	a3,2340 <strlen+0x7c>
    230c:	ffe74503          	lbu	a0,-2(a4)
    2310:	00a03533          	snez	a0,a0
    2314:	00f50533          	add	a0,a0,a5
    2318:	ffe50513          	addi	a0,a0,-2
    231c:	00008067          	ret
    2320:	fa0688e3          	beqz	a3,22d0 <strlen+0xc>
    2324:	00074783          	lbu	a5,0(a4)
    2328:	00170713          	addi	a4,a4,1
    232c:	00377693          	andi	a3,a4,3
    2330:	fe0798e3          	bnez	a5,2320 <strlen+0x5c>
    2334:	40a70733          	sub	a4,a4,a0
    2338:	fff70513          	addi	a0,a4,-1
    233c:	00008067          	ret
    2340:	ffd78513          	addi	a0,a5,-3
    2344:	00008067          	ret
    2348:	ffc78513          	addi	a0,a5,-4
    234c:	00008067          	ret
