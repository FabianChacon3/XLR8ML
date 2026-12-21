
C:\Users\Fabia\AppData\Local\Temp\afib-autotile-autotile-e17486661f\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x23c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	5f038393          	addi	t2,t2,1520 # 2624 <__crt0_copy_data_src_begin>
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
     124:	f6440413          	addi	s0,s0,-156 # 2084 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	f5c48493          	addi	s1,s1,-164 # 2084 <__fini_array_end>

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
     148:	47060613          	addi	a2,a2,1136 # 5b4 <main>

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
     184:	f0440413          	addi	s0,s0,-252 # 2084 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	efc48493          	addi	s1,s1,-260 # 2084 <__fini_array_end>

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
     1e4:	ffe70713          	addi	a4,a4,-2
     1e8:	00173713          	seqz	a4,a4
     1ec:	00c69693          	slli	a3,a3,0xc
     1f0:	00671713          	slli	a4,a4,0x6
     1f4:	00001837          	lui	a6,0x1
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     1f8:	ff010113          	addi	sp,sp,-16
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1fc:	00d76733          	or	a4,a4,a3
     200:	f0980813          	addi	a6,a6,-247 # f09 <main+0x955>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     204:	00812423          	sw	s0,8(sp)
     208:	00912223          	sw	s1,4(sp)
     20c:	01212023          	sw	s2,0(sp)
     210:	00112623          	sw	ra,12(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     214:	f0000437          	lui	s0,0xf0000
     218:	01076733          	or	a4,a4,a6
     21c:	00e42623          	sw	a4,12(s0) # f000000c <__crt0_stack_top+0x6fff000c>
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     220:	0ec18813          	addi	a6,gp,236 # 800008ec <q_bias>
     224:	00082703          	lw	a4,0(a6)
     228:	f0000e37          	lui	t3,0xf0000
     22c:	40ee2023          	sw	a4,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     230:	0e018693          	addi	a3,gp,224 # 800008e0 <q_mult>
     234:	0006a703          	lw	a4,0(a3)
     238:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     23c:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     240:	44e32023          	sw	a4,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     244:	0d418713          	addi	a4,gp,212 # 800008d4 <q_shift>
     248:	00072e83          	lw	t4,0(a4)
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     24c:	00879793          	slli	a5,a5,0x8
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     250:	00050913          	mv	s2,a0
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     254:	41d00eb3          	neg	t4,t4
     258:	49d8a023          	sw	t4,1152(a7) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     25c:	00482e83          	lw	t4,4(a6)
     260:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     264:	f0000837          	lui	a6,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     268:	41d8a223          	sw	t4,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     26c:	0046a683          	lw	a3,4(a3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     270:	00010eb7          	lui	t4,0x10
     274:	f00e8e93          	addi	t4,t4,-256 # ff00 <__crt0_copy_data_src_begin+0xd8dc>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     278:	44d82223          	sw	a3,1092(a6) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     27c:	00472683          	lw	a3,4(a4)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     280:	01d7f7b3          	and	a5,a5,t4
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     284:	f0000737          	lui	a4,0xf0000
     288:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     28c:	007f0eb7          	lui	t4,0x7f0
     290:	01d7e7b3          	or	a5,a5,t4
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     294:	48d72223          	sw	a3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, const uint32_t *w,
     298:	00060493          	mv	s1,a2
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     29c:	4cf42023          	sw	a5,1216(s0)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     2a0:	01000613          	li	a2,16
     2a4:	f0001537          	lui	a0,0xf0001
     2a8:	f19ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     2ac:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     2b0:	01242823          	sw	s2,16(s0)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     2b4:	00942a23          	sw	s1,20(s0)

#ifdef AFIB_AUTOTILE
    (void)len_out;
    regs[REG_LAYER_START] = 7U;
     2b8:	00700793          	li	a5,7
     2bc:	00f42c23          	sw	a5,24(s0)
     2c0:	00004737          	lui	a4,0x4
    uint32_t polls = 0, status = 0;
    do {
        status = regs[REG_STATUS];
     2c4:	f00006b7          	lui	a3,0xf0000
     2c8:	0080006f          	j	2d0 <conv1d_hw_min.constprop.0+0xec>
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     2cc:	02070a63          	beqz	a4,300 <conv1d_hw_min.constprop.0+0x11c>
        status = regs[REG_STATUS];
     2d0:	0046a783          	lw	a5,4(a3) # f0000004 <__crt0_stack_top+0x6fff0004>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     2d4:	fff70713          	addi	a4,a4,-1 # 3fff <__crt0_copy_data_src_begin+0x19db>
     2d8:	0017f793          	andi	a5,a5,1
     2dc:	fe0788e3          	beqz	a5,2cc <conv1d_hw_min.constprop.0+0xe8>
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
        if ((status & 1U) == 0U) return 1;
    }
#endif
    __asm__ volatile ("fence" ::: "memory");
     2e0:	0ff0000f          	fence
    return 0;
}
     2e4:	00c12083          	lw	ra,12(sp)
     2e8:	00812403          	lw	s0,8(sp)
     2ec:	00412483          	lw	s1,4(sp)
     2f0:	00012903          	lw	s2,0(sp)
    return 0;
     2f4:	00000513          	li	a0,0
}
     2f8:	01010113          	addi	sp,sp,16
     2fc:	00008067          	ret
     300:	00c12083          	lw	ra,12(sp)
     304:	00812403          	lw	s0,8(sp)
     308:	00412483          	lw	s1,4(sp)
     30c:	00012903          	lw	s2,0(sp)
    if ((status & 1U) == 0U) return 1;
     310:	00100513          	li	a0,1
}
     314:	01010113          	addi	sp,sp,16
     318:	00008067          	ret

