
C:\Users\Fabia\AppData\Local\Temp\afib-vec-mmio-58139a2d1e\firmware\main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	f14020f3          	csrr	ra,mhartid
       4:	80010217          	auipc	tp,0x80010
       8:	ffc20213          	addi	tp,tp,-4 # 80010000 <__crt0_stack_top>
       c:	ff027113          	andi	sp,tp,-16
      10:	80000197          	auipc	gp,0x80000
      14:	7f018193          	addi	gp,gp,2032 # 80000800 <__global_pointer$>
      18:	000022b7          	lui	t0,0x2
      1c:	80028293          	addi	t0,t0,-2048 # 1800 <__fini_array_end+0x218>
      20:	30029073          	csrw	mstatus,t0
      24:	00000317          	auipc	t1,0x0
      28:	19430313          	addi	t1,t1,404 # 1b8 <__crt0_panic>
      2c:	30531073          	csrw	mtvec,t1
      30:	30401073          	csrw	mie,zero
      34:	00002397          	auipc	t2,0x2
      38:	b4838393          	addi	t2,t2,-1208 # 1b7c <__crt0_copy_data_src_begin>
      3c:	80000417          	auipc	s0,0x80000
      40:	fc440413          	addi	s0,s0,-60 # 80000000 <total_mmio_w>
      44:	80000497          	auipc	s1,0x80000
      48:	fbc48493          	addi	s1,s1,-68 # 80000000 <total_mmio_w>
      4c:	80000517          	auipc	a0,0x80000
      50:	fb450513          	addi	a0,a0,-76 # 80000000 <total_mmio_w>
      54:	80005597          	auipc	a1,0x80005
      58:	0e858593          	addi	a1,a1,232 # 8000513c <__crt0_bss_end>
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
     120:	00001417          	auipc	s0,0x1
     124:	4c840413          	addi	s0,s0,1224 # 15e8 <__fini_array_end>
  la    x9, __init_array_end
     128:	00001497          	auipc	s1,0x1
     12c:	4c048493          	addi	s1,s1,1216 # 15e8 <__fini_array_end>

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
     148:	07c60613          	addi	a2,a2,124 # 1c0 <main>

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
     184:	46840413          	addi	s0,s0,1128 # 15e8 <__fini_array_end>
  la    x9, __fini_array_start
     188:	00001497          	auipc	s1,0x1
     18c:	46048493          	addi	s1,s1,1120 # 15e8 <__fini_array_end>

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

000001c0 <main>:
#define LOG(...) printf(__VA_ARGS__)
#else
#define LOG(...) neorv32_uart0_printf(__VA_ARGS__)
#endif

