
C:\Users\Fabia\AppData\Local\Temp\afib-vec-cpu-f3d08930b0\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <neorv32_rte_setup+0x3c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	30038393          	addi	t2,t2,768 # 2334 <__crt0_copy_data_src_begin>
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
     124:	c9440413          	addi	s0,s0,-876 # 1db4 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	c8c48493          	addi	s1,s1,-884 # 1db4 <__fini_array_end>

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
     148:	6a860613          	addi	a2,a2,1704 # 7ec <main>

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
     184:	c3440413          	addi	s0,s0,-972 # 1db4 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	c2c48493          	addi	s1,s1,-980 # 1db4 <__fini_array_end>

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

000001c0 <fill_qparams>:
static void profile_reset(void) {
    prof = (profile_t){0};
}

static inline uint32_t lcg_u32(uint32_t *state) {
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     1c0:	0005a703          	lw	a4,0(a1)
     1c4:	001967b7          	lui	a5,0x196
     1c8:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
     1cc:	02f70733          	mul	a4,a4,a5
     1d0:	3c6ef6b7          	lui	a3,0x3c6ef
     1d4:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        dst[i] = lcg_i8(state);
}

static void fill_qparams(uint32_t ch, uint32_t *state) {
    for (uint32_t c = 0; c < ch; ++c) {
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     1d8:	81818e13          	addi	t3,gp,-2024 # 80000018 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     1dc:	400008b7          	lui	a7,0x40000
     1e0:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     1e4:	80000837          	lui	a6,0x80000
     1e8:	00c80813          	addi	a6,a6,12 # 8000000c <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     1ec:	80000eb7          	lui	t4,0x80000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     1f0:	00d70733          	add	a4,a4,a3
     1f4:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     1f8:	01475713          	srli	a4,a4,0x14
     1fc:	80070713          	addi	a4,a4,-2048
     200:	00ee2023          	sw	a4,0(t3)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     204:	000e8e93          	mv	t4,t4
    for (uint32_t c = 0; c < ch; ++c) {
     208:	00300f13          	li	t5,3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     20c:	00d60633          	add	a2,a2,a3
     210:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     214:	00667633          	and	a2,a2,t1
     218:	01166633          	or	a2,a2,a7
     21c:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     220:	00d70733          	add	a4,a4,a3
     224:	02f70633          	mul	a2,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     228:	01875713          	srli	a4,a4,0x18
     22c:	00777713          	andi	a4,a4,7
     230:	00570713          	addi	a4,a4,5
     234:	00eea023          	sw	a4,0(t4) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     238:	00d60733          	add	a4,a2,a3
     23c:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     240:	01475713          	srli	a4,a4,0x14
     244:	80070713          	addi	a4,a4,-2048
     248:	00ee2223          	sw	a4,4(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     24c:	00d60633          	add	a2,a2,a3
     250:	02f60733          	mul	a4,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     254:	00667633          	and	a2,a2,t1
     258:	01166633          	or	a2,a2,a7
     25c:	00c82223          	sw	a2,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     260:	00d70733          	add	a4,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     264:	01875613          	srli	a2,a4,0x18
     268:	00767613          	andi	a2,a2,7
     26c:	00560613          	addi	a2,a2,5
     270:	00cea223          	sw	a2,4(t4)
    for (uint32_t c = 0; c < ch; ++c) {
     274:	05e51263          	bne	a0,t5,2b8 <fill_qparams+0xf8>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     278:	02f70733          	mul	a4,a4,a5
     27c:	00d70733          	add	a4,a4,a3
     280:	02f70633          	mul	a2,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     284:	01475713          	srli	a4,a4,0x14
     288:	80070713          	addi	a4,a4,-2048
     28c:	00ee2423          	sw	a4,8(t3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     290:	00d60733          	add	a4,a2,a3
     294:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     298:	00677733          	and	a4,a4,t1
     29c:	01176733          	or	a4,a4,a7
     2a0:	00e82423          	sw	a4,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     2a4:	00d78733          	add	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     2a8:	01875793          	srli	a5,a4,0x18
     2ac:	0077f793          	andi	a5,a5,7
     2b0:	00578793          	addi	a5,a5,5
     2b4:	00fea423          	sw	a5,8(t4)
    for (uint32_t c = 0; c < ch; ++c) {
     2b8:	00e5a023          	sw	a4,0(a1)
    }
}
     2bc:	00008067          	ret

000002c0 <copy_words_min>:
}

#if (defined(AFIB_MINIMAL_BENCH) || defined(AFIB_SWEEP_BENCH)) && !defined(AFIB_HOST_CHECK)
static __attribute__((noinline, noclone)) void copy_words_min(
    volatile uint32_t *dst, const uint32_t *src, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i)
     2c0:	02060063          	beqz	a2,2e0 <copy_words_min+0x20>
     2c4:	00261613          	slli	a2,a2,0x2
     2c8:	00c58733          	add	a4,a1,a2
        dst[i] = src[i];
     2cc:	0005a783          	lw	a5,0(a1)
    for (uint32_t i = 0; i < words; ++i)
     2d0:	00458593          	addi	a1,a1,4
     2d4:	00450513          	addi	a0,a0,4
        dst[i] = src[i];
     2d8:	fef52e23          	sw	a5,-4(a0)
    for (uint32_t i = 0; i < words; ++i)
     2dc:	fee598e3          	bne	a1,a4,2cc <copy_words_min+0xc>
}
     2e0:	00008067          	ret

000002e4 <conv1d_hw_min.constprop.0>:

static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     2e4:	fd010113          	addi	sp,sp,-48
     2e8:	03212023          	sw	s2,32(sp)
     2ec:	00068913          	mv	s2,a3
                         uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     2f0:	ffe70693          	addi	a3,a4,-2
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     2f4:	01312e23          	sw	s3,28(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     2f8:	0016b693          	seqz	a3,a3
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     2fc:	00070993          	mv	s3,a4
    const uint32_t cin_l2 = c_in == 1U ? 0U : 1U;
     300:	fff90713          	addi	a4,s2,-1
     304:	00e03733          	snez	a4,a4
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     308:	00669693          	slli	a3,a3,0x6
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     30c:	02812423          	sw	s0,40(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     310:	00e6e6b3          	or	a3,a3,a4
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     314:	00060413          	mv	s0,a2
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     318:	00001737          	lui	a4,0x1
     31c:	00c61613          	slli	a2,a2,0xc
     320:	00c6e6b3          	or	a3,a3,a2
     324:	f0870713          	addi	a4,a4,-248 # f08 <__neorv32_rte_core+0x48>
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     328:	02912223          	sw	s1,36(sp)
     32c:	01412c23          	sw	s4,24(sp)
     330:	01512a23          	sw	s5,20(sp)
     334:	01612823          	sw	s6,16(sp)
     338:	01712623          	sw	s7,12(sp)
     33c:	02112623          	sw	ra,44(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     340:	f0000ab7          	lui	s5,0xf0000
     344:	00e6e6b3          	or	a3,a3,a4
     348:	00daa623          	sw	a3,12(s5) # f000000c <__crt0_stack_top+0x6fff000c>
    for (uint32_t c = 0; c < c_out; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     34c:	81818613          	addi	a2,gp,-2024 # 80000018 <q_bias>
     350:	00062703          	lw	a4,0(a2)
     354:	f0000e37          	lui	t3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     358:	800006b7          	lui	a3,0x80000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     35c:	40ee2023          	sw	a4,1024(t3) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     360:	00c68693          	addi	a3,a3,12 # 8000000c <q_mult>
     364:	0006a703          	lw	a4,0(a3)
     368:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     36c:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     370:	44e32023          	sw	a4,1088(t1) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     374:	80000737          	lui	a4,0x80000
     378:	00070713          	mv	a4,a4
     37c:	00072883          	lw	a7,0(a4) # 80000000 <q_shift>
    }
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     380:	00879793          	slli	a5,a5,0x8
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     384:	fff98a13          	addi	s4,s3,-1
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     388:	411008b3          	neg	a7,a7
     38c:	49182023          	sw	a7,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     390:	00462603          	lw	a2,4(a2)
     394:	f00008b7          	lui	a7,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     398:	f0000837          	lui	a6,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     39c:	40c8a223          	sw	a2,1028(a7) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     3a0:	0046a683          	lw	a3,4(a3)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     3a4:	00010637          	lui	a2,0x10
     3a8:	f0060613          	addi	a2,a2,-256 # ff00 <__crt0_copy_data_src_begin+0xdbcc>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     3ac:	44d82223          	sw	a3,1092(a6) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     3b0:	00472683          	lw	a3,4(a4)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     3b4:	00c7f7b3          	and	a5,a5,a2
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     3b8:	f0000737          	lui	a4,0xf0000
     3bc:	40d006b3          	neg	a3,a3
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     3c0:	007f0637          	lui	a2,0x7f0
     3c4:	00c7e7b3          	or	a5,a5,a2
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     3c8:	48d72223          	sw	a3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    const uint32_t w_words = (KERNEL * c_in * c_out + 3U) >> 2;
     3cc:	00591613          	slli	a2,s2,0x5
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     3d0:	00058b13          	mv	s6,a1
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     3d4:	800005b7          	lui	a1,0x80000
static int conv1d_hw_min(volatile uint32_t *regs, const act_tensor_t *in, act_tensor_t *out,
     3d8:	00050b93          	mv	s7,a0
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     3dc:	008a0a33          	add	s4,s4,s0
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     3e0:	4cfaa023          	sw	a5,1216(s5)
    copy_words_min(regs + REG_WEIGHT, w_buf.words, w_words);
     3e4:	00265613          	srli	a2,a2,0x2
     3e8:	02458593          	addi	a1,a1,36 # 80000024 <w_buf>
     3ec:	f0001537          	lui	a0,0xf0001
     3f0:	ed1ff0ef          	jal	2c0 <copy_words_min>
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     3f4:	033a54b3          	divu	s1,s4,s3
    __asm__ volatile ("fence" ::: "memory");
     3f8:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     3fc:	017aa823          	sw	s7,16(s5)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     400:	00599693          	slli	a3,s3,0x5
     404:	41368833          	sub	a6,a3,s3
     408:	016aaa23          	sw	s6,20(s5)

    uint32_t pushed_steps = 0;
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     40c:	00980813          	addi	a6,a6,9
     410:	00000893          	li	a7,0
     414:	00000513          	li	a0,0
     418:	02000313          	li	t1,32
     41c:	f00005b7          	lui	a1,0xf0000
     420:	093a6663          	bltu	s4,s3,4ac <conv1d_hw_min.constprop.0+0x1c8>
        uint32_t need_end = (out_pos + LANES - 1U) * stride - PAD_LEFT + KERNEL;
        if (need_end > len_in) need_end = len_in;
     424:	00040793          	mv	a5,s0
     428:	00887463          	bgeu	a6,s0,430 <conv1d_hw_min.constprop.0+0x14c>
     42c:	00080793          	mv	a5,a6
        uint32_t input_words = 0;
        if (pushed_steps < need_end) {
     430:	00000613          	li	a2,0
     434:	02f8f463          	bgeu	a7,a5,45c <conv1d_hw_min.constprop.0+0x178>
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     438:	02f907b3          	mul	a5,s2,a5
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     43c:	03190733          	mul	a4,s2,a7
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     440:	00378793          	addi	a5,a5,3
            input_words = need_words - start_word;
            pushed_steps = (need_words << 2) / c_in;
     444:	ffc7f613          	andi	a2,a5,-4
            const uint32_t need_words = (need_end * c_in + 3U) >> 2;
     448:	0027d793          	srli	a5,a5,0x2
            const uint32_t start_word = (pushed_steps * c_in) >> 2;
     44c:	00275713          	srli	a4,a4,0x2
            input_words = need_words - start_word;
     450:	40e787b3          	sub	a5,a5,a4
            pushed_steps = (need_words << 2) / c_in;
     454:	032658b3          	divu	a7,a2,s2
        }
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     458:	01479613          	slli	a2,a5,0x14
        const uint32_t valid = len_out - out_pos < LANES ? len_out - out_pos : LANES;
     45c:	40a487b3          	sub	a5,s1,a0
     460:	00f37463          	bgeu	t1,a5,468 <conv1d_hw_min.constprop.0+0x184>
     464:	02000793          	li	a5,32
        regs[REG_START] = 1U | (1U << 1) | (1U << 2) | (out_pos << 8) | (input_words << 20) | (valid << 26);
     468:	00851713          	slli	a4,a0,0x8
     46c:	00c76733          	or	a4,a4,a2
     470:	01a79793          	slli	a5,a5,0x1a
     474:	00e7e7b3          	or	a5,a5,a4
     478:	0077e793          	ori	a5,a5,7
     47c:	00001737          	lui	a4,0x1
     480:	00f5a023          	sw	a5,0(a1) # f0000000 <__crt0_stack_top+0x6fff0000>
     484:	80070713          	addi	a4,a4,-2048 # 800 <main+0x14>
     488:	0080006f          	j	490 <conv1d_hw_min.constprop.0+0x1ac>
        uint32_t polls = 0, status = 0;
        do {
            status = regs[REG_STATUS];
            ++polls;
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     48c:	04070a63          	beqz	a4,4e0 <conv1d_hw_min.constprop.0+0x1fc>
            status = regs[REG_STATUS];
     490:	0045a783          	lw	a5,4(a1)
        } while ((status & 1U) == 0U && polls < MAX_POLLS);
     494:	fff70713          	addi	a4,a4,-1
     498:	0017f793          	andi	a5,a5,1
     49c:	fe0788e3          	beqz	a5,48c <conv1d_hw_min.constprop.0+0x1a8>
    for (uint32_t out_pos = 0; out_pos < len_out; out_pos += LANES) {
     4a0:	02050513          	addi	a0,a0,32 # f0001020 <__crt0_stack_top+0x6fff1020>
     4a4:	00d80833          	add	a6,a6,a3
     4a8:	f6956ee3          	bltu	a0,s1,424 <conv1d_hw_min.constprop.0+0x140>
        if ((status & 1U) == 0U) return 1;
    }
    __asm__ volatile ("fence" ::: "memory");
     4ac:	0ff0000f          	fence
    return 0;
     4b0:	00000513          	li	a0,0
}
     4b4:	02c12083          	lw	ra,44(sp)
     4b8:	02812403          	lw	s0,40(sp)
     4bc:	02412483          	lw	s1,36(sp)
     4c0:	02012903          	lw	s2,32(sp)
     4c4:	01c12983          	lw	s3,28(sp)
     4c8:	01812a03          	lw	s4,24(sp)
     4cc:	01412a83          	lw	s5,20(sp)
     4d0:	01012b03          	lw	s6,16(sp)
     4d4:	00c12b83          	lw	s7,12(sp)
     4d8:	03010113          	addi	sp,sp,48
     4dc:	00008067          	ret
        if ((status & 1U) == 0U) return 1;
     4e0:	00100513          	li	a0,1
     4e4:	fd1ff06f          	j	4b4 <conv1d_hw_min.constprop.0+0x1d0>

000004e8 <residual_add.constprop.0>:
    for (uint32_t i = 0; i < count; ++i) {
     4e8:	80001837          	lui	a6,0x80001
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     4ec:	00010e37          	lui	t3,0x10
     4f0:	00008fb7          	lui	t6,0x8
     4f4:	c2c80813          	addi	a6,a6,-980 # 80000c2c <buf_skip>
     4f8:	00c50f33          	add	t5,a0,a2
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     4fc:	3b000337          	lui	t1,0x3b000
     500:	450008b7          	lui	a7,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     504:	fffe0e13          	addi	t3,t3,-1 # ffff <__crt0_copy_data_src_begin+0xdccb>
     508:	ffff8f93          	addi	t6,t6,-1 # 7fff <__crt0_copy_data_src_begin+0x5ccb>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     50c:	08000e93          	li	t4,128
     510:	07f00293          	li	t0,127
    for (uint32_t i = 0; i < count; ++i) {
     514:	0c060463          	beqz	a2,5dc <residual_add.constprop.0+0xf4>
static void residual_add(const int8_t *a, const int8_t *b, int8_t *out, uint32_t count) {
     518:	ff010113          	addi	sp,sp,-16
     51c:	00812623          	sw	s0,12(sp)
     520:	00912423          	sw	s1,8(sp)
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     524:	00080603          	lb	a2,0(a6)
     528:	00050683          	lb	a3,0(a0)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     52c:	000083b7          	lui	t2,0x8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     530:	41f65793          	srai	a5,a2,0x1f
     534:	41f6d713          	srai	a4,a3,0x1f
     538:	01065493          	srli	s1,a2,0x10
     53c:	0106d413          	srli	s0,a3,0x10
     540:	01079793          	slli	a5,a5,0x10
     544:	01071713          	slli	a4,a4,0x10
     548:	00f4e7b3          	or	a5,s1,a5
     54c:	01061613          	slli	a2,a2,0x10
     550:	00e46733          	or	a4,s0,a4
     554:	01069693          	slli	a3,a3,0x10
     558:	02d8b6b3          	mulhu	a3,a7,a3
     55c:	02f307b3          	mul	a5,t1,a5
     560:	02c33633          	mulhu	a2,t1,a2
     564:	02e88733          	mul	a4,a7,a4
     568:	00c787b3          	add	a5,a5,a2
     56c:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     570:	00e787b3          	add	a5,a5,a4
     574:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     578:	4107d713          	srai	a4,a5,0x10
     57c:	01c7f6b3          	and	a3,a5,t3
     580:	0007c463          	bltz	a5,588 <residual_add.constprop.0+0xa0>
     584:	000f8393          	mv	t2,t6
     588:	00d3b7b3          	sltu	a5,t2,a3
     58c:	00e787b3          	add	a5,a5,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     590:	03d78463          	beq	a5,t4,5b8 <residual_add.constprop.0+0xd0>
     594:	00f58023          	sb	a5,0(a1)
    for (uint32_t i = 0; i < count; ++i) {
     598:	00150513          	addi	a0,a0,1
     59c:	00180813          	addi	a6,a6,1
     5a0:	00158593          	addi	a1,a1,1
     5a4:	f8af10e3          	bne	t5,a0,524 <residual_add.constprop.0+0x3c>
}
     5a8:	00c12403          	lw	s0,12(sp)
     5ac:	00812483          	lw	s1,8(sp)
     5b0:	01010113          	addi	sp,sp,16
     5b4:	00008067          	ret
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     5b8:	00558023          	sb	t0,0(a1)
    for (uint32_t i = 0; i < count; ++i) {
     5bc:	00150513          	addi	a0,a0,1
     5c0:	00180813          	addi	a6,a6,1
     5c4:	00158593          	addi	a1,a1,1
     5c8:	f4af1ee3          	bne	t5,a0,524 <residual_add.constprop.0+0x3c>
}
     5cc:	00c12403          	lw	s0,12(sp)
     5d0:	00812483          	lw	s1,8(sp)
     5d4:	01010113          	addi	sp,sp,16
     5d8:	00008067          	ret
     5dc:	00008067          	ret

000005e0 <maxpool_2ch.constprop.0>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     5e0:	fff60813          	addi	a6,a2,-1 # 7effff <__neorv32_ram_size+0x7dffff>
     5e4:	00b80833          	add	a6,a6,a1
     5e8:	800017b7          	lui	a5,0x80001
     5ec:	02c85e33          	divu	t3,a6,a2
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     5f0:	00161313          	slli	t1,a2,0x1
     5f4:	c2c78793          	addi	a5,a5,-980 # 80000c2c <buf_skip>
     5f8:	00100713          	li	a4,1
     5fc:	00000693          	li	a3,0
     600:	08c86063          	bltu	a6,a2,680 <maxpool_2ch.constprop.0+0xa0>
            int8_t v = in[i0 * 2U + c];
     604:	00050883          	lb	a7,0(a0)
            if (has_next) {
     608:	02b76463          	bltu	a4,a1,630 <maxpool_2ch.constprop.0+0x50>
            out[pos * 2U + c] = v;
     60c:	01178023          	sb	a7,0(a5)
            int8_t v = in[i0 * 2U + c];
     610:	00150803          	lb	a6,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     614:	00168693          	addi	a3,a3,1
     618:	00c70733          	add	a4,a4,a2
            out[pos * 2U + c] = v;
     61c:	010780a3          	sb	a6,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     620:	00650533          	add	a0,a0,t1
     624:	00278793          	addi	a5,a5,2
     628:	fdc6eee3          	bltu	a3,t3,604 <maxpool_2ch.constprop.0+0x24>
     62c:	00008067          	ret
                if (v1 > v) v = v1;
     630:	00254803          	lbu	a6,2(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     634:	00168693          	addi	a3,a3,1
     638:	00c70733          	add	a4,a4,a2
                if (v1 > v) v = v1;
     63c:	01881e93          	slli	t4,a6,0x18
     640:	418ede93          	srai	t4,t4,0x18
     644:	011ed463          	bge	t4,a7,64c <maxpool_2ch.constprop.0+0x6c>
     648:	00088813          	mv	a6,a7
            out[pos * 2U + c] = v;
     64c:	01078023          	sb	a6,0(a5)
                if (v1 > v) v = v1;
     650:	00354883          	lbu	a7,3(a0)
     654:	00154803          	lbu	a6,1(a0)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     658:	00650533          	add	a0,a0,t1
                if (v1 > v) v = v1;
     65c:	01889e93          	slli	t4,a7,0x18
     660:	01881f13          	slli	t5,a6,0x18
     664:	418ede93          	srai	t4,t4,0x18
     668:	418f5f13          	srai	t5,t5,0x18
     66c:	01df5463          	bge	t5,t4,674 <maxpool_2ch.constprop.0+0x94>
     670:	00088813          	mv	a6,a7
            out[pos * 2U + c] = v;
     674:	010780a3          	sb	a6,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     678:	00278793          	addi	a5,a5,2
     67c:	f9c6e4e3          	bltu	a3,t3,604 <maxpool_2ch.constprop.0+0x24>
}
     680:	00008067          	ret

00000684 <preact_relu.constprop.0>:
    for (uint32_t pos = 0; pos < len; ++pos) {
     684:	16060263          	beqz	a2,7e8 <preact_relu.constprop.0+0x164>
    const uint32_t shift = q_shift[ch];
     688:	80000737          	lui	a4,0x80000
     68c:	00070713          	mv	a4,a4
     690:	00072f83          	lw	t6,0(a4) # 80000000 <q_shift>
     694:	00472f03          	lw	t5,4(a4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     698:	80000837          	lui	a6,0x80000
     69c:	00c80813          	addi	a6,a6,12 # 8000000c <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     6a0:	00100713          	li	a4,1
     6a4:	01f71eb3          	sll	t4,a4,t6
    const int64_t product = (int64_t)corrected * q_mult[ch];
     6a8:	00082883          	lw	a7,0(a6)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     6ac:	01e71733          	sll	a4,a4,t5
    const int64_t product = (int64_t)corrected * q_mult[ch];
     6b0:	00482803          	lw	a6,4(a6)
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     6b4:	fe010113          	addi	sp,sp,-32
    const int32_t corrected = raw + q_bias[ch];
     6b8:	81818313          	addi	t1,gp,-2024 # 80000018 <q_bias>
     6bc:	00161793          	slli	a5,a2,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     6c0:	fffe8e93          	addi	t4,t4,-1
     6c4:	fff70e13          	addi	t3,a4,-1
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     6c8:	00812e23          	sw	s0,28(sp)
     6cc:	00912c23          	sw	s1,24(sp)
     6d0:	01212a23          	sw	s2,20(sp)
    const int32_t corrected = raw + q_bias[ch];
     6d4:	00432483          	lw	s1,4(t1) # 3b000004 <__neorv32_ram_size+0x3aff0004>
     6d8:	00032903          	lw	s2,0(t1)
     6dc:	00050693          	mv	a3,a0
     6e0:	00f50333          	add	t1,a0,a5
static void preact_relu(const int8_t *in, int8_t *out, uint32_t len, uint32_t ch) {
     6e4:	01312823          	sw	s3,16(sp)
     6e8:	01412623          	sw	s4,12(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     6ec:	001ed413          	srli	s0,t4,0x1
     6f0:	001e5393          	srli	t2,t3,0x1
     6f4:	00058613          	mv	a2,a1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     6f8:	40000537          	lui	a0,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     6fc:	07f00293          	li	t0,127
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     700:	00068783          	lb	a5,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     704:	00000a13          	li	s4,0
     708:	00000593          	li	a1,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     70c:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     710:	012787b3          	add	a5,a5,s2
    const int64_t product = (int64_t)corrected * q_mult[ch];
     714:	03178733          	mul	a4,a5,a7
     718:	031799b3          	mulh	s3,a5,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     71c:	00a707b3          	add	a5,a4,a0
     720:	00e7b733          	sltu	a4,a5,a4
     724:	01f7d793          	srli	a5,a5,0x1f
     728:	01370733          	add	a4,a4,s3
     72c:	00171713          	slli	a4,a4,0x1
     730:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     734:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     738:	00fef9b3          	and	s3,t4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     73c:	00870733          	add	a4,a4,s0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     740:	01373733          	sltu	a4,a4,s3
     744:	41f7d7b3          	sra	a5,a5,t6
     748:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     74c:	0007ca63          	bltz	a5,760 <preact_relu.constprop.0+0xdc>
     750:	07f00a13          	li	s4,127
     754:	00f2c663          	blt	t0,a5,760 <preact_relu.constprop.0+0xdc>
     758:	01879a13          	slli	s4,a5,0x18
     75c:	418a5a13          	srai	s4,s4,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     760:	01460023          	sb	s4,0(a2)
     764:	00168783          	lb	a5,1(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
     768:	00268693          	addi	a3,a3,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     76c:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
     770:	009787b3          	add	a5,a5,s1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     774:	03078733          	mul	a4,a5,a6
     778:	030799b3          	mulh	s3,a5,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     77c:	00a707b3          	add	a5,a4,a0
     780:	00e7b733          	sltu	a4,a5,a4
     784:	01f7d793          	srli	a5,a5,0x1f
     788:	01370733          	add	a4,a4,s3
     78c:	00171713          	slli	a4,a4,0x1
     790:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     794:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     798:	00fe79b3          	and	s3,t3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     79c:	00770733          	add	a4,a4,t2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     7a0:	01373733          	sltu	a4,a4,s3
     7a4:	41e7d7b3          	sra	a5,a5,t5
     7a8:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     7ac:	0007ca63          	bltz	a5,7c0 <preact_relu.constprop.0+0x13c>
     7b0:	07f00593          	li	a1,127
     7b4:	00f2c663          	blt	t0,a5,7c0 <preact_relu.constprop.0+0x13c>
     7b8:	01879593          	slli	a1,a5,0x18
     7bc:	4185d593          	srai	a1,a1,0x18
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
     7c0:	00b600a3          	sb	a1,1(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
     7c4:	00260613          	addi	a2,a2,2
     7c8:	f2669ce3          	bne	a3,t1,700 <preact_relu.constprop.0+0x7c>
}
     7cc:	01c12403          	lw	s0,28(sp)
     7d0:	01812483          	lw	s1,24(sp)
     7d4:	01412903          	lw	s2,20(sp)
     7d8:	01012983          	lw	s3,16(sp)
     7dc:	00c12a03          	lw	s4,12(sp)
     7e0:	02010113          	addi	sp,sp,32
     7e4:	00008067          	ret
     7e8:	00008067          	ret

000007ec <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     7ec:	fa010113          	addi	sp,sp,-96
     7f0:	04112e23          	sw	ra,92(sp)
     7f4:	04812c23          	sw	s0,88(sp)
     7f8:	04912a23          	sw	s1,84(sp)
     7fc:	05212823          	sw	s2,80(sp)
     800:	05412423          	sw	s4,72(sp)
     804:	03812c23          	sw	s8,56(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     808:	7bd000ef          	jal	17c4 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     80c:	000055b7          	lui	a1,0x5
     810:	00000613          	li	a2,0
     814:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x27cc>
     818:	fff50537          	lui	a0,0xfff50
     81c:	05c010ef          	jal	1878 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     820:	00100793          	li	a5,1
     824:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     828:	80003437          	lui	s0,0x80003
     82c:	00001637          	lui	a2,0x1
     830:	c3440913          	addi	s2,s0,-972 # 80002c34 <buf0>
     834:	80160613          	addi	a2,a2,-2047 # 801 <main+0x15>
     838:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     83c:	00196537          	lui	a0,0x196
     840:	3c6ef5b7          	lui	a1,0x3c6ef
     844:	c3440713          	addi	a4,s0,-972
     848:	00c90633          	add	a2,s2,a2
     84c:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     850:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     854:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     858:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     85c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     860:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     864:	0187d693          	srli	a3,a5,0x18
     868:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     86c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     870:	fee614e3          	bne	a2,a4,858 <main+0x6c>
     874:	00f12e23          	sw	a5,28(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     878:	b00027f3          	csrr	a5,mcycle
     87c:	80000737          	lui	a4,0x80000
     880:	00f12623          	sw	a5,12(sp)
    for (uint32_t i = 0; i < count; ++i)
     884:	01c12783          	lw	a5,28(sp)
     888:	02470a13          	addi	s4,a4,36 # 80000024 <w_buf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     88c:	001965b7          	lui	a1,0x196
     890:	3c6ef637          	lui	a2,0x3c6ef
     894:	020a0513          	addi	a0,s4,32
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     898:	02470713          	addi	a4,a4,36
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     89c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     8a0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     8a4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     8a8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8ac:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     8b0:	0187d693          	srli	a3,a5,0x18
     8b4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     8b8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     8bc:	fee514e3          	bne	a0,a4,8a4 <main+0xb8>
    int8_t logits[3];

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    fill_i8(w_buf.bytes, KERNEL * 1U * 2U, &rng);
    fill_qparams(2U, &rng);
     8c0:	01c10593          	addi	a1,sp,28
     8c4:	00200513          	li	a0,2
     8c8:	00f12e23          	sw	a5,28(sp)
     8cc:	8f5ff0ef          	jal	1c0 <fill_qparams>
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 1U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     8d0:	800024b7          	lui	s1,0x80002
     8d4:	00001637          	lui	a2,0x1
     8d8:	00000793          	li	a5,0
     8dc:	00100713          	li	a4,1
     8e0:	00100693          	li	a3,1
     8e4:	80160613          	addi	a2,a2,-2047 # 801 <main+0x15>
     8e8:	c3048593          	addi	a1,s1,-976 # 80001c30 <buf1>
     8ec:	c3440513          	addi	a0,s0,-972
     8f0:	9f5ff0ef          	jal	2e4 <conv1d_hw_min.constprop.0>
     8f4:	30051263          	bnez	a0,bf8 <main+0x40c>
#endif
    p_main = &buf1; p_next = &buf0;

    // Red 2: (2049 -> 1025, 2->2)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    maxpool_2ch(p_main->bytes, buf_skip.bytes, 2049U, 2U);
     8f8:	000015b7          	lui	a1,0x1
     8fc:	00200613          	li	a2,2
     900:	80158593          	addi	a1,a1,-2047 # 801 <main+0x15>
     904:	c3048513          	addi	a0,s1,-976
     908:	03912a23          	sw	s9,52(sp)
     90c:	cd5ff0ef          	jal	5e0 <maxpool_2ch.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
     910:	01c12783          	lw	a5,28(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     914:	001965b7          	lui	a1,0x196
     918:	3c6ef637          	lui	a2,0x3c6ef
     91c:	040a0c93          	addi	s9,s4,64
    maxpool_2ch(p_main->bytes, buf_skip.bytes, 2049U, 2U);
     920:	000a0713          	mv	a4,s4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     924:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     928:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     92c:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     930:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     934:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     938:	0187d693          	srli	a3,a5,0x18
     93c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     940:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     944:	feec94e3          	bne	s9,a4,92c <main+0x140>
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     948:	01c10593          	addi	a1,sp,28
     94c:	00200513          	li	a0,2
     950:	00f12e23          	sw	a5,28(sp)
     954:	86dff0ef          	jal	1c0 <fill_qparams>
#ifdef AFIB_C_PURE
    conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     958:	00001637          	lui	a2,0x1
     95c:	00000793          	li	a5,0
     960:	00100713          	li	a4,1
     964:	00200693          	li	a3,2
     968:	80160613          	addi	a2,a2,-2047 # 801 <main+0x15>
     96c:	c3440593          	addi	a1,s0,-972
     970:	c3048513          	addi	a0,s1,-976
     974:	971ff0ef          	jal	2e4 <conv1d_hw_min.constprop.0>
     978:	20051463          	bnez	a0,b80 <main+0x394>
     97c:	01c12783          	lw	a5,28(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     980:	001965b7          	lui	a1,0x196
     984:	3c6ef637          	lui	a2,0x3c6ef
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
     988:	000a0713          	mv	a4,s4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     98c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     990:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     994:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     998:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     99c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     9a0:	0187d693          	srli	a3,a5,0x18
     9a4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     9a8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     9ac:	feec94e3          	bne	s9,a4,994 <main+0x1a8>
#endif
    fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
    fill_qparams(2U, &rng);
     9b0:	01c10593          	addi	a1,sp,28
     9b4:	00200513          	li	a0,2
     9b8:	00f12e23          	sw	a5,28(sp)
     9bc:	805ff0ef          	jal	1c0 <fill_qparams>
#ifdef AFIB_C_PURE
    conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, 2049U, 2U, 2U, 2U, -128);
#else
    if (conv1d_hw_min(regs, p_next, p_main, 2049U, 2U, 2U, 2U, -128)) return 1;
     9c0:	00001637          	lui	a2,0x1
     9c4:	f8000793          	li	a5,-128
     9c8:	00200713          	li	a4,2
     9cc:	00200693          	li	a3,2
     9d0:	80160613          	addi	a2,a2,-2047 # 801 <main+0x15>
     9d4:	c3048593          	addi	a1,s1,-976
     9d8:	c3440513          	addi	a0,s0,-972
     9dc:	909ff0ef          	jal	2e4 <conv1d_hw_min.constprop.0>
     9e0:	1a051063          	bnez	a0,b80 <main+0x394>
#endif
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
    residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, 1025U * 2U);
     9e4:	00001637          	lui	a2,0x1
     9e8:	03a12823          	sw	s10,48(sp)
     9ec:	03b12623          	sw	s11,44(sp)
     9f0:	c3440593          	addi	a1,s0,-972
     9f4:	c3048513          	addi	a0,s1,-976
     9f8:	80260613          	addi	a2,a2,-2046 # 802 <main+0x16>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9fc:	00196db7          	lui	s11,0x196
     a00:	3c6efd37          	lui	s10,0x3c6ef
     a04:	05312623          	sw	s3,76(sp)
     a08:	05512223          	sw	s5,68(sp)
     a0c:	05612023          	sw	s6,64(sp)
     a10:	03712e23          	sw	s7,60(sp)
    residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, 1025U * 2U);
     a14:	00000a93          	li	s5,0
     a18:	ad1ff0ef          	jal	4e8 <residual_add.constprop.0>
     a1c:	40100413          	li	s0,1025
     a20:	c3048493          	addi	s1,s1,-976
    { act_tensor_t *tmp = p_main; p_main = p_next; p_next = tmp; }

    // 8 Blue residual blocks
    uint32_t cur_len = 1025U;
    for (uint32_t b = 0; b < 8U; ++b) {
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     a24:	00200b13          	li	s6,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a28:	60dd8d93          	addi	s11,s11,1549 # 19660d <__neorv32_ram_size+0x18660d>
     a2c:	35fd0d13          	addi	s10,s10,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     a30:	20100993          	li	s3,513
    for (uint32_t b = 0; b < 8U; ++b) {
     a34:	00800b93          	li	s7,8
        const uint32_t next_len = (cur_len + ds - 1U) / ds;
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        maxpool_2ch(p_main->bytes, buf_skip.bytes, cur_len, ds);
     a38:	000b0613          	mv	a2,s6
     a3c:	00040593          	mv	a1,s0
     a40:	00090513          	mv	a0,s2
     a44:	b9dff0ef          	jal	5e0 <maxpool_2ch.constprop.0>
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        fill_qparams(2U, &rng);
     a48:	01c10593          	addi	a1,sp,28
     a4c:	00200513          	li	a0,2
     a50:	f70ff0ef          	jal	1c0 <fill_qparams>
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
     a54:	00040613          	mv	a2,s0
     a58:	00048593          	mv	a1,s1
     a5c:	00090513          	mv	a0,s2
     a60:	00912423          	sw	s1,8(sp)
     a64:	c21ff0ef          	jal	684 <preact_relu.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
     a68:	01c12783          	lw	a5,28(sp)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
     a6c:	000a0713          	mv	a4,s4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a70:	03b787b3          	mul	a5,a5,s11
    for (uint32_t i = 0; i < count; ++i)
     a74:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a78:	01a787b3          	add	a5,a5,s10
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a7c:	0187d693          	srli	a3,a5,0x18
     a80:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     a84:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     a88:	feec94e3          	bne	s9,a4,a70 <main+0x284>
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
#endif
        fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
        fill_qparams(2U, &rng);
     a8c:	01c10593          	addi	a1,sp,28
     a90:	00200513          	li	a0,2
     a94:	00f12e23          	sw	a5,28(sp)
     a98:	f28ff0ef          	jal	1c0 <fill_qparams>
#ifdef AFIB_C_PURE
        conv1d_sw(p_next->bytes, w_buf.bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
     a9c:	00000793          	li	a5,0
     aa0:	00100713          	li	a4,1
     aa4:	00200693          	li	a3,2
     aa8:	00040613          	mv	a2,s0
     aac:	00090593          	mv	a1,s2
     ab0:	00048513          	mv	a0,s1
     ab4:	831ff0ef          	jal	2e4 <conv1d_hw_min.constprop.0>
     ab8:	32051863          	bnez	a0,de8 <main+0x5fc>
     abc:	01c12783          	lw	a5,28(sp)
     ac0:	000a0713          	mv	a4,s4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ac4:	03b787b3          	mul	a5,a5,s11
    for (uint32_t i = 0; i < count; ++i)
     ac8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     acc:	01a787b3          	add	a5,a5,s10
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     ad0:	0187d693          	srli	a3,a5,0x18
     ad4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     ad8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     adc:	feec94e3          	bne	s9,a4,ac4 <main+0x2d8>
#endif
        fill_i8(w_buf.bytes, KERNEL * 2U * 2U, &rng);
        fill_qparams(2U, &rng);
     ae0:	01c10593          	addi	a1,sp,28
     ae4:	00200513          	li	a0,2
     ae8:	00f12e23          	sw	a5,28(sp)
     aec:	ed4ff0ef          	jal	1c0 <fill_qparams>
#ifdef AFIB_C_PURE
        conv1d_sw(p_main->bytes, w_buf.bytes, p_next->bytes, cur_len, 2U, 2U, 1U, -128);
#else
        if (conv1d_hw_min(regs, p_main, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     af0:	f8000793          	li	a5,-128
     af4:	00100713          	li	a4,1
     af8:	00200693          	li	a3,2
     afc:	00040613          	mv	a2,s0
     b00:	00048593          	mv	a1,s1
     b04:	00090513          	mv	a0,s2
     b08:	fdcff0ef          	jal	2e4 <conv1d_hw_min.constprop.0>
     b0c:	00050c13          	mv	s8,a0
     b10:	2c051c63          	bnez	a0,de8 <main+0x5fc>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     b14:	001b1313          	slli	t1,s6,0x1
     b18:	00048793          	mv	a5,s1
     b1c:	00090713          	mv	a4,s2
        if (conv1d_hw_min(regs, p_main, p_next, cur_len, 2U, 2U, 1U, -128)) return 1;
     b20:	00100613          	li	a2,1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     b24:	00000693          	li	a3,0
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
     b28:	00078583          	lb	a1,0(a5)
        if (i0 + 1U < len_in) {
     b2c:	08866063          	bltu	a2,s0,bac <main+0x3c0>
            out[pos * 2U] = in[i0 * 2U];
     b30:	00b70023          	sb	a1,0(a4)
            out[pos * 2U + 1U] = in[i0 * 2U + 1U];
     b34:	00178583          	lb	a1,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     b38:	00168693          	addi	a3,a3,1
     b3c:	01660633          	add	a2,a2,s6
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
     b40:	00b700a3          	sb	a1,1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     b44:	006787b3          	add	a5,a5,t1
     b48:	00270713          	addi	a4,a4,2
     b4c:	fd369ee3          	bne	a3,s3,b28 <main+0x33c>
        pool_2ch_mmio_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
#else
        pool_2ch_dmem_min(regs, p_next, p_main, cur_len, ds, REG_VEC_PAVG);
#endif
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        residual_add(p_main->bytes, buf_skip.bytes, p_next->bytes, next_len * 2U);
     b50:	00048593          	mv	a1,s1
     b54:	40200613          	li	a2,1026
     b58:	00090513          	mv	a0,s2
     b5c:	98dff0ef          	jal	4e8 <residual_add.constprop.0>
    for (uint32_t b = 0; b < 8U; ++b) {
     b60:	001a8a93          	addi	s5,s5,1
     b64:	00048793          	mv	a5,s1
        const uint32_t ds = (b == 0U) ? 2U : 1U;
     b68:	00100b13          	li	s6,1
     b6c:	00090493          	mv	s1,s2
     b70:	20100413          	li	s0,513
    for (uint32_t b = 0; b < 8U; ++b) {
     b74:	097a8c63          	beq	s5,s7,c0c <main+0x420>
     b78:	00078913          	mv	s2,a5
     b7c:	ebdff06f          	j	a38 <main+0x24c>
     b80:	03412c83          	lw	s9,52(sp)
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     b84:	00100c13          	li	s8,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     b88:	05c12083          	lw	ra,92(sp)
     b8c:	05812403          	lw	s0,88(sp)
     b90:	05412483          	lw	s1,84(sp)
     b94:	05012903          	lw	s2,80(sp)
     b98:	04812a03          	lw	s4,72(sp)
     b9c:	000c0513          	mv	a0,s8
     ba0:	03812c03          	lw	s8,56(sp)
     ba4:	06010113          	addi	sp,sp,96
     ba8:	00008067          	ret
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
     bac:	00278503          	lb	a0,2(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     bb0:	00270713          	addi	a4,a4,2
     bb4:	00168693          	addi	a3,a3,1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
     bb8:	00b50533          	add	a0,a0,a1
     bbc:	01f55593          	srli	a1,a0,0x1f
     bc0:	00a585b3          	add	a1,a1,a0
     bc4:	4015d593          	srai	a1,a1,0x1
     bc8:	feb70f23          	sb	a1,-2(a4)
     bcc:	00378583          	lb	a1,3(a5)
     bd0:	00178503          	lb	a0,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     bd4:	01660633          	add	a2,a2,s6
     bd8:	006787b3          	add	a5,a5,t1
                out[pos * 2U + c] = (int8_t)(((int32_t)in[i0 * 2U + c] + (int32_t)in[(i0 + 1U) * 2U + c]) / 2);
     bdc:	00b50533          	add	a0,a0,a1
     be0:	01f55593          	srli	a1,a0,0x1f
     be4:	00a585b3          	add	a1,a1,a0
     be8:	4015d593          	srai	a1,a1,0x1
     bec:	feb70fa3          	sb	a1,-1(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     bf0:	f3369ce3          	bne	a3,s3,b28 <main+0x33c>
     bf4:	f5dff06f          	j	b50 <main+0x364>
    if (conv1d_hw_min(regs, p_main, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     bf8:	000025b7          	lui	a1,0x2
     bfc:	db458593          	addi	a1,a1,-588 # 1db4 <__fini_array_end>
     c00:	fff50537          	lui	a0,0xfff50
     c04:	0e8010ef          	jal	1cec <neorv32_uart_printf>
     c08:	f7dff06f          	j	b84 <main+0x398>
    fill_qparams(2U, &rng);
     c0c:	01c10593          	addi	a1,sp,28
     c10:	00200513          	li	a0,2
     c14:	dacff0ef          	jal	1c0 <fill_qparams>
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
     c18:	00812503          	lw	a0,8(sp)
     c1c:	20100613          	li	a2,513
     c20:	00090593          	mv	a1,s2
     c24:	a61ff0ef          	jal	684 <preact_relu.constprop.0>
    for (uint32_t i = 0; i < count; ++i)
     c28:	00001637          	lui	a2,0x1
     c2c:	01c12783          	lw	a5,28(sp)
     c30:	c0660613          	addi	a2,a2,-1018 # c06 <main+0x41a>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c34:	00196537          	lui	a0,0x196
     c38:	3c6ef5b7          	lui	a1,0x3c6ef
     c3c:	00ca0633          	add	a2,s4,a2
    preact_relu(p_main->bytes, p_next->bytes, 513U, 2U);
     c40:	000a0713          	mv	a4,s4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c44:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     c48:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     c4c:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     c50:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     c54:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     c58:	0187d693          	srli	a3,a5,0x18
     c5c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     c60:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     c64:	fec714e3          	bne	a4,a2,c4c <main+0x460>
    fill_qparams(3U, &rng);
     c68:	00300513          	li	a0,3
     c6c:	01c10593          	addi	a1,sp,28
     c70:	00f12e23          	sw	a5,28(sp)
     c74:	d4cff0ef          	jal	1c0 <fill_qparams>
    for (uint32_t c = 0; c < 3U; ++c) {
     c78:	00001fb7          	lui	t6,0x1
     c7c:	80000e37          	lui	t3,0x80000
     c80:	80000337          	lui	t1,0x80000
     c84:	01810f13          	addi	t5,sp,24
     c88:	81818e93          	addi	t4,gp,-2024 # 80000018 <q_bias>
     c8c:	00ce0e13          	addi	t3,t3,12 # 8000000c <q_mult>
     c90:	00030313          	mv	t1,t1
    fill_qparams(3U, &rng);
     c94:	00000813          	li	a6,0
     c98:	40290513          	addi	a0,s2,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     c9c:	40000437          	lui	s0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     ca0:	00100393          	li	t2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     ca4:	f8000293          	li	t0,-128
     ca8:	07f00493          	li	s1,127
    for (uint32_t c = 0; c < 3U; ++c) {
     cac:	c06f8f93          	addi	t6,t6,-1018 # c06 <main+0x41a>
        for (uint32_t i = 0; i < flat_len; ++i)
     cb0:	00090793          	mv	a5,s2
     cb4:	010a06b3          	add	a3,s4,a6
        int32_t sum = 0;
     cb8:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
     cbc:	00078703          	lb	a4,0(a5)
     cc0:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
     cc4:	00178793          	addi	a5,a5,1
     cc8:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
     ccc:	02b70733          	mul	a4,a4,a1
     cd0:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
     cd4:	fea794e3          	bne	a5,a0,cbc <main+0x4d0>
    const int32_t corrected = raw + q_bias[ch];
     cd8:	000ea703          	lw	a4,0(t4)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     cdc:	000e2783          	lw	a5,0(t3)
    const uint32_t shift = q_shift[ch];
     ce0:	00032583          	lw	a1,0(t1) # 80000000 <q_shift>
    const int32_t corrected = raw + q_bias[ch];
     ce4:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     ce8:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     cec:	00b39ab3          	sll	s5,t2,a1
     cf0:	fffa8a93          	addi	s5,s5,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     cf4:	001ad993          	srli	s3,s5,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     cf8:	f8000693          	li	a3,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
     cfc:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     d00:	008707b3          	add	a5,a4,s0
     d04:	00e7b733          	sltu	a4,a5,a4
     d08:	01f7d793          	srli	a5,a5,0x1f
     d0c:	00c70733          	add	a4,a4,a2
     d10:	00171713          	slli	a4,a4,0x1
     d14:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     d18:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     d1c:	00fafab3          	and	s5,s5,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     d20:	00e98733          	add	a4,s3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     d24:	01573733          	sltu	a4,a4,s5
     d28:	40b7d7b3          	sra	a5,a5,a1
     d2c:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     d30:	0057c863          	blt	a5,t0,d40 <main+0x554>
     d34:	0cf4ca63          	blt	s1,a5,e08 <main+0x61c>
     d38:	01879693          	slli	a3,a5,0x18
     d3c:	4186d693          	srai	a3,a3,0x18
        out[c] = requant_sample(sum, c, -128);
     d40:	00df0023          	sb	a3,0(t5)
    for (uint32_t c = 0; c < 3U; ++c) {
     d44:	40280813          	addi	a6,a6,1026
     d48:	001f0f13          	addi	t5,t5,1
     d4c:	004e8e93          	addi	t4,t4,4
     d50:	004e0e13          	addi	t3,t3,4
     d54:	00430313          	addi	t1,t1,4
     d58:	f5f81ce3          	bne	a6,t6,cb0 <main+0x4c4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d5c:	b0002673          	csrr	a2,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     d60:	01810683          	lb	a3,24(sp)
     d64:	811ca7b7          	lui	a5,0x811ca
     d68:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
     d6c:	0ff6f593          	zext.b	a1,a3
     d70:	01000837          	lui	a6,0x1000
     d74:	19380813          	addi	a6,a6,403 # 1000193 <__neorv32_ram_size+0xff0193>
     d78:	00f5c5b3          	xor	a1,a1,a5
     d7c:	030585b3          	mul	a1,a1,a6
     d80:	01910703          	lb	a4,25(sp)
     d84:	01a10783          	lb	a5,26(sp)
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
     d88:	00c12883          	lw	a7,12(sp)
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     d8c:	0ff77513          	zext.b	a0,a4
     d90:	0ff7fe13          	zext.b	t3,a5
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
     d94:	41160633          	sub	a2,a2,a7
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     d98:	00a5c5b3          	xor	a1,a1,a0
     d9c:	03058333          	mul	t1,a1,a6
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
     da0:	000025b7          	lui	a1,0x2
     da4:	dcc58593          	addi	a1,a1,-564 # 1dcc <__fini_array_end+0x18>
     da8:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     dac:	01c34333          	xor	t1,t1,t3
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
     db0:	03030833          	mul	a6,t1,a6
     db4:	739000ef          	jal	1cec <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
     db8:	000025b7          	lui	a1,0x2
     dbc:	dec58593          	addi	a1,a1,-532 # 1dec <__fini_array_end+0x38>
     dc0:	fff50537          	lui	a0,0xfff50
     dc4:	729000ef          	jal	1cec <neorv32_uart_printf>
     dc8:	04c12983          	lw	s3,76(sp)
     dcc:	04412a83          	lw	s5,68(sp)
     dd0:	04012b03          	lw	s6,64(sp)
     dd4:	03c12b83          	lw	s7,60(sp)
     dd8:	03412c83          	lw	s9,52(sp)
     ddc:	03012d03          	lw	s10,48(sp)
     de0:	02c12d83          	lw	s11,44(sp)
    return 0;
     de4:	da5ff06f          	j	b88 <main+0x39c>
     de8:	04c12983          	lw	s3,76(sp)
     dec:	04412a83          	lw	s5,68(sp)
     df0:	04012b03          	lw	s6,64(sp)
     df4:	03c12b83          	lw	s7,60(sp)
     df8:	03412c83          	lw	s9,52(sp)
     dfc:	03012d03          	lw	s10,48(sp)
     e00:	02c12d83          	lw	s11,44(sp)
     e04:	d81ff06f          	j	b84 <main+0x398>
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     e08:	07f00693          	li	a3,127
     e0c:	f35ff06f          	j	d40 <main+0x554>

00000e10 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e10:	000027b7          	lui	a5,0x2
     e14:	dfc78793          	addi	a5,a5,-516 # 1dfc <__fini_array_end+0x48>
     e18:	0047a683          	lw	a3,4(a5)
     e1c:	0087a703          	lw	a4,8(a5)
     e20:	0007a803          	lw	a6,0(a5)
     e24:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     e28:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e2c:	00d12823          	sw	a3,16(sp)
     e30:	00e12a23          	sw	a4,20(sp)
     e34:	00f12c23          	sw	a5,24(sp)
     e38:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     e3c:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     e40:	ffe60693          	addi	a3,a2,-2
     e44:	00e00793          	li	a5,14
    tmp[i] = 0;
     e48:	02012023          	sw	zero,32(sp)
     e4c:	02012223          	sw	zero,36(sp)
     e50:	02012423          	sw	zero,40(sp)
     e54:	02012623          	sw	zero,44(sp)
     e58:	02012823          	sw	zero,48(sp)
     e5c:	02012a23          	sw	zero,52(sp)
     e60:	02012c23          	sw	zero,56(sp)
     e64:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
     e68:	03f10713          	addi	a4,sp,63
     e6c:	04d7e463          	bltu	a5,a3,eb4 <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     e70:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     e74:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     e78:	00058693          	mv	a3,a1
     e7c:	04078793          	addi	a5,a5,64
     e80:	002787b3          	add	a5,a5,sp
     e84:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
     e88:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     e8c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     e90:	fec6f0e3          	bgeu	a3,a2,e70 <neorv32_aux_itoa+0x60>
     e94:	01c10793          	addi	a5,sp,28
     e98:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     e9c:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     ea0:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     ea4:	00070663          	beqz	a4,eb0 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
     ea8:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
     eac:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     eb0:	fef696e3          	bne	a3,a5,e9c <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
     eb4:	00050023          	sb	zero,0(a0)
}
     eb8:	04010113          	addi	sp,sp,64
     ebc:	00008067          	ret

00000ec0 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     ec0:	34011073          	csrw	mscratch,sp
     ec4:	f8010113          	addi	sp,sp,-128
     ec8:	00112223          	sw	ra,4(sp)
     ecc:	340110f3          	csrrw	ra,mscratch,sp
     ed0:	00112423          	sw	ra,8(sp)
     ed4:	00312623          	sw	gp,12(sp)
     ed8:	00412823          	sw	tp,16(sp)
     edc:	00512a23          	sw	t0,20(sp)
     ee0:	00612c23          	sw	t1,24(sp)
     ee4:	00712e23          	sw	t2,28(sp)
     ee8:	02812023          	sw	s0,32(sp)
     eec:	02912223          	sw	s1,36(sp)
     ef0:	02a12423          	sw	a0,40(sp)
     ef4:	02b12623          	sw	a1,44(sp)
     ef8:	02c12823          	sw	a2,48(sp)
     efc:	02d12a23          	sw	a3,52(sp)
     f00:	02e12c23          	sw	a4,56(sp)
     f04:	02f12e23          	sw	a5,60(sp)
     f08:	05012023          	sw	a6,64(sp)
     f0c:	05112223          	sw	a7,68(sp)
     f10:	05212423          	sw	s2,72(sp)
     f14:	05312623          	sw	s3,76(sp)
     f18:	05412823          	sw	s4,80(sp)
     f1c:	05512a23          	sw	s5,84(sp)
     f20:	05612c23          	sw	s6,88(sp)
     f24:	05712e23          	sw	s7,92(sp)
     f28:	07812023          	sw	s8,96(sp)
     f2c:	07912223          	sw	s9,100(sp)
     f30:	07a12423          	sw	s10,104(sp)
     f34:	07b12623          	sw	s11,108(sp)
     f38:	07c12823          	sw	t3,112(sp)
     f3c:	07d12a23          	sw	t4,116(sp)
     f40:	07e12c23          	sw	t5,120(sp)
     f44:	07f12e23          	sw	t6,124(sp)
     f48:	34202573          	csrr	a0,mcause
     f4c:	01855593          	srli	a1,a0,0x18
     f50:	01f57613          	andi	a2,a0,31
     f54:	00261613          	slli	a2,a2,0x2
     f58:	00b60633          	add	a2,a2,a1
     f5c:	80003517          	auipc	a0,0x80003
     f60:	cdc50513          	addi	a0,a0,-804 # 80003c38 <__neorv32_rte_vector_lut>
     f64:	00a60633          	add	a2,a2,a0
     f68:	00062603          	lw	a2,0(a2)
     f6c:	000600e7          	jalr	a2
     f70:	34202573          	csrr	a0,mcause
     f74:	00054c63          	bltz	a0,f8c <__neorv32_rte_core+0xcc>
     f78:	00100593          	li	a1,1
     f7c:	00b50863          	beq	a0,a1,f8c <__neorv32_rte_core+0xcc>
     f80:	341025f3          	csrr	a1,mepc
     f84:	00458513          	addi	a0,a1,4
     f88:	34151073          	csrw	mepc,a0
     f8c:	00412083          	lw	ra,4(sp)
     f90:	00c12183          	lw	gp,12(sp)
     f94:	01012203          	lw	tp,16(sp)
     f98:	01412283          	lw	t0,20(sp)
     f9c:	01812303          	lw	t1,24(sp)
     fa0:	01c12383          	lw	t2,28(sp)
     fa4:	02012403          	lw	s0,32(sp)
     fa8:	02412483          	lw	s1,36(sp)
     fac:	02812503          	lw	a0,40(sp)
     fb0:	02c12583          	lw	a1,44(sp)
     fb4:	03012603          	lw	a2,48(sp)
     fb8:	03412683          	lw	a3,52(sp)
     fbc:	03812703          	lw	a4,56(sp)
     fc0:	03c12783          	lw	a5,60(sp)
     fc4:	04012803          	lw	a6,64(sp)
     fc8:	04412883          	lw	a7,68(sp)
     fcc:	04812903          	lw	s2,72(sp)
     fd0:	04c12983          	lw	s3,76(sp)
     fd4:	05012a03          	lw	s4,80(sp)
     fd8:	05412a83          	lw	s5,84(sp)
     fdc:	05812b03          	lw	s6,88(sp)
     fe0:	05c12b83          	lw	s7,92(sp)
     fe4:	06012c03          	lw	s8,96(sp)
     fe8:	06412c83          	lw	s9,100(sp)
     fec:	06812d03          	lw	s10,104(sp)
     ff0:	06c12d83          	lw	s11,108(sp)
     ff4:	07012e03          	lw	t3,112(sp)
     ff8:	07412e83          	lw	t4,116(sp)
     ffc:	07812f03          	lw	t5,120(sp)
    1000:	07c12f83          	lw	t6,124(sp)
    1004:	00812103          	lw	sp,8(sp)
    1008:	30200073          	mret

0000100c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    100c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1010:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1014:	02112e23          	sw	ra,60(sp)
    1018:	02912a23          	sw	s1,52(sp)
    101c:	03212823          	sw	s2,48(sp)
    1020:	03312623          	sw	s3,44(sp)
    1024:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1028:	00d000ef          	jal	1834 <neorv32_uart_available>
    102c:	0c051463          	bnez	a0,10f4 <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1030:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1034:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1038:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    103c:	08078e63          	beqz	a5,10d8 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1040:	7f4000ef          	jal	1834 <neorv32_uart_available>
    1044:	0c051263          	bnez	a0,1108 <__neorv32_rte_panic+0xfc>
    1048:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    104c:	00b7d713          	srli	a4,a5,0xb
    1050:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1054:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1058:	04070263          	beqz	a4,109c <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    105c:	7d8000ef          	jal	1834 <neorv32_uart_available>
    1060:	0a051e63          	bnez	a0,111c <__neorv32_rte_panic+0x110>
    1064:	34202973          	csrr	s2,mcause
  switch (cause) {
    1068:	00b00793          	li	a5,11
    106c:	0527fa63          	bgeu	a5,s2,10c0 <__neorv32_rte_panic+0xb4>
    1070:	800007b7          	lui	a5,0x80000
    1074:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1078:	00f907b3          	add	a5,s2,a5
    107c:	01c00713          	li	a4,28
    1080:	0af76863          	bltu	a4,a5,1130 <__neorv32_rte_panic+0x124>
    1084:	00002737          	lui	a4,0x2
    1088:	00279793          	slli	a5,a5,0x2
    108c:	13470713          	addi	a4,a4,308 # 2134 <__fini_array_end+0x380>
    1090:	00e787b3          	add	a5,a5,a4
    1094:	0007a783          	lw	a5,0(a5)
    1098:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    109c:	798000ef          	jal	1834 <neorv32_uart_available>
    10a0:	fc0502e3          	beqz	a0,1064 <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    10a4:	000025b7          	lui	a1,0x2
    10a8:	e4058593          	addi	a1,a1,-448 # 1e40 <__fini_array_end+0x8c>
    10ac:	fff50537          	lui	a0,0xfff50
    10b0:	06d000ef          	jal	191c <neorv32_uart_puts>
    10b4:	34202973          	csrr	s2,mcause
  switch (cause) {
    10b8:	00b00793          	li	a5,11
    10bc:	fb27eae3          	bltu	a5,s2,1070 <__neorv32_rte_panic+0x64>
    10c0:	00002737          	lui	a4,0x2
    10c4:	00291793          	slli	a5,s2,0x2
    10c8:	1a870713          	addi	a4,a4,424 # 21a8 <__fini_array_end+0x3f4>
    10cc:	00e787b3          	add	a5,a5,a4
    10d0:	0007a783          	lw	a5,0(a5)
    10d4:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10d8:	75c000ef          	jal	1834 <neorv32_uart_available>
    10dc:	f60506e3          	beqz	a0,1048 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    10e0:	000025b7          	lui	a1,0x2
    10e4:	e3458593          	addi	a1,a1,-460 # 1e34 <__fini_array_end+0x80>
    10e8:	fff50537          	lui	a0,0xfff50
    10ec:	031000ef          	jal	191c <neorv32_uart_puts>
}
    10f0:	f59ff06f          	j	1048 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    10f4:	000025b7          	lui	a1,0x2
    10f8:	e1058593          	addi	a1,a1,-496 # 1e10 <__fini_array_end+0x5c>
    10fc:	fff50537          	lui	a0,0xfff50
    1100:	01d000ef          	jal	191c <neorv32_uart_puts>
}
    1104:	f2dff06f          	j	1030 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1108:	000025b7          	lui	a1,0x2
    110c:	e2c58593          	addi	a1,a1,-468 # 1e2c <__fini_array_end+0x78>
    1110:	fff50537          	lui	a0,0xfff50
    1114:	009000ef          	jal	191c <neorv32_uart_puts>
}
    1118:	f31ff06f          	j	1048 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    111c:	000025b7          	lui	a1,0x2
    1120:	e3c58593          	addi	a1,a1,-452 # 1e3c <__fini_array_end+0x88>
    1124:	fff50537          	lui	a0,0xfff50
    1128:	7f4000ef          	jal	191c <neorv32_uart_puts>
}
    112c:	f39ff06f          	j	1064 <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1130:	fff50537          	lui	a0,0xfff50
    1134:	700000ef          	jal	1834 <neorv32_uart_available>
    1138:	64051863          	bnez	a0,1788 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    113c:	000024b7          	lui	s1,0x2
    1140:	12048493          	addi	s1,s1,288 # 2120 <__fini_array_end+0x36c>
    1144:	0004a583          	lw	a1,0(s1)
    1148:	0044a603          	lw	a2,4(s1)
    114c:	0084a683          	lw	a3,8(s1)
    1150:	00c4a703          	lw	a4,12(s1)
    1154:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1158:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    115c:	00b12623          	sw	a1,12(sp)
    1160:	00c12823          	sw	a2,16(sp)
    1164:	00d12a23          	sw	a3,20(sp)
    1168:	00e12c23          	sw	a4,24(sp)
    116c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1170:	6c4000ef          	jal	1834 <neorv32_uart_available>
    1174:	50051c63          	bnez	a0,168c <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1178:	00100993          	li	s3,1
    117c:	0480006f          	j	11c4 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1180:	fff50537          	lui	a0,0xfff50
    1184:	000024b7          	lui	s1,0x2
    1188:	6ac000ef          	jal	1834 <neorv32_uart_available>
    118c:	12048493          	addi	s1,s1,288 # 2120 <__fini_array_end+0x36c>
    1190:	fe0504e3          	beqz	a0,1178 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1194:	000025b7          	lui	a1,0x2
    1198:	e7458593          	addi	a1,a1,-396 # 1e74 <__fini_array_end+0xc0>
    119c:	fff50537          	lui	a0,0xfff50
    11a0:	77c000ef          	jal	191c <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    11a4:	00100993          	li	s3,1
    11a8:	01c0006f          	j	11c4 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11ac:	fff50537          	lui	a0,0xfff50
    11b0:	684000ef          	jal	1834 <neorv32_uart_available>
    11b4:	5e051463          	bnez	a0,179c <__neorv32_rte_panic_halt+0x4a8>
    11b8:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    11bc:	00000993          	li	s3,0
    11c0:	12048493          	addi	s1,s1,288 # 2120 <__fini_array_end+0x36c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11c4:	fff50537          	lui	a0,0xfff50
    11c8:	66c000ef          	jal	1834 <neorv32_uart_available>
    11cc:	58051063          	bnez	a0,174c <__neorv32_rte_panic_halt+0x458>
    11d0:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    11d4:	0004a583          	lw	a1,0(s1)
    11d8:	0044a603          	lw	a2,4(s1)
    11dc:	0084a683          	lw	a3,8(s1)
    11e0:	00c4a703          	lw	a4,12(s1)
    11e4:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11e8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    11ec:	00b12623          	sw	a1,12(sp)
    11f0:	00c12823          	sw	a2,16(sp)
    11f4:	00d12a23          	sw	a3,20(sp)
    11f8:	00e12c23          	sw	a4,24(sp)
    11fc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1200:	634000ef          	jal	1834 <neorv32_uart_available>
    1204:	4e051863          	bnez	a0,16f4 <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1208:	fff50537          	lui	a0,0xfff50
    120c:	628000ef          	jal	1834 <neorv32_uart_available>
    1210:	4c051863          	bnez	a0,16e0 <__neorv32_rte_panic_halt+0x3ec>
    1214:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1218:	0004a583          	lw	a1,0(s1)
    121c:	0044a603          	lw	a2,4(s1)
    1220:	0084a683          	lw	a3,8(s1)
    1224:	00c4a703          	lw	a4,12(s1)
    1228:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    122c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1230:	00b12623          	sw	a1,12(sp)
    1234:	00c12823          	sw	a2,16(sp)
    1238:	00d12a23          	sw	a3,20(sp)
    123c:	00e12c23          	sw	a4,24(sp)
    1240:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1244:	5f0000ef          	jal	1834 <neorv32_uart_available>
    1248:	02051a63          	bnez	a0,127c <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    124c:	08094063          	bltz	s2,12cc <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1250:	08099c63          	bnez	s3,12e8 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1254:	fff50537          	lui	a0,0xfff50
    1258:	5dc000ef          	jal	1834 <neorv32_uart_available>
    125c:	0a051663          	bnez	a0,1308 <__neorv32_rte_panic_halt+0x14>
}
    1260:	03c12083          	lw	ra,60(sp)
    1264:	03412483          	lw	s1,52(sp)
    1268:	03012903          	lw	s2,48(sp)
    126c:	02c12983          	lw	s3,44(sp)
    1270:	02812a03          	lw	s4,40(sp)
    1274:	04010113          	addi	sp,sp,64
    1278:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    127c:	03000593          	li	a1,48
    1280:	fff50537          	lui	a0,0xfff50
    1284:	02812c23          	sw	s0,56(sp)
    1288:	680000ef          	jal	1908 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    128c:	07800593          	li	a1,120
    1290:	fff50537          	lui	a0,0xfff50
    1294:	674000ef          	jal	1908 <neorv32_uart_putc>
    1298:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    129c:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12a0:	008a57b3          	srl	a5,s4,s0
    12a4:	00f7f793          	andi	a5,a5,15
    12a8:	02078793          	addi	a5,a5,32
    12ac:	002787b3          	add	a5,a5,sp
    12b0:	fec7c583          	lbu	a1,-20(a5)
    12b4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    12b8:	ffc40413          	addi	s0,s0,-4 # 3ffffffc <__neorv32_ram_size+0x3ffefffc>
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12bc:	64c000ef          	jal	1908 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    12c0:	fe9410e3          	bne	s0,s1,12a0 <__neorv32_rte_panic+0x294>
    12c4:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    12c8:	f80954e3          	bgez	s2,1250 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12cc:	fff50537          	lui	a0,0xfff50
    12d0:	564000ef          	jal	1834 <neorv32_uart_available>
    12d4:	4a051063          	bnez	a0,1774 <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    12d8:	00100793          	li	a5,1
    12dc:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    12e0:	3047b073          	csrc	mie,a5
  if (fatal) {
    12e4:	f60988e3          	beqz	s3,1254 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e8:	fff50537          	lui	a0,0xfff50
    12ec:	548000ef          	jal	1834 <neorv32_uart_available>
    12f0:	46051863          	bnez	a0,1760 <__neorv32_rte_panic_halt+0x46c>

000012f4 <__neorv32_rte_panic_halt>:
    asm volatile (
    12f4:	10500073          	wfi
    12f8:	ffdff06f          	j	12f4 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12fc:	fff50537          	lui	a0,0xfff50
    1300:	534000ef          	jal	1834 <neorv32_uart_available>
    1304:	f4050ee3          	beqz	a0,1260 <__neorv32_rte_panic+0x254>
}
    1308:	03c12083          	lw	ra,60(sp)
    130c:	03412483          	lw	s1,52(sp)
    1310:	03012903          	lw	s2,48(sp)
    1314:	02c12983          	lw	s3,44(sp)
    1318:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    131c:	000025b7          	lui	a1,0x2
    1320:	10458593          	addi	a1,a1,260 # 2104 <__fini_array_end+0x350>
    1324:	fff50537          	lui	a0,0xfff50
}
    1328:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    132c:	5f00006f          	j	191c <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1330:	fff50537          	lui	a0,0xfff50
    1334:	500000ef          	jal	1834 <neorv32_uart_available>
    1338:	46051c63          	bnez	a0,17b0 <__neorv32_rte_panic_halt+0x4bc>
    133c:	000024b7          	lui	s1,0x2
    1340:	12048493          	addi	s1,s1,288 # 2120 <__fini_array_end+0x36c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1344:	00100993          	li	s3,1
    1348:	e7dff06f          	j	11c4 <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    134c:	fff50537          	lui	a0,0xfff50
    1350:	4e4000ef          	jal	1834 <neorv32_uart_available>
    1354:	e60502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1358:	000025b7          	lui	a1,0x2
    135c:	ed858593          	addi	a1,a1,-296 # 1ed8 <__fini_array_end+0x124>
    1360:	fff50537          	lui	a0,0xfff50
    1364:	5b8000ef          	jal	191c <neorv32_uart_puts>
}
    1368:	e51ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    136c:	fff50537          	lui	a0,0xfff50
    1370:	4c4000ef          	jal	1834 <neorv32_uart_available>
    1374:	e40502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1378:	000025b7          	lui	a1,0x2
    137c:	ef458593          	addi	a1,a1,-268 # 1ef4 <__fini_array_end+0x140>
    1380:	fff50537          	lui	a0,0xfff50
    1384:	598000ef          	jal	191c <neorv32_uart_puts>
}
    1388:	e31ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    138c:	fff50537          	lui	a0,0xfff50
    1390:	4a4000ef          	jal	1834 <neorv32_uart_available>
    1394:	e20502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1398:	000025b7          	lui	a1,0x2
    139c:	f0858593          	addi	a1,a1,-248 # 1f08 <__fini_array_end+0x154>
    13a0:	fff50537          	lui	a0,0xfff50
    13a4:	578000ef          	jal	191c <neorv32_uart_puts>
}
    13a8:	e11ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13ac:	fff50537          	lui	a0,0xfff50
    13b0:	484000ef          	jal	1834 <neorv32_uart_available>
    13b4:	e00502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    13b8:	000025b7          	lui	a1,0x2
    13bc:	f2858593          	addi	a1,a1,-216 # 1f28 <__fini_array_end+0x174>
    13c0:	fff50537          	lui	a0,0xfff50
    13c4:	558000ef          	jal	191c <neorv32_uart_puts>
}
    13c8:	df1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13cc:	fff50537          	lui	a0,0xfff50
    13d0:	464000ef          	jal	1834 <neorv32_uart_available>
    13d4:	de0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    13d8:	000025b7          	lui	a1,0x2
    13dc:	eac58593          	addi	a1,a1,-340 # 1eac <__fini_array_end+0xf8>
    13e0:	fff50537          	lui	a0,0xfff50
    13e4:	538000ef          	jal	191c <neorv32_uart_puts>
}
    13e8:	dd1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13ec:	fff50537          	lui	a0,0xfff50
    13f0:	444000ef          	jal	1834 <neorv32_uart_available>
    13f4:	dc0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    13f8:	000025b7          	lui	a1,0x2
    13fc:	ec458593          	addi	a1,a1,-316 # 1ec4 <__fini_array_end+0x110>
    1400:	fff50537          	lui	a0,0xfff50
    1404:	518000ef          	jal	191c <neorv32_uart_puts>
}
    1408:	db1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    140c:	fff50537          	lui	a0,0xfff50
    1410:	424000ef          	jal	1834 <neorv32_uart_available>
    1414:	da0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1418:	000025b7          	lui	a1,0x2
    141c:	e9458593          	addi	a1,a1,-364 # 1e94 <__fini_array_end+0xe0>
    1420:	fff50537          	lui	a0,0xfff50
    1424:	4f8000ef          	jal	191c <neorv32_uart_puts>
}
    1428:	d91ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    142c:	fff50537          	lui	a0,0xfff50
    1430:	404000ef          	jal	1834 <neorv32_uart_available>
    1434:	d80502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1438:	000025b7          	lui	a1,0x2
    143c:	f7458593          	addi	a1,a1,-140 # 1f74 <__fini_array_end+0x1c0>
    1440:	fff50537          	lui	a0,0xfff50
    1444:	4d8000ef          	jal	191c <neorv32_uart_puts>
}
    1448:	d71ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    144c:	fff50537          	lui	a0,0xfff50
    1450:	3e4000ef          	jal	1834 <neorv32_uart_available>
    1454:	d60502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1458:	000025b7          	lui	a1,0x2
    145c:	f6058593          	addi	a1,a1,-160 # 1f60 <__fini_array_end+0x1ac>
    1460:	fff50537          	lui	a0,0xfff50
    1464:	4b8000ef          	jal	191c <neorv32_uart_puts>
}
    1468:	d51ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    146c:	fff50537          	lui	a0,0xfff50
    1470:	3c4000ef          	jal	1834 <neorv32_uart_available>
    1474:	d40502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1478:	000025b7          	lui	a1,0x2
    147c:	08858593          	addi	a1,a1,136 # 2088 <__fini_array_end+0x2d4>
    1480:	fff50537          	lui	a0,0xfff50
    1484:	498000ef          	jal	191c <neorv32_uart_puts>
}
    1488:	d31ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    148c:	fff50537          	lui	a0,0xfff50
    1490:	3a4000ef          	jal	1834 <neorv32_uart_available>
    1494:	d20502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1498:	000025b7          	lui	a1,0x2
    149c:	fb058593          	addi	a1,a1,-80 # 1fb0 <__fini_array_end+0x1fc>
    14a0:	fff50537          	lui	a0,0xfff50
    14a4:	478000ef          	jal	191c <neorv32_uart_puts>
}
    14a8:	d11ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ac:	fff50537          	lui	a0,0xfff50
    14b0:	384000ef          	jal	1834 <neorv32_uart_available>
    14b4:	d00502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    14b8:	000025b7          	lui	a1,0x2
    14bc:	07858593          	addi	a1,a1,120 # 2078 <__fini_array_end+0x2c4>
    14c0:	fff50537          	lui	a0,0xfff50
    14c4:	458000ef          	jal	191c <neorv32_uart_puts>
}
    14c8:	cf1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14cc:	fff50537          	lui	a0,0xfff50
    14d0:	364000ef          	jal	1834 <neorv32_uart_available>
    14d4:	ce0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    14d8:	000025b7          	lui	a1,0x2
    14dc:	fa058593          	addi	a1,a1,-96 # 1fa0 <__fini_array_end+0x1ec>
    14e0:	fff50537          	lui	a0,0xfff50
    14e4:	438000ef          	jal	191c <neorv32_uart_puts>
}
    14e8:	cd1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ec:	fff50537          	lui	a0,0xfff50
    14f0:	344000ef          	jal	1834 <neorv32_uart_available>
    14f4:	cc0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    14f8:	000025b7          	lui	a1,0x2
    14fc:	f8c58593          	addi	a1,a1,-116 # 1f8c <__fini_array_end+0x1d8>
    1500:	fff50537          	lui	a0,0xfff50
    1504:	418000ef          	jal	191c <neorv32_uart_puts>
}
    1508:	cb1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    150c:	fff50537          	lui	a0,0xfff50
    1510:	324000ef          	jal	1834 <neorv32_uart_available>
    1514:	ca0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1518:	000025b7          	lui	a1,0x2
    151c:	06458593          	addi	a1,a1,100 # 2064 <__fini_array_end+0x2b0>
    1520:	fff50537          	lui	a0,0xfff50
    1524:	3f8000ef          	jal	191c <neorv32_uart_puts>
}
    1528:	c91ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    152c:	fff50537          	lui	a0,0xfff50
    1530:	304000ef          	jal	1834 <neorv32_uart_available>
    1534:	c80502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1538:	000025b7          	lui	a1,0x2
    153c:	05458593          	addi	a1,a1,84 # 2054 <__fini_array_end+0x2a0>
    1540:	fff50537          	lui	a0,0xfff50
    1544:	3d8000ef          	jal	191c <neorv32_uart_puts>
}
    1548:	c71ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    154c:	fff50537          	lui	a0,0xfff50
    1550:	2e4000ef          	jal	1834 <neorv32_uart_available>
    1554:	c60502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1558:	000025b7          	lui	a1,0x2
    155c:	04458593          	addi	a1,a1,68 # 2044 <__fini_array_end+0x290>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	3b8000ef          	jal	191c <neorv32_uart_puts>
}
    1568:	c51ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    156c:	fff50537          	lui	a0,0xfff50
    1570:	2c4000ef          	jal	1834 <neorv32_uart_available>
    1574:	c40502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1578:	000025b7          	lui	a1,0x2
    157c:	03458593          	addi	a1,a1,52 # 2034 <__fini_array_end+0x280>
    1580:	fff50537          	lui	a0,0xfff50
    1584:	398000ef          	jal	191c <neorv32_uart_puts>
}
    1588:	c31ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    158c:	fff50537          	lui	a0,0xfff50
    1590:	2a4000ef          	jal	1834 <neorv32_uart_available>
    1594:	c20502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1598:	000025b7          	lui	a1,0x2
    159c:	02458593          	addi	a1,a1,36 # 2024 <__fini_array_end+0x270>
    15a0:	fff50537          	lui	a0,0xfff50
    15a4:	378000ef          	jal	191c <neorv32_uart_puts>
}
    15a8:	c11ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ac:	fff50537          	lui	a0,0xfff50
    15b0:	284000ef          	jal	1834 <neorv32_uart_available>
    15b4:	c00502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    15b8:	000025b7          	lui	a1,0x2
    15bc:	01458593          	addi	a1,a1,20 # 2014 <__fini_array_end+0x260>
    15c0:	fff50537          	lui	a0,0xfff50
    15c4:	358000ef          	jal	191c <neorv32_uart_puts>
}
    15c8:	bf1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15cc:	fff50537          	lui	a0,0xfff50
    15d0:	264000ef          	jal	1834 <neorv32_uart_available>
    15d4:	be0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    15d8:	000025b7          	lui	a1,0x2
    15dc:	00458593          	addi	a1,a1,4 # 2004 <__fini_array_end+0x250>
    15e0:	fff50537          	lui	a0,0xfff50
    15e4:	338000ef          	jal	191c <neorv32_uart_puts>
}
    15e8:	bd1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ec:	fff50537          	lui	a0,0xfff50
    15f0:	244000ef          	jal	1834 <neorv32_uart_available>
    15f4:	bc0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    15f8:	000025b7          	lui	a1,0x2
    15fc:	ff458593          	addi	a1,a1,-12 # 1ff4 <__fini_array_end+0x240>
    1600:	fff50537          	lui	a0,0xfff50
    1604:	318000ef          	jal	191c <neorv32_uart_puts>
}
    1608:	bb1ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    160c:	fff50537          	lui	a0,0xfff50
    1610:	224000ef          	jal	1834 <neorv32_uart_available>
    1614:	ba0502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1618:	000025b7          	lui	a1,0x2
    161c:	fe058593          	addi	a1,a1,-32 # 1fe0 <__fini_array_end+0x22c>
    1620:	fff50537          	lui	a0,0xfff50
    1624:	2f8000ef          	jal	191c <neorv32_uart_puts>
}
    1628:	b91ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    162c:	fff50537          	lui	a0,0xfff50
    1630:	204000ef          	jal	1834 <neorv32_uart_available>
    1634:	b80502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1638:	000025b7          	lui	a1,0x2
    163c:	fd058593          	addi	a1,a1,-48 # 1fd0 <__fini_array_end+0x21c>
    1640:	fff50537          	lui	a0,0xfff50
    1644:	2d8000ef          	jal	191c <neorv32_uart_puts>
}
    1648:	b71ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    164c:	fff50537          	lui	a0,0xfff50
    1650:	1e4000ef          	jal	1834 <neorv32_uart_available>
    1654:	b60502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1658:	000025b7          	lui	a1,0x2
    165c:	fc058593          	addi	a1,a1,-64 # 1fc0 <__fini_array_end+0x20c>
    1660:	fff50537          	lui	a0,0xfff50
    1664:	2b8000ef          	jal	191c <neorv32_uart_puts>
}
    1668:	b51ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    166c:	fff50537          	lui	a0,0xfff50
    1670:	1c4000ef          	jal	1834 <neorv32_uart_available>
    1674:	b40502e3          	beqz	a0,11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1678:	000025b7          	lui	a1,0x2
    167c:	f4858593          	addi	a1,a1,-184 # 1f48 <__fini_array_end+0x194>
    1680:	fff50537          	lui	a0,0xfff50
    1684:	298000ef          	jal	191c <neorv32_uart_puts>
}
    1688:	b31ff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    168c:	03000593          	li	a1,48
    1690:	fff50537          	lui	a0,0xfff50
    1694:	02812c23          	sw	s0,56(sp)
    1698:	270000ef          	jal	1908 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    169c:	07800593          	li	a1,120
    16a0:	fff50537          	lui	a0,0xfff50
    16a4:	264000ef          	jal	1908 <neorv32_uart_putc>
    16a8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    16ac:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16b0:	008957b3          	srl	a5,s2,s0
    16b4:	00f7f793          	andi	a5,a5,15
    16b8:	02078793          	addi	a5,a5,32
    16bc:	002787b3          	add	a5,a5,sp
    16c0:	fec7c583          	lbu	a1,-20(a5)
    16c4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    16c8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16cc:	23c000ef          	jal	1908 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    16d0:	ff3410e3          	bne	s0,s3,16b0 <__neorv32_rte_panic_halt+0x3bc>
    16d4:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16d8:	00100993          	li	s3,1
    16dc:	ae9ff06f          	j	11c4 <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e0:	000025b7          	lui	a1,0x2
    16e4:	0b458593          	addi	a1,a1,180 # 20b4 <__fini_array_end+0x300>
    16e8:	fff50537          	lui	a0,0xfff50
    16ec:	230000ef          	jal	191c <neorv32_uart_puts>
}
    16f0:	b25ff06f          	j	1214 <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    16f4:	03000593          	li	a1,48
    16f8:	fff50537          	lui	a0,0xfff50
    16fc:	02812c23          	sw	s0,56(sp)
    1700:	03512223          	sw	s5,36(sp)
    1704:	204000ef          	jal	1908 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1708:	07800593          	li	a1,120
    170c:	fff50537          	lui	a0,0xfff50
    1710:	1f8000ef          	jal	1908 <neorv32_uart_putc>
    1714:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1718:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    171c:	008a57b3          	srl	a5,s4,s0
    1720:	00f7f793          	andi	a5,a5,15
    1724:	02078793          	addi	a5,a5,32
    1728:	002787b3          	add	a5,a5,sp
    172c:	fec7c583          	lbu	a1,-20(a5)
    1730:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1734:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1738:	1d0000ef          	jal	1908 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    173c:	ff5410e3          	bne	s0,s5,171c <__neorv32_rte_panic_halt+0x428>
    1740:	03812403          	lw	s0,56(sp)
    1744:	02412a83          	lw	s5,36(sp)
    1748:	ac1ff06f          	j	1208 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    174c:	000025b7          	lui	a1,0x2
    1750:	0ac58593          	addi	a1,a1,172 # 20ac <__fini_array_end+0x2f8>
    1754:	fff50537          	lui	a0,0xfff50
    1758:	1c4000ef          	jal	191c <neorv32_uart_puts>
}
    175c:	a75ff06f          	j	11d0 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1760:	000025b7          	lui	a1,0x2
    1764:	0d458593          	addi	a1,a1,212 # 20d4 <__fini_array_end+0x320>
    1768:	fff50537          	lui	a0,0xfff50
    176c:	1b0000ef          	jal	191c <neorv32_uart_puts>
}
    1770:	b85ff06f          	j	12f4 <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1774:	000025b7          	lui	a1,0x2
    1778:	0bc58593          	addi	a1,a1,188 # 20bc <__fini_array_end+0x308>
    177c:	fff50537          	lui	a0,0xfff50
    1780:	19c000ef          	jal	191c <neorv32_uart_puts>
}
    1784:	b55ff06f          	j	12d8 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1788:	000025b7          	lui	a1,0x2
    178c:	09858593          	addi	a1,a1,152 # 2098 <__fini_array_end+0x2e4>
    1790:	fff50537          	lui	a0,0xfff50
    1794:	188000ef          	jal	191c <neorv32_uart_puts>
}
    1798:	9a5ff06f          	j	113c <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    179c:	000025b7          	lui	a1,0x2
    17a0:	e6058593          	addi	a1,a1,-416 # 1e60 <__fini_array_end+0xac>
    17a4:	fff50537          	lui	a0,0xfff50
    17a8:	174000ef          	jal	191c <neorv32_uart_puts>
}
    17ac:	a0dff06f          	j	11b8 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17b0:	000025b7          	lui	a1,0x2
    17b4:	e4458593          	addi	a1,a1,-444 # 1e44 <__fini_array_end+0x90>
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	160000ef          	jal	191c <neorv32_uart_puts>
    17c0:	b7dff06f          	j	133c <__neorv32_rte_panic_halt+0x48>

