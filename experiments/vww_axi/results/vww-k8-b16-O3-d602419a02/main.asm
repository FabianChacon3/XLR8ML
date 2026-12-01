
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x160>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	7f438393          	addi	t2,t2,2036 # 2828 <__crt0_copy_data_src_begin>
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
     124:	04440413          	addi	s0,s0,68 # 2164 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	03c48493          	addi	s1,s1,60 # 2164 <__fini_array_end>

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
     148:	9a460613          	addi	a2,a2,-1628 # ae8 <main>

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
     184:	fe440413          	addi	s0,s0,-28 # 2164 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	fdc48493          	addi	s1,s1,-36 # 2164 <__fini_array_end>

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
     1c0:	f7010113          	addi	sp,sp,-144
     1c4:	08912423          	sw	s1,136(sp)
     1c8:	09212223          	sw	s2,132(sp)
     1cc:	09312023          	sw	s3,128(sp)
     1d0:	07412e23          	sw	s4,124(sp)
     1d4:	08812623          	sw	s0,140(sp)
     1d8:	07512c23          	sw	s5,120(sp)
     1dc:	07612a23          	sw	s6,116(sp)
     1e0:	07712823          	sw	s7,112(sp)
     1e4:	07812623          	sw	s8,108(sp)
     1e8:	07912423          	sw	s9,104(sp)
     1ec:	07a12223          	sw	s10,100(sp)
     1f0:	07b12023          	sw	s11,96(sp)
           ((uint32_t)(uint8_t)third << 16) |
     1f4:	8801a683          	lw	a3,-1920(gp) # 80000080 <input_block>
     1f8:	88018793          	addi	a5,gp,-1920 # 80000080 <input_block>
     1fc:	0047a603          	lw	a2,4(a5)
        }
    }
#else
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
     250:	f00007b7          	lui	a5,0xf0000
     254:	00002337          	lui	t1,0x2
     258:	000028b7          	lui	a7,0x2
     25c:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
     260:	8a018e13          	addi	t3,gp,-1888 # 800000a0 <corrected_bias>
     264:	800007b7          	lui	a5,0x80000
     268:	55830313          	addi	t1,t1,1368 # 2558 <vww_shift>
     26c:	56888893          	addi	a7,a7,1384 # 2568 <vww_multiplier>
