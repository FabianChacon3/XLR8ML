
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x480>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	6e438393          	addi	t2,t2,1764 # 2718 <__crt0_copy_data_src_begin>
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
     124:	ec440413          	addi	s0,s0,-316 # 1fe4 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	ebc48493          	addi	s1,s1,-324 # 1fe4 <__fini_array_end>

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
     184:	e6440413          	addi	s0,s0,-412 # 1fe4 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	e5c48493          	addi	s1,s1,-420 # 1fe4 <__fini_array_end>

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
        for (uint32_t channel = 0; channel < OUTPUTS; ++channel)
            reference[pixel * OUTPUTS + channel] = sums[channel];
    }
}

static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
     1e0:	fe010113          	addi	sp,sp,-32
     1e4:	9d018313          	addi	t1,gp,-1584 # 800001d0 <expected_int8>
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
        const uint32_t channel = i % OUTPUTS;
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     1e8:	00030593          	mv	a1,t1
static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
     1ec:	01412623          	sw	s4,12(sp)
        const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     1f0:	00100f93          	li	t6,1
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     1f4:	00002f37          	lui	t5,0x2
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     1f8:	00002eb7          	lui	t4,0x2
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     1fc:	00002e37          	lui	t3,0x2
     200:	4648ea37          	lui	s4,0x4648e
     204:	000027b7          	lui	a5,0x2
static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
     208:	00812e23          	sw	s0,28(sp)
     20c:	00912c23          	sw	s1,24(sp)
     210:	01312823          	sw	s3,16(sp)
     214:	01212a23          	sw	s2,20(sp)
     218:	01512423          	sw	s5,8(sp)
     21c:	01612223          	sw	s6,4(sp)
     220:	02030313          	addi	t1,t1,32
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     224:	40bf8433          	sub	s0,t6,a1
     228:	ac818513          	addi	a0,gp,-1336 # 800002c8 <reference>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     22c:	679a0a13          	addi	s4,s4,1657 # 4648e679 <__neorv32_rom_size+0x4648a679>
     230:	0ee78793          	addi	a5,a5,238 # 20ee <__neorv32_ram_size+0xee>
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     234:	418f0f13          	addi	t5,t5,1048 # 2418 <vww_conv3x3_bias>
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     238:	3f8e8e93          	addi	t4,t4,1016 # 23f8 <vww_conv3x3_multipliers>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     23c:	710e0e13          	addi	t3,t3,1808 # 2710 <vww_conv3x3_shifts>
     240:	00700993          	li	s3,7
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
     254:	0008a783          	lw	a5,0(a7)
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     258:	00092a03          	lw	s4,0(s2)
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     25c:	00064983          	lbu	s3,0(a2)
     260:	00080593          	mv	a1,a6
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     264:	00052703          	lw	a4,0(a0)
        const uint32_t mask = (UINT32_C(1) << shift) - 1U;
     268:	013f9ab3          	sll	s5,t6,s3
     26c:	fffa8a93          	addi	s5,s5,-1
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     270:	00e787b3          	add	a5,a5,a4
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     274:	034786b3          	mul	a3,a5,s4
        const uint32_t threshold = (mask >> 1) + (high < 0);
     278:	001ad713          	srli	a4,s5,0x1
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     27c:	00b40633          	add	a2,s0,a1
        const uint32_t channel = i % OUTPUTS;
     280:	00367613          	andi	a2,a2,3
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     284:	00261913          	slli	s2,a2,0x2
     288:	012f08b3          	add	a7,t5,s2
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     28c:	00158813          	addi	a6,a1,1
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     290:	03479b33          	mulh	s6,a5,s4
        output[i] = quantized < VWW_CONV3X3_OUTPUT_ZERO ? VWW_CONV3X3_OUTPUT_ZERO :
     294:	f8000a13          	li	s4,-128
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     298:	012e8933          	add	s2,t4,s2
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     29c:	007687b3          	add	a5,a3,t2
     2a0:	00d7b6b3          	sltu	a3,a5,a3
     2a4:	01f7d793          	srli	a5,a5,0x1f
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     2a8:	00ce0633          	add	a2,t3,a2
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     2ac:	00450513          	addi	a0,a0,4
        const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
     2b0:	016686b3          	add	a3,a3,s6
     2b4:	00169693          	slli	a3,a3,0x1
     2b8:	00f687b3          	add	a5,a3,a5
        const uint32_t threshold = (mask >> 1) + (high < 0);
     2bc:	01f7d693          	srli	a3,a5,0x1f
        const int32_t quantized = (high >> shift) + (((uint32_t)high & mask) > threshold)
     2c0:	00fafab3          	and	s5,s5,a5
        const uint32_t threshold = (mask >> 1) + (high < 0);
     2c4:	00d70733          	add	a4,a4,a3
        const int32_t quantized = (high >> shift) + (((uint32_t)high & mask) > threshold)
     2c8:	4137d7b3          	sra	a5,a5,s3
     2cc:	01573733          	sltu	a4,a4,s5
     2d0:	00f707b3          	add	a5,a4,a5
     2d4:	014787b3          	add	a5,a5,s4
        output[i] = quantized < VWW_CONV3X3_OUTPUT_ZERO ? VWW_CONV3X3_OUTPUT_ZERO :
     2d8:	0057c863          	blt	a5,t0,2e8 <requantize_full_tile.constprop.0+0x108>
     2dc:	07f00a13          	li	s4,127
     2e0:	00f4c463          	blt	s1,a5,2e8 <requantize_full_tile.constprop.0+0x108>
     2e4:	00078a13          	mv	s4,a5
     2e8:	01458023          	sb	s4,0(a1)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     2ec:	f70314e3          	bne	t1,a6,254 <requantize_full_tile.constprop.0+0x74>
                    quantized > 127 ? 127 : (int8_t)quantized;
    }
}
     2f0:	01c12403          	lw	s0,28(sp)
     2f4:	01812483          	lw	s1,24(sp)
     2f8:	01412903          	lw	s2,20(sp)
     2fc:	01012983          	lw	s3,16(sp)
     300:	00c12a03          	lw	s4,12(sp)
     304:	00812a83          	lw	s5,8(sp)
     308:	00412b03          	lw	s6,4(sp)
     30c:	02010113          	addi	sp,sp,32
     310:	00008067          	ret

