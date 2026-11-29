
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x2c4>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	6b838393          	addi	t2,t2,1720 # 26ec <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <output_axi>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <output_axi>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <output_axi>
      54:	80000597          	auipc	a1,0x80000
      58:	18c58593          	addi	a1,a1,396 # 800001e0 <__crt0_bss_end>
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
     124:	ee040413          	addi	s0,s0,-288 # 2000 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	ed848493          	addi	s1,s1,-296 # 2000 <__fini_array_end>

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
     148:	9bc60613          	addi	a2,a2,-1604 # b00 <main>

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
     184:	e8040413          	addi	s0,s0,-384 # 2000 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	e7848493          	addi	s1,s1,-392 # 2000 <__fini_array_end>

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

000001c0 <layer_axi.constprop.0>:
           ((uint32_t)(uint8_t)second << 8) |
           ((uint32_t)(uint8_t)third << 16) |
           ((uint32_t)(uint8_t)fourth << 24);
}

static __attribute__((noinline)) uint32_t layer_axi(const int8_t *restrict input,
     1c0:	f8010113          	addi	sp,sp,-128
     1c4:	07212a23          	sw	s2,116(sp)
     1c8:	07312823          	sw	s3,112(sp)
     1cc:	07412623          	sw	s4,108(sp)
     1d0:	07512423          	sw	s5,104(sp)
     1d4:	05b12823          	sw	s11,80(sp)
     1d8:	06812e23          	sw	s0,124(sp)
     1dc:	06912c23          	sw	s1,120(sp)
     1e0:	07612223          	sw	s6,100(sp)
     1e4:	07712023          	sw	s7,96(sp)
     1e8:	05812e23          	sw	s8,92(sp)
     1ec:	05912c23          	sw	s9,88(sp)
     1f0:	05a12a23          	sw	s10,84(sp)
           ((uint32_t)(uint8_t)third << 16) |
     1f4:	8801a603          	lw	a2,-1920(gp) # 80000080 <input_block>
     1f8:	88018793          	addi	a5,gp,-1920 # 80000080 <input_block>
     1fc:	0047a683          	lw	a3,4(a5)
    const uint32_t activation_start = phase_cycle();
#endif
    // All four output-channel groups consume the same activation block.
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
        const int8_t *const a = &input[4U * word];
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     200:	f0000737          	lui	a4,0xf0000
     204:	00c72823          	sw	a2,16(a4) # f0000010 <__crt0_stack_top+0x6fffe010>
     208:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     20c:	0087a603          	lw	a2,8(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     210:	00d72a23          	sw	a3,20(a4) # f0000014 <__crt0_stack_top+0x6fffe014>
           ((uint32_t)(uint8_t)third << 16) |
     214:	00c7a683          	lw	a3,12(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     218:	f0000737          	lui	a4,0xf0000
     21c:	00c72c23          	sw	a2,24(a4) # f0000018 <__crt0_stack_top+0x6fffe018>
     220:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     224:	0107a603          	lw	a2,16(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     228:	00d72e23          	sw	a3,28(a4) # f000001c <__crt0_stack_top+0x6fffe01c>
           ((uint32_t)(uint8_t)third << 16) |
     22c:	0147a683          	lw	a3,20(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     230:	f0000737          	lui	a4,0xf0000
     234:	02c72023          	sw	a2,32(a4) # f0000020 <__crt0_stack_top+0x6fffe020>
     238:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     23c:	0187a603          	lw	a2,24(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     240:	02d72223          	sw	a3,36(a4) # f0000024 <__crt0_stack_top+0x6fffe024>
           ((uint32_t)(uint8_t)third << 16) |
     244:	01c7a683          	lw	a3,28(a5)
static __attribute__((noinline)) uint32_t layer_axi(const int8_t *restrict input,
     248:	04a12423          	sw	a0,72(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     24c:	f00007b7          	lui	a5,0xf0000
     250:	02c7a423          	sw	a2,40(a5) # f0000028 <__crt0_stack_top+0x6fffe028>
     254:	f0000737          	lui	a4,0xf0000
     258:	02d72623          	sw	a3,44(a4) # f000002c <__crt0_stack_top+0x6fffe02c>
     25c:	08c70793          	addi	a5,a4,140
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
     260:	00451713          	slli	a4,a0,0x4
     264:	00f707b3          	add	a5,a4,a5
     268:	02f12023          	sw	a5,32(sp)
     26c:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) uint32_t layer_axi(const int8_t *restrict input,
     270:	04b12223          	sw	a1,68(sp)
     274:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
     278:	8a018593          	addi	a1,gp,-1888 # 800000a0 <corrected_bias>
     27c:	00002537          	lui	a0,0x2
     280:	00002637          	lui	a2,0x2
     284:	02b12623          	sw	a1,44(sp)
     288:	000026b7          	lui	a3,0x2
     28c:	41050593          	addi	a1,a0,1040 # 2410 <vww_shift>
     290:	42060613          	addi	a2,a2,1056 # 2420 <vww_multiplier>
#endif

        uint32_t tile_polls = 0;
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     294:	f0000ab7          	lui	s5,0xf0000
     298:	04f12623          	sw	a5,76(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     29c:	00300793          	li	a5,3
     2a0:	02b12423          	sw	a1,40(sp)
     2a4:	02c12223          	sw	a2,36(sp)
     2a8:	46068d93          	addi	s11,a3,1120 # 2460 <vww_weights>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     2ac:	004a8a93          	addi	s5,s5,4 # f0000004 <__crt0_stack_top+0x6fffe004>
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     2b0:	02f12823          	sw	a5,48(sp)
    uint32_t polls = 0;
     2b4:	02012a23          	sw	zero,52(sp)
                break;
            }
            if (tile_polls == POLL_LIMIT) {
     2b8:	20000a13          	li	s4,512
    if (result > VWW_ACT_MAX) {
     2bc:	07f00993          	li	s3,127
    if (result < VWW_ACT_MIN) {
     2c0:	f8000913          	li	s2,-128
        const uint32_t bank = first / OUTPUT_TILE_CHANNELS;
     2c4:	03012783          	lw	a5,48(sp)
        if (reload_weights) {
     2c8:	04412703          	lw	a4,68(sp)
        const uint32_t bank = first / OUTPUT_TILE_CHANNELS;
     2cc:	ffd78793          	addi	a5,a5,-3
     2d0:	0027d793          	srli	a5,a5,0x2
        if (reload_weights) {
     2d4:	44071663          	bnez	a4,720 <layer_axi.constprop.0+0x560>
        regs[START_WORD] = 1U | (bank << 1);
     2d8:	00179793          	slli	a5,a5,0x1
     2dc:	f0000737          	lui	a4,0xf0000
     2e0:	0017e793          	ori	a5,a5,1
     2e4:	00f72023          	sw	a5,0(a4) # f0000000 <__crt0_stack_top+0x6fffe000>
        uint32_t tile_polls = 0;
     2e8:	00000713          	li	a4,0
     2ec:	0080006f          	j	2f4 <layer_axi.constprop.0+0x134>
            if (tile_polls == POLL_LIMIT) {
     2f0:	5d470663          	beq	a4,s4,8bc <layer_axi.constprop.0+0x6fc>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     2f4:	000aa783          	lw	a5,0(s5)
            ++tile_polls;
     2f8:	00170713          	addi	a4,a4,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     2fc:	0017f793          	andi	a5,a5,1
     300:	fe0788e3          	beqz	a5,2f0 <layer_axi.constprop.0+0x130>
                return 0;
            }
        } while (true);
        polls += tile_polls;
     304:	03412783          	lw	a5,52(sp)
     308:	00e787b3          	add	a5,a5,a4
     30c:	02f12a23          	sw	a5,52(sp)
        __asm__ volatile ("" : : "m"(accumulated) : "memory");
#endif
#ifdef VWW_PROFILE_PHASES
        const uint32_t requantize_start = phase_cycle();
#endif
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     310:	04812783          	lw	a5,72(sp)
     314:	38078863          	beqz	a5,6a4 <layer_axi.constprop.0+0x4e4>
    const int32_t shift = vww_shift[channel];
     318:	02812783          	lw	a5,40(sp)
     31c:	00078b03          	lb	s6,0(a5)
     320:	00178483          	lb	s1,1(a5)
     324:	00278403          	lb	s0,2(a5)
     328:	00378383          	lb	t2,3(a5)
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     32c:	41600eb3          	neg	t4,s6
     330:	41fb5793          	srai	a5,s6,0x1f
     334:	00fefeb3          	and	t4,t4,a5
     338:	40900e33          	neg	t3,s1
     33c:	41f4d793          	srai	a5,s1,0x1f
     340:	00fe7e33          	and	t3,t3,a5
     344:	40800333          	neg	t1,s0
     348:	41f45793          	srai	a5,s0,0x1f
     34c:	00f37333          	and	t1,t1,a5
     350:	407008b3          	neg	a7,t2
     354:	41f3d793          	srai	a5,t2,0x1f
     358:	00f8f8b3          	and	a7,a7,a5
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     35c:	00100793          	li	a5,1
     360:	01d79833          	sll	a6,a5,t4
     364:	01c79533          	sll	a0,a5,t3
     368:	006795b3          	sll	a1,a5,t1
     36c:	01179633          	sll	a2,a5,a7
#ifdef VWW_GROUP_ACCUMULATORS
                const int32_t raw = accumulated[index];
#else
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
#endif
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     370:	02c12783          	lw	a5,44(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     374:	fff80813          	addi	a6,a6,-1
     378:	fff50513          	addi	a0,a0,-1
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     37c:	0007a283          	lw	t0,0(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     380:	02412783          	lw	a5,36(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     384:	fff58593          	addi	a1,a1,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     388:	fff4cc93          	not	s9,s1
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     38c:	0007a683          	lw	a3,0(a5)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     390:	02c12783          	lw	a5,44(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     394:	fff60613          	addi	a2,a2,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     398:	fff44c13          	not	s8,s0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     39c:	0047af83          	lw	t6,4(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     3a0:	02412783          	lw	a5,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     3a4:	41fcdc93          	srai	s9,s9,0x1f
     3a8:	fff3cb93          	not	s7,t2
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     3ac:	0047a703          	lw	a4,4(a5)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     3b0:	02c12783          	lw	a5,44(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     3b4:	41fc5c13          	srai	s8,s8,0x1f
     3b8:	41fbdb93          	srai	s7,s7,0x1f
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     3bc:	0087af03          	lw	t5,8(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     3c0:	02412783          	lw	a5,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     3c4:	fffb4d13          	not	s10,s6
     3c8:	41fd5d13          	srai	s10,s10,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     3cc:	0087a783          	lw	a5,8(a5)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     3d0:	01ab7d33          	and	s10,s6,s10
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     3d4:	02f12c23          	sw	a5,56(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     3d8:	00185793          	srli	a5,a6,0x1
     3dc:	00f12223          	sw	a5,4(sp)
     3e0:	00155793          	srli	a5,a0,0x1
     3e4:	00f12623          	sw	a5,12(sp)
     3e8:	0015d793          	srli	a5,a1,0x1
     3ec:	00f12a23          	sw	a5,20(sp)
     3f0:	00165793          	srli	a5,a2,0x1
     3f4:	02f12e23          	sw	a5,60(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     3f8:	0194f7b3          	and	a5,s1,s9
     3fc:	00f12423          	sw	a5,8(sp)
     400:	018477b3          	and	a5,s0,s8
     404:	00f12823          	sw	a5,16(sp)
     408:	0173f7b3          	and	a5,t2,s7
     40c:	00f12e23          	sw	a5,28(sp)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     410:	02c12783          	lw	a5,44(sp)
     414:	03012383          	lw	t2,48(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     418:	f0000437          	lui	s0,0xf0000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     41c:	00c7a783          	lw	a5,12(a5)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     420:	08c40413          	addi	s0,s0,140 # f000008c <__crt0_stack_top+0x6fffe08c>
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     424:	00f12c23          	sw	a5,24(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     428:	02412783          	lw	a5,36(sp)
     42c:	00c7ab03          	lw	s6,12(a5)
     430:	04c12783          	lw	a5,76(sp)
     434:	05b12023          	sw	s11,64(sp)
     438:	03c12b83          	lw	s7,60(sp)
     43c:	007784b3          	add	s1,a5,t2
     440:	03812783          	lw	a5,56(sp)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     444:	ff442383          	lw	t2,-12(s0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     448:	c0000cb7          	lui	s9,0xc0000
     44c:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     450:	005383b3          	add	t2,t2,t0
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     454:	01a393b3          	sll	t2,t2,s10
    const int64_t product = (int64_t)value * multiplier;
     458:	02d39db3          	mulh	s11,t2,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     45c:	fff00c13          	li	s8,-1
    const int64_t product = (int64_t)value * multiplier;
     460:	02d383b3          	mul	t2,t2,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     464:	000dc663          	bltz	s11,470 <layer_axi.constprop.0+0x2b0>
     468:	40000cb7          	lui	s9,0x40000
     46c:	00000c13          	li	s8,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     470:	007c83b3          	add	t2,s9,t2
     474:	0193bcb3          	sltu	s9,t2,s9
     478:	01bc0c33          	add	s8,s8,s11
     47c:	018c8c33          	add	s8,s9,s8
     480:	41fc5c93          	srai	s9,s8,0x1f
     484:	001cdc93          	srli	s9,s9,0x1
     488:	007c83b3          	add	t2,s9,t2
     48c:	0193bcb3          	sltu	s9,t2,s9
     490:	018c8cb3          	add	s9,s9,s8
     494:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     498:	00412c03          	lw	s8,4(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     49c:	01f3d393          	srli	t2,t2,0x1f
     4a0:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4a4:	01f3dc93          	srli	s9,t2,0x1f
     4a8:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     4ac:	00787c33          	and	s8,a6,t2
    return (value >> exponent) + (remainder > threshold);
     4b0:	018cbc33          	sltu	s8,s9,s8
     4b4:	41d3d3b3          	sra	t2,t2,t4
     4b8:	007c0c33          	add	s8,s8,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     4bc:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     4c0:	0189d463          	bge	s3,s8,4c8 <layer_axi.constprop.0+0x308>
     4c4:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     4c8:	012c5463          	bge	s8,s2,4d0 <layer_axi.constprop.0+0x310>
     4cc:	f8000c13          	li	s8,-128
    return (int8_t)result;
     4d0:	01848023          	sb	s8,0(s1)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     4d4:	ff842383          	lw	t2,-8(s0)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     4d8:	00812c03          	lw	s8,8(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     4dc:	c0000cb7          	lui	s9,0xc0000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     4e0:	01f383b3          	add	t2,t2,t6
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     4e4:	018393b3          	sll	t2,t2,s8
    const int64_t product = (int64_t)value * multiplier;
     4e8:	02e39db3          	mulh	s11,t2,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     4ec:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     4f0:	fff00c13          	li	s8,-1
    const int64_t product = (int64_t)value * multiplier;
     4f4:	02e383b3          	mul	t2,t2,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     4f8:	000dc663          	bltz	s11,504 <layer_axi.constprop.0+0x344>
     4fc:	40000cb7          	lui	s9,0x40000
     500:	00000c13          	li	s8,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     504:	007c83b3          	add	t2,s9,t2
     508:	0193bcb3          	sltu	s9,t2,s9
     50c:	01bc0c33          	add	s8,s8,s11
     510:	018c8c33          	add	s8,s9,s8
     514:	41fc5c93          	srai	s9,s8,0x1f
     518:	001cdc93          	srli	s9,s9,0x1
     51c:	007c83b3          	add	t2,s9,t2
     520:	0193bcb3          	sltu	s9,t2,s9
     524:	018c8cb3          	add	s9,s9,s8
     528:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     52c:	00c12c03          	lw	s8,12(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     530:	01f3d393          	srli	t2,t2,0x1f
     534:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     538:	01f3dc93          	srli	s9,t2,0x1f
     53c:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     540:	00757c33          	and	s8,a0,t2
    return (value >> exponent) + (remainder > threshold);
     544:	018cbc33          	sltu	s8,s9,s8
     548:	41c3d3b3          	sra	t2,t2,t3
     54c:	007c0c33          	add	s8,s8,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     550:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     554:	0189d463          	bge	s3,s8,55c <layer_axi.constprop.0+0x39c>
     558:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     55c:	012c5463          	bge	s8,s2,564 <layer_axi.constprop.0+0x3a4>
     560:	f8000c13          	li	s8,-128
    return (int8_t)result;
     564:	018480a3          	sb	s8,1(s1)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     568:	ffc42383          	lw	t2,-4(s0)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     56c:	01012c03          	lw	s8,16(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     570:	c0000cb7          	lui	s9,0xc0000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     574:	01e383b3          	add	t2,t2,t5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     578:	018393b3          	sll	t2,t2,s8
    const int64_t product = (int64_t)value * multiplier;
     57c:	02f39db3          	mulh	s11,t2,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     580:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     584:	fff00c13          	li	s8,-1
    const int64_t product = (int64_t)value * multiplier;
     588:	02f383b3          	mul	t2,t2,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     58c:	000dc663          	bltz	s11,598 <layer_axi.constprop.0+0x3d8>
     590:	40000cb7          	lui	s9,0x40000
     594:	00000c13          	li	s8,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     598:	007c83b3          	add	t2,s9,t2
     59c:	0193bcb3          	sltu	s9,t2,s9
     5a0:	01bc0c33          	add	s8,s8,s11
     5a4:	018c8c33          	add	s8,s9,s8
     5a8:	41fc5c93          	srai	s9,s8,0x1f
     5ac:	001cdc93          	srli	s9,s9,0x1
     5b0:	007c83b3          	add	t2,s9,t2
     5b4:	0193bcb3          	sltu	s9,t2,s9
     5b8:	018c8cb3          	add	s9,s9,s8
     5bc:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5c0:	01412c03          	lw	s8,20(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     5c4:	01f3d393          	srli	t2,t2,0x1f
     5c8:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5cc:	01f3dc93          	srli	s9,t2,0x1f
     5d0:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     5d4:	0075fc33          	and	s8,a1,t2
    return (value >> exponent) + (remainder > threshold);
     5d8:	018cbc33          	sltu	s8,s9,s8
     5dc:	4063d3b3          	sra	t2,t2,t1
     5e0:	007c0c33          	add	s8,s8,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     5e4:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     5e8:	0189d463          	bge	s3,s8,5f0 <layer_axi.constprop.0+0x430>
     5ec:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     5f0:	012c5463          	bge	s8,s2,5f8 <layer_axi.constprop.0+0x438>
     5f4:	f8000c13          	li	s8,-128
    return (int8_t)result;
     5f8:	01848123          	sb	s8,2(s1)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     5fc:	00042383          	lw	t2,0(s0)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     600:	01812c03          	lw	s8,24(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     604:	c0000cb7          	lui	s9,0xc0000
     608:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     60c:	018383b3          	add	t2,t2,s8
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     610:	01c12c03          	lw	s8,28(sp)
     614:	018393b3          	sll	t2,t2,s8
    const int64_t product = (int64_t)value * multiplier;
     618:	03639db3          	mulh	s11,t2,s6
    const int64_t nudge = product >= 0 ? half : 1 - half;
     61c:	fff00c13          	li	s8,-1
    const int64_t product = (int64_t)value * multiplier;
     620:	036383b3          	mul	t2,t2,s6
    const int64_t nudge = product >= 0 ? half : 1 - half;
     624:	000dc663          	bltz	s11,630 <layer_axi.constprop.0+0x470>
     628:	40000cb7          	lui	s9,0x40000
     62c:	00000c13          	li	s8,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     630:	007c83b3          	add	t2,s9,t2
     634:	0193bcb3          	sltu	s9,t2,s9
     638:	01bc0c33          	add	s8,s8,s11
     63c:	018c8c33          	add	s8,s9,s8
     640:	41fc5c93          	srai	s9,s8,0x1f
     644:	001cdc93          	srli	s9,s9,0x1
     648:	007c83b3          	add	t2,s9,t2
     64c:	0193bcb3          	sltu	s9,t2,s9
     650:	018c8cb3          	add	s9,s9,s8
     654:	001c9c93          	slli	s9,s9,0x1
     658:	01f3d393          	srli	t2,t2,0x1f
     65c:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     660:	01f3dc93          	srli	s9,t2,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     664:	00767c33          	and	s8,a2,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     668:	017c8cb3          	add	s9,s9,s7
    return (value >> exponent) + (remainder > threshold);
     66c:	018cbc33          	sltu	s8,s9,s8
     670:	4113d3b3          	sra	t2,t2,a7
     674:	007c0c33          	add	s8,s8,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     678:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     67c:	0189d463          	bge	s3,s8,684 <layer_axi.constprop.0+0x4c4>
     680:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     684:	012c5463          	bge	s8,s2,68c <layer_axi.constprop.0+0x4cc>
     688:	f8000c13          	li	s8,-128
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     68c:	02012383          	lw	t2,32(sp)
    return (int8_t)result;
     690:	018481a3          	sb	s8,3(s1)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     694:	01040413          	addi	s0,s0,16
     698:	01048493          	addi	s1,s1,16
     69c:	da8394e3          	bne	t2,s0,444 <layer_axi.constprop.0+0x284>
     6a0:	04012d83          	lw	s11,64(sp)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     6a4:	03012783          	lw	a5,48(sp)
     6a8:	01300713          	li	a4,19
     6ac:	020d8d93          	addi	s11,s11,32
     6b0:	00478793          	addi	a5,a5,4
     6b4:	02f12823          	sw	a5,48(sp)
     6b8:	02c12783          	lw	a5,44(sp)
     6bc:	01078793          	addi	a5,a5,16
     6c0:	02f12623          	sw	a5,44(sp)
     6c4:	02812783          	lw	a5,40(sp)
     6c8:	00478793          	addi	a5,a5,4
     6cc:	02f12423          	sw	a5,40(sp)
     6d0:	02412783          	lw	a5,36(sp)
     6d4:	01078793          	addi	a5,a5,16
     6d8:	02f12223          	sw	a5,36(sp)
     6dc:	03012783          	lw	a5,48(sp)
     6e0:	bee792e3          	bne	a5,a4,2c4 <layer_axi.constprop.0+0x104>
        phase_cycles.accumulator_read += requantize_start - read_start;
        phase_cycles.requantize += end - requantize_start;
#endif
    }
    return polls;
}
     6e4:	07c12403          	lw	s0,124(sp)
     6e8:	03412503          	lw	a0,52(sp)
     6ec:	07812483          	lw	s1,120(sp)
     6f0:	07412903          	lw	s2,116(sp)
     6f4:	07012983          	lw	s3,112(sp)
     6f8:	06c12a03          	lw	s4,108(sp)
     6fc:	06812a83          	lw	s5,104(sp)
     700:	06412b03          	lw	s6,100(sp)
     704:	06012b83          	lw	s7,96(sp)
     708:	05c12c03          	lw	s8,92(sp)
     70c:	05812c83          	lw	s9,88(sp)
     710:	05412d03          	lw	s10,84(sp)
     714:	05012d83          	lw	s11,80(sp)
     718:	08010113          	addi	sp,sp,128
     71c:	00008067          	ret
           ((uint32_t)(uint8_t)third << 16) |
     720:	010dc583          	lbu	a1,16(s11)
            const uint32_t weight_word = weight_bank_first[bank];
     724:	00002737          	lui	a4,0x2
           ((uint32_t)(uint8_t)second << 8) |
     728:	008dc603          	lbu	a2,8(s11)
            const uint32_t weight_word = weight_bank_first[bank];
     72c:	6e070713          	addi	a4,a4,1760 # 26e0 <weight_bank_first>
     730:	00e78733          	add	a4,a5,a4
     734:	00074683          	lbu	a3,0(a4)
           ((uint32_t)(uint8_t)third << 16) |
     738:	01059713          	slli	a4,a1,0x10
    return (uint32_t)(uint8_t)first |
     73c:	000dc583          	lbu	a1,0(s11)
           ((uint32_t)(uint8_t)second << 8) |
     740:	00861613          	slli	a2,a2,0x8
     744:	00e66633          	or	a2,a2,a4
     748:	00b66633          	or	a2,a2,a1
           ((uint32_t)(uint8_t)fourth << 24);
     74c:	018dc583          	lbu	a1,24(s11)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     750:	00269693          	slli	a3,a3,0x2
     754:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)fourth << 24);
     758:	01859593          	slli	a1,a1,0x18
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     75c:	00e68833          	add	a6,a3,a4
           ((uint32_t)(uint8_t)third << 16) |
     760:	00b66633          	or	a2,a2,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     764:	00c82023          	sw	a2,0(a6)
           ((uint32_t)(uint8_t)second << 8) |
     768:	009dc603          	lbu	a2,9(s11)
           ((uint32_t)(uint8_t)third << 16) |
     76c:	011dc583          	lbu	a1,17(s11)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     770:	00080513          	mv	a0,a6
           ((uint32_t)(uint8_t)second << 8) |
     774:	00861613          	slli	a2,a2,0x8
           ((uint32_t)(uint8_t)third << 16) |
     778:	01059593          	slli	a1,a1,0x10
    return (uint32_t)(uint8_t)first |
     77c:	001dc803          	lbu	a6,1(s11)
           ((uint32_t)(uint8_t)second << 8) |
     780:	00b66633          	or	a2,a2,a1
           ((uint32_t)(uint8_t)fourth << 24);
     784:	019dc583          	lbu	a1,25(s11)
           ((uint32_t)(uint8_t)second << 8) |
     788:	01066633          	or	a2,a2,a6
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     78c:	00050813          	mv	a6,a0
           ((uint32_t)(uint8_t)fourth << 24);
     790:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     794:	00b66633          	or	a2,a2,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     798:	00c52223          	sw	a2,4(a0)
           ((uint32_t)(uint8_t)second << 8) |
     79c:	00adc603          	lbu	a2,10(s11)
           ((uint32_t)(uint8_t)third << 16) |
     7a0:	012dc583          	lbu	a1,18(s11)
    return (uint32_t)(uint8_t)first |
     7a4:	002dc503          	lbu	a0,2(s11)
           ((uint32_t)(uint8_t)second << 8) |
     7a8:	00861613          	slli	a2,a2,0x8
           ((uint32_t)(uint8_t)third << 16) |
     7ac:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     7b0:	00b66633          	or	a2,a2,a1
           ((uint32_t)(uint8_t)fourth << 24);
     7b4:	01adc583          	lbu	a1,26(s11)
           ((uint32_t)(uint8_t)second << 8) |
     7b8:	00a66633          	or	a2,a2,a0
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     7bc:	00080513          	mv	a0,a6
           ((uint32_t)(uint8_t)fourth << 24);
     7c0:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     7c4:	00b66633          	or	a2,a2,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     7c8:	00c82423          	sw	a2,8(a6)
           ((uint32_t)(uint8_t)second << 8) |
     7cc:	00bdc603          	lbu	a2,11(s11)
           ((uint32_t)(uint8_t)third << 16) |
     7d0:	013dc583          	lbu	a1,19(s11)
    return (uint32_t)(uint8_t)first |
     7d4:	003dc803          	lbu	a6,3(s11)
           ((uint32_t)(uint8_t)second << 8) |
     7d8:	00861613          	slli	a2,a2,0x8
           ((uint32_t)(uint8_t)third << 16) |
     7dc:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     7e0:	00b66633          	or	a2,a2,a1
           ((uint32_t)(uint8_t)fourth << 24);
     7e4:	01bdc583          	lbu	a1,27(s11)
           ((uint32_t)(uint8_t)second << 8) |
     7e8:	01066633          	or	a2,a2,a6
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     7ec:	00050813          	mv	a6,a0
           ((uint32_t)(uint8_t)fourth << 24);
     7f0:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     7f4:	00b66633          	or	a2,a2,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     7f8:	00c52623          	sw	a2,12(a0)
           ((uint32_t)(uint8_t)second << 8) |
     7fc:	00cdc603          	lbu	a2,12(s11)
           ((uint32_t)(uint8_t)third << 16) |
     800:	014dc583          	lbu	a1,20(s11)
    return (uint32_t)(uint8_t)first |
     804:	004dc503          	lbu	a0,4(s11)
           ((uint32_t)(uint8_t)second << 8) |
     808:	00861613          	slli	a2,a2,0x8
           ((uint32_t)(uint8_t)third << 16) |
     80c:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     810:	00b66633          	or	a2,a2,a1
           ((uint32_t)(uint8_t)fourth << 24);
     814:	01cdc583          	lbu	a1,28(s11)
           ((uint32_t)(uint8_t)second << 8) |
     818:	00a66633          	or	a2,a2,a0
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     81c:	00080513          	mv	a0,a6
           ((uint32_t)(uint8_t)fourth << 24);
     820:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     824:	00b66633          	or	a2,a2,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     828:	00c82823          	sw	a2,16(a6)
           ((uint32_t)(uint8_t)second << 8) |
     82c:	00ddc603          	lbu	a2,13(s11)
           ((uint32_t)(uint8_t)third << 16) |
     830:	015dc583          	lbu	a1,21(s11)
    return (uint32_t)(uint8_t)first |
     834:	005dc803          	lbu	a6,5(s11)
           ((uint32_t)(uint8_t)second << 8) |
     838:	00861613          	slli	a2,a2,0x8
           ((uint32_t)(uint8_t)third << 16) |
     83c:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     840:	00b66633          	or	a2,a2,a1
     844:	01066633          	or	a2,a2,a6
           ((uint32_t)(uint8_t)fourth << 24);
     848:	01ddc803          	lbu	a6,29(s11)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     84c:	00050593          	mv	a1,a0
     850:	00050713          	mv	a4,a0
           ((uint32_t)(uint8_t)fourth << 24);
     854:	01881693          	slli	a3,a6,0x18
           ((uint32_t)(uint8_t)third << 16) |
     858:	00d666b3          	or	a3,a2,a3
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     85c:	00d52a23          	sw	a3,20(a0)
           ((uint32_t)(uint8_t)second << 8) |
     860:	00edc683          	lbu	a3,14(s11)
           ((uint32_t)(uint8_t)third << 16) |
     864:	016dc603          	lbu	a2,22(s11)
    return (uint32_t)(uint8_t)first |
     868:	006dc503          	lbu	a0,6(s11)
           ((uint32_t)(uint8_t)second << 8) |
     86c:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     870:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     874:	00c6e6b3          	or	a3,a3,a2
           ((uint32_t)(uint8_t)fourth << 24);
     878:	01edc603          	lbu	a2,30(s11)
           ((uint32_t)(uint8_t)second << 8) |
     87c:	00a6e6b3          	or	a3,a3,a0
           ((uint32_t)(uint8_t)fourth << 24);
     880:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     884:	00c6e6b3          	or	a3,a3,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     888:	00d5ac23          	sw	a3,24(a1)
           ((uint32_t)(uint8_t)second << 8) |
     88c:	00fdc683          	lbu	a3,15(s11)
           ((uint32_t)(uint8_t)third << 16) |
     890:	017dc583          	lbu	a1,23(s11)
    return (uint32_t)(uint8_t)first |
     894:	007dc503          	lbu	a0,7(s11)
           ((uint32_t)(uint8_t)fourth << 24);
     898:	01fdc603          	lbu	a2,31(s11)
           ((uint32_t)(uint8_t)second << 8) |
     89c:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     8a0:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     8a4:	00b6e6b3          	or	a3,a3,a1
     8a8:	00a6e6b3          	or	a3,a3,a0
           ((uint32_t)(uint8_t)fourth << 24);
     8ac:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     8b0:	00c6e6b3          	or	a3,a3,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     8b4:	00d72e23          	sw	a3,28(a4) # f000001c <__crt0_stack_top+0x6fffe01c>
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
     8b8:	a21ff06f          	j	2d8 <layer_axi.constprop.0+0x118>
                return 0;
     8bc:	02012a23          	sw	zero,52(sp)
     8c0:	e25ff06f          	j	6e4 <layer_axi.constprop.0+0x524>

000008c4 <layer_sw.constprop.0>:
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     8c4:	22050c63          	beqz	a0,afc <layer_sw.constprop.0+0x238>
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     8c8:	fc010113          	addi	sp,sp,-64
     8cc:	03712023          	sw	s7,32(sp)
     8d0:	800007b7          	lui	a5,0x80000
     8d4:	00451293          	slli	t0,a0,0x4
     8d8:	01812e23          	sw	s8,28(sp)
     8dc:	01912c23          	sw	s9,24(sp)
     8e0:	01a12a23          	sw	s10,20(sp)
     8e4:	01b12823          	sw	s11,16(sp)
     8e8:	02812e23          	sw	s0,60(sp)
     8ec:	02912c23          	sw	s1,56(sp)
     8f0:	03212a23          	sw	s2,52(sp)
     8f4:	03312823          	sw	s3,48(sp)
     8f8:	03412623          	sw	s4,44(sp)
     8fc:	03512423          	sw	s5,40(sp)
     900:	03612223          	sw	s6,36(sp)
     904:	88018f13          	addi	t5,gp,-1920 # 80000080 <input_block>
     908:	04078f93          	addi	t6,a5,64 # 80000040 <output_sw>
     90c:	8e018b93          	addi	s7,gp,-1824 # 800000e0 <__neorv32_rte_vector_lut>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     910:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     914:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     918:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     91c:	f8000c13          	li	s8,-128
     920:	00512623          	sw	t0,12(sp)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     924:	000027b7          	lui	a5,0x2
     928:	46078693          	addi	a3,a5,1120 # 2460 <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     92c:	000f0b03          	lb	s6,0(t5)
     930:	000027b7          	lui	a5,0x2
     934:	001f0a83          	lb	s5,1(t5)
     938:	002f0a03          	lb	s4,2(t5)
     93c:	003f0983          	lb	s3,3(t5)
     940:	004f0903          	lb	s2,4(t5)
     944:	005f0483          	lb	s1,5(t5)
     948:	006f0403          	lb	s0,6(t5)
     94c:	007f0383          	lb	t2,7(t5)
     950:	41078e93          	addi	t4,a5,1040 # 2410 <vww_shift>
     954:	000027b7          	lui	a5,0x2
     958:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     95c:	42078e13          	addi	t3,a5,1056 # 2420 <vww_multiplier>
     960:	000f8313          	mv	t1,t6
     964:	01e12023          	sw	t5,0(sp)
     968:	01f12223          	sw	t6,4(sp)
     96c:	01012423          	sw	a6,8(sp)
     970:	00068583          	lb	a1,0(a3)
     974:	00168783          	lb	a5,1(a3)
     978:	00268803          	lb	a6,2(a3)
     97c:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     980:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     984:	00368603          	lb	a2,3(a3)
     988:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     98c:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     990:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     994:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     998:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     99c:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     9a0:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     9a4:	00a585b3          	add	a1,a1,a0
     9a8:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     9ac:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9b0:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     9b4:	03480833          	mul	a6,a6,s4
     9b8:	00b787b3          	add	a5,a5,a1
     9bc:	ffe68583          	lb	a1,-2(a3)
     9c0:	03360633          	mul	a2,a2,s3
     9c4:	00f80833          	add	a6,a6,a5
     9c8:	fff68783          	lb	a5,-1(a3)
     9cc:	032f0f33          	mul	t5,t5,s2
     9d0:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     9d4:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     9d8:	02950533          	mul	a0,a0,s1
     9dc:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     9e0:	fff84613          	not	a2,a6
     9e4:	41f65613          	srai	a2,a2,0x1f
     9e8:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     9ec:	028585b3          	mul	a1,a1,s0
     9f0:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9f4:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     9f8:	027787b3          	mul	a5,a5,t2
     9fc:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     a00:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     a04:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     a08:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     a0c:	00085a63          	bgez	a6,a20 <layer_sw.constprop.0+0x15c>
     a10:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     a14:	01ed1533          	sll	a0,s10,t5
     a18:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a1c:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     a20:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a24:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     a28:	02b79633          	mulh	a2,a5,a1
     a2c:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     a30:	00064663          	bltz	a2,a3c <layer_sw.constprop.0+0x178>
     a34:	40000737          	lui	a4,0x40000
     a38:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     a3c:	00f707b3          	add	a5,a4,a5
     a40:	00cf8633          	add	a2,t6,a2
     a44:	00e7b733          	sltu	a4,a5,a4
     a48:	00c70733          	add	a4,a4,a2
     a4c:	41f75613          	srai	a2,a4,0x1f
     a50:	00165613          	srli	a2,a2,0x1
     a54:	00f607b3          	add	a5,a2,a5
     a58:	00c7b633          	sltu	a2,a5,a2
     a5c:	00e60633          	add	a2,a2,a4
     a60:	00161613          	slli	a2,a2,0x1
     a64:	01f7d713          	srli	a4,a5,0x1f
     a68:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a6c:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     a70:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a74:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     a78:	41e75733          	sra	a4,a4,t5
     a7c:	00a7b7b3          	sltu	a5,a5,a0
     a80:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     a84:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     a88:	00fcd463          	bge	s9,a5,a90 <layer_sw.constprop.0+0x1cc>
     a8c:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     a90:	0187d463          	bge	a5,s8,a98 <layer_sw.constprop.0+0x1d4>
     a94:	f8000793          	li	a5,-128
    return (int8_t)result;
     a98:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a9c:	00130313          	addi	t1,t1,1
     aa0:	ed7898e3          	bne	a7,s7,970 <layer_sw.constprop.0+0xac>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     aa4:	00812803          	lw	a6,8(sp)
     aa8:	00012f03          	lw	t5,0(sp)
     aac:	00412f83          	lw	t6,4(sp)
     ab0:	00c12783          	lw	a5,12(sp)
     ab4:	01080813          	addi	a6,a6,16
     ab8:	008f0f13          	addi	t5,t5,8
     abc:	010f8f93          	addi	t6,t6,16
     ac0:	e6f812e3          	bne	a6,a5,924 <layer_sw.constprop.0+0x60>
}
     ac4:	03c12403          	lw	s0,60(sp)
     ac8:	03812483          	lw	s1,56(sp)
     acc:	03412903          	lw	s2,52(sp)
     ad0:	03012983          	lw	s3,48(sp)
     ad4:	02c12a03          	lw	s4,44(sp)
     ad8:	02812a83          	lw	s5,40(sp)
     adc:	02412b03          	lw	s6,36(sp)
     ae0:	02012b83          	lw	s7,32(sp)
     ae4:	01c12c03          	lw	s8,28(sp)
     ae8:	01812c83          	lw	s9,24(sp)
     aec:	01412d03          	lw	s10,20(sp)
     af0:	01012d83          	lw	s11,16(sp)
     af4:	04010113          	addi	sp,sp,64
     af8:	00008067          	ret
     afc:	00008067          	ret

00000b00 <main>:

static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

int main(void) {
     b00:	f9010113          	addi	sp,sp,-112
     b04:	06112623          	sw	ra,108(sp)
     b08:	06812423          	sw	s0,104(sp)
     b0c:	06912223          	sw	s1,100(sp)
     b10:	07212023          	sw	s2,96(sp)
     b14:	05312e23          	sw	s3,92(sp)
     b18:	05412c23          	sw	s4,88(sp)
     b1c:	05512a23          	sw	s5,84(sp)
     b20:	05612823          	sw	s6,80(sp)
     b24:	05712623          	sw	s7,76(sp)
     b28:	05812423          	sw	s8,72(sp)
     b2c:	05912223          	sw	s9,68(sp)
     b30:	05a12023          	sw	s10,64(sp)
     b34:	03b12e23          	sw	s11,60(sp)
    neorv32_rte_setup();
     b38:	6c1000ef          	jal	19f8 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     b3c:	000055b7          	lui	a1,0x5
     b40:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     b44:	00000613          	li	a2,0
     b48:	fff50537          	lui	a0,0xfff50
     b4c:	761000ef          	jal	1aac <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     b50:	00100413          	li	s0,1
     b54:	32043073          	csrc	mcountinhibit,s0
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
    uint32_t block = 0;
#ifdef VWW_WEIGHT_REUSE
    const uint32_t active_pixels = configured_active_pixels;
     b58:	000027b7          	lui	a5,0x2
     b5c:	6e47a483          	lw	s1,1764(a5) # 26e4 <configured_active_pixels>
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     b60:	00005eb7          	lui	t4,0x5
     b64:	00006e37          	lui	t3,0x6
     b68:	00007337          	lui	t1,0x7
     b6c:	8a018793          	addi	a5,gp,-1888 # 800000a0 <corrected_bias>
     b70:	cc6e8e93          	addi	t4,t4,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     b74:	05ee0e13          	addi	t3,t3,94 # 605e <__neorv32_rom_size+0x205e>
     b78:	eed30313          	addi	t1,t1,-275 # 6eed <__neorv32_rom_size+0x2eed>
     b7c:	00006f37          	lui	t5,0x6
     b80:	000058b7          	lui	a7,0x5
     b84:	ffffe837          	lui	a6,0xffffe
     b88:	ffffb537          	lui	a0,0xffffb
     b8c:	0000a5b7          	lui	a1,0xa
     b90:	ffffa637          	lui	a2,0xffffa
     b94:	ffffc6b7          	lui	a3,0xffffc
     b98:	00006737          	lui	a4,0x6
     b9c:	01d7a623          	sw	t4,12(a5)
     ba0:	01c7a823          	sw	t3,16(a5)
     ba4:	0067aa23          	sw	t1,20(a5)
     ba8:	cf3f0f13          	addi	t5,t5,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     bac:	12e88893          	addi	a7,a7,302 # 512e <__neorv32_rom_size+0x112e>
     bb0:	ada80813          	addi	a6,a6,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     bb4:	3c950513          	addi	a0,a0,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     bb8:	c7058593          	addi	a1,a1,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     bbc:	5c160613          	addi	a2,a2,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     bc0:	55768693          	addi	a3,a3,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     bc4:	ab470713          	addi	a4,a4,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     bc8:	000072b7          	lui	t0,0x7
     bcc:	ffffefb7          	lui	t6,0xffffe
     bd0:	0000aeb7          	lui	t4,0xa
     bd4:	ffff5e37          	lui	t3,0xffff5
     bd8:	00001337          	lui	t1,0x1
     bdc:	01e7a423          	sw	t5,8(a5)
     be0:	0117ac23          	sw	a7,24(a5)
     be4:	0107ae23          	sw	a6,28(a5)
     be8:	02a7a023          	sw	a0,32(a5)
     bec:	02b7a223          	sw	a1,36(a5)
     bf0:	02c7a423          	sw	a2,40(a5)
     bf4:	02d7a623          	sw	a3,44(a5)
     bf8:	02e7a823          	sw	a4,48(a5)
     bfc:	b5828293          	addi	t0,t0,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     c00:	c56f8f93          	addi	t6,t6,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     c04:	c23e8e93          	addi	t4,t4,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     c08:	2abe0e13          	addi	t3,t3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     c0c:	83930313          	addi	t1,t1,-1991 # 839 <layer_axi.constprop.0+0x679>
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     c10:	930e58b7          	lui	a7,0x930e5
     c14:	55949837          	lui	a6,0x55949
     c18:	c60ee537          	lui	a0,0xc60ee
     c1c:	4a0ef5b7          	lui	a1,0x4a0ef
     c20:	36201637          	lui	a2,0x36201
     c24:	5d2b16b7          	lui	a3,0x5d2b1
     c28:	80808737          	lui	a4,0x80808
     c2c:	01f7a223          	sw	t6,4(a5)
     c30:	08070713          	addi	a4,a4,128 # 80808080 <__crt0_stack_top+0x806080>
     c34:	0057a023          	sw	t0,0(a5)
     c38:	03d7aa23          	sw	t4,52(a5)
     c3c:	03c7ac23          	sw	t3,56(a5)
     c40:	0267ae23          	sw	t1,60(a5)
     c44:	d4088893          	addi	a7,a7,-704 # 930e4d40 <__crt0_stack_top+0x130e2d40>
     c48:	88018793          	addi	a5,gp,-1920 # 80000080 <input_block>
     c4c:	35580813          	addi	a6,a6,853 # 55949355 <__neorv32_rom_size+0x55945355>
     c50:	5d050513          	addi	a0,a0,1488 # c60ee5d0 <__crt0_stack_top+0x460ec5d0>
     c54:	7db58593          	addi	a1,a1,2011 # 4a0ef7db <__neorv32_rom_size+0x4a0eb7db>
     c58:	df960613          	addi	a2,a2,-519 # 36200df9 <__neorv32_rom_size+0x361fcdf9>
     c5c:	55e68693          	addi	a3,a3,1374 # 5d2b155e <__neorv32_rom_size+0x5d2ad55e>
     c60:	0117a423          	sw	a7,8(a5)
     c64:	0107a623          	sw	a6,12(a5)
     c68:	00a7a823          	sw	a0,16(a5)
     c6c:	00b7aa23          	sw	a1,20(a5)
     c70:	00c7ac23          	sw	a2,24(a5)
     c74:	00d7ae23          	sw	a3,28(a5)
     c78:	00e7a223          	sw	a4,4(a5)
    const uint32_t reuse_interval = configured_weight_reuse;
     c7c:	000027b7          	lui	a5,0x2
     c80:	6e87a783          	lw	a5,1768(a5) # 26e8 <configured_weight_reuse>
    uint32_t refills = 0;
    uint32_t refill_cycles = 0;
#else
    const uint32_t active_pixels = PIXELS_PER_BLOCK;
#endif
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;
     c84:	00449913          	slli	s2,s1,0x4
     c88:	88e1a023          	sw	a4,-1920(gp) # 80000080 <input_block>
    const uint32_t reuse_interval = configured_weight_reuse;
     c8c:	00f12e23          	sw	a5,28(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     c90:	45c000ef          	jal	10ec <neorv32_cpu_get_cycle>
     c94:	00050d93          	mv	s11,a0
     c98:	00058d13          	mv	s10,a1
     c9c:	450000ef          	jal	10ec <neorv32_cpu_get_cycle>
     ca0:	00050a93          	mv	s5,a0
     ca4:	02b12023          	sw	a1,32(sp)
     ca8:	444000ef          	jal	10ec <neorv32_cpu_get_cycle>
     cac:	02a12223          	sw	a0,36(sp)
     cb0:	00058b93          	mv	s7,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     cb4:	00048513          	mv	a0,s1
     cb8:	c0dff0ef          	jal	8c4 <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     cbc:	430000ef          	jal	10ec <neorv32_cpu_get_cycle>
     cc0:	00050a13          	mv	s4,a0
     cc4:	00058c93          	mv	s9,a1
     cc8:	424000ef          	jal	10ec <neorv32_cpu_get_cycle>
     ccc:	00050c13          	mv	s8,a0
     cd0:	00058b13          	mv	s6,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     cd4:	00040593          	mv	a1,s0
     cd8:	00048513          	mv	a0,s1
     cdc:	ce4ff0ef          	jal	1c0 <layer_axi.constprop.0>
     ce0:	00050993          	mv	s3,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     ce4:	408000ef          	jal	10ec <neorv32_cpu_get_cycle>
        const uint64_t axi_cycles = read_cycles() - axi_start;

        if (polls == 0U) {
     ce8:	30098a63          	beqz	s3,ffc <main+0x4fc>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     cec:	02412783          	lw	a5,36(sp)
        const uint64_t empty_cycles = read_cycles() - empty_start;
     cf0:	41ba88b3          	sub	a7,s5,s11
     cf4:	011abab3          	sltu	s5,s5,a7
        const uint64_t sw_cycles = read_cycles() - sw_start;
     cf8:	40fa0333          	sub	t1,s4,a5
        const uint64_t empty_cycles = read_cycles() - empty_start;
     cfc:	02012783          	lw	a5,32(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     d00:	41850c33          	sub	s8,a0,s8
     d04:	416586b3          	sub	a3,a1,s6
        const uint64_t empty_cycles = read_cycles() - empty_start;
     d08:	41a787b3          	sub	a5,a5,s10
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d0c:	006a3a33          	sltu	s4,s4,t1
        const uint64_t axi_cycles = read_cycles() - axi_start;
     d10:	01853533          	sltu	a0,a0,s8
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d14:	417c8733          	sub	a4,s9,s7
        const uint64_t empty_cycles = read_cycles() - empty_start;
     d18:	415787b3          	sub	a5,a5,s5
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     d1c:	0018b613          	seqz	a2,a7
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d20:	41470733          	sub	a4,a4,s4
        const uint64_t axi_cycles = read_cycles() - axi_start;
     d24:	40a686b3          	sub	a3,a3,a0
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     d28:	fff88593          	addi	a1,a7,-1
     d2c:	00c79863          	bne	a5,a2,d3c <main+0x23c>
     d30:	ffe00613          	li	a2,-2
     d34:	00b66463          	bltu	a2,a1,d3c <main+0x23c>
     d38:	00000413          	li	s0,0
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     d3c:	00030513          	mv	a0,t1
     d40:	00070613          	mv	a2,a4
     d44:	16e6f463          	bgeu	a3,a4,eac <main+0x3ac>
     d48:	000c0513          	mv	a0,s8
     d4c:	00068613          	mv	a2,a3
     d50:	00100593          	li	a1,1
     d54:	14c7f663          	bgeu	a5,a2,ea0 <main+0x3a0>
     d58:	00000593          	li	a1,0
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     d5c:	00b46433          	or	s0,s0,a1
    struct timing empty = {.min = UINT32_MAX};
     d60:	fff00d13          	li	s10,-1
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     d64:	0ff47793          	zext.b	a5,s0
    struct timing sw = {.min = UINT32_MAX};
     d68:	000d0a93          	mv	s5,s10
    struct timing empty = {.min = UINT32_MAX};
     d6c:	00000b13          	li	s6,0
    struct timing sw = {.min = UINT32_MAX};
     d70:	00000a13          	li	s4,0
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     d74:	14078263          	beqz	a5,eb8 <main+0x3b8>
            !record_timing(&empty, empty_cycles) || !record_timing(&sw, sw_cycles) ||
            !record_timing(&axi, axi_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
     d78:	000025b7          	lui	a1,0x2
     d7c:	01858593          	addi	a1,a1,24 # 2018 <__fini_array_end+0x18>
     d80:	00000613          	li	a2,0
     d84:	fff50537          	lui	a0,0xfff50
     d88:	1b0010ef          	jal	1f38 <neorv32_uart_printf>
     d8c:	811ca7b7          	lui	a5,0x811ca
     d90:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
     d94:	00078e13          	mv	t3,a5
     d98:	fff00c13          	li	s8,-1
     d9c:	00000c93          	li	s9,0
     da0:	00000993          	li	s3,0
     da4:	00000b93          	li	s7,0
     da8:	00000413          	li	s0,0

    if (mismatches != 0U) {
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     dac:	408006b3          	neg	a3,s0
     db0:	000025b7          	lui	a1,0x2
     db4:	01c12023          	sw	t3,0(sp)
     db8:	00241893          	slli	a7,s0,0x2
     dbc:	000b8813          	mv	a6,s7
     dc0:	01312423          	sw	s3,8(sp)
     dc4:	00f12223          	sw	a5,4(sp)
     dc8:	00d976b3          	and	a3,s2,a3
     dcc:	000a0793          	mv	a5,s4
     dd0:	000c8713          	mv	a4,s9
     dd4:	00040613          	mv	a2,s0
     dd8:	05458593          	addi	a1,a1,84 # 2054 <__fini_array_end+0x54>
     ddc:	fff50537          	lui	a0,0xfff50
     de0:	158010ef          	jal	1f38 <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
     de4:	000025b7          	lui	a1,0x2
     de8:	000b8793          	mv	a5,s7
     dec:	000c0713          	mv	a4,s8
     df0:	000a0693          	mv	a3,s4
     df4:	000a8613          	mv	a2,s5
     df8:	07c58593          	addi	a1,a1,124 # 207c <__fini_array_end+0x7c>
     dfc:	fff50537          	lui	a0,0xfff50
     e00:	138010ef          	jal	1f38 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
     e04:	000025b7          	lui	a1,0x2
     e08:	000b0713          	mv	a4,s6
     e0c:	000d0693          	mv	a3,s10
     e10:	000b0613          	mv	a2,s6
     e14:	09858593          	addi	a1,a1,152 # 2098 <__fini_array_end+0x98>
     e18:	fff50537          	lui	a0,0xfff50
     e1c:	11c010ef          	jal	1f38 <neorv32_uart_printf>
                         phase_cycles.requantize);
    neorv32_uart0_printf("VWW_PHASE_EMPTY,%u,%u,%u,%u\n", phase_windows, phase_empty.total,
                         phase_empty.min, phase_empty.max);
#endif
#ifdef VWW_WEIGHT_REUSE
    neorv32_uart0_printf("VWW_RESIDENT_B,%u,%u,%u,%u\n", reuse_interval, active_pixels,
     e20:	01c12603          	lw	a2,28(sp)
     e24:	000025b7          	lui	a1,0x2
     e28:	000b8793          	mv	a5,s7
     e2c:	00040713          	mv	a4,s0
     e30:	00048693          	mv	a3,s1
     e34:	0ac58593          	addi	a1,a1,172 # 20ac <__fini_array_end+0xac>
     e38:	fff50537          	lui	a0,0xfff50
     e3c:	0fc010ef          	jal	1f38 <neorv32_uart_printf>
                         refills, refill_cycles);
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
     e40:	000025b7          	lui	a1,0x2
     e44:	0c858593          	addi	a1,a1,200 # 20c8 <__fini_array_end+0xc8>
     e48:	fff50537          	lui	a0,0xfff50
     e4c:	4f9000ef          	jal	1b44 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     e50:	80000537          	lui	a0,0x80000
     e54:	2ac000ef          	jal	1100 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
     e58:	00144413          	xori	s0,s0,1
     e5c:	01903533          	snez	a0,s9
}
     e60:	06c12083          	lw	ra,108(sp)
     e64:	00856533          	or	a0,a0,s0
     e68:	06812403          	lw	s0,104(sp)
     e6c:	06412483          	lw	s1,100(sp)
     e70:	06012903          	lw	s2,96(sp)
     e74:	05c12983          	lw	s3,92(sp)
     e78:	05812a03          	lw	s4,88(sp)
     e7c:	05412a83          	lw	s5,84(sp)
     e80:	05012b03          	lw	s6,80(sp)
     e84:	04c12b83          	lw	s7,76(sp)
     e88:	04812c03          	lw	s8,72(sp)
     e8c:	04412c83          	lw	s9,68(sp)
     e90:	04012d03          	lw	s10,64(sp)
     e94:	03c12d83          	lw	s11,60(sp)
     e98:	07010113          	addi	sp,sp,112
     e9c:	00008067          	ret
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     ea0:	eaf61ee3          	bne	a2,a5,d5c <main+0x25c>
     ea4:	eaa8fce3          	bgeu	a7,a0,d5c <main+0x25c>
     ea8:	eb1ff06f          	j	d58 <main+0x258>
     eac:	ead712e3          	bne	a4,a3,d50 <main+0x250>
     eb0:	ea6c70e3          	bgeu	s8,t1,d50 <main+0x250>
     eb4:	e95ff06f          	j	d48 <main+0x248>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     eb8:	00133793          	seqz	a5,t1
    const uint32_t cycles = (uint32_t)elapsed;
     ebc:	00088b13          	mv	s6,a7
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     ec0:	01a30633          	add	a2,t1,s10
     ec4:	00f70a63          	beq	a4,a5,ed8 <main+0x3d8>
    if (cycles < timing->min) {
     ec8:	00088d13          	mv	s10,a7
    struct timing sw = {.min = UINT32_MAX};
     ecc:	fff00a93          	li	s5,-1
     ed0:	00000a13          	li	s4,0
     ed4:	ea5ff06f          	j	d78 <main+0x278>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     ed8:	ffe00713          	li	a4,-2
     edc:	fec766e3          	bltu	a4,a2,ec8 <main+0x3c8>
     ee0:	001c3793          	seqz	a5,s8
    const uint32_t cycles = (uint32_t)elapsed;
     ee4:	00030a13          	mv	s4,t1
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     ee8:	01ac0633          	add	a2,s8,s10
     eec:	00f68863          	beq	a3,a5,efc <main+0x3fc>
    if (cycles < timing->min) {
     ef0:	00088d13          	mv	s10,a7
     ef4:	00030a93          	mv	s5,t1
     ef8:	e81ff06f          	j	d78 <main+0x278>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     efc:	fec76ae3          	bltu	a4,a2,ef0 <main+0x3f0>
    uint32_t axi_hash = FNV_OFFSET;
     f00:	811ca7b7          	lui	a5,0x811ca
    const uint32_t cycles = (uint32_t)elapsed;
     f04:	000c0b93          	mv	s7,s8
    uint32_t axi_hash = FNV_OFFSET;
     f08:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
        for (uint32_t i = 0; i < active_outputs; ++i) {
     f0c:	0c090c63          	beqz	s2,fe4 <main+0x4e4>
     f10:	800002b7          	lui	t0,0x80000
     f14:	80000fb7          	lui	t6,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f18:	01000f37          	lui	t5,0x1000
    uint32_t sw_hash = FNV_OFFSET;
     f1c:	00078e13          	mv	t3,a5
     f20:	04028293          	addi	t0,t0,64 # 80000040 <output_sw>
     f24:	000f8f93          	mv	t6,t6
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f28:	193f0f13          	addi	t5,t5,403 # 1000193 <__neorv32_rom_size+0xffc193>
        for (uint32_t i = 0; i < active_outputs; ++i) {
     f2c:	00000593          	li	a1,0
    int8_t first_axi = 0;
     f30:	00000713          	li	a4,0
    int8_t first_sw = 0;
     f34:	00000693          	li	a3,0
    uint32_t first_mismatch = 0;
     f38:	00000613          	li	a2,0
    uint32_t mismatches = 0;
     f3c:	00000c93          	li	s9,0
     f40:	0200006f          	j	f60 <main+0x460>
                if (mismatches == 0U) {
     f44:	00070393          	mv	t2,a4
     f48:	00068e93          	mv	t4,a3
                ++mismatches;
     f4c:	001c8c93          	addi	s9,s9,1 # 40000001 <__neorv32_rom_size+0x3fffc001>
     f50:	00038713          	mv	a4,t2
     f54:	000e8693          	mv	a3,t4
        for (uint32_t i = 0; i < active_outputs; ++i) {
     f58:	00158593          	addi	a1,a1,1
     f5c:	0325fe63          	bgeu	a1,s2,f98 <main+0x498>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     f60:	00b28eb3          	add	t4,t0,a1
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     f64:	00bf8533          	add	a0,t6,a1
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     f68:	000e8e83          	lb	t4,0(t4)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     f6c:	00050383          	lb	t2,0(a0) # 80000000 <output_axi>
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f70:	0ffef513          	zext.b	a0,t4
     f74:	01c54e33          	xor	t3,a0,t3
     f78:	0ff3f513          	zext.b	a0,t2
     f7c:	00f547b3          	xor	a5,a0,a5
     f80:	03ee0e33          	mul	t3,t3,t5
     f84:	03e787b3          	mul	a5,a5,t5
            if (output_sw[i] != output_axi[i]) {
     f88:	fdd388e3          	beq	t2,t4,f58 <main+0x458>
                if (mismatches == 0U) {
     f8c:	fa0c9ce3          	bnez	s9,f44 <main+0x444>
                    first_mismatch = block * active_outputs + i;
     f90:	00058613          	mv	a2,a1
     f94:	fb9ff06f          	j	f4c <main+0x44c>
    if (mismatches != 0U) {
     f98:	020c8e63          	beqz	s9,fd4 <main+0x4d4>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
     f9c:	000025b7          	lui	a1,0x2
     fa0:	03458593          	addi	a1,a1,52 # 2034 <__fini_array_end+0x34>
     fa4:	fff50537          	lui	a0,0xfff50
     fa8:	03c12223          	sw	t3,36(sp)
     fac:	02f12023          	sw	a5,32(sp)
     fb0:	02612623          	sw	t1,44(sp)
     fb4:	03112423          	sw	a7,40(sp)
     fb8:	781000ef          	jal	1f38 <neorv32_uart_printf>
     fbc:	02012783          	lw	a5,32(sp)
     fc0:	02c12a83          	lw	s5,44(sp)
     fc4:	02812d03          	lw	s10,40(sp)
     fc8:	02412e03          	lw	t3,36(sp)
     fcc:	00100413          	li	s0,1
     fd0:	dddff06f          	j	dac <main+0x2ac>
    if (mismatches != 0U) {
     fd4:	00030a93          	mv	s5,t1
     fd8:	00088d13          	mv	s10,a7
     fdc:	00100413          	li	s0,1
     fe0:	dcdff06f          	j	dac <main+0x2ac>
    uint32_t sw_hash = FNV_OFFSET;
     fe4:	00078e13          	mv	t3,a5
    uint32_t mismatches = 0;
     fe8:	00000c93          	li	s9,0
        for (uint32_t i = 0; i < active_outputs; ++i) {
     fec:	00030a93          	mv	s5,t1
     ff0:	00088d13          	mv	s10,a7
     ff4:	00100413          	li	s0,1
     ff8:	db5ff06f          	j	dac <main+0x2ac>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
     ffc:	000025b7          	lui	a1,0x2
    1000:	00058593          	mv	a1,a1
    1004:	00000613          	li	a2,0
    1008:	fff50537          	lui	a0,0xfff50
    100c:	72d000ef          	jal	1f38 <neorv32_uart_printf>
    1010:	811ca7b7          	lui	a5,0x811ca
    1014:	fff00c13          	li	s8,-1
    1018:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
    101c:	00078e13          	mv	t3,a5
    1020:	000c0a93          	mv	s5,s8
    1024:	000c0d13          	mv	s10,s8
    1028:	00000c93          	li	s9,0
    102c:	00000b93          	li	s7,0
    1030:	00000a13          	li	s4,0
    1034:	00000413          	li	s0,0
    1038:	00000b13          	li	s6,0
    103c:	d71ff06f          	j	dac <main+0x2ac>

00001040 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1040:	000027b7          	lui	a5,0x2
    1044:	0d878793          	addi	a5,a5,216 # 20d8 <__fini_array_end+0xd8>
    1048:	0047a683          	lw	a3,4(a5)
    104c:	0087a703          	lw	a4,8(a5)
    1050:	0007a803          	lw	a6,0(a5)
    1054:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1058:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    105c:	00d12823          	sw	a3,16(sp)
    1060:	00e12a23          	sw	a4,20(sp)
    1064:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1068:	00012e23          	sw	zero,28(sp)
    106c:	02012023          	sw	zero,32(sp)
    1070:	02012223          	sw	zero,36(sp)
    1074:	02012423          	sw	zero,40(sp)
    1078:	02012623          	sw	zero,44(sp)
    107c:	02012823          	sw	zero,48(sp)
    1080:	02012a23          	sw	zero,52(sp)
    1084:	02012c23          	sw	zero,56(sp)
    1088:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    108c:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1090:	ffe60693          	addi	a3,a2,-2
    1094:	00e00793          	li	a5,14
    1098:	03f10713          	addi	a4,sp,63
    109c:	04d7e263          	bltu	a5,a3,10e0 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    10a0:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    10a4:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    10a8:	00058693          	mv	a3,a1
    num /= base;
    10ac:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    10b0:	00f107b3          	add	a5,sp,a5
    10b4:	00c7c783          	lbu	a5,12(a5)
    10b8:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    10bc:	fec6f2e3          	bgeu	a3,a2,10a0 <neorv32_aux_itoa+0x60>
    10c0:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    10c4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    10c8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    10cc:	00070663          	beqz	a4,10d8 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    10d0:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    10d4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    10d8:	04010713          	addi	a4,sp,64
    10dc:	fef714e3          	bne	a4,a5,10c4 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    10e0:	00050023          	sb	zero,0(a0)
}
    10e4:	04010113          	addi	sp,sp,64
    10e8:	00008067          	ret

000010ec <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    10ec:	c80027f3          	rdcycleh	a5
    10f0:	c0002573          	rdcycle	a0
    10f4:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    10f8:	fef59ae3          	bne	a1,a5,10ec <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    10fc:	00008067          	ret

00001100 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1100:	fffc07b7          	lui	a5,0xfffc0
    1104:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    1108:	00008067          	ret

0000110c <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    110c:	34011073          	csrw	mscratch,sp
    1110:	f8010113          	addi	sp,sp,-128
    1114:	00112223          	sw	ra,4(sp)
    1118:	340110f3          	csrrw	ra,mscratch,sp
    111c:	00112423          	sw	ra,8(sp)
    1120:	00312623          	sw	gp,12(sp)
    1124:	00412823          	sw	tp,16(sp)
    1128:	00512a23          	sw	t0,20(sp)
    112c:	00612c23          	sw	t1,24(sp)
    1130:	00712e23          	sw	t2,28(sp)
    1134:	02812023          	sw	s0,32(sp)
    1138:	02912223          	sw	s1,36(sp)
    113c:	02a12423          	sw	a0,40(sp)
    1140:	02b12623          	sw	a1,44(sp)
    1144:	02c12823          	sw	a2,48(sp)
    1148:	02d12a23          	sw	a3,52(sp)
    114c:	02e12c23          	sw	a4,56(sp)
    1150:	02f12e23          	sw	a5,60(sp)
    1154:	05012023          	sw	a6,64(sp)
    1158:	05112223          	sw	a7,68(sp)
    115c:	05212423          	sw	s2,72(sp)
    1160:	05312623          	sw	s3,76(sp)
    1164:	05412823          	sw	s4,80(sp)
    1168:	05512a23          	sw	s5,84(sp)
    116c:	05612c23          	sw	s6,88(sp)
    1170:	05712e23          	sw	s7,92(sp)
    1174:	07812023          	sw	s8,96(sp)
    1178:	07912223          	sw	s9,100(sp)
    117c:	07a12423          	sw	s10,104(sp)
    1180:	07b12623          	sw	s11,108(sp)
    1184:	07c12823          	sw	t3,112(sp)
    1188:	07d12a23          	sw	t4,116(sp)
    118c:	07e12c23          	sw	t5,120(sp)
    1190:	07f12e23          	sw	t6,124(sp)
    1194:	34202573          	csrr	a0,mcause
    1198:	01855593          	srli	a1,a0,0x18
    119c:	01f57613          	andi	a2,a0,31
    11a0:	00261613          	slli	a2,a2,0x2
    11a4:	00b60633          	add	a2,a2,a1
    11a8:	7ffff517          	auipc	a0,0x7ffff
    11ac:	f3850513          	addi	a0,a0,-200 # 800000e0 <__neorv32_rte_vector_lut>
    11b0:	00a60633          	add	a2,a2,a0
    11b4:	00062603          	lw	a2,0(a2)
    11b8:	000600e7          	jalr	a2
    11bc:	34202573          	csrr	a0,mcause
    11c0:	00054c63          	bltz	a0,11d8 <__neorv32_rte_core+0xcc>
    11c4:	00100593          	li	a1,1
    11c8:	00b50863          	beq	a0,a1,11d8 <__neorv32_rte_core+0xcc>
    11cc:	341025f3          	csrr	a1,mepc
    11d0:	00458513          	addi	a0,a1,4 # 2004 <__fini_array_end+0x4>
    11d4:	34151073          	csrw	mepc,a0
    11d8:	00412083          	lw	ra,4(sp)
    11dc:	00c12183          	lw	gp,12(sp)
    11e0:	01012203          	lw	tp,16(sp)
    11e4:	01412283          	lw	t0,20(sp)
    11e8:	01812303          	lw	t1,24(sp)
    11ec:	01c12383          	lw	t2,28(sp)
    11f0:	02012403          	lw	s0,32(sp)
    11f4:	02412483          	lw	s1,36(sp)
    11f8:	02812503          	lw	a0,40(sp)
    11fc:	02c12583          	lw	a1,44(sp)
    1200:	03012603          	lw	a2,48(sp)
    1204:	03412683          	lw	a3,52(sp)
    1208:	03812703          	lw	a4,56(sp)
    120c:	03c12783          	lw	a5,60(sp)
    1210:	04012803          	lw	a6,64(sp)
    1214:	04412883          	lw	a7,68(sp)
    1218:	04812903          	lw	s2,72(sp)
    121c:	04c12983          	lw	s3,76(sp)
    1220:	05012a03          	lw	s4,80(sp)
    1224:	05412a83          	lw	s5,84(sp)
    1228:	05812b03          	lw	s6,88(sp)
    122c:	05c12b83          	lw	s7,92(sp)
    1230:	06012c03          	lw	s8,96(sp)
    1234:	06412c83          	lw	s9,100(sp)
    1238:	06812d03          	lw	s10,104(sp)
    123c:	06c12d83          	lw	s11,108(sp)
    1240:	07012e03          	lw	t3,112(sp)
    1244:	07412e83          	lw	t4,116(sp)
    1248:	07812f03          	lw	t5,120(sp)
    124c:	07c12f83          	lw	t6,124(sp)
    1250:	00812103          	lw	sp,8(sp)
    1254:	30200073          	mret

00001258 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1258:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    125c:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1260:	02112e23          	sw	ra,60(sp)
    1264:	02812c23          	sw	s0,56(sp)
    1268:	02912a23          	sw	s1,52(sp)
    126c:	03212823          	sw	s2,48(sp)
    1270:	03312623          	sw	s3,44(sp)
    1274:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1278:	7f0000ef          	jal	1a68 <neorv32_uart_available>
    127c:	0c051463          	bnez	a0,1344 <__neorv32_rte_panic+0xec>
    1280:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1284:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1288:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    128c:	08078e63          	beqz	a5,1328 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1290:	7d8000ef          	jal	1a68 <neorv32_uart_available>
    1294:	0c051263          	bnez	a0,1358 <__neorv32_rte_panic+0x100>
    1298:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    129c:	00b7d713          	srli	a4,a5,0xb
    12a0:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12a4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    12a8:	04070263          	beqz	a4,12ec <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12ac:	7bc000ef          	jal	1a68 <neorv32_uart_available>
    12b0:	0a051e63          	bnez	a0,136c <__neorv32_rte_panic+0x114>
    12b4:	34202973          	csrr	s2,mcause
  switch (cause) {
    12b8:	00b00793          	li	a5,11
    12bc:	0527fa63          	bgeu	a5,s2,1310 <__neorv32_rte_panic+0xb8>
    12c0:	800007b7          	lui	a5,0x80000
    12c4:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    12c8:	00f907b3          	add	a5,s2,a5
    12cc:	01c00713          	li	a4,28
    12d0:	0af76863          	bltu	a4,a5,1380 <__neorv32_rte_panic+0x128>
    12d4:	00002737          	lui	a4,0x2
    12d8:	00279793          	slli	a5,a5,0x2
    12dc:	4e070713          	addi	a4,a4,1248 # 24e0 <vww_weights+0x80>
    12e0:	00e787b3          	add	a5,a5,a4
    12e4:	0007a783          	lw	a5,0(a5)
    12e8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12ec:	77c000ef          	jal	1a68 <neorv32_uart_available>
    12f0:	fc0502e3          	beqz	a0,12b4 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    12f4:	000025b7          	lui	a1,0x2
    12f8:	11c58593          	addi	a1,a1,284 # 211c <__fini_array_end+0x11c>
    12fc:	fff50537          	lui	a0,0xfff50
    1300:	045000ef          	jal	1b44 <neorv32_uart_puts>
    1304:	34202973          	csrr	s2,mcause
  switch (cause) {
    1308:	00b00793          	li	a5,11
    130c:	fb27eae3          	bltu	a5,s2,12c0 <__neorv32_rte_panic+0x68>
    1310:	00002737          	lui	a4,0x2
    1314:	55470713          	addi	a4,a4,1364 # 2554 <vww_weights+0xf4>
    1318:	00291793          	slli	a5,s2,0x2
    131c:	00e787b3          	add	a5,a5,a4
    1320:	0007a783          	lw	a5,0(a5)
    1324:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1328:	740000ef          	jal	1a68 <neorv32_uart_available>
    132c:	f60506e3          	beqz	a0,1298 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1330:	000025b7          	lui	a1,0x2
    1334:	11058593          	addi	a1,a1,272 # 2110 <__fini_array_end+0x110>
    1338:	fff50537          	lui	a0,0xfff50
    133c:	009000ef          	jal	1b44 <neorv32_uart_puts>
    1340:	f59ff06f          	j	1298 <__neorv32_rte_panic+0x40>
    1344:	000025b7          	lui	a1,0x2
    1348:	0ec58593          	addi	a1,a1,236 # 20ec <__fini_array_end+0xec>
    134c:	fff50537          	lui	a0,0xfff50
    1350:	7f4000ef          	jal	1b44 <neorv32_uart_puts>
    1354:	f2dff06f          	j	1280 <__neorv32_rte_panic+0x28>
    1358:	000025b7          	lui	a1,0x2
    135c:	10858593          	addi	a1,a1,264 # 2108 <__fini_array_end+0x108>
    1360:	fff50537          	lui	a0,0xfff50
    1364:	7e0000ef          	jal	1b44 <neorv32_uart_puts>
    1368:	f31ff06f          	j	1298 <__neorv32_rte_panic+0x40>
    136c:	000025b7          	lui	a1,0x2
    1370:	11858593          	addi	a1,a1,280 # 2118 <__fini_array_end+0x118>
    1374:	fff50537          	lui	a0,0xfff50
    1378:	7cc000ef          	jal	1b44 <neorv32_uart_puts>
    137c:	f39ff06f          	j	12b4 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1380:	fff50537          	lui	a0,0xfff50
    1384:	6e4000ef          	jal	1a68 <neorv32_uart_available>
    1388:	62051a63          	bnez	a0,19bc <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    138c:	00002437          	lui	s0,0x2
    1390:	3fc40413          	addi	s0,s0,1020 # 23fc <__fini_array_end+0x3fc>
    1394:	00042583          	lw	a1,0(s0)
    1398:	00442603          	lw	a2,4(s0)
    139c:	00842683          	lw	a3,8(s0)
    13a0:	00c42703          	lw	a4,12(s0)
    13a4:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13a8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    13ac:	00b12623          	sw	a1,12(sp)
    13b0:	00c12823          	sw	a2,16(sp)
    13b4:	00d12a23          	sw	a3,20(sp)
    13b8:	00e12c23          	sw	a4,24(sp)
    13bc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13c0:	6a8000ef          	jal	1a68 <neorv32_uart_available>
    13c4:	50051a63          	bnez	a0,18d8 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    13c8:	00100993          	li	s3,1
    13cc:	0480006f          	j	1414 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13d0:	fff50537          	lui	a0,0xfff50
    13d4:	00002437          	lui	s0,0x2
    13d8:	690000ef          	jal	1a68 <neorv32_uart_available>
    13dc:	3fc40413          	addi	s0,s0,1020 # 23fc <__fini_array_end+0x3fc>
    13e0:	fe0504e3          	beqz	a0,13c8 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    13e4:	000025b7          	lui	a1,0x2
    13e8:	15058593          	addi	a1,a1,336 # 2150 <__fini_array_end+0x150>
    13ec:	fff50537          	lui	a0,0xfff50
    13f0:	754000ef          	jal	1b44 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    13f4:	00100993          	li	s3,1
    13f8:	01c0006f          	j	1414 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13fc:	fff50537          	lui	a0,0xfff50
    1400:	668000ef          	jal	1a68 <neorv32_uart_available>
    1404:	5e051063          	bnez	a0,19e4 <__neorv32_rte_panic_halt+0x4a8>
    1408:	00002437          	lui	s0,0x2
    140c:	3fc40413          	addi	s0,s0,1020 # 23fc <__fini_array_end+0x3fc>
  uint32_t fatal = 0;
    1410:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1414:	fff50537          	lui	a0,0xfff50
    1418:	650000ef          	jal	1a68 <neorv32_uart_available>
    141c:	56051263          	bnez	a0,1980 <__neorv32_rte_panic_halt+0x444>
    1420:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1424:	00042583          	lw	a1,0(s0)
    1428:	00442603          	lw	a2,4(s0)
    142c:	00842683          	lw	a3,8(s0)
    1430:	00c42703          	lw	a4,12(s0)
    1434:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1438:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    143c:	00b12623          	sw	a1,12(sp)
    1440:	00c12823          	sw	a2,16(sp)
    1444:	00d12a23          	sw	a3,20(sp)
    1448:	00e12c23          	sw	a4,24(sp)
    144c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1450:	618000ef          	jal	1a68 <neorv32_uart_available>
    1454:	4e051063          	bnez	a0,1934 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1458:	fff50537          	lui	a0,0xfff50
    145c:	60c000ef          	jal	1a68 <neorv32_uart_available>
    1460:	4c051063          	bnez	a0,1920 <__neorv32_rte_panic_halt+0x3e4>
    1464:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1468:	00042583          	lw	a1,0(s0)
    146c:	00442603          	lw	a2,4(s0)
    1470:	00842683          	lw	a3,8(s0)
    1474:	00c42703          	lw	a4,12(s0)
    1478:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    147c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1480:	00b12623          	sw	a1,12(sp)
    1484:	00c12823          	sw	a2,16(sp)
    1488:	00d12a23          	sw	a3,20(sp)
    148c:	00e12c23          	sw	a4,24(sp)
    1490:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1494:	5d4000ef          	jal	1a68 <neorv32_uart_available>
    1498:	02051c63          	bnez	a0,14d0 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    149c:	06094c63          	bltz	s2,1514 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    14a0:	08099863          	bnez	s3,1530 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a4:	fff50537          	lui	a0,0xfff50
    14a8:	5c0000ef          	jal	1a68 <neorv32_uart_available>
    14ac:	0a051263          	bnez	a0,1550 <__neorv32_rte_panic_halt+0x14>
}
    14b0:	03c12083          	lw	ra,60(sp)
    14b4:	03812403          	lw	s0,56(sp)
    14b8:	03412483          	lw	s1,52(sp)
    14bc:	03012903          	lw	s2,48(sp)
    14c0:	02c12983          	lw	s3,44(sp)
    14c4:	02812a03          	lw	s4,40(sp)
    14c8:	04010113          	addi	sp,sp,64
    14cc:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    14d0:	03000593          	li	a1,48
    14d4:	fff50537          	lui	a0,0xfff50
    14d8:	658000ef          	jal	1b30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    14dc:	07800593          	li	a1,120
    14e0:	fff50537          	lui	a0,0xfff50
    14e4:	64c000ef          	jal	1b30 <neorv32_uart_putc>
    14e8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    14ec:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    14f0:	0084d7b3          	srl	a5,s1,s0
    14f4:	00f7f793          	andi	a5,a5,15
    14f8:	00f107b3          	add	a5,sp,a5
    14fc:	00c7c583          	lbu	a1,12(a5)
    1500:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1504:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1508:	628000ef          	jal	1b30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    150c:	ff4412e3          	bne	s0,s4,14f0 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1510:	f80958e3          	bgez	s2,14a0 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1514:	fff50537          	lui	a0,0xfff50
    1518:	550000ef          	jal	1a68 <neorv32_uart_available>
    151c:	48051663          	bnez	a0,19a8 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1520:	00100793          	li	a5,1
    1524:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1528:	3047b073          	csrc	mie,a5
  if (fatal) {
    152c:	f6098ce3          	beqz	s3,14a4 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1530:	fff50537          	lui	a0,0xfff50
    1534:	534000ef          	jal	1a68 <neorv32_uart_available>
    1538:	44051e63          	bnez	a0,1994 <__neorv32_rte_panic_halt+0x458>

0000153c <__neorv32_rte_panic_halt>:
    asm volatile (
    153c:	10500073          	wfi
    1540:	ffdff06f          	j	153c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1544:	fff50537          	lui	a0,0xfff50
    1548:	520000ef          	jal	1a68 <neorv32_uart_available>
    154c:	f60502e3          	beqz	a0,14b0 <__neorv32_rte_panic+0x258>
}
    1550:	03812403          	lw	s0,56(sp)
    1554:	03c12083          	lw	ra,60(sp)
    1558:	03412483          	lw	s1,52(sp)
    155c:	03012903          	lw	s2,48(sp)
    1560:	02c12983          	lw	s3,44(sp)
    1564:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1568:	000025b7          	lui	a1,0x2
    156c:	3e058593          	addi	a1,a1,992 # 23e0 <__fini_array_end+0x3e0>
    1570:	fff50537          	lui	a0,0xfff50
}
    1574:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1578:	5cc0006f          	j	1b44 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    157c:	fff50537          	lui	a0,0xfff50
    1580:	4e8000ef          	jal	1a68 <neorv32_uart_available>
    1584:	44051663          	bnez	a0,19d0 <__neorv32_rte_panic_halt+0x494>
    1588:	00002437          	lui	s0,0x2
    158c:	3fc40413          	addi	s0,s0,1020 # 23fc <__fini_array_end+0x3fc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1590:	00090993          	mv	s3,s2
    1594:	e81ff06f          	j	1414 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1598:	fff50537          	lui	a0,0xfff50
    159c:	4cc000ef          	jal	1a68 <neorv32_uart_available>
    15a0:	e60504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15a4:	000025b7          	lui	a1,0x2
    15a8:	1b458593          	addi	a1,a1,436 # 21b4 <__fini_array_end+0x1b4>
    15ac:	fff50537          	lui	a0,0xfff50
    15b0:	594000ef          	jal	1b44 <neorv32_uart_puts>
    15b4:	e55ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15b8:	fff50537          	lui	a0,0xfff50
    15bc:	4ac000ef          	jal	1a68 <neorv32_uart_available>
    15c0:	e40504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15c4:	000025b7          	lui	a1,0x2
    15c8:	18858593          	addi	a1,a1,392 # 2188 <__fini_array_end+0x188>
    15cc:	fff50537          	lui	a0,0xfff50
    15d0:	574000ef          	jal	1b44 <neorv32_uart_puts>
    15d4:	e35ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d8:	fff50537          	lui	a0,0xfff50
    15dc:	48c000ef          	jal	1a68 <neorv32_uart_available>
    15e0:	e20504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    15e4:	000025b7          	lui	a1,0x2
    15e8:	1a058593          	addi	a1,a1,416 # 21a0 <__fini_array_end+0x1a0>
    15ec:	fff50537          	lui	a0,0xfff50
    15f0:	554000ef          	jal	1b44 <neorv32_uart_puts>
    15f4:	e15ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f8:	fff50537          	lui	a0,0xfff50
    15fc:	46c000ef          	jal	1a68 <neorv32_uart_available>
    1600:	e00504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1604:	000025b7          	lui	a1,0x2
    1608:	17058593          	addi	a1,a1,368 # 2170 <__fini_array_end+0x170>
    160c:	fff50537          	lui	a0,0xfff50
    1610:	534000ef          	jal	1b44 <neorv32_uart_puts>
    1614:	df5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1618:	fff50537          	lui	a0,0xfff50
    161c:	44c000ef          	jal	1a68 <neorv32_uart_available>
    1620:	de0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1624:	000025b7          	lui	a1,0x2
    1628:	1e458593          	addi	a1,a1,484 # 21e4 <__fini_array_end+0x1e4>
    162c:	fff50537          	lui	a0,0xfff50
    1630:	514000ef          	jal	1b44 <neorv32_uart_puts>
    1634:	dd5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1638:	fff50537          	lui	a0,0xfff50
    163c:	42c000ef          	jal	1a68 <neorv32_uart_available>
    1640:	dc0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1644:	000025b7          	lui	a1,0x2
    1648:	20458593          	addi	a1,a1,516 # 2204 <__fini_array_end+0x204>
    164c:	fff50537          	lui	a0,0xfff50
    1650:	4f4000ef          	jal	1b44 <neorv32_uart_puts>
    1654:	db5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1658:	fff50537          	lui	a0,0xfff50
    165c:	40c000ef          	jal	1a68 <neorv32_uart_available>
    1660:	da0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1664:	000025b7          	lui	a1,0x2
    1668:	1d058593          	addi	a1,a1,464 # 21d0 <__fini_array_end+0x1d0>
    166c:	fff50537          	lui	a0,0xfff50
    1670:	4d4000ef          	jal	1b44 <neorv32_uart_puts>
    1674:	d95ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1678:	fff50537          	lui	a0,0xfff50
    167c:	3ec000ef          	jal	1a68 <neorv32_uart_available>
    1680:	d80504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1684:	000025b7          	lui	a1,0x2
    1688:	25058593          	addi	a1,a1,592 # 2250 <__fini_array_end+0x250>
    168c:	fff50537          	lui	a0,0xfff50
    1690:	4b4000ef          	jal	1b44 <neorv32_uart_puts>
    1694:	d75ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1698:	fff50537          	lui	a0,0xfff50
    169c:	3cc000ef          	jal	1a68 <neorv32_uart_available>
    16a0:	d60504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16a4:	000025b7          	lui	a1,0x2
    16a8:	23c58593          	addi	a1,a1,572 # 223c <__fini_array_end+0x23c>
    16ac:	fff50537          	lui	a0,0xfff50
    16b0:	494000ef          	jal	1b44 <neorv32_uart_puts>
    16b4:	d55ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16b8:	fff50537          	lui	a0,0xfff50
    16bc:	3ac000ef          	jal	1a68 <neorv32_uart_available>
    16c0:	d40504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16c4:	000025b7          	lui	a1,0x2
    16c8:	36458593          	addi	a1,a1,868 # 2364 <__fini_array_end+0x364>
    16cc:	fff50537          	lui	a0,0xfff50
    16d0:	474000ef          	jal	1b44 <neorv32_uart_puts>
    16d4:	d35ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16d8:	fff50537          	lui	a0,0xfff50
    16dc:	38c000ef          	jal	1a68 <neorv32_uart_available>
    16e0:	d20504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e4:	000025b7          	lui	a1,0x2
    16e8:	28c58593          	addi	a1,a1,652 # 228c <__fini_array_end+0x28c>
    16ec:	fff50537          	lui	a0,0xfff50
    16f0:	454000ef          	jal	1b44 <neorv32_uart_puts>
    16f4:	d15ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16f8:	fff50537          	lui	a0,0xfff50
    16fc:	36c000ef          	jal	1a68 <neorv32_uart_available>
    1700:	d00504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1704:	000025b7          	lui	a1,0x2
    1708:	35458593          	addi	a1,a1,852 # 2354 <__fini_array_end+0x354>
    170c:	fff50537          	lui	a0,0xfff50
    1710:	434000ef          	jal	1b44 <neorv32_uart_puts>
    1714:	cf5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1718:	fff50537          	lui	a0,0xfff50
    171c:	34c000ef          	jal	1a68 <neorv32_uart_available>
    1720:	ce0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1724:	000025b7          	lui	a1,0x2
    1728:	27c58593          	addi	a1,a1,636 # 227c <__fini_array_end+0x27c>
    172c:	fff50537          	lui	a0,0xfff50
    1730:	414000ef          	jal	1b44 <neorv32_uart_puts>
    1734:	cd5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1738:	fff50537          	lui	a0,0xfff50
    173c:	32c000ef          	jal	1a68 <neorv32_uart_available>
    1740:	cc0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1744:	000025b7          	lui	a1,0x2
    1748:	26858593          	addi	a1,a1,616 # 2268 <__fini_array_end+0x268>
    174c:	fff50537          	lui	a0,0xfff50
    1750:	3f4000ef          	jal	1b44 <neorv32_uart_puts>
    1754:	cb5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1758:	fff50537          	lui	a0,0xfff50
    175c:	30c000ef          	jal	1a68 <neorv32_uart_available>
    1760:	ca0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1764:	000025b7          	lui	a1,0x2
    1768:	34058593          	addi	a1,a1,832 # 2340 <__fini_array_end+0x340>
    176c:	fff50537          	lui	a0,0xfff50
    1770:	3d4000ef          	jal	1b44 <neorv32_uart_puts>
    1774:	c95ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1778:	fff50537          	lui	a0,0xfff50
    177c:	2ec000ef          	jal	1a68 <neorv32_uart_available>
    1780:	c80504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1784:	000025b7          	lui	a1,0x2
    1788:	33058593          	addi	a1,a1,816 # 2330 <__fini_array_end+0x330>
    178c:	fff50537          	lui	a0,0xfff50
    1790:	3b4000ef          	jal	1b44 <neorv32_uart_puts>
    1794:	c75ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1798:	fff50537          	lui	a0,0xfff50
    179c:	2cc000ef          	jal	1a68 <neorv32_uart_available>
    17a0:	c60504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17a4:	000025b7          	lui	a1,0x2
    17a8:	32058593          	addi	a1,a1,800 # 2320 <__fini_array_end+0x320>
    17ac:	fff50537          	lui	a0,0xfff50
    17b0:	394000ef          	jal	1b44 <neorv32_uart_puts>
    17b4:	c55ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	2ac000ef          	jal	1a68 <neorv32_uart_available>
    17c0:	c40504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17c4:	000025b7          	lui	a1,0x2
    17c8:	31058593          	addi	a1,a1,784 # 2310 <__fini_array_end+0x310>
    17cc:	fff50537          	lui	a0,0xfff50
    17d0:	374000ef          	jal	1b44 <neorv32_uart_puts>
    17d4:	c35ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d8:	fff50537          	lui	a0,0xfff50
    17dc:	28c000ef          	jal	1a68 <neorv32_uart_available>
    17e0:	c20504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17e4:	000025b7          	lui	a1,0x2
    17e8:	30058593          	addi	a1,a1,768 # 2300 <__fini_array_end+0x300>
    17ec:	fff50537          	lui	a0,0xfff50
    17f0:	354000ef          	jal	1b44 <neorv32_uart_puts>
    17f4:	c15ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f8:	fff50537          	lui	a0,0xfff50
    17fc:	26c000ef          	jal	1a68 <neorv32_uart_available>
    1800:	c00504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1804:	000025b7          	lui	a1,0x2
    1808:	2f058593          	addi	a1,a1,752 # 22f0 <__fini_array_end+0x2f0>
    180c:	fff50537          	lui	a0,0xfff50
    1810:	334000ef          	jal	1b44 <neorv32_uart_puts>
    1814:	bf5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1818:	fff50537          	lui	a0,0xfff50
    181c:	24c000ef          	jal	1a68 <neorv32_uart_available>
    1820:	be0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1824:	000025b7          	lui	a1,0x2
    1828:	2e058593          	addi	a1,a1,736 # 22e0 <__fini_array_end+0x2e0>
    182c:	fff50537          	lui	a0,0xfff50
    1830:	314000ef          	jal	1b44 <neorv32_uart_puts>
    1834:	bd5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1838:	fff50537          	lui	a0,0xfff50
    183c:	22c000ef          	jal	1a68 <neorv32_uart_available>
    1840:	bc0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1844:	000025b7          	lui	a1,0x2
    1848:	2d058593          	addi	a1,a1,720 # 22d0 <__fini_array_end+0x2d0>
    184c:	fff50537          	lui	a0,0xfff50
    1850:	2f4000ef          	jal	1b44 <neorv32_uart_puts>
    1854:	bb5ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1858:	fff50537          	lui	a0,0xfff50
    185c:	20c000ef          	jal	1a68 <neorv32_uart_available>
    1860:	ba0504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1864:	000025b7          	lui	a1,0x2
    1868:	2bc58593          	addi	a1,a1,700 # 22bc <__fini_array_end+0x2bc>
    186c:	fff50537          	lui	a0,0xfff50
    1870:	2d4000ef          	jal	1b44 <neorv32_uart_puts>
    1874:	b95ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1878:	fff50537          	lui	a0,0xfff50
    187c:	1ec000ef          	jal	1a68 <neorv32_uart_available>
    1880:	b80504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1884:	000025b7          	lui	a1,0x2
    1888:	2ac58593          	addi	a1,a1,684 # 22ac <__fini_array_end+0x2ac>
    188c:	fff50537          	lui	a0,0xfff50
    1890:	2b4000ef          	jal	1b44 <neorv32_uart_puts>
    1894:	b75ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1898:	fff50537          	lui	a0,0xfff50
    189c:	1cc000ef          	jal	1a68 <neorv32_uart_available>
    18a0:	b60504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a4:	000025b7          	lui	a1,0x2
    18a8:	29c58593          	addi	a1,a1,668 # 229c <__fini_array_end+0x29c>
    18ac:	fff50537          	lui	a0,0xfff50
    18b0:	294000ef          	jal	1b44 <neorv32_uart_puts>
    18b4:	b55ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b8:	fff50537          	lui	a0,0xfff50
    18bc:	1ac000ef          	jal	1a68 <neorv32_uart_available>
    18c0:	b40504e3          	beqz	a0,1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c4:	000025b7          	lui	a1,0x2
    18c8:	22458593          	addi	a1,a1,548 # 2224 <__fini_array_end+0x224>
    18cc:	fff50537          	lui	a0,0xfff50
    18d0:	274000ef          	jal	1b44 <neorv32_uart_puts>
    18d4:	b35ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    18d8:	03000593          	li	a1,48
    18dc:	fff50537          	lui	a0,0xfff50
    18e0:	250000ef          	jal	1b30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    18e4:	07800593          	li	a1,120
    18e8:	fff50537          	lui	a0,0xfff50
    18ec:	244000ef          	jal	1b30 <neorv32_uart_putc>
    18f0:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    18f4:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    18f8:	009957b3          	srl	a5,s2,s1
    18fc:	00f7f793          	andi	a5,a5,15
    1900:	00f107b3          	add	a5,sp,a5
    1904:	00c7c583          	lbu	a1,12(a5)
    1908:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    190c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1910:	220000ef          	jal	1b30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1914:	ff3492e3          	bne	s1,s3,18f8 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1918:	00100993          	li	s3,1
    191c:	af9ff06f          	j	1414 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1920:	000025b7          	lui	a1,0x2
    1924:	39058593          	addi	a1,a1,912 # 2390 <__fini_array_end+0x390>
    1928:	fff50537          	lui	a0,0xfff50
    192c:	218000ef          	jal	1b44 <neorv32_uart_puts>
    1930:	b35ff06f          	j	1464 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1934:	03000593          	li	a1,48
    1938:	fff50537          	lui	a0,0xfff50
    193c:	03512223          	sw	s5,36(sp)
    1940:	1f0000ef          	jal	1b30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1944:	07800593          	li	a1,120
    1948:	fff50537          	lui	a0,0xfff50
    194c:	1e4000ef          	jal	1b30 <neorv32_uart_putc>
    1950:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1954:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1958:	009a57b3          	srl	a5,s4,s1
    195c:	00f7f793          	andi	a5,a5,15
    1960:	00f107b3          	add	a5,sp,a5
    1964:	00c7c583          	lbu	a1,12(a5)
    1968:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    196c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1970:	1c0000ef          	jal	1b30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1974:	ff5492e3          	bne	s1,s5,1958 <__neorv32_rte_panic_halt+0x41c>
    1978:	02412a83          	lw	s5,36(sp)
    197c:	addff06f          	j	1458 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1980:	000025b7          	lui	a1,0x2
    1984:	38858593          	addi	a1,a1,904 # 2388 <__fini_array_end+0x388>
    1988:	fff50537          	lui	a0,0xfff50
    198c:	1b8000ef          	jal	1b44 <neorv32_uart_puts>
    1990:	a91ff06f          	j	1420 <__neorv32_rte_panic+0x1c8>
    1994:	000025b7          	lui	a1,0x2
    1998:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x3b0>
    199c:	fff50537          	lui	a0,0xfff50
    19a0:	1a4000ef          	jal	1b44 <neorv32_uart_puts>
    19a4:	b99ff06f          	j	153c <__neorv32_rte_panic_halt>
    19a8:	000025b7          	lui	a1,0x2
    19ac:	39858593          	addi	a1,a1,920 # 2398 <__fini_array_end+0x398>
    19b0:	fff50537          	lui	a0,0xfff50
    19b4:	190000ef          	jal	1b44 <neorv32_uart_puts>
    19b8:	b69ff06f          	j	1520 <__neorv32_rte_panic+0x2c8>
    19bc:	000025b7          	lui	a1,0x2
    19c0:	37458593          	addi	a1,a1,884 # 2374 <__fini_array_end+0x374>
    19c4:	fff50537          	lui	a0,0xfff50
    19c8:	17c000ef          	jal	1b44 <neorv32_uart_puts>
    19cc:	9c1ff06f          	j	138c <__neorv32_rte_panic+0x134>
    19d0:	000025b7          	lui	a1,0x2
    19d4:	12058593          	addi	a1,a1,288 # 2120 <__fini_array_end+0x120>
    19d8:	fff50537          	lui	a0,0xfff50
    19dc:	168000ef          	jal	1b44 <neorv32_uart_puts>
    19e0:	ba9ff06f          	j	1588 <__neorv32_rte_panic_halt+0x4c>
    19e4:	000025b7          	lui	a1,0x2
    19e8:	13c58593          	addi	a1,a1,316 # 213c <__fini_array_end+0x13c>
    19ec:	fff50537          	lui	a0,0xfff50
    19f0:	154000ef          	jal	1b44 <neorv32_uart_puts>
    19f4:	a15ff06f          	j	1408 <__neorv32_rte_panic+0x1b0>

000019f8 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    19f8:	000027b7          	lui	a5,0x2
    19fc:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x2c4>
    1a00:	30079073          	csrw	mstatus,a5
    1a04:	00000793          	li	a5,0
    1a08:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1a0c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1a10:	04079063          	bnez	a5,1a50 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a14:	000015b7          	lui	a1,0x1
    1a18:	80000637          	lui	a2,0x80000
    1a1c:	25858593          	addi	a1,a1,600 # 1258 <__neorv32_rte_panic>
    1a20:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1a24:	00000713          	li	a4,0
    1a28:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a2c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1a30:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a34:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1a38:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a3c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1a40:	00f607b3          	add	a5,a2,a5
    1a44:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1a48:	00170713          	addi	a4,a4,1
    1a4c:	fea710e3          	bne	a4,a0,1a2c <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1a50:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1a54:	000017b7          	lui	a5,0x1
    1a58:	10c78793          	addi	a5,a5,268 # 110c <__neorv32_rte_core>
    1a5c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a60:	30579073          	csrw	mtvec,a5
}
    1a64:	00008067          	ret

00001a68 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1a68:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1a6c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1a70:	02e50463          	beq	a0,a4,1a98 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1a74:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1a78:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1a7c:	00e78463          	beq	a5,a4,1a84 <neorv32_uart_available+0x1c>
  }
}
    1a80:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1a84:	fffe07b7          	lui	a5,0xfffe0
    1a88:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1a8c:	020007b7          	lui	a5,0x2000
    1a90:	00f57533          	and	a0,a0,a5
}
    1a94:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1a98:	fffe07b7          	lui	a5,0xfffe0
    1a9c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1aa0:	000207b7          	lui	a5,0x20
    1aa4:	00f57533          	and	a0,a0,a5
    1aa8:	00008067          	ret

00001aac <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1aac:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1ab0:	fffe07b7          	lui	a5,0xfffe0
    1ab4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1ab8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1abc:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1ac0:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1ac4:	3ff00593          	li	a1,1023
    1ac8:	00f5ea63          	bltu	a1,a5,1adc <neorv32_uart_setup+0x30>
    1acc:	0300006f          	j	1afc <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1ad0:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1ad4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1ad8:	00f5fe63          	bgeu	a1,a5,1af4 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1adc:	ffe68713          	addi	a4,a3,-2
    1ae0:	ffd77713          	andi	a4,a4,-3
    1ae4:	fe0706e3          	beqz	a4,1ad0 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1ae8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1aec:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1af0:	fef5e6e3          	bltu	a1,a5,1adc <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1af4:	00369693          	slli	a3,a3,0x3
    1af8:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1afc:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1b00:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1b04:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1b08:	3ff7f793          	andi	a5,a5,1023
    1b0c:	00d66633          	or	a2,a2,a3
    1b10:	00679793          	slli	a5,a5,0x6
    1b14:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1b18:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1b1c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1b20:	00d50463          	beq	a0,a3,1b28 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1b24:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1b28:	00e52023          	sw	a4,0(a0)
}
    1b2c:	00008067          	ret

00001b30 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b30:	00052783          	lw	a5,0(a0)
    1b34:	00c79713          	slli	a4,a5,0xc
    1b38:	fe075ce3          	bgez	a4,1b30 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b3c:	00b52223          	sw	a1,4(a0)
}
    1b40:	00008067          	ret

00001b44 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1b44:	0005c683          	lbu	a3,0(a1)
    1b48:	02068863          	beqz	a3,1b78 <neorv32_uart_puts+0x34>
    1b4c:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b50:	00d00813          	li	a6,13
    if (c == '\n') {
    1b54:	00a00593          	li	a1,10
    1b58:	02b68263          	beq	a3,a1,1b7c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b5c:	00052783          	lw	a5,0(a0)
    1b60:	00c79713          	slli	a4,a5,0xc
    1b64:	fe075ce3          	bgez	a4,1b5c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b68:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1b6c:	00064683          	lbu	a3,0(a2)
    1b70:	00160613          	addi	a2,a2,1
    1b74:	fe0692e3          	bnez	a3,1b58 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1b78:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b7c:	00052783          	lw	a5,0(a0)
    1b80:	00c79713          	slli	a4,a5,0xc
    1b84:	fe075ce3          	bgez	a4,1b7c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b88:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b8c:	fd1ff06f          	j	1b5c <neorv32_uart_puts+0x18>

00001b90 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1b90:	fa010113          	addi	sp,sp,-96
    1b94:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1b98:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1b9c:	00012e23          	sw	zero,28(sp)
    1ba0:	02012023          	sw	zero,32(sp)
    1ba4:	02012223          	sw	zero,36(sp)
    1ba8:	02012423          	sw	zero,40(sp)
    1bac:	02012623          	sw	zero,44(sp)
    1bb0:	02012823          	sw	zero,48(sp)
    1bb4:	02012a23          	sw	zero,52(sp)
    1bb8:	02012c23          	sw	zero,56(sp)
    1bbc:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1bc0:	0a070e63          	beqz	a4,1c7c <neorv32_uart_vprintf+0xec>
    1bc4:	05212823          	sw	s2,80(sp)
    1bc8:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1bcc:	00002937          	lui	s2,0x2
      switch (c) {
    1bd0:	000029b7          	lui	s3,0x2
    1bd4:	04812c23          	sw	s0,88(sp)
    1bd8:	04912a23          	sw	s1,84(sp)
    1bdc:	05412423          	sw	s4,72(sp)
    1be0:	00060813          	mv	a6,a2
    1be4:	05512223          	sw	s5,68(sp)
    1be8:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1bec:	5dd90913          	addi	s2,s2,1501 # 25dd <_ctype_+0x1>
      switch (c) {
    1bf0:	58498993          	addi	s3,s3,1412 # 2584 <vww_weights+0x124>
  while ((c = *format++)) {
    1bf4:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1bf8:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1bfc:	00a00a13          	li	s4,10
    if (c == '%') {
    1c00:	0c971063          	bne	a4,s1,1cc0 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1c04:	0015c783          	lbu	a5,1(a1)
    1c08:	00100693          	li	a3,1
    1c0c:	00258a93          	addi	s5,a1,2
    1c10:	01278733          	add	a4,a5,s2
    1c14:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1c18:	00377713          	andi	a4,a4,3
    1c1c:	0cd70063          	beq	a4,a3,1cdc <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1c20:	02978063          	beq	a5,s1,1c40 <neorv32_uart_vprintf+0xb0>
    1c24:	f9d78713          	addi	a4,a5,-99
    1c28:	01500693          	li	a3,21
    1c2c:	04e6ee63          	bltu	a3,a4,1c88 <neorv32_uart_vprintf+0xf8>
    1c30:	00271713          	slli	a4,a4,0x2
    1c34:	01370733          	add	a4,a4,s3
    1c38:	00072703          	lw	a4,0(a4)
    1c3c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c40:	00042783          	lw	a5,0(s0)
    1c44:	00c79713          	slli	a4,a5,0xc
    1c48:	fe075ce3          	bgez	a4,1c40 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c4c:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1c50:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c54:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1c58:	0005c703          	lbu	a4,0(a1)
    1c5c:	00158613          	addi	a2,a1,1
    1c60:	fa0710e3          	bnez	a4,1c00 <neorv32_uart_vprintf+0x70>
    1c64:	05812403          	lw	s0,88(sp)
    1c68:	05412483          	lw	s1,84(sp)
    1c6c:	05012903          	lw	s2,80(sp)
    1c70:	04c12983          	lw	s3,76(sp)
    1c74:	04812a03          	lw	s4,72(sp)
    1c78:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1c7c:	05c12083          	lw	ra,92(sp)
    1c80:	06010113          	addi	sp,sp,96
    1c84:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c88:	00042703          	lw	a4,0(s0)
    1c8c:	00c71693          	slli	a3,a4,0xc
    1c90:	fe06dce3          	bgez	a3,1c88 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c94:	02500713          	li	a4,37
    1c98:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c9c:	00042703          	lw	a4,0(s0)
    1ca0:	00c71693          	slli	a3,a4,0xc
    1ca4:	fe06dce3          	bgez	a3,1c9c <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ca8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1cac:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1cb0:	0005c703          	lbu	a4,0(a1)
    1cb4:	00158613          	addi	a2,a1,1
    1cb8:	fa0706e3          	beqz	a4,1c64 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1cbc:	f49704e3          	beq	a4,s1,1c04 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1cc0:	25470263          	beq	a4,s4,1f04 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cc4:	00042783          	lw	a5,0(s0)
    1cc8:	00c79693          	slli	a3,a5,0xc
    1ccc:	fe06dce3          	bgez	a3,1cc4 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cd0:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1cd4:	00060593          	mv	a1,a2
    1cd8:	fd9ff06f          	j	1cb0 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1cdc:	02078793          	addi	a5,a5,32
      switch (c) {
    1ce0:	0ff7f793          	zext.b	a5,a5
    1ce4:	f3dff06f          	j	1c20 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1ce8:	00082583          	lw	a1,0(a6)
    1cec:	00480893          	addi	a7,a6,4
    1cf0:	01000613          	li	a2,16
    1cf4:	01c10513          	addi	a0,sp,28
    1cf8:	01112623          	sw	a7,12(sp)
    1cfc:	b44ff0ef          	jal	1040 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1d00:	01c10513          	addi	a0,sp,28
    1d04:	270000ef          	jal	1f74 <strlen>
          while (i--) { // add leading zeros
    1d08:	00800793          	li	a5,8
    1d0c:	00c12883          	lw	a7,12(sp)
    1d10:	02f50663          	beq	a0,a5,1d3c <neorv32_uart_vprintf+0x1ac>
    1d14:	00700693          	li	a3,7
    1d18:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d1c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1d20:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d24:	00042783          	lw	a5,0(s0)
    1d28:	00c79713          	slli	a4,a5,0xc
    1d2c:	fe075ce3          	bgez	a4,1d24 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d30:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1d34:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1d38:	fec696e3          	bne	a3,a2,1d24 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1d3c:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1d40:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1d44:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1d48:	f60684e3          	beqz	a3,1cb0 <neorv32_uart_vprintf+0x120>
    1d4c:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1d50:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d54:	00d00513          	li	a0,13
    if (c == '\n') {
    1d58:	02b68663          	beq	a3,a1,1d84 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d5c:	00042783          	lw	a5,0(s0)
    1d60:	00c79713          	slli	a4,a5,0xc
    1d64:	fe075ce3          	bgez	a4,1d5c <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1d68:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d6c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1d70:	fff64683          	lbu	a3,-1(a2)
    1d74:	fe0692e3          	bnez	a3,1d58 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1d78:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1d7c:	000a8593          	mv	a1,s5
    1d80:	f31ff06f          	j	1cb0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d84:	00042783          	lw	a5,0(s0)
    1d88:	00c79713          	slli	a4,a5,0xc
    1d8c:	fe075ce3          	bgez	a4,1d84 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d90:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d94:	fc9ff06f          	j	1d5c <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1d98:	00082583          	lw	a1,0(a6)
    1d9c:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1da0:	1605ce63          	bltz	a1,1f1c <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1da4:	00a00613          	li	a2,10
    1da8:	01c10513          	addi	a0,sp,28
    1dac:	01112623          	sw	a7,12(sp)
    1db0:	a90ff0ef          	jal	1040 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1db4:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1db8:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1dbc:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1dc0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1dc4:	ee0686e3          	beqz	a3,1cb0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1dc8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1dcc:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dd0:	00d00513          	li	a0,13
    if (c == '\n') {
    1dd4:	02b68263          	beq	a3,a1,1df8 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dd8:	00042783          	lw	a5,0(s0)
    1ddc:	00c79713          	slli	a4,a5,0xc
    1de0:	fe075ce3          	bgez	a4,1dd8 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1de4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1de8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1dec:	fff64683          	lbu	a3,-1(a2)
    1df0:	f80684e3          	beqz	a3,1d78 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1df4:	feb692e3          	bne	a3,a1,1dd8 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1df8:	00042783          	lw	a5,0(s0)
    1dfc:	00c79713          	slli	a4,a5,0xc
    1e00:	fe075ce3          	bgez	a4,1df8 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e04:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e08:	fd1ff06f          	j	1dd8 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1e0c:	00082683          	lw	a3,0(a6)
    1e10:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e14:	00042783          	lw	a5,0(s0)
    1e18:	00c79713          	slli	a4,a5,0xc
    1e1c:	fe075ce3          	bgez	a4,1e14 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e20:	0ff6f793          	zext.b	a5,a3
    1e24:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e28:	000a8593          	mv	a1,s5
          break;
    1e2c:	e85ff06f          	j	1cb0 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1e30:	00082583          	lw	a1,0(a6)
    1e34:	00480893          	addi	a7,a6,4
    1e38:	00a00613          	li	a2,10
    1e3c:	01c10513          	addi	a0,sp,28
    1e40:	01112623          	sw	a7,12(sp)
    1e44:	9fcff0ef          	jal	1040 <neorv32_aux_itoa>
    1e48:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1e4c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1e50:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1e54:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1e58:	e4068ce3          	beqz	a3,1cb0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1e5c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1e60:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e64:	00d00513          	li	a0,13
    if (c == '\n') {
    1e68:	02b68263          	beq	a3,a1,1e8c <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e6c:	00042783          	lw	a5,0(s0)
    1e70:	00c79713          	slli	a4,a5,0xc
    1e74:	fe075ce3          	bgez	a4,1e6c <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1e78:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e7c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1e80:	fff64683          	lbu	a3,-1(a2)
    1e84:	ee068ae3          	beqz	a3,1d78 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1e88:	feb692e3          	bne	a3,a1,1e6c <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e8c:	00042783          	lw	a5,0(s0)
    1e90:	00c79713          	slli	a4,a5,0xc
    1e94:	fe075ce3          	bgez	a4,1e8c <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e98:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e9c:	fd1ff06f          	j	1e6c <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1ea0:	00082783          	lw	a5,0(a6)
    1ea4:	00480513          	addi	a0,a6,4
    1ea8:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1eac:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1eb0:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1eb4:	de068ee3          	beqz	a3,1cb0 <neorv32_uart_vprintf+0x120>
    1eb8:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1ebc:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ec0:	00d00813          	li	a6,13
    if (c == '\n') {
    1ec4:	02b68663          	beq	a3,a1,1ef0 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ec8:	00042783          	lw	a5,0(s0)
    1ecc:	00c79713          	slli	a4,a5,0xc
    1ed0:	fe075ce3          	bgez	a4,1ec8 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ed4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ed8:	00064683          	lbu	a3,0(a2)
    1edc:	00160613          	addi	a2,a2,1
    1ee0:	fe0692e3          	bnez	a3,1ec4 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1ee4:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1ee8:	000a8593          	mv	a1,s5
    1eec:	dc5ff06f          	j	1cb0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef0:	00042783          	lw	a5,0(s0)
    1ef4:	00c79713          	slli	a4,a5,0xc
    1ef8:	fe075ce3          	bgez	a4,1ef0 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1efc:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f00:	fc9ff06f          	j	1ec8 <neorv32_uart_vprintf+0x338>
    1f04:	00042783          	lw	a5,0(s0)
    1f08:	00c79693          	slli	a3,a5,0xc
    1f0c:	fe06dce3          	bgez	a3,1f04 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f10:	00d00793          	li	a5,13
    1f14:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f18:	dadff06f          	j	1cc4 <neorv32_uart_vprintf+0x134>
            n = -n;
    1f1c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f20:	00042783          	lw	a5,0(s0)
    1f24:	00c79713          	slli	a4,a5,0xc
    1f28:	fe075ce3          	bgez	a4,1f20 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f2c:	02d00793          	li	a5,45
    1f30:	00f42223          	sw	a5,4(s0)
    1f34:	e71ff06f          	j	1da4 <neorv32_uart_vprintf+0x214>

00001f38 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1f38:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1f3c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1f40:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1f44:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1f48:	00112e23          	sw	ra,28(sp)
    1f4c:	02d12623          	sw	a3,44(sp)
    1f50:	02e12823          	sw	a4,48(sp)
    1f54:	02f12a23          	sw	a5,52(sp)
    1f58:	03012c23          	sw	a6,56(sp)
    1f5c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1f60:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1f64:	c2dff0ef          	jal	1b90 <neorv32_uart_vprintf>
  va_end(args);
}
    1f68:	01c12083          	lw	ra,28(sp)
    1f6c:	04010113          	addi	sp,sp,64
    1f70:	00008067          	ret

00001f74 <strlen>:
    1f74:	00357793          	andi	a5,a0,3
    1f78:	00050713          	mv	a4,a0
    1f7c:	04079c63          	bnez	a5,1fd4 <strlen+0x60>
    1f80:	7f7f86b7          	lui	a3,0x7f7f8
    1f84:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    1f88:	fff00593          	li	a1,-1
    1f8c:	00072603          	lw	a2,0(a4)
    1f90:	00470713          	addi	a4,a4,4
    1f94:	00d677b3          	and	a5,a2,a3
    1f98:	00d787b3          	add	a5,a5,a3
    1f9c:	00c7e7b3          	or	a5,a5,a2
    1fa0:	00d7e7b3          	or	a5,a5,a3
    1fa4:	feb784e3          	beq	a5,a1,1f8c <strlen+0x18>
    1fa8:	ffc74683          	lbu	a3,-4(a4)
    1fac:	40a707b3          	sub	a5,a4,a0
    1fb0:	04068463          	beqz	a3,1ff8 <strlen+0x84>
    1fb4:	ffd74683          	lbu	a3,-3(a4)
    1fb8:	02068c63          	beqz	a3,1ff0 <strlen+0x7c>
    1fbc:	ffe74503          	lbu	a0,-2(a4)
    1fc0:	00a03533          	snez	a0,a0
    1fc4:	00f50533          	add	a0,a0,a5
    1fc8:	ffe50513          	addi	a0,a0,-2
    1fcc:	00008067          	ret
    1fd0:	fa0688e3          	beqz	a3,1f80 <strlen+0xc>
    1fd4:	00074783          	lbu	a5,0(a4)
    1fd8:	00170713          	addi	a4,a4,1
    1fdc:	00377693          	andi	a3,a4,3
    1fe0:	fe0798e3          	bnez	a5,1fd0 <strlen+0x5c>
    1fe4:	40a70733          	sub	a4,a4,a0
    1fe8:	fff70513          	addi	a0,a4,-1
    1fec:	00008067          	ret
    1ff0:	ffd78513          	addi	a0,a5,-3
    1ff4:	00008067          	ret
    1ff8:	ffc78513          	addi	a0,a5,-4
    1ffc:	00008067          	ret