000017c4 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    17c4:	000027b7          	lui	a5,0x2
    17c8:	80078793          	addi	a5,a5,-2048 # 1800 <neorv32_rte_setup+0x3c>
    17cc:	30079073          	csrw	mstatus,a5
    17d0:	00000793          	li	a5,0
    17d4:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    17d8:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    17dc:	04079063          	bnez	a5,181c <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17e0:	000015b7          	lui	a1,0x1
    17e4:	80004637          	lui	a2,0x80004
    17e8:	00c58593          	addi	a1,a1,12 # 100c <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    17ec:	00000713          	li	a4,0
    17f0:	c3860613          	addi	a2,a2,-968 # 80003c38 <__neorv32_rte_vector_lut>
    17f4:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17f8:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    17fc:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1800:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1804:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1808:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    180c:	00f607b3          	add	a5,a2,a5
    1810:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1814:	00170713          	addi	a4,a4,1
    1818:	fea710e3          	bne	a4,a0,17f8 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    181c:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1820:	000017b7          	lui	a5,0x1
    1824:	ec078793          	addi	a5,a5,-320 # ec0 <__neorv32_rte_core>
    1828:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    182c:	30579073          	csrw	mtvec,a5
}
    1830:	00008067          	ret

00001834 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1834:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1838:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    183c:	02e50463          	beq	a0,a4,1864 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1840:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1844:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1848:	00e78463          	beq	a5,a4,1850 <neorv32_uart_available+0x1c>
  }
}
    184c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1850:	fffe07b7          	lui	a5,0xfffe0
    1854:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1858:	020007b7          	lui	a5,0x2000
    185c:	00f57533          	and	a0,a0,a5
}
    1860:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1864:	fffe07b7          	lui	a5,0xfffe0
    1868:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    186c:	000207b7          	lui	a5,0x20
    1870:	00f57533          	and	a0,a0,a5
    1874:	00008067          	ret