int main(void) {
     1c0:	f8010113          	addi	sp,sp,-128
     1c4:	06112e23          	sw	ra,124(sp)
     1c8:	06812c23          	sw	s0,120(sp)
     1cc:	06912a23          	sw	s1,116(sp)
     1d0:	07212823          	sw	s2,112(sp)
     1d4:	07312623          	sw	s3,108(sp)
     1d8:	07412423          	sw	s4,104(sp)
     1dc:	07512223          	sw	s5,100(sp)
     1e0:	07612023          	sw	s6,96(sp)
     1e4:	05712e23          	sw	s7,92(sp)
     1e8:	05812c23          	sw	s8,88(sp)
     1ec:	05912a23          	sw	s9,84(sp)
#ifdef AFIB_HOST_CHECK
    void *const regs = 0;
#else
    volatile uint32_t *const regs = (volatile uint32_t *)(uintptr_t)UINT32_C(0xf0000000);
    neorv32_rte_setup();
     1f0:	60d000ef          	jal	ffc <neorv32_rte_setup>
    neorv32_uart0_setup(19200, 0);
     1f4:	000055b7          	lui	a1,0x5
     1f8:	00000613          	li	a2,0
     1fc:	b0058593          	addi	a1,a1,-1280 # 4b00 <__crt0_copy_data_src_begin+0x2f84>
     200:	fff50537          	lui	a0,0xfff50
     204:	6a9000ef          	jal	10ac <neorv32_uart_setup>
 * @param[in] mask Bit mask (high-active) to clear bits (uint32_t).
 **************************************************************************/
static inline void __attribute__ ((always_inline)) neorv32_cpu_csr_clr(const int csr_id, uint32_t mask) {

  uint32_t csr_data = mask;
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     208:	00100793          	li	a5,1
     20c:	3207b073          	csrc	mcountinhibit,a5
    for (uint32_t i = 0; i < count; ++i)
     210:	80004737          	lui	a4,0x80004
     214:	03870593          	addi	a1,a4,56 # 80004038 <buf0>
    neorv32_cpu_csr_clr(CSR_MCOUNTINHIBIT, 1U << CSR_MCOUNTINHIBIT_CY);
#endif
#if defined(AFIB_CNN4_ONLY) && !defined(AFIB_HOST_CHECK)
    uint32_t cnn4_state = UINT32_C(0x73000004);
     218:	730007b7          	lui	a5,0x73000
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     21c:	00196537          	lui	a0,0x196
     220:	3c6ef637          	lui	a2,0x3c6ef
     224:	41058893          	addi	a7,a1,1040
     228:	03870713          	addi	a4,a4,56
    uint32_t cnn4_state = UINT32_C(0x73000004);
     22c:	00478793          	addi	a5,a5,4 # 73000004 <__neorv32_ram_size+0x72ff0004>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     230:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     234:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     238:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     23c:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     240:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     244:	0187d693          	srli	a3,a5,0x18
     248:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     24c:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     250:	fee894e3          	bne	a7,a4,238 <main+0x78>
     254:	80003737          	lui	a4,0x80003
     258:	03470813          	addi	a6,a4,52 # 80003034 <buf1>
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     25c:	00196537          	lui	a0,0x196
     260:	3c6ef637          	lui	a2,0x3c6ef
     264:	41080313          	addi	t1,a6,1040
    for (uint32_t i = 0; i < count; ++i)
     268:	03470713          	addi	a4,a4,52
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     26c:	60d50513          	addi	a0,a0,1549 # 19660d <__neorv32_ram_size+0x18660d>
     270:	35f60613          	addi	a2,a2,863 # 3c6ef35f <__neorv32_ram_size+0x3c6df35f>
     274:	02a787b3          	mul	a5,a5,a0
    for (uint32_t i = 0; i < count; ++i)
     278:	00170713          	addi	a4,a4,1
    *state = UINT32_C(1664525) * *state + UINT32_C(1013904223);
     27c:	00c787b3          	add	a5,a5,a2
    return (int8_t)((int32_t)(lcg_u32(state) >> 24) - 128);
     280:	0187d693          	srli	a3,a5,0x18
     284:	f8068693          	addi	a3,a3,-128
        dst[i] = lcg_i8(state);
     288:	fed70fa3          	sb	a3,-1(a4)
    for (uint32_t i = 0; i < count; ++i)
     28c:	fee314e3          	bne	t1,a4,274 <main+0xb4>
    prof = (profile_t){0};
     290:	800017b7          	lui	a5,0x80001
     294:	01078793          	addi	a5,a5,16 # 80001010 <prof>
     298:	0007a023          	sw	zero,0(a5)
     29c:	0007a223          	sw	zero,4(a5)
     2a0:	0007a423          	sw	zero,8(a5)
     2a4:	0007a623          	sw	zero,12(a5)
     2a8:	0007a823          	sw	zero,16(a5)
     2ac:	0007aa23          	sw	zero,20(a5)
     2b0:	0007ac23          	sw	zero,24(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     2b4:	b0002a73          	csrr	s4,mcycle
    prof = (profile_t){0};
     2b8:	80002337          	lui	t1,0x80002
     2bc:	03030613          	addi	a2,t1,48 # 80002030 <buf_skip>
     2c0:	0007a023          	sw	zero,0(a5)
     2c4:	0007a223          	sw	zero,4(a5)
     2c8:	0007a423          	sw	zero,8(a5)
     2cc:	0007a623          	sw	zero,12(a5)
     2d0:	0007a823          	sw	zero,16(a5)
     2d4:	0007aa23          	sw	zero,20(a5)
     2d8:	0007ac23          	sw	zero,24(a5)
     2dc:	03030313          	addi	t1,t1,48
     2e0:	00080e93          	mv	t4,a6
     2e4:	00058693          	mv	a3,a1
     2e8:	800004b7          	lui	s1,0x80000
     2ec:	80000437          	lui	s0,0x80000
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     2f0:	f0000e37          	lui	t3,0xf0000
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     2f4:	b0002f73          	csrr	t5,mcycle
        PROF_WRITE(regs[REG_VEC_A], a->words[w]);
     2f8:	0006af83          	lw	t6,0(a3)
     2fc:	0004a503          	lw	a0,0(s1) # 80000000 <total_mmio_w>
     300:	0147a703          	lw	a4,20(a5)
     304:	11fe2023          	sw	t6,256(t3) # f0000100 <__crt0_stack_top+0x6fff0100>
        PROF_WRITE(regs[REG_VEC_B], b->words[w]);
     308:	000eaf83          	lw	t6,0(t4)
     30c:	00250513          	addi	a0,a0,2
     310:	00270713          	addi	a4,a4,2
     314:	00a4a023          	sw	a0,0(s1)
     318:	00e7aa23          	sw	a4,20(a5)
     31c:	11fe2223          	sw	t6,260(t3)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     320:	b0002773          	csrr	a4,mcycle
        prof.move_in += cycle() - t0;
     324:	0047a503          	lw	a0,4(a5)
     328:	00a70733          	add	a4,a4,a0
     32c:	41e70733          	sub	a4,a4,t5
     330:	00e7a223          	sw	a4,4(a5)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     334:	b0002f73          	csrr	t5,mcycle
        out->words[w] = PROF_READ(regs[REG_VEC_B]);
     338:	00442503          	lw	a0,4(s0) # 80000004 <total_mmio_r>
     33c:	0107a703          	lw	a4,16(a5)
     340:	00150513          	addi	a0,a0,1
     344:	00a42223          	sw	a0,4(s0)
     348:	104e2503          	lw	a0,260(t3)
     34c:	00170713          	addi	a4,a4,1
     350:	00e7a823          	sw	a4,16(a5)
     354:	00a32023          	sw	a0,0(t1)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     358:	b0002773          	csrr	a4,mcycle
        prof.move_out_wait += cycle() - t0;
     35c:	0087a503          	lw	a0,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
     360:	00468693          	addi	a3,a3,4
     364:	004e8e93          	addi	t4,t4,4
        prof.move_out_wait += cycle() - t0;
     368:	00a70733          	add	a4,a4,a0
     36c:	41e70733          	sub	a4,a4,t5
     370:	00e7a423          	sw	a4,8(a5)
    for (uint32_t w = 0; w < full_words; ++w) {
     374:	00430313          	addi	t1,t1,4
     378:	f6d89ee3          	bne	a7,a3,2f4 <main+0x134>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     37c:	b0002973          	csrr	s2,mcycle
    const profile_t chosen = prof;
     380:	0007ae83          	lw	t4,0(a5)
     384:	0047ae03          	lw	t3,4(a5)
     388:	0087a303          	lw	t1,8(a5)
     38c:	00c7a503          	lw	a0,12(a5)
     390:	0107a683          	lw	a3,16(a5)
     394:	0147a703          	lw	a4,20(a5)
     398:	0187a783          	lw	a5,24(a5)
     39c:	01d12c23          	sw	t4,24(sp)
     3a0:	01c12e23          	sw	t3,28(sp)
     3a4:	02612023          	sw	t1,32(sp)
     3a8:	02a12223          	sw	a0,36(sp)
     3ac:	02d12423          	sw	a3,40(sp)
     3b0:	02e12623          	sw	a4,44(sp)
     3b4:	02f12823          	sw	a5,48(sp)
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     3b8:	b0002af3          	csrr	s5,mcycle
    uint32_t hash = UINT32_C(2166136261);
     3bc:	811cae37          	lui	t3,0x811ca
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     3c0:	010006b7          	lui	a3,0x1000
     3c4:	41060e93          	addi	t4,a2,1040
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     3c8:	00060793          	mv	a5,a2
    uint32_t hash = UINT32_C(2166136261);
     3cc:	dc5e0e13          	addi	t3,t3,-571 # 811c9dc5 <__crt0_stack_top+0x11b9dc5>
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     3d0:	19368693          	addi	a3,a3,403 # 1000193 <__neorv32_ram_size+0xff0193>
     3d4:	0007c703          	lbu	a4,0(a5)
    for (uint32_t i = 0; i < count; ++i)
     3d8:	00178793          	addi	a5,a5,1
        hash = (hash ^ (uint32_t)(uint8_t)data[i]) * UINT32_C(16777619);
     3dc:	01c74733          	xor	a4,a4,t3
     3e0:	02d70e33          	mul	t3,a4,a3
    for (uint32_t i = 0; i < count; ++i)
     3e4:	ffd798e3          	bne	a5,t4,3d4 <main+0x214>
     3e8:	80001537          	lui	a0,0x80001
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     3ec:	000102b7          	lui	t0,0x10
     3f0:	000080b7          	lui	ra,0x8
     3f4:	02c50313          	addi	t1,a0,44 # 8000102c <buf_verify>
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     3f8:	3b000fb7          	lui	t6,0x3b000
    for (uint32_t i = 0; i < count; ++i)
     3fc:	02c50513          	addi	a0,a0,44
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     400:	45000f37          	lui	t5,0x45000
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     404:	fff28293          	addi	t0,t0,-1 # ffff <__crt0_copy_data_src_begin+0xe483>
     408:	fff08093          	addi	ra,ra,-1 # 7fff <__crt0_copy_data_src_begin+0x6483>
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     40c:	08000393          	li	t2,128
     410:	07f00993          	li	s3,127
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     414:	00080b83          	lb	s7,0(a6)
     418:	00058b03          	lb	s6,0(a1)
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     41c:	000086b7          	lui	a3,0x8
        const int64_t prod = ((int64_t)a[i] << 16) * ma + ((int64_t)b[i] << 16) * mb;
     420:	41fbd793          	srai	a5,s7,0x1f
     424:	41fb5713          	srai	a4,s6,0x1f
     428:	010bdc93          	srli	s9,s7,0x10
     42c:	010b5c13          	srli	s8,s6,0x10
     430:	01079793          	slli	a5,a5,0x10
     434:	01071713          	slli	a4,a4,0x10
     438:	00fce7b3          	or	a5,s9,a5
     43c:	010b9b93          	slli	s7,s7,0x10
     440:	00ec6733          	or	a4,s8,a4
     444:	010b1b13          	slli	s6,s6,0x10
     448:	036f3b33          	mulhu	s6,t5,s6
     44c:	02ff87b3          	mul	a5,t6,a5
     450:	037fbbb3          	mulhu	s7,t6,s7
     454:	02ef0733          	mul	a4,t5,a4
     458:	017787b3          	add	a5,a5,s7
     45c:	01670733          	add	a4,a4,s6
        const int32_t high = (int32_t)((prod + (INT64_C(1) << 30)) >> 31);
     460:	00e787b3          	add	a5,a5,a4
     464:	00179793          	slli	a5,a5,0x1
        const int32_t q = (high >> 16) + (((uint32_t)high & 0xffffU) > (0x7fffU + (high < 0)));
     468:	4107d713          	srai	a4,a5,0x10
     46c:	0057fb33          	and	s6,a5,t0
     470:	0007c463          	bltz	a5,478 <main+0x2b8>
     474:	00008693          	mv	a3,ra
     478:	0166b6b3          	sltu	a3,a3,s6
     47c:	00e686b3          	add	a3,a3,a4
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     480:	1a768463          	beq	a3,t2,628 <main+0x468>
     484:	00d50023          	sb	a3,0(a0)
    for (uint32_t i = 0; i < count; ++i) {
     488:	00158593          	addi	a1,a1,1
     48c:	00180813          	addi	a6,a6,1
     490:	00150513          	addi	a0,a0,1
     494:	f8b890e3          	bne	a7,a1,414 <main+0x254>
    uint32_t errors = 0;
     498:	00000713          	li	a4,0
        errors += a[i] != b[i];
     49c:	00060783          	lb	a5,0(a2)
     4a0:	00030683          	lb	a3,0(t1)
    for (uint32_t i = 0; i < count; ++i)
     4a4:	00160613          	addi	a2,a2,1
     4a8:	00130313          	addi	t1,t1,1
        errors += a[i] != b[i];
     4ac:	40d787b3          	sub	a5,a5,a3
     4b0:	00f037b3          	snez	a5,a5
     4b4:	00f70733          	add	a4,a4,a5
    for (uint32_t i = 0; i < count; ++i)
     4b8:	fece92e3          	bne	t4,a2,49c <main+0x2dc>
    __asm__ volatile ("csrr %0, mcycle" : "=r"(value) : : "memory");
     4bc:	b0002673          	csrr	a2,mcycle
    verify_cycles += cycle() - t0;
     4c0:	8081a583          	lw	a1,-2040(gp) # 80000008 <verify_cycles>
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     4c4:	80c1a683          	lw	a3,-2036(gp) # 8000000c <metric_count>
    verify_cycles += cycle() - t0;
     4c8:	415585b3          	sub	a1,a1,s5
     4cc:	00c585b3          	add	a1,a1,a2
     4d0:	80b1a423          	sw	a1,-2040(gp) # 80000008 <verify_cycles>
    metric_add(METRIC_ADD, len, ch, 1U, total, h, errors, chosen);
     4d4:	800009b7          	lui	s3,0x80000
    if (metric_count >= sizeof(metrics) / sizeof(metrics[0])) return;
     4d8:	03f00793          	li	a5,63
     4dc:	01812e83          	lw	t4,24(sp)
     4e0:	01c12303          	lw	t1,28(sp)
     4e4:	02012883          	lw	a7,32(sp)
     4e8:	02412383          	lw	t2,36(sp)
     4ec:	02812283          	lw	t0,40(sp)
     4f0:	02c12f83          	lw	t6,44(sp)
     4f4:	03012f03          	lw	t5,48(sp)
     4f8:	01098993          	addi	s3,s3,16 # 80000010 <metrics>
     4fc:	06d7ee63          	bltu	a5,a3,578 <main+0x3b8>
    m->kind = kind;
     500:	00669613          	slli	a2,a3,0x6
     504:	00c987b3          	add	a5,s3,a2
     508:	00400093          	li	ra,4
     50c:	0017ae23          	sw	ra,28(a5)
    m->len = len;
     510:	04100093          	li	ra,65
     514:	0217a223          	sw	ra,36(a5)
    m->ch = ch;
     518:	01000093          	li	ra,16
     51c:	0217a423          	sw	ra,40(a5)
    const uint32_t total = cycle() - t0;
     520:	41490933          	sub	s2,s2,s4
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     524:	01d30533          	add	a0,t1,t4
    m->stride = stride;
     528:	00100093          	li	ra,1
    m->errors = errors;
     52c:	02e7ae23          	sw	a4,60(a5)
    m->index = metric_count;
     530:	02d7a023          	sw	a3,32(a5)
    m->stride = stride;
     534:	0217a623          	sw	ra,44(a5)
    m->total = total;
     538:	0327a823          	sw	s2,48(a5)
    m->hash = hash;
     53c:	03c7ac23          	sw	t3,56(a5)
    m->p = chosen;
     540:	01d7a023          	sw	t4,0(a5)
     544:	0067a223          	sw	t1,4(a5)
     548:	0117a423          	sw	a7,8(a5)
     54c:	0077a623          	sw	t2,12(a5)
     550:	0057a823          	sw	t0,16(a5)
     554:	01f7aa23          	sw	t6,20(a5)
     558:	01e7ac23          	sw	t5,24(a5)
    const uint32_t accounted = chosen.setup + chosen.move_in + chosen.move_out_wait;
     55c:	011507b3          	add	a5,a0,a7
    m->other = total > accounted ? total - accounted : 0U;
     560:	00000713          	li	a4,0
     564:	0d27ee63          	bltu	a5,s2,640 <main+0x480>
     568:	00c98633          	add	a2,s3,a2
    ++metric_count;
     56c:	00168693          	addi	a3,a3,1 # 8001 <__crt0_copy_data_src_begin+0x6485>
    m->other = total > accounted ? total - accounted : 0U;
     570:	02e62a23          	sw	a4,52(a2)
    ++metric_count;
     574:	80d1a623          	sw	a3,-2036(gp) # 8000000c <metric_count>
    fill_i8(buf0.bytes, 65U * 16U, &cnn4_state);
    fill_i8(buf1.bytes, 65U * 16U, &cnn4_state);
    run_residual(regs, &buf0, &buf1, &buf_skip, 65U, 16U);
    const metric_t *cnn4 = &metrics[0];
    LOG("AFIB_CNN4_ADD4,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
     578:	03c9ae03          	lw	t3,60(s3)
     57c:	0389a303          	lw	t1,56(s3)
     580:	0149a503          	lw	a0,20(s3)
     584:	0109a883          	lw	a7,16(s3)
     588:	0349a803          	lw	a6,52(s3)
     58c:	0089a783          	lw	a5,8(s3)
     590:	0049a703          	lw	a4,4(s3)
     594:	0009a683          	lw	a3,0(s3)
     598:	0309a603          	lw	a2,48(s3)
     59c:	00b12623          	sw	a1,12(sp)
     5a0:	000015b7          	lui	a1,0x1
     5a4:	01c12423          	sw	t3,8(sp)
     5a8:	00612223          	sw	t1,4(sp)
     5ac:	00a12023          	sw	a0,0(sp)
     5b0:	5e858593          	addi	a1,a1,1512 # 15e8 <__fini_array_end>
     5b4:	fff50537          	lui	a0,0xfff50
     5b8:	769000ef          	jal	1520 <neorv32_uart_printf>
        cnn4->total, cnn4->p.setup, cnn4->p.move_in, cnn4->p.move_out_wait,
        cnn4->other, cnn4->p.mmio_r, cnn4->p.mmio_w, cnn4->hash, cnn4->errors, verify_cycles);
    LOG("AFIB_MMIO_SW,%u,%u,%u,%u\n", total_mmio_r, total_mmio_w, verify_mmio_r, verify_mmio_w);
     5bc:	0004a683          	lw	a3,0(s1)
     5c0:	00442603          	lw	a2,4(s0)
     5c4:	000015b7          	lui	a1,0x1
     5c8:	00000793          	li	a5,0
     5cc:	00000713          	li	a4,0
     5d0:	61858593          	addi	a1,a1,1560 # 1618 <__fini_array_end+0x30>
     5d4:	fff50537          	lui	a0,0xfff50
     5d8:	749000ef          	jal	1520 <neorv32_uart_printf>
    LOG("END_AFIB_CNN4\n");
     5dc:	000015b7          	lui	a1,0x1
     5e0:	fff50537          	lui	a0,0xfff50
     5e4:	63458593          	addi	a1,a1,1588 # 1634 <__fini_array_end+0x4c>
     5e8:	739000ef          	jal	1520 <neorv32_uart_printf>
    return cnn4->errors != 0U;
     5ec:	03c9a503          	lw	a0,60(s3)
    return 0;
#else
    return (h_red1_hw != h_red1_sw) || (parity_errors != 0U);
#endif
#endif
}
     5f0:	07c12083          	lw	ra,124(sp)
     5f4:	07812403          	lw	s0,120(sp)
     5f8:	07412483          	lw	s1,116(sp)
     5fc:	07012903          	lw	s2,112(sp)
     600:	06c12983          	lw	s3,108(sp)
     604:	06812a03          	lw	s4,104(sp)
     608:	06412a83          	lw	s5,100(sp)
     60c:	06012b03          	lw	s6,96(sp)
     610:	05c12b83          	lw	s7,92(sp)
     614:	05812c03          	lw	s8,88(sp)
     618:	05412c83          	lw	s9,84(sp)
     61c:	00a03533          	snez	a0,a0
     620:	08010113          	addi	sp,sp,128
     624:	00008067          	ret
        out[i] = q < -128 ? -128 : q > 127 ? 127 : (int8_t)q;
     628:	01350023          	sb	s3,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
    for (uint32_t i = 0; i < count; ++i) {
     62c:	00158593          	addi	a1,a1,1
     630:	00180813          	addi	a6,a6,1
     634:	00150513          	addi	a0,a0,1
     638:	dcb89ee3          	bne	a7,a1,414 <main+0x254>
     63c:	e5dff06f          	j	498 <main+0x2d8>
    m->other = total > accounted ? total - accounted : 0U;
     640:	40f90733          	sub	a4,s2,a5
     644:	f25ff06f          	j	568 <main+0x3a8>

00000648 <neorv32_aux_itoa>:
 * @param[in] num Number to convert.
 * @param[in] base Base of number representation (2..16).
 **************************************************************************/
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {

  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     648:	000017b7          	lui	a5,0x1
     64c:	64478793          	addi	a5,a5,1604 # 1644 <__fini_array_end+0x5c>
     650:	0047a683          	lw	a3,4(a5)
     654:	0087a703          	lw	a4,8(a5)
     658:	0007a803          	lw	a6,0(a5)
     65c:	00c7a783          	lw	a5,12(a5)
void neorv32_aux_itoa(char *buffer, uint32_t num, uint32_t base) {
     660:	fc010113          	addi	sp,sp,-64
  const char digits[16] = {'0','1','2','3','4','5','6','7','8','9','a','b','c','d','e','f'};
     664:	00d12823          	sw	a3,16(sp)
     668:	00e12a23          	sw	a4,20(sp)
     66c:	00f12c23          	sw	a5,24(sp)
     670:	01012623          	sw	a6,12(sp)
  char *tmp_ptr = 0;
  unsigned int i = 0;

  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(tmp); i++) {
    tmp[i] = 0;
     674:	00012e23          	sw	zero,28(sp)
  }

  if ((base < 2) || (base > 16)) { // invalid base?
     678:	ffe60693          	addi	a3,a2,-2
     67c:	00e00793          	li	a5,14
    tmp[i] = 0;
     680:	02012023          	sw	zero,32(sp)
     684:	02012223          	sw	zero,36(sp)
     688:	02012423          	sw	zero,40(sp)
     68c:	02012623          	sw	zero,44(sp)
     690:	02012823          	sw	zero,48(sp)
     694:	02012a23          	sw	zero,52(sp)
     698:	02012c23          	sw	zero,56(sp)
     69c:	02012e23          	sw	zero,60(sp)
  if ((base < 2) || (base > 16)) { // invalid base?
     6a0:	03f10713          	addi	a4,sp,63
     6a4:	04d7e463          	bltu	a5,a3,6ec <neorv32_aux_itoa+0xa4>
  }

  tmp_ptr = &tmp[sizeof(tmp)-1]; // go to end of array
  do { // generate digit by digit
    tmp_ptr--;
    *tmp_ptr = digits[num%base];
     6a8:	02c5f7b3          	remu	a5,a1,a2
    tmp_ptr--;
     6ac:	fff70713          	addi	a4,a4,-1
    *tmp_ptr = digits[num%base];
     6b0:	00058693          	mv	a3,a1
     6b4:	04078793          	addi	a5,a5,64
     6b8:	002787b3          	add	a5,a5,sp
     6bc:	fcc7c783          	lbu	a5,-52(a5)
    num /= base;
     6c0:	02c5d5b3          	divu	a1,a1,a2
    *tmp_ptr = digits[num%base];
     6c4:	00f70023          	sb	a5,0(a4)
  } while (num != 0);
     6c8:	fec6f0e3          	bgeu	a3,a2,6a8 <neorv32_aux_itoa+0x60>
     6cc:	01c10793          	addi	a5,sp,28
     6d0:	04010693          	addi	a3,sp,64

  // delete leading zeros
  for (i=0; i<sizeof(tmp); i++) {
    if (tmp[i] != '\0') {
     6d4:	0007c703          	lbu	a4,0(a5)
  for (i=0; i<sizeof(tmp); i++) {
     6d8:	00178793          	addi	a5,a5,1
    if (tmp[i] != '\0') {
     6dc:	00070663          	beqz	a4,6e8 <neorv32_aux_itoa+0xa0>
      *buffer = tmp[i];
     6e0:	00e50023          	sb	a4,0(a0)
      buffer++;
     6e4:	00150513          	addi	a0,a0,1
  for (i=0; i<sizeof(tmp); i++) {
     6e8:	fef696e3          	bne	a3,a5,6d4 <neorv32_aux_itoa+0x8c>
    }
  }

  // terminate result string
  *buffer = '\0';
     6ec:	00050023          	sb	zero,0(a0)
}
     6f0:	04010113          	addi	sp,sp,64
     6f4:	00008067          	ret

000006f8 <__neorv32_rte_core>:
/**********************************************************************//**
 * Core of the NEORV32 RTE (first-level trap handler).
 **************************************************************************/
static void __attribute__((naked,aligned(4))) __neorv32_rte_core(void) {

  asm volatile (
     6f8:	34011073          	csrw	mscratch,sp
     6fc:	f8010113          	addi	sp,sp,-128
     700:	00112223          	sw	ra,4(sp)
     704:	340110f3          	csrrw	ra,mscratch,sp
     708:	00112423          	sw	ra,8(sp)
     70c:	00312623          	sw	gp,12(sp)
     710:	00412823          	sw	tp,16(sp)
     714:	00512a23          	sw	t0,20(sp)
     718:	00612c23          	sw	t1,24(sp)
     71c:	00712e23          	sw	t2,28(sp)
     720:	02812023          	sw	s0,32(sp)
     724:	02912223          	sw	s1,36(sp)
     728:	02a12423          	sw	a0,40(sp)
     72c:	02b12623          	sw	a1,44(sp)
     730:	02c12823          	sw	a2,48(sp)
     734:	02d12a23          	sw	a3,52(sp)
     738:	02e12c23          	sw	a4,56(sp)
     73c:	02f12e23          	sw	a5,60(sp)
     740:	05012023          	sw	a6,64(sp)
     744:	05112223          	sw	a7,68(sp)
     748:	05212423          	sw	s2,72(sp)
     74c:	05312623          	sw	s3,76(sp)
     750:	05412823          	sw	s4,80(sp)
     754:	05512a23          	sw	s5,84(sp)
     758:	05612c23          	sw	s6,88(sp)
     75c:	05712e23          	sw	s7,92(sp)
     760:	07812023          	sw	s8,96(sp)
     764:	07912223          	sw	s9,100(sp)
     768:	07a12423          	sw	s10,104(sp)
     76c:	07b12623          	sw	s11,108(sp)
     770:	07c12823          	sw	t3,112(sp)
     774:	07d12a23          	sw	t4,116(sp)
     778:	07e12c23          	sw	t5,120(sp)
     77c:	07f12e23          	sw	t6,124(sp)
     780:	34202573          	csrr	a0,mcause
     784:	01855593          	srli	a1,a0,0x18
     788:	01f57613          	andi	a2,a0,31
     78c:	00261613          	slli	a2,a2,0x2
     790:	00b60633          	add	a2,a2,a1
     794:	80005517          	auipc	a0,0x80005
     798:	8a850513          	addi	a0,a0,-1880 # 8000503c <__neorv32_rte_vector_lut>
     79c:	00a60633          	add	a2,a2,a0
     7a0:	00062603          	lw	a2,0(a2)
     7a4:	000600e7          	jalr	a2
     7a8:	34202573          	csrr	a0,mcause
     7ac:	00054c63          	bltz	a0,7c4 <__neorv32_rte_core+0xcc>
     7b0:	00100593          	li	a1,1
     7b4:	00b50863          	beq	a0,a1,7c4 <__neorv32_rte_core+0xcc>
     7b8:	341025f3          	csrr	a1,mepc
     7bc:	00458513          	addi	a0,a1,4
     7c0:	34151073          	csrw	mepc,a0
     7c4:	00412083          	lw	ra,4(sp)
     7c8:	00c12183          	lw	gp,12(sp)
     7cc:	01012203          	lw	tp,16(sp)
     7d0:	01412283          	lw	t0,20(sp)
     7d4:	01812303          	lw	t1,24(sp)
     7d8:	01c12383          	lw	t2,28(sp)
     7dc:	02012403          	lw	s0,32(sp)
     7e0:	02412483          	lw	s1,36(sp)
     7e4:	02812503          	lw	a0,40(sp)
     7e8:	02c12583          	lw	a1,44(sp)
     7ec:	03012603          	lw	a2,48(sp)
     7f0:	03412683          	lw	a3,52(sp)
     7f4:	03812703          	lw	a4,56(sp)
     7f8:	03c12783          	lw	a5,60(sp)
     7fc:	04012803          	lw	a6,64(sp)
     800:	04412883          	lw	a7,68(sp)
     804:	04812903          	lw	s2,72(sp)
     808:	04c12983          	lw	s3,76(sp)
     80c:	05012a03          	lw	s4,80(sp)
     810:	05412a83          	lw	s5,84(sp)
     814:	05812b03          	lw	s6,88(sp)
     818:	05c12b83          	lw	s7,92(sp)
     81c:	06012c03          	lw	s8,96(sp)
     820:	06412c83          	lw	s9,100(sp)
     824:	06812d03          	lw	s10,104(sp)
     828:	06c12d83          	lw	s11,108(sp)
     82c:	07012e03          	lw	t3,112(sp)
     830:	07412e83          	lw	t4,116(sp)
     834:	07812f03          	lw	t5,120(sp)
     838:	07c12f83          	lw	t6,124(sp)
     83c:	00812103          	lw	sp,8(sp)
     840:	30200073          	mret

00000844 <__neorv32_rte_panic>:
static void __neorv32_rte_panic(void) {
     844:	fc010113          	addi	sp,sp,-64
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     848:	fff50537          	lui	a0,0xfff50
static void __neorv32_rte_panic(void) {
     84c:	02112e23          	sw	ra,60(sp)
     850:	02912a23          	sw	s1,52(sp)
     854:	03212823          	sw	s2,48(sp)
     858:	03312623          	sw	s3,44(sp)
     85c:	03412423          	sw	s4,40(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     860:	009000ef          	jal	1068 <neorv32_uart_available>
     864:	0c051463          	bnez	a0,92c <__neorv32_rte_panic+0xe8>
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
     868:	f14027f3          	csrr	a5,mhartid
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     86c:	0017f793          	andi	a5,a5,1
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     870:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MHARTID) & 1U) {
     874:	08078e63          	beqz	a5,910 <__neorv32_rte_panic+0xcc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     878:	7f0000ef          	jal	1068 <neorv32_uart_available>
     87c:	0c051263          	bnez	a0,940 <__neorv32_rte_panic+0xfc>
     880:	300027f3          	csrr	a5,mstatus
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     884:	00b7d713          	srli	a4,a5,0xb
     888:	00377713          	andi	a4,a4,3
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     88c:	fff50537          	lui	a0,0xfff50
  if (neorv32_cpu_csr_read(CSR_MSTATUS) & (3U << CSR_MSTATUS_MPP_L)) {
     890:	04070263          	beqz	a4,8d4 <__neorv32_rte_panic+0x90>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     894:	7d4000ef          	jal	1068 <neorv32_uart_available>
     898:	0a051e63          	bnez	a0,954 <__neorv32_rte_panic+0x110>
     89c:	34202973          	csrr	s2,mcause
  switch (cause) {
     8a0:	00b00793          	li	a5,11
     8a4:	0527fa63          	bgeu	a5,s2,8f8 <__neorv32_rte_panic+0xb4>
     8a8:	800007b7          	lui	a5,0x80000
     8ac:	ffd78793          	addi	a5,a5,-3 # 7ffffffd <__neorv32_ram_size+0x7ffefffd>
     8b0:	00f907b3          	add	a5,s2,a5
     8b4:	01c00713          	li	a4,28
     8b8:	0af76863          	bltu	a4,a5,968 <__neorv32_rte_panic+0x124>
     8bc:	00002737          	lui	a4,0x2
     8c0:	00279793          	slli	a5,a5,0x2
     8c4:	97c70713          	addi	a4,a4,-1668 # 197c <__fini_array_end+0x394>
     8c8:	00e787b3          	add	a5,a5,a4
     8cc:	0007a783          	lw	a5,0(a5)
     8d0:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     8d4:	794000ef          	jal	1068 <neorv32_uart_available>
     8d8:	fc0502e3          	beqz	a0,89c <__neorv32_rte_panic+0x58>
    neorv32_uart_puts(NEORV32_UART0, s);
     8dc:	000015b7          	lui	a1,0x1
     8e0:	68858593          	addi	a1,a1,1672 # 1688 <__fini_array_end+0xa0>
     8e4:	fff50537          	lui	a0,0xfff50
     8e8:	069000ef          	jal	1150 <neorv32_uart_puts>
     8ec:	34202973          	csrr	s2,mcause
  switch (cause) {
     8f0:	00b00793          	li	a5,11
     8f4:	fb27eae3          	bltu	a5,s2,8a8 <__neorv32_rte_panic+0x64>
     8f8:	00002737          	lui	a4,0x2
     8fc:	00291793          	slli	a5,s2,0x2
     900:	9f070713          	addi	a4,a4,-1552 # 19f0 <__fini_array_end+0x408>
     904:	00e787b3          	add	a5,a5,a4
     908:	0007a783          	lw	a5,0(a5)
     90c:	00078067          	jr	a5
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     910:	758000ef          	jal	1068 <neorv32_uart_available>
     914:	f60506e3          	beqz	a0,880 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     918:	000015b7          	lui	a1,0x1
     91c:	67c58593          	addi	a1,a1,1660 # 167c <__fini_array_end+0x94>
     920:	fff50537          	lui	a0,0xfff50
     924:	02d000ef          	jal	1150 <neorv32_uart_puts>
}
     928:	f59ff06f          	j	880 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     92c:	000015b7          	lui	a1,0x1
     930:	65858593          	addi	a1,a1,1624 # 1658 <__fini_array_end+0x70>
     934:	fff50537          	lui	a0,0xfff50
     938:	019000ef          	jal	1150 <neorv32_uart_puts>
}
     93c:	f2dff06f          	j	868 <__neorv32_rte_panic+0x24>
    neorv32_uart_puts(NEORV32_UART0, s);
     940:	000015b7          	lui	a1,0x1
     944:	67458593          	addi	a1,a1,1652 # 1674 <__fini_array_end+0x8c>
     948:	fff50537          	lui	a0,0xfff50
     94c:	005000ef          	jal	1150 <neorv32_uart_puts>
}
     950:	f31ff06f          	j	880 <__neorv32_rte_panic+0x3c>
    neorv32_uart_puts(NEORV32_UART0, s);
     954:	000015b7          	lui	a1,0x1
     958:	68458593          	addi	a1,a1,1668 # 1684 <__fini_array_end+0x9c>
     95c:	fff50537          	lui	a0,0xfff50
     960:	7f0000ef          	jal	1150 <neorv32_uart_puts>
}
     964:	f39ff06f          	j	89c <__neorv32_rte_panic+0x58>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     968:	fff50537          	lui	a0,0xfff50
     96c:	6fc000ef          	jal	1068 <neorv32_uart_available>
     970:	64051863          	bnez	a0,fc0 <__neorv32_rte_panic_halt+0x494>
  const char hex[] = "0123456789ABCDEF";
     974:	000024b7          	lui	s1,0x2
     978:	96848493          	addi	s1,s1,-1688 # 1968 <__fini_array_end+0x380>
     97c:	0004a583          	lw	a1,0(s1)
     980:	0044a603          	lw	a2,4(s1)
     984:	0084a683          	lw	a3,8(s1)
     988:	00c4a703          	lw	a4,12(s1)
     98c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     990:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     994:	00b12623          	sw	a1,12(sp)
     998:	00c12823          	sw	a2,16(sp)
     99c:	00d12a23          	sw	a3,20(sp)
     9a0:	00e12c23          	sw	a4,24(sp)
     9a4:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9a8:	6c0000ef          	jal	1068 <neorv32_uart_available>
     9ac:	50051c63          	bnez	a0,ec4 <__neorv32_rte_panic_halt+0x398>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     9b0:	00100993          	li	s3,1
     9b4:	0480006f          	j	9fc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9b8:	fff50537          	lui	a0,0xfff50
     9bc:	000024b7          	lui	s1,0x2
     9c0:	6a8000ef          	jal	1068 <neorv32_uart_available>
     9c4:	96848493          	addi	s1,s1,-1688 # 1968 <__fini_array_end+0x380>
     9c8:	fe0504e3          	beqz	a0,9b0 <__neorv32_rte_panic+0x16c>
    neorv32_uart_puts(NEORV32_UART0, s);
     9cc:	000015b7          	lui	a1,0x1
     9d0:	6bc58593          	addi	a1,a1,1724 # 16bc <__fini_array_end+0xd4>
     9d4:	fff50537          	lui	a0,0xfff50
     9d8:	778000ef          	jal	1150 <neorv32_uart_puts>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     9dc:	00100993          	li	s3,1
     9e0:	01c0006f          	j	9fc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9e4:	fff50537          	lui	a0,0xfff50
     9e8:	680000ef          	jal	1068 <neorv32_uart_available>
     9ec:	5e051463          	bnez	a0,fd4 <__neorv32_rte_panic_halt+0x4a8>
     9f0:	000024b7          	lui	s1,0x2
  uint32_t fatal = 0;
     9f4:	00000993          	li	s3,0
     9f8:	96848493          	addi	s1,s1,-1688 # 1968 <__fini_array_end+0x380>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     9fc:	fff50537          	lui	a0,0xfff50
     a00:	668000ef          	jal	1068 <neorv32_uart_available>
     a04:	58051063          	bnez	a0,f84 <__neorv32_rte_panic_halt+0x458>
     a08:	34102a73          	csrr	s4,mepc
  const char hex[] = "0123456789ABCDEF";
     a0c:	0004a583          	lw	a1,0(s1)
     a10:	0044a603          	lw	a2,4(s1)
     a14:	0084a683          	lw	a3,8(s1)
     a18:	00c4a703          	lw	a4,12(s1)
     a1c:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a20:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     a24:	00b12623          	sw	a1,12(sp)
     a28:	00c12823          	sw	a2,16(sp)
     a2c:	00d12a23          	sw	a3,20(sp)
     a30:	00e12c23          	sw	a4,24(sp)
     a34:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a38:	630000ef          	jal	1068 <neorv32_uart_available>
     a3c:	4e051863          	bnez	a0,f2c <__neorv32_rte_panic_halt+0x400>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a40:	fff50537          	lui	a0,0xfff50
     a44:	624000ef          	jal	1068 <neorv32_uart_available>
     a48:	4c051863          	bnez	a0,f18 <__neorv32_rte_panic_halt+0x3ec>
     a4c:	34302a73          	csrr	s4,mtval
  const char hex[] = "0123456789ABCDEF";
     a50:	0004a583          	lw	a1,0(s1)
     a54:	0044a603          	lw	a2,4(s1)
     a58:	0084a683          	lw	a3,8(s1)
     a5c:	00c4a703          	lw	a4,12(s1)
     a60:	0104c783          	lbu	a5,16(s1)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a64:	fff50537          	lui	a0,0xfff50
  const char hex[] = "0123456789ABCDEF";
     a68:	00b12623          	sw	a1,12(sp)
     a6c:	00c12823          	sw	a2,16(sp)
     a70:	00d12a23          	sw	a3,20(sp)
     a74:	00e12c23          	sw	a4,24(sp)
     a78:	00f10e23          	sb	a5,28(sp)
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a7c:	5ec000ef          	jal	1068 <neorv32_uart_available>
     a80:	02051a63          	bnez	a0,ab4 <__neorv32_rte_panic+0x270>
  if (((int32_t)cause) < 0) { // is interrupt
     a84:	08094063          	bltz	s2,b04 <__neorv32_rte_panic+0x2c0>
  if (fatal) {
     a88:	08099c63          	bnez	s3,b20 <__neorv32_rte_panic+0x2dc>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     a8c:	fff50537          	lui	a0,0xfff50
     a90:	5d8000ef          	jal	1068 <neorv32_uart_available>
     a94:	0a051663          	bnez	a0,b40 <__neorv32_rte_panic_halt+0x14>
}
     a98:	03c12083          	lw	ra,60(sp)
     a9c:	03412483          	lw	s1,52(sp)
     aa0:	03012903          	lw	s2,48(sp)
     aa4:	02c12983          	lw	s3,44(sp)
     aa8:	02812a03          	lw	s4,40(sp)
     aac:	04010113          	addi	sp,sp,64
     ab0:	00008067          	ret
    neorv32_uart_putc(NEORV32_UART0, '0');
     ab4:	03000593          	li	a1,48
     ab8:	fff50537          	lui	a0,0xfff50
     abc:	02812c23          	sw	s0,56(sp)
     ac0:	67c000ef          	jal	113c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     ac4:	07800593          	li	a1,120
     ac8:	fff50537          	lui	a0,0xfff50
     acc:	670000ef          	jal	113c <neorv32_uart_putc>
     ad0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     ad4:	ffc00493          	li	s1,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     ad8:	008a57b3          	srl	a5,s4,s0
     adc:	00f7f793          	andi	a5,a5,15
     ae0:	02078793          	addi	a5,a5,32
     ae4:	002787b3          	add	a5,a5,sp
     ae8:	fec7c583          	lbu	a1,-20(a5)
     aec:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     af0:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     af4:	648000ef          	jal	113c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     af8:	fe9410e3          	bne	s0,s1,ad8 <__neorv32_rte_panic+0x294>
     afc:	03812403          	lw	s0,56(sp)
  if (((int32_t)cause) < 0) { // is interrupt
     b00:	f80954e3          	bgez	s2,a88 <__neorv32_rte_panic+0x244>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b04:	fff50537          	lui	a0,0xfff50
     b08:	560000ef          	jal	1068 <neorv32_uart_available>
     b0c:	4a051063          	bnez	a0,fac <__neorv32_rte_panic_halt+0x480>
    neorv32_cpu_csr_clr(CSR_MIE, 1U << (cause & 0x1fU));
     b10:	00100793          	li	a5,1
     b14:	012797b3          	sll	a5,a5,s2
  asm volatile ("csrc %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     b18:	3047b073          	csrc	mie,a5
  if (fatal) {
     b1c:	f60988e3          	beqz	s3,a8c <__neorv32_rte_panic+0x248>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b20:	fff50537          	lui	a0,0xfff50
     b24:	544000ef          	jal	1068 <neorv32_uart_available>
     b28:	46051863          	bnez	a0,f98 <__neorv32_rte_panic_halt+0x46c>

00000b2c <__neorv32_rte_panic_halt>:
    asm volatile (
     b2c:	10500073          	wfi
     b30:	ffdff06f          	j	b2c <__neorv32_rte_panic_halt>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b34:	fff50537          	lui	a0,0xfff50
     b38:	530000ef          	jal	1068 <neorv32_uart_available>
     b3c:	f4050ee3          	beqz	a0,a98 <__neorv32_rte_panic+0x254>
}
     b40:	03c12083          	lw	ra,60(sp)
     b44:	03412483          	lw	s1,52(sp)
     b48:	03012903          	lw	s2,48(sp)
     b4c:	02c12983          	lw	s3,44(sp)
     b50:	02812a03          	lw	s4,40(sp)
    neorv32_uart_puts(NEORV32_UART0, s);
     b54:	000025b7          	lui	a1,0x2
     b58:	94c58593          	addi	a1,a1,-1716 # 194c <__fini_array_end+0x364>
     b5c:	fff50537          	lui	a0,0xfff50
}
     b60:	04010113          	addi	sp,sp,64
    neorv32_uart_puts(NEORV32_UART0, s);
     b64:	5ec0006f          	j	1150 <neorv32_uart_puts>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b68:	fff50537          	lui	a0,0xfff50
     b6c:	4fc000ef          	jal	1068 <neorv32_uart_available>
     b70:	46051c63          	bnez	a0,fe8 <__neorv32_rte_panic_halt+0x4bc>
     b74:	000024b7          	lui	s1,0x2
     b78:	96848493          	addi	s1,s1,-1688 # 1968 <__fini_array_end+0x380>
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     b7c:	00100993          	li	s3,1
     b80:	e7dff06f          	j	9fc <__neorv32_rte_panic+0x1b8>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     b84:	fff50537          	lui	a0,0xfff50
     b88:	4e0000ef          	jal	1068 <neorv32_uart_available>
     b8c:	e60502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     b90:	000015b7          	lui	a1,0x1
     b94:	72058593          	addi	a1,a1,1824 # 1720 <__fini_array_end+0x138>
     b98:	fff50537          	lui	a0,0xfff50
     b9c:	5b4000ef          	jal	1150 <neorv32_uart_puts>
}
     ba0:	e51ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ba4:	fff50537          	lui	a0,0xfff50
     ba8:	4c0000ef          	jal	1068 <neorv32_uart_available>
     bac:	e40502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     bb0:	000015b7          	lui	a1,0x1
     bb4:	73c58593          	addi	a1,a1,1852 # 173c <__fini_array_end+0x154>
     bb8:	fff50537          	lui	a0,0xfff50
     bbc:	594000ef          	jal	1150 <neorv32_uart_puts>
}
     bc0:	e31ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     bc4:	fff50537          	lui	a0,0xfff50
     bc8:	4a0000ef          	jal	1068 <neorv32_uart_available>
     bcc:	e20502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     bd0:	000015b7          	lui	a1,0x1
     bd4:	75058593          	addi	a1,a1,1872 # 1750 <__fini_array_end+0x168>
     bd8:	fff50537          	lui	a0,0xfff50
     bdc:	574000ef          	jal	1150 <neorv32_uart_puts>
}
     be0:	e11ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     be4:	fff50537          	lui	a0,0xfff50
     be8:	480000ef          	jal	1068 <neorv32_uart_available>
     bec:	e00502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     bf0:	000015b7          	lui	a1,0x1
     bf4:	77058593          	addi	a1,a1,1904 # 1770 <__fini_array_end+0x188>
     bf8:	fff50537          	lui	a0,0xfff50
     bfc:	554000ef          	jal	1150 <neorv32_uart_puts>
}
     c00:	df1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c04:	fff50537          	lui	a0,0xfff50
     c08:	460000ef          	jal	1068 <neorv32_uart_available>
     c0c:	de0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c10:	000015b7          	lui	a1,0x1
     c14:	6f458593          	addi	a1,a1,1780 # 16f4 <__fini_array_end+0x10c>
     c18:	fff50537          	lui	a0,0xfff50
     c1c:	534000ef          	jal	1150 <neorv32_uart_puts>
}
     c20:	dd1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c24:	fff50537          	lui	a0,0xfff50
     c28:	440000ef          	jal	1068 <neorv32_uart_available>
     c2c:	dc0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c30:	000015b7          	lui	a1,0x1
     c34:	70c58593          	addi	a1,a1,1804 # 170c <__fini_array_end+0x124>
     c38:	fff50537          	lui	a0,0xfff50
     c3c:	514000ef          	jal	1150 <neorv32_uart_puts>
}
     c40:	db1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c44:	fff50537          	lui	a0,0xfff50
     c48:	420000ef          	jal	1068 <neorv32_uart_available>
     c4c:	da0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c50:	000015b7          	lui	a1,0x1
     c54:	6dc58593          	addi	a1,a1,1756 # 16dc <__fini_array_end+0xf4>
     c58:	fff50537          	lui	a0,0xfff50
     c5c:	4f4000ef          	jal	1150 <neorv32_uart_puts>
}
     c60:	d91ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c64:	fff50537          	lui	a0,0xfff50
     c68:	400000ef          	jal	1068 <neorv32_uart_available>
     c6c:	d80502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c70:	000015b7          	lui	a1,0x1
     c74:	7bc58593          	addi	a1,a1,1980 # 17bc <__fini_array_end+0x1d4>
     c78:	fff50537          	lui	a0,0xfff50
     c7c:	4d4000ef          	jal	1150 <neorv32_uart_puts>
}
     c80:	d71ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     c84:	fff50537          	lui	a0,0xfff50
     c88:	3e0000ef          	jal	1068 <neorv32_uart_available>
     c8c:	d60502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     c90:	000015b7          	lui	a1,0x1
     c94:	7a858593          	addi	a1,a1,1960 # 17a8 <__fini_array_end+0x1c0>
     c98:	fff50537          	lui	a0,0xfff50
     c9c:	4b4000ef          	jal	1150 <neorv32_uart_puts>
}
     ca0:	d51ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ca4:	fff50537          	lui	a0,0xfff50
     ca8:	3c0000ef          	jal	1068 <neorv32_uart_available>
     cac:	d40502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cb0:	000025b7          	lui	a1,0x2
     cb4:	8d058593          	addi	a1,a1,-1840 # 18d0 <__fini_array_end+0x2e8>
     cb8:	fff50537          	lui	a0,0xfff50
     cbc:	494000ef          	jal	1150 <neorv32_uart_puts>
}
     cc0:	d31ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     cc4:	fff50537          	lui	a0,0xfff50
     cc8:	3a0000ef          	jal	1068 <neorv32_uart_available>
     ccc:	d20502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cd0:	000015b7          	lui	a1,0x1
     cd4:	7f858593          	addi	a1,a1,2040 # 17f8 <__fini_array_end+0x210>
     cd8:	fff50537          	lui	a0,0xfff50
     cdc:	474000ef          	jal	1150 <neorv32_uart_puts>
}
     ce0:	d11ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ce4:	fff50537          	lui	a0,0xfff50
     ce8:	380000ef          	jal	1068 <neorv32_uart_available>
     cec:	d00502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     cf0:	000025b7          	lui	a1,0x2
     cf4:	8c058593          	addi	a1,a1,-1856 # 18c0 <__fini_array_end+0x2d8>
     cf8:	fff50537          	lui	a0,0xfff50
     cfc:	454000ef          	jal	1150 <neorv32_uart_puts>
}
     d00:	cf1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d04:	fff50537          	lui	a0,0xfff50
     d08:	360000ef          	jal	1068 <neorv32_uart_available>
     d0c:	ce0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d10:	000015b7          	lui	a1,0x1
     d14:	7e858593          	addi	a1,a1,2024 # 17e8 <__fini_array_end+0x200>
     d18:	fff50537          	lui	a0,0xfff50
     d1c:	434000ef          	jal	1150 <neorv32_uart_puts>
}
     d20:	cd1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d24:	fff50537          	lui	a0,0xfff50
     d28:	340000ef          	jal	1068 <neorv32_uart_available>
     d2c:	cc0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d30:	000015b7          	lui	a1,0x1
     d34:	7d458593          	addi	a1,a1,2004 # 17d4 <__fini_array_end+0x1ec>
     d38:	fff50537          	lui	a0,0xfff50
     d3c:	414000ef          	jal	1150 <neorv32_uart_puts>
}
     d40:	cb1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d44:	fff50537          	lui	a0,0xfff50
     d48:	320000ef          	jal	1068 <neorv32_uart_available>
     d4c:	ca0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d50:	000025b7          	lui	a1,0x2
     d54:	8ac58593          	addi	a1,a1,-1876 # 18ac <__fini_array_end+0x2c4>
     d58:	fff50537          	lui	a0,0xfff50
     d5c:	3f4000ef          	jal	1150 <neorv32_uart_puts>
}
     d60:	c91ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d64:	fff50537          	lui	a0,0xfff50
     d68:	300000ef          	jal	1068 <neorv32_uart_available>
     d6c:	c80502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d70:	000025b7          	lui	a1,0x2
     d74:	89c58593          	addi	a1,a1,-1892 # 189c <__fini_array_end+0x2b4>
     d78:	fff50537          	lui	a0,0xfff50
     d7c:	3d4000ef          	jal	1150 <neorv32_uart_puts>
}
     d80:	c71ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     d84:	fff50537          	lui	a0,0xfff50
     d88:	2e0000ef          	jal	1068 <neorv32_uart_available>
     d8c:	c60502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     d90:	000025b7          	lui	a1,0x2
     d94:	88c58593          	addi	a1,a1,-1908 # 188c <__fini_array_end+0x2a4>
     d98:	fff50537          	lui	a0,0xfff50
     d9c:	3b4000ef          	jal	1150 <neorv32_uart_puts>
}
     da0:	c51ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     da4:	fff50537          	lui	a0,0xfff50
     da8:	2c0000ef          	jal	1068 <neorv32_uart_available>
     dac:	c40502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     db0:	000025b7          	lui	a1,0x2
     db4:	87c58593          	addi	a1,a1,-1924 # 187c <__fini_array_end+0x294>
     db8:	fff50537          	lui	a0,0xfff50
     dbc:	394000ef          	jal	1150 <neorv32_uart_puts>
}
     dc0:	c31ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     dc4:	fff50537          	lui	a0,0xfff50
     dc8:	2a0000ef          	jal	1068 <neorv32_uart_available>
     dcc:	c20502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     dd0:	000025b7          	lui	a1,0x2
     dd4:	86c58593          	addi	a1,a1,-1940 # 186c <__fini_array_end+0x284>
     dd8:	fff50537          	lui	a0,0xfff50
     ddc:	374000ef          	jal	1150 <neorv32_uart_puts>
}
     de0:	c11ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     de4:	fff50537          	lui	a0,0xfff50
     de8:	280000ef          	jal	1068 <neorv32_uart_available>
     dec:	c00502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     df0:	000025b7          	lui	a1,0x2
     df4:	85c58593          	addi	a1,a1,-1956 # 185c <__fini_array_end+0x274>
     df8:	fff50537          	lui	a0,0xfff50
     dfc:	354000ef          	jal	1150 <neorv32_uart_puts>
}
     e00:	bf1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e04:	fff50537          	lui	a0,0xfff50
     e08:	260000ef          	jal	1068 <neorv32_uart_available>
     e0c:	be0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e10:	000025b7          	lui	a1,0x2
     e14:	84c58593          	addi	a1,a1,-1972 # 184c <__fini_array_end+0x264>
     e18:	fff50537          	lui	a0,0xfff50
     e1c:	334000ef          	jal	1150 <neorv32_uart_puts>
}
     e20:	bd1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e24:	fff50537          	lui	a0,0xfff50
     e28:	240000ef          	jal	1068 <neorv32_uart_available>
     e2c:	bc0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e30:	000025b7          	lui	a1,0x2
     e34:	83c58593          	addi	a1,a1,-1988 # 183c <__fini_array_end+0x254>
     e38:	fff50537          	lui	a0,0xfff50
     e3c:	314000ef          	jal	1150 <neorv32_uart_puts>
}
     e40:	bb1ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e44:	fff50537          	lui	a0,0xfff50
     e48:	220000ef          	jal	1068 <neorv32_uart_available>
     e4c:	ba0502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e50:	000025b7          	lui	a1,0x2
     e54:	82858593          	addi	a1,a1,-2008 # 1828 <__fini_array_end+0x240>
     e58:	fff50537          	lui	a0,0xfff50
     e5c:	2f4000ef          	jal	1150 <neorv32_uart_puts>
}
     e60:	b91ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e64:	fff50537          	lui	a0,0xfff50
     e68:	200000ef          	jal	1068 <neorv32_uart_available>
     e6c:	b80502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e70:	000025b7          	lui	a1,0x2
     e74:	81858593          	addi	a1,a1,-2024 # 1818 <__fini_array_end+0x230>
     e78:	fff50537          	lui	a0,0xfff50
     e7c:	2d4000ef          	jal	1150 <neorv32_uart_puts>
}
     e80:	b71ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     e84:	fff50537          	lui	a0,0xfff50
     e88:	1e0000ef          	jal	1068 <neorv32_uart_available>
     e8c:	b60502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     e90:	000025b7          	lui	a1,0x2
     e94:	80858593          	addi	a1,a1,-2040 # 1808 <__fini_array_end+0x220>
     e98:	fff50537          	lui	a0,0xfff50
     e9c:	2b4000ef          	jal	1150 <neorv32_uart_puts>
}
     ea0:	b51ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
  if (neorv32_uart0_available() != 0) { // cannot output anything if UART0 is not implemented
     ea4:	fff50537          	lui	a0,0xfff50
     ea8:	1c0000ef          	jal	1068 <neorv32_uart_available>
     eac:	b40502e3          	beqz	a0,9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     eb0:	000015b7          	lui	a1,0x1
     eb4:	79058593          	addi	a1,a1,1936 # 1790 <__fini_array_end+0x1a8>
     eb8:	fff50537          	lui	a0,0xfff50
     ebc:	294000ef          	jal	1150 <neorv32_uart_puts>
}
     ec0:	b31ff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_putc(NEORV32_UART0, '0');
     ec4:	03000593          	li	a1,48
     ec8:	fff50537          	lui	a0,0xfff50
     ecc:	02812c23          	sw	s0,56(sp)
     ed0:	26c000ef          	jal	113c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     ed4:	07800593          	li	a1,120
     ed8:	fff50537          	lui	a0,0xfff50
     edc:	260000ef          	jal	113c <neorv32_uart_putc>
     ee0:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     ee4:	ffc00993          	li	s3,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     ee8:	008957b3          	srl	a5,s2,s0
     eec:	00f7f793          	andi	a5,a5,15
     ef0:	02078793          	addi	a5,a5,32
     ef4:	002787b3          	add	a5,a5,sp
     ef8:	fec7c583          	lbu	a1,-20(a5)
     efc:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     f00:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f04:	238000ef          	jal	113c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     f08:	ff3410e3          	bne	s0,s3,ee8 <__neorv32_rte_panic_halt+0x3bc>
     f0c:	03812403          	lw	s0,56(sp)
    case TRAP_CODE_I_ACCESS:     __neorv32_rte_puts("Instruction access fault"); fatal = 1; break;
     f10:	00100993          	li	s3,1
     f14:	ae9ff06f          	j	9fc <__neorv32_rte_panic+0x1b8>
    neorv32_uart_puts(NEORV32_UART0, s);
     f18:	000025b7          	lui	a1,0x2
     f1c:	8fc58593          	addi	a1,a1,-1796 # 18fc <__fini_array_end+0x314>
     f20:	fff50537          	lui	a0,0xfff50
     f24:	22c000ef          	jal	1150 <neorv32_uart_puts>
}
     f28:	b25ff06f          	j	a4c <__neorv32_rte_panic+0x208>
    neorv32_uart_putc(NEORV32_UART0, '0');
     f2c:	03000593          	li	a1,48
     f30:	fff50537          	lui	a0,0xfff50
     f34:	02812c23          	sw	s0,56(sp)
     f38:	03512223          	sw	s5,36(sp)
     f3c:	200000ef          	jal	113c <neorv32_uart_putc>
    neorv32_uart_putc(NEORV32_UART0, 'x');
     f40:	07800593          	li	a1,120
     f44:	fff50537          	lui	a0,0xfff50
     f48:	1f4000ef          	jal	113c <neorv32_uart_putc>
     f4c:	01c00413          	li	s0,28
    for (i=0; i<8; i++) {
     f50:	ffc00a93          	li	s5,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f54:	008a57b3          	srl	a5,s4,s0
     f58:	00f7f793          	andi	a5,a5,15
     f5c:	02078793          	addi	a5,a5,32
     f60:	002787b3          	add	a5,a5,sp
     f64:	fec7c583          	lbu	a1,-20(a5)
     f68:	fff50537          	lui	a0,0xfff50
    for (i=0; i<8; i++) {
     f6c:	ffc40413          	addi	s0,s0,-4
      neorv32_uart_putc(NEORV32_UART0, hex[(num >> (28 - 4*i)) & 0xFu]);
     f70:	1cc000ef          	jal	113c <neorv32_uart_putc>
    for (i=0; i<8; i++) {
     f74:	ff5410e3          	bne	s0,s5,f54 <__neorv32_rte_panic_halt+0x428>
     f78:	03812403          	lw	s0,56(sp)
     f7c:	02412a83          	lw	s5,36(sp)
     f80:	ac1ff06f          	j	a40 <__neorv32_rte_panic+0x1fc>
    neorv32_uart_puts(NEORV32_UART0, s);
     f84:	000025b7          	lui	a1,0x2
     f88:	8f458593          	addi	a1,a1,-1804 # 18f4 <__fini_array_end+0x30c>
     f8c:	fff50537          	lui	a0,0xfff50
     f90:	1c0000ef          	jal	1150 <neorv32_uart_puts>
}
     f94:	a75ff06f          	j	a08 <__neorv32_rte_panic+0x1c4>
    neorv32_uart_puts(NEORV32_UART0, s);
     f98:	000025b7          	lui	a1,0x2
     f9c:	91c58593          	addi	a1,a1,-1764 # 191c <__fini_array_end+0x334>
     fa0:	fff50537          	lui	a0,0xfff50
     fa4:	1ac000ef          	jal	1150 <neorv32_uart_puts>
}
     fa8:	b85ff06f          	j	b2c <__neorv32_rte_panic_halt>
    neorv32_uart_puts(NEORV32_UART0, s);
     fac:	000025b7          	lui	a1,0x2
     fb0:	90458593          	addi	a1,a1,-1788 # 1904 <__fini_array_end+0x31c>
     fb4:	fff50537          	lui	a0,0xfff50
     fb8:	198000ef          	jal	1150 <neorv32_uart_puts>
}
     fbc:	b55ff06f          	j	b10 <__neorv32_rte_panic+0x2cc>
    neorv32_uart_puts(NEORV32_UART0, s);
     fc0:	000025b7          	lui	a1,0x2
     fc4:	8e058593          	addi	a1,a1,-1824 # 18e0 <__fini_array_end+0x2f8>
     fc8:	fff50537          	lui	a0,0xfff50
     fcc:	184000ef          	jal	1150 <neorv32_uart_puts>
}
     fd0:	9a5ff06f          	j	974 <__neorv32_rte_panic+0x130>
    neorv32_uart_puts(NEORV32_UART0, s);
     fd4:	000015b7          	lui	a1,0x1
     fd8:	6a858593          	addi	a1,a1,1704 # 16a8 <__fini_array_end+0xc0>
     fdc:	fff50537          	lui	a0,0xfff50
     fe0:	170000ef          	jal	1150 <neorv32_uart_puts>
}
     fe4:	a0dff06f          	j	9f0 <__neorv32_rte_panic+0x1ac>
    neorv32_uart_puts(NEORV32_UART0, s);
     fe8:	000015b7          	lui	a1,0x1
     fec:	68c58593          	addi	a1,a1,1676 # 168c <__fini_array_end+0xa4>
     ff0:	fff50537          	lui	a0,0xfff50
     ff4:	15c000ef          	jal	1150 <neorv32_uart_puts>
     ff8:	b7dff06f          	j	b74 <__neorv32_rte_panic_halt+0x48>

