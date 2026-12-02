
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <neorv32_rte_setup+0x40>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	66838393          	addi	t2,t2,1640 # 269c <__crt0_copy_data_src_begin>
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
     124:	e4840413          	addi	s0,s0,-440 # 1f68 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	e4048493          	addi	s1,s1,-448 # 1f68 <__fini_array_end>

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
     184:	de840413          	addi	s0,s0,-536 # 1f68 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	de048493          	addi	s1,s1,-544 # 1f68 <__fini_array_end>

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
        for (uint32_t channel = 0; channel < OUTPUTS; ++channel)
            reference[pixel * OUTPUTS + channel] = sums[channel];
    }
}

static __attribute__((noinline)) void requantize_full_tile(const int32_t *raw, int8_t *output) {
     1e0:	fe010113          	addi	sp,sp,-32
     1e4:	8f818313          	addi	t1,gp,-1800 # 800000f8 <expected_int8>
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
     228:	9f018513          	addi	a0,gp,-1552 # 800001f0 <reference>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     22c:	679a0a13          	addi	s4,s4,1657 # 4648e679 <__neorv32_rom_size+0x4648a679>
     230:	0ee78793          	addi	a5,a5,238 # 20ee <__neorv32_ram_size+0xee>
        const int32_t corrected = raw[i] + vww_conv3x3_bias[FILTER_GROUP][channel];
     234:	39cf0f13          	addi	t5,t5,924 # 239c <vww_conv3x3_bias>
        const int64_t product = (int64_t)corrected * vww_conv3x3_multipliers[FILTER_GROUP][channel];
     238:	37ce8e93          	addi	t4,t4,892 # 237c <vww_conv3x3_multipliers>
        const uint32_t shift = vww_conv3x3_shifts[FILTER_GROUP][channel];
     23c:	694e0e13          	addi	t3,t3,1684 # 2694 <vww_conv3x3_shifts>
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
     34c:	9f018a13          	addi	s4,gp,-1552 # 800001f0 <reference>
     350:	a7018b93          	addi	s7,gp,-1424 # 80000270 <activation_buffer>
     354:	428b0b13          	addi	s6,s6,1064 # 2428 <vww_filters+0x6c>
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
     378:	3bcd0793          	addi	a5,s10,956 # 23bc <vww_filters>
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
     5f8:	740010ef          	jal	1d38 <memset>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
#ifdef DF_PACKED_INT8
    uint32_t config_cycles = 0;
#endif
    neorv32_rte_setup();
     5fc:	1c4010ef          	jal	17c0 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     600:	000055b7          	lui	a1,0x5
     604:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     608:	00000613          	li	a2,0
     60c:	fff50537          	lui	a0,0xfff50
     610:	260010ef          	jal	1870 <neorv32_uart_setup>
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
     624:	3bc58593          	addi	a1,a1,956 # 23bc <vww_filters>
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
     674:	fcb716e3          	bne	a4,a1,640 <main+0x8c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     678:	b0002473          	csrr	s0,mcycle
     67c:	b0002b73          	csrr	s6,mcycle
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
     6b4:	21270713          	addi	a4,a4,530 # 3212 <__crt0_copy_data_src_begin+0xb76>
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
     730:	b00024f3          	csrr	s1,mcycle
#ifdef DF_PACKED_INT8
    const uint32_t begin_config = cycle();
    configure_requantizer(regs);
    config_cycles = cycle() - begin_config;
#endif
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     734:	1c92d6b7          	lui	a3,0x1c92d
     738:	ea068693          	addi	a3,a3,-352 # 1c92cea0 <__neorv32_rom_size+0x1c928ea0>
                    state *= UINT32_C(0x7feb352d);
     73c:	7feb3a37          	lui	s4,0x7feb3
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     740:	00196937          	lui	s2,0x196
     744:	00d12c23          	sw	a3,24(sp)
                    state *= UINT32_C(0x7feb352d);
     748:	52da0a13          	addi	s4,s4,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     74c:	60d90913          	addi	s2,s2,1549 # 19660d <__neorv32_rom_size+0x19260d>
    uint32_t input_cycles = 0, c_compute = 0, c_requant = 0, tiles = 0;
     750:	00000613          	li	a2,0
     754:	02012623          	sw	zero,44(sp)
     758:	02012423          	sw	zero,40(sp)
     75c:	02012223          	sw	zero,36(sp)
     760:	00300d93          	li	s11,3
     764:	05512823          	sw	s5,80(sp)
     768:	05612a23          	sw	s6,84(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     76c:	01812783          	lw	a5,24(sp)
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     770:	0032dab7          	lui	s5,0x32d
        const uint32_t row = STRIDE * y + dy;
     774:	ffdd8713          	addi	a4,s11,-3
     778:	02fd86b3          	mul	a3,s11,a5
     77c:	034957b7          	lui	a5,0x3495
     780:	61f78793          	addi	a5,a5,1567 # 349561f <__neorv32_rom_size+0x349161f>
     784:	04912e23          	sw	s1,92(sp)
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     788:	c1aa8a93          	addi	s5,s5,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
        const uint32_t row = STRIDE * y + dy;
     78c:	04e12623          	sw	a4,76(sp)
     790:	00000d13          	li	s10,0
     794:	04812c23          	sw	s0,88(sp)
     798:	00060493          	mv	s1,a2
     79c:	00f687b3          	add	a5,a3,a5
     7a0:	04f12423          	sw	a5,72(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     7a4:	b00027f3          	csrr	a5,mcycle
     7a8:	004c38b7          	lui	a7,0x4c3
     7ac:	fa0d0e93          	addi	t4,s10,-96
     7b0:	22788893          	addi	a7,a7,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     7b4:	031e8eb3          	mul	t4,t4,a7
     7b8:	04812803          	lw	a6,72(sp)
     7bc:	04c12e03          	lw	t3,76(sp)
     7c0:	02f12823          	sw	a5,48(sp)
    int8_t *destination = activations;
     7c4:	a7018793          	addi	a5,gp,-1424 # 80000270 <activation_buffer>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     7c8:	f8000513          	li	a0,-128
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     7cc:	06000713          	li	a4,96
     7d0:	48ee0463          	beq	t3,a4,c58 <main+0x6a4>
     7d4:	010e86b3          	add	a3,t4,a6
     7d8:	03378f93          	addi	t6,a5,51
                    uint32_t state = index * UINT32_C(1664525) + UINT32_C(1013904223);
     7dc:	01568333          	add	t1,a3,s5
     7e0:	01268f33          	add	t5,a3,s2
                    state ^= state >> 16;
     7e4:	01035613          	srli	a2,t1,0x10
     7e8:	0106d713          	srli	a4,a3,0x10
     7ec:	010f5593          	srli	a1,t5,0x10
     7f0:	00664633          	xor	a2,a2,t1
     7f4:	00d74733          	xor	a4,a4,a3
                    state *= UINT32_C(0x7feb352d);
     7f8:	00078313          	mv	t1,a5
                    state ^= state >> 16;
     7fc:	01e5c5b3          	xor	a1,a1,t5
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     800:	00378793          	addi	a5,a5,3
                if (row >= IMAGE_SIDE || col + dx >= IMAGE_SIDE) {
     804:	40d81063          	bne	a6,a3,c04 <main+0x650>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     808:	00a30023          	sb	a0,0(t1)
     80c:	00a300a3          	sb	a0,1(t1)
     810:	00a30123          	sb	a0,2(t1)
    for (uint32_t dy = 0; dy < FILTER; ++dy) {
     814:	01812703          	lw	a4,24(sp)
     818:	001e0e13          	addi	t3,t3,1
     81c:	00e80833          	add	a6,a6,a4
     820:	fbbe16e3          	bne	t3,s11,7cc <main+0x218>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     824:	b0002c73          	csrr	s8,mcycle
            const uint32_t begin = cycle();
            prepare_strip(y, x);
            const uint32_t prepared = cycle();
            convolve_full_tile(filter);
     828:	aedff0ef          	jal	314 <convolve_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     82c:	b00029f3          	csrr	s3,mcycle
            const uint32_t computed = cycle();
            requantize_full_tile(reference, expected_int8);
     830:	9b1ff0ef          	jal	1e0 <requantize_full_tile.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     834:	b0002773          	csrr	a4,mcycle
            const uint32_t end = cycle();
            input_cycles += prepared - begin;
            c_compute += computed - prepared;
            c_requant += end - computed;
            for (uint32_t order = 0; order < 2; ++order) {
     838:	00002437          	lui	s0,0x2
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     83c:	00048c93          	mv	s9,s1
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     840:	8d818b93          	addi	s7,gp,-1832 # 800000d8 <output_int8>
     844:	36840413          	addi	s0,s0,872 # 2368 <hex.0>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     848:	20000b13          	li	s6,512
     84c:	03b12a23          	sw	s11,52(sp)
     850:	03a12c23          	sw	s10,56(sp)
     854:	03812e23          	sw	s8,60(sp)
     858:	05312023          	sw	s3,64(sp)
     85c:	04e12223          	sw	a4,68(sp)
                const uint32_t expanded = (tiles + order) & 1U;
     860:	001cfc13          	andi	s8,s9,1
    const uint32_t *words_in = expanded ? window_buffer.words : activation_buffer.words;
     864:	4c0c1463          	bnez	s8,d2c <main+0x778>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     868:	b0002773          	csrr	a4,mcycle
    const uint32_t words = (expanded ? WINDOW_BYTES : WIRE_ACTIVATION_BYTES) / sizeof(uint32_t);
     86c:	02700613          	li	a2,39
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     870:	02e12023          	sw	a4,32(sp)
    const uint32_t *words_in = expanded ? window_buffer.words : activation_buffer.words;
     874:	a7018993          	addi	s3,gp,-1424 # 80000270 <activation_buffer>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     878:	b0002df3          	csrr	s11,mcycle
    copy_calibrated(copy_sink, words_in, words);
     87c:	800007b7          	lui	a5,0x80000
     880:	00098593          	mv	a1,s3
     884:	00078513          	mv	a0,a5
     888:	00c12e23          	sw	a2,28(sp)
     88c:	935ff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     890:	b0002d73          	csrr	s10,mcycle
    copy_calibrated((volatile uint32_t *)(regs + A_WORD), words_in, words);
     894:	01c12603          	lw	a2,28(sp)
     898:	f0000537          	lui	a0,0xf0000
     89c:	00098593          	mv	a1,s3
     8a0:	01050513          	addi	a0,a0,16 # f0000010 <__crt0_stack_top+0x6fffe010>
     8a4:	91dff0ef          	jal	1c0 <copy_calibrated>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8a8:	b0002f73          	csrr	t5,mcycle
    regs[0] = 1U | (expanded << 1);
     8ac:	001c1693          	slli	a3,s8,0x1
     8b0:	0016e693          	ori	a3,a3,1
     8b4:	f0000737          	lui	a4,0xf0000
     8b8:	00d72023          	sw	a3,0(a4) # f0000000 <__crt0_stack_top+0x6fffe000>
    uint32_t polls = 0;
     8bc:	00000593          	li	a1,0
     8c0:	0080006f          	j	8c8 <main+0x314>
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8c4:	01658a63          	beq	a1,s6,8d8 <main+0x324>
        status = regs[1];
     8c8:	00472983          	lw	s3,4(a4)
        ++polls;
     8cc:	00158593          	addi	a1,a1,1
    } while ((status & 1U) == 0U && polls < MAX_POLLS);
     8d0:	0019f993          	andi	s3,s3,1
     8d4:	fe0988e3          	beqz	s3,8c4 <main+0x310>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     8d8:	b0002ef3          	csrr	t4,mcycle
    if ((status & 1U) == 0U)
     8dc:	4e098263          	beqz	s3,dc0 <main+0x80c>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     8e0:	f0000737          	lui	a4,0xf0000
     8e4:	30070713          	addi	a4,a4,768 # f0000300 <__crt0_stack_top+0x6fffe300>
     8e8:	00072703          	lw	a4,0(a4)
     8ec:	f0000537          	lui	a0,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     8f0:	8ce1ac23          	sw	a4,-1832(gp) # 800000d8 <output_int8>
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     8f4:	f0000637          	lui	a2,0xf0000
     8f8:	f00006b7          	lui	a3,0xf0000
     8fc:	f0000737          	lui	a4,0xf0000
     900:	30450513          	addi	a0,a0,772 # f0000304 <__crt0_stack_top+0x6fffe304>
     904:	30860613          	addi	a2,a2,776 # f0000308 <__crt0_stack_top+0x6fffe308>
     908:	30c68693          	addi	a3,a3,780 # f000030c <__crt0_stack_top+0x6fffe30c>
     90c:	31070713          	addi	a4,a4,784 # f0000310 <__crt0_stack_top+0x6fffe310>
     910:	00052503          	lw	a0,0(a0)
     914:	00062603          	lw	a2,0(a2)
     918:	0006a683          	lw	a3,0(a3)
     91c:	00072703          	lw	a4,0(a4)
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     920:	00cba423          	sw	a2,8(s7)
     924:	00dba623          	sw	a3,12(s7)
     928:	00eba823          	sw	a4,16(s7)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     92c:	f0000637          	lui	a2,0xf0000
     930:	f00006b7          	lui	a3,0xf0000
     934:	f0000737          	lui	a4,0xf0000
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     938:	00aba223          	sw	a0,4(s7)
        const uint32_t word = regs[WINDOW_C_WORD + pixel];
     93c:	31460613          	addi	a2,a2,788 # f0000314 <__crt0_stack_top+0x6fffe314>
     940:	31868693          	addi	a3,a3,792 # f0000318 <__crt0_stack_top+0x6fffe318>
     944:	31c70713          	addi	a4,a4,796 # f000031c <__crt0_stack_top+0x6fffe31c>
     948:	00062603          	lw	a2,0(a2)
     94c:	0006a683          	lw	a3,0(a3)
     950:	00072703          	lw	a4,0(a4)
    const uint32_t mmio = loaded - addressed;
     954:	41af02b3          	sub	t0,t5,s10
            output_int8[pixel * OUTPUTS + channel] = (int8_t)(word >> (8 * channel));
     958:	00cbaa23          	sw	a2,20(s7)
     95c:	00dbac23          	sw	a3,24(s7)
     960:	00ebae23          	sw	a4,28(s7)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     964:	b00023f3          	csrr	t2,mcycle
    stats->prepare += prepared - begin;
     968:	02c00813          	li	a6,44
     96c:	030c0833          	mul	a6,s8,a6
     970:	10010793          	addi	a5,sp,256
     974:	8f818613          	addi	a2,gp,-1800 # 800000f8 <expected_int8>
     978:	000b8713          	mv	a4,s7
     97c:	020b8513          	addi	a0,s7,32
    stats->polls += polls;
     980:	000b8693          	mv	a3,s7
    stats->prepare += prepared - begin;
     984:	01078833          	add	a6,a5,a6
    stats->wait += ready - loaded;
     988:	fb082303          	lw	t1,-80(a6)
    stats->prepare += prepared - begin;
     98c:	02012783          	lw	a5,32(sp)
    stats->load += mmio;
     990:	fac82e03          	lw	t3,-84(a6)
    stats->wait += ready - loaded;
     994:	41e30333          	sub	t1,t1,t5
     998:	01d30333          	add	t1,t1,t4
     99c:	fa682823          	sw	t1,-80(a6)
    stats->prepare += prepared - begin;
     9a0:	fa882303          	lw	t1,-88(a6)
    stats->load += mmio;
     9a4:	005e0e33          	add	t3,t3,t0
     9a8:	fbc82623          	sw	t3,-84(a6)
    stats->prepare += prepared - begin;
     9ac:	006d8333          	add	t1,s11,t1
     9b0:	40f30333          	sub	t1,t1,a5
     9b4:	fa682423          	sw	t1,-88(a6)
    stats->address_loop += address_loop;
     9b8:	fcc82303          	lw	t1,-52(a6)
     9bc:	006d0333          	add	t1,s10,t1
     9c0:	41b30333          	sub	t1,t1,s11
     9c4:	fc682623          	sw	t1,-52(a6)
    stats->axi_handshake += mmio - address_loop;
     9c8:	fd082303          	lw	t1,-48(a6)
     9cc:	006d88b3          	add	a7,s11,t1
    stats->read += received - ready;
     9d0:	fb482303          	lw	t1,-76(a6)
    stats->axi_handshake += mmio - address_loop;
     9d4:	005888b3          	add	a7,a7,t0
     9d8:	41a888b3          	sub	a7,a7,s10
    stats->read += received - ready;
     9dc:	41d30333          	sub	t1,t1,t4
    stats->polls += polls;
     9e0:	fbc82e83          	lw	t4,-68(a6)
    stats->axi_handshake += mmio - address_loop;
     9e4:	fd182823          	sw	a7,-48(a6)
    stats->read += received - ready;
     9e8:	fc482883          	lw	a7,-60(a6)
     9ec:	00730333          	add	t1,t1,t2
    stats->polls += polls;
     9f0:	00be85b3          	add	a1,t4,a1
    stats->read += received - ready;
     9f4:	fa682a23          	sw	t1,-76(a6)
    stats->polls += polls;
     9f8:	fab82e23          	sw	a1,-68(a6)
        stats->output_errors += output_int8[i] != expected_int8[i];
     9fc:	00068783          	lb	a5,0(a3)
     a00:	00060583          	lb	a1,0(a2)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a04:	00168693          	addi	a3,a3,1
     a08:	00160613          	addi	a2,a2,1
        stats->output_errors += output_int8[i] != expected_int8[i];
     a0c:	40b787b3          	sub	a5,a5,a1
     a10:	00f037b3          	snez	a5,a5
     a14:	00f888b3          	add	a7,a7,a5
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a18:	fed512e3          	bne	a0,a3,9fc <main+0x448>
     a1c:	02c00693          	li	a3,44
     a20:	02dc06b3          	mul	a3,s8,a3
     a24:	06410593          	addi	a1,sp,100
     a28:	0a410513          	addi	a0,sp,164
     a2c:	00d106b3          	add	a3,sp,a3
     a30:	0d16a223          	sw	a7,196(a3)
        const uint8_t value = (uint8_t)output_int8[i];
     a34:	00070783          	lb	a5,0(a4)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a38:	00258593          	addi	a1,a1,2
     a3c:	00170713          	addi	a4,a4,1
        line[2 * i] = hex[value >> 4];
     a40:	0ff7f693          	zext.b	a3,a5
     a44:	0046d693          	srli	a3,a3,0x4
        line[2 * i + 1] = hex[value & 15U];
     a48:	00f7f793          	andi	a5,a5,15
        line[2 * i] = hex[value >> 4];
     a4c:	00d406b3          	add	a3,s0,a3
        line[2 * i + 1] = hex[value & 15U];
     a50:	00f407b3          	add	a5,s0,a5
        line[2 * i] = hex[value >> 4];
     a54:	0006c683          	lbu	a3,0(a3)
        line[2 * i + 1] = hex[value & 15U];
     a58:	0007c783          	lbu	a5,0(a5) # 80000000 <copy_sink>
        line[2 * i] = hex[value >> 4];
     a5c:	fed58f23          	sb	a3,-2(a1)
        line[2 * i + 1] = hex[value & 15U];
     a60:	fef58fa3          	sb	a5,-1(a1)
    for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     a64:	fca598e3          	bne	a1,a0,a34 <main+0x480>
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     a68:	000025b7          	lui	a1,0x2
    line[RESULT_COUNT * 2] = '\n';
     a6c:	00a00793          	li	a5,10
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     a70:	000c0613          	mv	a2,s8
     a74:	f8458593          	addi	a1,a1,-124 # 1f84 <__fini_array_end+0x1c>
     a78:	00048693          	mv	a3,s1
     a7c:	fff50537          	lui	a0,0xfff50
    line[RESULT_COUNT * 2] = '\n';
     a80:	0af11223          	sh	a5,164(sp)
    neorv32_uart0_printf("DF_FULL_OUT_PACKED,%u,%u,", layout, tile);
     a84:	278010ef          	jal	1cfc <neorv32_uart_printf>
    neorv32_uart0_puts(line);
     a88:	06410593          	addi	a1,sp,100
     a8c:	fff50537          	lui	a0,0xfff50
     a90:	679000ef          	jal	1908 <neorv32_uart_puts>
            for (uint32_t order = 0; order < 2; ++order) {
     a94:	001c8c93          	addi	s9,s9,1
     a98:	00248793          	addi	a5,s1,2
     a9c:	dcfc92e3          	bne	s9,a5,860 <main+0x2ac>
     aa0:	02412783          	lw	a5,36(sp)
     aa4:	03012683          	lw	a3,48(sp)
     aa8:	03c12c03          	lw	s8,60(sp)
     aac:	00098f93          	mv	t6,s3
     ab0:	40d787b3          	sub	a5,a5,a3
     ab4:	04012983          	lw	s3,64(sp)
     ab8:	02812683          	lw	a3,40(sp)
     abc:	02c12603          	lw	a2,44(sp)
     ac0:	04412703          	lw	a4,68(sp)
            input_cycles += prepared - begin;
     ac4:	00fc07b3          	add	a5,s8,a5
     ac8:	03812d03          	lw	s10,56(sp)
     acc:	00d986b3          	add	a3,s3,a3
     ad0:	00c70733          	add	a4,a4,a2
     ad4:	02f12223          	sw	a5,36(sp)
            c_compute += computed - prepared;
     ad8:	418687b3          	sub	a5,a3,s8
     adc:	02f12423          	sw	a5,40(sp)
            c_requant += end - computed;
     ae0:	413707b3          	sub	a5,a4,s3
     ae4:	02f12623          	sw	a5,44(sp)
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     ae8:	010d0d13          	addi	s10,s10,16
     aec:	06000793          	li	a5,96
     af0:	03412d83          	lw	s11,52(sp)
#endif
            }
#ifndef DF_PACKED_INT8
            print_full_tile(tiles, 0);
#endif
            ++tiles;
     af4:	00148493          	addi	s1,s1,1
        for (uint32_t x = 0; x < OUTPUT_SIDE; x += PIXELS) {
     af8:	cafd16e3          	bne	s10,a5,7a4 <main+0x1f0>
    for (uint32_t y = 0; y < OUTPUT_SIDE; ++y) {
     afc:	002d8d93          	addi	s11,s11,2
     b00:	06300793          	li	a5,99
     b04:	00048613          	mv	a2,s1
     b08:	05812403          	lw	s0,88(sp)
     b0c:	05c12483          	lw	s1,92(sp)
     b10:	c4fd9ee3          	bne	s11,a5,76c <main+0x1b8>
        }
    }
    neorv32_uart0_printf("DF_FULL_SW,%u,%u,%u,%u,%u,%u\n",
     b14:	05012a83          	lw	s5,80(sp)
     b18:	02c12883          	lw	a7,44(sp)
     b1c:	02812803          	lw	a6,40(sp)
     b20:	02412703          	lw	a4,36(sp)
     b24:	000025b7          	lui	a1,0x2
     b28:	415407b3          	sub	a5,s0,s5
     b2c:	00060693          	mv	a3,a2
     b30:	05412b03          	lw	s6,84(sp)
     b34:	fa058593          	addi	a1,a1,-96 # 1fa0 <__fini_array_end+0x38>
     b38:	00000613          	li	a2,0
     b3c:	fff50537          	lui	a0,0xfff50
     b40:	01f12c23          	sw	t6,24(sp)
     b44:	1b8010ef          	jal	1cfc <neorv32_uart_printf>
                         (uint32_t)FILTER_GROUP, tiles, input_cycles, weight_cycles, c_compute, c_requant);
#ifdef DF_PACKED_INT8
    neorv32_uart0_printf("DF_FULL_PACKED,%u,%u,%u\n", (uint32_t)FILTER_GROUP, config_cycles, 4 * 13);
     b48:	000025b7          	lui	a1,0x2
     b4c:	416486b3          	sub	a3,s1,s6
     b50:	fc058593          	addi	a1,a1,-64 # 1fc0 <__fini_array_end+0x58>
     b54:	03400713          	li	a4,52
     b58:	00000613          	li	a2,0
     b5c:	fff50537          	lui	a0,0xfff50
     b60:	19c010ef          	jal	1cfc <neorv32_uart_printf>
#endif
    for (uint32_t layout = 0; layout < 2; ++layout) {
     b64:	01812a83          	lw	s5,24(sp)
     b68:	000029b7          	lui	s3,0x2
     b6c:	00002937          	lui	s2,0x2
     b70:	0a810413          	addi	s0,sp,168
        const struct full_stats *m = &stats[layout];
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     b74:	fdc98993          	addi	s3,s3,-36 # 1fdc <__fini_array_end+0x74>
                             layout, m->prepare, m->load, m->wait, m->read, m->requant, m->polls,
                             m->raw_errors, m->output_errors);
#ifdef DF_PACKED_INT8
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     b78:	00490913          	addi	s2,s2,4 # 2004 <__neorv32_ram_size+0x4>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     b7c:	00000493          	li	s1,0
     b80:	00100a13          	li	s4,1
        neorv32_uart0_printf("DF_FULL_AXI,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     b84:	01c42683          	lw	a3,28(s0)
     b88:	01842703          	lw	a4,24(s0)
     b8c:	01442783          	lw	a5,20(s0)
     b90:	00d12423          	sw	a3,8(sp)
     b94:	00e12223          	sw	a4,4(sp)
     b98:	00f12023          	sw	a5,0(sp)
     b9c:	01042883          	lw	a7,16(s0)
     ba0:	00c42803          	lw	a6,12(s0)
     ba4:	00842783          	lw	a5,8(s0)
     ba8:	00442703          	lw	a4,4(s0)
     bac:	00042683          	lw	a3,0(s0)
     bb0:	00048613          	mv	a2,s1
     bb4:	00098593          	mv	a1,s3
     bb8:	fff50537          	lui	a0,0xfff50
     bbc:	140010ef          	jal	1cfc <neorv32_uart_printf>
        neorv32_uart0_printf("DF_FULL_LOAD,%u,%u,%u,%u\n",
     bc0:	02842783          	lw	a5,40(s0)
     bc4:	02442703          	lw	a4,36(s0)
     bc8:	02042683          	lw	a3,32(s0)
     bcc:	00048613          	mv	a2,s1
     bd0:	00090593          	mv	a1,s2
     bd4:	fff50537          	lui	a0,0xfff50
     bd8:	124010ef          	jal	1cfc <neorv32_uart_printf>
    for (uint32_t layout = 0; layout < 2; ++layout) {
     bdc:	02c40413          	addi	s0,s0,44
     be0:	23449c63          	bne	s1,s4,e18 <main+0x864>
                             layout, m->pack, m->address_loop, m->axi_handshake);
#endif
    }
    neorv32_uart0_puts("DF_FULL_DONE\n");
     be4:	000025b7          	lui	a1,0x2
     be8:	02058593          	addi	a1,a1,32 # 2020 <__neorv32_ram_size+0x20>
     bec:	fff50537          	lui	a0,0xfff50
     bf0:	519000ef          	jal	1908 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     bf4:	80000537          	lui	a0,0x80000
     bf8:	2d4000ef          	jal	ecc <neorv32_gpio_port_set>
    return 0;
     bfc:	00000513          	li	a0,0
     c00:	1dc0006f          	j	ddc <main+0x828>
                    state *= UINT32_C(0x7feb352d);
     c04:	03470733          	mul	a4,a4,s4
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     c08:	011686b3          	add	a3,a3,a7
                    state *= UINT32_C(0x7feb352d);
     c0c:	034585b3          	mul	a1,a1,s4
                    state ^= state >> 15;
     c10:	00f75313          	srli	t1,a4,0xf
     c14:	00e34733          	xor	a4,t1,a4
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     c18:	01875713          	srli	a4,a4,0x18
     c1c:	f8070713          	addi	a4,a4,-128
                    state *= UINT32_C(0x7feb352d);
     c20:	03460633          	mul	a2,a2,s4
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c24:	fee78ea3          	sb	a4,-3(a5)
                    state ^= state >> 15;
     c28:	00f5d713          	srli	a4,a1,0xf
     c2c:	00b74733          	xor	a4,a4,a1
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     c30:	01875713          	srli	a4,a4,0x18
     c34:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c38:	fee78f23          	sb	a4,-2(a5)
                    state ^= state >> 15;
     c3c:	00f65713          	srli	a4,a2,0xf
     c40:	00c74733          	xor	a4,a4,a2
                    *destination++ = (int8_t)((int32_t)(state >> 24) - 128);
     c44:	01875713          	srli	a4,a4,0x18
     c48:	f8070713          	addi	a4,a4,-128
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c4c:	fee78fa3          	sb	a4,-1(a5)
        for (uint32_t dx = 0; dx < WIDTH; ++dx) {
     c50:	b8ff96e3          	bne	t6,a5,7dc <main+0x228>
     c54:	bc1ff06f          	j	814 <main+0x260>
                    *destination++ = VWW_CONV3X3_INPUT_ZERO;
     c58:	00a78023          	sb	a0,0(a5)
     c5c:	00a780a3          	sb	a0,1(a5)
     c60:	00a78123          	sb	a0,2(a5)
     c64:	00a781a3          	sb	a0,3(a5)
     c68:	00a78223          	sb	a0,4(a5)
     c6c:	00a782a3          	sb	a0,5(a5)
     c70:	00a78323          	sb	a0,6(a5)
     c74:	00a783a3          	sb	a0,7(a5)
     c78:	00a78423          	sb	a0,8(a5)
     c7c:	00a784a3          	sb	a0,9(a5)
     c80:	00a78523          	sb	a0,10(a5)
     c84:	00a785a3          	sb	a0,11(a5)
     c88:	00a78623          	sb	a0,12(a5)
     c8c:	00a786a3          	sb	a0,13(a5)
     c90:	00a78723          	sb	a0,14(a5)
     c94:	00a787a3          	sb	a0,15(a5)
     c98:	00a78823          	sb	a0,16(a5)
     c9c:	00a788a3          	sb	a0,17(a5)
     ca0:	00a78923          	sb	a0,18(a5)
     ca4:	00a789a3          	sb	a0,19(a5)
     ca8:	00a78a23          	sb	a0,20(a5)
     cac:	00a78aa3          	sb	a0,21(a5)
     cb0:	00a78b23          	sb	a0,22(a5)
     cb4:	00a78ba3          	sb	a0,23(a5)
     cb8:	00a78c23          	sb	a0,24(a5)
     cbc:	00a78ca3          	sb	a0,25(a5)
     cc0:	00a78d23          	sb	a0,26(a5)
     cc4:	00a78da3          	sb	a0,27(a5)
     cc8:	00a78e23          	sb	a0,28(a5)
     ccc:	00a78ea3          	sb	a0,29(a5)
     cd0:	00a78f23          	sb	a0,30(a5)
     cd4:	00a78fa3          	sb	a0,31(a5)
     cd8:	02a78023          	sb	a0,32(a5)
     cdc:	02a780a3          	sb	a0,33(a5)
     ce0:	02a78123          	sb	a0,34(a5)
     ce4:	02a781a3          	sb	a0,35(a5)
     ce8:	02a78223          	sb	a0,36(a5)
     cec:	02a782a3          	sb	a0,37(a5)
     cf0:	02a78323          	sb	a0,38(a5)
     cf4:	02a783a3          	sb	a0,39(a5)
     cf8:	02a78423          	sb	a0,40(a5)
     cfc:	02a784a3          	sb	a0,41(a5)
     d00:	02a78523          	sb	a0,42(a5)
     d04:	02a785a3          	sb	a0,43(a5)
     d08:	02a78623          	sb	a0,44(a5)
     d0c:	02a786a3          	sb	a0,45(a5)
     d10:	02a78723          	sb	a0,46(a5)
     d14:	02a787a3          	sb	a0,47(a5)
     d18:	02a78823          	sb	a0,48(a5)
     d1c:	02a788a3          	sb	a0,49(a5)
     d20:	02a78923          	sb	a0,50(a5)
     d24:	03378793          	addi	a5,a5,51
     d28:	aedff06f          	j	814 <main+0x260>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d2c:	b0002773          	csrr	a4,mcycle
     d30:	91818f93          	addi	t6,gp,-1768 # 80000118 <window_buffer>
     d34:	02e12023          	sw	a4,32(sp)
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     d38:	01bf8e93          	addi	t4,t6,27
     d3c:	a7018593          	addi	a1,gp,-1424 # 80000270 <activation_buffer>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d40:	00000613          	li	a2,0
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     d44:	03000f13          	li	t5,48
     d48:	fe5e8793          	addi	a5,t4,-27
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     d4c:	00058713          	mv	a4,a1
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     d50:	00774683          	lbu	a3,7(a4)
     d54:	00074383          	lbu	t2,0(a4)
     d58:	00174283          	lbu	t0,1(a4)
     d5c:	00274e03          	lbu	t3,2(a4)
     d60:	00374303          	lbu	t1,3(a4)
     d64:	00474883          	lbu	a7,4(a4)
     d68:	00574803          	lbu	a6,5(a4)
     d6c:	00674503          	lbu	a0,6(a4)
     d70:	00778023          	sb	t2,0(a5)
     d74:	005780a3          	sb	t0,1(a5)
     d78:	01c78123          	sb	t3,2(a5)
     d7c:	006781a3          	sb	t1,3(a5)
     d80:	01178223          	sb	a7,4(a5)
     d84:	010782a3          	sb	a6,5(a5)
     d88:	00a78323          	sb	a0,6(a5)
     d8c:	00d783a3          	sb	a3,7(a5)
     d90:	00874683          	lbu	a3,8(a4)
            destination += FILTER * INPUTS;
     d94:	00978793          	addi	a5,a5,9
        for (uint32_t row = 0; row < FILTER; ++row) {
     d98:	03370713          	addi	a4,a4,51
            __builtin_memcpy(destination, source, FILTER * INPUTS);
     d9c:	fed78fa3          	sb	a3,-1(a5)
        for (uint32_t row = 0; row < FILTER; ++row) {
     da0:	fbd798e3          	bne	a5,t4,d50 <main+0x79c>
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     da4:	00660613          	addi	a2,a2,6
     da8:	01b78e93          	addi	t4,a5,27
     dac:	00658593          	addi	a1,a1,6
     db0:	f9e61ce3          	bne	a2,t5,d48 <main+0x794>
    const uint32_t *words_in = expanded ? window_buffer.words : activation_buffer.words;
     db4:	000f8993          	mv	s3,t6
    for (uint32_t pixel = 0; pixel < PIXELS; ++pixel) {
     db8:	03600613          	li	a2,54
     dbc:	abdff06f          	j	878 <main+0x2c4>
                    neorv32_uart0_puts("DF_FULL_ERROR,TIMEOUT\n");
     dc0:	000025b7          	lui	a1,0x2
     dc4:	f6858593          	addi	a1,a1,-152 # 1f68 <__fini_array_end>
     dc8:	fff50537          	lui	a0,0xfff50
     dcc:	33d000ef          	jal	1908 <neorv32_uart_puts>
                    neorv32_gpio_port_set(UINT32_C(0x80000000));
     dd0:	80000537          	lui	a0,0x80000
     dd4:	0f8000ef          	jal	ecc <neorv32_gpio_port_set>
                    return 1;
     dd8:	00100513          	li	a0,1
}
     ddc:	13c12083          	lw	ra,316(sp)
     de0:	13812403          	lw	s0,312(sp)
     de4:	13412483          	lw	s1,308(sp)
     de8:	13012903          	lw	s2,304(sp)
     dec:	12c12983          	lw	s3,300(sp)
     df0:	12812a03          	lw	s4,296(sp)
     df4:	12412a83          	lw	s5,292(sp)
     df8:	12012b03          	lw	s6,288(sp)
     dfc:	11c12b83          	lw	s7,284(sp)
     e00:	11812c03          	lw	s8,280(sp)
     e04:	11412c83          	lw	s9,276(sp)
     e08:	11012d03          	lw	s10,272(sp)
     e0c:	10c12d83          	lw	s11,268(sp)
     e10:	14010113          	addi	sp,sp,320
     e14:	00008067          	ret
    for (uint32_t layout = 0; layout < 2; ++layout) {
     e18:	000a8493          	mv	s1,s5
     e1c:	d69ff06f          	j	b84 <main+0x5d0>

00000e20 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e20:	000027b7          	lui	a5,0x2
     e24:	03078793          	addi	a5,a5,48 # 2030 <__neorv32_ram_size+0x30>
     e28:	0047a683          	lw	a3,4(a5)
     e2c:	0087a703          	lw	a4,8(a5)
     e30:	0007a803          	lw	a6,0(a5)
     e34:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     e38:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e3c:	00d12823          	sw	a3,16(sp)
     e40:	00e12a23          	sw	a4,20(sp)
     e44:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     e48:	00012e23          	sw	zero,28(sp)
     e4c:	02012023          	sw	zero,32(sp)
     e50:	02012223          	sw	zero,36(sp)
     e54:	02012423          	sw	zero,40(sp)
     e58:	02012623          	sw	zero,44(sp)
     e5c:	02012823          	sw	zero,48(sp)
     e60:	02012a23          	sw	zero,52(sp)
     e64:	02012c23          	sw	zero,56(sp)
     e68:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     e6c:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     e70:	ffe60693          	addi	a3,a2,-2
     e74:	00e00793          	li	a5,14
     e78:	03f10713          	addi	a4,sp,63
     e7c:	04d7e263          	bltu	a5,a3,ec0 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     e80:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     e84:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     e88:	00058693          	mv	a3,a1
    num /= base;
     e8c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     e90:	00f107b3          	add	a5,sp,a5
     e94:	00c7c783          	lbu	a5,12(a5)
     e98:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     e9c:	fec6f2e3          	bgeu	a3,a2,e80 <neorv32_aux_itoa+0x60>
     ea0:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     ea4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     ea8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     eac:	00070663          	beqz	a4,eb8 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     eb0:	00e50023          	sb	a4,0(a0) # 80000000 <copy_sink>
      buffer++;
     eb4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     eb8:	04010713          	addi	a4,sp,64
     ebc:	fef714e3          	bne	a4,a5,ea4 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     ec0:	00050023          	sb	zero,0(a0)
}
     ec4:	04010113          	addi	sp,sp,64
     ec8:	00008067          	ret

00000ecc <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
     ecc:	fffc07b7          	lui	a5,0xfffc0
     ed0:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
     ed4:	00008067          	ret

00000ed8 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     ed8:	34011073          	csrw	mscratch,sp
     edc:	f8010113          	addi	sp,sp,-128
     ee0:	00112223          	sw	ra,4(sp)
     ee4:	340110f3          	csrrw	ra,mscratch,sp
     ee8:	00112423          	sw	ra,8(sp)
     eec:	00312623          	sw	gp,12(sp)
     ef0:	00412823          	sw	tp,16(sp)
     ef4:	00512a23          	sw	t0,20(sp)
     ef8:	00612c23          	sw	t1,24(sp)
     efc:	00712e23          	sw	t2,28(sp)
     f00:	02812023          	sw	s0,32(sp)
     f04:	02912223          	sw	s1,36(sp)
     f08:	02a12423          	sw	a0,40(sp)
     f0c:	02b12623          	sw	a1,44(sp)
     f10:	02c12823          	sw	a2,48(sp)
     f14:	02d12a23          	sw	a3,52(sp)
     f18:	02e12c23          	sw	a4,56(sp)
     f1c:	02f12e23          	sw	a5,60(sp)
     f20:	05012023          	sw	a6,64(sp)
     f24:	05112223          	sw	a7,68(sp)
     f28:	05212423          	sw	s2,72(sp)
     f2c:	05312623          	sw	s3,76(sp)
     f30:	05412823          	sw	s4,80(sp)
     f34:	05512a23          	sw	s5,84(sp)
     f38:	05612c23          	sw	s6,88(sp)
     f3c:	05712e23          	sw	s7,92(sp)
     f40:	07812023          	sw	s8,96(sp)
     f44:	07912223          	sw	s9,100(sp)
     f48:	07a12423          	sw	s10,104(sp)
     f4c:	07b12623          	sw	s11,108(sp)
     f50:	07c12823          	sw	t3,112(sp)
     f54:	07d12a23          	sw	t4,116(sp)
     f58:	07e12c23          	sw	t5,120(sp)
     f5c:	07f12e23          	sw	t6,124(sp)
     f60:	34202573          	csrr	a0,mcause
     f64:	01855593          	srli	a1,a0,0x18
     f68:	01f57613          	andi	a2,a0,31
     f6c:	00261613          	slli	a2,a2,0x2
     f70:	00b60633          	add	a2,a2,a1
     f74:	b0c18513          	addi	a0,gp,-1268 # 8000030c <__neorv32_rte_vector_lut>
     f78:	00a60633          	add	a2,a2,a0
     f7c:	00062603          	lw	a2,0(a2)
     f80:	000600e7          	jalr	a2
     f84:	34202573          	csrr	a0,mcause
     f88:	00054c63          	bltz	a0,fa0 <__neorv32_rte_core+0xc8>
     f8c:	00100593          	li	a1,1
     f90:	00b50863          	beq	a0,a1,fa0 <__neorv32_rte_core+0xc8>
     f94:	341025f3          	csrr	a1,mepc
     f98:	00458513          	addi	a0,a1,4
     f9c:	34151073          	csrw	mepc,a0
     fa0:	00412083          	lw	ra,4(sp)
     fa4:	00c12183          	lw	gp,12(sp)
     fa8:	01012203          	lw	tp,16(sp)
     fac:	01412283          	lw	t0,20(sp)
     fb0:	01812303          	lw	t1,24(sp)
     fb4:	01c12383          	lw	t2,28(sp)
     fb8:	02012403          	lw	s0,32(sp)
     fbc:	02412483          	lw	s1,36(sp)
     fc0:	02812503          	lw	a0,40(sp)
     fc4:	02c12583          	lw	a1,44(sp)
     fc8:	03012603          	lw	a2,48(sp)
     fcc:	03412683          	lw	a3,52(sp)
     fd0:	03812703          	lw	a4,56(sp)
     fd4:	03c12783          	lw	a5,60(sp)
     fd8:	04012803          	lw	a6,64(sp)
     fdc:	04412883          	lw	a7,68(sp)
     fe0:	04812903          	lw	s2,72(sp)
     fe4:	04c12983          	lw	s3,76(sp)
     fe8:	05012a03          	lw	s4,80(sp)
     fec:	05412a83          	lw	s5,84(sp)
     ff0:	05812b03          	lw	s6,88(sp)
     ff4:	05c12b83          	lw	s7,92(sp)
     ff8:	06012c03          	lw	s8,96(sp)
     ffc:	06412c83          	lw	s9,100(sp)
    1000:	06812d03          	lw	s10,104(sp)
    1004:	06c12d83          	lw	s11,108(sp)
    1008:	07012e03          	lw	t3,112(sp)
    100c:	07412e83          	lw	t4,116(sp)
    1010:	07812f03          	lw	t5,120(sp)
    1014:	07c12f83          	lw	t6,124(sp)
    1018:	00812103          	lw	sp,8(sp)
    101c:	30200073          	mret

00001020 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1020:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1024:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1028:	02112e23          	sw	ra,60(sp)
    102c:	02812c23          	sw	s0,56(sp)
    1030:	02912a23          	sw	s1,52(sp)
    1034:	03212823          	sw	s2,48(sp)
    1038:	03312623          	sw	s3,44(sp)
    103c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1040:	7ec000ef          	jal	182c <neorv32_uart_available>
    1044:	0c051463          	bnez	a0,110c <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1048:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    104c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1050:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1054:	08078e63          	beqz	a5,10f0 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1058:	7d4000ef          	jal	182c <neorv32_uart_available>
    105c:	0c051263          	bnez	a0,1120 <__neorv32_rte_panic+0x100>
    1060:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1064:	00b7d713          	srli	a4,a5,0xb
    1068:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    106c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1070:	04070263          	beqz	a4,10b4 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1074:	7b8000ef          	jal	182c <neorv32_uart_available>
    1078:	0a051e63          	bnez	a0,1134 <__neorv32_rte_panic+0x114>
    107c:	34202973          	csrr	s2,mcause
  switch (cause) {
    1080:	00b00793          	li	a5,11
    1084:	0527fa63          	bgeu	a5,s2,10d8 <__neorv32_rte_panic+0xb8>
    1088:	800007b7          	lui	a5,0x80000
    108c:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    1090:	00f907b3          	add	a5,s2,a5
    1094:	01c00713          	li	a4,28
    1098:	0af76863          	bltu	a4,a5,1148 <__neorv32_rte_panic+0x128>
    109c:	00002737          	lui	a4,0x2
    10a0:	00279793          	slli	a5,a5,0x2
    10a4:	49470713          	addi	a4,a4,1172 # 2494 <vww_filters+0xd8>
    10a8:	00e787b3          	add	a5,a5,a4
    10ac:	0007a783          	lw	a5,0(a5)
    10b0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10b4:	778000ef          	jal	182c <neorv32_uart_available>
    10b8:	fc0502e3          	beqz	a0,107c <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    10bc:	000025b7          	lui	a1,0x2
    10c0:	07458593          	addi	a1,a1,116 # 2074 <__neorv32_ram_size+0x74>
    10c4:	fff50537          	lui	a0,0xfff50
    10c8:	041000ef          	jal	1908 <neorv32_uart_puts>
    10cc:	34202973          	csrr	s2,mcause
  switch (cause) {
    10d0:	00b00793          	li	a5,11
    10d4:	fb27eae3          	bltu	a5,s2,1088 <__neorv32_rte_panic+0x68>
    10d8:	00002737          	lui	a4,0x2
    10dc:	50870713          	addi	a4,a4,1288 # 2508 <vww_filters+0x14c>
    10e0:	00291793          	slli	a5,s2,0x2
    10e4:	00e787b3          	add	a5,a5,a4
    10e8:	0007a783          	lw	a5,0(a5)
    10ec:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    10f0:	73c000ef          	jal	182c <neorv32_uart_available>
    10f4:	f60506e3          	beqz	a0,1060 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    10f8:	000025b7          	lui	a1,0x2
    10fc:	06858593          	addi	a1,a1,104 # 2068 <__neorv32_ram_size+0x68>
    1100:	fff50537          	lui	a0,0xfff50
    1104:	005000ef          	jal	1908 <neorv32_uart_puts>
    1108:	f59ff06f          	j	1060 <__neorv32_rte_panic+0x40>
    110c:	000025b7          	lui	a1,0x2
    1110:	04458593          	addi	a1,a1,68 # 2044 <__neorv32_ram_size+0x44>
    1114:	fff50537          	lui	a0,0xfff50
    1118:	7f0000ef          	jal	1908 <neorv32_uart_puts>
    111c:	f2dff06f          	j	1048 <__neorv32_rte_panic+0x28>
    1120:	000025b7          	lui	a1,0x2
    1124:	06058593          	addi	a1,a1,96 # 2060 <__neorv32_ram_size+0x60>
    1128:	fff50537          	lui	a0,0xfff50
    112c:	7dc000ef          	jal	1908 <neorv32_uart_puts>
    1130:	f31ff06f          	j	1060 <__neorv32_rte_panic+0x40>
    1134:	000025b7          	lui	a1,0x2
    1138:	07058593          	addi	a1,a1,112 # 2070 <__neorv32_ram_size+0x70>
    113c:	fff50537          	lui	a0,0xfff50
    1140:	7c8000ef          	jal	1908 <neorv32_uart_puts>
    1144:	f39ff06f          	j	107c <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1148:	fff50537          	lui	a0,0xfff50
    114c:	6e0000ef          	jal	182c <neorv32_uart_available>
    1150:	62051a63          	bnez	a0,1784 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    1154:	00002437          	lui	s0,0x2
    1158:	35440413          	addi	s0,s0,852 # 2354 <__neorv32_ram_size+0x354>
    115c:	00042583          	lw	a1,0(s0)
    1160:	00442603          	lw	a2,4(s0)
    1164:	00842683          	lw	a3,8(s0)
    1168:	00c42703          	lw	a4,12(s0)
    116c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1170:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1174:	00b12623          	sw	a1,12(sp)
    1178:	00c12823          	sw	a2,16(sp)
    117c:	00d12a23          	sw	a3,20(sp)
    1180:	00e12c23          	sw	a4,24(sp)
    1184:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1188:	6a4000ef          	jal	182c <neorv32_uart_available>
    118c:	50051a63          	bnez	a0,16a0 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1190:	00100993          	li	s3,1
    1194:	0480006f          	j	11dc <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1198:	fff50537          	lui	a0,0xfff50
    119c:	00002437          	lui	s0,0x2
    11a0:	68c000ef          	jal	182c <neorv32_uart_available>
    11a4:	35440413          	addi	s0,s0,852 # 2354 <__neorv32_ram_size+0x354>
    11a8:	fe0504e3          	beqz	a0,1190 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    11ac:	000025b7          	lui	a1,0x2
    11b0:	0a858593          	addi	a1,a1,168 # 20a8 <__neorv32_ram_size+0xa8>
    11b4:	fff50537          	lui	a0,0xfff50
    11b8:	750000ef          	jal	1908 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    11bc:	00100993          	li	s3,1
    11c0:	01c0006f          	j	11dc <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11c4:	fff50537          	lui	a0,0xfff50
    11c8:	664000ef          	jal	182c <neorv32_uart_available>
    11cc:	5e051063          	bnez	a0,17ac <__neorv32_rte_panic_halt+0x4a8>
    11d0:	00002437          	lui	s0,0x2
    11d4:	35440413          	addi	s0,s0,852 # 2354 <__neorv32_ram_size+0x354>
  uint32_t fatal = 0;
    11d8:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    11dc:	fff50537          	lui	a0,0xfff50
    11e0:	64c000ef          	jal	182c <neorv32_uart_available>
    11e4:	56051263          	bnez	a0,1748 <__neorv32_rte_panic_halt+0x444>
    11e8:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    11ec:	00042583          	lw	a1,0(s0)
    11f0:	00442603          	lw	a2,4(s0)
    11f4:	00842683          	lw	a3,8(s0)
    11f8:	00c42703          	lw	a4,12(s0)
    11fc:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1200:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1204:	00b12623          	sw	a1,12(sp)
    1208:	00c12823          	sw	a2,16(sp)
    120c:	00d12a23          	sw	a3,20(sp)
    1210:	00e12c23          	sw	a4,24(sp)
    1214:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1218:	614000ef          	jal	182c <neorv32_uart_available>
    121c:	4e051063          	bnez	a0,16fc <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1220:	fff50537          	lui	a0,0xfff50
    1224:	608000ef          	jal	182c <neorv32_uart_available>
    1228:	4c051063          	bnez	a0,16e8 <__neorv32_rte_panic_halt+0x3e4>
    122c:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1230:	00042583          	lw	a1,0(s0)
    1234:	00442603          	lw	a2,4(s0)
    1238:	00842683          	lw	a3,8(s0)
    123c:	00c42703          	lw	a4,12(s0)
    1240:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1244:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1248:	00b12623          	sw	a1,12(sp)
    124c:	00c12823          	sw	a2,16(sp)
    1250:	00d12a23          	sw	a3,20(sp)
    1254:	00e12c23          	sw	a4,24(sp)
    1258:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    125c:	5d0000ef          	jal	182c <neorv32_uart_available>
    1260:	02051c63          	bnez	a0,1298 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1264:	06094c63          	bltz	s2,12dc <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1268:	08099863          	bnez	s3,12f8 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    126c:	fff50537          	lui	a0,0xfff50
    1270:	5bc000ef          	jal	182c <neorv32_uart_available>
    1274:	0a051263          	bnez	a0,1318 <__neorv32_rte_panic_halt+0x14>
}
    1278:	03c12083          	lw	ra,60(sp)
    127c:	03812403          	lw	s0,56(sp)
    1280:	03412483          	lw	s1,52(sp)
    1284:	03012903          	lw	s2,48(sp)
    1288:	02c12983          	lw	s3,44(sp)
    128c:	02812a03          	lw	s4,40(sp)
    1290:	04010113          	addi	sp,sp,64
    1294:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1298:	03000593          	li	a1,48
    129c:	fff50537          	lui	a0,0xfff50
    12a0:	654000ef          	jal	18f4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    12a4:	07800593          	li	a1,120
    12a8:	fff50537          	lui	a0,0xfff50
    12ac:	648000ef          	jal	18f4 <neorv32_uart_putc>
    12b0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    12b4:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12b8:	0084d7b3          	srl	a5,s1,s0
    12bc:	00f7f793          	andi	a5,a5,15
    12c0:	00f107b3          	add	a5,sp,a5
    12c4:	00c7c583          	lbu	a1,12(a5)
    12c8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    12cc:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    12d0:	624000ef          	jal	18f4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    12d4:	ff4412e3          	bne	s0,s4,12b8 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    12d8:	f80958e3          	bgez	s2,1268 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12dc:	fff50537          	lui	a0,0xfff50
    12e0:	54c000ef          	jal	182c <neorv32_uart_available>
    12e4:	48051663          	bnez	a0,1770 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    12e8:	00100793          	li	a5,1
    12ec:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    12f0:	3047b073          	csrc	mie,a5
  if (fatal) {
    12f4:	f6098ce3          	beqz	s3,126c <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12f8:	fff50537          	lui	a0,0xfff50
    12fc:	530000ef          	jal	182c <neorv32_uart_available>
    1300:	44051e63          	bnez	a0,175c <__neorv32_rte_panic_halt+0x458>

00001304 <__neorv32_rte_panic_halt>:
    asm volatile (
    1304:	10500073          	wfi
    1308:	ffdff06f          	j	1304 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    130c:	fff50537          	lui	a0,0xfff50
    1310:	51c000ef          	jal	182c <neorv32_uart_available>
    1314:	f60502e3          	beqz	a0,1278 <__neorv32_rte_panic+0x258>
}
    1318:	03812403          	lw	s0,56(sp)
    131c:	03c12083          	lw	ra,60(sp)
    1320:	03412483          	lw	s1,52(sp)
    1324:	03012903          	lw	s2,48(sp)
    1328:	02c12983          	lw	s3,44(sp)
    132c:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1330:	000025b7          	lui	a1,0x2
    1334:	33858593          	addi	a1,a1,824 # 2338 <__neorv32_ram_size+0x338>
    1338:	fff50537          	lui	a0,0xfff50
}
    133c:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1340:	5c80006f          	j	1908 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1344:	fff50537          	lui	a0,0xfff50
    1348:	4e4000ef          	jal	182c <neorv32_uart_available>
    134c:	44051663          	bnez	a0,1798 <__neorv32_rte_panic_halt+0x494>
    1350:	00002437          	lui	s0,0x2
    1354:	35440413          	addi	s0,s0,852 # 2354 <__neorv32_ram_size+0x354>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1358:	00090993          	mv	s3,s2
    135c:	e81ff06f          	j	11dc <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1360:	fff50537          	lui	a0,0xfff50
    1364:	4c8000ef          	jal	182c <neorv32_uart_available>
    1368:	e60504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    136c:	000025b7          	lui	a1,0x2
    1370:	10c58593          	addi	a1,a1,268 # 210c <__neorv32_ram_size+0x10c>
    1374:	fff50537          	lui	a0,0xfff50
    1378:	590000ef          	jal	1908 <neorv32_uart_puts>
    137c:	e55ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1380:	fff50537          	lui	a0,0xfff50
    1384:	4a8000ef          	jal	182c <neorv32_uart_available>
    1388:	e40504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    138c:	000025b7          	lui	a1,0x2
    1390:	0e058593          	addi	a1,a1,224 # 20e0 <__neorv32_ram_size+0xe0>
    1394:	fff50537          	lui	a0,0xfff50
    1398:	570000ef          	jal	1908 <neorv32_uart_puts>
    139c:	e35ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13a0:	fff50537          	lui	a0,0xfff50
    13a4:	488000ef          	jal	182c <neorv32_uart_available>
    13a8:	e20504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13ac:	000025b7          	lui	a1,0x2
    13b0:	0f858593          	addi	a1,a1,248 # 20f8 <__neorv32_ram_size+0xf8>
    13b4:	fff50537          	lui	a0,0xfff50
    13b8:	550000ef          	jal	1908 <neorv32_uart_puts>
    13bc:	e15ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13c0:	fff50537          	lui	a0,0xfff50
    13c4:	468000ef          	jal	182c <neorv32_uart_available>
    13c8:	e00504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13cc:	000025b7          	lui	a1,0x2
    13d0:	0c858593          	addi	a1,a1,200 # 20c8 <__neorv32_ram_size+0xc8>
    13d4:	fff50537          	lui	a0,0xfff50
    13d8:	530000ef          	jal	1908 <neorv32_uart_puts>
    13dc:	df5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13e0:	fff50537          	lui	a0,0xfff50
    13e4:	448000ef          	jal	182c <neorv32_uart_available>
    13e8:	de0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    13ec:	000025b7          	lui	a1,0x2
    13f0:	13c58593          	addi	a1,a1,316 # 213c <__neorv32_ram_size+0x13c>
    13f4:	fff50537          	lui	a0,0xfff50
    13f8:	510000ef          	jal	1908 <neorv32_uart_puts>
    13fc:	dd5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1400:	fff50537          	lui	a0,0xfff50
    1404:	428000ef          	jal	182c <neorv32_uart_available>
    1408:	dc0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    140c:	000025b7          	lui	a1,0x2
    1410:	15c58593          	addi	a1,a1,348 # 215c <__neorv32_ram_size+0x15c>
    1414:	fff50537          	lui	a0,0xfff50
    1418:	4f0000ef          	jal	1908 <neorv32_uart_puts>
    141c:	db5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1420:	fff50537          	lui	a0,0xfff50
    1424:	408000ef          	jal	182c <neorv32_uart_available>
    1428:	da0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    142c:	000025b7          	lui	a1,0x2
    1430:	12858593          	addi	a1,a1,296 # 2128 <__neorv32_ram_size+0x128>
    1434:	fff50537          	lui	a0,0xfff50
    1438:	4d0000ef          	jal	1908 <neorv32_uart_puts>
    143c:	d95ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1440:	fff50537          	lui	a0,0xfff50
    1444:	3e8000ef          	jal	182c <neorv32_uart_available>
    1448:	d80504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    144c:	000025b7          	lui	a1,0x2
    1450:	1a858593          	addi	a1,a1,424 # 21a8 <__neorv32_ram_size+0x1a8>
    1454:	fff50537          	lui	a0,0xfff50
    1458:	4b0000ef          	jal	1908 <neorv32_uart_puts>
    145c:	d75ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1460:	fff50537          	lui	a0,0xfff50
    1464:	3c8000ef          	jal	182c <neorv32_uart_available>
    1468:	d60504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    146c:	000025b7          	lui	a1,0x2
    1470:	19458593          	addi	a1,a1,404 # 2194 <__neorv32_ram_size+0x194>
    1474:	fff50537          	lui	a0,0xfff50
    1478:	490000ef          	jal	1908 <neorv32_uart_puts>
    147c:	d55ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1480:	fff50537          	lui	a0,0xfff50
    1484:	3a8000ef          	jal	182c <neorv32_uart_available>
    1488:	d40504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    148c:	000025b7          	lui	a1,0x2
    1490:	2bc58593          	addi	a1,a1,700 # 22bc <__neorv32_ram_size+0x2bc>
    1494:	fff50537          	lui	a0,0xfff50
    1498:	470000ef          	jal	1908 <neorv32_uart_puts>
    149c:	d35ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a0:	fff50537          	lui	a0,0xfff50
    14a4:	388000ef          	jal	182c <neorv32_uart_available>
    14a8:	d20504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14ac:	000025b7          	lui	a1,0x2
    14b0:	1e458593          	addi	a1,a1,484 # 21e4 <__neorv32_ram_size+0x1e4>
    14b4:	fff50537          	lui	a0,0xfff50
    14b8:	450000ef          	jal	1908 <neorv32_uart_puts>
    14bc:	d15ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14c0:	fff50537          	lui	a0,0xfff50
    14c4:	368000ef          	jal	182c <neorv32_uart_available>
    14c8:	d00504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14cc:	000025b7          	lui	a1,0x2
    14d0:	2ac58593          	addi	a1,a1,684 # 22ac <__neorv32_ram_size+0x2ac>
    14d4:	fff50537          	lui	a0,0xfff50
    14d8:	430000ef          	jal	1908 <neorv32_uart_puts>
    14dc:	cf5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14e0:	fff50537          	lui	a0,0xfff50
    14e4:	348000ef          	jal	182c <neorv32_uart_available>
    14e8:	ce0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    14ec:	000025b7          	lui	a1,0x2
    14f0:	1d458593          	addi	a1,a1,468 # 21d4 <__neorv32_ram_size+0x1d4>
    14f4:	fff50537          	lui	a0,0xfff50
    14f8:	410000ef          	jal	1908 <neorv32_uart_puts>
    14fc:	cd5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1500:	fff50537          	lui	a0,0xfff50
    1504:	328000ef          	jal	182c <neorv32_uart_available>
    1508:	cc0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    150c:	000025b7          	lui	a1,0x2
    1510:	1c058593          	addi	a1,a1,448 # 21c0 <__neorv32_ram_size+0x1c0>
    1514:	fff50537          	lui	a0,0xfff50
    1518:	3f0000ef          	jal	1908 <neorv32_uart_puts>
    151c:	cb5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1520:	fff50537          	lui	a0,0xfff50
    1524:	308000ef          	jal	182c <neorv32_uart_available>
    1528:	ca0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    152c:	000025b7          	lui	a1,0x2
    1530:	29858593          	addi	a1,a1,664 # 2298 <__neorv32_ram_size+0x298>
    1534:	fff50537          	lui	a0,0xfff50
    1538:	3d0000ef          	jal	1908 <neorv32_uart_puts>
    153c:	c95ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1540:	fff50537          	lui	a0,0xfff50
    1544:	2e8000ef          	jal	182c <neorv32_uart_available>
    1548:	c80504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    154c:	000025b7          	lui	a1,0x2
    1550:	28858593          	addi	a1,a1,648 # 2288 <__neorv32_ram_size+0x288>
    1554:	fff50537          	lui	a0,0xfff50
    1558:	3b0000ef          	jal	1908 <neorv32_uart_puts>
    155c:	c75ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1560:	fff50537          	lui	a0,0xfff50
    1564:	2c8000ef          	jal	182c <neorv32_uart_available>
    1568:	c60504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    156c:	000025b7          	lui	a1,0x2
    1570:	27858593          	addi	a1,a1,632 # 2278 <__neorv32_ram_size+0x278>
    1574:	fff50537          	lui	a0,0xfff50
    1578:	390000ef          	jal	1908 <neorv32_uart_puts>
    157c:	c55ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1580:	fff50537          	lui	a0,0xfff50
    1584:	2a8000ef          	jal	182c <neorv32_uart_available>
    1588:	c40504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    158c:	000025b7          	lui	a1,0x2
    1590:	26858593          	addi	a1,a1,616 # 2268 <__neorv32_ram_size+0x268>
    1594:	fff50537          	lui	a0,0xfff50
    1598:	370000ef          	jal	1908 <neorv32_uart_puts>
    159c:	c35ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a0:	fff50537          	lui	a0,0xfff50
    15a4:	288000ef          	jal	182c <neorv32_uart_available>
    15a8:	c20504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15ac:	000025b7          	lui	a1,0x2
    15b0:	25858593          	addi	a1,a1,600 # 2258 <__neorv32_ram_size+0x258>
    15b4:	fff50537          	lui	a0,0xfff50
    15b8:	350000ef          	jal	1908 <neorv32_uart_puts>
    15bc:	c15ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c0:	fff50537          	lui	a0,0xfff50
    15c4:	268000ef          	jal	182c <neorv32_uart_available>
    15c8:	c00504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15cc:	000025b7          	lui	a1,0x2
    15d0:	24858593          	addi	a1,a1,584 # 2248 <__neorv32_ram_size+0x248>
    15d4:	fff50537          	lui	a0,0xfff50
    15d8:	330000ef          	jal	1908 <neorv32_uart_puts>
    15dc:	bf5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e0:	fff50537          	lui	a0,0xfff50
    15e4:	248000ef          	jal	182c <neorv32_uart_available>
    15e8:	be0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15ec:	000025b7          	lui	a1,0x2
    15f0:	23858593          	addi	a1,a1,568 # 2238 <__neorv32_ram_size+0x238>
    15f4:	fff50537          	lui	a0,0xfff50
    15f8:	310000ef          	jal	1908 <neorv32_uart_puts>
    15fc:	bd5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1600:	fff50537          	lui	a0,0xfff50
    1604:	228000ef          	jal	182c <neorv32_uart_available>
    1608:	bc0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    160c:	000025b7          	lui	a1,0x2
    1610:	22858593          	addi	a1,a1,552 # 2228 <__neorv32_ram_size+0x228>
    1614:	fff50537          	lui	a0,0xfff50
    1618:	2f0000ef          	jal	1908 <neorv32_uart_puts>
    161c:	bb5ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1620:	fff50537          	lui	a0,0xfff50
    1624:	208000ef          	jal	182c <neorv32_uart_available>
    1628:	ba0504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    162c:	000025b7          	lui	a1,0x2
    1630:	21458593          	addi	a1,a1,532 # 2214 <__neorv32_ram_size+0x214>
    1634:	fff50537          	lui	a0,0xfff50
    1638:	2d0000ef          	jal	1908 <neorv32_uart_puts>
    163c:	b95ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1640:	fff50537          	lui	a0,0xfff50
    1644:	1e8000ef          	jal	182c <neorv32_uart_available>
    1648:	b80504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    164c:	000025b7          	lui	a1,0x2
    1650:	20458593          	addi	a1,a1,516 # 2204 <__neorv32_ram_size+0x204>
    1654:	fff50537          	lui	a0,0xfff50
    1658:	2b0000ef          	jal	1908 <neorv32_uart_puts>
    165c:	b75ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1660:	fff50537          	lui	a0,0xfff50
    1664:	1c8000ef          	jal	182c <neorv32_uart_available>
    1668:	b60504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    166c:	000025b7          	lui	a1,0x2
    1670:	1f458593          	addi	a1,a1,500 # 21f4 <__neorv32_ram_size+0x1f4>
    1674:	fff50537          	lui	a0,0xfff50
    1678:	290000ef          	jal	1908 <neorv32_uart_puts>
    167c:	b55ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1680:	fff50537          	lui	a0,0xfff50
    1684:	1a8000ef          	jal	182c <neorv32_uart_available>
    1688:	b40504e3          	beqz	a0,11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    168c:	000025b7          	lui	a1,0x2
    1690:	17c58593          	addi	a1,a1,380 # 217c <__neorv32_ram_size+0x17c>
    1694:	fff50537          	lui	a0,0xfff50
    1698:	270000ef          	jal	1908 <neorv32_uart_puts>
    169c:	b35ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    16a0:	03000593          	li	a1,48
    16a4:	fff50537          	lui	a0,0xfff50
    16a8:	24c000ef          	jal	18f4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    16ac:	07800593          	li	a1,120
    16b0:	fff50537          	lui	a0,0xfff50
    16b4:	240000ef          	jal	18f4 <neorv32_uart_putc>
    16b8:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    16bc:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16c0:	009957b3          	srl	a5,s2,s1
    16c4:	00f7f793          	andi	a5,a5,15
    16c8:	00f107b3          	add	a5,sp,a5
    16cc:	00c7c583          	lbu	a1,12(a5)
    16d0:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    16d4:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16d8:	21c000ef          	jal	18f4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    16dc:	ff3492e3          	bne	s1,s3,16c0 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16e0:	00100993          	li	s3,1
    16e4:	af9ff06f          	j	11dc <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e8:	000025b7          	lui	a1,0x2
    16ec:	2e858593          	addi	a1,a1,744 # 22e8 <__neorv32_ram_size+0x2e8>
    16f0:	fff50537          	lui	a0,0xfff50
    16f4:	214000ef          	jal	1908 <neorv32_uart_puts>
    16f8:	b35ff06f          	j	122c <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    16fc:	03000593          	li	a1,48
    1700:	fff50537          	lui	a0,0xfff50
    1704:	03512223          	sw	s5,36(sp)
    1708:	1ec000ef          	jal	18f4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    170c:	07800593          	li	a1,120
    1710:	fff50537          	lui	a0,0xfff50
    1714:	1e0000ef          	jal	18f4 <neorv32_uart_putc>
    1718:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    171c:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1720:	009a57b3          	srl	a5,s4,s1
    1724:	00f7f793          	andi	a5,a5,15
    1728:	00f107b3          	add	a5,sp,a5
    172c:	00c7c583          	lbu	a1,12(a5)
    1730:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1734:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1738:	1bc000ef          	jal	18f4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    173c:	ff5492e3          	bne	s1,s5,1720 <__neorv32_rte_panic_halt+0x41c>
    1740:	02412a83          	lw	s5,36(sp)
    1744:	addff06f          	j	1220 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1748:	000025b7          	lui	a1,0x2
    174c:	2e058593          	addi	a1,a1,736 # 22e0 <__neorv32_ram_size+0x2e0>
    1750:	fff50537          	lui	a0,0xfff50
    1754:	1b4000ef          	jal	1908 <neorv32_uart_puts>
    1758:	a91ff06f          	j	11e8 <__neorv32_rte_panic+0x1c8>
    175c:	000025b7          	lui	a1,0x2
    1760:	30858593          	addi	a1,a1,776 # 2308 <__neorv32_ram_size+0x308>
    1764:	fff50537          	lui	a0,0xfff50
    1768:	1a0000ef          	jal	1908 <neorv32_uart_puts>
    176c:	b99ff06f          	j	1304 <__neorv32_rte_panic_halt>
    1770:	000025b7          	lui	a1,0x2
    1774:	2f058593          	addi	a1,a1,752 # 22f0 <__neorv32_ram_size+0x2f0>
    1778:	fff50537          	lui	a0,0xfff50
    177c:	18c000ef          	jal	1908 <neorv32_uart_puts>
    1780:	b69ff06f          	j	12e8 <__neorv32_rte_panic+0x2c8>
    1784:	000025b7          	lui	a1,0x2
    1788:	2cc58593          	addi	a1,a1,716 # 22cc <__neorv32_ram_size+0x2cc>
    178c:	fff50537          	lui	a0,0xfff50
    1790:	178000ef          	jal	1908 <neorv32_uart_puts>
    1794:	9c1ff06f          	j	1154 <__neorv32_rte_panic+0x134>
    1798:	000025b7          	lui	a1,0x2
    179c:	07858593          	addi	a1,a1,120 # 2078 <__neorv32_ram_size+0x78>
    17a0:	fff50537          	lui	a0,0xfff50
    17a4:	164000ef          	jal	1908 <neorv32_uart_puts>
    17a8:	ba9ff06f          	j	1350 <__neorv32_rte_panic_halt+0x4c>
    17ac:	000025b7          	lui	a1,0x2
    17b0:	09458593          	addi	a1,a1,148 # 2094 <__neorv32_ram_size+0x94>
    17b4:	fff50537          	lui	a0,0xfff50
    17b8:	150000ef          	jal	1908 <neorv32_uart_puts>
    17bc:	a15ff06f          	j	11d0 <__neorv32_rte_panic+0x1b0>

000017c0 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    17c0:	000027b7          	lui	a5,0x2
    17c4:	80078793          	addi	a5,a5,-2048 # 1800 <neorv32_rte_setup+0x40>
    17c8:	30079073          	csrw	mstatus,a5
    17cc:	00000793          	li	a5,0
    17d0:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    17d4:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    17d8:	02079e63          	bnez	a5,1814 <neorv32_rte_setup+0x54>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17dc:	000015b7          	lui	a1,0x1
    17e0:	02058593          	addi	a1,a1,32 # 1020 <__neorv32_rte_panic>
    17e4:	b0c18613          	addi	a2,gp,-1268 # 8000030c <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    17e8:	00000713          	li	a4,0
    17ec:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17f0:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    17f4:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    17f8:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    17fc:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1800:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1804:	00f607b3          	add	a5,a2,a5
    1808:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    180c:	00170713          	addi	a4,a4,1
    1810:	fea710e3          	bne	a4,a0,17f0 <neorv32_rte_setup+0x30>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1814:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1818:	000017b7          	lui	a5,0x1
    181c:	ed878793          	addi	a5,a5,-296 # ed8 <__neorv32_rte_core>
    1820:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1824:	30579073          	csrw	mtvec,a5
}
    1828:	00008067          	ret

0000182c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    182c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1830:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1834:	02e50463          	beq	a0,a4,185c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1838:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    183c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1840:	00e78463          	beq	a5,a4,1848 <neorv32_uart_available+0x1c>
  }
}
    1844:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1848:	fffe07b7          	lui	a5,0xfffe0
    184c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1850:	020007b7          	lui	a5,0x2000
    1854:	00f57533          	and	a0,a0,a5
}
    1858:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    185c:	fffe07b7          	lui	a5,0xfffe0
    1860:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1864:	000207b7          	lui	a5,0x20
    1868:	00f57533          	and	a0,a0,a5
    186c:	00008067          	ret

00001870 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1870:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1874:	fffe07b7          	lui	a5,0xfffe0
    1878:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    187c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1880:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1884:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1888:	3ff00593          	li	a1,1023
    188c:	00f5ea63          	bltu	a1,a5,18a0 <neorv32_uart_setup+0x30>
    1890:	0300006f          	j	18c0 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1894:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1898:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    189c:	00f5fe63          	bgeu	a1,a5,18b8 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    18a0:	ffe68713          	addi	a4,a3,-2
    18a4:	ffd77713          	andi	a4,a4,-3
    18a8:	fe0706e3          	beqz	a4,1894 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    18ac:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    18b0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    18b4:	fef5e6e3          	bltu	a1,a5,18a0 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    18b8:	00369693          	slli	a3,a3,0x3
    18bc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18c0:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18c4:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18c8:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    18cc:	3ff7f793          	andi	a5,a5,1023
    18d0:	00d66633          	or	a2,a2,a3
    18d4:	00679793          	slli	a5,a5,0x6
    18d8:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18dc:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    18e0:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    18e4:	00d50463          	beq	a0,a3,18ec <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    18e8:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    18ec:	00e52023          	sw	a4,0(a0)
}
    18f0:	00008067          	ret

000018f4 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    18f4:	00052783          	lw	a5,0(a0)
    18f8:	00c79713          	slli	a4,a5,0xc
    18fc:	fe075ce3          	bgez	a4,18f4 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1900:	00b52223          	sw	a1,4(a0)
}
    1904:	00008067          	ret

00001908 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1908:	0005c683          	lbu	a3,0(a1)
    190c:	02068863          	beqz	a3,193c <neorv32_uart_puts+0x34>
    1910:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1914:	00d00813          	li	a6,13
    if (c == '\n') {
    1918:	00a00593          	li	a1,10
    191c:	02b68263          	beq	a3,a1,1940 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1920:	00052783          	lw	a5,0(a0)
    1924:	00c79713          	slli	a4,a5,0xc
    1928:	fe075ce3          	bgez	a4,1920 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    192c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1930:	00064683          	lbu	a3,0(a2)
    1934:	00160613          	addi	a2,a2,1
    1938:	fe0692e3          	bnez	a3,191c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    193c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1940:	00052783          	lw	a5,0(a0)
    1944:	00c79713          	slli	a4,a5,0xc
    1948:	fe075ce3          	bgez	a4,1940 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    194c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1950:	fd1ff06f          	j	1920 <neorv32_uart_puts+0x18>

00001954 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1954:	fa010113          	addi	sp,sp,-96
    1958:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    195c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1960:	00012e23          	sw	zero,28(sp)
    1964:	02012023          	sw	zero,32(sp)
    1968:	02012223          	sw	zero,36(sp)
    196c:	02012423          	sw	zero,40(sp)
    1970:	02012623          	sw	zero,44(sp)
    1974:	02012823          	sw	zero,48(sp)
    1978:	02012a23          	sw	zero,52(sp)
    197c:	02012c23          	sw	zero,56(sp)
    1980:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1984:	0a070e63          	beqz	a4,1a40 <neorv32_uart_vprintf+0xec>
    1988:	05212823          	sw	s2,80(sp)
    198c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1990:	00002937          	lui	s2,0x2
      switch (c) {
    1994:	000029b7          	lui	s3,0x2
    1998:	04812c23          	sw	s0,88(sp)
    199c:	04912a23          	sw	s1,84(sp)
    19a0:	05412423          	sw	s4,72(sp)
    19a4:	00060813          	mv	a6,a2
    19a8:	05512223          	sw	s5,68(sp)
    19ac:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    19b0:	59190913          	addi	s2,s2,1425 # 2591 <_ctype_+0x1>
      switch (c) {
    19b4:	53898993          	addi	s3,s3,1336 # 2538 <vww_filters+0x17c>
  while ((c = *format++)) {
    19b8:	00158613          	addi	a2,a1,1
    if (c == '%') {
    19bc:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    19c0:	00a00a13          	li	s4,10
    if (c == '%') {
    19c4:	0c971063          	bne	a4,s1,1a84 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    19c8:	0015c783          	lbu	a5,1(a1)
    19cc:	00100693          	li	a3,1
    19d0:	00258a93          	addi	s5,a1,2
    19d4:	01278733          	add	a4,a5,s2
    19d8:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    19dc:	00377713          	andi	a4,a4,3
    19e0:	0cd70063          	beq	a4,a3,1aa0 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    19e4:	02978063          	beq	a5,s1,1a04 <neorv32_uart_vprintf+0xb0>
    19e8:	f9d78713          	addi	a4,a5,-99
    19ec:	01500693          	li	a3,21
    19f0:	04e6ee63          	bltu	a3,a4,1a4c <neorv32_uart_vprintf+0xf8>
    19f4:	00271713          	slli	a4,a4,0x2
    19f8:	01370733          	add	a4,a4,s3
    19fc:	00072703          	lw	a4,0(a4)
    1a00:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a04:	00042783          	lw	a5,0(s0)
    1a08:	00c79713          	slli	a4,a5,0xc
    1a0c:	fe075ce3          	bgez	a4,1a04 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a10:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1a14:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a18:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1a1c:	0005c703          	lbu	a4,0(a1)
    1a20:	00158613          	addi	a2,a1,1
    1a24:	fa0710e3          	bnez	a4,19c4 <neorv32_uart_vprintf+0x70>
    1a28:	05812403          	lw	s0,88(sp)
    1a2c:	05412483          	lw	s1,84(sp)
    1a30:	05012903          	lw	s2,80(sp)
    1a34:	04c12983          	lw	s3,76(sp)
    1a38:	04812a03          	lw	s4,72(sp)
    1a3c:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1a40:	05c12083          	lw	ra,92(sp)
    1a44:	06010113          	addi	sp,sp,96
    1a48:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a4c:	00042703          	lw	a4,0(s0)
    1a50:	00c71693          	slli	a3,a4,0xc
    1a54:	fe06dce3          	bgez	a3,1a4c <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a58:	02500713          	li	a4,37
    1a5c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a60:	00042703          	lw	a4,0(s0)
    1a64:	00c71693          	slli	a3,a4,0xc
    1a68:	fe06dce3          	bgez	a3,1a60 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a6c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1a70:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1a74:	0005c703          	lbu	a4,0(a1)
    1a78:	00158613          	addi	a2,a1,1
    1a7c:	fa0706e3          	beqz	a4,1a28 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1a80:	f49704e3          	beq	a4,s1,19c8 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1a84:	25470263          	beq	a4,s4,1cc8 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1a88:	00042783          	lw	a5,0(s0)
    1a8c:	00c79693          	slli	a3,a5,0xc
    1a90:	fe06dce3          	bgez	a3,1a88 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1a94:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1a98:	00060593          	mv	a1,a2
    1a9c:	fd9ff06f          	j	1a74 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1aa0:	02078793          	addi	a5,a5,32
      switch (c) {
    1aa4:	0ff7f793          	zext.b	a5,a5
    1aa8:	f3dff06f          	j	19e4 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1aac:	00082583          	lw	a1,0(a6)
    1ab0:	00480893          	addi	a7,a6,4
    1ab4:	01000613          	li	a2,16
    1ab8:	01c10513          	addi	a0,sp,28
    1abc:	01112623          	sw	a7,12(sp)
    1ac0:	b60ff0ef          	jal	e20 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1ac4:	01c10513          	addi	a0,sp,28
    1ac8:	414000ef          	jal	1edc <strlen>
          while (i--) { // add leading zeros
    1acc:	00800793          	li	a5,8
    1ad0:	00c12883          	lw	a7,12(sp)
    1ad4:	02f50663          	beq	a0,a5,1b00 <neorv32_uart_vprintf+0x1ac>
    1ad8:	00700693          	li	a3,7
    1adc:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ae0:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1ae4:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ae8:	00042783          	lw	a5,0(s0)
    1aec:	00c79713          	slli	a4,a5,0xc
    1af0:	fe075ce3          	bgez	a4,1ae8 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1af4:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1af8:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1afc:	fec696e3          	bne	a3,a2,1ae8 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1b00:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b04:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1b08:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1b0c:	f60684e3          	beqz	a3,1a74 <neorv32_uart_vprintf+0x120>
    1b10:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1b14:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b18:	00d00513          	li	a0,13
    if (c == '\n') {
    1b1c:	02b68663          	beq	a3,a1,1b48 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b20:	00042783          	lw	a5,0(s0)
    1b24:	00c79713          	slli	a4,a5,0xc
    1b28:	fe075ce3          	bgez	a4,1b20 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1b2c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b30:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1b34:	fff64683          	lbu	a3,-1(a2)
    1b38:	fe0692e3          	bnez	a3,1b1c <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1b3c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1b40:	000a8593          	mv	a1,s5
    1b44:	f31ff06f          	j	1a74 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b48:	00042783          	lw	a5,0(s0)
    1b4c:	00c79713          	slli	a4,a5,0xc
    1b50:	fe075ce3          	bgez	a4,1b48 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b54:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b58:	fc9ff06f          	j	1b20 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1b5c:	00082583          	lw	a1,0(a6)
    1b60:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1b64:	1605ce63          	bltz	a1,1ce0 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1b68:	00a00613          	li	a2,10
    1b6c:	01c10513          	addi	a0,sp,28
    1b70:	01112623          	sw	a7,12(sp)
    1b74:	aacff0ef          	jal	e20 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1b78:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1b7c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1b80:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1b84:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1b88:	ee0686e3          	beqz	a3,1a74 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1b8c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1b90:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b94:	00d00513          	li	a0,13
    if (c == '\n') {
    1b98:	02b68263          	beq	a3,a1,1bbc <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b9c:	00042783          	lw	a5,0(s0)
    1ba0:	00c79713          	slli	a4,a5,0xc
    1ba4:	fe075ce3          	bgez	a4,1b9c <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1ba8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bac:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1bb0:	fff64683          	lbu	a3,-1(a2)
    1bb4:	f80684e3          	beqz	a3,1b3c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1bb8:	feb692e3          	bne	a3,a1,1b9c <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bbc:	00042783          	lw	a5,0(s0)
    1bc0:	00c79713          	slli	a4,a5,0xc
    1bc4:	fe075ce3          	bgez	a4,1bbc <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bc8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bcc:	fd1ff06f          	j	1b9c <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1bd0:	00082683          	lw	a3,0(a6)
    1bd4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bd8:	00042783          	lw	a5,0(s0)
    1bdc:	00c79713          	slli	a4,a5,0xc
    1be0:	fe075ce3          	bgez	a4,1bd8 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1be4:	0ff6f793          	zext.b	a5,a3
    1be8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1bec:	000a8593          	mv	a1,s5
          break;
    1bf0:	e85ff06f          	j	1a74 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1bf4:	00082583          	lw	a1,0(a6)
    1bf8:	00480893          	addi	a7,a6,4
    1bfc:	00a00613          	li	a2,10
    1c00:	01c10513          	addi	a0,sp,28
    1c04:	01112623          	sw	a7,12(sp)
    1c08:	a18ff0ef          	jal	e20 <neorv32_aux_itoa>
    1c0c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1c10:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1c14:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1c18:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1c1c:	e4068ce3          	beqz	a3,1a74 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1c20:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1c24:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c28:	00d00513          	li	a0,13
    if (c == '\n') {
    1c2c:	02b68263          	beq	a3,a1,1c50 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c30:	00042783          	lw	a5,0(s0)
    1c34:	00c79713          	slli	a4,a5,0xc
    1c38:	fe075ce3          	bgez	a4,1c30 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1c3c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c40:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c44:	fff64683          	lbu	a3,-1(a2)
    1c48:	ee068ae3          	beqz	a3,1b3c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1c4c:	feb692e3          	bne	a3,a1,1c30 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c50:	00042783          	lw	a5,0(s0)
    1c54:	00c79713          	slli	a4,a5,0xc
    1c58:	fe075ce3          	bgez	a4,1c50 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c5c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c60:	fd1ff06f          	j	1c30 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1c64:	00082783          	lw	a5,0(a6)
    1c68:	00480513          	addi	a0,a6,4
    1c6c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1c70:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1c74:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1c78:	de068ee3          	beqz	a3,1a74 <neorv32_uart_vprintf+0x120>
    1c7c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1c80:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c84:	00d00813          	li	a6,13
    if (c == '\n') {
    1c88:	02b68663          	beq	a3,a1,1cb4 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c8c:	00042783          	lw	a5,0(s0)
    1c90:	00c79713          	slli	a4,a5,0xc
    1c94:	fe075ce3          	bgez	a4,1c8c <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c98:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1c9c:	00064683          	lbu	a3,0(a2)
    1ca0:	00160613          	addi	a2,a2,1
    1ca4:	fe0692e3          	bnez	a3,1c88 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1ca8:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1cac:	000a8593          	mv	a1,s5
    1cb0:	dc5ff06f          	j	1a74 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cb4:	00042783          	lw	a5,0(s0)
    1cb8:	00c79713          	slli	a4,a5,0xc
    1cbc:	fe075ce3          	bgez	a4,1cb4 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cc0:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cc4:	fc9ff06f          	j	1c8c <neorv32_uart_vprintf+0x338>
    1cc8:	00042783          	lw	a5,0(s0)
    1ccc:	00c79693          	slli	a3,a5,0xc
    1cd0:	fe06dce3          	bgez	a3,1cc8 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cd4:	00d00793          	li	a5,13
    1cd8:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cdc:	dadff06f          	j	1a88 <neorv32_uart_vprintf+0x134>
            n = -n;
    1ce0:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ce4:	00042783          	lw	a5,0(s0)
    1ce8:	00c79713          	slli	a4,a5,0xc
    1cec:	fe075ce3          	bgez	a4,1ce4 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cf0:	02d00793          	li	a5,45
    1cf4:	00f42223          	sw	a5,4(s0)
    1cf8:	e71ff06f          	j	1b68 <neorv32_uart_vprintf+0x214>

00001cfc <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1cfc:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1d00:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d04:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d08:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1d0c:	00112e23          	sw	ra,28(sp)
    1d10:	02d12623          	sw	a3,44(sp)
    1d14:	02e12823          	sw	a4,48(sp)
    1d18:	02f12a23          	sw	a5,52(sp)
    1d1c:	03012c23          	sw	a6,56(sp)
    1d20:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1d24:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1d28:	c2dff0ef          	jal	1954 <neorv32_uart_vprintf>
  va_end(args);
}
    1d2c:	01c12083          	lw	ra,28(sp)
    1d30:	04010113          	addi	sp,sp,64
    1d34:	00008067          	ret

00001d38 <memset>:
    1d38:	01f00793          	li	a5,31
    1d3c:	00050693          	mv	a3,a0
    1d40:	10c7f463          	bgeu	a5,a2,1e48 <memset+0x110>
    1d44:	0036f713          	andi	a4,a3,3
    1d48:	02070663          	beqz	a4,1d74 <memset+0x3c>
    1d4c:	00000297          	auipc	t0,0x0
    1d50:	00271313          	slli	t1,a4,0x2
    1d54:	006282b3          	add	t0,t0,t1
    1d58:	00008313          	mv	t1,ra
    1d5c:	17c280e7          	jalr	380(t0) # 1ec8 <memset+0x190>
    1d60:	00030093          	mv	ra,t1
    1d64:	ffc70713          	addi	a4,a4,-4
    1d68:	00e60633          	add	a2,a2,a4
    1d6c:	40e686b3          	sub	a3,a3,a4
    1d70:	0cc7fc63          	bgeu	a5,a2,1e48 <memset+0x110>
    1d74:	00059463          	bnez	a1,1d7c <memset+0x44>
    1d78:	0180006f          	j	1d90 <memset+0x58>
    1d7c:	0ff5f593          	zext.b	a1,a1
    1d80:	00859293          	slli	t0,a1,0x8
    1d84:	0055e5b3          	or	a1,a1,t0
    1d88:	01059293          	slli	t0,a1,0x10
    1d8c:	0055e5b3          	or	a1,a1,t0
    1d90:	ffc67293          	andi	t0,a2,-4
    1d94:	00568333          	add	t1,a3,t0
    1d98:	07c2f293          	andi	t0,t0,124
    1d9c:	00028e63          	beqz	t0,1db8 <memset+0x80>
    1da0:	405002b3          	neg	t0,t0
    1da4:	08028293          	addi	t0,t0,128
    1da8:	405686b3          	sub	a3,a3,t0
    1dac:	00000397          	auipc	t2,0x0
    1db0:	005383b3          	add	t2,t2,t0
    1db4:	00c38067          	jr	12(t2) # 1db8 <memset+0x80>
    1db8:	00b6a023          	sw	a1,0(a3)
    1dbc:	00b6a223          	sw	a1,4(a3)
    1dc0:	00b6a423          	sw	a1,8(a3)
    1dc4:	00b6a623          	sw	a1,12(a3)
    1dc8:	00b6a823          	sw	a1,16(a3)
    1dcc:	00b6aa23          	sw	a1,20(a3)
    1dd0:	00b6ac23          	sw	a1,24(a3)
    1dd4:	00b6ae23          	sw	a1,28(a3)
    1dd8:	02b6a023          	sw	a1,32(a3)
    1ddc:	02b6a223          	sw	a1,36(a3)
    1de0:	02b6a423          	sw	a1,40(a3)
    1de4:	02b6a623          	sw	a1,44(a3)
    1de8:	02b6a823          	sw	a1,48(a3)
    1dec:	02b6aa23          	sw	a1,52(a3)
    1df0:	02b6ac23          	sw	a1,56(a3)
    1df4:	02b6ae23          	sw	a1,60(a3)
    1df8:	04b6a023          	sw	a1,64(a3)
    1dfc:	04b6a223          	sw	a1,68(a3)
    1e00:	04b6a423          	sw	a1,72(a3)
    1e04:	04b6a623          	sw	a1,76(a3)
    1e08:	04b6a823          	sw	a1,80(a3)
    1e0c:	04b6aa23          	sw	a1,84(a3)
    1e10:	04b6ac23          	sw	a1,88(a3)
    1e14:	04b6ae23          	sw	a1,92(a3)
    1e18:	06b6a023          	sw	a1,96(a3)
    1e1c:	06b6a223          	sw	a1,100(a3)
    1e20:	06b6a423          	sw	a1,104(a3)
    1e24:	06b6a623          	sw	a1,108(a3)
    1e28:	06b6a823          	sw	a1,112(a3)
    1e2c:	06b6aa23          	sw	a1,116(a3)
    1e30:	06b6ac23          	sw	a1,120(a3)
    1e34:	06b6ae23          	sw	a1,124(a3)
    1e38:	08068693          	addi	a3,a3,128
    1e3c:	f666eee3          	bltu	a3,t1,1db8 <memset+0x80>
    1e40:	00367613          	andi	a2,a2,3
    1e44:	08060a63          	beqz	a2,1ed8 <memset+0x1a0>
    1e48:	00000297          	auipc	t0,0x0
    1e4c:	40c78633          	sub	a2,a5,a2
    1e50:	00261613          	slli	a2,a2,0x2
    1e54:	00c282b3          	add	t0,t0,a2
    1e58:	01428067          	jr	20(t0) # 1e5c <memset+0x124>
    1e5c:	00b68f23          	sb	a1,30(a3)
    1e60:	00b68ea3          	sb	a1,29(a3)
    1e64:	00b68e23          	sb	a1,28(a3)
    1e68:	00b68da3          	sb	a1,27(a3)
    1e6c:	00b68d23          	sb	a1,26(a3)
    1e70:	00b68ca3          	sb	a1,25(a3)
    1e74:	00b68c23          	sb	a1,24(a3)
    1e78:	00b68ba3          	sb	a1,23(a3)
    1e7c:	00b68b23          	sb	a1,22(a3)
    1e80:	00b68aa3          	sb	a1,21(a3)
    1e84:	00b68a23          	sb	a1,20(a3)
    1e88:	00b689a3          	sb	a1,19(a3)
    1e8c:	00b68923          	sb	a1,18(a3)
    1e90:	00b688a3          	sb	a1,17(a3)
    1e94:	00b68823          	sb	a1,16(a3)
    1e98:	00b687a3          	sb	a1,15(a3)
    1e9c:	00b68723          	sb	a1,14(a3)
    1ea0:	00b686a3          	sb	a1,13(a3)
    1ea4:	00b68623          	sb	a1,12(a3)
    1ea8:	00b685a3          	sb	a1,11(a3)
    1eac:	00b68523          	sb	a1,10(a3)
    1eb0:	00b684a3          	sb	a1,9(a3)
    1eb4:	00b68423          	sb	a1,8(a3)
    1eb8:	00b683a3          	sb	a1,7(a3)
    1ebc:	00b68323          	sb	a1,6(a3)
    1ec0:	00b682a3          	sb	a1,5(a3)
    1ec4:	00b68223          	sb	a1,4(a3)
    1ec8:	00b681a3          	sb	a1,3(a3)
    1ecc:	00b68123          	sb	a1,2(a3)
    1ed0:	00b680a3          	sb	a1,1(a3)
    1ed4:	00b68023          	sb	a1,0(a3)
    1ed8:	00008067          	ret

00001edc <strlen>:
    1edc:	00357793          	andi	a5,a0,3
    1ee0:	00050713          	mv	a4,a0
    1ee4:	04079c63          	bnez	a5,1f3c <strlen+0x60>
    1ee8:	7f7f86b7          	lui	a3,0x7f7f8
    1eec:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    1ef0:	fff00593          	li	a1,-1
    1ef4:	00072603          	lw	a2,0(a4)
    1ef8:	00470713          	addi	a4,a4,4
    1efc:	00d677b3          	and	a5,a2,a3
    1f00:	00d787b3          	add	a5,a5,a3
    1f04:	00c7e7b3          	or	a5,a5,a2
    1f08:	00d7e7b3          	or	a5,a5,a3
    1f0c:	feb784e3          	beq	a5,a1,1ef4 <strlen+0x18>
    1f10:	ffc74683          	lbu	a3,-4(a4)
    1f14:	40a707b3          	sub	a5,a4,a0
    1f18:	04068463          	beqz	a3,1f60 <strlen+0x84>
    1f1c:	ffd74683          	lbu	a3,-3(a4)
    1f20:	02068c63          	beqz	a3,1f58 <strlen+0x7c>
    1f24:	ffe74503          	lbu	a0,-2(a4)
    1f28:	00a03533          	snez	a0,a0
    1f2c:	00f50533          	add	a0,a0,a5
    1f30:	ffe50513          	addi	a0,a0,-2
    1f34:	00008067          	ret
    1f38:	fa0688e3          	beqz	a3,1ee8 <strlen+0xc>
    1f3c:	00074783          	lbu	a5,0(a4)
    1f40:	00170713          	addi	a4,a4,1
    1f44:	00377693          	andi	a3,a4,3
    1f48:	fe0798e3          	bnez	a5,1f38 <strlen+0x5c>
    1f4c:	40a70733          	sub	a4,a4,a0
    1f50:	fff70513          	addi	a0,a4,-1
    1f54:	00008067          	ret
    1f58:	ffd78513          	addi	a0,a5,-3
    1f5c:	00008067          	ret
    1f60:	ffc78513          	addi	a0,a5,-4
    1f64:	00008067          	ret
