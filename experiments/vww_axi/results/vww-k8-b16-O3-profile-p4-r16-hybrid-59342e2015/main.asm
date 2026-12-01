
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__neorv32_rte_panic+0xc4>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	cfc38393          	addi	t2,t2,-772 # 2d30 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <phase_cycles>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <phase_cycles>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <phase_cycles>
      54:	80000597          	auipc	a1,0x80000
      58:	16058593          	addi	a1,a1,352 # 800001b4 <__crt0_bss_end>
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
     124:	56840413          	addi	s0,s0,1384 # 2688 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	56048493          	addi	s1,s1,1376 # 2688 <__fini_array_end>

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
     148:	be860613          	addi	a2,a2,-1048 # d2c <main>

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
     184:	50840413          	addi	s0,s0,1288 # 2688 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	50048493          	addi	s1,s1,1280 # 2688 <__fini_array_end>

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
     1c0:	f0010113          	addi	sp,sp,-256
     1c4:	0e112e23          	sw	ra,252(sp)
     1c8:	0e812c23          	sw	s0,248(sp)
     1cc:	0e912a23          	sw	s1,244(sp)
     1d0:	0f212823          	sw	s2,240(sp)
     1d4:	0f312623          	sw	s3,236(sp)
     1d8:	0f412423          	sw	s4,232(sp)
     1dc:	0f512223          	sw	s5,228(sp)
     1e0:	04c12023          	sw	a2,64(sp)
     1e4:	06d12223          	sw	a3,100(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     1e8:	b00024f3          	csrr	s1,mcycle
#ifdef VWW_PROFILE_PHASES
    const uint32_t activation_start = phase_cycle();
#endif
    // All four output-channel groups consume the same activation block.
#ifdef VWW_HYBRID
    if (dma_activation) {
     1ec:	060592e3          	bnez	a1,a50 <layer_axi.constprop.0+0x890>
        }
        wait->dma_polls += polls;
        ++wait->dma_jobs;
    } else {
        for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
            regs[A_FIRST_WORD + word] = input[word];
     1f0:	00052703          	lw	a4,0(a0)
     1f4:	0f612023          	sw	s6,224(sp)
     1f8:	0d712e23          	sw	s7,220(sp)
     1fc:	0d812c23          	sw	s8,216(sp)
     200:	0d912a23          	sw	s9,212(sp)
     204:	0da12823          	sw	s10,208(sp)
     208:	0db12623          	sw	s11,204(sp)
     20c:	f00007b7          	lui	a5,0xf0000
     210:	00e7a823          	sw	a4,16(a5) # f0000010 <__crt0_stack_top+0x6fffe010>
     214:	00452703          	lw	a4,4(a0)
     218:	f00007b7          	lui	a5,0xf0000
     21c:	00e7aa23          	sw	a4,20(a5) # f0000014 <__crt0_stack_top+0x6fffe014>
     220:	00852703          	lw	a4,8(a0)
     224:	f00007b7          	lui	a5,0xf0000
     228:	00e7ac23          	sw	a4,24(a5) # f0000018 <__crt0_stack_top+0x6fffe018>
     22c:	00c52703          	lw	a4,12(a0)
     230:	f00007b7          	lui	a5,0xf0000
     234:	00e7ae23          	sw	a4,28(a5) # f000001c <__crt0_stack_top+0x6fffe01c>
     238:	01052703          	lw	a4,16(a0)
     23c:	f00007b7          	lui	a5,0xf0000
     240:	02e7a023          	sw	a4,32(a5) # f0000020 <__crt0_stack_top+0x6fffe020>
     244:	01452703          	lw	a4,20(a0)
     248:	f00007b7          	lui	a5,0xf0000
     24c:	02e7a223          	sw	a4,36(a5) # f0000024 <__crt0_stack_top+0x6fffe024>
     250:	01852703          	lw	a4,24(a0)
     254:	f00007b7          	lui	a5,0xf0000
     258:	02e7a423          	sw	a4,40(a5) # f0000028 <__crt0_stack_top+0x6fffe028>
     25c:	01c52703          	lw	a4,28(a0)
     260:	f00007b7          	lui	a5,0xf0000
     264:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     268:	b0002773          	csrr	a4,mcycle
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
    }
#endif

#ifdef VWW_PROFILE_PHASES
    phase_cycles.activation_load += phase_cycle() - activation_start;
     26c:	800007b7          	lui	a5,0x80000
     270:	00078993          	mv	s3,a5
     274:	0009a783          	lw	a5,0(s3)
        __asm__ volatile ("" : : "m"(packed_rows) : "memory");
