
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0xc4>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	89038393          	addi	t2,t2,-1904 # 28c4 <__crt0_copy_data_src_begin>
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
     124:	0e040413          	addi	s0,s0,224 # 2200 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	0d848493          	addi	s1,s1,216 # 2200 <__fini_array_end>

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
     148:	a4060613          	addi	a2,a2,-1472 # b84 <main>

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
     184:	08040413          	addi	s0,s0,128 # 2200 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	07848493          	addi	s1,s1,120 # 2200 <__fini_array_end>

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
     1c0:	f3010113          	addi	sp,sp,-208
     1c4:	0d212223          	sw	s2,196(sp)
     1c8:	0d312023          	sw	s3,192(sp)
     1cc:	0b412e23          	sw	s4,188(sp)
     1d0:	0b512c23          	sw	s5,184(sp)
     1d4:	0b612a23          	sw	s6,180(sp)
     1d8:	0b712823          	sw	s7,176(sp)
     1dc:	0b812623          	sw	s8,172(sp)
     1e0:	0c812623          	sw	s0,204(sp)
     1e4:	0c912423          	sw	s1,200(sp)
     1e8:	0b912423          	sw	s9,168(sp)
     1ec:	0ba12223          	sw	s10,164(sp)
     1f0:	0bb12023          	sw	s11,160(sp)
           ((uint32_t)(uint8_t)third << 16) |
     1f4:	8801a683          	lw	a3,-1920(gp) # 80000080 <input_block>
     1f8:	88018793          	addi	a5,gp,-1920 # 80000080 <input_block>
     1fc:	0047a603          	lw	a2,4(a5)
    const uint32_t activation_start = phase_cycle();
#endif
    // All four output-channel groups consume the same activation block.
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
        const int8_t *const a = &input[4U * word];
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     200:	f0000737          	lui	a4,0xf0000
     204:	00d72823          	sw	a3,16(a4) # f0000010 <__crt0_stack_top+0x6fffe010>
     208:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     20c:	0087a683          	lw	a3,8(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     210:	00c72a23          	sw	a2,20(a4) # f0000014 <__crt0_stack_top+0x6fffe014>
           ((uint32_t)(uint8_t)third << 16) |
     214:	00c7a603          	lw	a2,12(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     218:	f0000737          	lui	a4,0xf0000
     21c:	00d72c23          	sw	a3,24(a4) # f0000018 <__crt0_stack_top+0x6fffe018>
     220:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     224:	0107a683          	lw	a3,16(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     228:	00c72e23          	sw	a2,28(a4) # f000001c <__crt0_stack_top+0x6fffe01c>
           ((uint32_t)(uint8_t)third << 16) |
     22c:	0147a603          	lw	a2,20(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     230:	f0000737          	lui	a4,0xf0000
     234:	02d72023          	sw	a3,32(a4) # f0000020 <__crt0_stack_top+0x6fffe020>
     238:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     23c:	0187a683          	lw	a3,24(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     240:	02c72223          	sw	a2,36(a4) # f0000024 <__crt0_stack_top+0x6fffe024>
           ((uint32_t)(uint8_t)third << 16) |
     244:	01c7a703          	lw	a4,28(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     248:	f00007b7          	lui	a5,0xf0000
     24c:	02d7a423          	sw	a3,40(a5) # f0000028 <__crt0_stack_top+0x6fffe028>
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
#ifdef VWW_PROFILE_PHASES
        const uint32_t weight_start = phase_cycle();
#endif
        for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     250:	f00008b7          	lui	a7,0xf0000
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     254:	f00007b7          	lui	a5,0xf0000
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     258:	f0000837          	lui	a6,0xf0000
     25c:	f0000537          	lui	a0,0xf0000
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     260:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     264:	04088893          	addi	a7,a7,64 # f0000040 <__crt0_stack_top+0x6fffe040>
     268:	80000737          	lui	a4,0x80000
     26c:	04480813          	addi	a6,a6,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     270:	04850513          	addi	a0,a0,72 # f0000048 <__crt0_stack_top+0x6fffe048>
     274:	f00005b7          	lui	a1,0xf0000
     278:	ffd70713          	addi	a4,a4,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
     27c:	05112223          	sw	a7,68(sp)
     280:	05012423          	sw	a6,72(sp)
     284:	04a12623          	sw	a0,76(sp)
     288:	04c58593          	addi	a1,a1,76 # f000004c <__crt0_stack_top+0x6fffe04c>
     28c:	f0000637          	lui	a2,0xf0000
     290:	f00006b7          	lui	a3,0xf0000
     294:	04b12823          	sw	a1,80(sp)
     298:	000027b7          	lui	a5,0x2
     29c:	00002e37          	lui	t3,0x2
     2a0:	00002337          	lui	t1,0x2
     2a4:	05060613          	addi	a2,a2,80 # f0000050 <__crt0_stack_top+0x6fffe050>
     2a8:	05468693          	addi	a3,a3,84 # f0000054 <__crt0_stack_top+0x6fffe054>
     2ac:	04e12e23          	sw	a4,92(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     2b0:	00300713          	li	a4,3
     2b4:	64478793          	addi	a5,a5,1604 # 2644 <vww_weights>
     2b8:	8a018c13          	addi	s8,gp,-1888 # 800000a0 <corrected_bias>
     2bc:	5f4e0b93          	addi	s7,t3,1524 # 25f4 <vww_shift>
     2c0:	60430b13          	addi	s6,t1,1540 # 2604 <vww_multiplier>
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     2c4:	04c12a23          	sw	a2,84(sp)
     2c8:	04d12c23          	sw	a3,88(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     2cc:	02e12223          	sw	a4,36(sp)
    uint32_t polls = 0;
     2d0:	02012423          	sw	zero,40(sp)
                                            vww_weights[first + 3U][k]);
        }
#ifdef VWW_PROFILE_PHASES
        const uint32_t wait_start = phase_cycle();
#endif
        regs[START_WORD] = 1U;
     2d4:	00100a93          	li	s5,1
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
                break;
            }
            if (tile_polls == POLL_LIMIT) {
     2d8:	20000a13          	li	s4,512
    if (result > VWW_ACT_MAX) {
     2dc:	07f00993          	li	s3,127
    if (result < VWW_ACT_MIN) {
     2e0:	f8000913          	li	s2,-128
           ((uint32_t)(uint8_t)second << 8) |
     2e4:	0087c703          	lbu	a4,8(a5)
           ((uint32_t)(uint8_t)third << 16) |
     2e8:	0107c603          	lbu	a2,16(a5)
    return (uint32_t)(uint8_t)first |
     2ec:	0007c583          	lbu	a1,0(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     2f0:	0187c683          	lbu	a3,24(a5)
           ((uint32_t)(uint8_t)third << 16) |
     2f4:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     2f8:	00871713          	slli	a4,a4,0x8
     2fc:	00c76733          	or	a4,a4,a2
     300:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)fourth << 24);
     304:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     308:	00d76733          	or	a4,a4,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     30c:	04412683          	lw	a3,68(sp)
     310:	00e6a023          	sw	a4,0(a3)
           ((uint32_t)(uint8_t)second << 8) |
     314:	0097c703          	lbu	a4,9(a5)
           ((uint32_t)(uint8_t)third << 16) |
     318:	0117c603          	lbu	a2,17(a5)
    return (uint32_t)(uint8_t)first |
     31c:	0017c583          	lbu	a1,1(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     320:	0197c683          	lbu	a3,25(a5)
           ((uint32_t)(uint8_t)third << 16) |
     324:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     328:	00871713          	slli	a4,a4,0x8
     32c:	00c76733          	or	a4,a4,a2
     330:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)fourth << 24);
     334:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     338:	00d76733          	or	a4,a4,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     33c:	04812683          	lw	a3,72(sp)
     340:	00e6a023          	sw	a4,0(a3)
           ((uint32_t)(uint8_t)second << 8) |
     344:	00a7c703          	lbu	a4,10(a5)
           ((uint32_t)(uint8_t)third << 16) |
     348:	0127c603          	lbu	a2,18(a5)
    return (uint32_t)(uint8_t)first |
     34c:	0027c583          	lbu	a1,2(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     350:	01a7c683          	lbu	a3,26(a5)
           ((uint32_t)(uint8_t)third << 16) |
     354:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     358:	00871713          	slli	a4,a4,0x8
     35c:	00c76733          	or	a4,a4,a2
     360:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)fourth << 24);
     364:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     368:	00d76733          	or	a4,a4,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     36c:	04c12683          	lw	a3,76(sp)
     370:	00e6a023          	sw	a4,0(a3)
           ((uint32_t)(uint8_t)second << 8) |
     374:	00b7c703          	lbu	a4,11(a5)
           ((uint32_t)(uint8_t)third << 16) |
     378:	0137c603          	lbu	a2,19(a5)
    return (uint32_t)(uint8_t)first |
     37c:	0037c583          	lbu	a1,3(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     380:	01b7c683          	lbu	a3,27(a5)
           ((uint32_t)(uint8_t)third << 16) |
     384:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     388:	00871713          	slli	a4,a4,0x8
     38c:	00c76733          	or	a4,a4,a2
     390:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)fourth << 24);
     394:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     398:	00d76733          	or	a4,a4,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     39c:	05012683          	lw	a3,80(sp)
     3a0:	00e6a023          	sw	a4,0(a3)
           ((uint32_t)(uint8_t)second << 8) |
     3a4:	00c7c703          	lbu	a4,12(a5)
           ((uint32_t)(uint8_t)third << 16) |
     3a8:	0147c603          	lbu	a2,20(a5)
    return (uint32_t)(uint8_t)first |
     3ac:	0047c583          	lbu	a1,4(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     3b0:	01c7c683          	lbu	a3,28(a5)
           ((uint32_t)(uint8_t)third << 16) |
     3b4:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3b8:	00871713          	slli	a4,a4,0x8
     3bc:	00c76733          	or	a4,a4,a2
     3c0:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)fourth << 24);
     3c4:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3c8:	00d76733          	or	a4,a4,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     3cc:	05412683          	lw	a3,84(sp)
     3d0:	00e6a023          	sw	a4,0(a3)
           ((uint32_t)(uint8_t)second << 8) |
     3d4:	00d7c703          	lbu	a4,13(a5)
           ((uint32_t)(uint8_t)third << 16) |
     3d8:	0157c603          	lbu	a2,21(a5)
    return (uint32_t)(uint8_t)first |
     3dc:	0057c583          	lbu	a1,5(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     3e0:	01d7c683          	lbu	a3,29(a5)
           ((uint32_t)(uint8_t)third << 16) |
     3e4:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3e8:	00871713          	slli	a4,a4,0x8
     3ec:	00c76733          	or	a4,a4,a2
     3f0:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)fourth << 24);
     3f4:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3f8:	00d76733          	or	a4,a4,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     3fc:	05812683          	lw	a3,88(sp)
     400:	00e6a023          	sw	a4,0(a3)
           ((uint32_t)(uint8_t)second << 8) |
     404:	00e7c703          	lbu	a4,14(a5)
           ((uint32_t)(uint8_t)third << 16) |
     408:	0167c683          	lbu	a3,22(a5)
    return (uint32_t)(uint8_t)first |
     40c:	0067c583          	lbu	a1,6(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     410:	01e7c603          	lbu	a2,30(a5)
           ((uint32_t)(uint8_t)third << 16) |
     414:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     418:	00871713          	slli	a4,a4,0x8
     41c:	00d76733          	or	a4,a4,a3
     420:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)fourth << 24);
     424:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     428:	00c76733          	or	a4,a4,a2
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     42c:	f00006b7          	lui	a3,0xf0000
     430:	04e6ac23          	sw	a4,88(a3) # f0000058 <__crt0_stack_top+0x6fffe058>
           ((uint32_t)(uint8_t)second << 8) |
     434:	00f7c703          	lbu	a4,15(a5)
           ((uint32_t)(uint8_t)third << 16) |
     438:	0177c683          	lbu	a3,23(a5)
    return (uint32_t)(uint8_t)first |
     43c:	0077c583          	lbu	a1,7(a5)
           ((uint32_t)(uint8_t)fourth << 24);
     440:	01f7c603          	lbu	a2,31(a5)
           ((uint32_t)(uint8_t)third << 16) |
     444:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     448:	00871713          	slli	a4,a4,0x8
     44c:	00d76733          	or	a4,a4,a3
           ((uint32_t)(uint8_t)fourth << 24);
     450:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)second << 8) |
     454:	00b76733          	or	a4,a4,a1
           ((uint32_t)(uint8_t)third << 16) |
     458:	00c76733          	or	a4,a4,a2
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     45c:	f00006b7          	lui	a3,0xf0000
     460:	04e6ae23          	sw	a4,92(a3) # f000005c <__crt0_stack_top+0x6fffe05c>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     464:	f0000637          	lui	a2,0xf0000
        regs[START_WORD] = 1U;
     468:	f0000737          	lui	a4,0xf0000
     46c:	01572023          	sw	s5,0(a4) # f0000000 <__crt0_stack_top+0x6fffe000>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     470:	00460613          	addi	a2,a2,4 # f0000004 <__crt0_stack_top+0x6fffe004>
        uint32_t tile_polls = 0;
     474:	00000693          	li	a3,0
     478:	0080006f          	j	480 <layer_axi.constprop.0+0x2c0>
            if (tile_polls == POLL_LIMIT) {
     47c:	4d468a63          	beq	a3,s4,950 <layer_axi.constprop.0+0x790>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     480:	00062703          	lw	a4,0(a2)
            ++tile_polls;
     484:	00168693          	addi	a3,a3,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     488:	00177713          	andi	a4,a4,1
     48c:	fe0708e3          	beqz	a4,47c <layer_axi.constprop.0+0x2bc>
                return 0;
            }
        } while (true);
        polls += tile_polls;
     490:	02812703          	lw	a4,40(sp)
     494:	00d70733          	add	a4,a4,a3
     498:	02e12423          	sw	a4,40(sp)
        const uint32_t read_start = phase_cycle();