00000ffc <neorv32_rte_setup>:
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
     ffc:	000027b7          	lui	a5,0x2
    1000:	80078793          	addi	a5,a5,-2048 # 1800 <__fini_array_end+0x218>
    1004:	30079073          	csrw	mstatus,a5
    1008:	00000793          	li	a5,0
    100c:	30479073          	csrw	mie,a5
  asm volatile ("csrr %[dst], %[id]" : [dst] "=r" (csr_data) : [id] "i" (csr_id));
    1010:	f14027f3          	csrr	a5,mhartid

  // disable all IRQ channels
  neorv32_cpu_csr_write(CSR_MIE, 0);

  // install debug handler for all trap sources (executed only on core 0)
  if (neorv32_cpu_csr_read(CSR_MHARTID) == 0) {
    1014:	04079063          	bnez	a5,1054 <neorv32_rte_setup+0x58>
    for (i=0; i<32; i++) {
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1018:	000015b7          	lui	a1,0x1
    101c:	80005637          	lui	a2,0x80005
    1020:	84458593          	addi	a1,a1,-1980 # 844 <__neorv32_rte_panic>
    for (i=0; i<32; i++) {
    1024:	00000713          	li	a4,0
    1028:	03c60613          	addi	a2,a2,60 # 8000503c <__neorv32_rte_vector_lut>
    102c:	02000513          	li	a0,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1030:	00271693          	slli	a3,a4,0x2
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1034:	02070793          	addi	a5,a4,32
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1038:	00d606b3          	add	a3,a2,a3
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    103c:	00279793          	slli	a5,a5,0x2
      __neorv32_rte_vector_lut[0][i] = (uint32_t)(&__neorv32_rte_panic);
    1040:	00b6a023          	sw	a1,0(a3)
      __neorv32_rte_vector_lut[1][i] = (uint32_t)(&__neorv32_rte_panic);
    1044:	00f607b3          	add	a5,a2,a5
    1048:	00b7a023          	sw	a1,0(a5)
    for (i=0; i<32; i++) {
    104c:	00170713          	addi	a4,a4,1
    1050:	fea710e3          	bne	a4,a0,1030 <neorv32_rte_setup+0x34>
    }
  }
  asm volatile ("fence"); // flush vector table to main memory
    1054:	0ff0000f          	fence

  // configure trap handler base address (direct mode)
  neorv32_cpu_csr_write(CSR_MTVEC, (uint32_t)(&__neorv32_rte_core) & 0xfffffffcU);
    1058:	6f800793          	li	a5,1784
    105c:	ffc7f793          	andi	a5,a5,-4
  asm volatile ("csrw %[id], %[src]" :  : [id] "i" (csr_id), [src] "r" (csr_data));
    1060:	30579073          	csrw	mtvec,a5
}
    1064:	00008067          	ret

00001068 <neorv32_uart_available>:
 * @param[in,out] Hardware handle to UART register struct, #neorv32_uart_t.
 * @return 0 if UART0/1 was not synthesized, non-zero if UART0/1 is available.
 **************************************************************************/
int neorv32_uart_available(neorv32_uart_t *UARTx) {

  if (UARTx == NEORV32_UART0) {
    1068:	fff50737          	lui	a4,0xfff50
int neorv32_uart_available(neorv32_uart_t *UARTx) {
    106c:	00050793          	mv	a5,a0
  if (UARTx == NEORV32_UART0) {
    1070:	02e50463          	beq	a0,a4,1098 <neorv32_uart_available+0x30>
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
  }
  else if (UARTx == NEORV32_UART1) {
    1074:	fff60737          	lui	a4,0xfff60
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
  }
  else {
    return 0;
    1078:	00000513          	li	a0,0
  else if (UARTx == NEORV32_UART1) {
    107c:	00e78463          	beq	a5,a4,1084 <neorv32_uart_available+0x1c>
  }
}
    1080:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART1));
    1084:	fffe07b7          	lui	a5,0xfffe0
    1088:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    108c:	020007b7          	lui	a5,0x2000
    1090:	00f57533          	and	a0,a0,a5
}
    1094:	00008067          	ret
    return (int)(NEORV32_SYSINFO->SOC & (1 << SYSINFO_SOC_IO_UART0));
    1098:	fffe07b7          	lui	a5,0xfffe0
    109c:	0087a503          	lw	a0,8(a5) # fffe0008 <__crt0_stack_top+0x7ffd0008>
    10a0:	000207b7          	lui	a5,0x20
    10a4:	00f57533          	and	a0,a0,a5
    10a8:	00008067          	ret

000010ac <neorv32_uart_setup>:

  uint32_t prsc_sel = 0;
  uint32_t baud_div = 0;

  // reset
  UARTx->CTRL = 0;
    10ac:	00052023          	sw	zero,0(a0) # fff50000 <__crt0_stack_top+0x7ff40000>
/**********************************************************************//**
 * Get current processor clock frequency.
 * @return Clock frequency in Hz.
 **************************************************************************/
static inline uint32_t __attribute__ ((always_inline)) neorv32_sysinfo_get_clk(void) {
  return NEORV32_SYSINFO->CLK;
    10b0:	fffe07b7          	lui	a5,0xfffe0
    10b4:	0007a783          	lw	a5,0(a5) # fffe0000 <__crt0_stack_top+0x7ffd0000>

  // raw clock prescaler
  uint32_t clock = neorv32_sysinfo_get_clk(); // system clock in Hz
#ifndef MAKE_BOOTLOADER // use div instructions / library functions
  baud_div = clock / (2*baudrate);
    10b8:	00159593          	slli	a1,a1,0x1
    baud_div++;
  }
#endif

  // find baud prescaler (10-bit wide))
  while (baud_div >= 0x400U) {
    10bc:	3ff00713          	li	a4,1023
  baud_div = clock / (2*baudrate);
    10c0:	02b7d7b3          	divu	a5,a5,a1
  while (baud_div >= 0x400U) {
    10c4:	00000693          	li	a3,0
    10c8:	02f77c63          	bgeu	a4,a5,1100 <neorv32_uart_setup+0x54>
    10cc:	3ff00593          	li	a1,1023
    10d0:	0100006f          	j	10e0 <neorv32_uart_setup+0x34>
    if ((prsc_sel == 2) || (prsc_sel == 4))
      baud_div >>= 3;
    else
      baud_div >>= 1;
    10d4:	0017d793          	srli	a5,a5,0x1
    prsc_sel++;
    10d8:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    10dc:	00f5fe63          	bgeu	a1,a5,10f8 <neorv32_uart_setup+0x4c>
    if ((prsc_sel == 2) || (prsc_sel == 4))
    10e0:	ffe68713          	addi	a4,a3,-2
    10e4:	ffd77713          	andi	a4,a4,-3
    10e8:	fe0716e3          	bnez	a4,10d4 <neorv32_uart_setup+0x28>
      baud_div >>= 3;
    10ec:	0037d793          	srli	a5,a5,0x3
    prsc_sel++;
    10f0:	00168693          	addi	a3,a3,1
  while (baud_div >= 0x400U) {
    10f4:	fef5e6e3          	bltu	a1,a5,10e0 <neorv32_uart_setup+0x34>
  }

  uint32_t tmp = 0;
  tmp |= (uint32_t)(1              & 1U)     << UART_CTRL_EN;
  tmp |= (uint32_t)(prsc_sel       & 7U)     << UART_CTRL_PRSC_LSB;
    10f8:	00369693          	slli	a3,a3,0x3
    10fc:	0386f693          	andi	a3,a3,56
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    1100:	fff78793          	addi	a5,a5,-1
    1104:	000105b7          	lui	a1,0x10
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1108:	00f00737          	lui	a4,0xf00
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    110c:	00679793          	slli	a5,a5,0x6
    1110:	fc058593          	addi	a1,a1,-64 # ffc0 <__crt0_copy_data_src_begin+0xe444>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1114:	00e67733          	and	a4,a2,a4
    1118:	00d76733          	or	a4,a4,a3
  tmp |= (uint32_t)((baud_div - 1) & 0x3ffU) << UART_CTRL_BAUD_LSB;
    111c:	00b7f7b3          	and	a5,a5,a1
    1120:	00e7e7b3          	or	a5,a5,a4

#ifdef UART0_SIM_MODE
#warning UART0_SIM_MODE (primary UART) enabled! \
Sending all UART0.TX data to text.io simulation output instead of real UART0 transmitter. \
Use this for simulation only!
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    1124:	fff506b7          	lui	a3,0xfff50
    tmp |= 1U << UART_CTRL_SIM_MODE;
    1128:	0037e713          	ori	a4,a5,3
  if (((uint32_t)UARTx) == NEORV32_UART0_BASE) {
    112c:	00d50463          	beq	a0,a3,1134 <neorv32_uart_setup+0x88>
  tmp |= (uint32_t)(irq_mask       & (0xfU   << UART_CTRL_IRQ_RX_NEMPTY));
    1130:	0017e713          	ori	a4,a5,1
  if (((uint32_t)UARTx) == NEORV32_UART1_BASE) {
    tmp |= 1U << UART_CTRL_SIM_MODE;
  }
#endif

  UARTx->CTRL = tmp;
    1134:	00e52023          	sw	a4,0(a0)
}
    1138:	00008067          	ret

0000113c <neorv32_uart_putc>:

#ifdef UART_SEMIHOSTING
  (void)UARTx;
  neorv32_semihosting_putc(c);
#else
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    113c:	00052783          	lw	a5,0(a0)
    1140:	00c79713          	slli	a4,a5,0xc
    1144:	fe075ce3          	bgez	a4,113c <neorv32_uart_putc>
void neorv32_uart_tx_put(neorv32_uart_t *UARTx, char c) {

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_putc(c);
#else
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1148:	00b52223          	sw	a1,4(a0)
}
    114c:	00008067          	ret

00001150 <neorv32_uart_puts>:

#ifdef UART_SEMIHOSTING
  neorv32_semihosting_puts(s);
#else
  char c = 0;
  while ((c = *s++)) {
    1150:	0005c683          	lbu	a3,0(a1)
    1154:	00158613          	addi	a2,a1,1
    1158:	02068663          	beqz	a3,1184 <neorv32_uart_puts+0x34>
    if (c == '\n') {
    115c:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1160:	00d00813          	li	a6,13
    if (c == '\n') {
    1164:	02b68263          	beq	a3,a1,1188 <neorv32_uart_puts+0x38>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1168:	00052783          	lw	a5,0(a0)
    116c:	00c79713          	slli	a4,a5,0xc
    1170:	fe075ce3          	bgez	a4,1168 <neorv32_uart_puts+0x18>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1174:	00d52223          	sw	a3,4(a0)
  while ((c = *s++)) {
    1178:	00064683          	lbu	a3,0(a2)
    117c:	00160613          	addi	a2,a2,1
    1180:	fe0692e3          	bnez	a3,1164 <neorv32_uart_puts+0x14>
      neorv32_uart_putc(UARTx, '\r');
    }
    neorv32_uart_putc(UARTx, c);
  }
#endif
}
    1184:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1188:	00052783          	lw	a5,0(a0)
    118c:	00c79713          	slli	a4,a5,0xc
    1190:	fe075ce3          	bgez	a4,1188 <neorv32_uart_puts+0x38>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1194:	01052223          	sw	a6,4(a0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1198:	fd1ff06f          	j	1168 <neorv32_uart_puts+0x18>

0000119c <neorv32_uart_vprintf>:
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string.
 * @param[in] args A value identifying a variable arguments list.
 **************************************************************************/
void neorv32_uart_vprintf(neorv32_uart_t *UARTx, const char *format, va_list args) {
    119c:	fa010113          	addi	sp,sp,-96
    11a0:	04112e23          	sw	ra,92(sp)
  // prevent uninitialized stack bytes
  for (i=0; i<sizeof(string_buf); i++) {
    string_buf[i] = 0;
  }

  while ((c = *format++)) {
    11a4:	0005c703          	lbu	a4,0(a1)
    string_buf[i] = 0;
    11a8:	00012623          	sw	zero,12(sp)
    11ac:	00012823          	sw	zero,16(sp)
    11b0:	00012a23          	sw	zero,20(sp)
    11b4:	00012c23          	sw	zero,24(sp)
    11b8:	00012e23          	sw	zero,28(sp)
    11bc:	02012023          	sw	zero,32(sp)
    11c0:	02012223          	sw	zero,36(sp)
    11c4:	02012423          	sw	zero,40(sp)
    11c8:	02012623          	sw	zero,44(sp)
  while ((c = *format++)) {
    11cc:	0c070663          	beqz	a4,1298 <neorv32_uart_vprintf+0xfc>
    11d0:	05212823          	sw	s2,80(sp)
    11d4:	05312623          	sw	s3,76(sp)
    11d8:	00002937          	lui	s2,0x2
    11dc:	000029b7          	lui	s3,0x2
    11e0:	04812c23          	sw	s0,88(sp)
    11e4:	04912a23          	sw	s1,84(sp)
    11e8:	05412423          	sw	s4,72(sp)
    11ec:	05512223          	sw	s5,68(sp)
    11f0:	00060813          	mv	a6,a2
    11f4:	05612023          	sw	s6,64(sp)
    11f8:	03712e23          	sw	s7,60(sp)
    11fc:	00050413          	mv	s0,a0
    1200:	00158613          	addi	a2,a1,1
    1204:	02500493          	li	s1,37
    1208:	00a00a93          	li	s5,10
    120c:	a7990913          	addi	s2,s2,-1415 # 1a79 <_ctype_+0x1>
    1210:	00100a13          	li	s4,1
    1214:	a2098993          	addi	s3,s3,-1504 # 1a20 <__fini_array_end+0x438>
    if (c == '%') {
    1218:	2a971c63          	bne	a4,s1,14d0 <neorv32_uart_vprintf+0x334>
      c = tolower((unsigned char)(*format++));
    121c:	0015c783          	lbu	a5,1(a1)
    1220:	00258b13          	addi	s6,a1,2
    1224:	01278733          	add	a4,a5,s2
    1228:	00074703          	lbu	a4,0(a4) # f00000 <__neorv32_ram_size+0xef0000>
    122c:	00377713          	andi	a4,a4,3
    1230:	09470c63          	beq	a4,s4,12c8 <neorv32_uart_vprintf+0x12c>
      switch (c) {
    1234:	02978063          	beq	a5,s1,1254 <neorv32_uart_vprintf+0xb8>
    1238:	f9d78713          	addi	a4,a5,-99
    123c:	01500693          	li	a3,21
    1240:	06e6e263          	bltu	a3,a4,12a4 <neorv32_uart_vprintf+0x108>
    1244:	00271713          	slli	a4,a4,0x2
    1248:	01370733          	add	a4,a4,s3
    124c:	00072703          	lw	a4,0(a4)
    1250:	00070067          	jr	a4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1254:	00042783          	lw	a5,0(s0)
    1258:	00c79713          	slli	a4,a5,0xc
    125c:	fe075ce3          	bgez	a4,1254 <neorv32_uart_vprintf+0xb8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1260:	02500793          	li	a5,37
    1264:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    1268:	000b0593          	mv	a1,s6
  while ((c = *format++)) {
    126c:	0005c703          	lbu	a4,0(a1)
    1270:	00158613          	addi	a2,a1,1
    1274:	fa0712e3          	bnez	a4,1218 <neorv32_uart_vprintf+0x7c>
    1278:	05812403          	lw	s0,88(sp)
    127c:	05412483          	lw	s1,84(sp)
    1280:	05012903          	lw	s2,80(sp)
    1284:	04c12983          	lw	s3,76(sp)
    1288:	04812a03          	lw	s4,72(sp)
    128c:	04412a83          	lw	s5,68(sp)
    1290:	04012b03          	lw	s6,64(sp)
    1294:	03c12b83          	lw	s7,60(sp)
        neorv32_uart_putc(UARTx, '\r');
      }
      neorv32_uart_putc(UARTx, c);
    }
  }
}
    1298:	05c12083          	lw	ra,92(sp)
    129c:	06010113          	addi	sp,sp,96
    12a0:	00008067          	ret
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12a4:	00042703          	lw	a4,0(s0)
    12a8:	00c71693          	slli	a3,a4,0xc
    12ac:	fe06dce3          	bgez	a3,12a4 <neorv32_uart_vprintf+0x108>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12b0:	02500713          	li	a4,37
    12b4:	00e42223          	sw	a4,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    12b8:	00042703          	lw	a4,0(s0)
    12bc:	00c71693          	slli	a3,a4,0xc
    12c0:	fe06dce3          	bgez	a3,12b8 <neorv32_uart_vprintf+0x11c>
    12c4:	fa1ff06f          	j	1264 <neorv32_uart_vprintf+0xc8>
      c = tolower((unsigned char)(*format++));
    12c8:	02078793          	addi	a5,a5,32
    12cc:	0ff7f793          	zext.b	a5,a5
    12d0:	f65ff06f          	j	1234 <neorv32_uart_vprintf+0x98>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    12d4:	00082583          	lw	a1,0(a6)
    12d8:	01000613          	li	a2,16
    12dc:	00c10513          	addi	a0,sp,12
    12e0:	00480b93          	addi	s7,a6,4
    12e4:	b64ff0ef          	jal	648 <neorv32_aux_itoa>
          i = 8 - strlen(string_buf);
    12e8:	00c10513          	addi	a0,sp,12
    12ec:	270000ef          	jal	155c <strlen>
          while (i--) { // add leading zeros
    12f0:	00700693          	li	a3,7
    12f4:	00800793          	li	a5,8
    12f8:	40a686b3          	sub	a3,a3,a0
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    12fc:	03000593          	li	a1,48
          while (i--) { // add leading zeros
    1300:	fff00613          	li	a2,-1
    1304:	00f50e63          	beq	a0,a5,1320 <neorv32_uart_vprintf+0x184>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1308:	00042783          	lw	a5,0(s0)
    130c:	00c79713          	slli	a4,a5,0xc
    1310:	fe075ce3          	bgez	a4,1308 <neorv32_uart_vprintf+0x16c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1314:	00b42223          	sw	a1,4(s0)
          while (i--) { // add leading zeros
    1318:	fff68693          	addi	a3,a3,-1 # fff4ffff <__crt0_stack_top+0x7ff3ffff>
    131c:	fec696e3          	bne	a3,a2,1308 <neorv32_uart_vprintf+0x16c>
  while ((c = *s++)) {
    1320:	00c14683          	lbu	a3,12(sp)
    1324:	00d10613          	addi	a2,sp,13
    if (c == '\n') {
    1328:	00a00593          	li	a1,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    132c:	00d00513          	li	a0,13
  while ((c = *s++)) {
    1330:	02068263          	beqz	a3,1354 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1334:	02b68663          	beq	a3,a1,1360 <neorv32_uart_vprintf+0x1c4>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1338:	00042783          	lw	a5,0(s0)
    133c:	00c79713          	slli	a4,a5,0xc
    1340:	fe075ce3          	bgez	a4,1338 <neorv32_uart_vprintf+0x19c>
  while ((c = *s++)) {
    1344:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1348:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    134c:	fff64683          	lbu	a3,-1(a2)
    1350:	fe0692e3          	bnez	a3,1334 <neorv32_uart_vprintf+0x198>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 16);
    1354:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1358:	000b0593          	mv	a1,s6
    135c:	f11ff06f          	j	126c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1360:	00042783          	lw	a5,0(s0)
    1364:	00c79713          	slli	a4,a5,0xc
    1368:	fe075ce3          	bgez	a4,1360 <neorv32_uart_vprintf+0x1c4>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    136c:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1370:	fc9ff06f          	j	1338 <neorv32_uart_vprintf+0x19c>
          n = (int32_t)va_arg(args, int32_t);
    1374:	00082583          	lw	a1,0(a6)
    1378:	00480b93          	addi	s7,a6,4
          if (n < 0) {
    137c:	1805c463          	bltz	a1,1504 <neorv32_uart_vprintf+0x368>
          neorv32_aux_itoa(string_buf, (uint32_t)n, 10);
    1380:	00a00613          	li	a2,10
    1384:	00c10513          	addi	a0,sp,12
    1388:	ac0ff0ef          	jal	648 <neorv32_aux_itoa>
  while ((c = *s++)) {
    138c:	00c14683          	lbu	a3,12(sp)
          n = (int32_t)va_arg(args, int32_t);
    1390:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1394:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1398:	ec068ae3          	beqz	a3,126c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    139c:	00a00593          	li	a1,10
  while ((c = *s++)) {
    13a0:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13a4:	00d00513          	li	a0,13
    if (c == '\n') {
    13a8:	02b68263          	beq	a3,a1,13cc <neorv32_uart_vprintf+0x230>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13ac:	00042783          	lw	a5,0(s0)
    13b0:	00c79713          	slli	a4,a5,0xc
    13b4:	fe075ce3          	bgez	a4,13ac <neorv32_uart_vprintf+0x210>
  while ((c = *s++)) {
    13b8:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13bc:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    13c0:	fff64683          	lbu	a3,-1(a2)
    13c4:	f80688e3          	beqz	a3,1354 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    13c8:	feb692e3          	bne	a3,a1,13ac <neorv32_uart_vprintf+0x210>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13cc:	00042783          	lw	a5,0(s0)
    13d0:	00c79713          	slli	a4,a5,0xc
    13d4:	fe075ce3          	bgez	a4,13cc <neorv32_uart_vprintf+0x230>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13d8:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13dc:	fd1ff06f          	j	13ac <neorv32_uart_vprintf+0x210>
          neorv32_uart_putc(UARTx, (char)va_arg(args, int));
    13e0:	00082683          	lw	a3,0(a6)
    13e4:	00480813          	addi	a6,a6,4
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    13e8:	00042783          	lw	a5,0(s0)
    13ec:	00c79713          	slli	a4,a5,0xc
    13f0:	fe075ce3          	bgez	a4,13e8 <neorv32_uart_vprintf+0x24c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    13f4:	0ff6f793          	zext.b	a5,a3
    13f8:	00f42223          	sw	a5,4(s0)
      c = tolower((unsigned char)(*format++));
    13fc:	000b0593          	mv	a1,s6
}
    1400:	e6dff06f          	j	126c <neorv32_uart_vprintf+0xd0>
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    1404:	00082583          	lw	a1,0(a6)
    1408:	00a00613          	li	a2,10
    140c:	00c10513          	addi	a0,sp,12
    1410:	00480b93          	addi	s7,a6,4
    1414:	a34ff0ef          	jal	648 <neorv32_aux_itoa>
  while ((c = *s++)) {
    1418:	00c14683          	lbu	a3,12(sp)
          neorv32_aux_itoa(string_buf, va_arg(args, uint32_t), 10);
    141c:	000b8813          	mv	a6,s7
      c = tolower((unsigned char)(*format++));
    1420:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1424:	e40684e3          	beqz	a3,126c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1428:	00a00593          	li	a1,10
  while ((c = *s++)) {
    142c:	00d10613          	addi	a2,sp,13
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1430:	00d00513          	li	a0,13
    if (c == '\n') {
    1434:	02b68263          	beq	a3,a1,1458 <neorv32_uart_vprintf+0x2bc>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1438:	00042783          	lw	a5,0(s0)
    143c:	00c79713          	slli	a4,a5,0xc
    1440:	fe075ce3          	bgez	a4,1438 <neorv32_uart_vprintf+0x29c>
  while ((c = *s++)) {
    1444:	00160613          	addi	a2,a2,1
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1448:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    144c:	fff64683          	lbu	a3,-1(a2)
    1450:	f00682e3          	beqz	a3,1354 <neorv32_uart_vprintf+0x1b8>
    if (c == '\n') {
    1454:	feb692e3          	bne	a3,a1,1438 <neorv32_uart_vprintf+0x29c>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1458:	00042783          	lw	a5,0(s0)
    145c:	00c79713          	slli	a4,a5,0xc
    1460:	fe075ce3          	bgez	a4,1458 <neorv32_uart_vprintf+0x2bc>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1464:	00a42223          	sw	a0,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1468:	fd1ff06f          	j	1438 <neorv32_uart_vprintf+0x29c>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    146c:	00082503          	lw	a0,0(a6)
    1470:	00480893          	addi	a7,a6,4
    1474:	00088813          	mv	a6,a7
  while ((c = *s++)) {
    1478:	00054683          	lbu	a3,0(a0)
      c = tolower((unsigned char)(*format++));
    147c:	000b0593          	mv	a1,s6
  while ((c = *s++)) {
    1480:	00150513          	addi	a0,a0,1
    1484:	de0684e3          	beqz	a3,126c <neorv32_uart_vprintf+0xd0>
    if (c == '\n') {
    1488:	00a00613          	li	a2,10
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    148c:	00d00593          	li	a1,13
    if (c == '\n') {
    1490:	02c68663          	beq	a3,a2,14bc <neorv32_uart_vprintf+0x320>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1494:	00042783          	lw	a5,0(s0)
    1498:	00c79713          	slli	a4,a5,0xc
    149c:	fe075ce3          	bgez	a4,1494 <neorv32_uart_vprintf+0x2f8>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14a0:	00d42223          	sw	a3,4(s0)
  while ((c = *s++)) {
    14a4:	00054683          	lbu	a3,0(a0)
    14a8:	00150513          	addi	a0,a0,1
    14ac:	fe0692e3          	bnez	a3,1490 <neorv32_uart_vprintf+0x2f4>
          neorv32_uart_puts(UARTx, va_arg(args, char*));
    14b0:	00088813          	mv	a6,a7
      c = tolower((unsigned char)(*format++));
    14b4:	000b0593          	mv	a1,s6
    14b8:	db5ff06f          	j	126c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14bc:	00042783          	lw	a5,0(s0)
    14c0:	00c79713          	slli	a4,a5,0xc
    14c4:	fe075ce3          	bgez	a4,14bc <neorv32_uart_vprintf+0x320>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14c8:	00b42223          	sw	a1,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14cc:	fc9ff06f          	j	1494 <neorv32_uart_vprintf+0x2f8>
      if (c == '\n') {
    14d0:	01570e63          	beq	a4,s5,14ec <neorv32_uart_vprintf+0x350>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14d4:	00042783          	lw	a5,0(s0)
    14d8:	00c79693          	slli	a3,a5,0xc
    14dc:	fe06dce3          	bgez	a3,14d4 <neorv32_uart_vprintf+0x338>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14e0:	00e42223          	sw	a4,4(s0)
  while ((c = *format++)) {
    14e4:	00060593          	mv	a1,a2
}
    14e8:	d85ff06f          	j	126c <neorv32_uart_vprintf+0xd0>
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    14ec:	00042783          	lw	a5,0(s0)
    14f0:	00c79693          	slli	a3,a5,0xc
    14f4:	fe06dce3          	bgez	a3,14ec <neorv32_uart_vprintf+0x350>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    14f8:	00d00793          	li	a5,13
    14fc:	00f42223          	sw	a5,4(s0)
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1500:	fd5ff06f          	j	14d4 <neorv32_uart_vprintf+0x338>
            n = -n;
    1504:	40b005b3          	neg	a1,a1
  while ((UARTx->CTRL & (1<<UART_CTRL_TX_NFULL)) == 0); // wait for free space in TX FIFO
    1508:	00042783          	lw	a5,0(s0)
    150c:	00c79713          	slli	a4,a5,0xc
    1510:	fe075ce3          	bgez	a4,1508 <neorv32_uart_vprintf+0x36c>
  UARTx->DATA = (uint32_t)c << UART_DATA_RTX_LSB;
    1514:	02d00793          	li	a5,45
    1518:	00f42223          	sw	a5,4(s0)
}
    151c:	e65ff06f          	j	1380 <neorv32_uart_vprintf+0x1e4>

00001520 <neorv32_uart_printf>:
 * @warning: This functions only provides a minimal subset of the 'printf' formatting features!
 * @note This function is blocking.
 * @param[in,out] UARTx Hardware handle to UART register struct, #neorv32_uart_t.
 * @param[in] format Pointer to format string. See neorv32_uart_vprintf.
 **************************************************************************/
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1520:	fc010113          	addi	sp,sp,-64

  va_list args;
  va_start(args, format);
    1524:	02810313          	addi	t1,sp,40
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1528:	02c12423          	sw	a2,40(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    152c:	00030613          	mv	a2,t1
void neorv32_uart_printf(neorv32_uart_t *UARTx, const char *format, ...) {
    1530:	00112e23          	sw	ra,28(sp)
    1534:	02d12623          	sw	a3,44(sp)
    1538:	02e12823          	sw	a4,48(sp)
    153c:	02f12a23          	sw	a5,52(sp)
    1540:	03012c23          	sw	a6,56(sp)
    1544:	03112e23          	sw	a7,60(sp)
  va_start(args, format);
    1548:	00612623          	sw	t1,12(sp)
  neorv32_uart_vprintf(UARTx, format, args);
    154c:	c51ff0ef          	jal	119c <neorv32_uart_vprintf>
  va_end(args);
}
    1550:	01c12083          	lw	ra,28(sp)
    1554:	04010113          	addi	sp,sp,64
    1558:	00008067          	ret

0000155c <strlen>:
    155c:	00357793          	andi	a5,a0,3
    1560:	00050713          	mv	a4,a0
    1564:	04079c63          	bnez	a5,15bc <strlen+0x60>
    1568:	7f7f86b7          	lui	a3,0x7f7f8
    156c:	f7f68693          	addi	a3,a3,-129 # 7f7f7f7f <__neorv32_ram_size+0x7f7e7f7f>
    1570:	fff00593          	li	a1,-1
    1574:	00072603          	lw	a2,0(a4)
    1578:	00470713          	addi	a4,a4,4
    157c:	00d677b3          	and	a5,a2,a3
    1580:	00d787b3          	add	a5,a5,a3
    1584:	00c7e7b3          	or	a5,a5,a2
    1588:	00d7e7b3          	or	a5,a5,a3
    158c:	feb784e3          	beq	a5,a1,1574 <strlen+0x18>
    1590:	ffc74683          	lbu	a3,-4(a4)
    1594:	40a707b3          	sub	a5,a4,a0
    1598:	04068463          	beqz	a3,15e0 <strlen+0x84>
    159c:	ffd74683          	lbu	a3,-3(a4)
    15a0:	02068c63          	beqz	a3,15d8 <strlen+0x7c>
    15a4:	ffe74503          	lbu	a0,-2(a4)
    15a8:	00a03533          	snez	a0,a0
    15ac:	00f50533          	add	a0,a0,a5
    15b0:	ffe50513          	addi	a0,a0,-2
    15b4:	00008067          	ret
    15b8:	fa0688e3          	beqz	a3,1568 <strlen+0xc>
    15bc:	00074783          	lbu	a5,0(a4)
    15c0:	00170713          	addi	a4,a4,1
    15c4:	00377693          	andi	a3,a4,3
    15c8:	fe0798e3          	bnez	a5,15b8 <strlen+0x5c>
    15cc:	40a70733          	sub	a4,a4,a0
    15d0:	fff70513          	addi	a0,a4,-1
    15d4:	00008067          	ret
    15d8:	ffd78513          	addi	a0,a5,-3
    15dc:	00008067          	ret
    15e0:	ffc78513          	addi	a0,a5,-4
    15e4:	00008067          	ret