#else
        {
            const uint32_t weight_word = B_FIRST_WORD;
#endif
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     270:	f0000837          	lui	a6,0xf0000
     274:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
     278:	03c12623          	sw	t3,44(sp)
     27c:	02612423          	sw	t1,40(sp)
     280:	03112223          	sw	a7,36(sp)
     284:	04080813          	addi	a6,a6,64 # f0000040 <__crt0_stack_top+0x6fffe040>
     288:	f0000537          	lui	a0,0xf0000
     28c:	f00005b7          	lui	a1,0xf0000
     290:	f0000637          	lui	a2,0xf0000
     294:	f00006b7          	lui	a3,0xf0000
     298:	f0000737          	lui	a4,0xf0000
     29c:	05012223          	sw	a6,68(sp)
     2a0:	00002eb7          	lui	t4,0x2
     2a4:	04450513          	addi	a0,a0,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     2a8:	04858593          	addi	a1,a1,72 # f0000048 <__crt0_stack_top+0x6fffe048>
     2ac:	04c60613          	addi	a2,a2,76 # f000004c <__crt0_stack_top+0x6fffe04c>
     2b0:	05068693          	addi	a3,a3,80 # f0000050 <__crt0_stack_top+0x6fffe050>
     2b4:	05470713          	addi	a4,a4,84 # f0000054 <__crt0_stack_top+0x6fffe054>
     2b8:	04f12e23          	sw	a5,92(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     2bc:	00300793          	li	a5,3
     2c0:	5a8e8a13          	addi	s4,t4,1448 # 25a8 <vww_weights>
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     2c4:	04a12423          	sw	a0,72(sp)
     2c8:	04b12623          	sw	a1,76(sp)
     2cc:	04c12823          	sw	a2,80(sp)
     2d0:	04d12a23          	sw	a3,84(sp)
     2d4:	04e12c23          	sw	a4,88(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     2d8:	02f12823          	sw	a5,48(sp)
    uint32_t polls = 0;
     2dc:	02012a23          	sw	zero,52(sp)
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
                break;
            }
            if (tile_polls == POLL_LIMIT) {
     2e0:	20000993          	li	s3,512
    if (result > VWW_ACT_MAX) {
     2e4:	07f00913          	li	s2,127
    if (result < VWW_ACT_MIN) {
     2e8:	f8000493          	li	s1,-128
           ((uint32_t)(uint8_t)second << 8) |
     2ec:	008a4783          	lbu	a5,8(s4)
           ((uint32_t)(uint8_t)third << 16) |
     2f0:	010a4683          	lbu	a3,16(s4)
    return (uint32_t)(uint8_t)first |
     2f4:	000a4603          	lbu	a2,0(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     2f8:	018a4703          	lbu	a4,24(s4)
           ((uint32_t)(uint8_t)third << 16) |
     2fc:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     300:	00879793          	slli	a5,a5,0x8
     304:	00d7e7b3          	or	a5,a5,a3
     308:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     30c:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     310:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     314:	04412703          	lw	a4,68(sp)
     318:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     31c:	009a4783          	lbu	a5,9(s4)
           ((uint32_t)(uint8_t)third << 16) |
     320:	011a4683          	lbu	a3,17(s4)
    return (uint32_t)(uint8_t)first |
     324:	001a4603          	lbu	a2,1(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     328:	019a4703          	lbu	a4,25(s4)
           ((uint32_t)(uint8_t)third << 16) |
     32c:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     330:	00879793          	slli	a5,a5,0x8
     334:	00d7e7b3          	or	a5,a5,a3
     338:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     33c:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     340:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     344:	04812703          	lw	a4,72(sp)
     348:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     34c:	00aa4783          	lbu	a5,10(s4)
           ((uint32_t)(uint8_t)third << 16) |
     350:	012a4683          	lbu	a3,18(s4)
    return (uint32_t)(uint8_t)first |
     354:	002a4603          	lbu	a2,2(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     358:	01aa4703          	lbu	a4,26(s4)
           ((uint32_t)(uint8_t)third << 16) |
     35c:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     360:	00879793          	slli	a5,a5,0x8
     364:	00d7e7b3          	or	a5,a5,a3
     368:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     36c:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     370:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     374:	04c12703          	lw	a4,76(sp)
     378:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     37c:	00ba4783          	lbu	a5,11(s4)
           ((uint32_t)(uint8_t)third << 16) |
     380:	013a4683          	lbu	a3,19(s4)
    return (uint32_t)(uint8_t)first |
     384:	003a4603          	lbu	a2,3(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     388:	01ba4703          	lbu	a4,27(s4)
           ((uint32_t)(uint8_t)third << 16) |
     38c:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     390:	00879793          	slli	a5,a5,0x8
     394:	00d7e7b3          	or	a5,a5,a3
     398:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     39c:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3a0:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3a4:	05012703          	lw	a4,80(sp)
     3a8:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     3ac:	00ca4783          	lbu	a5,12(s4)
           ((uint32_t)(uint8_t)third << 16) |
     3b0:	014a4683          	lbu	a3,20(s4)
    return (uint32_t)(uint8_t)first |
     3b4:	004a4603          	lbu	a2,4(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     3b8:	01ca4703          	lbu	a4,28(s4)
           ((uint32_t)(uint8_t)third << 16) |
     3bc:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3c0:	00879793          	slli	a5,a5,0x8
     3c4:	00d7e7b3          	or	a5,a5,a3
     3c8:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     3cc:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     3d0:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3d4:	05412703          	lw	a4,84(sp)
     3d8:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     3dc:	00da4783          	lbu	a5,13(s4)
           ((uint32_t)(uint8_t)third << 16) |
     3e0:	015a4683          	lbu	a3,21(s4)
    return (uint32_t)(uint8_t)first |
     3e4:	005a4603          	lbu	a2,5(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     3e8:	01da4703          	lbu	a4,29(s4)
           ((uint32_t)(uint8_t)third << 16) |
     3ec:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     3f0:	00879793          	slli	a5,a5,0x8
     3f4:	00d7e7b3          	or	a5,a5,a3
     3f8:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     3fc:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     400:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     404:	05812703          	lw	a4,88(sp)
     408:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     40c:	00ea4783          	lbu	a5,14(s4)
           ((uint32_t)(uint8_t)third << 16) |
     410:	016a4703          	lbu	a4,22(s4)
    return (uint32_t)(uint8_t)first |
     414:	006a4603          	lbu	a2,6(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     418:	01ea4683          	lbu	a3,30(s4)
           ((uint32_t)(uint8_t)third << 16) |
     41c:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     420:	00879793          	slli	a5,a5,0x8
     424:	00e7e7b3          	or	a5,a5,a4
     428:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     42c:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     430:	00d7e7b3          	or	a5,a5,a3
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     434:	f0000737          	lui	a4,0xf0000
     438:	04f72c23          	sw	a5,88(a4) # f0000058 <__crt0_stack_top+0x6fffe058>
           ((uint32_t)(uint8_t)second << 8) |
     43c:	00fa4783          	lbu	a5,15(s4)
           ((uint32_t)(uint8_t)third << 16) |
     440:	017a4703          	lbu	a4,23(s4)
    return (uint32_t)(uint8_t)first |
     444:	007a4603          	lbu	a2,7(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     448:	01fa4683          	lbu	a3,31(s4)
           ((uint32_t)(uint8_t)third << 16) |
     44c:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     450:	00879793          	slli	a5,a5,0x8
     454:	00e7e7b3          	or	a5,a5,a4
           ((uint32_t)(uint8_t)fourth << 24);
     458:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)second << 8) |
     45c:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)third << 16) |
     460:	00d7e7b3          	or	a5,a5,a3
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     464:	f0000737          	lui	a4,0xf0000
     468:	04f72e23          	sw	a5,92(a4) # f000005c <__crt0_stack_top+0x6fffe05c>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     46c:	f00006b7          	lui	a3,0xf0000
        regs[START_WORD] = 1U;
     470:	00100713          	li	a4,1
     474:	f00007b7          	lui	a5,0xf0000
     478:	00e7a023          	sw	a4,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     47c:	00468693          	addi	a3,a3,4 # f0000004 <__crt0_stack_top+0x6fffe004>
        uint32_t tile_polls = 0;
     480:	00000713          	li	a4,0
     484:	0080006f          	j	48c <layer_axi.constprop.0+0x2cc>
            if (tile_polls == POLL_LIMIT) {
     488:	43370663          	beq	a4,s3,8b4 <layer_axi.constprop.0+0x6f4>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     48c:	0006a783          	lw	a5,0(a3)
            ++tile_polls;
     490:	00170713          	addi	a4,a4,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     494:	0017f793          	andi	a5,a5,1
     498:	fe0788e3          	beqz	a5,488 <layer_axi.constprop.0+0x2c8>
                return 0;
            }
        } while (true);
        polls += tile_polls;
     49c:	03412783          	lw	a5,52(sp)
#ifdef VWW_GROUP_ACCUMULATORS
                const int32_t raw = accumulated[index];
#else
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
#endif
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     4a0:	02c12f03          	lw	t5,44(sp)
        polls += tile_polls;
     4a4:	00e787b3          	add	a5,a5,a4
     4a8:	02f12a23          	sw	a5,52(sp)
    const int32_t shift = vww_shift[channel];
     4ac:	02812783          	lw	a5,40(sp)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     4b0:	00cf2f03          	lw	t5,12(t5)
    const int32_t shift = vww_shift[channel];
     4b4:	00078b83          	lb	s7,0(a5)
     4b8:	00178b03          	lb	s6,1(a5)
     4bc:	00278a83          	lb	s5,2(a5)
     4c0:	00378403          	lb	s0,3(a5)
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     4c4:	41700eb3          	neg	t4,s7
     4c8:	41fbd793          	srai	a5,s7,0x1f
     4cc:	00fefeb3          	and	t4,t4,a5
     4d0:	41600e33          	neg	t3,s6
     4d4:	41fb5793          	srai	a5,s6,0x1f
     4d8:	00fe7e33          	and	t3,t3,a5
     4dc:	41500333          	neg	t1,s5
     4e0:	41fad793          	srai	a5,s5,0x1f
     4e4:	00f37333          	and	t1,t1,a5
     4e8:	408008b3          	neg	a7,s0
     4ec:	41f45793          	srai	a5,s0,0x1f
     4f0:	00f8f8b3          	and	a7,a7,a5
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     4f4:	00100793          	li	a5,1
     4f8:	01d79833          	sll	a6,a5,t4
     4fc:	01c79533          	sll	a0,a5,t3
     500:	006795b3          	sll	a1,a5,t1
     504:	01179633          	sll	a2,a5,a7
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     508:	02c12783          	lw	a5,44(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     50c:	fff80813          	addi	a6,a6,-1
     510:	fff50513          	addi	a0,a0,-1
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     514:	0007a383          	lw	t2,0(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     518:	02412783          	lw	a5,36(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     51c:	fff58593          	addi	a1,a1,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     520:	fffb4d13          	not	s10,s6
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     524:	0007a683          	lw	a3,0(a5)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     528:	02c12783          	lw	a5,44(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     52c:	fff60613          	addi	a2,a2,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     530:	fffacc93          	not	s9,s5
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     534:	0047a283          	lw	t0,4(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     538:	02412783          	lw	a5,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     53c:	41fd5d13          	srai	s10,s10,0x1f
     540:	fff44c13          	not	s8,s0
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     544:	0047a703          	lw	a4,4(a5)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     548:	02c12783          	lw	a5,44(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     54c:	41fcdc93          	srai	s9,s9,0x1f
     550:	41fc5c13          	srai	s8,s8,0x1f
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     554:	0087af83          	lw	t6,8(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     558:	02412783          	lw	a5,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     55c:	fffbcd93          	not	s11,s7
     560:	41fddd93          	srai	s11,s11,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     564:	0087a783          	lw	a5,8(a5)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     568:	01bbfdb3          	and	s11,s7,s11
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     56c:	02f12c23          	sw	a5,56(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     570:	00185793          	srli	a5,a6,0x1
     574:	00f12423          	sw	a5,8(sp)
     578:	00155793          	srli	a5,a0,0x1
     57c:	00f12823          	sw	a5,16(sp)
     580:	0015d793          	srli	a5,a1,0x1
     584:	00f12c23          	sw	a5,24(sp)
     588:	00165793          	srli	a5,a2,0x1
     58c:	02f12e23          	sw	a5,60(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     590:	01ab77b3          	and	a5,s6,s10
     594:	00f12623          	sw	a5,12(sp)
     598:	019af7b3          	and	a5,s5,s9
     59c:	00f12a23          	sw	a5,20(sp)
     5a0:	018477b3          	and	a5,s0,s8
     5a4:	00f12e23          	sw	a5,28(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     5a8:	02412783          	lw	a5,36(sp)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     5ac:	f0000437          	lui	s0,0xf0000
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5b0:	f0000ab7          	lui	s5,0xf0000
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     5b4:	00c7ab83          	lw	s7,12(a5)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     5b8:	0cc40793          	addi	a5,s0,204 # f00000cc <__crt0_stack_top+0x6fffe0cc>
     5bc:	02f12023          	sw	a5,32(sp)
     5c0:	05c12783          	lw	a5,92(sp)
     5c4:	03012403          	lw	s0,48(sp)
     5c8:	05412023          	sw	s4,64(sp)
     5cc:	03c12a03          	lw	s4,60(sp)
     5d0:	00878b33          	add	s6,a5,s0
     5d4:	03812783          	lw	a5,56(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5d8:	08ca8a93          	addi	s5,s5,140 # f000008c <__crt0_stack_top+0x6fffe08c>
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     5dc:	ff4aa403          	lw	s0,-12(s5)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5e0:	40000cb7          	lui	s9,0x40000
     5e4:	00000c13          	li	s8,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5e8:	00740433          	add	s0,s0,t2
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     5ec:	01b41433          	sll	s0,s0,s11
    const int64_t product = (int64_t)value * multiplier;
     5f0:	02d41d33          	mulh	s10,s0,a3
     5f4:	02d40433          	mul	s0,s0,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5f8:	000d5863          	bgez	s10,608 <layer_axi.constprop.0+0x448>
     5fc:	c0000cb7          	lui	s9,0xc0000
     600:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     604:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     608:	008c8433          	add	s0,s9,s0
     60c:	01943cb3          	sltu	s9,s0,s9
     610:	01ac0c33          	add	s8,s8,s10
     614:	018c8c33          	add	s8,s9,s8
     618:	41fc5c93          	srai	s9,s8,0x1f
     61c:	001cdc93          	srli	s9,s9,0x1
     620:	008c8433          	add	s0,s9,s0
     624:	01943cb3          	sltu	s9,s0,s9
     628:	018c8cb3          	add	s9,s9,s8
     62c:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     630:	00812c03          	lw	s8,8(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     634:	01f45413          	srli	s0,s0,0x1f
     638:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     63c:	01f45c93          	srli	s9,s0,0x1f
     640:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     644:	00887c33          	and	s8,a6,s0
    return (value >> exponent) + (remainder > threshold);
     648:	018cbc33          	sltu	s8,s9,s8
     64c:	41d45433          	sra	s0,s0,t4
     650:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     654:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     658:	01895463          	bge	s2,s8,660 <layer_axi.constprop.0+0x4a0>
     65c:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     660:	009c5463          	bge	s8,s1,668 <layer_axi.constprop.0+0x4a8>
     664:	f8000c13          	li	s8,-128
    return (int8_t)result;
     668:	018b0023          	sb	s8,0(s6)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     66c:	ff8aa403          	lw	s0,-8(s5)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     670:	00c12d03          	lw	s10,12(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     674:	40000cb7          	lui	s9,0x40000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     678:	00540433          	add	s0,s0,t0
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     67c:	01a41433          	sll	s0,s0,s10
    const int64_t product = (int64_t)value * multiplier;
     680:	02e41d33          	mulh	s10,s0,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     684:	00000c13          	li	s8,0
    const int64_t product = (int64_t)value * multiplier;
     688:	02e40433          	mul	s0,s0,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     68c:	000d5863          	bgez	s10,69c <layer_axi.constprop.0+0x4dc>
     690:	c0000cb7          	lui	s9,0xc0000
     694:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     698:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     69c:	008c8433          	add	s0,s9,s0
     6a0:	01943cb3          	sltu	s9,s0,s9
     6a4:	01ac0c33          	add	s8,s8,s10
     6a8:	018c8c33          	add	s8,s9,s8
     6ac:	41fc5c93          	srai	s9,s8,0x1f
     6b0:	001cdc93          	srli	s9,s9,0x1
     6b4:	008c8433          	add	s0,s9,s0
     6b8:	01943cb3          	sltu	s9,s0,s9
     6bc:	018c8cb3          	add	s9,s9,s8
     6c0:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6c4:	01012c03          	lw	s8,16(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     6c8:	01f45413          	srli	s0,s0,0x1f
     6cc:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6d0:	01f45c93          	srli	s9,s0,0x1f
     6d4:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     6d8:	00857c33          	and	s8,a0,s0
    return (value >> exponent) + (remainder > threshold);
     6dc:	018cbc33          	sltu	s8,s9,s8
     6e0:	41c45433          	sra	s0,s0,t3
     6e4:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     6e8:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     6ec:	01895463          	bge	s2,s8,6f4 <layer_axi.constprop.0+0x534>
     6f0:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     6f4:	009c5463          	bge	s8,s1,6fc <layer_axi.constprop.0+0x53c>
     6f8:	f8000c13          	li	s8,-128
    return (int8_t)result;
     6fc:	018b00a3          	sb	s8,1(s6)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     700:	ffcaa403          	lw	s0,-4(s5)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     704:	01412d03          	lw	s10,20(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     708:	40000cb7          	lui	s9,0x40000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     70c:	01f40433          	add	s0,s0,t6
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     710:	01a41433          	sll	s0,s0,s10
    const int64_t product = (int64_t)value * multiplier;
     714:	02f41d33          	mulh	s10,s0,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     718:	00000c13          	li	s8,0
    const int64_t product = (int64_t)value * multiplier;
     71c:	02f40433          	mul	s0,s0,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     720:	000d5863          	bgez	s10,730 <layer_axi.constprop.0+0x570>
     724:	c0000cb7          	lui	s9,0xc0000
     728:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     72c:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     730:	008c8433          	add	s0,s9,s0
     734:	01943cb3          	sltu	s9,s0,s9
     738:	01ac0c33          	add	s8,s8,s10
     73c:	018c8c33          	add	s8,s9,s8
     740:	41fc5c93          	srai	s9,s8,0x1f
     744:	001cdc93          	srli	s9,s9,0x1
     748:	008c8433          	add	s0,s9,s0
     74c:	01943cb3          	sltu	s9,s0,s9
     750:	018c8cb3          	add	s9,s9,s8
     754:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     758:	01812c03          	lw	s8,24(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     75c:	01f45413          	srli	s0,s0,0x1f
     760:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     764:	01f45c93          	srli	s9,s0,0x1f
     768:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     76c:	0085fc33          	and	s8,a1,s0
    return (value >> exponent) + (remainder > threshold);
     770:	018cbc33          	sltu	s8,s9,s8
     774:	40645433          	sra	s0,s0,t1
     778:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     77c:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     780:	01895463          	bge	s2,s8,788 <layer_axi.constprop.0+0x5c8>
     784:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     788:	009c5463          	bge	s8,s1,790 <layer_axi.constprop.0+0x5d0>
     78c:	f8000c13          	li	s8,-128
    return (int8_t)result;
     790:	018b0123          	sb	s8,2(s6)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     794:	000aa403          	lw	s0,0(s5)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     798:	01c12d03          	lw	s10,28(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     79c:	40000cb7          	lui	s9,0x40000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     7a0:	01e40433          	add	s0,s0,t5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     7a4:	01a41433          	sll	s0,s0,s10
    const int64_t product = (int64_t)value * multiplier;
     7a8:	03741d33          	mulh	s10,s0,s7
    const int64_t nudge = product >= 0 ? half : 1 - half;
     7ac:	00000c13          	li	s8,0
    const int64_t product = (int64_t)value * multiplier;
     7b0:	03740433          	mul	s0,s0,s7
    const int64_t nudge = product >= 0 ? half : 1 - half;
     7b4:	000d5863          	bgez	s10,7c4 <layer_axi.constprop.0+0x604>
     7b8:	c0000cb7          	lui	s9,0xc0000
     7bc:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     7c0:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     7c4:	008c8433          	add	s0,s9,s0
     7c8:	01943cb3          	sltu	s9,s0,s9
     7cc:	01ac0c33          	add	s8,s8,s10
     7d0:	018c8c33          	add	s8,s9,s8
     7d4:	41fc5c93          	srai	s9,s8,0x1f
     7d8:	001cdc93          	srli	s9,s9,0x1
     7dc:	008c8433          	add	s0,s9,s0
     7e0:	01943cb3          	sltu	s9,s0,s9
     7e4:	018c8cb3          	add	s9,s9,s8
     7e8:	001c9c93          	slli	s9,s9,0x1
     7ec:	01f45413          	srli	s0,s0,0x1f
     7f0:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7f4:	01f45c93          	srli	s9,s0,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     7f8:	00867c33          	and	s8,a2,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7fc:	014c8cb3          	add	s9,s9,s4
    return (value >> exponent) + (remainder > threshold);
     800:	018cbc33          	sltu	s8,s9,s8
     804:	41145433          	sra	s0,s0,a7
     808:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     80c:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     810:	01895463          	bge	s2,s8,818 <layer_axi.constprop.0+0x658>
     814:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     818:	009c5463          	bge	s8,s1,820 <layer_axi.constprop.0+0x660>
     81c:	f8000c13          	li	s8,-128
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     820:	02012403          	lw	s0,32(sp)
    return (int8_t)result;
     824:	018b01a3          	sb	s8,3(s6)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     828:	010a8a93          	addi	s5,s5,16
     82c:	010b0b13          	addi	s6,s6,16
     830:	da8a96e3          	bne	s5,s0,5dc <layer_axi.constprop.0+0x41c>
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     834:	02c12703          	lw	a4,44(sp)
     838:	03012783          	lw	a5,48(sp)
     83c:	04012a03          	lw	s4,64(sp)
     840:	01070713          	addi	a4,a4,16
     844:	02e12623          	sw	a4,44(sp)
     848:	02812703          	lw	a4,40(sp)
     84c:	00478793          	addi	a5,a5,4
     850:	02f12823          	sw	a5,48(sp)
     854:	00470713          	addi	a4,a4,4
     858:	02e12423          	sw	a4,40(sp)
     85c:	02412703          	lw	a4,36(sp)
     860:	01300793          	li	a5,19
     864:	020a0a13          	addi	s4,s4,32
     868:	01070713          	addi	a4,a4,16
     86c:	02e12223          	sw	a4,36(sp)
     870:	03012703          	lw	a4,48(sp)
     874:	a6f71ce3          	bne	a4,a5,2ec <layer_axi.constprop.0+0x12c>
        wait->accelerator_cycles += read_start - accelerator_poll_start;
#endif
#endif
    }
    return polls;
}
     878:	08c12403          	lw	s0,140(sp)
     87c:	03412503          	lw	a0,52(sp)
     880:	08812483          	lw	s1,136(sp)
     884:	08412903          	lw	s2,132(sp)
     888:	08012983          	lw	s3,128(sp)
     88c:	07c12a03          	lw	s4,124(sp)
     890:	07812a83          	lw	s5,120(sp)
     894:	07412b03          	lw	s6,116(sp)
     898:	07012b83          	lw	s7,112(sp)
     89c:	06c12c03          	lw	s8,108(sp)
     8a0:	06812c83          	lw	s9,104(sp)
     8a4:	06412d03          	lw	s10,100(sp)
     8a8:	06012d83          	lw	s11,96(sp)
     8ac:	09010113          	addi	sp,sp,144
     8b0:	00008067          	ret
                return 0;
     8b4:	02012a23          	sw	zero,52(sp)
     8b8:	fc1ff06f          	j	878 <layer_axi.constprop.0+0x6b8>

000008bc <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     8bc:	fc010113          	addi	sp,sp,-64
     8c0:	03712023          	sw	s7,32(sp)
     8c4:	800007b7          	lui	a5,0x80000
     8c8:	01812e23          	sw	s8,28(sp)
     8cc:	01912c23          	sw	s9,24(sp)
     8d0:	01a12a23          	sw	s10,20(sp)
     8d4:	01b12823          	sw	s11,16(sp)
     8d8:	02812e23          	sw	s0,60(sp)
     8dc:	02912c23          	sw	s1,56(sp)
     8e0:	03212a23          	sw	s2,52(sp)
     8e4:	03312823          	sw	s3,48(sp)
     8e8:	03412623          	sw	s4,44(sp)
     8ec:	03512423          	sw	s5,40(sp)
     8f0:	03612223          	sw	s6,36(sp)
     8f4:	88018f13          	addi	t5,gp,-1920 # 80000080 <input_block>
     8f8:	04078f93          	addi	t6,a5,64 # 80000040 <output_sw>
     8fc:	8e018b93          	addi	s7,gp,-1824 # 800000e0 <__neorv32_rte_vector_lut>
     900:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     904:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     908:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     90c:	f8000c13          	li	s8,-128
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     910:	000027b7          	lui	a5,0x2
     914:	5a878693          	addi	a3,a5,1448 # 25a8 <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     918:	000f0b03          	lb	s6,0(t5)
     91c:	000027b7          	lui	a5,0x2
     920:	001f0a83          	lb	s5,1(t5)
     924:	002f0a03          	lb	s4,2(t5)
     928:	003f0983          	lb	s3,3(t5)
     92c:	004f0903          	lb	s2,4(t5)
     930:	005f0483          	lb	s1,5(t5)
     934:	006f0403          	lb	s0,6(t5)
     938:	007f0383          	lb	t2,7(t5)
     93c:	55878e93          	addi	t4,a5,1368 # 2558 <vww_shift>
     940:	000027b7          	lui	a5,0x2
     944:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     948:	56878e13          	addi	t3,a5,1384 # 2568 <vww_multiplier>
     94c:	000f8313          	mv	t1,t6
     950:	01e12223          	sw	t5,4(sp)
     954:	01f12423          	sw	t6,8(sp)
     958:	01012623          	sw	a6,12(sp)
     95c:	00068583          	lb	a1,0(a3)
     960:	00168783          	lb	a5,1(a3)
     964:	00268803          	lb	a6,2(a3)
     968:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     96c:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     970:	00368603          	lb	a2,3(a3)
     974:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     978:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     97c:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     980:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     984:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     988:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     98c:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     990:	00a585b3          	add	a1,a1,a0
     994:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     998:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     99c:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     9a0:	03480833          	mul	a6,a6,s4
     9a4:	00b787b3          	add	a5,a5,a1
     9a8:	ffe68583          	lb	a1,-2(a3)
     9ac:	03360633          	mul	a2,a2,s3
     9b0:	00f80833          	add	a6,a6,a5
     9b4:	fff68783          	lb	a5,-1(a3)
     9b8:	032f0f33          	mul	t5,t5,s2
     9bc:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     9c0:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     9c4:	02950533          	mul	a0,a0,s1
     9c8:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     9cc:	fff84613          	not	a2,a6
     9d0:	41f65613          	srai	a2,a2,0x1f
     9d4:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     9d8:	028585b3          	mul	a1,a1,s0
     9dc:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9e0:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     9e4:	027787b3          	mul	a5,a5,t2
     9e8:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9ec:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     9f0:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     9f4:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     9f8:	00085a63          	bgez	a6,a0c <layer_sw.constprop.0+0x150>
     9fc:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     a00:	01ed1533          	sll	a0,s10,t5
     a04:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a08:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     a0c:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a10:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     a14:	02b79633          	mulh	a2,a5,a1
     a18:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     a1c:	00064663          	bltz	a2,a28 <layer_sw.constprop.0+0x16c>
     a20:	40000737          	lui	a4,0x40000
     a24:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     a28:	00f707b3          	add	a5,a4,a5
     a2c:	00e7b733          	sltu	a4,a5,a4
     a30:	00cf8633          	add	a2,t6,a2
     a34:	00c705b3          	add	a1,a4,a2
     a38:	41f5d613          	srai	a2,a1,0x1f
     a3c:	00165613          	srli	a2,a2,0x1
     a40:	00f607b3          	add	a5,a2,a5
     a44:	00c7b633          	sltu	a2,a5,a2
     a48:	00b60633          	add	a2,a2,a1
     a4c:	01f7d713          	srli	a4,a5,0x1f
     a50:	00161613          	slli	a2,a2,0x1
     a54:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a58:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     a5c:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     a60:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     a64:	41e75733          	sra	a4,a4,t5
     a68:	00a7b7b3          	sltu	a5,a5,a0
     a6c:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     a70:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     a74:	00fcd463          	bge	s9,a5,a7c <layer_sw.constprop.0+0x1c0>
     a78:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     a7c:	0187d463          	bge	a5,s8,a84 <layer_sw.constprop.0+0x1c8>
     a80:	f8000793          	li	a5,-128
    return (int8_t)result;
     a84:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a88:	00130313          	addi	t1,t1,1
     a8c:	ed7898e3          	bne	a7,s7,95c <layer_sw.constprop.0+0xa0>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     a90:	00c12803          	lw	a6,12(sp)
     a94:	00412f03          	lw	t5,4(sp)
     a98:	00812f83          	lw	t6,8(sp)
     a9c:	01080813          	addi	a6,a6,16
     aa0:	04000793          	li	a5,64
     aa4:	008f0f13          	addi	t5,t5,8
     aa8:	010f8f93          	addi	t6,t6,16
     aac:	e6f812e3          	bne	a6,a5,910 <layer_sw.constprop.0+0x54>
}
     ab0:	03c12403          	lw	s0,60(sp)
     ab4:	03812483          	lw	s1,56(sp)
     ab8:	03412903          	lw	s2,52(sp)
     abc:	03012983          	lw	s3,48(sp)
     ac0:	02c12a03          	lw	s4,44(sp)
     ac4:	02812a83          	lw	s5,40(sp)
     ac8:	02412b03          	lw	s6,36(sp)
     acc:	02012b83          	lw	s7,32(sp)
     ad0:	01c12c03          	lw	s8,28(sp)
     ad4:	01812c83          	lw	s9,24(sp)
     ad8:	01412d03          	lw	s10,20(sp)
     adc:	01012d83          	lw	s11,16(sp)
     ae0:	04010113          	addi	sp,sp,64
     ae4:	00008067          	ret

00000ae8 <main>:
static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

#ifndef VWW_HYBRID
int main(void) {
     ae8:	f6010113          	addi	sp,sp,-160
     aec:	08112e23          	sw	ra,156(sp)
     af0:	08812c23          	sw	s0,152(sp)
     af4:	08912a23          	sw	s1,148(sp)
     af8:	09212823          	sw	s2,144(sp)
     afc:	09312623          	sw	s3,140(sp)
     b00:	09412423          	sw	s4,136(sp)
     b04:	09512223          	sw	s5,132(sp)
     b08:	09612023          	sw	s6,128(sp)
     b0c:	07712e23          	sw	s7,124(sp)
     b10:	07812c23          	sw	s8,120(sp)
     b14:	07912a23          	sw	s9,116(sp)
     b18:	07a12823          	sw	s10,112(sp)
     b1c:	07b12623          	sw	s11,108(sp)
    neorv32_rte_setup();
     b20:	03c010ef          	jal	1b5c <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     b24:	000055b7          	lui	a1,0x5
     b28:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     b2c:	00000613          	li	a2,0
     b30:	fff50537          	lui	a0,0xfff50
     b34:	0dc010ef          	jal	1c10 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     b38:	00100793          	li	a5,1
     b3c:	3207b073          	csrc	mcountinhibit,a5
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     b40:	00006437          	lui	s0,0x6
     b44:	00007937          	lui	s2,0x7
     b48:	ffffe4b7          	lui	s1,0xffffe
     b4c:	000052b7          	lui	t0,0x5
     b50:	00007f37          	lui	t5,0x7
     b54:	00005eb7          	lui	t4,0x5
     b58:	ffffee37          	lui	t3,0xffffe
     b5c:	ffffb337          	lui	t1,0xffffb
     b60:	0000a8b7          	lui	a7,0xa
     b64:	ffffa837          	lui	a6,0xffffa
     b68:	ffffc537          	lui	a0,0xffffc
     b6c:	0000a637          	lui	a2,0xa
     b70:	ffff56b7          	lui	a3,0xffff5
     b74:	00001737          	lui	a4,0x1
     b78:	8a018793          	addi	a5,gp,-1888 # 800000a0 <corrected_bias>
     b7c:	b5890913          	addi	s2,s2,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     b80:	c5648493          	addi	s1,s1,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     b84:	05e40f93          	addi	t6,s0,94 # 605e <__neorv32_rom_size+0x205e>
     b88:	ab440593          	addi	a1,s0,-1356
     b8c:	3c930313          	addi	t1,t1,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     b90:	cf340413          	addi	s0,s0,-781
     b94:	2ab68693          	addi	a3,a3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     b98:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     b9c:	cc628293          	addi	t0,t0,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     ba0:	eedf0f13          	addi	t5,t5,-275 # 6eed <__neorv32_rom_size+0x2eed>
     ba4:	12ee8e93          	addi	t4,t4,302 # 512e <__neorv32_rom_size+0x112e>
     ba8:	adae0e13          	addi	t3,t3,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     bac:	c7088893          	addi	a7,a7,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     bb0:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     bb4:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     bb8:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     bbc:	0127a023          	sw	s2,0(a5)
     bc0:	0097a223          	sw	s1,4(a5)
     bc4:	0087a423          	sw	s0,8(a5)
     bc8:	0267a023          	sw	t1,32(a5)
     bcc:	02d7ac23          	sw	a3,56(a5)
     bd0:	02e7ae23          	sw	a4,60(a5)
     bd4:	0057a623          	sw	t0,12(a5)
     bd8:	01f7a823          	sw	t6,16(a5)
     bdc:	01e7aa23          	sw	t5,20(a5)
     be0:	01d7ac23          	sw	t4,24(a5)
     be4:	01c7ae23          	sw	t3,28(a5)
     be8:	0317a223          	sw	a7,36(a5)
     bec:	0307a423          	sw	a6,40(a5)
     bf0:	02a7a623          	sw	a0,44(a5)
     bf4:	02b7a823          	sw	a1,48(a5)
     bf8:	02c7aa23          	sw	a2,52(a5)
    configure_requantizer();
    const uint32_t config_cycles = (uint32_t)(read_cycles() - config_start);
#endif

    struct timing sw = {.min = UINT32_MAX};
    struct timing axi = {.min = UINT32_MAX};
     bfc:	fff00793          	li	a5,-1
    struct timing cfu = {.min = UINT32_MAX};
    uint32_t cfu_hash = FNV_OFFSET;
    uint32_t cfu_mismatches = 0;
#endif
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
     c00:	811ca9b7          	lui	s3,0x811ca
    struct timing axi = {.min = UINT32_MAX};
     c04:	04f12223          	sw	a5,68(sp)

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c08:	001967b7          	lui	a5,0x196
    struct timing empty = {.min = UINT32_MAX};
     c0c:	fff00693          	li	a3,-1
    uint32_t axi_hash = FNV_OFFSET;
     c10:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
     c14:	7feb3437          	lui	s0,0x7feb3
     c18:	8a018713          	addi	a4,gp,-1888 # 800000a0 <corrected_bias>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c1c:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    struct timing empty = {.min = UINT32_MAX};
     c20:	02d12223          	sw	a3,36(sp)
    struct timing sw = {.min = UINT32_MAX};
     c24:	02d12a23          	sw	a3,52(sp)
     c28:	00e12c23          	sw	a4,24(sp)
            state *= UINT32_C(0x7feb352d);
     c2c:	52d40413          	addi	s0,s0,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c30:	00f12e23          	sw	a5,28(sp)
    struct timing axi = {.min = UINT32_MAX};
     c34:	02012823          	sw	zero,48(sp)
    struct timing sw = {.min = UINT32_MAX};
     c38:	02012c23          	sw	zero,56(sp)
    struct timing empty = {.min = UINT32_MAX};
     c3c:	02012423          	sw	zero,40(sp)
    struct timing sw = {.min = UINT32_MAX};
     c40:	02012623          	sw	zero,44(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
     c44:	04012a23          	sw	zero,84(sp)
    int8_t first_sw = 0;
     c48:	04012c23          	sw	zero,88(sp)
    uint32_t first_mismatch = 0;
     c4c:	04012e23          	sw	zero,92(sp)
    uint32_t mismatches = 0;
     c50:	00000913          	li	s2,0
    uint32_t total_polls = 0;
     c54:	02012e23          	sw	zero,60(sp)
    struct timing empty = {.min = UINT32_MAX};
     c58:	02012023          	sw	zero,32(sp)
    struct timing axi = {.min = UINT32_MAX};
     c5c:	04012023          	sw	zero,64(sp)
     c60:	00000313          	li	t1,0
     c64:	00098493          	mv	s1,s3
    for (uint32_t row = 0; row < 4; ++row) {
     c68:	032cc7b7          	lui	a5,0x32cc
     c6c:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     c70:	02f307b3          	mul	a5,t1,a5
     c74:	00231693          	slli	a3,t1,0x2
     c78:	3c6ef737          	lui	a4,0x3c6ef
     c7c:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     c80:	04d12423          	sw	a3,72(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c84:	00986637          	lui	a2,0x986
     c88:	00b1d6b7          	lui	a3,0xb1d
     c8c:	0032ddb7          	lui	s11,0x32d
     c90:	004c3d37          	lui	s10,0x4c3
     c94:	0065acb7          	lui	s9,0x65a
     c98:	00e787b3          	add	a5,a5,a4
     c9c:	007f0c37          	lui	s8,0x7f0
     ca0:	44e60613          	addi	a2,a2,1102 # 98644e <__neorv32_rom_size+0x98244e>
     ca4:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     ca8:	00cb3e37          	lui	t3,0xcb3
int main(void) {
     cac:	00231393          	slli	t2,t1,0x2
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     cb0:	c1ad8d93          	addi	s11,s11,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     cb4:	227d0d13          	addi	s10,s10,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     cb8:	834c8c93          	addi	s9,s9,-1996 # 659834 <__neorv32_rom_size+0x655834>
     cbc:	e41c0c13          	addi	s8,s8,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     cc0:	00c12823          	sw	a2,16(sp)
     cc4:	00d12a23          	sw	a3,20(sp)
    for (uint32_t row = 0; row < 4; ++row) {
     cc8:	068e0e13          	addi	t3,t3,104 # cb3068 <__neorv32_rom_size+0xcaf068>
     ccc:	88018713          	addi	a4,gp,-1920 # 80000080 <input_block>
     cd0:	04612623          	sw	t1,76(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     cd4:	01c12683          	lw	a3,28(sp)
     cd8:	01b788b3          	add	a7,a5,s11
     cdc:	01a78833          	add	a6,a5,s10
     ce0:	00d78333          	add	t1,a5,a3
     ce4:	01012683          	lw	a3,16(sp)
     ce8:	01978533          	add	a0,a5,s9
     cec:	018785b3          	add	a1,a5,s8
     cf0:	00d78633          	add	a2,a5,a3
     cf4:	01412683          	lw	a3,20(sp)
            state ^= state >> 16;
     cf8:	0107de93          	srli	t4,a5,0x10
     cfc:	01035b93          	srli	s7,t1,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     d00:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
     d04:	0108db13          	srli	s6,a7,0x10
     d08:	01085a93          	srli	s5,a6,0x10
     d0c:	01055a13          	srli	s4,a0,0x10
     d10:	0105d293          	srli	t0,a1,0x10
     d14:	01065f93          	srli	t6,a2,0x10
     d18:	0106df13          	srli	t5,a3,0x10
     d1c:	00feceb3          	xor	t4,t4,a5
     d20:	006bc333          	xor	t1,s7,t1
     d24:	011b48b3          	xor	a7,s6,a7
     d28:	010ac833          	xor	a6,s5,a6
     d2c:	00aa4533          	xor	a0,s4,a0
     d30:	00b2c5b3          	xor	a1,t0,a1
     d34:	00cfc633          	xor	a2,t6,a2
     d38:	00df46b3          	xor	a3,t5,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     d3c:	40038a63          	beqz	t2,1150 <main+0x668>
            state *= UINT32_C(0x7feb352d);
     d40:	028e8fb3          	mul	t6,t4,s0
     d44:	02830f33          	mul	t5,t1,s0
            state ^= state >> 15;
     d48:	00ffde93          	srli	t4,t6,0xf
     d4c:	01feceb3          	xor	t4,t4,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d50:	018ede93          	srli	t4,t4,0x18
            input[row * 8U + channel] = pixel == 0U
     d54:	f80e8e93          	addi	t4,t4,-128
            state *= UINT32_C(0x7feb352d);
     d58:	02888fb3          	mul	t6,a7,s0
            state ^= state >> 15;
     d5c:	00ff5313          	srli	t1,t5,0xf
     d60:	01e34333          	xor	t1,t1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d64:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     d68:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     d6c:	02880f33          	mul	t5,a6,s0
            state ^= state >> 15;
     d70:	00ffd893          	srli	a7,t6,0xf
     d74:	01f8c8b3          	xor	a7,a7,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d78:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     d7c:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     d80:	02850fb3          	mul	t6,a0,s0
            state ^= state >> 15;
     d84:	00ff5813          	srli	a6,t5,0xf
     d88:	01e84833          	xor	a6,a6,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d8c:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     d90:	f8080813          	addi	a6,a6,-128
            state *= UINT32_C(0x7feb352d);
     d94:	02858f33          	mul	t5,a1,s0
            state ^= state >> 15;
     d98:	00ffd513          	srli	a0,t6,0xf
     d9c:	01f54533          	xor	a0,a0,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     da0:	01855513          	srli	a0,a0,0x18
            input[row * 8U + channel] = pixel == 0U
     da4:	f8050513          	addi	a0,a0,-128
            state *= UINT32_C(0x7feb352d);
     da8:	02860fb3          	mul	t6,a2,s0
            state ^= state >> 15;
     dac:	00ff5593          	srli	a1,t5,0xf
     db0:	01e5c5b3          	xor	a1,a1,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     db4:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     db8:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     dbc:	02868f33          	mul	t5,a3,s0
            state ^= state >> 15;
     dc0:	00ffd613          	srli	a2,t6,0xf
     dc4:	01f64633          	xor	a2,a2,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dc8:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     dcc:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     dd0:	00ff5693          	srli	a3,t5,0xf
     dd4:	01e6c6b3          	xor	a3,a3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dd8:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     ddc:	f8068693          	addi	a3,a3,-128
     de0:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     de4:	01812683          	lw	a3,24(sp)
            input[row * 8U + channel] = pixel == 0U
     de8:	01d70023          	sb	t4,0(a4)
     dec:	006700a3          	sb	t1,1(a4)
     df0:	01170123          	sb	a7,2(a4)
     df4:	010701a3          	sb	a6,3(a4)
     df8:	00a70223          	sb	a0,4(a4)
     dfc:	00b702a3          	sb	a1,5(a4)
     e00:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     e04:	00870713          	addi	a4,a4,8
     e08:	00138393          	addi	t2,t2,1
     e0c:	01c787b3          	add	a5,a5,t3
     e10:	ecd712e3          	bne	a4,a3,cd4 <main+0x1ec>
    __asm__ volatile ("" ::: "memory");
     e14:	04c12303          	lw	t1,76(sp)
     e18:	00612823          	sw	t1,16(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
     e1c:	434000ef          	jal	1250 <neorv32_cpu_get_cycle>
     e20:	00050b13          	mv	s6,a0
     e24:	00b12a23          	sw	a1,20(sp)
     e28:	428000ef          	jal	1250 <neorv32_cpu_get_cycle>
     e2c:	00050a93          	mv	s5,a0
     e30:	04b12623          	sw	a1,76(sp)
     e34:	41c000ef          	jal	1250 <neorv32_cpu_get_cycle>
     e38:	00050b93          	mv	s7,a0
     e3c:	00058d93          	mv	s11,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     e40:	a7dff0ef          	jal	8bc <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     e44:	40c000ef          	jal	1250 <neorv32_cpu_get_cycle>
     e48:	00050c93          	mv	s9,a0
     e4c:	04b12823          	sw	a1,80(sp)
     e50:	400000ef          	jal	1250 <neorv32_cpu_get_cycle>
     e54:	00050c13          	mv	s8,a0
     e58:	00058d13          	mv	s10,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     e5c:	b64ff0ef          	jal	1c0 <layer_axi.constprop.0>
     e60:	00050a13          	mv	s4,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     e64:	3ec000ef          	jal	1250 <neorv32_cpu_get_cycle>
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
            break;
        }
#endif
        if (polls == 0U) {
     e68:	01012303          	lw	t1,16(sp)
     e6c:	320a0263          	beqz	s4,1190 <main+0x6a8>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e70:	05012783          	lw	a5,80(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e74:	41a586b3          	sub	a3,a1,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e78:	04c12703          	lw	a4,76(sp)
     e7c:	01412583          	lw	a1,20(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e80:	417c8bb3          	sub	s7,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e84:	41850c33          	sub	s8,a0,s8
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e88:	017cb833          	sltu	a6,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e8c:	01853533          	sltu	a0,a0,s8
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e90:	416a8b33          	sub	s6,s5,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e94:	41b787b3          	sub	a5,a5,s11
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e98:	016ab633          	sltu	a2,s5,s6
     e9c:	40b70733          	sub	a4,a4,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;
     ea0:	410787b3          	sub	a5,a5,a6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     ea4:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     ea8:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     eac:	000b8593          	mv	a1,s7
     eb0:	00078613          	mv	a2,a5
     eb4:	2cf6f063          	bgeu	a3,a5,1174 <main+0x68c>
     eb8:	000c0593          	mv	a1,s8
     ebc:	00068613          	mv	a2,a3
     ec0:	22c77663          	bgeu	a4,a2,10ec <main+0x604>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     ec4:	00eb6633          	or	a2,s6,a4
     ec8:	22060663          	beqz	a2,10f4 <main+0x60c>
     ecc:	02012603          	lw	a2,32(sp)
     ed0:	fff64613          	not	a2,a2
     ed4:	22071063          	bnez	a4,10f4 <main+0x60c>
     ed8:	21666e63          	bltu	a2,s6,10f4 <main+0x60c>
    timing->total += cycles;
     edc:	02012703          	lw	a4,32(sp)
     ee0:	01670733          	add	a4,a4,s6
     ee4:	02e12023          	sw	a4,32(sp)
    if (cycles < timing->min) {
     ee8:	02412703          	lw	a4,36(sp)
     eec:	00eb7463          	bgeu	s6,a4,ef4 <main+0x40c>
     ef0:	03612223          	sw	s6,36(sp)
    if (cycles > timing->max) {
     ef4:	02812703          	lw	a4,40(sp)
     ef8:	01677463          	bgeu	a4,s6,f00 <main+0x418>
     efc:	03612423          	sw	s6,40(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f00:	00fbe733          	or	a4,s7,a5
     f04:	1e070863          	beqz	a4,10f4 <main+0x60c>
     f08:	02c12703          	lw	a4,44(sp)
     f0c:	fff74713          	not	a4,a4
     f10:	1e079263          	bnez	a5,10f4 <main+0x60c>
     f14:	1f776063          	bltu	a4,s7,10f4 <main+0x60c>
    timing->total += cycles;
     f18:	02c12783          	lw	a5,44(sp)
     f1c:	017787b3          	add	a5,a5,s7
     f20:	02f12623          	sw	a5,44(sp)
    if (cycles < timing->min) {
     f24:	03412783          	lw	a5,52(sp)
     f28:	00fbf463          	bgeu	s7,a5,f30 <main+0x448>
     f2c:	03712a23          	sw	s7,52(sp)
    if (cycles > timing->max) {
     f30:	03812783          	lw	a5,56(sp)
     f34:	0177f463          	bgeu	a5,s7,f3c <main+0x454>
     f38:	03712c23          	sw	s7,56(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f3c:	00dc67b3          	or	a5,s8,a3
     f40:	1a078a63          	beqz	a5,10f4 <main+0x60c>
     f44:	03012783          	lw	a5,48(sp)
     f48:	fff7c793          	not	a5,a5
     f4c:	1a069463          	bnez	a3,10f4 <main+0x60c>
     f50:	1b87e263          	bltu	a5,s8,10f4 <main+0x60c>
    timing->total += cycles;
     f54:	03012783          	lw	a5,48(sp)
     f58:	018787b3          	add	a5,a5,s8
     f5c:	02f12823          	sw	a5,48(sp)
    if (cycles < timing->min) {
     f60:	04412783          	lw	a5,68(sp)
     f64:	22fc6263          	bltu	s8,a5,1188 <main+0x6a0>
    if (cycles > timing->max) {
     f68:	04012783          	lw	a5,64(sp)
     f6c:	2187ea63          	bltu	a5,s8,1180 <main+0x698>
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
     f70:	03c12783          	lw	a5,60(sp)
     f74:	05412e03          	lw	t3,84(sp)
     f78:	05812e83          	lw	t4,88(sp)
     f7c:	014787b3          	add	a5,a5,s4
     f80:	02f12e23          	sw	a5,60(sp)
        for (uint32_t i = 0; i < active_outputs; ++i) {
     f84:	05c12f03          	lw	t5,92(sp)
     f88:	800007b7          	lui	a5,0x80000
     f8c:	04078793          	addi	a5,a5,64 # 80000040 <output_sw>
     f90:	00631893          	slli	a7,t1,0x6
     f94:	800005b7          	lui	a1,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f98:	01000537          	lui	a0,0x1000
     f9c:	04078813          	addi	a6,a5,64
     fa0:	40f888b3          	sub	a7,a7,a5
     fa4:	00058593          	mv	a1,a1
     fa8:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     fac:	00078703          	lb	a4,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     fb0:	00058683          	lb	a3,0(a1) # 80000000 <output_axi>
        for (uint32_t i = 0; i < active_outputs; ++i) {
     fb4:	00158593          	addi	a1,a1,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     fb8:	0ff77613          	zext.b	a2,a4
     fbc:	009644b3          	xor	s1,a2,s1
     fc0:	0ff6f613          	zext.b	a2,a3
     fc4:	013649b3          	xor	s3,a2,s3
     fc8:	02a484b3          	mul	s1,s1,a0
     fcc:	02a989b3          	mul	s3,s3,a0
#ifdef VWW_CFU
            cfu_hash = hash_byte(cfu_hash, output_cfu[i]);
            cfu_mismatches += output_sw[i] != output_cfu[i];
#endif
            if (output_sw[i] != output_axi[i]) {
     fd0:	00e68c63          	beq	a3,a4,fe8 <main+0x500>
                if (mismatches == 0U) {
     fd4:	00091863          	bnez	s2,fe4 <main+0x4fc>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
     fd8:	00068e13          	mv	t3,a3
                    first_sw = output_sw[i];
     fdc:	00070e93          	mv	t4,a4
                    first_mismatch = block * active_outputs + i;
     fe0:	00f88f33          	add	t5,a7,a5
                }
                ++mismatches;
     fe4:	00190913          	addi	s2,s2,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
     fe8:	00178793          	addi	a5,a5,1
     fec:	fcf810e3          	bne	a6,a5,fac <main+0x4c4>
    for (; block < VWW_BLOCKS; ++block) {
     ff0:	05c12a23          	sw	t3,84(sp)
     ff4:	05d12c23          	sw	t4,88(sp)
     ff8:	05e12e23          	sw	t5,92(sp)
     ffc:	00130313          	addi	t1,t1,1
    1000:	01000793          	li	a5,16
    1004:	c6f312e3          	bne	t1,a5,c68 <main+0x180>
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
    1008:	04000793          	li	a5,64
    100c:	04f12423          	sw	a5,72(sp)
    1010:	00030e13          	mv	t3,t1
    1014:	00048813          	mv	a6,s1
    1018:	01203433          	snez	s0,s2
    if (mismatches != 0U) {
    101c:	10091263          	bnez	s2,1120 <main+0x638>
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1020:	03c12783          	lw	a5,60(sp)
    1024:	04812883          	lw	a7,72(sp)
    1028:	01012023          	sw	a6,0(sp)
    102c:	00f12423          	sw	a5,8(sp)
    1030:	03012803          	lw	a6,48(sp)
    1034:	02c12783          	lw	a5,44(sp)
    1038:	000025b7          	lui	a1,0x2
    103c:	006e1693          	slli	a3,t3,0x6
    1040:	000e0613          	mv	a2,t3
    1044:	01312223          	sw	s3,4(sp)
    1048:	00090713          	mv	a4,s2
    104c:	1b858593          	addi	a1,a1,440 # 21b8 <__fini_array_end+0x54>
    1050:	fff50537          	lui	a0,0xfff50
    1054:	048010ef          	jal	209c <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    1058:	04012783          	lw	a5,64(sp)
    105c:	04412703          	lw	a4,68(sp)
    1060:	03812683          	lw	a3,56(sp)
    1064:	03412603          	lw	a2,52(sp)
    1068:	000025b7          	lui	a1,0x2
    106c:	1e058593          	addi	a1,a1,480 # 21e0 <__fini_array_end+0x7c>
    1070:	fff50537          	lui	a0,0xfff50
    1074:	028010ef          	jal	209c <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    1078:	02812703          	lw	a4,40(sp)
    107c:	02412683          	lw	a3,36(sp)
    1080:	02012603          	lw	a2,32(sp)
    1084:	000025b7          	lui	a1,0x2
    1088:	1fc58593          	addi	a1,a1,508 # 21fc <__fini_array_end+0x98>
    108c:	fff50537          	lui	a0,0xfff50
    1090:	00c010ef          	jal	209c <neorv32_uart_printf>
    neorv32_uart0_puts("END_VWW_AXI\n");
    1094:	000025b7          	lui	a1,0x2
    1098:	21058593          	addi	a1,a1,528 # 2210 <__fini_array_end+0xac>
    109c:	fff50537          	lui	a0,0xfff50
    10a0:	409000ef          	jal	1ca8 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    10a4:	80000537          	lui	a0,0x80000
    10a8:	1bc000ef          	jal	1264 <neorv32_gpio_port_set>
}
    10ac:	09c12083          	lw	ra,156(sp)
    10b0:	00040513          	mv	a0,s0
    10b4:	09812403          	lw	s0,152(sp)
    10b8:	09412483          	lw	s1,148(sp)
    10bc:	09012903          	lw	s2,144(sp)
    10c0:	08c12983          	lw	s3,140(sp)
    10c4:	08812a03          	lw	s4,136(sp)
    10c8:	08412a83          	lw	s5,132(sp)
    10cc:	08012b03          	lw	s6,128(sp)
    10d0:	07c12b83          	lw	s7,124(sp)
    10d4:	07812c03          	lw	s8,120(sp)
    10d8:	07412c83          	lw	s9,116(sp)
    10dc:	07012d03          	lw	s10,112(sp)
    10e0:	06c12d83          	lw	s11,108(sp)
    10e4:	0a010113          	addi	sp,sp,160
    10e8:	00008067          	ret
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    10ec:	00e61463          	bne	a2,a4,10f4 <main+0x60c>
    10f0:	dcbb6ae3          	bltu	s6,a1,ec4 <main+0x3dc>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    10f4:	000025b7          	lui	a1,0x2
    10f8:	00912a23          	sw	s1,20(sp)
    10fc:	17c58593          	addi	a1,a1,380 # 217c <__fini_array_end+0x18>
    1100:	00030613          	mv	a2,t1
    1104:	00612823          	sw	t1,16(sp)
    1108:	fff50537          	lui	a0,0xfff50
    110c:	791000ef          	jal	209c <neorv32_uart_printf>
            break;
    1110:	01012e03          	lw	t3,16(sp)
    1114:	01412803          	lw	a6,20(sp)
    1118:	00100413          	li	s0,1
    if (mismatches != 0U) {
    111c:	f00902e3          	beqz	s2,1020 <main+0x538>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    1120:	05412703          	lw	a4,84(sp)
    1124:	05812683          	lw	a3,88(sp)
    1128:	05c12603          	lw	a2,92(sp)
    112c:	000025b7          	lui	a1,0x2
    1130:	19858593          	addi	a1,a1,408 # 2198 <__fini_array_end+0x34>
    1134:	fff50537          	lui	a0,0xfff50
    1138:	01012a23          	sw	a6,20(sp)
    113c:	01c12823          	sw	t3,16(sp)
    1140:	75d000ef          	jal	209c <neorv32_uart_printf>
    1144:	01412803          	lw	a6,20(sp)
    1148:	01012e03          	lw	t3,16(sp)
    114c:	ed5ff06f          	j	1020 <main+0x538>
            input[row * 8U + channel] = pixel == 0U
    1150:	f8000e93          	li	t4,-128
    1154:	000e8313          	mv	t1,t4
    1158:	000e8893          	mv	a7,t4
    115c:	000e8813          	mv	a6,t4
    1160:	000e8513          	mv	a0,t4
    1164:	000e8593          	mv	a1,t4
    1168:	000e8613          	mv	a2,t4
    116c:	000e8693          	mv	a3,t4
    1170:	c71ff06f          	j	de0 <main+0x2f8>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1174:	d4d796e3          	bne	a5,a3,ec0 <main+0x3d8>
    1178:	d57c74e3          	bgeu	s8,s7,ec0 <main+0x3d8>
    117c:	d3dff06f          	j	eb8 <main+0x3d0>
    if (cycles > timing->max) {
    1180:	05812023          	sw	s8,64(sp)
    1184:	dedff06f          	j	f70 <main+0x488>
    if (cycles < timing->min) {
    1188:	05812223          	sw	s8,68(sp)
    118c:	dddff06f          	j	f68 <main+0x480>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1190:	000025b7          	lui	a1,0x2
    1194:	00912a23          	sw	s1,20(sp)
    1198:	16458593          	addi	a1,a1,356 # 2164 <__fini_array_end>
    119c:	00030613          	mv	a2,t1
    11a0:	f69ff06f          	j	1108 <main+0x620>

000011a4 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    11a4:	000027b7          	lui	a5,0x2
    11a8:	22078793          	addi	a5,a5,544 # 2220 <__fini_array_end+0xbc>
    11ac:	0047a683          	lw	a3,4(a5)
    11b0:	0087a703          	lw	a4,8(a5)
    11b4:	0007a803          	lw	a6,0(a5)
    11b8:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    11bc:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    11c0:	00d12823          	sw	a3,16(sp)
    11c4:	00e12a23          	sw	a4,20(sp)
    11c8:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    11cc:	00012e23          	sw	zero,28(sp)
    11d0:	02012023          	sw	zero,32(sp)
    11d4:	02012223          	sw	zero,36(sp)
    11d8:	02012423          	sw	zero,40(sp)
    11dc:	02012623          	sw	zero,44(sp)
    11e0:	02012823          	sw	zero,48(sp)
    11e4:	02012a23          	sw	zero,52(sp)
    11e8:	02012c23          	sw	zero,56(sp)
    11ec:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    11f0:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    11f4:	ffe60693          	addi	a3,a2,-2
    11f8:	00e00793          	li	a5,14
    11fc:	03f10713          	addi	a4,sp,63
    1200:	04d7e263          	bltu	a5,a3,1244 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1204:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1208:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    120c:	00058693          	mv	a3,a1
    num /= base;
    1210:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1214:	00f107b3          	add	a5,sp,a5
    1218:	00c7c783          	lbu	a5,12(a5)
    121c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1220:	fec6f2e3          	bgeu	a3,a2,1204 <neorv32_aux_itoa+0x60>
    1224:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1228:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    122c:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1230:	00070663          	beqz	a4,123c <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1234:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    1238:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    123c:	04010713          	addi	a4,sp,64
    1240:	fef714e3          	bne	a4,a5,1228 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1244:	00050023          	sb	zero,0(a0)
}
    1248:	04010113          	addi	sp,sp,64
    124c:	00008067          	ret

00001250 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1250:	c80027f3          	rdcycleh	a5
    1254:	c0002573          	rdcycle	a0
    1258:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    125c:	fef59ae3          	bne	a1,a5,1250 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    1260:	00008067          	ret

00001264 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1264:	fffc07b7          	lui	a5,0xfffc0
    1268:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    126c:	00008067          	ret

00001270 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1270:	34011073          	csrw	mscratch,sp
    1274:	f8010113          	addi	sp,sp,-128
    1278:	00112223          	sw	ra,4(sp)
    127c:	340110f3          	csrrw	ra,mscratch,sp
    1280:	00112423          	sw	ra,8(sp)
    1284:	00312623          	sw	gp,12(sp)
    1288:	00412823          	sw	tp,16(sp)
    128c:	00512a23          	sw	t0,20(sp)
    1290:	00612c23          	sw	t1,24(sp)
    1294:	00712e23          	sw	t2,28(sp)
    1298:	02812023          	sw	s0,32(sp)
    129c:	02912223          	sw	s1,36(sp)
    12a0:	02a12423          	sw	a0,40(sp)
    12a4:	02b12623          	sw	a1,44(sp)
    12a8:	02c12823          	sw	a2,48(sp)
    12ac:	02d12a23          	sw	a3,52(sp)
    12b0:	02e12c23          	sw	a4,56(sp)
    12b4:	02f12e23          	sw	a5,60(sp)
    12b8:	05012023          	sw	a6,64(sp)
    12bc:	05112223          	sw	a7,68(sp)
    12c0:	05212423          	sw	s2,72(sp)
    12c4:	05312623          	sw	s3,76(sp)
    12c8:	05412823          	sw	s4,80(sp)
    12cc:	05512a23          	sw	s5,84(sp)
    12d0:	05612c23          	sw	s6,88(sp)
    12d4:	05712e23          	sw	s7,92(sp)
    12d8:	07812023          	sw	s8,96(sp)
    12dc:	07912223          	sw	s9,100(sp)
    12e0:	07a12423          	sw	s10,104(sp)
    12e4:	07b12623          	sw	s11,108(sp)
    12e8:	07c12823          	sw	t3,112(sp)
    12ec:	07d12a23          	sw	t4,116(sp)
    12f0:	07e12c23          	sw	t5,120(sp)
    12f4:	07f12e23          	sw	t6,124(sp)
    12f8:	34202573          	csrr	a0,mcause
    12fc:	01855593          	srli	a1,a0,0x18
    1300:	01f57613          	andi	a2,a0,31
    1304:	00261613          	slli	a2,a2,0x2
    1308:	00b60633          	add	a2,a2,a1
    130c:	7ffff517          	auipc	a0,0x7ffff
    1310:	dd450513          	addi	a0,a0,-556 # 800000e0 <__neorv32_rte_vector_lut>
    1314:	00a60633          	add	a2,a2,a0
    1318:	00062603          	lw	a2,0(a2)
    131c:	000600e7          	jalr	a2
    1320:	34202573          	csrr	a0,mcause
    1324:	00054c63          	bltz	a0,133c <__neorv32_rte_core+0xcc>
    1328:	00100593          	li	a1,1
    132c:	00b50863          	beq	a0,a1,133c <__neorv32_rte_core+0xcc>
    1330:	341025f3          	csrr	a1,mepc
    1334:	00458513          	addi	a0,a1,4
    1338:	34151073          	csrw	mepc,a0
    133c:	00412083          	lw	ra,4(sp)
    1340:	00c12183          	lw	gp,12(sp)
    1344:	01012203          	lw	tp,16(sp)
    1348:	01412283          	lw	t0,20(sp)
    134c:	01812303          	lw	t1,24(sp)
    1350:	01c12383          	lw	t2,28(sp)
    1354:	02012403          	lw	s0,32(sp)
    1358:	02412483          	lw	s1,36(sp)
    135c:	02812503          	lw	a0,40(sp)
    1360:	02c12583          	lw	a1,44(sp)
    1364:	03012603          	lw	a2,48(sp)
    1368:	03412683          	lw	a3,52(sp)
    136c:	03812703          	lw	a4,56(sp)
    1370:	03c12783          	lw	a5,60(sp)
    1374:	04012803          	lw	a6,64(sp)
    1378:	04412883          	lw	a7,68(sp)
    137c:	04812903          	lw	s2,72(sp)
    1380:	04c12983          	lw	s3,76(sp)
    1384:	05012a03          	lw	s4,80(sp)
    1388:	05412a83          	lw	s5,84(sp)
    138c:	05812b03          	lw	s6,88(sp)
    1390:	05c12b83          	lw	s7,92(sp)
    1394:	06012c03          	lw	s8,96(sp)
    1398:	06412c83          	lw	s9,100(sp)
    139c:	06812d03          	lw	s10,104(sp)
    13a0:	06c12d83          	lw	s11,108(sp)
    13a4:	07012e03          	lw	t3,112(sp)
    13a8:	07412e83          	lw	t4,116(sp)
    13ac:	07812f03          	lw	t5,120(sp)
    13b0:	07c12f83          	lw	t6,124(sp)
    13b4:	00812103          	lw	sp,8(sp)
    13b8:	30200073          	mret

000013bc <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    13bc:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13c0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    13c4:	02112e23          	sw	ra,60(sp)
    13c8:	02812c23          	sw	s0,56(sp)
    13cc:	02912a23          	sw	s1,52(sp)
    13d0:	03212823          	sw	s2,48(sp)
    13d4:	03312623          	sw	s3,44(sp)
    13d8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13dc:	7f0000ef          	jal	1bcc <neorv32_uart_available>
    13e0:	0c051463          	bnez	a0,14a8 <__neorv32_rte_panic+0xec>
    13e4:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    13e8:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13ec:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    13f0:	08078e63          	beqz	a5,148c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13f4:	7d8000ef          	jal	1bcc <neorv32_uart_available>
    13f8:	0c051263          	bnez	a0,14bc <__neorv32_rte_panic+0x100>
    13fc:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1400:	00b7d713          	srli	a4,a5,0xb
    1404:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1408:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    140c:	04070263          	beqz	a4,1450 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1410:	7bc000ef          	jal	1bcc <neorv32_uart_available>
    1414:	0a051e63          	bnez	a0,14d0 <__neorv32_rte_panic+0x114>
    1418:	34202973          	csrr	s2,mcause
  switch (cause) {
    141c:	00b00793          	li	a5,11
    1420:	0527fa63          	bgeu	a5,s2,1474 <__neorv32_rte_panic+0xb8>
    1424:	800007b7          	lui	a5,0x80000
    1428:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    142c:	00f907b3          	add	a5,s2,a5
    1430:	01c00713          	li	a4,28
    1434:	0af76863          	bltu	a4,a5,14e4 <__neorv32_rte_panic+0x128>
    1438:	00002737          	lui	a4,0x2
    143c:	00279793          	slli	a5,a5,0x2
    1440:	62870713          	addi	a4,a4,1576 # 2628 <vww_weights+0x80>
    1444:	00e787b3          	add	a5,a5,a4
    1448:	0007a783          	lw	a5,0(a5)
    144c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1450:	77c000ef          	jal	1bcc <neorv32_uart_available>
    1454:	fc0502e3          	beqz	a0,1418 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1458:	000025b7          	lui	a1,0x2
    145c:	26458593          	addi	a1,a1,612 # 2264 <__fini_array_end+0x100>
    1460:	fff50537          	lui	a0,0xfff50
    1464:	045000ef          	jal	1ca8 <neorv32_uart_puts>
    1468:	34202973          	csrr	s2,mcause
  switch (cause) {
    146c:	00b00793          	li	a5,11
    1470:	fb27eae3          	bltu	a5,s2,1424 <__neorv32_rte_panic+0x68>
    1474:	00002737          	lui	a4,0x2
    1478:	69c70713          	addi	a4,a4,1692 # 269c <vww_weights+0xf4>
    147c:	00291793          	slli	a5,s2,0x2
    1480:	00e787b3          	add	a5,a5,a4
    1484:	0007a783          	lw	a5,0(a5)
    1488:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    148c:	740000ef          	jal	1bcc <neorv32_uart_available>
    1490:	f60506e3          	beqz	a0,13fc <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1494:	000025b7          	lui	a1,0x2
    1498:	25858593          	addi	a1,a1,600 # 2258 <__fini_array_end+0xf4>
    149c:	fff50537          	lui	a0,0xfff50
    14a0:	009000ef          	jal	1ca8 <neorv32_uart_puts>
    14a4:	f59ff06f          	j	13fc <__neorv32_rte_panic+0x40>
    14a8:	000025b7          	lui	a1,0x2
    14ac:	23458593          	addi	a1,a1,564 # 2234 <__fini_array_end+0xd0>
    14b0:	fff50537          	lui	a0,0xfff50
    14b4:	7f4000ef          	jal	1ca8 <neorv32_uart_puts>
    14b8:	f2dff06f          	j	13e4 <__neorv32_rte_panic+0x28>
    14bc:	000025b7          	lui	a1,0x2
    14c0:	25058593          	addi	a1,a1,592 # 2250 <__fini_array_end+0xec>
    14c4:	fff50537          	lui	a0,0xfff50
    14c8:	7e0000ef          	jal	1ca8 <neorv32_uart_puts>
    14cc:	f31ff06f          	j	13fc <__neorv32_rte_panic+0x40>
    14d0:	000025b7          	lui	a1,0x2
    14d4:	26058593          	addi	a1,a1,608 # 2260 <__fini_array_end+0xfc>
    14d8:	fff50537          	lui	a0,0xfff50
    14dc:	7cc000ef          	jal	1ca8 <neorv32_uart_puts>
    14e0:	f39ff06f          	j	1418 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14e4:	fff50537          	lui	a0,0xfff50
    14e8:	6e4000ef          	jal	1bcc <neorv32_uart_available>
    14ec:	62051a63          	bnez	a0,1b20 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    14f0:	00002437          	lui	s0,0x2
    14f4:	54440413          	addi	s0,s0,1348 # 2544 <__fini_array_end+0x3e0>
    14f8:	00042583          	lw	a1,0(s0)
    14fc:	00442603          	lw	a2,4(s0)
    1500:	00842683          	lw	a3,8(s0)
    1504:	00c42703          	lw	a4,12(s0)
    1508:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    150c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1510:	00b12623          	sw	a1,12(sp)
    1514:	00c12823          	sw	a2,16(sp)
    1518:	00d12a23          	sw	a3,20(sp)
    151c:	00e12c23          	sw	a4,24(sp)
    1520:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1524:	6a8000ef          	jal	1bcc <neorv32_uart_available>
    1528:	50051a63          	bnez	a0,1a3c <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    152c:	00100993          	li	s3,1
    1530:	0480006f          	j	1578 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1534:	fff50537          	lui	a0,0xfff50
    1538:	00002437          	lui	s0,0x2
    153c:	690000ef          	jal	1bcc <neorv32_uart_available>
    1540:	54440413          	addi	s0,s0,1348 # 2544 <__fini_array_end+0x3e0>
    1544:	fe0504e3          	beqz	a0,152c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1548:	000025b7          	lui	a1,0x2
    154c:	29858593          	addi	a1,a1,664 # 2298 <__fini_array_end+0x134>
    1550:	fff50537          	lui	a0,0xfff50
    1554:	754000ef          	jal	1ca8 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1558:	00100993          	li	s3,1
    155c:	01c0006f          	j	1578 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1560:	fff50537          	lui	a0,0xfff50
    1564:	668000ef          	jal	1bcc <neorv32_uart_available>
    1568:	5e051063          	bnez	a0,1b48 <__neorv32_rte_panic_halt+0x4a8>
    156c:	00002437          	lui	s0,0x2
    1570:	54440413          	addi	s0,s0,1348 # 2544 <__fini_array_end+0x3e0>
  uint32_t fatal = 0;
    1574:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1578:	fff50537          	lui	a0,0xfff50
    157c:	650000ef          	jal	1bcc <neorv32_uart_available>
    1580:	56051263          	bnez	a0,1ae4 <__neorv32_rte_panic_halt+0x444>
    1584:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1588:	00042583          	lw	a1,0(s0)
    158c:	00442603          	lw	a2,4(s0)
    1590:	00842683          	lw	a3,8(s0)
    1594:	00c42703          	lw	a4,12(s0)
    1598:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    159c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15a0:	00b12623          	sw	a1,12(sp)
    15a4:	00c12823          	sw	a2,16(sp)
    15a8:	00d12a23          	sw	a3,20(sp)
    15ac:	00e12c23          	sw	a4,24(sp)
    15b0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15b4:	618000ef          	jal	1bcc <neorv32_uart_available>
    15b8:	4e051063          	bnez	a0,1a98 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15bc:	fff50537          	lui	a0,0xfff50
    15c0:	60c000ef          	jal	1bcc <neorv32_uart_available>
    15c4:	4c051063          	bnez	a0,1a84 <__neorv32_rte_panic_halt+0x3e4>
    15c8:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    15cc:	00042583          	lw	a1,0(s0)
    15d0:	00442603          	lw	a2,4(s0)
    15d4:	00842683          	lw	a3,8(s0)
    15d8:	00c42703          	lw	a4,12(s0)
    15dc:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15e0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15e4:	00b12623          	sw	a1,12(sp)
    15e8:	00c12823          	sw	a2,16(sp)
    15ec:	00d12a23          	sw	a3,20(sp)
    15f0:	00e12c23          	sw	a4,24(sp)
    15f4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f8:	5d4000ef          	jal	1bcc <neorv32_uart_available>
    15fc:	02051c63          	bnez	a0,1634 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1600:	06094c63          	bltz	s2,1678 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1604:	08099863          	bnez	s3,1694 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1608:	fff50537          	lui	a0,0xfff50
    160c:	5c0000ef          	jal	1bcc <neorv32_uart_available>
    1610:	0a051263          	bnez	a0,16b4 <__neorv32_rte_panic_halt+0x14>
}
    1614:	03c12083          	lw	ra,60(sp)
    1618:	03812403          	lw	s0,56(sp)
    161c:	03412483          	lw	s1,52(sp)
    1620:	03012903          	lw	s2,48(sp)
    1624:	02c12983          	lw	s3,44(sp)
    1628:	02812a03          	lw	s4,40(sp)
    162c:	04010113          	addi	sp,sp,64
    1630:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1634:	03000593          	li	a1,48
    1638:	fff50537          	lui	a0,0xfff50
    163c:	658000ef          	jal	1c94 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1640:	07800593          	li	a1,120
    1644:	fff50537          	lui	a0,0xfff50
    1648:	64c000ef          	jal	1c94 <neorv32_uart_putc>
    164c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1650:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1654:	0084d7b3          	srl	a5,s1,s0
    1658:	00f7f793          	andi	a5,a5,15
    165c:	00f107b3          	add	a5,sp,a5
    1660:	00c7c583          	lbu	a1,12(a5)
    1664:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1668:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    166c:	628000ef          	jal	1c94 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1670:	ff4412e3          	bne	s0,s4,1654 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1674:	f80958e3          	bgez	s2,1604 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1678:	fff50537          	lui	a0,0xfff50
    167c:	550000ef          	jal	1bcc <neorv32_uart_available>
    1680:	48051663          	bnez	a0,1b0c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1684:	00100793          	li	a5,1
    1688:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    168c:	3047b073          	csrc	mie,a5
  if (fatal) {
    1690:	f6098ce3          	beqz	s3,1608 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1694:	fff50537          	lui	a0,0xfff50
    1698:	534000ef          	jal	1bcc <neorv32_uart_available>
    169c:	44051e63          	bnez	a0,1af8 <__neorv32_rte_panic_halt+0x458>

000016a0 <__neorv32_rte_panic_halt>:
    asm volatile (
    16a0:	10500073          	wfi
    16a4:	ffdff06f          	j	16a0 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a8:	fff50537          	lui	a0,0xfff50
    16ac:	520000ef          	jal	1bcc <neorv32_uart_available>
    16b0:	f60502e3          	beqz	a0,1614 <__neorv32_rte_panic+0x258>
}
    16b4:	03812403          	lw	s0,56(sp)
    16b8:	03c12083          	lw	ra,60(sp)
    16bc:	03412483          	lw	s1,52(sp)
    16c0:	03012903          	lw	s2,48(sp)
    16c4:	02c12983          	lw	s3,44(sp)
    16c8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    16cc:	000025b7          	lui	a1,0x2
    16d0:	52858593          	addi	a1,a1,1320 # 2528 <__fini_array_end+0x3c4>
    16d4:	fff50537          	lui	a0,0xfff50
}
    16d8:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    16dc:	5cc0006f          	j	1ca8 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16e0:	fff50537          	lui	a0,0xfff50
    16e4:	4e8000ef          	jal	1bcc <neorv32_uart_available>
    16e8:	44051663          	bnez	a0,1b34 <__neorv32_rte_panic_halt+0x494>
    16ec:	00002437          	lui	s0,0x2
    16f0:	54440413          	addi	s0,s0,1348 # 2544 <__fini_array_end+0x3e0>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    16f4:	00090993          	mv	s3,s2
    16f8:	e81ff06f          	j	1578 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16fc:	fff50537          	lui	a0,0xfff50
    1700:	4cc000ef          	jal	1bcc <neorv32_uart_available>
    1704:	e60504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1708:	000025b7          	lui	a1,0x2
    170c:	2fc58593          	addi	a1,a1,764 # 22fc <__fini_array_end+0x198>
    1710:	fff50537          	lui	a0,0xfff50
    1714:	594000ef          	jal	1ca8 <neorv32_uart_puts>
    1718:	e55ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    171c:	fff50537          	lui	a0,0xfff50
    1720:	4ac000ef          	jal	1bcc <neorv32_uart_available>
    1724:	e40504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1728:	000025b7          	lui	a1,0x2
    172c:	2d058593          	addi	a1,a1,720 # 22d0 <__fini_array_end+0x16c>
    1730:	fff50537          	lui	a0,0xfff50
    1734:	574000ef          	jal	1ca8 <neorv32_uart_puts>
    1738:	e35ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    173c:	fff50537          	lui	a0,0xfff50
    1740:	48c000ef          	jal	1bcc <neorv32_uart_available>
    1744:	e20504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1748:	000025b7          	lui	a1,0x2
    174c:	2e858593          	addi	a1,a1,744 # 22e8 <__fini_array_end+0x184>
    1750:	fff50537          	lui	a0,0xfff50
    1754:	554000ef          	jal	1ca8 <neorv32_uart_puts>
    1758:	e15ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    175c:	fff50537          	lui	a0,0xfff50
    1760:	46c000ef          	jal	1bcc <neorv32_uart_available>
    1764:	e00504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1768:	000025b7          	lui	a1,0x2
    176c:	2b858593          	addi	a1,a1,696 # 22b8 <__fini_array_end+0x154>
    1770:	fff50537          	lui	a0,0xfff50
    1774:	534000ef          	jal	1ca8 <neorv32_uart_puts>
    1778:	df5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    177c:	fff50537          	lui	a0,0xfff50
    1780:	44c000ef          	jal	1bcc <neorv32_uart_available>
    1784:	de0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1788:	000025b7          	lui	a1,0x2
    178c:	32c58593          	addi	a1,a1,812 # 232c <__fini_array_end+0x1c8>
    1790:	fff50537          	lui	a0,0xfff50
    1794:	514000ef          	jal	1ca8 <neorv32_uart_puts>
    1798:	dd5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    179c:	fff50537          	lui	a0,0xfff50
    17a0:	42c000ef          	jal	1bcc <neorv32_uart_available>
    17a4:	dc0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17a8:	000025b7          	lui	a1,0x2
    17ac:	34c58593          	addi	a1,a1,844 # 234c <__fini_array_end+0x1e8>
    17b0:	fff50537          	lui	a0,0xfff50
    17b4:	4f4000ef          	jal	1ca8 <neorv32_uart_puts>
    17b8:	db5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17bc:	fff50537          	lui	a0,0xfff50
    17c0:	40c000ef          	jal	1bcc <neorv32_uart_available>
    17c4:	da0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17c8:	000025b7          	lui	a1,0x2
    17cc:	31858593          	addi	a1,a1,792 # 2318 <__fini_array_end+0x1b4>
    17d0:	fff50537          	lui	a0,0xfff50
    17d4:	4d4000ef          	jal	1ca8 <neorv32_uart_puts>
    17d8:	d95ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17dc:	fff50537          	lui	a0,0xfff50
    17e0:	3ec000ef          	jal	1bcc <neorv32_uart_available>
    17e4:	d80504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17e8:	000025b7          	lui	a1,0x2
    17ec:	39858593          	addi	a1,a1,920 # 2398 <__fini_array_end+0x234>
    17f0:	fff50537          	lui	a0,0xfff50
    17f4:	4b4000ef          	jal	1ca8 <neorv32_uart_puts>
    17f8:	d75ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17fc:	fff50537          	lui	a0,0xfff50
    1800:	3cc000ef          	jal	1bcc <neorv32_uart_available>
    1804:	d60504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1808:	000025b7          	lui	a1,0x2
    180c:	38458593          	addi	a1,a1,900 # 2384 <__fini_array_end+0x220>
    1810:	fff50537          	lui	a0,0xfff50
    1814:	494000ef          	jal	1ca8 <neorv32_uart_puts>
    1818:	d55ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    181c:	fff50537          	lui	a0,0xfff50
    1820:	3ac000ef          	jal	1bcc <neorv32_uart_available>
    1824:	d40504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1828:	000025b7          	lui	a1,0x2
    182c:	4ac58593          	addi	a1,a1,1196 # 24ac <__fini_array_end+0x348>
    1830:	fff50537          	lui	a0,0xfff50
    1834:	474000ef          	jal	1ca8 <neorv32_uart_puts>
    1838:	d35ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    183c:	fff50537          	lui	a0,0xfff50
    1840:	38c000ef          	jal	1bcc <neorv32_uart_available>
    1844:	d20504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1848:	000025b7          	lui	a1,0x2
    184c:	3d458593          	addi	a1,a1,980 # 23d4 <__fini_array_end+0x270>
    1850:	fff50537          	lui	a0,0xfff50
    1854:	454000ef          	jal	1ca8 <neorv32_uart_puts>
    1858:	d15ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    185c:	fff50537          	lui	a0,0xfff50
    1860:	36c000ef          	jal	1bcc <neorv32_uart_available>
    1864:	d00504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1868:	000025b7          	lui	a1,0x2
    186c:	49c58593          	addi	a1,a1,1180 # 249c <__fini_array_end+0x338>
    1870:	fff50537          	lui	a0,0xfff50
    1874:	434000ef          	jal	1ca8 <neorv32_uart_puts>
    1878:	cf5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    187c:	fff50537          	lui	a0,0xfff50
    1880:	34c000ef          	jal	1bcc <neorv32_uart_available>
    1884:	ce0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1888:	000025b7          	lui	a1,0x2
    188c:	3c458593          	addi	a1,a1,964 # 23c4 <__fini_array_end+0x260>
    1890:	fff50537          	lui	a0,0xfff50
    1894:	414000ef          	jal	1ca8 <neorv32_uart_puts>
    1898:	cd5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    189c:	fff50537          	lui	a0,0xfff50
    18a0:	32c000ef          	jal	1bcc <neorv32_uart_available>
    18a4:	cc0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18a8:	000025b7          	lui	a1,0x2
    18ac:	3b058593          	addi	a1,a1,944 # 23b0 <__fini_array_end+0x24c>
    18b0:	fff50537          	lui	a0,0xfff50
    18b4:	3f4000ef          	jal	1ca8 <neorv32_uart_puts>
    18b8:	cb5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18bc:	fff50537          	lui	a0,0xfff50
    18c0:	30c000ef          	jal	1bcc <neorv32_uart_available>
    18c4:	ca0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c8:	000025b7          	lui	a1,0x2
    18cc:	48858593          	addi	a1,a1,1160 # 2488 <__fini_array_end+0x324>
    18d0:	fff50537          	lui	a0,0xfff50
    18d4:	3d4000ef          	jal	1ca8 <neorv32_uart_puts>
    18d8:	c95ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18dc:	fff50537          	lui	a0,0xfff50
    18e0:	2ec000ef          	jal	1bcc <neorv32_uart_available>
    18e4:	c80504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18e8:	000025b7          	lui	a1,0x2
    18ec:	47858593          	addi	a1,a1,1144 # 2478 <__fini_array_end+0x314>
    18f0:	fff50537          	lui	a0,0xfff50
    18f4:	3b4000ef          	jal	1ca8 <neorv32_uart_puts>
    18f8:	c75ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18fc:	fff50537          	lui	a0,0xfff50
    1900:	2cc000ef          	jal	1bcc <neorv32_uart_available>
    1904:	c60504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1908:	000025b7          	lui	a1,0x2
    190c:	46858593          	addi	a1,a1,1128 # 2468 <__fini_array_end+0x304>
    1910:	fff50537          	lui	a0,0xfff50
    1914:	394000ef          	jal	1ca8 <neorv32_uart_puts>
    1918:	c55ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    191c:	fff50537          	lui	a0,0xfff50
    1920:	2ac000ef          	jal	1bcc <neorv32_uart_available>
    1924:	c40504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1928:	000025b7          	lui	a1,0x2
    192c:	45858593          	addi	a1,a1,1112 # 2458 <__fini_array_end+0x2f4>
    1930:	fff50537          	lui	a0,0xfff50
    1934:	374000ef          	jal	1ca8 <neorv32_uart_puts>
    1938:	c35ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    193c:	fff50537          	lui	a0,0xfff50
    1940:	28c000ef          	jal	1bcc <neorv32_uart_available>
    1944:	c20504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1948:	000025b7          	lui	a1,0x2
    194c:	44858593          	addi	a1,a1,1096 # 2448 <__fini_array_end+0x2e4>
    1950:	fff50537          	lui	a0,0xfff50
    1954:	354000ef          	jal	1ca8 <neorv32_uart_puts>
    1958:	c15ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    195c:	fff50537          	lui	a0,0xfff50
    1960:	26c000ef          	jal	1bcc <neorv32_uart_available>
    1964:	c00504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1968:	000025b7          	lui	a1,0x2
    196c:	43858593          	addi	a1,a1,1080 # 2438 <__fini_array_end+0x2d4>
    1970:	fff50537          	lui	a0,0xfff50
    1974:	334000ef          	jal	1ca8 <neorv32_uart_puts>
    1978:	bf5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    197c:	fff50537          	lui	a0,0xfff50
    1980:	24c000ef          	jal	1bcc <neorv32_uart_available>
    1984:	be0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1988:	000025b7          	lui	a1,0x2
    198c:	42858593          	addi	a1,a1,1064 # 2428 <__fini_array_end+0x2c4>
    1990:	fff50537          	lui	a0,0xfff50
    1994:	314000ef          	jal	1ca8 <neorv32_uart_puts>
    1998:	bd5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    199c:	fff50537          	lui	a0,0xfff50
    19a0:	22c000ef          	jal	1bcc <neorv32_uart_available>
    19a4:	bc0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19a8:	000025b7          	lui	a1,0x2
    19ac:	41858593          	addi	a1,a1,1048 # 2418 <__fini_array_end+0x2b4>
    19b0:	fff50537          	lui	a0,0xfff50
    19b4:	2f4000ef          	jal	1ca8 <neorv32_uart_puts>
    19b8:	bb5ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19bc:	fff50537          	lui	a0,0xfff50
    19c0:	20c000ef          	jal	1bcc <neorv32_uart_available>
    19c4:	ba0504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19c8:	000025b7          	lui	a1,0x2
    19cc:	40458593          	addi	a1,a1,1028 # 2404 <__fini_array_end+0x2a0>
    19d0:	fff50537          	lui	a0,0xfff50
    19d4:	2d4000ef          	jal	1ca8 <neorv32_uart_puts>
    19d8:	b95ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19dc:	fff50537          	lui	a0,0xfff50
    19e0:	1ec000ef          	jal	1bcc <neorv32_uart_available>
    19e4:	b80504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19e8:	000025b7          	lui	a1,0x2
    19ec:	3f458593          	addi	a1,a1,1012 # 23f4 <__fini_array_end+0x290>
    19f0:	fff50537          	lui	a0,0xfff50
    19f4:	2b4000ef          	jal	1ca8 <neorv32_uart_puts>
    19f8:	b75ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19fc:	fff50537          	lui	a0,0xfff50
    1a00:	1cc000ef          	jal	1bcc <neorv32_uart_available>
    1a04:	b60504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a08:	000025b7          	lui	a1,0x2
    1a0c:	3e458593          	addi	a1,a1,996 # 23e4 <__fini_array_end+0x280>
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	294000ef          	jal	1ca8 <neorv32_uart_puts>
    1a18:	b55ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a1c:	fff50537          	lui	a0,0xfff50
    1a20:	1ac000ef          	jal	1bcc <neorv32_uart_available>
    1a24:	b40504e3          	beqz	a0,156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a28:	000025b7          	lui	a1,0x2
    1a2c:	36c58593          	addi	a1,a1,876 # 236c <__fini_array_end+0x208>
    1a30:	fff50537          	lui	a0,0xfff50
    1a34:	274000ef          	jal	1ca8 <neorv32_uart_puts>
    1a38:	b35ff06f          	j	156c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1a3c:	03000593          	li	a1,48
    1a40:	fff50537          	lui	a0,0xfff50
    1a44:	250000ef          	jal	1c94 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1a48:	07800593          	li	a1,120
    1a4c:	fff50537          	lui	a0,0xfff50
    1a50:	244000ef          	jal	1c94 <neorv32_uart_putc>
    1a54:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1a58:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a5c:	009957b3          	srl	a5,s2,s1
    1a60:	00f7f793          	andi	a5,a5,15
    1a64:	00f107b3          	add	a5,sp,a5
    1a68:	00c7c583          	lbu	a1,12(a5)
    1a6c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1a70:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a74:	220000ef          	jal	1c94 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1a78:	ff3492e3          	bne	s1,s3,1a5c <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1a7c:	00100993          	li	s3,1
    1a80:	af9ff06f          	j	1578 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a84:	000025b7          	lui	a1,0x2
    1a88:	4d858593          	addi	a1,a1,1240 # 24d8 <__fini_array_end+0x374>
    1a8c:	fff50537          	lui	a0,0xfff50
    1a90:	218000ef          	jal	1ca8 <neorv32_uart_puts>
    1a94:	b35ff06f          	j	15c8 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1a98:	03000593          	li	a1,48
    1a9c:	fff50537          	lui	a0,0xfff50
    1aa0:	03512223          	sw	s5,36(sp)
    1aa4:	1f0000ef          	jal	1c94 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1aa8:	07800593          	li	a1,120
    1aac:	fff50537          	lui	a0,0xfff50
    1ab0:	1e4000ef          	jal	1c94 <neorv32_uart_putc>
    1ab4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1ab8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1abc:	009a57b3          	srl	a5,s4,s1
    1ac0:	00f7f793          	andi	a5,a5,15
    1ac4:	00f107b3          	add	a5,sp,a5
    1ac8:	00c7c583          	lbu	a1,12(a5)
    1acc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1ad0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1ad4:	1c0000ef          	jal	1c94 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1ad8:	ff5492e3          	bne	s1,s5,1abc <__neorv32_rte_panic_halt+0x41c>
    1adc:	02412a83          	lw	s5,36(sp)
    1ae0:	addff06f          	j	15bc <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ae4:	000025b7          	lui	a1,0x2
    1ae8:	4d058593          	addi	a1,a1,1232 # 24d0 <__fini_array_end+0x36c>
    1aec:	fff50537          	lui	a0,0xfff50
    1af0:	1b8000ef          	jal	1ca8 <neorv32_uart_puts>
    1af4:	a91ff06f          	j	1584 <__neorv32_rte_panic+0x1c8>
    1af8:	000025b7          	lui	a1,0x2
    1afc:	4f858593          	addi	a1,a1,1272 # 24f8 <__fini_array_end+0x394>
    1b00:	fff50537          	lui	a0,0xfff50
    1b04:	1a4000ef          	jal	1ca8 <neorv32_uart_puts>
    1b08:	b99ff06f          	j	16a0 <__neorv32_rte_panic_halt>
    1b0c:	000025b7          	lui	a1,0x2
    1b10:	4e058593          	addi	a1,a1,1248 # 24e0 <__fini_array_end+0x37c>
    1b14:	fff50537          	lui	a0,0xfff50
    1b18:	190000ef          	jal	1ca8 <neorv32_uart_puts>
    1b1c:	b69ff06f          	j	1684 <__neorv32_rte_panic+0x2c8>
    1b20:	000025b7          	lui	a1,0x2
    1b24:	4bc58593          	addi	a1,a1,1212 # 24bc <__fini_array_end+0x358>
    1b28:	fff50537          	lui	a0,0xfff50
    1b2c:	17c000ef          	jal	1ca8 <neorv32_uart_puts>
    1b30:	9c1ff06f          	j	14f0 <__neorv32_rte_panic+0x134>
    1b34:	000025b7          	lui	a1,0x2
    1b38:	26858593          	addi	a1,a1,616 # 2268 <__fini_array_end+0x104>
    1b3c:	fff50537          	lui	a0,0xfff50
    1b40:	168000ef          	jal	1ca8 <neorv32_uart_puts>
    1b44:	ba9ff06f          	j	16ec <__neorv32_rte_panic_halt+0x4c>
    1b48:	000025b7          	lui	a1,0x2
    1b4c:	28458593          	addi	a1,a1,644 # 2284 <__fini_array_end+0x120>
    1b50:	fff50537          	lui	a0,0xfff50
    1b54:	154000ef          	jal	1ca8 <neorv32_uart_puts>
    1b58:	a15ff06f          	j	156c <__neorv32_rte_panic+0x1b0>

00001b5c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1b5c:	000027b7          	lui	a5,0x2
    1b60:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x160>
    1b64:	30079073          	csrw	mstatus,a5
    1b68:	00000793          	li	a5,0
    1b6c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1b70:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1b74:	04079063          	bnez	a5,1bb4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b78:	000015b7          	lui	a1,0x1
    1b7c:	80000637          	lui	a2,0x80000
    1b80:	3bc58593          	addi	a1,a1,956 # 13bc <__neorv32_rte_panic>
    1b84:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1b88:	00000713          	li	a4,0
    1b8c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b90:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b94:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b98:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1b9c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ba0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1ba4:	00f607b3          	add	a5,a2,a5
    1ba8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1bac:	00170713          	addi	a4,a4,1
    1bb0:	fea710e3          	bne	a4,a0,1b90 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1bb4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1bb8:	000017b7          	lui	a5,0x1
    1bbc:	27078793          	addi	a5,a5,624 # 1270 <__neorv32_rte_core>
    1bc0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1bc4:	30579073          	csrw	mtvec,a5
}
    1bc8:	00008067          	ret

00001bcc <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1bcc:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1bd0:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1bd4:	02e50463          	beq	a0,a4,1bfc <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1bd8:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1bdc:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1be0:	00e78463          	beq	a5,a4,1be8 <neorv32_uart_available+0x1c>
  }
}
    1be4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1be8:	fffe07b7          	lui	a5,0xfffe0
    1bec:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1bf0:	020007b7          	lui	a5,0x2000
    1bf4:	00f57533          	and	a0,a0,a5
}
    1bf8:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1bfc:	fffe07b7          	lui	a5,0xfffe0
    1c00:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1c04:	000207b7          	lui	a5,0x20
    1c08:	00f57533          	and	a0,a0,a5
    1c0c:	00008067          	ret

00001c10 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1c10:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1c14:	fffe07b7          	lui	a5,0xfffe0
    1c18:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1c1c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1c20:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1c24:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1c28:	3ff00593          	li	a1,1023
    1c2c:	00f5ea63          	bltu	a1,a5,1c40 <neorv32_uart_setup+0x30>
    1c30:	0300006f          	j	1c60 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1c34:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1c38:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1c3c:	00f5fe63          	bgeu	a1,a5,1c58 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1c40:	ffe68713          	addi	a4,a3,-2
    1c44:	ffd77713          	andi	a4,a4,-3
    1c48:	fe0706e3          	beqz	a4,1c34 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1c4c:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1c50:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1c54:	fef5e6e3          	bltu	a1,a5,1c40 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1c58:	00369693          	slli	a3,a3,0x3
    1c5c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c60:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1c64:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c68:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1c6c:	3ff7f793          	andi	a5,a5,1023
    1c70:	00d66633          	or	a2,a2,a3
    1c74:	00679793          	slli	a5,a5,0x6
    1c78:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c7c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1c80:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c84:	00d50463          	beq	a0,a3,1c8c <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c88:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1c8c:	00e52023          	sw	a4,0(a0)
}
    1c90:	00008067          	ret

00001c94 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1c94:	00052783          	lw	a5,0(a0)
    1c98:	00c79713          	slli	a4,a5,0xc
    1c9c:	fe075ce3          	bgez	a4,1c94 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ca0:	00b52223          	sw	a1,4(a0)
}
    1ca4:	00008067          	ret

00001ca8 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1ca8:	0005c683          	lbu	a3,0(a1)
    1cac:	02068863          	beqz	a3,1cdc <neorv32_uart_puts+0x34>
    1cb0:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cb4:	00d00813          	li	a6,13
    if (c == '\n') {
    1cb8:	00a00593          	li	a1,10
    1cbc:	02b68263          	beq	a3,a1,1ce0 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cc0:	00052783          	lw	a5,0(a0)
    1cc4:	00c79713          	slli	a4,a5,0xc
    1cc8:	fe075ce3          	bgez	a4,1cc0 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ccc:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1cd0:	00064683          	lbu	a3,0(a2)
    1cd4:	00160613          	addi	a2,a2,1
    1cd8:	fe0692e3          	bnez	a3,1cbc <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1cdc:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ce0:	00052783          	lw	a5,0(a0)
    1ce4:	00c79713          	slli	a4,a5,0xc
    1ce8:	fe075ce3          	bgez	a4,1ce0 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cec:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cf0:	fd1ff06f          	j	1cc0 <neorv32_uart_puts+0x18>

00001cf4 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1cf4:	fa010113          	addi	sp,sp,-96
    1cf8:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1cfc:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1d00:	00012e23          	sw	zero,28(sp)
    1d04:	02012023          	sw	zero,32(sp)
    1d08:	02012223          	sw	zero,36(sp)
    1d0c:	02012423          	sw	zero,40(sp)
    1d10:	02012623          	sw	zero,44(sp)
    1d14:	02012823          	sw	zero,48(sp)
    1d18:	02012a23          	sw	zero,52(sp)
    1d1c:	02012c23          	sw	zero,56(sp)
    1d20:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1d24:	0a070e63          	beqz	a4,1de0 <neorv32_uart_vprintf+0xec>
    1d28:	05212823          	sw	s2,80(sp)
    1d2c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1d30:	00002937          	lui	s2,0x2
      switch (c) {
    1d34:	000029b7          	lui	s3,0x2
    1d38:	04812c23          	sw	s0,88(sp)
    1d3c:	04912a23          	sw	s1,84(sp)
    1d40:	05412423          	sw	s4,72(sp)
    1d44:	00060813          	mv	a6,a2
    1d48:	05512223          	sw	s5,68(sp)
    1d4c:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1d50:	72590913          	addi	s2,s2,1829 # 2725 <_ctype_+0x1>
      switch (c) {
    1d54:	6cc98993          	addi	s3,s3,1740 # 26cc <vww_weights+0x124>
  while ((c = *format++)) {
    1d58:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1d5c:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1d60:	00a00a13          	li	s4,10
    if (c == '%') {
    1d64:	0c971063          	bne	a4,s1,1e24 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1d68:	0015c783          	lbu	a5,1(a1)
    1d6c:	00100693          	li	a3,1
    1d70:	00258a93          	addi	s5,a1,2
    1d74:	01278733          	add	a4,a5,s2
    1d78:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1d7c:	00377713          	andi	a4,a4,3
    1d80:	0cd70063          	beq	a4,a3,1e40 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1d84:	02978063          	beq	a5,s1,1da4 <neorv32_uart_vprintf+0xb0>
    1d88:	f9d78713          	addi	a4,a5,-99
    1d8c:	01500693          	li	a3,21
    1d90:	04e6ee63          	bltu	a3,a4,1dec <neorv32_uart_vprintf+0xf8>
    1d94:	00271713          	slli	a4,a4,0x2
    1d98:	01370733          	add	a4,a4,s3
    1d9c:	00072703          	lw	a4,0(a4)
    1da0:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1da4:	00042783          	lw	a5,0(s0)
    1da8:	00c79713          	slli	a4,a5,0xc
    1dac:	fe075ce3          	bgez	a4,1da4 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db0:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1db4:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1db8:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1dbc:	0005c703          	lbu	a4,0(a1)
    1dc0:	00158613          	addi	a2,a1,1
    1dc4:	fa0710e3          	bnez	a4,1d64 <neorv32_uart_vprintf+0x70>
    1dc8:	05812403          	lw	s0,88(sp)
    1dcc:	05412483          	lw	s1,84(sp)
    1dd0:	05012903          	lw	s2,80(sp)
    1dd4:	04c12983          	lw	s3,76(sp)
    1dd8:	04812a03          	lw	s4,72(sp)
    1ddc:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1de0:	05c12083          	lw	ra,92(sp)
    1de4:	06010113          	addi	sp,sp,96
    1de8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dec:	00042703          	lw	a4,0(s0)
    1df0:	00c71693          	slli	a3,a4,0xc
    1df4:	fe06dce3          	bgez	a3,1dec <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1df8:	02500713          	li	a4,37
    1dfc:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e00:	00042703          	lw	a4,0(s0)
    1e04:	00c71693          	slli	a3,a4,0xc
    1e08:	fe06dce3          	bgez	a3,1e00 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e0c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e10:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1e14:	0005c703          	lbu	a4,0(a1)
    1e18:	00158613          	addi	a2,a1,1
    1e1c:	fa0706e3          	beqz	a4,1dc8 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1e20:	f49704e3          	beq	a4,s1,1d68 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1e24:	25470263          	beq	a4,s4,2068 <__neorv32_ram_size+0x68>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e28:	00042783          	lw	a5,0(s0)
    1e2c:	00c79693          	slli	a3,a5,0xc
    1e30:	fe06dce3          	bgez	a3,1e28 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e34:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1e38:	00060593          	mv	a1,a2
    1e3c:	fd9ff06f          	j	1e14 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1e40:	02078793          	addi	a5,a5,32
      switch (c) {
    1e44:	0ff7f793          	zext.b	a5,a5
    1e48:	f3dff06f          	j	1d84 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1e4c:	00082583          	lw	a1,0(a6)
    1e50:	00480893          	addi	a7,a6,4
    1e54:	01000613          	li	a2,16
    1e58:	01c10513          	addi	a0,sp,28
    1e5c:	01112623          	sw	a7,12(sp)
    1e60:	b44ff0ef          	jal	11a4 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1e64:	01c10513          	addi	a0,sp,28
    1e68:	270000ef          	jal	20d8 <strlen>
          while (i--) { // add leading zeros
    1e6c:	00800793          	li	a5,8
    1e70:	00c12883          	lw	a7,12(sp)
    1e74:	02f50663          	beq	a0,a5,1ea0 <neorv32_uart_vprintf+0x1ac>
    1e78:	00700693          	li	a3,7
    1e7c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e80:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1e84:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e88:	00042783          	lw	a5,0(s0)
    1e8c:	00c79713          	slli	a4,a5,0xc
    1e90:	fe075ce3          	bgez	a4,1e88 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e94:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1e98:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1e9c:	fec696e3          	bne	a3,a2,1e88 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1ea0:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1ea4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1ea8:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1eac:	f60684e3          	beqz	a3,1e14 <neorv32_uart_vprintf+0x120>
    1eb0:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1eb4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1eb8:	00d00513          	li	a0,13
    if (c == '\n') {
    1ebc:	02b68663          	beq	a3,a1,1ee8 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ec0:	00042783          	lw	a5,0(s0)
    1ec4:	00c79713          	slli	a4,a5,0xc
    1ec8:	fe075ce3          	bgez	a4,1ec0 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1ecc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ed0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ed4:	fff64683          	lbu	a3,-1(a2)
    1ed8:	fe0692e3          	bnez	a3,1ebc <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1edc:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1ee0:	000a8593          	mv	a1,s5
    1ee4:	f31ff06f          	j	1e14 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ee8:	00042783          	lw	a5,0(s0)
    1eec:	00c79713          	slli	a4,a5,0xc
    1ef0:	fe075ce3          	bgez	a4,1ee8 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ef4:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef8:	fc9ff06f          	j	1ec0 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1efc:	00082583          	lw	a1,0(a6)
    1f00:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1f04:	1605ce63          	bltz	a1,2080 <__neorv32_ram_size+0x80>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1f08:	00a00613          	li	a2,10
    1f0c:	01c10513          	addi	a0,sp,28
    1f10:	01112623          	sw	a7,12(sp)
    1f14:	a90ff0ef          	jal	11a4 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1f18:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1f1c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1f20:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1f24:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1f28:	ee0686e3          	beqz	a3,1e14 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1f2c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1f30:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f34:	00d00513          	li	a0,13
    if (c == '\n') {
    1f38:	02b68263          	beq	a3,a1,1f5c <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f3c:	00042783          	lw	a5,0(s0)
    1f40:	00c79713          	slli	a4,a5,0xc
    1f44:	fe075ce3          	bgez	a4,1f3c <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1f48:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f4c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f50:	fff64683          	lbu	a3,-1(a2)
    1f54:	f80684e3          	beqz	a3,1edc <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1f58:	feb692e3          	bne	a3,a1,1f3c <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f5c:	00042783          	lw	a5,0(s0)
    1f60:	00c79713          	slli	a4,a5,0xc
    1f64:	fe075ce3          	bgez	a4,1f5c <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f68:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f6c:	fd1ff06f          	j	1f3c <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1f70:	00082683          	lw	a3,0(a6)
    1f74:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f78:	00042783          	lw	a5,0(s0)
    1f7c:	00c79713          	slli	a4,a5,0xc
    1f80:	fe075ce3          	bgez	a4,1f78 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f84:	0ff6f793          	zext.b	a5,a3
    1f88:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1f8c:	000a8593          	mv	a1,s5
          break;
    1f90:	e85ff06f          	j	1e14 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1f94:	00082583          	lw	a1,0(a6)
    1f98:	00480893          	addi	a7,a6,4
    1f9c:	00a00613          	li	a2,10
    1fa0:	01c10513          	addi	a0,sp,28
    1fa4:	01112623          	sw	a7,12(sp)
    1fa8:	9fcff0ef          	jal	11a4 <neorv32_aux_itoa>
    1fac:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1fb0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1fb4:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1fb8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1fbc:	e4068ce3          	beqz	a3,1e14 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1fc0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1fc4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fc8:	00d00513          	li	a0,13
    if (c == '\n') {
    1fcc:	02b68263          	beq	a3,a1,1ff0 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fd0:	00042783          	lw	a5,0(s0)
    1fd4:	00c79713          	slli	a4,a5,0xc
    1fd8:	fe075ce3          	bgez	a4,1fd0 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1fdc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fe0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1fe4:	fff64683          	lbu	a3,-1(a2)
    1fe8:	ee068ae3          	beqz	a3,1edc <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1fec:	feb692e3          	bne	a3,a1,1fd0 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ff0:	00042783          	lw	a5,0(s0)
    1ff4:	00c79713          	slli	a4,a5,0xc
    1ff8:	fe075ce3          	bgez	a4,1ff0 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ffc:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2000:	fd1ff06f          	j	1fd0 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2004:	00082783          	lw	a5,0(a6)
    2008:	00480513          	addi	a0,a6,4
    200c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2010:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2014:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2018:	de068ee3          	beqz	a3,1e14 <neorv32_uart_vprintf+0x120>
    201c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2020:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2024:	00d00813          	li	a6,13
    if (c == '\n') {
    2028:	02b68663          	beq	a3,a1,2054 <__neorv32_ram_size+0x54>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    202c:	00042783          	lw	a5,0(s0)
    2030:	00c79713          	slli	a4,a5,0xc
    2034:	fe075ce3          	bgez	a4,202c <__neorv32_ram_size+0x2c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2038:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    203c:	00064683          	lbu	a3,0(a2)
    2040:	00160613          	addi	a2,a2,1
    2044:	fe0692e3          	bnez	a3,2028 <__neorv32_ram_size+0x28>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2048:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    204c:	000a8593          	mv	a1,s5
    2050:	dc5ff06f          	j	1e14 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2054:	00042783          	lw	a5,0(s0)
    2058:	00c79713          	slli	a4,a5,0xc
    205c:	fe075ce3          	bgez	a4,2054 <__neorv32_ram_size+0x54>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2060:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2064:	fc9ff06f          	j	202c <__neorv32_ram_size+0x2c>
    2068:	00042783          	lw	a5,0(s0)
    206c:	00c79693          	slli	a3,a5,0xc
    2070:	fe06dce3          	bgez	a3,2068 <__neorv32_ram_size+0x68>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2074:	00d00793          	li	a5,13
    2078:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    207c:	dadff06f          	j	1e28 <neorv32_uart_vprintf+0x134>
            n = -n;
    2080:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2084:	00042783          	lw	a5,0(s0)
    2088:	00c79713          	slli	a4,a5,0xc
    208c:	fe075ce3          	bgez	a4,2084 <__neorv32_ram_size+0x84>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2090:	02d00793          	li	a5,45
    2094:	00f42223          	sw	a5,4(s0)
    2098:	e71ff06f          	j	1f08 <neorv32_uart_vprintf+0x214>

0000209c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    209c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    20a0:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    20a4:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    20a8:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    20ac:	00112e23          	sw	ra,28(sp)
    20b0:	02d12623          	sw	a3,44(sp)
    20b4:	02e12823          	sw	a4,48(sp)
    20b8:	02f12a23          	sw	a5,52(sp)
    20bc:	03012c23          	sw	a6,56(sp)
    20c0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    20c4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    20c8:	c2dff0ef          	jal	1cf4 <neorv32_uart_vprintf>
  va_end(args);
}
    20cc:	01c12083          	lw	ra,28(sp)
    20d0:	04010113          	addi	sp,sp,64
    20d4:	00008067          	ret

000020d8 <strlen>:
    20d8:	00357793          	andi	a5,a0,3
    20dc:	00050713          	mv	a4,a0
    20e0:	04079c63          	bnez	a5,2138 <strlen+0x60>
    20e4:	7f7f86b7          	lui	a3,0x7f7f8
    20e8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    20ec:	fff00593          	li	a1,-1
    20f0:	00072603          	lw	a2,0(a4)
    20f4:	00470713          	addi	a4,a4,4
    20f8:	00d677b3          	and	a5,a2,a3
    20fc:	00d787b3          	add	a5,a5,a3
    2100:	00c7e7b3          	or	a5,a5,a2
    2104:	00d7e7b3          	or	a5,a5,a3
    2108:	feb784e3          	beq	a5,a1,20f0 <strlen+0x18>
    210c:	ffc74683          	lbu	a3,-4(a4)
    2110:	40a707b3          	sub	a5,a4,a0
    2114:	04068463          	beqz	a3,215c <strlen+0x84>
    2118:	ffd74683          	lbu	a3,-3(a4)
    211c:	02068c63          	beqz	a3,2154 <strlen+0x7c>
    2120:	ffe74503          	lbu	a0,-2(a4)
    2124:	00a03533          	snez	a0,a0
    2128:	00f50533          	add	a0,a0,a5
    212c:	ffe50513          	addi	a0,a0,-2
    2130:	00008067          	ret
    2134:	fa0688e3          	beqz	a3,20e4 <strlen+0xc>
    2138:	00074783          	lbu	a5,0(a4)
    213c:	00170713          	addi	a4,a4,1
    2140:	00377693          	andi	a3,a4,3
    2144:	fe0798e3          	bnez	a5,2134 <strlen+0x5c>
    2148:	40a70733          	sub	a4,a4,a0
    214c:	fff70513          	addi	a0,a4,-1
    2150:	00008067          	ret
    2154:	ffd78513          	addi	a0,a5,-3
    2158:	00008067          	ret
    215c:	ffc78513          	addi	a0,a5,-4
    2160:	00008067          	ret