0000031c <dense_3.constprop.0>:
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     31c:	fe010113          	addi	sp,sp,-32
    for (uint32_t c = 0; c < 3U; ++c) {
     320:	000012b7          	lui	t0,0x1
     324:	80001337          	lui	t1,0x80001
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     328:	00812e23          	sw	s0,28(sp)
     32c:	00912c23          	sw	s1,24(sp)
     330:	01212a23          	sw	s2,20(sp)
     334:	01312823          	sw	s3,16(sp)
     338:	01412623          	sw	s4,12(sp)
     33c:	0ec18f13          	addi	t5,gp,236 # 800008ec <q_bias>
     340:	0e018e93          	addi	t4,gp,224 # 800008e0 <q_mult>
     344:	0d418e13          	addi	t3,gp,212 # 800008d4 <q_shift>
     348:	8f830313          	addi	t1,t1,-1800 # 800008f8 <w_buf>
     34c:	00000f93          	li	t6,0
     350:	40250893          	addi	a7,a0,1026 # f0001402 <__crt0_stack_top+0x6fff1402>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     354:	400004b7          	lui	s1,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     358:	00100413          	li	s0,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     35c:	f8000393          	li	t2,-128
     360:	07f00913          	li	s2,127
    for (uint32_t c = 0; c < 3U; ++c) {
     364:	c0628293          	addi	t0,t0,-1018 # c06 <main+0x652>
        for (uint32_t i = 0; i < flat_len; ++i)
     368:	00050793          	mv	a5,a0
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     36c:	00030693          	mv	a3,t1
        int32_t sum = 0;
     370:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
     374:	00078703          	lb	a4,0(a5)
     378:	00068803          	lb	a6,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
     37c:	00178793          	addi	a5,a5,1
     380:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
     384:	03070733          	mul	a4,a4,a6
     388:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
     38c:	fef894e3          	bne	a7,a5,374 <dense_3.constprop.0+0x58>
    const int32_t corrected = raw + q_bias[ch];
     390:	000f2703          	lw	a4,0(t5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     394:	000ea783          	lw	a5,0(t4) # 7f0000 <__neorv32_ram_size+0x7e0000>
    const uint32_t shift = q_shift[ch];
     398:	000e2983          	lw	s3,0(t3)
    const int32_t corrected = raw + q_bias[ch];
     39c:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3a0:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     3a4:	01341a33          	sll	s4,s0,s3
     3a8:	fffa0a13          	addi	s4,s4,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3ac:	001a5693          	srli	a3,s4,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3b0:	f8000813          	li	a6,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3b4:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     3b8:	009707b3          	add	a5,a4,s1
     3bc:	00e7b733          	sltu	a4,a5,a4
     3c0:	01f7d793          	srli	a5,a5,0x1f
     3c4:	00c70733          	add	a4,a4,a2
     3c8:	00171713          	slli	a4,a4,0x1
     3cc:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3d0:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3d4:	00fa7a33          	and	s4,s4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3d8:	00e68733          	add	a4,a3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3dc:	01473733          	sltu	a4,a4,s4
     3e0:	4137d7b3          	sra	a5,a5,s3
     3e4:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3e8:	0077ca63          	blt	a5,t2,3fc <dense_3.constprop.0+0xe0>
     3ec:	07f00813          	li	a6,127
     3f0:	00f94663          	blt	s2,a5,3fc <dense_3.constprop.0+0xe0>
     3f4:	01879813          	slli	a6,a5,0x18
     3f8:	41885813          	srai	a6,a6,0x18
        out[c] = requant_sample(sum, c, -128);
     3fc:	01058023          	sb	a6,0(a1)
    for (uint32_t c = 0; c < 3U; ++c) {
     400:	402f8f93          	addi	t6,t6,1026
     404:	00158593          	addi	a1,a1,1
     408:	004f0f13          	addi	t5,t5,4
     40c:	004e8e93          	addi	t4,t4,4
     410:	004e0e13          	addi	t3,t3,4
     414:	40230313          	addi	t1,t1,1026
     418:	f45f98e3          	bne	t6,t0,368 <dense_3.constprop.0+0x4c>
}
     41c:	01c12403          	lw	s0,28(sp)
     420:	01812483          	lw	s1,24(sp)
     424:	01412903          	lw	s2,20(sp)
     428:	01012983          	lw	s3,16(sp)
     42c:	00c12a03          	lw	s4,12(sp)
     430:	02010113          	addi	sp,sp,32
     434:	00008067          	ret

00000438 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     438:	00052603          	lw	a2,0(a0)
     43c:	00196737          	lui	a4,0x196
     440:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18660d>
     444:	02e60633          	mul	a2,a2,a4
     448:	3c6ef7b7          	lui	a5,0x3c6ef
     44c:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     450:	0ec18313          	addi	t1,gp,236 # 800008ec <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     454:	40000e37          	lui	t3,0x40000
     458:	fffe0693          	addi	a3,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     45c:	0e018893          	addi	a7,gp,224 # 800008e0 <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     460:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     464:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     468:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     46c:	80058613          	addi	a2,a1,-2048
     470:	00c32023          	sw	a2,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     474:	00052603          	lw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     478:	0d418813          	addi	a6,gp,212 # 800008d4 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     47c:	02e60633          	mul	a2,a2,a4
     480:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     484:	00d675b3          	and	a1,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     488:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     48c:	01c5e633          	or	a2,a1,t3
     490:	00c8a023          	sw	a2,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     494:	00052603          	lw	a2,0(a0)
     498:	02e60633          	mul	a2,a2,a4
     49c:	00f60633          	add	a2,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4a0:	01865593          	srli	a1,a2,0x18
     4a4:	0075f593          	andi	a1,a1,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4a8:	00c52023          	sw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4ac:	00558613          	addi	a2,a1,5
     4b0:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4b4:	00052603          	lw	a2,0(a0)
     4b8:	02e60633          	mul	a2,a2,a4
     4bc:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4c0:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4c4:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4c8:	80058613          	addi	a2,a1,-2048
     4cc:	00c32223          	sw	a2,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4d0:	00052603          	lw	a2,0(a0)
     4d4:	02e60633          	mul	a2,a2,a4
     4d8:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     4dc:	00d676b3          	and	a3,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4e0:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     4e4:	01c6e6b3          	or	a3,a3,t3
     4e8:	00d8a223          	sw	a3,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4ec:	00052683          	lw	a3,0(a0)
     4f0:	02e68733          	mul	a4,a3,a4
     4f4:	00f707b3          	add	a5,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4f8:	0187d713          	srli	a4,a5,0x18
     4fc:	00777713          	andi	a4,a4,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     500:	00f52023          	sw	a5,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     504:	00570793          	addi	a5,a4,5
     508:	00f82223          	sw	a5,4(a6)
}
     50c:	00008067          	ret

00000510 <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     510:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
     514:	0006a783          	lw	a5,0(a3)
     518:	f0000337          	lui	t1,0xf0000
     51c:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     520:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
     524:	00072783          	lw	a5,0(a4)
     528:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     52c:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     530:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     534:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
     538:	0007ae03          	lw	t3,0(a5)
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     53c:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     540:	41c00e33          	neg	t3,t3
     544:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     548:	0046ae03          	lw	t3,4(a3)
     54c:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     550:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     554:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     558:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     55c:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     560:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     564:	0047a783          	lw	a5,4(a5)
     568:	40f00e33          	neg	t3,a5
     56c:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     570:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     574:	007f0737          	lui	a4,0x7f0
     578:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     57c:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     580:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     584:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     588:	00001737          	lui	a4,0x1
     58c:	12c7a623          	sw	a2,300(a5)
     590:	80070713          	addi	a4,a4,-2048 # 800 <main+0x24c>
     594:	0080006f          	j	59c <preact_relu_dmem_min.constprop.0.isra.0+0x8c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     598:	00070a63          	beqz	a4,5ac <preact_relu_dmem_min.constprop.0.isra.0+0x9c>
        status = regs[REG_VDMEM_CTRL];
     59c:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     5a0:	fff70713          	addi	a4,a4,-1
     5a4:	0017f793          	andi	a5,a5,1
     5a8:	fe0788e3          	beqz	a5,598 <preact_relu_dmem_min.constprop.0.isra.0+0x88>
    __asm__ volatile ("fence" ::: "memory");
     5ac:	0ff0000f          	fence
}
     5b0:	00008067          	ret

000005b4 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     5b4:	f9010113          	addi	sp,sp,-112
     5b8:	06112623          	sw	ra,108(sp)
     5bc:	06812423          	sw	s0,104(sp)
     5c0:	06912223          	sw	s1,100(sp)
     5c4:	07212023          	sw	s2,96(sp)
     5c8:	05312e23          	sw	s3,92(sp)
     5cc:	05412c23          	sw	s4,88(sp)
     5d0:	05512a23          	sw	s5,84(sp)
     5d4:	05612823          	sw	s6,80(sp)
     5d8:	05712623          	sw	s7,76(sp)
     5dc:	05812423          	sw	s8,72(sp)
     5e0:	05912223          	sw	s9,68(sp)
     5e4:	05a12023          	sw	s10,64(sp)
     5e8:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     5ec:	4a8010ef          	jal	1a94 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     5f0:	000055b7          	lui	a1,0x5
     5f4:	00000613          	li	a2,0
     5f8:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x24dc>
     5fc:	fff50537          	lui	a0,0xfff50
     600:	548010ef          	jal	1b48 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     604:	00100793          	li	a5,1
     608:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     60c:	80003ab7          	lui	s5,0x80003
     610:	00001637          	lui	a2,0x1
     614:	80160613          	addi	a2,a2,-2047 # 801 <main+0x24d>
     618:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     61c:	00196537          	lui	a0,0x196
     620:	3c6ef5b7          	lui	a1,0x3c6ef
     624:	508a8713          	addi	a4,s5,1288 # 80003508 <buf0>
     628:	00c70633          	add	a2,a4,a2
     62c:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     630:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     634:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     638:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     63c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     640:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     644:	0187d693          	srli	a3,a5,0x18
     648:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     64c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     650:	fee614e3          	bne	a2,a4,638 <main+0x84>
     654:	80000737          	lui	a4,0x80000
     658:	41470b93          	addi	s7,a4,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     65c:	001965b7          	lui	a1,0x196
     660:	3c6ef637          	lui	a2,0x3c6ef
     664:	020b8513          	addi	a0,s7,32
    for (uint32_t i = 0; i < count; ++i)
     668:	41470713          	addi	a4,a4,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     66c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     670:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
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
     68c:	fee514e3          	bne	a0,a4,674 <main+0xc0>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     690:	02c10513          	addi	a0,sp,44
     694:	02f12623          	sw	a5,44(sp)
     698:	da1ff0ef          	jal	438 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     69c:	0ec18b13          	addi	s6,gp,236 # 800008ec <q_bias>
     6a0:	0e018913          	addi	s2,gp,224 # 800008e0 <q_mult>
     6a4:	0d418a13          	addi	s4,gp,212 # 800008d4 <q_shift>
     6a8:	0e01af03          	lw	t5,224(gp) # 800008e0 <q_mult>
     6ac:	00492e83          	lw	t4,4(s2)
     6b0:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     6b4:	0ec1a283          	lw	t0,236(gp) # 800008ec <q_bias>
     6b8:	004b2f83          	lw	t6,4(s6)
     6bc:	004a2683          	lw	a3,4(s4)
     6c0:	80000537          	lui	a0,0x80000
     6c4:	02c12783          	lw	a5,44(sp)
     6c8:	00050713          	mv	a4,a0
     6cc:	00050413          	mv	s0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6d0:	001965b7          	lui	a1,0x196
     6d4:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6d8:	40000e37          	lui	t3,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6dc:	00552023          	sw	t0,0(a0) # 80000000 <min_qparams.0>
     6e0:	01e72623          	sw	t5,12(a4)
     6e4:	01d72823          	sw	t4,16(a4)
     6e8:	01072c23          	sw	a6,24(a4)
     6ec:	00050493          	mv	s1,a0
     6f0:	01f72223          	sw	t6,4(a4)
     6f4:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     6f8:	080b8813          	addi	a6,s7,128
     6fc:	04840f13          	addi	t5,s0,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     700:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     704:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     708:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     70c:	fffe0e93          	addi	t4,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     710:	fc080713          	addi	a4,a6,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     714:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     718:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     71c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     720:	0187d693          	srli	a3,a5,0x18
     724:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     728:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     72c:	fee814e3          	bne	a6,a4,714 <main+0x160>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     730:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     734:	02450513          	addi	a0,a0,36
     738:	04080813          	addi	a6,a6,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     73c:	00c787b3          	add	a5,a5,a2
     740:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     744:	0147d793          	srli	a5,a5,0x14
     748:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     74c:	00f52023          	sw	a5,0(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     750:	00c70733          	add	a4,a4,a2
     754:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     758:	01d77733          	and	a4,a4,t4
     75c:	01c76733          	or	a4,a4,t3
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     760:	00e52623          	sw	a4,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     764:	00c787b3          	add	a5,a5,a2
     768:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     76c:	0187d793          	srli	a5,a5,0x18
     770:	0077f793          	andi	a5,a5,7
     774:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     778:	00f52c23          	sw	a5,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     77c:	00c707b3          	add	a5,a4,a2
     780:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     784:	0147d793          	srli	a5,a5,0x14
     788:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     78c:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     790:	00c70733          	add	a4,a4,a2
     794:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     798:	01d77733          	and	a4,a4,t4
     79c:	01c76733          	or	a4,a4,t3
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7a0:	00e52823          	sw	a4,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7a4:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     7a8:	0187d713          	srli	a4,a5,0x18
     7ac:	00777713          	andi	a4,a4,7
     7b0:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7b4:	00e52e23          	sw	a4,28(a0)
        for (uint32_t k = 0; k < 2U; ++k) {
     7b8:	f4af1ce3          	bne	t5,a0,710 <main+0x15c>
     7bc:	100b8d13          	addi	s10,s7,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7c0:	001966b7          	lui	a3,0x196
     7c4:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7c8:	400003b7          	lui	t2,0x40000
     7cc:	800002b7          	lui	t0,0x80000
     7d0:	01a12423          	sw	s10,8(sp)
     7d4:	06c28293          	addi	t0,t0,108 # 8000006c <min_qparams.0+0x6c>
        for (uint32_t k = 0; k < 2U; ++k) {
     7d8:	00300c93          	li	s9,3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7dc:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     7e0:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7e4:	fff38b93          	addi	s7,t2,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     7e8:	00100d93          	li	s11,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     7ec:	01300093          	li	ra,19
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7f0:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7f4:	000d0513          	mv	a0,s10
     7f8:	00028893          	mv	a7,t0
     7fc:	00200313          	li	t1,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     800:	00e787b3          	add	a5,a5,a4
     804:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     808:	0147d793          	srli	a5,a5,0x14
     80c:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     810:	00f2a023          	sw	a5,0(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     814:	00e60633          	add	a2,a2,a4
     818:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     81c:	01767633          	and	a2,a2,s7
     820:	00766633          	or	a2,a2,t2
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     824:	00c2a623          	sw	a2,12(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     828:	00e787b3          	add	a5,a5,a4
     82c:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     830:	0187d793          	srli	a5,a5,0x18
     834:	0077f793          	andi	a5,a5,7
     838:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     83c:	00f2ac23          	sw	a5,24(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     840:	00e607b3          	add	a5,a2,a4
     844:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     848:	0147d793          	srli	a5,a5,0x14
     84c:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     850:	00f2a223          	sw	a5,4(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     854:	00e60633          	add	a2,a2,a4
     858:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     85c:	01767633          	and	a2,a2,s7
     860:	00766633          	or	a2,a2,t2
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     864:	00c2a823          	sw	a2,16(t0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     868:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     86c:	0187d613          	srli	a2,a5,0x18
     870:	00767613          	andi	a2,a2,7
     874:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     878:	00c2ae23          	sw	a2,28(t0)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     87c:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     880:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     884:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     888:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     88c:	0187d593          	srli	a1,a5,0x18
     890:	f8058593          	addi	a1,a1,-128
        dst[i] = lcg_i8(state);
     894:	feb60fa3          	sb	a1,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     898:	fea614e3          	bne	a2,a0,880 <main+0x2cc>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     89c:	02d787b3          	mul	a5,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     8a0:	04060513          	addi	a0,a2,64
     8a4:	02488893          	addi	a7,a7,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8a8:	00e787b3          	add	a5,a5,a4
     8ac:	02d78eb3          	mul	t4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8b0:	0147d793          	srli	a5,a5,0x14
     8b4:	80078f13          	addi	t5,a5,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8b8:	01e8a023          	sw	t5,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8bc:	00ee8eb3          	add	t4,t4,a4
     8c0:	02de87b3          	mul	a5,t4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8c4:	017efeb3          	and	t4,t4,s7
     8c8:	007eeeb3          	or	t4,t4,t2
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8cc:	01d8a623          	sw	t4,12(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8d0:	00e787b3          	add	a5,a5,a4
     8d4:	02d785b3          	mul	a1,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8d8:	0187d613          	srli	a2,a5,0x18
     8dc:	00767613          	andi	a2,a2,7
     8e0:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8e4:	00c8ac23          	sw	a2,24(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8e8:	00e587b3          	add	a5,a1,a4
     8ec:	02d785b3          	mul	a1,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8f0:	0147d793          	srli	a5,a5,0x14
     8f4:	80078e13          	addi	t3,a5,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8f8:	01c8a223          	sw	t3,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8fc:	00e585b3          	add	a1,a1,a4
     900:	02d587b3          	mul	a5,a1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     904:	0175f5b3          	and	a1,a1,s7
     908:	0075e833          	or	a6,a1,t2
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     90c:	0108a823          	sw	a6,16(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     910:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     914:	0187df93          	srli	t6,a5,0x18
     918:	007fff93          	andi	t6,t6,7
     91c:	005f8f93          	addi	t6,t6,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     920:	01f8ae23          	sw	t6,28(a7)
            for (uint32_t k = 0; k < 2U; ++k) {
     924:	01b30663          	beq	t1,s11,930 <main+0x37c>
     928:	00100313          	li	t1,1
     92c:	f51ff06f          	j	87c <main+0x2c8>
     930:	002c8c93          	addi	s9,s9,2
        for (uint32_t b = 0; b < 8U; ++b) {
     934:	06c28293          	addi	t0,t0,108
     938:	080d0d13          	addi	s10,s10,128
     93c:	ea1c9ae3          	bne	s9,ra,7f0 <main+0x23c>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     940:	02c10513          	addi	a0,sp,44
     944:	01eb2023          	sw	t5,0(s6)
     948:	01d92023          	sw	t4,0(s2)
     94c:	00ca2023          	sw	a2,0(s4)
     950:	01cb2223          	sw	t3,4(s6)
     954:	01092223          	sw	a6,4(s2)
     958:	02f12623          	sw	a5,44(sp)
     95c:	01fa2223          	sw	t6,4(s4)
     960:	ad9ff0ef          	jal	438 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     964:	0e01ae83          	lw	t4,224(gp) # 800008e0 <q_mult>
     968:	0ec1af83          	lw	t6,236(gp) # 800008ec <q_bias>
     96c:	004b2f03          	lw	t5,4(s6)
     970:	00492e03          	lw	t3,4(s2)
     974:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     978:	004a2683          	lw	a3,4(s4)
     97c:	00001537          	lui	a0,0x1
     980:	80001737          	lui	a4,0x80001
     984:	02c12783          	lw	a5,44(sp)
     988:	8f870713          	addi	a4,a4,-1800 # 800008f8 <w_buf>
     98c:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x652>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     990:	00196637          	lui	a2,0x196
     994:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     998:	3df4a623          	sw	t6,972(s1) # 400003cc <__neorv32_ram_size+0x3fff03cc>
     99c:	3de4a823          	sw	t5,976(s1)
     9a0:	3dd4ac23          	sw	t4,984(s1)
     9a4:	3dc4ae23          	sw	t3,988(s1)
     9a8:	3f04a223          	sw	a6,996(s1)
     9ac:	3ed4a423          	sw	a3,1000(s1)
    for (uint32_t i = 0; i < count; ++i)
     9b0:	00a70533          	add	a0,a4,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b4:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     9b8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     9bc:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     9c0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9c4:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     9c8:	0187d693          	srli	a3,a5,0x18
     9cc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     9d0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     9d4:	fea714e3          	bne	a4,a0,9bc <main+0x408>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9d8:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     9dc:	40000737          	lui	a4,0x40000
     9e0:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9e4:	00b787b3          	add	a5,a5,a1
     9e8:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     9ec:	0147d793          	srli	a5,a5,0x14
     9f0:	80078793          	addi	a5,a5,-2048
     9f4:	00fb2023          	sw	a5,0(s6)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9f8:	3ef4a823          	sw	a5,1008(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9fc:	00b50533          	add	a0,a0,a1
     a00:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a04:	00d57533          	and	a0,a0,a3
     a08:	00e56533          	or	a0,a0,a4
     a0c:	00a92023          	sw	a0,0(s2)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a10:	3ea4ae23          	sw	a0,1020(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a14:	00b787b3          	add	a5,a5,a1
     a18:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a1c:	0187d793          	srli	a5,a5,0x18
     a20:	0077f793          	andi	a5,a5,7
     a24:	00578793          	addi	a5,a5,5
     a28:	00fa2023          	sw	a5,0(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a2c:	40f4a423          	sw	a5,1032(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a30:	00b507b3          	add	a5,a0,a1
     a34:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a38:	0147d793          	srli	a5,a5,0x14
     a3c:	80078793          	addi	a5,a5,-2048
     a40:	00fb2223          	sw	a5,4(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a44:	3ef4aa23          	sw	a5,1012(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a48:	00b50533          	add	a0,a0,a1
     a4c:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a50:	00d57533          	and	a0,a0,a3
     a54:	00e56533          	or	a0,a0,a4
     a58:	00a92223          	sw	a0,4(s2)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a5c:	40a4a023          	sw	a0,1024(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a60:	00b787b3          	add	a5,a5,a1
     a64:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a68:	0187d793          	srli	a5,a5,0x18
     a6c:	0077f793          	andi	a5,a5,7
     a70:	00578793          	addi	a5,a5,5
     a74:	00fa2223          	sw	a5,4(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a78:	40f4a623          	sw	a5,1036(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a7c:	00b507b3          	add	a5,a0,a1
     a80:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a84:	0147d793          	srli	a5,a5,0x14
     a88:	80078793          	addi	a5,a5,-2048
     a8c:	00fb2423          	sw	a5,8(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a90:	3ef4ac23          	sw	a5,1016(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a94:	00b50533          	add	a0,a0,a1
     a98:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a9c:	00d57533          	and	a0,a0,a3
     aa0:	00e56733          	or	a4,a0,a4
     aa4:	00e92423          	sw	a4,8(s2)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     aa8:	40e4a223          	sw	a4,1028(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aac:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ab0:	0187d713          	srli	a4,a5,0x18
     ab4:	00777713          	andi	a4,a4,7
     ab8:	00570713          	addi	a4,a4,5
     abc:	00ea2423          	sw	a4,8(s4)
    for (uint32_t c = 0; c < ch; ++c) {
     ac0:	02f12623          	sw	a5,44(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ac4:	40e4a823          	sw	a4,1040(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ac8:	b00027f3          	csrr	a5,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     acc:	0004a683          	lw	a3,0(s1)
     ad0:	00c4a803          	lw	a6,12(s1)
     ad4:	0184a503          	lw	a0,24(s1)
     ad8:	0104a603          	lw	a2,16(s1)
     adc:	0044a583          	lw	a1,4(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ae0:	00f12e23          	sw	a5,28(sp)
    LOAD_MIN_QP(qi, 2U); ++qi;
     ae4:	01c4a783          	lw	a5,28(s1)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ae8:	00802737          	lui	a4,0x802
    LOAD_MIN_QP(qi, 2U); ++qi;
     aec:	0f01a023          	sw	a6,224(gp) # 800008e0 <q_mult>
     af0:	0ca1aa23          	sw	a0,212(gp) # 800008d4 <q_shift>
     af4:	00db2023          	sw	a3,0(s6)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     af8:	f0000cb7          	lui	s9,0xf0000
     afc:	f0870713          	addi	a4,a4,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
     b00:	00eca623          	sw	a4,12(s9) # f000000c <__crt0_stack_top+0x6fff000c>
    LOAD_MIN_QP(qi, 2U); ++qi;
     b04:	00bb2223          	sw	a1,4(s6)
     b08:	00c92223          	sw	a2,4(s2)
     b0c:	00fa2223          	sw	a5,4(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     b10:	f0000eb7          	lui	t4,0xf0000
     b14:	40dea023          	sw	a3,1024(t4) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     b18:	00092683          	lw	a3,0(s2)
     b1c:	f0000e37          	lui	t3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b20:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     b24:	44de2023          	sw	a3,1088(t3) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b28:	000a2683          	lw	a3,0(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     b2c:	f0000837          	lui	a6,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b30:	40f007b3          	neg	a5,a5
     b34:	40d006b3          	neg	a3,a3
     b38:	48d72023          	sw	a3,1152(a4) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     b3c:	40b82223          	sw	a1,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     b40:	f00006b7          	lui	a3,0xf0000
     b44:	44c6a223          	sw	a2,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b48:	f0000737          	lui	a4,0xf0000
     b4c:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     b50:	007f07b7          	lui	a5,0x7f0
     b54:	4cfca023          	sw	a5,1216(s9)
    copy_words_min(regs + REG_WEIGHT, w, w_words);
     b58:	800007b7          	lui	a5,0x80000
     b5c:	00800613          	li	a2,8
     b60:	41478593          	addi	a1,a5,1044 # 80000414 <min_conv_w.1>
     b64:	f0001537          	lui	a0,0xf0001
     b68:	e58ff0ef          	jal	1c0 <copy_words_min>
    __asm__ volatile ("fence" ::: "memory");
     b6c:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     b70:	800037b7          	lui	a5,0x80003
     b74:	50878793          	addi	a5,a5,1288 # 80003508 <buf0>
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     b78:	80002c37          	lui	s8,0x80002
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     b7c:	00fca823          	sw	a5,16(s9)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     b80:	504c0b93          	addi	s7,s8,1284 # 80002504 <buf1>
     b84:	017caa23          	sw	s7,20(s9)
    regs[REG_LAYER_START] = 7U;
     b88:	00700793          	li	a5,7
     b8c:	00fcac23          	sw	a5,24(s9)
     b90:	00004737          	lui	a4,0x4
        status = regs[REG_STATUS];
     b94:	f00006b7          	lui	a3,0xf0000
     b98:	0080006f          	j	ba0 <main+0x5ec>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     b9c:	36070e63          	beqz	a4,f18 <main+0x964>
        status = regs[REG_STATUS];
     ba0:	0046a783          	lw	a5,4(a3) # f0000004 <__crt0_stack_top+0x6fff0004>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     ba4:	fff70713          	addi	a4,a4,-1 # 3fff <__crt0_copy_data_src_begin+0x19db>
     ba8:	0017f793          	andi	a5,a5,1
     bac:	fe0788e3          	beqz	a5,b9c <main+0x5e8>
    __asm__ volatile ("fence" ::: "memory");
     bb0:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     bb4:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     bb8:	80001cb7          	lui	s9,0x80001
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     bbc:	1376a023          	sw	s7,288(a3)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     bc0:	500c8c93          	addi	s9,s9,1280 # 80001500 <buf_skip>
    regs[REG_VDMEM_CTRL] = ctrl;
     bc4:	000807b7          	lui	a5,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     bc8:	1396a423          	sw	s9,296(a3)
    regs[REG_VDMEM_CTRL] = ctrl;
     bcc:	10a78793          	addi	a5,a5,266 # 8010a <__neorv32_ram_size+0x7010a>
     bd0:	00001737          	lui	a4,0x1
     bd4:	12f6a623          	sw	a5,300(a3)
     bd8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x24c>
        status = regs[REG_VDMEM_CTRL];
     bdc:	f00006b7          	lui	a3,0xf0000
     be0:	0080006f          	j	be8 <main+0x634>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     be4:	00070a63          	beqz	a4,bf8 <main+0x644>
        status = regs[REG_VDMEM_CTRL];
     be8:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     bec:	fff70713          	addi	a4,a4,-1
     bf0:	0017f793          	andi	a5,a5,1
     bf4:	fe0788e3          	beqz	a5,be4 <main+0x630>
    __asm__ volatile ("fence" ::: "memory");
     bf8:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     bfc:	0244a283          	lw	t0,36(s1)
     c00:	0284af83          	lw	t6,40(s1)
     c04:	0304af03          	lw	t5,48(s1)
     c08:	0344ae83          	lw	t4,52(s1)
     c0c:	03c4ae03          	lw	t3,60(s1)
     c10:	0404a803          	lw	a6,64(s1)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     c14:	000016b7          	lui	a3,0x1
     c18:	800005b7          	lui	a1,0x80000
    LOAD_MIN_QP(qi, 2U); ++qi;
     c1c:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     c20:	00000793          	li	a5,0
     c24:	00100713          	li	a4,1
     c28:	80168693          	addi	a3,a3,-2047 # 801 <main+0x24d>
     c2c:	508a8613          	addi	a2,s5,1288
     c30:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     c34:	504c0513          	addi	a0,s8,1284
    LOAD_MIN_QP(qi, 2U); ++qi;
     c38:	01fb2223          	sw	t6,4(s6)
     c3c:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     c40:	01d92223          	sw	t4,4(s2)
     c44:	0dc1aa23          	sw	t3,212(gp) # 800008d4 <q_shift>
     c48:	010a2223          	sw	a6,4(s4)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     c4c:	d98ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     c50:	2c051c63          	bnez	a0,f28 <main+0x974>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     c54:	0484a283          	lw	t0,72(s1)
     c58:	04c4af83          	lw	t6,76(s1)
     c5c:	0544af03          	lw	t5,84(s1)
     c60:	0584ae83          	lw	t4,88(s1)
     c64:	0604ae03          	lw	t3,96(s1)
     c68:	0644a803          	lw	a6,100(s1)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     c6c:	000016b7          	lui	a3,0x1
    LOAD_MIN_QP(qi, 2U); ++qi;
     c70:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     c74:	f8000793          	li	a5,-128
     c78:	00200713          	li	a4,2
     c7c:	80168693          	addi	a3,a3,-2047 # 801 <main+0x24d>
     c80:	504c0613          	addi	a2,s8,1284
     c84:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
     c88:	508a8513          	addi	a0,s5,1288
    LOAD_MIN_QP(qi, 2U); ++qi;
     c8c:	01fb2223          	sw	t6,4(s6)
     c90:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     c94:	01d92223          	sw	t4,4(s2)
     c98:	0dc1aa23          	sw	t3,212(gp) # 800008d4 <q_shift>
     c9c:	010a2223          	sw	a6,4(s4)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     ca0:	d44ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     ca4:	28051263          	bnez	a0,f28 <main+0x974>
    __asm__ volatile ("fence" ::: "memory");
     ca8:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     cac:	f00007b7          	lui	a5,0xf0000
     cb0:	1377a023          	sw	s7,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cb4:	80003737          	lui	a4,0x80003
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     cb8:	1397a223          	sw	s9,292(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cbc:	50870713          	addi	a4,a4,1288 # 80003508 <buf0>
    regs[REG_VDMEM_CTRL] = ctrl;
     cc0:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cc4:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     cc8:	20168693          	addi	a3,a3,513 # 80201 <__neorv32_ram_size+0x70201>
     ccc:	00001737          	lui	a4,0x1
     cd0:	12d7a623          	sw	a3,300(a5)
     cd4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x24c>
        status = regs[REG_VDMEM_CTRL];
     cd8:	f00006b7          	lui	a3,0xf0000
     cdc:	0080006f          	j	ce4 <main+0x730>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ce0:	00070a63          	beqz	a4,cf4 <main+0x740>
        status = regs[REG_VDMEM_CTRL];
     ce4:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ce8:	fff70713          	addi	a4,a4,-1
     cec:	0017f793          	andi	a5,a5,1
     cf0:	fe0788e3          	beqz	a5,ce0 <main+0x72c>
    __asm__ volatile ("fence" ::: "memory");
     cf4:	0ff0000f          	fence
     cf8:	00300793          	li	a5,3
    regs[REG_VDMEM_CTRL] = ctrl;
     cfc:	00040637          	lui	a2,0x40
    __asm__ volatile ("fence" ::: "memory");
     d00:	00f12823          	sw	a5,16(sp)
     d04:	800037b7          	lui	a5,0x80003
     d08:	50878d93          	addi	s11,a5,1288 # 80003508 <buf0>
     d0c:	40100693          	li	a3,1025
    regs[REG_VDMEM_CTRL] = ctrl;
     d10:	20160613          	addi	a2,a2,513 # 40201 <__neorv32_ram_size+0x30201>
     d14:	000d8c13          	mv	s8,s11
    __asm__ volatile ("fence" ::: "memory");
     d18:	00012623          	sw	zero,12(sp)
     d1c:	00040d93          	mv	s11,s0
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     d20:	00800793          	li	a5,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     d24:	f0000d37          	lui	s10,0xf0000
     d28:	00068413          	mv	s0,a3
     d2c:	00c12c23          	sw	a2,24(sp)
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     d30:	00841713          	slli	a4,s0,0x8
     d34:	00f76ab3          	or	s5,a4,a5
     d38:	002ae793          	ori	a5,s5,2
    __asm__ volatile ("fence" ::: "memory");
     d3c:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     d40:	138d2023          	sw	s8,288(s10) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     d44:	139d2423          	sw	s9,296(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
     d48:	00001737          	lui	a4,0x1
     d4c:	12fd2623          	sw	a5,300(s10)
     d50:	80070713          	addi	a4,a4,-2048 # 800 <main+0x24c>
     d54:	0080006f          	j	d5c <main+0x7a8>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d58:	00070a63          	beqz	a4,d6c <main+0x7b8>
        status = regs[REG_VDMEM_CTRL];
     d5c:	12cd2783          	lw	a5,300(s10)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d60:	fff70713          	addi	a4,a4,-1
     d64:	0017f793          	andi	a5,a5,1
     d68:	fe0788e3          	beqz	a5,d58 <main+0x7a4>
    __asm__ volatile ("fence" ::: "memory");
     d6c:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     d70:	06cdaf03          	lw	t5,108(s11)
     d74:	070dae83          	lw	t4,112(s11)
     d78:	078dae03          	lw	t3,120(s11)
     d7c:	07cda303          	lw	t1,124(s11)
     d80:	084da703          	lw	a4,132(s11)
     d84:	088da783          	lw	a5,136(s11)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     d88:	00040613          	mv	a2,s0
     d8c:	000b8593          	mv	a1,s7
     d90:	000c0513          	mv	a0,s8
        LOAD_MIN_QP(qi, 2U); ++qi;
     d94:	0fe1a623          	sw	t5,236(gp) # 800008ec <q_bias>
     d98:	0fc1a023          	sw	t3,224(gp) # 800008e0 <q_mult>
     d9c:	01db2223          	sw	t4,4(s6)
     da0:	00692223          	sw	t1,4(s2)
     da4:	0ce1aa23          	sw	a4,212(gp) # 800008d4 <q_shift>
     da8:	00fa2223          	sw	a5,4(s4)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     dac:	f64ff0ef          	jal	510 <preact_relu_dmem_min.constprop.0.isra.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     db0:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     db4:	090da283          	lw	t0,144(s11)
     db8:	094daf83          	lw	t6,148(s11)
     dbc:	09cdaf03          	lw	t5,156(s11)
     dc0:	0a0dae83          	lw	t4,160(s11)
     dc4:	0a8dae03          	lw	t3,168(s11)
     dc8:	0acda303          	lw	t1,172(s11)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     dcc:	00000793          	li	a5,0
     dd0:	00100713          	li	a4,1
     dd4:	00040693          	mv	a3,s0
     dd8:	000c0613          	mv	a2,s8
     ddc:	fc058593          	addi	a1,a1,-64
     de0:	000b8513          	mv	a0,s7
        LOAD_MIN_QP(qi, 2U); ++qi;
     de4:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
     de8:	01fb2223          	sw	t6,4(s6)
     dec:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     df0:	01d92223          	sw	t4,4(s2)
     df4:	0dc1aa23          	sw	t3,212(gp) # 800008d4 <q_shift>
     df8:	006a2223          	sw	t1,4(s4)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     dfc:	be8ff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     e00:	12051463          	bnez	a0,f28 <main+0x974>
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
     e04:	0b4da283          	lw	t0,180(s11)
     e08:	0c0daf03          	lw	t5,192(s11)
     e0c:	0b8daf83          	lw	t6,184(s11)
     e10:	0c4dae83          	lw	t4,196(s11)
     e14:	0ccdae03          	lw	t3,204(s11)
     e18:	0d0da303          	lw	t1,208(s11)
     e1c:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
     e20:	01012803          	lw	a6,16(sp)
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
#else
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     e24:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     e28:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     e2c:	f8000793          	li	a5,-128
        LOAD_MIN_QP(qi, 2U); ++qi;
     e30:	00380f13          	addi	t5,a6,3
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     e34:	00100713          	li	a4,1
     e38:	00040693          	mv	a3,s0
     e3c:	000b8613          	mv	a2,s7
     e40:	000c0513          	mv	a0,s8
        LOAD_MIN_QP(qi, 2U); ++qi;
     e44:	01fb2223          	sw	t6,4(s6)
     e48:	01d92223          	sw	t4,4(s2)
     e4c:	0dc1aa23          	sw	t3,212(gp) # 800008d4 <q_shift>
     e50:	006a2223          	sw	t1,4(s4)
     e54:	01e12a23          	sw	t5,20(sp)
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     e58:	b8cff0ef          	jal	1e4 <conv1d_hw_min.constprop.0>
     e5c:	0c051663          	bnez	a0,f28 <main+0x974>
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e60:	003aea93          	ori	s5,s5,3
    __asm__ volatile ("fence" ::: "memory");
     e64:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     e68:	137d2023          	sw	s7,288(s10)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     e6c:	138d2423          	sw	s8,296(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
     e70:	00001737          	lui	a4,0x1
     e74:	01412f03          	lw	t5,20(sp)
     e78:	135d2623          	sw	s5,300(s10)
     e7c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x24c>
     e80:	0080006f          	j	e88 <main+0x8d4>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e84:	00070a63          	beqz	a4,e98 <main+0x8e4>
        status = regs[REG_VDMEM_CTRL];
     e88:	12cd2783          	lw	a5,300(s10)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e8c:	fff70713          	addi	a4,a4,-1
     e90:	0017f793          	andi	a5,a5,1
     e94:	fe0788e3          	beqz	a5,e84 <main+0x8d0>
    __asm__ volatile ("fence" ::: "memory");
     e98:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     e9c:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     ea0:	138d2023          	sw	s8,288(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
     ea4:	01812783          	lw	a5,24(sp)
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     ea8:	139d2223          	sw	s9,292(s10)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     eac:	137d2423          	sw	s7,296(s10)
    regs[REG_VDMEM_CTRL] = ctrl;
     eb0:	00001737          	lui	a4,0x1
     eb4:	12fd2623          	sw	a5,300(s10)
     eb8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x24c>
     ebc:	0080006f          	j	ec4 <main+0x910>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ec0:	00070a63          	beqz	a4,ed4 <main+0x920>
        status = regs[REG_VDMEM_CTRL];
     ec4:	12cd2783          	lw	a5,300(s10)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ec8:	fff70713          	addi	a4,a4,-1
     ecc:	0017f793          	andi	a5,a5,1
     ed0:	fe0788e3          	beqz	a5,ec0 <main+0x90c>
    __asm__ volatile ("fence" ::: "memory");
     ed4:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
     ed8:	00c12783          	lw	a5,12(sp)
     edc:	00800693          	li	a3,8
     ee0:	06cd8d93          	addi	s11,s11,108
     ee4:	00178713          	addi	a4,a5,1
     ee8:	00812783          	lw	a5,8(sp)
     eec:	00e12623          	sw	a4,12(sp)
     ef0:	20100413          	li	s0,513
     ef4:	08078793          	addi	a5,a5,128
     ef8:	00f12423          	sw	a5,8(sp)
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     efc:	00000793          	li	a5,0
    for (uint32_t b = 0; b < 8U; ++b) {
     f00:	06d70663          	beq	a4,a3,f6c <main+0x9b8>
     f04:	000c0713          	mv	a4,s8
     f08:	01e12823          	sw	t5,16(sp)
     f0c:	000b8c13          	mv	s8,s7
     f10:	00070b93          	mv	s7,a4
     f14:	e1dff06f          	j	d30 <main+0x77c>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     f18:	000025b7          	lui	a1,0x2
     f1c:	0d458593          	addi	a1,a1,212 # 20d4 <__fini_array_end+0x50>
     f20:	fff50537          	lui	a0,0xfff50
     f24:	098010ef          	jal	1fbc <neorv32_uart_printf>
     f28:	00100e93          	li	t4,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     f2c:	06c12083          	lw	ra,108(sp)
     f30:	06812403          	lw	s0,104(sp)
     f34:	06412483          	lw	s1,100(sp)
     f38:	06012903          	lw	s2,96(sp)
     f3c:	05c12983          	lw	s3,92(sp)
     f40:	05812a03          	lw	s4,88(sp)
     f44:	05412a83          	lw	s5,84(sp)
     f48:	05012b03          	lw	s6,80(sp)
     f4c:	04c12b83          	lw	s7,76(sp)
     f50:	04812c03          	lw	s8,72(sp)
     f54:	04412c83          	lw	s9,68(sp)
     f58:	04012d03          	lw	s10,64(sp)
     f5c:	03c12d83          	lw	s11,60(sp)
     f60:	000e8513          	mv	a0,t4
     f64:	07010113          	addi	sp,sp,112
     f68:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
     f6c:	02400413          	li	s0,36
     f70:	028f07b3          	mul	a5,t5,s0
     f74:	00a12423          	sw	a0,8(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
     f78:	000c0593          	mv	a1,s8
     f7c:	000b8513          	mv	a0,s7
     f80:	20100613          	li	a2,513
     f84:	01078713          	addi	a4,a5,16
     f88:	00f487b3          	add	a5,s1,a5
    LOAD_MIN_QP(qi, 2U); ++qi;
     f8c:	0007a283          	lw	t0,0(a5)
     f90:	00e48733          	add	a4,s1,a4
     f94:	00c7af03          	lw	t5,12(a5)
     f98:	00872683          	lw	a3,8(a4)
     f9c:	0047af83          	lw	t6,4(a5)
     fa0:	0107a803          	lw	a6,16(a5)
     fa4:	00c72783          	lw	a5,12(a4)
     fa8:	0e51a623          	sw	t0,236(gp) # 800008ec <q_bias>
     fac:	01fb2223          	sw	t6,4(s6)
     fb0:	0fe1a023          	sw	t5,224(gp) # 800008e0 <q_mult>
     fb4:	01092223          	sw	a6,4(s2)
     fb8:	0cd1aa23          	sw	a3,212(gp) # 800008d4 <q_shift>
     fbc:	00fa2223          	sw	a5,4(s4)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
     fc0:	d50ff0ef          	jal	510 <preact_relu_dmem_min.constprop.0.isra.0>
    LOAD_MIN_QP(qi, 2U); ++qi;
     fc4:	01012783          	lw	a5,16(sp)
    LOAD_MIN_QP(qi, 3U); ++qi;
     fc8:	80000737          	lui	a4,0x80000
     fcc:	800006b7          	lui	a3,0x80000
    LOAD_MIN_QP(qi, 2U); ++qi;
     fd0:	00478793          	addi	a5,a5,4
     fd4:	028787b3          	mul	a5,a5,s0
    LOAD_MIN_QP(qi, 3U); ++qi;
     fd8:	01868693          	addi	a3,a3,24 # 80000018 <min_qparams.0+0x18>
     fdc:	00c70713          	addi	a4,a4,12 # 8000000c <min_qparams.0+0xc>
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
     fe0:	02410593          	addi	a1,sp,36
     fe4:	000c0513          	mv	a0,s8
    LOAD_MIN_QP(qi, 3U); ++qi;
     fe8:	00f484b3          	add	s1,s1,a5
     fec:	00e78733          	add	a4,a5,a4
     ff0:	00d787b3          	add	a5,a5,a3
     ff4:	00072f03          	lw	t5,0(a4)
     ff8:	00472803          	lw	a6,4(a4)
     ffc:	00872603          	lw	a2,8(a4)
    1000:	0007a683          	lw	a3,0(a5)
    1004:	0047a703          	lw	a4,4(a5)
    1008:	0004a383          	lw	t2,0(s1)
    100c:	0044a283          	lw	t0,4(s1)
    1010:	0084af83          	lw	t6,8(s1)
    1014:	0087a783          	lw	a5,8(a5)
    1018:	007b2023          	sw	t2,0(s6)
    101c:	005b2223          	sw	t0,4(s6)
    1020:	01fb2423          	sw	t6,8(s6)
    1024:	01e92023          	sw	t5,0(s2)
    1028:	01092223          	sw	a6,4(s2)
    102c:	00c92423          	sw	a2,8(s2)
    1030:	00da2023          	sw	a3,0(s4)
    1034:	00ea2223          	sw	a4,4(s4)
    1038:	00fa2423          	sw	a5,8(s4)
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
    103c:	ae0ff0ef          	jal	31c <dense_3.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1040:	b0002973          	csrr	s2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1044:	02414403          	lbu	s0,36(sp)
    1048:	811ca7b7          	lui	a5,0x811ca
    104c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1050:	010004b7          	lui	s1,0x1000
    1054:	19348493          	addi	s1,s1,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1058:	00f44433          	xor	s0,s0,a5
    105c:	02940433          	mul	s0,s0,s1
    1060:	02514703          	lbu	a4,37(sp)
    1064:	02614783          	lbu	a5,38(sp)
    const uint32_t total_cycles = t_end - t_start;
    1068:	01c12683          	lw	a3,28(sp)
    106c:	40d90933          	sub	s2,s2,a3
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1070:	00e44433          	xor	s0,s0,a4
    1074:	02940433          	mul	s0,s0,s1
    1078:	00f44433          	xor	s0,s0,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    107c:	b00029f3          	csrr	s3,mcycle
    dense_3(p_next->bytes, w_buf.bytes, dense_ref, 1026U);
    1080:	02810593          	addi	a1,sp,40
    1084:	000c0513          	mv	a0,s8
    1088:	a94ff0ef          	jal	31c <dense_3.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    108c:	b0002673          	csrr	a2,mcycle
    LOG("AFIB_DENSE_COMPARE,%u,0,0,0\n", dense_sw_cycles);
    1090:	000025b7          	lui	a1,0x2
    1094:	41360633          	sub	a2,a2,s3
    1098:	08458593          	addi	a1,a1,132 # 2084 <__fini_array_end>
    109c:	fff50537          	lui	a0,0xfff50
    10a0:	71d000ef          	jal	1fbc <neorv32_uart_printf>
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    10a4:	02940833          	mul	a6,s0,s1
    10a8:	02610783          	lb	a5,38(sp)
    10ac:	02510703          	lb	a4,37(sp)
    10b0:	02410683          	lb	a3,36(sp)
    10b4:	000025b7          	lui	a1,0x2
    10b8:	00090613          	mv	a2,s2
    10bc:	0a458593          	addi	a1,a1,164 # 20a4 <__fini_array_end+0x20>
    10c0:	fff50537          	lui	a0,0xfff50
    10c4:	6f9000ef          	jal	1fbc <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    10c8:	000025b7          	lui	a1,0x2
    10cc:	0c458593          	addi	a1,a1,196 # 20c4 <__fini_array_end+0x40>
    10d0:	fff50537          	lui	a0,0xfff50
    10d4:	6e9000ef          	jal	1fbc <neorv32_uart_printf>
    return 0;
    10d8:	00812e83          	lw	t4,8(sp)
    10dc:	e51ff06f          	j	f2c <main+0x978>

000010e0 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    10e0:	000027b7          	lui	a5,0x2
    10e4:	0ec78793          	addi	a5,a5,236 # 20ec <__fini_array_end+0x68>
    10e8:	0047a683          	lw	a3,4(a5)
    10ec:	0087a703          	lw	a4,8(a5)
    10f0:	0007a803          	lw	a6,0(a5)
    10f4:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    10f8:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    10fc:	00d12823          	sw	a3,16(sp)
    1100:	00e12a23          	sw	a4,20(sp)
    1104:	00f12c23          	sw	a5,24(sp)
    1108:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    110c:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1110:	ffe60693          	addi	a3,a2,-2
    1114:	00e00793          	li	a5,14
    tmp[i] = 0;
    1118:	02012023          	sw	zero,32(sp)
    111c:	02012223          	sw	zero,36(sp)
    1120:	02012423          	sw	zero,40(sp)
    1124:	02012623          	sw	zero,44(sp)
    1128:	02012823          	sw	zero,48(sp)
    112c:	02012a23          	sw	zero,52(sp)
    1130:	02012c23          	sw	zero,56(sp)
    1134:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1138:	03f10713          	addi	a4,sp,63
    113c:	04d7e463          	bltu	a5,a3,1184 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1140:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1144:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1148:	00058693          	mv	a3,a1
    114c:	04078793          	addi	a5,a5,64
    1150:	002787b3          	add	a5,a5,sp
    1154:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    1158:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    115c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1160:	fec6f0e3          	bgeu	a3,a2,1140 <neorv32_aux_itoa+0x60>
    1164:	01c10793          	addi	a5,sp,28
    1168:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    116c:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1170:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1174:	00070663          	beqz	a4,1180 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    1178:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    117c:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1180:	fef696e3          	bne	a3,a5,116c <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    1184:	00050023          	sb	zero,0(a0)
}
    1188:	04010113          	addi	sp,sp,64
    118c:	00008067          	ret

00001190 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1190:	34011073          	csrw	mscratch,sp
    1194:	f8010113          	addi	sp,sp,-128
    1198:	00112223          	sw	ra,4(sp)
    119c:	340110f3          	csrrw	ra,mscratch,sp
    11a0:	00112423          	sw	ra,8(sp)
    11a4:	00312623          	sw	gp,12(sp)
    11a8:	00412823          	sw	tp,16(sp)
    11ac:	00512a23          	sw	t0,20(sp)
    11b0:	00612c23          	sw	t1,24(sp)
    11b4:	00712e23          	sw	t2,28(sp)
    11b8:	02812023          	sw	s0,32(sp)
    11bc:	02912223          	sw	s1,36(sp)
    11c0:	02a12423          	sw	a0,40(sp)
    11c4:	02b12623          	sw	a1,44(sp)
    11c8:	02c12823          	sw	a2,48(sp)
    11cc:	02d12a23          	sw	a3,52(sp)
    11d0:	02e12c23          	sw	a4,56(sp)
    11d4:	02f12e23          	sw	a5,60(sp)
    11d8:	05012023          	sw	a6,64(sp)
    11dc:	05112223          	sw	a7,68(sp)
    11e0:	05212423          	sw	s2,72(sp)
    11e4:	05312623          	sw	s3,76(sp)
    11e8:	05412823          	sw	s4,80(sp)
    11ec:	05512a23          	sw	s5,84(sp)
    11f0:	05612c23          	sw	s6,88(sp)
    11f4:	05712e23          	sw	s7,92(sp)
    11f8:	07812023          	sw	s8,96(sp)
    11fc:	07912223          	sw	s9,100(sp)
    1200:	07a12423          	sw	s10,104(sp)
    1204:	07b12623          	sw	s11,108(sp)
    1208:	07c12823          	sw	t3,112(sp)
    120c:	07d12a23          	sw	t4,116(sp)
    1210:	07e12c23          	sw	t5,120(sp)
    1214:	07f12e23          	sw	t6,124(sp)
    1218:	34202573          	csrr	a0,mcause
    121c:	01855593          	srli	a1,a0,0x18
    1220:	01f57613          	andi	a2,a0,31
    1224:	00261613          	slli	a2,a2,0x2
    1228:	00b60633          	add	a2,a2,a1
    122c:	80003517          	auipc	a0,0x80003
    1230:	2e050513          	addi	a0,a0,736 # 8000450c <__neorv32_rte_vector_lut>
    1234:	00a60633          	add	a2,a2,a0
    1238:	00062603          	lw	a2,0(a2)
    123c:	000600e7          	jalr	a2
    1240:	34202573          	csrr	a0,mcause
    1244:	00054c63          	bltz	a0,125c <__neorv32_rte_core+0xcc>
    1248:	00100593          	li	a1,1
    124c:	00b50863          	beq	a0,a1,125c <__neorv32_rte_core+0xcc>
    1250:	341025f3          	csrr	a1,mepc
    1254:	00458513          	addi	a0,a1,4
    1258:	34151073          	csrw	mepc,a0
    125c:	00412083          	lw	ra,4(sp)
    1260:	00c12183          	lw	gp,12(sp)
    1264:	01012203          	lw	tp,16(sp)
    1268:	01412283          	lw	t0,20(sp)
    126c:	01812303          	lw	t1,24(sp)
    1270:	01c12383          	lw	t2,28(sp)
    1274:	02012403          	lw	s0,32(sp)
    1278:	02412483          	lw	s1,36(sp)
    127c:	02812503          	lw	a0,40(sp)
    1280:	02c12583          	lw	a1,44(sp)
    1284:	03012603          	lw	a2,48(sp)
    1288:	03412683          	lw	a3,52(sp)
    128c:	03812703          	lw	a4,56(sp)
    1290:	03c12783          	lw	a5,60(sp)
    1294:	04012803          	lw	a6,64(sp)
    1298:	04412883          	lw	a7,68(sp)
    129c:	04812903          	lw	s2,72(sp)
    12a0:	04c12983          	lw	s3,76(sp)
    12a4:	05012a03          	lw	s4,80(sp)
    12a8:	05412a83          	lw	s5,84(sp)
    12ac:	05812b03          	lw	s6,88(sp)
    12b0:	05c12b83          	lw	s7,92(sp)
    12b4:	06012c03          	lw	s8,96(sp)
    12b8:	06412c83          	lw	s9,100(sp)
    12bc:	06812d03          	lw	s10,104(sp)
    12c0:	06c12d83          	lw	s11,108(sp)
    12c4:	07012e03          	lw	t3,112(sp)
    12c8:	07412e83          	lw	t4,116(sp)
    12cc:	07812f03          	lw	t5,120(sp)
    12d0:	07c12f83          	lw	t6,124(sp)
    12d4:	00812103          	lw	sp,8(sp)
    12d8:	30200073          	mret

000012dc <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    12dc:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    12e4:	02112e23          	sw	ra,60(sp)
    12e8:	02912a23          	sw	s1,52(sp)
    12ec:	03212823          	sw	s2,48(sp)
    12f0:	03312623          	sw	s3,44(sp)
    12f4:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12f8:	00d000ef          	jal	1b04 <neorv32_uart_available>
    12fc:	0c051463          	bnez	a0,13c4 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1300:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1304:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1308:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    130c:	08078e63          	beqz	a5,13a8 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1310:	7f4000ef          	jal	1b04 <neorv32_uart_available>
    1314:	0c051263          	bnez	a0,13d8 <__neorv32_rte_panic+0xfc>
    1318:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    131c:	00b7d713          	srli	a4,a5,0xb
    1320:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1324:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1328:	04070263          	beqz	a4,136c <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    132c:	7d8000ef          	jal	1b04 <neorv32_uart_available>
    1330:	0a051e63          	bnez	a0,13ec <__neorv32_rte_panic+0x110>
    1334:	34202973          	csrr	s2,mcause
  switch (cause) {
    1338:	00b00793          	li	a5,11
    133c:	0527fa63          	bgeu	a5,s2,1390 <__neorv32_rte_panic+0xb4>
    1340:	800007b7          	lui	a5,0x80000
    1344:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1348:	00f907b3          	add	a5,s2,a5
    134c:	01c00713          	li	a4,28
    1350:	0af76863          	bltu	a4,a5,1400 <__neorv32_rte_panic+0x124>
    1354:	00002737          	lui	a4,0x2
    1358:	00279793          	slli	a5,a5,0x2
    135c:	42470713          	addi	a4,a4,1060 # 2424 <__fini_array_end+0x3a0>
    1360:	00e787b3          	add	a5,a5,a4
    1364:	0007a783          	lw	a5,0(a5)
    1368:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    136c:	798000ef          	jal	1b04 <neorv32_uart_available>
    1370:	fc0502e3          	beqz	a0,1334 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    1374:	000025b7          	lui	a1,0x2
    1378:	13058593          	addi	a1,a1,304 # 2130 <__fini_array_end+0xac>
    137c:	fff50537          	lui	a0,0xfff50
    1380:	06d000ef          	jal	1bec <neorv32_uart_puts>
    1384:	34202973          	csrr	s2,mcause
  switch (cause) {
    1388:	00b00793          	li	a5,11
    138c:	fb27eae3          	bltu	a5,s2,1340 <__neorv32_rte_panic+0x64>
    1390:	00002737          	lui	a4,0x2
    1394:	00291793          	slli	a5,s2,0x2
    1398:	49870713          	addi	a4,a4,1176 # 2498 <__fini_array_end+0x414>
    139c:	00e787b3          	add	a5,a5,a4
    13a0:	0007a783          	lw	a5,0(a5)
    13a4:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13a8:	75c000ef          	jal	1b04 <neorv32_uart_available>
    13ac:	f60506e3          	beqz	a0,1318 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    13b0:	000025b7          	lui	a1,0x2
    13b4:	12458593          	addi	a1,a1,292 # 2124 <__fini_array_end+0xa0>
    13b8:	fff50537          	lui	a0,0xfff50
    13bc:	031000ef          	jal	1bec <neorv32_uart_puts>
}
    13c0:	f59ff06f          	j	1318 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    13c4:	000025b7          	lui	a1,0x2
    13c8:	10058593          	addi	a1,a1,256 # 2100 <__fini_array_end+0x7c>
    13cc:	fff50537          	lui	a0,0xfff50
    13d0:	01d000ef          	jal	1bec <neorv32_uart_puts>
}
    13d4:	f2dff06f          	j	1300 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    13d8:	000025b7          	lui	a1,0x2
    13dc:	11c58593          	addi	a1,a1,284 # 211c <__fini_array_end+0x98>
    13e0:	fff50537          	lui	a0,0xfff50
    13e4:	009000ef          	jal	1bec <neorv32_uart_puts>
}
    13e8:	f31ff06f          	j	1318 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    13ec:	000025b7          	lui	a1,0x2
    13f0:	12c58593          	addi	a1,a1,300 # 212c <__fini_array_end+0xa8>
    13f4:	fff50537          	lui	a0,0xfff50
    13f8:	7f4000ef          	jal	1bec <neorv32_uart_puts>
}
    13fc:	f39ff06f          	j	1334 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1400:	fff50537          	lui	a0,0xfff50
    1404:	700000ef          	jal	1b04 <neorv32_uart_available>
    1408:	64051863          	bnez	a0,1a58 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    140c:	000024b7          	lui	s1,0x2
    1410:	41048493          	addi	s1,s1,1040 # 2410 <__fini_array_end+0x38c>
    1414:	0004a583          	lw	a1,0(s1)
    1418:	0044a603          	lw	a2,4(s1)
    141c:	0084a683          	lw	a3,8(s1)
    1420:	00c4a703          	lw	a4,12(s1)
    1424:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1428:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    142c:	00b12623          	sw	a1,12(sp)
    1430:	00c12823          	sw	a2,16(sp)
    1434:	00d12a23          	sw	a3,20(sp)
    1438:	00e12c23          	sw	a4,24(sp)
    143c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1440:	6c4000ef          	jal	1b04 <neorv32_uart_available>
    1444:	50051c63          	bnez	a0,195c <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1448:	00100993          	li	s3,1
    144c:	0480006f          	j	1494 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1450:	fff50537          	lui	a0,0xfff50
    1454:	000024b7          	lui	s1,0x2
    1458:	6ac000ef          	jal	1b04 <neorv32_uart_available>
    145c:	41048493          	addi	s1,s1,1040 # 2410 <__fini_array_end+0x38c>
    1460:	fe0504e3          	beqz	a0,1448 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1464:	000025b7          	lui	a1,0x2
    1468:	16458593          	addi	a1,a1,356 # 2164 <__fini_array_end+0xe0>
    146c:	fff50537          	lui	a0,0xfff50
    1470:	77c000ef          	jal	1bec <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1474:	00100993          	li	s3,1
    1478:	01c0006f          	j	1494 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    147c:	fff50537          	lui	a0,0xfff50
    1480:	684000ef          	jal	1b04 <neorv32_uart_available>
    1484:	5e051463          	bnez	a0,1a6c <__neorv32_rte_panic_halt+0x4a8>
    1488:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    148c:	00000993          	li	s3,0
    1490:	41048493          	addi	s1,s1,1040 # 2410 <__fini_array_end+0x38c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1494:	fff50537          	lui	a0,0xfff50
    1498:	66c000ef          	jal	1b04 <neorv32_uart_available>
    149c:	58051063          	bnez	a0,1a1c <__neorv32_rte_panic_halt+0x458>
    14a0:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    14a4:	0004a583          	lw	a1,0(s1)
    14a8:	0044a603          	lw	a2,4(s1)
    14ac:	0084a683          	lw	a3,8(s1)
    14b0:	00c4a703          	lw	a4,12(s1)
    14b4:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    14bc:	00b12623          	sw	a1,12(sp)
    14c0:	00c12823          	sw	a2,16(sp)
    14c4:	00d12a23          	sw	a3,20(sp)
    14c8:	00e12c23          	sw	a4,24(sp)
    14cc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14d0:	634000ef          	jal	1b04 <neorv32_uart_available>
    14d4:	4e051863          	bnez	a0,19c4 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14d8:	fff50537          	lui	a0,0xfff50
    14dc:	628000ef          	jal	1b04 <neorv32_uart_available>
    14e0:	4c051863          	bnez	a0,19b0 <__neorv32_rte_panic_halt+0x3ec>
    14e4:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    14e8:	0004a583          	lw	a1,0(s1)
    14ec:	0044a603          	lw	a2,4(s1)
    14f0:	0084a683          	lw	a3,8(s1)
    14f4:	00c4a703          	lw	a4,12(s1)
    14f8:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14fc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1500:	00b12623          	sw	a1,12(sp)
    1504:	00c12823          	sw	a2,16(sp)
    1508:	00d12a23          	sw	a3,20(sp)
    150c:	00e12c23          	sw	a4,24(sp)
    1510:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1514:	5f0000ef          	jal	1b04 <neorv32_uart_available>
    1518:	02051a63          	bnez	a0,154c <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    151c:	08094063          	bltz	s2,159c <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1520:	08099c63          	bnez	s3,15b8 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1524:	fff50537          	lui	a0,0xfff50
    1528:	5dc000ef          	jal	1b04 <neorv32_uart_available>
    152c:	0a051663          	bnez	a0,15d8 <__neorv32_rte_panic_halt+0x14>
}
    1530:	03c12083          	lw	ra,60(sp)
    1534:	03412483          	lw	s1,52(sp)
    1538:	03012903          	lw	s2,48(sp)
    153c:	02c12983          	lw	s3,44(sp)
    1540:	02812a03          	lw	s4,40(sp)
    1544:	04010113          	addi	sp,sp,64
    1548:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    154c:	03000593          	li	a1,48
    1550:	fff50537          	lui	a0,0xfff50
    1554:	02812c23          	sw	s0,56(sp)
    1558:	680000ef          	jal	1bd8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    155c:	07800593          	li	a1,120
    1560:	fff50537          	lui	a0,0xfff50
    1564:	674000ef          	jal	1bd8 <neorv32_uart_putc>
    1568:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    156c:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1570:	008a57b3          	srl	a5,s4,s0
    1574:	00f7f793          	andi	a5,a5,15
    1578:	02078793          	addi	a5,a5,32
    157c:	002787b3          	add	a5,a5,sp
    1580:	fec7c583          	lbu	a1,-20(a5)
    1584:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1588:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    158c:	64c000ef          	jal	1bd8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1590:	fe9410e3          	bne	s0,s1,1570 <__neorv32_rte_panic+0x294>
    1594:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    1598:	f80954e3          	bgez	s2,1520 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    159c:	fff50537          	lui	a0,0xfff50
    15a0:	564000ef          	jal	1b04 <neorv32_uart_available>
    15a4:	4a051063          	bnez	a0,1a44 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    15a8:	00100793          	li	a5,1
    15ac:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    15b0:	3047b073          	csrc	mie,a5
  if (fatal) {
    15b4:	f60988e3          	beqz	s3,1524 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15b8:	fff50537          	lui	a0,0xfff50
    15bc:	548000ef          	jal	1b04 <neorv32_uart_available>
    15c0:	46051863          	bnez	a0,1a30 <__neorv32_rte_panic_halt+0x46c>

000015c4 <__neorv32_rte_panic_halt>:
    asm volatile (
    15c4:	10500073          	wfi
    15c8:	ffdff06f          	j	15c4 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15cc:	fff50537          	lui	a0,0xfff50
    15d0:	534000ef          	jal	1b04 <neorv32_uart_available>
    15d4:	f4050ee3          	beqz	a0,1530 <__neorv32_rte_panic+0x254>
}
    15d8:	03c12083          	lw	ra,60(sp)
    15dc:	03412483          	lw	s1,52(sp)
    15e0:	03012903          	lw	s2,48(sp)
    15e4:	02c12983          	lw	s3,44(sp)
    15e8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    15ec:	000025b7          	lui	a1,0x2
    15f0:	3f458593          	addi	a1,a1,1012 # 23f4 <__fini_array_end+0x370>
    15f4:	fff50537          	lui	a0,0xfff50
}
    15f8:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    15fc:	5f00006f          	j	1bec <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1600:	fff50537          	lui	a0,0xfff50
    1604:	500000ef          	jal	1b04 <neorv32_uart_available>
    1608:	46051c63          	bnez	a0,1a80 <__neorv32_rte_panic_halt+0x4bc>
    160c:	000024b7          	lui	s1,0x2
    1610:	41048493          	addi	s1,s1,1040 # 2410 <__fini_array_end+0x38c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1614:	00100993          	li	s3,1
    1618:	e7dff06f          	j	1494 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    161c:	fff50537          	lui	a0,0xfff50
    1620:	4e4000ef          	jal	1b04 <neorv32_uart_available>
    1624:	e60502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1628:	000025b7          	lui	a1,0x2
    162c:	1c858593          	addi	a1,a1,456 # 21c8 <__fini_array_end+0x144>
    1630:	fff50537          	lui	a0,0xfff50
    1634:	5b8000ef          	jal	1bec <neorv32_uart_puts>
}
    1638:	e51ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    163c:	fff50537          	lui	a0,0xfff50
    1640:	4c4000ef          	jal	1b04 <neorv32_uart_available>
    1644:	e40502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1648:	000025b7          	lui	a1,0x2
    164c:	1e458593          	addi	a1,a1,484 # 21e4 <__fini_array_end+0x160>
    1650:	fff50537          	lui	a0,0xfff50
    1654:	598000ef          	jal	1bec <neorv32_uart_puts>
}
    1658:	e31ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    165c:	fff50537          	lui	a0,0xfff50
    1660:	4a4000ef          	jal	1b04 <neorv32_uart_available>
    1664:	e20502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1668:	000025b7          	lui	a1,0x2
    166c:	1f858593          	addi	a1,a1,504 # 21f8 <__fini_array_end+0x174>
    1670:	fff50537          	lui	a0,0xfff50
    1674:	578000ef          	jal	1bec <neorv32_uart_puts>
}
    1678:	e11ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    167c:	fff50537          	lui	a0,0xfff50
    1680:	484000ef          	jal	1b04 <neorv32_uart_available>
    1684:	e00502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1688:	000025b7          	lui	a1,0x2
    168c:	21858593          	addi	a1,a1,536 # 2218 <__fini_array_end+0x194>
    1690:	fff50537          	lui	a0,0xfff50
    1694:	558000ef          	jal	1bec <neorv32_uart_puts>
}
    1698:	df1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    169c:	fff50537          	lui	a0,0xfff50
    16a0:	464000ef          	jal	1b04 <neorv32_uart_available>
    16a4:	de0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16a8:	000025b7          	lui	a1,0x2
    16ac:	19c58593          	addi	a1,a1,412 # 219c <__fini_array_end+0x118>
    16b0:	fff50537          	lui	a0,0xfff50
    16b4:	538000ef          	jal	1bec <neorv32_uart_puts>
}
    16b8:	dd1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16bc:	fff50537          	lui	a0,0xfff50
    16c0:	444000ef          	jal	1b04 <neorv32_uart_available>
    16c4:	dc0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16c8:	000025b7          	lui	a1,0x2
    16cc:	1b458593          	addi	a1,a1,436 # 21b4 <__fini_array_end+0x130>
    16d0:	fff50537          	lui	a0,0xfff50
    16d4:	518000ef          	jal	1bec <neorv32_uart_puts>
}
    16d8:	db1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16dc:	fff50537          	lui	a0,0xfff50
    16e0:	424000ef          	jal	1b04 <neorv32_uart_available>
    16e4:	da0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e8:	000025b7          	lui	a1,0x2
    16ec:	18458593          	addi	a1,a1,388 # 2184 <__fini_array_end+0x100>
    16f0:	fff50537          	lui	a0,0xfff50
    16f4:	4f8000ef          	jal	1bec <neorv32_uart_puts>
}
    16f8:	d91ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	404000ef          	jal	1b04 <neorv32_uart_available>
    1704:	d80502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1708:	000025b7          	lui	a1,0x2
    170c:	26458593          	addi	a1,a1,612 # 2264 <__fini_array_end+0x1e0>
    1710:	fff50537          	lui	a0,0xfff50
    1714:	4d8000ef          	jal	1bec <neorv32_uart_puts>
}
    1718:	d71ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    171c:	fff50537          	lui	a0,0xfff50
    1720:	3e4000ef          	jal	1b04 <neorv32_uart_available>
    1724:	d60502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1728:	000025b7          	lui	a1,0x2
    172c:	25058593          	addi	a1,a1,592 # 2250 <__fini_array_end+0x1cc>
    1730:	fff50537          	lui	a0,0xfff50
    1734:	4b8000ef          	jal	1bec <neorv32_uart_puts>
}
    1738:	d51ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    173c:	fff50537          	lui	a0,0xfff50
    1740:	3c4000ef          	jal	1b04 <neorv32_uart_available>
    1744:	d40502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1748:	000025b7          	lui	a1,0x2
    174c:	37858593          	addi	a1,a1,888 # 2378 <__fini_array_end+0x2f4>
    1750:	fff50537          	lui	a0,0xfff50
    1754:	498000ef          	jal	1bec <neorv32_uart_puts>
}
    1758:	d31ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    175c:	fff50537          	lui	a0,0xfff50
    1760:	3a4000ef          	jal	1b04 <neorv32_uart_available>
    1764:	d20502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1768:	000025b7          	lui	a1,0x2
    176c:	2a058593          	addi	a1,a1,672 # 22a0 <__fini_array_end+0x21c>
    1770:	fff50537          	lui	a0,0xfff50
    1774:	478000ef          	jal	1bec <neorv32_uart_puts>
}
    1778:	d11ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    177c:	fff50537          	lui	a0,0xfff50
    1780:	384000ef          	jal	1b04 <neorv32_uart_available>
    1784:	d00502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1788:	000025b7          	lui	a1,0x2
    178c:	36858593          	addi	a1,a1,872 # 2368 <__fini_array_end+0x2e4>
    1790:	fff50537          	lui	a0,0xfff50
    1794:	458000ef          	jal	1bec <neorv32_uart_puts>
}
    1798:	cf1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    179c:	fff50537          	lui	a0,0xfff50
    17a0:	364000ef          	jal	1b04 <neorv32_uart_available>
    17a4:	ce0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17a8:	000025b7          	lui	a1,0x2
    17ac:	29058593          	addi	a1,a1,656 # 2290 <__fini_array_end+0x20c>
    17b0:	fff50537          	lui	a0,0xfff50
    17b4:	438000ef          	jal	1bec <neorv32_uart_puts>
}
    17b8:	cd1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17bc:	fff50537          	lui	a0,0xfff50
    17c0:	344000ef          	jal	1b04 <neorv32_uart_available>
    17c4:	cc0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17c8:	000025b7          	lui	a1,0x2
    17cc:	27c58593          	addi	a1,a1,636 # 227c <__fini_array_end+0x1f8>
    17d0:	fff50537          	lui	a0,0xfff50
    17d4:	418000ef          	jal	1bec <neorv32_uart_puts>
}
    17d8:	cb1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17dc:	fff50537          	lui	a0,0xfff50
    17e0:	324000ef          	jal	1b04 <neorv32_uart_available>
    17e4:	ca0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17e8:	000025b7          	lui	a1,0x2
    17ec:	35458593          	addi	a1,a1,852 # 2354 <__fini_array_end+0x2d0>
    17f0:	fff50537          	lui	a0,0xfff50
    17f4:	3f8000ef          	jal	1bec <neorv32_uart_puts>
}
    17f8:	c91ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17fc:	fff50537          	lui	a0,0xfff50
    1800:	304000ef          	jal	1b04 <neorv32_uart_available>
    1804:	c80502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1808:	000025b7          	lui	a1,0x2
    180c:	34458593          	addi	a1,a1,836 # 2344 <__fini_array_end+0x2c0>
    1810:	fff50537          	lui	a0,0xfff50
    1814:	3d8000ef          	jal	1bec <neorv32_uart_puts>
}
    1818:	c71ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    181c:	fff50537          	lui	a0,0xfff50
    1820:	2e4000ef          	jal	1b04 <neorv32_uart_available>
    1824:	c60502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1828:	000025b7          	lui	a1,0x2
    182c:	33458593          	addi	a1,a1,820 # 2334 <__fini_array_end+0x2b0>
    1830:	fff50537          	lui	a0,0xfff50
    1834:	3b8000ef          	jal	1bec <neorv32_uart_puts>
}
    1838:	c51ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    183c:	fff50537          	lui	a0,0xfff50
    1840:	2c4000ef          	jal	1b04 <neorv32_uart_available>
    1844:	c40502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1848:	000025b7          	lui	a1,0x2
    184c:	32458593          	addi	a1,a1,804 # 2324 <__fini_array_end+0x2a0>
    1850:	fff50537          	lui	a0,0xfff50
    1854:	398000ef          	jal	1bec <neorv32_uart_puts>
}
    1858:	c31ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    185c:	fff50537          	lui	a0,0xfff50
    1860:	2a4000ef          	jal	1b04 <neorv32_uart_available>
    1864:	c20502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1868:	000025b7          	lui	a1,0x2
    186c:	31458593          	addi	a1,a1,788 # 2314 <__fini_array_end+0x290>
    1870:	fff50537          	lui	a0,0xfff50
    1874:	378000ef          	jal	1bec <neorv32_uart_puts>
}
    1878:	c11ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    187c:	fff50537          	lui	a0,0xfff50
    1880:	284000ef          	jal	1b04 <neorv32_uart_available>
    1884:	c00502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1888:	000025b7          	lui	a1,0x2
    188c:	30458593          	addi	a1,a1,772 # 2304 <__fini_array_end+0x280>
    1890:	fff50537          	lui	a0,0xfff50
    1894:	358000ef          	jal	1bec <neorv32_uart_puts>
}
    1898:	bf1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    189c:	fff50537          	lui	a0,0xfff50
    18a0:	264000ef          	jal	1b04 <neorv32_uart_available>
    18a4:	be0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a8:	000025b7          	lui	a1,0x2
    18ac:	2f458593          	addi	a1,a1,756 # 22f4 <__fini_array_end+0x270>
    18b0:	fff50537          	lui	a0,0xfff50
    18b4:	338000ef          	jal	1bec <neorv32_uart_puts>
}
    18b8:	bd1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18bc:	fff50537          	lui	a0,0xfff50
    18c0:	244000ef          	jal	1b04 <neorv32_uart_available>
    18c4:	bc0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c8:	000025b7          	lui	a1,0x2
    18cc:	2e458593          	addi	a1,a1,740 # 22e4 <__fini_array_end+0x260>
    18d0:	fff50537          	lui	a0,0xfff50
    18d4:	318000ef          	jal	1bec <neorv32_uart_puts>
}
    18d8:	bb1ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18dc:	fff50537          	lui	a0,0xfff50
    18e0:	224000ef          	jal	1b04 <neorv32_uart_available>
    18e4:	ba0502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18e8:	000025b7          	lui	a1,0x2
    18ec:	2d058593          	addi	a1,a1,720 # 22d0 <__fini_array_end+0x24c>
    18f0:	fff50537          	lui	a0,0xfff50
    18f4:	2f8000ef          	jal	1bec <neorv32_uart_puts>
}
    18f8:	b91ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18fc:	fff50537          	lui	a0,0xfff50
    1900:	204000ef          	jal	1b04 <neorv32_uart_available>
    1904:	b80502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1908:	000025b7          	lui	a1,0x2
    190c:	2c058593          	addi	a1,a1,704 # 22c0 <__fini_array_end+0x23c>
    1910:	fff50537          	lui	a0,0xfff50
    1914:	2d8000ef          	jal	1bec <neorv32_uart_puts>
}
    1918:	b71ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    191c:	fff50537          	lui	a0,0xfff50
    1920:	1e4000ef          	jal	1b04 <neorv32_uart_available>
    1924:	b60502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1928:	000025b7          	lui	a1,0x2
    192c:	2b058593          	addi	a1,a1,688 # 22b0 <__fini_array_end+0x22c>
    1930:	fff50537          	lui	a0,0xfff50
    1934:	2b8000ef          	jal	1bec <neorv32_uart_puts>
}
    1938:	b51ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    193c:	fff50537          	lui	a0,0xfff50
    1940:	1c4000ef          	jal	1b04 <neorv32_uart_available>
    1944:	b40502e3          	beqz	a0,1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1948:	000025b7          	lui	a1,0x2
    194c:	23858593          	addi	a1,a1,568 # 2238 <__fini_array_end+0x1b4>
    1950:	fff50537          	lui	a0,0xfff50
    1954:	298000ef          	jal	1bec <neorv32_uart_puts>
}
    1958:	b31ff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    195c:	03000593          	li	a1,48
    1960:	fff50537          	lui	a0,0xfff50
    1964:	02812c23          	sw	s0,56(sp)
    1968:	270000ef          	jal	1bd8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    196c:	07800593          	li	a1,120
    1970:	fff50537          	lui	a0,0xfff50
    1974:	264000ef          	jal	1bd8 <neorv32_uart_putc>
    1978:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    197c:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1980:	008957b3          	srl	a5,s2,s0
    1984:	00f7f793          	andi	a5,a5,15
    1988:	02078793          	addi	a5,a5,32
    198c:	002787b3          	add	a5,a5,sp
    1990:	fec7c583          	lbu	a1,-20(a5)
    1994:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1998:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    199c:	23c000ef          	jal	1bd8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    19a0:	ff3410e3          	bne	s0,s3,1980 <__neorv32_rte_panic_halt+0x3bc>
    19a4:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    19a8:	00100993          	li	s3,1
    19ac:	ae9ff06f          	j	1494 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    19b0:	000025b7          	lui	a1,0x2
    19b4:	3a458593          	addi	a1,a1,932 # 23a4 <__fini_array_end+0x320>
    19b8:	fff50537          	lui	a0,0xfff50
    19bc:	230000ef          	jal	1bec <neorv32_uart_puts>
}
    19c0:	b25ff06f          	j	14e4 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    19c4:	03000593          	li	a1,48
    19c8:	fff50537          	lui	a0,0xfff50
    19cc:	02812c23          	sw	s0,56(sp)
    19d0:	03512223          	sw	s5,36(sp)
    19d4:	204000ef          	jal	1bd8 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    19d8:	07800593          	li	a1,120
    19dc:	fff50537          	lui	a0,0xfff50
    19e0:	1f8000ef          	jal	1bd8 <neorv32_uart_putc>
    19e4:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    19e8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19ec:	008a57b3          	srl	a5,s4,s0
    19f0:	00f7f793          	andi	a5,a5,15
    19f4:	02078793          	addi	a5,a5,32
    19f8:	002787b3          	add	a5,a5,sp
    19fc:	fec7c583          	lbu	a1,-20(a5)
    1a00:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1a04:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a08:	1d0000ef          	jal	1bd8 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1a0c:	ff5410e3          	bne	s0,s5,19ec <__neorv32_rte_panic_halt+0x428>
    1a10:	03812403          	lw	s0,56(sp)
    1a14:	02412a83          	lw	s5,36(sp)
    1a18:	ac1ff06f          	j	14d8 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a1c:	000025b7          	lui	a1,0x2
    1a20:	39c58593          	addi	a1,a1,924 # 239c <__fini_array_end+0x318>
    1a24:	fff50537          	lui	a0,0xfff50
    1a28:	1c4000ef          	jal	1bec <neorv32_uart_puts>
}
    1a2c:	a75ff06f          	j	14a0 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a30:	000025b7          	lui	a1,0x2
    1a34:	3c458593          	addi	a1,a1,964 # 23c4 <__fini_array_end+0x340>
    1a38:	fff50537          	lui	a0,0xfff50
    1a3c:	1b0000ef          	jal	1bec <neorv32_uart_puts>
}
    1a40:	b85ff06f          	j	15c4 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a44:	000025b7          	lui	a1,0x2
    1a48:	3ac58593          	addi	a1,a1,940 # 23ac <__fini_array_end+0x328>
    1a4c:	fff50537          	lui	a0,0xfff50
    1a50:	19c000ef          	jal	1bec <neorv32_uart_puts>
}
    1a54:	b55ff06f          	j	15a8 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a58:	000025b7          	lui	a1,0x2
    1a5c:	38858593          	addi	a1,a1,904 # 2388 <__fini_array_end+0x304>
    1a60:	fff50537          	lui	a0,0xfff50
    1a64:	188000ef          	jal	1bec <neorv32_uart_puts>
}
    1a68:	9a5ff06f          	j	140c <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a6c:	000025b7          	lui	a1,0x2
    1a70:	15058593          	addi	a1,a1,336 # 2150 <__fini_array_end+0xcc>
    1a74:	fff50537          	lui	a0,0xfff50
    1a78:	174000ef          	jal	1bec <neorv32_uart_puts>
}
    1a7c:	a0dff06f          	j	1488 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a80:	000025b7          	lui	a1,0x2
    1a84:	13458593          	addi	a1,a1,308 # 2134 <__fini_array_end+0xb0>
    1a88:	fff50537          	lui	a0,0xfff50
    1a8c:	160000ef          	jal	1bec <neorv32_uart_puts>
    1a90:	b7dff06f          	j	160c <__neorv32_rte_panic_halt+0x48>

00001a94 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a94:	000027b7          	lui	a5,0x2
    1a98:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x23c>
    1a9c:	30079073          	csrw	mstatus,a5
    1aa0:	00000793          	li	a5,0
    1aa4:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1aa8:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1aac:	04079063          	bnez	a5,1aec <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ab0:	000015b7          	lui	a1,0x1
    1ab4:	80004637          	lui	a2,0x80004
    1ab8:	2dc58593          	addi	a1,a1,732 # 12dc <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1abc:	00000713          	li	a4,0
    1ac0:	50c60613          	addi	a2,a2,1292 # 8000450c <__neorv32_rte_vector_lut>
    1ac4:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ac8:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1acc:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ad0:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1ad4:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ad8:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1adc:	00f607b3          	add	a5,a2,a5
    1ae0:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1ae4:	00170713          	addi	a4,a4,1
    1ae8:	fea710e3          	bne	a4,a0,1ac8 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1aec:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1af0:	000017b7          	lui	a5,0x1
    1af4:	19078793          	addi	a5,a5,400 # 1190 <__neorv32_rte_core>
    1af8:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1afc:	30579073          	csrw	mtvec,a5
}
    1b00:	00008067          	ret

00001b04 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1b04:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1b08:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1b0c:	02e50463          	beq	a0,a4,1b34 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1b10:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1b14:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1b18:	00e78463          	beq	a5,a4,1b20 <neorv32_uart_available+0x1c>
  }
}
    1b1c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1b20:	fffe07b7          	lui	a5,0xfffe0
    1b24:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1b28:	020007b7          	lui	a5,0x2000
    1b2c:	00f57533          	and	a0,a0,a5
}
    1b30:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1b34:	fffe07b7          	lui	a5,0xfffe0
    1b38:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1b3c:	000207b7          	lui	a5,0x20
    1b40:	00f57533          	and	a0,a0,a5
    1b44:	00008067          	ret