00000314 <convolve_full_tile.constprop.0>:
static __attribute__((noinline)) void convolve_full_tile(const int8_t *filter) {
     314:	fd010113          	addi	sp,sp,-48
     318:	01412e23          	sw	s4,28(sp)
     31c:	01612a23          	sw	s6,20(sp)
     320:	01712823          	sw	s7,16(sp)
     324:	00002b37          	lui	s6,0x2
     328:	01812623          	sw	s8,12(sp)
     32c:	01912423          	sw	s9,8(sp)
     330:	01a12223          	sw	s10,4(sp)
     334:	02812623          	sw	s0,44(sp)
     338:	02912423          	sw	s1,40(sp)
     33c:	03212223          	sw	s2,36(sp)
     340:	03312023          	sw	s3,32(sp)
     344:	01512c23          	sw	s5,24(sp)
     348:	01b12023          	sw	s11,0(sp)
     34c:	ac818a13          	addi	s4,gp,-1336 # 800002c8 <reference>
     350:	b4818b93          	addi	s7,gp,-1208 # 80000348 <activations>
     354:	4a4b0b13          	addi	s6,s6,1188 # 24a4 <vww_filters+0x6c>
     358:	00000c13          	li	s8,0
     35c:	00002d37          	lui	s10,0x2
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     360:	03000c93          	li	s9,48
static __attribute__((noinline)) void convolve_full_tile(const int8_t *filter) {
     364:	000b8593          	mv	a1,s7
        int32_t sums[OUTPUTS] = {0};
     368:	00000893          	li	a7,0
     36c:	00000813          	li	a6,0
     370:	00000713          	li	a4,0
     374:	00000313          	li	t1,0
        const int8_t *weight = filter;
     378:	438d0793          	addi	a5,s10,1080 # 2438 <vww_filters>
                const int32_t activation = lane[tap];
     37c:	00058d83          	lb	s11,0(a1)
                    sums[channel] += activation * *weight++;
     380:	00378683          	lb	a3,3(a5)
                const int32_t activation = lane[tap];
     384:	00158483          	lb	s1,1(a1)
                    sums[channel] += activation * *weight++;
     388:	00778e03          	lb	t3,7(a5)
                const int32_t activation = lane[tap];
     38c:	00258403          	lb	s0,2(a1)
                    sums[channel] += activation * *weight++;
     390:	00b78983          	lb	s3,11(a5)
                const int32_t activation = lane[tap];
     394:	00358383          	lb	t2,3(a1)
                    sums[channel] += activation * *weight++;
     398:	00f78603          	lb	a2,15(a5)
     39c:	03b686b3          	mul	a3,a3,s11
                const int32_t activation = lane[tap];
     3a0:	00458283          	lb	t0,4(a1)
                    sums[channel] += activation * *weight++;
     3a4:	01378503          	lb	a0,19(a5)
                const int32_t activation = lane[tap];
     3a8:	00558f83          	lb	t6,5(a1)
                    sums[channel] += activation * *weight++;
     3ac:	01778903          	lb	s2,23(a5)
                const int32_t activation = lane[tap];
     3b0:	00658f03          	lb	t5,6(a1)
                    sums[channel] += activation * *weight++;
     3b4:	01b78a83          	lb	s5,27(a5)
     3b8:	029e0e33          	mul	t3,t3,s1
                const int32_t activation = lane[tap];
     3bc:	00758e83          	lb	t4,7(a1)
                    sums[channel] += activation * *weight++;
     3c0:	02478793          	addi	a5,a5,36
     3c4:	011686b3          	add	a3,a3,a7
     3c8:	ffb78883          	lb	a7,-5(a5)
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
     3cc:	03358593          	addi	a1,a1,51
                    sums[channel] += activation * *weight++;
     3d0:	028989b3          	mul	s3,s3,s0
     3d4:	01c686b3          	add	a3,a3,t3
                const int32_t activation = lane[tap];
     3d8:	fd558e03          	lb	t3,-43(a1)
                    sums[channel] += activation * *weight++;
     3dc:	02760633          	mul	a2,a2,t2
     3e0:	013686b3          	add	a3,a3,s3
     3e4:	fdc78983          	lb	s3,-36(a5)
     3e8:	03b989b3          	mul	s3,s3,s11
     3ec:	00c686b3          	add	a3,a3,a2
     3f0:	fe078603          	lb	a2,-32(a5)
     3f4:	02960633          	mul	a2,a2,s1
     3f8:	00698333          	add	t1,s3,t1
     3fc:	fe478983          	lb	s3,-28(a5)
     400:	028989b3          	mul	s3,s3,s0
     404:	00c30633          	add	a2,t1,a2
     408:	fe878303          	lb	t1,-24(a5)
     40c:	02730333          	mul	t1,t1,t2
     410:	01360633          	add	a2,a2,s3
     414:	fec78983          	lb	s3,-20(a5)
     418:	02550533          	mul	a0,a0,t0
     41c:	00660633          	add	a2,a2,t1
     420:	ff078303          	lb	t1,-16(a5)
     424:	025989b3          	mul	s3,s3,t0
     428:	00a686b3          	add	a3,a3,a0
     42c:	ff478503          	lb	a0,-12(a5)
     430:	03f90933          	mul	s2,s2,t6
     434:	01360633          	add	a2,a2,s3
     438:	ff878983          	lb	s3,-8(a5)
     43c:	03f30333          	mul	t1,t1,t6
     440:	012686b3          	add	a3,a3,s2
     444:	ffc78903          	lb	s2,-4(a5)
     448:	03ea8ab3          	mul	s5,s5,t5
     44c:	00660633          	add	a2,a2,t1
     450:	fdd78303          	lb	t1,-35(a5)
     454:	03b30333          	mul	t1,t1,s11
     458:	015686b3          	add	a3,a3,s5
     45c:	fe178a83          	lb	s5,-31(a5)
     460:	029a8ab3          	mul	s5,s5,s1
     464:	00e30333          	add	t1,t1,a4
     468:	fe578703          	lb	a4,-27(a5)
     46c:	02870733          	mul	a4,a4,s0
     470:	01530ab3          	add	s5,t1,s5
     474:	fe978303          	lb	t1,-23(a5)
     478:	02730333          	mul	t1,t1,t2
     47c:	00ea8733          	add	a4,s5,a4
     480:	fed78a83          	lb	s5,-19(a5)
     484:	025a8ab3          	mul	s5,s5,t0
     488:	00670733          	add	a4,a4,t1
     48c:	ff178303          	lb	t1,-15(a5)
     490:	03f30333          	mul	t1,t1,t6
     494:	01570733          	add	a4,a4,s5
     498:	ff578a83          	lb	s5,-11(a5)
     49c:	03e50533          	mul	a0,a0,t5
     4a0:	00670333          	add	t1,a4,t1
     4a4:	fde78703          	lb	a4,-34(a5)
     4a8:	03b70733          	mul	a4,a4,s11
     4ac:	fe278d83          	lb	s11,-30(a5)
     4b0:	00a60533          	add	a0,a2,a0
     4b4:	fe678603          	lb	a2,-26(a5)
     4b8:	029d8db3          	mul	s11,s11,s1
     4bc:	fea78483          	lb	s1,-22(a5)
     4c0:	01070733          	add	a4,a4,a6
     4c4:	fee78803          	lb	a6,-18(a5)
     4c8:	02860633          	mul	a2,a2,s0
     4cc:	ff278403          	lb	s0,-14(a5)
     4d0:	01b70733          	add	a4,a4,s11
     4d4:	ff678d83          	lb	s11,-10(a5)
     4d8:	027484b3          	mul	s1,s1,t2
     4dc:	ff978383          	lb	t2,-7(a5)
     4e0:	00c70733          	add	a4,a4,a2
     4e4:	ffd78603          	lb	a2,-3(a5)
     4e8:	02580833          	mul	a6,a6,t0
     4ec:	ffa78283          	lb	t0,-6(a5)
     4f0:	00970733          	add	a4,a4,s1
     4f4:	ffe78483          	lb	s1,-2(a5)
     4f8:	03d383b3          	mul	t2,t2,t4
     4fc:	01070733          	add	a4,a4,a6
     500:	03ea8833          	mul	a6,s5,t5
     504:	03f40433          	mul	s0,s0,t6
     508:	fff78f83          	lb	t6,-1(a5)
     50c:	01030833          	add	a6,t1,a6
     510:	03ed8db3          	mul	s11,s11,t5
     514:	00870733          	add	a4,a4,s0
     518:	03d888b3          	mul	a7,a7,t4
     51c:	01b70733          	add	a4,a4,s11
     520:	03d989b3          	mul	s3,s3,t4
     524:	011688b3          	add	a7,a3,a7
     528:	03d282b3          	mul	t0,t0,t4
     52c:	00780eb3          	add	t4,a6,t2
     530:	01350533          	add	a0,a0,s3
     534:	03c90933          	mul	s2,s2,t3
     538:	005706b3          	add	a3,a4,t0
     53c:	03c60633          	mul	a2,a2,t3
     540:	01250333          	add	t1,a0,s2
     544:	03c48833          	mul	a6,s1,t3
     548:	00ce8733          	add	a4,t4,a2
     54c:	03cf8fb3          	mul	t6,t6,t3
     550:	01068833          	add	a6,a3,a6
     554:	011f88b3          	add	a7,t6,a7
        for (uint32_t dy = 0; dy < FILTER; ++dy) {
     558:	e36792e3          	bne	a5,s6,37c <convolve_full_tile.constprop.0+0x68>
            reference[pixel * OUTPUTS + channel] = sums[channel];
     55c:	006a2023          	sw	t1,0(s4)
     560:	00ea2223          	sw	a4,4(s4)
     564:	010a2423          	sw	a6,8(s4)
     568:	011a2623          	sw	a7,12(s4)
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     56c:	006c0c13          	addi	s8,s8,6
     570:	010a0a13          	addi	s4,s4,16
     574:	006b8b93          	addi	s7,s7,6
     578:	df9c16e3          	bne	s8,s9,364 <convolve_full_tile.constprop.0+0x50>
}
     57c:	02c12403          	lw	s0,44(sp)
     580:	02812483          	lw	s1,40(sp)
     584:	02412903          	lw	s2,36(sp)
     588:	02012983          	lw	s3,32(sp)
     58c:	01c12a03          	lw	s4,28(sp)
     590:	01812a83          	lw	s5,24(sp)
     594:	01412b03          	lw	s6,20(sp)
     598:	01012b83          	lw	s7,16(sp)
     59c:	00c12c03          	lw	s8,12(sp)
     5a0:	00812c83          	lw	s9,8(sp)
     5a4:	00412d03          	lw	s10,4(sp)
     5a8:	00012d83          	lw	s11,0(sp)
     5ac:	03010113          	addi	sp,sp,48
     5b0:	00008067          	ret

000005b4 <main>:
    neorv32_uart0_printf("DF_FULL_OUT,%u,", tile);
#endif
    neorv32_uart0_puts(line);
}

int main(void) {
     5b4:	ec010113          	addi	sp,sp,-320
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    const int8_t *filter = vww_filters[FILTER_GROUP];
    struct full_stats stats[2] = {{0}};
     5b8:	05800613          	li	a2,88
     5bc:	00000593          	li	a1,0
     5c0:	0a810513          	addi	a0,sp,168
int main(void) {
     5c4:	12112e23          	sw	ra,316(sp)
     5c8:	12812c23          	sw	s0,312(sp)
     5cc:	12912a23          	sw	s1,308(sp)
     5d0:	13212823          	sw	s2,304(sp)
     5d4:	13312623          	sw	s3,300(sp)
     5d8:	13412423          	sw	s4,296(sp)
     5dc:	13512223          	sw	s5,292(sp)
     5e0:	13612023          	sw	s6,288(sp)
     5e4:	11712e23          	sw	s7,284(sp)
     5e8:	11812c23          	sw	s8,280(sp)
     5ec:	11912a23          	sw	s9,276(sp)
     5f0:	11a12823          	sw	s10,272(sp)
     5f4:	11b12623          	sw	s11,268(sp)
    struct full_stats stats[2] = {{0}};
     5f8:	7bc010ef          	jal	1db4 <memset>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
#ifdef DF_PACKED_INT8
    uint32_t config_cycles = 0;
#endif
    neorv32_rte_setup();
     5fc:	240010ef          	jal	183c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     600:	000055b7          	lui	a1,0x5
     604:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     608:	00000613          	li	a2,0
     60c:	fff50537          	lui	a0,0xfff50
     610:	2dc010ef          	jal	18ec <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     614:	00100793          	li	a5,1
     618:	3207b073          	csrc	mcountinhibit,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     61c:	b0002af3          	csrr	s5,mcycle
    for (uint32_t i = 0; i < bytes; i += 4) {
     620:	000025b7          	lui	a1,0x2
     624:	43858593          	addi	a1,a1,1080 # 2438 <vww_filters>
     628:	f0000537          	lui	a0,0xf0000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     62c:	00058713          	mv	a4,a1
     630:	10050513          	addi	a0,a0,256 # f0000100 <__crt0_stack_top+0x6fffe100>
     634:	06c58593          	addi	a1,a1,108
     638:	40e50533          	sub	a0,a0,a4
     63c:	f00008b7          	lui	a7,0xf0000
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     640:	00174783          	lbu	a5,1(a4)
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     644:	00274603          	lbu	a2,2(a4)
        *destination++ = (uint32_t)(uint8_t)source[i] |
     648:	00074803          	lbu	a6,0(a4)
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     64c:	00374683          	lbu	a3,3(a4)
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     650:	00879793          	slli	a5,a5,0x8
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     654:	01061613          	slli	a2,a2,0x10
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     658:	00c7e7b3          	or	a5,a5,a2
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     65c:	01869693          	slli	a3,a3,0x18
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     660:	0107e7b3          	or	a5,a5,a6
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     664:	00d7e7b3          	or	a5,a5,a3
     668:	00e506b3          	add	a3,a0,a4
        *destination++ = (uint32_t)(uint8_t)source[i] |
     66c:	00f6a023          	sw	a5,0(a3)
    for (uint32_t i = 0; i < bytes; i += 4) {
     670:	00470713          	addi	a4,a4,4
     674:	fce596e3          	bne	a1,a4,640 <main+0x8c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     678:	b0002473          	csrr	s0,mcycle
     67c:	b0002bf3          	csrr	s7,mcycle
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     680:	00002737          	lui	a4,0x2
     684:	f00007b7          	lui	a5,0xf0000
     688:	0ee70713          	addi	a4,a4,238 # 20ee <__neorv32_ram_size+0xee>
     68c:	40e7a023          	sw	a4,1024(a5) # f0000400 <__crt0_stack_top+0x6fffe400>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     690:	4648e737          	lui	a4,0x4648e
     694:	f00007b7          	lui	a5,0xf0000
     698:	67970713          	addi	a4,a4,1657 # 4648e679 <__neorv32_rom_size+0x4648a679>
     69c:	44e7a023          	sw	a4,1088(a5) # f0000440 <__crt0_stack_top+0x6fffe440>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6a0:	f00007b7          	lui	a5,0xf0000
     6a4:	ff900713          	li	a4,-7
     6a8:	48e7a023          	sw	a4,1152(a5) # f0000480 <__crt0_stack_top+0x6fffe480>
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     6ac:	00003737          	lui	a4,0x3
     6b0:	f00007b7          	lui	a5,0xf0000
     6b4:	21270713          	addi	a4,a4,530 # 3212 <__crt0_copy_data_src_begin+0xafa>
     6b8:	40e7a223          	sw	a4,1028(a5) # f0000404 <__crt0_stack_top+0x6fffe404>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     6bc:	63c51737          	lui	a4,0x63c51
     6c0:	f00007b7          	lui	a5,0xf0000
     6c4:	31170713          	addi	a4,a4,785 # 63c51311 <__neorv32_rom_size+0x63c4d311>
     6c8:	44e7a223          	sw	a4,1092(a5) # f0000444 <__crt0_stack_top+0x6fffe444>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6cc:	ff800713          	li	a4,-8
     6d0:	f00007b7          	lui	a5,0xf0000
     6d4:	48e7a223          	sw	a4,1156(a5) # f0000484 <__crt0_stack_top+0x6fffe484>
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     6d8:	5f000693          	li	a3,1520
     6dc:	f00007b7          	lui	a5,0xf0000
     6e0:	40d7a423          	sw	a3,1032(a5) # f0000408 <__crt0_stack_top+0x6fffe408>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     6e4:	611b06b7          	lui	a3,0x611b0
     6e8:	f00007b7          	lui	a5,0xf0000
     6ec:	25168693          	addi	a3,a3,593 # 611b0251 <__neorv32_rom_size+0x611ac251>
     6f0:	44d7a423          	sw	a3,1096(a5) # f0000448 <__crt0_stack_top+0x6fffe448>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6f4:	f00007b7          	lui	a5,0xf0000
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     6f8:	000026b7          	lui	a3,0x2
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     6fc:	48e7a423          	sw	a4,1160(a5) # f0000488 <__crt0_stack_top+0x6fffe488>
        regs[0x400 / 4 + channel] = (uint32_t)vww_conv3x3_bias[FILTER_GROUP][channel];
     700:	19368693          	addi	a3,a3,403 # 2193 <__neorv32_ram_size+0x193>
     704:	f00007b7          	lui	a5,0xf0000
     708:	40d7a623          	sw	a3,1036(a5) # f000040c <__crt0_stack_top+0x6fffe40c>
        regs[0x440 / 4 + channel] = (uint32_t)vww_conv3x3_multipliers[FILTER_GROUP][channel];
     70c:	7524e6b7          	lui	a3,0x7524e
     710:	f00007b7          	lui	a5,0xf0000
     714:	8e768693          	addi	a3,a3,-1817 # 7524d8e7 <__neorv32_rom_size+0x752498e7>
     718:	44d7a623          	sw	a3,1100(a5) # f000044c <__crt0_stack_top+0x6fffe44c>
        regs[0x480 / 4 + channel] = (uint32_t)(-(int32_t)vww_conv3x3_shifts[FILTER_GROUP][channel]);
     71c:	f00007b7          	lui	a5,0xf0000
     720:	48e7a623          	sw	a4,1164(a5) # f000048c <__crt0_stack_top+0x6fffe48c>
    regs[0x4c0 / 4] = (uint32_t)(uint8_t)VWW_CONV3X3_OUTPUT_ZERO |
     724:	007f87b7          	lui	a5,0x7f8
     728:	08078793          	addi	a5,a5,128 # 7f8080 <__neorv32_rom_size+0x7f4080>
     72c:	4cf8a023          	sw	a5,1216(a7) # f00004c0 <__crt0_stack_top+0x6fffe4c0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     730:	b0002b73          	csrr	s6,mcycle
#ifdef DF_PACKED_INT8
    const uint32_t begin_config = cycle();
    configure_requantizer(regs);
    config_cycles = cycle() - begin_config;
#endif
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     734:	1c92d6b7          	lui	a3,0x1c92d
     738:	80000637          	lui	a2,0x80000
     73c:	ea068693          	addi	a3,a3,-352 # 1c92cea0 <__neorv32_rom_size+0x1c928ea0>
                    state *= UINT32_C(0x7feb352d);
     740:	7feb3a37          	lui	s4,0x7feb3
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     744:	00196937          	lui	s2,0x196
     748:	0d860493          	addi	s1,a2,216 # 800000d8 <packed_input>
     74c:	00d12a23          	sw	a3,20(sp)
                    state *= UINT32_C(0x7feb352d);
     750:	52da0a13          	addi	s4,s4,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     754:	60d90913          	addi	s2,s2,1549 # 19660d <__neorv32_rom_size+0x19260d>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
     758:	00000513          	li	a0,0
     75c:	02012a23          	sw	zero,52(sp)
     760:	02012823          	sw	zero,48(sp)
     764:	02012623          	sw	zero,44(sp)
     768:	00300713          	li	a4,3
     76c:	05512823          	sw	s5,80(sp)
     770:	04812a23          	sw	s0,84(sp)
     774:	05612c23          	sw	s6,88(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     778:	01412783          	lw	a5,20(sp)
     77c:	034956b7          	lui	a3,0x3495
     780:	61f68693          	addi	a3,a3,1567 # 349561f <__neorv32_rom_size+0x349161f>
     784:	02f70633          	mul	a2,a4,a5
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     788:	0032dab7          	lui	s5,0x32d
        const uint32_t row = STRIDE * y + dy;
     78c:	ffd70793          	addi	a5,a4,-3
     790:	05712e23          	sw	s7,92(sp)
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     794:	c1aa8a93          	addi	s5,s5,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
        const uint32_t row = STRIDE * y + dy;
     798:	04f12423          	sw	a5,72(sp)
     79c:	00050b13          	mv	s6,a0
     7a0:	00000d93          	li	s11,0
     7a4:	00070b93          	mv	s7,a4
     7a8:	00d606b3          	add	a3,a2,a3
     7ac:	04d12623          	sw	a3,76(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     7b0:	b00027f3          	csrr	a5,mcycle
     7b4:	004c38b7          	lui	a7,0x4c3
     7b8:	fa0d8e93          	addi	t4,s11,-96
     7bc:	22788893          	addi	a7,a7,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     7c0:	031e8eb3          	mul	t4,t4,a7
     7c4:	04c12803          	lw	a6,76(sp)
     7c8:	04812e03          	lw	t3,72(sp)
     7cc:	02f12c23          	sw	a5,56(sp)
    int8_t *destination = activations;
     7d0:	b4818793          	addi	a5,gp,-1208 # 80000348 <activations>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     7d4:	f8000513          	li	a0,-128
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     7d8:	06000713          	li	a4,96
     7dc:	4eee0c63          	beq	t3,a4,cd4 <main+0x720>
     7e0:	010e86b3          	add	a3,t4,a6
     7e4:	03378f13          	addi	t5,a5,51
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     7e8:	01568333          	add	t1,a3,s5
     7ec:	01268fb3          	add	t6,a3,s2
                    state ^= state >> 16;
     7f0:	01035613          	srli	a2,t1,0x10
     7f4:	0106d713          	srli	a4,a3,0x10
     7f8:	010fd593          	srli	a1,t6,0x10
     7fc:	00664633          	xor	a2,a2,t1
     800:	00d74733          	xor	a4,a4,a3
                    state *= UINT32_C(0x7feb352d);
     804:	00078313          	mv	t1,a5
                    state ^= state >> 16;
     808:	01f5c5b3          	xor	a1,a1,t6
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     80c:	00378793          	addi	a5,a5,3
                if (row >= IMAGE_SIDE || col + dx >= IMAGE_SIDE) {
     810:	46d81863          	bne	a6,a3,c80 <main+0x6cc>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     814:	00a30023          	sb	a0,0(t1)
     818:	00a300a3          	sb	a0,1(t1)
     81c:	00a30123          	sb	a0,2(t1)
    for (uint32_t dy = 0; dy < FILTER; ++dy) {
     820:	01412703          	lw	a4,20(sp)
     824:	001e0e13          	addi	t3,t3,1
     828:	00e80833          	add	a6,a6,a4
     82c:	fbcb96e3          	bne	s7,t3,7d8 <main+0x224>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     830:	b00027f3          	csrr	a5,mcycle
     834:	02f12223          	sw	a5,36(sp)
            const uint32_t begin = cycle();
            prepare_strip(y, x);
            const uint32_t prepared = cycle();
            convolve_full_tile(filter);
     838:	addff0ef          	jal	314 <convolve_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     83c:	b00027f3          	csrr	a5,mcycle
     840:	02f12423          	sw	a5,40(sp)
            const uint32_t computed = cycle();
            requantize_full_tile(reference, expected_int8);
     844:	99dff0ef          	jal	1e0 <requantize_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     848:	b00027f3          	csrr	a5,mcycle
            const uint32_t end = cycle();
            input_cycles += prepared - begin;
            c_compute += computed - prepared;
            c_requant += end - computed;
            for (uint32_t order = 0; order < 2; ++order) {
     84c:	000029b7          	lui	s3,0x2
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     850:	9b018c93          	addi	s9,gp,-1616 # 800001b0 <output_int8>
     854:	3e498993          	addi	s3,s3,996 # 23e4 <hex.0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     858:	20000c13          	li	s8,512
     85c:	03712e23          	sw	s7,60(sp)
     860:	05b12023          	sw	s11,64(sp)
     864:	000b0413          	mv	s0,s6
     868:	04f12223          	sw	a5,68(sp)
                const uint32_t expanded = (tiles + order) & 1U;
     86c:	00147b93          	andi	s7,s0,1
    const int8_t *data = expanded ? windows : activations;
     870:	520b9c63          	bnez	s7,da8 <main+0x7f4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     874:	b00027f3          	csrr	a5,mcycle
     878:	02f12023          	sw	a5,32(sp)
     87c:	02700d13          	li	s10,39
    const int8_t *data = expanded ? windows : activations;
     880:	b4818293          	addi	t0,gp,-1208 # 80000348 <activations>
    const uint32_t bytes = expanded ? WINDOW_BYTES : WIRE_ACTIVATION_BYTES;
     884:	09c00593          	li	a1,156
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     888:	b0002e73          	csrr	t3,mcycle
    for (uint32_t i = 0; i < bytes; i += 4) {
     88c:	00000713          	li	a4,0
                              ((uint32_t)(uint8_t)source[i + 1] << 8) |
     890:	0012c783          	lbu	a5,1(t0)
                              ((uint32_t)(uint8_t)source[i + 2] << 16) |
     894:	0022c683          	lbu	a3,2(t0)
        packed_input[i / 4] = (uint32_t)(uint8_t)source[i] |
     898:	0002c603          	lbu	a2,0(t0)
                              ((uint32_t)(uint8_t)source[i + 1] << 8) |
     89c:	00879793          	slli	a5,a5,0x8
                              ((uint32_t)(uint8_t)source[i + 2] << 16) |
     8a0:	01069693          	slli	a3,a3,0x10
                              ((uint32_t)(uint8_t)source[i + 1] << 8) |
     8a4:	00d7e7b3          	or	a5,a5,a3
     8a8:	00c7e7b3          	or	a5,a5,a2
                              ((uint32_t)(uint8_t)source[i + 3] << 24);
     8ac:	0032c603          	lbu	a2,3(t0)
        packed_input[i / 4] = (uint32_t)(uint8_t)source[i] |
     8b0:	ffc77693          	andi	a3,a4,-4
     8b4:	00d486b3          	add	a3,s1,a3
                              ((uint32_t)(uint8_t)source[i + 3] << 24);
     8b8:	01861613          	slli	a2,a2,0x18
                              ((uint32_t)(uint8_t)source[i + 2] << 16) |
     8bc:	00c7e7b3          	or	a5,a5,a2
        packed_input[i / 4] = (uint32_t)(uint8_t)source[i] |
     8c0:	00f6a023          	sw	a5,0(a3)
    for (uint32_t i = 0; i < bytes; i += 4) {
     8c4:	00470713          	addi	a4,a4,4
     8c8:	00428293          	addi	t0,t0,4
     8cc:	fcb762e3          	bltu	a4,a1,890 <main+0x2dc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8d0:	01c12e23          	sw	t3,28(sp)
     8d4:	b0002df3          	csrr	s11,mcycle
    copy_calibrated(copy_sink, packed_input, bytes / sizeof(uint32_t));
     8d8:	800007b7          	lui	a5,0x80000
     8dc:	000d0613          	mv	a2,s10
     8e0:	00048593          	mv	a1,s1
     8e4:	00078513          	mv	a0,a5
     8e8:	8d9ff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8ec:	b0002373          	csrr	t1,mcycle
    copy_calibrated((volatile uint32_t *)(regs + A_WORD), packed_input,
     8f0:	f0000537          	lui	a0,0xf0000
     8f4:	000d0613          	mv	a2,s10
     8f8:	00048593          	mv	a1,s1
     8fc:	01050513          	addi	a0,a0,16 # f0000010 <__crt0_stack_top+0x6fffe010>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     900:	00612c23          	sw	t1,24(sp)
    copy_calibrated((volatile uint32_t *)(regs + A_WORD), packed_input,
     904:	8bdff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     908:	b0002f73          	csrr	t5,mcycle
    regs[0] = 1U | (expanded << 1);
     90c:	001b9713          	slli	a4,s7,0x1
     910:	00176713          	ori	a4,a4,1
     914:	f00007b7          	lui	a5,0xf0000
    uint32_t polls = 0;
     918:	01c12e03          	lw	t3,28(sp)
     91c:	01812303          	lw	t1,24(sp)
    regs[0] = 1U | (expanded << 1);
     920:	00e7a023          	sw	a4,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>
    uint32_t polls = 0;
     924:	00000693          	li	a3,0
     928:	0080006f          	j	930 <main+0x37c>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     92c:	01868a63          	beq	a3,s8,940 <main+0x38c>
        status = regs[1];
     930:	0047ad03          	lw	s10,4(a5)
        ++polls;
     934:	00168693          	addi	a3,a3,1
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     938:	001d7d13          	andi	s10,s10,1
     93c:	fe0d08e3          	beqz	s10,92c <main+0x378>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     940:	b0002573          	csrr	a0,mcycle
    if ((status & 1U) == 0U)
     944:	4e0d0c63          	beqz	s10,e3c <main+0x888>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     948:	f00007b7          	lui	a5,0xf0000
     94c:	30078793          	addi	a5,a5,768 # f0000300 <__crt0_stack_top+0x6fffe300>
     950:	0007a783          	lw	a5,0(a5)
     954:	f00005b7          	lui	a1,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     958:	9af1a823          	sw	a5,-1616(gp) # 800001b0 <output_int8>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     95c:	f0000637          	lui	a2,0xf0000
     960:	f0000737          	lui	a4,0xf0000
     964:	f00007b7          	lui	a5,0xf0000
     968:	30458593          	addi	a1,a1,772 # f0000304 <__crt0_stack_top+0x6fffe304>
     96c:	30860613          	addi	a2,a2,776 # f0000308 <__crt0_stack_top+0x6fffe308>
     970:	30c70713          	addi	a4,a4,780 # f000030c <__crt0_stack_top+0x6fffe30c>
     974:	31078793          	addi	a5,a5,784 # f0000310 <__crt0_stack_top+0x6fffe310>
     978:	0005a583          	lw	a1,0(a1)
     97c:	00062603          	lw	a2,0(a2)
     980:	00072703          	lw	a4,0(a4)
     984:	0007a783          	lw	a5,0(a5)
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     988:	00cca423          	sw	a2,8(s9)
     98c:	00eca623          	sw	a4,12(s9)
     990:	00fca823          	sw	a5,16(s9)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     994:	f0000637          	lui	a2,0xf0000
     998:	f0000737          	lui	a4,0xf0000
     99c:	f00007b7          	lui	a5,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     9a0:	00bca223          	sw	a1,4(s9)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     9a4:	31460613          	addi	a2,a2,788 # f0000314 <__crt0_stack_top+0x6fffe314>
     9a8:	31870713          	addi	a4,a4,792 # f0000318 <__crt0_stack_top+0x6fffe318>
     9ac:	31c78793          	addi	a5,a5,796 # f000031c <__crt0_stack_top+0x6fffe31c>
     9b0:	00062603          	lw	a2,0(a2)
     9b4:	00072703          	lw	a4,0(a4)
     9b8:	0007a783          	lw	a5,0(a5)
    const uint32_t mmio = loaded - addressed;
     9bc:	406f0fb3          	sub	t6,t5,t1
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     9c0:	00ccaa23          	sw	a2,20(s9)
     9c4:	00ecac23          	sw	a4,24(s9)
     9c8:	00fcae23          	sw	a5,28(s9)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     9cc:	b0002873          	csrr	a6,mcycle
    stats->prepare += prepared - begin;
     9d0:	02c00613          	li	a2,44
     9d4:	02cb8633          	mul	a2,s7,a2
     9d8:	10010593          	addi	a1,sp,256
     9dc:	02012883          	lw	a7,32(sp)
    stats->pack += packed - prepared;
     9e0:	41cd82b3          	sub	t0,s11,t3
    stats->load += packed - prepared + mmio;
     9e4:	005f83b3          	add	t2,t6,t0
     9e8:	9d018713          	addi	a4,gp,-1584 # 800001d0 <expected_int8>
     9ec:	000c8793          	mv	a5,s9
    stats->prepare += prepared - begin;
     9f0:	00c58633          	add	a2,a1,a2
    stats->wait += ready - loaded;
     9f4:	fb062583          	lw	a1,-80(a2)
     9f8:	41e585b3          	sub	a1,a1,t5
     9fc:	00a585b3          	add	a1,a1,a0
     a00:	fab62823          	sw	a1,-80(a2)
    stats->prepare += prepared - begin;
     a04:	fa862583          	lw	a1,-88(a2)
    stats->address_loop += address_loop;
     a08:	fcc62f03          	lw	t5,-52(a2)
    stats->prepare += prepared - begin;
     a0c:	00be05b3          	add	a1,t3,a1
     a10:	411585b3          	sub	a1,a1,a7
    stats->axi_handshake += mmio - address_loop;
     a14:	fd062e03          	lw	t3,-48(a2)
    stats->prepare += prepared - begin;
     a18:	fab62423          	sw	a1,-88(a2)
    stats->pack += packed - prepared;
     a1c:	fc862583          	lw	a1,-56(a2)
    stats->axi_handshake += mmio - address_loop;
     a20:	01cd8e33          	add	t3,s11,t3
     a24:	01fe0e33          	add	t3,t3,t6
    stats->pack += packed - prepared;
     a28:	005585b3          	add	a1,a1,t0
    stats->read += received - ready;
     a2c:	fb462f83          	lw	t6,-76(a2)
    stats->pack += packed - prepared;
     a30:	fcb62423          	sw	a1,-56(a2)
    stats->axi_handshake += mmio - address_loop;
     a34:	406e0e33          	sub	t3,t3,t1
    stats->load += packed - prepared + mmio;
     a38:	fac62583          	lw	a1,-84(a2)
    stats->address_loop += address_loop;
     a3c:	01e30333          	add	t1,t1,t5
    stats->polls += polls;
     a40:	fbc62f03          	lw	t5,-68(a2)
    stats->read += received - ready;
     a44:	40af8fb3          	sub	t6,t6,a0
    stats->load += packed - prepared + mmio;
     a48:	007585b3          	add	a1,a1,t2
    stats->address_loop += address_loop;
     a4c:	41b30533          	sub	a0,t1,s11
    stats->polls += polls;
     a50:	00df0f33          	add	t5,t5,a3
    stats->read += received - ready;
     a54:	010f8333          	add	t1,t6,a6
    stats->load += packed - prepared + mmio;
     a58:	fab62623          	sw	a1,-84(a2)
    stats->read += received - ready;
     a5c:	fa662a23          	sw	t1,-76(a2)
     a60:	fc462583          	lw	a1,-60(a2)
    stats->address_loop += address_loop;
     a64:	fca62623          	sw	a0,-52(a2)
    stats->axi_handshake += mmio - address_loop;
     a68:	fdc62823          	sw	t3,-48(a2)
    stats->polls += polls;
     a6c:	fbe62e23          	sw	t5,-68(a2)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a70:	020c8313          	addi	t1,s9,32
    stats->polls += polls;
     a74:	000c8613          	mv	a2,s9
        stats->output_errors += output_int8[i] != expected_int8[i];
     a78:	00060683          	lb	a3,0(a2)
     a7c:	00070503          	lb	a0,0(a4)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a80:	00160613          	addi	a2,a2,1
     a84:	00170713          	addi	a4,a4,1
        stats->output_errors += output_int8[i] != expected_int8[i];
     a88:	40a686b3          	sub	a3,a3,a0
     a8c:	00d036b3          	snez	a3,a3
     a90:	00d585b3          	add	a1,a1,a3
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a94:	fe6612e3          	bne	a2,t1,a78 <main+0x4c4>
     a98:	02c00713          	li	a4,44
     a9c:	02eb8733          	mul	a4,s7,a4
     aa0:	06410613          	addi	a2,sp,100
     aa4:	0a410513          	addi	a0,sp,164
     aa8:	00e10733          	add	a4,sp,a4
     aac:	0cb72223          	sw	a1,196(a4)
        const uint8_t value = (uint8_t)output_int8[i];
     ab0:	00078703          	lb	a4,0(a5)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     ab4:	00260613          	addi	a2,a2,2
     ab8:	00178793          	addi	a5,a5,1
        line[2 * i] = hex[value >> 4];
     abc:	0ff77693          	zext.b	a3,a4
     ac0:	0046d693          	srli	a3,a3,0x4
        line[2 * i + 1] = hex[value & 15U];
     ac4:	00f77713          	andi	a4,a4,15
        line[2 * i] = hex[value >> 4];
     ac8:	00d986b3          	add	a3,s3,a3
        line[2 * i + 1] = hex[value & 15U];
     acc:	00e98733          	add	a4,s3,a4
        line[2 * i] = hex[value >> 4];
     ad0:	0006c683          	lbu	a3,0(a3)
        line[2 * i + 1] = hex[value & 15U];
     ad4:	00074703          	lbu	a4,0(a4)
        line[2 * i] = hex[value >> 4];
     ad8:	fed60f23          	sb	a3,-2(a2)
        line[2 * i + 1] = hex[value & 15U];
     adc:	fee60fa3          	sb	a4,-1(a2)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     ae0:	fca618e3          	bne	a2,a0,ab0 <main+0x4fc>
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     ae4:	000025b7          	lui	a1,0x2
    line[RESULT_COUNT * 2] = '\n';
     ae8:	00a00793          	li	a5,10
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     aec:	000b8613          	mv	a2,s7
     af0:	00058593          	mv	a1,a1
     af4:	000b0693          	mv	a3,s6
     af8:	fff50537          	lui	a0,0xfff50
    line[RESULT_COUNT * 2] = '\n';
     afc:	0af11223          	sh	a5,164(sp)
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     b00:	278010ef          	jal	1d78 <neorv32_uart_printf>
    neorv32_uart0_puts(line);
     b04:	06410593          	addi	a1,sp,100
     b08:	fff50537          	lui	a0,0xfff50
     b0c:	679000ef          	jal	1984 <neorv32_uart_puts>
            for (uint32_t order = 0; order < 2; ++order) {
     b10:	00140413          	addi	s0,s0,1
     b14:	002b0793          	addi	a5,s6,2
     b18:	d4879ae3          	bne	a5,s0,86c <main+0x2b8>
     b1c:	02c12703          	lw	a4,44(sp)
     b20:	03812683          	lw	a3,56(sp)
     b24:	03012603          	lw	a2,48(sp)
     b28:	04412783          	lw	a5,68(sp)
     b2c:	40d70733          	sub	a4,a4,a3
     b30:	02812683          	lw	a3,40(sp)
     b34:	04012d83          	lw	s11,64(sp)
     b38:	03c12b83          	lw	s7,60(sp)
     b3c:	00c686b3          	add	a3,a3,a2
     b40:	03412603          	lw	a2,52(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     b44:	010d8d93          	addi	s11,s11,16
#endif
            }
#ifndef DF_PACKED_INT8
            print_full_tile(tiles, 0);
#endif
            ++tiles;
     b48:	001b0b13          	addi	s6,s6,1
     b4c:	00c787b3          	add	a5,a5,a2
            input_cycles += prepared - begin;
     b50:	02412603          	lw	a2,36(sp)
     b54:	00e60733          	add	a4,a2,a4
     b58:	02e12623          	sw	a4,44(sp)
            c_compute += computed - prepared;
     b5c:	40c68733          	sub	a4,a3,a2
     b60:	02e12823          	sw	a4,48(sp)
            c_requant += end - computed;
     b64:	02812703          	lw	a4,40(sp)
     b68:	40e787b3          	sub	a5,a5,a4
     b6c:	02f12a23          	sw	a5,52(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     b70:	06000793          	li	a5,96
     b74:	c2fd9ee3          	bne	s11,a5,7b0 <main+0x1fc>
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     b78:	002b8713          	addi	a4,s7,2
     b7c:	06300793          	li	a5,99
     b80:	05c12b83          	lw	s7,92(sp)
     b84:	000b0513          	mv	a0,s6
     b88:	bef718e3          	bne	a4,a5,778 <main+0x1c4>
        }
    }
    neorv32_uart0_printf("DF_FULL_SW,%u,%u,%u,%u,%u,%u\n",
     b8c:	05012a83          	lw	s5,80(sp)
     b90:	05412403          	lw	s0,84(sp)
     b94:	03412883          	lw	a7,52(sp)
     b98:	03012803          	lw	a6,48(sp)
     b9c:	02c12703          	lw	a4,44(sp)
     ba0:	000025b7          	lui	a1,0x2
     ba4:	415407b3          	sub	a5,s0,s5
     ba8:	00050693          	mv	a3,a0
     bac:	05812b03          	lw	s6,88(sp)
     bb0:	01c58593          	addi	a1,a1,28 # 201c <__neorv32_ram_size+0x1c>
     bb4:	00000613          	li	a2,0
     bb8:	fff50537          	lui	a0,0xfff50
     bbc:	01a12a23          	sw	s10,20(sp)
     bc0:	1b8010ef          	jal	1d78 <neorv32_uart_printf>
                         (uint32_t)FILTER_GROUP, tiles, input_cycles, weight_cycles, c_compute, c_requant);
#ifdef DF_PACKED_INT8
    neorv32_uart0_printf("DF_FULL_PACKED,%u,%u,%u\n", (uint32_t)FILTER_GROUP, config_cycles, 4 * 13);
     bc4:	000025b7          	lui	a1,0x2
     bc8:	417b06b3          	sub	a3,s6,s7
     bcc:	03c58593          	addi	a1,a1,60 # 203c <__neorv32_ram_size+0x3c>
     bd0:	03400713          	li	a4,52
     bd4:	00000613          	li	a2,0
     bd8:	fff50537          	lui	a0,0xfff50
     bdc:	19c010ef          	jal	1d78 <neorv32_uart_printf>
#endif
    for (uint32_t layout = 0; layout < 2; ++layout) {
     be0:	01412a83          	lw	s5,20(sp)
     be4:	000029b7          	lui	s3,0x2
     be8:	00002937          	lui	s2,0x2
     bec:	0a810413          	addi	s0,sp,168
        const struct full_stats *m = &stats[layout];
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     bf0:	05898993          	addi	s3,s3,88 # 2058 <__neorv32_ram_size+0x58>
                             layout, m->prepare, m->load, m->wait, m->read, m->requant, m->polls,
                             m->raw_errors, m->output_errors);
#ifdef DF_PACKED_INT8
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     bf4:	08090913          	addi	s2,s2,128 # 2080 <__neorv32_ram_size+0x80>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     bf8:	00000493          	li	s1,0
     bfc:	00100a13          	li	s4,1
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     c00:	01c42683          	lw	a3,28(s0)
     c04:	01842703          	lw	a4,24(s0)
     c08:	01442783          	lw	a5,20(s0)
     c0c:	00d12423          	sw	a3,8(sp)
     c10:	00e12223          	sw	a4,4(sp)
     c14:	00f12023          	sw	a5,0(sp)
     c18:	01042883          	lw	a7,16(s0)
     c1c:	00c42803          	lw	a6,12(s0)
     c20:	00842783          	lw	a5,8(s0)
     c24:	00442703          	lw	a4,4(s0)
     c28:	00042683          	lw	a3,0(s0)
     c2c:	00048613          	mv	a2,s1
     c30:	00098593          	mv	a1,s3
     c34:	fff50537          	lui	a0,0xfff50
     c38:	140010ef          	jal	1d78 <neorv32_uart_printf>
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     c3c:	02842783          	lw	a5,40(s0)
     c40:	02442703          	lw	a4,36(s0)
     c44:	02042683          	lw	a3,32(s0)
     c48:	00048613          	mv	a2,s1
     c4c:	00090593          	mv	a1,s2
     c50:	fff50537          	lui	a0,0xfff50
     c54:	124010ef          	jal	1d78 <neorv32_uart_printf>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     c58:	02c40413          	addi	s0,s0,44
     c5c:	23449c63          	bne	s1,s4,e94 <main+0x8e0>
                             layout, m->pack, m->address_loop, m->axi_handshake);
#endif
    }
    neorv32_uart0_puts("DF_FULL_DONE\n");
     c60:	000025b7          	lui	a1,0x2
     c64:	09c58593          	addi	a1,a1,156 # 209c <__neorv32_ram_size+0x9c>
     c68:	fff50537          	lui	a0,0xfff50
     c6c:	519000ef          	jal	1984 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     c70:	80000537          	lui	a0,0x80000
     c74:	2d4000ef          	jal	f48 <neorv32_gpio_port_set>
    return 0;
     c78:	00000513          	li	a0,0
     c7c:	1dc0006f          	j	e58 <main+0x8a4>
                    state *= UINT32_C(0x7feb352d);
     c80:	03470733          	mul	a4,a4,s4
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     c84:	011686b3          	add	a3,a3,a7
                    state *= UINT32_C(0x7feb352d);
     c88:	034585b3          	mul	a1,a1,s4
                    state ^= state >> 15;
     c8c:	00f75313          	srli	t1,a4,0xf
     c90:	00e34733          	xor	a4,t1,a4
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     c94:	01875713          	srli	a4,a4,0x18
     c98:	f8070713          	addi	a4,a4,-128
                    state *= UINT32_C(0x7feb352d);
     c9c:	03460633          	mul	a2,a2,s4
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     ca0:	fee78ea3          	sb	a4,-3(a5)
                    state ^= state >> 15;
     ca4:	00f5d713          	srli	a4,a1,0xf
     ca8:	00b74733          	xor	a4,a4,a1
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     cac:	01875713          	srli	a4,a4,0x18
     cb0:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     cb4:	fee78f23          	sb	a4,-2(a5)
                    state ^= state >> 15;
     cb8:	00f65713          	srli	a4,a2,0xf
     cbc:	00c74733          	xor	a4,a4,a2
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     cc0:	01875713          	srli	a4,a4,0x18
     cc4:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     cc8:	fee78fa3          	sb	a4,-1(a5)
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     ccc:	b0ff1ee3          	bne	t5,a5,7e8 <main+0x234>
     cd0:	b51ff06f          	j	820 <main+0x26c>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     cd4:	00a78023          	sb	a0,0(a5)
     cd8:	00a780a3          	sb	a0,1(a5)
     cdc:	00a78123          	sb	a0,2(a5)
     ce0:	00a781a3          	sb	a0,3(a5)
     ce4:	00a78223          	sb	a0,4(a5)
     ce8:	00a782a3          	sb	a0,5(a5)
     cec:	00a78323          	sb	a0,6(a5)
     cf0:	00a783a3          	sb	a0,7(a5)
     cf4:	00a78423          	sb	a0,8(a5)
     cf8:	00a784a3          	sb	a0,9(a5)
     cfc:	00a78523          	sb	a0,10(a5)
     d00:	00a785a3          	sb	a0,11(a5)
     d04:	00a78623          	sb	a0,12(a5)
     d08:	00a786a3          	sb	a0,13(a5)
     d0c:	00a78723          	sb	a0,14(a5)
     d10:	00a787a3          	sb	a0,15(a5)
     d14:	00a78823          	sb	a0,16(a5)
     d18:	00a788a3          	sb	a0,17(a5)
     d1c:	00a78923          	sb	a0,18(a5)
     d20:	00a789a3          	sb	a0,19(a5)
     d24:	00a78a23          	sb	a0,20(a5)
     d28:	00a78aa3          	sb	a0,21(a5)
     d2c:	00a78b23          	sb	a0,22(a5)
     d30:	00a78ba3          	sb	a0,23(a5)
     d34:	00a78c23          	sb	a0,24(a5)
     d38:	00a78ca3          	sb	a0,25(a5)
     d3c:	00a78d23          	sb	a0,26(a5)
     d40:	00a78da3          	sb	a0,27(a5)
     d44:	00a78e23          	sb	a0,28(a5)
     d48:	00a78ea3          	sb	a0,29(a5)
     d4c:	00a78f23          	sb	a0,30(a5)
     d50:	00a78fa3          	sb	a0,31(a5)
     d54:	02a78023          	sb	a0,32(a5)
     d58:	02a780a3          	sb	a0,33(a5)
     d5c:	02a78123          	sb	a0,34(a5)
     d60:	02a781a3          	sb	a0,35(a5)
     d64:	02a78223          	sb	a0,36(a5)
     d68:	02a782a3          	sb	a0,37(a5)
     d6c:	02a78323          	sb	a0,38(a5)
     d70:	02a783a3          	sb	a0,39(a5)
     d74:	02a78423          	sb	a0,40(a5)
     d78:	02a784a3          	sb	a0,41(a5)
     d7c:	02a78523          	sb	a0,42(a5)
     d80:	02a785a3          	sb	a0,43(a5)
     d84:	02a78623          	sb	a0,44(a5)
     d88:	02a786a3          	sb	a0,45(a5)
     d8c:	02a78723          	sb	a0,46(a5)
     d90:	02a787a3          	sb	a0,47(a5)
     d94:	02a78823          	sb	a0,48(a5)
     d98:	02a788a3          	sb	a0,49(a5)
     d9c:	02a78923          	sb	a0,50(a5)
     da0:	03378793          	addi	a5,a5,51
     da4:	a7dff06f          	j	820 <main+0x26c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     da8:	b00027f3          	csrr	a5,mcycle
     dac:	9f018293          	addi	t0,gp,-1552 # 800001f0 <windows>
     db0:	02f12023          	sw	a5,32(sp)
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     db4:	01b28f13          	addi	t5,t0,27
     db8:	b4818593          	addi	a1,gp,-1208 # 80000348 <activations>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     dbc:	00000613          	li	a2,0
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     dc0:	03000f93          	li	t6,48
     dc4:	fe5f0793          	addi	a5,t5,-27
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     dc8:	00058713          	mv	a4,a1
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     dcc:	00774683          	lbu	a3,7(a4)
     dd0:	00074383          	lbu	t2,0(a4)
     dd4:	00174e83          	lbu	t4,1(a4)
     dd8:	00274e03          	lbu	t3,2(a4)
     ddc:	00374303          	lbu	t1,3(a4)
     de0:	00474883          	lbu	a7,4(a4)
     de4:	00574803          	lbu	a6,5(a4)
     de8:	00674503          	lbu	a0,6(a4)
     dec:	00778023          	sb	t2,0(a5)
     df0:	01d780a3          	sb	t4,1(a5)
     df4:	01c78123          	sb	t3,2(a5)
     df8:	006781a3          	sb	t1,3(a5)
     dfc:	01178223          	sb	a7,4(a5)
     e00:	010782a3          	sb	a6,5(a5)
     e04:	00a78323          	sb	a0,6(a5)
     e08:	00d783a3          	sb	a3,7(a5)
     e0c:	00874683          	lbu	a3,8(a4)
            destination += FILTER * INPUTS;
     e10:	00978793          	addi	a5,a5,9
        for (uint32_t row = 0; row < FILTER; ++row) {
     e14:	03370713          	addi	a4,a4,51
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     e18:	fed78fa3          	sb	a3,-1(a5)
        for (uint32_t row = 0; row < FILTER; ++row) {
     e1c:	fbe798e3          	bne	a5,t5,dcc <main+0x818>
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     e20:	00660613          	addi	a2,a2,6
     e24:	01b78f13          	addi	t5,a5,27
     e28:	00658593          	addi	a1,a1,6
     e2c:	f9f61ce3          	bne	a2,t6,dc4 <main+0x810>
     e30:	03600d13          	li	s10,54
     e34:	0d800593          	li	a1,216
     e38:	a51ff06f          	j	888 <main+0x2d4>
                    neorv32_uart0_puts("DF_FULL_ERROR,TIMEOUT\n");
     e3c:	000025b7          	lui	a1,0x2
     e40:	fe458593          	addi	a1,a1,-28 # 1fe4 <__fini_array_end>
     e44:	fff50537          	lui	a0,0xfff50
     e48:	33d000ef          	jal	1984 <neorv32_uart_puts>
                    neorv32_gpio_port_set(UINT32_C(0x80000000));
     e4c:	80000537          	lui	a0,0x80000
     e50:	0f8000ef          	jal	f48 <neorv32_gpio_port_set>
                    return 1;
     e54:	00100513          	li	a0,1
}
     e58:	13c12083          	lw	ra,316(sp)
     e5c:	13812403          	lw	s0,312(sp)
     e60:	13412483          	lw	s1,308(sp)
     e64:	13012903          	lw	s2,304(sp)
     e68:	12c12983          	lw	s3,300(sp)
     e6c:	12812a03          	lw	s4,296(sp)
     e70:	12412a83          	lw	s5,292(sp)
     e74:	12012b03          	lw	s6,288(sp)
     e78:	11c12b83          	lw	s7,284(sp)
     e7c:	11812c03          	lw	s8,280(sp)
     e80:	11412c83          	lw	s9,276(sp)
     e84:	11012d03          	lw	s10,272(sp)
     e88:	10c12d83          	lw	s11,268(sp)
     e8c:	14010113          	addi	sp,sp,320
     e90:	00008067          	ret
    for (uint32_t layout = 0; layout < 2; ++layout) {
     e94:	000a8493          	mv	s1,s5
     e98:	d69ff06f          	j	c00 <main+0x64c>

00000e9c <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e9c:	000027b7          	lui	a5,0x2
     ea0:	0ac78793          	addi	a5,a5,172 # 20ac <__neorv32_ram_size+0xac>
     ea4:	0047a683          	lw	a3,4(a5)
     ea8:	0087a703          	lw	a4,8(a5)
     eac:	0007a803          	lw	a6,0(a5)
     eb0:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     eb4:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     eb8:	00d12823          	sw	a3,16(sp)
     ebc:	00e12a23          	sw	a4,20(sp)
     ec0:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     ec4:	00012e23          	sw	zero,28(sp)
     ec8:	02012023          	sw	zero,32(sp)
     ecc:	02012223          	sw	zero,36(sp)
     ed0:	02012423          	sw	zero,40(sp)
     ed4:	02012623          	sw	zero,44(sp)
     ed8:	02012823          	sw	zero,48(sp)
     edc:	02012a23          	sw	zero,52(sp)
     ee0:	02012c23          	sw	zero,56(sp)
     ee4:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     ee8:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     eec:	ffe60693          	addi	a3,a2,-2
     ef0:	00e00793          	li	a5,14
     ef4:	03f10713          	addi	a4,sp,63
     ef8:	04d7e263          	bltu	a5,a3,f3c <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     efc:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     f00:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     f04:	00058693          	mv	a3,a1
    num /= base;
     f08:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     f0c:	00f107b3          	add	a5,sp,a5
     f10:	00c7c783          	lbu	a5,12(a5)
     f14:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     f18:	fec6f2e3          	bgeu	a3,a2,efc <neorv32_aux_itoa+0x60>
     f1c:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     f20:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     f24:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     f28:	00070663          	beqz	a4,f34 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     f2c:	00e50023          	sb	a4,0(a0) # 80000000 <copy_sink>
      buffer++;
     f30:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     f34:	04010713          	addi	a4,sp,64
     f38:	fef714e3          	bne	a4,a5,f20 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     f3c:	00050023          	sb	zero,0(a0)
}
     f40:	04010113          	addi	sp,sp,64
     f44:	00008067          	ret

00000f48 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
     f48:	fffc07b7          	lui	a5,0xfffc0
     f4c:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
     f50:	00008067          	ret

00000f54 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     f54:	34011073          	csrw	mscratch,sp
     f58:	f8010113          	addi	sp,sp,-128
     f5c:	00112223          	sw	ra,4(sp)
     f60:	340110f3          	csrrw	ra,mscratch,sp
     f64:	00112423          	sw	ra,8(sp)
     f68:	00312623          	sw	gp,12(sp)
     f6c:	00412823          	sw	tp,16(sp)
     f70:	00512a23          	sw	t0,20(sp)
     f74:	00612c23          	sw	t1,24(sp)
     f78:	00712e23          	sw	t2,28(sp)
     f7c:	02812023          	sw	s0,32(sp)
     f80:	02912223          	sw	s1,36(sp)
     f84:	02a12423          	sw	a0,40(sp)
     f88:	02b12623          	sw	a1,44(sp)
     f8c:	02c12823          	sw	a2,48(sp)
     f90:	02d12a23          	sw	a3,52(sp)
     f94:	02e12c23          	sw	a4,56(sp)
     f98:	02f12e23          	sw	a5,60(sp)
     f9c:	05012023          	sw	a6,64(sp)
     fa0:	05112223          	sw	a7,68(sp)
     fa4:	05212423          	sw	s2,72(sp)
     fa8:	05312623          	sw	s3,76(sp)
     fac:	05412823          	sw	s4,80(sp)
     fb0:	05512a23          	sw	s5,84(sp)
     fb4:	05612c23          	sw	s6,88(sp)
     fb8:	05712e23          	sw	s7,92(sp)
     fbc:	07812023          	sw	s8,96(sp)
     fc0:	07912223          	sw	s9,100(sp)
     fc4:	07a12423          	sw	s10,104(sp)
     fc8:	07b12623          	sw	s11,108(sp)
     fcc:	07c12823          	sw	t3,112(sp)
     fd0:	07d12a23          	sw	t4,116(sp)
     fd4:	07e12c23          	sw	t5,120(sp)
     fd8:	07f12e23          	sw	t6,124(sp)
     fdc:	34202573          	csrr	a0,mcause
     fe0:	01855593          	srli	a1,a0,0x18
     fe4:	01f57613          	andi	a2,a0,31
     fe8:	00261613          	slli	a2,a2,0x2
     fec:	00b60633          	add	a2,a2,a1
     ff0:	be418513          	addi	a0,gp,-1052 # 800003e4 <__neorv32_rte_vector_lut>
     ff4:	00a60633          	add	a2,a2,a0
     ff8:	00062603          	lw	a2,0(a2)
     ffc:	000600e7          	jalr	a2
    1000:	34202573          	csrr	a0,mcause
    1004:	00054c63          	bltz	a0,101c <__neorv32_rte_core+0xc8>
    1008:	00100593          	li	a1,1
    100c:	00b50863          	beq	a0,a1,101c <__neorv32_rte_core+0xc8>
    1010:	341025f3          	csrr	a1,mepc
    1014:	00458513          	addi	a0,a1,4
    1018:	34151073          	csrw	mepc,a0
    101c:	00412083          	lw	ra,4(sp)
    1020:	00c12183          	lw	gp,12(sp)
    1024:	01012203          	lw	tp,16(sp)
    1028:	01412283          	lw	t0,20(sp)
    102c:	01812303          	lw	t1,24(sp)
    1030:	01c12383          	lw	t2,28(sp)
    1034:	02012403          	lw	s0,32(sp)
    1038:	02412483          	lw	s1,36(sp)
    103c:	02812503          	lw	a0,40(sp)
    1040:	02c12583          	lw	a1,44(sp)
    1044:	03012603          	lw	a2,48(sp)
    1048:	03412683          	lw	a3,52(sp)
    104c:	03812703          	lw	a4,56(sp)
    1050:	03c12783          	lw	a5,60(sp)
    1054:	04012803          	lw	a6,64(sp)
    1058:	04412883          	lw	a7,68(sp)
    105c:	04812903          	lw	s2,72(sp)
    1060:	04c12983          	lw	s3,76(sp)
    1064:	05012a03          	lw	s4,80(sp)
    1068:	05412a83          	lw	s5,84(sp)
    106c:	05812b03          	lw	s6,88(sp)
    1070:	05c12b83          	lw	s7,92(sp)
    1074:	06012c03          	lw	s8,96(sp)
    1078:	06412c83          	lw	s9,100(sp)
    107c:	06812d03          	lw	s10,104(sp)
    1080:	06c12d83          	lw	s11,108(sp)
    1084:	07012e03          	lw	t3,112(sp)
    1088:	07412e83          	lw	t4,116(sp)
    108c:	07812f03          	lw	t5,120(sp)
    1090:	07c12f83          	lw	t6,124(sp)
    1094:	00812103          	lw	sp,8(sp)
    1098:	30200073          	mret

0000109c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    109c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10a0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    10a4:	02112e23          	sw	ra,60(sp)
    10a8:	02812c23          	sw	s0,56(sp)
    10ac:	02912a23          	sw	s1,52(sp)
    10b0:	03212823          	sw	s2,48(sp)
    10b4:	03312623          	sw	s3,44(sp)
    10b8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10bc:	7ec000ef          	jal	18a8 <neorv32_uart_available>
    10c0:	0c051463          	bnez	a0,1188 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    10c4:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    10c8:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10cc:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    10d0:	08078e63          	beqz	a5,116c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10d4:	7d4000ef          	jal	18a8 <neorv32_uart_available>
    10d8:	0c051263          	bnez	a0,119c <__neorv32_rte_panic+0x100>
    10dc:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    10e0:	00b7d713          	srli	a4,a5,0xb
    10e4:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10e8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    10ec:	04070263          	beqz	a4,1130 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10f0:	7b8000ef          	jal	18a8 <neorv32_uart_available>
    10f4:	0a051e63          	bnez	a0,11b0 <__neorv32_rte_panic+0x114>
    10f8:	34202973          	csrr	s2,mcause
  switch (cause) {
    10fc:	00b00793          	li	a5,11
    1100:	0527fa63          	bgeu	a5,s2,1154 <__neorv32_rte_panic+0xb8>
    1104:	800007b7          	lui	a5,0x80000
    1108:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    110c:	00f907b3          	add	a5,s2,a5
    1110:	01c00713          	li	a4,28
    1114:	0af76863          	bltu	a4,a5,11c4 <__neorv32_rte_panic+0x128>
    1118:	00002737          	lui	a4,0x2
    111c:	00279793          	slli	a5,a5,0x2
    1120:	51070713          	addi	a4,a4,1296 # 2510 <vww_filters+0xd8>
    1124:	00e787b3          	add	a5,a5,a4
    1128:	0007a783          	lw	a5,0(a5)
    112c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1130:	778000ef          	jal	18a8 <neorv32_uart_available>
    1134:	fc0502e3          	beqz	a0,10f8 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1138:	000025b7          	lui	a1,0x2
    113c:	0f058593          	addi	a1,a1,240 # 20f0 <__neorv32_ram_size+0xf0>
    1140:	fff50537          	lui	a0,0xfff50
    1144:	041000ef          	jal	1984 <neorv32_uart_puts>
    1148:	34202973          	csrr	s2,mcause
  switch (cause) {
    114c:	00b00793          	li	a5,11
    1150:	fb27eae3          	bltu	a5,s2,1104 <__neorv32_rte_panic+0x68>
    1154:	00002737          	lui	a4,0x2
    1158:	58470713          	addi	a4,a4,1412 # 2584 <vww_filters+0x14c>
    115c:	00291793          	slli	a5,s2,0x2
    1160:	00e787b3          	add	a5,a5,a4
    1164:	0007a783          	lw	a5,0(a5)
    1168:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    116c:	73c000ef          	jal	18a8 <neorv32_uart_available>
    1170:	f60506e3          	beqz	a0,10dc <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1174:	000025b7          	lui	a1,0x2
    1178:	0e458593          	addi	a1,a1,228 # 20e4 <__neorv32_ram_size+0xe4>
    117c:	fff50537          	lui	a0,0xfff50
    1180:	005000ef          	jal	1984 <neorv32_uart_puts>
    1184:	f59ff06f          	j	10dc <__neorv32_rte_panic+0x40>
    1188:	000025b7          	lui	a1,0x2
    118c:	0c058593          	addi	a1,a1,192 # 20c0 <__neorv32_ram_size+0xc0>
    1190:	fff50537          	lui	a0,0xfff50
    1194:	7f0000ef          	jal	1984 <neorv32_uart_puts>
    1198:	f2dff06f          	j	10c4 <__neorv32_rte_panic+0x28>
    119c:	000025b7          	lui	a1,0x2
    11a0:	0dc58593          	addi	a1,a1,220 # 20dc <__neorv32_ram_size+0xdc>
    11a4:	fff50537          	lui	a0,0xfff50
    11a8:	7dc000ef          	jal	1984 <neorv32_uart_puts>
    11ac:	f31ff06f          	j	10dc <__neorv32_rte_panic+0x40>
    11b0:	000025b7          	lui	a1,0x2
    11b4:	0ec58593          	addi	a1,a1,236 # 20ec <__neorv32_ram_size+0xec>
    11b8:	fff50537          	lui	a0,0xfff50
    11bc:	7c8000ef          	jal	1984 <neorv32_uart_puts>
    11c0:	f39ff06f          	j	10f8 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11c4:	fff50537          	lui	a0,0xfff50
    11c8:	6e0000ef          	jal	18a8 <neorv32_uart_available>
    11cc:	62051a63          	bnez	a0,1800 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    11d0:	00002437          	lui	s0,0x2
    11d4:	3d040413          	addi	s0,s0,976 # 23d0 <__neorv32_ram_size+0x3d0>
    11d8:	00042583          	lw	a1,0(s0)
    11dc:	00442603          	lw	a2,4(s0)
    11e0:	00842683          	lw	a3,8(s0)
    11e4:	00c42703          	lw	a4,12(s0)
    11e8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11ec:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    11f0:	00b12623          	sw	a1,12(sp)
    11f4:	00c12823          	sw	a2,16(sp)
    11f8:	00d12a23          	sw	a3,20(sp)
    11fc:	00e12c23          	sw	a4,24(sp)
    1200:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1204:	6a4000ef          	jal	18a8 <neorv32_uart_available>
    1208:	50051a63          	bnez	a0,171c <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    120c:	00100993          	li	s3,1
    1210:	0480006f          	j	1258 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1214:	fff50537          	lui	a0,0xfff50
    1218:	00002437          	lui	s0,0x2
    121c:	68c000ef          	jal	18a8 <neorv32_uart_available>
    1220:	3d040413          	addi	s0,s0,976 # 23d0 <__neorv32_ram_size+0x3d0>
    1224:	fe0504e3          	beqz	a0,120c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1228:	000025b7          	lui	a1,0x2
    122c:	12458593          	addi	a1,a1,292 # 2124 <__neorv32_ram_size+0x124>
    1230:	fff50537          	lui	a0,0xfff50
    1234:	750000ef          	jal	1984 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1238:	00100993          	li	s3,1
    123c:	01c0006f          	j	1258 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1240:	fff50537          	lui	a0,0xfff50
    1244:	664000ef          	jal	18a8 <neorv32_uart_available>
    1248:	5e051063          	bnez	a0,1828 <__neorv32_rte_panic_halt+0x4a8>
    124c:	00002437          	lui	s0,0x2
    1250:	3d040413          	addi	s0,s0,976 # 23d0 <__neorv32_ram_size+0x3d0>
  uint32_t fatal = 0;
    1254:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1258:	fff50537          	lui	a0,0xfff50
    125c:	64c000ef          	jal	18a8 <neorv32_uart_available>
    1260:	56051263          	bnez	a0,17c4 <__neorv32_rte_panic_halt+0x444>
    1264:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1268:	00042583          	lw	a1,0(s0)
    126c:	00442603          	lw	a2,4(s0)
    1270:	00842683          	lw	a3,8(s0)
    1274:	00c42703          	lw	a4,12(s0)
    1278:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    127c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1280:	00b12623          	sw	a1,12(sp)
    1284:	00c12823          	sw	a2,16(sp)
    1288:	00d12a23          	sw	a3,20(sp)
    128c:	00e12c23          	sw	a4,24(sp)
    1290:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1294:	614000ef          	jal	18a8 <neorv32_uart_available>
    1298:	4e051063          	bnez	a0,1778 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    129c:	fff50537          	lui	a0,0xfff50
    12a0:	608000ef          	jal	18a8 <neorv32_uart_available>
    12a4:	4c051063          	bnez	a0,1764 <__neorv32_rte_panic_halt+0x3e4>
    12a8:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    12ac:	00042583          	lw	a1,0(s0)
    12b0:	00442603          	lw	a2,4(s0)
    12b4:	00842683          	lw	a3,8(s0)
    12b8:	00c42703          	lw	a4,12(s0)
    12bc:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12c0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    12c4:	00b12623          	sw	a1,12(sp)
    12c8:	00c12823          	sw	a2,16(sp)
    12cc:	00d12a23          	sw	a3,20(sp)
    12d0:	00e12c23          	sw	a4,24(sp)
    12d4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12d8:	5d0000ef          	jal	18a8 <neorv32_uart_available>
    12dc:	02051c63          	bnez	a0,1314 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    12e0:	06094c63          	bltz	s2,1358 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    12e4:	08099863          	bnez	s3,1374 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e8:	fff50537          	lui	a0,0xfff50
    12ec:	5bc000ef          	jal	18a8 <neorv32_uart_available>
    12f0:	0a051263          	bnez	a0,1394 <__neorv32_rte_panic_halt+0x14>
}
    12f4:	03c12083          	lw	ra,60(sp)
    12f8:	03812403          	lw	s0,56(sp)
    12fc:	03412483          	lw	s1,52(sp)
    1300:	03012903          	lw	s2,48(sp)
    1304:	02c12983          	lw	s3,44(sp)
    1308:	02812a03          	lw	s4,40(sp)
    130c:	04010113          	addi	sp,sp,64
    1310:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1314:	03000593          	li	a1,48
    1318:	fff50537          	lui	a0,0xfff50
    131c:	654000ef          	jal	1970 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1320:	07800593          	li	a1,120
    1324:	fff50537          	lui	a0,0xfff50
    1328:	648000ef          	jal	1970 <neorv32_uart_putc>
    132c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1330:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1334:	0084d7b3          	srl	a5,s1,s0
    1338:	00f7f793          	andi	a5,a5,15
    133c:	00f107b3          	add	a5,sp,a5
    1340:	00c7c583          	lbu	a1,12(a5)
    1344:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1348:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    134c:	624000ef          	jal	1970 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1350:	ff4412e3          	bne	s0,s4,1334 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1354:	f80958e3          	bgez	s2,12e4 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1358:	fff50537          	lui	a0,0xfff50
    135c:	54c000ef          	jal	18a8 <neorv32_uart_available>
    1360:	48051663          	bnez	a0,17ec <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1364:	00100793          	li	a5,1
    1368:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    136c:	3047b073          	csrc	mie,a5
  if (fatal) {
    1370:	f6098ce3          	beqz	s3,12e8 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1374:	fff50537          	lui	a0,0xfff50
    1378:	530000ef          	jal	18a8 <neorv32_uart_available>
    137c:	44051e63          	bnez	a0,17d8 <__neorv32_rte_panic_halt+0x458>

00001380 <__neorv32_rte_panic_halt>:
    asm volatile (
    1380:	10500073          	wfi
    1384:	ffdff06f          	j	1380 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1388:	fff50537          	lui	a0,0xfff50
    138c:	51c000ef          	jal	18a8 <neorv32_uart_available>
    1390:	f60502e3          	beqz	a0,12f4 <__neorv32_rte_panic+0x258>
}
    1394:	03812403          	lw	s0,56(sp)
    1398:	03c12083          	lw	ra,60(sp)
    139c:	03412483          	lw	s1,52(sp)
    13a0:	03012903          	lw	s2,48(sp)
    13a4:	02c12983          	lw	s3,44(sp)
    13a8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    13ac:	000025b7          	lui	a1,0x2
    13b0:	3b458593          	addi	a1,a1,948 # 23b4 <__neorv32_ram_size+0x3b4>
    13b4:	fff50537          	lui	a0,0xfff50
}
    13b8:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    13bc:	5c80006f          	j	1984 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13c0:	fff50537          	lui	a0,0xfff50
    13c4:	4e4000ef          	jal	18a8 <neorv32_uart_available>
    13c8:	44051663          	bnez	a0,1814 <__neorv32_rte_panic_halt+0x494>
    13cc:	00002437          	lui	s0,0x2
    13d0:	3d040413          	addi	s0,s0,976 # 23d0 <__neorv32_ram_size+0x3d0>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    13d4:	00090993          	mv	s3,s2
    13d8:	e81ff06f          	j	1258 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13dc:	fff50537          	lui	a0,0xfff50
    13e0:	4c8000ef          	jal	18a8 <neorv32_uart_available>
    13e4:	e60504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13e8:	000025b7          	lui	a1,0x2
    13ec:	18858593          	addi	a1,a1,392 # 2188 <__neorv32_ram_size+0x188>
    13f0:	fff50537          	lui	a0,0xfff50
    13f4:	590000ef          	jal	1984 <neorv32_uart_puts>
    13f8:	e55ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13fc:	fff50537          	lui	a0,0xfff50
    1400:	4a8000ef          	jal	18a8 <neorv32_uart_available>
    1404:	e40504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1408:	000025b7          	lui	a1,0x2
    140c:	15c58593          	addi	a1,a1,348 # 215c <__neorv32_ram_size+0x15c>
    1410:	fff50537          	lui	a0,0xfff50
    1414:	570000ef          	jal	1984 <neorv32_uart_puts>
    1418:	e35ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    141c:	fff50537          	lui	a0,0xfff50
    1420:	488000ef          	jal	18a8 <neorv32_uart_available>
    1424:	e20504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1428:	000025b7          	lui	a1,0x2
    142c:	17458593          	addi	a1,a1,372 # 2174 <__neorv32_ram_size+0x174>
    1430:	fff50537          	lui	a0,0xfff50
    1434:	550000ef          	jal	1984 <neorv32_uart_puts>
    1438:	e15ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    143c:	fff50537          	lui	a0,0xfff50
    1440:	468000ef          	jal	18a8 <neorv32_uart_available>
    1444:	e00504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1448:	000025b7          	lui	a1,0x2
    144c:	14458593          	addi	a1,a1,324 # 2144 <__neorv32_ram_size+0x144>
    1450:	fff50537          	lui	a0,0xfff50
    1454:	530000ef          	jal	1984 <neorv32_uart_puts>
    1458:	df5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    145c:	fff50537          	lui	a0,0xfff50
    1460:	448000ef          	jal	18a8 <neorv32_uart_available>
    1464:	de0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1468:	000025b7          	lui	a1,0x2
    146c:	1b858593          	addi	a1,a1,440 # 21b8 <__neorv32_ram_size+0x1b8>
    1470:	fff50537          	lui	a0,0xfff50
    1474:	510000ef          	jal	1984 <neorv32_uart_puts>
    1478:	dd5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    147c:	fff50537          	lui	a0,0xfff50
    1480:	428000ef          	jal	18a8 <neorv32_uart_available>
    1484:	dc0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1488:	000025b7          	lui	a1,0x2
    148c:	1d858593          	addi	a1,a1,472 # 21d8 <__neorv32_ram_size+0x1d8>
    1490:	fff50537          	lui	a0,0xfff50
    1494:	4f0000ef          	jal	1984 <neorv32_uart_puts>
    1498:	db5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    149c:	fff50537          	lui	a0,0xfff50
    14a0:	408000ef          	jal	18a8 <neorv32_uart_available>
    14a4:	da0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14a8:	000025b7          	lui	a1,0x2
    14ac:	1a458593          	addi	a1,a1,420 # 21a4 <__neorv32_ram_size+0x1a4>
    14b0:	fff50537          	lui	a0,0xfff50
    14b4:	4d0000ef          	jal	1984 <neorv32_uart_puts>
    14b8:	d95ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14bc:	fff50537          	lui	a0,0xfff50
    14c0:	3e8000ef          	jal	18a8 <neorv32_uart_available>
    14c4:	d80504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14c8:	000025b7          	lui	a1,0x2
    14cc:	22458593          	addi	a1,a1,548 # 2224 <__neorv32_ram_size+0x224>
    14d0:	fff50537          	lui	a0,0xfff50
    14d4:	4b0000ef          	jal	1984 <neorv32_uart_puts>
    14d8:	d75ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14dc:	fff50537          	lui	a0,0xfff50
    14e0:	3c8000ef          	jal	18a8 <neorv32_uart_available>
    14e4:	d60504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14e8:	000025b7          	lui	a1,0x2
    14ec:	21058593          	addi	a1,a1,528 # 2210 <__neorv32_ram_size+0x210>
    14f0:	fff50537          	lui	a0,0xfff50
    14f4:	490000ef          	jal	1984 <neorv32_uart_puts>
    14f8:	d55ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14fc:	fff50537          	lui	a0,0xfff50
    1500:	3a8000ef          	jal	18a8 <neorv32_uart_available>
    1504:	d40504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1508:	000025b7          	lui	a1,0x2
    150c:	33858593          	addi	a1,a1,824 # 2338 <__neorv32_ram_size+0x338>
    1510:	fff50537          	lui	a0,0xfff50
    1514:	470000ef          	jal	1984 <neorv32_uart_puts>
    1518:	d35ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    151c:	fff50537          	lui	a0,0xfff50
    1520:	388000ef          	jal	18a8 <neorv32_uart_available>
    1524:	d20504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1528:	000025b7          	lui	a1,0x2
    152c:	26058593          	addi	a1,a1,608 # 2260 <__neorv32_ram_size+0x260>
    1530:	fff50537          	lui	a0,0xfff50
    1534:	450000ef          	jal	1984 <neorv32_uart_puts>
    1538:	d15ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    153c:	fff50537          	lui	a0,0xfff50
    1540:	368000ef          	jal	18a8 <neorv32_uart_available>
    1544:	d00504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1548:	000025b7          	lui	a1,0x2
    154c:	32858593          	addi	a1,a1,808 # 2328 <__neorv32_ram_size+0x328>
    1550:	fff50537          	lui	a0,0xfff50
    1554:	430000ef          	jal	1984 <neorv32_uart_puts>
    1558:	cf5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    155c:	fff50537          	lui	a0,0xfff50
    1560:	348000ef          	jal	18a8 <neorv32_uart_available>
    1564:	ce0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1568:	000025b7          	lui	a1,0x2
    156c:	25058593          	addi	a1,a1,592 # 2250 <__neorv32_ram_size+0x250>
    1570:	fff50537          	lui	a0,0xfff50
    1574:	410000ef          	jal	1984 <neorv32_uart_puts>
    1578:	cd5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    157c:	fff50537          	lui	a0,0xfff50
    1580:	328000ef          	jal	18a8 <neorv32_uart_available>
    1584:	cc0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1588:	000025b7          	lui	a1,0x2
    158c:	23c58593          	addi	a1,a1,572 # 223c <__neorv32_ram_size+0x23c>
    1590:	fff50537          	lui	a0,0xfff50
    1594:	3f0000ef          	jal	1984 <neorv32_uart_puts>
    1598:	cb5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    159c:	fff50537          	lui	a0,0xfff50
    15a0:	308000ef          	jal	18a8 <neorv32_uart_available>
    15a4:	ca0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15a8:	000025b7          	lui	a1,0x2
    15ac:	31458593          	addi	a1,a1,788 # 2314 <__neorv32_ram_size+0x314>
    15b0:	fff50537          	lui	a0,0xfff50
    15b4:	3d0000ef          	jal	1984 <neorv32_uart_puts>
    15b8:	c95ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15bc:	fff50537          	lui	a0,0xfff50
    15c0:	2e8000ef          	jal	18a8 <neorv32_uart_available>
    15c4:	c80504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15c8:	000025b7          	lui	a1,0x2
    15cc:	30458593          	addi	a1,a1,772 # 2304 <__neorv32_ram_size+0x304>
    15d0:	fff50537          	lui	a0,0xfff50
    15d4:	3b0000ef          	jal	1984 <neorv32_uart_puts>
    15d8:	c75ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15dc:	fff50537          	lui	a0,0xfff50
    15e0:	2c8000ef          	jal	18a8 <neorv32_uart_available>
    15e4:	c60504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15e8:	000025b7          	lui	a1,0x2
    15ec:	2f458593          	addi	a1,a1,756 # 22f4 <__neorv32_ram_size+0x2f4>
    15f0:	fff50537          	lui	a0,0xfff50
    15f4:	390000ef          	jal	1984 <neorv32_uart_puts>
    15f8:	c55ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15fc:	fff50537          	lui	a0,0xfff50
    1600:	2a8000ef          	jal	18a8 <neorv32_uart_available>
    1604:	c40504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1608:	000025b7          	lui	a1,0x2
    160c:	2e458593          	addi	a1,a1,740 # 22e4 <__neorv32_ram_size+0x2e4>
    1610:	fff50537          	lui	a0,0xfff50
    1614:	370000ef          	jal	1984 <neorv32_uart_puts>
    1618:	c35ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    161c:	fff50537          	lui	a0,0xfff50
    1620:	288000ef          	jal	18a8 <neorv32_uart_available>
    1624:	c20504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1628:	000025b7          	lui	a1,0x2
    162c:	2d458593          	addi	a1,a1,724 # 22d4 <__neorv32_ram_size+0x2d4>
    1630:	fff50537          	lui	a0,0xfff50
    1634:	350000ef          	jal	1984 <neorv32_uart_puts>
    1638:	c15ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    163c:	fff50537          	lui	a0,0xfff50
    1640:	268000ef          	jal	18a8 <neorv32_uart_available>
    1644:	c00504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1648:	000025b7          	lui	a1,0x2
    164c:	2c458593          	addi	a1,a1,708 # 22c4 <__neorv32_ram_size+0x2c4>
    1650:	fff50537          	lui	a0,0xfff50
    1654:	330000ef          	jal	1984 <neorv32_uart_puts>
    1658:	bf5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    165c:	fff50537          	lui	a0,0xfff50
    1660:	248000ef          	jal	18a8 <neorv32_uart_available>
    1664:	be0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1668:	000025b7          	lui	a1,0x2
    166c:	2b458593          	addi	a1,a1,692 # 22b4 <__neorv32_ram_size+0x2b4>
    1670:	fff50537          	lui	a0,0xfff50
    1674:	310000ef          	jal	1984 <neorv32_uart_puts>
    1678:	bd5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    167c:	fff50537          	lui	a0,0xfff50
    1680:	228000ef          	jal	18a8 <neorv32_uart_available>
    1684:	bc0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1688:	000025b7          	lui	a1,0x2
    168c:	2a458593          	addi	a1,a1,676 # 22a4 <__neorv32_ram_size+0x2a4>
    1690:	fff50537          	lui	a0,0xfff50
    1694:	2f0000ef          	jal	1984 <neorv32_uart_puts>
    1698:	bb5ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    169c:	fff50537          	lui	a0,0xfff50
    16a0:	208000ef          	jal	18a8 <neorv32_uart_available>
    16a4:	ba0504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16a8:	000025b7          	lui	a1,0x2
    16ac:	29058593          	addi	a1,a1,656 # 2290 <__neorv32_ram_size+0x290>
    16b0:	fff50537          	lui	a0,0xfff50
    16b4:	2d0000ef          	jal	1984 <neorv32_uart_puts>
    16b8:	b95ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16bc:	fff50537          	lui	a0,0xfff50
    16c0:	1e8000ef          	jal	18a8 <neorv32_uart_available>
    16c4:	b80504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16c8:	000025b7          	lui	a1,0x2
    16cc:	28058593          	addi	a1,a1,640 # 2280 <__neorv32_ram_size+0x280>
    16d0:	fff50537          	lui	a0,0xfff50
    16d4:	2b0000ef          	jal	1984 <neorv32_uart_puts>
    16d8:	b75ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16dc:	fff50537          	lui	a0,0xfff50
    16e0:	1c8000ef          	jal	18a8 <neorv32_uart_available>
    16e4:	b60504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e8:	000025b7          	lui	a1,0x2
    16ec:	27058593          	addi	a1,a1,624 # 2270 <__neorv32_ram_size+0x270>
    16f0:	fff50537          	lui	a0,0xfff50
    16f4:	290000ef          	jal	1984 <neorv32_uart_puts>
    16f8:	b55ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	1a8000ef          	jal	18a8 <neorv32_uart_available>
    1704:	b40504e3          	beqz	a0,124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1708:	000025b7          	lui	a1,0x2
    170c:	1f858593          	addi	a1,a1,504 # 21f8 <__neorv32_ram_size+0x1f8>
    1710:	fff50537          	lui	a0,0xfff50
    1714:	270000ef          	jal	1984 <neorv32_uart_puts>
    1718:	b35ff06f          	j	124c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    171c:	03000593          	li	a1,48
    1720:	fff50537          	lui	a0,0xfff50
    1724:	24c000ef          	jal	1970 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1728:	07800593          	li	a1,120
    172c:	fff50537          	lui	a0,0xfff50
    1730:	240000ef          	jal	1970 <neorv32_uart_putc>
    1734:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1738:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    173c:	009957b3          	srl	a5,s2,s1
    1740:	00f7f793          	andi	a5,a5,15
    1744:	00f107b3          	add	a5,sp,a5
    1748:	00c7c583          	lbu	a1,12(a5)
    174c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1750:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1754:	21c000ef          	jal	1970 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1758:	ff3492e3          	bne	s1,s3,173c <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    175c:	00100993          	li	s3,1
    1760:	af9ff06f          	j	1258 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1764:	000025b7          	lui	a1,0x2
    1768:	36458593          	addi	a1,a1,868 # 2364 <__neorv32_ram_size+0x364>
    176c:	fff50537          	lui	a0,0xfff50
    1770:	214000ef          	jal	1984 <neorv32_uart_puts>
    1774:	b35ff06f          	j	12a8 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1778:	03000593          	li	a1,48
    177c:	fff50537          	lui	a0,0xfff50
    1780:	03512223          	sw	s5,36(sp)
    1784:	1ec000ef          	jal	1970 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1788:	07800593          	li	a1,120
    178c:	fff50537          	lui	a0,0xfff50
    1790:	1e0000ef          	jal	1970 <neorv32_uart_putc>
    1794:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1798:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    179c:	009a57b3          	srl	a5,s4,s1
    17a0:	00f7f793          	andi	a5,a5,15
    17a4:	00f107b3          	add	a5,sp,a5
    17a8:	00c7c583          	lbu	a1,12(a5)
    17ac:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    17b0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    17b4:	1bc000ef          	jal	1970 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    17b8:	ff5492e3          	bne	s1,s5,179c <__neorv32_rte_panic_halt+0x41c>
    17bc:	02412a83          	lw	s5,36(sp)
    17c0:	addff06f          	j	129c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    17c4:	000025b7          	lui	a1,0x2
    17c8:	35c58593          	addi	a1,a1,860 # 235c <__neorv32_ram_size+0x35c>
    17cc:	fff50537          	lui	a0,0xfff50
    17d0:	1b4000ef          	jal	1984 <neorv32_uart_puts>
    17d4:	a91ff06f          	j	1264 <__neorv32_rte_panic+0x1c8>
    17d8:	000025b7          	lui	a1,0x2
    17dc:	38458593          	addi	a1,a1,900 # 2384 <__neorv32_ram_size+0x384>
    17e0:	fff50537          	lui	a0,0xfff50
    17e4:	1a0000ef          	jal	1984 <neorv32_uart_puts>
    17e8:	b99ff06f          	j	1380 <__neorv32_rte_panic_halt>
    17ec:	000025b7          	lui	a1,0x2
    17f0:	36c58593          	addi	a1,a1,876 # 236c <__neorv32_ram_size+0x36c>
    17f4:	fff50537          	lui	a0,0xfff50
    17f8:	18c000ef          	jal	1984 <neorv32_uart_puts>
    17fc:	b69ff06f          	j	1364 <__neorv32_rte_panic+0x2c8>
    1800:	000025b7          	lui	a1,0x2
    1804:	34858593          	addi	a1,a1,840 # 2348 <__neorv32_ram_size+0x348>
    1808:	fff50537          	lui	a0,0xfff50
    180c:	178000ef          	jal	1984 <neorv32_uart_puts>
    1810:	9c1ff06f          	j	11d0 <__neorv32_rte_panic+0x134>
    1814:	000025b7          	lui	a1,0x2
    1818:	0f458593          	addi	a1,a1,244 # 20f4 <__neorv32_ram_size+0xf4>
    181c:	fff50537          	lui	a0,0xfff50
    1820:	164000ef          	jal	1984 <neorv32_uart_puts>
    1824:	ba9ff06f          	j	13cc <__neorv32_rte_panic_halt+0x4c>
    1828:	000025b7          	lui	a1,0x2
    182c:	11058593          	addi	a1,a1,272 # 2110 <__neorv32_ram_size+0x110>
    1830:	fff50537          	lui	a0,0xfff50
    1834:	150000ef          	jal	1984 <neorv32_uart_puts>
    1838:	a15ff06f          	j	124c <__neorv32_rte_panic+0x1b0>

0000183c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    183c:	000027b7          	lui	a5,0x2
    1840:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x480>
    1844:	30079073          	csrw	mstatus,a5
    1848:	00000793          	li	a5,0
    184c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1850:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1854:	02079e63          	bnez	a5,1890 <neorv32_rte_setup+0x54>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1858:	000015b7          	lui	a1,0x1
    185c:	09c58593          	addi	a1,a1,156 # 109c <__neorv32_rte_panic>
    1860:	be418613          	addi	a2,gp,-1052 # 800003e4 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1864:	00000713          	li	a4,0
    1868:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    186c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1870:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1874:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1878:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    187c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1880:	00f607b3          	add	a5,a2,a5
    1884:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1888:	00170713          	addi	a4,a4,1
    188c:	fea710e3          	bne	a4,a0,186c <neorv32_rte_setup+0x30>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1890:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1894:	000017b7          	lui	a5,0x1
    1898:	f5478793          	addi	a5,a5,-172 # f54 <__neorv32_rte_core>
    189c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    18a0:	30579073          	csrw	mtvec,a5
}
    18a4:	00008067          	ret

000018a8 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    18a8:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    18ac:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    18b0:	02e50463          	beq	a0,a4,18d8 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    18b4:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    18b8:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    18bc:	00e78463          	beq	a5,a4,18c4 <neorv32_uart_available+0x1c>
  }
}
    18c0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    18c4:	fffe07b7          	lui	a5,0xfffe0
    18c8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    18cc:	020007b7          	lui	a5,0x2000
    18d0:	00f57533          	and	a0,a0,a5
}
    18d4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    18d8:	fffe07b7          	lui	a5,0xfffe0
    18dc:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    18e0:	000207b7          	lui	a5,0x20
    18e4:	00f57533          	and	a0,a0,a5
    18e8:	00008067          	ret

000018ec <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    18ec:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    18f0:	fffe07b7          	lui	a5,0xfffe0
    18f4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    18f8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    18fc:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1900:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1904:	3ff00593          	li	a1,1023
    1908:	00f5ea63          	bltu	a1,a5,191c <neorv32_uart_setup+0x30>
    190c:	0300006f          	j	193c <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1910:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1914:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1918:	00f5fe63          	bgeu	a1,a5,1934 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    191c:	ffe68713          	addi	a4,a3,-2
    1920:	ffd77713          	andi	a4,a4,-3
    1924:	fe0706e3          	beqz	a4,1910 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1928:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    192c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1930:	fef5e6e3          	bltu	a1,a5,191c <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1934:	00369693          	slli	a3,a3,0x3
    1938:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    193c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1940:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1944:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1948:	3ff7f793          	andi	a5,a5,1023
    194c:	00d66633          	or	a2,a2,a3
    1950:	00679793          	slli	a5,a5,0x6
    1954:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1958:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    195c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1960:	00d50463          	beq	a0,a3,1968 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1964:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1968:	00e52023          	sw	a4,0(a0)
}
    196c:	00008067          	ret

00001970 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1970:	00052783          	lw	a5,0(a0)
    1974:	00c79713          	slli	a4,a5,0xc
    1978:	fe075ce3          	bgez	a4,1970 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    197c:	00b52223          	sw	a1,4(a0)
}
    1980:	00008067          	ret

00001984 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1984:	0005c683          	lbu	a3,0(a1)
    1988:	02068863          	beqz	a3,19b8 <neorv32_uart_puts+0x34>
    198c:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1990:	00d00813          	li	a6,13
    if (c == '\n') {
    1994:	00a00593          	li	a1,10
    1998:	02b68263          	beq	a3,a1,19bc <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    199c:	00052783          	lw	a5,0(a0)
    19a0:	00c79713          	slli	a4,a5,0xc
    19a4:	fe075ce3          	bgez	a4,199c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    19a8:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    19ac:	00064683          	lbu	a3,0(a2)
    19b0:	00160613          	addi	a2,a2,1
    19b4:	fe0692e3          	bnez	a3,1998 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    19b8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    19bc:	00052783          	lw	a5,0(a0)
    19c0:	00c79713          	slli	a4,a5,0xc
    19c4:	fe075ce3          	bgez	a4,19bc <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    19c8:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    19cc:	fd1ff06f          	j	199c <neorv32_uart_puts+0x18>

000019d0 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    19d0:	fa010113          	addi	sp,sp,-96
    19d4:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    19d8:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    19dc:	00012e23          	sw	zero,28(sp)
    19e0:	02012023          	sw	zero,32(sp)
    19e4:	02012223          	sw	zero,36(sp)
    19e8:	02012423          	sw	zero,40(sp)
    19ec:	02012623          	sw	zero,44(sp)
    19f0:	02012823          	sw	zero,48(sp)
    19f4:	02012a23          	sw	zero,52(sp)
    19f8:	02012c23          	sw	zero,56(sp)
    19fc:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1a00:	0a070e63          	beqz	a4,1abc <neorv32_uart_vprintf+0xec>
    1a04:	05212823          	sw	s2,80(sp)
    1a08:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1a0c:	00002937          	lui	s2,0x2
      switch (c) {
    1a10:	000029b7          	lui	s3,0x2
    1a14:	04812c23          	sw	s0,88(sp)
    1a18:	04912a23          	sw	s1,84(sp)
    1a1c:	05412423          	sw	s4,72(sp)
    1a20:	00060813          	mv	a6,a2
    1a24:	05512223          	sw	s5,68(sp)
    1a28:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1a2c:	60d90913          	addi	s2,s2,1549 # 260d <_ctype_+0x1>
      switch (c) {
    1a30:	5b498993          	addi	s3,s3,1460 # 25b4 <vww_filters+0x17c>
  while ((c = *format++)) {
    1a34:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1a38:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1a3c:	00a00a13          	li	s4,10
    if (c == '%') {
    1a40:	0c971063          	bne	a4,s1,1b00 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1a44:	0015c783          	lbu	a5,1(a1)
    1a48:	00100693          	li	a3,1
    1a4c:	00258a93          	addi	s5,a1,2
    1a50:	01278733          	add	a4,a5,s2
    1a54:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1a58:	00377713          	andi	a4,a4,3
    1a5c:	0cd70063          	beq	a4,a3,1b1c <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1a60:	02978063          	beq	a5,s1,1a80 <neorv32_uart_vprintf+0xb0>
    1a64:	f9d78713          	addi	a4,a5,-99
    1a68:	01500693          	li	a3,21
    1a6c:	04e6ee63          	bltu	a3,a4,1ac8 <neorv32_uart_vprintf+0xf8>
    1a70:	00271713          	slli	a4,a4,0x2
    1a74:	01370733          	add	a4,a4,s3
    1a78:	00072703          	lw	a4,0(a4)
    1a7c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a80:	00042783          	lw	a5,0(s0)
    1a84:	00c79713          	slli	a4,a5,0xc
    1a88:	fe075ce3          	bgez	a4,1a80 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a8c:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1a90:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a94:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1a98:	0005c703          	lbu	a4,0(a1)
    1a9c:	00158613          	addi	a2,a1,1
    1aa0:	fa0710e3          	bnez	a4,1a40 <neorv32_uart_vprintf+0x70>
    1aa4:	05812403          	lw	s0,88(sp)
    1aa8:	05412483          	lw	s1,84(sp)
    1aac:	05012903          	lw	s2,80(sp)
    1ab0:	04c12983          	lw	s3,76(sp)
    1ab4:	04812a03          	lw	s4,72(sp)
    1ab8:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1abc:	05c12083          	lw	ra,92(sp)
    1ac0:	06010113          	addi	sp,sp,96
    1ac4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ac8:	00042703          	lw	a4,0(s0)
    1acc:	00c71693          	slli	a3,a4,0xc
    1ad0:	fe06dce3          	bgez	a3,1ac8 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ad4:	02500713          	li	a4,37
    1ad8:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1adc:	00042703          	lw	a4,0(s0)
    1ae0:	00c71693          	slli	a3,a4,0xc
    1ae4:	fe06dce3          	bgez	a3,1adc <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ae8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1aec:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1af0:	0005c703          	lbu	a4,0(a1)
    1af4:	00158613          	addi	a2,a1,1
    1af8:	fa0706e3          	beqz	a4,1aa4 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1afc:	f49704e3          	beq	a4,s1,1a44 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1b00:	25470263          	beq	a4,s4,1d44 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b04:	00042783          	lw	a5,0(s0)
    1b08:	00c79693          	slli	a3,a5,0xc
    1b0c:	fe06dce3          	bgez	a3,1b04 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b10:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1b14:	00060593          	mv	a1,a2
    1b18:	fd9ff06f          	j	1af0 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1b1c:	02078793          	addi	a5,a5,32
      switch (c) {
    1b20:	0ff7f793          	zext.b	a5,a5
    1b24:	f3dff06f          	j	1a60 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b28:	00082583          	lw	a1,0(a6)
    1b2c:	00480893          	addi	a7,a6,4
    1b30:	01000613          	li	a2,16
    1b34:	01c10513          	addi	a0,sp,28
    1b38:	01112623          	sw	a7,12(sp)
    1b3c:	b60ff0ef          	jal	e9c <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1b40:	01c10513          	addi	a0,sp,28
    1b44:	414000ef          	jal	1f58 <strlen>
          while (i--) { // add leading zeros
    1b48:	00800793          	li	a5,8
    1b4c:	00c12883          	lw	a7,12(sp)
    1b50:	02f50663          	beq	a0,a5,1b7c <neorv32_uart_vprintf+0x1ac>
    1b54:	00700693          	li	a3,7
    1b58:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b5c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1b60:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b64:	00042783          	lw	a5,0(s0)
    1b68:	00c79713          	slli	a4,a5,0xc
    1b6c:	fe075ce3          	bgez	a4,1b64 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b70:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1b74:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1b78:	fec696e3          	bne	a3,a2,1b64 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1b7c:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b80:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1b84:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1b88:	f60684e3          	beqz	a3,1af0 <neorv32_uart_vprintf+0x120>
    1b8c:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1b90:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b94:	00d00513          	li	a0,13
    if (c == '\n') {
    1b98:	02b68663          	beq	a3,a1,1bc4 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b9c:	00042783          	lw	a5,0(s0)
    1ba0:	00c79713          	slli	a4,a5,0xc
    1ba4:	fe075ce3          	bgez	a4,1b9c <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1ba8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bac:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1bb0:	fff64683          	lbu	a3,-1(a2)
    1bb4:	fe0692e3          	bnez	a3,1b98 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1bb8:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1bbc:	000a8593          	mv	a1,s5
    1bc0:	f31ff06f          	j	1af0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bc4:	00042783          	lw	a5,0(s0)
    1bc8:	00c79713          	slli	a4,a5,0xc
    1bcc:	fe075ce3          	bgez	a4,1bc4 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bd0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bd4:	fc9ff06f          	j	1b9c <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1bd8:	00082583          	lw	a1,0(a6)
    1bdc:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1be0:	1605ce63          	bltz	a1,1d5c <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1be4:	00a00613          	li	a2,10
    1be8:	01c10513          	addi	a0,sp,28
    1bec:	01112623          	sw	a7,12(sp)
    1bf0:	aacff0ef          	jal	e9c <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1bf4:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1bf8:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1bfc:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1c00:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c04:	ee0686e3          	beqz	a3,1af0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1c08:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1c0c:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c10:	00d00513          	li	a0,13
    if (c == '\n') {
    1c14:	02b68263          	beq	a3,a1,1c38 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c18:	00042783          	lw	a5,0(s0)
    1c1c:	00c79713          	slli	a4,a5,0xc
    1c20:	fe075ce3          	bgez	a4,1c18 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1c24:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c28:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c2c:	fff64683          	lbu	a3,-1(a2)
    1c30:	f80684e3          	beqz	a3,1bb8 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1c34:	feb692e3          	bne	a3,a1,1c18 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c38:	00042783          	lw	a5,0(s0)
    1c3c:	00c79713          	slli	a4,a5,0xc
    1c40:	fe075ce3          	bgez	a4,1c38 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c44:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c48:	fd1ff06f          	j	1c18 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1c4c:	00082683          	lw	a3,0(a6)
    1c50:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c54:	00042783          	lw	a5,0(s0)
    1c58:	00c79713          	slli	a4,a5,0xc
    1c5c:	fe075ce3          	bgez	a4,1c54 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c60:	0ff6f793          	zext.b	a5,a3
    1c64:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1c68:	000a8593          	mv	a1,s5
          break;
    1c6c:	e85ff06f          	j	1af0 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1c70:	00082583          	lw	a1,0(a6)
    1c74:	00480893          	addi	a7,a6,4
    1c78:	00a00613          	li	a2,10
    1c7c:	01c10513          	addi	a0,sp,28
    1c80:	01112623          	sw	a7,12(sp)
    1c84:	a18ff0ef          	jal	e9c <neorv32_aux_itoa>
    1c88:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1c8c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1c90:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1c94:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c98:	e4068ce3          	beqz	a3,1af0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1c9c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1ca0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ca4:	00d00513          	li	a0,13
    if (c == '\n') {
    1ca8:	02b68263          	beq	a3,a1,1ccc <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cac:	00042783          	lw	a5,0(s0)
    1cb0:	00c79713          	slli	a4,a5,0xc
    1cb4:	fe075ce3          	bgez	a4,1cac <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1cb8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cbc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1cc0:	fff64683          	lbu	a3,-1(a2)
    1cc4:	ee068ae3          	beqz	a3,1bb8 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1cc8:	feb692e3          	bne	a3,a1,1cac <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ccc:	00042783          	lw	a5,0(s0)
    1cd0:	00c79713          	slli	a4,a5,0xc
    1cd4:	fe075ce3          	bgez	a4,1ccc <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cd8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cdc:	fd1ff06f          	j	1cac <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1ce0:	00082783          	lw	a5,0(a6)
    1ce4:	00480513          	addi	a0,a6,4
    1ce8:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1cec:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1cf0:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1cf4:	de068ee3          	beqz	a3,1af0 <neorv32_uart_vprintf+0x120>
    1cf8:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1cfc:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d00:	00d00813          	li	a6,13
    if (c == '\n') {
    1d04:	02b68663          	beq	a3,a1,1d30 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d08:	00042783          	lw	a5,0(s0)
    1d0c:	00c79713          	slli	a4,a5,0xc
    1d10:	fe075ce3          	bgez	a4,1d08 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d14:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1d18:	00064683          	lbu	a3,0(a2)
    1d1c:	00160613          	addi	a2,a2,1
    1d20:	fe0692e3          	bnez	a3,1d04 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1d24:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1d28:	000a8593          	mv	a1,s5
    1d2c:	dc5ff06f          	j	1af0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d30:	00042783          	lw	a5,0(s0)
    1d34:	00c79713          	slli	a4,a5,0xc
    1d38:	fe075ce3          	bgez	a4,1d30 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d3c:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d40:	fc9ff06f          	j	1d08 <neorv32_uart_vprintf+0x338>
    1d44:	00042783          	lw	a5,0(s0)
    1d48:	00c79693          	slli	a3,a5,0xc
    1d4c:	fe06dce3          	bgez	a3,1d44 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d50:	00d00793          	li	a5,13
    1d54:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d58:	dadff06f          	j	1b04 <neorv32_uart_vprintf+0x134>
            n = -n;
    1d5c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d60:	00042783          	lw	a5,0(s0)
    1d64:	00c79713          	slli	a4,a5,0xc
    1d68:	fe075ce3          	bgez	a4,1d60 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d6c:	02d00793          	li	a5,45
    1d70:	00f42223          	sw	a5,4(s0)
    1d74:	e71ff06f          	j	1be4 <neorv32_uart_vprintf+0x214>

00001d78 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d78:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1d7c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d80:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d84:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d88:	00112e23          	sw	ra,28(sp)
    1d8c:	02d12623          	sw	a3,44(sp)
    1d90:	02e12823          	sw	a4,48(sp)
    1d94:	02f12a23          	sw	a5,52(sp)
    1d98:	03012c23          	sw	a6,56(sp)
    1d9c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1da0:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1da4:	c2dff0ef          	jal	19d0 <neorv32_uart_vprintf>
  va_end(args);
}
    1da8:	01c12083          	lw	ra,28(sp)
    1dac:	04010113          	addi	sp,sp,64
    1db0:	00008067          	ret

00001db4 <memset>:
    1db4:	01f00793          	li	a5,31
    1db8:	00050693          	mv	a3,a0
    1dbc:	10c7f463          	bgeu	a5,a2,1ec4 <memset+0x110>
    1dc0:	0036f713          	andi	a4,a3,3
    1dc4:	02070663          	beqz	a4,1df0 <memset+0x3c>
    1dc8:	00000297          	auipc	t0,0x0
    1dcc:	00271313          	slli	t1,a4,0x2
    1dd0:	006282b3          	add	t0,t0,t1
    1dd4:	00008313          	mv	t1,ra
    1dd8:	17c280e7          	jalr	380(t0) # 1f44 <memset+0x190>
    1ddc:	00030093          	mv	ra,t1
    1de0:	ffc70713          	addi	a4,a4,-4
    1de4:	00e60633          	add	a2,a2,a4
    1de8:	40e686b3          	sub	a3,a3,a4
    1dec:	0cc7fc63          	bgeu	a5,a2,1ec4 <memset+0x110>
    1df0:	00059463          	bnez	a1,1df8 <memset+0x44>
    1df4:	0180006f          	j	1e0c <memset+0x58>
    1df8:	0ff5f593          	zext.b	a1,a1
    1dfc:	00859293          	slli	t0,a1,0x8
    1e00:	0055e5b3          	or	a1,a1,t0
    1e04:	01059293          	slli	t0,a1,0x10
    1e08:	0055e5b3          	or	a1,a1,t0
    1e0c:	ffc67293          	andi	t0,a2,-4
    1e10:	00568333          	add	t1,a3,t0
    1e14:	07c2f293          	andi	t0,t0,124
    1e18:	00028e63          	beqz	t0,1e34 <memset+0x80>
    1e1c:	405002b3          	neg	t0,t0
    1e20:	08028293          	addi	t0,t0,128
    1e24:	405686b3          	sub	a3,a3,t0
    1e28:	00000397          	auipc	t2,0x0
    1e2c:	005383b3          	add	t2,t2,t0
    1e30:	00c38067          	jr	12(t2) # 1e34 <memset+0x80>
    1e34:	00b6a023          	sw	a1,0(a3)
    1e38:	00b6a223          	sw	a1,4(a3)
    1e3c:	00b6a423          	sw	a1,8(a3)
    1e40:	00b6a623          	sw	a1,12(a3)
    1e44:	00b6a823          	sw	a1,16(a3)
    1e48:	00b6aa23          	sw	a1,20(a3)
    1e4c:	00b6ac23          	sw	a1,24(a3)
    1e50:	00b6ae23          	sw	a1,28(a3)
    1e54:	02b6a023          	sw	a1,32(a3)
    1e58:	02b6a223          	sw	a1,36(a3)
    1e5c:	02b6a423          	sw	a1,40(a3)
    1e60:	02b6a623          	sw	a1,44(a3)
    1e64:	02b6a823          	sw	a1,48(a3)
    1e68:	02b6aa23          	sw	a1,52(a3)
    1e6c:	02b6ac23          	sw	a1,56(a3)
    1e70:	02b6ae23          	sw	a1,60(a3)
    1e74:	04b6a023          	sw	a1,64(a3)
    1e78:	04b6a223          	sw	a1,68(a3)
    1e7c:	04b6a423          	sw	a1,72(a3)
    1e80:	04b6a623          	sw	a1,76(a3)
    1e84:	04b6a823          	sw	a1,80(a3)
    1e88:	04b6aa23          	sw	a1,84(a3)
    1e8c:	04b6ac23          	sw	a1,88(a3)
    1e90:	04b6ae23          	sw	a1,92(a3)
    1e94:	06b6a023          	sw	a1,96(a3)
    1e98:	06b6a223          	sw	a1,100(a3)
    1e9c:	06b6a423          	sw	a1,104(a3)
    1ea0:	06b6a623          	sw	a1,108(a3)
    1ea4:	06b6a823          	sw	a1,112(a3)
    1ea8:	06b6aa23          	sw	a1,116(a3)
    1eac:	06b6ac23          	sw	a1,120(a3)
    1eb0:	06b6ae23          	sw	a1,124(a3)
    1eb4:	08068693          	addi	a3,a3,128
    1eb8:	f666eee3          	bltu	a3,t1,1e34 <memset+0x80>
    1ebc:	00367613          	andi	a2,a2,3
    1ec0:	08060a63          	beqz	a2,1f54 <memset+0x1a0>
    1ec4:	00000297          	auipc	t0,0x0
    1ec8:	40c78633          	sub	a2,a5,a2
    1ecc:	00261613          	slli	a2,a2,0x2
    1ed0:	00c282b3          	add	t0,t0,a2
    1ed4:	01428067          	jr	20(t0) # 1ed8 <memset+0x124>
    1ed8:	00b68f23          	sb	a1,30(a3)
    1edc:	00b68ea3          	sb	a1,29(a3)
    1ee0:	00b68e23          	sb	a1,28(a3)
    1ee4:	00b68da3          	sb	a1,27(a3)
    1ee8:	00b68d23          	sb	a1,26(a3)
    1eec:	00b68ca3          	sb	a1,25(a3)
    1ef0:	00b68c23          	sb	a1,24(a3)
    1ef4:	00b68ba3          	sb	a1,23(a3)
    1ef8:	00b68b23          	sb	a1,22(a3)
    1efc:	00b68aa3          	sb	a1,21(a3)
    1f00:	00b68a23          	sb	a1,20(a3)
    1f04:	00b689a3          	sb	a1,19(a3)
    1f08:	00b68923          	sb	a1,18(a3)
    1f0c:	00b688a3          	sb	a1,17(a3)
    1f10:	00b68823          	sb	a1,16(a3)
    1f14:	00b687a3          	sb	a1,15(a3)
    1f18:	00b68723          	sb	a1,14(a3)
    1f1c:	00b686a3          	sb	a1,13(a3)
    1f20:	00b68623          	sb	a1,12(a3)
    1f24:	00b685a3          	sb	a1,11(a3)
    1f28:	00b68523          	sb	a1,10(a3)
    1f2c:	00b684a3          	sb	a1,9(a3)
    1f30:	00b68423          	sb	a1,8(a3)
    1f34:	00b683a3          	sb	a1,7(a3)
    1f38:	00b68323          	sb	a1,6(a3)
    1f3c:	00b682a3          	sb	a1,5(a3)
    1f40:	00b68223          	sb	a1,4(a3)
    1f44:	00b681a3          	sb	a1,3(a3)
    1f48:	00b68123          	sb	a1,2(a3)
    1f4c:	00b680a3          	sb	a1,1(a3)
    1f50:	00b68023          	sb	a1,0(a3)
    1f54:	00008067          	ret

00001f58 <strlen>:
    1f58:	00357793          	andi	a5,a0,3
    1f5c:	00050713          	mv	a4,a0
    1f60:	04079c63          	bnez	a5,1fb8 <strlen+0x60>
    1f64:	7f7f86b7          	lui	a3,0x7f7f8
    1f68:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    1f6c:	fff00593          	li	a1,-1
    1f70:	00072603          	lw	a2,0(a4)
    1f74:	00470713          	addi	a4,a4,4
    1f78:	00d677b3          	and	a5,a2,a3
    1f7c:	00d787b3          	add	a5,a5,a3
    1f80:	00c7e7b3          	or	a5,a5,a2
    1f84:	00d7e7b3          	or	a5,a5,a3
    1f88:	feb784e3          	beq	a5,a1,1f70 <strlen+0x18>
    1f8c:	ffc74683          	lbu	a3,-4(a4)
    1f90:	40a707b3          	sub	a5,a4,a0
    1f94:	04068463          	beqz	a3,1fdc <strlen+0x84>
    1f98:	ffd74683          	lbu	a3,-3(a4)
    1f9c:	02068c63          	beqz	a3,1fd4 <strlen+0x7c>
    1fa0:	ffe74503          	lbu	a0,-2(a4)
    1fa4:	00a03533          	snez	a0,a0
    1fa8:	00f50533          	add	a0,a0,a5
    1fac:	ffe50513          	addi	a0,a0,-2
    1fb0:	00008067          	ret
    1fb4:	fa0688e3          	beqz	a3,1f64 <strlen+0xc>
    1fb8:	00074783          	lbu	a5,0(a4)
    1fbc:	00170713          	addi	a4,a4,1
    1fc0:	00377693          	andi	a3,a4,3
    1fc4:	fe0798e3          	bnez	a5,1fb4 <strlen+0x5c>
    1fc8:	40a70733          	sub	a4,a4,a0
    1fcc:	fff70513          	addi	a0,a4,-1
    1fd0:	00008067          	ret
    1fd4:	ffd78513          	addi	a0,a5,-3
    1fd8:	00008067          	ret
    1fdc:	ffc78513          	addi	a0,a5,-4
    1fe0:	00008067          	ret
