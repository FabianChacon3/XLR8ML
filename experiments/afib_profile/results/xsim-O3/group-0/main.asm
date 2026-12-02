
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <conv1d_mac.constprop.0+0x164>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00005397          	auipc	t2,0x5
      38:	3f038393          	addi	t2,t2,1008 # 5424 <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <q_shift>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <q_shift>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <q_shift>
      54:	80008597          	auipc	a1,0x80008
      58:	18858593          	addi	a1,a1,392 # 800081dc <__crt0_bss_end>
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
      e0:	00872103          	lw	sp,8(a4) # fff44008 <__crt0_stack_top+0x7ff34008>
      e4:	00c72603          	lw	a2,12(a4)
      e8:	fff40737          	lui	a4,0xfff40
      ec:	00072223          	sw	zero,4(a4) # fff40004 <__crt0_stack_top+0x7ff30004>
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
     120:	00005417          	auipc	s0,0x5
     124:	ce840413          	addi	s0,s0,-792 # 4e08 <__fini_array_end>
  la    x9, __init_array_end
     128:	00005497          	auipc	s1,0x5
     12c:	ce048493          	addi	s1,s1,-800 # 4e08 <__fini_array_end>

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
     144:	00003617          	auipc	a2,0x3
     148:	d2860613          	addi	a2,a2,-728 # 2e6c <main>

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
     180:	00005417          	auipc	s0,0x5
     184:	c8840413          	addi	s0,s0,-888 # 4e08 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00005497          	auipc	s1,0x5
     18c:	c8048493          	addi	s1,s1,-896 # 4e08 <__fini_array_end>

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

000001c0 <residual_add_i8.constprop.0>:
}