00001b48 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1b48:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1b4c:	fffe07b7          	lui	a5,0xfffe0
    1b50:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1b54:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1b58:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1b5c:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1b60:	00000693          	li	a3,0
    1b64:	02f77c63          	bgeu	a4,a5,1b9c <neorv32_uart_setup+0x54>
    1b68:	3ff00593          	li	a1,1023
    1b6c:	0100006f          	j	1b7c <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1b70:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1b74:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1b78:	00f5fe63          	bgeu	a1,a5,1b94 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1b7c:	ffe68713          	addi	a4,a3,-2
    1b80:	ffd77713          	andi	a4,a4,-3
    1b84:	fe0716e3          	bnez	a4,1b70 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1b88:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1b8c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1b90:	fef5e6e3          	bltu	a1,a5,1b7c <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1b94:	00369693          	slli	a3,a3,0x3
    1b98:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1b9c:	fff78793          	addi	a5,a5,-1
    1ba0:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1ba4:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1ba8:	00679793          	slli	a5,a5,0x6
    1bac:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd99c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1bb0:	00e67733          	and	a4,a2,a4
    1bb4:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1bb8:	00b7f7b3          	and	a5,a5,a1
    1bbc:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1bc0:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1bc4:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1bc8:	00d50463          	beq	a0,a3,1bd0 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1bcc:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1bd0:	00e52023          	sw	a4,0(a0)
}
    1bd4:	00008067          	ret

