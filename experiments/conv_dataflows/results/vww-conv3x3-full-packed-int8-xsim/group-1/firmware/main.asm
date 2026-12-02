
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <neorv32_rte_setup+0x34>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	67438393          	addi	t2,t2,1652 # 26a8 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <copy_sink>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <copy_sink>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <copy_sink>
      54:	80000597          	auipc	a1,0x80000
      58:	3b858593          	addi	a1,a1,952 # 8000040c <__crt0_bss_end>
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
     124:	e5440413          	addi	s0,s0,-428 # 1f74 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	e4c48493          	addi	s1,s1,-436 # 1f74 <__fini_array_end>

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
     184:	df440413          	addi	s0,s0,-524 # 1f74 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	dec48493          	addi	s1,s1,-532 # 1f74 <__fini_array_end>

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
               "Activation buffers must be 4-byte multiples");
static uint32_t copy_sink[WINDOW_BYTES / sizeof(uint32_t)];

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
     1e0:	8f818313          	addi	t1,gp,-1800 # 800000f8 <expected_int8>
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
     228:	9f018813          	addi	a6,gp,-1552 # 800001f0 <reference>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     22c:	18860613          	addi	a2,a2,392 # 77586188 <__neorv32_rom_size+0x77582188>
     230:	d9178793          	addi	a5,a5,-623 # ffffbd91 <__crt0_stack_top+0x7fff9d91>
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     234:	3a8f0f13          	addi	t5,t5,936 # 23a8 <vww_conv3x3_bias>
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     238:	388e8e93          	addi	t4,t4,904 # 2388 <vww_conv3x3_multipliers>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     23c:	6a0e0e13          	addi	t3,t3,1696 # 26a0 <vww_conv3x3_shifts>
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
     350:	9f018493          	addi	s1,gp,-1552 # 800001f0 <reference>
     354:	a7018993          	addi	s3,gp,-1424 # 80000270 <activation_buffer>
     358:	43490913          	addi	s2,s2,1076 # 2434 <vww_filters+0x6c>
     35c:	00000a13          	li	s4,0
     360:	00002ab7          	lui	s5,0x2
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
     364:	3c8a8793          	addi	a5,s5,968 # 23c8 <vww_filters>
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
     5fc:	748010ef          	jal	1d44 <memset>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
#ifdef DF_PACKED_INT8
    uint32_t config_cycles = 0;
#endif
    neorv32_rte_setup();
     600:	1cc010ef          	jal	17cc <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     604:	000055b7          	lui	a1,0x5
     608:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     60c:	00000613          	li	a2,0
     610:	fff50537          	lui	a0,0xfff50
     614:	268010ef          	jal	187c <neorv32_uart_setup>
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
     62c:	3c878793          	addi	a5,a5,968 # 23c8 <vww_filters>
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
     678:	fd0716e3          	bne	a4,a6,644 <main+0x8c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     67c:	b0002473          	csrr	s0,mcycle
     680:	b0002b73          	csrr	s6,mcycle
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
     6e4:	7f070713          	addi	a4,a4,2032 # 27f0 <__crt0_copy_data_src_begin+0x148>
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
     73c:	b00024f3          	csrr	s1,mcycle
#ifdef DF_PACKED_INT8
    const uint32_t begin_config = cycle();
    configure_requantizer(regs);
    config_cycles = cycle() - begin_config;