static __attribute__((noinline)) void residual_add_i8(
    const int8_t *a, const int8_t *b, int8_t *out, uint32_t count,
    int32_t mult_a, int32_t mult_b) {
    for (uint32_t i = 0; i < count; ++i) {
     1c0:	0c050c63          	beqz	a0,298 <residual_add_i8.constprop.0+0xd8>
     1c4:	800075b7          	lui	a1,0x80007
     1c8:	0d858593          	addi	a1,a1,216 # 800070d8 <buf_a>
     1cc:	80006837          	lui	a6,0x80006
     1d0:	800058b7          	lui	a7,0x80005
        const int64_t prod = ((int64_t)a[i] << 16) * mult_a + ((int64_t)b[i] << 16) * mult_b;
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     1d4:	00008eb7          	lui	t4,0x8
     1d8:	00a58533          	add	a0,a1,a0
     1dc:	0d480813          	addi	a6,a6,212 # 800060d4 <buf_b>
     1e0:	0d088893          	addi	a7,a7,208 # 800050d0 <buf_out>
     1e4:	001e8e93          	addi	t4,t4,1 # 8001 <__neorv32_rom_size+0x1>
        const int64_t prod = ((int64_t)a[i] << 16) * mult_a + ((int64_t)b[i] << 16) * mult_b;
     1e8:	3b000e37          	lui	t3,0x3b000
     1ec:	45000337          	lui	t1,0x45000
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     1f0:	07f00f13          	li	t5,127
     1f4:	0200006f          	j	214 <residual_add_i8.constprop.0+0x54>
    for (uint32_t i = 0; i < count; ++i) {
     1f8:	00158593          	addi	a1,a1,1
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     1fc:	00df5463          	bge	t5,a3,204 <residual_add_i8.constprop.0+0x44>
     200:	07f00693          	li	a3,127
     204:	00d88023          	sb	a3,0(a7)
    for (uint32_t i = 0; i < count; ++i) {
     208:	08b50863          	beq	a0,a1,298 <residual_add_i8.constprop.0+0xd8>
     20c:	00188893          	addi	a7,a7,1
     210:	00180813          	addi	a6,a6,1
        const int64_t prod = ((int64_t)a[i] << 16) * mult_a + ((int64_t)b[i] << 16) * mult_b;
     214:	00080603          	lb	a2,0(a6)
     218:	00058683          	lb	a3,0(a1)
     21c:	41f65793          	srai	a5,a2,0x1f
     220:	41f6d713          	srai	a4,a3,0x1f
     224:	01065293          	srli	t0,a2,0x10
     228:	0106df93          	srli	t6,a3,0x10
     22c:	01079793          	slli	a5,a5,0x10
     230:	01071713          	slli	a4,a4,0x10
     234:	00f287b3          	add	a5,t0,a5
     238:	01061613          	slli	a2,a2,0x10
     23c:	00ef8733          	add	a4,t6,a4
     240:	01069693          	slli	a3,a3,0x10
     244:	03c63633          	mulhu	a2,a2,t3
     248:	0266b6b3          	mulhu	a3,a3,t1
     24c:	03c787b3          	mul	a5,a5,t3
     250:	02670733          	mul	a4,a4,t1
     254:	00c787b3          	add	a5,a5,a2
     258:	00d70733          	add	a4,a4,a3
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     25c:	00e787b3          	add	a5,a5,a4
     260:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     264:	01079713          	slli	a4,a5,0x10
     268:	01075713          	srli	a4,a4,0x10
     26c:	00f7d693          	srli	a3,a5,0xf
     270:	01d73733          	sltu	a4,a4,t4
     274:	4107d613          	srai	a2,a5,0x10
     278:	0016f693          	andi	a3,a3,1
     27c:	00173713          	seqz	a4,a4
     280:	00c70733          	add	a4,a4,a2
     284:	00c686b3          	add	a3,a3,a2
     288:	f607d8e3          	bgez	a5,1f8 <residual_add_i8.constprop.0+0x38>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     28c:	00e88023          	sb	a4,0(a7)
    for (uint32_t i = 0; i < count; ++i) {
     290:	00158593          	addi	a1,a1,1
     294:	f6a59ce3          	bne	a1,a0,20c <residual_add_i8.constprop.0+0x4c>
    }
}
     298:	00008067          	ret

0000029c <maxpool1d.constprop.0>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     29c:	30050e63          	beqz	a0,5b8 <maxpool1d.constprop.0+0x31c>
     2a0:	800077b7          	lui	a5,0x80007
     2a4:	80005737          	lui	a4,0x80005
     2a8:	0d878793          	addi	a5,a5,216 # 800070d8 <buf_a>
     2ac:	0d470713          	addi	a4,a4,212 # 800050d4 <buf_out+0x4>
     2b0:	00361e93          	slli	t4,a2,0x3
     2b4:	00100893          	li	a7,1
     2b8:	00000813          	li	a6,0
            if (has_next) {
     2bc:	08000e13          	li	t3,128
        for (uint32_t c = c_in; c < c_out; ++c)
     2c0:	00800313          	li	t1,8
     2c4:	1480006f          	j	40c <maxpool1d.constprop.0+0x170>
                if (v1 > v) v = v1;
     2c8:	0087c683          	lbu	a3,8(a5)
     2cc:	01869f93          	slli	t6,a3,0x18
     2d0:	418fdf93          	srai	t6,t6,0x18
     2d4:	01efd463          	bge	t6,t5,2dc <maxpool1d.constprop.0+0x40>
     2d8:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     2dc:	fed70e23          	sb	a3,-4(a4)
                if (v1 > v) v = v1;
     2e0:	0017cf03          	lbu	t5,1(a5)
     2e4:	0097c683          	lbu	a3,9(a5)
     2e8:	018f1f93          	slli	t6,t5,0x18
     2ec:	01869293          	slli	t0,a3,0x18
     2f0:	418fdf93          	srai	t6,t6,0x18
     2f4:	4182d293          	srai	t0,t0,0x18
     2f8:	01f2d463          	bge	t0,t6,300 <maxpool1d.constprop.0+0x64>
     2fc:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     300:	fed70ea3          	sb	a3,-3(a4)
                if (v1 > v) v = v1;
     304:	0027cf03          	lbu	t5,2(a5)
     308:	00a7c683          	lbu	a3,10(a5)
     30c:	018f1f93          	slli	t6,t5,0x18
     310:	01869293          	slli	t0,a3,0x18
     314:	418fdf93          	srai	t6,t6,0x18
     318:	4182d293          	srai	t0,t0,0x18
     31c:	01f2d463          	bge	t0,t6,324 <maxpool1d.constprop.0+0x88>
     320:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     324:	fed70f23          	sb	a3,-2(a4)
                if (v1 > v) v = v1;
     328:	0037cf03          	lbu	t5,3(a5)
     32c:	00b7c683          	lbu	a3,11(a5)
     330:	018f1f93          	slli	t6,t5,0x18
     334:	01869293          	slli	t0,a3,0x18
     338:	418fdf93          	srai	t6,t6,0x18
     33c:	4182d293          	srai	t0,t0,0x18
     340:	01f2d463          	bge	t0,t6,348 <maxpool1d.constprop.0+0xac>
     344:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     348:	fed70fa3          	sb	a3,-1(a4)
                if (v1 > v) v = v1;
     34c:	0047cf03          	lbu	t5,4(a5)
     350:	00c7c683          	lbu	a3,12(a5)
     354:	018f1f93          	slli	t6,t5,0x18
     358:	01869293          	slli	t0,a3,0x18
     35c:	418fdf93          	srai	t6,t6,0x18
     360:	4182d293          	srai	t0,t0,0x18
     364:	01f2d463          	bge	t0,t6,36c <maxpool1d.constprop.0+0xd0>
     368:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     36c:	00d70023          	sb	a3,0(a4)
                if (v1 > v) v = v1;
     370:	00d7cf03          	lbu	t5,13(a5)
     374:	0057c683          	lbu	a3,5(a5)
     378:	018f1f93          	slli	t6,t5,0x18
     37c:	01869293          	slli	t0,a3,0x18
     380:	418fdf93          	srai	t6,t6,0x18
     384:	4182d293          	srai	t0,t0,0x18
     388:	01f2d463          	bge	t0,t6,390 <maxpool1d.constprop.0+0xf4>
     38c:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     390:	00d700a3          	sb	a3,1(a4)
                if (v1 > v) v = v1;
     394:	00e7cf03          	lbu	t5,14(a5)
     398:	0067c683          	lbu	a3,6(a5)
     39c:	018f1f93          	slli	t6,t5,0x18
     3a0:	01869293          	slli	t0,a3,0x18
     3a4:	418fdf93          	srai	t6,t6,0x18
     3a8:	4182d293          	srai	t0,t0,0x18
     3ac:	01f2d463          	bge	t0,t6,3b4 <maxpool1d.constprop.0+0x118>
     3b0:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     3b4:	00d70123          	sb	a3,2(a4)
                if (v1 > v) v = v1;
     3b8:	00f7cf03          	lbu	t5,15(a5)
     3bc:	0077c683          	lbu	a3,7(a5)
     3c0:	018f1f93          	slli	t6,t5,0x18
     3c4:	01869293          	slli	t0,a3,0x18
     3c8:	418fdf93          	srai	t6,t6,0x18
     3cc:	4182d293          	srai	t0,t0,0x18
     3d0:	01f2d463          	bge	t0,t6,3d8 <maxpool1d.constprop.0+0x13c>
     3d4:	000f0693          	mv	a3,t5
     3d8:	01869693          	slli	a3,a3,0x18
     3dc:	4186d693          	srai	a3,a3,0x18
            out[pos * c_out + c] = v;
     3e0:	00d701a3          	sb	a3,3(a4)
        for (uint32_t c = c_in; c < c_out; ++c)
     3e4:	00b37a63          	bgeu	t1,a1,3f8 <maxpool1d.constprop.0+0x15c>
            out[pos * c_out + c] = 0;
     3e8:	00071223          	sh	zero,4(a4)
     3ec:	00071323          	sh	zero,6(a4)
     3f0:	00071423          	sh	zero,8(a4)
     3f4:	00071523          	sh	zero,10(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     3f8:	00180813          	addi	a6,a6,1
     3fc:	01d787b3          	add	a5,a5,t4
     400:	00c888b3          	add	a7,a7,a2
     404:	00b70733          	add	a4,a4,a1
     408:	1aa80a63          	beq	a6,a0,5bc <maxpool1d.constprop.0+0x320>
            int8_t v = in[i0 * c_in + c];
     40c:	00078f03          	lb	t5,0(a5)
            if (has_next) {
     410:	eb1e7ce3          	bgeu	t3,a7,2c8 <maxpool1d.constprop.0+0x2c>
static __attribute__((noinline)) void maxpool1d(
     414:	ff010113          	addi	sp,sp,-16
     418:	00812623          	sw	s0,12(sp)
     41c:	00912423          	sw	s1,8(sp)
            int8_t v = in[i0 * c_in + c];
     420:	00778683          	lb	a3,7(a5)
     424:	00678483          	lb	s1,6(a5)
     428:	00278383          	lb	t2,2(a5)
     42c:	00178403          	lb	s0,1(a5)
     430:	0047df83          	lhu	t6,4(a5)
     434:	00378283          	lb	t0,3(a5)
            out[pos * c_out + c] = v;
     438:	00d701a3          	sb	a3,3(a4)
     43c:	00970123          	sb	s1,2(a4)
     440:	fe870ea3          	sb	s0,-3(a4)
     444:	fe770f23          	sb	t2,-2(a4)
     448:	fe570fa3          	sb	t0,-1(a4)
     44c:	01f71023          	sh	t6,0(a4)
     450:	ffe70e23          	sb	t5,-4(a4)
        for (uint32_t c = c_in; c < c_out; ++c)
     454:	00b37a63          	bgeu	t1,a1,468 <maxpool1d.constprop.0+0x1cc>
            out[pos * c_out + c] = 0;
     458:	00071223          	sh	zero,4(a4)
     45c:	00071323          	sh	zero,6(a4)
     460:	00071423          	sh	zero,8(a4)
     464:	00071523          	sh	zero,10(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     468:	00180813          	addi	a6,a6,1
     46c:	01d787b3          	add	a5,a5,t4
     470:	00c888b3          	add	a7,a7,a2
     474:	00b70733          	add	a4,a4,a1
     478:	12a80863          	beq	a6,a0,5a8 <maxpool1d.constprop.0+0x30c>
            int8_t v = in[i0 * c_in + c];
     47c:	00078f03          	lb	t5,0(a5)
            if (has_next) {
     480:	fb1e60e3          	bltu	t3,a7,420 <maxpool1d.constprop.0+0x184>
                if (v1 > v) v = v1;
     484:	0087c683          	lbu	a3,8(a5)
     488:	01869f93          	slli	t6,a3,0x18
     48c:	418fdf93          	srai	t6,t6,0x18
     490:	01efd463          	bge	t6,t5,498 <maxpool1d.constprop.0+0x1fc>
     494:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     498:	fed70e23          	sb	a3,-4(a4)
                if (v1 > v) v = v1;
     49c:	0017cf03          	lbu	t5,1(a5)
     4a0:	0097c683          	lbu	a3,9(a5)
     4a4:	018f1f93          	slli	t6,t5,0x18
     4a8:	01869293          	slli	t0,a3,0x18
     4ac:	418fdf93          	srai	t6,t6,0x18
     4b0:	4182d293          	srai	t0,t0,0x18
     4b4:	01f2d463          	bge	t0,t6,4bc <maxpool1d.constprop.0+0x220>
     4b8:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     4bc:	fed70ea3          	sb	a3,-3(a4)
                if (v1 > v) v = v1;
     4c0:	0027cf03          	lbu	t5,2(a5)
     4c4:	00a7c683          	lbu	a3,10(a5)
     4c8:	018f1f93          	slli	t6,t5,0x18
     4cc:	01869293          	slli	t0,a3,0x18
     4d0:	418fdf93          	srai	t6,t6,0x18
     4d4:	4182d293          	srai	t0,t0,0x18
     4d8:	01f2d463          	bge	t0,t6,4e0 <maxpool1d.constprop.0+0x244>
     4dc:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     4e0:	fed70f23          	sb	a3,-2(a4)
                if (v1 > v) v = v1;
     4e4:	0037cf03          	lbu	t5,3(a5)
     4e8:	00b7c683          	lbu	a3,11(a5)
     4ec:	018f1f93          	slli	t6,t5,0x18
     4f0:	01869293          	slli	t0,a3,0x18
     4f4:	418fdf93          	srai	t6,t6,0x18
     4f8:	4182d293          	srai	t0,t0,0x18
     4fc:	01f2d463          	bge	t0,t6,504 <maxpool1d.constprop.0+0x268>
     500:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     504:	fed70fa3          	sb	a3,-1(a4)
                if (v1 > v) v = v1;
     508:	0047cf03          	lbu	t5,4(a5)
     50c:	00c7c683          	lbu	a3,12(a5)
     510:	018f1f93          	slli	t6,t5,0x18
     514:	01869293          	slli	t0,a3,0x18
     518:	418fdf93          	srai	t6,t6,0x18
     51c:	4182d293          	srai	t0,t0,0x18
     520:	01f2d463          	bge	t0,t6,528 <maxpool1d.constprop.0+0x28c>
     524:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     528:	00d70023          	sb	a3,0(a4)
                if (v1 > v) v = v1;
     52c:	00d7cf03          	lbu	t5,13(a5)
     530:	0057c683          	lbu	a3,5(a5)
     534:	018f1f93          	slli	t6,t5,0x18
     538:	01869293          	slli	t0,a3,0x18
     53c:	418fdf93          	srai	t6,t6,0x18
     540:	4182d293          	srai	t0,t0,0x18
     544:	01f2d463          	bge	t0,t6,54c <maxpool1d.constprop.0+0x2b0>
     548:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     54c:	00d700a3          	sb	a3,1(a4)
                if (v1 > v) v = v1;
     550:	00e7cf03          	lbu	t5,14(a5)
     554:	0067c683          	lbu	a3,6(a5)
     558:	018f1f93          	slli	t6,t5,0x18
     55c:	01869293          	slli	t0,a3,0x18
     560:	418fdf93          	srai	t6,t6,0x18
     564:	4182d293          	srai	t0,t0,0x18
     568:	01f2d463          	bge	t0,t6,570 <maxpool1d.constprop.0+0x2d4>
     56c:	000f0693          	mv	a3,t5
            out[pos * c_out + c] = v;
     570:	00d70123          	sb	a3,2(a4)
                if (v1 > v) v = v1;
     574:	00f7cf03          	lbu	t5,15(a5)
     578:	0077c683          	lbu	a3,7(a5)
     57c:	018f1f93          	slli	t6,t5,0x18
     580:	01869293          	slli	t0,a3,0x18
     584:	418fdf93          	srai	t6,t6,0x18
     588:	4182d293          	srai	t0,t0,0x18
     58c:	01f2d463          	bge	t0,t6,594 <maxpool1d.constprop.0+0x2f8>
     590:	000f0693          	mv	a3,t5
     594:	01869693          	slli	a3,a3,0x18
     598:	4186d693          	srai	a3,a3,0x18
            out[pos * c_out + c] = v;
     59c:	00d701a3          	sb	a3,3(a4)
        for (uint32_t c = c_in; c < c_out; ++c)
     5a0:	eab36ce3          	bltu	t1,a1,458 <maxpool1d.constprop.0+0x1bc>
     5a4:	ec5ff06f          	j	468 <maxpool1d.constprop.0+0x1cc>
}
     5a8:	00c12403          	lw	s0,12(sp)
     5ac:	00812483          	lw	s1,8(sp)
     5b0:	01010113          	addi	sp,sp,16
     5b4:	00008067          	ret
     5b8:	00008067          	ret
     5bc:	00008067          	ret

000005c0 <bench_max.constprop.2>:
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
        id, len_in, len_out, ch, ch, stride, t1 - t0, fnv1a(buf_out, len_out * ch));
}

static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     5c0:	08060713          	addi	a4,a2,128
     5c4:	02c75733          	divu	a4,a4,a2
    uint32_t state = UINT32_C(0x72000000) + id;
     5c8:	800076b7          	lui	a3,0x80007
static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
     5cc:	fd010113          	addi	sp,sp,-48
     5d0:	0d868693          	addi	a3,a3,216 # 800070d8 <buf_a>
    uint32_t state = UINT32_C(0x72000000) + id;
     5d4:	720007b7          	lui	a5,0x72000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5d8:	00196e37          	lui	t3,0x196
     5dc:	3c6ef337          	lui	t1,0x3c6ef
static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
     5e0:	02812423          	sw	s0,40(sp)
     5e4:	02112623          	sw	ra,44(sp)
     5e8:	02912223          	sw	s1,36(sp)
     5ec:	00050413          	mv	s0,a0
     5f0:	40868813          	addi	a6,a3,1032
    uint32_t state = UINT32_C(0x72000000) + id;
     5f4:	00f507b3          	add	a5,a0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     5f8:	60de0e13          	addi	t3,t3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     5fc:	35f30313          	addi	t1,t1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     600:	03c787b3          	mul	a5,a5,t3
    for (uint32_t i = 0; i < count; ++i)
     604:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     608:	006787b3          	add	a5,a5,t1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     60c:	0187d513          	srli	a0,a5,0x18
     610:	f8050513          	addi	a0,a0,-128
        dst[i] = lcg_i8(state);
     614:	fea68fa3          	sb	a0,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
     618:	fed814e3          	bne	a6,a3,600 <bench_max.constprop.2+0x40>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     61c:	b00024f3          	csrr	s1,mcycle
    fill_i8(buf_a, len_in * c_in, &state);
    const uint32_t t0 = cycle();
    maxpool1d(buf_a, buf_out, len_in, len_out, c_in, c_out, stride);
     620:	00070513          	mv	a0,a4
     624:	00c12e23          	sw	a2,28(sp)
     628:	00b12c23          	sw	a1,24(sp)
     62c:	00e12a23          	sw	a4,20(sp)
     630:	c6dff0ef          	jal	29c <maxpool1d.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     634:	b0002873          	csrr	a6,mcycle
    const uint32_t t1 = cycle();
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     638:	01412703          	lw	a4,20(sp)
     63c:	01812583          	lw	a1,24(sp)
     640:	800056b7          	lui	a3,0x80005
     644:	01c12603          	lw	a2,28(sp)
     648:	02b70333          	mul	t1,a4,a1
     64c:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
     650:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     654:	01000e37          	lui	t3,0x1000
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     658:	40980833          	sub	a6,a6,s1
    uint32_t hash = UINT32_C(2166136261);
     65c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     660:	193e0e13          	addi	t3,t3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     664:	00d30333          	add	t1,t1,a3
     668:	0006c503          	lbu	a0,0(a3)
    for (uint32_t i = 0; i < count; ++i)
     66c:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     670:	00f547b3          	xor	a5,a0,a5
     674:	03c787b3          	mul	a5,a5,t3
    for (uint32_t i = 0; i < count; ++i)
     678:	fed318e3          	bne	t1,a3,668 <bench_max.constprop.2+0xa8>
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     67c:	00f12223          	sw	a5,4(sp)
     680:	000057b7          	lui	a5,0x5
     684:	01012023          	sw	a6,0(sp)
     688:	00060893          	mv	a7,a2
     68c:	00058813          	mv	a6,a1
     690:	00040613          	mv	a2,s0
     694:	e0878593          	addi	a1,a5,-504 # 4e08 <__fini_array_end>
     698:	08100693          	li	a3,129
     69c:	00800793          	li	a5,8
     6a0:	fff50537          	lui	a0,0xfff50
     6a4:	69c040ef          	jal	4d40 <neorv32_uart_printf>
        id, len_in, len_out, c_in, c_out, stride, t1 - t0, fnv1a(buf_out, len_out * c_out));
}
     6a8:	02c12083          	lw	ra,44(sp)
     6ac:	02812403          	lw	s0,40(sp)
     6b0:	02412483          	lw	s1,36(sp)
     6b4:	03010113          	addi	sp,sp,48
     6b8:	00008067          	ret

000006bc <maxpool1d.constprop.1>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     6bc:	14050c63          	beqz	a0,814 <maxpool1d.constprop.1+0x158>
static __attribute__((noinline)) void maxpool1d(
     6c0:	ff010113          	addi	sp,sp,-16
     6c4:	80007737          	lui	a4,0x80007
     6c8:	800057b7          	lui	a5,0x80005
     6cc:	00812623          	sw	s0,12(sp)
     6d0:	00912423          	sw	s1,8(sp)
     6d4:	0d870713          	addi	a4,a4,216 # 800070d8 <buf_a>
     6d8:	0d478793          	addi	a5,a5,212 # 800050d4 <buf_out+0x4>
     6dc:	00261f93          	slli	t6,a2,0x2
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     6e0:	00100313          	li	t1,1
     6e4:	00000893          	li	a7,0
            if (has_next) {
     6e8:	10000f13          	li	t5,256
        for (uint32_t c = c_in; c < c_out; ++c)
     6ec:	00400e13          	li	t3,4
            out[pos * c_out + c] = 0;
     6f0:	ffc58e93          	addi	t4,a1,-4
     6f4:	00800393          	li	t2,8
     6f8:	00200293          	li	t0,2
            int8_t v = in[i0 * c_in + c];
     6fc:	00070803          	lb	a6,0(a4)
            if (has_next) {
     700:	086f7463          	bgeu	t5,t1,788 <maxpool1d.constprop.1+0xcc>
            int8_t v = in[i0 * c_in + c];
     704:	00170483          	lb	s1,1(a4)
     708:	00270403          	lb	s0,2(a4)
     70c:	00370683          	lb	a3,3(a4)
            out[pos * c_out + c] = v;
     710:	fe978ea3          	sb	s1,-3(a5)
     714:	fe878f23          	sb	s0,-2(a5)
     718:	ff078e23          	sb	a6,-4(a5)
     71c:	fed78fa3          	sb	a3,-1(a5)
        for (uint32_t c = c_in; c < c_out; ++c)
     720:	04be7263          	bgeu	t3,a1,764 <maxpool1d.constprop.1+0xa8>
            out[pos * c_out + c] = 0;
     724:	00078813          	mv	a6,a5
     728:	000e8693          	mv	a3,t4
     72c:	007eee63          	bltu	t4,t2,748 <maxpool1d.constprop.1+0x8c>
     730:	00079023          	sh	zero,0(a5)
     734:	00079123          	sh	zero,2(a5)
     738:	00079223          	sh	zero,4(a5)
     73c:	00079323          	sh	zero,6(a5)
     740:	00878813          	addi	a6,a5,8
     744:	ff458693          	addi	a3,a1,-12
     748:	01c6ea63          	bltu	a3,t3,75c <maxpool1d.constprop.1+0xa0>
     74c:	00081023          	sh	zero,0(a6)
     750:	00081123          	sh	zero,2(a6)
     754:	ffc68693          	addi	a3,a3,-4
     758:	00480813          	addi	a6,a6,4
     75c:	0056e463          	bltu	a3,t0,764 <maxpool1d.constprop.1+0xa8>
     760:	00081023          	sh	zero,0(a6)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     764:	00188893          	addi	a7,a7,1
     768:	01f70733          	add	a4,a4,t6
     76c:	00c30333          	add	t1,t1,a2
     770:	00b787b3          	add	a5,a5,a1
     774:	f8a894e3          	bne	a7,a0,6fc <maxpool1d.constprop.1+0x40>
}
     778:	00c12403          	lw	s0,12(sp)
     77c:	00812483          	lw	s1,8(sp)
     780:	01010113          	addi	sp,sp,16
     784:	00008067          	ret
                if (v1 > v) v = v1;
     788:	00474683          	lbu	a3,4(a4)
     78c:	01869413          	slli	s0,a3,0x18
     790:	41845413          	srai	s0,s0,0x18
     794:	01045463          	bge	s0,a6,79c <maxpool1d.constprop.1+0xe0>
     798:	00080693          	mv	a3,a6
            out[pos * c_out + c] = v;
     79c:	fed78e23          	sb	a3,-4(a5)
                if (v1 > v) v = v1;
     7a0:	00174803          	lbu	a6,1(a4)
     7a4:	00574683          	lbu	a3,5(a4)
     7a8:	01881413          	slli	s0,a6,0x18
     7ac:	01869493          	slli	s1,a3,0x18
     7b0:	41845413          	srai	s0,s0,0x18
     7b4:	4184d493          	srai	s1,s1,0x18
     7b8:	0084d463          	bge	s1,s0,7c0 <maxpool1d.constprop.1+0x104>
     7bc:	00080693          	mv	a3,a6
            out[pos * c_out + c] = v;
     7c0:	fed78ea3          	sb	a3,-3(a5)
                if (v1 > v) v = v1;
     7c4:	00674803          	lbu	a6,6(a4)
     7c8:	00274683          	lbu	a3,2(a4)
     7cc:	01881413          	slli	s0,a6,0x18
     7d0:	01869493          	slli	s1,a3,0x18
     7d4:	41845413          	srai	s0,s0,0x18
     7d8:	4184d493          	srai	s1,s1,0x18
     7dc:	0084d463          	bge	s1,s0,7e4 <maxpool1d.constprop.1+0x128>
     7e0:	00080693          	mv	a3,a6
            out[pos * c_out + c] = v;
     7e4:	fed78f23          	sb	a3,-2(a5)
                if (v1 > v) v = v1;
     7e8:	00774803          	lbu	a6,7(a4)
     7ec:	00374683          	lbu	a3,3(a4)
     7f0:	01881413          	slli	s0,a6,0x18
     7f4:	01869493          	slli	s1,a3,0x18
     7f8:	41845413          	srai	s0,s0,0x18
     7fc:	4184d493          	srai	s1,s1,0x18
     800:	0084d463          	bge	s1,s0,808 <maxpool1d.constprop.1+0x14c>
     804:	00080693          	mv	a3,a6
     808:	01869693          	slli	a3,a3,0x18
     80c:	4186d693          	srai	a3,a3,0x18
     810:	f0dff06f          	j	71c <maxpool1d.constprop.1+0x60>
     814:	00008067          	ret

00000818 <bench_max.constprop.0>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     818:	10060713          	addi	a4,a2,256
     81c:	02c75733          	divu	a4,a4,a2
    uint32_t state = UINT32_C(0x72000000) + id;
     820:	800076b7          	lui	a3,0x80007
static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
     824:	fd010113          	addi	sp,sp,-48
     828:	0d868693          	addi	a3,a3,216 # 800070d8 <buf_a>
    uint32_t state = UINT32_C(0x72000000) + id;
     82c:	720007b7          	lui	a5,0x72000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     830:	00196e37          	lui	t3,0x196
     834:	3c6ef337          	lui	t1,0x3c6ef
static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
     838:	02812423          	sw	s0,40(sp)
     83c:	02112623          	sw	ra,44(sp)
     840:	02912223          	sw	s1,36(sp)
     844:	00050413          	mv	s0,a0
     848:	40468813          	addi	a6,a3,1028
    uint32_t state = UINT32_C(0x72000000) + id;
     84c:	00f507b3          	add	a5,a0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     850:	60de0e13          	addi	t3,t3,1549 # 19660d <__neorv32_ram_size+0x18660d>
     854:	35f30313          	addi	t1,t1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     858:	03c787b3          	mul	a5,a5,t3
    for (uint32_t i = 0; i < count; ++i)
     85c:	00168693          	addi	a3,a3,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     860:	006787b3          	add	a5,a5,t1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     864:	0187d513          	srli	a0,a5,0x18
     868:	f8050513          	addi	a0,a0,-128 # fff4ff80 <__crt0_stack_top+0x7ff3ff80>
        dst[i] = lcg_i8(state);
     86c:	fea68fa3          	sb	a0,-1(a3)
    for (uint32_t i = 0; i < count; ++i)
     870:	fed814e3          	bne	a6,a3,858 <bench_max.constprop.0+0x40>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     874:	b00024f3          	csrr	s1,mcycle
    maxpool1d(buf_a, buf_out, len_in, len_out, c_in, c_out, stride);
     878:	00070513          	mv	a0,a4
     87c:	00c12e23          	sw	a2,28(sp)
     880:	00b12c23          	sw	a1,24(sp)
     884:	00e12a23          	sw	a4,20(sp)
     888:	e35ff0ef          	jal	6bc <maxpool1d.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     88c:	b0002873          	csrr	a6,mcycle
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     890:	01412703          	lw	a4,20(sp)
     894:	01812583          	lw	a1,24(sp)
     898:	800056b7          	lui	a3,0x80005
     89c:	01c12603          	lw	a2,28(sp)
     8a0:	02b70333          	mul	t1,a4,a1
     8a4:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
     8a8:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     8ac:	01000e37          	lui	t3,0x1000
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     8b0:	40980833          	sub	a6,a6,s1
    uint32_t hash = UINT32_C(2166136261);
     8b4:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     8b8:	193e0e13          	addi	t3,t3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     8bc:	00d30333          	add	t1,t1,a3
     8c0:	0006c503          	lbu	a0,0(a3)
    for (uint32_t i = 0; i < count; ++i)
     8c4:	00168693          	addi	a3,a3,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     8c8:	00f547b3          	xor	a5,a0,a5
     8cc:	03c787b3          	mul	a5,a5,t3
    for (uint32_t i = 0; i < count; ++i)
     8d0:	fed318e3          	bne	t1,a3,8c0 <bench_max.constprop.0+0xa8>
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     8d4:	00f12223          	sw	a5,4(sp)
     8d8:	000057b7          	lui	a5,0x5
     8dc:	01012023          	sw	a6,0(sp)
     8e0:	00060893          	mv	a7,a2
     8e4:	00058813          	mv	a6,a1
     8e8:	00040613          	mv	a2,s0
     8ec:	e0878593          	addi	a1,a5,-504 # 4e08 <__fini_array_end>
     8f0:	10100693          	li	a3,257
     8f4:	00400793          	li	a5,4
     8f8:	fff50537          	lui	a0,0xfff50
     8fc:	444040ef          	jal	4d40 <neorv32_uart_printf>
}
     900:	02c12083          	lw	ra,44(sp)
     904:	02812403          	lw	s0,40(sp)
     908:	02412483          	lw	s1,36(sp)
     90c:	03010113          	addi	sp,sp,48
     910:	00008067          	ret

00000914 <maxpool1d.constprop.2>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     914:	0e058863          	beqz	a1,a04 <maxpool1d.constprop.2+0xf0>
static __attribute__((noinline)) void maxpool1d(
     918:	ff010113          	addi	sp,sp,-16
     91c:	80007737          	lui	a4,0x80007
     920:	800057b7          	lui	a5,0x80005
     924:	00812623          	sw	s0,12(sp)
     928:	00912423          	sw	s1,8(sp)
     92c:	0d870713          	addi	a4,a4,216 # 800070d8 <buf_a>
     930:	0d278793          	addi	a5,a5,210 # 800050d2 <buf_out+0x2>
     934:	00169293          	slli	t0,a3,0x1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     938:	00100e13          	li	t3,1
     93c:	00000313          	li	t1,0
        for (uint32_t c = c_in; c < c_out; ++c)
     940:	00200f13          	li	t5,2
            out[pos * c_out + c] = 0;
     944:	ffe60f93          	addi	t6,a2,-2
     948:	00800493          	li	s1,8
     94c:	00400413          	li	s0,4
            int8_t v = in[i0 * c_in + c];
     950:	00070e83          	lb	t4,0(a4)
     954:	00170803          	lb	a6,1(a4)
            if (has_next) {
     958:	06ae6a63          	bltu	t3,a0,9cc <maxpool1d.constprop.2+0xb8>
            out[pos * c_out + c] = v;
     95c:	ffd78f23          	sb	t4,-2(a5)
     960:	ff078fa3          	sb	a6,-1(a5)
        for (uint32_t c = c_in; c < c_out; ++c)
     964:	05e60263          	beq	a2,t5,9a8 <maxpool1d.constprop.2+0x94>
            out[pos * c_out + c] = 0;
     968:	00078893          	mv	a7,a5
     96c:	000f8813          	mv	a6,t6
     970:	009fee63          	bltu	t6,s1,98c <maxpool1d.constprop.2+0x78>
     974:	00079023          	sh	zero,0(a5)
     978:	00079123          	sh	zero,2(a5)
     97c:	00079223          	sh	zero,4(a5)
     980:	00079323          	sh	zero,6(a5)
     984:	00878893          	addi	a7,a5,8
     988:	ff660813          	addi	a6,a2,-10
     98c:	00886a63          	bltu	a6,s0,9a0 <maxpool1d.constprop.2+0x8c>
     990:	00089023          	sh	zero,0(a7)
     994:	00089123          	sh	zero,2(a7)
     998:	ffc80813          	addi	a6,a6,-4
     99c:	00488893          	addi	a7,a7,4
     9a0:	01e86463          	bltu	a6,t5,9a8 <maxpool1d.constprop.2+0x94>
     9a4:	00089023          	sh	zero,0(a7)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     9a8:	00130313          	addi	t1,t1,1
     9ac:	00570733          	add	a4,a4,t0
     9b0:	00de0e33          	add	t3,t3,a3
     9b4:	00c787b3          	add	a5,a5,a2
     9b8:	f8b31ce3          	bne	t1,a1,950 <maxpool1d.constprop.2+0x3c>
}
     9bc:	00c12403          	lw	s0,12(sp)
     9c0:	00812483          	lw	s1,8(sp)
     9c4:	01010113          	addi	sp,sp,16
     9c8:	00008067          	ret
                if (v1 > v) v = v1;
     9cc:	00274883          	lbu	a7,2(a4)
     9d0:	01889393          	slli	t2,a7,0x18
     9d4:	4183d393          	srai	t2,t2,0x18
     9d8:	01d3d463          	bge	t2,t4,9e0 <maxpool1d.constprop.2+0xcc>
     9dc:	000e8893          	mv	a7,t4
            out[pos * c_out + c] = v;
     9e0:	ff178f23          	sb	a7,-2(a5)
                if (v1 > v) v = v1;
     9e4:	00374883          	lbu	a7,3(a4)
     9e8:	01889e93          	slli	t4,a7,0x18
     9ec:	418ede93          	srai	t4,t4,0x18
     9f0:	010ed463          	bge	t4,a6,9f8 <maxpool1d.constprop.2+0xe4>
     9f4:	00080893          	mv	a7,a6
     9f8:	01889813          	slli	a6,a7,0x18
     9fc:	41885813          	srai	a6,a6,0x18
     a00:	f61ff06f          	j	960 <maxpool1d.constprop.2+0x4c>
     a04:	00008067          	ret

00000a08 <bench_max.constprop.1>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     a08:	fff68713          	addi	a4,a3,-1
     a0c:	00b70733          	add	a4,a4,a1
     a10:	02d75733          	divu	a4,a4,a3
static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
     a14:	fd010113          	addi	sp,sp,-48
     a18:	800077b7          	lui	a5,0x80007
    fill_i8(buf_a, len_in * c_in, &state);
     a1c:	00159813          	slli	a6,a1,0x1
static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
     a20:	02812423          	sw	s0,40(sp)
     a24:	02912223          	sw	s1,36(sp)
     a28:	00058413          	mv	s0,a1
     a2c:	00050493          	mv	s1,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a30:	001965b7          	lui	a1,0x196
     a34:	0d878513          	addi	a0,a5,216 # 800070d8 <buf_a>
     a38:	3c6efe37          	lui	t3,0x3c6ef
    uint32_t state = UINT32_C(0x72000000) + id;
     a3c:	720007b7          	lui	a5,0x72000
static void bench_max(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out, uint32_t stride) {
     a40:	02112623          	sw	ra,44(sp)
     a44:	03212023          	sw	s2,32(sp)
     a48:	00a80833          	add	a6,a6,a0
    uint32_t state = UINT32_C(0x72000000) + id;
     a4c:	00f487b3          	add	a5,s1,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a50:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     a54:	35fe0e13          	addi	t3,t3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     a58:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     a5c:	00150513          	addi	a0,a0,1 # fff50001 <__crt0_stack_top+0x7ff40001>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     a60:	01c787b3          	add	a5,a5,t3
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     a64:	0187d313          	srli	t1,a5,0x18
     a68:	f8030313          	addi	t1,t1,-128
        dst[i] = lcg_i8(state);
     a6c:	fe650fa3          	sb	t1,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
     a70:	fea814e3          	bne	a6,a0,a58 <bench_max.constprop.1+0x50>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a74:	b0002973          	csrr	s2,mcycle
    maxpool1d(buf_a, buf_out, len_in, len_out, c_in, c_out, stride);
     a78:	00070593          	mv	a1,a4
     a7c:	00040513          	mv	a0,s0
     a80:	00d12e23          	sw	a3,28(sp)
     a84:	00c12c23          	sw	a2,24(sp)
     a88:	00e12a23          	sw	a4,20(sp)
     a8c:	e89ff0ef          	jal	914 <maxpool1d.constprop.2>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     a90:	b00025f3          	csrr	a1,mcycle
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     a94:	01412703          	lw	a4,20(sp)
     a98:	01812603          	lw	a2,24(sp)
     a9c:	80005537          	lui	a0,0x80005
     aa0:	01c12683          	lw	a3,28(sp)
     aa4:	02c70e33          	mul	t3,a4,a2
     aa8:	0d050513          	addi	a0,a0,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
     aac:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     ab0:	01000eb7          	lui	t4,0x1000
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     ab4:	412585b3          	sub	a1,a1,s2
    uint32_t hash = UINT32_C(2166136261);
     ab8:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     abc:	193e8e93          	addi	t4,t4,403 # 1000193 <__neorv32_ram_size+0xff0193>
     ac0:	00ae0e33          	add	t3,t3,a0
     ac4:	00054303          	lbu	t1,0(a0)
    for (uint32_t i = 0; i < count; ++i)
     ac8:	00150513          	addi	a0,a0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     acc:	00f347b3          	xor	a5,t1,a5
     ad0:	03d787b3          	mul	a5,a5,t4
    for (uint32_t i = 0; i < count; ++i)
     ad4:	feae18e3          	bne	t3,a0,ac4 <bench_max.constprop.1+0xbc>
    LOG("AFIB_POOL,max,%u,%u,%u,%u,%u,%u,%u,%u\n",
     ad8:	00b12023          	sw	a1,0(sp)
     adc:	000055b7          	lui	a1,0x5
     ae0:	00f12223          	sw	a5,4(sp)
     ae4:	00068893          	mv	a7,a3
     ae8:	00060813          	mv	a6,a2
     aec:	00040693          	mv	a3,s0
     af0:	00048613          	mv	a2,s1
     af4:	e0858593          	addi	a1,a1,-504 # 4e08 <__fini_array_end>
     af8:	00200793          	li	a5,2
     afc:	fff50537          	lui	a0,0xfff50
     b00:	240040ef          	jal	4d40 <neorv32_uart_printf>
}
     b04:	02c12083          	lw	ra,44(sp)
     b08:	02812403          	lw	s0,40(sp)
     b0c:	02412483          	lw	s1,36(sp)
     b10:	02012903          	lw	s2,32(sp)
     b14:	03010113          	addi	sp,sp,48
     b18:	00008067          	ret

00000b1c <avgpool1d.constprop.0>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     b1c:	2c050263          	beqz	a0,de0 <avgpool1d.constprop.0+0x2c4>
static __attribute__((noinline)) void avgpool1d(
     b20:	fd010113          	addi	sp,sp,-48
     b24:	800077b7          	lui	a5,0x80007
     b28:	80005737          	lui	a4,0x80005
     b2c:	02812623          	sw	s0,44(sp)
     b30:	02912423          	sw	s1,40(sp)
     b34:	03212223          	sw	s2,36(sp)
     b38:	03312023          	sw	s3,32(sp)
     b3c:	01412e23          	sw	s4,28(sp)
     b40:	01512c23          	sw	s5,24(sp)
     b44:	01612a23          	sw	s6,20(sp)
     b48:	01712823          	sw	s7,16(sp)
     b4c:	01812623          	sw	s8,12(sp)
     b50:	01912423          	sw	s9,8(sp)
     b54:	0d878793          	addi	a5,a5,216 # 800070d8 <buf_a>
     b58:	0d070713          	addi	a4,a4,208 # 800050d0 <buf_out>
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     b5c:	00100613          	li	a2,1
     b60:	00000693          	li	a3,0
        if (i0 + 1U < len_in) {
     b64:	08000e93          	li	t4,128
     b68:	0ccef463          	bgeu	t4,a2,c30 <avgpool1d.constprop.0+0x114>
                out[pos * ch + c] = in[i0 * ch + c];
     b6c:	0007cb03          	lbu	s6,0(a5)
     b70:	0017ca83          	lbu	s5,1(a5)
     b74:	0027ca03          	lbu	s4,2(a5)
     b78:	0037c983          	lbu	s3,3(a5)
     b7c:	0047c903          	lbu	s2,4(a5)
     b80:	0057c483          	lbu	s1,5(a5)
     b84:	0067c403          	lbu	s0,6(a5)
     b88:	0077c383          	lbu	t2,7(a5)
     b8c:	0087c283          	lbu	t0,8(a5)
     b90:	0097cf83          	lbu	t6,9(a5)
     b94:	00a7cf03          	lbu	t5,10(a5)
     b98:	00b7ce03          	lbu	t3,11(a5)
     b9c:	00c7c303          	lbu	t1,12(a5)
     ba0:	00d7c883          	lbu	a7,13(a5)
     ba4:	00e7c803          	lbu	a6,14(a5)
     ba8:	00f7c583          	lbu	a1,15(a5)
     bac:	01670023          	sb	s6,0(a4)
     bb0:	015700a3          	sb	s5,1(a4)
     bb4:	01470123          	sb	s4,2(a4)
     bb8:	013701a3          	sb	s3,3(a4)
     bbc:	01270223          	sb	s2,4(a4)
     bc0:	009702a3          	sb	s1,5(a4)
     bc4:	00870323          	sb	s0,6(a4)
     bc8:	007703a3          	sb	t2,7(a4)
     bcc:	00570423          	sb	t0,8(a4)
     bd0:	01f704a3          	sb	t6,9(a4)
     bd4:	01e70523          	sb	t5,10(a4)
                out[pos * ch + c] = (int8_t)(sum / 2);
     bd8:	01c705a3          	sb	t3,11(a4)
     bdc:	00670623          	sb	t1,12(a4)
     be0:	011706a3          	sb	a7,13(a4)
     be4:	01070723          	sb	a6,14(a4)
     be8:	00b707a3          	sb	a1,15(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     bec:	00168693          	addi	a3,a3,1
     bf0:	00260613          	addi	a2,a2,2
     bf4:	02078793          	addi	a5,a5,32
     bf8:	01070713          	addi	a4,a4,16
     bfc:	f6a696e3          	bne	a3,a0,b68 <avgpool1d.constprop.0+0x4c>
}
     c00:	02c12403          	lw	s0,44(sp)
     c04:	02812483          	lw	s1,40(sp)
     c08:	02412903          	lw	s2,36(sp)
     c0c:	02012983          	lw	s3,32(sp)
     c10:	01c12a03          	lw	s4,28(sp)
     c14:	01812a83          	lw	s5,24(sp)
     c18:	01412b03          	lw	s6,20(sp)
     c1c:	01012b83          	lw	s7,16(sp)
     c20:	00c12c03          	lw	s8,12(sp)
     c24:	00812c83          	lw	s9,8(sp)
     c28:	03010113          	addi	sp,sp,48
     c2c:	00008067          	ret
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
     c30:	00178583          	lb	a1,1(a5)
     c34:	00278903          	lb	s2,2(a5)
     c38:	01178383          	lb	t2,17(a5)
     c3c:	01278803          	lb	a6,18(a5)
     c40:	00378483          	lb	s1,3(a5)
     c44:	01478a03          	lb	s4,20(a5)
     c48:	01378283          	lb	t0,19(a5)
     c4c:	00478f83          	lb	t6,4(a5)
     c50:	01078c03          	lb	s8,16(a5)
     c54:	00078403          	lb	s0,0(a5)
     c58:	00b383b3          	add	t2,t2,a1
     c5c:	01280833          	add	a6,a6,s2
     c60:	01578b83          	lb	s7,21(a5)
     c64:	01678b03          	lb	s6,22(a5)
     c68:	01778a83          	lb	s5,23(a5)
     c6c:	01878983          	lb	s3,24(a5)
     c70:	01978903          	lb	s2,25(a5)
     c74:	00578f03          	lb	t5,5(a5)
     c78:	00678e03          	lb	t3,6(a5)
     c7c:	00778303          	lb	t1,7(a5)
     c80:	00878883          	lb	a7,8(a5)
     c84:	00978583          	lb	a1,9(a5)
     c88:	009282b3          	add	t0,t0,s1
     c8c:	014f8fb3          	add	t6,t6,s4
     c90:	00a78483          	lb	s1,10(a5)
     c94:	01a78a03          	lb	s4,26(a5)
     c98:	01840433          	add	s0,s0,s8
     c9c:	012585b3          	add	a1,a1,s2
     ca0:	017f0f33          	add	t5,t5,s7
     ca4:	016e0e33          	add	t3,t3,s6
     ca8:	01530333          	add	t1,t1,s5
     cac:	013888b3          	add	a7,a7,s3
                out[pos * ch + c] = (int8_t)(sum / 2);
     cb0:	01f3d913          	srli	s2,t2,0x1f
     cb4:	01f45993          	srli	s3,s0,0x1f
     cb8:	01f85c93          	srli	s9,a6,0x1f
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
     cbc:	014484b3          	add	s1,s1,s4
                out[pos * ch + c] = (int8_t)(sum / 2);
     cc0:	00898433          	add	s0,s3,s0
     cc4:	00790933          	add	s2,s2,t2
     cc8:	01f2dc13          	srli	s8,t0,0x1f
     ccc:	010c83b3          	add	t2,s9,a6
     cd0:	01ffdb93          	srli	s7,t6,0x1f
     cd4:	01f5d813          	srli	a6,a1,0x1f
     cd8:	01ff5b13          	srli	s6,t5,0x1f
     cdc:	01fe5a93          	srli	s5,t3,0x1f
     ce0:	01f35a13          	srli	s4,t1,0x1f
     ce4:	01f8d993          	srli	s3,a7,0x1f
     ce8:	00b80833          	add	a6,a6,a1
     cec:	005c02b3          	add	t0,s8,t0
     cf0:	01fb8fb3          	add	t6,s7,t6
     cf4:	01eb0f33          	add	t5,s6,t5
     cf8:	01ca8e33          	add	t3,s5,t3
     cfc:	006a0333          	add	t1,s4,t1
     d00:	011988b3          	add	a7,s3,a7
     d04:	01f4d593          	srli	a1,s1,0x1f
     d08:	40145413          	srai	s0,s0,0x1
     d0c:	4013d393          	srai	t2,t2,0x1
     d10:	4012d293          	srai	t0,t0,0x1
     d14:	401fdf93          	srai	t6,t6,0x1
     d18:	401f5f13          	srai	t5,t5,0x1
     d1c:	401e5e13          	srai	t3,t3,0x1
     d20:	40135313          	srai	t1,t1,0x1
     d24:	4018d893          	srai	a7,a7,0x1
     d28:	40185813          	srai	a6,a6,0x1
     d2c:	40195913          	srai	s2,s2,0x1
     d30:	009585b3          	add	a1,a1,s1
     d34:	00870023          	sb	s0,0(a4)
     d38:	00770123          	sb	t2,2(a4)
     d3c:	005701a3          	sb	t0,3(a4)
     d40:	01f70223          	sb	t6,4(a4)
     d44:	01e702a3          	sb	t5,5(a4)
     d48:	01c70323          	sb	t3,6(a4)
     d4c:	006703a3          	sb	t1,7(a4)
     d50:	01170423          	sb	a7,8(a4)
     d54:	010704a3          	sb	a6,9(a4)
     d58:	4015d593          	srai	a1,a1,0x1
     d5c:	012700a3          	sb	s2,1(a4)
     d60:	00b70523          	sb	a1,10(a4)
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
     d64:	01b78e03          	lb	t3,27(a5)
     d68:	01c78303          	lb	t1,28(a5)
     d6c:	01d78883          	lb	a7,29(a5)
     d70:	01e78803          	lb	a6,30(a5)
     d74:	01f78583          	lb	a1,31(a5)
     d78:	00b78403          	lb	s0,11(a5)
     d7c:	00c78383          	lb	t2,12(a5)
     d80:	00d78283          	lb	t0,13(a5)
     d84:	00e78f83          	lb	t6,14(a5)
     d88:	00f78f03          	lb	t5,15(a5)
     d8c:	01c40433          	add	s0,s0,t3
     d90:	006383b3          	add	t2,t2,t1
     d94:	011282b3          	add	t0,t0,a7
     d98:	010f8fb3          	add	t6,t6,a6
     d9c:	00bf0f33          	add	t5,t5,a1
                out[pos * ch + c] = (int8_t)(sum / 2);
     da0:	01f45e13          	srli	t3,s0,0x1f
     da4:	01f3d313          	srli	t1,t2,0x1f
     da8:	01f2d893          	srli	a7,t0,0x1f
     dac:	01ffd813          	srli	a6,t6,0x1f
     db0:	01ff5593          	srli	a1,t5,0x1f
     db4:	008e0e33          	add	t3,t3,s0
     db8:	00730333          	add	t1,t1,t2
     dbc:	005888b3          	add	a7,a7,t0
     dc0:	01f80833          	add	a6,a6,t6
     dc4:	01e585b3          	add	a1,a1,t5
     dc8:	401e5e13          	srai	t3,t3,0x1
     dcc:	40135313          	srai	t1,t1,0x1
     dd0:	4018d893          	srai	a7,a7,0x1
     dd4:	40185813          	srai	a6,a6,0x1
     dd8:	4015d593          	srai	a1,a1,0x1
     ddc:	dfdff06f          	j	bd8 <avgpool1d.constprop.0+0xbc>
     de0:	00008067          	ret

00000de4 <avgpool1d.constprop.1>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     de4:	18058a63          	beqz	a1,f78 <avgpool1d.constprop.1+0x194>
     de8:	80005737          	lui	a4,0x80005
static __attribute__((noinline)) void avgpool1d(
     dec:	fe010113          	addi	sp,sp,-32
     df0:	00359593          	slli	a1,a1,0x3
     df4:	0d070713          	addi	a4,a4,208 # 800050d0 <buf_out>
     df8:	800077b7          	lui	a5,0x80007
     dfc:	00812e23          	sw	s0,28(sp)
     e00:	00912c23          	sw	s1,24(sp)
     e04:	01212a23          	sw	s2,20(sp)
     e08:	01312823          	sw	s3,16(sp)
     e0c:	01412623          	sw	s4,12(sp)
     e10:	01512423          	sw	s5,8(sp)
     e14:	01612223          	sw	s6,4(sp)
     e18:	00e58f33          	add	t5,a1,a4
     e1c:	0d878793          	addi	a5,a5,216 # 800070d8 <buf_a>
     e20:	00361f93          	slli	t6,a2,0x3
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e24:	00100e93          	li	t4,1
     e28:	0240006f          	j	e4c <avgpool1d.constprop.1+0x68>
                out[pos * ch + c] = in[i0 * ch + c];
     e2c:	00d72023          	sw	a3,0(a4)
     e30:	01071223          	sh	a6,4(a4)
     e34:	00670323          	sb	t1,6(a4)
                out[pos * ch + c] = (int8_t)(sum / 2);
     e38:	011703a3          	sb	a7,7(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     e3c:	00870713          	addi	a4,a4,8
     e40:	11e70a63          	beq	a4,t5,f54 <avgpool1d.constprop.1+0x170>
     e44:	01f787b3          	add	a5,a5,t6
     e48:	00ce8eb3          	add	t4,t4,a2
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
     e4c:	0007a683          	lw	a3,0(a5)
     e50:	0047d803          	lhu	a6,4(a5)
     e54:	00678303          	lb	t1,6(a5)
     e58:	01069893          	slli	a7,a3,0x10
     e5c:	01869393          	slli	t2,a3,0x18
     e60:	01881a93          	slli	s5,a6,0x18
     e64:	00869593          	slli	a1,a3,0x8
     e68:	4188da13          	srai	s4,a7,0x18
     e6c:	01081893          	slli	a7,a6,0x10
     e70:	4188de13          	srai	t3,a7,0x18
     e74:	4183d393          	srai	t2,t2,0x18
     e78:	00778883          	lb	a7,7(a5)
     e7c:	418ada93          	srai	s5,s5,0x18
     e80:	4185d593          	srai	a1,a1,0x18
     e84:	4186d293          	srai	t0,a3,0x18
        if (i0 + 1U < len_in) {
     e88:	faaef2e3          	bgeu	t4,a0,e2c <avgpool1d.constprop.1+0x48>
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
     e8c:	00978683          	lb	a3,9(a5)
     e90:	00878983          	lb	s3,8(a5)
     e94:	00e78803          	lb	a6,14(a5)
     e98:	00a78903          	lb	s2,10(a5)
     e9c:	00b78483          	lb	s1,11(a5)
     ea0:	00c78403          	lb	s0,12(a5)
     ea4:	00d78b03          	lb	s6,13(a5)
     ea8:	014686b3          	add	a3,a3,s4
     eac:	00f78a03          	lb	s4,15(a5)
     eb0:	007989b3          	add	s3,s3,t2
     eb4:	00b90933          	add	s2,s2,a1
     eb8:	005484b3          	add	s1,s1,t0
     ebc:	01540433          	add	s0,s0,s5
     ec0:	006802b3          	add	t0,a6,t1
     ec4:	01cb03b3          	add	t2,s6,t3
     ec8:	011a0a33          	add	s4,s4,a7
                out[pos * ch + c] = (int8_t)(sum / 2);
     ecc:	01f9d593          	srli	a1,s3,0x1f
     ed0:	01f6da93          	srli	s5,a3,0x1f
     ed4:	013589b3          	add	s3,a1,s3
     ed8:	00da8ab3          	add	s5,s5,a3
     edc:	01f2d593          	srli	a1,t0,0x1f
     ee0:	01f95e13          	srli	t3,s2,0x1f
     ee4:	01f4d313          	srli	t1,s1,0x1f
     ee8:	01f45893          	srli	a7,s0,0x1f
     eec:	01f3d813          	srli	a6,t2,0x1f
     ef0:	01fa5693          	srli	a3,s4,0x1f
     ef4:	005585b3          	add	a1,a1,t0
     ef8:	012e0e33          	add	t3,t3,s2
     efc:	00930333          	add	t1,t1,s1
     f00:	008888b3          	add	a7,a7,s0
     f04:	00780833          	add	a6,a6,t2
     f08:	014686b3          	add	a3,a3,s4
     f0c:	4019d993          	srai	s3,s3,0x1
     f10:	401ad293          	srai	t0,s5,0x1
     f14:	401e5e13          	srai	t3,t3,0x1
     f18:	40135313          	srai	t1,t1,0x1
     f1c:	4018d893          	srai	a7,a7,0x1
     f20:	40185813          	srai	a6,a6,0x1
     f24:	4015d593          	srai	a1,a1,0x1
     f28:	4016d693          	srai	a3,a3,0x1
     f2c:	01370023          	sb	s3,0(a4)
     f30:	005700a3          	sb	t0,1(a4)
     f34:	01c70123          	sb	t3,2(a4)
     f38:	006701a3          	sb	t1,3(a4)
     f3c:	01170223          	sb	a7,4(a4)
     f40:	010702a3          	sb	a6,5(a4)
     f44:	00b70323          	sb	a1,6(a4)
     f48:	00d703a3          	sb	a3,7(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
     f4c:	00870713          	addi	a4,a4,8
     f50:	eeef1ae3          	bne	t5,a4,e44 <avgpool1d.constprop.1+0x60>
}
     f54:	01c12403          	lw	s0,28(sp)
     f58:	01812483          	lw	s1,24(sp)
     f5c:	01412903          	lw	s2,20(sp)
     f60:	01012983          	lw	s3,16(sp)
     f64:	00c12a03          	lw	s4,12(sp)
     f68:	00812a83          	lw	s5,8(sp)
     f6c:	00412b03          	lw	s6,4(sp)
     f70:	02010113          	addi	sp,sp,32
     f74:	00008067          	ret
     f78:	00008067          	ret

00000f7c <bench_avg.constprop.1>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
     f7c:	fff60713          	addi	a4,a2,-1
     f80:	00b70733          	add	a4,a4,a1
     f84:	02c75733          	divu	a4,a4,a2
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
     f88:	fd010113          	addi	sp,sp,-48
     f8c:	800077b7          	lui	a5,0x80007
    fill_i8(buf_a, len_in * ch, &state);
     f90:	00359893          	slli	a7,a1,0x3
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
     f94:	02812423          	sw	s0,40(sp)
     f98:	00058693          	mv	a3,a1
     f9c:	00050413          	mv	s0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fa0:	001965b7          	lui	a1,0x196
     fa4:	0d878513          	addi	a0,a5,216 # 800070d8 <buf_a>
     fa8:	3c6ef337          	lui	t1,0x3c6ef
    uint32_t state = UINT32_C(0x71000000) + id;
     fac:	710007b7          	lui	a5,0x71000
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
     fb0:	02112623          	sw	ra,44(sp)
     fb4:	02912223          	sw	s1,36(sp)
     fb8:	00a888b3          	add	a7,a7,a0
    uint32_t state = UINT32_C(0x71000000) + id;
     fbc:	00f407b3          	add	a5,s0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fc0:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
     fc4:	35f30313          	addi	t1,t1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     fc8:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
     fcc:	00150513          	addi	a0,a0,1 # fff50001 <__crt0_stack_top+0x7ff40001>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     fd0:	006787b3          	add	a5,a5,t1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     fd4:	0187d813          	srli	a6,a5,0x18
     fd8:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
     fdc:	ff050fa3          	sb	a6,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
     fe0:	fea894e3          	bne	a7,a0,fc8 <bench_avg.constprop.1+0x4c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     fe4:	b00024f3          	csrr	s1,mcycle
    avgpool1d(buf_a, buf_out, len_in, len_out, ch, stride);
     fe8:	00070593          	mv	a1,a4
     fec:	00068513          	mv	a0,a3
     ff0:	00c12e23          	sw	a2,28(sp)
     ff4:	00e12c23          	sw	a4,24(sp)
     ff8:	00d12a23          	sw	a3,20(sp)
     ffc:	de9ff0ef          	jal	de4 <avgpool1d.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1000:	b00025f3          	csrr	a1,mcycle
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1004:	01812703          	lw	a4,24(sp)
    1008:	80005537          	lui	a0,0x80005
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    100c:	01c12603          	lw	a2,28(sp)
    1010:	01412683          	lw	a3,20(sp)
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1014:	00371313          	slli	t1,a4,0x3
    1018:	0d050513          	addi	a0,a0,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
    101c:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1020:	01000e37          	lui	t3,0x1000
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1024:	409585b3          	sub	a1,a1,s1
    for (uint32_t i = 0; i < count; ++i)
    1028:	00a30333          	add	t1,t1,a0
    uint32_t hash = UINT32_C(2166136261);
    102c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1030:	193e0e13          	addi	t3,t3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1034:	00054803          	lbu	a6,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    1038:	00150513          	addi	a0,a0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    103c:	00f847b3          	xor	a5,a6,a5
    1040:	03c787b3          	mul	a5,a5,t3
    for (uint32_t i = 0; i < count; ++i)
    1044:	fea318e3          	bne	t1,a0,1034 <bench_avg.constprop.1+0xb8>
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1048:	00b12023          	sw	a1,0(sp)
    104c:	00800813          	li	a6,8
    1050:	000055b7          	lui	a1,0x5
    1054:	00f12223          	sw	a5,4(sp)
    1058:	00060893          	mv	a7,a2
    105c:	00080793          	mv	a5,a6
    1060:	00040613          	mv	a2,s0
    1064:	e3058593          	addi	a1,a1,-464 # 4e30 <__fini_array_end+0x28>
    1068:	fff50537          	lui	a0,0xfff50
    106c:	4d5030ef          	jal	4d40 <neorv32_uart_printf>
}
    1070:	02c12083          	lw	ra,44(sp)
    1074:	02812403          	lw	s0,40(sp)
    1078:	02412483          	lw	s1,36(sp)
    107c:	03010113          	addi	sp,sp,48
    1080:	00008067          	ret

00001084 <avgpool1d.constprop.2>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1084:	0e058063          	beqz	a1,1164 <avgpool1d.constprop.2+0xe0>
    1088:	80005737          	lui	a4,0x80005
static __attribute__((noinline)) void avgpool1d(
    108c:	ff010113          	addi	sp,sp,-16
    1090:	00259593          	slli	a1,a1,0x2
    1094:	0d070713          	addi	a4,a4,208 # 800050d0 <buf_out>
    1098:	800077b7          	lui	a5,0x80007
    109c:	00812623          	sw	s0,12(sp)
    10a0:	00e582b3          	add	t0,a1,a4
    10a4:	0d878793          	addi	a5,a5,216 # 800070d8 <buf_a>
    10a8:	00261393          	slli	t2,a2,0x2
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    10ac:	00100313          	li	t1,1
    10b0:	0200006f          	j	10d0 <avgpool1d.constprop.2+0x4c>
                out[pos * ch + c] = in[i0 * ch + c];
    10b4:	00d71023          	sh	a3,0(a4)
    10b8:	01070123          	sb	a6,2(a4)
                out[pos * ch + c] = (int8_t)(sum / 2);
    10bc:	00b701a3          	sb	a1,3(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    10c0:	00470713          	addi	a4,a4,4
    10c4:	08570a63          	beq	a4,t0,1158 <avgpool1d.constprop.2+0xd4>
    10c8:	007787b3          	add	a5,a5,t2
    10cc:	00c30333          	add	t1,t1,a2
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
    10d0:	0007d683          	lhu	a3,0(a5)
    10d4:	00278803          	lb	a6,2(a5)
    10d8:	00378583          	lb	a1,3(a5)
    10dc:	01869413          	slli	s0,a3,0x18
    10e0:	01069e13          	slli	t3,a3,0x10
    10e4:	41845413          	srai	s0,s0,0x18
    10e8:	418e5893          	srai	a7,t3,0x18
        if (i0 + 1U < len_in) {
    10ec:	fca374e3          	bgeu	t1,a0,10b4 <avgpool1d.constprop.2+0x30>
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
    10f0:	00478f83          	lb	t6,4(a5)
    10f4:	00578f03          	lb	t5,5(a5)
    10f8:	00678e83          	lb	t4,6(a5)
    10fc:	00778e03          	lb	t3,7(a5)
    1100:	011f0f33          	add	t5,t5,a7
    1104:	010e8eb3          	add	t4,t4,a6
    1108:	00be0e33          	add	t3,t3,a1
    110c:	008f8fb3          	add	t6,t6,s0
                out[pos * ch + c] = (int8_t)(sum / 2);
    1110:	01ffd893          	srli	a7,t6,0x1f
    1114:	01ff5813          	srli	a6,t5,0x1f
    1118:	01fed593          	srli	a1,t4,0x1f
    111c:	01fe5693          	srli	a3,t3,0x1f
    1120:	01f888b3          	add	a7,a7,t6
    1124:	01e80833          	add	a6,a6,t5
    1128:	01d585b3          	add	a1,a1,t4
    112c:	01c686b3          	add	a3,a3,t3
    1130:	4018d893          	srai	a7,a7,0x1
    1134:	40185813          	srai	a6,a6,0x1
    1138:	4015d593          	srai	a1,a1,0x1
    113c:	4016d693          	srai	a3,a3,0x1
    1140:	01170023          	sb	a7,0(a4)
    1144:	010700a3          	sb	a6,1(a4)
    1148:	00b70123          	sb	a1,2(a4)
    114c:	00d701a3          	sb	a3,3(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1150:	00470713          	addi	a4,a4,4
    1154:	f6e29ae3          	bne	t0,a4,10c8 <avgpool1d.constprop.2+0x44>
}
    1158:	00c12403          	lw	s0,12(sp)
    115c:	01010113          	addi	sp,sp,16
    1160:	00008067          	ret
    1164:	00008067          	ret

00001168 <bench_avg.constprop.2>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1168:	fff60713          	addi	a4,a2,-1
    116c:	00b70733          	add	a4,a4,a1
    1170:	02c75733          	divu	a4,a4,a2
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
    1174:	fd010113          	addi	sp,sp,-48
    1178:	800077b7          	lui	a5,0x80007
    fill_i8(buf_a, len_in * ch, &state);
    117c:	00259893          	slli	a7,a1,0x2
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
    1180:	02812423          	sw	s0,40(sp)
    1184:	00058693          	mv	a3,a1
    1188:	00050413          	mv	s0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    118c:	001965b7          	lui	a1,0x196
    1190:	0d878513          	addi	a0,a5,216 # 800070d8 <buf_a>
    1194:	3c6ef337          	lui	t1,0x3c6ef
    uint32_t state = UINT32_C(0x71000000) + id;
    1198:	710007b7          	lui	a5,0x71000
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
    119c:	02112623          	sw	ra,44(sp)
    11a0:	02912223          	sw	s1,36(sp)
    11a4:	00a888b3          	add	a7,a7,a0
    uint32_t state = UINT32_C(0x71000000) + id;
    11a8:	00f407b3          	add	a5,s0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11ac:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    11b0:	35f30313          	addi	t1,t1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    11b4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    11b8:	00150513          	addi	a0,a0,1 # fff50001 <__crt0_stack_top+0x7ff40001>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    11bc:	006787b3          	add	a5,a5,t1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    11c0:	0187d813          	srli	a6,a5,0x18
    11c4:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
    11c8:	ff050fa3          	sb	a6,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
    11cc:	fea894e3          	bne	a7,a0,11b4 <bench_avg.constprop.2+0x4c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11d0:	b00024f3          	csrr	s1,mcycle
    avgpool1d(buf_a, buf_out, len_in, len_out, ch, stride);
    11d4:	00070593          	mv	a1,a4
    11d8:	00068513          	mv	a0,a3
    11dc:	00c12e23          	sw	a2,28(sp)
    11e0:	00e12c23          	sw	a4,24(sp)
    11e4:	00d12a23          	sw	a3,20(sp)
    11e8:	e9dff0ef          	jal	1084 <avgpool1d.constprop.2>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    11ec:	b00025f3          	csrr	a1,mcycle
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    11f0:	01812703          	lw	a4,24(sp)
    11f4:	80005537          	lui	a0,0x80005
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    11f8:	01c12603          	lw	a2,28(sp)
    11fc:	01412683          	lw	a3,20(sp)
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1200:	00271313          	slli	t1,a4,0x2
    1204:	0d050513          	addi	a0,a0,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
    1208:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    120c:	01000e37          	lui	t3,0x1000
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1210:	409585b3          	sub	a1,a1,s1
    for (uint32_t i = 0; i < count; ++i)
    1214:	00a30333          	add	t1,t1,a0
    uint32_t hash = UINT32_C(2166136261);
    1218:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    121c:	193e0e13          	addi	t3,t3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    1220:	00054803          	lbu	a6,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    1224:	00150513          	addi	a0,a0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    1228:	00f847b3          	xor	a5,a6,a5
    122c:	03c787b3          	mul	a5,a5,t3
    for (uint32_t i = 0; i < count; ++i)
    1230:	fea318e3          	bne	t1,a0,1220 <bench_avg.constprop.2+0xb8>
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1234:	00b12023          	sw	a1,0(sp)
    1238:	00400813          	li	a6,4
    123c:	000055b7          	lui	a1,0x5
    1240:	00f12223          	sw	a5,4(sp)
    1244:	00060893          	mv	a7,a2
    1248:	00080793          	mv	a5,a6
    124c:	00040613          	mv	a2,s0
    1250:	e3058593          	addi	a1,a1,-464 # 4e30 <__fini_array_end+0x28>
    1254:	fff50537          	lui	a0,0xfff50
    1258:	2e9030ef          	jal	4d40 <neorv32_uart_printf>
}
    125c:	02c12083          	lw	ra,44(sp)
    1260:	02812403          	lw	s0,40(sp)
    1264:	02412483          	lw	s1,36(sp)
    1268:	03010113          	addi	sp,sp,48
    126c:	00008067          	ret

00001270 <avgpool1d.constprop.3>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1270:	08058c63          	beqz	a1,1308 <avgpool1d.constprop.3+0x98>
    1274:	800057b7          	lui	a5,0x80005
    1278:	00159593          	slli	a1,a1,0x1
    127c:	0d078793          	addi	a5,a5,208 # 800050d0 <buf_out>
    1280:	80007737          	lui	a4,0x80007
    1284:	00f58e33          	add	t3,a1,a5
    1288:	0d870713          	addi	a4,a4,216 # 800070d8 <buf_a>
    128c:	00161e93          	slli	t4,a2,0x1
    1290:	00100813          	li	a6,1
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
    1294:	00070583          	lb	a1,0(a4)
    1298:	00170683          	lb	a3,1(a4)
        if (i0 + 1U < len_in) {
    129c:	02a86463          	bltu	a6,a0,12c4 <avgpool1d.constprop.3+0x54>
                out[pos * ch + c] = in[i0 * ch + c];
    12a0:	00b78023          	sb	a1,0(a5)
                out[pos * ch + c] = (int8_t)(sum / 2);
    12a4:	00d780a3          	sb	a3,1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    12a8:	00278793          	addi	a5,a5,2
    12ac:	05c78e63          	beq	a5,t3,1308 <avgpool1d.constprop.3+0x98>
    12b0:	01d70733          	add	a4,a4,t4
    12b4:	00c80833          	add	a6,a6,a2
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
    12b8:	00070583          	lb	a1,0(a4)
    12bc:	00170683          	lb	a3,1(a4)
        if (i0 + 1U < len_in) {
    12c0:	fea870e3          	bgeu	a6,a0,12a0 <avgpool1d.constprop.3+0x30>
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
    12c4:	00270303          	lb	t1,2(a4)
    12c8:	00370883          	lb	a7,3(a4)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    12cc:	00278793          	addi	a5,a5,2
                const int32_t sum = (int32_t)in[i0 * ch + c] + (int32_t)in[(i0 + 1U) * ch + c];
    12d0:	00b30333          	add	t1,t1,a1
    12d4:	00d888b3          	add	a7,a7,a3
                out[pos * ch + c] = (int8_t)(sum / 2);
    12d8:	01f35593          	srli	a1,t1,0x1f
    12dc:	01f8d693          	srli	a3,a7,0x1f
    12e0:	006585b3          	add	a1,a1,t1
    12e4:	011686b3          	add	a3,a3,a7
    12e8:	4015d593          	srai	a1,a1,0x1
    12ec:	4016d693          	srai	a3,a3,0x1
    12f0:	feb78f23          	sb	a1,-2(a5)
    12f4:	fed78fa3          	sb	a3,-1(a5)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    12f8:	00c80833          	add	a6,a6,a2
    12fc:	00fe0663          	beq	t3,a5,1308 <avgpool1d.constprop.3+0x98>
    1300:	01d70733          	add	a4,a4,t4
    1304:	f91ff06f          	j	1294 <avgpool1d.constprop.3+0x24>
}
    1308:	00008067          	ret

0000130c <bench_avg.constprop.3>:
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    130c:	fff60713          	addi	a4,a2,-1
    1310:	00b70733          	add	a4,a4,a1
    1314:	02c75733          	divu	a4,a4,a2
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
    1318:	fd010113          	addi	sp,sp,-48
    131c:	800077b7          	lui	a5,0x80007
    fill_i8(buf_a, len_in * ch, &state);
    1320:	00159893          	slli	a7,a1,0x1
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
    1324:	02812423          	sw	s0,40(sp)
    1328:	00058693          	mv	a3,a1
    132c:	00050413          	mv	s0,a0
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1330:	001965b7          	lui	a1,0x196
    1334:	0d878513          	addi	a0,a5,216 # 800070d8 <buf_a>
    1338:	3c6ef337          	lui	t1,0x3c6ef
    uint32_t state = UINT32_C(0x71000000) + id;
    133c:	710007b7          	lui	a5,0x71000
static void bench_avg(uint32_t id, uint32_t len_in, uint32_t ch, uint32_t stride) {
    1340:	02112623          	sw	ra,44(sp)
    1344:	02912223          	sw	s1,36(sp)
    1348:	00a888b3          	add	a7,a7,a0
    uint32_t state = UINT32_C(0x71000000) + id;
    134c:	00f407b3          	add	a5,s0,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1350:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1354:	35f30313          	addi	t1,t1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    1358:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    135c:	00150513          	addi	a0,a0,1 # fff50001 <__crt0_stack_top+0x7ff40001>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1360:	006787b3          	add	a5,a5,t1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    1364:	0187d813          	srli	a6,a5,0x18
    1368:	f8080813          	addi	a6,a6,-128
        dst[i] = lcg_i8(state);
    136c:	ff050fa3          	sb	a6,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
    1370:	fea894e3          	bne	a7,a0,1358 <bench_avg.constprop.3+0x4c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1374:	b00024f3          	csrr	s1,mcycle
    avgpool1d(buf_a, buf_out, len_in, len_out, ch, stride);
    1378:	00070593          	mv	a1,a4
    137c:	00068513          	mv	a0,a3
    1380:	00c12e23          	sw	a2,28(sp)
    1384:	00e12c23          	sw	a4,24(sp)
    1388:	00d12a23          	sw	a3,20(sp)
    138c:	ee5ff0ef          	jal	1270 <avgpool1d.constprop.3>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    1390:	b00025f3          	csrr	a1,mcycle
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    1394:	01812703          	lw	a4,24(sp)
    1398:	80005537          	lui	a0,0x80005
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    139c:	01c12603          	lw	a2,28(sp)
    13a0:	01412683          	lw	a3,20(sp)
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    13a4:	00171313          	slli	t1,a4,0x1
    13a8:	0d050513          	addi	a0,a0,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
    13ac:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    13b0:	01000e37          	lui	t3,0x1000
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    13b4:	409585b3          	sub	a1,a1,s1
    for (uint32_t i = 0; i < count; ++i)
    13b8:	00a30333          	add	t1,t1,a0
    uint32_t hash = UINT32_C(2166136261);
    13bc:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    13c0:	193e0e13          	addi	t3,t3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    13c4:	00054803          	lbu	a6,0(a0)
    for (uint32_t i = 0; i < count; ++i)
    13c8:	00150513          	addi	a0,a0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    13cc:	00f847b3          	xor	a5,a6,a5
    13d0:	03c787b3          	mul	a5,a5,t3
    for (uint32_t i = 0; i < count; ++i)
    13d4:	fea318e3          	bne	t1,a0,13c4 <bench_avg.constprop.3+0xb8>
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    13d8:	00b12023          	sw	a1,0(sp)
    13dc:	00200813          	li	a6,2
    13e0:	000055b7          	lui	a1,0x5
    13e4:	00f12223          	sw	a5,4(sp)
    13e8:	00060893          	mv	a7,a2
    13ec:	00080793          	mv	a5,a6
    13f0:	00040613          	mv	a2,s0
    13f4:	e3058593          	addi	a1,a1,-464 # 4e30 <__fini_array_end+0x28>
    13f8:	fff50537          	lui	a0,0xfff50
    13fc:	145030ef          	jal	4d40 <neorv32_uart_printf>
}
    1400:	02c12083          	lw	ra,44(sp)
    1404:	02812403          	lw	s0,40(sp)
    1408:	02412483          	lw	s1,36(sp)
    140c:	03010113          	addi	sp,sp,48
    1410:	00008067          	ret

00001414 <requantize_i32.constprop.0>:
    for (uint32_t pos = 0; pos < len; ++pos) {
    1414:	28050263          	beqz	a0,1698 <requantize_i32.constprop.0+0x284>
    const uint32_t shift = q_shift[ch];
    1418:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) void requantize_i32(
    141c:	fc010113          	addi	sp,sp,-64
    const uint32_t shift = q_shift[ch];
    1420:	00078793          	mv	a5,a5
    1424:	0087a383          	lw	t2,8(a5) # 80000008 <q_shift+0x8>
    1428:	00c7a283          	lw	t0,12(a5)
static __attribute__((noinline)) void requantize_i32(
    142c:	02812e23          	sw	s0,60(sp)
    1430:	02912c23          	sw	s1,56(sp)
    const uint32_t shift = q_shift[ch];
    1434:	0047a403          	lw	s0,4(a5)
    1438:	0007a483          	lw	s1,0(a5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    143c:	80000737          	lui	a4,0x80000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1440:	00100793          	li	a5,1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1444:	04070713          	addi	a4,a4,64 # 80000040 <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1448:	00979fb3          	sll	t6,a5,s1
    144c:	00879f33          	sll	t5,a5,s0
    1450:	00779eb3          	sll	t4,a5,t2
    1454:	005797b3          	sll	a5,a5,t0
    1458:	00451613          	slli	a2,a0,0x4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    145c:	00072e03          	lw	t3,0(a4)
    1460:	00472303          	lw	t1,4(a4)
    1464:	00872883          	lw	a7,8(a4)
    1468:	00c72803          	lw	a6,12(a4)
    const int32_t corrected = raw + q_bias[ch];
    146c:	80001737          	lui	a4,0x80001
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1470:	fff78513          	addi	a0,a5,-1
    const int32_t corrected = raw + q_bias[ch];
    1474:	88018693          	addi	a3,gp,-1920 # 80000080 <q_bias>
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1478:	00155793          	srli	a5,a0,0x1
    147c:	0c070713          	addi	a4,a4,192 # 800010c0 <acc_buf>
static __attribute__((noinline)) void requantize_i32(
    1480:	03512423          	sw	s5,40(sp)
    1484:	03612223          	sw	s6,36(sp)
    const int32_t corrected = raw + q_bias[ch];
    1488:	00c6aa83          	lw	s5,12(a3)
    148c:	0086ab03          	lw	s6,8(a3)
static __attribute__((noinline)) void requantize_i32(
    1490:	03712023          	sw	s7,32(sp)
    1494:	01812e23          	sw	s8,28(sp)
    const int32_t corrected = raw + q_bias[ch];
    1498:	0046ab83          	lw	s7,4(a3)
    149c:	0006ac03          	lw	s8,0(a3)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    14a0:	ffff8f93          	addi	t6,t6,-1
    14a4:	ffff0f13          	addi	t5,t5,-1
    14a8:	fffe8e93          	addi	t4,t4,-1
    14ac:	800056b7          	lui	a3,0x80005
    const uint32_t threshold = (mask >> 1) + (high < 0);
    14b0:	00f12623          	sw	a5,12(sp)
    14b4:	00e607b3          	add	a5,a2,a4
static __attribute__((noinline)) void requantize_i32(
    14b8:	03212a23          	sw	s2,52(sp)
    14bc:	03312823          	sw	s3,48(sp)
    14c0:	03412623          	sw	s4,44(sp)
    14c4:	01912c23          	sw	s9,24(sp)
    14c8:	01a12a23          	sw	s10,20(sp)
    14cc:	01b12823          	sw	s11,16(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    14d0:	001fda13          	srli	s4,t6,0x1
    14d4:	001f5993          	srli	s3,t5,0x1
    14d8:	001ed913          	srli	s2,t4,0x1
    14dc:	00f12423          	sw	a5,8(sp)
    14e0:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    14e4:	40000637          	lui	a2,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    14e8:	07f00593          	li	a1,127
    const int32_t corrected = raw + q_bias[ch];
    14ec:	00072d83          	lw	s11,0(a4)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    14f0:	00000d13          	li	s10,0
    const int32_t corrected = raw + q_bias[ch];
    14f4:	01bc0db3          	add	s11,s8,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
    14f8:	03cd8cb3          	mul	s9,s11,t3
    14fc:	03cd9db3          	mulh	s11,s11,t3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1500:	00cc87b3          	add	a5,s9,a2
    1504:	0197bcb3          	sltu	s9,a5,s9
    1508:	01f7d793          	srli	a5,a5,0x1f
    150c:	01bc8cb3          	add	s9,s9,s11
    1510:	001c9c93          	slli	s9,s9,0x1
    1514:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1518:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    151c:	00fffdb3          	and	s11,t6,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1520:	014c8cb3          	add	s9,s9,s4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1524:	01bcbcb3          	sltu	s9,s9,s11
    1528:	4097d7b3          	sra	a5,a5,s1
    152c:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1530:	000cc863          	bltz	s9,1540 <requantize_i32.constprop.0+0x12c>
    1534:	07f00d13          	li	s10,127
    1538:	0195c463          	blt	a1,s9,1540 <requantize_i32.constprop.0+0x12c>
    153c:	000c8d13          	mv	s10,s9
    const int32_t corrected = raw + q_bias[ch];
    1540:	00472d83          	lw	s11,4(a4)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    1544:	01a68023          	sb	s10,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1548:	00000d13          	li	s10,0
    const int32_t corrected = raw + q_bias[ch];
    154c:	01bb8db3          	add	s11,s7,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1550:	026d8cb3          	mul	s9,s11,t1
    1554:	026d9db3          	mulh	s11,s11,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1558:	00cc87b3          	add	a5,s9,a2
    155c:	0197bcb3          	sltu	s9,a5,s9
    1560:	01f7d793          	srli	a5,a5,0x1f
    1564:	01bc8cb3          	add	s9,s9,s11
    1568:	001c9c93          	slli	s9,s9,0x1
    156c:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1570:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1574:	00ff7db3          	and	s11,t5,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1578:	013c8cb3          	add	s9,s9,s3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    157c:	01bcbcb3          	sltu	s9,s9,s11
    1580:	4087d7b3          	sra	a5,a5,s0
    1584:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1588:	000cc863          	bltz	s9,1598 <requantize_i32.constprop.0+0x184>
    158c:	07f00d13          	li	s10,127
    1590:	0195c463          	blt	a1,s9,1598 <requantize_i32.constprop.0+0x184>
    1594:	000c8d13          	mv	s10,s9
    const int32_t corrected = raw + q_bias[ch];
    1598:	00872d83          	lw	s11,8(a4)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    159c:	01a680a3          	sb	s10,1(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    15a0:	00000d13          	li	s10,0
    const int32_t corrected = raw + q_bias[ch];
    15a4:	01bb0db3          	add	s11,s6,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
    15a8:	031d8cb3          	mul	s9,s11,a7
    15ac:	031d9db3          	mulh	s11,s11,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    15b0:	00cc87b3          	add	a5,s9,a2
    15b4:	0197bcb3          	sltu	s9,a5,s9
    15b8:	01f7d793          	srli	a5,a5,0x1f
    15bc:	01bc8cb3          	add	s9,s9,s11
    15c0:	001c9c93          	slli	s9,s9,0x1
    15c4:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    15c8:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    15cc:	00fefdb3          	and	s11,t4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    15d0:	012c8cb3          	add	s9,s9,s2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    15d4:	01bcbcb3          	sltu	s9,s9,s11
    15d8:	4077d7b3          	sra	a5,a5,t2
    15dc:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    15e0:	000cc863          	bltz	s9,15f0 <requantize_i32.constprop.0+0x1dc>
    15e4:	07f00d13          	li	s10,127
    15e8:	0195c463          	blt	a1,s9,15f0 <requantize_i32.constprop.0+0x1dc>
    15ec:	000c8d13          	mv	s10,s9
    const int32_t corrected = raw + q_bias[ch];
    15f0:	00c72d83          	lw	s11,12(a4)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    15f4:	01a68123          	sb	s10,2(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    15f8:	00000d13          	li	s10,0
    const int32_t corrected = raw + q_bias[ch];
    15fc:	01ba8db3          	add	s11,s5,s11
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1600:	030d8cb3          	mul	s9,s11,a6
    1604:	030d9db3          	mulh	s11,s11,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1608:	00cc87b3          	add	a5,s9,a2
    160c:	0197bcb3          	sltu	s9,a5,s9
    1610:	01f7d793          	srli	a5,a5,0x1f
    1614:	01bc8cb3          	add	s9,s9,s11
    1618:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    161c:	00c12d83          	lw	s11,12(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1620:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1624:	01f7dc93          	srli	s9,a5,0x1f
    1628:	01bc8cb3          	add	s9,s9,s11
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    162c:	00f57db3          	and	s11,a0,a5
    1630:	01bcbcb3          	sltu	s9,s9,s11
    1634:	4057d7b3          	sra	a5,a5,t0
    1638:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    163c:	000cc863          	bltz	s9,164c <requantize_i32.constprop.0+0x238>
    1640:	07f00d13          	li	s10,127
    1644:	0195c463          	blt	a1,s9,164c <requantize_i32.constprop.0+0x238>
    1648:	000c8d13          	mv	s10,s9
    for (uint32_t pos = 0; pos < len; ++pos) {
    164c:	00812783          	lw	a5,8(sp)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    1650:	01a681a3          	sb	s10,3(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1654:	01070713          	addi	a4,a4,16
    1658:	00468693          	addi	a3,a3,4
    165c:	e8e798e3          	bne	a5,a4,14ec <requantize_i32.constprop.0+0xd8>
}
    1660:	03c12403          	lw	s0,60(sp)
    1664:	03812483          	lw	s1,56(sp)
    1668:	03412903          	lw	s2,52(sp)
    166c:	03012983          	lw	s3,48(sp)
    1670:	02c12a03          	lw	s4,44(sp)
    1674:	02812a83          	lw	s5,40(sp)
    1678:	02412b03          	lw	s6,36(sp)
    167c:	02012b83          	lw	s7,32(sp)
    1680:	01c12c03          	lw	s8,28(sp)
    1684:	01812c83          	lw	s9,24(sp)
    1688:	01412d03          	lw	s10,20(sp)
    168c:	01012d83          	lw	s11,16(sp)
    1690:	04010113          	addi	sp,sp,64
    1694:	00008067          	ret
    1698:	00008067          	ret

0000169c <conv1d_mac.constprop.0>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    169c:	24050e63          	beqz	a0,18f8 <conv1d_mac.constprop.0+0x25c>
static __attribute__((noinline)) void conv1d_mac(
    16a0:	fd010113          	addi	sp,sp,-48
    16a4:	02812623          	sw	s0,44(sp)
    16a8:	02912423          	sw	s1,40(sp)
    16ac:	03212223          	sw	s2,36(sp)
    16b0:	03312023          	sw	s3,32(sp)
    16b4:	01412e23          	sw	s4,28(sp)
    16b8:	01512c23          	sw	s5,24(sp)
    16bc:	01612a23          	sw	s6,20(sp)
    16c0:	01712823          	sw	s7,16(sp)
    16c4:	01812623          	sw	s8,12(sp)
    16c8:	01912423          	sw	s9,8(sp)
    16cc:	fff50413          	addi	s0,a0,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    16d0:	1f800793          	li	a5,504
    16d4:	2087ee63          	bltu	a5,s0,18f0 <conv1d_mac.constprop.0+0x254>
    16d8:	80001fb7          	lui	t6,0x80001
    16dc:	0c0f8f93          	addi	t6,t6,192 # 800010c0 <acc_buf>
    16e0:	80007a37          	lui	s4,0x80007
    16e4:	800009b7          	lui	s3,0x80000
    16e8:	800002b7          	lui	t0,0x80000
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    16ec:	000f8913          	mv	s2,t6
    16f0:	0d8a0a13          	addi	s4,s4,216 # 800070d8 <buf_a>
    16f4:	0c098993          	addi	s3,s3,192 # 800000c0 <weights>
    16f8:	14028293          	addi	t0,t0,320 # 80000140 <weights+0x80>
    16fc:	ffa40393          	addi	t2,s0,-6
    1700:	ff900493          	li	s1,-7
    1704:	41f4d713          	srai	a4,s1,0x1f
    1708:	409007b3          	neg	a5,s1
    170c:	00e7f7b3          	and	a5,a5,a4
    1710:	00748593          	addi	a1,s1,7
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
    1714:	00b785b3          	add	a1,a5,a1
    1718:	00159593          	slli	a1,a1,0x1
    171c:	00379793          	slli	a5,a5,0x3
    1720:	00ba05b3          	add	a1,s4,a1
    1724:	00f987b3          	add	a5,s3,a5
        int32_t sums[MAX_C] = {0};
    1728:	00000313          	li	t1,0
    172c:	00000e13          	li	t3,0
    1730:	00000e93          	li	t4,0
    1734:	00000f13          	li	t5,0
                const int32_t a = in_ptr[ic];
    1738:	ff258603          	lb	a2,-14(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    173c:	00078c83          	lb	s9,0(a5)
    1740:	00178c03          	lb	s8,1(a5)
    1744:	00278b83          	lb	s7,2(a5)
    1748:	00378703          	lb	a4,3(a5)
                const int32_t a = in_ptr[ic];
    174c:	ff358683          	lb	a3,-13(a1)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    1750:	00478883          	lb	a7,4(a5)
    1754:	00578803          	lb	a6,5(a5)
    1758:	00678b03          	lb	s6,6(a5)
    175c:	00778a83          	lb	s5,7(a5)
    1760:	02cc8cb3          	mul	s9,s9,a2
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    1764:	00878793          	addi	a5,a5,8
    1768:	00258593          	addi	a1,a1,2
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    176c:	02cc0c33          	mul	s8,s8,a2
    1770:	01ec8f33          	add	t5,s9,t5
    1774:	02cb8bb3          	mul	s7,s7,a2
    1778:	01dc0eb3          	add	t4,s8,t4
    177c:	02c70733          	mul	a4,a4,a2
    1780:	01cb8e33          	add	t3,s7,t3
    1784:	02d888b3          	mul	a7,a7,a3
    1788:	00670733          	add	a4,a4,t1
    178c:	02d80833          	mul	a6,a6,a3
    1790:	011f0f33          	add	t5,t5,a7
    1794:	02db0633          	mul	a2,s6,a3
    1798:	010e8eb3          	add	t4,t4,a6
    179c:	02da86b3          	mul	a3,s5,a3
    17a0:	00ce0e33          	add	t3,t3,a2
    17a4:	00d70333          	add	t1,a4,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    17a8:	f8f298e3          	bne	t0,a5,1738 <conv1d_mac.constprop.0+0x9c>
            out[pos * c_out + oc] = sums[oc];
    17ac:	01e92023          	sw	t5,0(s2)
    17b0:	01d92223          	sw	t4,4(s2)
    17b4:	01c92423          	sw	t3,8(s2)
    17b8:	00692623          	sw	t1,12(s2)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    17bc:	00148493          	addi	s1,s1,1
    17c0:	01090913          	addi	s2,s2,16
    17c4:	f49390e3          	bne	t2,s1,1704 <conv1d_mac.constprop.0+0x68>
    17c8:	00140793          	addi	a5,s0,1
    17cc:	0ea7fa63          	bgeu	a5,a0,18c0 <conv1d_mac.constprop.0+0x224>
    17d0:	010f8f93          	addi	t6,t6,16
    17d4:	00441793          	slli	a5,s0,0x4
    17d8:	20700913          	li	s2,519
    17dc:	ff950513          	addi	a0,a0,-7
    17e0:	00ff84b3          	add	s1,t6,a5
    17e4:	40890933          	sub	s2,s2,s0
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
    17e8:	407002b3          	neg	t0,t2
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
    17ec:	01000a93          	li	s5,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
    17f0:	0003c863          	bltz	t2,1800 <conv1d_mac.constprop.0+0x164>
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    17f4:	10090463          	beqz	s2,18fc <conv1d_mac.constprop.0+0x260>
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
    17f8:	00090a93          	mv	s5,s2
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    17fc:	00000293          	li	t0,0
    1800:	00738713          	addi	a4,t2,7
    1804:	00570733          	add	a4,a4,t0
    1808:	00171713          	slli	a4,a4,0x1
    180c:	00329793          	slli	a5,t0,0x3
    1810:	00ea0733          	add	a4,s4,a4
    1814:	00f987b3          	add	a5,s3,a5
        int32_t sums[MAX_C] = {0};
    1818:	00000e13          	li	t3,0
    181c:	00000e93          	li	t4,0
    1820:	00000f13          	li	t5,0
    1824:	00000f93          	li	t6,0
                const int32_t a = in_ptr[ic];
    1828:	ff270583          	lb	a1,-14(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    182c:	00078c03          	lb	s8,0(a5)
    1830:	00178b83          	lb	s7,1(a5)
    1834:	00278603          	lb	a2,2(a5)
    1838:	00378683          	lb	a3,3(a5)
                const int32_t a = in_ptr[ic];
    183c:	ff370403          	lb	s0,-13(a4)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    1840:	00478303          	lb	t1,4(a5)
    1844:	00578883          	lb	a7,5(a5)
    1848:	00678803          	lb	a6,6(a5)
    184c:	00778b03          	lb	s6,7(a5)
    1850:	02bc0c33          	mul	s8,s8,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    1854:	00128293          	addi	t0,t0,1
    1858:	00270713          	addi	a4,a4,2
    185c:	00878793          	addi	a5,a5,8
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    1860:	02bb8bb3          	mul	s7,s7,a1
    1864:	01fc0fb3          	add	t6,s8,t6
    1868:	02b60633          	mul	a2,a2,a1
    186c:	01eb8f33          	add	t5,s7,t5
    1870:	02b686b3          	mul	a3,a3,a1
    1874:	01d60633          	add	a2,a2,t4
    1878:	02830333          	mul	t1,t1,s0
    187c:	01c686b3          	add	a3,a3,t3
    1880:	028888b3          	mul	a7,a7,s0
    1884:	006f8fb3          	add	t6,t6,t1
    1888:	02880833          	mul	a6,a6,s0
    188c:	011f0f33          	add	t5,t5,a7
    1890:	028b05b3          	mul	a1,s6,s0
    1894:	01060eb3          	add	t4,a2,a6
    1898:	00b68e33          	add	t3,a3,a1
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    189c:	f952e6e3          	bltu	t0,s5,1828 <conv1d_mac.constprop.0+0x18c>
            out[pos * c_out + oc] = sums[oc];
    18a0:	01f4a023          	sw	t6,0(s1)
    18a4:	01e4a223          	sw	t5,4(s1)
    18a8:	01d4a423          	sw	t4,8(s1)
    18ac:	01c4a623          	sw	t3,12(s1)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    18b0:	00138393          	addi	t2,t2,1
    18b4:	01048493          	addi	s1,s1,16
    18b8:	fff90913          	addi	s2,s2,-1
    18bc:	f27516e3          	bne	a0,t2,17e8 <conv1d_mac.constprop.0+0x14c>
}
    18c0:	02c12403          	lw	s0,44(sp)
    18c4:	02812483          	lw	s1,40(sp)
    18c8:	02412903          	lw	s2,36(sp)
    18cc:	02012983          	lw	s3,32(sp)
    18d0:	01c12a03          	lw	s4,28(sp)
    18d4:	01812a83          	lw	s5,24(sp)
    18d8:	01412b03          	lw	s6,20(sp)
    18dc:	01012b83          	lw	s7,16(sp)
    18e0:	00c12c03          	lw	s8,12(sp)
    18e4:	00812c83          	lw	s9,8(sp)
    18e8:	03010113          	addi	sp,sp,48
    18ec:	00008067          	ret
    18f0:	00078413          	mv	s0,a5
    18f4:	de5ff06f          	j	16d8 <conv1d_mac.constprop.0+0x3c>
    18f8:	00008067          	ret
        int32_t sums[MAX_C] = {0};
    18fc:	00000e13          	li	t3,0
    1900:	00000e93          	li	t4,0
    1904:	00000f13          	li	t5,0
    1908:	00000f93          	li	t6,0
    190c:	f95ff06f          	j	18a0 <conv1d_mac.constprop.0+0x204>

00001910 <conv1d_mac.constprop.1>:
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1910:	12058c63          	beqz	a1,1a48 <conv1d_mac.constprop.1+0x138>
static __attribute__((noinline)) void conv1d_mac(
    1914:	ff010113          	addi	sp,sp,-16
    1918:	800013b7          	lui	t2,0x80001
    191c:	00912423          	sw	s1,8(sp)
    1920:	01212223          	sw	s2,4(sp)
    1924:	00359593          	slli	a1,a1,0x3
    1928:	0c038393          	addi	t2,t2,192 # 800010c0 <acc_buf>
    192c:	80007937          	lui	s2,0x80007
    1930:	800004b7          	lui	s1,0x80000
    1934:	00812623          	sw	s0,12(sp)
    1938:	01312023          	sw	s3,0(sp)
    193c:	00050413          	mv	s0,a0
    1940:	00068993          	mv	s3,a3
    1944:	00758533          	add	a0,a1,t2
    1948:	0d890913          	addi	s2,s2,216 # 800070d8 <buf_a>
    194c:	0c048493          	addi	s1,s1,192 # 800000c0 <weights>
    1950:	00161f93          	slli	t6,a2,0x1
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1954:	ff900693          	li	a3,-7
            for (uint32_t ic = 0; ic < c_in; ++ic) {
    1958:	00200293          	li	t0,2
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
    195c:	40d008b3          	neg	a7,a3
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
    1960:	01000f13          	li	t5,16
        const uint32_t first_tap = first_in < 0 ? (uint32_t)(-first_in) : 0U;
    1964:	0006cc63          	bltz	a3,197c <conv1d_mac.constprop.1+0x6c>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
    1968:	00f68793          	addi	a5,a3,15
    196c:	0c87c863          	blt	a5,s0,1a3c <conv1d_mac.constprop.1+0x12c>
    1970:	40d40f33          	sub	t5,s0,a3
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    1974:	00000893          	li	a7,0
    1978:	08d40c63          	beq	s0,a3,1a10 <conv1d_mac.constprop.1+0x100>
    197c:	01168833          	add	a6,a3,a7
    1980:	02c80833          	mul	a6,a6,a2
        int32_t sums[MAX_C] = {0};
    1984:	00000313          	li	t1,0
    1988:	00000e13          	li	t3,0
    198c:	03f887b3          	mul	a5,a7,t6
    1990:	01280833          	add	a6,a6,s2
    1994:	009787b3          	add	a5,a5,s1
                const int32_t a = in_ptr[ic];
    1998:	00080e83          	lb	t4,0(a6)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    199c:	00078583          	lb	a1,0(a5)
    19a0:	00178703          	lb	a4,1(a5)
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    19a4:	00188893          	addi	a7,a7,1
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    19a8:	03d585b3          	mul	a1,a1,t4
    19ac:	03d70733          	mul	a4,a4,t4
    19b0:	00be0e33          	add	t3,t3,a1
    19b4:	00e30333          	add	t1,t1,a4
            for (uint32_t ic = 0; ic < c_in; ++ic) {
    19b8:	02561063          	bne	a2,t0,19d8 <conv1d_mac.constprop.1+0xc8>
                const int32_t a = in_ptr[ic];
    19bc:	00180e83          	lb	t4,1(a6)
                    sums[oc] += a * w_ptr[ic * c_out + oc];
    19c0:	00278583          	lb	a1,2(a5)
    19c4:	00378703          	lb	a4,3(a5)
    19c8:	03d585b3          	mul	a1,a1,t4
    19cc:	03d70733          	mul	a4,a4,t4
    19d0:	00be0e33          	add	t3,t3,a1
    19d4:	00e30333          	add	t1,t1,a4
        for (uint32_t tap = first_tap; tap < end_tap; ++tap) {
    19d8:	00c80833          	add	a6,a6,a2
    19dc:	01f787b3          	add	a5,a5,t6
    19e0:	fbe8ece3          	bltu	a7,t5,1998 <conv1d_mac.constprop.1+0x88>
            out[pos * c_out + oc] = sums[oc];
    19e4:	01c3a023          	sw	t3,0(t2)
    19e8:	0063a223          	sw	t1,4(t2)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    19ec:	00838393          	addi	t2,t2,8
    19f0:	013686b3          	add	a3,a3,s3
    19f4:	f6a394e3          	bne	t2,a0,195c <conv1d_mac.constprop.1+0x4c>
}
    19f8:	00c12403          	lw	s0,12(sp)
    19fc:	00812483          	lw	s1,8(sp)
    1a00:	00412903          	lw	s2,4(sp)
    1a04:	00012983          	lw	s3,0(sp)
    1a08:	01010113          	addi	sp,sp,16
    1a0c:	00008067          	ret
            out[pos * c_out + oc] = sums[oc];
    1a10:	0003a023          	sw	zero,0(t2)
    1a14:	0003a223          	sw	zero,4(t2)
    for (uint32_t pos = 0; pos < len_out; ++pos) {
    1a18:	00838393          	addi	t2,t2,8
    1a1c:	fca38ee3          	beq	t2,a0,19f8 <conv1d_mac.constprop.1+0xe8>
    1a20:	013686b3          	add	a3,a3,s3
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
    1a24:	00f68793          	addi	a5,a3,15
    1a28:	40d40f33          	sub	t5,s0,a3
    1a2c:	00000893          	li	a7,0
    1a30:	f487d6e3          	bge	a5,s0,197c <conv1d_mac.constprop.1+0x6c>
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
    1a34:	01000f13          	li	t5,16
    1a38:	f45ff06f          	j	197c <conv1d_mac.constprop.1+0x6c>
            ? (uint32_t)((int32_t)len_in - first_in) : KERNEL;
    1a3c:	00000893          	li	a7,0
        const uint32_t end_tap = first_in + KERNEL > (int32_t)len_in
    1a40:	01000f13          	li	t5,16
    1a44:	f39ff06f          	j	197c <conv1d_mac.constprop.1+0x6c>
    1a48:	00008067          	ret

00001a4c <fill_qparams.constprop.0>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a4c:	00052683          	lw	a3,0(a0)
    1a50:	001967b7          	lui	a5,0x196
    1a54:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1a58:	02f686b3          	mul	a3,a3,a5
    1a5c:	3c6ef737          	lui	a4,0x3c6ef
    1a60:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a64:	88018313          	addi	t1,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1a68:	400008b7          	lui	a7,0x40000
    1a6c:	80000837          	lui	a6,0x80000
    1a70:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1a74:	800005b7          	lui	a1,0x80000
    1a78:	00058593          	mv	a1,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a7c:	00e686b3          	add	a3,a3,a4
    1a80:	02f68633          	mul	a2,a3,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1a84:	0146d693          	srli	a3,a3,0x14
    1a88:	80068693          	addi	a3,a3,-2048
    1a8c:	00d32023          	sw	a3,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1a90:	00e60633          	add	a2,a2,a4
    1a94:	02f606b3          	mul	a3,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1a98:	00261613          	slli	a2,a2,0x2
    1a9c:	00265613          	srli	a2,a2,0x2
    1aa0:	01166633          	or	a2,a2,a7
    1aa4:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1aa8:	00e686b3          	add	a3,a3,a4
    1aac:	02f68633          	mul	a2,a3,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1ab0:	0186d693          	srli	a3,a3,0x18
    1ab4:	0076f693          	andi	a3,a3,7
    1ab8:	00568693          	addi	a3,a3,5
    1abc:	00d5a023          	sw	a3,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ac0:	00e606b3          	add	a3,a2,a4
    1ac4:	02f68633          	mul	a2,a3,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1ac8:	0146d693          	srli	a3,a3,0x14
    1acc:	80068693          	addi	a3,a3,-2048
    1ad0:	00d32223          	sw	a3,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ad4:	00e60633          	add	a2,a2,a4
    1ad8:	02f606b3          	mul	a3,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1adc:	00261613          	slli	a2,a2,0x2
    1ae0:	00265613          	srli	a2,a2,0x2
    1ae4:	01166633          	or	a2,a2,a7
    1ae8:	00c82223          	sw	a2,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1aec:	00e686b3          	add	a3,a3,a4
    1af0:	02f68633          	mul	a2,a3,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1af4:	0186d693          	srli	a3,a3,0x18
    1af8:	0076f693          	andi	a3,a3,7
    1afc:	00568693          	addi	a3,a3,5
    1b00:	00d5a223          	sw	a3,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b04:	00e60633          	add	a2,a2,a4
    1b08:	02f606b3          	mul	a3,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1b0c:	01465613          	srli	a2,a2,0x14
    1b10:	80060613          	addi	a2,a2,-2048 # 3ffff800 <__neorv32_ram_size+0x3ffef800>
    1b14:	00c32423          	sw	a2,8(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b18:	00e686b3          	add	a3,a3,a4
    1b1c:	02f687b3          	mul	a5,a3,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b20:	00269693          	slli	a3,a3,0x2
    1b24:	0026d693          	srli	a3,a3,0x2
    1b28:	0116e6b3          	or	a3,a3,a7
    1b2c:	00d82423          	sw	a3,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b30:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1b34:	0187d713          	srli	a4,a5,0x18
    1b38:	00777713          	andi	a4,a4,7
    1b3c:	00570713          	addi	a4,a4,5
    1b40:	00f52023          	sw	a5,0(a0)
    1b44:	00e5a423          	sw	a4,8(a1)
}
    1b48:	00008067          	ret

00001b4c <fill_qparams.constprop.3>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b4c:	00052683          	lw	a3,0(a0)
    1b50:	001967b7          	lui	a5,0x196
    1b54:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1b58:	02f686b3          	mul	a3,a3,a5
    1b5c:	3c6ef737          	lui	a4,0x3c6ef
    1b60:	35f70713          	addi	a4,a4,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1b64:	88018313          	addi	t1,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b68:	400008b7          	lui	a7,0x40000
    1b6c:	80000837          	lui	a6,0x80000
    1b70:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1b74:	800005b7          	lui	a1,0x80000
    1b78:	00058593          	mv	a1,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b7c:	00e686b3          	add	a3,a3,a4
    1b80:	02f68633          	mul	a2,a3,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1b84:	0146d693          	srli	a3,a3,0x14
    1b88:	80068693          	addi	a3,a3,-2048
    1b8c:	00d32023          	sw	a3,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1b90:	00e60633          	add	a2,a2,a4
    1b94:	02f606b3          	mul	a3,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1b98:	00261613          	slli	a2,a2,0x2
    1b9c:	00265613          	srli	a2,a2,0x2
    1ba0:	01166633          	or	a2,a2,a7
    1ba4:	00c82023          	sw	a2,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1ba8:	00e686b3          	add	a3,a3,a4
    1bac:	02f68633          	mul	a2,a3,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1bb0:	0186d693          	srli	a3,a3,0x18
    1bb4:	0076f693          	andi	a3,a3,7
    1bb8:	00568693          	addi	a3,a3,5
    1bbc:	00d5a023          	sw	a3,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1bc0:	00e606b3          	add	a3,a2,a4
    1bc4:	02f68633          	mul	a2,a3,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1bc8:	0146d693          	srli	a3,a3,0x14
    1bcc:	80068693          	addi	a3,a3,-2048
    1bd0:	00d32223          	sw	a3,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1bd4:	00e60633          	add	a2,a2,a4
    1bd8:	02f606b3          	mul	a3,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1bdc:	00261613          	slli	a2,a2,0x2
    1be0:	00265613          	srli	a2,a2,0x2
    1be4:	01166633          	or	a2,a2,a7
    1be8:	00c82223          	sw	a2,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1bec:	00e686b3          	add	a3,a3,a4
    1bf0:	02f68633          	mul	a2,a3,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1bf4:	0186d693          	srli	a3,a3,0x18
    1bf8:	0076f693          	andi	a3,a3,7
    1bfc:	00568693          	addi	a3,a3,5
    1c00:	00d5a223          	sw	a3,4(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c04:	00e606b3          	add	a3,a2,a4
    1c08:	02f68633          	mul	a2,a3,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1c0c:	0146d693          	srli	a3,a3,0x14
    1c10:	80068693          	addi	a3,a3,-2048
    1c14:	00d32423          	sw	a3,8(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c18:	00e60633          	add	a2,a2,a4
    1c1c:	02f606b3          	mul	a3,a2,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c20:	00261613          	slli	a2,a2,0x2
    1c24:	00265613          	srli	a2,a2,0x2
    1c28:	01166633          	or	a2,a2,a7
    1c2c:	00c82423          	sw	a2,8(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c30:	00e686b3          	add	a3,a3,a4
    1c34:	02f68633          	mul	a2,a3,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1c38:	0186d693          	srli	a3,a3,0x18
    1c3c:	0076f693          	andi	a3,a3,7
    1c40:	00568693          	addi	a3,a3,5
    1c44:	00d5a423          	sw	a3,8(a1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c48:	00e60633          	add	a2,a2,a4
    1c4c:	02f606b3          	mul	a3,a2,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1c50:	01465613          	srli	a2,a2,0x14
    1c54:	80060613          	addi	a2,a2,-2048
    1c58:	00c32623          	sw	a2,12(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c5c:	00e686b3          	add	a3,a3,a4
    1c60:	02f687b3          	mul	a5,a3,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1c64:	00269693          	slli	a3,a3,0x2
    1c68:	0026d693          	srli	a3,a3,0x2
    1c6c:	0116e6b3          	or	a3,a3,a7
    1c70:	00d82623          	sw	a3,12(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c74:	00e787b3          	add	a5,a5,a4
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1c78:	0187d713          	srli	a4,a5,0x18
    1c7c:	00777713          	andi	a4,a4,7
    1c80:	00570713          	addi	a4,a4,5
    1c84:	00f52023          	sw	a5,0(a0)
    1c88:	00e5a623          	sw	a4,12(a1)
}
    1c8c:	00008067          	ret

00001c90 <fill_qparams.constprop.4>:
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1c90:	00052703          	lw	a4,0(a0)
    1c94:	001967b7          	lui	a5,0x196
    1c98:	60d78793          	addi	a5,a5,1549 # 19660d <__neorv32_ram_size+0x18660d>
    1c9c:	02f70733          	mul	a4,a4,a5
    1ca0:	3c6ef637          	lui	a2,0x3c6ef
    1ca4:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1ca8:	88018313          	addi	t1,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1cac:	400008b7          	lui	a7,0x40000
    1cb0:	80000837          	lui	a6,0x80000
    1cb4:	04080813          	addi	a6,a6,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1cb8:	800005b7          	lui	a1,0x80000
    1cbc:	00058593          	mv	a1,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1cc0:	00c70733          	add	a4,a4,a2
    1cc4:	02f706b3          	mul	a3,a4,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1cc8:	01475713          	srli	a4,a4,0x14
    1ccc:	80070713          	addi	a4,a4,-2048
    1cd0:	00e32023          	sw	a4,0(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1cd4:	00c686b3          	add	a3,a3,a2
    1cd8:	02f68733          	mul	a4,a3,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1cdc:	00269693          	slli	a3,a3,0x2
    1ce0:	0026d693          	srli	a3,a3,0x2
    1ce4:	0116e6b3          	or	a3,a3,a7
    1ce8:	00d82023          	sw	a3,0(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1cec:	00c70733          	add	a4,a4,a2
    1cf0:	02f706b3          	mul	a3,a4,a5
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1cf4:	01875713          	srli	a4,a4,0x18
    1cf8:	00777713          	andi	a4,a4,7
    1cfc:	00570713          	addi	a4,a4,5
    1d00:	00e5a023          	sw	a4,0(a1) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1d04:	00c686b3          	add	a3,a3,a2
    1d08:	02f68733          	mul	a4,a3,a5
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    1d0c:	0146d693          	srli	a3,a3,0x14
    1d10:	80068693          	addi	a3,a3,-2048
    1d14:	00d32223          	sw	a3,4(t1)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1d18:	00c70733          	add	a4,a4,a2
    1d1c:	02f707b3          	mul	a5,a4,a5
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    1d20:	00271713          	slli	a4,a4,0x2
    1d24:	00275713          	srli	a4,a4,0x2
    1d28:	01176733          	or	a4,a4,a7
    1d2c:	00e82223          	sw	a4,4(a6)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    1d30:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    1d34:	0187d713          	srli	a4,a5,0x18
    1d38:	00777713          	andi	a4,a4,7
    1d3c:	00570713          	addi	a4,a4,5
    1d40:	00f52023          	sw	a5,0(a0)
    1d44:	00e5a223          	sw	a4,4(a1)
}
    1d48:	00008067          	ret

00001d4c <dense_i8.constprop.1>:
static __attribute__((noinline)) void dense_i8(
    1d4c:	fe010113          	addi	sp,sp,-32
    1d50:	80005eb7          	lui	t4,0x80005
    1d54:	80000337          	lui	t1,0x80000
    1d58:	800008b7          	lui	a7,0x80000
    1d5c:	80000837          	lui	a6,0x80000
    1d60:	80007537          	lui	a0,0x80007
    for (uint32_t c = 0; c < classes; ++c) {
    1d64:	00001fb7          	lui	t6,0x1
static __attribute__((noinline)) void dense_i8(
    1d68:	00812e23          	sw	s0,28(sp)
    1d6c:	00912c23          	sw	s1,24(sp)
    1d70:	01212a23          	sw	s2,20(sp)
    1d74:	01312823          	sw	s3,16(sp)
    1d78:	01412623          	sw	s4,12(sp)
    1d7c:	0d0e8e93          	addi	t4,t4,208 # 800050d0 <buf_out>
    1d80:	88018e13          	addi	t3,gp,-1920 # 80000080 <q_bias>
    1d84:	04030313          	addi	t1,t1,64 # 80000040 <q_mult>
    1d88:	00088893          	mv	a7,a7
    1d8c:	0c080813          	addi	a6,a6,192 # 800000c0 <weights>
    1d90:	4da50513          	addi	a0,a0,1242 # 800074da <buf_a+0x402>
    for (uint32_t c = 0; c < classes; ++c) {
    1d94:	c06f8f93          	addi	t6,t6,-1018 # c06 <avgpool1d.constprop.0+0xea>
static __attribute__((noinline)) void dense_i8(
    1d98:	00000f13          	li	t5,0
    1d9c:	800074b7          	lui	s1,0x80007
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1da0:	40000437          	lui	s0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1da4:	00100393          	li	t2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1da8:	f8000293          	li	t0,-128
    1dac:	07f00913          	li	s2,127
        for (uint32_t i = 0; i < flat_len; ++i)
    1db0:	0d848793          	addi	a5,s1,216 # 800070d8 <buf_a>
static __attribute__((noinline)) void dense_i8(
    1db4:	00080693          	mv	a3,a6
        int32_t sum = 0;
    1db8:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1dbc:	00078703          	lb	a4,0(a5)
    1dc0:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    1dc4:	00178793          	addi	a5,a5,1
    1dc8:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    1dcc:	02b70733          	mul	a4,a4,a1
    1dd0:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    1dd4:	fef514e3          	bne	a0,a5,1dbc <dense_i8.constprop.1+0x70>
    const int32_t corrected = raw + q_bias[ch];
    1dd8:	000e2703          	lw	a4,0(t3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1ddc:	00032783          	lw	a5,0(t1)
    const uint32_t shift = q_shift[ch];
    1de0:	0008aa03          	lw	s4,0(a7) # 80000000 <q_shift>
    const int32_t corrected = raw + q_bias[ch];
    1de4:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1de8:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1dec:	014399b3          	sll	s3,t2,s4
    1df0:	fff98993          	addi	s3,s3,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1df4:	0019d693          	srli	a3,s3,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1df8:	f8000593          	li	a1,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1dfc:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1e00:	008707b3          	add	a5,a4,s0
    1e04:	00e7b733          	sltu	a4,a5,a4
    1e08:	01f7d793          	srli	a5,a5,0x1f
    1e0c:	00c70733          	add	a4,a4,a2
    1e10:	00171713          	slli	a4,a4,0x1
    1e14:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1e18:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1e1c:	00f9f9b3          	and	s3,s3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1e20:	00e68733          	add	a4,a3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1e24:	4147d7b3          	sra	a5,a5,s4
    1e28:	01373733          	sltu	a4,a4,s3
    1e2c:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1e30:	0057c863          	blt	a5,t0,1e40 <dense_i8.constprop.1+0xf4>
    1e34:	07f00593          	li	a1,127
    1e38:	00f94463          	blt	s2,a5,1e40 <dense_i8.constprop.1+0xf4>
    1e3c:	00078593          	mv	a1,a5
        out[c] = requant_sample(sum, c, -128);
    1e40:	00be8023          	sb	a1,0(t4)
    for (uint32_t c = 0; c < classes; ++c) {
    1e44:	402f0f13          	addi	t5,t5,1026
    1e48:	001e8e93          	addi	t4,t4,1
    1e4c:	004e0e13          	addi	t3,t3,4
    1e50:	00430313          	addi	t1,t1,4
    1e54:	00488893          	addi	a7,a7,4
    1e58:	40280813          	addi	a6,a6,1026
    1e5c:	f5ff1ae3          	bne	t5,t6,1db0 <dense_i8.constprop.1+0x64>
}
    1e60:	01c12403          	lw	s0,28(sp)
    1e64:	01812483          	lw	s1,24(sp)
    1e68:	01412903          	lw	s2,20(sp)
    1e6c:	01012983          	lw	s3,16(sp)
    1e70:	00c12a03          	lw	s4,12(sp)
    1e74:	02010113          	addi	sp,sp,32
    1e78:	00008067          	ret

00001e7c <requantize_i32.constprop.1>:
    for (uint32_t pos = 0; pos < len; ++pos) {
    1e7c:	16050263          	beqz	a0,1fe0 <requantize_i32.constprop.1+0x164>
    const uint32_t shift = q_shift[ch];
    1e80:	800007b7          	lui	a5,0x80000
    1e84:	00078793          	mv	a5,a5
    1e88:	0007a283          	lw	t0,0(a5) # 80000000 <q_shift>
    1e8c:	0047af83          	lw	t6,4(a5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1e90:	80000737          	lui	a4,0x80000
static __attribute__((noinline)) void requantize_i32(
    1e94:	fe010113          	addi	sp,sp,-32
    const int32_t corrected = raw + q_bias[ch];
    1e98:	88018693          	addi	a3,gp,-1920 # 80000080 <q_bias>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1e9c:	00100793          	li	a5,1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1ea0:	04070713          	addi	a4,a4,64 # 80000040 <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1ea4:	00579f33          	sll	t5,a5,t0
static __attribute__((noinline)) void requantize_i32(
    1ea8:	01212a23          	sw	s2,20(sp)
    1eac:	01312823          	sw	s3,16(sp)
    const int32_t corrected = raw + q_bias[ch];
    1eb0:	0046a903          	lw	s2,4(a3)
    1eb4:	0006a983          	lw	s3,0(a3)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1eb8:	01f797b3          	sll	a5,a5,t6
    1ebc:	800016b7          	lui	a3,0x80001
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1ec0:	00072303          	lw	t1,0(a4)
    1ec4:	00472883          	lw	a7,4(a4)
    1ec8:	00351513          	slli	a0,a0,0x3
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    1ecc:	ffff0f13          	addi	t5,t5,-1
    1ed0:	fff78e13          	addi	t3,a5,-1
    1ed4:	0c068693          	addi	a3,a3,192 # 800010c0 <acc_buf>
    1ed8:	80005637          	lui	a2,0x80005
static __attribute__((noinline)) void requantize_i32(
    1edc:	00812e23          	sw	s0,28(sp)
    1ee0:	00912c23          	sw	s1,24(sp)
    1ee4:	01412623          	sw	s4,12(sp)
    1ee8:	01512423          	sw	s5,8(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1eec:	001f5493          	srli	s1,t5,0x1
    1ef0:	001e5413          	srli	s0,t3,0x1
    1ef4:	00d50eb3          	add	t4,a0,a3
    1ef8:	0d060613          	addi	a2,a2,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1efc:	40000837          	lui	a6,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1f00:	07f00393          	li	t2,127
    const int32_t corrected = raw + q_bias[ch];
    1f04:	0006a783          	lw	a5,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1f08:	00058a93          	mv	s5,a1
    1f0c:	00058513          	mv	a0,a1
    const int32_t corrected = raw + q_bias[ch];
    1f10:	00f987b3          	add	a5,s3,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1f14:	02678733          	mul	a4,a5,t1
    1f18:	02679a33          	mulh	s4,a5,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1f1c:	010707b3          	add	a5,a4,a6
    1f20:	00e7b733          	sltu	a4,a5,a4
    1f24:	01f7d793          	srli	a5,a5,0x1f
    1f28:	01470733          	add	a4,a4,s4
    1f2c:	00171713          	slli	a4,a4,0x1
    1f30:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1f34:	01f7da13          	srli	s4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1f38:	00ff7733          	and	a4,t5,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1f3c:	009a0a33          	add	s4,s4,s1
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1f40:	00ea3733          	sltu	a4,s4,a4
    1f44:	4057d7b3          	sra	a5,a5,t0
    1f48:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1f4c:	00b7c863          	blt	a5,a1,1f5c <requantize_i32.constprop.1+0xe0>
    1f50:	07f00a93          	li	s5,127
    1f54:	00f3c463          	blt	t2,a5,1f5c <requantize_i32.constprop.1+0xe0>
    1f58:	00078a93          	mv	s5,a5
    const int32_t corrected = raw + q_bias[ch];
    1f5c:	0046a783          	lw	a5,4(a3)
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    1f60:	01560023          	sb	s5,0(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1f64:	00868693          	addi	a3,a3,8
    const int32_t corrected = raw + q_bias[ch];
    1f68:	00f907b3          	add	a5,s2,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
    1f6c:	03178733          	mul	a4,a5,a7
    1f70:	03179a33          	mulh	s4,a5,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    1f74:	010707b3          	add	a5,a4,a6
    1f78:	00e7b733          	sltu	a4,a5,a4
    1f7c:	01f7d793          	srli	a5,a5,0x1f
    1f80:	01470733          	add	a4,a4,s4
    1f84:	00171713          	slli	a4,a4,0x1
    1f88:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1f8c:	01f7da13          	srli	s4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1f90:	00fe7733          	and	a4,t3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    1f94:	008a0a33          	add	s4,s4,s0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    1f98:	00ea3733          	sltu	a4,s4,a4
    1f9c:	41f7d7b3          	sra	a5,a5,t6
    1fa0:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    1fa4:	00b7c863          	blt	a5,a1,1fb4 <requantize_i32.constprop.1+0x138>
    1fa8:	07f00513          	li	a0,127
    1fac:	00f3c463          	blt	t2,a5,1fb4 <requantize_i32.constprop.1+0x138>
    1fb0:	00078513          	mv	a0,a5
            out[pos * ch + c] = requant_sample(in[pos * ch + c], c, clamp_min);
    1fb4:	00a600a3          	sb	a0,1(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
    1fb8:	00260613          	addi	a2,a2,2
    1fbc:	f4de94e3          	bne	t4,a3,1f04 <requantize_i32.constprop.1+0x88>
}
    1fc0:	01c12403          	lw	s0,28(sp)
    1fc4:	01812483          	lw	s1,24(sp)
    1fc8:	01412903          	lw	s2,20(sp)
    1fcc:	01012983          	lw	s3,16(sp)
    1fd0:	00c12a03          	lw	s4,12(sp)
    1fd4:	00812a83          	lw	s5,8(sp)
    1fd8:	02010113          	addi	sp,sp,32
    1fdc:	00008067          	ret
    1fe0:	00008067          	ret

00001fe4 <bench_conv.constprop.1>:
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1fe4:	fb010113          	addi	sp,sp,-80
    1fe8:	04812423          	sw	s0,72(sp)
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1fec:	fff68413          	addi	s0,a3,-1
    1ff0:	00b40433          	add	s0,s0,a1
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    1ff4:	04912223          	sw	s1,68(sp)
    1ff8:	00058493          	mv	s1,a1
    const uint32_t len_out = (len_in + stride - 1U) / stride;
    1ffc:	02d45433          	divu	s0,s0,a3
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    2000:	03312e23          	sw	s3,60(sp)
    2004:	00068993          	mv	s3,a3
    2008:	80007837          	lui	a6,0x80007
    uint32_t state = UINT32_C(0x6432a567) + id;
    200c:	6432a5b7          	lui	a1,0x6432a
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    2010:	05212023          	sw	s2,64(sp)
    2014:	03412c23          	sw	s4,56(sp)
    fill_i8(buf_a, len_in * c_in, &state);
    2018:	02c486b3          	mul	a3,s1,a2
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    201c:	00050a13          	mv	s4,a0
    2020:	00060913          	mv	s2,a2
    2024:	0d880513          	addi	a0,a6,216 # 800070d8 <buf_a>
    uint32_t state = UINT32_C(0x6432a567) + id;
    2028:	56758593          	addi	a1,a1,1383 # 6432a567 <__neorv32_ram_size+0x6431a567>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    202c:	00196837          	lui	a6,0x196
    2030:	3c6ef637          	lui	a2,0x3c6ef
static void bench_conv(uint32_t id, uint32_t len_in, uint32_t c_in, uint32_t c_out,
    2034:	04112623          	sw	ra,76(sp)
    2038:	03512a23          	sw	s5,52(sp)
    203c:	03612823          	sw	s6,48(sp)
    uint32_t state = UINT32_C(0x6432a567) + id;
    2040:	00ba05b3          	add	a1,s4,a1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2044:	60d80813          	addi	a6,a6,1549 # 19660d <__neorv32_ram_size+0x18660d>
    2048:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    204c:	00a686b3          	add	a3,a3,a0
    2050:	030585b3          	mul	a1,a1,a6
    for (uint32_t i = 0; i < count; ++i)
    2054:	00150513          	addi	a0,a0,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2058:	00c585b3          	add	a1,a1,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    205c:	0185d793          	srli	a5,a1,0x18
    2060:	f8078793          	addi	a5,a5,-128
        dst[i] = lcg_i8(state);
    2064:	fef50fa3          	sb	a5,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
    2068:	fea694e3          	bne	a3,a0,2050 <bench_conv.constprop.1+0x6c>
    fill_i8(weights, KERNEL * c_in * c_out, &state);
    206c:	fff90693          	addi	a3,s2,-1
    2070:	00d036b3          	snez	a3,a3
    2074:	00569693          	slli	a3,a3,0x5
    2078:	80000537          	lui	a0,0x80000
    207c:	02068693          	addi	a3,a3,32
    2080:	0c050513          	addi	a0,a0,192 # 800000c0 <weights>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2084:	00196837          	lui	a6,0x196
    2088:	3c6ef637          	lui	a2,0x3c6ef
    208c:	00a686b3          	add	a3,a3,a0
    2090:	60d80813          	addi	a6,a6,1549 # 19660d <__neorv32_ram_size+0x18660d>
    2094:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    2098:	030585b3          	mul	a1,a1,a6
    for (uint32_t i = 0; i < count; ++i)
    209c:	00150513          	addi	a0,a0,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    20a0:	00c585b3          	add	a1,a1,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    20a4:	0185d793          	srli	a5,a1,0x18
    20a8:	f8078793          	addi	a5,a5,-128
        dst[i] = lcg_i8(state);
    20ac:	fef50fa3          	sb	a5,-1(a0)
    for (uint32_t i = 0; i < count; ++i)
    20b0:	fea694e3          	bne	a3,a0,2098 <bench_conv.constprop.1+0xb4>
    fill_qparams(c_out, &state);
    20b4:	02c10513          	addi	a0,sp,44
    20b8:	00e12e23          	sw	a4,28(sp)
    20bc:	02b12623          	sw	a1,44(sp)
    20c0:	bd1ff0ef          	jal	1c90 <fill_qparams.constprop.4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    20c4:	b0002af3          	csrr	s5,mcycle
    conv1d_mac(buf_a, weights, acc_buf, len_in, len_out, c_in, c_out, stride);
    20c8:	00098693          	mv	a3,s3
    20cc:	00090613          	mv	a2,s2
    20d0:	00040593          	mv	a1,s0
    20d4:	00048513          	mv	a0,s1
    20d8:	839ff0ef          	jal	1910 <conv1d_mac.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    20dc:	b0002b73          	csrr	s6,mcycle
    requantize_i32(acc_buf, buf_out, len_out, c_out, clamp_min);
    20e0:	01c12583          	lw	a1,28(sp)
    20e4:	00040513          	mv	a0,s0
    20e8:	d95ff0ef          	jal	1e7c <requantize_i32.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    20ec:	b0002573          	csrr	a0,mcycle
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    20f0:	800055b7          	lui	a1,0x80005
    20f4:	00141693          	slli	a3,s0,0x1
    20f8:	0d058593          	addi	a1,a1,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
    20fc:	811ca737          	lui	a4,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2100:	01000637          	lui	a2,0x1000
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2104:	415b0ab3          	sub	s5,s6,s5
    2108:	41650533          	sub	a0,a0,s6
    for (uint32_t i = 0; i < count; ++i)
    210c:	00b686b3          	add	a3,a3,a1
    uint32_t hash = UINT32_C(2166136261);
    2110:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2114:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    2118:	0005c783          	lbu	a5,0(a1)
    for (uint32_t i = 0; i < count; ++i)
    211c:	00158593          	addi	a1,a1,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2120:	00e7c733          	xor	a4,a5,a4
    2124:	02c70733          	mul	a4,a4,a2
    for (uint32_t i = 0; i < count; ++i)
    2128:	feb698e3          	bne	a3,a1,2118 <bench_conv.constprop.1+0x134>
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    212c:	000055b7          	lui	a1,0x5
    2130:	00e12423          	sw	a4,8(sp)
    2134:	00a12223          	sw	a0,4(sp)
    2138:	01512023          	sw	s5,0(sp)
    213c:	00098893          	mv	a7,s3
    2140:	00090793          	mv	a5,s2
    2144:	00040713          	mv	a4,s0
    2148:	00048693          	mv	a3,s1
    214c:	000a0613          	mv	a2,s4
    2150:	e5858593          	addi	a1,a1,-424 # 4e58 <__fini_array_end+0x50>
    2154:	00200813          	li	a6,2
    2158:	fff50537          	lui	a0,0xfff50
    215c:	3e5020ef          	jal	4d40 <neorv32_uart_printf>
}
    2160:	04c12083          	lw	ra,76(sp)
    2164:	04812403          	lw	s0,72(sp)
    2168:	04412483          	lw	s1,68(sp)
    216c:	04012903          	lw	s2,64(sp)
    2170:	03c12983          	lw	s3,60(sp)
    2174:	03812a03          	lw	s4,56(sp)
    2178:	03412a83          	lw	s5,52(sp)
    217c:	03012b03          	lw	s6,48(sp)
    2180:	05010113          	addi	sp,sp,80
    2184:	00008067          	ret

00002188 <dense_i8.constprop.0>:
static __attribute__((noinline)) void dense_i8(
    2188:	fe010113          	addi	sp,sp,-32
    218c:	80005eb7          	lui	t4,0x80005
    2190:	80000337          	lui	t1,0x80000
    2194:	800008b7          	lui	a7,0x80000
    2198:	80000837          	lui	a6,0x80000
    219c:	80007537          	lui	a0,0x80007
    for (uint32_t c = 0; c < classes; ++c) {
    21a0:	00001fb7          	lui	t6,0x1
static __attribute__((noinline)) void dense_i8(
    21a4:	00812e23          	sw	s0,28(sp)
    21a8:	00912c23          	sw	s1,24(sp)
    21ac:	01212a23          	sw	s2,20(sp)
    21b0:	01312823          	sw	s3,16(sp)
    21b4:	01412623          	sw	s4,12(sp)
    21b8:	0d0e8e93          	addi	t4,t4,208 # 800050d0 <buf_out>
    21bc:	88018e13          	addi	t3,gp,-1920 # 80000080 <q_bias>
    21c0:	04030313          	addi	t1,t1,64 # 80000040 <q_mult>
    21c4:	00088893          	mv	a7,a7
    21c8:	0c080813          	addi	a6,a6,192 # 800000c0 <weights>
    21cc:	4e850513          	addi	a0,a0,1256 # 800074e8 <buf_a+0x410>
    for (uint32_t c = 0; c < classes; ++c) {
    21d0:	c30f8f93          	addi	t6,t6,-976 # c30 <avgpool1d.constprop.0+0x114>
static __attribute__((noinline)) void dense_i8(
    21d4:	00000f13          	li	t5,0
    21d8:	800074b7          	lui	s1,0x80007
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    21dc:	40000437          	lui	s0,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    21e0:	00100393          	li	t2,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    21e4:	f8000293          	li	t0,-128
    21e8:	07f00913          	li	s2,127
        for (uint32_t i = 0; i < flat_len; ++i)
    21ec:	0d848793          	addi	a5,s1,216 # 800070d8 <buf_a>
static __attribute__((noinline)) void dense_i8(
    21f0:	00080693          	mv	a3,a6
        int32_t sum = 0;
    21f4:	00000613          	li	a2,0
            sum += (int32_t)in[i] * (int32_t)wc[i];
    21f8:	00078703          	lb	a4,0(a5)
    21fc:	00068583          	lb	a1,0(a3)
        for (uint32_t i = 0; i < flat_len; ++i)
    2200:	00178793          	addi	a5,a5,1
    2204:	00168693          	addi	a3,a3,1
            sum += (int32_t)in[i] * (int32_t)wc[i];
    2208:	02b70733          	mul	a4,a4,a1
    220c:	00e60633          	add	a2,a2,a4
        for (uint32_t i = 0; i < flat_len; ++i)
    2210:	fef514e3          	bne	a0,a5,21f8 <dense_i8.constprop.0+0x70>
    const int32_t corrected = raw + q_bias[ch];
    2214:	000e2703          	lw	a4,0(t3)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2218:	00032783          	lw	a5,0(t1)
    const uint32_t shift = q_shift[ch];
    221c:	0008aa03          	lw	s4,0(a7) # 80000000 <q_shift>
    const int32_t corrected = raw + q_bias[ch];
    2220:	00e60633          	add	a2,a2,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2224:	02f60733          	mul	a4,a2,a5
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2228:	014399b3          	sll	s3,t2,s4
    222c:	fff98993          	addi	s3,s3,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2230:	0019d693          	srli	a3,s3,0x1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2234:	f8000593          	li	a1,-128
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2238:	02f61633          	mulh	a2,a2,a5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    223c:	008707b3          	add	a5,a4,s0
    2240:	00e7b733          	sltu	a4,a5,a4
    2244:	01f7d793          	srli	a5,a5,0x1f
    2248:	00c70733          	add	a4,a4,a2
    224c:	00171713          	slli	a4,a4,0x1
    2250:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2254:	01f7d713          	srli	a4,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2258:	00f9f9b3          	and	s3,s3,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    225c:	00e68733          	add	a4,a3,a4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2260:	4147d7b3          	sra	a5,a5,s4
    2264:	01373733          	sltu	a4,a4,s3
    2268:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    226c:	0057c863          	blt	a5,t0,227c <dense_i8.constprop.0+0xf4>
    2270:	07f00593          	li	a1,127
    2274:	00f94463          	blt	s2,a5,227c <dense_i8.constprop.0+0xf4>
    2278:	00078593          	mv	a1,a5
        out[c] = requant_sample(sum, c, -128);
    227c:	00be8023          	sb	a1,0(t4)
    for (uint32_t c = 0; c < classes; ++c) {
    2280:	410f0f13          	addi	t5,t5,1040
    2284:	001e8e93          	addi	t4,t4,1
    2288:	004e0e13          	addi	t3,t3,4
    228c:	00430313          	addi	t1,t1,4
    2290:	00488893          	addi	a7,a7,4
    2294:	41080813          	addi	a6,a6,1040
    2298:	f5ff1ae3          	bne	t5,t6,21ec <dense_i8.constprop.0+0x64>
}
    229c:	01c12403          	lw	s0,28(sp)
    22a0:	01812483          	lw	s1,24(sp)
    22a4:	01412903          	lw	s2,20(sp)
    22a8:	01012983          	lw	s3,16(sp)
    22ac:	00c12a03          	lw	s4,12(sp)
    22b0:	02010113          	addi	sp,sp,32
    22b4:	00008067          	ret

000022b8 <preact_relu_i8.constprop.0>:
static __attribute__((noinline)) void preact_relu_i8(
    22b8:	fe010113          	addi	sp,sp,-32
    22bc:	00812e23          	sw	s0,28(sp)
    22c0:	800053b7          	lui	t2,0x80005
    22c4:	80007437          	lui	s0,0x80007
    22c8:	00912c23          	sw	s1,24(sp)
    22cc:	01212a23          	sw	s2,20(sp)
    22d0:	01312823          	sw	s3,16(sp)
    22d4:	01412623          	sw	s4,12(sp)
    22d8:	01512423          	sw	s5,8(sp)
    22dc:	01612223          	sw	s6,4(sp)
    22e0:	01712023          	sw	s7,0(sp)
    22e4:	0d840413          	addi	s0,s0,216 # 800070d8 <buf_a>
    22e8:	0d038393          	addi	t2,t2,208 # 800050d0 <buf_out>
    22ec:	8c018e93          	addi	t4,gp,-1856 # 800000c0 <weights>
    22f0:	00000493          	li	s1,0
    22f4:	80000a37          	lui	s4,0x80000
    22f8:	800009b7          	lui	s3,0x80000
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    22fc:	40000fb7          	lui	t6,0x40000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2300:	00100f13          	li	t5,1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2304:	07f00293          	li	t0,127
    for (uint32_t pos = 0; pos < len; ++pos) {
    2308:	41000913          	li	s2,1040
        for (uint32_t c = 0; c < ch; ++c)
    230c:	88018593          	addi	a1,gp,-1920 # 80000080 <q_bias>
    2310:	040a0313          	addi	t1,s4,64 # 80000040 <q_mult>
    2314:	00098893          	mv	a7,s3
static __attribute__((noinline)) void preact_relu_i8(
    2318:	00038813          	mv	a6,t2
    231c:	00040513          	mv	a0,s0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2320:	00050603          	lb	a2,0(a0)
    const int32_t corrected = raw + q_bias[ch];
    2324:	0005a783          	lw	a5,0(a1)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2328:	00032703          	lw	a4,0(t1)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    232c:	00461613          	slli	a2,a2,0x4
    const int32_t corrected = raw + q_bias[ch];
    2330:	00f60633          	add	a2,a2,a5
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2334:	02e606b3          	mul	a3,a2,a4
    const uint32_t shift = q_shift[ch];
    2338:	0008ab03          	lw	s6,0(a7)
        for (uint32_t c = 0; c < ch; ++c)
    233c:	00458593          	addi	a1,a1,4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2340:	00000e13          	li	t3,0
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2344:	016f17b3          	sll	a5,t5,s6
    2348:	fff78793          	addi	a5,a5,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    234c:	0017db93          	srli	s7,a5,0x1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2350:	02e61633          	mulh	a2,a2,a4
        for (uint32_t c = 0; c < ch; ++c)
    2354:	00150513          	addi	a0,a0,1
    2358:	00430313          	addi	t1,t1,4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    235c:	01f68733          	add	a4,a3,t6
    2360:	00d736b3          	sltu	a3,a4,a3
    2364:	01f75713          	srli	a4,a4,0x1f
        for (uint32_t c = 0; c < ch; ++c)
    2368:	00488893          	addi	a7,a7,4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    236c:	00c686b3          	add	a3,a3,a2
    2370:	00169693          	slli	a3,a3,0x1
    2374:	00e68733          	add	a4,a3,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2378:	01f75693          	srli	a3,a4,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    237c:	00e7f7b3          	and	a5,a5,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2380:	017686b3          	add	a3,a3,s7
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2384:	41675733          	sra	a4,a4,s6
    2388:	00f6b7b3          	sltu	a5,a3,a5
    238c:	00e787b3          	add	a5,a5,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2390:	0007c863          	bltz	a5,23a0 <preact_relu_i8.constprop.0+0xe8>
    2394:	07f00e13          	li	t3,127
    2398:	00f2c463          	blt	t0,a5,23a0 <preact_relu_i8.constprop.0+0xe8>
    239c:	00078e13          	mv	t3,a5
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    23a0:	01c80023          	sb	t3,0(a6)
        for (uint32_t c = 0; c < ch; ++c)
    23a4:	00180813          	addi	a6,a6,1
    23a8:	f6be9ce3          	bne	t4,a1,2320 <preact_relu_i8.constprop.0+0x68>
    for (uint32_t pos = 0; pos < len; ++pos) {
    23ac:	01048493          	addi	s1,s1,16
    23b0:	01040413          	addi	s0,s0,16
    23b4:	01038393          	addi	t2,t2,16
    23b8:	f5249ae3          	bne	s1,s2,230c <preact_relu_i8.constprop.0+0x54>
}
    23bc:	01c12403          	lw	s0,28(sp)
    23c0:	01812483          	lw	s1,24(sp)
    23c4:	01412903          	lw	s2,20(sp)
    23c8:	01012983          	lw	s3,16(sp)
    23cc:	00c12a03          	lw	s4,12(sp)
    23d0:	00812a83          	lw	s5,8(sp)
    23d4:	00412b03          	lw	s6,4(sp)
    23d8:	00012b83          	lw	s7,0(sp)
    23dc:	02010113          	addi	sp,sp,32
    23e0:	00008067          	ret

000023e4 <preact_relu_i8.constprop.1>:
    const uint32_t shift = q_shift[ch];
    23e4:	800007b7          	lui	a5,0x80000
    23e8:	00078793          	mv	a5,a5
    23ec:	0007af83          	lw	t6,0(a5) # 80000000 <q_shift>
    23f0:	0047af03          	lw	t5,4(a5)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    23f4:	80000737          	lui	a4,0x80000
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    23f8:	00100793          	li	a5,1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    23fc:	04070713          	addi	a4,a4,64 # 80000040 <q_mult>
static __attribute__((noinline)) void preact_relu_i8(
    2400:	fe010113          	addi	sp,sp,-32
    const int32_t corrected = raw + q_bias[ch];
    2404:	88018613          	addi	a2,gp,-1920 # 80000080 <q_bias>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2408:	01f79eb3          	sll	t4,a5,t6
    240c:	800076b7          	lui	a3,0x80007
    2410:	01e797b3          	sll	a5,a5,t5
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2414:	00072883          	lw	a7,0(a4)
    2418:	00472803          	lw	a6,4(a4)
    241c:	00151e13          	slli	t3,a0,0x1
static __attribute__((noinline)) void preact_relu_i8(
    2420:	00912c23          	sw	s1,24(sp)
    2424:	01212a23          	sw	s2,20(sp)
    const int32_t corrected = raw + q_bias[ch];
    2428:	00462483          	lw	s1,4(a2)
    242c:	00062903          	lw	s2,0(a2)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2430:	fffe8e93          	addi	t4,t4,-1
    2434:	fff78313          	addi	t1,a5,-1
    2438:	0d868693          	addi	a3,a3,216 # 800070d8 <buf_a>
    243c:	80005637          	lui	a2,0x80005
static __attribute__((noinline)) void preact_relu_i8(
    2440:	00812e23          	sw	s0,28(sp)
    2444:	01312823          	sw	s3,16(sp)
    2448:	01412623          	sw	s4,12(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    244c:	001ed413          	srli	s0,t4,0x1
    2450:	00135393          	srli	t2,t1,0x1
    2454:	00de0e33          	add	t3,t3,a3
    2458:	0d060613          	addi	a2,a2,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    245c:	40000537          	lui	a0,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2460:	07f00293          	li	t0,127
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2464:	00068783          	lb	a5,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2468:	00000a13          	li	s4,0
    246c:	00000593          	li	a1,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2470:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
    2474:	012787b3          	add	a5,a5,s2
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2478:	03178733          	mul	a4,a5,a7
    247c:	031799b3          	mulh	s3,a5,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2480:	00a707b3          	add	a5,a4,a0
    2484:	00e7b733          	sltu	a4,a5,a4
    2488:	01f7d793          	srli	a5,a5,0x1f
    248c:	01370733          	add	a4,a4,s3
    2490:	00171713          	slli	a4,a4,0x1
    2494:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2498:	01f7d993          	srli	s3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    249c:	00fef733          	and	a4,t4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    24a0:	008989b3          	add	s3,s3,s0
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    24a4:	00e9b733          	sltu	a4,s3,a4
    24a8:	41f7d7b3          	sra	a5,a5,t6
    24ac:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    24b0:	0007c863          	bltz	a5,24c0 <preact_relu_i8.constprop.1+0xdc>
    24b4:	07f00a13          	li	s4,127
    24b8:	00f2c463          	blt	t0,a5,24c0 <preact_relu_i8.constprop.1+0xdc>
    24bc:	00078a13          	mv	s4,a5
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    24c0:	00168783          	lb	a5,1(a3)
    24c4:	01460023          	sb	s4,0(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
    24c8:	00268693          	addi	a3,a3,2
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    24cc:	00479793          	slli	a5,a5,0x4
    const int32_t corrected = raw + q_bias[ch];
    24d0:	009787b3          	add	a5,a5,s1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    24d4:	03078733          	mul	a4,a5,a6
    24d8:	030799b3          	mulh	s3,a5,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    24dc:	00a707b3          	add	a5,a4,a0
    24e0:	00e7b733          	sltu	a4,a5,a4
    24e4:	01f7d793          	srli	a5,a5,0x1f
    24e8:	01370733          	add	a4,a4,s3
    24ec:	00171713          	slli	a4,a4,0x1
    24f0:	00f707b3          	add	a5,a4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    24f4:	01f7d993          	srli	s3,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    24f8:	00f37733          	and	a4,t1,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    24fc:	007989b3          	add	s3,s3,t2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2500:	00e9b733          	sltu	a4,s3,a4
    2504:	41e7d7b3          	sra	a5,a5,t5
    2508:	00f707b3          	add	a5,a4,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    250c:	0007c863          	bltz	a5,251c <preact_relu_i8.constprop.1+0x138>
    2510:	07f00593          	li	a1,127
    2514:	00f2c463          	blt	t0,a5,251c <preact_relu_i8.constprop.1+0x138>
    2518:	00078593          	mv	a1,a5
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    251c:	00b600a3          	sb	a1,1(a2)
    for (uint32_t pos = 0; pos < len; ++pos) {
    2520:	00260613          	addi	a2,a2,2
    2524:	f5c690e3          	bne	a3,t3,2464 <preact_relu_i8.constprop.1+0x80>
}
    2528:	01c12403          	lw	s0,28(sp)
    252c:	01812483          	lw	s1,24(sp)
    2530:	01412903          	lw	s2,20(sp)
    2534:	01012983          	lw	s3,16(sp)
    2538:	00c12a03          	lw	s4,12(sp)
    253c:	02010113          	addi	sp,sp,32
    2540:	00008067          	ret

00002544 <bench_vec.constprop.3>:

static void bench_vec(uint32_t id, uint32_t len, uint32_t ch) {
    2544:	fb010113          	addi	sp,sp,-80
    2548:	80007737          	lui	a4,0x80007
    254c:	04912223          	sw	s1,68(sp)
    2550:	05212023          	sw	s2,64(sp)
    2554:	03512a23          	sw	s5,52(sp)
    2558:	00050913          	mv	s2,a0
    uint32_t state = UINT32_C(0x73000000) + id;
    fill_i8(buf_a, len * ch, &state);
    255c:	00159a93          	slli	s5,a1,0x1
static void bench_vec(uint32_t id, uint32_t len, uint32_t ch) {
    2560:	00058493          	mv	s1,a1
    2564:	0d870713          	addi	a4,a4,216 # 800070d8 <buf_a>
    uint32_t state = UINT32_C(0x73000000) + id;
    2568:	730007b7          	lui	a5,0x73000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    256c:	001965b7          	lui	a1,0x196
    2570:	3c6ef637          	lui	a2,0x3c6ef
static void bench_vec(uint32_t id, uint32_t len, uint32_t ch) {
    2574:	04112623          	sw	ra,76(sp)
    2578:	04812423          	sw	s0,72(sp)
    257c:	03312e23          	sw	s3,60(sp)
    2580:	03412c23          	sw	s4,56(sp)
    2584:	03612823          	sw	s6,48(sp)
    2588:	03712623          	sw	s7,44(sp)
    258c:	00ea8533          	add	a0,s5,a4
    uint32_t state = UINT32_C(0x73000000) + id;
    2590:	00f907b3          	add	a5,s2,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2594:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    2598:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    259c:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    25a0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    25a4:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    25a8:	0187d693          	srli	a3,a5,0x18
    25ac:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    25b0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    25b4:	fee514e3          	bne	a0,a4,259c <bench_vec.constprop.3+0x58>
    25b8:	80006737          	lui	a4,0x80006
    25bc:	0d470713          	addi	a4,a4,212 # 800060d4 <buf_b>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    25c0:	001965b7          	lui	a1,0x196
    25c4:	3c6ef637          	lui	a2,0x3c6ef
    25c8:	00ea8533          	add	a0,s5,a4
    25cc:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    25d0:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    25d4:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    25d8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    25dc:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    25e0:	0187d693          	srli	a3,a5,0x18
    25e4:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    25e8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    25ec:	fee514e3          	bne	a0,a4,25d4 <bench_vec.constprop.3+0x90>
    fill_i8(buf_b, len * ch, &state);
    fill_qparams(ch, &state);
    25f0:	01c10513          	addi	a0,sp,28
    25f4:	00f12e23          	sw	a5,28(sp)
    25f8:	e98ff0ef          	jal	1c90 <fill_qparams.constprop.4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    25fc:	b0002a73          	csrr	s4,mcycle
    const int32_t ma = INT32_C(0x45000000);
    const int32_t mb = INT32_C(0x3b000000);
    const uint32_t t0 = cycle();
    preact_relu_i8(buf_a, buf_out, len, ch);
    2600:	00048513          	mv	a0,s1
    2604:	de1ff0ef          	jal	23e4 <preact_relu_i8.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2608:	b0002bf3          	csrr	s7,mcycle
    for (uint32_t i = 0; i < count; ++i)
    260c:	80005437          	lui	s0,0x80005
    2610:	0d040413          	addi	s0,s0,208 # 800050d0 <buf_out>
    uint32_t hash = UINT32_C(2166136261);
    2614:	811ca837          	lui	a6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2618:	01000637          	lui	a2,0x1000
    261c:	008a89b3          	add	s3,s5,s0
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2620:	00040713          	mv	a4,s0
    uint32_t hash = UINT32_C(2166136261);
    2624:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2628:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    262c:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    2630:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2634:	0106c833          	xor	a6,a3,a6
    2638:	02c80833          	mul	a6,a6,a2
    for (uint32_t i = 0; i < count; ++i)
    263c:	fee998e3          	bne	s3,a4,262c <bench_vec.constprop.3+0xe8>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2640:	01012623          	sw	a6,12(sp)
    2644:	b0002b73          	csrr	s6,mcycle
    const uint32_t t1 = cycle();
    const uint32_t h_relu = fnv1a(buf_out, len * ch);
    const uint32_t t2 = cycle();
    residual_add_i8(buf_a, buf_b, buf_out, len * ch, ma, mb);
    2648:	000a8513          	mv	a0,s5
    264c:	b75fd0ef          	jal	1c0 <residual_add_i8.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2650:	b0002af3          	csrr	s5,mcycle
    const uint32_t t3 = cycle();
    LOG("AFIB_VEC,relu,%u,%u,%u,%u,%u\n", id, len, ch, t1 - t0, h_relu);
    2654:	00c12803          	lw	a6,12(sp)
    2658:	000055b7          	lui	a1,0x5
    265c:	414b87b3          	sub	a5,s7,s4
    2660:	00048693          	mv	a3,s1
    2664:	00090613          	mv	a2,s2
    2668:	e8058593          	addi	a1,a1,-384 # 4e80 <__fini_array_end+0x78>
    266c:	00200713          	li	a4,2
    2670:	fff50537          	lui	a0,0xfff50
    2674:	6cc020ef          	jal	4d40 <neorv32_uart_printf>
    uint32_t hash = UINT32_C(2166136261);
    2678:	811ca837          	lui	a6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    267c:	010006b7          	lui	a3,0x1000
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    2680:	416a87b3          	sub	a5,s5,s6
    uint32_t hash = UINT32_C(2166136261);
    2684:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2688:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    268c:	00044703          	lbu	a4,0(s0)
    for (uint32_t i = 0; i < count; ++i)
    2690:	00140413          	addi	s0,s0,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    2694:	01074833          	xor	a6,a4,a6
    2698:	02d80833          	mul	a6,a6,a3
    for (uint32_t i = 0; i < count; ++i)
    269c:	fe8998e3          	bne	s3,s0,268c <bench_vec.constprop.3+0x148>
}
    26a0:	04812403          	lw	s0,72(sp)
    26a4:	04c12083          	lw	ra,76(sp)
    26a8:	03c12983          	lw	s3,60(sp)
    26ac:	03812a03          	lw	s4,56(sp)
    26b0:	03412a83          	lw	s5,52(sp)
    26b4:	03012b03          	lw	s6,48(sp)
    26b8:	02c12b83          	lw	s7,44(sp)
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    26bc:	00048693          	mv	a3,s1
    26c0:	00090613          	mv	a2,s2
}
    26c4:	04412483          	lw	s1,68(sp)
    26c8:	04012903          	lw	s2,64(sp)
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    26cc:	000055b7          	lui	a1,0x5
    26d0:	ea058593          	addi	a1,a1,-352 # 4ea0 <__fini_array_end+0x98>
    26d4:	00200713          	li	a4,2
    26d8:	fff50537          	lui	a0,0xfff50
}
    26dc:	05010113          	addi	sp,sp,80
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    26e0:	6600206f          	j	4d40 <neorv32_uart_printf>

000026e4 <preact_relu_i8.constprop.2>:
    const int32_t corrected = raw + q_bias[ch];
    26e4:	88018513          	addi	a0,gp,-1920 # 80000080 <q_bias>
    26e8:	00052803          	lw	a6,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
static __attribute__((noinline)) void preact_relu_i8(
    26ec:	f7010113          	addi	sp,sp,-144
    const uint32_t shift = q_shift[ch];
    26f0:	800007b7          	lui	a5,0x80000
    const int32_t corrected = raw + q_bias[ch];
    26f4:	03012823          	sw	a6,48(sp)
    26f8:	00452803          	lw	a6,4(a0)
    const uint32_t shift = q_shift[ch];
    26fc:	00078793          	mv	a5,a5
static __attribute__((noinline)) void preact_relu_i8(
    2700:	08912423          	sw	s1,136(sp)
    const int32_t corrected = raw + q_bias[ch];
    2704:	03012c23          	sw	a6,56(sp)
    2708:	00852803          	lw	a6,8(a0)
    const uint32_t shift = q_shift[ch];
    270c:	01c7a483          	lw	s1,28(a5) # 8000001c <q_shift+0x1c>
static __attribute__((noinline)) void preact_relu_i8(
    2710:	09212223          	sw	s2,132(sp)
    const int32_t corrected = raw + q_bias[ch];
    2714:	03012a23          	sw	a6,52(sp)
    2718:	00c52803          	lw	a6,12(a0)
    const uint32_t shift = q_shift[ch];
    271c:	0187a903          	lw	s2,24(a5)
static __attribute__((noinline)) void preact_relu_i8(
    2720:	09312023          	sw	s3,128(sp)
    const int32_t corrected = raw + q_bias[ch];
    2724:	05012023          	sw	a6,64(sp)
    2728:	01052803          	lw	a6,16(a0)
    const uint32_t shift = q_shift[ch];
    272c:	0147a983          	lw	s3,20(a5)
static __attribute__((noinline)) void preact_relu_i8(
    2730:	07412e23          	sw	s4,124(sp)
    2734:	07512c23          	sw	s5,120(sp)
    const uint32_t shift = q_shift[ch];
    2738:	0107aa03          	lw	s4,16(a5)
    273c:	00c7aa83          	lw	s5,12(a5)
static __attribute__((noinline)) void preact_relu_i8(
    2740:	07612a23          	sw	s6,116(sp)
    2744:	07712823          	sw	s7,112(sp)
    const uint32_t shift = q_shift[ch];
    2748:	0087ab03          	lw	s6,8(a5)
    274c:	0047ab83          	lw	s7,4(a5)
static __attribute__((noinline)) void preact_relu_i8(
    2750:	07812623          	sw	s8,108(sp)
    const uint32_t shift = q_shift[ch];
    2754:	0007ac03          	lw	s8,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2758:	00100713          	li	a4,1
    const int32_t corrected = raw + q_bias[ch];
    275c:	05012423          	sw	a6,72(sp)
    2760:	01452803          	lw	a6,20(a0)
static __attribute__((noinline)) void preact_relu_i8(
    2764:	08812623          	sw	s0,140(sp)
    2768:	07912423          	sw	s9,104(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    276c:	01871433          	sll	s0,a4,s8
    2770:	017713b3          	sll	t2,a4,s7
    2774:	016712b3          	sll	t0,a4,s6
    2778:	01571cb3          	sll	s9,a4,s5
    277c:	014715b3          	sll	a1,a4,s4
    2780:	01371633          	sll	a2,a4,s3
    2784:	012716b3          	sll	a3,a4,s2
    2788:	00971733          	sll	a4,a4,s1
    278c:	fff70713          	addi	a4,a4,-1
static __attribute__((noinline)) void preact_relu_i8(
    2790:	07a12223          	sw	s10,100(sp)
    2794:	07b12023          	sw	s11,96(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2798:	fff40413          	addi	s0,s0,-1
    const int32_t corrected = raw + q_bias[ch];
    279c:	05012823          	sw	a6,80(sp)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    27a0:	fff38393          	addi	t2,t2,-1
    27a4:	00e12623          	sw	a4,12(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    27a8:	00145713          	srli	a4,s0,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    27ac:	fff28293          	addi	t0,t0,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    27b0:	02e12623          	sw	a4,44(sp)
    27b4:	0013d713          	srli	a4,t2,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    27b8:	fffc8c93          	addi	s9,s9,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    27bc:	02e12023          	sw	a4,32(sp)
    27c0:	0012d713          	srli	a4,t0,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    27c4:	fff58593          	addi	a1,a1,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    27c8:	02e12e23          	sw	a4,60(sp)
    27cc:	001cd713          	srli	a4,s9,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    27d0:	fff60613          	addi	a2,a2,-1
    27d4:	fff68693          	addi	a3,a3,-1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    27d8:	04e12223          	sw	a4,68(sp)
    27dc:	0015d713          	srli	a4,a1,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    27e0:	00d12e23          	sw	a3,28(sp)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    27e4:	04e12623          	sw	a4,76(sp)
    27e8:	00165713          	srli	a4,a2,0x1
    27ec:	04e12a23          	sw	a4,84(sp)
    27f0:	01c12703          	lw	a4,28(sp)
    const int32_t corrected = raw + q_bias[ch];
    27f4:	01852803          	lw	a6,24(a0)
    27f8:	01c52503          	lw	a0,28(a0)
    const uint32_t threshold = (mask >> 1) + (high < 0);
    27fc:	00175713          	srli	a4,a4,0x1
    2800:	04e12e23          	sw	a4,92(sp)
    2804:	00c12703          	lw	a4,12(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2808:	800007b7          	lui	a5,0x80000
    280c:	04078793          	addi	a5,a5,64 # 80000040 <q_mult>
    2810:	0007af83          	lw	t6,0(a5)
    2814:	0047af03          	lw	t5,4(a5)
    2818:	0087ae83          	lw	t4,8(a5)
    281c:	00c7ae03          	lw	t3,12(a5)
    2820:	0107a303          	lw	t1,16(a5)
    2824:	0147a883          	lw	a7,20(a5)
    const int32_t corrected = raw + q_bias[ch];
    2828:	05012c23          	sw	a6,88(sp)
    282c:	02a12423          	sw	a0,40(sp)
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2830:	0187a803          	lw	a6,24(a5)
    2834:	01c7a503          	lw	a0,28(a5)
    2838:	800056b7          	lui	a3,0x80005
    283c:	800077b7          	lui	a5,0x80007
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2840:	00175713          	srli	a4,a4,0x1
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2844:	00b12a23          	sw	a1,20(sp)
    2848:	00c12c23          	sw	a2,24(sp)
    284c:	01912823          	sw	s9,16(sp)
    2850:	0d878793          	addi	a5,a5,216 # 800070d8 <buf_a>
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2854:	02e12223          	sw	a4,36(sp)
    2858:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    285c:	40000637          	lui	a2,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2860:	07f00593          	li	a1,127
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2864:	00078d03          	lb	s10,0(a5)
    const int32_t corrected = raw + q_bias[ch];
    2868:	03012703          	lw	a4,48(sp)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    286c:	00000d93          	li	s11,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2870:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2874:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2878:	03fd0cb3          	mul	s9,s10,t6
    287c:	03fd1d33          	mulh	s10,s10,t6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2880:	00cc8733          	add	a4,s9,a2
    2884:	01973cb3          	sltu	s9,a4,s9
    2888:	01f75713          	srli	a4,a4,0x1f
    288c:	01ac8cb3          	add	s9,s9,s10
    2890:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2894:	02c12d03          	lw	s10,44(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2898:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    289c:	01f75c93          	srli	s9,a4,0x1f
    28a0:	01ac8cb3          	add	s9,s9,s10
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    28a4:	00e47d33          	and	s10,s0,a4
    28a8:	01acbcb3          	sltu	s9,s9,s10
    28ac:	41875733          	sra	a4,a4,s8
    28b0:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    28b4:	000cc863          	bltz	s9,28c4 <preact_relu_i8.constprop.2+0x1e0>
    28b8:	07f00d93          	li	s11,127
    28bc:	0195c463          	blt	a1,s9,28c4 <preact_relu_i8.constprop.2+0x1e0>
    28c0:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    28c4:	00178d03          	lb	s10,1(a5)
    const int32_t corrected = raw + q_bias[ch];
    28c8:	03812703          	lw	a4,56(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    28cc:	01b68023          	sb	s11,0(a3)
    28d0:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    28d4:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    28d8:	03ed0cb3          	mul	s9,s10,t5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    28dc:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    28e0:	03ed1d33          	mulh	s10,s10,t5
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    28e4:	00cc8733          	add	a4,s9,a2
    28e8:	01973cb3          	sltu	s9,a4,s9
    28ec:	01f75713          	srli	a4,a4,0x1f
    28f0:	01ac8cb3          	add	s9,s9,s10
    28f4:	001c9c93          	slli	s9,s9,0x1
    28f8:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    28fc:	02012c83          	lw	s9,32(sp)
    2900:	01f75d13          	srli	s10,a4,0x1f
    2904:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2908:	00e3fcb3          	and	s9,t2,a4
    290c:	019d3cb3          	sltu	s9,s10,s9
    2910:	41775733          	sra	a4,a4,s7
    2914:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2918:	000cc863          	bltz	s9,2928 <preact_relu_i8.constprop.2+0x244>
    291c:	07f00d93          	li	s11,127
    2920:	0195c463          	blt	a1,s9,2928 <preact_relu_i8.constprop.2+0x244>
    2924:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2928:	00278d03          	lb	s10,2(a5)
    const int32_t corrected = raw + q_bias[ch];
    292c:	03412703          	lw	a4,52(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2930:	01b680a3          	sb	s11,1(a3)
    2934:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2938:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    293c:	03dd0cb3          	mul	s9,s10,t4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2940:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2944:	03dd1d33          	mulh	s10,s10,t4
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2948:	00cc8733          	add	a4,s9,a2
    294c:	01973cb3          	sltu	s9,a4,s9
    2950:	01f75713          	srli	a4,a4,0x1f
    2954:	01ac8cb3          	add	s9,s9,s10
    2958:	001c9c93          	slli	s9,s9,0x1
    295c:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2960:	03c12c83          	lw	s9,60(sp)
    2964:	01f75d13          	srli	s10,a4,0x1f
    2968:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    296c:	00e2fcb3          	and	s9,t0,a4
    2970:	019d3cb3          	sltu	s9,s10,s9
    2974:	41675733          	sra	a4,a4,s6
    2978:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    297c:	000cc863          	bltz	s9,298c <preact_relu_i8.constprop.2+0x2a8>
    2980:	07f00d93          	li	s11,127
    2984:	0195c463          	blt	a1,s9,298c <preact_relu_i8.constprop.2+0x2a8>
    2988:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    298c:	00378d03          	lb	s10,3(a5)
    const int32_t corrected = raw + q_bias[ch];
    2990:	04012703          	lw	a4,64(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2994:	01b68123          	sb	s11,2(a3)
    2998:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    299c:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    29a0:	03cd0cb3          	mul	s9,s10,t3
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    29a4:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    29a8:	03cd1d33          	mulh	s10,s10,t3
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    29ac:	00cc8733          	add	a4,s9,a2
    29b0:	01973cb3          	sltu	s9,a4,s9
    29b4:	01f75713          	srli	a4,a4,0x1f
    29b8:	01ac8cb3          	add	s9,s9,s10
    29bc:	001c9c93          	slli	s9,s9,0x1
    29c0:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    29c4:	04412c83          	lw	s9,68(sp)
    29c8:	01f75d13          	srli	s10,a4,0x1f
    29cc:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    29d0:	01012c83          	lw	s9,16(sp)
    29d4:	00ecfcb3          	and	s9,s9,a4
    29d8:	019d3cb3          	sltu	s9,s10,s9
    29dc:	41575733          	sra	a4,a4,s5
    29e0:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    29e4:	000cc863          	bltz	s9,29f4 <preact_relu_i8.constprop.2+0x310>
    29e8:	07f00d93          	li	s11,127
    29ec:	0195c463          	blt	a1,s9,29f4 <preact_relu_i8.constprop.2+0x310>
    29f0:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    29f4:	00478d03          	lb	s10,4(a5)
    const int32_t corrected = raw + q_bias[ch];
    29f8:	04812703          	lw	a4,72(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    29fc:	01b681a3          	sb	s11,3(a3)
    2a00:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2a04:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2a08:	026d0cb3          	mul	s9,s10,t1
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2a0c:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2a10:	026d1d33          	mulh	s10,s10,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2a14:	00cc8733          	add	a4,s9,a2
    2a18:	01973cb3          	sltu	s9,a4,s9
    2a1c:	01f75713          	srli	a4,a4,0x1f
    2a20:	01ac8cb3          	add	s9,s9,s10
    2a24:	001c9c93          	slli	s9,s9,0x1
    2a28:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2a2c:	04c12c83          	lw	s9,76(sp)
    2a30:	01f75d13          	srli	s10,a4,0x1f
    2a34:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2a38:	01412c83          	lw	s9,20(sp)
    2a3c:	00ecfcb3          	and	s9,s9,a4
    2a40:	019d3cb3          	sltu	s9,s10,s9
    2a44:	41475733          	sra	a4,a4,s4
    2a48:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2a4c:	000cc863          	bltz	s9,2a5c <preact_relu_i8.constprop.2+0x378>
    2a50:	07f00d93          	li	s11,127
    2a54:	0195c463          	blt	a1,s9,2a5c <preact_relu_i8.constprop.2+0x378>
    2a58:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2a5c:	00578d03          	lb	s10,5(a5)
    const int32_t corrected = raw + q_bias[ch];
    2a60:	05012703          	lw	a4,80(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2a64:	01b68223          	sb	s11,4(a3)
    2a68:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2a6c:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2a70:	031d0cb3          	mul	s9,s10,a7
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2a74:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2a78:	031d1d33          	mulh	s10,s10,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2a7c:	00cc8733          	add	a4,s9,a2
    2a80:	01973cb3          	sltu	s9,a4,s9
    2a84:	01f75713          	srli	a4,a4,0x1f
    2a88:	01ac8cb3          	add	s9,s9,s10
    2a8c:	001c9c93          	slli	s9,s9,0x1
    2a90:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2a94:	05412c83          	lw	s9,84(sp)
    2a98:	01f75d13          	srli	s10,a4,0x1f
    2a9c:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2aa0:	01812c83          	lw	s9,24(sp)
    2aa4:	00ecfcb3          	and	s9,s9,a4
    2aa8:	019d3cb3          	sltu	s9,s10,s9
    2aac:	41375733          	sra	a4,a4,s3
    2ab0:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2ab4:	000cc863          	bltz	s9,2ac4 <preact_relu_i8.constprop.2+0x3e0>
    2ab8:	07f00d93          	li	s11,127
    2abc:	0195c463          	blt	a1,s9,2ac4 <preact_relu_i8.constprop.2+0x3e0>
    2ac0:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2ac4:	00678d03          	lb	s10,6(a5)
    const int32_t corrected = raw + q_bias[ch];
    2ac8:	05812703          	lw	a4,88(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2acc:	01b682a3          	sb	s11,5(a3)
    2ad0:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2ad4:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2ad8:	030d0cb3          	mul	s9,s10,a6
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2adc:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2ae0:	030d1d33          	mulh	s10,s10,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2ae4:	00cc8733          	add	a4,s9,a2
    2ae8:	01973cb3          	sltu	s9,a4,s9
    2aec:	01f75713          	srli	a4,a4,0x1f
    2af0:	01ac8cb3          	add	s9,s9,s10
    2af4:	001c9c93          	slli	s9,s9,0x1
    2af8:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2afc:	05c12c83          	lw	s9,92(sp)
    2b00:	01f75d13          	srli	s10,a4,0x1f
    2b04:	019d0d33          	add	s10,s10,s9
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2b08:	01c12c83          	lw	s9,28(sp)
    2b0c:	00ecfcb3          	and	s9,s9,a4
    2b10:	019d3cb3          	sltu	s9,s10,s9
    2b14:	41275733          	sra	a4,a4,s2
    2b18:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2b1c:	000cc863          	bltz	s9,2b2c <preact_relu_i8.constprop.2+0x448>
    2b20:	07f00d93          	li	s11,127
    2b24:	0195c463          	blt	a1,s9,2b2c <preact_relu_i8.constprop.2+0x448>
    2b28:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2b2c:	00778d03          	lb	s10,7(a5)
    const int32_t corrected = raw + q_bias[ch];
    2b30:	02812703          	lw	a4,40(sp)
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2b34:	01b68323          	sb	s11,6(a3)
    2b38:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2b3c:	00ed0d33          	add	s10,s10,a4
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2b40:	02ad0cb3          	mul	s9,s10,a0
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2b44:	00000d93          	li	s11,0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2b48:	02ad1d33          	mulh	s10,s10,a0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2b4c:	00cc8733          	add	a4,s9,a2
    2b50:	01973cb3          	sltu	s9,a4,s9
    2b54:	01f75713          	srli	a4,a4,0x1f
    2b58:	01ac8cb3          	add	s9,s9,s10
    2b5c:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2b60:	02412d03          	lw	s10,36(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2b64:	00ec8733          	add	a4,s9,a4
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2b68:	01f75c93          	srli	s9,a4,0x1f
    2b6c:	01ac8cb3          	add	s9,s9,s10
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2b70:	00c12d03          	lw	s10,12(sp)
    2b74:	00ed7d33          	and	s10,s10,a4
    2b78:	01acbcb3          	sltu	s9,s9,s10
    2b7c:	40975733          	sra	a4,a4,s1
    2b80:	00ec8cb3          	add	s9,s9,a4
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2b84:	000cc863          	bltz	s9,2b94 <preact_relu_i8.constprop.2+0x4b0>
    2b88:	07f00d93          	li	s11,127
    2b8c:	0195c463          	blt	a1,s9,2b94 <preact_relu_i8.constprop.2+0x4b0>
    2b90:	000c8d93          	mv	s11,s9
    for (uint32_t pos = 0; pos < len; ++pos) {
    2b94:	80007737          	lui	a4,0x80007
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2b98:	01b683a3          	sb	s11,7(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
    2b9c:	00878793          	addi	a5,a5,8
    2ba0:	4e070713          	addi	a4,a4,1248 # 800074e0 <buf_a+0x408>
    2ba4:	00868693          	addi	a3,a3,8
    2ba8:	caf71ee3          	bne	a4,a5,2864 <preact_relu_i8.constprop.2+0x180>
}
    2bac:	08c12403          	lw	s0,140(sp)
    2bb0:	08812483          	lw	s1,136(sp)
    2bb4:	08412903          	lw	s2,132(sp)
    2bb8:	08012983          	lw	s3,128(sp)
    2bbc:	07c12a03          	lw	s4,124(sp)
    2bc0:	07812a83          	lw	s5,120(sp)
    2bc4:	07412b03          	lw	s6,116(sp)
    2bc8:	07012b83          	lw	s7,112(sp)
    2bcc:	06c12c03          	lw	s8,108(sp)
    2bd0:	06812c83          	lw	s9,104(sp)
    2bd4:	06412d03          	lw	s10,100(sp)
    2bd8:	06012d83          	lw	s11,96(sp)
    2bdc:	09010113          	addi	sp,sp,144
    2be0:	00008067          	ret

00002be4 <preact_relu_i8.constprop.3>:
    const uint32_t shift = q_shift[ch];
    2be4:	800007b7          	lui	a5,0x80000
static __attribute__((noinline)) void preact_relu_i8(
    2be8:	fc010113          	addi	sp,sp,-64
    const uint32_t shift = q_shift[ch];
    2bec:	00078793          	mv	a5,a5
    2bf0:	0087a383          	lw	t2,8(a5) # 80000008 <q_shift+0x8>
    2bf4:	00c7a283          	lw	t0,12(a5)
static __attribute__((noinline)) void preact_relu_i8(
    2bf8:	02812e23          	sw	s0,60(sp)
    2bfc:	02912c23          	sw	s1,56(sp)
    const uint32_t shift = q_shift[ch];
    2c00:	0047a403          	lw	s0,4(a5)
    2c04:	0007a483          	lw	s1,0(a5)
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2c08:	00100793          	li	a5,1
    2c0c:	00879f33          	sll	t5,a5,s0
    2c10:	00979fb3          	sll	t6,a5,s1
    2c14:	00779eb3          	sll	t4,a5,t2
    2c18:	005797b3          	sll	a5,a5,t0
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2c1c:	80000737          	lui	a4,0x80000
    const int32_t corrected = raw + q_bias[ch];
    2c20:	88018693          	addi	a3,gp,-1920 # 80000080 <q_bias>
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2c24:	04070713          	addi	a4,a4,64 # 80000040 <q_mult>
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2c28:	fff78e13          	addi	t3,a5,-1
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2c2c:	00072303          	lw	t1,0(a4)
    2c30:	00472883          	lw	a7,4(a4)
    2c34:	00872803          	lw	a6,8(a4)
    2c38:	00c72503          	lw	a0,12(a4)
static __attribute__((noinline)) void preact_relu_i8(
    2c3c:	03512423          	sw	s5,40(sp)
    2c40:	03612223          	sw	s6,36(sp)
    const int32_t corrected = raw + q_bias[ch];
    2c44:	00c6aa83          	lw	s5,12(a3)
    2c48:	0086ab03          	lw	s6,8(a3)
static __attribute__((noinline)) void preact_relu_i8(
    2c4c:	03712023          	sw	s7,32(sp)
    2c50:	01812e23          	sw	s8,28(sp)
    const int32_t corrected = raw + q_bias[ch];
    2c54:	0046ab83          	lw	s7,4(a3)
    2c58:	0006ac03          	lw	s8,0(a3)
    2c5c:	80007737          	lui	a4,0x80007
    const uint32_t mask = (UINT32_C(1) << shift) - 1U;
    2c60:	ffff8f93          	addi	t6,t6,-1 # 3fffffff <__neorv32_ram_size+0x3ffeffff>
    2c64:	ffff0f13          	addi	t5,t5,-1
    2c68:	fffe8e93          	addi	t4,t4,-1
    2c6c:	800056b7          	lui	a3,0x80005
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2c70:	001e5793          	srli	a5,t3,0x1
static __attribute__((noinline)) void preact_relu_i8(
    2c74:	03212a23          	sw	s2,52(sp)
    2c78:	03312823          	sw	s3,48(sp)
    2c7c:	03412623          	sw	s4,44(sp)
    2c80:	01912c23          	sw	s9,24(sp)
    2c84:	01a12a23          	sw	s10,20(sp)
    2c88:	01b12823          	sw	s11,16(sp)
    2c8c:	0d870713          	addi	a4,a4,216 # 800070d8 <buf_a>
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2c90:	001fda13          	srli	s4,t6,0x1
    2c94:	001f5993          	srli	s3,t5,0x1
    2c98:	001ed913          	srli	s2,t4,0x1
    2c9c:	00f12623          	sw	a5,12(sp)
    2ca0:	0d068693          	addi	a3,a3,208 # 800050d0 <buf_out>
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2ca4:	40000637          	lui	a2,0x40000
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2ca8:	07f00593          	li	a1,127
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2cac:	00070d03          	lb	s10,0(a4)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2cb0:	00000d93          	li	s11,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2cb4:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2cb8:	018d0d33          	add	s10,s10,s8
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2cbc:	026d0cb3          	mul	s9,s10,t1
    2cc0:	026d1d33          	mulh	s10,s10,t1
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2cc4:	00cc87b3          	add	a5,s9,a2
    2cc8:	0197bcb3          	sltu	s9,a5,s9
    2ccc:	01f7d793          	srli	a5,a5,0x1f
    2cd0:	01ac8cb3          	add	s9,s9,s10
    2cd4:	001c9c93          	slli	s9,s9,0x1
    2cd8:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2cdc:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2ce0:	00fffd33          	and	s10,t6,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2ce4:	014c8cb3          	add	s9,s9,s4
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2ce8:	01acbcb3          	sltu	s9,s9,s10
    2cec:	4097d7b3          	sra	a5,a5,s1
    2cf0:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2cf4:	000cc863          	bltz	s9,2d04 <preact_relu_i8.constprop.3+0x120>
    2cf8:	07f00d93          	li	s11,127
    2cfc:	0195c463          	blt	a1,s9,2d04 <preact_relu_i8.constprop.3+0x120>
    2d00:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2d04:	00170d03          	lb	s10,1(a4)
    2d08:	01b68023          	sb	s11,0(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2d0c:	00000d93          	li	s11,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2d10:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2d14:	017d0d33          	add	s10,s10,s7
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2d18:	031d0cb3          	mul	s9,s10,a7
    2d1c:	031d1d33          	mulh	s10,s10,a7
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2d20:	00cc87b3          	add	a5,s9,a2
    2d24:	0197bcb3          	sltu	s9,a5,s9
    2d28:	01f7d793          	srli	a5,a5,0x1f
    2d2c:	01ac8cb3          	add	s9,s9,s10
    2d30:	001c9c93          	slli	s9,s9,0x1
    2d34:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2d38:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2d3c:	00ff7d33          	and	s10,t5,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2d40:	013c8cb3          	add	s9,s9,s3
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2d44:	01acbcb3          	sltu	s9,s9,s10
    2d48:	4087d7b3          	sra	a5,a5,s0
    2d4c:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2d50:	000cc863          	bltz	s9,2d60 <preact_relu_i8.constprop.3+0x17c>
    2d54:	07f00d93          	li	s11,127
    2d58:	0195c463          	blt	a1,s9,2d60 <preact_relu_i8.constprop.3+0x17c>
    2d5c:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2d60:	00270d03          	lb	s10,2(a4)
    2d64:	01b680a3          	sb	s11,1(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2d68:	00000d93          	li	s11,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2d6c:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2d70:	016d0d33          	add	s10,s10,s6
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2d74:	030d0cb3          	mul	s9,s10,a6
    2d78:	030d1d33          	mulh	s10,s10,a6
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2d7c:	00cc87b3          	add	a5,s9,a2
    2d80:	0197bcb3          	sltu	s9,a5,s9
    2d84:	01f7d793          	srli	a5,a5,0x1f
    2d88:	01ac8cb3          	add	s9,s9,s10
    2d8c:	001c9c93          	slli	s9,s9,0x1
    2d90:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2d94:	01f7dc93          	srli	s9,a5,0x1f
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2d98:	00fefd33          	and	s10,t4,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2d9c:	012c8cb3          	add	s9,s9,s2
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2da0:	01acbcb3          	sltu	s9,s9,s10
    2da4:	4077d7b3          	sra	a5,a5,t2
    2da8:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2dac:	000cc863          	bltz	s9,2dbc <preact_relu_i8.constprop.3+0x1d8>
    2db0:	07f00d93          	li	s11,127
    2db4:	0195c463          	blt	a1,s9,2dbc <preact_relu_i8.constprop.3+0x1d8>
    2db8:	000c8d93          	mv	s11,s9
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2dbc:	00370d03          	lb	s10,3(a4)
    2dc0:	01b68123          	sb	s11,2(a3)
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2dc4:	00000d93          	li	s11,0
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2dc8:	004d1d13          	slli	s10,s10,0x4
    const int32_t corrected = raw + q_bias[ch];
    2dcc:	015d0d33          	add	s10,s10,s5
    const int64_t product = (int64_t)corrected * q_mult[ch];
    2dd0:	02ad0cb3          	mul	s9,s10,a0
    2dd4:	02ad1d33          	mulh	s10,s10,a0
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2dd8:	00cc87b3          	add	a5,s9,a2
    2ddc:	0197bcb3          	sltu	s9,a5,s9
    2de0:	01f7d793          	srli	a5,a5,0x1f
    2de4:	01ac8cb3          	add	s9,s9,s10
    2de8:	001c9c93          	slli	s9,s9,0x1
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2dec:	00c12d03          	lw	s10,12(sp)
    const int32_t high = (int32_t)((product + (INT64_C(1) << 30)) >> 31);
    2df0:	00fc87b3          	add	a5,s9,a5
    const uint32_t threshold = (mask >> 1) + (high < 0);
    2df4:	01f7dc93          	srli	s9,a5,0x1f
    2df8:	01ac8cb3          	add	s9,s9,s10
    const int32_t q = (high >> shift) + (((uint32_t)high & mask) > threshold);
    2dfc:	00fe7d33          	and	s10,t3,a5
    2e00:	01acbcb3          	sltu	s9,s9,s10
    2e04:	4057d7b3          	sra	a5,a5,t0
    2e08:	00fc8cb3          	add	s9,s9,a5
    return q < clamp_min ? (int8_t)clamp_min : q > 127 ? 127 : (int8_t)q;
    2e0c:	000cc863          	bltz	s9,2e1c <preact_relu_i8.constprop.3+0x238>
    2e10:	07f00d93          	li	s11,127
    2e14:	0195c463          	blt	a1,s9,2e1c <preact_relu_i8.constprop.3+0x238>
    2e18:	000c8d93          	mv	s11,s9
    for (uint32_t pos = 0; pos < len; ++pos) {
    2e1c:	800077b7          	lui	a5,0x80007
            out[pos * ch + c] = requant_sample((int32_t)in[pos * ch + c] * 16, c, 0);
    2e20:	01b681a3          	sb	s11,3(a3)
    for (uint32_t pos = 0; pos < len; ++pos) {
    2e24:	00470713          	addi	a4,a4,4
    2e28:	4dc78793          	addi	a5,a5,1244 # 800074dc <buf_a+0x404>
    2e2c:	00468693          	addi	a3,a3,4
    2e30:	e6e79ee3          	bne	a5,a4,2cac <preact_relu_i8.constprop.3+0xc8>
}
    2e34:	03c12403          	lw	s0,60(sp)
    2e38:	03812483          	lw	s1,56(sp)
    2e3c:	03412903          	lw	s2,52(sp)
    2e40:	03012983          	lw	s3,48(sp)
    2e44:	02c12a03          	lw	s4,44(sp)
    2e48:	02812a83          	lw	s5,40(sp)
    2e4c:	02412b03          	lw	s6,36(sp)
    2e50:	02012b83          	lw	s7,32(sp)
    2e54:	01c12c03          	lw	s8,28(sp)
    2e58:	01812c83          	lw	s9,24(sp)
    2e5c:	01412d03          	lw	s10,20(sp)
    2e60:	01012d83          	lw	s11,16(sp)
    2e64:	04010113          	addi	sp,sp,64
    2e68:	00008067          	ret

00002e6c <main>:
    const uint32_t t1 = cycle();
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
}
#endif

int main(void) {
    2e6c:	f9010113          	addi	sp,sp,-112
    2e70:	06112623          	sw	ra,108(sp)
    2e74:	06812423          	sw	s0,104(sp)
    2e78:	06912223          	sw	s1,100(sp)
    2e7c:	07212023          	sw	s2,96(sp)
    2e80:	05312e23          	sw	s3,92(sp)
    2e84:	05412c23          	sw	s4,88(sp)
    2e88:	05512a23          	sw	s5,84(sp)
    2e8c:	05612823          	sw	s6,80(sp)
    2e90:	05712623          	sw	s7,76(sp)
    2e94:	05812423          	sw	s8,72(sp)
    2e98:	05912223          	sw	s9,68(sp)
    2e9c:	05a12023          	sw	s10,64(sp)
    2ea0:	03b12e23          	sw	s11,60(sp)
#ifndef AFIB_HOST_CHECK
    neorv32_rte_setup();
    2ea4:	15d010ef          	jal	4800 <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
    2ea8:	000055b7          	lui	a1,0x5
    2eac:	b0058593          	addi	a1,a1,-1280 # 4b00 <neorv32_uart_vprintf+0x168>
    2eb0:	00000613          	li	a2,0
    2eb4:	fff50537          	lui	a0,0xfff50
    2eb8:	1fd010ef          	jal	48b4 <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    2ebc:	00100413          	li	s0,1
    2ec0:	32043073          	csrc	mcountinhibit,s0
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
#endif

#if AFIB_GROUP == 0
    bench_conv(0, 2049, 1, 2, 1, 0);
    2ec4:	000015b7          	lui	a1,0x1
    2ec8:	00040693          	mv	a3,s0
    2ecc:	00040613          	mv	a2,s0
    2ed0:	80158593          	addi	a1,a1,-2047 # 801 <maxpool1d.constprop.1+0x145>
    2ed4:	00000713          	li	a4,0
    2ed8:	00000513          	li	a0,0
    2edc:	908ff0ef          	jal	1fe4 <bench_conv.constprop.1>
    bench_conv(1, 2049, 2, 2, 1, 0);
    2ee0:	000015b7          	lui	a1,0x1
    2ee4:	00040693          	mv	a3,s0
    2ee8:	00040513          	mv	a0,s0
    2eec:	80158593          	addi	a1,a1,-2047 # 801 <maxpool1d.constprop.1+0x145>
    2ef0:	00000713          	li	a4,0
    2ef4:	00200613          	li	a2,2
    2ef8:	8ecff0ef          	jal	1fe4 <bench_conv.constprop.1>
    bench_conv(2, 2049, 2, 2, 2, -128);
    2efc:	00200693          	li	a3,2
    2f00:	000015b7          	lui	a1,0x1
    2f04:	00068613          	mv	a2,a3
    2f08:	00068513          	mv	a0,a3
    2f0c:	80158593          	addi	a1,a1,-2047 # 801 <maxpool1d.constprop.1+0x145>
    2f10:	f8000713          	li	a4,-128
    2f14:	8d0ff0ef          	jal	1fe4 <bench_conv.constprop.1>
    bench_conv(3, 1025, 2, 2, 1, 0);
    2f18:	00040693          	mv	a3,s0
    2f1c:	00000713          	li	a4,0
    2f20:	00200613          	li	a2,2
    2f24:	40100593          	li	a1,1025
    2f28:	00300513          	li	a0,3
    2f2c:	8b8ff0ef          	jal	1fe4 <bench_conv.constprop.1>
    bench_conv(4, 513, 2, 2, 1, 0);
    2f30:	00040693          	mv	a3,s0
    2f34:	00000713          	li	a4,0
    2f38:	00200613          	li	a2,2
    2f3c:	20100593          	li	a1,513
    2f40:	00400513          	li	a0,4
    2f44:	8a0ff0ef          	jal	1fe4 <bench_conv.constprop.1>
    for (uint32_t i = 0; i < count; ++i)
    2f48:	80007b37          	lui	s6,0x80007
    2f4c:	0d8b0b13          	addi	s6,s6,216 # 800070d8 <buf_a>
    bench_conv(4, 513, 2, 2, 1, 0);
    2f50:	6432a7b7          	lui	a5,0x6432a
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2f54:	001965b7          	lui	a1,0x196
    2f58:	3c6ef637          	lui	a2,0x3c6ef
    2f5c:	402b0413          	addi	s0,s6,1026
    bench_conv(4, 513, 2, 2, 1, 0);
    2f60:	000b0713          	mv	a4,s6
    2f64:	56c78793          	addi	a5,a5,1388 # 6432a56c <__neorv32_ram_size+0x6431a56c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2f68:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    2f6c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    2f70:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    2f74:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2f78:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    2f7c:	0187d693          	srli	a3,a5,0x18
    2f80:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    2f84:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    2f88:	fe8714e3          	bne	a4,s0,2f70 <main+0x104>
    2f8c:	80000ab7          	lui	s5,0x80000
    2f90:	0c0a8a93          	addi	s5,s5,192 # 800000c0 <weights>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2f94:	001965b7          	lui	a1,0x196
    2f98:	3c6ef637          	lui	a2,0x3c6ef
    2f9c:	080a8513          	addi	a0,s5,128
    for (uint32_t i = 0; i < count; ++i)
    2fa0:	000a8713          	mv	a4,s5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2fa4:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    2fa8:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    2fac:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    2fb0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    2fb4:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    2fb8:	0187d693          	srli	a3,a5,0x18
    2fbc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    2fc0:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    2fc4:	fea714e3          	bne	a4,a0,2fac <main+0x140>
    fill_qparams(c_out, &state);
    2fc8:	02c10513          	addi	a0,sp,44
    2fcc:	02f12623          	sw	a5,44(sp)
    2fd0:	b7dfe0ef          	jal	1b4c <fill_qparams.constprop.3>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2fd4:	b00029f3          	csrr	s3,mcycle
    conv1d_mac(buf_a, weights, acc_buf, len_in, len_out, c_in, c_out, stride);
    2fd8:	20100513          	li	a0,513
    2fdc:	ec0fe0ef          	jal	169c <conv1d_mac.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2fe0:	b0002a73          	csrr	s4,mcycle
    requantize_i32(acc_buf, buf_out, len_out, c_out, clamp_min);
    2fe4:	20100513          	li	a0,513
    2fe8:	c2cfe0ef          	jal	1414 <requantize_i32.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    2fec:	b0002573          	csrr	a0,mcycle
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    2ff0:	800057b7          	lui	a5,0x80005
    2ff4:	0d078493          	addi	s1,a5,208 # 800050d0 <buf_out>
    2ff8:	00548593          	addi	a1,s1,5
    uint32_t hash = UINT32_C(2166136261);
    2ffc:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3000:	01000637          	lui	a2,0x1000
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    3004:	413a09b3          	sub	s3,s4,s3
    3008:	41450533          	sub	a0,a0,s4
    for (uint32_t i = 0; i < count; ++i)
    300c:	7ff58593          	addi	a1,a1,2047
    3010:	00048b93          	mv	s7,s1
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    3014:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    3018:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    301c:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3020:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    3024:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3028:	00f6c7b3          	xor	a5,a3,a5
    302c:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    3030:	feb718e3          	bne	a4,a1,3020 <main+0x1b4>
    LOG("AFIB_CONV,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
    3034:	20100713          	li	a4,513
    3038:	000055b7          	lui	a1,0x5
    303c:	00070693          	mv	a3,a4
    3040:	00100893          	li	a7,1
    3044:	00400813          	li	a6,4
    3048:	00f12423          	sw	a5,8(sp)
    304c:	00a12223          	sw	a0,4(sp)
    3050:	00200793          	li	a5,2
    3054:	e5858593          	addi	a1,a1,-424 # 4e58 <__fini_array_end+0x50>
    3058:	00500613          	li	a2,5
    305c:	fff50537          	lui	a0,0xfff50
    3060:	01312023          	sw	s3,0(sp)
    3064:	4dd010ef          	jal	4d40 <neorv32_uart_printf>
    bench_conv(5, 513, 2, 4, 1, 0);

    bench_avg(0, 1025, 2, 2);
    3068:	00200613          	li	a2,2
    306c:	40100593          	li	a1,1025
    3070:	00000513          	li	a0,0
    3074:	a98fe0ef          	jal	130c <bench_avg.constprop.3>
    bench_avg(1, 513, 2, 1);
    3078:	00100613          	li	a2,1
    307c:	00060513          	mv	a0,a2
    3080:	20100593          	li	a1,513
    3084:	a88fe0ef          	jal	130c <bench_avg.constprop.3>
    bench_avg(2, 513, 4, 2);
    3088:	00200613          	li	a2,2
    308c:	00060513          	mv	a0,a2
    3090:	20100593          	li	a1,513
    3094:	8d4fe0ef          	jal	1168 <bench_avg.constprop.2>
    bench_avg(3, 257, 4, 1);
    3098:	00100613          	li	a2,1
    309c:	10100593          	li	a1,257
    30a0:	00300513          	li	a0,3
    30a4:	8c4fe0ef          	jal	1168 <bench_avg.constprop.2>
    bench_avg(4, 257, 8, 2);
    30a8:	00200613          	li	a2,2
    30ac:	10100593          	li	a1,257
    30b0:	00400513          	li	a0,4
    30b4:	ec9fd0ef          	jal	f7c <bench_avg.constprop.1>
    bench_avg(5, 129, 8, 1);
    30b8:	00100613          	li	a2,1
    30bc:	08100593          	li	a1,129
    30c0:	00500513          	li	a0,5
    30c4:	eb9fd0ef          	jal	f7c <bench_avg.constprop.1>
    for (uint32_t i = 0; i < count; ++i)
    30c8:	011b0513          	addi	a0,s6,17
    uint32_t state = UINT32_C(0x71000000) + id;
    30cc:	710007b7          	lui	a5,0x71000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    30d0:	001965b7          	lui	a1,0x196
    30d4:	3c6ef637          	lui	a2,0x3c6ef
    30d8:	7ff50513          	addi	a0,a0,2047 # fff507ff <__crt0_stack_top+0x7ff407ff>
    bench_avg(5, 129, 8, 1);
    30dc:	000b0713          	mv	a4,s6
    uint32_t state = UINT32_C(0x71000000) + id;
    30e0:	00678793          	addi	a5,a5,6 # 71000006 <__neorv32_ram_size+0x70ff0006>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    30e4:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    30e8:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    30ec:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    30f0:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    30f4:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    30f8:	0187d693          	srli	a3,a5,0x18
    30fc:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    3100:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    3104:	fee514e3          	bne	a0,a4,30ec <main+0x280>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3108:	b00029f3          	csrr	s3,mcycle
    avgpool1d(buf_a, buf_out, len_in, len_out, ch, stride);
    310c:	04100513          	li	a0,65
    3110:	a0dfd0ef          	jal	b1c <avgpool1d.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3114:	b00025f3          	csrr	a1,mcycle
    uint32_t hash = UINT32_C(2166136261);
    3118:	811ca7b7          	lui	a5,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    311c:	01000637          	lui	a2,0x1000
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    3120:	413585b3          	sub	a1,a1,s3
    for (uint32_t i = 0; i < count; ++i)
    3124:	41048c13          	addi	s8,s1,1040
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    3128:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    312c:	dc578793          	addi	a5,a5,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3130:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3134:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    3138:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    313c:	00f6c7b3          	xor	a5,a3,a5
    3140:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    3144:	ff8718e3          	bne	a4,s8,3134 <main+0x2c8>
    LOG("AFIB_POOL,avg,%u,%u,%u,%u,%u,%u,%u,%u\n",
    3148:	01000813          	li	a6,16
    314c:	00b12023          	sw	a1,0(sp)
    3150:	000055b7          	lui	a1,0x5
    3154:	04100713          	li	a4,65
    3158:	00200893          	li	a7,2
    315c:	00f12223          	sw	a5,4(sp)
    3160:	e3058593          	addi	a1,a1,-464 # 4e30 <__fini_array_end+0x28>
    3164:	00080793          	mv	a5,a6
    3168:	08100693          	li	a3,129
    316c:	00600613          	li	a2,6
    3170:	fff50537          	lui	a0,0xfff50
    3174:	3cd010ef          	jal	4d40 <neorv32_uart_printf>
    bench_avg(6, 129, 16, 2);

    bench_max(0, 2049, 2, 2, 2);
    3178:	00200693          	li	a3,2
    317c:	000015b7          	lui	a1,0x1
    3180:	00068613          	mv	a2,a3
    3184:	80158593          	addi	a1,a1,-2047 # 801 <maxpool1d.constprop.1+0x145>
    3188:	00000513          	li	a0,0
    318c:	87dfd0ef          	jal	a08 <bench_max.constprop.1>
    bench_max(1, 1025, 2, 2, 2);
    3190:	00200693          	li	a3,2
    3194:	00068613          	mv	a2,a3
    3198:	40100593          	li	a1,1025
    319c:	00100513          	li	a0,1
    31a0:	869fd0ef          	jal	a08 <bench_max.constprop.1>
    bench_max(2, 513, 2, 2, 1);
    31a4:	00200613          	li	a2,2
    31a8:	00060513          	mv	a0,a2
    31ac:	00100693          	li	a3,1
    31b0:	20100593          	li	a1,513
    31b4:	855fd0ef          	jal	a08 <bench_max.constprop.1>
    bench_max(3, 513, 2, 4, 2);
    31b8:	00200693          	li	a3,2
    31bc:	00400613          	li	a2,4
    31c0:	20100593          	li	a1,513
    31c4:	00300513          	li	a0,3
    31c8:	841fd0ef          	jal	a08 <bench_max.constprop.1>
    bench_max(4, 257, 4, 4, 1);
    31cc:	00400593          	li	a1,4
    31d0:	00058513          	mv	a0,a1
    31d4:	00100613          	li	a2,1
    31d8:	e40fd0ef          	jal	818 <bench_max.constprop.0>
    bench_max(5, 257, 4, 8, 2);
    31dc:	00200613          	li	a2,2
    31e0:	00800593          	li	a1,8
    31e4:	00500513          	li	a0,5
    31e8:	e30fd0ef          	jal	818 <bench_max.constprop.0>
    bench_max(6, 129, 8, 8, 1);
    31ec:	00100613          	li	a2,1
    31f0:	00800593          	li	a1,8
    31f4:	00600513          	li	a0,6
    31f8:	bc8fd0ef          	jal	5c0 <bench_max.constprop.2>
    bench_max(7, 129, 8, 16, 2);
    31fc:	00200613          	li	a2,2
    3200:	01000593          	li	a1,16
    3204:	00700513          	li	a0,7
    3208:	bb8fd0ef          	jal	5c0 <bench_max.constprop.2>

    bench_vec(0, 1025, 2);
    320c:	40100593          	li	a1,1025
    3210:	00000513          	li	a0,0
    3214:	b30ff0ef          	jal	2544 <bench_vec.constprop.3>
    bench_vec(1, 513, 2);
    3218:	20100593          	li	a1,513
    321c:	00100513          	li	a0,1
    3220:	b24ff0ef          	jal	2544 <bench_vec.constprop.3>
    3224:	730007b7          	lui	a5,0x73000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3228:	001965b7          	lui	a1,0x196
    322c:	3c6ef637          	lui	a2,0x3c6ef
    3230:	404b0513          	addi	a0,s6,1028
    bench_vec(1, 513, 2);
    3234:	000b0713          	mv	a4,s6
    3238:	00278793          	addi	a5,a5,2 # 73000002 <__neorv32_ram_size+0x72ff0002>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    323c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    3240:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    3244:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    3248:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    324c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    3250:	0187d693          	srli	a3,a5,0x18
    3254:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    3258:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    325c:	fee514e3          	bne	a0,a4,3244 <main+0x3d8>
    3260:	80006cb7          	lui	s9,0x80006
    3264:	0d4c8c93          	addi	s9,s9,212 # 800060d4 <buf_b>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3268:	001965b7          	lui	a1,0x196
    326c:	3c6ef637          	lui	a2,0x3c6ef
    3270:	404c8513          	addi	a0,s9,1028
    for (uint32_t i = 0; i < count; ++i)
    3274:	000c8713          	mv	a4,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3278:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    327c:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    3280:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    3284:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3288:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    328c:	0187d693          	srli	a3,a5,0x18
    3290:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    3294:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    3298:	fee514e3          	bne	a0,a4,3280 <main+0x414>
    fill_qparams(ch, &state);
    329c:	02c10513          	addi	a0,sp,44
    32a0:	02f12623          	sw	a5,44(sp)
    32a4:	8a9fe0ef          	jal	1b4c <fill_qparams.constprop.3>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    32a8:	b0002a73          	csrr	s4,mcycle
    preact_relu_i8(buf_a, buf_out, len, ch);
    32ac:	939ff0ef          	jal	2be4 <preact_relu_i8.constprop.3>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    32b0:	b00027f3          	csrr	a5,mcycle
    uint32_t hash = UINT32_C(2166136261);
    32b4:	811ca9b7          	lui	s3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    32b8:	01000637          	lui	a2,0x1000
    32bc:	40448d13          	addi	s10,s1,1028
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    32c0:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    32c4:	dc598993          	addi	s3,s3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    32c8:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    32cc:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    32d0:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    32d4:	0136c9b3          	xor	s3,a3,s3
    32d8:	02c989b3          	mul	s3,s3,a2
    for (uint32_t i = 0; i < count; ++i)
    32dc:	feed18e3          	bne	s10,a4,32cc <main+0x460>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    32e0:	00f12823          	sw	a5,16(sp)
    32e4:	b0002973          	csrr	s2,mcycle
    residual_add_i8(buf_a, buf_b, buf_out, len * ch, ma, mb);
    32e8:	40400513          	li	a0,1028
    32ec:	ed5fc0ef          	jal	1c0 <residual_add_i8.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    32f0:	b0002df3          	csrr	s11,mcycle
    LOG("AFIB_VEC,relu,%u,%u,%u,%u,%u\n", id, len, ch, t1 - t0, h_relu);
    32f4:	01012783          	lw	a5,16(sp)
    32f8:	00098813          	mv	a6,s3
    32fc:	00400713          	li	a4,4
    3300:	414787b3          	sub	a5,a5,s4
    3304:	00005a37          	lui	s4,0x5
    3308:	00200613          	li	a2,2
    330c:	e80a0593          	addi	a1,s4,-384 # 4e80 <__fini_array_end+0x78>
    3310:	10100693          	li	a3,257
    3314:	fff50537          	lui	a0,0xfff50
    3318:	229010ef          	jal	4d40 <neorv32_uart_printf>
    uint32_t hash = UINT32_C(2166136261);
    331c:	811ca837          	lui	a6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3320:	01000637          	lui	a2,0x1000
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3324:	412d87b3          	sub	a5,s11,s2
    3328:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    332c:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3330:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3334:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    3338:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    333c:	0106c833          	xor	a6,a3,a6
    3340:	02c80833          	mul	a6,a6,a2
    for (uint32_t i = 0; i < count; ++i)
    3344:	ffa718e3          	bne	a4,s10,3334 <main+0x4c8>
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3348:	00005737          	lui	a4,0x5
    334c:	ea070593          	addi	a1,a4,-352 # 4ea0 <__fini_array_end+0x98>
    3350:	00200613          	li	a2,2
    3354:	00400713          	li	a4,4
    3358:	fff50537          	lui	a0,0xfff50
    335c:	10100693          	li	a3,257
    3360:	1e1010ef          	jal	4d40 <neorv32_uart_printf>
    uint32_t state = UINT32_C(0x73000000) + id;
    3364:	730007b7          	lui	a5,0x73000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3368:	001965b7          	lui	a1,0x196
    336c:	3c6ef637          	lui	a2,0x3c6ef
    3370:	408b0513          	addi	a0,s6,1032
    3374:	000b0713          	mv	a4,s6
    uint32_t state = UINT32_C(0x73000000) + id;
    3378:	00378793          	addi	a5,a5,3 # 73000003 <__neorv32_ram_size+0x72ff0003>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    337c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    3380:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    3384:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    3388:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    338c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    3390:	0187d693          	srli	a3,a5,0x18
    3394:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    3398:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    339c:	fea714e3          	bne	a4,a0,3384 <main+0x518>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    33a0:	00196637          	lui	a2,0x196
    33a4:	3c6ef5b7          	lui	a1,0x3c6ef
    33a8:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    33ac:	35f58593          	addi	a1,a1,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    33b0:	408c8513          	addi	a0,s9,1032
    for (uint32_t i = 0; i < count; ++i)
    33b4:	000c8713          	mv	a4,s9
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    33b8:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    33bc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    33c0:	00b787b3          	add	a5,a5,a1
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    33c4:	0187d693          	srli	a3,a5,0x18
    33c8:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    33cc:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    33d0:	fee514e3          	bne	a0,a4,33b8 <main+0x54c>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    33d4:	02c787b3          	mul	a5,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    33d8:	88018993          	addi	s3,gp,-1920 # 80000080 <q_bias>
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    33dc:	400006b7          	lui	a3,0x40000
    33e0:	800008b7          	lui	a7,0x80000
    33e4:	04088913          	addi	s2,a7,64 # 80000040 <q_mult>
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    33e8:	80000db7          	lui	s11,0x80000
    33ec:	000d8d93          	mv	s11,s11
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    33f0:	00b787b3          	add	a5,a5,a1
    33f4:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    33f8:	0147d793          	srli	a5,a5,0x14
    33fc:	80078793          	addi	a5,a5,-2048
    3400:	00f9a023          	sw	a5,0(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3404:	00b70733          	add	a4,a4,a1
    3408:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    340c:	00271713          	slli	a4,a4,0x2
    3410:	00275713          	srli	a4,a4,0x2
    3414:	00d76733          	or	a4,a4,a3
    3418:	00e92023          	sw	a4,0(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    341c:	00b787b3          	add	a5,a5,a1
    3420:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3424:	0187d793          	srli	a5,a5,0x18
    3428:	0077f793          	andi	a5,a5,7
    342c:	00578793          	addi	a5,a5,5
    3430:	00fda023          	sw	a5,0(s11) # 80000000 <q_shift>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3434:	00b707b3          	add	a5,a4,a1
    3438:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    343c:	0147d793          	srli	a5,a5,0x14
    3440:	80078793          	addi	a5,a5,-2048
    3444:	00f9a223          	sw	a5,4(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3448:	00b70733          	add	a4,a4,a1
    344c:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3450:	00271713          	slli	a4,a4,0x2
    3454:	00275713          	srli	a4,a4,0x2
    3458:	00d76733          	or	a4,a4,a3
    345c:	00e92223          	sw	a4,4(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3460:	00b787b3          	add	a5,a5,a1
    3464:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3468:	0187d793          	srli	a5,a5,0x18
    346c:	0077f793          	andi	a5,a5,7
    3470:	00578793          	addi	a5,a5,5
    3474:	00fda223          	sw	a5,4(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3478:	00b707b3          	add	a5,a4,a1
    347c:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3480:	0147d793          	srli	a5,a5,0x14
    3484:	80078793          	addi	a5,a5,-2048
    3488:	00f9a423          	sw	a5,8(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    348c:	00b70733          	add	a4,a4,a1
    3490:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3494:	00271713          	slli	a4,a4,0x2
    3498:	00275713          	srli	a4,a4,0x2
    349c:	00d76733          	or	a4,a4,a3
    34a0:	00e92423          	sw	a4,8(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    34a4:	00b787b3          	add	a5,a5,a1
    34a8:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    34ac:	0187d793          	srli	a5,a5,0x18
    34b0:	0077f793          	andi	a5,a5,7
    34b4:	00578793          	addi	a5,a5,5
    34b8:	00fda423          	sw	a5,8(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    34bc:	00b707b3          	add	a5,a4,a1
    34c0:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    34c4:	0147d793          	srli	a5,a5,0x14
    34c8:	80078793          	addi	a5,a5,-2048
    34cc:	00f9a623          	sw	a5,12(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    34d0:	00b70733          	add	a4,a4,a1
    34d4:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    34d8:	00271713          	slli	a4,a4,0x2
    34dc:	00275713          	srli	a4,a4,0x2
    34e0:	00d76733          	or	a4,a4,a3
    34e4:	00e92623          	sw	a4,12(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    34e8:	00b787b3          	add	a5,a5,a1
    34ec:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    34f0:	0187d793          	srli	a5,a5,0x18
    34f4:	0077f793          	andi	a5,a5,7
    34f8:	00578793          	addi	a5,a5,5
    34fc:	00fda623          	sw	a5,12(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3500:	00b707b3          	add	a5,a4,a1
    3504:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3508:	0147d793          	srli	a5,a5,0x14
    350c:	80078793          	addi	a5,a5,-2048
    3510:	00f9a823          	sw	a5,16(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3514:	00b70733          	add	a4,a4,a1
    3518:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    351c:	00271713          	slli	a4,a4,0x2
    3520:	00275713          	srli	a4,a4,0x2
    3524:	00d76733          	or	a4,a4,a3
    3528:	00e92823          	sw	a4,16(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    352c:	00b787b3          	add	a5,a5,a1
    3530:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3534:	0187d793          	srli	a5,a5,0x18
    3538:	0077f793          	andi	a5,a5,7
    353c:	00578793          	addi	a5,a5,5
    3540:	00fda823          	sw	a5,16(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3544:	00b707b3          	add	a5,a4,a1
    3548:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    354c:	0147d793          	srli	a5,a5,0x14
    3550:	80078793          	addi	a5,a5,-2048
    3554:	00f9aa23          	sw	a5,20(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3558:	00b70733          	add	a4,a4,a1
    355c:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3560:	00271713          	slli	a4,a4,0x2
    3564:	00275713          	srli	a4,a4,0x2
    3568:	00d76733          	or	a4,a4,a3
    356c:	00e92a23          	sw	a4,20(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3570:	00b787b3          	add	a5,a5,a1
    3574:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3578:	0187d793          	srli	a5,a5,0x18
    357c:	0077f793          	andi	a5,a5,7
    3580:	00578793          	addi	a5,a5,5
    3584:	00fdaa23          	sw	a5,20(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3588:	00b707b3          	add	a5,a4,a1
    358c:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3590:	0147d793          	srli	a5,a5,0x14
    3594:	80078793          	addi	a5,a5,-2048
    3598:	00f9ac23          	sw	a5,24(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    359c:	00b70733          	add	a4,a4,a1
    35a0:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    35a4:	00271713          	slli	a4,a4,0x2
    35a8:	00275713          	srli	a4,a4,0x2
    35ac:	00d76733          	or	a4,a4,a3
    35b0:	00e92c23          	sw	a4,24(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    35b4:	00b787b3          	add	a5,a5,a1
    35b8:	02c78733          	mul	a4,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    35bc:	0187d793          	srli	a5,a5,0x18
    35c0:	0077f793          	andi	a5,a5,7
    35c4:	00578793          	addi	a5,a5,5
    35c8:	00fdac23          	sw	a5,24(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    35cc:	00b707b3          	add	a5,a4,a1
    35d0:	02c78733          	mul	a4,a5,a2
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    35d4:	0147d793          	srli	a5,a5,0x14
    35d8:	80078793          	addi	a5,a5,-2048
    35dc:	00f9ae23          	sw	a5,28(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    35e0:	00b70733          	add	a4,a4,a1
    35e4:	02c707b3          	mul	a5,a4,a2
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    35e8:	00271713          	slli	a4,a4,0x2
    35ec:	00275713          	srli	a4,a4,0x2
    35f0:	00d76733          	or	a4,a4,a3
    35f4:	00e92e23          	sw	a4,28(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    35f8:	00b787b3          	add	a5,a5,a1
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    35fc:	0187d793          	srli	a5,a5,0x18
    3600:	0077f793          	andi	a5,a5,7
    3604:	00578793          	addi	a5,a5,5
    3608:	00fdae23          	sw	a5,28(s11)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    360c:	b0002d73          	csrr	s10,mcycle
    preact_relu_i8(buf_a, buf_out, len, ch);
    3610:	8d4ff0ef          	jal	26e4 <preact_relu_i8.constprop.2>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3614:	b00027f3          	csrr	a5,mcycle
    uint32_t hash = UINT32_C(2166136261);
    3618:	811ca837          	lui	a6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    361c:	01000637          	lui	a2,0x1000
    3620:	40848e13          	addi	t3,s1,1032
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3624:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    3628:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    362c:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3630:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    3634:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3638:	0106c833          	xor	a6,a3,a6
    363c:	02c80833          	mul	a6,a6,a2
    for (uint32_t i = 0; i < count; ++i)
    3640:	feee18e3          	bne	t3,a4,3630 <main+0x7c4>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3644:	00f12e23          	sw	a5,28(sp)
    3648:	01012c23          	sw	a6,24(sp)
    364c:	b0002f73          	csrr	t5,mcycle
    residual_add_i8(buf_a, buf_b, buf_out, len * ch, ma, mb);
    3650:	40800513          	li	a0,1032
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3654:	01e12a23          	sw	t5,20(sp)
    residual_add_i8(buf_a, buf_b, buf_out, len * ch, ma, mb);
    3658:	b69fc0ef          	jal	1c0 <residual_add_i8.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    365c:	b0002ef3          	csrr	t4,mcycle
    LOG("AFIB_VEC,relu,%u,%u,%u,%u,%u\n", id, len, ch, t1 - t0, h_relu);
    3660:	01c12783          	lw	a5,28(sp)
    3664:	01812803          	lw	a6,24(sp)
    3668:	00800713          	li	a4,8
    366c:	41a787b3          	sub	a5,a5,s10
    3670:	08100693          	li	a3,129
    3674:	00300613          	li	a2,3
    3678:	e80a0593          	addi	a1,s4,-384
    367c:	fff50537          	lui	a0,0xfff50
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3680:	01d12823          	sw	t4,16(sp)
    LOG("AFIB_VEC,relu,%u,%u,%u,%u,%u\n", id, len, ch, t1 - t0, h_relu);
    3684:	6bc010ef          	jal	4d40 <neorv32_uart_printf>
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3688:	01012e83          	lw	t4,16(sp)
    368c:	01412f03          	lw	t5,20(sp)
    uint32_t hash = UINT32_C(2166136261);
    3690:	811ca837          	lui	a6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3694:	01000637          	lui	a2,0x1000
    3698:	800056b7          	lui	a3,0x80005
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    369c:	41ee87b3          	sub	a5,t4,t5
    36a0:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    36a4:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    36a8:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    36ac:	4d868e13          	addi	t3,a3,1240 # 800054d8 <buf_out+0x408>
    36b0:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    36b4:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    36b8:	0106c833          	xor	a6,a3,a6
    36bc:	02c80833          	mul	a6,a6,a2
    for (uint32_t i = 0; i < count; ++i)
    36c0:	feee18e3          	bne	t3,a4,36b0 <main+0x844>
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    36c4:	000055b7          	lui	a1,0x5
    36c8:	00800713          	li	a4,8
    36cc:	00300613          	li	a2,3
    36d0:	ea058593          	addi	a1,a1,-352 # 4ea0 <__fini_array_end+0x98>
    36d4:	08100693          	li	a3,129
    36d8:	fff50537          	lui	a0,0xfff50
    36dc:	664010ef          	jal	4d40 <neorv32_uart_printf>
    uint32_t state = UINT32_C(0x73000000) + id;
    36e0:	730007b7          	lui	a5,0x73000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    36e4:	001965b7          	lui	a1,0x196
    36e8:	3c6ef637          	lui	a2,0x3c6ef
    36ec:	410b0d13          	addi	s10,s6,1040
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    36f0:	000b0713          	mv	a4,s6
    uint32_t state = UINT32_C(0x73000000) + id;
    36f4:	00478793          	addi	a5,a5,4 # 73000004 <__neorv32_ram_size+0x72ff0004>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    36f8:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    36fc:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    3700:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    3704:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3708:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    370c:	0187d693          	srli	a3,a5,0x18
    3710:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    3714:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    3718:	feed14e3          	bne	s10,a4,3700 <main+0x894>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    371c:	001966b7          	lui	a3,0x196
    3720:	3c6ef637          	lui	a2,0x3c6ef
    3724:	60d68693          	addi	a3,a3,1549 # 19660d <__neorv32_ram_size+0x18660d>
    3728:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    372c:	410c8593          	addi	a1,s9,1040
    3730:	02d787b3          	mul	a5,a5,a3
    for (uint32_t i = 0; i < count; ++i)
    3734:	001c8c93          	addi	s9,s9,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3738:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    373c:	0187d713          	srli	a4,a5,0x18
    3740:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
    3744:	feec8fa3          	sb	a4,-1(s9)
    for (uint32_t i = 0; i < count; ++i)
    3748:	ff9594e3          	bne	a1,s9,3730 <main+0x8c4>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    374c:	02d78733          	mul	a4,a5,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3750:	400005b7          	lui	a1,0x40000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3754:	00c70733          	add	a4,a4,a2
    3758:	02d707b3          	mul	a5,a4,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    375c:	01475713          	srli	a4,a4,0x14
    3760:	80070713          	addi	a4,a4,-2048
    3764:	00e9a023          	sw	a4,0(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3768:	00c78733          	add	a4,a5,a2
    376c:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3770:	00271713          	slli	a4,a4,0x2
    3774:	00275713          	srli	a4,a4,0x2
    3778:	00b76733          	or	a4,a4,a1
    377c:	00e92023          	sw	a4,0(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3780:	00c787b3          	add	a5,a5,a2
    3784:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3788:	0187d793          	srli	a5,a5,0x18
    378c:	0077f793          	andi	a5,a5,7
    3790:	00578793          	addi	a5,a5,5
    3794:	00fda023          	sw	a5,0(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3798:	00c707b3          	add	a5,a4,a2
    379c:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    37a0:	0147d793          	srli	a5,a5,0x14
    37a4:	80078793          	addi	a5,a5,-2048
    37a8:	00f9a223          	sw	a5,4(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    37ac:	00c70733          	add	a4,a4,a2
    37b0:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    37b4:	00271713          	slli	a4,a4,0x2
    37b8:	00275713          	srli	a4,a4,0x2
    37bc:	00b76733          	or	a4,a4,a1
    37c0:	00e92223          	sw	a4,4(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    37c4:	00c787b3          	add	a5,a5,a2
    37c8:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    37cc:	0187d793          	srli	a5,a5,0x18
    37d0:	0077f793          	andi	a5,a5,7
    37d4:	00578793          	addi	a5,a5,5
    37d8:	00fda223          	sw	a5,4(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    37dc:	00c707b3          	add	a5,a4,a2
    37e0:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    37e4:	0147d793          	srli	a5,a5,0x14
    37e8:	80078793          	addi	a5,a5,-2048
    37ec:	00f9a423          	sw	a5,8(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    37f0:	00c70733          	add	a4,a4,a2
    37f4:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    37f8:	00271713          	slli	a4,a4,0x2
    37fc:	00275713          	srli	a4,a4,0x2
    3800:	00b76733          	or	a4,a4,a1
    3804:	00e92423          	sw	a4,8(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3808:	00c787b3          	add	a5,a5,a2
    380c:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3810:	0187d793          	srli	a5,a5,0x18
    3814:	0077f793          	andi	a5,a5,7
    3818:	00578793          	addi	a5,a5,5
    381c:	00fda423          	sw	a5,8(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3820:	00c707b3          	add	a5,a4,a2
    3824:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3828:	0147d793          	srli	a5,a5,0x14
    382c:	80078793          	addi	a5,a5,-2048
    3830:	00f9a623          	sw	a5,12(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3834:	00c70733          	add	a4,a4,a2
    3838:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    383c:	00271713          	slli	a4,a4,0x2
    3840:	00275713          	srli	a4,a4,0x2
    3844:	00b76733          	or	a4,a4,a1
    3848:	00e92623          	sw	a4,12(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    384c:	00c787b3          	add	a5,a5,a2
    3850:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3854:	0187d793          	srli	a5,a5,0x18
    3858:	0077f793          	andi	a5,a5,7
    385c:	00578793          	addi	a5,a5,5
    3860:	00fda623          	sw	a5,12(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3864:	00c707b3          	add	a5,a4,a2
    3868:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    386c:	0147d793          	srli	a5,a5,0x14
    3870:	80078793          	addi	a5,a5,-2048
    3874:	00f9a823          	sw	a5,16(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3878:	00c70733          	add	a4,a4,a2
    387c:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3880:	00271713          	slli	a4,a4,0x2
    3884:	00275713          	srli	a4,a4,0x2
    3888:	00b76733          	or	a4,a4,a1
    388c:	00e92823          	sw	a4,16(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3890:	00c787b3          	add	a5,a5,a2
    3894:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3898:	0187d793          	srli	a5,a5,0x18
    389c:	0077f793          	andi	a5,a5,7
    38a0:	00578793          	addi	a5,a5,5
    38a4:	00fda823          	sw	a5,16(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    38a8:	00c707b3          	add	a5,a4,a2
    38ac:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    38b0:	0147d793          	srli	a5,a5,0x14
    38b4:	80078793          	addi	a5,a5,-2048
    38b8:	00f9aa23          	sw	a5,20(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    38bc:	00c70733          	add	a4,a4,a2
    38c0:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    38c4:	00271713          	slli	a4,a4,0x2
    38c8:	00275713          	srli	a4,a4,0x2
    38cc:	00b76733          	or	a4,a4,a1
    38d0:	00e92a23          	sw	a4,20(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    38d4:	00c787b3          	add	a5,a5,a2
    38d8:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    38dc:	0187d793          	srli	a5,a5,0x18
    38e0:	0077f793          	andi	a5,a5,7
    38e4:	00578793          	addi	a5,a5,5
    38e8:	00fdaa23          	sw	a5,20(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    38ec:	00c707b3          	add	a5,a4,a2
    38f0:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    38f4:	0147d793          	srli	a5,a5,0x14
    38f8:	80078793          	addi	a5,a5,-2048
    38fc:	00f9ac23          	sw	a5,24(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3900:	00c70733          	add	a4,a4,a2
    3904:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3908:	00271713          	slli	a4,a4,0x2
    390c:	00275713          	srli	a4,a4,0x2
    3910:	00b76733          	or	a4,a4,a1
    3914:	00e92c23          	sw	a4,24(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3918:	00c787b3          	add	a5,a5,a2
    391c:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3920:	0187d793          	srli	a5,a5,0x18
    3924:	0077f793          	andi	a5,a5,7
    3928:	00578793          	addi	a5,a5,5
    392c:	00fdac23          	sw	a5,24(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3930:	00c707b3          	add	a5,a4,a2
    3934:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3938:	0147d793          	srli	a5,a5,0x14
    393c:	80078793          	addi	a5,a5,-2048
    3940:	00f9ae23          	sw	a5,28(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3944:	00c70733          	add	a4,a4,a2
    3948:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    394c:	00271713          	slli	a4,a4,0x2
    3950:	00275713          	srli	a4,a4,0x2
    3954:	00b76733          	or	a4,a4,a1
    3958:	00e92e23          	sw	a4,28(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    395c:	00c787b3          	add	a5,a5,a2
    3960:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3964:	0187d793          	srli	a5,a5,0x18
    3968:	0077f793          	andi	a5,a5,7
    396c:	00578793          	addi	a5,a5,5
    3970:	00fdae23          	sw	a5,28(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3974:	00c707b3          	add	a5,a4,a2
    3978:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    397c:	0147d793          	srli	a5,a5,0x14
    3980:	80078793          	addi	a5,a5,-2048
    3984:	02f9a023          	sw	a5,32(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3988:	00c70733          	add	a4,a4,a2
    398c:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3990:	00271713          	slli	a4,a4,0x2
    3994:	00275713          	srli	a4,a4,0x2
    3998:	00b76733          	or	a4,a4,a1
    399c:	02e92023          	sw	a4,32(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    39a0:	00c787b3          	add	a5,a5,a2
    39a4:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    39a8:	0187d793          	srli	a5,a5,0x18
    39ac:	0077f793          	andi	a5,a5,7
    39b0:	00578793          	addi	a5,a5,5
    39b4:	02fda023          	sw	a5,32(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    39b8:	00c707b3          	add	a5,a4,a2
    39bc:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    39c0:	0147d793          	srli	a5,a5,0x14
    39c4:	80078793          	addi	a5,a5,-2048
    39c8:	02f9a223          	sw	a5,36(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    39cc:	00c70733          	add	a4,a4,a2
    39d0:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    39d4:	00271713          	slli	a4,a4,0x2
    39d8:	00275713          	srli	a4,a4,0x2
    39dc:	00b76733          	or	a4,a4,a1
    39e0:	02e92223          	sw	a4,36(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    39e4:	00c787b3          	add	a5,a5,a2
    39e8:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    39ec:	0187d793          	srli	a5,a5,0x18
    39f0:	0077f793          	andi	a5,a5,7
    39f4:	00578793          	addi	a5,a5,5
    39f8:	02fda223          	sw	a5,36(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    39fc:	00c707b3          	add	a5,a4,a2
    3a00:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3a04:	0147d793          	srli	a5,a5,0x14
    3a08:	80078793          	addi	a5,a5,-2048
    3a0c:	02f9a423          	sw	a5,40(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3a10:	00c70733          	add	a4,a4,a2
    3a14:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3a18:	00271713          	slli	a4,a4,0x2
    3a1c:	00275713          	srli	a4,a4,0x2
    3a20:	00b76733          	or	a4,a4,a1
    3a24:	02e92423          	sw	a4,40(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3a28:	00c787b3          	add	a5,a5,a2
    3a2c:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3a30:	0187d793          	srli	a5,a5,0x18
    3a34:	0077f793          	andi	a5,a5,7
    3a38:	00578793          	addi	a5,a5,5
    3a3c:	02fda423          	sw	a5,40(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3a40:	00c707b3          	add	a5,a4,a2
    3a44:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3a48:	0147d793          	srli	a5,a5,0x14
    3a4c:	80078793          	addi	a5,a5,-2048
    3a50:	02f9a623          	sw	a5,44(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3a54:	00c70733          	add	a4,a4,a2
    3a58:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3a5c:	00271713          	slli	a4,a4,0x2
    3a60:	00275713          	srli	a4,a4,0x2
    3a64:	00b76733          	or	a4,a4,a1
    3a68:	02e92623          	sw	a4,44(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3a6c:	00c787b3          	add	a5,a5,a2
    3a70:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3a74:	0187d793          	srli	a5,a5,0x18
    3a78:	0077f793          	andi	a5,a5,7
    3a7c:	00578793          	addi	a5,a5,5
    3a80:	02fda623          	sw	a5,44(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3a84:	00c707b3          	add	a5,a4,a2
    3a88:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3a8c:	0147d793          	srli	a5,a5,0x14
    3a90:	80078793          	addi	a5,a5,-2048
    3a94:	02f9a823          	sw	a5,48(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3a98:	00c70733          	add	a4,a4,a2
    3a9c:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3aa0:	00271713          	slli	a4,a4,0x2
    3aa4:	00275713          	srli	a4,a4,0x2
    3aa8:	00b76733          	or	a4,a4,a1
    3aac:	02e92823          	sw	a4,48(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3ab0:	00c787b3          	add	a5,a5,a2
    3ab4:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3ab8:	0187d793          	srli	a5,a5,0x18
    3abc:	0077f793          	andi	a5,a5,7
    3ac0:	00578793          	addi	a5,a5,5
    3ac4:	02fda823          	sw	a5,48(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3ac8:	00c707b3          	add	a5,a4,a2
    3acc:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3ad0:	0147d793          	srli	a5,a5,0x14
    3ad4:	80078793          	addi	a5,a5,-2048
    3ad8:	02f9aa23          	sw	a5,52(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3adc:	00c70733          	add	a4,a4,a2
    3ae0:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3ae4:	00271713          	slli	a4,a4,0x2
    3ae8:	00275713          	srli	a4,a4,0x2
    3aec:	00b76733          	or	a4,a4,a1
    3af0:	02e92a23          	sw	a4,52(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3af4:	00c787b3          	add	a5,a5,a2
    3af8:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3afc:	0187d793          	srli	a5,a5,0x18
    3b00:	0077f793          	andi	a5,a5,7
    3b04:	00578793          	addi	a5,a5,5
    3b08:	02fdaa23          	sw	a5,52(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3b0c:	00c707b3          	add	a5,a4,a2
    3b10:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3b14:	0147d793          	srli	a5,a5,0x14
    3b18:	80078793          	addi	a5,a5,-2048
    3b1c:	02f9ac23          	sw	a5,56(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3b20:	00c70733          	add	a4,a4,a2
    3b24:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3b28:	00271713          	slli	a4,a4,0x2
    3b2c:	00275713          	srli	a4,a4,0x2
    3b30:	00b76733          	or	a4,a4,a1
    3b34:	02e92c23          	sw	a4,56(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3b38:	00c787b3          	add	a5,a5,a2
    3b3c:	02d78733          	mul	a4,a5,a3
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3b40:	0187d793          	srli	a5,a5,0x18
    3b44:	0077f793          	andi	a5,a5,7
    3b48:	00578793          	addi	a5,a5,5
    3b4c:	02fdac23          	sw	a5,56(s11)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3b50:	00c707b3          	add	a5,a4,a2
    3b54:	02d78733          	mul	a4,a5,a3
        q_bias[c] = (int32_t)(lcg_u32(state) >> 20) - 2048;
    3b58:	0147d793          	srli	a5,a5,0x14
    3b5c:	80078793          	addi	a5,a5,-2048
    3b60:	02f9ae23          	sw	a5,60(s3)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3b64:	00c70733          	add	a4,a4,a2
    3b68:	02d707b3          	mul	a5,a4,a3
        q_mult[c] = INT32_C(0x40000000) | (int32_t)(lcg_u32(state) & UINT32_C(0x3fffffff));
    3b6c:	00271713          	slli	a4,a4,0x2
    3b70:	00275713          	srli	a4,a4,0x2
    3b74:	00b76733          	or	a4,a4,a1
    3b78:	02e92e23          	sw	a4,60(s2)
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3b7c:	00c787b3          	add	a5,a5,a2
        q_shift[c] = 5U + ((lcg_u32(state) >> 24) & 7U);
    3b80:	0187d793          	srli	a5,a5,0x18
    3b84:	0077f793          	andi	a5,a5,7
    3b88:	00578793          	addi	a5,a5,5
    3b8c:	02fdae23          	sw	a5,60(s11)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3b90:	b0002df3          	csrr	s11,mcycle
    preact_relu_i8(buf_a, buf_out, len, ch);
    3b94:	f24fe0ef          	jal	22b8 <preact_relu_i8.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3b98:	b00027f3          	csrr	a5,mcycle
    uint32_t hash = UINT32_C(2166136261);
    3b9c:	811cacb7          	lui	s9,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3ba0:	01000637          	lui	a2,0x1000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3ba4:	00048713          	mv	a4,s1
    uint32_t hash = UINT32_C(2166136261);
    3ba8:	dc5c8c93          	addi	s9,s9,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3bac:	19360613          	addi	a2,a2,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3bb0:	00074683          	lbu	a3,0(a4)
    for (uint32_t i = 0; i < count; ++i)
    3bb4:	00170713          	addi	a4,a4,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3bb8:	0196ccb3          	xor	s9,a3,s9
    3bbc:	02cc8cb3          	mul	s9,s9,a2
    for (uint32_t i = 0; i < count; ++i)
    3bc0:	feec18e3          	bne	s8,a4,3bb0 <main+0xd44>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3bc4:	00f12c23          	sw	a5,24(sp)
    3bc8:	b0002373          	csrr	t1,mcycle
    residual_add_i8(buf_a, buf_b, buf_out, len * ch, ma, mb);
    3bcc:	41000513          	li	a0,1040
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3bd0:	00612a23          	sw	t1,20(sp)
    residual_add_i8(buf_a, buf_b, buf_out, len * ch, ma, mb);
    3bd4:	decfc0ef          	jal	1c0 <residual_add_i8.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3bd8:	b00028f3          	csrr	a7,mcycle
    LOG("AFIB_VEC,relu,%u,%u,%u,%u,%u\n", id, len, ch, t1 - t0, h_relu);
    3bdc:	01812783          	lw	a5,24(sp)
    3be0:	000c8813          	mv	a6,s9
    3be4:	04100693          	li	a3,65
    3be8:	41b787b3          	sub	a5,a5,s11
    3bec:	e80a0593          	addi	a1,s4,-384
    3bf0:	01000713          	li	a4,16
    3bf4:	00400613          	li	a2,4
    3bf8:	fff50537          	lui	a0,0xfff50
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3bfc:	01112823          	sw	a7,16(sp)
    LOG("AFIB_VEC,relu,%u,%u,%u,%u,%u\n", id, len, ch, t1 - t0, h_relu);
    3c00:	140010ef          	jal	4d40 <neorv32_uart_printf>
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3c04:	01012883          	lw	a7,16(sp)
    3c08:	01412303          	lw	t1,20(sp)
    uint32_t hash = UINT32_C(2166136261);
    3c0c:	811ca837          	lui	a6,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3c10:	010006b7          	lui	a3,0x1000
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3c14:	406887b3          	sub	a5,a7,t1
    uint32_t hash = UINT32_C(2166136261);
    3c18:	dc580813          	addi	a6,a6,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3c1c:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3c20:	000bc703          	lbu	a4,0(s7)
    for (uint32_t i = 0; i < count; ++i)
    3c24:	001b8b93          	addi	s7,s7,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3c28:	01074833          	xor	a6,a4,a6
    3c2c:	02d80833          	mul	a6,a6,a3
    for (uint32_t i = 0; i < count; ++i)
    3c30:	ff7c18e3          	bne	s8,s7,3c20 <main+0xdb4>
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3c34:	00005737          	lui	a4,0x5
    3c38:	ea070593          	addi	a1,a4,-352 # 4ea0 <__fini_array_end+0x98>
    3c3c:	00400613          	li	a2,4
    3c40:	01000713          	li	a4,16
    3c44:	04100693          	li	a3,65
    3c48:	fff50537          	lui	a0,0xfff50
    3c4c:	0f4010ef          	jal	4d40 <neorv32_uart_printf>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3c50:	001965b7          	lui	a1,0x196
    3c54:	3c6ef637          	lui	a2,0x3c6ef
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3c58:	000b0713          	mv	a4,s6
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3c5c:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    3c60:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    LOG("AFIB_VEC,add,%u,%u,%u,%u,%u\n", id, len, ch, t3 - t2, fnv1a(buf_out, len * ch));
    3c64:	740007b7          	lui	a5,0x74000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3c68:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    3c6c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3c70:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    3c74:	0187d693          	srli	a3,a5,0x18
    3c78:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    3c7c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    3c80:	fee414e3          	bne	s0,a4,3c68 <main+0xdfc>
    3c84:	407a8513          	addi	a0,s5,1031
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3c88:	001965b7          	lui	a1,0x196
    3c8c:	3c6ef637          	lui	a2,0x3c6ef
    3c90:	7ff50513          	addi	a0,a0,2047 # fff507ff <__crt0_stack_top+0x7ff407ff>
    3c94:	60d58593          	addi	a1,a1,1549 # 19660d <__neorv32_ram_size+0x18660d>
    3c98:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    for (uint32_t i = 0; i < count; ++i)
    3c9c:	000a8713          	mv	a4,s5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3ca0:	02b787b3          	mul	a5,a5,a1
    for (uint32_t i = 0; i < count; ++i)
    3ca4:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3ca8:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    3cac:	0187d693          	srli	a3,a5,0x18
    3cb0:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
    3cb4:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
    3cb8:	fee514e3          	bne	a0,a4,3ca0 <main+0xe34>
    fill_qparams(classes, &state);
    3cbc:	02c10513          	addi	a0,sp,44
    3cc0:	02f12623          	sw	a5,44(sp)
    3cc4:	d89fd0ef          	jal	1a4c <fill_qparams.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3cc8:	b0002473          	csrr	s0,mcycle
    dense_i8(buf_a, weights, buf_out, flat_len, classes);
    3ccc:	880fe0ef          	jal	1d4c <dense_i8.constprop.1>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3cd0:	b00027f3          	csrr	a5,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3cd4:	80005737          	lui	a4,0x80005
    3cd8:	0d074883          	lbu	a7,208(a4) # 800050d0 <buf_out>
    3cdc:	811ca737          	lui	a4,0x811ca
    3ce0:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    3ce4:	01000337          	lui	t1,0x1000
    3ce8:	19330313          	addi	t1,t1,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3cec:	00e8c8b3          	xor	a7,a7,a4
    3cf0:	026888b3          	mul	a7,a7,t1
    3cf4:	0014c503          	lbu	a0,1(s1)
    3cf8:	0024c803          	lbu	a6,2(s1)
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
    3cfc:	408787b3          	sub	a5,a5,s0
    3d00:	00005437          	lui	s0,0x5
    3d04:	40200693          	li	a3,1026
    3d08:	00000613          	li	a2,0
    3d0c:	ec040593          	addi	a1,s0,-320 # 4ec0 <__fini_array_end+0xb8>
    3d10:	00300713          	li	a4,3
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3d14:	00a8c8b3          	xor	a7,a7,a0
    3d18:	026888b3          	mul	a7,a7,t1
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
    3d1c:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3d20:	01184833          	xor	a6,a6,a7
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
    3d24:	02680833          	mul	a6,a6,t1
    3d28:	018010ef          	jal	4d40 <neorv32_uart_printf>
    for (uint32_t i = 0; i < count; ++i)
    3d2c:	740007b7          	lui	a5,0x74000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3d30:	00196637          	lui	a2,0x196
    3d34:	3c6ef6b7          	lui	a3,0x3c6ef
    3d38:	00178793          	addi	a5,a5,1 # 74000001 <__neorv32_ram_size+0x73ff0001>
    3d3c:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    3d40:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    3d44:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    3d48:	001b0b13          	addi	s6,s6,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3d4c:	00d787b3          	add	a5,a5,a3
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    3d50:	0187d713          	srli	a4,a5,0x18
    3d54:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
    3d58:	feeb0fa3          	sb	a4,-1(s6)
    for (uint32_t i = 0; i < count; ++i)
    3d5c:	ff6d14e3          	bne	s10,s6,3d44 <main+0xed8>
    3d60:	431a8593          	addi	a1,s5,1073
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3d64:	00196637          	lui	a2,0x196
    3d68:	3c6ef6b7          	lui	a3,0x3c6ef
    3d6c:	7ff58593          	addi	a1,a1,2047
    3d70:	60d60613          	addi	a2,a2,1549 # 19660d <__neorv32_ram_size+0x18660d>
    3d74:	35f68693          	addi	a3,a3,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
    3d78:	02c787b3          	mul	a5,a5,a2
    for (uint32_t i = 0; i < count; ++i)
    3d7c:	001a8a93          	addi	s5,s5,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
    3d80:	00d787b3          	add	a5,a5,a3
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
    3d84:	0187d713          	srli	a4,a5,0x18
    3d88:	f8070713          	addi	a4,a4,-128
        dst[i] = lcg_i8(state);
    3d8c:	feea8fa3          	sb	a4,-1(s5)
    for (uint32_t i = 0; i < count; ++i)
    3d90:	ff5594e3          	bne	a1,s5,3d78 <main+0xf0c>
    fill_qparams(classes, &state);
    3d94:	02c10513          	addi	a0,sp,44
    3d98:	02f12623          	sw	a5,44(sp)
    3d9c:	cb1fd0ef          	jal	1a4c <fill_qparams.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3da0:	b00029f3          	csrr	s3,mcycle
    dense_i8(buf_a, weights, buf_out, flat_len, classes);
    3da4:	be4fe0ef          	jal	2188 <dense_i8.constprop.0>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
    3da8:	b00027f3          	csrr	a5,mcycle
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3dac:	80005737          	lui	a4,0x80005
    3db0:	0d074883          	lbu	a7,208(a4) # 800050d0 <buf_out>
    3db4:	811ca737          	lui	a4,0x811ca
    3db8:	dc570713          	addi	a4,a4,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
    3dbc:	01000337          	lui	t1,0x1000
    3dc0:	19330313          	addi	t1,t1,403 # 1000193 <__neorv32_ram_size+0xff0193>
    3dc4:	00e8c8b3          	xor	a7,a7,a4
    3dc8:	026888b3          	mul	a7,a7,t1
    3dcc:	0014ce03          	lbu	t3,1(s1)
    3dd0:	0024c803          	lbu	a6,2(s1)
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
    3dd4:	413787b3          	sub	a5,a5,s3
    3dd8:	ec040593          	addi	a1,s0,-320
    3ddc:	00300713          	li	a4,3
    3de0:	41000693          	li	a3,1040
    3de4:	00100613          	li	a2,1
    3de8:	fff50537          	lui	a0,0xfff50
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
    3dec:	01c8c8b3          	xor	a7,a7,t3
    3df0:	026888b3          	mul	a7,a7,t1
    3df4:	01184833          	xor	a6,a6,a7
    LOG("AFIB_DENSE,%u,%u,%u,%u,%u\n", id, flat_len, classes, t1 - t0, fnv1a(buf_out, classes));
    3df8:	02680833          	mul	a6,a6,t1
    3dfc:	745000ef          	jal	4d40 <neorv32_uart_printf>
    bench_conv(12, 129, 16, 16, 1, -128);
#else
#error "Unsupported AFIB_GROUP"
#endif

    LOG("AFIB_DONE,%u\n", (uint32_t)AFIB_GROUP);
    3e00:	000055b7          	lui	a1,0x5
    3e04:	edc58593          	addi	a1,a1,-292 # 4edc <__fini_array_end+0xd4>
    3e08:	00000613          	li	a2,0
    3e0c:	fff50537          	lui	a0,0xfff50
    3e10:	731000ef          	jal	4d40 <neorv32_uart_printf>
#if !defined(AFIB_HOST_CHECK) && defined(UART0_SIM_MODE)
    neorv32_gpio_port_set(UINT32_C(0x80000000));
    3e14:	80000537          	lui	a0,0x80000
    3e18:	0f0000ef          	jal	3f08 <neorv32_gpio_port_set>
#endif
    return 0;
}
    3e1c:	06c12083          	lw	ra,108(sp)
    3e20:	06812403          	lw	s0,104(sp)
    3e24:	06412483          	lw	s1,100(sp)
    3e28:	06012903          	lw	s2,96(sp)
    3e2c:	05c12983          	lw	s3,92(sp)
    3e30:	05812a03          	lw	s4,88(sp)
    3e34:	05412a83          	lw	s5,84(sp)
    3e38:	05012b03          	lw	s6,80(sp)
    3e3c:	04c12b83          	lw	s7,76(sp)
    3e40:	04812c03          	lw	s8,72(sp)
    3e44:	04412c83          	lw	s9,68(sp)
    3e48:	04012d03          	lw	s10,64(sp)
    3e4c:	03c12d83          	lw	s11,60(sp)
    3e50:	00000513          	li	a0,0
    3e54:	07010113          	addi	sp,sp,112
    3e58:	00008067          	ret

00003e5c <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    3e5c:	000057b7          	lui	a5,0x5
    3e60:	eec78793          	addi	a5,a5,-276 # 4eec <__fini_array_end+0xe4>
    3e64:	0047a683          	lw	a3,4(a5)
    3e68:	0087a703          	lw	a4,8(a5)
    3e6c:	0007a803          	lw	a6,0(a5)
    3e70:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
    3e74:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    3e78:	00d12823          	sw	a3,16(sp)
    3e7c:	00e12a23          	sw	a4,20(sp)
    3e80:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
    3e84:	00012e23          	sw	zero,28(sp)
    3e88:	02012023          	sw	zero,32(sp)
    3e8c:	02012223          	sw	zero,36(sp)
    3e90:	02012423          	sw	zero,40(sp)
    3e94:	02012623          	sw	zero,44(sp)
    3e98:	02012823          	sw	zero,48(sp)
    3e9c:	02012a23          	sw	zero,52(sp)
    3ea0:	02012c23          	sw	zero,56(sp)
    3ea4:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
    3ea8:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
    3eac:	ffe60693          	addi	a3,a2,-2
    3eb0:	00e00793          	li	a5,14
    3eb4:	03f10713          	addi	a4,sp,63
    3eb8:	04d7e263          	bltu	a5,a3,3efc <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
    3ebc:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
    3ec0:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
    3ec4:	00058693          	mv	a3,a1
    num /= base;
    3ec8:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
    3ecc:	00f107b3          	add	a5,sp,a5
    3ed0:	00c7c783          	lbu	a5,12(a5)
    3ed4:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
    3ed8:	fec6f2e3          	bgeu	a3,a2,3ebc <neorv32_aux_itoa+0x60>
    3edc:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
    3ee0:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
    3ee4:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
    3ee8:	00070663          	beqz	a4,3ef4 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
    3eec:	00e50023          	sb	a4,0(a0) # 80000000 <q_shift>
      buffer++;
    3ef0:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
    3ef4:	04010713          	addi	a4,sp,64
    3ef8:	fef714e3          	bne	a4,a5,3ee0 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
    3efc:	00050023          	sb	zero,0(a0)
}
    3f00:	04010113          	addi	sp,sp,64
    3f04:	00008067          	ret

00003f08 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
    3f08:	fffc07b7          	lui	a5,0xfffc0
    3f0c:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffb0004>
}
    3f10:	00008067          	ret

00003f14 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
    3f14:	34011073          	csrw	mscratch,sp
    3f18:	f8010113          	addi	sp,sp,-128
    3f1c:	00112223          	sw	ra,4(sp)
    3f20:	340110f3          	csrrw	ra,mscratch,sp
    3f24:	00112423          	sw	ra,8(sp)
    3f28:	00312623          	sw	gp,12(sp)
    3f2c:	00412823          	sw	tp,16(sp)
    3f30:	00512a23          	sw	t0,20(sp)
    3f34:	00612c23          	sw	t1,24(sp)
    3f38:	00712e23          	sw	t2,28(sp)
    3f3c:	02812023          	sw	s0,32(sp)
    3f40:	02912223          	sw	s1,36(sp)
    3f44:	02a12423          	sw	a0,40(sp)
    3f48:	02b12623          	sw	a1,44(sp)
    3f4c:	02c12823          	sw	a2,48(sp)
    3f50:	02d12a23          	sw	a3,52(sp)
    3f54:	02e12c23          	sw	a4,56(sp)
    3f58:	02f12e23          	sw	a5,60(sp)
    3f5c:	05012023          	sw	a6,64(sp)
    3f60:	05112223          	sw	a7,68(sp)
    3f64:	05212423          	sw	s2,72(sp)
    3f68:	05312623          	sw	s3,76(sp)
    3f6c:	05412823          	sw	s4,80(sp)
    3f70:	05512a23          	sw	s5,84(sp)
    3f74:	05612c23          	sw	s6,88(sp)
    3f78:	05712e23          	sw	s7,92(sp)
    3f7c:	07812023          	sw	s8,96(sp)
    3f80:	07912223          	sw	s9,100(sp)
    3f84:	07a12423          	sw	s10,104(sp)
    3f88:	07b12623          	sw	s11,108(sp)
    3f8c:	07c12823          	sw	t3,112(sp)
    3f90:	07d12a23          	sw	t4,116(sp)
    3f94:	07e12c23          	sw	t5,120(sp)
    3f98:	07f12e23          	sw	t6,124(sp)
    3f9c:	34202573          	csrr	a0,mcause
    3fa0:	01855593          	srli	a1,a0,0x18
    3fa4:	01f57613          	andi	a2,a0,31
    3fa8:	00261613          	slli	a2,a2,0x2
    3fac:	00b60633          	add	a2,a2,a1
    3fb0:	80004517          	auipc	a0,0x80004
    3fb4:	12c50513          	addi	a0,a0,300 # 800080dc <__neorv32_rte_vector_lut>
    3fb8:	00a60633          	add	a2,a2,a0
    3fbc:	00062603          	lw	a2,0(a2)
    3fc0:	000600e7          	jalr	a2
    3fc4:	34202573          	csrr	a0,mcause
    3fc8:	00054c63          	bltz	a0,3fe0 <__neorv32_rte_core+0xcc>
    3fcc:	00100593          	li	a1,1
    3fd0:	00b50863          	beq	a0,a1,3fe0 <__neorv32_rte_core+0xcc>
    3fd4:	341025f3          	csrr	a1,mepc
    3fd8:	00458513          	addi	a0,a1,4
    3fdc:	34151073          	csrw	mepc,a0
    3fe0:	00412083          	lw	ra,4(sp)
    3fe4:	00c12183          	lw	gp,12(sp)
    3fe8:	01012203          	lw	tp,16(sp)
    3fec:	01412283          	lw	t0,20(sp)
    3ff0:	01812303          	lw	t1,24(sp)
    3ff4:	01c12383          	lw	t2,28(sp)
    3ff8:	02012403          	lw	s0,32(sp)
    3ffc:	02412483          	lw	s1,36(sp)
    4000:	02812503          	lw	a0,40(sp)
    4004:	02c12583          	lw	a1,44(sp)
    4008:	03012603          	lw	a2,48(sp)
    400c:	03412683          	lw	a3,52(sp)
    4010:	03812703          	lw	a4,56(sp)
    4014:	03c12783          	lw	a5,60(sp)
    4018:	04012803          	lw	a6,64(sp)
    401c:	04412883          	lw	a7,68(sp)
    4020:	04812903          	lw	s2,72(sp)
    4024:	04c12983          	lw	s3,76(sp)
    4028:	05012a03          	lw	s4,80(sp)
    402c:	05412a83          	lw	s5,84(sp)
    4030:	05812b03          	lw	s6,88(sp)
    4034:	05c12b83          	lw	s7,92(sp)
    4038:	06012c03          	lw	s8,96(sp)
    403c:	06412c83          	lw	s9,100(sp)
    4040:	06812d03          	lw	s10,104(sp)
    4044:	06c12d83          	lw	s11,108(sp)
    4048:	07012e03          	lw	t3,112(sp)
    404c:	07412e83          	lw	t4,116(sp)
    4050:	07812f03          	lw	t5,120(sp)
    4054:	07c12f83          	lw	t6,124(sp)
    4058:	00812103          	lw	sp,8(sp)
    405c:	30200073          	mret

00004060 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
    4060:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4064:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
    4068:	02112e23          	sw	ra,60(sp)
    406c:	02812c23          	sw	s0,56(sp)
    4070:	02912a23          	sw	s1,52(sp)
    4074:	03212823          	sw	s2,48(sp)
    4078:	03312623          	sw	s3,44(sp)
    407c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4080:	7f0000ef          	jal	4870 <neorv32_uart_available>
    4084:	0c051463          	bnez	a0,414c <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    4088:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    408c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4090:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
    4094:	08078e63          	beqz	a5,4130 <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4098:	7d8000ef          	jal	4870 <neorv32_uart_available>
    409c:	0c051263          	bnez	a0,4160 <__neorv32_rte_panic+0x100>
    40a0:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    40a4:	00b7d713          	srli	a4,a5,0xb
    40a8:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    40ac:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
    40b0:	04070263          	beqz	a4,40f4 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    40b4:	7bc000ef          	jal	4870 <neorv32_uart_available>
    40b8:	0a051e63          	bnez	a0,4174 <__neorv32_rte_panic+0x114>
    40bc:	34202973          	csrr	s2,mcause
  switch (cause) {
    40c0:	00b00793          	li	a5,11
    40c4:	0527fa63          	bgeu	a5,s2,4118 <__neorv32_rte_panic+0xb8>
    40c8:	800007b7          	lui	a5,0x80000
    40cc:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
    40d0:	00f907b3          	add	a5,s2,a5
    40d4:	01c00713          	li	a4,28
    40d8:	0af76863          	bltu	a4,a5,4188 <__neorv32_rte_panic+0x128>
    40dc:	00005737          	lui	a4,0x5
    40e0:	00279793          	slli	a5,a5,0x2
    40e4:	22470713          	addi	a4,a4,548 # 5224 <__fini_array_end+0x41c>
    40e8:	00e787b3          	add	a5,a5,a4
    40ec:	0007a783          	lw	a5,0(a5)
    40f0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    40f4:	77c000ef          	jal	4870 <neorv32_uart_available>
    40f8:	fc0502e3          	beqz	a0,40bc <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
    40fc:	000055b7          	lui	a1,0x5
    4100:	f3058593          	addi	a1,a1,-208 # 4f30 <__fini_array_end+0x128>
    4104:	fff50537          	lui	a0,0xfff50
    4108:	045000ef          	jal	494c <neorv32_uart_puts>
    410c:	34202973          	csrr	s2,mcause
  switch (cause) {
    4110:	00b00793          	li	a5,11
    4114:	fb27eae3          	bltu	a5,s2,40c8 <__neorv32_rte_panic+0x68>
    4118:	00005737          	lui	a4,0x5
    411c:	29870713          	addi	a4,a4,664 # 5298 <__fini_array_end+0x490>
    4120:	00291793          	slli	a5,s2,0x2
    4124:	00e787b3          	add	a5,a5,a4
    4128:	0007a783          	lw	a5,0(a5)
    412c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4130:	740000ef          	jal	4870 <neorv32_uart_available>
    4134:	f60506e3          	beqz	a0,40a0 <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
    4138:	000055b7          	lui	a1,0x5
    413c:	f2458593          	addi	a1,a1,-220 # 4f24 <__fini_array_end+0x11c>
    4140:	fff50537          	lui	a0,0xfff50
    4144:	009000ef          	jal	494c <neorv32_uart_puts>
    4148:	f59ff06f          	j	40a0 <__neorv32_rte_panic+0x40>
    414c:	000055b7          	lui	a1,0x5
    4150:	f0058593          	addi	a1,a1,-256 # 4f00 <__fini_array_end+0xf8>
    4154:	fff50537          	lui	a0,0xfff50
    4158:	7f4000ef          	jal	494c <neorv32_uart_puts>
    415c:	f2dff06f          	j	4088 <__neorv32_rte_panic+0x28>
    4160:	000055b7          	lui	a1,0x5
    4164:	f1c58593          	addi	a1,a1,-228 # 4f1c <__fini_array_end+0x114>
    4168:	fff50537          	lui	a0,0xfff50
    416c:	7e0000ef          	jal	494c <neorv32_uart_puts>
    4170:	f31ff06f          	j	40a0 <__neorv32_rte_panic+0x40>
    4174:	000055b7          	lui	a1,0x5
    4178:	f2c58593          	addi	a1,a1,-212 # 4f2c <__fini_array_end+0x124>
    417c:	fff50537          	lui	a0,0xfff50
    4180:	7cc000ef          	jal	494c <neorv32_uart_puts>
    4184:	f39ff06f          	j	40bc <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4188:	fff50537          	lui	a0,0xfff50
    418c:	6e4000ef          	jal	4870 <neorv32_uart_available>
    4190:	62051a63          	bnez	a0,47c4 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
    4194:	00005437          	lui	s0,0x5
    4198:	21040413          	addi	s0,s0,528 # 5210 <__fini_array_end+0x408>
    419c:	00042583          	lw	a1,0(s0)
    41a0:	00442603          	lw	a2,4(s0)
    41a4:	00842683          	lw	a3,8(s0)
    41a8:	00c42703          	lw	a4,12(s0)
    41ac:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    41b0:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    41b4:	00b12623          	sw	a1,12(sp)
    41b8:	00c12823          	sw	a2,16(sp)
    41bc:	00d12a23          	sw	a3,20(sp)
    41c0:	00e12c23          	sw	a4,24(sp)
    41c4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    41c8:	6a8000ef          	jal	4870 <neorv32_uart_available>
    41cc:	50051a63          	bnez	a0,46e0 <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    41d0:	00100993          	li	s3,1
    41d4:	0480006f          	j	421c <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    41d8:	fff50537          	lui	a0,0xfff50
    41dc:	00005437          	lui	s0,0x5
    41e0:	690000ef          	jal	4870 <neorv32_uart_available>
    41e4:	21040413          	addi	s0,s0,528 # 5210 <__fini_array_end+0x408>
    41e8:	fe0504e3          	beqz	a0,41d0 <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
    41ec:	000055b7          	lui	a1,0x5
    41f0:	f6458593          	addi	a1,a1,-156 # 4f64 <__fini_array_end+0x15c>
    41f4:	fff50537          	lui	a0,0xfff50
    41f8:	754000ef          	jal	494c <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    41fc:	00100993          	li	s3,1
    4200:	01c0006f          	j	421c <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4204:	fff50537          	lui	a0,0xfff50
    4208:	668000ef          	jal	4870 <neorv32_uart_available>
    420c:	5e051063          	bnez	a0,47ec <__neorv32_rte_panic_halt+0x4a8>
    4210:	00005437          	lui	s0,0x5
    4214:	21040413          	addi	s0,s0,528 # 5210 <__fini_array_end+0x408>
  uint32_t fatal = 0;
    4218:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    421c:	fff50537          	lui	a0,0xfff50
    4220:	650000ef          	jal	4870 <neorv32_uart_available>
    4224:	56051263          	bnez	a0,4788 <__neorv32_rte_panic_halt+0x444>
    4228:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
    422c:	00042583          	lw	a1,0(s0)
    4230:	00442603          	lw	a2,4(s0)
    4234:	00842683          	lw	a3,8(s0)
    4238:	00c42703          	lw	a4,12(s0)
    423c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4240:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    4244:	00b12623          	sw	a1,12(sp)
    4248:	00c12823          	sw	a2,16(sp)
    424c:	00d12a23          	sw	a3,20(sp)
    4250:	00e12c23          	sw	a4,24(sp)
    4254:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4258:	618000ef          	jal	4870 <neorv32_uart_available>
    425c:	4e051063          	bnez	a0,473c <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4260:	fff50537          	lui	a0,0xfff50
    4264:	60c000ef          	jal	4870 <neorv32_uart_available>
    4268:	4c051063          	bnez	a0,4728 <__neorv32_rte_panic_halt+0x3e4>
    426c:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
    4270:	00042583          	lw	a1,0(s0)
    4274:	00442603          	lw	a2,4(s0)
    4278:	00842683          	lw	a3,8(s0)
    427c:	00c42703          	lw	a4,12(s0)
    4280:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4284:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
    4288:	00b12623          	sw	a1,12(sp)
    428c:	00c12823          	sw	a2,16(sp)
    4290:	00d12a23          	sw	a3,20(sp)
    4294:	00e12c23          	sw	a4,24(sp)
    4298:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    429c:	5d4000ef          	jal	4870 <neorv32_uart_available>
    42a0:	02051c63          	bnez	a0,42d8 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
    42a4:	06094c63          	bltz	s2,431c <__neorv32_rte_panic+0x2bc>
  if (fatal) {
    42a8:	08099863          	bnez	s3,4338 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    42ac:	fff50537          	lui	a0,0xfff50
    42b0:	5c0000ef          	jal	4870 <neorv32_uart_available>
    42b4:	0a051263          	bnez	a0,4358 <__neorv32_rte_panic_halt+0x14>
}
    42b8:	03c12083          	lw	ra,60(sp)
    42bc:	03812403          	lw	s0,56(sp)
    42c0:	03412483          	lw	s1,52(sp)
    42c4:	03012903          	lw	s2,48(sp)
    42c8:	02c12983          	lw	s3,44(sp)
    42cc:	02812a03          	lw	s4,40(sp)
    42d0:	04010113          	addi	sp,sp,64
    42d4:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
    42d8:	03000593          	li	a1,48
    42dc:	fff50537          	lui	a0,0xfff50
    42e0:	658000ef          	jal	4938 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    42e4:	07800593          	li	a1,120
    42e8:	fff50537          	lui	a0,0xfff50
    42ec:	64c000ef          	jal	4938 <neorv32_uart_putc>
    42f0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
    42f4:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    42f8:	0084d7b3          	srl	a5,s1,s0
    42fc:	00f7f793          	andi	a5,a5,15
    4300:	00f107b3          	add	a5,sp,a5
    4304:	00c7c583          	lbu	a1,12(a5)
    4308:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    430c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    4310:	628000ef          	jal	4938 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    4314:	ff4412e3          	bne	s0,s4,42f8 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
    4318:	f80958e3          	bgez	s2,42a8 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    431c:	fff50537          	lui	a0,0xfff50
    4320:	550000ef          	jal	4870 <neorv32_uart_available>
    4324:	48051663          	bnez	a0,47b0 <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
    4328:	00100793          	li	a5,1
    432c:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    4330:	3047b073          	csrc	mie,a5
  if (fatal) {
    4334:	f6098ce3          	beqz	s3,42ac <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4338:	fff50537          	lui	a0,0xfff50
    433c:	534000ef          	jal	4870 <neorv32_uart_available>
    4340:	44051e63          	bnez	a0,479c <__neorv32_rte_panic_halt+0x458>

00004344 <__neorv32_rte_panic_halt>:
    asm volatile (
    4344:	10500073          	wfi
    4348:	ffdff06f          	j	4344 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    434c:	fff50537          	lui	a0,0xfff50
    4350:	520000ef          	jal	4870 <neorv32_uart_available>
    4354:	f60502e3          	beqz	a0,42b8 <__neorv32_rte_panic+0x258>
}
    4358:	03812403          	lw	s0,56(sp)
    435c:	03c12083          	lw	ra,60(sp)
    4360:	03412483          	lw	s1,52(sp)
    4364:	03012903          	lw	s2,48(sp)
    4368:	02c12983          	lw	s3,44(sp)
    436c:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
    4370:	000055b7          	lui	a1,0x5
    4374:	1f458593          	addi	a1,a1,500 # 51f4 <__fini_array_end+0x3ec>
    4378:	fff50537          	lui	a0,0xfff50
}
    437c:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
    4380:	5cc0006f          	j	494c <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4384:	fff50537          	lui	a0,0xfff50
    4388:	4e8000ef          	jal	4870 <neorv32_uart_available>
    438c:	44051663          	bnez	a0,47d8 <__neorv32_rte_panic_halt+0x494>
    4390:	00005437          	lui	s0,0x5
    4394:	21040413          	addi	s0,s0,528 # 5210 <__fini_array_end+0x408>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    4398:	00090993          	mv	s3,s2
    439c:	e81ff06f          	j	421c <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    43a0:	fff50537          	lui	a0,0xfff50
    43a4:	4cc000ef          	jal	4870 <neorv32_uart_available>
    43a8:	e60504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    43ac:	000055b7          	lui	a1,0x5
    43b0:	fc858593          	addi	a1,a1,-56 # 4fc8 <__fini_array_end+0x1c0>
    43b4:	fff50537          	lui	a0,0xfff50
    43b8:	594000ef          	jal	494c <neorv32_uart_puts>
    43bc:	e55ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    43c0:	fff50537          	lui	a0,0xfff50
    43c4:	4ac000ef          	jal	4870 <neorv32_uart_available>
    43c8:	e40504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    43cc:	000055b7          	lui	a1,0x5
    43d0:	f9c58593          	addi	a1,a1,-100 # 4f9c <__fini_array_end+0x194>
    43d4:	fff50537          	lui	a0,0xfff50
    43d8:	574000ef          	jal	494c <neorv32_uart_puts>
    43dc:	e35ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    43e0:	fff50537          	lui	a0,0xfff50
    43e4:	48c000ef          	jal	4870 <neorv32_uart_available>
    43e8:	e20504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    43ec:	000055b7          	lui	a1,0x5
    43f0:	fb458593          	addi	a1,a1,-76 # 4fb4 <__fini_array_end+0x1ac>
    43f4:	fff50537          	lui	a0,0xfff50
    43f8:	554000ef          	jal	494c <neorv32_uart_puts>
    43fc:	e15ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4400:	fff50537          	lui	a0,0xfff50
    4404:	46c000ef          	jal	4870 <neorv32_uart_available>
    4408:	e00504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    440c:	000055b7          	lui	a1,0x5
    4410:	f8458593          	addi	a1,a1,-124 # 4f84 <__fini_array_end+0x17c>
    4414:	fff50537          	lui	a0,0xfff50
    4418:	534000ef          	jal	494c <neorv32_uart_puts>
    441c:	df5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4420:	fff50537          	lui	a0,0xfff50
    4424:	44c000ef          	jal	4870 <neorv32_uart_available>
    4428:	de0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    442c:	000055b7          	lui	a1,0x5
    4430:	ff858593          	addi	a1,a1,-8 # 4ff8 <__fini_array_end+0x1f0>
    4434:	fff50537          	lui	a0,0xfff50
    4438:	514000ef          	jal	494c <neorv32_uart_puts>
    443c:	dd5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4440:	fff50537          	lui	a0,0xfff50
    4444:	42c000ef          	jal	4870 <neorv32_uart_available>
    4448:	dc0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    444c:	000055b7          	lui	a1,0x5
    4450:	01858593          	addi	a1,a1,24 # 5018 <__fini_array_end+0x210>
    4454:	fff50537          	lui	a0,0xfff50
    4458:	4f4000ef          	jal	494c <neorv32_uart_puts>
    445c:	db5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4460:	fff50537          	lui	a0,0xfff50
    4464:	40c000ef          	jal	4870 <neorv32_uart_available>
    4468:	da0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    446c:	000055b7          	lui	a1,0x5
    4470:	fe458593          	addi	a1,a1,-28 # 4fe4 <__fini_array_end+0x1dc>
    4474:	fff50537          	lui	a0,0xfff50
    4478:	4d4000ef          	jal	494c <neorv32_uart_puts>
    447c:	d95ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4480:	fff50537          	lui	a0,0xfff50
    4484:	3ec000ef          	jal	4870 <neorv32_uart_available>
    4488:	d80504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    448c:	000055b7          	lui	a1,0x5
    4490:	06458593          	addi	a1,a1,100 # 5064 <__fini_array_end+0x25c>
    4494:	fff50537          	lui	a0,0xfff50
    4498:	4b4000ef          	jal	494c <neorv32_uart_puts>
    449c:	d75ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    44a0:	fff50537          	lui	a0,0xfff50
    44a4:	3cc000ef          	jal	4870 <neorv32_uart_available>
    44a8:	d60504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    44ac:	000055b7          	lui	a1,0x5
    44b0:	05058593          	addi	a1,a1,80 # 5050 <__fini_array_end+0x248>
    44b4:	fff50537          	lui	a0,0xfff50
    44b8:	494000ef          	jal	494c <neorv32_uart_puts>
    44bc:	d55ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    44c0:	fff50537          	lui	a0,0xfff50
    44c4:	3ac000ef          	jal	4870 <neorv32_uart_available>
    44c8:	d40504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    44cc:	000055b7          	lui	a1,0x5
    44d0:	17858593          	addi	a1,a1,376 # 5178 <__fini_array_end+0x370>
    44d4:	fff50537          	lui	a0,0xfff50
    44d8:	474000ef          	jal	494c <neorv32_uart_puts>
    44dc:	d35ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    44e0:	fff50537          	lui	a0,0xfff50
    44e4:	38c000ef          	jal	4870 <neorv32_uart_available>
    44e8:	d20504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    44ec:	000055b7          	lui	a1,0x5
    44f0:	0a058593          	addi	a1,a1,160 # 50a0 <__fini_array_end+0x298>
    44f4:	fff50537          	lui	a0,0xfff50
    44f8:	454000ef          	jal	494c <neorv32_uart_puts>
    44fc:	d15ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4500:	fff50537          	lui	a0,0xfff50
    4504:	36c000ef          	jal	4870 <neorv32_uart_available>
    4508:	d00504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    450c:	000055b7          	lui	a1,0x5
    4510:	16858593          	addi	a1,a1,360 # 5168 <__fini_array_end+0x360>
    4514:	fff50537          	lui	a0,0xfff50
    4518:	434000ef          	jal	494c <neorv32_uart_puts>
    451c:	cf5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4520:	fff50537          	lui	a0,0xfff50
    4524:	34c000ef          	jal	4870 <neorv32_uart_available>
    4528:	ce0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    452c:	000055b7          	lui	a1,0x5
    4530:	09058593          	addi	a1,a1,144 # 5090 <__fini_array_end+0x288>
    4534:	fff50537          	lui	a0,0xfff50
    4538:	414000ef          	jal	494c <neorv32_uart_puts>
    453c:	cd5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4540:	fff50537          	lui	a0,0xfff50
    4544:	32c000ef          	jal	4870 <neorv32_uart_available>
    4548:	cc0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    454c:	000055b7          	lui	a1,0x5
    4550:	07c58593          	addi	a1,a1,124 # 507c <__fini_array_end+0x274>
    4554:	fff50537          	lui	a0,0xfff50
    4558:	3f4000ef          	jal	494c <neorv32_uart_puts>
    455c:	cb5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4560:	fff50537          	lui	a0,0xfff50
    4564:	30c000ef          	jal	4870 <neorv32_uart_available>
    4568:	ca0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    456c:	000055b7          	lui	a1,0x5
    4570:	15458593          	addi	a1,a1,340 # 5154 <__fini_array_end+0x34c>
    4574:	fff50537          	lui	a0,0xfff50
    4578:	3d4000ef          	jal	494c <neorv32_uart_puts>
    457c:	c95ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4580:	fff50537          	lui	a0,0xfff50
    4584:	2ec000ef          	jal	4870 <neorv32_uart_available>
    4588:	c80504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    458c:	000055b7          	lui	a1,0x5
    4590:	14458593          	addi	a1,a1,324 # 5144 <__fini_array_end+0x33c>
    4594:	fff50537          	lui	a0,0xfff50
    4598:	3b4000ef          	jal	494c <neorv32_uart_puts>
    459c:	c75ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    45a0:	fff50537          	lui	a0,0xfff50
    45a4:	2cc000ef          	jal	4870 <neorv32_uart_available>
    45a8:	c60504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    45ac:	000055b7          	lui	a1,0x5
    45b0:	13458593          	addi	a1,a1,308 # 5134 <__fini_array_end+0x32c>
    45b4:	fff50537          	lui	a0,0xfff50
    45b8:	394000ef          	jal	494c <neorv32_uart_puts>
    45bc:	c55ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    45c0:	fff50537          	lui	a0,0xfff50
    45c4:	2ac000ef          	jal	4870 <neorv32_uart_available>
    45c8:	c40504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    45cc:	000055b7          	lui	a1,0x5
    45d0:	12458593          	addi	a1,a1,292 # 5124 <__fini_array_end+0x31c>
    45d4:	fff50537          	lui	a0,0xfff50
    45d8:	374000ef          	jal	494c <neorv32_uart_puts>
    45dc:	c35ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    45e0:	fff50537          	lui	a0,0xfff50
    45e4:	28c000ef          	jal	4870 <neorv32_uart_available>
    45e8:	c20504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    45ec:	000055b7          	lui	a1,0x5
    45f0:	11458593          	addi	a1,a1,276 # 5114 <__fini_array_end+0x30c>
    45f4:	fff50537          	lui	a0,0xfff50
    45f8:	354000ef          	jal	494c <neorv32_uart_puts>
    45fc:	c15ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4600:	fff50537          	lui	a0,0xfff50
    4604:	26c000ef          	jal	4870 <neorv32_uart_available>
    4608:	c00504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    460c:	000055b7          	lui	a1,0x5
    4610:	10458593          	addi	a1,a1,260 # 5104 <__fini_array_end+0x2fc>
    4614:	fff50537          	lui	a0,0xfff50
    4618:	334000ef          	jal	494c <neorv32_uart_puts>
    461c:	bf5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4620:	fff50537          	lui	a0,0xfff50
    4624:	24c000ef          	jal	4870 <neorv32_uart_available>
    4628:	be0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    462c:	000055b7          	lui	a1,0x5
    4630:	0f458593          	addi	a1,a1,244 # 50f4 <__fini_array_end+0x2ec>
    4634:	fff50537          	lui	a0,0xfff50
    4638:	314000ef          	jal	494c <neorv32_uart_puts>
    463c:	bd5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4640:	fff50537          	lui	a0,0xfff50
    4644:	22c000ef          	jal	4870 <neorv32_uart_available>
    4648:	bc0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    464c:	000055b7          	lui	a1,0x5
    4650:	0e458593          	addi	a1,a1,228 # 50e4 <__fini_array_end+0x2dc>
    4654:	fff50537          	lui	a0,0xfff50
    4658:	2f4000ef          	jal	494c <neorv32_uart_puts>
    465c:	bb5ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4660:	fff50537          	lui	a0,0xfff50
    4664:	20c000ef          	jal	4870 <neorv32_uart_available>
    4668:	ba0504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    466c:	000055b7          	lui	a1,0x5
    4670:	0d058593          	addi	a1,a1,208 # 50d0 <__fini_array_end+0x2c8>
    4674:	fff50537          	lui	a0,0xfff50
    4678:	2d4000ef          	jal	494c <neorv32_uart_puts>
    467c:	b95ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    4680:	fff50537          	lui	a0,0xfff50
    4684:	1ec000ef          	jal	4870 <neorv32_uart_available>
    4688:	b80504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    468c:	000055b7          	lui	a1,0x5
    4690:	0c058593          	addi	a1,a1,192 # 50c0 <__fini_array_end+0x2b8>
    4694:	fff50537          	lui	a0,0xfff50
    4698:	2b4000ef          	jal	494c <neorv32_uart_puts>
    469c:	b75ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    46a0:	fff50537          	lui	a0,0xfff50
    46a4:	1cc000ef          	jal	4870 <neorv32_uart_available>
    46a8:	b60504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    46ac:	000055b7          	lui	a1,0x5
    46b0:	0b058593          	addi	a1,a1,176 # 50b0 <__fini_array_end+0x2a8>
    46b4:	fff50537          	lui	a0,0xfff50
    46b8:	294000ef          	jal	494c <neorv32_uart_puts>
    46bc:	b55ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    46c0:	fff50537          	lui	a0,0xfff50
    46c4:	1ac000ef          	jal	4870 <neorv32_uart_available>
    46c8:	b40504e3          	beqz	a0,4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    46cc:	000055b7          	lui	a1,0x5
    46d0:	03858593          	addi	a1,a1,56 # 5038 <__fini_array_end+0x230>
    46d4:	fff50537          	lui	a0,0xfff50
    46d8:	274000ef          	jal	494c <neorv32_uart_puts>
    46dc:	b35ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    46e0:	03000593          	li	a1,48
    46e4:	fff50537          	lui	a0,0xfff50
    46e8:	250000ef          	jal	4938 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    46ec:	07800593          	li	a1,120
    46f0:	fff50537          	lui	a0,0xfff50
    46f4:	244000ef          	jal	4938 <neorv32_uart_putc>
    46f8:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    46fc:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    4700:	009957b3          	srl	a5,s2,s1
    4704:	00f7f793          	andi	a5,a5,15
    4708:	00f107b3          	add	a5,sp,a5
    470c:	00c7c583          	lbu	a1,12(a5)
    4710:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    4714:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    4718:	220000ef          	jal	4938 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    471c:	ff3492e3          	bne	s1,s3,4700 <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    4720:	00100993          	li	s3,1
    4724:	af9ff06f          	j	421c <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    4728:	000055b7          	lui	a1,0x5
    472c:	1a458593          	addi	a1,a1,420 # 51a4 <__fini_array_end+0x39c>
    4730:	fff50537          	lui	a0,0xfff50
    4734:	218000ef          	jal	494c <neorv32_uart_puts>
    4738:	b35ff06f          	j	426c <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    473c:	03000593          	li	a1,48
    4740:	fff50537          	lui	a0,0xfff50
    4744:	03512223          	sw	s5,36(sp)
    4748:	1f0000ef          	jal	4938 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    474c:	07800593          	li	a1,120
    4750:	fff50537          	lui	a0,0xfff50
    4754:	1e4000ef          	jal	4938 <neorv32_uart_putc>
    4758:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    475c:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    4760:	009a57b3          	srl	a5,s4,s1
    4764:	00f7f793          	andi	a5,a5,15
    4768:	00f107b3          	add	a5,sp,a5
    476c:	00c7c583          	lbu	a1,12(a5)
    4770:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    4774:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    4778:	1c0000ef          	jal	4938 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    477c:	ff5492e3          	bne	s1,s5,4760 <__neorv32_rte_panic_halt+0x41c>
    4780:	02412a83          	lw	s5,36(sp)
    4784:	addff06f          	j	4260 <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    4788:	000055b7          	lui	a1,0x5
    478c:	19c58593          	addi	a1,a1,412 # 519c <__fini_array_end+0x394>
    4790:	fff50537          	lui	a0,0xfff50
    4794:	1b8000ef          	jal	494c <neorv32_uart_puts>
    4798:	a91ff06f          	j	4228 <__neorv32_rte_panic+0x1c8>
    479c:	000055b7          	lui	a1,0x5
    47a0:	1c458593          	addi	a1,a1,452 # 51c4 <__fini_array_end+0x3bc>
    47a4:	fff50537          	lui	a0,0xfff50
    47a8:	1a4000ef          	jal	494c <neorv32_uart_puts>
    47ac:	b99ff06f          	j	4344 <__neorv32_rte_panic_halt>
    47b0:	000055b7          	lui	a1,0x5
    47b4:	1ac58593          	addi	a1,a1,428 # 51ac <__fini_array_end+0x3a4>
    47b8:	fff50537          	lui	a0,0xfff50
    47bc:	190000ef          	jal	494c <neorv32_uart_puts>
    47c0:	b69ff06f          	j	4328 <__neorv32_rte_panic+0x2c8>
    47c4:	000055b7          	lui	a1,0x5
    47c8:	18858593          	addi	a1,a1,392 # 5188 <__fini_array_end+0x380>
    47cc:	fff50537          	lui	a0,0xfff50
    47d0:	17c000ef          	jal	494c <neorv32_uart_puts>
    47d4:	9c1ff06f          	j	4194 <__neorv32_rte_panic+0x134>
    47d8:	000055b7          	lui	a1,0x5
    47dc:	f3458593          	addi	a1,a1,-204 # 4f34 <__fini_array_end+0x12c>
    47e0:	fff50537          	lui	a0,0xfff50
    47e4:	168000ef          	jal	494c <neorv32_uart_puts>
    47e8:	ba9ff06f          	j	4390 <__neorv32_rte_panic_halt+0x4c>
    47ec:	000055b7          	lui	a1,0x5
    47f0:	f5058593          	addi	a1,a1,-176 # 4f50 <__fini_array_end+0x148>
    47f4:	fff50537          	lui	a0,0xfff50
    47f8:	154000ef          	jal	494c <neorv32_uart_puts>
    47fc:	a15ff06f          	j	4210 <__neorv32_rte_panic+0x1b0>

00004800 <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    4800:	000027b7          	lui	a5,0x2
    4804:	80078793          	addi	a5,a5,-2048 # 1800 <conv1d_mac.constprop.0+0x164>
    4808:	30079073          	csrw	mstatus,a5
    480c:	00000793          	li	a5,0
    4810:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    4814:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    4818:	04079063          	bnez	a5,4858 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    481c:	000045b7          	lui	a1,0x4
    4820:	80008637          	lui	a2,0x80008
    4824:	06058593          	addi	a1,a1,96 # 4060 <__neorv32_rte_panic>
    4828:	0dc60613          	addi	a2,a2,220 # 800080dc <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    482c:	00000713          	li	a4,0
    4830:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    4834:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    4838:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    483c:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    4840:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    4844:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    4848:	00f607b3          	add	a5,a2,a5
    484c:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    4850:	00170713          	addi	a4,a4,1
    4854:	fea710e3          	bne	a4,a0,4834 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    4858:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    485c:	000047b7          	lui	a5,0x4
    4860:	f1478793          	addi	a5,a5,-236 # 3f14 <__neorv32_rte_core>
    4864:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    4868:	30579073          	csrw	mtvec,a5
}
    486c:	00008067          	ret

00004870 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    4870:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    4874:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    4878:	02e50463          	beq	a0,a4,48a0 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    487c:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    4880:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    4884:	00e78463          	beq	a5,a4,488c <neorv32_uart_available+0x1c>
  }
}
    4888:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    488c:	fffe07b7          	lui	a5,0xfffe0
    4890:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    4894:	020007b7          	lui	a5,0x2000
    4898:	00f57533          	and	a0,a0,a5
}
    489c:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    48a0:	fffe07b7          	lui	a5,0xfffe0
    48a4:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    48a8:	000207b7          	lui	a5,0x20
    48ac:	00f57533          	and	a0,a0,a5
    48b0:	00008067          	ret

000048b4 <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    48b4:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    48b8:	fffe07b7          	lui	a5,0xfffe0
    48bc:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    48c0:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    48c4:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    48c8:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    48cc:	3ff00593          	li	a1,1023
    48d0:	00f5ea63          	bltu	a1,a5,48e4 <neorv32_uart_setup+0x30>
    48d4:	0300006f          	j	4904 <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    48d8:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    48dc:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    48e0:	00f5fe63          	bgeu	a1,a5,48fc <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    48e4:	ffe68713          	addi	a4,a3,-2
    48e8:	ffd77713          	andi	a4,a4,-3
    48ec:	fe0706e3          	beqz	a4,48d8 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    48f0:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    48f4:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    48f8:	fef5e6e3          	bltu	a1,a5,48e4 <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    48fc:	00369693          	slli	a3,a3,0x3
    4900:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    4904:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    4908:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    490c:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    4910:	3ff7f793          	andi	a5,a5,1023
    4914:	00d66633          	or	a2,a2,a3
    4918:	00679793          	slli	a5,a5,0x6
    491c:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    4920:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    4924:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    4928:	00d50463          	beq	a0,a3,4930 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    492c:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    4930:	00e52023          	sw	a4,0(a0)
}
    4934:	00008067          	ret

00004938 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4938:	00052783          	lw	a5,0(a0)
    493c:	00c79713          	slli	a4,a5,0xc
    4940:	fe075ce3          	bgez	a4,4938 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4944:	00b52223          	sw	a1,4(a0)
}
    4948:	00008067          	ret

0000494c <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    494c:	0005c683          	lbu	a3,0(a1)
    4950:	02068863          	beqz	a3,4980 <neorv32_uart_puts+0x34>
    4954:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4958:	00d00813          	li	a6,13
    if (c == '\n') {
    495c:	00a00593          	li	a1,10
    4960:	02b68263          	beq	a3,a1,4984 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4964:	00052783          	lw	a5,0(a0)
    4968:	00c79713          	slli	a4,a5,0xc
    496c:	fe075ce3          	bgez	a4,4964 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4970:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    4974:	00064683          	lbu	a3,0(a2)
    4978:	00160613          	addi	a2,a2,1
    497c:	fe0692e3          	bnez	a3,4960 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    4980:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4984:	00052783          	lw	a5,0(a0)
    4988:	00c79713          	slli	a4,a5,0xc
    498c:	fe075ce3          	bgez	a4,4984 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4990:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4994:	fd1ff06f          	j	4964 <neorv32_uart_puts+0x18>

00004998 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    4998:	fa010113          	addi	sp,sp,-96
    499c:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    49a0:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    49a4:	00012e23          	sw	zero,28(sp)
    49a8:	02012023          	sw	zero,32(sp)
    49ac:	02012223          	sw	zero,36(sp)
    49b0:	02012423          	sw	zero,40(sp)
    49b4:	02012623          	sw	zero,44(sp)
    49b8:	02012823          	sw	zero,48(sp)
    49bc:	02012a23          	sw	zero,52(sp)
    49c0:	02012c23          	sw	zero,56(sp)
    49c4:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    49c8:	0a070e63          	beqz	a4,4a84 <neorv32_uart_vprintf+0xec>
    49cc:	05212823          	sw	s2,80(sp)
    49d0:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    49d4:	00005937          	lui	s2,0x5
      switch (c) {
    49d8:	000059b7          	lui	s3,0x5
    49dc:	04812c23          	sw	s0,88(sp)
    49e0:	04912a23          	sw	s1,84(sp)
    49e4:	05412423          	sw	s4,72(sp)
    49e8:	00060813          	mv	a6,a2
    49ec:	05512223          	sw	s5,68(sp)
    49f0:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    49f4:	32190913          	addi	s2,s2,801 # 5321 <_ctype_+0x1>
      switch (c) {
    49f8:	2c898993          	addi	s3,s3,712 # 52c8 <__fini_array_end+0x4c0>
  while ((c = *format++)) {
    49fc:	00158613          	addi	a2,a1,1
    if (c == '%') {
    4a00:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    4a04:	00a00a13          	li	s4,10
    if (c == '%') {
    4a08:	0c971063          	bne	a4,s1,4ac8 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    4a0c:	0015c783          	lbu	a5,1(a1)
    4a10:	00100693          	li	a3,1
    4a14:	00258a93          	addi	s5,a1,2
    4a18:	01278733          	add	a4,a5,s2
    4a1c:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    4a20:	00377713          	andi	a4,a4,3
    4a24:	0cd70063          	beq	a4,a3,4ae4 <neorv32_uart_vprintf+0x14c>
      switch (c) {
    4a28:	02978063          	beq	a5,s1,4a48 <neorv32_uart_vprintf+0xb0>
    4a2c:	f9d78713          	addi	a4,a5,-99
    4a30:	01500693          	li	a3,21
    4a34:	04e6ee63          	bltu	a3,a4,4a90 <neorv32_uart_vprintf+0xf8>
    4a38:	00271713          	slli	a4,a4,0x2
    4a3c:	01370733          	add	a4,a4,s3
    4a40:	00072703          	lw	a4,0(a4)
    4a44:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4a48:	00042783          	lw	a5,0(s0)
    4a4c:	00c79713          	slli	a4,a5,0xc
    4a50:	fe075ce3          	bgez	a4,4a48 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4a54:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    4a58:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4a5c:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    4a60:	0005c703          	lbu	a4,0(a1)
    4a64:	00158613          	addi	a2,a1,1
    4a68:	fa0710e3          	bnez	a4,4a08 <neorv32_uart_vprintf+0x70>
    4a6c:	05812403          	lw	s0,88(sp)
    4a70:	05412483          	lw	s1,84(sp)
    4a74:	05012903          	lw	s2,80(sp)
    4a78:	04c12983          	lw	s3,76(sp)
    4a7c:	04812a03          	lw	s4,72(sp)
    4a80:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    4a84:	05c12083          	lw	ra,92(sp)
    4a88:	06010113          	addi	sp,sp,96
    4a8c:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4a90:	00042703          	lw	a4,0(s0)
    4a94:	00c71693          	slli	a3,a4,0xc
    4a98:	fe06dce3          	bgez	a3,4a90 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4a9c:	02500713          	li	a4,37
    4aa0:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4aa4:	00042703          	lw	a4,0(s0)
    4aa8:	00c71693          	slli	a3,a4,0xc
    4aac:	fe06dce3          	bgez	a3,4aa4 <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4ab0:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    4ab4:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    4ab8:	0005c703          	lbu	a4,0(a1)
    4abc:	00158613          	addi	a2,a1,1
    4ac0:	fa0706e3          	beqz	a4,4a6c <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    4ac4:	f49704e3          	beq	a4,s1,4a0c <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    4ac8:	25470263          	beq	a4,s4,4d0c <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4acc:	00042783          	lw	a5,0(s0)
    4ad0:	00c79693          	slli	a3,a5,0xc
    4ad4:	fe06dce3          	bgez	a3,4acc <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4ad8:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    4adc:	00060593          	mv	a1,a2
    4ae0:	fd9ff06f          	j	4ab8 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    4ae4:	02078793          	addi	a5,a5,32
      switch (c) {
    4ae8:	0ff7f793          	zext.b	a5,a5
    4aec:	f3dff06f          	j	4a28 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    4af0:	00082583          	lw	a1,0(a6)
    4af4:	00480893          	addi	a7,a6,4
    4af8:	01000613          	li	a2,16
    4afc:	01c10513          	addi	a0,sp,28
    4b00:	01112623          	sw	a7,12(sp)
    4b04:	b58ff0ef          	jal	3e5c <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    4b08:	01c10513          	addi	a0,sp,28
    4b0c:	270000ef          	jal	4d7c <strlen>
          while (i--) { // add leading zeros
    4b10:	00800793          	li	a5,8
    4b14:	00c12883          	lw	a7,12(sp)
    4b18:	02f50663          	beq	a0,a5,4b44 <neorv32_uart_vprintf+0x1ac>
    4b1c:	00700693          	li	a3,7
    4b20:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4b24:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    4b28:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4b2c:	00042783          	lw	a5,0(s0)
    4b30:	00c79713          	slli	a4,a5,0xc
    4b34:	fe075ce3          	bgez	a4,4b2c <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4b38:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    4b3c:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    4b40:	fec696e3          	bne	a3,a2,4b2c <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    4b44:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    4b48:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    4b4c:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    4b50:	f60684e3          	beqz	a3,4ab8 <neorv32_uart_vprintf+0x120>
    4b54:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    4b58:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4b5c:	00d00513          	li	a0,13
    if (c == '\n') {
    4b60:	02b68663          	beq	a3,a1,4b8c <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4b64:	00042783          	lw	a5,0(s0)
    4b68:	00c79713          	slli	a4,a5,0xc
    4b6c:	fe075ce3          	bgez	a4,4b64 <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    4b70:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4b74:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    4b78:	fff64683          	lbu	a3,-1(a2)
    4b7c:	fe0692e3          	bnez	a3,4b60 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    4b80:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    4b84:	000a8593          	mv	a1,s5
    4b88:	f31ff06f          	j	4ab8 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4b8c:	00042783          	lw	a5,0(s0)
    4b90:	00c79713          	slli	a4,a5,0xc
    4b94:	fe075ce3          	bgez	a4,4b8c <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4b98:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4b9c:	fc9ff06f          	j	4b64 <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    4ba0:	00082583          	lw	a1,0(a6)
    4ba4:	00480893          	addi	a7,a6,4
          if (n < 0) {
    4ba8:	1605ce63          	bltz	a1,4d24 <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    4bac:	00a00613          	li	a2,10
    4bb0:	01c10513          	addi	a0,sp,28
    4bb4:	01112623          	sw	a7,12(sp)
    4bb8:	aa4ff0ef          	jal	3e5c <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    4bbc:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    4bc0:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    4bc4:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    4bc8:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    4bcc:	ee0686e3          	beqz	a3,4ab8 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    4bd0:	00a00593          	li	a1,10
  while ((c = *s++)) {
    4bd4:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4bd8:	00d00513          	li	a0,13
    if (c == '\n') {
    4bdc:	02b68263          	beq	a3,a1,4c00 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4be0:	00042783          	lw	a5,0(s0)
    4be4:	00c79713          	slli	a4,a5,0xc
    4be8:	fe075ce3          	bgez	a4,4be0 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    4bec:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4bf0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    4bf4:	fff64683          	lbu	a3,-1(a2)
    4bf8:	f80684e3          	beqz	a3,4b80 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    4bfc:	feb692e3          	bne	a3,a1,4be0 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4c00:	00042783          	lw	a5,0(s0)
    4c04:	00c79713          	slli	a4,a5,0xc
    4c08:	fe075ce3          	bgez	a4,4c00 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4c0c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4c10:	fd1ff06f          	j	4be0 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    4c14:	00082683          	lw	a3,0(a6)
    4c18:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4c1c:	00042783          	lw	a5,0(s0)
    4c20:	00c79713          	slli	a4,a5,0xc
    4c24:	fe075ce3          	bgez	a4,4c1c <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4c28:	0ff6f793          	zext.b	a5,a3
    4c2c:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    4c30:	000a8593          	mv	a1,s5
          break;
    4c34:	e85ff06f          	j	4ab8 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    4c38:	00082583          	lw	a1,0(a6)
    4c3c:	00480893          	addi	a7,a6,4
    4c40:	00a00613          	li	a2,10
    4c44:	01c10513          	addi	a0,sp,28
    4c48:	01112623          	sw	a7,12(sp)
    4c4c:	a10ff0ef          	jal	3e5c <neorv32_aux_itoa>
    4c50:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    4c54:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    4c58:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    4c5c:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    4c60:	e4068ce3          	beqz	a3,4ab8 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    4c64:	00a00593          	li	a1,10
  while ((c = *s++)) {
    4c68:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4c6c:	00d00513          	li	a0,13
    if (c == '\n') {
    4c70:	02b68263          	beq	a3,a1,4c94 <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4c74:	00042783          	lw	a5,0(s0)
    4c78:	00c79713          	slli	a4,a5,0xc
    4c7c:	fe075ce3          	bgez	a4,4c74 <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    4c80:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4c84:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    4c88:	fff64683          	lbu	a3,-1(a2)
    4c8c:	ee068ae3          	beqz	a3,4b80 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    4c90:	feb692e3          	bne	a3,a1,4c74 <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4c94:	00042783          	lw	a5,0(s0)
    4c98:	00c79713          	slli	a4,a5,0xc
    4c9c:	fe075ce3          	bgez	a4,4c94 <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4ca0:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4ca4:	fd1ff06f          	j	4c74 <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    4ca8:	00082783          	lw	a5,0(a6)
    4cac:	00480513          	addi	a0,a6,4
    4cb0:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    4cb4:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    4cb8:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    4cbc:	de068ee3          	beqz	a3,4ab8 <neorv32_uart_vprintf+0x120>
    4cc0:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    4cc4:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4cc8:	00d00813          	li	a6,13
    if (c == '\n') {
    4ccc:	02b68663          	beq	a3,a1,4cf8 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4cd0:	00042783          	lw	a5,0(s0)
    4cd4:	00c79713          	slli	a4,a5,0xc
    4cd8:	fe075ce3          	bgez	a4,4cd0 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4cdc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    4ce0:	00064683          	lbu	a3,0(a2)
    4ce4:	00160613          	addi	a2,a2,1
    4ce8:	fe0692e3          	bnez	a3,4ccc <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    4cec:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    4cf0:	000a8593          	mv	a1,s5
    4cf4:	dc5ff06f          	j	4ab8 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4cf8:	00042783          	lw	a5,0(s0)
    4cfc:	00c79713          	slli	a4,a5,0xc
    4d00:	fe075ce3          	bgez	a4,4cf8 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4d04:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4d08:	fc9ff06f          	j	4cd0 <neorv32_uart_vprintf+0x338>
    4d0c:	00042783          	lw	a5,0(s0)
    4d10:	00c79693          	slli	a3,a5,0xc
    4d14:	fe06dce3          	bgez	a3,4d0c <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4d18:	00d00793          	li	a5,13
    4d1c:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4d20:	dadff06f          	j	4acc <neorv32_uart_vprintf+0x134>
            n = -n;
    4d24:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    4d28:	00042783          	lw	a5,0(s0)
    4d2c:	00c79713          	slli	a4,a5,0xc
    4d30:	fe075ce3          	bgez	a4,4d28 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    4d34:	02d00793          	li	a5,45
    4d38:	00f42223          	sw	a5,4(s0)
    4d3c:	e71ff06f          	j	4bac <neorv32_uart_vprintf+0x214>

00004d40 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    4d40:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    4d44:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    4d48:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    4d4c:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    4d50:	00112e23          	sw	ra,28(sp)
    4d54:	02d12623          	sw	a3,44(sp)
    4d58:	02e12823          	sw	a4,48(sp)
    4d5c:	02f12a23          	sw	a5,52(sp)
    4d60:	03012c23          	sw	a6,56(sp)
    4d64:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    4d68:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    4d6c:	c2dff0ef          	jal	4998 <neorv32_uart_vprintf>
  va_end(args);
}
    4d70:	01c12083          	lw	ra,28(sp)
    4d74:	04010113          	addi	sp,sp,64
    4d78:	00008067          	ret

00004d7c <strlen>:
    4d7c:	00357793          	andi	a5,a0,3
    4d80:	00050713          	mv	a4,a0
    4d84:	04079c63          	bnez	a5,4ddc <strlen+0x60>
    4d88:	7f7f86b7          	lui	a3,0x7f7f8
    4d8c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    4d90:	fff00593          	li	a1,-1
    4d94:	00072603          	lw	a2,0(a4)
    4d98:	00470713          	addi	a4,a4,4
    4d9c:	00d677b3          	and	a5,a2,a3
    4da0:	00d787b3          	add	a5,a5,a3
    4da4:	00c7e7b3          	or	a5,a5,a2
    4da8:	00d7e7b3          	or	a5,a5,a3
    4dac:	feb784e3          	beq	a5,a1,4d94 <strlen+0x18>
    4db0:	ffc74683          	lbu	a3,-4(a4)
    4db4:	40a707b3          	sub	a5,a4,a0
    4db8:	04068463          	beqz	a3,4e00 <strlen+0x84>
    4dbc:	ffd74683          	lbu	a3,-3(a4)
    4dc0:	02068c63          	beqz	a3,4df8 <strlen+0x7c>
    4dc4:	ffe74503          	lbu	a0,-2(a4)
    4dc8:	00a03533          	snez	a0,a0
    4dcc:	00f50533          	add	a0,a0,a5
    4dd0:	ffe50513          	addi	a0,a0,-2
    4dd4:	00008067          	ret
    4dd8:	fa0688e3          	beqz	a3,4d88 <strlen+0xc>
    4ddc:	00074783          	lbu	a5,0(a4)
    4de0:	00170713          	addi	a4,a4,1
    4de4:	00377693          	andi	a3,a4,3
    4de8:	fe0798e3          	bnez	a5,4dd8 <strlen+0x5c>
    4dec:	40a70733          	sub	a4,a4,a0
    4df0:	fff70513          	addi	a0,a4,-1
    4df4:	00008067          	ret
    4df8:	ffd78513          	addi	a0,a5,-3
    4dfc:	00008067          	ret
    4e00:	ffc78513          	addi	a0,a5,-4
    4e04:	00008067          	ret
