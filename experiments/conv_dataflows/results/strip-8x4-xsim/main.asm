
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
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <memset+0xfc>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	e7838393          	addi	t2,t2,-392 # 1eac <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <result>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <result>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <result>
      54:	80000597          	auipc	a1,0x80000
      58:	3bc58593          	addi	a1,a1,956 # 80000410 <__crt0_bss_end>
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
     124:	81440413          	addi	s0,s0,-2028 # 1934 <__fini_array_end>
  la    x9, __init_array_end
     128:	00002497          	auipc	s1,0x2
     12c:	80c48493          	addi	s1,s1,-2036 # 1934 <__fini_array_end>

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
     148:	2c860613          	addi	a2,a2,712 # 40c <main>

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
     180:	00001417          	auipc	s0,0x1
     184:	7b440413          	addi	s0,s0,1972 # 1934 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00001497          	auipc	s1,0x1
     18c:	7ac48493          	addi	s1,s1,1964 # 1934 <__fini_array_end>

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

000001c0 <convolve>:
        activations[i] = test == 0 ? -128 : test == 1 ? 0 : next_byte(&state);
    for (uint32_t i = 0; i < WEIGHT_BYTES; ++i)
        weights[i] = test < 2 ? 127 : next_byte(&state);
}

static __attribute__((noinline)) void convolve(void) {
     1c0:	fd010113          	addi	sp,sp,-48
     1c4:	01512c23          	sw	s5,24(sp)
     1c8:	01712823          	sw	s7,16(sp)
     1cc:	80000bb7          	lui	s7,0x80000
     1d0:	01612a23          	sw	s6,20(sp)
     1d4:	01812623          	sw	s8,12(sp)
     1d8:	01912423          	sw	s9,8(sp)
     1dc:	01a12223          	sw	s10,4(sp)
     1e0:	02812623          	sw	s0,44(sp)
     1e4:	02912423          	sw	s1,40(sp)
     1e8:	03212223          	sw	s2,36(sp)
     1ec:	03312023          	sw	s3,32(sp)
     1f0:	01412e23          	sw	s4,28(sp)
     1f4:	01b12023          	sw	s11,0(sp)
     1f8:	a2018a93          	addi	s5,gp,-1504 # 80000220 <activations>
     1fc:	080b8b93          	addi	s7,s7,128 # 80000080 <reference>
    for (uint32_t x = 0; x < PIXELS; ++x) {
     200:	00000c13          	li	s8,0
        for (uint32_t output = 0; output < OUTPUTS; ++output) {
     204:	00400b13          	li	s6,4
    for (uint32_t x = 0; x < PIXELS; ++x) {
     208:	00800c93          	li	s9,8
        for (uint32_t output = 0; output < OUTPUTS; ++output) {
     20c:	a2018f13          	addi	t5,gp,-1504 # 80000220 <activations>
            int32_t sum = 0;
     210:	000b8a13          	mv	s4,s7
        for (uint32_t output = 0; output < OUTPUTS; ++output) {
     214:	00000993          	li	s3,0
            for (uint32_t y = 0; y < FILTER; ++y) {
     218:	ee0f0793          	addi	a5,t5,-288
static __attribute__((noinline)) void convolve(void) {
     21c:	000a8713          	mv	a4,s5
            int32_t sum = 0;
     220:	00000813          	li	a6,0
                for (uint32_t dx = 0; dx < FILTER; ++dx) {
                    for (uint32_t input = 0; input < INPUTS; ++input) {
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     224:	00078683          	lb	a3,0(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     228:	00070403          	lb	s0,0(a4)
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     22c:	00478883          	lb	a7,4(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     230:	00170383          	lb	t2,1(a4)
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     234:	00878283          	lb	t0,8(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     238:	00270503          	lb	a0,2(a4)
     23c:	02d40433          	mul	s0,s0,a3
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     240:	00c78f83          	lb	t6,12(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     244:	00370583          	lb	a1,3(a4)
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     248:	01078683          	lb	a3,16(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     24c:	00470603          	lb	a2,4(a4)
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     250:	01478d83          	lb	s11,20(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     254:	00570e03          	lb	t3,5(a4)
     258:	031383b3          	mul	t2,t2,a7
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     25c:	01878e83          	lb	t4,24(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     260:	00670303          	lb	t1,6(a4)
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     264:	01c78903          	lb	s2,28(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     268:	00770883          	lb	a7,7(a4)
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     26c:	02078483          	lb	s1,32(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     270:	01040433          	add	s0,s0,a6
     274:	02550533          	mul	a0,a0,t0
     278:	00870803          	lb	a6,8(a4)
     27c:	00970283          	lb	t0,9(a4)
     280:	008383b3          	add	t2,t2,s0
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     284:	02478403          	lb	s0,36(a5)
            for (uint32_t y = 0; y < FILTER; ++y) {
     288:	06078793          	addi	a5,a5,96
     28c:	05070713          	addi	a4,a4,80
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     290:	03f585b3          	mul	a1,a1,t6
     294:	fba70f83          	lb	t6,-70(a4)
     298:	00750533          	add	a0,a0,t2
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     29c:	fc878383          	lb	t2,-56(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     2a0:	02d60633          	mul	a2,a2,a3
     2a4:	fbb70683          	lb	a3,-69(a4)
     2a8:	00a585b3          	add	a1,a1,a0
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     2ac:	fcc78503          	lb	a0,-52(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     2b0:	03be0e33          	mul	t3,t3,s11
     2b4:	fbc70d83          	lb	s11,-68(a4)
     2b8:	00b60633          	add	a2,a2,a1
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     2bc:	fd078583          	lb	a1,-48(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     2c0:	03d30333          	mul	t1,t1,t4
     2c4:	fbd70e83          	lb	t4,-67(a4)
     2c8:	00ce0e33          	add	t3,t3,a2
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     2cc:	fd478603          	lb	a2,-44(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     2d0:	032888b3          	mul	a7,a7,s2
     2d4:	fbe70903          	lb	s2,-66(a4)
     2d8:	01c30333          	add	t1,t1,t3
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     2dc:	fd878e03          	lb	t3,-40(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     2e0:	02980833          	mul	a6,a6,s1
     2e4:	fbf70483          	lb	s1,-65(a4)
     2e8:	006888b3          	add	a7,a7,t1
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     2ec:	fdc78303          	lb	t1,-36(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     2f0:	028282b3          	mul	t0,t0,s0
     2f4:	fc070403          	lb	s0,-64(a4)
     2f8:	01180833          	add	a6,a6,a7
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     2fc:	fe078883          	lb	a7,-32(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     300:	027f8fb3          	mul	t6,t6,t2
     304:	fc170383          	lb	t2,-63(a4)
     308:	010282b3          	add	t0,t0,a6
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     30c:	fe478803          	lb	a6,-28(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     310:	02a686b3          	mul	a3,a3,a0
     314:	fc270503          	lb	a0,-62(a4)
     318:	005f8fb3          	add	t6,t6,t0
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     31c:	fe878283          	lb	t0,-24(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     320:	02bd8db3          	mul	s11,s11,a1
     324:	fc370583          	lb	a1,-61(a4)
     328:	01f686b3          	add	a3,a3,t6
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     32c:	fec78f83          	lb	t6,-20(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     330:	02ce8eb3          	mul	t4,t4,a2
     334:	fc470603          	lb	a2,-60(a4)
     338:	00dd86b3          	add	a3,s11,a3
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     33c:	ff078d83          	lb	s11,-16(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     340:	03c90e33          	mul	t3,s2,t3
     344:	fc570903          	lb	s2,-59(a4)
     348:	00de86b3          	add	a3,t4,a3
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     34c:	ff478e83          	lb	t4,-12(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     350:	02648333          	mul	t1,s1,t1
     354:	fc670483          	lb	s1,-58(a4)
     358:	00de06b3          	add	a3,t3,a3
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     35c:	ff878e03          	lb	t3,-8(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     360:	031408b3          	mul	a7,s0,a7
     364:	fc770403          	lb	s0,-57(a4)
     368:	00d306b3          	add	a3,t1,a3
                               weights[((y * FILTER + dx) * INPUTS + input) * OUTPUTS + output];
     36c:	ffc78303          	lb	t1,-4(a5)
                        sum += (int32_t)activations[(y * WIDTH + x + dx) * INPUTS + input] *
     370:	03038833          	mul	a6,t2,a6
     374:	00d888b3          	add	a7,a7,a3
     378:	02550533          	mul	a0,a0,t0
     37c:	01180833          	add	a6,a6,a7
     380:	03f585b3          	mul	a1,a1,t6
     384:	01050533          	add	a0,a0,a6
     388:	03b60633          	mul	a2,a2,s11
     38c:	00a585b3          	add	a1,a1,a0
     390:	03d90933          	mul	s2,s2,t4
     394:	00b60633          	add	a2,a2,a1
     398:	03c484b3          	mul	s1,s1,t3
     39c:	00c90933          	add	s2,s2,a2
     3a0:	02640833          	mul	a6,s0,t1
     3a4:	012484b3          	add	s1,s1,s2
     3a8:	00980833          	add	a6,a6,s1
            for (uint32_t y = 0; y < FILTER; ++y) {
     3ac:	e6ff1ce3          	bne	t5,a5,224 <convolve+0x64>
                    }
                }
            }
            reference[x * OUTPUTS + output] = sum;
     3b0:	010a2023          	sw	a6,0(s4)
        for (uint32_t output = 0; output < OUTPUTS; ++output) {
     3b4:	00198993          	addi	s3,s3,1
     3b8:	004a0a13          	addi	s4,s4,4
     3bc:	001f0f13          	addi	t5,t5,1
     3c0:	e5699ce3          	bne	s3,s6,218 <convolve+0x58>
    for (uint32_t x = 0; x < PIXELS; ++x) {
     3c4:	001c0c13          	addi	s8,s8,1
     3c8:	008a8a93          	addi	s5,s5,8
     3cc:	010b8b93          	addi	s7,s7,16
     3d0:	e39c1ee3          	bne	s8,s9,20c <convolve+0x4c>
        }
    }
}
     3d4:	02c12403          	lw	s0,44(sp)
     3d8:	02812483          	lw	s1,40(sp)
     3dc:	02412903          	lw	s2,36(sp)
     3e0:	02012983          	lw	s3,32(sp)
     3e4:	01c12a03          	lw	s4,28(sp)
     3e8:	01812a83          	lw	s5,24(sp)
     3ec:	01412b03          	lw	s6,20(sp)
     3f0:	01012b83          	lw	s7,16(sp)
     3f4:	00c12c03          	lw	s8,12(sp)
     3f8:	00812c83          	lw	s9,8(sp)
     3fc:	00412d03          	lw	s10,4(sp)
     400:	00012d83          	lw	s11,0(sp)
     404:	03010113          	addi	sp,sp,48
     408:	00008067          	ret

0000040c <main>:
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
    }
}

int main(void) {
     40c:	fa010113          	addi	sp,sp,-96
     410:	04112e23          	sw	ra,92(sp)
     414:	04812c23          	sw	s0,88(sp)
     418:	04912a23          	sw	s1,84(sp)
     41c:	05212823          	sw	s2,80(sp)
     420:	05312623          	sw	s3,76(sp)
     424:	05412423          	sw	s4,72(sp)
     428:	05512223          	sw	s5,68(sp)
     42c:	05612023          	sw	s6,64(sp)
     430:	03712e23          	sw	s7,60(sp)
     434:	03812c23          	sw	s8,56(sp)
     438:	03912a23          	sw	s9,52(sp)
     43c:	03a12823          	sw	s10,48(sp)
     440:	03b12623          	sw	s11,44(sp)
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    uint32_t sw = 0, load = 0, wait = 0, read = 0, polls = 0, mismatches = 0, axi = 0;
    uint32_t hash = UINT32_C(2166136261);

    neorv32_rte_setup();
     444:	549000ef          	jal	118c <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     448:	000055b7          	lui	a1,0x5
     44c:	b0058593          	addi	a1,a1,-1280 # 4b00 <__neorv32_rom_size+0xb00>
     450:	00000613          	li	a2,0
     454:	fff50537          	lui	a0,0xfff50
     458:	5e5000ef          	jal	123c <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     45c:	00100793          	li	a5,1
     460:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
     464:	a2018b93          	addi	s7,gp,-1504 # 80000220 <activations>
     468:	0f0b8493          	addi	s1,s7,240
     46c:	000b8793          	mv	a5,s7
        activations[i] = test == 0 ? -128 : test == 1 ? 0 : next_byte(&state);
     470:	f8000713          	li	a4,-128
     474:	00e78023          	sb	a4,0(a5)
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
     478:	00178793          	addi	a5,a5,1
     47c:	fef49ce3          	bne	s1,a5,474 <main+0x68>
     480:	f0000837          	lui	a6,0xf0000
     484:	f00007b7          	lui	a5,0xf0000
     488:	80000737          	lui	a4,0x80000
     48c:	10080813          	addi	a6,a6,256 # f0000100 <__crt0_stack_top+0x6fffe100>
     490:	01078793          	addi	a5,a5,16 # f0000010 <__crt0_stack_top+0x6fffe010>
     494:	811ca437          	lui	s0,0x811ca
     498:	10070713          	addi	a4,a4,256 # 80000100 <weights>
     49c:	40e80d33          	sub	s10,a6,a4
     4a0:	41778b33          	sub	s6,a5,s7
     4a4:	dc540413          	addi	s0,s0,-571 # 811c9dc5 <__crt0_stack_top+0x11c7dc5>
     4a8:	00040e13          	mv	t3,s0
     4ac:	a2018913          	addi	s2,gp,-1504 # 80000220 <activations>
     4b0:	000d0413          	mv	s0,s10
     4b4:	00012a23          	sw	zero,20(sp)
     4b8:	000b0d13          	mv	s10,s6
     4bc:	00000a13          	li	s4,0
     4c0:	00000993          	li	s3,0
     4c4:	00000a93          	li	s5,0
     4c8:	00000c13          	li	s8,0
        uint32_t count = 0;
        uint32_t status;
        do {
            status = regs[1];
            ++count;
        } while ((status & 1U) == 0U && count < MAX_POLLS);
     4cc:	20000d93          	li	s11,512
     4d0:	00000c93          	li	s9,0
     4d4:	00012823          	sw	zero,16(sp)
     4d8:	00000b13          	li	s6,0
        weights[i] = test < 2 ? 127 : next_byte(&state);
     4dc:	800007b7          	lui	a5,0x80000
     4e0:	10078513          	addi	a0,a5,256 # 80000100 <weights>
     4e4:	12000613          	li	a2,288
     4e8:	07f00593          	li	a1,127
     4ec:	01c12c23          	sw	t3,24(sp)
     4f0:	214010ef          	jal	1704 <memset>
     4f4:	01812e03          	lw	t3,24(sp)
     4f8:	000a0713          	mv	a4,s4
     4fc:	00040793          	mv	a5,s0
     500:	000b0a13          	mv	s4,s6
     504:	000a8413          	mv	s0,s5
     508:	00070b13          	mv	s6,a4
     50c:	00078a93          	mv	s5,a5
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     510:	01c12c23          	sw	t3,24(sp)
     514:	b00027f3          	csrr	a5,mcycle
     518:	00f12e23          	sw	a5,28(sp)
        convolve();
     51c:	ca5ff0ef          	jal	1c0 <convolve>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     520:	b00026f3          	csrr	a3,mcycle
     524:	b0002773          	csrr	a4,mcycle
     528:	01812e03          	lw	t3,24(sp)
     52c:	f00005b7          	lui	a1,0xf0000
     530:	000b8613          	mv	a2,s7
     534:	00458593          	addi	a1,a1,4 # f0000004 <__crt0_stack_top+0x6fffe004>
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     538:	00164783          	lbu	a5,1(a2)
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     53c:	00264503          	lbu	a0,2(a2)
        *destination++ = (uint32_t)(uint8_t)source[i] |
     540:	00064803          	lbu	a6,0(a2)
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     544:	00879793          	slli	a5,a5,0x8
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     548:	01051513          	slli	a0,a0,0x10
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     54c:	00a7e7b3          	or	a5,a5,a0
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     550:	00364503          	lbu	a0,3(a2)
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     554:	0107e7b3          	or	a5,a5,a6
     558:	00cd0833          	add	a6,s10,a2
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     55c:	01851513          	slli	a0,a0,0x18
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     560:	00a7e7b3          	or	a5,a5,a0
    for (uint32_t i = 0; i < bytes; i += 4) {
     564:	00460613          	addi	a2,a2,4
        *destination++ = (uint32_t)(uint8_t)source[i] |
     568:	00f82023          	sw	a5,0(a6)
    for (uint32_t i = 0; i < bytes; i += 4) {
     56c:	fcc496e3          	bne	s1,a2,538 <main+0x12c>
     570:	800007b7          	lui	a5,0x80000
     574:	10078613          	addi	a2,a5,256 # 80000100 <weights>
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     578:	00164783          	lbu	a5,1(a2)
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     57c:	00264503          	lbu	a0,2(a2)
        *destination++ = (uint32_t)(uint8_t)source[i] |
     580:	00064803          	lbu	a6,0(a2)
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     584:	00879793          	slli	a5,a5,0x8
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     588:	01051513          	slli	a0,a0,0x10
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     58c:	00a7e7b3          	or	a5,a5,a0
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     590:	00364503          	lbu	a0,3(a2)
                         ((uint32_t)(uint8_t)source[i + 1] << 8) |
     594:	0107e7b3          	or	a5,a5,a6
     598:	00ca8833          	add	a6,s5,a2
                         ((uint32_t)(uint8_t)source[i + 3] << 24);
     59c:	01851513          	slli	a0,a0,0x18
                         ((uint32_t)(uint8_t)source[i + 2] << 16) |
     5a0:	00a7e7b3          	or	a5,a5,a0
    for (uint32_t i = 0; i < bytes; i += 4) {
     5a4:	00460613          	addi	a2,a2,4
        *destination++ = (uint32_t)(uint8_t)source[i] |
     5a8:	00f82023          	sw	a5,0(a6)
    for (uint32_t i = 0; i < bytes; i += 4) {
     5ac:	fcc916e3          	bne	s2,a2,578 <main+0x16c>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     5b0:	b0002f73          	csrr	t5,mcycle
        regs[0] = 1;
     5b4:	f00007b7          	lui	a5,0xf0000
     5b8:	00100613          	li	a2,1
        uint32_t count = 0;
     5bc:	00000e93          	li	t4,0
        regs[0] = 1;
     5c0:	00c7a023          	sw	a2,0(a5) # f0000000 <__crt0_stack_top+0x6fffe000>
        uint32_t count = 0;
     5c4:	0080006f          	j	5cc <main+0x1c0>
        } while ((status & 1U) == 0U && count < MAX_POLLS);
     5c8:	01be8a63          	beq	t4,s11,5dc <main+0x1d0>
            status = regs[1];
     5cc:	0005a783          	lw	a5,0(a1)
            ++count;
     5d0:	001e8e93          	addi	t4,t4,1
        } while ((status & 1U) == 0U && count < MAX_POLLS);
     5d4:	0017f793          	andi	a5,a5,1
     5d8:	fe0788e3          	beqz	a5,5c8 <main+0x1bc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     5dc:	b0002ff3          	csrr	t6,mcycle
        const uint32_t ready = cycle();
        if ((status & 1U) == 0U) {
     5e0:	1e078663          	beqz	a5,7cc <main+0x3c0>
        sw += cycle() - begin;
     5e4:	01c12783          	lw	a5,28(sp)
     5e8:	80000637          	lui	a2,0x80000
            neorv32_gpio_port_set(UINT32_C(0x80000000));
            return 1;
        }

        for (uint32_t i = 0; i < RESULT_COUNT; ++i)
            result[i] = (int32_t)regs[C_WORD + i];
     5ec:	f00002b7          	lui	t0,0xf0000
     5f0:	00060613          	mv	a2,a2
     5f4:	008686b3          	add	a3,a3,s0
     5f8:	30028293          	addi	t0,t0,768 # f0000300 <__crt0_stack_top+0x6fffe300>
        sw += cycle() - begin;
     5fc:	40f68433          	sub	s0,a3,a5
     600:	08060313          	addi	t1,a2,128 # 80000080 <reference>
     604:	00060793          	mv	a5,a2
            result[i] = (int32_t)regs[C_WORD + i];
     608:	40c282b3          	sub	t0,t0,a2
     60c:	00f286b3          	add	a3,t0,a5
     610:	0006a683          	lw	a3,0(a3)
        for (uint32_t i = 0; i < RESULT_COUNT; ++i)
     614:	00478793          	addi	a5,a5,4
            result[i] = (int32_t)regs[C_WORD + i];
     618:	fed7ae23          	sw	a3,-4(a5)
        for (uint32_t i = 0; i < RESULT_COUNT; ++i)
     61c:	fe6798e3          	bne	a5,t1,60c <main+0x200>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     620:	b00022f3          	csrr	t0,mcycle
        const uint32_t end = cycle();

        load += loaded - begin;
     624:	40eb06b3          	sub	a3,s6,a4
        wait += ready - loaded;
        read += end - ready;
        axi += end - begin;
     628:	00d28b33          	add	s6,t0,a3
        polls += count;
     62c:	01012683          	lw	a3,16(sp)
     630:	40ec0c33          	sub	s8,s8,a4
     634:	41ec8cb3          	sub	s9,s9,t5
     638:	01d686b3          	add	a3,a3,t4
     63c:	41fa0533          	sub	a0,s4,t6
     640:	80000737          	lui	a4,0x80000

        for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
            mismatches += result[i] != reference[i];
            hash = (hash ^ (uint32_t)result[i]) * UINT32_C(16777619);
     644:	01000eb7          	lui	t4,0x1000
        load += loaded - begin;
     648:	018f0c33          	add	s8,t5,s8
        wait += ready - loaded;
     64c:	019f8cb3          	add	s9,t6,s9
        read += end - ready;
     650:	00a28a33          	add	s4,t0,a0
        polls += count;
     654:	00d12823          	sw	a3,16(sp)
        for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     658:	08070713          	addi	a4,a4,128 # 80000080 <reference>
            hash = (hash ^ (uint32_t)result[i]) * UINT32_C(16777619);
     65c:	193e8e93          	addi	t4,t4,403 # 1000193 <__neorv32_rom_size+0xffc193>
            mismatches += result[i] != reference[i];
     660:	00062683          	lw	a3,0(a2)
     664:	00072783          	lw	a5,0(a4)
        for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     668:	00460613          	addi	a2,a2,4
            hash = (hash ^ (uint32_t)result[i]) * UINT32_C(16777619);
     66c:	01c6ce33          	xor	t3,a3,t3
            mismatches += result[i] != reference[i];
     670:	40d787b3          	sub	a5,a5,a3
     674:	00f037b3          	snez	a5,a5
            hash = (hash ^ (uint32_t)result[i]) * UINT32_C(16777619);
     678:	03de0e33          	mul	t3,t3,t4
            mismatches += result[i] != reference[i];
     67c:	00f989b3          	add	s3,s3,a5
        for (uint32_t i = 0; i < RESULT_COUNT; ++i) {
     680:	00470713          	addi	a4,a4,4
     684:	fcc31ee3          	bne	t1,a2,660 <main+0x254>
    for (uint32_t test = 0; test < CASES; ++test) {
     688:	01412783          	lw	a5,20(sp)
     68c:	00178613          	addi	a2,a5,1
     690:	00400793          	li	a5,4
     694:	08f60463          	beq	a2,a5,71c <main+0x310>
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
     698:	00100793          	li	a5,1
     69c:	10f60063          	beq	a2,a5,79c <main+0x390>
    uint32_t state = UINT32_C(0x6432a567) + test;
     6a0:	01412703          	lw	a4,20(sp)
     6a4:	6432a7b7          	lui	a5,0x6432a
     6a8:	56878793          	addi	a5,a5,1384 # 6432a568 <__neorv32_rom_size+0x64326568>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6ac:	00196eb7          	lui	t4,0x196
     6b0:	3c6ef337          	lui	t1,0x3c6ef
    uint32_t state = UINT32_C(0x6432a567) + test;
     6b4:	00f707b3          	add	a5,a4,a5
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6b8:	60de8e93          	addi	t4,t4,1549 # 19660d <__neorv32_rom_size+0x19260d>
     6bc:	35f30313          	addi	t1,t1,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
    uint32_t state = UINT32_C(0x6432a567) + test;
     6c0:	000b8713          	mv	a4,s7
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6c4:	03d787b3          	mul	a5,a5,t4
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
     6c8:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6cc:	006787b3          	add	a5,a5,t1
    return (int8_t)((int32_t)(*state >> 24) - 128);
     6d0:	0187d693          	srli	a3,a5,0x18
     6d4:	f8068693          	addi	a3,a3,-128
        activations[i] = test == 0 ? -128 : test == 1 ? 0 : next_byte(&state);
     6d8:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
     6dc:	fe9714e3          	bne	a4,s1,6c4 <main+0x2b8>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     6e0:	00196eb7          	lui	t4,0x196
     6e4:	3c6ef337          	lui	t1,0x3c6ef
     6e8:	80000737          	lui	a4,0x80000
     6ec:	60de8e93          	addi	t4,t4,1549 # 19660d <__neorv32_rom_size+0x19260d>
     6f0:	35f30313          	addi	t1,t1,863 # 3c6ef35f <__neorv32_rom_size+0x3c6eb35f>
     6f4:	10070713          	addi	a4,a4,256 # 80000100 <weights>
     6f8:	03d787b3          	mul	a5,a5,t4
    for (uint32_t i = 0; i < WEIGHT_BYTES; ++i)
     6fc:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     700:	006787b3          	add	a5,a5,t1
    return (int8_t)((int32_t)(*state >> 24) - 128);
     704:	0187d693          	srli	a3,a5,0x18
     708:	f8068693          	addi	a3,a3,-128
        weights[i] = test < 2 ? 127 : next_byte(&state);
     70c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < WEIGHT_BYTES; ++i)
     710:	fee914e3          	bne	s2,a4,6f8 <main+0x2ec>
     714:	00c12a23          	sw	a2,20(sp)
     718:	df9ff06f          	j	510 <main+0x104>
        }
    }
    neorv32_uart0_printf("DF_RESULT,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     71c:	01012f03          	lw	t5,16(sp)
     720:	000025b7          	lui	a1,0x2
     724:	01c12623          	sw	t3,12(sp)
     728:	01e12423          	sw	t5,8(sp)
     72c:	000c0893          	mv	a7,s8
     730:	000b0813          	mv	a6,s6
     734:	00040793          	mv	a5,s0
     738:	94858593          	addi	a1,a1,-1720 # 1948 <__fini_array_end+0x14>
     73c:	00098713          	mv	a4,s3
     740:	08000693          	li	a3,128
     744:	fff50537          	lui	a0,0xfff50
     748:	01412223          	sw	s4,4(sp)
     74c:	01912023          	sw	s9,0(sp)
     750:	779000ef          	jal	16c8 <neorv32_uart_printf>
                         CASES, CASES * RESULT_COUNT, mismatches, sw, axi, load, wait, read, polls, hash);
    neorv32_gpio_port_set(UINT32_C(0x80000000));
     754:	80000537          	lui	a0,0x80000
     758:	140000ef          	jal	898 <neorv32_gpio_port_set>
    return mismatches != 0;
     75c:	01303533          	snez	a0,s3
}
     760:	05c12083          	lw	ra,92(sp)
     764:	05812403          	lw	s0,88(sp)
     768:	05412483          	lw	s1,84(sp)
     76c:	05012903          	lw	s2,80(sp)
     770:	04c12983          	lw	s3,76(sp)
     774:	04812a03          	lw	s4,72(sp)
     778:	04412a83          	lw	s5,68(sp)
     77c:	04012b03          	lw	s6,64(sp)
     780:	03c12b83          	lw	s7,60(sp)
     784:	03812c03          	lw	s8,56(sp)
     788:	03412c83          	lw	s9,52(sp)
     78c:	03012d03          	lw	s10,48(sp)
     790:	02c12d83          	lw	s11,44(sp)
     794:	06010113          	addi	sp,sp,96
     798:	00008067          	ret
    for (uint32_t test = 0; test < CASES; ++test) {
     79c:	000a8793          	mv	a5,s5
     7a0:	000b0713          	mv	a4,s6
     7a4:	00040a93          	mv	s5,s0
     7a8:	000a0b13          	mv	s6,s4
     7ac:	00078413          	mv	s0,a5
     7b0:	00070a13          	mv	s4,a4
     7b4:	000b8793          	mv	a5,s7
        activations[i] = test == 0 ? -128 : test == 1 ? 0 : next_byte(&state);
     7b8:	0007a023          	sw	zero,0(a5)
    for (uint32_t i = 0; i < ACTIVATION_BYTES; ++i)
     7bc:	00478793          	addi	a5,a5,4
     7c0:	fe979ce3          	bne	a5,s1,7b8 <main+0x3ac>
        activations[i] = test == 0 ? -128 : test == 1 ? 0 : next_byte(&state);
     7c4:	00c12a23          	sw	a2,20(sp)
     7c8:	d15ff06f          	j	4dc <main+0xd0>
            neorv32_uart0_puts("DF_ERROR,TIMEOUT\n");
     7cc:	000025b7          	lui	a1,0x2
     7d0:	93458593          	addi	a1,a1,-1740 # 1934 <__fini_array_end>
     7d4:	fff50537          	lui	a0,0xfff50
     7d8:	2fd000ef          	jal	12d4 <neorv32_uart_puts>
            neorv32_gpio_port_set(UINT32_C(0x80000000));
     7dc:	80000537          	lui	a0,0x80000
     7e0:	0b8000ef          	jal	898 <neorv32_gpio_port_set>
            return 1;
     7e4:	00100513          	li	a0,1
     7e8:	f79ff06f          	j	760 <main+0x354>

000007ec <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     7ec:	000027b7          	lui	a5,0x2
     7f0:	97478793          	addi	a5,a5,-1676 # 1974 <__fini_array_end+0x40>
     7f4:	0047a683          	lw	a3,4(a5)
     7f8:	0087a703          	lw	a4,8(a5)
     7fc:	0007a803          	lw	a6,0(a5)
     800:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     804:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     808:	00d12823          	sw	a3,16(sp)
     80c:	00e12a23          	sw	a4,20(sp)
     810:	00f12c23          	sw	a5,24(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     814:	00012e23          	sw	zero,28(sp)
     818:	02012023          	sw	zero,32(sp)
     81c:	02012223          	sw	zero,36(sp)
     820:	02012423          	sw	zero,40(sp)
     824:	02012623          	sw	zero,44(sp)
     828:	02012823          	sw	zero,48(sp)
     82c:	02012a23          	sw	zero,52(sp)
     830:	02012c23          	sw	zero,56(sp)
     834:	02012e23          	sw	zero,60(sp)
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     838:	01012623          	sw	a6,12(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     83c:	ffe60693          	addi	a3,a2,-2
     840:	00e00793          	li	a5,14
     844:	03f10713          	addi	a4,sp,63
     848:	04d7e263          	bltu	a5,a3,88c <neorv32_aux_itoa+0xa0>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     84c:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     850:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     854:	00058693          	mv	a3,a1
    num /= base;
     858:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     85c:	00f107b3          	add	a5,sp,a5
     860:	00c7c783          	lbu	a5,12(a5)
     864:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     868:	fec6f2e3          	bgeu	a3,a2,84c <neorv32_aux_itoa+0x60>
     86c:	01c10793          	addi	a5,sp,28

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     870:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     874:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     878:	00070663          	beqz	a4,884 <neorv32_aux_itoa+0x98>
      *buffer = tmp[i];
     87c:	00e50023          	sb	a4,0(a0) # 80000000 <result>
      buffer++;
     880:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     884:	04010713          	addi	a4,sp,64
     888:	fef714e3          	bne	a4,a5,870 <neorv32_aux_itoa+0x84>
    }
  }

  // terminate result string
  *buffer = '\0';
     88c:	00050023          	sb	zero,0(a0)
}
     890:	04010113          	addi	sp,sp,64
     894:	00008067          	ret

00000898 <neorv32_gpio_port_set>:
 * Set complete GPIO output port.
 * @param[in] pin_mask New output port value (32-bit).
 **************************************************************************/
void neorv32_gpio_port_set(uint32_t pin_mask) {

  NEORV32_GPIO->PORT_OUT = pin_mask;
     898:	fffc07b7          	lui	a5,0xfffc0
     89c:	00a7a223          	sw	a0,4(a5) # fffc0004 <__crt0_stack_top+0x7ffbe004>
}
     8a0:	00008067          	ret

000008a4 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     8a4:	34011073          	csrw	mscratch,sp
     8a8:	f8010113          	addi	sp,sp,-128
     8ac:	00112223          	sw	ra,4(sp)
     8b0:	340110f3          	csrrw	ra,mscratch,sp
     8b4:	00112423          	sw	ra,8(sp)
     8b8:	00312623          	sw	gp,12(sp)
     8bc:	00412823          	sw	tp,16(sp)
     8c0:	00512a23          	sw	t0,20(sp)
     8c4:	00612c23          	sw	t1,24(sp)
     8c8:	00712e23          	sw	t2,28(sp)
     8cc:	02812023          	sw	s0,32(sp)
     8d0:	02912223          	sw	s1,36(sp)
     8d4:	02a12423          	sw	a0,40(sp)
     8d8:	02b12623          	sw	a1,44(sp)
     8dc:	02c12823          	sw	a2,48(sp)
     8e0:	02d12a23          	sw	a3,52(sp)
     8e4:	02e12c23          	sw	a4,56(sp)
     8e8:	02f12e23          	sw	a5,60(sp)
     8ec:	05012023          	sw	a6,64(sp)
     8f0:	05112223          	sw	a7,68(sp)
     8f4:	05212423          	sw	s2,72(sp)
     8f8:	05312623          	sw	s3,76(sp)
     8fc:	05412823          	sw	s4,80(sp)
     900:	05512a23          	sw	s5,84(sp)
     904:	05612c23          	sw	s6,88(sp)
     908:	05712e23          	sw	s7,92(sp)
     90c:	07812023          	sw	s8,96(sp)
     910:	07912223          	sw	s9,100(sp)
     914:	07a12423          	sw	s10,104(sp)
     918:	07b12623          	sw	s11,108(sp)
     91c:	07c12823          	sw	t3,112(sp)
     920:	07d12a23          	sw	t4,116(sp)
     924:	07e12c23          	sw	t5,120(sp)
     928:	07f12e23          	sw	t6,124(sp)
     92c:	34202573          	csrr	a0,mcause
     930:	01855593          	srli	a1,a0,0x18
     934:	01f57613          	andi	a2,a0,31
     938:	00261613          	slli	a2,a2,0x2
     93c:	00b60633          	add	a2,a2,a1
     940:	b1018513          	addi	a0,gp,-1264 # 80000310 <__neorv32_rte_vector_lut>
     944:	00a60633          	add	a2,a2,a0
     948:	00062603          	lw	a2,0(a2)
     94c:	000600e7          	jalr	a2
     950:	34202573          	csrr	a0,mcause
     954:	00054c63          	bltz	a0,96c <__neorv32_rte_core+0xc8>
     958:	00100593          	li	a1,1
     95c:	00b50863          	beq	a0,a1,96c <__neorv32_rte_core+0xc8>
     960:	341025f3          	csrr	a1,mepc
     964:	00458513          	addi	a0,a1,4
     968:	34151073          	csrw	mepc,a0
     96c:	00412083          	lw	ra,4(sp)
     970:	00c12183          	lw	gp,12(sp)
     974:	01012203          	lw	tp,16(sp)
     978:	01412283          	lw	t0,20(sp)
     97c:	01812303          	lw	t1,24(sp)
     980:	01c12383          	lw	t2,28(sp)
     984:	02012403          	lw	s0,32(sp)
     988:	02412483          	lw	s1,36(sp)
     98c:	02812503          	lw	a0,40(sp)
     990:	02c12583          	lw	a1,44(sp)
     994:	03012603          	lw	a2,48(sp)
     998:	03412683          	lw	a3,52(sp)
     99c:	03812703          	lw	a4,56(sp)
     9a0:	03c12783          	lw	a5,60(sp)
     9a4:	04012803          	lw	a6,64(sp)
     9a8:	04412883          	lw	a7,68(sp)
     9ac:	04812903          	lw	s2,72(sp)
     9b0:	04c12983          	lw	s3,76(sp)
     9b4:	05012a03          	lw	s4,80(sp)
     9b8:	05412a83          	lw	s5,84(sp)
     9bc:	05812b03          	lw	s6,88(sp)
     9c0:	05c12b83          	lw	s7,92(sp)
     9c4:	06012c03          	lw	s8,96(sp)
     9c8:	06412c83          	lw	s9,100(sp)
     9cc:	06812d03          	lw	s10,104(sp)
     9d0:	06c12d83          	lw	s11,108(sp)
     9d4:	07012e03          	lw	t3,112(sp)
     9d8:	07412e83          	lw	t4,116(sp)
     9dc:	07812f03          	lw	t5,120(sp)
     9e0:	07c12f83          	lw	t6,124(sp)
     9e4:	00812103          	lw	sp,8(sp)
     9e8:	30200073          	mret

000009ec <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
     9ec:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9f0:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
     9f4:	02112e23          	sw	ra,60(sp)
     9f8:	02812c23          	sw	s0,56(sp)
     9fc:	02912a23          	sw	s1,52(sp)
     a00:	03212823          	sw	s2,48(sp)
     a04:	03312623          	sw	s3,44(sp)
     a08:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a0c:	7ec000ef          	jal	11f8 <neorv32_uart_available>
     a10:	0c051463          	bnez	a0,ad8 <__neorv32_rte_panic+0xec>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     a14:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     a18:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a1c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     a20:	08078e63          	beqz	a5,abc <__neorv32_rte_panic+0xd0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a24:	7d4000ef          	jal	11f8 <neorv32_uart_available>
     a28:	0c051263          	bnez	a0,aec <__neorv32_rte_panic+0x100>
     a2c:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     a30:	00b7d713          	srli	a4,a5,0xb
     a34:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a38:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     a3c:	04070263          	beqz	a4,a80 <__neorv32_rte_panic+0x94>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a40:	7b8000ef          	jal	11f8 <neorv32_uart_available>
     a44:	0a051e63          	bnez	a0,b00 <__neorv32_rte_panic+0x114>
     a48:	34202973          	csrr	s2,mcause
  switch (cause) {
     a4c:	00b00793          	li	a5,11
     a50:	0527fa63          	bgeu	a5,s2,aa4 <__neorv32_rte_panic+0xb8>
     a54:	800007b7          	lui	a5,0x80000
     a58:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_rom_size+0x7fffbffd>
     a5c:	00f907b3          	add	a5,s2,a5
     a60:	01c00713          	li	a4,28
     a64:	0af76863          	bltu	a4,a5,b14 <__neorv32_rte_panic+0x128>
     a68:	00002737          	lui	a4,0x2
     a6c:	00279793          	slli	a5,a5,0x2
     a70:	cac70713          	addi	a4,a4,-852 # 1cac <__fini_array_end+0x378>
     a74:	00e787b3          	add	a5,a5,a4
     a78:	0007a783          	lw	a5,0(a5)
     a7c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a80:	778000ef          	jal	11f8 <neorv32_uart_available>
     a84:	fc0502e3          	beqz	a0,a48 <__neorv32_rte_panic+0x5c>
    neorv32_uart_puts(NEORV32_UART0, s);
     a88:	000025b7          	lui	a1,0x2
     a8c:	9b858593          	addi	a1,a1,-1608 # 19b8 <__fini_array_end+0x84>
     a90:	fff50537          	lui	a0,0xfff50
     a94:	041000ef          	jal	12d4 <neorv32_uart_puts>
     a98:	34202973          	csrr	s2,mcause
  switch (cause) {
     a9c:	00b00793          	li	a5,11
     aa0:	fb27eae3          	bltu	a5,s2,a54 <__neorv32_rte_panic+0x68>
     aa4:	00002737          	lui	a4,0x2
     aa8:	d2070713          	addi	a4,a4,-736 # 1d20 <__fini_array_end+0x3ec>
     aac:	00291793          	slli	a5,s2,0x2
     ab0:	00e787b3          	add	a5,a5,a4
     ab4:	0007a783          	lw	a5,0(a5)
     ab8:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     abc:	73c000ef          	jal	11f8 <neorv32_uart_available>
     ac0:	f60506e3          	beqz	a0,a2c <__neorv32_rte_panic+0x40>
    neorv32_uart_puts(NEORV32_UART0, s);
     ac4:	000025b7          	lui	a1,0x2
     ac8:	9ac58593          	addi	a1,a1,-1620 # 19ac <__fini_array_end+0x78>
     acc:	fff50537          	lui	a0,0xfff50
     ad0:	005000ef          	jal	12d4 <neorv32_uart_puts>
     ad4:	f59ff06f          	j	a2c <__neorv32_rte_panic+0x40>
     ad8:	000025b7          	lui	a1,0x2
     adc:	98858593          	addi	a1,a1,-1656 # 1988 <__fini_array_end+0x54>
     ae0:	fff50537          	lui	a0,0xfff50
     ae4:	7f0000ef          	jal	12d4 <neorv32_uart_puts>
     ae8:	f2dff06f          	j	a14 <__neorv32_rte_panic+0x28>
     aec:	000025b7          	lui	a1,0x2
     af0:	9a458593          	addi	a1,a1,-1628 # 19a4 <__fini_array_end+0x70>
     af4:	fff50537          	lui	a0,0xfff50
     af8:	7dc000ef          	jal	12d4 <neorv32_uart_puts>
     afc:	f31ff06f          	j	a2c <__neorv32_rte_panic+0x40>
     b00:	000025b7          	lui	a1,0x2
     b04:	9b458593          	addi	a1,a1,-1612 # 19b4 <__fini_array_end+0x80>
     b08:	fff50537          	lui	a0,0xfff50
     b0c:	7c8000ef          	jal	12d4 <neorv32_uart_puts>
     b10:	f39ff06f          	j	a48 <__neorv32_rte_panic+0x5c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b14:	fff50537          	lui	a0,0xfff50
     b18:	6e0000ef          	jal	11f8 <neorv32_uart_available>
     b1c:	62051a63          	bnez	a0,1150 <__neorv32_rte_panic_halt+0x480>
  const char hex[] = "0123456789ABCDEF";
     b20:	00002437          	lui	s0,0x2
     b24:	c9840413          	addi	s0,s0,-872 # 1c98 <__fini_array_end+0x364>
     b28:	00042583          	lw	a1,0(s0)
     b2c:	00442603          	lw	a2,4(s0)
     b30:	00842683          	lw	a3,8(s0)
     b34:	00c42703          	lw	a4,12(s0)
     b38:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b3c:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     b40:	00b12623          	sw	a1,12(sp)
     b44:	00c12823          	sw	a2,16(sp)
     b48:	00d12a23          	sw	a3,20(sp)
     b4c:	00e12c23          	sw	a4,24(sp)
     b50:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b54:	6a4000ef          	jal	11f8 <neorv32_uart_available>
     b58:	50051a63          	bnez	a0,106c <__neorv32_rte_panic_halt+0x39c>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     b5c:	00100993          	li	s3,1
     b60:	0480006f          	j	ba8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b64:	fff50537          	lui	a0,0xfff50
     b68:	00002437          	lui	s0,0x2
     b6c:	68c000ef          	jal	11f8 <neorv32_uart_available>
     b70:	c9840413          	addi	s0,s0,-872 # 1c98 <__fini_array_end+0x364>
     b74:	fe0504e3          	beqz	a0,b5c <__neorv32_rte_panic+0x170>
    neorv32_uart_puts(NEORV32_UART0, s);
     b78:	000025b7          	lui	a1,0x2
     b7c:	9ec58593          	addi	a1,a1,-1556 # 19ec <__fini_array_end+0xb8>
     b80:	fff50537          	lui	a0,0xfff50
     b84:	750000ef          	jal	12d4 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     b88:	00100993          	li	s3,1
     b8c:	01c0006f          	j	ba8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b90:	fff50537          	lui	a0,0xfff50
     b94:	664000ef          	jal	11f8 <neorv32_uart_available>
     b98:	5e051063          	bnez	a0,1178 <__neorv32_rte_panic_halt+0x4a8>
     b9c:	00002437          	lui	s0,0x2
     ba0:	c9840413          	addi	s0,s0,-872 # 1c98 <__fini_array_end+0x364>
  uint32_t fatal = 0;
     ba4:	00000993          	li	s3,0
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ba8:	fff50537          	lui	a0,0xfff50
     bac:	64c000ef          	jal	11f8 <neorv32_uart_available>
     bb0:	56051263          	bnez	a0,1114 <__neorv32_rte_panic_halt+0x444>
     bb4:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
     bb8:	00042583          	lw	a1,0(s0)
     bbc:	00442603          	lw	a2,4(s0)
     bc0:	00842683          	lw	a3,8(s0)
     bc4:	00c42703          	lw	a4,12(s0)
     bc8:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bcc:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     bd0:	00b12623          	sw	a1,12(sp)
     bd4:	00c12823          	sw	a2,16(sp)
     bd8:	00d12a23          	sw	a3,20(sp)
     bdc:	00e12c23          	sw	a4,24(sp)
     be0:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     be4:	614000ef          	jal	11f8 <neorv32_uart_available>
     be8:	4e051063          	bnez	a0,10c8 <__neorv32_rte_panic_halt+0x3f8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bec:	fff50537          	lui	a0,0xfff50
     bf0:	608000ef          	jal	11f8 <neorv32_uart_available>
     bf4:	4c051063          	bnez	a0,10b4 <__neorv32_rte_panic_halt+0x3e4>
     bf8:	343024f3          	csrr	s1,mtval
  const char hex[] = "0123456789ABCDEF";
     bfc:	00042583          	lw	a1,0(s0)
     c00:	00442603          	lw	a2,4(s0)
     c04:	00842683          	lw	a3,8(s0)
     c08:	00c42703          	lw	a4,12(s0)
     c0c:	01044783          	lbu	a5,16(s0)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c10:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     c14:	00b12623          	sw	a1,12(sp)
     c18:	00c12823          	sw	a2,16(sp)
     c1c:	00d12a23          	sw	a3,20(sp)
     c20:	00e12c23          	sw	a4,24(sp)
     c24:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c28:	5d0000ef          	jal	11f8 <neorv32_uart_available>
     c2c:	02051c63          	bnez	a0,c64 <__neorv32_rte_panic+0x278>
  if (((int32_t)cause) < 0) { // is interrupt
     c30:	06094c63          	bltz	s2,ca8 <__neorv32_rte_panic+0x2bc>
  if (fatal) {
     c34:	08099863          	bnez	s3,cc4 <__neorv32_rte_panic+0x2d8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c38:	fff50537          	lui	a0,0xfff50
     c3c:	5bc000ef          	jal	11f8 <neorv32_uart_available>
     c40:	0a051263          	bnez	a0,ce4 <__neorv32_rte_panic_halt+0x14>
}
     c44:	03c12083          	lw	ra,60(sp)
     c48:	03812403          	lw	s0,56(sp)
     c4c:	03412483          	lw	s1,52(sp)
     c50:	03012903          	lw	s2,48(sp)
     c54:	02c12983          	lw	s3,44(sp)
     c58:	02812a03          	lw	s4,40(sp)
     c5c:	04010113          	addi	sp,sp,64
     c60:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
     c64:	03000593          	li	a1,48
     c68:	fff50537          	lui	a0,0xfff50
     c6c:	654000ef          	jal	12c0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     c70:	07800593          	li	a1,120
     c74:	fff50537          	lui	a0,0xfff50
     c78:	648000ef          	jal	12c0 <neorv32_uart_putc>
     c7c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     c80:	ffc00a13          	li	s4,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     c84:	0084d7b3          	srl	a5,s1,s0
     c88:	00f7f793          	andi	a5,a5,15
     c8c:	00f107b3          	add	a5,sp,a5
     c90:	00c7c583          	lbu	a1,12(a5)
     c94:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     c98:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     c9c:	624000ef          	jal	12c0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     ca0:	ff4412e3          	bne	s0,s4,c84 <__neorv32_rte_panic+0x298>
  if (((int32_t)cause) < 0) { // is interrupt
     ca4:	f80958e3          	bgez	s2,c34 <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ca8:	fff50537          	lui	a0,0xfff50
     cac:	54c000ef          	jal	11f8 <neorv32_uart_available>
     cb0:	48051663          	bnez	a0,113c <__neorv32_rte_panic_halt+0x46c>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
     cb4:	00100793          	li	a5,1
     cb8:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     cbc:	3047b073          	csrc	mie,a5
  if (fatal) {
     cc0:	f6098ce3          	beqz	s3,c38 <__neorv32_rte_panic+0x24c>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cc4:	fff50537          	lui	a0,0xfff50
     cc8:	530000ef          	jal	11f8 <neorv32_uart_available>
     ccc:	44051e63          	bnez	a0,1128 <__neorv32_rte_panic_halt+0x458>

00000cd0 <__neorv32_rte_panic_halt>:
    asm volatile (
     cd0:	10500073          	wfi
     cd4:	ffdff06f          	j	cd0 <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cd8:	fff50537          	lui	a0,0xfff50
     cdc:	51c000ef          	jal	11f8 <neorv32_uart_available>
     ce0:	f60502e3          	beqz	a0,c44 <__neorv32_rte_panic+0x258>
}
     ce4:	03812403          	lw	s0,56(sp)
     ce8:	03c12083          	lw	ra,60(sp)
     cec:	03412483          	lw	s1,52(sp)
     cf0:	03012903          	lw	s2,48(sp)
     cf4:	02c12983          	lw	s3,44(sp)
     cf8:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
     cfc:	000025b7          	lui	a1,0x2
     d00:	c7c58593          	addi	a1,a1,-900 # 1c7c <__fini_array_end+0x348>
     d04:	fff50537          	lui	a0,0xfff50
}
     d08:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
     d0c:	5c80006f          	j	12d4 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d10:	fff50537          	lui	a0,0xfff50
     d14:	4e4000ef          	jal	11f8 <neorv32_uart_available>
     d18:	44051663          	bnez	a0,1164 <__neorv32_rte_panic_halt+0x494>
     d1c:	00002437          	lui	s0,0x2
     d20:	c9840413          	addi	s0,s0,-872 # 1c98 <__fini_array_end+0x364>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     d24:	00090993          	mv	s3,s2
     d28:	e81ff06f          	j	ba8 <__neorv32_rte_panic+0x1bc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d2c:	fff50537          	lui	a0,0xfff50
     d30:	4c8000ef          	jal	11f8 <neorv32_uart_available>
     d34:	e60504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     d38:	000025b7          	lui	a1,0x2
     d3c:	a5058593          	addi	a1,a1,-1456 # 1a50 <__fini_array_end+0x11c>
     d40:	fff50537          	lui	a0,0xfff50
     d44:	590000ef          	jal	12d4 <neorv32_uart_puts>
     d48:	e55ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d4c:	fff50537          	lui	a0,0xfff50
     d50:	4a8000ef          	jal	11f8 <neorv32_uart_available>
     d54:	e40504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     d58:	000025b7          	lui	a1,0x2
     d5c:	a2458593          	addi	a1,a1,-1500 # 1a24 <__fini_array_end+0xf0>
     d60:	fff50537          	lui	a0,0xfff50
     d64:	570000ef          	jal	12d4 <neorv32_uart_puts>
     d68:	e35ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d6c:	fff50537          	lui	a0,0xfff50
     d70:	488000ef          	jal	11f8 <neorv32_uart_available>
     d74:	e20504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     d78:	000025b7          	lui	a1,0x2
     d7c:	a3c58593          	addi	a1,a1,-1476 # 1a3c <__fini_array_end+0x108>
     d80:	fff50537          	lui	a0,0xfff50
     d84:	550000ef          	jal	12d4 <neorv32_uart_puts>
     d88:	e15ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d8c:	fff50537          	lui	a0,0xfff50
     d90:	468000ef          	jal	11f8 <neorv32_uart_available>
     d94:	e00504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     d98:	000025b7          	lui	a1,0x2
     d9c:	a0c58593          	addi	a1,a1,-1524 # 1a0c <__fini_array_end+0xd8>
     da0:	fff50537          	lui	a0,0xfff50
     da4:	530000ef          	jal	12d4 <neorv32_uart_puts>
     da8:	df5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dac:	fff50537          	lui	a0,0xfff50
     db0:	448000ef          	jal	11f8 <neorv32_uart_available>
     db4:	de0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     db8:	000025b7          	lui	a1,0x2
     dbc:	a8058593          	addi	a1,a1,-1408 # 1a80 <__fini_array_end+0x14c>
     dc0:	fff50537          	lui	a0,0xfff50
     dc4:	510000ef          	jal	12d4 <neorv32_uart_puts>
     dc8:	dd5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dcc:	fff50537          	lui	a0,0xfff50
     dd0:	428000ef          	jal	11f8 <neorv32_uart_available>
     dd4:	dc0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     dd8:	000025b7          	lui	a1,0x2
     ddc:	aa058593          	addi	a1,a1,-1376 # 1aa0 <__fini_array_end+0x16c>
     de0:	fff50537          	lui	a0,0xfff50
     de4:	4f0000ef          	jal	12d4 <neorv32_uart_puts>
     de8:	db5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dec:	fff50537          	lui	a0,0xfff50
     df0:	408000ef          	jal	11f8 <neorv32_uart_available>
     df4:	da0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     df8:	000025b7          	lui	a1,0x2
     dfc:	a6c58593          	addi	a1,a1,-1428 # 1a6c <__fini_array_end+0x138>
     e00:	fff50537          	lui	a0,0xfff50
     e04:	4d0000ef          	jal	12d4 <neorv32_uart_puts>
     e08:	d95ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e0c:	fff50537          	lui	a0,0xfff50
     e10:	3e8000ef          	jal	11f8 <neorv32_uart_available>
     e14:	d80504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     e18:	000025b7          	lui	a1,0x2
     e1c:	aec58593          	addi	a1,a1,-1300 # 1aec <__fini_array_end+0x1b8>
     e20:	fff50537          	lui	a0,0xfff50
     e24:	4b0000ef          	jal	12d4 <neorv32_uart_puts>
     e28:	d75ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e2c:	fff50537          	lui	a0,0xfff50
     e30:	3c8000ef          	jal	11f8 <neorv32_uart_available>
     e34:	d60504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     e38:	000025b7          	lui	a1,0x2
     e3c:	ad858593          	addi	a1,a1,-1320 # 1ad8 <__fini_array_end+0x1a4>
     e40:	fff50537          	lui	a0,0xfff50
     e44:	490000ef          	jal	12d4 <neorv32_uart_puts>
     e48:	d55ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
     e4c:	fff50537          	lui	a0,0xfff50
     e50:	3a8000ef          	jal	11f8 <neorv32_uart_available>
     e54:	d40504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
     e58:	000025b7          	lui	a1,0x2
     e5c:	c0058593          	addi	a1,a1,-1024 # 1c00 <__fini_array_end+0x2cc>
     e60:	fff50537          	lui	a0,0xfff50
     e64:	470000ef          	jal	12d4 <neorv32_uart_puts>
     e68:	d35ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e6c:	fff50537          	lui	a0,0xfff50
     e70:	388000ef          	jal	11f8 <neorv32_uart_available>
     e74:	d20504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     e78:	000025b7          	lui	a1,0x2
     e7c:	b2858593          	addi	a1,a1,-1240 # 1b28 <__fini_array_end+0x1f4>
     e80:	fff50537          	lui	a0,0xfff50
     e84:	450000ef          	jal	12d4 <neorv32_uart_puts>
     e88:	d15ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e8c:	fff50537          	lui	a0,0xfff50
     e90:	368000ef          	jal	11f8 <neorv32_uart_available>
     e94:	d00504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     e98:	000025b7          	lui	a1,0x2
     e9c:	bf058593          	addi	a1,a1,-1040 # 1bf0 <__fini_array_end+0x2bc>
     ea0:	fff50537          	lui	a0,0xfff50
     ea4:	430000ef          	jal	12d4 <neorv32_uart_puts>
     ea8:	cf5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     eac:	fff50537          	lui	a0,0xfff50
     eb0:	348000ef          	jal	11f8 <neorv32_uart_available>
     eb4:	ce0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     eb8:	000025b7          	lui	a1,0x2
     ebc:	b1858593          	addi	a1,a1,-1256 # 1b18 <__fini_array_end+0x1e4>
     ec0:	fff50537          	lui	a0,0xfff50
     ec4:	410000ef          	jal	12d4 <neorv32_uart_puts>
     ec8:	cd5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ecc:	fff50537          	lui	a0,0xfff50
     ed0:	328000ef          	jal	11f8 <neorv32_uart_available>
     ed4:	cc0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ed8:	000025b7          	lui	a1,0x2
     edc:	b0458593          	addi	a1,a1,-1276 # 1b04 <__fini_array_end+0x1d0>
     ee0:	fff50537          	lui	a0,0xfff50
     ee4:	3f0000ef          	jal	12d4 <neorv32_uart_puts>
     ee8:	cb5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     eec:	fff50537          	lui	a0,0xfff50
     ef0:	308000ef          	jal	11f8 <neorv32_uart_available>
     ef4:	ca0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ef8:	000025b7          	lui	a1,0x2
     efc:	bdc58593          	addi	a1,a1,-1060 # 1bdc <__fini_array_end+0x2a8>
     f00:	fff50537          	lui	a0,0xfff50
     f04:	3d0000ef          	jal	12d4 <neorv32_uart_puts>
     f08:	c95ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     f0c:	fff50537          	lui	a0,0xfff50
     f10:	2e8000ef          	jal	11f8 <neorv32_uart_available>
     f14:	c80504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     f18:	000025b7          	lui	a1,0x2
     f1c:	bcc58593          	addi	a1,a1,-1076 # 1bcc <__fini_array_end+0x298>
     f20:	fff50537          	lui	a0,0xfff50
     f24:	3b0000ef          	jal	12d4 <neorv32_uart_puts>
     f28:	c75ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     f2c:	fff50537          	lui	a0,0xfff50
     f30:	2c8000ef          	jal	11f8 <neorv32_uart_available>
     f34:	c60504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     f38:	000025b7          	lui	a1,0x2
     f3c:	bbc58593          	addi	a1,a1,-1092 # 1bbc <__fini_array_end+0x288>
     f40:	fff50537          	lui	a0,0xfff50
     f44:	390000ef          	jal	12d4 <neorv32_uart_puts>
     f48:	c55ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     f4c:	fff50537          	lui	a0,0xfff50
     f50:	2a8000ef          	jal	11f8 <neorv32_uart_available>
     f54:	c40504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     f58:	000025b7          	lui	a1,0x2
     f5c:	bac58593          	addi	a1,a1,-1108 # 1bac <__fini_array_end+0x278>
     f60:	fff50537          	lui	a0,0xfff50
     f64:	370000ef          	jal	12d4 <neorv32_uart_puts>
     f68:	c35ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     f6c:	fff50537          	lui	a0,0xfff50
     f70:	288000ef          	jal	11f8 <neorv32_uart_available>
     f74:	c20504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     f78:	000025b7          	lui	a1,0x2
     f7c:	b9c58593          	addi	a1,a1,-1124 # 1b9c <__fini_array_end+0x268>
     f80:	fff50537          	lui	a0,0xfff50
     f84:	350000ef          	jal	12d4 <neorv32_uart_puts>
     f88:	c15ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     f8c:	fff50537          	lui	a0,0xfff50
     f90:	268000ef          	jal	11f8 <neorv32_uart_available>
     f94:	c00504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     f98:	000025b7          	lui	a1,0x2
     f9c:	b8c58593          	addi	a1,a1,-1140 # 1b8c <__fini_array_end+0x258>
     fa0:	fff50537          	lui	a0,0xfff50
     fa4:	330000ef          	jal	12d4 <neorv32_uart_puts>
     fa8:	bf5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     fac:	fff50537          	lui	a0,0xfff50
     fb0:	248000ef          	jal	11f8 <neorv32_uart_available>
     fb4:	be0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     fb8:	000025b7          	lui	a1,0x2
     fbc:	b7c58593          	addi	a1,a1,-1156 # 1b7c <__fini_array_end+0x248>
     fc0:	fff50537          	lui	a0,0xfff50
     fc4:	310000ef          	jal	12d4 <neorv32_uart_puts>
     fc8:	bd5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     fcc:	fff50537          	lui	a0,0xfff50
     fd0:	228000ef          	jal	11f8 <neorv32_uart_available>
     fd4:	bc0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     fd8:	000025b7          	lui	a1,0x2
     fdc:	b6c58593          	addi	a1,a1,-1172 # 1b6c <__fini_array_end+0x238>
     fe0:	fff50537          	lui	a0,0xfff50
     fe4:	2f0000ef          	jal	12d4 <neorv32_uart_puts>
     fe8:	bb5ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     fec:	fff50537          	lui	a0,0xfff50
     ff0:	208000ef          	jal	11f8 <neorv32_uart_available>
     ff4:	ba0504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
     ff8:	000025b7          	lui	a1,0x2
     ffc:	b5858593          	addi	a1,a1,-1192 # 1b58 <__fini_array_end+0x224>
    1000:	fff50537          	lui	a0,0xfff50
    1004:	2d0000ef          	jal	12d4 <neorv32_uart_puts>
    1008:	b95ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    100c:	fff50537          	lui	a0,0xfff50
    1010:	1e8000ef          	jal	11f8 <neorv32_uart_available>
    1014:	b80504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1018:	000025b7          	lui	a1,0x2
    101c:	b4858593          	addi	a1,a1,-1208 # 1b48 <__fini_array_end+0x214>
    1020:	fff50537          	lui	a0,0xfff50
    1024:	2b0000ef          	jal	12d4 <neorv32_uart_puts>
    1028:	b75ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    102c:	fff50537          	lui	a0,0xfff50
    1030:	1c8000ef          	jal	11f8 <neorv32_uart_available>
    1034:	b60504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1038:	000025b7          	lui	a1,0x2
    103c:	b3858593          	addi	a1,a1,-1224 # 1b38 <__fini_array_end+0x204>
    1040:	fff50537          	lui	a0,0xfff50
    1044:	290000ef          	jal	12d4 <neorv32_uart_puts>
    1048:	b55ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
    104c:	fff50537          	lui	a0,0xfff50
    1050:	1a8000ef          	jal	11f8 <neorv32_uart_available>
    1054:	b40504e3          	beqz	a0,b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_puts(NEORV32_UART0, s);
    1058:	000025b7          	lui	a1,0x2
    105c:	ac058593          	addi	a1,a1,-1344 # 1ac0 <__fini_array_end+0x18c>
    1060:	fff50537          	lui	a0,0xfff50
    1064:	270000ef          	jal	12d4 <neorv32_uart_puts>
    1068:	b35ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>
    neorv32_uart_putc(NEORV32_UART0, '0');
    106c:	03000593          	li	a1,48
    1070:	fff50537          	lui	a0,0xfff50
    1074:	24c000ef          	jal	12c0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    1078:	07800593          	li	a1,120
    107c:	fff50537          	lui	a0,0xfff50
    1080:	240000ef          	jal	12c0 <neorv32_uart_putc>
    1084:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    1088:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    108c:	009957b3          	srl	a5,s2,s1
    1090:	00f7f793          	andi	a5,a5,15
    1094:	00f107b3          	add	a5,sp,a5
    1098:	00c7c583          	lbu	a1,12(a5)
    109c:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    10a0:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    10a4:	21c000ef          	jal	12c0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    10a8:	ff3492e3          	bne	s1,s3,108c <__neorv32_rte_panic_halt+0x3bc>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
    10ac:	00100993          	li	s3,1
    10b0:	af9ff06f          	j	ba8 <__neorv32_rte_panic+0x1bc>
    neorv32_uart_puts(NEORV32_UART0, s);
    10b4:	000025b7          	lui	a1,0x2
    10b8:	c2c58593          	addi	a1,a1,-980 # 1c2c <__fini_array_end+0x2f8>
    10bc:	fff50537          	lui	a0,0xfff50
    10c0:	214000ef          	jal	12d4 <neorv32_uart_puts>
    10c4:	b35ff06f          	j	bf8 <__neorv32_rte_panic+0x20c>
    neorv32_uart_putc(NEORV32_UART0, '0');
    10c8:	03000593          	li	a1,48
    10cc:	fff50537          	lui	a0,0xfff50
    10d0:	03512223          	sw	s5,36(sp)
    10d4:	1ec000ef          	jal	12c0 <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
    10d8:	07800593          	li	a1,120
    10dc:	fff50537          	lui	a0,0xfff50
    10e0:	1e0000ef          	jal	12c0 <neorv32_uart_putc>
    10e4:	01c00493          	li	s1,28
    for (i=0; i<8; i++) {
    10e8:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    10ec:	009a57b3          	srl	a5,s4,s1
    10f0:	00f7f793          	andi	a5,a5,15
    10f4:	00f107b3          	add	a5,sp,a5
    10f8:	00c7c583          	lbu	a1,12(a5)
    10fc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
    1100:	ffc48493          	addi	s1,s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
    1104:	1bc000ef          	jal	12c0 <neorv32_uart_putc>
    for (i=0; i<8; i++) {
    1108:	ff5492e3          	bne	s1,s5,10ec <__neorv32_rte_panic_halt+0x41c>
    110c:	02412a83          	lw	s5,36(sp)
    1110:	addff06f          	j	bec <__neorv32_rte_panic+0x200>
    neorv32_uart_puts(NEORV32_UART0, s);
    1114:	000025b7          	lui	a1,0x2
    1118:	c2458593          	addi	a1,a1,-988 # 1c24 <__fini_array_end+0x2f0>
    111c:	fff50537          	lui	a0,0xfff50
    1120:	1b4000ef          	jal	12d4 <neorv32_uart_puts>
    1124:	a91ff06f          	j	bb4 <__neorv32_rte_panic+0x1c8>
    1128:	000025b7          	lui	a1,0x2
    112c:	c4c58593          	addi	a1,a1,-948 # 1c4c <__fini_array_end+0x318>
    1130:	fff50537          	lui	a0,0xfff50
    1134:	1a0000ef          	jal	12d4 <neorv32_uart_puts>
    1138:	b99ff06f          	j	cd0 <__neorv32_rte_panic_halt>
    113c:	000025b7          	lui	a1,0x2
    1140:	c3458593          	addi	a1,a1,-972 # 1c34 <__fini_array_end+0x300>
    1144:	fff50537          	lui	a0,0xfff50
    1148:	18c000ef          	jal	12d4 <neorv32_uart_puts>
    114c:	b69ff06f          	j	cb4 <__neorv32_rte_panic+0x2c8>
    1150:	000025b7          	lui	a1,0x2
    1154:	c1058593          	addi	a1,a1,-1008 # 1c10 <__fini_array_end+0x2dc>
    1158:	fff50537          	lui	a0,0xfff50
    115c:	178000ef          	jal	12d4 <neorv32_uart_puts>
    1160:	9c1ff06f          	j	b20 <__neorv32_rte_panic+0x134>
    1164:	000025b7          	lui	a1,0x2
    1168:	9bc58593          	addi	a1,a1,-1604 # 19bc <__fini_array_end+0x88>
    116c:	fff50537          	lui	a0,0xfff50
    1170:	164000ef          	jal	12d4 <neorv32_uart_puts>
    1174:	ba9ff06f          	j	d1c <__neorv32_rte_panic_halt+0x4c>
    1178:	000025b7          	lui	a1,0x2
    117c:	9d858593          	addi	a1,a1,-1576 # 19d8 <__fini_array_end+0xa4>
    1180:	fff50537          	lui	a0,0xfff50
    1184:	150000ef          	jal	12d4 <neorv32_uart_puts>
    1188:	a15ff06f          	j	b9c <__neorv32_rte_panic+0x1b0>

0000118c <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    118c:	000027b7          	lui	a5,0x2
    1190:	80078793          	addi	a5,a5,-2048 # 1800 <memset+0xfc>
    1194:	30079073          	csrw	mstatus,a5
    1198:	00000793          	li	a5,0
    119c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    11a0:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    11a4:	02079e63          	bnez	a5,11e0 <neorv32_rte_setup+0x54>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    11a8:	000015b7          	lui	a1,0x1
    11ac:	9ec58593          	addi	a1,a1,-1556 # 9ec <__neorv32_rte_panic>
    11b0:	b1018613          	addi	a2,gp,-1264 # 80000310 <__neorv32_rte_vector_lut>
    for (i=0; i<32; i++) {
    11b4:	00000713          	li	a4,0
    11b8:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    11bc:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    11c0:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    11c4:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    11c8:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    11cc:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    11d0:	00f607b3          	add	a5,a2,a5
    11d4:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    11d8:	00170713          	addi	a4,a4,1
    11dc:	fea710e3          	bne	a4,a0,11bc <neorv32_rte_setup+0x30>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    11e0:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    11e4:	000017b7          	lui	a5,0x1
    11e8:	8a478793          	addi	a5,a5,-1884 # 8a4 <__neorv32_rte_core>
    11ec:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    11f0:	30579073          	csrw	mtvec,a5
}
    11f4:	00008067          	ret

000011f8 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    11f8:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    11fc:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1200:	02e50463          	beq	a0,a4,1228 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1204:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1208:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    120c:	00e78463          	beq	a5,a4,1214 <neorv32_uart_available+0x1c>
  }
}
    1210:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1214:	fffe07b7          	lui	a5,0xfffe0
    1218:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    121c:	020007b7          	lui	a5,0x2000
    1220:	00f57533          	and	a0,a0,a5
}
    1224:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1228:	fffe07b7          	lui	a5,0xfffe0
    122c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffde008>
    1230:	000207b7          	lui	a5,0x20
    1234:	00f57533          	and	a0,a0,a5
    1238:	00008067          	ret

0000123c <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    123c:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff4e000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    1240:	fffe07b7          	lui	a5,0xfffe0
    1244:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffde000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    1248:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    124c:	00000693          	li	a3,0
  baud_div = clock / (2*baudrate);
    1250:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    1254:	3ff00593          	li	a1,1023
    1258:	00f5ea63          	bltu	a1,a5,126c <neorv32_uart_setup+0x30>
    125c:	0300006f          	j	128c <neorv32_uart_setup+0x50>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    1260:	0037d793          	srli	a5,a5,0x3
    else
      baud_div >>= 1;
    prsc_sel++;
    1264:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1268:	00f5fe63          	bgeu	a1,a5,1284 <neorv32_uart_setup+0x48>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    126c:	ffe68713          	addi	a4,a3,-2
    1270:	ffd77713          	andi	a4,a4,-3
    1274:	fe0706e3          	beqz	a4,1260 <neorv32_uart_setup+0x24>
      baud_div >>= 1;
    1278:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    127c:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    1280:	fef5e6e3          	bltu	a1,a5,126c <neorv32_uart_setup+0x30>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    1284:	00369693          	slli	a3,a3,0x3
    1288:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    128c:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1290:	fff78793          	addi	a5,a5,-1
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1294:	00e67633          	and	a2,a2,a4
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1298:	3ff7f793          	andi	a5,a5,1023
    129c:	00d66633          	or	a2,a2,a3
    12a0:	00679793          	slli	a5,a5,0x6
    12a4:	00c7e7b3          	or	a5,a5,a2

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    12a8:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    12ac:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    12b0:	00d50463          	beq	a0,a3,12b8 <neorv32_uart_setup+0x7c>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    12b4:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    12b8:	00e52023          	sw	a4,0(a0)
}
    12bc:	00008067          	ret

000012c0 <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12c0:	00052783          	lw	a5,0(a0)
    12c4:	00c79713          	slli	a4,a5,0xc
    12c8:	fe075ce3          	bgez	a4,12c0 <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12cc:	00b52223          	sw	a1,4(a0)
}
    12d0:	00008067          	ret

000012d4 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    12d4:	0005c683          	lbu	a3,0(a1)
    12d8:	02068863          	beqz	a3,1308 <neorv32_uart_puts+0x34>
    12dc:	00158613          	addi	a2,a1,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12e0:	00d00813          	li	a6,13
    if (c == '\n') {
    12e4:	00a00593          	li	a1,10
    12e8:	02b68263          	beq	a3,a1,130c <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12ec:	00052783          	lw	a5,0(a0)
    12f0:	00c79713          	slli	a4,a5,0xc
    12f4:	fe075ce3          	bgez	a4,12ec <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12f8:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    12fc:	00064683          	lbu	a3,0(a2)
    1300:	00160613          	addi	a2,a2,1
    1304:	fe0692e3          	bnez	a3,12e8 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1308:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    130c:	00052783          	lw	a5,0(a0)
    1310:	00c79713          	slli	a4,a5,0xc
    1314:	fe075ce3          	bgez	a4,130c <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1318:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    131c:	fd1ff06f          	j	12ec <neorv32_uart_puts+0x18>

00001320 <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    1320:	fa010113          	addi	sp,sp,-96
    1324:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    1328:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    132c:	00012e23          	sw	zero,28(sp)
    1330:	02012023          	sw	zero,32(sp)
    1334:	02012223          	sw	zero,36(sp)
    1338:	02012423          	sw	zero,40(sp)
    133c:	02012623          	sw	zero,44(sp)
    1340:	02012823          	sw	zero,48(sp)
    1344:	02012a23          	sw	zero,52(sp)
    1348:	02012c23          	sw	zero,56(sp)
    134c:	02012e23          	sw	zero,60(sp)
  while ((c = *format++)) {
    1350:	0a070e63          	beqz	a4,140c <neorv32_uart_vprintf+0xec>
    1354:	05212823          	sw	s2,80(sp)
    1358:	05312623          	sw	s3,76(sp)
    if (c == '%') {
      c = tolower((unsigned char)(*format++));
    135c:	00002937          	lui	s2,0x2
      switch (c) {
    1360:	000029b7          	lui	s3,0x2
    1364:	04812c23          	sw	s0,88(sp)
    1368:	04912a23          	sw	s1,84(sp)
    136c:	05412423          	sw	s4,72(sp)
    1370:	00060813          	mv	a6,a2
    1374:	05512223          	sw	s5,68(sp)
    1378:	00050413          	mv	s0,a0
      c = tolower((unsigned char)(*format++));
    137c:	da990913          	addi	s2,s2,-599 # 1da9 <_ctype_+0x1>
      switch (c) {
    1380:	d5098993          	addi	s3,s3,-688 # 1d50 <__fini_array_end+0x41c>
  while ((c = *format++)) {
    1384:	00158613          	addi	a2,a1,1
    if (c == '%') {
    1388:	02500493          	li	s1,37
          neorv32_uart_putc(UARTx, c);
          break;
      }
    }
    else {
      if (c == '\n') {
    138c:	00a00a13          	li	s4,10
    if (c == '%') {
    1390:	0c971063          	bne	a4,s1,1450 <neorv32_uart_vprintf+0x130>
      c = tolower((unsigned char)(*format++));
    1394:	0015c783          	lbu	a5,1(a1)
    1398:	00100693          	li	a3,1
    139c:	00258a93          	addi	s5,a1,2
    13a0:	01278733          	add	a4,a5,s2
    13a4:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_rom_size+0xefc000>
    13a8:	00377713          	andi	a4,a4,3
    13ac:	0cd70063          	beq	a4,a3,146c <neorv32_uart_vprintf+0x14c>
      switch (c) {
    13b0:	02978063          	beq	a5,s1,13d0 <neorv32_uart_vprintf+0xb0>
    13b4:	f9d78713          	addi	a4,a5,-99
    13b8:	01500693          	li	a3,21
    13bc:	04e6ee63          	bltu	a3,a4,1418 <neorv32_uart_vprintf+0xf8>
    13c0:	00271713          	slli	a4,a4,0x2
    13c4:	01370733          	add	a4,a4,s3
    13c8:	00072703          	lw	a4,0(a4)
    13cc:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13d0:	00042783          	lw	a5,0(s0)
    13d4:	00c79713          	slli	a4,a5,0xc
    13d8:	fe075ce3          	bgez	a4,13d0 <neorv32_uart_vprintf+0xb0>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13dc:	02500793          	li	a5,37
      c = tolower((unsigned char)(*format++));
    13e0:	000a8593          	mv	a1,s5
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13e4:	00f42223          	sw	a5,4(s0)
  while ((c = *format++)) {
    13e8:	0005c703          	lbu	a4,0(a1)
    13ec:	00158613          	addi	a2,a1,1
    13f0:	fa0710e3          	bnez	a4,1390 <neorv32_uart_vprintf+0x70>
    13f4:	05812403          	lw	s0,88(sp)
    13f8:	05412483          	lw	s1,84(sp)
    13fc:	05012903          	lw	s2,80(sp)
    1400:	04c12983          	lw	s3,76(sp)
    1404:	04812a03          	lw	s4,72(sp)
    1408:	04412a83          	lw	s5,68(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    140c:	05c12083          	lw	ra,92(sp)
    1410:	06010113          	addi	sp,sp,96
    1414:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1418:	00042703          	lw	a4,0(s0)
    141c:	00c71693          	slli	a3,a4,0xc
    1420:	fe06dce3          	bgez	a3,1418 <neorv32_uart_vprintf+0xf8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1424:	02500713          	li	a4,37
    1428:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    142c:	00042703          	lw	a4,0(s0)
    1430:	00c71693          	slli	a3,a4,0xc
    1434:	fe06dce3          	bgez	a3,142c <neorv32_uart_vprintf+0x10c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1438:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    143c:	000a8593          	mv	a1,s5
  while ((c = *format++)) {
    1440:	0005c703          	lbu	a4,0(a1)
    1444:	00158613          	addi	a2,a1,1
    1448:	fa0706e3          	beqz	a4,13f4 <neorv32_uart_vprintf+0xd4>
    if (c == '%') {
    144c:	f49704e3          	beq	a4,s1,1394 <neorv32_uart_vprintf+0x74>
      if (c == '\n') {
    1450:	25470263          	beq	a4,s4,1694 <neorv32_uart_vprintf+0x374>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1454:	00042783          	lw	a5,0(s0)
    1458:	00c79693          	slli	a3,a5,0xc
    145c:	fe06dce3          	bgez	a3,1454 <neorv32_uart_vprintf+0x134>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1460:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    1464:	00060593          	mv	a1,a2
    1468:	fd9ff06f          	j	1440 <neorv32_uart_vprintf+0x120>
      c = tolower((unsigned char)(*format++));
    146c:	02078793          	addi	a5,a5,32
      switch (c) {
    1470:	0ff7f793          	zext.b	a5,a5
    1474:	f3dff06f          	j	13b0 <neorv32_uart_vprintf+0x90>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1478:	00082583          	lw	a1,0(a6)
    147c:	00480893          	addi	a7,a6,4
    1480:	01000613          	li	a2,16
    1484:	01c10513          	addi	a0,sp,28
    1488:	01112623          	sw	a7,12(sp)
    148c:	b60ff0ef          	jal	7ec <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    1490:	01c10513          	addi	a0,sp,28
    1494:	414000ef          	jal	18a8 <strlen>
          while (i--) { // add leading zeros
    1498:	00800793          	li	a5,8
    149c:	00c12883          	lw	a7,12(sp)
    14a0:	02f50663          	beq	a0,a5,14cc <neorv32_uart_vprintf+0x1ac>
    14a4:	00700693          	li	a3,7
    14a8:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14ac:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    14b0:	fff00613          	li	a2,-1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14b4:	00042783          	lw	a5,0(s0)
    14b8:	00c79713          	slli	a4,a5,0xc
    14bc:	fe075ce3          	bgez	a4,14b4 <neorv32_uart_vprintf+0x194>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14c0:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    14c4:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff4dfff>
    14c8:	fec696e3          	bne	a3,a2,14b4 <neorv32_uart_vprintf+0x194>
  while ((c = *s++)) {
    14cc:	01c14683          	lbu	a3,28(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    14d0:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    14d4:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    14d8:	f60684e3          	beqz	a3,1440 <neorv32_uart_vprintf+0x120>
    14dc:	01d10613          	addi	a2,sp,29
    if (c == '\n') {
    14e0:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14e4:	00d00513          	li	a0,13
    if (c == '\n') {
    14e8:	02b68663          	beq	a3,a1,1514 <neorv32_uart_vprintf+0x1f4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14ec:	00042783          	lw	a5,0(s0)
    14f0:	00c79713          	slli	a4,a5,0xc
    14f4:	fe075ce3          	bgez	a4,14ec <neorv32_uart_vprintf+0x1cc>
  while ((c = *s++)) {
    14f8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14fc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1500:	fff64683          	lbu	a3,-1(a2)
    1504:	fe0692e3          	bnez	a3,14e8 <neorv32_uart_vprintf+0x1c8>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1508:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    150c:	000a8593          	mv	a1,s5
    1510:	f31ff06f          	j	1440 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1514:	00042783          	lw	a5,0(s0)
    1518:	00c79713          	slli	a4,a5,0xc
    151c:	fe075ce3          	bgez	a4,1514 <neorv32_uart_vprintf+0x1f4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1520:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1524:	fc9ff06f          	j	14ec <neorv32_uart_vprintf+0x1cc>
          n = (int32_t)va_arg(args, int32_t);
    1528:	00082583          	lw	a1,0(a6)
    152c:	00480893          	addi	a7,a6,4
          if (n < 0) {
    1530:	1605ce63          	bltz	a1,16ac <neorv32_uart_vprintf+0x38c>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1534:	00a00613          	li	a2,10
    1538:	01c10513          	addi	a0,sp,28
    153c:	01112623          	sw	a7,12(sp)
    1540:	aacff0ef          	jal	7ec <neorv32_aux_itoa>
          n = (int32_t)va_arg(args, int32_t);
    1544:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    1548:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    154c:	000a8593          	mv	a1,s5
          n = (int32_t)va_arg(args, int32_t);
    1550:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1554:	ee0686e3          	beqz	a3,1440 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    1558:	00a00593          	li	a1,10
  while ((c = *s++)) {
    155c:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1560:	00d00513          	li	a0,13
    if (c == '\n') {
    1564:	02b68263          	beq	a3,a1,1588 <neorv32_uart_vprintf+0x268>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1568:	00042783          	lw	a5,0(s0)
    156c:	00c79713          	slli	a4,a5,0xc
    1570:	fe075ce3          	bgez	a4,1568 <neorv32_uart_vprintf+0x248>
  while ((c = *s++)) {
    1574:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1578:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    157c:	fff64683          	lbu	a3,-1(a2)
    1580:	f80684e3          	beqz	a3,1508 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1584:	feb692e3          	bne	a3,a1,1568 <neorv32_uart_vprintf+0x248>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1588:	00042783          	lw	a5,0(s0)
    158c:	00c79713          	slli	a4,a5,0xc
    1590:	fe075ce3          	bgez	a4,1588 <neorv32_uart_vprintf+0x268>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1594:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1598:	fd1ff06f          	j	1568 <neorv32_uart_vprintf+0x248>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    159c:	00082683          	lw	a3,0(a6)
    15a0:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    15a4:	00042783          	lw	a5,0(s0)
    15a8:	00c79713          	slli	a4,a5,0xc
    15ac:	fe075ce3          	bgez	a4,15a4 <neorv32_uart_vprintf+0x284>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    15b0:	0ff6f793          	zext.b	a5,a3
    15b4:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    15b8:	000a8593          	mv	a1,s5
          break;
    15bc:	e85ff06f          	j	1440 <neorv32_uart_vprintf+0x120>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    15c0:	00082583          	lw	a1,0(a6)
    15c4:	00480893          	addi	a7,a6,4
    15c8:	00a00613          	li	a2,10
    15cc:	01c10513          	addi	a0,sp,28
    15d0:	01112623          	sw	a7,12(sp)
    15d4:	a18ff0ef          	jal	7ec <neorv32_aux_itoa>
    15d8:	00c12883          	lw	a7,12(sp)
  while ((c = *s++)) {
    15dc:	01c14683          	lbu	a3,28(sp)
      c = tolower((unsigned char)(*format++));
    15e0:	000a8593          	mv	a1,s5
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    15e4:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    15e8:	e4068ce3          	beqz	a3,1440 <neorv32_uart_vprintf+0x120>
    if (c == '\n') {
    15ec:	00a00593          	li	a1,10
  while ((c = *s++)) {
    15f0:	01d10613          	addi	a2,sp,29
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    15f4:	00d00513          	li	a0,13
    if (c == '\n') {
    15f8:	02b68263          	beq	a3,a1,161c <neorv32_uart_vprintf+0x2fc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    15fc:	00042783          	lw	a5,0(s0)
    1600:	00c79713          	slli	a4,a5,0xc
    1604:	fe075ce3          	bgez	a4,15fc <neorv32_uart_vprintf+0x2dc>
  while ((c = *s++)) {
    1608:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    160c:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1610:	fff64683          	lbu	a3,-1(a2)
    1614:	ee068ae3          	beqz	a3,1508 <neorv32_uart_vprintf+0x1e8>
    if (c == '\n') {
    1618:	feb692e3          	bne	a3,a1,15fc <neorv32_uart_vprintf+0x2dc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    161c:	00042783          	lw	a5,0(s0)
    1620:	00c79713          	slli	a4,a5,0xc
    1624:	fe075ce3          	bgez	a4,161c <neorv32_uart_vprintf+0x2fc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1628:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    162c:	fd1ff06f          	j	15fc <neorv32_uart_vprintf+0x2dc>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1630:	00082783          	lw	a5,0(a6)
    1634:	00480513          	addi	a0,a6,4
    1638:	00050813          	mv	a6,a0
  while ((c = *s++)) {
    163c:	0007c683          	lbu	a3,0(a5)
      c = tolower((unsigned char)(*format++));
    1640:	000a8593          	mv	a1,s5
  while ((c = *s++)) {
    1644:	de068ee3          	beqz	a3,1440 <neorv32_uart_vprintf+0x120>
    1648:	00178613          	addi	a2,a5,1
    if (c == '\n') {
    164c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1650:	00d00813          	li	a6,13
    if (c == '\n') {
    1654:	02b68663          	beq	a3,a1,1680 <neorv32_uart_vprintf+0x360>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1658:	00042783          	lw	a5,0(s0)
    165c:	00c79713          	slli	a4,a5,0xc
    1660:	fe075ce3          	bgez	a4,1658 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1664:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    1668:	00064683          	lbu	a3,0(a2)
    166c:	00160613          	addi	a2,a2,1
    1670:	fe0692e3          	bnez	a3,1654 <neorv32_uart_vprintf+0x334>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    1674:	00050813          	mv	a6,a0
      c = tolower((unsigned char)(*format++));
    1678:	000a8593          	mv	a1,s5
    167c:	dc5ff06f          	j	1440 <neorv32_uart_vprintf+0x120>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1680:	00042783          	lw	a5,0(s0)
    1684:	00c79713          	slli	a4,a5,0xc
    1688:	fe075ce3          	bgez	a4,1680 <neorv32_uart_vprintf+0x360>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    168c:	01042223          	sw	a6,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1690:	fc9ff06f          	j	1658 <neorv32_uart_vprintf+0x338>
    1694:	00042783          	lw	a5,0(s0)
    1698:	00c79693          	slli	a3,a5,0xc
    169c:	fe06dce3          	bgez	a3,1694 <neorv32_uart_vprintf+0x374>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    16a0:	00d00793          	li	a5,13
    16a4:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    16a8:	dadff06f          	j	1454 <neorv32_uart_vprintf+0x134>
            n = -n;
    16ac:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    16b0:	00042783          	lw	a5,0(s0)
    16b4:	00c79713          	slli	a4,a5,0xc
    16b8:	fe075ce3          	bgez	a4,16b0 <neorv32_uart_vprintf+0x390>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    16bc:	02d00793          	li	a5,45
    16c0:	00f42223          	sw	a5,4(s0)
    16c4:	e71ff06f          	j	1534 <neorv32_uart_vprintf+0x214>

000016c8 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    16c8:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    16cc:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    16d0:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    16d4:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    16d8:	00112e23          	sw	ra,28(sp)
    16dc:	02d12623          	sw	a3,44(sp)
    16e0:	02e12823          	sw	a4,48(sp)
    16e4:	02f12a23          	sw	a5,52(sp)
    16e8:	03012c23          	sw	a6,56(sp)
    16ec:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    16f0:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    16f4:	c2dff0ef          	jal	1320 <neorv32_uart_vprintf>
  va_end(args);
}
    16f8:	01c12083          	lw	ra,28(sp)
    16fc:	04010113          	addi	sp,sp,64
    1700:	00008067          	ret

00001704 <memset>:
    1704:	01f00793          	li	a5,31
    1708:	00050693          	mv	a3,a0
    170c:	10c7f463          	bgeu	a5,a2,1814 <memset+0x110>
    1710:	0036f713          	andi	a4,a3,3
    1714:	02070663          	beqz	a4,1740 <memset+0x3c>
    1718:	00000297          	auipc	t0,0x0
    171c:	00271313          	slli	t1,a4,0x2
    1720:	006282b3          	add	t0,t0,t1
    1724:	00008313          	mv	t1,ra
    1728:	17c280e7          	jalr	380(t0) # 1894 <memset+0x190>
    172c:	00030093          	mv	ra,t1
    1730:	ffc70713          	addi	a4,a4,-4
    1734:	00e60633          	add	a2,a2,a4
    1738:	40e686b3          	sub	a3,a3,a4
    173c:	0cc7fc63          	bgeu	a5,a2,1814 <memset+0x110>
    1740:	00059463          	bnez	a1,1748 <memset+0x44>
    1744:	0180006f          	j	175c <memset+0x58>
    1748:	0ff5f593          	zext.b	a1,a1
    174c:	00859293          	slli	t0,a1,0x8
    1750:	0055e5b3          	or	a1,a1,t0
    1754:	01059293          	slli	t0,a1,0x10
    1758:	0055e5b3          	or	a1,a1,t0
    175c:	ffc67293          	andi	t0,a2,-4
    1760:	00568333          	add	t1,a3,t0
    1764:	07c2f293          	andi	t0,t0,124
    1768:	00028e63          	beqz	t0,1784 <memset+0x80>
    176c:	405002b3          	neg	t0,t0
    1770:	08028293          	addi	t0,t0,128
    1774:	405686b3          	sub	a3,a3,t0
    1778:	00000397          	auipc	t2,0x0
    177c:	005383b3          	add	t2,t2,t0
    1780:	00c38067          	jr	12(t2) # 1784 <memset+0x80>
    1784:	00b6a023          	sw	a1,0(a3)
    1788:	00b6a223          	sw	a1,4(a3)
    178c:	00b6a423          	sw	a1,8(a3)
    1790:	00b6a623          	sw	a1,12(a3)
    1794:	00b6a823          	sw	a1,16(a3)
    1798:	00b6aa23          	sw	a1,20(a3)
    179c:	00b6ac23          	sw	a1,24(a3)
    17a0:	00b6ae23          	sw	a1,28(a3)
    17a4:	02b6a023          	sw	a1,32(a3)
    17a8:	02b6a223          	sw	a1,36(a3)
    17ac:	02b6a423          	sw	a1,40(a3)
    17b0:	02b6a623          	sw	a1,44(a3)
    17b4:	02b6a823          	sw	a1,48(a3)
    17b8:	02b6aa23          	sw	a1,52(a3)
    17bc:	02b6ac23          	sw	a1,56(a3)
    17c0:	02b6ae23          	sw	a1,60(a3)
    17c4:	04b6a023          	sw	a1,64(a3)
    17c8:	04b6a223          	sw	a1,68(a3)
    17cc:	04b6a423          	sw	a1,72(a3)
    17d0:	04b6a623          	sw	a1,76(a3)
    17d4:	04b6a823          	sw	a1,80(a3)
    17d8:	04b6aa23          	sw	a1,84(a3)
    17dc:	04b6ac23          	sw	a1,88(a3)
    17e0:	04b6ae23          	sw	a1,92(a3)
    17e4:	06b6a023          	sw	a1,96(a3)
    17e8:	06b6a223          	sw	a1,100(a3)
    17ec:	06b6a423          	sw	a1,104(a3)
    17f0:	06b6a623          	sw	a1,108(a3)
    17f4:	06b6a823          	sw	a1,112(a3)
    17f8:	06b6aa23          	sw	a1,116(a3)
    17fc:	06b6ac23          	sw	a1,120(a3)
    1800:	06b6ae23          	sw	a1,124(a3)
    1804:	08068693          	addi	a3,a3,128
    1808:	f666eee3          	bltu	a3,t1,1784 <memset+0x80>
    180c:	00367613          	andi	a2,a2,3
    1810:	08060a63          	beqz	a2,18a4 <memset+0x1a0>
    1814:	00000297          	auipc	t0,0x0
    1818:	40c78633          	sub	a2,a5,a2
    181c:	00261613          	slli	a2,a2,0x2
    1820:	00c282b3          	add	t0,t0,a2
    1824:	01428067          	jr	20(t0) # 1828 <memset+0x124>
    1828:	00b68f23          	sb	a1,30(a3)
    182c:	00b68ea3          	sb	a1,29(a3)
    1830:	00b68e23          	sb	a1,28(a3)
    1834:	00b68da3          	sb	a1,27(a3)
    1838:	00b68d23          	sb	a1,26(a3)
    183c:	00b68ca3          	sb	a1,25(a3)
    1840:	00b68c23          	sb	a1,24(a3)
    1844:	00b68ba3          	sb	a1,23(a3)
    1848:	00b68b23          	sb	a1,22(a3)
    184c:	00b68aa3          	sb	a1,21(a3)
    1850:	00b68a23          	sb	a1,20(a3)
    1854:	00b689a3          	sb	a1,19(a3)
    1858:	00b68923          	sb	a1,18(a3)
    185c:	00b688a3          	sb	a1,17(a3)
    1860:	00b68823          	sb	a1,16(a3)
    1864:	00b687a3          	sb	a1,15(a3)
    1868:	00b68723          	sb	a1,14(a3)
    186c:	00b686a3          	sb	a1,13(a3)
    1870:	00b68623          	sb	a1,12(a3)
    1874:	00b685a3          	sb	a1,11(a3)
    1878:	00b68523          	sb	a1,10(a3)
    187c:	00b684a3          	sb	a1,9(a3)
    1880:	00b68423          	sb	a1,8(a3)
    1884:	00b683a3          	sb	a1,7(a3)
    1888:	00b68323          	sb	a1,6(a3)
    188c:	00b682a3          	sb	a1,5(a3)
    1890:	00b68223          	sb	a1,4(a3)
    1894:	00b681a3          	sb	a1,3(a3)
    1898:	00b68123          	sb	a1,2(a3)
    189c:	00b680a3          	sb	a1,1(a3)
    18a0:	00b68023          	sb	a1,0(a3)
    18a4:	00008067          	ret

000018a8 <strlen>:
    18a8:	00357793          	andi	a5,a0,3
    18ac:	00050713          	mv	a4,a0
    18b0:	04079c63          	bnez	a5,1908 <strlen+0x60>
    18b4:	7f7f86b7          	lui	a3,0x7f7f8
    18b8:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_rom_size+0x7f7f3f7f>
    18bc:	fff00593          	li	a1,-1
    18c0:	00072603          	lw	a2,0(a4)
    18c4:	00470713          	addi	a4,a4,4
    18c8:	00d677b3          	and	a5,a2,a3
    18cc:	00d787b3          	add	a5,a5,a3
    18d0:	00c7e7b3          	or	a5,a5,a2
    18d4:	00d7e7b3          	or	a5,a5,a3
    18d8:	feb784e3          	beq	a5,a1,18c0 <strlen+0x18>
    18dc:	ffc74683          	lbu	a3,-4(a4)
    18e0:	40a707b3          	sub	a5,a4,a0
    18e4:	04068463          	beqz	a3,192c <strlen+0x84>
    18e8:	ffd74683          	lbu	a3,-3(a4)
    18ec:	02068c63          	beqz	a3,1924 <strlen+0x7c>
    18f0:	ffe74503          	lbu	a0,-2(a4)
    18f4:	00a03533          	snez	a0,a0
    18f8:	00f50533          	add	a0,a0,a5
    18fc:	ffe50513          	addi	a0,a0,-2
    1900:	00008067          	ret
    1904:	fa0688e3          	beqz	a3,18b4 <strlen+0xc>
    1908:	00074783          	lbu	a5,0(a4)
    190c:	00170713          	addi	a4,a4,1
    1910:	00377693          	andi	a3,a4,3
    1914:	fe0798e3          	bnez	a5,1904 <strlen+0x5c>
    1918:	40a70733          	sub	a4,a4,a0
    191c:	fff70513          	addi	a0,a4,-1
    1920:	00008067          	ret
    1924:	ffd78513          	addi	a0,a5,-3
    1928:	00008067          	ret
    192c:	ffc78513          	addi	a0,a5,-4
    1930:	00008067          	ret