#endif
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     740:	1c92d6b7          	lui	a3,0x1c92d
     744:	ea068693          	addi	a3,a3,-352 # 1c92cea0 <__neorv32_rom_size+0x1c928ea0>
                    state *= UINT32_C(0x7feb352d);
     748:	7feb3a37          	lui	s4,0x7feb3
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     74c:	00196937          	lui	s2,0x196
     750:	00d12c23          	sw	a3,24(sp)
                    state *= UINT32_C(0x7feb352d);
     754:	52da0a13          	addi	s4,s4,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     758:	60d90913          	addi	s2,s2,1549 # 19660d <__neorv32_rom_size+0x19260d>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
     75c:	00000613          	li	a2,0
     760:	02012623          	sw	zero,44(sp)
     764:	02012423          	sw	zero,40(sp)
     768:	02012223          	sw	zero,36(sp)
     76c:	00300d93          	li	s11,3
     770:	05512823          	sw	s5,80(sp)
     774:	05612a23          	sw	s6,84(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     778:	01812783          	lw	a5,24(sp)
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     77c:	0032dab7          	lui	s5,0x32d
        const uint32_t row = STRIDE * y + dy;
     780:	ffdd8713          	addi	a4,s11,-3
     784:	02fd86b3          	mul	a3,s11,a5
     788:	034957b7          	lui	a5,0x3495
     78c:	61f78793          	addi	a5,a5,1567 # 349561f <__neorv32_rom_size+0x349161f>
     790:	04912e23          	sw	s1,92(sp)
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     794:	c1aa8a93          	addi	s5,s5,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
        const uint32_t row = STRIDE * y + dy;
     798:	04e12623          	sw	a4,76(sp)
     79c:	00000d13          	li	s10,0
     7a0:	04812c23          	sw	s0,88(sp)
     7a4:	00060493          	mv	s1,a2
     7a8:	00f687b3          	add	a5,a3,a5
     7ac:	04f12423          	sw	a5,72(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     7b0:	b00027f3          	csrr	a5,mcycle
     7b4:	004c38b7          	lui	a7,0x4c3
     7b8:	fa0d0e93          	addi	t4,s10,-96
     7bc:	22788893          	addi	a7,a7,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     7c0:	031e8eb3          	mul	t4,t4,a7
     7c4:	04812803          	lw	a6,72(sp)
     7c8:	04c12e03          	lw	t3,76(sp)
     7cc:	02f12823          	sw	a5,48(sp)
    int8_t *destination = activations;
     7d0:	a7018793          	addi	a5,gp,-1424 # 80000270 <activation_buffer>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     7d4:	f8000513          	li	a0,-128
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     7d8:	06000713          	li	a4,96
     7dc:	48ee0463          	beq	t3,a4,c64 <main+0x6ac>
     7e0:	010e86b3          	add	a3,t4,a6
     7e4:	03378f93          	addi	t6,a5,51
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     7e8:	01568333          	add	t1,a3,s5
     7ec:	01268f33          	add	t5,a3,s2
                    state ^= state >> 16;
     7f0:	01035613          	srli	a2,t1,0x10
     7f4:	0106d713          	srli	a4,a3,0x10
     7f8:	010f5593          	srli	a1,t5,0x10
     7fc:	00664633          	xor	a2,a2,t1
     800:	00d74733          	xor	a4,a4,a3
                    state *= UINT32_C(0x7feb352d);
     804:	00078313          	mv	t1,a5
                    state ^= state >> 16;
     808:	01e5c5b3          	xor	a1,a1,t5
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     80c:	00378793          	addi	a5,a5,3
                if (row >= IMAGE_SIDE || col + dx >= IMAGE_SIDE) {
     810:	40d81063          	bne	a6,a3,c10 <main+0x658>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     814:	00a30023          	sb	a0,0(t1)
     818:	00a300a3          	sb	a0,1(t1)
     81c:	00a30123          	sb	a0,2(t1)
    for (uint32_t dy = 0; dy < FILTER; ++dy) {
     820:	01812703          	lw	a4,24(sp)
     824:	001e0e13          	addi	t3,t3,1
     828:	00e80833          	add	a6,a6,a4
     82c:	fbbe16e3          	bne	t3,s11,7d8 <main+0x220>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     830:	b0002c73          	csrr	s8,mcycle
            const uint32_t begin = cycle();
            prepare_strip(y, x);
            const uint32_t prepared = cycle();
            convolve_full_tile(filter);
     834:	ae5ff0ef          	jal	318 <convolve_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     838:	b00029f3          	csrr	s3,mcycle
            const uint32_t computed = cycle();
            requantize_full_tile(reference, expected_int8);
     83c:	9a5ff0ef          	jal	1e0 <requantize_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     840:	b0002773          	csrr	a4,mcycle
            const uint32_t end = cycle();
            input_cycles += prepared - begin;
            c_compute += computed - prepared;
            c_requant += end - computed;
            for (uint32_t order = 0; order < 2; ++order) {
     844:	00002437          	lui	s0,0x2
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     848:	00048c93          	mv	s9,s1
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     84c:	8d818b93          	addi	s7,gp,-1832 # 800000d8 <output_int8>
     850:	37440413          	addi	s0,s0,884 # 2374 <hex.0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     854:	20000b13          	li	s6,512
     858:	03b12a23          	sw	s11,52(sp)
     85c:	03a12c23          	sw	s10,56(sp)
     860:	03812e23          	sw	s8,60(sp)
     864:	05312023          	sw	s3,64(sp)
     868:	04e12223          	sw	a4,68(sp)
                const uint32_t expanded = (tiles + order) & 1U;
     86c:	001cfc13          	andi	s8,s9,1
    const uint32_t *words_in = expanded ? window_buffer.words : activation_buffer.words;
     870:	4c0c1463          	bnez	s8,d38 <main+0x780>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     874:	b0002773          	csrr	a4,mcycle
    const uint32_t words = (expanded ? WINDOW_BYTES : WIRE_ACTIVATION_BYTES) / sizeof(uint32_t);
     878:	02700613          	li	a2,39
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     87c:	02e12023          	sw	a4,32(sp)
    const uint32_t *words_in = expanded ? window_buffer.words : activation_buffer.words;
     880:	a7018993          	addi	s3,gp,-1424 # 80000270 <activation_buffer>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     884:	b0002df3          	csrr	s11,mcycle
    copy_calibrated(copy_sink, words_in, words);
     888:	800007b7          	lui	a5,0x80000
     88c:	00098593          	mv	a1,s3
     890:	00078513          	mv	a0,a5
     894:	00c12e23          	sw	a2,28(sp)
     898:	929ff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     89c:	b0002d73          	csrr	s10,mcycle
    copy_calibrated((volatile uint32_t *)(regs + A_WORD), words_in, words);
     8a0:	01c12603          	lw	a2,28(sp)
     8a4:	f0000537          	lui	a0,0xf0000
     8a8:	00098593          	mv	a1,s3
     8ac:	01050513          	addi	a0,a0,16 # f0000010 <__crt0_stack_top+0x6fffe010>
     8b0:	911ff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8b4:	b0002f73          	csrr	t5,mcycle
    regs[0] = 1U | (expanded << 1);
     8b8:	001c1693          	slli	a3,s8,0x1
     8bc:	0016e693          	ori	a3,a3,1
     8c0:	f0000737          	lui	a4,0xf0000
     8c4:	00d72023          	sw	a3,0(a4) # f0000000 <__crt0_stack_top+0x6fffe000>
    uint32_t polls = 0;
     8c8:	00000593          	li	a1,0
     8cc:	0080006f          	j	8d4 <main+0x31c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8d0:	01658a63          	beq	a1,s6,8e4 <main+0x32c>
        status = regs[1];
     8d4:	00472983          	lw	s3,4(a4)
        ++polls;
     8d8:	00158593          	addi	a1,a1,1
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8dc:	0019f993          	andi	s3,s3,1
     8e0:	fe0988e3          	beqz	s3,8d0 <main+0x318>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8e4:	b0002ef3          	csrr	t4,mcycle
    if ((status & 1U) == 0U)
     8e8:	4e098263          	beqz	s3,dcc <main+0x814>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     8ec:	f0000737          	lui	a4,0xf0000
     8f0:	30070713          	addi	a4,a4,768 # f0000300 <__crt0_stack_top+0x6fffe300>
     8f4:	00072703          	lw	a4,0(a4)
     8f8:	f0000537          	lui	a0,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     8fc:	8ce1ac23          	sw	a4,-1832(gp) # 800000d8 <output_int8>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     900:	f0000637          	lui	a2,0xf0000
     904:	f00006b7          	lui	a3,0xf0000
     908:	f0000737          	lui	a4,0xf0000
     90c:	30450513          	addi	a0,a0,772 # f0000304 <__crt0_stack_top+0x6fffe304>
     910:	30860613          	addi	a2,a2,776 # f0000308 <__crt0_stack_top+0x6fffe308>
     914:	30c68693          	addi	a3,a3,780 # f000030c <__crt0_stack_top+0x6fffe30c>
     918:	31070713          	addi	a4,a4,784 # f0000310 <__crt0_stack_top+0x6fffe310>
     91c:	00052503          	lw	a0,0(a0)
     920:	00062603          	lw	a2,0(a2)
     924:	0006a683          	lw	a3,0(a3)
     928:	00072703          	lw	a4,0(a4)
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     92c:	00cba423          	sw	a2,8(s7)
     930:	00dba623          	sw	a3,12(s7)
     934:	00eba823          	sw	a4,16(s7)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     938:	f0000637          	lui	a2,0xf0000
     93c:	f00006b7          	lui	a3,0xf0000
     940:	f0000737          	lui	a4,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     944:	00aba223          	sw	a0,4(s7)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     948:	31460613          	addi	a2,a2,788 # f0000314 <__crt0_stack_top+0x6fffe314>
     94c:	31868693          	addi	a3,a3,792 # f0000318 <__crt0_stack_top+0x6fffe318>
     950:	31c70713          	addi	a4,a4,796 # f000031c <__crt0_stack_top+0x6fffe31c>
     954:	00062603          	lw	a2,0(a2)
     958:	0006a683          	lw	a3,0(a3)
     95c:	00072703          	lw	a4,0(a4)
    const uint32_t mmio = loaded - addressed;
     960:	41af02b3          	sub	t0,t5,s10
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     964:	00cbaa23          	sw	a2,20(s7)
     968:	00dbac23          	sw	a3,24(s7)
     96c:	00ebae23          	sw	a4,28(s7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     970:	b00023f3          	csrr	t2,mcycle
    stats->prepare += prepared - begin;
     974:	02c00813          	li	a6,44
     978:	030c0833          	mul	a6,s8,a6
     97c:	10010793          	addi	a5,sp,256
     980:	8f818613          	addi	a2,gp,-1800 # 800000f8 <expected_int8>
     984:	000b8713          	mv	a4,s7
     988:	020b8513          	addi	a0,s7,32
    stats->polls += polls;
     98c:	000b8693          	mv	a3,s7
    stats->prepare += prepared - begin;
     990:	01078833          	add	a6,a5,a6
    stats->wait += ready - loaded;
     994:	fb082303          	lw	t1,-80(a6)
    stats->prepare += prepared - begin;
     998:	02012783          	lw	a5,32(sp)
    stats->load += mmio;
     99c:	fac82e03          	lw	t3,-84(a6)
    stats->wait += ready - loaded;
     9a0:	41e30333          	sub	t1,t1,t5
     9a4:	01d30333          	add	t1,t1,t4
     9a8:	fa682823          	sw	t1,-80(a6)
    stats->prepare += prepared - begin;
     9ac:	fa882303          	lw	t1,-88(a6)
    stats->load += mmio;
     9b0:	005e0e33          	add	t3,t3,t0
     9b4:	fbc82623          	sw	t3,-84(a6)
    stats->prepare += prepared - begin;
     9b8:	006d8333          	add	t1,s11,t1
     9bc:	40f30333          	sub	t1,t1,a5
     9c0:	fa682423          	sw	t1,-88(a6)
    stats->address_loop += address_loop;
     9c4:	fcc82303          	lw	t1,-52(a6)
     9c8:	006d0333          	add	t1,s10,t1
     9cc:	41b30333          	sub	t1,t1,s11
     9d0:	fc682623          	sw	t1,-52(a6)
    stats->axi_handshake += mmio - address_loop;
     9d4:	fd082303          	lw	t1,-48(a6)
     9d8:	006d88b3          	add	a7,s11,t1
    stats->read += received - ready;
     9dc:	fb482303          	lw	t1,-76(a6)
    stats->axi_handshake += mmio - address_loop;
     9e0:	005888b3          	add	a7,a7,t0
     9e4:	41a888b3          	sub	a7,a7,s10
    stats->read += received - ready;
     9e8:	41d30333          	sub	t1,t1,t4
    stats->polls += polls;
     9ec:	fbc82e83          	lw	t4,-68(a6)
    stats->axi_handshake += mmio - address_loop;
     9f0:	fd182823          	sw	a7,-48(a6)
    stats->read += received - ready;
     9f4:	fc482883          	lw	a7,-60(a6)
     9f8:	00730333          	add	t1,t1,t2
    stats->polls += polls;
     9fc:	00be85b3          	add	a1,t4,a1
    stats->read += received - ready;
     a00:	fa682a23          	sw	t1,-76(a6)
    stats->polls += polls;
     a04:	fab82e23          	sw	a1,-68(a6)
        stats->output_errors += output_int8[i] != expected_int8[i];
     a08:	00068783          	lb	a5,0(a3)
     a0c:	00060583          	lb	a1,0(a2)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a10:	00168693          	addi	a3,a3,1
     a14:	00160613          	addi	a2,a2,1
        stats->output_errors += output_int8[i] != expected_int8[i];
     a18:	40b787b3          	sub	a5,a5,a1
     a1c:	00f037b3          	snez	a5,a5
     a20:	00f888b3          	add	a7,a7,a5
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a24:	fed512e3          	bne	a0,a3,a08 <main+0x450>
     a28:	02c00693          	li	a3,44
     a2c:	02dc06b3          	mul	a3,s8,a3
     a30:	06410593          	addi	a1,sp,100
     a34:	0a410513          	addi	a0,sp,164
     a38:	00d106b3          	add	a3,sp,a3
     a3c:	0d16a223          	sw	a7,196(a3)
        const uint8_t value = (uint8_t)output_int8[i];
     a40:	00070783          	lb	a5,0(a4)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a44:	00258593          	addi	a1,a1,2
     a48:	00170713          	addi	a4,a4,1
        line[2 * i] = hex[value >> 4];
     a4c:	0ff7f693          	zext.b	a3,a5
     a50:	0046d693          	srli	a3,a3,0x4
        line[2 * i + 1] = hex[value & 15U];
     a54:	00f7f793          	andi	a5,a5,15
        line[2 * i] = hex[value >> 4];
     a58:	00d406b3          	add	a3,s0,a3
        line[2 * i + 1] = hex[value & 15U];
     a5c:	00f407b3          	add	a5,s0,a5
        line[2 * i] = hex[value >> 4];
     a60:	0006c683          	lbu	a3,0(a3)
        line[2 * i + 1] = hex[value & 15U];
     a64:	0007c783          	lbu	a5,0(a5) # 80000000 <copy_sink>
        line[2 * i] = hex[value >> 4];
     a68:	fed58f23          	sb	a3,-2(a1)
        line[2 * i + 1] = hex[value & 15U];
     a6c:	fef58fa3          	sb	a5,-1(a1)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a70:	fca598e3          	bne	a1,a0,a40 <main+0x488>
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     a74:	000025b7          	lui	a1,0x2
    line[RESULT_COUNT * 2] = '\n';
     a78:	00a00793          	li	a5,10
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     a7c:	000c0613          	mv	a2,s8
     a80:	f9058593          	addi	a1,a1,-112 # 1f90 <__fini_array_end+0x1c>
     a84:	00048693          	mv	a3,s1
     a88:	fff50537          	lui	a0,0xfff50
    line[RESULT_COUNT * 2] = '\n';
     a8c:	0af11223          	sh	a5,164(sp)
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     a90:	278010ef          	jal	1d08 <neorv32_uart_printf>
    neorv32_uart0_puts(line);
     a94:	06410593          	addi	a1,sp,100
     a98:	fff50537          	lui	a0,0xfff50
     a9c:	679000ef          	jal	1914 <neorv32_uart_puts>
            for (uint32_t order = 0; order < 2; ++order) {
     aa0:	001c8c93          	addi	s9,s9,1
     aa4:	00248793          	addi	a5,s1,2
     aa8:	dcfc92e3          	bne	s9,a5,86c <main+0x2b4>
     aac:	02412783          	lw	a5,36(sp)
     ab0:	03012683          	lw	a3,48(sp)
     ab4:	03c12c03          	lw	s8,60(sp)
     ab8:	00098f93          	mv	t6,s3
     abc:	40d787b3          	sub	a5,a5,a3
     ac0:	04012983          	lw	s3,64(sp)
     ac4:	02812683          	lw	a3,40(sp)
     ac8:	02c12603          	lw	a2,44(sp)
     acc:	04412703          	lw	a4,68(sp)
            input_cycles += prepared - begin;
     ad0:	00fc07b3          	add	a5,s8,a5
     ad4:	03812d03          	lw	s10,56(sp)
     ad8:	00d986b3          	add	a3,s3,a3
     adc:	00c70733          	add	a4,a4,a2
     ae0:	02f12223          	sw	a5,36(sp)
            c_compute += computed - prepared;
     ae4:	418687b3          	sub	a5,a3,s8
     ae8:	02f12423          	sw	a5,40(sp)
            c_requant += end - computed;
     aec:	413707b3          	sub	a5,a4,s3
     af0:	02f12623          	sw	a5,44(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     af4:	010d0d13          	addi	s10,s10,16
     af8:	06000793          	li	a5,96
     afc:	03412d83          	lw	s11,52(sp)
#endif
            }
#ifndef DF_PACKED_INT8
            print_full_tile(tiles, 0);
#endif
            ++tiles;
     b00:	00148493          	addi	s1,s1,1
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     b04:	cafd16e3          	bne	s10,a5,7b0 <main+0x1f8>
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     b08:	002d8d93          	addi	s11,s11,2
     b0c:	06300793          	li	a5,99
     b10:	00048613          	mv	a2,s1
     b14:	05812403          	lw	s0,88(sp)
     b18:	05c12483          	lw	s1,92(sp)
     b1c:	c4fd9ee3          	bne	s11,a5,778 <main+0x1c0>
        }
    }
    neorv32_uart0_printf("DF_FULL_SW,%u,%u,%u,%u,%u,%u\n",
     b20:	05012a83          	lw	s5,80(sp)
     b24:	02c12883          	lw	a7,44(sp)
     b28:	02812803          	lw	a6,40(sp)
     b2c:	02412703          	lw	a4,36(sp)
     b30:	000025b7          	lui	a1,0x2
     b34:	415407b3          	sub	a5,s0,s5
     b38:	00060693          	mv	a3,a2
     b3c:	05412b03          	lw	s6,84(sp)
     b40:	fac58593          	addi	a1,a1,-84 # 1fac <__fini_array_end+0x38>
     b44:	00100613          	li	a2,1
     b48:	fff50537          	lui	a0,0xfff50
     b4c:	01f12c23          	sw	t6,24(sp)
     b50:	1b8010ef          	jal	1d08 <neorv32_uart_printf>
                         (uint32_t)FILTER_GROUP, tiles, input_cycles, weight_cycles, c_compute, c_requant);
#ifdef DF_PACKED_INT8
    neorv32_uart0_printf("DF_FULL_PACKED,%u,%u,%u\n", (uint32_t)FILTER_GROUP, config_cycles, 4 * 13);
     b54:	000025b7          	lui	a1,0x2
     b58:	416486b3          	sub	a3,s1,s6
     b5c:	fcc58593          	addi	a1,a1,-52 # 1fcc <__fini_array_end+0x58>
     b60:	03400713          	li	a4,52
     b64:	00100613          	li	a2,1
     b68:	fff50537          	lui	a0,0xfff50
     b6c:	19c010ef          	jal	1d08 <neorv32_uart_printf>
#endif
    for (uint32_t layout = 0; layout < 2; ++layout) {
     b70:	01812a83          	lw	s5,24(sp)
     b74:	000029b7          	lui	s3,0x2
     b78:	00002937          	lui	s2,0x2
     b7c:	0a810413          	addi	s0,sp,168
        const struct full_stats *m = &stats[layout];
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     b80:	fe898993          	addi	s3,s3,-24 # 1fe8 <__fini_array_end+0x74>
                             layout, m->prepare, m->load, m->wait, m->read, m->requant, m->polls,
                             m->raw_errors, m->output_errors);
#ifdef DF_PACKED_INT8
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     b84:	01090913          	addi	s2,s2,16 # 2010 <__neorv32_ram_size+0x10>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     b88:	00000493          	li	s1,0
     b8c:	00100a13          	li	s4,1
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     b90:	01c42683          	lw	a3,28(s0)
     b94:	01842703          	lw	a4,24(s0)
     b98:	01442783          	lw	a5,20(s0)
     b9c:	00d12423          	sw	a3,8(sp)
     ba0:	00e12223          	sw	a4,4(sp)
     ba4:	00f12023          	sw	a5,0(sp)
     ba8:	01042883          	lw	a7,16(s0)
     bac:	00c42803          	lw	a6,12(s0)
     bb0:	00842783          	lw	a5,8(s0)
     bb4:	00442703          	lw	a4,4(s0)
     bb8:	00042683          	lw	a3,0(s0)
     bbc:	00048613          	mv	a2,s1
     bc0:	00098593          	mv	a1,s3
     bc4:	fff50537          	lui	a0,0xfff50
     bc8:	140010ef          	jal	1d08 <neorv32_uart_printf>
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     bcc:	02842783          	lw	a5,40(s0)
     bd0:	02442703          	lw	a4,36(s0)
     bd4:	02042683          	lw	a3,32(s0)
     bd8:	00048613          	mv	a2,s1
     bdc:	00090593          	mv	a1,s2
     be0:	fff50537          	lui	a0,0xfff50
     be4:	124010ef          	jal	1d08 <neorv32_uart_printf>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     be8:	02c40413          	addi	s0,s0,44
     bec:	23449c63          	bne	s1,s4,e24 <main+0x86c>
                             layout, m->pack, m->address_loop, m->axi_handshake);
#endif
    }
    neorv32_uart0_puts("DF_FULL_DONE\n");
     bf0:	000025b7          	lui	a1,0x2
     bf4:	02c58593          	addi	a1,a1,44 # 202c <__neorv32_ram_size+0x2c>
     bf8:	fff50537          	lui	a0,0xfff50
     bfc:	519000ef          	jal	1914 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     c00:	80000537          	lui	a0,0x80000
     c04:	2d4000ef          	jal	ed8 <neorv32_gpio_port_set>
    return 0;
     c08:	00000513          	li	a0,0
     c0c:	1dc0006f          	j	de8 <main+0x830>
                    state *= UINT32_C(0x7feb352d);
     c10:	03470733          	mul	a4,a4,s4
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     c14:	011686b3          	add	a3,a3,a7
                    state *= UINT32_C(0x7feb352d);
     c18:	034585b3          	mul	a1,a1,s4
                    state ^= state >> 15;
     c1c:	00f75313          	srli	t1,a4,0xf
     c20:	00e34733          	xor	a4,t1,a4
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     c24:	01875713          	srli	a4,a4,0x18
     c28:	f8070713          	addi	a4,a4,-128
                    state *= UINT32_C(0x7feb352d);
     c2c:	03460633          	mul	a2,a2,s4
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c30:	fee78ea3          	sb	a4,-3(a5)
                    state ^= state >> 15;
     c34:	00f5d713          	srli	a4,a1,0xf
     c38:	00b74733          	xor	a4,a4,a1
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     c3c:	01875713          	srli	a4,a4,0x18
     c40:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c44:	fee78f23          	sb	a4,-2(a5)
                    state ^= state >> 15;
     c48:	00f65713          	srli	a4,a2,0xf
     c4c:	00c74733          	xor	a4,a4,a2
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     c50:	01875713          	srli	a4,a4,0x18
     c54:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c58:	fee78fa3          	sb	a4,-1(a5)
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     c5c:	b8ff96e3          	bne	t6,a5,7e8 <main+0x230>
     c60:	bc1ff06f          	j	820 <main+0x268>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c64:	00a78023          	sb	a0,0(a5)
     c68:	00a780a3          	sb	a0,1(a5)
     c6c:	00a78123          	sb	a0,2(a5)
     c70:	00a781a3          	sb	a0,3(a5)
     c74:	00a78223          	sb	a0,4(a5)
     c78:	00a782a3          	sb	a0,5(a5)
     c7c:	00a78323          	sb	a0,6(a5)
     c80:	00a783a3          	sb	a0,7(a5)
     c84:	00a78423          	sb	a0,8(a5)
     c88:	00a784a3          	sb	a0,9(a5)
     c8c:	00a78523          	sb	a0,10(a5)
     c90:	00a785a3          	sb	a0,11(a5)
     c94:	00a78623          	sb	a0,12(a5)
     c98:	00a786a3          	sb	a0,13(a5)
     c9c:	00a78723          	sb	a0,14(a5)
     ca0:	00a787a3          	sb	a0,15(a5)
     ca4:	00a78823          	sb	a0,16(a5)
     ca8:	00a788a3          	sb	a0,17(a5)
     cac:	00a78923          	sb	a0,18(a5)
     cb0:	00a789a3          	sb	a0,19(a5)
     cb4:	00a78a23          	sb	a0,20(a5)
     cb8:	00a78aa3          	sb	a0,21(a5)
     cbc:	00a78b23          	sb	a0,22(a5)
     cc0:	00a78ba3          	sb	a0,23(a5)
     cc4:	00a78c23          	sb	a0,24(a5)
     cc8:	00a78ca3          	sb	a0,25(a5)
     ccc:	00a78d23          	sb	a0,26(a5)
     cd0:	00a78da3          	sb	a0,27(a5)
     cd4:	00a78e23          	sb	a0,28(a5)
     cd8:	00a78ea3          	sb	a0,29(a5)
     cdc:	00a78f23          	sb	a0,30(a5)
     ce0:	00a78fa3          	sb	a0,31(a5)
     ce4:	02a78023          	sb	a0,32(a5)
     ce8:	02a780a3          	sb	a0,33(a5)
     cec:	02a78123          	sb	a0,34(a5)
     cf0:	02a781a3          	sb	a0,35(a5)
     cf4:	02a78223          	sb	a0,36(a5)
     cf8:	02a782a3          	sb	a0,37(a5)
     cfc:	02a78323          	sb	a0,38(a5)
     d00:	02a783a3          	sb	a0,39(a5)
     d04:	02a78423          	sb	a0,40(a5)
     d08:	02a784a3          	sb	a0,41(a5)
     d0c:	02a78523          	sb	a0,42(a5)
     d10:	02a785a3          	sb	a0,43(a5)
     d14:	02a78623          	sb	a0,44(a5)
     d18:	02a786a3          	sb	a0,45(a5)
     d1c:	02a78723          	sb	a0,46(a5)
     d20:	02a787a3          	sb	a0,47(a5)
     d24:	02a78823          	sb	a0,48(a5)
     d28:	02a788a3          	sb	a0,49(a5)
     d2c:	02a78923          	sb	a0,50(a5)
     d30:	03378793          	addi	a5,a5,51
     d34:	aedff06f          	j	820 <main+0x268>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d38:	b0002773          	csrr	a4,mcycle
     d3c:	91818f93          	addi	t6,gp,-1768 # 80000118 <window_buffer>
     d40:	02e12023          	sw	a4,32(sp)
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     d44:	01bf8e93          	addi	t4,t6,27
     d48:	a7018593          	addi	a1,gp,-1424 # 80000270 <activation_buffer>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d4c:	00000613          	li	a2,0
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     d50:	03000f13          	li	t5,48
     d54:	fe5e8793          	addi	a5,t4,-27
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d58:	00058713          	mv	a4,a1
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     d5c:	00774683          	lbu	a3,7(a4)
     d60:	00074383          	lbu	t2,0(a4)
     d64:	00174283          	lbu	t0,1(a4)
     d68:	00274e03          	lbu	t3,2(a4)
     d6c:	00374303          	lbu	t1,3(a4)
     d70:	00474883          	lbu	a7,4(a4)
     d74:	00574803          	lbu	a6,5(a4)
     d78:	00674503          	lbu	a0,6(a4)
     d7c:	00778023          	sb	t2,0(a5)
     d80:	005780a3          	sb	t0,1(a5)
     d84:	01c78123          	sb	t3,2(a5)
     d88:	006781a3          	sb	t1,3(a5)
     d8c:	01178223          	sb	a7,4(a5)
     d90:	010782a3          	sb	a6,5(a5)
     d94:	00a78323          	sb	a0,6(a5)
     d98:	00d783a3          	sb	a3,7(a5)
     d9c:	00874683          	lbu	a3,8(a4)
            destination += FILTER * INPUTS;
     da0:	00978793          	addi	a5,a5,9
        for (uint32_t row = 0; row < FILTER; ++row) {
     da4:	03370713          	addi	a4,a4,51
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     da8:	fed78fa3          	sb	a3,-1(a5)
        for (uint32_t row = 0; row < FILTER; ++row) {
     dac:	fbd798e3          	bne	a5,t4,d5c <main+0x7a4>
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     db0:	00660613          	addi	a2,a2,6
     db4:	01b78e93          	addi	t4,a5,27
     db8:	00658593          	addi	a1,a1,6
     dbc:	f9e61ce3          	bne	a2,t5,d54 <main+0x79c>
    const uint32_t *words_in = expanded ? window_buffer.words : activation_buffer.words;
     dc0:	000f8993          	mv	s3,t6
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     dc4:	03600613          	li	a2,54
     dc8:	abdff06f          	j	884 <main+0x2cc>
                    neorv32_uart0_puts("DF_FULL_ERROR,TIMEOUT\n");
     dcc:	000025b7          	lui	a1,0x2
     dd0:	f7458593          	addi	a1,a1,-140 # 1f74 <__fini_array_end>
     dd4:	fff50537          	lui	a0,0xfff50
     dd8:	33d000ef          	jal	1914 <neorv32_uart_puts>
                    neorv32_gpio_port_set(UINT32_C(0x80000000));
     ddc:	80000537          	lui	a0,0x80000
     de0:	0f8000ef          	jal	ed8 <neorv32_gpio_port_set>
                    return 1;
     de4:	00100513          	li	a0,1
}
     de8:	13c12083          	lw	ra,316(sp)
     dec:	13812403          	lw	s0,312(sp)
     df0:	13412483          	lw	s1,308(sp)
     df4:	13012903          	lw	s2,304(sp)
     df8:	12c12983          	lw	s3,300(sp)
     dfc:	12812a03          	lw	s4,296(sp)
     e00:	12412a83          	lw	s5,292(sp)
     e04:	12012b03          	lw	s6,288(sp)
     e08:	11c12b83          	lw	s7,284(sp)
     e0c:	11812c03          	lw	s8,280(sp)
     e10:	11412c83          	lw	s9,276(sp)
     e14:	11012d03          	lw	s10,272(sp)
     e18:	10c12d83          	lw	s11,268(sp)
     e1c:	14010113          	addi	sp,sp,320
     e20:	00008067          	ret
    for (uint32_t layout = 0; layout < 2; ++layout) {
     e24:	000a8493          	mv	s1,s5
     e28:	d69ff06f          	j	b90 <main+0x5d8>

00000e2c <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e2c:	000027b7          	lui	a5,0x2
     e30:	03c78793          	addi	a5,a5,60 # 203c <__neorv32_ram_size+0x3c>
     e34:	0047a683          	lw	a3,4(a5)
     e38:	0087a703          	lw	a4,8(a5)
     e3c:	0007a803          	lw	a6,0(a5)
     e40:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     e44:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e48:	00d12823          	sw	a3,16(sp)
     e4c:	00e12a23          	sw	a4,20(sp)
     e50:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     e54:	00012e23          	sw	zero,28(sp)
     e58:	02012023          	sw	zero,32(sp)
     e5c:	02012223          	sw	zero,36(sp)
     e60:	02012423          	sw	zero,40(sp)
     e64:	02012623          	sw	zero,44(sp)
     e68:	02012823          	sw	zero,48(sp)
     e6c:	02012a23          	sw	zero,52(sp)
     e70:	02012c23          	sw	zero,56(sp)
     e74:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e78:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     e7c:	ffe60693          	addi	a3,a2,-2
     e80:	00e00793          	li	a5,14
     e84:	03f10713          	addi	a4,sp,63
     e88:	04d7e263          	bltu	a5,a3,ecc <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     e8c:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     e90:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     e94:	00058693          	mv	a3,a1
    num /= base;
     e98:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     e9c:	00f107b3          	add	a5,sp,a5
     ea0:	00c7c783          	lbu	a5,12(a5)
     ea4:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     ea8:	fec6f2e3          	bgeu	a3,a2,e8c <neorv32_aux_itoa+0x60>
     eac:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     eb0:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     eb4:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     eb8:	00070663          	beqz	a4,ec4 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     ebc:	00e50023          	sb	a4,0(a0) # 80000000 <copy_sink>
      buffer++;
     ec0:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     ec4:	04010713          	addi	a4,sp,64
     ec8:	fef714e3          	bne	a4,a5,eb0 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     ecc:	00050023          	sb	zero,0(a0)
}
     ed0:	04010113          	addi	sp,sp,64
     ed4:	00008067          	ret

00000ed8 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
     ed8:	fffc07b7          	lui	a5,0xfffc0
     edc:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
     ee0:	00008067          	ret

00000ee4 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     ee4:	34011073          	csrw	mscratch,sp
     ee8:	f8010113          	addi	sp,sp,-128
     eec:	00112223          	sw	ra,4(sp)
     ef0:	340110f3          	csrrw	ra,mscratch,sp
     ef4:	00112423          	sw	ra,8(sp)
     ef8:	00312623          	sw	gp,12(sp)
     efc:	00412823          	sw	tp,16(sp)
     f00:	00512a23          	sw	t0,20(sp)
     f04:	00612c23          	sw	t1,24(sp)
     f08:	00712e23          	sw	t2,28(sp)
     f0c:	02812023          	sw	s0,32(sp)
     f10:	02912223          	sw	s1,36(sp)
     f14:	02a12423          	sw	a0,40(sp)
     f18:	02b12623          	sw	a1,44(sp)
     f1c:	02c12823          	sw	a2,48(sp)
     f20:	02d12a23          	sw	a3,52(sp)
     f24:	02e12c23          	sw	a4,56(sp)
     f28:	02f12e23          	sw	a5,60(sp)
     f2c:	05012023          	sw	a6,64(sp)
     f30:	05112223          	sw	a7,68(sp)
     f34:	05212423          	sw	s2,72(sp)
     f38:	05312623          	sw	s3,76(sp)
     f3c:	05412823          	sw	s4,80(sp)
     f40:	05512a23          	sw	s5,84(sp)
     f44:	05612c23          	sw	s6,88(sp)
     f48:	05712e23          	sw	s7,92(sp)
     f4c:	07812023          	sw	s8,96(sp)
     f50:	07912223          	sw	s9,100(sp)
     f54:	07a12423          	sw	s10,104(sp)
     f58:	07b12623          	sw	s11,108(sp)
     f5c:	07c12823          	sw	t3,112(sp)
     f60:	07d12a23          	sw	t4,116(sp)
     f64:	07e12c23          	sw	t5,120(sp)
     f68:	07f12e23          	sw	t6,124(sp)
     f6c:	34202573          	csrr	a0,mcause
     f70:	01855593          	srli	a1,a0,0x18
     f74:	01f57613          	andi	a2,a0,31
     f78:	00261613          	slli	a2,a2,0x2
     f7c:	00b60633          	add	a2,a2,a1
     f80:	b0c18513          	addi	a0,gp,-1268 # 8000030c <__neorv32_rte_vector_lut>
     f84:	00a60633          	add	a2,a2,a0
     f88:	00062603          	lw	a2,0(a2)
     f8c:	000600e7          	jalr	a2
     f90:	34202573          	csrr	a0,mcause
     f94:	00054c63          	bltz	a0,fac <__neorv32_rte_core+0xc8>
     f98:	00100593          	li	a1,1
     f9c:	00b50863          	beq	a0,a1,fac <__neorv32_rte_core+0xc8>
     fa0:	341025f3          	csrr	a1,mepc
     fa4:	00458513          	addi	a0,a1,4
     fa8:	34151073          	csrw	mepc,a0
     fac:	00412083          	lw	ra,4(sp)
     fb0:	00c12183          	lw	gp,12(sp)
     fb4:	01012203          	lw	tp,16(sp)
     fb8:	01412283          	lw	t0,20(sp)
     fbc:	01812303          	lw	t1,24(sp)
     fc0:	01c12383          	lw	t2,28(sp)
     fc4:	02012403          	lw	s0,32(sp)
     fc8:	02412483          	lw	s1,36(sp)
     fcc:	02812503          	lw	a0,40(sp)
     fd0:	02c12583          	lw	a1,44(sp)
     fd4:	03012603          	lw	a2,48(sp)
     fd8:	03412683          	lw	a3,52(sp)
     fdc:	03812703          	lw	a4,56(sp)
     fe0:	03c12783          	lw	a5,60(sp)
     fe4:	04012803          	lw	a6,64(sp)
     fe8:	04412883          	lw	a7,68(sp)
     fec:	04812903          	lw	s2,72(sp)
     ff0:	04c12983          	lw	s3,76(sp)
     ff4:	05012a03          	lw	s4,80(sp)
     ff8:	05412a83          	lw	s5,84(sp)
     ffc:	05812b03          	lw	s6,88(sp)
    1000:	05c12b83          	lw	s7,92(sp)
    1004:	06012c03          	lw	s8,96(sp)
    1008:	06412c83          	lw	s9,100(sp)
    100c:	06812d03          	lw	s10,104(sp)
    1010:	06c12d83          	lw	s11,108(sp)
    1014:	07012e03          	lw	t3,112(sp)
    1018:	07412e83          	lw	t4,116(sp)
    101c:	07812f03          	lw	t5,120(sp)
    1020:	07c12f83          	lw	t6,124(sp)
    1024:	00812103          	lw	sp,8(sp)
    1028:	30200073          	mret

0000102c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    102c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1030:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1034:	02112e23          	sw	ra,60(sp)
    1038:	02812c23          	sw	s0,56(sp)
    103c:	02912a23          	sw	s1,52(sp)
    1040:	03212823          	sw	s2,48(sp)
    1044:	03312623          	sw	s3,44(sp)
    1048:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    104c:	7ec000ef          	jal	1838 <neorv32_uart_available>
    1050:	0c051463          	bnez	a0,1118 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1054:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1058:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    105c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1060:	08078e63          	beqz	a5,10fc <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1064:	7d4000ef          	jal	1838 <neorv32_uart_available>
    1068:	0c051263          	bnez	a0,112c <__neorv32_rte_panic+0x100>
    106c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1070:	00b7d713          	srli	a4,a5,0xb
    1074:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1078:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    107c:	04070263          	beqz	a4,10c0 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1080:	7b8000ef          	jal	1838 <neorv32_uart_available>
    1084:	0a051e63          	bnez	a0,1140 <__neorv32_rte_panic+0x114>
    1088:	34202973          	csrr	s2,mcause
  switch (cause) {
    108c:	00b00793          	li	a5,11
    1090:	0527fa63          	bgeu	a5,s2,10e4 <__neorv32_rte_panic+0xb8>
    1094:	800007b7          	lui	a5,0x80000
    1098:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    109c:	00f907b3          	add	a5,s2,a5
    10a0:	01c00713          	li	a4,28
    10a4:	0af76863          	bltu	a4,a5,1154 <__neorv32_rte_panic+0x128>
    10a8:	00002737          	lui	a4,0x2
    10ac:	00279793          	slli	a5,a5,0x2
    10b0:	4a070713          	addi	a4,a4,1184 # 24a0 <vww_filters+0xd8>
    10b4:	00e787b3          	add	a5,a5,a4
    10b8:	0007a783          	lw	a5,0(a5)
    10bc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10c0:	778000ef          	jal	1838 <neorv32_uart_available>
    10c4:	fc0502e3          	beqz	a0,1088 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    10c8:	000025b7          	lui	a1,0x2
    10cc:	08058593          	addi	a1,a1,128 # 2080 <__neorv32_ram_size+0x80>
    10d0:	fff50537          	lui	a0,0xfff50
    10d4:	041000ef          	jal	1914 <neorv32_uart_puts>
    10d8:	34202973          	csrr	s2,mcause
  switch (cause) {
    10dc:	00b00793          	li	a5,11
    10e0:	fb27eae3          	bltu	a5,s2,1094 <__neorv32_rte_panic+0x68>
    10e4:	00002737          	lui	a4,0x2
    10e8:	51470713          	addi	a4,a4,1300 # 2514 <vww_filters+0x14c>
    10ec:	00291793          	slli	a5,s2,0x2
    10f0:	00e787b3          	add	a5,a5,a4
    10f4:	0007a783          	lw	a5,0(a5)
    10f8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10fc:	73c000ef          	jal	1838 <neorv32_uart_available>
    1100:	f60506e3          	beqz	a0,106c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1104:	000025b7          	lui	a1,0x2
    1108:	07458593          	addi	a1,a1,116 # 2074 <__neorv32_ram_size+0x74>
    110c:	fff50537          	lui	a0,0xfff50
    1110:	005000ef          	jal	1914 <neorv32_uart_puts>
    1114:	f59ff06f          	j	106c <__neorv32_rte_panic+0x40>
    1118:	000025b7          	lui	a1,0x2
    111c:	05058593          	addi	a1,a1,80 # 2050 <__neorv32_ram_size+0x50>
    1120:	fff50537          	lui	a0,0xfff50
    1124:	7f0000ef          	jal	1914 <neorv32_uart_puts>
    1128:	f2dff06f          	j	1054 <__neorv32_rte_panic+0x28>
    112c:	000025b7          	lui	a1,0x2
    1130:	06c58593          	addi	a1,a1,108 # 206c <__neorv32_ram_size+0x6c>
    1134:	fff50537          	lui	a0,0xfff50
    1138:	7dc000ef          	jal	1914 <neorv32_uart_puts>
    113c:	f31ff06f          	j	106c <__neorv32_rte_panic+0x40>
    1140:	000025b7          	lui	a1,0x2
    1144:	07c58593          	addi	a1,a1,124 # 207c <__neorv32_ram_size+0x7c>
    1148:	fff50537          	lui	a0,0xfff50
    114c:	7c8000ef          	jal	1914 <neorv32_uart_puts>
    1150:	f39ff06f          	j	1088 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1154:	fff50537          	lui	a0,0xfff50
    1158:	6e0000ef          	jal	1838 <neorv32_uart_available>
    115c:	62051a63          	bnez	a0,1790 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    1160:	00002437          	lui	s0,0x2
    1164:	36040413          	addi	s0,s0,864 # 2360 <__neorv32_ram_size+0x360>
    1168:	00042583          	lw	a1,0(s0)
    116c:	00442603          	lw	a2,4(s0)
    1170:	00842683          	lw	a3,8(s0)
    1174:	00c42703          	lw	a4,12(s0)
    1178:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    117c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1180:	00b12623          	sw	a1,12(sp)
    1184:	00c12823          	sw	a2,16(sp)
    1188:	00d12a23          	sw	a3,20(sp)
    118c:	00e12c23          	sw	a4,24(sp)
    1190:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1194:	6a4000ef          	jal	1838 <neorv32_uart_available>
    1198:	50051a63          	bnez	a0,16ac <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    119c:	00100993          	li	s3,1
    11a0:	0480006f          	j	11e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11a4:	fff50537          	lui	a0,0xfff50
    11a8:	00002437          	lui	s0,0x2
    11ac:	68c000ef          	jal	1838 <neorv32_uart_available>
    11b0:	36040413          	addi	s0,s0,864 # 2360 <__neorv32_ram_size+0x360>
    11b4:	fe0504e3          	beqz	a0,119c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    11b8:	000025b7          	lui	a1,0x2
    11bc:	0b458593          	addi	a1,a1,180 # 20b4 <__neorv32_ram_size+0xb4>
    11c0:	fff50537          	lui	a0,0xfff50
    11c4:	750000ef          	jal	1914 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    11c8:	00100993          	li	s3,1
    11cc:	01c0006f          	j	11e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11d0:	fff50537          	lui	a0,0xfff50
    11d4:	664000ef          	jal	1838 <neorv32_uart_available>
    11d8:	5e051063          	bnez	a0,17b8 <__neorv32_rte_panic_halt+0x4a8>
    11dc:	00002437          	lui	s0,0x2
    11e0:	36040413          	addi	s0,s0,864 # 2360 <__neorv32_ram_size+0x360>
  uint32_t fatal = 0;
    11e4:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11e8:	fff50537          	lui	a0,0xfff50
    11ec:	64c000ef          	jal	1838 <neorv32_uart_available>
    11f0:	56051263          	bnez	a0,1754 <__neorv32_rte_panic_halt+0x444>
    11f4:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    11f8:	00042583          	lw	a1,0(s0)
    11fc:	00442603          	lw	a2,4(s0)
    1200:	00842683          	lw	a3,8(s0)
    1204:	00c42703          	lw	a4,12(s0)
    1208:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    120c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1210:	00b12623          	sw	a1,12(sp)
    1214:	00c12823          	sw	a2,16(sp)
    1218:	00d12a23          	sw	a3,20(sp)
    121c:	00e12c23          	sw	a4,24(sp)
    1220:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1224:	614000ef          	jal	1838 <neorv32_uart_available>
    1228:	4e051063          	bnez	a0,1708 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    122c:	fff50537          	lui	a0,0xfff50
    1230:	608000ef          	jal	1838 <neorv32_uart_available>
    1234:	4c051063          	bnez	a0,16f4 <__neorv32_rte_panic_halt+0x3e4>
    1238:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    123c:	00042583          	lw	a1,0(s0)
    1240:	00442603          	lw	a2,4(s0)
    1244:	00842683          	lw	a3,8(s0)
    1248:	00c42703          	lw	a4,12(s0)
    124c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1250:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1254:	00b12623          	sw	a1,12(sp)
    1258:	00c12823          	sw	a2,16(sp)
    125c:	00d12a23          	sw	a3,20(sp)
    1260:	00e12c23          	sw	a4,24(sp)
    1264:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1268:	5d0000ef          	jal	1838 <neorv32_uart_available>
    126c:	02051c63          	bnez	a0,12a4 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1270:	06094c63          	bltz	s2,12e8 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1274:	08099863          	bnez	s3,1304 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1278:	fff50537          	lui	a0,0xfff50
    127c:	5bc000ef          	jal	1838 <neorv32_uart_available>
    1280:	0a051263          	bnez	a0,1324 <__neorv32_rte_panic_halt+0x14>
}
    1284:	03c12083          	lw	ra,60(sp)
    1288:	03812403          	lw	s0,56(sp)
    128c:	03412483          	lw	s1,52(sp)
    1290:	03012903          	lw	s2,48(sp)
    1294:	02c12983          	lw	s3,44(sp)
    1298:	02812a03          	lw	s4,40(sp)
    129c:	04010113          	addi	sp,sp,64
    12a0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    12a4:	03000593          	li	a1,48
    12a8:	fff50537          	lui	a0,0xfff50
    12ac:	654000ef          	jal	1900 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    12b0:	07800593          	li	a1,120
    12b4:	fff50537          	lui	a0,0xfff50
    12b8:	648000ef          	jal	1900 <neorv32_uart_putc>
    12bc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    12c0:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12c4:	0084d7b3          	srl	a5,s1,s0
    12c8:	00f7f793          	andi	a5,a5,15
    12cc:	00f107b3          	add	a5,sp,a5
    12d0:	00c7c583          	lbu	a1,12(a5)
    12d4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    12d8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12dc:	624000ef          	jal	1900 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    12e0:	ff4412e3          	bne	s0,s4,12c4 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    12e4:	f80958e3          	bgez	s2,1274 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e8:	fff50537          	lui	a0,0xfff50
    12ec:	54c000ef          	jal	1838 <neorv32_uart_available>
    12f0:	48051663          	bnez	a0,177c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    12f4:	00100793          	li	a5,1
    12f8:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    12fc:	3047b073          	csrc	mie,a5
  if (fatal) {
    1300:	f6098ce3          	beqz	s3,1278 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1304:	fff50537          	lui	a0,0xfff50
    1308:	530000ef          	jal	1838 <neorv32_uart_available>
    130c:	44051e63          	bnez	a0,1768 <__neorv32_rte_panic_halt+0x458>

00001310 <__neorv32_rte_panic_halt>:
    asm volatile (
    1310:	10500073          	wfi
    1314:	ffdff06f          	j	1310 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1318:	fff50537          	lui	a0,0xfff50
    131c:	51c000ef          	jal	1838 <neorv32_uart_available>
    1320:	f60502e3          	beqz	a0,1284 <__neorv32_rte_panic+0x258>
}
    1324:	03812403          	lw	s0,56(sp)
    1328:	03c12083          	lw	ra,60(sp)
    132c:	03412483          	lw	s1,52(sp)
    1330:	03012903          	lw	s2,48(sp)
    1334:	02c12983          	lw	s3,44(sp)
    1338:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    133c:	000025b7          	lui	a1,0x2
    1340:	34458593          	addi	a1,a1,836 # 2344 <__neorv32_ram_size+0x344>
    1344:	fff50537          	lui	a0,0xfff50
}
    1348:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    134c:	5c80006f          	j	1914 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1350:	fff50537          	lui	a0,0xfff50
    1354:	4e4000ef          	jal	1838 <neorv32_uart_available>
    1358:	44051663          	bnez	a0,17a4 <__neorv32_rte_panic_halt+0x494>
    135c:	00002437          	lui	s0,0x2
    1360:	36040413          	addi	s0,s0,864 # 2360 <__neorv32_ram_size+0x360>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1364:	00090993          	mv	s3,s2
    1368:	e81ff06f          	j	11e8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    136c:	fff50537          	lui	a0,0xfff50
    1370:	4c8000ef          	jal	1838 <neorv32_uart_available>
    1374:	e60504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1378:	000025b7          	lui	a1,0x2
    137c:	11858593          	addi	a1,a1,280 # 2118 <__neorv32_ram_size+0x118>
    1380:	fff50537          	lui	a0,0xfff50
    1384:	590000ef          	jal	1914 <neorv32_uart_puts>
    1388:	e55ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    138c:	fff50537          	lui	a0,0xfff50
    1390:	4a8000ef          	jal	1838 <neorv32_uart_available>
    1394:	e40504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1398:	000025b7          	lui	a1,0x2
    139c:	0ec58593          	addi	a1,a1,236 # 20ec <__neorv32_ram_size+0xec>
    13a0:	fff50537          	lui	a0,0xfff50
    13a4:	570000ef          	jal	1914 <neorv32_uart_puts>
    13a8:	e35ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13ac:	fff50537          	lui	a0,0xfff50
    13b0:	488000ef          	jal	1838 <neorv32_uart_available>
    13b4:	e20504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13b8:	000025b7          	lui	a1,0x2
    13bc:	10458593          	addi	a1,a1,260 # 2104 <__neorv32_ram_size+0x104>
    13c0:	fff50537          	lui	a0,0xfff50
    13c4:	550000ef          	jal	1914 <neorv32_uart_puts>
    13c8:	e15ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13cc:	fff50537          	lui	a0,0xfff50
    13d0:	468000ef          	jal	1838 <neorv32_uart_available>
    13d4:	e00504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13d8:	000025b7          	lui	a1,0x2
    13dc:	0d458593          	addi	a1,a1,212 # 20d4 <__neorv32_ram_size+0xd4>
    13e0:	fff50537          	lui	a0,0xfff50
    13e4:	530000ef          	jal	1914 <neorv32_uart_puts>
    13e8:	df5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13ec:	fff50537          	lui	a0,0xfff50
    13f0:	448000ef          	jal	1838 <neorv32_uart_available>
    13f4:	de0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13f8:	000025b7          	lui	a1,0x2
    13fc:	14858593          	addi	a1,a1,328 # 2148 <__neorv32_ram_size+0x148>
    1400:	fff50537          	lui	a0,0xfff50
    1404:	510000ef          	jal	1914 <neorv32_uart_puts>
    1408:	dd5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    140c:	fff50537          	lui	a0,0xfff50
    1410:	428000ef          	jal	1838 <neorv32_uart_available>
    1414:	dc0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1418:	000025b7          	lui	a1,0x2
    141c:	16858593          	addi	a1,a1,360 # 2168 <__neorv32_ram_size+0x168>
    1420:	fff50537          	lui	a0,0xfff50
    1424:	4f0000ef          	jal	1914 <neorv32_uart_puts>
    1428:	db5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    142c:	fff50537          	lui	a0,0xfff50
    1430:	408000ef          	jal	1838 <neorv32_uart_available>
    1434:	da0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1438:	000025b7          	lui	a1,0x2
    143c:	13458593          	addi	a1,a1,308 # 2134 <__neorv32_ram_size+0x134>
    1440:	fff50537          	lui	a0,0xfff50
    1444:	4d0000ef          	jal	1914 <neorv32_uart_puts>
    1448:	d95ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    144c:	fff50537          	lui	a0,0xfff50
    1450:	3e8000ef          	jal	1838 <neorv32_uart_available>
    1454:	d80504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1458:	000025b7          	lui	a1,0x2
    145c:	1b458593          	addi	a1,a1,436 # 21b4 <__neorv32_ram_size+0x1b4>
    1460:	fff50537          	lui	a0,0xfff50
    1464:	4b0000ef          	jal	1914 <neorv32_uart_puts>
    1468:	d75ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    146c:	fff50537          	lui	a0,0xfff50
    1470:	3c8000ef          	jal	1838 <neorv32_uart_available>
    1474:	d60504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1478:	000025b7          	lui	a1,0x2
    147c:	1a058593          	addi	a1,a1,416 # 21a0 <__neorv32_ram_size+0x1a0>
    1480:	fff50537          	lui	a0,0xfff50
    1484:	490000ef          	jal	1914 <neorv32_uart_puts>
    1488:	d55ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    148c:	fff50537          	lui	a0,0xfff50
    1490:	3a8000ef          	jal	1838 <neorv32_uart_available>
    1494:	d40504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1498:	000025b7          	lui	a1,0x2
    149c:	2c858593          	addi	a1,a1,712 # 22c8 <__neorv32_ram_size+0x2c8>
    14a0:	fff50537          	lui	a0,0xfff50
    14a4:	470000ef          	jal	1914 <neorv32_uart_puts>
    14a8:	d35ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ac:	fff50537          	lui	a0,0xfff50
    14b0:	388000ef          	jal	1838 <neorv32_uart_available>
    14b4:	d20504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14b8:	000025b7          	lui	a1,0x2
    14bc:	1f058593          	addi	a1,a1,496 # 21f0 <__neorv32_ram_size+0x1f0>
    14c0:	fff50537          	lui	a0,0xfff50
    14c4:	450000ef          	jal	1914 <neorv32_uart_puts>
    14c8:	d15ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14cc:	fff50537          	lui	a0,0xfff50
    14d0:	368000ef          	jal	1838 <neorv32_uart_available>
    14d4:	d00504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14d8:	000025b7          	lui	a1,0x2
    14dc:	2b858593          	addi	a1,a1,696 # 22b8 <__neorv32_ram_size+0x2b8>
    14e0:	fff50537          	lui	a0,0xfff50
    14e4:	430000ef          	jal	1914 <neorv32_uart_puts>
    14e8:	cf5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ec:	fff50537          	lui	a0,0xfff50
    14f0:	348000ef          	jal	1838 <neorv32_uart_available>
    14f4:	ce0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14f8:	000025b7          	lui	a1,0x2
    14fc:	1e058593          	addi	a1,a1,480 # 21e0 <__neorv32_ram_size+0x1e0>
    1500:	fff50537          	lui	a0,0xfff50
    1504:	410000ef          	jal	1914 <neorv32_uart_puts>
    1508:	cd5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    150c:	fff50537          	lui	a0,0xfff50
    1510:	328000ef          	jal	1838 <neorv32_uart_available>
    1514:	cc0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1518:	000025b7          	lui	a1,0x2
    151c:	1cc58593          	addi	a1,a1,460 # 21cc <__neorv32_ram_size+0x1cc>
    1520:	fff50537          	lui	a0,0xfff50
    1524:	3f0000ef          	jal	1914 <neorv32_uart_puts>
    1528:	cb5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    152c:	fff50537          	lui	a0,0xfff50
    1530:	308000ef          	jal	1838 <neorv32_uart_available>
    1534:	ca0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1538:	000025b7          	lui	a1,0x2
    153c:	2a458593          	addi	a1,a1,676 # 22a4 <__neorv32_ram_size+0x2a4>
    1540:	fff50537          	lui	a0,0xfff50
    1544:	3d0000ef          	jal	1914 <neorv32_uart_puts>
    1548:	c95ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    154c:	fff50537          	lui	a0,0xfff50
    1550:	2e8000ef          	jal	1838 <neorv32_uart_available>
    1554:	c80504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1558:	000025b7          	lui	a1,0x2
    155c:	29458593          	addi	a1,a1,660 # 2294 <__neorv32_ram_size+0x294>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	3b0000ef          	jal	1914 <neorv32_uart_puts>
    1568:	c75ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    156c:	fff50537          	lui	a0,0xfff50
    1570:	2c8000ef          	jal	1838 <neorv32_uart_available>
    1574:	c60504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1578:	000025b7          	lui	a1,0x2
    157c:	28458593          	addi	a1,a1,644 # 2284 <__neorv32_ram_size+0x284>
    1580:	fff50537          	lui	a0,0xfff50
    1584:	390000ef          	jal	1914 <neorv32_uart_puts>
    1588:	c55ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    158c:	fff50537          	lui	a0,0xfff50
    1590:	2a8000ef          	jal	1838 <neorv32_uart_available>
    1594:	c40504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1598:	000025b7          	lui	a1,0x2
    159c:	27458593          	addi	a1,a1,628 # 2274 <__neorv32_ram_size+0x274>
    15a0:	fff50537          	lui	a0,0xfff50
    15a4:	370000ef          	jal	1914 <neorv32_uart_puts>
    15a8:	c35ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ac:	fff50537          	lui	a0,0xfff50
    15b0:	288000ef          	jal	1838 <neorv32_uart_available>
    15b4:	c20504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15b8:	000025b7          	lui	a1,0x2
    15bc:	26458593          	addi	a1,a1,612 # 2264 <__neorv32_ram_size+0x264>
    15c0:	fff50537          	lui	a0,0xfff50
    15c4:	350000ef          	jal	1914 <neorv32_uart_puts>
    15c8:	c15ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15cc:	fff50537          	lui	a0,0xfff50
    15d0:	268000ef          	jal	1838 <neorv32_uart_available>
    15d4:	c00504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15d8:	000025b7          	lui	a1,0x2
    15dc:	25458593          	addi	a1,a1,596 # 2254 <__neorv32_ram_size+0x254>
    15e0:	fff50537          	lui	a0,0xfff50
    15e4:	330000ef          	jal	1914 <neorv32_uart_puts>
    15e8:	bf5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ec:	fff50537          	lui	a0,0xfff50
    15f0:	248000ef          	jal	1838 <neorv32_uart_available>
    15f4:	be0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15f8:	000025b7          	lui	a1,0x2
    15fc:	24458593          	addi	a1,a1,580 # 2244 <__neorv32_ram_size+0x244>
    1600:	fff50537          	lui	a0,0xfff50
    1604:	310000ef          	jal	1914 <neorv32_uart_puts>
    1608:	bd5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    160c:	fff50537          	lui	a0,0xfff50
    1610:	228000ef          	jal	1838 <neorv32_uart_available>
    1614:	bc0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1618:	000025b7          	lui	a1,0x2
    161c:	23458593          	addi	a1,a1,564 # 2234 <__neorv32_ram_size+0x234>
    1620:	fff50537          	lui	a0,0xfff50
    1624:	2f0000ef          	jal	1914 <neorv32_uart_puts>
    1628:	bb5ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    162c:	fff50537          	lui	a0,0xfff50
    1630:	208000ef          	jal	1838 <neorv32_uart_available>
    1634:	ba0504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1638:	000025b7          	lui	a1,0x2
    163c:	22058593          	addi	a1,a1,544 # 2220 <__neorv32_ram_size+0x220>
    1640:	fff50537          	lui	a0,0xfff50
    1644:	2d0000ef          	jal	1914 <neorv32_uart_puts>
    1648:	b95ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    164c:	fff50537          	lui	a0,0xfff50
    1650:	1e8000ef          	jal	1838 <neorv32_uart_available>
    1654:	b80504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1658:	000025b7          	lui	a1,0x2
    165c:	21058593          	addi	a1,a1,528 # 2210 <__neorv32_ram_size+0x210>
    1660:	fff50537          	lui	a0,0xfff50
    1664:	2b0000ef          	jal	1914 <neorv32_uart_puts>
    1668:	b75ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    166c:	fff50537          	lui	a0,0xfff50
    1670:	1c8000ef          	jal	1838 <neorv32_uart_available>
    1674:	b60504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1678:	000025b7          	lui	a1,0x2
    167c:	20058593          	addi	a1,a1,512 # 2200 <__neorv32_ram_size+0x200>
    1680:	fff50537          	lui	a0,0xfff50
    1684:	290000ef          	jal	1914 <neorv32_uart_puts>
    1688:	b55ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    168c:	fff50537          	lui	a0,0xfff50
    1690:	1a8000ef          	jal	1838 <neorv32_uart_available>
    1694:	b40504e3          	beqz	a0,11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1698:	000025b7          	lui	a1,0x2
    169c:	18858593          	addi	a1,a1,392 # 2188 <__neorv32_ram_size+0x188>
    16a0:	fff50537          	lui	a0,0xfff50
    16a4:	270000ef          	jal	1914 <neorv32_uart_puts>
    16a8:	b35ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    16ac:	03000593          	li	a1,48
    16b0:	fff50537          	lui	a0,0xfff50
    16b4:	24c000ef          	jal	1900 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    16b8:	07800593          	li	a1,120
    16bc:	fff50537          	lui	a0,0xfff50
    16c0:	240000ef          	jal	1900 <neorv32_uart_putc>
    16c4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    16c8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16cc:	009957b3          	srl	a5,s2,s1
    16d0:	00f7f793          	andi	a5,a5,15
    16d4:	00f107b3          	add	a5,sp,a5
    16d8:	00c7c583          	lbu	a1,12(a5)
    16dc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    16e0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16e4:	21c000ef          	jal	1900 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    16e8:	ff3492e3          	bne	s1,s3,16cc <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16ec:	00100993          	li	s3,1
    16f0:	af9ff06f          	j	11e8 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    16f4:	000025b7          	lui	a1,0x2
    16f8:	2f458593          	addi	a1,a1,756 # 22f4 <__neorv32_ram_size+0x2f4>
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	214000ef          	jal	1914 <neorv32_uart_puts>
    1704:	b35ff06f          	j	1238 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1708:	03000593          	li	a1,48
    170c:	fff50537          	lui	a0,0xfff50
    1710:	03512223          	sw	s5,36(sp)
    1714:	1ec000ef          	jal	1900 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1718:	07800593          	li	a1,120
    171c:	fff50537          	lui	a0,0xfff50
    1720:	1e0000ef          	jal	1900 <neorv32_uart_putc>
    1724:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1728:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    172c:	009a57b3          	srl	a5,s4,s1
    1730:	00f7f793          	andi	a5,a5,15
    1734:	00f107b3          	add	a5,sp,a5
    1738:	00c7c583          	lbu	a1,12(a5)
    173c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1740:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1744:	1bc000ef          	jal	1900 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1748:	ff5492e3          	bne	s1,s5,172c <__neorv32_rte_panic_halt+0x41c>
    174c:	02412a83          	lw	s5,36(sp)
    1750:	addff06f          	j	122c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1754:	000025b7          	lui	a1,0x2
    1758:	2ec58593          	addi	a1,a1,748 # 22ec <__neorv32_ram_size+0x2ec>
    175c:	fff50537          	lui	a0,0xfff50
    1760:	1b4000ef          	jal	1914 <neorv32_uart_puts>
    1764:	a91ff06f          	j	11f4 <__neorv32_rte_panic+0x1c8>
    1768:	000025b7          	lui	a1,0x2
    176c:	31458593          	addi	a1,a1,788 # 2314 <__neorv32_ram_size+0x314>
    1770:	fff50537          	lui	a0,0xfff50
    1774:	1a0000ef          	jal	1914 <neorv32_uart_puts>
    1778:	b99ff06f          	j	1310 <__neorv32_rte_panic_halt>
    177c:	000025b7          	lui	a1,0x2
    1780:	2fc58593          	addi	a1,a1,764 # 22fc <__neorv32_ram_size+0x2fc>
    1784:	fff50537          	lui	a0,0xfff50
    1788:	18c000ef          	jal	1914 <neorv32_uart_puts>
    178c:	b69ff06f          	j	12f4 <__neorv32_rte_panic+0x2c8>
    1790:	000025b7          	lui	a1,0x2
    1794:	2d858593          	addi	a1,a1,728 # 22d8 <__neorv32_ram_size+0x2d8>
    1798:	fff50537          	lui	a0,0xfff50
    179c:	178000ef          	jal	1914 <neorv32_uart_puts>
    17a0:	9c1ff06f          	j	1160 <__neorv32_rte_panic+0x134>
    17a4:	000025b7          	lui	a1,0x2
    17a8:	08458593          	addi	a1,a1,132 # 2084 <__neorv32_ram_size+0x84>
    17ac:	fff50537          	lui	a0,0xfff50
    17b0:	164000ef          	jal	1914 <neorv32_uart_puts>
    17b4:	ba9ff06f          	j	135c <__neorv32_rte_panic_halt+0x4c>
    17b8:	000025b7          	lui	a1,0x2
    17bc:	0a058593          	addi	a1,a1,160 # 20a0 <__neorv32_ram_size+0xa0>
    17c0:	fff50537          	lui	a0,0xfff50
    17c4:	150000ef          	jal	1914 <neorv32_uart_puts>
    17c8:	a15ff06f          	j	11dc <__neorv32_rte_panic+0x1b0>

000017cc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    17cc:	000027b7          	lui	a5,0x2
    17d0:	80078793          	addi	a5,a5,-2048 # 1800 <neorv32_rte_setup+0x34>
    17d4:	30079073          	csrw	mstatus,a5
    17d8:	00000793          	li	a5,0
    17dc:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    17e0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    17e4:	02079e63          	bnez	a5,1820 <neorv32_rte_setup+0x54>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17e8:	000015b7          	lui	a1,0x1
    17ec:	02c58593          	addi	a1,a1,44 # 102c <__neorv32_rte_panic>
    17f0:	b0c18613          	addi	a2,gp,-1268 # 8000030c <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    17f4:	00000713          	li	a4,0
    17f8:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17fc:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1800:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1804:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1808:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    180c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1810:	00f607b3          	add	a5,a2,a5
    1814:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1818:	00170713          	addi	a4,a4,1
    181c:	fea710e3          	bne	a4,a0,17fc <neorv32_rte_setup+0x30>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1820:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1824:	000017b7          	lui	a5,0x1
    1828:	ee478793          	addi	a5,a5,-284 # ee4 <__neorv32_rte_core>
    182c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1830:	30579073          	csrw	mtvec,a5
}
    1834:	00008067          	ret

00001838 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1838:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    183c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1840:	02e50463          	beq	a0,a4,1868 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1844:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1848:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    184c:	00e78463          	beq	a5,a4,1854 <neorv32_uart_available+0x1c>
  }
}
    1850:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1854:	fffe07b7          	lui	a5,0xfffe0
    1858:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    185c:	020007b7          	lui	a5,0x2000
    1860:	00f57533          	and	a0,a0,a5
}
    1864:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1868:	fffe07b7          	lui	a5,0xfffe0
    186c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1870:	000207b7          	lui	a5,0x20
    1874:	00f57533          	and	a0,a0,a5
    1878:	00008067          	ret

0000187c <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    187c:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1880:	fffe07b7          	lui	a5,0xfffe0
    1884:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1888:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    188c:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1890:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1894:	3ff00593          	li	a1,1023
    1898:	00f5ea63          	bltu	a1,a5,18ac <neorv32_uart_setup+0x30>
    189c:	0300006f          	j	18cc <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    18a0:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    18a4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    18a8:	00f5fe63          	bgeu	a1,a5,18c4 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    18ac:	ffe68713          	addi	a4,a3,-2
    18b0:	ffd77713          	andi	a4,a4,-3
    18b4:	fe0706e3          	beqz	a4,18a0 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    18b8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    18bc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    18c0:	fef5e6e3          	bltu	a1,a5,18ac <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    18c4:	00369693          	slli	a3,a3,0x3
    18c8:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18cc:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18d0:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18d4:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18d8:	3ff7f793          	andi	a5,a5,1023
    18dc:	00d66633          	or	a2,a2,a3
    18e0:	00679793          	slli	a5,a5,0x6
    18e4:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18e8:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    18ec:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18f0:	00d50463          	beq	a0,a3,18f8 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18f4:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    18f8:	00e52023          	sw	a4,0(a0)
}
    18fc:	00008067          	ret

