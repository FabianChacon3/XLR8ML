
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x94>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	8e838393          	addi	t2,t2,-1816 # 291c <__crt0_copy_data_src_begin>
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
     124:	11040413          	addi	s0,s0,272 # 2230 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	10848493          	addi	s1,s1,264 # 2230 <__fini_array_end>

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
     184:	0b040413          	addi	s0,s0,176 # 2230 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	0a848493          	addi	s1,s1,168 # 2230 <__fini_array_end>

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
     28c:	64050593          	addi	a1,a0,1600 # 2640 <vww_shift>
     290:	65060613          	addi	a2,a2,1616 # 2650 <vww_multiplier>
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
     2a8:	69068d93          	addi	s11,a3,1680 # 2690 <vww_weights>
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
     724:	00003737          	lui	a4,0x3
           ((uint32_t)(uint8_t)second << 8) |
     728:	008dc603          	lbu	a2,8(s11)
            const uint32_t weight_word = weight_bank_first[bank];
     72c:	91070713          	addi	a4,a4,-1776 # 2910 <weight_bank_first>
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
     928:	69078693          	addi	a3,a5,1680 # 2690 <vww_weights>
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
     950:	64078e93          	addi	t4,a5,1600 # 2640 <vww_shift>
     954:	000027b7          	lui	a5,0x2
     958:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     95c:	65078e13          	addi	t3,a5,1616 # 2650 <vww_multiplier>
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
     b00:	f4010113          	addi	sp,sp,-192
     b04:	0a112e23          	sw	ra,188(sp)
     b08:	0a812c23          	sw	s0,184(sp)
     b0c:	0a912a23          	sw	s1,180(sp)
     b10:	0b212823          	sw	s2,176(sp)
     b14:	0b312623          	sw	s3,172(sp)
     b18:	0b412423          	sw	s4,168(sp)
     b1c:	0b512223          	sw	s5,164(sp)
     b20:	0b612023          	sw	s6,160(sp)
     b24:	09712e23          	sw	s7,156(sp)
     b28:	09812c23          	sw	s8,152(sp)
     b2c:	09912a23          	sw	s9,148(sp)
     b30:	09a12823          	sw	s10,144(sp)
     b34:	09b12623          	sw	s11,140(sp)
    neorv32_rte_setup();
     b38:	0f0010ef          	jal	1c28 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     b3c:	000055b7          	lui	a1,0x5
     b40:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     b44:	00000613          	li	a2,0
     b48:	fff50537          	lui	a0,0xfff50
     b4c:	190010ef          	jal	1cdc <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     b50:	00100793          	li	a5,1
     b54:	3207b073          	csrc	mcountinhibit,a5
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
    uint32_t block = 0;
#ifdef VWW_WEIGHT_REUSE
    const uint32_t active_pixels = configured_active_pixels;
     b58:	000037b7          	lui	a5,0x3
     b5c:	9147a783          	lw	a5,-1772(a5) # 2914 <configured_active_pixels>
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     b60:	ffff56b7          	lui	a3,0xffff5
     b64:	ffffe437          	lui	s0,0xffffe
    const uint32_t active_pixels = configured_active_pixels;
     b68:	00f12823          	sw	a5,16(sp)
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     b6c:	8a018793          	addi	a5,gp,-1888 # 800000a0 <corrected_bias>
     b70:	2ab68693          	addi	a3,a3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     b74:	000074b7          	lui	s1,0x7
     b78:	000063b7          	lui	t2,0x6
     b7c:	000052b7          	lui	t0,0x5
     b80:	00006fb7          	lui	t6,0x6
     b84:	00007f37          	lui	t5,0x7
     b88:	00005eb7          	lui	t4,0x5
     b8c:	ffffb337          	lui	t1,0xffffb
     b90:	0000a8b7          	lui	a7,0xa
     b94:	ffffa837          	lui	a6,0xffffa
     b98:	ffffc537          	lui	a0,0xffffc
     b9c:	000065b7          	lui	a1,0x6
     ba0:	0000a637          	lui	a2,0xa
     ba4:	00001737          	lui	a4,0x1
     ba8:	02d7ac23          	sw	a3,56(a5)
     bac:	b5848493          	addi	s1,s1,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
    uint32_t refills = 0;
    uint32_t refill_cycles = 0;
#else
    const uint32_t active_pixels = PIXELS_PER_BLOCK;
