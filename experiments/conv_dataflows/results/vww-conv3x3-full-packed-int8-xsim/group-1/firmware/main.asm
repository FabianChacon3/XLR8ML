
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80002217          	auipc	tp,0x80002
       8:	ffc20213          	addi	tp,tp,-4 # 80002000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x474>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	6f038393          	addi	t2,t2,1776 # 2724 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <copy_sink>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <copy_sink>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <copy_sink>
      54:	80000597          	auipc	a1,0x80000
      58:	49058593          	addi	a1,a1,1168 # 800004e4 <__crt0_bss_end>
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
      e0:	00872103          	lw	sp,8(a4) # fff44008 <__crt0_stack_top+0x7ff42008>
      e4:	00c72603          	lw	a2,12(a4)
      e8:	fff40737          	lui	a4,0xfff40
      ec:	00072223          	sw	zero,4(a4) # fff40004 <__crt0_stack_top+0x7ff3e004>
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
     124:	ed040413          	addi	s0,s0,-304 # 1ff0 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	ec848493          	addi	s1,s1,-312 # 1ff0 <__fini_array_end>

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
     148:	47460613          	addi	a2,a2,1140 # 5b8 <main>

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
     184:	e7040413          	addi	s0,s0,-400 # 1ff0 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	e6848493          	addi	s1,s1,-408 # 1ff0 <__fini_array_end>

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

000001c0 <copy_calibrated>:
    }
}

static __attribute__((noinline, noclone)) void copy_calibrated(
    volatile uint32_t *destination, const uint32_t *source, uint32_t words) {
    for (uint32_t i = 0; i < words; ++i) {
     1c0:	00261613          	slli	a2,a2,0x2
     1c4:	00c58633          	add	a2,a1,a2
        destination[i] = source[i];
     1c8:	0005a783          	lw	a5,0(a1)
    for (uint32_t i = 0; i < words; ++i) {
     1cc:	00458593          	addi	a1,a1,4
     1d0:	00450513          	addi	a0,a0,4
        destination[i] = source[i];
     1d4:	fef52e23          	sw	a5,-4(a0)
    for (uint32_t i = 0; i < words; ++i) {
     1d8:	fec598e3          	bne	a1,a2,1c8 <copy_calibrated+0x8>
    }
}
     1dc:	00008067          	ret

000001e0 <requantize_full_tile.constprop.0>:
    }
}

static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
    // Double rounding, as in the LiteRT reference and the pointwise VWW benchmark.
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     1e0:	9d018313          	addi	t1,gp,-1584 # 800001d0 <expected_int8>
static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
     1e4:	fe010113          	addi	sp,sp,-32
        const uint32_t channel = i % OUTPUTS;
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     1e8:	00030513          	mv	a0,t1
        const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     1ec:	00100f93          	li	t6,1
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     1f0:	00002f37          	lui	t5,0x2
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     1f4:	00002eb7          	lui	t4,0x2
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     1f8:	00002e37          	lui	t3,0x2
     1fc:	77586637          	lui	a2,0x77586
     200:	ffffc7b7          	lui	a5,0xffffc
static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
     204:	00812e23          	sw	s0,28(sp)
     208:	00912c23          	sw	s1,24(sp)
     20c:	01512423          	sw	s5,8(sp)
     210:	01212a23          	sw	s2,20(sp)
     214:	01312823          	sw	s3,16(sp)
     218:	01412623          	sw	s4,12(sp)
     21c:	01612223          	sw	s6,4(sp)
     220:	02030313          	addi	t1,t1,32
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     224:	40af8433          	sub	s0,t6,a0
     228:	ac818813          	addi	a6,gp,-1336 # 800002c8 <reference>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     22c:	18860613          	addi	a2,a2,392 # 77586188 <__neorv32_rom_size+0x77582188>
     230:	d9178793          	addi	a5,a5,-623 # ffffbd91 <__crt0_stack_top+0x7fff9d91>
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     234:	424f0f13          	addi	t5,t5,1060 # 2424 <vww_conv3x3_bias>
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     238:	404e8e93          	addi	t4,t4,1028 # 2404 <vww_conv3x3_multipliers>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     23c:	71ce0e13          	addi	t3,t3,1820 # 271c <vww_conv3x3_shifts>
     240:	00900a93          	li	s5,9
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     244:	400003b7          	lui	t2,0x40000
        const uint32_t threshold = (mask >> 1) + (high < 0);
        const int32_t quantized = (high >> shift) + (((uint32_t)high & mask) > threshold)
                                  + VWW_CONV3X3_OUTPUT_ZERO;
        output[i] = quantized < VWW_CONV3X3_OUTPUT_ZERO ? VWW_CONV3X3_OUTPUT_ZERO :
     248:	f8000293          	li	t0,-128
     24c:	07f00493          	li	s1,127
     250:	0140006f          	j	264 <requantize_full_tile.constprop.0+0x84>
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     254:	0009a783          	lw	a5,0(s3)
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     258:	00092603          	lw	a2,0(s2)
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     25c:	0045ca83          	lbu	s5,4(a1)
     260:	00088513          	mv	a0,a7
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     264:	00082703          	lw	a4,0(a6)
        const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     268:	015f9b33          	sll	s6,t6,s5
     26c:	fffb0b13          	addi	s6,s6,-1
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     270:	00e787b3          	add	a5,a5,a4
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     274:	02c786b3          	mul	a3,a5,a2
        const uint32_t threshold = (mask >> 1) + (high < 0);
     278:	001b5713          	srli	a4,s6,0x1
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     27c:	00a405b3          	add	a1,s0,a0
        const uint32_t channel = i % OUTPUTS;
     280:	0035f593          	andi	a1,a1,3
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     284:	00458913          	addi	s2,a1,4
        output[i] = quantized < VWW_CONV3X3_OUTPUT_ZERO ? VWW_CONV3X3_OUTPUT_ZERO :
     288:	f8000a13          	li	s4,-128
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     28c:	00291913          	slli	s2,s2,0x2
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     290:	02c79633          	mulh	a2,a5,a2
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     294:	012f09b3          	add	s3,t5,s2
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     298:	00150893          	addi	a7,a0,1
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     29c:	007687b3          	add	a5,a3,t2
     2a0:	00d7b6b3          	sltu	a3,a5,a3
     2a4:	01f7d793          	srli	a5,a5,0x1f
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     2a8:	012e8933          	add	s2,t4,s2
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     2ac:	00be05b3          	add	a1,t3,a1
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     2b0:	00480813          	addi	a6,a6,4
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     2b4:	00c686b3          	add	a3,a3,a2
     2b8:	00169693          	slli	a3,a3,0x1
     2bc:	00f687b3          	add	a5,a3,a5
        const uint32_t threshold = (mask >> 1) + (high < 0);
     2c0:	01f7d693          	srli	a3,a5,0x1f
     2c4:	00d70733          	add	a4,a4,a3
        const int32_t quantized = (high >> shift) + (((uint32_t)high & mask) > threshold)
     2c8:	00fb7b33          	and	s6,s6,a5
     2cc:	4157d6b3          	sra	a3,a5,s5
     2d0:	016737b3          	sltu	a5,a4,s6
     2d4:	00d787b3          	add	a5,a5,a3
     2d8:	014787b3          	add	a5,a5,s4
        output[i] = quantized < VWW_CONV3X3_OUTPUT_ZERO ? VWW_CONV3X3_OUTPUT_ZERO :
     2dc:	0057c863          	blt	a5,t0,2ec <requantize_full_tile.constprop.0+0x10c>
     2e0:	07f00a13          	li	s4,127
     2e4:	00f4c463          	blt	s1,a5,2ec <requantize_full_tile.constprop.0+0x10c>
     2e8:	00078a13          	mv	s4,a5
     2ec:	01450023          	sb	s4,0(a0)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     2f0:	f71312e3          	bne	t1,a7,254 <requantize_full_tile.constprop.0+0x74>
                    quantized > 127 ? 127 : (int8_t)quantized;
    }
}
     2f4:	01c12403          	lw	s0,28(sp)
     2f8:	01812483          	lw	s1,24(sp)
     2fc:	01412903          	lw	s2,20(sp)
     300:	01012983          	lw	s3,16(sp)
     304:	00c12a03          	lw	s4,12(sp)
     308:	00812a83          	lw	s5,8(sp)
     30c:	00412b03          	lw	s6,4(sp)
     310:	02010113          	addi	sp,sp,32
     314:	00008067          	ret

00000318 <convolve_full_tile.constprop.0>:
static __attribute__((noinline)) void convolve_full_tile(const int8_t *filter) {
     318:	fd010113          	addi	sp,sp,-48
     31c:	02912423          	sw	s1,40(sp)
     320:	03212223          	sw	s2,36(sp)
     324:	03312023          	sw	s3,32(sp)
     328:	00002937          	lui	s2,0x2
     32c:	01412e23          	sw	s4,28(sp)
     330:	01512c23          	sw	s5,24(sp)
     334:	02812623          	sw	s0,44(sp)
     338:	01612a23          	sw	s6,20(sp)
     33c:	01712823          	sw	s7,16(sp)
     340:	01812623          	sw	s8,12(sp)
     344:	01912423          	sw	s9,8(sp)
     348:	01a12223          	sw	s10,4(sp)
     34c:	01b12023          	sw	s11,0(sp)
     350:	ac818493          	addi	s1,gp,-1336 # 800002c8 <reference>
     354:	b4818993          	addi	s3,gp,-1208 # 80000348 <activations>
     358:	4b090913          	addi	s2,s2,1200 # 24b0 <vww_filters+0x6c>
     35c:	00000a13          	li	s4,0
     360:	00002ab7          	lui	s5,0x2
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
     364:	444a8793          	addi	a5,s5,1092 # 2444 <vww_filters>
static __attribute__((noinline)) void convolve_full_tile(const int8_t *filter) {
     368:	00098593          	mv	a1,s3
        int32_t sums[OUTPUTS] = {0};
     36c:	00000893          	li	a7,0
     370:	00000d13          	li	s10,0
     374:	00000513          	li	a0,0
     378:	00000693          	li	a3,0
                const int32_t activation = lane[tap];
     37c:	00058c83          	lb	s9,0(a1)
                    sums[channel] += activation * *weight++;
     380:	06c78703          	lb	a4,108(a5)
                const int32_t activation = lane[tap];
     384:	00158c03          	lb	s8,1(a1)
                    sums[channel] += activation * *weight++;
     388:	07078803          	lb	a6,112(a5)
     38c:	03970733          	mul	a4,a4,s9
                const int32_t activation = lane[tap];
     390:	00258b83          	lb	s7,2(a1)
                    sums[channel] += activation * *weight++;
     394:	07478d83          	lb	s11,116(a5)
                const int32_t activation = lane[tap];
     398:	00358b03          	lb	s6,3(a1)
                    sums[channel] += activation * *weight++;
     39c:	07878383          	lb	t2,120(a5)
                const int32_t activation = lane[tap];
     3a0:	00458f83          	lb	t6,4(a1)
                    sums[channel] += activation * *weight++;
     3a4:	07c78283          	lb	t0,124(a5)
     3a8:	03880833          	mul	a6,a6,s8
                const int32_t activation = lane[tap];
     3ac:	00558f03          	lb	t5,5(a1)
                    sums[channel] += activation * *weight++;
     3b0:	08078403          	lb	s0,128(a5)
     3b4:	00d70733          	add	a4,a4,a3
                const int32_t activation = lane[tap];
     3b8:	00658e83          	lb	t4,6(a1)
                    sums[channel] += activation * *weight++;
     3bc:	08478603          	lb	a2,132(a5)
                const int32_t activation = lane[tap];
     3c0:	00758e03          	lb	t3,7(a1)
                    sums[channel] += activation * *weight++;
     3c4:	037d86b3          	mul	a3,s11,s7
                const int32_t activation = lane[tap];
     3c8:	00858303          	lb	t1,8(a1)
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
     3cc:	02478793          	addi	a5,a5,36
                    sums[channel] += activation * *weight++;
     3d0:	01070733          	add	a4,a4,a6
     3d4:	06478803          	lb	a6,100(a5)
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
     3d8:	03358593          	addi	a1,a1,51
                    sums[channel] += activation * *weight++;
     3dc:	03638db3          	mul	s11,t2,s6
     3e0:	06878383          	lb	t2,104(a5)
     3e4:	00d70733          	add	a4,a4,a3
     3e8:	03f282b3          	mul	t0,t0,t6
     3ec:	01b706b3          	add	a3,a4,s11
     3f0:	04978d83          	lb	s11,73(a5)
     3f4:	039d8db3          	mul	s11,s11,s9
     3f8:	005686b3          	add	a3,a3,t0
     3fc:	04d78283          	lb	t0,77(a5)
     400:	038282b3          	mul	t0,t0,s8
     404:	00ad8733          	add	a4,s11,a0
     408:	05178503          	lb	a0,81(a5)
     40c:	04e78d83          	lb	s11,78(a5)
     410:	03750533          	mul	a0,a0,s7
     414:	00570733          	add	a4,a4,t0
     418:	05578283          	lb	t0,85(a5)
     41c:	03e40433          	mul	s0,s0,t5
     420:	00a70733          	add	a4,a4,a0
     424:	05978503          	lb	a0,89(a5)
     428:	036282b3          	mul	t0,t0,s6
     42c:	008686b3          	add	a3,a3,s0
     430:	06578403          	lb	s0,101(a5)
     434:	03f50533          	mul	a0,a0,t6
     438:	00570733          	add	a4,a4,t0
     43c:	05d78283          	lb	t0,93(a5)
     440:	03d60633          	mul	a2,a2,t4
     444:	00a70733          	add	a4,a4,a0
     448:	06178503          	lb	a0,97(a5)
     44c:	03e282b3          	mul	t0,t0,t5
     450:	00c686b3          	add	a3,a3,a2
     454:	04a78603          	lb	a2,74(a5)
     458:	03d50533          	mul	a0,a0,t4
     45c:	00570733          	add	a4,a4,t0
     460:	06978283          	lb	t0,105(a5)
     464:	03960633          	mul	a2,a2,s9
     468:	00a70533          	add	a0,a4,a0
     46c:	038d8db3          	mul	s11,s11,s8
     470:	01a60733          	add	a4,a2,s10
     474:	05278603          	lb	a2,82(a5)
     478:	05678d03          	lb	s10,86(a5)
     47c:	03760633          	mul	a2,a2,s7
     480:	01b70733          	add	a4,a4,s11
     484:	036d0d33          	mul	s10,s10,s6
     488:	00c70733          	add	a4,a4,a2
     48c:	05a78603          	lb	a2,90(a5)
     490:	05e78d83          	lb	s11,94(a5)
     494:	03f60633          	mul	a2,a2,t6
     498:	01a70733          	add	a4,a4,s10
     49c:	04f78d03          	lb	s10,79(a5)
     4a0:	038d0d33          	mul	s10,s10,s8
     4a4:	05778c03          	lb	s8,87(a5)
     4a8:	00c70733          	add	a4,a4,a2
     4ac:	04b78603          	lb	a2,75(a5)
     4b0:	03960633          	mul	a2,a2,s9
     4b4:	05378c83          	lb	s9,83(a5)
     4b8:	037c8cb3          	mul	s9,s9,s7
     4bc:	05f78b83          	lb	s7,95(a5)
     4c0:	01160633          	add	a2,a2,a7
     4c4:	05b78883          	lb	a7,91(a5)
     4c8:	01a60633          	add	a2,a2,s10
     4cc:	06278d03          	lb	s10,98(a5)
     4d0:	036c0c33          	mul	s8,s8,s6
     4d4:	06378b03          	lb	s6,99(a5)
     4d8:	01960633          	add	a2,a2,s9
     4dc:	06678c83          	lb	s9,102(a5)
     4e0:	03f888b3          	mul	a7,a7,t6
     4e4:	06778f83          	lb	t6,103(a5)
     4e8:	01860633          	add	a2,a2,s8
     4ec:	06a78c03          	lb	s8,106(a5)
     4f0:	03ed8db3          	mul	s11,s11,t5
     4f4:	01160633          	add	a2,a2,a7
     4f8:	03eb8bb3          	mul	s7,s7,t5
     4fc:	06b78f03          	lb	t5,107(a5)
     500:	01b70733          	add	a4,a4,s11
     504:	03dd0d33          	mul	s10,s10,t4
     508:	01760633          	add	a2,a2,s7
     50c:	03db0b33          	mul	s6,s6,t4
     510:	01a70d33          	add	s10,a4,s10
     514:	03c80833          	mul	a6,a6,t3
     518:	01660633          	add	a2,a2,s6
     51c:	03c40433          	mul	s0,s0,t3
     520:	010686b3          	add	a3,a3,a6
     524:	03cc8cb3          	mul	s9,s9,t3
     528:	00850533          	add	a0,a0,s0
     52c:	03cf8fb3          	mul	t6,t6,t3
     530:	019d0d33          	add	s10,s10,s9
     534:	026383b3          	mul	t2,t2,t1
     538:	01f60633          	add	a2,a2,t6
     53c:	026282b3          	mul	t0,t0,t1
     540:	007686b3          	add	a3,a3,t2
     544:	026c0c33          	mul	s8,s8,t1
     548:	00550533          	add	a0,a0,t0
     54c:	026f08b3          	mul	a7,t5,t1
     550:	018d0d33          	add	s10,s10,s8
     554:	011608b3          	add	a7,a2,a7
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
     558:	e2f912e3          	bne	s2,a5,37c <convolve_full_tile.constprop.0+0x64>
            reference[pixel * OUTPUTS + channel] = sums[channel];
     55c:	00d4a023          	sw	a3,0(s1)
     560:	00a4a223          	sw	a0,4(s1)
     564:	01a4a423          	sw	s10,8(s1)
     568:	0114a623          	sw	a7,12(s1)
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     56c:	006a0a13          	addi	s4,s4,6
     570:	03000793          	li	a5,48
     574:	01048493          	addi	s1,s1,16
     578:	00698993          	addi	s3,s3,6
     57c:	defa14e3          	bne	s4,a5,364 <convolve_full_tile.constprop.0+0x4c>
}
     580:	02c12403          	lw	s0,44(sp)
     584:	02812483          	lw	s1,40(sp)
     588:	02412903          	lw	s2,36(sp)
     58c:	02012983          	lw	s3,32(sp)
     590:	01c12a03          	lw	s4,28(sp)
     594:	01812a83          	lw	s5,24(sp)
     598:	01412b03          	lw	s6,20(sp)
     59c:	01012b83          	lw	s7,16(sp)
     5a0:	00c12c03          	lw	s8,12(sp)
     5a4:	00812c83          	lw	s9,8(sp)
     5a8:	00412d03          	lw	s10,4(sp)
     5ac:	00012d83          	lw	s11,0(sp)
     5b0:	03010113          	addi	sp,sp,48
     5b4:	00008067          	ret

000005b8 <main>:
    neorv32_uart0_printf("DF_FULL_OUT,%u,", tile);
#endif
    neorv32_uart0_puts(line);
}