#endif
#ifdef VWW_GROUP_ACCUMULATORS
        int32_t accumulated[PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS];
        for (uint32_t i = 0; i < PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS; ++i) {
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
     49c:	f0000737          	lui	a4,0xf0000
     4a0:	08072683          	lw	a3,128(a4) # f0000080 <__crt0_stack_top+0x6fffe080>
     4a4:	f0000737          	lui	a4,0xf0000
     4a8:	06d12023          	sw	a3,96(sp)
     4ac:	08472683          	lw	a3,132(a4) # f0000084 <__crt0_stack_top+0x6fffe084>
     4b0:	f0000737          	lui	a4,0xf0000
     4b4:	06d12223          	sw	a3,100(sp)
     4b8:	08872683          	lw	a3,136(a4) # f0000088 <__crt0_stack_top+0x6fffe088>
     4bc:	f0000737          	lui	a4,0xf0000
     4c0:	06d12423          	sw	a3,104(sp)
     4c4:	08c72683          	lw	a3,140(a4) # f000008c <__crt0_stack_top+0x6fffe08c>
     4c8:	f0000737          	lui	a4,0xf0000
     4cc:	06d12623          	sw	a3,108(sp)
     4d0:	09072683          	lw	a3,144(a4) # f0000090 <__crt0_stack_top+0x6fffe090>
     4d4:	f0000737          	lui	a4,0xf0000
     4d8:	06d12823          	sw	a3,112(sp)
     4dc:	09472683          	lw	a3,148(a4) # f0000094 <__crt0_stack_top+0x6fffe094>
     4e0:	f0000737          	lui	a4,0xf0000
     4e4:	06d12a23          	sw	a3,116(sp)
     4e8:	09872683          	lw	a3,152(a4) # f0000098 <__crt0_stack_top+0x6fffe098>
     4ec:	f0000737          	lui	a4,0xf0000
     4f0:	06d12c23          	sw	a3,120(sp)
     4f4:	09c72683          	lw	a3,156(a4) # f000009c <__crt0_stack_top+0x6fffe09c>
     4f8:	f0000737          	lui	a4,0xf0000
     4fc:	06d12e23          	sw	a3,124(sp)
     500:	0a072683          	lw	a3,160(a4) # f00000a0 <__crt0_stack_top+0x6fffe0a0>
     504:	f0000737          	lui	a4,0xf0000
     508:	08d12023          	sw	a3,128(sp)
     50c:	0a472683          	lw	a3,164(a4) # f00000a4 <__crt0_stack_top+0x6fffe0a4>
     510:	f0000737          	lui	a4,0xf0000
     514:	08d12223          	sw	a3,132(sp)
     518:	0a872683          	lw	a3,168(a4) # f00000a8 <__crt0_stack_top+0x6fffe0a8>
     51c:	f0000737          	lui	a4,0xf0000
     520:	08d12423          	sw	a3,136(sp)
     524:	0ac72683          	lw	a3,172(a4) # f00000ac <__crt0_stack_top+0x6fffe0ac>
     528:	f0000737          	lui	a4,0xf0000
     52c:	08d12623          	sw	a3,140(sp)
     530:	0b072683          	lw	a3,176(a4) # f00000b0 <__crt0_stack_top+0x6fffe0b0>
     534:	f0000737          	lui	a4,0xf0000
     538:	08d12823          	sw	a3,144(sp)
     53c:	0b472683          	lw	a3,180(a4) # f00000b4 <__crt0_stack_top+0x6fffe0b4>
     540:	f0000737          	lui	a4,0xf0000
     544:	08d12a23          	sw	a3,148(sp)
     548:	0b872683          	lw	a3,184(a4) # f00000b8 <__crt0_stack_top+0x6fffe0b8>
     54c:	f0000737          	lui	a4,0xf0000
     550:	0bc70713          	addi	a4,a4,188 # f00000bc <__crt0_stack_top+0x6fffe0bc>
     554:	08d12c23          	sw	a3,152(sp)
     558:	00072703          	lw	a4,0(a4)
     55c:	08e12e23          	sw	a4,156(sp)
    const int32_t shift = vww_shift[channel];
     560:	000b8403          	lb	s0,0(s7)
     564:	001b8383          	lb	t2,1(s7)
     568:	002b8283          	lb	t0,2(s7)
     56c:	003b8f83          	lb	t6,3(s7)
     570:	41f45713          	srai	a4,s0,0x1f
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     574:	40800f33          	neg	t5,s0
     578:	00ef7f33          	and	t5,t5,a4
     57c:	40700eb3          	neg	t4,t2
     580:	41f3d713          	srai	a4,t2,0x1f
     584:	00eefeb3          	and	t4,t4,a4
     588:	40500e33          	neg	t3,t0
     58c:	41f2d713          	srai	a4,t0,0x1f
     590:	00ee7e33          	and	t3,t3,a4
     594:	41f00333          	neg	t1,t6
     598:	41ffd713          	srai	a4,t6,0x1f
     59c:	00e37333          	and	t1,t1,a4
#ifdef VWW_GROUP_ACCUMULATORS
                const int32_t raw = accumulated[index];
#else
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
#endif
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5a0:	000c2703          	lw	a4,0(s8)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5a4:	01ea98b3          	sll	a7,s5,t5
     5a8:	01da9833          	sll	a6,s5,t4
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5ac:	02e12623          	sw	a4,44(sp)
     5b0:	004c2703          	lw	a4,4(s8)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5b4:	fff88893          	addi	a7,a7,-1
     5b8:	01ca9533          	sll	a0,s5,t3
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5bc:	02e12a23          	sw	a4,52(sp)
     5c0:	008c2703          	lw	a4,8(s8)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5c4:	fff80813          	addi	a6,a6,-1
     5c8:	006a95b3          	sll	a1,s5,t1
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5cc:	00e12623          	sw	a4,12(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     5d0:	008b2703          	lw	a4,8(s6)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5d4:	fff50513          	addi	a0,a0,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     5d8:	fff2cc93          	not	s9,t0
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     5dc:	02e12c23          	sw	a4,56(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5e0:	0018d713          	srli	a4,a7,0x1
     5e4:	02e12823          	sw	a4,48(sp)
     5e8:	00185713          	srli	a4,a6,0x1
     5ec:	00e12423          	sw	a4,8(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5f0:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5f4:	00155713          	srli	a4,a0,0x1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     5f8:	ffffc493          	not	s1,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5fc:	00e12a23          	sw	a4,20(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     600:	41fcdc93          	srai	s9,s9,0x1f
    const uint32_t threshold = (mask >> 1) + (value < 0);
     604:	0015d713          	srli	a4,a1,0x1
     608:	02e12023          	sw	a4,32(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     60c:	41f4d493          	srai	s1,s1,0x1f
     610:	0192f733          	and	a4,t0,s9
     614:	00e12823          	sw	a4,16(sp)
     618:	009ff733          	and	a4,t6,s1
     61c:	00e12e23          	sw	a4,28(sp)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     620:	00cc2703          	lw	a4,12(s8)
     624:	02412f83          	lw	t6,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     628:	fff44d93          	not	s11,s0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     62c:	00e12c23          	sw	a4,24(sp)
     630:	05c12703          	lw	a4,92(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     634:	fff3cd13          	not	s10,t2
     638:	41fddd93          	srai	s11,s11,0x1f
     63c:	41fd5d13          	srai	s10,s10,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     640:	000b2603          	lw	a2,0(s6)
     644:	004b2683          	lw	a3,4(s6)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     648:	01a3fd33          	and	s10,t2,s10
     64c:	03612e23          	sw	s6,60(sp)
     650:	04f12023          	sw	a5,64(sp)
     654:	01b47db3          	and	s11,s0,s11
     658:	02c12783          	lw	a5,44(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     65c:	00cb2403          	lw	s0,12(s6)
     660:	01f703b3          	add	t2,a4,t6
     664:	03012b03          	lw	s6,48(sp)
     668:	03712823          	sw	s7,48(sp)
     66c:	03412b83          	lw	s7,52(sp)
     670:	03812a23          	sw	s8,52(sp)
     674:	03812703          	lw	a4,56(sp)
     678:	06010293          	addi	t0,sp,96
     67c:	000d0c13          	mv	s8,s10
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     680:	0002af83          	lw	t6,0(t0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     684:	40000cb7          	lui	s9,0x40000
     688:	00000493          	li	s1,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     68c:	01f78fb3          	add	t6,a5,t6
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     690:	01bf9fb3          	sll	t6,t6,s11
    const int64_t product = (int64_t)value * multiplier;
     694:	02cf9d33          	mulh	s10,t6,a2
     698:	02cf8fb3          	mul	t6,t6,a2
    const int64_t nudge = product >= 0 ? half : 1 - half;
     69c:	000d5863          	bgez	s10,6ac <layer_axi.constprop.0+0x4ec>
     6a0:	c0000cb7          	lui	s9,0xc0000
     6a4:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     6a8:	fff00493          	li	s1,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     6ac:	01fc8fb3          	add	t6,s9,t6
     6b0:	019fbcb3          	sltu	s9,t6,s9
     6b4:	01a484b3          	add	s1,s1,s10
     6b8:	009c84b3          	add	s1,s9,s1
     6bc:	41f4dc93          	srai	s9,s1,0x1f
     6c0:	001cdc93          	srli	s9,s9,0x1
     6c4:	01fc8fb3          	add	t6,s9,t6
     6c8:	019fbcb3          	sltu	s9,t6,s9
     6cc:	009c8cb3          	add	s9,s9,s1
     6d0:	001c9c93          	slli	s9,s9,0x1
     6d4:	01ffdf93          	srli	t6,t6,0x1f
     6d8:	01fc8fb3          	add	t6,s9,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6dc:	01ffdc93          	srli	s9,t6,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     6e0:	01f8f4b3          	and	s1,a7,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6e4:	016c8cb3          	add	s9,s9,s6
    return (value >> exponent) + (remainder > threshold);
     6e8:	009cb4b3          	sltu	s1,s9,s1
     6ec:	41efdfb3          	sra	t6,t6,t5
     6f0:	01f484b3          	add	s1,s1,t6
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     6f4:	f8048493          	addi	s1,s1,-128
    if (result > VWW_ACT_MAX) {
     6f8:	0099d463          	bge	s3,s1,700 <layer_axi.constprop.0+0x540>
     6fc:	07f00493          	li	s1,127
    if (result < VWW_ACT_MIN) {
     700:	0124d463          	bge	s1,s2,708 <layer_axi.constprop.0+0x548>
     704:	f8000493          	li	s1,-128
    return (int8_t)result;
     708:	00938023          	sb	s1,0(t2)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     70c:	0042af83          	lw	t6,4(t0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     710:	40000cb7          	lui	s9,0x40000
     714:	00000493          	li	s1,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     718:	01fb8fb3          	add	t6,s7,t6
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     71c:	018f9fb3          	sll	t6,t6,s8
    const int64_t product = (int64_t)value * multiplier;
     720:	02df9d33          	mulh	s10,t6,a3
     724:	02df8fb3          	mul	t6,t6,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     728:	000d5863          	bgez	s10,738 <layer_axi.constprop.0+0x578>
     72c:	c0000cb7          	lui	s9,0xc0000
     730:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     734:	fff00493          	li	s1,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     738:	01fc8fb3          	add	t6,s9,t6
     73c:	019fbcb3          	sltu	s9,t6,s9
     740:	01a484b3          	add	s1,s1,s10
     744:	009c84b3          	add	s1,s9,s1
     748:	41f4dc93          	srai	s9,s1,0x1f
     74c:	001cdc93          	srli	s9,s9,0x1
     750:	01fc8fb3          	add	t6,s9,t6
     754:	019fbcb3          	sltu	s9,t6,s9
     758:	009c8cb3          	add	s9,s9,s1
     75c:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     760:	00812483          	lw	s1,8(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     764:	01ffdf93          	srli	t6,t6,0x1f
     768:	01fc8fb3          	add	t6,s9,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     76c:	01ffdc93          	srli	s9,t6,0x1f
     770:	009c8cb3          	add	s9,s9,s1
    const uint32_t remainder = (uint32_t)value & mask;
     774:	01f874b3          	and	s1,a6,t6
    return (value >> exponent) + (remainder > threshold);
     778:	009cb4b3          	sltu	s1,s9,s1
     77c:	41dfdfb3          	sra	t6,t6,t4
     780:	01f484b3          	add	s1,s1,t6
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     784:	f8048493          	addi	s1,s1,-128
    if (result > VWW_ACT_MAX) {
     788:	0099d463          	bge	s3,s1,790 <layer_axi.constprop.0+0x5d0>
     78c:	07f00493          	li	s1,127
    if (result < VWW_ACT_MIN) {
     790:	0124d463          	bge	s1,s2,798 <layer_axi.constprop.0+0x5d8>
     794:	f8000493          	li	s1,-128
    return (int8_t)result;
     798:	009380a3          	sb	s1,1(t2)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     79c:	00c12d03          	lw	s10,12(sp)
     7a0:	0082af83          	lw	t6,8(t0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     7a4:	40000cb7          	lui	s9,0x40000
     7a8:	00000493          	li	s1,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     7ac:	01fd0fb3          	add	t6,s10,t6
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     7b0:	01012d03          	lw	s10,16(sp)
     7b4:	01af9fb3          	sll	t6,t6,s10
    const int64_t product = (int64_t)value * multiplier;
     7b8:	02ef9d33          	mulh	s10,t6,a4
     7bc:	02ef8fb3          	mul	t6,t6,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     7c0:	000d5863          	bgez	s10,7d0 <layer_axi.constprop.0+0x610>
     7c4:	c0000cb7          	lui	s9,0xc0000
     7c8:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     7cc:	fff00493          	li	s1,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     7d0:	01fc8fb3          	add	t6,s9,t6
     7d4:	019fbcb3          	sltu	s9,t6,s9
     7d8:	01a484b3          	add	s1,s1,s10
     7dc:	009c84b3          	add	s1,s9,s1
     7e0:	41f4dc93          	srai	s9,s1,0x1f
     7e4:	001cdc93          	srli	s9,s9,0x1
     7e8:	01fc8fb3          	add	t6,s9,t6
     7ec:	019fbcb3          	sltu	s9,t6,s9
     7f0:	009c8cb3          	add	s9,s9,s1
     7f4:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7f8:	01412483          	lw	s1,20(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     7fc:	01ffdf93          	srli	t6,t6,0x1f
     800:	01fc8fb3          	add	t6,s9,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     804:	01ffdc93          	srli	s9,t6,0x1f
     808:	009c8cb3          	add	s9,s9,s1
    const uint32_t remainder = (uint32_t)value & mask;
     80c:	01f574b3          	and	s1,a0,t6
    return (value >> exponent) + (remainder > threshold);
     810:	009cb4b3          	sltu	s1,s9,s1
     814:	41cfdfb3          	sra	t6,t6,t3
     818:	01f484b3          	add	s1,s1,t6
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     81c:	f8048493          	addi	s1,s1,-128
    if (result > VWW_ACT_MAX) {
     820:	0099d463          	bge	s3,s1,828 <layer_axi.constprop.0+0x668>
     824:	07f00493          	li	s1,127
    if (result < VWW_ACT_MIN) {
     828:	0124d463          	bge	s1,s2,830 <layer_axi.constprop.0+0x670>
     82c:	f8000493          	li	s1,-128
    return (int8_t)result;
     830:	00938123          	sb	s1,2(t2)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     834:	01812d03          	lw	s10,24(sp)
     838:	00c2af83          	lw	t6,12(t0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     83c:	40000cb7          	lui	s9,0x40000
     840:	00000493          	li	s1,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     844:	01fd0fb3          	add	t6,s10,t6
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     848:	01c12d03          	lw	s10,28(sp)
     84c:	01af9fb3          	sll	t6,t6,s10
    const int64_t product = (int64_t)value * multiplier;
     850:	028f9d33          	mulh	s10,t6,s0
     854:	028f8fb3          	mul	t6,t6,s0
    const int64_t nudge = product >= 0 ? half : 1 - half;
     858:	000d5863          	bgez	s10,868 <layer_axi.constprop.0+0x6a8>
     85c:	c0000cb7          	lui	s9,0xc0000
     860:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     864:	fff00493          	li	s1,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     868:	01fc8fb3          	add	t6,s9,t6
     86c:	019fbcb3          	sltu	s9,t6,s9
     870:	01a484b3          	add	s1,s1,s10
     874:	009c84b3          	add	s1,s9,s1
     878:	41f4dc93          	srai	s9,s1,0x1f
     87c:	001cdc93          	srli	s9,s9,0x1
     880:	01fc8fb3          	add	t6,s9,t6
     884:	019fbcb3          	sltu	s9,t6,s9
     888:	009c8cb3          	add	s9,s9,s1
     88c:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     890:	02012483          	lw	s1,32(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     894:	01ffdf93          	srli	t6,t6,0x1f
     898:	01fc8fb3          	add	t6,s9,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     89c:	01ffdc93          	srli	s9,t6,0x1f
     8a0:	009c8cb3          	add	s9,s9,s1
    const uint32_t remainder = (uint32_t)value & mask;
     8a4:	01f5f4b3          	and	s1,a1,t6
    return (value >> exponent) + (remainder > threshold);
     8a8:	009cb4b3          	sltu	s1,s9,s1
     8ac:	406fdfb3          	sra	t6,t6,t1
     8b0:	01f484b3          	add	s1,s1,t6
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     8b4:	f8048493          	addi	s1,s1,-128
    if (result > VWW_ACT_MAX) {
     8b8:	0099d463          	bge	s3,s1,8c0 <layer_axi.constprop.0+0x700>
     8bc:	07f00493          	li	s1,127
    if (result < VWW_ACT_MIN) {
     8c0:	0124d463          	bge	s1,s2,8c8 <layer_axi.constprop.0+0x708>
     8c4:	f8000493          	li	s1,-128
    return (int8_t)result;
     8c8:	009381a3          	sb	s1,3(t2)
        for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
     8cc:	01028293          	addi	t0,t0,16
     8d0:	0a010f93          	addi	t6,sp,160
     8d4:	01038393          	addi	t2,t2,16
     8d8:	dbf294e3          	bne	t0,t6,680 <layer_axi.constprop.0+0x4c0>
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     8dc:	02412703          	lw	a4,36(sp)
     8e0:	03c12b03          	lw	s6,60(sp)
     8e4:	03012b83          	lw	s7,48(sp)
     8e8:	00470713          	addi	a4,a4,4
     8ec:	02e12223          	sw	a4,36(sp)
     8f0:	03412c03          	lw	s8,52(sp)
     8f4:	04012783          	lw	a5,64(sp)
     8f8:	02412683          	lw	a3,36(sp)
     8fc:	01300713          	li	a4,19
     900:	02078793          	addi	a5,a5,32
     904:	010c0c13          	addi	s8,s8,16
     908:	004b8b93          	addi	s7,s7,4
     90c:	010b0b13          	addi	s6,s6,16
     910:	9ce69ae3          	bne	a3,a4,2e4 <layer_axi.constprop.0+0x124>
        phase_cycles.accumulator_read += requantize_start - read_start;
        phase_cycles.requantize += end - requantize_start;
#endif
    }
    return polls;
}
     914:	0cc12403          	lw	s0,204(sp)
     918:	02812503          	lw	a0,40(sp)
     91c:	0c812483          	lw	s1,200(sp)
     920:	0c412903          	lw	s2,196(sp)
     924:	0c012983          	lw	s3,192(sp)
     928:	0bc12a03          	lw	s4,188(sp)
     92c:	0b812a83          	lw	s5,184(sp)
     930:	0b412b03          	lw	s6,180(sp)
     934:	0b012b83          	lw	s7,176(sp)
     938:	0ac12c03          	lw	s8,172(sp)
     93c:	0a812c83          	lw	s9,168(sp)
     940:	0a412d03          	lw	s10,164(sp)
     944:	0a012d83          	lw	s11,160(sp)
     948:	0d010113          	addi	sp,sp,208
     94c:	00008067          	ret
                return 0;
     950:	02012423          	sw	zero,40(sp)
     954:	fc1ff06f          	j	914 <layer_axi.constprop.0+0x754>

00000958 <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     958:	fc010113          	addi	sp,sp,-64
     95c:	03712023          	sw	s7,32(sp)
     960:	800007b7          	lui	a5,0x80000
     964:	01812e23          	sw	s8,28(sp)
     968:	01912c23          	sw	s9,24(sp)
     96c:	01a12a23          	sw	s10,20(sp)
     970:	01b12823          	sw	s11,16(sp)
     974:	02812e23          	sw	s0,60(sp)
     978:	02912c23          	sw	s1,56(sp)
     97c:	03212a23          	sw	s2,52(sp)
     980:	03312823          	sw	s3,48(sp)
     984:	03412623          	sw	s4,44(sp)
     988:	03512423          	sw	s5,40(sp)
     98c:	03612223          	sw	s6,36(sp)
     990:	88018f13          	addi	t5,gp,-1920 # 80000080 <input_block>
     994:	04078f93          	addi	t6,a5,64 # 80000040 <output_sw>
     998:	8e018b93          	addi	s7,gp,-1824 # 800000e0 <__neorv32_rte_vector_lut>
     99c:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     9a0:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     9a4:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     9a8:	f8000c13          	li	s8,-128
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     9ac:	000027b7          	lui	a5,0x2
     9b0:	64478693          	addi	a3,a5,1604 # 2644 <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     9b4:	000f0b03          	lb	s6,0(t5)
     9b8:	000027b7          	lui	a5,0x2
     9bc:	001f0a83          	lb	s5,1(t5)
     9c0:	002f0a03          	lb	s4,2(t5)
     9c4:	003f0983          	lb	s3,3(t5)
     9c8:	004f0903          	lb	s2,4(t5)
     9cc:	005f0483          	lb	s1,5(t5)
     9d0:	006f0403          	lb	s0,6(t5)
     9d4:	007f0383          	lb	t2,7(t5)
     9d8:	5f478e93          	addi	t4,a5,1524 # 25f4 <vww_shift>
     9dc:	000027b7          	lui	a5,0x2
     9e0:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     9e4:	60478e13          	addi	t3,a5,1540 # 2604 <vww_multiplier>
     9e8:	000f8313          	mv	t1,t6
     9ec:	01e12223          	sw	t5,4(sp)
     9f0:	01f12423          	sw	t6,8(sp)
     9f4:	01012623          	sw	a6,12(sp)
     9f8:	00068583          	lb	a1,0(a3)
     9fc:	00168783          	lb	a5,1(a3)
     a00:	00268803          	lb	a6,2(a3)
     a04:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     a08:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     a0c:	00368603          	lb	a2,3(a3)
     a10:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     a14:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a18:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     a1c:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     a20:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     a24:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a28:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     a2c:	00a585b3          	add	a1,a1,a0
     a30:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a34:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     a38:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     a3c:	03480833          	mul	a6,a6,s4
     a40:	00b787b3          	add	a5,a5,a1
     a44:	ffe68583          	lb	a1,-2(a3)
     a48:	03360633          	mul	a2,a2,s3
     a4c:	00f80833          	add	a6,a6,a5
     a50:	fff68783          	lb	a5,-1(a3)
     a54:	032f0f33          	mul	t5,t5,s2
     a58:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     a5c:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     a60:	02950533          	mul	a0,a0,s1
     a64:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     a68:	fff84613          	not	a2,a6
     a6c:	41f65613          	srai	a2,a2,0x1f
     a70:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     a74:	028585b3          	mul	a1,a1,s0
     a78:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     a7c:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     a80:	027787b3          	mul	a5,a5,t2
     a84:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     a88:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     a8c:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     a90:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     a94:	00085a63          	bgez	a6,aa8 <layer_sw.constprop.0+0x150>
     a98:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     a9c:	01ed1533          	sll	a0,s10,t5
     aa0:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     aa4:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     aa8:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     aac:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     ab0:	02b79633          	mulh	a2,a5,a1
     ab4:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     ab8:	00064663          	bltz	a2,ac4 <layer_sw.constprop.0+0x16c>
     abc:	40000737          	lui	a4,0x40000
     ac0:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     ac4:	00f707b3          	add	a5,a4,a5
     ac8:	00e7b733          	sltu	a4,a5,a4
     acc:	00cf8633          	add	a2,t6,a2
     ad0:	00c705b3          	add	a1,a4,a2
     ad4:	41f5d613          	srai	a2,a1,0x1f
     ad8:	00165613          	srli	a2,a2,0x1
     adc:	00f607b3          	add	a5,a2,a5
     ae0:	00c7b633          	sltu	a2,a5,a2
     ae4:	00b60633          	add	a2,a2,a1
     ae8:	01f7d713          	srli	a4,a5,0x1f
     aec:	00161613          	slli	a2,a2,0x1
     af0:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     af4:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     af8:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     afc:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     b00:	41e75733          	sra	a4,a4,t5
     b04:	00a7b7b3          	sltu	a5,a5,a0
     b08:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     b0c:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     b10:	00fcd463          	bge	s9,a5,b18 <layer_sw.constprop.0+0x1c0>
     b14:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     b18:	0187d463          	bge	a5,s8,b20 <layer_sw.constprop.0+0x1c8>
     b1c:	f8000793          	li	a5,-128
    return (int8_t)result;
     b20:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     b24:	00130313          	addi	t1,t1,1
     b28:	ed7898e3          	bne	a7,s7,9f8 <layer_sw.constprop.0+0xa0>
    for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
     b2c:	00c12803          	lw	a6,12(sp)
     b30:	00412f03          	lw	t5,4(sp)
     b34:	00812f83          	lw	t6,8(sp)
     b38:	01080813          	addi	a6,a6,16
     b3c:	04000793          	li	a5,64
     b40:	008f0f13          	addi	t5,t5,8
     b44:	010f8f93          	addi	t6,t6,16
     b48:	e6f812e3          	bne	a6,a5,9ac <layer_sw.constprop.0+0x54>
}
     b4c:	03c12403          	lw	s0,60(sp)
     b50:	03812483          	lw	s1,56(sp)
     b54:	03412903          	lw	s2,52(sp)
     b58:	03012983          	lw	s3,48(sp)
     b5c:	02c12a03          	lw	s4,44(sp)
     b60:	02812a83          	lw	s5,40(sp)
     b64:	02412b03          	lw	s6,36(sp)
     b68:	02012b83          	lw	s7,32(sp)
     b6c:	01c12c03          	lw	s8,28(sp)
     b70:	01812c83          	lw	s9,24(sp)
     b74:	01412d03          	lw	s10,20(sp)
     b78:	01012d83          	lw	s11,16(sp)
     b7c:	04010113          	addi	sp,sp,64
     b80:	00008067          	ret

00000b84 <main>:

static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

int main(void) {
     b84:	f6010113          	addi	sp,sp,-160
     b88:	08112e23          	sw	ra,156(sp)
     b8c:	08812c23          	sw	s0,152(sp)
     b90:	08912a23          	sw	s1,148(sp)
     b94:	09212823          	sw	s2,144(sp)
     b98:	09312623          	sw	s3,140(sp)
     b9c:	09412423          	sw	s4,136(sp)
     ba0:	09512223          	sw	s5,132(sp)
     ba4:	09612023          	sw	s6,128(sp)
     ba8:	07712e23          	sw	s7,124(sp)
     bac:	07812c23          	sw	s8,120(sp)
     bb0:	07912a23          	sw	s9,116(sp)
     bb4:	07a12823          	sw	s10,112(sp)
     bb8:	07b12623          	sw	s11,108(sp)
    neorv32_rte_setup();
     bbc:	03c010ef          	jal	1bf8 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     bc0:	000055b7          	lui	a1,0x5
     bc4:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     bc8:	00000613          	li	a2,0
     bcc:	fff50537          	lui	a0,0xfff50
     bd0:	0dc010ef          	jal	1cac <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     bd4:	00100793          	li	a5,1
     bd8:	3207b073          	csrc	mcountinhibit,a5
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     bdc:	00006437          	lui	s0,0x6
     be0:	00007937          	lui	s2,0x7
     be4:	ffffe4b7          	lui	s1,0xffffe
     be8:	000052b7          	lui	t0,0x5
     bec:	00007f37          	lui	t5,0x7
     bf0:	00005eb7          	lui	t4,0x5
     bf4:	ffffee37          	lui	t3,0xffffe
     bf8:	ffffb337          	lui	t1,0xffffb
     bfc:	0000a8b7          	lui	a7,0xa
     c00:	ffffa837          	lui	a6,0xffffa
     c04:	ffffc537          	lui	a0,0xffffc
     c08:	0000a637          	lui	a2,0xa
     c0c:	ffff56b7          	lui	a3,0xffff5
     c10:	00001737          	lui	a4,0x1
     c14:	8a018793          	addi	a5,gp,-1888 # 800000a0 <corrected_bias>
     c18:	b5890913          	addi	s2,s2,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     c1c:	c5648493          	addi	s1,s1,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     c20:	05e40f93          	addi	t6,s0,94 # 605e <__neorv32_rom_size+0x205e>
     c24:	ab440593          	addi	a1,s0,-1356
     c28:	3c930313          	addi	t1,t1,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     c2c:	cf340413          	addi	s0,s0,-781
     c30:	2ab68693          	addi	a3,a3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     c34:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     c38:	cc628293          	addi	t0,t0,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     c3c:	eedf0f13          	addi	t5,t5,-275 # 6eed <__neorv32_rom_size+0x2eed>
     c40:	12ee8e93          	addi	t4,t4,302 # 512e <__neorv32_rom_size+0x112e>
     c44:	adae0e13          	addi	t3,t3,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     c48:	c7088893          	addi	a7,a7,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     c4c:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     c50:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     c54:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     c58:	0127a023          	sw	s2,0(a5)
     c5c:	0097a223          	sw	s1,4(a5)
     c60:	0087a423          	sw	s0,8(a5)
     c64:	0267a023          	sw	t1,32(a5)
     c68:	02d7ac23          	sw	a3,56(a5)
     c6c:	02e7ae23          	sw	a4,60(a5)
     c70:	0057a623          	sw	t0,12(a5)
     c74:	01f7a823          	sw	t6,16(a5)
     c78:	01e7aa23          	sw	t5,20(a5)
     c7c:	01d7ac23          	sw	t4,24(a5)
     c80:	01c7ae23          	sw	t3,28(a5)
     c84:	0317a223          	sw	a7,36(a5)
     c88:	0307a423          	sw	a6,40(a5)
     c8c:	02a7a623          	sw	a0,44(a5)
     c90:	02b7a823          	sw	a1,48(a5)
     c94:	02c7aa23          	sw	a2,52(a5)
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    prepare_bias();

    struct timing sw = {.min = UINT32_MAX};
    struct timing axi = {.min = UINT32_MAX};
     c98:	fff00793          	li	a5,-1
    struct timing empty = {.min = UINT32_MAX};
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
     c9c:	811ca9b7          	lui	s3,0x811ca
    struct timing axi = {.min = UINT32_MAX};
     ca0:	04f12223          	sw	a5,68(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     ca4:	001967b7          	lui	a5,0x196
    struct timing empty = {.min = UINT32_MAX};
     ca8:	fff00693          	li	a3,-1
    uint32_t axi_hash = FNV_OFFSET;
     cac:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     cb0:	7feb3437          	lui	s0,0x7feb3
     cb4:	8a018713          	addi	a4,gp,-1888 # 800000a0 <corrected_bias>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     cb8:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    struct timing empty = {.min = UINT32_MAX};
     cbc:	02d12223          	sw	a3,36(sp)
    struct timing sw = {.min = UINT32_MAX};
     cc0:	02d12a23          	sw	a3,52(sp)
     cc4:	00e12c23          	sw	a4,24(sp)
            state *= UINT32_C(0x7feb352d);
     cc8:	52d40413          	addi	s0,s0,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     ccc:	00f12e23          	sw	a5,28(sp)
    struct timing axi = {.min = UINT32_MAX};
     cd0:	02012823          	sw	zero,48(sp)
    struct timing sw = {.min = UINT32_MAX};
     cd4:	02012c23          	sw	zero,56(sp)
    struct timing empty = {.min = UINT32_MAX};
     cd8:	02012423          	sw	zero,40(sp)
    struct timing sw = {.min = UINT32_MAX};
     cdc:	02012623          	sw	zero,44(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
     ce0:	04012a23          	sw	zero,84(sp)
    int8_t first_sw = 0;
     ce4:	04012c23          	sw	zero,88(sp)
    uint32_t first_mismatch = 0;
     ce8:	04012e23          	sw	zero,92(sp)
    uint32_t mismatches = 0;
     cec:	00000913          	li	s2,0
    uint32_t total_polls = 0;
     cf0:	02012e23          	sw	zero,60(sp)
    struct timing empty = {.min = UINT32_MAX};
     cf4:	02012023          	sw	zero,32(sp)
    struct timing axi = {.min = UINT32_MAX};
     cf8:	04012023          	sw	zero,64(sp)
     cfc:	00000313          	li	t1,0
     d00:	00098493          	mv	s1,s3
    for (uint32_t row = 0; row < 4; ++row) {
     d04:	032cc7b7          	lui	a5,0x32cc
     d08:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     d0c:	02f307b3          	mul	a5,t1,a5
     d10:	00231693          	slli	a3,t1,0x2
     d14:	3c6ef737          	lui	a4,0x3c6ef
     d18:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     d1c:	04d12423          	sw	a3,72(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d20:	00986637          	lui	a2,0x986
     d24:	00b1d6b7          	lui	a3,0xb1d
     d28:	0032ddb7          	lui	s11,0x32d
     d2c:	004c3d37          	lui	s10,0x4c3
     d30:	0065acb7          	lui	s9,0x65a
     d34:	00e787b3          	add	a5,a5,a4
     d38:	007f0c37          	lui	s8,0x7f0
     d3c:	44e60613          	addi	a2,a2,1102 # 98644e <__neorv32_rom_size+0x98244e>
     d40:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     d44:	00cb3e37          	lui	t3,0xcb3
int main(void) {
     d48:	00231393          	slli	t2,t1,0x2
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d4c:	c1ad8d93          	addi	s11,s11,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     d50:	227d0d13          	addi	s10,s10,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     d54:	834c8c93          	addi	s9,s9,-1996 # 659834 <__neorv32_rom_size+0x655834>
     d58:	e41c0c13          	addi	s8,s8,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     d5c:	00c12823          	sw	a2,16(sp)
     d60:	00d12a23          	sw	a3,20(sp)
    for (uint32_t row = 0; row < 4; ++row) {
     d64:	068e0e13          	addi	t3,t3,104 # cb3068 <__neorv32_rom_size+0xcaf068>
     d68:	88018713          	addi	a4,gp,-1920 # 80000080 <input_block>
     d6c:	04612623          	sw	t1,76(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d70:	01c12683          	lw	a3,28(sp)
     d74:	01b788b3          	add	a7,a5,s11
     d78:	01a78833          	add	a6,a5,s10
     d7c:	00d78333          	add	t1,a5,a3
     d80:	01012683          	lw	a3,16(sp)
     d84:	01978533          	add	a0,a5,s9
     d88:	018785b3          	add	a1,a5,s8
     d8c:	00d78633          	add	a2,a5,a3
     d90:	01412683          	lw	a3,20(sp)
            state ^= state >> 16;
     d94:	0107de93          	srli	t4,a5,0x10
     d98:	01035b93          	srli	s7,t1,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d9c:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
     da0:	0108db13          	srli	s6,a7,0x10
     da4:	01085a93          	srli	s5,a6,0x10
     da8:	01055a13          	srli	s4,a0,0x10
     dac:	0105d293          	srli	t0,a1,0x10
     db0:	01065f93          	srli	t6,a2,0x10
     db4:	0106df13          	srli	t5,a3,0x10
     db8:	00feceb3          	xor	t4,t4,a5
     dbc:	006bc333          	xor	t1,s7,t1
     dc0:	011b48b3          	xor	a7,s6,a7
     dc4:	010ac833          	xor	a6,s5,a6
     dc8:	00aa4533          	xor	a0,s4,a0
     dcc:	00b2c5b3          	xor	a1,t0,a1
     dd0:	00cfc633          	xor	a2,t6,a2
     dd4:	00df46b3          	xor	a3,t5,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     dd8:	40038a63          	beqz	t2,11ec <main+0x668>
            state *= UINT32_C(0x7feb352d);
     ddc:	028e8fb3          	mul	t6,t4,s0
     de0:	02830f33          	mul	t5,t1,s0
            state ^= state >> 15;
     de4:	00ffde93          	srli	t4,t6,0xf
     de8:	01feceb3          	xor	t4,t4,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dec:	018ede93          	srli	t4,t4,0x18
            input[row * 8U + channel] = pixel == 0U
     df0:	f80e8e93          	addi	t4,t4,-128
            state *= UINT32_C(0x7feb352d);
     df4:	02888fb3          	mul	t6,a7,s0
            state ^= state >> 15;
     df8:	00ff5313          	srli	t1,t5,0xf
     dfc:	01e34333          	xor	t1,t1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e00:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     e04:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     e08:	02880f33          	mul	t5,a6,s0
            state ^= state >> 15;
     e0c:	00ffd893          	srli	a7,t6,0xf
     e10:	01f8c8b3          	xor	a7,a7,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e14:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     e18:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     e1c:	02850fb3          	mul	t6,a0,s0
            state ^= state >> 15;
     e20:	00ff5813          	srli	a6,t5,0xf
     e24:	01e84833          	xor	a6,a6,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e28:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     e2c:	f8080813          	addi	a6,a6,-128
            state *= UINT32_C(0x7feb352d);
     e30:	02858f33          	mul	t5,a1,s0
            state ^= state >> 15;
     e34:	00ffd513          	srli	a0,t6,0xf
     e38:	01f54533          	xor	a0,a0,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e3c:	01855513          	srli	a0,a0,0x18
            input[row * 8U + channel] = pixel == 0U
     e40:	f8050513          	addi	a0,a0,-128
            state *= UINT32_C(0x7feb352d);
     e44:	02860fb3          	mul	t6,a2,s0
            state ^= state >> 15;
     e48:	00ff5593          	srli	a1,t5,0xf
     e4c:	01e5c5b3          	xor	a1,a1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e50:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     e54:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     e58:	02868f33          	mul	t5,a3,s0
            state ^= state >> 15;
     e5c:	00ffd613          	srli	a2,t6,0xf
     e60:	01f64633          	xor	a2,a2,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e64:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     e68:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     e6c:	00ff5693          	srli	a3,t5,0xf
     e70:	01e6c6b3          	xor	a3,a3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e74:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     e78:	f8068693          	addi	a3,a3,-128
     e7c:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     e80:	01812683          	lw	a3,24(sp)
            input[row * 8U + channel] = pixel == 0U
     e84:	01d70023          	sb	t4,0(a4)
     e88:	006700a3          	sb	t1,1(a4)
     e8c:	01170123          	sb	a7,2(a4)
     e90:	010701a3          	sb	a6,3(a4)
     e94:	00a70223          	sb	a0,4(a4)
     e98:	00b702a3          	sb	a1,5(a4)
     e9c:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     ea0:	00870713          	addi	a4,a4,8
     ea4:	00138393          	addi	t2,t2,1
     ea8:	01c787b3          	add	a5,a5,t3
     eac:	ecd712e3          	bne	a4,a3,d70 <main+0x1ec>
    __asm__ volatile ("" ::: "memory");
     eb0:	04c12303          	lw	t1,76(sp)
     eb4:	00612823          	sw	t1,16(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     eb8:	434000ef          	jal	12ec <neorv32_cpu_get_cycle>
     ebc:	00050b13          	mv	s6,a0
     ec0:	00b12a23          	sw	a1,20(sp)
     ec4:	428000ef          	jal	12ec <neorv32_cpu_get_cycle>
     ec8:	00050a93          	mv	s5,a0
     ecc:	04b12623          	sw	a1,76(sp)
     ed0:	41c000ef          	jal	12ec <neorv32_cpu_get_cycle>
     ed4:	00050b93          	mv	s7,a0
     ed8:	00058d93          	mv	s11,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw);
     edc:	a7dff0ef          	jal	958 <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     ee0:	40c000ef          	jal	12ec <neorv32_cpu_get_cycle>
     ee4:	00050c93          	mv	s9,a0
     ee8:	04b12823          	sw	a1,80(sp)
     eec:	400000ef          	jal	12ec <neorv32_cpu_get_cycle>
     ef0:	00050c13          	mv	s8,a0
     ef4:	00058d13          	mv	s10,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi);
     ef8:	ac8ff0ef          	jal	1c0 <layer_axi.constprop.0>
     efc:	00050a13          	mv	s4,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     f00:	3ec000ef          	jal	12ec <neorv32_cpu_get_cycle>
        const uint64_t axi_cycles = read_cycles() - axi_start;

        if (polls == 0U) {
     f04:	01012303          	lw	t1,16(sp)
     f08:	320a0263          	beqz	s4,122c <main+0x6a8>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     f0c:	05012783          	lw	a5,80(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     f10:	41a586b3          	sub	a3,a1,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     f14:	04c12703          	lw	a4,76(sp)
     f18:	01412583          	lw	a1,20(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     f1c:	417c8bb3          	sub	s7,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     f20:	41850c33          	sub	s8,a0,s8
        const uint64_t sw_cycles = read_cycles() - sw_start;
     f24:	017cb833          	sltu	a6,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     f28:	01853533          	sltu	a0,a0,s8
        const uint64_t empty_cycles = read_cycles() - empty_start;
     f2c:	416a8b33          	sub	s6,s5,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     f30:	41b787b3          	sub	a5,a5,s11
        const uint64_t empty_cycles = read_cycles() - empty_start;
     f34:	016ab633          	sltu	a2,s5,s6
     f38:	40b70733          	sub	a4,a4,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;
     f3c:	410787b3          	sub	a5,a5,a6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     f40:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     f44:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     f48:	000b8593          	mv	a1,s7
     f4c:	00078613          	mv	a2,a5
     f50:	2cf6f063          	bgeu	a3,a5,1210 <main+0x68c>
     f54:	000c0593          	mv	a1,s8
     f58:	00068613          	mv	a2,a3
     f5c:	22c77663          	bgeu	a4,a2,1188 <main+0x604>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f60:	00eb6633          	or	a2,s6,a4
     f64:	22060663          	beqz	a2,1190 <main+0x60c>
     f68:	02012603          	lw	a2,32(sp)
     f6c:	fff64613          	not	a2,a2
     f70:	22071063          	bnez	a4,1190 <main+0x60c>
     f74:	21666e63          	bltu	a2,s6,1190 <main+0x60c>
    timing->total += cycles;
     f78:	02012703          	lw	a4,32(sp)
     f7c:	01670733          	add	a4,a4,s6
     f80:	02e12023          	sw	a4,32(sp)
    if (cycles < timing->min) {
     f84:	02412703          	lw	a4,36(sp)
     f88:	00eb7463          	bgeu	s6,a4,f90 <main+0x40c>
     f8c:	03612223          	sw	s6,36(sp)
    if (cycles > timing->max) {
     f90:	02812703          	lw	a4,40(sp)
     f94:	01677463          	bgeu	a4,s6,f9c <main+0x418>
     f98:	03612423          	sw	s6,40(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f9c:	00fbe733          	or	a4,s7,a5
     fa0:	1e070863          	beqz	a4,1190 <main+0x60c>
     fa4:	02c12703          	lw	a4,44(sp)
     fa8:	fff74713          	not	a4,a4
     fac:	1e079263          	bnez	a5,1190 <main+0x60c>
     fb0:	1f776063          	bltu	a4,s7,1190 <main+0x60c>
    timing->total += cycles;
     fb4:	02c12783          	lw	a5,44(sp)
     fb8:	017787b3          	add	a5,a5,s7
     fbc:	02f12623          	sw	a5,44(sp)
    if (cycles < timing->min) {
     fc0:	03412783          	lw	a5,52(sp)
     fc4:	00fbf463          	bgeu	s7,a5,fcc <main+0x448>
     fc8:	03712a23          	sw	s7,52(sp)
    if (cycles > timing->max) {
     fcc:	03812783          	lw	a5,56(sp)
     fd0:	0177f463          	bgeu	a5,s7,fd8 <main+0x454>
     fd4:	03712c23          	sw	s7,56(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     fd8:	00dc67b3          	or	a5,s8,a3
     fdc:	1a078a63          	beqz	a5,1190 <main+0x60c>
     fe0:	03012783          	lw	a5,48(sp)
     fe4:	fff7c793          	not	a5,a5
     fe8:	1a069463          	bnez	a3,1190 <main+0x60c>
     fec:	1b87e263          	bltu	a5,s8,1190 <main+0x60c>
    timing->total += cycles;
     ff0:	03012783          	lw	a5,48(sp)
     ff4:	018787b3          	add	a5,a5,s8
     ff8:	02f12823          	sw	a5,48(sp)
    if (cycles < timing->min) {
     ffc:	04412783          	lw	a5,68(sp)
    1000:	22fc6263          	bltu	s8,a5,1224 <main+0x6a0>
    if (cycles > timing->max) {
    1004:	04012783          	lw	a5,64(sp)
    1008:	2187ea63          	bltu	a5,s8,121c <main+0x698>
            !record_timing(&empty, empty_cycles) || !record_timing(&sw, sw_cycles) ||
            !record_timing(&axi, axi_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
            break;
        }
        total_polls += polls;
    100c:	03c12783          	lw	a5,60(sp)
    1010:	05412e03          	lw	t3,84(sp)
    1014:	05812e83          	lw	t4,88(sp)
    1018:	014787b3          	add	a5,a5,s4
    101c:	02f12e23          	sw	a5,60(sp)
        for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    1020:	05c12f03          	lw	t5,92(sp)
    1024:	800007b7          	lui	a5,0x80000
    1028:	04078793          	addi	a5,a5,64 # 80000040 <output_sw>
    102c:	00631893          	slli	a7,t1,0x6
    1030:	800005b7          	lui	a1,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1034:	01000537          	lui	a0,0x1000
    1038:	04078813          	addi	a6,a5,64
    103c:	40f888b3          	sub	a7,a7,a5
    1040:	00058593          	mv	a1,a1
    1044:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    1048:	00078703          	lb	a4,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
    104c:	00058683          	lb	a3,0(a1) # 80000000 <output_axi>
        for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    1050:	00158593          	addi	a1,a1,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1054:	0ff77613          	zext.b	a2,a4
    1058:	009644b3          	xor	s1,a2,s1
    105c:	0ff6f613          	zext.b	a2,a3
    1060:	013649b3          	xor	s3,a2,s3
    1064:	02a484b3          	mul	s1,s1,a0
    1068:	02a989b3          	mul	s3,s3,a0
            if (output_sw[i] != output_axi[i]) {
    106c:	00e68c63          	beq	a3,a4,1084 <main+0x500>
                if (mismatches == 0U) {
    1070:	00091863          	bnez	s2,1080 <main+0x4fc>
                    first_mismatch = block * BLOCK_OUTPUTS + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
    1074:	00068e13          	mv	t3,a3
                    first_sw = output_sw[i];
    1078:	00070e93          	mv	t4,a4
                    first_mismatch = block * BLOCK_OUTPUTS + i;
    107c:	00f88f33          	add	t5,a7,a5
                }
                ++mismatches;
    1080:	00190913          	addi	s2,s2,1
        for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    1084:	00178793          	addi	a5,a5,1
    1088:	fcf810e3          	bne	a6,a5,1048 <main+0x4c4>
    for (; block < VWW_BLOCKS; ++block) {
    108c:	05c12a23          	sw	t3,84(sp)
    1090:	05d12c23          	sw	t4,88(sp)
    1094:	05e12e23          	sw	t5,92(sp)
    1098:	00130313          	addi	t1,t1,1
    109c:	01000793          	li	a5,16
    10a0:	c6f312e3          	bne	t1,a5,d04 <main+0x180>
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
    10a4:	04000793          	li	a5,64
    10a8:	04f12423          	sw	a5,72(sp)
    10ac:	00030e13          	mv	t3,t1
    10b0:	00048813          	mv	a6,s1
    10b4:	01203433          	snez	s0,s2
    if (mismatches != 0U) {
    10b8:	10091263          	bnez	s2,11bc <main+0x638>
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    10bc:	03c12783          	lw	a5,60(sp)
    10c0:	04812883          	lw	a7,72(sp)
    10c4:	01012023          	sw	a6,0(sp)
    10c8:	00f12423          	sw	a5,8(sp)
    10cc:	03012803          	lw	a6,48(sp)
    10d0:	02c12783          	lw	a5,44(sp)
    10d4:	000025b7          	lui	a1,0x2
    10d8:	006e1693          	slli	a3,t3,0x6
    10dc:	000e0613          	mv	a2,t3
    10e0:	01312223          	sw	s3,4(sp)
    10e4:	00090713          	mv	a4,s2
    10e8:	25458593          	addi	a1,a1,596 # 2254 <__fini_array_end+0x54>
    10ec:	fff50537          	lui	a0,0xfff50
    10f0:	048010ef          	jal	2138 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    10f4:	04012783          	lw	a5,64(sp)
    10f8:	04412703          	lw	a4,68(sp)
    10fc:	03812683          	lw	a3,56(sp)
    1100:	03412603          	lw	a2,52(sp)
    1104:	000025b7          	lui	a1,0x2
    1108:	27c58593          	addi	a1,a1,636 # 227c <__fini_array_end+0x7c>
    110c:	fff50537          	lui	a0,0xfff50
    1110:	028010ef          	jal	2138 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    1114:	02812703          	lw	a4,40(sp)
    1118:	02412683          	lw	a3,36(sp)
    111c:	02012603          	lw	a2,32(sp)
    1120:	000025b7          	lui	a1,0x2
    1124:	29858593          	addi	a1,a1,664 # 2298 <__fini_array_end+0x98>
    1128:	fff50537          	lui	a0,0xfff50
    112c:	00c010ef          	jal	2138 <neorv32_uart_printf>
    neorv32_uart0_puts("END_VWW_AXI\n");
    1130:	000025b7          	lui	a1,0x2
    1134:	2ac58593          	addi	a1,a1,684 # 22ac <__fini_array_end+0xac>
    1138:	fff50537          	lui	a0,0xfff50
    113c:	409000ef          	jal	1d44 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    1140:	80000537          	lui	a0,0x80000
    1144:	1bc000ef          	jal	1300 <neorv32_gpio_port_set>
}
    1148:	09c12083          	lw	ra,156(sp)
    114c:	00040513          	mv	a0,s0
    1150:	09812403          	lw	s0,152(sp)
    1154:	09412483          	lw	s1,148(sp)
    1158:	09012903          	lw	s2,144(sp)
    115c:	08c12983          	lw	s3,140(sp)
    1160:	08812a03          	lw	s4,136(sp)
    1164:	08412a83          	lw	s5,132(sp)
    1168:	08012b03          	lw	s6,128(sp)
    116c:	07c12b83          	lw	s7,124(sp)
    1170:	07812c03          	lw	s8,120(sp)
    1174:	07412c83          	lw	s9,116(sp)
    1178:	07012d03          	lw	s10,112(sp)
    117c:	06c12d83          	lw	s11,108(sp)
    1180:	0a010113          	addi	sp,sp,160
    1184:	00008067          	ret
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1188:	00e61463          	bne	a2,a4,1190 <main+0x60c>
    118c:	dcbb6ae3          	bltu	s6,a1,f60 <main+0x3dc>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    1190:	000025b7          	lui	a1,0x2
    1194:	00912a23          	sw	s1,20(sp)
    1198:	21858593          	addi	a1,a1,536 # 2218 <__fini_array_end+0x18>
    119c:	00030613          	mv	a2,t1
    11a0:	00612823          	sw	t1,16(sp)
    11a4:	fff50537          	lui	a0,0xfff50
    11a8:	791000ef          	jal	2138 <neorv32_uart_printf>
            break;
    11ac:	01012e03          	lw	t3,16(sp)
    11b0:	01412803          	lw	a6,20(sp)
    11b4:	00100413          	li	s0,1
    if (mismatches != 0U) {
    11b8:	f00902e3          	beqz	s2,10bc <main+0x538>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    11bc:	05412703          	lw	a4,84(sp)
    11c0:	05812683          	lw	a3,88(sp)
    11c4:	05c12603          	lw	a2,92(sp)
    11c8:	000025b7          	lui	a1,0x2
    11cc:	23458593          	addi	a1,a1,564 # 2234 <__fini_array_end+0x34>
    11d0:	fff50537          	lui	a0,0xfff50
    11d4:	01012a23          	sw	a6,20(sp)
    11d8:	01c12823          	sw	t3,16(sp)
    11dc:	75d000ef          	jal	2138 <neorv32_uart_printf>
    11e0:	01412803          	lw	a6,20(sp)
    11e4:	01012e03          	lw	t3,16(sp)
    11e8:	ed5ff06f          	j	10bc <main+0x538>
            input[row * 8U + channel] = pixel == 0U
    11ec:	f8000e93          	li	t4,-128
    11f0:	000e8313          	mv	t1,t4
    11f4:	000e8893          	mv	a7,t4
    11f8:	000e8813          	mv	a6,t4
    11fc:	000e8513          	mv	a0,t4
    1200:	000e8593          	mv	a1,t4
    1204:	000e8613          	mv	a2,t4
    1208:	000e8693          	mv	a3,t4
    120c:	c71ff06f          	j	e7c <main+0x2f8>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1210:	d4d796e3          	bne	a5,a3,f5c <main+0x3d8>
    1214:	d57c74e3          	bgeu	s8,s7,f5c <main+0x3d8>
    1218:	d3dff06f          	j	f54 <main+0x3d0>
    if (cycles > timing->max) {
    121c:	05812023          	sw	s8,64(sp)
    1220:	dedff06f          	j	100c <main+0x488>
    if (cycles < timing->min) {
    1224:	05812223          	sw	s8,68(sp)
    1228:	dddff06f          	j	1004 <main+0x480>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    122c:	000025b7          	lui	a1,0x2
    1230:	00912a23          	sw	s1,20(sp)
    1234:	20058593          	addi	a1,a1,512 # 2200 <__fini_array_end>
    1238:	00030613          	mv	a2,t1
    123c:	f69ff06f          	j	11a4 <main+0x620>

00001240 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1240:	000027b7          	lui	a5,0x2
    1244:	2bc78793          	addi	a5,a5,700 # 22bc <__fini_array_end+0xbc>
    1248:	0047a683          	lw	a3,4(a5)
    124c:	0087a703          	lw	a4,8(a5)
    1250:	0007a803          	lw	a6,0(a5)
    1254:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1258:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    125c:	00d12823          	sw	a3,16(sp)
    1260:	00e12a23          	sw	a4,20(sp)
    1264:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1268:	00012e23          	sw	zero,28(sp)
    126c:	02012023          	sw	zero,32(sp)
    1270:	02012223          	sw	zero,36(sp)
    1274:	02012423          	sw	zero,40(sp)
    1278:	02012623          	sw	zero,44(sp)
    127c:	02012823          	sw	zero,48(sp)
    1280:	02012a23          	sw	zero,52(sp)
    1284:	02012c23          	sw	zero,56(sp)
    1288:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    128c:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1290:	ffe60693          	addi	a3,a2,-2
    1294:	00e00793          	li	a5,14
    1298:	03f10713          	addi	a4,sp,63
    129c:	04d7e263          	bltu	a5,a3,12e0 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    12a0:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    12a4:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    12a8:	00058693          	mv	a3,a1
    num /= base;
    12ac:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    12b0:	00f107b3          	add	a5,sp,a5
    12b4:	00c7c783          	lbu	a5,12(a5)
    12b8:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    12bc:	fec6f2e3          	bgeu	a3,a2,12a0 <neorv32_aux_itoa+0x60>
    12c0:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    12c4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    12c8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    12cc:	00070663          	beqz	a4,12d8 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    12d0:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    12d4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    12d8:	04010713          	addi	a4,sp,64
    12dc:	fef714e3          	bne	a4,a5,12c4 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    12e0:	00050023          	sb	zero,0(a0)
}
    12e4:	04010113          	addi	sp,sp,64
    12e8:	00008067          	ret

000012ec <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    12ec:	c80027f3          	rdcycleh	a5
    12f0:	c0002573          	rdcycle	a0
    12f4:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    12f8:	fef59ae3          	bne	a1,a5,12ec <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    12fc:	00008067          	ret

00001300 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1300:	fffc07b7          	lui	a5,0xfffc0
    1304:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    1308:	00008067          	ret

0000130c <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    130c:	34011073          	csrw	mscratch,sp
    1310:	f8010113          	addi	sp,sp,-128
    1314:	00112223          	sw	ra,4(sp)
    1318:	340110f3          	csrrw	ra,mscratch,sp
    131c:	00112423          	sw	ra,8(sp)
    1320:	00312623          	sw	gp,12(sp)
    1324:	00412823          	sw	tp,16(sp)
    1328:	00512a23          	sw	t0,20(sp)
    132c:	00612c23          	sw	t1,24(sp)
    1330:	00712e23          	sw	t2,28(sp)
    1334:	02812023          	sw	s0,32(sp)
    1338:	02912223          	sw	s1,36(sp)
    133c:	02a12423          	sw	a0,40(sp)
    1340:	02b12623          	sw	a1,44(sp)
    1344:	02c12823          	sw	a2,48(sp)
    1348:	02d12a23          	sw	a3,52(sp)
    134c:	02e12c23          	sw	a4,56(sp)
    1350:	02f12e23          	sw	a5,60(sp)
    1354:	05012023          	sw	a6,64(sp)
    1358:	05112223          	sw	a7,68(sp)
    135c:	05212423          	sw	s2,72(sp)
    1360:	05312623          	sw	s3,76(sp)
    1364:	05412823          	sw	s4,80(sp)
    1368:	05512a23          	sw	s5,84(sp)
    136c:	05612c23          	sw	s6,88(sp)
    1370:	05712e23          	sw	s7,92(sp)
    1374:	07812023          	sw	s8,96(sp)
    1378:	07912223          	sw	s9,100(sp)
    137c:	07a12423          	sw	s10,104(sp)
    1380:	07b12623          	sw	s11,108(sp)
    1384:	07c12823          	sw	t3,112(sp)
    1388:	07d12a23          	sw	t4,116(sp)
    138c:	07e12c23          	sw	t5,120(sp)
    1390:	07f12e23          	sw	t6,124(sp)
    1394:	34202573          	csrr	a0,mcause
    1398:	01855593          	srli	a1,a0,0x18
    139c:	01f57613          	andi	a2,a0,31
    13a0:	00261613          	slli	a2,a2,0x2
    13a4:	00b60633          	add	a2,a2,a1
    13a8:	7ffff517          	auipc	a0,0x7ffff
    13ac:	d3850513          	addi	a0,a0,-712 # 800000e0 <__neorv32_rte_vector_lut>
    13b0:	00a60633          	add	a2,a2,a0
    13b4:	00062603          	lw	a2,0(a2)
    13b8:	000600e7          	jalr	a2
    13bc:	34202573          	csrr	a0,mcause
    13c0:	00054c63          	bltz	a0,13d8 <__neorv32_rte_core+0xcc>
    13c4:	00100593          	li	a1,1
    13c8:	00b50863          	beq	a0,a1,13d8 <__neorv32_rte_core+0xcc>
    13cc:	341025f3          	csrr	a1,mepc
    13d0:	00458513          	addi	a0,a1,4
    13d4:	34151073          	csrw	mepc,a0
    13d8:	00412083          	lw	ra,4(sp)
    13dc:	00c12183          	lw	gp,12(sp)
    13e0:	01012203          	lw	tp,16(sp)
    13e4:	01412283          	lw	t0,20(sp)
    13e8:	01812303          	lw	t1,24(sp)
    13ec:	01c12383          	lw	t2,28(sp)
    13f0:	02012403          	lw	s0,32(sp)
    13f4:	02412483          	lw	s1,36(sp)
    13f8:	02812503          	lw	a0,40(sp)
    13fc:	02c12583          	lw	a1,44(sp)
    1400:	03012603          	lw	a2,48(sp)
    1404:	03412683          	lw	a3,52(sp)
    1408:	03812703          	lw	a4,56(sp)
    140c:	03c12783          	lw	a5,60(sp)
    1410:	04012803          	lw	a6,64(sp)
    1414:	04412883          	lw	a7,68(sp)
    1418:	04812903          	lw	s2,72(sp)
    141c:	04c12983          	lw	s3,76(sp)
    1420:	05012a03          	lw	s4,80(sp)
    1424:	05412a83          	lw	s5,84(sp)
    1428:	05812b03          	lw	s6,88(sp)
    142c:	05c12b83          	lw	s7,92(sp)
    1430:	06012c03          	lw	s8,96(sp)
    1434:	06412c83          	lw	s9,100(sp)
    1438:	06812d03          	lw	s10,104(sp)
    143c:	06c12d83          	lw	s11,108(sp)
    1440:	07012e03          	lw	t3,112(sp)
    1444:	07412e83          	lw	t4,116(sp)
    1448:	07812f03          	lw	t5,120(sp)
    144c:	07c12f83          	lw	t6,124(sp)
    1450:	00812103          	lw	sp,8(sp)
    1454:	30200073          	mret

00001458 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1458:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    145c:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1460:	02112e23          	sw	ra,60(sp)
    1464:	02812c23          	sw	s0,56(sp)
    1468:	02912a23          	sw	s1,52(sp)
    146c:	03212823          	sw	s2,48(sp)
    1470:	03312623          	sw	s3,44(sp)
    1474:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1478:	7f0000ef          	jal	1c68 <neorv32_uart_available>
    147c:	0c051463          	bnez	a0,1544 <__neorv32_rte_panic+0xec>
    1480:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1484:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1488:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    148c:	08078e63          	beqz	a5,1528 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1490:	7d8000ef          	jal	1c68 <neorv32_uart_available>
    1494:	0c051263          	bnez	a0,1558 <__neorv32_rte_panic+0x100>
    1498:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    149c:	00b7d713          	srli	a4,a5,0xb
    14a0:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14a4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    14a8:	04070263          	beqz	a4,14ec <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ac:	7bc000ef          	jal	1c68 <neorv32_uart_available>
    14b0:	0a051e63          	bnez	a0,156c <__neorv32_rte_panic+0x114>
    14b4:	34202973          	csrr	s2,mcause
  switch (cause) {
    14b8:	00b00793          	li	a5,11
    14bc:	0527fa63          	bgeu	a5,s2,1510 <__neorv32_rte_panic+0xb8>
    14c0:	800007b7          	lui	a5,0x80000
    14c4:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    14c8:	00f907b3          	add	a5,s2,a5
    14cc:	01c00713          	li	a4,28
    14d0:	0af76863          	bltu	a4,a5,1580 <__neorv32_rte_panic+0x128>
    14d4:	00002737          	lui	a4,0x2
    14d8:	00279793          	slli	a5,a5,0x2
    14dc:	6c470713          	addi	a4,a4,1732 # 26c4 <vww_weights+0x80>
    14e0:	00e787b3          	add	a5,a5,a4
    14e4:	0007a783          	lw	a5,0(a5)
    14e8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14ec:	77c000ef          	jal	1c68 <neorv32_uart_available>
    14f0:	fc0502e3          	beqz	a0,14b4 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    14f4:	000025b7          	lui	a1,0x2
    14f8:	30058593          	addi	a1,a1,768 # 2300 <__fini_array_end+0x100>
    14fc:	fff50537          	lui	a0,0xfff50
    1500:	045000ef          	jal	1d44 <neorv32_uart_puts>
    1504:	34202973          	csrr	s2,mcause
  switch (cause) {
    1508:	00b00793          	li	a5,11
    150c:	fb27eae3          	bltu	a5,s2,14c0 <__neorv32_rte_panic+0x68>
    1510:	00002737          	lui	a4,0x2
    1514:	73870713          	addi	a4,a4,1848 # 2738 <vww_weights+0xf4>
    1518:	00291793          	slli	a5,s2,0x2
    151c:	00e787b3          	add	a5,a5,a4
    1520:	0007a783          	lw	a5,0(a5)
    1524:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1528:	740000ef          	jal	1c68 <neorv32_uart_available>
    152c:	f60506e3          	beqz	a0,1498 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1530:	000025b7          	lui	a1,0x2
    1534:	2f458593          	addi	a1,a1,756 # 22f4 <__fini_array_end+0xf4>
    1538:	fff50537          	lui	a0,0xfff50
    153c:	009000ef          	jal	1d44 <neorv32_uart_puts>
    1540:	f59ff06f          	j	1498 <__neorv32_rte_panic+0x40>
    1544:	000025b7          	lui	a1,0x2
    1548:	2d058593          	addi	a1,a1,720 # 22d0 <__fini_array_end+0xd0>
    154c:	fff50537          	lui	a0,0xfff50
    1550:	7f4000ef          	jal	1d44 <neorv32_uart_puts>
    1554:	f2dff06f          	j	1480 <__neorv32_rte_panic+0x28>
    1558:	000025b7          	lui	a1,0x2
    155c:	2ec58593          	addi	a1,a1,748 # 22ec <__fini_array_end+0xec>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	7e0000ef          	jal	1d44 <neorv32_uart_puts>
    1568:	f31ff06f          	j	1498 <__neorv32_rte_panic+0x40>
    156c:	000025b7          	lui	a1,0x2
    1570:	2fc58593          	addi	a1,a1,764 # 22fc <__fini_array_end+0xfc>
    1574:	fff50537          	lui	a0,0xfff50
    1578:	7cc000ef          	jal	1d44 <neorv32_uart_puts>
    157c:	f39ff06f          	j	14b4 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1580:	fff50537          	lui	a0,0xfff50
    1584:	6e4000ef          	jal	1c68 <neorv32_uart_available>
    1588:	62051a63          	bnez	a0,1bbc <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    158c:	00002437          	lui	s0,0x2
    1590:	5e040413          	addi	s0,s0,1504 # 25e0 <__fini_array_end+0x3e0>
    1594:	00042583          	lw	a1,0(s0)
    1598:	00442603          	lw	a2,4(s0)
    159c:	00842683          	lw	a3,8(s0)
    15a0:	00c42703          	lw	a4,12(s0)
    15a4:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15ac:	00b12623          	sw	a1,12(sp)
    15b0:	00c12823          	sw	a2,16(sp)
    15b4:	00d12a23          	sw	a3,20(sp)
    15b8:	00e12c23          	sw	a4,24(sp)
    15bc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c0:	6a8000ef          	jal	1c68 <neorv32_uart_available>
    15c4:	50051a63          	bnez	a0,1ad8 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15c8:	00100993          	li	s3,1
    15cc:	0480006f          	j	1614 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15d0:	fff50537          	lui	a0,0xfff50
    15d4:	00002437          	lui	s0,0x2
    15d8:	690000ef          	jal	1c68 <neorv32_uart_available>
    15dc:	5e040413          	addi	s0,s0,1504 # 25e0 <__fini_array_end+0x3e0>
    15e0:	fe0504e3          	beqz	a0,15c8 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    15e4:	000025b7          	lui	a1,0x2
    15e8:	33458593          	addi	a1,a1,820 # 2334 <__fini_array_end+0x134>
    15ec:	fff50537          	lui	a0,0xfff50
    15f0:	754000ef          	jal	1d44 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15f4:	00100993          	li	s3,1
    15f8:	01c0006f          	j	1614 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15fc:	fff50537          	lui	a0,0xfff50
    1600:	668000ef          	jal	1c68 <neorv32_uart_available>
    1604:	5e051063          	bnez	a0,1be4 <__neorv32_rte_panic_halt+0x4a8>
    1608:	00002437          	lui	s0,0x2
    160c:	5e040413          	addi	s0,s0,1504 # 25e0 <__fini_array_end+0x3e0>
  uint32_t fatal = 0;
    1610:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1614:	fff50537          	lui	a0,0xfff50
    1618:	650000ef          	jal	1c68 <neorv32_uart_available>
    161c:	56051263          	bnez	a0,1b80 <__neorv32_rte_panic_halt+0x444>
    1620:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1624:	00042583          	lw	a1,0(s0)
    1628:	00442603          	lw	a2,4(s0)
    162c:	00842683          	lw	a3,8(s0)
    1630:	00c42703          	lw	a4,12(s0)
    1634:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1638:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    163c:	00b12623          	sw	a1,12(sp)
    1640:	00c12823          	sw	a2,16(sp)
    1644:	00d12a23          	sw	a3,20(sp)
    1648:	00e12c23          	sw	a4,24(sp)
    164c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1650:	618000ef          	jal	1c68 <neorv32_uart_available>
    1654:	4e051063          	bnez	a0,1b34 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1658:	fff50537          	lui	a0,0xfff50
    165c:	60c000ef          	jal	1c68 <neorv32_uart_available>
    1660:	4c051063          	bnez	a0,1b20 <__neorv32_rte_panic_halt+0x3e4>
    1664:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1668:	00042583          	lw	a1,0(s0)
    166c:	00442603          	lw	a2,4(s0)
    1670:	00842683          	lw	a3,8(s0)
    1674:	00c42703          	lw	a4,12(s0)
    1678:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    167c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1680:	00b12623          	sw	a1,12(sp)
    1684:	00c12823          	sw	a2,16(sp)
    1688:	00d12a23          	sw	a3,20(sp)
    168c:	00e12c23          	sw	a4,24(sp)
    1690:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1694:	5d4000ef          	jal	1c68 <neorv32_uart_available>
    1698:	02051c63          	bnez	a0,16d0 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    169c:	06094c63          	bltz	s2,1714 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    16a0:	08099863          	bnez	s3,1730 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a4:	fff50537          	lui	a0,0xfff50
    16a8:	5c0000ef          	jal	1c68 <neorv32_uart_available>
    16ac:	0a051263          	bnez	a0,1750 <__neorv32_rte_panic_halt+0x14>
}
    16b0:	03c12083          	lw	ra,60(sp)
    16b4:	03812403          	lw	s0,56(sp)
    16b8:	03412483          	lw	s1,52(sp)
    16bc:	03012903          	lw	s2,48(sp)
    16c0:	02c12983          	lw	s3,44(sp)
    16c4:	02812a03          	lw	s4,40(sp)
    16c8:	04010113          	addi	sp,sp,64
    16cc:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    16d0:	03000593          	li	a1,48
    16d4:	fff50537          	lui	a0,0xfff50
    16d8:	658000ef          	jal	1d30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    16dc:	07800593          	li	a1,120
    16e0:	fff50537          	lui	a0,0xfff50
    16e4:	64c000ef          	jal	1d30 <neorv32_uart_putc>
    16e8:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    16ec:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16f0:	0084d7b3          	srl	a5,s1,s0
    16f4:	00f7f793          	andi	a5,a5,15
    16f8:	00f107b3          	add	a5,sp,a5
    16fc:	00c7c583          	lbu	a1,12(a5)
    1700:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1704:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1708:	628000ef          	jal	1d30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    170c:	ff4412e3          	bne	s0,s4,16f0 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1710:	f80958e3          	bgez	s2,16a0 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1714:	fff50537          	lui	a0,0xfff50
    1718:	550000ef          	jal	1c68 <neorv32_uart_available>
    171c:	48051663          	bnez	a0,1ba8 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1720:	00100793          	li	a5,1
    1724:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1728:	3047b073          	csrc	mie,a5
  if (fatal) {
    172c:	f6098ce3          	beqz	s3,16a4 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1730:	fff50537          	lui	a0,0xfff50
    1734:	534000ef          	jal	1c68 <neorv32_uart_available>
    1738:	44051e63          	bnez	a0,1b94 <__neorv32_rte_panic_halt+0x458>

0000173c <__neorv32_rte_panic_halt>:
    asm volatile (
    173c:	10500073          	wfi
    1740:	ffdff06f          	j	173c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1744:	fff50537          	lui	a0,0xfff50
    1748:	520000ef          	jal	1c68 <neorv32_uart_available>
    174c:	f60502e3          	beqz	a0,16b0 <__neorv32_rte_panic+0x258>
}
    1750:	03812403          	lw	s0,56(sp)
    1754:	03c12083          	lw	ra,60(sp)
    1758:	03412483          	lw	s1,52(sp)
    175c:	03012903          	lw	s2,48(sp)
    1760:	02c12983          	lw	s3,44(sp)
    1764:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1768:	000025b7          	lui	a1,0x2
    176c:	5c458593          	addi	a1,a1,1476 # 25c4 <__fini_array_end+0x3c4>
    1770:	fff50537          	lui	a0,0xfff50
}
    1774:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1778:	5cc0006f          	j	1d44 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    177c:	fff50537          	lui	a0,0xfff50
    1780:	4e8000ef          	jal	1c68 <neorv32_uart_available>
    1784:	44051663          	bnez	a0,1bd0 <__neorv32_rte_panic_halt+0x494>
    1788:	00002437          	lui	s0,0x2
    178c:	5e040413          	addi	s0,s0,1504 # 25e0 <__fini_array_end+0x3e0>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1790:	00090993          	mv	s3,s2
    1794:	e81ff06f          	j	1614 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1798:	fff50537          	lui	a0,0xfff50
    179c:	4cc000ef          	jal	1c68 <neorv32_uart_available>
    17a0:	e60504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17a4:	000025b7          	lui	a1,0x2
    17a8:	39858593          	addi	a1,a1,920 # 2398 <__fini_array_end+0x198>
    17ac:	fff50537          	lui	a0,0xfff50
    17b0:	594000ef          	jal	1d44 <neorv32_uart_puts>
    17b4:	e55ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	4ac000ef          	jal	1c68 <neorv32_uart_available>
    17c0:	e40504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17c4:	000025b7          	lui	a1,0x2
    17c8:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x16c>
    17cc:	fff50537          	lui	a0,0xfff50
    17d0:	574000ef          	jal	1d44 <neorv32_uart_puts>
    17d4:	e35ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d8:	fff50537          	lui	a0,0xfff50
    17dc:	48c000ef          	jal	1c68 <neorv32_uart_available>
    17e0:	e20504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17e4:	000025b7          	lui	a1,0x2
    17e8:	38458593          	addi	a1,a1,900 # 2384 <__fini_array_end+0x184>
    17ec:	fff50537          	lui	a0,0xfff50
    17f0:	554000ef          	jal	1d44 <neorv32_uart_puts>
    17f4:	e15ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f8:	fff50537          	lui	a0,0xfff50
    17fc:	46c000ef          	jal	1c68 <neorv32_uart_available>
    1800:	e00504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1804:	000025b7          	lui	a1,0x2
    1808:	35458593          	addi	a1,a1,852 # 2354 <__fini_array_end+0x154>
    180c:	fff50537          	lui	a0,0xfff50
    1810:	534000ef          	jal	1d44 <neorv32_uart_puts>
    1814:	df5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1818:	fff50537          	lui	a0,0xfff50
    181c:	44c000ef          	jal	1c68 <neorv32_uart_available>
    1820:	de0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1824:	000025b7          	lui	a1,0x2
    1828:	3c858593          	addi	a1,a1,968 # 23c8 <__fini_array_end+0x1c8>
    182c:	fff50537          	lui	a0,0xfff50
    1830:	514000ef          	jal	1d44 <neorv32_uart_puts>
    1834:	dd5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1838:	fff50537          	lui	a0,0xfff50
    183c:	42c000ef          	jal	1c68 <neorv32_uart_available>
    1840:	dc0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1844:	000025b7          	lui	a1,0x2
    1848:	3e858593          	addi	a1,a1,1000 # 23e8 <__fini_array_end+0x1e8>
    184c:	fff50537          	lui	a0,0xfff50
    1850:	4f4000ef          	jal	1d44 <neorv32_uart_puts>
    1854:	db5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1858:	fff50537          	lui	a0,0xfff50
    185c:	40c000ef          	jal	1c68 <neorv32_uart_available>
    1860:	da0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1864:	000025b7          	lui	a1,0x2
    1868:	3b458593          	addi	a1,a1,948 # 23b4 <__fini_array_end+0x1b4>
    186c:	fff50537          	lui	a0,0xfff50
    1870:	4d4000ef          	jal	1d44 <neorv32_uart_puts>
    1874:	d95ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1878:	fff50537          	lui	a0,0xfff50
    187c:	3ec000ef          	jal	1c68 <neorv32_uart_available>
    1880:	d80504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1884:	000025b7          	lui	a1,0x2
    1888:	43458593          	addi	a1,a1,1076 # 2434 <__fini_array_end+0x234>
    188c:	fff50537          	lui	a0,0xfff50
    1890:	4b4000ef          	jal	1d44 <neorv32_uart_puts>
    1894:	d75ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1898:	fff50537          	lui	a0,0xfff50
    189c:	3cc000ef          	jal	1c68 <neorv32_uart_available>
    18a0:	d60504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a4:	000025b7          	lui	a1,0x2
    18a8:	42058593          	addi	a1,a1,1056 # 2420 <__fini_array_end+0x220>
    18ac:	fff50537          	lui	a0,0xfff50
    18b0:	494000ef          	jal	1d44 <neorv32_uart_puts>
    18b4:	d55ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b8:	fff50537          	lui	a0,0xfff50
    18bc:	3ac000ef          	jal	1c68 <neorv32_uart_available>
    18c0:	d40504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c4:	000025b7          	lui	a1,0x2
    18c8:	54858593          	addi	a1,a1,1352 # 2548 <__fini_array_end+0x348>
    18cc:	fff50537          	lui	a0,0xfff50
    18d0:	474000ef          	jal	1d44 <neorv32_uart_puts>
    18d4:	d35ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18d8:	fff50537          	lui	a0,0xfff50
    18dc:	38c000ef          	jal	1c68 <neorv32_uart_available>
    18e0:	d20504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18e4:	000025b7          	lui	a1,0x2
    18e8:	47058593          	addi	a1,a1,1136 # 2470 <__fini_array_end+0x270>
    18ec:	fff50537          	lui	a0,0xfff50
    18f0:	454000ef          	jal	1d44 <neorv32_uart_puts>
    18f4:	d15ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	36c000ef          	jal	1c68 <neorv32_uart_available>
    1900:	d00504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1904:	000025b7          	lui	a1,0x2
    1908:	53858593          	addi	a1,a1,1336 # 2538 <__fini_array_end+0x338>
    190c:	fff50537          	lui	a0,0xfff50
    1910:	434000ef          	jal	1d44 <neorv32_uart_puts>
    1914:	cf5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1918:	fff50537          	lui	a0,0xfff50
    191c:	34c000ef          	jal	1c68 <neorv32_uart_available>
    1920:	ce0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1924:	000025b7          	lui	a1,0x2
    1928:	46058593          	addi	a1,a1,1120 # 2460 <__fini_array_end+0x260>
    192c:	fff50537          	lui	a0,0xfff50
    1930:	414000ef          	jal	1d44 <neorv32_uart_puts>
    1934:	cd5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1938:	fff50537          	lui	a0,0xfff50
    193c:	32c000ef          	jal	1c68 <neorv32_uart_available>
    1940:	cc0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1944:	000025b7          	lui	a1,0x2
    1948:	44c58593          	addi	a1,a1,1100 # 244c <__fini_array_end+0x24c>
    194c:	fff50537          	lui	a0,0xfff50
    1950:	3f4000ef          	jal	1d44 <neorv32_uart_puts>
    1954:	cb5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1958:	fff50537          	lui	a0,0xfff50
    195c:	30c000ef          	jal	1c68 <neorv32_uart_available>
    1960:	ca0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1964:	000025b7          	lui	a1,0x2
    1968:	52458593          	addi	a1,a1,1316 # 2524 <__fini_array_end+0x324>
    196c:	fff50537          	lui	a0,0xfff50
    1970:	3d4000ef          	jal	1d44 <neorv32_uart_puts>
    1974:	c95ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1978:	fff50537          	lui	a0,0xfff50
    197c:	2ec000ef          	jal	1c68 <neorv32_uart_available>
    1980:	c80504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1984:	000025b7          	lui	a1,0x2
    1988:	51458593          	addi	a1,a1,1300 # 2514 <__fini_array_end+0x314>
    198c:	fff50537          	lui	a0,0xfff50
    1990:	3b4000ef          	jal	1d44 <neorv32_uart_puts>
    1994:	c75ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1998:	fff50537          	lui	a0,0xfff50
    199c:	2cc000ef          	jal	1c68 <neorv32_uart_available>
    19a0:	c60504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19a4:	000025b7          	lui	a1,0x2
    19a8:	50458593          	addi	a1,a1,1284 # 2504 <__fini_array_end+0x304>
    19ac:	fff50537          	lui	a0,0xfff50
    19b0:	394000ef          	jal	1d44 <neorv32_uart_puts>
    19b4:	c55ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b8:	fff50537          	lui	a0,0xfff50
    19bc:	2ac000ef          	jal	1c68 <neorv32_uart_available>
    19c0:	c40504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19c4:	000025b7          	lui	a1,0x2
    19c8:	4f458593          	addi	a1,a1,1268 # 24f4 <__fini_array_end+0x2f4>
    19cc:	fff50537          	lui	a0,0xfff50
    19d0:	374000ef          	jal	1d44 <neorv32_uart_puts>
    19d4:	c35ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19d8:	fff50537          	lui	a0,0xfff50
    19dc:	28c000ef          	jal	1c68 <neorv32_uart_available>
    19e0:	c20504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e4:	000025b7          	lui	a1,0x2
    19e8:	4e458593          	addi	a1,a1,1252 # 24e4 <__fini_array_end+0x2e4>
    19ec:	fff50537          	lui	a0,0xfff50
    19f0:	354000ef          	jal	1d44 <neorv32_uart_puts>
    19f4:	c15ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f8:	fff50537          	lui	a0,0xfff50
    19fc:	26c000ef          	jal	1c68 <neorv32_uart_available>
    1a00:	c00504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a04:	000025b7          	lui	a1,0x2
    1a08:	4d458593          	addi	a1,a1,1236 # 24d4 <__fini_array_end+0x2d4>
    1a0c:	fff50537          	lui	a0,0xfff50
    1a10:	334000ef          	jal	1d44 <neorv32_uart_puts>
    1a14:	bf5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a18:	fff50537          	lui	a0,0xfff50
    1a1c:	24c000ef          	jal	1c68 <neorv32_uart_available>
    1a20:	be0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a24:	000025b7          	lui	a1,0x2
    1a28:	4c458593          	addi	a1,a1,1220 # 24c4 <__fini_array_end+0x2c4>
    1a2c:	fff50537          	lui	a0,0xfff50
    1a30:	314000ef          	jal	1d44 <neorv32_uart_puts>
    1a34:	bd5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a38:	fff50537          	lui	a0,0xfff50
    1a3c:	22c000ef          	jal	1c68 <neorv32_uart_available>
    1a40:	bc0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a44:	000025b7          	lui	a1,0x2
    1a48:	4b458593          	addi	a1,a1,1204 # 24b4 <__fini_array_end+0x2b4>
    1a4c:	fff50537          	lui	a0,0xfff50
    1a50:	2f4000ef          	jal	1d44 <neorv32_uart_puts>
    1a54:	bb5ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a58:	fff50537          	lui	a0,0xfff50
    1a5c:	20c000ef          	jal	1c68 <neorv32_uart_available>
    1a60:	ba0504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a64:	000025b7          	lui	a1,0x2
    1a68:	4a058593          	addi	a1,a1,1184 # 24a0 <__fini_array_end+0x2a0>
    1a6c:	fff50537          	lui	a0,0xfff50
    1a70:	2d4000ef          	jal	1d44 <neorv32_uart_puts>
    1a74:	b95ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a78:	fff50537          	lui	a0,0xfff50
    1a7c:	1ec000ef          	jal	1c68 <neorv32_uart_available>
    1a80:	b80504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a84:	000025b7          	lui	a1,0x2
    1a88:	49058593          	addi	a1,a1,1168 # 2490 <__fini_array_end+0x290>
    1a8c:	fff50537          	lui	a0,0xfff50
    1a90:	2b4000ef          	jal	1d44 <neorv32_uart_puts>
    1a94:	b75ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a98:	fff50537          	lui	a0,0xfff50
    1a9c:	1cc000ef          	jal	1c68 <neorv32_uart_available>
    1aa0:	b60504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa4:	000025b7          	lui	a1,0x2
    1aa8:	48058593          	addi	a1,a1,1152 # 2480 <__fini_array_end+0x280>
    1aac:	fff50537          	lui	a0,0xfff50
    1ab0:	294000ef          	jal	1d44 <neorv32_uart_puts>
    1ab4:	b55ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ab8:	fff50537          	lui	a0,0xfff50
    1abc:	1ac000ef          	jal	1c68 <neorv32_uart_available>
    1ac0:	b40504e3          	beqz	a0,1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac4:	000025b7          	lui	a1,0x2
    1ac8:	40858593          	addi	a1,a1,1032 # 2408 <__fini_array_end+0x208>
    1acc:	fff50537          	lui	a0,0xfff50
    1ad0:	274000ef          	jal	1d44 <neorv32_uart_puts>
    1ad4:	b35ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1ad8:	03000593          	li	a1,48
    1adc:	fff50537          	lui	a0,0xfff50
    1ae0:	250000ef          	jal	1d30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ae4:	07800593          	li	a1,120
    1ae8:	fff50537          	lui	a0,0xfff50
    1aec:	244000ef          	jal	1d30 <neorv32_uart_putc>
    1af0:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1af4:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1af8:	009957b3          	srl	a5,s2,s1
    1afc:	00f7f793          	andi	a5,a5,15
    1b00:	00f107b3          	add	a5,sp,a5
    1b04:	00c7c583          	lbu	a1,12(a5)
    1b08:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b0c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b10:	220000ef          	jal	1d30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b14:	ff3492e3          	bne	s1,s3,1af8 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b18:	00100993          	li	s3,1
    1b1c:	af9ff06f          	j	1614 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b20:	000025b7          	lui	a1,0x2
    1b24:	57458593          	addi	a1,a1,1396 # 2574 <__fini_array_end+0x374>
    1b28:	fff50537          	lui	a0,0xfff50
    1b2c:	218000ef          	jal	1d44 <neorv32_uart_puts>
    1b30:	b35ff06f          	j	1664 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b34:	03000593          	li	a1,48
    1b38:	fff50537          	lui	a0,0xfff50
    1b3c:	03512223          	sw	s5,36(sp)
    1b40:	1f0000ef          	jal	1d30 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b44:	07800593          	li	a1,120
    1b48:	fff50537          	lui	a0,0xfff50
    1b4c:	1e4000ef          	jal	1d30 <neorv32_uart_putc>
    1b50:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1b54:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b58:	009a57b3          	srl	a5,s4,s1
    1b5c:	00f7f793          	andi	a5,a5,15
    1b60:	00f107b3          	add	a5,sp,a5
    1b64:	00c7c583          	lbu	a1,12(a5)
    1b68:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b6c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b70:	1c0000ef          	jal	1d30 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b74:	ff5492e3          	bne	s1,s5,1b58 <__neorv32_rte_panic_halt+0x41c>
    1b78:	02412a83          	lw	s5,36(sp)
    1b7c:	addff06f          	j	1658 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b80:	000025b7          	lui	a1,0x2
    1b84:	56c58593          	addi	a1,a1,1388 # 256c <__fini_array_end+0x36c>
    1b88:	fff50537          	lui	a0,0xfff50
    1b8c:	1b8000ef          	jal	1d44 <neorv32_uart_puts>
    1b90:	a91ff06f          	j	1620 <__neorv32_rte_panic+0x1c8>
    1b94:	000025b7          	lui	a1,0x2
    1b98:	59458593          	addi	a1,a1,1428 # 2594 <__fini_array_end+0x394>
    1b9c:	fff50537          	lui	a0,0xfff50
    1ba0:	1a4000ef          	jal	1d44 <neorv32_uart_puts>
    1ba4:	b99ff06f          	j	173c <__neorv32_rte_panic_halt>
    1ba8:	000025b7          	lui	a1,0x2
    1bac:	57c58593          	addi	a1,a1,1404 # 257c <__fini_array_end+0x37c>
    1bb0:	fff50537          	lui	a0,0xfff50
    1bb4:	190000ef          	jal	1d44 <neorv32_uart_puts>
    1bb8:	b69ff06f          	j	1720 <__neorv32_rte_panic+0x2c8>
    1bbc:	000025b7          	lui	a1,0x2
    1bc0:	55858593          	addi	a1,a1,1368 # 2558 <__fini_array_end+0x358>
    1bc4:	fff50537          	lui	a0,0xfff50
    1bc8:	17c000ef          	jal	1d44 <neorv32_uart_puts>
    1bcc:	9c1ff06f          	j	158c <__neorv32_rte_panic+0x134>
    1bd0:	000025b7          	lui	a1,0x2
    1bd4:	30458593          	addi	a1,a1,772 # 2304 <__fini_array_end+0x104>
    1bd8:	fff50537          	lui	a0,0xfff50
    1bdc:	168000ef          	jal	1d44 <neorv32_uart_puts>
    1be0:	ba9ff06f          	j	1788 <__neorv32_rte_panic_halt+0x4c>
    1be4:	000025b7          	lui	a1,0x2
    1be8:	32058593          	addi	a1,a1,800 # 2320 <__fini_array_end+0x120>
    1bec:	fff50537          	lui	a0,0xfff50
    1bf0:	154000ef          	jal	1d44 <neorv32_uart_puts>
    1bf4:	a15ff06f          	j	1608 <__neorv32_rte_panic+0x1b0>

00001bf8 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1bf8:	000027b7          	lui	a5,0x2
    1bfc:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0xc4>
    1c00:	30079073          	csrw	mstatus,a5
    1c04:	00000793          	li	a5,0
    1c08:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1c0c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1c10:	04079063          	bnez	a5,1c50 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c14:	000015b7          	lui	a1,0x1
    1c18:	80000637          	lui	a2,0x80000
    1c1c:	45858593          	addi	a1,a1,1112 # 1458 <__neorv32_rte_panic>
    1c20:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1c24:	00000713          	li	a4,0
    1c28:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c2c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c30:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c34:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c38:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c3c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c40:	00f607b3          	add	a5,a2,a5
    1c44:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1c48:	00170713          	addi	a4,a4,1
    1c4c:	fea710e3          	bne	a4,a0,1c2c <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1c50:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1c54:	000017b7          	lui	a5,0x1
    1c58:	30c78793          	addi	a5,a5,780 # 130c <__neorv32_rte_core>
    1c5c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c60:	30579073          	csrw	mtvec,a5
}
    1c64:	00008067          	ret

00001c68 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1c68:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1c6c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1c70:	02e50463          	beq	a0,a4,1c98 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1c74:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1c78:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1c7c:	00e78463          	beq	a5,a4,1c84 <neorv32_uart_available+0x1c>
  }
}
    1c80:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1c84:	fffe07b7          	lui	a5,0xfffe0
    1c88:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1c8c:	020007b7          	lui	a5,0x2000
    1c90:	00f57533          	and	a0,a0,a5
}
    1c94:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1c98:	fffe07b7          	lui	a5,0xfffe0
    1c9c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1ca0:	000207b7          	lui	a5,0x20
    1ca4:	00f57533          	and	a0,a0,a5
    1ca8:	00008067          	ret

00001cac <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1cac:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1cb0:	fffe07b7          	lui	a5,0xfffe0
    1cb4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1cb8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1cbc:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1cc0:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1cc4:	3ff00593          	li	a1,1023
    1cc8:	00f5ea63          	bltu	a1,a5,1cdc <neorv32_uart_setup+0x30>
    1ccc:	0300006f          	j	1cfc <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1cd0:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1cd4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1cd8:	00f5fe63          	bgeu	a1,a5,1cf4 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1cdc:	ffe68713          	addi	a4,a3,-2
    1ce0:	ffd77713          	andi	a4,a4,-3
    1ce4:	fe0706e3          	beqz	a4,1cd0 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1ce8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1cec:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1cf0:	fef5e6e3          	bltu	a1,a5,1cdc <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1cf4:	00369693          	slli	a3,a3,0x3
    1cf8:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1cfc:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d00:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d04:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1d08:	3ff7f793          	andi	a5,a5,1023
    1d0c:	00d66633          	or	a2,a2,a3
    1d10:	00679793          	slli	a5,a5,0x6
    1d14:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d18:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1d1c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d20:	00d50463          	beq	a0,a3,1d28 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d24:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1d28:	00e52023          	sw	a4,0(a0)
}
    1d2c:	00008067          	ret

00001d30 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d30:	00052783          	lw	a5,0(a0)
    1d34:	00c79713          	slli	a4,a5,0xc
    1d38:	fe075ce3          	bgez	a4,1d30 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d3c:	00b52223          	sw	a1,4(a0)
}
    1d40:	00008067          	ret

00001d44 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1d44:	0005c683          	lbu	a3,0(a1)
    1d48:	02068863          	beqz	a3,1d78 <neorv32_uart_puts+0x34>
    1d4c:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d50:	00d00813          	li	a6,13
    if (c == '\n') {
    1d54:	00a00593          	li	a1,10
    1d58:	02b68263          	beq	a3,a1,1d7c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d5c:	00052783          	lw	a5,0(a0)
    1d60:	00c79713          	slli	a4,a5,0xc
    1d64:	fe075ce3          	bgez	a4,1d5c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d68:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1d6c:	00064683          	lbu	a3,0(a2)
    1d70:	00160613          	addi	a2,a2,1
    1d74:	fe0692e3          	bnez	a3,1d58 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1d78:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d7c:	00052783          	lw	a5,0(a0)
    1d80:	00c79713          	slli	a4,a5,0xc
    1d84:	fe075ce3          	bgez	a4,1d7c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d88:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d8c:	fd1ff06f          	j	1d5c <neorv32_uart_puts+0x18>

00001d90 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1d90:	fa010113          	addi	sp,sp,-96
    1d94:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1d98:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1d9c:	00012e23          	sw	zero,28(sp)
    1da0:	02012023          	sw	zero,32(sp)
    1da4:	02012223          	sw	zero,36(sp)
    1da8:	02012423          	sw	zero,40(sp)
    1dac:	02012623          	sw	zero,44(sp)
    1db0:	02012823          	sw	zero,48(sp)
    1db4:	02012a23          	sw	zero,52(sp)
    1db8:	02012c23          	sw	zero,56(sp)
    1dbc:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1dc0:	0a070e63          	beqz	a4,1e7c <neorv32_uart_vprintf+0xec>
    1dc4:	05212823          	sw	s2,80(sp)
    1dc8:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1dcc:	00002937          	lui	s2,0x2
      switch (c) {
    1dd0:	000029b7          	lui	s3,0x2
    1dd4:	04812c23          	sw	s0,88(sp)
    1dd8:	04912a23          	sw	s1,84(sp)
    1ddc:	05412423          	sw	s4,72(sp)
    1de0:	00060813          	mv	a6,a2
    1de4:	05512223          	sw	s5,68(sp)
    1de8:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1dec:	7c190913          	addi	s2,s2,1985 # 27c1 <_ctype_+0x1>
      switch (c) {
    1df0:	76898993          	addi	s3,s3,1896 # 2768 <vww_weights+0x124>
  while ((c = *format++)) {
    1df4:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1df8:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1dfc:	00a00a13          	li	s4,10
    if (c == '%') {
    1e00:	0c971063          	bne	a4,s1,1ec0 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1e04:	0015c783          	lbu	a5,1(a1)
    1e08:	00100693          	li	a3,1
    1e0c:	00258a93          	addi	s5,a1,2
    1e10:	01278733          	add	a4,a5,s2
    1e14:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1e18:	00377713          	andi	a4,a4,3
    1e1c:	0cd70063          	beq	a4,a3,1edc <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1e20:	02978063          	beq	a5,s1,1e40 <neorv32_uart_vprintf+0xb0>
    1e24:	f9d78713          	addi	a4,a5,-99
    1e28:	01500693          	li	a3,21
    1e2c:	04e6ee63          	bltu	a3,a4,1e88 <neorv32_uart_vprintf+0xf8>
    1e30:	00271713          	slli	a4,a4,0x2
    1e34:	01370733          	add	a4,a4,s3
    1e38:	00072703          	lw	a4,0(a4)
    1e3c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e40:	00042783          	lw	a5,0(s0)
    1e44:	00c79713          	slli	a4,a5,0xc
    1e48:	fe075ce3          	bgez	a4,1e40 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e4c:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1e50:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e54:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1e58:	0005c703          	lbu	a4,0(a1)
    1e5c:	00158613          	addi	a2,a1,1
    1e60:	fa0710e3          	bnez	a4,1e00 <neorv32_uart_vprintf+0x70>
    1e64:	05812403          	lw	s0,88(sp)
    1e68:	05412483          	lw	s1,84(sp)
    1e6c:	05012903          	lw	s2,80(sp)
    1e70:	04c12983          	lw	s3,76(sp)
    1e74:	04812a03          	lw	s4,72(sp)
    1e78:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1e7c:	05c12083          	lw	ra,92(sp)
    1e80:	06010113          	addi	sp,sp,96
    1e84:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e88:	00042703          	lw	a4,0(s0)
    1e8c:	00c71693          	slli	a3,a4,0xc
    1e90:	fe06dce3          	bgez	a3,1e88 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e94:	02500713          	li	a4,37
    1e98:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e9c:	00042703          	lw	a4,0(s0)
    1ea0:	00c71693          	slli	a3,a4,0xc
    1ea4:	fe06dce3          	bgez	a3,1e9c <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ea8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1eac:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1eb0:	0005c703          	lbu	a4,0(a1)
    1eb4:	00158613          	addi	a2,a1,1
    1eb8:	fa0706e3          	beqz	a4,1e64 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1ebc:	f49704e3          	beq	a4,s1,1e04 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1ec0:	25470263          	beq	a4,s4,2104 <__neorv32_ram_size+0x104>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ec4:	00042783          	lw	a5,0(s0)
    1ec8:	00c79693          	slli	a3,a5,0xc
    1ecc:	fe06dce3          	bgez	a3,1ec4 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ed0:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1ed4:	00060593          	mv	a1,a2
    1ed8:	fd9ff06f          	j	1eb0 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1edc:	02078793          	addi	a5,a5,32
      switch (c) {
    1ee0:	0ff7f793          	zext.b	a5,a5
    1ee4:	f3dff06f          	j	1e20 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1ee8:	00082583          	lw	a1,0(a6)
    1eec:	00480893          	addi	a7,a6,4
    1ef0:	01000613          	li	a2,16
    1ef4:	01c10513          	addi	a0,sp,28
    1ef8:	01112623          	sw	a7,12(sp)
    1efc:	b44ff0ef          	jal	1240 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1f00:	01c10513          	addi	a0,sp,28
    1f04:	270000ef          	jal	2174 <strlen>
          while (i--) { // add leading zeros
    1f08:	00800793          	li	a5,8
    1f0c:	00c12883          	lw	a7,12(sp)
    1f10:	02f50663          	beq	a0,a5,1f3c <neorv32_uart_vprintf+0x1ac>
    1f14:	00700693          	li	a3,7
    1f18:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f1c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1f20:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f24:	00042783          	lw	a5,0(s0)
    1f28:	00c79713          	slli	a4,a5,0xc
    1f2c:	fe075ce3          	bgez	a4,1f24 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f30:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1f34:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1f38:	fec696e3          	bne	a3,a2,1f24 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1f3c:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f40:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f44:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1f48:	f60684e3          	beqz	a3,1eb0 <neorv32_uart_vprintf+0x120>
    1f4c:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1f50:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f54:	00d00513          	li	a0,13
    if (c == '\n') {
    1f58:	02b68663          	beq	a3,a1,1f84 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f5c:	00042783          	lw	a5,0(s0)
    1f60:	00c79713          	slli	a4,a5,0xc
    1f64:	fe075ce3          	bgez	a4,1f5c <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1f68:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f6c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f70:	fff64683          	lbu	a3,-1(a2)
    1f74:	fe0692e3          	bnez	a3,1f58 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f78:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f7c:	000a8593          	mv	a1,s5
    1f80:	f31ff06f          	j	1eb0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f84:	00042783          	lw	a5,0(s0)
    1f88:	00c79713          	slli	a4,a5,0xc
    1f8c:	fe075ce3          	bgez	a4,1f84 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f90:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f94:	fc9ff06f          	j	1f5c <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1f98:	00082583          	lw	a1,0(a6)
    1f9c:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1fa0:	1605ce63          	bltz	a1,211c <__neorv32_ram_size+0x11c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1fa4:	00a00613          	li	a2,10
    1fa8:	01c10513          	addi	a0,sp,28
    1fac:	01112623          	sw	a7,12(sp)
    1fb0:	a90ff0ef          	jal	1240 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1fb4:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1fb8:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1fbc:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1fc0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1fc4:	ee0686e3          	beqz	a3,1eb0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1fc8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1fcc:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fd0:	00d00513          	li	a0,13
    if (c == '\n') {
    1fd4:	02b68263          	beq	a3,a1,1ff8 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fd8:	00042783          	lw	a5,0(s0)
    1fdc:	00c79713          	slli	a4,a5,0xc
    1fe0:	fe075ce3          	bgez	a4,1fd8 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1fe4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fe8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1fec:	fff64683          	lbu	a3,-1(a2)
    1ff0:	f80684e3          	beqz	a3,1f78 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1ff4:	feb692e3          	bne	a3,a1,1fd8 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ff8:	00042783          	lw	a5,0(s0)
    1ffc:	00c79713          	slli	a4,a5,0xc
    2000:	fe075ce3          	bgez	a4,1ff8 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2004:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2008:	fd1ff06f          	j	1fd8 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    200c:	00082683          	lw	a3,0(a6)
    2010:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2014:	00042783          	lw	a5,0(s0)
    2018:	00c79713          	slli	a4,a5,0xc
    201c:	fe075ce3          	bgez	a4,2014 <__neorv32_ram_size+0x14>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2020:	0ff6f793          	zext.b	a5,a3
    2024:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2028:	000a8593          	mv	a1,s5
          break;
    202c:	e85ff06f          	j	1eb0 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2030:	00082583          	lw	a1,0(a6)
    2034:	00480893          	addi	a7,a6,4
    2038:	00a00613          	li	a2,10
    203c:	01c10513          	addi	a0,sp,28
    2040:	01112623          	sw	a7,12(sp)
    2044:	9fcff0ef          	jal	1240 <neorv32_aux_itoa>
    2048:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    204c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2050:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2054:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2058:	e4068ce3          	beqz	a3,1eb0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    205c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2060:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2064:	00d00513          	li	a0,13
    if (c == '\n') {
    2068:	02b68263          	beq	a3,a1,208c <__neorv32_ram_size+0x8c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    206c:	00042783          	lw	a5,0(s0)
    2070:	00c79713          	slli	a4,a5,0xc
    2074:	fe075ce3          	bgez	a4,206c <__neorv32_ram_size+0x6c>
  while ((c = *s++)) {
    2078:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    207c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2080:	fff64683          	lbu	a3,-1(a2)
    2084:	ee068ae3          	beqz	a3,1f78 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2088:	feb692e3          	bne	a3,a1,206c <__neorv32_ram_size+0x6c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    208c:	00042783          	lw	a5,0(s0)
    2090:	00c79713          	slli	a4,a5,0xc
    2094:	fe075ce3          	bgez	a4,208c <__neorv32_ram_size+0x8c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2098:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    209c:	fd1ff06f          	j	206c <__neorv32_ram_size+0x6c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    20a0:	00082783          	lw	a5,0(a6)
    20a4:	00480513          	addi	a0,a6,4
    20a8:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    20ac:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    20b0:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    20b4:	de068ee3          	beqz	a3,1eb0 <neorv32_uart_vprintf+0x120>
    20b8:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    20bc:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20c0:	00d00813          	li	a6,13
    if (c == '\n') {
    20c4:	02b68663          	beq	a3,a1,20f0 <__neorv32_ram_size+0xf0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c8:	00042783          	lw	a5,0(s0)
    20cc:	00c79713          	slli	a4,a5,0xc
    20d0:	fe075ce3          	bgez	a4,20c8 <__neorv32_ram_size+0xc8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20d4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20d8:	00064683          	lbu	a3,0(a2)
    20dc:	00160613          	addi	a2,a2,1
    20e0:	fe0692e3          	bnez	a3,20c4 <__neorv32_ram_size+0xc4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    20e4:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    20e8:	000a8593          	mv	a1,s5
    20ec:	dc5ff06f          	j	1eb0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20f0:	00042783          	lw	a5,0(s0)
    20f4:	00c79713          	slli	a4,a5,0xc
    20f8:	fe075ce3          	bgez	a4,20f0 <__neorv32_ram_size+0xf0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20fc:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2100:	fc9ff06f          	j	20c8 <__neorv32_ram_size+0xc8>
    2104:	00042783          	lw	a5,0(s0)
    2108:	00c79693          	slli	a3,a5,0xc
    210c:	fe06dce3          	bgez	a3,2104 <__neorv32_ram_size+0x104>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2110:	00d00793          	li	a5,13
    2114:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2118:	dadff06f          	j	1ec4 <neorv32_uart_vprintf+0x134>
            n = -n;
    211c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2120:	00042783          	lw	a5,0(s0)
    2124:	00c79713          	slli	a4,a5,0xc
    2128:	fe075ce3          	bgez	a4,2120 <__neorv32_ram_size+0x120>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    212c:	02d00793          	li	a5,45
    2130:	00f42223          	sw	a5,4(s0)
    2134:	e71ff06f          	j	1fa4 <neorv32_uart_vprintf+0x214>

00002138 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2138:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    213c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2140:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2144:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2148:	00112e23          	sw	ra,28(sp)
    214c:	02d12623          	sw	a3,44(sp)
    2150:	02e12823          	sw	a4,48(sp)
    2154:	02f12a23          	sw	a5,52(sp)
    2158:	03012c23          	sw	a6,56(sp)
    215c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2160:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2164:	c2dff0ef          	jal	1d90 <neorv32_uart_vprintf>
  va_end(args);
}
    2168:	01c12083          	lw	ra,28(sp)
    216c:	04010113          	addi	sp,sp,64
    2170:	00008067          	ret

00002174 <strlen>:
    2174:	00357793          	andi	a5,a0,3
    2178:	00050713          	mv	a4,a0
    217c:	04079c63          	bnez	a5,21d4 <strlen+0x60>
    2180:	7f7f86b7          	lui	a3,0x7f7f8
    2184:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    2188:	fff00593          	li	a1,-1
    218c:	00072603          	lw	a2,0(a4)
    2190:	00470713          	addi	a4,a4,4
    2194:	00d677b3          	and	a5,a2,a3
    2198:	00d787b3          	add	a5,a5,a3
    219c:	00c7e7b3          	or	a5,a5,a2
    21a0:	00d7e7b3          	or	a5,a5,a3
    21a4:	feb784e3          	beq	a5,a1,218c <strlen+0x18>
    21a8:	ffc74683          	lbu	a3,-4(a4)
    21ac:	40a707b3          	sub	a5,a4,a0
    21b0:	04068463          	beqz	a3,21f8 <strlen+0x84>
    21b4:	ffd74683          	lbu	a3,-3(a4)
    21b8:	02068c63          	beqz	a3,21f0 <strlen+0x7c>
    21bc:	ffe74503          	lbu	a0,-2(a4)
    21c0:	00a03533          	snez	a0,a0
    21c4:	00f50533          	add	a0,a0,a5
    21c8:	ffe50513          	addi	a0,a0,-2
    21cc:	00008067          	ret
    21d0:	fa0688e3          	beqz	a3,2180 <strlen+0xc>
    21d4:	00074783          	lbu	a5,0(a4)
    21d8:	00170713          	addi	a4,a4,1
    21dc:	00377693          	andi	a3,a4,3
    21e0:	fe0798e3          	bnez	a5,21d0 <strlen+0x5c>
    21e4:	40a70733          	sub	a4,a4,a0
    21e8:	fff70513          	addi	a0,a4,-1
    21ec:	00008067          	ret
    21f0:	ffd78513          	addi	a0,a5,-3
    21f4:	00008067          	ret
    21f8:	ffc78513          	addi	a0,a5,-4
    21fc:	00008067          	ret
