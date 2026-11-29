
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0x244>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	a5038393          	addi	t2,t2,-1456 # 2a84 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <phase_cycles>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <phase_cycles>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <phase_cycles>
      54:	80000597          	auipc	a1,0x80000
      58:	1a058593          	addi	a1,a1,416 # 800001f4 <__crt0_bss_end>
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
     124:	24440413          	addi	s0,s0,580 # 2364 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	23c48493          	addi	s1,s1,572 # 2364 <__fini_array_end>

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
     148:	ae060613          	addi	a2,a2,-1312 # c24 <main>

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
     184:	1e440413          	addi	s0,s0,484 # 2364 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	1dc48493          	addi	s1,s1,476 # 2364 <__fini_array_end>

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
     1c0:	f2010113          	addi	sp,sp,-224
     1c4:	0c812e23          	sw	s0,220(sp)
     1c8:	0c912c23          	sw	s1,216(sp)
     1cc:	0d212a23          	sw	s2,212(sp)
     1d0:	0d312823          	sw	s3,208(sp)
     1d4:	0d412623          	sw	s4,204(sp)
     1d8:	0d512423          	sw	s5,200(sp)
     1dc:	0d612223          	sw	s6,196(sp)
     1e0:	0d712023          	sw	s7,192(sp)
     1e4:	0b812e23          	sw	s8,188(sp)
     1e8:	0b912c23          	sw	s9,184(sp)
     1ec:	0ba12a23          	sw	s10,180(sp)
     1f0:	0bb12823          	sw	s11,176(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     1f4:	b00026f3          	csrr	a3,mcycle
           ((uint32_t)(uint8_t)third << 16) |
     1f8:	8941a603          	lw	a2,-1900(gp) # 80000094 <input_block>
     1fc:	89418793          	addi	a5,gp,-1900 # 80000094 <input_block>
     200:	0047a583          	lw	a1,4(a5)
    const uint32_t activation_start = phase_cycle();
#endif
    // All four output-channel groups consume the same activation block.
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
        const int8_t *const a = &input[4U * word];
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     204:	f0000737          	lui	a4,0xf0000
     208:	00c72823          	sw	a2,16(a4) # f0000010 <__crt0_stack_top+0x6fffe010>
     20c:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     210:	0087a603          	lw	a2,8(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     214:	00b72a23          	sw	a1,20(a4) # f0000014 <__crt0_stack_top+0x6fffe014>
           ((uint32_t)(uint8_t)third << 16) |
     218:	00c7a583          	lw	a1,12(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     21c:	f0000737          	lui	a4,0xf0000
     220:	00c72c23          	sw	a2,24(a4) # f0000018 <__crt0_stack_top+0x6fffe018>
     224:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     228:	0107a603          	lw	a2,16(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     22c:	00b72e23          	sw	a1,28(a4) # f000001c <__crt0_stack_top+0x6fffe01c>
           ((uint32_t)(uint8_t)third << 16) |
     230:	0147a583          	lw	a1,20(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     234:	f0000737          	lui	a4,0xf0000
     238:	02c72023          	sw	a2,32(a4) # f0000020 <__crt0_stack_top+0x6fffe020>
     23c:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     240:	0187a603          	lw	a2,24(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     244:	02b72223          	sw	a1,36(a4) # f0000024 <__crt0_stack_top+0x6fffe024>
           ((uint32_t)(uint8_t)third << 16) |
     248:	01c7a703          	lw	a4,28(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     24c:	f00007b7          	lui	a5,0xf0000
     250:	02c7a423          	sw	a2,40(a5) # f0000028 <__crt0_stack_top+0x6fffe028>
     254:	f00007b7          	lui	a5,0xf0000
     258:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     25c:	b00027f3          	csrr	a5,mcycle
    }

#ifdef VWW_PROFILE_PHASES
    phase_cycles.activation_load += phase_cycle() - activation_start;
     260:	80000737          	lui	a4,0x80000
     264:	00070913          	mv	s2,a4
     268:	00092703          	lw	a4,0(s2)
#else
        {
            const uint32_t weight_word = B_FIRST_WORD;
#endif
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     26c:	f0000837          	lui	a6,0xf0000
     270:	f0000537          	lui	a0,0xf0000
    phase_cycles.activation_load += phase_cycle() - activation_start;
     274:	00e787b3          	add	a5,a5,a4
     278:	40d787b3          	sub	a5,a5,a3
     27c:	00f92023          	sw	a5,0(s2)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     280:	800007b7          	lui	a5,0x80000
     284:	01178793          	addi	a5,a5,17 # 80000011 <phase_cycles+0x11>
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     288:	f00005b7          	lui	a1,0xf0000
     28c:	f0000637          	lui	a2,0xf0000
     290:	f00006b7          	lui	a3,0xf0000
     294:	f0000737          	lui	a4,0xf0000
     298:	00003eb7          	lui	t4,0x3
     29c:	00002337          	lui	t1,0x2
     2a0:	000028b7          	lui	a7,0x2
     2a4:	04080813          	addi	a6,a6,64 # f0000040 <__crt0_stack_top+0x6fffe040>
     2a8:	04450513          	addi	a0,a0,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     2ac:	04858593          	addi	a1,a1,72 # f0000048 <__crt0_stack_top+0x6fffe048>
     2b0:	04c60613          	addi	a2,a2,76 # f000004c <__crt0_stack_top+0x6fffe04c>
     2b4:	05068693          	addi	a3,a3,80 # f0000050 <__crt0_stack_top+0x6fffe050>
     2b8:	05470713          	addi	a4,a4,84 # f0000054 <__crt0_stack_top+0x6fffe054>
     2bc:	06f12623          	sw	a5,108(sp)
    phase_cycles.activation_load += phase_cycle() - activation_start;
     2c0:	00300793          	li	a5,3
     2c4:	804e8c13          	addi	s8,t4,-2044 # 2804 <vww_weights>
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     2c8:	05012a23          	sw	a6,84(sp)
     2cc:	04a12c23          	sw	a0,88(sp)
     2d0:	04b12e23          	sw	a1,92(sp)
     2d4:	06c12023          	sw	a2,96(sp)
     2d8:	06d12223          	sw	a3,100(sp)
     2dc:	06e12423          	sw	a4,104(sp)
    phase_cycles.activation_load += phase_cycle() - activation_start;
     2e0:	02f12423          	sw	a5,40(sp)
    uint32_t polls = 0;
     2e4:	02012823          	sw	zero,48(sp)
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
                break;
            }
            if (tile_polls == POLL_LIMIT) {
     2e8:	20000b93          	li	s7,512
    if (result > VWW_ACT_MAX) {
     2ec:	07f00b13          	li	s6,127
    if (result < VWW_ACT_MIN) {
     2f0:	f8000a93          	li	s5,-128
     2f4:	7c488f13          	addi	t5,a7,1988 # 27c4 <vww_multiplier>
     2f8:	7b430f93          	addi	t6,t1,1972 # 27b4 <vww_shift>
     2fc:	8b418293          	addi	t0,gp,-1868 # 800000b4 <corrected_bias>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     300:	b00027f3          	csrr	a5,mcycle
           ((uint32_t)(uint8_t)third << 16) |
     304:	010c4703          	lbu	a4,16(s8)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     308:	02f12e23          	sw	a5,60(sp)
           ((uint32_t)(uint8_t)second << 8) |
     30c:	008c4783          	lbu	a5,8(s8)
           ((uint32_t)(uint8_t)third << 16) |
     310:	01071713          	slli	a4,a4,0x10
    return (uint32_t)(uint8_t)first |
     314:	000c4683          	lbu	a3,0(s8)
           ((uint32_t)(uint8_t)second << 8) |
     318:	00879793          	slli	a5,a5,0x8
     31c:	00e7e7b3          	or	a5,a5,a4
           ((uint32_t)(uint8_t)fourth << 24);
     320:	018c4703          	lbu	a4,24(s8)
           ((uint32_t)(uint8_t)second << 8) |
     324:	00d7e7b3          	or	a5,a5,a3
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     328:	f00006b7          	lui	a3,0xf0000
           ((uint32_t)(uint8_t)fourth << 24);
     32c:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     330:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     334:	05412703          	lw	a4,84(sp)
     338:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     33c:	009c4783          	lbu	a5,9(s8)
           ((uint32_t)(uint8_t)third << 16) |
     340:	011c4703          	lbu	a4,17(s8)
    return (uint32_t)(uint8_t)first |
     344:	001c4603          	lbu	a2,1(s8)
           ((uint32_t)(uint8_t)second << 8) |
     348:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     34c:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     350:	00e7e7b3          	or	a5,a5,a4
     354:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     358:	019c4603          	lbu	a2,25(s8)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     35c:	00068713          	mv	a4,a3
           ((uint32_t)(uint8_t)fourth << 24);
     360:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     364:	00c7e7b3          	or	a5,a5,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     368:	05812603          	lw	a2,88(sp)
     36c:	00f62023          	sw	a5,0(a2)
           ((uint32_t)(uint8_t)second << 8) |
     370:	00ac4783          	lbu	a5,10(s8)
           ((uint32_t)(uint8_t)third << 16) |
     374:	012c4603          	lbu	a2,18(s8)
           ((uint32_t)(uint8_t)second << 8) |
     378:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     37c:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     380:	00c7e7b3          	or	a5,a5,a2
    return (uint32_t)(uint8_t)first |
     384:	002c4603          	lbu	a2,2(s8)
           ((uint32_t)(uint8_t)second << 8) |
     388:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     38c:	01ac4603          	lbu	a2,26(s8)
     390:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     394:	00c7e7b3          	or	a5,a5,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     398:	05c12603          	lw	a2,92(sp)
     39c:	00f62023          	sw	a5,0(a2)
           ((uint32_t)(uint8_t)second << 8) |
     3a0:	00bc4783          	lbu	a5,11(s8)
           ((uint32_t)(uint8_t)third << 16) |
     3a4:	013c4603          	lbu	a2,19(s8)
           ((uint32_t)(uint8_t)second << 8) |
     3a8:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     3ac:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3b0:	00c7e7b3          	or	a5,a5,a2
    return (uint32_t)(uint8_t)first |
     3b4:	003c4603          	lbu	a2,3(s8)
           ((uint32_t)(uint8_t)second << 8) |
     3b8:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     3bc:	01bc4603          	lbu	a2,27(s8)
     3c0:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3c4:	00c7e7b3          	or	a5,a5,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3c8:	06012603          	lw	a2,96(sp)
     3cc:	00f62023          	sw	a5,0(a2)
           ((uint32_t)(uint8_t)second << 8) |
     3d0:	00cc4783          	lbu	a5,12(s8)
           ((uint32_t)(uint8_t)third << 16) |
     3d4:	014c4603          	lbu	a2,20(s8)
           ((uint32_t)(uint8_t)second << 8) |
     3d8:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     3dc:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3e0:	00c7e7b3          	or	a5,a5,a2
    return (uint32_t)(uint8_t)first |
     3e4:	004c4603          	lbu	a2,4(s8)
           ((uint32_t)(uint8_t)second << 8) |
     3e8:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     3ec:	01cc4603          	lbu	a2,28(s8)
     3f0:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3f4:	00c7e7b3          	or	a5,a5,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3f8:	06412603          	lw	a2,100(sp)
     3fc:	00f62023          	sw	a5,0(a2)
           ((uint32_t)(uint8_t)second << 8) |
     400:	00dc4783          	lbu	a5,13(s8)
           ((uint32_t)(uint8_t)third << 16) |
     404:	015c4603          	lbu	a2,21(s8)
           ((uint32_t)(uint8_t)second << 8) |
     408:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     40c:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     410:	00c7e7b3          	or	a5,a5,a2
    return (uint32_t)(uint8_t)first |
     414:	005c4603          	lbu	a2,5(s8)
           ((uint32_t)(uint8_t)second << 8) |
     418:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     41c:	01dc4603          	lbu	a2,29(s8)
     420:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     424:	00c7e7b3          	or	a5,a5,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     428:	06812603          	lw	a2,104(sp)
     42c:	00f62023          	sw	a5,0(a2)
           ((uint32_t)(uint8_t)second << 8) |
     430:	00ec4783          	lbu	a5,14(s8)
           ((uint32_t)(uint8_t)third << 16) |
     434:	016c4603          	lbu	a2,22(s8)
           ((uint32_t)(uint8_t)second << 8) |
     438:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     43c:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     440:	00c7e7b3          	or	a5,a5,a2
    return (uint32_t)(uint8_t)first |
     444:	006c4603          	lbu	a2,6(s8)
           ((uint32_t)(uint8_t)second << 8) |
     448:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     44c:	01ec4603          	lbu	a2,30(s8)
     450:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     454:	00c7e7b3          	or	a5,a5,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     458:	04f6ac23          	sw	a5,88(a3) # f0000058 <__crt0_stack_top+0x6fffe058>
           ((uint32_t)(uint8_t)second << 8) |
     45c:	00fc4783          	lbu	a5,15(s8)
           ((uint32_t)(uint8_t)third << 16) |
     460:	017c4683          	lbu	a3,23(s8)
    return (uint32_t)(uint8_t)first |
     464:	007c4603          	lbu	a2,7(s8)
           ((uint32_t)(uint8_t)second << 8) |
     468:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     46c:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     470:	00d7e7b3          	or	a5,a5,a3
           ((uint32_t)(uint8_t)fourth << 24);
     474:	01fc4683          	lbu	a3,31(s8)
           ((uint32_t)(uint8_t)second << 8) |
     478:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     47c:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     480:	00d7e7b3          	or	a5,a5,a3
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     484:	04f72e23          	sw	a5,92(a4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     488:	b00027f3          	csrr	a5,mcycle
        regs[START_WORD] = 1U;
     48c:	00100713          	li	a4,1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     490:	02f12623          	sw	a5,44(sp)
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     494:	f00006b7          	lui	a3,0xf0000
        regs[START_WORD] = 1U;
     498:	f00007b7          	lui	a5,0xf0000
     49c:	00e7a023          	sw	a4,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     4a0:	00468693          	addi	a3,a3,4 # f0000004 <__crt0_stack_top+0x6fffe004>
        uint32_t tile_polls = 0;
     4a4:	00000713          	li	a4,0
     4a8:	0080006f          	j	4b0 <layer_axi.constprop.0+0x2f0>
            if (tile_polls == POLL_LIMIT) {
     4ac:	55770463          	beq	a4,s7,9f4 <layer_axi.constprop.0+0x834>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     4b0:	0006a783          	lw	a5,0(a3)
            ++tile_polls;
     4b4:	00170713          	addi	a4,a4,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     4b8:	0017f793          	andi	a5,a5,1
     4bc:	fe0788e3          	beqz	a5,4ac <layer_axi.constprop.0+0x2ec>
                return 0;
            }
        } while (true);
        polls += tile_polls;
     4c0:	03012783          	lw	a5,48(sp)
     4c4:	00e787b3          	add	a5,a5,a4
     4c8:	02f12823          	sw	a5,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     4cc:	b00027f3          	csrr	a5,mcycle
     4d0:	02f12a23          	sw	a5,52(sp)
        const uint32_t read_start = phase_cycle();
#endif
#ifdef VWW_GROUP_ACCUMULATORS
        int32_t accumulated[PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS];
        for (uint32_t i = 0; i < PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS; ++i) {
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
     4d4:	f00007b7          	lui	a5,0xf0000
     4d8:	0807a703          	lw	a4,128(a5) # f0000080 <__crt0_stack_top+0x6fffe080>
     4dc:	f00007b7          	lui	a5,0xf0000
     4e0:	06e12823          	sw	a4,112(sp)
     4e4:	0847a703          	lw	a4,132(a5) # f0000084 <__crt0_stack_top+0x6fffe084>
     4e8:	f00007b7          	lui	a5,0xf0000
     4ec:	06e12a23          	sw	a4,116(sp)
     4f0:	0887a703          	lw	a4,136(a5) # f0000088 <__crt0_stack_top+0x6fffe088>
     4f4:	f00007b7          	lui	a5,0xf0000
     4f8:	06e12c23          	sw	a4,120(sp)
     4fc:	08c7a703          	lw	a4,140(a5) # f000008c <__crt0_stack_top+0x6fffe08c>
     500:	f00007b7          	lui	a5,0xf0000
     504:	06e12e23          	sw	a4,124(sp)
     508:	0907a703          	lw	a4,144(a5) # f0000090 <__crt0_stack_top+0x6fffe090>
     50c:	f00007b7          	lui	a5,0xf0000
     510:	08e12023          	sw	a4,128(sp)
     514:	0947a703          	lw	a4,148(a5) # f0000094 <__crt0_stack_top+0x6fffe094>
     518:	f00007b7          	lui	a5,0xf0000
     51c:	08e12223          	sw	a4,132(sp)
     520:	0987a703          	lw	a4,152(a5) # f0000098 <__crt0_stack_top+0x6fffe098>
     524:	f00007b7          	lui	a5,0xf0000
     528:	08e12423          	sw	a4,136(sp)
     52c:	09c7a703          	lw	a4,156(a5) # f000009c <__crt0_stack_top+0x6fffe09c>
     530:	f00007b7          	lui	a5,0xf0000
     534:	08e12623          	sw	a4,140(sp)
     538:	0a07a703          	lw	a4,160(a5) # f00000a0 <__crt0_stack_top+0x6fffe0a0>
     53c:	f00007b7          	lui	a5,0xf0000
     540:	08e12823          	sw	a4,144(sp)
     544:	0a47a703          	lw	a4,164(a5) # f00000a4 <__crt0_stack_top+0x6fffe0a4>
     548:	f00007b7          	lui	a5,0xf0000
     54c:	08e12a23          	sw	a4,148(sp)
     550:	0a87a703          	lw	a4,168(a5) # f00000a8 <__crt0_stack_top+0x6fffe0a8>
     554:	f00007b7          	lui	a5,0xf0000
     558:	08e12c23          	sw	a4,152(sp)
     55c:	0ac7a703          	lw	a4,172(a5) # f00000ac <__crt0_stack_top+0x6fffe0ac>
     560:	f00007b7          	lui	a5,0xf0000
     564:	08e12e23          	sw	a4,156(sp)
     568:	0b07a703          	lw	a4,176(a5) # f00000b0 <__crt0_stack_top+0x6fffe0b0>
     56c:	f00007b7          	lui	a5,0xf0000
     570:	0ae12023          	sw	a4,160(sp)
     574:	0b47a703          	lw	a4,180(a5) # f00000b4 <__crt0_stack_top+0x6fffe0b4>
     578:	f00007b7          	lui	a5,0xf0000
     57c:	0ae12223          	sw	a4,164(sp)
     580:	0b87a703          	lw	a4,184(a5) # f00000b8 <__crt0_stack_top+0x6fffe0b8>
     584:	f00007b7          	lui	a5,0xf0000
     588:	0bc78793          	addi	a5,a5,188 # f00000bc <__crt0_stack_top+0x6fffe0bc>
     58c:	0ae12423          	sw	a4,168(sp)
     590:	0007a783          	lw	a5,0(a5)
     594:	0af12623          	sw	a5,172(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     598:	b00027f3          	csrr	a5,mcycle
    const int32_t shift = vww_shift[channel];
     59c:	000f8983          	lb	s3,0(t6)
     5a0:	001f8483          	lb	s1,1(t6)
     5a4:	002f8403          	lb	s0,2(t6)
     5a8:	003f8383          	lb	t2,3(t6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     5ac:	02f12c23          	sw	a5,56(sp)
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     5b0:	41300eb3          	neg	t4,s3
     5b4:	41f9d793          	srai	a5,s3,0x1f
     5b8:	00fefeb3          	and	t4,t4,a5
     5bc:	40900e33          	neg	t3,s1
     5c0:	41f4d793          	srai	a5,s1,0x1f
     5c4:	00fe7e33          	and	t3,t3,a5
     5c8:	40800333          	neg	t1,s0
     5cc:	41f45793          	srai	a5,s0,0x1f
     5d0:	00f37333          	and	t1,t1,a5
     5d4:	407008b3          	neg	a7,t2
     5d8:	41f3d793          	srai	a5,t2,0x1f
     5dc:	00f8f8b3          	and	a7,a7,a5
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5e0:	00100793          	li	a5,1
     5e4:	01d79833          	sll	a6,a5,t4
     5e8:	01c79533          	sll	a0,a5,t3
     5ec:	006795b3          	sll	a1,a5,t1
     5f0:	01179633          	sll	a2,a5,a7
#ifdef VWW_GROUP_ACCUMULATORS
                const int32_t raw = accumulated[index];
#else
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
#endif
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5f4:	0002a783          	lw	a5,0(t0)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5f8:	fff80813          	addi	a6,a6,-1
     5fc:	fff50513          	addi	a0,a0,-1
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     600:	04f12023          	sw	a5,64(sp)
     604:	0042a783          	lw	a5,4(t0)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     608:	fff58593          	addi	a1,a1,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     60c:	fff44c93          	not	s9,s0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     610:	04f12423          	sw	a5,72(sp)
     614:	0082a783          	lw	a5,8(t0)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     618:	fff60613          	addi	a2,a2,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     61c:	fff3ca13          	not	s4,t2
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     620:	00f12823          	sw	a5,16(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     624:	008f2783          	lw	a5,8(t5)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     628:	41fcdc93          	srai	s9,s9,0x1f
     62c:	41fa5a13          	srai	s4,s4,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     630:	04f12623          	sw	a5,76(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     634:	00185793          	srli	a5,a6,0x1
     638:	04f12223          	sw	a5,68(sp)
     63c:	00155793          	srli	a5,a0,0x1
     640:	00f12623          	sw	a5,12(sp)
     644:	0015d793          	srli	a5,a1,0x1
     648:	00f12c23          	sw	a5,24(sp)
     64c:	00165793          	srli	a5,a2,0x1
     650:	02f12223          	sw	a5,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     654:	019477b3          	and	a5,s0,s9
     658:	00f12a23          	sw	a5,20(sp)
     65c:	0143f7b3          	and	a5,t2,s4
     660:	02f12023          	sw	a5,32(sp)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     664:	00c2a783          	lw	a5,12(t0)
     668:	02812383          	lw	t2,40(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     66c:	fff9cd93          	not	s11,s3
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     670:	00f12e23          	sw	a5,28(sp)
     674:	06c12783          	lw	a5,108(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     678:	fff4cd13          	not	s10,s1
     67c:	41fddd93          	srai	s11,s11,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     680:	000f2683          	lw	a3,0(t5)
     684:	004f2703          	lw	a4,4(t5)
     688:	05e12823          	sw	t5,80(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     68c:	41fd5d13          	srai	s10,s10,0x1f
     690:	01b9fdb3          	and	s11,s3,s11
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     694:	00cf2983          	lw	s3,12(t5)
     698:	04012f03          	lw	t5,64(sp)
     69c:	05f12023          	sw	t6,64(sp)
     6a0:	04412f83          	lw	t6,68(sp)
     6a4:	04512223          	sw	t0,68(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6a8:	01a4fd33          	and	s10,s1,s10
     6ac:	04812283          	lw	t0,72(sp)
     6b0:	007784b3          	add	s1,a5,t2
     6b4:	05812423          	sw	s8,72(sp)
     6b8:	04c12783          	lw	a5,76(sp)
     6bc:	07010413          	addi	s0,sp,112
     6c0:	000d0c13          	mv	s8,s10
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6c4:	00042383          	lw	t2,0(s0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     6c8:	40000cb7          	lui	s9,0x40000
     6cc:	00000a13          	li	s4,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6d0:	007f03b3          	add	t2,t5,t2
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     6d4:	01b393b3          	sll	t2,t2,s11
    const int64_t product = (int64_t)value * multiplier;
     6d8:	02d39d33          	mulh	s10,t2,a3
     6dc:	02d383b3          	mul	t2,t2,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     6e0:	000d5863          	bgez	s10,6f0 <layer_axi.constprop.0+0x530>
     6e4:	c0000cb7          	lui	s9,0xc0000
     6e8:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     6ec:	fff00a13          	li	s4,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     6f0:	007c83b3          	add	t2,s9,t2
     6f4:	0193bcb3          	sltu	s9,t2,s9
     6f8:	01aa0a33          	add	s4,s4,s10
     6fc:	014c8a33          	add	s4,s9,s4
     700:	41fa5c93          	srai	s9,s4,0x1f
     704:	001cdc93          	srli	s9,s9,0x1
     708:	007c83b3          	add	t2,s9,t2
     70c:	0193bcb3          	sltu	s9,t2,s9
     710:	014c8cb3          	add	s9,s9,s4
     714:	001c9c93          	slli	s9,s9,0x1
     718:	01f3d393          	srli	t2,t2,0x1f
     71c:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     720:	01f3dc93          	srli	s9,t2,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     724:	00787a33          	and	s4,a6,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     728:	01fc8cb3          	add	s9,s9,t6
    return (value >> exponent) + (remainder > threshold);
     72c:	014cba33          	sltu	s4,s9,s4
     730:	41d3d3b3          	sra	t2,t2,t4
     734:	007a0a33          	add	s4,s4,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     738:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     73c:	014b5463          	bge	s6,s4,744 <layer_axi.constprop.0+0x584>
     740:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     744:	015a5463          	bge	s4,s5,74c <layer_axi.constprop.0+0x58c>
     748:	f8000a13          	li	s4,-128
    return (int8_t)result;
     74c:	01448023          	sb	s4,0(s1)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     750:	00442383          	lw	t2,4(s0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     754:	40000cb7          	lui	s9,0x40000
     758:	00000a13          	li	s4,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     75c:	007283b3          	add	t2,t0,t2
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     760:	018393b3          	sll	t2,t2,s8
    const int64_t product = (int64_t)value * multiplier;
     764:	02e39d33          	mulh	s10,t2,a4
     768:	02e383b3          	mul	t2,t2,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     76c:	000d5863          	bgez	s10,77c <layer_axi.constprop.0+0x5bc>
     770:	c0000cb7          	lui	s9,0xc0000
     774:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     778:	fff00a13          	li	s4,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     77c:	007c83b3          	add	t2,s9,t2
     780:	0193bcb3          	sltu	s9,t2,s9
     784:	01aa0a33          	add	s4,s4,s10
     788:	014c8a33          	add	s4,s9,s4
     78c:	41fa5c93          	srai	s9,s4,0x1f
     790:	001cdc93          	srli	s9,s9,0x1
     794:	007c83b3          	add	t2,s9,t2
     798:	0193bcb3          	sltu	s9,t2,s9
     79c:	014c8cb3          	add	s9,s9,s4
     7a0:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7a4:	00c12a03          	lw	s4,12(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     7a8:	01f3d393          	srli	t2,t2,0x1f
     7ac:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7b0:	01f3dc93          	srli	s9,t2,0x1f
     7b4:	014c8cb3          	add	s9,s9,s4
    const uint32_t remainder = (uint32_t)value & mask;
     7b8:	00757a33          	and	s4,a0,t2
    return (value >> exponent) + (remainder > threshold);
     7bc:	014cba33          	sltu	s4,s9,s4
     7c0:	41c3d3b3          	sra	t2,t2,t3
     7c4:	007a0a33          	add	s4,s4,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     7c8:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     7cc:	014b5463          	bge	s6,s4,7d4 <layer_axi.constprop.0+0x614>
     7d0:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     7d4:	015a5463          	bge	s4,s5,7dc <layer_axi.constprop.0+0x61c>
     7d8:	f8000a13          	li	s4,-128
    return (int8_t)result;
     7dc:	014480a3          	sb	s4,1(s1)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     7e0:	01012d03          	lw	s10,16(sp)
     7e4:	00842383          	lw	t2,8(s0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     7e8:	40000cb7          	lui	s9,0x40000
     7ec:	00000a13          	li	s4,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     7f0:	007d03b3          	add	t2,s10,t2
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     7f4:	01412d03          	lw	s10,20(sp)
     7f8:	01a393b3          	sll	t2,t2,s10
    const int64_t product = (int64_t)value * multiplier;
     7fc:	02f39d33          	mulh	s10,t2,a5
     800:	02f383b3          	mul	t2,t2,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     804:	000d5863          	bgez	s10,814 <layer_axi.constprop.0+0x654>
     808:	c0000cb7          	lui	s9,0xc0000
     80c:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     810:	fff00a13          	li	s4,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     814:	007c83b3          	add	t2,s9,t2
     818:	0193bcb3          	sltu	s9,t2,s9
     81c:	01aa0a33          	add	s4,s4,s10
     820:	014c8a33          	add	s4,s9,s4
     824:	41fa5c93          	srai	s9,s4,0x1f
     828:	001cdc93          	srli	s9,s9,0x1
     82c:	007c83b3          	add	t2,s9,t2
     830:	0193bcb3          	sltu	s9,t2,s9
     834:	014c8cb3          	add	s9,s9,s4
     838:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     83c:	01812a03          	lw	s4,24(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     840:	01f3d393          	srli	t2,t2,0x1f
     844:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     848:	01f3dc93          	srli	s9,t2,0x1f
     84c:	014c8cb3          	add	s9,s9,s4
    const uint32_t remainder = (uint32_t)value & mask;
     850:	0075fa33          	and	s4,a1,t2
    return (value >> exponent) + (remainder > threshold);
     854:	014cba33          	sltu	s4,s9,s4
     858:	4063d3b3          	sra	t2,t2,t1
     85c:	007a0a33          	add	s4,s4,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     860:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     864:	014b5463          	bge	s6,s4,86c <layer_axi.constprop.0+0x6ac>
     868:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     86c:	015a5463          	bge	s4,s5,874 <layer_axi.constprop.0+0x6b4>
     870:	f8000a13          	li	s4,-128
    return (int8_t)result;
     874:	01448123          	sb	s4,2(s1)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     878:	01c12d03          	lw	s10,28(sp)
     87c:	00c42383          	lw	t2,12(s0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     880:	40000cb7          	lui	s9,0x40000
     884:	00000a13          	li	s4,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     888:	007d03b3          	add	t2,s10,t2
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     88c:	02012d03          	lw	s10,32(sp)
     890:	01a393b3          	sll	t2,t2,s10
    const int64_t product = (int64_t)value * multiplier;
     894:	03339d33          	mulh	s10,t2,s3
     898:	033383b3          	mul	t2,t2,s3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     89c:	000d5863          	bgez	s10,8ac <layer_axi.constprop.0+0x6ec>
     8a0:	c0000cb7          	lui	s9,0xc0000
     8a4:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     8a8:	fff00a13          	li	s4,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     8ac:	007c83b3          	add	t2,s9,t2
     8b0:	0193bcb3          	sltu	s9,t2,s9
     8b4:	01aa0a33          	add	s4,s4,s10
     8b8:	014c8a33          	add	s4,s9,s4
     8bc:	41fa5c93          	srai	s9,s4,0x1f
     8c0:	001cdc93          	srli	s9,s9,0x1
     8c4:	007c83b3          	add	t2,s9,t2
     8c8:	0193bcb3          	sltu	s9,t2,s9
     8cc:	014c8cb3          	add	s9,s9,s4
     8d0:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     8d4:	02412a03          	lw	s4,36(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     8d8:	01f3d393          	srli	t2,t2,0x1f
     8dc:	007c83b3          	add	t2,s9,t2
    const uint32_t threshold = (mask >> 1) + (value < 0);
     8e0:	01f3dc93          	srli	s9,t2,0x1f
     8e4:	014c8cb3          	add	s9,s9,s4
    const uint32_t remainder = (uint32_t)value & mask;
     8e8:	00767a33          	and	s4,a2,t2
    return (value >> exponent) + (remainder > threshold);
     8ec:	014cba33          	sltu	s4,s9,s4
     8f0:	4113d3b3          	sra	t2,t2,a7
     8f4:	007a0a33          	add	s4,s4,t2
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     8f8:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     8fc:	014b5463          	bge	s6,s4,904 <layer_axi.constprop.0+0x744>
     900:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     904:	015a5463          	bge	s4,s5,90c <layer_axi.constprop.0+0x74c>
     908:	f8000a13          	li	s4,-128
    return (int8_t)result;
     90c:	014481a3          	sb	s4,3(s1)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     910:	01040413          	addi	s0,s0,16
     914:	0b010393          	addi	t2,sp,176
     918:	01048493          	addi	s1,s1,16
     91c:	da7414e3          	bne	s0,t2,6c4 <layer_axi.constprop.0+0x504>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     920:	05012f03          	lw	t5,80(sp)
     924:	04012f83          	lw	t6,64(sp)
     928:	04412283          	lw	t0,68(sp)
     92c:	04812c03          	lw	s8,72(sp)
     930:	b0002673          	csrr	a2,mcycle
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     934:	02812703          	lw	a4,40(sp)
                                                                      channel);
            }
        }
#ifdef VWW_PROFILE_PHASES
        const uint32_t end = phase_cycle();
        phase_cycles.weight_load += wait_start - weight_start;
     938:	00492783          	lw	a5,4(s2)
        phase_cycles.start_wait += read_start - wait_start;
        phase_cycles.accumulator_read += requantize_start - read_start;
     93c:	03812583          	lw	a1,56(sp)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     940:	00470713          	addi	a4,a4,4
     944:	02e12423          	sw	a4,40(sp)
        phase_cycles.weight_load += wait_start - weight_start;
     948:	02c12703          	lw	a4,44(sp)
        phase_cycles.start_wait += read_start - wait_start;
     94c:	00892683          	lw	a3,8(s2)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     950:	020c0c13          	addi	s8,s8,32
        phase_cycles.weight_load += wait_start - weight_start;
     954:	00f707b3          	add	a5,a4,a5
     958:	03c12703          	lw	a4,60(sp)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     95c:	01028293          	addi	t0,t0,16
     960:	004f8f93          	addi	t6,t6,4
        phase_cycles.weight_load += wait_start - weight_start;
     964:	40e787b3          	sub	a5,a5,a4
        phase_cycles.accumulator_read += requantize_start - read_start;
     968:	00c92703          	lw	a4,12(s2)
        phase_cycles.weight_load += wait_start - weight_start;
     96c:	00f92223          	sw	a5,4(s2)
        phase_cycles.start_wait += read_start - wait_start;
     970:	02c12783          	lw	a5,44(sp)
        phase_cycles.accumulator_read += requantize_start - read_start;
     974:	00e58733          	add	a4,a1,a4
        phase_cycles.start_wait += read_start - wait_start;
     978:	03412583          	lw	a1,52(sp)
     97c:	40f686b3          	sub	a3,a3,a5
        phase_cycles.requantize += end - requantize_start;
     980:	01092783          	lw	a5,16(s2)
        phase_cycles.start_wait += read_start - wait_start;
     984:	00b686b3          	add	a3,a3,a1
        phase_cycles.requantize += end - requantize_start;
     988:	03812583          	lw	a1,56(sp)
        phase_cycles.start_wait += read_start - wait_start;
     98c:	00d92423          	sw	a3,8(s2)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     990:	010f0f13          	addi	t5,t5,16
        phase_cycles.requantize += end - requantize_start;
     994:	40b787b3          	sub	a5,a5,a1
        phase_cycles.accumulator_read += requantize_start - read_start;
     998:	03412583          	lw	a1,52(sp)
        phase_cycles.requantize += end - requantize_start;
     99c:	00c787b3          	add	a5,a5,a2
     9a0:	00f92823          	sw	a5,16(s2)
        phase_cycles.accumulator_read += requantize_start - read_start;
     9a4:	40b70733          	sub	a4,a4,a1
     9a8:	00e92623          	sw	a4,12(s2)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     9ac:	02812703          	lw	a4,40(sp)
     9b0:	01300793          	li	a5,19
     9b4:	94f716e3          	bne	a4,a5,300 <layer_axi.constprop.0+0x140>
#endif
    }
    return polls;
}
     9b8:	0dc12403          	lw	s0,220(sp)
     9bc:	03012503          	lw	a0,48(sp)
     9c0:	0d812483          	lw	s1,216(sp)
     9c4:	0d412903          	lw	s2,212(sp)
     9c8:	0d012983          	lw	s3,208(sp)
     9cc:	0cc12a03          	lw	s4,204(sp)
     9d0:	0c812a83          	lw	s5,200(sp)
     9d4:	0c412b03          	lw	s6,196(sp)
     9d8:	0c012b83          	lw	s7,192(sp)
     9dc:	0bc12c03          	lw	s8,188(sp)
     9e0:	0b812c83          	lw	s9,184(sp)
     9e4:	0b412d03          	lw	s10,180(sp)
     9e8:	0b012d83          	lw	s11,176(sp)
     9ec:	0e010113          	addi	sp,sp,224
     9f0:	00008067          	ret
                return 0;
     9f4:	02012823          	sw	zero,48(sp)
     9f8:	fc1ff06f          	j	9b8 <layer_axi.constprop.0+0x7f8>

000009fc <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     9fc:	fc010113          	addi	sp,sp,-64
     a00:	03712023          	sw	s7,32(sp)
     a04:	01812e23          	sw	s8,28(sp)
     a08:	01912c23          	sw	s9,24(sp)
     a0c:	01a12a23          	sw	s10,20(sp)
     a10:	01b12823          	sw	s11,16(sp)
     a14:	02812e23          	sw	s0,60(sp)
     a18:	02912c23          	sw	s1,56(sp)
     a1c:	03212a23          	sw	s2,52(sp)
     a20:	03312823          	sw	s3,48(sp)
     a24:	03412623          	sw	s4,44(sp)
     a28:	03512423          	sw	s5,40(sp)
     a2c:	03612223          	sw	s6,36(sp)
     a30:	89418f13          	addi	t5,gp,-1900 # 80000094 <input_block>
     a34:	85418f93          	addi	t6,gp,-1964 # 80000054 <output_sw>
     a38:	8f418b93          	addi	s7,gp,-1804 # 800000f4 <__neorv32_rte_vector_lut>
     a3c:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     a40:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     a44:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     a48:	f8000c13          	li	s8,-128
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a4c:	000037b7          	lui	a5,0x3
     a50:	80478693          	addi	a3,a5,-2044 # 2804 <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     a54:	000f0b03          	lb	s6,0(t5)
     a58:	000027b7          	lui	a5,0x2
     a5c:	001f0a83          	lb	s5,1(t5)
     a60:	002f0a03          	lb	s4,2(t5)
     a64:	003f0983          	lb	s3,3(t5)
     a68:	004f0903          	lb	s2,4(t5)
     a6c:	005f0483          	lb	s1,5(t5)
     a70:	006f0403          	lb	s0,6(t5)
     a74:	007f0383          	lb	t2,7(t5)
     a78:	7b478e93          	addi	t4,a5,1972 # 27b4 <vww_shift>
     a7c:	000027b7          	lui	a5,0x2
     a80:	8b418893          	addi	a7,gp,-1868 # 800000b4 <corrected_bias>
     a84:	7c478e13          	addi	t3,a5,1988 # 27c4 <vww_multiplier>
     a88:	000f8313          	mv	t1,t6
     a8c:	01e12223          	sw	t5,4(sp)
     a90:	01f12423          	sw	t6,8(sp)
     a94:	01012623          	sw	a6,12(sp)
     a98:	00068583          	lb	a1,0(a3)
     a9c:	00168783          	lb	a5,1(a3)
     aa0:	00268803          	lb	a6,2(a3)
     aa4:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     aa8:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     aac:	00368603          	lb	a2,3(a3)
     ab0:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     ab4:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     ab8:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     abc:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     ac0:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     ac4:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     ac8:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     acc:	00a585b3          	add	a1,a1,a0
     ad0:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     ad4:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     ad8:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     adc:	03480833          	mul	a6,a6,s4
     ae0:	00b787b3          	add	a5,a5,a1
     ae4:	ffe68583          	lb	a1,-2(a3)
     ae8:	03360633          	mul	a2,a2,s3
     aec:	00f80833          	add	a6,a6,a5
     af0:	fff68783          	lb	a5,-1(a3)
     af4:	032f0f33          	mul	t5,t5,s2
     af8:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     afc:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     b00:	02950533          	mul	a0,a0,s1
     b04:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     b08:	fff84613          	not	a2,a6
     b0c:	41f65613          	srai	a2,a2,0x1f
     b10:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     b14:	028585b3          	mul	a1,a1,s0
     b18:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     b1c:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     b20:	027787b3          	mul	a5,a5,t2
     b24:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     b28:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     b2c:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     b30:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     b34:	00085a63          	bgez	a6,b48 <layer_sw.constprop.0+0x14c>
     b38:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     b3c:	01ed1533          	sll	a0,s10,t5
     b40:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     b44:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     b48:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     b4c:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     b50:	02b79633          	mulh	a2,a5,a1
     b54:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     b58:	00064663          	bltz	a2,b64 <layer_sw.constprop.0+0x168>
     b5c:	40000737          	lui	a4,0x40000
     b60:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     b64:	00f707b3          	add	a5,a4,a5
     b68:	00e7b733          	sltu	a4,a5,a4
     b6c:	00cf8633          	add	a2,t6,a2
     b70:	00c705b3          	add	a1,a4,a2
     b74:	41f5d613          	srai	a2,a1,0x1f
     b78:	00165613          	srli	a2,a2,0x1
     b7c:	00f607b3          	add	a5,a2,a5
     b80:	00c7b633          	sltu	a2,a5,a2
     b84:	00b60633          	add	a2,a2,a1
     b88:	01f7d713          	srli	a4,a5,0x1f
     b8c:	00161613          	slli	a2,a2,0x1
     b90:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     b94:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     b98:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     b9c:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     ba0:	41e75733          	sra	a4,a4,t5
     ba4:	00a7b7b3          	sltu	a5,a5,a0
     ba8:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     bac:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     bb0:	00fcd463          	bge	s9,a5,bb8 <layer_sw.constprop.0+0x1bc>
     bb4:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     bb8:	0187d463          	bge	a5,s8,bc0 <layer_sw.constprop.0+0x1c4>
     bbc:	f8000793          	li	a5,-128
    return (int8_t)result;
     bc0:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     bc4:	00130313          	addi	t1,t1,1
     bc8:	ed7898e3          	bne	a7,s7,a98 <layer_sw.constprop.0+0x9c>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     bcc:	00c12803          	lw	a6,12(sp)
     bd0:	00412f03          	lw	t5,4(sp)
     bd4:	00812f83          	lw	t6,8(sp)
     bd8:	01080813          	addi	a6,a6,16
     bdc:	04000793          	li	a5,64
     be0:	008f0f13          	addi	t5,t5,8
     be4:	010f8f93          	addi	t6,t6,16
     be8:	e6f812e3          	bne	a6,a5,a4c <layer_sw.constprop.0+0x50>
}
     bec:	03c12403          	lw	s0,60(sp)
     bf0:	03812483          	lw	s1,56(sp)
     bf4:	03412903          	lw	s2,52(sp)
     bf8:	03012983          	lw	s3,48(sp)
     bfc:	02c12a03          	lw	s4,44(sp)
     c00:	02812a83          	lw	s5,40(sp)
     c04:	02412b03          	lw	s6,36(sp)
     c08:	02012b83          	lw	s7,32(sp)
     c0c:	01c12c03          	lw	s8,28(sp)
     c10:	01812c83          	lw	s9,24(sp)
     c14:	01412d03          	lw	s10,20(sp)
     c18:	01012d83          	lw	s11,16(sp)
     c1c:	04010113          	addi	sp,sp,64
     c20:	00008067          	ret

00000c24 <main>:

static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

int main(void) {
     c24:	f6010113          	addi	sp,sp,-160
     c28:	08112e23          	sw	ra,156(sp)
     c2c:	08812c23          	sw	s0,152(sp)
     c30:	08912a23          	sw	s1,148(sp)
     c34:	09212823          	sw	s2,144(sp)
     c38:	09312623          	sw	s3,140(sp)
     c3c:	09412423          	sw	s4,136(sp)
     c40:	09512223          	sw	s5,132(sp)
     c44:	09612023          	sw	s6,128(sp)
     c48:	07712e23          	sw	s7,124(sp)
     c4c:	07812c23          	sw	s8,120(sp)
     c50:	07912a23          	sw	s9,116(sp)
     c54:	07a12823          	sw	s10,112(sp)
     c58:	07b12623          	sw	s11,108(sp)
    neorv32_rte_setup();
     c5c:	100010ef          	jal	1d5c <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     c60:	000055b7          	lui	a1,0x5
     c64:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     c68:	00000613          	li	a2,0
     c6c:	fff50537          	lui	a0,0xfff50
     c70:	1a0010ef          	jal	1e10 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     c74:	00100793          	li	a5,1
     c78:	3207b073          	csrc	mcountinhibit,a5
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     c7c:	00007937          	lui	s2,0x7
     c80:	ffffe4b7          	lui	s1,0xffffe
     c84:	000063b7          	lui	t2,0x6
     c88:	000052b7          	lui	t0,0x5
     c8c:	00006fb7          	lui	t6,0x6
     c90:	00007f37          	lui	t5,0x7
     c94:	00005eb7          	lui	t4,0x5
     c98:	ffffee37          	lui	t3,0xffffe
     c9c:	ffffb337          	lui	t1,0xffffb
     ca0:	0000a8b7          	lui	a7,0xa
     ca4:	ffffa837          	lui	a6,0xffffa
     ca8:	ffffc537          	lui	a0,0xffffc
     cac:	000065b7          	lui	a1,0x6
     cb0:	0000a637          	lui	a2,0xa
     cb4:	ffff56b7          	lui	a3,0xffff5
     cb8:	00001737          	lui	a4,0x1
     cbc:	8b418793          	addi	a5,gp,-1868 # 800000b4 <corrected_bias>
     cc0:	b5890913          	addi	s2,s2,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     cc4:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     cc8:	2ab68693          	addi	a3,a3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     ccc:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     cd0:	c5648493          	addi	s1,s1,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     cd4:	cf338393          	addi	t2,t2,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     cd8:	cc628293          	addi	t0,t0,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     cdc:	05ef8f93          	addi	t6,t6,94 # 605e <__neorv32_rom_size+0x205e>
     ce0:	eedf0f13          	addi	t5,t5,-275 # 6eed <__neorv32_rom_size+0x2eed>
     ce4:	12ee8e93          	addi	t4,t4,302 # 512e <__neorv32_rom_size+0x112e>
     ce8:	adae0e13          	addi	t3,t3,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     cec:	3c930313          	addi	t1,t1,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     cf0:	c7088893          	addi	a7,a7,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     cf4:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     cf8:	ab458593          	addi	a1,a1,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     cfc:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     d00:	0127a023          	sw	s2,0(a5)
     d04:	0307a423          	sw	a6,40(a5)
     d08:	02d7ac23          	sw	a3,56(a5)
     d0c:	02e7ae23          	sw	a4,60(a5)
     d10:	0097a223          	sw	s1,4(a5)
     d14:	0077a423          	sw	t2,8(a5)
     d18:	0057a623          	sw	t0,12(a5)
     d1c:	01f7a823          	sw	t6,16(a5)
     d20:	01e7aa23          	sw	t5,20(a5)
     d24:	01d7ac23          	sw	t4,24(a5)
     d28:	01c7ae23          	sw	t3,28(a5)
     d2c:	0267a023          	sw	t1,32(a5)
     d30:	0317a223          	sw	a7,36(a5)
     d34:	02a7a623          	sw	a0,44(a5)
     d38:	02b7a823          	sw	a1,48(a5)
     d3c:	02c7aa23          	sw	a2,52(a5)
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    prepare_bias();

    struct timing sw = {.min = UINT32_MAX};
    struct timing axi = {.min = UINT32_MAX};
     d40:	fff00793          	li	a5,-1
    struct timing empty = {.min = UINT32_MAX};
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
     d44:	811ca437          	lui	s0,0x811ca
    struct timing axi = {.min = UINT32_MAX};
     d48:	04f12223          	sw	a5,68(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d4c:	001967b7          	lui	a5,0x196
    struct timing sw = {.min = UINT32_MAX};
     d50:	fff00693          	li	a3,-1
    uint32_t axi_hash = FNV_OFFSET;
     d54:	dc540413          	addi	s0,s0,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
     d58:	8b418713          	addi	a4,gp,-1868 # 800000b4 <corrected_bias>
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     d5c:	7feb3837          	lui	a6,0x7feb3
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d60:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    uint32_t sw_hash = FNV_OFFSET;
     d64:	00040d93          	mv	s11,s0
    struct timing sw = {.min = UINT32_MAX};
     d68:	02d12c23          	sw	a3,56(sp)
    struct timing empty = {.min = UINT32_MAX};
     d6c:	02d12423          	sw	a3,40(sp)
     d70:	00e12a23          	sw	a4,20(sp)
            state *= UINT32_C(0x7feb352d);
     d74:	52d80813          	addi	a6,a6,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d78:	00f12c23          	sw	a5,24(sp)
     d7c:	02012223          	sw	zero,36(sp)
    struct timing axi = {.min = UINT32_MAX};
     d80:	04012423          	sw	zero,72(sp)
     d84:	02012a23          	sw	zero,52(sp)
    struct timing sw = {.min = UINT32_MAX};
     d88:	02012e23          	sw	zero,60(sp)
     d8c:	02012823          	sw	zero,48(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
     d90:	04012823          	sw	zero,80(sp)
    int8_t first_sw = 0;
     d94:	04012a23          	sw	zero,84(sp)
    uint32_t first_mismatch = 0;
     d98:	04012c23          	sw	zero,88(sp)
    uint32_t mismatches = 0;
     d9c:	00000913          	li	s2,0
    uint32_t total_polls = 0;
     da0:	04012023          	sw	zero,64(sp)
    struct timing empty = {.min = UINT32_MAX};
     da4:	02012623          	sw	zero,44(sp)
     da8:	00000993          	li	s3,0
    for (uint32_t row = 0; row < 4; ++row) {
     dac:	032cc7b7          	lui	a5,0x32cc
     db0:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     db4:	02f987b3          	mul	a5,s3,a5
     db8:	3c6ef737          	lui	a4,0x3c6ef
     dbc:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     dc0:	00299693          	slli	a3,s3,0x2
     dc4:	04d12623          	sw	a3,76(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     dc8:	00b1d6b7          	lui	a3,0xb1d
     dcc:	0032dcb7          	lui	s9,0x32d
     dd0:	004c3337          	lui	t1,0x4c3
     dd4:	0065ac37          	lui	s8,0x65a
     dd8:	007f0bb7          	lui	s7,0x7f0
     ddc:	00e787b3          	add	a5,a5,a4
    for (uint32_t row = 0; row < 4; ++row) {
     de0:	00cb3737          	lui	a4,0xcb3
     de4:	06870713          	addi	a4,a4,104 # cb3068 <__neorv32_rom_size+0xcaf068>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     de8:	00986d37          	lui	s10,0x986
     dec:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     df0:	00e12e23          	sw	a4,28(sp)
int main(void) {
     df4:	00299493          	slli	s1,s3,0x2
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     df8:	c1ac8c93          	addi	s9,s9,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     dfc:	22730313          	addi	t1,t1,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     e00:	834c0c13          	addi	s8,s8,-1996 # 659834 <__neorv32_rom_size+0x655834>
     e04:	e41b8b93          	addi	s7,s7,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     e08:	44ed0d13          	addi	s10,s10,1102 # 98644e <__neorv32_rom_size+0x98244e>
     e0c:	02d12023          	sw	a3,32(sp)
     e10:	89418713          	addi	a4,gp,-1900 # 80000094 <input_block>
     e14:	05312e23          	sw	s3,92(sp)
     e18:	01812683          	lw	a3,24(sp)
     e1c:	01978e33          	add	t3,a5,s9
     e20:	006788b3          	add	a7,a5,t1
     e24:	00d78eb3          	add	t4,a5,a3
     e28:	02012683          	lw	a3,32(sp)
     e2c:	01878533          	add	a0,a5,s8
     e30:	017785b3          	add	a1,a5,s7
     e34:	01a78633          	add	a2,a5,s10
     e38:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
     e3c:	0107df13          	srli	t5,a5,0x10
     e40:	010edb13          	srli	s6,t4,0x10
     e44:	010e5a93          	srli	s5,t3,0x10
     e48:	0108da13          	srli	s4,a7,0x10
     e4c:	01055993          	srli	s3,a0,0x10
     e50:	0105d393          	srli	t2,a1,0x10
     e54:	01065293          	srli	t0,a2,0x10
     e58:	0106df93          	srli	t6,a3,0x10
     e5c:	00ff4f33          	xor	t5,t5,a5
     e60:	01db4eb3          	xor	t4,s6,t4
     e64:	01cace33          	xor	t3,s5,t3
     e68:	011a48b3          	xor	a7,s4,a7
     e6c:	00a9c533          	xor	a0,s3,a0
     e70:	00b3c5b3          	xor	a1,t2,a1
     e74:	00c2c633          	xor	a2,t0,a2
     e78:	00dfc6b3          	xor	a3,t6,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     e7c:	42048063          	beqz	s1,129c <main+0x678>
            state *= UINT32_C(0x7feb352d);
     e80:	030f02b3          	mul	t0,t5,a6
     e84:	030e8fb3          	mul	t6,t4,a6
            state ^= state >> 15;
     e88:	00f2df13          	srli	t5,t0,0xf
     e8c:	005f4f33          	xor	t5,t5,t0
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     e90:	018f5f13          	srli	t5,t5,0x18
            input[row * 8U + channel] = pixel == 0U
     e94:	f80f0e93          	addi	t4,t5,-128
            state *= UINT32_C(0x7feb352d);
     e98:	030e02b3          	mul	t0,t3,a6
            state ^= state >> 15;
     e9c:	00ffdf13          	srli	t5,t6,0xf
     ea0:	01ff4f33          	xor	t5,t5,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ea4:	018f5f13          	srli	t5,t5,0x18
            input[row * 8U + channel] = pixel == 0U
     ea8:	f80f0f13          	addi	t5,t5,-128
            state *= UINT32_C(0x7feb352d);
     eac:	03088fb3          	mul	t6,a7,a6
            state ^= state >> 15;
     eb0:	00f2de13          	srli	t3,t0,0xf
     eb4:	005e4e33          	xor	t3,t3,t0
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     eb8:	018e5e13          	srli	t3,t3,0x18
            input[row * 8U + channel] = pixel == 0U
     ebc:	f80e0e13          	addi	t3,t3,-128
            state *= UINT32_C(0x7feb352d);
     ec0:	030502b3          	mul	t0,a0,a6
            state ^= state >> 15;
     ec4:	00ffd893          	srli	a7,t6,0xf
     ec8:	01f8c8b3          	xor	a7,a7,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ecc:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     ed0:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     ed4:	03058fb3          	mul	t6,a1,a6
            state ^= state >> 15;
     ed8:	00f2d513          	srli	a0,t0,0xf
     edc:	00554533          	xor	a0,a0,t0
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ee0:	01855513          	srli	a0,a0,0x18
            input[row * 8U + channel] = pixel == 0U
     ee4:	f8050513          	addi	a0,a0,-128
            state *= UINT32_C(0x7feb352d);
     ee8:	030602b3          	mul	t0,a2,a6
            state ^= state >> 15;
     eec:	00ffd593          	srli	a1,t6,0xf
     ef0:	01f5c5b3          	xor	a1,a1,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ef4:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     ef8:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     efc:	03068fb3          	mul	t6,a3,a6
            state ^= state >> 15;
     f00:	00f2d613          	srli	a2,t0,0xf
     f04:	00564633          	xor	a2,a2,t0
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     f08:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     f0c:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     f10:	00ffd693          	srli	a3,t6,0xf
     f14:	01f6c6b3          	xor	a3,a3,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     f18:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     f1c:	f8068693          	addi	a3,a3,-128
     f20:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     f24:	01c12683          	lw	a3,28(sp)
            input[row * 8U + channel] = pixel == 0U
     f28:	01d70023          	sb	t4,0(a4)
     f2c:	01e700a3          	sb	t5,1(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     f30:	00d787b3          	add	a5,a5,a3
     f34:	01412683          	lw	a3,20(sp)
            input[row * 8U + channel] = pixel == 0U
     f38:	01c70123          	sb	t3,2(a4)
     f3c:	011701a3          	sb	a7,3(a4)
     f40:	00a70223          	sb	a0,4(a4)
     f44:	00b702a3          	sb	a1,5(a4)
     f48:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     f4c:	00870713          	addi	a4,a4,8
     f50:	00148493          	addi	s1,s1,1
     f54:	ecd712e3          	bne	a4,a3,e18 <main+0x1f4>
    __asm__ volatile ("" ::: "memory");
     f58:	05c12983          	lw	s3,92(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     f5c:	4f4000ef          	jal	1450 <neorv32_cpu_get_cycle>
     f60:	00050a93          	mv	s5,a0
     f64:	00b12e23          	sw	a1,28(sp)
     f68:	4e8000ef          	jal	1450 <neorv32_cpu_get_cycle>
     f6c:	00050493          	mv	s1,a0
     f70:	02b12023          	sw	a1,32(sp)
     f74:	4dc000ef          	jal	1450 <neorv32_cpu_get_cycle>
     f78:	00050b13          	mv	s6,a0
     f7c:	00058d13          	mv	s10,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     f80:	a7dff0ef          	jal	9fc <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     f84:	4cc000ef          	jal	1450 <neorv32_cpu_get_cycle>
     f88:	00050a13          	mv	s4,a0
     f8c:	04b12e23          	sw	a1,92(sp)
     f90:	4c0000ef          	jal	1450 <neorv32_cpu_get_cycle>
     f94:	00050b93          	mv	s7,a0
     f98:	00058c93          	mv	s9,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     f9c:	a24ff0ef          	jal	1c0 <layer_axi.constprop.0>
     fa0:	00050c13          	mv	s8,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     fa4:	4ac000ef          	jal	1450 <neorv32_cpu_get_cycle>
        const uint64_t axi_cycles = read_cycles() - axi_start;

        if (polls == 0U) {
     fa8:	7feb3837          	lui	a6,0x7feb3
     fac:	52d80813          	addi	a6,a6,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
     fb0:	3e0c0463          	beqz	s8,1398 <main+0x774>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     fb4:	05c12783          	lw	a5,92(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     fb8:	419586b3          	sub	a3,a1,s9
        const uint64_t empty_cycles = read_cycles() - empty_start;
     fbc:	02012703          	lw	a4,32(sp)
     fc0:	01c12583          	lw	a1,28(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     fc4:	416a0b33          	sub	s6,s4,s6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     fc8:	41750bb3          	sub	s7,a0,s7
        const uint64_t sw_cycles = read_cycles() - sw_start;
     fcc:	016a38b3          	sltu	a7,s4,s6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     fd0:	01753533          	sltu	a0,a0,s7
        const uint64_t empty_cycles = read_cycles() - empty_start;
     fd4:	41548ab3          	sub	s5,s1,s5
        const uint64_t sw_cycles = read_cycles() - sw_start;
     fd8:	41a787b3          	sub	a5,a5,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     fdc:	0154b633          	sltu	a2,s1,s5
     fe0:	40b70733          	sub	a4,a4,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;
     fe4:	411787b3          	sub	a5,a5,a7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     fe8:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     fec:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     ff0:	000b0593          	mv	a1,s6
     ff4:	00078613          	mv	a2,a5
     ff8:	2cf6f463          	bgeu	a3,a5,12c0 <main+0x69c>
     ffc:	000b8593          	mv	a1,s7
    1000:	00068613          	mv	a2,a3
    1004:	2cc77463          	bgeu	a4,a2,12cc <main+0x6a8>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    1008:	00eae633          	or	a2,s5,a4
    100c:	2c060463          	beqz	a2,12d4 <main+0x6b0>
    1010:	02412603          	lw	a2,36(sp)
    1014:	fff64613          	not	a2,a2
    1018:	2a071e63          	bnez	a4,12d4 <main+0x6b0>
    101c:	2b566c63          	bltu	a2,s5,12d4 <main+0x6b0>
    timing->total += cycles;
    1020:	02412703          	lw	a4,36(sp)
    1024:	01570733          	add	a4,a4,s5
    1028:	02e12223          	sw	a4,36(sp)
    if (cycles < timing->min) {
    102c:	02812703          	lw	a4,40(sp)
    1030:	34eae263          	bltu	s5,a4,1374 <main+0x750>
    if (cycles > timing->max) {
    1034:	02c12703          	lw	a4,44(sp)
    1038:	33576a63          	bltu	a4,s5,136c <main+0x748>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    103c:	00fb6733          	or	a4,s6,a5
    1040:	28070a63          	beqz	a4,12d4 <main+0x6b0>
    1044:	03012703          	lw	a4,48(sp)
    1048:	fff74713          	not	a4,a4
    104c:	28079463          	bnez	a5,12d4 <main+0x6b0>
    1050:	29676263          	bltu	a4,s6,12d4 <main+0x6b0>
    timing->total += cycles;
    1054:	03012783          	lw	a5,48(sp)
    1058:	016787b3          	add	a5,a5,s6
    105c:	02f12823          	sw	a5,48(sp)
    if (cycles < timing->min) {
    1060:	03812783          	lw	a5,56(sp)
    1064:	00fb7463          	bgeu	s6,a5,106c <main+0x448>
    1068:	03612c23          	sw	s6,56(sp)
    if (cycles > timing->max) {
    106c:	03c12783          	lw	a5,60(sp)
    1070:	0167f463          	bgeu	a5,s6,1078 <main+0x454>
    1074:	03612e23          	sw	s6,60(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    1078:	00dbe7b3          	or	a5,s7,a3
    107c:	24078c63          	beqz	a5,12d4 <main+0x6b0>
    1080:	03412783          	lw	a5,52(sp)
    1084:	fff7c793          	not	a5,a5
    1088:	24069663          	bnez	a3,12d4 <main+0x6b0>
    108c:	2577e463          	bltu	a5,s7,12d4 <main+0x6b0>
    timing->total += cycles;
    1090:	03412783          	lw	a5,52(sp)
    1094:	017787b3          	add	a5,a5,s7
    1098:	02f12a23          	sw	a5,52(sp)
    if (cycles < timing->min) {
    109c:	04412783          	lw	a5,68(sp)
    10a0:	2efbe263          	bltu	s7,a5,1384 <main+0x760>
    if (cycles > timing->max) {
    10a4:	04812783          	lw	a5,72(sp)
    10a8:	2d77ea63          	bltu	a5,s7,137c <main+0x758>
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
    10ac:	04012783          	lw	a5,64(sp)
    10b0:	05012e03          	lw	t3,80(sp)
    10b4:	05412e83          	lw	t4,84(sp)
    10b8:	018787b3          	add	a5,a5,s8
    10bc:	04f12023          	sw	a5,64(sp)
        for (uint32_t i = 0; i < active_outputs; ++i) {
    10c0:	05812f03          	lw	t5,88(sp)
    10c4:	85418793          	addi	a5,gp,-1964 # 80000054 <output_sw>
    10c8:	00699313          	slli	t1,s3,0x6
    10cc:	800005b7          	lui	a1,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    10d0:	01000537          	lui	a0,0x1000
    10d4:	04078893          	addi	a7,a5,64
    10d8:	40f30333          	sub	t1,t1,a5
    10dc:	01458593          	addi	a1,a1,20 # 80000014 <output_axi>
    10e0:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    10e4:	00078703          	lb	a4,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
    10e8:	00058683          	lb	a3,0(a1)
        for (uint32_t i = 0; i < active_outputs; ++i) {
    10ec:	00158593          	addi	a1,a1,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    10f0:	0ff77613          	zext.b	a2,a4
    10f4:	01b64db3          	xor	s11,a2,s11
    10f8:	0ff6f613          	zext.b	a2,a3
    10fc:	00864433          	xor	s0,a2,s0
    1100:	02ad8db3          	mul	s11,s11,a0
    1104:	02a40433          	mul	s0,s0,a0
            if (output_sw[i] != output_axi[i]) {
    1108:	00e68c63          	beq	a3,a4,1120 <main+0x4fc>
                if (mismatches == 0U) {
    110c:	00091863          	bnez	s2,111c <main+0x4f8>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
    1110:	00068e13          	mv	t3,a3
                    first_sw = output_sw[i];
    1114:	00070e93          	mv	t4,a4
                    first_mismatch = block * active_outputs + i;
    1118:	00f30f33          	add	t5,t1,a5
                }
                ++mismatches;
    111c:	00190913          	addi	s2,s2,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
    1120:	00178793          	addi	a5,a5,1
    1124:	fcf890e3          	bne	a7,a5,10e4 <main+0x4c0>
    for (; block < VWW_BLOCKS; ++block) {
    1128:	05c12823          	sw	t3,80(sp)
    112c:	05d12a23          	sw	t4,84(sp)
    1130:	05e12c23          	sw	t5,88(sp)
    1134:	00198993          	addi	s3,s3,1
    1138:	00400793          	li	a5,4
    113c:	c6f998e3          	bne	s3,a5,dac <main+0x188>
    1140:	01000793          	li	a5,16
    1144:	04f12623          	sw	a5,76(sp)
    1148:	00098313          	mv	t1,s3
            }
        }
    }

    if (mismatches != 0U) {
    114c:	1a091463          	bnez	s2,12f4 <main+0x6d0>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1150:	04012783          	lw	a5,64(sp)
    1154:	04c12883          	lw	a7,76(sp)
    1158:	03412803          	lw	a6,52(sp)
    115c:	00f12423          	sw	a5,8(sp)
    1160:	03012783          	lw	a5,48(sp)
    1164:	000025b7          	lui	a1,0x2
    1168:	00631693          	slli	a3,t1,0x6
    116c:	00030613          	mv	a2,t1
    1170:	00812223          	sw	s0,4(sp)
    1174:	3b858593          	addi	a1,a1,952 # 23b8 <__fini_array_end+0x54>
    1178:	00090713          	mv	a4,s2
    117c:	fff50537          	lui	a0,0xfff50
    1180:	01b12023          	sw	s11,0(sp)
    1184:	00612a23          	sw	t1,20(sp)
    1188:	114010ef          	jal	229c <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    118c:	04812783          	lw	a5,72(sp)
    1190:	04412703          	lw	a4,68(sp)
    1194:	03c12683          	lw	a3,60(sp)
    1198:	03812603          	lw	a2,56(sp)
    119c:	000025b7          	lui	a1,0x2
    11a0:	3e058593          	addi	a1,a1,992 # 23e0 <__fini_array_end+0x7c>
    11a4:	fff50537          	lui	a0,0xfff50
    11a8:	0f4010ef          	jal	229c <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    11ac:	02c12703          	lw	a4,44(sp)
    11b0:	02812683          	lw	a3,40(sp)
    11b4:	02412603          	lw	a2,36(sp)
    11b8:	000025b7          	lui	a1,0x2
    11bc:	3fc58593          	addi	a1,a1,1020 # 23fc <__fini_array_end+0x98>
    11c0:	fff50537          	lui	a0,0xfff50
    11c4:	0d8010ef          	jal	229c <neorv32_uart_printf>
#ifdef VWW_PROFILE_PHASES
    struct timing phase_empty = {.min = UINT32_MAX};
    const uint32_t phase_windows = block * PHASE_WINDOWS_PER_BLOCK;
    11c8:	01412303          	lw	t1,20(sp)
    struct timing phase_empty = {.min = UINT32_MAX};
    11cc:	00000413          	li	s0,0
    const uint32_t phase_windows = block * PHASE_WINDOWS_PER_BLOCK;
    11d0:	00431493          	slli	s1,t1,0x4
    11d4:	006484b3          	add	s1,s1,t1
    for (uint32_t window = 0; window < phase_windows; ++window) {
    11d8:	1a030a63          	beqz	t1,138c <main+0x768>
    struct timing phase_empty = {.min = UINT32_MAX};
    11dc:	fff00993          	li	s3,-1
    11e0:	00000a13          	li	s4,0
    for (uint32_t window = 0; window < phase_windows; ++window) {
    11e4:	00000613          	li	a2,0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11e8:	b0002773          	csrr	a4,mcycle
    11ec:	b00026f3          	csrr	a3,mcycle
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    11f0:	fff44593          	not	a1,s0
        const uint32_t start = phase_cycle();
        const uint32_t elapsed = phase_cycle() - start;
    11f4:	40e687b3          	sub	a5,a3,a4
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    11f8:	12e68263          	beq	a3,a4,131c <main+0x6f8>
    11fc:	12f5e063          	bltu	a1,a5,131c <main+0x6f8>
    for (uint32_t window = 0; window < phase_windows; ++window) {
    1200:	00160613          	addi	a2,a2,1
    timing->total += cycles;
    1204:	00f40433          	add	s0,s0,a5
    if (cycles < timing->min) {
    1208:	0137f463          	bgeu	a5,s3,1210 <main+0x5ec>
    120c:	00078993          	mv	s3,a5
    if (cycles > timing->max) {
    1210:	00fa7463          	bgeu	s4,a5,1218 <main+0x5f4>
    1214:	00078a13          	mv	s4,a5
    for (uint32_t window = 0; window < phase_windows; ++window) {
    1218:	fcc498e3          	bne	s1,a2,11e8 <main+0x5c4>
        if (!record_timing(&phase_empty, elapsed)) {
            neorv32_uart0_printf("VWW_ERROR,PHASE_CYCLE_RANGE,%u\n", window);
            return 1;
        }
    }
    neorv32_uart0_printf("VWW_PHASES,%u,%u,%u,%u,%u\n",
    121c:	80000637          	lui	a2,0x80000
    1220:	00060613          	mv	a2,a2
    1224:	01062803          	lw	a6,16(a2) # 80000010 <phase_cycles+0x10>
    1228:	00c62783          	lw	a5,12(a2)
    122c:	00862703          	lw	a4,8(a2)
    1230:	00462683          	lw	a3,4(a2)
    1234:	00062603          	lw	a2,0(a2)
    1238:	000025b7          	lui	a1,0x2
    123c:	43058593          	addi	a1,a1,1072 # 2430 <__fini_array_end+0xcc>
    1240:	fff50537          	lui	a0,0xfff50
    1244:	00612a23          	sw	t1,20(sp)
    1248:	054010ef          	jal	229c <neorv32_uart_printf>
                         phase_cycles.activation_load, phase_cycles.weight_load,
                         phase_cycles.start_wait, phase_cycles.accumulator_read,
                         phase_cycles.requantize);
    neorv32_uart0_printf("VWW_PHASE_EMPTY,%u,%u,%u,%u\n", phase_windows, phase_empty.total,
    124c:	000025b7          	lui	a1,0x2
    1250:	000a0793          	mv	a5,s4
    1254:	00098713          	mv	a4,s3
    1258:	00040693          	mv	a3,s0
    125c:	00048613          	mv	a2,s1
    1260:	44c58593          	addi	a1,a1,1100 # 244c <__fini_array_end+0xe8>
    1264:	fff50537          	lui	a0,0xfff50
    1268:	034010ef          	jal	229c <neorv32_uart_printf>
#endif
#ifdef VWW_WEIGHT_REUSE
    neorv32_uart0_printf("VWW_RESIDENT_B,%u,%u,%u,%u\n", reuse_interval, active_pixels,
                         refills, refill_cycles);
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
    126c:	000025b7          	lui	a1,0x2
    1270:	46c58593          	addi	a1,a1,1132 # 246c <__fini_array_end+0x108>
    1274:	fff50537          	lui	a0,0xfff50
    1278:	431000ef          	jal	1ea8 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    127c:	80000537          	lui	a0,0x80000
    1280:	1e4000ef          	jal	1464 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
    1284:	01412303          	lw	t1,20(sp)
    1288:	01203933          	snez	s2,s2
    128c:	ffc30513          	addi	a0,t1,-4
    1290:	00a03533          	snez	a0,a0
    1294:	01256533          	or	a0,a0,s2
    1298:	0980006f          	j	1330 <main+0x70c>
            input[row * 8U + channel] = pixel == 0U
    129c:	f8000e93          	li	t4,-128
    12a0:	000e8f13          	mv	t5,t4
    12a4:	000e8e13          	mv	t3,t4
    12a8:	000e8893          	mv	a7,t4
    12ac:	000e8513          	mv	a0,t4
    12b0:	000e8593          	mv	a1,t4
    12b4:	000e8613          	mv	a2,t4
    12b8:	000e8693          	mv	a3,t4
    12bc:	c65ff06f          	j	f20 <main+0x2fc>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    12c0:	d4d792e3          	bne	a5,a3,1004 <main+0x3e0>
    12c4:	d56bf0e3          	bgeu	s7,s6,1004 <main+0x3e0>
    12c8:	d35ff06f          	j	ffc <main+0x3d8>
    12cc:	00e61463          	bne	a2,a4,12d4 <main+0x6b0>
    12d0:	d2baece3          	bltu	s5,a1,1008 <main+0x3e4>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    12d4:	000025b7          	lui	a1,0x2
    12d8:	37c58593          	addi	a1,a1,892 # 237c <__fini_array_end+0x18>
    12dc:	00098613          	mv	a2,s3
    12e0:	fff50537          	lui	a0,0xfff50
    12e4:	01312a23          	sw	s3,20(sp)
    12e8:	7b5000ef          	jal	229c <neorv32_uart_printf>
            break;
    12ec:	01412303          	lw	t1,20(sp)
    if (mismatches != 0U) {
    12f0:	e60900e3          	beqz	s2,1150 <main+0x52c>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    12f4:	05012703          	lw	a4,80(sp)
    12f8:	05412683          	lw	a3,84(sp)
    12fc:	05812603          	lw	a2,88(sp)
    1300:	000025b7          	lui	a1,0x2
    1304:	39858593          	addi	a1,a1,920 # 2398 <__fini_array_end+0x34>
    1308:	fff50537          	lui	a0,0xfff50
    130c:	00612a23          	sw	t1,20(sp)
    1310:	78d000ef          	jal	229c <neorv32_uart_printf>
    1314:	01412303          	lw	t1,20(sp)
    1318:	e39ff06f          	j	1150 <main+0x52c>
            neorv32_uart0_printf("VWW_ERROR,PHASE_CYCLE_RANGE,%u\n", window);
    131c:	000025b7          	lui	a1,0x2
    1320:	fff50537          	lui	a0,0xfff50
    1324:	41058593          	addi	a1,a1,1040 # 2410 <__fini_array_end+0xac>
    1328:	775000ef          	jal	229c <neorv32_uart_printf>
            return 1;
    132c:	00100513          	li	a0,1
}
    1330:	09c12083          	lw	ra,156(sp)
    1334:	09812403          	lw	s0,152(sp)
    1338:	09412483          	lw	s1,148(sp)
    133c:	09012903          	lw	s2,144(sp)
    1340:	08c12983          	lw	s3,140(sp)
    1344:	08812a03          	lw	s4,136(sp)
    1348:	08412a83          	lw	s5,132(sp)
    134c:	08012b03          	lw	s6,128(sp)
    1350:	07c12b83          	lw	s7,124(sp)
    1354:	07812c03          	lw	s8,120(sp)
    1358:	07412c83          	lw	s9,116(sp)
    135c:	07012d03          	lw	s10,112(sp)
    1360:	06c12d83          	lw	s11,108(sp)
    1364:	0a010113          	addi	sp,sp,160
    1368:	00008067          	ret
    if (cycles > timing->max) {
    136c:	03512623          	sw	s5,44(sp)
    1370:	ccdff06f          	j	103c <main+0x418>
    if (cycles < timing->min) {
    1374:	03512423          	sw	s5,40(sp)
    1378:	cbdff06f          	j	1034 <main+0x410>
    if (cycles > timing->max) {
    137c:	05712423          	sw	s7,72(sp)
    1380:	d2dff06f          	j	10ac <main+0x488>
    if (cycles < timing->min) {
    1384:	05712223          	sw	s7,68(sp)
    1388:	d1dff06f          	j	10a4 <main+0x480>
    struct timing phase_empty = {.min = UINT32_MAX};
    138c:	00000a13          	li	s4,0
    1390:	fff00993          	li	s3,-1
    1394:	e89ff06f          	j	121c <main+0x5f8>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1398:	000025b7          	lui	a1,0x2
    139c:	36458593          	addi	a1,a1,868 # 2364 <__fini_array_end>
    13a0:	f3dff06f          	j	12dc <main+0x6b8>

000013a4 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    13a4:	000027b7          	lui	a5,0x2
    13a8:	47c78793          	addi	a5,a5,1148 # 247c <__fini_array_end+0x118>
    13ac:	0047a683          	lw	a3,4(a5)
    13b0:	0087a703          	lw	a4,8(a5)
    13b4:	0007a803          	lw	a6,0(a5)
    13b8:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    13bc:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    13c0:	00d12823          	sw	a3,16(sp)
    13c4:	00e12a23          	sw	a4,20(sp)
    13c8:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    13cc:	00012e23          	sw	zero,28(sp)
    13d0:	02012023          	sw	zero,32(sp)
    13d4:	02012223          	sw	zero,36(sp)
    13d8:	02012423          	sw	zero,40(sp)
    13dc:	02012623          	sw	zero,44(sp)
    13e0:	02012823          	sw	zero,48(sp)
    13e4:	02012a23          	sw	zero,52(sp)
    13e8:	02012c23          	sw	zero,56(sp)
    13ec:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    13f0:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    13f4:	ffe60693          	addi	a3,a2,-2
    13f8:	00e00793          	li	a5,14
    13fc:	03f10713          	addi	a4,sp,63
    1400:	04d7e263          	bltu	a5,a3,1444 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1404:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1408:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    140c:	00058693          	mv	a3,a1
    num /= base;
    1410:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1414:	00f107b3          	add	a5,sp,a5
    1418:	00c7c783          	lbu	a5,12(a5)
    141c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1420:	fec6f2e3          	bgeu	a3,a2,1404 <neorv32_aux_itoa+0x60>
    1424:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1428:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    142c:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1430:	00070663          	beqz	a4,143c <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1434:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    1438:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    143c:	04010713          	addi	a4,sp,64
    1440:	fef714e3          	bne	a4,a5,1428 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1444:	00050023          	sb	zero,0(a0)
}
    1448:	04010113          	addi	sp,sp,64
    144c:	00008067          	ret

00001450 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1450:	c80027f3          	rdcycleh	a5
    1454:	c0002573          	rdcycle	a0
    1458:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    145c:	fef59ae3          	bne	a1,a5,1450 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    1460:	00008067          	ret

00001464 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1464:	fffc07b7          	lui	a5,0xfffc0
    1468:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    146c:	00008067          	ret

00001470 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1470:	34011073          	csrw	mscratch,sp
    1474:	f8010113          	addi	sp,sp,-128
    1478:	00112223          	sw	ra,4(sp)
    147c:	340110f3          	csrrw	ra,mscratch,sp
    1480:	00112423          	sw	ra,8(sp)
    1484:	00312623          	sw	gp,12(sp)
    1488:	00412823          	sw	tp,16(sp)
    148c:	00512a23          	sw	t0,20(sp)
    1490:	00612c23          	sw	t1,24(sp)
    1494:	00712e23          	sw	t2,28(sp)
    1498:	02812023          	sw	s0,32(sp)
    149c:	02912223          	sw	s1,36(sp)
    14a0:	02a12423          	sw	a0,40(sp)
    14a4:	02b12623          	sw	a1,44(sp)
    14a8:	02c12823          	sw	a2,48(sp)
    14ac:	02d12a23          	sw	a3,52(sp)
    14b0:	02e12c23          	sw	a4,56(sp)
    14b4:	02f12e23          	sw	a5,60(sp)
    14b8:	05012023          	sw	a6,64(sp)
    14bc:	05112223          	sw	a7,68(sp)
    14c0:	05212423          	sw	s2,72(sp)
    14c4:	05312623          	sw	s3,76(sp)
    14c8:	05412823          	sw	s4,80(sp)
    14cc:	05512a23          	sw	s5,84(sp)
    14d0:	05612c23          	sw	s6,88(sp)
    14d4:	05712e23          	sw	s7,92(sp)
    14d8:	07812023          	sw	s8,96(sp)
    14dc:	07912223          	sw	s9,100(sp)
    14e0:	07a12423          	sw	s10,104(sp)
    14e4:	07b12623          	sw	s11,108(sp)
    14e8:	07c12823          	sw	t3,112(sp)
    14ec:	07d12a23          	sw	t4,116(sp)
    14f0:	07e12c23          	sw	t5,120(sp)
    14f4:	07f12e23          	sw	t6,124(sp)
    14f8:	34202573          	csrr	a0,mcause
    14fc:	01855593          	srli	a1,a0,0x18
    1500:	01f57613          	andi	a2,a0,31
    1504:	00261613          	slli	a2,a2,0x2
    1508:	00b60633          	add	a2,a2,a1
    150c:	7ffff517          	auipc	a0,0x7ffff
    1510:	be850513          	addi	a0,a0,-1048 # 800000f4 <__neorv32_rte_vector_lut>
    1514:	00a60633          	add	a2,a2,a0
    1518:	00062603          	lw	a2,0(a2)
    151c:	000600e7          	jalr	a2
    1520:	34202573          	csrr	a0,mcause
    1524:	00054c63          	bltz	a0,153c <__neorv32_rte_core+0xcc>
    1528:	00100593          	li	a1,1
    152c:	00b50863          	beq	a0,a1,153c <__neorv32_rte_core+0xcc>
    1530:	341025f3          	csrr	a1,mepc
    1534:	00458513          	addi	a0,a1,4
    1538:	34151073          	csrw	mepc,a0
    153c:	00412083          	lw	ra,4(sp)
    1540:	00c12183          	lw	gp,12(sp)
    1544:	01012203          	lw	tp,16(sp)
    1548:	01412283          	lw	t0,20(sp)
    154c:	01812303          	lw	t1,24(sp)
    1550:	01c12383          	lw	t2,28(sp)
    1554:	02012403          	lw	s0,32(sp)
    1558:	02412483          	lw	s1,36(sp)
    155c:	02812503          	lw	a0,40(sp)
    1560:	02c12583          	lw	a1,44(sp)
    1564:	03012603          	lw	a2,48(sp)
    1568:	03412683          	lw	a3,52(sp)
    156c:	03812703          	lw	a4,56(sp)
    1570:	03c12783          	lw	a5,60(sp)
    1574:	04012803          	lw	a6,64(sp)
    1578:	04412883          	lw	a7,68(sp)
    157c:	04812903          	lw	s2,72(sp)
    1580:	04c12983          	lw	s3,76(sp)
    1584:	05012a03          	lw	s4,80(sp)
    1588:	05412a83          	lw	s5,84(sp)
    158c:	05812b03          	lw	s6,88(sp)
    1590:	05c12b83          	lw	s7,92(sp)
    1594:	06012c03          	lw	s8,96(sp)
    1598:	06412c83          	lw	s9,100(sp)
    159c:	06812d03          	lw	s10,104(sp)
    15a0:	06c12d83          	lw	s11,108(sp)
    15a4:	07012e03          	lw	t3,112(sp)
    15a8:	07412e83          	lw	t4,116(sp)
    15ac:	07812f03          	lw	t5,120(sp)
    15b0:	07c12f83          	lw	t6,124(sp)
    15b4:	00812103          	lw	sp,8(sp)
    15b8:	30200073          	mret

000015bc <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    15bc:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    15c4:	02112e23          	sw	ra,60(sp)
    15c8:	02812c23          	sw	s0,56(sp)
    15cc:	02912a23          	sw	s1,52(sp)
    15d0:	03212823          	sw	s2,48(sp)
    15d4:	03312623          	sw	s3,44(sp)
    15d8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15dc:	7f0000ef          	jal	1dcc <neorv32_uart_available>
    15e0:	0c051463          	bnez	a0,16a8 <__neorv32_rte_panic+0xec>
    15e4:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    15e8:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ec:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    15f0:	08078e63          	beqz	a5,168c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f4:	7d8000ef          	jal	1dcc <neorv32_uart_available>
    15f8:	0c051263          	bnez	a0,16bc <__neorv32_rte_panic+0x100>
    15fc:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1600:	00b7d713          	srli	a4,a5,0xb
    1604:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1608:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    160c:	04070263          	beqz	a4,1650 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1610:	7bc000ef          	jal	1dcc <neorv32_uart_available>
    1614:	0a051e63          	bnez	a0,16d0 <__neorv32_rte_panic+0x114>
    1618:	34202973          	csrr	s2,mcause
  switch (cause) {
    161c:	00b00793          	li	a5,11
    1620:	0527fa63          	bgeu	a5,s2,1674 <__neorv32_rte_panic+0xb8>
    1624:	800007b7          	lui	a5,0x80000
    1628:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    162c:	00f907b3          	add	a5,s2,a5
    1630:	01c00713          	li	a4,28
    1634:	0af76863          	bltu	a4,a5,16e4 <__neorv32_rte_panic+0x128>
    1638:	00003737          	lui	a4,0x3
    163c:	00279793          	slli	a5,a5,0x2
    1640:	88470713          	addi	a4,a4,-1916 # 2884 <vww_weights+0x80>
    1644:	00e787b3          	add	a5,a5,a4
    1648:	0007a783          	lw	a5,0(a5)
    164c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1650:	77c000ef          	jal	1dcc <neorv32_uart_available>
    1654:	fc0502e3          	beqz	a0,1618 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1658:	000025b7          	lui	a1,0x2
    165c:	4c058593          	addi	a1,a1,1216 # 24c0 <__fini_array_end+0x15c>
    1660:	fff50537          	lui	a0,0xfff50
    1664:	045000ef          	jal	1ea8 <neorv32_uart_puts>
    1668:	34202973          	csrr	s2,mcause
  switch (cause) {
    166c:	00b00793          	li	a5,11
    1670:	fb27eae3          	bltu	a5,s2,1624 <__neorv32_rte_panic+0x68>
    1674:	00003737          	lui	a4,0x3
    1678:	8f870713          	addi	a4,a4,-1800 # 28f8 <vww_weights+0xf4>
    167c:	00291793          	slli	a5,s2,0x2
    1680:	00e787b3          	add	a5,a5,a4
    1684:	0007a783          	lw	a5,0(a5)
    1688:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    168c:	740000ef          	jal	1dcc <neorv32_uart_available>
    1690:	f60506e3          	beqz	a0,15fc <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1694:	000025b7          	lui	a1,0x2
    1698:	4b458593          	addi	a1,a1,1204 # 24b4 <__fini_array_end+0x150>
    169c:	fff50537          	lui	a0,0xfff50
    16a0:	009000ef          	jal	1ea8 <neorv32_uart_puts>
    16a4:	f59ff06f          	j	15fc <__neorv32_rte_panic+0x40>
    16a8:	000025b7          	lui	a1,0x2
    16ac:	49058593          	addi	a1,a1,1168 # 2490 <__fini_array_end+0x12c>
    16b0:	fff50537          	lui	a0,0xfff50
    16b4:	7f4000ef          	jal	1ea8 <neorv32_uart_puts>
    16b8:	f2dff06f          	j	15e4 <__neorv32_rte_panic+0x28>
    16bc:	000025b7          	lui	a1,0x2
    16c0:	4ac58593          	addi	a1,a1,1196 # 24ac <__fini_array_end+0x148>
    16c4:	fff50537          	lui	a0,0xfff50
    16c8:	7e0000ef          	jal	1ea8 <neorv32_uart_puts>
    16cc:	f31ff06f          	j	15fc <__neorv32_rte_panic+0x40>
    16d0:	000025b7          	lui	a1,0x2
    16d4:	4bc58593          	addi	a1,a1,1212 # 24bc <__fini_array_end+0x158>
    16d8:	fff50537          	lui	a0,0xfff50
    16dc:	7cc000ef          	jal	1ea8 <neorv32_uart_puts>
    16e0:	f39ff06f          	j	1618 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16e4:	fff50537          	lui	a0,0xfff50
    16e8:	6e4000ef          	jal	1dcc <neorv32_uart_available>
    16ec:	62051a63          	bnez	a0,1d20 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    16f0:	00002437          	lui	s0,0x2
    16f4:	7a040413          	addi	s0,s0,1952 # 27a0 <__fini_array_end+0x43c>
    16f8:	00042583          	lw	a1,0(s0)
    16fc:	00442603          	lw	a2,4(s0)
    1700:	00842683          	lw	a3,8(s0)
    1704:	00c42703          	lw	a4,12(s0)
    1708:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    170c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1710:	00b12623          	sw	a1,12(sp)
    1714:	00c12823          	sw	a2,16(sp)
    1718:	00d12a23          	sw	a3,20(sp)
    171c:	00e12c23          	sw	a4,24(sp)
    1720:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1724:	6a8000ef          	jal	1dcc <neorv32_uart_available>
    1728:	50051a63          	bnez	a0,1c3c <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    172c:	00100993          	li	s3,1
    1730:	0480006f          	j	1778 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1734:	fff50537          	lui	a0,0xfff50
    1738:	00002437          	lui	s0,0x2
    173c:	690000ef          	jal	1dcc <neorv32_uart_available>
    1740:	7a040413          	addi	s0,s0,1952 # 27a0 <__fini_array_end+0x43c>
    1744:	fe0504e3          	beqz	a0,172c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1748:	000025b7          	lui	a1,0x2
    174c:	4f458593          	addi	a1,a1,1268 # 24f4 <__fini_array_end+0x190>
    1750:	fff50537          	lui	a0,0xfff50
    1754:	754000ef          	jal	1ea8 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1758:	00100993          	li	s3,1
    175c:	01c0006f          	j	1778 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1760:	fff50537          	lui	a0,0xfff50
    1764:	668000ef          	jal	1dcc <neorv32_uart_available>
    1768:	5e051063          	bnez	a0,1d48 <__neorv32_rte_panic_halt+0x4a8>
    176c:	00002437          	lui	s0,0x2
    1770:	7a040413          	addi	s0,s0,1952 # 27a0 <__fini_array_end+0x43c>
  uint32_t fatal = 0;
    1774:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1778:	fff50537          	lui	a0,0xfff50
    177c:	650000ef          	jal	1dcc <neorv32_uart_available>
    1780:	56051263          	bnez	a0,1ce4 <__neorv32_rte_panic_halt+0x444>
    1784:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1788:	00042583          	lw	a1,0(s0)
    178c:	00442603          	lw	a2,4(s0)
    1790:	00842683          	lw	a3,8(s0)
    1794:	00c42703          	lw	a4,12(s0)
    1798:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    179c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    17a0:	00b12623          	sw	a1,12(sp)
    17a4:	00c12823          	sw	a2,16(sp)
    17a8:	00d12a23          	sw	a3,20(sp)
    17ac:	00e12c23          	sw	a4,24(sp)
    17b0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17b4:	618000ef          	jal	1dcc <neorv32_uart_available>
    17b8:	4e051063          	bnez	a0,1c98 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17bc:	fff50537          	lui	a0,0xfff50
    17c0:	60c000ef          	jal	1dcc <neorv32_uart_available>
    17c4:	4c051063          	bnez	a0,1c84 <__neorv32_rte_panic_halt+0x3e4>
    17c8:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    17cc:	00042583          	lw	a1,0(s0)
    17d0:	00442603          	lw	a2,4(s0)
    17d4:	00842683          	lw	a3,8(s0)
    17d8:	00c42703          	lw	a4,12(s0)
    17dc:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    17e4:	00b12623          	sw	a1,12(sp)
    17e8:	00c12823          	sw	a2,16(sp)
    17ec:	00d12a23          	sw	a3,20(sp)
    17f0:	00e12c23          	sw	a4,24(sp)
    17f4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f8:	5d4000ef          	jal	1dcc <neorv32_uart_available>
    17fc:	02051c63          	bnez	a0,1834 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1800:	06094c63          	bltz	s2,1878 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1804:	08099863          	bnez	s3,1894 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1808:	fff50537          	lui	a0,0xfff50
    180c:	5c0000ef          	jal	1dcc <neorv32_uart_available>
    1810:	0a051263          	bnez	a0,18b4 <__neorv32_rte_panic_halt+0x14>
}
    1814:	03c12083          	lw	ra,60(sp)
    1818:	03812403          	lw	s0,56(sp)
    181c:	03412483          	lw	s1,52(sp)
    1820:	03012903          	lw	s2,48(sp)
    1824:	02c12983          	lw	s3,44(sp)
    1828:	02812a03          	lw	s4,40(sp)
    182c:	04010113          	addi	sp,sp,64
    1830:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1834:	03000593          	li	a1,48
    1838:	fff50537          	lui	a0,0xfff50
    183c:	658000ef          	jal	1e94 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1840:	07800593          	li	a1,120
    1844:	fff50537          	lui	a0,0xfff50
    1848:	64c000ef          	jal	1e94 <neorv32_uart_putc>
    184c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1850:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1854:	0084d7b3          	srl	a5,s1,s0
    1858:	00f7f793          	andi	a5,a5,15
    185c:	00f107b3          	add	a5,sp,a5
    1860:	00c7c583          	lbu	a1,12(a5)
    1864:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1868:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    186c:	628000ef          	jal	1e94 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1870:	ff4412e3          	bne	s0,s4,1854 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1874:	f80958e3          	bgez	s2,1804 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1878:	fff50537          	lui	a0,0xfff50
    187c:	550000ef          	jal	1dcc <neorv32_uart_available>
    1880:	48051663          	bnez	a0,1d0c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1884:	00100793          	li	a5,1
    1888:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    188c:	3047b073          	csrc	mie,a5
  if (fatal) {
    1890:	f6098ce3          	beqz	s3,1808 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1894:	fff50537          	lui	a0,0xfff50
    1898:	534000ef          	jal	1dcc <neorv32_uart_available>
    189c:	44051e63          	bnez	a0,1cf8 <__neorv32_rte_panic_halt+0x458>

000018a0 <__neorv32_rte_panic_halt>:
    asm volatile (
    18a0:	10500073          	wfi
    18a4:	ffdff06f          	j	18a0 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a8:	fff50537          	lui	a0,0xfff50
    18ac:	520000ef          	jal	1dcc <neorv32_uart_available>
    18b0:	f60502e3          	beqz	a0,1814 <__neorv32_rte_panic+0x258>
}
    18b4:	03812403          	lw	s0,56(sp)
    18b8:	03c12083          	lw	ra,60(sp)
    18bc:	03412483          	lw	s1,52(sp)
    18c0:	03012903          	lw	s2,48(sp)
    18c4:	02c12983          	lw	s3,44(sp)
    18c8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    18cc:	000025b7          	lui	a1,0x2
    18d0:	78458593          	addi	a1,a1,1924 # 2784 <__fini_array_end+0x420>
    18d4:	fff50537          	lui	a0,0xfff50
}
    18d8:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    18dc:	5cc0006f          	j	1ea8 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e0:	fff50537          	lui	a0,0xfff50
    18e4:	4e8000ef          	jal	1dcc <neorv32_uart_available>
    18e8:	44051663          	bnez	a0,1d34 <__neorv32_rte_panic_halt+0x494>
    18ec:	00002437          	lui	s0,0x2
    18f0:	7a040413          	addi	s0,s0,1952 # 27a0 <__fini_array_end+0x43c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    18f4:	00090993          	mv	s3,s2
    18f8:	e81ff06f          	j	1778 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18fc:	fff50537          	lui	a0,0xfff50
    1900:	4cc000ef          	jal	1dcc <neorv32_uart_available>
    1904:	e60504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1908:	000025b7          	lui	a1,0x2
    190c:	55858593          	addi	a1,a1,1368 # 2558 <__fini_array_end+0x1f4>
    1910:	fff50537          	lui	a0,0xfff50
    1914:	594000ef          	jal	1ea8 <neorv32_uart_puts>
    1918:	e55ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    191c:	fff50537          	lui	a0,0xfff50
    1920:	4ac000ef          	jal	1dcc <neorv32_uart_available>
    1924:	e40504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1928:	000025b7          	lui	a1,0x2
    192c:	52c58593          	addi	a1,a1,1324 # 252c <__fini_array_end+0x1c8>
    1930:	fff50537          	lui	a0,0xfff50
    1934:	574000ef          	jal	1ea8 <neorv32_uart_puts>
    1938:	e35ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    193c:	fff50537          	lui	a0,0xfff50
    1940:	48c000ef          	jal	1dcc <neorv32_uart_available>
    1944:	e20504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1948:	000025b7          	lui	a1,0x2
    194c:	54458593          	addi	a1,a1,1348 # 2544 <__fini_array_end+0x1e0>
    1950:	fff50537          	lui	a0,0xfff50
    1954:	554000ef          	jal	1ea8 <neorv32_uart_puts>
    1958:	e15ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    195c:	fff50537          	lui	a0,0xfff50
    1960:	46c000ef          	jal	1dcc <neorv32_uart_available>
    1964:	e00504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1968:	000025b7          	lui	a1,0x2
    196c:	51458593          	addi	a1,a1,1300 # 2514 <__fini_array_end+0x1b0>
    1970:	fff50537          	lui	a0,0xfff50
    1974:	534000ef          	jal	1ea8 <neorv32_uart_puts>
    1978:	df5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    197c:	fff50537          	lui	a0,0xfff50
    1980:	44c000ef          	jal	1dcc <neorv32_uart_available>
    1984:	de0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1988:	000025b7          	lui	a1,0x2
    198c:	58858593          	addi	a1,a1,1416 # 2588 <__fini_array_end+0x224>
    1990:	fff50537          	lui	a0,0xfff50
    1994:	514000ef          	jal	1ea8 <neorv32_uart_puts>
    1998:	dd5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    199c:	fff50537          	lui	a0,0xfff50
    19a0:	42c000ef          	jal	1dcc <neorv32_uart_available>
    19a4:	dc0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19a8:	000025b7          	lui	a1,0x2
    19ac:	5a858593          	addi	a1,a1,1448 # 25a8 <__fini_array_end+0x244>
    19b0:	fff50537          	lui	a0,0xfff50
    19b4:	4f4000ef          	jal	1ea8 <neorv32_uart_puts>
    19b8:	db5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19bc:	fff50537          	lui	a0,0xfff50
    19c0:	40c000ef          	jal	1dcc <neorv32_uart_available>
    19c4:	da0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19c8:	000025b7          	lui	a1,0x2
    19cc:	57458593          	addi	a1,a1,1396 # 2574 <__fini_array_end+0x210>
    19d0:	fff50537          	lui	a0,0xfff50
    19d4:	4d4000ef          	jal	1ea8 <neorv32_uart_puts>
    19d8:	d95ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19dc:	fff50537          	lui	a0,0xfff50
    19e0:	3ec000ef          	jal	1dcc <neorv32_uart_available>
    19e4:	d80504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e8:	000025b7          	lui	a1,0x2
    19ec:	5f458593          	addi	a1,a1,1524 # 25f4 <__fini_array_end+0x290>
    19f0:	fff50537          	lui	a0,0xfff50
    19f4:	4b4000ef          	jal	1ea8 <neorv32_uart_puts>
    19f8:	d75ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19fc:	fff50537          	lui	a0,0xfff50
    1a00:	3cc000ef          	jal	1dcc <neorv32_uart_available>
    1a04:	d60504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a08:	000025b7          	lui	a1,0x2
    1a0c:	5e058593          	addi	a1,a1,1504 # 25e0 <__fini_array_end+0x27c>
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	494000ef          	jal	1ea8 <neorv32_uart_puts>
    1a18:	d55ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a1c:	fff50537          	lui	a0,0xfff50
    1a20:	3ac000ef          	jal	1dcc <neorv32_uart_available>
    1a24:	d40504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a28:	000025b7          	lui	a1,0x2
    1a2c:	70858593          	addi	a1,a1,1800 # 2708 <__fini_array_end+0x3a4>
    1a30:	fff50537          	lui	a0,0xfff50
    1a34:	474000ef          	jal	1ea8 <neorv32_uart_puts>
    1a38:	d35ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a3c:	fff50537          	lui	a0,0xfff50
    1a40:	38c000ef          	jal	1dcc <neorv32_uart_available>
    1a44:	d20504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a48:	000025b7          	lui	a1,0x2
    1a4c:	63058593          	addi	a1,a1,1584 # 2630 <__fini_array_end+0x2cc>
    1a50:	fff50537          	lui	a0,0xfff50
    1a54:	454000ef          	jal	1ea8 <neorv32_uart_puts>
    1a58:	d15ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a5c:	fff50537          	lui	a0,0xfff50
    1a60:	36c000ef          	jal	1dcc <neorv32_uart_available>
    1a64:	d00504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a68:	000025b7          	lui	a1,0x2
    1a6c:	6f858593          	addi	a1,a1,1784 # 26f8 <__fini_array_end+0x394>
    1a70:	fff50537          	lui	a0,0xfff50
    1a74:	434000ef          	jal	1ea8 <neorv32_uart_puts>
    1a78:	cf5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a7c:	fff50537          	lui	a0,0xfff50
    1a80:	34c000ef          	jal	1dcc <neorv32_uart_available>
    1a84:	ce0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a88:	000025b7          	lui	a1,0x2
    1a8c:	62058593          	addi	a1,a1,1568 # 2620 <__fini_array_end+0x2bc>
    1a90:	fff50537          	lui	a0,0xfff50
    1a94:	414000ef          	jal	1ea8 <neorv32_uart_puts>
    1a98:	cd5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a9c:	fff50537          	lui	a0,0xfff50
    1aa0:	32c000ef          	jal	1dcc <neorv32_uart_available>
    1aa4:	cc0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa8:	000025b7          	lui	a1,0x2
    1aac:	60c58593          	addi	a1,a1,1548 # 260c <__fini_array_end+0x2a8>
    1ab0:	fff50537          	lui	a0,0xfff50
    1ab4:	3f4000ef          	jal	1ea8 <neorv32_uart_puts>
    1ab8:	cb5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1abc:	fff50537          	lui	a0,0xfff50
    1ac0:	30c000ef          	jal	1dcc <neorv32_uart_available>
    1ac4:	ca0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac8:	000025b7          	lui	a1,0x2
    1acc:	6e458593          	addi	a1,a1,1764 # 26e4 <__fini_array_end+0x380>
    1ad0:	fff50537          	lui	a0,0xfff50
    1ad4:	3d4000ef          	jal	1ea8 <neorv32_uart_puts>
    1ad8:	c95ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1adc:	fff50537          	lui	a0,0xfff50
    1ae0:	2ec000ef          	jal	1dcc <neorv32_uart_available>
    1ae4:	c80504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ae8:	000025b7          	lui	a1,0x2
    1aec:	6d458593          	addi	a1,a1,1748 # 26d4 <__fini_array_end+0x370>
    1af0:	fff50537          	lui	a0,0xfff50
    1af4:	3b4000ef          	jal	1ea8 <neorv32_uart_puts>
    1af8:	c75ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1afc:	fff50537          	lui	a0,0xfff50
    1b00:	2cc000ef          	jal	1dcc <neorv32_uart_available>
    1b04:	c60504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b08:	000025b7          	lui	a1,0x2
    1b0c:	6c458593          	addi	a1,a1,1732 # 26c4 <__fini_array_end+0x360>
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	394000ef          	jal	1ea8 <neorv32_uart_puts>
    1b18:	c55ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b1c:	fff50537          	lui	a0,0xfff50
    1b20:	2ac000ef          	jal	1dcc <neorv32_uart_available>
    1b24:	c40504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b28:	000025b7          	lui	a1,0x2
    1b2c:	6b458593          	addi	a1,a1,1716 # 26b4 <__fini_array_end+0x350>
    1b30:	fff50537          	lui	a0,0xfff50
    1b34:	374000ef          	jal	1ea8 <neorv32_uart_puts>
    1b38:	c35ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b3c:	fff50537          	lui	a0,0xfff50
    1b40:	28c000ef          	jal	1dcc <neorv32_uart_available>
    1b44:	c20504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b48:	000025b7          	lui	a1,0x2
    1b4c:	6a458593          	addi	a1,a1,1700 # 26a4 <__fini_array_end+0x340>
    1b50:	fff50537          	lui	a0,0xfff50
    1b54:	354000ef          	jal	1ea8 <neorv32_uart_puts>
    1b58:	c15ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b5c:	fff50537          	lui	a0,0xfff50
    1b60:	26c000ef          	jal	1dcc <neorv32_uart_available>
    1b64:	c00504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b68:	000025b7          	lui	a1,0x2
    1b6c:	69458593          	addi	a1,a1,1684 # 2694 <__fini_array_end+0x330>
    1b70:	fff50537          	lui	a0,0xfff50
    1b74:	334000ef          	jal	1ea8 <neorv32_uart_puts>
    1b78:	bf5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b7c:	fff50537          	lui	a0,0xfff50
    1b80:	24c000ef          	jal	1dcc <neorv32_uart_available>
    1b84:	be0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b88:	000025b7          	lui	a1,0x2
    1b8c:	68458593          	addi	a1,a1,1668 # 2684 <__fini_array_end+0x320>
    1b90:	fff50537          	lui	a0,0xfff50
    1b94:	314000ef          	jal	1ea8 <neorv32_uart_puts>
    1b98:	bd5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b9c:	fff50537          	lui	a0,0xfff50
    1ba0:	22c000ef          	jal	1dcc <neorv32_uart_available>
    1ba4:	bc0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ba8:	000025b7          	lui	a1,0x2
    1bac:	67458593          	addi	a1,a1,1652 # 2674 <__fini_array_end+0x310>
    1bb0:	fff50537          	lui	a0,0xfff50
    1bb4:	2f4000ef          	jal	1ea8 <neorv32_uart_puts>
    1bb8:	bb5ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bbc:	fff50537          	lui	a0,0xfff50
    1bc0:	20c000ef          	jal	1dcc <neorv32_uart_available>
    1bc4:	ba0504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bc8:	000025b7          	lui	a1,0x2
    1bcc:	66058593          	addi	a1,a1,1632 # 2660 <__fini_array_end+0x2fc>
    1bd0:	fff50537          	lui	a0,0xfff50
    1bd4:	2d4000ef          	jal	1ea8 <neorv32_uart_puts>
    1bd8:	b95ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bdc:	fff50537          	lui	a0,0xfff50
    1be0:	1ec000ef          	jal	1dcc <neorv32_uart_available>
    1be4:	b80504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1be8:	000025b7          	lui	a1,0x2
    1bec:	65058593          	addi	a1,a1,1616 # 2650 <__fini_array_end+0x2ec>
    1bf0:	fff50537          	lui	a0,0xfff50
    1bf4:	2b4000ef          	jal	1ea8 <neorv32_uart_puts>
    1bf8:	b75ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bfc:	fff50537          	lui	a0,0xfff50
    1c00:	1cc000ef          	jal	1dcc <neorv32_uart_available>
    1c04:	b60504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c08:	000025b7          	lui	a1,0x2
    1c0c:	64058593          	addi	a1,a1,1600 # 2640 <__fini_array_end+0x2dc>
    1c10:	fff50537          	lui	a0,0xfff50
    1c14:	294000ef          	jal	1ea8 <neorv32_uart_puts>
    1c18:	b55ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c1c:	fff50537          	lui	a0,0xfff50
    1c20:	1ac000ef          	jal	1dcc <neorv32_uart_available>
    1c24:	b40504e3          	beqz	a0,176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c28:	000025b7          	lui	a1,0x2
    1c2c:	5c858593          	addi	a1,a1,1480 # 25c8 <__fini_array_end+0x264>
    1c30:	fff50537          	lui	a0,0xfff50
    1c34:	274000ef          	jal	1ea8 <neorv32_uart_puts>
    1c38:	b35ff06f          	j	176c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c3c:	03000593          	li	a1,48
    1c40:	fff50537          	lui	a0,0xfff50
    1c44:	250000ef          	jal	1e94 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1c48:	07800593          	li	a1,120
    1c4c:	fff50537          	lui	a0,0xfff50
    1c50:	244000ef          	jal	1e94 <neorv32_uart_putc>
    1c54:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1c58:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c5c:	009957b3          	srl	a5,s2,s1
    1c60:	00f7f793          	andi	a5,a5,15
    1c64:	00f107b3          	add	a5,sp,a5
    1c68:	00c7c583          	lbu	a1,12(a5)
    1c6c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1c70:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c74:	220000ef          	jal	1e94 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1c78:	ff3492e3          	bne	s1,s3,1c5c <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1c7c:	00100993          	li	s3,1
    1c80:	af9ff06f          	j	1778 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c84:	000025b7          	lui	a1,0x2
    1c88:	73458593          	addi	a1,a1,1844 # 2734 <__fini_array_end+0x3d0>
    1c8c:	fff50537          	lui	a0,0xfff50
    1c90:	218000ef          	jal	1ea8 <neorv32_uart_puts>
    1c94:	b35ff06f          	j	17c8 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1c98:	03000593          	li	a1,48
    1c9c:	fff50537          	lui	a0,0xfff50
    1ca0:	03512223          	sw	s5,36(sp)
    1ca4:	1f0000ef          	jal	1e94 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ca8:	07800593          	li	a1,120
    1cac:	fff50537          	lui	a0,0xfff50
    1cb0:	1e4000ef          	jal	1e94 <neorv32_uart_putc>
    1cb4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1cb8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1cbc:	009a57b3          	srl	a5,s4,s1
    1cc0:	00f7f793          	andi	a5,a5,15
    1cc4:	00f107b3          	add	a5,sp,a5
    1cc8:	00c7c583          	lbu	a1,12(a5)
    1ccc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1cd0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1cd4:	1c0000ef          	jal	1e94 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1cd8:	ff5492e3          	bne	s1,s5,1cbc <__neorv32_rte_panic_halt+0x41c>
    1cdc:	02412a83          	lw	s5,36(sp)
    1ce0:	addff06f          	j	17bc <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ce4:	000025b7          	lui	a1,0x2
    1ce8:	72c58593          	addi	a1,a1,1836 # 272c <__fini_array_end+0x3c8>
    1cec:	fff50537          	lui	a0,0xfff50
    1cf0:	1b8000ef          	jal	1ea8 <neorv32_uart_puts>
    1cf4:	a91ff06f          	j	1784 <__neorv32_rte_panic+0x1c8>
    1cf8:	000025b7          	lui	a1,0x2
    1cfc:	75458593          	addi	a1,a1,1876 # 2754 <__fini_array_end+0x3f0>
    1d00:	fff50537          	lui	a0,0xfff50
    1d04:	1a4000ef          	jal	1ea8 <neorv32_uart_puts>
    1d08:	b99ff06f          	j	18a0 <__neorv32_rte_panic_halt>
    1d0c:	000025b7          	lui	a1,0x2
    1d10:	73c58593          	addi	a1,a1,1852 # 273c <__fini_array_end+0x3d8>
    1d14:	fff50537          	lui	a0,0xfff50
    1d18:	190000ef          	jal	1ea8 <neorv32_uart_puts>
    1d1c:	b69ff06f          	j	1884 <__neorv32_rte_panic+0x2c8>
    1d20:	000025b7          	lui	a1,0x2
    1d24:	71858593          	addi	a1,a1,1816 # 2718 <__fini_array_end+0x3b4>
    1d28:	fff50537          	lui	a0,0xfff50
    1d2c:	17c000ef          	jal	1ea8 <neorv32_uart_puts>
    1d30:	9c1ff06f          	j	16f0 <__neorv32_rte_panic+0x134>
    1d34:	000025b7          	lui	a1,0x2
    1d38:	4c458593          	addi	a1,a1,1220 # 24c4 <__fini_array_end+0x160>
    1d3c:	fff50537          	lui	a0,0xfff50
    1d40:	168000ef          	jal	1ea8 <neorv32_uart_puts>
    1d44:	ba9ff06f          	j	18ec <__neorv32_rte_panic_halt+0x4c>
    1d48:	000025b7          	lui	a1,0x2
    1d4c:	4e058593          	addi	a1,a1,1248 # 24e0 <__fini_array_end+0x17c>
    1d50:	fff50537          	lui	a0,0xfff50
    1d54:	154000ef          	jal	1ea8 <neorv32_uart_puts>
    1d58:	a15ff06f          	j	176c <__neorv32_rte_panic+0x1b0>

00001d5c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1d5c:	000027b7          	lui	a5,0x2
    1d60:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0x244>
    1d64:	30079073          	csrw	mstatus,a5
    1d68:	00000793          	li	a5,0
    1d6c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1d70:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1d74:	04079063          	bnez	a5,1db4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d78:	000015b7          	lui	a1,0x1
    1d7c:	80000637          	lui	a2,0x80000
    1d80:	5bc58593          	addi	a1,a1,1468 # 15bc <__neorv32_rte_panic>
    1d84:	0f460613          	addi	a2,a2,244 # 800000f4 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1d88:	00000713          	li	a4,0
    1d8c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d90:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d94:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1d98:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1d9c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1da0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1da4:	00f607b3          	add	a5,a2,a5
    1da8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1dac:	00170713          	addi	a4,a4,1
    1db0:	fea710e3          	bne	a4,a0,1d90 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1db4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1db8:	000017b7          	lui	a5,0x1
    1dbc:	47078793          	addi	a5,a5,1136 # 1470 <__neorv32_rte_core>
    1dc0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1dc4:	30579073          	csrw	mtvec,a5
}
    1dc8:	00008067          	ret

00001dcc <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1dcc:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1dd0:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1dd4:	02e50463          	beq	a0,a4,1dfc <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1dd8:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1ddc:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1de0:	00e78463          	beq	a5,a4,1de8 <neorv32_uart_available+0x1c>
  }
}
    1de4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1de8:	fffe07b7          	lui	a5,0xfffe0
    1dec:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1df0:	020007b7          	lui	a5,0x2000
    1df4:	00f57533          	and	a0,a0,a5
}
    1df8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1dfc:	fffe07b7          	lui	a5,0xfffe0
    1e00:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1e04:	000207b7          	lui	a5,0x20
    1e08:	00f57533          	and	a0,a0,a5
    1e0c:	00008067          	ret

00001e10 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1e10:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1e14:	fffe07b7          	lui	a5,0xfffe0
    1e18:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1e1c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1e20:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1e24:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1e28:	3ff00593          	li	a1,1023
    1e2c:	00f5ea63          	bltu	a1,a5,1e40 <neorv32_uart_setup+0x30>
    1e30:	0300006f          	j	1e60 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1e34:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1e38:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1e3c:	00f5fe63          	bgeu	a1,a5,1e58 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1e40:	ffe68713          	addi	a4,a3,-2
    1e44:	ffd77713          	andi	a4,a4,-3
    1e48:	fe0706e3          	beqz	a4,1e34 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1e4c:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1e50:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1e54:	fef5e6e3          	bltu	a1,a5,1e40 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1e58:	00369693          	slli	a3,a3,0x3
    1e5c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e60:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e64:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e68:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1e6c:	3ff7f793          	andi	a5,a5,1023
    1e70:	00d66633          	or	a2,a2,a3
    1e74:	00679793          	slli	a5,a5,0x6
    1e78:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e7c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1e80:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1e84:	00d50463          	beq	a0,a3,1e8c <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1e88:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1e8c:	00e52023          	sw	a4,0(a0)
}
    1e90:	00008067          	ret

00001e94 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e94:	00052783          	lw	a5,0(a0)
    1e98:	00c79713          	slli	a4,a5,0xc
    1e9c:	fe075ce3          	bgez	a4,1e94 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ea0:	00b52223          	sw	a1,4(a0)
}
    1ea4:	00008067          	ret

00001ea8 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1ea8:	0005c683          	lbu	a3,0(a1)
    1eac:	02068863          	beqz	a3,1edc <neorv32_uart_puts+0x34>
    1eb0:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1eb4:	00d00813          	li	a6,13
    if (c == '\n') {
    1eb8:	00a00593          	li	a1,10
    1ebc:	02b68263          	beq	a3,a1,1ee0 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ec0:	00052783          	lw	a5,0(a0)
    1ec4:	00c79713          	slli	a4,a5,0xc
    1ec8:	fe075ce3          	bgez	a4,1ec0 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ecc:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1ed0:	00064683          	lbu	a3,0(a2)
    1ed4:	00160613          	addi	a2,a2,1
    1ed8:	fe0692e3          	bnez	a3,1ebc <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1edc:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ee0:	00052783          	lw	a5,0(a0)
    1ee4:	00c79713          	slli	a4,a5,0xc
    1ee8:	fe075ce3          	bgez	a4,1ee0 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1eec:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef0:	fd1ff06f          	j	1ec0 <neorv32_uart_puts+0x18>

00001ef4 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1ef4:	fa010113          	addi	sp,sp,-96
    1ef8:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1efc:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1f00:	00012e23          	sw	zero,28(sp)
    1f04:	02012023          	sw	zero,32(sp)
    1f08:	02012223          	sw	zero,36(sp)
    1f0c:	02012423          	sw	zero,40(sp)
    1f10:	02012623          	sw	zero,44(sp)
    1f14:	02012823          	sw	zero,48(sp)
    1f18:	02012a23          	sw	zero,52(sp)
    1f1c:	02012c23          	sw	zero,56(sp)
    1f20:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1f24:	0a070e63          	beqz	a4,1fe0 <neorv32_uart_vprintf+0xec>
    1f28:	05212823          	sw	s2,80(sp)
    1f2c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1f30:	00003937          	lui	s2,0x3
      switch (c) {
    1f34:	000039b7          	lui	s3,0x3
    1f38:	04812c23          	sw	s0,88(sp)
    1f3c:	04912a23          	sw	s1,84(sp)
    1f40:	05412423          	sw	s4,72(sp)
    1f44:	00060813          	mv	a6,a2
    1f48:	05512223          	sw	s5,68(sp)
    1f4c:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1f50:	98190913          	addi	s2,s2,-1663 # 2981 <_ctype_+0x1>
      switch (c) {
    1f54:	92898993          	addi	s3,s3,-1752 # 2928 <vww_weights+0x124>
  while ((c = *format++)) {
    1f58:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1f5c:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1f60:	00a00a13          	li	s4,10
    if (c == '%') {
    1f64:	0c971063          	bne	a4,s1,2024 <__neorv32_ram_size+0x24>
      c = tolower((unsigned char)(*format++));
    1f68:	0015c783          	lbu	a5,1(a1)
    1f6c:	00100693          	li	a3,1
    1f70:	00258a93          	addi	s5,a1,2
    1f74:	01278733          	add	a4,a5,s2
    1f78:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1f7c:	00377713          	andi	a4,a4,3
    1f80:	0cd70063          	beq	a4,a3,2040 <__neorv32_ram_size+0x40>
      switch (c) {
    1f84:	02978063          	beq	a5,s1,1fa4 <neorv32_uart_vprintf+0xb0>
    1f88:	f9d78713          	addi	a4,a5,-99
    1f8c:	01500693          	li	a3,21
    1f90:	04e6ee63          	bltu	a3,a4,1fec <neorv32_uart_vprintf+0xf8>
    1f94:	00271713          	slli	a4,a4,0x2
    1f98:	01370733          	add	a4,a4,s3
    1f9c:	00072703          	lw	a4,0(a4)
    1fa0:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fa4:	00042783          	lw	a5,0(s0)
    1fa8:	00c79713          	slli	a4,a5,0xc
    1fac:	fe075ce3          	bgez	a4,1fa4 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fb0:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1fb4:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fb8:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1fbc:	0005c703          	lbu	a4,0(a1)
    1fc0:	00158613          	addi	a2,a1,1
    1fc4:	fa0710e3          	bnez	a4,1f64 <neorv32_uart_vprintf+0x70>
    1fc8:	05812403          	lw	s0,88(sp)
    1fcc:	05412483          	lw	s1,84(sp)
    1fd0:	05012903          	lw	s2,80(sp)
    1fd4:	04c12983          	lw	s3,76(sp)
    1fd8:	04812a03          	lw	s4,72(sp)
    1fdc:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1fe0:	05c12083          	lw	ra,92(sp)
    1fe4:	06010113          	addi	sp,sp,96
    1fe8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fec:	00042703          	lw	a4,0(s0)
    1ff0:	00c71693          	slli	a3,a4,0xc
    1ff4:	fe06dce3          	bgez	a3,1fec <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff8:	02500713          	li	a4,37
    1ffc:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2000:	00042703          	lw	a4,0(s0)
    2004:	00c71693          	slli	a3,a4,0xc
    2008:	fe06dce3          	bgez	a3,2000 <__neorv32_ram_size>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    200c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2010:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    2014:	0005c703          	lbu	a4,0(a1)
    2018:	00158613          	addi	a2,a1,1
    201c:	fa0706e3          	beqz	a4,1fc8 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    2020:	f49704e3          	beq	a4,s1,1f68 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    2024:	25470263          	beq	a4,s4,2268 <__neorv32_ram_size+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2028:	00042783          	lw	a5,0(s0)
    202c:	00c79693          	slli	a3,a5,0xc
    2030:	fe06dce3          	bgez	a3,2028 <__neorv32_ram_size+0x28>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2034:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    2038:	00060593          	mv	a1,a2
    203c:	fd9ff06f          	j	2014 <__neorv32_ram_size+0x14>
      c = tolower((unsigned char)(*format++));
    2040:	02078793          	addi	a5,a5,32
      switch (c) {
    2044:	0ff7f793          	zext.b	a5,a5
    2048:	f3dff06f          	j	1f84 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    204c:	00082583          	lw	a1,0(a6)
    2050:	00480893          	addi	a7,a6,4
    2054:	01000613          	li	a2,16
    2058:	01c10513          	addi	a0,sp,28
    205c:	01112623          	sw	a7,12(sp)
    2060:	b44ff0ef          	jal	13a4 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2064:	01c10513          	addi	a0,sp,28
    2068:	270000ef          	jal	22d8 <strlen>
          while (i--) { // add leading zeros
    206c:	00800793          	li	a5,8
    2070:	00c12883          	lw	a7,12(sp)
    2074:	02f50663          	beq	a0,a5,20a0 <__neorv32_ram_size+0xa0>
    2078:	00700693          	li	a3,7
    207c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2080:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2084:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2088:	00042783          	lw	a5,0(s0)
    208c:	00c79713          	slli	a4,a5,0xc
    2090:	fe075ce3          	bgez	a4,2088 <__neorv32_ram_size+0x88>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2094:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2098:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    209c:	fec696e3          	bne	a3,a2,2088 <__neorv32_ram_size+0x88>
  while ((c = *s++)) {
    20a0:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    20a4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    20a8:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    20ac:	f60684e3          	beqz	a3,2014 <__neorv32_ram_size+0x14>
    20b0:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    20b4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20b8:	00d00513          	li	a0,13
    if (c == '\n') {
    20bc:	02b68663          	beq	a3,a1,20e8 <__neorv32_ram_size+0xe8>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20c0:	00042783          	lw	a5,0(s0)
    20c4:	00c79713          	slli	a4,a5,0xc
    20c8:	fe075ce3          	bgez	a4,20c0 <__neorv32_ram_size+0xc0>
  while ((c = *s++)) {
    20cc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20d0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20d4:	fff64683          	lbu	a3,-1(a2)
    20d8:	fe0692e3          	bnez	a3,20bc <__neorv32_ram_size+0xbc>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    20dc:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    20e0:	000a8593          	mv	a1,s5
    20e4:	f31ff06f          	j	2014 <__neorv32_ram_size+0x14>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20e8:	00042783          	lw	a5,0(s0)
    20ec:	00c79713          	slli	a4,a5,0xc
    20f0:	fe075ce3          	bgez	a4,20e8 <__neorv32_ram_size+0xe8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20f4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20f8:	fc9ff06f          	j	20c0 <__neorv32_ram_size+0xc0>
          n = (int32_t)va_arg(args, int32_t);
    20fc:	00082583          	lw	a1,0(a6)
    2100:	00480893          	addi	a7,a6,4
          if (n < 0) {
    2104:	1605ce63          	bltz	a1,2280 <__neorv32_ram_size+0x280>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2108:	00a00613          	li	a2,10
    210c:	01c10513          	addi	a0,sp,28
    2110:	01112623          	sw	a7,12(sp)
    2114:	a90ff0ef          	jal	13a4 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    2118:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    211c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2120:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    2124:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2128:	ee0686e3          	beqz	a3,2014 <__neorv32_ram_size+0x14>
    if (c == '\n') {
    212c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2130:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2134:	00d00513          	li	a0,13
    if (c == '\n') {
    2138:	02b68263          	beq	a3,a1,215c <__neorv32_ram_size+0x15c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    213c:	00042783          	lw	a5,0(s0)
    2140:	00c79713          	slli	a4,a5,0xc
    2144:	fe075ce3          	bgez	a4,213c <__neorv32_ram_size+0x13c>
  while ((c = *s++)) {
    2148:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    214c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2150:	fff64683          	lbu	a3,-1(a2)
    2154:	f80684e3          	beqz	a3,20dc <__neorv32_ram_size+0xdc>
    if (c == '\n') {
    2158:	feb692e3          	bne	a3,a1,213c <__neorv32_ram_size+0x13c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    215c:	00042783          	lw	a5,0(s0)
    2160:	00c79713          	slli	a4,a5,0xc
    2164:	fe075ce3          	bgez	a4,215c <__neorv32_ram_size+0x15c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2168:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    216c:	fd1ff06f          	j	213c <__neorv32_ram_size+0x13c>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    2170:	00082683          	lw	a3,0(a6)
    2174:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2178:	00042783          	lw	a5,0(s0)
    217c:	00c79713          	slli	a4,a5,0xc
    2180:	fe075ce3          	bgez	a4,2178 <__neorv32_ram_size+0x178>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2184:	0ff6f793          	zext.b	a5,a3
    2188:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    218c:	000a8593          	mv	a1,s5
          break;
    2190:	e85ff06f          	j	2014 <__neorv32_ram_size+0x14>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2194:	00082583          	lw	a1,0(a6)
    2198:	00480893          	addi	a7,a6,4
    219c:	00a00613          	li	a2,10
    21a0:	01c10513          	addi	a0,sp,28
    21a4:	01112623          	sw	a7,12(sp)
    21a8:	9fcff0ef          	jal	13a4 <neorv32_aux_itoa>
    21ac:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    21b0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    21b4:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    21b8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    21bc:	e4068ce3          	beqz	a3,2014 <__neorv32_ram_size+0x14>
    if (c == '\n') {
    21c0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    21c4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21c8:	00d00513          	li	a0,13
    if (c == '\n') {
    21cc:	02b68263          	beq	a3,a1,21f0 <__neorv32_ram_size+0x1f0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21d0:	00042783          	lw	a5,0(s0)
    21d4:	00c79713          	slli	a4,a5,0xc
    21d8:	fe075ce3          	bgez	a4,21d0 <__neorv32_ram_size+0x1d0>
  while ((c = *s++)) {
    21dc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21e0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    21e4:	fff64683          	lbu	a3,-1(a2)
    21e8:	ee068ae3          	beqz	a3,20dc <__neorv32_ram_size+0xdc>
    if (c == '\n') {
    21ec:	feb692e3          	bne	a3,a1,21d0 <__neorv32_ram_size+0x1d0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21f0:	00042783          	lw	a5,0(s0)
    21f4:	00c79713          	slli	a4,a5,0xc
    21f8:	fe075ce3          	bgez	a4,21f0 <__neorv32_ram_size+0x1f0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21fc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2200:	fd1ff06f          	j	21d0 <__neorv32_ram_size+0x1d0>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2204:	00082783          	lw	a5,0(a6)
    2208:	00480513          	addi	a0,a6,4
    220c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2210:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2214:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2218:	de068ee3          	beqz	a3,2014 <__neorv32_ram_size+0x14>
    221c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2220:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2224:	00d00813          	li	a6,13
    if (c == '\n') {
    2228:	02b68663          	beq	a3,a1,2254 <__neorv32_ram_size+0x254>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    222c:	00042783          	lw	a5,0(s0)
    2230:	00c79713          	slli	a4,a5,0xc
    2234:	fe075ce3          	bgez	a4,222c <__neorv32_ram_size+0x22c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2238:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    223c:	00064683          	lbu	a3,0(a2)
    2240:	00160613          	addi	a2,a2,1
    2244:	fe0692e3          	bnez	a3,2228 <__neorv32_ram_size+0x228>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2248:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    224c:	000a8593          	mv	a1,s5
    2250:	dc5ff06f          	j	2014 <__neorv32_ram_size+0x14>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2254:	00042783          	lw	a5,0(s0)
    2258:	00c79713          	slli	a4,a5,0xc
    225c:	fe075ce3          	bgez	a4,2254 <__neorv32_ram_size+0x254>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2260:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2264:	fc9ff06f          	j	222c <__neorv32_ram_size+0x22c>
    2268:	00042783          	lw	a5,0(s0)
    226c:	00c79693          	slli	a3,a5,0xc
    2270:	fe06dce3          	bgez	a3,2268 <__neorv32_ram_size+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2274:	00d00793          	li	a5,13
    2278:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    227c:	dadff06f          	j	2028 <__neorv32_ram_size+0x28>
            n = -n;
    2280:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2284:	00042783          	lw	a5,0(s0)
    2288:	00c79713          	slli	a4,a5,0xc
    228c:	fe075ce3          	bgez	a4,2284 <__neorv32_ram_size+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2290:	02d00793          	li	a5,45
    2294:	00f42223          	sw	a5,4(s0)
    2298:	e71ff06f          	j	2108 <__neorv32_ram_size+0x108>

0000229c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    229c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    22a0:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    22a4:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    22a8:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    22ac:	00112e23          	sw	ra,28(sp)
    22b0:	02d12623          	sw	a3,44(sp)
    22b4:	02e12823          	sw	a4,48(sp)
    22b8:	02f12a23          	sw	a5,52(sp)
    22bc:	03012c23          	sw	a6,56(sp)
    22c0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    22c4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    22c8:	c2dff0ef          	jal	1ef4 <neorv32_uart_vprintf>
  va_end(args);
}
    22cc:	01c12083          	lw	ra,28(sp)
    22d0:	04010113          	addi	sp,sp,64
    22d4:	00008067          	ret

000022d8 <strlen>:
    22d8:	00357793          	andi	a5,a0,3
    22dc:	00050713          	mv	a4,a0
    22e0:	04079c63          	bnez	a5,2338 <strlen+0x60>
    22e4:	7f7f86b7          	lui	a3,0x7f7f8
    22e8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    22ec:	fff00593          	li	a1,-1
    22f0:	00072603          	lw	a2,0(a4)
    22f4:	00470713          	addi	a4,a4,4
    22f8:	00d677b3          	and	a5,a2,a3
    22fc:	00d787b3          	add	a5,a5,a3
    2300:	00c7e7b3          	or	a5,a5,a2
    2304:	00d7e7b3          	or	a5,a5,a3
    2308:	feb784e3          	beq	a5,a1,22f0 <strlen+0x18>
    230c:	ffc74683          	lbu	a3,-4(a4)
    2310:	40a707b3          	sub	a5,a4,a0
    2314:	04068463          	beqz	a3,235c <strlen+0x84>
    2318:	ffd74683          	lbu	a3,-3(a4)
    231c:	02068c63          	beqz	a3,2354 <strlen+0x7c>
    2320:	ffe74503          	lbu	a0,-2(a4)
    2324:	00a03533          	snez	a0,a0
    2328:	00f50533          	add	a0,a0,a5
    232c:	ffe50513          	addi	a0,a0,-2
    2330:	00008067          	ret
    2334:	fa0688e3          	beqz	a3,22e4 <strlen+0xc>
    2338:	00074783          	lbu	a5,0(a4)
    233c:	00170713          	addi	a4,a4,1
    2340:	00377693          	andi	a3,a4,3
    2344:	fe0798e3          	bnez	a5,2334 <strlen+0x5c>
    2348:	40a70733          	sub	a4,a4,a0
    234c:	fff70513          	addi	a0,a4,-1
    2350:	00008067          	ret
    2354:	ffd78513          	addi	a0,a5,-3
    2358:	00008067          	ret
    235c:	ffc78513          	addi	a0,a5,-4
    2360:	00008067          	ret