00001bd8 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bd8:	00052783          	lw	a5,0(a0)
    1bdc:	00c79713          	slli	a4,a5,0xc
    1be0:	fe075ce3          	bgez	a4,1bd8 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1be4:	00b52223          	sw	a1,4(a0)
}
    1be8:	00008067          	ret

00001bec <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1bec:	0005c683          	lbu	a3,0(a1)
    1bf0:	00158613          	addi	a2,a1,1
    1bf4:	02068663          	beqz	a3,1c20 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1bf8:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bfc:	00d00813          	li	a6,13
    if (c == '\n') {
    1c00:	02b68263          	beq	a3,a1,1c24 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c04:	00052783          	lw	a5,0(a0)
    1c08:	00c79713          	slli	a4,a5,0xc
    1c0c:	fe075ce3          	bgez	a4,1c04 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c10:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1c14:	00064683          	lbu	a3,0(a2)
    1c18:	00160613          	addi	a2,a2,1
    1c1c:	fe0692e3          	bnez	a3,1c00 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1c20:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c24:	00052783          	lw	a5,0(a0)
    1c28:	00c79713          	slli	a4,a5,0xc
    1c2c:	fe075ce3          	bgez	a4,1c24 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c30:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c34:	fd1ff06f          	j	1c04 <neorv32_uart_puts+0x18>

00001c38 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1c38:	fa010113          	addi	sp,sp,-96
    1c3c:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1c40:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1c44:	00012623          	sw	zero,12(sp)
    1c48:	00012823          	sw	zero,16(sp)
    1c4c:	00012a23          	sw	zero,20(sp)
    1c50:	00012c23          	sw	zero,24(sp)
    1c54:	00012e23          	sw	zero,28(sp)
    1c58:	02012023          	sw	zero,32(sp)
    1c5c:	02012223          	sw	zero,36(sp)
    1c60:	02012423          	sw	zero,40(sp)
    1c64:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1c68:	0c070663          	beqz	a4,1d34 <neorv32_uart_vprintf+0xfc>
    1c6c:	05212823          	sw	s2,80(sp)
    1c70:	05312623          	sw	s3,76(sp)
    1c74:	00002937          	lui	s2,0x2
    1c78:	000029b7          	lui	s3,0x2
    1c7c:	04812c23          	sw	s0,88(sp)
    1c80:	04912a23          	sw	s1,84(sp)
    1c84:	05412423          	sw	s4,72(sp)
    1c88:	05512223          	sw	s5,68(sp)
    1c8c:	00060813          	mv	a6,a2
    1c90:	05612023          	sw	s6,64(sp)
    1c94:	03712e23          	sw	s7,60(sp)
    1c98:	00050413          	mv	s0,a0
    1c9c:	00158613          	addi	a2,a1,1
    1ca0:	02500493          	li	s1,37
    1ca4:	00a00a93          	li	s5,10
    1ca8:	52190913          	addi	s2,s2,1313 # 2521 <_ctype_+0x1>
    1cac:	00100a13          	li	s4,1
    1cb0:	4c898993          	addi	s3,s3,1224 # 24c8 <__fini_array_end+0x444>
    if (c == '%') {
    1cb4:	2a971c63          	bne	a4,s1,1f6c <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1cb8:	0015c783          	lbu	a5,1(a1)
    1cbc:	00258b13          	addi	s6,a1,2
    1cc0:	01278733          	add	a4,a5,s2
    1cc4:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1cc8:	00377713          	andi	a4,a4,3
    1ccc:	09470c63          	beq	a4,s4,1d64 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1cd0:	02978063          	beq	a5,s1,1cf0 <neorv32_uart_vprintf+0xb8>
    1cd4:	f9d78713          	addi	a4,a5,-99
    1cd8:	01500693          	li	a3,21
    1cdc:	06e6e263          	bltu	a3,a4,1d40 <neorv32_uart_vprintf+0x108>
    1ce0:	00271713          	slli	a4,a4,0x2
    1ce4:	01370733          	add	a4,a4,s3
    1ce8:	00072703          	lw	a4,0(a4)
    1cec:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cf0:	00042783          	lw	a5,0(s0)
    1cf4:	00c79713          	slli	a4,a5,0xc
    1cf8:	fe075ce3          	bgez	a4,1cf0 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cfc:	02500793          	li	a5,37
    1d00:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1d04:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1d08:	0005c703          	lbu	a4,0(a1)
    1d0c:	00158613          	addi	a2,a1,1
    1d10:	fa0712e3          	bnez	a4,1cb4 <neorv32_uart_vprintf+0x7c>
    1d14:	05812403          	lw	s0,88(sp)
    1d18:	05412483          	lw	s1,84(sp)
    1d1c:	05012903          	lw	s2,80(sp)
    1d20:	04c12983          	lw	s3,76(sp)
    1d24:	04812a03          	lw	s4,72(sp)
    1d28:	04412a83          	lw	s5,68(sp)
    1d2c:	04012b03          	lw	s6,64(sp)
    1d30:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1d34:	05c12083          	lw	ra,92(sp)
    1d38:	06010113          	addi	sp,sp,96
    1d3c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d40:	00042703          	lw	a4,0(s0)
    1d44:	00c71693          	slli	a3,a4,0xc
    1d48:	fe06dce3          	bgez	a3,1d40 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d4c:	02500713          	li	a4,37
    1d50:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d54:	00042703          	lw	a4,0(s0)
    1d58:	00c71693          	slli	a3,a4,0xc
    1d5c:	fe06dce3          	bgez	a3,1d54 <neorv32_uart_vprintf+0x11c>
    1d60:	fa1ff06f          	j	1d00 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1d64:	02078793          	addi	a5,a5,32
    1d68:	0ff7f793          	zext.b	a5,a5
    1d6c:	f65ff06f          	j	1cd0 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1d70:	00082583          	lw	a1,0(a6)
    1d74:	01000613          	li	a2,16
    1d78:	00c10513          	addi	a0,sp,12
    1d7c:	00480b93          	addi	s7,a6,4
    1d80:	b60ff0ef          	jal	10e0 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1d84:	00c10513          	addi	a0,sp,12
    1d88:	270000ef          	jal	1ff8 <strlen>
          while (i--) { // add leading zeros
    1d8c:	00700693          	li	a3,7
    1d90:	00800793          	li	a5,8
    1d94:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d98:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1d9c:	fff00613          	li	a2,-1
    1da0:	00f50e63          	beq	a0,a5,1dbc <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1da4:	00042783          	lw	a5,0(s0)
    1da8:	00c79713          	slli	a4,a5,0xc
    1dac:	fe075ce3          	bgez	a4,1da4 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db0:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1db4:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1db8:	fec696e3          	bne	a3,a2,1da4 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1dbc:	00c14683          	lbu	a3,12(sp)
    1dc0:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1dc4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dc8:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1dcc:	02068263          	beqz	a3,1df0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1dd0:	02b68663          	beq	a3,a1,1dfc <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dd4:	00042783          	lw	a5,0(s0)
    1dd8:	00c79713          	slli	a4,a5,0xc
    1ddc:	fe075ce3          	bgez	a4,1dd4 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1de0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1de4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1de8:	fff64683          	lbu	a3,-1(a2)
    1dec:	fe0692e3          	bnez	a3,1dd0 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1df0:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1df4:	000b0593          	mv	a1,s6
    1df8:	f11ff06f          	j	1d08 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dfc:	00042783          	lw	a5,0(s0)
    1e00:	00c79713          	slli	a4,a5,0xc
    1e04:	fe075ce3          	bgez	a4,1dfc <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e08:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e0c:	fc9ff06f          	j	1dd4 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1e10:	00082583          	lw	a1,0(a6)
    1e14:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    1e18:	1805c463          	bltz	a1,1fa0 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1e1c:	00a00613          	li	a2,10
    1e20:	00c10513          	addi	a0,sp,12
    1e24:	abcff0ef          	jal	10e0 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1e28:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1e2c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1e30:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1e34:	ec068ae3          	beqz	a3,1d08 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1e38:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1e3c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e40:	00d00513          	li	a0,13
    if (c == '\n') {
    1e44:	02b68263          	beq	a3,a1,1e68 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e48:	00042783          	lw	a5,0(s0)
    1e4c:	00c79713          	slli	a4,a5,0xc
    1e50:	fe075ce3          	bgez	a4,1e48 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1e54:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e58:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1e5c:	fff64683          	lbu	a3,-1(a2)
    1e60:	f80688e3          	beqz	a3,1df0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1e64:	feb692e3          	bne	a3,a1,1e48 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e68:	00042783          	lw	a5,0(s0)
    1e6c:	00c79713          	slli	a4,a5,0xc
    1e70:	fe075ce3          	bgez	a4,1e68 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e74:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e78:	fd1ff06f          	j	1e48 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1e7c:	00082683          	lw	a3,0(a6)
    1e80:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e84:	00042783          	lw	a5,0(s0)
    1e88:	00c79713          	slli	a4,a5,0xc
    1e8c:	fe075ce3          	bgez	a4,1e84 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e90:	0ff6f793          	zext.b	a5,a3
    1e94:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e98:	000b0593          	mv	a1,s6
}
    1e9c:	e6dff06f          	j	1d08 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1ea0:	00082583          	lw	a1,0(a6)
    1ea4:	00a00613          	li	a2,10
    1ea8:	00c10513          	addi	a0,sp,12
    1eac:	00480b93          	addi	s7,a6,4
    1eb0:	a30ff0ef          	jal	10e0 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1eb4:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1eb8:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1ebc:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1ec0:	e40684e3          	beqz	a3,1d08 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1ec4:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1ec8:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ecc:	00d00513          	li	a0,13
    if (c == '\n') {
    1ed0:	02b68263          	beq	a3,a1,1ef4 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ed4:	00042783          	lw	a5,0(s0)
    1ed8:	00c79713          	slli	a4,a5,0xc
    1edc:	fe075ce3          	bgez	a4,1ed4 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    1ee0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ee4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ee8:	fff64683          	lbu	a3,-1(a2)
    1eec:	f00682e3          	beqz	a3,1df0 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1ef0:	feb692e3          	bne	a3,a1,1ed4 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef4:	00042783          	lw	a5,0(s0)
    1ef8:	00c79713          	slli	a4,a5,0xc
    1efc:	fe075ce3          	bgez	a4,1ef4 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f00:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f04:	fd1ff06f          	j	1ed4 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1f08:	00082503          	lw	a0,0(a6)
    1f0c:	00480893          	addi	a7,a6,4
    1f10:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1f14:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    1f18:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1f1c:	00150513          	addi	a0,a0,1
    1f20:	de0684e3          	beqz	a3,1d08 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1f24:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f28:	00d00593          	li	a1,13
    if (c == '\n') {
    1f2c:	02c68663          	beq	a3,a2,1f58 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f30:	00042783          	lw	a5,0(s0)
    1f34:	00c79713          	slli	a4,a5,0xc
    1f38:	fe075ce3          	bgez	a4,1f30 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f3c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f40:	00054683          	lbu	a3,0(a0)
    1f44:	00150513          	addi	a0,a0,1
    1f48:	fe0692e3          	bnez	a3,1f2c <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1f4c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f50:	000b0593          	mv	a1,s6
    1f54:	db5ff06f          	j	1d08 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f58:	00042783          	lw	a5,0(s0)
    1f5c:	00c79713          	slli	a4,a5,0xc
    1f60:	fe075ce3          	bgez	a4,1f58 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f64:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f68:	fc9ff06f          	j	1f30 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    1f6c:	01570e63          	beq	a4,s5,1f88 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f70:	00042783          	lw	a5,0(s0)
    1f74:	00c79693          	slli	a3,a5,0xc
    1f78:	fe06dce3          	bgez	a3,1f70 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f7c:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1f80:	00060593          	mv	a1,a2
}
    1f84:	d85ff06f          	j	1d08 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f88:	00042783          	lw	a5,0(s0)
    1f8c:	00c79693          	slli	a3,a5,0xc
    1f90:	fe06dce3          	bgez	a3,1f88 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f94:	00d00793          	li	a5,13
    1f98:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f9c:	fd5ff06f          	j	1f70 <neorv32_uart_vprintf+0x338>
            n = -n;
    1fa0:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fa4:	00042783          	lw	a5,0(s0)
    1fa8:	00c79713          	slli	a4,a5,0xc
    1fac:	fe075ce3          	bgez	a4,1fa4 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fb0:	02d00793          	li	a5,45
    1fb4:	00f42223          	sw	a5,4(s0)
}
    1fb8:	e65ff06f          	j	1e1c <neorv32_uart_vprintf+0x1e4>

00001fbc <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fbc:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1fc0:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fc4:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1fc8:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fcc:	00112e23          	sw	ra,28(sp)
    1fd0:	02d12623          	sw	a3,44(sp)
    1fd4:	02e12823          	sw	a4,48(sp)
    1fd8:	02f12a23          	sw	a5,52(sp)
    1fdc:	03012c23          	sw	a6,56(sp)
    1fe0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1fe4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1fe8:	c51ff0ef          	jal	1c38 <neorv32_uart_vprintf>
  va_end(args);
}
    1fec:	01c12083          	lw	ra,28(sp)
    1ff0:	04010113          	addi	sp,sp,64
    1ff4:	00008067          	ret

00001ff8 <strlen>:
    1ff8:	00357793          	andi	a5,a0,3
    1ffc:	00050713          	mv	a4,a0
    2000:	04079c63          	bnez	a5,2058 <strlen+0x60>
    2004:	7f7f86b7          	lui	a3,0x7f7f8
    2008:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    200c:	fff00593          	li	a1,-1
    2010:	00072603          	lw	a2,0(a4)
    2014:	00470713          	addi	a4,a4,4
    2018:	00d677b3          	and	a5,a2,a3
    201c:	00d787b3          	add	a5,a5,a3
    2020:	00c7e7b3          	or	a5,a5,a2
    2024:	00d7e7b3          	or	a5,a5,a3
    2028:	feb784e3          	beq	a5,a1,2010 <strlen+0x18>
    202c:	ffc74683          	lbu	a3,-4(a4)
    2030:	40a707b3          	sub	a5,a4,a0
    2034:	04068463          	beqz	a3,207c <strlen+0x84>
    2038:	ffd74683          	lbu	a3,-3(a4)
    203c:	02068c63          	beqz	a3,2074 <strlen+0x7c>
    2040:	ffe74503          	lbu	a0,-2(a4)
    2044:	00a03533          	snez	a0,a0
    2048:	00f50533          	add	a0,a0,a5
    204c:	ffe50513          	addi	a0,a0,-2
    2050:	00008067          	ret
    2054:	fa0688e3          	beqz	a3,2004 <strlen+0xc>
    2058:	00074783          	lbu	a5,0(a4)
    205c:	00170713          	addi	a4,a4,1
    2060:	00377693          	andi	a3,a4,3
    2064:	fe0798e3          	bnez	a5,2054 <strlen+0x5c>
    2068:	40a70733          	sub	a4,a4,a0
    206c:	fff70513          	addi	a0,a4,-1
    2070:	00008067          	ret
    2074:	ffd78513          	addi	a0,a5,-3
    2078:	00008067          	ret
    207c:	ffc78513          	addi	a0,a5,-4
    2080:	00008067          	ret