#endif
#elif defined(VWW_GROUP_ACCUMULATORS)
        int32_t accumulated[PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS];
        for (uint32_t i = 0; i < PIXELS_PER_BLOCK * OUTPUT_TILE_CHANNELS; ++i) {
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
     278:	f0000537          	lui	a0,0xf0000
    phase_cycles.activation_load += phase_cycle() - activation_start;
     27c:	409787b3          	sub	a5,a5,s1
     280:	00e787b3          	add	a5,a5,a4
     284:	00f9a023          	sw	a5,0(s3)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     288:	800007b7          	lui	a5,0x80000
     28c:	01178793          	addi	a5,a5,17 # 80000011 <phase_cycles+0x11>
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
     290:	f00005b7          	lui	a1,0xf0000
     294:	f0000637          	lui	a2,0xf0000
     298:	f00006b7          	lui	a3,0xf0000
     29c:	f0000737          	lui	a4,0xf0000
     2a0:	00003e37          	lui	t3,0x3
     2a4:	00003337          	lui	t1,0x3
     2a8:	000038b7          	lui	a7,0x3
     2ac:	87418e93          	addi	t4,gp,-1932 # 80000074 <corrected_bias>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     2b0:	f0000c37          	lui	s8,0xf0000
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
     2b4:	08050513          	addi	a0,a0,128 # f0000080 <__crt0_stack_top+0x6fffe080>
     2b8:	08458593          	addi	a1,a1,132 # f0000084 <__crt0_stack_top+0x6fffe084>
     2bc:	08860613          	addi	a2,a2,136 # f0000088 <__crt0_stack_top+0x6fffe088>
     2c0:	08c68693          	addi	a3,a3,140 # f000008c <__crt0_stack_top+0x6fffe08c>
     2c4:	09070713          	addi	a4,a4,144 # f0000090 <__crt0_stack_top+0x6fffe090>
     2c8:	06f12e23          	sw	a5,124(sp)
    phase_cycles.activation_load += phase_cycle() - activation_start;
     2cc:	00300793          	li	a5,3
     2d0:	01d12623          	sw	t4,12(sp)
     2d4:	aac88913          	addi	s2,a7,-1364 # 2aac <vww_weights>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     2d8:	004c0c13          	addi	s8,s8,4 # f0000004 <__crt0_stack_top+0x6fffe004>
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
     2dc:	06a12423          	sw	a0,104(sp)
     2e0:	06b12623          	sw	a1,108(sp)
     2e4:	06c12823          	sw	a2,112(sp)
     2e8:	06d12a23          	sw	a3,116(sp)
     2ec:	06e12c23          	sw	a4,120(sp)
    phase_cycles.activation_load += phase_cycle() - activation_start;
     2f0:	00f12823          	sw	a5,16(sp)
    uint32_t polls = 0;
     2f4:	02012c23          	sw	zero,56(sp)
            if (tile_polls == POLL_LIMIT) {
     2f8:	20000b93          	li	s7,512
    if (result > VWW_ACT_MAX) {
     2fc:	07f00b13          	li	s6,127
    if (result < VWW_ACT_MIN) {
     300:	f8000a93          	li	s5,-128
     304:	a6c30413          	addi	s0,t1,-1428 # 2a6c <vww_multiplier>
     308:	a5ce0493          	addi	s1,t3,-1444 # 2a5c <vww_shift>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     30c:	b00027f3          	csrr	a5,mcycle
     310:	04f12423          	sw	a5,72(sp)
        const uint32_t bank = first / OUTPUT_TILE_CHANNELS;
     314:	01012783          	lw	a5,16(sp)
        if (reload_weights) {
     318:	06412703          	lw	a4,100(sp)
        const uint32_t bank = first / OUTPUT_TILE_CHANNELS;
     31c:	ffd78793          	addi	a5,a5,-3
     320:	0027d793          	srli	a5,a5,0x2
        if (reload_weights) {
     324:	58071863          	bnez	a4,8b4 <layer_axi.constprop.0+0x6f4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     328:	b0002773          	csrr	a4,mcycle
        regs[START_WORD] = 1U | (bank << 1);
     32c:	00179793          	slli	a5,a5,0x1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     330:	02e12e23          	sw	a4,60(sp)
        regs[START_WORD] = 1U | (bank << 1);
     334:	0017e793          	ori	a5,a5,1
     338:	f0000737          	lui	a4,0xf0000
     33c:	00f72023          	sw	a5,0(a4) # f0000000 <__crt0_stack_top+0x6fffe000>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     340:	b00027f3          	csrr	a5,mcycle
        uint32_t tile_polls = 0;
     344:	00000713          	li	a4,0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     348:	04f12623          	sw	a5,76(sp)
        uint32_t tile_polls = 0;
     34c:	0080006f          	j	354 <layer_axi.constprop.0+0x194>
            if (tile_polls == POLL_LIMIT) {
     350:	73770663          	beq	a4,s7,a7c <layer_axi.constprop.0+0x8bc>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     354:	000c2783          	lw	a5,0(s8)
            ++tile_polls;
     358:	00170713          	addi	a4,a4,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     35c:	0017f793          	andi	a5,a5,1
     360:	fe0788e3          	beqz	a5,350 <layer_axi.constprop.0+0x190>
        polls += tile_polls;
     364:	03812783          	lw	a5,56(sp)
     368:	00e787b3          	add	a5,a5,a4
     36c:	02f12c23          	sw	a5,56(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     370:	b00027f3          	csrr	a5,mcycle
     374:	02f12a23          	sw	a5,52(sp)
            accumulated[i] = (int32_t)regs[C_FIRST_WORD + i];
     378:	06812783          	lw	a5,104(sp)
     37c:	0007a703          	lw	a4,0(a5)
     380:	f00007b7          	lui	a5,0xf0000
     384:	0ac78593          	addi	a1,a5,172 # f00000ac <__crt0_stack_top+0x6fffe0ac>
     388:	08e12023          	sw	a4,128(sp)
     38c:	06c12703          	lw	a4,108(sp)
     390:	0b078613          	addi	a2,a5,176
     394:	0b478693          	addi	a3,a5,180
     398:	00072703          	lw	a4,0(a4)
     39c:	08e12223          	sw	a4,132(sp)
     3a0:	07012703          	lw	a4,112(sp)
     3a4:	00072703          	lw	a4,0(a4)
     3a8:	08e12423          	sw	a4,136(sp)
     3ac:	07412703          	lw	a4,116(sp)
     3b0:	00072703          	lw	a4,0(a4)
     3b4:	08e12623          	sw	a4,140(sp)
     3b8:	07812703          	lw	a4,120(sp)
     3bc:	00072503          	lw	a0,0(a4)
     3c0:	0b878713          	addi	a4,a5,184
     3c4:	08a12823          	sw	a0,144(sp)
     3c8:	0947a503          	lw	a0,148(a5)
     3cc:	08a12a23          	sw	a0,148(sp)
     3d0:	0987a503          	lw	a0,152(a5)
     3d4:	08a12c23          	sw	a0,152(sp)
     3d8:	09c7a503          	lw	a0,156(a5)
     3dc:	08a12e23          	sw	a0,156(sp)
     3e0:	0a07a503          	lw	a0,160(a5)
     3e4:	0aa12023          	sw	a0,160(sp)
     3e8:	0a47a503          	lw	a0,164(a5)
     3ec:	0aa12223          	sw	a0,164(sp)
     3f0:	0a87a503          	lw	a0,168(a5)
     3f4:	f00007b7          	lui	a5,0xf0000
     3f8:	0bc78793          	addi	a5,a5,188 # f00000bc <__crt0_stack_top+0x6fffe0bc>
     3fc:	0aa12423          	sw	a0,168(sp)
     400:	0005a583          	lw	a1,0(a1)
     404:	0ab12623          	sw	a1,172(sp)
     408:	00062603          	lw	a2,0(a2)
     40c:	0ac12823          	sw	a2,176(sp)
     410:	0006a683          	lw	a3,0(a3)
     414:	0ad12a23          	sw	a3,180(sp)
     418:	00072703          	lw	a4,0(a4)
     41c:	0ae12c23          	sw	a4,184(sp)
     420:	0007a783          	lw	a5,0(a5)
     424:	0af12e23          	sw	a5,188(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     428:	b00027f3          	csrr	a5,mcycle
#ifdef VWW_GROUP_ACCUMULATORS
                const int32_t raw = accumulated[index];
#else
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
#endif
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     42c:	00c12703          	lw	a4,12(sp)
    const int32_t shift = vww_shift[channel];
     430:	00048383          	lb	t2,0(s1)
     434:	00148283          	lb	t0,1(s1)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     438:	00072703          	lw	a4,0(a4)
    const int32_t shift = vww_shift[channel];
     43c:	00248f83          	lb	t6,2(s1)
     440:	00348f03          	lb	t5,3(s1)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     444:	04e12823          	sw	a4,80(sp)
     448:	00c12703          	lw	a4,12(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     44c:	04f12223          	sw	a5,68(sp)
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     450:	40700eb3          	neg	t4,t2
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     454:	00472703          	lw	a4,4(a4)
     458:	41f3d793          	srai	a5,t2,0x1f
     45c:	00fefeb3          	and	t4,t4,a5
     460:	04e12c23          	sw	a4,88(sp)
     464:	00c12703          	lw	a4,12(sp)
     468:	41f2d793          	srai	a5,t0,0x1f
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     46c:	40500e33          	neg	t3,t0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     470:	00872703          	lw	a4,8(a4)
     474:	00fe7e33          	and	t3,t3,a5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     478:	41f00333          	neg	t1,t6
     47c:	41ffd793          	srai	a5,t6,0x1f
     480:	00f37333          	and	t1,t1,a5
     484:	41e008b3          	neg	a7,t5
     488:	41ff5793          	srai	a5,t5,0x1f
     48c:	00f8f8b3          	and	a7,a7,a5
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     490:	00e12e23          	sw	a4,28(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     494:	00100793          	li	a5,1
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     498:	00842703          	lw	a4,8(s0)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     49c:	01d79833          	sll	a6,a5,t4
     4a0:	01c79533          	sll	a0,a5,t3
     4a4:	fff80813          	addi	a6,a6,-1
     4a8:	006795b3          	sll	a1,a5,t1
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     4ac:	04e12e23          	sw	a4,92(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     4b0:	fff50513          	addi	a0,a0,-1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4b4:	00185713          	srli	a4,a6,0x1
     4b8:	04e12a23          	sw	a4,84(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     4bc:	011797b3          	sll	a5,a5,a7
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4c0:	00155713          	srli	a4,a0,0x1
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     4c4:	fff58593          	addi	a1,a1,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     4c8:	fff2cd13          	not	s10,t0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4cc:	00e12c23          	sw	a4,24(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     4d0:	fff78793          	addi	a5,a5,-1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4d4:	0015d713          	srli	a4,a1,0x1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     4d8:	ffffcc93          	not	s9,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4dc:	02e12223          	sw	a4,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     4e0:	41fd5d13          	srai	s10,s10,0x1f
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4e4:	0017d713          	srli	a4,a5,0x1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     4e8:	ffff4a13          	not	s4,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     4ec:	02e12823          	sw	a4,48(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     4f0:	41fcdc93          	srai	s9,s9,0x1f
     4f4:	01a2f733          	and	a4,t0,s10
     4f8:	00e12a23          	sw	a4,20(sp)
     4fc:	41fa5a13          	srai	s4,s4,0x1f
     500:	019ff733          	and	a4,t6,s9
     504:	02e12023          	sw	a4,32(sp)
     508:	014f7733          	and	a4,t5,s4
     50c:	02e12623          	sw	a4,44(sp)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     510:	00c12703          	lw	a4,12(sp)
     514:	01012f03          	lw	t5,16(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     518:	fff3cd93          	not	s11,t2
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     51c:	00c72703          	lw	a4,12(a4)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     520:	41fddd93          	srai	s11,s11,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     524:	00042603          	lw	a2,0(s0)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     528:	02e12423          	sw	a4,40(sp)
     52c:	07c12703          	lw	a4,124(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     530:	00442683          	lw	a3,4(s0)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     534:	01b3fdb3          	and	s11,t2,s11
     538:	01e702b3          	add	t0,a4,t5
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     53c:	00c42383          	lw	t2,12(s0)
     540:	07212023          	sw	s2,96(sp)
     544:	05812903          	lw	s2,88(sp)
     548:	04812c23          	sw	s0,88(sp)
     54c:	05c12703          	lw	a4,92(sp)
     550:	05012403          	lw	s0,80(sp)
     554:	04912823          	sw	s1,80(sp)
     558:	05412483          	lw	s1,84(sp)
     55c:	08010f93          	addi	t6,sp,128
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     560:	000faf03          	lw	t5,0(t6)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     564:	c0000cb7          	lui	s9,0xc0000
     568:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     56c:	01e40f33          	add	t5,s0,t5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     570:	01bf1f33          	sll	t5,t5,s11
    const int64_t product = (int64_t)value * multiplier;
     574:	02cf1d33          	mulh	s10,t5,a2
    const int64_t nudge = product >= 0 ? half : 1 - half;
     578:	fff00a13          	li	s4,-1
    const int64_t product = (int64_t)value * multiplier;
     57c:	02cf0f33          	mul	t5,t5,a2
    const int64_t nudge = product >= 0 ? half : 1 - half;
     580:	000d4663          	bltz	s10,58c <layer_axi.constprop.0+0x3cc>
     584:	40000cb7          	lui	s9,0x40000
     588:	00000a13          	li	s4,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     58c:	01ec8f33          	add	t5,s9,t5
     590:	019f3cb3          	sltu	s9,t5,s9
     594:	01aa0a33          	add	s4,s4,s10
     598:	014c8a33          	add	s4,s9,s4
     59c:	41fa5c93          	srai	s9,s4,0x1f
     5a0:	001cdc93          	srli	s9,s9,0x1
     5a4:	01ec8f33          	add	t5,s9,t5
     5a8:	019f3cb3          	sltu	s9,t5,s9
     5ac:	014c8cb3          	add	s9,s9,s4
     5b0:	001c9c93          	slli	s9,s9,0x1
     5b4:	01ff5f13          	srli	t5,t5,0x1f
     5b8:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5bc:	01ff5c93          	srli	s9,t5,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     5c0:	01e87a33          	and	s4,a6,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     5c4:	009c8cb3          	add	s9,s9,s1
    return (value >> exponent) + (remainder > threshold);
     5c8:	014cba33          	sltu	s4,s9,s4
     5cc:	41df5f33          	sra	t5,t5,t4
     5d0:	01ea0a33          	add	s4,s4,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     5d4:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     5d8:	014b5463          	bge	s6,s4,5e0 <layer_axi.constprop.0+0x420>
     5dc:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     5e0:	015a5463          	bge	s4,s5,5e8 <layer_axi.constprop.0+0x428>
     5e4:	f8000a13          	li	s4,-128
    return (int8_t)result;
     5e8:	01428023          	sb	s4,0(t0)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5ec:	004faf03          	lw	t5,4(t6)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     5f0:	01412a03          	lw	s4,20(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     5f4:	c0000cb7          	lui	s9,0xc0000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     5f8:	01e90f33          	add	t5,s2,t5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     5fc:	014f1f33          	sll	t5,t5,s4
    const int64_t product = (int64_t)value * multiplier;
     600:	02df1d33          	mulh	s10,t5,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     604:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     608:	fff00a13          	li	s4,-1
    const int64_t product = (int64_t)value * multiplier;
     60c:	02df0f33          	mul	t5,t5,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     610:	000d4663          	bltz	s10,61c <layer_axi.constprop.0+0x45c>
     614:	40000cb7          	lui	s9,0x40000
     618:	00000a13          	li	s4,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     61c:	01ec8f33          	add	t5,s9,t5
     620:	019f3cb3          	sltu	s9,t5,s9
     624:	01aa0a33          	add	s4,s4,s10
     628:	014c8a33          	add	s4,s9,s4
     62c:	41fa5c93          	srai	s9,s4,0x1f
     630:	001cdc93          	srli	s9,s9,0x1
     634:	01ec8f33          	add	t5,s9,t5
     638:	019f3cb3          	sltu	s9,t5,s9
     63c:	014c8cb3          	add	s9,s9,s4
     640:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     644:	01812a03          	lw	s4,24(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     648:	01ff5f13          	srli	t5,t5,0x1f
     64c:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     650:	01ff5c93          	srli	s9,t5,0x1f
     654:	014c8cb3          	add	s9,s9,s4
    const uint32_t remainder = (uint32_t)value & mask;
     658:	01e57a33          	and	s4,a0,t5
    return (value >> exponent) + (remainder > threshold);
     65c:	014cba33          	sltu	s4,s9,s4
     660:	41cf5f33          	sra	t5,t5,t3
     664:	01ea0a33          	add	s4,s4,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     668:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     66c:	014b5463          	bge	s6,s4,674 <layer_axi.constprop.0+0x4b4>
     670:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     674:	015a5463          	bge	s4,s5,67c <layer_axi.constprop.0+0x4bc>
     678:	f8000a13          	li	s4,-128
    return (int8_t)result;
     67c:	014280a3          	sb	s4,1(t0)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     680:	008faf03          	lw	t5,8(t6)
     684:	01c12a03          	lw	s4,28(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     688:	c0000cb7          	lui	s9,0xc0000
     68c:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     690:	01ea0f33          	add	t5,s4,t5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     694:	02012a03          	lw	s4,32(sp)
     698:	014f1f33          	sll	t5,t5,s4
    const int64_t product = (int64_t)value * multiplier;
     69c:	02ef1d33          	mulh	s10,t5,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     6a0:	fff00a13          	li	s4,-1
    const int64_t product = (int64_t)value * multiplier;
     6a4:	02ef0f33          	mul	t5,t5,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     6a8:	000d4663          	bltz	s10,6b4 <layer_axi.constprop.0+0x4f4>
     6ac:	40000cb7          	lui	s9,0x40000
     6b0:	00000a13          	li	s4,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     6b4:	01ec8f33          	add	t5,s9,t5
     6b8:	019f3cb3          	sltu	s9,t5,s9
     6bc:	01aa0a33          	add	s4,s4,s10
     6c0:	014c8a33          	add	s4,s9,s4
     6c4:	41fa5c93          	srai	s9,s4,0x1f
     6c8:	001cdc93          	srli	s9,s9,0x1
     6cc:	01ec8f33          	add	t5,s9,t5
     6d0:	019f3cb3          	sltu	s9,t5,s9
     6d4:	014c8cb3          	add	s9,s9,s4
     6d8:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6dc:	02412a03          	lw	s4,36(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     6e0:	01ff5f13          	srli	t5,t5,0x1f
     6e4:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6e8:	01ff5c93          	srli	s9,t5,0x1f
     6ec:	014c8cb3          	add	s9,s9,s4
    const uint32_t remainder = (uint32_t)value & mask;
     6f0:	01e5fa33          	and	s4,a1,t5
    return (value >> exponent) + (remainder > threshold);
     6f4:	014cba33          	sltu	s4,s9,s4
     6f8:	406f5f33          	sra	t5,t5,t1
     6fc:	01ea0a33          	add	s4,s4,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     700:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     704:	014b5463          	bge	s6,s4,70c <layer_axi.constprop.0+0x54c>
     708:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     70c:	015a5463          	bge	s4,s5,714 <layer_axi.constprop.0+0x554>
     710:	f8000a13          	li	s4,-128
    return (int8_t)result;
     714:	01428123          	sb	s4,2(t0)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     718:	00cfaf03          	lw	t5,12(t6)
     71c:	02812a03          	lw	s4,40(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     720:	c0000cb7          	lui	s9,0xc0000
     724:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     728:	01ea0f33          	add	t5,s4,t5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     72c:	02c12a03          	lw	s4,44(sp)
     730:	014f1f33          	sll	t5,t5,s4
    const int64_t product = (int64_t)value * multiplier;
     734:	027f1d33          	mulh	s10,t5,t2
    const int64_t nudge = product >= 0 ? half : 1 - half;
     738:	fff00a13          	li	s4,-1
    const int64_t product = (int64_t)value * multiplier;
     73c:	027f0f33          	mul	t5,t5,t2
    const int64_t nudge = product >= 0 ? half : 1 - half;
     740:	000d4663          	bltz	s10,74c <layer_axi.constprop.0+0x58c>
     744:	40000cb7          	lui	s9,0x40000
     748:	00000a13          	li	s4,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     74c:	01ec8f33          	add	t5,s9,t5
     750:	019f3cb3          	sltu	s9,t5,s9
     754:	01aa0a33          	add	s4,s4,s10
     758:	014c8a33          	add	s4,s9,s4
     75c:	41fa5c93          	srai	s9,s4,0x1f
     760:	001cdc93          	srli	s9,s9,0x1
     764:	01ec8f33          	add	t5,s9,t5
     768:	019f3cb3          	sltu	s9,t5,s9
     76c:	014c8cb3          	add	s9,s9,s4
     770:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     774:	03012a03          	lw	s4,48(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     778:	01ff5f13          	srli	t5,t5,0x1f
     77c:	01ec8f33          	add	t5,s9,t5
    const uint32_t threshold = (mask >> 1) + (value < 0);
     780:	01ff5c93          	srli	s9,t5,0x1f
     784:	014c8cb3          	add	s9,s9,s4
    const uint32_t remainder = (uint32_t)value & mask;
     788:	01e7fa33          	and	s4,a5,t5
    return (value >> exponent) + (remainder > threshold);
     78c:	014cba33          	sltu	s4,s9,s4
     790:	411f5f33          	sra	t5,t5,a7
     794:	01ea0a33          	add	s4,s4,t5
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     798:	f80a0a13          	addi	s4,s4,-128
    if (result > VWW_ACT_MAX) {
     79c:	014b5463          	bge	s6,s4,7a4 <layer_axi.constprop.0+0x5e4>
     7a0:	07f00a13          	li	s4,127
    if (result < VWW_ACT_MIN) {
     7a4:	015a5463          	bge	s4,s5,7ac <layer_axi.constprop.0+0x5ec>
     7a8:	f8000a13          	li	s4,-128
    return (int8_t)result;
     7ac:	014281a3          	sb	s4,3(t0)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     7b0:	010f8f93          	addi	t6,t6,16
     7b4:	0c010f13          	addi	t5,sp,192
     7b8:	01028293          	addi	t0,t0,16
     7bc:	dbef92e3          	bne	t6,t5,560 <layer_axi.constprop.0+0x3a0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     7c0:	06012903          	lw	s2,96(sp)
     7c4:	05812403          	lw	s0,88(sp)
     7c8:	05012483          	lw	s1,80(sp)
     7cc:	b0002673          	csrr	a2,mcycle
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     7d0:	01012703          	lw	a4,16(sp)
            }
#endif
        }
#ifdef VWW_PROFILE_PHASES
        const uint32_t end = phase_cycle();
        phase_cycles.weight_load += wait_start - weight_start;
     7d4:	0049a783          	lw	a5,4(s3)
        phase_cycles.start_wait += read_start - wait_start;
     7d8:	0089a583          	lw	a1,8(s3)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     7dc:	00470713          	addi	a4,a4,4
     7e0:	00e12823          	sw	a4,16(sp)
     7e4:	00c12703          	lw	a4,12(sp)
        phase_cycles.accumulator_read += requantize_start - read_start;
     7e8:	04412503          	lw	a0,68(sp)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     7ec:	00448493          	addi	s1,s1,4
     7f0:	01070713          	addi	a4,a4,16
     7f4:	00e12623          	sw	a4,12(sp)
        phase_cycles.weight_load += wait_start - weight_start;
     7f8:	04812703          	lw	a4,72(sp)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     7fc:	01040413          	addi	s0,s0,16
     800:	02090913          	addi	s2,s2,32
        phase_cycles.weight_load += wait_start - weight_start;
     804:	40e787b3          	sub	a5,a5,a4
     808:	03c12703          	lw	a4,60(sp)
     80c:	00e787b3          	add	a5,a5,a4
        phase_cycles.start_wait += read_start - wait_start;
     810:	40e585b3          	sub	a1,a1,a4
        phase_cycles.weight_load += wait_start - weight_start;
     814:	00f9a223          	sw	a5,4(s3)
        phase_cycles.accumulator_read += requantize_start - read_start;
     818:	00c9a703          	lw	a4,12(s3)
        phase_cycles.requantize += end - requantize_start;
#ifdef VWW_HYBRID
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     81c:	04012783          	lw	a5,64(sp)
        phase_cycles.accumulator_read += requantize_start - read_start;
     820:	00e50733          	add	a4,a0,a4
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     824:	00c7a683          	lw	a3,12(a5)
        phase_cycles.start_wait += read_start - wait_start;
     828:	03412503          	lw	a0,52(sp)
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     82c:	04c12783          	lw	a5,76(sp)
        phase_cycles.start_wait += read_start - wait_start;
     830:	00a585b3          	add	a1,a1,a0
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     834:	40f686b3          	sub	a3,a3,a5
        phase_cycles.requantize += end - requantize_start;
     838:	04412503          	lw	a0,68(sp)
     83c:	0109a783          	lw	a5,16(s3)
        phase_cycles.start_wait += read_start - wait_start;
     840:	00b9a423          	sw	a1,8(s3)
        phase_cycles.requantize += end - requantize_start;
     844:	40a787b3          	sub	a5,a5,a0
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     848:	03412503          	lw	a0,52(sp)
        phase_cycles.requantize += end - requantize_start;
     84c:	00c787b3          	add	a5,a5,a2
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     850:	04012603          	lw	a2,64(sp)
        phase_cycles.accumulator_read += requantize_start - read_start;
     854:	40a70733          	sub	a4,a4,a0
     858:	00e9a623          	sw	a4,12(s3)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     85c:	01012703          	lw	a4,16(sp)
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     860:	00a686b3          	add	a3,a3,a0
        phase_cycles.requantize += end - requantize_start;
     864:	00f9a823          	sw	a5,16(s3)
        wait->accelerator_cycles += read_start - accelerator_poll_start;
     868:	00d62623          	sw	a3,12(a2)
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     86c:	01300793          	li	a5,19
     870:	a8f71ee3          	bne	a4,a5,30c <layer_axi.constprop.0+0x14c>
     874:	0e012b03          	lw	s6,224(sp)
     878:	0dc12b83          	lw	s7,220(sp)
     87c:	0d812c03          	lw	s8,216(sp)
     880:	0d412c83          	lw	s9,212(sp)
     884:	0d012d03          	lw	s10,208(sp)
     888:	0cc12d83          	lw	s11,204(sp)
#endif
#endif
    }
    return polls;
}
     88c:	0fc12083          	lw	ra,252(sp)
     890:	0f812403          	lw	s0,248(sp)
     894:	03812503          	lw	a0,56(sp)
     898:	0f412483          	lw	s1,244(sp)
     89c:	0f012903          	lw	s2,240(sp)
     8a0:	0ec12983          	lw	s3,236(sp)
     8a4:	0e812a03          	lw	s4,232(sp)
     8a8:	0e412a83          	lw	s5,228(sp)
     8ac:	10010113          	addi	sp,sp,256
     8b0:	00008067          	ret
           ((uint32_t)(uint8_t)second << 8) |
     8b4:	00894683          	lbu	a3,8(s2)
           ((uint32_t)(uint8_t)third << 16) |
     8b8:	01094603          	lbu	a2,16(s2)
    return (uint32_t)(uint8_t)first |
     8bc:	00094583          	lbu	a1,0(s2)
            const uint32_t weight_word = weight_bank_first[bank];
     8c0:	00003737          	lui	a4,0x3
           ((uint32_t)(uint8_t)third << 16) |
     8c4:	01061613          	slli	a2,a2,0x10
            const uint32_t weight_word = weight_bank_first[bank];
     8c8:	d2c70713          	addi	a4,a4,-724 # 2d2c <weight_bank_first>
           ((uint32_t)(uint8_t)second << 8) |
     8cc:	00869693          	slli	a3,a3,0x8
     8d0:	00c6e6b3          	or	a3,a3,a2
            const uint32_t weight_word = weight_bank_first[bank];
     8d4:	00e78733          	add	a4,a5,a4
     8d8:	00074703          	lbu	a4,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     8dc:	00b6e6b3          	or	a3,a3,a1
           ((uint32_t)(uint8_t)fourth << 24);
     8e0:	01894583          	lbu	a1,24(s2)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     8e4:	00271713          	slli	a4,a4,0x2
     8e8:	f0000637          	lui	a2,0xf0000
           ((uint32_t)(uint8_t)fourth << 24);
     8ec:	01859593          	slli	a1,a1,0x18
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     8f0:	00c70833          	add	a6,a4,a2
           ((uint32_t)(uint8_t)third << 16) |
     8f4:	00b6e6b3          	or	a3,a3,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     8f8:	00d82023          	sw	a3,0(a6)
           ((uint32_t)(uint8_t)second << 8) |
     8fc:	00994683          	lbu	a3,9(s2)
           ((uint32_t)(uint8_t)third << 16) |
     900:	01194583          	lbu	a1,17(s2)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     904:	00080513          	mv	a0,a6
           ((uint32_t)(uint8_t)second << 8) |
     908:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     90c:	01059593          	slli	a1,a1,0x10
    return (uint32_t)(uint8_t)first |
     910:	00194803          	lbu	a6,1(s2)
           ((uint32_t)(uint8_t)second << 8) |
     914:	00b6e6b3          	or	a3,a3,a1
           ((uint32_t)(uint8_t)fourth << 24);
     918:	01994583          	lbu	a1,25(s2)
           ((uint32_t)(uint8_t)second << 8) |
     91c:	0106e6b3          	or	a3,a3,a6
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     920:	00050813          	mv	a6,a0
           ((uint32_t)(uint8_t)fourth << 24);
     924:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     928:	00b6e6b3          	or	a3,a3,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     92c:	00d52223          	sw	a3,4(a0)
           ((uint32_t)(uint8_t)second << 8) |
     930:	00a94683          	lbu	a3,10(s2)
           ((uint32_t)(uint8_t)third << 16) |
     934:	01294583          	lbu	a1,18(s2)
    return (uint32_t)(uint8_t)first |
     938:	00294503          	lbu	a0,2(s2)
           ((uint32_t)(uint8_t)second << 8) |
     93c:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     940:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     944:	00b6e6b3          	or	a3,a3,a1
           ((uint32_t)(uint8_t)fourth << 24);
     948:	01a94583          	lbu	a1,26(s2)
           ((uint32_t)(uint8_t)second << 8) |
     94c:	00a6e6b3          	or	a3,a3,a0
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     950:	00080513          	mv	a0,a6
           ((uint32_t)(uint8_t)fourth << 24);
     954:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     958:	00b6e6b3          	or	a3,a3,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     95c:	00d82423          	sw	a3,8(a6)
           ((uint32_t)(uint8_t)second << 8) |
     960:	00b94683          	lbu	a3,11(s2)
           ((uint32_t)(uint8_t)third << 16) |
     964:	01394583          	lbu	a1,19(s2)
    return (uint32_t)(uint8_t)first |
     968:	00394803          	lbu	a6,3(s2)
           ((uint32_t)(uint8_t)second << 8) |
     96c:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     970:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     974:	00b6e6b3          	or	a3,a3,a1
           ((uint32_t)(uint8_t)fourth << 24);
     978:	01b94583          	lbu	a1,27(s2)
           ((uint32_t)(uint8_t)second << 8) |
     97c:	0106e6b3          	or	a3,a3,a6
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     980:	00050813          	mv	a6,a0
           ((uint32_t)(uint8_t)fourth << 24);
     984:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     988:	00b6e6b3          	or	a3,a3,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     98c:	00d52623          	sw	a3,12(a0)
           ((uint32_t)(uint8_t)second << 8) |
     990:	00c94683          	lbu	a3,12(s2)
           ((uint32_t)(uint8_t)third << 16) |
     994:	01494583          	lbu	a1,20(s2)
    return (uint32_t)(uint8_t)first |
     998:	00494503          	lbu	a0,4(s2)
           ((uint32_t)(uint8_t)second << 8) |
     99c:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     9a0:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     9a4:	00b6e6b3          	or	a3,a3,a1
           ((uint32_t)(uint8_t)fourth << 24);
     9a8:	01c94583          	lbu	a1,28(s2)
           ((uint32_t)(uint8_t)second << 8) |
     9ac:	00a6e6b3          	or	a3,a3,a0
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     9b0:	00080513          	mv	a0,a6
           ((uint32_t)(uint8_t)fourth << 24);
     9b4:	01859593          	slli	a1,a1,0x18
           ((uint32_t)(uint8_t)third << 16) |
     9b8:	00b6e6b3          	or	a3,a3,a1
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     9bc:	00d82823          	sw	a3,16(a6)
           ((uint32_t)(uint8_t)second << 8) |
     9c0:	00d94683          	lbu	a3,13(s2)
           ((uint32_t)(uint8_t)third << 16) |
     9c4:	01594583          	lbu	a1,21(s2)
    return (uint32_t)(uint8_t)first |
     9c8:	00594803          	lbu	a6,5(s2)
           ((uint32_t)(uint8_t)second << 8) |
     9cc:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     9d0:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     9d4:	00b6e6b3          	or	a3,a3,a1
     9d8:	0106e6b3          	or	a3,a3,a6
           ((uint32_t)(uint8_t)fourth << 24);
     9dc:	01d94803          	lbu	a6,29(s2)
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     9e0:	00050593          	mv	a1,a0
     9e4:	00050713          	mv	a4,a0
           ((uint32_t)(uint8_t)fourth << 24);
     9e8:	01881613          	slli	a2,a6,0x18
           ((uint32_t)(uint8_t)third << 16) |
     9ec:	00c6e6b3          	or	a3,a3,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     9f0:	00d52a23          	sw	a3,20(a0)
           ((uint32_t)(uint8_t)second << 8) |
     9f4:	00e94683          	lbu	a3,14(s2)
           ((uint32_t)(uint8_t)third << 16) |
     9f8:	01694603          	lbu	a2,22(s2)
    return (uint32_t)(uint8_t)first |
     9fc:	00694503          	lbu	a0,6(s2)
           ((uint32_t)(uint8_t)second << 8) |
     a00:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     a04:	01061613          	slli	a2,a2,0x10
           ((uint32_t)(uint8_t)second << 8) |
     a08:	00c6e6b3          	or	a3,a3,a2
           ((uint32_t)(uint8_t)fourth << 24);
     a0c:	01e94603          	lbu	a2,30(s2)
           ((uint32_t)(uint8_t)second << 8) |
     a10:	00a6e6b3          	or	a3,a3,a0
           ((uint32_t)(uint8_t)fourth << 24);
     a14:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     a18:	00c6e6b3          	or	a3,a3,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     a1c:	00d5ac23          	sw	a3,24(a1)
           ((uint32_t)(uint8_t)second << 8) |
     a20:	00f94683          	lbu	a3,15(s2)
           ((uint32_t)(uint8_t)third << 16) |
     a24:	01794583          	lbu	a1,23(s2)
    return (uint32_t)(uint8_t)first |
     a28:	00794503          	lbu	a0,7(s2)
           ((uint32_t)(uint8_t)fourth << 24);
     a2c:	01f94603          	lbu	a2,31(s2)
           ((uint32_t)(uint8_t)second << 8) |
     a30:	00869693          	slli	a3,a3,0x8
           ((uint32_t)(uint8_t)third << 16) |
     a34:	01059593          	slli	a1,a1,0x10
           ((uint32_t)(uint8_t)second << 8) |
     a38:	00b6e6b3          	or	a3,a3,a1
     a3c:	00a6e6b3          	or	a3,a3,a0
           ((uint32_t)(uint8_t)fourth << 24);
     a40:	01861613          	slli	a2,a2,0x18
           ((uint32_t)(uint8_t)third << 16) |
     a44:	00c6e6b3          	or	a3,a3,a2
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     a48:	00d72e23          	sw	a3,28(a4)
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
     a4c:	8ddff06f          	j	328 <layer_axi.constprop.0+0x168>

static uint32_t copy_dma_words(uintptr_t source, uintptr_t destination, uint32_t words,
                               uint32_t *wait_cycles) {
    const uint32_t config = ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_SRC_LSB) |
                            ((uint32_t)DMA_TYPE_INC_WORD << DMA_CONF_DST_LSB) | words;
    neorv32_dma_irq_ack();
     a50:	00a12623          	sw	a0,12(sp)
     a54:	2e5000ef          	jal	1538 <neorv32_dma_irq_ack>
    if (neorv32_dma_program((uint32_t)source, (uint32_t)destination, config) != 0) {
     a58:	00c12503          	lw	a0,12(sp)
     a5c:	f0000637          	lui	a2,0xf0000
     a60:	f00005b7          	lui	a1,0xf0000
     a64:	00860613          	addi	a2,a2,8 # f0000008 <__crt0_stack_top+0x6fffe008>
     a68:	01058593          	addi	a1,a1,16 # f0000010 <__crt0_stack_top+0x6fffe010>
     a6c:	2e5000ef          	jal	1550 <neorv32_dma_program>
     a70:	00050a63          	beqz	a0,a84 <layer_axi.constprop.0+0x8c4>
            return 0;
     a74:	02012c23          	sw	zero,56(sp)
     a78:	e15ff06f          	j	88c <layer_axi.constprop.0+0x6cc>
     a7c:	02012c23          	sw	zero,56(sp)
     a80:	df5ff06f          	j	874 <layer_axi.constprop.0+0x6b4>
        return 0;
    }
    neorv32_dma_start();
     a84:	321000ef          	jal	15a4 <neorv32_dma_start>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a88:	b0002af3          	csrr	s5,mcycle
    const uint32_t start = poll_cycle();
    for (uint32_t count = 1; count <= 16384; ++count) {
     a8c:	00004937          	lui	s2,0x4
     a90:	00190913          	addi	s2,s2,1 # 4001 <__neorv32_rom_size+0x1>
     a94:	00100413          	li	s0,1
        const int status = neorv32_dma_status();
        if (status == DMA_STATUS_DONE) {
     a98:	00200993          	li	s3,2
            *wait_cycles += poll_cycle() - start;
            return count;
        }
        if (status == DMA_STATUS_ERROR) {
     a9c:	fff00a13          	li	s4,-1
     aa0:	0100006f          	j	ab0 <layer_axi.constprop.0+0x8f0>
    for (uint32_t count = 1; count <= 16384; ++count) {
     aa4:	00140413          	addi	s0,s0,1
        if (status == DMA_STATUS_ERROR) {
     aa8:	fd4506e3          	beq	a0,s4,a74 <layer_axi.constprop.0+0x8b4>
    for (uint32_t count = 1; count <= 16384; ++count) {
     aac:	fd2404e3          	beq	s0,s2,a74 <layer_axi.constprop.0+0x8b4>
        const int status = neorv32_dma_status();
     ab0:	309000ef          	jal	15b8 <neorv32_dma_status>
        if (status == DMA_STATUS_DONE) {
     ab4:	ff3518e3          	bne	a0,s3,aa4 <layer_axi.constprop.0+0x8e4>
     ab8:	0f612023          	sw	s6,224(sp)
     abc:	0d712e23          	sw	s7,220(sp)
     ac0:	0d812c23          	sw	s8,216(sp)
     ac4:	0d912a23          	sw	s9,212(sp)
     ac8:	0da12823          	sw	s10,208(sp)
     acc:	0db12623          	sw	s11,204(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     ad0:	b0002673          	csrr	a2,mcycle
            *wait_cycles += poll_cycle() - start;
     ad4:	04012783          	lw	a5,64(sp)
        wait->dma_polls += polls;
     ad8:	04012703          	lw	a4,64(sp)
     adc:	0087a783          	lw	a5,8(a5)
     ae0:	00472683          	lw	a3,4(a4)
        ++wait->dma_jobs;
     ae4:	00072703          	lw	a4,0(a4)
     ae8:	415787b3          	sub	a5,a5,s5
     aec:	00c787b3          	add	a5,a5,a2
     af0:	04012603          	lw	a2,64(sp)
        wait->dma_polls += polls;
     af4:	008686b3          	add	a3,a3,s0
        ++wait->dma_jobs;
     af8:	00170713          	addi	a4,a4,1
     afc:	00f62423          	sw	a5,8(a2)
        wait->dma_polls += polls;
     b00:	00d62223          	sw	a3,4(a2)
        ++wait->dma_jobs;
     b04:	00e62023          	sw	a4,0(a2)
     b08:	f60ff06f          	j	268 <layer_axi.constprop.0+0xa8>

00000b0c <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     b0c:	fc010113          	addi	sp,sp,-64
     b10:	03712023          	sw	s7,32(sp)
     b14:	01812e23          	sw	s8,28(sp)
     b18:	01912c23          	sw	s9,24(sp)
     b1c:	01a12a23          	sw	s10,20(sp)
     b20:	01b12823          	sw	s11,16(sp)
     b24:	02812e23          	sw	s0,60(sp)
     b28:	02912c23          	sw	s1,56(sp)
     b2c:	03212a23          	sw	s2,52(sp)
     b30:	03312823          	sw	s3,48(sp)
     b34:	03412623          	sw	s4,44(sp)
     b38:	03512423          	sw	s5,40(sp)
     b3c:	03612223          	sw	s6,36(sp)
     b40:	85418f13          	addi	t5,gp,-1964 # 80000054 <input_block>
     b44:	8b418b93          	addi	s7,gp,-1868 # 800000b4 <__neorv32_rte_vector_lut>
     b48:	00000f93          	li	t6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     b4c:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     b50:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     b54:	f8000c13          	li	s8,-128
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     b58:	00a12623          	sw	a0,12(sp)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     b5c:	000037b7          	lui	a5,0x3
     b60:	aac78693          	addi	a3,a5,-1364 # 2aac <vww_weights>
     b64:	000037b7          	lui	a5,0x3
     b68:	a5c78e93          	addi	t4,a5,-1444 # 2a5c <vww_shift>
     b6c:	00c12783          	lw	a5,12(sp)
                acc += (int32_t)a[k] * weights[k];
     b70:	000f0b03          	lb	s6,0(t5)
     b74:	001f0a83          	lb	s5,1(t5)
     b78:	002f0a03          	lb	s4,2(t5)
     b7c:	003f0983          	lb	s3,3(t5)
     b80:	004f0903          	lb	s2,4(t5)
     b84:	005f0483          	lb	s1,5(t5)
     b88:	006f0403          	lb	s0,6(t5)
     b8c:	007f0383          	lb	t2,7(t5)
     b90:	01f78e33          	add	t3,a5,t6
     b94:	000037b7          	lui	a5,0x3
     b98:	87418893          	addi	a7,gp,-1932 # 80000074 <corrected_bias>
     b9c:	a6c78313          	addi	t1,a5,-1428 # 2a6c <vww_multiplier>
     ba0:	01e12223          	sw	t5,4(sp)
     ba4:	01f12423          	sw	t6,8(sp)
     ba8:	00068583          	lb	a1,0(a3)
     bac:	00168783          	lb	a5,1(a3)
     bb0:	00268803          	lb	a6,2(a3)
     bb4:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     bb8:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     bbc:	00368603          	lb	a2,3(a3)
     bc0:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     bc4:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     bc8:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     bcc:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     bd0:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     bd4:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     bd8:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     bdc:	00a585b3          	add	a1,a1,a0
     be0:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     be4:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     be8:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     bec:	03480833          	mul	a6,a6,s4
     bf0:	00b787b3          	add	a5,a5,a1
     bf4:	ffe68583          	lb	a1,-2(a3)
     bf8:	03360633          	mul	a2,a2,s3
     bfc:	00f80833          	add	a6,a6,a5
     c00:	fff68783          	lb	a5,-1(a3)
     c04:	032f0f33          	mul	t5,t5,s2
     c08:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     c0c:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     c10:	02950533          	mul	a0,a0,s1
     c14:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     c18:	fff84613          	not	a2,a6
     c1c:	41f65613          	srai	a2,a2,0x1f
     c20:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     c24:	028585b3          	mul	a1,a1,s0
     c28:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     c2c:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     c30:	027787b3          	mul	a5,a5,t2
     c34:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     c38:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     c3c:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     c40:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     c44:	00085a63          	bgez	a6,c58 <layer_sw.constprop.0+0x14c>
     c48:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     c4c:	01ed1533          	sll	a0,s10,t5
     c50:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     c54:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     c58:	00032583          	lw	a1,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     c5c:	00430313          	addi	t1,t1,4
    const int64_t product = (int64_t)value * multiplier;
     c60:	02b79633          	mulh	a2,a5,a1
     c64:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     c68:	00064663          	bltz	a2,c74 <layer_sw.constprop.0+0x168>
     c6c:	40000737          	lui	a4,0x40000
     c70:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     c74:	00f707b3          	add	a5,a4,a5
     c78:	00e7b733          	sltu	a4,a5,a4
     c7c:	00cf8633          	add	a2,t6,a2
     c80:	00c705b3          	add	a1,a4,a2
     c84:	41f5d613          	srai	a2,a1,0x1f
     c88:	00165613          	srli	a2,a2,0x1
     c8c:	00f607b3          	add	a5,a2,a5
     c90:	00c7b633          	sltu	a2,a5,a2
     c94:	00b60633          	add	a2,a2,a1
     c98:	01f7d713          	srli	a4,a5,0x1f
     c9c:	00161613          	slli	a2,a2,0x1
     ca0:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     ca4:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     ca8:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     cac:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     cb0:	41e75733          	sra	a4,a4,t5
     cb4:	00a7b7b3          	sltu	a5,a5,a0
     cb8:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     cbc:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     cc0:	00fcd463          	bge	s9,a5,cc8 <layer_sw.constprop.0+0x1bc>
     cc4:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     cc8:	0187d463          	bge	a5,s8,cd0 <layer_sw.constprop.0+0x1c4>
     ccc:	f8000793          	li	a5,-128
    return (int8_t)result;
     cd0:	00fe0023          	sb	a5,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     cd4:	001e0e13          	addi	t3,t3,1
     cd8:	ed7898e3          	bne	a7,s7,ba8 <layer_sw.constprop.0+0x9c>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     cdc:	00812f83          	lw	t6,8(sp)
     ce0:	00412f03          	lw	t5,4(sp)
     ce4:	04000793          	li	a5,64
     ce8:	010f8f93          	addi	t6,t6,16
     cec:	008f0f13          	addi	t5,t5,8
     cf0:	e6ff96e3          	bne	t6,a5,b5c <layer_sw.constprop.0+0x50>
}
     cf4:	03c12403          	lw	s0,60(sp)
     cf8:	03812483          	lw	s1,56(sp)
     cfc:	03412903          	lw	s2,52(sp)
     d00:	03012983          	lw	s3,48(sp)
     d04:	02c12a03          	lw	s4,44(sp)
     d08:	02812a83          	lw	s5,40(sp)
     d0c:	02412b03          	lw	s6,36(sp)
     d10:	02012b83          	lw	s7,32(sp)
     d14:	01c12c03          	lw	s8,28(sp)
     d18:	01812c83          	lw	s9,24(sp)
     d1c:	01412d03          	lw	s10,20(sp)
     d20:	01012d83          	lw	s11,16(sp)
     d24:	04010113          	addi	sp,sp,64
     d28:	00008067          	ret

00000d2c <main>:
    neorv32_uart0_printf("VWW_ERROR,HYBRID_%s,%u,%u\n", reason, block, method);
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    return 1;
}

int main(void) {
     d2c:	e2010113          	addi	sp,sp,-480
    struct transport_times methods[2] = {{.total.min = UINT32_MAX, .hash = FNV_OFFSET},
     d30:	07c00613          	li	a2,124
     d34:	00000593          	li	a1,0
     d38:	0a010513          	addi	a0,sp,160
int main(void) {
     d3c:	1c112e23          	sw	ra,476(sp)
     d40:	1c812c23          	sw	s0,472(sp)
     d44:	1d212823          	sw	s2,464(sp)
    struct transport_times methods[2] = {{.total.min = UINT32_MAX, .hash = FNV_OFFSET},
     d48:	811ca437          	lui	s0,0x811ca
     d4c:	70c010ef          	jal	2458 <memset>
     d50:	fff00793          	li	a5,-1
     d54:	dc540913          	addi	s2,s0,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
     d58:	0af12223          	sw	a5,164(sp)
     d5c:	0ef12223          	sw	a5,228(sp)
     d60:	0d212e23          	sw	s2,220(sp)
     d64:	11212e23          	sw	s2,284(sp)
                                         {.total.min = UINT32_MAX, .hash = FNV_OFFSET}};
    uint32_t packed_inputs[2][BLOCK_INPUTS / 4U];
    int8_t references[2][BLOCK_OUTPUTS];
    uint32_t reference_hash = FNV_OFFSET;
    uint32_t packing_cycles = 0;
    neorv32_rte_setup();
     d68:	174010ef          	jal	1edc <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     d6c:	000055b7          	lui	a1,0x5
     d70:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     d74:	00000613          	li	a2,0
     d78:	fff50537          	lui	a0,0xfff50
     d7c:	214010ef          	jal	1f90 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     d80:	00100793          	li	a5,1
     d84:	3207b073          	csrc	mcountinhibit,a5
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
    if (neorv32_dma_available() == 0) {
     d88:	788000ef          	jal	1510 <neorv32_dma_available>
     d8c:	68050e63          	beqz	a0,1428 <main+0x6fc>
     d90:	1d312623          	sw	s3,460(sp)
     d94:	1d512223          	sw	s5,452(sp)
     d98:	1b712e23          	sw	s7,444(sp)
     d9c:	1bb12623          	sw	s11,428(sp)
        return report_transport_error("DMA", 0, 0);
    }
    neorv32_dma_enable();
     da0:	1c912a23          	sw	s1,468(sp)
     da4:	1d412423          	sw	s4,456(sp)
     da8:	1d612023          	sw	s6,448(sp)
     dac:	1b812c23          	sw	s8,440(sp)
     db0:	1b912a23          	sw	s9,436(sp)
     db4:	1ba12823          	sw	s10,432(sp)
     db8:	76c000ef          	jal	1524 <neorv32_dma_enable>
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     dbc:	00007537          	lui	a0,0x7
     dc0:	ffffe5b7          	lui	a1,0xffffe
     dc4:	00006637          	lui	a2,0x6
     dc8:	000056b7          	lui	a3,0x5
     dcc:	00006737          	lui	a4,0x6
     dd0:	87418793          	addi	a5,gp,-1932 # 80000074 <corrected_bias>
     dd4:	b5850513          	addi	a0,a0,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     dd8:	c5658593          	addi	a1,a1,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     ddc:	cf360613          	addi	a2,a2,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     de0:	cc668693          	addi	a3,a3,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     de4:	05e70713          	addi	a4,a4,94 # 605e <__neorv32_rom_size+0x205e>
     de8:	000078b7          	lui	a7,0x7
     dec:	eed88893          	addi	a7,a7,-275 # 6eed <__neorv32_rom_size+0x2eed>
     df0:	00005f37          	lui	t5,0x5
     df4:	ffffeeb7          	lui	t4,0xffffe
     df8:	ffffbe37          	lui	t3,0xffffb
     dfc:	0000a337          	lui	t1,0xa
     e00:	ffffa837          	lui	a6,0xffffa
     e04:	00a7a023          	sw	a0,0(a5)
     e08:	00b7a223          	sw	a1,4(a5)
     e0c:	ffffc537          	lui	a0,0xffffc
     e10:	000065b7          	lui	a1,0x6
     e14:	00c7a423          	sw	a2,8(a5)
     e18:	00d7a623          	sw	a3,12(a5)
     e1c:	0000a637          	lui	a2,0xa
     e20:	ffff56b7          	lui	a3,0xffff5
     e24:	00e7a823          	sw	a4,16(a5)
     e28:	00001737          	lui	a4,0x1
     e2c:	12ef0f13          	addi	t5,t5,302 # 512e <__neorv32_rom_size+0x112e>
     e30:	adae8e93          	addi	t4,t4,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     e34:	3c9e0e13          	addi	t3,t3,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     e38:	c7030313          	addi	t1,t1,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     e3c:	5c180813          	addi	a6,a6,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     e40:	55750513          	addi	a0,a0,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     e44:	ab458593          	addi	a1,a1,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     e48:	c2360613          	addi	a2,a2,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     e4c:	2ab68693          	addi	a3,a3,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     e50:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x679>
     e54:	0117aa23          	sw	a7,20(a5)
    prepare_bias();

    for (uint32_t step = 0; step <= VWW_BLOCKS; ++step) {
        if (step < VWW_BLOCKS) {
     e58:	3c6efab7          	lui	s5,0x3c6ef
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     e5c:	01e7ac23          	sw	t5,24(a5)
     e60:	85418d93          	addi	s11,gp,-1964 # 80000054 <input_block>
     e64:	01d7ae23          	sw	t4,28(a5)
     e68:	03c7a023          	sw	t3,32(a5)
     e6c:	0267a223          	sw	t1,36(a5)
     e70:	0307a423          	sw	a6,40(a5)
     e74:	02a7a623          	sw	a0,44(a5)
     e78:	02b7a823          	sw	a1,48(a5)
     e7c:	02c7aa23          	sw	a2,52(a5)
     e80:	02d7ac23          	sw	a3,56(a5)
     e84:	02e7ae23          	sw	a4,60(a5)
    for (uint32_t step = 0; step <= VWW_BLOCKS; ++step) {
     e88:	00000993          	li	s3,0
    uint32_t packing_cycles = 0;
     e8c:	04012823          	sw	zero,80(sp)
        if (step < VWW_BLOCKS) {
     e90:	35fa8a93          	addi	s5,s5,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     e94:	00000b93          	li	s7,0
     e98:	01000793          	li	a5,16
     e9c:	0a010493          	addi	s1,sp,160
                const int8_t *const a = input_block + 4U * word;
                packed[word] = pack4(a[0], a[1], a[2], a[3]);
            }
            packing_cycles += phase_cycle() - pack_start;
        }
        for (uint32_t method = 0; method < 2; ++method) {
     ea0:	10010c13          	addi	s8,sp,256
     ea4:	00f00a13          	li	s4,15
        if (step < VWW_BLOCKS) {
     ea8:	14f99063          	bne	s3,a5,fe8 <main+0x2bc>
            // Offset the two streams so neighboring invocations use different pixels.
            if (step < method || step - method == VWW_BLOCKS) {
     eac:	01000793          	li	a5,16
     eb0:	00100b13          	li	s6,1
     eb4:	06010413          	addi	s0,sp,96
     eb8:	3afa1263          	bne	s4,a5,125c <main+0x530>
    for (uint32_t step = 0; step <= VWW_BLOCKS; ++step) {
     ebc:	032cc7b7          	lui	a5,0x32cc
     ec0:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
     ec4:	00198993          	addi	s3,s3,1
     ec8:	01100713          	li	a4,17
     ecc:	004b8b93          	addi	s7,s7,4
     ed0:	00fa8ab3          	add	s5,s5,a5
     ed4:	fce992e3          	bne	s3,a4,e98 <main+0x16c>
                stats->mismatches += reference[i] != output_axi[i];
                stats->hash = hash_byte(stats->hash, output_axi[i]);
            }
        }
    }
    neorv32_uart0_printf("VWW_HYBRID_REF,%u,%u,%u,%u\n", VWW_BLOCKS, VWW_BLOCKS * BLOCK_OUTPUTS,
     ed8:	05012783          	lw	a5,80(sp)
     edc:	000025b7          	lui	a1,0x2
     ee0:	00090713          	mv	a4,s2
     ee4:	6b458593          	addi	a1,a1,1716 # 26b4 <__fini_array_end+0x2c>
     ee8:	40000693          	li	a3,1024
     eec:	01000613          	li	a2,16
     ef0:	fff50537          	lui	a0,0xfff50
     ef4:	00002937          	lui	s2,0x2
     ef8:	524010ef          	jal	241c <neorv32_uart_printf>
                         reference_hash, packing_cycles);
    for (uint32_t method = 0; method < 2; ++method) {
        const struct transport_times *const stats = &methods[method];
        neorv32_uart0_printf("VWW_HYBRID,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     efc:	6d090913          	addi	s2,s2,1744 # 26d0 <__fini_array_end+0x48>
    for (uint32_t method = 0; method < 2; ++method) {
     f00:	00000413          	li	s0,0
     f04:	00100993          	li	s3,1
        neorv32_uart0_printf("VWW_HYBRID,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     f08:	0104a683          	lw	a3,16(s1)
     f0c:	00c4a703          	lw	a4,12(s1)
     f10:	0304a783          	lw	a5,48(s1)
     f14:	00d12623          	sw	a3,12(sp)
     f18:	00e12423          	sw	a4,8(sp)
     f1c:	00f12223          	sw	a5,4(sp)
     f20:	0084a683          	lw	a3,8(s1)
     f24:	0344a703          	lw	a4,52(s1)
     f28:	0244a783          	lw	a5,36(s1)
     f2c:	00d12023          	sw	a3,0(sp)
     f30:	02e12623          	sw	a4,44(sp)
     f34:	02f12423          	sw	a5,40(sp)
     f38:	0204a683          	lw	a3,32(s1)
     f3c:	0284a703          	lw	a4,40(s1)
     f40:	02c4a783          	lw	a5,44(s1)
     f44:	02d12223          	sw	a3,36(sp)
     f48:	02e12023          	sw	a4,32(sp)
     f4c:	00f12e23          	sw	a5,28(sp)
     f50:	01c4a683          	lw	a3,28(s1)
     f54:	0184a703          	lw	a4,24(s1)
     f58:	0144a783          	lw	a5,20(s1)
     f5c:	00d12c23          	sw	a3,24(sp)
     f60:	00e12a23          	sw	a4,20(sp)
     f64:	00f12823          	sw	a5,16(sp)
     f68:	0044a883          	lw	a7,4(s1)
     f6c:	0004a803          	lw	a6,0(s1)
     f70:	03c4a783          	lw	a5,60(s1)
     f74:	0384a703          	lw	a4,56(s1)
     f78:	40000693          	li	a3,1024
     f7c:	00040613          	mv	a2,s0
     f80:	00090593          	mv	a1,s2
     f84:	fff50537          	lui	a0,0xfff50
     f88:	494010ef          	jal	241c <neorv32_uart_printf>
    for (uint32_t method = 0; method < 2; ++method) {
     f8c:	04048493          	addi	s1,s1,64
     f90:	4d341663          	bne	s0,s3,145c <main+0x730>
                             stats->phases.activation_load, stats->phases.weight_load,
                             stats->phases.start_wait, stats->phases.accumulator_read, stats->phases.requantize,
                             stats->wait.accelerator_cycles, stats->wait.dma_cycles, stats->wait.dma_jobs,
                             stats->wait.dma_polls, stats->status_polls);
    }
    neorv32_uart0_puts("END_VWW_AXI\n");
     f94:	000025b7          	lui	a1,0x2
     f98:	71458593          	addi	a1,a1,1812 # 2714 <__fini_array_end+0x8c>
     f9c:	fff50537          	lui	a0,0xfff50
     fa0:	088010ef          	jal	2028 <neorv32_uart_puts>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     fa4:	80000537          	lui	a0,0x80000
     fa8:	63c000ef          	jal	15e4 <neorv32_gpio_port_set>
    return methods[0].mismatches || methods[1].mismatches;
     fac:	0d812503          	lw	a0,216(sp)
     fb0:	11812783          	lw	a5,280(sp)
     fb4:	1d412483          	lw	s1,468(sp)
     fb8:	1cc12983          	lw	s3,460(sp)
     fbc:	00f56533          	or	a0,a0,a5
     fc0:	1c812a03          	lw	s4,456(sp)
     fc4:	1c412a83          	lw	s5,452(sp)
     fc8:	1c012b03          	lw	s6,448(sp)
     fcc:	1bc12b83          	lw	s7,444(sp)
     fd0:	1b812c03          	lw	s8,440(sp)
     fd4:	1b412c83          	lw	s9,436(sp)
     fd8:	1b012d03          	lw	s10,432(sp)
     fdc:	1ac12d83          	lw	s11,428(sp)
     fe0:	00a03533          	snez	a0,a0
     fe4:	40c0006f          	j	13f0 <main+0x6c4>
            int8_t *const reference = references[step & 1U];
     fe8:	0019f793          	andi	a5,s3,1
     fec:	00679713          	slli	a4,a5,0x6
            uint32_t *const packed = packed_inputs[step & 1U];
     ff0:	06010413          	addi	s0,sp,96
     ff4:	00579793          	slli	a5,a5,0x5
     ff8:	00f40a33          	add	s4,s0,a5

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
     ffc:	0065a7b7          	lui	a5,0x65a
    1000:	83478793          	addi	a5,a5,-1996 # 659834 <__neorv32_rom_size+0x655834>
    1004:	04f12023          	sw	a5,64(sp)
    1008:	007f07b7          	lui	a5,0x7f0
    100c:	e4178793          	addi	a5,a5,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
    1010:	04f12223          	sw	a5,68(sp)
    1014:	009867b7          	lui	a5,0x986
    1018:	44e78793          	addi	a5,a5,1102 # 98644e <__neorv32_rom_size+0x98244e>
    101c:	04f12423          	sw	a5,72(sp)
    1020:	00b1d7b7          	lui	a5,0xb1d
    1024:	a5b78793          	addi	a5,a5,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
            int8_t *const reference = references[step & 1U];
    1028:	12010693          	addi	a3,sp,288
    102c:	04f12623          	sw	a5,76(sp)
    for (uint32_t row = 0; row < 4; ++row) {
    1030:	00cb37b7          	lui	a5,0xcb3
    1034:	00e68b33          	add	s6,a3,a4
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
    1038:	7feb3f37          	lui	t5,0x7feb3
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    103c:	00196cb7          	lui	s9,0x196
    1040:	0032dc37          	lui	s8,0x32d
    1044:	004c3d37          	lui	s10,0x4c3
    for (uint32_t row = 0; row < 4; ++row) {
    1048:	06878793          	addi	a5,a5,104 # cb3068 <__neorv32_rom_size+0xcaf068>
            state *= UINT32_C(0x7feb352d);
    104c:	52df0f13          	addi	t5,t5,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    1050:	60dc8c93          	addi	s9,s9,1549 # 19660d <__neorv32_rom_size+0x19260d>
    1054:	c1ac0c13          	addi	s8,s8,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
    1058:	227d0d13          	addi	s10,s10,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
    for (uint32_t row = 0; row < 4; ++row) {
    105c:	02f12e23          	sw	a5,60(sp)
    1060:	000d8813          	mv	a6,s11
            uint32_t *const packed = packed_inputs[step & 1U];
    1064:	000a8513          	mv	a0,s5
    1068:	000b8493          	mv	s1,s7
    106c:	05512a23          	sw	s5,84(sp)
    1070:	05312c23          	sw	s3,88(sp)
    1074:	05612e23          	sw	s6,92(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    1078:	04012783          	lw	a5,64(sp)
    107c:	01950633          	add	a2,a0,s9
    1080:	018506b3          	add	a3,a0,s8
    1084:	00f502b3          	add	t0,a0,a5
    1088:	04412783          	lw	a5,68(sp)
    108c:	01a503b3          	add	t2,a0,s10
            state ^= state >> 16;
    1090:	01065b13          	srli	s6,a2,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    1094:	00f50733          	add	a4,a0,a5
    1098:	04812783          	lw	a5,72(sp)
            state ^= state >> 16;
    109c:	0106da93          	srli	s5,a3,0x10
    10a0:	0103de13          	srli	t3,t2,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    10a4:	00f50fb3          	add	t6,a0,a5
    10a8:	04c12783          	lw	a5,76(sp)
            state ^= state >> 16;
    10ac:	0102d313          	srli	t1,t0,0x10
    10b0:	01075993          	srli	s3,a4,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    10b4:	00f50eb3          	add	t4,a0,a5
            state ^= state >> 16;
    10b8:	010fd893          	srli	a7,t6,0x10
    10bc:	01055793          	srli	a5,a0,0x10
    10c0:	010ed593          	srli	a1,t4,0x10
    10c4:	00a7c7b3          	xor	a5,a5,a0
    10c8:	01664633          	xor	a2,a2,s6
    10cc:	0156c6b3          	xor	a3,a3,s5
    10d0:	01c3ce33          	xor	t3,t2,t3
    10d4:	0062c333          	xor	t1,t0,t1
    10d8:	00e9c733          	xor	a4,s3,a4
    10dc:	011fc8b3          	xor	a7,t6,a7
    10e0:	00bec5b3          	xor	a1,t4,a1
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
    10e4:	32048063          	beqz	s1,1404 <main+0x6d8>
            state *= UINT32_C(0x7feb352d);
    10e8:	03e787b3          	mul	a5,a5,t5
    10ec:	03e686b3          	mul	a3,a3,t5
            state ^= state >> 15;
    10f0:	00f7de93          	srli	t4,a5,0xf
    10f4:	01d7c7b3          	xor	a5,a5,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    10f8:	0187d793          	srli	a5,a5,0x18
            input[row * 8U + channel] = pixel == 0U
    10fc:	f8078793          	addi	a5,a5,-128
            state *= UINT32_C(0x7feb352d);
    1100:	03e60633          	mul	a2,a2,t5
    1104:	03e30333          	mul	t1,t1,t5
            state ^= state >> 15;
    1108:	00f65e93          	srli	t4,a2,0xf
    110c:	01d64633          	xor	a2,a2,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    1110:	01865613          	srli	a2,a2,0x18
            input[row * 8U + channel] = pixel == 0U
    1114:	f8060613          	addi	a2,a2,-128
            state *= UINT32_C(0x7feb352d);
    1118:	03e70733          	mul	a4,a4,t5
    111c:	03ee0fb3          	mul	t6,t3,t5
            state ^= state >> 15;
    1120:	00f6de13          	srli	t3,a3,0xf
    1124:	01c6c6b3          	xor	a3,a3,t3
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    1128:	0186de93          	srli	t4,a3,0x18
            state ^= state >> 15;
    112c:	00f35693          	srli	a3,t1,0xf
    1130:	00d34333          	xor	t1,t1,a3
    1134:	00f75693          	srli	a3,a4,0xf
            state *= UINT32_C(0x7feb352d);
    1138:	03e888b3          	mul	a7,a7,t5
            state ^= state >> 15;
    113c:	00d74733          	xor	a4,a4,a3
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    1140:	01835313          	srli	t1,t1,0x18
            state ^= state >> 15;
    1144:	00ffde13          	srli	t3,t6,0xf
    1148:	01fe4e33          	xor	t3,t3,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    114c:	01875f93          	srli	t6,a4,0x18
    1150:	018e5e13          	srli	t3,t3,0x18
            state *= UINT32_C(0x7feb352d);
    1154:	03e585b3          	mul	a1,a1,t5
            input[row * 8U + channel] = pixel == 0U
    1158:	f80e8e93          	addi	t4,t4,-128
    115c:	f80e0e13          	addi	t3,t3,-128
            state ^= state >> 15;
    1160:	00f8d713          	srli	a4,a7,0xf
    1164:	00e8c8b3          	xor	a7,a7,a4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    1168:	0188d693          	srli	a3,a7,0x18
            input[row * 8U + channel] = pixel == 0U
    116c:	f8030313          	addi	t1,t1,-128
    1170:	f80f8f93          	addi	t6,t6,-128
    1174:	f8068693          	addi	a3,a3,-128
            state ^= state >> 15;
    1178:	00f5d713          	srli	a4,a1,0xf
    117c:	00e5c733          	xor	a4,a1,a4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    1180:	01875713          	srli	a4,a4,0x18
            input[row * 8U + channel] = pixel == 0U
    1184:	f8070713          	addi	a4,a4,-128
    1188:	00f80023          	sb	a5,0(a6)
    for (uint32_t row = 0; row < 4; ++row) {
    118c:	03c12783          	lw	a5,60(sp)
            input[row * 8U + channel] = pixel == 0U
    1190:	00c800a3          	sb	a2,1(a6)
    1194:	01d80123          	sb	t4,2(a6)
    for (uint32_t row = 0; row < 4; ++row) {
    1198:	00f50533          	add	a0,a0,a5
            input[row * 8U + channel] = pixel == 0U
    119c:	01c801a3          	sb	t3,3(a6)
    11a0:	00680223          	sb	t1,4(a6)
    11a4:	01f802a3          	sb	t6,5(a6)
    11a8:	00d80323          	sb	a3,6(a6)
    11ac:	00e803a3          	sb	a4,7(a6)
    for (uint32_t row = 0; row < 4; ++row) {
    11b0:	87418793          	addi	a5,gp,-1932 # 80000074 <corrected_bias>
    11b4:	00880813          	addi	a6,a6,8
    11b8:	00148493          	addi	s1,s1,1
    11bc:	eaf81ee3          	bne	a6,a5,1078 <main+0x34c>
            layer_sw(input_block, reference, PIXELS_PER_BLOCK);
    11c0:	05c12b03          	lw	s6,92(sp)
    11c4:	05412a83          	lw	s5,84(sp)
    11c8:	05812983          	lw	s3,88(sp)
    11cc:	000b0513          	mv	a0,s6
    11d0:	93dff0ef          	jal	b0c <layer_sw.constprop.0>
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    11d4:	01000737          	lui	a4,0x1000
    11d8:	040b0693          	addi	a3,s6,64
    11dc:	19370713          	addi	a4,a4,403 # 1000193 <__neorv32_rom_size+0xffc193>
    11e0:	000b4783          	lbu	a5,0(s6)
            for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    11e4:	001b0b13          	addi	s6,s6,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    11e8:	0127c933          	xor	s2,a5,s2
    11ec:	02e90933          	mul	s2,s2,a4
            for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    11f0:	fedb18e3          	bne	s6,a3,11e0 <main+0x4b4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11f4:	b0002773          	csrr	a4,mcycle
                packed[word] = pack4(a[0], a[1], a[2], a[3]);
    11f8:	8541a603          	lw	a2,-1964(gp) # 80000054 <input_block>
    11fc:	004da683          	lw	a3,4(s11)
    1200:	008da783          	lw	a5,8(s11)
    1204:	00ca2023          	sw	a2,0(s4)
    1208:	00da2223          	sw	a3,4(s4)
    120c:	00fa2423          	sw	a5,8(s4)
    1210:	010da683          	lw	a3,16(s11)
    1214:	014da783          	lw	a5,20(s11)
    1218:	00cda603          	lw	a2,12(s11)
    121c:	00da2823          	sw	a3,16(s4)
    1220:	00fa2a23          	sw	a5,20(s4)
    1224:	018da683          	lw	a3,24(s11)
    1228:	01cda783          	lw	a5,28(s11)
    122c:	00ca2623          	sw	a2,12(s4)
    1230:	00da2c23          	sw	a3,24(s4)
    1234:	00fa2e23          	sw	a5,28(s4)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1238:	b00027f3          	csrr	a5,mcycle
    return value;
    123c:	05012683          	lw	a3,80(sp)
    1240:	0a010493          	addi	s1,sp,160
    1244:	0c010c13          	addi	s8,sp,192
    1248:	00d787b3          	add	a5,a5,a3
            packing_cycles += phase_cycle() - pack_start;
    124c:	40e787b3          	sub	a5,a5,a4
    1250:	04f12823          	sw	a5,80(sp)
    1254:	00098a13          	mv	s4,s3
    1258:	00000b13          	li	s6,0
            phase_cycles = stats->phases;
    125c:	fecc2583          	lw	a1,-20(s8)
    1260:	ff0c2603          	lw	a2,-16(s8)
    1264:	ff4c2683          	lw	a3,-12(s8)
    1268:	ff8c2703          	lw	a4,-8(s8)
    126c:	ffcc2783          	lw	a5,-4(s8)
    1270:	80000cb7          	lui	s9,0x80000
    1274:	000c8c93          	mv	s9,s9
    1278:	00bca023          	sw	a1,0(s9) # 80000000 <phase_cycles>
    127c:	00cca223          	sw	a2,4(s9)
    1280:	00dca423          	sw	a3,8(s9)
    1284:	00eca623          	sw	a4,12(s9)
    1288:	00fca823          	sw	a5,16(s9)
            const uint32_t *const packed = packed_inputs[block & 1U];
    128c:	001a7d13          	andi	s10,s4,1
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1290:	b0002773          	csrr	a4,mcycle
            const uint32_t *const packed = packed_inputs[block & 1U];
    1294:	005d1513          	slli	a0,s10,0x5
            const uint32_t polls = layer_axi(packed, method != 0U, &stats->wait,
    1298:	00a40533          	add	a0,s0,a0
    129c:	001a3693          	seqz	a3,s4
    12a0:	000c0613          	mv	a2,s8
    12a4:	000b0593          	mv	a1,s6
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12a8:	02e12e23          	sw	a4,60(sp)
            const uint32_t polls = layer_axi(packed, method != 0U, &stats->wait,
    12ac:	f15fe0ef          	jal	1c0 <layer_axi.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    12b0:	b00026f3          	csrr	a3,mcycle
            stats->phases = phase_cycles;
    12b4:	000ca603          	lw	a2,0(s9)
    12b8:	004ca783          	lw	a5,4(s9)
    12bc:	008ca583          	lw	a1,8(s9)
    12c0:	fecc2623          	sw	a2,-20(s8)
    12c4:	fefc2823          	sw	a5,-16(s8)
    12c8:	00cca603          	lw	a2,12(s9)
    12cc:	010ca783          	lw	a5,16(s9)
    12d0:	febc2a23          	sw	a1,-12(s8)
    12d4:	fecc2c23          	sw	a2,-8(s8)
    12d8:	fefc2e23          	sw	a5,-4(s8)
            if (polls == 0 || !record_timing(&stats->total, elapsed)) {
    12dc:	0c050063          	beqz	a0,139c <main+0x670>
            const uint32_t elapsed = phase_cycle() - start;
    12e0:	03c12703          	lw	a4,60(sp)
    12e4:	40e687b3          	sub	a5,a3,a4
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    12e8:	0ae68a63          	beq	a3,a4,139c <main+0x670>
    12ec:	fe0c2703          	lw	a4,-32(s8)
    12f0:	fff74693          	not	a3,a4
    12f4:	0af6e463          	bltu	a3,a5,139c <main+0x670>
    timing->total += cycles;
    12f8:	00e78733          	add	a4,a5,a4
    12fc:	feec2023          	sw	a4,-32(s8)
    if (cycles < timing->min) {
    1300:	fe4c2703          	lw	a4,-28(s8)
            const int8_t *const reference = references[block & 1U];
    1304:	006d1d13          	slli	s10,s10,0x6
    1308:	12010813          	addi	a6,sp,288
    130c:	01a80833          	add	a6,a6,s10
    if (cycles < timing->min) {
    1310:	00e7f463          	bgeu	a5,a4,1318 <main+0x5ec>
        timing->min = cycles;
    1314:	fefc2223          	sw	a5,-28(s8)
    if (cycles > timing->max) {
    1318:	fe8c2703          	lw	a4,-24(s8)
    131c:	12f76c63          	bltu	a4,a5,1454 <main+0x728>
            if (reload) {
    1320:	000a1463          	bnez	s4,1328 <main+0x5fc>
                stats->first_block_cycles = elapsed;
    1324:	00fc2823          	sw	a5,16(s8)
            stats->status_polls += polls;
    1328:	014c2783          	lw	a5,20(s8)
    132c:	80000737          	lui	a4,0x80000
    1330:	018c2303          	lw	t1,24(s8)
    1334:	00a787b3          	add	a5,a5,a0
    1338:	00fc2a23          	sw	a5,20(s8)
            for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    133c:	01cc2783          	lw	a5,28(s8)
    1340:	01470513          	addi	a0,a4,20 # 80000014 <output_axi>
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1344:	01000637          	lui	a2,0x1000
    1348:	04050593          	addi	a1,a0,64 # 80000040 <output_axi+0x2c>
    134c:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_rom_size+0xffc193>
                stats->mismatches += reference[i] != output_axi[i];
    1350:	00050683          	lb	a3,0(a0)
    1354:	00080703          	lb	a4,0(a6)
            for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    1358:	00150513          	addi	a0,a0,1
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    135c:	0ff6f893          	zext.b	a7,a3
                stats->mismatches += reference[i] != output_axi[i];
    1360:	40d70733          	sub	a4,a4,a3
    1364:	00e03733          	snez	a4,a4
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1368:	00f8c7b3          	xor	a5,a7,a5
    136c:	02c787b3          	mul	a5,a5,a2
                stats->mismatches += reference[i] != output_axi[i];
    1370:	00e30333          	add	t1,t1,a4
            for (uint32_t i = 0; i < BLOCK_OUTPUTS; ++i) {
    1374:	00180813          	addi	a6,a6,1
    1378:	fcb51ce3          	bne	a0,a1,1350 <main+0x624>
    137c:	006c2c23          	sw	t1,24(s8)
    1380:	00fc2e23          	sw	a5,28(s8)
        for (uint32_t method = 0; method < 2; ++method) {
    1384:	b20b1ce3          	bnez	s6,ebc <main+0x190>
    1388:	fffa0a13          	addi	s4,s4,-1
            if (step < method || step - method == VWW_BLOCKS) {
    138c:	fff00793          	li	a5,-1
        for (uint32_t method = 0; method < 2; ++method) {
    1390:	040c0c13          	addi	s8,s8,64
            if (step < method || step - method == VWW_BLOCKS) {
    1394:	b0fa1ce3          	bne	s4,a5,eac <main+0x180>
    1398:	b25ff06f          	j	ebc <main+0x190>
    neorv32_uart0_printf("VWW_ERROR,HYBRID_%s,%u,%u\n", reason, block, method);
    139c:	00002637          	lui	a2,0x2
    13a0:	000025b7          	lui	a1,0x2
    13a4:	000b0713          	mv	a4,s6
    13a8:	000a0693          	mv	a3,s4
    13ac:	6a860613          	addi	a2,a2,1704 # 26a8 <__fini_array_end+0x20>
    13b0:	68c58593          	addi	a1,a1,1676 # 268c <__fini_array_end+0x4>
    13b4:	fff50537          	lui	a0,0xfff50
    13b8:	064010ef          	jal	241c <neorv32_uart_printf>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    13bc:	80000537          	lui	a0,0x80000
    13c0:	224000ef          	jal	15e4 <neorv32_gpio_port_set>
    13c4:	1d412483          	lw	s1,468(sp)
    13c8:	1cc12983          	lw	s3,460(sp)
    13cc:	1c812a03          	lw	s4,456(sp)
    13d0:	1c412a83          	lw	s5,452(sp)
    13d4:	1c012b03          	lw	s6,448(sp)
    13d8:	1bc12b83          	lw	s7,444(sp)
    13dc:	1b812c03          	lw	s8,440(sp)
    13e0:	1b412c83          	lw	s9,436(sp)
    13e4:	1b012d03          	lw	s10,432(sp)
    13e8:	1ac12d83          	lw	s11,428(sp)
        return report_transport_error("DMA", 0, 0);
    13ec:	00100513          	li	a0,1
}
    13f0:	1dc12083          	lw	ra,476(sp)
    13f4:	1d812403          	lw	s0,472(sp)
    13f8:	1d012903          	lw	s2,464(sp)
    13fc:	1e010113          	addi	sp,sp,480
    1400:	00008067          	ret
            input[row * 8U + channel] = pixel == 0U
    1404:	f8000793          	li	a5,-128
    1408:	00078613          	mv	a2,a5
    140c:	00078e93          	mv	t4,a5
    1410:	00078e13          	mv	t3,a5
    1414:	00078313          	mv	t1,a5
    1418:	00078f93          	mv	t6,a5
    141c:	00078693          	mv	a3,a5
    1420:	00078713          	mv	a4,a5
    1424:	d65ff06f          	j	1188 <main+0x45c>
    neorv32_uart0_printf("VWW_ERROR,HYBRID_%s,%u,%u\n", reason, block, method);
    1428:	00002637          	lui	a2,0x2
    142c:	000025b7          	lui	a1,0x2
    1430:	68860613          	addi	a2,a2,1672 # 2688 <__fini_array_end>
    1434:	68c58593          	addi	a1,a1,1676 # 268c <__fini_array_end+0x4>
    1438:	00000713          	li	a4,0
    143c:	00000693          	li	a3,0
    1440:	fff50537          	lui	a0,0xfff50
    1444:	7d9000ef          	jal	241c <neorv32_uart_printf>
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    1448:	80000537          	lui	a0,0x80000
    144c:	198000ef          	jal	15e4 <neorv32_gpio_port_set>
        return report_transport_error("DMA", 0, 0);
    1450:	f9dff06f          	j	13ec <main+0x6c0>
        timing->max = cycles;
    1454:	fefc2423          	sw	a5,-24(s8)
    1458:	ec9ff06f          	j	1320 <main+0x5f4>
    for (uint32_t method = 0; method < 2; ++method) {
    145c:	00100413          	li	s0,1
    1460:	aa9ff06f          	j	f08 <main+0x1dc>

00001464 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1464:	000027b7          	lui	a5,0x2
    1468:	72478793          	addi	a5,a5,1828 # 2724 <__fini_array_end+0x9c>
    146c:	0047a683          	lw	a3,4(a5)
    1470:	0087a703          	lw	a4,8(a5)
    1474:	0007a803          	lw	a6,0(a5)
    1478:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    147c:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1480:	00d12823          	sw	a3,16(sp)
    1484:	00e12a23          	sw	a4,20(sp)
    1488:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    148c:	00012e23          	sw	zero,28(sp)
    1490:	02012023          	sw	zero,32(sp)
    1494:	02012223          	sw	zero,36(sp)
    1498:	02012423          	sw	zero,40(sp)
    149c:	02012623          	sw	zero,44(sp)
    14a0:	02012823          	sw	zero,48(sp)
    14a4:	02012a23          	sw	zero,52(sp)
    14a8:	02012c23          	sw	zero,56(sp)
    14ac:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    14b0:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    14b4:	ffe60693          	addi	a3,a2,-2
    14b8:	00e00793          	li	a5,14
    14bc:	03f10713          	addi	a4,sp,63
    14c0:	04d7e263          	bltu	a5,a3,1504 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    14c4:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    14c8:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    14cc:	00058693          	mv	a3,a1
    num /= base;
    14d0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    14d4:	00f107b3          	add	a5,sp,a5
    14d8:	00c7c783          	lbu	a5,12(a5)
    14dc:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    14e0:	fec6f2e3          	bgeu	a3,a2,14c4 <neorv32_aux_itoa+0x60>
    14e4:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    14e8:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    14ec:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    14f0:	00070663          	beqz	a4,14fc <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    14f4:	00e50023          	sb	a4,0(a0) # 80000000 <phase_cycles>
      buffer++;
    14f8:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    14fc:	04010713          	addi	a4,sp,64
    1500:	fef714e3          	bne	a4,a5,14e8 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    1504:	00050023          	sb	zero,0(a0)
}
    1508:	04010113          	addi	sp,sp,64
    150c:	00008067          	ret

00001510 <neorv32_dma_available>:
 * Check if DMA controller was synthesized.
 * @return 0 if DMA was not synthesized, non-zero if DMA is available.
 **************************************************************************/
int neorv32_dma_available(void) {

  return (int)(NEORV32_SYSINFO->SOC & (1U << SYSINFO_SOC_IO_DMA));
    1510:	fffe07b7          	lui	a5,0xfffe0
    1514:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1518:	000047b7          	lui	a5,0x4
}
    151c:	00f57533          	and	a0,a0,a5
    1520:	00008067          	ret

00001524 <neorv32_dma_enable>:
/**********************************************************************//**
 * Enable DMA.
 **************************************************************************/
void neorv32_dma_enable(void) {

  __MMREG32_BSET(NEORV32_DMA->CTRL, 1U << DMA_CTRL_EN);
    1524:	ffed0737          	lui	a4,0xffed0
    1528:	00072783          	lw	a5,0(a4) # ffed0000 <__crt0_stack_top+0x7fece000>
    152c:	0017e793          	ori	a5,a5,1
    1530:	00f72023          	sw	a5,0(a4)
}
    1534:	00008067          	ret

00001538 <neorv32_dma_irq_ack>:
 * Manually clear pending DMA interrupt. This will also clear the
 * transfer-error and transfer-done status flags.
 **************************************************************************/
void neorv32_dma_irq_ack(void) {

  __MMREG32_BSET(NEORV32_DMA->CTRL, 1U << DMA_CTRL_ACK);
    1538:	ffed0737          	lui	a4,0xffed0
    153c:	00072783          	lw	a5,0(a4) # ffed0000 <__crt0_stack_top+0x7fece000>
    1540:	040006b7          	lui	a3,0x4000
    1544:	00d7e7b3          	or	a5,a5,a3
    1548:	00f72023          	sw	a5,0(a4)
}
    154c:	00008067          	ret

00001550 <neorv32_dma_program>:
 * provide enough space for the entire descriptor, a negative value is returned
 * that represents the number of missing FIFO entries.
 **************************************************************************/
int neorv32_dma_program(uint32_t src_addr, uint32_t dst_addr, uint32_t config) {

  if (NEORV32_DMA->CTRL & (1U << DMA_CTRL_DFULL)) { return -3; } // three free entries too few
    1550:	ffed07b7          	lui	a5,0xffed0
    1554:	0007a703          	lw	a4,0(a5) # ffed0000 <__crt0_stack_top+0x7fece000>
    1558:	00371693          	slli	a3,a4,0x3
    155c:	0206cc63          	bltz	a3,1594 <neorv32_dma_program+0x44>
  NEORV32_DMA->DESC = src_addr;
    1560:	00a7a223          	sw	a0,4(a5)
  if (NEORV32_DMA->CTRL & (1U << DMA_CTRL_DFULL)) { return -2; } // two free entries too few
    1564:	0007a703          	lw	a4,0(a5)
    1568:	00371693          	slli	a3,a4,0x3
    156c:	0206c863          	bltz	a3,159c <neorv32_dma_program+0x4c>
  NEORV32_DMA->DESC = dst_addr;
    1570:	00b7a223          	sw	a1,4(a5)
  if (NEORV32_DMA->CTRL & (1U << DMA_CTRL_DFULL)) { return -1; } // one free entry too few
    1574:	0007a703          	lw	a4,0(a5)
    1578:	00371693          	slli	a3,a4,0x3
    157c:	0006c863          	bltz	a3,158c <neorv32_dma_program+0x3c>
  NEORV32_DMA->DESC = config;
    1580:	00c7a223          	sw	a2,4(a5)
  return 0;
    1584:	00000513          	li	a0,0
    1588:	00008067          	ret
  if (NEORV32_DMA->CTRL & (1U << DMA_CTRL_DFULL)) { return -1; } // one free entry too few
    158c:	fff00513          	li	a0,-1
}
    1590:	00008067          	ret
  if (NEORV32_DMA->CTRL & (1U << DMA_CTRL_DFULL)) { return -3; } // three free entries too few
    1594:	ffd00513          	li	a0,-3
    1598:	00008067          	ret
  if (NEORV32_DMA->CTRL & (1U << DMA_CTRL_DFULL)) { return -2; } // two free entries too few
    159c:	ffe00513          	li	a0,-2
    15a0:	00008067          	ret

000015a4 <neorv32_dma_start>:
/**********************************************************************//**
 * Trigger pre-programmed DMA transfer(s)
 **************************************************************************/
void neorv32_dma_start(void) {

  __MMREG32_BSET(NEORV32_DMA->CTRL, 1U << DMA_CTRL_START);
    15a4:	ffed0737          	lui	a4,0xffed0
    15a8:	00072783          	lw	a5,0(a4) # ffed0000 <__crt0_stack_top+0x7fece000>
    15ac:	0027e793          	ori	a5,a5,2
    15b0:	00f72023          	sw	a5,0(a4)
}
    15b4:	00008067          	ret

000015b8 <neorv32_dma_status>:
 * Get DMA status.
 * @return Current DMA status (#NEORV32_DMA_STATUS_enum)
 **************************************************************************/
int neorv32_dma_status(void) {

  uint32_t tmp = NEORV32_DMA->CTRL;
    15b8:	ffed07b7          	lui	a5,0xffed0
    15bc:	0007a783          	lw	a5,0(a5) # ffed0000 <__crt0_stack_top+0x7fece000>

  if (tmp & (1U << DMA_CTRL_ERROR)) {
    15c0:	00279713          	slli	a4,a5,0x2
    15c4:	00074c63          	bltz	a4,15dc <neorv32_dma_status+0x24>
    return DMA_STATUS_ERROR; // error during transfer
  }
  else if (tmp & (1U << DMA_CTRL_BUSY)) {
    return DMA_STATUS_BUSY; // transfer in progress
    15c8:	00100513          	li	a0,1
  else if (tmp & (1U << DMA_CTRL_BUSY)) {
    15cc:	0007ca63          	bltz	a5,15e0 <neorv32_dma_status+0x28>
  }
  else if (tmp & (1U << DMA_CTRL_DONE)) {
    15d0:	01d7d793          	srli	a5,a5,0x1d
    15d4:	0027f513          	andi	a0,a5,2
    15d8:	00008067          	ret
    return DMA_STATUS_ERROR; // error during transfer
    15dc:	fff00513          	li	a0,-1
    return DMA_STATUS_DONE; // transfer done
  }
  else {
    return DMA_STATUS_IDLE; // idle
  }
}
    15e0:	00008067          	ret

000015e4 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    15e4:	fffc07b7          	lui	a5,0xfffc0
    15e8:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    15ec:	00008067          	ret

000015f0 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    15f0:	34011073          	csrw	mscratch,sp
    15f4:	f8010113          	addi	sp,sp,-128
    15f8:	00112223          	sw	ra,4(sp)
    15fc:	340110f3          	csrrw	ra,mscratch,sp
    1600:	00112423          	sw	ra,8(sp)
    1604:	00312623          	sw	gp,12(sp)
    1608:	00412823          	sw	tp,16(sp)
    160c:	00512a23          	sw	t0,20(sp)
    1610:	00612c23          	sw	t1,24(sp)
    1614:	00712e23          	sw	t2,28(sp)
    1618:	02812023          	sw	s0,32(sp)
    161c:	02912223          	sw	s1,36(sp)
    1620:	02a12423          	sw	a0,40(sp)
    1624:	02b12623          	sw	a1,44(sp)
    1628:	02c12823          	sw	a2,48(sp)
    162c:	02d12a23          	sw	a3,52(sp)
    1630:	02e12c23          	sw	a4,56(sp)
    1634:	02f12e23          	sw	a5,60(sp)
    1638:	05012023          	sw	a6,64(sp)
    163c:	05112223          	sw	a7,68(sp)
    1640:	05212423          	sw	s2,72(sp)
    1644:	05312623          	sw	s3,76(sp)
    1648:	05412823          	sw	s4,80(sp)
    164c:	05512a23          	sw	s5,84(sp)
    1650:	05612c23          	sw	s6,88(sp)
    1654:	05712e23          	sw	s7,92(sp)
    1658:	07812023          	sw	s8,96(sp)
    165c:	07912223          	sw	s9,100(sp)
    1660:	07a12423          	sw	s10,104(sp)
    1664:	07b12623          	sw	s11,108(sp)
    1668:	07c12823          	sw	t3,112(sp)
    166c:	07d12a23          	sw	t4,116(sp)
    1670:	07e12c23          	sw	t5,120(sp)
    1674:	07f12e23          	sw	t6,124(sp)
    1678:	34202573          	csrr	a0,mcause
    167c:	01855593          	srli	a1,a0,0x18
    1680:	01f57613          	andi	a2,a0,31
    1684:	00261613          	slli	a2,a2,0x2
    1688:	00b60633          	add	a2,a2,a1
    168c:	7ffff517          	auipc	a0,0x7ffff
    1690:	a2850513          	addi	a0,a0,-1496 # 800000b4 <__neorv32_rte_vector_lut>
    1694:	00a60633          	add	a2,a2,a0
    1698:	00062603          	lw	a2,0(a2)
    169c:	000600e7          	jalr	a2
    16a0:	34202573          	csrr	a0,mcause
    16a4:	00054c63          	bltz	a0,16bc <__neorv32_rte_core+0xcc>
    16a8:	00100593          	li	a1,1
    16ac:	00b50863          	beq	a0,a1,16bc <__neorv32_rte_core+0xcc>
    16b0:	341025f3          	csrr	a1,mepc
    16b4:	00458513          	addi	a0,a1,4
    16b8:	34151073          	csrw	mepc,a0
    16bc:	00412083          	lw	ra,4(sp)
    16c0:	00c12183          	lw	gp,12(sp)
    16c4:	01012203          	lw	tp,16(sp)
    16c8:	01412283          	lw	t0,20(sp)
    16cc:	01812303          	lw	t1,24(sp)
    16d0:	01c12383          	lw	t2,28(sp)
    16d4:	02012403          	lw	s0,32(sp)
    16d8:	02412483          	lw	s1,36(sp)
    16dc:	02812503          	lw	a0,40(sp)
    16e0:	02c12583          	lw	a1,44(sp)
    16e4:	03012603          	lw	a2,48(sp)
    16e8:	03412683          	lw	a3,52(sp)
    16ec:	03812703          	lw	a4,56(sp)
    16f0:	03c12783          	lw	a5,60(sp)
    16f4:	04012803          	lw	a6,64(sp)
    16f8:	04412883          	lw	a7,68(sp)
    16fc:	04812903          	lw	s2,72(sp)
    1700:	04c12983          	lw	s3,76(sp)
    1704:	05012a03          	lw	s4,80(sp)
    1708:	05412a83          	lw	s5,84(sp)
    170c:	05812b03          	lw	s6,88(sp)
    1710:	05c12b83          	lw	s7,92(sp)
    1714:	06012c03          	lw	s8,96(sp)
    1718:	06412c83          	lw	s9,100(sp)
    171c:	06812d03          	lw	s10,104(sp)
    1720:	06c12d83          	lw	s11,108(sp)
    1724:	07012e03          	lw	t3,112(sp)
    1728:	07412e83          	lw	t4,116(sp)
    172c:	07812f03          	lw	t5,120(sp)
    1730:	07c12f83          	lw	t6,124(sp)
    1734:	00812103          	lw	sp,8(sp)
    1738:	30200073          	mret

0000173c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    173c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1740:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1744:	02112e23          	sw	ra,60(sp)
    1748:	02812c23          	sw	s0,56(sp)
    174c:	02912a23          	sw	s1,52(sp)
    1750:	03212823          	sw	s2,48(sp)
    1754:	03312623          	sw	s3,44(sp)
    1758:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    175c:	7f0000ef          	jal	1f4c <neorv32_uart_available>
    1760:	0c051463          	bnez	a0,1828 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1764:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1768:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    176c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1770:	08078e63          	beqz	a5,180c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1774:	7d8000ef          	jal	1f4c <neorv32_uart_available>
    1778:	0c051263          	bnez	a0,183c <__neorv32_rte_panic+0x100>
    177c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    1780:	00b7d713          	srli	a4,a5,0xb
    1784:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1788:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    178c:	04070263          	beqz	a4,17d0 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1790:	7bc000ef          	jal	1f4c <neorv32_uart_available>
    1794:	0a051e63          	bnez	a0,1850 <__neorv32_rte_panic+0x114>
    1798:	34202973          	csrr	s2,mcause
  switch (cause) {
    179c:	00b00793          	li	a5,11
    17a0:	0527fa63          	bgeu	a5,s2,17f4 <__neorv32_rte_panic+0xb8>
    17a4:	800007b7          	lui	a5,0x80000
    17a8:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    17ac:	00f907b3          	add	a5,s2,a5
    17b0:	01c00713          	li	a4,28
    17b4:	0af76863          	bltu	a4,a5,1864 <__neorv32_rte_panic+0x128>
    17b8:	00003737          	lui	a4,0x3
    17bc:	00279793          	slli	a5,a5,0x2
    17c0:	b2c70713          	addi	a4,a4,-1236 # 2b2c <vww_weights+0x80>
    17c4:	00e787b3          	add	a5,a5,a4
    17c8:	0007a783          	lw	a5,0(a5)
    17cc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    17d0:	77c000ef          	jal	1f4c <neorv32_uart_available>
    17d4:	fc0502e3          	beqz	a0,1798 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    17d8:	000025b7          	lui	a1,0x2
    17dc:	76858593          	addi	a1,a1,1896 # 2768 <__fini_array_end+0xe0>
    17e0:	fff50537          	lui	a0,0xfff50
    17e4:	045000ef          	jal	2028 <neorv32_uart_puts>
    17e8:	34202973          	csrr	s2,mcause
  switch (cause) {
    17ec:	00b00793          	li	a5,11
    17f0:	fb27eae3          	bltu	a5,s2,17a4 <__neorv32_rte_panic+0x68>
    17f4:	00003737          	lui	a4,0x3
    17f8:	ba070713          	addi	a4,a4,-1120 # 2ba0 <vww_weights+0xf4>
    17fc:	00291793          	slli	a5,s2,0x2
    1800:	00e787b3          	add	a5,a5,a4
    1804:	0007a783          	lw	a5,0(a5)
    1808:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    180c:	740000ef          	jal	1f4c <neorv32_uart_available>
    1810:	f60506e3          	beqz	a0,177c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1814:	000025b7          	lui	a1,0x2
    1818:	75c58593          	addi	a1,a1,1884 # 275c <__fini_array_end+0xd4>
    181c:	fff50537          	lui	a0,0xfff50
    1820:	009000ef          	jal	2028 <neorv32_uart_puts>
    1824:	f59ff06f          	j	177c <__neorv32_rte_panic+0x40>
    1828:	000025b7          	lui	a1,0x2
    182c:	73858593          	addi	a1,a1,1848 # 2738 <__fini_array_end+0xb0>
    1830:	fff50537          	lui	a0,0xfff50
    1834:	7f4000ef          	jal	2028 <neorv32_uart_puts>
    1838:	f2dff06f          	j	1764 <__neorv32_rte_panic+0x28>
    183c:	000025b7          	lui	a1,0x2
    1840:	75458593          	addi	a1,a1,1876 # 2754 <__fini_array_end+0xcc>
    1844:	fff50537          	lui	a0,0xfff50
    1848:	7e0000ef          	jal	2028 <neorv32_uart_puts>
    184c:	f31ff06f          	j	177c <__neorv32_rte_panic+0x40>
    1850:	000025b7          	lui	a1,0x2
    1854:	76458593          	addi	a1,a1,1892 # 2764 <__fini_array_end+0xdc>
    1858:	fff50537          	lui	a0,0xfff50
    185c:	7cc000ef          	jal	2028 <neorv32_uart_puts>
    1860:	f39ff06f          	j	1798 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1864:	fff50537          	lui	a0,0xfff50
    1868:	6e4000ef          	jal	1f4c <neorv32_uart_available>
    186c:	62051a63          	bnez	a0,1ea0 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    1870:	00003437          	lui	s0,0x3
    1874:	a4840413          	addi	s0,s0,-1464 # 2a48 <__fini_array_end+0x3c0>
    1878:	00042583          	lw	a1,0(s0)
    187c:	00442603          	lw	a2,4(s0)
    1880:	00842683          	lw	a3,8(s0)
    1884:	00c42703          	lw	a4,12(s0)
    1888:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    188c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1890:	00b12623          	sw	a1,12(sp)
    1894:	00c12823          	sw	a2,16(sp)
    1898:	00d12a23          	sw	a3,20(sp)
    189c:	00e12c23          	sw	a4,24(sp)
    18a0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18a4:	6a8000ef          	jal	1f4c <neorv32_uart_available>
    18a8:	50051a63          	bnez	a0,1dbc <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    18ac:	00100993          	li	s3,1
    18b0:	0480006f          	j	18f8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18b4:	fff50537          	lui	a0,0xfff50
    18b8:	00003437          	lui	s0,0x3
    18bc:	690000ef          	jal	1f4c <neorv32_uart_available>
    18c0:	a4840413          	addi	s0,s0,-1464 # 2a48 <__fini_array_end+0x3c0>
    18c4:	fe0504e3          	beqz	a0,18ac <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    18c8:	000025b7          	lui	a1,0x2
    18cc:	79c58593          	addi	a1,a1,1948 # 279c <__fini_array_end+0x114>
    18d0:	fff50537          	lui	a0,0xfff50
    18d4:	754000ef          	jal	2028 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    18d8:	00100993          	li	s3,1
    18dc:	01c0006f          	j	18f8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18e0:	fff50537          	lui	a0,0xfff50
    18e4:	668000ef          	jal	1f4c <neorv32_uart_available>
    18e8:	5e051063          	bnez	a0,1ec8 <__neorv32_rte_panic_halt+0x4a8>
    18ec:	00003437          	lui	s0,0x3
    18f0:	a4840413          	addi	s0,s0,-1464 # 2a48 <__fini_array_end+0x3c0>
  uint32_t fatal = 0;
    18f4:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    18f8:	fff50537          	lui	a0,0xfff50
    18fc:	650000ef          	jal	1f4c <neorv32_uart_available>
    1900:	56051263          	bnez	a0,1e64 <__neorv32_rte_panic_halt+0x444>
    1904:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1908:	00042583          	lw	a1,0(s0)
    190c:	00442603          	lw	a2,4(s0)
    1910:	00842683          	lw	a3,8(s0)
    1914:	00c42703          	lw	a4,12(s0)
    1918:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    191c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1920:	00b12623          	sw	a1,12(sp)
    1924:	00c12823          	sw	a2,16(sp)
    1928:	00d12a23          	sw	a3,20(sp)
    192c:	00e12c23          	sw	a4,24(sp)
    1930:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1934:	618000ef          	jal	1f4c <neorv32_uart_available>
    1938:	4e051063          	bnez	a0,1e18 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    193c:	fff50537          	lui	a0,0xfff50
    1940:	60c000ef          	jal	1f4c <neorv32_uart_available>
    1944:	4c051063          	bnez	a0,1e04 <__neorv32_rte_panic_halt+0x3e4>
    1948:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    194c:	00042583          	lw	a1,0(s0)
    1950:	00442603          	lw	a2,4(s0)
    1954:	00842683          	lw	a3,8(s0)
    1958:	00c42703          	lw	a4,12(s0)
    195c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1960:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1964:	00b12623          	sw	a1,12(sp)
    1968:	00c12823          	sw	a2,16(sp)
    196c:	00d12a23          	sw	a3,20(sp)
    1970:	00e12c23          	sw	a4,24(sp)
    1974:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1978:	5d4000ef          	jal	1f4c <neorv32_uart_available>
    197c:	02051c63          	bnez	a0,19b4 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1980:	06094c63          	bltz	s2,19f8 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1984:	08099863          	bnez	s3,1a14 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1988:	fff50537          	lui	a0,0xfff50
    198c:	5c0000ef          	jal	1f4c <neorv32_uart_available>
    1990:	0a051263          	bnez	a0,1a34 <__neorv32_rte_panic_halt+0x14>
}
    1994:	03c12083          	lw	ra,60(sp)
    1998:	03812403          	lw	s0,56(sp)
    199c:	03412483          	lw	s1,52(sp)
    19a0:	03012903          	lw	s2,48(sp)
    19a4:	02c12983          	lw	s3,44(sp)
    19a8:	02812a03          	lw	s4,40(sp)
    19ac:	04010113          	addi	sp,sp,64
    19b0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    19b4:	03000593          	li	a1,48
    19b8:	fff50537          	lui	a0,0xfff50
    19bc:	658000ef          	jal	2014 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    19c0:	07800593          	li	a1,120
    19c4:	fff50537          	lui	a0,0xfff50
    19c8:	64c000ef          	jal	2014 <neorv32_uart_putc>
    19cc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    19d0:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19d4:	0084d7b3          	srl	a5,s1,s0
    19d8:	00f7f793          	andi	a5,a5,15
    19dc:	00f107b3          	add	a5,sp,a5
    19e0:	00c7c583          	lbu	a1,12(a5)
    19e4:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    19e8:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    19ec:	628000ef          	jal	2014 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    19f0:	ff4412e3          	bne	s0,s4,19d4 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    19f4:	f80958e3          	bgez	s2,1984 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19f8:	fff50537          	lui	a0,0xfff50
    19fc:	550000ef          	jal	1f4c <neorv32_uart_available>
    1a00:	48051663          	bnez	a0,1e8c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1a04:	00100793          	li	a5,1
    1a08:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1a0c:	3047b073          	csrc	mie,a5
  if (fatal) {
    1a10:	f6098ce3          	beqz	s3,1988 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a14:	fff50537          	lui	a0,0xfff50
    1a18:	534000ef          	jal	1f4c <neorv32_uart_available>
    1a1c:	44051e63          	bnez	a0,1e78 <__neorv32_rte_panic_halt+0x458>

00001a20 <__neorv32_rte_panic_halt>:
    asm volatile (
    1a20:	10500073          	wfi
    1a24:	ffdff06f          	j	1a20 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a28:	fff50537          	lui	a0,0xfff50
    1a2c:	520000ef          	jal	1f4c <neorv32_uart_available>
    1a30:	f60502e3          	beqz	a0,1994 <__neorv32_rte_panic+0x258>
}
    1a34:	03812403          	lw	s0,56(sp)
    1a38:	03c12083          	lw	ra,60(sp)
    1a3c:	03412483          	lw	s1,52(sp)
    1a40:	03012903          	lw	s2,48(sp)
    1a44:	02c12983          	lw	s3,44(sp)
    1a48:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1a4c:	000035b7          	lui	a1,0x3
    1a50:	a2c58593          	addi	a1,a1,-1492 # 2a2c <__fini_array_end+0x3a4>
    1a54:	fff50537          	lui	a0,0xfff50
}
    1a58:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1a5c:	5cc0006f          	j	2028 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a60:	fff50537          	lui	a0,0xfff50
    1a64:	4e8000ef          	jal	1f4c <neorv32_uart_available>
    1a68:	44051663          	bnez	a0,1eb4 <__neorv32_rte_panic_halt+0x494>
    1a6c:	00003437          	lui	s0,0x3
    1a70:	a4840413          	addi	s0,s0,-1464 # 2a48 <__fini_array_end+0x3c0>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1a74:	00090993          	mv	s3,s2
    1a78:	e81ff06f          	j	18f8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a7c:	fff50537          	lui	a0,0xfff50
    1a80:	4cc000ef          	jal	1f4c <neorv32_uart_available>
    1a84:	e60504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a88:	000035b7          	lui	a1,0x3
    1a8c:	80058593          	addi	a1,a1,-2048 # 2800 <__fini_array_end+0x178>
    1a90:	fff50537          	lui	a0,0xfff50
    1a94:	594000ef          	jal	2028 <neorv32_uart_puts>
    1a98:	e55ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a9c:	fff50537          	lui	a0,0xfff50
    1aa0:	4ac000ef          	jal	1f4c <neorv32_uart_available>
    1aa4:	e40504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1aa8:	000025b7          	lui	a1,0x2
    1aac:	7d458593          	addi	a1,a1,2004 # 27d4 <__fini_array_end+0x14c>
    1ab0:	fff50537          	lui	a0,0xfff50
    1ab4:	574000ef          	jal	2028 <neorv32_uart_puts>
    1ab8:	e35ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1abc:	fff50537          	lui	a0,0xfff50
    1ac0:	48c000ef          	jal	1f4c <neorv32_uart_available>
    1ac4:	e20504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ac8:	000025b7          	lui	a1,0x2
    1acc:	7ec58593          	addi	a1,a1,2028 # 27ec <__fini_array_end+0x164>
    1ad0:	fff50537          	lui	a0,0xfff50
    1ad4:	554000ef          	jal	2028 <neorv32_uart_puts>
    1ad8:	e15ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1adc:	fff50537          	lui	a0,0xfff50
    1ae0:	46c000ef          	jal	1f4c <neorv32_uart_available>
    1ae4:	e00504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ae8:	000025b7          	lui	a1,0x2
    1aec:	7bc58593          	addi	a1,a1,1980 # 27bc <__fini_array_end+0x134>
    1af0:	fff50537          	lui	a0,0xfff50
    1af4:	534000ef          	jal	2028 <neorv32_uart_puts>
    1af8:	df5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1afc:	fff50537          	lui	a0,0xfff50
    1b00:	44c000ef          	jal	1f4c <neorv32_uart_available>
    1b04:	de0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b08:	000035b7          	lui	a1,0x3
    1b0c:	83058593          	addi	a1,a1,-2000 # 2830 <__fini_array_end+0x1a8>
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	514000ef          	jal	2028 <neorv32_uart_puts>
    1b18:	dd5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b1c:	fff50537          	lui	a0,0xfff50
    1b20:	42c000ef          	jal	1f4c <neorv32_uart_available>
    1b24:	dc0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b28:	000035b7          	lui	a1,0x3
    1b2c:	85058593          	addi	a1,a1,-1968 # 2850 <__fini_array_end+0x1c8>
    1b30:	fff50537          	lui	a0,0xfff50
    1b34:	4f4000ef          	jal	2028 <neorv32_uart_puts>
    1b38:	db5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b3c:	fff50537          	lui	a0,0xfff50
    1b40:	40c000ef          	jal	1f4c <neorv32_uart_available>
    1b44:	da0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b48:	000035b7          	lui	a1,0x3
    1b4c:	81c58593          	addi	a1,a1,-2020 # 281c <__fini_array_end+0x194>
    1b50:	fff50537          	lui	a0,0xfff50
    1b54:	4d4000ef          	jal	2028 <neorv32_uart_puts>
    1b58:	d95ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b5c:	fff50537          	lui	a0,0xfff50
    1b60:	3ec000ef          	jal	1f4c <neorv32_uart_available>
    1b64:	d80504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b68:	000035b7          	lui	a1,0x3
    1b6c:	89c58593          	addi	a1,a1,-1892 # 289c <__fini_array_end+0x214>
    1b70:	fff50537          	lui	a0,0xfff50
    1b74:	4b4000ef          	jal	2028 <neorv32_uart_puts>
    1b78:	d75ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b7c:	fff50537          	lui	a0,0xfff50
    1b80:	3cc000ef          	jal	1f4c <neorv32_uart_available>
    1b84:	d60504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1b88:	000035b7          	lui	a1,0x3
    1b8c:	88858593          	addi	a1,a1,-1912 # 2888 <__fini_array_end+0x200>
    1b90:	fff50537          	lui	a0,0xfff50
    1b94:	494000ef          	jal	2028 <neorv32_uart_puts>
    1b98:	d55ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b9c:	fff50537          	lui	a0,0xfff50
    1ba0:	3ac000ef          	jal	1f4c <neorv32_uart_available>
    1ba4:	d40504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ba8:	000035b7          	lui	a1,0x3
    1bac:	9b058593          	addi	a1,a1,-1616 # 29b0 <__fini_array_end+0x328>
    1bb0:	fff50537          	lui	a0,0xfff50
    1bb4:	474000ef          	jal	2028 <neorv32_uart_puts>
    1bb8:	d35ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bbc:	fff50537          	lui	a0,0xfff50
    1bc0:	38c000ef          	jal	1f4c <neorv32_uart_available>
    1bc4:	d20504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1bc8:	000035b7          	lui	a1,0x3
    1bcc:	8d858593          	addi	a1,a1,-1832 # 28d8 <__fini_array_end+0x250>
    1bd0:	fff50537          	lui	a0,0xfff50
    1bd4:	454000ef          	jal	2028 <neorv32_uart_puts>
    1bd8:	d15ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bdc:	fff50537          	lui	a0,0xfff50
    1be0:	36c000ef          	jal	1f4c <neorv32_uart_available>
    1be4:	d00504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1be8:	000035b7          	lui	a1,0x3
    1bec:	9a058593          	addi	a1,a1,-1632 # 29a0 <__fini_array_end+0x318>
    1bf0:	fff50537          	lui	a0,0xfff50
    1bf4:	434000ef          	jal	2028 <neorv32_uart_puts>
    1bf8:	cf5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bfc:	fff50537          	lui	a0,0xfff50
    1c00:	34c000ef          	jal	1f4c <neorv32_uart_available>
    1c04:	ce0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c08:	000035b7          	lui	a1,0x3
    1c0c:	8c858593          	addi	a1,a1,-1848 # 28c8 <__fini_array_end+0x240>
    1c10:	fff50537          	lui	a0,0xfff50
    1c14:	414000ef          	jal	2028 <neorv32_uart_puts>
    1c18:	cd5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c1c:	fff50537          	lui	a0,0xfff50
    1c20:	32c000ef          	jal	1f4c <neorv32_uart_available>
    1c24:	cc0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c28:	000035b7          	lui	a1,0x3
    1c2c:	8b458593          	addi	a1,a1,-1868 # 28b4 <__fini_array_end+0x22c>
    1c30:	fff50537          	lui	a0,0xfff50
    1c34:	3f4000ef          	jal	2028 <neorv32_uart_puts>
    1c38:	cb5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c3c:	fff50537          	lui	a0,0xfff50
    1c40:	30c000ef          	jal	1f4c <neorv32_uart_available>
    1c44:	ca0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c48:	000035b7          	lui	a1,0x3
    1c4c:	98c58593          	addi	a1,a1,-1652 # 298c <__fini_array_end+0x304>
    1c50:	fff50537          	lui	a0,0xfff50
    1c54:	3d4000ef          	jal	2028 <neorv32_uart_puts>
    1c58:	c95ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c5c:	fff50537          	lui	a0,0xfff50
    1c60:	2ec000ef          	jal	1f4c <neorv32_uart_available>
    1c64:	c80504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c68:	000035b7          	lui	a1,0x3
    1c6c:	97c58593          	addi	a1,a1,-1668 # 297c <__fini_array_end+0x2f4>
    1c70:	fff50537          	lui	a0,0xfff50
    1c74:	3b4000ef          	jal	2028 <neorv32_uart_puts>
    1c78:	c75ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c7c:	fff50537          	lui	a0,0xfff50
    1c80:	2cc000ef          	jal	1f4c <neorv32_uart_available>
    1c84:	c60504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1c88:	000035b7          	lui	a1,0x3
    1c8c:	96c58593          	addi	a1,a1,-1684 # 296c <__fini_array_end+0x2e4>
    1c90:	fff50537          	lui	a0,0xfff50
    1c94:	394000ef          	jal	2028 <neorv32_uart_puts>
    1c98:	c55ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c9c:	fff50537          	lui	a0,0xfff50
    1ca0:	2ac000ef          	jal	1f4c <neorv32_uart_available>
    1ca4:	c40504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ca8:	000035b7          	lui	a1,0x3
    1cac:	95c58593          	addi	a1,a1,-1700 # 295c <__fini_array_end+0x2d4>
    1cb0:	fff50537          	lui	a0,0xfff50
    1cb4:	374000ef          	jal	2028 <neorv32_uart_puts>
    1cb8:	c35ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cbc:	fff50537          	lui	a0,0xfff50
    1cc0:	28c000ef          	jal	1f4c <neorv32_uart_available>
    1cc4:	c20504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cc8:	000035b7          	lui	a1,0x3
    1ccc:	94c58593          	addi	a1,a1,-1716 # 294c <__fini_array_end+0x2c4>
    1cd0:	fff50537          	lui	a0,0xfff50
    1cd4:	354000ef          	jal	2028 <neorv32_uart_puts>
    1cd8:	c15ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cdc:	fff50537          	lui	a0,0xfff50
    1ce0:	26c000ef          	jal	1f4c <neorv32_uart_available>
    1ce4:	c00504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ce8:	000035b7          	lui	a1,0x3
    1cec:	93c58593          	addi	a1,a1,-1732 # 293c <__fini_array_end+0x2b4>
    1cf0:	fff50537          	lui	a0,0xfff50
    1cf4:	334000ef          	jal	2028 <neorv32_uart_puts>
    1cf8:	bf5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cfc:	fff50537          	lui	a0,0xfff50
    1d00:	24c000ef          	jal	1f4c <neorv32_uart_available>
    1d04:	be0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d08:	000035b7          	lui	a1,0x3
    1d0c:	92c58593          	addi	a1,a1,-1748 # 292c <__fini_array_end+0x2a4>
    1d10:	fff50537          	lui	a0,0xfff50
    1d14:	314000ef          	jal	2028 <neorv32_uart_puts>
    1d18:	bd5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d1c:	fff50537          	lui	a0,0xfff50
    1d20:	22c000ef          	jal	1f4c <neorv32_uart_available>
    1d24:	bc0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d28:	000035b7          	lui	a1,0x3
    1d2c:	91c58593          	addi	a1,a1,-1764 # 291c <__fini_array_end+0x294>
    1d30:	fff50537          	lui	a0,0xfff50
    1d34:	2f4000ef          	jal	2028 <neorv32_uart_puts>
    1d38:	bb5ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d3c:	fff50537          	lui	a0,0xfff50
    1d40:	20c000ef          	jal	1f4c <neorv32_uart_available>
    1d44:	ba0504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d48:	000035b7          	lui	a1,0x3
    1d4c:	90858593          	addi	a1,a1,-1784 # 2908 <__fini_array_end+0x280>
    1d50:	fff50537          	lui	a0,0xfff50
    1d54:	2d4000ef          	jal	2028 <neorv32_uart_puts>
    1d58:	b95ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d5c:	fff50537          	lui	a0,0xfff50
    1d60:	1ec000ef          	jal	1f4c <neorv32_uart_available>
    1d64:	b80504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d68:	000035b7          	lui	a1,0x3
    1d6c:	8f858593          	addi	a1,a1,-1800 # 28f8 <__fini_array_end+0x270>
    1d70:	fff50537          	lui	a0,0xfff50
    1d74:	2b4000ef          	jal	2028 <neorv32_uart_puts>
    1d78:	b75ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d7c:	fff50537          	lui	a0,0xfff50
    1d80:	1cc000ef          	jal	1f4c <neorv32_uart_available>
    1d84:	b60504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d88:	000035b7          	lui	a1,0x3
    1d8c:	8e858593          	addi	a1,a1,-1816 # 28e8 <__fini_array_end+0x260>
    1d90:	fff50537          	lui	a0,0xfff50
    1d94:	294000ef          	jal	2028 <neorv32_uart_puts>
    1d98:	b55ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d9c:	fff50537          	lui	a0,0xfff50
    1da0:	1ac000ef          	jal	1f4c <neorv32_uart_available>
    1da4:	b40504e3          	beqz	a0,18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1da8:	000035b7          	lui	a1,0x3
    1dac:	87058593          	addi	a1,a1,-1936 # 2870 <__fini_array_end+0x1e8>
    1db0:	fff50537          	lui	a0,0xfff50
    1db4:	274000ef          	jal	2028 <neorv32_uart_puts>
    1db8:	b35ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1dbc:	03000593          	li	a1,48
    1dc0:	fff50537          	lui	a0,0xfff50
    1dc4:	250000ef          	jal	2014 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1dc8:	07800593          	li	a1,120
    1dcc:	fff50537          	lui	a0,0xfff50
    1dd0:	244000ef          	jal	2014 <neorv32_uart_putc>
    1dd4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1dd8:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1ddc:	009957b3          	srl	a5,s2,s1
    1de0:	00f7f793          	andi	a5,a5,15
    1de4:	00f107b3          	add	a5,sp,a5
    1de8:	00c7c583          	lbu	a1,12(a5)
    1dec:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1df0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1df4:	220000ef          	jal	2014 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1df8:	ff3492e3          	bne	s1,s3,1ddc <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1dfc:	00100993          	li	s3,1
    1e00:	af9ff06f          	j	18f8 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e04:	000035b7          	lui	a1,0x3
    1e08:	9dc58593          	addi	a1,a1,-1572 # 29dc <__fini_array_end+0x354>
    1e0c:	fff50537          	lui	a0,0xfff50
    1e10:	218000ef          	jal	2028 <neorv32_uart_puts>
    1e14:	b35ff06f          	j	1948 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1e18:	03000593          	li	a1,48
    1e1c:	fff50537          	lui	a0,0xfff50
    1e20:	03512223          	sw	s5,36(sp)
    1e24:	1f0000ef          	jal	2014 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1e28:	07800593          	li	a1,120
    1e2c:	fff50537          	lui	a0,0xfff50
    1e30:	1e4000ef          	jal	2014 <neorv32_uart_putc>
    1e34:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1e38:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e3c:	009a57b3          	srl	a5,s4,s1
    1e40:	00f7f793          	andi	a5,a5,15
    1e44:	00f107b3          	add	a5,sp,a5
    1e48:	00c7c583          	lbu	a1,12(a5)
    1e4c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1e50:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1e54:	1c0000ef          	jal	2014 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1e58:	ff5492e3          	bne	s1,s5,1e3c <__neorv32_rte_panic_halt+0x41c>
    1e5c:	02412a83          	lw	s5,36(sp)
    1e60:	addff06f          	j	193c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e64:	000035b7          	lui	a1,0x3
    1e68:	9d458593          	addi	a1,a1,-1580 # 29d4 <__fini_array_end+0x34c>
    1e6c:	fff50537          	lui	a0,0xfff50
    1e70:	1b8000ef          	jal	2028 <neorv32_uart_puts>
    1e74:	a91ff06f          	j	1904 <__neorv32_rte_panic+0x1c8>
    1e78:	000035b7          	lui	a1,0x3
    1e7c:	9fc58593          	addi	a1,a1,-1540 # 29fc <__fini_array_end+0x374>
    1e80:	fff50537          	lui	a0,0xfff50
    1e84:	1a4000ef          	jal	2028 <neorv32_uart_puts>
    1e88:	b99ff06f          	j	1a20 <__neorv32_rte_panic_halt>
    1e8c:	000035b7          	lui	a1,0x3
    1e90:	9e458593          	addi	a1,a1,-1564 # 29e4 <__fini_array_end+0x35c>
    1e94:	fff50537          	lui	a0,0xfff50
    1e98:	190000ef          	jal	2028 <neorv32_uart_puts>
    1e9c:	b69ff06f          	j	1a04 <__neorv32_rte_panic+0x2c8>
    1ea0:	000035b7          	lui	a1,0x3
    1ea4:	9c058593          	addi	a1,a1,-1600 # 29c0 <__fini_array_end+0x338>
    1ea8:	fff50537          	lui	a0,0xfff50
    1eac:	17c000ef          	jal	2028 <neorv32_uart_puts>
    1eb0:	9c1ff06f          	j	1870 <__neorv32_rte_panic+0x134>
    1eb4:	000025b7          	lui	a1,0x2
    1eb8:	76c58593          	addi	a1,a1,1900 # 276c <__fini_array_end+0xe4>
    1ebc:	fff50537          	lui	a0,0xfff50
    1ec0:	168000ef          	jal	2028 <neorv32_uart_puts>
    1ec4:	ba9ff06f          	j	1a6c <__neorv32_rte_panic_halt+0x4c>
    1ec8:	000025b7          	lui	a1,0x2
    1ecc:	78858593          	addi	a1,a1,1928 # 2788 <__fini_array_end+0x100>
    1ed0:	fff50537          	lui	a0,0xfff50
    1ed4:	154000ef          	jal	2028 <neorv32_uart_puts>
    1ed8:	a15ff06f          	j	18ec <__neorv32_rte_panic+0x1b0>

00001edc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1edc:	000027b7          	lui	a5,0x2
    1ee0:	80078793          	addi	a5,a5,-2048 # 1800 <__neorv32_rte_panic+0xc4>
    1ee4:	30079073          	csrw	mstatus,a5
    1ee8:	00000793          	li	a5,0
    1eec:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1ef0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1ef4:	04079063          	bnez	a5,1f34 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1ef8:	000015b7          	lui	a1,0x1
    1efc:	80000637          	lui	a2,0x80000
    1f00:	73c58593          	addi	a1,a1,1852 # 173c <__neorv32_rte_panic>
    1f04:	0b460613          	addi	a2,a2,180 # 800000b4 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    1f08:	00000713          	li	a4,0
    1f0c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f10:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f14:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f18:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f1c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1f20:	00b6a023          	sw	a1,0(a3) # 4000000 <__neorv32_rom_size+0x3ffc000>
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1f24:	00f607b3          	add	a5,a2,a5
    1f28:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    1f2c:	00170713          	addi	a4,a4,1
    1f30:	fea710e3          	bne	a4,a0,1f10 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1f34:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1f38:	000017b7          	lui	a5,0x1
    1f3c:	5f078793          	addi	a5,a5,1520 # 15f0 <__neorv32_rte_core>
    1f40:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1f44:	30579073          	csrw	mtvec,a5
}
    1f48:	00008067          	ret

00001f4c <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1f4c:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    1f50:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1f54:	02e50463          	beq	a0,a4,1f7c <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1f58:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1f5c:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    1f60:	00e78463          	beq	a5,a4,1f68 <neorv32_uart_available+0x1c>
  }
}
    1f64:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1f68:	fffe07b7          	lui	a5,0xfffe0
    1f6c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1f70:	020007b7          	lui	a5,0x2000
    1f74:	00f57533          	and	a0,a0,a5
}
    1f78:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1f7c:	fffe07b7          	lui	a5,0xfffe0
    1f80:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1f84:	000207b7          	lui	a5,0x20
    1f88:	00f57533          	and	a0,a0,a5
    1f8c:	00008067          	ret

00001f90 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    1f90:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1f94:	fffe07b7          	lui	a5,0xfffe0
    1f98:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1f9c:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    1fa0:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1fa4:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1fa8:	3ff00593          	li	a1,1023
    1fac:	00f5ea63          	bltu	a1,a5,1fc0 <neorv32_uart_setup+0x30>
    1fb0:	0300006f          	j	1fe0 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1fb4:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1fb8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1fbc:	00f5fe63          	bgeu	a1,a5,1fd8 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    1fc0:	ffe68713          	addi	a4,a3,-2
    1fc4:	ffd77713          	andi	a4,a4,-3
    1fc8:	fe0706e3          	beqz	a4,1fb4 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1fcc:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    1fd0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1fd4:	fef5e6e3          	bltu	a1,a5,1fc0 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1fd8:	00369693          	slli	a3,a3,0x3
    1fdc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1fe0:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1fe4:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1fe8:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1fec:	3ff7f793          	andi	a5,a5,1023
    1ff0:	00d66633          	or	a2,a2,a3
    1ff4:	00679793          	slli	a5,a5,0x6
    1ff8:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1ffc:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    2000:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2004:	00d50463          	beq	a0,a3,200c <__neorv32_ram_size+0xc>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2008:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    200c:	00e52023          	sw	a4,0(a0)
}
    2010:	00008067          	ret

00002014 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2014:	00052783          	lw	a5,0(a0)
    2018:	00c79713          	slli	a4,a5,0xc
    201c:	fe075ce3          	bgez	a4,2014 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2020:	00b52223          	sw	a1,4(a0)
}
    2024:	00008067          	ret

00002028 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2028:	0005c683          	lbu	a3,0(a1)
    202c:	02068863          	beqz	a3,205c <neorv32_uart_puts+0x34>
    2030:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2034:	00d00813          	li	a6,13
    if (c == '\n') {
    2038:	00a00593          	li	a1,10
    203c:	02b68263          	beq	a3,a1,2060 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2040:	00052783          	lw	a5,0(a0)
    2044:	00c79713          	slli	a4,a5,0xc
    2048:	fe075ce3          	bgez	a4,2040 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    204c:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    2050:	00064683          	lbu	a3,0(a2)
    2054:	00160613          	addi	a2,a2,1
    2058:	fe0692e3          	bnez	a3,203c <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    205c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2060:	00052783          	lw	a5,0(a0)
    2064:	00c79713          	slli	a4,a5,0xc
    2068:	fe075ce3          	bgez	a4,2060 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    206c:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2070:	fd1ff06f          	j	2040 <neorv32_uart_puts+0x18>

00002074 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    2074:	fa010113          	addi	sp,sp,-96
    2078:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    207c:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    2080:	00012e23          	sw	zero,28(sp)
    2084:	02012023          	sw	zero,32(sp)
    2088:	02012223          	sw	zero,36(sp)
    208c:	02012423          	sw	zero,40(sp)
    2090:	02012623          	sw	zero,44(sp)
    2094:	02012823          	sw	zero,48(sp)
    2098:	02012a23          	sw	zero,52(sp)
    209c:	02012c23          	sw	zero,56(sp)
    20a0:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    20a4:	0a070e63          	beqz	a4,2160 <neorv32_uart_vprintf+0xec>
    20a8:	05212823          	sw	s2,80(sp)
    20ac:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    20b0:	00003937          	lui	s2,0x3
      switch (c) {
    20b4:	000039b7          	lui	s3,0x3
    20b8:	04812c23          	sw	s0,88(sp)
    20bc:	04912a23          	sw	s1,84(sp)
    20c0:	05412423          	sw	s4,72(sp)
    20c4:	00060813          	mv	a6,a2
    20c8:	05512223          	sw	s5,68(sp)
    20cc:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    20d0:	c2990913          	addi	s2,s2,-983 # 2c29 <_ctype_+0x1>
      switch (c) {
    20d4:	bd098993          	addi	s3,s3,-1072 # 2bd0 <vww_weights+0x124>
  while ((c = *format++)) {
    20d8:	00158613          	addi	a2,a1,1
    if (c == '%') {
    20dc:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    20e0:	00a00a13          	li	s4,10
    if (c == '%') {
    20e4:	0c971063          	bne	a4,s1,21a4 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    20e8:	0015c783          	lbu	a5,1(a1)
    20ec:	00100693          	li	a3,1
    20f0:	00258a93          	addi	s5,a1,2
    20f4:	01278733          	add	a4,a5,s2
    20f8:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    20fc:	00377713          	andi	a4,a4,3
    2100:	0cd70063          	beq	a4,a3,21c0 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    2104:	02978063          	beq	a5,s1,2124 <neorv32_uart_vprintf+0xb0>
    2108:	f9d78713          	addi	a4,a5,-99
    210c:	01500693          	li	a3,21
    2110:	04e6ee63          	bltu	a3,a4,216c <neorv32_uart_vprintf+0xf8>
    2114:	00271713          	slli	a4,a4,0x2
    2118:	01370733          	add	a4,a4,s3
    211c:	00072703          	lw	a4,0(a4)
    2120:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2124:	00042783          	lw	a5,0(s0)
    2128:	00c79713          	slli	a4,a5,0xc
    212c:	fe075ce3          	bgez	a4,2124 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2130:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    2134:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2138:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    213c:	0005c703          	lbu	a4,0(a1)
    2140:	00158613          	addi	a2,a1,1
    2144:	fa0710e3          	bnez	a4,20e4 <neorv32_uart_vprintf+0x70>
    2148:	05812403          	lw	s0,88(sp)
    214c:	05412483          	lw	s1,84(sp)
    2150:	05012903          	lw	s2,80(sp)
    2154:	04c12983          	lw	s3,76(sp)
    2158:	04812a03          	lw	s4,72(sp)
    215c:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    2160:	05c12083          	lw	ra,92(sp)
    2164:	06010113          	addi	sp,sp,96
    2168:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    216c:	00042703          	lw	a4,0(s0)
    2170:	00c71693          	slli	a3,a4,0xc
    2174:	fe06dce3          	bgez	a3,216c <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2178:	02500713          	li	a4,37
    217c:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2180:	00042703          	lw	a4,0(s0)
    2184:	00c71693          	slli	a3,a4,0xc
    2188:	fe06dce3          	bgez	a3,2180 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    218c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2190:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    2194:	0005c703          	lbu	a4,0(a1)
    2198:	00158613          	addi	a2,a1,1
    219c:	fa0706e3          	beqz	a4,2148 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    21a0:	f49704e3          	beq	a4,s1,20e8 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    21a4:	25470263          	beq	a4,s4,23e8 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    21a8:	00042783          	lw	a5,0(s0)
    21ac:	00c79693          	slli	a3,a5,0xc
    21b0:	fe06dce3          	bgez	a3,21a8 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    21b4:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    21b8:	00060593          	mv	a1,a2
    21bc:	fd9ff06f          	j	2194 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    21c0:	02078793          	addi	a5,a5,32
      switch (c) {
    21c4:	0ff7f793          	zext.b	a5,a5
    21c8:	f3dff06f          	j	2104 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    21cc:	00082583          	lw	a1,0(a6)
    21d0:	00480893          	addi	a7,a6,4
    21d4:	01000613          	li	a2,16
    21d8:	01c10513          	addi	a0,sp,28
    21dc:	01112623          	sw	a7,12(sp)
    21e0:	a84ff0ef          	jal	1464 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    21e4:	01c10513          	addi	a0,sp,28
    21e8:	414000ef          	jal	25fc <strlen>
          while (i--) { // add leading zeros
    21ec:	00800793          	li	a5,8
    21f0:	00c12883          	lw	a7,12(sp)
    21f4:	02f50663          	beq	a0,a5,2220 <neorv32_uart_vprintf+0x1ac>
    21f8:	00700693          	li	a3,7
    21fc:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2200:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2204:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2208:	00042783          	lw	a5,0(s0)
    220c:	00c79713          	slli	a4,a5,0xc
    2210:	fe075ce3          	bgez	a4,2208 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2214:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2218:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    221c:	fec696e3          	bne	a3,a2,2208 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    2220:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2224:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2228:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    222c:	f60684e3          	beqz	a3,2194 <neorv32_uart_vprintf+0x120>
    2230:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    2234:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2238:	00d00513          	li	a0,13
    if (c == '\n') {
    223c:	02b68663          	beq	a3,a1,2268 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2240:	00042783          	lw	a5,0(s0)
    2244:	00c79713          	slli	a4,a5,0xc
    2248:	fe075ce3          	bgez	a4,2240 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    224c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2250:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2254:	fff64683          	lbu	a3,-1(a2)
    2258:	fe0692e3          	bnez	a3,223c <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    225c:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2260:	000a8593          	mv	a1,s5
    2264:	f31ff06f          	j	2194 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2268:	00042783          	lw	a5,0(s0)
    226c:	00c79713          	slli	a4,a5,0xc
    2270:	fe075ce3          	bgez	a4,2268 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2274:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2278:	fc9ff06f          	j	2240 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    227c:	00082583          	lw	a1,0(a6)
    2280:	00480893          	addi	a7,a6,4
          if (n < 0) {
    2284:	1605ce63          	bltz	a1,2400 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    2288:	00a00613          	li	a2,10
    228c:	01c10513          	addi	a0,sp,28
    2290:	01112623          	sw	a7,12(sp)
    2294:	9d0ff0ef          	jal	1464 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    2298:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    229c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    22a0:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    22a4:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    22a8:	ee0686e3          	beqz	a3,2194 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    22ac:	00a00593          	li	a1,10
  while ((c = *s++)) {
    22b0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22b4:	00d00513          	li	a0,13
    if (c == '\n') {
    22b8:	02b68263          	beq	a3,a1,22dc <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22bc:	00042783          	lw	a5,0(s0)
    22c0:	00c79713          	slli	a4,a5,0xc
    22c4:	fe075ce3          	bgez	a4,22bc <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    22c8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22cc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    22d0:	fff64683          	lbu	a3,-1(a2)
    22d4:	f80684e3          	beqz	a3,225c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    22d8:	feb692e3          	bne	a3,a1,22bc <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22dc:	00042783          	lw	a5,0(s0)
    22e0:	00c79713          	slli	a4,a5,0xc
    22e4:	fe075ce3          	bgez	a4,22dc <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    22e8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22ec:	fd1ff06f          	j	22bc <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    22f0:	00082683          	lw	a3,0(a6)
    22f4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    22f8:	00042783          	lw	a5,0(s0)
    22fc:	00c79713          	slli	a4,a5,0xc
    2300:	fe075ce3          	bgez	a4,22f8 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2304:	0ff6f793          	zext.b	a5,a3
    2308:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    230c:	000a8593          	mv	a1,s5
          break;
    2310:	e85ff06f          	j	2194 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2314:	00082583          	lw	a1,0(a6)
    2318:	00480893          	addi	a7,a6,4
    231c:	00a00613          	li	a2,10
    2320:	01c10513          	addi	a0,sp,28
    2324:	01112623          	sw	a7,12(sp)
    2328:	93cff0ef          	jal	1464 <neorv32_aux_itoa>
    232c:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    2330:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2334:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2338:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    233c:	e4068ce3          	beqz	a3,2194 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    2340:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2344:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2348:	00d00513          	li	a0,13
    if (c == '\n') {
    234c:	02b68263          	beq	a3,a1,2370 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2350:	00042783          	lw	a5,0(s0)
    2354:	00c79713          	slli	a4,a5,0xc
    2358:	fe075ce3          	bgez	a4,2350 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    235c:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2360:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2364:	fff64683          	lbu	a3,-1(a2)
    2368:	ee068ae3          	beqz	a3,225c <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    236c:	feb692e3          	bne	a3,a1,2350 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2370:	00042783          	lw	a5,0(s0)
    2374:	00c79713          	slli	a4,a5,0xc
    2378:	fe075ce3          	bgez	a4,2370 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    237c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2380:	fd1ff06f          	j	2350 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    2384:	00082783          	lw	a5,0(a6)
    2388:	00480513          	addi	a0,a6,4
    238c:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    2390:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    2394:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2398:	de068ee3          	beqz	a3,2194 <neorv32_uart_vprintf+0x120>
    239c:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    23a0:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23a4:	00d00813          	li	a6,13
    if (c == '\n') {
    23a8:	02b68663          	beq	a3,a1,23d4 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23ac:	00042783          	lw	a5,0(s0)
    23b0:	00c79713          	slli	a4,a5,0xc
    23b4:	fe075ce3          	bgez	a4,23ac <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23b8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    23bc:	00064683          	lbu	a3,0(a2)
    23c0:	00160613          	addi	a2,a2,1
    23c4:	fe0692e3          	bnez	a3,23a8 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    23c8:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    23cc:	000a8593          	mv	a1,s5
    23d0:	dc5ff06f          	j	2194 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23d4:	00042783          	lw	a5,0(s0)
    23d8:	00c79713          	slli	a4,a5,0xc
    23dc:	fe075ce3          	bgez	a4,23d4 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23e0:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23e4:	fc9ff06f          	j	23ac <neorv32_uart_vprintf+0x338>
    23e8:	00042783          	lw	a5,0(s0)
    23ec:	00c79693          	slli	a3,a5,0xc
    23f0:	fe06dce3          	bgez	a3,23e8 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23f4:	00d00793          	li	a5,13
    23f8:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23fc:	dadff06f          	j	21a8 <neorv32_uart_vprintf+0x134>
            n = -n;
    2400:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2404:	00042783          	lw	a5,0(s0)
    2408:	00c79713          	slli	a4,a5,0xc
    240c:	fe075ce3          	bgez	a4,2404 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2410:	02d00793          	li	a5,45
    2414:	00f42223          	sw	a5,4(s0)
    2418:	e71ff06f          	j	2288 <neorv32_uart_vprintf+0x214>

0000241c <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    241c:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    2420:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2424:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2428:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    242c:	00112e23          	sw	ra,28(sp)
    2430:	02d12623          	sw	a3,44(sp)
    2434:	02e12823          	sw	a4,48(sp)
    2438:	02f12a23          	sw	a5,52(sp)
    243c:	03012c23          	sw	a6,56(sp)
    2440:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2444:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2448:	c2dff0ef          	jal	2074 <neorv32_uart_vprintf>
  va_end(args);
}
    244c:	01c12083          	lw	ra,28(sp)
    2450:	04010113          	addi	sp,sp,64
    2454:	00008067          	ret

00002458 <memset>:
    2458:	01f00793          	li	a5,31
    245c:	00050693          	mv	a3,a0
    2460:	10c7f463          	bgeu	a5,a2,2568 <memset+0x110>
    2464:	0036f713          	andi	a4,a3,3
    2468:	02070663          	beqz	a4,2494 <memset+0x3c>
    246c:	00000297          	auipc	t0,0x0
    2470:	00271313          	slli	t1,a4,0x2
    2474:	006282b3          	add	t0,t0,t1
    2478:	00008313          	mv	t1,ra
    247c:	17c280e7          	jalr	380(t0) # 25e8 <memset+0x190>
    2480:	00030093          	mv	ra,t1
    2484:	ffc70713          	addi	a4,a4,-4
    2488:	00e60633          	add	a2,a2,a4
    248c:	40e686b3          	sub	a3,a3,a4
    2490:	0cc7fc63          	bgeu	a5,a2,2568 <memset+0x110>
    2494:	00059463          	bnez	a1,249c <memset+0x44>
    2498:	0180006f          	j	24b0 <memset+0x58>
    249c:	0ff5f593          	zext.b	a1,a1
    24a0:	00859293          	slli	t0,a1,0x8
    24a4:	0055e5b3          	or	a1,a1,t0
    24a8:	01059293          	slli	t0,a1,0x10
    24ac:	0055e5b3          	or	a1,a1,t0
    24b0:	ffc67293          	andi	t0,a2,-4
    24b4:	00568333          	add	t1,a3,t0
    24b8:	07c2f293          	andi	t0,t0,124
    24bc:	00028e63          	beqz	t0,24d8 <memset+0x80>
    24c0:	405002b3          	neg	t0,t0
    24c4:	08028293          	addi	t0,t0,128
    24c8:	405686b3          	sub	a3,a3,t0
    24cc:	00000397          	auipc	t2,0x0
    24d0:	005383b3          	add	t2,t2,t0
    24d4:	00c38067          	jr	12(t2) # 24d8 <memset+0x80>
    24d8:	00b6a023          	sw	a1,0(a3)
    24dc:	00b6a223          	sw	a1,4(a3)
    24e0:	00b6a423          	sw	a1,8(a3)
    24e4:	00b6a623          	sw	a1,12(a3)
    24e8:	00b6a823          	sw	a1,16(a3)
    24ec:	00b6aa23          	sw	a1,20(a3)
    24f0:	00b6ac23          	sw	a1,24(a3)
    24f4:	00b6ae23          	sw	a1,28(a3)
    24f8:	02b6a023          	sw	a1,32(a3)
    24fc:	02b6a223          	sw	a1,36(a3)
    2500:	02b6a423          	sw	a1,40(a3)
    2504:	02b6a623          	sw	a1,44(a3)
    2508:	02b6a823          	sw	a1,48(a3)
    250c:	02b6aa23          	sw	a1,52(a3)
    2510:	02b6ac23          	sw	a1,56(a3)
    2514:	02b6ae23          	sw	a1,60(a3)
    2518:	04b6a023          	sw	a1,64(a3)
    251c:	04b6a223          	sw	a1,68(a3)
    2520:	04b6a423          	sw	a1,72(a3)
    2524:	04b6a623          	sw	a1,76(a3)
    2528:	04b6a823          	sw	a1,80(a3)
    252c:	04b6aa23          	sw	a1,84(a3)
    2530:	04b6ac23          	sw	a1,88(a3)
    2534:	04b6ae23          	sw	a1,92(a3)
    2538:	06b6a023          	sw	a1,96(a3)
    253c:	06b6a223          	sw	a1,100(a3)
    2540:	06b6a423          	sw	a1,104(a3)
    2544:	06b6a623          	sw	a1,108(a3)
    2548:	06b6a823          	sw	a1,112(a3)
    254c:	06b6aa23          	sw	a1,116(a3)
    2550:	06b6ac23          	sw	a1,120(a3)
    2554:	06b6ae23          	sw	a1,124(a3)
    2558:	08068693          	addi	a3,a3,128
    255c:	f666eee3          	bltu	a3,t1,24d8 <memset+0x80>
    2560:	00367613          	andi	a2,a2,3
    2564:	08060a63          	beqz	a2,25f8 <memset+0x1a0>
    2568:	00000297          	auipc	t0,0x0
    256c:	40c78633          	sub	a2,a5,a2
    2570:	00261613          	slli	a2,a2,0x2
    2574:	00c282b3          	add	t0,t0,a2
    2578:	01428067          	jr	20(t0) # 257c <memset+0x124>
    257c:	00b68f23          	sb	a1,30(a3)
    2580:	00b68ea3          	sb	a1,29(a3)
    2584:	00b68e23          	sb	a1,28(a3)
    2588:	00b68da3          	sb	a1,27(a3)
    258c:	00b68d23          	sb	a1,26(a3)
    2590:	00b68ca3          	sb	a1,25(a3)
    2594:	00b68c23          	sb	a1,24(a3)
    2598:	00b68ba3          	sb	a1,23(a3)
    259c:	00b68b23          	sb	a1,22(a3)
    25a0:	00b68aa3          	sb	a1,21(a3)
    25a4:	00b68a23          	sb	a1,20(a3)
    25a8:	00b689a3          	sb	a1,19(a3)
    25ac:	00b68923          	sb	a1,18(a3)
    25b0:	00b688a3          	sb	a1,17(a3)
    25b4:	00b68823          	sb	a1,16(a3)
    25b8:	00b687a3          	sb	a1,15(a3)
    25bc:	00b68723          	sb	a1,14(a3)
    25c0:	00b686a3          	sb	a1,13(a3)
    25c4:	00b68623          	sb	a1,12(a3)
    25c8:	00b685a3          	sb	a1,11(a3)
    25cc:	00b68523          	sb	a1,10(a3)
    25d0:	00b684a3          	sb	a1,9(a3)
    25d4:	00b68423          	sb	a1,8(a3)
    25d8:	00b683a3          	sb	a1,7(a3)
    25dc:	00b68323          	sb	a1,6(a3)
    25e0:	00b682a3          	sb	a1,5(a3)
    25e4:	00b68223          	sb	a1,4(a3)
    25e8:	00b681a3          	sb	a1,3(a3)
    25ec:	00b68123          	sb	a1,2(a3)
    25f0:	00b680a3          	sb	a1,1(a3)
    25f4:	00b68023          	sb	a1,0(a3)
    25f8:	00008067          	ret

000025fc <strlen>:
    25fc:	00357793          	andi	a5,a0,3
    2600:	00050713          	mv	a4,a0
    2604:	04079c63          	bnez	a5,265c <strlen+0x60>
    2608:	7f7f86b7          	lui	a3,0x7f7f8
    260c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    2610:	fff00593          	li	a1,-1
    2614:	00072603          	lw	a2,0(a4)
    2618:	00470713          	addi	a4,a4,4
    261c:	00d677b3          	and	a5,a2,a3
    2620:	00d787b3          	add	a5,a5,a3
    2624:	00c7e7b3          	or	a5,a5,a2
    2628:	00d7e7b3          	or	a5,a5,a3
    262c:	feb784e3          	beq	a5,a1,2614 <strlen+0x18>
    2630:	ffc74683          	lbu	a3,-4(a4)
    2634:	40a707b3          	sub	a5,a4,a0
    2638:	04068463          	beqz	a3,2680 <strlen+0x84>
    263c:	ffd74683          	lbu	a3,-3(a4)
    2640:	02068c63          	beqz	a3,2678 <strlen+0x7c>
    2644:	ffe74503          	lbu	a0,-2(a4)
    2648:	00a03533          	snez	a0,a0
    264c:	00f50533          	add	a0,a0,a5
    2650:	ffe50513          	addi	a0,a0,-2
    2654:	00008067          	ret
    2658:	fa0688e3          	beqz	a3,2608 <strlen+0xc>
    265c:	00074783          	lbu	a5,0(a4)
    2660:	00170713          	addi	a4,a4,1
    2664:	00377693          	andi	a3,a4,3
    2668:	fe0798e3          	bnez	a5,2658 <strlen+0x5c>
    266c:	40a70733          	sub	a4,a4,a0
    2670:	fff70513          	addi	a0,a4,-1
    2674:	00008067          	ret
    2678:	ffd78513          	addi	a0,a5,-3
    267c:	00008067          	ret
    2680:	ffc78513          	addi	a0,a5,-4
    2684:	00008067          	ret
