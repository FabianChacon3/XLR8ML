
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x9c>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	8e038393          	addi	t2,t2,-1824 # 2914 <__crt0_copy_data_src_begin>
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
     124:	10840413          	addi	s0,s0,264 # 2228 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	10048493          	addi	s1,s1,256 # 2228 <__fini_array_end>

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
     184:	0a840413          	addi	s0,s0,168 # 2228 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	0a048493          	addi	s1,s1,160 # 2228 <__fini_array_end>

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
     28c:	63850593          	addi	a1,a0,1592 # 2638 <vww_shift>
     290:	64860613          	addi	a2,a2,1608 # 2648 <vww_multiplier>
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
     2a8:	68868d93          	addi	s11,a3,1672 # 2688 <vww_weights>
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
     72c:	90870713          	addi	a4,a4,-1784 # 2908 <weight_bank_first>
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
     928:	68878693          	addi	a3,a5,1672 # 2688 <vww_weights>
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
     950:	63878e93          	addi	t4,a5,1592 # 2638 <vww_shift>
     954:	000027b7          	lui	a5,0x2
     958:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     95c:	64878e13          	addi	t3,a5,1608 # 2648 <vww_multiplier>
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
     b38:	0e8010ef          	jal	1c20 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     b3c:	000055b7          	lui	a1,0x5
     b40:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     b44:	00000613          	li	a2,0
     b48:	fff50537          	lui	a0,0xfff50
     b4c:	188010ef          	jal	1cd4 <neorv32_uart_setup>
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
     b5c:	90c7a783          	lw	a5,-1780(a5) # 290c <configured_active_pixels>
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     b60:	ffff56b7          	lui	a3,0xffff5
     b64:	ffffe437          	lui	s0,0xffffe
    const uint32_t active_pixels = configured_active_pixels;
     b68:	00f12c23          	sw	a5,24(sp)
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
     ba8:	ada40e13          	addi	t3,s0,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     bac:	02d7ac23          	sw	a3,56(a5)
     bb0:	c5640413          	addi	s0,s0,-938
    uint32_t refills = 0;
    uint32_t refill_cycles = 0;
#else
    const uint32_t active_pixels = PIXELS_PER_BLOCK;