#endif
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;
     bb0:	01012683          	lw	a3,16(sp)
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     bb4:	ada40e13          	addi	t3,s0,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     bb8:	3c930313          	addi	t1,t1,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     bbc:	c5640413          	addi	s0,s0,-938
     bc0:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     bc4:	cf338393          	addi	t2,t2,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     bc8:	cc628293          	addi	t0,t0,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     bcc:	05ef8f93          	addi	t6,t6,94 # 605e <__neorv32_rom_size+0x205e>
     bd0:	eedf0f13          	addi	t5,t5,-275 # 6eed <__neorv32_rom_size+0x2eed>
     bd4:	12ee8e93          	addi	t4,t4,302 # 512e <__neorv32_rom_size+0x112e>
     bd8:	c7088893          	addi	a7,a7,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     bdc:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     be0:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     be4:	ab458593          	addi	a1,a1,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     be8:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     bec:	0097a023          	sw	s1,0(a5)
     bf0:	0087a223          	sw	s0,4(a5)
     bf4:	0267a023          	sw	t1,32(a5)
     bf8:	02e7ae23          	sw	a4,60(a5)
     bfc:	0077a423          	sw	t2,8(a5)
     c00:	0057a623          	sw	t0,12(a5)
     c04:	01f7a823          	sw	t6,16(a5)
     c08:	01e7aa23          	sw	t5,20(a5)
     c0c:	01d7ac23          	sw	t4,24(a5)
     c10:	01c7ae23          	sw	t3,28(a5)
     c14:	0317a223          	sw	a7,36(a5)
     c18:	0307a423          	sw	a6,40(a5)
     c1c:	02a7a623          	sw	a0,44(a5)
     c20:	02b7a823          	sw	a1,48(a5)
     c24:	02c7aa23          	sw	a2,52(a5)
    uint32_t axi_hash = FNV_OFFSET;
     c28:	811ca7b7          	lui	a5,0x811ca
     c2c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
     c30:	00f12e23          	sw	a5,28(sp)
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;
     c34:	00469693          	slli	a3,a3,0x4
     c38:	02d12a23          	sw	a3,52(sp)
    const uint32_t reuse_interval = configured_weight_reuse;
     c3c:	000039b7          	lui	s3,0x3
    uint32_t sw_hash = FNV_OFFSET;
     c40:	01c12683          	lw	a3,28(sp)
    const uint32_t reuse_interval = configured_weight_reuse;
     c44:	9189a983          	lw	s3,-1768(s3) # 2918 <configured_weight_reuse>
    struct timing axi = {.min = UINT32_MAX};
     c48:	fff00793          	li	a5,-1
     c4c:	04f12a23          	sw	a5,84(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c50:	001967b7          	lui	a5,0x196
    uint32_t sw_hash = FNV_OFFSET;
     c54:	04d12623          	sw	a3,76(sp)
     c58:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    struct timing empty = {.min = UINT32_MAX};
     c5c:	fff00693          	li	a3,-1
    const uint32_t reuse_interval = configured_weight_reuse;
     c60:	05312c23          	sw	s3,88(sp)
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     c64:	7feb3437          	lui	s0,0x7feb3
    struct timing empty = {.min = UINT32_MAX};
     c68:	02d12423          	sw	a3,40(sp)
    struct timing sw = {.min = UINT32_MAX};
     c6c:	02d12c23          	sw	a3,56(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c70:	00f12a23          	sw	a5,20(sp)
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;
     c74:	06012823          	sw	zero,112(sp)
    struct timing axi = {.min = UINT32_MAX};
     c78:	02012823          	sw	zero,48(sp)
    struct timing sw = {.min = UINT32_MAX};
     c7c:	04012023          	sw	zero,64(sp)
    struct timing empty = {.min = UINT32_MAX};
     c80:	02012623          	sw	zero,44(sp)
     c84:	8a018d93          	addi	s11,gp,-1888 # 800000a0 <corrected_bias>
            state *= UINT32_C(0x7feb352d);
     c88:	52d40413          	addi	s0,s0,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
    struct timing sw = {.min = UINT32_MAX};
     c8c:	02012223          	sw	zero,36(sp)
    uint32_t refill_cycles = 0;
     c90:	02012e23          	sw	zero,60(sp)
    uint32_t refills = 0;
     c94:	04012223          	sw	zero,68(sp)
    int8_t first_axi = 0;
     c98:	06012a23          	sw	zero,116(sp)
    int8_t first_sw = 0;
     c9c:	06012c23          	sw	zero,120(sp)
    uint32_t first_mismatch = 0;
     ca0:	06012e23          	sw	zero,124(sp)
    uint32_t mismatches = 0;
     ca4:	00012c23          	sw	zero,24(sp)
    uint32_t total_polls = 0;
     ca8:	04012423          	sw	zero,72(sp)
    struct timing empty = {.min = UINT32_MAX};
     cac:	02012023          	sw	zero,32(sp)
    struct timing axi = {.min = UINT32_MAX};
     cb0:	04012823          	sw	zero,80(sp)
     cb4:	00000313          	li	t1,0
     cb8:	00000493          	li	s1,0

    for (; block < VWW_BLOCKS; ++block) {
#ifdef VWW_WEIGHT_REUSE
        const bool reload_weights = blocks_until_refill == 0;
     cbc:	032cc7b7          	lui	a5,0x32cc
     cc0:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     cc4:	02f307b3          	mul	a5,t1,a5
     cc8:	3c6ef737          	lui	a4,0x3c6ef
     ccc:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     cd0:	00231693          	slli	a3,t1,0x2
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     cd4:	0032dd37          	lui	s10,0x32d
     cd8:	004c3cb7          	lui	s9,0x4c3
     cdc:	0065ac37          	lui	s8,0x65a
     ce0:	007f0bb7          	lui	s7,0x7f0
     ce4:	00986b37          	lui	s6,0x986
     ce8:	00b1dab7          	lui	s5,0xb1d
     cec:	00e787b3          	add	a5,a5,a4
    for (uint32_t row = 0; row < 4; ++row) {
     cf0:	00cb3937          	lui	s2,0xcb3
     cf4:	0014b993          	seqz	s3,s1
     cf8:	04d12e23          	sw	a3,92(sp)
     cfc:	00068293          	mv	t0,a3
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d00:	c1ad0d13          	addi	s10,s10,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     d04:	227c8c93          	addi	s9,s9,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     d08:	834c0c13          	addi	s8,s8,-1996 # 659834 <__neorv32_rom_size+0x655834>
     d0c:	e41b8b93          	addi	s7,s7,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     d10:	44eb0b13          	addi	s6,s6,1102 # 98644e <__neorv32_rom_size+0x98244e>
     d14:	a5ba8a93          	addi	s5,s5,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     d18:	06890913          	addi	s2,s2,104 # cb3068 <__neorv32_rom_size+0xcaf068>
     d1c:	88018713          	addi	a4,gp,-1920 # 80000080 <input_block>
     d20:	07312023          	sw	s3,96(sp)
     d24:	06612223          	sw	t1,100(sp)
     d28:	06912423          	sw	s1,104(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d2c:	01412683          	lw	a3,20(sp)
     d30:	01a78eb3          	add	t4,a5,s10
     d34:	01978833          	add	a6,a5,s9
     d38:	00d78f33          	add	t5,a5,a3
     d3c:	01878533          	add	a0,a5,s8
     d40:	017785b3          	add	a1,a5,s7
     d44:	01678633          	add	a2,a5,s6
     d48:	015786b3          	add	a3,a5,s5
            state ^= state >> 16;
     d4c:	0107d893          	srli	a7,a5,0x10
     d50:	010f5e13          	srli	t3,t5,0x10
     d54:	010ed313          	srli	t1,t4,0x10
     d58:	01085a13          	srli	s4,a6,0x10
     d5c:	01055993          	srli	s3,a0,0x10
     d60:	0105d493          	srli	s1,a1,0x10
     d64:	01065393          	srli	t2,a2,0x10
     d68:	0106df93          	srli	t6,a3,0x10
     d6c:	00f8c8b3          	xor	a7,a7,a5
     d70:	01ee4e33          	xor	t3,t3,t5
     d74:	01d34333          	xor	t1,t1,t4
     d78:	010a4833          	xor	a6,s4,a6
     d7c:	00a9c533          	xor	a0,s3,a0
     d80:	00b4c5b3          	xor	a1,s1,a1
     d84:	00c3c633          	xor	a2,t2,a2
     d88:	00dfc6b3          	xor	a3,t6,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     d8c:	3e028e63          	beqz	t0,1188 <main+0x688>
            state *= UINT32_C(0x7feb352d);
     d90:	02888eb3          	mul	t4,a7,s0
     d94:	028e0e33          	mul	t3,t3,s0
            state ^= state >> 15;
     d98:	00fed893          	srli	a7,t4,0xf
     d9c:	01d8c8b3          	xor	a7,a7,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     da0:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     da4:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     da8:	02830eb3          	mul	t4,t1,s0
            state ^= state >> 15;
     dac:	00fe5313          	srli	t1,t3,0xf
     db0:	01c34e33          	xor	t3,t1,t3
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     db4:	018e5e13          	srli	t3,t3,0x18
            input[row * 8U + channel] = pixel == 0U
     db8:	f80e0e13          	addi	t3,t3,-128
            state *= UINT32_C(0x7feb352d);
     dbc:	02880833          	mul	a6,a6,s0
            state ^= state >> 15;
     dc0:	00fed313          	srli	t1,t4,0xf
     dc4:	01d34333          	xor	t1,t1,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dc8:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     dcc:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     dd0:	02850eb3          	mul	t4,a0,s0
            state ^= state >> 15;
     dd4:	00f85513          	srli	a0,a6,0xf
     dd8:	01054833          	xor	a6,a0,a6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ddc:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     de0:	f8080513          	addi	a0,a6,-128
            state *= UINT32_C(0x7feb352d);
     de4:	028585b3          	mul	a1,a1,s0
            state ^= state >> 15;
     de8:	00fed813          	srli	a6,t4,0xf
     dec:	01d84833          	xor	a6,a6,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     df0:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     df4:	f8080813          	addi	a6,a6,-128
            state *= UINT32_C(0x7feb352d);
     df8:	02860f33          	mul	t5,a2,s0
            state ^= state >> 15;
     dfc:	00f5d613          	srli	a2,a1,0xf
     e00:	00b645b3          	xor	a1,a2,a1
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e04:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     e08:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     e0c:	02868eb3          	mul	t4,a3,s0
            state ^= state >> 15;
     e10:	00ff5613          	srli	a2,t5,0xf
     e14:	01e64633          	xor	a2,a2,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e18:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     e1c:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     e20:	00fed693          	srli	a3,t4,0xf
     e24:	01d6c6b3          	xor	a3,a3,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e28:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     e2c:	f8068693          	addi	a3,a3,-128
     e30:	01170023          	sb	a7,0(a4)
     e34:	01c700a3          	sb	t3,1(a4)
     e38:	00670123          	sb	t1,2(a4)
     e3c:	00a701a3          	sb	a0,3(a4)
     e40:	01070223          	sb	a6,4(a4)
     e44:	00b702a3          	sb	a1,5(a4)
     e48:	00c70323          	sb	a2,6(a4)
     e4c:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     e50:	00870713          	addi	a4,a4,8
     e54:	00128293          	addi	t0,t0,1
     e58:	012787b3          	add	a5,a5,s2
     e5c:	eced98e3          	bne	s11,a4,d2c <main+0x22c>
    __asm__ volatile ("" ::: "memory");
     e60:	06412303          	lw	t1,100(sp)
     e64:	06012983          	lw	s3,96(sp)
     e68:	06812483          	lw	s1,104(sp)
     e6c:	06612623          	sw	t1,108(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     e70:	4ac000ef          	jal	131c <neorv32_cpu_get_cycle>
     e74:	00050b13          	mv	s6,a0
     e78:	06b12023          	sw	a1,96(sp)
     e7c:	4a0000ef          	jal	131c <neorv32_cpu_get_cycle>
     e80:	00050a13          	mv	s4,a0
     e84:	00058913          	mv	s2,a1
     e88:	494000ef          	jal	131c <neorv32_cpu_get_cycle>
     e8c:	00050b93          	mv	s7,a0
     e90:	00058d13          	mv	s10,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     e94:	01012503          	lw	a0,16(sp)
     e98:	a2dff0ef          	jal	8c4 <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     e9c:	480000ef          	jal	131c <neorv32_cpu_get_cycle>
     ea0:	00050a93          	mv	s5,a0
     ea4:	06b12223          	sw	a1,100(sp)
     ea8:	474000ef          	jal	131c <neorv32_cpu_get_cycle>
     eac:	00050c13          	mv	s8,a0
     eb0:	00058c93          	mv	s9,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     eb4:	01012503          	lw	a0,16(sp)
     eb8:	00098593          	mv	a1,s3
     ebc:	b04ff0ef          	jal	1c0 <layer_axi.constprop.0>
     ec0:	00050993          	mv	s3,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     ec4:	458000ef          	jal	131c <neorv32_cpu_get_cycle>
        const uint64_t axi_cycles = read_cycles() - axi_start;

        if (polls == 0U) {
     ec8:	06c12303          	lw	t1,108(sp)
     ecc:	38098463          	beqz	s3,1254 <main+0x754>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ed0:	06412783          	lw	a5,100(sp)
        const uint64_t empty_cycles = read_cycles() - empty_start;
     ed4:	06012703          	lw	a4,96(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ed8:	417a8bb3          	sub	s7,s5,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     edc:	41850c33          	sub	s8,a0,s8
     ee0:	419586b3          	sub	a3,a1,s9
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ee4:	017ab833          	sltu	a6,s5,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     ee8:	01853533          	sltu	a0,a0,s8
        const uint64_t empty_cycles = read_cycles() - empty_start;
     eec:	416a0b33          	sub	s6,s4,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ef0:	41a787b3          	sub	a5,a5,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     ef4:	016a3633          	sltu	a2,s4,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ef8:	410787b3          	sub	a5,a5,a6
        const uint64_t empty_cycles = read_cycles() - empty_start;
     efc:	40e90733          	sub	a4,s2,a4
        const uint64_t axi_cycles = read_cycles() - axi_start;
     f00:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     f04:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     f08:	000b8593          	mv	a1,s7
     f0c:	00078613          	mv	a2,a5
     f10:	28f6fe63          	bgeu	a3,a5,11ac <main+0x6ac>
     f14:	000c0593          	mv	a1,s8
     f18:	00068613          	mv	a2,a3
     f1c:	12c77e63          	bgeu	a4,a2,1058 <main+0x558>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f20:	00eb6633          	or	a2,s6,a4
     f24:	12060e63          	beqz	a2,1060 <main+0x560>
     f28:	02012603          	lw	a2,32(sp)
     f2c:	fff64613          	not	a2,a2
     f30:	12071863          	bnez	a4,1060 <main+0x560>
     f34:	13666663          	bltu	a2,s6,1060 <main+0x560>
    timing->total += cycles;
     f38:	02012703          	lw	a4,32(sp)
     f3c:	01670733          	add	a4,a4,s6
     f40:	02e12023          	sw	a4,32(sp)
    if (cycles < timing->min) {
     f44:	02812703          	lw	a4,40(sp)
     f48:	28eb6c63          	bltu	s6,a4,11e0 <main+0x6e0>
    if (cycles > timing->max) {
     f4c:	02c12703          	lw	a4,44(sp)
     f50:	29676463          	bltu	a4,s6,11d8 <main+0x6d8>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f54:	00fbe733          	or	a4,s7,a5
     f58:	10070463          	beqz	a4,1060 <main+0x560>
     f5c:	02412703          	lw	a4,36(sp)
     f60:	fff74713          	not	a4,a4
     f64:	0e079e63          	bnez	a5,1060 <main+0x560>
     f68:	0f776c63          	bltu	a4,s7,1060 <main+0x560>
    timing->total += cycles;
     f6c:	02412783          	lw	a5,36(sp)
     f70:	017787b3          	add	a5,a5,s7
     f74:	02f12223          	sw	a5,36(sp)
    if (cycles < timing->min) {
     f78:	03812783          	lw	a5,56(sp)
     f7c:	00fbf463          	bgeu	s7,a5,f84 <main+0x484>
     f80:	03712c23          	sw	s7,56(sp)
    if (cycles > timing->max) {
     f84:	04012783          	lw	a5,64(sp)
     f88:	0177f463          	bgeu	a5,s7,f90 <main+0x490>
     f8c:	05712023          	sw	s7,64(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f90:	00dc67b3          	or	a5,s8,a3
     f94:	0c078663          	beqz	a5,1060 <main+0x560>
     f98:	03012783          	lw	a5,48(sp)
     f9c:	fff7c793          	not	a5,a5
     fa0:	0c069063          	bnez	a3,1060 <main+0x560>
     fa4:	0b87ee63          	bltu	a5,s8,1060 <main+0x560>
    timing->total += cycles;
     fa8:	03012783          	lw	a5,48(sp)
     fac:	018787b3          	add	a5,a5,s8
     fb0:	02f12823          	sw	a5,48(sp)
    if (cycles < timing->min) {
     fb4:	05412783          	lw	a5,84(sp)
     fb8:	28fc6a63          	bltu	s8,a5,124c <main+0x74c>
    if (cycles > timing->max) {
     fbc:	05012783          	lw	a5,80(sp)
     fc0:	2987e063          	bltu	a5,s8,1240 <main+0x740>
            !record_timing(&axi, axi_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
            break;
        }
#ifdef VWW_WEIGHT_REUSE
        if (reload_weights) {
     fc4:	24048e63          	beqz	s1,1220 <main+0x720>
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
     fc8:	04812783          	lw	a5,72(sp)
     fcc:	03412f03          	lw	t5,52(sp)
     fd0:	01812e83          	lw	t4,24(sp)
     fd4:	01c12703          	lw	a4,28(sp)
     fd8:	04c12683          	lw	a3,76(sp)
     fdc:	013787b3          	add	a5,a5,s3
        for (uint32_t i = 0; i < active_outputs; ++i) {
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     fe0:	800008b7          	lui	a7,0x80000
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     fe4:	80000837          	lui	a6,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     fe8:	01000537          	lui	a0,0x1000
        total_polls += polls;
     fec:	04f12423          	sw	a5,72(sp)
        --blocks_until_refill;
     ff0:	fff48493          	addi	s1,s1,-1
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     ff4:	04088893          	addi	a7,a7,64 # 80000040 <output_sw>
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     ff8:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     ffc:	00080813          	mv	a6,a6
        for (uint32_t i = 0; i < active_outputs; ++i) {
    1000:	00000793          	li	a5,0
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    1004:	01178633          	add	a2,a5,a7
            axi_hash = hash_byte(axi_hash, output_axi[i]);
    1008:	010785b3          	add	a1,a5,a6
        for (uint32_t i = 0; i < active_outputs; ++i) {
    100c:	1de7fe63          	bgeu	a5,t5,11e8 <main+0x6e8>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    1010:	00060603          	lb	a2,0(a2)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
    1014:	00058583          	lb	a1,0(a1)
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1018:	0ff67e13          	zext.b	t3,a2
    101c:	00de46b3          	xor	a3,t3,a3
    1020:	0ff5fe13          	zext.b	t3,a1
    1024:	00ee4733          	xor	a4,t3,a4
    1028:	02a686b3          	mul	a3,a3,a0
    102c:	02a70733          	mul	a4,a4,a0
            if (output_sw[i] != output_axi[i]) {
    1030:	02b60063          	beq	a2,a1,1050 <main+0x550>
                if (mismatches == 0U) {
    1034:	000e9c63          	bnez	t4,104c <main+0x54c>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
    1038:	06c12c23          	sw	a2,120(sp)
                    first_mismatch = block * active_outputs + i;
    103c:	07012603          	lw	a2,112(sp)
                    first_axi = output_axi[i];
    1040:	06b12a23          	sw	a1,116(sp)
                    first_mismatch = block * active_outputs + i;
    1044:	00f60633          	add	a2,a2,a5
    1048:	06c12e23          	sw	a2,124(sp)
                }
                ++mismatches;
    104c:	001e8e93          	addi	t4,t4,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
    1050:	00178793          	addi	a5,a5,1
    1054:	fb1ff06f          	j	1004 <main+0x504>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1058:	00e61463          	bne	a2,a4,1060 <main+0x560>
    105c:	ecbb62e3          	bltu	s6,a1,f20 <main+0x420>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    1060:	000025b7          	lui	a1,0x2
    1064:	24858593          	addi	a1,a1,584 # 2248 <__fini_array_end+0x18>
    1068:	00030613          	mv	a2,t1
    106c:	fff50537          	lui	a0,0xfff50
    1070:	00030913          	mv	s2,t1
    1074:	0f4010ef          	jal	2168 <neorv32_uart_printf>
            }
        }
    }

    if (mismatches != 0U) {
    1078:	01812783          	lw	a5,24(sp)
    107c:	12079e63          	bnez	a5,11b8 <main+0x6b8>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1080:	04812783          	lw	a5,72(sp)
    1084:	01812403          	lw	s0,24(sp)
    1088:	05c12883          	lw	a7,92(sp)
    108c:	00f12423          	sw	a5,8(sp)
    1090:	01c12783          	lw	a5,28(sp)
    1094:	03012803          	lw	a6,48(sp)
    1098:	000025b7          	lui	a1,0x2
    109c:	00f12223          	sw	a5,4(sp)
    10a0:	04c12783          	lw	a5,76(sp)
    10a4:	00040713          	mv	a4,s0
    10a8:	00090613          	mv	a2,s2
    10ac:	00f12023          	sw	a5,0(sp)
    10b0:	03412783          	lw	a5,52(sp)
    10b4:	28458593          	addi	a1,a1,644 # 2284 <__fini_array_end+0x54>
    10b8:	fff50537          	lui	a0,0xfff50
    10bc:	032786b3          	mul	a3,a5,s2
    10c0:	02412783          	lw	a5,36(sp)
    10c4:	0a4010ef          	jal	2168 <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    10c8:	05012783          	lw	a5,80(sp)
    10cc:	05412703          	lw	a4,84(sp)
    10d0:	04012683          	lw	a3,64(sp)
    10d4:	03812603          	lw	a2,56(sp)
    10d8:	000025b7          	lui	a1,0x2
    10dc:	2ac58593          	addi	a1,a1,684 # 22ac <__fini_array_end+0x7c>
    10e0:	fff50537          	lui	a0,0xfff50
    10e4:	084010ef          	jal	2168 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    10e8:	02c12703          	lw	a4,44(sp)
    10ec:	02812683          	lw	a3,40(sp)
    10f0:	02012603          	lw	a2,32(sp)
    10f4:	000025b7          	lui	a1,0x2
    10f8:	2c858593          	addi	a1,a1,712 # 22c8 <__fini_array_end+0x98>
    10fc:	fff50537          	lui	a0,0xfff50
    1100:	068010ef          	jal	2168 <neorv32_uart_printf>
                         phase_cycles.requantize);
    neorv32_uart0_printf("VWW_PHASE_EMPTY,%u,%u,%u,%u\n", phase_windows, phase_empty.total,
                         phase_empty.min, phase_empty.max);
#endif
#ifdef VWW_WEIGHT_REUSE
    neorv32_uart0_printf("VWW_RESIDENT_B,%u,%u,%u,%u\n", reuse_interval, active_pixels,
    1104:	03c12783          	lw	a5,60(sp)
    1108:	04412703          	lw	a4,68(sp)
    110c:	01012683          	lw	a3,16(sp)
    1110:	05812603          	lw	a2,88(sp)
    1114:	000025b7          	lui	a1,0x2
    1118:	2dc58593          	addi	a1,a1,732 # 22dc <__fini_array_end+0xac>
    111c:	fff50537          	lui	a0,0xfff50
    1120:	048010ef          	jal	2168 <neorv32_uart_printf>
                         refills, refill_cycles);
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
    1124:	000025b7          	lui	a1,0x2
    1128:	2f858593          	addi	a1,a1,760 # 22f8 <__fini_array_end+0xc8>
    112c:	fff50537          	lui	a0,0xfff50
    1130:	445000ef          	jal	1d74 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    1134:	80000537          	lui	a0,0x80000
    1138:	1f8000ef          	jal	1330 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
}
    113c:	0bc12083          	lw	ra,188(sp)
    return block != VWW_BLOCKS || mismatches != 0U;
    1140:	00803533          	snez	a0,s0
}
    1144:	0b812403          	lw	s0,184(sp)
    return block != VWW_BLOCKS || mismatches != 0U;
    1148:	ffb90793          	addi	a5,s2,-5
    114c:	00f037b3          	snez	a5,a5
}
    1150:	0b412483          	lw	s1,180(sp)
    1154:	0b012903          	lw	s2,176(sp)
    1158:	0ac12983          	lw	s3,172(sp)
    115c:	0a812a03          	lw	s4,168(sp)
    1160:	0a412a83          	lw	s5,164(sp)
    1164:	0a012b03          	lw	s6,160(sp)
    1168:	09c12b83          	lw	s7,156(sp)
    116c:	09812c03          	lw	s8,152(sp)
    1170:	09412c83          	lw	s9,148(sp)
    1174:	09012d03          	lw	s10,144(sp)
    1178:	08c12d83          	lw	s11,140(sp)
    117c:	00a7e533          	or	a0,a5,a0
    1180:	0c010113          	addi	sp,sp,192
    1184:	00008067          	ret
            input[row * 8U + channel] = pixel == 0U
    1188:	f8000893          	li	a7,-128
    118c:	00088e13          	mv	t3,a7
    1190:	00088313          	mv	t1,a7
    1194:	00088513          	mv	a0,a7
    1198:	00088813          	mv	a6,a7
    119c:	00088593          	mv	a1,a7
    11a0:	00088613          	mv	a2,a7
    11a4:	00088693          	mv	a3,a7
    11a8:	c89ff06f          	j	e30 <main+0x330>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    11ac:	d6d798e3          	bne	a5,a3,f1c <main+0x41c>
    11b0:	d77c76e3          	bgeu	s8,s7,f1c <main+0x41c>
    11b4:	d61ff06f          	j	f14 <main+0x414>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    11b8:	07412703          	lw	a4,116(sp)
    11bc:	07812683          	lw	a3,120(sp)
    11c0:	07c12603          	lw	a2,124(sp)
    11c4:	000025b7          	lui	a1,0x2
    11c8:	26458593          	addi	a1,a1,612 # 2264 <__fini_array_end+0x34>
    11cc:	fff50537          	lui	a0,0xfff50
    11d0:	799000ef          	jal	2168 <neorv32_uart_printf>
    11d4:	eadff06f          	j	1080 <main+0x580>
    if (cycles > timing->max) {
    11d8:	03612623          	sw	s6,44(sp)
    11dc:	d79ff06f          	j	f54 <main+0x454>
    if (cycles < timing->min) {
    11e0:	03612423          	sw	s6,40(sp)
    11e4:	d69ff06f          	j	f4c <main+0x44c>
    for (; block < VWW_BLOCKS; ++block) {
    11e8:	00e12e23          	sw	a4,28(sp)
    11ec:	04d12623          	sw	a3,76(sp)
    11f0:	07012703          	lw	a4,112(sp)
    11f4:	03412683          	lw	a3,52(sp)
    11f8:	01d12c23          	sw	t4,24(sp)
    11fc:	00130313          	addi	t1,t1,1
    1200:	00d70733          	add	a4,a4,a3
    1204:	00500793          	li	a5,5
    1208:	06e12823          	sw	a4,112(sp)
    120c:	aaf318e3          	bne	t1,a5,cbc <main+0x1bc>
    1210:	01400793          	li	a5,20
    1214:	00030913          	mv	s2,t1
    1218:	04f12e23          	sw	a5,92(sp)
    121c:	e5dff06f          	j	1078 <main+0x578>
            ++refills;
    1220:	04412783          	lw	a5,68(sp)
            blocks_until_refill = reuse_interval;
    1224:	05812483          	lw	s1,88(sp)
            ++refills;
    1228:	00178793          	addi	a5,a5,1
    122c:	04f12223          	sw	a5,68(sp)
            refill_cycles += (uint32_t)axi_cycles;
    1230:	03c12783          	lw	a5,60(sp)
    1234:	018787b3          	add	a5,a5,s8
    1238:	02f12e23          	sw	a5,60(sp)
            blocks_until_refill = reuse_interval;
    123c:	d8dff06f          	j	fc8 <main+0x4c8>
    if (cycles > timing->max) {
    1240:	05812823          	sw	s8,80(sp)
        if (reload_weights) {
    1244:	fc048ee3          	beqz	s1,1220 <main+0x720>
    1248:	d81ff06f          	j	fc8 <main+0x4c8>
    if (cycles < timing->min) {
    124c:	05812a23          	sw	s8,84(sp)
    1250:	d6dff06f          	j	fbc <main+0x4bc>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1254:	000025b7          	lui	a1,0x2
    1258:	23058593          	addi	a1,a1,560 # 2230 <__fini_array_end>
    125c:	00030613          	mv	a2,t1
    1260:	fff50537          	lui	a0,0xfff50
    1264:	00030913          	mv	s2,t1
    1268:	701000ef          	jal	2168 <neorv32_uart_printf>
            break;
    126c:	e0dff06f          	j	1078 <main+0x578>

00001270 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1270:	000027b7          	lui	a5,0x2
    1274:	30878793          	addi	a5,a5,776 # 2308 <__fini_array_end+0xd8>
    1278:	0047a683          	lw	a3,4(a5)
    127c:	0087a703          	lw	a4,8(a5)
    1280:	0007a803          	lw	a6,0(a5)
    1284:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1288:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    128c:	00d12823          	sw	a3,16(sp)
    1290:	00e12a23          	sw	a4,20(sp)
    1294:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1298:	00012e23          	sw	zero,28(sp)
    129c:	02012023          	sw	zero,32(sp)
    12a0:	02012223          	sw	zero,36(sp)
    12a4:	02012423          	sw	zero,40(sp)
    12a8:	02012623          	sw	zero,44(sp)
    12ac:	02012823          	sw	zero,48(sp)
    12b0:	02012a23          	sw	zero,52(sp)
    12b4:	02012c23          	sw	zero,56(sp)
    12b8:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    12bc:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    12c0:	ffe60693          	addi	a3,a2,-2
    12c4:	00e00793          	li	a5,14
    12c8:	03f10713          	addi	a4,sp,63
    12cc:	04d7e263          	bltu	a5,a3,1310 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    12d0:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    12d4:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    12d8:	00058693          	mv	a3,a1
    num /= base;
    12dc:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    12e0:	00f107b3          	add	a5,sp,a5
    12e4:	00c7c783          	lbu	a5,12(a5)
    12e8:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    12ec:	fec6f2e3          	bgeu	a3,a2,12d0 <neorv32_aux_itoa+0x60>
    12f0:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    12f4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    12f8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    12fc:	00070663          	beqz	a4,1308 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1300:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    1304:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1308:	04010713          	addi	a4,sp,64
    130c:	fef714e3          	bne	a4,a5,12f4 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1310:	00050023          	sb	zero,0(a0)
}
    1314:	04010113          	addi	sp,sp,64
    1318:	00008067          	ret

0000131c <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    131c:	c80027f3          	rdcycleh	a5
    1320:	c0002573          	rdcycle	a0
    1324:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    1328:	fef59ae3          	bne	a1,a5,131c <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    132c:	00008067          	ret

00001330 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1330:	fffc07b7          	lui	a5,0xfffc0
    1334:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    1338:	00008067          	ret

0000133c <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    133c:	34011073          	csrw	mscratch,sp
    1340:	f8010113          	addi	sp,sp,-128
    1344:	00112223          	sw	ra,4(sp)
    1348:	340110f3          	csrrw	ra,mscratch,sp
    134c:	00112423          	sw	ra,8(sp)
    1350:	00312623          	sw	gp,12(sp)
    1354:	00412823          	sw	tp,16(sp)
    1358:	00512a23          	sw	t0,20(sp)
    135c:	00612c23          	sw	t1,24(sp)
    1360:	00712e23          	sw	t2,28(sp)
    1364:	02812023          	sw	s0,32(sp)
    1368:	02912223          	sw	s1,36(sp)
    136c:	02a12423          	sw	a0,40(sp)
    1370:	02b12623          	sw	a1,44(sp)
    1374:	02c12823          	sw	a2,48(sp)
    1378:	02d12a23          	sw	a3,52(sp)
    137c:	02e12c23          	sw	a4,56(sp)
    1380:	02f12e23          	sw	a5,60(sp)
    1384:	05012023          	sw	a6,64(sp)
    1388:	05112223          	sw	a7,68(sp)
    138c:	05212423          	sw	s2,72(sp)
    1390:	05312623          	sw	s3,76(sp)
    1394:	05412823          	sw	s4,80(sp)
    1398:	05512a23          	sw	s5,84(sp)
    139c:	05612c23          	sw	s6,88(sp)
    13a0:	05712e23          	sw	s7,92(sp)
    13a4:	07812023          	sw	s8,96(sp)
    13a8:	07912223          	sw	s9,100(sp)
    13ac:	07a12423          	sw	s10,104(sp)
    13b0:	07b12623          	sw	s11,108(sp)
    13b4:	07c12823          	sw	t3,112(sp)
    13b8:	07d12a23          	sw	t4,116(sp)
    13bc:	07e12c23          	sw	t5,120(sp)
    13c0:	07f12e23          	sw	t6,124(sp)
    13c4:	34202573          	csrr	a0,mcause
    13c8:	01855593          	srli	a1,a0,0x18
    13cc:	01f57613          	andi	a2,a0,31
    13d0:	00261613          	slli	a2,a2,0x2
    13d4:	00b60633          	add	a2,a2,a1
    13d8:	7ffff517          	auipc	a0,0x7ffff
    13dc:	d0850513          	addi	a0,a0,-760 # 800000e0 <__neorv32_rte_vector_lut>
    13e0:	00a60633          	add	a2,a2,a0
    13e4:	00062603          	lw	a2,0(a2)
    13e8:	000600e7          	jalr	a2
    13ec:	34202573          	csrr	a0,mcause
    13f0:	00054c63          	bltz	a0,1408 <__neorv32_rte_core+0xcc>
    13f4:	00100593          	li	a1,1
    13f8:	00b50863          	beq	a0,a1,1408 <__neorv32_rte_core+0xcc>
    13fc:	341025f3          	csrr	a1,mepc
    1400:	00458513          	addi	a0,a1,4
    1404:	34151073          	csrw	mepc,a0
    1408:	00412083          	lw	ra,4(sp)
    140c:	00c12183          	lw	gp,12(sp)
    1410:	01012203          	lw	tp,16(sp)
    1414:	01412283          	lw	t0,20(sp)
    1418:	01812303          	lw	t1,24(sp)
    141c:	01c12383          	lw	t2,28(sp)
    1420:	02012403          	lw	s0,32(sp)
    1424:	02412483          	lw	s1,36(sp)
    1428:	02812503          	lw	a0,40(sp)
    142c:	02c12583          	lw	a1,44(sp)
    1430:	03012603          	lw	a2,48(sp)
    1434:	03412683          	lw	a3,52(sp)
    1438:	03812703          	lw	a4,56(sp)
    143c:	03c12783          	lw	a5,60(sp)
    1440:	04012803          	lw	a6,64(sp)
    1444:	04412883          	lw	a7,68(sp)
    1448:	04812903          	lw	s2,72(sp)
    144c:	04c12983          	lw	s3,76(sp)
    1450:	05012a03          	lw	s4,80(sp)
    1454:	05412a83          	lw	s5,84(sp)
    1458:	05812b03          	lw	s6,88(sp)
    145c:	05c12b83          	lw	s7,92(sp)
    1460:	06012c03          	lw	s8,96(sp)
    1464:	06412c83          	lw	s9,100(sp)
    1468:	06812d03          	lw	s10,104(sp)
    146c:	06c12d83          	lw	s11,108(sp)
    1470:	07012e03          	lw	t3,112(sp)
    1474:	07412e83          	lw	t4,116(sp)
    1478:	07812f03          	lw	t5,120(sp)
    147c:	07c12f83          	lw	t6,124(sp)
    1480:	00812103          	lw	sp,8(sp)
    1484:	30200073          	mret

00001488 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1488:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    148c:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1490:	02112e23          	sw	ra,60(sp)
    1494:	02812c23          	sw	s0,56(sp)
    1498:	02912a23          	sw	s1,52(sp)
    149c:	03212823          	sw	s2,48(sp)
    14a0:	03312623          	sw	s3,44(sp)
    14a4:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a8:	7f0000ef          	jal	1c98 <neorv32_uart_available>
    14ac:	0c051463          	bnez	a0,1574 <__neorv32_rte_panic+0xec>
    14b0:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    14b4:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    14bc:	08078e63          	beqz	a5,1558 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14c0:	7d8000ef          	jal	1c98 <neorv32_uart_available>
    14c4:	0c051263          	bnez	a0,1588 <__neorv32_rte_panic+0x100>
    14c8:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14cc:	00b7d713          	srli	a4,a5,0xb
    14d0:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14d4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14d8:	04070263          	beqz	a4,151c <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14dc:	7bc000ef          	jal	1c98 <neorv32_uart_available>
    14e0:	0a051e63          	bnez	a0,159c <__neorv32_rte_panic+0x114>
    14e4:	34202973          	csrr	s2,mcause
  switch (cause) {
    14e8:	00b00793          	li	a5,11
    14ec:	0527fa63          	bgeu	a5,s2,1540 <__neorv32_rte_panic+0xb8>
    14f0:	800007b7          	lui	a5,0x80000
    14f4:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    14f8:	00f907b3          	add	a5,s2,a5
    14fc:	01c00713          	li	a4,28
    1500:	0af76863          	bltu	a4,a5,15b0 <__neorv32_rte_panic+0x128>
    1504:	00002737          	lui	a4,0x2
    1508:	00279793          	slli	a5,a5,0x2
    150c:	71070713          	addi	a4,a4,1808 # 2710 <vww_weights+0x80>
    1510:	00e787b3          	add	a5,a5,a4
    1514:	0007a783          	lw	a5,0(a5)
    1518:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    151c:	77c000ef          	jal	1c98 <neorv32_uart_available>
    1520:	fc0502e3          	beqz	a0,14e4 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1524:	000025b7          	lui	a1,0x2
    1528:	34c58593          	addi	a1,a1,844 # 234c <__fini_array_end+0x11c>
    152c:	fff50537          	lui	a0,0xfff50
    1530:	045000ef          	jal	1d74 <neorv32_uart_puts>
    1534:	34202973          	csrr	s2,mcause
  switch (cause) {
    1538:	00b00793          	li	a5,11
    153c:	fb27eae3          	bltu	a5,s2,14f0 <__neorv32_rte_panic+0x68>
    1540:	00002737          	lui	a4,0x2
    1544:	78470713          	addi	a4,a4,1924 # 2784 <vww_weights+0xf4>
    1548:	00291793          	slli	a5,s2,0x2
    154c:	00e787b3          	add	a5,a5,a4
    1550:	0007a783          	lw	a5,0(a5)
    1554:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1558:	740000ef          	jal	1c98 <neorv32_uart_available>
    155c:	f60506e3          	beqz	a0,14c8 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1560:	000025b7          	lui	a1,0x2
    1564:	34058593          	addi	a1,a1,832 # 2340 <__fini_array_end+0x110>
    1568:	fff50537          	lui	a0,0xfff50
    156c:	009000ef          	jal	1d74 <neorv32_uart_puts>
    1570:	f59ff06f          	j	14c8 <__neorv32_rte_panic+0x40>
    1574:	000025b7          	lui	a1,0x2
    1578:	31c58593          	addi	a1,a1,796 # 231c <__fini_array_end+0xec>
    157c:	fff50537          	lui	a0,0xfff50
    1580:	7f4000ef          	jal	1d74 <neorv32_uart_puts>
    1584:	f2dff06f          	j	14b0 <__neorv32_rte_panic+0x28>
    1588:	000025b7          	lui	a1,0x2
    158c:	33858593          	addi	a1,a1,824 # 2338 <__fini_array_end+0x108>
    1590:	fff50537          	lui	a0,0xfff50
    1594:	7e0000ef          	jal	1d74 <neorv32_uart_puts>
    1598:	f31ff06f          	j	14c8 <__neorv32_rte_panic+0x40>
    159c:	000025b7          	lui	a1,0x2
    15a0:	34858593          	addi	a1,a1,840 # 2348 <__fini_array_end+0x118>
    15a4:	fff50537          	lui	a0,0xfff50
    15a8:	7cc000ef          	jal	1d74 <neorv32_uart_puts>
    15ac:	f39ff06f          	j	14e4 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15b0:	fff50537          	lui	a0,0xfff50
    15b4:	6e4000ef          	jal	1c98 <neorv32_uart_available>
    15b8:	62051a63          	bnez	a0,1bec <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    15bc:	00002437          	lui	s0,0x2
    15c0:	62c40413          	addi	s0,s0,1580 # 262c <__fini_array_end+0x3fc>
    15c4:	00042583          	lw	a1,0(s0)
    15c8:	00442603          	lw	a2,4(s0)
    15cc:	00842683          	lw	a3,8(s0)
    15d0:	00c42703          	lw	a4,12(s0)
    15d4:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15dc:	00b12623          	sw	a1,12(sp)
    15e0:	00c12823          	sw	a2,16(sp)
    15e4:	00d12a23          	sw	a3,20(sp)
    15e8:	00e12c23          	sw	a4,24(sp)
    15ec:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f0:	6a8000ef          	jal	1c98 <neorv32_uart_available>
    15f4:	50051a63          	bnez	a0,1b08 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15f8:	00100993          	li	s3,1
    15fc:	0480006f          	j	1644 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1600:	fff50537          	lui	a0,0xfff50
    1604:	00002437          	lui	s0,0x2
    1608:	690000ef          	jal	1c98 <neorv32_uart_available>
    160c:	62c40413          	addi	s0,s0,1580 # 262c <__fini_array_end+0x3fc>
    1610:	fe0504e3          	beqz	a0,15f8 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1614:	000025b7          	lui	a1,0x2
    1618:	38058593          	addi	a1,a1,896 # 2380 <__fini_array_end+0x150>
    161c:	fff50537          	lui	a0,0xfff50
    1620:	754000ef          	jal	1d74 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1624:	00100993          	li	s3,1
    1628:	01c0006f          	j	1644 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    162c:	fff50537          	lui	a0,0xfff50
    1630:	668000ef          	jal	1c98 <neorv32_uart_available>
    1634:	5e051063          	bnez	a0,1c14 <__neorv32_rte_panic_halt+0x4a8>
    1638:	00002437          	lui	s0,0x2
    163c:	62c40413          	addi	s0,s0,1580 # 262c <__fini_array_end+0x3fc>
  uint32_t fatal = 0;
    1640:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1644:	fff50537          	lui	a0,0xfff50
    1648:	650000ef          	jal	1c98 <neorv32_uart_available>
    164c:	56051263          	bnez	a0,1bb0 <__neorv32_rte_panic_halt+0x444>
    1650:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1654:	00042583          	lw	a1,0(s0)
    1658:	00442603          	lw	a2,4(s0)
    165c:	00842683          	lw	a3,8(s0)
    1660:	00c42703          	lw	a4,12(s0)
    1664:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1668:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    166c:	00b12623          	sw	a1,12(sp)
    1670:	00c12823          	sw	a2,16(sp)
    1674:	00d12a23          	sw	a3,20(sp)
    1678:	00e12c23          	sw	a4,24(sp)
    167c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1680:	618000ef          	jal	1c98 <neorv32_uart_available>
    1684:	4e051063          	bnez	a0,1b64 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1688:	fff50537          	lui	a0,0xfff50
    168c:	60c000ef          	jal	1c98 <neorv32_uart_available>
    1690:	4c051063          	bnez	a0,1b50 <__neorv32_rte_panic_halt+0x3e4>
    1694:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1698:	00042583          	lw	a1,0(s0)
    169c:	00442603          	lw	a2,4(s0)
    16a0:	00842683          	lw	a3,8(s0)
    16a4:	00c42703          	lw	a4,12(s0)
    16a8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16ac:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    16b0:	00b12623          	sw	a1,12(sp)
    16b4:	00c12823          	sw	a2,16(sp)
    16b8:	00d12a23          	sw	a3,20(sp)
    16bc:	00e12c23          	sw	a4,24(sp)
    16c0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16c4:	5d4000ef          	jal	1c98 <neorv32_uart_available>
    16c8:	02051c63          	bnez	a0,1700 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    16cc:	06094c63          	bltz	s2,1744 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    16d0:	08099863          	bnez	s3,1760 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16d4:	fff50537          	lui	a0,0xfff50
    16d8:	5c0000ef          	jal	1c98 <neorv32_uart_available>
    16dc:	0a051263          	bnez	a0,1780 <__neorv32_rte_panic_halt+0x14>
}
    16e0:	03c12083          	lw	ra,60(sp)
    16e4:	03812403          	lw	s0,56(sp)
    16e8:	03412483          	lw	s1,52(sp)
    16ec:	03012903          	lw	s2,48(sp)
    16f0:	02c12983          	lw	s3,44(sp)
    16f4:	02812a03          	lw	s4,40(sp)
    16f8:	04010113          	addi	sp,sp,64
    16fc:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1700:	03000593          	li	a1,48
    1704:	fff50537          	lui	a0,0xfff50
    1708:	658000ef          	jal	1d60 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    170c:	07800593          	li	a1,120
    1710:	fff50537          	lui	a0,0xfff50
    1714:	64c000ef          	jal	1d60 <neorv32_uart_putc>
    1718:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    171c:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1720:	0084d7b3          	srl	a5,s1,s0
    1724:	00f7f793          	andi	a5,a5,15
    1728:	00f107b3          	add	a5,sp,a5
    172c:	00c7c583          	lbu	a1,12(a5)
    1730:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1734:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1738:	628000ef          	jal	1d60 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    173c:	ff4412e3          	bne	s0,s4,1720 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1740:	f80958e3          	bgez	s2,16d0 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1744:	fff50537          	lui	a0,0xfff50
    1748:	550000ef          	jal	1c98 <neorv32_uart_available>
    174c:	48051663          	bnez	a0,1bd8 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1750:	00100793          	li	a5,1
    1754:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1758:	3047b073          	csrc	mie,a5
  if (fatal) {
    175c:	f6098ce3          	beqz	s3,16d4 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1760:	fff50537          	lui	a0,0xfff50
    1764:	534000ef          	jal	1c98 <neorv32_uart_available>
    1768:	44051e63          	bnez	a0,1bc4 <__neorv32_rte_panic_halt+0x458>

0000176c <__neorv32_rte_panic_halt>:
    asm volatile (
    176c:	10500073          	wfi
    1770:	ffdff06f          	j	176c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1774:	fff50537          	lui	a0,0xfff50
    1778:	520000ef          	jal	1c98 <neorv32_uart_available>
    177c:	f60502e3          	beqz	a0,16e0 <__neorv32_rte_panic+0x258>
}
    1780:	03812403          	lw	s0,56(sp)
    1784:	03c12083          	lw	ra,60(sp)
    1788:	03412483          	lw	s1,52(sp)
    178c:	03012903          	lw	s2,48(sp)
    1790:	02c12983          	lw	s3,44(sp)
    1794:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1798:	000025b7          	lui	a1,0x2
    179c:	61058593          	addi	a1,a1,1552 # 2610 <__fini_array_end+0x3e0>
    17a0:	fff50537          	lui	a0,0xfff50
}
    17a4:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    17a8:	5cc0006f          	j	1d74 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17ac:	fff50537          	lui	a0,0xfff50
    17b0:	4e8000ef          	jal	1c98 <neorv32_uart_available>
    17b4:	44051663          	bnez	a0,1c00 <__neorv32_rte_panic_halt+0x494>
    17b8:	00002437          	lui	s0,0x2
    17bc:	62c40413          	addi	s0,s0,1580 # 262c <__fini_array_end+0x3fc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    17c0:	00090993          	mv	s3,s2
    17c4:	e81ff06f          	j	1644 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c8:	fff50537          	lui	a0,0xfff50
    17cc:	4cc000ef          	jal	1c98 <neorv32_uart_available>
    17d0:	e60504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d4:	000025b7          	lui	a1,0x2
    17d8:	3e458593          	addi	a1,a1,996 # 23e4 <__fini_array_end+0x1b4>
    17dc:	fff50537          	lui	a0,0xfff50
    17e0:	594000ef          	jal	1d74 <neorv32_uart_puts>
    17e4:	e55ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e8:	fff50537          	lui	a0,0xfff50
    17ec:	4ac000ef          	jal	1c98 <neorv32_uart_available>
    17f0:	e40504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17f4:	000025b7          	lui	a1,0x2
    17f8:	3b858593          	addi	a1,a1,952 # 23b8 <__fini_array_end+0x188>
    17fc:	fff50537          	lui	a0,0xfff50
    1800:	574000ef          	jal	1d74 <neorv32_uart_puts>
    1804:	e35ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1808:	fff50537          	lui	a0,0xfff50
    180c:	48c000ef          	jal	1c98 <neorv32_uart_available>
    1810:	e20504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1814:	000025b7          	lui	a1,0x2
    1818:	3d058593          	addi	a1,a1,976 # 23d0 <__fini_array_end+0x1a0>
    181c:	fff50537          	lui	a0,0xfff50
    1820:	554000ef          	jal	1d74 <neorv32_uart_puts>
    1824:	e15ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1828:	fff50537          	lui	a0,0xfff50
    182c:	46c000ef          	jal	1c98 <neorv32_uart_available>
    1830:	e00504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1834:	000025b7          	lui	a1,0x2
    1838:	3a058593          	addi	a1,a1,928 # 23a0 <__fini_array_end+0x170>
    183c:	fff50537          	lui	a0,0xfff50
    1840:	534000ef          	jal	1d74 <neorv32_uart_puts>
    1844:	df5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1848:	fff50537          	lui	a0,0xfff50
    184c:	44c000ef          	jal	1c98 <neorv32_uart_available>
    1850:	de0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1854:	000025b7          	lui	a1,0x2
    1858:	41458593          	addi	a1,a1,1044 # 2414 <__fini_array_end+0x1e4>
    185c:	fff50537          	lui	a0,0xfff50
    1860:	514000ef          	jal	1d74 <neorv32_uart_puts>
    1864:	dd5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1868:	fff50537          	lui	a0,0xfff50
    186c:	42c000ef          	jal	1c98 <neorv32_uart_available>
    1870:	dc0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1874:	000025b7          	lui	a1,0x2
    1878:	43458593          	addi	a1,a1,1076 # 2434 <__fini_array_end+0x204>
    187c:	fff50537          	lui	a0,0xfff50
    1880:	4f4000ef          	jal	1d74 <neorv32_uart_puts>
    1884:	db5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1888:	fff50537          	lui	a0,0xfff50
    188c:	40c000ef          	jal	1c98 <neorv32_uart_available>
    1890:	da0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1894:	000025b7          	lui	a1,0x2
    1898:	40058593          	addi	a1,a1,1024 # 2400 <__fini_array_end+0x1d0>
    189c:	fff50537          	lui	a0,0xfff50
    18a0:	4d4000ef          	jal	1d74 <neorv32_uart_puts>
    18a4:	d95ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a8:	fff50537          	lui	a0,0xfff50
    18ac:	3ec000ef          	jal	1c98 <neorv32_uart_available>
    18b0:	d80504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18b4:	000025b7          	lui	a1,0x2
    18b8:	48058593          	addi	a1,a1,1152 # 2480 <__fini_array_end+0x250>
    18bc:	fff50537          	lui	a0,0xfff50
    18c0:	4b4000ef          	jal	1d74 <neorv32_uart_puts>
    18c4:	d75ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c8:	fff50537          	lui	a0,0xfff50
    18cc:	3cc000ef          	jal	1c98 <neorv32_uart_available>
    18d0:	d60504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18d4:	000025b7          	lui	a1,0x2
    18d8:	46c58593          	addi	a1,a1,1132 # 246c <__fini_array_end+0x23c>
    18dc:	fff50537          	lui	a0,0xfff50
    18e0:	494000ef          	jal	1d74 <neorv32_uart_puts>
    18e4:	d55ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e8:	fff50537          	lui	a0,0xfff50
    18ec:	3ac000ef          	jal	1c98 <neorv32_uart_available>
    18f0:	d40504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18f4:	000025b7          	lui	a1,0x2
    18f8:	59458593          	addi	a1,a1,1428 # 2594 <__fini_array_end+0x364>
    18fc:	fff50537          	lui	a0,0xfff50
    1900:	474000ef          	jal	1d74 <neorv32_uart_puts>
    1904:	d35ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1908:	fff50537          	lui	a0,0xfff50
    190c:	38c000ef          	jal	1c98 <neorv32_uart_available>
    1910:	d20504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1914:	000025b7          	lui	a1,0x2
    1918:	4bc58593          	addi	a1,a1,1212 # 24bc <__fini_array_end+0x28c>
    191c:	fff50537          	lui	a0,0xfff50
    1920:	454000ef          	jal	1d74 <neorv32_uart_puts>
    1924:	d15ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1928:	fff50537          	lui	a0,0xfff50
    192c:	36c000ef          	jal	1c98 <neorv32_uart_available>
    1930:	d00504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1934:	000025b7          	lui	a1,0x2
    1938:	58458593          	addi	a1,a1,1412 # 2584 <__fini_array_end+0x354>
    193c:	fff50537          	lui	a0,0xfff50
    1940:	434000ef          	jal	1d74 <neorv32_uart_puts>
    1944:	cf5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1948:	fff50537          	lui	a0,0xfff50
    194c:	34c000ef          	jal	1c98 <neorv32_uart_available>
    1950:	ce0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1954:	000025b7          	lui	a1,0x2
    1958:	4ac58593          	addi	a1,a1,1196 # 24ac <__fini_array_end+0x27c>
    195c:	fff50537          	lui	a0,0xfff50
    1960:	414000ef          	jal	1d74 <neorv32_uart_puts>
    1964:	cd5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1968:	fff50537          	lui	a0,0xfff50
    196c:	32c000ef          	jal	1c98 <neorv32_uart_available>
    1970:	cc0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1974:	000025b7          	lui	a1,0x2
    1978:	49858593          	addi	a1,a1,1176 # 2498 <__fini_array_end+0x268>
    197c:	fff50537          	lui	a0,0xfff50
    1980:	3f4000ef          	jal	1d74 <neorv32_uart_puts>
    1984:	cb5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1988:	fff50537          	lui	a0,0xfff50
    198c:	30c000ef          	jal	1c98 <neorv32_uart_available>
    1990:	ca0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1994:	000025b7          	lui	a1,0x2
    1998:	57058593          	addi	a1,a1,1392 # 2570 <__fini_array_end+0x340>
    199c:	fff50537          	lui	a0,0xfff50
    19a0:	3d4000ef          	jal	1d74 <neorv32_uart_puts>
    19a4:	c95ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19a8:	fff50537          	lui	a0,0xfff50
    19ac:	2ec000ef          	jal	1c98 <neorv32_uart_available>
    19b0:	c80504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19b4:	000025b7          	lui	a1,0x2
    19b8:	56058593          	addi	a1,a1,1376 # 2560 <__fini_array_end+0x330>
    19bc:	fff50537          	lui	a0,0xfff50
    19c0:	3b4000ef          	jal	1d74 <neorv32_uart_puts>
    19c4:	c75ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c8:	fff50537          	lui	a0,0xfff50
    19cc:	2cc000ef          	jal	1c98 <neorv32_uart_available>
    19d0:	c60504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19d4:	000025b7          	lui	a1,0x2
    19d8:	55058593          	addi	a1,a1,1360 # 2550 <__fini_array_end+0x320>
    19dc:	fff50537          	lui	a0,0xfff50
    19e0:	394000ef          	jal	1d74 <neorv32_uart_puts>
    19e4:	c55ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19e8:	fff50537          	lui	a0,0xfff50
    19ec:	2ac000ef          	jal	1c98 <neorv32_uart_available>
    19f0:	c40504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19f4:	000025b7          	lui	a1,0x2
    19f8:	54058593          	addi	a1,a1,1344 # 2540 <__fini_array_end+0x310>
    19fc:	fff50537          	lui	a0,0xfff50
    1a00:	374000ef          	jal	1d74 <neorv32_uart_puts>
    1a04:	c35ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a08:	fff50537          	lui	a0,0xfff50
    1a0c:	28c000ef          	jal	1c98 <neorv32_uart_available>
    1a10:	c20504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a14:	000025b7          	lui	a1,0x2
    1a18:	53058593          	addi	a1,a1,1328 # 2530 <__fini_array_end+0x300>
    1a1c:	fff50537          	lui	a0,0xfff50
    1a20:	354000ef          	jal	1d74 <neorv32_uart_puts>
    1a24:	c15ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a28:	fff50537          	lui	a0,0xfff50
    1a2c:	26c000ef          	jal	1c98 <neorv32_uart_available>
    1a30:	c00504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a34:	000025b7          	lui	a1,0x2
    1a38:	52058593          	addi	a1,a1,1312 # 2520 <__fini_array_end+0x2f0>
    1a3c:	fff50537          	lui	a0,0xfff50
    1a40:	334000ef          	jal	1d74 <neorv32_uart_puts>
    1a44:	bf5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a48:	fff50537          	lui	a0,0xfff50
    1a4c:	24c000ef          	jal	1c98 <neorv32_uart_available>
    1a50:	be0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a54:	000025b7          	lui	a1,0x2
    1a58:	51058593          	addi	a1,a1,1296 # 2510 <__fini_array_end+0x2e0>
    1a5c:	fff50537          	lui	a0,0xfff50
    1a60:	314000ef          	jal	1d74 <neorv32_uart_puts>
    1a64:	bd5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a68:	fff50537          	lui	a0,0xfff50
    1a6c:	22c000ef          	jal	1c98 <neorv32_uart_available>
    1a70:	bc0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a74:	000025b7          	lui	a1,0x2
    1a78:	50058593          	addi	a1,a1,1280 # 2500 <__fini_array_end+0x2d0>
    1a7c:	fff50537          	lui	a0,0xfff50
    1a80:	2f4000ef          	jal	1d74 <neorv32_uart_puts>
    1a84:	bb5ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a88:	fff50537          	lui	a0,0xfff50
    1a8c:	20c000ef          	jal	1c98 <neorv32_uart_available>
    1a90:	ba0504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a94:	000025b7          	lui	a1,0x2
    1a98:	4ec58593          	addi	a1,a1,1260 # 24ec <__fini_array_end+0x2bc>
    1a9c:	fff50537          	lui	a0,0xfff50
    1aa0:	2d4000ef          	jal	1d74 <neorv32_uart_puts>
    1aa4:	b95ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1aa8:	fff50537          	lui	a0,0xfff50
    1aac:	1ec000ef          	jal	1c98 <neorv32_uart_available>
    1ab0:	b80504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ab4:	000025b7          	lui	a1,0x2
    1ab8:	4dc58593          	addi	a1,a1,1244 # 24dc <__fini_array_end+0x2ac>
    1abc:	fff50537          	lui	a0,0xfff50
    1ac0:	2b4000ef          	jal	1d74 <neorv32_uart_puts>
    1ac4:	b75ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ac8:	fff50537          	lui	a0,0xfff50
    1acc:	1cc000ef          	jal	1c98 <neorv32_uart_available>
    1ad0:	b60504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ad4:	000025b7          	lui	a1,0x2
    1ad8:	4cc58593          	addi	a1,a1,1228 # 24cc <__fini_array_end+0x29c>
    1adc:	fff50537          	lui	a0,0xfff50
    1ae0:	294000ef          	jal	1d74 <neorv32_uart_puts>
    1ae4:	b55ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ae8:	fff50537          	lui	a0,0xfff50
    1aec:	1ac000ef          	jal	1c98 <neorv32_uart_available>
    1af0:	b40504e3          	beqz	a0,1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1af4:	000025b7          	lui	a1,0x2
    1af8:	45458593          	addi	a1,a1,1108 # 2454 <__fini_array_end+0x224>
    1afc:	fff50537          	lui	a0,0xfff50
    1b00:	274000ef          	jal	1d74 <neorv32_uart_puts>
    1b04:	b35ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b08:	03000593          	li	a1,48
    1b0c:	fff50537          	lui	a0,0xfff50
    1b10:	250000ef          	jal	1d60 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b14:	07800593          	li	a1,120
    1b18:	fff50537          	lui	a0,0xfff50
    1b1c:	244000ef          	jal	1d60 <neorv32_uart_putc>
    1b20:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1b24:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b28:	009957b3          	srl	a5,s2,s1
    1b2c:	00f7f793          	andi	a5,a5,15
    1b30:	00f107b3          	add	a5,sp,a5
    1b34:	00c7c583          	lbu	a1,12(a5)
    1b38:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b3c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b40:	220000ef          	jal	1d60 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b44:	ff3492e3          	bne	s1,s3,1b28 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b48:	00100993          	li	s3,1
    1b4c:	af9ff06f          	j	1644 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b50:	000025b7          	lui	a1,0x2
    1b54:	5c058593          	addi	a1,a1,1472 # 25c0 <__fini_array_end+0x390>
    1b58:	fff50537          	lui	a0,0xfff50
    1b5c:	218000ef          	jal	1d74 <neorv32_uart_puts>
    1b60:	b35ff06f          	j	1694 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b64:	03000593          	li	a1,48
    1b68:	fff50537          	lui	a0,0xfff50
    1b6c:	03512223          	sw	s5,36(sp)
    1b70:	1f0000ef          	jal	1d60 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b74:	07800593          	li	a1,120
    1b78:	fff50537          	lui	a0,0xfff50
    1b7c:	1e4000ef          	jal	1d60 <neorv32_uart_putc>
    1b80:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1b84:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b88:	009a57b3          	srl	a5,s4,s1
    1b8c:	00f7f793          	andi	a5,a5,15
    1b90:	00f107b3          	add	a5,sp,a5
    1b94:	00c7c583          	lbu	a1,12(a5)
    1b98:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b9c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1ba0:	1c0000ef          	jal	1d60 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1ba4:	ff5492e3          	bne	s1,s5,1b88 <__neorv32_rte_panic_halt+0x41c>
    1ba8:	02412a83          	lw	s5,36(sp)
    1bac:	addff06f          	j	1688 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bb0:	000025b7          	lui	a1,0x2
    1bb4:	5b858593          	addi	a1,a1,1464 # 25b8 <__fini_array_end+0x388>
    1bb8:	fff50537          	lui	a0,0xfff50
    1bbc:	1b8000ef          	jal	1d74 <neorv32_uart_puts>
    1bc0:	a91ff06f          	j	1650 <__neorv32_rte_panic+0x1c8>
    1bc4:	000025b7          	lui	a1,0x2
    1bc8:	5e058593          	addi	a1,a1,1504 # 25e0 <__fini_array_end+0x3b0>
    1bcc:	fff50537          	lui	a0,0xfff50
    1bd0:	1a4000ef          	jal	1d74 <neorv32_uart_puts>
    1bd4:	b99ff06f          	j	176c <__neorv32_rte_panic_halt>
    1bd8:	000025b7          	lui	a1,0x2
    1bdc:	5c858593          	addi	a1,a1,1480 # 25c8 <__fini_array_end+0x398>
    1be0:	fff50537          	lui	a0,0xfff50
    1be4:	190000ef          	jal	1d74 <neorv32_uart_puts>
    1be8:	b69ff06f          	j	1750 <__neorv32_rte_panic+0x2c8>
    1bec:	000025b7          	lui	a1,0x2
    1bf0:	5a458593          	addi	a1,a1,1444 # 25a4 <__fini_array_end+0x374>
    1bf4:	fff50537          	lui	a0,0xfff50
    1bf8:	17c000ef          	jal	1d74 <neorv32_uart_puts>
    1bfc:	9c1ff06f          	j	15bc <__neorv32_rte_panic+0x134>
    1c00:	000025b7          	lui	a1,0x2
    1c04:	35058593          	addi	a1,a1,848 # 2350 <__fini_array_end+0x120>
    1c08:	fff50537          	lui	a0,0xfff50
    1c0c:	168000ef          	jal	1d74 <neorv32_uart_puts>
    1c10:	ba9ff06f          	j	17b8 <__neorv32_rte_panic_halt+0x4c>
    1c14:	000025b7          	lui	a1,0x2
    1c18:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x13c>
    1c1c:	fff50537          	lui	a0,0xfff50
    1c20:	154000ef          	jal	1d74 <neorv32_uart_puts>
    1c24:	a15ff06f          	j	1638 <__neorv32_rte_panic+0x1b0>

00001c28 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c28:	000027b7          	lui	a5,0x2
    1c2c:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x94>
    1c30:	30079073          	csrw	mstatus,a5
    1c34:	00000793          	li	a5,0
    1c38:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1c3c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1c40:	04079063          	bnez	a5,1c80 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c44:	000015b7          	lui	a1,0x1
    1c48:	80000637          	lui	a2,0x80000
    1c4c:	48858593          	addi	a1,a1,1160 # 1488 <__neorv32_rte_panic>
    1c50:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1c54:	00000713          	li	a4,0
    1c58:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c5c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c60:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c64:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c68:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c6c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c70:	00f607b3          	add	a5,a2,a5
    1c74:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1c78:	00170713          	addi	a4,a4,1
    1c7c:	fea710e3          	bne	a4,a0,1c5c <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1c80:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1c84:	000017b7          	lui	a5,0x1
    1c88:	33c78793          	addi	a5,a5,828 # 133c <__neorv32_rte_core>
    1c8c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c90:	30579073          	csrw	mtvec,a5
}
    1c94:	00008067          	ret

00001c98 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1c98:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1c9c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1ca0:	02e50463          	beq	a0,a4,1cc8 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1ca4:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1ca8:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1cac:	00e78463          	beq	a5,a4,1cb4 <neorv32_uart_available+0x1c>
  }
}
    1cb0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1cb4:	fffe07b7          	lui	a5,0xfffe0
    1cb8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1cbc:	020007b7          	lui	a5,0x2000
    1cc0:	00f57533          	and	a0,a0,a5
}
    1cc4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1cc8:	fffe07b7          	lui	a5,0xfffe0
    1ccc:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1cd0:	000207b7          	lui	a5,0x20
    1cd4:	00f57533          	and	a0,a0,a5
    1cd8:	00008067          	ret

00001cdc <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1cdc:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1ce0:	fffe07b7          	lui	a5,0xfffe0
    1ce4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1ce8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1cec:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1cf0:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1cf4:	3ff00593          	li	a1,1023
    1cf8:	00f5ea63          	bltu	a1,a5,1d0c <neorv32_uart_setup+0x30>
    1cfc:	0300006f          	j	1d2c <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1d00:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1d04:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1d08:	00f5fe63          	bgeu	a1,a5,1d24 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1d0c:	ffe68713          	addi	a4,a3,-2
    1d10:	ffd77713          	andi	a4,a4,-3
    1d14:	fe0706e3          	beqz	a4,1d00 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1d18:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1d1c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1d20:	fef5e6e3          	bltu	a1,a5,1d0c <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1d24:	00369693          	slli	a3,a3,0x3
    1d28:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d2c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d30:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d34:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d38:	3ff7f793          	andi	a5,a5,1023
    1d3c:	00d66633          	or	a2,a2,a3
    1d40:	00679793          	slli	a5,a5,0x6
    1d44:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d48:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1d4c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d50:	00d50463          	beq	a0,a3,1d58 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d54:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1d58:	00e52023          	sw	a4,0(a0)
}
    1d5c:	00008067          	ret

00001d60 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d60:	00052783          	lw	a5,0(a0)
    1d64:	00c79713          	slli	a4,a5,0xc
    1d68:	fe075ce3          	bgez	a4,1d60 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d6c:	00b52223          	sw	a1,4(a0)
}
    1d70:	00008067          	ret

00001d74 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1d74:	0005c683          	lbu	a3,0(a1)
    1d78:	02068863          	beqz	a3,1da8 <neorv32_uart_puts+0x34>
    1d7c:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d80:	00d00813          	li	a6,13
    if (c == '\n') {
    1d84:	00a00593          	li	a1,10
    1d88:	02b68263          	beq	a3,a1,1dac <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d8c:	00052783          	lw	a5,0(a0)
    1d90:	00c79713          	slli	a4,a5,0xc
    1d94:	fe075ce3          	bgez	a4,1d8c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d98:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1d9c:	00064683          	lbu	a3,0(a2)
    1da0:	00160613          	addi	a2,a2,1
    1da4:	fe0692e3          	bnez	a3,1d88 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1da8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dac:	00052783          	lw	a5,0(a0)
    1db0:	00c79713          	slli	a4,a5,0xc
    1db4:	fe075ce3          	bgez	a4,1dac <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db8:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dbc:	fd1ff06f          	j	1d8c <neorv32_uart_puts+0x18>

00001dc0 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1dc0:	fa010113          	addi	sp,sp,-96
    1dc4:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1dc8:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1dcc:	00012e23          	sw	zero,28(sp)
    1dd0:	02012023          	sw	zero,32(sp)
    1dd4:	02012223          	sw	zero,36(sp)
    1dd8:	02012423          	sw	zero,40(sp)
    1ddc:	02012623          	sw	zero,44(sp)
    1de0:	02012823          	sw	zero,48(sp)
    1de4:	02012a23          	sw	zero,52(sp)
    1de8:	02012c23          	sw	zero,56(sp)
    1dec:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1df0:	0a070e63          	beqz	a4,1eac <neorv32_uart_vprintf+0xec>
    1df4:	05212823          	sw	s2,80(sp)
    1df8:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1dfc:	00003937          	lui	s2,0x3
      switch (c) {
    1e00:	000029b7          	lui	s3,0x2
    1e04:	04812c23          	sw	s0,88(sp)
    1e08:	04912a23          	sw	s1,84(sp)
    1e0c:	05412423          	sw	s4,72(sp)
    1e10:	00060813          	mv	a6,a2
    1e14:	05512223          	sw	s5,68(sp)
    1e18:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1e1c:	80d90913          	addi	s2,s2,-2035 # 280d <_ctype_+0x1>
      switch (c) {
    1e20:	7b498993          	addi	s3,s3,1972 # 27b4 <vww_weights+0x124>
  while ((c = *format++)) {
    1e24:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1e28:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1e2c:	00a00a13          	li	s4,10
    if (c == '%') {
    1e30:	0c971063          	bne	a4,s1,1ef0 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1e34:	0015c783          	lbu	a5,1(a1)
    1e38:	00100693          	li	a3,1
    1e3c:	00258a93          	addi	s5,a1,2
    1e40:	01278733          	add	a4,a5,s2
    1e44:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1e48:	00377713          	andi	a4,a4,3
    1e4c:	0cd70063          	beq	a4,a3,1f0c <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1e50:	02978063          	beq	a5,s1,1e70 <neorv32_uart_vprintf+0xb0>
    1e54:	f9d78713          	addi	a4,a5,-99
    1e58:	01500693          	li	a3,21
    1e5c:	04e6ee63          	bltu	a3,a4,1eb8 <neorv32_uart_vprintf+0xf8>
    1e60:	00271713          	slli	a4,a4,0x2
    1e64:	01370733          	add	a4,a4,s3
    1e68:	00072703          	lw	a4,0(a4)
    1e6c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e70:	00042783          	lw	a5,0(s0)
    1e74:	00c79713          	slli	a4,a5,0xc
    1e78:	fe075ce3          	bgez	a4,1e70 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e7c:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1e80:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e84:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1e88:	0005c703          	lbu	a4,0(a1)
    1e8c:	00158613          	addi	a2,a1,1
    1e90:	fa0710e3          	bnez	a4,1e30 <neorv32_uart_vprintf+0x70>
    1e94:	05812403          	lw	s0,88(sp)
    1e98:	05412483          	lw	s1,84(sp)
    1e9c:	05012903          	lw	s2,80(sp)
    1ea0:	04c12983          	lw	s3,76(sp)
    1ea4:	04812a03          	lw	s4,72(sp)
    1ea8:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1eac:	05c12083          	lw	ra,92(sp)
    1eb0:	06010113          	addi	sp,sp,96
    1eb4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1eb8:	00042703          	lw	a4,0(s0)
    1ebc:	00c71693          	slli	a3,a4,0xc
    1ec0:	fe06dce3          	bgez	a3,1eb8 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ec4:	02500713          	li	a4,37
    1ec8:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ecc:	00042703          	lw	a4,0(s0)
    1ed0:	00c71693          	slli	a3,a4,0xc
    1ed4:	fe06dce3          	bgez	a3,1ecc <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ed8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1edc:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1ee0:	0005c703          	lbu	a4,0(a1)
    1ee4:	00158613          	addi	a2,a1,1
    1ee8:	fa0706e3          	beqz	a4,1e94 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1eec:	f49704e3          	beq	a4,s1,1e34 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1ef0:	25470263          	beq	a4,s4,2134 <__neorv32_ram_size+0x134>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef4:	00042783          	lw	a5,0(s0)
    1ef8:	00c79693          	slli	a3,a5,0xc
    1efc:	fe06dce3          	bgez	a3,1ef4 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f00:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1f04:	00060593          	mv	a1,a2
    1f08:	fd9ff06f          	j	1ee0 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1f0c:	02078793          	addi	a5,a5,32
      switch (c) {
    1f10:	0ff7f793          	zext.b	a5,a5
    1f14:	f3dff06f          	j	1e50 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f18:	00082583          	lw	a1,0(a6) # 80000000 <output_axi>
    1f1c:	00480893          	addi	a7,a6,4
    1f20:	01000613          	li	a2,16
    1f24:	01c10513          	addi	a0,sp,28
    1f28:	01112623          	sw	a7,12(sp)
    1f2c:	b44ff0ef          	jal	1270 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1f30:	01c10513          	addi	a0,sp,28
    1f34:	270000ef          	jal	21a4 <strlen>
          while (i--) { // add leading zeros
    1f38:	00800793          	li	a5,8
    1f3c:	00c12883          	lw	a7,12(sp)
    1f40:	02f50663          	beq	a0,a5,1f6c <neorv32_uart_vprintf+0x1ac>
    1f44:	00700693          	li	a3,7
    1f48:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f4c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1f50:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f54:	00042783          	lw	a5,0(s0)
    1f58:	00c79713          	slli	a4,a5,0xc
    1f5c:	fe075ce3          	bgez	a4,1f54 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f60:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1f64:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1f68:	fec696e3          	bne	a3,a2,1f54 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1f6c:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f70:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f74:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1f78:	f60684e3          	beqz	a3,1ee0 <neorv32_uart_vprintf+0x120>
    1f7c:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1f80:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f84:	00d00513          	li	a0,13
    if (c == '\n') {
    1f88:	02b68663          	beq	a3,a1,1fb4 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f8c:	00042783          	lw	a5,0(s0)
    1f90:	00c79713          	slli	a4,a5,0xc
    1f94:	fe075ce3          	bgez	a4,1f8c <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1f98:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f9c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1fa0:	fff64683          	lbu	a3,-1(a2)
    1fa4:	fe0692e3          	bnez	a3,1f88 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1fa8:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1fac:	000a8593          	mv	a1,s5
    1fb0:	f31ff06f          	j	1ee0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fb4:	00042783          	lw	a5,0(s0)
    1fb8:	00c79713          	slli	a4,a5,0xc
    1fbc:	fe075ce3          	bgez	a4,1fb4 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fc0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fc4:	fc9ff06f          	j	1f8c <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1fc8:	00082583          	lw	a1,0(a6)
    1fcc:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1fd0:	1605ce63          	bltz	a1,214c <__neorv32_ram_size+0x14c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1fd4:	00a00613          	li	a2,10
    1fd8:	01c10513          	addi	a0,sp,28
    1fdc:	01112623          	sw	a7,12(sp)
    1fe0:	a90ff0ef          	jal	1270 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1fe4:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1fe8:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1fec:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1ff0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1ff4:	ee0686e3          	beqz	a3,1ee0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1ff8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1ffc:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2000:	00d00513          	li	a0,13
    if (c == '\n') {
    2004:	02b68263          	beq	a3,a1,2028 <__neorv32_ram_size+0x28>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2008:	00042783          	lw	a5,0(s0)
    200c:	00c79713          	slli	a4,a5,0xc
    2010:	fe075ce3          	bgez	a4,2008 <__neorv32_ram_size+0x8>
  while ((c = *s++)) {
    2014:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2018:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    201c:	fff64683          	lbu	a3,-1(a2)
    2020:	f80684e3          	beqz	a3,1fa8 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2024:	feb692e3          	bne	a3,a1,2008 <__neorv32_ram_size+0x8>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2028:	00042783          	lw	a5,0(s0)
    202c:	00c79713          	slli	a4,a5,0xc
    2030:	fe075ce3          	bgez	a4,2028 <__neorv32_ram_size+0x28>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2034:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2038:	fd1ff06f          	j	2008 <__neorv32_ram_size+0x8>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    203c:	00082683          	lw	a3,0(a6)
    2040:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2044:	00042783          	lw	a5,0(s0)
    2048:	00c79713          	slli	a4,a5,0xc
    204c:	fe075ce3          	bgez	a4,2044 <__neorv32_ram_size+0x44>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2050:	0ff6f793          	zext.b	a5,a3
    2054:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2058:	000a8593          	mv	a1,s5
          break;
    205c:	e85ff06f          	j	1ee0 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2060:	00082583          	lw	a1,0(a6)
    2064:	00480893          	addi	a7,a6,4
    2068:	00a00613          	li	a2,10
    206c:	01c10513          	addi	a0,sp,28
    2070:	01112623          	sw	a7,12(sp)
    2074:	9fcff0ef          	jal	1270 <neorv32_aux_itoa>
    2078:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    207c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2080:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2084:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2088:	e4068ce3          	beqz	a3,1ee0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    208c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2090:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2094:	00d00513          	li	a0,13
    if (c == '\n') {
    2098:	02b68263          	beq	a3,a1,20bc <__neorv32_ram_size+0xbc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    209c:	00042783          	lw	a5,0(s0)
    20a0:	00c79713          	slli	a4,a5,0xc
    20a4:	fe075ce3          	bgez	a4,209c <__neorv32_ram_size+0x9c>
  while ((c = *s++)) {
    20a8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20ac:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20b0:	fff64683          	lbu	a3,-1(a2)
    20b4:	ee068ae3          	beqz	a3,1fa8 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    20b8:	feb692e3          	bne	a3,a1,209c <__neorv32_ram_size+0x9c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20bc:	00042783          	lw	a5,0(s0)
    20c0:	00c79713          	slli	a4,a5,0xc
    20c4:	fe075ce3          	bgez	a4,20bc <__neorv32_ram_size+0xbc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20c8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20cc:	fd1ff06f          	j	209c <__neorv32_ram_size+0x9c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    20d0:	00082783          	lw	a5,0(a6)
    20d4:	00480513          	addi	a0,a6,4
    20d8:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    20dc:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    20e0:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    20e4:	de068ee3          	beqz	a3,1ee0 <neorv32_uart_vprintf+0x120>
    20e8:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    20ec:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20f0:	00d00813          	li	a6,13
    if (c == '\n') {
    20f4:	02b68663          	beq	a3,a1,2120 <__neorv32_ram_size+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20f8:	00042783          	lw	a5,0(s0)
    20fc:	00c79713          	slli	a4,a5,0xc
    2100:	fe075ce3          	bgez	a4,20f8 <__neorv32_ram_size+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2104:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2108:	00064683          	lbu	a3,0(a2)
    210c:	00160613          	addi	a2,a2,1
    2110:	fe0692e3          	bnez	a3,20f4 <__neorv32_ram_size+0xf4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2114:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2118:	000a8593          	mv	a1,s5
    211c:	dc5ff06f          	j	1ee0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2120:	00042783          	lw	a5,0(s0)
    2124:	00c79713          	slli	a4,a5,0xc
    2128:	fe075ce3          	bgez	a4,2120 <__neorv32_ram_size+0x120>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    212c:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2130:	fc9ff06f          	j	20f8 <__neorv32_ram_size+0xf8>
    2134:	00042783          	lw	a5,0(s0)
    2138:	00c79693          	slli	a3,a5,0xc
    213c:	fe06dce3          	bgez	a3,2134 <__neorv32_ram_size+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2140:	00d00793          	li	a5,13
    2144:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2148:	dadff06f          	j	1ef4 <neorv32_uart_vprintf+0x134>
            n = -n;
    214c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2150:	00042783          	lw	a5,0(s0)
    2154:	00c79713          	slli	a4,a5,0xc
    2158:	fe075ce3          	bgez	a4,2150 <__neorv32_ram_size+0x150>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    215c:	02d00793          	li	a5,45
    2160:	00f42223          	sw	a5,4(s0)
    2164:	e71ff06f          	j	1fd4 <neorv32_uart_vprintf+0x214>

00002168 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2168:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    216c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2170:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2174:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2178:	00112e23          	sw	ra,28(sp)
    217c:	02d12623          	sw	a3,44(sp)
    2180:	02e12823          	sw	a4,48(sp)
    2184:	02f12a23          	sw	a5,52(sp)
    2188:	03012c23          	sw	a6,56(sp)
    218c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2190:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2194:	c2dff0ef          	jal	1dc0 <neorv32_uart_vprintf>
  va_end(args);
}
    2198:	01c12083          	lw	ra,28(sp)
    219c:	04010113          	addi	sp,sp,64
    21a0:	00008067          	ret

000021a4 <strlen>:
    21a4:	00357793          	andi	a5,a0,3
    21a8:	00050713          	mv	a4,a0
    21ac:	04079c63          	bnez	a5,2204 <strlen+0x60>
    21b0:	7f7f86b7          	lui	a3,0x7f7f8
    21b4:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    21b8:	fff00593          	li	a1,-1
    21bc:	00072603          	lw	a2,0(a4)
    21c0:	00470713          	addi	a4,a4,4
    21c4:	00d677b3          	and	a5,a2,a3
    21c8:	00d787b3          	add	a5,a5,a3
    21cc:	00c7e7b3          	or	a5,a5,a2
    21d0:	00d7e7b3          	or	a5,a5,a3
    21d4:	feb784e3          	beq	a5,a1,21bc <strlen+0x18>
    21d8:	ffc74683          	lbu	a3,-4(a4)
    21dc:	40a707b3          	sub	a5,a4,a0
    21e0:	04068463          	beqz	a3,2228 <strlen+0x84>
    21e4:	ffd74683          	lbu	a3,-3(a4)
    21e8:	02068c63          	beqz	a3,2220 <strlen+0x7c>
    21ec:	ffe74503          	lbu	a0,-2(a4)
    21f0:	00a03533          	snez	a0,a0
    21f4:	00f50533          	add	a0,a0,a5
    21f8:	ffe50513          	addi	a0,a0,-2
    21fc:	00008067          	ret
    2200:	fa0688e3          	beqz	a3,21b0 <strlen+0xc>
    2204:	00074783          	lbu	a5,0(a4)
    2208:	00170713          	addi	a4,a4,1
    220c:	00377693          	andi	a3,a4,3
    2210:	fe0798e3          	bnez	a5,2200 <strlen+0x5c>
    2214:	40a70733          	sub	a4,a4,a0
    2218:	fff70513          	addi	a0,a4,-1
    221c:	00008067          	ret
    2220:	ffd78513          	addi	a0,a5,-3
    2224:	00008067          	ret
    2228:	ffc78513          	addi	a0,a5,-4
    222c:	00008067          	ret