int main(void) {
     5b8:	ec010113          	addi	sp,sp,-320
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    const int8_t *filter = vww_filters[FILTER_GROUP];
    struct full_stats stats[2] = {{0}};
     5bc:	05800613          	li	a2,88
     5c0:	00000593          	li	a1,0
     5c4:	0a810513          	addi	a0,sp,168
int main(void) {
     5c8:	12112e23          	sw	ra,316(sp)
     5cc:	12812c23          	sw	s0,312(sp)
     5d0:	12912a23          	sw	s1,308(sp)
     5d4:	13212823          	sw	s2,304(sp)
     5d8:	13312623          	sw	s3,300(sp)
     5dc:	13412423          	sw	s4,296(sp)
     5e0:	13512223          	sw	s5,292(sp)
     5e4:	13612023          	sw	s6,288(sp)
     5e8:	11712e23          	sw	s7,284(sp)
     5ec:	11812c23          	sw	s8,280(sp)
     5f0:	11912a23          	sw	s9,276(sp)
     5f4:	11a12823          	sw	s10,272(sp)
     5f8:	11b12623          	sw	s11,268(sp)
    struct full_stats stats[2] = {{0}};
     5fc:	7c4010ef          	jal	1dc0 <memset>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
#ifdef DF_PACKED_INT8
    uint32_t config_cycles = 0;
#endif
    neorv32_rte_setup();
     600:	248010ef          	jal	1848 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     604:	000055b7          	lui	a1,0x5
     608:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     60c:	00000613          	li	a2,0
     610:	fff50537          	lui	a0,0xfff50
     614:	2e4010ef          	jal	18f8 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     618:	00100793          	li	a5,1
     61c:	3207b073          	csrc	mcountinhibit,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     620:	b0002af3          	csrr	s5,mcycle
    for (uint32_t i = 0; i < bytes; i += 4) {
     624:	000027b7          	lui	a5,0x2
     628:	f00005b7          	lui	a1,0xf0000
     62c:	44478793          	addi	a5,a5,1092 # 2444 <vww_filters>
     630:	09458593          	addi	a1,a1,148 # f0000094 <__crt0_stack_top+0x6fffe094>
     634:	06c78713          	addi	a4,a5,108
     638:	0d878813          	addi	a6,a5,216
     63c:	40f585b3          	sub	a1,a1,a5
     640:	f00008b7          	lui	a7,0xf0000
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     644:	00174783          	lbu	a5,1(a4)
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     648:	00274603          	lbu	a2,2(a4)
        *destination++ = (uint32_t)(uint8_t)source[i] |
     64c:	00074503          	lbu	a0,0(a4)
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     650:	00374683          	lbu	a3,3(a4)
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     654:	00879793          	slli	a5,a5,0x8
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     658:	01061613          	slli	a2,a2,0x10
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     65c:	00c7e7b3          	or	a5,a5,a2
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     660:	01869693          	slli	a3,a3,0x18
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     664:	00a7e7b3          	or	a5,a5,a0
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     668:	00d7e7b3          	or	a5,a5,a3
     66c:	00e586b3          	add	a3,a1,a4
        *destination++ = (uint32_t)(uint8_t)source[i] |
     670:	00f6a023          	sw	a5,0(a3)
    for (uint32_t i = 0; i < bytes; i += 4) {
     674:	00470713          	addi	a4,a4,4
     678:	fce816e3          	bne	a6,a4,644 <main+0x8c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     67c:	b0002473          	csrr	s0,mcycle
     680:	b0002bf3          	csrr	s7,mcycle
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     684:	ffffc737          	lui	a4,0xffffc
     688:	f00007b7          	lui	a5,0xf0000
     68c:	d9170713          	addi	a4,a4,-623 # ffffbd91 <__crt0_stack_top+0x7fff9d91>
     690:	40e7a023          	sw	a4,1024(a5) # f0000400 <__crt0_stack_top+0x6fffe400>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     694:	77586737          	lui	a4,0x77586
     698:	f00007b7          	lui	a5,0xf0000
     69c:	18870713          	addi	a4,a4,392 # 77586188 <__neorv32_rom_size+0x77582188>
     6a0:	44e7a023          	sw	a4,1088(a5) # f0000440 <__crt0_stack_top+0x6fffe440>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6a4:	ff700693          	li	a3,-9
     6a8:	f00007b7          	lui	a5,0xf0000
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     6ac:	00013737          	lui	a4,0x13
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6b0:	48d7a023          	sw	a3,1152(a5) # f0000480 <__crt0_stack_top+0x6fffe480>
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     6b4:	72670713          	addi	a4,a4,1830 # 13726 <__neorv32_rom_size+0xf726>
     6b8:	f00007b7          	lui	a5,0xf0000
     6bc:	40e7a223          	sw	a4,1028(a5) # f0000404 <__crt0_stack_top+0x6fffe404>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     6c0:	590a1737          	lui	a4,0x590a1
     6c4:	f00007b7          	lui	a5,0xf0000
     6c8:	17370713          	addi	a4,a4,371 # 590a1173 <__neorv32_rom_size+0x5909d173>
     6cc:	44e7a223          	sw	a4,1092(a5) # f0000444 <__crt0_stack_top+0x6fffe444>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6d0:	f00007b7          	lui	a5,0xf0000
     6d4:	ff600713          	li	a4,-10
     6d8:	48e7a223          	sw	a4,1156(a5) # f0000484 <__crt0_stack_top+0x6fffe484>
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     6dc:	00002737          	lui	a4,0x2
     6e0:	f00007b7          	lui	a5,0xf0000
     6e4:	7f070713          	addi	a4,a4,2032 # 27f0 <__crt0_copy_data_src_begin+0xcc>
     6e8:	40e7a423          	sw	a4,1032(a5) # f0000408 <__crt0_stack_top+0x6fffe408>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     6ec:	500f9737          	lui	a4,0x500f9
     6f0:	f00007b7          	lui	a5,0xf0000
     6f4:	36570713          	addi	a4,a4,869 # 500f9365 <__neorv32_rom_size+0x500f5365>
     6f8:	44e7a423          	sw	a4,1096(a5) # f0000448 <__crt0_stack_top+0x6fffe448>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6fc:	f00007b7          	lui	a5,0xf0000
     700:	ff800713          	li	a4,-8
     704:	48e7a423          	sw	a4,1160(a5) # f0000488 <__crt0_stack_top+0x6fffe488>
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     708:	0000b737          	lui	a4,0xb
     70c:	f00007b7          	lui	a5,0xf0000
     710:	2d870713          	addi	a4,a4,728 # b2d8 <__neorv32_rom_size+0x72d8>
     714:	40e7a623          	sw	a4,1036(a5) # f000040c <__crt0_stack_top+0x6fffe40c>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     718:	40ee5737          	lui	a4,0x40ee5
     71c:	f00007b7          	lui	a5,0xf0000
     720:	08470713          	addi	a4,a4,132 # 40ee5084 <__neorv32_rom_size+0x40ee1084>
     724:	44e7a623          	sw	a4,1100(a5) # f000044c <__crt0_stack_top+0x6fffe44c>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     728:	f00007b7          	lui	a5,0xf0000
     72c:	48d7a623          	sw	a3,1164(a5) # f000048c <__crt0_stack_top+0x6fffe48c>
    regs[0x4c0 / 4] = (uint32_t)(uint8_t)VWW_CONV3X3_OUTPUT_ZERO |
     730:	007f87b7          	lui	a5,0x7f8
     734:	08078793          	addi	a5,a5,128 # 7f8080 <__neorv32_rom_size+0x7f4080>
     738:	4cf8a023          	sw	a5,1216(a7) # f00004c0 <__crt0_stack_top+0x6fffe4c0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     73c:	b0002b73          	csrr	s6,mcycle
#ifdef DF_PACKED_INT8
    const uint32_t begin_config = cycle();
    configure_requantizer(regs);
    config_cycles = cycle() - begin_config;
#endif
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     740:	1c92d6b7          	lui	a3,0x1c92d
     744:	80000637          	lui	a2,0x80000
     748:	ea068693          	addi	a3,a3,-352 # 1c92cea0 <__neorv32_rom_size+0x1c928ea0>
                    state *= UINT32_C(0x7feb352d);
     74c:	7feb3a37          	lui	s4,0x7feb3
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     750:	00196937          	lui	s2,0x196
     754:	0d860493          	addi	s1,a2,216 # 800000d8 <packed_input>
     758:	00d12a23          	sw	a3,20(sp)
                    state *= UINT32_C(0x7feb352d);
     75c:	52da0a13          	addi	s4,s4,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     760:	60d90913          	addi	s2,s2,1549 # 19660d <__neorv32_rom_size+0x19260d>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
     764:	00000513          	li	a0,0
     768:	02012a23          	sw	zero,52(sp)
     76c:	02012823          	sw	zero,48(sp)
     770:	02012623          	sw	zero,44(sp)
     774:	00300713          	li	a4,3
     778:	05512823          	sw	s5,80(sp)
     77c:	04812a23          	sw	s0,84(sp)
     780:	05612c23          	sw	s6,88(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     784:	01412783          	lw	a5,20(sp)
     788:	034956b7          	lui	a3,0x3495
     78c:	61f68693          	addi	a3,a3,1567 # 349561f <__neorv32_rom_size+0x349161f>
     790:	02f70633          	mul	a2,a4,a5
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     794:	0032dab7          	lui	s5,0x32d
        const uint32_t row = STRIDE * y + dy;
     798:	ffd70793          	addi	a5,a4,-3
     79c:	05712e23          	sw	s7,92(sp)
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     7a0:	c1aa8a93          	addi	s5,s5,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
        const uint32_t row = STRIDE * y + dy;
     7a4:	04f12423          	sw	a5,72(sp)
     7a8:	00050b13          	mv	s6,a0
     7ac:	00000d93          	li	s11,0
     7b0:	00070b93          	mv	s7,a4
     7b4:	00d606b3          	add	a3,a2,a3
     7b8:	04d12623          	sw	a3,76(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     7bc:	b00027f3          	csrr	a5,mcycle
     7c0:	004c38b7          	lui	a7,0x4c3
     7c4:	fa0d8e93          	addi	t4,s11,-96
     7c8:	22788893          	addi	a7,a7,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     7cc:	031e8eb3          	mul	t4,t4,a7
     7d0:	04c12803          	lw	a6,76(sp)
     7d4:	04812e03          	lw	t3,72(sp)
     7d8:	02f12c23          	sw	a5,56(sp)
    int8_t *destination = activations;
     7dc:	b4818793          	addi	a5,gp,-1208 # 80000348 <activations>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     7e0:	f8000513          	li	a0,-128
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     7e4:	06000713          	li	a4,96
     7e8:	4eee0c63          	beq	t3,a4,ce0 <main+0x728>
     7ec:	010e86b3          	add	a3,t4,a6
     7f0:	03378f13          	addi	t5,a5,51
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     7f4:	01568333          	add	t1,a3,s5
     7f8:	01268fb3          	add	t6,a3,s2
                    state ^= state >> 16;
     7fc:	01035613          	srli	a2,t1,0x10
     800:	0106d713          	srli	a4,a3,0x10
     804:	010fd593          	srli	a1,t6,0x10
     808:	00664633          	xor	a2,a2,t1
     80c:	00d74733          	xor	a4,a4,a3
                    state *= UINT32_C(0x7feb352d);
     810:	00078313          	mv	t1,a5
                    state ^= state >> 16;
     814:	01f5c5b3          	xor	a1,a1,t6
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     818:	00378793          	addi	a5,a5,3
                if (row >= IMAGE_SIDE || col + dx >= IMAGE_SIDE) {
     81c:	46d81863          	bne	a6,a3,c8c <main+0x6d4>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     820:	00a30023          	sb	a0,0(t1)
     824:	00a300a3          	sb	a0,1(t1)
     828:	00a30123          	sb	a0,2(t1)
    for (uint32_t dy = 0; dy < FILTER; ++dy) {
     82c:	01412703          	lw	a4,20(sp)
     830:	001e0e13          	addi	t3,t3,1
     834:	00e80833          	add	a6,a6,a4
     838:	fbcb96e3          	bne	s7,t3,7e4 <main+0x22c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     83c:	b00027f3          	csrr	a5,mcycle
     840:	02f12223          	sw	a5,36(sp)
            const uint32_t begin = cycle();
            prepare_strip(y, x);
            const uint32_t prepared = cycle();
            convolve_full_tile(filter);
     844:	ad5ff0ef          	jal	318 <convolve_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     848:	b00027f3          	csrr	a5,mcycle
     84c:	02f12423          	sw	a5,40(sp)
            const uint32_t computed = cycle();
            requantize_full_tile(reference, expected_int8);
     850:	991ff0ef          	jal	1e0 <requantize_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     854:	b00027f3          	csrr	a5,mcycle
            const uint32_t end = cycle();
            input_cycles += prepared - begin;
            c_compute += computed - prepared;
            c_requant += end - computed;
            for (uint32_t order = 0; order < 2; ++order) {
     858:	000029b7          	lui	s3,0x2
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     85c:	9b018c93          	addi	s9,gp,-1616 # 800001b0 <output_int8>
     860:	3f098993          	addi	s3,s3,1008 # 23f0 <hex.0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     864:	20000c13          	li	s8,512
     868:	03712e23          	sw	s7,60(sp)
     86c:	05b12023          	sw	s11,64(sp)
     870:	000b0413          	mv	s0,s6
     874:	04f12223          	sw	a5,68(sp)
                const uint32_t expanded = (tiles + order) & 1U;
     878:	00147b93          	andi	s7,s0,1
    const int8_t *data = expanded ? windows : activations;
     87c:	520b9c63          	bnez	s7,db4 <main+0x7fc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     880:	b00027f3          	csrr	a5,mcycle
     884:	02f12023          	sw	a5,32(sp)
     888:	02700d13          	li	s10,39
    const int8_t *data = expanded ? windows : activations;
     88c:	b4818293          	addi	t0,gp,-1208 # 80000348 <activations>
    const uint32_t bytes = expanded ? WINDOW_BYTES : WIRE_ACTIVATION_BYTES;
     890:	09c00593          	li	a1,156
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     894:	b0002e73          	csrr	t3,mcycle
    for (uint32_t i = 0; i < bytes; i += 4) {
     898:	00000713          	li	a4,0
                              ((uint32_t)(uint8_t)source[i + 1] << 8) |
     89c:	0012c783          	lbu	a5,1(t0)
                              ((uint32_t)(uint8_t)source[i + 2] << 16) |
     8a0:	0022c683          	lbu	a3,2(t0)
        packed_input[i / 4] = (uint32_t)(uint8_t)source[i] |
     8a4:	0002c603          	lbu	a2,0(t0)
                              ((uint32_t)(uint8_t)source[i + 1] << 8) |
     8a8:	00879793          	slli	a5,a5,0x8
                              ((uint32_t)(uint8_t)source[i + 2] << 16) |
     8ac:	01069693          	slli	a3,a3,0x10
                              ((uint32_t)(uint8_t)source[i + 1] << 8) |
     8b0:	00d7e7b3          	or	a5,a5,a3
     8b4:	00c7e7b3          	or	a5,a5,a2
                              ((uint32_t)(uint8_t)source[i + 3] << 24);
     8b8:	0032c603          	lbu	a2,3(t0)
        packed_input[i / 4] = (uint32_t)(uint8_t)source[i] |
     8bc:	ffc77693          	andi	a3,a4,-4
     8c0:	00d486b3          	add	a3,s1,a3
                              ((uint32_t)(uint8_t)source[i + 3] << 24);
     8c4:	01861613          	slli	a2,a2,0x18
                              ((uint32_t)(uint8_t)source[i + 2] << 16) |
     8c8:	00c7e7b3          	or	a5,a5,a2
        packed_input[i / 4] = (uint32_t)(uint8_t)source[i] |
     8cc:	00f6a023          	sw	a5,0(a3)
    for (uint32_t i = 0; i < bytes; i += 4) {
     8d0:	00470713          	addi	a4,a4,4
     8d4:	00428293          	addi	t0,t0,4
     8d8:	fcb762e3          	bltu	a4,a1,89c <main+0x2e4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8dc:	01c12e23          	sw	t3,28(sp)
     8e0:	b0002df3          	csrr	s11,mcycle
    copy_calibrated(copy_sink, packed_input, bytes / sizeof(uint32_t));
     8e4:	800007b7          	lui	a5,0x80000
     8e8:	000d0613          	mv	a2,s10
     8ec:	00048593          	mv	a1,s1
     8f0:	00078513          	mv	a0,a5
     8f4:	8cdff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8f8:	b0002373          	csrr	t1,mcycle
    copy_calibrated((volatile uint32_t *)(regs + A_WORD), packed_input,
     8fc:	f0000537          	lui	a0,0xf0000
     900:	000d0613          	mv	a2,s10
     904:	00048593          	mv	a1,s1
     908:	01050513          	addi	a0,a0,16 # f0000010 <__crt0_stack_top+0x6fffe010>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     90c:	00612c23          	sw	t1,24(sp)
    copy_calibrated((volatile uint32_t *)(regs + A_WORD), packed_input,
     910:	8b1ff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     914:	b0002f73          	csrr	t5,mcycle
    regs[0] = 1U | (expanded << 1);
     918:	001b9713          	slli	a4,s7,0x1
     91c:	00176713          	ori	a4,a4,1
     920:	f00007b7          	lui	a5,0xf0000
    uint32_t polls = 0;
     924:	01c12e03          	lw	t3,28(sp)
     928:	01812303          	lw	t1,24(sp)
    regs[0] = 1U | (expanded << 1);
     92c:	00e7a023          	sw	a4,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>
    uint32_t polls = 0;
     930:	00000693          	li	a3,0
     934:	0080006f          	j	93c <main+0x384>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     938:	01868a63          	beq	a3,s8,94c <main+0x394>
        status = regs[1];
     93c:	0047ad03          	lw	s10,4(a5)
        ++polls;
     940:	00168693          	addi	a3,a3,1
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     944:	001d7d13          	andi	s10,s10,1
     948:	fe0d08e3          	beqz	s10,938 <main+0x380>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     94c:	b0002573          	csrr	a0,mcycle
    if ((status & 1U) == 0U)
     950:	4e0d0c63          	beqz	s10,e48 <main+0x890>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     954:	f00007b7          	lui	a5,0xf0000
     958:	30078793          	addi	a5,a5,768 # f0000300 <__crt0_stack_top+0x6fffe300>
     95c:	0007a783          	lw	a5,0(a5)
     960:	f00005b7          	lui	a1,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     964:	9af1a823          	sw	a5,-1616(gp) # 800001b0 <output_int8>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     968:	f0000637          	lui	a2,0xf0000
     96c:	f0000737          	lui	a4,0xf0000
     970:	f00007b7          	lui	a5,0xf0000
     974:	30458593          	addi	a1,a1,772 # f0000304 <__crt0_stack_top+0x6fffe304>
     978:	30860613          	addi	a2,a2,776 # f0000308 <__crt0_stack_top+0x6fffe308>
     97c:	30c70713          	addi	a4,a4,780 # f000030c <__crt0_stack_top+0x6fffe30c>
     980:	31078793          	addi	a5,a5,784 # f0000310 <__crt0_stack_top+0x6fffe310>
     984:	0005a583          	lw	a1,0(a1)
     988:	00062603          	lw	a2,0(a2)
     98c:	00072703          	lw	a4,0(a4)
     990:	0007a783          	lw	a5,0(a5)
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     994:	00cca423          	sw	a2,8(s9)
     998:	00eca623          	sw	a4,12(s9)
     99c:	00fca823          	sw	a5,16(s9)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     9a0:	f0000637          	lui	a2,0xf0000
     9a4:	f0000737          	lui	a4,0xf0000
     9a8:	f00007b7          	lui	a5,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     9ac:	00bca223          	sw	a1,4(s9)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     9b0:	31460613          	addi	a2,a2,788 # f0000314 <__crt0_stack_top+0x6fffe314>
     9b4:	31870713          	addi	a4,a4,792 # f0000318 <__crt0_stack_top+0x6fffe318>
     9b8:	31c78793          	addi	a5,a5,796 # f000031c <__crt0_stack_top+0x6fffe31c>
     9bc:	00062603          	lw	a2,0(a2)
     9c0:	00072703          	lw	a4,0(a4)
     9c4:	0007a783          	lw	a5,0(a5)
    const uint32_t mmio = loaded - addressed;
     9c8:	406f0fb3          	sub	t6,t5,t1
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     9cc:	00ccaa23          	sw	a2,20(s9)
     9d0:	00ecac23          	sw	a4,24(s9)
     9d4:	00fcae23          	sw	a5,28(s9)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     9d8:	b0002873          	csrr	a6,mcycle
    stats->prepare += prepared - begin;
     9dc:	02c00613          	li	a2,44
     9e0:	02cb8633          	mul	a2,s7,a2
     9e4:	10010593          	addi	a1,sp,256
     9e8:	02012883          	lw	a7,32(sp)
    stats->pack += packed - prepared;
     9ec:	41cd82b3          	sub	t0,s11,t3
    stats->load += packed - prepared + mmio;
     9f0:	005f83b3          	add	t2,t6,t0
     9f4:	9d018713          	addi	a4,gp,-1584 # 800001d0 <expected_int8>
     9f8:	000c8793          	mv	a5,s9
    stats->prepare += prepared - begin;
     9fc:	00c58633          	add	a2,a1,a2
    stats->wait += ready - loaded;
     a00:	fb062583          	lw	a1,-80(a2)
     a04:	41e585b3          	sub	a1,a1,t5
     a08:	00a585b3          	add	a1,a1,a0
     a0c:	fab62823          	sw	a1,-80(a2)
    stats->prepare += prepared - begin;
     a10:	fa862583          	lw	a1,-88(a2)
    stats->address_loop += address_loop;
     a14:	fcc62f03          	lw	t5,-52(a2)
    stats->prepare += prepared - begin;
     a18:	00be05b3          	add	a1,t3,a1
     a1c:	411585b3          	sub	a1,a1,a7
    stats->axi_handshake += mmio - address_loop;
     a20:	fd062e03          	lw	t3,-48(a2)
    stats->prepare += prepared - begin;
     a24:	fab62423          	sw	a1,-88(a2)
    stats->pack += packed - prepared;
     a28:	fc862583          	lw	a1,-56(a2)
    stats->axi_handshake += mmio - address_loop;
     a2c:	01cd8e33          	add	t3,s11,t3
     a30:	01fe0e33          	add	t3,t3,t6
    stats->pack += packed - prepared;
     a34:	005585b3          	add	a1,a1,t0
    stats->read += received - ready;
     a38:	fb462f83          	lw	t6,-76(a2)
    stats->pack += packed - prepared;
     a3c:	fcb62423          	sw	a1,-56(a2)
    stats->axi_handshake += mmio - address_loop;
     a40:	406e0e33          	sub	t3,t3,t1
    stats->load += packed - prepared + mmio;
     a44:	fac62583          	lw	a1,-84(a2)
    stats->address_loop += address_loop;
     a48:	01e30333          	add	t1,t1,t5
    stats->polls += polls;
     a4c:	fbc62f03          	lw	t5,-68(a2)
    stats->read += received - ready;
     a50:	40af8fb3          	sub	t6,t6,a0
    stats->load += packed - prepared + mmio;
     a54:	007585b3          	add	a1,a1,t2
    stats->address_loop += address_loop;
     a58:	41b30533          	sub	a0,t1,s11
    stats->polls += polls;
     a5c:	00df0f33          	add	t5,t5,a3
    stats->read += received - ready;
     a60:	010f8333          	add	t1,t6,a6
    stats->load += packed - prepared + mmio;
     a64:	fab62623          	sw	a1,-84(a2)
    stats->read += received - ready;
     a68:	fa662a23          	sw	t1,-76(a2)
     a6c:	fc462583          	lw	a1,-60(a2)
    stats->address_loop += address_loop;
     a70:	fca62623          	sw	a0,-52(a2)
    stats->axi_handshake += mmio - address_loop;
     a74:	fdc62823          	sw	t3,-48(a2)
    stats->polls += polls;
     a78:	fbe62e23          	sw	t5,-68(a2)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a7c:	020c8313          	addi	t1,s9,32
    stats->polls += polls;
     a80:	000c8613          	mv	a2,s9
        stats->output_errors += output_int8[i] != expected_int8[i];
     a84:	00060683          	lb	a3,0(a2)
     a88:	00070503          	lb	a0,0(a4)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a8c:	00160613          	addi	a2,a2,1
     a90:	00170713          	addi	a4,a4,1
        stats->output_errors += output_int8[i] != expected_int8[i];
     a94:	40a686b3          	sub	a3,a3,a0
     a98:	00d036b3          	snez	a3,a3
     a9c:	00d585b3          	add	a1,a1,a3
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     aa0:	fe6612e3          	bne	a2,t1,a84 <main+0x4cc>
     aa4:	02c00713          	li	a4,44
     aa8:	02eb8733          	mul	a4,s7,a4
     aac:	06410613          	addi	a2,sp,100
     ab0:	0a410513          	addi	a0,sp,164
     ab4:	00e10733          	add	a4,sp,a4
     ab8:	0cb72223          	sw	a1,196(a4)
        const uint8_t value = (uint8_t)output_int8[i];
     abc:	00078703          	lb	a4,0(a5)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     ac0:	00260613          	addi	a2,a2,2
     ac4:	00178793          	addi	a5,a5,1
        line[2 * i] = hex[value >> 4];
     ac8:	0ff77693          	zext.b	a3,a4
     acc:	0046d693          	srli	a3,a3,0x4
        line[2 * i + 1] = hex[value & 15U];
     ad0:	00f77713          	andi	a4,a4,15
        line[2 * i] = hex[value >> 4];
     ad4:	00d986b3          	add	a3,s3,a3
        line[2 * i + 1] = hex[value & 15U];
     ad8:	00e98733          	add	a4,s3,a4
        line[2 * i] = hex[value >> 4];
     adc:	0006c683          	lbu	a3,0(a3)
        line[2 * i + 1] = hex[value & 15U];
     ae0:	00074703          	lbu	a4,0(a4)
        line[2 * i] = hex[value >> 4];
     ae4:	fed60f23          	sb	a3,-2(a2)
        line[2 * i + 1] = hex[value & 15U];
     ae8:	fee60fa3          	sb	a4,-1(a2)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     aec:	fca618e3          	bne	a2,a0,abc <main+0x504>
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     af0:	000025b7          	lui	a1,0x2
    line[RESULT_COUNT * 2] = '\n';
     af4:	00a00793          	li	a5,10
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     af8:	000b8613          	mv	a2,s7
     afc:	00c58593          	addi	a1,a1,12 # 200c <__neorv32_ram_size+0xc>
     b00:	000b0693          	mv	a3,s6
     b04:	fff50537          	lui	a0,0xfff50
    line[RESULT_COUNT * 2] = '\n';
     b08:	0af11223          	sh	a5,164(sp)
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     b0c:	278010ef          	jal	1d84 <neorv32_uart_printf>
    neorv32_uart0_puts(line);
     b10:	06410593          	addi	a1,sp,100
     b14:	fff50537          	lui	a0,0xfff50
     b18:	679000ef          	jal	1990 <neorv32_uart_puts>
            for (uint32_t order = 0; order < 2; ++order) {
     b1c:	00140413          	addi	s0,s0,1
     b20:	002b0793          	addi	a5,s6,2
     b24:	d4879ae3          	bne	a5,s0,878 <main+0x2c0>
     b28:	02c12703          	lw	a4,44(sp)
     b2c:	03812683          	lw	a3,56(sp)
     b30:	03012603          	lw	a2,48(sp)
     b34:	04412783          	lw	a5,68(sp)
     b38:	40d70733          	sub	a4,a4,a3
     b3c:	02812683          	lw	a3,40(sp)
     b40:	04012d83          	lw	s11,64(sp)
     b44:	03c12b83          	lw	s7,60(sp)
     b48:	00c686b3          	add	a3,a3,a2
     b4c:	03412603          	lw	a2,52(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     b50:	010d8d93          	addi	s11,s11,16
#endif
            }
#ifndef DF_PACKED_INT8
            print_full_tile(tiles, 0);
#endif
            ++tiles;
     b54:	001b0b13          	addi	s6,s6,1
     b58:	00c787b3          	add	a5,a5,a2
            input_cycles += prepared - begin;
     b5c:	02412603          	lw	a2,36(sp)
     b60:	00e60733          	add	a4,a2,a4
     b64:	02e12623          	sw	a4,44(sp)
            c_compute += computed - prepared;
     b68:	40c68733          	sub	a4,a3,a2
     b6c:	02e12823          	sw	a4,48(sp)
            c_requant += end - computed;
     b70:	02812703          	lw	a4,40(sp)
     b74:	40e787b3          	sub	a5,a5,a4
     b78:	02f12a23          	sw	a5,52(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     b7c:	06000793          	li	a5,96
     b80:	c2fd9ee3          	bne	s11,a5,7bc <main+0x204>
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     b84:	002b8713          	addi	a4,s7,2
     b88:	06300793          	li	a5,99
     b8c:	05c12b83          	lw	s7,92(sp)
     b90:	000b0513          	mv	a0,s6
     b94:	bef718e3          	bne	a4,a5,784 <main+0x1cc>
        }
    }
    neorv32_uart0_printf("DF_FULL_SW,%u,%u,%u,%u,%u,%u\n",
     b98:	05012a83          	lw	s5,80(sp)
     b9c:	05412403          	lw	s0,84(sp)
     ba0:	03412883          	lw	a7,52(sp)
     ba4:	03012803          	lw	a6,48(sp)
     ba8:	02c12703          	lw	a4,44(sp)
     bac:	000025b7          	lui	a1,0x2
     bb0:	415407b3          	sub	a5,s0,s5
     bb4:	00050693          	mv	a3,a0
     bb8:	05812b03          	lw	s6,88(sp)
     bbc:	02858593          	addi	a1,a1,40 # 2028 <__neorv32_ram_size+0x28>
     bc0:	00100613          	li	a2,1
     bc4:	fff50537          	lui	a0,0xfff50
     bc8:	01a12a23          	sw	s10,20(sp)
     bcc:	1b8010ef          	jal	1d84 <neorv32_uart_printf>
                         (uint32_t)FILTER_GROUP, tiles, input_cycles, weight_cycles, c_compute, c_requant);
#ifdef DF_PACKED_INT8
    neorv32_uart0_printf("DF_FULL_PACKED,%u,%u,%u\n", (uint32_t)FILTER_GROUP, config_cycles, 4 * 13);
     bd0:	000025b7          	lui	a1,0x2
     bd4:	417b06b3          	sub	a3,s6,s7
     bd8:	04858593          	addi	a1,a1,72 # 2048 <__neorv32_ram_size+0x48>
     bdc:	03400713          	li	a4,52
     be0:	00100613          	li	a2,1
     be4:	fff50537          	lui	a0,0xfff50
     be8:	19c010ef          	jal	1d84 <neorv32_uart_printf>
#endif
    for (uint32_t layout = 0; layout < 2; ++layout) {
     bec:	01412a83          	lw	s5,20(sp)
     bf0:	000029b7          	lui	s3,0x2
     bf4:	00002937          	lui	s2,0x2
     bf8:	0a810413          	addi	s0,sp,168
        const struct full_stats *m = &stats[layout];
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     bfc:	06498993          	addi	s3,s3,100 # 2064 <__neorv32_ram_size+0x64>
                             layout, m->prepare, m->load, m->wait, m->read, m->requant, m->polls,
                             m->raw_errors, m->output_errors);
#ifdef DF_PACKED_INT8
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     c00:	08c90913          	addi	s2,s2,140 # 208c <__neorv32_ram_size+0x8c>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     c04:	00000493          	li	s1,0
     c08:	00100a13          	li	s4,1
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     c0c:	01c42683          	lw	a3,28(s0)
     c10:	01842703          	lw	a4,24(s0)
     c14:	01442783          	lw	a5,20(s0)
     c18:	00d12423          	sw	a3,8(sp)
     c1c:	00e12223          	sw	a4,4(sp)
     c20:	00f12023          	sw	a5,0(sp)
     c24:	01042883          	lw	a7,16(s0)
     c28:	00c42803          	lw	a6,12(s0)
     c2c:	00842783          	lw	a5,8(s0)
     c30:	00442703          	lw	a4,4(s0)
     c34:	00042683          	lw	a3,0(s0)
     c38:	00048613          	mv	a2,s1
     c3c:	00098593          	mv	a1,s3
     c40:	fff50537          	lui	a0,0xfff50
     c44:	140010ef          	jal	1d84 <neorv32_uart_printf>
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     c48:	02842783          	lw	a5,40(s0)
     c4c:	02442703          	lw	a4,36(s0)
     c50:	02042683          	lw	a3,32(s0)
     c54:	00048613          	mv	a2,s1
     c58:	00090593          	mv	a1,s2
     c5c:	fff50537          	lui	a0,0xfff50
     c60:	124010ef          	jal	1d84 <neorv32_uart_printf>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     c64:	02c40413          	addi	s0,s0,44
     c68:	23449c63          	bne	s1,s4,ea0 <main+0x8e8>
                             layout, m->pack, m->address_loop, m->axi_handshake);
#endif
    }
    neorv32_uart0_puts("DF_FULL_DONE\n");
     c6c:	000025b7          	lui	a1,0x2
     c70:	0a858593          	addi	a1,a1,168 # 20a8 <__neorv32_ram_size+0xa8>
     c74:	fff50537          	lui	a0,0xfff50
     c78:	519000ef          	jal	1990 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     c7c:	80000537          	lui	a0,0x80000
     c80:	2d4000ef          	jal	f54 <neorv32_gpio_port_set>
    return 0;
     c84:	00000513          	li	a0,0
     c88:	1dc0006f          	j	e64 <main+0x8ac>
                    state *= UINT32_C(0x7feb352d);
     c8c:	03470733          	mul	a4,a4,s4
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     c90:	011686b3          	add	a3,a3,a7
                    state *= UINT32_C(0x7feb352d);
     c94:	034585b3          	mul	a1,a1,s4
                    state ^= state >> 15;
     c98:	00f75313          	srli	t1,a4,0xf
     c9c:	00e34733          	xor	a4,t1,a4
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     ca0:	01875713          	srli	a4,a4,0x18
     ca4:	f8070713          	addi	a4,a4,-128
                    state *= UINT32_C(0x7feb352d);
     ca8:	03460633          	mul	a2,a2,s4
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     cac:	fee78ea3          	sb	a4,-3(a5)
                    state ^= state >> 15;
     cb0:	00f5d713          	srli	a4,a1,0xf
     cb4:	00b74733          	xor	a4,a4,a1
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     cb8:	01875713          	srli	a4,a4,0x18
     cbc:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     cc0:	fee78f23          	sb	a4,-2(a5)
                    state ^= state >> 15;
     cc4:	00f65713          	srli	a4,a2,0xf
     cc8:	00c74733          	xor	a4,a4,a2
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     ccc:	01875713          	srli	a4,a4,0x18
     cd0:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     cd4:	fee78fa3          	sb	a4,-1(a5)
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     cd8:	b0ff1ee3          	bne	t5,a5,7f4 <main+0x23c>
     cdc:	b51ff06f          	j	82c <main+0x274>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     ce0:	00a78023          	sb	a0,0(a5)
     ce4:	00a780a3          	sb	a0,1(a5)
     ce8:	00a78123          	sb	a0,2(a5)
     cec:	00a781a3          	sb	a0,3(a5)
     cf0:	00a78223          	sb	a0,4(a5)
     cf4:	00a782a3          	sb	a0,5(a5)
     cf8:	00a78323          	sb	a0,6(a5)
     cfc:	00a783a3          	sb	a0,7(a5)
     d00:	00a78423          	sb	a0,8(a5)
     d04:	00a784a3          	sb	a0,9(a5)
     d08:	00a78523          	sb	a0,10(a5)
     d0c:	00a785a3          	sb	a0,11(a5)
     d10:	00a78623          	sb	a0,12(a5)
     d14:	00a786a3          	sb	a0,13(a5)
     d18:	00a78723          	sb	a0,14(a5)
     d1c:	00a787a3          	sb	a0,15(a5)
     d20:	00a78823          	sb	a0,16(a5)
     d24:	00a788a3          	sb	a0,17(a5)
     d28:	00a78923          	sb	a0,18(a5)
     d2c:	00a789a3          	sb	a0,19(a5)
     d30:	00a78a23          	sb	a0,20(a5)
     d34:	00a78aa3          	sb	a0,21(a5)
     d38:	00a78b23          	sb	a0,22(a5)
     d3c:	00a78ba3          	sb	a0,23(a5)
     d40:	00a78c23          	sb	a0,24(a5)
     d44:	00a78ca3          	sb	a0,25(a5)
     d48:	00a78d23          	sb	a0,26(a5)
     d4c:	00a78da3          	sb	a0,27(a5)
     d50:	00a78e23          	sb	a0,28(a5)
     d54:	00a78ea3          	sb	a0,29(a5)
     d58:	00a78f23          	sb	a0,30(a5)
     d5c:	00a78fa3          	sb	a0,31(a5)
     d60:	02a78023          	sb	a0,32(a5)
     d64:	02a780a3          	sb	a0,33(a5)
     d68:	02a78123          	sb	a0,34(a5)
     d6c:	02a781a3          	sb	a0,35(a5)
     d70:	02a78223          	sb	a0,36(a5)
     d74:	02a782a3          	sb	a0,37(a5)
     d78:	02a78323          	sb	a0,38(a5)
     d7c:	02a783a3          	sb	a0,39(a5)
     d80:	02a78423          	sb	a0,40(a5)
     d84:	02a784a3          	sb	a0,41(a5)
     d88:	02a78523          	sb	a0,42(a5)
     d8c:	02a785a3          	sb	a0,43(a5)
     d90:	02a78623          	sb	a0,44(a5)
     d94:	02a786a3          	sb	a0,45(a5)
     d98:	02a78723          	sb	a0,46(a5)
     d9c:	02a787a3          	sb	a0,47(a5)
     da0:	02a78823          	sb	a0,48(a5)
     da4:	02a788a3          	sb	a0,49(a5)
     da8:	02a78923          	sb	a0,50(a5)
     dac:	03378793          	addi	a5,a5,51
     db0:	a7dff06f          	j	82c <main+0x274>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     db4:	b00027f3          	csrr	a5,mcycle
     db8:	9f018293          	addi	t0,gp,-1552 # 800001f0 <windows>
     dbc:	02f12023          	sw	a5,32(sp)
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     dc0:	01b28f13          	addi	t5,t0,27
     dc4:	b4818593          	addi	a1,gp,-1208 # 80000348 <activations>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     dc8:	00000613          	li	a2,0
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     dcc:	03000f93          	li	t6,48
     dd0:	fe5f0793          	addi	a5,t5,-27
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     dd4:	00058713          	mv	a4,a1
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     dd8:	00774683          	lbu	a3,7(a4)
     ddc:	00074383          	lbu	t2,0(a4)
     de0:	00174e83          	lbu	t4,1(a4)
     de4:	00274e03          	lbu	t3,2(a4)
     de8:	00374303          	lbu	t1,3(a4)
     dec:	00474883          	lbu	a7,4(a4)
     df0:	00574803          	lbu	a6,5(a4)
     df4:	00674503          	lbu	a0,6(a4)
     df8:	00778023          	sb	t2,0(a5)
     dfc:	01d780a3          	sb	t4,1(a5)
     e00:	01c78123          	sb	t3,2(a5)
     e04:	006781a3          	sb	t1,3(a5)
     e08:	01178223          	sb	a7,4(a5)
     e0c:	010782a3          	sb	a6,5(a5)
     e10:	00a78323          	sb	a0,6(a5)
     e14:	00d783a3          	sb	a3,7(a5)
     e18:	00874683          	lbu	a3,8(a4)
            destination += FILTER * INPUTS;
     e1c:	00978793          	addi	a5,a5,9
        for (uint32_t row = 0; row < FILTER; ++row) {
     e20:	03370713          	addi	a4,a4,51
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     e24:	fed78fa3          	sb	a3,-1(a5)
        for (uint32_t row = 0; row < FILTER; ++row) {
     e28:	fbe798e3          	bne	a5,t5,dd8 <main+0x820>
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     e2c:	00660613          	addi	a2,a2,6
     e30:	01b78f13          	addi	t5,a5,27
     e34:	00658593          	addi	a1,a1,6
     e38:	f9f61ce3          	bne	a2,t6,dd0 <main+0x818>
     e3c:	03600d13          	li	s10,54
     e40:	0d800593          	li	a1,216
     e44:	a51ff06f          	j	894 <main+0x2dc>
                    neorv32_uart0_puts("DF_FULL_ERROR,TIMEOUT\n");
     e48:	000025b7          	lui	a1,0x2
     e4c:	ff058593          	addi	a1,a1,-16 # 1ff0 <__fini_array_end>
     e50:	fff50537          	lui	a0,0xfff50
     e54:	33d000ef          	jal	1990 <neorv32_uart_puts>
                    neorv32_gpio_port_set(UINT32_C(0x80000000));
     e58:	80000537          	lui	a0,0x80000
     e5c:	0f8000ef          	jal	f54 <neorv32_gpio_port_set>
                    return 1;
     e60:	00100513          	li	a0,1
}
     e64:	13c12083          	lw	ra,316(sp)
     e68:	13812403          	lw	s0,312(sp)
     e6c:	13412483          	lw	s1,308(sp)
     e70:	13012903          	lw	s2,304(sp)
     e74:	12c12983          	lw	s3,300(sp)
     e78:	12812a03          	lw	s4,296(sp)
     e7c:	12412a83          	lw	s5,292(sp)
     e80:	12012b03          	lw	s6,288(sp)
     e84:	11c12b83          	lw	s7,284(sp)
     e88:	11812c03          	lw	s8,280(sp)
     e8c:	11412c83          	lw	s9,276(sp)
     e90:	11012d03          	lw	s10,272(sp)
     e94:	10c12d83          	lw	s11,268(sp)
     e98:	14010113          	addi	sp,sp,320
     e9c:	00008067          	ret
    for (uint32_t layout = 0; layout < 2; ++layout) {
     ea0:	000a8493          	mv	s1,s5
     ea4:	d69ff06f          	j	c0c <main+0x654>

00000ea8 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     ea8:	000027b7          	lui	a5,0x2
     eac:	0b878793          	addi	a5,a5,184 # 20b8 <__neorv32_ram_size+0xb8>
     eb0:	0047a683          	lw	a3,4(a5)
     eb4:	0087a703          	lw	a4,8(a5)
     eb8:	0007a803          	lw	a6,0(a5)
     ebc:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     ec0:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     ec4:	00d12823          	sw	a3,16(sp)
     ec8:	00e12a23          	sw	a4,20(sp)
     ecc:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     ed0:	00012e23          	sw	zero,28(sp)
     ed4:	02012023          	sw	zero,32(sp)
     ed8:	02012223          	sw	zero,36(sp)
     edc:	02012423          	sw	zero,40(sp)
     ee0:	02012623          	sw	zero,44(sp)
     ee4:	02012823          	sw	zero,48(sp)
     ee8:	02012a23          	sw	zero,52(sp)
     eec:	02012c23          	sw	zero,56(sp)
     ef0:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     ef4:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     ef8:	ffe60693          	addi	a3,a2,-2
     efc:	00e00793          	li	a5,14
     f00:	03f10713          	addi	a4,sp,63
     f04:	04d7e263          	bltu	a5,a3,f48 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     f08:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     f0c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     f10:	00058693          	mv	a3,a1
    num /= base;
     f14:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     f18:	00f107b3          	add	a5,sp,a5
     f1c:	00c7c783          	lbu	a5,12(a5)
     f20:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     f24:	fec6f2e3          	bgeu	a3,a2,f08 <neorv32_aux_itoa+0x60>
     f28:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     f2c:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     f30:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     f34:	00070663          	beqz	a4,f40 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     f38:	00e50023          	sb	a4,0(a0) # 80000000 <copy_sink>
      buffer++;
     f3c:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     f40:	04010713          	addi	a4,sp,64
     f44:	fef714e3          	bne	a4,a5,f2c <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     f48:	00050023          	sb	zero,0(a0)
}
     f4c:	04010113          	addi	sp,sp,64
     f50:	00008067          	ret

00000f54 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
     f54:	fffc07b7          	lui	a5,0xfffc0
     f58:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
     f5c:	00008067          	ret

00000f60 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     f60:	34011073          	csrw	mscratch,sp
     f64:	f8010113          	addi	sp,sp,-128
     f68:	00112223          	sw	ra,4(sp)
     f6c:	340110f3          	csrrw	ra,mscratch,sp
     f70:	00112423          	sw	ra,8(sp)
     f74:	00312623          	sw	gp,12(sp)
     f78:	00412823          	sw	tp,16(sp)
     f7c:	00512a23          	sw	t0,20(sp)
     f80:	00612c23          	sw	t1,24(sp)
     f84:	00712e23          	sw	t2,28(sp)
     f88:	02812023          	sw	s0,32(sp)
     f8c:	02912223          	sw	s1,36(sp)
     f90:	02a12423          	sw	a0,40(sp)
     f94:	02b12623          	sw	a1,44(sp)
     f98:	02c12823          	sw	a2,48(sp)
     f9c:	02d12a23          	sw	a3,52(sp)
     fa0:	02e12c23          	sw	a4,56(sp)
     fa4:	02f12e23          	sw	a5,60(sp)
     fa8:	05012023          	sw	a6,64(sp)
     fac:	05112223          	sw	a7,68(sp)
     fb0:	05212423          	sw	s2,72(sp)
     fb4:	05312623          	sw	s3,76(sp)
     fb8:	05412823          	sw	s4,80(sp)
     fbc:	05512a23          	sw	s5,84(sp)
     fc0:	05612c23          	sw	s6,88(sp)
     fc4:	05712e23          	sw	s7,92(sp)
     fc8:	07812023          	sw	s8,96(sp)
     fcc:	07912223          	sw	s9,100(sp)
     fd0:	07a12423          	sw	s10,104(sp)
     fd4:	07b12623          	sw	s11,108(sp)
     fd8:	07c12823          	sw	t3,112(sp)
     fdc:	07d12a23          	sw	t4,116(sp)
     fe0:	07e12c23          	sw	t5,120(sp)
     fe4:	07f12e23          	sw	t6,124(sp)
     fe8:	34202573          	csrr	a0,mcause
     fec:	01855593          	srli	a1,a0,0x18
     ff0:	01f57613          	andi	a2,a0,31
     ff4:	00261613          	slli	a2,a2,0x2
     ff8:	00b60633          	add	a2,a2,a1
     ffc:	be418513          	addi	a0,gp,-1052 # 800003e4 <__neorv32_rte_vector_lut>
    1000:	00a60633          	add	a2,a2,a0
    1004:	00062603          	lw	a2,0(a2)
    1008:	000600e7          	jalr	a2
    100c:	34202573          	csrr	a0,mcause
    1010:	00054c63          	bltz	a0,1028 <__neorv32_rte_core+0xc8>
    1014:	00100593          	li	a1,1
    1018:	00b50863          	beq	a0,a1,1028 <__neorv32_rte_core+0xc8>
    101c:	341025f3          	csrr	a1,mepc
    1020:	00458513          	addi	a0,a1,4
    1024:	34151073          	csrw	mepc,a0
    1028:	00412083          	lw	ra,4(sp)
    102c:	00c12183          	lw	gp,12(sp)
    1030:	01012203          	lw	tp,16(sp)
    1034:	01412283          	lw	t0,20(sp)
    1038:	01812303          	lw	t1,24(sp)
    103c:	01c12383          	lw	t2,28(sp)
    1040:	02012403          	lw	s0,32(sp)
    1044:	02412483          	lw	s1,36(sp)
    1048:	02812503          	lw	a0,40(sp)
    104c:	02c12583          	lw	a1,44(sp)
    1050:	03012603          	lw	a2,48(sp)
    1054:	03412683          	lw	a3,52(sp)
    1058:	03812703          	lw	a4,56(sp)
    105c:	03c12783          	lw	a5,60(sp)
    1060:	04012803          	lw	a6,64(sp)
    1064:	04412883          	lw	a7,68(sp)
    1068:	04812903          	lw	s2,72(sp)
    106c:	04c12983          	lw	s3,76(sp)
    1070:	05012a03          	lw	s4,80(sp)
    1074:	05412a83          	lw	s5,84(sp)
    1078:	05812b03          	lw	s6,88(sp)
    107c:	05c12b83          	lw	s7,92(sp)
    1080:	06012c03          	lw	s8,96(sp)
    1084:	06412c83          	lw	s9,100(sp)
    1088:	06812d03          	lw	s10,104(sp)
    108c:	06c12d83          	lw	s11,108(sp)
    1090:	07012e03          	lw	t3,112(sp)
    1094:	07412e83          	lw	t4,116(sp)
    1098:	07812f03          	lw	t5,120(sp)
    109c:	07c12f83          	lw	t6,124(sp)
    10a0:	00812103          	lw	sp,8(sp)
    10a4:	30200073          	mret

000010a8 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    10a8:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10ac:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    10b0:	02112e23          	sw	ra,60(sp)
    10b4:	02812c23          	sw	s0,56(sp)
    10b8:	02912a23          	sw	s1,52(sp)
    10bc:	03212823          	sw	s2,48(sp)
    10c0:	03312623          	sw	s3,44(sp)
    10c4:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10c8:	7ec000ef          	jal	18b4 <neorv32_uart_available>
    10cc:	0c051463          	bnez	a0,1194 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    10d0:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    10d4:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10d8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    10dc:	08078e63          	beqz	a5,1178 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10e0:	7d4000ef          	jal	18b4 <neorv32_uart_available>
    10e4:	0c051263          	bnez	a0,11a8 <__neorv32_rte_panic+0x100>
    10e8:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    10ec:	00b7d713          	srli	a4,a5,0xb
    10f0:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10f4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    10f8:	04070263          	beqz	a4,113c <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10fc:	7b8000ef          	jal	18b4 <neorv32_uart_available>
    1100:	0a051e63          	bnez	a0,11bc <__neorv32_rte_panic+0x114>
    1104:	34202973          	csrr	s2,mcause
  switch (cause) {
    1108:	00b00793          	li	a5,11
    110c:	0527fa63          	bgeu	a5,s2,1160 <__neorv32_rte_panic+0xb8>
    1110:	800007b7          	lui	a5,0x80000
    1114:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    1118:	00f907b3          	add	a5,s2,a5
    111c:	01c00713          	li	a4,28
    1120:	0af76863          	bltu	a4,a5,11d0 <__neorv32_rte_panic+0x128>
    1124:	00002737          	lui	a4,0x2
    1128:	00279793          	slli	a5,a5,0x2
    112c:	51c70713          	addi	a4,a4,1308 # 251c <vww_filters+0xd8>
    1130:	00e787b3          	add	a5,a5,a4
    1134:	0007a783          	lw	a5,0(a5)
    1138:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    113c:	778000ef          	jal	18b4 <neorv32_uart_available>
    1140:	fc0502e3          	beqz	a0,1104 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1144:	000025b7          	lui	a1,0x2
    1148:	0fc58593          	addi	a1,a1,252 # 20fc <__neorv32_ram_size+0xfc>
    114c:	fff50537          	lui	a0,0xfff50
    1150:	041000ef          	jal	1990 <neorv32_uart_puts>
    1154:	34202973          	csrr	s2,mcause
  switch (cause) {
    1158:	00b00793          	li	a5,11
    115c:	fb27eae3          	bltu	a5,s2,1110 <__neorv32_rte_panic+0x68>
    1160:	00002737          	lui	a4,0x2
    1164:	59070713          	addi	a4,a4,1424 # 2590 <vww_filters+0x14c>
    1168:	00291793          	slli	a5,s2,0x2
    116c:	00e787b3          	add	a5,a5,a4
    1170:	0007a783          	lw	a5,0(a5)
    1174:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1178:	73c000ef          	jal	18b4 <neorv32_uart_available>
    117c:	f60506e3          	beqz	a0,10e8 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1180:	000025b7          	lui	a1,0x2
    1184:	0f058593          	addi	a1,a1,240 # 20f0 <__neorv32_ram_size+0xf0>
    1188:	fff50537          	lui	a0,0xfff50
    118c:	005000ef          	jal	1990 <neorv32_uart_puts>
    1190:	f59ff06f          	j	10e8 <__neorv32_rte_panic+0x40>
    1194:	000025b7          	lui	a1,0x2
    1198:	0cc58593          	addi	a1,a1,204 # 20cc <__neorv32_ram_size+0xcc>
    119c:	fff50537          	lui	a0,0xfff50
    11a0:	7f0000ef          	jal	1990 <neorv32_uart_puts>
    11a4:	f2dff06f          	j	10d0 <__neorv32_rte_panic+0x28>
    11a8:	000025b7          	lui	a1,0x2
    11ac:	0e858593          	addi	a1,a1,232 # 20e8 <__neorv32_ram_size+0xe8>
    11b0:	fff50537          	lui	a0,0xfff50
    11b4:	7dc000ef          	jal	1990 <neorv32_uart_puts>
    11b8:	f31ff06f          	j	10e8 <__neorv32_rte_panic+0x40>
    11bc:	000025b7          	lui	a1,0x2
    11c0:	0f858593          	addi	a1,a1,248 # 20f8 <__neorv32_ram_size+0xf8>
    11c4:	fff50537          	lui	a0,0xfff50
    11c8:	7c8000ef          	jal	1990 <neorv32_uart_puts>
    11cc:	f39ff06f          	j	1104 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11d0:	fff50537          	lui	a0,0xfff50
    11d4:	6e0000ef          	jal	18b4 <neorv32_uart_available>
    11d8:	62051a63          	bnez	a0,180c <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    11dc:	00002437          	lui	s0,0x2
    11e0:	3dc40413          	addi	s0,s0,988 # 23dc <__neorv32_ram_size+0x3dc>
    11e4:	00042583          	lw	a1,0(s0)
    11e8:	00442603          	lw	a2,4(s0)
    11ec:	00842683          	lw	a3,8(s0)
    11f0:	00c42703          	lw	a4,12(s0)
    11f4:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11f8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    11fc:	00b12623          	sw	a1,12(sp)
    1200:	00c12823          	sw	a2,16(sp)
    1204:	00d12a23          	sw	a3,20(sp)
    1208:	00e12c23          	sw	a4,24(sp)
    120c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1210:	6a4000ef          	jal	18b4 <neorv32_uart_available>
    1214:	50051a63          	bnez	a0,1728 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1218:	00100993          	li	s3,1
    121c:	0480006f          	j	1264 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1220:	fff50537          	lui	a0,0xfff50
    1224:	00002437          	lui	s0,0x2
    1228:	68c000ef          	jal	18b4 <neorv32_uart_available>
    122c:	3dc40413          	addi	s0,s0,988 # 23dc <__neorv32_ram_size+0x3dc>
    1230:	fe0504e3          	beqz	a0,1218 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1234:	000025b7          	lui	a1,0x2
    1238:	13058593          	addi	a1,a1,304 # 2130 <__neorv32_ram_size+0x130>
    123c:	fff50537          	lui	a0,0xfff50
    1240:	750000ef          	jal	1990 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1244:	00100993          	li	s3,1
    1248:	01c0006f          	j	1264 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    124c:	fff50537          	lui	a0,0xfff50
    1250:	664000ef          	jal	18b4 <neorv32_uart_available>
    1254:	5e051063          	bnez	a0,1834 <__neorv32_rte_panic_halt+0x4a8>
    1258:	00002437          	lui	s0,0x2
    125c:	3dc40413          	addi	s0,s0,988 # 23dc <__neorv32_ram_size+0x3dc>
  uint32_t fatal = 0;
    1260:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1264:	fff50537          	lui	a0,0xfff50
    1268:	64c000ef          	jal	18b4 <neorv32_uart_available>
    126c:	56051263          	bnez	a0,17d0 <__neorv32_rte_panic_halt+0x444>
    1270:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1274:	00042583          	lw	a1,0(s0)
    1278:	00442603          	lw	a2,4(s0)
    127c:	00842683          	lw	a3,8(s0)
    1280:	00c42703          	lw	a4,12(s0)
    1284:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1288:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    128c:	00b12623          	sw	a1,12(sp)
    1290:	00c12823          	sw	a2,16(sp)
    1294:	00d12a23          	sw	a3,20(sp)
    1298:	00e12c23          	sw	a4,24(sp)
    129c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12a0:	614000ef          	jal	18b4 <neorv32_uart_available>
    12a4:	4e051063          	bnez	a0,1784 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12a8:	fff50537          	lui	a0,0xfff50
    12ac:	608000ef          	jal	18b4 <neorv32_uart_available>
    12b0:	4c051063          	bnez	a0,1770 <__neorv32_rte_panic_halt+0x3e4>
    12b4:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    12b8:	00042583          	lw	a1,0(s0)
    12bc:	00442603          	lw	a2,4(s0)
    12c0:	00842683          	lw	a3,8(s0)
    12c4:	00c42703          	lw	a4,12(s0)
    12c8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12cc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    12d0:	00b12623          	sw	a1,12(sp)
    12d4:	00c12823          	sw	a2,16(sp)
    12d8:	00d12a23          	sw	a3,20(sp)
    12dc:	00e12c23          	sw	a4,24(sp)
    12e0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e4:	5d0000ef          	jal	18b4 <neorv32_uart_available>
    12e8:	02051c63          	bnez	a0,1320 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    12ec:	06094c63          	bltz	s2,1364 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    12f0:	08099863          	bnez	s3,1380 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12f4:	fff50537          	lui	a0,0xfff50
    12f8:	5bc000ef          	jal	18b4 <neorv32_uart_available>
    12fc:	0a051263          	bnez	a0,13a0 <__neorv32_rte_panic_halt+0x14>
}
    1300:	03c12083          	lw	ra,60(sp)
    1304:	03812403          	lw	s0,56(sp)
    1308:	03412483          	lw	s1,52(sp)
    130c:	03012903          	lw	s2,48(sp)
    1310:	02c12983          	lw	s3,44(sp)
    1314:	02812a03          	lw	s4,40(sp)
    1318:	04010113          	addi	sp,sp,64
    131c:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1320:	03000593          	li	a1,48
    1324:	fff50537          	lui	a0,0xfff50
    1328:	654000ef          	jal	197c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    132c:	07800593          	li	a1,120
    1330:	fff50537          	lui	a0,0xfff50
    1334:	648000ef          	jal	197c <neorv32_uart_putc>
    1338:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    133c:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1340:	0084d7b3          	srl	a5,s1,s0
    1344:	00f7f793          	andi	a5,a5,15
    1348:	00f107b3          	add	a5,sp,a5
    134c:	00c7c583          	lbu	a1,12(a5)
    1350:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1354:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1358:	624000ef          	jal	197c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    135c:	ff4412e3          	bne	s0,s4,1340 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1360:	f80958e3          	bgez	s2,12f0 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1364:	fff50537          	lui	a0,0xfff50
    1368:	54c000ef          	jal	18b4 <neorv32_uart_available>
    136c:	48051663          	bnez	a0,17f8 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1370:	00100793          	li	a5,1
    1374:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1378:	3047b073          	csrc	mie,a5
  if (fatal) {
    137c:	f6098ce3          	beqz	s3,12f4 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1380:	fff50537          	lui	a0,0xfff50
    1384:	530000ef          	jal	18b4 <neorv32_uart_available>
    1388:	44051e63          	bnez	a0,17e4 <__neorv32_rte_panic_halt+0x458>

0000138c <__neorv32_rte_panic_halt>:
    asm volatile (
    138c:	10500073          	wfi
    1390:	ffdff06f          	j	138c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1394:	fff50537          	lui	a0,0xfff50
    1398:	51c000ef          	jal	18b4 <neorv32_uart_available>
    139c:	f60502e3          	beqz	a0,1300 <__neorv32_rte_panic+0x258>
}
    13a0:	03812403          	lw	s0,56(sp)
    13a4:	03c12083          	lw	ra,60(sp)
    13a8:	03412483          	lw	s1,52(sp)
    13ac:	03012903          	lw	s2,48(sp)
    13b0:	02c12983          	lw	s3,44(sp)
    13b4:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    13b8:	000025b7          	lui	a1,0x2
    13bc:	3c058593          	addi	a1,a1,960 # 23c0 <__neorv32_ram_size+0x3c0>
    13c0:	fff50537          	lui	a0,0xfff50
}
    13c4:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    13c8:	5c80006f          	j	1990 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13cc:	fff50537          	lui	a0,0xfff50
    13d0:	4e4000ef          	jal	18b4 <neorv32_uart_available>
    13d4:	44051663          	bnez	a0,1820 <__neorv32_rte_panic_halt+0x494>
    13d8:	00002437          	lui	s0,0x2
    13dc:	3dc40413          	addi	s0,s0,988 # 23dc <__neorv32_ram_size+0x3dc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    13e0:	00090993          	mv	s3,s2
    13e4:	e81ff06f          	j	1264 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13e8:	fff50537          	lui	a0,0xfff50
    13ec:	4c8000ef          	jal	18b4 <neorv32_uart_available>
    13f0:	e60504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13f4:	000025b7          	lui	a1,0x2
    13f8:	19458593          	addi	a1,a1,404 # 2194 <__neorv32_ram_size+0x194>
    13fc:	fff50537          	lui	a0,0xfff50
    1400:	590000ef          	jal	1990 <neorv32_uart_puts>
    1404:	e55ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1408:	fff50537          	lui	a0,0xfff50
    140c:	4a8000ef          	jal	18b4 <neorv32_uart_available>
    1410:	e40504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1414:	000025b7          	lui	a1,0x2
    1418:	16858593          	addi	a1,a1,360 # 2168 <__neorv32_ram_size+0x168>
    141c:	fff50537          	lui	a0,0xfff50
    1420:	570000ef          	jal	1990 <neorv32_uart_puts>
    1424:	e35ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1428:	fff50537          	lui	a0,0xfff50
    142c:	488000ef          	jal	18b4 <neorv32_uart_available>
    1430:	e20504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1434:	000025b7          	lui	a1,0x2
    1438:	18058593          	addi	a1,a1,384 # 2180 <__neorv32_ram_size+0x180>
    143c:	fff50537          	lui	a0,0xfff50
    1440:	550000ef          	jal	1990 <neorv32_uart_puts>
    1444:	e15ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1448:	fff50537          	lui	a0,0xfff50
    144c:	468000ef          	jal	18b4 <neorv32_uart_available>
    1450:	e00504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1454:	000025b7          	lui	a1,0x2
    1458:	15058593          	addi	a1,a1,336 # 2150 <__neorv32_ram_size+0x150>
    145c:	fff50537          	lui	a0,0xfff50
    1460:	530000ef          	jal	1990 <neorv32_uart_puts>
    1464:	df5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1468:	fff50537          	lui	a0,0xfff50
    146c:	448000ef          	jal	18b4 <neorv32_uart_available>
    1470:	de0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1474:	000025b7          	lui	a1,0x2
    1478:	1c458593          	addi	a1,a1,452 # 21c4 <__neorv32_ram_size+0x1c4>
    147c:	fff50537          	lui	a0,0xfff50
    1480:	510000ef          	jal	1990 <neorv32_uart_puts>
    1484:	dd5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1488:	fff50537          	lui	a0,0xfff50
    148c:	428000ef          	jal	18b4 <neorv32_uart_available>
    1490:	dc0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1494:	000025b7          	lui	a1,0x2
    1498:	1e458593          	addi	a1,a1,484 # 21e4 <__neorv32_ram_size+0x1e4>
    149c:	fff50537          	lui	a0,0xfff50
    14a0:	4f0000ef          	jal	1990 <neorv32_uart_puts>
    14a4:	db5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a8:	fff50537          	lui	a0,0xfff50
    14ac:	408000ef          	jal	18b4 <neorv32_uart_available>
    14b0:	da0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14b4:	000025b7          	lui	a1,0x2
    14b8:	1b058593          	addi	a1,a1,432 # 21b0 <__neorv32_ram_size+0x1b0>
    14bc:	fff50537          	lui	a0,0xfff50
    14c0:	4d0000ef          	jal	1990 <neorv32_uart_puts>
    14c4:	d95ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14c8:	fff50537          	lui	a0,0xfff50
    14cc:	3e8000ef          	jal	18b4 <neorv32_uart_available>
    14d0:	d80504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14d4:	000025b7          	lui	a1,0x2
    14d8:	23058593          	addi	a1,a1,560 # 2230 <__neorv32_ram_size+0x230>
    14dc:	fff50537          	lui	a0,0xfff50
    14e0:	4b0000ef          	jal	1990 <neorv32_uart_puts>
    14e4:	d75ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14e8:	fff50537          	lui	a0,0xfff50
    14ec:	3c8000ef          	jal	18b4 <neorv32_uart_available>
    14f0:	d60504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14f4:	000025b7          	lui	a1,0x2
    14f8:	21c58593          	addi	a1,a1,540 # 221c <__neorv32_ram_size+0x21c>
    14fc:	fff50537          	lui	a0,0xfff50
    1500:	490000ef          	jal	1990 <neorv32_uart_puts>
    1504:	d55ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1508:	fff50537          	lui	a0,0xfff50
    150c:	3a8000ef          	jal	18b4 <neorv32_uart_available>
    1510:	d40504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1514:	000025b7          	lui	a1,0x2
    1518:	34458593          	addi	a1,a1,836 # 2344 <__neorv32_ram_size+0x344>
    151c:	fff50537          	lui	a0,0xfff50
    1520:	470000ef          	jal	1990 <neorv32_uart_puts>
    1524:	d35ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1528:	fff50537          	lui	a0,0xfff50
    152c:	388000ef          	jal	18b4 <neorv32_uart_available>
    1530:	d20504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1534:	000025b7          	lui	a1,0x2
    1538:	26c58593          	addi	a1,a1,620 # 226c <__neorv32_ram_size+0x26c>
    153c:	fff50537          	lui	a0,0xfff50
    1540:	450000ef          	jal	1990 <neorv32_uart_puts>
    1544:	d15ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1548:	fff50537          	lui	a0,0xfff50
    154c:	368000ef          	jal	18b4 <neorv32_uart_available>
    1550:	d00504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1554:	000025b7          	lui	a1,0x2
    1558:	33458593          	addi	a1,a1,820 # 2334 <__neorv32_ram_size+0x334>
    155c:	fff50537          	lui	a0,0xfff50
    1560:	430000ef          	jal	1990 <neorv32_uart_puts>
    1564:	cf5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1568:	fff50537          	lui	a0,0xfff50
    156c:	348000ef          	jal	18b4 <neorv32_uart_available>
    1570:	ce0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1574:	000025b7          	lui	a1,0x2
    1578:	25c58593          	addi	a1,a1,604 # 225c <__neorv32_ram_size+0x25c>
    157c:	fff50537          	lui	a0,0xfff50
    1580:	410000ef          	jal	1990 <neorv32_uart_puts>
    1584:	cd5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1588:	fff50537          	lui	a0,0xfff50
    158c:	328000ef          	jal	18b4 <neorv32_uart_available>
    1590:	cc0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1594:	000025b7          	lui	a1,0x2
    1598:	24858593          	addi	a1,a1,584 # 2248 <__neorv32_ram_size+0x248>
    159c:	fff50537          	lui	a0,0xfff50
    15a0:	3f0000ef          	jal	1990 <neorv32_uart_puts>
    15a4:	cb5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a8:	fff50537          	lui	a0,0xfff50
    15ac:	308000ef          	jal	18b4 <neorv32_uart_available>
    15b0:	ca0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15b4:	000025b7          	lui	a1,0x2
    15b8:	32058593          	addi	a1,a1,800 # 2320 <__neorv32_ram_size+0x320>
    15bc:	fff50537          	lui	a0,0xfff50
    15c0:	3d0000ef          	jal	1990 <neorv32_uart_puts>
    15c4:	c95ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c8:	fff50537          	lui	a0,0xfff50
    15cc:	2e8000ef          	jal	18b4 <neorv32_uart_available>
    15d0:	c80504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15d4:	000025b7          	lui	a1,0x2
    15d8:	31058593          	addi	a1,a1,784 # 2310 <__neorv32_ram_size+0x310>
    15dc:	fff50537          	lui	a0,0xfff50
    15e0:	3b0000ef          	jal	1990 <neorv32_uart_puts>
    15e4:	c75ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e8:	fff50537          	lui	a0,0xfff50
    15ec:	2c8000ef          	jal	18b4 <neorv32_uart_available>
    15f0:	c60504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15f4:	000025b7          	lui	a1,0x2
    15f8:	30058593          	addi	a1,a1,768 # 2300 <__neorv32_ram_size+0x300>
    15fc:	fff50537          	lui	a0,0xfff50
    1600:	390000ef          	jal	1990 <neorv32_uart_puts>
    1604:	c55ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1608:	fff50537          	lui	a0,0xfff50
    160c:	2a8000ef          	jal	18b4 <neorv32_uart_available>
    1610:	c40504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1614:	000025b7          	lui	a1,0x2
    1618:	2f058593          	addi	a1,a1,752 # 22f0 <__neorv32_ram_size+0x2f0>
    161c:	fff50537          	lui	a0,0xfff50
    1620:	370000ef          	jal	1990 <neorv32_uart_puts>
    1624:	c35ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1628:	fff50537          	lui	a0,0xfff50
    162c:	288000ef          	jal	18b4 <neorv32_uart_available>
    1630:	c20504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1634:	000025b7          	lui	a1,0x2
    1638:	2e058593          	addi	a1,a1,736 # 22e0 <__neorv32_ram_size+0x2e0>
    163c:	fff50537          	lui	a0,0xfff50
    1640:	350000ef          	jal	1990 <neorv32_uart_puts>
    1644:	c15ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1648:	fff50537          	lui	a0,0xfff50
    164c:	268000ef          	jal	18b4 <neorv32_uart_available>
    1650:	c00504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1654:	000025b7          	lui	a1,0x2
    1658:	2d058593          	addi	a1,a1,720 # 22d0 <__neorv32_ram_size+0x2d0>
    165c:	fff50537          	lui	a0,0xfff50
    1660:	330000ef          	jal	1990 <neorv32_uart_puts>
    1664:	bf5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1668:	fff50537          	lui	a0,0xfff50
    166c:	248000ef          	jal	18b4 <neorv32_uart_available>
    1670:	be0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1674:	000025b7          	lui	a1,0x2
    1678:	2c058593          	addi	a1,a1,704 # 22c0 <__neorv32_ram_size+0x2c0>
    167c:	fff50537          	lui	a0,0xfff50
    1680:	310000ef          	jal	1990 <neorv32_uart_puts>
    1684:	bd5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1688:	fff50537          	lui	a0,0xfff50
    168c:	228000ef          	jal	18b4 <neorv32_uart_available>
    1690:	bc0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1694:	000025b7          	lui	a1,0x2
    1698:	2b058593          	addi	a1,a1,688 # 22b0 <__neorv32_ram_size+0x2b0>
    169c:	fff50537          	lui	a0,0xfff50
    16a0:	2f0000ef          	jal	1990 <neorv32_uart_puts>
    16a4:	bb5ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a8:	fff50537          	lui	a0,0xfff50
    16ac:	208000ef          	jal	18b4 <neorv32_uart_available>
    16b0:	ba0504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16b4:	000025b7          	lui	a1,0x2
    16b8:	29c58593          	addi	a1,a1,668 # 229c <__neorv32_ram_size+0x29c>
    16bc:	fff50537          	lui	a0,0xfff50
    16c0:	2d0000ef          	jal	1990 <neorv32_uart_puts>
    16c4:	b95ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16c8:	fff50537          	lui	a0,0xfff50
    16cc:	1e8000ef          	jal	18b4 <neorv32_uart_available>
    16d0:	b80504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16d4:	000025b7          	lui	a1,0x2
    16d8:	28c58593          	addi	a1,a1,652 # 228c <__neorv32_ram_size+0x28c>
    16dc:	fff50537          	lui	a0,0xfff50
    16e0:	2b0000ef          	jal	1990 <neorv32_uart_puts>
    16e4:	b75ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16e8:	fff50537          	lui	a0,0xfff50
    16ec:	1c8000ef          	jal	18b4 <neorv32_uart_available>
    16f0:	b60504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16f4:	000025b7          	lui	a1,0x2
    16f8:	27c58593          	addi	a1,a1,636 # 227c <__neorv32_ram_size+0x27c>
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	290000ef          	jal	1990 <neorv32_uart_puts>
    1704:	b55ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1708:	fff50537          	lui	a0,0xfff50
    170c:	1a8000ef          	jal	18b4 <neorv32_uart_available>
    1710:	b40504e3          	beqz	a0,1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1714:	000025b7          	lui	a1,0x2
    1718:	20458593          	addi	a1,a1,516 # 2204 <__neorv32_ram_size+0x204>
    171c:	fff50537          	lui	a0,0xfff50
    1720:	270000ef          	jal	1990 <neorv32_uart_puts>
    1724:	b35ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1728:	03000593          	li	a1,48
    172c:	fff50537          	lui	a0,0xfff50
    1730:	24c000ef          	jal	197c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1734:	07800593          	li	a1,120
    1738:	fff50537          	lui	a0,0xfff50
    173c:	240000ef          	jal	197c <neorv32_uart_putc>
    1740:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1744:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1748:	009957b3          	srl	a5,s2,s1
    174c:	00f7f793          	andi	a5,a5,15
    1750:	00f107b3          	add	a5,sp,a5
    1754:	00c7c583          	lbu	a1,12(a5)
    1758:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    175c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1760:	21c000ef          	jal	197c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1764:	ff3492e3          	bne	s1,s3,1748 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1768:	00100993          	li	s3,1
    176c:	af9ff06f          	j	1264 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1770:	000025b7          	lui	a1,0x2
    1774:	37058593          	addi	a1,a1,880 # 2370 <__neorv32_ram_size+0x370>
    1778:	fff50537          	lui	a0,0xfff50
    177c:	214000ef          	jal	1990 <neorv32_uart_puts>
    1780:	b35ff06f          	j	12b4 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1784:	03000593          	li	a1,48
    1788:	fff50537          	lui	a0,0xfff50
    178c:	03512223          	sw	s5,36(sp)
    1790:	1ec000ef          	jal	197c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1794:	07800593          	li	a1,120
    1798:	fff50537          	lui	a0,0xfff50
    179c:	1e0000ef          	jal	197c <neorv32_uart_putc>
    17a0:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    17a4:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17a8:	009a57b3          	srl	a5,s4,s1
    17ac:	00f7f793          	andi	a5,a5,15
    17b0:	00f107b3          	add	a5,sp,a5
    17b4:	00c7c583          	lbu	a1,12(a5)
    17b8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    17bc:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17c0:	1bc000ef          	jal	197c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    17c4:	ff5492e3          	bne	s1,s5,17a8 <__neorv32_rte_panic_halt+0x41c>
    17c8:	02412a83          	lw	s5,36(sp)
    17cc:	addff06f          	j	12a8 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d0:	000025b7          	lui	a1,0x2
    17d4:	36858593          	addi	a1,a1,872 # 2368 <__neorv32_ram_size+0x368>
    17d8:	fff50537          	lui	a0,0xfff50
    17dc:	1b4000ef          	jal	1990 <neorv32_uart_puts>
    17e0:	a91ff06f          	j	1270 <__neorv32_rte_panic+0x1c8>
    17e4:	000025b7          	lui	a1,0x2
    17e8:	39058593          	addi	a1,a1,912 # 2390 <__neorv32_ram_size+0x390>
    17ec:	fff50537          	lui	a0,0xfff50
    17f0:	1a0000ef          	jal	1990 <neorv32_uart_puts>
    17f4:	b99ff06f          	j	138c <__neorv32_rte_panic_halt>
    17f8:	000025b7          	lui	a1,0x2
    17fc:	37858593          	addi	a1,a1,888 # 2378 <__neorv32_ram_size+0x378>
    1800:	fff50537          	lui	a0,0xfff50
    1804:	18c000ef          	jal	1990 <neorv32_uart_puts>
    1808:	b69ff06f          	j	1370 <__neorv32_rte_panic+0x2c8>
    180c:	000025b7          	lui	a1,0x2
    1810:	35458593          	addi	a1,a1,852 # 2354 <__neorv32_ram_size+0x354>
    1814:	fff50537          	lui	a0,0xfff50
    1818:	178000ef          	jal	1990 <neorv32_uart_puts>
    181c:	9c1ff06f          	j	11dc <__neorv32_rte_panic+0x134>
    1820:	000025b7          	lui	a1,0x2
    1824:	10058593          	addi	a1,a1,256 # 2100 <__neorv32_ram_size+0x100>
    1828:	fff50537          	lui	a0,0xfff50
    182c:	164000ef          	jal	1990 <neorv32_uart_puts>
    1830:	ba9ff06f          	j	13d8 <__neorv32_rte_panic_halt+0x4c>
    1834:	000025b7          	lui	a1,0x2
    1838:	11c58593          	addi	a1,a1,284 # 211c <__neorv32_ram_size+0x11c>
    183c:	fff50537          	lui	a0,0xfff50
    1840:	150000ef          	jal	1990 <neorv32_uart_puts>
    1844:	a15ff06f          	j	1258 <__neorv32_rte_panic+0x1b0>

00001848 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1848:	000027b7          	lui	a5,0x2
    184c:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x474>
    1850:	30079073          	csrw	mstatus,a5
    1854:	00000793          	li	a5,0
    1858:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    185c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1860:	02079e63          	bnez	a5,189c <neorv32_rte_setup+0x54>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1864:	000015b7          	lui	a1,0x1
    1868:	0a858593          	addi	a1,a1,168 # 10a8 <__neorv32_rte_panic>
    186c:	be418613          	addi	a2,gp,-1052 # 800003e4 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1870:	00000713          	li	a4,0
    1874:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1878:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    187c:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1880:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1884:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1888:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    188c:	00f607b3          	add	a5,a2,a5
    1890:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1894:	00170713          	addi	a4,a4,1
    1898:	fea710e3          	bne	a4,a0,1878 <neorv32_rte_setup+0x30>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    189c:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    18a0:	000017b7          	lui	a5,0x1
    18a4:	f6078793          	addi	a5,a5,-160 # f60 <__neorv32_rte_core>
    18a8:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    18ac:	30579073          	csrw	mtvec,a5
}
    18b0:	00008067          	ret

000018b4 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    18b4:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    18b8:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    18bc:	02e50463          	beq	a0,a4,18e4 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    18c0:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    18c4:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    18c8:	00e78463          	beq	a5,a4,18d0 <neorv32_uart_available+0x1c>
  }
}
    18cc:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    18d0:	fffe07b7          	lui	a5,0xfffe0
    18d4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    18d8:	020007b7          	lui	a5,0x2000
    18dc:	00f57533          	and	a0,a0,a5
}
    18e0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    18e4:	fffe07b7          	lui	a5,0xfffe0
    18e8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    18ec:	000207b7          	lui	a5,0x20
    18f0:	00f57533          	and	a0,a0,a5
    18f4:	00008067          	ret

000018f8 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    18f8:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    18fc:	fffe07b7          	lui	a5,0xfffe0
    1900:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1904:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1908:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    190c:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1910:	3ff00593          	li	a1,1023
    1914:	00f5ea63          	bltu	a1,a5,1928 <neorv32_uart_setup+0x30>
    1918:	0300006f          	j	1948 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    191c:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1920:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1924:	00f5fe63          	bgeu	a1,a5,1940 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1928:	ffe68713          	addi	a4,a3,-2
    192c:	ffd77713          	andi	a4,a4,-3
    1930:	fe0706e3          	beqz	a4,191c <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1934:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1938:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    193c:	fef5e6e3          	bltu	a1,a5,1928 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1940:	00369693          	slli	a3,a3,0x3
    1944:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1948:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    194c:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1950:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1954:	3ff7f793          	andi	a5,a5,1023
    1958:	00d66633          	or	a2,a2,a3
    195c:	00679793          	slli	a5,a5,0x6
    1960:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1964:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1968:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    196c:	00d50463          	beq	a0,a3,1974 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1970:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1974:	00e52023          	sw	a4,0(a0)
}
    1978:	00008067          	ret

0000197c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    197c:	00052783          	lw	a5,0(a0)
    1980:	00c79713          	slli	a4,a5,0xc
    1984:	fe075ce3          	bgez	a4,197c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1988:	00b52223          	sw	a1,4(a0)
}
    198c:	00008067          	ret

00001990 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1990:	0005c683          	lbu	a3,0(a1)
    1994:	02068863          	beqz	a3,19c4 <neorv32_uart_puts+0x34>
    1998:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    199c:	00d00813          	li	a6,13
    if (c == '\n') {
    19a0:	00a00593          	li	a1,10
    19a4:	02b68263          	beq	a3,a1,19c8 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    19a8:	00052783          	lw	a5,0(a0)
    19ac:	00c79713          	slli	a4,a5,0xc
    19b0:	fe075ce3          	bgez	a4,19a8 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    19b4:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    19b8:	00064683          	lbu	a3,0(a2)
    19bc:	00160613          	addi	a2,a2,1
    19c0:	fe0692e3          	bnez	a3,19a4 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    19c4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    19c8:	00052783          	lw	a5,0(a0)
    19cc:	00c79713          	slli	a4,a5,0xc
    19d0:	fe075ce3          	bgez	a4,19c8 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    19d4:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    19d8:	fd1ff06f          	j	19a8 <neorv32_uart_puts+0x18>

000019dc <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    19dc:	fa010113          	addi	sp,sp,-96
    19e0:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    19e4:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    19e8:	00012e23          	sw	zero,28(sp)
    19ec:	02012023          	sw	zero,32(sp)
    19f0:	02012223          	sw	zero,36(sp)
    19f4:	02012423          	sw	zero,40(sp)
    19f8:	02012623          	sw	zero,44(sp)
    19fc:	02012823          	sw	zero,48(sp)
    1a00:	02012a23          	sw	zero,52(sp)
    1a04:	02012c23          	sw	zero,56(sp)
    1a08:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1a0c:	0a070e63          	beqz	a4,1ac8 <neorv32_uart_vprintf+0xec>
    1a10:	05212823          	sw	s2,80(sp)
    1a14:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1a18:	00002937          	lui	s2,0x2
      switch (c) {
    1a1c:	000029b7          	lui	s3,0x2
    1a20:	04812c23          	sw	s0,88(sp)
    1a24:	04912a23          	sw	s1,84(sp)
    1a28:	05412423          	sw	s4,72(sp)
    1a2c:	00060813          	mv	a6,a2
    1a30:	05512223          	sw	s5,68(sp)
    1a34:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1a38:	61990913          	addi	s2,s2,1561 # 2619 <_ctype_+0x1>
      switch (c) {
    1a3c:	5c098993          	addi	s3,s3,1472 # 25c0 <vww_filters+0x17c>
  while ((c = *format++)) {
    1a40:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1a44:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1a48:	00a00a13          	li	s4,10
    if (c == '%') {
    1a4c:	0c971063          	bne	a4,s1,1b0c <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1a50:	0015c783          	lbu	a5,1(a1)
    1a54:	00100693          	li	a3,1
    1a58:	00258a93          	addi	s5,a1,2
    1a5c:	01278733          	add	a4,a5,s2
    1a60:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1a64:	00377713          	andi	a4,a4,3
    1a68:	0cd70063          	beq	a4,a3,1b28 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1a6c:	02978063          	beq	a5,s1,1a8c <neorv32_uart_vprintf+0xb0>
    1a70:	f9d78713          	addi	a4,a5,-99
    1a74:	01500693          	li	a3,21
    1a78:	04e6ee63          	bltu	a3,a4,1ad4 <neorv32_uart_vprintf+0xf8>
    1a7c:	00271713          	slli	a4,a4,0x2
    1a80:	01370733          	add	a4,a4,s3
    1a84:	00072703          	lw	a4,0(a4)
    1a88:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a8c:	00042783          	lw	a5,0(s0)
    1a90:	00c79713          	slli	a4,a5,0xc
    1a94:	fe075ce3          	bgez	a4,1a8c <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a98:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1a9c:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1aa0:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1aa4:	0005c703          	lbu	a4,0(a1)
    1aa8:	00158613          	addi	a2,a1,1
    1aac:	fa0710e3          	bnez	a4,1a4c <neorv32_uart_vprintf+0x70>
    1ab0:	05812403          	lw	s0,88(sp)
    1ab4:	05412483          	lw	s1,84(sp)
    1ab8:	05012903          	lw	s2,80(sp)
    1abc:	04c12983          	lw	s3,76(sp)
    1ac0:	04812a03          	lw	s4,72(sp)
    1ac4:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1ac8:	05c12083          	lw	ra,92(sp)
    1acc:	06010113          	addi	sp,sp,96
    1ad0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ad4:	00042703          	lw	a4,0(s0)
    1ad8:	00c71693          	slli	a3,a4,0xc
    1adc:	fe06dce3          	bgez	a3,1ad4 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ae0:	02500713          	li	a4,37
    1ae4:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ae8:	00042703          	lw	a4,0(s0)
    1aec:	00c71693          	slli	a3,a4,0xc
    1af0:	fe06dce3          	bgez	a3,1ae8 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1af4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1af8:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1afc:	0005c703          	lbu	a4,0(a1)
    1b00:	00158613          	addi	a2,a1,1
    1b04:	fa0706e3          	beqz	a4,1ab0 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1b08:	f49704e3          	beq	a4,s1,1a50 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1b0c:	25470263          	beq	a4,s4,1d50 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b10:	00042783          	lw	a5,0(s0)
    1b14:	00c79693          	slli	a3,a5,0xc
    1b18:	fe06dce3          	bgez	a3,1b10 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b1c:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1b20:	00060593          	mv	a1,a2
    1b24:	fd9ff06f          	j	1afc <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1b28:	02078793          	addi	a5,a5,32
      switch (c) {
    1b2c:	0ff7f793          	zext.b	a5,a5
    1b30:	f3dff06f          	j	1a6c <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b34:	00082583          	lw	a1,0(a6)
    1b38:	00480893          	addi	a7,a6,4
    1b3c:	01000613          	li	a2,16
    1b40:	01c10513          	addi	a0,sp,28
    1b44:	01112623          	sw	a7,12(sp)
    1b48:	b60ff0ef          	jal	ea8 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1b4c:	01c10513          	addi	a0,sp,28
    1b50:	414000ef          	jal	1f64 <strlen>
          while (i--) { // add leading zeros
    1b54:	00800793          	li	a5,8
    1b58:	00c12883          	lw	a7,12(sp)
    1b5c:	02f50663          	beq	a0,a5,1b88 <neorv32_uart_vprintf+0x1ac>
    1b60:	00700693          	li	a3,7
    1b64:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b68:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1b6c:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b70:	00042783          	lw	a5,0(s0)
    1b74:	00c79713          	slli	a4,a5,0xc
    1b78:	fe075ce3          	bgez	a4,1b70 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b7c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1b80:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1b84:	fec696e3          	bne	a3,a2,1b70 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1b88:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b8c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1b90:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1b94:	f60684e3          	beqz	a3,1afc <neorv32_uart_vprintf+0x120>
    1b98:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1b9c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ba0:	00d00513          	li	a0,13
    if (c == '\n') {
    1ba4:	02b68663          	beq	a3,a1,1bd0 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ba8:	00042783          	lw	a5,0(s0)
    1bac:	00c79713          	slli	a4,a5,0xc
    1bb0:	fe075ce3          	bgez	a4,1ba8 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1bb4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bb8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1bbc:	fff64683          	lbu	a3,-1(a2)
    1bc0:	fe0692e3          	bnez	a3,1ba4 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1bc4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1bc8:	000a8593          	mv	a1,s5
    1bcc:	f31ff06f          	j	1afc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bd0:	00042783          	lw	a5,0(s0)
    1bd4:	00c79713          	slli	a4,a5,0xc
    1bd8:	fe075ce3          	bgez	a4,1bd0 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bdc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1be0:	fc9ff06f          	j	1ba8 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1be4:	00082583          	lw	a1,0(a6)
    1be8:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1bec:	1605ce63          	bltz	a1,1d68 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1bf0:	00a00613          	li	a2,10
    1bf4:	01c10513          	addi	a0,sp,28
    1bf8:	01112623          	sw	a7,12(sp)
    1bfc:	aacff0ef          	jal	ea8 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1c00:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1c04:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1c08:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1c0c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c10:	ee0686e3          	beqz	a3,1afc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1c14:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1c18:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c1c:	00d00513          	li	a0,13
    if (c == '\n') {
    1c20:	02b68263          	beq	a3,a1,1c44 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c24:	00042783          	lw	a5,0(s0)
    1c28:	00c79713          	slli	a4,a5,0xc
    1c2c:	fe075ce3          	bgez	a4,1c24 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1c30:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c34:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c38:	fff64683          	lbu	a3,-1(a2)
    1c3c:	f80684e3          	beqz	a3,1bc4 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1c40:	feb692e3          	bne	a3,a1,1c24 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c44:	00042783          	lw	a5,0(s0)
    1c48:	00c79713          	slli	a4,a5,0xc
    1c4c:	fe075ce3          	bgez	a4,1c44 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c50:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c54:	fd1ff06f          	j	1c24 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1c58:	00082683          	lw	a3,0(a6)
    1c5c:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c60:	00042783          	lw	a5,0(s0)
    1c64:	00c79713          	slli	a4,a5,0xc
    1c68:	fe075ce3          	bgez	a4,1c60 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c6c:	0ff6f793          	zext.b	a5,a3
    1c70:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1c74:	000a8593          	mv	a1,s5
          break;
    1c78:	e85ff06f          	j	1afc <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1c7c:	00082583          	lw	a1,0(a6)
    1c80:	00480893          	addi	a7,a6,4
    1c84:	00a00613          	li	a2,10
    1c88:	01c10513          	addi	a0,sp,28
    1c8c:	01112623          	sw	a7,12(sp)
    1c90:	a18ff0ef          	jal	ea8 <neorv32_aux_itoa>
    1c94:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1c98:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1c9c:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1ca0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1ca4:	e4068ce3          	beqz	a3,1afc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1ca8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1cac:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cb0:	00d00513          	li	a0,13
    if (c == '\n') {
    1cb4:	02b68263          	beq	a3,a1,1cd8 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cb8:	00042783          	lw	a5,0(s0)
    1cbc:	00c79713          	slli	a4,a5,0xc
    1cc0:	fe075ce3          	bgez	a4,1cb8 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1cc4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cc8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ccc:	fff64683          	lbu	a3,-1(a2)
    1cd0:	ee068ae3          	beqz	a3,1bc4 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1cd4:	feb692e3          	bne	a3,a1,1cb8 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd8:	00042783          	lw	a5,0(s0)
    1cdc:	00c79713          	slli	a4,a5,0xc
    1ce0:	fe075ce3          	bgez	a4,1cd8 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ce4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ce8:	fd1ff06f          	j	1cb8 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1cec:	00082783          	lw	a5,0(a6)
    1cf0:	00480513          	addi	a0,a6,4
    1cf4:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1cf8:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1cfc:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1d00:	de068ee3          	beqz	a3,1afc <neorv32_uart_vprintf+0x120>
    1d04:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1d08:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d0c:	00d00813          	li	a6,13
    if (c == '\n') {
    1d10:	02b68663          	beq	a3,a1,1d3c <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d14:	00042783          	lw	a5,0(s0)
    1d18:	00c79713          	slli	a4,a5,0xc
    1d1c:	fe075ce3          	bgez	a4,1d14 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d20:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1d24:	00064683          	lbu	a3,0(a2)
    1d28:	00160613          	addi	a2,a2,1
    1d2c:	fe0692e3          	bnez	a3,1d10 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1d30:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1d34:	000a8593          	mv	a1,s5
    1d38:	dc5ff06f          	j	1afc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d3c:	00042783          	lw	a5,0(s0)
    1d40:	00c79713          	slli	a4,a5,0xc
    1d44:	fe075ce3          	bgez	a4,1d3c <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d48:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d4c:	fc9ff06f          	j	1d14 <neorv32_uart_vprintf+0x338>
    1d50:	00042783          	lw	a5,0(s0)
    1d54:	00c79693          	slli	a3,a5,0xc
    1d58:	fe06dce3          	bgez	a3,1d50 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d5c:	00d00793          	li	a5,13
    1d60:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d64:	dadff06f          	j	1b10 <neorv32_uart_vprintf+0x134>
            n = -n;
    1d68:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d6c:	00042783          	lw	a5,0(s0)
    1d70:	00c79713          	slli	a4,a5,0xc
    1d74:	fe075ce3          	bgez	a4,1d6c <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d78:	02d00793          	li	a5,45
    1d7c:	00f42223          	sw	a5,4(s0)
    1d80:	e71ff06f          	j	1bf0 <neorv32_uart_vprintf+0x214>

00001d84 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d84:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1d88:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d8c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d90:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d94:	00112e23          	sw	ra,28(sp)
    1d98:	02d12623          	sw	a3,44(sp)
    1d9c:	02e12823          	sw	a4,48(sp)
    1da0:	02f12a23          	sw	a5,52(sp)
    1da4:	03012c23          	sw	a6,56(sp)
    1da8:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1dac:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1db0:	c2dff0ef          	jal	19dc <neorv32_uart_vprintf>
  va_end(args);
}
    1db4:	01c12083          	lw	ra,28(sp)
    1db8:	04010113          	addi	sp,sp,64
    1dbc:	00008067          	ret

00001dc0 <memset>:
    1dc0:	01f00793          	li	a5,31
    1dc4:	00050693          	mv	a3,a0
    1dc8:	10c7f463          	bgeu	a5,a2,1ed0 <memset+0x110>
    1dcc:	0036f713          	andi	a4,a3,3
    1dd0:	02070663          	beqz	a4,1dfc <memset+0x3c>
    1dd4:	00000297          	auipc	t0,0x0
    1dd8:	00271313          	slli	t1,a4,0x2
    1ddc:	006282b3          	add	t0,t0,t1
    1de0:	00008313          	mv	t1,ra
    1de4:	17c280e7          	jalr	380(t0) # 1f50 <memset+0x190>
    1de8:	00030093          	mv	ra,t1
    1dec:	ffc70713          	addi	a4,a4,-4
    1df0:	00e60633          	add	a2,a2,a4
    1df4:	40e686b3          	sub	a3,a3,a4
    1df8:	0cc7fc63          	bgeu	a5,a2,1ed0 <memset+0x110>
    1dfc:	00059463          	bnez	a1,1e04 <memset+0x44>
    1e00:	0180006f          	j	1e18 <memset+0x58>
    1e04:	0ff5f593          	zext.b	a1,a1
    1e08:	00859293          	slli	t0,a1,0x8
    1e0c:	0055e5b3          	or	a1,a1,t0
    1e10:	01059293          	slli	t0,a1,0x10
    1e14:	0055e5b3          	or	a1,a1,t0
    1e18:	ffc67293          	andi	t0,a2,-4
    1e1c:	00568333          	add	t1,a3,t0
    1e20:	07c2f293          	andi	t0,t0,124
    1e24:	00028e63          	beqz	t0,1e40 <memset+0x80>
    1e28:	405002b3          	neg	t0,t0
    1e2c:	08028293          	addi	t0,t0,128
    1e30:	405686b3          	sub	a3,a3,t0
    1e34:	00000397          	auipc	t2,0x0
    1e38:	005383b3          	add	t2,t2,t0
    1e3c:	00c38067          	jr	12(t2) # 1e40 <memset+0x80>
    1e40:	00b6a023          	sw	a1,0(a3)
    1e44:	00b6a223          	sw	a1,4(a3)
    1e48:	00b6a423          	sw	a1,8(a3)
    1e4c:	00b6a623          	sw	a1,12(a3)
    1e50:	00b6a823          	sw	a1,16(a3)
    1e54:	00b6aa23          	sw	a1,20(a3)
    1e58:	00b6ac23          	sw	a1,24(a3)
    1e5c:	00b6ae23          	sw	a1,28(a3)
    1e60:	02b6a023          	sw	a1,32(a3)
    1e64:	02b6a223          	sw	a1,36(a3)
    1e68:	02b6a423          	sw	a1,40(a3)
    1e6c:	02b6a623          	sw	a1,44(a3)
    1e70:	02b6a823          	sw	a1,48(a3)
    1e74:	02b6aa23          	sw	a1,52(a3)
    1e78:	02b6ac23          	sw	a1,56(a3)
    1e7c:	02b6ae23          	sw	a1,60(a3)
    1e80:	04b6a023          	sw	a1,64(a3)
    1e84:	04b6a223          	sw	a1,68(a3)
    1e88:	04b6a423          	sw	a1,72(a3)
    1e8c:	04b6a623          	sw	a1,76(a3)
    1e90:	04b6a823          	sw	a1,80(a3)
    1e94:	04b6aa23          	sw	a1,84(a3)
    1e98:	04b6ac23          	sw	a1,88(a3)
    1e9c:	04b6ae23          	sw	a1,92(a3)
    1ea0:	06b6a023          	sw	a1,96(a3)
    1ea4:	06b6a223          	sw	a1,100(a3)
    1ea8:	06b6a423          	sw	a1,104(a3)
    1eac:	06b6a623          	sw	a1,108(a3)
    1eb0:	06b6a823          	sw	a1,112(a3)
    1eb4:	06b6aa23          	sw	a1,116(a3)
    1eb8:	06b6ac23          	sw	a1,120(a3)
    1ebc:	06b6ae23          	sw	a1,124(a3)
    1ec0:	08068693          	addi	a3,a3,128
    1ec4:	f666eee3          	bltu	a3,t1,1e40 <memset+0x80>
    1ec8:	00367613          	andi	a2,a2,3
    1ecc:	08060a63          	beqz	a2,1f60 <memset+0x1a0>
    1ed0:	00000297          	auipc	t0,0x0
    1ed4:	40c78633          	sub	a2,a5,a2
    1ed8:	00261613          	slli	a2,a2,0x2
    1edc:	00c282b3          	add	t0,t0,a2
    1ee0:	01428067          	jr	20(t0) # 1ee4 <memset+0x124>
    1ee4:	00b68f23          	sb	a1,30(a3)
    1ee8:	00b68ea3          	sb	a1,29(a3)
    1eec:	00b68e23          	sb	a1,28(a3)
    1ef0:	00b68da3          	sb	a1,27(a3)
    1ef4:	00b68d23          	sb	a1,26(a3)
    1ef8:	00b68ca3          	sb	a1,25(a3)
    1efc:	00b68c23          	sb	a1,24(a3)
    1f00:	00b68ba3          	sb	a1,23(a3)
    1f04:	00b68b23          	sb	a1,22(a3)
    1f08:	00b68aa3          	sb	a1,21(a3)
    1f0c:	00b68a23          	sb	a1,20(a3)
    1f10:	00b689a3          	sb	a1,19(a3)
    1f14:	00b68923          	sb	a1,18(a3)
    1f18:	00b688a3          	sb	a1,17(a3)
    1f1c:	00b68823          	sb	a1,16(a3)
    1f20:	00b687a3          	sb	a1,15(a3)
    1f24:	00b68723          	sb	a1,14(a3)
    1f28:	00b686a3          	sb	a1,13(a3)
    1f2c:	00b68623          	sb	a1,12(a3)
    1f30:	00b685a3          	sb	a1,11(a3)
    1f34:	00b68523          	sb	a1,10(a3)
    1f38:	00b684a3          	sb	a1,9(a3)
    1f3c:	00b68423          	sb	a1,8(a3)
    1f40:	00b683a3          	sb	a1,7(a3)
    1f44:	00b68323          	sb	a1,6(a3)
    1f48:	00b682a3          	sb	a1,5(a3)
    1f4c:	00b68223          	sb	a1,4(a3)
    1f50:	00b681a3          	sb	a1,3(a3)
    1f54:	00b68123          	sb	a1,2(a3)
    1f58:	00b680a3          	sb	a1,1(a3)
    1f5c:	00b68023          	sb	a1,0(a3)
    1f60:	00008067          	ret

00001f64 <strlen>:
    1f64:	00357793          	andi	a5,a0,3
    1f68:	00050713          	mv	a4,a0
    1f6c:	04079c63          	bnez	a5,1fc4 <strlen+0x60>
    1f70:	7f7f86b7          	lui	a3,0x7f7f8
    1f74:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    1f78:	fff00593          	li	a1,-1
    1f7c:	00072603          	lw	a2,0(a4)
    1f80:	00470713          	addi	a4,a4,4
    1f84:	00d677b3          	and	a5,a2,a3
    1f88:	00d787b3          	add	a5,a5,a3
    1f8c:	00c7e7b3          	or	a5,a5,a2
    1f90:	00d7e7b3          	or	a5,a5,a3
    1f94:	feb784e3          	beq	a5,a1,1f7c <strlen+0x18>
    1f98:	ffc74683          	lbu	a3,-4(a4)
    1f9c:	40a707b3          	sub	a5,a4,a0
    1fa0:	04068463          	beqz	a3,1fe8 <strlen+0x84>
    1fa4:	ffd74683          	lbu	a3,-3(a4)
    1fa8:	02068c63          	beqz	a3,1fe0 <strlen+0x7c>
    1fac:	ffe74503          	lbu	a0,-2(a4)
    1fb0:	00a03533          	snez	a0,a0
    1fb4:	00f50533          	add	a0,a0,a5
    1fb8:	ffe50513          	addi	a0,a0,-2
    1fbc:	00008067          	ret
    1fc0:	fa0688e3          	beqz	a3,1f70 <strlen+0xc>
    1fc4:	00074783          	lbu	a5,0(a4)
    1fc8:	00170713          	addi	a4,a4,1
    1fcc:	00377693          	andi	a3,a4,3
    1fd0:	fe0798e3          	bnez	a5,1fc0 <strlen+0x5c>
    1fd4:	40a70733          	sub	a4,a4,a0
    1fd8:	fff70513          	addi	a0,a4,-1
    1fdc:	00008067          	ret
    1fe0:	ffd78513          	addi	a0,a5,-3
    1fe4:	00008067          	ret
    1fe8:	ffc78513          	addi	a0,a5,-4
    1fec:	00008067          	ret
