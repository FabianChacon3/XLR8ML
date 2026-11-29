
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <neorv32_aux_itoa+0xa8>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00003397          	auipc	t2,0x3
      38:	e0438393          	addi	t2,t2,-508 # 2e38 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <packed_weights>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <packed_weights>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <packed_weights>
      54:	80000597          	auipc	a1,0x80000
      58:	24c58593          	addi	a1,a1,588 # 800002a0 <__crt0_bss_end>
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
     124:	5f040413          	addi	s0,s0,1520 # 2710 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	5e848493          	addi	s1,s1,1512 # 2710 <__fini_array_end>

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
     148:	cdc60613          	addi	a2,a2,-804 # e20 <main>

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
     184:	59040413          	addi	s0,s0,1424 # 2710 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00002497          	auipc	s1,0x2
     18c:	58848493          	addi	s1,s1,1416 # 2710 <__fini_array_end>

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

000001c0 <prepare_cfu_weights>:
}

static __attribute__((noinline)) void prepare_cfu_weights(void) {
    for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
        const int8_t *const w = vww_weights[channel];
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     1c0:	800007b7          	lui	a5,0x80000
     1c4:	d93cf837          	lui	a6,0xd93cf
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     1c8:	fd120537          	lui	a0,0xfd120
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     1cc:	81bc25b7          	lui	a1,0x81bc2
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     1d0:	d47dc637          	lui	a2,0xd47dc
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     1d4:	ebf986b7          	lui	a3,0xebf98
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     1d8:	ff390737          	lui	a4,0xff390
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     1dc:	00078793          	mv	a5,a5
     1e0:	a7f80813          	addi	a6,a6,-1409 # d93cea7f <__crt0_stack_top+0x593cca7f>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     1e4:	25650513          	addi	a0,a0,598 # fd120256 <__crt0_stack_top+0x7d11e256>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     1e8:	efa58593          	addi	a1,a1,-262 # 81bc1efa <__crt0_stack_top+0x1bbfefa>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     1ec:	84760613          	addi	a2,a2,-1977 # d47db847 <__crt0_stack_top+0x547d9847>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     1f0:	f5c68693          	addi	a3,a3,-164 # ebf97f5c <__crt0_stack_top+0x6bf95f5c>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     1f4:	ecd70713          	addi	a4,a4,-307 # ff38fecd <__crt0_stack_top+0x7f38decd>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     1f8:	3462d2b7          	lui	t0,0x3462d
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     1fc:	9de41fb7          	lui	t6,0x9de41
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     200:	f9602f37          	lui	t5,0xf9602
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     204:	81750eb7          	lui	t4,0x81750
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     208:	270f1e37          	lui	t3,0x270f1
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     20c:	0df98337          	lui	t1,0xdf98
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     210:	7ff008b7          	lui	a7,0x7ff00
     214:	0107a023          	sw	a6,0(a5) # 80000000 <packed_weights>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     218:	00a7a223          	sw	a0,4(a5)
     21c:	06200837          	lui	a6,0x6200
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     220:	81210537          	lui	a0,0x81210
     224:	00b7a423          	sw	a1,8(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     228:	00c7a623          	sw	a2,12(a5)
     22c:	18ee15b7          	lui	a1,0x18ee1
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     230:	16b3d637          	lui	a2,0x16b3d
     234:	00d7a823          	sw	a3,16(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     238:	00e7aa23          	sw	a4,20(a5)
     23c:	81ea06b7          	lui	a3,0x81ea0
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     240:	190d8737          	lui	a4,0x190d8
     244:	a1128293          	addi	t0,t0,-1519 # 3462ca11 <__neorv32_rom_size+0x34628a11>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     248:	07ff8f93          	addi	t6,t6,127 # 9de4107f <__crt0_stack_top+0x1de3f07f>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     24c:	2e1f0f13          	addi	t5,t5,737 # f96022e1 <__crt0_stack_top+0x796002e1>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     250:	d46e8e93          	addi	t4,t4,-698 # 8174fd46 <__crt0_stack_top+0x174dd46>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     254:	cf5e0e13          	addi	t3,t3,-779 # 270f0cf5 <__neorv32_rom_size+0x270eccf5>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     258:	f1e30313          	addi	t1,t1,-226 # df97f1e <__neorv32_rom_size+0xdf93f1e>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     25c:	6fb88893          	addi	a7,a7,1787 # 7ff006fb <__neorv32_rom_size+0x7fefc6fb>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     260:	92a80813          	addi	a6,a6,-1750 # 61ff92a <__neorv32_rom_size+0x61fb92a>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     264:	9f950513          	addi	a0,a0,-1543 # 8120f9f9 <__crt0_stack_top+0x120d9f9>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     268:	0ef58593          	addi	a1,a1,239 # 18ee10ef <__neorv32_rom_size+0x18edd0ef>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     26c:	20060613          	addi	a2,a2,512 # 16b3d200 <__neorv32_rom_size+0x16b39200>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     270:	82968693          	addi	a3,a3,-2007 # 81e9f829 <__crt0_stack_top+0x1e9d829>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     274:	fe370713          	addi	a4,a4,-29 # 190d7fe3 <__neorv32_rom_size+0x190d3fe3>
     278:	0057ac23          	sw	t0,24(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     27c:	01f7ae23          	sw	t6,28(a5)
     280:	f06522b7          	lui	t0,0xf0652
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     284:	d7e7ffb7          	lui	t6,0xd7e7f
     288:	03e7a023          	sw	t5,32(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     28c:	03d7a223          	sw	t4,36(a5)
     290:	e5f78f37          	lui	t5,0xe5f78
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     294:	f7f5eeb7          	lui	t4,0xf7f5e
     298:	03c7a423          	sw	t3,40(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     29c:	0267a623          	sw	t1,44(a5)
     2a0:	da61fe37          	lui	t3,0xda61f
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2a4:	7f21e337          	lui	t1,0x7f21e
     2a8:	0317a823          	sw	a7,48(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     2ac:	0307aa23          	sw	a6,52(a5)
     2b0:	4b33d8b7          	lui	a7,0x4b33d
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2b4:	117f2837          	lui	a6,0x117f2
     2b8:	02a7ac23          	sw	a0,56(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     2bc:	02b7ae23          	sw	a1,60(a5)
     2c0:	2c235537          	lui	a0,0x2c235
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2c4:	2457c5b7          	lui	a1,0x2457c
     2c8:	04c7a023          	sw	a2,64(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     2cc:	04d7a223          	sw	a3,68(a5)
     2d0:	b981e637          	lui	a2,0xb981e
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2d4:	def316b7          	lui	a3,0xdef31
     2d8:	04e7a423          	sw	a4,72(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     2dc:	f57ff737          	lui	a4,0xf57ff
     2e0:	d4028293          	addi	t0,t0,-704 # f0651d40 <__crt0_stack_top+0x7064fd40>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2e4:	c16f8f93          	addi	t6,t6,-1002 # d7e7ec16 <__crt0_stack_top+0x57e7cc16>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     2e8:	1f2f0f13          	addi	t5,t5,498 # e5f781f2 <__crt0_stack_top+0x65f761f2>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2ec:	081e8e93          	addi	t4,t4,129 # f7f5e081 <__crt0_stack_top+0x77f5c081>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     2f0:	ff5e0e13          	addi	t3,t3,-11 # da61eff5 <__crt0_stack_top+0x5a61cff5>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2f4:	71d30313          	addi	t1,t1,1821 # 7f21e71d <__neorv32_rom_size+0x7f21a71d>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     2f8:	ae688893          	addi	a7,a7,-1306 # 4b33cae6 <__neorv32_rom_size+0x4b338ae6>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     2fc:	3e080813          	addi	a6,a6,992 # 117f23e0 <__neorv32_rom_size+0x117ee3e0>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     300:	81050513          	addi	a0,a0,-2032 # 2c234810 <__neorv32_rom_size+0x2c230810>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     304:	49158593          	addi	a1,a1,1169 # 2457c491 <__neorv32_rom_size+0x24578491>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     308:	89b60613          	addi	a2,a2,-1893 # b981d89b <__crt0_stack_top+0x3981b89b>
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     30c:	5f668693          	addi	a3,a3,1526 # def315f6 <__crt0_stack_top+0x5ef2f5f6>
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     310:	1d270713          	addi	a4,a4,466 # f57ff1d2 <__crt0_stack_top+0x757fd1d2>
     314:	0457a623          	sw	t0,76(a5)
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     318:	05f7a823          	sw	t6,80(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     31c:	05e7aa23          	sw	t5,84(a5)
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     320:	05d7ac23          	sw	t4,88(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     324:	05c7ae23          	sw	t3,92(a5)
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     328:	0667a023          	sw	t1,96(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     32c:	0717a223          	sw	a7,100(a5)
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     330:	0707a423          	sw	a6,104(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     334:	06a7a623          	sw	a0,108(a5)
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     338:	06b7a823          	sw	a1,112(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     33c:	06c7aa23          	sw	a2,116(a5)
        packed_weights[channel][0] = pack4(w[0], w[1], w[2], w[3]);
     340:	06d7ac23          	sw	a3,120(a5)
        packed_weights[channel][1] = pack4(w[4], w[5], w[6], w[7]);
     344:	06e7ae23          	sw	a4,124(a5)
    }
}
     348:	00008067          	ret

0000034c <layer_axi.constprop.0>:
        }
    }
}
#endif

static __attribute__((noinline)) uint32_t layer_axi(const int8_t *restrict input,
     34c:	f7010113          	addi	sp,sp,-144
     350:	08912423          	sw	s1,136(sp)
     354:	09212223          	sw	s2,132(sp)
     358:	09312023          	sw	s3,128(sp)
     35c:	07412e23          	sw	s4,124(sp)
     360:	08812623          	sw	s0,140(sp)
     364:	07512c23          	sw	s5,120(sp)
     368:	07612a23          	sw	s6,116(sp)
     36c:	07712823          	sw	s7,112(sp)
     370:	07812623          	sw	s8,108(sp)
     374:	07912423          	sw	s9,104(sp)
     378:	07a12223          	sw	s10,100(sp)
     37c:	07b12023          	sw	s11,96(sp)
           ((uint32_t)(uint8_t)third << 16) |
     380:	9401a683          	lw	a3,-1728(gp) # 80000140 <input_block>
     384:	94018793          	addi	a5,gp,-1728 # 80000140 <input_block>
     388:	0047a603          	lw	a2,4(a5)
    const uint32_t activation_start = phase_cycle();
#endif
    // All four output-channel groups consume the same activation block.
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
        const int8_t *const a = &input[4U * word];
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     38c:	f0000737          	lui	a4,0xf0000
     390:	00d72823          	sw	a3,16(a4) # f0000010 <__crt0_stack_top+0x6fffe010>
     394:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     398:	0087a683          	lw	a3,8(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     39c:	00c72a23          	sw	a2,20(a4) # f0000014 <__crt0_stack_top+0x6fffe014>
           ((uint32_t)(uint8_t)third << 16) |
     3a0:	00c7a603          	lw	a2,12(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     3a4:	f0000737          	lui	a4,0xf0000
     3a8:	00d72c23          	sw	a3,24(a4) # f0000018 <__crt0_stack_top+0x6fffe018>
     3ac:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     3b0:	0107a683          	lw	a3,16(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     3b4:	00c72e23          	sw	a2,28(a4) # f000001c <__crt0_stack_top+0x6fffe01c>
           ((uint32_t)(uint8_t)third << 16) |
     3b8:	0147a603          	lw	a2,20(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     3bc:	f0000737          	lui	a4,0xf0000
     3c0:	02d72023          	sw	a3,32(a4) # f0000020 <__crt0_stack_top+0x6fffe020>
     3c4:	f0000737          	lui	a4,0xf0000
           ((uint32_t)(uint8_t)third << 16) |
     3c8:	0187a683          	lw	a3,24(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     3cc:	02c72223          	sw	a2,36(a4) # f0000024 <__crt0_stack_top+0x6fffe024>
           ((uint32_t)(uint8_t)third << 16) |
     3d0:	01c7a703          	lw	a4,28(a5)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     3d4:	f00007b7          	lui	a5,0xf0000
     3d8:	02d7a423          	sw	a3,40(a5) # f0000028 <__crt0_stack_top+0x6fffe028>
     3dc:	f00007b7          	lui	a5,0xf0000
     3e0:	00003337          	lui	t1,0x3
     3e4:	000038b7          	lui	a7,0x3
     3e8:	02e7a623          	sw	a4,44(a5) # f000002c <__crt0_stack_top+0x6fffe02c>
    for (uint32_t word = 0; word < BLOCK_INPUTS / 4U; ++word) {
     3ec:	96018e13          	addi	t3,gp,-1696 # 80000160 <corrected_bias>
     3f0:	800007b7          	lui	a5,0x80000
     3f4:	b6830313          	addi	t1,t1,-1176 # 2b68 <vww_shift>
     3f8:	b7888893          	addi	a7,a7,-1160 # 2b78 <vww_multiplier>
#else
        {
            const uint32_t weight_word = B_FIRST_WORD;
#endif
            for (uint32_t k = 0; k < INPUT_CHANNELS; ++k) {
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     3fc:	f0000837          	lui	a6,0xf0000
     400:	0bd78793          	addi	a5,a5,189 # 800000bd <output_cfu+0x3d>
     404:	03c12623          	sw	t3,44(sp)
     408:	02612423          	sw	t1,40(sp)
     40c:	03112223          	sw	a7,36(sp)
     410:	04080813          	addi	a6,a6,64 # f0000040 <__crt0_stack_top+0x6fffe040>
     414:	f0000537          	lui	a0,0xf0000
     418:	f00005b7          	lui	a1,0xf0000
     41c:	f0000637          	lui	a2,0xf0000
     420:	f00006b7          	lui	a3,0xf0000
     424:	f0000737          	lui	a4,0xf0000
     428:	05012223          	sw	a6,68(sp)
     42c:	00003eb7          	lui	t4,0x3
     430:	04450513          	addi	a0,a0,68 # f0000044 <__crt0_stack_top+0x6fffe044>
     434:	04858593          	addi	a1,a1,72 # f0000048 <__crt0_stack_top+0x6fffe048>
     438:	04c60613          	addi	a2,a2,76 # f000004c <__crt0_stack_top+0x6fffe04c>
     43c:	05068693          	addi	a3,a3,80 # f0000050 <__crt0_stack_top+0x6fffe050>
     440:	05470713          	addi	a4,a4,84 # f0000054 <__crt0_stack_top+0x6fffe054>
     444:	04f12e23          	sw	a5,92(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     448:	00300793          	li	a5,3
     44c:	bb8e8a13          	addi	s4,t4,-1096 # 2bb8 <vww_weights>
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     450:	04a12423          	sw	a0,72(sp)
     454:	04b12623          	sw	a1,76(sp)
     458:	04c12823          	sw	a2,80(sp)
     45c:	04d12a23          	sw	a3,84(sp)
     460:	04e12c23          	sw	a4,88(sp)
        regs[A_FIRST_WORD + word] = pack4(a[0], a[1], a[2], a[3]);
     464:	02f12823          	sw	a5,48(sp)
    uint32_t polls = 0;
     468:	02012a23          	sw	zero,52(sp)
        do {
            ++tile_polls;
            if ((regs[STATUS_WORD] & 1U) != 0U) {
                break;
            }
            if (tile_polls == POLL_LIMIT) {
     46c:	20000993          	li	s3,512
    if (result > VWW_ACT_MAX) {
     470:	07f00913          	li	s2,127
    if (result < VWW_ACT_MIN) {
     474:	f8000493          	li	s1,-128
           ((uint32_t)(uint8_t)second << 8) |
     478:	008a4783          	lbu	a5,8(s4)
           ((uint32_t)(uint8_t)third << 16) |
     47c:	010a4683          	lbu	a3,16(s4)
    return (uint32_t)(uint8_t)first |
     480:	000a4603          	lbu	a2,0(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     484:	018a4703          	lbu	a4,24(s4)
           ((uint32_t)(uint8_t)third << 16) |
     488:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     48c:	00879793          	slli	a5,a5,0x8
     490:	00d7e7b3          	or	a5,a5,a3
     494:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     498:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     49c:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     4a0:	04412703          	lw	a4,68(sp)
     4a4:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     4a8:	009a4783          	lbu	a5,9(s4)
           ((uint32_t)(uint8_t)third << 16) |
     4ac:	011a4683          	lbu	a3,17(s4)
    return (uint32_t)(uint8_t)first |
     4b0:	001a4603          	lbu	a2,1(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     4b4:	019a4703          	lbu	a4,25(s4)
           ((uint32_t)(uint8_t)third << 16) |
     4b8:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     4bc:	00879793          	slli	a5,a5,0x8
     4c0:	00d7e7b3          	or	a5,a5,a3
     4c4:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     4c8:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     4cc:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     4d0:	04812703          	lw	a4,72(sp)
     4d4:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     4d8:	00aa4783          	lbu	a5,10(s4)
           ((uint32_t)(uint8_t)third << 16) |
     4dc:	012a4683          	lbu	a3,18(s4)
    return (uint32_t)(uint8_t)first |
     4e0:	002a4603          	lbu	a2,2(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     4e4:	01aa4703          	lbu	a4,26(s4)
           ((uint32_t)(uint8_t)third << 16) |
     4e8:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     4ec:	00879793          	slli	a5,a5,0x8
     4f0:	00d7e7b3          	or	a5,a5,a3
     4f4:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     4f8:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     4fc:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     500:	04c12703          	lw	a4,76(sp)
     504:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     508:	00ba4783          	lbu	a5,11(s4)
           ((uint32_t)(uint8_t)third << 16) |
     50c:	013a4683          	lbu	a3,19(s4)
    return (uint32_t)(uint8_t)first |
     510:	003a4603          	lbu	a2,3(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     514:	01ba4703          	lbu	a4,27(s4)
           ((uint32_t)(uint8_t)third << 16) |
     518:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     51c:	00879793          	slli	a5,a5,0x8
     520:	00d7e7b3          	or	a5,a5,a3
     524:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     528:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     52c:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     530:	05012703          	lw	a4,80(sp)
     534:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     538:	00ca4783          	lbu	a5,12(s4)
           ((uint32_t)(uint8_t)third << 16) |
     53c:	014a4683          	lbu	a3,20(s4)
    return (uint32_t)(uint8_t)first |
     540:	004a4603          	lbu	a2,4(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     544:	01ca4703          	lbu	a4,28(s4)
           ((uint32_t)(uint8_t)third << 16) |
     548:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     54c:	00879793          	slli	a5,a5,0x8
     550:	00d7e7b3          	or	a5,a5,a3
     554:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     558:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     55c:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     560:	05412703          	lw	a4,84(sp)
     564:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     568:	00da4783          	lbu	a5,13(s4)
           ((uint32_t)(uint8_t)third << 16) |
     56c:	015a4683          	lbu	a3,21(s4)
    return (uint32_t)(uint8_t)first |
     570:	005a4603          	lbu	a2,5(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     574:	01da4703          	lbu	a4,29(s4)
           ((uint32_t)(uint8_t)third << 16) |
     578:	01069693          	slli	a3,a3,0x10
           ((uint32_t)(uint8_t)second << 8) |
     57c:	00879793          	slli	a5,a5,0x8
     580:	00d7e7b3          	or	a5,a5,a3
     584:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     588:	01871713          	slli	a4,a4,0x18
           ((uint32_t)(uint8_t)third << 16) |
     58c:	00e7e7b3          	or	a5,a5,a4
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     590:	05812703          	lw	a4,88(sp)
     594:	00f72023          	sw	a5,0(a4)
           ((uint32_t)(uint8_t)second << 8) |
     598:	00ea4783          	lbu	a5,14(s4)
           ((uint32_t)(uint8_t)third << 16) |
     59c:	016a4703          	lbu	a4,22(s4)
    return (uint32_t)(uint8_t)first |
     5a0:	006a4603          	lbu	a2,6(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     5a4:	01ea4683          	lbu	a3,30(s4)
           ((uint32_t)(uint8_t)third << 16) |
     5a8:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     5ac:	00879793          	slli	a5,a5,0x8
     5b0:	00e7e7b3          	or	a5,a5,a4
     5b4:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)fourth << 24);
     5b8:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)third << 16) |
     5bc:	00d7e7b3          	or	a5,a5,a3
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     5c0:	f0000737          	lui	a4,0xf0000
     5c4:	04f72c23          	sw	a5,88(a4) # f0000058 <__crt0_stack_top+0x6fffe058>
           ((uint32_t)(uint8_t)second << 8) |
     5c8:	00fa4783          	lbu	a5,15(s4)
           ((uint32_t)(uint8_t)third << 16) |
     5cc:	017a4703          	lbu	a4,23(s4)
    return (uint32_t)(uint8_t)first |
     5d0:	007a4603          	lbu	a2,7(s4)
           ((uint32_t)(uint8_t)fourth << 24);
     5d4:	01fa4683          	lbu	a3,31(s4)
           ((uint32_t)(uint8_t)third << 16) |
     5d8:	01071713          	slli	a4,a4,0x10
           ((uint32_t)(uint8_t)second << 8) |
     5dc:	00879793          	slli	a5,a5,0x8
     5e0:	00e7e7b3          	or	a5,a5,a4
           ((uint32_t)(uint8_t)fourth << 24);
     5e4:	01869693          	slli	a3,a3,0x18
           ((uint32_t)(uint8_t)second << 8) |
     5e8:	00c7e7b3          	or	a5,a5,a2
           ((uint32_t)(uint8_t)third << 16) |
     5ec:	00d7e7b3          	or	a5,a5,a3
                regs[weight_word + k] = pack4(vww_weights[first + 0U][k],
     5f0:	f0000737          	lui	a4,0xf0000
     5f4:	04f72e23          	sw	a5,92(a4) # f000005c <__crt0_stack_top+0x6fffe05c>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     5f8:	f00006b7          	lui	a3,0xf0000
        regs[START_WORD] = 1U;
     5fc:	00100713          	li	a4,1
     600:	f00007b7          	lui	a5,0xf0000
     604:	00e7a023          	sw	a4,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     608:	00468693          	addi	a3,a3,4 # f0000004 <__crt0_stack_top+0x6fffe004>
        uint32_t tile_polls = 0;
     60c:	00000713          	li	a4,0
     610:	0080006f          	j	618 <layer_axi.constprop.0+0x2cc>
            if (tile_polls == POLL_LIMIT) {
     614:	43370663          	beq	a4,s3,a40 <layer_axi.constprop.0+0x6f4>
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     618:	0006a783          	lw	a5,0(a3)
            ++tile_polls;
     61c:	00170713          	addi	a4,a4,1
            if ((regs[STATUS_WORD] & 1U) != 0U) {
     620:	0017f793          	andi	a5,a5,1
     624:	fe0788e3          	beqz	a5,614 <layer_axi.constprop.0+0x2c8>
                return 0;
            }
        } while (true);
        polls += tile_polls;
     628:	03412783          	lw	a5,52(sp)
#ifdef VWW_GROUP_ACCUMULATORS
                const int32_t raw = accumulated[index];
#else
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
#endif
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     62c:	02c12f03          	lw	t5,44(sp)
        polls += tile_polls;
     630:	00e787b3          	add	a5,a5,a4
     634:	02f12a23          	sw	a5,52(sp)
    const int32_t shift = vww_shift[channel];
     638:	02812783          	lw	a5,40(sp)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     63c:	00cf2f03          	lw	t5,12(t5)
    const int32_t shift = vww_shift[channel];
     640:	00078b83          	lb	s7,0(a5)
     644:	00178b03          	lb	s6,1(a5)
     648:	00278a83          	lb	s5,2(a5)
     64c:	00378403          	lb	s0,3(a5)
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     650:	41700eb3          	neg	t4,s7
     654:	41fbd793          	srai	a5,s7,0x1f
     658:	00fefeb3          	and	t4,t4,a5
     65c:	41600e33          	neg	t3,s6
     660:	41fb5793          	srai	a5,s6,0x1f
     664:	00fe7e33          	and	t3,t3,a5
     668:	41500333          	neg	t1,s5
     66c:	41fad793          	srai	a5,s5,0x1f
     670:	00f37333          	and	t1,t1,a5
     674:	408008b3          	neg	a7,s0
     678:	41f45793          	srai	a5,s0,0x1f
     67c:	00f8f8b3          	and	a7,a7,a5
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     680:	00100793          	li	a5,1
     684:	01d79833          	sll	a6,a5,t4
     688:	01c79533          	sll	a0,a5,t3
     68c:	006795b3          	sll	a1,a5,t1
     690:	01179633          	sll	a2,a5,a7
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     694:	02c12783          	lw	a5,44(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     698:	fff80813          	addi	a6,a6,-1
     69c:	fff50513          	addi	a0,a0,-1
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6a0:	0007a383          	lw	t2,0(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     6a4:	02412783          	lw	a5,36(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     6a8:	fff58593          	addi	a1,a1,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6ac:	fffb4d13          	not	s10,s6
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     6b0:	0007a683          	lw	a3,0(a5)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6b4:	02c12783          	lw	a5,44(sp)
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     6b8:	fff60613          	addi	a2,a2,-1
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6bc:	fffacc93          	not	s9,s5
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6c0:	0047a283          	lw	t0,4(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     6c4:	02412783          	lw	a5,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6c8:	41fd5d13          	srai	s10,s10,0x1f
     6cc:	fff44c13          	not	s8,s0
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     6d0:	0047a703          	lw	a4,4(a5)
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6d4:	02c12783          	lw	a5,44(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6d8:	41fcdc93          	srai	s9,s9,0x1f
     6dc:	41fc5c13          	srai	s8,s8,0x1f
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     6e0:	0087af83          	lw	t6,8(a5)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     6e4:	02412783          	lw	a5,36(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6e8:	fffbcd93          	not	s11,s7
     6ec:	41fddd93          	srai	s11,s11,0x1f
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     6f0:	0087a783          	lw	a5,8(a5)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     6f4:	01bbfdb3          	and	s11,s7,s11
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     6f8:	02f12c23          	sw	a5,56(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     6fc:	00185793          	srli	a5,a6,0x1
     700:	00f12423          	sw	a5,8(sp)
     704:	00155793          	srli	a5,a0,0x1
     708:	00f12823          	sw	a5,16(sp)
     70c:	0015d793          	srli	a5,a1,0x1
     710:	00f12c23          	sw	a5,24(sp)
     714:	00165793          	srli	a5,a2,0x1
     718:	02f12e23          	sw	a5,60(sp)
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     71c:	01ab77b3          	and	a5,s6,s10
     720:	00f12623          	sw	a5,12(sp)
     724:	019af7b3          	and	a5,s5,s9
     728:	00f12a23          	sw	a5,20(sp)
     72c:	018477b3          	and	a5,s0,s8
     730:	00f12e23          	sw	a5,28(sp)
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     734:	02412783          	lw	a5,36(sp)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     738:	f0000437          	lui	s0,0xf0000
    const uint32_t threshold = (mask >> 1) + (value < 0);
     73c:	f0000ab7          	lui	s5,0xf0000
    const int32_t rounded = saturating_rounding_doubling_high_mul(scaled, vww_multiplier[channel]);
     740:	00c7ab83          	lw	s7,12(a5)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     744:	0cc40793          	addi	a5,s0,204 # f00000cc <__crt0_stack_top+0x6fffe0cc>
     748:	02f12023          	sw	a5,32(sp)
     74c:	05c12783          	lw	a5,92(sp)
     750:	03012403          	lw	s0,48(sp)
     754:	05412023          	sw	s4,64(sp)
     758:	03c12a03          	lw	s4,60(sp)
     75c:	00878b33          	add	s6,a5,s0
     760:	03812783          	lw	a5,56(sp)
    const uint32_t threshold = (mask >> 1) + (value < 0);
     764:	08ca8a93          	addi	s5,s5,140 # f000008c <__crt0_stack_top+0x6fffe08c>
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     768:	ff4aa403          	lw	s0,-12(s5)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     76c:	40000cb7          	lui	s9,0x40000
     770:	00000c13          	li	s8,0
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     774:	00740433          	add	s0,s0,t2
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     778:	01b41433          	sll	s0,s0,s11
    const int64_t product = (int64_t)value * multiplier;
     77c:	02d41d33          	mulh	s10,s0,a3
     780:	02d40433          	mul	s0,s0,a3
    const int64_t nudge = product >= 0 ? half : 1 - half;
     784:	000d5863          	bgez	s10,794 <layer_axi.constprop.0+0x448>
     788:	c0000cb7          	lui	s9,0xc0000
     78c:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     790:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     794:	008c8433          	add	s0,s9,s0
     798:	01943cb3          	sltu	s9,s0,s9
     79c:	01ac0c33          	add	s8,s8,s10
     7a0:	018c8c33          	add	s8,s9,s8
     7a4:	41fc5c93          	srai	s9,s8,0x1f
     7a8:	001cdc93          	srli	s9,s9,0x1
     7ac:	008c8433          	add	s0,s9,s0
     7b0:	01943cb3          	sltu	s9,s0,s9
     7b4:	018c8cb3          	add	s9,s9,s8
     7b8:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7bc:	00812c03          	lw	s8,8(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     7c0:	01f45413          	srli	s0,s0,0x1f
     7c4:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     7c8:	01f45c93          	srli	s9,s0,0x1f
     7cc:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     7d0:	00887c33          	and	s8,a6,s0
    return (value >> exponent) + (remainder > threshold);
     7d4:	018cbc33          	sltu	s8,s9,s8
     7d8:	41d45433          	sra	s0,s0,t4
     7dc:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     7e0:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     7e4:	01895463          	bge	s2,s8,7ec <layer_axi.constprop.0+0x4a0>
     7e8:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     7ec:	009c5463          	bge	s8,s1,7f4 <layer_axi.constprop.0+0x4a8>
     7f0:	f8000c13          	li	s8,-128
    return (int8_t)result;
     7f4:	018b0023          	sb	s8,0(s6)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     7f8:	ff8aa403          	lw	s0,-8(s5)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     7fc:	00c12d03          	lw	s10,12(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     800:	40000cb7          	lui	s9,0x40000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     804:	00540433          	add	s0,s0,t0
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     808:	01a41433          	sll	s0,s0,s10
    const int64_t product = (int64_t)value * multiplier;
     80c:	02e41d33          	mulh	s10,s0,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     810:	00000c13          	li	s8,0
    const int64_t product = (int64_t)value * multiplier;
     814:	02e40433          	mul	s0,s0,a4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     818:	000d5863          	bgez	s10,828 <layer_axi.constprop.0+0x4dc>
     81c:	c0000cb7          	lui	s9,0xc0000
     820:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     824:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     828:	008c8433          	add	s0,s9,s0
     82c:	01943cb3          	sltu	s9,s0,s9
     830:	01ac0c33          	add	s8,s8,s10
     834:	018c8c33          	add	s8,s9,s8
     838:	41fc5c93          	srai	s9,s8,0x1f
     83c:	001cdc93          	srli	s9,s9,0x1
     840:	008c8433          	add	s0,s9,s0
     844:	01943cb3          	sltu	s9,s0,s9
     848:	018c8cb3          	add	s9,s9,s8
     84c:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     850:	01012c03          	lw	s8,16(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     854:	01f45413          	srli	s0,s0,0x1f
     858:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     85c:	01f45c93          	srli	s9,s0,0x1f
     860:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     864:	00857c33          	and	s8,a0,s0
    return (value >> exponent) + (remainder > threshold);
     868:	018cbc33          	sltu	s8,s9,s8
     86c:	41c45433          	sra	s0,s0,t3
     870:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     874:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     878:	01895463          	bge	s2,s8,880 <layer_axi.constprop.0+0x534>
     87c:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     880:	009c5463          	bge	s8,s1,888 <layer_axi.constprop.0+0x53c>
     884:	f8000c13          	li	s8,-128
    return (int8_t)result;
     888:	018b00a3          	sb	s8,1(s6)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     88c:	ffcaa403          	lw	s0,-4(s5)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     890:	01412d03          	lw	s10,20(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     894:	40000cb7          	lui	s9,0x40000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     898:	01f40433          	add	s0,s0,t6
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     89c:	01a41433          	sll	s0,s0,s10
    const int64_t product = (int64_t)value * multiplier;
     8a0:	02f41d33          	mulh	s10,s0,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     8a4:	00000c13          	li	s8,0
    const int64_t product = (int64_t)value * multiplier;
     8a8:	02f40433          	mul	s0,s0,a5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     8ac:	000d5863          	bgez	s10,8bc <layer_axi.constprop.0+0x570>
     8b0:	c0000cb7          	lui	s9,0xc0000
     8b4:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     8b8:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     8bc:	008c8433          	add	s0,s9,s0
     8c0:	01943cb3          	sltu	s9,s0,s9
     8c4:	01ac0c33          	add	s8,s8,s10
     8c8:	018c8c33          	add	s8,s9,s8
     8cc:	41fc5c93          	srai	s9,s8,0x1f
     8d0:	001cdc93          	srli	s9,s9,0x1
     8d4:	008c8433          	add	s0,s9,s0
     8d8:	01943cb3          	sltu	s9,s0,s9
     8dc:	018c8cb3          	add	s9,s9,s8
     8e0:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     8e4:	01812c03          	lw	s8,24(sp)
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     8e8:	01f45413          	srli	s0,s0,0x1f
     8ec:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     8f0:	01f45c93          	srli	s9,s0,0x1f
     8f4:	018c8cb3          	add	s9,s9,s8
    const uint32_t remainder = (uint32_t)value & mask;
     8f8:	0085fc33          	and	s8,a1,s0
    return (value >> exponent) + (remainder > threshold);
     8fc:	018cbc33          	sltu	s8,s9,s8
     900:	40645433          	sra	s0,s0,t1
     904:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     908:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     90c:	01895463          	bge	s2,s8,914 <layer_axi.constprop.0+0x5c8>
     910:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     914:	009c5463          	bge	s8,s1,91c <layer_axi.constprop.0+0x5d0>
     918:	f8000c13          	li	s8,-128
    return (int8_t)result;
     91c:	018b0123          	sb	s8,2(s6)
                const int32_t raw = (int32_t)regs[C_FIRST_WORD + index];
     920:	000aa403          	lw	s0,0(s5)
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     924:	01c12d03          	lw	s10,28(sp)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     928:	40000cb7          	lui	s9,0x40000
                output[pixel * OUTPUT_CHANNELS + channel] = requantize(raw + corrected_bias[channel],
     92c:	01e40433          	add	s0,s0,t5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     930:	01a41433          	sll	s0,s0,s10
    const int64_t product = (int64_t)value * multiplier;
     934:	03741d33          	mulh	s10,s0,s7
    const int64_t nudge = product >= 0 ? half : 1 - half;
     938:	00000c13          	li	s8,0
    const int64_t product = (int64_t)value * multiplier;
     93c:	03740433          	mul	s0,s0,s7
    const int64_t nudge = product >= 0 ? half : 1 - half;
     940:	000d5863          	bgez	s10,950 <layer_axi.constprop.0+0x604>
     944:	c0000cb7          	lui	s9,0xc0000
     948:	001c8c93          	addi	s9,s9,1 # c0000001 <__crt0_stack_top+0x3fffe001>
     94c:	fff00c13          	li	s8,-1
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     950:	008c8433          	add	s0,s9,s0
     954:	01943cb3          	sltu	s9,s0,s9
     958:	01ac0c33          	add	s8,s8,s10
     95c:	018c8c33          	add	s8,s9,s8
     960:	41fc5c93          	srai	s9,s8,0x1f
     964:	001cdc93          	srli	s9,s9,0x1
     968:	008c8433          	add	s0,s9,s0
     96c:	01943cb3          	sltu	s9,s0,s9
     970:	018c8cb3          	add	s9,s9,s8
     974:	001c9c93          	slli	s9,s9,0x1
     978:	01f45413          	srli	s0,s0,0x1f
     97c:	008c8433          	add	s0,s9,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     980:	01f45c93          	srli	s9,s0,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     984:	00867c33          	and	s8,a2,s0
    const uint32_t threshold = (mask >> 1) + (value < 0);
     988:	014c8cb3          	add	s9,s9,s4
    return (value >> exponent) + (remainder > threshold);
     98c:	018cbc33          	sltu	s8,s9,s8
     990:	41145433          	sra	s0,s0,a7
     994:	008c0c33          	add	s8,s8,s0
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     998:	f80c0c13          	addi	s8,s8,-128
    if (result > VWW_ACT_MAX) {
     99c:	01895463          	bge	s2,s8,9a4 <layer_axi.constprop.0+0x658>
     9a0:	07f00c13          	li	s8,127
    if (result < VWW_ACT_MIN) {
     9a4:	009c5463          	bge	s8,s1,9ac <layer_axi.constprop.0+0x660>
     9a8:	f8000c13          	li	s8,-128
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     9ac:	02012403          	lw	s0,32(sp)
    return (int8_t)result;
     9b0:	018b01a3          	sb	s8,3(s6)
        for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     9b4:	010a8a93          	addi	s5,s5,16
     9b8:	010b0b13          	addi	s6,s6,16
     9bc:	da8a96e3          	bne	s5,s0,768 <layer_axi.constprop.0+0x41c>
    for (uint32_t first = 0; first < OUTPUT_CHANNELS; first += OUTPUT_TILE_CHANNELS) {
     9c0:	02c12703          	lw	a4,44(sp)
     9c4:	03012783          	lw	a5,48(sp)
     9c8:	04012a03          	lw	s4,64(sp)
     9cc:	01070713          	addi	a4,a4,16
     9d0:	02e12623          	sw	a4,44(sp)
     9d4:	02812703          	lw	a4,40(sp)
     9d8:	00478793          	addi	a5,a5,4
     9dc:	02f12823          	sw	a5,48(sp)
     9e0:	00470713          	addi	a4,a4,4
     9e4:	02e12423          	sw	a4,40(sp)
     9e8:	02412703          	lw	a4,36(sp)
     9ec:	01300793          	li	a5,19
     9f0:	020a0a13          	addi	s4,s4,32
     9f4:	01070713          	addi	a4,a4,16
     9f8:	02e12223          	sw	a4,36(sp)
     9fc:	03012703          	lw	a4,48(sp)
     a00:	a6f71ce3          	bne	a4,a5,478 <layer_axi.constprop.0+0x12c>
        phase_cycles.accumulator_read += requantize_start - read_start;
        phase_cycles.requantize += end - requantize_start;
#endif
    }
    return polls;
}
     a04:	08c12403          	lw	s0,140(sp)
     a08:	03412503          	lw	a0,52(sp)
     a0c:	08812483          	lw	s1,136(sp)
     a10:	08412903          	lw	s2,132(sp)
     a14:	08012983          	lw	s3,128(sp)
     a18:	07c12a03          	lw	s4,124(sp)
     a1c:	07812a83          	lw	s5,120(sp)
     a20:	07412b03          	lw	s6,116(sp)
     a24:	07012b83          	lw	s7,112(sp)
     a28:	06c12c03          	lw	s8,108(sp)
     a2c:	06812c83          	lw	s9,104(sp)
     a30:	06412d03          	lw	s10,100(sp)
     a34:	06012d83          	lw	s11,96(sp)
     a38:	09010113          	addi	sp,sp,144
     a3c:	00008067          	ret
                return 0;
     a40:	02012a23          	sw	zero,52(sp)
     a44:	fc1ff06f          	j	a04 <layer_axi.constprop.0+0x6b8>

00000a48 <layer_sw.constprop.0>:
static __attribute__((noinline)) void layer_sw(const int8_t *restrict input,
     a48:	fc010113          	addi	sp,sp,-64
     a4c:	03712023          	sw	s7,32(sp)
     a50:	01812e23          	sw	s8,28(sp)
     a54:	01912c23          	sw	s9,24(sp)
     a58:	01a12a23          	sw	s10,20(sp)
     a5c:	01b12823          	sw	s11,16(sp)
     a60:	02812e23          	sw	s0,60(sp)
     a64:	02912c23          	sw	s1,56(sp)
     a68:	03212a23          	sw	s2,52(sp)
     a6c:	03312823          	sw	s3,48(sp)
     a70:	03412623          	sw	s4,44(sp)
     a74:	03512423          	sw	s5,40(sp)
     a78:	03612223          	sw	s6,36(sp)
     a7c:	94018f13          	addi	t5,gp,-1728 # 80000140 <input_block>
     a80:	90018f93          	addi	t6,gp,-1792 # 80000100 <output_sw>
     a84:	9a018b93          	addi	s7,gp,-1632 # 800001a0 <__neorv32_rte_vector_lut>
     a88:	00000813          	li	a6,0
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     a8c:	00100d13          	li	s10,1
    if (result > VWW_ACT_MAX) {
     a90:	07f00c93          	li	s9,127
    if (result < VWW_ACT_MIN) {
     a94:	f8000c13          	li	s8,-128
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     a98:	000037b7          	lui	a5,0x3
     a9c:	bb878693          	addi	a3,a5,-1096 # 2bb8 <vww_weights>
                acc += (int32_t)a[k] * weights[k];
     aa0:	000f0b03          	lb	s6,0(t5)
     aa4:	000037b7          	lui	a5,0x3
     aa8:	001f0a83          	lb	s5,1(t5)
     aac:	002f0a03          	lb	s4,2(t5)
     ab0:	003f0983          	lb	s3,3(t5)
     ab4:	004f0903          	lb	s2,4(t5)
     ab8:	005f0483          	lb	s1,5(t5)
     abc:	006f0403          	lb	s0,6(t5)
     ac0:	007f0383          	lb	t2,7(t5)
     ac4:	b6878e93          	addi	t4,a5,-1176 # 2b68 <vww_shift>
     ac8:	000037b7          	lui	a5,0x3
     acc:	96018893          	addi	a7,gp,-1696 # 80000160 <corrected_bias>
     ad0:	b7878e13          	addi	t3,a5,-1160 # 2b78 <vww_multiplier>
     ad4:	000f8313          	mv	t1,t6
     ad8:	01e12223          	sw	t5,4(sp)
     adc:	01f12423          	sw	t6,8(sp)
     ae0:	01012623          	sw	a6,12(sp)
     ae4:	00068583          	lb	a1,0(a3)
     ae8:	00168783          	lb	a5,1(a3)
     aec:	00268803          	lb	a6,2(a3)
     af0:	036585b3          	mul	a1,a1,s6
            int32_t acc = corrected_bias[channel];
     af4:	0008a503          	lw	a0,0(a7)
                acc += (int32_t)a[k] * weights[k];
     af8:	00368603          	lb	a2,3(a3)
     afc:	00468f03          	lb	t5,4(a3)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     b00:	c0000737          	lui	a4,0xc0000
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     b04:	00488893          	addi	a7,a7,4
    const int64_t nudge = product >= 0 ? half : 1 - half;
     b08:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
                acc += (int32_t)a[k] * weights[k];
     b0c:	035787b3          	mul	a5,a5,s5
    const int64_t nudge = product >= 0 ? half : 1 - half;
     b10:	fff00f93          	li	t6,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     b14:	00868693          	addi	a3,a3,8
                acc += (int32_t)a[k] * weights[k];
     b18:	00a585b3          	add	a1,a1,a0
     b1c:	ffd68503          	lb	a0,-3(a3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     b20:	001e8e93          	addi	t4,t4,1
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     b24:	00000293          	li	t0,0
                acc += (int32_t)a[k] * weights[k];
     b28:	03480833          	mul	a6,a6,s4
     b2c:	00b787b3          	add	a5,a5,a1
     b30:	ffe68583          	lb	a1,-2(a3)
     b34:	03360633          	mul	a2,a2,s3
     b38:	00f80833          	add	a6,a6,a5
     b3c:	fff68783          	lb	a5,-1(a3)
     b40:	032f0f33          	mul	t5,t5,s2
     b44:	01060633          	add	a2,a2,a6
    const int32_t shift = vww_shift[channel];
     b48:	fffe8803          	lb	a6,-1(t4)
                acc += (int32_t)a[k] * weights[k];
     b4c:	02950533          	mul	a0,a0,s1
     b50:	00cf0f33          	add	t5,t5,a2
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     b54:	fff84613          	not	a2,a6
     b58:	41f65613          	srai	a2,a2,0x1f
     b5c:	00c87633          	and	a2,a6,a2
                acc += (int32_t)a[k] * weights[k];
     b60:	028585b3          	mul	a1,a1,s0
     b64:	01e50533          	add	a0,a0,t5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     b68:	00000f13          	li	t5,0
                acc += (int32_t)a[k] * weights[k];
     b6c:	027787b3          	mul	a5,a5,t2
     b70:	00a585b3          	add	a1,a1,a0
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     b74:	00000513          	li	a0,0
                acc += (int32_t)a[k] * weights[k];
     b78:	00b787b3          	add	a5,a5,a1
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     b7c:	00c797b3          	sll	a5,a5,a2
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     b80:	00085a63          	bgez	a6,b94 <layer_sw.constprop.0+0x14c>
     b84:	41000f33          	neg	t5,a6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     b88:	01ed1533          	sll	a0,s10,t5
     b8c:	01f50533          	add	a0,a0,t6
    const uint32_t threshold = (mask >> 1) + (value < 0);
     b90:	00155293          	srli	t0,a0,0x1
    const int64_t product = (int64_t)value * multiplier;
     b94:	000e2583          	lw	a1,0(t3)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     b98:	004e0e13          	addi	t3,t3,4
    const int64_t product = (int64_t)value * multiplier;
     b9c:	02b79633          	mulh	a2,a5,a1
     ba0:	02b787b3          	mul	a5,a5,a1
    const int64_t nudge = product >= 0 ? half : 1 - half;
     ba4:	00064663          	bltz	a2,bb0 <layer_sw.constprop.0+0x168>
     ba8:	40000737          	lui	a4,0x40000
     bac:	00000f93          	li	t6,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     bb0:	00f707b3          	add	a5,a4,a5
     bb4:	00e7b733          	sltu	a4,a5,a4
     bb8:	00cf8633          	add	a2,t6,a2
     bbc:	00c705b3          	add	a1,a4,a2
     bc0:	41f5d613          	srai	a2,a1,0x1f
     bc4:	00165613          	srli	a2,a2,0x1
     bc8:	00f607b3          	add	a5,a2,a5
     bcc:	00c7b633          	sltu	a2,a5,a2
     bd0:	00b60633          	add	a2,a2,a1
     bd4:	01f7d713          	srli	a4,a5,0x1f
     bd8:	00161613          	slli	a2,a2,0x1
     bdc:	00e60733          	add	a4,a2,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     be0:	01f75793          	srli	a5,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     be4:	00e57533          	and	a0,a0,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     be8:	005787b3          	add	a5,a5,t0
    return (value >> exponent) + (remainder > threshold);
     bec:	41e75733          	sra	a4,a4,t5
     bf0:	00a7b7b3          	sltu	a5,a5,a0
     bf4:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     bf8:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     bfc:	00fcd463          	bge	s9,a5,c04 <layer_sw.constprop.0+0x1bc>
     c00:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     c04:	0187d463          	bge	a5,s8,c0c <layer_sw.constprop.0+0x1c4>
     c08:	f8000793          	li	a5,-128
    return (int8_t)result;
     c0c:	00f30023          	sb	a5,0(t1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     c10:	00130313          	addi	t1,t1,1
     c14:	ed7898e3          	bne	a7,s7,ae4 <layer_sw.constprop.0+0x9c>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     c18:	00c12803          	lw	a6,12(sp)
     c1c:	00412f03          	lw	t5,4(sp)
     c20:	00812f83          	lw	t6,8(sp)
     c24:	01080813          	addi	a6,a6,16
     c28:	04000793          	li	a5,64
     c2c:	008f0f13          	addi	t5,t5,8
     c30:	010f8f93          	addi	t6,t6,16
     c34:	e6f812e3          	bne	a6,a5,a98 <layer_sw.constprop.0+0x50>
}
     c38:	03c12403          	lw	s0,60(sp)
     c3c:	03812483          	lw	s1,56(sp)
     c40:	03412903          	lw	s2,52(sp)
     c44:	03012983          	lw	s3,48(sp)
     c48:	02c12a03          	lw	s4,44(sp)
     c4c:	02812a83          	lw	s5,40(sp)
     c50:	02412b03          	lw	s6,36(sp)
     c54:	02012b83          	lw	s7,32(sp)
     c58:	01c12c03          	lw	s8,28(sp)
     c5c:	01812c83          	lw	s9,24(sp)
     c60:	01412d03          	lw	s10,20(sp)
     c64:	01012d83          	lw	s11,16(sp)
     c68:	04010113          	addi	sp,sp,64
     c6c:	00008067          	ret

00000c70 <layer_cfu.constprop.0>:
static __attribute__((noinline)) void layer_cfu(const int8_t *restrict input,
     c70:	fd010113          	addi	sp,sp,-48
     c74:	02812623          	sw	s0,44(sp)
     c78:	02912423          	sw	s1,40(sp)
     c7c:	03212223          	sw	s2,36(sp)
     c80:	03312023          	sw	s3,32(sp)
     c84:	01412e23          	sw	s4,28(sp)
     c88:	01512c23          	sw	s5,24(sp)
     c8c:	01612a23          	sw	s6,20(sp)
     c90:	01712823          	sw	s7,16(sp)
     c94:	01812623          	sw	s8,12(sp)
     c98:	01912423          	sw	s9,8(sp)
     c9c:	01a12223          	sw	s10,4(sp)
     ca0:	01b12023          	sw	s11,0(sp)
     ca4:	94018293          	addi	t0,gp,-1728 # 80000140 <input_block>
     ca8:	88018393          	addi	t2,gp,-1920 # 80000080 <output_cfu>
     cac:	9a018e13          	addi	t3,gp,-1632 # 800001a0 <__neorv32_rte_vector_lut>
     cb0:	00000413          	li	s0,0
     cb4:	80000a37          	lui	s4,0x80000
     cb8:	000039b7          	lui	s3,0x3
     cbc:	00003937          	lui	s2,0x3
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     cc0:	00100f93          	li	t6,1
    if (result > VWW_ACT_MAX) {
     cc4:	07f00f13          	li	t5,127
    if (result < VWW_ACT_MIN) {
     cc8:	f8000e93          	li	t4,-128
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     ccc:	04000493          	li	s1,64
           ((uint32_t)(uint8_t)third << 16) |
     cd0:	0002a303          	lw	t1,0(t0)
     cd4:	0042a883          	lw	a7,4(t0)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     cd8:	96018613          	addi	a2,gp,-1696 # 80000160 <corrected_bias>
     cdc:	000a0693          	mv	a3,s4
     ce0:	b6898813          	addi	a6,s3,-1176 # 2b68 <vww_shift>
     ce4:	b7890513          	addi	a0,s2,-1160 # 2b78 <vww_multiplier>
           ((uint32_t)(uint8_t)third << 16) |
     ce8:	00038593          	mv	a1,t2
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     cec:	0006ac83          	lw	s9,0(a3)
     cf0:	01930c8b          	.insn	4, 0x01930c8b
     cf4:	0046ab83          	lw	s7,4(a3)
     cf8:	01788b8b          	.insn	4, 0x01788b8b
    const int32_t shift = vww_shift[channel];
     cfc:	00080b03          	lb	s6,0(a6)
            const int32_t acc = corrected_bias[channel] + dot4(lo, w[0]) + dot4(hi, w[1]);
     d00:	00062c03          	lw	s8,0(a2)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     d04:	00460613          	addi	a2,a2,4
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     d08:	fffb4793          	not	a5,s6
            const int32_t acc = corrected_bias[channel] + dot4(lo, w[0]) + dot4(hi, w[1]);
     d0c:	018c8cb3          	add	s9,s9,s8
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     d10:	41f7d793          	srai	a5,a5,0x1f
            const int32_t acc = corrected_bias[channel] + dot4(lo, w[0]) + dot4(hi, w[1]);
     d14:	017c8cb3          	add	s9,s9,s7
    const uint32_t left_shift = shift > 0 ? (uint32_t)shift : 0;
     d18:	00fb77b3          	and	a5,s6,a5
    const int32_t scaled = acc * (int32_t)(UINT32_C(1) << left_shift);
     d1c:	00fc9cb3          	sll	s9,s9,a5
    const uint32_t right_shift = shift < 0 ? (uint32_t)-shift : 0;
     d20:	00000c13          	li	s8,0
     d24:	00000793          	li	a5,0
     d28:	00000b93          	li	s7,0
     d2c:	000b5a63          	bgez	s6,d40 <layer_cfu.constprop.0+0xd0>
     d30:	41600bb3          	neg	s7,s6
    const uint32_t mask = (UINT32_C(1) << exponent) - 1U;
     d34:	017f97b3          	sll	a5,t6,s7
     d38:	fff78793          	addi	a5,a5,-1
    const uint32_t threshold = (mask >> 1) + (value < 0);
     d3c:	0017dc13          	srli	s8,a5,0x1
    const int64_t product = (int64_t)value * multiplier;
     d40:	00052d83          	lw	s11,0(a0)
    const int64_t nudge = product >= 0 ? half : 1 - half;
     d44:	c0000737          	lui	a4,0xc0000
     d48:	00170713          	addi	a4,a4,1 # c0000001 <__crt0_stack_top+0x3fffe001>
    const int64_t product = (int64_t)value * multiplier;
     d4c:	03bc9b33          	mulh	s6,s9,s11
    const int64_t nudge = product >= 0 ? half : 1 - half;
     d50:	fff00d13          	li	s10,-1
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     d54:	00868693          	addi	a3,a3,8
     d58:	00180813          	addi	a6,a6,1
     d5c:	00450513          	addi	a0,a0,4
    const int64_t product = (int64_t)value * multiplier;
     d60:	03bc8cb3          	mul	s9,s9,s11
    const int64_t nudge = product >= 0 ? half : 1 - half;
     d64:	000b4663          	bltz	s6,d70 <layer_cfu.constprop.0+0x100>
     d68:	40000737          	lui	a4,0x40000
     d6c:	00000d13          	li	s10,0
    return (int32_t)((product + nudge) / (INT64_C(1) << 31));
     d70:	00ec8733          	add	a4,s9,a4
     d74:	01ab0b33          	add	s6,s6,s10
     d78:	01973cb3          	sltu	s9,a4,s9
     d7c:	016c8cb3          	add	s9,s9,s6
     d80:	41fcdb13          	srai	s6,s9,0x1f
     d84:	001b5b13          	srli	s6,s6,0x1
     d88:	00eb0733          	add	a4,s6,a4
     d8c:	01673b33          	sltu	s6,a4,s6
     d90:	019b0b33          	add	s6,s6,s9
     d94:	001b1b13          	slli	s6,s6,0x1
     d98:	01f75713          	srli	a4,a4,0x1f
     d9c:	00eb0733          	add	a4,s6,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     da0:	01f75b13          	srli	s6,a4,0x1f
    const uint32_t remainder = (uint32_t)value & mask;
     da4:	00e7f7b3          	and	a5,a5,a4
    const uint32_t threshold = (mask >> 1) + (value < 0);
     da8:	018b0b33          	add	s6,s6,s8
    return (value >> exponent) + (remainder > threshold);
     dac:	41775733          	sra	a4,a4,s7
     db0:	00fb37b3          	sltu	a5,s6,a5
     db4:	00e787b3          	add	a5,a5,a4
    int32_t result = rounding_divide_by_power_of_two(rounded, right_shift) + VWW_OUTPUT_ZERO_POINT;
     db8:	f8078793          	addi	a5,a5,-128
    if (result > VWW_ACT_MAX) {
     dbc:	00ff5463          	bge	t5,a5,dc4 <layer_cfu.constprop.0+0x154>
     dc0:	07f00793          	li	a5,127
    if (result < VWW_ACT_MIN) {
     dc4:	01d7d463          	bge	a5,t4,dcc <layer_cfu.constprop.0+0x15c>
     dc8:	f8000793          	li	a5,-128
    return (int8_t)result;
     dcc:	00f58023          	sb	a5,0(a1)
        for (uint32_t channel = 0; channel < OUTPUT_CHANNELS; ++channel) {
     dd0:	00158593          	addi	a1,a1,1
     dd4:	f1c61ce3          	bne	a2,t3,cec <layer_cfu.constprop.0+0x7c>
    for (uint32_t pixel = 0; pixel < active_pixels; ++pixel) {
     dd8:	01040413          	addi	s0,s0,16
     ddc:	00828293          	addi	t0,t0,8
     de0:	01038393          	addi	t2,t2,16
     de4:	ee9416e3          	bne	s0,s1,cd0 <layer_cfu.constprop.0+0x60>
}
     de8:	02c12403          	lw	s0,44(sp)
     dec:	02812483          	lw	s1,40(sp)
     df0:	02412903          	lw	s2,36(sp)
     df4:	02012983          	lw	s3,32(sp)
     df8:	01c12a03          	lw	s4,28(sp)
     dfc:	01812a83          	lw	s5,24(sp)
     e00:	01412b03          	lw	s6,20(sp)
     e04:	01012b83          	lw	s7,16(sp)
     e08:	00c12c03          	lw	s8,12(sp)
     e0c:	00812c83          	lw	s9,8(sp)
     e10:	00412d03          	lw	s10,4(sp)
     e14:	00012d83          	lw	s11,0(sp)
     e18:	03010113          	addi	sp,sp,48
     e1c:	00008067          	ret

00000e20 <main>:

static inline uint32_t hash_byte(uint32_t hash, int8_t value) {
    return (hash ^ (uint8_t)value) * FNV_PRIME;
}

int main(void) {
     e20:	f4010113          	addi	sp,sp,-192
     e24:	0a112e23          	sw	ra,188(sp)
     e28:	0a912a23          	sw	s1,180(sp)
    neorv32_rte_setup();
     e2c:	2e0010ef          	jal	210c <neorv32_rte_setup>
    neorv32_uart0_setup(UART_BAUD, 0);
     e30:	000055b7          	lui	a1,0x5
     e34:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     e38:	00000613          	li	a2,0
     e3c:	fff50537          	lui	a0,0xfff50
     e40:	37c010ef          	jal	21bc <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     e44:	00100693          	li	a3,1
     e48:	3206b073          	csrc	mcountinhibit,a3
        corrected_bias[channel] = vww_bias[channel] - VWW_INPUT_ZERO_POINT * weight_sum;
     e4c:	00007537          	lui	a0,0x7
     e50:	ffffe5b7          	lui	a1,0xffffe
     e54:	00006637          	lui	a2,0x6
     e58:	00005737          	lui	a4,0x5
     e5c:	96018793          	addi	a5,gp,-1696 # 80000160 <corrected_bias>
     e60:	b5850513          	addi	a0,a0,-1192 # 6b58 <__neorv32_rom_size+0x2b58>
     e64:	c5658593          	addi	a1,a1,-938 # ffffdc56 <__crt0_stack_top+0x7fffbc56>
     e68:	cf360613          	addi	a2,a2,-781 # 5cf3 <__neorv32_rom_size+0x1cf3>
     e6c:	cc670713          	addi	a4,a4,-826 # 4cc6 <__neorv32_rom_size+0xcc6>
     e70:	00a7a023          	sw	a0,0(a5)
     e74:	00b7a223          	sw	a1,4(a5)
     e78:	00c7a423          	sw	a2,8(a5)
     e7c:	00e7a623          	sw	a4,12(a5)
     e80:	000062b7          	lui	t0,0x6
     e84:	00007fb7          	lui	t6,0x7
     e88:	00005f37          	lui	t5,0x5
     e8c:	ffffeeb7          	lui	t4,0xffffe
     e90:	ffffbe37          	lui	t3,0xffffb
     e94:	0000a337          	lui	t1,0xa
     e98:	ffffa8b7          	lui	a7,0xffffa
     e9c:	ffffc837          	lui	a6,0xffffc
     ea0:	00006537          	lui	a0,0x6
     ea4:	0000a5b7          	lui	a1,0xa
     ea8:	ffff5637          	lui	a2,0xffff5
     eac:	00001737          	lui	a4,0x1
     eb0:	05e28293          	addi	t0,t0,94 # 605e <__neorv32_rom_size+0x205e>
     eb4:	eedf8f93          	addi	t6,t6,-275 # 6eed <__neorv32_rom_size+0x2eed>
     eb8:	12ef0f13          	addi	t5,t5,302 # 512e <__neorv32_rom_size+0x112e>
     ebc:	adae8e93          	addi	t4,t4,-1318 # ffffdada <__crt0_stack_top+0x7fffbada>
     ec0:	3c9e0e13          	addi	t3,t3,969 # ffffb3c9 <__crt0_stack_top+0x7fff93c9>
     ec4:	c7030313          	addi	t1,t1,-912 # 9c70 <__neorv32_rom_size+0x5c70>
     ec8:	5c188893          	addi	a7,a7,1473 # ffffa5c1 <__crt0_stack_top+0x7fff85c1>
     ecc:	55780813          	addi	a6,a6,1367 # ffffc557 <__crt0_stack_top+0x7fffa557>
     ed0:	ab450513          	addi	a0,a0,-1356 # 5ab4 <__neorv32_rom_size+0x1ab4>
     ed4:	c2358593          	addi	a1,a1,-989 # 9c23 <__neorv32_rom_size+0x5c23>
     ed8:	2ab60613          	addi	a2,a2,683 # ffff52ab <__crt0_stack_top+0x7fff32ab>
     edc:	83970713          	addi	a4,a4,-1991 # 839 <layer_axi.constprop.0+0x4ed>
     ee0:	0057a823          	sw	t0,16(a5)
     ee4:	01f7aa23          	sw	t6,20(a5)
     ee8:	01e7ac23          	sw	t5,24(a5)
     eec:	01d7ae23          	sw	t4,28(a5)
     ef0:	03c7a023          	sw	t3,32(a5)
     ef4:	0267a223          	sw	t1,36(a5)
     ef8:	0317a423          	sw	a7,40(a5)
     efc:	0307a623          	sw	a6,44(a5)
     f00:	02a7a823          	sw	a0,48(a5)
     f04:	02b7aa23          	sw	a1,52(a5)
     f08:	02c7ac23          	sw	a2,56(a5)
     f0c:	02e7ae23          	sw	a4,60(a5)
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     f10:	fff00493          	li	s1,-1
     f14:	00000793          	li	a5,0
     f18:	0097878b          	.insn	4, 0x0097878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     f1c:	7a079263          	bnez	a5,16c0 <main+0x8a0>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     f20:	80808737          	lui	a4,0x80808
     f24:	08070713          	addi	a4,a4,128 # 80808080 <__crt0_stack_top+0x806080>
     f28:	00e7060b          	.insn	4, 0x00e7060b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     f2c:	000107b7          	lui	a5,0x10
     f30:	76f61a63          	bne	a2,a5,16a4 <main+0x884>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     f34:	7f7f87b7          	lui	a5,0x7f7f8
     f38:	f7f78793          	addi	a5,a5,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
     f3c:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     f40:	ffff0737          	lui	a4,0xffff0
     f44:	20070713          	addi	a4,a4,512 # ffff0200 <__crt0_stack_top+0x7ffee200>
     f48:	78e79863          	bne	a5,a4,16d8 <main+0x8b8>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     f4c:	040407b7          	lui	a5,0x4040
     f50:	03ff0737          	lui	a4,0x3ff0
     f54:	e0178793          	addi	a5,a5,-511 # 403fe01 <__neorv32_rom_size+0x403be01>
     f58:	10270713          	addi	a4,a4,258 # 3ff0102 <__neorv32_rom_size+0x3fec102>
     f5c:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     f60:	00900713          	li	a4,9
     f64:	7ce79463          	bne	a5,a4,172c <main+0x90c>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     f68:	817f87b7          	lui	a5,0x817f8
     f6c:	01ff0737          	lui	a4,0x1ff0
     f70:	00d787b3          	add	a5,a5,a3
     f74:	28070713          	addi	a4,a4,640 # 1ff0280 <__neorv32_rom_size+0x1fec280>
     f78:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     f7c:	d8200713          	li	a4,-638
     f80:	7ae79263          	bne	a5,a4,1724 <main+0x904>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     f84:	ff0107b7          	lui	a5,0xff010
     f88:	7f010737          	lui	a4,0x7f010
     f8c:	20378793          	addi	a5,a5,515 # ff010203 <__crt0_stack_top+0x7f00e203>
     f90:	f0270713          	addi	a4,a4,-254 # 7f00ff02 <__neorv32_rom_size+0x7f00bf02>
     f94:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     f98:	f8500713          	li	a4,-123
     f9c:	78e79063          	bne	a5,a4,171c <main+0x8fc>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     fa0:	800107b7          	lui	a5,0x80010
     fa4:	00c7878b          	.insn	4, 0x00c7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     fa8:	76d79663          	bne	a5,a3,1714 <main+0x8f4>
    __asm__ volatile (".insn r 0x0b, 0, 0, %0, %1, %2"
     fac:	fe0307b7          	lui	a5,0xfe030
     fb0:	01020737          	lui	a4,0x1020
     fb4:	0a812c23          	sw	s0,184(sp)
     fb8:	0b212823          	sw	s2,176(sp)
     fbc:	0b312623          	sw	s3,172(sp)
     fc0:	0b412423          	sw	s4,168(sp)
     fc4:	0b512223          	sw	s5,164(sp)
     fc8:	0b612023          	sw	s6,160(sp)
     fcc:	09712e23          	sw	s7,156(sp)
     fd0:	09812c23          	sw	s8,152(sp)
     fd4:	09912a23          	sw	s9,148(sp)
     fd8:	09a12823          	sw	s10,144(sp)
     fdc:	09b12623          	sw	s11,140(sp)
     fe0:	58178793          	addi	a5,a5,1409 # fe030581 <__crt0_stack_top+0x7e02e581>
     fe4:	30470713          	addi	a4,a4,772 # 1020304 <__neorv32_rom_size+0x101c304>
     fe8:	00e7878b          	.insn	4, 0x00e7878b
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
     fec:	e1700713          	li	a4,-489
     ff0:	6ee79863          	bne	a5,a4,16e0 <main+0x8c0>
    const uint64_t value = neorv32_cpu_get_cycle();
     ff4:	011000ef          	jal	1804 <neorv32_cpu_get_cycle>
     ff8:	00050913          	mv	s2,a0
    const unsigned cfu_vectors = cfu_self_test();
    if (cfu_vectors == 0U) {
        return 1;
    }
    const uint64_t cfu_setup_start = read_cycles();
    prepare_cfu_weights();
     ffc:	9c4ff0ef          	jal	1c0 <prepare_cfu_weights>
    const uint64_t value = neorv32_cpu_get_cycle();
    1000:	005000ef          	jal	1804 <neorv32_cpu_get_cycle>
    struct timing cfu = {.min = UINT32_MAX};
    uint32_t cfu_hash = FNV_OFFSET;
    uint32_t cfu_mismatches = 0;
#endif
    uint32_t sw_hash = FNV_OFFSET;
    uint32_t axi_hash = FNV_OFFSET;
    1004:	811ca437          	lui	s0,0x811ca

static inline void vww_input_block(uint32_t block, int8_t *input) {
    for (uint32_t row = 0; row < 4; ++row) {
        const uint32_t pixel = block * 4U + row;
        for (uint32_t channel = 0; channel < 8; ++channel) {
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    1008:	001967b7          	lui	a5,0x196
    100c:	dc540413          	addi	s0,s0,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
    1010:	96018713          	addi	a4,gp,-1696 # 80000160 <corrected_bias>
            state ^= state >> 16;
            state *= UINT32_C(0x7feb352d);
    1014:	7feb3837          	lui	a6,0x7feb3
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    1018:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_rom_size+0x19260d>
    struct timing axi = {.min = UINT32_MAX};
    101c:	02912a23          	sw	s1,52(sp)
    struct timing sw = {.min = UINT32_MAX};
    1020:	04912a23          	sw	s1,84(sp)
    struct timing cfu = {.min = UINT32_MAX};
    1024:	02912c23          	sw	s1,56(sp)
    struct timing empty = {.min = UINT32_MAX};
    1028:	04912623          	sw	s1,76(sp)
    102c:	41250c33          	sub	s8,a0,s2
    uint32_t cfu_hash = FNV_OFFSET;
    1030:	00040d93          	mv	s11,s0
    1034:	00e12a23          	sw	a4,20(sp)
            state *= UINT32_C(0x7feb352d);
    1038:	52d80813          	addi	a6,a6,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    103c:	00f12c23          	sw	a5,24(sp)
    struct timing empty = {.min = UINT32_MAX};
    1040:	04012c23          	sw	zero,88(sp)
    struct timing axi = {.min = UINT32_MAX};
    1044:	04012e23          	sw	zero,92(sp)
    1048:	04012423          	sw	zero,72(sp)
    struct timing cfu = {.min = UINT32_MAX};
    104c:	02012823          	sw	zero,48(sp)
    struct timing sw = {.min = UINT32_MAX};
    1050:	04012823          	sw	zero,80(sp)
    struct timing cfu = {.min = UINT32_MAX};
    1054:	04012023          	sw	zero,64(sp)
    struct timing sw = {.min = UINT32_MAX};
    1058:	02012e23          	sw	zero,60(sp)
    uint32_t total_polls = 0;
    uint32_t mismatches = 0;
    uint32_t first_mismatch = 0;
    int8_t first_sw = 0;
    int8_t first_axi = 0;
    uint32_t block = 0;
    105c:	00000a93          	li	s5,0
    int8_t first_axi = 0;
    1060:	06012423          	sw	zero,104(sp)
    int8_t first_sw = 0;
    1064:	06012623          	sw	zero,108(sp)
    uint32_t first_mismatch = 0;
    1068:	06012823          	sw	zero,112(sp)
    uint32_t mismatches = 0;
    106c:	00000993          	li	s3,0
    uint32_t total_polls = 0;
    1070:	06012023          	sw	zero,96(sp)
    uint32_t cfu_mismatches = 0;
    1074:	00000493          	li	s1,0
    struct timing empty = {.min = UINT32_MAX};
    1078:	04012223          	sw	zero,68(sp)
    107c:	00040913          	mv	s2,s0
    for (uint32_t row = 0; row < 4; ++row) {
    1080:	032cc7b7          	lui	a5,0x32cc
    1084:	1a078793          	addi	a5,a5,416 # 32cc1a0 <__neorv32_rom_size+0x32c81a0>
    1088:	02fa87b3          	mul	a5,s5,a5
    108c:	3c6ef737          	lui	a4,0x3c6ef
    1090:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
    1094:	002a9693          	slli	a3,s5,0x2
    1098:	06d12223          	sw	a3,100(sp)
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    109c:	0065a537          	lui	a0,0x65a
    10a0:	007f05b7          	lui	a1,0x7f0
    10a4:	00986637          	lui	a2,0x986
    10a8:	00b1d6b7          	lui	a3,0xb1d
    10ac:	0032dd37          	lui	s10,0x32d
    10b0:	00e787b3          	add	a5,a5,a4
    for (uint32_t row = 0; row < 4; ++row) {
    10b4:	00cb3737          	lui	a4,0xcb3
    10b8:	06870713          	addi	a4,a4,104 # cb3068 <__neorv32_rom_size+0xcaf068>
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    10bc:	004c3cb7          	lui	s9,0x4c3
    10c0:	83450513          	addi	a0,a0,-1996 # 659834 <__neorv32_rom_size+0x655834>
    10c4:	e4158593          	addi	a1,a1,-447 # 7efe41 <__neorv32_rom_size+0x7ebe41>
    10c8:	44e60613          	addi	a2,a2,1102 # 98644e <__neorv32_rom_size+0x98244e>
    10cc:	a5b68693          	addi	a3,a3,-1445 # b1ca5b <__neorv32_rom_size+0xb18a5b>
    for (uint32_t row = 0; row < 4; ++row) {
    10d0:	00e12e23          	sw	a4,28(sp)
    for (unsigned i = 0; i < count; ++i) {
    10d4:	002a9b93          	slli	s7,s5,0x2
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    10d8:	c1ad0d13          	addi	s10,s10,-998 # 32cc1a <__neorv32_rom_size+0x328c1a>
    10dc:	227c8c93          	addi	s9,s9,551 # 4c3227 <__neorv32_rom_size+0x4bf227>
    10e0:	02a12023          	sw	a0,32(sp)
    10e4:	02b12223          	sw	a1,36(sp)
    10e8:	02c12423          	sw	a2,40(sp)
    10ec:	02d12623          	sw	a3,44(sp)
    10f0:	94018713          	addi	a4,gp,-1728 # 80000140 <input_block>
    10f4:	07512a23          	sw	s5,116(sp)
    10f8:	01812683          	lw	a3,24(sp)
    10fc:	02c12e03          	lw	t3,44(sp)
    1100:	01a788b3          	add	a7,a5,s10
    1104:	00d78333          	add	t1,a5,a3
    1108:	02012683          	lw	a3,32(sp)
    110c:	01c78f33          	add	t5,a5,t3
    1110:	01978533          	add	a0,a5,s9
    1114:	00d785b3          	add	a1,a5,a3
    1118:	02412683          	lw	a3,36(sp)
            state ^= state >> 16;
    111c:	0107de13          	srli	t3,a5,0x10
    1120:	01035b13          	srli	s6,t1,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    1124:	00d78633          	add	a2,a5,a3
    1128:	02812683          	lw	a3,40(sp)
            state ^= state >> 16;
    112c:	0108da93          	srli	s5,a7,0x10
    1130:	01055a13          	srli	s4,a0,0x10
            uint32_t state = (pixel * 8U + channel) * UINT32_C(1664525) + UINT32_C(1013904223);
    1134:	00d786b3          	add	a3,a5,a3
            state ^= state >> 16;
    1138:	0105d393          	srli	t2,a1,0x10
    113c:	01065293          	srli	t0,a2,0x10
    1140:	0106df93          	srli	t6,a3,0x10
    1144:	010f5e93          	srli	t4,t5,0x10
    1148:	00fe4e33          	xor	t3,t3,a5
    114c:	006b4333          	xor	t1,s6,t1
    1150:	011ac8b3          	xor	a7,s5,a7
    1154:	00aa4533          	xor	a0,s4,a0
    1158:	00b3c5b3          	xor	a1,t2,a1
    115c:	00c2c633          	xor	a2,t0,a2
    1160:	00dfc6b3          	xor	a3,t6,a3
    1164:	01df4eb3          	xor	t4,t5,t4
            state ^= state >> 15;
            input[row * 8U + channel] = pixel == 0U
    1168:	460b8e63          	beqz	s7,15e4 <main+0x7c4>
            state *= UINT32_C(0x7feb352d);
    116c:	030e0f33          	mul	t5,t3,a6
    1170:	030888b3          	mul	a7,a7,a6
            state ^= state >> 15;
    1174:	00ff5e13          	srli	t3,t5,0xf
    1178:	01ee4e33          	xor	t3,t3,t5
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    117c:	018e5e13          	srli	t3,t3,0x18
            state *= UINT32_C(0x7feb352d);
    1180:	03050533          	mul	a0,a0,a6
    1184:	030585b3          	mul	a1,a1,a6
    1188:	03060633          	mul	a2,a2,a6
    118c:	030686b3          	mul	a3,a3,a6
    1190:	03030fb3          	mul	t6,t1,a6
            input[row * 8U + channel] = pixel == 0U
    1194:	f80e0313          	addi	t1,t3,-128
            state ^= state >> 15;
    1198:	00f8de13          	srli	t3,a7,0xf
    119c:	011e4e33          	xor	t3,t3,a7
    11a0:	00f55893          	srli	a7,a0,0xf
    11a4:	00a8c8b3          	xor	a7,a7,a0
    11a8:	00f5d513          	srli	a0,a1,0xf
            state *= UINT32_C(0x7feb352d);
    11ac:	030e8eb3          	mul	t4,t4,a6
            state ^= state >> 15;
    11b0:	00b54533          	xor	a0,a0,a1
    11b4:	00f65593          	srli	a1,a2,0xf
    11b8:	00c5c5b3          	xor	a1,a1,a2
    11bc:	00f6d613          	srli	a2,a3,0xf
    11c0:	00d64633          	xor	a2,a2,a3
    11c4:	00ffdf13          	srli	t5,t6,0xf
    11c8:	01ff4f33          	xor	t5,t5,t6
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    11cc:	018f5f13          	srli	t5,t5,0x18
    11d0:	018e5e13          	srli	t3,t3,0x18
            state ^= state >> 15;
    11d4:	00fed693          	srli	a3,t4,0xf
    11d8:	01d6c6b3          	xor	a3,a3,t4
                ? VWW_INPUT_ZERO_POINT : (int8_t)((int32_t)(state >> 24) - 128);
    11dc:	0188d893          	srli	a7,a7,0x18
    11e0:	01855513          	srli	a0,a0,0x18
    11e4:	0185d593          	srli	a1,a1,0x18
    11e8:	01865613          	srli	a2,a2,0x18
    11ec:	0186d693          	srli	a3,a3,0x18
            input[row * 8U + channel] = pixel == 0U
    11f0:	f80f0f13          	addi	t5,t5,-128
    11f4:	f80e0e13          	addi	t3,t3,-128
    11f8:	f8088893          	addi	a7,a7,-128
    11fc:	f8050513          	addi	a0,a0,-128
    1200:	f8058593          	addi	a1,a1,-128
    1204:	f8060613          	addi	a2,a2,-128
    1208:	f8068693          	addi	a3,a3,-128
    120c:	00d703a3          	sb	a3,7(a4)
    for (uint32_t row = 0; row < 4; ++row) {
    1210:	01c12683          	lw	a3,28(sp)
            input[row * 8U + channel] = pixel == 0U
    1214:	00670023          	sb	t1,0(a4)
    1218:	01e700a3          	sb	t5,1(a4)
    for (uint32_t row = 0; row < 4; ++row) {
    121c:	00d787b3          	add	a5,a5,a3
    1220:	01412683          	lw	a3,20(sp)
            input[row * 8U + channel] = pixel == 0U
    1224:	01c70123          	sb	t3,2(a4)
    1228:	011701a3          	sb	a7,3(a4)
    122c:	00a70223          	sb	a0,4(a4)
    1230:	00b702a3          	sb	a1,5(a4)
    1234:	00c70323          	sb	a2,6(a4)
    for (uint32_t row = 0; row < 4; ++row) {
    1238:	00870713          	addi	a4,a4,8
    123c:	001b8b93          	addi	s7,s7,1
    1240:	eae69ce3          	bne	a3,a4,10f8 <main+0x2d8>
    __asm__ volatile ("" ::: "memory");
    1244:	07412a83          	lw	s5,116(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
    1248:	5bc000ef          	jal	1804 <neorv32_cpu_get_cycle>
    124c:	00050c93          	mv	s9,a0
    1250:	00058b13          	mv	s6,a1
    1254:	5b0000ef          	jal	1804 <neorv32_cpu_get_cycle>
        const bool reload_weights = true;
#endif
        vww_input_block(block, input_block);

        const uint64_t empty_start = read_cycles();
        const uint64_t empty_cycles = read_cycles() - empty_start;
    1258:	41950cb3          	sub	s9,a0,s9
    125c:	416587b3          	sub	a5,a1,s6
    1260:	01953533          	sltu	a0,a0,s9
    1264:	40a78d33          	sub	s10,a5,a0
    const uint64_t value = neorv32_cpu_get_cycle();
    1268:	59c000ef          	jal	1804 <neorv32_cpu_get_cycle>
    126c:	02a12223          	sw	a0,36(sp)
    1270:	02b12423          	sw	a1,40(sp)

        const uint64_t sw_start = read_cycles();
        layer_sw(input_block, output_sw, active_pixels);
    1274:	fd4ff0ef          	jal	a48 <layer_sw.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
    1278:	58c000ef          	jal	1804 <neorv32_cpu_get_cycle>
    127c:	00050b93          	mv	s7,a0
    1280:	02b12623          	sw	a1,44(sp)
    1284:	580000ef          	jal	1804 <neorv32_cpu_get_cycle>
    1288:	06a12a23          	sw	a0,116(sp)
    128c:	06b12c23          	sw	a1,120(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;

        const uint64_t axi_start = read_cycles();
        const uint32_t polls = layer_axi(input_block, output_axi, active_pixels, reload_weights);
    1290:	8bcff0ef          	jal	34c <layer_axi.constprop.0>
    1294:	00a12e23          	sw	a0,28(sp)
    const uint64_t value = neorv32_cpu_get_cycle();
    1298:	56c000ef          	jal	1804 <neorv32_cpu_get_cycle>
    129c:	00050b13          	mv	s6,a0
    12a0:	06b12e23          	sw	a1,124(sp)
    12a4:	560000ef          	jal	1804 <neorv32_cpu_get_cycle>
    12a8:	00050a13          	mv	s4,a0
    12ac:	02b12023          	sw	a1,32(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;

#ifdef VWW_CFU
        const uint64_t cfu_start = read_cycles();
        layer_cfu(input_block, output_cfu, active_pixels);
    12b0:	9c1ff0ef          	jal	c70 <layer_cfu.constprop.0>
    const uint64_t value = neorv32_cpu_get_cycle();
    12b4:	550000ef          	jal	1804 <neorv32_cpu_get_cycle>
        const uint64_t cfu_cycles = read_cycles() - cfu_start;
    12b8:	02012783          	lw	a5,32(sp)
    12bc:	41450a33          	sub	s4,a0,s4
    12c0:	01453533          	sltu	a0,a0,s4
    12c4:	40f586b3          	sub	a3,a1,a5
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
    12c8:	7feb3837          	lui	a6,0x7feb3
        const uint64_t cfu_cycles = read_cycles() - cfu_start;
    12cc:	40a686b3          	sub	a3,a3,a0
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
    12d0:	52d80813          	addi	a6,a6,1325 # 7feb352d <__neorv32_rom_size+0x7feaf52d>
    12d4:	3add7263          	bgeu	s10,a3,1678 <main+0x858>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    12d8:	03012783          	lw	a5,48(sp)
    12dc:	fff7c613          	not	a2,a5
    12e0:	3a069063          	bnez	a3,1680 <main+0x860>
    12e4:	39466e63          	bltu	a2,s4,1680 <main+0x860>
    timing->total += cycles;
    12e8:	014787b3          	add	a5,a5,s4
    12ec:	02f12823          	sw	a5,48(sp)
    if (cycles < timing->min) {
    12f0:	03812783          	lw	a5,56(sp)
    12f4:	32fa6463          	bltu	s4,a5,161c <main+0x7fc>
    if (cycles > timing->max) {
    12f8:	04012783          	lw	a5,64(sp)
    12fc:	3147ec63          	bltu	a5,s4,1614 <main+0x7f4>
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
            break;
        }
#endif
        if (polls == 0U) {
    1300:	01c12783          	lw	a5,28(sp)
    1304:	42078863          	beqz	a5,1734 <main+0x914>
        const uint64_t sw_cycles = read_cycles() - sw_start;
    1308:	02412783          	lw	a5,36(sp)
    130c:	02812703          	lw	a4,40(sp)
    1310:	40fb85b3          	sub	a1,s7,a5
        const uint64_t axi_cycles = read_cycles() - axi_start;
    1314:	07412783          	lw	a5,116(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
    1318:	00bbbbb3          	sltu	s7,s7,a1
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
            break;
        }
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    131c:	00058313          	mv	t1,a1
        const uint64_t axi_cycles = read_cycles() - axi_start;
    1320:	40fb0533          	sub	a0,s6,a5
        const uint64_t sw_cycles = read_cycles() - sw_start;
    1324:	02c12783          	lw	a5,44(sp)
        const uint64_t axi_cycles = read_cycles() - axi_start;
    1328:	00ab3b33          	sltu	s6,s6,a0
        const uint64_t sw_cycles = read_cycles() - sw_start;
    132c:	40e786b3          	sub	a3,a5,a4
        const uint64_t axi_cycles = read_cycles() - axi_start;
    1330:	07c12783          	lw	a5,124(sp)
    1334:	07812703          	lw	a4,120(sp)
        const uint64_t sw_cycles = read_cycles() - sw_start;
    1338:	417686b3          	sub	a3,a3,s7
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    133c:	00068893          	mv	a7,a3
        const uint64_t axi_cycles = read_cycles() - axi_start;
    1340:	40e78633          	sub	a2,a5,a4
    1344:	41660633          	sub	a2,a2,s6
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1348:	2cd66063          	bltu	a2,a3,1608 <main+0x7e8>
    134c:	00c69463          	bne	a3,a2,1354 <main+0x534>
    1350:	2ab56c63          	bltu	a0,a1,1608 <main+0x7e8>
    1354:	2d1d7863          	bgeu	s10,a7,1624 <main+0x804>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    1358:	01ace8b3          	or	a7,s9,s10
    135c:	2c088863          	beqz	a7,162c <main+0x80c>
    1360:	04412783          	lw	a5,68(sp)
    1364:	fff7c893          	not	a7,a5
    1368:	2c0d1263          	bnez	s10,162c <main+0x80c>
    136c:	2d98e063          	bltu	a7,s9,162c <main+0x80c>
    timing->total += cycles;
    1370:	019787b3          	add	a5,a5,s9
    1374:	04f12223          	sw	a5,68(sp)
    if (cycles < timing->min) {
    1378:	04c12783          	lw	a5,76(sp)
    137c:	00fcf463          	bgeu	s9,a5,1384 <main+0x564>
    1380:	05912623          	sw	s9,76(sp)
    if (cycles > timing->max) {
    1384:	05812783          	lw	a5,88(sp)
    1388:	0197f463          	bgeu	a5,s9,1390 <main+0x570>
    138c:	05912c23          	sw	s9,88(sp)
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    1390:	00d5e7b3          	or	a5,a1,a3
    1394:	28078c63          	beqz	a5,162c <main+0x80c>
    1398:	03c12783          	lw	a5,60(sp)
    139c:	fff7c793          	not	a5,a5
    13a0:	28069663          	bnez	a3,162c <main+0x80c>
    13a4:	28b7e463          	bltu	a5,a1,162c <main+0x80c>
    timing->total += cycles;
    13a8:	03c12783          	lw	a5,60(sp)
    13ac:	00b787b3          	add	a5,a5,a1
    13b0:	02f12e23          	sw	a5,60(sp)
    if (cycles < timing->min) {
    13b4:	05412783          	lw	a5,84(sp)
    13b8:	30f5ec63          	bltu	a1,a5,16d0 <main+0x8b0>
    if (cycles > timing->max) {
    13bc:	05012783          	lw	a5,80(sp)
    13c0:	30b7e463          	bltu	a5,a1,16c8 <main+0x8a8>
    if (elapsed == 0U || elapsed > UINT32_MAX - timing->total) {
    13c4:	00c567b3          	or	a5,a0,a2
    13c8:	26078263          	beqz	a5,162c <main+0x80c>
    13cc:	04812783          	lw	a5,72(sp)
    13d0:	fff7c793          	not	a5,a5
    13d4:	24061c63          	bnez	a2,162c <main+0x80c>
    13d8:	24a7ea63          	bltu	a5,a0,162c <main+0x80c>
    timing->total += cycles;
    13dc:	04812783          	lw	a5,72(sp)
    13e0:	00a787b3          	add	a5,a5,a0
    13e4:	04f12423          	sw	a5,72(sp)
    if (cycles < timing->min) {
    13e8:	03412783          	lw	a5,52(sp)
    13ec:	00f57463          	bgeu	a0,a5,13f4 <main+0x5d4>
    13f0:	02a12a23          	sw	a0,52(sp)
    if (cycles > timing->max) {
    13f4:	05c12783          	lw	a5,92(sp)
    13f8:	00a7f463          	bgeu	a5,a0,1400 <main+0x5e0>
    13fc:	04a12e23          	sw	a0,92(sp)
            refill_cycles += (uint32_t)axi_cycles;
            blocks_until_refill = reuse_interval;
        }
        --blocks_until_refill;
#endif
        total_polls += polls;
    1400:	06012783          	lw	a5,96(sp)
    1404:	01c12703          	lw	a4,28(sp)
    1408:	06812f83          	lw	t6,104(sp)
    140c:	06c12283          	lw	t0,108(sp)
    1410:	07012383          	lw	t2,112(sp)
    1414:	00e787b3          	add	a5,a5,a4
    1418:	90018313          	addi	t1,gp,-1792 # 80000100 <output_sw>
    141c:	006a9713          	slli	a4,s5,0x6
    1420:	8c018893          	addi	a7,gp,-1856 # 800000c0 <output_axi>
    1424:	88018513          	addi	a0,gp,-1920 # 80000080 <output_cfu>
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1428:	010005b7          	lui	a1,0x1000
        total_polls += polls;
    142c:	06f12023          	sw	a5,96(sp)
        for (uint32_t i = 0; i < active_outputs; ++i) {
    1430:	40e30333          	sub	t1,t1,a4
    1434:	40e888b3          	sub	a7,a7,a4
    1438:	40e50533          	sub	a0,a0,a4
    143c:	04070e13          	addi	t3,a4,64
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1440:	19358593          	addi	a1,a1,403 # 1000193 <__neorv32_rom_size+0xffc193>
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    1444:	00e306b3          	add	a3,t1,a4
            axi_hash = hash_byte(axi_hash, output_axi[i]);
#ifdef VWW_CFU
            cfu_hash = hash_byte(cfu_hash, output_cfu[i]);
    1448:	00e507b3          	add	a5,a0,a4
            sw_hash = hash_byte(sw_hash, output_sw[i]);
    144c:	00068683          	lb	a3,0(a3)
            cfu_hash = hash_byte(cfu_hash, output_cfu[i]);
    1450:	00078783          	lb	a5,0(a5)
            axi_hash = hash_byte(axi_hash, output_axi[i]);
    1454:	00e88633          	add	a2,a7,a4
    1458:	00060f03          	lb	t5,0(a2)
            cfu_mismatches += output_sw[i] != output_cfu[i];
    145c:	40d78633          	sub	a2,a5,a3
    1460:	00c03633          	snez	a2,a2
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1464:	0ff6fe93          	zext.b	t4,a3
    1468:	0ff7f793          	zext.b	a5,a5
            cfu_mismatches += output_sw[i] != output_cfu[i];
    146c:	00c484b3          	add	s1,s1,a2
    return (hash ^ (uint8_t)value) * FNV_PRIME;
    1470:	0fff7613          	zext.b	a2,t5
    1474:	012eceb3          	xor	t4,t4,s2
    1478:	01b7c7b3          	xor	a5,a5,s11
    147c:	00864633          	xor	a2,a2,s0
    1480:	02be8933          	mul	s2,t4,a1
    1484:	02b78db3          	mul	s11,a5,a1
    1488:	02b60433          	mul	s0,a2,a1
#endif
            if (output_sw[i] != output_axi[i]) {
    148c:	00df0c63          	beq	t5,a3,14a4 <main+0x684>
                if (mismatches == 0U) {
    1490:	00099863          	bnez	s3,14a0 <main+0x680>
                    first_mismatch = block * active_outputs + i;
                    first_sw = output_sw[i];
                    first_axi = output_axi[i];
    1494:	000f0f93          	mv	t6,t5
                    first_sw = output_sw[i];
    1498:	00068293          	mv	t0,a3
                    first_mismatch = block * active_outputs + i;
    149c:	00070393          	mv	t2,a4
                }
                ++mismatches;
    14a0:	00198993          	addi	s3,s3,1
        for (uint32_t i = 0; i < active_outputs; ++i) {
    14a4:	00170713          	addi	a4,a4,1
    14a8:	f8ee1ee3          	bne	t3,a4,1444 <main+0x624>
    for (; block < VWW_BLOCKS; ++block) {
    14ac:	07f12423          	sw	t6,104(sp)
    14b0:	06512623          	sw	t0,108(sp)
    14b4:	06712823          	sw	t2,112(sp)
    14b8:	001a8a93          	addi	s5,s5,1
    14bc:	01000793          	li	a5,16
    14c0:	bcfa90e3          	bne	s5,a5,1080 <main+0x260>
    14c4:	04000793          	li	a5,64
    14c8:	00090f13          	mv	t5,s2
    14cc:	06f12223          	sw	a5,100(sp)
    14d0:	000c0913          	mv	s2,s8
            }
        }
    }

    if (mismatches != 0U) {
    14d4:	16099e63          	bnez	s3,1650 <main+0x830>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
                             (int32_t)first_axi);
    }
    neorv32_uart0_printf("VWW_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    14d8:	06012783          	lw	a5,96(sp)
    14dc:	06412883          	lw	a7,100(sp)
    14e0:	04812803          	lw	a6,72(sp)
    14e4:	00f12423          	sw	a5,8(sp)
    14e8:	03c12783          	lw	a5,60(sp)
    14ec:	000025b7          	lui	a1,0x2
    14f0:	01e12023          	sw	t5,0(sp)
    14f4:	00098713          	mv	a4,s3
    14f8:	006a9693          	slli	a3,s5,0x6
    14fc:	000a8613          	mv	a2,s5
    1500:	00812223          	sw	s0,4(sp)
    1504:	7a058593          	addi	a1,a1,1952 # 27a0 <__fini_array_end+0x90>
    1508:	fff50537          	lui	a0,0xfff50
    150c:	13c010ef          	jal	2648 <neorv32_uart_printf>
                         block, block * active_outputs, mismatches, sw.total, axi.total,
                         block * TILES_PER_BLOCK, sw_hash, axi_hash, total_polls);
    neorv32_uart0_printf("VWW_TIMINGS,%u,%u,%u,%u\n", sw.min, sw.max, axi.min, axi.max);
    1510:	05c12783          	lw	a5,92(sp)
    1514:	03412703          	lw	a4,52(sp)
    1518:	05012683          	lw	a3,80(sp)
    151c:	05412603          	lw	a2,84(sp)
    1520:	000025b7          	lui	a1,0x2
    1524:	7c858593          	addi	a1,a1,1992 # 27c8 <__fini_array_end+0xb8>
    1528:	fff50537          	lui	a0,0xfff50
    152c:	11c010ef          	jal	2648 <neorv32_uart_printf>
    neorv32_uart0_printf("VWW_EMPTY,%u,%u,%u\n", empty.total, empty.min, empty.max);
    1530:	05812703          	lw	a4,88(sp)
    1534:	04c12683          	lw	a3,76(sp)
    1538:	04412603          	lw	a2,68(sp)
    153c:	000025b7          	lui	a1,0x2
    1540:	7e458593          	addi	a1,a1,2020 # 27e4 <__fini_array_end+0xd4>
    1544:	fff50537          	lui	a0,0xfff50
    1548:	100010ef          	jal	2648 <neorv32_uart_printf>
#ifdef VWW_WEIGHT_REUSE
    neorv32_uart0_printf("VWW_RESIDENT_B,%u,%u,%u,%u\n", reuse_interval, active_pixels,
                         refills, refill_cycles);
#endif
#ifdef VWW_CFU
    neorv32_uart0_printf("VWW_CFU_RESULT,%u,%u,%u,%u,%u,%u,%u\n",
    154c:	00800793          	li	a5,8
    1550:	03812703          	lw	a4,56(sp)
    1554:	03012603          	lw	a2,48(sp)
    1558:	00f12023          	sw	a5,0(sp)
    155c:	04012783          	lw	a5,64(sp)
    1560:	000025b7          	lui	a1,0x2
    1564:	000d8813          	mv	a6,s11
    1568:	00090693          	mv	a3,s2
    156c:	00048893          	mv	a7,s1
    1570:	7f858593          	addi	a1,a1,2040 # 27f8 <__fini_array_end+0xe8>
    1574:	fff50537          	lui	a0,0xfff50
    1578:	0d0010ef          	jal	2648 <neorv32_uart_printf>
                         cfu.total, cfu_setup, cfu.min, cfu.max, cfu_hash,
                         cfu_mismatches, cfu_vectors);
    mismatches += cfu_mismatches;
#endif
    neorv32_uart0_puts("END_VWW_AXI\n");
    157c:	000035b7          	lui	a1,0x3
    1580:	82058593          	addi	a1,a1,-2016 # 2820 <__fini_array_end+0x110>
    1584:	fff50537          	lui	a0,0xfff50
    1588:	4cd000ef          	jal	2254 <neorv32_uart_puts>
#ifdef UART0_SIM_MODE
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    158c:	80000537          	lui	a0,0x80000
    1590:	288000ef          	jal	1818 <neorv32_gpio_port_set>
#endif
    return block != VWW_BLOCKS || mismatches != 0U;
    1594:	ff0a8513          	addi	a0,s5,-16
    mismatches += cfu_mismatches;
    1598:	009989b3          	add	s3,s3,s1
    return block != VWW_BLOCKS || mismatches != 0U;
    159c:	013039b3          	snez	s3,s3
    15a0:	00a03533          	snez	a0,a0
    15a4:	01356533          	or	a0,a0,s3
    15a8:	0b812403          	lw	s0,184(sp)
    15ac:	0b012903          	lw	s2,176(sp)
    15b0:	0ac12983          	lw	s3,172(sp)
    15b4:	0a812a03          	lw	s4,168(sp)
    15b8:	0a412a83          	lw	s5,164(sp)
    15bc:	0a012b03          	lw	s6,160(sp)
    15c0:	09c12b83          	lw	s7,156(sp)
    15c4:	09812c03          	lw	s8,152(sp)
    15c8:	09412c83          	lw	s9,148(sp)
    15cc:	09012d03          	lw	s10,144(sp)
    15d0:	08c12d83          	lw	s11,140(sp)
}
    15d4:	0bc12083          	lw	ra,188(sp)
    15d8:	0b412483          	lw	s1,180(sp)
    15dc:	0c010113          	addi	sp,sp,192
    15e0:	00008067          	ret
            input[row * 8U + channel] = pixel == 0U
    15e4:	f8000313          	li	t1,-128
    15e8:	00030f13          	mv	t5,t1
    15ec:	00030e13          	mv	t3,t1
    15f0:	00030893          	mv	a7,t1
    15f4:	00030513          	mv	a0,t1
    15f8:	00030593          	mv	a1,t1
    15fc:	00030613          	mv	a2,t1
    1600:	00030693          	mv	a3,t1
    1604:	c09ff06f          	j	120c <main+0x3ec>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1608:	00050313          	mv	t1,a0
    160c:	00060893          	mv	a7,a2
    1610:	d45ff06f          	j	1354 <main+0x534>
    if (cycles > timing->max) {
    1614:	05412023          	sw	s4,64(sp)
    1618:	ce9ff06f          	j	1300 <main+0x4e0>
    if (cycles < timing->min) {
    161c:	03412c23          	sw	s4,56(sp)
    1620:	cd9ff06f          	j	12f8 <main+0x4d8>
        if (empty_cycles >= sw_cycles || empty_cycles >= axi_cycles ||
    1624:	01a89463          	bne	a7,s10,162c <main+0x80c>
    1628:	d26ce8e3          	bltu	s9,t1,1358 <main+0x538>
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    162c:	000025b7          	lui	a1,0x2
    1630:	76458593          	addi	a1,a1,1892 # 2764 <__fini_array_end+0x54>
    1634:	000a8613          	mv	a2,s5
    1638:	fff50537          	lui	a0,0xfff50
    163c:	01212a23          	sw	s2,20(sp)
    1640:	008010ef          	jal	2648 <neorv32_uart_printf>
            break;
    1644:	01412f03          	lw	t5,20(sp)
            neorv32_uart0_printf("VWW_ERROR,CYCLE_RANGE,%u\n", block);
    1648:	000c0913          	mv	s2,s8
    if (mismatches != 0U) {
    164c:	e80986e3          	beqz	s3,14d8 <main+0x6b8>
        neorv32_uart0_printf("VWW_ERROR,MISMATCH,%u,%d,%d\n", first_mismatch, (int32_t)first_sw,
    1650:	06812703          	lw	a4,104(sp)
    1654:	06c12683          	lw	a3,108(sp)
    1658:	07012603          	lw	a2,112(sp)
    165c:	000025b7          	lui	a1,0x2
    1660:	78058593          	addi	a1,a1,1920 # 2780 <__fini_array_end+0x70>
    1664:	fff50537          	lui	a0,0xfff50
    1668:	01e12a23          	sw	t5,20(sp)
    166c:	7dd000ef          	jal	2648 <neorv32_uart_printf>
    1670:	01412f03          	lw	t5,20(sp)
    1674:	e65ff06f          	j	14d8 <main+0x6b8>
        if (empty_cycles >= cfu_cycles || !record_timing(&cfu, cfu_cycles)) {
    1678:	01a69463          	bne	a3,s10,1680 <main+0x860>
    167c:	c54ceee3          	bltu	s9,s4,12d8 <main+0x4b8>
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
    1680:	000025b7          	lui	a1,0x2
    1684:	72c58593          	addi	a1,a1,1836 # 272c <__fini_array_end+0x1c>
    1688:	000a8613          	mv	a2,s5
    168c:	fff50537          	lui	a0,0xfff50
    1690:	01212a23          	sw	s2,20(sp)
    1694:	7b5000ef          	jal	2648 <neorv32_uart_printf>
            break;
    1698:	01412f03          	lw	t5,20(sp)
            neorv32_uart0_printf("VWW_ERROR,CFU_CYCLE_RANGE,%u\n", block);
    169c:	000c0913          	mv	s2,s8
            break;
    16a0:	e35ff06f          	j	14d4 <main+0x6b4>
    for (unsigned i = 0; i < count; ++i) {
    16a4:	00068613          	mv	a2,a3
            neorv32_uart0_printf("VWW_ERROR,CFU_VECTOR,%u\n", i);
    16a8:	000025b7          	lui	a1,0x2
    16ac:	fff50537          	lui	a0,0xfff50
    16b0:	71058593          	addi	a1,a1,1808 # 2710 <__fini_array_end>
    16b4:	795000ef          	jal	2648 <neorv32_uart_printf>
        return 1;
    16b8:	00100513          	li	a0,1
    16bc:	f19ff06f          	j	15d4 <main+0x7b4>
    for (unsigned i = 0; i < count; ++i) {
    16c0:	00000613          	li	a2,0
    16c4:	fe5ff06f          	j	16a8 <main+0x888>
    if (cycles > timing->max) {
    16c8:	04b12823          	sw	a1,80(sp)
    16cc:	cf9ff06f          	j	13c4 <main+0x5a4>
    if (cycles < timing->min) {
    16d0:	04b12a23          	sw	a1,84(sp)
    16d4:	ce9ff06f          	j	13bc <main+0x59c>
    for (unsigned i = 0; i < count; ++i) {
    16d8:	00200613          	li	a2,2
    16dc:	fcdff06f          	j	16a8 <main+0x888>
    16e0:	0b812403          	lw	s0,184(sp)
    16e4:	0b012903          	lw	s2,176(sp)
    16e8:	0ac12983          	lw	s3,172(sp)
    16ec:	0a812a03          	lw	s4,168(sp)
    16f0:	0a412a83          	lw	s5,164(sp)
    16f4:	0a012b03          	lw	s6,160(sp)
    16f8:	09c12b83          	lw	s7,156(sp)
    16fc:	09812c03          	lw	s8,152(sp)
    1700:	09412c83          	lw	s9,148(sp)
    1704:	09012d03          	lw	s10,144(sp)
    1708:	08c12d83          	lw	s11,140(sp)
        if (dot4(vectors[i].a, vectors[i].b) != vectors[i].expected) {
    170c:	00700613          	li	a2,7
    1710:	f99ff06f          	j	16a8 <main+0x888>
    for (unsigned i = 0; i < count; ++i) {
    1714:	00600613          	li	a2,6
    1718:	f91ff06f          	j	16a8 <main+0x888>
    171c:	00500613          	li	a2,5
    1720:	f89ff06f          	j	16a8 <main+0x888>
    1724:	00400613          	li	a2,4
    1728:	f81ff06f          	j	16a8 <main+0x888>
    172c:	00300613          	li	a2,3
    1730:	f79ff06f          	j	16a8 <main+0x888>
            neorv32_uart0_printf("VWW_ERROR,TIMEOUT,%u\n", block);
    1734:	000025b7          	lui	a1,0x2
    1738:	74c58593          	addi	a1,a1,1868 # 274c <__fini_array_end+0x3c>
    173c:	000a8613          	mv	a2,s5
    1740:	fff50537          	lui	a0,0xfff50
    1744:	01212a23          	sw	s2,20(sp)
    1748:	701000ef          	jal	2648 <neorv32_uart_printf>
            break;
    174c:	01412f03          	lw	t5,20(sp)
    1750:	000c0913          	mv	s2,s8
    1754:	d81ff06f          	j	14d4 <main+0x6b4>

00001758 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1758:	000037b7          	lui	a5,0x3
    175c:	83078793          	addi	a5,a5,-2000 # 2830 <__fini_array_end+0x120>
    1760:	0047a683          	lw	a3,4(a5)
    1764:	0087a703          	lw	a4,8(a5)
    1768:	0007a803          	lw	a6,0(a5)
    176c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    1770:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    1774:	00d12823          	sw	a3,16(sp)
    1778:	00e12a23          	sw	a4,20(sp)
    177c:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    1780:	00012e23          	sw	zero,28(sp)
    1784:	02012023          	sw	zero,32(sp)
    1788:	02012223          	sw	zero,36(sp)
    178c:	02012423          	sw	zero,40(sp)
    1790:	02012623          	sw	zero,44(sp)
    1794:	02012823          	sw	zero,48(sp)
    1798:	02012a23          	sw	zero,52(sp)
    179c:	02012c23          	sw	zero,56(sp)
    17a0:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    17a4:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    17a8:	ffe60693          	addi	a3,a2,-2
    17ac:	00e00793          	li	a5,14
    17b0:	03f10713          	addi	a4,sp,63
    17b4:	04d7e263          	bltu	a5,a3,17f8 <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    17b8:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    17bc:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    17c0:	00058693          	mv	a3,a1
    num /= base;
    17c4:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    17c8:	00f107b3          	add	a5,sp,a5
    17cc:	00c7c783          	lbu	a5,12(a5)
    17d0:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    17d4:	fec6f2e3          	bgeu	a3,a2,17b8 <neorv32_aux_itoa+0x60>
    17d8:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    17dc:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    17e0:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    17e4:	00070663          	beqz	a4,17f0 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    17e8:	00e50023          	sb	a4,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
      buffer++;
    17ec:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    17f0:	04010713          	addi	a4,sp,64
    17f4:	fef714e3          	bne	a4,a5,17dc <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    17f8:	00050023          	sb	zero,0(a0)
}
    17fc:	04010113          	addi	sp,sp,64
    1800:	00008067          	ret

00001804 <neorv32_cpu_get_cycle>:
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1804:	c80027f3          	rdcycleh	a5
    1808:	c0002573          	rdcycle	a0
    180c:	c80025f3          	rdcycleh	a1
  uint32_t tmp1 = 0, tmp2 = 0, tmp3 = 0;
  while(1) {
    tmp1 = neorv32_cpu_csr_read(CSR_CYCLEH);
    tmp2 = neorv32_cpu_csr_read(CSR_CYCLE);
    tmp3 = neorv32_cpu_csr_read(CSR_CYCLEH);
    if (tmp1 == tmp3) {
    1810:	fef59ae3          	bne	a1,a5,1804 <neorv32_cpu_get_cycle>
  subwords64_t data;
  data.uint32[0] = tmp2;
  data.uint32[1] = tmp3;

  return data.uint64;
}
    1814:	00008067          	ret

00001818 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    1818:	fffc07b7          	lui	a5,0xfffc0
    181c:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
    1820:	00008067          	ret

00001824 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    1824:	34011073          	csrw	mscratch,sp
    1828:	f8010113          	addi	sp,sp,-128
    182c:	00112223          	sw	ra,4(sp)
    1830:	340110f3          	csrrw	ra,mscratch,sp
    1834:	00112423          	sw	ra,8(sp)
    1838:	00312623          	sw	gp,12(sp)
    183c:	00412823          	sw	tp,16(sp)
    1840:	00512a23          	sw	t0,20(sp)
    1844:	00612c23          	sw	t1,24(sp)
    1848:	00712e23          	sw	t2,28(sp)
    184c:	02812023          	sw	s0,32(sp)
    1850:	02912223          	sw	s1,36(sp)
    1854:	02a12423          	sw	a0,40(sp)
    1858:	02b12623          	sw	a1,44(sp)
    185c:	02c12823          	sw	a2,48(sp)
    1860:	02d12a23          	sw	a3,52(sp)
    1864:	02e12c23          	sw	a4,56(sp)
    1868:	02f12e23          	sw	a5,60(sp)
    186c:	05012023          	sw	a6,64(sp)
    1870:	05112223          	sw	a7,68(sp)
    1874:	05212423          	sw	s2,72(sp)
    1878:	05312623          	sw	s3,76(sp)
    187c:	05412823          	sw	s4,80(sp)
    1880:	05512a23          	sw	s5,84(sp)
    1884:	05612c23          	sw	s6,88(sp)
    1888:	05712e23          	sw	s7,92(sp)
    188c:	07812023          	sw	s8,96(sp)
    1890:	07912223          	sw	s9,100(sp)
    1894:	07a12423          	sw	s10,104(sp)
    1898:	07b12623          	sw	s11,108(sp)
    189c:	07c12823          	sw	t3,112(sp)
    18a0:	07d12a23          	sw	t4,116(sp)
    18a4:	07e12c23          	sw	t5,120(sp)
    18a8:	07f12e23          	sw	t6,124(sp)
    18ac:	34202573          	csrr	a0,mcause
    18b0:	01855593          	srli	a1,a0,0x18
    18b4:	01f57613          	andi	a2,a0,31
    18b8:	00261613          	slli	a2,a2,0x2
    18bc:	00b60633          	add	a2,a2,a1
    18c0:	9a018513          	addi	a0,gp,-1632 # 800001a0 <__neorv32_rte_vector_lut>
    18c4:	00a60633          	add	a2,a2,a0
    18c8:	00062603          	lw	a2,0(a2)
    18cc:	000600e7          	jalr	a2
    18d0:	34202573          	csrr	a0,mcause
    18d4:	00054c63          	bltz	a0,18ec <__neorv32_rte_core+0xc8>
    18d8:	00100593          	li	a1,1
    18dc:	00b50863          	beq	a0,a1,18ec <__neorv32_rte_core+0xc8>
    18e0:	341025f3          	csrr	a1,mepc
    18e4:	00458513          	addi	a0,a1,4
    18e8:	34151073          	csrw	mepc,a0
    18ec:	00412083          	lw	ra,4(sp)
    18f0:	00c12183          	lw	gp,12(sp)
    18f4:	01012203          	lw	tp,16(sp)
    18f8:	01412283          	lw	t0,20(sp)
    18fc:	01812303          	lw	t1,24(sp)
    1900:	01c12383          	lw	t2,28(sp)
    1904:	02012403          	lw	s0,32(sp)
    1908:	02412483          	lw	s1,36(sp)
    190c:	02812503          	lw	a0,40(sp)
    1910:	02c12583          	lw	a1,44(sp)
    1914:	03012603          	lw	a2,48(sp)
    1918:	03412683          	lw	a3,52(sp)
    191c:	03812703          	lw	a4,56(sp)
    1920:	03c12783          	lw	a5,60(sp)
    1924:	04012803          	lw	a6,64(sp)
    1928:	04412883          	lw	a7,68(sp)
    192c:	04812903          	lw	s2,72(sp)
    1930:	04c12983          	lw	s3,76(sp)
    1934:	05012a03          	lw	s4,80(sp)
    1938:	05412a83          	lw	s5,84(sp)
    193c:	05812b03          	lw	s6,88(sp)
    1940:	05c12b83          	lw	s7,92(sp)
    1944:	06012c03          	lw	s8,96(sp)
    1948:	06412c83          	lw	s9,100(sp)
    194c:	06812d03          	lw	s10,104(sp)
    1950:	06c12d83          	lw	s11,108(sp)
    1954:	07012e03          	lw	t3,112(sp)
    1958:	07412e83          	lw	t4,116(sp)
    195c:	07812f03          	lw	t5,120(sp)
    1960:	07c12f83          	lw	t6,124(sp)
    1964:	00812103          	lw	sp,8(sp)
    1968:	30200073          	mret

0000196c <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    196c:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1970:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    1974:	02112e23          	sw	ra,60(sp)
    1978:	02812c23          	sw	s0,56(sp)
    197c:	02912a23          	sw	s1,52(sp)
    1980:	03212823          	sw	s2,48(sp)
    1984:	03312623          	sw	s3,44(sp)
    1988:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    198c:	7ec000ef          	jal	2178 <neorv32_uart_available>
    1990:	0c051463          	bnez	a0,1a58 <__neorv32_rte_panic+0xec>
    1994:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    1998:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    199c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    19a0:	08078e63          	beqz	a5,1a3c <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19a4:	7d4000ef          	jal	2178 <neorv32_uart_available>
    19a8:	0c051263          	bnez	a0,1a6c <__neorv32_rte_panic+0x100>
    19ac:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    19b0:	00b7d713          	srli	a4,a5,0xb
    19b4:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19b8:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    19bc:	04070263          	beqz	a4,1a00 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    19c0:	7b8000ef          	jal	2178 <neorv32_uart_available>
    19c4:	0a051e63          	bnez	a0,1a80 <__neorv32_rte_panic+0x114>
    19c8:	34202973          	csrr	s2,mcause
  switch (cause) {
    19cc:	00b00793          	li	a5,11
    19d0:	0527fa63          	bgeu	a5,s2,1a24 <__neorv32_rte_panic+0xb8>
    19d4:	800007b7          	lui	a5,0x80000
    19d8:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
    19dc:	00f907b3          	add	a5,s2,a5
    19e0:	01c00713          	li	a4,28
    19e4:	0af76863          	bltu	a4,a5,1a94 <__neorv32_rte_panic+0x128>
    19e8:	00003737          	lui	a4,0x3
    19ec:	00279793          	slli	a5,a5,0x2
    19f0:	c3870713          	addi	a4,a4,-968 # 2c38 <vww_weights+0x80>
    19f4:	00e787b3          	add	a5,a5,a4
    19f8:	0007a783          	lw	a5,0(a5)
    19fc:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a00:	778000ef          	jal	2178 <neorv32_uart_available>
    1a04:	fc0502e3          	beqz	a0,19c8 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a08:	000035b7          	lui	a1,0x3
    1a0c:	87458593          	addi	a1,a1,-1932 # 2874 <__fini_array_end+0x164>
    1a10:	fff50537          	lui	a0,0xfff50
    1a14:	041000ef          	jal	2254 <neorv32_uart_puts>
    1a18:	34202973          	csrr	s2,mcause
  switch (cause) {
    1a1c:	00b00793          	li	a5,11
    1a20:	fb27eae3          	bltu	a5,s2,19d4 <__neorv32_rte_panic+0x68>
    1a24:	00003737          	lui	a4,0x3
    1a28:	cac70713          	addi	a4,a4,-852 # 2cac <vww_weights+0xf4>
    1a2c:	00291793          	slli	a5,s2,0x2
    1a30:	00e787b3          	add	a5,a5,a4
    1a34:	0007a783          	lw	a5,0(a5)
    1a38:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a3c:	73c000ef          	jal	2178 <neorv32_uart_available>
    1a40:	f60506e3          	beqz	a0,19ac <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    1a44:	000035b7          	lui	a1,0x3
    1a48:	86858593          	addi	a1,a1,-1944 # 2868 <__fini_array_end+0x158>
    1a4c:	fff50537          	lui	a0,0xfff50
    1a50:	005000ef          	jal	2254 <neorv32_uart_puts>
    1a54:	f59ff06f          	j	19ac <__neorv32_rte_panic+0x40>
    1a58:	000035b7          	lui	a1,0x3
    1a5c:	84458593          	addi	a1,a1,-1980 # 2844 <__fini_array_end+0x134>
    1a60:	fff50537          	lui	a0,0xfff50
    1a64:	7f0000ef          	jal	2254 <neorv32_uart_puts>
    1a68:	f2dff06f          	j	1994 <__neorv32_rte_panic+0x28>
    1a6c:	000035b7          	lui	a1,0x3
    1a70:	86058593          	addi	a1,a1,-1952 # 2860 <__fini_array_end+0x150>
    1a74:	fff50537          	lui	a0,0xfff50
    1a78:	7dc000ef          	jal	2254 <neorv32_uart_puts>
    1a7c:	f31ff06f          	j	19ac <__neorv32_rte_panic+0x40>
    1a80:	000035b7          	lui	a1,0x3
    1a84:	87058593          	addi	a1,a1,-1936 # 2870 <__fini_array_end+0x160>
    1a88:	fff50537          	lui	a0,0xfff50
    1a8c:	7c8000ef          	jal	2254 <neorv32_uart_puts>
    1a90:	f39ff06f          	j	19c8 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1a94:	fff50537          	lui	a0,0xfff50
    1a98:	6e0000ef          	jal	2178 <neorv32_uart_available>
    1a9c:	62051a63          	bnez	a0,20d0 <__neorv32_ram_size+0xd0>
  const char hex[] = "0123456789ABCDEF";
    1aa0:	00003437          	lui	s0,0x3
    1aa4:	b5440413          	addi	s0,s0,-1196 # 2b54 <__fini_array_end+0x444>
    1aa8:	00042583          	lw	a1,0(s0)
    1aac:	00442603          	lw	a2,4(s0)
    1ab0:	00842683          	lw	a3,8(s0)
    1ab4:	00c42703          	lw	a4,12(s0)
    1ab8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1abc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1ac0:	00b12623          	sw	a1,12(sp)
    1ac4:	00c12823          	sw	a2,16(sp)
    1ac8:	00d12a23          	sw	a3,20(sp)
    1acc:	00e12c23          	sw	a4,24(sp)
    1ad0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ad4:	6a4000ef          	jal	2178 <neorv32_uart_available>
    1ad8:	50051a63          	bnez	a0,1fec <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1adc:	00100993          	li	s3,1
    1ae0:	0480006f          	j	1b28 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ae4:	fff50537          	lui	a0,0xfff50
    1ae8:	00003437          	lui	s0,0x3
    1aec:	68c000ef          	jal	2178 <neorv32_uart_available>
    1af0:	b5440413          	addi	s0,s0,-1196 # 2b54 <__fini_array_end+0x444>
    1af4:	fe0504e3          	beqz	a0,1adc <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    1af8:	000035b7          	lui	a1,0x3
    1afc:	8a858593          	addi	a1,a1,-1880 # 28a8 <__fini_array_end+0x198>
    1b00:	fff50537          	lui	a0,0xfff50
    1b04:	750000ef          	jal	2254 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1b08:	00100993          	li	s3,1
    1b0c:	01c0006f          	j	1b28 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b10:	fff50537          	lui	a0,0xfff50
    1b14:	664000ef          	jal	2178 <neorv32_uart_available>
    1b18:	5e051063          	bnez	a0,20f8 <__neorv32_ram_size+0xf8>
    1b1c:	00003437          	lui	s0,0x3
    1b20:	b5440413          	addi	s0,s0,-1196 # 2b54 <__fini_array_end+0x444>
  uint32_t fatal = 0;
    1b24:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b28:	fff50537          	lui	a0,0xfff50
    1b2c:	64c000ef          	jal	2178 <neorv32_uart_available>
    1b30:	56051263          	bnez	a0,2094 <__neorv32_ram_size+0x94>
    1b34:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    1b38:	00042583          	lw	a1,0(s0)
    1b3c:	00442603          	lw	a2,4(s0)
    1b40:	00842683          	lw	a3,8(s0)
    1b44:	00c42703          	lw	a4,12(s0)
    1b48:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b4c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1b50:	00b12623          	sw	a1,12(sp)
    1b54:	00c12823          	sw	a2,16(sp)
    1b58:	00d12a23          	sw	a3,20(sp)
    1b5c:	00e12c23          	sw	a4,24(sp)
    1b60:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b64:	614000ef          	jal	2178 <neorv32_uart_available>
    1b68:	4e051063          	bnez	a0,2048 <__neorv32_ram_size+0x48>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b6c:	fff50537          	lui	a0,0xfff50
    1b70:	608000ef          	jal	2178 <neorv32_uart_available>
    1b74:	4c051063          	bnez	a0,2034 <__neorv32_ram_size+0x34>
    1b78:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    1b7c:	00042583          	lw	a1,0(s0)
    1b80:	00442603          	lw	a2,4(s0)
    1b84:	00842683          	lw	a3,8(s0)
    1b88:	00c42703          	lw	a4,12(s0)
    1b8c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1b90:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    1b94:	00b12623          	sw	a1,12(sp)
    1b98:	00c12823          	sw	a2,16(sp)
    1b9c:	00d12a23          	sw	a3,20(sp)
    1ba0:	00e12c23          	sw	a4,24(sp)
    1ba4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ba8:	5d0000ef          	jal	2178 <neorv32_uart_available>
    1bac:	02051c63          	bnez	a0,1be4 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    1bb0:	06094c63          	bltz	s2,1c28 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    1bb4:	08099863          	bnez	s3,1c44 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1bb8:	fff50537          	lui	a0,0xfff50
    1bbc:	5bc000ef          	jal	2178 <neorv32_uart_available>
    1bc0:	0a051263          	bnez	a0,1c64 <__neorv32_rte_panic_halt+0x14>
}
    1bc4:	03c12083          	lw	ra,60(sp)
    1bc8:	03812403          	lw	s0,56(sp)
    1bcc:	03412483          	lw	s1,52(sp)
    1bd0:	03012903          	lw	s2,48(sp)
    1bd4:	02c12983          	lw	s3,44(sp)
    1bd8:	02812a03          	lw	s4,40(sp)
    1bdc:	04010113          	addi	sp,sp,64
    1be0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    1be4:	03000593          	li	a1,48
    1be8:	fff50537          	lui	a0,0xfff50
    1bec:	654000ef          	jal	2240 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1bf0:	07800593          	li	a1,120
    1bf4:	fff50537          	lui	a0,0xfff50
    1bf8:	648000ef          	jal	2240 <neorv32_uart_putc>
    1bfc:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    1c00:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c04:	0084d7b3          	srl	a5,s1,s0
    1c08:	00f7f793          	andi	a5,a5,15
    1c0c:	00f107b3          	add	a5,sp,a5
    1c10:	00c7c583          	lbu	a1,12(a5)
    1c14:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1c18:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1c1c:	624000ef          	jal	2240 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1c20:	ff4412e3          	bne	s0,s4,1c04 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    1c24:	f80958e3          	bgez	s2,1bb4 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c28:	fff50537          	lui	a0,0xfff50
    1c2c:	54c000ef          	jal	2178 <neorv32_uart_available>
    1c30:	48051663          	bnez	a0,20bc <__neorv32_ram_size+0xbc>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    1c34:	00100793          	li	a5,1
    1c38:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1c3c:	3047b073          	csrc	mie,a5
  if (fatal) {
    1c40:	f6098ce3          	beqz	s3,1bb8 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c44:	fff50537          	lui	a0,0xfff50
    1c48:	530000ef          	jal	2178 <neorv32_uart_available>
    1c4c:	44051e63          	bnez	a0,20a8 <__neorv32_ram_size+0xa8>

00001c50 <__neorv32_rte_panic_halt>:
    asm volatile (
    1c50:	10500073          	wfi
    1c54:	ffdff06f          	j	1c50 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c58:	fff50537          	lui	a0,0xfff50
    1c5c:	51c000ef          	jal	2178 <neorv32_uart_available>
    1c60:	f60502e3          	beqz	a0,1bc4 <__neorv32_rte_panic+0x258>
}
    1c64:	03812403          	lw	s0,56(sp)
    1c68:	03c12083          	lw	ra,60(sp)
    1c6c:	03412483          	lw	s1,52(sp)
    1c70:	03012903          	lw	s2,48(sp)
    1c74:	02c12983          	lw	s3,44(sp)
    1c78:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    1c7c:	000035b7          	lui	a1,0x3
    1c80:	b3858593          	addi	a1,a1,-1224 # 2b38 <__fini_array_end+0x428>
    1c84:	fff50537          	lui	a0,0xfff50
}
    1c88:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    1c8c:	5c80006f          	j	2254 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1c90:	fff50537          	lui	a0,0xfff50
    1c94:	4e4000ef          	jal	2178 <neorv32_uart_available>
    1c98:	44051663          	bnez	a0,20e4 <__neorv32_ram_size+0xe4>
    1c9c:	00003437          	lui	s0,0x3
    1ca0:	b5440413          	addi	s0,s0,-1196 # 2b54 <__fini_array_end+0x444>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    1ca4:	00090993          	mv	s3,s2
    1ca8:	e81ff06f          	j	1b28 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cac:	fff50537          	lui	a0,0xfff50
    1cb0:	4c8000ef          	jal	2178 <neorv32_uart_available>
    1cb4:	e60504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cb8:	000035b7          	lui	a1,0x3
    1cbc:	90c58593          	addi	a1,a1,-1780 # 290c <__fini_array_end+0x1fc>
    1cc0:	fff50537          	lui	a0,0xfff50
    1cc4:	590000ef          	jal	2254 <neorv32_uart_puts>
    1cc8:	e55ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ccc:	fff50537          	lui	a0,0xfff50
    1cd0:	4a8000ef          	jal	2178 <neorv32_uart_available>
    1cd4:	e40504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cd8:	000035b7          	lui	a1,0x3
    1cdc:	8e058593          	addi	a1,a1,-1824 # 28e0 <__fini_array_end+0x1d0>
    1ce0:	fff50537          	lui	a0,0xfff50
    1ce4:	570000ef          	jal	2254 <neorv32_uart_puts>
    1ce8:	e35ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1cec:	fff50537          	lui	a0,0xfff50
    1cf0:	488000ef          	jal	2178 <neorv32_uart_available>
    1cf4:	e20504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1cf8:	000035b7          	lui	a1,0x3
    1cfc:	8f858593          	addi	a1,a1,-1800 # 28f8 <__fini_array_end+0x1e8>
    1d00:	fff50537          	lui	a0,0xfff50
    1d04:	550000ef          	jal	2254 <neorv32_uart_puts>
    1d08:	e15ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d0c:	fff50537          	lui	a0,0xfff50
    1d10:	468000ef          	jal	2178 <neorv32_uart_available>
    1d14:	e00504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d18:	000035b7          	lui	a1,0x3
    1d1c:	8c858593          	addi	a1,a1,-1848 # 28c8 <__fini_array_end+0x1b8>
    1d20:	fff50537          	lui	a0,0xfff50
    1d24:	530000ef          	jal	2254 <neorv32_uart_puts>
    1d28:	df5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d2c:	fff50537          	lui	a0,0xfff50
    1d30:	448000ef          	jal	2178 <neorv32_uart_available>
    1d34:	de0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d38:	000035b7          	lui	a1,0x3
    1d3c:	93c58593          	addi	a1,a1,-1732 # 293c <__fini_array_end+0x22c>
    1d40:	fff50537          	lui	a0,0xfff50
    1d44:	510000ef          	jal	2254 <neorv32_uart_puts>
    1d48:	dd5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d4c:	fff50537          	lui	a0,0xfff50
    1d50:	428000ef          	jal	2178 <neorv32_uart_available>
    1d54:	dc0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d58:	000035b7          	lui	a1,0x3
    1d5c:	95c58593          	addi	a1,a1,-1700 # 295c <__fini_array_end+0x24c>
    1d60:	fff50537          	lui	a0,0xfff50
    1d64:	4f0000ef          	jal	2254 <neorv32_uart_puts>
    1d68:	db5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d6c:	fff50537          	lui	a0,0xfff50
    1d70:	408000ef          	jal	2178 <neorv32_uart_available>
    1d74:	da0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d78:	000035b7          	lui	a1,0x3
    1d7c:	92858593          	addi	a1,a1,-1752 # 2928 <__fini_array_end+0x218>
    1d80:	fff50537          	lui	a0,0xfff50
    1d84:	4d0000ef          	jal	2254 <neorv32_uart_puts>
    1d88:	d95ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1d8c:	fff50537          	lui	a0,0xfff50
    1d90:	3e8000ef          	jal	2178 <neorv32_uart_available>
    1d94:	d80504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1d98:	000035b7          	lui	a1,0x3
    1d9c:	9a858593          	addi	a1,a1,-1624 # 29a8 <__fini_array_end+0x298>
    1da0:	fff50537          	lui	a0,0xfff50
    1da4:	4b0000ef          	jal	2254 <neorv32_uart_puts>
    1da8:	d75ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dac:	fff50537          	lui	a0,0xfff50
    1db0:	3c8000ef          	jal	2178 <neorv32_uart_available>
    1db4:	d60504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1db8:	000035b7          	lui	a1,0x3
    1dbc:	99458593          	addi	a1,a1,-1644 # 2994 <__fini_array_end+0x284>
    1dc0:	fff50537          	lui	a0,0xfff50
    1dc4:	490000ef          	jal	2254 <neorv32_uart_puts>
    1dc8:	d55ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dcc:	fff50537          	lui	a0,0xfff50
    1dd0:	3a8000ef          	jal	2178 <neorv32_uart_available>
    1dd4:	d40504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1dd8:	000035b7          	lui	a1,0x3
    1ddc:	abc58593          	addi	a1,a1,-1348 # 2abc <__fini_array_end+0x3ac>
    1de0:	fff50537          	lui	a0,0xfff50
    1de4:	470000ef          	jal	2254 <neorv32_uart_puts>
    1de8:	d35ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1dec:	fff50537          	lui	a0,0xfff50
    1df0:	388000ef          	jal	2178 <neorv32_uart_available>
    1df4:	d20504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1df8:	000035b7          	lui	a1,0x3
    1dfc:	9e458593          	addi	a1,a1,-1564 # 29e4 <__fini_array_end+0x2d4>
    1e00:	fff50537          	lui	a0,0xfff50
    1e04:	450000ef          	jal	2254 <neorv32_uart_puts>
    1e08:	d15ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e0c:	fff50537          	lui	a0,0xfff50
    1e10:	368000ef          	jal	2178 <neorv32_uart_available>
    1e14:	d00504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e18:	000035b7          	lui	a1,0x3
    1e1c:	aac58593          	addi	a1,a1,-1364 # 2aac <__fini_array_end+0x39c>
    1e20:	fff50537          	lui	a0,0xfff50
    1e24:	430000ef          	jal	2254 <neorv32_uart_puts>
    1e28:	cf5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e2c:	fff50537          	lui	a0,0xfff50
    1e30:	348000ef          	jal	2178 <neorv32_uart_available>
    1e34:	ce0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e38:	000035b7          	lui	a1,0x3
    1e3c:	9d458593          	addi	a1,a1,-1580 # 29d4 <__fini_array_end+0x2c4>
    1e40:	fff50537          	lui	a0,0xfff50
    1e44:	410000ef          	jal	2254 <neorv32_uart_puts>
    1e48:	cd5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e4c:	fff50537          	lui	a0,0xfff50
    1e50:	328000ef          	jal	2178 <neorv32_uart_available>
    1e54:	cc0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e58:	000035b7          	lui	a1,0x3
    1e5c:	9c058593          	addi	a1,a1,-1600 # 29c0 <__fini_array_end+0x2b0>
    1e60:	fff50537          	lui	a0,0xfff50
    1e64:	3f0000ef          	jal	2254 <neorv32_uart_puts>
    1e68:	cb5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e6c:	fff50537          	lui	a0,0xfff50
    1e70:	308000ef          	jal	2178 <neorv32_uart_available>
    1e74:	ca0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e78:	000035b7          	lui	a1,0x3
    1e7c:	a9858593          	addi	a1,a1,-1384 # 2a98 <__fini_array_end+0x388>
    1e80:	fff50537          	lui	a0,0xfff50
    1e84:	3d0000ef          	jal	2254 <neorv32_uart_puts>
    1e88:	c95ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1e8c:	fff50537          	lui	a0,0xfff50
    1e90:	2e8000ef          	jal	2178 <neorv32_uart_available>
    1e94:	c80504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1e98:	000035b7          	lui	a1,0x3
    1e9c:	a8858593          	addi	a1,a1,-1400 # 2a88 <__fini_array_end+0x378>
    1ea0:	fff50537          	lui	a0,0xfff50
    1ea4:	3b0000ef          	jal	2254 <neorv32_uart_puts>
    1ea8:	c75ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1eac:	fff50537          	lui	a0,0xfff50
    1eb0:	2c8000ef          	jal	2178 <neorv32_uart_available>
    1eb4:	c60504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1eb8:	000035b7          	lui	a1,0x3
    1ebc:	a7858593          	addi	a1,a1,-1416 # 2a78 <__fini_array_end+0x368>
    1ec0:	fff50537          	lui	a0,0xfff50
    1ec4:	390000ef          	jal	2254 <neorv32_uart_puts>
    1ec8:	c55ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1ecc:	fff50537          	lui	a0,0xfff50
    1ed0:	2a8000ef          	jal	2178 <neorv32_uart_available>
    1ed4:	c40504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ed8:	000035b7          	lui	a1,0x3
    1edc:	a6858593          	addi	a1,a1,-1432 # 2a68 <__fini_array_end+0x358>
    1ee0:	fff50537          	lui	a0,0xfff50
    1ee4:	370000ef          	jal	2254 <neorv32_uart_puts>
    1ee8:	c35ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1eec:	fff50537          	lui	a0,0xfff50
    1ef0:	288000ef          	jal	2178 <neorv32_uart_available>
    1ef4:	c20504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1ef8:	000035b7          	lui	a1,0x3
    1efc:	a5858593          	addi	a1,a1,-1448 # 2a58 <__fini_array_end+0x348>
    1f00:	fff50537          	lui	a0,0xfff50
    1f04:	350000ef          	jal	2254 <neorv32_uart_puts>
    1f08:	c15ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f0c:	fff50537          	lui	a0,0xfff50
    1f10:	268000ef          	jal	2178 <neorv32_uart_available>
    1f14:	c00504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f18:	000035b7          	lui	a1,0x3
    1f1c:	a4858593          	addi	a1,a1,-1464 # 2a48 <__fini_array_end+0x338>
    1f20:	fff50537          	lui	a0,0xfff50
    1f24:	330000ef          	jal	2254 <neorv32_uart_puts>
    1f28:	bf5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f2c:	fff50537          	lui	a0,0xfff50
    1f30:	248000ef          	jal	2178 <neorv32_uart_available>
    1f34:	be0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f38:	000035b7          	lui	a1,0x3
    1f3c:	a3858593          	addi	a1,a1,-1480 # 2a38 <__fini_array_end+0x328>
    1f40:	fff50537          	lui	a0,0xfff50
    1f44:	310000ef          	jal	2254 <neorv32_uart_puts>
    1f48:	bd5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f4c:	fff50537          	lui	a0,0xfff50
    1f50:	228000ef          	jal	2178 <neorv32_uart_available>
    1f54:	bc0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f58:	000035b7          	lui	a1,0x3
    1f5c:	a2858593          	addi	a1,a1,-1496 # 2a28 <__fini_array_end+0x318>
    1f60:	fff50537          	lui	a0,0xfff50
    1f64:	2f0000ef          	jal	2254 <neorv32_uart_puts>
    1f68:	bb5ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f6c:	fff50537          	lui	a0,0xfff50
    1f70:	208000ef          	jal	2178 <neorv32_uart_available>
    1f74:	ba0504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f78:	000035b7          	lui	a1,0x3
    1f7c:	a1458593          	addi	a1,a1,-1516 # 2a14 <__fini_array_end+0x304>
    1f80:	fff50537          	lui	a0,0xfff50
    1f84:	2d0000ef          	jal	2254 <neorv32_uart_puts>
    1f88:	b95ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1f8c:	fff50537          	lui	a0,0xfff50
    1f90:	1e8000ef          	jal	2178 <neorv32_uart_available>
    1f94:	b80504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1f98:	000035b7          	lui	a1,0x3
    1f9c:	a0458593          	addi	a1,a1,-1532 # 2a04 <__fini_array_end+0x2f4>
    1fa0:	fff50537          	lui	a0,0xfff50
    1fa4:	2b0000ef          	jal	2254 <neorv32_uart_puts>
    1fa8:	b75ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fac:	fff50537          	lui	a0,0xfff50
    1fb0:	1c8000ef          	jal	2178 <neorv32_uart_available>
    1fb4:	b60504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fb8:	000035b7          	lui	a1,0x3
    1fbc:	9f458593          	addi	a1,a1,-1548 # 29f4 <__fini_array_end+0x2e4>
    1fc0:	fff50537          	lui	a0,0xfff50
    1fc4:	290000ef          	jal	2254 <neorv32_uart_puts>
    1fc8:	b55ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    1fcc:	fff50537          	lui	a0,0xfff50
    1fd0:	1a8000ef          	jal	2178 <neorv32_uart_available>
    1fd4:	b40504e3          	beqz	a0,1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1fd8:	000035b7          	lui	a1,0x3
    1fdc:	97c58593          	addi	a1,a1,-1668 # 297c <__fini_array_end+0x26c>
    1fe0:	fff50537          	lui	a0,0xfff50
    1fe4:	270000ef          	jal	2254 <neorv32_uart_puts>
    1fe8:	b35ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    1fec:	03000593          	li	a1,48
    1ff0:	fff50537          	lui	a0,0xfff50
    1ff4:	24c000ef          	jal	2240 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1ff8:	07800593          	li	a1,120
    1ffc:	fff50537          	lui	a0,0xfff50
    2000:	240000ef          	jal	2240 <neorv32_uart_putc>
    2004:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    2008:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    200c:	009957b3          	srl	a5,s2,s1
    2010:	00f7f793          	andi	a5,a5,15
    2014:	00f107b3          	add	a5,sp,a5
    2018:	00c7c583          	lbu	a1,12(a5)
    201c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2020:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2024:	21c000ef          	jal	2240 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2028:	ff3492e3          	bne	s1,s3,200c <__neorv32_ram_size+0xc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    202c:	00100993          	li	s3,1
    2030:	af9ff06f          	j	1b28 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    2034:	000035b7          	lui	a1,0x3
    2038:	ae858593          	addi	a1,a1,-1304 # 2ae8 <__fini_array_end+0x3d8>
    203c:	fff50537          	lui	a0,0xfff50
    2040:	214000ef          	jal	2254 <neorv32_uart_puts>
    2044:	b35ff06f          	j	1b78 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    2048:	03000593          	li	a1,48
    204c:	fff50537          	lui	a0,0xfff50
    2050:	03512223          	sw	s5,36(sp)
    2054:	1ec000ef          	jal	2240 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    2058:	07800593          	li	a1,120
    205c:	fff50537          	lui	a0,0xfff50
    2060:	1e0000ef          	jal	2240 <neorv32_uart_putc>
    2064:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    2068:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    206c:	009a57b3          	srl	a5,s4,s1
    2070:	00f7f793          	andi	a5,a5,15
    2074:	00f107b3          	add	a5,sp,a5
    2078:	00c7c583          	lbu	a1,12(a5)
    207c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    2080:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    2084:	1bc000ef          	jal	2240 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    2088:	ff5492e3          	bne	s1,s5,206c <__neorv32_ram_size+0x6c>
    208c:	02412a83          	lw	s5,36(sp)
    2090:	addff06f          	j	1b6c <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    2094:	000035b7          	lui	a1,0x3
    2098:	ae058593          	addi	a1,a1,-1312 # 2ae0 <__fini_array_end+0x3d0>
    209c:	fff50537          	lui	a0,0xfff50
    20a0:	1b4000ef          	jal	2254 <neorv32_uart_puts>
    20a4:	a91ff06f          	j	1b34 <__neorv32_rte_panic+0x1c8>
    20a8:	000035b7          	lui	a1,0x3
    20ac:	b0858593          	addi	a1,a1,-1272 # 2b08 <__fini_array_end+0x3f8>
    20b0:	fff50537          	lui	a0,0xfff50
    20b4:	1a0000ef          	jal	2254 <neorv32_uart_puts>
    20b8:	b99ff06f          	j	1c50 <__neorv32_rte_panic_halt>
    20bc:	000035b7          	lui	a1,0x3
    20c0:	af058593          	addi	a1,a1,-1296 # 2af0 <__fini_array_end+0x3e0>
    20c4:	fff50537          	lui	a0,0xfff50
    20c8:	18c000ef          	jal	2254 <neorv32_uart_puts>
    20cc:	b69ff06f          	j	1c34 <__neorv32_rte_panic+0x2c8>
    20d0:	000035b7          	lui	a1,0x3
    20d4:	acc58593          	addi	a1,a1,-1332 # 2acc <__fini_array_end+0x3bc>
    20d8:	fff50537          	lui	a0,0xfff50
    20dc:	178000ef          	jal	2254 <neorv32_uart_puts>
    20e0:	9c1ff06f          	j	1aa0 <__neorv32_rte_panic+0x134>
    20e4:	000035b7          	lui	a1,0x3
    20e8:	87858593          	addi	a1,a1,-1928 # 2878 <__fini_array_end+0x168>
    20ec:	fff50537          	lui	a0,0xfff50
    20f0:	164000ef          	jal	2254 <neorv32_uart_puts>
    20f4:	ba9ff06f          	j	1c9c <__neorv32_rte_panic_halt+0x4c>
    20f8:	000035b7          	lui	a1,0x3
    20fc:	89458593          	addi	a1,a1,-1900 # 2894 <__fini_array_end+0x184>
    2100:	fff50537          	lui	a0,0xfff50
    2104:	150000ef          	jal	2254 <neorv32_uart_puts>
    2108:	a15ff06f          	j	1b1c <__neorv32_rte_panic+0x1b0>

0000210c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    210c:	000027b7          	lui	a5,0x2
    2110:	80078793          	addi	a5,a5,-2048 # 1800 <neorv32_aux_itoa+0xa8>
    2114:	30079073          	csrw	mstatus,a5
    2118:	00000793          	li	a5,0
    211c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    2120:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    2124:	02079e63          	bnez	a5,2160 <neorv32_rte_setup+0x54>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2128:	000025b7          	lui	a1,0x2
    212c:	96c58593          	addi	a1,a1,-1684 # 196c <__neorv32_rte_panic>
    2130:	9a018613          	addi	a2,gp,-1632 # 800001a0 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    2134:	00000713          	li	a4,0
    2138:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    213c:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2140:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    2144:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2148:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    214c:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    2150:	00f607b3          	add	a5,a2,a5
    2154:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    2158:	00170713          	addi	a4,a4,1
    215c:	fea710e3          	bne	a4,a0,213c <neorv32_rte_setup+0x30>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    2160:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    2164:	000027b7          	lui	a5,0x2
    2168:	82478793          	addi	a5,a5,-2012 # 1824 <__neorv32_rte_core>
    216c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2170:	30579073          	csrw	mtvec,a5
}
    2174:	00008067          	ret

00002178 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    2178:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    217c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    2180:	02e50463          	beq	a0,a4,21a8 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    2184:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    2188:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    218c:	00e78463          	beq	a5,a4,2194 <neorv32_uart_available+0x1c>
  }
}
    2190:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    2194:	fffe07b7          	lui	a5,0xfffe0
    2198:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    219c:	020007b7          	lui	a5,0x2000
    21a0:	00f57533          	and	a0,a0,a5
}
    21a4:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    21a8:	fffe07b7          	lui	a5,0xfffe0
    21ac:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    21b0:	000207b7          	lui	a5,0x20
    21b4:	00f57533          	and	a0,a0,a5
    21b8:	00008067          	ret

000021bc <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    21bc:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    21c0:	fffe07b7          	lui	a5,0xfffe0
    21c4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    21c8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    21cc:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    21d0:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    21d4:	3ff00593          	li	a1,1023
    21d8:	00f5ea63          	bltu	a1,a5,21ec <neorv32_uart_setup+0x30>
    21dc:	0300006f          	j	220c <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    21e0:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    21e4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    21e8:	00f5fe63          	bgeu	a1,a5,2204 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    21ec:	ffe68713          	addi	a4,a3,-2
    21f0:	ffd77713          	andi	a4,a4,-3
    21f4:	fe0706e3          	beqz	a4,21e0 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    21f8:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    21fc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    2200:	fef5e6e3          	bltu	a1,a5,21ec <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    2204:	00369693          	slli	a3,a3,0x3
    2208:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    220c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2210:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2214:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    2218:	3ff7f793          	andi	a5,a5,1023
    221c:	00d66633          	or	a2,a2,a3
    2220:	00679793          	slli	a5,a5,0x6
    2224:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2228:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    222c:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    2230:	00d50463          	beq	a0,a3,2238 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    2234:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    2238:	00e52023          	sw	a4,0(a0)
}
    223c:	00008067          	ret

00002240 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2240:	00052783          	lw	a5,0(a0)
    2244:	00c79713          	slli	a4,a5,0xc
    2248:	fe075ce3          	bgez	a4,2240 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    224c:	00b52223          	sw	a1,4(a0)
}
    2250:	00008067          	ret

00002254 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    2254:	0005c683          	lbu	a3,0(a1)
    2258:	02068863          	beqz	a3,2288 <neorv32_uart_puts+0x34>
    225c:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2260:	00d00813          	li	a6,13
    if (c == '\n') {
    2264:	00a00593          	li	a1,10
    2268:	02b68263          	beq	a3,a1,228c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    226c:	00052783          	lw	a5,0(a0)
    2270:	00c79713          	slli	a4,a5,0xc
    2274:	fe075ce3          	bgez	a4,226c <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2278:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    227c:	00064683          	lbu	a3,0(a2)
    2280:	00160613          	addi	a2,a2,1
    2284:	fe0692e3          	bnez	a3,2268 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    2288:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    228c:	00052783          	lw	a5,0(a0)
    2290:	00c79713          	slli	a4,a5,0xc
    2294:	fe075ce3          	bgez	a4,228c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2298:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    229c:	fd1ff06f          	j	226c <neorv32_uart_puts+0x18>

000022a0 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    22a0:	fa010113          	addi	sp,sp,-96
    22a4:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    22a8:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    22ac:	00012e23          	sw	zero,28(sp)
    22b0:	02012023          	sw	zero,32(sp)
    22b4:	02012223          	sw	zero,36(sp)
    22b8:	02012423          	sw	zero,40(sp)
    22bc:	02012623          	sw	zero,44(sp)
    22c0:	02012823          	sw	zero,48(sp)
    22c4:	02012a23          	sw	zero,52(sp)
    22c8:	02012c23          	sw	zero,56(sp)
    22cc:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    22d0:	0a070e63          	beqz	a4,238c <neorv32_uart_vprintf+0xec>
    22d4:	05212823          	sw	s2,80(sp)
    22d8:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    22dc:	00003937          	lui	s2,0x3
      switch (c) {
    22e0:	000039b7          	lui	s3,0x3
    22e4:	04812c23          	sw	s0,88(sp)
    22e8:	04912a23          	sw	s1,84(sp)
    22ec:	05412423          	sw	s4,72(sp)
    22f0:	00060813          	mv	a6,a2
    22f4:	05512223          	sw	s5,68(sp)
    22f8:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    22fc:	d3590913          	addi	s2,s2,-715 # 2d35 <_ctype_+0x1>
      switch (c) {
    2300:	cdc98993          	addi	s3,s3,-804 # 2cdc <vww_weights+0x124>
  while ((c = *format++)) {
    2304:	00158613          	addi	a2,a1,1
    if (c == '%') {
    2308:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    230c:	00a00a13          	li	s4,10
    if (c == '%') {
    2310:	0c971063          	bne	a4,s1,23d0 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    2314:	0015c783          	lbu	a5,1(a1)
    2318:	00100693          	li	a3,1
    231c:	00258a93          	addi	s5,a1,2
    2320:	01278733          	add	a4,a5,s2
    2324:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    2328:	00377713          	andi	a4,a4,3
    232c:	0cd70063          	beq	a4,a3,23ec <neorv32_uart_vprintf+0x14c>
      switch (c) {
    2330:	02978063          	beq	a5,s1,2350 <neorv32_uart_vprintf+0xb0>
    2334:	f9d78713          	addi	a4,a5,-99
    2338:	01500693          	li	a3,21
    233c:	04e6ee63          	bltu	a3,a4,2398 <neorv32_uart_vprintf+0xf8>
    2340:	00271713          	slli	a4,a4,0x2
    2344:	01370733          	add	a4,a4,s3
    2348:	00072703          	lw	a4,0(a4)
    234c:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2350:	00042783          	lw	a5,0(s0)
    2354:	00c79713          	slli	a4,a5,0xc
    2358:	fe075ce3          	bgez	a4,2350 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    235c:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    2360:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2364:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    2368:	0005c703          	lbu	a4,0(a1)
    236c:	00158613          	addi	a2,a1,1
    2370:	fa0710e3          	bnez	a4,2310 <neorv32_uart_vprintf+0x70>
    2374:	05812403          	lw	s0,88(sp)
    2378:	05412483          	lw	s1,84(sp)
    237c:	05012903          	lw	s2,80(sp)
    2380:	04c12983          	lw	s3,76(sp)
    2384:	04812a03          	lw	s4,72(sp)
    2388:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    238c:	05c12083          	lw	ra,92(sp)
    2390:	06010113          	addi	sp,sp,96
    2394:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2398:	00042703          	lw	a4,0(s0)
    239c:	00c71693          	slli	a3,a4,0xc
    23a0:	fe06dce3          	bgez	a3,2398 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23a4:	02500713          	li	a4,37
    23a8:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23ac:	00042703          	lw	a4,0(s0)
    23b0:	00c71693          	slli	a3,a4,0xc
    23b4:	fe06dce3          	bgez	a3,23ac <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23b8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    23bc:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    23c0:	0005c703          	lbu	a4,0(a1)
    23c4:	00158613          	addi	a2,a1,1
    23c8:	fa0706e3          	beqz	a4,2374 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    23cc:	f49704e3          	beq	a4,s1,2314 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    23d0:	25470263          	beq	a4,s4,2614 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    23d4:	00042783          	lw	a5,0(s0)
    23d8:	00c79693          	slli	a3,a5,0xc
    23dc:	fe06dce3          	bgez	a3,23d4 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    23e0:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    23e4:	00060593          	mv	a1,a2
    23e8:	fd9ff06f          	j	23c0 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    23ec:	02078793          	addi	a5,a5,32
      switch (c) {
    23f0:	0ff7f793          	zext.b	a5,a5
    23f4:	f3dff06f          	j	2330 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    23f8:	00082583          	lw	a1,0(a6)
    23fc:	00480893          	addi	a7,a6,4
    2400:	01000613          	li	a2,16
    2404:	01c10513          	addi	a0,sp,28
    2408:	01112623          	sw	a7,12(sp)
    240c:	b4cff0ef          	jal	1758 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    2410:	01c10513          	addi	a0,sp,28
    2414:	270000ef          	jal	2684 <strlen>
          while (i--) { // add leading zeros
    2418:	00800793          	li	a5,8
    241c:	00c12883          	lw	a7,12(sp)
    2420:	02f50663          	beq	a0,a5,244c <neorv32_uart_vprintf+0x1ac>
    2424:	00700693          	li	a3,7
    2428:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    242c:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    2430:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2434:	00042783          	lw	a5,0(s0)
    2438:	00c79713          	slli	a4,a5,0xc
    243c:	fe075ce3          	bgez	a4,2434 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2440:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    2444:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    2448:	fec696e3          	bne	a3,a2,2434 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    244c:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2450:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    2454:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    2458:	f60684e3          	beqz	a3,23c0 <neorv32_uart_vprintf+0x120>
    245c:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    2460:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2464:	00d00513          	li	a0,13
    if (c == '\n') {
    2468:	02b68663          	beq	a3,a1,2494 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    246c:	00042783          	lw	a5,0(s0)
    2470:	00c79713          	slli	a4,a5,0xc
    2474:	fe075ce3          	bgez	a4,246c <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    2478:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    247c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2480:	fff64683          	lbu	a3,-1(a2)
    2484:	fe0692e3          	bnez	a3,2468 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    2488:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    248c:	000a8593          	mv	a1,s5
    2490:	f31ff06f          	j	23c0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2494:	00042783          	lw	a5,0(s0)
    2498:	00c79713          	slli	a4,a5,0xc
    249c:	fe075ce3          	bgez	a4,2494 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24a0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24a4:	fc9ff06f          	j	246c <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    24a8:	00082583          	lw	a1,0(a6)
    24ac:	00480893          	addi	a7,a6,4
          if (n < 0) {
    24b0:	1605ce63          	bltz	a1,262c <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    24b4:	00a00613          	li	a2,10
    24b8:	01c10513          	addi	a0,sp,28
    24bc:	01112623          	sw	a7,12(sp)
    24c0:	a98ff0ef          	jal	1758 <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    24c4:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    24c8:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    24cc:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    24d0:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    24d4:	ee0686e3          	beqz	a3,23c0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    24d8:	00a00593          	li	a1,10
  while ((c = *s++)) {
    24dc:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24e0:	00d00513          	li	a0,13
    if (c == '\n') {
    24e4:	02b68263          	beq	a3,a1,2508 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    24e8:	00042783          	lw	a5,0(s0)
    24ec:	00c79713          	slli	a4,a5,0xc
    24f0:	fe075ce3          	bgez	a4,24e8 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    24f4:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    24f8:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    24fc:	fff64683          	lbu	a3,-1(a2)
    2500:	f80684e3          	beqz	a3,2488 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2504:	feb692e3          	bne	a3,a1,24e8 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2508:	00042783          	lw	a5,0(s0)
    250c:	00c79713          	slli	a4,a5,0xc
    2510:	fe075ce3          	bgez	a4,2508 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2514:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2518:	fd1ff06f          	j	24e8 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    251c:	00082683          	lw	a3,0(a6)
    2520:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2524:	00042783          	lw	a5,0(s0)
    2528:	00c79713          	slli	a4,a5,0xc
    252c:	fe075ce3          	bgez	a4,2524 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2530:	0ff6f793          	zext.b	a5,a3
    2534:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    2538:	000a8593          	mv	a1,s5
          break;
    253c:	e85ff06f          	j	23c0 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2540:	00082583          	lw	a1,0(a6)
    2544:	00480893          	addi	a7,a6,4
    2548:	00a00613          	li	a2,10
    254c:	01c10513          	addi	a0,sp,28
    2550:	01112623          	sw	a7,12(sp)
    2554:	a04ff0ef          	jal	1758 <neorv32_aux_itoa>
    2558:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    255c:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    2560:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    2564:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    2568:	e4068ce3          	beqz	a3,23c0 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    256c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    2570:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2574:	00d00513          	li	a0,13
    if (c == '\n') {
    2578:	02b68263          	beq	a3,a1,259c <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    257c:	00042783          	lw	a5,0(s0)
    2580:	00c79713          	slli	a4,a5,0xc
    2584:	fe075ce3          	bgez	a4,257c <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    2588:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    258c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    2590:	fff64683          	lbu	a3,-1(a2)
    2594:	ee068ae3          	beqz	a3,2488 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    2598:	feb692e3          	bne	a3,a1,257c <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    259c:	00042783          	lw	a5,0(s0)
    25a0:	00c79713          	slli	a4,a5,0xc
    25a4:	fe075ce3          	bgez	a4,259c <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25a8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25ac:	fd1ff06f          	j	257c <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    25b0:	00082783          	lw	a5,0(a6)
    25b4:	00480513          	addi	a0,a6,4
    25b8:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    25bc:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    25c0:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    25c4:	de068ee3          	beqz	a3,23c0 <neorv32_uart_vprintf+0x120>
    25c8:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    25cc:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25d0:	00d00813          	li	a6,13
    if (c == '\n') {
    25d4:	02b68663          	beq	a3,a1,2600 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    25d8:	00042783          	lw	a5,0(s0)
    25dc:	00c79713          	slli	a4,a5,0xc
    25e0:	fe075ce3          	bgez	a4,25d8 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    25e4:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    25e8:	00064683          	lbu	a3,0(a2)
    25ec:	00160613          	addi	a2,a2,1
    25f0:	fe0692e3          	bnez	a3,25d4 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    25f4:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    25f8:	000a8593          	mv	a1,s5
    25fc:	dc5ff06f          	j	23c0 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2600:	00042783          	lw	a5,0(s0)
    2604:	00c79713          	slli	a4,a5,0xc
    2608:	fe075ce3          	bgez	a4,2600 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    260c:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2610:	fc9ff06f          	j	25d8 <neorv32_uart_vprintf+0x338>
    2614:	00042783          	lw	a5,0(s0)
    2618:	00c79693          	slli	a3,a5,0xc
    261c:	fe06dce3          	bgez	a3,2614 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    2620:	00d00793          	li	a5,13
    2624:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2628:	dadff06f          	j	23d4 <neorv32_uart_vprintf+0x134>
            n = -n;
    262c:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    2630:	00042783          	lw	a5,0(s0)
    2634:	00c79713          	slli	a4,a5,0xc
    2638:	fe075ce3          	bgez	a4,2630 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    263c:	02d00793          	li	a5,45
    2640:	00f42223          	sw	a5,4(s0)
    2644:	e71ff06f          	j	24b4 <neorv32_uart_vprintf+0x214>

00002648 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2648:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    264c:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2650:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2654:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    2658:	00112e23          	sw	ra,28(sp)
    265c:	02d12623          	sw	a3,44(sp)
    2660:	02e12823          	sw	a4,48(sp)
    2664:	02f12a23          	sw	a5,52(sp)
    2668:	03012c23          	sw	a6,56(sp)
    266c:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    2670:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    2674:	c2dff0ef          	jal	22a0 <neorv32_uart_vprintf>
  va_end(args);
}
    2678:	01c12083          	lw	ra,28(sp)
    267c:	04010113          	addi	sp,sp,64
    2680:	00008067          	ret

00002684 <strlen>:
    2684:	00357793          	andi	a5,a0,3
    2688:	00050713          	mv	a4,a0
    268c:	04079c63          	bnez	a5,26e4 <strlen+0x60>
    2690:	7f7f86b7          	lui	a3,0x7f7f8
    2694:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    2698:	fff00593          	li	a1,-1
    269c:	00072603          	lw	a2,0(a4)
    26a0:	00470713          	addi	a4,a4,4
    26a4:	00d677b3          	and	a5,a2,a3
    26a8:	00d787b3          	add	a5,a5,a3
    26ac:	00c7e7b3          	or	a5,a5,a2
    26b0:	00d7e7b3          	or	a5,a5,a3
    26b4:	feb784e3          	beq	a5,a1,269c <strlen+0x18>
    26b8:	ffc74683          	lbu	a3,-4(a4)
    26bc:	40a707b3          	sub	a5,a4,a0
    26c0:	04068463          	beqz	a3,2708 <strlen+0x84>
    26c4:	ffd74683          	lbu	a3,-3(a4)
    26c8:	02068c63          	beqz	a3,2700 <strlen+0x7c>
    26cc:	ffe74503          	lbu	a0,-2(a4)
    26d0:	00a03533          	snez	a0,a0
    26d4:	00f50533          	add	a0,a0,a5
    26d8:	ffe50513          	addi	a0,a0,-2
    26dc:	00008067          	ret
    26e0:	fa0688e3          	beqz	a3,2690 <strlen+0xc>
    26e4:	00074783          	lbu	a5,0(a4)
    26e8:	00170713          	addi	a4,a4,1
    26ec:	00377693          	andi	a3,a4,3
    26f0:	fe0798e3          	bnez	a5,26e0 <strlen+0x5c>
    26f4:	40a70733          	sub	a4,a4,a0
    26f8:	fff70513          	addi	a0,a4,-1
    26fc:	00008067          	ret
    2700:	ffd78513          	addi	a0,a5,-3
    2704:	00008067          	ret
    2708:	ffc78513          	addi	a0,a5,-4
    270c:	00008067          	ret
