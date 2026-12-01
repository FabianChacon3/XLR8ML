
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x264>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	70838393          	addi	t2,t2,1800 # 273c <__crt0_copy_data_src_begin>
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
     124:	f4040413          	addi	s0,s0,-192 # 2060 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	f3848493          	addi	s1,s1,-200 # 2060 <__fini_array_end>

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
     148:	5f460613          	addi	a2,a2,1524 # 738 <main>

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
     184:	ee040413          	addi	s0,s0,-288 # 2060 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	ed848493          	addi	s1,s1,-296 # 2060 <__fini_array_end>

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
    uint32_t dma_cycles;
    uint32_t accelerator_cycles;
};
#endif

static __attribute__((noinline)) uint32_t layer_axi(
     1c0:	fd010113          	addi	sp,sp,-48
     1c4:	02812623          	sw	s0,44(sp)
     1c8:	02912423          	sw	s1,40(sp)
     1cc:	03212223          	sw	s2,36(sp)
     1d0:	03312023          	sw	s3,32(sp)
     1d4:	01412e23          	sw	s4,28(sp)
     1d8:	01512c23          	sw	s5,24(sp)
     1dc:	01612a23          	sw	s6,20(sp)
     1e0:	01712823          	sw	s7,16(sp)
     1e4:	01812623          	sw	s8,12(sp)
     1e8:	01912423          	sw	s9,8(sp)
     1ec:	01a12223          	sw	s10,4(sp)
           ((uint32_t)(uint8_t)third << 16) |
     1f0:	8801a683          	lw	a3,-1920(gp) # 80000080 <input_block>
     1f4:	88018793          	addi	a5,gp,-1920 # 80000080 <input_block>
     1f8:	0047a603          	lw	a2,4(a5)
        }
    }