00001900 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1900:	00052783          	lw	a5,0(a0)
    1904:	00c79713          	slli	a4,a5,0xc
    1908:	fe075ce3          	bgez	a4,1900 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    190c:	00b52223          	sw	a1,4(a0)
}
    1910:	00008067          	ret

00001914 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1914:	0005c683          	lbu	a3,0(a1)
    1918:	02068863          	beqz	a3,1948 <neorv32_uart_puts+0x34>
    191c:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1920:	00d00813          	li	a6,13
    if (c == '\n') {
    1924:	00a00593          	li	a1,10
    1928:	02b68263          	beq	a3,a1,194c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    192c:	00052783          	lw	a5,0(a0)
    1930:	00c79713          	slli	a4,a5,0xc
    1934:	fe075ce3          	bgez	a4,192c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1938:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    193c:	00064683          	lbu	a3,0(a2)
    1940:	00160613          	addi	a2,a2,1
    1944:	fe0692e3          	bnez	a3,1928 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1948:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    194c:	00052783          	lw	a5,0(a0)
    1950:	00c79713          	slli	a4,a5,0xc
    1954:	fe075ce3          	bgez	a4,194c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1958:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    195c:	fd1ff06f          	j	192c <neorv32_uart_puts+0x18>

00001960 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1960:	fa010113          	addi	sp,sp,-96
    1964:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1968:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    196c:	00012e23          	sw	zero,28(sp)
    1970:	02012023          	sw	zero,32(sp)
    1974:	02012223          	sw	zero,36(sp)
    1978:	02012423          	sw	zero,40(sp)
    197c:	02012623          	sw	zero,44(sp)
    1980:	02012823          	sw	zero,48(sp)
    1984:	02012a23          	sw	zero,52(sp)
    1988:	02012c23          	sw	zero,56(sp)
    198c:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1990:	0a070e63          	beqz	a4,1a4c <neorv32_uart_vprintf+0xec>
    1994:	05212823          	sw	s2,80(sp)
    1998:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    199c:	00002937          	lui	s2,0x2
      switch (c) {
    19a0:	000029b7          	lui	s3,0x2
    19a4:	04812c23          	sw	s0,88(sp)
    19a8:	04912a23          	sw	s1,84(sp)
    19ac:	05412423          	sw	s4,72(sp)
    19b0:	00060813          	mv	a6,a2
    19b4:	05512223          	sw	s5,68(sp)
    19b8:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    19bc:	59d90913          	addi	s2,s2,1437 # 259d <_ctype_+0x1>
      switch (c) {
    19c0:	54498993          	addi	s3,s3,1348 # 2544 <vww_filters+0x17c>
  while ((c = *format++)) {
    19c4:	00158613          	addi	a2,a1,1
    if (c == '%') {
    19c8:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    19cc:	00a00a13          	li	s4,10
    if (c == '%') {
    19d0:	0c971063          	bne	a4,s1,1a90 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    19d4:	0015c783          	lbu	a5,1(a1)
    19d8:	00100693          	li	a3,1
    19dc:	00258a93          	addi	s5,a1,2
    19e0:	01278733          	add	a4,a5,s2
    19e4:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    19e8:	00377713          	andi	a4,a4,3
    19ec:	0cd70063          	beq	a4,a3,1aac <neorv32_uart_vprintf+0x14c>
      switch (c) {
    19f0:	02978063          	beq	a5,s1,1a10 <neorv32_uart_vprintf+0xb0>
    19f4:	f9d78713          	addi	a4,a5,-99
    19f8:	01500693          	li	a3,21
    19fc:	04e6ee63          	bltu	a3,a4,1a58 <neorv32_uart_vprintf+0xf8>
    1a00:	00271713          	slli	a4,a4,0x2
    1a04:	01370733          	add	a4,a4,s3
    1a08:	00072703          	lw	a4,0(a4)
    1a0c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a10:	00042783          	lw	a5,0(s0)
    1a14:	00c79713          	slli	a4,a5,0xc
    1a18:	fe075ce3          	bgez	a4,1a10 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a1c:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1a20:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a24:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1a28:	0005c703          	lbu	a4,0(a1)
    1a2c:	00158613          	addi	a2,a1,1
    1a30:	fa0710e3          	bnez	a4,19d0 <neorv32_uart_vprintf+0x70>
    1a34:	05812403          	lw	s0,88(sp)
    1a38:	05412483          	lw	s1,84(sp)
    1a3c:	05012903          	lw	s2,80(sp)
    1a40:	04c12983          	lw	s3,76(sp)
    1a44:	04812a03          	lw	s4,72(sp)
    1a48:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1a4c:	05c12083          	lw	ra,92(sp)
    1a50:	06010113          	addi	sp,sp,96
    1a54:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a58:	00042703          	lw	a4,0(s0)
    1a5c:	00c71693          	slli	a3,a4,0xc
    1a60:	fe06dce3          	bgez	a3,1a58 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a64:	02500713          	li	a4,37
    1a68:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a6c:	00042703          	lw	a4,0(s0)
    1a70:	00c71693          	slli	a3,a4,0xc
    1a74:	fe06dce3          	bgez	a3,1a6c <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a78:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1a7c:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1a80:	0005c703          	lbu	a4,0(a1)
    1a84:	00158613          	addi	a2,a1,1
    1a88:	fa0706e3          	beqz	a4,1a34 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1a8c:	f49704e3          	beq	a4,s1,19d4 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1a90:	25470263          	beq	a4,s4,1cd4 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a94:	00042783          	lw	a5,0(s0)
    1a98:	00c79693          	slli	a3,a5,0xc
    1a9c:	fe06dce3          	bgez	a3,1a94 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1aa0:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1aa4:	00060593          	mv	a1,a2
    1aa8:	fd9ff06f          	j	1a80 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1aac:	02078793          	addi	a5,a5,32
      switch (c) {
    1ab0:	0ff7f793          	zext.b	a5,a5
    1ab4:	f3dff06f          	j	19f0 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1ab8:	00082583          	lw	a1,0(a6)
    1abc:	00480893          	addi	a7,a6,4
    1ac0:	01000613          	li	a2,16
    1ac4:	01c10513          	addi	a0,sp,28
    1ac8:	01112623          	sw	a7,12(sp)
    1acc:	b60ff0ef          	jal	e2c <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1ad0:	01c10513          	addi	a0,sp,28
    1ad4:	414000ef          	jal	1ee8 <strlen>
          while (i--) { // add leading zeros
    1ad8:	00800793          	li	a5,8
    1adc:	00c12883          	lw	a7,12(sp)
    1ae0:	02f50663          	beq	a0,a5,1b0c <neorv32_uart_vprintf+0x1ac>
    1ae4:	00700693          	li	a3,7
    1ae8:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1aec:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1af0:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1af4:	00042783          	lw	a5,0(s0)
    1af8:	00c79713          	slli	a4,a5,0xc
    1afc:	fe075ce3          	bgez	a4,1af4 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b00:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1b04:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1b08:	fec696e3          	bne	a3,a2,1af4 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1b0c:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b10:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1b14:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1b18:	f60684e3          	beqz	a3,1a80 <neorv32_uart_vprintf+0x120>
    1b1c:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1b20:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b24:	00d00513          	li	a0,13
    if (c == '\n') {
    1b28:	02b68663          	beq	a3,a1,1b54 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b2c:	00042783          	lw	a5,0(s0)
    1b30:	00c79713          	slli	a4,a5,0xc
    1b34:	fe075ce3          	bgez	a4,1b2c <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1b38:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b3c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1b40:	fff64683          	lbu	a3,-1(a2)
    1b44:	fe0692e3          	bnez	a3,1b28 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b48:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1b4c:	000a8593          	mv	a1,s5
    1b50:	f31ff06f          	j	1a80 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b54:	00042783          	lw	a5,0(s0)
    1b58:	00c79713          	slli	a4,a5,0xc
    1b5c:	fe075ce3          	bgez	a4,1b54 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b60:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b64:	fc9ff06f          	j	1b2c <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1b68:	00082583          	lw	a1,0(a6)
    1b6c:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1b70:	1605ce63          	bltz	a1,1cec <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1b74:	00a00613          	li	a2,10
    1b78:	01c10513          	addi	a0,sp,28
    1b7c:	01112623          	sw	a7,12(sp)
    1b80:	aacff0ef          	jal	e2c <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1b84:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1b88:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1b8c:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1b90:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1b94:	ee0686e3          	beqz	a3,1a80 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1b98:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1b9c:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ba0:	00d00513          	li	a0,13
    if (c == '\n') {
    1ba4:	02b68263          	beq	a3,a1,1bc8 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ba8:	00042783          	lw	a5,0(s0)
    1bac:	00c79713          	slli	a4,a5,0xc
    1bb0:	fe075ce3          	bgez	a4,1ba8 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1bb4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bb8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1bbc:	fff64683          	lbu	a3,-1(a2)
    1bc0:	f80684e3          	beqz	a3,1b48 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1bc4:	feb692e3          	bne	a3,a1,1ba8 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bc8:	00042783          	lw	a5,0(s0)
    1bcc:	00c79713          	slli	a4,a5,0xc
    1bd0:	fe075ce3          	bgez	a4,1bc8 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bd4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bd8:	fd1ff06f          	j	1ba8 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1bdc:	00082683          	lw	a3,0(a6)
    1be0:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1be4:	00042783          	lw	a5,0(s0)
    1be8:	00c79713          	slli	a4,a5,0xc
    1bec:	fe075ce3          	bgez	a4,1be4 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bf0:	0ff6f793          	zext.b	a5,a3
    1bf4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1bf8:	000a8593          	mv	a1,s5
          break;
    1bfc:	e85ff06f          	j	1a80 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1c00:	00082583          	lw	a1,0(a6)
    1c04:	00480893          	addi	a7,a6,4
    1c08:	00a00613          	li	a2,10
    1c0c:	01c10513          	addi	a0,sp,28
    1c10:	01112623          	sw	a7,12(sp)
    1c14:	a18ff0ef          	jal	e2c <neorv32_aux_itoa>
    1c18:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1c1c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1c20:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1c24:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c28:	e4068ce3          	beqz	a3,1a80 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1c2c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1c30:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c34:	00d00513          	li	a0,13
    if (c == '\n') {
    1c38:	02b68263          	beq	a3,a1,1c5c <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c3c:	00042783          	lw	a5,0(s0)
    1c40:	00c79713          	slli	a4,a5,0xc
    1c44:	fe075ce3          	bgez	a4,1c3c <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1c48:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c4c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c50:	fff64683          	lbu	a3,-1(a2)
    1c54:	ee068ae3          	beqz	a3,1b48 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1c58:	feb692e3          	bne	a3,a1,1c3c <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c5c:	00042783          	lw	a5,0(s0)
    1c60:	00c79713          	slli	a4,a5,0xc
    1c64:	fe075ce3          	bgez	a4,1c5c <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c68:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c6c:	fd1ff06f          	j	1c3c <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1c70:	00082783          	lw	a5,0(a6)
    1c74:	00480513          	addi	a0,a6,4
    1c78:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1c7c:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1c80:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1c84:	de068ee3          	beqz	a3,1a80 <neorv32_uart_vprintf+0x120>
    1c88:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1c8c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c90:	00d00813          	li	a6,13
    if (c == '\n') {
    1c94:	02b68663          	beq	a3,a1,1cc0 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c98:	00042783          	lw	a5,0(s0)
    1c9c:	00c79713          	slli	a4,a5,0xc
    1ca0:	fe075ce3          	bgez	a4,1c98 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ca4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ca8:	00064683          	lbu	a3,0(a2)
    1cac:	00160613          	addi	a2,a2,1
    1cb0:	fe0692e3          	bnez	a3,1c94 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1cb4:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1cb8:	000a8593          	mv	a1,s5
    1cbc:	dc5ff06f          	j	1a80 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cc0:	00042783          	lw	a5,0(s0)
    1cc4:	00c79713          	slli	a4,a5,0xc
    1cc8:	fe075ce3          	bgez	a4,1cc0 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ccc:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd0:	fc9ff06f          	j	1c98 <neorv32_uart_vprintf+0x338>
    1cd4:	00042783          	lw	a5,0(s0)
    1cd8:	00c79693          	slli	a3,a5,0xc
    1cdc:	fe06dce3          	bgez	a3,1cd4 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ce0:	00d00793          	li	a5,13
    1ce4:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ce8:	dadff06f          	j	1a94 <neorv32_uart_vprintf+0x134>
            n = -n;
    1cec:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cf0:	00042783          	lw	a5,0(s0)
    1cf4:	00c79713          	slli	a4,a5,0xc
    1cf8:	fe075ce3          	bgez	a4,1cf0 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cfc:	02d00793          	li	a5,45
    1d00:	00f42223          	sw	a5,4(s0)
    1d04:	e71ff06f          	j	1b74 <neorv32_uart_vprintf+0x214>

00001d08 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d08:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1d0c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d10:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d14:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d18:	00112e23          	sw	ra,28(sp)
    1d1c:	02d12623          	sw	a3,44(sp)
    1d20:	02e12823          	sw	a4,48(sp)
    1d24:	02f12a23          	sw	a5,52(sp)
    1d28:	03012c23          	sw	a6,56(sp)
    1d2c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1d30:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d34:	c2dff0ef          	jal	1960 <neorv32_uart_vprintf>
  va_end(args);
}
    1d38:	01c12083          	lw	ra,28(sp)
    1d3c:	04010113          	addi	sp,sp,64
    1d40:	00008067          	ret

00001d44 <memset>:
    1d44:	01f00793          	li	a5,31
    1d48:	00050693          	mv	a3,a0
    1d4c:	10c7f463          	bgeu	a5,a2,1e54 <memset+0x110>
    1d50:	0036f713          	andi	a4,a3,3
    1d54:	02070663          	beqz	a4,1d80 <memset+0x3c>
    1d58:	00000297          	auipc	t0,0x0
    1d5c:	00271313          	slli	t1,a4,0x2
    1d60:	006282b3          	add	t0,t0,t1
    1d64:	00008313          	mv	t1,ra
    1d68:	17c280e7          	jalr	380(t0) # 1ed4 <memset+0x190>
    1d6c:	00030093          	mv	ra,t1
    1d70:	ffc70713          	addi	a4,a4,-4
    1d74:	00e60633          	add	a2,a2,a4
    1d78:	40e686b3          	sub	a3,a3,a4
    1d7c:	0cc7fc63          	bgeu	a5,a2,1e54 <memset+0x110>
    1d80:	00059463          	bnez	a1,1d88 <memset+0x44>
    1d84:	0180006f          	j	1d9c <memset+0x58>
    1d88:	0ff5f593          	zext.b	a1,a1
    1d8c:	00859293          	slli	t0,a1,0x8
    1d90:	0055e5b3          	or	a1,a1,t0
    1d94:	01059293          	slli	t0,a1,0x10
    1d98:	0055e5b3          	or	a1,a1,t0
    1d9c:	ffc67293          	andi	t0,a2,-4
    1da0:	00568333          	add	t1,a3,t0
    1da4:	07c2f293          	andi	t0,t0,124
    1da8:	00028e63          	beqz	t0,1dc4 <memset+0x80>
    1dac:	405002b3          	neg	t0,t0
    1db0:	08028293          	addi	t0,t0,128
    1db4:	405686b3          	sub	a3,a3,t0
    1db8:	00000397          	auipc	t2,0x0
    1dbc:	005383b3          	add	t2,t2,t0
    1dc0:	00c38067          	jr	12(t2) # 1dc4 <memset+0x80>
    1dc4:	00b6a023          	sw	a1,0(a3)
    1dc8:	00b6a223          	sw	a1,4(a3)
    1dcc:	00b6a423          	sw	a1,8(a3)
    1dd0:	00b6a623          	sw	a1,12(a3)
    1dd4:	00b6a823          	sw	a1,16(a3)
    1dd8:	00b6aa23          	sw	a1,20(a3)
    1ddc:	00b6ac23          	sw	a1,24(a3)
    1de0:	00b6ae23          	sw	a1,28(a3)
    1de4:	02b6a023          	sw	a1,32(a3)
    1de8:	02b6a223          	sw	a1,36(a3)
    1dec:	02b6a423          	sw	a1,40(a3)
    1df0:	02b6a623          	sw	a1,44(a3)
    1df4:	02b6a823          	sw	a1,48(a3)
    1df8:	02b6aa23          	sw	a1,52(a3)
    1dfc:	02b6ac23          	sw	a1,56(a3)
    1e00:	02b6ae23          	sw	a1,60(a3)
    1e04:	04b6a023          	sw	a1,64(a3)
    1e08:	04b6a223          	sw	a1,68(a3)
    1e0c:	04b6a423          	sw	a1,72(a3)
    1e10:	04b6a623          	sw	a1,76(a3)
    1e14:	04b6a823          	sw	a1,80(a3)
    1e18:	04b6aa23          	sw	a1,84(a3)
    1e1c:	04b6ac23          	sw	a1,88(a3)
    1e20:	04b6ae23          	sw	a1,92(a3)
    1e24:	06b6a023          	sw	a1,96(a3)
    1e28:	06b6a223          	sw	a1,100(a3)
    1e2c:	06b6a423          	sw	a1,104(a3)
    1e30:	06b6a623          	sw	a1,108(a3)
    1e34:	06b6a823          	sw	a1,112(a3)
    1e38:	06b6aa23          	sw	a1,116(a3)
    1e3c:	06b6ac23          	sw	a1,120(a3)
    1e40:	06b6ae23          	sw	a1,124(a3)
    1e44:	08068693          	addi	a3,a3,128
    1e48:	f666eee3          	bltu	a3,t1,1dc4 <memset+0x80>
    1e4c:	00367613          	andi	a2,a2,3
    1e50:	08060a63          	beqz	a2,1ee4 <memset+0x1a0>
    1e54:	00000297          	auipc	t0,0x0
    1e58:	40c78633          	sub	a2,a5,a2
    1e5c:	00261613          	slli	a2,a2,0x2
    1e60:	00c282b3          	add	t0,t0,a2
    1e64:	01428067          	jr	20(t0) # 1e68 <memset+0x124>
    1e68:	00b68f23          	sb	a1,30(a3)
    1e6c:	00b68ea3          	sb	a1,29(a3)
    1e70:	00b68e23          	sb	a1,28(a3)
    1e74:	00b68da3          	sb	a1,27(a3)
    1e78:	00b68d23          	sb	a1,26(a3)
    1e7c:	00b68ca3          	sb	a1,25(a3)
    1e80:	00b68c23          	sb	a1,24(a3)
    1e84:	00b68ba3          	sb	a1,23(a3)
    1e88:	00b68b23          	sb	a1,22(a3)
    1e8c:	00b68aa3          	sb	a1,21(a3)
    1e90:	00b68a23          	sb	a1,20(a3)
    1e94:	00b689a3          	sb	a1,19(a3)
    1e98:	00b68923          	sb	a1,18(a3)
    1e9c:	00b688a3          	sb	a1,17(a3)
    1ea0:	00b68823          	sb	a1,16(a3)
    1ea4:	00b687a3          	sb	a1,15(a3)
    1ea8:	00b68723          	sb	a1,14(a3)
    1eac:	00b686a3          	sb	a1,13(a3)
    1eb0:	00b68623          	sb	a1,12(a3)
    1eb4:	00b685a3          	sb	a1,11(a3)
    1eb8:	00b68523          	sb	a1,10(a3)
    1ebc:	00b684a3          	sb	a1,9(a3)
    1ec0:	00b68423          	sb	a1,8(a3)
    1ec4:	00b683a3          	sb	a1,7(a3)
    1ec8:	00b68323          	sb	a1,6(a3)
    1ecc:	00b682a3          	sb	a1,5(a3)
    1ed0:	00b68223          	sb	a1,4(a3)
    1ed4:	00b681a3          	sb	a1,3(a3)
    1ed8:	00b68123          	sb	a1,2(a3)
    1edc:	00b680a3          	sb	a1,1(a3)
    1ee0:	00b68023          	sb	a1,0(a3)
    1ee4:	00008067          	ret

00001ee8 <strlen>:
    1ee8:	00357793          	andi	a5,a0,3
    1eec:	00050713          	mv	a4,a0
    1ef0:	04079c63          	bnez	a5,1f48 <strlen+0x60>
    1ef4:	7f7f86b7          	lui	a3,0x7f7f8
    1ef8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    1efc:	fff00593          	li	a1,-1
    1f00:	00072603          	lw	a2,0(a4)
    1f04:	00470713          	addi	a4,a4,4
    1f08:	00d677b3          	and	a5,a2,a3
    1f0c:	00d787b3          	add	a5,a5,a3
    1f10:	00c7e7b3          	or	a5,a5,a2
    1f14:	00d7e7b3          	or	a5,a5,a3
    1f18:	feb784e3          	beq	a5,a1,1f00 <strlen+0x18>
    1f1c:	ffc74683          	lbu	a3,-4(a4)
    1f20:	40a707b3          	sub	a5,a4,a0
    1f24:	04068463          	beqz	a3,1f6c <strlen+0x84>
    1f28:	ffd74683          	lbu	a3,-3(a4)
    1f2c:	02068c63          	beqz	a3,1f64 <strlen+0x7c>
    1f30:	ffe74503          	lbu	a0,-2(a4)
    1f34:	00a03533          	snez	a0,a0
    1f38:	00f50533          	add	a0,a0,a5
    1f3c:	ffe50513          	addi	a0,a0,-2
    1f40:	00008067          	ret
    1f44:	fa0688e3          	beqz	a3,1ef4 <strlen+0xc>
    1f48:	00074783          	lbu	a5,0(a4)
    1f4c:	00170713          	addi	a4,a4,1
    1f50:	00377693          	andi	a3,a4,3
    1f54:	fe0798e3          	bnez	a5,1f44 <strlen+0x5c>
    1f58:	40a70733          	sub	a4,a4,a0
    1f5c:	fff70513          	addi	a0,a4,-1
    1f60:	00008067          	ret
    1f64:	ffd78513          	addi	a0,a5,-3
    1f68:	00008067          	ret
    1f6c:	ffc78513          	addi	a0,a5,-4
    1f70:	00008067          	ret