00001878 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1878:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    187c:	fffe07b7          	lui	a5,0xfffe0
    1880:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1884:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1888:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    188c:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1890:	00000693          	li	a3,0
    1894:	02f77c63          	bgeu	a4,a5,18cc <neorv32_uart_setup+0x54>
    1898:	3ff00593          	li	a1,1023
    189c:	0100006f          	j	18ac <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    18a0:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    18a4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    18a8:	00f5fe63          	bgeu	a1,a5,18c4 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    18ac:	ffe68713          	addi	a4,a3,-2
    18b0:	ffd77713          	andi	a4,a4,-3
    18b4:	fe0716e3          	bnez	a4,18a0 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    18b8:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    18bc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    18c0:	fef5e6e3          	bltu	a1,a5,18ac <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    18c4:	00369693          	slli	a3,a3,0x3
    18c8:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18cc:	fff78793          	addi	a5,a5,-1
    18d0:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18d4:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18d8:	00679793          	slli	a5,a5,0x6
    18dc:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xdc8c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18e0:	00e67733          	and	a4,a2,a4
    18e4:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18e8:	00b7f7b3          	and	a5,a5,a1
    18ec:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18f0:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    18f4:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18f8:	00d50463          	beq	a0,a3,1900 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18fc:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1900:	00e52023          	sw	a4,0(a0)
}
    1904:	00008067          	ret

