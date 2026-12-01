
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0xdc>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	8ec38393          	addi	t2,t2,-1812 # 2920 <__crt0_copy_data_src_begin>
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
     124:	0c840413          	addi	s0,s0,200 # 21e8 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	0c048493          	addi	s1,s1,192 # 21e8 <__fini_array_end>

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
     148:	69c60613          	addi	a2,a2,1692 # 7e0 <main>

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
     184:	06840413          	addi	s0,s0,104 # 21e8 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	06048493          	addi	s1,s1,96 # 21e8 <__fini_array_end>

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
        }
    }
}
#endif

static __attribute__((noinline)) uint32_t layer_axi(const int8_t *restrict input,
     1c0:	fc010113          	addi	sp,sp,-64
     1c4:	02812e23          	sw	s0,60(sp)
     1c8:	02912c23          	sw	s1,56(sp)
     1cc:	03212a23          	sw	s2,52(sp)
     1d0:	03312823          	sw	s3,48(sp)
     1d4:	03412623          	sw	s4,44(sp)
     1d8:	03512423          	sw	s5,40(sp)
     1dc:	03612223          	sw	s6,36(sp)
     1e0:	03712023          	sw	s7,32(sp)
     1e4:	01812e23          	sw	s8,28(sp)
     1e8:	01912c23          	sw	s9,24(sp)
     1ec:	01a12a23          	sw	s10,20(sp)
     1f0:	01b12823          	sw	s11,16(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     1f4:	b0002673          	csrr	a2,mcycle
           ((uint32_t)(uint8_t)third << 16) |
     1f8:	8941a683          	lw	a3,-1900(gp) # 80000094 <input_block>
     1fc:	89418793          	addi	a5,gp,-1900 # 80000094 <input_block>
     200:	0047a583          	lw	a1,4(a5)
    const uint32_t activation_start = phase_cycle();
#endif
    // All four output-channel groups consume the same activation block.
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
        const int8_t *const a = &input[4U * word];
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     204:	f0000737          	lui	a4,0xf0000
     208:	00d72823          	sw	a3,16(a4) # f0000010 <__crt0_stack_top+0x6fffe010>
     20c:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     210:	0087a683          	lw	a3,8(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     214:	00b72a23          	sw	a1,20(a4) # f0000014 <__crt0_stack_top+0x6fffe014>
           ((uint32_t)(uint8_t)third << 16) |
     218:	00c7a583          	lw	a1,12(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     21c:	f0000737          	lui	a4,0xf0000
     220:	00d72c23          	sw	a3,24(a4) # f0000018 <__crt0_stack_top+0x6fffe018>
     224:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     228:	0107a683          	lw	a3,16(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     22c:	00b72e23          	sw	a1,28(a4) # f000001c <__crt0_stack_top+0x6fffe01c>
           ((uint32_t)(uint8_t)third << 16) |
     230:	0147a583          	lw	a1,20(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     234:	f0000737          	lui	a4,0xf0000
     238:	02d72023          	sw	a3,32(a4) # f0000020 <__crt0_stack_top+0x6fffe020>
     23c:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     240:	0187a683          	lw	a3,24(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     244:	02b72223          	sw	a1,36(a4) # f0000024 <__crt0_stack_top+0x6fffe024>
           ((uint32_t)(uint8_t)third << 16) |
     248:	01c7a703          	lw	a4,28(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     24c:	f00007b7          	lui	a5,0xf0000
     250:	02d7a423          	sw	a3,40(a5) # f0000028 <__crt0_stack_top+0x6fffe028>
     254:	f00007b7          	lui	a5,0xf0000
     258:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     25c:	b0002773          	csrr	a4,mcycle
    }

#ifdef VWW_PROFILE_PHASES
    phase_cycles.activation_load += phase_cycle() - activation_start;
     260:	800005b7          	lui	a1,0x80000
     264:	00058593          	mv	a1,a1
     268:	0005a503          	lw	a0,0(a1) # 80000000 <phase_cycles>
#else
        {
            const uint32_t weight_word = B_FIRST_WORD;
#endif
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     26c:	f0000437          	lui	s0,0xf0000
     270:	000027b7          	lui	a5,0x2
    phase_cycles.activation_load += phase_cycle() - activation_start;
     274:	00a70733          	add	a4,a4,a0
     278:	40c70733          	sub	a4,a4,a2
     27c:	800006b7          	lui	a3,0x80000
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     280:	f0000a37          	lui	s4,0xf0000
     284:	f00009b7          	lui	s3,0xf0000
     288:	f0000937          	lui	s2,0xf0000
     28c:	f00004b7          	lui	s1,0xf0000
    phase_cycles.activation_load += phase_cycle() - activation_start;
     290:	00e5a023          	sw	a4,0(a1)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     294:	05440393          	addi	t2,s0,84 # f0000054 <__crt0_stack_top+0x6fffe054>
     298:	05840293          	addi	t0,s0,88
     29c:	05c40f93          	addi	t6,s0,92
#endif

        uint32_t tile_polls = 0;
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     2a0:	00440713          	addi	a4,s0,4
        const uint32_t read_start = phase_cycle();
#endif
#if defined(VWW_PACKED_INT8)
        uint32_t packed_rows[PIXELS_PER_BLOCK];
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
            packed_rows[pixel] = regs[C_FIRST_WORD + pixel];
     2a4:	08040c13          	addi	s8,s0,128
     2a8:	08440b93          	addi	s7,s0,132
     2ac:	08840b13          	addi	s6,s0,136
     2b0:	08c40a93          	addi	s5,s0,140
     2b4:	6a078793          	addi	a5,a5,1696 # 26a0 <vww_weights>
     2b8:	01468693          	addi	a3,a3,20 # 80000014 <output_axi>
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     2bc:	040a0a13          	addi	s4,s4,64 # f0000040 <__crt0_stack_top+0x6fffe040>
     2c0:	04498993          	addi	s3,s3,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     2c4:	04890913          	addi	s2,s2,72 # f0000048 <__crt0_stack_top+0x6fffe048>
     2c8:	04c48493          	addi	s1,s1,76 # f000004c <__crt0_stack_top+0x6fffe04c>
     2cc:	05040413          	addi	s0,s0,80
    uint32_t polls = 0;
     2d0:	00000513          	li	a0,0
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     2d4:	00000313          	li	t1,0
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     2d8:	f0000d37          	lui	s10,0xf0000
            if (tile_polls == POLL_LIMIT) {
     2dc:	20000613          	li	a2,512
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     2e0:	b0002e73          	csrr	t3,mcycle
           ((uint32_t)(uint8_t)second << 8) |
     2e4:	0087c803          	lbu	a6,8(a5)
           ((uint32_t)(uint8_t)third << 16) |
     2e8:	0107c883          	lbu	a7,16(a5)
    return (uint32_t)(uint8_t)first |
     2ec:	0007ce83          	lbu	t4,0(a5)
           ((uint32_t)(uint8_t)second << 8) |
     2f0:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     2f4:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     2f8:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     2fc:	0187c883          	lbu	a7,24(a5)
           ((uint32_t)(uint8_t)second << 8) |
     300:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     304:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     308:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     30c:	010a2023          	sw	a6,0(s4)
           ((uint32_t)(uint8_t)second << 8) |
     310:	0097c803          	lbu	a6,9(a5)
           ((uint32_t)(uint8_t)third << 16) |
     314:	0117c883          	lbu	a7,17(a5)
    return (uint32_t)(uint8_t)first |
     318:	0017ce83          	lbu	t4,1(a5)
           ((uint32_t)(uint8_t)second << 8) |
     31c:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     320:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     324:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     328:	0197c883          	lbu	a7,25(a5)
           ((uint32_t)(uint8_t)second << 8) |
     32c:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     330:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     334:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     338:	0109a023          	sw	a6,0(s3)
           ((uint32_t)(uint8_t)second << 8) |
     33c:	00a7c803          	lbu	a6,10(a5)
           ((uint32_t)(uint8_t)third << 16) |
     340:	0127c883          	lbu	a7,18(a5)
    return (uint32_t)(uint8_t)first |
     344:	0027ce83          	lbu	t4,2(a5)
           ((uint32_t)(uint8_t)second << 8) |
     348:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     34c:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     350:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     354:	01a7c883          	lbu	a7,26(a5)
           ((uint32_t)(uint8_t)second << 8) |
     358:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     35c:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     360:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     364:	01092023          	sw	a6,0(s2)
           ((uint32_t)(uint8_t)second << 8) |
     368:	00b7c803          	lbu	a6,11(a5)
           ((uint32_t)(uint8_t)third << 16) |
     36c:	0137c883          	lbu	a7,19(a5)
    return (uint32_t)(uint8_t)first |
     370:	0037ce83          	lbu	t4,3(a5)
           ((uint32_t)(uint8_t)second << 8) |
     374:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     378:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     37c:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     380:	01b7c883          	lbu	a7,27(a5)
           ((uint32_t)(uint8_t)second << 8) |
     384:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     388:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     38c:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     390:	0104a023          	sw	a6,0(s1)
           ((uint32_t)(uint8_t)second << 8) |
     394:	00c7c803          	lbu	a6,12(a5)
           ((uint32_t)(uint8_t)third << 16) |
     398:	0147c883          	lbu	a7,20(a5)
    return (uint32_t)(uint8_t)first |
     39c:	0047ce83          	lbu	t4,4(a5)
           ((uint32_t)(uint8_t)second << 8) |
     3a0:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     3a4:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3a8:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     3ac:	01c7c883          	lbu	a7,28(a5)
           ((uint32_t)(uint8_t)second << 8) |
     3b0:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     3b4:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3b8:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3bc:	01042023          	sw	a6,0(s0)
           ((uint32_t)(uint8_t)second << 8) |
     3c0:	00d7c803          	lbu	a6,13(a5)
           ((uint32_t)(uint8_t)third << 16) |
     3c4:	0157c883          	lbu	a7,21(a5)
    return (uint32_t)(uint8_t)first |
     3c8:	0057ce83          	lbu	t4,5(a5)
           ((uint32_t)(uint8_t)second << 8) |
     3cc:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     3d0:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3d4:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     3d8:	01d7c883          	lbu	a7,29(a5)
           ((uint32_t)(uint8_t)second << 8) |
     3dc:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     3e0:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3e4:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3e8:	0103a023          	sw	a6,0(t2)
           ((uint32_t)(uint8_t)second << 8) |
     3ec:	00e7c803          	lbu	a6,14(a5)
           ((uint32_t)(uint8_t)third << 16) |
     3f0:	0167c883          	lbu	a7,22(a5)
    return (uint32_t)(uint8_t)first |
     3f4:	0067ce83          	lbu	t4,6(a5)
           ((uint32_t)(uint8_t)second << 8) |
     3f8:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     3fc:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     400:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     404:	01e7c883          	lbu	a7,30(a5)
           ((uint32_t)(uint8_t)second << 8) |
     408:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     40c:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     410:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     414:	0102a023          	sw	a6,0(t0)
           ((uint32_t)(uint8_t)second << 8) |
     418:	00f7c803          	lbu	a6,15(a5)
           ((uint32_t)(uint8_t)third << 16) |
     41c:	0177c883          	lbu	a7,23(a5)
    return (uint32_t)(uint8_t)first |
     420:	0077ce83          	lbu	t4,7(a5)
           ((uint32_t)(uint8_t)second << 8) |
     424:	00881813          	slli	a6,a6,0x8
           ((uint32_t)(uint8_t)third << 16) |
     428:	01089893          	slli	a7,a7,0x10
           ((uint32_t)(uint8_t)second << 8) |
     42c:	01186833          	or	a6,a6,a7
           ((uint32_t)(uint8_t)fourth << 24);
     430:	01f7c883          	lbu	a7,31(a5)
           ((uint32_t)(uint8_t)second << 8) |
     434:	01d86833          	or	a6,a6,t4
           ((uint32_t)(uint8_t)fourth << 24);
     438:	01889893          	slli	a7,a7,0x18
           ((uint32_t)(uint8_t)third << 16) |
     43c:	01186833          	or	a6,a6,a7
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     440:	010fa023          	sw	a6,0(t6)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     444:	b0002ef3          	csrr	t4,mcycle
        regs[START_WORD] = 1U | ((first / OUTPUT_TILE_CHANNELS) << 1);
     448:	00235813          	srli	a6,t1,0x2
     44c:	00181813          	slli	a6,a6,0x1
     450:	00186813          	ori	a6,a6,1
     454:	010d2023          	sw	a6,0(s10) # f0000000 <__crt0_stack_top+0x6fffe000>
        uint32_t tile_polls = 0;
     458:	00000893          	li	a7,0
     45c:	0080006f          	j	464 <layer_axi.constprop.0+0x2a4>
            if (tile_polls == POLL_LIMIT) {
     460:	14c88863          	beq	a7,a2,5b0 <layer_axi.constprop.0+0x3f0>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     464:	00072803          	lw	a6,0(a4)
            ++tile_polls;
     468:	00188893          	addi	a7,a7,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     46c:	00187813          	andi	a6,a6,1
     470:	fe0808e3          	beqz	a6,460 <layer_axi.constprop.0+0x2a0>
        polls += tile_polls;
     474:	01150533          	add	a0,a0,a7
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     478:	b0002f73          	csrr	t5,mcycle
            packed_rows[pixel] = regs[C_FIRST_WORD + pixel];
     47c:	000c2803          	lw	a6,0(s8)
     480:	01012023          	sw	a6,0(sp)
     484:	000ba803          	lw	a6,0(s7)
     488:	01012223          	sw	a6,4(sp)
     48c:	000b2803          	lw	a6,0(s6)
     490:	01012423          	sw	a6,8(sp)
     494:	000aa803          	lw	a6,0(s5)
     498:	01012623          	sw	a6,12(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     49c:	b0002873          	csrr	a6,mcycle
        const uint32_t requantize_start = phase_cycle();
#endif
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
#ifdef VWW_PACKED_INT8
            uint8_t *const row = (uint8_t *)output + pixel * OUTPUT_CHANNELS + first;
            const uint32_t packed = packed_rows[pixel];
     4a0:	00012c83          	lw	s9,0(sp)
     4a4:	00412883          	lw	a7,4(sp)
            for (uint32_t column = 0; column < OUTPUT_TILE_CHANNELS; ++column) {
                row[column] = (uint8_t)(packed >> (8U * column));
     4a8:	008cdd93          	srli	s11,s9,0x8
     4ac:	01b680a3          	sb	s11,1(a3)
     4b0:	01968023          	sb	s9,0(a3)
     4b4:	010cdd93          	srli	s11,s9,0x10
     4b8:	018cdc93          	srli	s9,s9,0x18
     4bc:	019681a3          	sb	s9,3(a3)
     4c0:	0088dc93          	srli	s9,a7,0x8
     4c4:	01168823          	sb	a7,16(a3)
     4c8:	019688a3          	sb	s9,17(a3)
     4cc:	0108dc93          	srli	s9,a7,0x10
     4d0:	0188d893          	srli	a7,a7,0x18
     4d4:	01b68123          	sb	s11,2(a3)
     4d8:	01968923          	sb	s9,18(a3)
     4dc:	011689a3          	sb	a7,19(a3)
            const uint32_t packed = packed_rows[pixel];
     4e0:	00812c83          	lw	s9,8(sp)
     4e4:	00c12883          	lw	a7,12(sp)
                row[column] = (uint8_t)(packed >> (8U * column));
     4e8:	008cdd93          	srli	s11,s9,0x8
     4ec:	03b680a3          	sb	s11,33(a3)
     4f0:	03968023          	sb	s9,32(a3)
     4f4:	010cdd93          	srli	s11,s9,0x10
     4f8:	018cdc93          	srli	s9,s9,0x18
     4fc:	039681a3          	sb	s9,35(a3)
     500:	0088dc93          	srli	s9,a7,0x8
     504:	03168823          	sb	a7,48(a3)
     508:	039688a3          	sb	s9,49(a3)
     50c:	0108dc93          	srli	s9,a7,0x10
     510:	0188d893          	srli	a7,a7,0x18
     514:	03b68123          	sb	s11,34(a3)
     518:	03968923          	sb	s9,50(a3)
     51c:	031689a3          	sb	a7,51(a3)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     520:	b00028f3          	csrr	a7,mcycle
#ifdef VWW_PROFILE_PHASES
        const uint32_t end = phase_cycle();
        phase_cycles.weight_load += wait_start - weight_start;
        phase_cycles.start_wait += read_start - wait_start;
        phase_cycles.accumulator_read += requantize_start - read_start;
        phase_cycles.requantize += end - requantize_start;
     524:	0105ac83          	lw	s9,16(a1)
        phase_cycles.accumulator_read += requantize_start - read_start;
     528:	00c5ad83          	lw	s11,12(a1)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     52c:	00430313          	addi	t1,t1,4
        phase_cycles.requantize += end - requantize_start;
     530:	019888b3          	add	a7,a7,s9
     534:	410888b3          	sub	a7,a7,a6
        phase_cycles.weight_load += wait_start - weight_start;
     538:	0045ac83          	lw	s9,4(a1)
        phase_cycles.requantize += end - requantize_start;
     53c:	0115a823          	sw	a7,16(a1)
        phase_cycles.start_wait += read_start - wait_start;
     540:	0085a883          	lw	a7,8(a1)
        phase_cycles.accumulator_read += requantize_start - read_start;
     544:	01b80833          	add	a6,a6,s11
        phase_cycles.weight_load += wait_start - weight_start;
     548:	019e8cb3          	add	s9,t4,s9
        phase_cycles.start_wait += read_start - wait_start;
     54c:	41d888b3          	sub	a7,a7,t4
        phase_cycles.accumulator_read += requantize_start - read_start;
     550:	41e80833          	sub	a6,a6,t5
        phase_cycles.weight_load += wait_start - weight_start;
     554:	41cc8cb3          	sub	s9,s9,t3
        phase_cycles.start_wait += read_start - wait_start;
     558:	01e888b3          	add	a7,a7,t5
        phase_cycles.accumulator_read += requantize_start - read_start;
     55c:	0105a623          	sw	a6,12(a1)
        phase_cycles.weight_load += wait_start - weight_start;
     560:	0195a223          	sw	s9,4(a1)
        phase_cycles.start_wait += read_start - wait_start;
     564:	0115a423          	sw	a7,8(a1)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     568:	01000813          	li	a6,16
     56c:	02078793          	addi	a5,a5,32
     570:	00468693          	addi	a3,a3,4
     574:	d70316e3          	bne	t1,a6,2e0 <layer_axi.constprop.0+0x120>
#endif
    }
    return polls;
}
     578:	03c12403          	lw	s0,60(sp)
     57c:	03812483          	lw	s1,56(sp)
     580:	03412903          	lw	s2,52(sp)
     584:	03012983          	lw	s3,48(sp)
     588:	02c12a03          	lw	s4,44(sp)
     58c:	02812a83          	lw	s5,40(sp)
     590:	02412b03          	lw	s6,36(sp)
     594:	02012b83          	lw	s7,32(sp)
     598:	01c12c03          	lw	s8,28(sp)
     59c:	01812c83          	lw	s9,24(sp)
     5a0:	01412d03          	lw	s10,20(sp)
     5a4:	01012d83          	lw	s11,16(sp)
     5a8:	04010113          	addi	sp,sp,64
     5ac:	00008067          	ret
                return 0;
     5b0:	00000513          	li	a0,0
     5b4:	fc5ff06f          	j	578 <layer_axi.constprop.0+0x3b8>

000005b8 <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     5b8:	fc010113          	addi	sp,sp,-64
     5bc:	03712023          	sw	s7,32(sp)
     5c0:	01812e23          	sw	s8,28(sp)
     5c4:	01912c23          	sw	s9,24(sp)
     5c8:	01a12a23          	sw	s10,20(sp)
     5cc:	01b12823          	sw	s11,16(sp)
     5d0:	02812e23          	sw	s0,60(sp)
     5d4:	02912c23          	sw	s1,56(sp)
     5d8:	03212a23          	sw	s2,52(sp)
     5dc:	03312823          	sw	s3,48(sp)
     5e0:	03412623          	sw	s4,44(sp)
     5e4:	03512423          	sw	s5,40(sp)
     5e8:	03612223          	sw	s6,36(sp)
     5ec:	89418f13          	addi	t5,gp,-1900 # 80000094 <input_block>
     5f0:	85418f93          	addi	t6,gp,-1964 # 80000054 <output_sw>
     5f4:	8f418b93          	addi	s7,gp,-1804 # 800000f4 <__neorv32_rte_vector_lut>
     5f8:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     5fc:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     600:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     604:	f8000c13          	li	s8,-128
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     608:	000027b7          	lui	a5,0x2
     60c:	6a078693          	addi	a3,a5,1696 # 26a0 <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     610:	000f0b03          	lb	s6,0(t5)
     614:	000027b7          	lui	a5,0x2
     618:	001f0a83          	lb	s5,1(t5)
     61c:	002f0a03          	lb	s4,2(t5)
     620:	003f0983          	lb	s3,3(t5)
     624:	004f0903          	lb	s2,4(t5)
     628:	005f0483          	lb	s1,5(t5)
     62c:	006f0403          	lb	s0,6(t5)
     630:	007f0383          	lb	t2,7(t5)
     634:	65078e93          	addi	t4,a5,1616 # 2650 <vww_shift>
     638:	000027b7          	lui	a5,0x2
     63c:	8b418893          	addi	a7,gp,-1868 # 800000b4 <corrected_bias>
     640:	66078e13          	addi	t3,a5,1632 # 2660 <vww_multiplier>
     644:	000f8313          	mv	t1,t6
     648:	01e12223          	sw	t5,4(sp)
     64c:	01f12423          	sw	t6,8(sp)
     650:	01012623          	sw	a6,12(sp)
     654:	00068583          	lb	a1,0(a3)
     658:	00168783          	lb	a5,1(a3)
     65c:	00268803          	lb	a6,2(a3)
     660:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     664:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     668:	00368603          	lb	a2,3(a3)
     66c:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     670:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     674:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     678:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     67c:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     680:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     684:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     688:	00a585b3          	add	a1,a1,a0
     68c:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     690:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     694:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     698:	03480833          	mul	a6,a6,s4
     69c:	00b787b3          	add	a5,a5,a1
     6a0:	ffe68583          	lb	a1,-2(a3)
     6a4:	03360633          	mul	a2,a2,s3
     6a8:	00f80833          	add	a6,a6,a5
     6ac:	fff68783          	lb	a5,-1(a3)
     6b0:	032f0f33          	mul	t5,t5,s2
     6b4:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     6b8:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     6bc:	02950533          	mul	a0,a0,s1
     6c0:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6c4:	fff84613          	not	a2,a6
     6c8:	41f65613          	srai	a2,a2,0x1f
     6cc:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     6d0:	028585b3          	mul	a1,a1,s0
     6d4:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     6d8:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     6dc:	027787b3          	mul	a5,a5,t2
     6e0:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     6e4:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     6e8:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     6ec:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     6f0:	00085a63          	bgez	a6,704 <layer_sw.constprop.0+0x14c>
     6f4:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     6f8:	01ed1533          	sll	a0,s10,t5
     6fc:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     700:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     704:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     708:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     70c:	02b79633          	mulh	a2,a5,a1
     710:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     714:	00064663          	bltz	a2,720 <layer_sw.constprop.0+0x168>
     718:	40000737          	lui	a4,0x40000
     71c:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     720:	00f707b3          	add	a5,a4,a5
     724:	00e7b733          	sltu	a4,a5,a4
     728:	00cf8633          	add	a2,t6,a2
     72c:	00c705b3          	add	a1,a4,a2
     730:	41f5d613          	srai	a2,a1,0x1f
     734:	00165613          	srli	a2,a2,0x1
     738:	00f607b3          	add	a5,a2,a5
     73c:	00c7b633          	sltu	a2,a5,a2
     740:	00b60633          	add	a2,a2,a1
     744:	01f7d713          	srli	a4,a5,0x1f
     748:	00161613          	slli	a2,a2,0x1
     74c:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     750:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     754:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     758:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     75c:	41e75733          	sra	a4,a4,t5
     760:	00a7b7b3          	sltu	a5,a5,a0
     764:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     768:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     76c:	00fcd463          	bge	s9,a5,774 <layer_sw.constprop.0+0x1bc>
     770:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     774:	0187d463          	bge	a5,s8,77c <layer_sw.constprop.0+0x1c4>
     778:	f8000793          	li	a5,-128
    return (int8_t)result;
     77c:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     780:	00130313          	addi	t1,t1,1
     784:	ed7898e3          	bne	a7,s7,654 <layer_sw.constprop.0+0x9c>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     788:	00c12803          	lw	a6,12(sp)
     78c:	00412f03          	lw	t5,4(sp)
     790:	00812f83          	lw	t6,8(sp)
     794:	01080813          	addi	a6,a6,16
     798:	04000793          	li	a5,64
     79c:	008f0f13          	addi	t5,t5,8
     7a0:	010f8f93          	addi	t6,t6,16
     7a4:	e6f812e3          	bne	a6,a5,608 <layer_sw.constprop.0+0x50>
}
     7a8:	03c12403          	lw	s0,60(sp)
     7ac:	03812483          	lw	s1,56(sp)
     7b0:	03412903          	lw	s2,52(sp)
     7b4:	03012983          	lw	s3,48(sp)
     7b8:	02c12a03          	lw	s4,44(sp)
     7bc:	02812a83          	lw	s5,40(sp)
     7c0:	02412b03          	lw	s6,36(sp)
     7c4:	02012b83          	lw	s7,32(sp)
     7c8:	01c12c03          	lw	s8,28(sp)
     7cc:	01812c83          	lw	s9,24(sp)
     7d0:	01412d03          	lw	s10,20(sp)
     7d4:	01012d83          	lw	s11,16(sp)
     7d8:	04010113          	addi	sp,sp,64
     7dc:	00008067          	ret

000007e0 <main>:

static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

int main(void) {
     7e0:	f5010113          	addi	sp,sp,-176
     7e4:	0a112623          	sw	ra,172(sp)
     7e8:	0a812423          	sw	s0,168(sp)
     7ec:	0a912223          	sw	s1,164(sp)
     7f0:	0b212023          	sw	s2,160(sp)
     7f4:	09312e23          	sw	s3,156(sp)
     7f8:	09412c23          	sw	s4,152(sp)
     7fc:	09512a23          	sw	s5,148(sp)
     800:	09612823          	sw	s6,144(sp)
     804:	09712623          	sw	s7,140(sp)
     808:	09812423          	sw	s8,136(sp)
     80c:	09912223          	sw	s9,132(sp)
     810:	09a12023          	sw	s10,128(sp)
     814:	07b12e23          	sw	s11,124(sp)
    neorv32_rte_setup();
     818:	3c8010ef          	jal	1be0 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     81c:	000055b7          	lui	a1,0x5
     820:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     824:	00000613          	li	a2,0
     828:	fff50537          	lui	a0,0xfff50
     82c:	468010ef          	jal	1c94 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     830:	00100793          	li	a5,1
     834:	3207b073          	csrc	mcountinhibit,a5
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     838:	000074b7          	lui	s1,0x7
     83c:	ffffe3b7          	lui	t2,0xffffe
     840:	000062b7          	lui	t0,0x6
     844:	00005fb7          	lui	t6,0x5
     848:	00006f37          	lui	t5,0x6
     84c:	00007eb7          	lui	t4,0x7
     850:	00005e37          	lui	t3,0x5
     854:	ffffe337          	lui	t1,0xffffe
     858:	ffffb8b7          	lui	a7,0xffffb
     85c:	0000a837          	lui	a6,0xa
     860:	ffffa537          	lui	a0,0xffffa
     864:	ffffc5b7          	lui	a1,0xffffc
     868:	00006637          	lui	a2,0x6
     86c:	0000a6b7          	lui	a3,0xa
     870:	ffff5737          	lui	a4,0xffff5
     874:	000017b7          	lui	a5,0x1
     878:	8b418413          	addi	s0,gp,-1868 # 800000b4 <corrected_bias>
     87c:	b5848493          	addi	s1,s1,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     880:	c5638393          	addi	t2,t2,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     884:	cf328293          	addi	t0,t0,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     888:	cc6f8f93          	addi	t6,t6,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     88c:	05ef0f13          	addi	t5,t5,94 # 605e <__neorv32_rom_size+0x205e>
     890:	eede8e93          	addi	t4,t4,-275 # 6eed <__neorv32_rom_size+0x2eed>
     894:	12ee0e13          	addi	t3,t3,302 # 512e <__neorv32_rom_size+0x112e>
     898:	ada30313          	addi	t1,t1,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     89c:	3c988893          	addi	a7,a7,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     8a0:	c7080813          	addi	a6,a6,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     8a4:	5c150513          	addi	a0,a0,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     8a8:	55758593          	addi	a1,a1,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     8ac:	ab460613          	addi	a2,a2,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     8b0:	c2368693          	addi	a3,a3,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     8b4:	2ab70713          	addi	a4,a4,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     8b8:	83978793          	addi	a5,a5,-1991 # 839 <main+0x59>
     8bc:	00942023          	sw	s1,0(s0)
     8c0:	00742223          	sw	t2,4(s0)
     8c4:	00542423          	sw	t0,8(s0)
     8c8:	01f42623          	sw	t6,12(s0)
     8cc:	01e42823          	sw	t5,16(s0)
     8d0:	01d42a23          	sw	t4,20(s0)
     8d4:	01c42c23          	sw	t3,24(s0)
     8d8:	00642e23          	sw	t1,28(s0)
     8dc:	03142023          	sw	a7,32(s0)
     8e0:	03042223          	sw	a6,36(s0)
     8e4:	02a42423          	sw	a0,40(s0)
     8e8:	02b42623          	sw	a1,44(s0)
     8ec:	02c42823          	sw	a2,48(s0)
     8f0:	02d42a23          	sw	a3,52(s0)
     8f4:	02e42c23          	sw	a4,56(s0)
     8f8:	02f42e23          	sw	a5,60(s0)
    const uint64_t value = neorv32_cpu_get_cycle();
     8fc:	1d9000ef          	jal	12d4 <neorv32_cpu_get_cycle>
     900:	00050c13          	mv	s8,a0
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     904:	00042703          	lw	a4,0(s0)
     908:	f00007b7          	lui	a5,0xf0000
     90c:	10e7a023          	sw	a4,256(a5) # f0000100 <__crt0_stack_top+0x6fffe100>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     910:	67bed737          	lui	a4,0x67bed
     914:	f00007b7          	lui	a5,0xf0000
     918:	1ae70713          	addi	a4,a4,430 # 67bed1ae <__neorv32_rom_size+0x67be91ae>
     91c:	14e7a023          	sw	a4,320(a5) # f0000140 <__crt0_stack_top+0x6fffe140>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     920:	00442683          	lw	a3,4(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     924:	ffa00793          	li	a5,-6
     928:	f0000737          	lui	a4,0xf0000
     92c:	18f72023          	sw	a5,384(a4) # f0000180 <__crt0_stack_top+0x6fffe180>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     930:	f0000737          	lui	a4,0xf0000
     934:	10d72223          	sw	a3,260(a4) # f0000104 <__crt0_stack_top+0x6fffe104>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     938:	5c5796b7          	lui	a3,0x5c579
     93c:	f0000737          	lui	a4,0xf0000
     940:	bc968693          	addi	a3,a3,-1079 # 5c578bc9 <__neorv32_rom_size+0x5c574bc9>
     944:	14d72223          	sw	a3,324(a4) # f0000144 <__crt0_stack_top+0x6fffe144>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     948:	00842683          	lw	a3,8(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     94c:	f0000737          	lui	a4,0xf0000
     950:	18f72223          	sw	a5,388(a4) # f0000184 <__crt0_stack_top+0x6fffe184>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     954:	f0000737          	lui	a4,0xf0000
     958:	10d72423          	sw	a3,264(a4) # f0000108 <__crt0_stack_top+0x6fffe108>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     95c:	7a11d6b7          	lui	a3,0x7a11d
     960:	f0000737          	lui	a4,0xf0000
     964:	4df68693          	addi	a3,a3,1247 # 7a11d4df <__neorv32_rom_size+0x7a1194df>
     968:	14d72423          	sw	a3,328(a4) # f0000148 <__crt0_stack_top+0x6fffe148>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     96c:	00c42603          	lw	a2,12(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     970:	ff900713          	li	a4,-7
     974:	f00006b7          	lui	a3,0xf0000
     978:	18e6a423          	sw	a4,392(a3) # f0000188 <__crt0_stack_top+0x6fffe188>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     97c:	f00006b7          	lui	a3,0xf0000
     980:	10c6a623          	sw	a2,268(a3) # f000010c <__crt0_stack_top+0x6fffe10c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     984:	7b41a637          	lui	a2,0x7b41a
     988:	f00006b7          	lui	a3,0xf0000
     98c:	c1160613          	addi	a2,a2,-1007 # 7b419c11 <__neorv32_rom_size+0x7b415c11>
     990:	14c6a623          	sw	a2,332(a3) # f000014c <__crt0_stack_top+0x6fffe14c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     994:	01042583          	lw	a1,16(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     998:	ff800613          	li	a2,-8
     99c:	f00006b7          	lui	a3,0xf0000
     9a0:	18c6a623          	sw	a2,396(a3) # f000018c <__crt0_stack_top+0x6fffe18c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9a4:	f00006b7          	lui	a3,0xf0000
     9a8:	10b6a823          	sw	a1,272(a3) # f0000110 <__crt0_stack_top+0x6fffe110>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     9ac:	5dae25b7          	lui	a1,0x5dae2
     9b0:	f00006b7          	lui	a3,0xf0000
     9b4:	bd758593          	addi	a1,a1,-1065 # 5dae1bd7 <__neorv32_rom_size+0x5daddbd7>
     9b8:	14b6a823          	sw	a1,336(a3) # f0000150 <__crt0_stack_top+0x6fffe150>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9bc:	01442583          	lw	a1,20(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     9c0:	f00006b7          	lui	a3,0xf0000
     9c4:	18c6a823          	sw	a2,400(a3) # f0000190 <__crt0_stack_top+0x6fffe190>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9c8:	f00006b7          	lui	a3,0xf0000
     9cc:	10b6aa23          	sw	a1,276(a3) # f0000114 <__crt0_stack_top+0x6fffe114>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     9d0:	4fe735b7          	lui	a1,0x4fe73
     9d4:	f00006b7          	lui	a3,0xf0000
     9d8:	ebf58593          	addi	a1,a1,-321 # 4fe72ebf <__neorv32_rom_size+0x4fe6eebf>
     9dc:	14b6aa23          	sw	a1,340(a3) # f0000154 <__crt0_stack_top+0x6fffe154>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9e0:	01842583          	lw	a1,24(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     9e4:	f00006b7          	lui	a3,0xf0000
     9e8:	18e6aa23          	sw	a4,404(a3) # f0000194 <__crt0_stack_top+0x6fffe194>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9ec:	f00006b7          	lui	a3,0xf0000
     9f0:	10b6ac23          	sw	a1,280(a3) # f0000118 <__crt0_stack_top+0x6fffe118>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     9f4:	54e385b7          	lui	a1,0x54e38
     9f8:	f00006b7          	lui	a3,0xf0000
     9fc:	82558593          	addi	a1,a1,-2011 # 54e37825 <__neorv32_rom_size+0x54e33825>
     a00:	14b6ac23          	sw	a1,344(a3) # f0000158 <__crt0_stack_top+0x6fffe158>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a04:	01c42583          	lw	a1,28(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a08:	f00006b7          	lui	a3,0xf0000
     a0c:	18f6ac23          	sw	a5,408(a3) # f0000198 <__crt0_stack_top+0x6fffe198>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a10:	f00006b7          	lui	a3,0xf0000
     a14:	10b6ae23          	sw	a1,284(a3) # f000011c <__crt0_stack_top+0x6fffe11c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a18:	6d0a45b7          	lui	a1,0x6d0a4
     a1c:	f00006b7          	lui	a3,0xf0000
     a20:	46258593          	addi	a1,a1,1122 # 6d0a4462 <__neorv32_rom_size+0x6d0a0462>
     a24:	14b6ae23          	sw	a1,348(a3) # f000015c <__crt0_stack_top+0x6fffe15c>
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a28:	f00006b7          	lui	a3,0xf0000
     a2c:	18f6ae23          	sw	a5,412(a3) # f000019c <__crt0_stack_top+0x6fffe19c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a30:	02042583          	lw	a1,32(s0)
     a34:	f00006b7          	lui	a3,0xf0000
     a38:	12b6a023          	sw	a1,288(a3) # f0000120 <__crt0_stack_top+0x6fffe120>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a3c:	7b8b15b7          	lui	a1,0x7b8b1
     a40:	f00006b7          	lui	a3,0xf0000
     a44:	56558593          	addi	a1,a1,1381 # 7b8b1565 <__neorv32_rom_size+0x7b8ad565>
     a48:	16b6a023          	sw	a1,352(a3) # f0000160 <__crt0_stack_top+0x6fffe160>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a4c:	02442583          	lw	a1,36(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a50:	f00006b7          	lui	a3,0xf0000
     a54:	1ac6a023          	sw	a2,416(a3) # f00001a0 <__crt0_stack_top+0x6fffe1a0>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a58:	f00006b7          	lui	a3,0xf0000
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a5c:	48996637          	lui	a2,0x48996
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a60:	12b6a223          	sw	a1,292(a3) # f0000124 <__crt0_stack_top+0x6fffe124>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a64:	9bc60613          	addi	a2,a2,-1604 # 489959bc <__neorv32_rom_size+0x489919bc>
     a68:	f00006b7          	lui	a3,0xf0000
     a6c:	16c6a223          	sw	a2,356(a3) # f0000164 <__crt0_stack_top+0x6fffe164>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a70:	02842603          	lw	a2,40(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a74:	f00006b7          	lui	a3,0xf0000
     a78:	1ae6a223          	sw	a4,420(a3) # f00001a4 <__crt0_stack_top+0x6fffe1a4>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a7c:	f00006b7          	lui	a3,0xf0000
     a80:	12c6a423          	sw	a2,296(a3) # f0000128 <__crt0_stack_top+0x6fffe128>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a84:	592e1637          	lui	a2,0x592e1
     a88:	f00006b7          	lui	a3,0xf0000
     a8c:	9cb60613          	addi	a2,a2,-1589 # 592e09cb <__neorv32_rom_size+0x592dc9cb>
     a90:	16c6a423          	sw	a2,360(a3) # f0000168 <__crt0_stack_top+0x6fffe168>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a94:	02c42603          	lw	a2,44(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a98:	f00006b7          	lui	a3,0xf0000
     a9c:	1ae6a423          	sw	a4,424(a3) # f00001a8 <__crt0_stack_top+0x6fffe1a8>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     aa0:	f00006b7          	lui	a3,0xf0000
     aa4:	12c6a623          	sw	a2,300(a3) # f000012c <__crt0_stack_top+0x6fffe12c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     aa8:	55412637          	lui	a2,0x55412
     aac:	f00006b7          	lui	a3,0xf0000
     ab0:	26760613          	addi	a2,a2,615 # 55412267 <__neorv32_rom_size+0x5540e267>
     ab4:	16c6a623          	sw	a2,364(a3) # f000016c <__crt0_stack_top+0x6fffe16c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     ab8:	03042603          	lw	a2,48(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     abc:	f00006b7          	lui	a3,0xf0000
     ac0:	1ae6a623          	sw	a4,428(a3) # f00001ac <__crt0_stack_top+0x6fffe1ac>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     ac4:	f00006b7          	lui	a3,0xf0000
     ac8:	12c6a823          	sw	a2,304(a3) # f0000130 <__crt0_stack_top+0x6fffe130>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     acc:	69146637          	lui	a2,0x69146
     ad0:	f00006b7          	lui	a3,0xf0000
     ad4:	6cd60613          	addi	a2,a2,1741 # 691466cd <__neorv32_rom_size+0x691426cd>
     ad8:	16c6a823          	sw	a2,368(a3) # f0000170 <__crt0_stack_top+0x6fffe170>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     adc:	03442603          	lw	a2,52(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     ae0:	f00006b7          	lui	a3,0xf0000
     ae4:	1af6a823          	sw	a5,432(a3) # f00001b0 <__crt0_stack_top+0x6fffe1b0>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     ae8:	f00006b7          	lui	a3,0xf0000
     aec:	12c6aa23          	sw	a2,308(a3) # f0000134 <__crt0_stack_top+0x6fffe134>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     af0:	4bd9b637          	lui	a2,0x4bd9b
     af4:	f00006b7          	lui	a3,0xf0000
     af8:	8c060613          	addi	a2,a2,-1856 # 4bd9a8c0 <__neorv32_rom_size+0x4bd968c0>
     afc:	16c6aa23          	sw	a2,372(a3) # f0000174 <__crt0_stack_top+0x6fffe174>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     b00:	03842603          	lw	a2,56(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     b04:	f00006b7          	lui	a3,0xf0000
     b08:	1ae6aa23          	sw	a4,436(a3) # f00001b4 <__crt0_stack_top+0x6fffe1b4>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     b0c:	f0000737          	lui	a4,0xf0000
     b10:	12c72c23          	sw	a2,312(a4) # f0000138 <__crt0_stack_top+0x6fffe138>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     b14:	53a8d6b7          	lui	a3,0x53a8d
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     b18:	03c42603          	lw	a2,60(s0)
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     b1c:	f0000737          	lui	a4,0xf0000
     b20:	47c68693          	addi	a3,a3,1148 # 53a8d47c <__neorv32_rom_size+0x53a8947c>
     b24:	16d72c23          	sw	a3,376(a4) # f0000178 <__crt0_stack_top+0x6fffe178>
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     b28:	f0000737          	lui	a4,0xf0000
     b2c:	1af72c23          	sw	a5,440(a4) # f00001b8 <__crt0_stack_top+0x6fffe1b8>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     b30:	632936b7          	lui	a3,0x63293
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     b34:	f0000737          	lui	a4,0xf0000
     b38:	12c72e23          	sw	a2,316(a4) # f000013c <__crt0_stack_top+0x6fffe13c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     b3c:	52368693          	addi	a3,a3,1315 # 63293523 <__neorv32_rom_size+0x6328f523>
     b40:	f0000737          	lui	a4,0xf0000
     b44:	16d72e23          	sw	a3,380(a4) # f000017c <__crt0_stack_top+0x6fffe17c>
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     b48:	f0000737          	lui	a4,0xf0000
     b4c:	1af72e23          	sw	a5,444(a4) # f00001bc <__crt0_stack_top+0x6fffe1bc>
    regs[QUANT_GLOBAL_WORD] = (uint8_t)VWW_OUTPUT_ZERO_POINT |
     b50:	007f8737          	lui	a4,0x7f8
     b54:	f00007b7          	lui	a5,0xf0000
     b58:	08070713          	addi	a4,a4,128 # 7f8080 <__neorv32_rom_size+0x7f4080>
     b5c:	1ce7a023          	sw	a4,448(a5) # f00001c0 <__crt0_stack_top+0x6fffe1c0>
    const uint64_t value = neorv32_cpu_get_cycle();
     b60:	774000ef          	jal	12d4 <neorv32_cpu_get_cycle>
    configure_requantizer();
    const uint32_t config_cycles = (uint32_t)(read_cycles() - config_start);
#endif

    struct timing sw = {.min = UINT32_MAX};
    struct timing axi = {.min = UINT32_MAX};
     b64:	fff00793          	li	a5,-1
    struct timing cfu = {.min = UINT32_MAX};
    uint32_t cfu_hash = FNV_OFFSET;
    uint32_t cfu_mismatches = 0;
#endif
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
     b68:	811ca437          	lui	s0,0x811ca
    struct timing axi = {.min = UINT32_MAX};
     b6c:	04f12623          	sw	a5,76(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     b70:	001967b7          	lui	a5,0x196
    struct timing sw = {.min = UINT32_MAX};
     b74:	fff00693          	li	a3,-1
    const uint32_t config_cycles = (uint32_t)(read_cycles() - config_start);
     b78:	41850c33          	sub	s8,a0,s8
    uint32_t axi_hash = FNV_OFFSET;
     b7c:	dc540413          	addi	s0,s0,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
     b80:	8b418713          	addi	a4,gp,-1868 # 800000b4 <corrected_bias>
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     b84:	7feb34b7          	lui	s1,0x7feb3
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     b88:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    struct timing sw = {.min = UINT32_MAX};
     b8c:	04d12023          	sw	a3,64(sp)
    struct timing empty = {.min = UINT32_MAX};
     b90:	02d12823          	sw	a3,48(sp)
     b94:	02e12223          	sw	a4,36(sp)
            state *= UINT32_C(0x7feb352d);
     b98:	52d48493          	addi	s1,s1,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     b9c:	02f12423          	sw	a5,40(sp)
     ba0:	02012623          	sw	zero,44(sp)
    struct timing axi = {.min = UINT32_MAX};
     ba4:	04012823          	sw	zero,80(sp)
     ba8:	02012e23          	sw	zero,60(sp)
    struct timing sw = {.min = UINT32_MAX};
     bac:	04012423          	sw	zero,72(sp)
     bb0:	02012c23          	sw	zero,56(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
     bb4:	06012223          	sw	zero,100(sp)
    int8_t first_sw = 0;
     bb8:	06012423          	sw	zero,104(sp)
    uint32_t first_mismatch = 0;
     bbc:	06012623          	sw	zero,108(sp)
    uint32_t mismatches = 0;
     bc0:	00000993          	li	s3,0
    uint32_t total_polls = 0;
     bc4:	04012223          	sw	zero,68(sp)
    struct timing empty = {.min = UINT32_MAX};
     bc8:	02012a23          	sw	zero,52(sp)
     bcc:	00000313          	li	t1,0
     bd0:	05812c23          	sw	s8,88(sp)
     bd4:	00040913          	mv	s2,s0
    for (uint32_t row = 0; row < 4; ++row) {
     bd8:	032cc7b7          	lui	a5,0x32cc
     bdc:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     be0:	02f307b3          	mul	a5,t1,a5
     be4:	00231693          	slli	a3,t1,0x2
     be8:	3c6ef737          	lui	a4,0x3c6ef
     bec:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     bf0:	04d12a23          	sw	a3,84(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     bf4:	00986637          	lui	a2,0x986
     bf8:	00b1d6b7          	lui	a3,0xb1d
     bfc:	0032ddb7          	lui	s11,0x32d
     c00:	004c3d37          	lui	s10,0x4c3
     c04:	0065acb7          	lui	s9,0x65a
     c08:	00e787b3          	add	a5,a5,a4
     c0c:	007f0c37          	lui	s8,0x7f0
     c10:	44e60613          	addi	a2,a2,1102 # 98644e <__neorv32_rom_size+0x98244e>
     c14:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     c18:	00cb3e37          	lui	t3,0xcb3
int main(void) {
     c1c:	00231a13          	slli	s4,t1,0x2
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c20:	c1ad8d93          	addi	s11,s11,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     c24:	227d0d13          	addi	s10,s10,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     c28:	834c8c93          	addi	s9,s9,-1996 # 659834 <__neorv32_rom_size+0x655834>
     c2c:	e41c0c13          	addi	s8,s8,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     c30:	00c12e23          	sw	a2,28(sp)
     c34:	02d12023          	sw	a3,32(sp)
    for (uint32_t row = 0; row < 4; ++row) {
     c38:	068e0e13          	addi	t3,t3,104 # cb3068 <__neorv32_rom_size+0xcaf068>
     c3c:	89418713          	addi	a4,gp,-1900 # 80000094 <input_block>
     c40:	04612e23          	sw	t1,92(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c44:	02812683          	lw	a3,40(sp)
     c48:	01b788b3          	add	a7,a5,s11
     c4c:	01a78833          	add	a6,a5,s10
     c50:	00d78333          	add	t1,a5,a3
     c54:	01c12683          	lw	a3,28(sp)
     c58:	01978533          	add	a0,a5,s9
     c5c:	018785b3          	add	a1,a5,s8
     c60:	00d78633          	add	a2,a5,a3
     c64:	02012683          	lw	a3,32(sp)
            state ^= state >> 16;
     c68:	0107de93          	srli	t4,a5,0x10
     c6c:	01035b93          	srli	s7,t1,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c70:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
     c74:	0108db13          	srli	s6,a7,0x10
     c78:	01085a93          	srli	s5,a6,0x10
     c7c:	01055393          	srli	t2,a0,0x10
     c80:	0105d293          	srli	t0,a1,0x10
     c84:	01065f93          	srli	t6,a2,0x10
     c88:	0106df13          	srli	t5,a3,0x10
     c8c:	00feceb3          	xor	t4,t4,a5
     c90:	006bc333          	xor	t1,s7,t1
     c94:	011b48b3          	xor	a7,s6,a7
     c98:	010ac833          	xor	a6,s5,a6
     c9c:	00a3c533          	xor	a0,t2,a0
     ca0:	00b2c5b3          	xor	a1,t0,a1
     ca4:	00cfc633          	xor	a2,t6,a2
     ca8:	00df46b3          	xor	a3,t5,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     cac:	4a0a0063          	beqz	s4,114c <main+0x96c>
            state *= UINT32_C(0x7feb352d);
     cb0:	029e8fb3          	mul	t6,t4,s1
     cb4:	02930f33          	mul	t5,t1,s1
            state ^= state >> 15;
     cb8:	00ffde93          	srli	t4,t6,0xf
     cbc:	01feceb3          	xor	t4,t4,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     cc0:	018ede93          	srli	t4,t4,0x18
            input[row * 8U + channel] = pixel == 0U
     cc4:	f80e8e93          	addi	t4,t4,-128
            state *= UINT32_C(0x7feb352d);
     cc8:	02988fb3          	mul	t6,a7,s1
            state ^= state >> 15;
     ccc:	00ff5313          	srli	t1,t5,0xf
     cd0:	01e34333          	xor	t1,t1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     cd4:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     cd8:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     cdc:	02980f33          	mul	t5,a6,s1
            state ^= state >> 15;
     ce0:	00ffd893          	srli	a7,t6,0xf
     ce4:	01f8c8b3          	xor	a7,a7,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ce8:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     cec:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     cf0:	02950fb3          	mul	t6,a0,s1
            state ^= state >> 15;
     cf4:	00ff5813          	srli	a6,t5,0xf
     cf8:	01e84833          	xor	a6,a6,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     cfc:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     d00:	f8080813          	addi	a6,a6,-128
            state *= UINT32_C(0x7feb352d);
     d04:	02958f33          	mul	t5,a1,s1
            state ^= state >> 15;
     d08:	00ffd513          	srli	a0,t6,0xf
     d0c:	01f54533          	xor	a0,a0,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d10:	01855513          	srli	a0,a0,0x18
            input[row * 8U + channel] = pixel == 0U
     d14:	f8050513          	addi	a0,a0,-128
            state *= UINT32_C(0x7feb352d);
     d18:	02960fb3          	mul	t6,a2,s1
            state ^= state >> 15;
     d1c:	00ff5593          	srli	a1,t5,0xf
     d20:	01e5c5b3          	xor	a1,a1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d24:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     d28:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     d2c:	02968f33          	mul	t5,a3,s1
            state ^= state >> 15;
     d30:	00ffd613          	srli	a2,t6,0xf
     d34:	01f64633          	xor	a2,a2,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d38:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     d3c:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     d40:	00ff5693          	srli	a3,t5,0xf
     d44:	01e6c6b3          	xor	a3,a3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d48:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     d4c:	f8068693          	addi	a3,a3,-128
     d50:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     d54:	02412683          	lw	a3,36(sp)
            input[row * 8U + channel] = pixel == 0U
     d58:	01d70023          	sb	t4,0(a4)
     d5c:	006700a3          	sb	t1,1(a4)
     d60:	01170123          	sb	a7,2(a4)
     d64:	010701a3          	sb	a6,3(a4)
     d68:	00a70223          	sb	a0,4(a4)
     d6c:	00b702a3          	sb	a1,5(a4)
     d70:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     d74:	00870713          	addi	a4,a4,8
     d78:	001a0a13          	addi	s4,s4,1
     d7c:	01c787b3          	add	a5,a5,t3
     d80:	ecd712e3          	bne	a4,a3,c44 <main+0x464>
    __asm__ volatile ("" ::: "memory");
     d84:	05c12303          	lw	t1,92(sp)
     d88:	00612e23          	sw	t1,28(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     d8c:	548000ef          	jal	12d4 <neorv32_cpu_get_cycle>
     d90:	00050b13          	mv	s6,a0
     d94:	02b12023          	sw	a1,32(sp)
     d98:	53c000ef          	jal	12d4 <neorv32_cpu_get_cycle>
     d9c:	00050a93          	mv	s5,a0
     da0:	04b12e23          	sw	a1,92(sp)
     da4:	530000ef          	jal	12d4 <neorv32_cpu_get_cycle>
     da8:	00050b93          	mv	s7,a0
     dac:	00058d93          	mv	s11,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     db0:	809ff0ef          	jal	5b8 <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     db4:	520000ef          	jal	12d4 <neorv32_cpu_get_cycle>
     db8:	00050c93          	mv	s9,a0
     dbc:	06b12023          	sw	a1,96(sp)
     dc0:	514000ef          	jal	12d4 <neorv32_cpu_get_cycle>
     dc4:	00050c13          	mv	s8,a0
     dc8:	00058d13          	mv	s10,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     dcc:	bf4ff0ef          	jal	1c0 <layer_axi.constprop.0>
     dd0:	00050a13          	mv	s4,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     dd4:	500000ef          	jal	12d4 <neorv32_cpu_get_cycle>
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
            break;
        }
#endif
        if (polls == 0U) {
     dd8:	01c12303          	lw	t1,28(sp)
     ddc:	420a0263          	beqz	s4,1200 <main+0xa20>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     de0:	06012783          	lw	a5,96(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     de4:	41a586b3          	sub	a3,a1,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     de8:	05c12703          	lw	a4,92(sp)
     dec:	02012583          	lw	a1,32(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     df0:	417c8bb3          	sub	s7,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     df4:	41850c33          	sub	s8,a0,s8
        const uint64_t sw_cycles = read_cycles() - sw_start;
     df8:	017cb833          	sltu	a6,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     dfc:	01853533          	sltu	a0,a0,s8
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e00:	416a8b33          	sub	s6,s5,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e04:	41b787b3          	sub	a5,a5,s11
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e08:	016ab633          	sltu	a2,s5,s6
     e0c:	40b70733          	sub	a4,a4,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e10:	410787b3          	sub	a5,a5,a6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e14:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e18:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     e1c:	000b8593          	mv	a1,s7
     e20:	00078613          	mv	a2,a5
     e24:	38f6fe63          	bgeu	a3,a5,11c0 <main+0x9e0>
     e28:	000c0593          	mv	a1,s8
     e2c:	00068613          	mv	a2,a3
     e30:	2ac77c63          	bgeu	a4,a2,10e8 <main+0x908>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     e34:	00eb6633          	or	a2,s6,a4
     e38:	2a060c63          	beqz	a2,10f0 <main+0x910>
     e3c:	02c12603          	lw	a2,44(sp)
     e40:	fff64613          	not	a2,a2
     e44:	2a071663          	bnez	a4,10f0 <main+0x910>
     e48:	2b666463          	bltu	a2,s6,10f0 <main+0x910>
    timing->total += cycles;
     e4c:	02c12703          	lw	a4,44(sp)
     e50:	01670733          	add	a4,a4,s6
     e54:	02e12623          	sw	a4,44(sp)
    if (cycles < timing->min) {
     e58:	03012703          	lw	a4,48(sp)
     e5c:	00eb7463          	bgeu	s6,a4,e64 <main+0x684>
     e60:	03612823          	sw	s6,48(sp)
    if (cycles > timing->max) {
     e64:	03412703          	lw	a4,52(sp)
     e68:	01677463          	bgeu	a4,s6,e70 <main+0x690>
     e6c:	03612a23          	sw	s6,52(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     e70:	00fbe733          	or	a4,s7,a5
     e74:	26070e63          	beqz	a4,10f0 <main+0x910>
     e78:	03812703          	lw	a4,56(sp)
     e7c:	fff74713          	not	a4,a4
     e80:	26079863          	bnez	a5,10f0 <main+0x910>
     e84:	27776663          	bltu	a4,s7,10f0 <main+0x910>
    timing->total += cycles;
     e88:	03812783          	lw	a5,56(sp)
     e8c:	017787b3          	add	a5,a5,s7
     e90:	02f12c23          	sw	a5,56(sp)
    if (cycles < timing->min) {
     e94:	04012783          	lw	a5,64(sp)
     e98:	00fbf463          	bgeu	s7,a5,ea0 <main+0x6c0>
     e9c:	05712023          	sw	s7,64(sp)
    if (cycles > timing->max) {
     ea0:	04812783          	lw	a5,72(sp)
     ea4:	0177f463          	bgeu	a5,s7,eac <main+0x6cc>
     ea8:	05712423          	sw	s7,72(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     eac:	00dc67b3          	or	a5,s8,a3
     eb0:	24078063          	beqz	a5,10f0 <main+0x910>
     eb4:	03c12783          	lw	a5,60(sp)
     eb8:	fff7c793          	not	a5,a5
     ebc:	22069a63          	bnez	a3,10f0 <main+0x910>
     ec0:	2387e863          	bltu	a5,s8,10f0 <main+0x910>
    timing->total += cycles;
     ec4:	03c12783          	lw	a5,60(sp)
     ec8:	018787b3          	add	a5,a5,s8
     ecc:	02f12e23          	sw	a5,60(sp)
    if (cycles < timing->min) {
     ed0:	04c12783          	lw	a5,76(sp)
     ed4:	30fc6c63          	bltu	s8,a5,11ec <main+0xa0c>
    if (cycles > timing->max) {
     ed8:	05012783          	lw	a5,80(sp)
     edc:	3187e463          	bltu	a5,s8,11e4 <main+0xa04>
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
     ee0:	04412783          	lw	a5,68(sp)
     ee4:	06412e03          	lw	t3,100(sp)
     ee8:	06812e83          	lw	t4,104(sp)
     eec:	014787b3          	add	a5,a5,s4
     ef0:	04f12223          	sw	a5,68(sp)
        for (uint32_t i = 0; i < active_outputs; ++i) {
     ef4:	06c12f03          	lw	t5,108(sp)
     ef8:	85418793          	addi	a5,gp,-1964 # 80000054 <output_sw>
     efc:	00631893          	slli	a7,t1,0x6
     f00:	800005b7          	lui	a1,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f04:	01000537          	lui	a0,0x1000
     f08:	04078813          	addi	a6,a5,64
     f0c:	40f888b3          	sub	a7,a7,a5
     f10:	01458593          	addi	a1,a1,20 # 80000014 <output_axi>
     f14:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     f18:	00078703          	lb	a4,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     f1c:	00058683          	lb	a3,0(a1)
        for (uint32_t i = 0; i < active_outputs; ++i) {
     f20:	00158593          	addi	a1,a1,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f24:	0ff77613          	zext.b	a2,a4
     f28:	01264933          	xor	s2,a2,s2
     f2c:	0ff6f613          	zext.b	a2,a3
     f30:	00864433          	xor	s0,a2,s0
     f34:	02a90933          	mul	s2,s2,a0
     f38:	02a40433          	mul	s0,s0,a0
#ifdef VWW_CFU
            cfu_hash = hash_byte(cfu_hash, output_cfu[i]);
            cfu_mismatches += output_sw[i] != output_cfu[i];
#endif
            if (output_sw[i] != output_axi[i]) {
     f3c:	00e68c63          	beq	a3,a4,f54 <main+0x774>
                if (mismatches == 0U) {
     f40:	00099863          	bnez	s3,f50 <main+0x770>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
     f44:	00068e13          	mv	t3,a3
                    first_sw = output_sw[i];
     f48:	00070e93          	mv	t4,a4
                    first_mismatch = block * active_outputs + i;
     f4c:	01178f33          	add	t5,a5,a7
                }
                ++mismatches;
     f50:	00198993          	addi	s3,s3,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
     f54:	00178793          	addi	a5,a5,1
     f58:	fd0790e3          	bne	a5,a6,f18 <main+0x738>
    for (; block < VWW_BLOCKS; ++block) {
     f5c:	07c12223          	sw	t3,100(sp)
     f60:	07d12423          	sw	t4,104(sp)
     f64:	07e12623          	sw	t5,108(sp)
     f68:	00130313          	addi	t1,t1,1
     f6c:	01000793          	li	a5,16
     f70:	c6f314e3          	bne	t1,a5,bd8 <main+0x3f8>
     f74:	05812c03          	lw	s8,88(sp)
     f78:	04000793          	li	a5,64
     f7c:	00030e13          	mv	t3,t1
     f80:	00090813          	mv	a6,s2
     f84:	04f12a23          	sw	a5,84(sp)
            }
        }
    }

    if (mismatches != 0U) {
     f88:	18099a63          	bnez	s3,111c <main+0x93c>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     f8c:	04412783          	lw	a5,68(sp)
     f90:	05412883          	lw	a7,84(sp)
     f94:	01012023          	sw	a6,0(sp)
     f98:	00f12423          	sw	a5,8(sp)
     f9c:	03c12803          	lw	a6,60(sp)
     fa0:	03812783          	lw	a5,56(sp)
     fa4:	000025b7          	lui	a1,0x2
     fa8:	006e1693          	slli	a3,t3,0x6
     fac:	000e0613          	mv	a2,t3
     fb0:	00812223          	sw	s0,4(sp)
     fb4:	23c58593          	addi	a1,a1,572 # 223c <__fini_array_end+0x54>
     fb8:	00098713          	mv	a4,s3
     fbc:	fff50537          	lui	a0,0xfff50
     fc0:	01c12e23          	sw	t3,28(sp)
     fc4:	15c010ef          	jal	2120 <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
     fc8:	05012783          	lw	a5,80(sp)
     fcc:	04c12703          	lw	a4,76(sp)
     fd0:	04812683          	lw	a3,72(sp)
     fd4:	04012603          	lw	a2,64(sp)
     fd8:	000025b7          	lui	a1,0x2
     fdc:	26458593          	addi	a1,a1,612 # 2264 <__fini_array_end+0x7c>
     fe0:	fff50537          	lui	a0,0xfff50
     fe4:	13c010ef          	jal	2120 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
     fe8:	03412703          	lw	a4,52(sp)
     fec:	03012683          	lw	a3,48(sp)
     ff0:	02c12603          	lw	a2,44(sp)
     ff4:	000025b7          	lui	a1,0x2
     ff8:	28058593          	addi	a1,a1,640 # 2280 <__fini_array_end+0x98>
     ffc:	fff50537          	lui	a0,0xfff50
    1000:	120010ef          	jal	2120 <neorv32_uart_printf>
#ifdef VWW_PACKED_INT8
    neorv32_uart0_printf("VWW_PACKED_INT8,%u,%u\n", config_cycles, 4U * QUANT_CONFIG_WORDS);
    1004:	000025b7          	lui	a1,0x2
    1008:	000c0613          	mv	a2,s8
    100c:	29458593          	addi	a1,a1,660 # 2294 <__fini_array_end+0xac>
    1010:	0c400693          	li	a3,196
    1014:	fff50537          	lui	a0,0xfff50
    1018:	108010ef          	jal	2120 <neorv32_uart_printf>
#endif
#ifdef VWW_PROFILE_PHASES
    struct timing phase_empty = {.min = UINT32_MAX};
    const uint32_t phase_windows = block * PHASE_WINDOWS_PER_BLOCK;
    101c:	01c12e03          	lw	t3,28(sp)
    struct timing phase_empty = {.min = UINT32_MAX};
    1020:	00000413          	li	s0,0
    const uint32_t phase_windows = block * PHASE_WINDOWS_PER_BLOCK;
    1024:	004e1493          	slli	s1,t3,0x4
    1028:	01c484b3          	add	s1,s1,t3
    for (uint32_t window = 0; window < phase_windows; ++window) {
    102c:	1c0e0463          	beqz	t3,11f4 <main+0xa14>
    struct timing phase_empty = {.min = UINT32_MAX};
    1030:	fff00913          	li	s2,-1
    1034:	00000a13          	li	s4,0
    for (uint32_t window = 0; window < phase_windows; ++window) {
    1038:	00000613          	li	a2,0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    103c:	b0002773          	csrr	a4,mcycle
    1040:	b00026f3          	csrr	a3,mcycle
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    1044:	fff44593          	not	a1,s0
        const uint32_t start = phase_cycle();
        const uint32_t elapsed = phase_cycle() - start;
    1048:	40e687b3          	sub	a5,a3,a4
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    104c:	12e68263          	beq	a3,a4,1170 <main+0x990>
    1050:	12f5e063          	bltu	a1,a5,1170 <main+0x990>
    for (uint32_t window = 0; window < phase_windows; ++window) {
    1054:	00160613          	addi	a2,a2,1
    timing->total += cycles;
    1058:	00f40433          	add	s0,s0,a5
    if (cycles < timing->min) {
    105c:	1727ee63          	bltu	a5,s2,11d8 <main+0x9f8>
    if (cycles > timing->max) {
    1060:	16fa6663          	bltu	s4,a5,11cc <main+0x9ec>
    for (uint32_t window = 0; window < phase_windows; ++window) {
    1064:	fcc49ce3          	bne	s1,a2,103c <main+0x85c>
        if (!record_timing(&phase_empty, elapsed)) {
            neorv32_uart0_printf("VWW_ERROR,PHASE_CYCLE_RANGE,%u\n", window);
            return 1;
        }
    }
    neorv32_uart0_printf("VWW_PHASES,%u,%u,%u,%u,%u\n",
    1068:	80000637          	lui	a2,0x80000
    106c:	00060613          	mv	a2,a2
    1070:	01062803          	lw	a6,16(a2) # 80000010 <phase_cycles+0x10>
    1074:	00c62783          	lw	a5,12(a2)
    1078:	00862703          	lw	a4,8(a2)
    107c:	00462683          	lw	a3,4(a2)
    1080:	00062603          	lw	a2,0(a2)
    1084:	000025b7          	lui	a1,0x2
    1088:	2cc58593          	addi	a1,a1,716 # 22cc <__fini_array_end+0xe4>
    108c:	fff50537          	lui	a0,0xfff50
    1090:	01c12e23          	sw	t3,28(sp)
    1094:	08c010ef          	jal	2120 <neorv32_uart_printf>
                         phase_cycles.activation_load, phase_cycles.weight_load,
                         phase_cycles.start_wait, phase_cycles.accumulator_read,
                         phase_cycles.requantize);
    neorv32_uart0_printf("VWW_PHASE_EMPTY,%u,%u,%u,%u\n", phase_windows, phase_empty.total,
    1098:	000025b7          	lui	a1,0x2
    109c:	000a0793          	mv	a5,s4
    10a0:	00090713          	mv	a4,s2
    10a4:	00040693          	mv	a3,s0
    10a8:	00048613          	mv	a2,s1
    10ac:	2e858593          	addi	a1,a1,744 # 22e8 <__fini_array_end+0x100>
    10b0:	fff50537          	lui	a0,0xfff50
    10b4:	06c010ef          	jal	2120 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_CFU_RESULT,%u,%u,%u,%u,%u,%u,%u\n",
                         cfu.total, cfu_setup, cfu.min, cfu.max, cfu_hash,
                         cfu_mismatches, cfu_vectors);
    mismatches += cfu_mismatches;
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
    10b8:	000025b7          	lui	a1,0x2
    10bc:	30858593          	addi	a1,a1,776 # 2308 <__fini_array_end+0x120>
    10c0:	fff50537          	lui	a0,0xfff50
    10c4:	469000ef          	jal	1d2c <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    10c8:	80000537          	lui	a0,0x80000
    10cc:	21c000ef          	jal	12e8 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
    10d0:	01c12e03          	lw	t3,28(sp)
    10d4:	013039b3          	snez	s3,s3
    10d8:	ff0e0513          	addi	a0,t3,-16
    10dc:	00a03533          	snez	a0,a0
    10e0:	01356533          	or	a0,a0,s3
    10e4:	0a00006f          	j	1184 <main+0x9a4>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    10e8:	00e61463          	bne	a2,a4,10f0 <main+0x910>
    10ec:	d4bb64e3          	bltu	s6,a1,e34 <main+0x654>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    10f0:	000025b7          	lui	a1,0x2
    10f4:	20058593          	addi	a1,a1,512 # 2200 <__fini_array_end+0x18>
    10f8:	00030613          	mv	a2,t1
    10fc:	fff50537          	lui	a0,0xfff50
    1100:	05812c03          	lw	s8,88(sp)
    1104:	03212023          	sw	s2,32(sp)
    1108:	00612e23          	sw	t1,28(sp)
    110c:	014010ef          	jal	2120 <neorv32_uart_printf>
            break;
    1110:	01c12e03          	lw	t3,28(sp)
    1114:	02012803          	lw	a6,32(sp)
    if (mismatches != 0U) {
    1118:	e6098ae3          	beqz	s3,f8c <main+0x7ac>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    111c:	06412703          	lw	a4,100(sp)
    1120:	06812683          	lw	a3,104(sp)
    1124:	06c12603          	lw	a2,108(sp)
    1128:	000025b7          	lui	a1,0x2
    112c:	21c58593          	addi	a1,a1,540 # 221c <__fini_array_end+0x34>
    1130:	fff50537          	lui	a0,0xfff50
    1134:	03012023          	sw	a6,32(sp)
    1138:	01c12e23          	sw	t3,28(sp)
    113c:	7e5000ef          	jal	2120 <neorv32_uart_printf>
    1140:	02012803          	lw	a6,32(sp)
    1144:	01c12e03          	lw	t3,28(sp)
    1148:	e45ff06f          	j	f8c <main+0x7ac>
            input[row * 8U + channel] = pixel == 0U
    114c:	f8000e93          	li	t4,-128
    1150:	000e8313          	mv	t1,t4
    1154:	000e8893          	mv	a7,t4
    1158:	000e8813          	mv	a6,t4
    115c:	000e8513          	mv	a0,t4
    1160:	000e8593          	mv	a1,t4
    1164:	000e8613          	mv	a2,t4
    1168:	000e8693          	mv	a3,t4
    116c:	be5ff06f          	j	d50 <main+0x570>
            neorv32_uart0_printf("VWW_ERROR,PHASE_CYCLE_RANGE,%u\n", window);
    1170:	000025b7          	lui	a1,0x2
    1174:	fff50537          	lui	a0,0xfff50
    1178:	2ac58593          	addi	a1,a1,684 # 22ac <__fini_array_end+0xc4>
    117c:	7a5000ef          	jal	2120 <neorv32_uart_printf>
            return 1;
    1180:	00100513          	li	a0,1
}
    1184:	0ac12083          	lw	ra,172(sp)
    1188:	0a812403          	lw	s0,168(sp)
    118c:	0a412483          	lw	s1,164(sp)
    1190:	0a012903          	lw	s2,160(sp)
    1194:	09c12983          	lw	s3,156(sp)
    1198:	09812a03          	lw	s4,152(sp)
    119c:	09412a83          	lw	s5,148(sp)
    11a0:	09012b03          	lw	s6,144(sp)
    11a4:	08c12b83          	lw	s7,140(sp)
    11a8:	08812c03          	lw	s8,136(sp)
    11ac:	08412c83          	lw	s9,132(sp)
    11b0:	08012d03          	lw	s10,128(sp)
    11b4:	07c12d83          	lw	s11,124(sp)
    11b8:	0b010113          	addi	sp,sp,176
    11bc:	00008067          	ret
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    11c0:	c6d798e3          	bne	a5,a3,e30 <main+0x650>
    11c4:	c77c76e3          	bgeu	s8,s7,e30 <main+0x650>
    11c8:	c61ff06f          	j	e28 <main+0x648>
    if (cycles > timing->max) {
    11cc:	00078a13          	mv	s4,a5
    for (uint32_t window = 0; window < phase_windows; ++window) {
    11d0:	e6c496e3          	bne	s1,a2,103c <main+0x85c>
    11d4:	e95ff06f          	j	1068 <main+0x888>
    if (cycles < timing->min) {
    11d8:	00078913          	mv	s2,a5
    if (cycles > timing->max) {
    11dc:	e8fa74e3          	bgeu	s4,a5,1064 <main+0x884>
    11e0:	fedff06f          	j	11cc <main+0x9ec>
    11e4:	05812823          	sw	s8,80(sp)
    11e8:	cf9ff06f          	j	ee0 <main+0x700>
    if (cycles < timing->min) {
    11ec:	05812623          	sw	s8,76(sp)
    11f0:	ce9ff06f          	j	ed8 <main+0x6f8>
    struct timing phase_empty = {.min = UINT32_MAX};
    11f4:	00000a13          	li	s4,0
    11f8:	fff00913          	li	s2,-1
    11fc:	e6dff06f          	j	1068 <main+0x888>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1200:	000025b7          	lui	a1,0x2
    1204:	1e858593          	addi	a1,a1,488 # 21e8 <__fini_array_end>
    1208:	00030613          	mv	a2,t1
    120c:	fff50537          	lui	a0,0xfff50
    1210:	05812c03          	lw	s8,88(sp)
    1214:	03212023          	sw	s2,32(sp)
    1218:	709000ef          	jal	2120 <neorv32_uart_printf>
            break;
    121c:	01c12e03          	lw	t3,28(sp)
    1220:	02012803          	lw	a6,32(sp)
    1224:	d65ff06f          	j	f88 <main+0x7a8>

00001228 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1228:	000027b7          	lui	a5,0x2
    122c:	31878793          	addi	a5,a5,792 # 2318 <__fini_array_end+0x130>
    1230:	0047a683          	lw	a3,4(a5)
    1234:	0087a703          	lw	a4,8(a5)
    1238:	0007a803          	lw	a6,0(a5)
    123c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1240:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1244:	00d12823          	sw	a3,16(sp)
    1248:	00e12a23          	sw	a4,20(sp)
    124c:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1250:	00012e23          	sw	zero,28(sp)
    1254:	02012023          	sw	zero,32(sp)
    1258:	02012223          	sw	zero,36(sp)
    125c:	02012423          	sw	zero,40(sp)
    1260:	02012623          	sw	zero,44(sp)
    1264:	02012823          	sw	zero,48(sp)
    1268:	02012a23          	sw	zero,52(sp)
    126c:	02012c23          	sw	zero,56(sp)
    1270:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1274:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1278:	ffe60693          	addi	a3,a2,-2
    127c:	00e00793          	li	a5,14
    1280:	03f10713          	addi	a4,sp,63
    1284:	04d7e263          	bltu	a5,a3,12c8 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1288:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    128c:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1290:	00058693          	mv	a3,a1
    num /= base;
    1294:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1298:	00f107b3          	add	a5,sp,a5
    129c:	00c7c783          	lbu	a5,12(a5)
    12a0:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    12a4:	fec6f2e3          	bgeu	a3,a2,1288 <neorv32_aux_itoa+0x60>
    12a8:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    12ac:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    12b0:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    12b4:	00070663          	beqz	a4,12c0 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    12b8:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    12bc:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    12c0:	04010713          	addi	a4,sp,64
    12c4:	fef714e3          	bne	a4,a5,12ac <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    12c8:	00050023          	sb	zero,0(a0)
}
    12cc:	04010113          	addi	sp,sp,64
    12d0:	00008067          	ret

000012d4 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    12d4:	c80027f3          	rdcycleh	a5
    12d8:	c0002573          	rdcycle	a0
    12dc:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    12e0:	fef59ae3          	bne	a1,a5,12d4 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    12e4:	00008067          	ret

000012e8 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    12e8:	fffc07b7          	lui	a5,0xfffc0
    12ec:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    12f0:	00008067          	ret

000012f4 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    12f4:	34011073          	csrw	mscratch,sp
    12f8:	f8010113          	addi	sp,sp,-128
    12fc:	00112223          	sw	ra,4(sp)
    1300:	340110f3          	csrrw	ra,mscratch,sp
    1304:	00112423          	sw	ra,8(sp)
    1308:	00312623          	sw	gp,12(sp)
    130c:	00412823          	sw	tp,16(sp)
    1310:	00512a23          	sw	t0,20(sp)
    1314:	00612c23          	sw	t1,24(sp)
    1318:	00712e23          	sw	t2,28(sp)
    131c:	02812023          	sw	s0,32(sp)
    1320:	02912223          	sw	s1,36(sp)
    1324:	02a12423          	sw	a0,40(sp)
    1328:	02b12623          	sw	a1,44(sp)
    132c:	02c12823          	sw	a2,48(sp)
    1330:	02d12a23          	sw	a3,52(sp)
    1334:	02e12c23          	sw	a4,56(sp)
    1338:	02f12e23          	sw	a5,60(sp)
    133c:	05012023          	sw	a6,64(sp)
    1340:	05112223          	sw	a7,68(sp)
    1344:	05212423          	sw	s2,72(sp)
    1348:	05312623          	sw	s3,76(sp)
    134c:	05412823          	sw	s4,80(sp)
    1350:	05512a23          	sw	s5,84(sp)
    1354:	05612c23          	sw	s6,88(sp)
    1358:	05712e23          	sw	s7,92(sp)
    135c:	07812023          	sw	s8,96(sp)
    1360:	07912223          	sw	s9,100(sp)
    1364:	07a12423          	sw	s10,104(sp)
    1368:	07b12623          	sw	s11,108(sp)
    136c:	07c12823          	sw	t3,112(sp)
    1370:	07d12a23          	sw	t4,116(sp)
    1374:	07e12c23          	sw	t5,120(sp)
    1378:	07f12e23          	sw	t6,124(sp)
    137c:	34202573          	csrr	a0,mcause
    1380:	01855593          	srli	a1,a0,0x18
    1384:	01f57613          	andi	a2,a0,31
    1388:	00261613          	slli	a2,a2,0x2
    138c:	00b60633          	add	a2,a2,a1
    1390:	7ffff517          	auipc	a0,0x7ffff
    1394:	d6450513          	addi	a0,a0,-668 # 800000f4 <__neorv32_rte_vector_lut>
    1398:	00a60633          	add	a2,a2,a0
    139c:	00062603          	lw	a2,0(a2)
    13a0:	000600e7          	jalr	a2
    13a4:	34202573          	csrr	a0,mcause
    13a8:	00054c63          	bltz	a0,13c0 <__neorv32_rte_core+0xcc>
    13ac:	00100593          	li	a1,1
    13b0:	00b50863          	beq	a0,a1,13c0 <__neorv32_rte_core+0xcc>
    13b4:	341025f3          	csrr	a1,mepc
    13b8:	00458513          	addi	a0,a1,4
    13bc:	34151073          	csrw	mepc,a0
    13c0:	00412083          	lw	ra,4(sp)
    13c4:	00c12183          	lw	gp,12(sp)
    13c8:	01012203          	lw	tp,16(sp)
    13cc:	01412283          	lw	t0,20(sp)
    13d0:	01812303          	lw	t1,24(sp)
    13d4:	01c12383          	lw	t2,28(sp)
    13d8:	02012403          	lw	s0,32(sp)
    13dc:	02412483          	lw	s1,36(sp)
    13e0:	02812503          	lw	a0,40(sp)
    13e4:	02c12583          	lw	a1,44(sp)
    13e8:	03012603          	lw	a2,48(sp)
    13ec:	03412683          	lw	a3,52(sp)
    13f0:	03812703          	lw	a4,56(sp)
    13f4:	03c12783          	lw	a5,60(sp)
    13f8:	04012803          	lw	a6,64(sp)
    13fc:	04412883          	lw	a7,68(sp)
    1400:	04812903          	lw	s2,72(sp)
    1404:	04c12983          	lw	s3,76(sp)
    1408:	05012a03          	lw	s4,80(sp)
    140c:	05412a83          	lw	s5,84(sp)
    1410:	05812b03          	lw	s6,88(sp)
    1414:	05c12b83          	lw	s7,92(sp)
    1418:	06012c03          	lw	s8,96(sp)
    141c:	06412c83          	lw	s9,100(sp)
    1420:	06812d03          	lw	s10,104(sp)
    1424:	06c12d83          	lw	s11,108(sp)
    1428:	07012e03          	lw	t3,112(sp)
    142c:	07412e83          	lw	t4,116(sp)
    1430:	07812f03          	lw	t5,120(sp)
    1434:	07c12f83          	lw	t6,124(sp)
    1438:	00812103          	lw	sp,8(sp)
    143c:	30200073          	mret

00001440 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    1440:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1444:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1448:	02112e23          	sw	ra,60(sp)
    144c:	02812c23          	sw	s0,56(sp)
    1450:	02912a23          	sw	s1,52(sp)
    1454:	03212823          	sw	s2,48(sp)
    1458:	03312623          	sw	s3,44(sp)
    145c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1460:	7f0000ef          	jal	1c50 <neorv32_uart_available>
    1464:	0c051463          	bnez	a0,152c <__neorv32_rte_panic+0xec>
    1468:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    146c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1470:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1474:	08078e63          	beqz	a5,1510 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1478:	7d8000ef          	jal	1c50 <neorv32_uart_available>
    147c:	0c051263          	bnez	a0,1540 <__neorv32_rte_panic+0x100>
    1480:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1484:	00b7d713          	srli	a4,a5,0xb
    1488:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    148c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1490:	04070263          	beqz	a4,14d4 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1494:	7bc000ef          	jal	1c50 <neorv32_uart_available>
    1498:	0a051e63          	bnez	a0,1554 <__neorv32_rte_panic+0x114>
    149c:	34202973          	csrr	s2,mcause
  switch (cause) {
    14a0:	00b00793          	li	a5,11
    14a4:	0527fa63          	bgeu	a5,s2,14f8 <__neorv32_rte_panic+0xb8>
    14a8:	800007b7          	lui	a5,0x80000
    14ac:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    14b0:	00f907b3          	add	a5,s2,a5
    14b4:	01c00713          	li	a4,28
    14b8:	0af76863          	bltu	a4,a5,1568 <__neorv32_rte_panic+0x128>
    14bc:	00002737          	lui	a4,0x2
    14c0:	00279793          	slli	a5,a5,0x2
    14c4:	72070713          	addi	a4,a4,1824 # 2720 <vww_weights+0x80>
    14c8:	00e787b3          	add	a5,a5,a4
    14cc:	0007a783          	lw	a5,0(a5)
    14d0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14d4:	77c000ef          	jal	1c50 <neorv32_uart_available>
    14d8:	fc0502e3          	beqz	a0,149c <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    14dc:	000025b7          	lui	a1,0x2
    14e0:	35c58593          	addi	a1,a1,860 # 235c <__fini_array_end+0x174>
    14e4:	fff50537          	lui	a0,0xfff50
    14e8:	045000ef          	jal	1d2c <neorv32_uart_puts>
    14ec:	34202973          	csrr	s2,mcause
  switch (cause) {
    14f0:	00b00793          	li	a5,11
    14f4:	fb27eae3          	bltu	a5,s2,14a8 <__neorv32_rte_panic+0x68>
    14f8:	00002737          	lui	a4,0x2
    14fc:	79470713          	addi	a4,a4,1940 # 2794 <vww_weights+0xf4>
    1500:	00291793          	slli	a5,s2,0x2
    1504:	00e787b3          	add	a5,a5,a4
    1508:	0007a783          	lw	a5,0(a5)
    150c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1510:	740000ef          	jal	1c50 <neorv32_uart_available>
    1514:	f60506e3          	beqz	a0,1480 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1518:	000025b7          	lui	a1,0x2
    151c:	35058593          	addi	a1,a1,848 # 2350 <__fini_array_end+0x168>
    1520:	fff50537          	lui	a0,0xfff50
    1524:	009000ef          	jal	1d2c <neorv32_uart_puts>
    1528:	f59ff06f          	j	1480 <__neorv32_rte_panic+0x40>
    152c:	000025b7          	lui	a1,0x2
    1530:	32c58593          	addi	a1,a1,812 # 232c <__fini_array_end+0x144>
    1534:	fff50537          	lui	a0,0xfff50
    1538:	7f4000ef          	jal	1d2c <neorv32_uart_puts>
    153c:	f2dff06f          	j	1468 <__neorv32_rte_panic+0x28>
    1540:	000025b7          	lui	a1,0x2
    1544:	34858593          	addi	a1,a1,840 # 2348 <__fini_array_end+0x160>
    1548:	fff50537          	lui	a0,0xfff50
    154c:	7e0000ef          	jal	1d2c <neorv32_uart_puts>
    1550:	f31ff06f          	j	1480 <__neorv32_rte_panic+0x40>
    1554:	000025b7          	lui	a1,0x2
    1558:	35858593          	addi	a1,a1,856 # 2358 <__fini_array_end+0x170>
    155c:	fff50537          	lui	a0,0xfff50
    1560:	7cc000ef          	jal	1d2c <neorv32_uart_puts>
    1564:	f39ff06f          	j	149c <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1568:	fff50537          	lui	a0,0xfff50
    156c:	6e4000ef          	jal	1c50 <neorv32_uart_available>
    1570:	62051a63          	bnez	a0,1ba4 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    1574:	00002437          	lui	s0,0x2
    1578:	63c40413          	addi	s0,s0,1596 # 263c <__fini_array_end+0x454>
    157c:	00042583          	lw	a1,0(s0)
    1580:	00442603          	lw	a2,4(s0)
    1584:	00842683          	lw	a3,8(s0)
    1588:	00c42703          	lw	a4,12(s0)
    158c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1590:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1594:	00b12623          	sw	a1,12(sp)
    1598:	00c12823          	sw	a2,16(sp)
    159c:	00d12a23          	sw	a3,20(sp)
    15a0:	00e12c23          	sw	a4,24(sp)
    15a4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a8:	6a8000ef          	jal	1c50 <neorv32_uart_available>
    15ac:	50051a63          	bnez	a0,1ac0 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15b0:	00100993          	li	s3,1
    15b4:	0480006f          	j	15fc <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15b8:	fff50537          	lui	a0,0xfff50
    15bc:	00002437          	lui	s0,0x2
    15c0:	690000ef          	jal	1c50 <neorv32_uart_available>
    15c4:	63c40413          	addi	s0,s0,1596 # 263c <__fini_array_end+0x454>
    15c8:	fe0504e3          	beqz	a0,15b0 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    15cc:	000025b7          	lui	a1,0x2
    15d0:	39058593          	addi	a1,a1,912 # 2390 <__fini_array_end+0x1a8>
    15d4:	fff50537          	lui	a0,0xfff50
    15d8:	754000ef          	jal	1d2c <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15dc:	00100993          	li	s3,1
    15e0:	01c0006f          	j	15fc <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e4:	fff50537          	lui	a0,0xfff50
    15e8:	668000ef          	jal	1c50 <neorv32_uart_available>
    15ec:	5e051063          	bnez	a0,1bcc <__neorv32_rte_panic_halt+0x4a8>
    15f0:	00002437          	lui	s0,0x2
    15f4:	63c40413          	addi	s0,s0,1596 # 263c <__fini_array_end+0x454>
  uint32_t fatal = 0;
    15f8:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15fc:	fff50537          	lui	a0,0xfff50
    1600:	650000ef          	jal	1c50 <neorv32_uart_available>
    1604:	56051263          	bnez	a0,1b68 <__neorv32_rte_panic_halt+0x444>
    1608:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    160c:	00042583          	lw	a1,0(s0)
    1610:	00442603          	lw	a2,4(s0)
    1614:	00842683          	lw	a3,8(s0)
    1618:	00c42703          	lw	a4,12(s0)
    161c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1620:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1624:	00b12623          	sw	a1,12(sp)
    1628:	00c12823          	sw	a2,16(sp)
    162c:	00d12a23          	sw	a3,20(sp)
    1630:	00e12c23          	sw	a4,24(sp)
    1634:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1638:	618000ef          	jal	1c50 <neorv32_uart_available>
    163c:	4e051063          	bnez	a0,1b1c <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1640:	fff50537          	lui	a0,0xfff50
    1644:	60c000ef          	jal	1c50 <neorv32_uart_available>
    1648:	4c051063          	bnez	a0,1b08 <__neorv32_rte_panic_halt+0x3e4>
    164c:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1650:	00042583          	lw	a1,0(s0)
    1654:	00442603          	lw	a2,4(s0)
    1658:	00842683          	lw	a3,8(s0)
    165c:	00c42703          	lw	a4,12(s0)
    1660:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1664:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1668:	00b12623          	sw	a1,12(sp)
    166c:	00c12823          	sw	a2,16(sp)
    1670:	00d12a23          	sw	a3,20(sp)
    1674:	00e12c23          	sw	a4,24(sp)
    1678:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    167c:	5d4000ef          	jal	1c50 <neorv32_uart_available>
    1680:	02051c63          	bnez	a0,16b8 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1684:	06094c63          	bltz	s2,16fc <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1688:	08099863          	bnez	s3,1718 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    168c:	fff50537          	lui	a0,0xfff50
    1690:	5c0000ef          	jal	1c50 <neorv32_uart_available>
    1694:	0a051263          	bnez	a0,1738 <__neorv32_rte_panic_halt+0x14>
}
    1698:	03c12083          	lw	ra,60(sp)
    169c:	03812403          	lw	s0,56(sp)
    16a0:	03412483          	lw	s1,52(sp)
    16a4:	03012903          	lw	s2,48(sp)
    16a8:	02c12983          	lw	s3,44(sp)
    16ac:	02812a03          	lw	s4,40(sp)
    16b0:	04010113          	addi	sp,sp,64
    16b4:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    16b8:	03000593          	li	a1,48
    16bc:	fff50537          	lui	a0,0xfff50
    16c0:	658000ef          	jal	1d18 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    16c4:	07800593          	li	a1,120
    16c8:	fff50537          	lui	a0,0xfff50
    16cc:	64c000ef          	jal	1d18 <neorv32_uart_putc>
    16d0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    16d4:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16d8:	0084d7b3          	srl	a5,s1,s0
    16dc:	00f7f793          	andi	a5,a5,15
    16e0:	00f107b3          	add	a5,sp,a5
    16e4:	00c7c583          	lbu	a1,12(a5)
    16e8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    16ec:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    16f0:	628000ef          	jal	1d18 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    16f4:	ff4412e3          	bne	s0,s4,16d8 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    16f8:	f80958e3          	bgez	s2,1688 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	550000ef          	jal	1c50 <neorv32_uart_available>
    1704:	48051663          	bnez	a0,1b90 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1708:	00100793          	li	a5,1
    170c:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1710:	3047b073          	csrc	mie,a5
  if (fatal) {
    1714:	f6098ce3          	beqz	s3,168c <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1718:	fff50537          	lui	a0,0xfff50
    171c:	534000ef          	jal	1c50 <neorv32_uart_available>
    1720:	44051e63          	bnez	a0,1b7c <__neorv32_rte_panic_halt+0x458>

00001724 <__neorv32_rte_panic_halt>:
    asm volatile (
    1724:	10500073          	wfi
    1728:	ffdff06f          	j	1724 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    172c:	fff50537          	lui	a0,0xfff50
    1730:	520000ef          	jal	1c50 <neorv32_uart_available>
    1734:	f60502e3          	beqz	a0,1698 <__neorv32_rte_panic+0x258>
}
    1738:	03812403          	lw	s0,56(sp)
    173c:	03c12083          	lw	ra,60(sp)
    1740:	03412483          	lw	s1,52(sp)
    1744:	03012903          	lw	s2,48(sp)
    1748:	02c12983          	lw	s3,44(sp)
    174c:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1750:	000025b7          	lui	a1,0x2
    1754:	62058593          	addi	a1,a1,1568 # 2620 <__fini_array_end+0x438>
    1758:	fff50537          	lui	a0,0xfff50
}
    175c:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1760:	5cc0006f          	j	1d2c <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1764:	fff50537          	lui	a0,0xfff50
    1768:	4e8000ef          	jal	1c50 <neorv32_uart_available>
    176c:	44051663          	bnez	a0,1bb8 <__neorv32_rte_panic_halt+0x494>
    1770:	00002437          	lui	s0,0x2
    1774:	63c40413          	addi	s0,s0,1596 # 263c <__fini_array_end+0x454>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1778:	00090993          	mv	s3,s2
    177c:	e81ff06f          	j	15fc <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1780:	fff50537          	lui	a0,0xfff50
    1784:	4cc000ef          	jal	1c50 <neorv32_uart_available>
    1788:	e60504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    178c:	000025b7          	lui	a1,0x2
    1790:	3f458593          	addi	a1,a1,1012 # 23f4 <__fini_array_end+0x20c>
    1794:	fff50537          	lui	a0,0xfff50
    1798:	594000ef          	jal	1d2c <neorv32_uart_puts>
    179c:	e55ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a0:	fff50537          	lui	a0,0xfff50
    17a4:	4ac000ef          	jal	1c50 <neorv32_uart_available>
    17a8:	e40504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17ac:	000025b7          	lui	a1,0x2
    17b0:	3c858593          	addi	a1,a1,968 # 23c8 <__fini_array_end+0x1e0>
    17b4:	fff50537          	lui	a0,0xfff50
    17b8:	574000ef          	jal	1d2c <neorv32_uart_puts>
    17bc:	e35ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c0:	fff50537          	lui	a0,0xfff50
    17c4:	48c000ef          	jal	1c50 <neorv32_uart_available>
    17c8:	e20504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17cc:	000025b7          	lui	a1,0x2
    17d0:	3e058593          	addi	a1,a1,992 # 23e0 <__fini_array_end+0x1f8>
    17d4:	fff50537          	lui	a0,0xfff50
    17d8:	554000ef          	jal	1d2c <neorv32_uart_puts>
    17dc:	e15ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e0:	fff50537          	lui	a0,0xfff50
    17e4:	46c000ef          	jal	1c50 <neorv32_uart_available>
    17e8:	e00504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17ec:	000025b7          	lui	a1,0x2
    17f0:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x1c8>
    17f4:	fff50537          	lui	a0,0xfff50
    17f8:	534000ef          	jal	1d2c <neorv32_uart_puts>
    17fc:	df5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1800:	fff50537          	lui	a0,0xfff50
    1804:	44c000ef          	jal	1c50 <neorv32_uart_available>
    1808:	de0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    180c:	000025b7          	lui	a1,0x2
    1810:	42458593          	addi	a1,a1,1060 # 2424 <__fini_array_end+0x23c>
    1814:	fff50537          	lui	a0,0xfff50
    1818:	514000ef          	jal	1d2c <neorv32_uart_puts>
    181c:	dd5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1820:	fff50537          	lui	a0,0xfff50
    1824:	42c000ef          	jal	1c50 <neorv32_uart_available>
    1828:	dc0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    182c:	000025b7          	lui	a1,0x2
    1830:	44458593          	addi	a1,a1,1092 # 2444 <__fini_array_end+0x25c>
    1834:	fff50537          	lui	a0,0xfff50
    1838:	4f4000ef          	jal	1d2c <neorv32_uart_puts>
    183c:	db5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1840:	fff50537          	lui	a0,0xfff50
    1844:	40c000ef          	jal	1c50 <neorv32_uart_available>
    1848:	da0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    184c:	000025b7          	lui	a1,0x2
    1850:	41058593          	addi	a1,a1,1040 # 2410 <__fini_array_end+0x228>
    1854:	fff50537          	lui	a0,0xfff50
    1858:	4d4000ef          	jal	1d2c <neorv32_uart_puts>
    185c:	d95ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1860:	fff50537          	lui	a0,0xfff50
    1864:	3ec000ef          	jal	1c50 <neorv32_uart_available>
    1868:	d80504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    186c:	000025b7          	lui	a1,0x2
    1870:	49058593          	addi	a1,a1,1168 # 2490 <__fini_array_end+0x2a8>
    1874:	fff50537          	lui	a0,0xfff50
    1878:	4b4000ef          	jal	1d2c <neorv32_uart_puts>
    187c:	d75ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1880:	fff50537          	lui	a0,0xfff50
    1884:	3cc000ef          	jal	1c50 <neorv32_uart_available>
    1888:	d60504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    188c:	000025b7          	lui	a1,0x2
    1890:	47c58593          	addi	a1,a1,1148 # 247c <__fini_array_end+0x294>
    1894:	fff50537          	lui	a0,0xfff50
    1898:	494000ef          	jal	1d2c <neorv32_uart_puts>
    189c:	d55ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a0:	fff50537          	lui	a0,0xfff50
    18a4:	3ac000ef          	jal	1c50 <neorv32_uart_available>
    18a8:	d40504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18ac:	000025b7          	lui	a1,0x2
    18b0:	5a458593          	addi	a1,a1,1444 # 25a4 <__fini_array_end+0x3bc>
    18b4:	fff50537          	lui	a0,0xfff50
    18b8:	474000ef          	jal	1d2c <neorv32_uart_puts>
    18bc:	d35ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c0:	fff50537          	lui	a0,0xfff50
    18c4:	38c000ef          	jal	1c50 <neorv32_uart_available>
    18c8:	d20504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18cc:	000025b7          	lui	a1,0x2
    18d0:	4cc58593          	addi	a1,a1,1228 # 24cc <__fini_array_end+0x2e4>
    18d4:	fff50537          	lui	a0,0xfff50
    18d8:	454000ef          	jal	1d2c <neorv32_uart_puts>
    18dc:	d15ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e0:	fff50537          	lui	a0,0xfff50
    18e4:	36c000ef          	jal	1c50 <neorv32_uart_available>
    18e8:	d00504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18ec:	000025b7          	lui	a1,0x2
    18f0:	59458593          	addi	a1,a1,1428 # 2594 <__fini_array_end+0x3ac>
    18f4:	fff50537          	lui	a0,0xfff50
    18f8:	434000ef          	jal	1d2c <neorv32_uart_puts>
    18fc:	cf5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1900:	fff50537          	lui	a0,0xfff50
    1904:	34c000ef          	jal	1c50 <neorv32_uart_available>
    1908:	ce0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    190c:	000025b7          	lui	a1,0x2
    1910:	4bc58593          	addi	a1,a1,1212 # 24bc <__fini_array_end+0x2d4>
    1914:	fff50537          	lui	a0,0xfff50
    1918:	414000ef          	jal	1d2c <neorv32_uart_puts>
    191c:	cd5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1920:	fff50537          	lui	a0,0xfff50
    1924:	32c000ef          	jal	1c50 <neorv32_uart_available>
    1928:	cc0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    192c:	000025b7          	lui	a1,0x2
    1930:	4a858593          	addi	a1,a1,1192 # 24a8 <__fini_array_end+0x2c0>
    1934:	fff50537          	lui	a0,0xfff50
    1938:	3f4000ef          	jal	1d2c <neorv32_uart_puts>
    193c:	cb5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1940:	fff50537          	lui	a0,0xfff50
    1944:	30c000ef          	jal	1c50 <neorv32_uart_available>
    1948:	ca0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    194c:	000025b7          	lui	a1,0x2
    1950:	58058593          	addi	a1,a1,1408 # 2580 <__fini_array_end+0x398>
    1954:	fff50537          	lui	a0,0xfff50
    1958:	3d4000ef          	jal	1d2c <neorv32_uart_puts>
    195c:	c95ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1960:	fff50537          	lui	a0,0xfff50
    1964:	2ec000ef          	jal	1c50 <neorv32_uart_available>
    1968:	c80504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    196c:	000025b7          	lui	a1,0x2
    1970:	57058593          	addi	a1,a1,1392 # 2570 <__fini_array_end+0x388>
    1974:	fff50537          	lui	a0,0xfff50
    1978:	3b4000ef          	jal	1d2c <neorv32_uart_puts>
    197c:	c75ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1980:	fff50537          	lui	a0,0xfff50
    1984:	2cc000ef          	jal	1c50 <neorv32_uart_available>
    1988:	c60504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    198c:	000025b7          	lui	a1,0x2
    1990:	56058593          	addi	a1,a1,1376 # 2560 <__fini_array_end+0x378>
    1994:	fff50537          	lui	a0,0xfff50
    1998:	394000ef          	jal	1d2c <neorv32_uart_puts>
    199c:	c55ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19a0:	fff50537          	lui	a0,0xfff50
    19a4:	2ac000ef          	jal	1c50 <neorv32_uart_available>
    19a8:	c40504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19ac:	000025b7          	lui	a1,0x2
    19b0:	55058593          	addi	a1,a1,1360 # 2550 <__fini_array_end+0x368>
    19b4:	fff50537          	lui	a0,0xfff50
    19b8:	374000ef          	jal	1d2c <neorv32_uart_puts>
    19bc:	c35ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c0:	fff50537          	lui	a0,0xfff50
    19c4:	28c000ef          	jal	1c50 <neorv32_uart_available>
    19c8:	c20504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19cc:	000025b7          	lui	a1,0x2
    19d0:	54058593          	addi	a1,a1,1344 # 2540 <__fini_array_end+0x358>
    19d4:	fff50537          	lui	a0,0xfff50
    19d8:	354000ef          	jal	1d2c <neorv32_uart_puts>
    19dc:	c15ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19e0:	fff50537          	lui	a0,0xfff50
    19e4:	26c000ef          	jal	1c50 <neorv32_uart_available>
    19e8:	c00504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19ec:	000025b7          	lui	a1,0x2
    19f0:	53058593          	addi	a1,a1,1328 # 2530 <__fini_array_end+0x348>
    19f4:	fff50537          	lui	a0,0xfff50
    19f8:	334000ef          	jal	1d2c <neorv32_uart_puts>
    19fc:	bf5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a00:	fff50537          	lui	a0,0xfff50
    1a04:	24c000ef          	jal	1c50 <neorv32_uart_available>
    1a08:	be0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a0c:	000025b7          	lui	a1,0x2
    1a10:	52058593          	addi	a1,a1,1312 # 2520 <__fini_array_end+0x338>
    1a14:	fff50537          	lui	a0,0xfff50
    1a18:	314000ef          	jal	1d2c <neorv32_uart_puts>
    1a1c:	bd5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a20:	fff50537          	lui	a0,0xfff50
    1a24:	22c000ef          	jal	1c50 <neorv32_uart_available>
    1a28:	bc0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a2c:	000025b7          	lui	a1,0x2
    1a30:	51058593          	addi	a1,a1,1296 # 2510 <__fini_array_end+0x328>
    1a34:	fff50537          	lui	a0,0xfff50
    1a38:	2f4000ef          	jal	1d2c <neorv32_uart_puts>
    1a3c:	bb5ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a40:	fff50537          	lui	a0,0xfff50
    1a44:	20c000ef          	jal	1c50 <neorv32_uart_available>
    1a48:	ba0504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a4c:	000025b7          	lui	a1,0x2
    1a50:	4fc58593          	addi	a1,a1,1276 # 24fc <__fini_array_end+0x314>
    1a54:	fff50537          	lui	a0,0xfff50
    1a58:	2d4000ef          	jal	1d2c <neorv32_uart_puts>
    1a5c:	b95ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a60:	fff50537          	lui	a0,0xfff50
    1a64:	1ec000ef          	jal	1c50 <neorv32_uart_available>
    1a68:	b80504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a6c:	000025b7          	lui	a1,0x2
    1a70:	4ec58593          	addi	a1,a1,1260 # 24ec <__fini_array_end+0x304>
    1a74:	fff50537          	lui	a0,0xfff50
    1a78:	2b4000ef          	jal	1d2c <neorv32_uart_puts>
    1a7c:	b75ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a80:	fff50537          	lui	a0,0xfff50
    1a84:	1cc000ef          	jal	1c50 <neorv32_uart_available>
    1a88:	b60504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a8c:	000025b7          	lui	a1,0x2
    1a90:	4dc58593          	addi	a1,a1,1244 # 24dc <__fini_array_end+0x2f4>
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	294000ef          	jal	1d2c <neorv32_uart_puts>
    1a9c:	b55ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1aa0:	fff50537          	lui	a0,0xfff50
    1aa4:	1ac000ef          	jal	1c50 <neorv32_uart_available>
    1aa8:	b40504e3          	beqz	a0,15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aac:	000025b7          	lui	a1,0x2
    1ab0:	46458593          	addi	a1,a1,1124 # 2464 <__fini_array_end+0x27c>
    1ab4:	fff50537          	lui	a0,0xfff50
    1ab8:	274000ef          	jal	1d2c <neorv32_uart_puts>
    1abc:	b35ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1ac0:	03000593          	li	a1,48
    1ac4:	fff50537          	lui	a0,0xfff50
    1ac8:	250000ef          	jal	1d18 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1acc:	07800593          	li	a1,120
    1ad0:	fff50537          	lui	a0,0xfff50
    1ad4:	244000ef          	jal	1d18 <neorv32_uart_putc>
    1ad8:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1adc:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1ae0:	009957b3          	srl	a5,s2,s1
    1ae4:	00f7f793          	andi	a5,a5,15
    1ae8:	00f107b3          	add	a5,sp,a5
    1aec:	00c7c583          	lbu	a1,12(a5)
    1af0:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1af4:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1af8:	220000ef          	jal	1d18 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1afc:	ff3492e3          	bne	s1,s3,1ae0 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b00:	00100993          	li	s3,1
    1b04:	af9ff06f          	j	15fc <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b08:	000025b7          	lui	a1,0x2
    1b0c:	5d058593          	addi	a1,a1,1488 # 25d0 <__fini_array_end+0x3e8>
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	218000ef          	jal	1d2c <neorv32_uart_puts>
    1b18:	b35ff06f          	j	164c <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1b1c:	03000593          	li	a1,48
    1b20:	fff50537          	lui	a0,0xfff50
    1b24:	03512223          	sw	s5,36(sp)
    1b28:	1f0000ef          	jal	1d18 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1b2c:	07800593          	li	a1,120
    1b30:	fff50537          	lui	a0,0xfff50
    1b34:	1e4000ef          	jal	1d18 <neorv32_uart_putc>
    1b38:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1b3c:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b40:	009a57b3          	srl	a5,s4,s1
    1b44:	00f7f793          	andi	a5,a5,15
    1b48:	00f107b3          	add	a5,sp,a5
    1b4c:	00c7c583          	lbu	a1,12(a5)
    1b50:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1b54:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1b58:	1c0000ef          	jal	1d18 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1b5c:	ff5492e3          	bne	s1,s5,1b40 <__neorv32_rte_panic_halt+0x41c>
    1b60:	02412a83          	lw	s5,36(sp)
    1b64:	addff06f          	j	1640 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b68:	000025b7          	lui	a1,0x2
    1b6c:	5c858593          	addi	a1,a1,1480 # 25c8 <__fini_array_end+0x3e0>
    1b70:	fff50537          	lui	a0,0xfff50
    1b74:	1b8000ef          	jal	1d2c <neorv32_uart_puts>
    1b78:	a91ff06f          	j	1608 <__neorv32_rte_panic+0x1c8>
    1b7c:	000025b7          	lui	a1,0x2
    1b80:	5f058593          	addi	a1,a1,1520 # 25f0 <__fini_array_end+0x408>
    1b84:	fff50537          	lui	a0,0xfff50
    1b88:	1a4000ef          	jal	1d2c <neorv32_uart_puts>
    1b8c:	b99ff06f          	j	1724 <__neorv32_rte_panic_halt>
    1b90:	000025b7          	lui	a1,0x2
    1b94:	5d858593          	addi	a1,a1,1496 # 25d8 <__fini_array_end+0x3f0>
    1b98:	fff50537          	lui	a0,0xfff50
    1b9c:	190000ef          	jal	1d2c <neorv32_uart_puts>
    1ba0:	b69ff06f          	j	1708 <__neorv32_rte_panic+0x2c8>
    1ba4:	000025b7          	lui	a1,0x2
    1ba8:	5b458593          	addi	a1,a1,1460 # 25b4 <__fini_array_end+0x3cc>
    1bac:	fff50537          	lui	a0,0xfff50
    1bb0:	17c000ef          	jal	1d2c <neorv32_uart_puts>
    1bb4:	9c1ff06f          	j	1574 <__neorv32_rte_panic+0x134>
    1bb8:	000025b7          	lui	a1,0x2
    1bbc:	36058593          	addi	a1,a1,864 # 2360 <__fini_array_end+0x178>
    1bc0:	fff50537          	lui	a0,0xfff50
    1bc4:	168000ef          	jal	1d2c <neorv32_uart_puts>
    1bc8:	ba9ff06f          	j	1770 <__neorv32_rte_panic_halt+0x4c>
    1bcc:	000025b7          	lui	a1,0x2
    1bd0:	37c58593          	addi	a1,a1,892 # 237c <__fini_array_end+0x194>
    1bd4:	fff50537          	lui	a0,0xfff50
    1bd8:	154000ef          	jal	1d2c <neorv32_uart_puts>
    1bdc:	a15ff06f          	j	15f0 <__neorv32_rte_panic+0x1b0>

00001be0 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1be0:	000027b7          	lui	a5,0x2
    1be4:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0xdc>
    1be8:	30079073          	csrw	mstatus,a5
    1bec:	00000793          	li	a5,0
    1bf0:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1bf4:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1bf8:	04079063          	bnez	a5,1c38 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1bfc:	000015b7          	lui	a1,0x1
    1c00:	80000637          	lui	a2,0x80000
    1c04:	44058593          	addi	a1,a1,1088 # 1440 <__neorv32_rte_panic>
    1c08:	0f460613          	addi	a2,a2,244 # 800000f4 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1c0c:	00000713          	li	a4,0
    1c10:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c14:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c18:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c1c:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c20:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1c24:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1c28:	00f607b3          	add	a5,a2,a5
    1c2c:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1c30:	00170713          	addi	a4,a4,1
    1c34:	fea710e3          	bne	a4,a0,1c14 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1c38:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1c3c:	000017b7          	lui	a5,0x1
    1c40:	2f478793          	addi	a5,a5,756 # 12f4 <__neorv32_rte_core>
    1c44:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c48:	30579073          	csrw	mtvec,a5
}
    1c4c:	00008067          	ret

00001c50 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1c50:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1c54:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1c58:	02e50463          	beq	a0,a4,1c80 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1c5c:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1c60:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1c64:	00e78463          	beq	a5,a4,1c6c <neorv32_uart_available+0x1c>
  }
}
    1c68:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1c6c:	fffe07b7          	lui	a5,0xfffe0
    1c70:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1c74:	020007b7          	lui	a5,0x2000
    1c78:	00f57533          	and	a0,a0,a5
}
    1c7c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1c80:	fffe07b7          	lui	a5,0xfffe0
    1c84:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1c88:	000207b7          	lui	a5,0x20
    1c8c:	00f57533          	and	a0,a0,a5
    1c90:	00008067          	ret

00001c94 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1c94:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1c98:	fffe07b7          	lui	a5,0xfffe0
    1c9c:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1ca0:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1ca4:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1ca8:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1cac:	3ff00593          	li	a1,1023
    1cb0:	00f5ea63          	bltu	a1,a5,1cc4 <neorv32_uart_setup+0x30>
    1cb4:	0300006f          	j	1ce4 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1cb8:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1cbc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1cc0:	00f5fe63          	bgeu	a1,a5,1cdc <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1cc4:	ffe68713          	addi	a4,a3,-2
    1cc8:	ffd77713          	andi	a4,a4,-3
    1ccc:	fe0706e3          	beqz	a4,1cb8 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1cd0:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1cd4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1cd8:	fef5e6e3          	bltu	a1,a5,1cc4 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1cdc:	00369693          	slli	a3,a3,0x3
    1ce0:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1ce4:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1ce8:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1cec:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1cf0:	3ff7f793          	andi	a5,a5,1023
    1cf4:	00d66633          	or	a2,a2,a3
    1cf8:	00679793          	slli	a5,a5,0x6
    1cfc:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d00:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1d04:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1d08:	00d50463          	beq	a0,a3,1d10 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1d0c:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1d10:	00e52023          	sw	a4,0(a0)
}
    1d14:	00008067          	ret

00001d18 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d18:	00052783          	lw	a5,0(a0)
    1d1c:	00c79713          	slli	a4,a5,0xc
    1d20:	fe075ce3          	bgez	a4,1d18 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d24:	00b52223          	sw	a1,4(a0)
}
    1d28:	00008067          	ret

00001d2c <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1d2c:	0005c683          	lbu	a3,0(a1)
    1d30:	02068863          	beqz	a3,1d60 <neorv32_uart_puts+0x34>
    1d34:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d38:	00d00813          	li	a6,13
    if (c == '\n') {
    1d3c:	00a00593          	li	a1,10
    1d40:	02b68263          	beq	a3,a1,1d64 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d44:	00052783          	lw	a5,0(a0)
    1d48:	00c79713          	slli	a4,a5,0xc
    1d4c:	fe075ce3          	bgez	a4,1d44 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d50:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1d54:	00064683          	lbu	a3,0(a2)
    1d58:	00160613          	addi	a2,a2,1
    1d5c:	fe0692e3          	bnez	a3,1d40 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1d60:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d64:	00052783          	lw	a5,0(a0)
    1d68:	00c79713          	slli	a4,a5,0xc
    1d6c:	fe075ce3          	bgez	a4,1d64 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d70:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d74:	fd1ff06f          	j	1d44 <neorv32_uart_puts+0x18>

00001d78 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1d78:	fa010113          	addi	sp,sp,-96
    1d7c:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1d80:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1d84:	00012e23          	sw	zero,28(sp)
    1d88:	02012023          	sw	zero,32(sp)
    1d8c:	02012223          	sw	zero,36(sp)
    1d90:	02012423          	sw	zero,40(sp)
    1d94:	02012623          	sw	zero,44(sp)
    1d98:	02012823          	sw	zero,48(sp)
    1d9c:	02012a23          	sw	zero,52(sp)
    1da0:	02012c23          	sw	zero,56(sp)
    1da4:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1da8:	0a070e63          	beqz	a4,1e64 <neorv32_uart_vprintf+0xec>
    1dac:	05212823          	sw	s2,80(sp)
    1db0:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1db4:	00003937          	lui	s2,0x3
      switch (c) {
    1db8:	000029b7          	lui	s3,0x2
    1dbc:	04812c23          	sw	s0,88(sp)
    1dc0:	04912a23          	sw	s1,84(sp)
    1dc4:	05412423          	sw	s4,72(sp)
    1dc8:	00060813          	mv	a6,a2
    1dcc:	05512223          	sw	s5,68(sp)
    1dd0:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1dd4:	81d90913          	addi	s2,s2,-2019 # 281d <_ctype_+0x1>
      switch (c) {
    1dd8:	7c498993          	addi	s3,s3,1988 # 27c4 <vww_weights+0x124>
  while ((c = *format++)) {
    1ddc:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1de0:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1de4:	00a00a13          	li	s4,10
    if (c == '%') {
    1de8:	0c971063          	bne	a4,s1,1ea8 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1dec:	0015c783          	lbu	a5,1(a1)
    1df0:	00100693          	li	a3,1
    1df4:	00258a93          	addi	s5,a1,2
    1df8:	01278733          	add	a4,a5,s2
    1dfc:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1e00:	00377713          	andi	a4,a4,3
    1e04:	0cd70063          	beq	a4,a3,1ec4 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1e08:	02978063          	beq	a5,s1,1e28 <neorv32_uart_vprintf+0xb0>
    1e0c:	f9d78713          	addi	a4,a5,-99
    1e10:	01500693          	li	a3,21
    1e14:	04e6ee63          	bltu	a3,a4,1e70 <neorv32_uart_vprintf+0xf8>
    1e18:	00271713          	slli	a4,a4,0x2
    1e1c:	01370733          	add	a4,a4,s3
    1e20:	00072703          	lw	a4,0(a4)
    1e24:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e28:	00042783          	lw	a5,0(s0)
    1e2c:	00c79713          	slli	a4,a5,0xc
    1e30:	fe075ce3          	bgez	a4,1e28 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e34:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1e38:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e3c:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1e40:	0005c703          	lbu	a4,0(a1)
    1e44:	00158613          	addi	a2,a1,1
    1e48:	fa0710e3          	bnez	a4,1de8 <neorv32_uart_vprintf+0x70>
    1e4c:	05812403          	lw	s0,88(sp)
    1e50:	05412483          	lw	s1,84(sp)
    1e54:	05012903          	lw	s2,80(sp)
    1e58:	04c12983          	lw	s3,76(sp)
    1e5c:	04812a03          	lw	s4,72(sp)
    1e60:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1e64:	05c12083          	lw	ra,92(sp)
    1e68:	06010113          	addi	sp,sp,96
    1e6c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e70:	00042703          	lw	a4,0(s0)
    1e74:	00c71693          	slli	a3,a4,0xc
    1e78:	fe06dce3          	bgez	a3,1e70 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e7c:	02500713          	li	a4,37
    1e80:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e84:	00042703          	lw	a4,0(s0)
    1e88:	00c71693          	slli	a3,a4,0xc
    1e8c:	fe06dce3          	bgez	a3,1e84 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e90:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e94:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1e98:	0005c703          	lbu	a4,0(a1)
    1e9c:	00158613          	addi	a2,a1,1
    1ea0:	fa0706e3          	beqz	a4,1e4c <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1ea4:	f49704e3          	beq	a4,s1,1dec <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1ea8:	25470263          	beq	a4,s4,20ec <__neorv32_ram_size+0xec>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1eac:	00042783          	lw	a5,0(s0)
    1eb0:	00c79693          	slli	a3,a5,0xc
    1eb4:	fe06dce3          	bgez	a3,1eac <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1eb8:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1ebc:	00060593          	mv	a1,a2
    1ec0:	fd9ff06f          	j	1e98 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1ec4:	02078793          	addi	a5,a5,32
      switch (c) {
    1ec8:	0ff7f793          	zext.b	a5,a5
    1ecc:	f3dff06f          	j	1e08 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1ed0:	00082583          	lw	a1,0(a6)
    1ed4:	00480893          	addi	a7,a6,4
    1ed8:	01000613          	li	a2,16
    1edc:	01c10513          	addi	a0,sp,28
    1ee0:	01112623          	sw	a7,12(sp)
    1ee4:	b44ff0ef          	jal	1228 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1ee8:	01c10513          	addi	a0,sp,28
    1eec:	270000ef          	jal	215c <strlen>
          while (i--) { // add leading zeros
    1ef0:	00800793          	li	a5,8
    1ef4:	00c12883          	lw	a7,12(sp)
    1ef8:	02f50663          	beq	a0,a5,1f24 <neorv32_uart_vprintf+0x1ac>
    1efc:	00700693          	li	a3,7
    1f00:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f04:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1f08:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f0c:	00042783          	lw	a5,0(s0)
    1f10:	00c79713          	slli	a4,a5,0xc
    1f14:	fe075ce3          	bgez	a4,1f0c <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f18:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1f1c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1f20:	fec696e3          	bne	a3,a2,1f0c <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1f24:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f28:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f2c:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1f30:	f60684e3          	beqz	a3,1e98 <neorv32_uart_vprintf+0x120>
    1f34:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1f38:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f3c:	00d00513          	li	a0,13
    if (c == '\n') {
    1f40:	02b68663          	beq	a3,a1,1f6c <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f44:	00042783          	lw	a5,0(s0)
    1f48:	00c79713          	slli	a4,a5,0xc
    1f4c:	fe075ce3          	bgez	a4,1f44 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1f50:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f54:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f58:	fff64683          	lbu	a3,-1(a2)
    1f5c:	fe0692e3          	bnez	a3,1f40 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1f60:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1f64:	000a8593          	mv	a1,s5
    1f68:	f31ff06f          	j	1e98 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f6c:	00042783          	lw	a5,0(s0)
    1f70:	00c79713          	slli	a4,a5,0xc
    1f74:	fe075ce3          	bgez	a4,1f6c <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f78:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f7c:	fc9ff06f          	j	1f44 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1f80:	00082583          	lw	a1,0(a6)
    1f84:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1f88:	1605ce63          	bltz	a1,2104 <__neorv32_ram_size+0x104>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1f8c:	00a00613          	li	a2,10
    1f90:	01c10513          	addi	a0,sp,28
    1f94:	01112623          	sw	a7,12(sp)
    1f98:	a90ff0ef          	jal	1228 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1f9c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1fa0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1fa4:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1fa8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1fac:	ee0686e3          	beqz	a3,1e98 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1fb0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1fb4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fb8:	00d00513          	li	a0,13
    if (c == '\n') {
    1fbc:	02b68263          	beq	a3,a1,1fe0 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fc0:	00042783          	lw	a5,0(s0)
    1fc4:	00c79713          	slli	a4,a5,0xc
    1fc8:	fe075ce3          	bgez	a4,1fc0 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1fcc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fd0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1fd4:	fff64683          	lbu	a3,-1(a2)
    1fd8:	f80684e3          	beqz	a3,1f60 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1fdc:	feb692e3          	bne	a3,a1,1fc0 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fe0:	00042783          	lw	a5,0(s0)
    1fe4:	00c79713          	slli	a4,a5,0xc
    1fe8:	fe075ce3          	bgez	a4,1fe0 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fec:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ff0:	fd1ff06f          	j	1fc0 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1ff4:	00082683          	lw	a3,0(a6)
    1ff8:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ffc:	00042783          	lw	a5,0(s0)
    2000:	00c79713          	slli	a4,a5,0xc
    2004:	fe075ce3          	bgez	a4,1ffc <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2008:	0ff6f793          	zext.b	a5,a3
    200c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2010:	000a8593          	mv	a1,s5
          break;
    2014:	e85ff06f          	j	1e98 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2018:	00082583          	lw	a1,0(a6)
    201c:	00480893          	addi	a7,a6,4
    2020:	00a00613          	li	a2,10
    2024:	01c10513          	addi	a0,sp,28
    2028:	01112623          	sw	a7,12(sp)
    202c:	9fcff0ef          	jal	1228 <neorv32_aux_itoa>
    2030:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2034:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2038:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    203c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2040:	e4068ce3          	beqz	a3,1e98 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2044:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2048:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    204c:	00d00513          	li	a0,13
    if (c == '\n') {
    2050:	02b68263          	beq	a3,a1,2074 <__neorv32_ram_size+0x74>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2054:	00042783          	lw	a5,0(s0)
    2058:	00c79713          	slli	a4,a5,0xc
    205c:	fe075ce3          	bgez	a4,2054 <__neorv32_ram_size+0x54>
  while ((c = *s++)) {
    2060:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2064:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2068:	fff64683          	lbu	a3,-1(a2)
    206c:	ee068ae3          	beqz	a3,1f60 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2070:	feb692e3          	bne	a3,a1,2054 <__neorv32_ram_size+0x54>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2074:	00042783          	lw	a5,0(s0)
    2078:	00c79713          	slli	a4,a5,0xc
    207c:	fe075ce3          	bgez	a4,2074 <__neorv32_ram_size+0x74>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2080:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2084:	fd1ff06f          	j	2054 <__neorv32_ram_size+0x54>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2088:	00082783          	lw	a5,0(a6)
    208c:	00480513          	addi	a0,a6,4
    2090:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2094:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2098:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    209c:	de068ee3          	beqz	a3,1e98 <neorv32_uart_vprintf+0x120>
    20a0:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    20a4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20a8:	00d00813          	li	a6,13
    if (c == '\n') {
    20ac:	02b68663          	beq	a3,a1,20d8 <__neorv32_ram_size+0xd8>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20b0:	00042783          	lw	a5,0(s0)
    20b4:	00c79713          	slli	a4,a5,0xc
    20b8:	fe075ce3          	bgez	a4,20b0 <__neorv32_ram_size+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20bc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    20c0:	00064683          	lbu	a3,0(a2)
    20c4:	00160613          	addi	a2,a2,1
    20c8:	fe0692e3          	bnez	a3,20ac <__neorv32_ram_size+0xac>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    20cc:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    20d0:	000a8593          	mv	a1,s5
    20d4:	dc5ff06f          	j	1e98 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20d8:	00042783          	lw	a5,0(s0)
    20dc:	00c79713          	slli	a4,a5,0xc
    20e0:	fe075ce3          	bgez	a4,20d8 <__neorv32_ram_size+0xd8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20e4:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    20e8:	fc9ff06f          	j	20b0 <__neorv32_ram_size+0xb0>
    20ec:	00042783          	lw	a5,0(s0)
    20f0:	00c79693          	slli	a3,a5,0xc
    20f4:	fe06dce3          	bgez	a3,20ec <__neorv32_ram_size+0xec>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20f8:	00d00793          	li	a5,13
    20fc:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2100:	dadff06f          	j	1eac <neorv32_uart_vprintf+0x134>
            n = -n;
    2104:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2108:	00042783          	lw	a5,0(s0)
    210c:	00c79713          	slli	a4,a5,0xc
    2110:	fe075ce3          	bgez	a4,2108 <__neorv32_ram_size+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2114:	02d00793          	li	a5,45
    2118:	00f42223          	sw	a5,4(s0)
    211c:	e71ff06f          	j	1f8c <neorv32_uart_vprintf+0x214>

00002120 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2120:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2124:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2128:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    212c:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2130:	00112e23          	sw	ra,28(sp)
    2134:	02d12623          	sw	a3,44(sp)
    2138:	02e12823          	sw	a4,48(sp)
    213c:	02f12a23          	sw	a5,52(sp)
    2140:	03012c23          	sw	a6,56(sp)
    2144:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2148:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    214c:	c2dff0ef          	jal	1d78 <neorv32_uart_vprintf>
  va_end(args);
}
    2150:	01c12083          	lw	ra,28(sp)
    2154:	04010113          	addi	sp,sp,64
    2158:	00008067          	ret

0000215c <strlen>:
    215c:	00357793          	andi	a5,a0,3
    2160:	00050713          	mv	a4,a0
    2164:	04079c63          	bnez	a5,21bc <strlen+0x60>
    2168:	7f7f86b7          	lui	a3,0x7f7f8
    216c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    2170:	fff00593          	li	a1,-1
    2174:	00072603          	lw	a2,0(a4)
    2178:	00470713          	addi	a4,a4,4
    217c:	00d677b3          	and	a5,a2,a3
    2180:	00d787b3          	add	a5,a5,a3
    2184:	00c7e7b3          	or	a5,a5,a2
    2188:	00d7e7b3          	or	a5,a5,a3
    218c:	feb784e3          	beq	a5,a1,2174 <strlen+0x18>
    2190:	ffc74683          	lbu	a3,-4(a4)
    2194:	40a707b3          	sub	a5,a4,a0
    2198:	04068463          	beqz	a3,21e0 <strlen+0x84>
    219c:	ffd74683          	lbu	a3,-3(a4)
    21a0:	02068c63          	beqz	a3,21d8 <strlen+0x7c>
    21a4:	ffe74503          	lbu	a0,-2(a4)
    21a8:	00a03533          	snez	a0,a0
    21ac:	00f50533          	add	a0,a0,a5
    21b0:	ffe50513          	addi	a0,a0,-2
    21b4:	00008067          	ret
    21b8:	fa0688e3          	beqz	a3,2168 <strlen+0xc>
    21bc:	00074783          	lbu	a5,0(a4)
    21c0:	00170713          	addi	a4,a4,1
    21c4:	00377693          	andi	a3,a4,3
    21c8:	fe0798e3          	bnez	a5,21b8 <strlen+0x5c>
    21cc:	40a70733          	sub	a4,a4,a0
    21d0:	fff70513          	addi	a0,a4,-1
    21d4:	00008067          	ret
    21d8:	ffd78513          	addi	a0,a5,-3
    21dc:	00008067          	ret
    21e0:	ffc78513          	addi	a0,a5,-4
    21e4:	00008067          	ret
