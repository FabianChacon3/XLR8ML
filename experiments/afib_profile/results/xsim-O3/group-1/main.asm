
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x8c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	a5c38393          	addi	t2,t2,-1444 # 2a90 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <q_shift>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <q_shift>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <q_shift>
      54:	80007597          	auipc	a1,0x80007
      58:	18458593          	addi	a1,a1,388 # 800071d8 <__crt0_bss_end>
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
     124:	3fc40413          	addi	s0,s0,1020 # 251c <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	3f448493          	addi	s1,s1,1012 # 251c <__fini_array_end>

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
     148:	39060613          	addi	a2,a2,912 # 14d4 <main>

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
     184:	39c40413          	addi	s0,s0,924 # 251c <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	39448493          	addi	s1,s1,916 # 251c <__fini_array_end>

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

000001c0 <requantize_i32.constprop.1>:
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
}

static __attribute__((noinline)) void requantize_i32(
    const int32_t *in, int8_t *out, uint32_t len, uint32_t ch, int32_t clamp_min) {
    for (uint32_t pos = 0; pos < len; ++pos) {
     1c0:	28050663          	beqz	a0,44c <requantize_i32.constprop.1+0x28c>
    const uint32_t shift = q_shift[ch];
     1c4:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) void requantize_i32(
     1c8:	fc010113          	addi	sp,sp,-64
    const uint32_t shift = q_shift[ch];
     1cc:	00078793          	mv	a5,a5
static __attribute__((noinline)) void requantize_i32(
     1d0:	02812e23          	sw	s0,60(sp)
    const uint32_t shift = q_shift[ch];
     1d4:	0087a403          	lw	s0,8(a5) # 80000008 <q_shift+0x8>
     1d8:	00c7a383          	lw	t2,12(a5)
static __attribute__((noinline)) void requantize_i32(
     1dc:	02912c23          	sw	s1,56(sp)
     1e0:	03212a23          	sw	s2,52(sp)
    const uint32_t shift = q_shift[ch];
     1e4:	0047a483          	lw	s1,4(a5)
     1e8:	0007a903          	lw	s2,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     1ec:	00100793          	li	a5,1
     1f0:	00879f33          	sll	t5,a5,s0
    const int64_t product = (int64_t)corrected * q_mult[ch];
     1f4:	80000737          	lui	a4,0x80000
     1f8:	04070713          	addi	a4,a4,64 # 80000040 <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     1fc:	012792b3          	sll	t0,a5,s2
     200:	00979fb3          	sll	t6,a5,s1
     204:	ffff0f13          	addi	t5,t5,-1
     208:	007797b3          	sll	a5,a5,t2
     20c:	fff78e93          	addi	t4,a5,-1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     210:	00072e03          	lw	t3,0(a4)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     214:	001f5793          	srli	a5,t5,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     218:	00472303          	lw	t1,4(a4)
     21c:	00872883          	lw	a7,8(a4)
     220:	00c72803          	lw	a6,12(a4)
    const int32_t corrected = raw + q_bias[ch];
     224:	80001737          	lui	a4,0x80001
     228:	88018693          	addi	a3,gp,-1920 # 80000080 <q_bias>
     22c:	00451513          	slli	a0,a0,0x4
     230:	0c070713          	addi	a4,a4,192 # 800010c0 <acc_buf>
    const uint32_t threshold = (mask >> 1) + (high < 0);
     234:	00f12423          	sw	a5,8(sp)
     238:	001ed793          	srli	a5,t4,0x1
static __attribute__((noinline)) void requantize_i32(
     23c:	03512423          	sw	s5,40(sp)
     240:	03612223          	sw	s6,36(sp)
    const int32_t corrected = raw + q_bias[ch];
     244:	00c6aa83          	lw	s5,12(a3)
     248:	0086ab03          	lw	s6,8(a3)
static __attribute__((noinline)) void requantize_i32(
     24c:	03712023          	sw	s7,32(sp)
     250:	01812e23          	sw	s8,28(sp)
    const int32_t corrected = raw + q_bias[ch];
     254:	0046ab83          	lw	s7,4(a3)
     258:	0006ac03          	lw	s8,0(a3)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     25c:	fff28293          	addi	t0,t0,-1
     260:	ffff8f93          	addi	t6,t6,-1
     264:	800056b7          	lui	a3,0x80005
    const uint32_t threshold = (mask >> 1) + (high < 0);
     268:	00f12623          	sw	a5,12(sp)
     26c:	00e507b3          	add	a5,a0,a4
static __attribute__((noinline)) void requantize_i32(
     270:	03312823          	sw	s3,48(sp)
     274:	03412623          	sw	s4,44(sp)
     278:	01912c23          	sw	s9,24(sp)
     27c:	01a12a23          	sw	s10,20(sp)
     280:	01b12823          	sw	s11,16(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     284:	0012da13          	srli	s4,t0,0x1
     288:	001fd993          	srli	s3,t6,0x1
     28c:	00f12223          	sw	a5,4(sp)
     290:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     294:	40000637          	lui	a2,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     298:	07f00513          	li	a0,127
    const int32_t corrected = raw + q_bias[ch];
     29c:	00072d83          	lw	s11,0(a4)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     2a0:	00058d13          	mv	s10,a1
    const int32_t corrected = raw + q_bias[ch];
     2a4:	01bc0db3          	add	s11,s8,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
     2a8:	03cd8cb3          	mul	s9,s11,t3
     2ac:	03cd9db3          	mulh	s11,s11,t3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     2b0:	00cc87b3          	add	a5,s9,a2
     2b4:	0197bcb3          	sltu	s9,a5,s9
     2b8:	01f7d793          	srli	a5,a5,0x1f
     2bc:	01bc8cb3          	add	s9,s9,s11
     2c0:	001c9c93          	slli	s9,s9,0x1
     2c4:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2c8:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     2cc:	00f2fdb3          	and	s11,t0,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     2d0:	014c8cb3          	add	s9,s9,s4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     2d4:	01bcbcb3          	sltu	s9,s9,s11
     2d8:	4127d7b3          	sra	a5,a5,s2
     2dc:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     2e0:	00bcc863          	blt	s9,a1,2f0 <requantize_i32.constprop.1+0x130>
     2e4:	07f00d13          	li	s10,127
     2e8:	01954463          	blt	a0,s9,2f0 <requantize_i32.constprop.1+0x130>
     2ec:	000c8d13          	mv	s10,s9
    const int32_t corrected = raw + q_bias[ch];
     2f0:	00472d83          	lw	s11,4(a4)
        for (uint32_t c = 0; c < ch; ++c)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     2f4:	01a68023          	sb	s10,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     2f8:	00058d13          	mv	s10,a1
    const int32_t corrected = raw + q_bias[ch];
     2fc:	01bb8db3          	add	s11,s7,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
     300:	026d8cb3          	mul	s9,s11,t1
     304:	026d9db3          	mulh	s11,s11,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     308:	00cc87b3          	add	a5,s9,a2
     30c:	0197bcb3          	sltu	s9,a5,s9
     310:	01f7d793          	srli	a5,a5,0x1f
     314:	01bc8cb3          	add	s9,s9,s11
     318:	001c9c93          	slli	s9,s9,0x1
     31c:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     320:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     324:	00fffdb3          	and	s11,t6,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     328:	013c8cb3          	add	s9,s9,s3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     32c:	01bcbcb3          	sltu	s9,s9,s11
     330:	4097d7b3          	sra	a5,a5,s1
     334:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     338:	00bcc863          	blt	s9,a1,348 <requantize_i32.constprop.1+0x188>
     33c:	07f00d13          	li	s10,127
     340:	01954463          	blt	a0,s9,348 <requantize_i32.constprop.1+0x188>
     344:	000c8d13          	mv	s10,s9
    const int32_t corrected = raw + q_bias[ch];
     348:	00872d83          	lw	s11,8(a4)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     34c:	01a680a3          	sb	s10,1(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     350:	00058d13          	mv	s10,a1
    const int32_t corrected = raw + q_bias[ch];
     354:	01bb0db3          	add	s11,s6,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
     358:	031d8cb3          	mul	s9,s11,a7
     35c:	031d9db3          	mulh	s11,s11,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     360:	00cc87b3          	add	a5,s9,a2
     364:	0197bcb3          	sltu	s9,a5,s9
     368:	01f7d793          	srli	a5,a5,0x1f
     36c:	01bc8cb3          	add	s9,s9,s11
     370:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     374:	00812d83          	lw	s11,8(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     378:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     37c:	01f7dc93          	srli	s9,a5,0x1f
     380:	01bc8cb3          	add	s9,s9,s11
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     384:	00ff7db3          	and	s11,t5,a5
     388:	01bcbcb3          	sltu	s9,s9,s11
     38c:	4087d7b3          	sra	a5,a5,s0
     390:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     394:	00bcc863          	blt	s9,a1,3a4 <requantize_i32.constprop.1+0x1e4>
     398:	07f00d13          	li	s10,127
     39c:	01954463          	blt	a0,s9,3a4 <requantize_i32.constprop.1+0x1e4>
     3a0:	000c8d13          	mv	s10,s9
    const int32_t corrected = raw + q_bias[ch];
     3a4:	00c72d83          	lw	s11,12(a4)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     3a8:	01a68123          	sb	s10,2(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3ac:	00058d13          	mv	s10,a1
    const int32_t corrected = raw + q_bias[ch];
     3b0:	01ba8db3          	add	s11,s5,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
     3b4:	030d8cb3          	mul	s9,s11,a6
     3b8:	030d9db3          	mulh	s11,s11,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     3bc:	00cc87b3          	add	a5,s9,a2
     3c0:	0197bcb3          	sltu	s9,a5,s9
     3c4:	01f7d793          	srli	a5,a5,0x1f
     3c8:	01bc8cb3          	add	s9,s9,s11
     3cc:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3d0:	00c12d83          	lw	s11,12(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     3d4:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     3d8:	01f7dc93          	srli	s9,a5,0x1f
     3dc:	01bc8cb3          	add	s9,s9,s11
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     3e0:	00fefdb3          	and	s11,t4,a5
     3e4:	01bcbcb3          	sltu	s9,s9,s11
     3e8:	4077d7b3          	sra	a5,a5,t2
     3ec:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     3f0:	00bcc863          	blt	s9,a1,400 <requantize_i32.constprop.1+0x240>
     3f4:	07f00d13          	li	s10,127
     3f8:	01954463          	blt	a0,s9,400 <requantize_i32.constprop.1+0x240>
     3fc:	000c8d13          	mv	s10,s9
    for (uint32_t pos = 0; pos < len; ++pos) {
     400:	00412783          	lw	a5,4(sp)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     404:	01a681a3          	sb	s10,3(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
     408:	01070713          	addi	a4,a4,16
     40c:	00468693          	addi	a3,a3,4
     410:	e8e796e3          	bne	a5,a4,29c <requantize_i32.constprop.1+0xdc>
    }
}
     414:	03c12403          	lw	s0,60(sp)
     418:	03812483          	lw	s1,56(sp)
     41c:	03412903          	lw	s2,52(sp)
     420:	03012983          	lw	s3,48(sp)
     424:	02c12a03          	lw	s4,44(sp)
     428:	02812a83          	lw	s5,40(sp)
     42c:	02412b03          	lw	s6,36(sp)
     430:	02012b83          	lw	s7,32(sp)
     434:	01c12c03          	lw	s8,28(sp)
     438:	01812c83          	lw	s9,24(sp)
     43c:	01412d03          	lw	s10,20(sp)
     440:	01012d83          	lw	s11,16(sp)
     444:	04010113          	addi	sp,sp,64
     448:	00008067          	ret
     44c:	00008067          	ret

00000450 <conv1d_mac.constprop.0>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     450:	30050663          	beqz	a0,75c <conv1d_mac.constprop.0+0x30c>
static __attribute__((noinline)) void conv1d_mac(
     454:	fc010113          	addi	sp,sp,-64
     458:	03212a23          	sw	s2,52(sp)
     45c:	02812e23          	sw	s0,60(sp)
     460:	02912c23          	sw	s1,56(sp)
     464:	03312823          	sw	s3,48(sp)
     468:	03412623          	sw	s4,44(sp)
     46c:	03512423          	sw	s5,40(sp)
     470:	03612223          	sw	s6,36(sp)
     474:	03712023          	sw	s7,32(sp)
     478:	01812e23          	sw	s8,28(sp)
     47c:	01912c23          	sw	s9,24(sp)
     480:	01a12a23          	sw	s10,20(sp)
     484:	01b12823          	sw	s11,16(sp)
     488:	fff50793          	addi	a5,a0,-1
     48c:	0f800713          	li	a4,248
     490:	00058913          	mv	s2,a1
     494:	2cf76063          	bltu	a4,a5,754 <conv1d_mac.constprop.0+0x304>
     498:	80001737          	lui	a4,0x80001
     49c:	0c070c93          	addi	s9,a4,192 # 800010c0 <acc_buf>
     4a0:	800069b7          	lui	s3,0x80006
     4a4:	80000ab7          	lui	s5,0x80000
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     4a8:	000c8b93          	mv	s7,s9
     4ac:	0d498993          	addi	s3,s3,212 # 800060d4 <buf_a>
     4b0:	0bfa8a93          	addi	s5,s5,191 # 800000bf <q_bias+0x3f>
     4b4:	ffa78693          	addi	a3,a5,-6
     4b8:	00391a13          	slli	s4,s2,0x3
     4bc:	ff900713          	li	a4,-7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     4c0:	01000b13          	li	s6,16
     4c4:	00078613          	mv	a2,a5
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     4c8:	41f75793          	srai	a5,a4,0x1f
     4cc:	40e00433          	neg	s0,a4
     4d0:	00f47433          	and	s0,s0,a5
     4d4:	00170813          	addi	a6,a4,1
     4d8:	00880c33          	add	s8,a6,s0
     4dc:	032c0c33          	mul	s8,s8,s2
     4e0:	00e40733          	add	a4,s0,a4
        int32_t sums[MAX_C] = {0};
     4e4:	00000313          	li	t1,0
     4e8:	00000e13          	li	t3,0
     4ec:	00000e93          	li	t4,0
     4f0:	00000f13          	li	t5,0
     4f4:	00000f93          	li	t6,0
     4f8:	03440d33          	mul	s10,s0,s4
     4fc:	00000293          	li	t0,0
     500:	00000393          	li	t2,0
     504:	00000493          	li	s1,0
     508:	01898c33          	add	s8,s3,s8
     50c:	01712623          	sw	s7,12(sp)
     510:	03270733          	mul	a4,a4,s2
     514:	001d0d13          	addi	s10,s10,1
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     518:	00e985b3          	add	a1,s3,a4
     51c:	01aa87b3          	add	a5,s5,s10
     520:	00812423          	sw	s0,8(sp)
                const int32_t a = in_ptr[ic];
     524:	00058883          	lb	a7,0(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     528:	00078403          	lb	s0,0(a5)
     52c:	00178d83          	lb	s11,1(a5)
     530:	00378b83          	lb	s7,3(a5)
     534:	03140433          	mul	s0,s0,a7
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     538:	00158593          	addi	a1,a1,1
     53c:	00878793          	addi	a5,a5,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     540:	031d8db3          	mul	s11,s11,a7
     544:	008484b3          	add	s1,s1,s0
     548:	ffa78403          	lb	s0,-6(a5)
     54c:	03140433          	mul	s0,s0,a7
     550:	01b383b3          	add	t2,t2,s11
     554:	ffd78d83          	lb	s11,-3(a5)
     558:	031b8bb3          	mul	s7,s7,a7
     55c:	008282b3          	add	t0,t0,s0
     560:	ffc78403          	lb	s0,-4(a5)
     564:	03140433          	mul	s0,s0,a7
     568:	017f8fb3          	add	t6,t6,s7
     56c:	ffe78b83          	lb	s7,-2(a5)
     570:	031d8db3          	mul	s11,s11,a7
     574:	008f0f33          	add	t5,t5,s0
     578:	fff78403          	lb	s0,-1(a5)
     57c:	031b8bb3          	mul	s7,s7,a7
     580:	01be8eb3          	add	t4,t4,s11
     584:	03140433          	mul	s0,s0,a7
     588:	017e0e33          	add	t3,t3,s7
     58c:	00830333          	add	t1,t1,s0
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     590:	f8bc1ae3          	bne	s8,a1,524 <conv1d_mac.constprop.0+0xd4>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     594:	00812403          	lw	s0,8(sp)
     598:	01270733          	add	a4,a4,s2
     59c:	014d0d33          	add	s10,s10,s4
     5a0:	00140413          	addi	s0,s0,1
     5a4:	012c0c33          	add	s8,s8,s2
     5a8:	f76418e3          	bne	s0,s6,518 <conv1d_mac.constprop.0+0xc8>
            out[pos * c_out + oc] = sums[oc];
     5ac:	00c12b83          	lw	s7,12(sp)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     5b0:	00080713          	mv	a4,a6
            out[pos * c_out + oc] = sums[oc];
     5b4:	009ba023          	sw	s1,0(s7)
     5b8:	007ba223          	sw	t2,4(s7)
     5bc:	005ba423          	sw	t0,8(s7)
     5c0:	01fba623          	sw	t6,12(s7)
     5c4:	01eba823          	sw	t5,16(s7)
     5c8:	01dbaa23          	sw	t4,20(s7)
     5cc:	01cbac23          	sw	t3,24(s7)
     5d0:	006bae23          	sw	t1,28(s7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     5d4:	020b8b93          	addi	s7,s7,32
     5d8:	eed818e3          	bne	a6,a3,4c8 <conv1d_mac.constprop.0+0x78>
     5dc:	00160713          	addi	a4,a2,1 # 40000001 <__neorv32_ram_size+0x3fff0001>
     5e0:	00060793          	mv	a5,a2
     5e4:	12a77c63          	bgeu	a4,a0,71c <conv1d_mac.constprop.0+0x2cc>
     5e8:	020c8713          	addi	a4,s9,32
     5ec:	00579613          	slli	a2,a5,0x5
     5f0:	10700b93          	li	s7,263
     5f4:	ff950593          	addi	a1,a0,-7
     5f8:	00c70733          	add	a4,a4,a2
     5fc:	40fb8bb3          	sub	s7,s7,a5
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     600:	40d00cb3          	neg	s9,a3
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     604:	00040d13          	mv	s10,s0
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     608:	0006c863          	bltz	a3,618 <conv1d_mac.constprop.0+0x1c8>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     60c:	140b8a63          	beqz	s7,760 <conv1d_mac.constprop.0+0x310>
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     610:	000b8d13          	mv	s10,s7
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     614:	00000c93          	li	s9,0
     618:	00168613          	addi	a2,a3,1
     61c:	01960b33          	add	s6,a2,s9
     620:	032b0b33          	mul	s6,s6,s2
     624:	019686b3          	add	a3,a3,s9
        int32_t sums[MAX_C] = {0};
     628:	00000313          	li	t1,0
     62c:	00000e13          	li	t3,0
     630:	00000e93          	li	t4,0
     634:	00000f13          	li	t5,0
     638:	00000f93          	li	t6,0
     63c:	039a0c33          	mul	s8,s4,s9
     640:	00000293          	li	t0,0
     644:	00000393          	li	t2,0
     648:	00000493          	li	s1,0
     64c:	01698b33          	add	s6,s3,s6
     650:	00812423          	sw	s0,8(sp)
     654:	032686b3          	mul	a3,a3,s2
     658:	001c0c13          	addi	s8,s8,1
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     65c:	00d98833          	add	a6,s3,a3
     660:	018a87b3          	add	a5,s5,s8
                const int32_t a = in_ptr[ic];
     664:	00080503          	lb	a0,0(a6)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     668:	00078883          	lb	a7,0(a5)
     66c:	00178d83          	lb	s11,1(a5)
     670:	00378403          	lb	s0,3(a5)
     674:	02a888b3          	mul	a7,a7,a0
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     678:	00180813          	addi	a6,a6,1
     67c:	00878793          	addi	a5,a5,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     680:	02ad8db3          	mul	s11,s11,a0
     684:	011484b3          	add	s1,s1,a7
     688:	ffa78883          	lb	a7,-6(a5)
     68c:	02a888b3          	mul	a7,a7,a0
     690:	01b383b3          	add	t2,t2,s11
     694:	ffd78d83          	lb	s11,-3(a5)
     698:	02a40433          	mul	s0,s0,a0
     69c:	011282b3          	add	t0,t0,a7
     6a0:	ffc78883          	lb	a7,-4(a5)
     6a4:	02a888b3          	mul	a7,a7,a0
     6a8:	008f8fb3          	add	t6,t6,s0
     6ac:	ffe78403          	lb	s0,-2(a5)
     6b0:	02ad8db3          	mul	s11,s11,a0
     6b4:	011f0f33          	add	t5,t5,a7
     6b8:	fff78883          	lb	a7,-1(a5)
     6bc:	02a40433          	mul	s0,s0,a0
     6c0:	01be8eb3          	add	t4,t4,s11
     6c4:	02a888b3          	mul	a7,a7,a0
     6c8:	008e0e33          	add	t3,t3,s0
     6cc:	01130333          	add	t1,t1,a7
            for (uint32_t ic = 0; ic < c_in; ++ic) {
     6d0:	f90b1ae3          	bne	s6,a6,664 <conv1d_mac.constprop.0+0x214>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     6d4:	001c8c93          	addi	s9,s9,1
     6d8:	012686b3          	add	a3,a3,s2
     6dc:	014c0c33          	add	s8,s8,s4
     6e0:	012b0b33          	add	s6,s6,s2
     6e4:	f7acece3          	bltu	s9,s10,65c <conv1d_mac.constprop.0+0x20c>
     6e8:	00812403          	lw	s0,8(sp)
            out[pos * c_out + oc] = sums[oc];
     6ec:	00972023          	sw	s1,0(a4)
     6f0:	00772223          	sw	t2,4(a4)
     6f4:	00572423          	sw	t0,8(a4)
     6f8:	01f72623          	sw	t6,12(a4)
     6fc:	01e72823          	sw	t5,16(a4)
     700:	01d72a23          	sw	t4,20(a4)
     704:	01c72c23          	sw	t3,24(a4)
     708:	00672e23          	sw	t1,28(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     70c:	00060693          	mv	a3,a2
     710:	02070713          	addi	a4,a4,32
     714:	fffb8b93          	addi	s7,s7,-1
     718:	eec594e3          	bne	a1,a2,600 <conv1d_mac.constprop.0+0x1b0>
}
     71c:	03c12403          	lw	s0,60(sp)
     720:	03812483          	lw	s1,56(sp)
     724:	03412903          	lw	s2,52(sp)
     728:	03012983          	lw	s3,48(sp)
     72c:	02c12a03          	lw	s4,44(sp)
     730:	02812a83          	lw	s5,40(sp)
     734:	02412b03          	lw	s6,36(sp)
     738:	02012b83          	lw	s7,32(sp)
     73c:	01c12c03          	lw	s8,28(sp)
     740:	01812c83          	lw	s9,24(sp)
     744:	01412d03          	lw	s10,20(sp)
     748:	01012d83          	lw	s11,16(sp)
     74c:	04010113          	addi	sp,sp,64
     750:	00008067          	ret
     754:	00070793          	mv	a5,a4
     758:	d41ff06f          	j	498 <conv1d_mac.constprop.0+0x48>
     75c:	00008067          	ret
     760:	00168613          	addi	a2,a3,1
        int32_t sums[MAX_C] = {0};
     764:	00000313          	li	t1,0
     768:	00000e13          	li	t3,0
     76c:	00000e93          	li	t4,0
     770:	00000f13          	li	t5,0
     774:	00000f93          	li	t6,0
     778:	00000293          	li	t0,0
     77c:	00000393          	li	t2,0
     780:	00000493          	li	s1,0
     784:	f69ff06f          	j	6ec <conv1d_mac.constprop.0+0x29c>

00000788 <conv1d_mac.constprop.1>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     788:	22058463          	beqz	a1,9b0 <conv1d_mac.constprop.1+0x228>
static __attribute__((noinline)) void conv1d_mac(
     78c:	fc010113          	addi	sp,sp,-64
     790:	800007b7          	lui	a5,0x80000
     794:	03412623          	sw	s4,44(sp)
     798:	01812e23          	sw	s8,28(sp)
     79c:	80001a37          	lui	s4,0x80001
     7a0:	80006c37          	lui	s8,0x80006
     7a4:	0c078793          	addi	a5,a5,192 # 800000c0 <weights>
     7a8:	03512423          	sw	s5,40(sp)
     7ac:	03612223          	sw	s6,36(sp)
     7b0:	03712023          	sw	s7,32(sp)
     7b4:	01912c23          	sw	s9,24(sp)
     7b8:	02812e23          	sw	s0,60(sp)
     7bc:	02912c23          	sw	s1,56(sp)
     7c0:	03212a23          	sw	s2,52(sp)
     7c4:	03312823          	sw	s3,48(sp)
     7c8:	01a12a23          	sw	s10,20(sp)
     7cc:	01b12823          	sw	s11,16(sp)
     7d0:	00050c93          	mv	s9,a0
     7d4:	ff958b93          	addi	s7,a1,-7
     7d8:	0c0a0a13          	addi	s4,s4,192 # 800010c0 <acc_buf>
     7dc:	0d4c0c13          	addi	s8,s8,212 # 800060d4 <buf_a>
     7e0:	00f12623          	sw	a5,12(sp)
     7e4:	00750b13          	addi	s6,a0,7
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     7e8:	ff900a93          	li	s5,-7
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     7ec:	41500533          	neg	a0,s5
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     7f0:	01000993          	li	s3,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
     7f4:	000acc63          	bltz	s5,80c <conv1d_mac.constprop.1+0x84>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     7f8:	00fa8793          	addi	a5,s5,15
     7fc:	1b97c463          	blt	a5,s9,9a4 <conv1d_mac.constprop.1+0x21c>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     800:	000b0993          	mv	s3,s6
     804:	00000513          	li	a0,0
     808:	160b0463          	beqz	s6,970 <conv1d_mac.constprop.1+0x1e8>
     80c:	00c12703          	lw	a4,12(sp)
     810:	007a8593          	addi	a1,s5,7
     814:	00a585b3          	add	a1,a1,a0
     818:	00259593          	slli	a1,a1,0x2
     81c:	00451793          	slli	a5,a0,0x4
     820:	018585b3          	add	a1,a1,s8
     824:	00e787b3          	add	a5,a5,a4
        int32_t sums[MAX_C] = {0};
     828:	00000693          	li	a3,0
     82c:	00000813          	li	a6,0
     830:	00000893          	li	a7,0
     834:	00000313          	li	t1,0
                const int32_t a = in_ptr[ic];
     838:	fe458703          	lb	a4,-28(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     83c:	00078d03          	lb	s10,0(a5)
     840:	00278f03          	lb	t5,2(a5)
                const int32_t a = in_ptr[ic];
     844:	fe558283          	lb	t0,-27(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     848:	02ed0d33          	mul	s10,s10,a4
     84c:	00678e03          	lb	t3,6(a5)
     850:	00378903          	lb	s2,3(a5)
     854:	00178603          	lb	a2,1(a5)
     858:	00478e83          	lb	t4,4(a5)
     85c:	00578383          	lb	t2,5(a5)
                const int32_t a = in_ptr[ic];
     860:	fe658f83          	lb	t6,-26(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     864:	02ef0f33          	mul	t5,t5,a4
     868:	00778483          	lb	s1,7(a5)
     86c:	00878403          	lb	s0,8(a5)
     870:	006d0d33          	add	s10,s10,t1
     874:	00978303          	lb	t1,9(a5)
     878:	00b78d83          	lb	s11,11(a5)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     87c:	00150513          	addi	a0,a0,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     880:	025e0e33          	mul	t3,t3,t0
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     884:	00458593          	addi	a1,a1,4
     888:	01078793          	addi	a5,a5,16
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     88c:	010f0f33          	add	t5,t5,a6
     890:	02e60633          	mul	a2,a2,a4
     894:	01cf0e33          	add	t3,t5,t3
     898:	02e90733          	mul	a4,s2,a4
                const int32_t a = in_ptr[ic];
     89c:	fe358903          	lb	s2,-29(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
     8a0:	01160633          	add	a2,a2,a7
     8a4:	ffa78883          	lb	a7,-6(a5)
     8a8:	025383b3          	mul	t2,t2,t0
     8ac:	00d70833          	add	a6,a4,a3
     8b0:	ffc78683          	lb	a3,-4(a5)
     8b4:	fff78703          	lb	a4,-1(a5)
     8b8:	025e8eb3          	mul	t4,t4,t0
     8bc:	00760633          	add	a2,a2,t2
     8c0:	ffe78383          	lb	t2,-2(a5)
     8c4:	03f30333          	mul	t1,t1,t6
     8c8:	01dd0eb3          	add	t4,s10,t4
     8cc:	ffd78d03          	lb	s10,-3(a5)
     8d0:	025482b3          	mul	t0,s1,t0
     8d4:	03f40f33          	mul	t5,s0,t6
     8d8:	005802b3          	add	t0,a6,t0
     8dc:	03f888b3          	mul	a7,a7,t6
     8e0:	01ee8833          	add	a6,t4,t5
     8e4:	00660eb3          	add	t4,a2,t1
     8e8:	03268333          	mul	t1,a3,s2
     8ec:	011e0633          	add	a2,t3,a7
     8f0:	03fd8db3          	mul	s11,s11,t6
     8f4:	00680333          	add	t1,a6,t1
     8f8:	032d08b3          	mul	a7,s10,s2
     8fc:	01b286b3          	add	a3,t0,s11
     900:	03238833          	mul	a6,t2,s2
     904:	011e88b3          	add	a7,t4,a7
     908:	03270733          	mul	a4,a4,s2
     90c:	01060833          	add	a6,a2,a6
     910:	00e686b3          	add	a3,a3,a4
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
     914:	f33562e3          	bltu	a0,s3,838 <conv1d_mac.constprop.1+0xb0>
            out[pos * c_out + oc] = sums[oc];
     918:	006a2023          	sw	t1,0(s4)
     91c:	011a2223          	sw	a7,4(s4)
     920:	010a2423          	sw	a6,8(s4)
     924:	00da2623          	sw	a3,12(s4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     928:	001a8a93          	addi	s5,s5,1
     92c:	010a0a13          	addi	s4,s4,16
     930:	fffb0b13          	addi	s6,s6,-1
     934:	eb5b9ce3          	bne	s7,s5,7ec <conv1d_mac.constprop.1+0x64>
}
     938:	03c12403          	lw	s0,60(sp)
     93c:	03812483          	lw	s1,56(sp)
     940:	03412903          	lw	s2,52(sp)
     944:	03012983          	lw	s3,48(sp)
     948:	02c12a03          	lw	s4,44(sp)
     94c:	02812a83          	lw	s5,40(sp)
     950:	02412b03          	lw	s6,36(sp)
     954:	02012b83          	lw	s7,32(sp)
     958:	01c12c03          	lw	s8,28(sp)
     95c:	01812c83          	lw	s9,24(sp)
     960:	01412d03          	lw	s10,20(sp)
     964:	01012d83          	lw	s11,16(sp)
     968:	04010113          	addi	sp,sp,64
     96c:	00008067          	ret
        int32_t sums[MAX_C] = {0};
     970:	00000693          	li	a3,0
     974:	00000813          	li	a6,0
     978:	00000893          	li	a7,0
     97c:	00000313          	li	t1,0
            out[pos * c_out + oc] = sums[oc];
     980:	006a2023          	sw	t1,0(s4)
     984:	011a2223          	sw	a7,4(s4)
     988:	010a2423          	sw	a6,8(s4)
     98c:	00da2623          	sw	a3,12(s4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     990:	001a8a93          	addi	s5,s5,1
     994:	010a0a13          	addi	s4,s4,16
     998:	fffb0b13          	addi	s6,s6,-1
     99c:	e55b98e3          	bne	s7,s5,7ec <conv1d_mac.constprop.1+0x64>
     9a0:	f99ff06f          	j	938 <conv1d_mac.constprop.1+0x1b0>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
     9a4:	00000513          	li	a0,0
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
     9a8:	01000993          	li	s3,16
     9ac:	e61ff06f          	j	80c <conv1d_mac.constprop.1+0x84>
     9b0:	00008067          	ret

000009b4 <bench_conv.constprop.1>:
#endif

static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
                       uint32_t stride, int32_t clamp_min) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    uint32_t state = UINT32_C(0x6432a567) + id;
     9b4:	6432a7b7          	lui	a5,0x6432a
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
     9b8:	fc010113          	addi	sp,sp,-64
     9bc:	800066b7          	lui	a3,0x80006
    uint32_t state = UINT32_C(0x6432a567) + id;
     9c0:	56778793          	addi	a5,a5,1383 # 6432a567 <__neorv32_ram_size+0x6431a567>
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
     9c4:	02812c23          	sw	s0,56(sp)
     9c8:	02912a23          	sw	s1,52(sp)
     9cc:	03212823          	sw	s2,48(sp)
     9d0:	00058413          	mv	s0,a1
    fill_i8(buf_a, len_in * c_in, &state);
     9d4:	00259913          	slli	s2,a1,0x2
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
     9d8:	00050493          	mv	s1,a0
     9dc:	0d468693          	addi	a3,a3,212 # 800060d4 <buf_a>
    uint32_t state = UINT32_C(0x6432a567) + id;
     9e0:	00f507b3          	add	a5,a0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9e4:	3c6ef5b7          	lui	a1,0x3c6ef
     9e8:	00196537          	lui	a0,0x196
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
     9ec:	02112e23          	sw	ra,60(sp)
     9f0:	03312623          	sw	s3,44(sp)
     9f4:	03412423          	sw	s4,40(sp)
     9f8:	00d90833          	add	a6,s2,a3
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     9fc:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     a00:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     a04:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     a08:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a0c:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a10:	0187d713          	srli	a4,a5,0x18
     a14:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
     a18:	fee68fa3          	sb	a4,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
     a1c:	ff0694e3          	bne	a3,a6,a04 <bench_conv.constprop.1+0x50>
     a20:	800006b7          	lui	a3,0x80000
     a24:	0c068693          	addi	a3,a3,192 # 800000c0 <weights>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a28:	001965b7          	lui	a1,0x196
     a2c:	3c6ef537          	lui	a0,0x3c6ef
     a30:	10068813          	addi	a6,a3,256
     a34:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     a38:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     a3c:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     a40:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a44:	00a787b3          	add	a5,a5,a0
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a48:	0187d713          	srli	a4,a5,0x18
     a4c:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
     a50:	fee68fa3          	sb	a4,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
     a54:	ff0694e3          	bne	a3,a6,a3c <bench_conv.constprop.1+0x88>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a58:	02b787b3          	mul	a5,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a5c:	88018313          	addi	t1,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a60:	400008b7          	lui	a7,0x40000
     a64:	80000837          	lui	a6,0x80000
     a68:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     a6c:	800006b7          	lui	a3,0x80000
     a70:	00068693          	mv	a3,a3
     a74:	00c12e23          	sw	a2,28(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a78:	00a787b3          	add	a5,a5,a0
     a7c:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     a80:	0147d793          	srli	a5,a5,0x14
     a84:	80078793          	addi	a5,a5,-2048
     a88:	00f32023          	sw	a5,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a8c:	00a70733          	add	a4,a4,a0
     a90:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     a94:	00271713          	slli	a4,a4,0x2
     a98:	00275713          	srli	a4,a4,0x2
     a9c:	01176733          	or	a4,a4,a7
     aa0:	00e82023          	sw	a4,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     aa4:	00a787b3          	add	a5,a5,a0
     aa8:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     aac:	0187d793          	srli	a5,a5,0x18
     ab0:	0077f793          	andi	a5,a5,7
     ab4:	00578793          	addi	a5,a5,5
     ab8:	00f6a023          	sw	a5,0(a3) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     abc:	00a707b3          	add	a5,a4,a0
     ac0:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     ac4:	0147d793          	srli	a5,a5,0x14
     ac8:	80078793          	addi	a5,a5,-2048
     acc:	00f32223          	sw	a5,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ad0:	00a70733          	add	a4,a4,a0
     ad4:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     ad8:	00271713          	slli	a4,a4,0x2
     adc:	00275713          	srli	a4,a4,0x2
     ae0:	01176733          	or	a4,a4,a7
     ae4:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     ae8:	00a787b3          	add	a5,a5,a0
     aec:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     af0:	0187d793          	srli	a5,a5,0x18
     af4:	0077f793          	andi	a5,a5,7
     af8:	00578793          	addi	a5,a5,5
     afc:	00f6a223          	sw	a5,4(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b00:	00a707b3          	add	a5,a4,a0
     b04:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b08:	0147d793          	srli	a5,a5,0x14
     b0c:	80078793          	addi	a5,a5,-2048
     b10:	00f32423          	sw	a5,8(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b14:	00a70733          	add	a4,a4,a0
     b18:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b1c:	00271713          	slli	a4,a4,0x2
     b20:	00275713          	srli	a4,a4,0x2
     b24:	01176733          	or	a4,a4,a7
     b28:	00e82423          	sw	a4,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b2c:	00a787b3          	add	a5,a5,a0
     b30:	02b78733          	mul	a4,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b34:	0187d793          	srli	a5,a5,0x18
     b38:	0077f793          	andi	a5,a5,7
     b3c:	00578793          	addi	a5,a5,5
     b40:	00f6a423          	sw	a5,8(a3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b44:	00a707b3          	add	a5,a4,a0
     b48:	02b78733          	mul	a4,a5,a1
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
     b4c:	0147d793          	srli	a5,a5,0x14
     b50:	80078793          	addi	a5,a5,-2048
     b54:	00f32623          	sw	a5,12(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b58:	00a70733          	add	a4,a4,a0
     b5c:	02b707b3          	mul	a5,a4,a1
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
     b60:	00271713          	slli	a4,a4,0x2
     b64:	00275713          	srli	a4,a4,0x2
     b68:	01176733          	or	a4,a4,a7
     b6c:	00e82623          	sw	a4,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     b70:	00a787b3          	add	a5,a5,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
     b74:	0187d793          	srli	a5,a5,0x18
     b78:	0077f793          	andi	a5,a5,7
     b7c:	00578793          	addi	a5,a5,5
     b80:	00f6a623          	sw	a5,12(a3)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b84:	b00029f3          	csrr	s3,mcycle
    fill_i8(weights, KERNEL * c_in * c_out, &state);
    fill_qparams(c_out, &state);
    const uint32_t t0 = cycle();
    conv1d_mac(buf_a, weights, acc_buf, len_in, len_out, c_in, c_out, stride);
     b88:	00040593          	mv	a1,s0
     b8c:	00040513          	mv	a0,s0
     b90:	bf9ff0ef          	jal	788 <conv1d_mac.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     b94:	b0002a73          	csrr	s4,mcycle
    const uint32_t t1 = cycle();
    requantize_i32(acc_buf, buf_out, len_out, c_out, clamp_min);
     b98:	01c12583          	lw	a1,28(sp)
     b9c:	00040513          	mv	a0,s0
     ba0:	e20ff0ef          	jal	1c0 <requantize_i32.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ba4:	b00025f3          	csrr	a1,mcycle
    const uint32_t t2 = cycle();
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     ba8:	800056b7          	lui	a3,0x80005
     bac:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
     bb0:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     bb4:	01000637          	lui	a2,0x1000
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     bb8:	413a09b3          	sub	s3,s4,s3
     bbc:	414585b3          	sub	a1,a1,s4
    for (uint32_t i = 0; i < count; ++i)
     bc0:	00d90933          	add	s2,s2,a3
    uint32_t hash = UINT32_C(2166136261);
     bc4:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     bc8:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
     bcc:	0006c703          	lbu	a4,0(a3)
    for (uint32_t i = 0; i < count; ++i)
     bd0:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     bd4:	00f747b3          	xor	a5,a4,a5
     bd8:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
     bdc:	fed918e3          	bne	s2,a3,bcc <bench_conv.constprop.1+0x218>
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     be0:	00b12223          	sw	a1,4(sp)
     be4:	00400813          	li	a6,4
     be8:	000025b7          	lui	a1,0x2
     bec:	00f12423          	sw	a5,8(sp)
     bf0:	01312023          	sw	s3,0(sp)
     bf4:	00048613          	mv	a2,s1
     bf8:	00040713          	mv	a4,s0
     bfc:	00040693          	mv	a3,s0
     c00:	00080793          	mv	a5,a6
     c04:	51c58593          	addi	a1,a1,1308 # 251c <__fini_array_end>
     c08:	00100893          	li	a7,1
     c0c:	fff50537          	lui	a0,0xfff50
     c10:	045010ef          	jal	2454 <neorv32_uart_printf>
        id, len_in, len_out, c_in, c_out, stride, t1 - t0, t2 - t1, fnv1a(buf_out, len_out * c_out));
}
     c14:	03c12083          	lw	ra,60(sp)
     c18:	03812403          	lw	s0,56(sp)
     c1c:	03412483          	lw	s1,52(sp)
     c20:	03012903          	lw	s2,48(sp)
     c24:	02c12983          	lw	s3,44(sp)
     c28:	02812a03          	lw	s4,40(sp)
     c2c:	04010113          	addi	sp,sp,64
     c30:	00008067          	ret

00000c34 <requantize_i32.constprop.0>:
    for (uint32_t pos = 0; pos < len; ++pos) {
     c34:	4e050a63          	beqz	a0,1128 <requantize_i32.constprop.0+0x4f4>
    const int32_t corrected = raw + q_bias[ch];
     c38:	88018713          	addi	a4,gp,-1920 # 80000080 <q_bias>
     c3c:	00072683          	lw	a3,0(a4)
static __attribute__((noinline)) void requantize_i32(
     c40:	f7010113          	addi	sp,sp,-144
    const uint32_t shift = q_shift[ch];
     c44:	800007b7          	lui	a5,0x80000
    const int32_t corrected = raw + q_bias[ch];
     c48:	02d12c23          	sw	a3,56(sp)
     c4c:	00472683          	lw	a3,4(a4)
    const uint32_t shift = q_shift[ch];
     c50:	00078793          	mv	a5,a5
     c54:	0187a383          	lw	t2,24(a5) # 80000018 <q_shift+0x18>
    const int32_t corrected = raw + q_bias[ch];
     c58:	02d12023          	sw	a3,32(sp)
     c5c:	00872683          	lw	a3,8(a4)
static __attribute__((noinline)) void requantize_i32(
     c60:	07412e23          	sw	s4,124(sp)
    const uint32_t shift = q_shift[ch];
     c64:	0007aa03          	lw	s4,0(a5)
    const int32_t corrected = raw + q_bias[ch];
     c68:	02d12823          	sw	a3,48(sp)
     c6c:	00c72683          	lw	a3,12(a4)
static __attribute__((noinline)) void requantize_i32(
     c70:	09312023          	sw	s3,128(sp)
    const uint32_t shift = q_shift[ch];
     c74:	0047a983          	lw	s3,4(a5)
    const int32_t corrected = raw + q_bias[ch];
     c78:	02d12e23          	sw	a3,60(sp)
     c7c:	01072683          	lw	a3,16(a4)
static __attribute__((noinline)) void requantize_i32(
     c80:	09212223          	sw	s2,132(sp)
     c84:	07512c23          	sw	s5,120(sp)
    const uint32_t shift = q_shift[ch];
     c88:	0087a903          	lw	s2,8(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     c8c:	00100a93          	li	s5,1
    const int32_t corrected = raw + q_bias[ch];
     c90:	04d12423          	sw	a3,72(sp)
     c94:	01472683          	lw	a3,20(a4)
static __attribute__((noinline)) void requantize_i32(
     c98:	08912423          	sw	s1,136(sp)
     c9c:	07712823          	sw	s7,112(sp)
    const uint32_t shift = q_shift[ch];
     ca0:	00c7a483          	lw	s1,12(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     ca4:	014a9fb3          	sll	t6,s5,s4
     ca8:	007a9bb3          	sll	s7,s5,t2
static __attribute__((noinline)) void requantize_i32(
     cac:	08812623          	sw	s0,140(sp)
     cb0:	07612a23          	sw	s6,116(sp)
    const uint32_t shift = q_shift[ch];
     cb4:	0107a403          	lw	s0,16(a5)
static __attribute__((noinline)) void requantize_i32(
     cb8:	07812623          	sw	s8,108(sp)
     cbc:	07912423          	sw	s9,104(sp)
     cc0:	07a12223          	sw	s10,100(sp)
     cc4:	07b12023          	sw	s11,96(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     cc8:	013a9f33          	sll	t5,s5,s3
     ccc:	fffb8b93          	addi	s7,s7,-1
     cd0:	ffff8f93          	addi	t6,t6,-1
    const uint32_t shift = q_shift[ch];
     cd4:	01c7a283          	lw	t0,28(a5)
     cd8:	00551b13          	slli	s6,a0,0x5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     cdc:	012a9db3          	sll	s11,s5,s2
    const uint32_t shift = q_shift[ch];
     ce0:	0147a503          	lw	a0,20(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     ce4:	ffff0f13          	addi	t5,t5,-1
    const int32_t corrected = raw + q_bias[ch];
     ce8:	04d12823          	sw	a3,80(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     cec:	01712c23          	sw	s7,24(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     cf0:	001fdb93          	srli	s7,t6,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     cf4:	009a9d33          	sll	s10,s5,s1
     cf8:	fffd8d93          	addi	s11,s11,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     cfc:	03712a23          	sw	s7,52(sp)
     d00:	001f5b93          	srli	s7,t5,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     d04:	008a9cb3          	sll	s9,s5,s0
     d08:	fffd0d13          	addi	s10,s10,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     d0c:	01712e23          	sw	s7,28(sp)
     d10:	001ddb93          	srli	s7,s11,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     d14:	fffc8c93          	addi	s9,s9,-1
     d18:	00aa9c33          	sll	s8,s5,a0
    const uint32_t threshold = (mask >> 1) + (high < 0);
     d1c:	03712623          	sw	s7,44(sp)
     d20:	001d5b93          	srli	s7,s10,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     d24:	fffc0c13          	addi	s8,s8,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     d28:	05712023          	sw	s7,64(sp)
     d2c:	001cdb93          	srli	s7,s9,0x1
     d30:	05712623          	sw	s7,76(sp)
     d34:	001c5b93          	srli	s7,s8,0x1
     d38:	05712a23          	sw	s7,84(sp)
     d3c:	01812b83          	lw	s7,24(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     d40:	005a9ab3          	sll	s5,s5,t0
    const int32_t corrected = raw + q_bias[ch];
     d44:	01872683          	lw	a3,24(a4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     d48:	fffa8a93          	addi	s5,s5,-1
    const int32_t corrected = raw + q_bias[ch];
     d4c:	01c72703          	lw	a4,28(a4)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     d50:	01512223          	sw	s5,4(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     d54:	001bdb93          	srli	s7,s7,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
     d58:	800007b7          	lui	a5,0x80000
     d5c:	04078793          	addi	a5,a5,64 # 80000040 <q_mult>
    const uint32_t threshold = (mask >> 1) + (high < 0);
     d60:	05712e23          	sw	s7,92(sp)
     d64:	00412b83          	lw	s7,4(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     d68:	0007ae83          	lw	t4,0(a5)
     d6c:	0047ae03          	lw	t3,4(a5)
     d70:	0087a303          	lw	t1,8(a5)
     d74:	00c7a883          	lw	a7,12(a5)
     d78:	0107a803          	lw	a6,16(a5)
     d7c:	0147a603          	lw	a2,20(a5)
    const int32_t corrected = raw + q_bias[ch];
     d80:	04d12c23          	sw	a3,88(sp)
     d84:	02e12423          	sw	a4,40(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
     d88:	0187a683          	lw	a3,24(a5)
     d8c:	01c7a703          	lw	a4,28(a5)
     d90:	800017b7          	lui	a5,0x80001
     d94:	0c078793          	addi	a5,a5,192 # 800010c0 <acc_buf>
     d98:	00fb0b33          	add	s6,s6,a5
     d9c:	80005ab7          	lui	s5,0x80005
    const uint32_t threshold = (mask >> 1) + (high < 0);
     da0:	001bdb93          	srli	s7,s7,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     da4:	01912823          	sw	s9,16(sp)
     da8:	01812a23          	sw	s8,20(sp)
     dac:	05612223          	sw	s6,68(sp)
     db0:	01b12423          	sw	s11,8(sp)
     db4:	01a12623          	sw	s10,12(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
     db8:	03712223          	sw	s7,36(sp)
     dbc:	0d0a8b13          	addi	s6,s5,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     dc0:	40000c37          	lui	s8,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     dc4:	07f00c93          	li	s9,127
    const int32_t corrected = raw + q_bias[ch];
     dc8:	03812a83          	lw	s5,56(sp)
     dcc:	0007ad03          	lw	s10,0(a5)
     dd0:	01aa8d33          	add	s10,s5,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     dd4:	03dd0bb3          	mul	s7,s10,t4
     dd8:	03dd1d33          	mulh	s10,s10,t4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     ddc:	018b8ab3          	add	s5,s7,s8
     de0:	017abbb3          	sltu	s7,s5,s7
     de4:	01fada93          	srli	s5,s5,0x1f
     de8:	01ab8bb3          	add	s7,s7,s10
     dec:	001b9b93          	slli	s7,s7,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
     df0:	03412d03          	lw	s10,52(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     df4:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     df8:	01fadb93          	srli	s7,s5,0x1f
     dfc:	01ab8bb3          	add	s7,s7,s10
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     e00:	015ffd33          	and	s10,t6,s5
     e04:	01abbbb3          	sltu	s7,s7,s10
     e08:	414adab3          	sra	s5,s5,s4
     e0c:	015b8ab3          	add	s5,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     e10:	00058b93          	mv	s7,a1
     e14:	00bac863          	blt	s5,a1,e24 <requantize_i32.constprop.0+0x1f0>
     e18:	07f00b93          	li	s7,127
     e1c:	015cc463          	blt	s9,s5,e24 <requantize_i32.constprop.0+0x1f0>
     e20:	000a8b93          	mv	s7,s5
    const int32_t corrected = raw + q_bias[ch];
     e24:	02012a83          	lw	s5,32(sp)
     e28:	0047ad03          	lw	s10,4(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     e2c:	017b0023          	sb	s7,0(s6)
    const int32_t corrected = raw + q_bias[ch];
     e30:	01aa8d33          	add	s10,s5,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     e34:	03cd0bb3          	mul	s7,s10,t3
     e38:	03cd1d33          	mulh	s10,s10,t3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     e3c:	018b8ab3          	add	s5,s7,s8
     e40:	017abbb3          	sltu	s7,s5,s7
     e44:	01fada93          	srli	s5,s5,0x1f
     e48:	01ab8bb3          	add	s7,s7,s10
     e4c:	001b9b93          	slli	s7,s7,0x1
     e50:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     e54:	01c12b83          	lw	s7,28(sp)
     e58:	01fadd13          	srli	s10,s5,0x1f
     e5c:	017d0d33          	add	s10,s10,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     e60:	015f7bb3          	and	s7,t5,s5
     e64:	017d3bb3          	sltu	s7,s10,s7
     e68:	413adab3          	sra	s5,s5,s3
     e6c:	015b8ab3          	add	s5,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     e70:	00058b93          	mv	s7,a1
     e74:	00bac863          	blt	s5,a1,e84 <requantize_i32.constprop.0+0x250>
     e78:	07f00b93          	li	s7,127
     e7c:	015cc463          	blt	s9,s5,e84 <requantize_i32.constprop.0+0x250>
     e80:	000a8b93          	mv	s7,s5
    const int32_t corrected = raw + q_bias[ch];
     e84:	03012a83          	lw	s5,48(sp)
     e88:	0087ad03          	lw	s10,8(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     e8c:	017b00a3          	sb	s7,1(s6)
    const int32_t corrected = raw + q_bias[ch];
     e90:	01aa8d33          	add	s10,s5,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     e94:	026d0bb3          	mul	s7,s10,t1
     e98:	026d1d33          	mulh	s10,s10,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     e9c:	018b8ab3          	add	s5,s7,s8
     ea0:	017abbb3          	sltu	s7,s5,s7
     ea4:	01fada93          	srli	s5,s5,0x1f
     ea8:	01ab8bb3          	add	s7,s7,s10
     eac:	001b9b93          	slli	s7,s7,0x1
     eb0:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     eb4:	02c12b83          	lw	s7,44(sp)
     eb8:	01fadd13          	srli	s10,s5,0x1f
     ebc:	017d0d33          	add	s10,s10,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     ec0:	00812b83          	lw	s7,8(sp)
     ec4:	015bfbb3          	and	s7,s7,s5
     ec8:	017d3bb3          	sltu	s7,s10,s7
     ecc:	412adab3          	sra	s5,s5,s2
     ed0:	015b8ab3          	add	s5,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     ed4:	00058b93          	mv	s7,a1
     ed8:	00bac863          	blt	s5,a1,ee8 <requantize_i32.constprop.0+0x2b4>
     edc:	07f00b93          	li	s7,127
     ee0:	015cc463          	blt	s9,s5,ee8 <requantize_i32.constprop.0+0x2b4>
     ee4:	000a8b93          	mv	s7,s5
    const int32_t corrected = raw + q_bias[ch];
     ee8:	03c12a83          	lw	s5,60(sp)
     eec:	00c7ad03          	lw	s10,12(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     ef0:	017b0123          	sb	s7,2(s6)
    const int32_t corrected = raw + q_bias[ch];
     ef4:	01aa8d33          	add	s10,s5,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     ef8:	031d0bb3          	mul	s7,s10,a7
     efc:	031d1d33          	mulh	s10,s10,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     f00:	018b8ab3          	add	s5,s7,s8
     f04:	017abbb3          	sltu	s7,s5,s7
     f08:	01fada93          	srli	s5,s5,0x1f
     f0c:	01ab8bb3          	add	s7,s7,s10
     f10:	001b9b93          	slli	s7,s7,0x1
     f14:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     f18:	04012b83          	lw	s7,64(sp)
     f1c:	01fadd13          	srli	s10,s5,0x1f
     f20:	017d0d33          	add	s10,s10,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     f24:	00c12b83          	lw	s7,12(sp)
     f28:	015bfbb3          	and	s7,s7,s5
     f2c:	017d3bb3          	sltu	s7,s10,s7
     f30:	409adab3          	sra	s5,s5,s1
     f34:	015b8ab3          	add	s5,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     f38:	00058b93          	mv	s7,a1
     f3c:	00bac863          	blt	s5,a1,f4c <requantize_i32.constprop.0+0x318>
     f40:	07f00b93          	li	s7,127
     f44:	015cc463          	blt	s9,s5,f4c <requantize_i32.constprop.0+0x318>
     f48:	000a8b93          	mv	s7,s5
    const int32_t corrected = raw + q_bias[ch];
     f4c:	04812a83          	lw	s5,72(sp)
     f50:	0107ad03          	lw	s10,16(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     f54:	017b01a3          	sb	s7,3(s6)
    const int32_t corrected = raw + q_bias[ch];
     f58:	01aa8d33          	add	s10,s5,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     f5c:	030d0bb3          	mul	s7,s10,a6
     f60:	030d1d33          	mulh	s10,s10,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     f64:	018b8ab3          	add	s5,s7,s8
     f68:	017abbb3          	sltu	s7,s5,s7
     f6c:	01fada93          	srli	s5,s5,0x1f
     f70:	01ab8bb3          	add	s7,s7,s10
     f74:	001b9b93          	slli	s7,s7,0x1
     f78:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     f7c:	04c12b83          	lw	s7,76(sp)
     f80:	01fadd13          	srli	s10,s5,0x1f
     f84:	017d0d33          	add	s10,s10,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     f88:	01012b83          	lw	s7,16(sp)
     f8c:	015bfbb3          	and	s7,s7,s5
     f90:	017d3bb3          	sltu	s7,s10,s7
     f94:	408adab3          	sra	s5,s5,s0
     f98:	015b8ab3          	add	s5,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
     f9c:	00058b93          	mv	s7,a1
     fa0:	00bac863          	blt	s5,a1,fb0 <requantize_i32.constprop.0+0x37c>
     fa4:	07f00b93          	li	s7,127
     fa8:	015cc463          	blt	s9,s5,fb0 <requantize_i32.constprop.0+0x37c>
     fac:	000a8b93          	mv	s7,s5
    const int32_t corrected = raw + q_bias[ch];
     fb0:	05012a83          	lw	s5,80(sp)
     fb4:	0147ad03          	lw	s10,20(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
     fb8:	017b0223          	sb	s7,4(s6)
    const int32_t corrected = raw + q_bias[ch];
     fbc:	01aa8d33          	add	s10,s5,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
     fc0:	02cd0bb3          	mul	s7,s10,a2
     fc4:	02cd1d33          	mulh	s10,s10,a2
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     fc8:	018b8ab3          	add	s5,s7,s8
     fcc:	017abbb3          	sltu	s7,s5,s7
     fd0:	01fada93          	srli	s5,s5,0x1f
     fd4:	01ab8bb3          	add	s7,s7,s10
     fd8:	001b9b93          	slli	s7,s7,0x1
     fdc:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
     fe0:	05412b83          	lw	s7,84(sp)
     fe4:	01fadd13          	srli	s10,s5,0x1f
     fe8:	017d0d33          	add	s10,s10,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
     fec:	01412b83          	lw	s7,20(sp)
     ff0:	015bfbb3          	and	s7,s7,s5
     ff4:	017d3bb3          	sltu	s7,s10,s7
     ff8:	40aadab3          	sra	s5,s5,a0
     ffc:	015b8ab3          	add	s5,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1000:	00058b93          	mv	s7,a1
    1004:	00bac863          	blt	s5,a1,1014 <requantize_i32.constprop.0+0x3e0>
    1008:	07f00b93          	li	s7,127
    100c:	015cc463          	blt	s9,s5,1014 <requantize_i32.constprop.0+0x3e0>
    1010:	000a8b93          	mv	s7,s5
    const int32_t corrected = raw + q_bias[ch];
    1014:	05812a83          	lw	s5,88(sp)
    1018:	0187ad03          	lw	s10,24(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    101c:	017b02a3          	sb	s7,5(s6)
    const int32_t corrected = raw + q_bias[ch];
    1020:	01aa8d33          	add	s10,s5,s10
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1024:	02dd0bb3          	mul	s7,s10,a3
    1028:	02dd1d33          	mulh	s10,s10,a3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    102c:	018b8ab3          	add	s5,s7,s8
    1030:	017abbb3          	sltu	s7,s5,s7
    1034:	01fada93          	srli	s5,s5,0x1f
    1038:	01ab8bb3          	add	s7,s7,s10
    103c:	001b9b93          	slli	s7,s7,0x1
    1040:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1044:	05c12b83          	lw	s7,92(sp)
    1048:	01fadd13          	srli	s10,s5,0x1f
    104c:	017d0d33          	add	s10,s10,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1050:	01812b83          	lw	s7,24(sp)
    1054:	015bfbb3          	and	s7,s7,s5
    1058:	017d3bb3          	sltu	s7,s10,s7
    105c:	407adab3          	sra	s5,s5,t2
    1060:	015b8ab3          	add	s5,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1064:	00058b93          	mv	s7,a1
    1068:	00bac863          	blt	s5,a1,1078 <requantize_i32.constprop.0+0x444>
    106c:	07f00b93          	li	s7,127
    1070:	015cc463          	blt	s9,s5,1078 <requantize_i32.constprop.0+0x444>
    1074:	000a8b93          	mv	s7,s5
    const int32_t corrected = raw + q_bias[ch];
    1078:	02812a83          	lw	s5,40(sp)
    107c:	01c7ad83          	lw	s11,28(a5)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    1080:	017b0323          	sb	s7,6(s6)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1084:	00058d13          	mv	s10,a1
    const int32_t corrected = raw + q_bias[ch];
    1088:	01ba8db3          	add	s11,s5,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
    108c:	02ed8bb3          	mul	s7,s11,a4
    1090:	02ed9db3          	mulh	s11,s11,a4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1094:	018b8ab3          	add	s5,s7,s8
    1098:	017abbb3          	sltu	s7,s5,s7
    109c:	01fada93          	srli	s5,s5,0x1f
    10a0:	01bb8bb3          	add	s7,s7,s11
    10a4:	001b9b93          	slli	s7,s7,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    10a8:	02412d83          	lw	s11,36(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    10ac:	015b8ab3          	add	s5,s7,s5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    10b0:	01fadb93          	srli	s7,s5,0x1f
    10b4:	01bb8bb3          	add	s7,s7,s11
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    10b8:	00412d83          	lw	s11,4(sp)
    10bc:	015dfdb3          	and	s11,s11,s5
    10c0:	01bbbbb3          	sltu	s7,s7,s11
    10c4:	405adab3          	sra	s5,s5,t0
    10c8:	015b8bb3          	add	s7,s7,s5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    10cc:	00bbc863          	blt	s7,a1,10dc <requantize_i32.constprop.0+0x4a8>
    10d0:	07f00d13          	li	s10,127
    10d4:	017cc463          	blt	s9,s7,10dc <requantize_i32.constprop.0+0x4a8>
    10d8:	000b8d13          	mv	s10,s7
    for (uint32_t pos = 0; pos < len; ++pos) {
    10dc:	04412a83          	lw	s5,68(sp)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    10e0:	01ab03a3          	sb	s10,7(s6)
    for (uint32_t pos = 0; pos < len; ++pos) {
    10e4:	02078793          	addi	a5,a5,32
    10e8:	008b0b13          	addi	s6,s6,8
    10ec:	ccfa9ee3          	bne	s5,a5,dc8 <requantize_i32.constprop.0+0x194>
}
    10f0:	08c12403          	lw	s0,140(sp)
    10f4:	08812483          	lw	s1,136(sp)
    10f8:	08412903          	lw	s2,132(sp)
    10fc:	08012983          	lw	s3,128(sp)
    1100:	07c12a03          	lw	s4,124(sp)
    1104:	07812a83          	lw	s5,120(sp)
    1108:	07412b03          	lw	s6,116(sp)
    110c:	07012b83          	lw	s7,112(sp)
    1110:	06c12c03          	lw	s8,108(sp)
    1114:	06812c83          	lw	s9,104(sp)
    1118:	06412d03          	lw	s10,100(sp)
    111c:	06012d83          	lw	s11,96(sp)
    1120:	09010113          	addi	sp,sp,144
    1124:	00008067          	ret
    1128:	00008067          	ret

0000112c <bench_conv.constprop.0>:
    uint32_t state = UINT32_C(0x6432a567) + id;
    112c:	ffc58893          	addi	a7,a1,-4
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1130:	00058793          	mv	a5,a1
    fill_i8(buf_a, len_in * c_in, &state);
    1134:	011035b3          	snez	a1,a7
    1138:	40b005b3          	neg	a1,a1
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    113c:	fd010113          	addi	sp,sp,-48
    fill_i8(buf_a, len_in * c_in, &state);
    1140:	4045f593          	andi	a1,a1,1028
    1144:	800066b7          	lui	a3,0x80006
    uint32_t state = UINT32_C(0x6432a567) + id;
    1148:	6432a737          	lui	a4,0x6432a
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    114c:	02812423          	sw	s0,40(sp)
    fill_i8(buf_a, len_in * c_in, &state);
    1150:	40458593          	addi	a1,a1,1028
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1154:	00050413          	mv	s0,a0
    1158:	0d468693          	addi	a3,a3,212 # 800060d4 <buf_a>
    uint32_t state = UINT32_C(0x6432a567) + id;
    115c:	56770713          	addi	a4,a4,1383 # 6432a567 <__neorv32_ram_size+0x6431a567>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1160:	00196337          	lui	t1,0x196
    1164:	3c6ef837          	lui	a6,0x3c6ef
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1168:	02112623          	sw	ra,44(sp)
    116c:	02912223          	sw	s1,36(sp)
    1170:	03212023          	sw	s2,32(sp)
    1174:	0018b893          	seqz	a7,a7
    1178:	00d58533          	add	a0,a1,a3
    uint32_t state = UINT32_C(0x6432a567) + id;
    117c:	00e40733          	add	a4,s0,a4
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1180:	60d30313          	addi	t1,t1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1184:	35f80813          	addi	a6,a6,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1188:	02670733          	mul	a4,a4,t1
    for (uint32_t i = 0; i < count; ++i)
    118c:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1190:	01070733          	add	a4,a4,a6
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1194:	01875593          	srli	a1,a4,0x18
    1198:	f8058593          	addi	a1,a1,-128
        dst[i] = lcg_i8(state);
    119c:	feb68fa3          	sb	a1,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
    11a0:	fed514e3          	bne	a0,a3,1188 <bench_conv.constprop.0+0x5c>
    fill_i8(weights, KERNEL * c_in * c_out, &state);
    11a4:	fff88893          	addi	a7,a7,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    11a8:	2008f893          	andi	a7,a7,512
    11ac:	800005b7          	lui	a1,0x80000
    11b0:	20088893          	addi	a7,a7,512
    11b4:	0c058593          	addi	a1,a1,192 # 800000c0 <weights>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11b8:	001966b7          	lui	a3,0x196
    11bc:	3c6ef537          	lui	a0,0x3c6ef
    11c0:	00b888b3          	add	a7,a7,a1
    11c4:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
    11c8:	35f50513          	addi	a0,a0,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    11cc:	02d70733          	mul	a4,a4,a3
    for (uint32_t i = 0; i < count; ++i)
    11d0:	00158593          	addi	a1,a1,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11d4:	00a70733          	add	a4,a4,a0
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    11d8:	01875813          	srli	a6,a4,0x18
    11dc:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
    11e0:	ff058fa3          	sb	a6,-1(a1)
    for (uint32_t i = 0; i < count; ++i)
    11e4:	ff1594e3          	bne	a1,a7,11cc <bench_conv.constprop.0+0xa0>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11e8:	02d70733          	mul	a4,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    11ec:	88018313          	addi	t1,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    11f0:	40000e37          	lui	t3,0x40000
    11f4:	80000837          	lui	a6,0x80000
    11f8:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    11fc:	800005b7          	lui	a1,0x80000
    1200:	00058593          	mv	a1,a1
    1204:	00c12e23          	sw	a2,28(sp)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1208:	00a70733          	add	a4,a4,a0
    120c:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1210:	01475713          	srli	a4,a4,0x14
    1214:	80070713          	addi	a4,a4,-2048
    1218:	00e32023          	sw	a4,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    121c:	00a888b3          	add	a7,a7,a0
    1220:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1224:	00289893          	slli	a7,a7,0x2
    1228:	0028d893          	srli	a7,a7,0x2
    122c:	01c8e8b3          	or	a7,a7,t3
    1230:	01182023          	sw	a7,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1234:	00a70733          	add	a4,a4,a0
    1238:	02d708b3          	mul	a7,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    123c:	01875713          	srli	a4,a4,0x18
    1240:	00777713          	andi	a4,a4,7
    1244:	00570713          	addi	a4,a4,5
    1248:	00e5a023          	sw	a4,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    124c:	00a88733          	add	a4,a7,a0
    1250:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1254:	01475713          	srli	a4,a4,0x14
    1258:	80070713          	addi	a4,a4,-2048
    125c:	00e32223          	sw	a4,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1260:	00a888b3          	add	a7,a7,a0
    1264:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1268:	00289893          	slli	a7,a7,0x2
    126c:	0028d893          	srli	a7,a7,0x2
    1270:	01c8e8b3          	or	a7,a7,t3
    1274:	01182223          	sw	a7,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1278:	00a70733          	add	a4,a4,a0
    127c:	02d708b3          	mul	a7,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1280:	01875713          	srli	a4,a4,0x18
    1284:	00777713          	andi	a4,a4,7
    1288:	00570713          	addi	a4,a4,5
    128c:	00e5a223          	sw	a4,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1290:	00a88733          	add	a4,a7,a0
    1294:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1298:	01475713          	srli	a4,a4,0x14
    129c:	80070713          	addi	a4,a4,-2048
    12a0:	00e32423          	sw	a4,8(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12a4:	00a888b3          	add	a7,a7,a0
    12a8:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    12ac:	00289893          	slli	a7,a7,0x2
    12b0:	0028d893          	srli	a7,a7,0x2
    12b4:	01c8e8b3          	or	a7,a7,t3
    12b8:	01182423          	sw	a7,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12bc:	00a70733          	add	a4,a4,a0
    12c0:	02d708b3          	mul	a7,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    12c4:	01875713          	srli	a4,a4,0x18
    12c8:	00777713          	andi	a4,a4,7
    12cc:	00570713          	addi	a4,a4,5
    12d0:	00e5a423          	sw	a4,8(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12d4:	00a88733          	add	a4,a7,a0
    12d8:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    12dc:	01475713          	srli	a4,a4,0x14
    12e0:	80070713          	addi	a4,a4,-2048
    12e4:	00e32623          	sw	a4,12(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    12e8:	00a888b3          	add	a7,a7,a0
    12ec:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    12f0:	00289893          	slli	a7,a7,0x2
    12f4:	0028d893          	srli	a7,a7,0x2
    12f8:	01c8e8b3          	or	a7,a7,t3
    12fc:	01182623          	sw	a7,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1300:	00a70733          	add	a4,a4,a0
    1304:	02d708b3          	mul	a7,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1308:	01875713          	srli	a4,a4,0x18
    130c:	00777713          	andi	a4,a4,7
    1310:	00570713          	addi	a4,a4,5
    1314:	00e5a623          	sw	a4,12(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1318:	00a88733          	add	a4,a7,a0
    131c:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1320:	01475713          	srli	a4,a4,0x14
    1324:	80070713          	addi	a4,a4,-2048
    1328:	00e32823          	sw	a4,16(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    132c:	00a888b3          	add	a7,a7,a0
    1330:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1334:	00289893          	slli	a7,a7,0x2
    1338:	0028d893          	srli	a7,a7,0x2
    133c:	01c8e8b3          	or	a7,a7,t3
    1340:	01182823          	sw	a7,16(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1344:	00a70733          	add	a4,a4,a0
    1348:	02d708b3          	mul	a7,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    134c:	01875713          	srli	a4,a4,0x18
    1350:	00777713          	andi	a4,a4,7
    1354:	00570713          	addi	a4,a4,5
    1358:	00e5a823          	sw	a4,16(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    135c:	00a88733          	add	a4,a7,a0
    1360:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1364:	01475713          	srli	a4,a4,0x14
    1368:	80070713          	addi	a4,a4,-2048
    136c:	00e32a23          	sw	a4,20(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1370:	00a888b3          	add	a7,a7,a0
    1374:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1378:	00289893          	slli	a7,a7,0x2
    137c:	0028d893          	srli	a7,a7,0x2
    1380:	01c8e8b3          	or	a7,a7,t3
    1384:	01182a23          	sw	a7,20(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1388:	00a70733          	add	a4,a4,a0
    138c:	02d708b3          	mul	a7,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1390:	01875713          	srli	a4,a4,0x18
    1394:	00777713          	andi	a4,a4,7
    1398:	00570713          	addi	a4,a4,5
    139c:	00e5aa23          	sw	a4,20(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13a0:	00a88733          	add	a4,a7,a0
    13a4:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    13a8:	01475713          	srli	a4,a4,0x14
    13ac:	80070713          	addi	a4,a4,-2048
    13b0:	00e32c23          	sw	a4,24(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13b4:	00a888b3          	add	a7,a7,a0
    13b8:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    13bc:	00289893          	slli	a7,a7,0x2
    13c0:	0028d893          	srli	a7,a7,0x2
    13c4:	01c8e8b3          	or	a7,a7,t3
    13c8:	01182c23          	sw	a7,24(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13cc:	00a70733          	add	a4,a4,a0
    13d0:	02d708b3          	mul	a7,a4,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    13d4:	01875713          	srli	a4,a4,0x18
    13d8:	00777713          	andi	a4,a4,7
    13dc:	00570713          	addi	a4,a4,5
    13e0:	00e5ac23          	sw	a4,24(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13e4:	00a88733          	add	a4,a7,a0
    13e8:	02d708b3          	mul	a7,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    13ec:	01475713          	srli	a4,a4,0x14
    13f0:	80070713          	addi	a4,a4,-2048
    13f4:	00e32e23          	sw	a4,28(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    13f8:	00a888b3          	add	a7,a7,a0
    13fc:	02d88733          	mul	a4,a7,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1400:	00289893          	slli	a7,a7,0x2
    1404:	0028d893          	srli	a7,a7,0x2
    1408:	01c8e8b3          	or	a7,a7,t3
    140c:	01182e23          	sw	a7,28(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1410:	00a70733          	add	a4,a4,a0
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1414:	01875713          	srli	a4,a4,0x18
    1418:	00777713          	andi	a4,a4,7
    141c:	00570713          	addi	a4,a4,5
    1420:	00e5ae23          	sw	a4,28(a1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1424:	b00024f3          	csrr	s1,mcycle
    conv1d_mac(buf_a, weights, acc_buf, len_in, len_out, c_in, c_out, stride);
    1428:	10100513          	li	a0,257
    142c:	00078593          	mv	a1,a5
    1430:	00f12c23          	sw	a5,24(sp)
    1434:	81cff0ef          	jal	450 <conv1d_mac.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1438:	b0002973          	csrr	s2,mcycle
    requantize_i32(acc_buf, buf_out, len_out, c_out, clamp_min);
    143c:	01c12583          	lw	a1,28(sp)
    1440:	10100513          	li	a0,257
    1444:	ff0ff0ef          	jal	c34 <requantize_i32.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1448:	b0002873          	csrr	a6,mcycle
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    144c:	800056b7          	lui	a3,0x80005
    1450:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1454:	01812783          	lw	a5,24(sp)
    1458:	00968513          	addi	a0,a3,9
    uint32_t hash = UINT32_C(2166136261);
    145c:	811ca737          	lui	a4,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1460:	010005b7          	lui	a1,0x1000
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1464:	409904b3          	sub	s1,s2,s1
    1468:	41280833          	sub	a6,a6,s2
    for (uint32_t i = 0; i < count; ++i)
    146c:	7ff50513          	addi	a0,a0,2047
    uint32_t hash = UINT32_C(2166136261);
    1470:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1474:	19358593          	addi	a1,a1,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1478:	0006c603          	lbu	a2,0(a3)
    for (uint32_t i = 0; i < count; ++i)
    147c:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1480:	00e64733          	xor	a4,a2,a4
    1484:	02b70733          	mul	a4,a4,a1
    for (uint32_t i = 0; i < count; ++i)
    1488:	fea698e3          	bne	a3,a0,1478 <bench_conv.constprop.0+0x34c>
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    148c:	00e12423          	sw	a4,8(sp)
    1490:	000025b7          	lui	a1,0x2
    1494:	10100713          	li	a4,257
    1498:	01012223          	sw	a6,4(sp)
    149c:	00912023          	sw	s1,0(sp)
    14a0:	00040613          	mv	a2,s0
    14a4:	00070693          	mv	a3,a4
    14a8:	51c58593          	addi	a1,a1,1308 # 251c <__fini_array_end>
    14ac:	00100893          	li	a7,1
    14b0:	00800813          	li	a6,8
    14b4:	fff50537          	lui	a0,0xfff50
    14b8:	79d000ef          	jal	2454 <neorv32_uart_printf>
}
    14bc:	02c12083          	lw	ra,44(sp)
    14c0:	02812403          	lw	s0,40(sp)
    14c4:	02412483          	lw	s1,36(sp)
    14c8:	02012903          	lw	s2,32(sp)
    14cc:	03010113          	addi	sp,sp,48
    14d0:	00008067          	ret

000014d4 <main>:
    const uint32_t t1 = cycle();
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
}
#endif

int main(void) {
    14d4:	ff010113          	addi	sp,sp,-16
    14d8:	00112623          	sw	ra,12(sp)
    14dc:	00812423          	sw	s0,8(sp)
#ifndef AFIB_HOST_CHECK
    neorv32_rte_setup();
    14e0:	235000ef          	jal	1f14 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    14e4:	000055b7          	lui	a1,0x5
    14e8:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2070>
    14ec:	00000613          	li	a2,0
    14f0:	fff50537          	lui	a0,0xfff50
    14f4:	2d5000ef          	jal	1fc8 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    14f8:	00100413          	li	s0,1
    14fc:	32043073          	csrc	mcountinhibit,s0
    bench_vec(4, 65, 16);

    bench_dense(0, 1026, 3);
    bench_dense(1, 1040, 3);
#elif AFIB_GROUP == 1
    bench_conv(6, 513, 4, 4, 1, -128);
    1500:	f8000613          	li	a2,-128
    1504:	20100593          	li	a1,513
    1508:	00600513          	li	a0,6
    150c:	ca8ff0ef          	jal	9b4 <bench_conv.constprop.1>
    bench_conv(7, 257, 4, 4, 1, 0);
    1510:	00000613          	li	a2,0
    1514:	10100593          	li	a1,257
    1518:	00700513          	li	a0,7
    151c:	c98ff0ef          	jal	9b4 <bench_conv.constprop.1>
    bench_conv(8, 257, 4, 8, 1, 0);
    1520:	00000613          	li	a2,0
    1524:	00400593          	li	a1,4
    1528:	00800513          	li	a0,8
    152c:	c01ff0ef          	jal	112c <bench_conv.constprop.0>
    bench_conv(9, 257, 8, 8, 1, -128);
    1530:	f8000613          	li	a2,-128
    1534:	00800593          	li	a1,8
    1538:	00900513          	li	a0,9
    153c:	bf1ff0ef          	jal	112c <bench_conv.constprop.0>
    bench_conv(12, 129, 16, 16, 1, -128);
#else
#error "Unsupported AFIB_GROUP"
#endif

    LOG("AFIB_DONE,%u\n", (uint32_t)AFIB_GROUP);
    1540:	000025b7          	lui	a1,0x2
    1544:	00040613          	mv	a2,s0
    1548:	54458593          	addi	a1,a1,1348 # 2544 <__fini_array_end+0x28>
    154c:	fff50537          	lui	a0,0xfff50
    1550:	705000ef          	jal	2454 <neorv32_uart_printf>
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    1554:	80000537          	lui	a0,0x80000
    1558:	0c4000ef          	jal	161c <neorv32_gpio_port_set>
#endif
    return 0;
}
    155c:	00c12083          	lw	ra,12(sp)
    1560:	00812403          	lw	s0,8(sp)
    1564:	00000513          	li	a0,0
    1568:	01010113          	addi	sp,sp,16
    156c:	00008067          	ret

00001570 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1570:	000027b7          	lui	a5,0x2
    1574:	55478793          	addi	a5,a5,1364 # 2554 <__fini_array_end+0x38>
    1578:	0047a683          	lw	a3,4(a5)
    157c:	0087a703          	lw	a4,8(a5)
    1580:	0007a803          	lw	a6,0(a5)
    1584:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1588:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    158c:	00d12823          	sw	a3,16(sp)
    1590:	00e12a23          	sw	a4,20(sp)
    1594:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1598:	00012e23          	sw	zero,28(sp)
    159c:	02012023          	sw	zero,32(sp)
    15a0:	02012223          	sw	zero,36(sp)
    15a4:	02012423          	sw	zero,40(sp)
    15a8:	02012623          	sw	zero,44(sp)
    15ac:	02012823          	sw	zero,48(sp)
    15b0:	02012a23          	sw	zero,52(sp)
    15b4:	02012c23          	sw	zero,56(sp)
    15b8:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    15bc:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    15c0:	ffe60693          	addi	a3,a2,-2
    15c4:	00e00793          	li	a5,14
    15c8:	03f10713          	addi	a4,sp,63
    15cc:	04d7e263          	bltu	a5,a3,1610 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    15d0:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    15d4:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    15d8:	00058693          	mv	a3,a1
    num /= base;
    15dc:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    15e0:	00f107b3          	add	a5,sp,a5
    15e4:	00c7c783          	lbu	a5,12(a5)
    15e8:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    15ec:	fec6f2e3          	bgeu	a3,a2,15d0 <neorv32_aux_itoa+0x60>
    15f0:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    15f4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    15f8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    15fc:	00070663          	beqz	a4,1608 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1600:	00e50023          	sb	a4,0(a0) # 80000000 <q_shift>
      buffer++;
    1604:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1608:	04010713          	addi	a4,sp,64
    160c:	fef714e3          	bne	a4,a5,15f4 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1610:	00050023          	sb	zero,0(a0)
}
    1614:	04010113          	addi	sp,sp,64
    1618:	00008067          	ret

0000161c <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    161c:	fffc07b7          	lui	a5,0xfffc0
    1620:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffb0004>
}
    1624:	00008067          	ret

00001628 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1628:	34011073          	csrw	mscratch,sp
    162c:	f8010113          	addi	sp,sp,-128
    1630:	00112223          	sw	ra,4(sp)
    1634:	340110f3          	csrrw	ra,mscratch,sp
    1638:	00112423          	sw	ra,8(sp)
    163c:	00312623          	sw	gp,12(sp)
    1640:	00412823          	sw	tp,16(sp)
    1644:	00512a23          	sw	t0,20(sp)
    1648:	00612c23          	sw	t1,24(sp)
    164c:	00712e23          	sw	t2,28(sp)
    1650:	02812023          	sw	s0,32(sp)
    1654:	02912223          	sw	s1,36(sp)
    1658:	02a12423          	sw	a0,40(sp)
    165c:	02b12623          	sw	a1,44(sp)
    1660:	02c12823          	sw	a2,48(sp)
    1664:	02d12a23          	sw	a3,52(sp)
    1668:	02e12c23          	sw	a4,56(sp)
    166c:	02f12e23          	sw	a5,60(sp)
    1670:	05012023          	sw	a6,64(sp)
    1674:	05112223          	sw	a7,68(sp)
    1678:	05212423          	sw	s2,72(sp)
    167c:	05312623          	sw	s3,76(sp)
    1680:	05412823          	sw	s4,80(sp)
    1684:	05512a23          	sw	s5,84(sp)
    1688:	05612c23          	sw	s6,88(sp)
    168c:	05712e23          	sw	s7,92(sp)
    1690:	07812023          	sw	s8,96(sp)
    1694:	07912223          	sw	s9,100(sp)
    1698:	07a12423          	sw	s10,104(sp)
    169c:	07b12623          	sw	s11,108(sp)
    16a0:	07c12823          	sw	t3,112(sp)
    16a4:	07d12a23          	sw	t4,116(sp)
    16a8:	07e12c23          	sw	t5,120(sp)
    16ac:	07f12e23          	sw	t6,124(sp)
    16b0:	34202573          	csrr	a0,mcause
    16b4:	01855593          	srli	a1,a0,0x18
    16b8:	01f57613          	andi	a2,a0,31
    16bc:	00261613          	slli	a2,a2,0x2
    16c0:	00b60633          	add	a2,a2,a1
    16c4:	80006517          	auipc	a0,0x80006
    16c8:	a1450513          	addi	a0,a0,-1516 # 800070d8 <__neorv32_rte_vector_lut>
    16cc:	00a60633          	add	a2,a2,a0
    16d0:	00062603          	lw	a2,0(a2)
    16d4:	000600e7          	jalr	a2
    16d8:	34202573          	csrr	a0,mcause
    16dc:	00054c63          	bltz	a0,16f4 <__neorv32_rte_core+0xcc>
    16e0:	00100593          	li	a1,1
    16e4:	00b50863          	beq	a0,a1,16f4 <__neorv32_rte_core+0xcc>
    16e8:	341025f3          	csrr	a1,mepc
    16ec:	00458513          	addi	a0,a1,4
    16f0:	34151073          	csrw	mepc,a0
    16f4:	00412083          	lw	ra,4(sp)
    16f8:	00c12183          	lw	gp,12(sp)
    16fc:	01012203          	lw	tp,16(sp)
    1700:	01412283          	lw	t0,20(sp)
    1704:	01812303          	lw	t1,24(sp)
    1708:	01c12383          	lw	t2,28(sp)
    170c:	02012403          	lw	s0,32(sp)
    1710:	02412483          	lw	s1,36(sp)
    1714:	02812503          	lw	a0,40(sp)
    1718:	02c12583          	lw	a1,44(sp)
    171c:	03012603          	lw	a2,48(sp)
    1720:	03412683          	lw	a3,52(sp)
    1724:	03812703          	lw	a4,56(sp)
    1728:	03c12783          	lw	a5,60(sp)
    172c:	04012803          	lw	a6,64(sp)
    1730:	04412883          	lw	a7,68(sp)
    1734:	04812903          	lw	s2,72(sp)
    1738:	04c12983          	lw	s3,76(sp)
    173c:	05012a03          	lw	s4,80(sp)
    1740:	05412a83          	lw	s5,84(sp)
    1744:	05812b03          	lw	s6,88(sp)
    1748:	05c12b83          	lw	s7,92(sp)
    174c:	06012c03          	lw	s8,96(sp)
    1750:	06412c83          	lw	s9,100(sp)
    1754:	06812d03          	lw	s10,104(sp)
    1758:	06c12d83          	lw	s11,108(sp)
    175c:	07012e03          	lw	t3,112(sp)
    1760:	07412e83          	lw	t4,116(sp)
    1764:	07812f03          	lw	t5,120(sp)
    1768:	07c12f83          	lw	t6,124(sp)
    176c:	00812103          	lw	sp,8(sp)
    1770:	30200073          	mret

00001774 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1774:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1778:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    177c:	02112e23          	sw	ra,60(sp)
    1780:	02812c23          	sw	s0,56(sp)
    1784:	02912a23          	sw	s1,52(sp)
    1788:	03212823          	sw	s2,48(sp)
    178c:	03312623          	sw	s3,44(sp)
    1790:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1794:	7f0000ef          	jal	1f84 <neorv32_uart_available>
    1798:	0c051463          	bnez	a0,1860 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    179c:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    17a0:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    17a8:	08078e63          	beqz	a5,1844 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17ac:	7d8000ef          	jal	1f84 <neorv32_uart_available>
    17b0:	0c051263          	bnez	a0,1874 <__neorv32_rte_panic+0x100>
    17b4:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    17b8:	00b7d713          	srli	a4,a5,0xb
    17bc:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c0:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    17c4:	04070263          	beqz	a4,1808 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c8:	7bc000ef          	jal	1f84 <neorv32_uart_available>
    17cc:	0a051e63          	bnez	a0,1888 <__neorv32_rte_panic+0x114>
    17d0:	34202973          	csrr	s2,mcause
  switch (cause) {
    17d4:	00b00793          	li	a5,11
    17d8:	0527fa63          	bgeu	a5,s2,182c <__neorv32_rte_panic+0xb8>
    17dc:	800007b7          	lui	a5,0x80000
    17e0:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    17e4:	00f907b3          	add	a5,s2,a5
    17e8:	01c00713          	li	a4,28
    17ec:	0af76863          	bltu	a4,a5,189c <__neorv32_rte_panic+0x128>
    17f0:	00003737          	lui	a4,0x3
    17f4:	00279793          	slli	a5,a5,0x2
    17f8:	89070713          	addi	a4,a4,-1904 # 2890 <__fini_array_end+0x374>
    17fc:	00e787b3          	add	a5,a5,a4
    1800:	0007a783          	lw	a5,0(a5)
    1804:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1808:	77c000ef          	jal	1f84 <neorv32_uart_available>
    180c:	fc0502e3          	beqz	a0,17d0 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1810:	000025b7          	lui	a1,0x2
    1814:	59c58593          	addi	a1,a1,1436 # 259c <__fini_array_end+0x80>
    1818:	fff50537          	lui	a0,0xfff50
    181c:	045000ef          	jal	2060 <neorv32_uart_puts>
    1820:	34202973          	csrr	s2,mcause
  switch (cause) {
    1824:	00b00793          	li	a5,11
    1828:	fb27eae3          	bltu	a5,s2,17dc <__neorv32_rte_panic+0x68>
    182c:	00003737          	lui	a4,0x3
    1830:	90470713          	addi	a4,a4,-1788 # 2904 <__fini_array_end+0x3e8>
    1834:	00291793          	slli	a5,s2,0x2
    1838:	00e787b3          	add	a5,a5,a4
    183c:	0007a783          	lw	a5,0(a5)
    1840:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1844:	740000ef          	jal	1f84 <neorv32_uart_available>
    1848:	f60506e3          	beqz	a0,17b4 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    184c:	000025b7          	lui	a1,0x2
    1850:	59058593          	addi	a1,a1,1424 # 2590 <__fini_array_end+0x74>
    1854:	fff50537          	lui	a0,0xfff50
    1858:	009000ef          	jal	2060 <neorv32_uart_puts>
    185c:	f59ff06f          	j	17b4 <__neorv32_rte_panic+0x40>
    1860:	000025b7          	lui	a1,0x2
    1864:	56858593          	addi	a1,a1,1384 # 2568 <__fini_array_end+0x4c>
    1868:	fff50537          	lui	a0,0xfff50
    186c:	7f4000ef          	jal	2060 <neorv32_uart_puts>
    1870:	f2dff06f          	j	179c <__neorv32_rte_panic+0x28>
    1874:	000025b7          	lui	a1,0x2
    1878:	58458593          	addi	a1,a1,1412 # 2584 <__fini_array_end+0x68>
    187c:	fff50537          	lui	a0,0xfff50
    1880:	7e0000ef          	jal	2060 <neorv32_uart_puts>
    1884:	f31ff06f          	j	17b4 <__neorv32_rte_panic+0x40>
    1888:	000025b7          	lui	a1,0x2
    188c:	59858593          	addi	a1,a1,1432 # 2598 <__fini_array_end+0x7c>
    1890:	fff50537          	lui	a0,0xfff50
    1894:	7cc000ef          	jal	2060 <neorv32_uart_puts>
    1898:	f39ff06f          	j	17d0 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    189c:	fff50537          	lui	a0,0xfff50
    18a0:	6e4000ef          	jal	1f84 <neorv32_uart_available>
    18a4:	62051a63          	bnez	a0,1ed8 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    18a8:	00003437          	lui	s0,0x3
    18ac:	87c40413          	addi	s0,s0,-1924 # 287c <__fini_array_end+0x360>
    18b0:	00042583          	lw	a1,0(s0)
    18b4:	00442603          	lw	a2,4(s0)
    18b8:	00842683          	lw	a3,8(s0)
    18bc:	00c42703          	lw	a4,12(s0)
    18c0:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c4:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    18c8:	00b12623          	sw	a1,12(sp)
    18cc:	00c12823          	sw	a2,16(sp)
    18d0:	00d12a23          	sw	a3,20(sp)
    18d4:	00e12c23          	sw	a4,24(sp)
    18d8:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18dc:	6a8000ef          	jal	1f84 <neorv32_uart_available>
    18e0:	50051a63          	bnez	a0,1df4 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    18e4:	00100993          	li	s3,1
    18e8:	0480006f          	j	1930 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18ec:	fff50537          	lui	a0,0xfff50
    18f0:	00003437          	lui	s0,0x3
    18f4:	690000ef          	jal	1f84 <neorv32_uart_available>
    18f8:	87c40413          	addi	s0,s0,-1924 # 287c <__fini_array_end+0x360>
    18fc:	fe0504e3          	beqz	a0,18e4 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1900:	000025b7          	lui	a1,0x2
    1904:	5d058593          	addi	a1,a1,1488 # 25d0 <__fini_array_end+0xb4>
    1908:	fff50537          	lui	a0,0xfff50
    190c:	754000ef          	jal	2060 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1910:	00100993          	li	s3,1
    1914:	01c0006f          	j	1930 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1918:	fff50537          	lui	a0,0xfff50
    191c:	668000ef          	jal	1f84 <neorv32_uart_available>
    1920:	5e051063          	bnez	a0,1f00 <__neorv32_rte_panic_halt+0x4a8>
    1924:	00003437          	lui	s0,0x3
    1928:	87c40413          	addi	s0,s0,-1924 # 287c <__fini_array_end+0x360>
  uint32_t fatal = 0;
    192c:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1930:	fff50537          	lui	a0,0xfff50
    1934:	650000ef          	jal	1f84 <neorv32_uart_available>
    1938:	56051263          	bnez	a0,1e9c <__neorv32_rte_panic_halt+0x444>
    193c:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1940:	00042583          	lw	a1,0(s0)
    1944:	00442603          	lw	a2,4(s0)
    1948:	00842683          	lw	a3,8(s0)
    194c:	00c42703          	lw	a4,12(s0)
    1950:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1954:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1958:	00b12623          	sw	a1,12(sp)
    195c:	00c12823          	sw	a2,16(sp)
    1960:	00d12a23          	sw	a3,20(sp)
    1964:	00e12c23          	sw	a4,24(sp)
    1968:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    196c:	618000ef          	jal	1f84 <neorv32_uart_available>
    1970:	4e051063          	bnez	a0,1e50 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1974:	fff50537          	lui	a0,0xfff50
    1978:	60c000ef          	jal	1f84 <neorv32_uart_available>
    197c:	4c051063          	bnez	a0,1e3c <__neorv32_rte_panic_halt+0x3e4>
    1980:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1984:	00042583          	lw	a1,0(s0)
    1988:	00442603          	lw	a2,4(s0)
    198c:	00842683          	lw	a3,8(s0)
    1990:	00c42703          	lw	a4,12(s0)
    1994:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1998:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    199c:	00b12623          	sw	a1,12(sp)
    19a0:	00c12823          	sw	a2,16(sp)
    19a4:	00d12a23          	sw	a3,20(sp)
    19a8:	00e12c23          	sw	a4,24(sp)
    19ac:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b0:	5d4000ef          	jal	1f84 <neorv32_uart_available>
    19b4:	02051c63          	bnez	a0,19ec <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    19b8:	06094c63          	bltz	s2,1a30 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    19bc:	08099863          	bnez	s3,1a4c <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c0:	fff50537          	lui	a0,0xfff50
    19c4:	5c0000ef          	jal	1f84 <neorv32_uart_available>
    19c8:	0a051263          	bnez	a0,1a6c <__neorv32_rte_panic_halt+0x14>
}
    19cc:	03c12083          	lw	ra,60(sp)
    19d0:	03812403          	lw	s0,56(sp)
    19d4:	03412483          	lw	s1,52(sp)
    19d8:	03012903          	lw	s2,48(sp)
    19dc:	02c12983          	lw	s3,44(sp)
    19e0:	02812a03          	lw	s4,40(sp)
    19e4:	04010113          	addi	sp,sp,64
    19e8:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    19ec:	03000593          	li	a1,48
    19f0:	fff50537          	lui	a0,0xfff50
    19f4:	658000ef          	jal	204c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    19f8:	07800593          	li	a1,120
    19fc:	fff50537          	lui	a0,0xfff50
    1a00:	64c000ef          	jal	204c <neorv32_uart_putc>
    1a04:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1a08:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a0c:	0084d7b3          	srl	a5,s1,s0
    1a10:	00f7f793          	andi	a5,a5,15
    1a14:	00f107b3          	add	a5,sp,a5
    1a18:	00c7c583          	lbu	a1,12(a5)
    1a1c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1a20:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a24:	628000ef          	jal	204c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1a28:	ff4412e3          	bne	s0,s4,1a0c <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1a2c:	f80958e3          	bgez	s2,19bc <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a30:	fff50537          	lui	a0,0xfff50
    1a34:	550000ef          	jal	1f84 <neorv32_uart_available>
    1a38:	48051663          	bnez	a0,1ec4 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1a3c:	00100793          	li	a5,1
    1a40:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a44:	3047b073          	csrc	mie,a5
  if (fatal) {
    1a48:	f6098ce3          	beqz	s3,19c0 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a4c:	fff50537          	lui	a0,0xfff50
    1a50:	534000ef          	jal	1f84 <neorv32_uart_available>
    1a54:	44051e63          	bnez	a0,1eb0 <__neorv32_rte_panic_halt+0x458>

00001a58 <__neorv32_rte_panic_halt>:
    asm volatile (
    1a58:	10500073          	wfi
    1a5c:	ffdff06f          	j	1a58 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a60:	fff50537          	lui	a0,0xfff50
    1a64:	520000ef          	jal	1f84 <neorv32_uart_available>
    1a68:	f60502e3          	beqz	a0,19cc <__neorv32_rte_panic+0x258>
}
    1a6c:	03812403          	lw	s0,56(sp)
    1a70:	03c12083          	lw	ra,60(sp)
    1a74:	03412483          	lw	s1,52(sp)
    1a78:	03012903          	lw	s2,48(sp)
    1a7c:	02c12983          	lw	s3,44(sp)
    1a80:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1a84:	000035b7          	lui	a1,0x3
    1a88:	86058593          	addi	a1,a1,-1952 # 2860 <__fini_array_end+0x344>
    1a8c:	fff50537          	lui	a0,0xfff50
}
    1a90:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1a94:	5cc0006f          	j	2060 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a98:	fff50537          	lui	a0,0xfff50
    1a9c:	4e8000ef          	jal	1f84 <neorv32_uart_available>
    1aa0:	44051663          	bnez	a0,1eec <__neorv32_rte_panic_halt+0x494>
    1aa4:	00003437          	lui	s0,0x3
    1aa8:	87c40413          	addi	s0,s0,-1924 # 287c <__fini_array_end+0x360>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1aac:	00090993          	mv	s3,s2
    1ab0:	e81ff06f          	j	1930 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ab4:	fff50537          	lui	a0,0xfff50
    1ab8:	4cc000ef          	jal	1f84 <neorv32_uart_available>
    1abc:	e60504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac0:	000025b7          	lui	a1,0x2
    1ac4:	63458593          	addi	a1,a1,1588 # 2634 <__fini_array_end+0x118>
    1ac8:	fff50537          	lui	a0,0xfff50
    1acc:	594000ef          	jal	2060 <neorv32_uart_puts>
    1ad0:	e55ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad4:	fff50537          	lui	a0,0xfff50
    1ad8:	4ac000ef          	jal	1f84 <neorv32_uart_available>
    1adc:	e40504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ae0:	000025b7          	lui	a1,0x2
    1ae4:	60858593          	addi	a1,a1,1544 # 2608 <__fini_array_end+0xec>
    1ae8:	fff50537          	lui	a0,0xfff50
    1aec:	574000ef          	jal	2060 <neorv32_uart_puts>
    1af0:	e35ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1af4:	fff50537          	lui	a0,0xfff50
    1af8:	48c000ef          	jal	1f84 <neorv32_uart_available>
    1afc:	e20504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b00:	000025b7          	lui	a1,0x2
    1b04:	62058593          	addi	a1,a1,1568 # 2620 <__fini_array_end+0x104>
    1b08:	fff50537          	lui	a0,0xfff50
    1b0c:	554000ef          	jal	2060 <neorv32_uart_puts>
    1b10:	e15ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b14:	fff50537          	lui	a0,0xfff50
    1b18:	46c000ef          	jal	1f84 <neorv32_uart_available>
    1b1c:	e00504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b20:	000025b7          	lui	a1,0x2
    1b24:	5f058593          	addi	a1,a1,1520 # 25f0 <__fini_array_end+0xd4>
    1b28:	fff50537          	lui	a0,0xfff50
    1b2c:	534000ef          	jal	2060 <neorv32_uart_puts>
    1b30:	df5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b34:	fff50537          	lui	a0,0xfff50
    1b38:	44c000ef          	jal	1f84 <neorv32_uart_available>
    1b3c:	de0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b40:	000025b7          	lui	a1,0x2
    1b44:	66458593          	addi	a1,a1,1636 # 2664 <__fini_array_end+0x148>
    1b48:	fff50537          	lui	a0,0xfff50
    1b4c:	514000ef          	jal	2060 <neorv32_uart_puts>
    1b50:	dd5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b54:	fff50537          	lui	a0,0xfff50
    1b58:	42c000ef          	jal	1f84 <neorv32_uart_available>
    1b5c:	dc0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b60:	000025b7          	lui	a1,0x2
    1b64:	68458593          	addi	a1,a1,1668 # 2684 <__fini_array_end+0x168>
    1b68:	fff50537          	lui	a0,0xfff50
    1b6c:	4f4000ef          	jal	2060 <neorv32_uart_puts>
    1b70:	db5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b74:	fff50537          	lui	a0,0xfff50
    1b78:	40c000ef          	jal	1f84 <neorv32_uart_available>
    1b7c:	da0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b80:	000025b7          	lui	a1,0x2
    1b84:	65058593          	addi	a1,a1,1616 # 2650 <__fini_array_end+0x134>
    1b88:	fff50537          	lui	a0,0xfff50
    1b8c:	4d4000ef          	jal	2060 <neorv32_uart_puts>
    1b90:	d95ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b94:	fff50537          	lui	a0,0xfff50
    1b98:	3ec000ef          	jal	1f84 <neorv32_uart_available>
    1b9c:	d80504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ba0:	000025b7          	lui	a1,0x2
    1ba4:	6d058593          	addi	a1,a1,1744 # 26d0 <__fini_array_end+0x1b4>
    1ba8:	fff50537          	lui	a0,0xfff50
    1bac:	4b4000ef          	jal	2060 <neorv32_uart_puts>
    1bb0:	d75ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bb4:	fff50537          	lui	a0,0xfff50
    1bb8:	3cc000ef          	jal	1f84 <neorv32_uart_available>
    1bbc:	d60504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bc0:	000025b7          	lui	a1,0x2
    1bc4:	6bc58593          	addi	a1,a1,1724 # 26bc <__fini_array_end+0x1a0>
    1bc8:	fff50537          	lui	a0,0xfff50
    1bcc:	494000ef          	jal	2060 <neorv32_uart_puts>
    1bd0:	d55ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bd4:	fff50537          	lui	a0,0xfff50
    1bd8:	3ac000ef          	jal	1f84 <neorv32_uart_available>
    1bdc:	d40504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1be0:	000025b7          	lui	a1,0x2
    1be4:	7e458593          	addi	a1,a1,2020 # 27e4 <__fini_array_end+0x2c8>
    1be8:	fff50537          	lui	a0,0xfff50
    1bec:	474000ef          	jal	2060 <neorv32_uart_puts>
    1bf0:	d35ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bf4:	fff50537          	lui	a0,0xfff50
    1bf8:	38c000ef          	jal	1f84 <neorv32_uart_available>
    1bfc:	d20504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c00:	000025b7          	lui	a1,0x2
    1c04:	70c58593          	addi	a1,a1,1804 # 270c <__fini_array_end+0x1f0>
    1c08:	fff50537          	lui	a0,0xfff50
    1c0c:	454000ef          	jal	2060 <neorv32_uart_puts>
    1c10:	d15ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c14:	fff50537          	lui	a0,0xfff50
    1c18:	36c000ef          	jal	1f84 <neorv32_uart_available>
    1c1c:	d00504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c20:	000025b7          	lui	a1,0x2
    1c24:	7d458593          	addi	a1,a1,2004 # 27d4 <__fini_array_end+0x2b8>
    1c28:	fff50537          	lui	a0,0xfff50
    1c2c:	434000ef          	jal	2060 <neorv32_uart_puts>
    1c30:	cf5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c34:	fff50537          	lui	a0,0xfff50
    1c38:	34c000ef          	jal	1f84 <neorv32_uart_available>
    1c3c:	ce0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c40:	000025b7          	lui	a1,0x2
    1c44:	6fc58593          	addi	a1,a1,1788 # 26fc <__fini_array_end+0x1e0>
    1c48:	fff50537          	lui	a0,0xfff50
    1c4c:	414000ef          	jal	2060 <neorv32_uart_puts>
    1c50:	cd5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c54:	fff50537          	lui	a0,0xfff50
    1c58:	32c000ef          	jal	1f84 <neorv32_uart_available>
    1c5c:	cc0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c60:	000025b7          	lui	a1,0x2
    1c64:	6e858593          	addi	a1,a1,1768 # 26e8 <__fini_array_end+0x1cc>
    1c68:	fff50537          	lui	a0,0xfff50
    1c6c:	3f4000ef          	jal	2060 <neorv32_uart_puts>
    1c70:	cb5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c74:	fff50537          	lui	a0,0xfff50
    1c78:	30c000ef          	jal	1f84 <neorv32_uart_available>
    1c7c:	ca0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c80:	000025b7          	lui	a1,0x2
    1c84:	7c058593          	addi	a1,a1,1984 # 27c0 <__fini_array_end+0x2a4>
    1c88:	fff50537          	lui	a0,0xfff50
    1c8c:	3d4000ef          	jal	2060 <neorv32_uart_puts>
    1c90:	c95ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c94:	fff50537          	lui	a0,0xfff50
    1c98:	2ec000ef          	jal	1f84 <neorv32_uart_available>
    1c9c:	c80504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ca0:	000025b7          	lui	a1,0x2
    1ca4:	7b058593          	addi	a1,a1,1968 # 27b0 <__fini_array_end+0x294>
    1ca8:	fff50537          	lui	a0,0xfff50
    1cac:	3b4000ef          	jal	2060 <neorv32_uart_puts>
    1cb0:	c75ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cb4:	fff50537          	lui	a0,0xfff50
    1cb8:	2cc000ef          	jal	1f84 <neorv32_uart_available>
    1cbc:	c60504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cc0:	000025b7          	lui	a1,0x2
    1cc4:	7a058593          	addi	a1,a1,1952 # 27a0 <__fini_array_end+0x284>
    1cc8:	fff50537          	lui	a0,0xfff50
    1ccc:	394000ef          	jal	2060 <neorv32_uart_puts>
    1cd0:	c55ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cd4:	fff50537          	lui	a0,0xfff50
    1cd8:	2ac000ef          	jal	1f84 <neorv32_uart_available>
    1cdc:	c40504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ce0:	000025b7          	lui	a1,0x2
    1ce4:	79058593          	addi	a1,a1,1936 # 2790 <__fini_array_end+0x274>
    1ce8:	fff50537          	lui	a0,0xfff50
    1cec:	374000ef          	jal	2060 <neorv32_uart_puts>
    1cf0:	c35ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cf4:	fff50537          	lui	a0,0xfff50
    1cf8:	28c000ef          	jal	1f84 <neorv32_uart_available>
    1cfc:	c20504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d00:	000025b7          	lui	a1,0x2
    1d04:	78058593          	addi	a1,a1,1920 # 2780 <__fini_array_end+0x264>
    1d08:	fff50537          	lui	a0,0xfff50
    1d0c:	354000ef          	jal	2060 <neorv32_uart_puts>
    1d10:	c15ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d14:	fff50537          	lui	a0,0xfff50
    1d18:	26c000ef          	jal	1f84 <neorv32_uart_available>
    1d1c:	c00504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d20:	000025b7          	lui	a1,0x2
    1d24:	77058593          	addi	a1,a1,1904 # 2770 <__fini_array_end+0x254>
    1d28:	fff50537          	lui	a0,0xfff50
    1d2c:	334000ef          	jal	2060 <neorv32_uart_puts>
    1d30:	bf5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d34:	fff50537          	lui	a0,0xfff50
    1d38:	24c000ef          	jal	1f84 <neorv32_uart_available>
    1d3c:	be0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d40:	000025b7          	lui	a1,0x2
    1d44:	76058593          	addi	a1,a1,1888 # 2760 <__fini_array_end+0x244>
    1d48:	fff50537          	lui	a0,0xfff50
    1d4c:	314000ef          	jal	2060 <neorv32_uart_puts>
    1d50:	bd5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d54:	fff50537          	lui	a0,0xfff50
    1d58:	22c000ef          	jal	1f84 <neorv32_uart_available>
    1d5c:	bc0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d60:	000025b7          	lui	a1,0x2
    1d64:	75058593          	addi	a1,a1,1872 # 2750 <__fini_array_end+0x234>
    1d68:	fff50537          	lui	a0,0xfff50
    1d6c:	2f4000ef          	jal	2060 <neorv32_uart_puts>
    1d70:	bb5ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d74:	fff50537          	lui	a0,0xfff50
    1d78:	20c000ef          	jal	1f84 <neorv32_uart_available>
    1d7c:	ba0504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d80:	000025b7          	lui	a1,0x2
    1d84:	73c58593          	addi	a1,a1,1852 # 273c <__fini_array_end+0x220>
    1d88:	fff50537          	lui	a0,0xfff50
    1d8c:	2d4000ef          	jal	2060 <neorv32_uart_puts>
    1d90:	b95ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d94:	fff50537          	lui	a0,0xfff50
    1d98:	1ec000ef          	jal	1f84 <neorv32_uart_available>
    1d9c:	b80504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1da0:	000025b7          	lui	a1,0x2
    1da4:	72c58593          	addi	a1,a1,1836 # 272c <__fini_array_end+0x210>
    1da8:	fff50537          	lui	a0,0xfff50
    1dac:	2b4000ef          	jal	2060 <neorv32_uart_puts>
    1db0:	b75ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1db4:	fff50537          	lui	a0,0xfff50
    1db8:	1cc000ef          	jal	1f84 <neorv32_uart_available>
    1dbc:	b60504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dc0:	000025b7          	lui	a1,0x2
    1dc4:	71c58593          	addi	a1,a1,1820 # 271c <__fini_array_end+0x200>
    1dc8:	fff50537          	lui	a0,0xfff50
    1dcc:	294000ef          	jal	2060 <neorv32_uart_puts>
    1dd0:	b55ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dd4:	fff50537          	lui	a0,0xfff50
    1dd8:	1ac000ef          	jal	1f84 <neorv32_uart_available>
    1ddc:	b40504e3          	beqz	a0,1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1de0:	000025b7          	lui	a1,0x2
    1de4:	6a458593          	addi	a1,a1,1700 # 26a4 <__fini_array_end+0x188>
    1de8:	fff50537          	lui	a0,0xfff50
    1dec:	274000ef          	jal	2060 <neorv32_uart_puts>
    1df0:	b35ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1df4:	03000593          	li	a1,48
    1df8:	fff50537          	lui	a0,0xfff50
    1dfc:	250000ef          	jal	204c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1e00:	07800593          	li	a1,120
    1e04:	fff50537          	lui	a0,0xfff50
    1e08:	244000ef          	jal	204c <neorv32_uart_putc>
    1e0c:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1e10:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e14:	009957b3          	srl	a5,s2,s1
    1e18:	00f7f793          	andi	a5,a5,15
    1e1c:	00f107b3          	add	a5,sp,a5
    1e20:	00c7c583          	lbu	a1,12(a5)
    1e24:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1e28:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e2c:	220000ef          	jal	204c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e30:	ff3492e3          	bne	s1,s3,1e14 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1e34:	00100993          	li	s3,1
    1e38:	af9ff06f          	j	1930 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e3c:	000035b7          	lui	a1,0x3
    1e40:	81058593          	addi	a1,a1,-2032 # 2810 <__fini_array_end+0x2f4>
    1e44:	fff50537          	lui	a0,0xfff50
    1e48:	218000ef          	jal	2060 <neorv32_uart_puts>
    1e4c:	b35ff06f          	j	1980 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1e50:	03000593          	li	a1,48
    1e54:	fff50537          	lui	a0,0xfff50
    1e58:	03512223          	sw	s5,36(sp)
    1e5c:	1f0000ef          	jal	204c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1e60:	07800593          	li	a1,120
    1e64:	fff50537          	lui	a0,0xfff50
    1e68:	1e4000ef          	jal	204c <neorv32_uart_putc>
    1e6c:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1e70:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e74:	009a57b3          	srl	a5,s4,s1
    1e78:	00f7f793          	andi	a5,a5,15
    1e7c:	00f107b3          	add	a5,sp,a5
    1e80:	00c7c583          	lbu	a1,12(a5)
    1e84:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1e88:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e8c:	1c0000ef          	jal	204c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e90:	ff5492e3          	bne	s1,s5,1e74 <__neorv32_rte_panic_halt+0x41c>
    1e94:	02412a83          	lw	s5,36(sp)
    1e98:	addff06f          	j	1974 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e9c:	000035b7          	lui	a1,0x3
    1ea0:	80858593          	addi	a1,a1,-2040 # 2808 <__fini_array_end+0x2ec>
    1ea4:	fff50537          	lui	a0,0xfff50
    1ea8:	1b8000ef          	jal	2060 <neorv32_uart_puts>
    1eac:	a91ff06f          	j	193c <__neorv32_rte_panic+0x1c8>
    1eb0:	000035b7          	lui	a1,0x3
    1eb4:	83058593          	addi	a1,a1,-2000 # 2830 <__fini_array_end+0x314>
    1eb8:	fff50537          	lui	a0,0xfff50
    1ebc:	1a4000ef          	jal	2060 <neorv32_uart_puts>
    1ec0:	b99ff06f          	j	1a58 <__neorv32_rte_panic_halt>
    1ec4:	000035b7          	lui	a1,0x3
    1ec8:	81858593          	addi	a1,a1,-2024 # 2818 <__fini_array_end+0x2fc>
    1ecc:	fff50537          	lui	a0,0xfff50
    1ed0:	190000ef          	jal	2060 <neorv32_uart_puts>
    1ed4:	b69ff06f          	j	1a3c <__neorv32_rte_panic+0x2c8>
    1ed8:	000025b7          	lui	a1,0x2
    1edc:	7f458593          	addi	a1,a1,2036 # 27f4 <__fini_array_end+0x2d8>
    1ee0:	fff50537          	lui	a0,0xfff50
    1ee4:	17c000ef          	jal	2060 <neorv32_uart_puts>
    1ee8:	9c1ff06f          	j	18a8 <__neorv32_rte_panic+0x134>
    1eec:	000025b7          	lui	a1,0x2
    1ef0:	5a058593          	addi	a1,a1,1440 # 25a0 <__fini_array_end+0x84>
    1ef4:	fff50537          	lui	a0,0xfff50
    1ef8:	168000ef          	jal	2060 <neorv32_uart_puts>
    1efc:	ba9ff06f          	j	1aa4 <__neorv32_rte_panic_halt+0x4c>
    1f00:	000025b7          	lui	a1,0x2
    1f04:	5bc58593          	addi	a1,a1,1468 # 25bc <__fini_array_end+0xa0>
    1f08:	fff50537          	lui	a0,0xfff50
    1f0c:	154000ef          	jal	2060 <neorv32_uart_puts>
    1f10:	a15ff06f          	j	1924 <__neorv32_rte_panic+0x1b0>

00001f14 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1f14:	000027b7          	lui	a5,0x2
    1f18:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x8c>
    1f1c:	30079073          	csrw	mstatus,a5
    1f20:	00000793          	li	a5,0
    1f24:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1f28:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1f2c:	04079063          	bnez	a5,1f6c <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f30:	000015b7          	lui	a1,0x1
    1f34:	80007637          	lui	a2,0x80007
    1f38:	77458593          	addi	a1,a1,1908 # 1774 <__neorv32_rte_panic>
    1f3c:	0d860613          	addi	a2,a2,216 # 800070d8 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1f40:	00000713          	li	a4,0
    1f44:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f48:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f4c:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f50:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f54:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f58:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f5c:	00f607b3          	add	a5,a2,a5
    1f60:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1f64:	00170713          	addi	a4,a4,1
    1f68:	fea710e3          	bne	a4,a0,1f48 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1f6c:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1f70:	000017b7          	lui	a5,0x1
    1f74:	62878793          	addi	a5,a5,1576 # 1628 <__neorv32_rte_core>
    1f78:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1f7c:	30579073          	csrw	mtvec,a5
}
    1f80:	00008067          	ret

00001f84 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1f84:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1f88:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1f8c:	02e50463          	beq	a0,a4,1fb4 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1f90:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1f94:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1f98:	00e78463          	beq	a5,a4,1fa0 <neorv32_uart_available+0x1c>
  }
}
    1f9c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1fa0:	fffe07b7          	lui	a5,0xfffe0
    1fa4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1fa8:	020007b7          	lui	a5,0x2000
    1fac:	00f57533          	and	a0,a0,a5
}
    1fb0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1fb4:	fffe07b7          	lui	a5,0xfffe0
    1fb8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    1fbc:	000207b7          	lui	a5,0x20
    1fc0:	00f57533          	and	a0,a0,a5
    1fc4:	00008067          	ret

00001fc8 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1fc8:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1fcc:	fffe07b7          	lui	a5,0xfffe0
    1fd0:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1fd4:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1fd8:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1fdc:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1fe0:	3ff00593          	li	a1,1023
    1fe4:	00f5ea63          	bltu	a1,a5,1ff8 <neorv32_uart_setup+0x30>
    1fe8:	0300006f          	j	2018 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1fec:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1ff0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1ff4:	00f5fe63          	bgeu	a1,a5,2010 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1ff8:	ffe68713          	addi	a4,a3,-2
    1ffc:	ffd77713          	andi	a4,a4,-3
    2000:	fe0706e3          	beqz	a4,1fec <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    2004:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    2008:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    200c:	fef5e6e3          	bltu	a1,a5,1ff8 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    2010:	00369693          	slli	a3,a3,0x3
    2014:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2018:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    201c:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2020:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2024:	3ff7f793          	andi	a5,a5,1023
    2028:	00d66633          	or	a2,a2,a3
    202c:	00679793          	slli	a5,a5,0x6
    2030:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2034:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2038:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    203c:	00d50463          	beq	a0,a3,2044 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2040:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    2044:	00e52023          	sw	a4,0(a0)
}
    2048:	00008067          	ret

0000204c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    204c:	00052783          	lw	a5,0(a0)
    2050:	00c79713          	slli	a4,a5,0xc
    2054:	fe075ce3          	bgez	a4,204c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2058:	00b52223          	sw	a1,4(a0)
}
    205c:	00008067          	ret

00002060 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2060:	0005c683          	lbu	a3,0(a1)
    2064:	02068863          	beqz	a3,2094 <neorv32_uart_puts+0x34>
    2068:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    206c:	00d00813          	li	a6,13
    if (c == '\n') {
    2070:	00a00593          	li	a1,10
    2074:	02b68263          	beq	a3,a1,2098 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2078:	00052783          	lw	a5,0(a0)
    207c:	00c79713          	slli	a4,a5,0xc
    2080:	fe075ce3          	bgez	a4,2078 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2084:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    2088:	00064683          	lbu	a3,0(a2)
    208c:	00160613          	addi	a2,a2,1
    2090:	fe0692e3          	bnez	a3,2074 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    2094:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2098:	00052783          	lw	a5,0(a0)
    209c:	00c79713          	slli	a4,a5,0xc
    20a0:	fe075ce3          	bgez	a4,2098 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20a4:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20a8:	fd1ff06f          	j	2078 <neorv32_uart_puts+0x18>

000020ac <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    20ac:	fa010113          	addi	sp,sp,-96
    20b0:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    20b4:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    20b8:	00012e23          	sw	zero,28(sp)
    20bc:	02012023          	sw	zero,32(sp)
    20c0:	02012223          	sw	zero,36(sp)
    20c4:	02012423          	sw	zero,40(sp)
    20c8:	02012623          	sw	zero,44(sp)
    20cc:	02012823          	sw	zero,48(sp)
    20d0:	02012a23          	sw	zero,52(sp)
    20d4:	02012c23          	sw	zero,56(sp)
    20d8:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    20dc:	0a070e63          	beqz	a4,2198 <neorv32_uart_vprintf+0xec>
    20e0:	05212823          	sw	s2,80(sp)
    20e4:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    20e8:	00003937          	lui	s2,0x3
      switch (c) {
    20ec:	000039b7          	lui	s3,0x3
    20f0:	04812c23          	sw	s0,88(sp)
    20f4:	04912a23          	sw	s1,84(sp)
    20f8:	05412423          	sw	s4,72(sp)
    20fc:	00060813          	mv	a6,a2
    2100:	05512223          	sw	s5,68(sp)
    2104:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    2108:	98d90913          	addi	s2,s2,-1651 # 298d <_ctype_+0x1>
      switch (c) {
    210c:	93498993          	addi	s3,s3,-1740 # 2934 <__fini_array_end+0x418>
  while ((c = *format++)) {
    2110:	00158613          	addi	a2,a1,1
    if (c == '%') {
    2114:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    2118:	00a00a13          	li	s4,10
    if (c == '%') {
    211c:	0c971063          	bne	a4,s1,21dc <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    2120:	0015c783          	lbu	a5,1(a1)
    2124:	00100693          	li	a3,1
    2128:	00258a93          	addi	s5,a1,2
    212c:	01278733          	add	a4,a5,s2
    2130:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    2134:	00377713          	andi	a4,a4,3
    2138:	0cd70063          	beq	a4,a3,21f8 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    213c:	02978063          	beq	a5,s1,215c <neorv32_uart_vprintf+0xb0>
    2140:	f9d78713          	addi	a4,a5,-99
    2144:	01500693          	li	a3,21
    2148:	04e6ee63          	bltu	a3,a4,21a4 <neorv32_uart_vprintf+0xf8>
    214c:	00271713          	slli	a4,a4,0x2
    2150:	01370733          	add	a4,a4,s3
    2154:	00072703          	lw	a4,0(a4)
    2158:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    215c:	00042783          	lw	a5,0(s0)
    2160:	00c79713          	slli	a4,a5,0xc
    2164:	fe075ce3          	bgez	a4,215c <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2168:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    216c:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2170:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    2174:	0005c703          	lbu	a4,0(a1)
    2178:	00158613          	addi	a2,a1,1
    217c:	fa0710e3          	bnez	a4,211c <neorv32_uart_vprintf+0x70>
    2180:	05812403          	lw	s0,88(sp)
    2184:	05412483          	lw	s1,84(sp)
    2188:	05012903          	lw	s2,80(sp)
    218c:	04c12983          	lw	s3,76(sp)
    2190:	04812a03          	lw	s4,72(sp)
    2194:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2198:	05c12083          	lw	ra,92(sp)
    219c:	06010113          	addi	sp,sp,96
    21a0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21a4:	00042703          	lw	a4,0(s0)
    21a8:	00c71693          	slli	a3,a4,0xc
    21ac:	fe06dce3          	bgez	a3,21a4 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21b0:	02500713          	li	a4,37
    21b4:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21b8:	00042703          	lw	a4,0(s0)
    21bc:	00c71693          	slli	a3,a4,0xc
    21c0:	fe06dce3          	bgez	a3,21b8 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21c4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    21c8:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    21cc:	0005c703          	lbu	a4,0(a1)
    21d0:	00158613          	addi	a2,a1,1
    21d4:	fa0706e3          	beqz	a4,2180 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    21d8:	f49704e3          	beq	a4,s1,2120 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    21dc:	25470263          	beq	a4,s4,2420 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21e0:	00042783          	lw	a5,0(s0)
    21e4:	00c79693          	slli	a3,a5,0xc
    21e8:	fe06dce3          	bgez	a3,21e0 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21ec:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    21f0:	00060593          	mv	a1,a2
    21f4:	fd9ff06f          	j	21cc <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    21f8:	02078793          	addi	a5,a5,32
      switch (c) {
    21fc:	0ff7f793          	zext.b	a5,a5
    2200:	f3dff06f          	j	213c <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2204:	00082583          	lw	a1,0(a6)
    2208:	00480893          	addi	a7,a6,4
    220c:	01000613          	li	a2,16
    2210:	01c10513          	addi	a0,sp,28
    2214:	01112623          	sw	a7,12(sp)
    2218:	b58ff0ef          	jal	1570 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    221c:	01c10513          	addi	a0,sp,28
    2220:	270000ef          	jal	2490 <strlen>
          while (i--) { // add leading zeros
    2224:	00800793          	li	a5,8
    2228:	00c12883          	lw	a7,12(sp)
    222c:	02f50663          	beq	a0,a5,2258 <neorv32_uart_vprintf+0x1ac>
    2230:	00700693          	li	a3,7
    2234:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2238:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    223c:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2240:	00042783          	lw	a5,0(s0)
    2244:	00c79713          	slli	a4,a5,0xc
    2248:	fe075ce3          	bgez	a4,2240 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    224c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2250:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    2254:	fec696e3          	bne	a3,a2,2240 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    2258:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    225c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2260:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2264:	f60684e3          	beqz	a3,21cc <neorv32_uart_vprintf+0x120>
    2268:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    226c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2270:	00d00513          	li	a0,13
    if (c == '\n') {
    2274:	02b68663          	beq	a3,a1,22a0 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2278:	00042783          	lw	a5,0(s0)
    227c:	00c79713          	slli	a4,a5,0xc
    2280:	fe075ce3          	bgez	a4,2278 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    2284:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2288:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    228c:	fff64683          	lbu	a3,-1(a2)
    2290:	fe0692e3          	bnez	a3,2274 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2294:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2298:	000a8593          	mv	a1,s5
    229c:	f31ff06f          	j	21cc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22a0:	00042783          	lw	a5,0(s0)
    22a4:	00c79713          	slli	a4,a5,0xc
    22a8:	fe075ce3          	bgez	a4,22a0 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22ac:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22b0:	fc9ff06f          	j	2278 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    22b4:	00082583          	lw	a1,0(a6)
    22b8:	00480893          	addi	a7,a6,4
          if (n < 0) {
    22bc:	1605ce63          	bltz	a1,2438 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    22c0:	00a00613          	li	a2,10
    22c4:	01c10513          	addi	a0,sp,28
    22c8:	01112623          	sw	a7,12(sp)
    22cc:	aa4ff0ef          	jal	1570 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    22d0:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    22d4:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    22d8:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    22dc:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    22e0:	ee0686e3          	beqz	a3,21cc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    22e4:	00a00593          	li	a1,10
  while ((c = *s++)) {
    22e8:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22ec:	00d00513          	li	a0,13
    if (c == '\n') {
    22f0:	02b68263          	beq	a3,a1,2314 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22f4:	00042783          	lw	a5,0(s0)
    22f8:	00c79713          	slli	a4,a5,0xc
    22fc:	fe075ce3          	bgez	a4,22f4 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    2300:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2304:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2308:	fff64683          	lbu	a3,-1(a2)
    230c:	f80684e3          	beqz	a3,2294 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2310:	feb692e3          	bne	a3,a1,22f4 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2314:	00042783          	lw	a5,0(s0)
    2318:	00c79713          	slli	a4,a5,0xc
    231c:	fe075ce3          	bgez	a4,2314 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2320:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2324:	fd1ff06f          	j	22f4 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2328:	00082683          	lw	a3,0(a6)
    232c:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2330:	00042783          	lw	a5,0(s0)
    2334:	00c79713          	slli	a4,a5,0xc
    2338:	fe075ce3          	bgez	a4,2330 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    233c:	0ff6f793          	zext.b	a5,a3
    2340:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2344:	000a8593          	mv	a1,s5
          break;
    2348:	e85ff06f          	j	21cc <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    234c:	00082583          	lw	a1,0(a6)
    2350:	00480893          	addi	a7,a6,4
    2354:	00a00613          	li	a2,10
    2358:	01c10513          	addi	a0,sp,28
    235c:	01112623          	sw	a7,12(sp)
    2360:	a10ff0ef          	jal	1570 <neorv32_aux_itoa>
    2364:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2368:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    236c:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2370:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2374:	e4068ce3          	beqz	a3,21cc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2378:	00a00593          	li	a1,10
  while ((c = *s++)) {
    237c:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2380:	00d00513          	li	a0,13
    if (c == '\n') {
    2384:	02b68263          	beq	a3,a1,23a8 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2388:	00042783          	lw	a5,0(s0)
    238c:	00c79713          	slli	a4,a5,0xc
    2390:	fe075ce3          	bgez	a4,2388 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    2394:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2398:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    239c:	fff64683          	lbu	a3,-1(a2)
    23a0:	ee068ae3          	beqz	a3,2294 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    23a4:	feb692e3          	bne	a3,a1,2388 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23a8:	00042783          	lw	a5,0(s0)
    23ac:	00c79713          	slli	a4,a5,0xc
    23b0:	fe075ce3          	bgez	a4,23a8 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23b4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23b8:	fd1ff06f          	j	2388 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    23bc:	00082783          	lw	a5,0(a6)
    23c0:	00480513          	addi	a0,a6,4
    23c4:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    23c8:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    23cc:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    23d0:	de068ee3          	beqz	a3,21cc <neorv32_uart_vprintf+0x120>
    23d4:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    23d8:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23dc:	00d00813          	li	a6,13
    if (c == '\n') {
    23e0:	02b68663          	beq	a3,a1,240c <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23e4:	00042783          	lw	a5,0(s0)
    23e8:	00c79713          	slli	a4,a5,0xc
    23ec:	fe075ce3          	bgez	a4,23e4 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23f0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    23f4:	00064683          	lbu	a3,0(a2)
    23f8:	00160613          	addi	a2,a2,1
    23fc:	fe0692e3          	bnez	a3,23e0 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2400:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2404:	000a8593          	mv	a1,s5
    2408:	dc5ff06f          	j	21cc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    240c:	00042783          	lw	a5,0(s0)
    2410:	00c79713          	slli	a4,a5,0xc
    2414:	fe075ce3          	bgez	a4,240c <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2418:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    241c:	fc9ff06f          	j	23e4 <neorv32_uart_vprintf+0x338>
    2420:	00042783          	lw	a5,0(s0)
    2424:	00c79693          	slli	a3,a5,0xc
    2428:	fe06dce3          	bgez	a3,2420 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    242c:	00d00793          	li	a5,13
    2430:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2434:	dadff06f          	j	21e0 <neorv32_uart_vprintf+0x134>
            n = -n;
    2438:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    243c:	00042783          	lw	a5,0(s0)
    2440:	00c79713          	slli	a4,a5,0xc
    2444:	fe075ce3          	bgez	a4,243c <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2448:	02d00793          	li	a5,45
    244c:	00f42223          	sw	a5,4(s0)
    2450:	e71ff06f          	j	22c0 <neorv32_uart_vprintf+0x214>

00002454 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2454:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2458:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    245c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2460:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2464:	00112e23          	sw	ra,28(sp)
    2468:	02d12623          	sw	a3,44(sp)
    246c:	02e12823          	sw	a4,48(sp)
    2470:	02f12a23          	sw	a5,52(sp)
    2474:	03012c23          	sw	a6,56(sp)
    2478:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    247c:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2480:	c2dff0ef          	jal	20ac <neorv32_uart_vprintf>
  va_end(args);
}
    2484:	01c12083          	lw	ra,28(sp)
    2488:	04010113          	addi	sp,sp,64
    248c:	00008067          	ret

00002490 <strlen>:
    2490:	00357793          	andi	a5,a0,3
    2494:	00050713          	mv	a4,a0
    2498:	04079c63          	bnez	a5,24f0 <strlen+0x60>
    249c:	7f7f86b7          	lui	a3,0x7f7f8
    24a0:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    24a4:	fff00593          	li	a1,-1
    24a8:	00072603          	lw	a2,0(a4)
    24ac:	00470713          	addi	a4,a4,4
    24b0:	00d677b3          	and	a5,a2,a3
    24b4:	00d787b3          	add	a5,a5,a3
    24b8:	00c7e7b3          	or	a5,a5,a2
    24bc:	00d7e7b3          	or	a5,a5,a3
    24c0:	feb784e3          	beq	a5,a1,24a8 <strlen+0x18>
    24c4:	ffc74683          	lbu	a3,-4(a4)
    24c8:	40a707b3          	sub	a5,a4,a0
    24cc:	04068463          	beqz	a3,2514 <strlen+0x84>
    24d0:	ffd74683          	lbu	a3,-3(a4)
    24d4:	02068c63          	beqz	a3,250c <strlen+0x7c>
    24d8:	ffe74503          	lbu	a0,-2(a4)
    24dc:	00a03533          	snez	a0,a0
    24e0:	00f50533          	add	a0,a0,a5
    24e4:	ffe50513          	addi	a0,a0,-2
    24e8:	00008067          	ret
    24ec:	fa0688e3          	beqz	a3,249c <strlen+0xc>
    24f0:	00074783          	lbu	a5,0(a4)
    24f4:	00170713          	addi	a4,a4,1
    24f8:	00377693          	andi	a3,a4,3
    24fc:	fe0798e3          	bnez	a5,24ec <strlen+0x5c>
    2500:	40a70733          	sub	a4,a4,a0
    2504:	fff70513          	addi	a0,a4,-1
    2508:	00008067          	ret
    250c:	ffd78513          	addi	a0,a5,-3
    2510:	00008067          	ret
    2514:	ffc78513          	addi	a0,a5,-4
    2518:	00008067          	ret