00001908 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1908:	00052783          	lw	a5,0(a0)
    190c:	00c79713          	slli	a4,a5,0xc
    1910:	fe075ce3          	bgez	a4,1908 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1914:	00b52223          	sw	a1,4(a0)
}
    1918:	00008067          	ret

0000191c <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    191c:	0005c683          	lbu	a3,0(a1)
    1920:	00158613          	addi	a2,a1,1
    1924:	02068663          	beqz	a3,1950 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1928:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    192c:	00d00813          	li	a6,13
    if (c == '\n') {
    1930:	02b68263          	beq	a3,a1,1954 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1934:	00052783          	lw	a5,0(a0)
    1938:	00c79713          	slli	a4,a5,0xc
    193c:	fe075ce3          	bgez	a4,1934 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1940:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1944:	00064683          	lbu	a3,0(a2)
    1948:	00160613          	addi	a2,a2,1
    194c:	fe0692e3          	bnez	a3,1930 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1950:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1954:	00052783          	lw	a5,0(a0)
    1958:	00c79713          	slli	a4,a5,0xc
    195c:	fe075ce3          	bgez	a4,1954 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1960:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1964:	fd1ff06f          	j	1934 <neorv32_uart_puts+0x18>

00001968 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1968:	fa010113          	addi	sp,sp,-96
    196c:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1970:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1974:	00012623          	sw	zero,12(sp)
    1978:	00012823          	sw	zero,16(sp)
    197c:	00012a23          	sw	zero,20(sp)
    1980:	00012c23          	sw	zero,24(sp)
    1984:	00012e23          	sw	zero,28(sp)
    1988:	02012023          	sw	zero,32(sp)
    198c:	02012223          	sw	zero,36(sp)
    1990:	02012423          	sw	zero,40(sp)
    1994:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1998:	0c070663          	beqz	a4,1a64 <neorv32_uart_vprintf+0xfc>
    199c:	05212823          	sw	s2,80(sp)
    19a0:	05312623          	sw	s3,76(sp)
    19a4:	00002937          	lui	s2,0x2
    19a8:	000029b7          	lui	s3,0x2
    19ac:	04812c23          	sw	s0,88(sp)
    19b0:	04912a23          	sw	s1,84(sp)
    19b4:	05412423          	sw	s4,72(sp)
    19b8:	05512223          	sw	s5,68(sp)
    19bc:	00060813          	mv	a6,a2
    19c0:	05612023          	sw	s6,64(sp)
    19c4:	03712e23          	sw	s7,60(sp)
    19c8:	00050413          	mv	s0,a0
    19cc:	00158613          	addi	a2,a1,1
    19d0:	02500493          	li	s1,37
    19d4:	00a00a93          	li	s5,10
    19d8:	23190913          	addi	s2,s2,561 # 2231 <_ctype_+0x1>
    19dc:	00100a13          	li	s4,1
    19e0:	1d898993          	addi	s3,s3,472 # 21d8 <__fini_array_end+0x424>
    if (c == '%') {
    19e4:	2a971c63          	bne	a4,s1,1c9c <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    19e8:	0015c783          	lbu	a5,1(a1)
    19ec:	00258b13          	addi	s6,a1,2
    19f0:	01278733          	add	a4,a5,s2
    19f4:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    19f8:	00377713          	andi	a4,a4,3
    19fc:	09470c63          	beq	a4,s4,1a94 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1a00:	02978063          	beq	a5,s1,1a20 <neorv32_uart_vprintf+0xb8>
    1a04:	f9d78713          	addi	a4,a5,-99
    1a08:	01500693          	li	a3,21
    1a0c:	06e6e263          	bltu	a3,a4,1a70 <neorv32_uart_vprintf+0x108>
    1a10:	00271713          	slli	a4,a4,0x2
    1a14:	01370733          	add	a4,a4,s3
    1a18:	00072703          	lw	a4,0(a4)
    1a1c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a20:	00042783          	lw	a5,0(s0)
    1a24:	00c79713          	slli	a4,a5,0xc
    1a28:	fe075ce3          	bgez	a4,1a20 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a2c:	02500793          	li	a5,37
    1a30:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1a34:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1a38:	0005c703          	lbu	a4,0(a1)
    1a3c:	00158613          	addi	a2,a1,1
    1a40:	fa0712e3          	bnez	a4,19e4 <neorv32_uart_vprintf+0x7c>
    1a44:	05812403          	lw	s0,88(sp)
    1a48:	05412483          	lw	s1,84(sp)
    1a4c:	05012903          	lw	s2,80(sp)
    1a50:	04c12983          	lw	s3,76(sp)
    1a54:	04812a03          	lw	s4,72(sp)
    1a58:	04412a83          	lw	s5,68(sp)
    1a5c:	04012b03          	lw	s6,64(sp)
    1a60:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1a64:	05c12083          	lw	ra,92(sp)
    1a68:	06010113          	addi	sp,sp,96
    1a6c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a70:	00042703          	lw	a4,0(s0)
    1a74:	00c71693          	slli	a3,a4,0xc
    1a78:	fe06dce3          	bgez	a3,1a70 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a7c:	02500713          	li	a4,37
    1a80:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a84:	00042703          	lw	a4,0(s0)
    1a88:	00c71693          	slli	a3,a4,0xc
    1a8c:	fe06dce3          	bgez	a3,1a84 <neorv32_uart_vprintf+0x11c>
    1a90:	fa1ff06f          	j	1a30 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1a94:	02078793          	addi	a5,a5,32
    1a98:	0ff7f793          	zext.b	a5,a5
    1a9c:	f65ff06f          	j	1a00 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1aa0:	00082583          	lw	a1,0(a6)
    1aa4:	01000613          	li	a2,16
    1aa8:	00c10513          	addi	a0,sp,12
    1aac:	00480b93          	addi	s7,a6,4
    1ab0:	b60ff0ef          	jal	e10 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1ab4:	00c10513          	addi	a0,sp,12
    1ab8:	270000ef          	jal	1d28 <strlen>
          while (i--) { // add leading zeros
    1abc:	00700693          	li	a3,7
    1ac0:	00800793          	li	a5,8
    1ac4:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ac8:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1acc:	fff00613          	li	a2,-1
    1ad0:	00f50e63          	beq	a0,a5,1aec <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ad4:	00042783          	lw	a5,0(s0)
    1ad8:	00c79713          	slli	a4,a5,0xc
    1adc:	fe075ce3          	bgez	a4,1ad4 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ae0:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1ae4:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1ae8:	fec696e3          	bne	a3,a2,1ad4 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1aec:	00c14683          	lbu	a3,12(sp)
    1af0:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1af4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1af8:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1afc:	02068263          	beqz	a3,1b20 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1b00:	02b68663          	beq	a3,a1,1b2c <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b04:	00042783          	lw	a5,0(s0)
    1b08:	00c79713          	slli	a4,a5,0xc
    1b0c:	fe075ce3          	bgez	a4,1b04 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1b10:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b14:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1b18:	fff64683          	lbu	a3,-1(a2)
    1b1c:	fe0692e3          	bnez	a3,1b00 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b20:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1b24:	000b0593          	mv	a1,s6
    1b28:	f11ff06f          	j	1a38 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b2c:	00042783          	lw	a5,0(s0)
    1b30:	00c79713          	slli	a4,a5,0xc
    1b34:	fe075ce3          	bgez	a4,1b2c <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b38:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b3c:	fc9ff06f          	j	1b04 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1b40:	00082583          	lw	a1,0(a6)
    1b44:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    1b48:	1805c463          	bltz	a1,1cd0 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1b4c:	00a00613          	li	a2,10
    1b50:	00c10513          	addi	a0,sp,12
    1b54:	abcff0ef          	jal	e10 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1b58:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1b5c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1b60:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1b64:	ec068ae3          	beqz	a3,1a38 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1b68:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1b6c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b70:	00d00513          	li	a0,13
    if (c == '\n') {
    1b74:	02b68263          	beq	a3,a1,1b98 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b78:	00042783          	lw	a5,0(s0)
    1b7c:	00c79713          	slli	a4,a5,0xc
    1b80:	fe075ce3          	bgez	a4,1b78 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1b84:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b88:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1b8c:	fff64683          	lbu	a3,-1(a2)
    1b90:	f80688e3          	beqz	a3,1b20 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1b94:	feb692e3          	bne	a3,a1,1b78 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b98:	00042783          	lw	a5,0(s0)
    1b9c:	00c79713          	slli	a4,a5,0xc
    1ba0:	fe075ce3          	bgez	a4,1b98 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ba4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ba8:	fd1ff06f          	j	1b78 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1bac:	00082683          	lw	a3,0(a6)
    1bb0:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bb4:	00042783          	lw	a5,0(s0)
    1bb8:	00c79713          	slli	a4,a5,0xc
    1bbc:	fe075ce3          	bgez	a4,1bb4 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bc0:	0ff6f793          	zext.b	a5,a3
    1bc4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1bc8:	000b0593          	mv	a1,s6
}
    1bcc:	e6dff06f          	j	1a38 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1bd0:	00082583          	lw	a1,0(a6)
    1bd4:	00a00613          	li	a2,10
    1bd8:	00c10513          	addi	a0,sp,12
    1bdc:	00480b93          	addi	s7,a6,4
    1be0:	a30ff0ef          	jal	e10 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1be4:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1be8:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1bec:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1bf0:	e40684e3          	beqz	a3,1a38 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1bf4:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1bf8:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bfc:	00d00513          	li	a0,13
    if (c == '\n') {
    1c00:	02b68263          	beq	a3,a1,1c24 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c04:	00042783          	lw	a5,0(s0)
    1c08:	00c79713          	slli	a4,a5,0xc
    1c0c:	fe075ce3          	bgez	a4,1c04 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    1c10:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c14:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c18:	fff64683          	lbu	a3,-1(a2)
    1c1c:	f00682e3          	beqz	a3,1b20 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1c20:	feb692e3          	bne	a3,a1,1c04 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c24:	00042783          	lw	a5,0(s0)
    1c28:	00c79713          	slli	a4,a5,0xc
    1c2c:	fe075ce3          	bgez	a4,1c24 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c30:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c34:	fd1ff06f          	j	1c04 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1c38:	00082503          	lw	a0,0(a6)
    1c3c:	00480893          	addi	a7,a6,4
    1c40:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c44:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    1c48:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1c4c:	00150513          	addi	a0,a0,1
    1c50:	de0684e3          	beqz	a3,1a38 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1c54:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c58:	00d00593          	li	a1,13
    if (c == '\n') {
    1c5c:	02c68663          	beq	a3,a2,1c88 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c60:	00042783          	lw	a5,0(s0)
    1c64:	00c79713          	slli	a4,a5,0xc
    1c68:	fe075ce3          	bgez	a4,1c60 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c6c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c70:	00054683          	lbu	a3,0(a0)
    1c74:	00150513          	addi	a0,a0,1
    1c78:	fe0692e3          	bnez	a3,1c5c <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1c7c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1c80:	000b0593          	mv	a1,s6
    1c84:	db5ff06f          	j	1a38 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c88:	00042783          	lw	a5,0(s0)
    1c8c:	00c79713          	slli	a4,a5,0xc
    1c90:	fe075ce3          	bgez	a4,1c88 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c94:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c98:	fc9ff06f          	j	1c60 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    1c9c:	01570e63          	beq	a4,s5,1cb8 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ca0:	00042783          	lw	a5,0(s0)
    1ca4:	00c79693          	slli	a3,a5,0xc
    1ca8:	fe06dce3          	bgez	a3,1ca0 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cac:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1cb0:	00060593          	mv	a1,a2
}
    1cb4:	d85ff06f          	j	1a38 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cb8:	00042783          	lw	a5,0(s0)
    1cbc:	00c79693          	slli	a3,a5,0xc
    1cc0:	fe06dce3          	bgez	a3,1cb8 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cc4:	00d00793          	li	a5,13
    1cc8:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ccc:	fd5ff06f          	j	1ca0 <neorv32_uart_vprintf+0x338>
            n = -n;
    1cd0:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd4:	00042783          	lw	a5,0(s0)
    1cd8:	00c79713          	slli	a4,a5,0xc
    1cdc:	fe075ce3          	bgez	a4,1cd4 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ce0:	02d00793          	li	a5,45
    1ce4:	00f42223          	sw	a5,4(s0)
}
    1ce8:	e65ff06f          	j	1b4c <neorv32_uart_vprintf+0x1e4>

00001cec <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1cec:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1cf0:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1cf4:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1cf8:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1cfc:	00112e23          	sw	ra,28(sp)
    1d00:	02d12623          	sw	a3,44(sp)
    1d04:	02e12823          	sw	a4,48(sp)
    1d08:	02f12a23          	sw	a5,52(sp)
    1d0c:	03012c23          	sw	a6,56(sp)
    1d10:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1d14:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d18:	c51ff0ef          	jal	1968 <neorv32_uart_vprintf>
  va_end(args);
}
    1d1c:	01c12083          	lw	ra,28(sp)
    1d20:	04010113          	addi	sp,sp,64
    1d24:	00008067          	ret

00001d28 <strlen>:
    1d28:	00357793          	andi	a5,a0,3
    1d2c:	00050713          	mv	a4,a0
    1d30:	04079c63          	bnez	a5,1d88 <strlen+0x60>
    1d34:	7f7f86b7          	lui	a3,0x7f7f8
    1d38:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    1d3c:	fff00593          	li	a1,-1
    1d40:	00072603          	lw	a2,0(a4)
    1d44:	00470713          	addi	a4,a4,4
    1d48:	00d677b3          	and	a5,a2,a3
    1d4c:	00d787b3          	add	a5,a5,a3
    1d50:	00c7e7b3          	or	a5,a5,a2
    1d54:	00d7e7b3          	or	a5,a5,a3
    1d58:	feb784e3          	beq	a5,a1,1d40 <strlen+0x18>
    1d5c:	ffc74683          	lbu	a3,-4(a4)
    1d60:	40a707b3          	sub	a5,a4,a0
    1d64:	04068463          	beqz	a3,1dac <strlen+0x84>
    1d68:	ffd74683          	lbu	a3,-3(a4)
    1d6c:	02068c63          	beqz	a3,1da4 <strlen+0x7c>
    1d70:	ffe74503          	lbu	a0,-2(a4)
    1d74:	00a03533          	snez	a0,a0
    1d78:	00f50533          	add	a0,a0,a5
    1d7c:	ffe50513          	addi	a0,a0,-2
    1d80:	00008067          	ret
    1d84:	fa0688e3          	beqz	a3,1d34 <strlen+0xc>
    1d88:	00074783          	lbu	a5,0(a4)
    1d8c:	00170713          	addi	a4,a4,1
    1d90:	00377693          	andi	a3,a4,3
    1d94:	fe0798e3          	bnez	a5,1d84 <strlen+0x5c>
    1d98:	40a70733          	sub	a4,a4,a0
    1d9c:	fff70513          	addi	a0,a4,-1
    1da0:	00008067          	ret
    1da4:	ffd78513          	addi	a0,a5,-3
    1da8:	00008067          	ret
    1dac:	ffc78513          	addi	a0,a5,-4
    1db0:	00008067          	ret
