
C:\Users\Fabia\AppData\Local\Temp\afib-high-util-high_util_cfu-d3499e80d7\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x2cc>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	86838393          	addi	t2,t2,-1944 # 289c <__crt0_copy_data_src_begin>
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
     124:	1bc40413          	addi	s0,s0,444 # 22dc <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	1b448493          	addi	s1,s1,436 # 22dc <__fini_array_end>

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
     148:	48460613          	addi	a2,a2,1156 # 5c8 <main>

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
     184:	15c40413          	addi	s0,s0,348 # 22dc <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	15448493          	addi	s1,s1,340 # 22dc <__fini_array_end>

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

000001c0 <conv1d_hw_min.constprop.0>:
                         act_tensor_t *out, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                         uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1c0:	ffe78793          	addi	a5,a5,-2
     1c4:	0017b793          	seqz	a5,a5
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
     1c8:	fff70713          	addi	a4,a4,-1
     1cc:	00e03733          	snez	a4,a4
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1d0:	00679793          	slli	a5,a5,0x6
     1d4:	00e7e7b3          	or	a5,a5,a4
     1d8:	00c69693          	slli	a3,a3,0xc
     1dc:	000018b7          	lui	a7,0x1
     1e0:	00d7e7b3          	or	a5,a5,a3
     1e4:	f0888893          	addi	a7,a7,-248 # f08 <main+0x940>
     1e8:	f0000737          	lui	a4,0xf0000
     1ec:	0117e7b3          	or	a5,a5,a7
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     1f0:	800018b7          	lui	a7,0x80001
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     1f4:	00f72623          	sw	a5,12(a4) # f000000c <__crt0_stack_top+0x6fff000c>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     1f8:	4f888893          	addi	a7,a7,1272 # 800014f8 <q_bias>
     1fc:	0008a783          	lw	a5,0(a7)
     200:	f0000eb7          	lui	t4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     204:	800016b7          	lui	a3,0x80001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     208:	40fea023          	sw	a5,1024(t4) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     20c:	4ec68693          	addi	a3,a3,1260 # 800014ec <q_mult>
     210:	0006a783          	lw	a5,0(a3)
     214:	f0000e37          	lui	t3,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     218:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     21c:	44fe2023          	sw	a5,1088(t3) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     220:	800017b7          	lui	a5,0x80001
     224:	4e078793          	addi	a5,a5,1248 # 800014e0 <q_shift>
     228:	0007af03          	lw	t5,0(a5)
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     22c:	00881813          	slli	a6,a6,0x8
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     230:	41e00f33          	neg	t5,t5
     234:	49e32023          	sw	t5,1152(t1) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     238:	0048af03          	lw	t5,4(a7)
     23c:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     240:	f00008b7          	lui	a7,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     244:	41e32223          	sw	t5,1028(t1) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     248:	0046a683          	lw	a3,4(a3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     24c:	00010f37          	lui	t5,0x10
     250:	f00f0f13          	addi	t5,t5,-256 # ff00 <__crt0_copy_data_src_begin+0xd664>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     254:	44d8a223          	sw	a3,1092(a7) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     258:	0047a683          	lw	a3,4(a5)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     25c:	01e87833          	and	a6,a6,t5
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     260:	f00007b7          	lui	a5,0xf0000
     264:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     268:	007f0f37          	lui	t5,0x7f0
     26c:	01e86833          	or	a6,a6,t5
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     270:	48d7a223          	sw	a3,1156(a5) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     274:	4d072023          	sw	a6,1216(a4)
#ifdef AFIB_HIGH_UTIL
    (void)w_words;
    __asm__ volatile ("fence" ::: "memory");
     278:	0ff0000f          	fence
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
     27c:	00b72e23          	sw	a1,28(a4)
#else
    copy_words_min(regs + REG_WEIGHT, w, w_words);
    __asm__ volatile ("fence" ::: "memory");
#endif
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     280:	00a72823          	sw	a0,16(a4)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     284:	00c72a23          	sw	a2,20(a4)

#ifdef AFIB_AUTOTILE
    (void)len_out;
#ifdef AFIB_HIGH_UTIL
    regs[REG_LAYER_START] = 0x0fU;
     288:	00f00793          	li	a5,15
     28c:	00f72c23          	sw	a5,24(a4)
#else
    regs[REG_LAYER_START] = 7U;
#endif
    uint32_t polls = 0, status = 0;
    do {
        status = regs[REG_STATUS];
     290:	f00006b7          	lui	a3,0xf0000
    regs[REG_LAYER_START] = 0x0fU;
     294:	00004737          	lui	a4,0x4
     298:	0080006f          	j	2a0 <conv1d_hw_min.constprop.0+0xe0>
        ++polls;
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     29c:	02070063          	beqz	a4,2bc <conv1d_hw_min.constprop.0+0xfc>
        status = regs[REG_STATUS];
     2a0:	0046a783          	lw	a5,4(a3) # f0000004 <__crt0_stack_top+0x6fff0004>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     2a4:	fff70713          	addi	a4,a4,-1 # 3fff <__crt0_copy_data_src_begin+0x1763>
     2a8:	0017f793          	andi	a5,a5,1
     2ac:	fe0788e3          	beqz	a5,29c <conv1d_hw_min.constprop.0+0xdc>
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
        if ((status & 1U) == 0U) return 1;
    }
#endif
    __asm__ volatile ("fence" ::: "memory");
     2b0:	0ff0000f          	fence
    return 0;
     2b4:	00000513          	li	a0,0
}
     2b8:	00008067          	ret
    if ((status & 1U) == 0U) return 1;
     2bc:	00100513          	li	a0,1
     2c0:	00008067          	ret