#endif
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;
     bb4:	01812683          	lw	a3,24(sp)
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     bb8:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     bbc:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     bc0:	b5848493          	addi	s1,s1,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     bc4:	cf338393          	addi	t2,t2,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     bc8:	cc628293          	addi	t0,t0,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     bcc:	05ef8f93          	addi	t6,t6,94 # 605e <__neorv32_rom_size+0x205e>
     bd0:	eedf0f13          	addi	t5,t5,-275 # 6eed <__neorv32_rom_size+0x2eed>
     bd4:	12ee8e93          	addi	t4,t4,302 # 512e <__neorv32_rom_size+0x112e>
     bd8:	3c930313          	addi	t1,t1,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     bdc:	c7088893          	addi	a7,a7,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     be0:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     be4:	ab458593          	addi	a1,a1,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     be8:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     bec:	0087a223          	sw	s0,4(a5)
     bf0:	01c7ae23          	sw	t3,28(a5)
     bf4:	0307a423          	sw	a6,40(a5)
     bf8:	02e7ae23          	sw	a4,60(a5)
     bfc:	0097a023          	sw	s1,0(a5)
     c00:	0077a423          	sw	t2,8(a5)
     c04:	0057a623          	sw	t0,12(a5)
     c08:	01f7a823          	sw	t6,16(a5)
     c0c:	01e7aa23          	sw	t5,20(a5)
     c10:	01d7ac23          	sw	t4,24(a5)
     c14:	0267a023          	sw	t1,32(a5)
     c18:	0317a223          	sw	a7,36(a5)
     c1c:	02a7a623          	sw	a0,44(a5)
     c20:	02b7a823          	sw	a1,48(a5)
     c24:	02c7aa23          	sw	a2,52(a5)
    uint32_t axi_hash = FNV_OFFSET;
     c28:	811ca7b7          	lui	a5,0x811ca
     c2c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
     c30:	02f12023          	sw	a5,32(sp)
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;
     c34:	00469693          	slli	a3,a3,0x4
     c38:	02d12c23          	sw	a3,56(sp)
    const uint32_t reuse_interval = configured_weight_reuse;
     c3c:	000039b7          	lui	s3,0x3
    uint32_t sw_hash = FNV_OFFSET;
     c40:	02012683          	lw	a3,32(sp)
    const uint32_t reuse_interval = configured_weight_reuse;
     c44:	9109a983          	lw	s3,-1776(s3) # 2910 <configured_weight_reuse>
    struct timing axi = {.min = UINT32_MAX};
     c48:	fff00793          	li	a5,-1
     c4c:	04f12c23          	sw	a5,88(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c50:	001967b7          	lui	a5,0x196
    uint32_t sw_hash = FNV_OFFSET;
     c54:	04d12823          	sw	a3,80(sp)
     c58:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    struct timing empty = {.min = UINT32_MAX};
     c5c:	fff00693          	li	a3,-1
    const uint32_t reuse_interval = configured_weight_reuse;
     c60:	05312e23          	sw	s3,92(sp)
    struct timing empty = {.min = UINT32_MAX};
     c64:	02d12623          	sw	a3,44(sp)
    struct timing sw = {.min = UINT32_MAX};
     c68:	02d12e23          	sw	a3,60(sp)
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     c6c:	7feb3837          	lui	a6,0x7feb3
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c70:	00f12a23          	sw	a5,20(sp)
    const uint32_t active_outputs = active_pixels * OUTPUT_CHANNELS;
     c74:	06012823          	sw	zero,112(sp)
    struct timing axi = {.min = UINT32_MAX};
     c78:	02012a23          	sw	zero,52(sp)
    struct timing sw = {.min = UINT32_MAX};
     c7c:	04012223          	sw	zero,68(sp)
    struct timing empty = {.min = UINT32_MAX};
     c80:	02012823          	sw	zero,48(sp)
     c84:	8a018d93          	addi	s11,gp,-1888 # 800000a0 <corrected_bias>
            state *= UINT32_C(0x7feb352d);
     c88:	52d80813          	addi	a6,a6,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
    struct timing sw = {.min = UINT32_MAX};
     c8c:	02012423          	sw	zero,40(sp)
    uint32_t refill_cycles = 0;
     c90:	04012023          	sw	zero,64(sp)
    uint32_t refills = 0;
     c94:	04012423          	sw	zero,72(sp)
    int8_t first_axi = 0;
     c98:	06012a23          	sw	zero,116(sp)
    int8_t first_sw = 0;
     c9c:	06012c23          	sw	zero,120(sp)
    uint32_t first_mismatch = 0;
     ca0:	06012e23          	sw	zero,124(sp)
    uint32_t mismatches = 0;
     ca4:	00012e23          	sw	zero,28(sp)
    uint32_t total_polls = 0;
     ca8:	04012623          	sw	zero,76(sp)
    struct timing empty = {.min = UINT32_MAX};
     cac:	02012223          	sw	zero,36(sp)
    struct timing axi = {.min = UINT32_MAX};
     cb0:	04012a23          	sw	zero,84(sp)
     cb4:	00000e13          	li	t3,0
     cb8:	00000413          	li	s0,0

    for (; block < VWW_BLOCKS; ++block) {
#ifdef VWW_WEIGHT_REUSE
        const bool reload_weights = blocks_until_refill == 0;
     cbc:	032cc7b7          	lui	a5,0x32cc
     cc0:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     cc4:	02fe07b3          	mul	a5,t3,a5
     cc8:	3c6ef737          	lui	a4,0x3c6ef
     ccc:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     cd0:	002e1693          	slli	a3,t3,0x2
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
     cf4:	00143493          	seqz	s1,s0
     cf8:	06d12023          	sw	a3,96(sp)
     cfc:	00068393          	mv	t2,a3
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
     d20:	06912223          	sw	s1,100(sp)
     d24:	07c12423          	sw	t3,104(sp)
     d28:	06812623          	sw	s0,108(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d2c:	01412683          	lw	a3,20(sp)
     d30:	01a78f33          	add	t5,a5,s10
     d34:	019788b3          	add	a7,a5,s9
     d38:	00d78fb3          	add	t6,a5,a3
     d3c:	01878533          	add	a0,a5,s8
     d40:	017785b3          	add	a1,a5,s7
     d44:	01678633          	add	a2,a5,s6
     d48:	015786b3          	add	a3,a5,s5
            state ^= state >> 16;
     d4c:	0107d313          	srli	t1,a5,0x10
     d50:	010fde93          	srli	t4,t6,0x10
     d54:	010f5e13          	srli	t3,t5,0x10
     d58:	0108da13          	srli	s4,a7,0x10
     d5c:	01055993          	srli	s3,a0,0x10
     d60:	0105d493          	srli	s1,a1,0x10
     d64:	01065413          	srli	s0,a2,0x10
     d68:	0106d293          	srli	t0,a3,0x10
     d6c:	00f34333          	xor	t1,t1,a5
     d70:	01feceb3          	xor	t4,t4,t6
     d74:	01ee4e33          	xor	t3,t3,t5
     d78:	011a48b3          	xor	a7,s4,a7
     d7c:	00a9c533          	xor	a0,s3,a0
     d80:	00b4c5b3          	xor	a1,s1,a1
     d84:	00c44633          	xor	a2,s0,a2
     d88:	00d2c6b3          	xor	a3,t0,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     d8c:	2c038463          	beqz	t2,1054 <main+0x554>
            state *= UINT32_C(0x7feb352d);
     d90:	03030f33          	mul	t5,t1,a6
     d94:	030e8eb3          	mul	t4,t4,a6
            state ^= state >> 15;
     d98:	00ff5313          	srli	t1,t5,0xf
     d9c:	01e34333          	xor	t1,t1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     da0:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     da4:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     da8:	030e0f33          	mul	t5,t3,a6
            state ^= state >> 15;
     dac:	00fede13          	srli	t3,t4,0xf
     db0:	01de4eb3          	xor	t4,t3,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     db4:	018ede93          	srli	t4,t4,0x18
            input[row * 8U + channel] = pixel == 0U
     db8:	f80e8e93          	addi	t4,t4,-128
            state *= UINT32_C(0x7feb352d);
     dbc:	030888b3          	mul	a7,a7,a6
            state ^= state >> 15;
     dc0:	00ff5e13          	srli	t3,t5,0xf
     dc4:	01ee4e33          	xor	t3,t3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dc8:	018e5e13          	srli	t3,t3,0x18
            input[row * 8U + channel] = pixel == 0U
     dcc:	f80e0e13          	addi	t3,t3,-128
            state *= UINT32_C(0x7feb352d);
     dd0:	03050f33          	mul	t5,a0,a6
            state ^= state >> 15;
     dd4:	00f8d513          	srli	a0,a7,0xf
     dd8:	011548b3          	xor	a7,a0,a7
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ddc:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     de0:	f8088513          	addi	a0,a7,-128
            state *= UINT32_C(0x7feb352d);
     de4:	030585b3          	mul	a1,a1,a6
            state ^= state >> 15;
     de8:	00ff5893          	srli	a7,t5,0xf
     dec:	01e8c8b3          	xor	a7,a7,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     df0:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     df4:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     df8:	03060fb3          	mul	t6,a2,a6
            state ^= state >> 15;
     dfc:	00f5d613          	srli	a2,a1,0xf
     e00:	00b645b3          	xor	a1,a2,a1
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e04:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     e08:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     e0c:	03068f33          	mul	t5,a3,a6
            state ^= state >> 15;
     e10:	00ffd613          	srli	a2,t6,0xf
     e14:	01f64633          	xor	a2,a2,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e18:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     e1c:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     e20:	00ff5693          	srli	a3,t5,0xf
     e24:	01e6c6b3          	xor	a3,a3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e28:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     e2c:	f8068693          	addi	a3,a3,-128
     e30:	00670023          	sb	t1,0(a4)
     e34:	01d700a3          	sb	t4,1(a4)
     e38:	01c70123          	sb	t3,2(a4)
     e3c:	00a701a3          	sb	a0,3(a4)
     e40:	01170223          	sb	a7,4(a4)
     e44:	00b702a3          	sb	a1,5(a4)
     e48:	00c70323          	sb	a2,6(a4)
     e4c:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     e50:	00870713          	addi	a4,a4,8
     e54:	00138393          	addi	t2,t2,1
     e58:	012787b3          	add	a5,a5,s2
     e5c:	eced98e3          	bne	s11,a4,d2c <main+0x22c>
    __asm__ volatile ("" ::: "memory");
     e60:	06412483          	lw	s1,100(sp)
     e64:	06c12403          	lw	s0,108(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     e68:	4ac000ef          	jal	1314 <neorv32_cpu_get_cycle>
     e6c:	00050a93          	mv	s5,a0
     e70:	00058c13          	mv	s8,a1
     e74:	4a0000ef          	jal	1314 <neorv32_cpu_get_cycle>
     e78:	00050993          	mv	s3,a0
     e7c:	00058913          	mv	s2,a1
     e80:	494000ef          	jal	1314 <neorv32_cpu_get_cycle>
     e84:	00050b13          	mv	s6,a0
     e88:	00058d13          	mv	s10,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     e8c:	01812503          	lw	a0,24(sp)
     e90:	a35ff0ef          	jal	8c4 <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     e94:	480000ef          	jal	1314 <neorv32_cpu_get_cycle>
     e98:	00050a13          	mv	s4,a0
     e9c:	06b12223          	sw	a1,100(sp)
     ea0:	474000ef          	jal	1314 <neorv32_cpu_get_cycle>
     ea4:	00050b93          	mv	s7,a0
     ea8:	00058c93          	mv	s9,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     eac:	01812503          	lw	a0,24(sp)
     eb0:	00048593          	mv	a1,s1
     eb4:	b0cff0ef          	jal	1c0 <layer_axi.constprop.0>
     eb8:	00050493          	mv	s1,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     ebc:	458000ef          	jal	1314 <neorv32_cpu_get_cycle>
        const uint64_t axi_cycles = read_cycles() - axi_start;

        if (polls == 0U) {
     ec0:	7feb3837          	lui	a6,0x7feb3
     ec4:	06812e03          	lw	t3,104(sp)
     ec8:	52d80813          	addi	a6,a6,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
     ecc:	36048e63          	beqz	s1,1248 <main+0x748>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ed0:	06412783          	lw	a5,100(sp)
     ed4:	416a0b33          	sub	s6,s4,s6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     ed8:	41750bb3          	sub	s7,a0,s7
     edc:	419586b3          	sub	a3,a1,s9
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ee0:	016a38b3          	sltu	a7,s4,s6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     ee4:	01753533          	sltu	a0,a0,s7
        const uint64_t empty_cycles = read_cycles() - empty_start;
     ee8:	41598ab3          	sub	s5,s3,s5
        const uint64_t sw_cycles = read_cycles() - sw_start;
     eec:	41a787b3          	sub	a5,a5,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     ef0:	0159b633          	sltu	a2,s3,s5
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ef4:	411787b3          	sub	a5,a5,a7
        const uint64_t empty_cycles = read_cycles() - empty_start;
     ef8:	41890733          	sub	a4,s2,s8
        const uint64_t axi_cycles = read_cycles() - axi_start;
     efc:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     f00:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     f04:	000b0593          	mv	a1,s6
     f08:	00078613          	mv	a2,a5
     f0c:	16f6f663          	bgeu	a3,a5,1078 <main+0x578>
     f10:	000b8593          	mv	a1,s7
     f14:	00068613          	mv	a2,a3
     f18:	16c77663          	bgeu	a4,a2,1084 <main+0x584>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f1c:	00eae633          	or	a2,s5,a4
     f20:	16060663          	beqz	a2,108c <main+0x58c>
     f24:	02412603          	lw	a2,36(sp)
     f28:	fff64613          	not	a2,a2
     f2c:	16071063          	bnez	a4,108c <main+0x58c>
     f30:	15566e63          	bltu	a2,s5,108c <main+0x58c>
    timing->total += cycles;
     f34:	02412703          	lw	a4,36(sp)
     f38:	01570733          	add	a4,a4,s5
     f3c:	02e12223          	sw	a4,36(sp)
    if (cycles < timing->min) {
     f40:	02c12703          	lw	a4,44(sp)
     f44:	28eae663          	bltu	s5,a4,11d0 <main+0x6d0>
    if (cycles > timing->max) {
     f48:	03012703          	lw	a4,48(sp)
     f4c:	27576e63          	bltu	a4,s5,11c8 <main+0x6c8>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f50:	00fb6733          	or	a4,s6,a5
     f54:	12070c63          	beqz	a4,108c <main+0x58c>
     f58:	02812703          	lw	a4,40(sp)
     f5c:	fff74713          	not	a4,a4
     f60:	12079663          	bnez	a5,108c <main+0x58c>
     f64:	13676463          	bltu	a4,s6,108c <main+0x58c>
    timing->total += cycles;
     f68:	02812783          	lw	a5,40(sp)
     f6c:	016787b3          	add	a5,a5,s6
     f70:	02f12423          	sw	a5,40(sp)
    if (cycles < timing->min) {
     f74:	03c12783          	lw	a5,60(sp)
     f78:	00fb7463          	bgeu	s6,a5,f80 <main+0x480>
     f7c:	03612e23          	sw	s6,60(sp)
    if (cycles > timing->max) {
     f80:	04412783          	lw	a5,68(sp)
     f84:	0167f463          	bgeu	a5,s6,f8c <main+0x48c>
     f88:	05612223          	sw	s6,68(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f8c:	00dbe7b3          	or	a5,s7,a3
     f90:	0e078e63          	beqz	a5,108c <main+0x58c>
     f94:	03412783          	lw	a5,52(sp)
     f98:	fff7c793          	not	a5,a5
     f9c:	0e069863          	bnez	a3,108c <main+0x58c>
     fa0:	0f77e663          	bltu	a5,s7,108c <main+0x58c>
    timing->total += cycles;
     fa4:	03412783          	lw	a5,52(sp)
     fa8:	017787b3          	add	a5,a5,s7
     fac:	02f12a23          	sw	a5,52(sp)
    if (cycles < timing->min) {
     fb0:	05812783          	lw	a5,88(sp)
     fb4:	28fbe663          	bltu	s7,a5,1240 <main+0x740>
    if (cycles > timing->max) {
     fb8:	05412783          	lw	a5,84(sp)
     fbc:	2777ec63          	bltu	a5,s7,1234 <main+0x734>
            !record_timing(&axi, axi_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
            break;
        }
#ifdef VWW_WEIGHT_REUSE
        if (reload_weights) {
     fc0:	24040a63          	beqz	s0,1214 <main+0x714>
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
     fc4:	04c12783          	lw	a5,76(sp)
     fc8:	03812f83          	lw	t6,56(sp)
     fcc:	01c12e83          	lw	t4,28(sp)
     fd0:	02012703          	lw	a4,32(sp)
     fd4:	05012683          	lw	a3,80(sp)
     fd8:	009787b3          	add	a5,a5,s1
        for (uint32_t i = 0; i < active_outputs; ++i) {
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     fdc:	80000337          	lui	t1,0x80000
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     fe0:	800008b7          	lui	a7,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     fe4:	01000537          	lui	a0,0x1000
        total_polls += polls;
     fe8:	04f12623          	sw	a5,76(sp)
        --blocks_until_refill;
     fec:	fff40413          	addi	s0,s0,-1
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     ff0:	04030313          	addi	t1,t1,64 # 80000040 <output_sw>
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     ff4:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     ff8:	00088893          	mv	a7,a7
        for (uint32_t i = 0; i < active_outputs; ++i) {
     ffc:	00000793          	li	a5,0
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    1000:	00678633          	add	a2,a5,t1
            axi_hash = hash_byte(axi_hash, output_axi[i]);
    1004:	011785b3          	add	a1,a5,a7
        for (uint32_t i = 0; i < active_outputs; ++i) {
    1008:	1df7f863          	bgeu	a5,t6,11d8 <main+0x6d8>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    100c:	00060603          	lb	a2,0(a2)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
    1010:	00058583          	lb	a1,0(a1)
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1014:	0ff67f13          	zext.b	t5,a2
    1018:	00df46b3          	xor	a3,t5,a3
    101c:	0ff5ff13          	zext.b	t5,a1
    1020:	00ef4733          	xor	a4,t5,a4
    1024:	02a686b3          	mul	a3,a3,a0
    1028:	02a70733          	mul	a4,a4,a0
            if (output_sw[i] != output_axi[i]) {
    102c:	02b60063          	beq	a2,a1,104c <main+0x54c>
                if (mismatches == 0U) {
    1030:	000e9c63          	bnez	t4,1048 <main+0x548>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
    1034:	06c12c23          	sw	a2,120(sp)
                    first_mismatch = block * active_outputs + i;
    1038:	07012603          	lw	a2,112(sp)
                    first_axi = output_axi[i];
    103c:	06b12a23          	sw	a1,116(sp)
                    first_mismatch = block * active_outputs + i;
    1040:	00f60633          	add	a2,a2,a5
    1044:	06c12e23          	sw	a2,124(sp)
                }
                ++mismatches;
    1048:	001e8e93          	addi	t4,t4,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
    104c:	00178793          	addi	a5,a5,1
    1050:	fb1ff06f          	j	1000 <main+0x500>
            input[row * 8U + channel] = pixel == 0U
    1054:	f8000313          	li	t1,-128
    1058:	00030e93          	mv	t4,t1
    105c:	00030e13          	mv	t3,t1
    1060:	00030513          	mv	a0,t1
    1064:	00030893          	mv	a7,t1
    1068:	00030593          	mv	a1,t1
    106c:	00030613          	mv	a2,t1
    1070:	00030693          	mv	a3,t1
    1074:	dbdff06f          	j	e30 <main+0x330>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1078:	ead790e3          	bne	a5,a3,f18 <main+0x418>
    107c:	e96bfee3          	bgeu	s7,s6,f18 <main+0x418>
    1080:	e91ff06f          	j	f10 <main+0x410>
    1084:	00e61463          	bne	a2,a4,108c <main+0x58c>
    1088:	e8baeae3          	bltu	s5,a1,f1c <main+0x41c>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    108c:	000025b7          	lui	a1,0x2
    1090:	24058593          	addi	a1,a1,576 # 2240 <__fini_array_end+0x18>
    1094:	000e0613          	mv	a2,t3
    1098:	fff50537          	lui	a0,0xfff50
    109c:	000e0913          	mv	s2,t3
            break;
    10a0:	00100413          	li	s0,1
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    10a4:	0bc010ef          	jal	2160 <neorv32_uart_printf>
            }
        }
    }

    if (mismatches != 0U) {
    10a8:	01c12783          	lw	a5,28(sp)
    10ac:	0e079e63          	bnez	a5,11a8 <main+0x6a8>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    10b0:	03812783          	lw	a5,56(sp)
    10b4:	06012883          	lw	a7,96(sp)
    10b8:	03412803          	lw	a6,52(sp)
    10bc:	032786b3          	mul	a3,a5,s2
    10c0:	04c12783          	lw	a5,76(sp)
    10c4:	01c12703          	lw	a4,28(sp)
    10c8:	000025b7          	lui	a1,0x2
    10cc:	00f12423          	sw	a5,8(sp)
    10d0:	02012783          	lw	a5,32(sp)
    10d4:	00090613          	mv	a2,s2
    10d8:	27c58593          	addi	a1,a1,636 # 227c <__fini_array_end+0x54>
    10dc:	00f12223          	sw	a5,4(sp)
    10e0:	05012783          	lw	a5,80(sp)
    10e4:	fff50537          	lui	a0,0xfff50
    10e8:	00f12023          	sw	a5,0(sp)
    10ec:	02812783          	lw	a5,40(sp)
    10f0:	070010ef          	jal	2160 <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    10f4:	05412783          	lw	a5,84(sp)
    10f8:	05812703          	lw	a4,88(sp)
    10fc:	04412683          	lw	a3,68(sp)
    1100:	03c12603          	lw	a2,60(sp)
    1104:	000025b7          	lui	a1,0x2
    1108:	2a458593          	addi	a1,a1,676 # 22a4 <__fini_array_end+0x7c>
    110c:	fff50537          	lui	a0,0xfff50
    1110:	050010ef          	jal	2160 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    1114:	03012703          	lw	a4,48(sp)
    1118:	02c12683          	lw	a3,44(sp)
    111c:	02412603          	lw	a2,36(sp)
    1120:	000025b7          	lui	a1,0x2
    1124:	2c058593          	addi	a1,a1,704 # 22c0 <__fini_array_end+0x98>
    1128:	fff50537          	lui	a0,0xfff50
    112c:	034010ef          	jal	2160 <neorv32_uart_printf>
                         phase_cycles.requantize);
    neorv32_uart0_printf("VWW_PHASE_EMPTY,%u,%u,%u,%u\n", phase_windows, phase_empty.total,
                         phase_empty.min, phase_empty.max);
#endif
#ifdef VWW_WEIGHT_REUSE
    neorv32_uart0_printf("VWW_RESIDENT_B,%u,%u,%u,%u\n", reuse_interval, active_pixels,
    1130:	04012783          	lw	a5,64(sp)
    1134:	04812703          	lw	a4,72(sp)
    1138:	01812683          	lw	a3,24(sp)
    113c:	05c12603          	lw	a2,92(sp)
    1140:	000025b7          	lui	a1,0x2
    1144:	2d458593          	addi	a1,a1,724 # 22d4 <__fini_array_end+0xac>
    1148:	fff50537          	lui	a0,0xfff50
    114c:	014010ef          	jal	2160 <neorv32_uart_printf>
                         refills, refill_cycles);
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
    1150:	000025b7          	lui	a1,0x2
    1154:	2f058593          	addi	a1,a1,752 # 22f0 <__fini_array_end+0xc8>
    1158:	fff50537          	lui	a0,0xfff50
    115c:	411000ef          	jal	1d6c <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    1160:	80000537          	lui	a0,0x80000
    1164:	1c4000ef          	jal	1328 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
}
    1168:	0bc12083          	lw	ra,188(sp)
    116c:	00040513          	mv	a0,s0
    1170:	0b812403          	lw	s0,184(sp)
    1174:	0b412483          	lw	s1,180(sp)
    1178:	0b012903          	lw	s2,176(sp)
    117c:	0ac12983          	lw	s3,172(sp)
    1180:	0a812a03          	lw	s4,168(sp)
    1184:	0a412a83          	lw	s5,164(sp)
    1188:	0a012b03          	lw	s6,160(sp)
    118c:	09c12b83          	lw	s7,156(sp)
    1190:	09812c03          	lw	s8,152(sp)
    1194:	09412c83          	lw	s9,148(sp)
    1198:	09012d03          	lw	s10,144(sp)
    119c:	08c12d83          	lw	s11,140(sp)
    11a0:	0c010113          	addi	sp,sp,192
    11a4:	00008067          	ret
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    11a8:	07412703          	lw	a4,116(sp)
    11ac:	07812683          	lw	a3,120(sp)
    11b0:	07c12603          	lw	a2,124(sp)
    11b4:	000025b7          	lui	a1,0x2
    11b8:	25c58593          	addi	a1,a1,604 # 225c <__fini_array_end+0x34>
    11bc:	fff50537          	lui	a0,0xfff50
    11c0:	7a1000ef          	jal	2160 <neorv32_uart_printf>
    11c4:	eedff06f          	j	10b0 <main+0x5b0>
    if (cycles > timing->max) {
    11c8:	03512823          	sw	s5,48(sp)
    11cc:	d85ff06f          	j	f50 <main+0x450>
    if (cycles < timing->min) {
    11d0:	03512623          	sw	s5,44(sp)
    11d4:	d75ff06f          	j	f48 <main+0x448>
    for (; block < VWW_BLOCKS; ++block) {
    11d8:	02e12023          	sw	a4,32(sp)
    11dc:	04d12823          	sw	a3,80(sp)
    11e0:	07012703          	lw	a4,112(sp)
    11e4:	03812683          	lw	a3,56(sp)
    11e8:	01d12e23          	sw	t4,28(sp)
    11ec:	001e0e13          	addi	t3,t3,1
    11f0:	00d70733          	add	a4,a4,a3
    11f4:	00400793          	li	a5,4
    11f8:	06e12823          	sw	a4,112(sp)
    11fc:	acfe10e3          	bne	t3,a5,cbc <main+0x1bc>
    return block != VWW_BLOCKS || mismatches != 0U;
    1200:	01000793          	li	a5,16
    1204:	000e0913          	mv	s2,t3
    1208:	01d03433          	snez	s0,t4
    120c:	06f12023          	sw	a5,96(sp)
    1210:	e99ff06f          	j	10a8 <main+0x5a8>
            ++refills;
    1214:	04812783          	lw	a5,72(sp)
            blocks_until_refill = reuse_interval;
    1218:	05c12403          	lw	s0,92(sp)
            ++refills;
    121c:	00178793          	addi	a5,a5,1
    1220:	04f12423          	sw	a5,72(sp)
            refill_cycles += (uint32_t)axi_cycles;
    1224:	04012783          	lw	a5,64(sp)
    1228:	017787b3          	add	a5,a5,s7
    122c:	04f12023          	sw	a5,64(sp)
            blocks_until_refill = reuse_interval;
    1230:	d95ff06f          	j	fc4 <main+0x4c4>
    if (cycles > timing->max) {
    1234:	05712a23          	sw	s7,84(sp)
        if (reload_weights) {
    1238:	fc040ee3          	beqz	s0,1214 <main+0x714>
    123c:	d89ff06f          	j	fc4 <main+0x4c4>
    if (cycles < timing->min) {
    1240:	05712c23          	sw	s7,88(sp)
    1244:	d75ff06f          	j	fb8 <main+0x4b8>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1248:	000025b7          	lui	a1,0x2
    124c:	22858593          	addi	a1,a1,552 # 2228 <__fini_array_end>
    1250:	000e0613          	mv	a2,t3
    1254:	fff50537          	lui	a0,0xfff50
    1258:	000e0913          	mv	s2,t3
            break;
    125c:	00100413          	li	s0,1
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1260:	701000ef          	jal	2160 <neorv32_uart_printf>
            break;
    1264:	e45ff06f          	j	10a8 <main+0x5a8>

00001268 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1268:	000027b7          	lui	a5,0x2
    126c:	30078793          	addi	a5,a5,768 # 2300 <__fini_array_end+0xd8>
    1270:	0047a683          	lw	a3,4(a5)
    1274:	0087a703          	lw	a4,8(a5)
    1278:	0007a803          	lw	a6,0(a5)
    127c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1280:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1284:	00d12823          	sw	a3,16(sp)
    1288:	00e12a23          	sw	a4,20(sp)
    128c:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1290:	00012e23          	sw	zero,28(sp)
    1294:	02012023          	sw	zero,32(sp)
    1298:	02012223          	sw	zero,36(sp)
    129c:	02012423          	sw	zero,40(sp)
    12a0:	02012623          	sw	zero,44(sp)
    12a4:	02012823          	sw	zero,48(sp)
    12a8:	02012a23          	sw	zero,52(sp)
    12ac:	02012c23          	sw	zero,56(sp)
    12b0:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    12b4:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    12b8:	ffe60693          	addi	a3,a2,-2
    12bc:	00e00793          	li	a5,14
    12c0:	03f10713          	addi	a4,sp,63
    12c4:	04d7e263          	bltu	a5,a3,1308 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    12c8:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    12cc:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    12d0:	00058693          	mv	a3,a1
    num /= base;
    12d4:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    12d8:	00f107b3          	add	a5,sp,a5
    12dc:	00c7c783          	lbu	a5,12(a5)
    12e0:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    12e4:	fec6f2e3          	bgeu	a3,a2,12c8 <neorv32_aux_itoa+0x60>
    12e8:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    12ec:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    12f0:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    12f4:	00070663          	beqz	a4,1300 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    12f8:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    12fc:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1300:	04010713          	addi	a4,sp,64
    1304:	fef714e3          	bne	a4,a5,12ec <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1308:	00050023          	sb	zero,0(a0)
}
    130c:	04010113          	addi	sp,sp,64
    1310:	00008067          	ret

00001314 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1314:	c80027f3          	rdcycleh	a5
    1318:	c0002573          	rdcycle	a0
    131c:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    1320:	fef59ae3          	bne	a1,a5,1314 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    1324:	00008067          	ret

00001328 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1328:	fffc07b7          	lui	a5,0xfffc0
    132c:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    1330:	00008067          	ret

00001334 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1334:	34011073          	csrw	mscratch,sp
    1338:	f8010113          	addi	sp,sp,-128
    133c:	00112223          	sw	ra,4(sp)
    1340:	340110f3          	csrrw	ra,mscratch,sp
    1344:	00112423          	sw	ra,8(sp)
    1348:	00312623          	sw	gp,12(sp)
    134c:	00412823          	sw	tp,16(sp)
    1350:	00512a23          	sw	t0,20(sp)
    1354:	00612c23          	sw	t1,24(sp)
    1358:	00712e23          	sw	t2,28(sp)
    135c:	02812023          	sw	s0,32(sp)
    1360:	02912223          	sw	s1,36(sp)
    1364:	02a12423          	sw	a0,40(sp)
    1368:	02b12623          	sw	a1,44(sp)
    136c:	02c12823          	sw	a2,48(sp)
    1370:	02d12a23          	sw	a3,52(sp)
    1374:	02e12c23          	sw	a4,56(sp)
    1378:	02f12e23          	sw	a5,60(sp)
    137c:	05012023          	sw	a6,64(sp)
    1380:	05112223          	sw	a7,68(sp)
    1384:	05212423          	sw	s2,72(sp)
    1388:	05312623          	sw	s3,76(sp)
    138c:	05412823          	sw	s4,80(sp)
    1390:	05512a23          	sw	s5,84(sp)
    1394:	05612c23          	sw	s6,88(sp)
    1398:	05712e23          	sw	s7,92(sp)
    139c:	07812023          	sw	s8,96(sp)
    13a0:	07912223          	sw	s9,100(sp)
    13a4:	07a12423          	sw	s10,104(sp)
    13a8:	07b12623          	sw	s11,108(sp)
    13ac:	07c12823          	sw	t3,112(sp)
    13b0:	07d12a23          	sw	t4,116(sp)
    13b4:	07e12c23          	sw	t5,120(sp)
    13b8:	07f12e23          	sw	t6,124(sp)
    13bc:	34202573          	csrr	a0,mcause
    13c0:	01855593          	srli	a1,a0,0x18
    13c4:	01f57613          	andi	a2,a0,31
    13c8:	00261613          	slli	a2,a2,0x2
    13cc:	00b60633          	add	a2,a2,a1
    13d0:	7ffff517          	auipc	a0,0x7ffff
    13d4:	d1050513          	addi	a0,a0,-752 # 800000e0 <__neorv32_rte_vector_lut>
    13d8:	00a60633          	add	a2,a2,a0
    13dc:	00062603          	lw	a2,0(a2)
    13e0:	000600e7          	jalr	a2
    13e4:	34202573          	csrr	a0,mcause
    13e8:	00054c63          	bltz	a0,1400 <__neorv32_rte_core+0xcc>
    13ec:	00100593          	li	a1,1
    13f0:	00b50863          	beq	a0,a1,1400 <__neorv32_rte_core+0xcc>
    13f4:	341025f3          	csrr	a1,mepc
    13f8:	00458513          	addi	a0,a1,4
    13fc:	34151073          	csrw	mepc,a0
    1400:	00412083          	lw	ra,4(sp)
    1404:	00c12183          	lw	gp,12(sp)
    1408:	01012203          	lw	tp,16(sp)
    140c:	01412283          	lw	t0,20(sp)
    1410:	01812303          	lw	t1,24(sp)
    1414:	01c12383          	lw	t2,28(sp)
    1418:	02012403          	lw	s0,32(sp)
    141c:	02412483          	lw	s1,36(sp)
    1420:	02812503          	lw	a0,40(sp)
    1424:	02c12583          	lw	a1,44(sp)
    1428:	03012603          	lw	a2,48(sp)
    142c:	03412683          	lw	a3,52(sp)
    1430:	03812703          	lw	a4,56(sp)
    1434:	03c12783          	lw	a5,60(sp)
    1438:	04012803          	lw	a6,64(sp)
    143c:	04412883          	lw	a7,68(sp)
    1440:	04812903          	lw	s2,72(sp)
    1444:	04c12983          	lw	s3,76(sp)
    1448:	05012a03          	lw	s4,80(sp)
    144c:	05412a83          	lw	s5,84(sp)
    1450:	05812b03          	lw	s6,88(sp)
    1454:	05c12b83          	lw	s7,92(sp)
    1458:	06012c03          	lw	s8,96(sp)
    145c:	06412c83          	lw	s9,100(sp)
    1460:	06812d03          	lw	s10,104(sp)
    1464:	06c12d83          	lw	s11,108(sp)
    1468:	07012e03          	lw	t3,112(sp)
    146c:	07412e83          	lw	t4,116(sp)
    1470:	07812f03          	lw	t5,120(sp)
    1474:	07c12f83          	lw	t6,124(sp)
    1478:	00812103          	lw	sp,8(sp)
    147c:	30200073          	mret

00001480 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1480:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1484:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1488:	02112e23          	sw	ra,60(sp)
    148c:	02812c23          	sw	s0,56(sp)
    1490:	02912a23          	sw	s1,52(sp)
    1494:	03212823          	sw	s2,48(sp)
    1498:	03312623          	sw	s3,44(sp)
    149c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a0:	7f0000ef          	jal	1c90 <neorv32_uart_available>
    14a4:	0c051463          	bnez	a0,156c <__neorv32_rte_panic+0xec>
    14a8:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    14ac:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b0:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    14b4:	08078e63          	beqz	a5,1550 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b8:	7d8000ef          	jal	1c90 <neorv32_uart_available>
    14bc:	0c051263          	bnez	a0,1580 <__neorv32_rte_panic+0x100>
    14c0:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14c4:	00b7d713          	srli	a4,a5,0xb
    14c8:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14cc:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14d0:	04070263          	beqz	a4,1514 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14d4:	7bc000ef          	jal	1c90 <neorv32_uart_available>
    14d8:	0a051e63          	bnez	a0,1594 <__neorv32_rte_panic+0x114>
    14dc:	34202973          	csrr	s2,mcause
  switch (cause) {
    14e0:	00b00793          	li	a5,11
    14e4:	0527fa63          	bgeu	a5,s2,1538 <__neorv32_rte_panic+0xb8>
    14e8:	800007b7          	lui	a5,0x80000
    14ec:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    14f0:	00f907b3          	add	a5,s2,a5
    14f4:	01c00713          	li	a4,28
    14f8:	0af76863          	bltu	a4,a5,15a8 <__neorv32_rte_panic+0x128>
    14fc:	00002737          	lui	a4,0x2
    1500:	00279793          	slli	a5,a5,0x2
    1504:	70870713          	addi	a4,a4,1800 # 2708 <vww_weights+0x80>
    1508:	00e787b3          	add	a5,a5,a4
    150c:	0007a783          	lw	a5,0(a5)
    1510:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1514:	77c000ef          	jal	1c90 <neorv32_uart_available>
    1518:	fc0502e3          	beqz	a0,14dc <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    151c:	000025b7          	lui	a1,0x2
    1520:	34458593          	addi	a1,a1,836 # 2344 <__fini_array_end+0x11c>
    1524:	fff50537          	lui	a0,0xfff50
    1528:	045000ef          	jal	1d6c <neorv32_uart_puts>
    152c:	34202973          	csrr	s2,mcause
  switch (cause) {
    1530:	00b00793          	li	a5,11
    1534:	fb27eae3          	bltu	a5,s2,14e8 <__neorv32_rte_panic+0x68>
    1538:	00002737          	lui	a4,0x2
    153c:	77c70713          	addi	a4,a4,1916 # 277c <vww_weights+0xf4>
    1540:	00291793          	slli	a5,s2,0x2
    1544:	00e787b3          	add	a5,a5,a4
    1548:	0007a783          	lw	a5,0(a5)
    154c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1550:	740000ef          	jal	1c90 <neorv32_uart_available>
    1554:	f60506e3          	beqz	a0,14c0 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1558:	000025b7          	lui	a1,0x2
    155c:	33858593          	addi	a1,a1,824 # 2338 <__fini_array_end+0x110>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	009000ef          	jal	1d6c <neorv32_uart_puts>
    1568:	f59ff06f          	j	14c0 <__neorv32_rte_panic+0x40>
    156c:	000025b7          	lui	a1,0x2
    1570:	31458593          	addi	a1,a1,788 # 2314 <__fini_array_end+0xec>
    1574:	fff50537          	lui	a0,0xfff50
    1578:	7f4000ef          	jal	1d6c <neorv32_uart_puts>
    157c:	f2dff06f          	j	14a8 <__neorv32_rte_panic+0x28>
    1580:	000025b7          	lui	a1,0x2
    1584:	33058593          	addi	a1,a1,816 # 2330 <__fini_array_end+0x108>
    1588:	fff50537          	lui	a0,0xfff50
    158c:	7e0000ef          	jal	1d6c <neorv32_uart_puts>
    1590:	f31ff06f          	j	14c0 <__neorv32_rte_panic+0x40>
    1594:	000025b7          	lui	a1,0x2
    1598:	34058593          	addi	a1,a1,832 # 2340 <__fini_array_end+0x118>
    159c:	fff50537          	lui	a0,0xfff50
    15a0:	7cc000ef          	jal	1d6c <neorv32_uart_puts>
    15a4:	f39ff06f          	j	14dc <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a8:	fff50537          	lui	a0,0xfff50
    15ac:	6e4000ef          	jal	1c90 <neorv32_uart_available>
    15b0:	62051a63          	bnez	a0,1be4 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    15b4:	00002437          	lui	s0,0x2
    15b8:	62440413          	addi	s0,s0,1572 # 2624 <__fini_array_end+0x3fc>
    15bc:	00042583          	lw	a1,0(s0)
    15c0:	00442603          	lw	a2,4(s0)
    15c4:	00842683          	lw	a3,8(s0)
    15c8:	00c42703          	lw	a4,12(s0)
    15cc:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15d4:	00b12623          	sw	a1,12(sp)
    15d8:	00c12823          	sw	a2,16(sp)
    15dc:	00d12a23          	sw	a3,20(sp)
    15e0:	00e12c23          	sw	a4,24(sp)
    15e4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e8:	6a8000ef          	jal	1c90 <neorv32_uart_available>
    15ec:	50051a63          	bnez	a0,1b00 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15f0:	00100993          	li	s3,1
    15f4:	0480006f          	j	163c <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f8:	fff50537          	lui	a0,0xfff50
    15fc:	00002437          	lui	s0,0x2
    1600:	690000ef          	jal	1c90 <neorv32_uart_available>
    1604:	62440413          	addi	s0,s0,1572 # 2624 <__fini_array_end+0x3fc>
    1608:	fe0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    160c:	000025b7          	lui	a1,0x2
    1610:	37858593          	addi	a1,a1,888 # 2378 <__fini_array_end+0x150>
    1614:	fff50537          	lui	a0,0xfff50
    1618:	754000ef          	jal	1d6c <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    161c:	00100993          	li	s3,1
    1620:	01c0006f          	j	163c <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1624:	fff50537          	lui	a0,0xfff50
    1628:	668000ef          	jal	1c90 <neorv32_uart_available>
    162c:	5e051063          	bnez	a0,1c0c <__neorv32_rte_panic_halt+0x4a8>
    1630:	00002437          	lui	s0,0x2
    1634:	62440413          	addi	s0,s0,1572 # 2624 <__fini_array_end+0x3fc>
  uint32_t fatal = 0;
    1638:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    163c:	fff50537          	lui	a0,0xfff50
    1640:	650000ef          	jal	1c90 <neorv32_uart_available>
    1644:	56051263          	bnez	a0,1ba8 <__neorv32_rte_panic_halt+0x444>
    1648:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    164c:	00042583          	lw	a1,0(s0)
    1650:	00442603          	lw	a2,4(s0)
    1654:	00842683          	lw	a3,8(s0)
    1658:	00c42703          	lw	a4,12(s0)
    165c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1660:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1664:	00b12623          	sw	a1,12(sp)
    1668:	00c12823          	sw	a2,16(sp)
    166c:	00d12a23          	sw	a3,20(sp)
    1670:	00e12c23          	sw	a4,24(sp)
    1674:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1678:	618000ef          	jal	1c90 <neorv32_uart_available>
    167c:	4e051063          	bnez	a0,1b5c <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1680:	fff50537          	lui	a0,0xfff50
    1684:	60c000ef          	jal	1c90 <neorv32_uart_available>
    1688:	4c051063          	bnez	a0,1b48 <__neorv32_rte_panic_halt+0x3e4>
    168c:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1690:	00042583          	lw	a1,0(s0)
    1694:	00442603          	lw	a2,4(s0)
    1698:	00842683          	lw	a3,8(s0)
    169c:	00c42703          	lw	a4,12(s0)
    16a0:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a4:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    16a8:	00b12623          	sw	a1,12(sp)
    16ac:	00c12823          	sw	a2,16(sp)
    16b0:	00d12a23          	sw	a3,20(sp)
    16b4:	00e12c23          	sw	a4,24(sp)
    16b8:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16bc:	5d4000ef          	jal	1c90 <neorv32_uart_available>
    16c0:	02051c63          	bnez	a0,16f8 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    16c4:	06094c63          	bltz	s2,173c <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    16c8:	08099863          	bnez	s3,1758 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16cc:	fff50537          	lui	a0,0xfff50
    16d0:	5c0000ef          	jal	1c90 <neorv32_uart_available>
    16d4:	0a051263          	bnez	a0,1778 <__neorv32_rte_panic_halt+0x14>
}
    16d8:	03c12083          	lw	ra,60(sp)
    16dc:	03812403          	lw	s0,56(sp)
    16e0:	03412483          	lw	s1,52(sp)
    16e4:	03012903          	lw	s2,48(sp)
    16e8:	02c12983          	lw	s3,44(sp)
    16ec:	02812a03          	lw	s4,40(sp)
    16f0:	04010113          	addi	sp,sp,64
    16f4:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    16f8:	03000593          	li	a1,48
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	658000ef          	jal	1d58 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1704:	07800593          	li	a1,120
    1708:	fff50537          	lui	a0,0xfff50
    170c:	64c000ef          	jal	1d58 <neorv32_uart_putc>
    1710:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1714:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1718:	0084d7b3          	srl	a5,s1,s0
    171c:	00f7f793          	andi	a5,a5,15
    1720:	00f107b3          	add	a5,sp,a5
    1724:	00c7c583          	lbu	a1,12(a5)
    1728:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    172c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1730:	628000ef          	jal	1d58 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1734:	ff4412e3          	bne	s0,s4,1718 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1738:	f80958e3          	bgez	s2,16c8 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    173c:	fff50537          	lui	a0,0xfff50
    1740:	550000ef          	jal	1c90 <neorv32_uart_available>
    1744:	48051663          	bnez	a0,1bd0 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1748:	00100793          	li	a5,1
    174c:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1750:	3047b073          	csrc	mie,a5
  if (fatal) {
    1754:	f6098ce3          	beqz	s3,16cc <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1758:	fff50537          	lui	a0,0xfff50
    175c:	534000ef          	jal	1c90 <neorv32_uart_available>
    1760:	44051e63          	bnez	a0,1bbc <__neorv32_rte_panic_halt+0x458>

00001764 <__neorv32_rte_panic_halt>:
    asm volatile (
    1764:	10500073          	wfi
    1768:	ffdff06f          	j	1764 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    176c:	fff50537          	lui	a0,0xfff50
    1770:	520000ef          	jal	1c90 <neorv32_uart_available>
    1774:	f60502e3          	beqz	a0,16d8 <__neorv32_rte_panic+0x258>
}
    1778:	03812403          	lw	s0,56(sp)
    177c:	03c12083          	lw	ra,60(sp)
    1780:	03412483          	lw	s1,52(sp)
    1784:	03012903          	lw	s2,48(sp)
    1788:	02c12983          	lw	s3,44(sp)
    178c:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1790:	000025b7          	lui	a1,0x2
    1794:	60858593          	addi	a1,a1,1544 # 2608 <__fini_array_end+0x3e0>
    1798:	fff50537          	lui	a0,0xfff50
}
    179c:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    17a0:	5cc0006f          	j	1d6c <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a4:	fff50537          	lui	a0,0xfff50
    17a8:	4e8000ef          	jal	1c90 <neorv32_uart_available>
    17ac:	44051663          	bnez	a0,1bf8 <__neorv32_rte_panic_halt+0x494>
    17b0:	00002437          	lui	s0,0x2
    17b4:	62440413          	addi	s0,s0,1572 # 2624 <__fini_array_end+0x3fc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    17b8:	00090993          	mv	s3,s2
    17bc:	e81ff06f          	j	163c <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c0:	fff50537          	lui	a0,0xfff50
    17c4:	4cc000ef          	jal	1c90 <neorv32_uart_available>
    17c8:	e60504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17cc:	000025b7          	lui	a1,0x2
    17d0:	3dc58593          	addi	a1,a1,988 # 23dc <__fini_array_end+0x1b4>
    17d4:	fff50537          	lui	a0,0xfff50
    17d8:	594000ef          	jal	1d6c <neorv32_uart_puts>
    17dc:	e55ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e0:	fff50537          	lui	a0,0xfff50
    17e4:	4ac000ef          	jal	1c90 <neorv32_uart_available>
    17e8:	e40504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17ec:	000025b7          	lui	a1,0x2
    17f0:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x188>
    17f4:	fff50537          	lui	a0,0xfff50
    17f8:	574000ef          	jal	1d6c <neorv32_uart_puts>
    17fc:	e35ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1800:	fff50537          	lui	a0,0xfff50
    1804:	48c000ef          	jal	1c90 <neorv32_uart_available>
    1808:	e20504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    180c:	000025b7          	lui	a1,0x2
    1810:	3c858593          	addi	a1,a1,968 # 23c8 <__fini_array_end+0x1a0>
    1814:	fff50537          	lui	a0,0xfff50
    1818:	554000ef          	jal	1d6c <neorv32_uart_puts>
    181c:	e15ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1820:	fff50537          	lui	a0,0xfff50
    1824:	46c000ef          	jal	1c90 <neorv32_uart_available>
    1828:	e00504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    182c:	000025b7          	lui	a1,0x2
    1830:	39858593          	addi	a1,a1,920 # 2398 <__fini_array_end+0x170>
    1834:	fff50537          	lui	a0,0xfff50
    1838:	534000ef          	jal	1d6c <neorv32_uart_puts>
    183c:	df5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1840:	fff50537          	lui	a0,0xfff50
    1844:	44c000ef          	jal	1c90 <neorv32_uart_available>
    1848:	de0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    184c:	000025b7          	lui	a1,0x2
    1850:	40c58593          	addi	a1,a1,1036 # 240c <__fini_array_end+0x1e4>
    1854:	fff50537          	lui	a0,0xfff50
    1858:	514000ef          	jal	1d6c <neorv32_uart_puts>
    185c:	dd5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1860:	fff50537          	lui	a0,0xfff50
    1864:	42c000ef          	jal	1c90 <neorv32_uart_available>
    1868:	dc0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    186c:	000025b7          	lui	a1,0x2
    1870:	42c58593          	addi	a1,a1,1068 # 242c <__fini_array_end+0x204>
    1874:	fff50537          	lui	a0,0xfff50
    1878:	4f4000ef          	jal	1d6c <neorv32_uart_puts>
    187c:	db5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1880:	fff50537          	lui	a0,0xfff50
    1884:	40c000ef          	jal	1c90 <neorv32_uart_available>
    1888:	da0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    188c:	000025b7          	lui	a1,0x2
    1890:	3f858593          	addi	a1,a1,1016 # 23f8 <__fini_array_end+0x1d0>
    1894:	fff50537          	lui	a0,0xfff50
    1898:	4d4000ef          	jal	1d6c <neorv32_uart_puts>
    189c:	d95ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a0:	fff50537          	lui	a0,0xfff50
    18a4:	3ec000ef          	jal	1c90 <neorv32_uart_available>
    18a8:	d80504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18ac:	000025b7          	lui	a1,0x2
    18b0:	47858593          	addi	a1,a1,1144 # 2478 <__fini_array_end+0x250>
    18b4:	fff50537          	lui	a0,0xfff50
    18b8:	4b4000ef          	jal	1d6c <neorv32_uart_puts>
    18bc:	d75ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c0:	fff50537          	lui	a0,0xfff50
    18c4:	3cc000ef          	jal	1c90 <neorv32_uart_available>
    18c8:	d60504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18cc:	000025b7          	lui	a1,0x2
    18d0:	46458593          	addi	a1,a1,1124 # 2464 <__fini_array_end+0x23c>
    18d4:	fff50537          	lui	a0,0xfff50
    18d8:	494000ef          	jal	1d6c <neorv32_uart_puts>
    18dc:	d55ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e0:	fff50537          	lui	a0,0xfff50
    18e4:	3ac000ef          	jal	1c90 <neorv32_uart_available>
    18e8:	d40504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18ec:	000025b7          	lui	a1,0x2
    18f0:	58c58593          	addi	a1,a1,1420 # 258c <__fini_array_end+0x364>
    18f4:	fff50537          	lui	a0,0xfff50
    18f8:	474000ef          	jal	1d6c <neorv32_uart_puts>
    18fc:	d35ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1900:	fff50537          	lui	a0,0xfff50
    1904:	38c000ef          	jal	1c90 <neorv32_uart_available>
    1908:	d20504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    190c:	000025b7          	lui	a1,0x2
    1910:	4b458593          	addi	a1,a1,1204 # 24b4 <__fini_array_end+0x28c>
    1914:	fff50537          	lui	a0,0xfff50
    1918:	454000ef          	jal	1d6c <neorv32_uart_puts>
    191c:	d15ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1920:	fff50537          	lui	a0,0xfff50
    1924:	36c000ef          	jal	1c90 <neorv32_uart_available>
    1928:	d00504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    192c:	000025b7          	lui	a1,0x2
    1930:	57c58593          	addi	a1,a1,1404 # 257c <__fini_array_end+0x354>
    1934:	fff50537          	lui	a0,0xfff50
    1938:	434000ef          	jal	1d6c <neorv32_uart_puts>
    193c:	cf5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1940:	fff50537          	lui	a0,0xfff50
    1944:	34c000ef          	jal	1c90 <neorv32_uart_available>
    1948:	ce0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    194c:	000025b7          	lui	a1,0x2
    1950:	4a458593          	addi	a1,a1,1188 # 24a4 <__fini_array_end+0x27c>
    1954:	fff50537          	lui	a0,0xfff50
    1958:	414000ef          	jal	1d6c <neorv32_uart_puts>
    195c:	cd5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1960:	fff50537          	lui	a0,0xfff50
    1964:	32c000ef          	jal	1c90 <neorv32_uart_available>
    1968:	cc0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    196c:	000025b7          	lui	a1,0x2
    1970:	49058593          	addi	a1,a1,1168 # 2490 <__fini_array_end+0x268>
    1974:	fff50537          	lui	a0,0xfff50
    1978:	3f4000ef          	jal	1d6c <neorv32_uart_puts>
    197c:	cb5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1980:	fff50537          	lui	a0,0xfff50
    1984:	30c000ef          	jal	1c90 <neorv32_uart_available>
    1988:	ca0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    198c:	000025b7          	lui	a1,0x2
    1990:	56858593          	addi	a1,a1,1384 # 2568 <__fini_array_end+0x340>
    1994:	fff50537          	lui	a0,0xfff50
    1998:	3d4000ef          	jal	1d6c <neorv32_uart_puts>
    199c:	c95ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19a0:	fff50537          	lui	a0,0xfff50
    19a4:	2ec000ef          	jal	1c90 <neorv32_uart_available>
    19a8:	c80504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19ac:	000025b7          	lui	a1,0x2
    19b0:	55858593          	addi	a1,a1,1368 # 2558 <__fini_array_end+0x330>
    19b4:	fff50537          	lui	a0,0xfff50
    19b8:	3b4000ef          	jal	1d6c <neorv32_uart_puts>
    19bc:	c75ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c0:	fff50537          	lui	a0,0xfff50
    19c4:	2cc000ef          	jal	1c90 <neorv32_uart_available>
    19c8:	c60504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19cc:	000025b7          	lui	a1,0x2
    19d0:	54858593          	addi	a1,a1,1352 # 2548 <__fini_array_end+0x320>
    19d4:	fff50537          	lui	a0,0xfff50
    19d8:	394000ef          	jal	1d6c <neorv32_uart_puts>
    19dc:	c55ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19e0:	fff50537          	lui	a0,0xfff50
    19e4:	2ac000ef          	jal	1c90 <neorv32_uart_available>
    19e8:	c40504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19ec:	000025b7          	lui	a1,0x2
    19f0:	53858593          	addi	a1,a1,1336 # 2538 <__fini_array_end+0x310>
    19f4:	fff50537          	lui	a0,0xfff50
    19f8:	374000ef          	jal	1d6c <neorv32_uart_puts>
    19fc:	c35ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a00:	fff50537          	lui	a0,0xfff50
    1a04:	28c000ef          	jal	1c90 <neorv32_uart_available>
    1a08:	c20504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a0c:	000025b7          	lui	a1,0x2
    1a10:	52858593          	addi	a1,a1,1320 # 2528 <__fini_array_end+0x300>
    1a14:	fff50537          	lui	a0,0xfff50
    1a18:	354000ef          	jal	1d6c <neorv32_uart_puts>
    1a1c:	c15ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a20:	fff50537          	lui	a0,0xfff50
    1a24:	26c000ef          	jal	1c90 <neorv32_uart_available>
    1a28:	c00504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a2c:	000025b7          	lui	a1,0x2
    1a30:	51858593          	addi	a1,a1,1304 # 2518 <__fini_array_end+0x2f0>
    1a34:	fff50537          	lui	a0,0xfff50
    1a38:	334000ef          	jal	1d6c <neorv32_uart_puts>
    1a3c:	bf5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a40:	fff50537          	lui	a0,0xfff50
    1a44:	24c000ef          	jal	1c90 <neorv32_uart_available>
    1a48:	be0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a4c:	000025b7          	lui	a1,0x2
    1a50:	50858593          	addi	a1,a1,1288 # 2508 <__fini_array_end+0x2e0>
    1a54:	fff50537          	lui	a0,0xfff50
    1a58:	314000ef          	jal	1d6c <neorv32_uart_puts>
    1a5c:	bd5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a60:	fff50537          	lui	a0,0xfff50
    1a64:	22c000ef          	jal	1c90 <neorv32_uart_available>
    1a68:	bc0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a6c:	000025b7          	lui	a1,0x2
    1a70:	4f858593          	addi	a1,a1,1272 # 24f8 <__fini_array_end+0x2d0>
    1a74:	fff50537          	lui	a0,0xfff50
    1a78:	2f4000ef          	jal	1d6c <neorv32_uart_puts>
    1a7c:	bb5ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a80:	fff50537          	lui	a0,0xfff50
    1a84:	20c000ef          	jal	1c90 <neorv32_uart_available>
    1a88:	ba0504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a8c:	000025b7          	lui	a1,0x2
    1a90:	4e458593          	addi	a1,a1,1252 # 24e4 <__fini_array_end+0x2bc>
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	2d4000ef          	jal	1d6c <neorv32_uart_puts>
    1a9c:	b95ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1aa0:	fff50537          	lui	a0,0xfff50
    1aa4:	1ec000ef          	jal	1c90 <neorv32_uart_available>
    1aa8:	b80504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aac:	000025b7          	lui	a1,0x2
    1ab0:	4d458593          	addi	a1,a1,1236 # 24d4 <__fini_array_end+0x2ac>
    1ab4:	fff50537          	lui	a0,0xfff50
    1ab8:	2b4000ef          	jal	1d6c <neorv32_uart_puts>
    1abc:	b75ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ac0:	fff50537          	lui	a0,0xfff50
    1ac4:	1cc000ef          	jal	1c90 <neorv32_uart_available>
    1ac8:	b60504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1acc:	000025b7          	lui	a1,0x2
    1ad0:	4c458593          	addi	a1,a1,1220 # 24c4 <__fini_array_end+0x29c>
    1ad4:	fff50537          	lui	a0,0xfff50
    1ad8:	294000ef          	jal	1d6c <neorv32_uart_puts>
    1adc:	b55ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ae0:	fff50537          	lui	a0,0xfff50
    1ae4:	1ac000ef          	jal	1c90 <neorv32_uart_available>
    1ae8:	b40504e3          	beqz	a0,1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aec:	000025b7          	lui	a1,0x2
    1af0:	44c58593          	addi	a1,a1,1100 # 244c <__fini_array_end+0x224>
    1af4:	fff50537          	lui	a0,0xfff50
    1af8:	274000ef          	jal	1d6c <neorv32_uart_puts>
    1afc:	b35ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b00:	03000593          	li	a1,48
    1b04:	fff50537          	lui	a0,0xfff50
    1b08:	250000ef          	jal	1d58 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b0c:	07800593          	li	a1,120
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	244000ef          	jal	1d58 <neorv32_uart_putc>
    1b18:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1b1c:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b20:	009957b3          	srl	a5,s2,s1
    1b24:	00f7f793          	andi	a5,a5,15
    1b28:	00f107b3          	add	a5,sp,a5
    1b2c:	00c7c583          	lbu	a1,12(a5)
    1b30:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b34:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b38:	220000ef          	jal	1d58 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b3c:	ff3492e3          	bne	s1,s3,1b20 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b40:	00100993          	li	s3,1
    1b44:	af9ff06f          	j	163c <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b48:	000025b7          	lui	a1,0x2
    1b4c:	5b858593          	addi	a1,a1,1464 # 25b8 <__fini_array_end+0x390>
    1b50:	fff50537          	lui	a0,0xfff50
    1b54:	218000ef          	jal	1d6c <neorv32_uart_puts>
    1b58:	b35ff06f          	j	168c <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b5c:	03000593          	li	a1,48
    1b60:	fff50537          	lui	a0,0xfff50
    1b64:	03512223          	sw	s5,36(sp)
    1b68:	1f0000ef          	jal	1d58 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b6c:	07800593          	li	a1,120
    1b70:	fff50537          	lui	a0,0xfff50
    1b74:	1e4000ef          	jal	1d58 <neorv32_uart_putc>
    1b78:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1b7c:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b80:	009a57b3          	srl	a5,s4,s1
    1b84:	00f7f793          	andi	a5,a5,15
    1b88:	00f107b3          	add	a5,sp,a5
    1b8c:	00c7c583          	lbu	a1,12(a5)
    1b90:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b94:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b98:	1c0000ef          	jal	1d58 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b9c:	ff5492e3          	bne	s1,s5,1b80 <__neorv32_rte_panic_halt+0x41c>
    1ba0:	02412a83          	lw	s5,36(sp)
    1ba4:	addff06f          	j	1680 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ba8:	000025b7          	lui	a1,0x2
    1bac:	5b058593          	addi	a1,a1,1456 # 25b0 <__fini_array_end+0x388>
    1bb0:	fff50537          	lui	a0,0xfff50
    1bb4:	1b8000ef          	jal	1d6c <neorv32_uart_puts>
    1bb8:	a91ff06f          	j	1648 <__neorv32_rte_panic+0x1c8>
    1bbc:	000025b7          	lui	a1,0x2
    1bc0:	5d858593          	addi	a1,a1,1496 # 25d8 <__fini_array_end+0x3b0>
    1bc4:	fff50537          	lui	a0,0xfff50
    1bc8:	1a4000ef          	jal	1d6c <neorv32_uart_puts>
    1bcc:	b99ff06f          	j	1764 <__neorv32_rte_panic_halt>
    1bd0:	000025b7          	lui	a1,0x2
    1bd4:	5c058593          	addi	a1,a1,1472 # 25c0 <__fini_array_end+0x398>
    1bd8:	fff50537          	lui	a0,0xfff50
    1bdc:	190000ef          	jal	1d6c <neorv32_uart_puts>
    1be0:	b69ff06f          	j	1748 <__neorv32_rte_panic+0x2c8>
    1be4:	000025b7          	lui	a1,0x2
    1be8:	59c58593          	addi	a1,a1,1436 # 259c <__fini_array_end+0x374>
    1bec:	fff50537          	lui	a0,0xfff50
    1bf0:	17c000ef          	jal	1d6c <neorv32_uart_puts>
    1bf4:	9c1ff06f          	j	15b4 <__neorv32_rte_panic+0x134>
    1bf8:	000025b7          	lui	a1,0x2
    1bfc:	34858593          	addi	a1,a1,840 # 2348 <__fini_array_end+0x120>
    1c00:	fff50537          	lui	a0,0xfff50
    1c04:	168000ef          	jal	1d6c <neorv32_uart_puts>
    1c08:	ba9ff06f          	j	17b0 <__neorv32_rte_panic_halt+0x4c>
    1c0c:	000025b7          	lui	a1,0x2
    1c10:	36458593          	addi	a1,a1,868 # 2364 <__fini_array_end+0x13c>
    1c14:	fff50537          	lui	a0,0xfff50
    1c18:	154000ef          	jal	1d6c <neorv32_uart_puts>
    1c1c:	a15ff06f          	j	1630 <__neorv32_rte_panic+0x1b0>

00001c20 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c20:	000027b7          	lui	a5,0x2
    1c24:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x9c>
    1c28:	30079073          	csrw	mstatus,a5
    1c2c:	00000793          	li	a5,0
    1c30:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1c34:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1c38:	04079063          	bnez	a5,1c78 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c3c:	000015b7          	lui	a1,0x1
    1c40:	80000637          	lui	a2,0x80000
    1c44:	48058593          	addi	a1,a1,1152 # 1480 <__neorv32_rte_panic>
    1c48:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1c4c:	00000713          	li	a4,0
    1c50:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c54:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c58:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c5c:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c60:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c64:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c68:	00f607b3          	add	a5,a2,a5
    1c6c:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1c70:	00170713          	addi	a4,a4,1
    1c74:	fea710e3          	bne	a4,a0,1c54 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1c78:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1c7c:	000017b7          	lui	a5,0x1
    1c80:	33478793          	addi	a5,a5,820 # 1334 <__neorv32_rte_core>
    1c84:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c88:	30579073          	csrw	mtvec,a5
}
    1c8c:	00008067          	ret

00001c90 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1c90:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1c94:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1c98:	02e50463          	beq	a0,a4,1cc0 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1c9c:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1ca0:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1ca4:	00e78463          	beq	a5,a4,1cac <neorv32_uart_available+0x1c>
  }
}
    1ca8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1cac:	fffe07b7          	lui	a5,0xfffe0
    1cb0:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1cb4:	020007b7          	lui	a5,0x2000
    1cb8:	00f57533          	and	a0,a0,a5
}
    1cbc:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1cc0:	fffe07b7          	lui	a5,0xfffe0
    1cc4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1cc8:	000207b7          	lui	a5,0x20
    1ccc:	00f57533          	and	a0,a0,a5
    1cd0:	00008067          	ret

00001cd4 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1cd4:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1cd8:	fffe07b7          	lui	a5,0xfffe0
    1cdc:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1ce0:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1ce4:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1ce8:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1cec:	3ff00593          	li	a1,1023
    1cf0:	00f5ea63          	bltu	a1,a5,1d04 <neorv32_uart_setup+0x30>
    1cf4:	0300006f          	j	1d24 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1cf8:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1cfc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1d00:	00f5fe63          	bgeu	a1,a5,1d1c <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1d04:	ffe68713          	addi	a4,a3,-2
    1d08:	ffd77713          	andi	a4,a4,-3
    1d0c:	fe0706e3          	beqz	a4,1cf8 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1d10:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1d14:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1d18:	fef5e6e3          	bltu	a1,a5,1d04 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1d1c:	00369693          	slli	a3,a3,0x3
    1d20:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d24:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d28:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d2c:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d30:	3ff7f793          	andi	a5,a5,1023
    1d34:	00d66633          	or	a2,a2,a3
    1d38:	00679793          	slli	a5,a5,0x6
    1d3c:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d40:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1d44:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d48:	00d50463          	beq	a0,a3,1d50 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d4c:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1d50:	00e52023          	sw	a4,0(a0)
}
    1d54:	00008067          	ret

00001d58 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d58:	00052783          	lw	a5,0(a0)
    1d5c:	00c79713          	slli	a4,a5,0xc
    1d60:	fe075ce3          	bgez	a4,1d58 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d64:	00b52223          	sw	a1,4(a0)
}
    1d68:	00008067          	ret

00001d6c <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1d6c:	0005c683          	lbu	a3,0(a1)
    1d70:	02068863          	beqz	a3,1da0 <neorv32_uart_puts+0x34>
    1d74:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d78:	00d00813          	li	a6,13
    if (c == '\n') {
    1d7c:	00a00593          	li	a1,10
    1d80:	02b68263          	beq	a3,a1,1da4 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d84:	00052783          	lw	a5,0(a0)
    1d88:	00c79713          	slli	a4,a5,0xc
    1d8c:	fe075ce3          	bgez	a4,1d84 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d90:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1d94:	00064683          	lbu	a3,0(a2)
    1d98:	00160613          	addi	a2,a2,1
    1d9c:	fe0692e3          	bnez	a3,1d80 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1da0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1da4:	00052783          	lw	a5,0(a0)
    1da8:	00c79713          	slli	a4,a5,0xc
    1dac:	fe075ce3          	bgez	a4,1da4 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db0:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1db4:	fd1ff06f          	j	1d84 <neorv32_uart_puts+0x18>

00001db8 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1db8:	fa010113          	addi	sp,sp,-96
    1dbc:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1dc0:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1dc4:	00012e23          	sw	zero,28(sp)
    1dc8:	02012023          	sw	zero,32(sp)
    1dcc:	02012223          	sw	zero,36(sp)
    1dd0:	02012423          	sw	zero,40(sp)
    1dd4:	02012623          	sw	zero,44(sp)
    1dd8:	02012823          	sw	zero,48(sp)
    1ddc:	02012a23          	sw	zero,52(sp)
    1de0:	02012c23          	sw	zero,56(sp)
    1de4:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1de8:	0a070e63          	beqz	a4,1ea4 <neorv32_uart_vprintf+0xec>
    1dec:	05212823          	sw	s2,80(sp)
    1df0:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1df4:	00003937          	lui	s2,0x3
      switch (c) {
    1df8:	000029b7          	lui	s3,0x2
    1dfc:	04812c23          	sw	s0,88(sp)
    1e00:	04912a23          	sw	s1,84(sp)
    1e04:	05412423          	sw	s4,72(sp)
    1e08:	00060813          	mv	a6,a2
    1e0c:	05512223          	sw	s5,68(sp)
    1e10:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1e14:	80590913          	addi	s2,s2,-2043 # 2805 <_ctype_+0x1>
      switch (c) {
    1e18:	7ac98993          	addi	s3,s3,1964 # 27ac <vww_weights+0x124>
  while ((c = *format++)) {
    1e1c:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1e20:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1e24:	00a00a13          	li	s4,10
    if (c == '%') {
    1e28:	0c971063          	bne	a4,s1,1ee8 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1e2c:	0015c783          	lbu	a5,1(a1)
    1e30:	00100693          	li	a3,1
    1e34:	00258a93          	addi	s5,a1,2
    1e38:	01278733          	add	a4,a5,s2
    1e3c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1e40:	00377713          	andi	a4,a4,3
    1e44:	0cd70063          	beq	a4,a3,1f04 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1e48:	02978063          	beq	a5,s1,1e68 <neorv32_uart_vprintf+0xb0>
    1e4c:	f9d78713          	addi	a4,a5,-99
    1e50:	01500693          	li	a3,21
    1e54:	04e6ee63          	bltu	a3,a4,1eb0 <neorv32_uart_vprintf+0xf8>
    1e58:	00271713          	slli	a4,a4,0x2
    1e5c:	01370733          	add	a4,a4,s3
    1e60:	00072703          	lw	a4,0(a4)
    1e64:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e68:	00042783          	lw	a5,0(s0)
    1e6c:	00c79713          	slli	a4,a5,0xc
    1e70:	fe075ce3          	bgez	a4,1e68 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e74:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1e78:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e7c:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1e80:	0005c703          	lbu	a4,0(a1)
    1e84:	00158613          	addi	a2,a1,1
    1e88:	fa0710e3          	bnez	a4,1e28 <neorv32_uart_vprintf+0x70>
    1e8c:	05812403          	lw	s0,88(sp)
    1e90:	05412483          	lw	s1,84(sp)
    1e94:	05012903          	lw	s2,80(sp)
    1e98:	04c12983          	lw	s3,76(sp)
    1e9c:	04812a03          	lw	s4,72(sp)
    1ea0:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1ea4:	05c12083          	lw	ra,92(sp)
    1ea8:	06010113          	addi	sp,sp,96
    1eac:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1eb0:	00042703          	lw	a4,0(s0)
    1eb4:	00c71693          	slli	a3,a4,0xc
    1eb8:	fe06dce3          	bgez	a3,1eb0 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ebc:	02500713          	li	a4,37
    1ec0:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ec4:	00042703          	lw	a4,0(s0)
    1ec8:	00c71693          	slli	a3,a4,0xc
    1ecc:	fe06dce3          	bgez	a3,1ec4 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ed0:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1ed4:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1ed8:	0005c703          	lbu	a4,0(a1)
    1edc:	00158613          	addi	a2,a1,1
    1ee0:	fa0706e3          	beqz	a4,1e8c <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1ee4:	f49704e3          	beq	a4,s1,1e2c <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1ee8:	25470263          	beq	a4,s4,212c <__neorv32_ram_size+0x12c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1eec:	00042783          	lw	a5,0(s0)
    1ef0:	00c79693          	slli	a3,a5,0xc
    1ef4:	fe06dce3          	bgez	a3,1eec <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ef8:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1efc:	00060593          	mv	a1,a2
    1f00:	fd9ff06f          	j	1ed8 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1f04:	02078793          	addi	a5,a5,32
      switch (c) {
    1f08:	0ff7f793          	zext.b	a5,a5
    1f0c:	f3dff06f          	j	1e48 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f10:	00082583          	lw	a1,0(a6)
    1f14:	00480893          	addi	a7,a6,4
    1f18:	01000613          	li	a2,16
    1f1c:	01c10513          	addi	a0,sp,28
    1f20:	01112623          	sw	a7,12(sp)
    1f24:	b44ff0ef          	jal	1268 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1f28:	01c10513          	addi	a0,sp,28
    1f2c:	270000ef          	jal	219c <strlen>
          while (i--) { // add leading zeros
    1f30:	00800793          	li	a5,8
    1f34:	00c12883          	lw	a7,12(sp)
    1f38:	02f50663          	beq	a0,a5,1f64 <neorv32_uart_vprintf+0x1ac>
    1f3c:	00700693          	li	a3,7
    1f40:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f44:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1f48:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f4c:	00042783          	lw	a5,0(s0)
    1f50:	00c79713          	slli	a4,a5,0xc
    1f54:	fe075ce3          	bgez	a4,1f4c <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f58:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1f5c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1f60:	fec696e3          	bne	a3,a2,1f4c <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1f64:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f68:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f6c:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1f70:	f60684e3          	beqz	a3,1ed8 <neorv32_uart_vprintf+0x120>
    1f74:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1f78:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f7c:	00d00513          	li	a0,13
    if (c == '\n') {
    1f80:	02b68663          	beq	a3,a1,1fac <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f84:	00042783          	lw	a5,0(s0)
    1f88:	00c79713          	slli	a4,a5,0xc
    1f8c:	fe075ce3          	bgez	a4,1f84 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1f90:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f94:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f98:	fff64683          	lbu	a3,-1(a2)
    1f9c:	fe0692e3          	bnez	a3,1f80 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1fa0:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1fa4:	000a8593          	mv	a1,s5
    1fa8:	f31ff06f          	j	1ed8 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fac:	00042783          	lw	a5,0(s0)
    1fb0:	00c79713          	slli	a4,a5,0xc
    1fb4:	fe075ce3          	bgez	a4,1fac <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fb8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fbc:	fc9ff06f          	j	1f84 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1fc0:	00082583          	lw	a1,0(a6)
    1fc4:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1fc8:	1605ce63          	bltz	a1,2144 <__neorv32_ram_size+0x144>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1fcc:	00a00613          	li	a2,10
    1fd0:	01c10513          	addi	a0,sp,28
    1fd4:	01112623          	sw	a7,12(sp)
    1fd8:	a90ff0ef          	jal	1268 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1fdc:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1fe0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1fe4:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1fe8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1fec:	ee0686e3          	beqz	a3,1ed8 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1ff0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1ff4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff8:	00d00513          	li	a0,13
    if (c == '\n') {
    1ffc:	02b68263          	beq	a3,a1,2020 <__neorv32_ram_size+0x20>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2000:	00042783          	lw	a5,0(s0)
    2004:	00c79713          	slli	a4,a5,0xc
    2008:	fe075ce3          	bgez	a4,2000 <__neorv32_ram_size>
  while ((c = *s++)) {
    200c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2010:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2014:	fff64683          	lbu	a3,-1(a2)
    2018:	f80684e3          	beqz	a3,1fa0 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    201c:	feb692e3          	bne	a3,a1,2000 <__neorv32_ram_size>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2020:	00042783          	lw	a5,0(s0)
    2024:	00c79713          	slli	a4,a5,0xc
    2028:	fe075ce3          	bgez	a4,2020 <__neorv32_ram_size+0x20>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    202c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2030:	fd1ff06f          	j	2000 <__neorv32_ram_size>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2034:	00082683          	lw	a3,0(a6)
    2038:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    203c:	00042783          	lw	a5,0(s0)
    2040:	00c79713          	slli	a4,a5,0xc
    2044:	fe075ce3          	bgez	a4,203c <__neorv32_ram_size+0x3c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2048:	0ff6f793          	zext.b	a5,a3
    204c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2050:	000a8593          	mv	a1,s5
          break;
    2054:	e85ff06f          	j	1ed8 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2058:	00082583          	lw	a1,0(a6)
    205c:	00480893          	addi	a7,a6,4
    2060:	00a00613          	li	a2,10
    2064:	01c10513          	addi	a0,sp,28
    2068:	01112623          	sw	a7,12(sp)
    206c:	9fcff0ef          	jal	1268 <neorv32_aux_itoa>
    2070:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2074:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2078:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    207c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2080:	e4068ce3          	beqz	a3,1ed8 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2084:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2088:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    208c:	00d00513          	li	a0,13
    if (c == '\n') {
    2090:	02b68263          	beq	a3,a1,20b4 <__neorv32_ram_size+0xb4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2094:	00042783          	lw	a5,0(s0)
    2098:	00c79713          	slli	a4,a5,0xc
    209c:	fe075ce3          	bgez	a4,2094 <__neorv32_ram_size+0x94>
  while ((c = *s++)) {
    20a0:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20a4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20a8:	fff64683          	lbu	a3,-1(a2)
    20ac:	ee068ae3          	beqz	a3,1fa0 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    20b0:	feb692e3          	bne	a3,a1,2094 <__neorv32_ram_size+0x94>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20b4:	00042783          	lw	a5,0(s0)
    20b8:	00c79713          	slli	a4,a5,0xc
    20bc:	fe075ce3          	bgez	a4,20b4 <__neorv32_ram_size+0xb4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20c0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c4:	fd1ff06f          	j	2094 <__neorv32_ram_size+0x94>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    20c8:	00082783          	lw	a5,0(a6)
    20cc:	00480513          	addi	a0,a6,4
    20d0:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    20d4:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    20d8:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    20dc:	de068ee3          	beqz	a3,1ed8 <neorv32_uart_vprintf+0x120>
    20e0:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    20e4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20e8:	00d00813          	li	a6,13
    if (c == '\n') {
    20ec:	02b68663          	beq	a3,a1,2118 <__neorv32_ram_size+0x118>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20f0:	00042783          	lw	a5,0(s0)
    20f4:	00c79713          	slli	a4,a5,0xc
    20f8:	fe075ce3          	bgez	a4,20f0 <__neorv32_ram_size+0xf0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20fc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2100:	00064683          	lbu	a3,0(a2)
    2104:	00160613          	addi	a2,a2,1
    2108:	fe0692e3          	bnez	a3,20ec <__neorv32_ram_size+0xec>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    210c:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2110:	000a8593          	mv	a1,s5
    2114:	dc5ff06f          	j	1ed8 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2118:	00042783          	lw	a5,0(s0)
    211c:	00c79713          	slli	a4,a5,0xc
    2120:	fe075ce3          	bgez	a4,2118 <__neorv32_ram_size+0x118>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2124:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2128:	fc9ff06f          	j	20f0 <__neorv32_ram_size+0xf0>
    212c:	00042783          	lw	a5,0(s0)
    2130:	00c79693          	slli	a3,a5,0xc
    2134:	fe06dce3          	bgez	a3,212c <__neorv32_ram_size+0x12c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2138:	00d00793          	li	a5,13
    213c:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2140:	dadff06f          	j	1eec <neorv32_uart_vprintf+0x134>
            n = -n;
    2144:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2148:	00042783          	lw	a5,0(s0)
    214c:	00c79713          	slli	a4,a5,0xc
    2150:	fe075ce3          	bgez	a4,2148 <__neorv32_ram_size+0x148>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2154:	02d00793          	li	a5,45
    2158:	00f42223          	sw	a5,4(s0)
    215c:	e71ff06f          	j	1fcc <neorv32_uart_vprintf+0x214>

00002160 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2160:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2164:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2168:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    216c:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2170:	00112e23          	sw	ra,28(sp)
    2174:	02d12623          	sw	a3,44(sp)
    2178:	02e12823          	sw	a4,48(sp)
    217c:	02f12a23          	sw	a5,52(sp)
    2180:	03012c23          	sw	a6,56(sp)
    2184:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2188:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    218c:	c2dff0ef          	jal	1db8 <neorv32_uart_vprintf>
  va_end(args);
}
    2190:	01c12083          	lw	ra,28(sp)
    2194:	04010113          	addi	sp,sp,64
    2198:	00008067          	ret

0000219c <strlen>:
    219c:	00357793          	andi	a5,a0,3
    21a0:	00050713          	mv	a4,a0
    21a4:	04079c63          	bnez	a5,21fc <strlen+0x60>
    21a8:	7f7f86b7          	lui	a3,0x7f7f8
    21ac:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    21b0:	fff00593          	li	a1,-1
    21b4:	00072603          	lw	a2,0(a4)
    21b8:	00470713          	addi	a4,a4,4
    21bc:	00d677b3          	and	a5,a2,a3
    21c0:	00d787b3          	add	a5,a5,a3
    21c4:	00c7e7b3          	or	a5,a5,a2
    21c8:	00d7e7b3          	or	a5,a5,a3
    21cc:	feb784e3          	beq	a5,a1,21b4 <strlen+0x18>
    21d0:	ffc74683          	lbu	a3,-4(a4)
    21d4:	40a707b3          	sub	a5,a4,a0
    21d8:	04068463          	beqz	a3,2220 <strlen+0x84>
    21dc:	ffd74683          	lbu	a3,-3(a4)
    21e0:	02068c63          	beqz	a3,2218 <strlen+0x7c>
    21e4:	ffe74503          	lbu	a0,-2(a4)
    21e8:	00a03533          	snez	a0,a0
    21ec:	00f50533          	add	a0,a0,a5
    21f0:	ffe50513          	addi	a0,a0,-2
    21f4:	00008067          	ret
    21f8:	fa0688e3          	beqz	a3,21a8 <strlen+0xc>
    21fc:	00074783          	lbu	a5,0(a4)
    2200:	00170713          	addi	a4,a4,1
    2204:	00377693          	andi	a3,a4,3
    2208:	fe0798e3          	bnez	a5,21f8 <strlen+0x5c>
    220c:	40a70733          	sub	a4,a4,a0
    2210:	fff70513          	addi	a0,a4,-1
    2214:	00008067          	ret
    2218:	ffd78513          	addi	a0,a5,-3
    221c:	00008067          	ret
    2220:	ffc78513          	addi	a0,a5,-4
    2224:	00008067          	ret