#else
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
        const int8_t *const a = &input[4U * word];
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     1fc:	f0000737          	lui	a4,0xf0000
     200:	00d72823          	sw	a3,16(a4) # f0000010 <__crt0_stack_top+0x6fffe010>
     204:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     208:	0087a683          	lw	a3,8(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     20c:	00c72a23          	sw	a2,20(a4) # f0000014 <__crt0_stack_top+0x6fffe014>
           ((uint32_t)(uint8_t)third << 16) |
     210:	00c7a603          	lw	a2,12(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     214:	f0000737          	lui	a4,0xf0000
     218:	00d72c23          	sw	a3,24(a4) # f0000018 <__crt0_stack_top+0x6fffe018>
     21c:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     220:	0107a683          	lw	a3,16(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     224:	00c72e23          	sw	a2,28(a4) # f000001c <__crt0_stack_top+0x6fffe01c>
           ((uint32_t)(uint8_t)third << 16) |
     228:	0147a603          	lw	a2,20(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     22c:	f0000737          	lui	a4,0xf0000
     230:	02d72023          	sw	a3,32(a4) # f0000020 <__crt0_stack_top+0x6fffe020>
     234:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     238:	0187a683          	lw	a3,24(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     23c:	02c72223          	sw	a2,36(a4) # f0000024 <__crt0_stack_top+0x6fffe024>
           ((uint32_t)(uint8_t)third << 16) |
     240:	01c7a703          	lw	a4,28(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     244:	f00007b7          	lui	a5,0xf0000
#else
        {
            const uint32_t weight_word = B_FIRST_WORD;
#endif
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     248:	f0000437          	lui	s0,0xf0000
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     24c:	02d7a423          	sw	a3,40(a5) # f0000028 <__crt0_stack_top+0x6fffe028>
    return (uint32_t)(uint8_t)first |
     250:	800005b7          	lui	a1,0x80000
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     254:	f00007b7          	lui	a5,0xf0000
     258:	000026b7          	lui	a3,0x2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     25c:	04440393          	addi	t2,s0,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     260:	04840293          	addi	t0,s0,72
     264:	04c40f93          	addi	t6,s0,76
     268:	05040f13          	addi	t5,s0,80
     26c:	05440e93          	addi	t4,s0,84
     270:	05840e13          	addi	t3,s0,88
     274:	05c40313          	addi	t1,s0,92
        const uint32_t accelerator_poll_start = phase_cycle();
#endif
        uint32_t tile_polls = 0;
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     278:	00440613          	addi	a2,s0,4
        const uint32_t read_start = phase_cycle();
#endif
#if defined(VWW_PACKED_INT8)
        uint32_t packed_rows[PIXELS_PER_BLOCK];
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
            packed_rows[pixel] = regs[C_FIRST_WORD + pixel];
     27c:	08040a13          	addi	s4,s0,128
     280:	08440993          	addi	s3,s0,132
     284:	08840913          	addi	s2,s0,136
     288:	08c40493          	addi	s1,s0,140
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     28c:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
     290:	4bc68693          	addi	a3,a3,1212 # 24bc <vww_weights>
     294:	00058593          	mv	a1,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     298:	04040413          	addi	s0,s0,64
    uint32_t polls = 0;
     29c:	00000513          	li	a0,0
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     2a0:	00000893          	li	a7,0
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     2a4:	f0000ab7          	lui	s5,0xf0000
            if (tile_polls == POLL_LIMIT) {
     2a8:	20000813          	li	a6,512
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     2ac:	01000b13          	li	s6,16
           ((uint32_t)(uint8_t)second << 8) |
     2b0:	0086c783          	lbu	a5,8(a3)
           ((uint32_t)(uint8_t)third << 16) |
     2b4:	0106c703          	lbu	a4,16(a3)
    return (uint32_t)(uint8_t)first |
     2b8:	0006cb83          	lbu	s7,0(a3)
           ((uint32_t)(uint8_t)second << 8) |
     2bc:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     2c0:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     2c4:	00e7e7b3          	or	a5,a5,a4
           ((uint32_t)(uint8_t)fourth << 24);
     2c8:	0186c703          	lbu	a4,24(a3)
           ((uint32_t)(uint8_t)second << 8) |
     2cc:	0177e7b3          	or	a5,a5,s7
        regs[START_WORD] = 1U | ((first / OUTPUT_TILE_CHANNELS) << 1);
     2d0:	0028db93          	srli	s7,a7,0x2
           ((uint32_t)(uint8_t)fourth << 24);
     2d4:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     2d8:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     2dc:	00f42023          	sw	a5,0(s0)
           ((uint32_t)(uint8_t)second << 8) |
     2e0:	0096c783          	lbu	a5,9(a3)
           ((uint32_t)(uint8_t)third << 16) |
     2e4:	0116c703          	lbu	a4,17(a3)
           ((uint32_t)(uint8_t)fourth << 24);
     2e8:	0196cc03          	lbu	s8,25(a3)
           ((uint32_t)(uint8_t)second << 8) |
     2ec:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     2f0:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     2f4:	00e7e7b3          	or	a5,a5,a4
    return (uint32_t)(uint8_t)first |
     2f8:	0016c703          	lbu	a4,1(a3)
           ((uint32_t)(uint8_t)fourth << 24);
     2fc:	018c1c13          	slli	s8,s8,0x18
        regs[START_WORD] = 1U | ((first / OUTPUT_TILE_CHANNELS) << 1);
     300:	001b9b93          	slli	s7,s7,0x1
           ((uint32_t)(uint8_t)second << 8) |
     304:	00e7e7b3          	or	a5,a5,a4
           ((uint32_t)(uint8_t)third << 16) |
     308:	0187e7b3          	or	a5,a5,s8
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     30c:	00f3a023          	sw	a5,0(t2)
           ((uint32_t)(uint8_t)second << 8) |
     310:	00a6c783          	lbu	a5,10(a3)
           ((uint32_t)(uint8_t)third << 16) |
     314:	0126cc03          	lbu	s8,18(a3)
        regs[START_WORD] = 1U | ((first / OUTPUT_TILE_CHANNELS) << 1);
     318:	001beb93          	ori	s7,s7,1
           ((uint32_t)(uint8_t)second << 8) |
     31c:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     320:	010c1c13          	slli	s8,s8,0x10
           ((uint32_t)(uint8_t)second << 8) |
     324:	0187e7b3          	or	a5,a5,s8
    return (uint32_t)(uint8_t)first |
     328:	0026cc03          	lbu	s8,2(a3)
        uint32_t tile_polls = 0;
     32c:	00000713          	li	a4,0
           ((uint32_t)(uint8_t)second << 8) |
     330:	0187e7b3          	or	a5,a5,s8
           ((uint32_t)(uint8_t)fourth << 24);
     334:	01a6cc03          	lbu	s8,26(a3)
     338:	018c1c13          	slli	s8,s8,0x18
           ((uint32_t)(uint8_t)third << 16) |
     33c:	0187e7b3          	or	a5,a5,s8
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     340:	00f2a023          	sw	a5,0(t0)
           ((uint32_t)(uint8_t)second << 8) |
     344:	00b6c783          	lbu	a5,11(a3)
           ((uint32_t)(uint8_t)third << 16) |
     348:	0136cc03          	lbu	s8,19(a3)
           ((uint32_t)(uint8_t)second << 8) |
     34c:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     350:	010c1c13          	slli	s8,s8,0x10
           ((uint32_t)(uint8_t)second << 8) |
     354:	0187e7b3          	or	a5,a5,s8
    return (uint32_t)(uint8_t)first |
     358:	0036cc03          	lbu	s8,3(a3)
           ((uint32_t)(uint8_t)second << 8) |
     35c:	0187e7b3          	or	a5,a5,s8
           ((uint32_t)(uint8_t)fourth << 24);
     360:	01b6cc03          	lbu	s8,27(a3)
     364:	018c1c13          	slli	s8,s8,0x18
           ((uint32_t)(uint8_t)third << 16) |
     368:	0187e7b3          	or	a5,a5,s8
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     36c:	00ffa023          	sw	a5,0(t6)
           ((uint32_t)(uint8_t)second << 8) |
     370:	00c6c783          	lbu	a5,12(a3)
           ((uint32_t)(uint8_t)third << 16) |
     374:	0146cc03          	lbu	s8,20(a3)
           ((uint32_t)(uint8_t)second << 8) |
     378:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     37c:	010c1c13          	slli	s8,s8,0x10
           ((uint32_t)(uint8_t)second << 8) |
     380:	0187e7b3          	or	a5,a5,s8
    return (uint32_t)(uint8_t)first |
     384:	0046cc03          	lbu	s8,4(a3)
           ((uint32_t)(uint8_t)second << 8) |
     388:	0187e7b3          	or	a5,a5,s8
           ((uint32_t)(uint8_t)fourth << 24);
     38c:	01c6cc03          	lbu	s8,28(a3)
     390:	018c1c13          	slli	s8,s8,0x18
           ((uint32_t)(uint8_t)third << 16) |
     394:	0187e7b3          	or	a5,a5,s8
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     398:	00ff2023          	sw	a5,0(t5)
           ((uint32_t)(uint8_t)second << 8) |
     39c:	00d6c783          	lbu	a5,13(a3)
           ((uint32_t)(uint8_t)third << 16) |
     3a0:	0156cc03          	lbu	s8,21(a3)
           ((uint32_t)(uint8_t)second << 8) |
     3a4:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     3a8:	010c1c13          	slli	s8,s8,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3ac:	0187e7b3          	or	a5,a5,s8
    return (uint32_t)(uint8_t)first |
     3b0:	0056cc03          	lbu	s8,5(a3)
           ((uint32_t)(uint8_t)second << 8) |
     3b4:	0187e7b3          	or	a5,a5,s8
           ((uint32_t)(uint8_t)fourth << 24);
     3b8:	01d6cc03          	lbu	s8,29(a3)
     3bc:	018c1c13          	slli	s8,s8,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3c0:	0187e7b3          	or	a5,a5,s8
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3c4:	00fea023          	sw	a5,0(t4)
           ((uint32_t)(uint8_t)second << 8) |
     3c8:	00e6c783          	lbu	a5,14(a3)
           ((uint32_t)(uint8_t)third << 16) |
     3cc:	0166cc03          	lbu	s8,22(a3)
           ((uint32_t)(uint8_t)second << 8) |
     3d0:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     3d4:	010c1c13          	slli	s8,s8,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3d8:	0187e7b3          	or	a5,a5,s8
    return (uint32_t)(uint8_t)first |
     3dc:	0066cc03          	lbu	s8,6(a3)
           ((uint32_t)(uint8_t)second << 8) |
     3e0:	0187e7b3          	or	a5,a5,s8
           ((uint32_t)(uint8_t)fourth << 24);
     3e4:	01e6cc03          	lbu	s8,30(a3)
     3e8:	018c1c13          	slli	s8,s8,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3ec:	0187e7b3          	or	a5,a5,s8
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3f0:	00fe2023          	sw	a5,0(t3)
           ((uint32_t)(uint8_t)second << 8) |
     3f4:	00f6c783          	lbu	a5,15(a3)
           ((uint32_t)(uint8_t)third << 16) |
     3f8:	0176cc03          	lbu	s8,23(a3)
           ((uint32_t)(uint8_t)second << 8) |
     3fc:	00879793          	slli	a5,a5,0x8
           ((uint32_t)(uint8_t)third << 16) |
     400:	010c1c13          	slli	s8,s8,0x10
           ((uint32_t)(uint8_t)second << 8) |
     404:	0187e7b3          	or	a5,a5,s8
    return (uint32_t)(uint8_t)first |
     408:	0076cc03          	lbu	s8,7(a3)
           ((uint32_t)(uint8_t)second << 8) |
     40c:	0187e7b3          	or	a5,a5,s8
           ((uint32_t)(uint8_t)fourth << 24);
     410:	01f6cc03          	lbu	s8,31(a3)
     414:	018c1c13          	slli	s8,s8,0x18
           ((uint32_t)(uint8_t)third << 16) |
     418:	0187e7b3          	or	a5,a5,s8
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     41c:	00f32023          	sw	a5,0(t1)
        regs[START_WORD] = 1U | ((first / OUTPUT_TILE_CHANNELS) << 1);
     420:	017aa023          	sw	s7,0(s5) # f0000000 <__crt0_stack_top+0x6fffe000>
        uint32_t tile_polls = 0;
     424:	0080006f          	j	42c <layer_axi.constprop.0+0x26c>
            if (tile_polls == POLL_LIMIT) {
     428:	0d070e63          	beq	a4,a6,504 <layer_axi.constprop.0+0x344>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     42c:	00062783          	lw	a5,0(a2)
            ++tile_polls;
     430:	00170713          	addi	a4,a4,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     434:	0017f793          	andi	a5,a5,1
     438:	fe0788e3          	beqz	a5,428 <layer_axi.constprop.0+0x268>
            packed_rows[pixel] = regs[C_FIRST_WORD + pixel];
     43c:	000a2b83          	lw	s7,0(s4)
        polls += tile_polls;
     440:	00e50533          	add	a0,a0,a4
            packed_rows[pixel] = regs[C_FIRST_WORD + pixel];
     444:	0009ac03          	lw	s8,0(s3)
     448:	00092703          	lw	a4,0(s2)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
#ifdef VWW_PACKED_INT8
            uint8_t *const row = (uint8_t *)output + pixel * OUTPUT_CHANNELS + first;
            const uint32_t packed = packed_rows[pixel];
            for (uint32_t column = 0; column < OUTPUT_TILE_CHANNELS; ++column) {
                row[column] = (uint8_t)(packed >> (8U * column));
     44c:	008bdc93          	srli	s9,s7,0x8
            packed_rows[pixel] = regs[C_FIRST_WORD + pixel];
     450:	0004a783          	lw	a5,0(s1)
                row[column] = (uint8_t)(packed >> (8U * column));
     454:	019580a3          	sb	s9,1(a1) # 80000001 <output_axi+0x1>
     458:	01758023          	sb	s7,0(a1)
     45c:	010bdc93          	srli	s9,s7,0x10
     460:	018bdb93          	srli	s7,s7,0x18
     464:	01858823          	sb	s8,16(a1)
     468:	01958123          	sb	s9,2(a1)
     46c:	008c5d13          	srli	s10,s8,0x8
     470:	010c5c93          	srli	s9,s8,0x10
     474:	017581a3          	sb	s7,3(a1)
     478:	018c5c13          	srli	s8,s8,0x18
     47c:	00875b93          	srli	s7,a4,0x8
     480:	02e58023          	sb	a4,32(a1)
     484:	02f58823          	sb	a5,48(a1)
     488:	01958923          	sb	s9,18(a1)
     48c:	018589a3          	sb	s8,19(a1)
     490:	01075c93          	srli	s9,a4,0x10
     494:	0087dc13          	srli	s8,a5,0x8
     498:	037580a3          	sb	s7,33(a1)
     49c:	01875713          	srli	a4,a4,0x18
     4a0:	0107db93          	srli	s7,a5,0x10
     4a4:	0187d793          	srli	a5,a5,0x18
     4a8:	01a588a3          	sb	s10,17(a1)
     4ac:	03958123          	sb	s9,34(a1)
     4b0:	02e581a3          	sb	a4,35(a1)
     4b4:	038588a3          	sb	s8,49(a1)
     4b8:	03758923          	sb	s7,50(a1)
     4bc:	02f589a3          	sb	a5,51(a1)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     4c0:	00488893          	addi	a7,a7,4
     4c4:	02068693          	addi	a3,a3,32
     4c8:	00458593          	addi	a1,a1,4
     4cc:	df6892e3          	bne	a7,s6,2b0 <layer_axi.constprop.0+0xf0>
        wait->accelerator_cycles += read_start - accelerator_poll_start;
#endif
#endif
    }
    return polls;
}
     4d0:	02c12403          	lw	s0,44(sp)
     4d4:	02812483          	lw	s1,40(sp)
     4d8:	02412903          	lw	s2,36(sp)
     4dc:	02012983          	lw	s3,32(sp)
     4e0:	01c12a03          	lw	s4,28(sp)
     4e4:	01812a83          	lw	s5,24(sp)
     4e8:	01412b03          	lw	s6,20(sp)
     4ec:	01012b83          	lw	s7,16(sp)
     4f0:	00c12c03          	lw	s8,12(sp)
     4f4:	00812c83          	lw	s9,8(sp)
     4f8:	00412d03          	lw	s10,4(sp)
     4fc:	03010113          	addi	sp,sp,48
     500:	00008067          	ret
                return 0;
     504:	00000513          	li	a0,0
     508:	fc9ff06f          	j	4d0 <layer_axi.constprop.0+0x310>

0000050c <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     50c:	fc010113          	addi	sp,sp,-64
     510:	03712023          	sw	s7,32(sp)
     514:	800007b7          	lui	a5,0x80000
     518:	01812e23          	sw	s8,28(sp)
     51c:	01912c23          	sw	s9,24(sp)
     520:	01a12a23          	sw	s10,20(sp)
     524:	01b12823          	sw	s11,16(sp)
     528:	02812e23          	sw	s0,60(sp)
     52c:	02912c23          	sw	s1,56(sp)
     530:	03212a23          	sw	s2,52(sp)
     534:	03312823          	sw	s3,48(sp)
     538:	03412623          	sw	s4,44(sp)
     53c:	03512423          	sw	s5,40(sp)
     540:	03612223          	sw	s6,36(sp)
     544:	88018f13          	addi	t5,gp,-1920 # 80000080 <input_block>
     548:	04078f93          	addi	t6,a5,64 # 80000040 <output_sw>
     54c:	8e018b93          	addi	s7,gp,-1824 # 800000e0 <__neorv32_rte_vector_lut>
     550:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     554:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     558:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     55c:	f8000c13          	li	s8,-128
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     560:	000027b7          	lui	a5,0x2
     564:	4bc78693          	addi	a3,a5,1212 # 24bc <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     568:	000f0b03          	lb	s6,0(t5)
     56c:	000027b7          	lui	a5,0x2
     570:	001f0a83          	lb	s5,1(t5)
     574:	002f0a03          	lb	s4,2(t5)
     578:	003f0983          	lb	s3,3(t5)
     57c:	004f0903          	lb	s2,4(t5)
     580:	005f0483          	lb	s1,5(t5)
     584:	006f0403          	lb	s0,6(t5)
     588:	007f0383          	lb	t2,7(t5)
     58c:	46c78e93          	addi	t4,a5,1132 # 246c <vww_shift>
     590:	000027b7          	lui	a5,0x2
     594:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     598:	47c78e13          	addi	t3,a5,1148 # 247c <vww_multiplier>
     59c:	000f8313          	mv	t1,t6
     5a0:	01e12223          	sw	t5,4(sp)
     5a4:	01f12423          	sw	t6,8(sp)
     5a8:	01012623          	sw	a6,12(sp)
     5ac:	00068583          	lb	a1,0(a3)
     5b0:	00168783          	lb	a5,1(a3)
     5b4:	00268803          	lb	a6,2(a3)
     5b8:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     5bc:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     5c0:	00368603          	lb	a2,3(a3)
     5c4:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5c8:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     5cc:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5d0:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     5d4:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5d8:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     5dc:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     5e0:	00a585b3          	add	a1,a1,a0
     5e4:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     5e8:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     5ec:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     5f0:	03480833          	mul	a6,a6,s4
     5f4:	00b787b3          	add	a5,a5,a1
     5f8:	ffe68583          	lb	a1,-2(a3)
     5fc:	03360633          	mul	a2,a2,s3
     600:	00f80833          	add	a6,a6,a5
     604:	fff68783          	lb	a5,-1(a3)
     608:	032f0f33          	mul	t5,t5,s2
     60c:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     610:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     614:	02950533          	mul	a0,a0,s1
     618:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     61c:	fff84613          	not	a2,a6
     620:	41f65613          	srai	a2,a2,0x1f
     624:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     628:	028585b3          	mul	a1,a1,s0
     62c:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     630:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     634:	027787b3          	mul	a5,a5,t2
     638:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     63c:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     640:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     644:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     648:	00085a63          	bgez	a6,65c <layer_sw.constprop.0+0x150>
     64c:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     650:	01ed1533          	sll	a0,s10,t5
     654:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     658:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     65c:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     660:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     664:	02b79633          	mulh	a2,a5,a1
     668:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     66c:	00064663          	bltz	a2,678 <layer_sw.constprop.0+0x16c>
     670:	40000737          	lui	a4,0x40000
     674:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     678:	00f707b3          	add	a5,a4,a5
     67c:	00e7b733          	sltu	a4,a5,a4
     680:	00cf8633          	add	a2,t6,a2
     684:	00c705b3          	add	a1,a4,a2
     688:	41f5d613          	srai	a2,a1,0x1f
     68c:	00165613          	srli	a2,a2,0x1
     690:	00f607b3          	add	a5,a2,a5
     694:	00c7b633          	sltu	a2,a5,a2
     698:	00b60633          	add	a2,a2,a1
     69c:	01f7d713          	srli	a4,a5,0x1f
     6a0:	00161613          	slli	a2,a2,0x1
     6a4:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6a8:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     6ac:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6b0:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     6b4:	41e75733          	sra	a4,a4,t5
     6b8:	00a7b7b3          	sltu	a5,a5,a0
     6bc:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     6c0:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     6c4:	00fcd463          	bge	s9,a5,6cc <layer_sw.constprop.0+0x1c0>
     6c8:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     6cc:	0187d463          	bge	a5,s8,6d4 <layer_sw.constprop.0+0x1c8>
     6d0:	f8000793          	li	a5,-128
    return (int8_t)result;
     6d4:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     6d8:	00130313          	addi	t1,t1,1
     6dc:	ed7898e3          	bne	a7,s7,5ac <layer_sw.constprop.0+0xa0>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     6e0:	00c12803          	lw	a6,12(sp)
     6e4:	00412f03          	lw	t5,4(sp)
     6e8:	00812f83          	lw	t6,8(sp)
     6ec:	01080813          	addi	a6,a6,16
     6f0:	04000793          	li	a5,64
     6f4:	008f0f13          	addi	t5,t5,8
     6f8:	010f8f93          	addi	t6,t6,16
     6fc:	e6f812e3          	bne	a6,a5,560 <layer_sw.constprop.0+0x54>
}
     700:	03c12403          	lw	s0,60(sp)
     704:	03812483          	lw	s1,56(sp)
     708:	03412903          	lw	s2,52(sp)
     70c:	03012983          	lw	s3,48(sp)
     710:	02c12a03          	lw	s4,44(sp)
     714:	02812a83          	lw	s5,40(sp)
     718:	02412b03          	lw	s6,36(sp)
     71c:	02012b83          	lw	s7,32(sp)
     720:	01c12c03          	lw	s8,28(sp)
     724:	01812c83          	lw	s9,24(sp)
     728:	01412d03          	lw	s10,20(sp)
     72c:	01012d83          	lw	s11,16(sp)
     730:	04010113          	addi	sp,sp,64
     734:	00008067          	ret

00000738 <main>:
static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

#ifndef VWW_HYBRID
int main(void) {
     738:	f5010113          	addi	sp,sp,-176
     73c:	0a112623          	sw	ra,172(sp)
     740:	0a812423          	sw	s0,168(sp)
     744:	0a912223          	sw	s1,164(sp)
     748:	0b212023          	sw	s2,160(sp)
     74c:	09312e23          	sw	s3,156(sp)
     750:	09412c23          	sw	s4,152(sp)
     754:	09512a23          	sw	s5,148(sp)
     758:	09612823          	sw	s6,144(sp)
     75c:	09712623          	sw	s7,140(sp)
     760:	09812423          	sw	s8,136(sp)
     764:	09912223          	sw	s9,132(sp)
     768:	09a12023          	sw	s10,128(sp)
     76c:	07b12e23          	sw	s11,124(sp)
    neorv32_rte_setup();
     770:	2e8010ef          	jal	1a58 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     774:	000055b7          	lui	a1,0x5
     778:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     77c:	00000613          	li	a2,0
     780:	fff50537          	lui	a0,0xfff50
     784:	388010ef          	jal	1b0c <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     788:	00100793          	li	a5,1
     78c:	3207b073          	csrc	mcountinhibit,a5
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     790:	000074b7          	lui	s1,0x7
     794:	ffffe3b7          	lui	t2,0xffffe
     798:	000062b7          	lui	t0,0x6
     79c:	00005fb7          	lui	t6,0x5
     7a0:	00006f37          	lui	t5,0x6
     7a4:	00007eb7          	lui	t4,0x7
     7a8:	00005e37          	lui	t3,0x5
     7ac:	ffffe337          	lui	t1,0xffffe
     7b0:	ffffb8b7          	lui	a7,0xffffb
     7b4:	0000a837          	lui	a6,0xa
     7b8:	ffffa537          	lui	a0,0xffffa
     7bc:	ffffc5b7          	lui	a1,0xffffc
     7c0:	00006637          	lui	a2,0x6
     7c4:	0000a6b7          	lui	a3,0xa
     7c8:	ffff5737          	lui	a4,0xffff5
     7cc:	000017b7          	lui	a5,0x1
     7d0:	8a018413          	addi	s0,gp,-1888 # 800000a0 <corrected_bias>
     7d4:	b5848493          	addi	s1,s1,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     7d8:	c5638393          	addi	t2,t2,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     7dc:	cf328293          	addi	t0,t0,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     7e0:	cc6f8f93          	addi	t6,t6,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     7e4:	05ef0f13          	addi	t5,t5,94 # 605e <__neorv32_rom_size+0x205e>
     7e8:	eede8e93          	addi	t4,t4,-275 # 6eed <__neorv32_rom_size+0x2eed>
     7ec:	12ee0e13          	addi	t3,t3,302 # 512e <__neorv32_rom_size+0x112e>
     7f0:	ada30313          	addi	t1,t1,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     7f4:	3c988893          	addi	a7,a7,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     7f8:	c7080813          	addi	a6,a6,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     7fc:	5c150513          	addi	a0,a0,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     800:	55758593          	addi	a1,a1,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     804:	ab460613          	addi	a2,a2,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     808:	c2368693          	addi	a3,a3,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     80c:	2ab70713          	addi	a4,a4,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     810:	83978793          	addi	a5,a5,-1991 # 839 <main+0x101>
     814:	00942023          	sw	s1,0(s0)
     818:	00742223          	sw	t2,4(s0)
     81c:	00542423          	sw	t0,8(s0)
     820:	01f42623          	sw	t6,12(s0)
     824:	01e42823          	sw	t5,16(s0)
     828:	01d42a23          	sw	t4,20(s0)
     82c:	01c42c23          	sw	t3,24(s0)
     830:	00642e23          	sw	t1,28(s0)
     834:	03142023          	sw	a7,32(s0)
     838:	03042223          	sw	a6,36(s0)
     83c:	02a42423          	sw	a0,40(s0)
     840:	02b42623          	sw	a1,44(s0)
     844:	02c42823          	sw	a2,48(s0)
     848:	02d42a23          	sw	a3,52(s0)
     84c:	02e42c23          	sw	a4,56(s0)
     850:	02f42e23          	sw	a5,60(s0)
    const uint64_t value = neorv32_cpu_get_cycle();
     854:	0f9000ef          	jal	114c <neorv32_cpu_get_cycle>
     858:	00050913          	mv	s2,a0
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     85c:	00042703          	lw	a4,0(s0)
     860:	f00007b7          	lui	a5,0xf0000
     864:	10e7a023          	sw	a4,256(a5) # f0000100 <__crt0_stack_top+0x6fffe100>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     868:	67bed737          	lui	a4,0x67bed
     86c:	f00007b7          	lui	a5,0xf0000
     870:	1ae70713          	addi	a4,a4,430 # 67bed1ae <__neorv32_rom_size+0x67be91ae>
     874:	14e7a023          	sw	a4,320(a5) # f0000140 <__crt0_stack_top+0x6fffe140>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     878:	00442683          	lw	a3,4(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     87c:	ffa00793          	li	a5,-6
     880:	f0000737          	lui	a4,0xf0000
     884:	18f72023          	sw	a5,384(a4) # f0000180 <__crt0_stack_top+0x6fffe180>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     888:	f0000737          	lui	a4,0xf0000
     88c:	10d72223          	sw	a3,260(a4) # f0000104 <__crt0_stack_top+0x6fffe104>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     890:	5c5796b7          	lui	a3,0x5c579
     894:	f0000737          	lui	a4,0xf0000
     898:	bc968693          	addi	a3,a3,-1079 # 5c578bc9 <__neorv32_rom_size+0x5c574bc9>
     89c:	14d72223          	sw	a3,324(a4) # f0000144 <__crt0_stack_top+0x6fffe144>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     8a0:	00842683          	lw	a3,8(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     8a4:	f0000737          	lui	a4,0xf0000
     8a8:	18f72223          	sw	a5,388(a4) # f0000184 <__crt0_stack_top+0x6fffe184>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     8ac:	f0000737          	lui	a4,0xf0000
     8b0:	10d72423          	sw	a3,264(a4) # f0000108 <__crt0_stack_top+0x6fffe108>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     8b4:	7a11d6b7          	lui	a3,0x7a11d
     8b8:	f0000737          	lui	a4,0xf0000
     8bc:	4df68693          	addi	a3,a3,1247 # 7a11d4df <__neorv32_rom_size+0x7a1194df>
     8c0:	14d72423          	sw	a3,328(a4) # f0000148 <__crt0_stack_top+0x6fffe148>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     8c4:	00c42603          	lw	a2,12(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     8c8:	ff900713          	li	a4,-7
     8cc:	f00006b7          	lui	a3,0xf0000
     8d0:	18e6a423          	sw	a4,392(a3) # f0000188 <__crt0_stack_top+0x6fffe188>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     8d4:	f00006b7          	lui	a3,0xf0000
     8d8:	10c6a623          	sw	a2,268(a3) # f000010c <__crt0_stack_top+0x6fffe10c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     8dc:	7b41a637          	lui	a2,0x7b41a
     8e0:	f00006b7          	lui	a3,0xf0000
     8e4:	c1160613          	addi	a2,a2,-1007 # 7b419c11 <__neorv32_rom_size+0x7b415c11>
     8e8:	14c6a623          	sw	a2,332(a3) # f000014c <__crt0_stack_top+0x6fffe14c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     8ec:	01042583          	lw	a1,16(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     8f0:	ff800613          	li	a2,-8
     8f4:	f00006b7          	lui	a3,0xf0000
     8f8:	18c6a623          	sw	a2,396(a3) # f000018c <__crt0_stack_top+0x6fffe18c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     8fc:	f00006b7          	lui	a3,0xf0000
     900:	10b6a823          	sw	a1,272(a3) # f0000110 <__crt0_stack_top+0x6fffe110>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     904:	5dae25b7          	lui	a1,0x5dae2
     908:	f00006b7          	lui	a3,0xf0000
     90c:	bd758593          	addi	a1,a1,-1065 # 5dae1bd7 <__neorv32_rom_size+0x5daddbd7>
     910:	14b6a823          	sw	a1,336(a3) # f0000150 <__crt0_stack_top+0x6fffe150>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     914:	01442583          	lw	a1,20(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     918:	f00006b7          	lui	a3,0xf0000
     91c:	18c6a823          	sw	a2,400(a3) # f0000190 <__crt0_stack_top+0x6fffe190>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     920:	f00006b7          	lui	a3,0xf0000
     924:	10b6aa23          	sw	a1,276(a3) # f0000114 <__crt0_stack_top+0x6fffe114>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     928:	4fe735b7          	lui	a1,0x4fe73
     92c:	f00006b7          	lui	a3,0xf0000
     930:	ebf58593          	addi	a1,a1,-321 # 4fe72ebf <__neorv32_rom_size+0x4fe6eebf>
     934:	14b6aa23          	sw	a1,340(a3) # f0000154 <__crt0_stack_top+0x6fffe154>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     938:	01842583          	lw	a1,24(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     93c:	f00006b7          	lui	a3,0xf0000
     940:	18e6aa23          	sw	a4,404(a3) # f0000194 <__crt0_stack_top+0x6fffe194>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     944:	f00006b7          	lui	a3,0xf0000
     948:	10b6ac23          	sw	a1,280(a3) # f0000118 <__crt0_stack_top+0x6fffe118>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     94c:	54e385b7          	lui	a1,0x54e38
     950:	f00006b7          	lui	a3,0xf0000
     954:	82558593          	addi	a1,a1,-2011 # 54e37825 <__neorv32_rom_size+0x54e33825>
     958:	14b6ac23          	sw	a1,344(a3) # f0000158 <__crt0_stack_top+0x6fffe158>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     95c:	01c42583          	lw	a1,28(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     960:	f00006b7          	lui	a3,0xf0000
     964:	18f6ac23          	sw	a5,408(a3) # f0000198 <__crt0_stack_top+0x6fffe198>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     968:	f00006b7          	lui	a3,0xf0000
     96c:	10b6ae23          	sw	a1,284(a3) # f000011c <__crt0_stack_top+0x6fffe11c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     970:	6d0a45b7          	lui	a1,0x6d0a4
     974:	f00006b7          	lui	a3,0xf0000
     978:	46258593          	addi	a1,a1,1122 # 6d0a4462 <__neorv32_rom_size+0x6d0a0462>
     97c:	14b6ae23          	sw	a1,348(a3) # f000015c <__crt0_stack_top+0x6fffe15c>
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     980:	f00006b7          	lui	a3,0xf0000
     984:	18f6ae23          	sw	a5,412(a3) # f000019c <__crt0_stack_top+0x6fffe19c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     988:	02042583          	lw	a1,32(s0)
     98c:	f00006b7          	lui	a3,0xf0000
     990:	12b6a023          	sw	a1,288(a3) # f0000120 <__crt0_stack_top+0x6fffe120>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     994:	7b8b15b7          	lui	a1,0x7b8b1
     998:	f00006b7          	lui	a3,0xf0000
     99c:	56558593          	addi	a1,a1,1381 # 7b8b1565 <__neorv32_rom_size+0x7b8ad565>
     9a0:	16b6a023          	sw	a1,352(a3) # f0000160 <__crt0_stack_top+0x6fffe160>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9a4:	02442583          	lw	a1,36(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     9a8:	f00006b7          	lui	a3,0xf0000
     9ac:	1ac6a023          	sw	a2,416(a3) # f00001a0 <__crt0_stack_top+0x6fffe1a0>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9b0:	f00006b7          	lui	a3,0xf0000
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     9b4:	48996637          	lui	a2,0x48996
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9b8:	12b6a223          	sw	a1,292(a3) # f0000124 <__crt0_stack_top+0x6fffe124>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     9bc:	9bc60613          	addi	a2,a2,-1604 # 489959bc <__neorv32_rom_size+0x489919bc>
     9c0:	f00006b7          	lui	a3,0xf0000
     9c4:	16c6a223          	sw	a2,356(a3) # f0000164 <__crt0_stack_top+0x6fffe164>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9c8:	02842603          	lw	a2,40(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     9cc:	f00006b7          	lui	a3,0xf0000
     9d0:	1ae6a223          	sw	a4,420(a3) # f00001a4 <__crt0_stack_top+0x6fffe1a4>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9d4:	f00006b7          	lui	a3,0xf0000
     9d8:	12c6a423          	sw	a2,296(a3) # f0000128 <__crt0_stack_top+0x6fffe128>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     9dc:	592e1637          	lui	a2,0x592e1
     9e0:	f00006b7          	lui	a3,0xf0000
     9e4:	9cb60613          	addi	a2,a2,-1589 # 592e09cb <__neorv32_rom_size+0x592dc9cb>
     9e8:	16c6a423          	sw	a2,360(a3) # f0000168 <__crt0_stack_top+0x6fffe168>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9ec:	02c42603          	lw	a2,44(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     9f0:	f00006b7          	lui	a3,0xf0000
     9f4:	1ae6a423          	sw	a4,424(a3) # f00001a8 <__crt0_stack_top+0x6fffe1a8>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     9f8:	f00006b7          	lui	a3,0xf0000
     9fc:	12c6a623          	sw	a2,300(a3) # f000012c <__crt0_stack_top+0x6fffe12c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a00:	55412637          	lui	a2,0x55412
     a04:	f00006b7          	lui	a3,0xf0000
     a08:	26760613          	addi	a2,a2,615 # 55412267 <__neorv32_rom_size+0x5540e267>
     a0c:	16c6a623          	sw	a2,364(a3) # f000016c <__crt0_stack_top+0x6fffe16c>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a10:	03042603          	lw	a2,48(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a14:	f00006b7          	lui	a3,0xf0000
     a18:	1ae6a623          	sw	a4,428(a3) # f00001ac <__crt0_stack_top+0x6fffe1ac>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a1c:	f00006b7          	lui	a3,0xf0000
     a20:	12c6a823          	sw	a2,304(a3) # f0000130 <__crt0_stack_top+0x6fffe130>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a24:	69146637          	lui	a2,0x69146
     a28:	f00006b7          	lui	a3,0xf0000
     a2c:	6cd60613          	addi	a2,a2,1741 # 691466cd <__neorv32_rom_size+0x691426cd>
     a30:	16c6a823          	sw	a2,368(a3) # f0000170 <__crt0_stack_top+0x6fffe170>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a34:	03442603          	lw	a2,52(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a38:	f00006b7          	lui	a3,0xf0000
     a3c:	1af6a823          	sw	a5,432(a3) # f00001b0 <__crt0_stack_top+0x6fffe1b0>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a40:	f00006b7          	lui	a3,0xf0000
     a44:	12c6aa23          	sw	a2,308(a3) # f0000134 <__crt0_stack_top+0x6fffe134>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a48:	4bd9b637          	lui	a2,0x4bd9b
     a4c:	f00006b7          	lui	a3,0xf0000
     a50:	8c060613          	addi	a2,a2,-1856 # 4bd9a8c0 <__neorv32_rom_size+0x4bd968c0>
     a54:	16c6aa23          	sw	a2,372(a3) # f0000174 <__crt0_stack_top+0x6fffe174>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a58:	03842603          	lw	a2,56(s0)
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a5c:	f00006b7          	lui	a3,0xf0000
     a60:	1ae6aa23          	sw	a4,436(a3) # f00001b4 <__crt0_stack_top+0x6fffe1b4>
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a64:	f0000737          	lui	a4,0xf0000
     a68:	12c72c23          	sw	a2,312(a4) # f0000138 <__crt0_stack_top+0x6fffe138>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a6c:	53a8d6b7          	lui	a3,0x53a8d
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a70:	03c42603          	lw	a2,60(s0)
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a74:	f0000737          	lui	a4,0xf0000
     a78:	47c68693          	addi	a3,a3,1148 # 53a8d47c <__neorv32_rom_size+0x53a8947c>
     a7c:	16d72c23          	sw	a3,376(a4) # f0000178 <__crt0_stack_top+0x6fffe178>
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     a80:	f0000737          	lui	a4,0xf0000
     a84:	1af72c23          	sw	a5,440(a4) # f00001b8 <__crt0_stack_top+0x6fffe1b8>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a88:	632936b7          	lui	a3,0x63293
        regs[QUANT_BIAS_FIRST_WORD + channel] = (uint32_t)corrected_bias[channel];
     a8c:	f0000737          	lui	a4,0xf0000
     a90:	12c72e23          	sw	a2,316(a4) # f000013c <__crt0_stack_top+0x6fffe13c>
        regs[QUANT_MULTIPLIER_FIRST_WORD + channel] = (uint32_t)vww_multiplier[channel];
     a94:	52368693          	addi	a3,a3,1315 # 63293523 <__neorv32_rom_size+0x6328f523>
     a98:	f0000737          	lui	a4,0xf0000
     a9c:	16d72e23          	sw	a3,380(a4) # f000017c <__crt0_stack_top+0x6fffe17c>
        regs[QUANT_SHIFT_FIRST_WORD + channel] = (uint32_t)(int32_t)vww_shift[channel];
     aa0:	f0000737          	lui	a4,0xf0000
     aa4:	1af72e23          	sw	a5,444(a4) # f00001bc <__crt0_stack_top+0x6fffe1bc>
    regs[QUANT_GLOBAL_WORD] = (uint8_t)VWW_OUTPUT_ZERO_POINT |
     aa8:	007f8737          	lui	a4,0x7f8
     aac:	f00007b7          	lui	a5,0xf0000
     ab0:	08070713          	addi	a4,a4,128 # 7f8080 <__neorv32_rom_size+0x7f4080>
     ab4:	1ce7a023          	sw	a4,448(a5) # f00001c0 <__crt0_stack_top+0x6fffe1c0>
    const uint64_t value = neorv32_cpu_get_cycle();
     ab8:	694000ef          	jal	114c <neorv32_cpu_get_cycle>
    configure_requantizer();
    const uint32_t config_cycles = (uint32_t)(read_cycles() - config_start);
#endif

    struct timing sw = {.min = UINT32_MAX};
    struct timing axi = {.min = UINT32_MAX};
     abc:	fff00793          	li	a5,-1
    struct timing cfu = {.min = UINT32_MAX};
    uint32_t cfu_hash = FNV_OFFSET;
    uint32_t cfu_mismatches = 0;
#endif
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
     ac0:	811ca9b7          	lui	s3,0x811ca
    struct timing axi = {.min = UINT32_MAX};
     ac4:	04f12c23          	sw	a5,88(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     ac8:	001967b7          	lui	a5,0x196
    const uint32_t config_cycles = (uint32_t)(read_cycles() - config_start);
     acc:	41250933          	sub	s2,a0,s2
    struct timing empty = {.min = UINT32_MAX};
     ad0:	fff00693          	li	a3,-1
    uint32_t axi_hash = FNV_OFFSET;
     ad4:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     ad8:	7feb3437          	lui	s0,0x7feb3
     adc:	8a018713          	addi	a4,gp,-1888 # 800000a0 <corrected_bias>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     ae0:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
     ae4:	07212023          	sw	s2,96(sp)
    struct timing empty = {.min = UINT32_MAX};
     ae8:	02d12e23          	sw	a3,60(sp)
    struct timing sw = {.min = UINT32_MAX};
     aec:	04d12623          	sw	a3,76(sp)
     af0:	02e12423          	sw	a4,40(sp)
            state *= UINT32_C(0x7feb352d);
     af4:	52d40413          	addi	s0,s0,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     af8:	02f12623          	sw	a5,44(sp)
    struct timing axi = {.min = UINT32_MAX};
     afc:	04012223          	sw	zero,68(sp)
    struct timing sw = {.min = UINT32_MAX};
     b00:	04012823          	sw	zero,80(sp)
    struct timing empty = {.min = UINT32_MAX};
     b04:	04012023          	sw	zero,64(sp)
    struct timing sw = {.min = UINT32_MAX};
     b08:	02012c23          	sw	zero,56(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
    uint32_t block = 0;
     b0c:	00012e23          	sw	zero,28(sp)
    int8_t first_axi = 0;
     b10:	06012223          	sw	zero,100(sp)
    int8_t first_sw = 0;
     b14:	06012423          	sw	zero,104(sp)
    uint32_t first_mismatch = 0;
     b18:	06012623          	sw	zero,108(sp)
    uint32_t mismatches = 0;
     b1c:	00000493          	li	s1,0
    uint32_t total_polls = 0;
     b20:	04012423          	sw	zero,72(sp)
    struct timing empty = {.min = UINT32_MAX};
     b24:	02012823          	sw	zero,48(sp)
    struct timing axi = {.min = UINT32_MAX};
     b28:	04012a23          	sw	zero,84(sp)
     b2c:	00098913          	mv	s2,s3
    for (uint32_t row = 0; row < 4; ++row) {
     b30:	01c12703          	lw	a4,28(sp)
     b34:	032cc7b7          	lui	a5,0x32cc
     b38:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     b3c:	02f707b3          	mul	a5,a4,a5
     b40:	01c12683          	lw	a3,28(sp)
     b44:	3c6ef737          	lui	a4,0x3c6ef
     b48:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     b4c:	00269693          	slli	a3,a3,0x2
     b50:	02d12a23          	sw	a3,52(sp)
int main(void) {
     b54:	03412383          	lw	t2,52(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     b58:	00b1d6b7          	lui	a3,0xb1d
     b5c:	0032ddb7          	lui	s11,0x32d
     b60:	004c3d37          	lui	s10,0x4c3
     b64:	00e787b3          	add	a5,a5,a4
    for (uint32_t row = 0; row < 4; ++row) {
     b68:	00cb3737          	lui	a4,0xcb3
     b6c:	06870713          	addi	a4,a4,104 # cb3068 <__neorv32_rom_size+0xcaf068>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     b70:	0065acb7          	lui	s9,0x65a
     b74:	007f0c37          	lui	s8,0x7f0
     b78:	00986bb7          	lui	s7,0x986
     b7c:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     b80:	02e12023          	sw	a4,32(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     b84:	c1ad8d93          	addi	s11,s11,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     b88:	227d0d13          	addi	s10,s10,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     b8c:	834c8c93          	addi	s9,s9,-1996 # 659834 <__neorv32_rom_size+0x655834>
     b90:	e41c0c13          	addi	s8,s8,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     b94:	44eb8b93          	addi	s7,s7,1102 # 98644e <__neorv32_rom_size+0x98244e>
     b98:	02d12223          	sw	a3,36(sp)
     b9c:	88018713          	addi	a4,gp,-1920 # 80000080 <input_block>
     ba0:	02c12683          	lw	a3,44(sp)
     ba4:	01b788b3          	add	a7,a5,s11
     ba8:	01a78833          	add	a6,a5,s10
     bac:	00d78333          	add	t1,a5,a3
     bb0:	02412683          	lw	a3,36(sp)
     bb4:	01978533          	add	a0,a5,s9
     bb8:	018785b3          	add	a1,a5,s8
     bbc:	01778633          	add	a2,a5,s7
     bc0:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
     bc4:	0107de13          	srli	t3,a5,0x10
     bc8:	01035b13          	srli	s6,t1,0x10
     bcc:	0108da93          	srli	s5,a7,0x10
     bd0:	01085a13          	srli	s4,a6,0x10
     bd4:	01055293          	srli	t0,a0,0x10
     bd8:	0105df93          	srli	t6,a1,0x10
     bdc:	01065f13          	srli	t5,a2,0x10
     be0:	0106de93          	srli	t4,a3,0x10
     be4:	00fe4e33          	xor	t3,t3,a5
     be8:	006b4333          	xor	t1,s6,t1
     bec:	011ac8b3          	xor	a7,s5,a7
     bf0:	010a4833          	xor	a6,s4,a6
     bf4:	00a2c533          	xor	a0,t0,a0
     bf8:	00bfc5b3          	xor	a1,t6,a1
     bfc:	00cf4633          	xor	a2,t5,a2
     c00:	00dec6b3          	xor	a3,t4,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     c04:	42038a63          	beqz	t2,1038 <main+0x900>
            state *= UINT32_C(0x7feb352d);
     c08:	028e0f33          	mul	t5,t3,s0
     c0c:	02830eb3          	mul	t4,t1,s0
            state ^= state >> 15;
     c10:	00ff5e13          	srli	t3,t5,0xf
     c14:	01ee4e33          	xor	t3,t3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     c18:	018e5e13          	srli	t3,t3,0x18
            input[row * 8U + channel] = pixel == 0U
     c1c:	f80e0e13          	addi	t3,t3,-128
            state *= UINT32_C(0x7feb352d);
     c20:	02888f33          	mul	t5,a7,s0
            state ^= state >> 15;
     c24:	00fed313          	srli	t1,t4,0xf
     c28:	01d34333          	xor	t1,t1,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     c2c:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     c30:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     c34:	02880eb3          	mul	t4,a6,s0
            state ^= state >> 15;
     c38:	00ff5893          	srli	a7,t5,0xf
     c3c:	01e8c8b3          	xor	a7,a7,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     c40:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     c44:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     c48:	02850f33          	mul	t5,a0,s0
            state ^= state >> 15;
     c4c:	00fed813          	srli	a6,t4,0xf
     c50:	01d84833          	xor	a6,a6,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     c54:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     c58:	f8080813          	addi	a6,a6,-128
            state *= UINT32_C(0x7feb352d);
     c5c:	02858eb3          	mul	t4,a1,s0
            state ^= state >> 15;
     c60:	00ff5513          	srli	a0,t5,0xf
     c64:	01e54533          	xor	a0,a0,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     c68:	01855513          	srli	a0,a0,0x18
            input[row * 8U + channel] = pixel == 0U
     c6c:	f8050513          	addi	a0,a0,-128
            state *= UINT32_C(0x7feb352d);
     c70:	02860f33          	mul	t5,a2,s0
            state ^= state >> 15;
     c74:	00fed593          	srli	a1,t4,0xf
     c78:	01d5c5b3          	xor	a1,a1,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     c7c:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     c80:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     c84:	02868eb3          	mul	t4,a3,s0
            state ^= state >> 15;
     c88:	00ff5613          	srli	a2,t5,0xf
     c8c:	01e64633          	xor	a2,a2,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     c90:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     c94:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     c98:	00fed693          	srli	a3,t4,0xf
     c9c:	01d6c6b3          	xor	a3,a3,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     ca0:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     ca4:	f8068693          	addi	a3,a3,-128
     ca8:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     cac:	02012683          	lw	a3,32(sp)
            input[row * 8U + channel] = pixel == 0U
     cb0:	01c70023          	sb	t3,0(a4)
     cb4:	006700a3          	sb	t1,1(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     cb8:	00d787b3          	add	a5,a5,a3
     cbc:	02812683          	lw	a3,40(sp)
            input[row * 8U + channel] = pixel == 0U
     cc0:	01170123          	sb	a7,2(a4)
     cc4:	010701a3          	sb	a6,3(a4)
     cc8:	00a70223          	sb	a0,4(a4)
     ccc:	00b702a3          	sb	a1,5(a4)
     cd0:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     cd4:	00870713          	addi	a4,a4,8
     cd8:	00138393          	addi	t2,t2,1
     cdc:	ecd712e3          	bne	a4,a3,ba0 <main+0x468>
    const uint64_t value = neorv32_cpu_get_cycle();
     ce0:	46c000ef          	jal	114c <neorv32_cpu_get_cycle>
     ce4:	00050b13          	mv	s6,a0
     ce8:	02b12023          	sw	a1,32(sp)
     cec:	460000ef          	jal	114c <neorv32_cpu_get_cycle>
     cf0:	00050a93          	mv	s5,a0
     cf4:	02b12223          	sw	a1,36(sp)
     cf8:	454000ef          	jal	114c <neorv32_cpu_get_cycle>
     cfc:	00050b93          	mv	s7,a0
     d00:	00058d93          	mv	s11,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     d04:	809ff0ef          	jal	50c <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     d08:	444000ef          	jal	114c <neorv32_cpu_get_cycle>
     d0c:	00050c93          	mv	s9,a0
     d10:	04b12e23          	sw	a1,92(sp)
     d14:	438000ef          	jal	114c <neorv32_cpu_get_cycle>
     d18:	00050c13          	mv	s8,a0
     d1c:	00058d13          	mv	s10,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     d20:	ca0ff0ef          	jal	1c0 <layer_axi.constprop.0>
     d24:	00050a13          	mv	s4,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     d28:	424000ef          	jal	114c <neorv32_cpu_get_cycle>
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
            break;
        }
#endif
        if (polls == 0U) {
     d2c:	340a0863          	beqz	s4,107c <main+0x944>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d30:	05c12783          	lw	a5,92(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     d34:	41a586b3          	sub	a3,a1,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     d38:	02412703          	lw	a4,36(sp)
     d3c:	02012583          	lw	a1,32(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d40:	417c8bb3          	sub	s7,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     d44:	41850c33          	sub	s8,a0,s8
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d48:	017cb833          	sltu	a6,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     d4c:	01853533          	sltu	a0,a0,s8
        const uint64_t empty_cycles = read_cycles() - empty_start;
     d50:	416a8b33          	sub	s6,s5,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d54:	41b787b3          	sub	a5,a5,s11
        const uint64_t empty_cycles = read_cycles() - empty_start;
     d58:	016ab633          	sltu	a2,s5,s6
     d5c:	40b70733          	sub	a4,a4,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;
     d60:	410787b3          	sub	a5,a5,a6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     d64:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     d68:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     d6c:	000b8593          	mv	a1,s7
     d70:	00078613          	mv	a2,a5
     d74:	2ef6e663          	bltu	a3,a5,1060 <main+0x928>
     d78:	2ed78263          	beq	a5,a3,105c <main+0x924>
     d7c:	26c77463          	bgeu	a4,a2,fe4 <main+0x8ac>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     d80:	00eb6633          	or	a2,s6,a4
     d84:	26060463          	beqz	a2,fec <main+0x8b4>
     d88:	03012603          	lw	a2,48(sp)
     d8c:	fff64613          	not	a2,a2
     d90:	24071e63          	bnez	a4,fec <main+0x8b4>
     d94:	25666c63          	bltu	a2,s6,fec <main+0x8b4>
    timing->total += cycles;
     d98:	03012703          	lw	a4,48(sp)
     d9c:	01670733          	add	a4,a4,s6
     da0:	02e12823          	sw	a4,48(sp)
    if (cycles < timing->min) {
     da4:	03c12703          	lw	a4,60(sp)
     da8:	00eb7463          	bgeu	s6,a4,db0 <main+0x678>
     dac:	03612e23          	sw	s6,60(sp)
    if (cycles > timing->max) {
     db0:	04012703          	lw	a4,64(sp)
     db4:	01677463          	bgeu	a4,s6,dbc <main+0x684>
     db8:	05612023          	sw	s6,64(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     dbc:	00fbe733          	or	a4,s7,a5
     dc0:	22070663          	beqz	a4,fec <main+0x8b4>
     dc4:	03812703          	lw	a4,56(sp)
     dc8:	fff74713          	not	a4,a4
     dcc:	22079063          	bnez	a5,fec <main+0x8b4>
     dd0:	21776e63          	bltu	a4,s7,fec <main+0x8b4>
    timing->total += cycles;
     dd4:	03812783          	lw	a5,56(sp)
     dd8:	017787b3          	add	a5,a5,s7
     ddc:	02f12c23          	sw	a5,56(sp)
    if (cycles < timing->min) {
     de0:	04c12783          	lw	a5,76(sp)
     de4:	00fbf463          	bgeu	s7,a5,dec <main+0x6b4>
     de8:	05712623          	sw	s7,76(sp)
    if (cycles > timing->max) {
     dec:	05012783          	lw	a5,80(sp)
     df0:	0177f463          	bgeu	a5,s7,df8 <main+0x6c0>
     df4:	05712823          	sw	s7,80(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     df8:	00dc67b3          	or	a5,s8,a3
     dfc:	1e078863          	beqz	a5,fec <main+0x8b4>
     e00:	04412783          	lw	a5,68(sp)
     e04:	fff7c793          	not	a5,a5
     e08:	1e069263          	bnez	a3,fec <main+0x8b4>
     e0c:	1f87e063          	bltu	a5,s8,fec <main+0x8b4>
    timing->total += cycles;
     e10:	04412783          	lw	a5,68(sp)
     e14:	018787b3          	add	a5,a5,s8
     e18:	04f12223          	sw	a5,68(sp)
    if (cycles < timing->min) {
     e1c:	05812783          	lw	a5,88(sp)
     e20:	24fc6a63          	bltu	s8,a5,1074 <main+0x93c>
    if (cycles > timing->max) {
     e24:	05412783          	lw	a5,84(sp)
     e28:	2587e263          	bltu	a5,s8,106c <main+0x934>
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
     e2c:	04812783          	lw	a5,72(sp)
     e30:	01c12703          	lw	a4,28(sp)
     e34:	06412303          	lw	t1,100(sp)
     e38:	014787b3          	add	a5,a5,s4
     e3c:	04f12423          	sw	a5,72(sp)
        for (uint32_t i = 0; i < active_outputs; ++i) {
     e40:	06812e03          	lw	t3,104(sp)
     e44:	800007b7          	lui	a5,0x80000
     e48:	06c12e83          	lw	t4,108(sp)
     e4c:	04078793          	addi	a5,a5,64 # 80000040 <output_sw>
     e50:	00671893          	slli	a7,a4,0x6
     e54:	800005b7          	lui	a1,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     e58:	01000537          	lui	a0,0x1000
     e5c:	04078813          	addi	a6,a5,64
     e60:	40f888b3          	sub	a7,a7,a5
     e64:	00058593          	mv	a1,a1
     e68:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     e6c:	00078703          	lb	a4,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     e70:	00058683          	lb	a3,0(a1) # 80000000 <output_axi>
        for (uint32_t i = 0; i < active_outputs; ++i) {
     e74:	00158593          	addi	a1,a1,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     e78:	0ff77613          	zext.b	a2,a4
     e7c:	01264933          	xor	s2,a2,s2
     e80:	0ff6f613          	zext.b	a2,a3
     e84:	013649b3          	xor	s3,a2,s3
     e88:	02a90933          	mul	s2,s2,a0
     e8c:	02a989b3          	mul	s3,s3,a0
#ifdef VWW_CFU
            cfu_hash = hash_byte(cfu_hash, output_cfu[i]);
            cfu_mismatches += output_sw[i] != output_cfu[i];
#endif
            if (output_sw[i] != output_axi[i]) {
     e90:	00e68c63          	beq	a3,a4,ea8 <main+0x770>
                if (mismatches == 0U) {
     e94:	00049863          	bnez	s1,ea4 <main+0x76c>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
     e98:	00068313          	mv	t1,a3
                    first_sw = output_sw[i];
     e9c:	00070e13          	mv	t3,a4
                    first_mismatch = block * active_outputs + i;
     ea0:	01178eb3          	add	t4,a5,a7
                }
                ++mismatches;
     ea4:	00148493          	addi	s1,s1,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
     ea8:	00178793          	addi	a5,a5,1
     eac:	fd0790e3          	bne	a5,a6,e6c <main+0x734>
    for (; block < VWW_BLOCKS; ++block) {
     eb0:	01c12783          	lw	a5,28(sp)
     eb4:	06612223          	sw	t1,100(sp)
     eb8:	07c12423          	sw	t3,104(sp)
     ebc:	00178793          	addi	a5,a5,1
     ec0:	00f12e23          	sw	a5,28(sp)
     ec4:	01c12703          	lw	a4,28(sp)
     ec8:	07d12623          	sw	t4,108(sp)
     ecc:	24000793          	li	a5,576
     ed0:	c6f710e3          	bne	a4,a5,b30 <main+0x3f8>
     ed4:	00090813          	mv	a6,s2
     ed8:	000017b7          	lui	a5,0x1
     edc:	06012903          	lw	s2,96(sp)
     ee0:	90078793          	addi	a5,a5,-1792 # 900 <main+0x1c8>
     ee4:	02f12a23          	sw	a5,52(sp)
            }
        }
    }

    if (mismatches != 0U) {
     ee8:	12049463          	bnez	s1,1010 <main+0x8d8>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     eec:	04812783          	lw	a5,72(sp)
     ef0:	01c12403          	lw	s0,28(sp)
     ef4:	01c12683          	lw	a3,28(sp)
     ef8:	03412883          	lw	a7,52(sp)
     efc:	00f12423          	sw	a5,8(sp)
     f00:	01012023          	sw	a6,0(sp)
     f04:	03812783          	lw	a5,56(sp)
     f08:	04412803          	lw	a6,68(sp)
     f0c:	000025b7          	lui	a1,0x2
     f10:	01312223          	sw	s3,4(sp)
     f14:	00048713          	mv	a4,s1
     f18:	00040613          	mv	a2,s0
     f1c:	0b458593          	addi	a1,a1,180 # 20b4 <__fini_array_end+0x54>
     f20:	00669693          	slli	a3,a3,0x6
     f24:	fff50537          	lui	a0,0xfff50
     f28:	070010ef          	jal	1f98 <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
     f2c:	05412783          	lw	a5,84(sp)
     f30:	05812703          	lw	a4,88(sp)
     f34:	05012683          	lw	a3,80(sp)
     f38:	04c12603          	lw	a2,76(sp)
     f3c:	000025b7          	lui	a1,0x2
     f40:	0dc58593          	addi	a1,a1,220 # 20dc <__fini_array_end+0x7c>
     f44:	fff50537          	lui	a0,0xfff50
     f48:	050010ef          	jal	1f98 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
     f4c:	04012703          	lw	a4,64(sp)
     f50:	03c12683          	lw	a3,60(sp)
     f54:	03012603          	lw	a2,48(sp)
     f58:	000025b7          	lui	a1,0x2
     f5c:	0f858593          	addi	a1,a1,248 # 20f8 <__fini_array_end+0x98>
     f60:	fff50537          	lui	a0,0xfff50
     f64:	034010ef          	jal	1f98 <neorv32_uart_printf>
#ifdef VWW_PACKED_INT8
    neorv32_uart0_printf("VWW_PACKED_INT8,%u,%u\n", config_cycles, 4U * QUANT_CONFIG_WORDS);
     f68:	000025b7          	lui	a1,0x2
     f6c:	00090613          	mv	a2,s2
     f70:	0c400693          	li	a3,196
     f74:	10c58593          	addi	a1,a1,268 # 210c <__fini_array_end+0xac>
     f78:	fff50537          	lui	a0,0xfff50
     f7c:	01c010ef          	jal	1f98 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_CFU_RESULT,%u,%u,%u,%u,%u,%u,%u\n",
                         cfu.total, cfu_setup, cfu.min, cfu.max, cfu_hash,
                         cfu_mismatches, cfu_vectors);
    mismatches += cfu_mismatches;
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
     f80:	000025b7          	lui	a1,0x2
     f84:	12458593          	addi	a1,a1,292 # 2124 <__fini_array_end+0xc4>
     f88:	fff50537          	lui	a0,0xfff50
     f8c:	419000ef          	jal	1ba4 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     f90:	80000537          	lui	a0,0x80000
     f94:	1cc000ef          	jal	1160 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
}
     f98:	0ac12083          	lw	ra,172(sp)
    return block != VWW_BLOCKS || mismatches != 0U;
     f9c:	dc040513          	addi	a0,s0,-576
}
     fa0:	0a812403          	lw	s0,168(sp)
    return block != VWW_BLOCKS || mismatches != 0U;
     fa4:	009034b3          	snez	s1,s1
     fa8:	00a03533          	snez	a0,a0
}
     fac:	0a012903          	lw	s2,160(sp)
     fb0:	09c12983          	lw	s3,156(sp)
     fb4:	09812a03          	lw	s4,152(sp)
     fb8:	09412a83          	lw	s5,148(sp)
     fbc:	09012b03          	lw	s6,144(sp)
     fc0:	08c12b83          	lw	s7,140(sp)
     fc4:	08812c03          	lw	s8,136(sp)
     fc8:	08412c83          	lw	s9,132(sp)
     fcc:	08012d03          	lw	s10,128(sp)
     fd0:	07c12d83          	lw	s11,124(sp)
     fd4:	00956533          	or	a0,a0,s1
     fd8:	0a412483          	lw	s1,164(sp)
     fdc:	0b010113          	addi	sp,sp,176
     fe0:	00008067          	ret
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     fe4:	00e61463          	bne	a2,a4,fec <main+0x8b4>
     fe8:	d8bb6ce3          	bltu	s6,a1,d80 <main+0x648>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
     fec:	01c12603          	lw	a2,28(sp)
     ff0:	000025b7          	lui	a1,0x2
     ff4:	07858593          	addi	a1,a1,120 # 2078 <__fini_array_end+0x18>
     ff8:	fff50537          	lui	a0,0xfff50
     ffc:	03212023          	sw	s2,32(sp)
    1000:	06012903          	lw	s2,96(sp)
    1004:	795000ef          	jal	1f98 <neorv32_uart_printf>
            break;
    1008:	02012803          	lw	a6,32(sp)
    if (mismatches != 0U) {
    100c:	ee0480e3          	beqz	s1,eec <main+0x7b4>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    1010:	06412703          	lw	a4,100(sp)
    1014:	06812683          	lw	a3,104(sp)
    1018:	06c12603          	lw	a2,108(sp)
    101c:	000025b7          	lui	a1,0x2
    1020:	09458593          	addi	a1,a1,148 # 2094 <__fini_array_end+0x34>
    1024:	fff50537          	lui	a0,0xfff50
    1028:	03012023          	sw	a6,32(sp)
    102c:	76d000ef          	jal	1f98 <neorv32_uart_printf>
    1030:	02012803          	lw	a6,32(sp)
    1034:	eb9ff06f          	j	eec <main+0x7b4>
            input[row * 8U + channel] = pixel == 0U
    1038:	f8000e13          	li	t3,-128
    103c:	000e0313          	mv	t1,t3
    1040:	000e0893          	mv	a7,t3
    1044:	000e0813          	mv	a6,t3
    1048:	000e0513          	mv	a0,t3
    104c:	000e0593          	mv	a1,t3
    1050:	000e0613          	mv	a2,t3
    1054:	000e0693          	mv	a3,t3
    1058:	c51ff06f          	j	ca8 <main+0x570>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    105c:	d37c70e3          	bgeu	s8,s7,d7c <main+0x644>
    1060:	000c0593          	mv	a1,s8
    1064:	00068613          	mv	a2,a3
    1068:	d15ff06f          	j	d7c <main+0x644>
    if (cycles > timing->max) {
    106c:	05812a23          	sw	s8,84(sp)
    1070:	dbdff06f          	j	e2c <main+0x6f4>
    if (cycles < timing->min) {
    1074:	05812c23          	sw	s8,88(sp)
    1078:	dadff06f          	j	e24 <main+0x6ec>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    107c:	01c12603          	lw	a2,28(sp)
    1080:	000025b7          	lui	a1,0x2
    1084:	06058593          	addi	a1,a1,96 # 2060 <__fini_array_end>
    1088:	fff50537          	lui	a0,0xfff50
    108c:	03212023          	sw	s2,32(sp)
    1090:	06012903          	lw	s2,96(sp)
    1094:	705000ef          	jal	1f98 <neorv32_uart_printf>
            break;
    1098:	02012803          	lw	a6,32(sp)
    109c:	e4dff06f          	j	ee8 <main+0x7b0>

000010a0 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    10a0:	000027b7          	lui	a5,0x2
    10a4:	13478793          	addi	a5,a5,308 # 2134 <__fini_array_end+0xd4>
    10a8:	0047a683          	lw	a3,4(a5)
    10ac:	0087a703          	lw	a4,8(a5)
    10b0:	0007a803          	lw	a6,0(a5)
    10b4:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    10b8:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    10bc:	00d12823          	sw	a3,16(sp)
    10c0:	00e12a23          	sw	a4,20(sp)
    10c4:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    10c8:	00012e23          	sw	zero,28(sp)
    10cc:	02012023          	sw	zero,32(sp)
    10d0:	02012223          	sw	zero,36(sp)
    10d4:	02012423          	sw	zero,40(sp)
    10d8:	02012623          	sw	zero,44(sp)
    10dc:	02012823          	sw	zero,48(sp)
    10e0:	02012a23          	sw	zero,52(sp)
    10e4:	02012c23          	sw	zero,56(sp)
    10e8:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    10ec:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    10f0:	ffe60693          	addi	a3,a2,-2
    10f4:	00e00793          	li	a5,14
    10f8:	03f10713          	addi	a4,sp,63
    10fc:	04d7e263          	bltu	a5,a3,1140 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1100:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1104:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    1108:	00058693          	mv	a3,a1
    num /= base;
    110c:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1110:	00f107b3          	add	a5,sp,a5
    1114:	00c7c783          	lbu	a5,12(a5)
    1118:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    111c:	fec6f2e3          	bgeu	a3,a2,1100 <neorv32_aux_itoa+0x60>
    1120:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1124:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1128:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    112c:	00070663          	beqz	a4,1138 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1130:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    1134:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1138:	04010713          	addi	a4,sp,64
    113c:	fef714e3          	bne	a4,a5,1124 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1140:	00050023          	sb	zero,0(a0)
}
    1144:	04010113          	addi	sp,sp,64
    1148:	00008067          	ret

0000114c <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    114c:	c80027f3          	rdcycleh	a5
    1150:	c0002573          	rdcycle	a0
    1154:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    1158:	fef59ae3          	bne	a1,a5,114c <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    115c:	00008067          	ret

00001160 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1160:	fffc07b7          	lui	a5,0xfffc0
    1164:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    1168:	00008067          	ret

0000116c <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    116c:	34011073          	csrw	mscratch,sp
    1170:	f8010113          	addi	sp,sp,-128
    1174:	00112223          	sw	ra,4(sp)
    1178:	340110f3          	csrrw	ra,mscratch,sp
    117c:	00112423          	sw	ra,8(sp)
    1180:	00312623          	sw	gp,12(sp)
    1184:	00412823          	sw	tp,16(sp)
    1188:	00512a23          	sw	t0,20(sp)
    118c:	00612c23          	sw	t1,24(sp)
    1190:	00712e23          	sw	t2,28(sp)
    1194:	02812023          	sw	s0,32(sp)
    1198:	02912223          	sw	s1,36(sp)
    119c:	02a12423          	sw	a0,40(sp)
    11a0:	02b12623          	sw	a1,44(sp)
    11a4:	02c12823          	sw	a2,48(sp)
    11a8:	02d12a23          	sw	a3,52(sp)
    11ac:	02e12c23          	sw	a4,56(sp)
    11b0:	02f12e23          	sw	a5,60(sp)
    11b4:	05012023          	sw	a6,64(sp)
    11b8:	05112223          	sw	a7,68(sp)
    11bc:	05212423          	sw	s2,72(sp)
    11c0:	05312623          	sw	s3,76(sp)
    11c4:	05412823          	sw	s4,80(sp)
    11c8:	05512a23          	sw	s5,84(sp)
    11cc:	05612c23          	sw	s6,88(sp)
    11d0:	05712e23          	sw	s7,92(sp)
    11d4:	07812023          	sw	s8,96(sp)
    11d8:	07912223          	sw	s9,100(sp)
    11dc:	07a12423          	sw	s10,104(sp)
    11e0:	07b12623          	sw	s11,108(sp)
    11e4:	07c12823          	sw	t3,112(sp)
    11e8:	07d12a23          	sw	t4,116(sp)
    11ec:	07e12c23          	sw	t5,120(sp)
    11f0:	07f12e23          	sw	t6,124(sp)
    11f4:	34202573          	csrr	a0,mcause
    11f8:	01855593          	srli	a1,a0,0x18
    11fc:	01f57613          	andi	a2,a0,31
    1200:	00261613          	slli	a2,a2,0x2
    1204:	00b60633          	add	a2,a2,a1
    1208:	7ffff517          	auipc	a0,0x7ffff
    120c:	ed850513          	addi	a0,a0,-296 # 800000e0 <__neorv32_rte_vector_lut>
    1210:	00a60633          	add	a2,a2,a0
    1214:	00062603          	lw	a2,0(a2)
    1218:	000600e7          	jalr	a2
    121c:	34202573          	csrr	a0,mcause
    1220:	00054c63          	bltz	a0,1238 <__neorv32_rte_core+0xcc>
    1224:	00100593          	li	a1,1
    1228:	00b50863          	beq	a0,a1,1238 <__neorv32_rte_core+0xcc>
    122c:	341025f3          	csrr	a1,mepc
    1230:	00458513          	addi	a0,a1,4
    1234:	34151073          	csrw	mepc,a0
    1238:	00412083          	lw	ra,4(sp)
    123c:	00c12183          	lw	gp,12(sp)
    1240:	01012203          	lw	tp,16(sp)
    1244:	01412283          	lw	t0,20(sp)
    1248:	01812303          	lw	t1,24(sp)
    124c:	01c12383          	lw	t2,28(sp)
    1250:	02012403          	lw	s0,32(sp)
    1254:	02412483          	lw	s1,36(sp)
    1258:	02812503          	lw	a0,40(sp)
    125c:	02c12583          	lw	a1,44(sp)
    1260:	03012603          	lw	a2,48(sp)
    1264:	03412683          	lw	a3,52(sp)
    1268:	03812703          	lw	a4,56(sp)
    126c:	03c12783          	lw	a5,60(sp)
    1270:	04012803          	lw	a6,64(sp)
    1274:	04412883          	lw	a7,68(sp)
    1278:	04812903          	lw	s2,72(sp)
    127c:	04c12983          	lw	s3,76(sp)
    1280:	05012a03          	lw	s4,80(sp)
    1284:	05412a83          	lw	s5,84(sp)
    1288:	05812b03          	lw	s6,88(sp)
    128c:	05c12b83          	lw	s7,92(sp)
    1290:	06012c03          	lw	s8,96(sp)
    1294:	06412c83          	lw	s9,100(sp)
    1298:	06812d03          	lw	s10,104(sp)
    129c:	06c12d83          	lw	s11,108(sp)
    12a0:	07012e03          	lw	t3,112(sp)
    12a4:	07412e83          	lw	t4,116(sp)
    12a8:	07812f03          	lw	t5,120(sp)
    12ac:	07c12f83          	lw	t6,124(sp)
    12b0:	00812103          	lw	sp,8(sp)
    12b4:	30200073          	mret

000012b8 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    12b8:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12bc:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    12c0:	02112e23          	sw	ra,60(sp)
    12c4:	02812c23          	sw	s0,56(sp)
    12c8:	02912a23          	sw	s1,52(sp)
    12cc:	03212823          	sw	s2,48(sp)
    12d0:	03312623          	sw	s3,44(sp)
    12d4:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12d8:	7f0000ef          	jal	1ac8 <neorv32_uart_available>
    12dc:	0c051463          	bnez	a0,13a4 <__neorv32_rte_panic+0xec>
    12e0:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    12e4:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12e8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    12ec:	08078e63          	beqz	a5,1388 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    12f0:	7d8000ef          	jal	1ac8 <neorv32_uart_available>
    12f4:	0c051263          	bnez	a0,13b8 <__neorv32_rte_panic+0x100>
    12f8:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    12fc:	00b7d713          	srli	a4,a5,0xb
    1300:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1304:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1308:	04070263          	beqz	a4,134c <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    130c:	7bc000ef          	jal	1ac8 <neorv32_uart_available>
    1310:	0a051e63          	bnez	a0,13cc <__neorv32_rte_panic+0x114>
    1314:	34202973          	csrr	s2,mcause
  switch (cause) {
    1318:	00b00793          	li	a5,11
    131c:	0527fa63          	bgeu	a5,s2,1370 <__neorv32_rte_panic+0xb8>
    1320:	800007b7          	lui	a5,0x80000
    1324:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    1328:	00f907b3          	add	a5,s2,a5
    132c:	01c00713          	li	a4,28
    1330:	0af76863          	bltu	a4,a5,13e0 <__neorv32_rte_panic+0x128>
    1334:	00002737          	lui	a4,0x2
    1338:	00279793          	slli	a5,a5,0x2
    133c:	53c70713          	addi	a4,a4,1340 # 253c <vww_weights+0x80>
    1340:	00e787b3          	add	a5,a5,a4
    1344:	0007a783          	lw	a5,0(a5)
    1348:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    134c:	77c000ef          	jal	1ac8 <neorv32_uart_available>
    1350:	fc0502e3          	beqz	a0,1314 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1354:	000025b7          	lui	a1,0x2
    1358:	17858593          	addi	a1,a1,376 # 2178 <__fini_array_end+0x118>
    135c:	fff50537          	lui	a0,0xfff50
    1360:	045000ef          	jal	1ba4 <neorv32_uart_puts>
    1364:	34202973          	csrr	s2,mcause
  switch (cause) {
    1368:	00b00793          	li	a5,11
    136c:	fb27eae3          	bltu	a5,s2,1320 <__neorv32_rte_panic+0x68>
    1370:	00002737          	lui	a4,0x2
    1374:	5b070713          	addi	a4,a4,1456 # 25b0 <vww_weights+0xf4>
    1378:	00291793          	slli	a5,s2,0x2
    137c:	00e787b3          	add	a5,a5,a4
    1380:	0007a783          	lw	a5,0(a5)
    1384:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1388:	740000ef          	jal	1ac8 <neorv32_uart_available>
    138c:	f60506e3          	beqz	a0,12f8 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1390:	000025b7          	lui	a1,0x2
    1394:	16c58593          	addi	a1,a1,364 # 216c <__fini_array_end+0x10c>
    1398:	fff50537          	lui	a0,0xfff50
    139c:	009000ef          	jal	1ba4 <neorv32_uart_puts>
    13a0:	f59ff06f          	j	12f8 <__neorv32_rte_panic+0x40>
    13a4:	000025b7          	lui	a1,0x2
    13a8:	14858593          	addi	a1,a1,328 # 2148 <__fini_array_end+0xe8>
    13ac:	fff50537          	lui	a0,0xfff50
    13b0:	7f4000ef          	jal	1ba4 <neorv32_uart_puts>
    13b4:	f2dff06f          	j	12e0 <__neorv32_rte_panic+0x28>
    13b8:	000025b7          	lui	a1,0x2
    13bc:	16458593          	addi	a1,a1,356 # 2164 <__fini_array_end+0x104>
    13c0:	fff50537          	lui	a0,0xfff50
    13c4:	7e0000ef          	jal	1ba4 <neorv32_uart_puts>
    13c8:	f31ff06f          	j	12f8 <__neorv32_rte_panic+0x40>
    13cc:	000025b7          	lui	a1,0x2
    13d0:	17458593          	addi	a1,a1,372 # 2174 <__fini_array_end+0x114>
    13d4:	fff50537          	lui	a0,0xfff50
    13d8:	7cc000ef          	jal	1ba4 <neorv32_uart_puts>
    13dc:	f39ff06f          	j	1314 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13e0:	fff50537          	lui	a0,0xfff50
    13e4:	6e4000ef          	jal	1ac8 <neorv32_uart_available>
    13e8:	62051a63          	bnez	a0,1a1c <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    13ec:	00002437          	lui	s0,0x2
    13f0:	45840413          	addi	s0,s0,1112 # 2458 <__fini_array_end+0x3f8>
    13f4:	00042583          	lw	a1,0(s0)
    13f8:	00442603          	lw	a2,4(s0)
    13fc:	00842683          	lw	a3,8(s0)
    1400:	00c42703          	lw	a4,12(s0)
    1404:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1408:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    140c:	00b12623          	sw	a1,12(sp)
    1410:	00c12823          	sw	a2,16(sp)
    1414:	00d12a23          	sw	a3,20(sp)
    1418:	00e12c23          	sw	a4,24(sp)
    141c:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1420:	6a8000ef          	jal	1ac8 <neorv32_uart_available>
    1424:	50051a63          	bnez	a0,1938 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1428:	00100993          	li	s3,1
    142c:	0480006f          	j	1474 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1430:	fff50537          	lui	a0,0xfff50
    1434:	00002437          	lui	s0,0x2
    1438:	690000ef          	jal	1ac8 <neorv32_uart_available>
    143c:	45840413          	addi	s0,s0,1112 # 2458 <__fini_array_end+0x3f8>
    1440:	fe0504e3          	beqz	a0,1428 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1444:	000025b7          	lui	a1,0x2
    1448:	1ac58593          	addi	a1,a1,428 # 21ac <__fini_array_end+0x14c>
    144c:	fff50537          	lui	a0,0xfff50
    1450:	754000ef          	jal	1ba4 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1454:	00100993          	li	s3,1
    1458:	01c0006f          	j	1474 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    145c:	fff50537          	lui	a0,0xfff50
    1460:	668000ef          	jal	1ac8 <neorv32_uart_available>
    1464:	5e051063          	bnez	a0,1a44 <__neorv32_rte_panic_halt+0x4a8>
    1468:	00002437          	lui	s0,0x2
    146c:	45840413          	addi	s0,s0,1112 # 2458 <__fini_array_end+0x3f8>
  uint32_t fatal = 0;
    1470:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1474:	fff50537          	lui	a0,0xfff50
    1478:	650000ef          	jal	1ac8 <neorv32_uart_available>
    147c:	56051263          	bnez	a0,19e0 <__neorv32_rte_panic_halt+0x444>
    1480:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1484:	00042583          	lw	a1,0(s0)
    1488:	00442603          	lw	a2,4(s0)
    148c:	00842683          	lw	a3,8(s0)
    1490:	00c42703          	lw	a4,12(s0)
    1494:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1498:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    149c:	00b12623          	sw	a1,12(sp)
    14a0:	00c12823          	sw	a2,16(sp)
    14a4:	00d12a23          	sw	a3,20(sp)
    14a8:	00e12c23          	sw	a4,24(sp)
    14ac:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b0:	618000ef          	jal	1ac8 <neorv32_uart_available>
    14b4:	4e051063          	bnez	a0,1994 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14b8:	fff50537          	lui	a0,0xfff50
    14bc:	60c000ef          	jal	1ac8 <neorv32_uart_available>
    14c0:	4c051063          	bnez	a0,1980 <__neorv32_rte_panic_halt+0x3e4>
    14c4:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    14c8:	00042583          	lw	a1,0(s0)
    14cc:	00442603          	lw	a2,4(s0)
    14d0:	00842683          	lw	a3,8(s0)
    14d4:	00c42703          	lw	a4,12(s0)
    14d8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14dc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    14e0:	00b12623          	sw	a1,12(sp)
    14e4:	00c12823          	sw	a2,16(sp)
    14e8:	00d12a23          	sw	a3,20(sp)
    14ec:	00e12c23          	sw	a4,24(sp)
    14f0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14f4:	5d4000ef          	jal	1ac8 <neorv32_uart_available>
    14f8:	02051c63          	bnez	a0,1530 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    14fc:	06094c63          	bltz	s2,1574 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1500:	08099863          	bnez	s3,1590 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1504:	fff50537          	lui	a0,0xfff50
    1508:	5c0000ef          	jal	1ac8 <neorv32_uart_available>
    150c:	0a051263          	bnez	a0,15b0 <__neorv32_rte_panic_halt+0x14>
}
    1510:	03c12083          	lw	ra,60(sp)
    1514:	03812403          	lw	s0,56(sp)
    1518:	03412483          	lw	s1,52(sp)
    151c:	03012903          	lw	s2,48(sp)
    1520:	02c12983          	lw	s3,44(sp)
    1524:	02812a03          	lw	s4,40(sp)
    1528:	04010113          	addi	sp,sp,64
    152c:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1530:	03000593          	li	a1,48
    1534:	fff50537          	lui	a0,0xfff50
    1538:	658000ef          	jal	1b90 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    153c:	07800593          	li	a1,120
    1540:	fff50537          	lui	a0,0xfff50
    1544:	64c000ef          	jal	1b90 <neorv32_uart_putc>
    1548:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    154c:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1550:	0084d7b3          	srl	a5,s1,s0
    1554:	00f7f793          	andi	a5,a5,15
    1558:	00f107b3          	add	a5,sp,a5
    155c:	00c7c583          	lbu	a1,12(a5)
    1560:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1564:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1568:	628000ef          	jal	1b90 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    156c:	ff4412e3          	bne	s0,s4,1550 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1570:	f80958e3          	bgez	s2,1500 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1574:	fff50537          	lui	a0,0xfff50
    1578:	550000ef          	jal	1ac8 <neorv32_uart_available>
    157c:	48051663          	bnez	a0,1a08 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1580:	00100793          	li	a5,1
    1584:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1588:	3047b073          	csrc	mie,a5
  if (fatal) {
    158c:	f6098ce3          	beqz	s3,1504 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1590:	fff50537          	lui	a0,0xfff50
    1594:	534000ef          	jal	1ac8 <neorv32_uart_available>
    1598:	44051e63          	bnez	a0,19f4 <__neorv32_rte_panic_halt+0x458>

0000159c <__neorv32_rte_panic_halt>:
    asm volatile (
    159c:	10500073          	wfi
    15a0:	ffdff06f          	j	159c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a4:	fff50537          	lui	a0,0xfff50
    15a8:	520000ef          	jal	1ac8 <neorv32_uart_available>
    15ac:	f60502e3          	beqz	a0,1510 <__neorv32_rte_panic+0x258>
}
    15b0:	03812403          	lw	s0,56(sp)
    15b4:	03c12083          	lw	ra,60(sp)
    15b8:	03412483          	lw	s1,52(sp)
    15bc:	03012903          	lw	s2,48(sp)
    15c0:	02c12983          	lw	s3,44(sp)
    15c4:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    15c8:	000025b7          	lui	a1,0x2
    15cc:	43c58593          	addi	a1,a1,1084 # 243c <__fini_array_end+0x3dc>
    15d0:	fff50537          	lui	a0,0xfff50
}
    15d4:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    15d8:	5cc0006f          	j	1ba4 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15dc:	fff50537          	lui	a0,0xfff50
    15e0:	4e8000ef          	jal	1ac8 <neorv32_uart_available>
    15e4:	44051663          	bnez	a0,1a30 <__neorv32_rte_panic_halt+0x494>
    15e8:	00002437          	lui	s0,0x2
    15ec:	45840413          	addi	s0,s0,1112 # 2458 <__fini_array_end+0x3f8>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    15f0:	00090993          	mv	s3,s2
    15f4:	e81ff06f          	j	1474 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f8:	fff50537          	lui	a0,0xfff50
    15fc:	4cc000ef          	jal	1ac8 <neorv32_uart_available>
    1600:	e60504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1604:	000025b7          	lui	a1,0x2
    1608:	21058593          	addi	a1,a1,528 # 2210 <__fini_array_end+0x1b0>
    160c:	fff50537          	lui	a0,0xfff50
    1610:	594000ef          	jal	1ba4 <neorv32_uart_puts>
    1614:	e55ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1618:	fff50537          	lui	a0,0xfff50
    161c:	4ac000ef          	jal	1ac8 <neorv32_uart_available>
    1620:	e40504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1624:	000025b7          	lui	a1,0x2
    1628:	1e458593          	addi	a1,a1,484 # 21e4 <__fini_array_end+0x184>
    162c:	fff50537          	lui	a0,0xfff50
    1630:	574000ef          	jal	1ba4 <neorv32_uart_puts>
    1634:	e35ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1638:	fff50537          	lui	a0,0xfff50
    163c:	48c000ef          	jal	1ac8 <neorv32_uart_available>
    1640:	e20504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1644:	000025b7          	lui	a1,0x2
    1648:	1fc58593          	addi	a1,a1,508 # 21fc <__fini_array_end+0x19c>
    164c:	fff50537          	lui	a0,0xfff50
    1650:	554000ef          	jal	1ba4 <neorv32_uart_puts>
    1654:	e15ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1658:	fff50537          	lui	a0,0xfff50
    165c:	46c000ef          	jal	1ac8 <neorv32_uart_available>
    1660:	e00504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1664:	000025b7          	lui	a1,0x2
    1668:	1cc58593          	addi	a1,a1,460 # 21cc <__fini_array_end+0x16c>
    166c:	fff50537          	lui	a0,0xfff50
    1670:	534000ef          	jal	1ba4 <neorv32_uart_puts>
    1674:	df5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1678:	fff50537          	lui	a0,0xfff50
    167c:	44c000ef          	jal	1ac8 <neorv32_uart_available>
    1680:	de0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1684:	000025b7          	lui	a1,0x2
    1688:	24058593          	addi	a1,a1,576 # 2240 <__fini_array_end+0x1e0>
    168c:	fff50537          	lui	a0,0xfff50
    1690:	514000ef          	jal	1ba4 <neorv32_uart_puts>
    1694:	dd5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1698:	fff50537          	lui	a0,0xfff50
    169c:	42c000ef          	jal	1ac8 <neorv32_uart_available>
    16a0:	dc0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16a4:	000025b7          	lui	a1,0x2
    16a8:	26058593          	addi	a1,a1,608 # 2260 <__fini_array_end+0x200>
    16ac:	fff50537          	lui	a0,0xfff50
    16b0:	4f4000ef          	jal	1ba4 <neorv32_uart_puts>
    16b4:	db5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16b8:	fff50537          	lui	a0,0xfff50
    16bc:	40c000ef          	jal	1ac8 <neorv32_uart_available>
    16c0:	da0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16c4:	000025b7          	lui	a1,0x2
    16c8:	22c58593          	addi	a1,a1,556 # 222c <__fini_array_end+0x1cc>
    16cc:	fff50537          	lui	a0,0xfff50
    16d0:	4d4000ef          	jal	1ba4 <neorv32_uart_puts>
    16d4:	d95ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16d8:	fff50537          	lui	a0,0xfff50
    16dc:	3ec000ef          	jal	1ac8 <neorv32_uart_available>
    16e0:	d80504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16e4:	000025b7          	lui	a1,0x2
    16e8:	2ac58593          	addi	a1,a1,684 # 22ac <__fini_array_end+0x24c>
    16ec:	fff50537          	lui	a0,0xfff50
    16f0:	4b4000ef          	jal	1ba4 <neorv32_uart_puts>
    16f4:	d75ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16f8:	fff50537          	lui	a0,0xfff50
    16fc:	3cc000ef          	jal	1ac8 <neorv32_uart_available>
    1700:	d60504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1704:	000025b7          	lui	a1,0x2
    1708:	29858593          	addi	a1,a1,664 # 2298 <__fini_array_end+0x238>
    170c:	fff50537          	lui	a0,0xfff50
    1710:	494000ef          	jal	1ba4 <neorv32_uart_puts>
    1714:	d55ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1718:	fff50537          	lui	a0,0xfff50
    171c:	3ac000ef          	jal	1ac8 <neorv32_uart_available>
    1720:	d40504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1724:	000025b7          	lui	a1,0x2
    1728:	3c058593          	addi	a1,a1,960 # 23c0 <__fini_array_end+0x360>
    172c:	fff50537          	lui	a0,0xfff50
    1730:	474000ef          	jal	1ba4 <neorv32_uart_puts>
    1734:	d35ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1738:	fff50537          	lui	a0,0xfff50
    173c:	38c000ef          	jal	1ac8 <neorv32_uart_available>
    1740:	d20504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1744:	000025b7          	lui	a1,0x2
    1748:	2e858593          	addi	a1,a1,744 # 22e8 <__fini_array_end+0x288>
    174c:	fff50537          	lui	a0,0xfff50
    1750:	454000ef          	jal	1ba4 <neorv32_uart_puts>
    1754:	d15ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1758:	fff50537          	lui	a0,0xfff50
    175c:	36c000ef          	jal	1ac8 <neorv32_uart_available>
    1760:	d00504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1764:	000025b7          	lui	a1,0x2
    1768:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x350>
    176c:	fff50537          	lui	a0,0xfff50
    1770:	434000ef          	jal	1ba4 <neorv32_uart_puts>
    1774:	cf5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1778:	fff50537          	lui	a0,0xfff50
    177c:	34c000ef          	jal	1ac8 <neorv32_uart_available>
    1780:	ce0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1784:	000025b7          	lui	a1,0x2
    1788:	2d858593          	addi	a1,a1,728 # 22d8 <__fini_array_end+0x278>
    178c:	fff50537          	lui	a0,0xfff50
    1790:	414000ef          	jal	1ba4 <neorv32_uart_puts>
    1794:	cd5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1798:	fff50537          	lui	a0,0xfff50
    179c:	32c000ef          	jal	1ac8 <neorv32_uart_available>
    17a0:	cc0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17a4:	000025b7          	lui	a1,0x2
    17a8:	2c458593          	addi	a1,a1,708 # 22c4 <__fini_array_end+0x264>
    17ac:	fff50537          	lui	a0,0xfff50
    17b0:	3f4000ef          	jal	1ba4 <neorv32_uart_puts>
    17b4:	cb5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	30c000ef          	jal	1ac8 <neorv32_uart_available>
    17c0:	ca0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17c4:	000025b7          	lui	a1,0x2
    17c8:	39c58593          	addi	a1,a1,924 # 239c <__fini_array_end+0x33c>
    17cc:	fff50537          	lui	a0,0xfff50
    17d0:	3d4000ef          	jal	1ba4 <neorv32_uart_puts>
    17d4:	c95ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d8:	fff50537          	lui	a0,0xfff50
    17dc:	2ec000ef          	jal	1ac8 <neorv32_uart_available>
    17e0:	c80504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17e4:	000025b7          	lui	a1,0x2
    17e8:	38c58593          	addi	a1,a1,908 # 238c <__fini_array_end+0x32c>
    17ec:	fff50537          	lui	a0,0xfff50
    17f0:	3b4000ef          	jal	1ba4 <neorv32_uart_puts>
    17f4:	c75ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17f8:	fff50537          	lui	a0,0xfff50
    17fc:	2cc000ef          	jal	1ac8 <neorv32_uart_available>
    1800:	c60504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1804:	000025b7          	lui	a1,0x2
    1808:	37c58593          	addi	a1,a1,892 # 237c <__fini_array_end+0x31c>
    180c:	fff50537          	lui	a0,0xfff50
    1810:	394000ef          	jal	1ba4 <neorv32_uart_puts>
    1814:	c55ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1818:	fff50537          	lui	a0,0xfff50
    181c:	2ac000ef          	jal	1ac8 <neorv32_uart_available>
    1820:	c40504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1824:	000025b7          	lui	a1,0x2
    1828:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x30c>
    182c:	fff50537          	lui	a0,0xfff50
    1830:	374000ef          	jal	1ba4 <neorv32_uart_puts>
    1834:	c35ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1838:	fff50537          	lui	a0,0xfff50
    183c:	28c000ef          	jal	1ac8 <neorv32_uart_available>
    1840:	c20504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1844:	000025b7          	lui	a1,0x2
    1848:	35c58593          	addi	a1,a1,860 # 235c <__fini_array_end+0x2fc>
    184c:	fff50537          	lui	a0,0xfff50
    1850:	354000ef          	jal	1ba4 <neorv32_uart_puts>
    1854:	c15ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1858:	fff50537          	lui	a0,0xfff50
    185c:	26c000ef          	jal	1ac8 <neorv32_uart_available>
    1860:	c00504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1864:	000025b7          	lui	a1,0x2
    1868:	34c58593          	addi	a1,a1,844 # 234c <__fini_array_end+0x2ec>
    186c:	fff50537          	lui	a0,0xfff50
    1870:	334000ef          	jal	1ba4 <neorv32_uart_puts>
    1874:	bf5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1878:	fff50537          	lui	a0,0xfff50
    187c:	24c000ef          	jal	1ac8 <neorv32_uart_available>
    1880:	be0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1884:	000025b7          	lui	a1,0x2
    1888:	33c58593          	addi	a1,a1,828 # 233c <__fini_array_end+0x2dc>
    188c:	fff50537          	lui	a0,0xfff50
    1890:	314000ef          	jal	1ba4 <neorv32_uart_puts>
    1894:	bd5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1898:	fff50537          	lui	a0,0xfff50
    189c:	22c000ef          	jal	1ac8 <neorv32_uart_available>
    18a0:	bc0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a4:	000025b7          	lui	a1,0x2
    18a8:	32c58593          	addi	a1,a1,812 # 232c <__fini_array_end+0x2cc>
    18ac:	fff50537          	lui	a0,0xfff50
    18b0:	2f4000ef          	jal	1ba4 <neorv32_uart_puts>
    18b4:	bb5ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b8:	fff50537          	lui	a0,0xfff50
    18bc:	20c000ef          	jal	1ac8 <neorv32_uart_available>
    18c0:	ba0504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c4:	000025b7          	lui	a1,0x2
    18c8:	31858593          	addi	a1,a1,792 # 2318 <__fini_array_end+0x2b8>
    18cc:	fff50537          	lui	a0,0xfff50
    18d0:	2d4000ef          	jal	1ba4 <neorv32_uart_puts>
    18d4:	b95ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18d8:	fff50537          	lui	a0,0xfff50
    18dc:	1ec000ef          	jal	1ac8 <neorv32_uart_available>
    18e0:	b80504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18e4:	000025b7          	lui	a1,0x2
    18e8:	30858593          	addi	a1,a1,776 # 2308 <__fini_array_end+0x2a8>
    18ec:	fff50537          	lui	a0,0xfff50
    18f0:	2b4000ef          	jal	1ba4 <neorv32_uart_puts>
    18f4:	b75ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	1cc000ef          	jal	1ac8 <neorv32_uart_available>
    1900:	b60504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1904:	000025b7          	lui	a1,0x2
    1908:	2f858593          	addi	a1,a1,760 # 22f8 <__fini_array_end+0x298>
    190c:	fff50537          	lui	a0,0xfff50
    1910:	294000ef          	jal	1ba4 <neorv32_uart_puts>
    1914:	b55ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1918:	fff50537          	lui	a0,0xfff50
    191c:	1ac000ef          	jal	1ac8 <neorv32_uart_available>
    1920:	b40504e3          	beqz	a0,1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1924:	000025b7          	lui	a1,0x2
    1928:	28058593          	addi	a1,a1,640 # 2280 <__fini_array_end+0x220>
    192c:	fff50537          	lui	a0,0xfff50
    1930:	274000ef          	jal	1ba4 <neorv32_uart_puts>
    1934:	b35ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1938:	03000593          	li	a1,48
    193c:	fff50537          	lui	a0,0xfff50
    1940:	250000ef          	jal	1b90 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1944:	07800593          	li	a1,120
    1948:	fff50537          	lui	a0,0xfff50
    194c:	244000ef          	jal	1b90 <neorv32_uart_putc>
    1950:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1954:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1958:	009957b3          	srl	a5,s2,s1
    195c:	00f7f793          	andi	a5,a5,15
    1960:	00f107b3          	add	a5,sp,a5
    1964:	00c7c583          	lbu	a1,12(a5)
    1968:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    196c:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1970:	220000ef          	jal	1b90 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1974:	ff3492e3          	bne	s1,s3,1958 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1978:	00100993          	li	s3,1
    197c:	af9ff06f          	j	1474 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1980:	000025b7          	lui	a1,0x2
    1984:	3ec58593          	addi	a1,a1,1004 # 23ec <__fini_array_end+0x38c>
    1988:	fff50537          	lui	a0,0xfff50
    198c:	218000ef          	jal	1ba4 <neorv32_uart_puts>
    1990:	b35ff06f          	j	14c4 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1994:	03000593          	li	a1,48
    1998:	fff50537          	lui	a0,0xfff50
    199c:	03512223          	sw	s5,36(sp)
    19a0:	1f0000ef          	jal	1b90 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    19a4:	07800593          	li	a1,120
    19a8:	fff50537          	lui	a0,0xfff50
    19ac:	1e4000ef          	jal	1b90 <neorv32_uart_putc>
    19b0:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    19b4:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19b8:	009a57b3          	srl	a5,s4,s1
    19bc:	00f7f793          	andi	a5,a5,15
    19c0:	00f107b3          	add	a5,sp,a5
    19c4:	00c7c583          	lbu	a1,12(a5)
    19c8:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    19cc:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19d0:	1c0000ef          	jal	1b90 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    19d4:	ff5492e3          	bne	s1,s5,19b8 <__neorv32_rte_panic_halt+0x41c>
    19d8:	02412a83          	lw	s5,36(sp)
    19dc:	addff06f          	j	14b8 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e0:	000025b7          	lui	a1,0x2
    19e4:	3e458593          	addi	a1,a1,996 # 23e4 <__fini_array_end+0x384>
    19e8:	fff50537          	lui	a0,0xfff50
    19ec:	1b8000ef          	jal	1ba4 <neorv32_uart_puts>
    19f0:	a91ff06f          	j	1480 <__neorv32_rte_panic+0x1c8>
    19f4:	000025b7          	lui	a1,0x2
    19f8:	40c58593          	addi	a1,a1,1036 # 240c <__fini_array_end+0x3ac>
    19fc:	fff50537          	lui	a0,0xfff50
    1a00:	1a4000ef          	jal	1ba4 <neorv32_uart_puts>
    1a04:	b99ff06f          	j	159c <__neorv32_rte_panic_halt>
    1a08:	000025b7          	lui	a1,0x2
    1a0c:	3f458593          	addi	a1,a1,1012 # 23f4 <__fini_array_end+0x394>
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	190000ef          	jal	1ba4 <neorv32_uart_puts>
    1a18:	b69ff06f          	j	1580 <__neorv32_rte_panic+0x2c8>
    1a1c:	000025b7          	lui	a1,0x2
    1a20:	3d058593          	addi	a1,a1,976 # 23d0 <__fini_array_end+0x370>
    1a24:	fff50537          	lui	a0,0xfff50
    1a28:	17c000ef          	jal	1ba4 <neorv32_uart_puts>
    1a2c:	9c1ff06f          	j	13ec <__neorv32_rte_panic+0x134>
    1a30:	000025b7          	lui	a1,0x2
    1a34:	17c58593          	addi	a1,a1,380 # 217c <__fini_array_end+0x11c>
    1a38:	fff50537          	lui	a0,0xfff50
    1a3c:	168000ef          	jal	1ba4 <neorv32_uart_puts>
    1a40:	ba9ff06f          	j	15e8 <__neorv32_rte_panic_halt+0x4c>
    1a44:	000025b7          	lui	a1,0x2
    1a48:	19858593          	addi	a1,a1,408 # 2198 <__fini_array_end+0x138>
    1a4c:	fff50537          	lui	a0,0xfff50
    1a50:	154000ef          	jal	1ba4 <neorv32_uart_puts>
    1a54:	a15ff06f          	j	1468 <__neorv32_rte_panic+0x1b0>

00001a58 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a58:	000027b7          	lui	a5,0x2
    1a5c:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x264>
    1a60:	30079073          	csrw	mstatus,a5
    1a64:	00000793          	li	a5,0
    1a68:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1a6c:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1a70:	04079063          	bnez	a5,1ab0 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a74:	000015b7          	lui	a1,0x1
    1a78:	80000637          	lui	a2,0x80000
    1a7c:	2b858593          	addi	a1,a1,696 # 12b8 <__neorv32_rte_panic>
    1a80:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1a84:	00000713          	li	a4,0
    1a88:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a8c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1a90:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a94:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1a98:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1a9c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1aa0:	00f607b3          	add	a5,a2,a5
    1aa4:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1aa8:	00170713          	addi	a4,a4,1
    1aac:	fea710e3          	bne	a4,a0,1a8c <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1ab0:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1ab4:	000017b7          	lui	a5,0x1
    1ab8:	16c78793          	addi	a5,a5,364 # 116c <__neorv32_rte_core>
    1abc:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1ac0:	30579073          	csrw	mtvec,a5
}
    1ac4:	00008067          	ret

00001ac8 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1ac8:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1acc:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1ad0:	02e50463          	beq	a0,a4,1af8 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1ad4:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1ad8:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1adc:	00e78463          	beq	a5,a4,1ae4 <neorv32_uart_available+0x1c>
  }
}
    1ae0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1ae4:	fffe07b7          	lui	a5,0xfffe0
    1ae8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1aec:	020007b7          	lui	a5,0x2000
    1af0:	00f57533          	and	a0,a0,a5
}
    1af4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1af8:	fffe07b7          	lui	a5,0xfffe0
    1afc:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1b00:	000207b7          	lui	a5,0x20
    1b04:	00f57533          	and	a0,a0,a5
    1b08:	00008067          	ret

00001b0c <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1b0c:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1b10:	fffe07b7          	lui	a5,0xfffe0
    1b14:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1b18:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1b1c:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1b20:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1b24:	3ff00593          	li	a1,1023
    1b28:	00f5ea63          	bltu	a1,a5,1b3c <neorv32_uart_setup+0x30>
    1b2c:	0300006f          	j	1b5c <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1b30:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1b34:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1b38:	00f5fe63          	bgeu	a1,a5,1b54 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1b3c:	ffe68713          	addi	a4,a3,-2
    1b40:	ffd77713          	andi	a4,a4,-3
    1b44:	fe0706e3          	beqz	a4,1b30 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1b48:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1b4c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1b50:	fef5e6e3          	bltu	a1,a5,1b3c <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1b54:	00369693          	slli	a3,a3,0x3
    1b58:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1b5c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1b60:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1b64:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1b68:	3ff7f793          	andi	a5,a5,1023
    1b6c:	00d66633          	or	a2,a2,a3
    1b70:	00679793          	slli	a5,a5,0x6
    1b74:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1b78:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1b7c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1b80:	00d50463          	beq	a0,a3,1b88 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1b84:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1b88:	00e52023          	sw	a4,0(a0)
}
    1b8c:	00008067          	ret

00001b90 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1b90:	00052783          	lw	a5,0(a0)
    1b94:	00c79713          	slli	a4,a5,0xc
    1b98:	fe075ce3          	bgez	a4,1b90 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1b9c:	00b52223          	sw	a1,4(a0)
}
    1ba0:	00008067          	ret

00001ba4 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1ba4:	0005c683          	lbu	a3,0(a1)
    1ba8:	02068863          	beqz	a3,1bd8 <neorv32_uart_puts+0x34>
    1bac:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bb0:	00d00813          	li	a6,13
    if (c == '\n') {
    1bb4:	00a00593          	li	a1,10
    1bb8:	02b68263          	beq	a3,a1,1bdc <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bbc:	00052783          	lw	a5,0(a0)
    1bc0:	00c79713          	slli	a4,a5,0xc
    1bc4:	fe075ce3          	bgez	a4,1bbc <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1bc8:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1bcc:	00064683          	lbu	a3,0(a2)
    1bd0:	00160613          	addi	a2,a2,1
    1bd4:	fe0692e3          	bnez	a3,1bb8 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1bd8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bdc:	00052783          	lw	a5,0(a0)
    1be0:	00c79713          	slli	a4,a5,0xc
    1be4:	fe075ce3          	bgez	a4,1bdc <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1be8:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1bec:	fd1ff06f          	j	1bbc <neorv32_uart_puts+0x18>

00001bf0 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1bf0:	fa010113          	addi	sp,sp,-96
    1bf4:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1bf8:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1bfc:	00012e23          	sw	zero,28(sp)
    1c00:	02012023          	sw	zero,32(sp)
    1c04:	02012223          	sw	zero,36(sp)
    1c08:	02012423          	sw	zero,40(sp)
    1c0c:	02012623          	sw	zero,44(sp)
    1c10:	02012823          	sw	zero,48(sp)
    1c14:	02012a23          	sw	zero,52(sp)
    1c18:	02012c23          	sw	zero,56(sp)
    1c1c:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1c20:	0a070e63          	beqz	a4,1cdc <neorv32_uart_vprintf+0xec>
    1c24:	05212823          	sw	s2,80(sp)
    1c28:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1c2c:	00002937          	lui	s2,0x2
      switch (c) {
    1c30:	000029b7          	lui	s3,0x2
    1c34:	04812c23          	sw	s0,88(sp)
    1c38:	04912a23          	sw	s1,84(sp)
    1c3c:	05412423          	sw	s4,72(sp)
    1c40:	00060813          	mv	a6,a2
    1c44:	05512223          	sw	s5,68(sp)
    1c48:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1c4c:	63990913          	addi	s2,s2,1593 # 2639 <_ctype_+0x1>
      switch (c) {
    1c50:	5e098993          	addi	s3,s3,1504 # 25e0 <vww_weights+0x124>
  while ((c = *format++)) {
    1c54:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1c58:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1c5c:	00a00a13          	li	s4,10
    if (c == '%') {
    1c60:	0c971063          	bne	a4,s1,1d20 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1c64:	0015c783          	lbu	a5,1(a1)
    1c68:	00100693          	li	a3,1
    1c6c:	00258a93          	addi	s5,a1,2
    1c70:	01278733          	add	a4,a5,s2
    1c74:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1c78:	00377713          	andi	a4,a4,3
    1c7c:	0cd70063          	beq	a4,a3,1d3c <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1c80:	02978063          	beq	a5,s1,1ca0 <neorv32_uart_vprintf+0xb0>
    1c84:	f9d78713          	addi	a4,a5,-99
    1c88:	01500693          	li	a3,21
    1c8c:	04e6ee63          	bltu	a3,a4,1ce8 <neorv32_uart_vprintf+0xf8>
    1c90:	00271713          	slli	a4,a4,0x2
    1c94:	01370733          	add	a4,a4,s3
    1c98:	00072703          	lw	a4,0(a4)
    1c9c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ca0:	00042783          	lw	a5,0(s0)
    1ca4:	00c79713          	slli	a4,a5,0xc
    1ca8:	fe075ce3          	bgez	a4,1ca0 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cac:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1cb0:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cb4:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1cb8:	0005c703          	lbu	a4,0(a1)
    1cbc:	00158613          	addi	a2,a1,1
    1cc0:	fa0710e3          	bnez	a4,1c60 <neorv32_uart_vprintf+0x70>
    1cc4:	05812403          	lw	s0,88(sp)
    1cc8:	05412483          	lw	s1,84(sp)
    1ccc:	05012903          	lw	s2,80(sp)
    1cd0:	04c12983          	lw	s3,76(sp)
    1cd4:	04812a03          	lw	s4,72(sp)
    1cd8:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1cdc:	05c12083          	lw	ra,92(sp)
    1ce0:	06010113          	addi	sp,sp,96
    1ce4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ce8:	00042703          	lw	a4,0(s0)
    1cec:	00c71693          	slli	a3,a4,0xc
    1cf0:	fe06dce3          	bgez	a3,1ce8 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cf4:	02500713          	li	a4,37
    1cf8:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cfc:	00042703          	lw	a4,0(s0)
    1d00:	00c71693          	slli	a3,a4,0xc
    1d04:	fe06dce3          	bgez	a3,1cfc <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d08:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1d0c:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1d10:	0005c703          	lbu	a4,0(a1)
    1d14:	00158613          	addi	a2,a1,1
    1d18:	fa0706e3          	beqz	a4,1cc4 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1d1c:	f49704e3          	beq	a4,s1,1c64 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1d20:	25470263          	beq	a4,s4,1f64 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d24:	00042783          	lw	a5,0(s0)
    1d28:	00c79693          	slli	a3,a5,0xc
    1d2c:	fe06dce3          	bgez	a3,1d24 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d30:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1d34:	00060593          	mv	a1,a2
    1d38:	fd9ff06f          	j	1d10 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1d3c:	02078793          	addi	a5,a5,32
      switch (c) {
    1d40:	0ff7f793          	zext.b	a5,a5
    1d44:	f3dff06f          	j	1c80 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1d48:	00082583          	lw	a1,0(a6)
    1d4c:	00480893          	addi	a7,a6,4
    1d50:	01000613          	li	a2,16
    1d54:	01c10513          	addi	a0,sp,28
    1d58:	01112623          	sw	a7,12(sp)
    1d5c:	b44ff0ef          	jal	10a0 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1d60:	01c10513          	addi	a0,sp,28
    1d64:	270000ef          	jal	1fd4 <strlen>
          while (i--) { // add leading zeros
    1d68:	00800793          	li	a5,8
    1d6c:	00c12883          	lw	a7,12(sp)
    1d70:	02f50663          	beq	a0,a5,1d9c <neorv32_uart_vprintf+0x1ac>
    1d74:	00700693          	li	a3,7
    1d78:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d7c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1d80:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d84:	00042783          	lw	a5,0(s0)
    1d88:	00c79713          	slli	a4,a5,0xc
    1d8c:	fe075ce3          	bgez	a4,1d84 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d90:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1d94:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1d98:	fec696e3          	bne	a3,a2,1d84 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1d9c:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1da0:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1da4:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1da8:	f60684e3          	beqz	a3,1d10 <neorv32_uart_vprintf+0x120>
    1dac:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1db0:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db4:	00d00513          	li	a0,13
    if (c == '\n') {
    1db8:	02b68663          	beq	a3,a1,1de4 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dbc:	00042783          	lw	a5,0(s0)
    1dc0:	00c79713          	slli	a4,a5,0xc
    1dc4:	fe075ce3          	bgez	a4,1dbc <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1dc8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dcc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1dd0:	fff64683          	lbu	a3,-1(a2)
    1dd4:	fe0692e3          	bnez	a3,1db8 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1dd8:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1ddc:	000a8593          	mv	a1,s5
    1de0:	f31ff06f          	j	1d10 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1de4:	00042783          	lw	a5,0(s0)
    1de8:	00c79713          	slli	a4,a5,0xc
    1dec:	fe075ce3          	bgez	a4,1de4 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1df0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1df4:	fc9ff06f          	j	1dbc <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1df8:	00082583          	lw	a1,0(a6)
    1dfc:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1e00:	1605ce63          	bltz	a1,1f7c <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1e04:	00a00613          	li	a2,10
    1e08:	01c10513          	addi	a0,sp,28
    1e0c:	01112623          	sw	a7,12(sp)
    1e10:	a90ff0ef          	jal	10a0 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1e14:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1e18:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1e1c:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1e20:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1e24:	ee0686e3          	beqz	a3,1d10 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1e28:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1e2c:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e30:	00d00513          	li	a0,13
    if (c == '\n') {
    1e34:	02b68263          	beq	a3,a1,1e58 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e38:	00042783          	lw	a5,0(s0)
    1e3c:	00c79713          	slli	a4,a5,0xc
    1e40:	fe075ce3          	bgez	a4,1e38 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1e44:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e48:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1e4c:	fff64683          	lbu	a3,-1(a2)
    1e50:	f80684e3          	beqz	a3,1dd8 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1e54:	feb692e3          	bne	a3,a1,1e38 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e58:	00042783          	lw	a5,0(s0)
    1e5c:	00c79713          	slli	a4,a5,0xc
    1e60:	fe075ce3          	bgez	a4,1e58 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e64:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e68:	fd1ff06f          	j	1e38 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1e6c:	00082683          	lw	a3,0(a6)
    1e70:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e74:	00042783          	lw	a5,0(s0)
    1e78:	00c79713          	slli	a4,a5,0xc
    1e7c:	fe075ce3          	bgez	a4,1e74 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e80:	0ff6f793          	zext.b	a5,a3
    1e84:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e88:	000a8593          	mv	a1,s5
          break;
    1e8c:	e85ff06f          	j	1d10 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1e90:	00082583          	lw	a1,0(a6)
    1e94:	00480893          	addi	a7,a6,4
    1e98:	00a00613          	li	a2,10
    1e9c:	01c10513          	addi	a0,sp,28
    1ea0:	01112623          	sw	a7,12(sp)
    1ea4:	9fcff0ef          	jal	10a0 <neorv32_aux_itoa>
    1ea8:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1eac:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1eb0:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1eb4:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1eb8:	e4068ce3          	beqz	a3,1d10 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1ebc:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1ec0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ec4:	00d00513          	li	a0,13
    if (c == '\n') {
    1ec8:	02b68263          	beq	a3,a1,1eec <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ecc:	00042783          	lw	a5,0(s0)
    1ed0:	00c79713          	slli	a4,a5,0xc
    1ed4:	fe075ce3          	bgez	a4,1ecc <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1ed8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1edc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ee0:	fff64683          	lbu	a3,-1(a2)
    1ee4:	ee068ae3          	beqz	a3,1dd8 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1ee8:	feb692e3          	bne	a3,a1,1ecc <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1eec:	00042783          	lw	a5,0(s0)
    1ef0:	00c79713          	slli	a4,a5,0xc
    1ef4:	fe075ce3          	bgez	a4,1eec <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ef8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1efc:	fd1ff06f          	j	1ecc <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1f00:	00082783          	lw	a5,0(a6)
    1f04:	00480513          	addi	a0,a6,4
    1f08:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1f0c:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1f10:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1f14:	de068ee3          	beqz	a3,1d10 <neorv32_uart_vprintf+0x120>
    1f18:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    1f1c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f20:	00d00813          	li	a6,13
    if (c == '\n') {
    1f24:	02b68663          	beq	a3,a1,1f50 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f28:	00042783          	lw	a5,0(s0)
    1f2c:	00c79713          	slli	a4,a5,0xc
    1f30:	fe075ce3          	bgez	a4,1f28 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f34:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f38:	00064683          	lbu	a3,0(a2)
    1f3c:	00160613          	addi	a2,a2,1
    1f40:	fe0692e3          	bnez	a3,1f24 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1f44:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1f48:	000a8593          	mv	a1,s5
    1f4c:	dc5ff06f          	j	1d10 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f50:	00042783          	lw	a5,0(s0)
    1f54:	00c79713          	slli	a4,a5,0xc
    1f58:	fe075ce3          	bgez	a4,1f50 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f5c:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f60:	fc9ff06f          	j	1f28 <neorv32_uart_vprintf+0x338>
    1f64:	00042783          	lw	a5,0(s0)
    1f68:	00c79693          	slli	a3,a5,0xc
    1f6c:	fe06dce3          	bgez	a3,1f64 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f70:	00d00793          	li	a5,13
    1f74:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f78:	dadff06f          	j	1d24 <neorv32_uart_vprintf+0x134>
            n = -n;
    1f7c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f80:	00042783          	lw	a5,0(s0)
    1f84:	00c79713          	slli	a4,a5,0xc
    1f88:	fe075ce3          	bgez	a4,1f80 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f8c:	02d00793          	li	a5,45
    1f90:	00f42223          	sw	a5,4(s0)
    1f94:	e71ff06f          	j	1e04 <neorv32_uart_vprintf+0x214>

00001f98 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1f98:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1f9c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fa0:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1fa4:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1fa8:	00112e23          	sw	ra,28(sp)
    1fac:	02d12623          	sw	a3,44(sp)
    1fb0:	02e12823          	sw	a4,48(sp)
    1fb4:	02f12a23          	sw	a5,52(sp)
    1fb8:	03012c23          	sw	a6,56(sp)
    1fbc:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1fc0:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    1fc4:	c2dff0ef          	jal	1bf0 <neorv32_uart_vprintf>
  va_end(args);
}
    1fc8:	01c12083          	lw	ra,28(sp)
    1fcc:	04010113          	addi	sp,sp,64
    1fd0:	00008067          	ret

00001fd4 <strlen>:
    1fd4:	00357793          	andi	a5,a0,3
    1fd8:	00050713          	mv	a4,a0
    1fdc:	04079c63          	bnez	a5,2034 <__neorv32_ram_size+0x34>
    1fe0:	7f7f86b7          	lui	a3,0x7f7f8
    1fe4:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    1fe8:	fff00593          	li	a1,-1
    1fec:	00072603          	lw	a2,0(a4)
    1ff0:	00470713          	addi	a4,a4,4
    1ff4:	00d677b3          	and	a5,a2,a3
    1ff8:	00d787b3          	add	a5,a5,a3
    1ffc:	00c7e7b3          	or	a5,a5,a2
    2000:	00d7e7b3          	or	a5,a5,a3
    2004:	feb784e3          	beq	a5,a1,1fec <strlen+0x18>
    2008:	ffc74683          	lbu	a3,-4(a4)
    200c:	40a707b3          	sub	a5,a4,a0
    2010:	04068463          	beqz	a3,2058 <__neorv32_ram_size+0x58>
    2014:	ffd74683          	lbu	a3,-3(a4)
    2018:	02068c63          	beqz	a3,2050 <__neorv32_ram_size+0x50>
    201c:	ffe74503          	lbu	a0,-2(a4)
    2020:	00a03533          	snez	a0,a0
    2024:	00f50533          	add	a0,a0,a5
    2028:	ffe50513          	addi	a0,a0,-2
    202c:	00008067          	ret
    2030:	fa0688e3          	beqz	a3,1fe0 <strlen+0xc>
    2034:	00074783          	lbu	a5,0(a4)
    2038:	00170713          	addi	a4,a4,1
    203c:	00377693          	andi	a3,a4,3
    2040:	fe0798e3          	bnez	a5,2030 <__neorv32_ram_size+0x30>
    2044:	40a70733          	sub	a4,a4,a0
    2048:	fff70513          	addi	a0,a4,-1
    204c:	00008067          	ret
    2050:	ffd78513          	addi	a0,a5,-3
    2054:	00008067          	ret
    2058:	ffc78513          	addi	a0,a5,-4
    205c:	00008067          	ret
