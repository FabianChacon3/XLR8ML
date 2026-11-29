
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x178>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	7dc38393          	addi	t2,t2,2012 # 2810 <__crt0_copy_data_src_begin>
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
     124:	02c40413          	addi	s0,s0,44 # 214c <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	02448493          	addi	s1,s1,36 # 214c <__fini_array_end>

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
     148:	98c60613          	addi	a2,a2,-1652 # ad0 <main>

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
     184:	fcc40413          	addi	s0,s0,-52 # 214c <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	fc448493          	addi	s1,s1,-60 # 214c <__fini_array_end>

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
     1c0:	f7010113          	addi	sp,sp,-144
     1c4:	08912423          	sw	s1,136(sp)
     1c8:	09212223          	sw	s2,132(sp)
     1cc:	09312023          	sw	s3,128(sp)
     1d0:	07412e23          	sw	s4,124(sp)
     1d4:	07512c23          	sw	s5,120(sp)
     1d8:	07612a23          	sw	s6,116(sp)
     1dc:	07712823          	sw	s7,112(sp)
     1e0:	07812623          	sw	s8,108(sp)
     1e4:	08812623          	sw	s0,140(sp)
     1e8:	07912423          	sw	s9,104(sp)
     1ec:	07a12223          	sw	s10,100(sp)
     1f0:	07b12023          	sw	s11,96(sp)
           ((uint32_t)(uint8_t)third << 16) |
     1f4:	8801a683          	lw	a3,-1920(gp) # 80000080 <input_block>
     1f8:	88018793          	addi	a5,gp,-1920 # 80000080 <input_block>
     1fc:	0047a603          	lw	a2,4(a5)
                                                     int8_t *restrict output) {
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)AXI_GEMM_BASE;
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
    }

    uint32_t polls = 0;
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
        for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     250:	f0000837          	lui	a6,0xf0000
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     254:	f00007b7          	lui	a5,0xf0000
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     258:	f0000537          	lui	a0,0xf0000
     25c:	f00005b7          	lui	a1,0xf0000
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     260:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     264:	04080813          	addi	a6,a6,64 # f0000040 <__crt0_stack_top+0x6fffe040>
     268:	800007b7          	lui	a5,0x80000
     26c:	04450513          	addi	a0,a0,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     270:	04858593          	addi	a1,a1,72 # f0000048 <__crt0_stack_top+0x6fffe048>
     274:	f0000637          	lui	a2,0xf0000
     278:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
     27c:	05012223          	sw	a6,68(sp)
     280:	04a12423          	sw	a0,72(sp)
     284:	04b12623          	sw	a1,76(sp)
     288:	04c60613          	addi	a2,a2,76 # f000004c <__crt0_stack_top+0x6fffe04c>
     28c:	f00006b7          	lui	a3,0xf0000
     290:	f0000737          	lui	a4,0xf0000
     294:	04c12823          	sw	a2,80(sp)
     298:	00002eb7          	lui	t4,0x2
     29c:	00002337          	lui	t1,0x2
     2a0:	000028b7          	lui	a7,0x2
     2a4:	05068693          	addi	a3,a3,80 # f0000050 <__crt0_stack_top+0x6fffe050>
     2a8:	05470713          	addi	a4,a4,84 # f0000054 <__crt0_stack_top+0x6fffe054>
     2ac:	04f12e23          	sw	a5,92(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     2b0:	00300793          	li	a5,3
     2b4:	590e8c13          	addi	s8,t4,1424 # 2590 <vww_weights>
     2b8:	8a018b93          	addi	s7,gp,-1888 # 800000a0 <corrected_bias>
     2bc:	54030b13          	addi	s6,t1,1344 # 2540 <vww_shift>
     2c0:	55088a93          	addi	s5,a7,1360 # 2550 <vww_multiplier>
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     2c4:	04d12a23          	sw	a3,84(sp)
     2c8:	04e12c23          	sw	a4,88(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     2cc:	02f12423          	sw	a5,40(sp)
    uint32_t polls = 0;
     2d0:	02012623          	sw	zero,44(sp)
                                            vww_weights[first + 1U][k],
                                            vww_weights[first + 2U][k],
                                            vww_weights[first + 3U][k]);
        }
        regs[START_WORD] = 1U;
     2d4:	00100a13          	li	s4,1
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
                break;
            }
            if (tile_polls == POLL_LIMIT) {
     2d8:	20000993          	li	s3,512
    if (result > VWW_ACT_MAX) {
     2dc:	07f00913          	li	s2,127
    if (result < VWW_ACT_MIN) {
     2e0:	f8000493          	li	s1,-128
           ((uint32_t)(uint8_t)second << 8) |
     2e4:	008c4783          	lbu	a5,8(s8)
           ((uint32_t)(uint8_t)third << 16) |
     2e8:	010c4683          	lbu	a3,16(s8)
    return (uint32_t)(uint8_t)first |
     2ec:	000c4603          	lbu	a2,0(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     2f0:	018c4703          	lbu	a4,24(s8)
           ((uint32_t)(uint8_t)third << 16) |
     2f4:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     2f8:	00879793          	slli	a5,a5,0x8
     2fc:	00d7e7b3          	or	a5,a5,a3
     300:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     304:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     308:	00e7e7b3          	or	a5,a5,a4
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     30c:	04412703          	lw	a4,68(sp)
     310:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     314:	009c4783          	lbu	a5,9(s8)
           ((uint32_t)(uint8_t)third << 16) |
     318:	011c4683          	lbu	a3,17(s8)
    return (uint32_t)(uint8_t)first |
     31c:	001c4603          	lbu	a2,1(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     320:	019c4703          	lbu	a4,25(s8)
           ((uint32_t)(uint8_t)third << 16) |
     324:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     328:	00879793          	slli	a5,a5,0x8
     32c:	00d7e7b3          	or	a5,a5,a3
     330:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     334:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     338:	00e7e7b3          	or	a5,a5,a4
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     33c:	04812703          	lw	a4,72(sp)
     340:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     344:	00ac4783          	lbu	a5,10(s8)
           ((uint32_t)(uint8_t)third << 16) |
     348:	012c4683          	lbu	a3,18(s8)
    return (uint32_t)(uint8_t)first |
     34c:	002c4603          	lbu	a2,2(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     350:	01ac4703          	lbu	a4,26(s8)
           ((uint32_t)(uint8_t)third << 16) |
     354:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     358:	00879793          	slli	a5,a5,0x8
     35c:	00d7e7b3          	or	a5,a5,a3
     360:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     364:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     368:	00e7e7b3          	or	a5,a5,a4
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     36c:	04c12703          	lw	a4,76(sp)
     370:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     374:	00bc4783          	lbu	a5,11(s8)
           ((uint32_t)(uint8_t)third << 16) |
     378:	013c4683          	lbu	a3,19(s8)
    return (uint32_t)(uint8_t)first |
     37c:	003c4603          	lbu	a2,3(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     380:	01bc4703          	lbu	a4,27(s8)
           ((uint32_t)(uint8_t)third << 16) |
     384:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     388:	00879793          	slli	a5,a5,0x8
     38c:	00d7e7b3          	or	a5,a5,a3
     390:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     394:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     398:	00e7e7b3          	or	a5,a5,a4
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     39c:	05012703          	lw	a4,80(sp)
     3a0:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     3a4:	00cc4783          	lbu	a5,12(s8)
           ((uint32_t)(uint8_t)third << 16) |
     3a8:	014c4683          	lbu	a3,20(s8)
    return (uint32_t)(uint8_t)first |
     3ac:	004c4603          	lbu	a2,4(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     3b0:	01cc4703          	lbu	a4,28(s8)
           ((uint32_t)(uint8_t)third << 16) |
     3b4:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3b8:	00879793          	slli	a5,a5,0x8
     3bc:	00d7e7b3          	or	a5,a5,a3
     3c0:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     3c4:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3c8:	00e7e7b3          	or	a5,a5,a4
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     3cc:	05412703          	lw	a4,84(sp)
     3d0:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     3d4:	00dc4783          	lbu	a5,13(s8)
           ((uint32_t)(uint8_t)third << 16) |
     3d8:	015c4683          	lbu	a3,21(s8)
    return (uint32_t)(uint8_t)first |
     3dc:	005c4603          	lbu	a2,5(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     3e0:	01dc4703          	lbu	a4,29(s8)
           ((uint32_t)(uint8_t)third << 16) |
     3e4:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3e8:	00879793          	slli	a5,a5,0x8
     3ec:	00d7e7b3          	or	a5,a5,a3
     3f0:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     3f4:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3f8:	00e7e7b3          	or	a5,a5,a4
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     3fc:	05812703          	lw	a4,88(sp)
     400:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     404:	00ec4783          	lbu	a5,14(s8)
           ((uint32_t)(uint8_t)third << 16) |
     408:	016c4703          	lbu	a4,22(s8)
    return (uint32_t)(uint8_t)first |
     40c:	006c4603          	lbu	a2,6(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     410:	01ec4683          	lbu	a3,30(s8)
           ((uint32_t)(uint8_t)third << 16) |
     414:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     418:	00879793          	slli	a5,a5,0x8
     41c:	00e7e7b3          	or	a5,a5,a4
     420:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     424:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     428:	00d7e7b3          	or	a5,a5,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     42c:	f0000737          	lui	a4,0xf0000
     430:	04f72c23          	sw	a5,88(a4) # f0000058 <__crt0_stack_top+0x6fffe058>
           ((uint32_t)(uint8_t)second << 8) |
     434:	00fc4783          	lbu	a5,15(s8)
           ((uint32_t)(uint8_t)third << 16) |
     438:	017c4703          	lbu	a4,23(s8)
    return (uint32_t)(uint8_t)first |
     43c:	007c4603          	lbu	a2,7(s8)
           ((uint32_t)(uint8_t)fourth << 24);
     440:	01fc4683          	lbu	a3,31(s8)
           ((uint32_t)(uint8_t)third << 16) |
     444:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     448:	00879793          	slli	a5,a5,0x8
     44c:	00e7e7b3          	or	a5,a5,a4
           ((uint32_t)(uint8_t)fourth << 24);
     450:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)second << 8) |
     454:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)third << 16) |
     458:	00d7e7b3          	or	a5,a5,a3
            regs[B_FIRST_WORD + k] = pack4(vww_weights[first + 0U][k],
     45c:	f0000737          	lui	a4,0xf0000
     460:	04f72e23          	sw	a5,92(a4) # f000005c <__crt0_stack_top+0x6fffe05c>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     464:	f00006b7          	lui	a3,0xf0000
        regs[START_WORD] = 1U;
     468:	f00007b7          	lui	a5,0xf0000
     46c:	0147a023          	sw	s4,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     470:	00468693          	addi	a3,a3,4 # f0000004 <__crt0_stack_top+0x6fffe004>
        uint32_t tile_polls = 0;
     474:	00000713          	li	a4,0
     478:	0080006f          	j	480 <layer_axi.constprop.0+0x2c0>
            if (tile_polls == POLL_LIMIT) {
     47c:	43370063          	beq	a4,s3,89c <layer_axi.constprop.0+0x6dc>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     480:	0006a783          	lw	a5,0(a3)
            ++tile_polls;
     484:	00170713          	addi	a4,a4,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     488:	0017f793          	andi	a5,a5,1
     48c:	fe0788e3          	beqz	a5,47c <layer_axi.constprop.0+0x2bc>
                return 0;
            }
        } while (true);
        polls += tile_polls;
     490:	02c12783          	lw	a5,44(sp)
    const int32_t shift = vww_shift[channel];
     494:	000b0383          	lb	t2,0(s6)
     498:	001b0283          	lb	t0,1(s6)
     49c:	002b0f83          	lb	t6,2(s6)
        polls += tile_polls;
     4a0:	00e787b3          	add	a5,a5,a4
    const int32_t shift = vww_shift[channel];
     4a4:	003b0f03          	lb	t5,3(s6)
        polls += tile_polls;
     4a8:	02f12623          	sw	a5,44(sp)
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     4ac:	40700eb3          	neg	t4,t2
     4b0:	41f3d793          	srai	a5,t2,0x1f
     4b4:	00fefeb3          	and	t4,t4,a5
     4b8:	40500e33          	neg	t3,t0
     4bc:	41f2d793          	srai	a5,t0,0x1f
     4c0:	00fe7e33          	and	t3,t3,a5
     4c4:	41f00333          	neg	t1,t6
     4c8:	41ffd793          	srai	a5,t6,0x1f
     4cc:	00f37333          	and	t1,t1,a5
     4d0:	41e008b3          	neg	a7,t5
     4d4:	41ff5793          	srai	a5,t5,0x1f
     4d8:	00f8f8b3          	and	a7,a7,a5

        for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
            for (uint32_t column = 0; column < OUTPUT_TILE_CHANNELS; ++column) {
                const uint32_t channel = first + column;
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + pixel * OUTPUT_TILE_CHANNELS + column];
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     4dc:	000ba783          	lw	a5,0(s7)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     4e0:	01da1833          	sll	a6,s4,t4
     4e4:	01ca1533          	sll	a0,s4,t3
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     4e8:	02f12823          	sw	a5,48(sp)
     4ec:	004ba783          	lw	a5,4(s7)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     4f0:	fff80813          	addi	a6,a6,-1
     4f4:	006a15b3          	sll	a1,s4,t1
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     4f8:	02f12c23          	sw	a5,56(sp)
     4fc:	008ba783          	lw	a5,8(s7)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     500:	fff50513          	addi	a0,a0,-1
     504:	011a1633          	sll	a2,s4,a7
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     508:	00f12623          	sw	a5,12(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     50c:	008aa783          	lw	a5,8(s5)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     510:	fff58593          	addi	a1,a1,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     514:	ffffcc93          	not	s9,t6
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     518:	02f12e23          	sw	a5,60(sp)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     51c:	00cba783          	lw	a5,12(s7)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     520:	fff60613          	addi	a2,a2,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     524:	ffff4413          	not	s0,t5
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     528:	00f12c23          	sw	a5,24(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     52c:	00185793          	srli	a5,a6,0x1
     530:	02f12a23          	sw	a5,52(sp)
     534:	00155793          	srli	a5,a0,0x1
     538:	00f12423          	sw	a5,8(sp)
     53c:	0015d793          	srli	a5,a1,0x1
     540:	00f12a23          	sw	a5,20(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     544:	41fcdc93          	srai	s9,s9,0x1f
    const uint32_t threshold = (mask >> 1) + (value < 0);
     548:	00165793          	srli	a5,a2,0x1
     54c:	02f12023          	sw	a5,32(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     550:	41f45413          	srai	s0,s0,0x1f
     554:	019ff7b3          	and	a5,t6,s9
     558:	00f12823          	sw	a5,16(sp)
     55c:	008f77b3          	and	a5,t5,s0
     560:	00f12e23          	sw	a5,28(sp)
        for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
     564:	f00007b7          	lui	a5,0xf0000
     568:	0cc78793          	addi	a5,a5,204 # f00000cc <__crt0_stack_top+0x6fffe0cc>
     56c:	02812f03          	lw	t5,40(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     570:	fff3cd93          	not	s11,t2
        for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
     574:	02f12223          	sw	a5,36(sp)
     578:	05c12783          	lw	a5,92(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     57c:	fff2cd13          	not	s10,t0
     580:	41fddd93          	srai	s11,s11,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     584:	000aa683          	lw	a3,0(s5)
     588:	004aa703          	lw	a4,4(s5)
     58c:	05512023          	sw	s5,64(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     590:	41fd5d13          	srai	s10,s10,0x1f
     594:	01b3fdb3          	and	s11,t2,s11
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     598:	00caa383          	lw	t2,12(s5)
     59c:	03012a83          	lw	s5,48(sp)
     5a0:	03612823          	sw	s6,48(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     5a4:	01a2fd33          	and	s10,t0,s10
     5a8:	03412b03          	lw	s6,52(sp)
     5ac:	01e782b3          	add	t0,a5,t5
     5b0:	03712a23          	sw	s7,52(sp)
     5b4:	03c12783          	lw	a5,60(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5b8:	f0000fb7          	lui	t6,0xf0000
     5bc:	03812b83          	lw	s7,56(sp)
     5c0:	08cf8f93          	addi	t6,t6,140 # f000008c <__crt0_stack_top+0x6fffe08c>
     5c4:	03812c23          	sw	s8,56(sp)
     5c8:	000d0c13          	mv	s8,s10
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + pixel * OUTPUT_TILE_CHANNELS + column];
     5cc:	ff4faf03          	lw	t5,-12(t6)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5d0:	40000cb7          	lui	s9,0x40000
     5d4:	00000413          	li	s0,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5d8:	015f0f33          	add	t5,t5,s5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     5dc:	01bf1f33          	sll	t5,t5,s11
    const int64_t product = (int64_t)value * multiplier;
     5e0:	02df1d33          	mulh	s10,t5,a3
     5e4:	02df0f33          	mul	t5,t5,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5e8:	000d5863          	bgez	s10,5f8 <layer_axi.constprop.0+0x438>
     5ec:	c0000cb7          	lui	s9,0xc0000
     5f0:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     5f4:	fff00413          	li	s0,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     5f8:	01ec8f33          	add	t5,s9,t5
     5fc:	019f3cb3          	sltu	s9,t5,s9
     600:	01a40433          	add	s0,s0,s10
     604:	008c8433          	add	s0,s9,s0
     608:	41f45c93          	srai	s9,s0,0x1f
     60c:	001cdc93          	srli	s9,s9,0x1
     610:	01ec8f33          	add	t5,s9,t5
     614:	019f3cb3          	sltu	s9,t5,s9
     618:	008c8cb3          	add	s9,s9,s0
     61c:	001c9c93          	slli	s9,s9,0x1
     620:	01ff5f13          	srli	t5,t5,0x1f
     624:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     628:	01ff5c93          	srli	s9,t5,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     62c:	01e87433          	and	s0,a6,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     630:	016c8cb3          	add	s9,s9,s6
    return (value >> exponent) + (remainder > threshold);
     634:	008cb433          	sltu	s0,s9,s0
     638:	41df5f33          	sra	t5,t5,t4
     63c:	01e40433          	add	s0,s0,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     640:	f8040413          	addi	s0,s0,-128
    if (result > VWW_ACT_MAX) {
     644:	00895463          	bge	s2,s0,64c <layer_axi.constprop.0+0x48c>
     648:	07f00413          	li	s0,127
    if (result < VWW_ACT_MIN) {
     64c:	00945463          	bge	s0,s1,654 <layer_axi.constprop.0+0x494>
     650:	f8000413          	li	s0,-128
    return (int8_t)result;
     654:	00828023          	sb	s0,0(t0)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + pixel * OUTPUT_TILE_CHANNELS + column];
     658:	ff8faf03          	lw	t5,-8(t6)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     65c:	40000cb7          	lui	s9,0x40000
     660:	00000413          	li	s0,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     664:	017f0f33          	add	t5,t5,s7
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     668:	018f1f33          	sll	t5,t5,s8
    const int64_t product = (int64_t)value * multiplier;
     66c:	02ef1d33          	mulh	s10,t5,a4
     670:	02ef0f33          	mul	t5,t5,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     674:	000d5863          	bgez	s10,684 <layer_axi.constprop.0+0x4c4>
     678:	c0000cb7          	lui	s9,0xc0000
     67c:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     680:	fff00413          	li	s0,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     684:	01ec8f33          	add	t5,s9,t5
     688:	019f3cb3          	sltu	s9,t5,s9
     68c:	01a40433          	add	s0,s0,s10
     690:	008c8433          	add	s0,s9,s0
     694:	41f45c93          	srai	s9,s0,0x1f
     698:	001cdc93          	srli	s9,s9,0x1
     69c:	01ec8f33          	add	t5,s9,t5
     6a0:	019f3cb3          	sltu	s9,t5,s9
     6a4:	008c8cb3          	add	s9,s9,s0
     6a8:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6ac:	00812403          	lw	s0,8(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     6b0:	01ff5f13          	srli	t5,t5,0x1f
     6b4:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6b8:	01ff5c93          	srli	s9,t5,0x1f
     6bc:	008c8cb3          	add	s9,s9,s0
    const uint32_t remainder = (uint32_t)value & mask;
     6c0:	01e57433          	and	s0,a0,t5
    return (value >> exponent) + (remainder > threshold);
     6c4:	008cb433          	sltu	s0,s9,s0
     6c8:	41cf5f33          	sra	t5,t5,t3
     6cc:	01e40433          	add	s0,s0,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     6d0:	f8040413          	addi	s0,s0,-128
    if (result > VWW_ACT_MAX) {
     6d4:	00895463          	bge	s2,s0,6dc <layer_axi.constprop.0+0x51c>
     6d8:	07f00413          	li	s0,127
    if (result < VWW_ACT_MIN) {
     6dc:	00945463          	bge	s0,s1,6e4 <layer_axi.constprop.0+0x524>
     6e0:	f8000413          	li	s0,-128
    return (int8_t)result;
     6e4:	008280a3          	sb	s0,1(t0)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6e8:	00c12d03          	lw	s10,12(sp)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + pixel * OUTPUT_TILE_CHANNELS + column];
     6ec:	ffcfaf03          	lw	t5,-4(t6)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     6f0:	40000cb7          	lui	s9,0x40000
     6f4:	00000413          	li	s0,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6f8:	01af0f33          	add	t5,t5,s10
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     6fc:	01012d03          	lw	s10,16(sp)
     700:	01af1f33          	sll	t5,t5,s10
    const int64_t product = (int64_t)value * multiplier;
     704:	02ff1d33          	mulh	s10,t5,a5
     708:	02ff0f33          	mul	t5,t5,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     70c:	000d5863          	bgez	s10,71c <layer_axi.constprop.0+0x55c>
     710:	c0000cb7          	lui	s9,0xc0000
     714:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     718:	fff00413          	li	s0,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     71c:	01ec8f33          	add	t5,s9,t5
     720:	019f3cb3          	sltu	s9,t5,s9
     724:	01a40433          	add	s0,s0,s10
     728:	008c8433          	add	s0,s9,s0
     72c:	41f45c93          	srai	s9,s0,0x1f
     730:	001cdc93          	srli	s9,s9,0x1
     734:	01ec8f33          	add	t5,s9,t5
     738:	019f3cb3          	sltu	s9,t5,s9
     73c:	008c8cb3          	add	s9,s9,s0
     740:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     744:	01412403          	lw	s0,20(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     748:	01ff5f13          	srli	t5,t5,0x1f
     74c:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     750:	01ff5c93          	srli	s9,t5,0x1f
     754:	008c8cb3          	add	s9,s9,s0
    const uint32_t remainder = (uint32_t)value & mask;
     758:	01e5f433          	and	s0,a1,t5
    return (value >> exponent) + (remainder > threshold);
     75c:	008cb433          	sltu	s0,s9,s0
     760:	406f5f33          	sra	t5,t5,t1
     764:	01e40433          	add	s0,s0,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     768:	f8040413          	addi	s0,s0,-128
    if (result > VWW_ACT_MAX) {
     76c:	00895463          	bge	s2,s0,774 <layer_axi.constprop.0+0x5b4>
     770:	07f00413          	li	s0,127
    if (result < VWW_ACT_MIN) {
     774:	00945463          	bge	s0,s1,77c <layer_axi.constprop.0+0x5bc>
     778:	f8000413          	li	s0,-128
    return (int8_t)result;
     77c:	00828123          	sb	s0,2(t0)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     780:	01812d03          	lw	s10,24(sp)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + pixel * OUTPUT_TILE_CHANNELS + column];
     784:	000faf03          	lw	t5,0(t6)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     788:	40000cb7          	lui	s9,0x40000
     78c:	00000413          	li	s0,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     790:	01af0f33          	add	t5,t5,s10
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     794:	01c12d03          	lw	s10,28(sp)
     798:	01af1f33          	sll	t5,t5,s10
    const int64_t product = (int64_t)value * multiplier;
     79c:	027f1d33          	mulh	s10,t5,t2
     7a0:	027f0f33          	mul	t5,t5,t2
    const int64_t nudge = product >= 0 ? half : 1 - half;
     7a4:	000d5863          	bgez	s10,7b4 <layer_axi.constprop.0+0x5f4>
     7a8:	c0000cb7          	lui	s9,0xc0000
     7ac:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     7b0:	fff00413          	li	s0,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     7b4:	01ec8f33          	add	t5,s9,t5
     7b8:	019f3cb3          	sltu	s9,t5,s9
     7bc:	01a40433          	add	s0,s0,s10
     7c0:	008c8433          	add	s0,s9,s0
     7c4:	41f45c93          	srai	s9,s0,0x1f
     7c8:	001cdc93          	srli	s9,s9,0x1
     7cc:	01ec8f33          	add	t5,s9,t5
     7d0:	019f3cb3          	sltu	s9,t5,s9
     7d4:	008c8cb3          	add	s9,s9,s0
     7d8:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7dc:	02012403          	lw	s0,32(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     7e0:	01ff5f13          	srli	t5,t5,0x1f
     7e4:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7e8:	01ff5c93          	srli	s9,t5,0x1f
     7ec:	008c8cb3          	add	s9,s9,s0
    const uint32_t remainder = (uint32_t)value & mask;
     7f0:	01e67433          	and	s0,a2,t5
    return (value >> exponent) + (remainder > threshold);
     7f4:	008cb433          	sltu	s0,s9,s0
     7f8:	411f5f33          	sra	t5,t5,a7
     7fc:	01e40433          	add	s0,s0,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     800:	f8040413          	addi	s0,s0,-128
    if (result > VWW_ACT_MAX) {
     804:	00895463          	bge	s2,s0,80c <layer_axi.constprop.0+0x64c>
     808:	07f00413          	li	s0,127
    if (result < VWW_ACT_MIN) {
     80c:	00945463          	bge	s0,s1,814 <layer_axi.constprop.0+0x654>
     810:	f8000413          	li	s0,-128
        for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
     814:	02412f03          	lw	t5,36(sp)
    return (int8_t)result;
     818:	008281a3          	sb	s0,3(t0)
        for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
     81c:	010f8f93          	addi	t6,t6,16
     820:	01028293          	addi	t0,t0,16
     824:	dbef94e3          	bne	t6,t5,5cc <layer_axi.constprop.0+0x40c>
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     828:	02812783          	lw	a5,40(sp)
     82c:	04012a83          	lw	s5,64(sp)
     830:	03012b03          	lw	s6,48(sp)
     834:	00478793          	addi	a5,a5,4
     838:	02f12423          	sw	a5,40(sp)
     83c:	03412b83          	lw	s7,52(sp)
     840:	03812c03          	lw	s8,56(sp)
     844:	02812703          	lw	a4,40(sp)
     848:	01300793          	li	a5,19
     84c:	020c0c13          	addi	s8,s8,32
     850:	010b8b93          	addi	s7,s7,16
     854:	004b0b13          	addi	s6,s6,4
     858:	010a8a93          	addi	s5,s5,16
     85c:	a8f714e3          	bne	a4,a5,2e4 <layer_axi.constprop.0+0x124>
                                                                      channel);
            }
        }
    }
    return polls;
}
     860:	08c12403          	lw	s0,140(sp)
     864:	02c12503          	lw	a0,44(sp)
     868:	08812483          	lw	s1,136(sp)
     86c:	08412903          	lw	s2,132(sp)
     870:	08012983          	lw	s3,128(sp)
     874:	07c12a03          	lw	s4,124(sp)
     878:	07812a83          	lw	s5,120(sp)
     87c:	07412b03          	lw	s6,116(sp)
     880:	07012b83          	lw	s7,112(sp)
     884:	06c12c03          	lw	s8,108(sp)
     888:	06812c83          	lw	s9,104(sp)
     88c:	06412d03          	lw	s10,100(sp)
     890:	06012d83          	lw	s11,96(sp)
     894:	09010113          	addi	sp,sp,144
     898:	00008067          	ret
                return 0;
     89c:	02012623          	sw	zero,44(sp)
     8a0:	fc1ff06f          	j	860 <layer_axi.constprop.0+0x6a0>

000008a4 <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     8a4:	fc010113          	addi	sp,sp,-64
     8a8:	03712023          	sw	s7,32(sp)
     8ac:	800007b7          	lui	a5,0x80000
     8b0:	01812e23          	sw	s8,28(sp)
     8b4:	01912c23          	sw	s9,24(sp)
     8b8:	01a12a23          	sw	s10,20(sp)
     8bc:	01b12823          	sw	s11,16(sp)
     8c0:	02812e23          	sw	s0,60(sp)
     8c4:	02912c23          	sw	s1,56(sp)
     8c8:	03212a23          	sw	s2,52(sp)
     8cc:	03312823          	sw	s3,48(sp)
     8d0:	03412623          	sw	s4,44(sp)
     8d4:	03512423          	sw	s5,40(sp)
     8d8:	03612223          	sw	s6,36(sp)
     8dc:	88018f13          	addi	t5,gp,-1920 # 80000080 <input_block>
     8e0:	04078f93          	addi	t6,a5,64 # 80000040 <output_sw>
     8e4:	8e018b93          	addi	s7,gp,-1824 # 800000e0 <__neorv32_rte_vector_lut>
     8e8:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     8ec:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     8f0:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     8f4:	f8000c13          	li	s8,-128
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     8f8:	000027b7          	lui	a5,0x2
     8fc:	59078693          	addi	a3,a5,1424 # 2590 <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     900:	000f0b03          	lb	s6,0(t5)
     904:	000027b7          	lui	a5,0x2
     908:	001f0a83          	lb	s5,1(t5)
     90c:	002f0a03          	lb	s4,2(t5)
     910:	003f0983          	lb	s3,3(t5)
     914:	004f0903          	lb	s2,4(t5)
     918:	005f0483          	lb	s1,5(t5)
     91c:	006f0403          	lb	s0,6(t5)
     920:	007f0383          	lb	t2,7(t5)
     924:	54078e93          	addi	t4,a5,1344 # 2540 <vww_shift>
     928:	000027b7          	lui	a5,0x2
     92c:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     930:	55078e13          	addi	t3,a5,1360 # 2550 <vww_multiplier>
     934:	000f8313          	mv	t1,t6
     938:	01e12223          	sw	t5,4(sp)
     93c:	01f12423          	sw	t6,8(sp)
     940:	01012623          	sw	a6,12(sp)
     944:	00068583          	lb	a1,0(a3)
     948:	00168783          	lb	a5,1(a3)
     94c:	00268803          	lb	a6,2(a3)
     950:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     954:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     958:	00368603          	lb	a2,3(a3)
     95c:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     960:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     964:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     968:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     96c:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     970:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     974:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     978:	00a585b3          	add	a1,a1,a0
     97c:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     980:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     984:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     988:	03480833          	mul	a6,a6,s4
     98c:	00b787b3          	add	a5,a5,a1
     990:	ffe68583          	lb	a1,-2(a3)
     994:	03360633          	mul	a2,a2,s3
     998:	00f80833          	add	a6,a6,a5
     99c:	fff68783          	lb	a5,-1(a3)
     9a0:	032f0f33          	mul	t5,t5,s2
     9a4:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     9a8:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     9ac:	02950533          	mul	a0,a0,s1
     9b0:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     9b4:	fff84613          	not	a2,a6
     9b8:	41f65613          	srai	a2,a2,0x1f
     9bc:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     9c0:	028585b3          	mul	a1,a1,s0
     9c4:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9c8:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     9cc:	027787b3          	mul	a5,a5,t2
     9d0:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9d4:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     9d8:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     9dc:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9e0:	00085a63          	bgez	a6,9f4 <layer_sw.constprop.0+0x150>
     9e4:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     9e8:	01ed1533          	sll	a0,s10,t5
     9ec:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     9f0:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     9f4:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     9f8:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     9fc:	02b79633          	mulh	a2,a5,a1
     a00:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     a04:	00064663          	bltz	a2,a10 <layer_sw.constprop.0+0x16c>
     a08:	40000737          	lui	a4,0x40000
     a0c:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     a10:	00f707b3          	add	a5,a4,a5
     a14:	00e7b733          	sltu	a4,a5,a4
     a18:	00cf8633          	add	a2,t6,a2
     a1c:	00c705b3          	add	a1,a4,a2
     a20:	41f5d613          	srai	a2,a1,0x1f
     a24:	00165613          	srli	a2,a2,0x1
     a28:	00f607b3          	add	a5,a2,a5
     a2c:	00c7b633          	sltu	a2,a5,a2
     a30:	00b60633          	add	a2,a2,a1
     a34:	01f7d713          	srli	a4,a5,0x1f
     a38:	00161613          	slli	a2,a2,0x1
     a3c:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a40:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     a44:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a48:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     a4c:	41e75733          	sra	a4,a4,t5
     a50:	00a7b7b3          	sltu	a5,a5,a0
     a54:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     a58:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     a5c:	00fcd463          	bge	s9,a5,a64 <layer_sw.constprop.0+0x1c0>
     a60:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     a64:	0187d463          	bge	a5,s8,a6c <layer_sw.constprop.0+0x1c8>
     a68:	f8000793          	li	a5,-128
    return (int8_t)result;
     a6c:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a70:	00130313          	addi	t1,t1,1
     a74:	ed7898e3          	bne	a7,s7,944 <layer_sw.constprop.0+0xa0>
    for (uint32_t pixel = 0; pixel < PIXELS_PER_BLOCK; ++pixel) {
     a78:	00c12803          	lw	a6,12(sp)
     a7c:	00412f03          	lw	t5,4(sp)
     a80:	00812f83          	lw	t6,8(sp)
     a84:	01080813          	addi	a6,a6,16
     a88:	04000793          	li	a5,64
     a8c:	008f0f13          	addi	t5,t5,8
     a90:	010f8f93          	addi	t6,t6,16
     a94:	e6f812e3          	bne	a6,a5,8f8 <layer_sw.constprop.0+0x54>
}
     a98:	03c12403          	lw	s0,60(sp)
     a9c:	03812483          	lw	s1,56(sp)
     aa0:	03412903          	lw	s2,52(sp)
     aa4:	03012983          	lw	s3,48(sp)
     aa8:	02c12a03          	lw	s4,44(sp)
     aac:	02812a83          	lw	s5,40(sp)
     ab0:	02412b03          	lw	s6,36(sp)
     ab4:	02012b83          	lw	s7,32(sp)
     ab8:	01c12c03          	lw	s8,28(sp)
     abc:	01812c83          	lw	s9,24(sp)
     ac0:	01412d03          	lw	s10,20(sp)
     ac4:	01012d83          	lw	s11,16(sp)
     ac8:	04010113          	addi	sp,sp,64
     acc:	00008067          	ret

00000ad0 <main>:

static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

int main(void) {
     ad0:	f6010113          	addi	sp,sp,-160
     ad4:	08112e23          	sw	ra,156(sp)
     ad8:	08812c23          	sw	s0,152(sp)
     adc:	08912a23          	sw	s1,148(sp)
     ae0:	09212823          	sw	s2,144(sp)
     ae4:	09312623          	sw	s3,140(sp)
     ae8:	09412423          	sw	s4,136(sp)
     aec:	09512223          	sw	s5,132(sp)
     af0:	09612023          	sw	s6,128(sp)
     af4:	07712e23          	sw	s7,124(sp)
     af8:	07812c23          	sw	s8,120(sp)
     afc:	07912a23          	sw	s9,116(sp)
     b00:	07a12823          	sw	s10,112(sp)
     b04:	07b12623          	sw	s11,108(sp)
    neorv32_rte_setup();
     b08:	03c010ef          	jal	1b44 <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     b0c:	000055b7          	lui	a1,0x5
     b10:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     b14:	00000613          	li	a2,0
     b18:	fff50537          	lui	a0,0xfff50
     b1c:	0dc010ef          	jal	1bf8 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     b20:	00100793          	li	a5,1
     b24:	3207b073          	csrc	mcountinhibit,a5
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     b28:	00006437          	lui	s0,0x6
     b2c:	00007937          	lui	s2,0x7
     b30:	ffffe4b7          	lui	s1,0xffffe
     b34:	000052b7          	lui	t0,0x5
     b38:	00007f37          	lui	t5,0x7
     b3c:	00005eb7          	lui	t4,0x5
     b40:	ffffee37          	lui	t3,0xffffe
     b44:	ffffb337          	lui	t1,0xffffb
     b48:	0000a8b7          	lui	a7,0xa
     b4c:	ffffa837          	lui	a6,0xffffa
     b50:	ffffc537          	lui	a0,0xffffc
     b54:	0000a637          	lui	a2,0xa
     b58:	ffff56b7          	lui	a3,0xffff5
     b5c:	00001737          	lui	a4,0x1
     b60:	8a018793          	addi	a5,gp,-1888 # 800000a0 <corrected_bias>
     b64:	b5890913          	addi	s2,s2,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     b68:	c5648493          	addi	s1,s1,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     b6c:	05e40f93          	addi	t6,s0,94 # 605e <__neorv32_rom_size+0x205e>
     b70:	ab440593          	addi	a1,s0,-1356
     b74:	3c930313          	addi	t1,t1,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     b78:	cf340413          	addi	s0,s0,-781
     b7c:	2ab68693          	addi	a3,a3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     b80:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     b84:	cc628293          	addi	t0,t0,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     b88:	eedf0f13          	addi	t5,t5,-275 # 6eed <__neorv32_rom_size+0x2eed>
     b8c:	12ee8e93          	addi	t4,t4,302 # 512e <__neorv32_rom_size+0x112e>
     b90:	adae0e13          	addi	t3,t3,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     b94:	c7088893          	addi	a7,a7,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     b98:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     b9c:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     ba0:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     ba4:	0127a023          	sw	s2,0(a5)
     ba8:	0097a223          	sw	s1,4(a5)
     bac:	0087a423          	sw	s0,8(a5)
     bb0:	0267a023          	sw	t1,32(a5)
     bb4:	02d7ac23          	sw	a3,56(a5)
     bb8:	02e7ae23          	sw	a4,60(a5)
     bbc:	0057a623          	sw	t0,12(a5)
     bc0:	01f7a823          	sw	t6,16(a5)
     bc4:	01e7aa23          	sw	t5,20(a5)
     bc8:	01d7ac23          	sw	t4,24(a5)
     bcc:	01c7ae23          	sw	t3,28(a5)
     bd0:	0317a223          	sw	a7,36(a5)
     bd4:	0307a423          	sw	a6,40(a5)
     bd8:	02a7a623          	sw	a0,44(a5)
     bdc:	02b7a823          	sw	a1,48(a5)
     be0:	02c7aa23          	sw	a2,52(a5)
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    prepare_bias();

    struct timing sw = {.min = UINT32_MAX};
    struct timing axi = {.min = UINT32_MAX};
     be4:	fff00793          	li	a5,-1
    struct timing empty = {.min = UINT32_MAX};
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
     be8:	811ca9b7          	lui	s3,0x811ca
    struct timing axi = {.min = UINT32_MAX};
     bec:	04f12223          	sw	a5,68(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     bf0:	001967b7          	lui	a5,0x196
    struct timing empty = {.min = UINT32_MAX};
     bf4:	fff00693          	li	a3,-1
    uint32_t axi_hash = FNV_OFFSET;
     bf8:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     bfc:	7feb3437          	lui	s0,0x7feb3
     c00:	8a018713          	addi	a4,gp,-1888 # 800000a0 <corrected_bias>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c04:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    struct timing empty = {.min = UINT32_MAX};
     c08:	02d12223          	sw	a3,36(sp)
    struct timing sw = {.min = UINT32_MAX};
     c0c:	02d12a23          	sw	a3,52(sp)
     c10:	00e12c23          	sw	a4,24(sp)
            state *= UINT32_C(0x7feb352d);
     c14:	52d40413          	addi	s0,s0,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c18:	00f12e23          	sw	a5,28(sp)
    struct timing axi = {.min = UINT32_MAX};
     c1c:	02012823          	sw	zero,48(sp)
    struct timing sw = {.min = UINT32_MAX};
     c20:	02012c23          	sw	zero,56(sp)
    struct timing empty = {.min = UINT32_MAX};
     c24:	02012423          	sw	zero,40(sp)
    struct timing sw = {.min = UINT32_MAX};
     c28:	02012623          	sw	zero,44(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
     c2c:	04012a23          	sw	zero,84(sp)
    int8_t first_sw = 0;
     c30:	04012c23          	sw	zero,88(sp)
    uint32_t first_mismatch = 0;
     c34:	04012e23          	sw	zero,92(sp)
    uint32_t mismatches = 0;
     c38:	00000913          	li	s2,0
    uint32_t total_polls = 0;
     c3c:	02012e23          	sw	zero,60(sp)
    struct timing empty = {.min = UINT32_MAX};
     c40:	02012023          	sw	zero,32(sp)
    struct timing axi = {.min = UINT32_MAX};
     c44:	04012023          	sw	zero,64(sp)
     c48:	00000313          	li	t1,0
     c4c:	00098493          	mv	s1,s3
    for (uint32_t row = 0; row < 4; ++row) {
     c50:	032cc7b7          	lui	a5,0x32cc
     c54:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     c58:	02f307b3          	mul	a5,t1,a5
     c5c:	00231693          	slli	a3,t1,0x2
     c60:	3c6ef737          	lui	a4,0x3c6ef
     c64:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     c68:	04d12423          	sw	a3,72(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c6c:	00986637          	lui	a2,0x986
     c70:	00b1d6b7          	lui	a3,0xb1d
     c74:	0032ddb7          	lui	s11,0x32d
     c78:	004c3d37          	lui	s10,0x4c3
     c7c:	0065acb7          	lui	s9,0x65a
     c80:	00e787b3          	add	a5,a5,a4
     c84:	007f0c37          	lui	s8,0x7f0
     c88:	44e60613          	addi	a2,a2,1102 # 98644e <__neorv32_rom_size+0x98244e>
     c8c:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     c90:	00cb3e37          	lui	t3,0xcb3
int main(void) {
     c94:	00231393          	slli	t2,t1,0x2
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c98:	c1ad8d93          	addi	s11,s11,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     c9c:	227d0d13          	addi	s10,s10,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     ca0:	834c8c93          	addi	s9,s9,-1996 # 659834 <__neorv32_rom_size+0x655834>
     ca4:	e41c0c13          	addi	s8,s8,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     ca8:	00c12823          	sw	a2,16(sp)
     cac:	00d12a23          	sw	a3,20(sp)
    for (uint32_t row = 0; row < 4; ++row) {
     cb0:	068e0e13          	addi	t3,t3,104 # cb3068 <__neorv32_rom_size+0xcaf068>
     cb4:	88018713          	addi	a4,gp,-1920 # 80000080 <input_block>
     cb8:	04612623          	sw	t1,76(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     cbc:	01c12683          	lw	a3,28(sp)
     cc0:	01b788b3          	add	a7,a5,s11
     cc4:	01a78833          	add	a6,a5,s10
     cc8:	00d78333          	add	t1,a5,a3
     ccc:	01012683          	lw	a3,16(sp)
     cd0:	01978533          	add	a0,a5,s9
     cd4:	018785b3          	add	a1,a5,s8
     cd8:	00d78633          	add	a2,a5,a3
     cdc:	01412683          	lw	a3,20(sp)
            state ^= state >> 16;
     ce0:	0107de93          	srli	t4,a5,0x10
     ce4:	01035b93          	srli	s7,t1,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     ce8:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
     cec:	0108db13          	srli	s6,a7,0x10
     cf0:	01085a93          	srli	s5,a6,0x10
     cf4:	01055a13          	srli	s4,a0,0x10
     cf8:	0105d293          	srli	t0,a1,0x10
     cfc:	01065f93          	srli	t6,a2,0x10
     d00:	0106df13          	srli	t5,a3,0x10
     d04:	00feceb3          	xor	t4,t4,a5
     d08:	006bc333          	xor	t1,s7,t1
     d0c:	011b48b3          	xor	a7,s6,a7
     d10:	010ac833          	xor	a6,s5,a6
     d14:	00aa4533          	xor	a0,s4,a0
     d18:	00b2c5b3          	xor	a1,t0,a1
     d1c:	00cfc633          	xor	a2,t6,a2
     d20:	00df46b3          	xor	a3,t5,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     d24:	40038a63          	beqz	t2,1138 <main+0x668>
            state *= UINT32_C(0x7feb352d);
     d28:	028e8fb3          	mul	t6,t4,s0
     d2c:	02830f33          	mul	t5,t1,s0
            state ^= state >> 15;
     d30:	00ffde93          	srli	t4,t6,0xf
     d34:	01feceb3          	xor	t4,t4,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d38:	018ede93          	srli	t4,t4,0x18
            input[row * 8U + channel] = pixel == 0U
     d3c:	f80e8e93          	addi	t4,t4,-128
            state *= UINT32_C(0x7feb352d);
     d40:	02888fb3          	mul	t6,a7,s0
            state ^= state >> 15;
     d44:	00ff5313          	srli	t1,t5,0xf
     d48:	01e34333          	xor	t1,t1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d4c:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     d50:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     d54:	02880f33          	mul	t5,a6,s0
            state ^= state >> 15;
     d58:	00ffd893          	srli	a7,t6,0xf
     d5c:	01f8c8b3          	xor	a7,a7,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d60:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     d64:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     d68:	02850fb3          	mul	t6,a0,s0
            state ^= state >> 15;
     d6c:	00ff5813          	srli	a6,t5,0xf
     d70:	01e84833          	xor	a6,a6,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d74:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     d78:	f8080813          	addi	a6,a6,-128
            state *= UINT32_C(0x7feb352d);
     d7c:	02858f33          	mul	t5,a1,s0
            state ^= state >> 15;
     d80:	00ffd513          	srli	a0,t6,0xf
     d84:	01f54533          	xor	a0,a0,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d88:	01855513          	srli	a0,a0,0x18
            input[row * 8U + channel] = pixel == 0U
     d8c:	f8050513          	addi	a0,a0,-128
            state *= UINT32_C(0x7feb352d);
     d90:	02860fb3          	mul	t6,a2,s0
            state ^= state >> 15;
     d94:	00ff5593          	srli	a1,t5,0xf
     d98:	01e5c5b3          	xor	a1,a1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d9c:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     da0:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     da4:	02868f33          	mul	t5,a3,s0
            state ^= state >> 15;
     da8:	00ffd613          	srli	a2,t6,0xf
     dac:	01f64633          	xor	a2,a2,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     db0:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     db4:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     db8:	00ff5693          	srli	a3,t5,0xf
     dbc:	01e6c6b3          	xor	a3,a3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dc0:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     dc4:	f8068693          	addi	a3,a3,-128
     dc8:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     dcc:	01812683          	lw	a3,24(sp)
            input[row * 8U + channel] = pixel == 0U
     dd0:	01d70023          	sb	t4,0(a4)
     dd4:	006700a3          	sb	t1,1(a4)
     dd8:	01170123          	sb	a7,2(a4)
     ddc:	010701a3          	sb	a6,3(a4)
     de0:	00a70223          	sb	a0,4(a4)
     de4:	00b702a3          	sb	a1,5(a4)
     de8:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     dec:	00870713          	addi	a4,a4,8
     df0:	00138393          	addi	t2,t2,1
     df4:	01c787b3          	add	a5,a5,t3
     df8:	ecd712e3          	bne	a4,a3,cbc <main+0x1ec>
    __asm__ volatile ("" ::: "memory");
     dfc:	04c12303          	lw	t1,76(sp)
     e00:	00612823          	sw	t1,16(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     e04:	434000ef          	jal	1238 <neorv32_cpu_get_cycle>
     e08:	00050b13          	mv	s6,a0
     e0c:	00b12a23          	sw	a1,20(sp)
     e10:	428000ef          	jal	1238 <neorv32_cpu_get_cycle>
     e14:	00050a93          	mv	s5,a0
     e18:	04b12623          	sw	a1,76(sp)
     e1c:	41c000ef          	jal	1238 <neorv32_cpu_get_cycle>
     e20:	00050b93          	mv	s7,a0
     e24:	00058d93          	mv	s11,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw);
     e28:	a7dff0ef          	jal	8a4 <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     e2c:	40c000ef          	jal	1238 <neorv32_cpu_get_cycle>
     e30:	00050c93          	mv	s9,a0
     e34:	04b12823          	sw	a1,80(sp)
     e38:	400000ef          	jal	1238 <neorv32_cpu_get_cycle>
     e3c:	00050c13          	mv	s8,a0
     e40:	00058d13          	mv	s10,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi);
     e44:	b7cff0ef          	jal	1c0 <layer_axi.constprop.0>
     e48:	00050a13          	mv	s4,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     e4c:	3ec000ef          	jal	1238 <neorv32_cpu_get_cycle>
        const uint64_t axi_cycles = read_cycles() - axi_start;

        if (polls == 0U) {
     e50:	01012303          	lw	t1,16(sp)
     e54:	320a0263          	beqz	s4,1178 <main+0x6a8>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e58:	05012783          	lw	a5,80(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e5c:	41a586b3          	sub	a3,a1,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e60:	04c12703          	lw	a4,76(sp)
     e64:	01412583          	lw	a1,20(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e68:	417c8bb3          	sub	s7,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e6c:	41850c33          	sub	s8,a0,s8
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e70:	017cb833          	sltu	a6,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e74:	01853533          	sltu	a0,a0,s8
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e78:	416a8b33          	sub	s6,s5,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e7c:	41b787b3          	sub	a5,a5,s11
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e80:	016ab633          	sltu	a2,s5,s6
     e84:	40b70733          	sub	a4,a4,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e88:	410787b3          	sub	a5,a5,a6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e8c:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e90:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     e94:	000b8593          	mv	a1,s7
     e98:	00078613          	mv	a2,a5
     e9c:	2cf6f063          	bgeu	a3,a5,115c <main+0x68c>
     ea0:	000c0593          	mv	a1,s8
     ea4:	00068613          	mv	a2,a3
     ea8:	22c77663          	bgeu	a4,a2,10d4 <main+0x604>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     eac:	00eb6633          	or	a2,s6,a4
     eb0:	22060663          	beqz	a2,10dc <main+0x60c>
     eb4:	02012603          	lw	a2,32(sp)
     eb8:	fff64613          	not	a2,a2
     ebc:	22071063          	bnez	a4,10dc <main+0x60c>
     ec0:	21666e63          	bltu	a2,s6,10dc <main+0x60c>
    timing->total += cycles;
     ec4:	02012703          	lw	a4,32(sp)
     ec8:	01670733          	add	a4,a4,s6
     ecc:	02e12023          	sw	a4,32(sp)
    if (cycles < timing->min) {
     ed0:	02412703          	lw	a4,36(sp)
     ed4:	00eb7463          	bgeu	s6,a4,edc <main+0x40c>
     ed8:	03612223          	sw	s6,36(sp)
    if (cycles > timing->max) {
     edc:	02812703          	lw	a4,40(sp)
     ee0:	01677463          	bgeu	a4,s6,ee8 <main+0x418>
     ee4:	03612423          	sw	s6,40(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     ee8:	00fbe733          	or	a4,s7,a5
     eec:	1e070863          	beqz	a4,10dc <main+0x60c>
     ef0:	02c12703          	lw	a4,44(sp)
     ef4:	fff74713          	not	a4,a4
     ef8:	1e079263          	bnez	a5,10dc <main+0x60c>
     efc:	1f776063          	bltu	a4,s7,10dc <main+0x60c>
    timing->total += cycles;
     f00:	02c12783          	lw	a5,44(sp)
     f04:	017787b3          	add	a5,a5,s7
     f08:	02f12623          	sw	a5,44(sp)
    if (cycles < timing->min) {
     f0c:	03412783          	lw	a5,52(sp)
     f10:	00fbf463          	bgeu	s7,a5,f18 <main+0x448>
     f14:	03712a23          	sw	s7,52(sp)
    if (cycles > timing->max) {
     f18:	03812783          	lw	a5,56(sp)
     f1c:	0177f463          	bgeu	a5,s7,f24 <main+0x454>
     f20:	03712c23          	sw	s7,56(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f24:	00dc67b3          	or	a5,s8,a3
     f28:	1a078a63          	beqz	a5,10dc <main+0x60c>
     f2c:	03012783          	lw	a5,48(sp)
     f30:	fff7c793          	not	a5,a5
     f34:	1a069463          	bnez	a3,10dc <main+0x60c>
     f38:	1b87e263          	bltu	a5,s8,10dc <main+0x60c>
    timing->total += cycles;
     f3c:	03012783          	lw	a5,48(sp)
     f40:	018787b3          	add	a5,a5,s8
     f44:	02f12823          	sw	a5,48(sp)
    if (cycles < timing->min) {
     f48:	04412783          	lw	a5,68(sp)
     f4c:	22fc6263          	bltu	s8,a5,1170 <main+0x6a0>
    if (cycles > timing->max) {
     f50:	04012783          	lw	a5,64(sp)
     f54:	2187ea63          	bltu	a5,s8,1168 <main+0x698>
            !record_timing(&empty, empty_cycles) || !record_timing(&sw, sw_cycles) ||
            !record_timing(&axi, axi_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
            break;
        }
        total_polls += polls;
     f58:	03c12783          	lw	a5,60(sp)
     f5c:	05412e03          	lw	t3,84(sp)
     f60:	05812e83          	lw	t4,88(sp)
     f64:	014787b3          	add	a5,a5,s4
     f68:	02f12e23          	sw	a5,60(sp)
        for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
     f6c:	05c12f03          	lw	t5,92(sp)
     f70:	800007b7          	lui	a5,0x80000
     f74:	04078793          	addi	a5,a5,64 # 80000040 <output_sw>
     f78:	00631893          	slli	a7,t1,0x6
     f7c:	800005b7          	lui	a1,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f80:	01000537          	lui	a0,0x1000
     f84:	04078813          	addi	a6,a5,64
     f88:	40f888b3          	sub	a7,a7,a5
     f8c:	00058593          	mv	a1,a1
     f90:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     f94:	00078703          	lb	a4,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     f98:	00058683          	lb	a3,0(a1) # 80000000 <output_axi>
        for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
     f9c:	00158593          	addi	a1,a1,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     fa0:	0ff77613          	zext.b	a2,a4
     fa4:	009644b3          	xor	s1,a2,s1
     fa8:	0ff6f613          	zext.b	a2,a3
     fac:	013649b3          	xor	s3,a2,s3
     fb0:	02a484b3          	mul	s1,s1,a0
     fb4:	02a989b3          	mul	s3,s3,a0
            if (output_sw[i] != output_axi[i]) {
     fb8:	00e68c63          	beq	a3,a4,fd0 <main+0x500>
                if (mismatches == 0U) {
     fbc:	00091863          	bnez	s2,fcc <main+0x4fc>
                    first_mismatch = block * BLOCK_OUTPUTS + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
     fc0:	00068e13          	mv	t3,a3
                    first_sw = output_sw[i];
     fc4:	00070e93          	mv	t4,a4
                    first_mismatch = block * BLOCK_OUTPUTS + i;
     fc8:	00f88f33          	add	t5,a7,a5
                }
                ++mismatches;
     fcc:	00190913          	addi	s2,s2,1
        for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
     fd0:	00178793          	addi	a5,a5,1
     fd4:	fcf810e3          	bne	a6,a5,f94 <main+0x4c4>
    for (; block < VWW_BLOCKS; ++block) {
     fd8:	05c12a23          	sw	t3,84(sp)
     fdc:	05d12c23          	sw	t4,88(sp)
     fe0:	05e12e23          	sw	t5,92(sp)
     fe4:	00130313          	addi	t1,t1,1
     fe8:	01000793          	li	a5,16
     fec:	c6f312e3          	bne	t1,a5,c50 <main+0x180>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    neorv32_uart0_puts("END_VWW_AXI\n");
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
     ff0:	04000793          	li	a5,64
     ff4:	04f12423          	sw	a5,72(sp)
     ff8:	00030e13          	mv	t3,t1
     ffc:	00048813          	mv	a6,s1
    1000:	01203433          	snez	s0,s2
    if (mismatches != 0U) {
    1004:	10091263          	bnez	s2,1108 <main+0x638>
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1008:	03c12783          	lw	a5,60(sp)
    100c:	04812883          	lw	a7,72(sp)
    1010:	01012023          	sw	a6,0(sp)
    1014:	00f12423          	sw	a5,8(sp)
    1018:	03012803          	lw	a6,48(sp)
    101c:	02c12783          	lw	a5,44(sp)
    1020:	000025b7          	lui	a1,0x2
    1024:	006e1693          	slli	a3,t3,0x6
    1028:	000e0613          	mv	a2,t3
    102c:	01312223          	sw	s3,4(sp)
    1030:	00090713          	mv	a4,s2
    1034:	1a058593          	addi	a1,a1,416 # 21a0 <__fini_array_end+0x54>
    1038:	fff50537          	lui	a0,0xfff50
    103c:	048010ef          	jal	2084 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    1040:	04012783          	lw	a5,64(sp)
    1044:	04412703          	lw	a4,68(sp)
    1048:	03812683          	lw	a3,56(sp)
    104c:	03412603          	lw	a2,52(sp)
    1050:	000025b7          	lui	a1,0x2
    1054:	1c858593          	addi	a1,a1,456 # 21c8 <__fini_array_end+0x7c>
    1058:	fff50537          	lui	a0,0xfff50
    105c:	028010ef          	jal	2084 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    1060:	02812703          	lw	a4,40(sp)
    1064:	02412683          	lw	a3,36(sp)
    1068:	02012603          	lw	a2,32(sp)
    106c:	000025b7          	lui	a1,0x2
    1070:	1e458593          	addi	a1,a1,484 # 21e4 <__fini_array_end+0x98>
    1074:	fff50537          	lui	a0,0xfff50
    1078:	00c010ef          	jal	2084 <neorv32_uart_printf>
    neorv32_uart0_puts("END_VWW_AXI\n");
    107c:	000025b7          	lui	a1,0x2
    1080:	1f858593          	addi	a1,a1,504 # 21f8 <__fini_array_end+0xac>
    1084:	fff50537          	lui	a0,0xfff50
    1088:	409000ef          	jal	1c90 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    108c:	80000537          	lui	a0,0x80000
    1090:	1bc000ef          	jal	124c <neorv32_gpio_port_set>
}
    1094:	09c12083          	lw	ra,156(sp)
    1098:	00040513          	mv	a0,s0
    109c:	09812403          	lw	s0,152(sp)
    10a0:	09412483          	lw	s1,148(sp)
    10a4:	09012903          	lw	s2,144(sp)
    10a8:	08c12983          	lw	s3,140(sp)
    10ac:	08812a03          	lw	s4,136(sp)
    10b0:	08412a83          	lw	s5,132(sp)
    10b4:	08012b03          	lw	s6,128(sp)
    10b8:	07c12b83          	lw	s7,124(sp)
    10bc:	07812c03          	lw	s8,120(sp)
    10c0:	07412c83          	lw	s9,116(sp)
    10c4:	07012d03          	lw	s10,112(sp)
    10c8:	06c12d83          	lw	s11,108(sp)
    10cc:	0a010113          	addi	sp,sp,160
    10d0:	00008067          	ret
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    10d4:	00e61463          	bne	a2,a4,10dc <main+0x60c>
    10d8:	dcbb6ae3          	bltu	s6,a1,eac <main+0x3dc>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    10dc:	000025b7          	lui	a1,0x2
    10e0:	00912a23          	sw	s1,20(sp)
    10e4:	16458593          	addi	a1,a1,356 # 2164 <__fini_array_end+0x18>
    10e8:	00030613          	mv	a2,t1
    10ec:	00612823          	sw	t1,16(sp)
    10f0:	fff50537          	lui	a0,0xfff50
    10f4:	791000ef          	jal	2084 <neorv32_uart_printf>
            break;
    10f8:	01012e03          	lw	t3,16(sp)
    10fc:	01412803          	lw	a6,20(sp)
    1100:	00100413          	li	s0,1
    if (mismatches != 0U) {
    1104:	f00902e3          	beqz	s2,1008 <main+0x538>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    1108:	05412703          	lw	a4,84(sp)
    110c:	05812683          	lw	a3,88(sp)
    1110:	05c12603          	lw	a2,92(sp)
    1114:	000025b7          	lui	a1,0x2
    1118:	18058593          	addi	a1,a1,384 # 2180 <__fini_array_end+0x34>
    111c:	fff50537          	lui	a0,0xfff50
    1120:	01012a23          	sw	a6,20(sp)
    1124:	01c12823          	sw	t3,16(sp)
    1128:	75d000ef          	jal	2084 <neorv32_uart_printf>
    112c:	01412803          	lw	a6,20(sp)
    1130:	01012e03          	lw	t3,16(sp)
    1134:	ed5ff06f          	j	1008 <main+0x538>
            input[row * 8U + channel] = pixel == 0U
    1138:	f8000e93          	li	t4,-128
    113c:	000e8313          	mv	t1,t4
    1140:	000e8893          	mv	a7,t4
    1144:	000e8813          	mv	a6,t4
    1148:	000e8513          	mv	a0,t4
    114c:	000e8593          	mv	a1,t4
    1150:	000e8613          	mv	a2,t4
    1154:	000e8693          	mv	a3,t4
    1158:	c71ff06f          	j	dc8 <main+0x2f8>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    115c:	d4d796e3          	bne	a5,a3,ea8 <main+0x3d8>
    1160:	d57c74e3          	bgeu	s8,s7,ea8 <main+0x3d8>
    1164:	d3dff06f          	j	ea0 <main+0x3d0>
    if (cycles > timing->max) {
    1168:	05812023          	sw	s8,64(sp)
    116c:	dedff06f          	j	f58 <main+0x488>
    if (cycles < timing->min) {
    1170:	05812223          	sw	s8,68(sp)
    1174:	dddff06f          	j	f50 <main+0x480>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1178:	000025b7          	lui	a1,0x2
    117c:	00912a23          	sw	s1,20(sp)
    1180:	14c58593          	addi	a1,a1,332 # 214c <__fini_array_end>
    1184:	00030613          	mv	a2,t1
    1188:	f69ff06f          	j	10f0 <main+0x620>

0000118c <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    118c:	000027b7          	lui	a5,0x2
    1190:	20878793          	addi	a5,a5,520 # 2208 <__fini_array_end+0xbc>
    1194:	0047a683          	lw	a3,4(a5)
    1198:	0087a703          	lw	a4,8(a5)
    119c:	0007a803          	lw	a6,0(a5)
    11a0:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    11a4:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    11a8:	00d12823          	sw	a3,16(sp)
    11ac:	00e12a23          	sw	a4,20(sp)
    11b0:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    11b4:	00012e23          	sw	zero,28(sp)
    11b8:	02012023          	sw	zero,32(sp)
    11bc:	02012223          	sw	zero,36(sp)
    11c0:	02012423          	sw	zero,40(sp)
    11c4:	02012623          	sw	zero,44(sp)
    11c8:	02012823          	sw	zero,48(sp)
    11cc:	02012a23          	sw	zero,52(sp)
    11d0:	02012c23          	sw	zero,56(sp)
    11d4:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    11d8:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    11dc:	ffe60693          	addi	a3,a2,-2
    11e0:	00e00793          	li	a5,14
    11e4:	03f10713          	addi	a4,sp,63
    11e8:	04d7e263          	bltu	a5,a3,122c <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    11ec:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    11f0:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    11f4:	00058693          	mv	a3,a1
    num /= base;
    11f8:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    11fc:	00f107b3          	add	a5,sp,a5
    1200:	00c7c783          	lbu	a5,12(a5)
    1204:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1208:	fec6f2e3          	bgeu	a3,a2,11ec <neorv32_aux_itoa+0x60>
    120c:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1210:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    1214:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1218:	00070663          	beqz	a4,1224 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    121c:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    1220:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    1224:	04010713          	addi	a4,sp,64
    1228:	fef714e3          	bne	a4,a5,1210 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    122c:	00050023          	sb	zero,0(a0)
}
    1230:	04010113          	addi	sp,sp,64
    1234:	00008067          	ret

00001238 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1238:	c80027f3          	rdcycleh	a5
    123c:	c0002573          	rdcycle	a0
    1240:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    1244:	fef59ae3          	bne	a1,a5,1238 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    1248:	00008067          	ret

0000124c <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    124c:	fffc07b7          	lui	a5,0xfffc0
    1250:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    1254:	00008067          	ret

00001258 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1258:	34011073          	csrw	mscratch,sp
    125c:	f8010113          	addi	sp,sp,-128
    1260:	00112223          	sw	ra,4(sp)
    1264:	340110f3          	csrrw	ra,mscratch,sp
    1268:	00112423          	sw	ra,8(sp)
    126c:	00312623          	sw	gp,12(sp)
    1270:	00412823          	sw	tp,16(sp)
    1274:	00512a23          	sw	t0,20(sp)
    1278:	00612c23          	sw	t1,24(sp)
    127c:	00712e23          	sw	t2,28(sp)
    1280:	02812023          	sw	s0,32(sp)
    1284:	02912223          	sw	s1,36(sp)
    1288:	02a12423          	sw	a0,40(sp)
    128c:	02b12623          	sw	a1,44(sp)
    1290:	02c12823          	sw	a2,48(sp)
    1294:	02d12a23          	sw	a3,52(sp)
    1298:	02e12c23          	sw	a4,56(sp)
    129c:	02f12e23          	sw	a5,60(sp)
    12a0:	05012023          	sw	a6,64(sp)
    12a4:	05112223          	sw	a7,68(sp)
    12a8:	05212423          	sw	s2,72(sp)
    12ac:	05312623          	sw	s3,76(sp)
    12b0:	05412823          	sw	s4,80(sp)
    12b4:	05512a23          	sw	s5,84(sp)
    12b8:	05612c23          	sw	s6,88(sp)
    12bc:	05712e23          	sw	s7,92(sp)
    12c0:	07812023          	sw	s8,96(sp)
    12c4:	07912223          	sw	s9,100(sp)
    12c8:	07a12423          	sw	s10,104(sp)
    12cc:	07b12623          	sw	s11,108(sp)
    12d0:	07c12823          	sw	t3,112(sp)
    12d4:	07d12a23          	sw	t4,116(sp)
    12d8:	07e12c23          	sw	t5,120(sp)
    12dc:	07f12e23          	sw	t6,124(sp)
    12e0:	34202573          	csrr	a0,mcause
    12e4:	01855593          	srli	a1,a0,0x18
    12e8:	01f57613          	andi	a2,a0,31
    12ec:	00261613          	slli	a2,a2,0x2
    12f0:	00b60633          	add	a2,a2,a1
    12f4:	7ffff517          	auipc	a0,0x7ffff
    12f8:	dec50513          	addi	a0,a0,-532 # 800000e0 <__neorv32_rte_vector_lut>
    12fc:	00a60633          	add	a2,a2,a0
    1300:	00062603          	lw	a2,0(a2)
    1304:	000600e7          	jalr	a2
    1308:	34202573          	csrr	a0,mcause
    130c:	00054c63          	bltz	a0,1324 <__neorv32_rte_core+0xcc>
    1310:	00100593          	li	a1,1
    1314:	00b50863          	beq	a0,a1,1324 <__neorv32_rte_core+0xcc>
    1318:	341025f3          	csrr	a1,mepc
    131c:	00458513          	addi	a0,a1,4
    1320:	34151073          	csrw	mepc,a0
    1324:	00412083          	lw	ra,4(sp)
    1328:	00c12183          	lw	gp,12(sp)
    132c:	01012203          	lw	tp,16(sp)
    1330:	01412283          	lw	t0,20(sp)
    1334:	01812303          	lw	t1,24(sp)
    1338:	01c12383          	lw	t2,28(sp)
    133c:	02012403          	lw	s0,32(sp)
    1340:	02412483          	lw	s1,36(sp)
    1344:	02812503          	lw	a0,40(sp)
    1348:	02c12583          	lw	a1,44(sp)
    134c:	03012603          	lw	a2,48(sp)
    1350:	03412683          	lw	a3,52(sp)
    1354:	03812703          	lw	a4,56(sp)
    1358:	03c12783          	lw	a5,60(sp)
    135c:	04012803          	lw	a6,64(sp)
    1360:	04412883          	lw	a7,68(sp)
    1364:	04812903          	lw	s2,72(sp)
    1368:	04c12983          	lw	s3,76(sp)
    136c:	05012a03          	lw	s4,80(sp)
    1370:	05412a83          	lw	s5,84(sp)
    1374:	05812b03          	lw	s6,88(sp)
    1378:	05c12b83          	lw	s7,92(sp)
    137c:	06012c03          	lw	s8,96(sp)
    1380:	06412c83          	lw	s9,100(sp)
    1384:	06812d03          	lw	s10,104(sp)
    1388:	06c12d83          	lw	s11,108(sp)
    138c:	07012e03          	lw	t3,112(sp)
    1390:	07412e83          	lw	t4,116(sp)
    1394:	07812f03          	lw	t5,120(sp)
    1398:	07c12f83          	lw	t6,124(sp)
    139c:	00812103          	lw	sp,8(sp)
    13a0:	30200073          	mret

000013a4 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    13a4:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13a8:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    13ac:	02112e23          	sw	ra,60(sp)
    13b0:	02812c23          	sw	s0,56(sp)
    13b4:	02912a23          	sw	s1,52(sp)
    13b8:	03212823          	sw	s2,48(sp)
    13bc:	03312623          	sw	s3,44(sp)
    13c0:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13c4:	7f0000ef          	jal	1bb4 <neorv32_uart_available>
    13c8:	0c051463          	bnez	a0,1490 <__neorv32_rte_panic+0xec>
    13cc:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    13d0:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13d4:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    13d8:	08078e63          	beqz	a5,1474 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13dc:	7d8000ef          	jal	1bb4 <neorv32_uart_available>
    13e0:	0c051263          	bnez	a0,14a4 <__neorv32_rte_panic+0x100>
    13e4:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    13e8:	00b7d713          	srli	a4,a5,0xb
    13ec:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13f0:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    13f4:	04070263          	beqz	a4,1438 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13f8:	7bc000ef          	jal	1bb4 <neorv32_uart_available>
    13fc:	0a051e63          	bnez	a0,14b8 <__neorv32_rte_panic+0x114>
    1400:	34202973          	csrr	s2,mcause
  switch (cause) {
    1404:	00b00793          	li	a5,11
    1408:	0527fa63          	bgeu	a5,s2,145c <__neorv32_rte_panic+0xb8>
    140c:	800007b7          	lui	a5,0x80000
    1410:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    1414:	00f907b3          	add	a5,s2,a5
    1418:	01c00713          	li	a4,28
    141c:	0af76863          	bltu	a4,a5,14cc <__neorv32_rte_panic+0x128>
    1420:	00002737          	lui	a4,0x2
    1424:	00279793          	slli	a5,a5,0x2
    1428:	61070713          	addi	a4,a4,1552 # 2610 <vww_weights+0x80>
    142c:	00e787b3          	add	a5,a5,a4
    1430:	0007a783          	lw	a5,0(a5)
    1434:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1438:	77c000ef          	jal	1bb4 <neorv32_uart_available>
    143c:	fc0502e3          	beqz	a0,1400 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1440:	000025b7          	lui	a1,0x2
    1444:	24c58593          	addi	a1,a1,588 # 224c <__fini_array_end+0x100>
    1448:	fff50537          	lui	a0,0xfff50
    144c:	045000ef          	jal	1c90 <neorv32_uart_puts>
    1450:	34202973          	csrr	s2,mcause
  switch (cause) {
    1454:	00b00793          	li	a5,11
    1458:	fb27eae3          	bltu	a5,s2,140c <__neorv32_rte_panic+0x68>
    145c:	00002737          	lui	a4,0x2
    1460:	68470713          	addi	a4,a4,1668 # 2684 <vww_weights+0xf4>
    1464:	00291793          	slli	a5,s2,0x2
    1468:	00e787b3          	add	a5,a5,a4
    146c:	0007a783          	lw	a5,0(a5)
    1470:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1474:	740000ef          	jal	1bb4 <neorv32_uart_available>
    1478:	f60506e3          	beqz	a0,13e4 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    147c:	000025b7          	lui	a1,0x2
    1480:	24058593          	addi	a1,a1,576 # 2240 <__fini_array_end+0xf4>
    1484:	fff50537          	lui	a0,0xfff50
    1488:	009000ef          	jal	1c90 <neorv32_uart_puts>
    148c:	f59ff06f          	j	13e4 <__neorv32_rte_panic+0x40>
    1490:	000025b7          	lui	a1,0x2
    1494:	21c58593          	addi	a1,a1,540 # 221c <__fini_array_end+0xd0>
    1498:	fff50537          	lui	a0,0xfff50
    149c:	7f4000ef          	jal	1c90 <neorv32_uart_puts>
    14a0:	f2dff06f          	j	13cc <__neorv32_rte_panic+0x28>
    14a4:	000025b7          	lui	a1,0x2
    14a8:	23858593          	addi	a1,a1,568 # 2238 <__fini_array_end+0xec>
    14ac:	fff50537          	lui	a0,0xfff50
    14b0:	7e0000ef          	jal	1c90 <neorv32_uart_puts>
    14b4:	f31ff06f          	j	13e4 <__neorv32_rte_panic+0x40>
    14b8:	000025b7          	lui	a1,0x2
    14bc:	24858593          	addi	a1,a1,584 # 2248 <__fini_array_end+0xfc>
    14c0:	fff50537          	lui	a0,0xfff50
    14c4:	7cc000ef          	jal	1c90 <neorv32_uart_puts>
    14c8:	f39ff06f          	j	1400 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14cc:	fff50537          	lui	a0,0xfff50
    14d0:	6e4000ef          	jal	1bb4 <neorv32_uart_available>
    14d4:	62051a63          	bnez	a0,1b08 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    14d8:	00002437          	lui	s0,0x2
    14dc:	52c40413          	addi	s0,s0,1324 # 252c <__fini_array_end+0x3e0>
    14e0:	00042583          	lw	a1,0(s0)
    14e4:	00442603          	lw	a2,4(s0)
    14e8:	00842683          	lw	a3,8(s0)
    14ec:	00c42703          	lw	a4,12(s0)
    14f0:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14f4:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    14f8:	00b12623          	sw	a1,12(sp)
    14fc:	00c12823          	sw	a2,16(sp)
    1500:	00d12a23          	sw	a3,20(sp)
    1504:	00e12c23          	sw	a4,24(sp)
    1508:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    150c:	6a8000ef          	jal	1bb4 <neorv32_uart_available>
    1510:	50051a63          	bnez	a0,1a24 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1514:	00100993          	li	s3,1
    1518:	0480006f          	j	1560 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    151c:	fff50537          	lui	a0,0xfff50
    1520:	00002437          	lui	s0,0x2
    1524:	690000ef          	jal	1bb4 <neorv32_uart_available>
    1528:	52c40413          	addi	s0,s0,1324 # 252c <__fini_array_end+0x3e0>
    152c:	fe0504e3          	beqz	a0,1514 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1530:	000025b7          	lui	a1,0x2
    1534:	28058593          	addi	a1,a1,640 # 2280 <__fini_array_end+0x134>
    1538:	fff50537          	lui	a0,0xfff50
    153c:	754000ef          	jal	1c90 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1540:	00100993          	li	s3,1
    1544:	01c0006f          	j	1560 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1548:	fff50537          	lui	a0,0xfff50
    154c:	668000ef          	jal	1bb4 <neorv32_uart_available>
    1550:	5e051063          	bnez	a0,1b30 <__neorv32_rte_panic_halt+0x4a8>
    1554:	00002437          	lui	s0,0x2
    1558:	52c40413          	addi	s0,s0,1324 # 252c <__fini_array_end+0x3e0>
  uint32_t fatal = 0;
    155c:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1560:	fff50537          	lui	a0,0xfff50
    1564:	650000ef          	jal	1bb4 <neorv32_uart_available>
    1568:	56051263          	bnez	a0,1acc <__neorv32_rte_panic_halt+0x444>
    156c:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1570:	00042583          	lw	a1,0(s0)
    1574:	00442603          	lw	a2,4(s0)
    1578:	00842683          	lw	a3,8(s0)
    157c:	00c42703          	lw	a4,12(s0)
    1580:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1584:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1588:	00b12623          	sw	a1,12(sp)
    158c:	00c12823          	sw	a2,16(sp)
    1590:	00d12a23          	sw	a3,20(sp)
    1594:	00e12c23          	sw	a4,24(sp)
    1598:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    159c:	618000ef          	jal	1bb4 <neorv32_uart_available>
    15a0:	4e051063          	bnez	a0,1a80 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15a4:	fff50537          	lui	a0,0xfff50
    15a8:	60c000ef          	jal	1bb4 <neorv32_uart_available>
    15ac:	4c051063          	bnez	a0,1a6c <__neorv32_rte_panic_halt+0x3e4>
    15b0:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    15b4:	00042583          	lw	a1,0(s0)
    15b8:	00442603          	lw	a2,4(s0)
    15bc:	00842683          	lw	a3,8(s0)
    15c0:	00c42703          	lw	a4,12(s0)
    15c4:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c8:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15cc:	00b12623          	sw	a1,12(sp)
    15d0:	00c12823          	sw	a2,16(sp)
    15d4:	00d12a23          	sw	a3,20(sp)
    15d8:	00e12c23          	sw	a4,24(sp)
    15dc:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e0:	5d4000ef          	jal	1bb4 <neorv32_uart_available>
    15e4:	02051c63          	bnez	a0,161c <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    15e8:	06094c63          	bltz	s2,1660 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    15ec:	08099863          	bnez	s3,167c <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f0:	fff50537          	lui	a0,0xfff50
    15f4:	5c0000ef          	jal	1bb4 <neorv32_uart_available>
    15f8:	0a051263          	bnez	a0,169c <__neorv32_rte_panic_halt+0x14>
}
    15fc:	03c12083          	lw	ra,60(sp)
    1600:	03812403          	lw	s0,56(sp)
    1604:	03412483          	lw	s1,52(sp)
    1608:	03012903          	lw	s2,48(sp)
    160c:	02c12983          	lw	s3,44(sp)
    1610:	02812a03          	lw	s4,40(sp)
    1614:	04010113          	addi	sp,sp,64
    1618:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    161c:	03000593          	li	a1,48
    1620:	fff50537          	lui	a0,0xfff50
    1624:	658000ef          	jal	1c7c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1628:	07800593          	li	a1,120
    162c:	fff50537          	lui	a0,0xfff50
    1630:	64c000ef          	jal	1c7c <neorv32_uart_putc>
    1634:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1638:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    163c:	0084d7b3          	srl	a5,s1,s0
    1640:	00f7f793          	andi	a5,a5,15
    1644:	00f107b3          	add	a5,sp,a5
    1648:	00c7c583          	lbu	a1,12(a5)
    164c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1650:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1654:	628000ef          	jal	1c7c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1658:	ff4412e3          	bne	s0,s4,163c <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    165c:	f80958e3          	bgez	s2,15ec <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1660:	fff50537          	lui	a0,0xfff50
    1664:	550000ef          	jal	1bb4 <neorv32_uart_available>
    1668:	48051663          	bnez	a0,1af4 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    166c:	00100793          	li	a5,1
    1670:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1674:	3047b073          	csrc	mie,a5
  if (fatal) {
    1678:	f6098ce3          	beqz	s3,15f0 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    167c:	fff50537          	lui	a0,0xfff50
    1680:	534000ef          	jal	1bb4 <neorv32_uart_available>
    1684:	44051e63          	bnez	a0,1ae0 <__neorv32_rte_panic_halt+0x458>

00001688 <__neorv32_rte_panic_halt>:
    asm volatile (
    1688:	10500073          	wfi
    168c:	ffdff06f          	j	1688 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1690:	fff50537          	lui	a0,0xfff50
    1694:	520000ef          	jal	1bb4 <neorv32_uart_available>
    1698:	f60502e3          	beqz	a0,15fc <__neorv32_rte_panic+0x258>
}
    169c:	03812403          	lw	s0,56(sp)
    16a0:	03c12083          	lw	ra,60(sp)
    16a4:	03412483          	lw	s1,52(sp)
    16a8:	03012903          	lw	s2,48(sp)
    16ac:	02c12983          	lw	s3,44(sp)
    16b0:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    16b4:	000025b7          	lui	a1,0x2
    16b8:	51058593          	addi	a1,a1,1296 # 2510 <__fini_array_end+0x3c4>
    16bc:	fff50537          	lui	a0,0xfff50
}
    16c0:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    16c4:	5cc0006f          	j	1c90 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16c8:	fff50537          	lui	a0,0xfff50
    16cc:	4e8000ef          	jal	1bb4 <neorv32_uart_available>
    16d0:	44051663          	bnez	a0,1b1c <__neorv32_rte_panic_halt+0x494>
    16d4:	00002437          	lui	s0,0x2
    16d8:	52c40413          	addi	s0,s0,1324 # 252c <__fini_array_end+0x3e0>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16dc:	00090993          	mv	s3,s2
    16e0:	e81ff06f          	j	1560 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16e4:	fff50537          	lui	a0,0xfff50
    16e8:	4cc000ef          	jal	1bb4 <neorv32_uart_available>
    16ec:	e60504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    16f0:	000025b7          	lui	a1,0x2
    16f4:	2e458593          	addi	a1,a1,740 # 22e4 <__fini_array_end+0x198>
    16f8:	fff50537          	lui	a0,0xfff50
    16fc:	594000ef          	jal	1c90 <neorv32_uart_puts>
    1700:	e55ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1704:	fff50537          	lui	a0,0xfff50
    1708:	4ac000ef          	jal	1bb4 <neorv32_uart_available>
    170c:	e40504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1710:	000025b7          	lui	a1,0x2
    1714:	2b858593          	addi	a1,a1,696 # 22b8 <__fini_array_end+0x16c>
    1718:	fff50537          	lui	a0,0xfff50
    171c:	574000ef          	jal	1c90 <neorv32_uart_puts>
    1720:	e35ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1724:	fff50537          	lui	a0,0xfff50
    1728:	48c000ef          	jal	1bb4 <neorv32_uart_available>
    172c:	e20504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1730:	000025b7          	lui	a1,0x2
    1734:	2d058593          	addi	a1,a1,720 # 22d0 <__fini_array_end+0x184>
    1738:	fff50537          	lui	a0,0xfff50
    173c:	554000ef          	jal	1c90 <neorv32_uart_puts>
    1740:	e15ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1744:	fff50537          	lui	a0,0xfff50
    1748:	46c000ef          	jal	1bb4 <neorv32_uart_available>
    174c:	e00504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1750:	000025b7          	lui	a1,0x2
    1754:	2a058593          	addi	a1,a1,672 # 22a0 <__fini_array_end+0x154>
    1758:	fff50537          	lui	a0,0xfff50
    175c:	534000ef          	jal	1c90 <neorv32_uart_puts>
    1760:	df5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1764:	fff50537          	lui	a0,0xfff50
    1768:	44c000ef          	jal	1bb4 <neorv32_uart_available>
    176c:	de0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1770:	000025b7          	lui	a1,0x2
    1774:	31458593          	addi	a1,a1,788 # 2314 <__fini_array_end+0x1c8>
    1778:	fff50537          	lui	a0,0xfff50
    177c:	514000ef          	jal	1c90 <neorv32_uart_puts>
    1780:	dd5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1784:	fff50537          	lui	a0,0xfff50
    1788:	42c000ef          	jal	1bb4 <neorv32_uart_available>
    178c:	dc0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1790:	000025b7          	lui	a1,0x2
    1794:	33458593          	addi	a1,a1,820 # 2334 <__fini_array_end+0x1e8>
    1798:	fff50537          	lui	a0,0xfff50
    179c:	4f4000ef          	jal	1c90 <neorv32_uart_puts>
    17a0:	db5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17a4:	fff50537          	lui	a0,0xfff50
    17a8:	40c000ef          	jal	1bb4 <neorv32_uart_available>
    17ac:	da0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17b0:	000025b7          	lui	a1,0x2
    17b4:	30058593          	addi	a1,a1,768 # 2300 <__fini_array_end+0x1b4>
    17b8:	fff50537          	lui	a0,0xfff50
    17bc:	4d4000ef          	jal	1c90 <neorv32_uart_puts>
    17c0:	d95ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17c4:	fff50537          	lui	a0,0xfff50
    17c8:	3ec000ef          	jal	1bb4 <neorv32_uart_available>
    17cc:	d80504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d0:	000025b7          	lui	a1,0x2
    17d4:	38058593          	addi	a1,a1,896 # 2380 <__fini_array_end+0x234>
    17d8:	fff50537          	lui	a0,0xfff50
    17dc:	4b4000ef          	jal	1c90 <neorv32_uart_puts>
    17e0:	d75ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17e4:	fff50537          	lui	a0,0xfff50
    17e8:	3cc000ef          	jal	1bb4 <neorv32_uart_available>
    17ec:	d60504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17f0:	000025b7          	lui	a1,0x2
    17f4:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x220>
    17f8:	fff50537          	lui	a0,0xfff50
    17fc:	494000ef          	jal	1c90 <neorv32_uart_puts>
    1800:	d55ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1804:	fff50537          	lui	a0,0xfff50
    1808:	3ac000ef          	jal	1bb4 <neorv32_uart_available>
    180c:	d40504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1810:	000025b7          	lui	a1,0x2
    1814:	49458593          	addi	a1,a1,1172 # 2494 <__fini_array_end+0x348>
    1818:	fff50537          	lui	a0,0xfff50
    181c:	474000ef          	jal	1c90 <neorv32_uart_puts>
    1820:	d35ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1824:	fff50537          	lui	a0,0xfff50
    1828:	38c000ef          	jal	1bb4 <neorv32_uart_available>
    182c:	d20504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1830:	000025b7          	lui	a1,0x2
    1834:	3bc58593          	addi	a1,a1,956 # 23bc <__fini_array_end+0x270>
    1838:	fff50537          	lui	a0,0xfff50
    183c:	454000ef          	jal	1c90 <neorv32_uart_puts>
    1840:	d15ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1844:	fff50537          	lui	a0,0xfff50
    1848:	36c000ef          	jal	1bb4 <neorv32_uart_available>
    184c:	d00504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1850:	000025b7          	lui	a1,0x2
    1854:	48458593          	addi	a1,a1,1156 # 2484 <__fini_array_end+0x338>
    1858:	fff50537          	lui	a0,0xfff50
    185c:	434000ef          	jal	1c90 <neorv32_uart_puts>
    1860:	cf5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1864:	fff50537          	lui	a0,0xfff50
    1868:	34c000ef          	jal	1bb4 <neorv32_uart_available>
    186c:	ce0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1870:	000025b7          	lui	a1,0x2
    1874:	3ac58593          	addi	a1,a1,940 # 23ac <__fini_array_end+0x260>
    1878:	fff50537          	lui	a0,0xfff50
    187c:	414000ef          	jal	1c90 <neorv32_uart_puts>
    1880:	cd5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1884:	fff50537          	lui	a0,0xfff50
    1888:	32c000ef          	jal	1bb4 <neorv32_uart_available>
    188c:	cc0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1890:	000025b7          	lui	a1,0x2
    1894:	39858593          	addi	a1,a1,920 # 2398 <__fini_array_end+0x24c>
    1898:	fff50537          	lui	a0,0xfff50
    189c:	3f4000ef          	jal	1c90 <neorv32_uart_puts>
    18a0:	cb5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a4:	fff50537          	lui	a0,0xfff50
    18a8:	30c000ef          	jal	1bb4 <neorv32_uart_available>
    18ac:	ca0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18b0:	000025b7          	lui	a1,0x2
    18b4:	47058593          	addi	a1,a1,1136 # 2470 <__fini_array_end+0x324>
    18b8:	fff50537          	lui	a0,0xfff50
    18bc:	3d4000ef          	jal	1c90 <neorv32_uart_puts>
    18c0:	c95ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18c4:	fff50537          	lui	a0,0xfff50
    18c8:	2ec000ef          	jal	1bb4 <neorv32_uart_available>
    18cc:	c80504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18d0:	000025b7          	lui	a1,0x2
    18d4:	46058593          	addi	a1,a1,1120 # 2460 <__fini_array_end+0x314>
    18d8:	fff50537          	lui	a0,0xfff50
    18dc:	3b4000ef          	jal	1c90 <neorv32_uart_puts>
    18e0:	c75ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e4:	fff50537          	lui	a0,0xfff50
    18e8:	2cc000ef          	jal	1bb4 <neorv32_uart_available>
    18ec:	c60504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18f0:	000025b7          	lui	a1,0x2
    18f4:	45058593          	addi	a1,a1,1104 # 2450 <__fini_array_end+0x304>
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	394000ef          	jal	1c90 <neorv32_uart_puts>
    1900:	c55ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1904:	fff50537          	lui	a0,0xfff50
    1908:	2ac000ef          	jal	1bb4 <neorv32_uart_available>
    190c:	c40504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1910:	000025b7          	lui	a1,0x2
    1914:	44058593          	addi	a1,a1,1088 # 2440 <__fini_array_end+0x2f4>
    1918:	fff50537          	lui	a0,0xfff50
    191c:	374000ef          	jal	1c90 <neorv32_uart_puts>
    1920:	c35ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1924:	fff50537          	lui	a0,0xfff50
    1928:	28c000ef          	jal	1bb4 <neorv32_uart_available>
    192c:	c20504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1930:	000025b7          	lui	a1,0x2
    1934:	43058593          	addi	a1,a1,1072 # 2430 <__fini_array_end+0x2e4>
    1938:	fff50537          	lui	a0,0xfff50
    193c:	354000ef          	jal	1c90 <neorv32_uart_puts>
    1940:	c15ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1944:	fff50537          	lui	a0,0xfff50
    1948:	26c000ef          	jal	1bb4 <neorv32_uart_available>
    194c:	c00504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1950:	000025b7          	lui	a1,0x2
    1954:	42058593          	addi	a1,a1,1056 # 2420 <__fini_array_end+0x2d4>
    1958:	fff50537          	lui	a0,0xfff50
    195c:	334000ef          	jal	1c90 <neorv32_uart_puts>
    1960:	bf5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1964:	fff50537          	lui	a0,0xfff50
    1968:	24c000ef          	jal	1bb4 <neorv32_uart_available>
    196c:	be0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1970:	000025b7          	lui	a1,0x2
    1974:	41058593          	addi	a1,a1,1040 # 2410 <__fini_array_end+0x2c4>
    1978:	fff50537          	lui	a0,0xfff50
    197c:	314000ef          	jal	1c90 <neorv32_uart_puts>
    1980:	bd5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1984:	fff50537          	lui	a0,0xfff50
    1988:	22c000ef          	jal	1bb4 <neorv32_uart_available>
    198c:	bc0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1990:	000025b7          	lui	a1,0x2
    1994:	40058593          	addi	a1,a1,1024 # 2400 <__fini_array_end+0x2b4>
    1998:	fff50537          	lui	a0,0xfff50
    199c:	2f4000ef          	jal	1c90 <neorv32_uart_puts>
    19a0:	bb5ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19a4:	fff50537          	lui	a0,0xfff50
    19a8:	20c000ef          	jal	1bb4 <neorv32_uart_available>
    19ac:	ba0504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19b0:	000025b7          	lui	a1,0x2
    19b4:	3ec58593          	addi	a1,a1,1004 # 23ec <__fini_array_end+0x2a0>
    19b8:	fff50537          	lui	a0,0xfff50
    19bc:	2d4000ef          	jal	1c90 <neorv32_uart_puts>
    19c0:	b95ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c4:	fff50537          	lui	a0,0xfff50
    19c8:	1ec000ef          	jal	1bb4 <neorv32_uart_available>
    19cc:	b80504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19d0:	000025b7          	lui	a1,0x2
    19d4:	3dc58593          	addi	a1,a1,988 # 23dc <__fini_array_end+0x290>
    19d8:	fff50537          	lui	a0,0xfff50
    19dc:	2b4000ef          	jal	1c90 <neorv32_uart_puts>
    19e0:	b75ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19e4:	fff50537          	lui	a0,0xfff50
    19e8:	1cc000ef          	jal	1bb4 <neorv32_uart_available>
    19ec:	b60504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19f0:	000025b7          	lui	a1,0x2
    19f4:	3cc58593          	addi	a1,a1,972 # 23cc <__fini_array_end+0x280>
    19f8:	fff50537          	lui	a0,0xfff50
    19fc:	294000ef          	jal	1c90 <neorv32_uart_puts>
    1a00:	b55ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a04:	fff50537          	lui	a0,0xfff50
    1a08:	1ac000ef          	jal	1bb4 <neorv32_uart_available>
    1a0c:	b40504e3          	beqz	a0,1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a10:	000025b7          	lui	a1,0x2
    1a14:	35458593          	addi	a1,a1,852 # 2354 <__fini_array_end+0x208>
    1a18:	fff50537          	lui	a0,0xfff50
    1a1c:	274000ef          	jal	1c90 <neorv32_uart_puts>
    1a20:	b35ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1a24:	03000593          	li	a1,48
    1a28:	fff50537          	lui	a0,0xfff50
    1a2c:	250000ef          	jal	1c7c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1a30:	07800593          	li	a1,120
    1a34:	fff50537          	lui	a0,0xfff50
    1a38:	244000ef          	jal	1c7c <neorv32_uart_putc>
    1a3c:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1a40:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a44:	009957b3          	srl	a5,s2,s1
    1a48:	00f7f793          	andi	a5,a5,15
    1a4c:	00f107b3          	add	a5,sp,a5
    1a50:	00c7c583          	lbu	a1,12(a5)
    1a54:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1a58:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a5c:	220000ef          	jal	1c7c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1a60:	ff3492e3          	bne	s1,s3,1a44 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1a64:	00100993          	li	s3,1
    1a68:	af9ff06f          	j	1560 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a6c:	000025b7          	lui	a1,0x2
    1a70:	4c058593          	addi	a1,a1,1216 # 24c0 <__fini_array_end+0x374>
    1a74:	fff50537          	lui	a0,0xfff50
    1a78:	218000ef          	jal	1c90 <neorv32_uart_puts>
    1a7c:	b35ff06f          	j	15b0 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1a80:	03000593          	li	a1,48
    1a84:	fff50537          	lui	a0,0xfff50
    1a88:	03512223          	sw	s5,36(sp)
    1a8c:	1f0000ef          	jal	1c7c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1a90:	07800593          	li	a1,120
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	1e4000ef          	jal	1c7c <neorv32_uart_putc>
    1a9c:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1aa0:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1aa4:	009a57b3          	srl	a5,s4,s1
    1aa8:	00f7f793          	andi	a5,a5,15
    1aac:	00f107b3          	add	a5,sp,a5
    1ab0:	00c7c583          	lbu	a1,12(a5)
    1ab4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1ab8:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1abc:	1c0000ef          	jal	1c7c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1ac0:	ff5492e3          	bne	s1,s5,1aa4 <__neorv32_rte_panic_halt+0x41c>
    1ac4:	02412a83          	lw	s5,36(sp)
    1ac8:	addff06f          	j	15a4 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1acc:	000025b7          	lui	a1,0x2
    1ad0:	4b858593          	addi	a1,a1,1208 # 24b8 <__fini_array_end+0x36c>
    1ad4:	fff50537          	lui	a0,0xfff50
    1ad8:	1b8000ef          	jal	1c90 <neorv32_uart_puts>
    1adc:	a91ff06f          	j	156c <__neorv32_rte_panic+0x1c8>
    1ae0:	000025b7          	lui	a1,0x2
    1ae4:	4e058593          	addi	a1,a1,1248 # 24e0 <__fini_array_end+0x394>
    1ae8:	fff50537          	lui	a0,0xfff50
    1aec:	1a4000ef          	jal	1c90 <neorv32_uart_puts>
    1af0:	b99ff06f          	j	1688 <__neorv32_rte_panic_halt>
    1af4:	000025b7          	lui	a1,0x2
    1af8:	4c858593          	addi	a1,a1,1224 # 24c8 <__fini_array_end+0x37c>
    1afc:	fff50537          	lui	a0,0xfff50
    1b00:	190000ef          	jal	1c90 <neorv32_uart_puts>
    1b04:	b69ff06f          	j	166c <__neorv32_rte_panic+0x2c8>
    1b08:	000025b7          	lui	a1,0x2
    1b0c:	4a458593          	addi	a1,a1,1188 # 24a4 <__fini_array_end+0x358>
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	17c000ef          	jal	1c90 <neorv32_uart_puts>
    1b18:	9c1ff06f          	j	14d8 <__neorv32_rte_panic+0x134>
    1b1c:	000025b7          	lui	a1,0x2
    1b20:	25058593          	addi	a1,a1,592 # 2250 <__fini_array_end+0x104>
    1b24:	fff50537          	lui	a0,0xfff50
    1b28:	168000ef          	jal	1c90 <neorv32_uart_puts>
    1b2c:	ba9ff06f          	j	16d4 <__neorv32_rte_panic_halt+0x4c>
    1b30:	000025b7          	lui	a1,0x2
    1b34:	26c58593          	addi	a1,a1,620 # 226c <__fini_array_end+0x120>
    1b38:	fff50537          	lui	a0,0xfff50
    1b3c:	154000ef          	jal	1c90 <neorv32_uart_puts>
    1b40:	a15ff06f          	j	1554 <__neorv32_rte_panic+0x1b0>

00001b44 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1b44:	000027b7          	lui	a5,0x2
    1b48:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x178>
    1b4c:	30079073          	csrw	mstatus,a5
    1b50:	00000793          	li	a5,0
    1b54:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1b58:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1b5c:	04079063          	bnez	a5,1b9c <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b60:	000015b7          	lui	a1,0x1
    1b64:	80000637          	lui	a2,0x80000
    1b68:	3a458593          	addi	a1,a1,932 # 13a4 <__neorv32_rte_panic>
    1b6c:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1b70:	00000713          	li	a4,0
    1b74:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b78:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b7c:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b80:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b84:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b88:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b8c:	00f607b3          	add	a5,a2,a5
    1b90:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1b94:	00170713          	addi	a4,a4,1
    1b98:	fea710e3          	bne	a4,a0,1b78 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1b9c:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1ba0:	000017b7          	lui	a5,0x1
    1ba4:	25878793          	addi	a5,a5,600 # 1258 <__neorv32_rte_core>
    1ba8:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1bac:	30579073          	csrw	mtvec,a5
}
    1bb0:	00008067          	ret

00001bb4 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1bb4:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1bb8:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1bbc:	02e50463          	beq	a0,a4,1be4 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1bc0:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1bc4:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1bc8:	00e78463          	beq	a5,a4,1bd0 <neorv32_uart_available+0x1c>
  }
}
    1bcc:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1bd0:	fffe07b7          	lui	a5,0xfffe0
    1bd4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1bd8:	020007b7          	lui	a5,0x2000
    1bdc:	00f57533          	and	a0,a0,a5
}
    1be0:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1be4:	fffe07b7          	lui	a5,0xfffe0
    1be8:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1bec:	000207b7          	lui	a5,0x20
    1bf0:	00f57533          	and	a0,a0,a5
    1bf4:	00008067          	ret

00001bf8 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1bf8:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1bfc:	fffe07b7          	lui	a5,0xfffe0
    1c00:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1c04:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1c08:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1c0c:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1c10:	3ff00593          	li	a1,1023
    1c14:	00f5ea63          	bltu	a1,a5,1c28 <neorv32_uart_setup+0x30>
    1c18:	0300006f          	j	1c48 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1c1c:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1c20:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1c24:	00f5fe63          	bgeu	a1,a5,1c40 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1c28:	ffe68713          	addi	a4,a3,-2
    1c2c:	ffd77713          	andi	a4,a4,-3
    1c30:	fe0706e3          	beqz	a4,1c1c <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1c34:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1c38:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1c3c:	fef5e6e3          	bltu	a1,a5,1c28 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1c40:	00369693          	slli	a3,a3,0x3
    1c44:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c48:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1c4c:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c50:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1c54:	3ff7f793          	andi	a5,a5,1023
    1c58:	00d66633          	or	a2,a2,a3
    1c5c:	00679793          	slli	a5,a5,0x6
    1c60:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c64:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1c68:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c6c:	00d50463          	beq	a0,a3,1c74 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c70:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1c74:	00e52023          	sw	a4,0(a0)
}
    1c78:	00008067          	ret

00001c7c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c7c:	00052783          	lw	a5,0(a0)
    1c80:	00c79713          	slli	a4,a5,0xc
    1c84:	fe075ce3          	bgez	a4,1c7c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c88:	00b52223          	sw	a1,4(a0)
}
    1c8c:	00008067          	ret

00001c90 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1c90:	0005c683          	lbu	a3,0(a1)
    1c94:	02068863          	beqz	a3,1cc4 <neorv32_uart_puts+0x34>
    1c98:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1c9c:	00d00813          	li	a6,13
    if (c == '\n') {
    1ca0:	00a00593          	li	a1,10
    1ca4:	02b68263          	beq	a3,a1,1cc8 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ca8:	00052783          	lw	a5,0(a0)
    1cac:	00c79713          	slli	a4,a5,0xc
    1cb0:	fe075ce3          	bgez	a4,1ca8 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cb4:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1cb8:	00064683          	lbu	a3,0(a2)
    1cbc:	00160613          	addi	a2,a2,1
    1cc0:	fe0692e3          	bnez	a3,1ca4 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1cc4:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cc8:	00052783          	lw	a5,0(a0)
    1ccc:	00c79713          	slli	a4,a5,0xc
    1cd0:	fe075ce3          	bgez	a4,1cc8 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cd4:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd8:	fd1ff06f          	j	1ca8 <neorv32_uart_puts+0x18>

00001cdc <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1cdc:	fa010113          	addi	sp,sp,-96
    1ce0:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1ce4:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1ce8:	00012e23          	sw	zero,28(sp)
    1cec:	02012023          	sw	zero,32(sp)
    1cf0:	02012223          	sw	zero,36(sp)
    1cf4:	02012423          	sw	zero,40(sp)
    1cf8:	02012623          	sw	zero,44(sp)
    1cfc:	02012823          	sw	zero,48(sp)
    1d00:	02012a23          	sw	zero,52(sp)
    1d04:	02012c23          	sw	zero,56(sp)
    1d08:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1d0c:	0a070e63          	beqz	a4,1dc8 <neorv32_uart_vprintf+0xec>
    1d10:	05212823          	sw	s2,80(sp)
    1d14:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1d18:	00002937          	lui	s2,0x2
      switch (c) {
    1d1c:	000029b7          	lui	s3,0x2
    1d20:	04812c23          	sw	s0,88(sp)
    1d24:	04912a23          	sw	s1,84(sp)
    1d28:	05412423          	sw	s4,72(sp)
    1d2c:	00060813          	mv	a6,a2
    1d30:	05512223          	sw	s5,68(sp)
    1d34:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1d38:	70d90913          	addi	s2,s2,1805 # 270d <_ctype_+0x1>
      switch (c) {
    1d3c:	6b498993          	addi	s3,s3,1716 # 26b4 <vww_weights+0x124>
  while ((c = *format++)) {
    1d40:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1d44:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1d48:	00a00a13          	li	s4,10
    if (c == '%') {
    1d4c:	0c971063          	bne	a4,s1,1e0c <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1d50:	0015c783          	lbu	a5,1(a1)
    1d54:	00100693          	li	a3,1
    1d58:	00258a93          	addi	s5,a1,2
    1d5c:	01278733          	add	a4,a5,s2
    1d60:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1d64:	00377713          	andi	a4,a4,3
    1d68:	0cd70063          	beq	a4,a3,1e28 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1d6c:	02978063          	beq	a5,s1,1d8c <neorv32_uart_vprintf+0xb0>
    1d70:	f9d78713          	addi	a4,a5,-99
    1d74:	01500693          	li	a3,21
    1d78:	04e6ee63          	bltu	a3,a4,1dd4 <neorv32_uart_vprintf+0xf8>
    1d7c:	00271713          	slli	a4,a4,0x2
    1d80:	01370733          	add	a4,a4,s3
    1d84:	00072703          	lw	a4,0(a4)
    1d88:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d8c:	00042783          	lw	a5,0(s0)
    1d90:	00c79713          	slli	a4,a5,0xc
    1d94:	fe075ce3          	bgez	a4,1d8c <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1d98:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1d9c:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1da0:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1da4:	0005c703          	lbu	a4,0(a1)
    1da8:	00158613          	addi	a2,a1,1
    1dac:	fa0710e3          	bnez	a4,1d4c <neorv32_uart_vprintf+0x70>
    1db0:	05812403          	lw	s0,88(sp)
    1db4:	05412483          	lw	s1,84(sp)
    1db8:	05012903          	lw	s2,80(sp)
    1dbc:	04c12983          	lw	s3,76(sp)
    1dc0:	04812a03          	lw	s4,72(sp)
    1dc4:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1dc8:	05c12083          	lw	ra,92(sp)
    1dcc:	06010113          	addi	sp,sp,96
    1dd0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dd4:	00042703          	lw	a4,0(s0)
    1dd8:	00c71693          	slli	a3,a4,0xc
    1ddc:	fe06dce3          	bgez	a3,1dd4 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1de0:	02500713          	li	a4,37
    1de4:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1de8:	00042703          	lw	a4,0(s0)
    1dec:	00c71693          	slli	a3,a4,0xc
    1df0:	fe06dce3          	bgez	a3,1de8 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1df4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1df8:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1dfc:	0005c703          	lbu	a4,0(a1)
    1e00:	00158613          	addi	a2,a1,1
    1e04:	fa0706e3          	beqz	a4,1db0 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1e08:	f49704e3          	beq	a4,s1,1d50 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1e0c:	25470263          	beq	a4,s4,2050 <__neorv32_ram_size+0x50>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e10:	00042783          	lw	a5,0(s0)
    1e14:	00c79693          	slli	a3,a5,0xc
    1e18:	fe06dce3          	bgez	a3,1e10 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e1c:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1e20:	00060593          	mv	a1,a2
    1e24:	fd9ff06f          	j	1dfc <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1e28:	02078793          	addi	a5,a5,32
      switch (c) {
    1e2c:	0ff7f793          	zext.b	a5,a5
    1e30:	f3dff06f          	j	1d6c <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1e34:	00082583          	lw	a1,0(a6)
    1e38:	00480893          	addi	a7,a6,4
    1e3c:	01000613          	li	a2,16
    1e40:	01c10513          	addi	a0,sp,28
    1e44:	01112623          	sw	a7,12(sp)
    1e48:	b44ff0ef          	jal	118c <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1e4c:	01c10513          	addi	a0,sp,28
    1e50:	270000ef          	jal	20c0 <strlen>
          while (i--) { // add leading zeros
    1e54:	00800793          	li	a5,8
    1e58:	00c12883          	lw	a7,12(sp)
    1e5c:	02f50663          	beq	a0,a5,1e88 <neorv32_uart_vprintf+0x1ac>
    1e60:	00700693          	li	a3,7
    1e64:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e68:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1e6c:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e70:	00042783          	lw	a5,0(s0)
    1e74:	00c79713          	slli	a4,a5,0xc
    1e78:	fe075ce3          	bgez	a4,1e70 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e7c:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1e80:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1e84:	fec696e3          	bne	a3,a2,1e70 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1e88:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1e8c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1e90:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1e94:	f60684e3          	beqz	a3,1dfc <neorv32_uart_vprintf+0x120>
    1e98:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1e9c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ea0:	00d00513          	li	a0,13
    if (c == '\n') {
    1ea4:	02b68663          	beq	a3,a1,1ed0 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ea8:	00042783          	lw	a5,0(s0)
    1eac:	00c79713          	slli	a4,a5,0xc
    1eb0:	fe075ce3          	bgez	a4,1ea8 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1eb4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1eb8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ebc:	fff64683          	lbu	a3,-1(a2)
    1ec0:	fe0692e3          	bnez	a3,1ea4 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1ec4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1ec8:	000a8593          	mv	a1,s5
    1ecc:	f31ff06f          	j	1dfc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ed0:	00042783          	lw	a5,0(s0)
    1ed4:	00c79713          	slli	a4,a5,0xc
    1ed8:	fe075ce3          	bgez	a4,1ed0 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1edc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ee0:	fc9ff06f          	j	1ea8 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1ee4:	00082583          	lw	a1,0(a6)
    1ee8:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1eec:	1605ce63          	bltz	a1,2068 <__neorv32_ram_size+0x68>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1ef0:	00a00613          	li	a2,10
    1ef4:	01c10513          	addi	a0,sp,28
    1ef8:	01112623          	sw	a7,12(sp)
    1efc:	a90ff0ef          	jal	118c <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1f00:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1f04:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1f08:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1f0c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1f10:	ee0686e3          	beqz	a3,1dfc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1f14:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1f18:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f1c:	00d00513          	li	a0,13
    if (c == '\n') {
    1f20:	02b68263          	beq	a3,a1,1f44 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f24:	00042783          	lw	a5,0(s0)
    1f28:	00c79713          	slli	a4,a5,0xc
    1f2c:	fe075ce3          	bgez	a4,1f24 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1f30:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f34:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f38:	fff64683          	lbu	a3,-1(a2)
    1f3c:	f80684e3          	beqz	a3,1ec4 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1f40:	feb692e3          	bne	a3,a1,1f24 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f44:	00042783          	lw	a5,0(s0)
    1f48:	00c79713          	slli	a4,a5,0xc
    1f4c:	fe075ce3          	bgez	a4,1f44 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f50:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f54:	fd1ff06f          	j	1f24 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1f58:	00082683          	lw	a3,0(a6)
    1f5c:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f60:	00042783          	lw	a5,0(s0)
    1f64:	00c79713          	slli	a4,a5,0xc
    1f68:	fe075ce3          	bgez	a4,1f60 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f6c:	0ff6f793          	zext.b	a5,a3
    1f70:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1f74:	000a8593          	mv	a1,s5
          break;
    1f78:	e85ff06f          	j	1dfc <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1f7c:	00082583          	lw	a1,0(a6)
    1f80:	00480893          	addi	a7,a6,4
    1f84:	00a00613          	li	a2,10
    1f88:	01c10513          	addi	a0,sp,28
    1f8c:	01112623          	sw	a7,12(sp)
    1f90:	9fcff0ef          	jal	118c <neorv32_aux_itoa>
    1f94:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1f98:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1f9c:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1fa0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1fa4:	e4068ce3          	beqz	a3,1dfc <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1fa8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1fac:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fb0:	00d00513          	li	a0,13
    if (c == '\n') {
    1fb4:	02b68263          	beq	a3,a1,1fd8 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fb8:	00042783          	lw	a5,0(s0)
    1fbc:	00c79713          	slli	a4,a5,0xc
    1fc0:	fe075ce3          	bgez	a4,1fb8 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1fc4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fc8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1fcc:	fff64683          	lbu	a3,-1(a2)
    1fd0:	ee068ae3          	beqz	a3,1ec4 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1fd4:	feb692e3          	bne	a3,a1,1fb8 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fd8:	00042783          	lw	a5,0(s0)
    1fdc:	00c79713          	slli	a4,a5,0xc
    1fe0:	fe075ce3          	bgez	a4,1fd8 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fe4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fe8:	fd1ff06f          	j	1fb8 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1fec:	00082783          	lw	a5,0(a6)
    1ff0:	00480513          	addi	a0,a6,4
    1ff4:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    1ff8:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1ffc:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2000:	de068ee3          	beqz	a3,1dfc <neorv32_uart_vprintf+0x120>
    2004:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2008:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    200c:	00d00813          	li	a6,13
    if (c == '\n') {
    2010:	02b68663          	beq	a3,a1,203c <__neorv32_ram_size+0x3c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2014:	00042783          	lw	a5,0(s0)
    2018:	00c79713          	slli	a4,a5,0xc
    201c:	fe075ce3          	bgez	a4,2014 <__neorv32_ram_size+0x14>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2020:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2024:	00064683          	lbu	a3,0(a2)
    2028:	00160613          	addi	a2,a2,1
    202c:	fe0692e3          	bnez	a3,2010 <__neorv32_ram_size+0x10>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2030:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    2034:	000a8593          	mv	a1,s5
    2038:	dc5ff06f          	j	1dfc <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    203c:	00042783          	lw	a5,0(s0)
    2040:	00c79713          	slli	a4,a5,0xc
    2044:	fe075ce3          	bgez	a4,203c <__neorv32_ram_size+0x3c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2048:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    204c:	fc9ff06f          	j	2014 <__neorv32_ram_size+0x14>
    2050:	00042783          	lw	a5,0(s0)
    2054:	00c79693          	slli	a3,a5,0xc
    2058:	fe06dce3          	bgez	a3,2050 <__neorv32_ram_size+0x50>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    205c:	00d00793          	li	a5,13
    2060:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2064:	dadff06f          	j	1e10 <neorv32_uart_vprintf+0x134>
            n = -n;
    2068:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    206c:	00042783          	lw	a5,0(s0)
    2070:	00c79713          	slli	a4,a5,0xc
    2074:	fe075ce3          	bgez	a4,206c <__neorv32_ram_size+0x6c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2078:	02d00793          	li	a5,45
    207c:	00f42223          	sw	a5,4(s0)
    2080:	e71ff06f          	j	1ef0 <neorv32_uart_vprintf+0x214>

00002084 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2084:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2088:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    208c:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2090:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2094:	00112e23          	sw	ra,28(sp)
    2098:	02d12623          	sw	a3,44(sp)
    209c:	02e12823          	sw	a4,48(sp)
    20a0:	02f12a23          	sw	a5,52(sp)
    20a4:	03012c23          	sw	a6,56(sp)
    20a8:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    20ac:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    20b0:	c2dff0ef          	jal	1cdc <neorv32_uart_vprintf>
  va_end(args);
}
    20b4:	01c12083          	lw	ra,28(sp)
    20b8:	04010113          	addi	sp,sp,64
    20bc:	00008067          	ret

000020c0 <strlen>:
    20c0:	00357793          	andi	a5,a0,3
    20c4:	00050713          	mv	a4,a0
    20c8:	04079c63          	bnez	a5,2120 <strlen+0x60>
    20cc:	7f7f86b7          	lui	a3,0x7f7f8
    20d0:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    20d4:	fff00593          	li	a1,-1
    20d8:	00072603          	lw	a2,0(a4)
    20dc:	00470713          	addi	a4,a4,4
    20e0:	00d677b3          	and	a5,a2,a3
    20e4:	00d787b3          	add	a5,a5,a3
    20e8:	00c7e7b3          	or	a5,a5,a2
    20ec:	00d7e7b3          	or	a5,a5,a3
    20f0:	feb784e3          	beq	a5,a1,20d8 <strlen+0x18>
    20f4:	ffc74683          	lbu	a3,-4(a4)
    20f8:	40a707b3          	sub	a5,a4,a0
    20fc:	04068463          	beqz	a3,2144 <strlen+0x84>
    2100:	ffd74683          	lbu	a3,-3(a4)
    2104:	02068c63          	beqz	a3,213c <strlen+0x7c>
    2108:	ffe74503          	lbu	a0,-2(a4)
    210c:	00a03533          	snez	a0,a0
    2110:	00f50533          	add	a0,a0,a5
    2114:	ffe50513          	addi	a0,a0,-2
    2118:	00008067          	ret
    211c:	fa0688e3          	beqz	a3,20cc <strlen+0xc>
    2120:	00074783          	lbu	a5,0(a4)
    2124:	00170713          	addi	a4,a4,1
    2128:	00377693          	andi	a3,a4,3
    212c:	fe0798e3          	bnez	a5,211c <strlen+0x5c>
    2130:	40a70733          	sub	a4,a4,a0
    2134:	fff70513          	addi	a0,a4,-1
    2138:	00008067          	ret
    213c:	ffd78513          	addi	a0,a5,-3
    2140:	00008067          	ret
    2144:	ffc78513          	addi	a0,a5,-4
    2148:	00008067          	ret
