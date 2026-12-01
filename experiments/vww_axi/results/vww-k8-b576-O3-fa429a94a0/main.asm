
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic_halt+0x150>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	80438393          	addi	t2,t2,-2044 # 2838 <__crt0_copy_data_src_begin>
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
     124:	05440413          	addi	s0,s0,84 # 2174 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	04c48493          	addi	s1,s1,76 # 2174 <__fini_array_end>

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
     184:	ff440413          	addi	s0,s0,-12 # 2174 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	fec48493          	addi	s1,s1,-20 # 2174 <__fini_array_end>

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
     268:	56830313          	addi	t1,t1,1384 # 2568 <vww_shift>
     26c:	57888893          	addi	a7,a7,1400 # 2578 <vww_multiplier>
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
     2c0:	5b8e8a13          	addi	s4,t4,1464 # 25b8 <vww_weights>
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
     914:	5b878693          	addi	a3,a5,1464 # 25b8 <vww_weights>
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
     93c:	56878e93          	addi	t4,a5,1384 # 2568 <vww_shift>
     940:	000027b7          	lui	a5,0x2
     944:	8a018893          	addi	a7,gp,-1888 # 800000a0 <corrected_bias>
     948:	57878e13          	addi	t3,a5,1400 # 2578 <vww_multiplier>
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
     b20:	04c010ef          	jal	1b6c <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     b24:	000055b7          	lui	a1,0x5
     b28:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     b2c:	00000613          	li	a2,0
     b30:	fff50537          	lui	a0,0xfff50
     b34:	0ec010ef          	jal	1c20 <neorv32_uart_setup>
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
     b8c:	2ab68693          	addi	a3,a3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     b90:	cf340413          	addi	s0,s0,-781
     b94:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     b98:	cc628293          	addi	t0,t0,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     b9c:	eedf0f13          	addi	t5,t5,-275 # 6eed <__neorv32_rom_size+0x2eed>
     ba0:	12ee8e93          	addi	t4,t4,302 # 512e <__neorv32_rom_size+0x112e>
     ba4:	adae0e13          	addi	t3,t3,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     ba8:	3c930313          	addi	t1,t1,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     bac:	c7088893          	addi	a7,a7,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     bb0:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     bb4:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     bb8:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     bbc:	0127a023          	sw	s2,0(a5)
     bc0:	0097a223          	sw	s1,4(a5)
     bc4:	0087a423          	sw	s0,8(a5)
     bc8:	02d7ac23          	sw	a3,56(a5)
     bcc:	02e7ae23          	sw	a4,60(a5)
     bd0:	0057a623          	sw	t0,12(a5)
     bd4:	01f7a823          	sw	t6,16(a5)
     bd8:	01e7aa23          	sw	t5,20(a5)
     bdc:	01d7ac23          	sw	t4,24(a5)
     be0:	01c7ae23          	sw	t3,28(a5)
     be4:	0267a023          	sw	t1,32(a5)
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
     c04:	04f12623          	sw	a5,76(sp)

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
     c20:	02d12823          	sw	a3,48(sp)
    struct timing sw = {.min = UINT32_MAX};
     c24:	02d12e23          	sw	a3,60(sp)
     c28:	00e12e23          	sw	a4,28(sp)
            state *= UINT32_C(0x7feb352d);
     c2c:	52d40413          	addi	s0,s0,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c30:	02f12023          	sw	a5,32(sp)
    struct timing axi = {.min = UINT32_MAX};
     c34:	02012c23          	sw	zero,56(sp)
    struct timing sw = {.min = UINT32_MAX};
     c38:	04012023          	sw	zero,64(sp)
    struct timing empty = {.min = UINT32_MAX};
     c3c:	02012a23          	sw	zero,52(sp)
    struct timing sw = {.min = UINT32_MAX};
     c40:	02012623          	sw	zero,44(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
    uint32_t block = 0;
     c44:	00012823          	sw	zero,16(sp)
    int8_t first_axi = 0;
     c48:	04012a23          	sw	zero,84(sp)
    int8_t first_sw = 0;
     c4c:	04012c23          	sw	zero,88(sp)
    uint32_t first_mismatch = 0;
     c50:	04012e23          	sw	zero,92(sp)
    uint32_t mismatches = 0;
     c54:	00000493          	li	s1,0
    uint32_t total_polls = 0;
     c58:	04012223          	sw	zero,68(sp)
    struct timing empty = {.min = UINT32_MAX};
     c5c:	02012223          	sw	zero,36(sp)
    struct timing axi = {.min = UINT32_MAX};
     c60:	04012423          	sw	zero,72(sp)
     c64:	00098913          	mv	s2,s3
    for (uint32_t row = 0; row < 4; ++row) {
     c68:	01012703          	lw	a4,16(sp)
     c6c:	032cc7b7          	lui	a5,0x32cc
     c70:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     c74:	02f707b3          	mul	a5,a4,a5
     c78:	01012683          	lw	a3,16(sp)
     c7c:	3c6ef737          	lui	a4,0x3c6ef
     c80:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     c84:	00269693          	slli	a3,a3,0x2
     c88:	02d12423          	sw	a3,40(sp)
int main(void) {
     c8c:	02812283          	lw	t0,40(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     c90:	00b1d6b7          	lui	a3,0xb1d
     c94:	0032ddb7          	lui	s11,0x32d
     c98:	004c3d37          	lui	s10,0x4c3
     c9c:	00e787b3          	add	a5,a5,a4
    for (uint32_t row = 0; row < 4; ++row) {
     ca0:	00cb3737          	lui	a4,0xcb3
     ca4:	06870713          	addi	a4,a4,104 # cb3068 <__neorv32_rom_size+0xcaf068>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     ca8:	0065acb7          	lui	s9,0x65a
     cac:	007f0c37          	lui	s8,0x7f0
     cb0:	00986bb7          	lui	s7,0x986
     cb4:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
     cb8:	00e12a23          	sw	a4,20(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     cbc:	c1ad8d93          	addi	s11,s11,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
     cc0:	227d0d13          	addi	s10,s10,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
     cc4:	834c8c93          	addi	s9,s9,-1996 # 659834 <__neorv32_rom_size+0x655834>
     cc8:	e41c0c13          	addi	s8,s8,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
     ccc:	44eb8b93          	addi	s7,s7,1102 # 98644e <__neorv32_rom_size+0x98244e>
     cd0:	00d12c23          	sw	a3,24(sp)
     cd4:	88018713          	addi	a4,gp,-1920 # 80000080 <input_block>
     cd8:	02012683          	lw	a3,32(sp)
     cdc:	01b788b3          	add	a7,a5,s11
     ce0:	01a78833          	add	a6,a5,s10
     ce4:	00d78333          	add	t1,a5,a3
     ce8:	01812683          	lw	a3,24(sp)
     cec:	01978533          	add	a0,a5,s9
     cf0:	018785b3          	add	a1,a5,s8
     cf4:	01778633          	add	a2,a5,s7
     cf8:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
     cfc:	0107de13          	srli	t3,a5,0x10
     d00:	01035b13          	srli	s6,t1,0x10
     d04:	0108da93          	srli	s5,a7,0x10
     d08:	01085a13          	srli	s4,a6,0x10
     d0c:	01055393          	srli	t2,a0,0x10
     d10:	0105df93          	srli	t6,a1,0x10
     d14:	01065f13          	srli	t5,a2,0x10
     d18:	0106de93          	srli	t4,a3,0x10
     d1c:	00fe4e33          	xor	t3,t3,a5
     d20:	006b4333          	xor	t1,s6,t1
     d24:	011ac8b3          	xor	a7,s5,a7
     d28:	010a4833          	xor	a6,s4,a6
     d2c:	00a3c533          	xor	a0,t2,a0
     d30:	00bfc5b3          	xor	a1,t6,a1
     d34:	00cf4633          	xor	a2,t5,a2
     d38:	00dec6b3          	xor	a3,t4,a3
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
     d3c:	40028a63          	beqz	t0,1150 <main+0x668>
            state *= UINT32_C(0x7feb352d);
     d40:	028e0f33          	mul	t5,t3,s0
     d44:	02830eb3          	mul	t4,t1,s0
            state ^= state >> 15;
     d48:	00ff5e13          	srli	t3,t5,0xf
     d4c:	01ee4e33          	xor	t3,t3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d50:	018e5e13          	srli	t3,t3,0x18
            input[row * 8U + channel] = pixel == 0U
     d54:	f80e0e13          	addi	t3,t3,-128
            state *= UINT32_C(0x7feb352d);
     d58:	02888f33          	mul	t5,a7,s0
            state ^= state >> 15;
     d5c:	00fed313          	srli	t1,t4,0xf
     d60:	01d34333          	xor	t1,t1,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d64:	01835313          	srli	t1,t1,0x18
            input[row * 8U + channel] = pixel == 0U
     d68:	f8030313          	addi	t1,t1,-128
            state *= UINT32_C(0x7feb352d);
     d6c:	02880eb3          	mul	t4,a6,s0
            state ^= state >> 15;
     d70:	00ff5893          	srli	a7,t5,0xf
     d74:	01e8c8b3          	xor	a7,a7,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d78:	0188d893          	srli	a7,a7,0x18
            input[row * 8U + channel] = pixel == 0U
     d7c:	f8088893          	addi	a7,a7,-128
            state *= UINT32_C(0x7feb352d);
     d80:	02850f33          	mul	t5,a0,s0
            state ^= state >> 15;
     d84:	00fed813          	srli	a6,t4,0xf
     d88:	01d84833          	xor	a6,a6,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     d8c:	01885813          	srli	a6,a6,0x18
            input[row * 8U + channel] = pixel == 0U
     d90:	f8080813          	addi	a6,a6,-128
            state *= UINT32_C(0x7feb352d);
     d94:	02858eb3          	mul	t4,a1,s0
            state ^= state >> 15;
     d98:	00ff5513          	srli	a0,t5,0xf
     d9c:	01e54533          	xor	a0,a0,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     da0:	01855513          	srli	a0,a0,0x18
            input[row * 8U + channel] = pixel == 0U
     da4:	f8050513          	addi	a0,a0,-128
            state *= UINT32_C(0x7feb352d);
     da8:	02860f33          	mul	t5,a2,s0
            state ^= state >> 15;
     dac:	00fed593          	srli	a1,t4,0xf
     db0:	01d5c5b3          	xor	a1,a1,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     db4:	0185d593          	srli	a1,a1,0x18
            input[row * 8U + channel] = pixel == 0U
     db8:	f8058593          	addi	a1,a1,-128
            state *= UINT32_C(0x7feb352d);
     dbc:	02868eb3          	mul	t4,a3,s0
            state ^= state >> 15;
     dc0:	00ff5613          	srli	a2,t5,0xf
     dc4:	01e64633          	xor	a2,a2,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dc8:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
     dcc:	f8060613          	addi	a2,a2,-128
            state ^= state >> 15;
     dd0:	00fed693          	srli	a3,t4,0xf
     dd4:	01d6c6b3          	xor	a3,a3,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
     dd8:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
     ddc:	f8068693          	addi	a3,a3,-128
     de0:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     de4:	01412683          	lw	a3,20(sp)
            input[row * 8U + channel] = pixel == 0U
     de8:	01c70023          	sb	t3,0(a4)
     dec:	006700a3          	sb	t1,1(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     df0:	00d787b3          	add	a5,a5,a3
     df4:	01c12683          	lw	a3,28(sp)
            input[row * 8U + channel] = pixel == 0U
     df8:	01170123          	sb	a7,2(a4)
     dfc:	010701a3          	sb	a6,3(a4)
     e00:	00a70223          	sb	a0,4(a4)
     e04:	00b702a3          	sb	a1,5(a4)
     e08:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
     e0c:	00870713          	addi	a4,a4,8
     e10:	00128293          	addi	t0,t0,1
     e14:	ecd712e3          	bne	a4,a3,cd8 <main+0x1f0>
    const uint64_t value = neorv32_cpu_get_cycle();
     e18:	448000ef          	jal	1260 <neorv32_cpu_get_cycle>
     e1c:	00050b13          	mv	s6,a0
     e20:	00b12a23          	sw	a1,20(sp)
     e24:	43c000ef          	jal	1260 <neorv32_cpu_get_cycle>
     e28:	00050a93          	mv	s5,a0
     e2c:	00b12c23          	sw	a1,24(sp)
     e30:	430000ef          	jal	1260 <neorv32_cpu_get_cycle>
     e34:	00050b93          	mv	s7,a0
     e38:	00058d93          	mv	s11,a1

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
     e3c:	a81ff0ef          	jal	8bc <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
     e40:	420000ef          	jal	1260 <neorv32_cpu_get_cycle>
     e44:	00050c93          	mv	s9,a0
     e48:	04b12823          	sw	a1,80(sp)
     e4c:	414000ef          	jal	1260 <neorv32_cpu_get_cycle>
     e50:	00050c13          	mv	s8,a0
     e54:	00058d13          	mv	s10,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
     e58:	b68ff0ef          	jal	1c0 <layer_axi.constprop.0>
     e5c:	00050a13          	mv	s4,a0
    const uint64_t value = neorv32_cpu_get_cycle();
     e60:	400000ef          	jal	1260 <neorv32_cpu_get_cycle>
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
            break;
        }
#endif
        if (polls == 0U) {
     e64:	320a0863          	beqz	s4,1194 <main+0x6ac>
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e68:	05012783          	lw	a5,80(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e6c:	41a586b3          	sub	a3,a1,s10
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e70:	01812703          	lw	a4,24(sp)
     e74:	01412583          	lw	a1,20(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e78:	417c8bb3          	sub	s7,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e7c:	41850c33          	sub	s8,a0,s8
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e80:	017cb833          	sltu	a6,s9,s7
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e84:	01853533          	sltu	a0,a0,s8
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e88:	416a8b33          	sub	s6,s5,s6
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e8c:	41b787b3          	sub	a5,a5,s11
        const uint64_t empty_cycles = read_cycles() - empty_start;
     e90:	016ab633          	sltu	a2,s5,s6
     e94:	40b70733          	sub	a4,a4,a1
        const uint64_t sw_cycles = read_cycles() - sw_start;
     e98:	410787b3          	sub	a5,a5,a6
        const uint64_t axi_cycles = read_cycles() - axi_start;
     e9c:	40a686b3          	sub	a3,a3,a0
        const uint64_t empty_cycles = read_cycles() - empty_start;
     ea0:	40c70733          	sub	a4,a4,a2
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
     ea4:	000b8593          	mv	a1,s7
     ea8:	00078613          	mv	a2,a5
     eac:	2cf6e663          	bltu	a3,a5,1178 <main+0x690>
     eb0:	2cd78263          	beq	a5,a3,1174 <main+0x68c>
     eb4:	24c77663          	bgeu	a4,a2,1100 <main+0x618>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     eb8:	00eb6633          	or	a2,s6,a4
     ebc:	24060663          	beqz	a2,1108 <main+0x620>
     ec0:	02412603          	lw	a2,36(sp)
     ec4:	fff64613          	not	a2,a2
     ec8:	24071063          	bnez	a4,1108 <main+0x620>
     ecc:	23666e63          	bltu	a2,s6,1108 <main+0x620>
    timing->total += cycles;
     ed0:	02412703          	lw	a4,36(sp)
     ed4:	01670733          	add	a4,a4,s6
     ed8:	02e12223          	sw	a4,36(sp)
    if (cycles < timing->min) {
     edc:	03012703          	lw	a4,48(sp)
     ee0:	00eb7463          	bgeu	s6,a4,ee8 <main+0x400>
     ee4:	03612823          	sw	s6,48(sp)
    if (cycles > timing->max) {
     ee8:	03412703          	lw	a4,52(sp)
     eec:	01677463          	bgeu	a4,s6,ef4 <main+0x40c>
     ef0:	03612a23          	sw	s6,52(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     ef4:	00fbe733          	or	a4,s7,a5
     ef8:	20070863          	beqz	a4,1108 <main+0x620>
     efc:	02c12703          	lw	a4,44(sp)
     f00:	fff74713          	not	a4,a4
     f04:	20079263          	bnez	a5,1108 <main+0x620>
     f08:	21776063          	bltu	a4,s7,1108 <main+0x620>
    timing->total += cycles;
     f0c:	02c12783          	lw	a5,44(sp)
     f10:	017787b3          	add	a5,a5,s7
     f14:	02f12623          	sw	a5,44(sp)
    if (cycles < timing->min) {
     f18:	03c12783          	lw	a5,60(sp)
     f1c:	00fbf463          	bgeu	s7,a5,f24 <main+0x43c>
     f20:	03712e23          	sw	s7,60(sp)
    if (cycles > timing->max) {
     f24:	04012783          	lw	a5,64(sp)
     f28:	0177f463          	bgeu	a5,s7,f30 <main+0x448>
     f2c:	05712023          	sw	s7,64(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
     f30:	00dc67b3          	or	a5,s8,a3
     f34:	1c078a63          	beqz	a5,1108 <main+0x620>
     f38:	03812783          	lw	a5,56(sp)
     f3c:	fff7c793          	not	a5,a5
     f40:	1c069463          	bnez	a3,1108 <main+0x620>
     f44:	1d87e263          	bltu	a5,s8,1108 <main+0x620>
    timing->total += cycles;
     f48:	03812783          	lw	a5,56(sp)
     f4c:	018787b3          	add	a5,a5,s8
     f50:	02f12c23          	sw	a5,56(sp)
    if (cycles < timing->min) {
     f54:	04c12783          	lw	a5,76(sp)
     f58:	22fc6a63          	bltu	s8,a5,118c <main+0x6a4>
    if (cycles > timing->max) {
     f5c:	04812783          	lw	a5,72(sp)
     f60:	2387e263          	bltu	a5,s8,1184 <main+0x69c>
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
     f64:	04412783          	lw	a5,68(sp)
     f68:	01012703          	lw	a4,16(sp)
     f6c:	05412303          	lw	t1,84(sp)
     f70:	014787b3          	add	a5,a5,s4
     f74:	04f12223          	sw	a5,68(sp)
        for (uint32_t i = 0; i < active_outputs; ++i) {
     f78:	05812e03          	lw	t3,88(sp)
     f7c:	800007b7          	lui	a5,0x80000
     f80:	05c12e83          	lw	t4,92(sp)
     f84:	04078793          	addi	a5,a5,64 # 80000040 <output_sw>
     f88:	00671893          	slli	a7,a4,0x6
     f8c:	800005b7          	lui	a1,0x80000
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     f90:	01000537          	lui	a0,0x1000
     f94:	04078813          	addi	a6,a5,64
     f98:	40f888b3          	sub	a7,a7,a5
     f9c:	00058593          	mv	a1,a1
     fa0:	19350513          	addi	a0,a0,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
     fa4:	00078703          	lb	a4,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
     fa8:	00058683          	lb	a3,0(a1) # 80000000 <output_axi>
        for (uint32_t i = 0; i < active_outputs; ++i) {
     fac:	00158593          	addi	a1,a1,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
     fb0:	0ff77613          	zext.b	a2,a4
     fb4:	01264933          	xor	s2,a2,s2
     fb8:	0ff6f613          	zext.b	a2,a3
     fbc:	013649b3          	xor	s3,a2,s3
     fc0:	02a90933          	mul	s2,s2,a0
     fc4:	02a989b3          	mul	s3,s3,a0
#ifdef VWW_CFU
            cfu_hash = hash_byte(cfu_hash, output_cfu[i]);
            cfu_mismatches += output_sw[i] != output_cfu[i];
#endif
            if (output_sw[i] != output_axi[i]) {
     fc8:	00e68c63          	beq	a3,a4,fe0 <main+0x4f8>
                if (mismatches == 0U) {
     fcc:	00049863          	bnez	s1,fdc <main+0x4f4>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
     fd0:	00068313          	mv	t1,a3
                    first_sw = output_sw[i];
     fd4:	00070e13          	mv	t3,a4
                    first_mismatch = block * active_outputs + i;
     fd8:	00f88eb3          	add	t4,a7,a5
                }
                ++mismatches;
     fdc:	00148493          	addi	s1,s1,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
     fe0:	00178793          	addi	a5,a5,1
     fe4:	fcf810e3          	bne	a6,a5,fa4 <main+0x4bc>
    for (; block < VWW_BLOCKS; ++block) {
     fe8:	01012783          	lw	a5,16(sp)
     fec:	04612a23          	sw	t1,84(sp)
     ff0:	05c12c23          	sw	t3,88(sp)
     ff4:	00178793          	addi	a5,a5,1
     ff8:	00f12823          	sw	a5,16(sp)
     ffc:	01012703          	lw	a4,16(sp)
    1000:	05d12e23          	sw	t4,92(sp)
    1004:	24000793          	li	a5,576
    1008:	c6f710e3          	bne	a4,a5,c68 <main+0x180>
    100c:	000017b7          	lui	a5,0x1
    1010:	90078793          	addi	a5,a5,-1792 # 900 <layer_sw.constprop.0+0x44>
    1014:	00090813          	mv	a6,s2
    1018:	02f12423          	sw	a5,40(sp)
            }
        }
    }

    if (mismatches != 0U) {
    101c:	10049663          	bnez	s1,1128 <main+0x640>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1020:	04412783          	lw	a5,68(sp)
    1024:	01012403          	lw	s0,16(sp)
    1028:	01012683          	lw	a3,16(sp)
    102c:	02812883          	lw	a7,40(sp)
    1030:	00f12423          	sw	a5,8(sp)
    1034:	01012023          	sw	a6,0(sp)
    1038:	02c12783          	lw	a5,44(sp)
    103c:	03812803          	lw	a6,56(sp)
    1040:	000025b7          	lui	a1,0x2
    1044:	01312223          	sw	s3,4(sp)
    1048:	00048713          	mv	a4,s1
    104c:	00040613          	mv	a2,s0
    1050:	1c858593          	addi	a1,a1,456 # 21c8 <__fini_array_end+0x54>
    1054:	00669693          	slli	a3,a3,0x6
    1058:	fff50537          	lui	a0,0xfff50
    105c:	050010ef          	jal	20ac <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    1060:	04812783          	lw	a5,72(sp)
    1064:	04c12703          	lw	a4,76(sp)
    1068:	04012683          	lw	a3,64(sp)
    106c:	03c12603          	lw	a2,60(sp)
    1070:	000025b7          	lui	a1,0x2
    1074:	1f058593          	addi	a1,a1,496 # 21f0 <__fini_array_end+0x7c>
    1078:	fff50537          	lui	a0,0xfff50
    107c:	030010ef          	jal	20ac <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    1080:	03412703          	lw	a4,52(sp)
    1084:	03012683          	lw	a3,48(sp)
    1088:	02412603          	lw	a2,36(sp)
    108c:	000025b7          	lui	a1,0x2
    1090:	20c58593          	addi	a1,a1,524 # 220c <__fini_array_end+0x98>
    1094:	fff50537          	lui	a0,0xfff50
    1098:	014010ef          	jal	20ac <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_CFU_RESULT,%u,%u,%u,%u,%u,%u,%u\n",
                         cfu.total, cfu_setup, cfu.min, cfu.max, cfu_hash,
                         cfu_mismatches, cfu_vectors);
    mismatches += cfu_mismatches;
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
    109c:	000025b7          	lui	a1,0x2
    10a0:	22058593          	addi	a1,a1,544 # 2220 <__fini_array_end+0xac>
    10a4:	fff50537          	lui	a0,0xfff50
    10a8:	411000ef          	jal	1cb8 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    10ac:	80000537          	lui	a0,0x80000
    10b0:	1c4000ef          	jal	1274 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
}
    10b4:	09c12083          	lw	ra,156(sp)
    return block != VWW_BLOCKS || mismatches != 0U;
    10b8:	dc040513          	addi	a0,s0,-576
}
    10bc:	09812403          	lw	s0,152(sp)
    return block != VWW_BLOCKS || mismatches != 0U;
    10c0:	009034b3          	snez	s1,s1
    10c4:	00a03533          	snez	a0,a0
}
    10c8:	09012903          	lw	s2,144(sp)
    10cc:	08c12983          	lw	s3,140(sp)
    10d0:	08812a03          	lw	s4,136(sp)
    10d4:	08412a83          	lw	s5,132(sp)
    10d8:	08012b03          	lw	s6,128(sp)
    10dc:	07c12b83          	lw	s7,124(sp)
    10e0:	07812c03          	lw	s8,120(sp)
    10e4:	07412c83          	lw	s9,116(sp)
    10e8:	07012d03          	lw	s10,112(sp)
    10ec:	06c12d83          	lw	s11,108(sp)
    10f0:	00956533          	or	a0,a0,s1
    10f4:	09412483          	lw	s1,148(sp)
    10f8:	0a010113          	addi	sp,sp,160
    10fc:	00008067          	ret
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1100:	00e61463          	bne	a2,a4,1108 <main+0x620>
    1104:	dabb6ae3          	bltu	s6,a1,eb8 <main+0x3d0>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    1108:	01012603          	lw	a2,16(sp)
    110c:	000025b7          	lui	a1,0x2
    1110:	18c58593          	addi	a1,a1,396 # 218c <__fini_array_end+0x18>
    1114:	fff50537          	lui	a0,0xfff50
    1118:	01212a23          	sw	s2,20(sp)
    111c:	791000ef          	jal	20ac <neorv32_uart_printf>
            break;
    1120:	01412803          	lw	a6,20(sp)
    if (mismatches != 0U) {
    1124:	ee048ee3          	beqz	s1,1020 <main+0x538>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    1128:	05412703          	lw	a4,84(sp)
    112c:	05812683          	lw	a3,88(sp)
    1130:	05c12603          	lw	a2,92(sp)
    1134:	000025b7          	lui	a1,0x2
    1138:	1a858593          	addi	a1,a1,424 # 21a8 <__fini_array_end+0x34>
    113c:	fff50537          	lui	a0,0xfff50
    1140:	01012a23          	sw	a6,20(sp)
    1144:	769000ef          	jal	20ac <neorv32_uart_printf>
    1148:	01412803          	lw	a6,20(sp)
    114c:	ed5ff06f          	j	1020 <main+0x538>
            input[row * 8U + channel] = pixel == 0U
    1150:	f8000e13          	li	t3,-128
    1154:	000e0313          	mv	t1,t3
    1158:	000e0893          	mv	a7,t3
    115c:	000e0813          	mv	a6,t3
    1160:	000e0513          	mv	a0,t3
    1164:	000e0593          	mv	a1,t3
    1168:	000e0613          	mv	a2,t3
    116c:	000e0693          	mv	a3,t3
    1170:	c71ff06f          	j	de0 <main+0x2f8>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1174:	d57c70e3          	bgeu	s8,s7,eb4 <main+0x3cc>
    1178:	000c0593          	mv	a1,s8
    117c:	00068613          	mv	a2,a3
    1180:	d35ff06f          	j	eb4 <main+0x3cc>
    if (cycles > timing->max) {
    1184:	05812423          	sw	s8,72(sp)
    1188:	dddff06f          	j	f64 <main+0x47c>
    if (cycles < timing->min) {
    118c:	05812623          	sw	s8,76(sp)
    1190:	dcdff06f          	j	f5c <main+0x474>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1194:	01012603          	lw	a2,16(sp)
    1198:	000025b7          	lui	a1,0x2
    119c:	17458593          	addi	a1,a1,372 # 2174 <__fini_array_end>
    11a0:	fff50537          	lui	a0,0xfff50
    11a4:	01212a23          	sw	s2,20(sp)
    11a8:	705000ef          	jal	20ac <neorv32_uart_printf>
            break;
    11ac:	01412803          	lw	a6,20(sp)
    11b0:	e6dff06f          	j	101c <main+0x534>

000011b4 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    11b4:	000027b7          	lui	a5,0x2
    11b8:	23078793          	addi	a5,a5,560 # 2230 <__fini_array_end+0xbc>
    11bc:	0047a683          	lw	a3,4(a5)
    11c0:	0087a703          	lw	a4,8(a5)
    11c4:	0007a803          	lw	a6,0(a5)
    11c8:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    11cc:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    11d0:	00d12823          	sw	a3,16(sp)
    11d4:	00e12a23          	sw	a4,20(sp)
    11d8:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    11dc:	00012e23          	sw	zero,28(sp)
    11e0:	02012023          	sw	zero,32(sp)
    11e4:	02012223          	sw	zero,36(sp)
    11e8:	02012423          	sw	zero,40(sp)
    11ec:	02012623          	sw	zero,44(sp)
    11f0:	02012823          	sw	zero,48(sp)
    11f4:	02012a23          	sw	zero,52(sp)
    11f8:	02012c23          	sw	zero,56(sp)
    11fc:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1200:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    1204:	ffe60693          	addi	a3,a2,-2
    1208:	00e00793          	li	a5,14
    120c:	03f10713          	addi	a4,sp,63
    1210:	04d7e263          	bltu	a5,a3,1254 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    1214:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    1218:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    121c:	00058693          	mv	a3,a1
    num /= base;
    1220:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    1224:	00f107b3          	add	a5,sp,a5
    1228:	00c7c783          	lbu	a5,12(a5)
    122c:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    1230:	fec6f2e3          	bgeu	a3,a2,1214 <neorv32_aux_itoa+0x60>
    1234:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    1238:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    123c:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    1240:	00070663          	beqz	a4,124c <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    1244:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    1248:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    124c:	04010713          	addi	a4,sp,64
    1250:	fef714e3          	bne	a4,a5,1238 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1254:	00050023          	sb	zero,0(a0)
}
    1258:	04010113          	addi	sp,sp,64
    125c:	00008067          	ret

00001260 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1260:	c80027f3          	rdcycleh	a5
    1264:	c0002573          	rdcycle	a0
    1268:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    126c:	fef59ae3          	bne	a1,a5,1260 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    1270:	00008067          	ret

00001274 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1274:	fffc07b7          	lui	a5,0xfffc0
    1278:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    127c:	00008067          	ret

00001280 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1280:	34011073          	csrw	mscratch,sp
    1284:	f8010113          	addi	sp,sp,-128
    1288:	00112223          	sw	ra,4(sp)
    128c:	340110f3          	csrrw	ra,mscratch,sp
    1290:	00112423          	sw	ra,8(sp)
    1294:	00312623          	sw	gp,12(sp)
    1298:	00412823          	sw	tp,16(sp)
    129c:	00512a23          	sw	t0,20(sp)
    12a0:	00612c23          	sw	t1,24(sp)
    12a4:	00712e23          	sw	t2,28(sp)
    12a8:	02812023          	sw	s0,32(sp)
    12ac:	02912223          	sw	s1,36(sp)
    12b0:	02a12423          	sw	a0,40(sp)
    12b4:	02b12623          	sw	a1,44(sp)
    12b8:	02c12823          	sw	a2,48(sp)
    12bc:	02d12a23          	sw	a3,52(sp)
    12c0:	02e12c23          	sw	a4,56(sp)
    12c4:	02f12e23          	sw	a5,60(sp)
    12c8:	05012023          	sw	a6,64(sp)
    12cc:	05112223          	sw	a7,68(sp)
    12d0:	05212423          	sw	s2,72(sp)
    12d4:	05312623          	sw	s3,76(sp)
    12d8:	05412823          	sw	s4,80(sp)
    12dc:	05512a23          	sw	s5,84(sp)
    12e0:	05612c23          	sw	s6,88(sp)
    12e4:	05712e23          	sw	s7,92(sp)
    12e8:	07812023          	sw	s8,96(sp)
    12ec:	07912223          	sw	s9,100(sp)
    12f0:	07a12423          	sw	s10,104(sp)
    12f4:	07b12623          	sw	s11,108(sp)
    12f8:	07c12823          	sw	t3,112(sp)
    12fc:	07d12a23          	sw	t4,116(sp)
    1300:	07e12c23          	sw	t5,120(sp)
    1304:	07f12e23          	sw	t6,124(sp)
    1308:	34202573          	csrr	a0,mcause
    130c:	01855593          	srli	a1,a0,0x18
    1310:	01f57613          	andi	a2,a0,31
    1314:	00261613          	slli	a2,a2,0x2
    1318:	00b60633          	add	a2,a2,a1
    131c:	7ffff517          	auipc	a0,0x7ffff
    1320:	dc450513          	addi	a0,a0,-572 # 800000e0 <__neorv32_rte_vector_lut>
    1324:	00a60633          	add	a2,a2,a0
    1328:	00062603          	lw	a2,0(a2)
    132c:	000600e7          	jalr	a2
    1330:	34202573          	csrr	a0,mcause
    1334:	00054c63          	bltz	a0,134c <__neorv32_rte_core+0xcc>
    1338:	00100593          	li	a1,1
    133c:	00b50863          	beq	a0,a1,134c <__neorv32_rte_core+0xcc>
    1340:	341025f3          	csrr	a1,mepc
    1344:	00458513          	addi	a0,a1,4
    1348:	34151073          	csrw	mepc,a0
    134c:	00412083          	lw	ra,4(sp)
    1350:	00c12183          	lw	gp,12(sp)
    1354:	01012203          	lw	tp,16(sp)
    1358:	01412283          	lw	t0,20(sp)
    135c:	01812303          	lw	t1,24(sp)
    1360:	01c12383          	lw	t2,28(sp)
    1364:	02012403          	lw	s0,32(sp)
    1368:	02412483          	lw	s1,36(sp)
    136c:	02812503          	lw	a0,40(sp)
    1370:	02c12583          	lw	a1,44(sp)
    1374:	03012603          	lw	a2,48(sp)
    1378:	03412683          	lw	a3,52(sp)
    137c:	03812703          	lw	a4,56(sp)
    1380:	03c12783          	lw	a5,60(sp)
    1384:	04012803          	lw	a6,64(sp)
    1388:	04412883          	lw	a7,68(sp)
    138c:	04812903          	lw	s2,72(sp)
    1390:	04c12983          	lw	s3,76(sp)
    1394:	05012a03          	lw	s4,80(sp)
    1398:	05412a83          	lw	s5,84(sp)
    139c:	05812b03          	lw	s6,88(sp)
    13a0:	05c12b83          	lw	s7,92(sp)
    13a4:	06012c03          	lw	s8,96(sp)
    13a8:	06412c83          	lw	s9,100(sp)
    13ac:	06812d03          	lw	s10,104(sp)
    13b0:	06c12d83          	lw	s11,108(sp)
    13b4:	07012e03          	lw	t3,112(sp)
    13b8:	07412e83          	lw	t4,116(sp)
    13bc:	07812f03          	lw	t5,120(sp)
    13c0:	07c12f83          	lw	t6,124(sp)
    13c4:	00812103          	lw	sp,8(sp)
    13c8:	30200073          	mret

000013cc <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    13cc:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13d0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    13d4:	02112e23          	sw	ra,60(sp)
    13d8:	02812c23          	sw	s0,56(sp)
    13dc:	02912a23          	sw	s1,52(sp)
    13e0:	03212823          	sw	s2,48(sp)
    13e4:	03312623          	sw	s3,44(sp)
    13e8:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13ec:	7f0000ef          	jal	1bdc <neorv32_uart_available>
    13f0:	0c051463          	bnez	a0,14b8 <__neorv32_rte_panic+0xec>
    13f4:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    13f8:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    13fc:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1400:	08078e63          	beqz	a5,149c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1404:	7d8000ef          	jal	1bdc <neorv32_uart_available>
    1408:	0c051263          	bnez	a0,14cc <__neorv32_rte_panic+0x100>
    140c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1410:	00b7d713          	srli	a4,a5,0xb
    1414:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1418:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    141c:	04070263          	beqz	a4,1460 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1420:	7bc000ef          	jal	1bdc <neorv32_uart_available>
    1424:	0a051e63          	bnez	a0,14e0 <__neorv32_rte_panic+0x114>
    1428:	34202973          	csrr	s2,mcause
  switch (cause) {
    142c:	00b00793          	li	a5,11
    1430:	0527fa63          	bgeu	a5,s2,1484 <__neorv32_rte_panic+0xb8>
    1434:	800007b7          	lui	a5,0x80000
    1438:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    143c:	00f907b3          	add	a5,s2,a5
    1440:	01c00713          	li	a4,28
    1444:	0af76863          	bltu	a4,a5,14f4 <__neorv32_rte_panic+0x128>
    1448:	00002737          	lui	a4,0x2
    144c:	00279793          	slli	a5,a5,0x2
    1450:	63870713          	addi	a4,a4,1592 # 2638 <vww_weights+0x80>
    1454:	00e787b3          	add	a5,a5,a4
    1458:	0007a783          	lw	a5,0(a5)
    145c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1460:	77c000ef          	jal	1bdc <neorv32_uart_available>
    1464:	fc0502e3          	beqz	a0,1428 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1468:	000025b7          	lui	a1,0x2
    146c:	27458593          	addi	a1,a1,628 # 2274 <__fini_array_end+0x100>
    1470:	fff50537          	lui	a0,0xfff50
    1474:	045000ef          	jal	1cb8 <neorv32_uart_puts>
    1478:	34202973          	csrr	s2,mcause
  switch (cause) {
    147c:	00b00793          	li	a5,11
    1480:	fb27eae3          	bltu	a5,s2,1434 <__neorv32_rte_panic+0x68>
    1484:	00002737          	lui	a4,0x2
    1488:	6ac70713          	addi	a4,a4,1708 # 26ac <vww_weights+0xf4>
    148c:	00291793          	slli	a5,s2,0x2
    1490:	00e787b3          	add	a5,a5,a4
    1494:	0007a783          	lw	a5,0(a5)
    1498:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    149c:	740000ef          	jal	1bdc <neorv32_uart_available>
    14a0:	f60506e3          	beqz	a0,140c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    14a4:	000025b7          	lui	a1,0x2
    14a8:	26858593          	addi	a1,a1,616 # 2268 <__fini_array_end+0xf4>
    14ac:	fff50537          	lui	a0,0xfff50
    14b0:	009000ef          	jal	1cb8 <neorv32_uart_puts>
    14b4:	f59ff06f          	j	140c <__neorv32_rte_panic+0x40>
    14b8:	000025b7          	lui	a1,0x2
    14bc:	24458593          	addi	a1,a1,580 # 2244 <__fini_array_end+0xd0>
    14c0:	fff50537          	lui	a0,0xfff50
    14c4:	7f4000ef          	jal	1cb8 <neorv32_uart_puts>
    14c8:	f2dff06f          	j	13f4 <__neorv32_rte_panic+0x28>
    14cc:	000025b7          	lui	a1,0x2
    14d0:	26058593          	addi	a1,a1,608 # 2260 <__fini_array_end+0xec>
    14d4:	fff50537          	lui	a0,0xfff50
    14d8:	7e0000ef          	jal	1cb8 <neorv32_uart_puts>
    14dc:	f31ff06f          	j	140c <__neorv32_rte_panic+0x40>
    14e0:	000025b7          	lui	a1,0x2
    14e4:	27058593          	addi	a1,a1,624 # 2270 <__fini_array_end+0xfc>
    14e8:	fff50537          	lui	a0,0xfff50
    14ec:	7cc000ef          	jal	1cb8 <neorv32_uart_puts>
    14f0:	f39ff06f          	j	1428 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    14f4:	fff50537          	lui	a0,0xfff50
    14f8:	6e4000ef          	jal	1bdc <neorv32_uart_available>
    14fc:	62051a63          	bnez	a0,1b30 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    1500:	00002437          	lui	s0,0x2
    1504:	55440413          	addi	s0,s0,1364 # 2554 <__fini_array_end+0x3e0>
    1508:	00042583          	lw	a1,0(s0)
    150c:	00442603          	lw	a2,4(s0)
    1510:	00842683          	lw	a3,8(s0)
    1514:	00c42703          	lw	a4,12(s0)
    1518:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    151c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1520:	00b12623          	sw	a1,12(sp)
    1524:	00c12823          	sw	a2,16(sp)
    1528:	00d12a23          	sw	a3,20(sp)
    152c:	00e12c23          	sw	a4,24(sp)
    1530:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1534:	6a8000ef          	jal	1bdc <neorv32_uart_available>
    1538:	50051a63          	bnez	a0,1a4c <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    153c:	00100993          	li	s3,1
    1540:	0480006f          	j	1588 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1544:	fff50537          	lui	a0,0xfff50
    1548:	00002437          	lui	s0,0x2
    154c:	690000ef          	jal	1bdc <neorv32_uart_available>
    1550:	55440413          	addi	s0,s0,1364 # 2554 <__fini_array_end+0x3e0>
    1554:	fe0504e3          	beqz	a0,153c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1558:	000025b7          	lui	a1,0x2
    155c:	2a858593          	addi	a1,a1,680 # 22a8 <__fini_array_end+0x134>
    1560:	fff50537          	lui	a0,0xfff50
    1564:	754000ef          	jal	1cb8 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1568:	00100993          	li	s3,1
    156c:	01c0006f          	j	1588 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1570:	fff50537          	lui	a0,0xfff50
    1574:	668000ef          	jal	1bdc <neorv32_uart_available>
    1578:	5e051063          	bnez	a0,1b58 <__neorv32_rte_panic_halt+0x4a8>
    157c:	00002437          	lui	s0,0x2
    1580:	55440413          	addi	s0,s0,1364 # 2554 <__fini_array_end+0x3e0>
  uint32_t fatal = 0;
    1584:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1588:	fff50537          	lui	a0,0xfff50
    158c:	650000ef          	jal	1bdc <neorv32_uart_available>
    1590:	56051263          	bnez	a0,1af4 <__neorv32_rte_panic_halt+0x444>
    1594:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1598:	00042583          	lw	a1,0(s0)
    159c:	00442603          	lw	a2,4(s0)
    15a0:	00842683          	lw	a3,8(s0)
    15a4:	00c42703          	lw	a4,12(s0)
    15a8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15ac:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15b0:	00b12623          	sw	a1,12(sp)
    15b4:	00c12823          	sw	a2,16(sp)
    15b8:	00d12a23          	sw	a3,20(sp)
    15bc:	00e12c23          	sw	a4,24(sp)
    15c0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15c4:	618000ef          	jal	1bdc <neorv32_uart_available>
    15c8:	4e051063          	bnez	a0,1aa8 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15cc:	fff50537          	lui	a0,0xfff50
    15d0:	60c000ef          	jal	1bdc <neorv32_uart_available>
    15d4:	4c051063          	bnez	a0,1a94 <__neorv32_rte_panic_halt+0x3e4>
    15d8:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    15dc:	00042583          	lw	a1,0(s0)
    15e0:	00442603          	lw	a2,4(s0)
    15e4:	00842683          	lw	a3,8(s0)
    15e8:	00c42703          	lw	a4,12(s0)
    15ec:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    15f0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    15f4:	00b12623          	sw	a1,12(sp)
    15f8:	00c12823          	sw	a2,16(sp)
    15fc:	00d12a23          	sw	a3,20(sp)
    1600:	00e12c23          	sw	a4,24(sp)
    1604:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1608:	5d4000ef          	jal	1bdc <neorv32_uart_available>
    160c:	02051c63          	bnez	a0,1644 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1610:	06094c63          	bltz	s2,1688 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1614:	08099863          	bnez	s3,16a4 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1618:	fff50537          	lui	a0,0xfff50
    161c:	5c0000ef          	jal	1bdc <neorv32_uart_available>
    1620:	0a051263          	bnez	a0,16c4 <__neorv32_rte_panic_halt+0x14>
}
    1624:	03c12083          	lw	ra,60(sp)
    1628:	03812403          	lw	s0,56(sp)
    162c:	03412483          	lw	s1,52(sp)
    1630:	03012903          	lw	s2,48(sp)
    1634:	02c12983          	lw	s3,44(sp)
    1638:	02812a03          	lw	s4,40(sp)
    163c:	04010113          	addi	sp,sp,64
    1640:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1644:	03000593          	li	a1,48
    1648:	fff50537          	lui	a0,0xfff50
    164c:	658000ef          	jal	1ca4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1650:	07800593          	li	a1,120
    1654:	fff50537          	lui	a0,0xfff50
    1658:	64c000ef          	jal	1ca4 <neorv32_uart_putc>
    165c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1660:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1664:	0084d7b3          	srl	a5,s1,s0
    1668:	00f7f793          	andi	a5,a5,15
    166c:	00f107b3          	add	a5,sp,a5
    1670:	00c7c583          	lbu	a1,12(a5)
    1674:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1678:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    167c:	628000ef          	jal	1ca4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1680:	ff4412e3          	bne	s0,s4,1664 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1684:	f80958e3          	bgez	s2,1614 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1688:	fff50537          	lui	a0,0xfff50
    168c:	550000ef          	jal	1bdc <neorv32_uart_available>
    1690:	48051663          	bnez	a0,1b1c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1694:	00100793          	li	a5,1
    1698:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    169c:	3047b073          	csrc	mie,a5
  if (fatal) {
    16a0:	f6098ce3          	beqz	s3,1618 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16a4:	fff50537          	lui	a0,0xfff50
    16a8:	534000ef          	jal	1bdc <neorv32_uart_available>
    16ac:	44051e63          	bnez	a0,1b08 <__neorv32_rte_panic_halt+0x458>

000016b0 <__neorv32_rte_panic_halt>:
    asm volatile (
    16b0:	10500073          	wfi
    16b4:	ffdff06f          	j	16b0 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16b8:	fff50537          	lui	a0,0xfff50
    16bc:	520000ef          	jal	1bdc <neorv32_uart_available>
    16c0:	f60502e3          	beqz	a0,1624 <__neorv32_rte_panic+0x258>
}
    16c4:	03812403          	lw	s0,56(sp)
    16c8:	03c12083          	lw	ra,60(sp)
    16cc:	03412483          	lw	s1,52(sp)
    16d0:	03012903          	lw	s2,48(sp)
    16d4:	02c12983          	lw	s3,44(sp)
    16d8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    16dc:	000025b7          	lui	a1,0x2
    16e0:	53858593          	addi	a1,a1,1336 # 2538 <__fini_array_end+0x3c4>
    16e4:	fff50537          	lui	a0,0xfff50
}
    16e8:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    16ec:	5cc0006f          	j	1cb8 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    16f0:	fff50537          	lui	a0,0xfff50
    16f4:	4e8000ef          	jal	1bdc <neorv32_uart_available>
    16f8:	44051663          	bnez	a0,1b44 <__neorv32_rte_panic_halt+0x494>
    16fc:	00002437          	lui	s0,0x2
    1700:	55440413          	addi	s0,s0,1364 # 2554 <__fini_array_end+0x3e0>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1704:	00090993          	mv	s3,s2
    1708:	e81ff06f          	j	1588 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    170c:	fff50537          	lui	a0,0xfff50
    1710:	4cc000ef          	jal	1bdc <neorv32_uart_available>
    1714:	e60504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1718:	000025b7          	lui	a1,0x2
    171c:	30c58593          	addi	a1,a1,780 # 230c <__fini_array_end+0x198>
    1720:	fff50537          	lui	a0,0xfff50
    1724:	594000ef          	jal	1cb8 <neorv32_uart_puts>
    1728:	e55ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    172c:	fff50537          	lui	a0,0xfff50
    1730:	4ac000ef          	jal	1bdc <neorv32_uart_available>
    1734:	e40504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1738:	000025b7          	lui	a1,0x2
    173c:	2e058593          	addi	a1,a1,736 # 22e0 <__fini_array_end+0x16c>
    1740:	fff50537          	lui	a0,0xfff50
    1744:	574000ef          	jal	1cb8 <neorv32_uart_puts>
    1748:	e35ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    174c:	fff50537          	lui	a0,0xfff50
    1750:	48c000ef          	jal	1bdc <neorv32_uart_available>
    1754:	e20504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1758:	000025b7          	lui	a1,0x2
    175c:	2f858593          	addi	a1,a1,760 # 22f8 <__fini_array_end+0x184>
    1760:	fff50537          	lui	a0,0xfff50
    1764:	554000ef          	jal	1cb8 <neorv32_uart_puts>
    1768:	e15ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    176c:	fff50537          	lui	a0,0xfff50
    1770:	46c000ef          	jal	1bdc <neorv32_uart_available>
    1774:	e00504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1778:	000025b7          	lui	a1,0x2
    177c:	2c858593          	addi	a1,a1,712 # 22c8 <__fini_array_end+0x154>
    1780:	fff50537          	lui	a0,0xfff50
    1784:	534000ef          	jal	1cb8 <neorv32_uart_puts>
    1788:	df5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    178c:	fff50537          	lui	a0,0xfff50
    1790:	44c000ef          	jal	1bdc <neorv32_uart_available>
    1794:	de0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1798:	000025b7          	lui	a1,0x2
    179c:	33c58593          	addi	a1,a1,828 # 233c <__fini_array_end+0x1c8>
    17a0:	fff50537          	lui	a0,0xfff50
    17a4:	514000ef          	jal	1cb8 <neorv32_uart_puts>
    17a8:	dd5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17ac:	fff50537          	lui	a0,0xfff50
    17b0:	42c000ef          	jal	1bdc <neorv32_uart_available>
    17b4:	dc0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17b8:	000025b7          	lui	a1,0x2
    17bc:	35c58593          	addi	a1,a1,860 # 235c <__fini_array_end+0x1e8>
    17c0:	fff50537          	lui	a0,0xfff50
    17c4:	4f4000ef          	jal	1cb8 <neorv32_uart_puts>
    17c8:	db5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17cc:	fff50537          	lui	a0,0xfff50
    17d0:	40c000ef          	jal	1bdc <neorv32_uart_available>
    17d4:	da0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d8:	000025b7          	lui	a1,0x2
    17dc:	32858593          	addi	a1,a1,808 # 2328 <__fini_array_end+0x1b4>
    17e0:	fff50537          	lui	a0,0xfff50
    17e4:	4d4000ef          	jal	1cb8 <neorv32_uart_puts>
    17e8:	d95ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17ec:	fff50537          	lui	a0,0xfff50
    17f0:	3ec000ef          	jal	1bdc <neorv32_uart_available>
    17f4:	d80504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    17f8:	000025b7          	lui	a1,0x2
    17fc:	3a858593          	addi	a1,a1,936 # 23a8 <__fini_array_end+0x234>
    1800:	fff50537          	lui	a0,0xfff50
    1804:	4b4000ef          	jal	1cb8 <neorv32_uart_puts>
    1808:	d75ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    180c:	fff50537          	lui	a0,0xfff50
    1810:	3cc000ef          	jal	1bdc <neorv32_uart_available>
    1814:	d60504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1818:	000025b7          	lui	a1,0x2
    181c:	39458593          	addi	a1,a1,916 # 2394 <__fini_array_end+0x220>
    1820:	fff50537          	lui	a0,0xfff50
    1824:	494000ef          	jal	1cb8 <neorv32_uart_puts>
    1828:	d55ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    182c:	fff50537          	lui	a0,0xfff50
    1830:	3ac000ef          	jal	1bdc <neorv32_uart_available>
    1834:	d40504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1838:	000025b7          	lui	a1,0x2
    183c:	4bc58593          	addi	a1,a1,1212 # 24bc <__fini_array_end+0x348>
    1840:	fff50537          	lui	a0,0xfff50
    1844:	474000ef          	jal	1cb8 <neorv32_uart_puts>
    1848:	d35ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    184c:	fff50537          	lui	a0,0xfff50
    1850:	38c000ef          	jal	1bdc <neorv32_uart_available>
    1854:	d20504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1858:	000025b7          	lui	a1,0x2
    185c:	3e458593          	addi	a1,a1,996 # 23e4 <__fini_array_end+0x270>
    1860:	fff50537          	lui	a0,0xfff50
    1864:	454000ef          	jal	1cb8 <neorv32_uart_puts>
    1868:	d15ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    186c:	fff50537          	lui	a0,0xfff50
    1870:	36c000ef          	jal	1bdc <neorv32_uart_available>
    1874:	d00504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1878:	000025b7          	lui	a1,0x2
    187c:	4ac58593          	addi	a1,a1,1196 # 24ac <__fini_array_end+0x338>
    1880:	fff50537          	lui	a0,0xfff50
    1884:	434000ef          	jal	1cb8 <neorv32_uart_puts>
    1888:	cf5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    188c:	fff50537          	lui	a0,0xfff50
    1890:	34c000ef          	jal	1bdc <neorv32_uart_available>
    1894:	ce0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1898:	000025b7          	lui	a1,0x2
    189c:	3d458593          	addi	a1,a1,980 # 23d4 <__fini_array_end+0x260>
    18a0:	fff50537          	lui	a0,0xfff50
    18a4:	414000ef          	jal	1cb8 <neorv32_uart_puts>
    18a8:	cd5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18ac:	fff50537          	lui	a0,0xfff50
    18b0:	32c000ef          	jal	1bdc <neorv32_uart_available>
    18b4:	cc0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18b8:	000025b7          	lui	a1,0x2
    18bc:	3c058593          	addi	a1,a1,960 # 23c0 <__fini_array_end+0x24c>
    18c0:	fff50537          	lui	a0,0xfff50
    18c4:	3f4000ef          	jal	1cb8 <neorv32_uart_puts>
    18c8:	cb5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18cc:	fff50537          	lui	a0,0xfff50
    18d0:	30c000ef          	jal	1bdc <neorv32_uart_available>
    18d4:	ca0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18d8:	000025b7          	lui	a1,0x2
    18dc:	49858593          	addi	a1,a1,1176 # 2498 <__fini_array_end+0x324>
    18e0:	fff50537          	lui	a0,0xfff50
    18e4:	3d4000ef          	jal	1cb8 <neorv32_uart_puts>
    18e8:	c95ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18ec:	fff50537          	lui	a0,0xfff50
    18f0:	2ec000ef          	jal	1bdc <neorv32_uart_available>
    18f4:	c80504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    18f8:	000025b7          	lui	a1,0x2
    18fc:	48858593          	addi	a1,a1,1160 # 2488 <__fini_array_end+0x314>
    1900:	fff50537          	lui	a0,0xfff50
    1904:	3b4000ef          	jal	1cb8 <neorv32_uart_puts>
    1908:	c75ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    190c:	fff50537          	lui	a0,0xfff50
    1910:	2cc000ef          	jal	1bdc <neorv32_uart_available>
    1914:	c60504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1918:	000025b7          	lui	a1,0x2
    191c:	47858593          	addi	a1,a1,1144 # 2478 <__fini_array_end+0x304>
    1920:	fff50537          	lui	a0,0xfff50
    1924:	394000ef          	jal	1cb8 <neorv32_uart_puts>
    1928:	c55ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    192c:	fff50537          	lui	a0,0xfff50
    1930:	2ac000ef          	jal	1bdc <neorv32_uart_available>
    1934:	c40504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1938:	000025b7          	lui	a1,0x2
    193c:	46858593          	addi	a1,a1,1128 # 2468 <__fini_array_end+0x2f4>
    1940:	fff50537          	lui	a0,0xfff50
    1944:	374000ef          	jal	1cb8 <neorv32_uart_puts>
    1948:	c35ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    194c:	fff50537          	lui	a0,0xfff50
    1950:	28c000ef          	jal	1bdc <neorv32_uart_available>
    1954:	c20504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1958:	000025b7          	lui	a1,0x2
    195c:	45858593          	addi	a1,a1,1112 # 2458 <__fini_array_end+0x2e4>
    1960:	fff50537          	lui	a0,0xfff50
    1964:	354000ef          	jal	1cb8 <neorv32_uart_puts>
    1968:	c15ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    196c:	fff50537          	lui	a0,0xfff50
    1970:	26c000ef          	jal	1bdc <neorv32_uart_available>
    1974:	c00504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1978:	000025b7          	lui	a1,0x2
    197c:	44858593          	addi	a1,a1,1096 # 2448 <__fini_array_end+0x2d4>
    1980:	fff50537          	lui	a0,0xfff50
    1984:	334000ef          	jal	1cb8 <neorv32_uart_puts>
    1988:	bf5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    198c:	fff50537          	lui	a0,0xfff50
    1990:	24c000ef          	jal	1bdc <neorv32_uart_available>
    1994:	be0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1998:	000025b7          	lui	a1,0x2
    199c:	43858593          	addi	a1,a1,1080 # 2438 <__fini_array_end+0x2c4>
    19a0:	fff50537          	lui	a0,0xfff50
    19a4:	314000ef          	jal	1cb8 <neorv32_uart_puts>
    19a8:	bd5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19ac:	fff50537          	lui	a0,0xfff50
    19b0:	22c000ef          	jal	1bdc <neorv32_uart_available>
    19b4:	bc0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19b8:	000025b7          	lui	a1,0x2
    19bc:	42858593          	addi	a1,a1,1064 # 2428 <__fini_array_end+0x2b4>
    19c0:	fff50537          	lui	a0,0xfff50
    19c4:	2f4000ef          	jal	1cb8 <neorv32_uart_puts>
    19c8:	bb5ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19cc:	fff50537          	lui	a0,0xfff50
    19d0:	20c000ef          	jal	1bdc <neorv32_uart_available>
    19d4:	ba0504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19d8:	000025b7          	lui	a1,0x2
    19dc:	41458593          	addi	a1,a1,1044 # 2414 <__fini_array_end+0x2a0>
    19e0:	fff50537          	lui	a0,0xfff50
    19e4:	2d4000ef          	jal	1cb8 <neorv32_uart_puts>
    19e8:	b95ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19ec:	fff50537          	lui	a0,0xfff50
    19f0:	1ec000ef          	jal	1bdc <neorv32_uart_available>
    19f4:	b80504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    19f8:	000025b7          	lui	a1,0x2
    19fc:	40458593          	addi	a1,a1,1028 # 2404 <__fini_array_end+0x290>
    1a00:	fff50537          	lui	a0,0xfff50
    1a04:	2b4000ef          	jal	1cb8 <neorv32_uart_puts>
    1a08:	b75ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a0c:	fff50537          	lui	a0,0xfff50
    1a10:	1cc000ef          	jal	1bdc <neorv32_uart_available>
    1a14:	b60504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a18:	000025b7          	lui	a1,0x2
    1a1c:	3f458593          	addi	a1,a1,1012 # 23f4 <__fini_array_end+0x280>
    1a20:	fff50537          	lui	a0,0xfff50
    1a24:	294000ef          	jal	1cb8 <neorv32_uart_puts>
    1a28:	b55ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a2c:	fff50537          	lui	a0,0xfff50
    1a30:	1ac000ef          	jal	1bdc <neorv32_uart_available>
    1a34:	b40504e3          	beqz	a0,157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a38:	000025b7          	lui	a1,0x2
    1a3c:	37c58593          	addi	a1,a1,892 # 237c <__fini_array_end+0x208>
    1a40:	fff50537          	lui	a0,0xfff50
    1a44:	274000ef          	jal	1cb8 <neorv32_uart_puts>
    1a48:	b35ff06f          	j	157c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1a4c:	03000593          	li	a1,48
    1a50:	fff50537          	lui	a0,0xfff50
    1a54:	250000ef          	jal	1ca4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1a58:	07800593          	li	a1,120
    1a5c:	fff50537          	lui	a0,0xfff50
    1a60:	244000ef          	jal	1ca4 <neorv32_uart_putc>
    1a64:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1a68:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a6c:	009957b3          	srl	a5,s2,s1
    1a70:	00f7f793          	andi	a5,a5,15
    1a74:	00f107b3          	add	a5,sp,a5
    1a78:	00c7c583          	lbu	a1,12(a5)
    1a7c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1a80:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1a84:	220000ef          	jal	1ca4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1a88:	ff3492e3          	bne	s1,s3,1a6c <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1a8c:	00100993          	li	s3,1
    1a90:	af9ff06f          	j	1588 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a94:	000025b7          	lui	a1,0x2
    1a98:	4e858593          	addi	a1,a1,1256 # 24e8 <__fini_array_end+0x374>
    1a9c:	fff50537          	lui	a0,0xfff50
    1aa0:	218000ef          	jal	1cb8 <neorv32_uart_puts>
    1aa4:	b35ff06f          	j	15d8 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1aa8:	03000593          	li	a1,48
    1aac:	fff50537          	lui	a0,0xfff50
    1ab0:	03512223          	sw	s5,36(sp)
    1ab4:	1f0000ef          	jal	1ca4 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ab8:	07800593          	li	a1,120
    1abc:	fff50537          	lui	a0,0xfff50
    1ac0:	1e4000ef          	jal	1ca4 <neorv32_uart_putc>
    1ac4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1ac8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1acc:	009a57b3          	srl	a5,s4,s1
    1ad0:	00f7f793          	andi	a5,a5,15
    1ad4:	00f107b3          	add	a5,sp,a5
    1ad8:	00c7c583          	lbu	a1,12(a5)
    1adc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1ae0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1ae4:	1c0000ef          	jal	1ca4 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1ae8:	ff5492e3          	bne	s1,s5,1acc <__neorv32_rte_panic_halt+0x41c>
    1aec:	02412a83          	lw	s5,36(sp)
    1af0:	addff06f          	j	15cc <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1af4:	000025b7          	lui	a1,0x2
    1af8:	4e058593          	addi	a1,a1,1248 # 24e0 <__fini_array_end+0x36c>
    1afc:	fff50537          	lui	a0,0xfff50
    1b00:	1b8000ef          	jal	1cb8 <neorv32_uart_puts>
    1b04:	a91ff06f          	j	1594 <__neorv32_rte_panic+0x1c8>
    1b08:	000025b7          	lui	a1,0x2
    1b0c:	50858593          	addi	a1,a1,1288 # 2508 <__fini_array_end+0x394>
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	1a4000ef          	jal	1cb8 <neorv32_uart_puts>
    1b18:	b99ff06f          	j	16b0 <__neorv32_rte_panic_halt>
    1b1c:	000025b7          	lui	a1,0x2
    1b20:	4f058593          	addi	a1,a1,1264 # 24f0 <__fini_array_end+0x37c>
    1b24:	fff50537          	lui	a0,0xfff50
    1b28:	190000ef          	jal	1cb8 <neorv32_uart_puts>
    1b2c:	b69ff06f          	j	1694 <__neorv32_rte_panic+0x2c8>
    1b30:	000025b7          	lui	a1,0x2
    1b34:	4cc58593          	addi	a1,a1,1228 # 24cc <__fini_array_end+0x358>
    1b38:	fff50537          	lui	a0,0xfff50
    1b3c:	17c000ef          	jal	1cb8 <neorv32_uart_puts>
    1b40:	9c1ff06f          	j	1500 <__neorv32_rte_panic+0x134>
    1b44:	000025b7          	lui	a1,0x2
    1b48:	27858593          	addi	a1,a1,632 # 2278 <__fini_array_end+0x104>
    1b4c:	fff50537          	lui	a0,0xfff50
    1b50:	168000ef          	jal	1cb8 <neorv32_uart_puts>
    1b54:	ba9ff06f          	j	16fc <__neorv32_rte_panic_halt+0x4c>
    1b58:	000025b7          	lui	a1,0x2
    1b5c:	29458593          	addi	a1,a1,660 # 2294 <__fini_array_end+0x120>
    1b60:	fff50537          	lui	a0,0xfff50
    1b64:	154000ef          	jal	1cb8 <neorv32_uart_puts>
    1b68:	a15ff06f          	j	157c <__neorv32_rte_panic+0x1b0>

00001b6c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1b6c:	000027b7          	lui	a5,0x2
    1b70:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic_halt+0x150>
    1b74:	30079073          	csrw	mstatus,a5
    1b78:	00000793          	li	a5,0
    1b7c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1b80:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1b84:	04079063          	bnez	a5,1bc4 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1b88:	000015b7          	lui	a1,0x1
    1b8c:	80000637          	lui	a2,0x80000
    1b90:	3cc58593          	addi	a1,a1,972 # 13cc <__neorv32_rte_panic>
    1b94:	0e060613          	addi	a2,a2,224 # 800000e0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1b98:	00000713          	li	a4,0
    1b9c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ba0:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1ba4:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ba8:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1bac:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1bb0:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1bb4:	00f607b3          	add	a5,a2,a5
    1bb8:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1bbc:	00170713          	addi	a4,a4,1
    1bc0:	fea710e3          	bne	a4,a0,1ba0 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1bc4:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1bc8:	000017b7          	lui	a5,0x1
    1bcc:	28078793          	addi	a5,a5,640 # 1280 <__neorv32_rte_core>
    1bd0:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1bd4:	30579073          	csrw	mtvec,a5
}
    1bd8:	00008067          	ret

00001bdc <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1bdc:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1be0:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1be4:	02e50463          	beq	a0,a4,1c0c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1be8:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1bec:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1bf0:	00e78463          	beq	a5,a4,1bf8 <neorv32_uart_available+0x1c>
  }
}
    1bf4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1bf8:	fffe07b7          	lui	a5,0xfffe0
    1bfc:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1c00:	020007b7          	lui	a5,0x2000
    1c04:	00f57533          	and	a0,a0,a5
}
    1c08:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1c0c:	fffe07b7          	lui	a5,0xfffe0
    1c10:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1c14:	000207b7          	lui	a5,0x20
    1c18:	00f57533          	and	a0,a0,a5
    1c1c:	00008067          	ret

00001c20 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1c20:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1c24:	fffe07b7          	lui	a5,0xfffe0
    1c28:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1c2c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1c30:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1c34:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1c38:	3ff00593          	li	a1,1023
    1c3c:	00f5ea63          	bltu	a1,a5,1c50 <neorv32_uart_setup+0x30>
    1c40:	0300006f          	j	1c70 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1c44:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1c48:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1c4c:	00f5fe63          	bgeu	a1,a5,1c68 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1c50:	ffe68713          	addi	a4,a3,-2
    1c54:	ffd77713          	andi	a4,a4,-3
    1c58:	fe0706e3          	beqz	a4,1c44 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1c5c:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1c60:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1c64:	fef5e6e3          	bltu	a1,a5,1c50 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1c68:	00369693          	slli	a3,a3,0x3
    1c6c:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c70:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1c74:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c78:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1c7c:	3ff7f793          	andi	a5,a5,1023
    1c80:	00d66633          	or	a2,a2,a3
    1c84:	00679793          	slli	a5,a5,0x6
    1c88:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c8c:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1c90:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1c94:	00d50463          	beq	a0,a3,1c9c <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1c98:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1c9c:	00e52023          	sw	a4,0(a0)
}
    1ca0:	00008067          	ret

00001ca4 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ca4:	00052783          	lw	a5,0(a0)
    1ca8:	00c79713          	slli	a4,a5,0xc
    1cac:	fe075ce3          	bgez	a4,1ca4 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cb0:	00b52223          	sw	a1,4(a0)
}
    1cb4:	00008067          	ret

00001cb8 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1cb8:	0005c683          	lbu	a3,0(a1)
    1cbc:	02068863          	beqz	a3,1cec <neorv32_uart_puts+0x34>
    1cc0:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cc4:	00d00813          	li	a6,13
    if (c == '\n') {
    1cc8:	00a00593          	li	a1,10
    1ccc:	02b68263          	beq	a3,a1,1cf0 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cd0:	00052783          	lw	a5,0(a0)
    1cd4:	00c79713          	slli	a4,a5,0xc
    1cd8:	fe075ce3          	bgez	a4,1cd0 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cdc:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1ce0:	00064683          	lbu	a3,0(a2)
    1ce4:	00160613          	addi	a2,a2,1
    1ce8:	fe0692e3          	bnez	a3,1ccc <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1cec:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1cf0:	00052783          	lw	a5,0(a0)
    1cf4:	00c79713          	slli	a4,a5,0xc
    1cf8:	fe075ce3          	bgez	a4,1cf0 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1cfc:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1d00:	fd1ff06f          	j	1cd0 <neorv32_uart_puts+0x18>

00001d04 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1d04:	fa010113          	addi	sp,sp,-96
    1d08:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1d0c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    1d10:	00012e23          	sw	zero,28(sp)
    1d14:	02012023          	sw	zero,32(sp)
    1d18:	02012223          	sw	zero,36(sp)
    1d1c:	02012423          	sw	zero,40(sp)
    1d20:	02012623          	sw	zero,44(sp)
    1d24:	02012823          	sw	zero,48(sp)
    1d28:	02012a23          	sw	zero,52(sp)
    1d2c:	02012c23          	sw	zero,56(sp)
    1d30:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1d34:	0a070e63          	beqz	a4,1df0 <neorv32_uart_vprintf+0xec>
    1d38:	05212823          	sw	s2,80(sp)
    1d3c:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    1d40:	00002937          	lui	s2,0x2
      switch (c) {
    1d44:	000029b7          	lui	s3,0x2
    1d48:	04812c23          	sw	s0,88(sp)
    1d4c:	04912a23          	sw	s1,84(sp)
    1d50:	05412423          	sw	s4,72(sp)
    1d54:	00060813          	mv	a6,a2
    1d58:	05512223          	sw	s5,68(sp)
    1d5c:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    1d60:	73590913          	addi	s2,s2,1845 # 2735 <_ctype_+0x1>
      switch (c) {
    1d64:	6dc98993          	addi	s3,s3,1756 # 26dc <vww_weights+0x124>
  while ((c = *format++)) {
    1d68:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1d6c:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    1d70:	00a00a13          	li	s4,10
    if (c == '%') {
    1d74:	0c971063          	bne	a4,s1,1e34 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1d78:	0015c783          	lbu	a5,1(a1)
    1d7c:	00100693          	li	a3,1
    1d80:	00258a93          	addi	s5,a1,2
    1d84:	01278733          	add	a4,a5,s2
    1d88:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    1d8c:	00377713          	andi	a4,a4,3
    1d90:	0cd70063          	beq	a4,a3,1e50 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    1d94:	02978063          	beq	a5,s1,1db4 <neorv32_uart_vprintf+0xb0>
    1d98:	f9d78713          	addi	a4,a5,-99
    1d9c:	01500693          	li	a3,21
    1da0:	04e6ee63          	bltu	a3,a4,1dfc <neorv32_uart_vprintf+0xf8>
    1da4:	00271713          	slli	a4,a4,0x2
    1da8:	01370733          	add	a4,a4,s3
    1dac:	00072703          	lw	a4,0(a4)
    1db0:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1db4:	00042783          	lw	a5,0(s0)
    1db8:	00c79713          	slli	a4,a5,0xc
    1dbc:	fe075ce3          	bgez	a4,1db4 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dc0:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    1dc4:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1dc8:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    1dcc:	0005c703          	lbu	a4,0(a1)
    1dd0:	00158613          	addi	a2,a1,1
    1dd4:	fa0710e3          	bnez	a4,1d74 <neorv32_uart_vprintf+0x70>
    1dd8:	05812403          	lw	s0,88(sp)
    1ddc:	05412483          	lw	s1,84(sp)
    1de0:	05012903          	lw	s2,80(sp)
    1de4:	04c12983          	lw	s3,76(sp)
    1de8:	04812a03          	lw	s4,72(sp)
    1dec:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1df0:	05c12083          	lw	ra,92(sp)
    1df4:	06010113          	addi	sp,sp,96
    1df8:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1dfc:	00042703          	lw	a4,0(s0)
    1e00:	00c71693          	slli	a3,a4,0xc
    1e04:	fe06dce3          	bgez	a3,1dfc <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e08:	02500713          	li	a4,37
    1e0c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e10:	00042703          	lw	a4,0(s0)
    1e14:	00c71693          	slli	a3,a4,0xc
    1e18:	fe06dce3          	bgez	a3,1e10 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e1c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1e20:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1e24:	0005c703          	lbu	a4,0(a1)
    1e28:	00158613          	addi	a2,a1,1
    1e2c:	fa0706e3          	beqz	a4,1dd8 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    1e30:	f49704e3          	beq	a4,s1,1d78 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1e34:	25470263          	beq	a4,s4,2078 <__neorv32_ram_size+0x78>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e38:	00042783          	lw	a5,0(s0)
    1e3c:	00c79693          	slli	a3,a5,0xc
    1e40:	fe06dce3          	bgez	a3,1e38 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e44:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1e48:	00060593          	mv	a1,a2
    1e4c:	fd9ff06f          	j	1e24 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    1e50:	02078793          	addi	a5,a5,32
      switch (c) {
    1e54:	0ff7f793          	zext.b	a5,a5
    1e58:	f3dff06f          	j	1d94 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1e5c:	00082583          	lw	a1,0(a6)
    1e60:	00480893          	addi	a7,a6,4
    1e64:	01000613          	li	a2,16
    1e68:	01c10513          	addi	a0,sp,28
    1e6c:	01112623          	sw	a7,12(sp)
    1e70:	b44ff0ef          	jal	11b4 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1e74:	01c10513          	addi	a0,sp,28
    1e78:	270000ef          	jal	20e8 <strlen>
          while (i--) { // add leading zeros
    1e7c:	00800793          	li	a5,8
    1e80:	00c12883          	lw	a7,12(sp)
    1e84:	02f50663          	beq	a0,a5,1eb0 <neorv32_uart_vprintf+0x1ac>
    1e88:	00700693          	li	a3,7
    1e8c:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1e90:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1e94:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1e98:	00042783          	lw	a5,0(s0)
    1e9c:	00c79713          	slli	a4,a5,0xc
    1ea0:	fe075ce3          	bgez	a4,1e98 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ea4:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1ea8:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    1eac:	fec696e3          	bne	a3,a2,1e98 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    1eb0:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1eb4:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1eb8:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1ebc:	f60684e3          	beqz	a3,1e24 <neorv32_uart_vprintf+0x120>
    1ec0:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    1ec4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ec8:	00d00513          	li	a0,13
    if (c == '\n') {
    1ecc:	02b68663          	beq	a3,a1,1ef8 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ed0:	00042783          	lw	a5,0(s0)
    1ed4:	00c79713          	slli	a4,a5,0xc
    1ed8:	fe075ce3          	bgez	a4,1ed0 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    1edc:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ee0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ee4:	fff64683          	lbu	a3,-1(a2)
    1ee8:	fe0692e3          	bnez	a3,1ecc <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1eec:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    1ef0:	000a8593          	mv	a1,s5
    1ef4:	f31ff06f          	j	1e24 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1ef8:	00042783          	lw	a5,0(s0)
    1efc:	00c79713          	slli	a4,a5,0xc
    1f00:	fe075ce3          	bgez	a4,1ef8 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f04:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f08:	fc9ff06f          	j	1ed0 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1f0c:	00082583          	lw	a1,0(a6)
    1f10:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1f14:	1605ce63          	bltz	a1,2090 <__neorv32_ram_size+0x90>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1f18:	00a00613          	li	a2,10
    1f1c:	01c10513          	addi	a0,sp,28
    1f20:	01112623          	sw	a7,12(sp)
    1f24:	a90ff0ef          	jal	11b4 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1f28:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1f2c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1f30:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1f34:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1f38:	ee0686e3          	beqz	a3,1e24 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1f3c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1f40:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f44:	00d00513          	li	a0,13
    if (c == '\n') {
    1f48:	02b68263          	beq	a3,a1,1f6c <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f4c:	00042783          	lw	a5,0(s0)
    1f50:	00c79713          	slli	a4,a5,0xc
    1f54:	fe075ce3          	bgez	a4,1f4c <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1f58:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f5c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1f60:	fff64683          	lbu	a3,-1(a2)
    1f64:	f80684e3          	beqz	a3,1eec <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1f68:	feb692e3          	bne	a3,a1,1f4c <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f6c:	00042783          	lw	a5,0(s0)
    1f70:	00c79713          	slli	a4,a5,0xc
    1f74:	fe075ce3          	bgez	a4,1f6c <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f78:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f7c:	fd1ff06f          	j	1f4c <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    1f80:	00082683          	lw	a3,0(a6)
    1f84:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1f88:	00042783          	lw	a5,0(s0)
    1f8c:	00c79713          	slli	a4,a5,0xc
    1f90:	fe075ce3          	bgez	a4,1f88 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1f94:	0ff6f793          	zext.b	a5,a3
    1f98:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1f9c:	000a8593          	mv	a1,s5
          break;
    1fa0:	e85ff06f          	j	1e24 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1fa4:	00082583          	lw	a1,0(a6)
    1fa8:	00480893          	addi	a7,a6,4
    1fac:	00a00613          	li	a2,10
    1fb0:	01c10513          	addi	a0,sp,28
    1fb4:	01112623          	sw	a7,12(sp)
    1fb8:	9fcff0ef          	jal	11b4 <neorv32_aux_itoa>
    1fbc:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1fc0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    1fc4:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1fc8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1fcc:	e4068ce3          	beqz	a3,1e24 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1fd0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    1fd4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1fd8:	00d00513          	li	a0,13
    if (c == '\n') {
    1fdc:	02b68263          	beq	a3,a1,2000 <__neorv32_ram_size>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1fe0:	00042783          	lw	a5,0(s0)
    1fe4:	00c79713          	slli	a4,a5,0xc
    1fe8:	fe075ce3          	bgez	a4,1fe0 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1fec:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1ff0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1ff4:	fff64683          	lbu	a3,-1(a2)
    1ff8:	ee068ae3          	beqz	a3,1eec <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1ffc:	feb692e3          	bne	a3,a1,1fe0 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2000:	00042783          	lw	a5,0(s0)
    2004:	00c79713          	slli	a4,a5,0xc
    2008:	fe075ce3          	bgez	a4,2000 <__neorv32_ram_size>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    200c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2010:	fd1ff06f          	j	1fe0 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2014:	00082783          	lw	a5,0(a6)
    2018:	00480513          	addi	a0,a6,4
    201c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2020:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2024:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2028:	de068ee3          	beqz	a3,1e24 <neorv32_uart_vprintf+0x120>
    202c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    2030:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2034:	00d00813          	li	a6,13
    if (c == '\n') {
    2038:	02b68663          	beq	a3,a1,2064 <__neorv32_ram_size+0x64>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    203c:	00042783          	lw	a5,0(s0)
    2040:	00c79713          	slli	a4,a5,0xc
    2044:	fe075ce3          	bgez	a4,203c <__neorv32_ram_size+0x3c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2048:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    204c:	00064683          	lbu	a3,0(a2)
    2050:	00160613          	addi	a2,a2,1
    2054:	fe0692e3          	bnez	a3,2038 <__neorv32_ram_size+0x38>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2058:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    205c:	000a8593          	mv	a1,s5
    2060:	dc5ff06f          	j	1e24 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2064:	00042783          	lw	a5,0(s0)
    2068:	00c79713          	slli	a4,a5,0xc
    206c:	fe075ce3          	bgez	a4,2064 <__neorv32_ram_size+0x64>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2070:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2074:	fc9ff06f          	j	203c <__neorv32_ram_size+0x3c>
    2078:	00042783          	lw	a5,0(s0)
    207c:	00c79693          	slli	a3,a5,0xc
    2080:	fe06dce3          	bgez	a3,2078 <__neorv32_ram_size+0x78>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2084:	00d00793          	li	a5,13
    2088:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    208c:	dadff06f          	j	1e38 <neorv32_uart_vprintf+0x134>
            n = -n;
    2090:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2094:	00042783          	lw	a5,0(s0)
    2098:	00c79713          	slli	a4,a5,0xc
    209c:	fe075ce3          	bgez	a4,2094 <__neorv32_ram_size+0x94>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    20a0:	02d00793          	li	a5,45
    20a4:	00f42223          	sw	a5,4(s0)
    20a8:	e71ff06f          	j	1f18 <neorv32_uart_vprintf+0x214>

000020ac <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    20ac:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    20b0:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    20b4:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    20b8:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    20bc:	00112e23          	sw	ra,28(sp)
    20c0:	02d12623          	sw	a3,44(sp)
    20c4:	02e12823          	sw	a4,48(sp)
    20c8:	02f12a23          	sw	a5,52(sp)
    20cc:	03012c23          	sw	a6,56(sp)
    20d0:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    20d4:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    20d8:	c2dff0ef          	jal	1d04 <neorv32_uart_vprintf>
  va_end(args);
}
    20dc:	01c12083          	lw	ra,28(sp)
    20e0:	04010113          	addi	sp,sp,64
    20e4:	00008067          	ret

000020e8 <strlen>:
    20e8:	00357793          	andi	a5,a0,3
    20ec:	00050713          	mv	a4,a0
    20f0:	04079c63          	bnez	a5,2148 <strlen+0x60>
    20f4:	7f7f86b7          	lui	a3,0x7f7f8
    20f8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    20fc:	fff00593          	li	a1,-1
    2100:	00072603          	lw	a2,0(a4)
    2104:	00470713          	addi	a4,a4,4
    2108:	00d677b3          	and	a5,a2,a3
    210c:	00d787b3          	add	a5,a5,a3
    2110:	00c7e7b3          	or	a5,a5,a2
    2114:	00d7e7b3          	or	a5,a5,a3
    2118:	feb784e3          	beq	a5,a1,2100 <strlen+0x18>
    211c:	ffc74683          	lbu	a3,-4(a4)
    2120:	40a707b3          	sub	a5,a4,a0
    2124:	04068463          	beqz	a3,216c <strlen+0x84>
    2128:	ffd74683          	lbu	a3,-3(a4)
    212c:	02068c63          	beqz	a3,2164 <strlen+0x7c>
    2130:	ffe74503          	lbu	a0,-2(a4)
    2134:	00a03533          	snez	a0,a0
    2138:	00f50533          	add	a0,a0,a5
    213c:	ffe50513          	addi	a0,a0,-2
    2140:	00008067          	ret
    2144:	fa0688e3          	beqz	a3,20f4 <strlen+0xc>
    2148:	00074783          	lbu	a5,0(a4)
    214c:	00170713          	addi	a4,a4,1
    2150:	00377693          	andi	a3,a4,3
    2154:	fe0798e3          	bnez	a5,2144 <strlen+0x5c>
    2158:	40a70733          	sub	a4,a4,a0
    215c:	fff70513          	addi	a0,a4,-1
    2160:	00008067          	ret
    2164:	ffd78513          	addi	a0,a5,-3
    2168:	00008067          	ret
    216c:	ffc78513          	addi	a0,a5,-4
    2170:	00008067          	ret