000002c4 <dense_3_cfu.constprop.0>:
static __attribute__((noinline)) void dense_3_cfu(
     2c4:	fe010113          	addi	sp,sp,-32
     2c8:	80001337          	lui	t1,0x80001
     2cc:	80001f37          	lui	t5,0x80001
     2d0:	80001eb7          	lui	t4,0x80001
     2d4:	80001e37          	lui	t3,0x80001
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     2d8:	00010fb7          	lui	t6,0x10
static __attribute__((noinline)) void dense_3_cfu(
     2dc:	00812e23          	sw	s0,28(sp)
     2e0:	00912c23          	sw	s1,24(sp)
     2e4:	01212a23          	sw	s2,20(sp)
     2e8:	01312823          	sw	s3,16(sp)
     2ec:	01412623          	sw	s4,12(sp)
     2f0:	01512423          	sw	s5,8(sp)
     2f4:	8d430313          	addi	t1,t1,-1836 # 800008d4 <dense_w_packed>
     2f8:	4f8f0f13          	addi	t5,t5,1272 # 800014f8 <q_bias>
     2fc:	4ece8e93          	addi	t4,t4,1260 # 800014ec <q_mult>
     300:	4e0e0e13          	addi	t3,t3,1248 # 800014e0 <q_shift>
     304:	00358493          	addi	s1,a1,3
     308:	40050893          	addi	a7,a0,1024
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     30c:	ffff8f93          	addi	t6,t6,-1 # ffff <__crt0_copy_data_src_begin+0xd763>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     310:	40000437          	lui	s0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     314:	00100393          	li	t2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     318:	f8000293          	li	t0,-128
     31c:	07f00913          	li	s2,127
        for (; wi + 3U < full_words; wi += 4U) {
     320:	00050713          	mv	a4,a0
        const uint32_t *wc = w_packed[c];
     324:	00030613          	mv	a2,t1
        int32_t sum = 0;
     328:	00000693          	li	a3,0
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     32c:	00072783          	lw	a5,0(a4)
     330:	00062803          	lw	a6,0(a2)
     334:	0107878b          	.insn	4, 0x0107878b
            sum += dot4(in_words[wi],      wc[wi]);
     338:	00d787b3          	add	a5,a5,a3
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     33c:	00472803          	lw	a6,4(a4)
     340:	00462683          	lw	a3,4(a2)
     344:	00d8068b          	.insn	4, 0x00d8068b
            sum += dot4(in_words[wi + 1U], wc[wi + 1U]);
     348:	00d787b3          	add	a5,a5,a3
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     34c:	00872803          	lw	a6,8(a4)
     350:	00862683          	lw	a3,8(a2)
     354:	00d8080b          	.insn	4, 0x00d8080b
            sum += dot4(in_words[wi + 2U], wc[wi + 2U]);
     358:	010787b3          	add	a5,a5,a6
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     35c:	00c72683          	lw	a3,12(a4)
     360:	00c62803          	lw	a6,12(a2)
     364:	0106868b          	.insn	4, 0x0106868b
        for (; wi + 3U < full_words; wi += 4U) {
     368:	01070713          	addi	a4,a4,16
            sum += dot4(in_words[wi + 3U], wc[wi + 3U]);
     36c:	00d786b3          	add	a3,a5,a3
        for (; wi + 3U < full_words; wi += 4U) {
     370:	01060613          	addi	a2,a2,16
     374:	fae89ce3          	bne	a7,a4,32c <dense_3_cfu.constprop.0+0x68>
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     378:	40052783          	lw	a5,1024(a0)
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     37c:	40032703          	lw	a4,1024(t1)
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     380:	01f7f7b3          	and	a5,a5,t6
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     384:	00e7878b          	.insn	4, 0x00e7878b
    const int32_t corrected = raw + q_bias[ch];
     388:	000f2703          	lw	a4,0(t5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     38c:	000eaa83          	lw	s5,0(t4)
            sum += dot4(in_words[full_words] & mask, wc[full_words]);
     390:	00f686b3          	add	a3,a3,a5
    const int32_t corrected = raw + q_bias[ch];
     394:	00e686b3          	add	a3,a3,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     398:	03568733          	mul	a4,a3,s5
    const uint32_t shift = q_shift[ch];
     39c:	000e2a03          	lw	s4,0(t3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3a0:	f8000813          	li	a6,-128
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     3a4:	014399b3          	sll	s3,t2,s4
     3a8:	fff98993          	addi	s3,s3,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3ac:	0019d613          	srli	a2,s3,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3b0:	035696b3          	mulh	a3,a3,s5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     3b4:	008707b3          	add	a5,a4,s0
     3b8:	00e7b733          	sltu	a4,a5,a4
     3bc:	01f7d793          	srli	a5,a5,0x1f
     3c0:	00d70733          	add	a4,a4,a3
     3c4:	00171713          	slli	a4,a4,0x1
     3c8:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3cc:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3d0:	00f9f9b3          	and	s3,s3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3d4:	00e60733          	add	a4,a2,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3d8:	01373733          	sltu	a4,a4,s3
     3dc:	4147d7b3          	sra	a5,a5,s4
     3e0:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3e4:	0057ca63          	blt	a5,t0,3f8 <dense_3_cfu.constprop.0+0x134>
     3e8:	07f00813          	li	a6,127
     3ec:	00f94663          	blt	s2,a5,3f8 <dense_3_cfu.constprop.0+0x134>
     3f0:	01879813          	slli	a6,a5,0x18
     3f4:	41885813          	srai	a6,a6,0x18
        out[c] = requant_sample(sum, c, -128);
     3f8:	01058023          	sb	a6,0(a1)
    for (uint32_t c = 0; c < 3U; ++c) {
     3fc:	00158593          	addi	a1,a1,1
     400:	40430313          	addi	t1,t1,1028
     404:	004f0f13          	addi	t5,t5,4
     408:	004e8e93          	addi	t4,t4,4
     40c:	004e0e13          	addi	t3,t3,4
     410:	f0b498e3          	bne	s1,a1,320 <dense_3_cfu.constprop.0+0x5c>
}
     414:	01c12403          	lw	s0,28(sp)
     418:	01812483          	lw	s1,24(sp)
     41c:	01412903          	lw	s2,20(sp)
     420:	01012983          	lw	s3,16(sp)
     424:	00c12a03          	lw	s4,12(sp)
     428:	00812a83          	lw	s5,8(sp)
     42c:	02010113          	addi	sp,sp,32
     430:	00008067          	ret

00000434 <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     434:	00052603          	lw	a2,0(a0)
     438:	00196737          	lui	a4,0x196
     43c:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18660d>
     440:	02e60633          	mul	a2,a2,a4
     444:	3c6ef7b7          	lui	a5,0x3c6ef
     448:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     44c:	80001337          	lui	t1,0x80001
     450:	4f830313          	addi	t1,t1,1272 # 800014f8 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     454:	40000e37          	lui	t3,0x40000
     458:	fffe0693          	addi	a3,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     45c:	800018b7          	lui	a7,0x80001
     460:	4ec88893          	addi	a7,a7,1260 # 800014ec <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     464:	80001837          	lui	a6,0x80001
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     468:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     46c:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     470:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     474:	80058613          	addi	a2,a1,-2048
     478:	00c32023          	sw	a2,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     47c:	00052603          	lw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     480:	4e080813          	addi	a6,a6,1248 # 800014e0 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     484:	02e60633          	mul	a2,a2,a4
     488:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     48c:	00d675b3          	and	a1,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     490:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     494:	01c5e633          	or	a2,a1,t3
     498:	00c8a023          	sw	a2,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     49c:	00052603          	lw	a2,0(a0)
     4a0:	02e60633          	mul	a2,a2,a4
     4a4:	00f60633          	add	a2,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4a8:	01865593          	srli	a1,a2,0x18
     4ac:	0075f593          	andi	a1,a1,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4b0:	00c52023          	sw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     4b4:	00558613          	addi	a2,a1,5
     4b8:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4bc:	00052603          	lw	a2,0(a0)
     4c0:	02e60633          	mul	a2,a2,a4
     4c4:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4c8:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4cc:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     4d0:	80058613          	addi	a2,a1,-2048
     4d4:	00c32223          	sw	a2,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4d8:	00052603          	lw	a2,0(a0)
     4dc:	02e60633          	mul	a2,a2,a4
     4e0:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     4e4:	00d676b3          	and	a3,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4e8:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     4ec:	01c6e6b3          	or	a3,a3,t3
     4f0:	00d8a223          	sw	a3,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4f4:	00052683          	lw	a3,0(a0)
     4f8:	02e68733          	mul	a4,a3,a4
     4fc:	00f707b3          	add	a5,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     500:	0187d713          	srli	a4,a5,0x18
     504:	00777713          	andi	a4,a4,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     508:	00f52023          	sw	a5,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     50c:	00570793          	addi	a5,a4,5
     510:	00f82223          	sw	a5,4(a6)
}
     514:	00008067          	ret

00000518 <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     518:	800016b7          	lui	a3,0x80001
     51c:	4f868693          	addi	a3,a3,1272 # 800014f8 <q_bias>
     520:	0006a783          	lw	a5,0(a3)
     524:	f0000337          	lui	t1,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     528:	80001737          	lui	a4,0x80001
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     52c:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     530:	4ec70713          	addi	a4,a4,1260 # 800014ec <q_mult>
     534:	00072783          	lw	a5,0(a4)
     538:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     53c:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     540:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     544:	800017b7          	lui	a5,0x80001
     548:	4e078793          	addi	a5,a5,1248 # 800014e0 <q_shift>
     54c:	0007ae03          	lw	t3,0(a5)
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     550:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     554:	41c00e33          	neg	t3,t3
     558:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     55c:	0046ae03          	lw	t3,4(a3)
     560:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     564:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     568:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     56c:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     570:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     574:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     578:	0047a783          	lw	a5,4(a5)
     57c:	40f00e33          	neg	t3,a5
     580:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     584:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     588:	007f0737          	lui	a4,0x7f0
     58c:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     590:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     594:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     598:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     59c:	00001737          	lui	a4,0x1
     5a0:	12c7a623          	sw	a2,300(a5)
     5a4:	80070713          	addi	a4,a4,-2048 # 800 <main+0x238>
     5a8:	0080006f          	j	5b0 <preact_relu_dmem_min.constprop.0.isra.0+0x98>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     5ac:	00070a63          	beqz	a4,5c0 <preact_relu_dmem_min.constprop.0.isra.0+0xa8>
        status = regs[REG_VDMEM_CTRL];
     5b0:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     5b4:	fff70713          	addi	a4,a4,-1
     5b8:	0017f793          	andi	a5,a5,1
     5bc:	fe0788e3          	beqz	a5,5ac <preact_relu_dmem_min.constprop.0.isra.0+0x94>
    __asm__ volatile ("fence" ::: "memory");
     5c0:	0ff0000f          	fence
}
     5c4:	00008067          	ret

000005c8 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     5c8:	f9010113          	addi	sp,sp,-112
     5cc:	06112623          	sw	ra,108(sp)
     5d0:	06812423          	sw	s0,104(sp)
     5d4:	06912223          	sw	s1,100(sp)
     5d8:	07212023          	sw	s2,96(sp)
     5dc:	05312e23          	sw	s3,92(sp)
     5e0:	05412c23          	sw	s4,88(sp)
     5e4:	05512a23          	sw	s5,84(sp)
     5e8:	05612823          	sw	s6,80(sp)
     5ec:	05712623          	sw	s7,76(sp)
     5f0:	05812423          	sw	s8,72(sp)
     5f4:	05912223          	sw	s9,68(sp)
     5f8:	05a12023          	sw	s10,64(sp)
     5fc:	03b12e23          	sw	s11,60(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     600:	6ec010ef          	jal	1cec <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     604:	000055b7          	lui	a1,0x5
     608:	00000613          	li	a2,0
     60c:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2264>
     610:	fff50537          	lui	a0,0xfff50
     614:	78c010ef          	jal	1da0 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     618:	00100793          	li	a5,1
     61c:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     620:	80004737          	lui	a4,0x80004
     624:	00001637          	lui	a2,0x1
     628:	11470693          	addi	a3,a4,276 # 80004114 <buf0>
     62c:	80160613          	addi	a2,a2,-2047 # 801 <main+0x239>
     630:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     634:	00196537          	lui	a0,0x196
     638:	3c6ef5b7          	lui	a1,0x3c6ef
     63c:	00c68633          	add	a2,a3,a2
     640:	11470713          	addi	a4,a4,276
     644:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     648:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     64c:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     650:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     654:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     658:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     65c:	0187d693          	srli	a3,a5,0x18
     660:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     664:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     668:	fee614e3          	bne	a2,a4,650 <main+0x88>
     66c:	80000737          	lui	a4,0x80000
     670:	41470c13          	addi	s8,a4,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     674:	001965b7          	lui	a1,0x196
     678:	3c6ef637          	lui	a2,0x3c6ef
     67c:	020c0513          	addi	a0,s8,32
    for (uint32_t i = 0; i < count; ++i)
     680:	41470713          	addi	a4,a4,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     684:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     688:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     68c:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     690:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     694:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     698:	0187d693          	srli	a3,a5,0x18
     69c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     6a0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     6a4:	fee514e3          	bne	a0,a4,68c <main+0xc4>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     6a8:	02c10513          	addi	a0,sp,44
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6ac:	80001937          	lui	s2,0x80001
     6b0:	800014b7          	lui	s1,0x80001
     6b4:	80001437          	lui	s0,0x80001
     6b8:	02f12623          	sw	a5,44(sp)
     6bc:	4f890b93          	addi	s7,s2,1272 # 800014f8 <q_bias>
        fill_qparams(2U, &rng);
     6c0:	d75ff0ef          	jal	434 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6c4:	4ec48b13          	addi	s6,s1,1260 # 800014ec <q_mult>
     6c8:	4e040a93          	addi	s5,s0,1248 # 800014e0 <q_shift>
     6cc:	004bae03          	lw	t3,4(s7)
     6d0:	4ec4a303          	lw	t1,1260(s1)
     6d4:	004b2803          	lw	a6,4(s6)
     6d8:	4e042503          	lw	a0,1248(s0)
     6dc:	004aa683          	lw	a3,4(s5)
     6e0:	4f892e83          	lw	t4,1272(s2)
     6e4:	80000cb7          	lui	s9,0x80000
     6e8:	02c12783          	lw	a5,44(sp)
     6ec:	000c8713          	mv	a4,s9
     6f0:	000c8993          	mv	s3,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6f4:	001965b7          	lui	a1,0x196
     6f8:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6fc:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     700:	01c72223          	sw	t3,4(a4)
     704:	00672623          	sw	t1,12(a4)
     708:	01072823          	sw	a6,16(a4)
     70c:	00a72c23          	sw	a0,24(a4)
     710:	01dca023          	sw	t4,0(s9) # 80000000 <min_qparams.0>
     714:	00d72e23          	sw	a3,28(a4)
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
     718:	080c0513          	addi	a0,s8,128
     71c:	04898e13          	addi	t3,s3,72
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     720:	000c8a13          	mv	s4,s9
     724:	000c8813          	mv	a6,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     728:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     72c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     730:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     734:	fc050713          	addi	a4,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     738:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     73c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     740:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     744:	0187d693          	srli	a3,a5,0x18
     748:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     74c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     750:	fee514e3          	bne	a0,a4,738 <main+0x170>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     754:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     758:	02480813          	addi	a6,a6,36
     75c:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     760:	00c787b3          	add	a5,a5,a2
     764:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     768:	0147d793          	srli	a5,a5,0x14
     76c:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     770:	00f82023          	sw	a5,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     774:	00c70733          	add	a4,a4,a2
     778:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     77c:	00677733          	and	a4,a4,t1
     780:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     784:	00e82623          	sw	a4,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     788:	00c787b3          	add	a5,a5,a2
     78c:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     790:	0187d793          	srli	a5,a5,0x18
     794:	0077f793          	andi	a5,a5,7
     798:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     79c:	00f82c23          	sw	a5,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7a0:	00c707b3          	add	a5,a4,a2
     7a4:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     7a8:	0147d793          	srli	a5,a5,0x14
     7ac:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7b0:	00f82223          	sw	a5,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7b4:	00c70733          	add	a4,a4,a2
     7b8:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7bc:	00677733          	and	a4,a4,t1
     7c0:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7c4:	00e82823          	sw	a4,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7c8:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     7cc:	0187d713          	srli	a4,a5,0x18
     7d0:	00777713          	andi	a4,a4,7
     7d4:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7d8:	00e82e23          	sw	a4,28(a6)
        for (uint32_t k = 0; k < 2U; ++k) {
     7dc:	f50e1ce3          	bne	t3,a6,734 <main+0x16c>
     7e0:	100c0c13          	addi	s8,s8,256
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7e4:	001966b7          	lui	a3,0x196
     7e8:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7ec:	40000fb7          	lui	t6,0x40000
     7f0:	80000f37          	lui	t5,0x80000
        for (uint32_t k = 0; k < 2U; ++k) {
     7f4:	00300093          	li	ra,3
     7f8:	01812423          	sw	s8,8(sp)
     7fc:	000c0593          	mv	a1,s8
     800:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     804:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     808:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     80c:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     810:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     814:	01300d93          	li	s11,19
     818:	00008c13          	mv	s8,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     81c:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     820:	00058513          	mv	a0,a1
     824:	000f0393          	mv	t2,t5
     828:	00200093          	li	ra,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     82c:	00e787b3          	add	a5,a5,a4
     830:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     834:	0147d793          	srli	a5,a5,0x14
     838:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     83c:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     840:	00e60633          	add	a2,a2,a4
     844:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     848:	00567633          	and	a2,a2,t0
     84c:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     850:	00cf2623          	sw	a2,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     854:	00e787b3          	add	a5,a5,a4
     858:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     85c:	0187d793          	srli	a5,a5,0x18
     860:	0077f793          	andi	a5,a5,7
     864:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     868:	00ff2c23          	sw	a5,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     86c:	00e607b3          	add	a5,a2,a4
     870:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     874:	0147d793          	srli	a5,a5,0x14
     878:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     87c:	00ff2223          	sw	a5,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     880:	00e60633          	add	a2,a2,a4
     884:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     888:	00567633          	and	a2,a2,t0
     88c:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     890:	00cf2823          	sw	a2,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     894:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     898:	0187d613          	srli	a2,a5,0x18
     89c:	00767613          	andi	a2,a2,7
     8a0:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8a4:	00cf2e23          	sw	a2,28(t5)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     8a8:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8ac:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     8b0:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8b4:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     8b8:	0187d813          	srli	a6,a5,0x18
     8bc:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     8c0:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     8c4:	fec514e3          	bne	a0,a2,8ac <main+0x2e4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8c8:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     8cc:	02438393          	addi	t2,t2,36
     8d0:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8d4:	00ee0e33          	add	t3,t3,a4
     8d8:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8dc:	014e5e13          	srli	t3,t3,0x14
     8e0:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8e4:	01c3a023          	sw	t3,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8e8:	00e30333          	add	t1,t1,a4
     8ec:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8f0:	00537333          	and	t1,t1,t0
     8f4:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8f8:	0063a623          	sw	t1,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8fc:	00e787b3          	add	a5,a5,a4
     900:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     904:	0187d613          	srli	a2,a5,0x18
     908:	00767613          	andi	a2,a2,7
     90c:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     910:	00c3ac23          	sw	a2,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     914:	00e888b3          	add	a7,a7,a4
     918:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     91c:	0148d893          	srli	a7,a7,0x14
     920:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     924:	0113a223          	sw	a7,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     928:	00e80833          	add	a6,a6,a4
     92c:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     930:	00587833          	and	a6,a6,t0
     934:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     938:	0103a823          	sw	a6,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     93c:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     940:	0187de93          	srli	t4,a5,0x18
     944:	007efe93          	andi	t4,t4,7
     948:	005e8e93          	addi	t4,t4,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     94c:	01d3ae23          	sw	t4,28(t2)
            for (uint32_t k = 0; k < 2U; ++k) {
     950:	01a08663          	beq	ra,s10,95c <main+0x394>
     954:	00100093          	li	ra,1
     958:	f51ff06f          	j	8a8 <main+0x2e0>
     95c:	002c0c13          	addi	s8,s8,2
        for (uint32_t b = 0; b < 8U; ++b) {
     960:	06cf0f13          	addi	t5,t5,108
     964:	08058593          	addi	a1,a1,128
     968:	ebbc1ae3          	bne	s8,s11,81c <main+0x254>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     96c:	02c10513          	addi	a0,sp,44
     970:	01cba023          	sw	t3,0(s7)
     974:	006b2023          	sw	t1,0(s6)
     978:	00caa023          	sw	a2,0(s5)
     97c:	011ba223          	sw	a7,4(s7)
     980:	010b2223          	sw	a6,4(s6)
     984:	02f12623          	sw	a5,44(sp)
     988:	01daa223          	sw	t4,4(s5)
     98c:	aa9ff0ef          	jal	434 <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     990:	004aa683          	lw	a3,4(s5)
     994:	004bae03          	lw	t3,4(s7)
     998:	4ec4a303          	lw	t1,1260(s1)
     99c:	004b2883          	lw	a7,4(s6)
     9a0:	4e042803          	lw	a6,1248(s0)
     9a4:	4f892e83          	lw	t4,1272(s2)
     9a8:	80001737          	lui	a4,0x80001
     9ac:	00001537          	lui	a0,0x1
     9b0:	02c12783          	lw	a5,44(sp)
     9b4:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x63e>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9b8:	00196637          	lui	a2,0x196
     9bc:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     9c0:	3eda2423          	sw	a3,1000(s4)
     9c4:	50470693          	addi	a3,a4,1284 # 80001504 <w_buf>
     9c8:	3dda2623          	sw	t4,972(s4)
     9cc:	3dca2823          	sw	t3,976(s4)
     9d0:	3c6a2c23          	sw	t1,984(s4)
     9d4:	3d1a2e23          	sw	a7,988(s4)
     9d8:	3f0a2223          	sw	a6,996(s4)
     9dc:	00a68533          	add	a0,a3,a0
     9e0:	50470713          	addi	a4,a4,1284
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9e4:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     9e8:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     9ec:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     9f0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9f4:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     9f8:	0187d693          	srli	a3,a5,0x18
     9fc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     a00:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     a04:	fee514e3          	bne	a0,a4,9ec <main+0x424>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a08:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a0c:	40000737          	lui	a4,0x40000
     a10:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a14:	00b787b3          	add	a5,a5,a1
     a18:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a1c:	0147d793          	srli	a5,a5,0x14
     a20:	80078793          	addi	a5,a5,-2048
     a24:	00fba023          	sw	a5,0(s7)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a28:	3efa2823          	sw	a5,1008(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a2c:	00b50533          	add	a0,a0,a1
     a30:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a34:	00d57533          	and	a0,a0,a3
     a38:	00e56533          	or	a0,a0,a4
     a3c:	00ab2023          	sw	a0,0(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a40:	3eaa2e23          	sw	a0,1020(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a44:	00b787b3          	add	a5,a5,a1
     a48:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a4c:	0187d793          	srli	a5,a5,0x18
     a50:	0077f793          	andi	a5,a5,7
     a54:	00578793          	addi	a5,a5,5
     a58:	00faa023          	sw	a5,0(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a5c:	40fa2423          	sw	a5,1032(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a60:	00b507b3          	add	a5,a0,a1
     a64:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a68:	0147d793          	srli	a5,a5,0x14
     a6c:	80078793          	addi	a5,a5,-2048
     a70:	00fba223          	sw	a5,4(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a74:	3efa2a23          	sw	a5,1012(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a78:	00b50533          	add	a0,a0,a1
     a7c:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a80:	00d57533          	and	a0,a0,a3
     a84:	00e56533          	or	a0,a0,a4
     a88:	00ab2223          	sw	a0,4(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     a8c:	40aa2023          	sw	a0,1024(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a90:	00b787b3          	add	a5,a5,a1
     a94:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a98:	0187d793          	srli	a5,a5,0x18
     a9c:	0077f793          	andi	a5,a5,7
     aa0:	00578793          	addi	a5,a5,5
     aa4:	00faa223          	sw	a5,4(s5)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     aa8:	40fa2623          	sw	a5,1036(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aac:	00b507b3          	add	a5,a0,a1
     ab0:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     ab4:	0147d793          	srli	a5,a5,0x14
     ab8:	80078793          	addi	a5,a5,-2048
     abc:	00fba423          	sw	a5,8(s7)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ac0:	3efa2c23          	sw	a5,1016(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ac4:	00b50533          	add	a0,a0,a1
     ac8:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     acc:	00d57533          	and	a0,a0,a3
     ad0:	00e56733          	or	a4,a0,a4
     ad4:	00eb2423          	sw	a4,8(s6)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     ad8:	40ea2223          	sw	a4,1028(s4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     adc:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     ae0:	0187d713          	srli	a4,a5,0x18
     ae4:	00777713          	andi	a4,a4,7
     ae8:	00570713          	addi	a4,a4,5
     aec:	00eaa423          	sw	a4,8(s5)
    for (uint32_t c = 0; c < ch; ++c) {
     af0:	02f12623          	sw	a5,44(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     af4:	40ea2823          	sw	a4,1040(s4)
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     af8:	00000793          	li	a5,0
     afc:	fff00713          	li	a4,-1
     b00:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b04:	50079e63          	bnez	a5,1020 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b08:	80808737          	lui	a4,0x80808
     b0c:	08070713          	addi	a4,a4,128 # 80808080 <__crt0_stack_top+0x7f8080>
     b10:	00e7068b          	.insn	4, 0x00e7068b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b14:	000107b7          	lui	a5,0x10
     b18:	50f69463          	bne	a3,a5,1020 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b1c:	7f7f87b7          	lui	a5,0x7f7f8
     b20:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
     b24:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b28:	ffff0737          	lui	a4,0xffff0
     b2c:	20070713          	addi	a4,a4,512 # ffff0200 <__crt0_stack_top+0x7ffe0200>
     b30:	4ee79863          	bne	a5,a4,1020 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b34:	040407b7          	lui	a5,0x4040
     b38:	03ff0737          	lui	a4,0x3ff0
     b3c:	e0178793          	addi	a5,a5,-511 # 403fe01 <__neorv32_ram_size+0x402fe01>
     b40:	10270713          	addi	a4,a4,258 # 3ff0102 <__neorv32_ram_size+0x3fe0102>
     b44:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b48:	00900713          	li	a4,9
     b4c:	4ce79a63          	bne	a5,a4,1020 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b50:	817f87b7          	lui	a5,0x817f8
     b54:	01ff0737          	lui	a4,0x1ff0
     b58:	00178793          	addi	a5,a5,1 # 817f8001 <__crt0_stack_top+0x17e8001>
     b5c:	28070713          	addi	a4,a4,640 # 1ff0280 <__neorv32_ram_size+0x1fe0280>
     b60:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b64:	d8200713          	li	a4,-638
     b68:	4ae79c63          	bne	a5,a4,1020 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b6c:	ff0107b7          	lui	a5,0xff010
     b70:	7f010737          	lui	a4,0x7f010
     b74:	20378793          	addi	a5,a5,515 # ff010203 <__crt0_stack_top+0x7f000203>
     b78:	f0270713          	addi	a4,a4,-254 # 7f00ff02 <__neorv32_ram_size+0x7effff02>
     b7c:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b80:	f8500713          	li	a4,-123
     b84:	48e79e63          	bne	a5,a4,1020 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b88:	800107b7          	lui	a5,0x80010
     b8c:	00d7878b          	.insn	4, 0x00d7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     b90:	00100713          	li	a4,1
     b94:	48e79663          	bne	a5,a4,1020 <main+0xa58>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     b98:	fe0307b7          	lui	a5,0xfe030
     b9c:	01020737          	lui	a4,0x1020
     ba0:	58178793          	addi	a5,a5,1409 # fe030581 <__crt0_stack_top+0x7e020581>
     ba4:	30470713          	addi	a4,a4,772 # 1020304 <__neorv32_ram_size+0x1010304>
     ba8:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     bac:	e1700713          	li	a4,-489
     bb0:	46e79863          	bne	a5,a4,1020 <main+0xa58>
        ++qi;
    }

#ifdef AFIB_DENSE_CFU
    const unsigned cfu_vectors = cfu_self_test();
    if (cfu_vectors == 0U) {
     bb4:	800017b7          	lui	a5,0x80001
    for (uint32_t c = 0; c < 3U; ++c) {
     bb8:	00001337          	lui	t1,0x1
     bbc:	80001837          	lui	a6,0x80001
     bc0:	50478793          	addi	a5,a5,1284 # 80001504 <w_buf>
     bc4:	8d480813          	addi	a6,a6,-1836 # 800008d4 <dense_w_packed>
     bc8:	40278513          	addi	a0,a5,1026
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     bcc:	00300893          	li	a7,3
    for (uint32_t c = 0; c < 3U; ++c) {
     bd0:	c0930313          	addi	t1,t1,-1015 # c09 <main+0x641>
                    packed |= (uint32_t)(uint8_t)wc[base + b] << (8U * b);
     bd4:	bff54583          	lbu	a1,-1025(a0)
     bd8:	bfe54783          	lbu	a5,-1026(a0)
     bdc:	c0050713          	addi	a4,a0,-1024
     be0:	00859593          	slli	a1,a1,0x8
     be4:	00f5e5b3          	or	a1,a1,a5
     be8:	00080e13          	mv	t3,a6
     bec:	00074783          	lbu	a5,0(a4)
     bf0:	00174603          	lbu	a2,1(a4)
     bf4:	00374683          	lbu	a3,3(a4)
     bf8:	01079793          	slli	a5,a5,0x10
     bfc:	01861613          	slli	a2,a2,0x18
     c00:	00274e83          	lbu	t4,2(a4)
     c04:	00c7e7b3          	or	a5,a5,a2
     c08:	00b7e7b3          	or	a5,a5,a1
            dense_w_packed[c][wi] = packed;
     c0c:	00fe2023          	sw	a5,0(t3)
                if (base + b < flat_len)
     c10:	00470713          	addi	a4,a4,4
                    packed |= (uint32_t)(uint8_t)wc[base + b] << (8U * b);
     c14:	00869793          	slli	a5,a3,0x8
     c18:	01d7e5b3          	or	a1,a5,t4
                if (base + b < flat_len)
     c1c:	004e0e13          	addi	t3,t3,4
     c20:	fca716e3          	bne	a4,a0,bec <main+0x624>
            dense_w_packed[c][wi] = packed;
     c24:	40b82023          	sw	a1,1024(a6)
    for (uint32_t c = 0; c < 3U; ++c) {
     c28:	40288893          	addi	a7,a7,1026
     c2c:	40480813          	addi	a6,a6,1028
     c30:	40270513          	addi	a0,a4,1026
     c34:	fa6890e3          	bne	a7,t1,bd4 <main+0x60c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     c38:	b0002c73          	csrr	s8,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     c3c:	004a2e83          	lw	t4,4(s4)
     c40:	00ca2e03          	lw	t3,12(s4)
     c44:	010a2303          	lw	t1,16(s4)
     c48:	018a2883          	lw	a7,24(s4)
     c4c:	01ca2f83          	lw	t6,28(s4)
     c50:	000caf03          	lw	t5,0(s9)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     c54:	80003db7          	lui	s11,0x80003
     c58:	000016b7          	lui	a3,0x1
     c5c:	800005b7          	lui	a1,0x80000
     c60:	80004537          	lui	a0,0x80004
     c64:	00000813          	li	a6,0
     c68:	00100793          	li	a5,1
     c6c:	00100713          	li	a4,1
     c70:	80168693          	addi	a3,a3,-2047 # 801 <main+0x239>
     c74:	110d8613          	addi	a2,s11,272 # 80003110 <buf1>
     c78:	41458593          	addi	a1,a1,1044 # 80000414 <min_conv_w.1>
     c7c:	11450513          	addi	a0,a0,276 # 80004114 <buf0>
    LOAD_MIN_QP(qi, 2U); ++qi;
     c80:	4fe92c23          	sw	t5,1272(s2)
     c84:	01dba223          	sw	t4,4(s7)
     c88:	4fc4a623          	sw	t3,1260(s1)
     c8c:	006b2223          	sw	t1,4(s6)
     c90:	4f142023          	sw	a7,1248(s0)
     c94:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     c98:	d28ff0ef          	jal	1c0 <conv1d_hw_min.constprop.0>
     c9c:	68051063          	bnez	a0,131c <main+0xd54>
    __asm__ volatile ("fence" ::: "memory");
     ca0:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     ca4:	f00007b7          	lui	a5,0xf0000
     ca8:	110d8c93          	addi	s9,s11,272
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cac:	80002d37          	lui	s10,0x80002
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     cb0:	1397a023          	sw	s9,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cb4:	10cd0713          	addi	a4,s10,268 # 8000210c <buf_skip>
     cb8:	00e12823          	sw	a4,16(sp)
    regs[REG_VDMEM_CTRL] = ctrl;
     cbc:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cc0:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     cc4:	10a68693          	addi	a3,a3,266 # 8010a <__neorv32_ram_size+0x7010a>
     cc8:	00001737          	lui	a4,0x1
     ccc:	12d7a623          	sw	a3,300(a5)
     cd0:	80070713          	addi	a4,a4,-2048 # 800 <main+0x238>
        status = regs[REG_VDMEM_CTRL];
     cd4:	f00006b7          	lui	a3,0xf0000
     cd8:	0080006f          	j	ce0 <main+0x718>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     cdc:	00070a63          	beqz	a4,cf0 <main+0x728>
        status = regs[REG_VDMEM_CTRL];
     ce0:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     ce4:	fff70713          	addi	a4,a4,-1
     ce8:	0017f793          	andi	a5,a5,1
     cec:	fe0788e3          	beqz	a5,cdc <main+0x714>
    __asm__ volatile ("fence" ::: "memory");
     cf0:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     cf4:	028a2e03          	lw	t3,40(s4)
     cf8:	030a2303          	lw	t1,48(s4)
     cfc:	034a2883          	lw	a7,52(s4)
     d00:	03ca2f03          	lw	t5,60(s4)
     d04:	040a2f83          	lw	t6,64(s4)
     d08:	024a2e83          	lw	t4,36(s4)
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d0c:	000016b7          	lui	a3,0x1
     d10:	80004d37          	lui	s10,0x80004
     d14:	800005b7          	lui	a1,0x80000
     d18:	00000813          	li	a6,0
     d1c:	00100793          	li	a5,1
     d20:	00200713          	li	a4,2
     d24:	80168693          	addi	a3,a3,-2047 # 801 <main+0x239>
     d28:	114d0613          	addi	a2,s10,276 # 80004114 <buf0>
     d2c:	45458593          	addi	a1,a1,1108 # 80000454 <min_conv_w.1+0x40>
     d30:	110d8513          	addi	a0,s11,272
    LOAD_MIN_QP(qi, 2U); ++qi;
     d34:	4fd92c23          	sw	t4,1272(s2)
     d38:	01cba223          	sw	t3,4(s7)
     d3c:	4e64a623          	sw	t1,1260(s1)
     d40:	011b2223          	sw	a7,4(s6)
     d44:	4fe42023          	sw	t5,1248(s0)
     d48:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     d4c:	c74ff0ef          	jal	1c0 <conv1d_hw_min.constprop.0>
     d50:	2e051063          	bnez	a0,1030 <main+0xa68>
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     d54:	04ca2e03          	lw	t3,76(s4)
     d58:	054a2303          	lw	t1,84(s4)
     d5c:	058a2883          	lw	a7,88(s4)
     d60:	060a2f03          	lw	t5,96(s4)
     d64:	064a2f83          	lw	t6,100(s4)
     d68:	048a2e83          	lw	t4,72(s4)
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     d6c:	000016b7          	lui	a3,0x1
     d70:	f8000813          	li	a6,-128
     d74:	00200793          	li	a5,2
     d78:	00200713          	li	a4,2
     d7c:	80168693          	addi	a3,a3,-2047 # 801 <main+0x239>
     d80:	110d8613          	addi	a2,s11,272
     d84:	c9418593          	addi	a1,gp,-876 # 80000494 <min_conv_w.1+0x80>
     d88:	114d0513          	addi	a0,s10,276
    LOAD_MIN_QP(qi, 2U); ++qi;
     d8c:	4fd92c23          	sw	t4,1272(s2)
     d90:	01cba223          	sw	t3,4(s7)
     d94:	4e64a623          	sw	t1,1260(s1)
     d98:	011b2223          	sw	a7,4(s6)
     d9c:	4fe42023          	sw	t5,1248(s0)
     da0:	01faa223          	sw	t6,4(s5)
    if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     da4:	c1cff0ef          	jal	1c0 <conv1d_hw_min.constprop.0>
     da8:	28051463          	bnez	a0,1030 <main+0xa68>
    __asm__ volatile ("fence" ::: "memory");
     dac:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     db0:	01012703          	lw	a4,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     db4:	f00007b7          	lui	a5,0xf0000
     db8:	1397a023          	sw	s9,288(a5) # f0000120 <__crt0_stack_top+0x6fff0120>
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     dbc:	12e7a223          	sw	a4,292(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     dc0:	000806b7          	lui	a3,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     dc4:	114d0713          	addi	a4,s10,276
     dc8:	12e7a423          	sw	a4,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     dcc:	20168693          	addi	a3,a3,513 # 80201 <__neorv32_ram_size+0x70201>
     dd0:	00001737          	lui	a4,0x1
     dd4:	12d7a623          	sw	a3,300(a5)
     dd8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x238>
        status = regs[REG_VDMEM_CTRL];
     ddc:	f00006b7          	lui	a3,0xf0000
     de0:	0080006f          	j	de8 <main+0x820>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     de4:	00070a63          	beqz	a4,df8 <main+0x830>
        status = regs[REG_VDMEM_CTRL];
     de8:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     dec:	fff70713          	addi	a4,a4,-1
     df0:	0017f793          	andi	a5,a5,1
     df4:	fe0788e3          	beqz	a5,de4 <main+0x81c>
    __asm__ volatile ("fence" ::: "memory");
     df8:	0ff0000f          	fence
     dfc:	00300793          	li	a5,3
     e00:	00f12623          	sw	a5,12(sp)
     e04:	800047b7          	lui	a5,0x80004
     e08:	11478d13          	addi	s10,a5,276 # 80004114 <buf0>
    regs[REG_VDMEM_CTRL] = ctrl;
     e0c:	00040637          	lui	a2,0x40
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e10:	000d0713          	mv	a4,s10
    regs[REG_VDMEM_CTRL] = ctrl;
     e14:	20160613          	addi	a2,a2,513 # 40201 <__neorv32_ram_size+0x30201>
     e18:	00098d13          	mv	s10,s3
    __asm__ volatile ("fence" ::: "memory");
     e1c:	40100693          	li	a3,1025
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e20:	00800793          	li	a5,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     e24:	f0000db7          	lui	s11,0xf0000
     e28:	01812e23          	sw	s8,28(sp)
     e2c:	00c12c23          	sw	a2,24(sp)
     e30:	00070993          	mv	s3,a4
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     e34:	00869713          	slli	a4,a3,0x8
     e38:	00f76c33          	or	s8,a4,a5
     e3c:	002c6793          	ori	a5,s8,2
    __asm__ volatile ("fence" ::: "memory");
     e40:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     e44:	01012703          	lw	a4,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     e48:	133da023          	sw	s3,288(s11) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     e4c:	12eda423          	sw	a4,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     e50:	00001737          	lui	a4,0x1
     e54:	12fda623          	sw	a5,300(s11)
     e58:	80070713          	addi	a4,a4,-2048 # 800 <main+0x238>
     e5c:	0080006f          	j	e64 <main+0x89c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e60:	00070a63          	beqz	a4,e74 <main+0x8ac>
        status = regs[REG_VDMEM_CTRL];
     e64:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     e68:	fff70713          	addi	a4,a4,-1
     e6c:	0017f793          	andi	a5,a5,1
     e70:	fe0788e3          	beqz	a5,e60 <main+0x898>
    __asm__ volatile ("fence" ::: "memory");
     e74:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     e78:	06cd2f03          	lw	t5,108(s10)
     e7c:	070d2e83          	lw	t4,112(s10)
     e80:	078d2e03          	lw	t3,120(s10)
     e84:	07cd2803          	lw	a6,124(s10)
     e88:	084d2703          	lw	a4,132(s10)
     e8c:	088d2783          	lw	a5,136(s10)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     e90:	00068613          	mv	a2,a3
     e94:	000c8593          	mv	a1,s9
     e98:	00098513          	mv	a0,s3
     e9c:	00d12a23          	sw	a3,20(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     ea0:	4fe92c23          	sw	t5,1272(s2)
     ea4:	01dba223          	sw	t4,4(s7)
     ea8:	4fc4a623          	sw	t3,1260(s1)
     eac:	010b2223          	sw	a6,4(s6)
     eb0:	4ee42023          	sw	a4,1248(s0)
     eb4:	00faa223          	sw	a5,4(s5)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     eb8:	e60ff0ef          	jal	518 <preact_relu_dmem_min.constprop.0.isra.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     ebc:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     ec0:	090d2383          	lw	t2,144(s10)
     ec4:	094d2283          	lw	t0,148(s10)
     ec8:	09cd2f83          	lw	t6,156(s10)
     ecc:	0a0d2f03          	lw	t5,160(s10)
     ed0:	0a8d2e83          	lw	t4,168(s10)
     ed4:	0acd2e03          	lw	t3,172(s10)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     ed8:	01412683          	lw	a3,20(sp)
     edc:	00000813          	li	a6,0
     ee0:	00100793          	li	a5,1
     ee4:	00200713          	li	a4,2
     ee8:	00098613          	mv	a2,s3
     eec:	fc058593          	addi	a1,a1,-64
     ef0:	000c8513          	mv	a0,s9
        LOAD_MIN_QP(qi, 2U); ++qi;
     ef4:	4e792c23          	sw	t2,1272(s2)
     ef8:	005ba223          	sw	t0,4(s7)
     efc:	4ff4a623          	sw	t6,1260(s1)
     f00:	01eb2223          	sw	t5,4(s6)
     f04:	4fd42023          	sw	t4,1248(s0)
     f08:	01caa223          	sw	t3,4(s5)
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     f0c:	ab4ff0ef          	jal	1c0 <conv1d_hw_min.constprop.0>
     f10:	12051063          	bnez	a0,1030 <main+0xa68>
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
     f14:	00c12883          	lw	a7,12(sp)
     f18:	0b4d2383          	lw	t2,180(s10)
     f1c:	0b8d2283          	lw	t0,184(s10)
     f20:	0c0d2f83          	lw	t6,192(s10)
     f24:	0c4d2f03          	lw	t5,196(s10)
     f28:	0ccd2e83          	lw	t4,204(s10)
     f2c:	0d0d2e03          	lw	t3,208(s10)
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
#else
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     f30:	01412683          	lw	a3,20(sp)
     f34:	00812583          	lw	a1,8(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     f38:	00388893          	addi	a7,a7,3
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     f3c:	f8000813          	li	a6,-128
     f40:	00100793          	li	a5,1
     f44:	00200713          	li	a4,2
     f48:	000c8613          	mv	a2,s9
     f4c:	00098513          	mv	a0,s3
        LOAD_MIN_QP(qi, 2U); ++qi;
     f50:	4e792c23          	sw	t2,1272(s2)
     f54:	005ba223          	sw	t0,4(s7)
     f58:	4ff4a623          	sw	t6,1260(s1)
     f5c:	01eb2223          	sw	t5,4(s6)
     f60:	4fd42023          	sw	t4,1248(s0)
     f64:	01caa223          	sw	t3,4(s5)
     f68:	01112623          	sw	a7,12(sp)
        if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     f6c:	a54ff0ef          	jal	1c0 <conv1d_hw_min.constprop.0>
     f70:	0c051063          	bnez	a0,1030 <main+0xa68>
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     f74:	003c6c13          	ori	s8,s8,3
    __asm__ volatile ("fence" ::: "memory");
     f78:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     f7c:	139da023          	sw	s9,288(s11)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     f80:	133da423          	sw	s3,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     f84:	00001737          	lui	a4,0x1
     f88:	138da623          	sw	s8,300(s11)
     f8c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x238>
     f90:	0080006f          	j	f98 <main+0x9d0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f94:	00070a63          	beqz	a4,fa8 <main+0x9e0>
        status = regs[REG_VDMEM_CTRL];
     f98:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f9c:	fff70713          	addi	a4,a4,-1
     fa0:	0017f793          	andi	a5,a5,1
     fa4:	fe0788e3          	beqz	a5,f94 <main+0x9cc>
    __asm__ volatile ("fence" ::: "memory");
     fa8:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     fac:	0ff0000f          	fence
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     fb0:	01012783          	lw	a5,16(sp)
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     fb4:	133da023          	sw	s3,288(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     fb8:	00001737          	lui	a4,0x1
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     fbc:	12fda223          	sw	a5,292(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     fc0:	01812783          	lw	a5,24(sp)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     fc4:	139da423          	sw	s9,296(s11)
    regs[REG_VDMEM_CTRL] = ctrl;
     fc8:	80070713          	addi	a4,a4,-2048 # 800 <main+0x238>
     fcc:	12fda623          	sw	a5,300(s11)
    uint32_t polls = 0, status = 0;
     fd0:	0080006f          	j	fd8 <main+0xa10>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     fd4:	00070a63          	beqz	a4,fe8 <main+0xa20>
        status = regs[REG_VDMEM_CTRL];
     fd8:	12cda783          	lw	a5,300(s11)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     fdc:	fff70713          	addi	a4,a4,-1
     fe0:	0017f793          	andi	a5,a5,1
     fe4:	fe0788e3          	beqz	a5,fd4 <main+0xa0c>
    __asm__ volatile ("fence" ::: "memory");
     fe8:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
     fec:	00812703          	lw	a4,8(sp)
     ff0:	01b00613          	li	a2,27
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     ff4:	00000793          	li	a5,0
    for (uint32_t b = 0; b < 8U; ++b) {
     ff8:	08070713          	addi	a4,a4,128
     ffc:	00e12423          	sw	a4,8(sp)
    1000:	00c12703          	lw	a4,12(sp)
    1004:	06cd0d13          	addi	s10,s10,108
    1008:	20100693          	li	a3,513
    100c:	06c70463          	beq	a4,a2,1074 <main+0xaac>
    1010:	000c8713          	mv	a4,s9
    1014:	00098c93          	mv	s9,s3
    1018:	00070993          	mv	s3,a4
    101c:	e19ff06f          	j	e34 <main+0x86c>
        LOG("AFIB_MIN_ERROR,CFU_SELFTEST\n");
    1020:	000025b7          	lui	a1,0x2
    1024:	2dc58593          	addi	a1,a1,732 # 22dc <__fini_array_end>
    1028:	fff50537          	lui	a0,0xfff50
    102c:	1e8010ef          	jal	2214 <neorv32_uart_printf>
        return 1;
    1030:	00100e13          	li	t3,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
    1034:	06c12083          	lw	ra,108(sp)
    1038:	06812403          	lw	s0,104(sp)
    103c:	06412483          	lw	s1,100(sp)
    1040:	06012903          	lw	s2,96(sp)
    1044:	05c12983          	lw	s3,92(sp)
    1048:	05812a03          	lw	s4,88(sp)
    104c:	05412a83          	lw	s5,84(sp)
    1050:	05012b03          	lw	s6,80(sp)
    1054:	04c12b83          	lw	s7,76(sp)
    1058:	04812c03          	lw	s8,72(sp)
    105c:	04412c83          	lw	s9,68(sp)
    1060:	04012d03          	lw	s10,64(sp)
    1064:	03c12d83          	lw	s11,60(sp)
    1068:	000e0513          	mv	a0,t3
    106c:	07010113          	addi	sp,sp,112
    1070:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
    1074:	3d0a2883          	lw	a7,976(s4)
    1078:	3d8a2803          	lw	a6,984(s4)
    107c:	3dca2683          	lw	a3,988(s4)
    1080:	3e4a2703          	lw	a4,996(s4)
    1084:	3e8a2783          	lw	a5,1000(s4)
    1088:	3cca2e83          	lw	t4,972(s4)
    108c:	00a12423          	sw	a0,8(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    1090:	00098593          	mv	a1,s3
    1094:	000c8513          	mv	a0,s9
    1098:	20100613          	li	a2,513
    LOAD_MIN_QP(qi, 2U); ++qi;
    109c:	4fd92c23          	sw	t4,1272(s2)
    10a0:	011ba223          	sw	a7,4(s7)
    10a4:	4f04a623          	sw	a6,1260(s1)
    10a8:	00db2223          	sw	a3,4(s6)
    10ac:	4ee42023          	sw	a4,1248(s0)
    10b0:	00faa223          	sw	a5,4(s5)
    10b4:	01c12c03          	lw	s8,28(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    10b8:	c60ff0ef          	jal	518 <preact_relu_dmem_min.constprop.0.isra.0>
    LOAD_MIN_QP(qi, 3U); ++qi;
    10bc:	3f0a2f83          	lw	t6,1008(s4)
    10c0:	3f4a2f03          	lw	t5,1012(s4)
    10c4:	3f8a2e83          	lw	t4,1016(s4)
    10c8:	3fca2883          	lw	a7,1020(s4)
    10cc:	400a2803          	lw	a6,1024(s4)
    10d0:	404a2603          	lw	a2,1028(s4)
    10d4:	408a2683          	lw	a3,1032(s4)
    10d8:	40ca2703          	lw	a4,1036(s4)
    10dc:	410a2783          	lw	a5,1040(s4)
    dense_3_cfu(p_next->words, dense_w_packed, logits, 1026U);
    10e0:	02010593          	addi	a1,sp,32
    10e4:	00098513          	mv	a0,s3
    LOAD_MIN_QP(qi, 3U); ++qi;
    10e8:	01fba023          	sw	t6,0(s7)
    10ec:	01eba223          	sw	t5,4(s7)
    10f0:	01dba423          	sw	t4,8(s7)
    10f4:	011b2023          	sw	a7,0(s6)
    10f8:	010b2223          	sw	a6,4(s6)
    10fc:	00cb2423          	sw	a2,8(s6)
    1100:	00daa023          	sw	a3,0(s5)
    1104:	00eaa223          	sw	a4,4(s5)
    1108:	00faa423          	sw	a5,8(s5)
    LOAD_MIN_QP(qi, 2U); ++qi;
    110c:	00098d13          	mv	s10,s3
    dense_3_cfu(p_next->words, dense_w_packed, logits, 1026U);
    1110:	9b4ff0ef          	jal	2c4 <dense_3_cfu.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1114:	b00029f3          	csrr	s3,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1118:	02014783          	lbu	a5,32(sp)
    111c:	811ca6b7          	lui	a3,0x811ca
    1120:	dc568693          	addi	a3,a3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1124:	01000737          	lui	a4,0x1000
    1128:	19370713          	addi	a4,a4,403 # 1000193 <__neorv32_ram_size+0xff0193>
    112c:	00d7c7b3          	xor	a5,a5,a3
    1130:	02e787b3          	mul	a5,a5,a4
    1134:	02114683          	lbu	a3,33(sp)
    1138:	02214a03          	lbu	s4,34(sp)
    const uint32_t total_cycles = t_end - t_start;
    113c:	418989b3          	sub	s3,s3,s8
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1140:	00d7c7b3          	xor	a5,a5,a3
    1144:	02e787b3          	mul	a5,a5,a4
    1148:	00fa4a33          	xor	s4,s4,a5
    114c:	02ea0a33          	mul	s4,s4,a4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1150:	b00026f3          	csrr	a3,mcycle
    for (uint32_t c = 0; c < 3U; ++c) {
    1154:	00812e03          	lw	t3,8(sp)
    1158:	00001eb7          	lui	t4,0x1
    115c:	02410893          	addi	a7,sp,36
    1160:	4f890913          	addi	s2,s2,1272
    1164:	4ec48493          	addi	s1,s1,1260
    1168:	4e040413          	addi	s0,s0,1248
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    116c:	00000813          	li	a6,0
    1170:	402d0513          	addi	a0,s10,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1174:	400002b7          	lui	t0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1178:	00100f93          	li	t6,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    117c:	f8000f13          	li	t5,-128
    1180:	07f00393          	li	t2,127
    for (uint32_t c = 0; c < 3U; ++c) {
    1184:	c06e8e93          	addi	t4,t4,-1018 # c06 <main+0x63e>
        for (uint32_t i = 0; i < flat_len; ++i)
    1188:	800017b7          	lui	a5,0x80001
    118c:	50478793          	addi	a5,a5,1284 # 80001504 <w_buf>
    1190:	00f80633          	add	a2,a6,a5
        int32_t sum = 0;
    1194:	00000593          	li	a1,0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1198:	000d0793          	mv	a5,s10
            sum += (int32_t)in[i] * (int32_t)wc[i];
    119c:	00078703          	lb	a4,0(a5)
    11a0:	00060303          	lb	t1,0(a2)
        for (uint32_t i = 0; i < flat_len; ++i)
    11a4:	00178793          	addi	a5,a5,1
    11a8:	00160613          	addi	a2,a2,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    11ac:	02670733          	mul	a4,a4,t1
    11b0:	00e585b3          	add	a1,a1,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    11b4:	fef514e3          	bne	a0,a5,119c <main+0xbd4>
    const int32_t corrected = raw + q_bias[ch];
    11b8:	00092703          	lw	a4,0(s2)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    11bc:	0004a783          	lw	a5,0(s1)
    const uint32_t shift = q_shift[ch];
    11c0:	00042303          	lw	t1,0(s0)
    const int32_t corrected = raw + q_bias[ch];
    11c4:	00e585b3          	add	a1,a1,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    11c8:	02f58733          	mul	a4,a1,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    11cc:	006f90b3          	sll	ra,t6,t1
    11d0:	fff08093          	addi	ra,ra,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    11d4:	0010da93          	srli	s5,ra,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    11d8:	f8000613          	li	a2,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    11dc:	02f595b3          	mulh	a1,a1,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    11e0:	005707b3          	add	a5,a4,t0
    11e4:	00e7b733          	sltu	a4,a5,a4
    11e8:	01f7d793          	srli	a5,a5,0x1f
    11ec:	00b70733          	add	a4,a4,a1
    11f0:	00171713          	slli	a4,a4,0x1
    11f4:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    11f8:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    11fc:	00f0f5b3          	and	a1,ra,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1200:	00ea8733          	add	a4,s5,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1204:	00b73733          	sltu	a4,a4,a1
    1208:	4067d7b3          	sra	a5,a5,t1
    120c:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1210:	01e7c863          	blt	a5,t5,1220 <main+0xc58>
    1214:	10f3ce63          	blt	t2,a5,1330 <main+0xd68>
    1218:	01879613          	slli	a2,a5,0x18
    121c:	41865613          	srai	a2,a2,0x18
        out[c] = requant_sample(sum, c, -128);
    1220:	00c88023          	sb	a2,0(a7)
    for (uint32_t c = 0; c < 3U; ++c) {
    1224:	40280813          	addi	a6,a6,1026
    1228:	00188893          	addi	a7,a7,1
    122c:	00490913          	addi	s2,s2,4
    1230:	00448493          	addi	s1,s1,4
    1234:	00440413          	addi	s0,s0,4
    1238:	f5d818e3          	bne	a6,t4,1188 <main+0xbc0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    123c:	01c12423          	sw	t3,8(sp)
    1240:	b0002473          	csrr	s0,mcycle
    const uint32_t dense_sw_cycles = cycle() - td0;
    1244:	40d40433          	sub	s0,s0,a3
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1248:	b0002b73          	csrr	s6,mcycle
    dense_3_cfu(p_next->words, dense_w_packed, dense_cfu_out, 1026U);
    124c:	02810593          	addi	a1,sp,40
    1250:	000d0513          	mv	a0,s10
    1254:	870ff0ef          	jal	2c4 <dense_3_cfu.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1258:	b00026f3          	csrr	a3,mcycle
        errors += a[i] != b[i];
    125c:	02410583          	lb	a1,36(sp)
    1260:	02510603          	lb	a2,37(sp)
    1264:	02810703          	lb	a4,40(sp)
    1268:	02910803          	lb	a6,41(sp)
    126c:	02610783          	lb	a5,38(sp)
    1270:	02a10503          	lb	a0,42(sp)
    1274:	02010483          	lb	s1,32(sp)
    1278:	02110903          	lb	s2,33(sp)
    127c:	40b70733          	sub	a4,a4,a1
    1280:	40c80833          	sub	a6,a6,a2
    1284:	02210a83          	lb	s5,34(sp)
    1288:	01003833          	snez	a6,a6
    128c:	40f50533          	sub	a0,a0,a5
    1290:	00e03733          	snez	a4,a4
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    1294:	01070733          	add	a4,a4,a6
        errors += a[i] != b[i];
    1298:	00a03533          	snez	a0,a0
    129c:	409585b3          	sub	a1,a1,s1
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    12a0:	00a70733          	add	a4,a4,a0
        errors += a[i] != b[i];
    12a4:	00b035b3          	snez	a1,a1
    12a8:	41260633          	sub	a2,a2,s2
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    12ac:	00b70733          	add	a4,a4,a1
        errors += a[i] != b[i];
    12b0:	00c03633          	snez	a2,a2
    12b4:	40fa87b3          	sub	a5,s5,a5
    const uint32_t dense_parity_errors = bytes_diff(dense_cfu_out, dense_ref, 3U) +
    12b8:	00c70733          	add	a4,a4,a2
    LOG("AFIB_DENSE_COMPARE,%u,%u,%u,%u\n",
    12bc:	000025b7          	lui	a1,0x2
        errors += a[i] != b[i];
    12c0:	00f03633          	snez	a2,a5
    LOG("AFIB_DENSE_COMPARE,%u,%u,%u,%u\n",
    12c4:	00c70733          	add	a4,a4,a2
    12c8:	00800793          	li	a5,8
    12cc:	416686b3          	sub	a3,a3,s6
    12d0:	00040613          	mv	a2,s0
    12d4:	31458593          	addi	a1,a1,788 # 2314 <__fini_array_end+0x38>
    12d8:	fff50537          	lui	a0,0xfff50
    12dc:	739000ef          	jal	2214 <neorv32_uart_printf>
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    12e0:	000025b7          	lui	a1,0x2
    12e4:	000a0813          	mv	a6,s4
    12e8:	000a8793          	mv	a5,s5
    12ec:	00090713          	mv	a4,s2
    12f0:	00048693          	mv	a3,s1
    12f4:	00098613          	mv	a2,s3
    12f8:	33458593          	addi	a1,a1,820 # 2334 <__fini_array_end+0x58>
    12fc:	fff50537          	lui	a0,0xfff50
    1300:	715000ef          	jal	2214 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    1304:	000025b7          	lui	a1,0x2
    1308:	35458593          	addi	a1,a1,852 # 2354 <__fini_array_end+0x78>
    130c:	fff50537          	lui	a0,0xfff50
    1310:	705000ef          	jal	2214 <neorv32_uart_printf>
    1314:	00812e03          	lw	t3,8(sp)
    return 0;
    1318:	d1dff06f          	j	1034 <main+0xa6c>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
    131c:	000025b7          	lui	a1,0x2
    1320:	2fc58593          	addi	a1,a1,764 # 22fc <__fini_array_end+0x20>
    1324:	fff50537          	lui	a0,0xfff50
    1328:	6ed000ef          	jal	2214 <neorv32_uart_printf>
    132c:	d05ff06f          	j	1030 <main+0xa68>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1330:	07f00613          	li	a2,127
    1334:	eedff06f          	j	1220 <main+0xc58>

00001338 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1338:	000027b7          	lui	a5,0x2
    133c:	36478793          	addi	a5,a5,868 # 2364 <__fini_array_end+0x88>
    1340:	0047a683          	lw	a3,4(a5)
    1344:	0087a703          	lw	a4,8(a5)
    1348:	0007a803          	lw	a6,0(a5)
    134c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1350:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1354:	00d12823          	sw	a3,16(sp)
    1358:	00e12a23          	sw	a4,20(sp)
    135c:	00f12c23          	sw	a5,24(sp)
    1360:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1364:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1368:	ffe60693          	addi	a3,a2,-2
    136c:	00e00793          	li	a5,14
    tmp[i] = 0;
    1370:	02012023          	sw	zero,32(sp)
    1374:	02012223          	sw	zero,36(sp)
    1378:	02012423          	sw	zero,40(sp)
    137c:	02012623          	sw	zero,44(sp)
    1380:	02012823          	sw	zero,48(sp)
    1384:	02012a23          	sw	zero,52(sp)
    1388:	02012c23          	sw	zero,56(sp)
    138c:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1390:	03f10713          	addi	a4,sp,63
    1394:	04d7e463          	bltu	a5,a3,13dc <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1398:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    139c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    13a0:	00058693          	mv	a3,a1
    13a4:	04078793          	addi	a5,a5,64
    13a8:	002787b3          	add	a5,a5,sp
    13ac:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    13b0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    13b4:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    13b8:	fec6f0e3          	bgeu	a3,a2,1398 <neorv32_aux_itoa+0x60>
    13bc:	01c10793          	addi	a5,sp,28
    13c0:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    13c4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    13c8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    13cc:	00070663          	beqz	a4,13d8 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    13d0:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    13d4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    13d8:	fef696e3          	bne	a3,a5,13c4 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    13dc:	00050023          	sb	zero,0(a0)
}
    13e0:	04010113          	addi	sp,sp,64
    13e4:	00008067          	ret

000013e8 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    13e8:	34011073          	csrw	mscratch,sp
    13ec:	f8010113          	addi	sp,sp,-128
    13f0:	00112223          	sw	ra,4(sp)
    13f4:	340110f3          	csrrw	ra,mscratch,sp
    13f8:	00112423          	sw	ra,8(sp)
    13fc:	00312623          	sw	gp,12(sp)
    1400:	00412823          	sw	tp,16(sp)
    1404:	00512a23          	sw	t0,20(sp)
    1408:	00612c23          	sw	t1,24(sp)
    140c:	00712e23          	sw	t2,28(sp)
    1410:	02812023          	sw	s0,32(sp)
    1414:	02912223          	sw	s1,36(sp)
    1418:	02a12423          	sw	a0,40(sp)
    141c:	02b12623          	sw	a1,44(sp)
    1420:	02c12823          	sw	a2,48(sp)
    1424:	02d12a23          	sw	a3,52(sp)
    1428:	02e12c23          	sw	a4,56(sp)
    142c:	02f12e23          	sw	a5,60(sp)
    1430:	05012023          	sw	a6,64(sp)
    1434:	05112223          	sw	a7,68(sp)
    1438:	05212423          	sw	s2,72(sp)
    143c:	05312623          	sw	s3,76(sp)
    1440:	05412823          	sw	s4,80(sp)
    1444:	05512a23          	sw	s5,84(sp)
    1448:	05612c23          	sw	s6,88(sp)
    144c:	05712e23          	sw	s7,92(sp)
    1450:	07812023          	sw	s8,96(sp)
    1454:	07912223          	sw	s9,100(sp)
    1458:	07a12423          	sw	s10,104(sp)
    145c:	07b12623          	sw	s11,108(sp)
    1460:	07c12823          	sw	t3,112(sp)
    1464:	07d12a23          	sw	t4,116(sp)
    1468:	07e12c23          	sw	t5,120(sp)
    146c:	07f12e23          	sw	t6,124(sp)
    1470:	34202573          	csrr	a0,mcause
    1474:	01855593          	srli	a1,a0,0x18
    1478:	01f57613          	andi	a2,a0,31
    147c:	00261613          	slli	a2,a2,0x2
    1480:	00b60633          	add	a2,a2,a1
    1484:	80004517          	auipc	a0,0x80004
    1488:	c9450513          	addi	a0,a0,-876 # 80005118 <__neorv32_rte_vector_lut>
    148c:	00a60633          	add	a2,a2,a0
    1490:	00062603          	lw	a2,0(a2)
    1494:	000600e7          	jalr	a2
    1498:	34202573          	csrr	a0,mcause
    149c:	00054c63          	bltz	a0,14b4 <__neorv32_rte_core+0xcc>
    14a0:	00100593          	li	a1,1
    14a4:	00b50863          	beq	a0,a1,14b4 <__neorv32_rte_core+0xcc>
    14a8:	341025f3          	csrr	a1,mepc
    14ac:	00458513          	addi	a0,a1,4
    14b0:	34151073          	csrw	mepc,a0
    14b4:	00412083          	lw	ra,4(sp)
    14b8:	00c12183          	lw	gp,12(sp)
    14bc:	01012203          	lw	tp,16(sp)
    14c0:	01412283          	lw	t0,20(sp)
    14c4:	01812303          	lw	t1,24(sp)
    14c8:	01c12383          	lw	t2,28(sp)
    14cc:	02012403          	lw	s0,32(sp)
    14d0:	02412483          	lw	s1,36(sp)
    14d4:	02812503          	lw	a0,40(sp)
    14d8:	02c12583          	lw	a1,44(sp)
    14dc:	03012603          	lw	a2,48(sp)
    14e0:	03412683          	lw	a3,52(sp)
    14e4:	03812703          	lw	a4,56(sp)
    14e8:	03c12783          	lw	a5,60(sp)
    14ec:	04012803          	lw	a6,64(sp)
    14f0:	04412883          	lw	a7,68(sp)
    14f4:	04812903          	lw	s2,72(sp)
    14f8:	04c12983          	lw	s3,76(sp)
    14fc:	05012a03          	lw	s4,80(sp)
    1500:	05412a83          	lw	s5,84(sp)
    1504:	05812b03          	lw	s6,88(sp)
    1508:	05c12b83          	lw	s7,92(sp)
    150c:	06012c03          	lw	s8,96(sp)
    1510:	06412c83          	lw	s9,100(sp)
    1514:	06812d03          	lw	s10,104(sp)
    1518:	06c12d83          	lw	s11,108(sp)
    151c:	07012e03          	lw	t3,112(sp)
    1520:	07412e83          	lw	t4,116(sp)
    1524:	07812f03          	lw	t5,120(sp)
    1528:	07c12f83          	lw	t6,124(sp)
    152c:	00812103          	lw	sp,8(sp)
    1530:	30200073          	mret

00001534 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1534:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1538:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    153c:	02112e23          	sw	ra,60(sp)
    1540:	02912a23          	sw	s1,52(sp)
    1544:	03212823          	sw	s2,48(sp)
    1548:	03312623          	sw	s3,44(sp)
    154c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1550:	00d000ef          	jal	1d5c <neorv32_uart_available>
    1554:	0c051463          	bnez	a0,161c <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1558:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    155c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1560:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1564:	08078e63          	beqz	a5,1600 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1568:	7f4000ef          	jal	1d5c <neorv32_uart_available>
    156c:	0c051263          	bnez	a0,1630 <__neorv32_rte_panic+0xfc>
    1570:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1574:	00b7d713          	srli	a4,a5,0xb
    1578:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    157c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1580:	04070263          	beqz	a4,15c4 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1584:	7d8000ef          	jal	1d5c <neorv32_uart_available>
    1588:	0a051e63          	bnez	a0,1644 <__neorv32_rte_panic+0x110>
    158c:	34202973          	csrr	s2,mcause
  switch (cause) {
    1590:	00b00793          	li	a5,11
    1594:	0527fa63          	bgeu	a5,s2,15e8 <__neorv32_rte_panic+0xb4>
    1598:	800007b7          	lui	a5,0x80000
    159c:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    15a0:	00f907b3          	add	a5,s2,a5
    15a4:	01c00713          	li	a4,28
    15a8:	0af76863          	bltu	a4,a5,1658 <__neorv32_rte_panic+0x124>
    15ac:	00002737          	lui	a4,0x2
    15b0:	00279793          	slli	a5,a5,0x2
    15b4:	69c70713          	addi	a4,a4,1692 # 269c <__fini_array_end+0x3c0>
    15b8:	00e787b3          	add	a5,a5,a4
    15bc:	0007a783          	lw	a5,0(a5)
    15c0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c4:	798000ef          	jal	1d5c <neorv32_uart_available>
    15c8:	fc0502e3          	beqz	a0,158c <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    15cc:	000025b7          	lui	a1,0x2
    15d0:	3a858593          	addi	a1,a1,936 # 23a8 <__fini_array_end+0xcc>
    15d4:	fff50537          	lui	a0,0xfff50
    15d8:	06d000ef          	jal	1e44 <neorv32_uart_puts>
    15dc:	34202973          	csrr	s2,mcause
  switch (cause) {
    15e0:	00b00793          	li	a5,11
    15e4:	fb27eae3          	bltu	a5,s2,1598 <__neorv32_rte_panic+0x64>
    15e8:	00002737          	lui	a4,0x2
    15ec:	00291793          	slli	a5,s2,0x2
    15f0:	71070713          	addi	a4,a4,1808 # 2710 <__fini_array_end+0x434>
    15f4:	00e787b3          	add	a5,a5,a4
    15f8:	0007a783          	lw	a5,0(a5)
    15fc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1600:	75c000ef          	jal	1d5c <neorv32_uart_available>
    1604:	f60506e3          	beqz	a0,1570 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1608:	000025b7          	lui	a1,0x2
    160c:	39c58593          	addi	a1,a1,924 # 239c <__fini_array_end+0xc0>
    1610:	fff50537          	lui	a0,0xfff50
    1614:	031000ef          	jal	1e44 <neorv32_uart_puts>
}
    1618:	f59ff06f          	j	1570 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    161c:	000025b7          	lui	a1,0x2
    1620:	37858593          	addi	a1,a1,888 # 2378 <__fini_array_end+0x9c>
    1624:	fff50537          	lui	a0,0xfff50
    1628:	01d000ef          	jal	1e44 <neorv32_uart_puts>
}
    162c:	f2dff06f          	j	1558 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1630:	000025b7          	lui	a1,0x2
    1634:	39458593          	addi	a1,a1,916 # 2394 <__fini_array_end+0xb8>
    1638:	fff50537          	lui	a0,0xfff50
    163c:	009000ef          	jal	1e44 <neorv32_uart_puts>
}
    1640:	f31ff06f          	j	1570 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1644:	000025b7          	lui	a1,0x2
    1648:	3a458593          	addi	a1,a1,932 # 23a4 <__fini_array_end+0xc8>
    164c:	fff50537          	lui	a0,0xfff50
    1650:	7f4000ef          	jal	1e44 <neorv32_uart_puts>
}
    1654:	f39ff06f          	j	158c <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1658:	fff50537          	lui	a0,0xfff50
    165c:	700000ef          	jal	1d5c <neorv32_uart_available>
    1660:	64051863          	bnez	a0,1cb0 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1664:	000024b7          	lui	s1,0x2
    1668:	68848493          	addi	s1,s1,1672 # 2688 <__fini_array_end+0x3ac>
    166c:	0004a583          	lw	a1,0(s1)
    1670:	0044a603          	lw	a2,4(s1)
    1674:	0084a683          	lw	a3,8(s1)
    1678:	00c4a703          	lw	a4,12(s1)
    167c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1680:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1684:	00b12623          	sw	a1,12(sp)
    1688:	00c12823          	sw	a2,16(sp)
    168c:	00d12a23          	sw	a3,20(sp)
    1690:	00e12c23          	sw	a4,24(sp)
    1694:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1698:	6c4000ef          	jal	1d5c <neorv32_uart_available>
    169c:	50051c63          	bnez	a0,1bb4 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16a0:	00100993          	li	s3,1
    16a4:	0480006f          	j	16ec <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a8:	fff50537          	lui	a0,0xfff50
    16ac:	000024b7          	lui	s1,0x2
    16b0:	6ac000ef          	jal	1d5c <neorv32_uart_available>
    16b4:	68848493          	addi	s1,s1,1672 # 2688 <__fini_array_end+0x3ac>
    16b8:	fe0504e3          	beqz	a0,16a0 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    16bc:	000025b7          	lui	a1,0x2
    16c0:	3dc58593          	addi	a1,a1,988 # 23dc <__fini_array_end+0x100>
    16c4:	fff50537          	lui	a0,0xfff50
    16c8:	77c000ef          	jal	1e44 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16cc:	00100993          	li	s3,1
    16d0:	01c0006f          	j	16ec <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16d4:	fff50537          	lui	a0,0xfff50
    16d8:	684000ef          	jal	1d5c <neorv32_uart_available>
    16dc:	5e051463          	bnez	a0,1cc4 <__neorv32_rte_panic_halt+0x4a8>
    16e0:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    16e4:	00000993          	li	s3,0
    16e8:	68848493          	addi	s1,s1,1672 # 2688 <__fini_array_end+0x3ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16ec:	fff50537          	lui	a0,0xfff50
    16f0:	66c000ef          	jal	1d5c <neorv32_uart_available>
    16f4:	58051063          	bnez	a0,1c74 <__neorv32_rte_panic_halt+0x458>
    16f8:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    16fc:	0004a583          	lw	a1,0(s1)
    1700:	0044a603          	lw	a2,4(s1)
    1704:	0084a683          	lw	a3,8(s1)
    1708:	00c4a703          	lw	a4,12(s1)
    170c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1710:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1714:	00b12623          	sw	a1,12(sp)
    1718:	00c12823          	sw	a2,16(sp)
    171c:	00d12a23          	sw	a3,20(sp)
    1720:	00e12c23          	sw	a4,24(sp)
    1724:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1728:	634000ef          	jal	1d5c <neorv32_uart_available>
    172c:	4e051863          	bnez	a0,1c1c <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1730:	fff50537          	lui	a0,0xfff50
    1734:	628000ef          	jal	1d5c <neorv32_uart_available>
    1738:	4c051863          	bnez	a0,1c08 <__neorv32_rte_panic_halt+0x3ec>
    173c:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1740:	0004a583          	lw	a1,0(s1)
    1744:	0044a603          	lw	a2,4(s1)
    1748:	0084a683          	lw	a3,8(s1)
    174c:	00c4a703          	lw	a4,12(s1)
    1750:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1754:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1758:	00b12623          	sw	a1,12(sp)
    175c:	00c12823          	sw	a2,16(sp)
    1760:	00d12a23          	sw	a3,20(sp)
    1764:	00e12c23          	sw	a4,24(sp)
    1768:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    176c:	5f0000ef          	jal	1d5c <neorv32_uart_available>
    1770:	02051a63          	bnez	a0,17a4 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1774:	08094063          	bltz	s2,17f4 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1778:	08099c63          	bnez	s3,1810 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    177c:	fff50537          	lui	a0,0xfff50
    1780:	5dc000ef          	jal	1d5c <neorv32_uart_available>
    1784:	0a051663          	bnez	a0,1830 <__neorv32_rte_panic_halt+0x14>
}
    1788:	03c12083          	lw	ra,60(sp)
    178c:	03412483          	lw	s1,52(sp)
    1790:	03012903          	lw	s2,48(sp)
    1794:	02c12983          	lw	s3,44(sp)
    1798:	02812a03          	lw	s4,40(sp)
    179c:	04010113          	addi	sp,sp,64
    17a0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    17a4:	03000593          	li	a1,48
    17a8:	fff50537          	lui	a0,0xfff50
    17ac:	02812c23          	sw	s0,56(sp)
    17b0:	680000ef          	jal	1e30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    17b4:	07800593          	li	a1,120
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	674000ef          	jal	1e30 <neorv32_uart_putc>
    17c0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    17c4:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17c8:	008a57b3          	srl	a5,s4,s0
    17cc:	00f7f793          	andi	a5,a5,15
    17d0:	02078793          	addi	a5,a5,32
    17d4:	002787b3          	add	a5,a5,sp
    17d8:	fec7c583          	lbu	a1,-20(a5)
    17dc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    17e0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17e4:	64c000ef          	jal	1e30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    17e8:	fe9410e3          	bne	s0,s1,17c8 <__neorv32_rte_panic+0x294>
    17ec:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    17f0:	f80954e3          	bgez	s2,1778 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f4:	fff50537          	lui	a0,0xfff50
    17f8:	564000ef          	jal	1d5c <neorv32_uart_available>
    17fc:	4a051063          	bnez	a0,1c9c <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1800:	00100793          	li	a5,1
    1804:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1808:	3047b073          	csrc	mie,a5
  if (fatal) {
    180c:	f60988e3          	beqz	s3,177c <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1810:	fff50537          	lui	a0,0xfff50
    1814:	548000ef          	jal	1d5c <neorv32_uart_available>
    1818:	46051863          	bnez	a0,1c88 <__neorv32_rte_panic_halt+0x46c>

0000181c <__neorv32_rte_panic_halt>:
    asm volatile (
    181c:	10500073          	wfi
    1820:	ffdff06f          	j	181c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1824:	fff50537          	lui	a0,0xfff50
    1828:	534000ef          	jal	1d5c <neorv32_uart_available>
    182c:	f4050ee3          	beqz	a0,1788 <__neorv32_rte_panic+0x254>
}
    1830:	03c12083          	lw	ra,60(sp)
    1834:	03412483          	lw	s1,52(sp)
    1838:	03012903          	lw	s2,48(sp)
    183c:	02c12983          	lw	s3,44(sp)
    1840:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1844:	000025b7          	lui	a1,0x2
    1848:	66c58593          	addi	a1,a1,1644 # 266c <__fini_array_end+0x390>
    184c:	fff50537          	lui	a0,0xfff50
}
    1850:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1854:	5f00006f          	j	1e44 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1858:	fff50537          	lui	a0,0xfff50
    185c:	500000ef          	jal	1d5c <neorv32_uart_available>
    1860:	46051c63          	bnez	a0,1cd8 <__neorv32_rte_panic_halt+0x4bc>
    1864:	000024b7          	lui	s1,0x2
    1868:	68848493          	addi	s1,s1,1672 # 2688 <__fini_array_end+0x3ac>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    186c:	00100993          	li	s3,1
    1870:	e7dff06f          	j	16ec <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1874:	fff50537          	lui	a0,0xfff50
    1878:	4e4000ef          	jal	1d5c <neorv32_uart_available>
    187c:	e60502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1880:	000025b7          	lui	a1,0x2
    1884:	44058593          	addi	a1,a1,1088 # 2440 <__fini_array_end+0x164>
    1888:	fff50537          	lui	a0,0xfff50
    188c:	5b8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1890:	e51ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1894:	fff50537          	lui	a0,0xfff50
    1898:	4c4000ef          	jal	1d5c <neorv32_uart_available>
    189c:	e40502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a0:	000025b7          	lui	a1,0x2
    18a4:	45c58593          	addi	a1,a1,1116 # 245c <__fini_array_end+0x180>
    18a8:	fff50537          	lui	a0,0xfff50
    18ac:	598000ef          	jal	1e44 <neorv32_uart_puts>
}
    18b0:	e31ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b4:	fff50537          	lui	a0,0xfff50
    18b8:	4a4000ef          	jal	1d5c <neorv32_uart_available>
    18bc:	e20502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c0:	000025b7          	lui	a1,0x2
    18c4:	47058593          	addi	a1,a1,1136 # 2470 <__fini_array_end+0x194>
    18c8:	fff50537          	lui	a0,0xfff50
    18cc:	578000ef          	jal	1e44 <neorv32_uart_puts>
}
    18d0:	e11ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18d4:	fff50537          	lui	a0,0xfff50
    18d8:	484000ef          	jal	1d5c <neorv32_uart_available>
    18dc:	e00502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18e0:	000025b7          	lui	a1,0x2
    18e4:	49058593          	addi	a1,a1,1168 # 2490 <__fini_array_end+0x1b4>
    18e8:	fff50537          	lui	a0,0xfff50
    18ec:	558000ef          	jal	1e44 <neorv32_uart_puts>
}
    18f0:	df1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f4:	fff50537          	lui	a0,0xfff50
    18f8:	464000ef          	jal	1d5c <neorv32_uart_available>
    18fc:	de0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1900:	000025b7          	lui	a1,0x2
    1904:	41458593          	addi	a1,a1,1044 # 2414 <__fini_array_end+0x138>
    1908:	fff50537          	lui	a0,0xfff50
    190c:	538000ef          	jal	1e44 <neorv32_uart_puts>
}
    1910:	dd1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1914:	fff50537          	lui	a0,0xfff50
    1918:	444000ef          	jal	1d5c <neorv32_uart_available>
    191c:	dc0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1920:	000025b7          	lui	a1,0x2
    1924:	42c58593          	addi	a1,a1,1068 # 242c <__fini_array_end+0x150>
    1928:	fff50537          	lui	a0,0xfff50
    192c:	518000ef          	jal	1e44 <neorv32_uart_puts>
}
    1930:	db1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1934:	fff50537          	lui	a0,0xfff50
    1938:	424000ef          	jal	1d5c <neorv32_uart_available>
    193c:	da0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1940:	000025b7          	lui	a1,0x2
    1944:	3fc58593          	addi	a1,a1,1020 # 23fc <__fini_array_end+0x120>
    1948:	fff50537          	lui	a0,0xfff50
    194c:	4f8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1950:	d91ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1954:	fff50537          	lui	a0,0xfff50
    1958:	404000ef          	jal	1d5c <neorv32_uart_available>
    195c:	d80502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1960:	000025b7          	lui	a1,0x2
    1964:	4dc58593          	addi	a1,a1,1244 # 24dc <__fini_array_end+0x200>
    1968:	fff50537          	lui	a0,0xfff50
    196c:	4d8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1970:	d71ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1974:	fff50537          	lui	a0,0xfff50
    1978:	3e4000ef          	jal	1d5c <neorv32_uart_available>
    197c:	d60502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1980:	000025b7          	lui	a1,0x2
    1984:	4c858593          	addi	a1,a1,1224 # 24c8 <__fini_array_end+0x1ec>
    1988:	fff50537          	lui	a0,0xfff50
    198c:	4b8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1990:	d51ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1994:	fff50537          	lui	a0,0xfff50
    1998:	3c4000ef          	jal	1d5c <neorv32_uart_available>
    199c:	d40502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19a0:	000025b7          	lui	a1,0x2
    19a4:	5f058593          	addi	a1,a1,1520 # 25f0 <__fini_array_end+0x314>
    19a8:	fff50537          	lui	a0,0xfff50
    19ac:	498000ef          	jal	1e44 <neorv32_uart_puts>
}
    19b0:	d31ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b4:	fff50537          	lui	a0,0xfff50
    19b8:	3a4000ef          	jal	1d5c <neorv32_uart_available>
    19bc:	d20502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19c0:	000025b7          	lui	a1,0x2
    19c4:	51858593          	addi	a1,a1,1304 # 2518 <__fini_array_end+0x23c>
    19c8:	fff50537          	lui	a0,0xfff50
    19cc:	478000ef          	jal	1e44 <neorv32_uart_puts>
}
    19d0:	d11ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19d4:	fff50537          	lui	a0,0xfff50
    19d8:	384000ef          	jal	1d5c <neorv32_uart_available>
    19dc:	d00502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e0:	000025b7          	lui	a1,0x2
    19e4:	5e058593          	addi	a1,a1,1504 # 25e0 <__fini_array_end+0x304>
    19e8:	fff50537          	lui	a0,0xfff50
    19ec:	458000ef          	jal	1e44 <neorv32_uart_puts>
}
    19f0:	cf1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f4:	fff50537          	lui	a0,0xfff50
    19f8:	364000ef          	jal	1d5c <neorv32_uart_available>
    19fc:	ce0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a00:	000025b7          	lui	a1,0x2
    1a04:	50858593          	addi	a1,a1,1288 # 2508 <__fini_array_end+0x22c>
    1a08:	fff50537          	lui	a0,0xfff50
    1a0c:	438000ef          	jal	1e44 <neorv32_uart_puts>
}
    1a10:	cd1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a14:	fff50537          	lui	a0,0xfff50
    1a18:	344000ef          	jal	1d5c <neorv32_uart_available>
    1a1c:	cc0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a20:	000025b7          	lui	a1,0x2
    1a24:	4f458593          	addi	a1,a1,1268 # 24f4 <__fini_array_end+0x218>
    1a28:	fff50537          	lui	a0,0xfff50
    1a2c:	418000ef          	jal	1e44 <neorv32_uart_puts>
}
    1a30:	cb1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a34:	fff50537          	lui	a0,0xfff50
    1a38:	324000ef          	jal	1d5c <neorv32_uart_available>
    1a3c:	ca0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a40:	000025b7          	lui	a1,0x2
    1a44:	5cc58593          	addi	a1,a1,1484 # 25cc <__fini_array_end+0x2f0>
    1a48:	fff50537          	lui	a0,0xfff50
    1a4c:	3f8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1a50:	c91ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a54:	fff50537          	lui	a0,0xfff50
    1a58:	304000ef          	jal	1d5c <neorv32_uart_available>
    1a5c:	c80502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a60:	000025b7          	lui	a1,0x2
    1a64:	5bc58593          	addi	a1,a1,1468 # 25bc <__fini_array_end+0x2e0>
    1a68:	fff50537          	lui	a0,0xfff50
    1a6c:	3d8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1a70:	c71ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a74:	fff50537          	lui	a0,0xfff50
    1a78:	2e4000ef          	jal	1d5c <neorv32_uart_available>
    1a7c:	c60502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a80:	000025b7          	lui	a1,0x2
    1a84:	5ac58593          	addi	a1,a1,1452 # 25ac <__fini_array_end+0x2d0>
    1a88:	fff50537          	lui	a0,0xfff50
    1a8c:	3b8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1a90:	c51ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	2c4000ef          	jal	1d5c <neorv32_uart_available>
    1a9c:	c40502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa0:	000025b7          	lui	a1,0x2
    1aa4:	59c58593          	addi	a1,a1,1436 # 259c <__fini_array_end+0x2c0>
    1aa8:	fff50537          	lui	a0,0xfff50
    1aac:	398000ef          	jal	1e44 <neorv32_uart_puts>
}
    1ab0:	c31ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ab4:	fff50537          	lui	a0,0xfff50
    1ab8:	2a4000ef          	jal	1d5c <neorv32_uart_available>
    1abc:	c20502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac0:	000025b7          	lui	a1,0x2
    1ac4:	58c58593          	addi	a1,a1,1420 # 258c <__fini_array_end+0x2b0>
    1ac8:	fff50537          	lui	a0,0xfff50
    1acc:	378000ef          	jal	1e44 <neorv32_uart_puts>
}
    1ad0:	c11ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad4:	fff50537          	lui	a0,0xfff50
    1ad8:	284000ef          	jal	1d5c <neorv32_uart_available>
    1adc:	c00502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ae0:	000025b7          	lui	a1,0x2
    1ae4:	57c58593          	addi	a1,a1,1404 # 257c <__fini_array_end+0x2a0>
    1ae8:	fff50537          	lui	a0,0xfff50
    1aec:	358000ef          	jal	1e44 <neorv32_uart_puts>
}
    1af0:	bf1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1af4:	fff50537          	lui	a0,0xfff50
    1af8:	264000ef          	jal	1d5c <neorv32_uart_available>
    1afc:	be0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b00:	000025b7          	lui	a1,0x2
    1b04:	56c58593          	addi	a1,a1,1388 # 256c <__fini_array_end+0x290>
    1b08:	fff50537          	lui	a0,0xfff50
    1b0c:	338000ef          	jal	1e44 <neorv32_uart_puts>
}
    1b10:	bd1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b14:	fff50537          	lui	a0,0xfff50
    1b18:	244000ef          	jal	1d5c <neorv32_uart_available>
    1b1c:	bc0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b20:	000025b7          	lui	a1,0x2
    1b24:	55c58593          	addi	a1,a1,1372 # 255c <__fini_array_end+0x280>
    1b28:	fff50537          	lui	a0,0xfff50
    1b2c:	318000ef          	jal	1e44 <neorv32_uart_puts>
}
    1b30:	bb1ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b34:	fff50537          	lui	a0,0xfff50
    1b38:	224000ef          	jal	1d5c <neorv32_uart_available>
    1b3c:	ba0502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b40:	000025b7          	lui	a1,0x2
    1b44:	54858593          	addi	a1,a1,1352 # 2548 <__fini_array_end+0x26c>
    1b48:	fff50537          	lui	a0,0xfff50
    1b4c:	2f8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1b50:	b91ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b54:	fff50537          	lui	a0,0xfff50
    1b58:	204000ef          	jal	1d5c <neorv32_uart_available>
    1b5c:	b80502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b60:	000025b7          	lui	a1,0x2
    1b64:	53858593          	addi	a1,a1,1336 # 2538 <__fini_array_end+0x25c>
    1b68:	fff50537          	lui	a0,0xfff50
    1b6c:	2d8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1b70:	b71ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b74:	fff50537          	lui	a0,0xfff50
    1b78:	1e4000ef          	jal	1d5c <neorv32_uart_available>
    1b7c:	b60502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b80:	000025b7          	lui	a1,0x2
    1b84:	52858593          	addi	a1,a1,1320 # 2528 <__fini_array_end+0x24c>
    1b88:	fff50537          	lui	a0,0xfff50
    1b8c:	2b8000ef          	jal	1e44 <neorv32_uart_puts>
}
    1b90:	b51ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b94:	fff50537          	lui	a0,0xfff50
    1b98:	1c4000ef          	jal	1d5c <neorv32_uart_available>
    1b9c:	b40502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ba0:	000025b7          	lui	a1,0x2
    1ba4:	4b058593          	addi	a1,a1,1200 # 24b0 <__fini_array_end+0x1d4>
    1ba8:	fff50537          	lui	a0,0xfff50
    1bac:	298000ef          	jal	1e44 <neorv32_uart_puts>
}
    1bb0:	b31ff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1bb4:	03000593          	li	a1,48
    1bb8:	fff50537          	lui	a0,0xfff50
    1bbc:	02812c23          	sw	s0,56(sp)
    1bc0:	270000ef          	jal	1e30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1bc4:	07800593          	li	a1,120
    1bc8:	fff50537          	lui	a0,0xfff50
    1bcc:	264000ef          	jal	1e30 <neorv32_uart_putc>
    1bd0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1bd4:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1bd8:	008957b3          	srl	a5,s2,s0
    1bdc:	00f7f793          	andi	a5,a5,15
    1be0:	02078793          	addi	a5,a5,32
    1be4:	002787b3          	add	a5,a5,sp
    1be8:	fec7c583          	lbu	a1,-20(a5)
    1bec:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1bf0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1bf4:	23c000ef          	jal	1e30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1bf8:	ff3410e3          	bne	s0,s3,1bd8 <__neorv32_rte_panic_halt+0x3bc>
    1bfc:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1c00:	00100993          	li	s3,1
    1c04:	ae9ff06f          	j	16ec <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c08:	000025b7          	lui	a1,0x2
    1c0c:	61c58593          	addi	a1,a1,1564 # 261c <__fini_array_end+0x340>
    1c10:	fff50537          	lui	a0,0xfff50
    1c14:	230000ef          	jal	1e44 <neorv32_uart_puts>
}
    1c18:	b25ff06f          	j	173c <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c1c:	03000593          	li	a1,48
    1c20:	fff50537          	lui	a0,0xfff50
    1c24:	02812c23          	sw	s0,56(sp)
    1c28:	03512223          	sw	s5,36(sp)
    1c2c:	204000ef          	jal	1e30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1c30:	07800593          	li	a1,120
    1c34:	fff50537          	lui	a0,0xfff50
    1c38:	1f8000ef          	jal	1e30 <neorv32_uart_putc>
    1c3c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1c40:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c44:	008a57b3          	srl	a5,s4,s0
    1c48:	00f7f793          	andi	a5,a5,15
    1c4c:	02078793          	addi	a5,a5,32
    1c50:	002787b3          	add	a5,a5,sp
    1c54:	fec7c583          	lbu	a1,-20(a5)
    1c58:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1c5c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c60:	1d0000ef          	jal	1e30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1c64:	ff5410e3          	bne	s0,s5,1c44 <__neorv32_rte_panic_halt+0x428>
    1c68:	03812403          	lw	s0,56(sp)
    1c6c:	02412a83          	lw	s5,36(sp)
    1c70:	ac1ff06f          	j	1730 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c74:	000025b7          	lui	a1,0x2
    1c78:	61458593          	addi	a1,a1,1556 # 2614 <__fini_array_end+0x338>
    1c7c:	fff50537          	lui	a0,0xfff50
    1c80:	1c4000ef          	jal	1e44 <neorv32_uart_puts>
}
    1c84:	a75ff06f          	j	16f8 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c88:	000025b7          	lui	a1,0x2
    1c8c:	63c58593          	addi	a1,a1,1596 # 263c <__fini_array_end+0x360>
    1c90:	fff50537          	lui	a0,0xfff50
    1c94:	1b0000ef          	jal	1e44 <neorv32_uart_puts>
}
    1c98:	b85ff06f          	j	181c <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c9c:	000025b7          	lui	a1,0x2
    1ca0:	62458593          	addi	a1,a1,1572 # 2624 <__fini_array_end+0x348>
    1ca4:	fff50537          	lui	a0,0xfff50
    1ca8:	19c000ef          	jal	1e44 <neorv32_uart_puts>
}
    1cac:	b55ff06f          	j	1800 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cb0:	000025b7          	lui	a1,0x2
    1cb4:	60058593          	addi	a1,a1,1536 # 2600 <__fini_array_end+0x324>
    1cb8:	fff50537          	lui	a0,0xfff50
    1cbc:	188000ef          	jal	1e44 <neorv32_uart_puts>
}
    1cc0:	9a5ff06f          	j	1664 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cc4:	000025b7          	lui	a1,0x2
    1cc8:	3c858593          	addi	a1,a1,968 # 23c8 <__fini_array_end+0xec>
    1ccc:	fff50537          	lui	a0,0xfff50
    1cd0:	174000ef          	jal	1e44 <neorv32_uart_puts>
}
    1cd4:	a0dff06f          	j	16e0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cd8:	000025b7          	lui	a1,0x2
    1cdc:	3ac58593          	addi	a1,a1,940 # 23ac <__fini_array_end+0xd0>
    1ce0:	fff50537          	lui	a0,0xfff50
    1ce4:	160000ef          	jal	1e44 <neorv32_uart_puts>
    1ce8:	b7dff06f          	j	1864 <__neorv32_rte_panic_halt+0x48>

00001cec <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1cec:	000027b7          	lui	a5,0x2
    1cf0:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x2cc>
    1cf4:	30079073          	csrw	mstatus,a5
    1cf8:	00000793          	li	a5,0
    1cfc:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1d00:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1d04:	04079063          	bnez	a5,1d44 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d08:	000015b7          	lui	a1,0x1
    1d0c:	80005637          	lui	a2,0x80005
    1d10:	53458593          	addi	a1,a1,1332 # 1534 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1d14:	00000713          	li	a4,0
    1d18:	11860613          	addi	a2,a2,280 # 80005118 <__neorv32_rte_vector_lut>
    1d1c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d20:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d24:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d28:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d2c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d30:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d34:	00f607b3          	add	a5,a2,a5
    1d38:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1d3c:	00170713          	addi	a4,a4,1
    1d40:	fea710e3          	bne	a4,a0,1d20 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1d44:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1d48:	000017b7          	lui	a5,0x1
    1d4c:	3e878793          	addi	a5,a5,1000 # 13e8 <__neorv32_rte_core>
    1d50:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1d54:	30579073          	csrw	mtvec,a5
}
    1d58:	00008067          	ret

00001d5c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1d5c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1d60:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1d64:	02e50463          	beq	a0,a4,1d8c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1d68:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1d6c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1d70:	00e78463          	beq	a5,a4,1d78 <neorv32_uart_available+0x1c>
  }
}
    1d74:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1d78:	fffe07b7          	lui	a5,0xfffe0
    1d7c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1d80:	020007b7          	lui	a5,0x2000
    1d84:	00f57533          	and	a0,a0,a5
}
    1d88:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1d8c:	fffe07b7          	lui	a5,0xfffe0
    1d90:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1d94:	000207b7          	lui	a5,0x20
    1d98:	00f57533          	and	a0,a0,a5
    1d9c:	00008067          	ret

00001da0 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1da0:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1da4:	fffe07b7          	lui	a5,0xfffe0
    1da8:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1dac:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1db0:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1db4:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1db8:	00000693          	li	a3,0
    1dbc:	02f77c63          	bgeu	a4,a5,1df4 <neorv32_uart_setup+0x54>
    1dc0:	3ff00593          	li	a1,1023
    1dc4:	0100006f          	j	1dd4 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1dc8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1dcc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1dd0:	00f5fe63          	bgeu	a1,a5,1dec <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1dd4:	ffe68713          	addi	a4,a3,-2
    1dd8:	ffd77713          	andi	a4,a4,-3
    1ddc:	fe0716e3          	bnez	a4,1dc8 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1de0:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1de4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1de8:	fef5e6e3          	bltu	a1,a5,1dd4 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1dec:	00369693          	slli	a3,a3,0x3
    1df0:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1df4:	fff78793          	addi	a5,a5,-1
    1df8:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1dfc:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e00:	00679793          	slli	a5,a5,0x6
    1e04:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd724>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e08:	00e67733          	and	a4,a2,a4
    1e0c:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e10:	00b7f7b3          	and	a5,a5,a1
    1e14:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e18:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1e1c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e20:	00d50463          	beq	a0,a3,1e28 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e24:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1e28:	00e52023          	sw	a4,0(a0)
}
    1e2c:	00008067          	ret

00001e30 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e30:	00052783          	lw	a5,0(a0)
    1e34:	00c79713          	slli	a4,a5,0xc
    1e38:	fe075ce3          	bgez	a4,1e30 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e3c:	00b52223          	sw	a1,4(a0)
}
    1e40:	00008067          	ret

00001e44 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1e44:	0005c683          	lbu	a3,0(a1)
    1e48:	00158613          	addi	a2,a1,1
    1e4c:	02068663          	beqz	a3,1e78 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1e50:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e54:	00d00813          	li	a6,13
    if (c == '\n') {
    1e58:	02b68263          	beq	a3,a1,1e7c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e5c:	00052783          	lw	a5,0(a0)
    1e60:	00c79713          	slli	a4,a5,0xc
    1e64:	fe075ce3          	bgez	a4,1e5c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e68:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1e6c:	00064683          	lbu	a3,0(a2)
    1e70:	00160613          	addi	a2,a2,1
    1e74:	fe0692e3          	bnez	a3,1e58 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1e78:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e7c:	00052783          	lw	a5,0(a0)
    1e80:	00c79713          	slli	a4,a5,0xc
    1e84:	fe075ce3          	bgez	a4,1e7c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e88:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e8c:	fd1ff06f          	j	1e5c <neorv32_uart_puts+0x18>

00001e90 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1e90:	fa010113          	addi	sp,sp,-96
    1e94:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1e98:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1e9c:	00012623          	sw	zero,12(sp)
    1ea0:	00012823          	sw	zero,16(sp)
    1ea4:	00012a23          	sw	zero,20(sp)
    1ea8:	00012c23          	sw	zero,24(sp)
    1eac:	00012e23          	sw	zero,28(sp)
    1eb0:	02012023          	sw	zero,32(sp)
    1eb4:	02012223          	sw	zero,36(sp)
    1eb8:	02012423          	sw	zero,40(sp)
    1ebc:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1ec0:	0c070663          	beqz	a4,1f8c <neorv32_uart_vprintf+0xfc>
    1ec4:	05212823          	sw	s2,80(sp)
    1ec8:	05312623          	sw	s3,76(sp)
    1ecc:	00002937          	lui	s2,0x2
    1ed0:	000029b7          	lui	s3,0x2
    1ed4:	04812c23          	sw	s0,88(sp)
    1ed8:	04912a23          	sw	s1,84(sp)
    1edc:	05412423          	sw	s4,72(sp)
    1ee0:	05512223          	sw	s5,68(sp)
    1ee4:	00060813          	mv	a6,a2
    1ee8:	05612023          	sw	s6,64(sp)
    1eec:	03712e23          	sw	s7,60(sp)
    1ef0:	00050413          	mv	s0,a0
    1ef4:	00158613          	addi	a2,a1,1
    1ef8:	02500493          	li	s1,37
    1efc:	00a00a93          	li	s5,10
    1f00:	79990913          	addi	s2,s2,1945 # 2799 <_ctype_+0x1>
    1f04:	00100a13          	li	s4,1
    1f08:	74098993          	addi	s3,s3,1856 # 2740 <__fini_array_end+0x464>
    if (c == '%') {
    1f0c:	2a971c63          	bne	a4,s1,21c4 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1f10:	0015c783          	lbu	a5,1(a1)
    1f14:	00258b13          	addi	s6,a1,2
    1f18:	01278733          	add	a4,a5,s2
    1f1c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1f20:	00377713          	andi	a4,a4,3
    1f24:	09470c63          	beq	a4,s4,1fbc <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1f28:	02978063          	beq	a5,s1,1f48 <neorv32_uart_vprintf+0xb8>
    1f2c:	f9d78713          	addi	a4,a5,-99
    1f30:	01500693          	li	a3,21
    1f34:	06e6e263          	bltu	a3,a4,1f98 <neorv32_uart_vprintf+0x108>
    1f38:	00271713          	slli	a4,a4,0x2
    1f3c:	01370733          	add	a4,a4,s3
    1f40:	00072703          	lw	a4,0(a4)
    1f44:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f48:	00042783          	lw	a5,0(s0)
    1f4c:	00c79713          	slli	a4,a5,0xc
    1f50:	fe075ce3          	bgez	a4,1f48 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f54:	02500793          	li	a5,37
    1f58:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1f5c:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1f60:	0005c703          	lbu	a4,0(a1)
    1f64:	00158613          	addi	a2,a1,1
    1f68:	fa0712e3          	bnez	a4,1f0c <neorv32_uart_vprintf+0x7c>
    1f6c:	05812403          	lw	s0,88(sp)
    1f70:	05412483          	lw	s1,84(sp)
    1f74:	05012903          	lw	s2,80(sp)
    1f78:	04c12983          	lw	s3,76(sp)
    1f7c:	04812a03          	lw	s4,72(sp)
    1f80:	04412a83          	lw	s5,68(sp)
    1f84:	04012b03          	lw	s6,64(sp)
    1f88:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1f8c:	05c12083          	lw	ra,92(sp)
    1f90:	06010113          	addi	sp,sp,96
    1f94:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f98:	00042703          	lw	a4,0(s0)
    1f9c:	00c71693          	slli	a3,a4,0xc
    1fa0:	fe06dce3          	bgez	a3,1f98 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fa4:	02500713          	li	a4,37
    1fa8:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fac:	00042703          	lw	a4,0(s0)
    1fb0:	00c71693          	slli	a3,a4,0xc
    1fb4:	fe06dce3          	bgez	a3,1fac <neorv32_uart_vprintf+0x11c>
    1fb8:	fa1ff06f          	j	1f58 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1fbc:	02078793          	addi	a5,a5,32
    1fc0:	0ff7f793          	zext.b	a5,a5
    1fc4:	f65ff06f          	j	1f28 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1fc8:	00082583          	lw	a1,0(a6)
    1fcc:	01000613          	li	a2,16
    1fd0:	00c10513          	addi	a0,sp,12
    1fd4:	00480b93          	addi	s7,a6,4
    1fd8:	b60ff0ef          	jal	1338 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1fdc:	00c10513          	addi	a0,sp,12
    1fe0:	270000ef          	jal	2250 <strlen>
          while (i--) { // add leading zeros
    1fe4:	00700693          	li	a3,7
    1fe8:	00800793          	li	a5,8
    1fec:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff0:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1ff4:	fff00613          	li	a2,-1
    1ff8:	00f50e63          	beq	a0,a5,2014 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ffc:	00042783          	lw	a5,0(s0)
    2000:	00c79713          	slli	a4,a5,0xc
    2004:	fe075ce3          	bgez	a4,1ffc <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2008:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    200c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2010:	fec696e3          	bne	a3,a2,1ffc <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    2014:	00c14683          	lbu	a3,12(sp)
    2018:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    201c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2020:	00d00513          	li	a0,13
  while ((c = *s++)) {
    2024:	02068263          	beqz	a3,2048 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2028:	02b68663          	beq	a3,a1,2054 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    202c:	00042783          	lw	a5,0(s0)
    2030:	00c79713          	slli	a4,a5,0xc
    2034:	fe075ce3          	bgez	a4,202c <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    2038:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    203c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2040:	fff64683          	lbu	a3,-1(a2)
    2044:	fe0692e3          	bnez	a3,2028 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2048:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    204c:	000b0593          	mv	a1,s6
    2050:	f11ff06f          	j	1f60 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2054:	00042783          	lw	a5,0(s0)
    2058:	00c79713          	slli	a4,a5,0xc
    205c:	fe075ce3          	bgez	a4,2054 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2060:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2064:	fc9ff06f          	j	202c <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    2068:	00082583          	lw	a1,0(a6)
    206c:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    2070:	1805c463          	bltz	a1,21f8 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2074:	00a00613          	li	a2,10
    2078:	00c10513          	addi	a0,sp,12
    207c:	abcff0ef          	jal	1338 <neorv32_aux_itoa>
  while ((c = *s++)) {
    2080:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    2084:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2088:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    208c:	ec068ae3          	beqz	a3,1f60 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    2090:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2094:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2098:	00d00513          	li	a0,13
    if (c == '\n') {
    209c:	02b68263          	beq	a3,a1,20c0 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20a0:	00042783          	lw	a5,0(s0)
    20a4:	00c79713          	slli	a4,a5,0xc
    20a8:	fe075ce3          	bgez	a4,20a0 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    20ac:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20b0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20b4:	fff64683          	lbu	a3,-1(a2)
    20b8:	f80688e3          	beqz	a3,2048 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    20bc:	feb692e3          	bne	a3,a1,20a0 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c0:	00042783          	lw	a5,0(s0)
    20c4:	00c79713          	slli	a4,a5,0xc
    20c8:	fe075ce3          	bgez	a4,20c0 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20cc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20d0:	fd1ff06f          	j	20a0 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    20d4:	00082683          	lw	a3,0(a6)
    20d8:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20dc:	00042783          	lw	a5,0(s0)
    20e0:	00c79713          	slli	a4,a5,0xc
    20e4:	fe075ce3          	bgez	a4,20dc <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20e8:	0ff6f793          	zext.b	a5,a3
    20ec:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    20f0:	000b0593          	mv	a1,s6
}
    20f4:	e6dff06f          	j	1f60 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    20f8:	00082583          	lw	a1,0(a6)
    20fc:	00a00613          	li	a2,10
    2100:	00c10513          	addi	a0,sp,12
    2104:	00480b93          	addi	s7,a6,4
    2108:	a30ff0ef          	jal	1338 <neorv32_aux_itoa>
  while ((c = *s++)) {
    210c:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2110:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    2114:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2118:	e40684e3          	beqz	a3,1f60 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    211c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2120:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2124:	00d00513          	li	a0,13
    if (c == '\n') {
    2128:	02b68263          	beq	a3,a1,214c <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    212c:	00042783          	lw	a5,0(s0)
    2130:	00c79713          	slli	a4,a5,0xc
    2134:	fe075ce3          	bgez	a4,212c <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    2138:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    213c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2140:	fff64683          	lbu	a3,-1(a2)
    2144:	f00682e3          	beqz	a3,2048 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    2148:	feb692e3          	bne	a3,a1,212c <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    214c:	00042783          	lw	a5,0(s0)
    2150:	00c79713          	slli	a4,a5,0xc
    2154:	fe075ce3          	bgez	a4,214c <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2158:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    215c:	fd1ff06f          	j	212c <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2160:	00082503          	lw	a0,0(a6)
    2164:	00480893          	addi	a7,a6,4
    2168:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    216c:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    2170:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    2174:	00150513          	addi	a0,a0,1
    2178:	de0684e3          	beqz	a3,1f60 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    217c:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2180:	00d00593          	li	a1,13
    if (c == '\n') {
    2184:	02c68663          	beq	a3,a2,21b0 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2188:	00042783          	lw	a5,0(s0)
    218c:	00c79713          	slli	a4,a5,0xc
    2190:	fe075ce3          	bgez	a4,2188 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2194:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2198:	00054683          	lbu	a3,0(a0)
    219c:	00150513          	addi	a0,a0,1
    21a0:	fe0692e3          	bnez	a3,2184 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    21a4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    21a8:	000b0593          	mv	a1,s6
    21ac:	db5ff06f          	j	1f60 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21b0:	00042783          	lw	a5,0(s0)
    21b4:	00c79713          	slli	a4,a5,0xc
    21b8:	fe075ce3          	bgez	a4,21b0 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21bc:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21c0:	fc9ff06f          	j	2188 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    21c4:	01570e63          	beq	a4,s5,21e0 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21c8:	00042783          	lw	a5,0(s0)
    21cc:	00c79693          	slli	a3,a5,0xc
    21d0:	fe06dce3          	bgez	a3,21c8 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21d4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    21d8:	00060593          	mv	a1,a2
}
    21dc:	d85ff06f          	j	1f60 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21e0:	00042783          	lw	a5,0(s0)
    21e4:	00c79693          	slli	a3,a5,0xc
    21e8:	fe06dce3          	bgez	a3,21e0 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21ec:	00d00793          	li	a5,13
    21f0:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21f4:	fd5ff06f          	j	21c8 <neorv32_uart_vprintf+0x338>
            n = -n;
    21f8:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21fc:	00042783          	lw	a5,0(s0)
    2200:	00c79713          	slli	a4,a5,0xc
    2204:	fe075ce3          	bgez	a4,21fc <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2208:	02d00793          	li	a5,45
    220c:	00f42223          	sw	a5,4(s0)
}
    2210:	e65ff06f          	j	2074 <neorv32_uart_vprintf+0x1e4>

00002214 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2214:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2218:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    221c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2220:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2224:	00112e23          	sw	ra,28(sp)
    2228:	02d12623          	sw	a3,44(sp)
    222c:	02e12823          	sw	a4,48(sp)
    2230:	02f12a23          	sw	a5,52(sp)
    2234:	03012c23          	sw	a6,56(sp)
    2238:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    223c:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2240:	c51ff0ef          	jal	1e90 <neorv32_uart_vprintf>
  va_end(args);
}
    2244:	01c12083          	lw	ra,28(sp)
    2248:	04010113          	addi	sp,sp,64
    224c:	00008067          	ret

00002250 <strlen>:
    2250:	00357793          	andi	a5,a0,3
    2254:	00050713          	mv	a4,a0
    2258:	04079c63          	bnez	a5,22b0 <strlen+0x60>
    225c:	7f7f86b7          	lui	a3,0x7f7f8
    2260:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2264:	fff00593          	li	a1,-1
    2268:	00072603          	lw	a2,0(a4)
    226c:	00470713          	addi	a4,a4,4
    2270:	00d677b3          	and	a5,a2,a3
    2274:	00d787b3          	add	a5,a5,a3
    2278:	00c7e7b3          	or	a5,a5,a2
    227c:	00d7e7b3          	or	a5,a5,a3
    2280:	feb784e3          	beq	a5,a1,2268 <strlen+0x18>
    2284:	ffc74683          	lbu	a3,-4(a4)
    2288:	40a707b3          	sub	a5,a4,a0
    228c:	04068463          	beqz	a3,22d4 <strlen+0x84>
    2290:	ffd74683          	lbu	a3,-3(a4)
    2294:	02068c63          	beqz	a3,22cc <strlen+0x7c>
    2298:	ffe74503          	lbu	a0,-2(a4)
    229c:	00a03533          	snez	a0,a0
    22a0:	00f50533          	add	a0,a0,a5
    22a4:	ffe50513          	addi	a0,a0,-2
    22a8:	00008067          	ret
    22ac:	fa0688e3          	beqz	a3,225c <strlen+0xc>
    22b0:	00074783          	lbu	a5,0(a4)
    22b4:	00170713          	addi	a4,a4,1
    22b8:	00377693          	andi	a3,a4,3
    22bc:	fe0798e3          	bnez	a5,22ac <strlen+0x5c>
    22c0:	40a70733          	sub	a4,a4,a0
    22c4:	fff70513          	addi	a0,a4,-1
    22c8:	00008067          	ret
    22cc:	ffd78513          	addi	a0,a5,-3
    22d0:	00008067          	ret
    22d4:	ffc78513          	addi	a0,a5,-4
    22d8:	00008067          	ret
