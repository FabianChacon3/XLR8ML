
C:\Users\Fabia\AppData\Local\Temp\afib-high-util-high_util-6ad8ca962f\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x1f4>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	63838393          	addi	t2,t2,1592 # 266c <__crt0_copy_data_src_begin>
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
     124:	fac40413          	addi	s0,s0,-84 # 20cc <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	fa448493          	addi	s1,s1,-92 # 20cc <__fini_array_end>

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
     148:	31460613          	addi	a2,a2,788 # 458 <main>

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
     184:	f4c40413          	addi	s0,s0,-180 # 20cc <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	f4448493          	addi	s1,s1,-188 # 20cc <__fini_array_end>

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

000001c0 <dense_3.constprop.0>:
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
    }
}

static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     1c0:	fe010113          	addi	sp,sp,-32
    for (uint32_t c = 0; c < 3U; ++c) {
     1c4:	000012b7          	lui	t0,0x1
     1c8:	80001337          	lui	t1,0x80001
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     1cc:	00812e23          	sw	s0,28(sp)
     1d0:	00912c23          	sw	s1,24(sp)
     1d4:	01212a23          	sw	s2,20(sp)
     1d8:	01312823          	sw	s3,16(sp)
     1dc:	01412623          	sw	s4,12(sp)
     1e0:	0ec18f13          	addi	t5,gp,236 # 800008ec <q_bias>
     1e4:	0e018e93          	addi	t4,gp,224 # 800008e0 <q_mult>
     1e8:	0d418e13          	addi	t3,gp,212 # 800008d4 <q_shift>
     1ec:	8f830313          	addi	t1,t1,-1800 # 800008f8 <w_buf>
     1f0:	00000f93          	li	t6,0
     1f4:	40250893          	addi	a7,a0,1026
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     1f8:	400004b7          	lui	s1,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     1fc:	00100413          	li	s0,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     200:	f8000393          	li	t2,-128
     204:	07f00913          	li	s2,127
    for (uint32_t c = 0; c < 3U; ++c) {
     208:	c0628293          	addi	t0,t0,-1018 # c06 <main+0x7ae>
        int32_t sum = 0;
        const int8_t *wc = w + c * flat_len;
        for (uint32_t i = 0; i < flat_len; ++i)
     20c:	00050793          	mv	a5,a0
static void dense_3(const int8_t *in, const int8_t *w, int8_t *out, uint32_t flat_len) {
     210:	00030693          	mv	a3,t1
        int32_t sum = 0;
     214:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
     218:	00078703          	lb	a4,0(a5)
     21c:	00068803          	lb	a6,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
     220:	00178793          	addi	a5,a5,1
     224:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
     228:	03070733          	mul	a4,a4,a6
     22c:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
     230:	fef894e3          	bne	a7,a5,218 <dense_3.constprop.0+0x58>
    const int32_t corrected = raw + q_bias[ch];
     234:	000f2703          	lw	a4,0(t5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     238:	000ea783          	lw	a5,0(t4)
    const uint32_t shift = q_shift[ch];
     23c:	000e2983          	lw	s3,0(t3)
    const int32_t corrected = raw + q_bias[ch];
     240:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
     244:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     248:	01341a33          	sll	s4,s0,s3
     24c:	fffa0a13          	addi	s4,s4,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     250:	001a5693          	srli	a3,s4,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     254:	f8000813          	li	a6,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
     258:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     25c:	009707b3          	add	a5,a4,s1
     260:	00e7b733          	sltu	a4,a5,a4
     264:	01f7d793          	srli	a5,a5,0x1f
     268:	00c70733          	add	a4,a4,a2
     26c:	00171713          	slli	a4,a4,0x1
     270:	00f767b3          	or	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     274:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     278:	00fa7a33          	and	s4,s4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     27c:	00e68733          	add	a4,a3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     280:	01473733          	sltu	a4,a4,s4
     284:	4137d7b3          	sra	a5,a5,s3
     288:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     28c:	0077ca63          	blt	a5,t2,2a0 <dense_3.constprop.0+0xe0>
     290:	07f00813          	li	a6,127
     294:	00f94663          	blt	s2,a5,2a0 <dense_3.constprop.0+0xe0>
     298:	01879813          	slli	a6,a5,0x18
     29c:	41885813          	srai	a6,a6,0x18
        out[c] = requant_sample(sum, c, -128);
     2a0:	01058023          	sb	a6,0(a1)
    for (uint32_t c = 0; c < 3U; ++c) {
     2a4:	402f8f93          	addi	t6,t6,1026
     2a8:	00158593          	addi	a1,a1,1
     2ac:	004f0f13          	addi	t5,t5,4
     2b0:	004e8e93          	addi	t4,t4,4
     2b4:	004e0e13          	addi	t3,t3,4
     2b8:	40230313          	addi	t1,t1,1026
     2bc:	f45f98e3          	bne	t6,t0,20c <dense_3.constprop.0+0x4c>
    }
}
     2c0:	01c12403          	lw	s0,28(sp)
     2c4:	01812483          	lw	s1,24(sp)
     2c8:	01412903          	lw	s2,20(sp)
     2cc:	01012983          	lw	s3,16(sp)
     2d0:	00c12a03          	lw	s4,12(sp)
     2d4:	02010113          	addi	sp,sp,32
     2d8:	00008067          	ret

000002dc <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     2dc:	00052603          	lw	a2,0(a0)
     2e0:	00196737          	lui	a4,0x196
     2e4:	60d70713          	addi	a4,a4,1549 # 19660d <__neorv32_ram_size+0x18660d>
     2e8:	02e60633          	mul	a2,a2,a4
     2ec:	3c6ef7b7          	lui	a5,0x3c6ef
     2f0:	35f78793          	addi	a5,a5,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     2f4:	0ec18313          	addi	t1,gp,236 # 800008ec <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     2f8:	40000e37          	lui	t3,0x40000
     2fc:	fffe0693          	addi	a3,t3,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     300:	0e018893          	addi	a7,gp,224 # 800008e0 <q_mult>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     304:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     308:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     30c:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     310:	80058613          	addi	a2,a1,-2048
     314:	00c32023          	sw	a2,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     318:	00052603          	lw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     31c:	0d418813          	addi	a6,gp,212 # 800008d4 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     320:	02e60633          	mul	a2,a2,a4
     324:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     328:	00d675b3          	and	a1,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     32c:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     330:	01c5e633          	or	a2,a1,t3
     334:	00c8a023          	sw	a2,0(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     338:	00052603          	lw	a2,0(a0)
     33c:	02e60633          	mul	a2,a2,a4
     340:	00f60633          	add	a2,a2,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     344:	01865593          	srli	a1,a2,0x18
     348:	0075f593          	andi	a1,a1,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     34c:	00c52023          	sw	a2,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     350:	00558613          	addi	a2,a1,5
     354:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     358:	00052603          	lw	a2,0(a0)
     35c:	02e60633          	mul	a2,a2,a4
     360:	00f60633          	add	a2,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     364:	01465593          	srli	a1,a2,0x14
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     368:	00c52023          	sw	a2,0(a0)
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     36c:	80058613          	addi	a2,a1,-2048
     370:	00c32223          	sw	a2,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     374:	00052603          	lw	a2,0(a0)
     378:	02e60633          	mul	a2,a2,a4
     37c:	00f60633          	add	a2,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     380:	00d676b3          	and	a3,a2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     384:	00c52023          	sw	a2,0(a0)
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     388:	01c6e6b3          	or	a3,a3,t3
     38c:	00d8a223          	sw	a3,4(a7)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     390:	00052683          	lw	a3,0(a0)
     394:	02e68733          	mul	a4,a3,a4
     398:	00f707b3          	add	a5,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     39c:	0187d713          	srli	a4,a5,0x18
     3a0:	00777713          	andi	a4,a4,7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     3a4:	00f52023          	sw	a5,0(a0)
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     3a8:	00570793          	addi	a5,a4,5
     3ac:	00f82223          	sw	a5,4(a6)
}
     3b0:	00008067          	ret

000003b4 <preact_relu_dmem_min.constprop.0.isra.0>:
}

static uint32_t preact_relu_dmem_min(volatile uint32_t *regs, const act_tensor_t *in,
                                     act_tensor_t *out, uint32_t len, uint32_t ch) {
    for (uint32_t c = 0; c < ch; ++c) {
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     3b4:	0ec18693          	addi	a3,gp,236 # 800008ec <q_bias>
     3b8:	0006a783          	lw	a5,0(a3)
     3bc:	f0000337          	lui	t1,0xf0000
     3c0:	40f32023          	sw	a5,1024(t1) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     3c4:	0e018713          	addi	a4,gp,224 # 800008e0 <q_mult>
     3c8:	00072783          	lw	a5,0(a4)
     3cc:	f00008b7          	lui	a7,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     3d0:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     3d4:	44f8a023          	sw	a5,1088(a7) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     3d8:	0d418793          	addi	a5,gp,212 # 800008d4 <q_shift>
     3dc:	0007ae03          	lw	t3,0(a5)
    }
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
    return vdmem_exec_min(regs, in, 0, out, 0U | ((ch == 1U) << 3) | ((len * ch) << 8));
     3e0:	00961613          	slli	a2,a2,0x9
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     3e4:	41c00e33          	neg	t3,t3
     3e8:	49c82023          	sw	t3,1152(a6) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     3ec:	0046ae03          	lw	t3,4(a3)
     3f0:	f0000837          	lui	a6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     3f4:	f00006b7          	lui	a3,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     3f8:	41c82223          	sw	t3,1028(a6) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     3fc:	00472e03          	lw	t3,4(a4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     400:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     404:	45c6a223          	sw	t3,1092(a3) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     408:	0047a783          	lw	a5,4(a5)
     40c:	40f00e33          	neg	t3,a5
     410:	49c72223          	sw	t3,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     414:	f00007b7          	lui	a5,0xf0000
    regs[REG_QGLOB] = UINT32_C(0x007f0000);
     418:	007f0737          	lui	a4,0x7f0
     41c:	4ce7a023          	sw	a4,1216(a5) # f00004c0 <__crt0_stack_top+0x6fff04c0>
    __asm__ volatile ("fence" ::: "memory");
     420:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     424:	12a7a023          	sw	a0,288(a5)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     428:	12b7a423          	sw	a1,296(a5)
    regs[REG_VDMEM_CTRL] = ctrl;
     42c:	00001737          	lui	a4,0x1
     430:	12c7a623          	sw	a2,300(a5)
     434:	80070713          	addi	a4,a4,-2048 # 800 <main+0x3a8>
     438:	0080006f          	j	440 <preact_relu_dmem_min.constprop.0.isra.0+0x8c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     43c:	00070a63          	beqz	a4,450 <preact_relu_dmem_min.constprop.0.isra.0+0x9c>
        status = regs[REG_VDMEM_CTRL];
     440:	12c6a783          	lw	a5,300(a3)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     444:	fff70713          	addi	a4,a4,-1
     448:	0017f793          	andi	a5,a5,1
     44c:	fe0788e3          	beqz	a5,43c <preact_relu_dmem_min.constprop.0.isra.0+0x88>
    __asm__ volatile ("fence" ::: "memory");
     450:	0ff0000f          	fence
}
     454:	00008067          	ret

00000458 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     458:	f8010113          	addi	sp,sp,-128
     45c:	06112e23          	sw	ra,124(sp)
     460:	06812c23          	sw	s0,120(sp)
     464:	06912a23          	sw	s1,116(sp)
     468:	07212823          	sw	s2,112(sp)
     46c:	07312623          	sw	s3,108(sp)
     470:	07412423          	sw	s4,104(sp)
     474:	07512223          	sw	s5,100(sp)
     478:	07612023          	sw	s6,96(sp)
     47c:	05712e23          	sw	s7,92(sp)
     480:	05812c23          	sw	s8,88(sp)
     484:	05912a23          	sw	s9,84(sp)
     488:	05a12823          	sw	s10,80(sp)
     48c:	05b12623          	sw	s11,76(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     490:	64c010ef          	jal	1adc <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     494:	000055b7          	lui	a1,0x5
     498:	00000613          	li	a2,0
     49c:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2494>
     4a0:	fff50537          	lui	a0,0xfff50
     4a4:	6ec010ef          	jal	1b90 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     4a8:	00100793          	li	a5,1
     4ac:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     4b0:	80003737          	lui	a4,0x80003
     4b4:	00001637          	lui	a2,0x1
     4b8:	50870693          	addi	a3,a4,1288 # 80003508 <buf0>
     4bc:	80160613          	addi	a2,a2,-2047 # 801 <main+0x3a9>
     4c0:	202617b7          	lui	a5,0x20261
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4c4:	00196537          	lui	a0,0x196
     4c8:	3c6ef5b7          	lui	a1,0x3c6ef
     4cc:	00c68633          	add	a2,a3,a2
     4d0:	50870713          	addi	a4,a4,1288
     4d4:	20178793          	addi	a5,a5,513 # 20261201 <__neorv32_ram_size+0x20251201>
     4d8:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     4dc:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     4e0:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     4e4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     4e8:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     4ec:	0187d693          	srli	a3,a5,0x18
     4f0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     4f4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     4f8:	fee614e3          	bne	a2,a4,4e0 <main+0x88>
     4fc:	80000737          	lui	a4,0x80000
     500:	41470c93          	addi	s9,a4,1044 # 80000414 <min_conv_w.1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     504:	001965b7          	lui	a1,0x196
     508:	3c6ef637          	lui	a2,0x3c6ef
     50c:	020c8513          	addi	a0,s9,32
    for (uint32_t i = 0; i < count; ++i)
     510:	41470713          	addi	a4,a4,1044
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     514:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     518:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     51c:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     520:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     524:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     528:	0187d693          	srli	a3,a5,0x18
     52c:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     530:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     534:	fee514e3          	bne	a0,a4,51c <main+0xc4>
    // so the timed window measures only inference (zero synthetic RNG overhead).
    {
        uint32_t wi = 0, qi = 0;
        // Red 1
        fill_i8(min_conv_w[wi++].bytes, KERNEL * 1U * 2U, &rng);
        fill_qparams(2U, &rng);
     538:	03c10513          	addi	a0,sp,60
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     53c:	02f12e23          	sw	a5,60(sp)
     540:	0ec18913          	addi	s2,gp,236 # 800008ec <q_bias>
        fill_qparams(2U, &rng);
     544:	d99ff0ef          	jal	2dc <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     548:	0e018a13          	addi	s4,gp,224 # 800008e0 <q_mult>
     54c:	0d418993          	addi	s3,gp,212 # 800008d4 <q_shift>
     550:	0e01ae03          	lw	t3,224(gp) # 800008e0 <q_mult>
     554:	004a2303          	lw	t1,4(s4)
     558:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     55c:	00492e83          	lw	t4,4(s2)
     560:	0049a683          	lw	a3,4(s3)
     564:	80000537          	lui	a0,0x80000
     568:	0ec1af03          	lw	t5,236(gp) # 800008ec <q_bias>
     56c:	00050713          	mv	a4,a0
     570:	03c12783          	lw	a5,60(sp)
     574:	00050413          	mv	s0,a0
     578:	01c72623          	sw	t3,12(a4)
     57c:	00672823          	sw	t1,16(a4)
     580:	01072c23          	sw	a6,24(a4)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     584:	001965b7          	lui	a1,0x196
     588:	3c6ef637          	lui	a2,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     58c:	400008b7          	lui	a7,0x40000
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     590:	01d72223          	sw	t4,4(a4)
     594:	00d72e23          	sw	a3,28(a4)
     598:	01e52023          	sw	t5,0(a0) # 80000000 <min_qparams.0>
     59c:	00050493          	mv	s1,a0
     5a0:	c9418813          	addi	a6,gp,-876 # 80000494 <min_conv_w.1+0x80>
     5a4:	04840e13          	addi	t3,s0,72
     5a8:	00050513          	mv	a0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5ac:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     5b0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     5b4:	fff88313          	addi	t1,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
        ++qi;
        // Red 2
        for (uint32_t k = 0; k < 2U; ++k) {
            fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     5b8:	fc080713          	addi	a4,a6,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5bc:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     5c0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5c4:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     5c8:	0187d693          	srli	a3,a5,0x18
     5cc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     5d0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     5d4:	fee814e3          	bne	a6,a4,5bc <main+0x164>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5d8:	02b787b3          	mul	a5,a5,a1
        for (uint32_t k = 0; k < 2U; ++k) {
     5dc:	02450513          	addi	a0,a0,36
     5e0:	04080813          	addi	a6,a6,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5e4:	00c787b3          	add	a5,a5,a2
     5e8:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     5ec:	0147d793          	srli	a5,a5,0x14
     5f0:	80078793          	addi	a5,a5,-2048
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     5f4:	00f52023          	sw	a5,0(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5f8:	00c70733          	add	a4,a4,a2
     5fc:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     600:	00677733          	and	a4,a4,t1
     604:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     608:	00e52623          	sw	a4,12(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     60c:	00c787b3          	add	a5,a5,a2
     610:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     614:	0187d793          	srli	a5,a5,0x18
     618:	0077f793          	andi	a5,a5,7
     61c:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     620:	00f52c23          	sw	a5,24(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     624:	00c707b3          	add	a5,a4,a2
     628:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     62c:	0147d793          	srli	a5,a5,0x14
     630:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     634:	00f52223          	sw	a5,4(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     638:	00c70733          	add	a4,a4,a2
     63c:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     640:	00677733          	and	a4,a4,t1
     644:	01176733          	or	a4,a4,a7
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     648:	00e52823          	sw	a4,16(a0)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     64c:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     650:	0187d713          	srli	a4,a5,0x18
     654:	00777713          	andi	a4,a4,7
     658:	00570713          	addi	a4,a4,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     65c:	00e52e23          	sw	a4,28(a0)
        for (uint32_t k = 0; k < 2U; ++k) {
     660:	f4ae1ce3          	bne	t3,a0,5b8 <main+0x160>
     664:	d1418c13          	addi	s8,gp,-748 # 80000514 <min_conv_w.1+0x100>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     668:	001966b7          	lui	a3,0x196
     66c:	3c6ef737          	lui	a4,0x3c6ef
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     670:	40000fb7          	lui	t6,0x40000
     674:	80000f37          	lui	t5,0x80000
        for (uint32_t k = 0; k < 2U; ++k) {
     678:	00300093          	li	ra,3
     67c:	000c0593          	mv	a1,s8
     680:	06cf0f13          	addi	t5,t5,108 # 8000006c <min_qparams.0+0x6c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     684:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     688:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     68c:	ffff8293          	addi	t0,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
     690:	00100d13          	li	s10,1
            ++qi;
        }
        // 8 Blue residual blocks
        for (uint32_t b = 0; b < 8U; ++b) {
     694:	01300d93          	li	s11,19
     698:	00008c13          	mv	s8,ra
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     69c:	02d787b3          	mul	a5,a5,a3
            fill_qparams(2U, &rng);
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6a0:	00058513          	mv	a0,a1
     6a4:	000f0393          	mv	t2,t5
     6a8:	00200093          	li	ra,2
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6ac:	00e787b3          	add	a5,a5,a4
     6b0:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     6b4:	0147d793          	srli	a5,a5,0x14
     6b8:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6bc:	00ff2023          	sw	a5,0(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6c0:	00e60633          	add	a2,a2,a4
     6c4:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     6c8:	00567633          	and	a2,a2,t0
     6cc:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6d0:	00cf2623          	sw	a2,12(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6d4:	00e787b3          	add	a5,a5,a4
     6d8:	02d78633          	mul	a2,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     6dc:	0187d793          	srli	a5,a5,0x18
     6e0:	0077f793          	andi	a5,a5,7
     6e4:	00578793          	addi	a5,a5,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6e8:	00ff2c23          	sw	a5,24(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6ec:	00e607b3          	add	a5,a2,a4
     6f0:	02d78633          	mul	a2,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     6f4:	0147d793          	srli	a5,a5,0x14
     6f8:	80078793          	addi	a5,a5,-2048
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     6fc:	00ff2223          	sw	a5,4(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     700:	00e60633          	add	a2,a2,a4
     704:	02d607b3          	mul	a5,a2,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     708:	00567633          	and	a2,a2,t0
     70c:	01f66633          	or	a2,a2,t6
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     710:	00cf2823          	sw	a2,16(t5)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     714:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     718:	0187d613          	srli	a2,a5,0x18
     71c:	00767613          	andi	a2,a2,7
     720:	00560613          	addi	a2,a2,5
            for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     724:	00cf2e23          	sw	a2,28(t5)
            ++qi;
            for (uint32_t k = 0; k < 2U; ++k) {
                fill_i8(min_conv_w[wi++].bytes, KERNEL * 2U * 2U, &rng);
     728:	fc050613          	addi	a2,a0,-64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     72c:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
     730:	00160613          	addi	a2,a2,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     734:	00e787b3          	add	a5,a5,a4
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     738:	0187d813          	srli	a6,a5,0x18
     73c:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     740:	ff060fa3          	sb	a6,-1(a2)
    for (uint32_t i = 0; i < count; ++i)
     744:	fec514e3          	bne	a0,a2,72c <main+0x2d4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     748:	02d78e33          	mul	t3,a5,a3
            for (uint32_t k = 0; k < 2U; ++k) {
     74c:	02438393          	addi	t2,t2,36
     750:	04050513          	addi	a0,a0,64
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     754:	00ee0e33          	add	t3,t3,a4
     758:	02de0333          	mul	t1,t3,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     75c:	014e5e13          	srli	t3,t3,0x14
     760:	800e0e13          	addi	t3,t3,-2048
                fill_qparams(2U, &rng);
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     764:	01c3a023          	sw	t3,0(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     768:	00e30333          	add	t1,t1,a4
     76c:	02d307b3          	mul	a5,t1,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     770:	00537333          	and	t1,t1,t0
     774:	01f36333          	or	t1,t1,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     778:	0063a623          	sw	t1,12(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     77c:	00e787b3          	add	a5,a5,a4
     780:	02d788b3          	mul	a7,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     784:	0187d613          	srli	a2,a5,0x18
     788:	00767613          	andi	a2,a2,7
     78c:	00560613          	addi	a2,a2,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     790:	00c3ac23          	sw	a2,24(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     794:	00e888b3          	add	a7,a7,a4
     798:	02d88833          	mul	a6,a7,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     79c:	0148d893          	srli	a7,a7,0x14
     7a0:	80088893          	addi	a7,a7,-2048
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7a4:	0113a223          	sw	a7,4(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7a8:	00e80833          	add	a6,a6,a4
     7ac:	02d807b3          	mul	a5,a6,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     7b0:	00587833          	and	a6,a6,t0
     7b4:	01f86833          	or	a6,a6,t6
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7b8:	0103a823          	sw	a6,16(t2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     7bc:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     7c0:	0187de93          	srli	t4,a5,0x18
     7c4:	007efe93          	andi	t4,t4,7
     7c8:	005e8e93          	addi	t4,t4,5
                for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     7cc:	01d3ae23          	sw	t4,28(t2)
            for (uint32_t k = 0; k < 2U; ++k) {
     7d0:	01a08663          	beq	ra,s10,7dc <main+0x384>
     7d4:	00100093          	li	ra,1
     7d8:	f51ff06f          	j	728 <main+0x2d0>
     7dc:	002c0c13          	addi	s8,s8,2
        for (uint32_t b = 0; b < 8U; ++b) {
     7e0:	06cf0f13          	addi	t5,t5,108
     7e4:	08058593          	addi	a1,a1,128
     7e8:	ebbc1ae3          	bne	s8,s11,69c <main+0x244>
                ++qi;
            }
        }
        // Head: PreAct + Dense
        fill_qparams(2U, &rng);
     7ec:	03c10513          	addi	a0,sp,60
     7f0:	01c92023          	sw	t3,0(s2)
     7f4:	006a2023          	sw	t1,0(s4)
     7f8:	00c9a023          	sw	a2,0(s3)
     7fc:	01192223          	sw	a7,4(s2)
     800:	010a2223          	sw	a6,4(s4)
     804:	02f12e23          	sw	a5,60(sp)
     808:	01d9a223          	sw	t4,4(s3)
     80c:	ad1ff0ef          	jal	2dc <fill_qparams.constprop.0>
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     810:	00492e03          	lw	t3,4(s2)
     814:	0e01a303          	lw	t1,224(gp) # 800008e0 <q_mult>
     818:	004a2883          	lw	a7,4(s4)
     81c:	0d41a803          	lw	a6,212(gp) # 800008d4 <q_shift>
     820:	0049a703          	lw	a4,4(s3)
     824:	0ec1ae83          	lw	t4,236(gp) # 800008ec <q_bias>
     828:	00001537          	lui	a0,0x1
     82c:	800016b7          	lui	a3,0x80001
     830:	03c12783          	lw	a5,60(sp)
     834:	8f868693          	addi	a3,a3,-1800 # 800008f8 <w_buf>
     838:	c0650513          	addi	a0,a0,-1018 # c06 <main+0x7ae>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     83c:	00196637          	lui	a2,0x196
     840:	3c6ef5b7          	lui	a1,0x3c6ef
        for (uint32_t c = 0; c < 2U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     844:	3dd4a623          	sw	t4,972(s1) # 400003cc <__neorv32_ram_size+0x3fff03cc>
     848:	3dc4a823          	sw	t3,976(s1)
     84c:	3c64ac23          	sw	t1,984(s1)
     850:	3d14ae23          	sw	a7,988(s1)
     854:	3f04a223          	sw	a6,996(s1)
     858:	3ee4a423          	sw	a4,1000(s1)
    for (uint32_t i = 0; i < count; ++i)
     85c:	00a68533          	add	a0,a3,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     860:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
     864:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     868:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     86c:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     870:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     874:	0187d713          	srli	a4,a5,0x18
     878:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
     87c:	fee68fa3          	sb	a4,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
     880:	fea694e3          	bne	a3,a0,868 <main+0x410>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     884:	02c787b3          	mul	a5,a5,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     888:	40000737          	lui	a4,0x40000
     88c:	fff70693          	addi	a3,a4,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     890:	00b787b3          	add	a5,a5,a1
     894:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     898:	0147d793          	srli	a5,a5,0x14
     89c:	80078793          	addi	a5,a5,-2048
     8a0:	00f92023          	sw	a5,0(s2)
        ++qi;
        fill_i8(w_buf.bytes, DENSE_W, &rng);
        fill_qparams(3U, &rng);
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8a4:	3ef4a823          	sw	a5,1008(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8a8:	00b50533          	add	a0,a0,a1
     8ac:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8b0:	00d57533          	and	a0,a0,a3
     8b4:	00e56533          	or	a0,a0,a4
     8b8:	00aa2023          	sw	a0,0(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8bc:	3ea4ae23          	sw	a0,1020(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8c0:	00b787b3          	add	a5,a5,a1
     8c4:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     8c8:	0187d793          	srli	a5,a5,0x18
     8cc:	0077f793          	andi	a5,a5,7
     8d0:	00578793          	addi	a5,a5,5
     8d4:	00f9a023          	sw	a5,0(s3)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8d8:	40f4a423          	sw	a5,1032(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8dc:	00b507b3          	add	a5,a0,a1
     8e0:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     8e4:	0147d793          	srli	a5,a5,0x14
     8e8:	80078793          	addi	a5,a5,-2048
     8ec:	00f92223          	sw	a5,4(s2)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     8f0:	3ef4aa23          	sw	a5,1012(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     8f4:	00b50533          	add	a0,a0,a1
     8f8:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     8fc:	00d57533          	and	a0,a0,a3
     900:	00e56533          	or	a0,a0,a4
     904:	00aa2223          	sw	a0,4(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     908:	40a4a023          	sw	a0,1024(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     90c:	00b787b3          	add	a5,a5,a1
     910:	02c78533          	mul	a0,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     914:	0187d793          	srli	a5,a5,0x18
     918:	0077f793          	andi	a5,a5,7
     91c:	00578793          	addi	a5,a5,5
     920:	00f9a223          	sw	a5,4(s3)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     924:	40f4a623          	sw	a5,1036(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     928:	00b507b3          	add	a5,a0,a1
     92c:	02c78533          	mul	a0,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     930:	0147d793          	srli	a5,a5,0x14
     934:	80078793          	addi	a5,a5,-2048
     938:	00f92423          	sw	a5,8(s2)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     93c:	3ef4ac23          	sw	a5,1016(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     940:	00b50533          	add	a0,a0,a1
     944:	02c507b3          	mul	a5,a0,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     948:	00d57533          	and	a0,a0,a3
     94c:	00e56733          	or	a4,a0,a4
     950:	00ea2423          	sw	a4,8(s4)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     954:	40e4a223          	sw	a4,1028(s1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     958:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     95c:	0187d713          	srli	a4,a5,0x18
     960:	00777713          	andi	a4,a4,7
     964:	00570713          	addi	a4,a4,5
     968:	00e9a423          	sw	a4,8(s3)
    for (uint32_t c = 0; c < ch; ++c) {
     96c:	02f12e23          	sw	a5,60(sp)
        for (uint32_t c = 0; c < 3U; ++c) { min_qparams[qi].bias[c] = q_bias[c]; min_qparams[qi].mult[c] = q_mult[c]; min_qparams[qi].shift[c] = q_shift[c]; }
     970:	40e4a823          	sw	a4,1040(s1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     974:	b0002df3          	csrr	s11,mcycle
    int8_t logits[3];
    uint32_t wi = 0, qi = 0;

    const uint32_t t_start = cycle();
    // Red 1: (2049, 1 -> 2, s=1, ReLU)
    LOAD_MIN_QP(qi, 2U); ++qi;
     978:	0004a603          	lw	a2,0(s1)
     97c:	00c4a583          	lw	a1,12(s1)
     980:	0184a783          	lw	a5,24(s1)
     984:	01c4a703          	lw	a4,28(s1)
     988:	0104a883          	lw	a7,16(s1)
     98c:	0044a303          	lw	t1,4(s1)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     990:	008026b7          	lui	a3,0x802
    LOAD_MIN_QP(qi, 2U); ++qi;
     994:	0eb1a023          	sw	a1,224(gp) # 800008e0 <q_mult>
     998:	0cf1aa23          	sw	a5,212(gp) # 800008d4 <q_shift>
     99c:	00c92023          	sw	a2,0(s2)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     9a0:	f00007b7          	lui	a5,0xf0000
     9a4:	f0868693          	addi	a3,a3,-248 # 801f08 <__neorv32_ram_size+0x7f1f08>
     9a8:	00d7a623          	sw	a3,12(a5) # f000000c <__crt0_stack_top+0x6fff000c>
    LOAD_MIN_QP(qi, 2U); ++qi;
     9ac:	00e9a223          	sw	a4,4(s3)
     9b0:	00692223          	sw	t1,4(s2)
     9b4:	011a2223          	sw	a7,4(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9b8:	f0000837          	lui	a6,0xf0000
     9bc:	40c82023          	sw	a2,1024(a6) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9c0:	000a2603          	lw	a2,0(s4)
     9c4:	f0000537          	lui	a0,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9c8:	f00006b7          	lui	a3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9cc:	44c52023          	sw	a2,1088(a0) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9d0:	0009a603          	lw	a2,0(s3)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9d4:	f00005b7          	lui	a1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9d8:	40e00733          	neg	a4,a4
     9dc:	40c00633          	neg	a2,a2
     9e0:	48c6a023          	sw	a2,1152(a3) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     9e4:	4065a223          	sw	t1,1028(a1) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     9e8:	f0000637          	lui	a2,0xf0000
     9ec:	45162223          	sw	a7,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     9f0:	f00006b7          	lui	a3,0xf0000
     9f4:	48e6a223          	sw	a4,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     9f8:	007f0737          	lui	a4,0x7f0
     9fc:	4ce7a023          	sw	a4,1216(a5)
    __asm__ volatile ("fence" ::: "memory");
     a00:	0ff0000f          	fence
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     a04:	80003737          	lui	a4,0x80003
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
     a08:	0197ae23          	sw	s9,28(a5)
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     a0c:	50870713          	addi	a4,a4,1288 # 80003508 <buf0>
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     a10:	80002cb7          	lui	s9,0x80002
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     a14:	00e7a823          	sw	a4,16(a5)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     a18:	504c8c93          	addi	s9,s9,1284 # 80002504 <buf1>
    regs[REG_LAYER_START] = 0x0fU;
     a1c:	00f00713          	li	a4,15
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     a20:	0197aa23          	sw	s9,20(a5)
    regs[REG_LAYER_START] = 0x0fU;
     a24:	00e7ac23          	sw	a4,24(a5)
     a28:	00004737          	lui	a4,0x4
     a2c:	0080006f          	j	a34 <main+0x5dc>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     a30:	56070263          	beqz	a4,f94 <main+0xb3c>
        status = regs[REG_STATUS];
     a34:	0046a783          	lw	a5,4(a3)
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     a38:	fff70713          	addi	a4,a4,-1 # 3fff <__crt0_copy_data_src_begin+0x1993>
     a3c:	0017f793          	andi	a5,a5,1
     a40:	fe0788e3          	beqz	a5,a30 <main+0x5d8>
    __asm__ volatile ("fence" ::: "memory");
     a44:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     a48:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     a4c:	80001837          	lui	a6,0x80001
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     a50:	1396a023          	sw	s9,288(a3)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     a54:	50080813          	addi	a6,a6,1280 # 80001500 <buf_skip>
    regs[REG_VDMEM_CTRL] = ctrl;
     a58:	000807b7          	lui	a5,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     a5c:	1306a423          	sw	a6,296(a3)
    regs[REG_VDMEM_CTRL] = ctrl;
     a60:	10a78793          	addi	a5,a5,266 # 8010a <__neorv32_ram_size+0x7010a>
     a64:	00001737          	lui	a4,0x1
     a68:	12f6a623          	sw	a5,300(a3)
     a6c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x3a8>
        status = regs[REG_VDMEM_CTRL];
     a70:	f00006b7          	lui	a3,0xf0000
     a74:	0080006f          	j	a7c <main+0x624>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     a78:	00070a63          	beqz	a4,a8c <main+0x634>
        status = regs[REG_VDMEM_CTRL];
     a7c:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     a80:	fff70713          	addi	a4,a4,-1
     a84:	0017f793          	andi	a5,a5,1
     a88:	fe0788e3          	beqz	a5,a78 <main+0x620>
    __asm__ volatile ("fence" ::: "memory");
     a8c:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
    pool_2ch_mmio_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#else
    pool_2ch_dmem_min(regs, p_main, &buf_skip, 2049U, 2U, REG_VEC_PMAX);
#endif
    LOAD_MIN_QP(qi, 2U); ++qi;
     a90:	0244a603          	lw	a2,36(s1)
     a94:	0304a583          	lw	a1,48(s1)
     a98:	03c4a783          	lw	a5,60(s1)
     a9c:	0404a703          	lw	a4,64(s1)
     aa0:	0344a303          	lw	t1,52(s1)
     aa4:	0284ae03          	lw	t3,40(s1)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     aa8:	008026b7          	lui	a3,0x802
    LOAD_MIN_QP(qi, 2U); ++qi;
     aac:	0eb1a023          	sw	a1,224(gp) # 800008e0 <q_mult>
     ab0:	0cf1aa23          	sw	a5,212(gp) # 800008d4 <q_shift>
     ab4:	00c92023          	sw	a2,0(s2)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ab8:	f00007b7          	lui	a5,0xf0000
     abc:	f0968693          	addi	a3,a3,-247 # 801f09 <__neorv32_ram_size+0x7f1f09>
     ac0:	00d7a623          	sw	a3,12(a5) # f000000c <__crt0_stack_top+0x6fff000c>
    LOAD_MIN_QP(qi, 2U); ++qi;
     ac4:	00e9a223          	sw	a4,4(s3)
     ac8:	01c92223          	sw	t3,4(s2)
     acc:	006a2223          	sw	t1,4(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ad0:	f00008b7          	lui	a7,0xf0000
     ad4:	40c8a023          	sw	a2,1024(a7) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ad8:	000a2603          	lw	a2,0(s4)
     adc:	f0000537          	lui	a0,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ae0:	f00006b7          	lui	a3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ae4:	44c52023          	sw	a2,1088(a0) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ae8:	0009a603          	lw	a2,0(s3)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     aec:	f00005b7          	lui	a1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     af0:	40e00733          	neg	a4,a4
     af4:	40c00633          	neg	a2,a2
     af8:	48c6a023          	sw	a2,1152(a3) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     afc:	41c5a223          	sw	t3,1028(a1) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     b00:	f0000637          	lui	a2,0xf0000
     b04:	44662223          	sw	t1,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     b08:	f00006b7          	lui	a3,0xf0000
     b0c:	48e6a223          	sw	a4,1156(a3) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     b10:	007f0737          	lui	a4,0x7f0
     b14:	4ce7a023          	sw	a4,1216(a5)
    __asm__ volatile ("fence" ::: "memory");
     b18:	0ff0000f          	fence
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
     b1c:	80000737          	lui	a4,0x80000
     b20:	45470713          	addi	a4,a4,1108 # 80000454 <min_conv_w.1+0x40>
     b24:	00e7ae23          	sw	a4,28(a5)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     b28:	80003737          	lui	a4,0x80003
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     b2c:	0197a823          	sw	s9,16(a5)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     b30:	50870713          	addi	a4,a4,1288 # 80003508 <buf0>
     b34:	00e7aa23          	sw	a4,20(a5)
    regs[REG_LAYER_START] = 0x0fU;
     b38:	00f00713          	li	a4,15
     b3c:	00e7ac23          	sw	a4,24(a5)
     b40:	00004737          	lui	a4,0x4
     b44:	0080006f          	j	b4c <main+0x6f4>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     b48:	44070e63          	beqz	a4,fa4 <main+0xb4c>
        status = regs[REG_STATUS];
     b4c:	0046a783          	lw	a5,4(a3)
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     b50:	fff70713          	addi	a4,a4,-1 # 3fff <__crt0_copy_data_src_begin+0x1993>
     b54:	0017f793          	andi	a5,a5,1
     b58:	fe0788e3          	beqz	a5,b48 <main+0x6f0>
    __asm__ volatile ("fence" ::: "memory");
     b5c:	0ff0000f          	fence
    conv1d_sw(p_main->bytes, min_conv_w[wi].bytes, p_next->bytes, 2049U, 2U, 2U, 1U, 0);
#else
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 2U, 2U, 1U, 0)) return 1;
#endif
    ++wi;
    LOAD_MIN_QP(qi, 2U); ++qi;
     b60:	0484a603          	lw	a2,72(s1)
     b64:	0544a503          	lw	a0,84(s1)
     b68:	0604a583          	lw	a1,96(s1)
     b6c:	0644a783          	lw	a5,100(s1)
     b70:	0584a303          	lw	t1,88(s1)
     b74:	04c4ae03          	lw	t3,76(s1)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     b78:	00802737          	lui	a4,0x802
    LOAD_MIN_QP(qi, 2U); ++qi;
     b7c:	0ea1a023          	sw	a0,224(gp) # 800008e0 <q_mult>
     b80:	0cb1aa23          	sw	a1,212(gp) # 800008d4 <q_shift>
     b84:	00c92023          	sw	a2,0(s2)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     b88:	f4970713          	addi	a4,a4,-183 # 801f49 <__neorv32_ram_size+0x7f1f49>
     b8c:	00e6a623          	sw	a4,12(a3)
    LOAD_MIN_QP(qi, 2U); ++qi;
     b90:	00f9a223          	sw	a5,4(s3)
     b94:	01c92223          	sw	t3,4(s2)
     b98:	006a2223          	sw	t1,4(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     b9c:	f00008b7          	lui	a7,0xf0000
     ba0:	40c8a023          	sw	a2,1024(a7) # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     ba4:	000a2603          	lw	a2,0(s4)
     ba8:	f0000537          	lui	a0,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bac:	f0000737          	lui	a4,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     bb0:	44c52023          	sw	a2,1088(a0) # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bb4:	0009a603          	lw	a2,0(s3)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     bb8:	f00005b7          	lui	a1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bbc:	40f007b3          	neg	a5,a5
     bc0:	40c00633          	neg	a2,a2
     bc4:	48c72023          	sw	a2,1152(a4) # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     bc8:	41c5a223          	sw	t3,1028(a1) # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     bcc:	f0000637          	lui	a2,0xf0000
     bd0:	44662223          	sw	t1,1092(a2) # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     bd4:	f0000737          	lui	a4,0xf0000
     bd8:	48f72223          	sw	a5,1156(a4) # f0000484 <__crt0_stack_top+0x6fff0484>
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     bdc:	007f87b7          	lui	a5,0x7f8
     be0:	4cf6a023          	sw	a5,1216(a3)
    __asm__ volatile ("fence" ::: "memory");
     be4:	0ff0000f          	fence
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
     be8:	c9418793          	addi	a5,gp,-876 # 80000494 <min_conv_w.1+0x80>
     bec:	00f6ae23          	sw	a5,28(a3)
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     bf0:	800037b7          	lui	a5,0x80003
     bf4:	50878793          	addi	a5,a5,1288 # 80003508 <buf0>
     bf8:	00f6a823          	sw	a5,16(a3)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     bfc:	0196aa23          	sw	s9,20(a3)
    regs[REG_LAYER_START] = 0x0fU;
     c00:	00f00793          	li	a5,15
     c04:	00f6ac23          	sw	a5,24(a3)
     c08:	00004737          	lui	a4,0x4
        status = regs[REG_STATUS];
     c0c:	f00006b7          	lui	a3,0xf0000
     c10:	0080006f          	j	c18 <main+0x7c0>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     c14:	38070863          	beqz	a4,fa4 <main+0xb4c>
        status = regs[REG_STATUS];
     c18:	0046a783          	lw	a5,4(a3) # f0000004 <__crt0_stack_top+0x6fff0004>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     c1c:	fff70713          	addi	a4,a4,-1 # 3fff <__crt0_copy_data_src_begin+0x1993>
     c20:	0017f793          	andi	a5,a5,1
     c24:	fe0788e3          	beqz	a5,c14 <main+0x7bc>
    __asm__ volatile ("fence" ::: "memory");
     c28:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     c2c:	0ff0000f          	fence
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     c30:	80003737          	lui	a4,0x80003
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     c34:	1396a023          	sw	s9,288(a3)
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     c38:	1306a223          	sw	a6,292(a3)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     c3c:	50870713          	addi	a4,a4,1288 # 80003508 <buf0>
    regs[REG_VDMEM_CTRL] = ctrl;
     c40:	000807b7          	lui	a5,0x80
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     c44:	12e6a423          	sw	a4,296(a3)
    regs[REG_VDMEM_CTRL] = ctrl;
     c48:	20178793          	addi	a5,a5,513 # 80201 <__neorv32_ram_size+0x70201>
     c4c:	00001737          	lui	a4,0x1
     c50:	12f6a623          	sw	a5,300(a3)
     c54:	80070713          	addi	a4,a4,-2048 # 800 <main+0x3a8>
        status = regs[REG_VDMEM_CTRL];
     c58:	f00006b7          	lui	a3,0xf0000
     c5c:	0080006f          	j	c64 <main+0x80c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     c60:	00070a63          	beqz	a4,c74 <main+0x81c>
        status = regs[REG_VDMEM_CTRL];
     c64:	12c6a783          	lw	a5,300(a3) # f000012c <__crt0_stack_top+0x6fff012c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     c68:	fff70713          	addi	a4,a4,-1
     c6c:	0017f793          	andi	a5,a5,1
     c70:	fe0788e3          	beqz	a5,c60 <main+0x808>
    __asm__ volatile ("fence" ::: "memory");
     c74:	0ff0000f          	fence
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     c78:	00001537          	lui	a0,0x1
     c7c:	d1418693          	addi	a3,gp,-748 # 80000514 <min_conv_w.1+0x100>
    __asm__ volatile ("fence" ::: "memory");
     c80:	800037b7          	lui	a5,0x80003
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c84:	f0000fb7          	lui	t6,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c88:	f0000f37          	lui	t5,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c8c:	f0000eb7          	lui	t4,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     c90:	f0000e37          	lui	t3,0xf0000
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     c94:	f0000337          	lui	t1,0xf0000
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     c98:	f00008b7          	lui	a7,0xf0000
    __asm__ volatile ("fence" ::: "memory");
     c9c:	50878793          	addi	a5,a5,1288 # 80003508 <buf0>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     ca0:	f0950513          	addi	a0,a0,-247 # f09 <main+0xab1>
     ca4:	03b12623          	sw	s11,44(sp)
    __asm__ volatile ("fence" ::: "memory");
     ca8:	40100d13          	li	s10,1025
     cac:	00300293          	li	t0,3
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     cb0:	00800713          	li	a4,8
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     cb4:	f0000c37          	lui	s8,0xf0000
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     cb8:	400f8f93          	addi	t6,t6,1024 # f0000400 <__crt0_stack_top+0x6fff0400>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     cbc:	440f0f13          	addi	t5,t5,1088 # f0000440 <__crt0_stack_top+0x6fff0440>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     cc0:	480e8e93          	addi	t4,t4,1152 # f0000480 <__crt0_stack_top+0x6fff0480>
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     cc4:	404e0e13          	addi	t3,t3,1028 # f0000404 <__crt0_stack_top+0x6fff0404>
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     cc8:	44430313          	addi	t1,t1,1092 # f0000444 <__crt0_stack_top+0x6fff0444>
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ccc:	48488893          	addi	a7,a7,1156 # f0000484 <__crt0_stack_top+0x6fff0484>
     cd0:	00078d93          	mv	s11,a5
     cd4:	02a12423          	sw	a0,40(sp)
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     cd8:	008d1793          	slli	a5,s10,0x8
     cdc:	00e7e7b3          	or	a5,a5,a4
     ce0:	0027e713          	ori	a4,a5,2
    __asm__ volatile ("fence" ::: "memory");
     ce4:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     ce8:	13bc2023          	sw	s11,288(s8) # f0000120 <__crt0_stack_top+0x6fff0120>
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     cec:	130c2423          	sw	a6,296(s8)
    regs[REG_VDMEM_CTRL] = ctrl;
     cf0:	00001637          	lui	a2,0x1
     cf4:	12ec2623          	sw	a4,300(s8)
     cf8:	80060613          	addi	a2,a2,-2048 # 800 <main+0x3a8>
     cfc:	0080006f          	j	d04 <main+0x8ac>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d00:	00060a63          	beqz	a2,d14 <main+0x8bc>
        status = regs[REG_VDMEM_CTRL];
     d04:	12cc2703          	lw	a4,300(s8)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     d08:	fff60613          	addi	a2,a2,-1
     d0c:	00177713          	andi	a4,a4,1
     d10:	fe0708e3          	beqz	a4,d00 <main+0x8a8>
    __asm__ volatile ("fence" ::: "memory");
     d14:	02512223          	sw	t0,36(sp)
     d18:	02d12023          	sw	a3,32(sp)
     d1c:	00f12e23          	sw	a5,28(sp)
     d20:	01f12c23          	sw	t6,24(sp)
     d24:	01e12a23          	sw	t5,20(sp)
     d28:	01d12823          	sw	t4,16(sp)
     d2c:	01c12623          	sw	t3,12(sp)
     d30:	00612423          	sw	t1,8(sp)
     d34:	01112223          	sw	a7,4(sp)
     d38:	0ff0000f          	fence
#elif AFIB_VEC_ACCEL == 1
        pool_2ch_mmio_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#else
        pool_2ch_dmem_min(regs, p_main, &buf_skip, cur_len, ds, REG_VEC_PMAX);
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     d3c:	06c42703          	lw	a4,108(s0)
     d40:	07042383          	lw	t2,112(s0)
     d44:	07842083          	lw	ra,120(s0)
     d48:	0ee1a623          	sw	a4,236(gp) # 800008ec <q_bias>
     d4c:	00792223          	sw	t2,4(s2)
     d50:	0e11a023          	sw	ra,224(gp) # 800008e0 <q_mult>
     d54:	07c42783          	lw	a5,124(s0)
#if defined(AFIB_C_PURE) || (AFIB_VEC_ACCEL == 0)
        preact_relu(p_main->bytes, p_next->bytes, cur_len, 2U);
#elif AFIB_VEC_ACCEL == 1
        preact_relu_mmio_min(regs, p_main, p_next, cur_len, 2U);
#else
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     d58:	000d0613          	mv	a2,s10
     d5c:	000d8513          	mv	a0,s11
        LOAD_MIN_QP(qi, 2U); ++qi;
     d60:	00fa2223          	sw	a5,4(s4)
     d64:	08442783          	lw	a5,132(s0)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     d68:	000c8593          	mv	a1,s9
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     d6c:	00cd1d13          	slli	s10,s10,0xc
        LOAD_MIN_QP(qi, 2U); ++qi;
     d70:	0cf1aa23          	sw	a5,212(gp) # 800008d4 <q_shift>
     d74:	08842783          	lw	a5,136(s0)
     d78:	00f9a223          	sw	a5,4(s3)
        preact_relu_dmem_min(regs, p_main, p_next, cur_len, 2U);
     d7c:	e38ff0ef          	jal	3b4 <preact_relu_dmem_min.constprop.0.isra.0>
#endif
        LOAD_MIN_QP(qi, 2U); ++qi;
     d80:	09c42783          	lw	a5,156(s0)
     d84:	09042383          	lw	t2,144(s0)
     d88:	0ac42703          	lw	a4,172(s0)
     d8c:	0a042603          	lw	a2,160(s0)
     d90:	09442503          	lw	a0,148(s0)
     d94:	0ef1a023          	sw	a5,224(gp) # 800008e0 <q_mult>
     d98:	0a842783          	lw	a5,168(s0)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     d9c:	01812f83          	lw	t6,24(sp)
        LOAD_MIN_QP(qi, 2U); ++qi;
     da0:	00792023          	sw	t2,0(s2)
     da4:	0cf1aa23          	sw	a5,212(gp) # 800008d4 <q_shift>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     da8:	02812783          	lw	a5,40(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     dac:	01412f03          	lw	t5,20(sp)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     db0:	01012e83          	lw	t4,16(sp)
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     db4:	00fd6d33          	or	s10,s10,a5
     db8:	01ac2623          	sw	s10,12(s8)
        LOAD_MIN_QP(qi, 2U); ++qi;
     dbc:	00e9a223          	sw	a4,4(s3)
     dc0:	00a92223          	sw	a0,4(s2)
     dc4:	00ca2223          	sw	a2,4(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     dc8:	007fa023          	sw	t2,0(t6)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     dcc:	000a2383          	lw	t2,0(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     dd0:	00c12e03          	lw	t3,12(sp)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     dd4:	00812303          	lw	t1,8(sp)
     dd8:	007f2023          	sw	t2,0(t5)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     ddc:	0009a383          	lw	t2,0(s3)
     de0:	00412883          	lw	a7,4(sp)
     de4:	40e00733          	neg	a4,a4
     de8:	407003b3          	neg	t2,t2
     dec:	007ea023          	sw	t2,0(t4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     df0:	00ae2023          	sw	a0,0(t3)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     df4:	00c32023          	sw	a2,0(t1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     df8:	00e8a023          	sw	a4,0(a7)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     dfc:	007f0737          	lui	a4,0x7f0
     e00:	4cec2023          	sw	a4,1216(s8)
    __asm__ volatile ("fence" ::: "memory");
     e04:	0ff0000f          	fence
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
     e08:	02012683          	lw	a3,32(sp)
    regs[REG_LAYER_START] = 0x0fU;
     e0c:	02412283          	lw	t0,36(sp)
     e10:	01c12783          	lw	a5,28(sp)
     e14:	fc068713          	addi	a4,a3,-64
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
     e18:	00ec2e23          	sw	a4,28(s8)
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     e1c:	019c2823          	sw	s9,16(s8)
    regs[REG_LAYER_START] = 0x0fU;
     e20:	00f00713          	li	a4,15
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     e24:	01bc2a23          	sw	s11,20(s8)
    regs[REG_LAYER_START] = 0x0fU;
     e28:	00ec2c23          	sw	a4,24(s8)
     e2c:	80001737          	lui	a4,0x80001
     e30:	00004637          	lui	a2,0x4
     e34:	50070813          	addi	a6,a4,1280 # 80001500 <buf_skip>
     e38:	0080006f          	j	e40 <main+0x9e8>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     e3c:	16060463          	beqz	a2,fa4 <main+0xb4c>
        status = regs[REG_STATUS];
     e40:	004c2703          	lw	a4,4(s8)
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     e44:	fff60613          	addi	a2,a2,-1 # 3fff <__crt0_copy_data_src_begin+0x1993>
     e48:	00177713          	andi	a4,a4,1
     e4c:	fe0708e3          	beqz	a4,e3c <main+0x9e4>
    __asm__ volatile ("fence" ::: "memory");
     e50:	0ff0000f          	fence
        conv1d_sw(p_next->bytes, min_conv_w[wi].bytes, p_main->bytes, cur_len, 2U, 2U, 1U, 0);
#else
        if (conv1d_hw_min(regs, p_next, min_conv_w[wi].words, p_main, cur_len, 2U, 2U, 1U, 0)) return 1;
#endif
        ++wi;
        LOAD_MIN_QP(qi, 2U); ++qi;
     e54:	0c042583          	lw	a1,192(s0)
     e58:	0b442383          	lw	t2,180(s0)
     e5c:	0d042703          	lw	a4,208(s0)
     e60:	0c442603          	lw	a2,196(s0)
     e64:	0b842503          	lw	a0,184(s0)
     e68:	0eb1a023          	sw	a1,224(gp) # 800008e0 <q_mult>
     e6c:	0cc42583          	lw	a1,204(s0)
     e70:	00792023          	sw	t2,0(s2)
     e74:	00328293          	addi	t0,t0,3
     e78:	0cb1aa23          	sw	a1,212(gp) # 800008d4 <q_shift>
    regs[REG_SHAPE] = cin_l2 | (1U << 3) | ((stride == 2U) << 6) | ((KERNEL - 1U) << 8) | (len_in << 12);
     e7c:	01ac2623          	sw	s10,12(s8)
        LOAD_MIN_QP(qi, 2U); ++qi;
     e80:	00e9a223          	sw	a4,4(s3)
     e84:	00a92223          	sw	a0,4(s2)
     e88:	00ca2223          	sw	a2,4(s4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     e8c:	007fa023          	sw	t2,0(t6)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e90:	000a2383          	lw	t2,0(s4)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e94:	40e00733          	neg	a4,a4
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     e98:	007f2023          	sw	t2,0(t5)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     e9c:	0009a383          	lw	t2,0(s3)
     ea0:	407003b3          	neg	t2,t2
     ea4:	007ea023          	sw	t2,0(t4)
        regs[REG_QBIAS + c] = (uint32_t)q_bias[c];
     ea8:	00ae2023          	sw	a0,0(t3)
        regs[REG_QMULT + c] = (uint32_t)q_mult[c];
     eac:	00c32023          	sw	a2,0(t1)
        regs[REG_QSHIFT + c] = (uint32_t)(-(int32_t)q_shift[c]);
     eb0:	00e8a023          	sw	a4,0(a7)
    regs[REG_QGLOB] = (uint32_t)(uint8_t)0 | ((uint32_t)(uint8_t)(int8_t)clamp_min << 8) | (UINT32_C(127) << 16);
     eb4:	007f8737          	lui	a4,0x7f8
     eb8:	4cec2023          	sw	a4,1216(s8)
    __asm__ volatile ("fence" ::: "memory");
     ebc:	0ff0000f          	fence
    regs[REG_SPAD_W] = (uint32_t)(uintptr_t)w;
     ec0:	00dc2e23          	sw	a3,28(s8)
    regs[REG_SPAD_IN] = (uint32_t)(uintptr_t)in;
     ec4:	01bc2823          	sw	s11,16(s8)
    regs[REG_SPAD_OUT] = (uint32_t)(uintptr_t)out;
     ec8:	019c2a23          	sw	s9,20(s8)
    regs[REG_LAYER_START] = 0x0fU;
     ecc:	00f00713          	li	a4,15
     ed0:	00ec2c23          	sw	a4,24(s8)
     ed4:	00004637          	lui	a2,0x4
     ed8:	0080006f          	j	ee0 <main+0xa88>
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     edc:	0c060463          	beqz	a2,fa4 <main+0xb4c>
        status = regs[REG_STATUS];
     ee0:	004c2703          	lw	a4,4(s8)
    } while ((status & 1U) == 0U && polls < MAX_LAYER_POLLS);
     ee4:	fff60613          	addi	a2,a2,-1 # 3fff <__crt0_copy_data_src_begin+0x1993>
     ee8:	00177713          	andi	a4,a4,1
     eec:	fe0708e3          	beqz	a4,edc <main+0xa84>
    __asm__ volatile ("fence" ::: "memory");
     ef0:	0ff0000f          	fence
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     ef4:	0037e793          	ori	a5,a5,3
    __asm__ volatile ("fence" ::: "memory");
     ef8:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     efc:	139c2023          	sw	s9,288(s8)
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     f00:	13bc2423          	sw	s11,296(s8)
    regs[REG_VDMEM_CTRL] = ctrl;
     f04:	00001737          	lui	a4,0x1
     f08:	12fc2623          	sw	a5,300(s8)
     f0c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x3a8>
     f10:	0080006f          	j	f18 <main+0xac0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f14:	00070a63          	beqz	a4,f28 <main+0xad0>
        status = regs[REG_VDMEM_CTRL];
     f18:	12cc2783          	lw	a5,300(s8)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f1c:	fff70713          	addi	a4,a4,-1
     f20:	0017f793          	andi	a5,a5,1
     f24:	fe0788e3          	beqz	a5,f14 <main+0xabc>
    __asm__ volatile ("fence" ::: "memory");
     f28:	0ff0000f          	fence
    __asm__ volatile ("fence" ::: "memory");
     f2c:	0ff0000f          	fence
    regs[REG_VDMEM_SRC_A] = (uint32_t)(uintptr_t)src_a;
     f30:	13bc2023          	sw	s11,288(s8)
        regs[REG_VDMEM_SRC_B] = (uint32_t)(uintptr_t)src_b;
     f34:	130c2223          	sw	a6,292(s8)
    regs[REG_VDMEM_CTRL] = ctrl;
     f38:	000407b7          	lui	a5,0x40
    regs[REG_VDMEM_DST] = (uint32_t)(uintptr_t)dst;
     f3c:	139c2423          	sw	s9,296(s8)
    regs[REG_VDMEM_CTRL] = ctrl;
     f40:	20178793          	addi	a5,a5,513 # 40201 <__neorv32_ram_size+0x30201>
     f44:	00001737          	lui	a4,0x1
     f48:	12fc2623          	sw	a5,300(s8)
     f4c:	80070713          	addi	a4,a4,-2048 # 800 <main+0x3a8>
     f50:	0080006f          	j	f58 <main+0xb00>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f54:	00070a63          	beqz	a4,f68 <main+0xb10>
        status = regs[REG_VDMEM_CTRL];
     f58:	12cc2783          	lw	a5,300(s8)
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     f5c:	fff70713          	addi	a4,a4,-1
     f60:	0017f793          	andi	a5,a5,1
     f64:	fe0788e3          	beqz	a5,f54 <main+0xafc>
    __asm__ volatile ("fence" ::: "memory");
     f68:	0ff0000f          	fence
    for (uint32_t b = 0; b < 8U; ++b) {
     f6c:	01b00793          	li	a5,27
     f70:	06c40413          	addi	s0,s0,108
     f74:	08068693          	addi	a3,a3,128
    return vdmem_exec_min(regs, in, 0, out, op | ((stride == 2U) << 3) | (len_in << 8));
     f78:	00000713          	li	a4,0
     f7c:	20100d13          	li	s10,513
    for (uint32_t b = 0; b < 8U; ++b) {
     f80:	06f28263          	beq	t0,a5,fe4 <main+0xb8c>
     f84:	000d8793          	mv	a5,s11
     f88:	000c8d93          	mv	s11,s9
     f8c:	00078c93          	mv	s9,a5
     f90:	d49ff06f          	j	cd8 <main+0x880>
    if (conv1d_hw_min(regs, p_main, min_conv_w[wi].words, p_next, 2049U, 1U, 2U, 1U, 0)) { LOG("AFIB_MIN_ERROR,RED1\n"); return 1; }
     f94:	000025b7          	lui	a1,0x2
     f98:	11c58593          	addi	a1,a1,284 # 211c <__fini_array_end+0x50>
     f9c:	fff50537          	lui	a0,0xfff50
     fa0:	064010ef          	jal	2004 <neorv32_uart_printf>
     fa4:	00100513          	li	a0,1
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     fa8:	07c12083          	lw	ra,124(sp)
     fac:	07812403          	lw	s0,120(sp)
     fb0:	07412483          	lw	s1,116(sp)
     fb4:	07012903          	lw	s2,112(sp)
     fb8:	06c12983          	lw	s3,108(sp)
     fbc:	06812a03          	lw	s4,104(sp)
     fc0:	06412a83          	lw	s5,100(sp)
     fc4:	06012b03          	lw	s6,96(sp)
     fc8:	05c12b83          	lw	s7,92(sp)
     fcc:	05812c03          	lw	s8,88(sp)
     fd0:	05412c83          	lw	s9,84(sp)
     fd4:	05012d03          	lw	s10,80(sp)
     fd8:	04c12d83          	lw	s11,76(sp)
     fdc:	08010113          	addi	sp,sp,128
     fe0:	00008067          	ret
    LOAD_MIN_QP(qi, 2U); ++qi;
     fe4:	3d04a303          	lw	t1,976(s1)
     fe8:	3d84a883          	lw	a7,984(s1)
     fec:	3dc4a803          	lw	a6,988(s1)
     ff0:	3e44a683          	lw	a3,996(s1)
     ff4:	3e84a703          	lw	a4,1000(s1)
     ff8:	3cc4ae03          	lw	t3,972(s1)
     ffc:	000d8793          	mv	a5,s11
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    1000:	00078593          	mv	a1,a5
    1004:	000c8513          	mv	a0,s9
    1008:	20100613          	li	a2,513
    100c:	00f12223          	sw	a5,4(sp)
    LOAD_MIN_QP(qi, 2U); ++qi;
    1010:	0fc1a623          	sw	t3,236(gp) # 800008ec <q_bias>
    1014:	00692223          	sw	t1,4(s2)
    1018:	0f11a023          	sw	a7,224(gp) # 800008e0 <q_mult>
    101c:	010a2223          	sw	a6,4(s4)
    1020:	0cd1aa23          	sw	a3,212(gp) # 800008d4 <q_shift>
    1024:	00e9a223          	sw	a4,4(s3)
    1028:	02c12d83          	lw	s11,44(sp)
    preact_relu_dmem_min(regs, p_main, p_next, 513U, 2U);
    102c:	b88ff0ef          	jal	3b4 <preact_relu_dmem_min.constprop.0.isra.0>
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
    1030:	00412783          	lw	a5,4(sp)
    LOAD_MIN_QP(qi, 3U); ++qi;
    1034:	3f04af03          	lw	t5,1008(s1)
    1038:	3f44ae83          	lw	t4,1012(s1)
    103c:	3f84ae03          	lw	t3,1016(s1)
    1040:	3fc4a303          	lw	t1,1020(s1)
    1044:	4004a883          	lw	a7,1024(s1)
    1048:	4044a803          	lw	a6,1028(s1)
    104c:	4084a603          	lw	a2,1032(s1)
    1050:	40c4a683          	lw	a3,1036(s1)
    1054:	4104a703          	lw	a4,1040(s1)
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
    1058:	03410593          	addi	a1,sp,52
    105c:	00078513          	mv	a0,a5
    LOAD_MIN_QP(qi, 3U); ++qi;
    1060:	01e92023          	sw	t5,0(s2)
    1064:	01d92223          	sw	t4,4(s2)
    1068:	01c92423          	sw	t3,8(s2)
    106c:	006a2023          	sw	t1,0(s4)
    1070:	011a2223          	sw	a7,4(s4)
    1074:	010a2423          	sw	a6,8(s4)
    1078:	00c9a023          	sw	a2,0(s3)
    107c:	00d9a223          	sw	a3,4(s3)
    1080:	00e9a423          	sw	a4,8(s3)
    dense_3(p_next->bytes, w_buf.bytes, logits, 1026U);
    1084:	93cff0ef          	jal	1c0 <dense_3.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1088:	b00024f3          	csrr	s1,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    108c:	03414703          	lbu	a4,52(sp)
    1090:	811ca6b7          	lui	a3,0x811ca
    1094:	dc568693          	addi	a3,a3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    1098:	01000437          	lui	s0,0x1000
    109c:	19340413          	addi	s0,s0,403 # 1000193 <__neorv32_ram_size+0xff0193>
    10a0:	00d74733          	xor	a4,a4,a3
    10a4:	02870733          	mul	a4,a4,s0
    10a8:	03514683          	lbu	a3,53(sp)
    10ac:	03614903          	lbu	s2,54(sp)
    const uint32_t total_cycles = t_end - t_start;
    10b0:	41b484b3          	sub	s1,s1,s11
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    10b4:	00d74733          	xor	a4,a4,a3
    10b8:	02870733          	mul	a4,a4,s0
    10bc:	00e94933          	xor	s2,s2,a4
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    10c0:	b00029f3          	csrr	s3,mcycle
    dense_3(p_next->bytes, w_buf.bytes, dense_ref, 1026U);
    10c4:	00412783          	lw	a5,4(sp)
    10c8:	03810593          	addi	a1,sp,56
    10cc:	00078513          	mv	a0,a5
    10d0:	8f0ff0ef          	jal	1c0 <dense_3.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    10d4:	b0002673          	csrr	a2,mcycle
    LOG("AFIB_DENSE_COMPARE,%u,0,0,0\n", dense_sw_cycles);
    10d8:	000025b7          	lui	a1,0x2
    10dc:	41360633          	sub	a2,a2,s3
    10e0:	0cc58593          	addi	a1,a1,204 # 20cc <__fini_array_end>
    10e4:	fff50537          	lui	a0,0xfff50
    10e8:	71d000ef          	jal	2004 <neorv32_uart_printf>
    LOG("AFIB_MIN_RESULT,%u,%d,%d,%d,%u\n",
    10ec:	02890833          	mul	a6,s2,s0
    10f0:	03610783          	lb	a5,54(sp)
    10f4:	03510703          	lb	a4,53(sp)
    10f8:	03410683          	lb	a3,52(sp)
    10fc:	000025b7          	lui	a1,0x2
    1100:	00048613          	mv	a2,s1
    1104:	0ec58593          	addi	a1,a1,236 # 20ec <__fini_array_end+0x20>
    1108:	fff50537          	lui	a0,0xfff50
    110c:	6f9000ef          	jal	2004 <neorv32_uart_printf>
    LOG("END_AFIB_MIN\n");
    1110:	000025b7          	lui	a1,0x2
    1114:	fff50537          	lui	a0,0xfff50
    1118:	10c58593          	addi	a1,a1,268 # 210c <__fini_array_end+0x40>
    111c:	6e9000ef          	jal	2004 <neorv32_uart_printf>
    return 0;
    1120:	00000513          	li	a0,0
    1124:	e85ff06f          	j	fa8 <main+0xb50>

00001128 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1128:	000027b7          	lui	a5,0x2
    112c:	13478793          	addi	a5,a5,308 # 2134 <__fini_array_end+0x68>
    1130:	0047a683          	lw	a3,4(a5)
    1134:	0087a703          	lw	a4,8(a5)
    1138:	0007a803          	lw	a6,0(a5)
    113c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1140:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1144:	00d12823          	sw	a3,16(sp)
    1148:	00e12a23          	sw	a4,20(sp)
    114c:	00f12c23          	sw	a5,24(sp)
    1150:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1154:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1158:	ffe60693          	addi	a3,a2,-2
    115c:	00e00793          	li	a5,14
    tmp[i] = 0;
    1160:	02012023          	sw	zero,32(sp)
    1164:	02012223          	sw	zero,36(sp)
    1168:	02012423          	sw	zero,40(sp)
    116c:	02012623          	sw	zero,44(sp)
    1170:	02012823          	sw	zero,48(sp)
    1174:	02012a23          	sw	zero,52(sp)
    1178:	02012c23          	sw	zero,56(sp)
    117c:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
    1180:	03f10713          	addi	a4,sp,63
    1184:	04d7e463          	bltu	a5,a3,11cc <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1188:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    118c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1190:	00058693          	mv	a3,a1
    1194:	04078793          	addi	a5,a5,64
    1198:	002787b3          	add	a5,a5,sp
    119c:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
    11a0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    11a4:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    11a8:	fec6f0e3          	bgeu	a3,a2,1188 <neorv32_aux_itoa+0x60>
    11ac:	01c10793          	addi	a5,sp,28
    11b0:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    11b4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    11b8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    11bc:	00070663          	beqz	a4,11c8 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
    11c0:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
      buffer++;
    11c4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    11c8:	fef696e3          	bne	a3,a5,11b4 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
    11cc:	00050023          	sb	zero,0(a0)
}
    11d0:	04010113          	addi	sp,sp,64
    11d4:	00008067          	ret

000011d8 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    11d8:	34011073          	csrw	mscratch,sp
    11dc:	f8010113          	addi	sp,sp,-128
    11e0:	00112223          	sw	ra,4(sp)
    11e4:	340110f3          	csrrw	ra,mscratch,sp
    11e8:	00112423          	sw	ra,8(sp)
    11ec:	00312623          	sw	gp,12(sp)
    11f0:	00412823          	sw	tp,16(sp)
    11f4:	00512a23          	sw	t0,20(sp)
    11f8:	00612c23          	sw	t1,24(sp)
    11fc:	00712e23          	sw	t2,28(sp)
    1200:	02812023          	sw	s0,32(sp)
    1204:	02912223          	sw	s1,36(sp)
    1208:	02a12423          	sw	a0,40(sp)
    120c:	02b12623          	sw	a1,44(sp)
    1210:	02c12823          	sw	a2,48(sp)
    1214:	02d12a23          	sw	a3,52(sp)
    1218:	02e12c23          	sw	a4,56(sp)
    121c:	02f12e23          	sw	a5,60(sp)
    1220:	05012023          	sw	a6,64(sp)
    1224:	05112223          	sw	a7,68(sp)
    1228:	05212423          	sw	s2,72(sp)
    122c:	05312623          	sw	s3,76(sp)
    1230:	05412823          	sw	s4,80(sp)
    1234:	05512a23          	sw	s5,84(sp)
    1238:	05612c23          	sw	s6,88(sp)
    123c:	05712e23          	sw	s7,92(sp)
    1240:	07812023          	sw	s8,96(sp)
    1244:	07912223          	sw	s9,100(sp)
    1248:	07a12423          	sw	s10,104(sp)
    124c:	07b12623          	sw	s11,108(sp)
    1250:	07c12823          	sw	t3,112(sp)
    1254:	07d12a23          	sw	t4,116(sp)
    1258:	07e12c23          	sw	t5,120(sp)
    125c:	07f12e23          	sw	t6,124(sp)
    1260:	34202573          	csrr	a0,mcause
    1264:	01855593          	srli	a1,a0,0x18
    1268:	01f57613          	andi	a2,a0,31
    126c:	00261613          	slli	a2,a2,0x2
    1270:	00b60633          	add	a2,a2,a1
    1274:	80003517          	auipc	a0,0x80003
    1278:	29850513          	addi	a0,a0,664 # 8000450c <__neorv32_rte_vector_lut>
    127c:	00a60633          	add	a2,a2,a0
    1280:	00062603          	lw	a2,0(a2)
    1284:	000600e7          	jalr	a2
    1288:	34202573          	csrr	a0,mcause
    128c:	00054c63          	bltz	a0,12a4 <__neorv32_rte_core+0xcc>
    1290:	00100593          	li	a1,1
    1294:	00b50863          	beq	a0,a1,12a4 <__neorv32_rte_core+0xcc>
    1298:	341025f3          	csrr	a1,mepc
    129c:	00458513          	addi	a0,a1,4
    12a0:	34151073          	csrw	mepc,a0
    12a4:	00412083          	lw	ra,4(sp)
    12a8:	00c12183          	lw	gp,12(sp)
    12ac:	01012203          	lw	tp,16(sp)
    12b0:	01412283          	lw	t0,20(sp)
    12b4:	01812303          	lw	t1,24(sp)
    12b8:	01c12383          	lw	t2,28(sp)
    12bc:	02012403          	lw	s0,32(sp)
    12c0:	02412483          	lw	s1,36(sp)
    12c4:	02812503          	lw	a0,40(sp)
    12c8:	02c12583          	lw	a1,44(sp)
    12cc:	03012603          	lw	a2,48(sp)
    12d0:	03412683          	lw	a3,52(sp)
    12d4:	03812703          	lw	a4,56(sp)
    12d8:	03c12783          	lw	a5,60(sp)
    12dc:	04012803          	lw	a6,64(sp)
    12e0:	04412883          	lw	a7,68(sp)
    12e4:	04812903          	lw	s2,72(sp)
    12e8:	04c12983          	lw	s3,76(sp)
    12ec:	05012a03          	lw	s4,80(sp)
    12f0:	05412a83          	lw	s5,84(sp)
    12f4:	05812b03          	lw	s6,88(sp)
    12f8:	05c12b83          	lw	s7,92(sp)
    12fc:	06012c03          	lw	s8,96(sp)
    1300:	06412c83          	lw	s9,100(sp)
    1304:	06812d03          	lw	s10,104(sp)
    1308:	06c12d83          	lw	s11,108(sp)
    130c:	07012e03          	lw	t3,112(sp)
    1310:	07412e83          	lw	t4,116(sp)
    1314:	07812f03          	lw	t5,120(sp)
    1318:	07c12f83          	lw	t6,124(sp)
    131c:	00812103          	lw	sp,8(sp)
    1320:	30200073          	mret

00001324 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1324:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1328:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    132c:	02112e23          	sw	ra,60(sp)
    1330:	02912a23          	sw	s1,52(sp)
    1334:	03212823          	sw	s2,48(sp)
    1338:	03312623          	sw	s3,44(sp)
    133c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1340:	00d000ef          	jal	1b4c <neorv32_uart_available>
    1344:	0c051463          	bnez	a0,140c <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1348:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    134c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1350:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1354:	08078e63          	beqz	a5,13f0 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1358:	7f4000ef          	jal	1b4c <neorv32_uart_available>
    135c:	0c051263          	bnez	a0,1420 <__neorv32_rte_panic+0xfc>
    1360:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1364:	00b7d713          	srli	a4,a5,0xb
    1368:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    136c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1370:	04070263          	beqz	a4,13b4 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1374:	7d8000ef          	jal	1b4c <neorv32_uart_available>
    1378:	0a051e63          	bnez	a0,1434 <__neorv32_rte_panic+0x110>
    137c:	34202973          	csrr	s2,mcause
  switch (cause) {
    1380:	00b00793          	li	a5,11
    1384:	0527fa63          	bgeu	a5,s2,13d8 <__neorv32_rte_panic+0xb4>
    1388:	800007b7          	lui	a5,0x80000
    138c:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    1390:	00f907b3          	add	a5,s2,a5
    1394:	01c00713          	li	a4,28
    1398:	0af76863          	bltu	a4,a5,1448 <__neorv32_rte_panic+0x124>
    139c:	00002737          	lui	a4,0x2
    13a0:	00279793          	slli	a5,a5,0x2
    13a4:	46c70713          	addi	a4,a4,1132 # 246c <__fini_array_end+0x3a0>
    13a8:	00e787b3          	add	a5,a5,a4
    13ac:	0007a783          	lw	a5,0(a5)
    13b0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13b4:	798000ef          	jal	1b4c <neorv32_uart_available>
    13b8:	fc0502e3          	beqz	a0,137c <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
    13bc:	000025b7          	lui	a1,0x2
    13c0:	17858593          	addi	a1,a1,376 # 2178 <__fini_array_end+0xac>
    13c4:	fff50537          	lui	a0,0xfff50
    13c8:	06d000ef          	jal	1c34 <neorv32_uart_puts>
    13cc:	34202973          	csrr	s2,mcause
  switch (cause) {
    13d0:	00b00793          	li	a5,11
    13d4:	fb27eae3          	bltu	a5,s2,1388 <__neorv32_rte_panic+0x64>
    13d8:	00002737          	lui	a4,0x2
    13dc:	00291793          	slli	a5,s2,0x2
    13e0:	4e070713          	addi	a4,a4,1248 # 24e0 <__fini_array_end+0x414>
    13e4:	00e787b3          	add	a5,a5,a4
    13e8:	0007a783          	lw	a5,0(a5)
    13ec:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13f0:	75c000ef          	jal	1b4c <neorv32_uart_available>
    13f4:	f60506e3          	beqz	a0,1360 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    13f8:	000025b7          	lui	a1,0x2
    13fc:	16c58593          	addi	a1,a1,364 # 216c <__fini_array_end+0xa0>
    1400:	fff50537          	lui	a0,0xfff50
    1404:	031000ef          	jal	1c34 <neorv32_uart_puts>
}
    1408:	f59ff06f          	j	1360 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    140c:	000025b7          	lui	a1,0x2
    1410:	14858593          	addi	a1,a1,328 # 2148 <__fini_array_end+0x7c>
    1414:	fff50537          	lui	a0,0xfff50
    1418:	01d000ef          	jal	1c34 <neorv32_uart_puts>
}
    141c:	f2dff06f          	j	1348 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
    1420:	000025b7          	lui	a1,0x2
    1424:	16458593          	addi	a1,a1,356 # 2164 <__fini_array_end+0x98>
    1428:	fff50537          	lui	a0,0xfff50
    142c:	009000ef          	jal	1c34 <neorv32_uart_puts>
}
    1430:	f31ff06f          	j	1360 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1434:	000025b7          	lui	a1,0x2
    1438:	17458593          	addi	a1,a1,372 # 2174 <__fini_array_end+0xa8>
    143c:	fff50537          	lui	a0,0xfff50
    1440:	7f4000ef          	jal	1c34 <neorv32_uart_puts>
}
    1444:	f39ff06f          	j	137c <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1448:	fff50537          	lui	a0,0xfff50
    144c:	700000ef          	jal	1b4c <neorv32_uart_available>
    1450:	64051863          	bnez	a0,1aa0 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
    1454:	000024b7          	lui	s1,0x2
    1458:	45848493          	addi	s1,s1,1112 # 2458 <__fini_array_end+0x38c>
    145c:	0004a583          	lw	a1,0(s1)
    1460:	0044a603          	lw	a2,4(s1)
    1464:	0084a683          	lw	a3,8(s1)
    1468:	00c4a703          	lw	a4,12(s1)
    146c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1470:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1474:	00b12623          	sw	a1,12(sp)
    1478:	00c12823          	sw	a2,16(sp)
    147c:	00d12a23          	sw	a3,20(sp)
    1480:	00e12c23          	sw	a4,24(sp)
    1484:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1488:	6c4000ef          	jal	1b4c <neorv32_uart_available>
    148c:	50051c63          	bnez	a0,19a4 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1490:	00100993          	li	s3,1
    1494:	0480006f          	j	14dc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1498:	fff50537          	lui	a0,0xfff50
    149c:	000024b7          	lui	s1,0x2
    14a0:	6ac000ef          	jal	1b4c <neorv32_uart_available>
    14a4:	45848493          	addi	s1,s1,1112 # 2458 <__fini_array_end+0x38c>
    14a8:	fe0504e3          	beqz	a0,1490 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
    14ac:	000025b7          	lui	a1,0x2
    14b0:	1ac58593          	addi	a1,a1,428 # 21ac <__fini_array_end+0xe0>
    14b4:	fff50537          	lui	a0,0xfff50
    14b8:	77c000ef          	jal	1c34 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    14bc:	00100993          	li	s3,1
    14c0:	01c0006f          	j	14dc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14c4:	fff50537          	lui	a0,0xfff50
    14c8:	684000ef          	jal	1b4c <neorv32_uart_available>
    14cc:	5e051463          	bnez	a0,1ab4 <__neorv32_rte_panic_halt+0x4a8>
    14d0:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
    14d4:	00000993          	li	s3,0
    14d8:	45848493          	addi	s1,s1,1112 # 2458 <__fini_array_end+0x38c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14dc:	fff50537          	lui	a0,0xfff50
    14e0:	66c000ef          	jal	1b4c <neorv32_uart_available>
    14e4:	58051063          	bnez	a0,1a64 <__neorv32_rte_panic_halt+0x458>
    14e8:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    14ec:	0004a583          	lw	a1,0(s1)
    14f0:	0044a603          	lw	a2,4(s1)
    14f4:	0084a683          	lw	a3,8(s1)
    14f8:	00c4a703          	lw	a4,12(s1)
    14fc:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1500:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1504:	00b12623          	sw	a1,12(sp)
    1508:	00c12823          	sw	a2,16(sp)
    150c:	00d12a23          	sw	a3,20(sp)
    1510:	00e12c23          	sw	a4,24(sp)
    1514:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1518:	634000ef          	jal	1b4c <neorv32_uart_available>
    151c:	4e051863          	bnez	a0,1a0c <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1520:	fff50537          	lui	a0,0xfff50
    1524:	628000ef          	jal	1b4c <neorv32_uart_available>
    1528:	4c051863          	bnez	a0,19f8 <__neorv32_rte_panic_halt+0x3ec>
    152c:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
    1530:	0004a583          	lw	a1,0(s1)
    1534:	0044a603          	lw	a2,4(s1)
    1538:	0084a683          	lw	a3,8(s1)
    153c:	00c4a703          	lw	a4,12(s1)
    1540:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1544:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1548:	00b12623          	sw	a1,12(sp)
    154c:	00c12823          	sw	a2,16(sp)
    1550:	00d12a23          	sw	a3,20(sp)
    1554:	00e12c23          	sw	a4,24(sp)
    1558:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    155c:	5f0000ef          	jal	1b4c <neorv32_uart_available>
    1560:	02051a63          	bnez	a0,1594 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
    1564:	08094063          	bltz	s2,15e4 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
    1568:	08099c63          	bnez	s3,1600 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    156c:	fff50537          	lui	a0,0xfff50
    1570:	5dc000ef          	jal	1b4c <neorv32_uart_available>
    1574:	0a051663          	bnez	a0,1620 <__neorv32_rte_panic_halt+0x14>
}
    1578:	03c12083          	lw	ra,60(sp)
    157c:	03412483          	lw	s1,52(sp)
    1580:	03012903          	lw	s2,48(sp)
    1584:	02c12983          	lw	s3,44(sp)
    1588:	02812a03          	lw	s4,40(sp)
    158c:	04010113          	addi	sp,sp,64
    1590:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1594:	03000593          	li	a1,48
    1598:	fff50537          	lui	a0,0xfff50
    159c:	02812c23          	sw	s0,56(sp)
    15a0:	680000ef          	jal	1c20 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    15a4:	07800593          	li	a1,120
    15a8:	fff50537          	lui	a0,0xfff50
    15ac:	674000ef          	jal	1c20 <neorv32_uart_putc>
    15b0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    15b4:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    15b8:	008a57b3          	srl	a5,s4,s0
    15bc:	00f7f793          	andi	a5,a5,15
    15c0:	02078793          	addi	a5,a5,32
    15c4:	002787b3          	add	a5,a5,sp
    15c8:	fec7c583          	lbu	a1,-20(a5)
    15cc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    15d0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    15d4:	64c000ef          	jal	1c20 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    15d8:	fe9410e3          	bne	s0,s1,15b8 <__neorv32_rte_panic+0x294>
    15dc:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
    15e0:	f80954e3          	bgez	s2,1568 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e4:	fff50537          	lui	a0,0xfff50
    15e8:	564000ef          	jal	1b4c <neorv32_uart_available>
    15ec:	4a051063          	bnez	a0,1a8c <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    15f0:	00100793          	li	a5,1
    15f4:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    15f8:	3047b073          	csrc	mie,a5
  if (fatal) {
    15fc:	f60988e3          	beqz	s3,156c <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1600:	fff50537          	lui	a0,0xfff50
    1604:	548000ef          	jal	1b4c <neorv32_uart_available>
    1608:	46051863          	bnez	a0,1a78 <__neorv32_rte_panic_halt+0x46c>

0000160c <__neorv32_rte_panic_halt>:
    asm volatile (
    160c:	10500073          	wfi
    1610:	ffdff06f          	j	160c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1614:	fff50537          	lui	a0,0xfff50
    1618:	534000ef          	jal	1b4c <neorv32_uart_available>
    161c:	f4050ee3          	beqz	a0,1578 <__neorv32_rte_panic+0x254>
}
    1620:	03c12083          	lw	ra,60(sp)
    1624:	03412483          	lw	s1,52(sp)
    1628:	03012903          	lw	s2,48(sp)
    162c:	02c12983          	lw	s3,44(sp)
    1630:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1634:	000025b7          	lui	a1,0x2
    1638:	43c58593          	addi	a1,a1,1084 # 243c <__fini_array_end+0x370>
    163c:	fff50537          	lui	a0,0xfff50
}
    1640:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1644:	5f00006f          	j	1c34 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1648:	fff50537          	lui	a0,0xfff50
    164c:	500000ef          	jal	1b4c <neorv32_uart_available>
    1650:	46051c63          	bnez	a0,1ac8 <__neorv32_rte_panic_halt+0x4bc>
    1654:	000024b7          	lui	s1,0x2
    1658:	45848493          	addi	s1,s1,1112 # 2458 <__fini_array_end+0x38c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    165c:	00100993          	li	s3,1
    1660:	e7dff06f          	j	14dc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1664:	fff50537          	lui	a0,0xfff50
    1668:	4e4000ef          	jal	1b4c <neorv32_uart_available>
    166c:	e60502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1670:	000025b7          	lui	a1,0x2
    1674:	21058593          	addi	a1,a1,528 # 2210 <__fini_array_end+0x144>
    1678:	fff50537          	lui	a0,0xfff50
    167c:	5b8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1680:	e51ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1684:	fff50537          	lui	a0,0xfff50
    1688:	4c4000ef          	jal	1b4c <neorv32_uart_available>
    168c:	e40502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1690:	000025b7          	lui	a1,0x2
    1694:	22c58593          	addi	a1,a1,556 # 222c <__fini_array_end+0x160>
    1698:	fff50537          	lui	a0,0xfff50
    169c:	598000ef          	jal	1c34 <neorv32_uart_puts>
}
    16a0:	e31ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a4:	fff50537          	lui	a0,0xfff50
    16a8:	4a4000ef          	jal	1b4c <neorv32_uart_available>
    16ac:	e20502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16b0:	000025b7          	lui	a1,0x2
    16b4:	24058593          	addi	a1,a1,576 # 2240 <__fini_array_end+0x174>
    16b8:	fff50537          	lui	a0,0xfff50
    16bc:	578000ef          	jal	1c34 <neorv32_uart_puts>
}
    16c0:	e11ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16c4:	fff50537          	lui	a0,0xfff50
    16c8:	484000ef          	jal	1b4c <neorv32_uart_available>
    16cc:	e00502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16d0:	000025b7          	lui	a1,0x2
    16d4:	26058593          	addi	a1,a1,608 # 2260 <__fini_array_end+0x194>
    16d8:	fff50537          	lui	a0,0xfff50
    16dc:	558000ef          	jal	1c34 <neorv32_uart_puts>
}
    16e0:	df1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16e4:	fff50537          	lui	a0,0xfff50
    16e8:	464000ef          	jal	1b4c <neorv32_uart_available>
    16ec:	de0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    16f0:	000025b7          	lui	a1,0x2
    16f4:	1e458593          	addi	a1,a1,484 # 21e4 <__fini_array_end+0x118>
    16f8:	fff50537          	lui	a0,0xfff50
    16fc:	538000ef          	jal	1c34 <neorv32_uart_puts>
}
    1700:	dd1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1704:	fff50537          	lui	a0,0xfff50
    1708:	444000ef          	jal	1b4c <neorv32_uart_available>
    170c:	dc0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1710:	000025b7          	lui	a1,0x2
    1714:	1fc58593          	addi	a1,a1,508 # 21fc <__fini_array_end+0x130>
    1718:	fff50537          	lui	a0,0xfff50
    171c:	518000ef          	jal	1c34 <neorv32_uart_puts>
}
    1720:	db1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1724:	fff50537          	lui	a0,0xfff50
    1728:	424000ef          	jal	1b4c <neorv32_uart_available>
    172c:	da0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1730:	000025b7          	lui	a1,0x2
    1734:	1cc58593          	addi	a1,a1,460 # 21cc <__fini_array_end+0x100>
    1738:	fff50537          	lui	a0,0xfff50
    173c:	4f8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1740:	d91ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1744:	fff50537          	lui	a0,0xfff50
    1748:	404000ef          	jal	1b4c <neorv32_uart_available>
    174c:	d80502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1750:	000025b7          	lui	a1,0x2
    1754:	2ac58593          	addi	a1,a1,684 # 22ac <__fini_array_end+0x1e0>
    1758:	fff50537          	lui	a0,0xfff50
    175c:	4d8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1760:	d71ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1764:	fff50537          	lui	a0,0xfff50
    1768:	3e4000ef          	jal	1b4c <neorv32_uart_available>
    176c:	d60502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1770:	000025b7          	lui	a1,0x2
    1774:	29858593          	addi	a1,a1,664 # 2298 <__fini_array_end+0x1cc>
    1778:	fff50537          	lui	a0,0xfff50
    177c:	4b8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1780:	d51ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1784:	fff50537          	lui	a0,0xfff50
    1788:	3c4000ef          	jal	1b4c <neorv32_uart_available>
    178c:	d40502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1790:	000025b7          	lui	a1,0x2
    1794:	3c058593          	addi	a1,a1,960 # 23c0 <__fini_array_end+0x2f4>
    1798:	fff50537          	lui	a0,0xfff50
    179c:	498000ef          	jal	1c34 <neorv32_uart_puts>
}
    17a0:	d31ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a4:	fff50537          	lui	a0,0xfff50
    17a8:	3a4000ef          	jal	1b4c <neorv32_uart_available>
    17ac:	d20502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17b0:	000025b7          	lui	a1,0x2
    17b4:	2e858593          	addi	a1,a1,744 # 22e8 <__fini_array_end+0x21c>
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	478000ef          	jal	1c34 <neorv32_uart_puts>
}
    17c0:	d11ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c4:	fff50537          	lui	a0,0xfff50
    17c8:	384000ef          	jal	1b4c <neorv32_uart_available>
    17cc:	d00502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d0:	000025b7          	lui	a1,0x2
    17d4:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x2e4>
    17d8:	fff50537          	lui	a0,0xfff50
    17dc:	458000ef          	jal	1c34 <neorv32_uart_puts>
}
    17e0:	cf1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e4:	fff50537          	lui	a0,0xfff50
    17e8:	364000ef          	jal	1b4c <neorv32_uart_available>
    17ec:	ce0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    17f0:	000025b7          	lui	a1,0x2
    17f4:	2d858593          	addi	a1,a1,728 # 22d8 <__fini_array_end+0x20c>
    17f8:	fff50537          	lui	a0,0xfff50
    17fc:	438000ef          	jal	1c34 <neorv32_uart_puts>
}
    1800:	cd1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1804:	fff50537          	lui	a0,0xfff50
    1808:	344000ef          	jal	1b4c <neorv32_uart_available>
    180c:	cc0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1810:	000025b7          	lui	a1,0x2
    1814:	2c458593          	addi	a1,a1,708 # 22c4 <__fini_array_end+0x1f8>
    1818:	fff50537          	lui	a0,0xfff50
    181c:	418000ef          	jal	1c34 <neorv32_uart_puts>
}
    1820:	cb1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1824:	fff50537          	lui	a0,0xfff50
    1828:	324000ef          	jal	1b4c <neorv32_uart_available>
    182c:	ca0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1830:	000025b7          	lui	a1,0x2
    1834:	39c58593          	addi	a1,a1,924 # 239c <__fini_array_end+0x2d0>
    1838:	fff50537          	lui	a0,0xfff50
    183c:	3f8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1840:	c91ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1844:	fff50537          	lui	a0,0xfff50
    1848:	304000ef          	jal	1b4c <neorv32_uart_available>
    184c:	c80502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1850:	000025b7          	lui	a1,0x2
    1854:	38c58593          	addi	a1,a1,908 # 238c <__fini_array_end+0x2c0>
    1858:	fff50537          	lui	a0,0xfff50
    185c:	3d8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1860:	c71ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1864:	fff50537          	lui	a0,0xfff50
    1868:	2e4000ef          	jal	1b4c <neorv32_uart_available>
    186c:	c60502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1870:	000025b7          	lui	a1,0x2
    1874:	37c58593          	addi	a1,a1,892 # 237c <__fini_array_end+0x2b0>
    1878:	fff50537          	lui	a0,0xfff50
    187c:	3b8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1880:	c51ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1884:	fff50537          	lui	a0,0xfff50
    1888:	2c4000ef          	jal	1b4c <neorv32_uart_available>
    188c:	c40502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1890:	000025b7          	lui	a1,0x2
    1894:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x2a0>
    1898:	fff50537          	lui	a0,0xfff50
    189c:	398000ef          	jal	1c34 <neorv32_uart_puts>
}
    18a0:	c31ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a4:	fff50537          	lui	a0,0xfff50
    18a8:	2a4000ef          	jal	1b4c <neorv32_uart_available>
    18ac:	c20502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18b0:	000025b7          	lui	a1,0x2
    18b4:	35c58593          	addi	a1,a1,860 # 235c <__fini_array_end+0x290>
    18b8:	fff50537          	lui	a0,0xfff50
    18bc:	378000ef          	jal	1c34 <neorv32_uart_puts>
}
    18c0:	c11ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c4:	fff50537          	lui	a0,0xfff50
    18c8:	284000ef          	jal	1b4c <neorv32_uart_available>
    18cc:	c00502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18d0:	000025b7          	lui	a1,0x2
    18d4:	34c58593          	addi	a1,a1,844 # 234c <__fini_array_end+0x280>
    18d8:	fff50537          	lui	a0,0xfff50
    18dc:	358000ef          	jal	1c34 <neorv32_uart_puts>
}
    18e0:	bf1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e4:	fff50537          	lui	a0,0xfff50
    18e8:	264000ef          	jal	1b4c <neorv32_uart_available>
    18ec:	be0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    18f0:	000025b7          	lui	a1,0x2
    18f4:	33c58593          	addi	a1,a1,828 # 233c <__fini_array_end+0x270>
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	338000ef          	jal	1c34 <neorv32_uart_puts>
}
    1900:	bd1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1904:	fff50537          	lui	a0,0xfff50
    1908:	244000ef          	jal	1b4c <neorv32_uart_available>
    190c:	bc0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1910:	000025b7          	lui	a1,0x2
    1914:	32c58593          	addi	a1,a1,812 # 232c <__fini_array_end+0x260>
    1918:	fff50537          	lui	a0,0xfff50
    191c:	318000ef          	jal	1c34 <neorv32_uart_puts>
}
    1920:	bb1ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1924:	fff50537          	lui	a0,0xfff50
    1928:	224000ef          	jal	1b4c <neorv32_uart_available>
    192c:	ba0502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1930:	000025b7          	lui	a1,0x2
    1934:	31858593          	addi	a1,a1,792 # 2318 <__fini_array_end+0x24c>
    1938:	fff50537          	lui	a0,0xfff50
    193c:	2f8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1940:	b91ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1944:	fff50537          	lui	a0,0xfff50
    1948:	204000ef          	jal	1b4c <neorv32_uart_available>
    194c:	b80502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1950:	000025b7          	lui	a1,0x2
    1954:	30858593          	addi	a1,a1,776 # 2308 <__fini_array_end+0x23c>
    1958:	fff50537          	lui	a0,0xfff50
    195c:	2d8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1960:	b71ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1964:	fff50537          	lui	a0,0xfff50
    1968:	1e4000ef          	jal	1b4c <neorv32_uart_available>
    196c:	b60502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1970:	000025b7          	lui	a1,0x2
    1974:	2f858593          	addi	a1,a1,760 # 22f8 <__fini_array_end+0x22c>
    1978:	fff50537          	lui	a0,0xfff50
    197c:	2b8000ef          	jal	1c34 <neorv32_uart_puts>
}
    1980:	b51ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1984:	fff50537          	lui	a0,0xfff50
    1988:	1c4000ef          	jal	1b4c <neorv32_uart_available>
    198c:	b40502e3          	beqz	a0,14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1990:	000025b7          	lui	a1,0x2
    1994:	28058593          	addi	a1,a1,640 # 2280 <__fini_array_end+0x1b4>
    1998:	fff50537          	lui	a0,0xfff50
    199c:	298000ef          	jal	1c34 <neorv32_uart_puts>
}
    19a0:	b31ff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
    19a4:	03000593          	li	a1,48
    19a8:	fff50537          	lui	a0,0xfff50
    19ac:	02812c23          	sw	s0,56(sp)
    19b0:	270000ef          	jal	1c20 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    19b4:	07800593          	li	a1,120
    19b8:	fff50537          	lui	a0,0xfff50
    19bc:	264000ef          	jal	1c20 <neorv32_uart_putc>
    19c0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    19c4:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19c8:	008957b3          	srl	a5,s2,s0
    19cc:	00f7f793          	andi	a5,a5,15
    19d0:	02078793          	addi	a5,a5,32
    19d4:	002787b3          	add	a5,a5,sp
    19d8:	fec7c583          	lbu	a1,-20(a5)
    19dc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    19e0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19e4:	23c000ef          	jal	1c20 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    19e8:	ff3410e3          	bne	s0,s3,19c8 <__neorv32_rte_panic_halt+0x3bc>
    19ec:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    19f0:	00100993          	li	s3,1
    19f4:	ae9ff06f          	j	14dc <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
    19f8:	000025b7          	lui	a1,0x2
    19fc:	3ec58593          	addi	a1,a1,1004 # 23ec <__fini_array_end+0x320>
    1a00:	fff50537          	lui	a0,0xfff50
    1a04:	230000ef          	jal	1c34 <neorv32_uart_puts>
}
    1a08:	b25ff06f          	j	152c <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1a0c:	03000593          	li	a1,48
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	02812c23          	sw	s0,56(sp)
    1a18:	03512223          	sw	s5,36(sp)
    1a1c:	204000ef          	jal	1c20 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1a20:	07800593          	li	a1,120
    1a24:	fff50537          	lui	a0,0xfff50
    1a28:	1f8000ef          	jal	1c20 <neorv32_uart_putc>
    1a2c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1a30:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a34:	008a57b3          	srl	a5,s4,s0
    1a38:	00f7f793          	andi	a5,a5,15
    1a3c:	02078793          	addi	a5,a5,32
    1a40:	002787b3          	add	a5,a5,sp
    1a44:	fec7c583          	lbu	a1,-20(a5)
    1a48:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1a4c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a50:	1d0000ef          	jal	1c20 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1a54:	ff5410e3          	bne	s0,s5,1a34 <__neorv32_rte_panic_halt+0x428>
    1a58:	03812403          	lw	s0,56(sp)
    1a5c:	02412a83          	lw	s5,36(sp)
    1a60:	ac1ff06f          	j	1520 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a64:	000025b7          	lui	a1,0x2
    1a68:	3e458593          	addi	a1,a1,996 # 23e4 <__fini_array_end+0x318>
    1a6c:	fff50537          	lui	a0,0xfff50
    1a70:	1c4000ef          	jal	1c34 <neorv32_uart_puts>
}
    1a74:	a75ff06f          	j	14e8 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a78:	000025b7          	lui	a1,0x2
    1a7c:	40c58593          	addi	a1,a1,1036 # 240c <__fini_array_end+0x340>
    1a80:	fff50537          	lui	a0,0xfff50
    1a84:	1b0000ef          	jal	1c34 <neorv32_uart_puts>
}
    1a88:	b85ff06f          	j	160c <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a8c:	000025b7          	lui	a1,0x2
    1a90:	3f458593          	addi	a1,a1,1012 # 23f4 <__fini_array_end+0x328>
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	19c000ef          	jal	1c34 <neorv32_uart_puts>
}
    1a9c:	b55ff06f          	j	15f0 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa0:	000025b7          	lui	a1,0x2
    1aa4:	3d058593          	addi	a1,a1,976 # 23d0 <__fini_array_end+0x304>
    1aa8:	fff50537          	lui	a0,0xfff50
    1aac:	188000ef          	jal	1c34 <neorv32_uart_puts>
}
    1ab0:	9a5ff06f          	j	1454 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ab4:	000025b7          	lui	a1,0x2
    1ab8:	19858593          	addi	a1,a1,408 # 2198 <__fini_array_end+0xcc>
    1abc:	fff50537          	lui	a0,0xfff50
    1ac0:	174000ef          	jal	1c34 <neorv32_uart_puts>
}
    1ac4:	a0dff06f          	j	14d0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac8:	000025b7          	lui	a1,0x2
    1acc:	17c58593          	addi	a1,a1,380 # 217c <__fini_array_end+0xb0>
    1ad0:	fff50537          	lui	a0,0xfff50
    1ad4:	160000ef          	jal	1c34 <neorv32_uart_puts>
    1ad8:	b7dff06f          	j	1654 <__neorv32_rte_panic_halt+0x48>

00001adc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1adc:	000027b7          	lui	a5,0x2
    1ae0:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x1f4>
    1ae4:	30079073          	csrw	mstatus,a5
    1ae8:	00000793          	li	a5,0
    1aec:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1af0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1af4:	04079063          	bnez	a5,1b34 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1af8:	000015b7          	lui	a1,0x1
    1afc:	80004637          	lui	a2,0x80004
    1b00:	32458593          	addi	a1,a1,804 # 1324 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1b04:	00000713          	li	a4,0
    1b08:	50c60613          	addi	a2,a2,1292 # 8000450c <__neorv32_rte_vector_lut>
    1b0c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b10:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b14:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b18:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b1c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b20:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b24:	00f607b3          	add	a5,a2,a5
    1b28:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1b2c:	00170713          	addi	a4,a4,1
    1b30:	fea710e3          	bne	a4,a0,1b10 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1b34:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1b38:	000017b7          	lui	a5,0x1
    1b3c:	1d878793          	addi	a5,a5,472 # 11d8 <__neorv32_rte_core>
    1b40:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1b44:	30579073          	csrw	mtvec,a5
}
    1b48:	00008067          	ret

00001b4c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1b4c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1b50:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1b54:	02e50463          	beq	a0,a4,1b7c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1b58:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1b5c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1b60:	00e78463          	beq	a5,a4,1b68 <neorv32_uart_available+0x1c>
  }
}
    1b64:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1b68:	fffe07b7          	lui	a5,0xfffe0
    1b6c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1b70:	020007b7          	lui	a5,0x2000
    1b74:	00f57533          	and	a0,a0,a5
}
    1b78:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1b7c:	fffe07b7          	lui	a5,0xfffe0
    1b80:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1b84:	000207b7          	lui	a5,0x20
    1b88:	00f57533          	and	a0,a0,a5
    1b8c:	00008067          	ret

00001b90 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1b90:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1b94:	fffe07b7          	lui	a5,0xfffe0
    1b98:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1b9c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1ba0:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    1ba4:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1ba8:	00000693          	li	a3,0
    1bac:	02f77c63          	bgeu	a4,a5,1be4 <neorv32_uart_setup+0x54>
    1bb0:	3ff00593          	li	a1,1023
    1bb4:	0100006f          	j	1bc4 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    1bb8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1bbc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1bc0:	00f5fe63          	bgeu	a1,a5,1bdc <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1bc4:	ffe68713          	addi	a4,a3,-2
    1bc8:	ffd77713          	andi	a4,a4,-3
    1bcc:	fe0716e3          	bnez	a4,1bb8 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    1bd0:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    1bd4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1bd8:	fef5e6e3          	bltu	a1,a5,1bc4 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1bdc:	00369693          	slli	a3,a3,0x3
    1be0:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1be4:	fff78793          	addi	a5,a5,-1
    1be8:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1bec:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1bf0:	00679793          	slli	a5,a5,0x6
    1bf4:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xd954>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1bf8:	00e67733          	and	a4,a2,a4
    1bfc:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1c00:	00b7f7b3          	and	a5,a5,a1
    1c04:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c08:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1c0c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c10:	00d50463          	beq	a0,a3,1c18 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c14:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1c18:	00e52023          	sw	a4,0(a0)
}
    1c1c:	00008067          	ret

00001c20 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c20:	00052783          	lw	a5,0(a0)
    1c24:	00c79713          	slli	a4,a5,0xc
    1c28:	fe075ce3          	bgez	a4,1c20 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c2c:	00b52223          	sw	a1,4(a0)
}
    1c30:	00008067          	ret

00001c34 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1c34:	0005c683          	lbu	a3,0(a1)
    1c38:	00158613          	addi	a2,a1,1
    1c3c:	02068663          	beqz	a3,1c68 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    1c40:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c44:	00d00813          	li	a6,13
    if (c == '\n') {
    1c48:	02b68263          	beq	a3,a1,1c6c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c4c:	00052783          	lw	a5,0(a0)
    1c50:	00c79713          	slli	a4,a5,0xc
    1c54:	fe075ce3          	bgez	a4,1c4c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c58:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1c5c:	00064683          	lbu	a3,0(a2)
    1c60:	00160613          	addi	a2,a2,1
    1c64:	fe0692e3          	bnez	a3,1c48 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1c68:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c6c:	00052783          	lw	a5,0(a0)
    1c70:	00c79713          	slli	a4,a5,0xc
    1c74:	fe075ce3          	bgez	a4,1c6c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c78:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c7c:	fd1ff06f          	j	1c4c <neorv32_uart_puts+0x18>

00001c80 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1c80:	fa010113          	addi	sp,sp,-96
    1c84:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1c88:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1c8c:	00012623          	sw	zero,12(sp)
    1c90:	00012823          	sw	zero,16(sp)
    1c94:	00012a23          	sw	zero,20(sp)
    1c98:	00012c23          	sw	zero,24(sp)
    1c9c:	00012e23          	sw	zero,28(sp)
    1ca0:	02012023          	sw	zero,32(sp)
    1ca4:	02012223          	sw	zero,36(sp)
    1ca8:	02012423          	sw	zero,40(sp)
    1cac:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    1cb0:	0c070663          	beqz	a4,1d7c <neorv32_uart_vprintf+0xfc>
    1cb4:	05212823          	sw	s2,80(sp)
    1cb8:	05312623          	sw	s3,76(sp)
    1cbc:	00002937          	lui	s2,0x2
    1cc0:	000029b7          	lui	s3,0x2
    1cc4:	04812c23          	sw	s0,88(sp)
    1cc8:	04912a23          	sw	s1,84(sp)
    1ccc:	05412423          	sw	s4,72(sp)
    1cd0:	05512223          	sw	s5,68(sp)
    1cd4:	00060813          	mv	a6,a2
    1cd8:	05612023          	sw	s6,64(sp)
    1cdc:	03712e23          	sw	s7,60(sp)
    1ce0:	00050413          	mv	s0,a0
    1ce4:	00158613          	addi	a2,a1,1
    1ce8:	02500493          	li	s1,37
    1cec:	00a00a93          	li	s5,10
    1cf0:	56990913          	addi	s2,s2,1385 # 2569 <_ctype_+0x1>
    1cf4:	00100a13          	li	s4,1
    1cf8:	51098993          	addi	s3,s3,1296 # 2510 <__fini_array_end+0x444>
    if (c == '%') {
    1cfc:	2a971c63          	bne	a4,s1,1fb4 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    1d00:	0015c783          	lbu	a5,1(a1)
    1d04:	00258b13          	addi	s6,a1,2
    1d08:	01278733          	add	a4,a5,s2
    1d0c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    1d10:	00377713          	andi	a4,a4,3
    1d14:	09470c63          	beq	a4,s4,1dac <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1d18:	02978063          	beq	a5,s1,1d38 <neorv32_uart_vprintf+0xb8>
    1d1c:	f9d78713          	addi	a4,a5,-99
    1d20:	01500693          	li	a3,21
    1d24:	06e6e263          	bltu	a3,a4,1d88 <neorv32_uart_vprintf+0x108>
    1d28:	00271713          	slli	a4,a4,0x2
    1d2c:	01370733          	add	a4,a4,s3
    1d30:	00072703          	lw	a4,0(a4)
    1d34:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d38:	00042783          	lw	a5,0(s0)
    1d3c:	00c79713          	slli	a4,a5,0xc
    1d40:	fe075ce3          	bgez	a4,1d38 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d44:	02500793          	li	a5,37
    1d48:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1d4c:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    1d50:	0005c703          	lbu	a4,0(a1)
    1d54:	00158613          	addi	a2,a1,1
    1d58:	fa0712e3          	bnez	a4,1cfc <neorv32_uart_vprintf+0x7c>
    1d5c:	05812403          	lw	s0,88(sp)
    1d60:	05412483          	lw	s1,84(sp)
    1d64:	05012903          	lw	s2,80(sp)
    1d68:	04c12983          	lw	s3,76(sp)
    1d6c:	04812a03          	lw	s4,72(sp)
    1d70:	04412a83          	lw	s5,68(sp)
    1d74:	04012b03          	lw	s6,64(sp)
    1d78:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1d7c:	05c12083          	lw	ra,92(sp)
    1d80:	06010113          	addi	sp,sp,96
    1d84:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d88:	00042703          	lw	a4,0(s0)
    1d8c:	00c71693          	slli	a3,a4,0xc
    1d90:	fe06dce3          	bgez	a3,1d88 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d94:	02500713          	li	a4,37
    1d98:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d9c:	00042703          	lw	a4,0(s0)
    1da0:	00c71693          	slli	a3,a4,0xc
    1da4:	fe06dce3          	bgez	a3,1d9c <neorv32_uart_vprintf+0x11c>
    1da8:	fa1ff06f          	j	1d48 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    1dac:	02078793          	addi	a5,a5,32
    1db0:	0ff7f793          	zext.b	a5,a5
    1db4:	f65ff06f          	j	1d18 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1db8:	00082583          	lw	a1,0(a6)
    1dbc:	01000613          	li	a2,16
    1dc0:	00c10513          	addi	a0,sp,12
    1dc4:	00480b93          	addi	s7,a6,4
    1dc8:	b60ff0ef          	jal	1128 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1dcc:	00c10513          	addi	a0,sp,12
    1dd0:	270000ef          	jal	2040 <strlen>
          while (i--) { // add leading zeros
    1dd4:	00700693          	li	a3,7
    1dd8:	00800793          	li	a5,8
    1ddc:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1de0:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1de4:	fff00613          	li	a2,-1
    1de8:	00f50e63          	beq	a0,a5,1e04 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dec:	00042783          	lw	a5,0(s0)
    1df0:	00c79713          	slli	a4,a5,0xc
    1df4:	fe075ce3          	bgez	a4,1dec <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1df8:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1dfc:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    1e00:	fec696e3          	bne	a3,a2,1dec <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1e04:	00c14683          	lbu	a3,12(sp)
    1e08:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1e0c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e10:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1e14:	02068263          	beqz	a3,1e38 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1e18:	02b68663          	beq	a3,a1,1e44 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e1c:	00042783          	lw	a5,0(s0)
    1e20:	00c79713          	slli	a4,a5,0xc
    1e24:	fe075ce3          	bgez	a4,1e1c <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1e28:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e2c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1e30:	fff64683          	lbu	a3,-1(a2)
    1e34:	fe0692e3          	bnez	a3,1e18 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1e38:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1e3c:	000b0593          	mv	a1,s6
    1e40:	f11ff06f          	j	1d50 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e44:	00042783          	lw	a5,0(s0)
    1e48:	00c79713          	slli	a4,a5,0xc
    1e4c:	fe075ce3          	bgez	a4,1e44 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e50:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e54:	fc9ff06f          	j	1e1c <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1e58:	00082583          	lw	a1,0(a6)
    1e5c:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    1e60:	1805c463          	bltz	a1,1fe8 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1e64:	00a00613          	li	a2,10
    1e68:	00c10513          	addi	a0,sp,12
    1e6c:	abcff0ef          	jal	1128 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1e70:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1e74:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1e78:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1e7c:	ec068ae3          	beqz	a3,1d50 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1e80:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1e84:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e88:	00d00513          	li	a0,13
    if (c == '\n') {
    1e8c:	02b68263          	beq	a3,a1,1eb0 <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e90:	00042783          	lw	a5,0(s0)
    1e94:	00c79713          	slli	a4,a5,0xc
    1e98:	fe075ce3          	bgez	a4,1e90 <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    1e9c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ea0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ea4:	fff64683          	lbu	a3,-1(a2)
    1ea8:	f80688e3          	beqz	a3,1e38 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1eac:	feb692e3          	bne	a3,a1,1e90 <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1eb0:	00042783          	lw	a5,0(s0)
    1eb4:	00c79713          	slli	a4,a5,0xc
    1eb8:	fe075ce3          	bgez	a4,1eb0 <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ebc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ec0:	fd1ff06f          	j	1e90 <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1ec4:	00082683          	lw	a3,0(a6)
    1ec8:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ecc:	00042783          	lw	a5,0(s0)
    1ed0:	00c79713          	slli	a4,a5,0xc
    1ed4:	fe075ce3          	bgez	a4,1ecc <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ed8:	0ff6f793          	zext.b	a5,a3
    1edc:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1ee0:	000b0593          	mv	a1,s6
}
    1ee4:	e6dff06f          	j	1d50 <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1ee8:	00082583          	lw	a1,0(a6)
    1eec:	00a00613          	li	a2,10
    1ef0:	00c10513          	addi	a0,sp,12
    1ef4:	00480b93          	addi	s7,a6,4
    1ef8:	a30ff0ef          	jal	1128 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1efc:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1f00:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1f04:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1f08:	e40684e3          	beqz	a3,1d50 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1f0c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1f10:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f14:	00d00513          	li	a0,13
    if (c == '\n') {
    1f18:	02b68263          	beq	a3,a1,1f3c <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f1c:	00042783          	lw	a5,0(s0)
    1f20:	00c79713          	slli	a4,a5,0xc
    1f24:	fe075ce3          	bgez	a4,1f1c <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    1f28:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f2c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f30:	fff64683          	lbu	a3,-1(a2)
    1f34:	f00682e3          	beqz	a3,1e38 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1f38:	feb692e3          	bne	a3,a1,1f1c <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f3c:	00042783          	lw	a5,0(s0)
    1f40:	00c79713          	slli	a4,a5,0xc
    1f44:	fe075ce3          	bgez	a4,1f3c <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f48:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f4c:	fd1ff06f          	j	1f1c <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1f50:	00082503          	lw	a0,0(a6)
    1f54:	00480893          	addi	a7,a6,4
    1f58:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1f5c:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    1f60:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1f64:	00150513          	addi	a0,a0,1
    1f68:	de0684e3          	beqz	a3,1d50 <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1f6c:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f70:	00d00593          	li	a1,13
    if (c == '\n') {
    1f74:	02c68663          	beq	a3,a2,1fa0 <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f78:	00042783          	lw	a5,0(s0)
    1f7c:	00c79713          	slli	a4,a5,0xc
    1f80:	fe075ce3          	bgez	a4,1f78 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f84:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f88:	00054683          	lbu	a3,0(a0)
    1f8c:	00150513          	addi	a0,a0,1
    1f90:	fe0692e3          	bnez	a3,1f74 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1f94:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f98:	000b0593          	mv	a1,s6
    1f9c:	db5ff06f          	j	1d50 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fa0:	00042783          	lw	a5,0(s0)
    1fa4:	00c79713          	slli	a4,a5,0xc
    1fa8:	fe075ce3          	bgez	a4,1fa0 <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fac:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fb0:	fc9ff06f          	j	1f78 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    1fb4:	01570e63          	beq	a4,s5,1fd0 <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fb8:	00042783          	lw	a5,0(s0)
    1fbc:	00c79693          	slli	a3,a5,0xc
    1fc0:	fe06dce3          	bgez	a3,1fb8 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fc4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1fc8:	00060593          	mv	a1,a2
}
    1fcc:	d85ff06f          	j	1d50 <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fd0:	00042783          	lw	a5,0(s0)
    1fd4:	00c79693          	slli	a3,a5,0xc
    1fd8:	fe06dce3          	bgez	a3,1fd0 <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fdc:	00d00793          	li	a5,13
    1fe0:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fe4:	fd5ff06f          	j	1fb8 <neorv32_uart_vprintf+0x338>
            n = -n;
    1fe8:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fec:	00042783          	lw	a5,0(s0)
    1ff0:	00c79713          	slli	a4,a5,0xc
    1ff4:	fe075ce3          	bgez	a4,1fec <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff8:	02d00793          	li	a5,45
    1ffc:	00f42223          	sw	a5,4(s0)
}
    2000:	e65ff06f          	j	1e64 <neorv32_uart_vprintf+0x1e4>

00002004 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2004:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2008:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    200c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2010:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2014:	00112e23          	sw	ra,28(sp)
    2018:	02d12623          	sw	a3,44(sp)
    201c:	02e12823          	sw	a4,48(sp)
    2020:	02f12a23          	sw	a5,52(sp)
    2024:	03012c23          	sw	a6,56(sp)
    2028:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    202c:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2030:	c51ff0ef          	jal	1c80 <neorv32_uart_vprintf>
  va_end(args);
}
    2034:	01c12083          	lw	ra,28(sp)
    2038:	04010113          	addi	sp,sp,64
    203c:	00008067          	ret

00002040 <strlen>:
    2040:	00357793          	andi	a5,a0,3
    2044:	00050713          	mv	a4,a0
    2048:	04079c63          	bnez	a5,20a0 <strlen+0x60>
    204c:	7f7f86b7          	lui	a3,0x7f7f8
    2050:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    2054:	fff00593          	li	a1,-1
    2058:	00072603          	lw	a2,0(a4)
    205c:	00470713          	addi	a4,a4,4
    2060:	00d677b3          	and	a5,a2,a3
    2064:	00d787b3          	add	a5,a5,a3
    2068:	00c7e7b3          	or	a5,a5,a2
    206c:	00d7e7b3          	or	a5,a5,a3
    2070:	feb784e3          	beq	a5,a1,2058 <strlen+0x18>
    2074:	ffc74683          	lbu	a3,-4(a4)
    2078:	40a707b3          	sub	a5,a4,a0
    207c:	04068463          	beqz	a3,20c4 <strlen+0x84>
    2080:	ffd74683          	lbu	a3,-3(a4)
    2084:	02068c63          	beqz	a3,20bc <strlen+0x7c>
    2088:	ffe74503          	lbu	a0,-2(a4)
    208c:	00a03533          	snez	a0,a0
    2090:	00f50533          	add	a0,a0,a5
    2094:	ffe50513          	addi	a0,a0,-2
    2098:	00008067          	ret
    209c:	fa0688e3          	beqz	a3,204c <strlen+0xc>
    20a0:	00074783          	lbu	a5,0(a4)
    20a4:	00170713          	addi	a4,a4,1
    20a8:	00377693          	andi	a3,a4,3
    20ac:	fe0798e3          	bnez	a5,209c <strlen+0x5c>
    20b0:	40a70733          	sub	a4,a4,a0
    20b4:	fff70513          	addi	a0,a4,-1
    20b8:	00008067          	ret
    20bc:	ffd78513          	addi	a0,a5,-3
    20c0:	00008067          	ret
    20c4:	ffc78513          	addi	a0,a5,-4
    20c8:	00008067          	ret
